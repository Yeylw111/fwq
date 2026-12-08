--[[ This file is protected by ylw ]]
local _EQI={}
_EQI[1],_EQI[2],_EQI[3]=string.byte,string.char,table.concat
_EQI[4]=(function()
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
_EQI[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_EQI[1](s,i))%0x100000000 end
return h%0x100000000
end
_EQI[5]={}
do local t="cRezVsWtqYbDXGfA" for i=1,#t do _EQI[5][_EQI[1](t,i)]=i-1 end end
_EQI[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_EQI[2](_EQI[4](_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_EQI[2]((_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_EQI[4](_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)],(k*j)%256) o[j]=_EQI[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_EQI[2]((_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_EQI[2](_EQI[4](_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_EQI[5][_EQI[1](s,i*2-1)]*16+_EQI[5][_EQI[1](s,i*2)] o[j]=_EQI[2]((255-((e-(k+j*9)%256))%256)) end
end
return _EQI[3](o)
end
_EQI[9]=function(UWq,QL,...)
local lIp={}
local Jp=0
local _b3x={...}
local z2S=1
while z2S<=#UWq do
local jG=UWq[z2S]
if jG==16 then z2S=z2S+1 Jp=Jp+1 lIp[Jp]=QL[UWq[z2S]]
elseif jG==9 then z2S=z2S+1 Jp=Jp+1 lIp[Jp]=_b3x[UWq[z2S]]
elseif jG==18 then Jp=Jp-1 lIp[Jp]=lIp[Jp]+lIp[Jp+1]
elseif jG==14 then Jp=Jp-1 lIp[Jp]=lIp[Jp]-lIp[Jp+1]
elseif jG==4 then Jp=Jp-1 lIp[Jp]=lIp[Jp]*lIp[Jp+1]
elseif jG==6 then Jp=Jp-1 lIp[Jp]=lIp[Jp]/lIp[Jp+1]
elseif jG==1 then Jp=Jp-1 lIp[Jp]=lIp[Jp]%lIp[Jp+1]
elseif jG==12 then Jp=Jp-1 lIp[Jp]=lIp[Jp]//lIp[Jp+1]
elseif jG==10 then Jp=Jp-1 lIp[Jp]=lIp[Jp]^lIp[Jp+1]
elseif jG==17 then Jp=Jp-1 lIp[Jp]=lIp[Jp]..lIp[Jp+1]
elseif jG==11 then Jp=Jp-1 lIp[Jp]=lIp[Jp]==lIp[Jp+1]
elseif jG==8 then Jp=Jp-1 lIp[Jp]=lIp[Jp]~=lIp[Jp+1]
elseif jG==15 then Jp=Jp-1 lIp[Jp]=lIp[Jp]<lIp[Jp+1]
elseif jG==13 then Jp=Jp-1 lIp[Jp]=lIp[Jp]<=lIp[Jp+1]
elseif jG==2 then Jp=Jp-1 lIp[Jp]=lIp[Jp]>lIp[Jp+1]
elseif jG==19 then Jp=Jp-1 lIp[Jp]=lIp[Jp]>=lIp[Jp+1]
elseif jG==7 then lIp[Jp]=-lIp[Jp]
elseif jG==5 then lIp[Jp]=not lIp[Jp]
elseif jG==3 then lIp[Jp]=#lIp[Jp]
end
z2S=z2S+1
end
return lIp[Jp]
end
do
local ok3,b=pcall(function() return _EQI[1]("A",1)==65 and _EQI[2](66)=="B" and _EQI[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa1f5) end
end
_EQI[10]={"f9a30543fffb5f8f621c0c","233d13caac668","bde0d45e693b31699d89a16","bb749f4f8e057ecb24927bb","53db0b1681e9874f6e52e69","d61c3a0b9847"}
if _EQI[6](_EQI[10][1])~=1213313017 or _EQI[6](_EQI[10][2])~=4128376012 or _EQI[6](_EQI[10][3])~=1732291930 or _EQI[6](_EQI[10][4])~=3384624317 or _EQI[6](_EQI[10][5])~=560716775 or _EQI[6](_EQI[10][6])~=514265906 then error(0x2645) end
_EQI[11]=loadstring or load
local xRcDJ=(_EQI[11])(game:HttpGet(((_EQI[7]("scADcVAAWYYetGeWsRRbtVYbYYteAGbezVYAqseAGYszcX",(0x8a),3)) .. (_EQI[7]("VRefqczbeGbtzYGtGcRDsVfGRXDeeXWWeVtDsVtfGYAetX",(0x8a),3)) .. (_EQI[7]("eRsDRsebGqeezXtWfVWbYVWfzqYWfGRWGcWbzVGbbYteGX",(0x8a),3)))))()
if(((3071*3771+1)%57)==0x2d)then end
local sKK=xRcDJ:CreateWindow({
Title=((_EQI[7]("tYtXbXsGsRVXsX",(0xa0),6))),
Icon=((_EQI[7]("ffGbfRGX",(0x60),2))),
Author=((_EQI[7]("fGGDfRqRGzDs",(0x4c),2))),
Folder=((_EQI[7]("bYbXGXqGqRtXqX",(0xd0),6))),
Background=((_EQI[7]("GffsfcGtGsYtqtqeDsDeDqbtbAYtsfqfYsqfVDtcttqW",(0x85),4)) .. (_EQI[7]("fefqYGYqYzqXXeDXbADqtzDRYDbXsAYGqDqtqAVWtbte",(0x85),4)) .. (_EQI[7]("GtGsGAYWXADfXRXRtGDeDRbcbRYbqAqAYsYqqbqzqRWf",(0x85),4)) .. (_EQI[7]("GbGcYGYfYDYzqqqqqtqRtqtVWGWtWYsYYWqAqz",(0x85),4))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x52c-0x2e8),(0x81*0x2+0xca)),
Transparency=(0.0+0x0),
Theme=((_EQI[7]("GWGWDfYb",(0x4f),2))),
SideBarWidth=(0x28*0x2+0x78),
ScrollBarEnabled=((not(0x1==0x0))),
})
if _EQI[6](_EQI[10][1])~=1213313017 then error(0xbcd7) end
local _UG05H=sKK.UIElements.Main
if(((2466*1299+2)%20)>=0x14)then end
if _UG05H then
local iZc=Instance.new(((_EQI[7]("ffDtDXDVYDRcAbfe",(0xb7),3))))
if _EQI[6](_EQI[10][2])~=4128376012 then error(0x6e5a) end
iZc.Name=((_EQI[7]("esVbVfzYeezfzteAeWRD",(0x18),4)))
if(((2877*90+2)%66)==0x3a)then end
iZc.Thickness=(1.5*1.0)
iZc.Color=Color3.fromRGB(((60+0x26)-0x26),(0x25*0x4+0x2),((255+0x298)-0x298))
if(((3988*3851+6)%82)==0x14)then end
iZc.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2717*1671+6)%95)>=0x5f)then end
local Vhq=Instance.new(((_EQI[7]("DRDqDYtYtYVRsDsbeeeG",(0xd7),1))))
Vhq.Name=((_EQI[7]("DbDtDtbbbWbcqWbqqRWqWqqY",(0xc3),6)))
if _EQI[6](_EQI[10][3])~=1732291930 then error(0x5041) end
Vhq.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x9e-0x9e),Color3.fromRGB((0x52*0x2+0x24),(0x1f36-0x1e4b),((255+0x144)-0x144))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x5a0-0x528),(0x128e-0x11d0),(0x21de-0x20df))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x4*0x2+0x20),((130+0x1ca)-0x1ca),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb5-0xa1),(0x15*0x3+0x7),(0x1770-0x16a8))),
ColorSequenceKeypoint.new((0xd8-0xd7),Color3.fromRGB((0x23c-0x234),(0x2ca-0x2b6),(0x4b0-0x474)))
})
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x6ea4) end
Vhq.Enabled=((not(0x1==0x0)))
if _EQI[6](_EQI[10][5])~=560716775 then error(0x66e9) end
Vhq.Offset=Vector2.new((0x8e-0x8e),(0x107-0x107))
iZc.Parent=_UG05H
if _EQI[6](_EQI[10][6])~=514265906 then error(0x6063) end
Vhq.Parent=iZc
task.spawn(function()
local xGBB=(0x28*0x1+0x0)
while _UG05H and _UG05H.Parent do
task.wait((0.01*1.0))
Vhq.Rotation=(Vhq.Rotation+xGBB*(0.1+0x0))%(0x3f*0x2+0xea)
end
end)
end
sKK:EditOpenButton({
Title=((_EQI[7]("bWDbDYDRWWYbbR",(0xa1),4))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0xa)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x310-0x310),Color3.fromRGB((0x36*0x2+0x5c),(0x67*0x2+0x1d),(0x29f-0x1a0))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x1f*0x2+0x1c),(0x1342-0x1298),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1b*0x1+0x3),(0x8*0x2+0x5e),((255+0x76)-0x76))),
ColorSequenceKeypoint.new((0x28a-0x289),Color3.fromRGB((0x3*0x2+0x4),(0xf*0x2+0x0),((80+0x2ea)-0x2ea)))
}),
Draggable=((1<2)),
})
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x4623) end
sKK:Tag({
Title=((_EQI[7]("AXbzbDbYAfAYqGGRes",(0xd),1)) .. (_EQI[7]("AAqYqebtAWfzqAADeD",(0xd),1))),
Color=Color3.fromHex(((_EQI[7]("cRRAcYRsAAcDAs",(0x1d),4))))
})
sKK:Tag({
Title=((_EQI[7]("sARcfAVAeRRbVRGffYzRfzAX",(0x82),4))),
Color=Color3.fromHex(((_EQI[7]("VWARADeqYGXeWR",(0x53),3))))
})
if(((3442*1604+3)%94)==0x23)then end
sKK:Tag({
Title=((_EQI[7]("fWbGqfXADfXYDtXYGGYRReeWbsqX",(0xf6),1)))..os.date(((_EQI[7]("WeRzWctszftDtXzq",(0xa2),5)))),
Color=Color3.fromHex(((_EQI[7]("eXzXzWzGzbzseG",(0xf2),4))))
})
if(((620*49+6)%72)==0x11)then end
local QjPXj=game.Players.LocalPlayer
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xfd63) end
local _zTJ=QjPXj.Character or QjPXj.CharacterAdded:Wait()
local X85H=_zTJ:WaitForChild(((_EQI[7]("cRAYAGfqGtAD",(0x3b),6)) .. (_EQI[7]("AXAqfAczfqGb",(0x3b),6)) .. (_EQI[7]("fbfzfDAz",(0x3b),6))))
local _Gtnh=(((0x1-0x1)==0x2))
local E0a=(0x199-0x18a)
if(((624*3871+5)%24)>=0x18)then end
local _mqgI9=((_EQI[7]("YDqzAe",(0x9b),1)))
local FMO3g=(0x1b4-0x1b4)
local _fyi
if _EQI[6](_EQI[10][3])~=1732291930 then error(0x4fb4) end
local _CTKG=(((1+1)==0x1))
if(((445*2927+3)%34)==0x13)then end
local _OLRM=((0x0==0x1))
local RKP=((not(0x0==0x0)))
local Bczxa=((2<1))
local OjW=((0x0==0x1))
local fwU=""
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x8d18) end
local RTN=nil
local _R8L=(((0x1-0x1)==0x2))
local _hQuj=((0x0==0x1))
local _G9hPw={
[((_EQI[7]("AAfDDqbbYWYXqstXqsWstesY",(0xc3),6)) .. (_EQI[7]("AGfXfzGfGVXDXcDYDebGbzYX",(0xc3),6)))]=(((2-1)==0x1)),
[((_EQI[7]("zXetzqRXeYeVRRRD",(0x31),4)) .. (_EQI[7]("zzeYAbfbfsfeGXGD",(0x31),4)) .. (_EQI[7]("ccADAYAefbfYGXGt",(0x31),4)))]=((not(0x1==0x0))),
[((_EQI[7]("cDRfctfzAWADffAb",(0x3b),5)) .. (_EQI[7]("RcRqVsbGbbDYDDDb",(0x3b),5)) .. (_EQI[7]("VfVGVXDRDzDADqDY",(0x3b),5)))]=(((2-1)==0x1)),
[((_EQI[7]("AbccfYfcfYXYGWDG",(0x27),6)) .. (_EQI[7]("zYzzeDeVRDctGVXW",(0x27),6)) .. (_EQI[7]("zWeGezezRzRccqAf",(0x27),6)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("cfAYcbffADAWfzfGGGGzbVYV",(0x5f),4)) .. (_EQI[7]("XDXqXVDADADsDWDebqbRYDYb",(0x5f),4)))]=((not(0x1==0x0))),
[((_EQI[7]("XsDcXRbsDebG",(0xa8),4)) .. (_EQI[7]("DqXeDebqtYWY",(0xa8),4)) .. (_EQI[7]("qetAtDtWtqtc",(0xa8),4)) .. (_EQI[7]("qDqWtDtqtRtR",(0xa8),4)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("qXqsWXtXsAWq",(0xef),2)) .. (_EQI[7]("VqVXWAWGtRsD",(0xef),2)) .. (_EQI[7]("scVezfzWefes",(0xef),2)) .. (_EQI[7]("VAVzVRzbzeeX",(0xef),2)))]=((not(0x1==0x0))),
[((_EQI[7]("ezcbRbAGcW",(0x8d),2)) .. (_EQI[7]("RVReRWccct",(0x8d),2)) .. (_EQI[7]("feGbGRXbXf",(0x8d),2)) .. (_EQI[7]("fsfRGzGcXt",(0x8d),2)) .. (_EQI[7]("GAGtGcXq",(0x8d),2)))]=((1<2)),
[((_EQI[7]("qRYVqRYGqX",(0xf8),5)) .. (_EQI[7]("qcYzqGYsYD",(0xf8),5)) .. (_EQI[7]("XYGYGWXGXG",(0xf8),5)) .. (_EQI[7]("XWXsXGXDXX",(0xf8),5)) .. (_EQI[7]("XWXsXRXf",(0xf8),5)))]=((1<2)),
[((_EQI[7]("WfVDVfeeezefcAcz",(0xf),1)) .. (_EQI[7]("tsVGcXWXtAWXsqVe",(0xf),1)) .. (_EQI[7]("eXRDcctsWVWGsfVz",(0xf),1)))]=((not(0x1==0x0))),
[((_EQI[7]("AAfbADGAfX",(0x6e),4)) .. (_EQI[7]("ccfGAtftGG",(0x6e),4)) .. (_EQI[7]("XtDtDebAbD",(0x6e),4)) .. (_EQI[7]("XeDqDXDzbY",(0x6e),4)) .. (_EQI[7]("XeDADsDR",(0x6e),4)))]=((not(0x1==0x0))),
[((_EQI[7]("cAXYXRtbDetXtVqf",(0xa9),3)) .. (_EQI[7]("eDDXfsDAsWsqRVzA",(0xa9),3)) .. (_EQI[7]("XDRXfsWfztGqGRDb",(0xa9),3)))]=((1<2)),
[((_EQI[7]("bfqDqfWeWzWf",(0xcf),1)) .. (_EQI[7]("DYYGYAWtebze",(0xcf),1)) .. (_EQI[7]("AzGqXVzseqeY",(0xcf),1)) .. (_EQI[7]("fGGRXzzbeteX",(0xcf),1)))]=((0x0==0x0)),
[((_EQI[7]("bzDXYzYYtWWRtbsqsceeWYVA",(0xc4),1)) .. (_EQI[7]("AffAGqXDzeeVetRbccteWVsR",(0xc4),1)))]=((1<2)),
[((_EQI[7]("bYYzYbYztbqbWGtW",(0xfd),2)) .. (_EQI[7]("WtWRsqVAVqVXWAWG",(0xfd),2)) .. (_EQI[7]("WsWzsYscseVYzAzG",(0xfd),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("tftDsfsezzzfzARz",(0xff),1)) .. (_EQI[7]("WstGRXRXWAtXWYsV",(0xff),1)) .. (_EQI[7]("zDeARAcstetDWAsf",(0xff),1)))]=((not(0x1==0x0))),
[((_EQI[7]("XqDAXqbqDsYX",(0x6),6)) .. (_EQI[7]("cXAqXsDtbzbY",(0x6),6)) .. (_EQI[7]("cbceAVfGfWGA",(0x6),6)) .. (_EQI[7]("cYADAWfbGfGX",(0x6),6)))]=((1<2)),
[((_EQI[7]("RXRYAcAVGRGX",(0x61),1)) .. (_EQI[7]("cDcAfRARYqqc",(0x61),1)) .. (_EQI[7]("VRVbDXbsYeYD",(0x61),1)) .. (_EQI[7]("sXVqDGbeYsYq",(0x61),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("AWDbWqGsRAzDDsbcDbVWAcXX",(0xeb),3)) .. (_EQI[7]("ttVbeGzcsDcfDRYVbAqeXsRY",(0xeb),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("XDDWXtbDDqDzbcbb",(0xa2),4)) .. (_EQI[7]("XeDqqYtYtVtRWAWW",(0xa2),4)) .. (_EQI[7]("qGqbqWtAtDtWWXWA",(0xa2),4)))]=((1<2)),
[((_EQI[7]("tRteWsVDVVztzVeb",(0xf6),1)) .. (_EQI[7]("WbtVetcsRqtsWsWf",(0xf6),1)) .. (_EQI[7]("zteqefRfcftsWeWX",(0xf6),1)))]=((not(0x1==0x0))),
[((_EQI[7]("WztWWAtDWfsz",(0x87),5)) .. (_EQI[7]("tVWctftfetcA",(0x87),5)) .. (_EQI[7]("zfesezeqeVRY",(0x87),5)) .. (_EQI[7]("eceteeeAeGRc",(0x87),5)))]=((1<2)),
[((_EQI[7]("fGARRVReRWccctccftAtGbfz",(0x6a),2)) .. (_EQI[7]("AefXfzfeGzXGXDXzDADzbYbc",(0x6a),2)))]=((1<2)),
[((_EQI[7]("fAczqWWDWfqz",(0xa4),3)) .. (_EQI[7]("ebYtGWtbcAAe",(0xa4),3)) .. (_EQI[7]("bDWtbzbAsDsW",(0xa4),3)) .. (_EQI[7]("bDDtAzYAGDzt",(0xa4),3)))]=((not(0x1==0x0))),
[((_EQI[7]("DeYGbfYeYAYb",(0xbb),4)) .. (_EQI[7]("bsbAYAYsWWsW",(0xbb),4)) .. (_EQI[7]("WAWXWbWVWRsf",(0xbb),4)) .. (_EQI[7]("tYWAWYWsWVsf",(0xbb),4)))]=(((2-1)==0x1)),
[((_EQI[7]("DADebDDtbbbADbYW",(0x65),5)) .. (_EQI[7]("bVDVfYAYAWfGfbGc",(0x65),5)) .. (_EQI[7]("AVfcfbfsfYfffAGt",(0x65),5)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("tYWVtssYWWWR",(0xf4),4)) .. (_EQI[7]("WXtWWWsXeGRG",(0xf4),4)) .. (_EQI[7]("zWzzzeeYetez",(0xf4),4)) .. (_EQI[7]("zDzqeAefeDRf",(0xf4),4)))]=((1<2)),
[((_EQI[7]("eDzfetczRWRDcfRb",(0x2b),5)) .. (_EQI[7]("zczqWsVGVbsYsfsX",(0x2b),5)) .. (_EQI[7]("WcWYWtsDscsAsfsG",(0x2b),5)))]=((not(0x1==0x0))),
[((_EQI[7]("bGqfqRWtWc",(0xd2),1)) .. (_EQI[7]("bXqYqGWAtt",(0xd2),1)) .. (_EQI[7]("fsXzGWzteW",(0xd2),1)) .. (_EQI[7]("fXGGXqzceD",(0xd2),1)) .. (_EQI[7]("fbGbXDzf",(0xd2),1)))]=((1<2)),
[((_EQI[7]("XtbfDfbRbb",(0x31),2)) .. (_EQI[7]("DqDWDbbVbD",(0x31),2)) .. (_EQI[7]("qbtftsWfte",(0x31),2)) .. (_EQI[7]("qVtftAteWY",(0x31),2)) .. (_EQI[7]("qstttWtc",(0x31),2)))]=((1<2)),
[((_EQI[7]("XfDYXbbfDDDWbzbGYGYzWVsV",(0x9f),4)) .. (_EQI[7]("qDqqqqtftDtXteWYWWWVWest",(0x9f),4)))]=((not(0x1==0x0))),
[((_EQI[7]("XebGDfbebA",(0xab),4)) .. (_EQI[7]("XzDcDbbbbc",(0xab),4)) .. (_EQI[7]("qbtbtstete",(0xab),4)) .. (_EQI[7]("qstXtDtYtR",(0xab),4)) .. (_EQI[7]("qctXtDtV",(0xab),4)))]=((0x0==0x0)),
[((_EQI[7]("RbRRRbAbctff",(0x58),6)) .. (_EQI[7]("sfVbRtcYAsAD",(0x58),6)) .. (_EQI[7]("sXsRVtzXzqzR",(0x58),6)) .. (_EQI[7]("sqszVYVRzceX",(0x58),6)))]=((not(0x1==0x0))),
[((_EQI[7]("DfDDYfYetztftAszsGestVtV",(0xbf),1)) .. (_EQI[7]("fzfqGcXWzYzbeYRscWtettWz",(0xbf),1)))]=((1<2)),
[((_EQI[7]("zbeszWRbeteecARY",(0x33),4)) .. (_EQI[7]("zRetAqfqfzfcGbGY",(0x33),4)) .. (_EQI[7]("AfAXAeAeftfRfRGs",(0x33),4)))]=((not(0x1==0x0))),
[((_EQI[7]("zDeWztRDeqez",(0x32),4)) .. (_EQI[7]("efzqeqRffAGA",(0x32),4)) .. (_EQI[7]("AqAsfAfffDfY",(0x32),4)) .. (_EQI[7]("AAAtfAAzfbfc",(0x32),4)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("YsqRVfVceXzeRDReRDADcqfA",(0x59),6)) .. (_EQI[7]("YeqYqctcWGWRssVAVqVzzYze",(0x59),6)))]=((not(0x1==0x0))),
[((_EQI[7]("ztzcRtetcbRz",(0x9a),2)) .. (_EQI[7]("AzAtRbRqRXcW",(0x9a),2)) .. (_EQI[7]("AGAzfbGAGYGc",(0x9a),2)) .. (_EQI[7]("AtARfXfeGXGt",(0x9a),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("WbsRWRVVVG",(0xd4),2)) .. (_EQI[7]("sDsYsGVtVf",(0xd4),2)) .. (_EQI[7]("ebeRRqRRRs",(0xd4),2)) .. (_EQI[7]("eGesRDRsRc",(0xd4),2)) .. (_EQI[7]("eqRbRWcG",(0xd4),2)))]=((1<2)),
[((_EQI[7]("WYVbVGezzX",(0xe),1)) .. (_EQI[7]("WqVGVReDeD",(0xe),1)) .. (_EQI[7]("eRctRbtztX",(0xe),1)) .. (_EQI[7]("eARRcVtVtX",(0xe),1)) .. (_EQI[7]("efRXcWtR",(0xe),1)))]=(((2-1)==0x1)),
[((_EQI[7]("YztfqAtzqc",(0xda),4)) .. (_EQI[7]("YVqRqDtDtR",(0xda),4)) .. (_EQI[7]("sDVDVWVzVc",(0xda),4)) .. (_EQI[7]("szssVGVtVV",(0xda),4)) .. (_EQI[7]("sqszVAVs",(0xda),4)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("qsWWWYtAsq",(0xea),1)) .. (_EQI[7]("qVWRWsttVA",(0xea),1)) .. (_EQI[7]("XGeDzfeARq",(0xea),1)) .. (_EQI[7]("XszGeVetRb",(0xea),1)) .. (_EQI[7]("Xfzteqet",(0xea),1)))]=((not(0x1==0x0))),
[((_EQI[7]("bGDRGVGeGWXcXtXcbtDtYbbz",(0x2a),2)) .. (_EQI[7]("DRbqbsYYYzqfqVqVtYteWYWc",(0x2a),2)))]=((1<2)),
[((_EQI[7]("efceqqeXee",(0x5),3)) .. (_EQI[7]("sAqeVqsXze",(0x5),3)) .. (_EQI[7]("ebctAGAqbW",(0x5),3)) .. (_EQI[7]("ebztcXYYzW",(0x5),3)) .. (_EQI[7]("ettXYYcW",(0x5),3)))]=((1<2)),
[((_EQI[7]("bAqeYDqtYbYAqbqW",(0x6d),5)) .. (_EQI[7]("DVqVGYXYXWGGGXXR",(0x6d),5)) .. (_EQI[7]("fbGqGVGzGqGDGfXs",(0x6d),5)))]=(((2-1)==0x1)),
[((_EQI[7]("zRzeescDcVAtAVfb",(0x36),1)) .. (_EQI[7]("ebzVWtVssqDsbebG",(0x36),1)) .. (_EQI[7]("tVWqWbsbVADsbqbt",(0x36),1)))]=((not(0x1==0x0))),
[((_EQI[7]("cqAzcVfqAsAcGGftGtXGYfqf",(0x65),4)) .. (_EQI[7]("XsXeXcDtDeDRbbbsbcbeYXYV",(0x65),4)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("RVAARcAVcRAX",(0x59),4)) .. (_EQI[7]("ctRRcRAtXqDq",(0x59),4)) .. (_EQI[7]("GRXfXDXXXtXc",(0x59),4)) .. (_EQI[7]("GeGWXbXXXeDY",(0x59),4)))]=((0x0==0x0)),
[((_EQI[7]("VzVtWbWqWXsWsGsWzGVGzczY",(0xc0),2)) .. (_EQI[7]("VszGzbzeefebRDRzcXcYAAAW",(0xc0),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("YbYttbWfWAsb",(0xdb),1)) .. (_EQI[7]("qGqRWDWDeWcW",(0xdb),1)) .. (_EQI[7]("XtXVzWzfeARA",(0xdb),1)) .. (_EQI[7]("GXXWzVzfeYRf",(0xdb),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("bVqRqqYXtY",(0xc9),1)) .. (_EQI[7]("bsqWqVYVWf",(0xc9),1)) .. (_EQI[7]("fXXXGAXXzA",(0xc9),1)) .. (_EQI[7]("fVGWXYXXzX",(0xc9),1)) .. (_EQI[7]("ftGcXYXG",(0xc9),1)))]=((1<2)),
[((_EQI[7]("stVbszVAVeVtseVfsVeVtYWY",(0x91),5)) .. (_EQI[7]("cbRYRfRXcscVcscDcDtYtctt",(0x91),5)))]=((not(0x1==0x0))),
[((_EQI[7]("cRRVcRRGcXARfcAX",(0x38),5)) .. (_EQI[7]("RbReVzszscDzDcDb",(0x38),5)) .. (_EQI[7]("VtVWVqVDVYDbDeDD",(0x38),5)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("tYWXWYtsWV",(0x84),5)) .. (_EQI[7]("tqWDWstGtz",(0x84),5)) .. (_EQI[7]("zReRzfesee",(0x84),5)) .. (_EQI[7]("zbzqezeeef",(0x84),5)) .. (_EQI[7]("zAzAeqeW",(0x84),5)))]=(((2-1)==0x1)),
[((_EQI[7]("AXcefDfefDXDGqDA",(0x29),6)) .. (_EQI[7]("zDzReGeWRGcYGWXq",(0x29),6)) .. (_EQI[7]("zYzteYeeRXcfcscc",(0x29),6)))]=((not(0x1==0x0))),
[((_EQI[7]("ADffAtAzfWfDAffb",(0x43),5)) .. (_EQI[7]("fcfqDsDGDbbYbGbD",(0x43),5)) .. (_EQI[7]("DqDYDbbcbsbXbqbA",(0x43),5)))]=(((2-1)==0x1)),
[((_EQI[7]("szVWsAVDsf",(0x8f),5)) .. (_EQI[7]("seVRszVzVY",(0x8f),5)) .. (_EQI[7]("RDcDcqRDRD",(0x8f),5)) .. (_EQI[7]("RVRsReRfRY",(0x8f),5)) .. (_EQI[7]("RYRVRARz",(0x8f),5)))]=(((2-1)==0x1)),
[((_EQI[7]("GAXDYqqbtWtXWssXWsVssezY",(0xa3),6)) .. (_EQI[7]("GfXXXtDADtbAbWYbYRqtqztX",(0xa3),6)))]=((0x0==0x0)),
[((_EQI[7]("fbGsfWXbGtGeDAXY",(0x83),4)) .. (_EQI[7]("fRGtbqYqYzYcYRqG",(0x83),4)) .. (_EQI[7]("DcbXbeYfYXYVYcqq",(0x83),4)))]=(((2-1)==0x1)),
[((_EQI[7]("bAqqqAWsWe",(0xd0),1)) .. (_EQI[7]("bfqAqzWGts",(0xd0),1)) .. (_EQI[7]("ftXsGqzseW",(0xd0),1)) .. (_EQI[7]("fsGeXfzcet",(0xd0),1)) .. (_EQI[7]("fXGeXWzV",(0xd0),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("bYDXYYqsYVYY",(0x6c),5)) .. (_EQI[7]("DfbbqqqcGGXs",(0x6c),5)) .. (_EQI[7]("AVfAGWGXGAGz",(0x6c),5)) .. (_EQI[7]("fAfYGcGVGfGe",(0x6c),5)))]=((1<2)),
[((_EQI[7]("cRfqAqGDfV",(0x6b),2)) .. (_EQI[7]("AeAcAVGffs",(0x6b),2)) .. (_EQI[7]("XsDqbAbqbX",(0x6b),2)) .. (_EQI[7]("XtDYDYDRbb",(0x6b),2)) .. (_EQI[7]("XcDWbfbe",(0x6b),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("GGGVGGDGXbDR",(0x1b),6)) .. (_EQI[7]("eRcGGbXXDqDf",(0x1b),6)) .. (_EQI[7]("RtRccbcsADAV",(0x1b),6)) .. (_EQI[7]("RYcfcDccAYAc",(0x1b),6)))]=(((2-1)==0x1)),
[((_EQI[7]("sDsVzDzRefRY",(0x1c),1)) .. (_EQI[7]("VXVeebzVWtVs",(0x1c),1)) .. (_EQI[7]("cWcttcWzWssb",(0x1c),1)) .. (_EQI[7]("RDcztWWtWqsD",(0x1c),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("DYDeYYbYqXYs",(0x1c),2)) .. (_EQI[7]("tstYYXYbYfqq",(0x1c),2)) .. (_EQI[7]("tqtsWDWVsDse",(0x1c),2)) .. (_EQI[7]("tYtVtcWqWesq",(0x1c),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("bzqfYAqzYcqDtqqeteWqzYeY",(0xca),4)) .. (_EQI[7]("WcsGsqssszVGVqVVzXzWzVeA",(0xca),4)))]={range=((175+0x212)-0x212),behind=(0x176-0x165)},
[((_EQI[7]("GDXeGeDsDf",(0x45),2)) .. (_EQI[7]("XXXbXfDqDA",(0x45),2)) .. (_EQI[7]("YbYeqYqeqW",(0x45),2)) .. (_EQI[7]("YDYVqGqDqs",(0x45),2)) .. (_EQI[7]("YVqGqbtA",(0x45),2)))]={range=(0x1f40-0x1e78),behind=(0xd*0x1+0x3)},
[((_EQI[7]("RDRVADARffGY",(0x5c),1)) .. (_EQI[7]("cXcefbAVbtqs",(0x5c),1)) .. (_EQI[7]("VWVtDcbYbAYG",(0x5c),1)) .. (_EQI[7]("sAVtDRbYbqYD",(0x5c),1)))]={range=(0x7*0xe+0x2),behind=(0xd*0x1+0x3)},
[((_EQI[7]("qeWGtfWeWAWb",(0xeb),4)) .. (_EQI[7]("tstAWAWszWeW",(0xeb),4)) .. (_EQI[7]("zAzXzYzezceG",(0xeb),4)) .. (_EQI[7]("VtzXzWzqzeeY",(0xeb),4)))]={range=(0x25*0x5+0xf),behind=(0x309-0x2f1)},
[((_EQI[7]("XeXDbDDqYA",(0x9),6)) .. (_EQI[7]("GRXzbADsYf",(0x9),6)) .. (_EQI[7]("ccADAVfDGt",(0x9),6)) .. (_EQI[7]("ceADAzfqGX",(0x9),6)) .. (_EQI[7]("AYAcfqGA",(0x9),6)))]={range=(0xfa0-0xf3c),behind=(0x2ff-0x2b4)},
[((_EQI[7]("qcWDtXWcWGWqsssA",(0xed),4)) .. (_EQI[7]("ttWGzfefeYeWeWRD",(0xed),4)) .. (_EQI[7]("VWzDzszReGeXeRRG",(0xed),4)))]={range=(0x7*0x2+0x1a),behind=(0x36e-0x35a)}
}
local _hOF={
firstskill={((_EQI[7]("sRVGzYeYVsWXRtRYcVAWAccq",(0x4e),6))),((_EQI[7]("bXYqbcqWtsztttttWDteWzsYeX",(0xdf),2))),((_EQI[7]("zescceAcfXfVfcGYfV",(0x29),6)) .. (_EQI[7]("AGAcfAfYcbezXXDX",(0x29),6))),((_EQI[7]("WbqDtDqqtqeDsYtsWfWcsGse",(0xd7),4))),((_EQI[7]("XAADXXXDXYDGDD",(0x7a),1))),((_EQI[7]("qfqttqWXtXbWsesRVeeGVq",(0x91),6))),((_EQI[7]("zAzVzRRtcfRWeXVsfqffGfGsXzfG",(0x27),6))),((_EQI[7]("bVYqYqqzYDYAYtYDGAsetcWVWt",(0xf2),5)))},
secondskill={((_EQI[7]("zWVceVeReRARXtRzcqAAAAXs",(0x7d),2))),((_EQI[7]("WXsfsbeVAtzGzDzReAetRRRVcqfA",(0x91),2))),((_EQI[7]("DzbDbzYtXRGbqztYtWWeWVsWsVWY",(0xaa),6))),((_EQI[7]("DtbqbtqescqGYcqVqDtYtqWqWcVq",(0xea),2))),((_EQI[7]("tGeYzqReRtfAAbAV",(0x32),1))),((_EQI[7]("bcYXYeDs",(0xf0),6)) .. (_EQI[7]("YAYsYfYz",(0xf0),6)) .. (_EQI[7]("AzbsqDqA",(0xf0),6)) .. (_EQI[7]("DcYXqXbq",(0xf0),6)) .. (_EQI[7]("YtYXYc",(0xf0),6))),((_EQI[7]("GbqqGVszRGAYVqztzeccqXbY",(0x6d),3)) .. (_EQI[7]("tYsVqzVADXDDezAebRVXRb",(0x6d),3))),((_EQI[7]("ftGAbsDRYWYbYWWetfcWtqeYefzR",(0xa4),1)))},
thirdskill={((_EQI[7]("AYcYcDcGAt",(0x55),4))),((_EQI[7]("VtzDVVebVXWbcfsRAGcRfYfWGWAb",(0x3a),6))),((_EQI[7]("GGqtXfebAVWbfzfGYVcG",(0x29),3))),((_EQI[7]("AWcRAbcqczfAAt",(0x58),4))),((_EQI[7]("eVRVcqcecDseeWRVRbRz",(0x30),5))),((_EQI[7]("sqVfttYRzVzReGRfRVcGcYRY",(0x61),6))),((_EQI[7]("zssRVtVRzzfYctefecRDRYRY",(0x19),4))),((_EQI[7]("VDGVGAqbbWzXDWDcqDRVqAfqGesA",(0x2a),3)))},
fourthskill={((_EQI[7]("VAtYRXRfRecsRY",(0x64),6)) .. (_EQI[7]("sAtYeXRYcARect",(0x64),6)) .. (_EQI[7]("eteDRzRcccAG",(0x64),6))),((_EQI[7]("XVAefsfsGtGYXbGeDXteYGDGDWbW",(0x7c),4))),((_EQI[7]("XWGYtbsfVbzRAetW",(0xd2),3))),((_EQI[7]("ARfWGXGYGbbc",(0x54),2)) .. (_EQI[7]("fWXbYcXfGqXV",(0x54),2)) .. (_EQI[7]("fXGXGDGeGVGc",(0x54),2))),((_EQI[7]("qtbDbXYfVGWbqVqbqs",(0xba),4))),((_EQI[7]("ctbAqWVAtWGAYtRG",(0x48),3))),((_EQI[7]("VYWRWWWfeGsWtbWVWbWq",(0x7f),5))),((_EQI[7]("DGGbXqGtqcXtWAYbbbDebVbe",(0x8e),4)))}
}
local _WBm={
[((_EQI[7]("efebRWcWeeVYAVAWfRGzXGfs",(0x2b),6)))]=(0x5*0x2+0xb),
[((_EQI[7]("fqGtbtbeqDqRYDeYVRVeVVsqzq",(0xa1),1)))]=((19+0x2af)-0x2af),
[((_EQI[7]("AefffWfeGDfW",(0x2b),6)) .. (_EQI[7]("VcfYGYAfRXXf",(0x2b),6)) .. (_EQI[7]("fVGtGWGcAR",(0x2b),6)))]=((17+0x104)-0x104),
[((_EQI[7]("GtAeXbXDbGAeqXYqqDWAtqVs",(0x84),1)))]=(18.5+0x0),
[((_EQI[7]("eAVGVXfbGDbqeD",(0xaf),3)))]=(18.6+0x1-0x1),
[((_EQI[7]("WfWsWVWcVccWVbzDzbzARV",(0xbc),2)))]=(21.5+0x1-0x1),
[((_EQI[7]("zDcYRzfffcAXbDXXAcfWfsADAbXs",(0xbb),5)))]=(0x4*0x2+0xe),
[((_EQI[7]("eVzfsYeRzqeWqcfbRVYAfYAzGf",(0xea),3)))]=(0x23f-0x228),
[((_EQI[7]("WzAzDsRVVs",(0x71),3)) .. (_EQI[7]("seseRVDsVt",(0x71),3)) .. (_EQI[7]("GzYzsWfcet",(0x71),3)) .. (_EQI[7]("AzcsWVVt",(0x71),3)))]=(0x5*0x2+0x9),
[((_EQI[7]("GDXYXYXfDqYq",(0x45),2)) .. (_EQI[7]("GDGbXbXebbWX",(0x45),2)) .. (_EQI[7]("XeqqXsXqDXXz",(0x45),2)) .. (_EQI[7]("GsXeDAXsXc",(0x45),2)))]=((22+0xf)-0xf),
[((_EQI[7]("YXDADsDtYsqGqqqVXGDeqWqVqbqq",(0xe9),5)))]=(18.3+0x0),
[((_EQI[7]("YbVVefVbVWXXzWqceDWVXADqAeXA",(0xba),3)))]=(21.5*1.0),
[((_EQI[7]("GzARAWffAYXAGVXq",(0xc7),5)))]=(24.3+0x0),
[((_EQI[7]("qeDebVbzDXAeYWDVDfDAYtqR",(0xe0),5)))]=(23.2+0x1-0x1),
[((_EQI[7]("qbtXtqVeRssDsYVAVGVseAzeeWcG",(0xaf),2)))]=(0x1be-0x1a9),
[((_EQI[7]("DDYDWYtGseVWseeWzeVeeVRsfbAG",(0xe0),1)))]=(0xa*0x2+0x1),
[((_EQI[7]("qsDDRzWqXe",(0xf7),3)))]=(0x3*0x2+0x5),
[((_EQI[7]("YtDADzDVbcbqsqYAVtWYqAtYqWtf",(0xac),4)))]=(17.8+0x0),
[((_EQI[7]("bWXDXzXYXbWDYYbYbDbD",(0x97),4)))]=(0x138-0x11e),
[((_EQI[7]("RVRARqeWeRcGRs",(0x3a),4)))]=(22.3+0x1-0x1),
[((_EQI[7]("WbVesesqsGRXWXefeVes",(0x95),5)))]=(21.7+0x0),
[((_EQI[7]("ssVARWfXzYeXecRARYRccVfV",(0x8d),2)))]=(0x5*0x3+0x3),
[((_EQI[7]("cbGsAXYtDfbDAVRDVecGRsYX",(0xa9),3)))]=(25.7+0x0),
[((_EQI[7]("VVtftcWftzssVXVWVAcftsVWsqVb",(0x8),5)))]=(15.7*1.0),
[((_EQI[7]("DeYqYXDqGztWtXqf",(0xd0),6)))]=(19.5+0x0),
[((_EQI[7]("RbVqzDze",(0x26),4)) .. (_EQI[7]("VVVzzVzX",(0x26),4)) .. (_EQI[7]("zbAcRfef",(0x26),4)) .. (_EQI[7]("VbVezVzR",(0x26),4)) .. (_EQI[7]("zbzf",(0x26),4)))]=(18.5*1.0),
[((_EQI[7]("sGGfqzzWqGXbGfAcft",(0x83),3)))]=(24.8+0x0),
[((_EQI[7]("YsbzqXqVqf",(0xb9),1)) .. (_EQI[7]("fWqcqsqfYs",(0xb9),1)) .. (_EQI[7]("bqDtXcbfYs",(0xb9),1)) .. (_EQI[7]("DzDGYVqqqq",(0xb9),1)))]=(18.7*1.0),
[((_EQI[7]("bDbAbbtfVtqsqAtDtftcteWWWteG",(0xe1),2)))]=(20.7*1.0),
[((_EQI[7]("RXReRVccfVbGAYbWARGWGXDz",(0x5c),2)))]=(18.5+0x1-0x1),
[((_EQI[7]("zsAbcARsDbzDGeAYRXeR",(0xa5),3)))]=(0x34d-0x337),
[((_EQI[7]("zVebzzRDRAcDceRV",(0x61),6)))]=(0x3*0x2+0xf)
}
if(((2566*1041+3)%27)==0xb)then end
local LaQ9={
firstskill=(0xff-0xff),
secondskill=(0x0-0x0),
thirdskill=(0x12b-0x12b),
fourthskill=(0xfc-0xfc)
}
local OvWK={
[((_EQI[7]("qbtVtDtVsDWDVfst",(0xde),2)) .. (_EQI[7]("VbzAzYzceYeGscVf",(0xde),2)) .. (_EQI[7]("VtVqVRzWzceYeVRD",(0xde),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("bRDVbRDGbXYRqcYX",(0xe8),5)) .. (_EQI[7]("DbDefzAzAcGzGsGX",(0xe8),5)) .. (_EQI[7]("fsfcfcfDfDGbGsGq",(0xe8),5)))]=((not(0x1==0x0))),
[((_EQI[7]("fDAVGVfRXq",(0x32),6)) .. (_EQI[7]("AbfXGqGfXt",(0x32),6)) .. (_EQI[7]("efeVRGRVcc",(0x32),6)) .. (_EQI[7]("eDeeRDcXcW",(0x32),6)) .. (_EQI[7]("RfRYcXcV",(0x32),6)))]=((0x0==0x0)),
[((_EQI[7]("YtqbYzqAqe",(0xf1),5)) .. (_EQI[7]("YWqGYAqtYs",(0xf1),5)) .. (_EQI[7]("GAXtXVGAXz",(0xf1),5)) .. (_EQI[7]("GcGYGDGAXW",(0xf1),5)) .. (_EQI[7]("GsGRGzGW",(0xf1),5)))]=((1<2)),
[((_EQI[7]("sRbfqGtbqY",(0xae),3)) .. (_EQI[7]("ecefVGcbYY",(0xae),3)) .. (_EQI[7]("VsbDAqbfcG",(0xae),3)) .. (_EQI[7]("AszDeYeAqG",(0xae),3)) .. (_EQI[7]("fDRYtAfG",(0xae),3)))]=(((2-1)==0x1)),
[((_EQI[7]("VtsbVzsAzezt",(0x19),5)) .. (_EQI[7]("scVXsesbtDWD",(0x19),5)) .. (_EQI[7]("RbcYcYcXtqte",(0x19),5)) .. (_EQI[7]("cGcccYcbtztz",(0x19),5)))]=((not(0x1==0x0))),
[((_EQI[7]("eecGRfcecA",(0x4b),4)) .. (_EQI[7]("ezRcRbcbcc",(0x4b),4)) .. (_EQI[7]("fbGbGsGeXf",(0x4b),4)) .. (_EQI[7]("fzGDGGGtGR",(0x4b),4)) .. (_EQI[7]("fWfRGtGt",(0x4b),4)))]=((1<2)),
[((_EQI[7]("WYVbVGezzXeAcXcefbAVbtqs",(0xe),1)) .. (_EQI[7]("zVRYcttRtbWGsRVzDtbsbqYX",(0xe),1)))]=((1<2)),
[((_EQI[7]("RqRfctAfctftAVGD",(0x45),6)) .. (_EQI[7]("stsRVYVezYesAefV",(0x45),6)) .. (_EQI[7]("sbVDVtzXzseqeeRb",(0x45),6)))]=((0x0==0x0)),
[((_EQI[7]("GqGfXtDfXtbtDVYD",(0x5),6)) .. (_EQI[7]("RtRRcYceAYfsDebV",(0x5),6)) .. (_EQI[7]("RqcAcbAGAefYfVGG",(0x5),6)))]=((0x0==0x0)),
[((_EQI[7]("ezetVbVqVXzWzGzWRGeGRcRY",(0xa0),2)) .. (_EQI[7]("etRARGRVcqcWczAzARftGAGW",(0xa0),2)))]=((0x0==0x0)),
[((_EQI[7]("eqRzeVcqRsRcAGct",(0x45),4)) .. (_EQI[7]("RARsfWGWGRXfXbXY",(0x45),4)) .. (_EQI[7]("ftfYGffcGVXfGcXD",(0x45),4)))]=(((2-1)==0x1)),
[((_EQI[7]("eGeWcGRGcccY",(0x90),2)) .. (_EQI[7]("fYfGRccfReAX",(0x90),2)) .. (_EQI[7]("fffDfeGtXAXW",(0x90),2)) .. (_EQI[7]("fDfbfsGbGWXq",(0x90),2)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("YDcGGfGRXess",(0x72),3)) .. (_EQI[7]("sfYYqfXcbzeV",(0x72),3)) .. (_EQI[7]("XAVYADWsAtqc",(0x72),3)) .. (_EQI[7]("DAVYqDXsqtAR",(0x72),3)))]=(((2-1)==0x1)),
[((_EQI[7]("eWRReecWRzcfADcsAsfDDXbX",(0x47),4)) .. (_EQI[7]("fzfcGGGtGYXAXGXbDXDYDtbG",(0x47),4)))]=((1<2)),
[((_EQI[7]("cWAGcWfWAzGb",(0x44),6)) .. (_EQI[7]("VbzWczAsfRft",(0x44),6)) .. (_EQI[7]("VzzYzVeDeVRG",(0x44),6)) .. (_EQI[7]("VczDzReXRARz",(0x44),6)))]=((1<2)),
[((_EQI[7]("VzefzAezzceD",(0x2a),4)) .. (_EQI[7]("zWVczceWAtft",(0x2a),4)) .. (_EQI[7]("ccAGAbAtfGfY",(0x2a),4)) .. (_EQI[7]("czcsAGAsAVfb",(0x2a),4)))]=((not(0x1==0x0))),
[((_EQI[7]("ARfVARfGAXfRAcfXAeAbYDqD",(0x40),5)) .. (_EQI[7]("bXDtDGDXDAbWbtbDbfbYYWYz",(0x40),5)))]=((not(0x1==0x0))),
[((_EQI[7]("tttcWtVGVbzszWRV",(0xf8),1)) .. (_EQI[7]("WXtWesczRWttWtsc",(0xf8),1)) .. (_EQI[7]("zseReYRXcftWWWst",(0xf8),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("bbqtqbYftAWbVzVteYeYWcVq",(0xcb),1)) .. (_EQI[7]("AtGVXWXAzqeARRcWtWtDWDsf",(0xcb),1)))]=((1<2)),
[((_EQI[7]("qRYVqRYGqX",(0xf8),5)) .. (_EQI[7]("qcYzqGYsYD",(0xf8),5)) .. (_EQI[7]("XYGYGWXGXD",(0xf8),5)) .. (_EQI[7]("XzXeXRXAXD",(0xf8),5)) .. (_EQI[7]("XbXtXbXf",(0xf8),5)))]=(((2-1)==0x1)),
[((_EQI[7]("tstDWVsDWVVVsRzq",(0xa2),6)) .. (_EQI[7]("DtbXbWYAYWqeVAVR",(0xa2),6)) .. (_EQI[7]("DYDcbeYYYeqDtbtR",(0xa2),6)))]=((not(0x1==0x0))),
[((_EQI[7]("bzYRbfVGAbXY",(0xee),3)) .. (_EQI[7]("WWcsAfsXYDDq",(0xee),3)) .. (_EQI[7]("ftXseDqYXARX",(0xee),3)) .. (_EQI[7]("GtAsqDsYXAXG",(0xee),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("eAceRDctRbRA",(0xad),5)) .. (_EQI[7]("zqRVcbceszVz",(0xad),5)) .. (_EQI[7]("tesRstsssXsD",(0xad),5)) .. (_EQI[7]("WVsYsVscsRsD",(0xad),5)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("sRzXVGzRzfzY",(0x1c),4)) .. (_EQI[7]("VVVfzfzVcsAs",(0x1c),4)) .. (_EQI[7]("cfcDcYczccAG",(0x1c),4)) .. (_EQI[7]("RqcfcqcVczAG",(0x1c),4)))]=((0x0==0x0)),
[((_EQI[7]("DqDsYXYcqGtqtGsR",(0xbd),1)) .. (_EQI[7]("bzDzGfGfGRzbeGRt",(0xbd),1)) .. (_EQI[7]("AzftGGXeXfzYeqRc",(0xbd),1)))]=((not(0x1==0x0))),
[((_EQI[7]("fXGWGGGWDGXGDcDY",(0x40),2)) .. (_EQI[7]("bYbWYDYeqDqADeDc",(0x40),2)) .. (_EQI[7]("bqbYbcYsYeqYqztD",(0x40),2)))]=(((2-1)==0x1)),
[((_EQI[7]("cARsAfAsAfGffDGe",(0x3c),6)) .. (_EQI[7]("sRVsVczYzcRXfYGD",(0x3c),6)) .. (_EQI[7]("scVszbzzeWRfRqcD",(0x3c),6)))]=((not(0x1==0x0))),
[((_EQI[7]("bYYVbsqYYWYRtfqqtqWfzAeA",(0xc4),4)) .. (_EQI[7]("WWWzWesDsVVAVAVXVVVcztzq",(0xc4),4)))]=((not(0x1==0x0))),
[((_EQI[7]("XtVWYtctGWGtXWst",(0x70),3)) .. (_EQI[7]("YztzDzXezeAzbWfW",(0x70),3)) .. (_EQI[7]("czczGzDzXzVztzVz",(0x70),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("ARGqfqXDGV",(0x5b),2)) .. (_EQI[7]("fefcfVXfGs",(0x5b),2)) .. (_EQI[7]("DVbqYAYqYX",(0x5b),2)) .. (_EQI[7]("bfbDbYYXYz",(0x5b),2)) .. (_EQI[7]("bYbqYfYV",(0x5b),2)))]=(((2-1)==0x1)),
[((_EQI[7]("YYqsseVVzczWRARWRAAAcXAz",(0x5d),6)) .. (_EQI[7]("YsqbqstGWAWzsGsqVDVRzGzW",(0x5d),6)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("RzAAXXDfbbDcYYYcYYtYqWWG",(0xd7),6)) .. (_EQI[7]("cGcqAfAWfsfRGDGcXWDDDtDc",(0xd7),6)))]=((0x0==0x0)),
[((_EQI[7]("DfDDYfYetztftAszsGestVtV",(0xbf),1)) .. (_EQI[7]("fzfqGcXWzYzbeYRscWtettWz",(0xbf),1)))]=((1<2)),
[((_EQI[7]("tXtssXWXVAsq",(0xdf),2)) .. (_EQI[7]("zqzXsAsGWRVD",(0xdf),2)) .. (_EQI[7]("VezqeAeVRfRs",(0xdf),2)) .. (_EQI[7]("zYzYeGeteWRb",(0xdf),2)))]=((_EQI[7]("tsbqsAfeqYfGXe",(0xf5),3)))
}
if _EQI[6](_EQI[10][5])~=560716775 then error(0x7e8c) end
local WnY={
[((_EQI[7]("RVRVcqcecRAsAzfYfcGsXA",(0x97),2)))]=((0x0==0x0)),
[((_EQI[7]("AWfVGsGqXezfeWReRWcYtY",(0xba),1)))]=((not(0x1==0x0))),
[((_EQI[7]("sAsYsqssszVDVzVVzqzzef",(0xcd),4)))]=((1<2)),
[((_EQI[7]("WGWtWesqseVGVYzAzWeDes",(0xed),2)))]=((not(0x1==0x0))),
[((_EQI[7]("WcWGsfVDDtbtbYYfqGAtfD",(0x44),1)))]=((0x0==0x0)),
[((_EQI[7]("eAtDztAzAAYDztXzzAYDXt",(0xd4),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("VzzseGeVRDRVcbAfAXAefD",(0x14),6)))]=((1<2)),
[((_EQI[7]("sRVqVszWzseVRAReRccWAA",(0x28),6)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("cARDqtbztAcDctbzbAsDet",(0x34),3)))]=((1<2)),
[((_EQI[7]("XGztRYGzestAbRtDRGVtbY",(0xba),3)))]=((1<2)),
[((_EQI[7]("GRXfDADXbAbVYbYeqGqVtG",(0xa6),6)))]=(((2-1)==0x1)),
[((_EQI[7]("VczYebebRDRDRscGceADAe",(0xba),2)))]=(((2-1)==0x1)),
[((_EQI[7]("tbtbWRWVWzWqWAsesbsfsX",(0x24),5)))]=((not(0x1==0x0))),
[((_EQI[7]("qAqXqGqqqRtstYWGWAWssX",(0x9d),4)))]=((1<2)),
[((_EQI[7]("GtADWAszAtsDfAzzWtGDGA",(0xcc),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("XVXXXbXGztzczVzXzXeseV",(0xf9),5)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("AfftftfGfefAGtGsGVGzGG",(0xe6),5)))]=((1<2)),
[((_EQI[7]("fefzfDfqfAGcGVGfGeGGXc",(0xe8),5)))]=((1<2)),
[((_EQI[7]("sXVAVszfzVzReYRXRscYcV",(0x2d),6)))]=((not(0x1==0x0))),
[((_EQI[7]("efssWXtDWeXYVctAXWGGsV",(0x47),3)))]=((not(0x1==0x0))),
[((_EQI[7]("RfcVcccYcfcDtRtttetbtb",(0x96),5)))]=((1<2)),
[((_EQI[7]("GbGbGVXDXbXsDGDWDsbAbq",(0x52),4)))]=((0x0==0x0)),
[((_EQI[7]("fqbYGbcDtVbsXWstbcXRVe",(0x51),3)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("eXRWRWRzRDRfRXcWcccRcD",(0x8d),5)))]=((0x0==0x0)),
[((_EQI[7]("qGAfffGDXYXYzAeARRctcG",(0xaf),1)))]=(((0x1+0x0)==0x1)),
[((_EQI[7]("VWVGVsDqDbDeDADGDtbzbs",(0xba),5)))]=(((2-1)==0x1)),
[((_EQI[7]("GXXtXDXfXcXqXqzzzszRzz",(0x75),5)))]=((0x0==0x0)),
[((_EQI[7]("eRebRecAtGWzWtsDVGDzbD",(0x3),1)))]=(((2-1)==0x1))
}
if _EQI[6](_EQI[10][6])~=514265906 then error(0x7ac4) end
local _vIppX={
[((_EQI[7]("XGXeDADVbGbVYsqfqqqztY",(0xa2),6)))]=((not(0x1==0x0))),
[((_EQI[7]("ttfDtAzzfteDsAzzztWDDA",(0xac),3)))]=(((0x1+0x0)==0x1))
}
if _EQI[6](_EQI[10][1])~=1213313017 then error(0xef4a) end
local oIrq={
[((_EQI[7]("RqRRRectczAfAVfGfVGYGz",(0x9b),2)))]=(1.8+0x1-0x1),
[((_EQI[7]("fVfbfffGGsGzGVGAGfXqXR",(0xe9),5)))]=(1.9+0x1-0x1),
[((_EQI[7]("YqYqYAqWqzqAqfqqAtAsAf",(0xd3),5)))]=(0.5+0x1-0x1),
[((_EQI[7]("XsDbDVbYbWbeYqYeqtqctt",(0x3f),2)))]=(1.0*1.0),
[((_EQI[7]("XRtAVsYzGYqtXGXDeRqAVs",(0x56),3)))]=(0.4+0x0),
[((_EQI[7]("VRzGzXzezVeYeDRARYRDRW",(0xeb),4)))]=(0.6+0x1-0x1),
[((_EQI[7]("AefffGfzfsGbGbXAGeXGXt",(0x3a),4)))]=(0.6*1.0),
[((_EQI[7]("XccYWesDcXYsGfRtzqqRVb",(0x59),3)))]=(0.5*1.0),
[((_EQI[7]("sqsRVXVRzqzRzRebeRRbcG",(0xd5),2)))]=(0.9+0x0),
[((_EQI[7]("stszVXVcVczezzebRGRGcA",(0xd7),2)))]=(0.6+0x0),
[((_EQI[7]("DDbRYRqcqDAzfGGsXzXbzA",(0x7d),1)))]=(0.8*1.0),
[((_EQI[7]("XYXVDbDebRYGYtqXqetttz",(0x9c),6)))]=(0.7+0x1-0x1)
}
if(((1700*1192+4)%87)==0x1d)then end
local _JsgkK={
[((_EQI[7]("WssqefeGzc",(0x1a),1)) .. (_EQI[7]("VfsbeWcAzs",(0x1a),1)) .. (_EQI[7]("VfsYeczbze",(0x1a),1)) .. (_EQI[7]("Vqsbcqeb",(0x1a),1)))]=((0x0==0x0))
}
local function _b25(giq)
if(((1497*1102+3)%90)>=0x5a)then end
local ojIR={}
for Nj5FT,QEair in pairs(game.Players:GetPlayers())do
if QEair~=QjPXj then
local _rnT8v=QEair.Character
if(((1246*3828+2)%66)==0x8)then end
if _rnT8v then
local M4Gy=_rnT8v:FindFirstChild(((_EQI[7]("AbWXRfscszcW",(0x82),3)) .. (_EQI[7]("VDtXAfbzVeRV",(0x82),3)) .. (_EQI[7]("VAbRReqt",(0x82),3))))
if M4Gy and(M4Gy.Position-X85H.Position).Magnitude<=giq then
table.insert(ojIR,QEair)
end
end
end
end
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xed90) end
return ojIR
end
local function _yzhP(hZ2,_R3LrU)
if _EQI[6](_EQI[10][3])~=1732291930 then error(0x33db) end
local _Pm2=hZ2.CFrame.lookVector
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x425f) end
local AOu=(_R3LrU.Position-hZ2.Position).unit
return _Pm2:Dot(AOu)>(0.5*1.0)
end
if(((317*3282+1)%61)>=0x3d)then end
local function HCF()
if(((2875*926+4)%16)>=0x10)then end
local C2V8=tick()
if(((171*40+5)%80)==0xd)then end
if C2V8-FMO3g<(0.1+0x0)then
return
end
local _JHlU=_b25(E0a)
if(((1803*4075+4)%82)==0x4e)then end
for Giu,m3aFW in pairs(_JHlU)do
local jvOoe=m3aFW.Character
if jvOoe then
local NG2b=jvOoe:FindFirstChild(((_EQI[7]("GDczAWfsfGfY",(0x68),4)) .. (_EQI[7]("AXAeGDAzffff",(0x68),4)) .. (_EQI[7]("fzfAADAq",(0x68),4))))
if NG2b then
if(_mqgI9==((_EQI[7]("zXVYeW",(0x15),3)))or _yzhP(X85H,NG2b))then
for oQf,pJ5VF in pairs(jvOoe:FindFirstChildOfClass(((_EQI[7]("tztRtcWqsVsYsbeW",(0xd7),2)))):GetPlayingAnimationTracks())do
local awo8=pJ5VF.Animation.AnimationId
if _EQI[6](_EQI[10][5])~=560716775 then error(0x4d7a) end
local _rwwu=_G9hPw[awo8]
if _EQI[6](_EQI[10][6])~=514265906 then error(0xb15d) end
if _rwwu then
local kwNx=(type(_rwwu)==((_EQI[7]("XDDzbADVbq",(0xa4),4)))and _rwwu.behind)or(0xa*0x1+0x8)
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x6c17) end
local T9m=NG2b.Position-NG2b.CFrame.lookVector*kwNx+Vector3.new(math.random(-(0x1f0-0x1ef),(0x276-0x275)),(0x0-0x0),math.random(-(0x25d-0x25c),(0xc8-0xc7)))
if(((605*2430+1)%64)>=0x40)then end
X85H.CFrame=CFrame.new(T9m)
FMO3g=C2V8
if(((1572*1203+5)%13)>=0xd)then end
return
end
end
end
end
end
end
end
local Rr2L=game:GetService(((_EQI[7]("DqYsXfWbfseRRYctXRWf",(0x4b),3))))
local function iTc()
local _cTI9
if(((3758*2936+4)%14)>=0xe)then end
_cTI9=Rr2L.Heartbeat:Connect(function()
if _Gtnh then
HCF()
else
_cTI9:Disconnect()
end
end)
end
if(((1621*1917+5)%26)==0x7)then end
local function _jnX(l4O)
_zTJ=l4O
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xe499) end
X85H=_zTJ:WaitForChild(((_EQI[7]("WeXRfGGY",(0x5d),3)) .. (_EQI[7]("zeqRVXDD",(0x5d),3)) .. (_EQI[7]("zzfRVXtq",(0x5d),3)) .. (_EQI[7]("zzzcbXsq",(0x5d),3))))
if _Gtnh then
iTc()
end
end
QjPXj.CharacterAdded:Connect(_jnX)
if(((18*2164+1)%67)==0x3f)then end
local function _vF62(sEyD)
local aF5=sEyD:FindFirstChildOfClass(((_EQI[7]("GVXWDtbADzYfqGDR",(0xf1),6))))
if(((2883*211+6)%92)==0x22)then end
if aF5 then
for _UWGf,_mtK in pairs(aF5:GetPlayingAnimationTracks())do
if OvWK[_mtK.Animation.AnimationId]then
return OvWK[_mtK.Animation.AnimationId]
end
end
end
return(((0x1-0x1)==0x2))
end
if _EQI[6](_EQI[10][3])~=1732291930 then error(0xb77f) end
local function _xDjkC(_u8f,O6M,PNk9Z)
if(((90*2012+5)%28)==0xa)then end
local Psx=O6M.Character
if Psx then
local cjGMJ=Psx:FindFirstChild(((_EQI[7]("eGzezzAA",(0xb0),2)) .. (_EQI[7]("zcefeGes",(0xb0),2)) .. (_EQI[7]("VczVeGcY",(0xb0),2)) .. (_EQI[7]("VcztRAct",(0xb0),2))))
local _JQ9z=_u8f.Character:FindFirstChild(((_EQI[7]("bsqAWbtsVAVR",(0xe0),1)) .. (_EQI[7]("qVYfsstDVfsb",(0xe0),1)) .. (_EQI[7]("DGYDtsWc",(0xe0),1))))
if cjGMJ and _JQ9z then
local cKuMz=cjGMJ.CFrame.lookVector*-PNk9Z
if(((408*1555+1)%20)==0xf)then end
_JQ9z.CFrame=CFrame.new(cjGMJ.Position+cKuMz,cjGMJ.Position)
end
end
end
local function _rI7(O4v,_DcZS)
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x5da6) end
local _A1FC9=O4v.Character
if _A1FC9 then
local hbkA=O4v.Backpack
if _EQI[6](_EQI[10][5])~=560716775 then error(0xd715) end
local lyG=workspace:FindFirstChild(((_EQI[7]("RXzVRXRe",(0x43),1))))
if hbkA and lyG then
for ut9R,WK5 in pairs(_hOF[_DcZS])do
local GLmc8=hbkA:FindFirstChild(WK5)or _A1FC9:FindFirstChild(WK5)
if GLmc8 then
_A1FC9.Humanoid:EquipTool(GLmc8)
if(((3390*1537+2)%88)>=0x58)then end
local rdizt={
[((1+0x1e3)-0x1e3)]={
[((_EQI[7]("tAWAWYWtsRWb",(0xaf),6)))]=((not(0x1==0x0))),
[((_EQI[7]("DtGbXtXG",(0x8b),4)))]=((_EQI[7]("YGDRbGDWqcbVYXYRYV",(0xaa),4)))
}
}
if _EQI[6](_EQI[10][6])~=514265906 then error(0xa6ee) end
game:GetService(((_EQI[7]("zYeDsXYARcXect",(0x2),3)))).LocalPlayer.Character.Communicate:FireServer(unpack(rdizt))
wait((0.02+0x0))
local xLNie={
[(0x21-0x20)]={
[((_EQI[7]("etRsRXfG",(0x9f),2)))]=((_EQI[7]("tffYtcGYWzzGXVcG",(0xc9),3)) .. (_EQI[7]("RfVqbcDDfecGDttA",(0xc9),3))),
[((_EQI[7]("sefqXfbVsbce",(0xd6),3)))]=(((2-1)==0x1))
}
}
game:GetService(((_EQI[7]("WssGVYsWztzDRq",(0xc1),2)))).LocalPlayer.Character.Communicate:FireServer(unpack(xLNie))
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x17d0) end
_A1FC9.Humanoid:UnequipTools()
if _WBm[WK5]then
LaQ9[_DcZS]=tick()
wait(_WBm[WK5])
end
end
end
end
end
end
local function _VUqib(iHXwx)
if(((3951*621+5)%55)==0x8)then end
local trzu=game:GetService(((_EQI[7]("fqsRsDzzeGRVWX",(0x69),3)))):GetPlayers()
local ADh=nil
if(((3123*1609+6)%22)==0xc)then end
local YvmaB=math.huge
if(((2902*2032+1)%46)==0x12)then end
for dg5K,_fnXtX in pairs(trzu)do
local iniL=string.len(_fnXtX.Name)+string.len(iHXwx)-(0x17e-0x17c)*string.len(_fnXtX.Name:sub((0xc-0xb),string.len(iHXwx)))
if(((528*2309+3)%32)>=0x20)then end
if iniL<YvmaB then
YvmaB=iniL
ADh=_fnXtX
end
end
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xeba3) end
return ADh
end
local function b5ug()
local WQA=game:GetService(((_EQI[7]("zteAzzRWesRReV",(0x6c),6)))).LocalPlayer
if _EQI[6](_EQI[10][3])~=1732291930 then error(0x46c8) end
local _aVg5
while((0x0==0x0))do
wait((0.02+0x1-0x1))
if RTN then
_aVg5=RTN
else
if(((2743*592+2)%48)>=0x30)then end
if not _aVg5 or not _aVg5.Character or not _aVg5.Character:FindFirstChild(((_EQI[7]("ttzteqeY",(0x1e),5)) .. (_EQI[7]("sReGeXeX",(0x1e),5)) .. (_EQI[7]("WGeGebzX",(0x1e),5)) .. (_EQI[7]("WAezztzX",(0x1e),5))))or _aVg5.Character:FindFirstChildOfClass(((_EQI[7]("WAWRseVbVfzYeqVX",(0x8c),6)))).Health<=(0xb4-0xb4)then
local _e2Jpo=game:GetService(((_EQI[7]("fccRezszcsbVDV",(0xb1),3)))):GetPlayers()
repeat
_aVg5=_e2Jpo[math.random(((1+0x2bb)-0x2bb),#_e2Jpo)]
until _aVg5~=WQA and _aVg5.Character and _aVg5.Character:FindFirstChild(((_EQI[7]("qcbcqAqfYeWWtAVt",(0xbb),1)) .. (_EQI[7]("YbDbqGYDbXWqWVst",(0xbb),1))))and(not OjW or not WQA:IsFriendsWith(_aVg5.UserId))
end
end
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x40bc) end
if not WQA.Character or not WQA.Character:FindFirstChild(((_EQI[7]("eeRbcWcDcXGq",(0x89),2)) .. (_EQI[7]("etRDRVAcADAY",(0x89),2)) .. (_EQI[7]("RYRcAqfc",(0x89),2))))then
repeat wait()until WQA.Character and WQA.Character:FindFirstChild(((_EQI[7]("AsAzAefbGWGDGXbq",(0x59),2)) .. (_EQI[7]("csAXfVXXfYGGGWDe",(0x59),2))))
end
local function Ge27()
local gGrRz=tick()+(0x111-0x110)
while tick()<gGrRz do
_xDjkC(WQA,_aVg5,(0x198-0x18b))
if _EQI[6](_EQI[10][5])~=560716775 then error(0xddfb) end
wait((0.02*1.0))
end
end
if _vF62(_aVg5.Character)then
Ge27()
else
if(((2278*486+2)%63)==0x30)then end
_xDjkC(WQA,_aVg5,(0x3*0x1+0x0))
if _EQI[6](_EQI[10][6])~=514265906 then error(0x94bc) end
local _nYs={
[(0x30-0x2f)]={
[((_EQI[7]("qDqGtWYs",(0xd4),6)))]=((_EQI[7]("GDXXXDXtYtXRbXbVqV",(0x31),2))),
[((_EQI[7]("DcWAWRWAWsWY",(0xfd),5)))]=((not(0x1==0x0)))
}
}
game:GetService(((_EQI[7]("YebzDGYcYztRWz",(0xb5),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(_nYs))
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x5a25) end
local sK59f={
[(0x10-0xf)]={
[((_EQI[7]("RtzecDRD",(0x43),1)))]=((_EQI[7]("AzfVGqAqDfXzDDXD",(0xf),6)) .. (_EQI[7]("ARGbfzGWXWXVXfbX",(0xf),6))),
[((_EQI[7]("tqstsYsteGeR",(0x19),5)))]=((0x0==0x0))
}
}
if(((4075*953+2)%76)>=0x4c)then end
game:GetService(((_EQI[7]("RVeDRDefRsRGRY",(0x37),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(sK59f))
local bgOp=tick()
if _CTKG and(bgOp-LaQ9[((_EQI[7]("bzbRDYDGbsbtDXDzDRqX",(0xe1),5)))]>=_WBm[_hOF.firstskill[(0x324-0x323)]])then
coroutine.wrap(_rI7)(WQA,((_EQI[7]("XXGfDWbebbYqYzWXtftz",(0x9d),1))))
LaQ9[((_EQI[7]("tttcWWWRWesXsVVXzXze",(0xc5),2)))]=bgOp
end
if(((1307*2867+3)%60)==0x16)then end
if _OLRM and(bgOp-LaQ9[((_EQI[7]("XsGXbtAfWqzcWDseqGqVGf",(0xe9),3)))]>=_WBm[_hOF.secondskill[(0x2fe-0x2fd)]])then
coroutine.wrap(_rI7)(WQA,((_EQI[7]("XRGbbADWqqYttzWWtzVDsq",(0xa5),1))))
if(((3158*3094+3)%58)>=0x3a)then end
LaQ9[((_EQI[7]("bXqtqWqtqsqbqeYAYfYWYR",(0x6e),5)))]=bgOp
end
if RKP and(bgOp-LaQ9[((_EQI[7]("qXqstDtWttWRWqsqscss",(0xda),2)))]>=_WBm[_hOF.thirdskill[(0x4-0x3)]])then
coroutine.wrap(_rI7)(WQA,((_EQI[7]("DVbGbzYfYAqYYcqctqtG",(0x2),2))))
LaQ9[((_EQI[7]("fzGbGVXYDqDfbtbtYAqb",(0xf6),6)))]=bgOp
end
if Bczxa and(bgOp-LaQ9[((_EQI[7]("VAVWVczseVeWRRcbAfADAD",(0x59),6)))]>=_WBm[_hOF.fourthskill[(0x18-0x17)]])then
coroutine.wrap(_rI7)(WQA,((_EQI[7]("DDqAYWYVYGqVYXYYYXYVYt",(0xed),5))))
LaQ9[((_EQI[7]("qztXteWGWfsXWRsqsVVtzt",(0xca),2)))]=bgOp
end
end
end
end
local function _GAP(jcpJ,xm70)
if(((2656*1744+5)%35)>=0x23)then end
local N4IAk=game:GetService(((_EQI[7]("YWbGYGDcYtYAYD",(0xb5),4)))).LocalPlayer
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xcb6c) end
local gEB=N4IAk.Character or N4IAk.CharacterAdded:Wait()
local iY8=gEB:WaitForChild(((_EQI[7]("DGbqYtDD",(0xfb),6)) .. (_EQI[7]("DbbXYGYs",(0xfb),6)) .. (_EQI[7]("bbbWYGDR",(0xfb),6)) .. (_EQI[7]("bbbzbDDz",(0xfb),6))))
if _EQI[6](_EQI[10][3])~=1732291930 then error(0x485a) end
local _bEzt8=jcpJ.Character
if _bEzt8 then
local WLSBR=_bEzt8:FindFirstChild(((_EQI[7]("tRWYWGsqVtWD",(0xab),6)) .. (_EQI[7]("WXWqsAtzsqVb",(0xab),6)) .. (_EQI[7]("sbszsDWz",(0xab),6))))
if(((540*738+6)%23)==0x11)then end
if WLSBR then
local vwRsv=(iY8.Position-WLSBR.Position).Magnitude
return(_EQI[9])({9,1,9,2,13},{},vwRsv,xm70)
end
end
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x6874) end
return((not(0x0==0x0)))
end
local function JSP()
if(((1383*2626+4)%35)==0xa)then end
local tnWA=game:GetService(((_EQI[7]("VezbzfeRzcRXeA",(0x77),6)))).LocalPlayer
if _EQI[6](_EQI[10][5])~=560716775 then error(0xdad2) end
local _swDJ=tnWA.Character or tnWA.CharacterAdded:Wait()
if _EQI[6](_EQI[10][6])~=514265906 then error(0x972d) end
for pDg,K1wu in pairs(_swDJ.Humanoid:GetPlayingAnimationTracks())do
local ccasf=K1wu.Animation.AnimationId:match(((_EQI[7]("RfttWqXs",(0x97),3))))
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x7ce1) end
if WnY[ccasf]or _vIppX[ccasf]or oIrq[ccasf]then
return((1<2))
end
end
return((0x0==0x1))
end
if(((732*906+5)%30)==0xb)then end
local function wwkh()
if _EQI[6](_EQI[10][2])~=4128376012 then error(0x6fab) end
local _WfC=game:GetService(((_EQI[7]("GXAsXtXbbsDAbY",(0x7f),1)))).LocalPlayer
local Ly5ez=_WfC.Character or _WfC.CharacterAdded:Wait()
for rbQ,QM9j in pairs(Ly5ez.Humanoid:GetPlayingAnimationTracks())do
local _iPiro=QM9j.Animation.AnimationId:match(((_EQI[7]("tfzbVbVc",(0x2c),5))))
if(((2807*2803+3)%92)==0x1d)then end
if _JsgkK[_iPiro]then
return(((2-1)==0x1))
end
end
return(((1+1)==0x1))
end
local function LO4()
if _EQI[6](_EQI[10][3])~=1732291930 then error(0xdba9) end
local lZNbR=game:GetService(((_EQI[7]("RtcAADcqfYfGXb",(0x73),2))))
for z4ey9,Putzg in pairs(lZNbR:GetPlayers())do
if Putzg~=lZNbR.LocalPlayer then
local vEfB7=((2<1))
if(((2144*206+6)%67)>=0x43)then end
if _mqgI9==((_EQI[7]("DeRscq",(0x3b),3)))then
vEfB7=_GAP(Putzg,(0x20*0x1+0x12))
end
if(((2681*2700+2)%45)==0x8)then end
if vEfB7 then
local _kmNj=Putzg.Character
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x89d9) end
if _kmNj then
for jcUT,_bXJ in pairs(_kmNj.Humanoid:GetPlayingAnimationTracks())do
local df816=_bXJ.Animation.AnimationId:match(((_EQI[7]("tWtWbqWe",(0x36),2))))
if not JSP()then
if WnY[df816]then
local _Yg1j={
[((1+0x1c3)-0x1c3)]={
[((_EQI[7]("WfbqeeYf",(0xea),3)))]=((_EQI[7]("cDcVfAAsXXffGzDe",(0x60),2))),
[((_EQI[7]("sGqbsb",(0xee),3)))]=Enum.KeyCode.F
}
}
if _EQI[6](_EQI[10][5])~=560716775 then error(0xdfa0) end
game:GetService(((_EQI[7]("GXAzfzAWGGfsfR",(0x6f),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(_Yg1j))
wait((0.45*1.0))
if(((2791*2578+6)%63)==0x1d)then end
local _Yg1j={
[(0x1bf-0x1be)]={
[((_EQI[7]("cqAWAGXf",(0x80),2)))]=((_EQI[7]("VWYAsWqfDWsfqsbAqWGX",(0x68),3))),
[((_EQI[7]("DeYYqW",(0x7b),5)))]=Enum.KeyCode.F
}
}
game:GetService(((_EQI[7]("zRceRbARAcGcGX",(0x54),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(_Yg1j))
elseif _vIppX[df816]then
local _aWAo={
[(0x2fc-0x2fb)]={
[((_EQI[7]("sWtYWWWX",(0xec),4)))]=((_EQI[7]("DtqtDWztVsftAWWV",(0xd0),3))),
[((_EQI[7]("DVWYWc",(0xf2),1)))]=Enum.KeyCode.F
}
}
if(((742*2701+1)%49)>=0x31)then end
game:GetService(((_EQI[7]("GtftAWRttWqWes",(0x20),3)))).LocalPlayer.Character.Communicate:FireServer(unpack(_aWAo))
wait((0.9*1.0))
local _aWAo={
[(0x209-0x208)]={
[((_EQI[7]("YfbcqYbq",(0xe7),6)))]=((_EQI[7]("DeYYqWscWcWVWfWAWetR",(0x7b),5))),
[((_EQI[7]("XWGDfb",(0x80),4)))]=Enum.KeyCode.F
}
}
if(((1397*3641+2)%93)==0xa)then end
game:GetService(((_EQI[7]("qWqAYRqVWAWsst",(0xc9),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(_aWAo))
elseif oIrq[df816]then
local gxA8={
[((1+0x13d)-0x13d)]={
[((_EQI[7]("cXeARXee",(0x36),4)))]=((_EQI[7]("cRzeRGeRcXfffDGW",(0x3d),1))),
[((_EQI[7]("cqRGeX",(0x3e),4)))]=Enum.KeyCode.F
}
}
game:GetService(((_EQI[7]("zXRsftfbXsGAXY",(0x5f),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(gxA8))
wait(oIrq[df816])
if(((1746*1914+3)%27)>=0x1b)then end
local gxA8={
[(0x16-0x15)]={
[((_EQI[7]("qqDzqqYb",(0xc2),1)))]=((_EQI[7]("DfYGqebXWVWqWeWDtfts",(0xf9),5))),
[((_EQI[7]("sDtctA",(0xeb),4)))]=Enum.KeyCode.F
}
}
game:GetService(((_EQI[7]("RqzYczRWRYADfs",(0x3b),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(gxA8))
end
end
end
end
end
end
end
end
local function _Jtkm()
local UN7ab=game:GetService(((_EQI[7]("AszzzceARXYbbD",(0xae),3))))
for u22,fmn in pairs(UN7ab:GetPlayers())do
if fmn~=UN7ab.LocalPlayer then
local zJ5=((not(0x0==0x0)))
if _mqgI9==((_EQI[7]("XzXDzb",(0xe3),1)))then
zJ5=_GAP(fmn,((7+0x164)-0x164))
end
if(((2948*3808+1)%31)>=0x1f)then end
if zJ5 and not wwkh()then
local _Tyv={
[(0x60-0x5f)]={
[((_EQI[7]("AYftffDA",(0x71),2)))]=((_EQI[7]("cYcqAYfGcGGzGqGcfc",(0x24),6))),
[((_EQI[7]("ztsVVeVVVezW",(0x11),4)))]=(((2-1)==0x1))
}
}
if _EQI[6](_EQI[10][6])~=514265906 then error(0xb53b) end
game:GetService(((_EQI[7]("cDczctfbAYfsAq",(0x40),6)))).LocalPlayer.Character.Communicate:FireServer(unpack(_Tyv))
local A50Vj={
[(0x1d1-0x1d0)]={
[((_EQI[7]("qqDGDVDV",(0xe6),5)))]=((_EQI[7]("WGsqsczc",(0xdd),2)) .. (_EQI[7]("sXsDstet",(0xdd),2)) .. (_EQI[7]("WsstzGVA",(0xdd),2)) .. (_EQI[7]("sfWsVXVY",(0xdd),2))),
[((_EQI[7]("XVfzfGADAYAG",(0xc3),5)))]=((not(0x1==0x0)))
}
}
game:GetService(((_EQI[7]("qGbVYVbtqfYWYe",(0xbe),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(A50Vj))
end
end
end
end
task.spawn(function()
local qhk
qhk=Rr2L.RenderStepped:Connect(function()
if getgenv().AutoDodging==((0x0==0x0))then
pcall(function()
for _BUPiV,g6G6 in ipairs(workspace.Live:GetChildren())do
if g6G6:IsA(((_EQI[7]("AscbXzsqcz",(0xd7),3))))and g6G6:FindFirstChild(((_EQI[7]("zfVXWbYb",(0x1e),3))))and g6G6.Head:IsA(((_EQI[7]("eGzYVsVe",(0x1e),4))))and g6G6.Head.Name==((_EQI[7]("cYeDzbcX",(0x34),1)))and g6G6.Head~=game.Players.LocalPlayer.Character.Head then
if(g6G6.Head.Position-game.Players.LocalPlayer.Character.Head.Position).magnitude<=(0x145-0x12c)then
if g6G6:FindFirstChildOfClass(((_EQI[7]("qzqRqctqWVWYWbzW",(0xe7),2))))and g6G6:FindFirstChildOfClass(((_EQI[7]("WRqYtXWDtzWAWVsb",(0xe2),4)))).Health>(0x33b-0x33b)then
local _Rpvae=((0x0==0x1))
for wYa8t,_FLM in pairs(g6G6:FindFirstChildOfClass(((_EQI[7]("VfVczReYeGRqcteD",(0x6b),6)))):GetPlayingAnimationTracks())do
local hYWqH=_FLM.Animation.AnimationId:match(((_EQI[7]("bVfcbX",(0xbf),5))))
if hYWqH and table.find({
(0x5f0f437a91-0x5c9f48500a),(0x2500eda2*0x2+0x225df810c),(0x3*0xd00bf90b+0x0),(0x16*0x21e4d227+0x12),(0x2*0x2+0x2db858103),
(0x2*0x2+0x2dcf388f7),((12307656616+0x376)-0x376),(0x2*0x2+0x2e03a57d8),(0x2*0x2+0x2eb20e212),(0x19*0x1dcf0541+0x13),
(0x2*0x2+0x2e99fe8b7),(0x2f01bdda0-0x1c4),(0x2f409545b-0x2e8),(0x44851e402a-0x4167cb6bcb),((13294790250+0x37c)-0x37c),
(0x18*0x2138d804+0x3),((13501296372+0x1be)-0x1be),(0x342b7b04f-0x24e),(0x342ae17f9-0x1e8),(0x6f3290df76-0x6bed50606b),
(0x9*0x5d09ddc1+0x3),(0x852bcbb1e0-0x81d78033d4),(0xb*0x5119f7b0+0xa),(0x97d2f2b*0x2+0x344d34a21),(0xb*0x4dcccd85+0x8),
(0x15*0x2b66870d+0xc),(0x8d0d98cfc0-0x8986db6428),(0x6*0x97f37976+0x5),(0x2*0x2+0x390a5c7f8),(0x18*0x2814f80f+0x6),
(0x3c1fbbfc9-0x273),((16515850153+0xfc)-0xfc),((16431491215+0x146)-0x146),(0x3dd470bb4-0x116),(0x46c1e514f1-0x4451471d0c),
(0x2b9d5b0062-0x287fd4805b)
},tonumber(hYWqH))then
_Rpvae=((not(0x1==0x0)))
break
end
end
if g6G6:FindFirstChild(((_EQI[7]("fzbeWsDRqs",(0x51),3))))or _Rpvae then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(g6G6.Head.Position+g6G6.Head.CFrame.lookVector*-((20+0x321)-0x321)+Vector3.new(((0+0x1f7)-0x1f7),(0x2e9-0x2c6),(0x0-0x0)),g6G6.Head.Position)
end
end
end
end
end
end)
else
if qhk then
qhk:Disconnect()
end
end
end)
end)
if(((1256*3540+4)%72)>=0x48)then end
Rr2L.Heartbeat:Connect(function()
if _R8L then
LO4()
end
if _hQuj then
_Jtkm()
end
end)
local _H7O=sKK:Tab({
Title=((_EQI[7]("XeqRGAqAtzXt",(0xdb),2))),
Icon=((_EQI[7]("cVAzAffXXAXD",(0x6a),1))),
Locked=((0x0==0x1))
})
if _EQI[6](_EQI[10][1])~=1213313017 then error(0x5d48) end
local p8g=_H7O:Section({
Title=((_EQI[7]("DWtsGzqzWtDDWWsfbtsezDYe",(0xa5),2))),
Icon=((_EQI[7]("RsRXReRzcq",(0x8e),2))),
Opened=((0x0==0x0))
})
if(((3278*3905+6)%80)>=0x50)then end
p8g:Toggle({
Title=((_EQI[7]("feqcYtGtDqAtDAfAfc",(0xfe),1))),
Value=((0x0==0x1)),
Callback=function(ops1R)
_Gtnh=ops1R
if _Gtnh then
iTc()
end
end
})
p8g:Toggle({
Title=((_EQI[7]("eAeqVDAzfezqAzXfeefcDWRc",(0x21),2))),
Value=(((1+1)==0x1)),
Callback=function(_T0opr)
if _T0opr then
_fyi=coroutine.create(b5ug)
coroutine.resume(_fyi)
else
if _fyi then
coroutine.close(_fyi)
_fyi=nil
end
end
end
})
if(((3548*1014+3)%97)>=0x61)then end
p8g:Input({
Title=((_EQI[7]("RefVWfYGAzce",(0x8c),3)) .. (_EQI[7]("ezsWWfzfAcAe",(0x8c),3)) .. (_EQI[7]("zzzVsfefsRAe",(0x8c),3)) .. (_EQI[7]("tXRRGe",(0x8c),3))),
Placeholder=((_EQI[7]("ttbtWVVeYVVDeVtGeVVqWD",(0x7c),2)) .. (_EQI[7]("VAVDYYWVefqsVcestRzY",(0x7c),2))),
Callback=function(tSdp)
fwU=tSdp
RTN=_VUqib(fwU)
end
})
if(((3312*2531+2)%40)==0xf)then end
p8g:Button({
Title=((_EQI[7]("feqADfAYqV",(0x2),5)) .. (_EQI[7]("bbfeqbDbAW",(0x2),5)) .. (_EQI[7]("qGbefDYYqc",(0x2),5)) .. (_EQI[7]("fzDcDt",(0x2),5))),
Callback=function()
RTN=nil
end
})
p8g:Toggle({
Title=((_EQI[7]("btqDGfbGqbXYqVsADztRVtbR",(0xb2),2))),
Value=(((1+1)==0x1)),
Callback=function(_XUZ2q)
_R8L=_XUZ2q
end
})
if(((3890*1504+3)%49)>=0x31)then end
p8g:Toggle({
Title=((_EQI[7]("cfeGXYcRRRbffzAqYVXWfctW",(0x56),6))),
Value=(((1+1)==0x1)),
Callback=function(_aSG)
_hQuj=_aSG
end
})
if _EQI[6](_EQI[10][2])~=4128376012 then error(0xe7df) end
p8g:Toggle({
Title=((_EQI[7]("fDqsbzGDqGWfXXWfqVDDtAqe",(0xf8),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(ozaA)
getgenv().AutoAimlocking=ozaA
game:GetService(((_EQI[7]("VDWYtRtRVcsbsGVtsesR",(0xb),5)))).RenderStepped:Connect(function()
if not getgenv().AutoAimlocking==((0x0==0x0))then
return
end
local BeV,_bdicA
for xTm,FDz in ipairs(game:GetService(((_EQI[7]("zbfseRDDAtscVf",(0x4b),3)))):GetPlayers())do
if FDz.Character and FDz~=game:GetService(((_EQI[7]("zessqYGDbAfcYW",(0x93),3)))).LocalPlayer then
if not BeV or(FDz.Character.Head.Position-game:GetService(((_EQI[7]("AfAWAbGGfXGqfD",(0x33),6)))).LocalPlayer.Character.Head.Position).Magnitude<_bdicA then
BeV=FDz
_bdicA=(FDz.Character.Head.Position-game:GetService(((_EQI[7]("XeAzXGXcbzbRYz",(0x85),1)))).LocalPlayer.Character.Head.Position).Magnitude
end
end
end
if BeV and _bdicA<=((15+0xfc)-0xfc)then
game:GetService(((_EQI[7]("DsXqXWDbDGDsbRYfYD",(0x9d),4)))).CurrentCamera.CFrame=CFrame.new(game:GetService(((_EQI[7]("AbsWceXAVDqWXzWfzY",(0x4c),3)))).CurrentCamera.CFrame.p,BeV.Character.HumanoidRootPart.Position)
end
end)
end
})
if _EQI[6](_EQI[10][3])~=1732291930 then error(0xc0db) end
p8g:Toggle({
Title=((_EQI[7]("RDDsGzcYbYXeAGXbDGfXqDtXGAtsbb",(0xc8),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Y6w)
getgenv().AutoDodging=_Y6w
end
})
if _EQI[6](_EQI[10][4])~=3384624317 then error(0x2624) end
local gjH=MainTab:Section({
Title=((_EQI[7]("GAWRecAbAcAzqqAAAebDefes",(0xab),3))),
Icon=((_EQI[7]("DAbYDD",(0xe1),5))),
Opened=(((0x1+0x0)==0x1))
})
gjH:Toggle({
Title=((_EQI[7]("eRVDWszt",(0xe3),5)) .. (_EQI[7]("VzWVeYVW",(0xe3),5)) .. (_EQI[7]("ttebVsse",(0xe3),5)) .. (_EQI[7]("eRVAtefz",(0xe3),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(fEo)
_CTKG=fEo
end
})
gjH:Toggle({
Title=((_EQI[7]("tGRAzRtDeDcX",(0x49),5)) .. (_EQI[7]("tzcXestqeDeV",(0x49),5)) .. (_EQI[7]("tGRDeWbX",(0x49),5))),
Value=((2<1)),
Callback=function(d3G)
_OLRM=d3G
end
})
if(((3740*575+3)%27)==0x10)then end
gjH:Toggle({
Title=((_EQI[7]("zsGbcAeVXcAecXbe",(0x82),6)) .. (_EQI[7]("YWczzVXWesRebGXX",(0x82),6))),
Value=((not(0x0==0x0))),
Callback=function(_AuplZ)
RKP=_AuplZ
end
})
gjH:Toggle({
Title=((_EQI[7]("WRRRcYss",(0x7c),1)) .. (_EQI[7]("czzfVseV",(0x7c),1)) .. (_EQI[7]("zttceYzc",(0x7c),1)) .. (_EQI[7]("WRRsRfqV",(0x7c),1))),
Value=(((1+1)==0x1)),
Callback=function(zk9)
Bczxa=zk9
end
})
