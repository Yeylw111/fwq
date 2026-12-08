--[[ This file is protected by ylw ]]
local _v2B={}
_v2B[1],_v2B[2],_v2B[3]=string.byte,string.char,table.concat
_v2B[4]=(function()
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
_v2B[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_v2B[1](s,i))%0x100000000 end
return h%0x100000000
end
_v2B[5]={}
do local t="VReYqtAGXsWfzDcb" for i=1,#t do _v2B[5][_v2B[1](t,i)]=i-1 end end
_v2B[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_v2B[2](_v2B[4](_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_v2B[2]((_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_v2B[4](_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)],(k*j)%256) o[j]=_v2B[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_v2B[2]((_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_v2B[2](_v2B[4](_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_v2B[5][_v2B[1](s,i*2-1)]*16+_v2B[5][_v2B[1](s,i*2)] o[j]=_v2B[2]((255-((e-(k+j*9)%256))%256)) end
end
return _v2B[3](o)
end
_v2B[9]=function(WU,_h9,...)
local Hw={}
local _AWg=0
local uRG={...}
local _E3i=1
while _E3i<=#WU do
local RbQ=WU[_E3i]
if RbQ==8 then _E3i=_E3i+1 _AWg=_AWg+1 Hw[_AWg]=_h9[WU[_E3i]]
elseif RbQ==3 then _E3i=_E3i+1 _AWg=_AWg+1 Hw[_AWg]=uRG[WU[_E3i]]
elseif RbQ==7 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]+Hw[_AWg+1]
elseif RbQ==6 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]-Hw[_AWg+1]
elseif RbQ==16 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]*Hw[_AWg+1]
elseif RbQ==13 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]/Hw[_AWg+1]
elseif RbQ==9 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]%Hw[_AWg+1]
elseif RbQ==1 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]//Hw[_AWg+1]
elseif RbQ==18 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]^Hw[_AWg+1]
elseif RbQ==4 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]..Hw[_AWg+1]
elseif RbQ==19 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]==Hw[_AWg+1]
elseif RbQ==10 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]~=Hw[_AWg+1]
elseif RbQ==17 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]<Hw[_AWg+1]
elseif RbQ==11 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]<=Hw[_AWg+1]
elseif RbQ==5 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]>Hw[_AWg+1]
elseif RbQ==15 then _AWg=_AWg-1 Hw[_AWg]=Hw[_AWg]>=Hw[_AWg+1]
elseif RbQ==14 then Hw[_AWg]=-Hw[_AWg]
elseif RbQ==12 then Hw[_AWg]=not Hw[_AWg]
elseif RbQ==2 then Hw[_AWg]=#Hw[_AWg]
end
_E3i=_E3i+1
end
return Hw[_AWg]
end
do
local ok3,b=pcall(function() return _v2B[1]("A",1)==65 and _v2B[2](66)=="B" and _v2B[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xaa83) end
end
_v2B[10]={"2ec56814ad4fe07459ce542","d174b4d7975795eae9ace60026d","f529a27009b16dfb","0b586e35b3dbe8afbd","4edbd93f23eb3f4c29b183418","72d47486b38dfd8bb8"}
if _v2B[6](_v2B[10][1])~=910719006 or _v2B[6](_v2B[10][2])~=3890329522 or _v2B[6](_v2B[10][3])~=316701778 or _v2B[6](_v2B[10][4])~=883755759 or _v2B[6](_v2B[10][5])~=948858259 or _v2B[6](_v2B[10][6])~=2015200289 then error(0x49fa) end
_v2B[11]=loadstring or load
local bSkDS=(_v2B[11])(game:HttpGet(((_v2B[7]("YceeeARRRYVzYzcWbGDDRGVcbWfXfeWtszsb",(0xff),6)) .. (_v2B[7]("YfYctbRXVDRVYzcDcWcWDezbztzXfVfqsDse",(0xff),6)) .. (_v2B[7]("YzYAesRDqDVVVqbzcAeVRsVcVYbWbRWeWqXc",(0xff),6)) .. (_v2B[7]("RRVqbbYzbYcbccDsVczAzezRWzcRsq",(0xff),6)))))()
if _v2B[6](_v2B[10][1])~=910719006 then error(0x3e89) end
local H8S=bSkDS:CreateWindow({
Title=((_v2B[7]("bVVqVYbffVcqcf",(0x57),4))),
Icon=((_v2B[7]("RVVRRWbc",(0x58),1))),
Author=((_v2B[7]("XeGVGARAAXqW",(0xe1),2))),
Folder=((_v2B[7]("qeebcbeceWRbbb",(0xac),2))),
Background=((_v2B[7]("VYVWVtbzbWfzWzWGDWDGDDzzDqfzXYfYfWfYGVstszWf",(0x60),4)) .. (_v2B[7]("VGVDzefDfXfRcGcRDqDDsXDAzVDRXqzefVWzfqAfsbsG",(0x60),4)) .. (_v2B[7]("bzbWVqffbqcYcAcAWeDGDAztzAfbfqfqfWfDWbWXWAsY",(0x60),4)) .. (_v2B[7]("bbbtzezYzVfXWDWDWzWAsDssseXzXcGcfffqWX",(0x60),4))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x4f4c-0x4d08),((460+0x270)-0x270)),
Transparency=(0.0+0x0),
Theme=((_v2B[7]("YcXRDeWA",(0xe2),3))),
SideBarWidth=((200+0x1ae)-0x1ae),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local X3Mc=H8S.UIElements.Main
if(((3863*1169+1)%88)==0x2b)then end
if X3Mc then
local czq=Instance.new(((_v2B[7]("AzAfAXAqtbYGeAef",(0xcf),2))))
czq.Name=((_v2B[7]("VceWRAVYebssWAAYfcsX",(0xbc),3)))
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x534c) end
czq.Thickness=(1.5+0x1-0x1)
czq.Color=Color3.fromRGB(((60+0x5e)-0x5e),(0x41a-0x384),(0x13*0x2+0xd9))
if _v2B[6](_v2B[10][3])~=316701778 then error(0xbfed) end
czq.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local E5s62=Instance.new(((_v2B[7]("tqqDqVGXAzGqGWGYGGAX",(0x7f),5))))
if _v2B[6](_v2B[10][4])~=883755759 then error(0xb6c5) end
E5s62.Name=((_v2B[7]("AqtbYteXRDRtRtctcGbczAzR",(0x19),1)))
E5s62.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f0-0x2f0),Color3.fromRGB((0x20*0x6+0x8),(0x5d*0x2+0x31),(0x3bb-0x2bc))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x23*0x2+0x32),((190+0x33c)-0x33c),(0x427-0x328))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x14*0x2+0x0),(0x35*0x2+0x18),(0x1c*0x9+0x3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2f8-0x2e4),((70+0x2eb)-0x2eb),(0x258-0x190))),
ColorSequenceKeypoint.new((0x1d4-0x1d3),Color3.fromRGB((0x291-0x289),(0xc*0x1+0x8),(0x1ff-0x1c3)))
})
E5s62.Enabled=((not(0x1==0x0)))
E5s62.Offset=Vector2.new((0x0-0x0),(0x191-0x191))
if _v2B[6](_v2B[10][5])~=948858259 then error(0x6a05) end
czq.Parent=X3Mc
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x2a28) end
E5s62.Parent=czq
task.spawn(function()
local _ZNmvY=(0x10*0x2+0x8)
while X3Mc and X3Mc.Parent do
task.wait((0.01+0x1-0x1))
E5s62.Rotation=(E5s62.Rotation+_ZNmvY*(0.1+0x1-0x1))%(0x429-0x2c1)
end
end)
end
H8S:EditOpenButton({
Title=((_v2B[7]("eYRGRzRctfeGcq",(0x36),5))),
Icon="",
CornerRadius=UDim.new(((0+0x5e)-0x5e),(0x2a7-0x297)),
StrokeThickness=(0x16e-0x16c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xf1-0xf1),Color3.fromRGB((0x1770-0x16a8),(0x437-0x34c),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x5*0x12+0x0),(0x2b6-0x20c),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x294-0x276),(0x1ca-0x15c),((255+0x1dc)-0x1dc))),
ColorSequenceKeypoint.new((0x26-0x25),Color3.fromRGB(((10+0x31a)-0x31a),(0x215-0x1f7),(0x3*0x1a+0x2)))
}),
Draggable=((not(0x1==0x0))),
})
if _v2B[6](_v2B[10][1])~=910719006 then error(0x566e) end
H8S:Tag({
Title=((_v2B[7]("cfDqsYDYctGW",(0x58),6)) .. (_v2B[7]("DGDAsAzfztGf",(0x58),6)) .. (_v2B[7]("cqbAsqfWfRGW",(0x58),6))),
Color=Color3.fromHex(((_v2B[7]("RbYDeGYYRDesRY",(0xff),4))))
})
if(((4070*797+3)%43)>=0x2b)then end
H8S:Tag({
Title=((_v2B[7]("WVDcbAfADfzG",(0x22),5))),
Color=Color3.fromHex(((_v2B[7]("cAXcXDXXsGcqcG",(0x61),5))))
})
if(((3260*28+4)%75)==0x33)then end
H8S:Tag({
Title=((_v2B[7]("szYfVVqteqYGeRqYtGVGAzfzebVe",(0x6c),1)))..os.date(((_v2B[7]("qcRttqRYtAsRRGsY",(0xc1),3)))),
Color=Color3.fromHex(((_v2B[7]("cfcGcVDGzqfcWe",(0x78),2))))
})
local Kx9={}
local _psEE2={}
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1ae1) end
local function _idw(oFYLW)
if _psEE2[oFYLW]~=nil then
return _psEE2[oFYLW]
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x22ad) end
local _AIK8=Kx9[oFYLW]
if not _AIK8 then
error(((_v2B[7]("YYYRcYDYzRzsftWc",(0x13),6)))..oFYLW..((_v2B[7]("qbqYYfcAcA",(0xb8),2)) .. (_v2B[7]("qsqsYzezDb",(0xb8),2)) .. (_v2B[7]("bfqeYAcAeY",(0xb8),2)) .. (_v2B[7]("qGYXYfYfeR",(0xb8),2)) .. (_v2B[7]("eq",(0xb8),2))),(0x38-0x36))
end
_psEE2[oFYLW]=((not(0x1==0x0)))
local jba=_AIK8()
if(((273*3893+1)%57)>=0x39)then end
if jba~=nil then
_psEE2[oFYLW]=jba
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x9902) end
return _psEE2[oFYLW]
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0xe6df) end
Kx9[((_v2B[7]("XzGzsVXzGzGR",(0xb9),6)) .. (_v2B[7]("XYGGAGAfXGAt",(0xb9),6)) .. (_v2B[7]("WWscsRGRAcqc",(0xb9),6)) .. (_v2B[7]("GftctcsY",(0xb9),6)))]=function()
local function _rj7b(_NBAj,_QXc7)
local JlR=_QXc7.Data
local Slkx=_NBAj.BitDepth
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xc71e) end
local _zVKjk=_NBAj.ColorType
if _v2B[6](_v2B[10][1])~=910719006 then error(0x4708) end
Slkx=(_v2B[9])({8,1,3,1,18,8,2,6},{(0x384-0x382),(0x12-0x11)},Slkx)
if(((3014*1593+1)%47)>=0x2f)then end
if _zVKjk==((3+0x2de)-0x2de)then
local g8RF=JlR:ReadByte()
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x4a5b) end
_NBAj.BackgroundColor=_NBAj.Palette[g8RF]
elseif _zVKjk==((0+0x65)-0x65)or _zVKjk==(0x2*0x2+0x0)then
local Mre=JlR:ReadUInt16()/Slkx
_NBAj.BackgroundColor=Color3.fromHSV(((0+0x20d)-0x20d),(0x294-0x294),Mre)
elseif _zVKjk==(0x1a5-0x1a3)or _zVKjk==(0x2*0x3+0x0)then
local U9u=JlR:ReadUInt16()/Slkx
if(((2995*4004+2)%70)>=0x46)then end
local a8z=JlR:ReadUInt16()/Slkx
local EeAx=JlR:ReadUInt16()/Slkx
if _v2B[6](_v2B[10][3])~=316701778 then error(0x8ed4) end
_NBAj.BackgroundColor=Color3.new(U9u,a8z,EeAx)
end
end
return _rj7b
end
Kx9[((_v2B[7]("VbeeYczWbWzebRbs",(0x52),1)) .. (_v2B[7]("YGRsRGcDcVbzzcbe",(0x52),1)) .. (_v2B[7]("VDeRtGcWcAzR",(0x52),1)))]=function()
if(((3668*2224+1)%75)==0x2e)then end
local MpY92={((_v2B[7]("YDRbcDctbf",(0x5d),1))),((_v2B[7]("DDqqWz",(0x89),3))),((_v2B[7]("DDDDDqfccV",(0x1f),6))),((_v2B[7]("eDRVbzbY",(0x62),1)))}
local function lEfv(ryLaw,_SxQ)
local d1gb1={}
if(((122*366+2)%16)==0x5)then end
local _SNRkT=_SxQ.Data
for GAk5=(0x2a2-0x2a1),(0x74-0x70)do
local Agk=MpY92[GAk5]
d1gb1[Agk]=
{
[(0x26-0x25)]=_SNRkT:ReadUInt32()/(100000.0+0x0);
[(0x4-0x2)]=_SNRkT:ReadUInt32()/(100000.0*1.0);
}
end
ryLaw.Chromaticity=d1gb1
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0xc73f) end
return lEfv
end
Kx9[((_v2B[7]("VRRWRVRAYqVe",(0xa7),5)) .. (_v2B[7]("VDRGYbebYYVf",(0xa7),5)) .. (_v2B[7]("eeVXYVRfRVeR",(0xa7),5)) .. (_v2B[7]("GbYXeeYf",(0xa7),5)))]=function()
if(((2129*1928+1)%97)>=0x61)then end
local function CMZNL(_CHN,soNw)
local nWAE=soNw.Data
if(((2199*921+5)%22)==0x9)then end
local iok=nWAE:ReadUInt32()
if(((1312*519+4)%22)==0xf)then end
_CHN.Gamma=(_v2B[9])({3,1,8,1,13},{(100000.0+0x0)},iok)
end
if(((3911*1170+3)%19)>=0x13)then end
return CMZNL
end
if(((780*2540+4)%21)>=0x15)then end
Kx9[((_v2B[7]("tYtYebeYeYRc",(0xc7),2)) .. (_v2B[7]("tztXtXqqRXeW",(0xc7),2)) .. (_v2B[7]("qtefeGetYRqR",(0xc7),2)) .. (_v2B[7]("qqtRqRbz",(0xc7),2)))]=function()
local function bvx(urnz,_azk)
local h2w=_azk.CRC
local izs=urnz.Hash or(0x211-0x211)
local _FukeV=_azk.Data
local CGx=_FukeV.Buffer
urnz.Hash=bit32.bxor(izs,h2w)
if(((2508*862+1)%31)>=0x1f)then end
urnz.ZlibStream=urnz.ZlibStream..CGx
end
return bvx
end
Kx9[((_v2B[7]("XWbbAeRqssfcqeDqYXAzzR",(0xc4),3)) .. (_v2B[7]("GWbbeezeRXGzXVXqXsfbGe",(0xc4),3)))]=function()
local function _l0qd(TrR)
TrR.Reading=nil
end
return _l0qd
end
Kx9[((_v2B[7]("qzqzfzYDGXfsYWcW",(0xef),3)) .. (_v2B[7]("bzRDtbszVWefXsAs",(0xef),3)) .. (_v2B[7]("XzbzGWebbfWf",(0xef),3)))]=function()
if _v2B[6](_v2B[10][5])~=948858259 then error(0x54fa) end
local function SWoG(go9,Bgt)
local _nqA=Bgt.Data
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xa5ba) end
go9.Width=_nqA:ReadInt32();
go9.Height=_nqA:ReadInt32();
go9.BitDepth=_nqA:ReadByte();
go9.ColorType=_nqA:ReadByte();
if(((2690*1633+3)%77)>=0x4d)then end
go9.Methods=
{
Compression=_nqA:ReadByte();
Filtering=_nqA:ReadByte();
Interlace=_nqA:ReadByte();
}
end
if(((2420*3035+1)%97)>=0x61)then end
return SWoG
end
Kx9[((_v2B[7]("RDRcRqRWYVYc",(0xa5),5)) .. (_v2B[7]("RRRYYfeYYGYG",(0xa5),5)) .. (_v2B[7]("YcVzVYRWVDRs",(0xa5),5)) .. (_v2B[7]("AYYzeAYG",(0xa5),5)))]=function()
if(((1064*3035+6)%55)>=0x37)then end
local function Ri00f(MsOg,xOGc)
if not MsOg.Palette then
MsOg.Palette={}
end
local _NE7D=xOGc.Data
local _oD0=_NE7D:ReadAllBytes()
if#_oD0%(0x35f-0x35c)~=((0+0x79)-0x79)then
error(((_v2B[7]("esYeYXWeWXWXzecVcG",(0xbb),5)) .. (_v2B[7]("RXRVRAcAWtDXzGDWDq",(0xbb),5)) .. (_v2B[7]("tsRbRGbGcfcYWt",(0xbb),5))))
end
for Lh6=(0x323-0x322),#_oD0,((3+0x2fc)-0x2fc)do
local TcAV=_oD0[Lh6]
if(((2827*812+5)%73)==0x2d)then end
local hAMB=_oD0[Lh6+((1+0x1a1)-0x1a1)]
if _v2B[6](_v2B[10][1])~=910719006 then error(0xb13f) end
local RBy=_oD0[Lh6+(0x161-0x15f)]
if(((2850*1721+3)%65)==0x14)then end
local ski=Color3.fromRGB(TcAV,hAMB,RBy)
if(((2602*1069+4)%25)>=0x19)then end
local _i3Rs=#MsOg.Palette+(0x1d3-0x1d2)
MsOg.Palette[_i3Rs]=ski
end
end
if(((1778*1070+6)%85)==0x24)then end
return Ri00f
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1013) end
Kx9[((_v2B[7]("ezYcYDYDRsVDVDVX",(0xb1),2)) .. (_v2B[7]("YfttYGqGYXYqYqeV",(0xb1),2)) .. (_v2B[7]("YzqsYsbqVRbb",(0xb1),2)))]=function()
local function Pt46(_oRY,QM9)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x60aa) end
local thmpi=QM9.Data
_oRY.RenderIntent=thmpi:ReadByte()
end
if(((911*3310+4)%51)>=0x33)then end
return Pt46
end
if(((3345*2425+3)%63)==0x24)then end
Kx9[((_v2B[7]("XRXRADqRtYteteeceeeeRD",(0xc6),2)) .. (_v2B[7]("GqXRGRezAfqXectAYGqGYX",(0xc6),2)))]=function()
if _v2B[6](_v2B[10][4])~=883755759 then error(0x2afc) end
local function QdC(NU2a9,Ship2)
local Id2vR=Ship2.Data
if(((499*3773+2)%42)==0x13)then end
local DsErQ,WiF="",""
if _v2B[6](_v2B[10][5])~=948858259 then error(0xb13b) end
for _lZu in Id2vR:IterateBytes()do
local d4K=string.char(_lZu)
if d4K==((_v2B[7]("Xq",(0x84),3)))then
DsErQ=WiF
if(((3687*1279+3)%27)>=0x1b)then end
WiF=""
else
if(((2323*3769+1)%27)==0x3)then end
WiF=(_v2B[9])({3,1,3,2,4},{},WiF,d4K)
end
end
if(((2902*2545+4)%94)==0x28)then end
NU2a9.Metadata[DsErQ]=WiF
end
if(((2453*2683+1)%13)>=0xd)then end
return QdC
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x8516) end
Kx9[((_v2B[7]("qWzzXzqezVRG",(0x12),3)) .. (_v2B[7]("DWfzRbfVRVDG",(0x12),3)) .. (_v2B[7]("YXXcDzGRcRet",(0x12),3)) .. (_v2B[7]("tcARcebV",(0x12),3)))]=function()
if(((509*277+6)%45)==0x12)then end
local function pDKG(W7jq,_DkF)
if(((3258*3063+5)%63)==0x20)then end
local sfv7G=_DkF.Data
local _Nsc=
{
Year=sfv7G:ReadUInt16();
Month=sfv7G:ReadByte();
Day=sfv7G:ReadByte();
Hour=sfv7G:ReadByte();
Minute=sfv7G:ReadByte();
Second=sfv7G:ReadByte();
}
W7jq.TimeStamp=_Nsc
end
if(((1334*1782+6)%84)>=0x54)then end
return pDKG
end
Kx9[((_v2B[7]("DfzVDADXbc",(0x44),5)) .. (_v2B[7]("csDeDebzce",(0x44),5)) .. (_v2B[7]("ctctcezXcY",(0x44),5)) .. (_v2B[7]("DszVzefWbf",(0x44),5)) .. (_v2B[7]("bccb",(0x44),5)))]=function()
if(((642*3544+6)%86)==0xa)then end
local function _BSY(Lm6,_z8DJ)
if(((743*3604+3)%90)==0x15)then end
local _i7Z=_z8DJ.Data
if(((2726*2588+2)%12)>=0xc)then end
local rtM4E=Lm6.BitDepth
local BG4=Lm6.ColorType
if _v2B[6](_v2B[10][1])~=910719006 then error(0x41bf) end
rtM4E=(_v2B[9])({8,1,3,1,18,8,2,6},{((2+0x151)-0x151),((1+0x264)-0x264)},rtM4E)
if BG4==(0x1b4-0x1b1)then
local HpIwX=Lm6.Palette
local _xtFmj={}
for lIUr=((1+0x1d2)-0x1d2),#HpIwX do
local Agq=_i7Z:ReadByte()
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x18db) end
if not Agq then
Agq=(0x3c5-0x2c6)
end
_xtFmj[lIUr]=Agq
end
Lm6.AlphaData=_xtFmj
elseif BG4==(0xc1-0xc1)then
local _i6s0H=_i7Z:ReadUInt16()
Lm6.Alpha=(_v2B[9])({3,1,3,2,13},{},_i6s0H,rtM4E)
elseif BG4==(0x2*0x1+0x0)then
local On5l=_i7Z:ReadUInt16()/rtM4E
if(((1411*721+6)%67)==0x2a)then end
local AxCk=_i7Z:ReadUInt16()/rtM4E
if _v2B[6](_v2B[10][3])~=316701778 then error(0x8ed9) end
local Wn8p=_i7Z:ReadUInt16()/rtM4E
if(((1285*3372+4)%47)>=0x2f)then end
Lm6.Alpha=Color3.new(On5l,AxCk,Wn8p)
else
if _v2B[6](_v2B[10][4])~=883755759 then error(0x442f) end
error(((_v2B[7]("eWYVRzYzYzYG",(0xe0),2)) .. (_v2B[7]("GYAbtDAftzYV",(0xe0),2)) .. (_v2B[7]("tDtRqcAsVcqf",(0xe0),2)) .. (_v2B[7]("GtGRGRtDtRVG",(0xe0),2))))
end
end
return _BSY
end
if(((3926*3892+6)%13)==0x9)then end
Kx9[((_v2B[7]("DqzDzRzRDszDzeWczfffzGfsWDfAsWGf",(0x77),4)) .. (_v2B[7]("cDcDDfcGcsfDzfzezVfzzqGffqfXsb",(0x77),4)))]=function()
if(((3853*1189+5)%96)==0x1e)then end
local rLkfL={}
if _v2B[6](_v2B[10][5])~=948858259 then error(0xfa1c) end
rLkfL.__index=rLkfL
if(((3282*2792+2)%89)>=0x59)then end
function rLkfL.new(iKe0r)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xb94b) end
local uQWT=
{
Position=(0x329-0x328);
Buffer=iKe0r;
Length=(_v2B[9])({3,1,2},{},iKe0r);
}
return setmetatable(uQWT,rLkfL)
end
function rLkfL:ReadByte()
local _pLgOh=self.Buffer
local _WT6=self.Position
if _WT6<=self.Length then
local pigC=_pLgOh:sub(_WT6,_WT6)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x27d2) end
self.Position=(_v2B[9])({3,1,8,1,7},{(0xf-0xe)},_WT6)
return pigC:byte()
end
end
if(((891*1991+2)%53)==0x17)then end
function rLkfL:ReadBytes(flnYB,RkS)
if(((626*4058+2)%48)==0x2b)then end
local FSoH={}
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xa5e4) end
for Ecyv=((1+0xed)-0xed),flnYB do
FSoH[Ecyv]=self:ReadByte()
end
if RkS then
return FSoH
end
return unpack(FSoH)
end
function rLkfL:ReadAllBytes()
return self:ReadBytes(self.Length,((1<2)))
end
function rLkfL:IterateBytes()
if(((3650*2578+5)%62)==0x27)then end
return function()
if(((3609*3800+3)%85)>=0x55)then end
return self:ReadByte()
end
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x5f1a) end
function rLkfL:TwosComplementOf(osfT5,boZWU)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x297b) end
if osfT5>=((0x2*0x1+0x0)^(boZWU-(0x25-0x24)))then
osfT5=(_v2B[9])({3,1,8,1,3,2,18,6},{((2+0x22d)-0x22d)},osfT5,boZWU)
end
return osfT5
end
if(((935*3047+1)%92)==0x3c)then end
function rLkfL:ReadUInt16()
local Tbkq,oQ5=self:ReadBytes((0x34-0x32))
if _v2B[6](_v2B[10][5])~=948858259 then error(0x23f0) end
return(_v2B[9])({3,1,8,1,16,3,2,7},{(0xf*0x11+0x1)},Tbkq,oQ5)
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x4f99) end
function rLkfL:ReadInt16()
local _GYUB=self:ReadUInt16()
return self:TwosComplementOf(_GYUB,((16+0x244)-0x244))
end
function rLkfL:ReadUInt32()
local HL6=self:ReadUInt16()
if _v2B[6](_v2B[10][1])~=910719006 then error(0x2e94) end
local zHX=self:ReadUInt16()
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x70d2) end
return(_v2B[9])({3,1,8,1,16,3,2,7},{(0x18*0xaaa+0x10)},HL6,zHX)
end
function rLkfL:ReadInt32()
local yYT=self:ReadUInt32()
if _v2B[6](_v2B[10][3])~=316701778 then error(0x6ba5) end
return self:TwosComplementOf(yYT,(0xb*0x2+0xa))
end
function rLkfL:ReadString(RAd)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xd657) end
if RAd==nil then
RAd=self:ReadByte()
end
if(((3243*1901+2)%75)>=0x4b)then end
local doj1=self.Position
local cQLay=math.min(self.Length,doj1+RAd)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x3ed3) end
local nTHd=self.Buffer:sub(doj1,cQLay-(0x29d-0x29c))
self.Position=cQLay
if(((464*3114+5)%14)==0x7)then end
return nTHd
end
function rLkfL:ForkReader(SAp3D)
local _uSE=self:ReadString(SAp3D)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x4763) end
return rLkfL.new(_uSE)
end
return rLkfL
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x7b70) end
Kx9[((_v2B[7]("WYfXfcfVsAAVtsqtAq",(0xf8),5)) .. (_v2B[7]("sGXYstssXztcqRADAD",(0xf8),5)) .. (_v2B[7]("sbsGXDssDRAcGVAs",(0xf8),5)))]=function()
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xed7e) end
local _MXIl={}
local ia9GD=bit32.band
local _bLu=bit32.lshift
local _sql=bit32.rshift
if(((3001*743+4)%23)>=0x17)then end
local cI6YN=((0+0x27a)-0x27a)
if(((2500*513+5)%69)==0x1b)then end
local Sxg2=(0x1cc-0x1cb)
local zMV8=(0x2*0x1+0x0)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x39ba) end
local _UpR=
{
[(0xaa-0xaa)]=(0x35c-0x359),((4+0x213)-0x213),(0x2*0x2+0x1),(0x5*0x1+0x1),(0x3*0x2+0x1),(0x2*0x2+0x4),(0x4*0x2+0x1),(0x65-0x5b),(0x3*0x3+0x2),(0x2*0x2+0x9),(0x16d-0x15e),(0x25f-0x24e),(0xf*0x1+0x4),((23+0x309)-0x309),((27+0x31f)-0x31f),(0xf*0x2+0x1),
(0x1b*0x1+0x8),(0x5*0x8+0x3),(0x4e-0x1b),(0x10*0x3+0xb),((67+0xc2)-0xc2),((83+0x382)-0x382),(0x81-0x1e),(0x24f-0x1dc),(0xe54-0xdd1),((163+0x258)-0x258),(0x178-0xb5),(0x67*0x2+0x15),(0x810-0x70e)
}
if _v2B[6](_v2B[10][4])~=883755759 then error(0x2b8e) end
local _gPa=
{
[((0+0x2ec)-0x2ec)]=(0x0-0x0),(0x193-0x193),(0x2b5-0x2b5),(0x0-0x0),(0x0-0x0),(0x99-0x99),((0+0x27c)-0x27c),(0x2d4-0x2d4),(0x12d-0x12c),((1+0x2f3)-0x2f3),(0xa1-0xa0),(0x200-0x1ff),(0x2c1-0x2bf),(0x6-0x4),(0x2*0x1+0x0),((2+0x28)-0x28),
(0x9-0x6),(0x3*0x1+0x0),((3+0x3a)-0x3a),(0xa-0x7),(0x4*0x1+0x0),(0x88-0x84),(0x2*0x2+0x0),(0x2*0x2+0x0),(0x2*0x2+0x1),(0x2*0x2+0x1),(0x46-0x41),((5+0x23e)-0x23e),(0x0-0x0)
}
if _v2B[6](_v2B[10][5])~=948858259 then error(0x8b1f) end
local ETxSL=
{
[((0+0x350)-0x350)]=(0x2a2-0x2a1),(0x44-0x42),(0x60-0x5d),((4+0x1bb)-0x1bb),((5+0x28d)-0x28d),((7+0x353)-0x353),((9+0x286)-0x286),(0x12f-0x122),(0x2*0x2+0xd),(0x339-0x320),((33+0x158)-0x158),(0xf*0x2+0x13),(0x2c4-0x283),(0x20*0x3+0x1),((129+0x19e)-0x19e),(0x1820-0x175f),
(0x361-0x260),(0x29*0x2+0x12f),(0x273-0x72),(0x6f25-0x6c24),(0x2008-0x1c07),(0x968-0x367),(0xb76-0x375),(0x7*0x1b7+0x0),((4097+0x10)-0x10),(0x24018-0x22817),
(0x200d-0xc),(0xc004-0x9003),(0x127*0x2+0x3db3),(0x9*0xaaa+0x7)
}
local B5xCJ=
{
[(0x27e-0x27e)]=(0x0-0x0),(0x274-0x274),(0x215-0x215),((0+0x18e)-0x18e),(0xc4-0xc3),(0x144-0x143),(0x1a-0x18),(0x1da-0x1d8),(0x3*0x1+0x0),(0x18-0x15),(0x84-0x80),(0x2*0x2+0x0),(0x4*0x1+0x1),(0x3*0x1+0x2),(0x8a-0x84),((6+0xe7)-0xe7),
(0x2*0x2+0x3),(0x3*0x2+0x1),(0x2*0x2+0x4),(0x384-0x37c),(0x2*0x2+0x5),(0xbd-0xb4),((10+0x36b)-0x36b),(0x140-0x136),(0x1ad-0x1a2),(0x1fa-0x1ef),
(0x4*0x2+0x4),(0x1c8-0x1bc),(0x6*0x2+0x1),(0x3*0x4+0x1)
}
local _Hsrj=
{
(0xb*0x1+0x5),(0xd*0x1+0x4),(0x8*0x2+0x2),(0x21a-0x21a),((8+0x2db)-0x2db),(0x7*0x1+0x0),(0xea-0xe1),(0x1f6-0x1f0),(0x6*0x1+0x4),(0x5*0x1+0x0),
(0x2*0x2+0x7),(0x356-0x352),(0x3c-0x30),(0x2b-0x28),(0x3*0x2+0x7),(0x7d-0x7b),(0x188-0x17a),(0x107-0x106),(0x2c0-0x2b1)
}
local Ccx={((0+0x1e7)-0x1e7),(0x70-0x68),(0x2fb-0x26b),(0x2*0x2+0x5),(0x296-0x196),(0xe2-0xdb),(0x19*0xb+0x5),(0x40-0x38),((288+0x2f7)-0x2f7)}
local lno4z={(0x0-0x0),(0x5*0x1+0x0),(0x1e0-0x1c0)}
local function JxvYi(_pgJ)
local jho=
{
Output=_pgJ;
Window={};
Pos=(0xa-0x9);
}
return jho
end
local function _kEuhz(AwT,cQOc)
if(((1222*2370+1)%78)==0x7)then end
local iF4=AwT.Pos
if(((399*3626+1)%65)==0x34)then end
AwT.Output(cQOc)
AwT.Window[iF4]=cQOc
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xf902) end
AwT.Pos=(_v2B[9])({3,1,8,1,9,8,2,7},{(0x78000-0x70000),(0x28c-0x28b)},iF4)
end
local function _qZvkk(nP13)
if(((1686*2365+3)%28)==0x13)then end
local wcAQ={}
if _v2B[6](_v2B[10][1])~=910719006 then error(0x2cc3) end
local MXJ=setmetatable({},wcAQ)
function wcAQ:__index(MMu)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x118f) end
local kEKri=nP13(MMu)
MXJ[MMu]=kEKri
return kEKri
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0xe810) end
return MXJ
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x4706) end
local m8af=_qZvkk(function(_jB8)
return(_v2B[9])({8,1,3,1,18},{(0x4a-0x48)},_jB8)
end)
if(((1792*631+6)%34)==0x17)then end
local _htnEX=setmetatable({},{__mode=((_v2B[7]("fs",(0x47),2)))})
if _v2B[6](_v2B[10][5])~=948858259 then error(0x802c) end
local function s2Qo(_nIkz)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xb4e5) end
local _GMkwA=(0x10-0x10)
local o8wGv=(0x2de-0x2de)
if(((1161*361+2)%23)>=0x17)then end
local umWB={}
_htnEX[umWB]=((0x0==0x0))
if(((3654*1034+5)%70)==0x0)then end
function umWB:GetBitsLeft()
if(((128*2641+3)%79)==0x37)then end
return o8wGv
end
function umWB:Read(Piu)
Piu=Piu or(0x23a-0x239)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x3e76) end
while o8wGv<Piu do
local ZCwSE=_nIkz:ReadByte()
if not ZCwSE then
return
end
if(((1937*417+5)%48)==0x1c)then end
_GMkwA=_GMkwA+_bLu(ZCwSE,o8wGv)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1afe) end
o8wGv=(_v2B[9])({3,1,8,1,7},{(0x245-0x23d)},o8wGv)
end
local aKK0
if Piu==((0+0x110)-0x110)then
aKK0=(0x2d2-0x2d2)
elseif Piu==((32+0x175)-0x175)then
aKK0=_GMkwA
_GMkwA=(0x1e7-0x1e7)
else
if(((3521*1611+6)%34)==0x8)then end
aKK0=ia9GD(_GMkwA,_sql((0x8-0x6)^(0x440-0x420)-(0x10-0xf),(0x251-0x231)-Piu))
_GMkwA=_sql(_GMkwA,Piu)
end
if(((2280*249+1)%63)==0x22)then end
o8wGv=(_v2B[9])({3,1,3,2,6},{},o8wGv,Piu)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x6af2) end
return aKK0
end
return umWB
end
local function h3V(WJsq)
if _htnEX[WJsq]then
return WJsq
end
return s2Qo(WJsq)
end
local function _sn8(Jmgj,_AlV)
return Jmgj.NumBits==_AlV.NumBits and Jmgj.Value<_AlV.Value or Jmgj.NumBits<_AlV.NumBits
end
if(((2760*2100+4)%89)>=0x59)then end
local function FbC(_sHAR,_tWIo4)
local Ev4KR=(0x2c2-0x2c2)
for _N0rIk=(0x21e-0x21d),_tWIo4 do
Ev4KR=_bLu(Ev4KR,(0x167-0x166))+ia9GD(_sHAR,((1+0x347)-0x347))
_sHAR=_sql(_sHAR,(0x113-0x112))
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x349c) end
return Ev4KR
end
local function k7tZm(dXc,_c4I)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x847a) end
local _lFtuC={}
if(((2812*367+4)%91)==0x20)then end
if _c4I then
for jF2t,_Ybr in pairs(dXc)do
if _Ybr~=(0x2e0-0x2e0)then
_lFtuC[#_lFtuC+((1+0x1ef)-0x1ef)]=
{
Value=jF2t;
NumBits=_Ybr;
}
end
end
else
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xf21d) end
for ZOA=((1+0x363)-0x363),#dXc-(0x33e-0x33c),(0x2*0x1+0x0)do
local pNOYV=dXc[ZOA]
local FDD6=dXc[ZOA+(0x28-0x27)]
local LiA=dXc[ZOA+(0x20-0x1e)]
if(((3931*3338+4)%53)>=0x35)then end
if FDD6~=(0x30d-0x30d)then
for iGa=pNOYV,LiA-(0x8d-0x8c)do
_lFtuC[#_lFtuC+(0x37c-0x37b)]=
{
Value=iGa;
NumBits=FDD6;
}
end
end
end
end
table.sort(_lFtuC,_sn8)
if(((466*2474+5)%27)==0xb)then end
local G7QLI=(0xa7-0xa6)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xef18) end
local _K86=(0x23b-0x23b)
for d6k,Cazgk in ipairs(_lFtuC)do
if Cazgk.NumBits~=_K86 then
G7QLI=G7QLI*m8af[Cazgk.NumBits-_K86]
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xabf5) end
_K86=Cazgk.NumBits
end
Cazgk.Code=G7QLI
G7QLI=(_v2B[9])({3,1,8,1,7},{((1+0x1a6)-0x1a6)},G7QLI)
end
local Vkj=math.huge
if _v2B[6](_v2B[10][3])~=316701778 then error(0xc721) end
local xtHu={}
for _B1NY,a3cPn in ipairs(_lFtuC)do
Vkj=math.min(Vkj,a3cPn.NumBits)
if(((2266*2567+2)%17)==0xc)then end
xtHu[a3cPn.Code]=a3cPn.Value
end
if(((3838*3637+4)%31)==0x2)then end
local dNx=_qZvkk(function(FJvh5)
return m8af[Vkj]+FbC(FJvh5,Vkj)
end)
function _lFtuC:Read(rps)
local Xksp=(0x4b-0x4a)
local F26=(0xf-0xf)
if(((54*3027+4)%73)==0x3b)then end
while((not(0x1==0x0)))do
if F26==(0x308-0x308)then
local _CsXkg=rps:Read(Vkj)
if(((1885*498+1)%26)==0x17)then end
F26=(_v2B[9])({3,1,3,2,7},{},F26,Vkj)
Xksp=dNx[_CsXkg]
else
local _fb7OG=rps:Read()
if(((545*241+1)%68)==0x2f)then end
F26=(_v2B[9])({3,1,8,1,7},{(0x1a1-0x1a0)},F26)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xb0ad) end
Xksp=(_v2B[9])({3,1,8,1,16,3,2,7},{(0xc-0xa)},Xksp,_fb7OG)
end
local _MLbF=xtHu[Xksp]
if _v2B[6](_v2B[10][5])~=948858259 then error(0xba5c) end
if _MLbF then
return _MLbF
end
end
end
if(((970*1805+1)%41)==0xb)then end
return _lFtuC
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xf89f) end
local function DHJnS(a1w)
if(((571*1353+5)%16)==0x6)then end
local _HQp4=a1w:Read((0x1b4-0x1b0))
if(((3232*549+4)%36)==0x1a)then end
local c2jr=a1w:Read(((4+0x1a4)-0x1a4))
local eSKo=a1w:Read((0x24f-0x24a))
local _M3l=a1w:Read((0x8-0x7))
local _Y24=a1w:Read((0x10b-0x109))
local Da0=(_v2B[9])({3,1,8,1,16,3,2,7},{(0xc*0x1+0x4)},c2jr,_HQp4)
if(((3023*163+3)%35)==0x11)then end
local aMN=(_v2B[9])({3,1,3,2,8,1,16,7,3,3,8,2,16,7},{(0x10*0x2+0x0),(0x7*0x9+0x1)},eSKo,_M3l,_Y24)
if(((1985*755+6)%13)>=0xd)then end
if _HQp4~=(0x3*0x2+0x2)then
error(((_v2B[7]("WbXsXAAqADGqqbtf",(0xcd),1)) .. (_v2B[7]("fYsDsRAtecARqqtz",(0xcd),1)) .. (_v2B[7]("fXzGsGAcAYAftWtV",(0xcd),1)) .. (_v2B[7]("WssqsDAcAVYfqttV",(0xcd),1)) .. (_v2B[7]("WcXbsfAtYqYf",(0xcd),1))).._HQp4)
end
if c2jr>(0x2*0x2+0x3)then
error(((_v2B[7]("tttttXYcqqYzYecsYcefeYRGDVeeVbVb",(0xf),4)) .. (_v2B[7]("tVtAtsbDqfYzqXecbcDbRDRcRcRRRtDc",(0xf),4)))..c2jr)
end
local R0b=(_v2B[9])({8,1,3,1,8,2,7,18},{((2+0xf7)-0xf7),(0x128-0x120)},c2jr)
if(((626*1275+2)%62)==0x10)then end
if(Da0*(0x35*0x2+0x96)+aMN)%(0x8*0x3+0x7)~=(0x332-0x332)then
error(((_v2B[7]("VWbWccDGeXDfzDzRzYWtWqWV",(0x1),6)) .. (_v2B[7]("VXVebXeseXzDDRzszYfAWWcs",(0x1),6)) .. (_v2B[7]("qYbActDceXDqDYzXfzfXWzcs",(0x1),6))))
end
if _M3l==(0x23c-0x23b)then
error(((_v2B[7]("VWWDWsWRcAWsfRWescsYfVsWscAAAXtqqAtGYVYAYV",(0x6e),6)) .. (_v2B[7]("zAfzWqWRWRsVXbGbGeAzAGWGqtqsYXYtYtRbRAVWRY",(0x6e),6))))
end
return R0b
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x7faa) end
local function bcg1i(_anPr)
local l7X9Q=_anPr:Read((0x2*0x2+0x1))
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xd09b) end
local _get=_anPr:Read((0x4*0x1+0x1))
local KMXS=_anPr:Read((0x20-0x1c))
if(((1057*449+5)%32)==0x3)then end
local piuH2={}
for _hvB=(0x368-0x367),KMXS+(0x28-0x24)do
local Z6o=_Hsrj[_hvB]
piuH2[Z6o]=_anPr:Read((0x108-0x105))
end
piuH2=k7tZm(piuH2,(((2-1)==0x1)))
if(((3123*1743+5)%41)==0x13)then end
local function _moi(AiDZe)
local KZ3={}
if(((3654*3316+4)%12)==0x0)then end
local g0q
if(((2944*2238+3)%33)>=0x21)then end
local nV2=(0x0-0x0)
if(((2015*776+3)%20)>=0x14)then end
while nV2<AiDZe do
local bgaE=piuH2:Read(_anPr)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xfd64) end
local lDM
if(((297*1304+2)%23)>=0x17)then end
if bgaE<=(0x8*0x1+0x7)then
lDM=(0x1f-0x1e)
g0q=bgaE
elseif bgaE==(0x240-0x230)then
lDM=((3+0x1cb)-0x1cb)+_anPr:Read((0x38-0x36))
elseif bgaE==((17+0x1b)-0x1b)then
lDM=(0x43-0x40)+_anPr:Read(((3+0x202)-0x202))
g0q=(0x153-0x153)
elseif bgaE==(0xfc-0xea)then
lDM=(0x5*0x2+0x1)+_anPr:Read(((7+0x91)-0x91))
if(((2153*23+3)%66)>=0x42)then end
g0q=(0x0-0x0)
end
for _ZwH=((1+0x228)-0x228),lDM do
KZ3[nV2]=g0q
if(((891*899+3)%35)>=0x23)then end
nV2=(_v2B[9])({3,1,8,1,7},{(0x21b-0x21a)},nV2)
end
end
return k7tZm(KZ3,((0x0==0x0)))
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x26da) end
local _ZAMA=(_v2B[9])({3,1,8,1,7},{((257+0x311)-0x311)},l7X9Q)
if(((1557*1803+3)%27)==0x11)then end
local WVs=(_v2B[9])({3,1,8,1,7},{(0x29b-0x29a)},_get)
if(((4090*276+3)%21)>=0x15)then end
local zeR=_moi(_ZAMA)
if(((3898*1356+1)%56)==0xe)then end
local _efj=_moi(WVs)
return zeR,_efj
end
if(((3583*2985+5)%12)>=0xc)then end
local function _HIH1X(_H8mzc,Nhcl9,_NFN,WmIP)
if _v2B[6](_v2B[10][5])~=948858259 then error(0xf74b) end
local _NilK=_NFN:Read(_H8mzc)
if _NilK<(0x309-0x209)then
_kEuhz(Nhcl9,_NilK)
elseif _NilK==(0x11e-0x1e)then
return((not(0x1==0x0)))
else
local f4Px=_UpR[_NilK-(0x27c-0x17b)]
local _fnOm=_gPa[_NilK-(0x23*0x7+0xc)]
local r74L=_H8mzc:Read(_fnOm)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xcaa4) end
local _ZJO52=(_v2B[9])({3,1,3,2,7},{},f4Px,r74L)
local _mTa=WmIP:Read(_H8mzc)
local QDkqA=ETxSL[_mTa]
local zr5=B5xCJ[_mTa]
local sAAl=_H8mzc:Read(zr5)
local _gs70=(_v2B[9])({3,1,3,2,7},{},QDkqA,sAAl)
for vNH=(0x164-0x163),_ZJO52 do
local _JJpJ=(Nhcl9.Pos-(0x12-0x11)-_gs70)%((32768+0x8f)-0x8f)+(0x183-0x182)
if(((1014*2916+1)%74)==0x42)then end
local fxrn=assert(Nhcl9.Window[_JJpJ],((_v2B[7]("WezWccWeqAtfzcXe",(0x14),3)) .. (_v2B[7]("bAfWscGeRGVffcte",(0x14),3))))
_kEuhz(Nhcl9,fxrn)
end
end
if(((3286*2920+6)%34)>=0x22)then end
return(((1+1)==0x1))
end
local function _tdCsg(_cxcp2,_wcE5y)
if(((3549*1287+5)%75)>=0x4b)then end
local nKjB=_cxcp2:Read(((1+0xf6)-0xf6))
local gny=_cxcp2:Read((0x18-0x16))
if _v2B[6](_v2B[10][1])~=910719006 then error(0x4a2f) end
if gny==cI6YN then
local _nr5o=_cxcp2:GetBitsLeft()
_cxcp2:Read(_nr5o)
local _qG9Zv=_cxcp2:Read((0x3*0x5+0x1))
if(((1652*1550+2)%97)==0x5c)then end
local CeW=_cxcp2:Read(((16+0x19)-0x19))
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x7e0b) end
for slu=(0xe6-0xe5),_qG9Zv do
local quZr=_cxcp2:Read(((8+0x136)-0x136))
if(((1023*2794+6)%96)>=0x60)then end
_kEuhz(_wcE5y,quZr)
end
elseif gny==Sxg2 or gny==zMV8 then
local vCv,qjv
if gny==zMV8 then
vCv,qjv=bcg1i(_cxcp2)
else
vCv=k7tZm(Ccx)
qjv=k7tZm(lno4z)
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x28ad) end
repeat until _HIH1X(_cxcp2,_wcE5y,vCv,qjv)
else
if(((3424*2394+1)%12)==0x7)then end
error(((_v2B[7]("btcesXDtzbDDztzYftfAWYscWqssss",(0x1d),2)) .. (_v2B[7]("cqcXcWDcXYzWzqfGfWfYscWqsfsR",(0x1d),2))))
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0xcafe) end
return(_v2B[9])({3,1,8,1,10},{(0x2a0-0x2a0)},nKjB)
end
if(((1763*3503+5)%70)==0x17)then end
function _MXIl:Inflate(xzJ7y)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x11f6) end
local _Wes=JxvYi(xzJ7y.Output)
local _smnV=h3V(xzJ7y.Input)
if(((1662*104+1)%71)==0x25)then end
repeat until _tdCsg(_smnV,_Wes)
end
function _MXIl:InflateZlib(T9sQ)
local o5JA=h3V(T9sQ.Input)
local nBc=DHJnS(o5JA)
self:Inflate
{
Input=o5JA;
Output=T9sQ.Output;
}
if(((2759*2155+1)%23)==0x0)then end
local Ygr=o5JA:GetBitsLeft()
o5JA:Read(Ygr)
end
return _MXIl
end
Kx9[((_v2B[7]("GRAWAVAAqqteAbGftA",(0xf),5)) .. (_v2B[7]("qttRqfqbtcAzAAtXtb",(0xf),5)) .. (_v2B[7]("qXqXtYqbtbRctbqYtX",(0xf),5)))]=function()
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x7286) end
local _mK5tG={}
function _mK5tG:None(osQ,xEfi,J9c,_uGs0E)
if(((1462*1299+2)%44)>=0x2c)then end
for tsab=(0x28-0x27),#osQ do
xEfi[_uGs0E][tsab]=osQ[tsab]
end
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0xd9a7) end
function _mK5tG:Sub(_C2Gw,afD3,_axs,_mnIcb)
for _zgpb=((1+0x2a)-0x2a),_axs do
afD3[_mnIcb][_zgpb]=_C2Gw[_zgpb]
end
for WcP=(_v2B[9])({3,1,8,1,7},{((1+0x349)-0x349)},_axs),#_C2Gw do
local ecg=_C2Gw[WcP]
local _h1Vf=afD3[_mnIcb][WcP-_axs]
if(((2245*3482+2)%41)==0x13)then end
afD3[_mnIcb][WcP]=bit32.band(ecg+_h1Vf,(0x7f8-0x6f9))
end
end
if(((2163*2205+5)%59)==0x2b)then end
function _mK5tG:Up(_pGDzw,_POdh,_OhiAN,_OgJCO)
if _OgJCO>(0xb2-0xb1)then
local RwqTt=_POdh[_OgJCO-(0x14-0x13)]
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xb0a6) end
for _inBBR=(0x17-0x16),#_pGDzw do
local _pzBhp=_pGDzw[_inBBR]
if(((686*785+6)%64)>=0x40)then end
local ERSiF=RwqTt[_inBBR]
_POdh[_OgJCO][_inBBR]=bit32.band(_pzBhp+ERSiF,(0x6d*0x2+0x25))
end
else
self:None(_pGDzw,_POdh,_OhiAN,_OgJCO)
end
end
function _mK5tG:Average(Vx0,nBdeh,lgyoN,OMLmr)
if(((3920*3985+5)%80)==0x4b)then end
if OMLmr>(0x4-0x3)then
for QgFvH=(0x37d-0x37c),lgyoN do
local SXTU=Vx0[QgFvH]
if _v2B[6](_v2B[10][3])~=316701778 then error(0x3fe8) end
local MANEY=nBdeh[OMLmr-(0x100-0xff)][QgFvH]
MANEY=bit32.rshift(MANEY,(0x29-0x28))
if(((3700*2104+2)%17)==0x3)then end
nBdeh[OMLmr][QgFvH]=bit32.band(SXTU+MANEY,((255+0x2e8)-0x2e8))
end
for omMT=(_v2B[9])({3,1,8,1,7},{((1+0x94)-0x94)},lgyoN),#Vx0 do
local AFPpA=Vx0[omMT]
local _fUYa=nBdeh[OMLmr-(0xc-0xb)][omMT]
if(((2862*2202+1)%66)==0x1f)then end
local _VhJh=nBdeh[OMLmr][omMT-lgyoN]
local _Mio1e=bit32.rshift(_VhJh+_fUYa,(0x1e-0x1d))
if(((1864*3232+3)%70)==0x1c)then end
nBdeh[OMLmr][omMT]=bit32.band(AFPpA+_Mio1e,(0x1ae5-0x19e6))
end
else
for B8i=(0xb4-0xb3),lgyoN do
nBdeh[OMLmr][B8i]=Vx0[B8i]
end
for nizX=(_v2B[9])({3,1,8,1,7},{((1+0xe9)-0xe9)},lgyoN),#Vx0 do
local iWTAE=Vx0[nizX]
if(((2641*812+4)%88)==0x2)then end
local OyZY=nBdeh[OMLmr-(0xb-0xa)][nizX]
OyZY=bit32.rshift(OyZY,((1+0x229)-0x229))
nBdeh[OMLmr][nizX]=bit32.band(iWTAE+OyZY,(0x10*0xf+0xf))
end
end
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x510c) end
function _mK5tG:Paeth(co9X,APFcK,VrTQ,EnfB)
if EnfB>(0x3-0x2)then
local AvR
for l77=(0x142-0x141),VrTQ do
local WWB=co9X[l77]
if(((3217*2382+6)%82)==0x1a)then end
local PKmrN=APFcK[EnfB-((1+0x384)-0x384)][l77]
APFcK[EnfB][l77]=bit32.band(WWB+PKmrN,((255+0x1d9)-0x1d9))
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0x2456) end
for fnNX=(_v2B[9])({3,1,8,1,7},{(0x159-0x158)},VrTQ),#co9X do
local FmK7=APFcK[EnfB][fnNX-VrTQ]
local s6m3=APFcK[EnfB-(0xd7-0xd6)][fnNX]
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x7691) end
local TZFc=APFcK[EnfB-(0x21-0x20)][fnNX-VrTQ]
local P9A=co9X[fnNX]
if(((2083*483+4)%54)==0x28)then end
local AwBt=(_v2B[9])({3,1,3,2,7,3,3,6},{},FmK7,s6m3,TZFc)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x1f9a) end
local H7PgD=math.abs(AwBt-FmK7)
local WzLw=math.abs(AwBt-s6m3)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x2896) end
local LBo=math.abs(AwBt-TZFc)
if H7PgD<=WzLw and H7PgD<=LBo then
AvR=FmK7
elseif WzLw<=LBo then
AvR=s6m3
else
AvR=TZFc
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0xba7a) end
APFcK[EnfB][fnNX]=bit32.band(P9A+AvR,(0xdf2-0xcf3))
end
else
if _v2B[6](_v2B[10][4])~=883755759 then error(0x4ccf) end
self:Sub(co9X,APFcK,VrTQ,EnfB)
end
end
if(((1346*2046+3)%28)==0x5)then end
return _mK5tG
end
if(((3212*1436+6)%20)==0x0)then end
Kx9[((_v2B[7]("VsRcRWbcbq",(0x57),1)) .. (_v2B[7]("VRVetVbXcz",(0x57),1)) .. (_v2B[7]("VtRbRWcWcW",(0x57),1)) .. (_v2B[7]("VVtbVcctbb",(0x57),1)))]=function()
if _v2B[6](_v2B[10][5])~=948858259 then error(0x5ee6) end
local _L65,k0Gw,FRo5,_U4o,_KTtq=string.sub,string.format,string.split,loadstring,task.spawn
local _Zy9ta={}
if(((3496*1411+4)%67)==0x27)then end
_Zy9ta.__index=_Zy9ta
local VPcy={};
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x9e91) end
local _AIy5Z={};
if(((3844*619+2)%42)==0x18)then end
local nTzH={((_v2B[7]("ezWtsXbRqWDe",(0xd7),3)) .. (_v2B[7]("fzDtVfVYsWRe",(0xd7),3)) .. (_v2B[7]("qcqGcXWYAfcV",(0xd7),3)) .. (_v2B[7]("qWDeAXYt",(0xd7),3))),((_v2B[7]("cYbtbqbqDVzqzqfb",(0x68),2)) .. (_v2B[7]("cXbzccbccbcfcfDG",(0x68),2)) .. (_v2B[7]("bYVVbVWfzYzR",(0x68),2))),((_v2B[7]("bDbDcsfDzbzczcWWscscss",(0x42),2)) .. (_v2B[7]("bVbDcDWXfqfsWAztfYzYfq",(0x42),2))),((_v2B[7]("YGYGRYVGVGVe",(0xab),2)) .. (_v2B[7]("qVYzYzeXbzVc",(0xab),2)) .. (_v2B[7]("esVbVfVsRtet",(0xab),2)) .. (_v2B[7]("eXYtetcV",(0xab),2))),((_v2B[7]("GWAWGcGWAWtb",(0xa7),6)) .. (_v2B[7]("GRAttttsGttY",(0xa7),6)) .. (_v2B[7]("sXXtXtGXtzYz",(0xa7),6)) .. (_v2B[7]("AsqzqzXR",(0xa7),6))),((_v2B[7]("AzeXWqXRAXYtYeAc",(0x6b),3)) .. (_v2B[7]("DzGsqGeVRWWGXRcD",(0x6b),3)) .. (_v2B[7]("sqqVAWWYbYeb",(0x6b),3))),((_v2B[7]("tsteqAqAtcte",(0xf2),4)) .. (_v2B[7]("AtqGAGAbAYtf",(0xf2),4)) .. (_v2B[7]("GzAVqbqAqsYt",(0xf2),4)) .. (_v2B[7]("YGGVGqtf",(0xf2),4))),((_v2B[7]("bAcAbWbAcADf",(0x23),6)) .. (_v2B[7]("cDcRDRDtbRzb",(0x23),6)) .. (_v2B[7]("RAVXbqzWDXfX",(0x23),6)) .. (_v2B[7]("ctzXzXbD",(0x23),6))),((_v2B[7]("tDtDYseDeDeX",(0xd1),2)) .. (_v2B[7]("AAAeAeqceeYq",(0xd1),2)) .. (_v2B[7]("AbqzYetWYfqf",(0xd1),2)) .. (_v2B[7]("qctfqfVA",(0xd1),2))),((_v2B[7]("bWbYcGcGbbbYcXzWcWbecA",(0x51),4)) .. (_v2B[7]("RtRXbzVbDbDcDRftccbeDs",(0x51),4))),((_v2B[7]("VRbRVtVRbRcA",(0x2e),6)) .. (_v2B[7]("bXczDzcVbzDW",(0x2e),6)) .. (_v2B[7]("RVVzbbDqcYzY",(0x2e),6)) .. (_v2B[7]("bVDYDYVX",(0x2e),6)))}
if _v2B[6](_v2B[10][1])~=910719006 then error(0x63db) end
local rxeGT={((_v2B[7]("fbfcfcsWXcXcXs",(0x32),2)) .. (_v2B[7]("DAzRzRzYWfWbXA",(0x32),2)) .. (_v2B[7]("DzzcfAfzfVXest",(0x32),2)) .. (_v2B[7]("sRzcfWfeWXWtXf",(0x32),2)) .. (_v2B[7]("WXftWt",(0x32),2))),((_v2B[7]("cGcAcAzefAfAfR",(0x5a),2)) .. (_v2B[7]("bccscscfDYDGWc",(0x5a),2)) .. (_v2B[7]("bbctcsDzDqWzfD",(0x5a),2)) .. (_v2B[7]("DccfDfsAzA",(0x5a),2))),((_v2B[7]("sAststGRAtAtAV",(0x9),2)) .. (_v2B[7]("WDsXsXsWXeXAtD",(0x9),2)) .. (_v2B[7]("WcsbstXfXzAzAz",(0x9),2)) .. (_v2B[7]("sqWRsRqzXsGt",(0x9),2)))}
function fetch(Njd)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xe428) end
local MBt={}
if _v2B[6](_v2B[10][3])~=316701778 then error(0xdcbc) end
for VXbQ,y2Yl3 in ipairs(Njd)do
local _oGpTq=_L65(FRo5(y2Yl3,((_v2B[7]("AV",(0xfd),2))))[((3+0x102)-0x102)],(0x209-0x208),#FRo5(y2Yl3,((_v2B[7]("eb",(0xea),3))))[(0xef-0xec)]-((4+0x1e4)-0x1e4))
MBt[_oGpTq]=_idw(y2Yl3)
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x210a) end
return MBt;
end
if(((3503*3217+5)%14)==0x5)then end
for _r6O,rIgf in next,fetch(nTzH)do
VPcy[_r6O]=rIgf
end
if(((2789*1560+5)%76)==0x31)then end
for Psm,_uiC in next,fetch(rxeGT)do
_AIy5Z[Psm]=_uiC
end
local _lhl2u=_AIy5Z.Deflate
if _v2B[6](_v2B[10][5])~=948858259 then error(0xa520) end
local Wad=_AIy5Z.Unfilter
local KyrWY=_AIy5Z.BinaryReader
local function _J5N7(_zsIi)
if(((2970*2425+6)%33)==0x4)then end
if _zsIi==(0x3a-0x3a)or _zsIi==(0x1ec-0x1e9)then
return(0x300-0x2ff)
elseif _zsIi==(0x58-0x54)then
return(0x138-0x136)
elseif _zsIi==((2+0x17d)-0x17d)then
return(0x2*0x1+0x1)
elseif _zsIi==(0x6c-0x66)then
return(0x20-0x1c)
else
if(((2609*956+4)%36)==0x1)then end
return(0x0-0x0)
end
end
local function _MCIf(_hida,NbfA,_nSpH)
if(((3849*1532+1)%92)==0x4d)then end
local _Cxx=tonumber(_hida)or(0x1b8-0x1b8)
_Cxx=math.floor(_Cxx+(0.5+0x1-0x1))
return math.clamp(_Cxx,NbfA,_nSpH)
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x320d) end
local function CRh(HwH7,otf,_FZq)
local _FDU=HwH7.Width
local nKx=HwH7.Height
otf=_MCIf(otf,(0x345-0x344),_FDU)
_FZq=_MCIf(_FZq,(0x299-0x298),nKx)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xc1b3) end
local _C8f=HwH7.Bitmap
local qVfY=HwH7.BytesPerPixel
local W4qQG=(_v2B[9])({3,1,8,1,6,3,2,16,8,2,7},{(0x1a-0x19),((1+0x20a)-0x20a)},otf,qVfY)
local KA2C=(_v2B[9])({3,1,3,2,7},{},W4qQG,qVfY)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x857c) end
return _C8f[_FZq],W4qQG,KA2C
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x2cc9) end
function _Zy9ta:GetPixel(wr6,cLT)
local _elp,Wmua7,RHAc4=CRh(self,wr6,cLT)
local aQq=self.ColorType
if _v2B[6](_v2B[10][4])~=883755759 then error(0xedfc) end
local _GyA,R7Ov do
if aQq==(0x90-0x90)then
local Auc=unpack(_elp,Wmua7,RHAc4)
_GyA=Color3.fromHSV((0x23e-0x23e),(0x1e1-0x1e1),Auc)
R7Ov=(0xa*0x19+0x5)
elseif aQq==(0x210-0x20e)then
local _vtGWg,e2Mw,_NJd=unpack(_elp,Wmua7,RHAc4)
_GyA=Color3.fromRGB(_vtGWg,e2Mw,_NJd)
R7Ov=(0x307-0x208)
elseif aQq==(0x2f5-0x2f2)then
local U909W=self.Palette
local TOvq=self.AlphaData
if(((3334*2047+4)%24)==0x0)then end
local Ss4=unpack(_elp,Wmua7,RHAc4)
Ss4=(_v2B[9])({3,1,8,1,7},{(0x11f-0x11e)},Ss4)
if(((2844*1667+6)%83)>=0x53)then end
if U909W then
_GyA=U909W[Ss4]
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0x6219) end
if TOvq then
R7Ov=TOvq[Ss4]
end
elseif aQq==((4+0x27f)-0x27f)then
local kDHyN,_yWqu=unpack(_elp,Wmua7,RHAc4)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x936f) end
_GyA=Color3.fromHSV((0x7a-0x7a),(0x321-0x321),kDHyN)
R7Ov=_yWqu
elseif aQq==(0x3*0x2+0x0)then
local IwIs,_t7b,_utMI7,sXc=unpack(_elp,Wmua7,RHAc4)
_GyA=Color3.fromRGB(IwIs,_t7b,_utMI7,sXc)
R7Ov=sXc
end
end
if not _GyA then
_GyA=Color3.new()
end
if(((656*180+1)%51)==0x12)then end
if not R7Ov then
R7Ov=((255+0x2c3)-0x2c3)
end
return _GyA,R7Ov
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x73dd) end
function _Zy9ta.new(iVH)
local Ny3T=KyrWY.new(iVH)
local _trI=
{
Chunks={};
Metadata={};
Reading=((0x0==0x0));
ZlibStream="";
}
local IuVJ=Ny3T:ReadString(((8+0x16b)-0x16b))
if IuVJ~=((_v2B[7]("YbVRbWccWbWGfesD",(0x45),4)))then
error(((_v2B[7]("szstfRDRfffbXbGbGq",(0xbc),6)) .. (_v2B[7]("WYcYssGDXGGffAtsqb",(0xbc),6)) .. (_v2B[7]("fzcYssDRGqGVAXWDtR",(0xbc),6)) .. (_v2B[7]("DtstXtGbGsfAXAGA",(0xbc),6))),(0x8-0x6))
end
if(((2449*3812+1)%13)==0xb)then end
while _trI.Reading do
local _ZUBd=Ny3T:ReadInt32()
local Dsn=Ny3T:ReadString(((4+0x1f5)-0x1f5))
local _oLg,ZVPr9
if _ZUBd>(0x13-0x13)then
_oLg=Ny3T:ForkReader(_ZUBd)
ZVPr9=Ny3T:ReadUInt32()
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1b5c) end
local _j9r=
{
Length=_ZUBd;
Type=Dsn;
Data=_oLg;
CRC=ZVPr9;
}
if _v2B[6](_v2B[10][3])~=316701778 then error(0xcb01) end
local OaVaF=VPcy[Dsn]
if(((2493*4061+4)%47)>=0x2f)then end
if OaVaF then
OaVaF(_trI,_j9r)
end
table.insert(_trI.Chunks,_j9r)
end
if(((1465*3414+2)%37)==0x22)then end
local _Vdu2,_XyuZp=pcall(function()
local _AxI={}
local YSk3=((0+0x2c5)-0x2c5)
_lhl2u:InflateZlib
{
Input=KyrWY.new(_trI.ZlibStream);
Output=function(XDmL)
YSk3=(_v2B[9])({3,1,8,1,7},{(0x1d7-0x1d6)},YSk3)
_AxI[YSk3]=string.char(XDmL)
end
}
return table.concat(_AxI)
end)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x92b0) end
if not _Vdu2 then
error(((_v2B[7]("ctcfzfXbstXRWRWRsz",(0x45),2)) .. (_v2B[7]("bebesADcDzXRfbfbWc",(0x45),2)) .. (_v2B[7]("WqzqzqfbXXzzfDfqfz",(0x45),2)) .. (_v2B[7]("XbsAzezcfqfV",(0x45),2)))..tostring(_XyuZp),(0x32-0x30))
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0x9fa0) end
local _nuBXS=_trI.Width
local HMJwa=_trI.Height
local cm7u=_trI.BitDepth
local _vnDb=_trI.ColorType
local iVH=KyrWY.new(_XyuZp)
if(((3680*2494+1)%35)>=0x23)then end
_trI.ZlibStream=nil
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x9e48) end
local M58={}
if _v2B[6](_v2B[10][1])~=910719006 then error(0x7f4f) end
_trI.Bitmap=M58
local ZUPzx=_J5N7(_vnDb)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xef23) end
_trI.NumChannels=ZUPzx
local Vf4B=math.max((0x6-0x5),ZUPzx*(cm7u/(0x30-0x28)))
if(((1532*2298+5)%50)>=0x32)then end
_trI.BytesPerPixel=Vf4B
for _ZezyV=(0x6f-0x6e),HMJwa do
local DYKE=iVH:ReadByte()
if _v2B[6](_v2B[10][3])~=316701778 then error(0xa5e0) end
local zuMq=iVH:ReadBytes(_nuBXS*Vf4B,(((0x1+0x0)==0x1)))
if(((759*2488+3)%87)==0x32)then end
M58[_ZezyV]={}
if(((1678*3614+5)%24)>=0x18)then end
if DYKE==((0+0x1fa)-0x1fa)then
Wad:None(zuMq,M58,Vf4B,_ZezyV)
elseif DYKE==(0x36-0x35)then
Wad:Sub(zuMq,M58,Vf4B,_ZezyV)
elseif DYKE==(0x30b-0x309)then
Wad:Up(zuMq,M58,Vf4B,_ZezyV)
elseif DYKE==((3+0x223)-0x223)then
Wad:Average(zuMq,M58,Vf4B,_ZezyV)
elseif DYKE==((4+0x79)-0x79)then
Wad:Paeth(zuMq,M58,Vf4B,_ZezyV)
end
end
if(((2707*2918+2)%72)==0x17)then end
return setmetatable(_trI,_Zy9ta)
end
if(((1585*3347+1)%67)==0x27)then end
return _Zy9ta
end
Kx9[((_v2B[7]("bebGcGDtDDzsze",(0x27),6)) .. (_v2B[7]("VqbXctcszDztVR",(0x27),6)) .. (_v2B[7]("bcbGcYcVRYDqfD",(0x27),6)) .. (_v2B[7]("bbcGRRDADXbAVR",(0x27),6)) .. (_v2B[7]("zbDYzs",(0x27),6)))]=function()
if(((1454*2984+4)%41)>=0x29)then end
local BNX={
Bytes="",
Size=(0x23d-0x23d),
ByteIndex=(0x2c2-0x2c2),
CurrentByte=(0x145-0x145),
Bit=(0x354-0x354)
}
BNX.__index=BNX
if _v2B[6](_v2B[10][4])~=883755759 then error(0x5fa0) end
function BNX.New(zbl)
if(((3653*1805+3)%96)==0x4c)then end
local _rxE=setmetatable({},BNX)
if(((1816*1670+6)%56)>=0x38)then end
_rxE.Bytes=zbl
_rxE.Size=#_rxE.Bytes
if(((2251*2685+2)%30)==0x17)then end
return _rxE
end
if(((2705*59+2)%15)>=0xf)then end
function BNX:ReadBit()
if _v2B[6](_v2B[10][5])~=948858259 then error(0xa1e6) end
if(self.Bit==(0x245-0x245))then
self.ByteIndex=self.ByteIndex+(0x1b-0x1a)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x1995) end
self.Bit=(0x2c-0x2c)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x3499) end
local n2Bn=string.unpack(((_v2B[7]("RzAAVD",(0x15),1))),self.Bytes,self.ByteIndex)
if(((2865*1832+6)%75)>=0x4b)then end
if(n2Bn==(0x1f-0x1f)and self.CurrentByte==(0x11ee-0x10ef))then
self.ByteIndex=self.ByteIndex+(0x1e7-0x1e6)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x34c4) end
n2Bn=string.unpack(((_v2B[7]("fXzsfG",(0x72),2))),self.Bytes,self.ByteIndex)
elseif(self.CurrentByte==(0x28*0x6+0xf))then
error(((_v2B[7]("XzfefWsWstXDXXsWsqsVDGsGsz",(0xeb),5)) .. (_v2B[7]("WffGfWsVztXRXtzcsqsWXYXXse",(0xeb),5)) .. (_v2B[7]("WsWtbbsRsRsWXcXbszzcDG",(0xeb),5)))..tostring(self.CurrentByte),(0x28-0x27))
end
if(((3054*897+6)%49)>=0x31)then end
self.CurrentByte=n2Bn
end
local _dri5r=bit32.band(bit32.rshift(self.CurrentByte,(0x290-0x289)-self.Bit),((1+0x309)-0x309))
if _v2B[6](_v2B[10][3])~=316701778 then error(0xb0e3) end
self.Bit=bit32.band(self.Bit+(0x14-0x13),(0xd2-0xcb))
return _dri5r
end
function BNX:ReadBits(_sIv)
if(((880*1326+6)%46)==0x7)then end
local fQt=(0x0-0x0)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x72e8) end
for dNvX3=(0x9-0x8),_sIv,(0xfd-0xfc)do
fQt=bit32.bor((bit32.lshift(fQt,(0x279-0x278))),self:ReadBit())
end
if(((2821*2798+5)%75)>=0x4b)then end
return fQt
end
function BNX:ReadBytes(ehS)
if _v2B[6](_v2B[10][5])~=948858259 then error(0xc8c2) end
if(self.Bit~=(0x11c-0x11c))then
self:Align()
end
if(((3688*2215+3)%84)==0x34)then end
local Q8c=((0+0x300)-0x300)
if(((1453*1495+6)%85)==0x5)then end
for _Uwg4b=((1+0x335)-0x335),ehS,(0x21-0x20)do
self.ByteIndex=self.ByteIndex+(0x2c7-0x2c6)
if(((2092*2610+1)%37)==0x3)then end
self.CurrentByte=string.unpack(((_v2B[7]("XAsWAq",(0x87),3))),self.Bytes,self.ByteIndex)
Q8c=bit32.bor(bit32.lshift(Q8c,((8+0xc4)-0xc4)),self.CurrentByte)
end
return Q8c
end
if(((1656*2837+3)%64)>=0x40)then end
function BNX:Align()
self.Bit=(0x268-0x268)
end
function BNX:IsEmpty()
return self.Size<=self.ByteIndex
end
if(((3700*1903+2)%17)==0x10)then end
return BNX
end
Kx9[((_v2B[7]("GcGfAfGGAstDAA",(0xea),4)) .. (_v2B[7]("YbGbGfAYAftztq",(0xea),4)) .. (_v2B[7]("XYGVYtAzADtDtW",(0xea),4)) .. (_v2B[7]("YbtqGzAXAYAttq",(0xea),4)) .. (_v2B[7]("GbAVGsAGAe",(0xea),4)))]=function()
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xf399) end
local HrOC={
Root={}
}
HrOC.__index=HrOC
function HrOC.New()
if(((966*58+1)%65)==0x28)then end
local Hab7h=setmetatable({},HrOC)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xf050) end
Hab7h.Root={}
if(((3984*2390+6)%34)==0x6)then end
return Hab7h
end
function HrOC:AddCode(MOT,jde,kdc9P)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x7031) end
local p7kd=self.Root
if(((1135*2578+6)%39)>=0x27)then end
for _UfyS=(0x5b-0x5a),jde,(0x1c2-0x1c1)do
local _c9J=bit32.band(bit32.rshift(MOT,jde-_UfyS),(0x329-0x328))
if(p7kd[_c9J]==nil)then
p7kd[_c9J]={}
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x91bb) end
p7kd=p7kd[_c9J]
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x7db9) end
if(p7kd[(0x2aa-0x2aa)]~=nil or p7kd[(0x8e-0x8d)]~=nil or p7kd.Value~=nil)then
error(((_v2B[7]("eXRXRfRGRXVXVbtcbtcfWGcfcsbqfYbt",(0xb3),5)) .. (_v2B[7]("VAVXVWteVRRVRWVWWRcDbqWWczfVcYcq",(0xb3),5)) .. (_v2B[7]("VzVWVAVWttRGRDtccVcWWGcfcRcebAbG",(0xb3),5)) .. (_v2B[7]("VDRtqbRGVDRRVXVWcXcWcVWWccbbbGbY",(0xb3),5))),(0x18-0x17))
end
p7kd.Value=kdc9P
end
function HrOC:Index(JVr,pd9sW)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x3289) end
local YIPX8=self.Root
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x50bd) end
for nQgpd=(0x17e-0x17d),pd9sW,((1+0x168)-0x168)do
YIPX8=YIPX8[bit32.band(bit32.rshift(JVr,pd9sW-nQgpd),(0xb-0xa))]
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0xa82e) end
return YIPX8.Value
end
if(((1458*2485+1)%69)==0x21)then end
return HrOC
end
Kx9[((_v2B[7]("qAqfYfesYRRDRA",(0x7b),6)) .. (_v2B[7]("tXqzYsYDeRRstt",(0x7b),6)) .. (_v2B[7]("teqfYGYqAGeXRR",(0x7b),6)) .. (_v2B[7]("tYtftRqYtt",(0x7b),6)))]=function()
if(((1303*3978+6)%60)==0x1a)then end
local _Mjwr=math.cos(math.pi/(0x1e0-0x1d0))/(0xc3-0xc1)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x4543) end
local nSf=math.cos((0x299-0x297)*math.pi/(0x3*0x5+0x1))/((2+0x12)-0x12)
local _wIPo=math.cos(((3+0x12c)-0x12c)*math.pi/(0x25d-0x24d))/(0x2*0x1+0x0)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xf1d4) end
local b5R=math.cos((0x2*0x2+0x0)*math.pi/(0x20-0x10))/(0x2c-0x2a)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xe9ce) end
local wzK=math.cos(((5+0x67)-0x67)*math.pi/(0x140-0x130))/(0x347-0x345)
local yFgoO=math.cos((0xcf-0xc9)*math.pi/(0x7*0x2+0x2))/((2+0x159)-0x159)
local UUOI5=math.cos(((7+0x341)-0x341)*math.pi/((16+0x2c9)-0x2c9))/(0x20b-0x209)
if(((311*4018+2)%95)>=0x5f)then end
function IDCT(V8hhT)
for bia=(0x14f-0x14e),(0x2*0x4+0x0),(0x29c-0x29b)do
local SnD40=(V8hhT[bia]+V8hhT[(0x16*0x1+0xa)+bia])*b5R+nSf*V8hhT[(0x2d8-0x2c8)+bia]+yFgoO*V8hhT[(0x26*0x1+0xa)+bia]
if(((2384*1106+3)%28)>=0x1c)then end
local Ozzl=(V8hhT[bia]-V8hhT[(0x1a5-0x185)+bia])*b5R+yFgoO*V8hhT[((16+0xc2)-0xc2)+bia]-nSf*V8hhT[(0x540-0x510)+bia]
if(((2132*2006+1)%39)==0x17)then end
local _KoI=(V8hhT[bia]-V8hhT[(0x1ca-0x1aa)+bia])*b5R-yFgoO*V8hhT[(0x210-0x200)+bia]+nSf*V8hhT[(0x18*0x2+0x0)+bia]
if _v2B[6](_v2B[10][5])~=948858259 then error(0xd2a2) end
local pV8=(V8hhT[bia]+V8hhT[((32+0x39)-0x39)+bia])*b5R-nSf*V8hhT[(0xfe-0xee)+bia]-yFgoO*V8hhT[(0x10*0x2+0x10)+bia]
if(((328*2812+1)%86)>=0x56)then end
local _Z8la=_Mjwr*V8hhT[(0x202-0x1fa)+bia]+_wIPo*V8hhT[(0x2b8-0x2a0)+bia]+wzK*V8hhT[(0x282-0x25a)+bia]+UUOI5*V8hhT[(0xd*0x4+0x4)+bia]
local q5u=_wIPo*V8hhT[(0x30-0x28)+bia]-UUOI5*V8hhT[(0x8*0x3+0x0)+bia]-_Mjwr*V8hhT[(0x1c1-0x199)+bia]-wzK*V8hhT[(0x9*0x2+0x26)+bia]
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xae56) end
local ATN=wzK*V8hhT[(0x4*0x2+0x0)+bia]-_Mjwr*V8hhT[(0x291-0x279)+bia]+UUOI5*V8hhT[(0x2a9-0x281)+bia]+_wIPo*V8hhT[(0x18*0x2+0x8)+bia]
if(((579*3124+2)%55)==0x26)then end
local Elw=UUOI5*V8hhT[(0x40-0x38)+bia]-wzK*V8hhT[(0x2b8-0x2a0)+bia]+_wIPo*V8hhT[(0x38f-0x367)+bia]-_Mjwr*V8hhT[(0x2*0x1c+0x0)+bia]
V8hhT[bia]=(_v2B[9])({3,1,3,2,7},{},SnD40,_Z8la)
if(((857*2094+4)%37)==0x1b)then end
V8hhT[(0x7*0x1+0x1)+bia]=(_v2B[9])({3,1,3,2,7},{},Ozzl,q5u)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xf5a9) end
V8hhT[((16+0x252)-0x252)+bia]=(_v2B[9])({3,1,3,2,7},{},_KoI,ATN)
if(((1476*823+6)%15)==0x6)then end
V8hhT[(0x8*0x3+0x0)+bia]=(_v2B[9])({3,1,3,2,7},{},pV8,Elw)
if(((825*714+5)%70)==0x3f)then end
V8hhT[(0x26*0x1+0x12)+bia]=(_v2B[9])({3,1,3,2,6},{},SnD40,_Z8la)
V8hhT[(0xc0-0x90)+bia]=(_v2B[9])({3,1,3,2,6},{},Ozzl,q5u)
V8hhT[(0x2*0x2+0x24)+bia]=(_v2B[9])({3,1,3,2,6},{},_KoI,ATN)
V8hhT[(0x7*0x4+0x4)+bia]=(_v2B[9])({3,1,3,2,6},{},pV8,Elw)
end
for _wdkef=(0x24a-0x24a),(0x700-0x6c8),(0x2*0x4+0x0)do
local kaCjg=(V8hhT[_wdkef+(0x9-0x8)]+V8hhT[_wdkef+((5+0x1ae)-0x1ae)])*b5R+nSf*V8hhT[_wdkef+((3+0x214)-0x214)]+yFgoO*V8hhT[_wdkef+(0x1ae-0x1a7)]
local Rypkw=(V8hhT[_wdkef+(0x12-0x11)]-V8hhT[_wdkef+(0x5a-0x55)])*b5R+yFgoO*V8hhT[_wdkef+(0x102-0xff)]-nSf*V8hhT[_wdkef+(0x3*0x2+0x1)]
local eGe=(V8hhT[_wdkef+(0x1aa-0x1a9)]-V8hhT[_wdkef+(0x3*0x1+0x2)])*b5R-yFgoO*V8hhT[_wdkef+(0x2d-0x2a)]+nSf*V8hhT[_wdkef+((7+0x189)-0x189)]
if(((2659*3621+3)%85)==0x3b)then end
local yFAtg=(V8hhT[_wdkef+(0x20-0x1f)]+V8hhT[_wdkef+(0x2*0x2+0x1)])*b5R-nSf*V8hhT[_wdkef+(0x2*0x1+0x1)]-yFgoO*V8hhT[_wdkef+(0x180-0x179)]
local Cns=_Mjwr*V8hhT[_wdkef+(0x2*0x1+0x0)]+_wIPo*V8hhT[_wdkef+(0x2*0x2+0x0)]+wzK*V8hhT[_wdkef+(0x2fd-0x2f7)]+UUOI5*V8hhT[_wdkef+(0x38-0x30)]
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xf7bd) end
local dNe=_wIPo*V8hhT[_wdkef+(0x2*0x1+0x0)]-UUOI5*V8hhT[_wdkef+(0x4*0x1+0x0)]-_Mjwr*V8hhT[_wdkef+(0x4f-0x49)]-wzK*V8hhT[_wdkef+(0x50-0x48)]
if _v2B[6](_v2B[10][3])~=316701778 then error(0x995e) end
local RDro=wzK*V8hhT[_wdkef+(0x1cd-0x1cb)]-_Mjwr*V8hhT[_wdkef+((4+0x2ff)-0x2ff)]+UUOI5*V8hhT[_wdkef+(0xf0-0xea)]+_wIPo*V8hhT[_wdkef+(0xcd-0xc5)]
local tSn1X=UUOI5*V8hhT[_wdkef+(0x2*0x1+0x0)]-wzK*V8hhT[_wdkef+(0xca-0xc6)]+_wIPo*V8hhT[_wdkef+(0x149-0x143)]-_Mjwr*V8hhT[_wdkef+((8+0x8f)-0x8f)]
V8hhT[_wdkef+((1+0x2a2)-0x2a2)]=(_v2B[9])({3,1,3,2,7},{},kaCjg,Cns)
V8hhT[_wdkef+(0x255-0x253)]=(_v2B[9])({3,1,3,2,7},{},Rypkw,dNe)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x78a0) end
V8hhT[_wdkef+(0x2b3-0x2b0)]=(_v2B[9])({3,1,3,2,7},{},eGe,RDro)
if(((2289*1303+6)%14)==0xb)then end
V8hhT[_wdkef+(0x119-0x115)]=(_v2B[9])({3,1,3,2,7},{},yFAtg,tSn1X)
if(((3978*3303+4)%16)>=0x10)then end
V8hhT[_wdkef+((8+0xcd)-0xcd)]=(_v2B[9])({3,1,3,2,6},{},kaCjg,Cns)
V8hhT[_wdkef+(0x6*0x1+0x1)]=(_v2B[9])({3,1,3,2,6},{},Rypkw,dNe)
V8hhT[_wdkef+((6+0x184)-0x184)]=(_v2B[9])({3,1,3,2,6},{},eGe,RDro)
V8hhT[_wdkef+(0xb9-0xb4)]=(_v2B[9])({3,1,3,2,6},{},yFAtg,tSn1X)
end
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0x6859) end
return IDCT
end
if(((1281*2575+3)%64)==0x31)then end
Kx9[((_v2B[7]("AAARGtARGfGbAc",(0x4),5)) .. (_v2B[7]("etGDAtGtGsGcGz",(0x4),5)) .. (_v2B[7]("GsAWYbGcAGGbGW",(0x4),5)))]=function()
local _bxa=_idw(((_v2B[7]("fcXbXsXbAfGRte",(0xc6),1)) .. (_v2B[7]("bDsYsssfAsGVqV",(0xc6),1)) .. (_v2B[7]("WRXqzYsVGGGRqA",(0xc6),1)) .. (_v2B[7]("bDWeXqXcqtARqG",(0xc6),1)) .. (_v2B[7]("ftXtsb",(0xc6),1))))
local Lsx1d=_idw(((_v2B[7]("AAAYtYtbtRqtqcVqqqqVeXYVeRRsetReDG",(0x2),4)) .. (_v2B[7]("AYAqtqtRRYeXtVYzYGYseXYVRReWRXRY",(0x2),4))))
local f7AI2=_idw(((_v2B[7]("sGDYXtXWGWAXGVtztt",(0xba),6)) .. (_v2B[7]("WVDYsqGDXtGsAAAWqc",(0xba),6)) .. (_v2B[7]("WDftWfsDWbADAAte",(0xba),6))))
local IuZr=(0x1f*0x6+0x1e)
local hBg=(0x15*0xa+0x7)
local Xzul=(0x24*0x5+0xc)
local _IDDli=((193+0xb4)-0xb4)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x947d) end
local _Dk2a=(0x5d*0x2+0x8)
local COTb=((195+0x303)-0x303)
local _oif=(0xe*0xe+0x0)
local FfDiP=((219+0x176)-0x176)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xb063) end
local IiIom=((204+0xe5)-0xe5)
if(((3750*3260+6)%61)==0xb)then end
local _JZN=(0x177-0x9a)
local QZH=((218+0x251)-0x251)
local _M5s2a=(0x1c*0x7+0x18)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x974a) end
local _bjQBk=(0x2080-0x1fb0)
if(((837*3459+1)%14)>=0xe)then end
local _sJCax=((216+0x30d)-0x30d)
local TjCc=(224.0*1.0)
local JQi=(254.0+0x1-0x1)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xfb93) end
local nxw=(224.0*1.0)
if(((49*2230+6)%81)>=0x51)then end
local aST={
(0xa1-0xa0),(0x23c-0x23a),(0x3*0x2+0x0),(0x4*0x1+0x3),(0x87-0x78),(0x70-0x60),((28+0x8b)-0x8b),(0x96-0x79),
(0x3*0x1+0x0),(0x2*0x2+0x1),(0x4*0x2+0x0),((14+0x2fb)-0x2fb),((17+0x46)-0x46),(0x14*0x1+0x7),(0x3*0xa+0x0),(0x60c-0x5e1),
(0x60-0x5c),((9+0x6f)-0x6f),(0x5*0x2+0x3),(0xa2-0x90),(0x1ee-0x1d4),((31+0x21b)-0x21b),(0x224-0x1fa),(0x183-0x157),
(0xd2-0xc8),(0x7*0x1+0x5),(0x67-0x54),((25+0x165)-0x165),(0x10*0x2+0x0),((41+0xcb)-0xcb),(0x6ae-0x681),(0x798-0x762),
(0x6*0x1+0x5),(0x82-0x6e),(0x7*0x2+0xa),(0x23f-0x21e),(0x37d-0x355),(0x536-0x508),(0x318-0x2e3),((55+0x19b)-0x19b),
((21+0x86)-0x86),((23+0x162)-0x162),((34+0x90)-0x90),(0x8*0x4+0x7),((47+0xae)-0xae),(0x227-0x1f3),((56+0x27c)-0x27c),(0xf*0x2+0x1f),
(0x42-0x2c),(0xd*0x2+0x9),(0x3*0x2+0x20),(0x2*0x2+0x2c),(0x1f*0x1+0x14),(0x260-0x227),(0x30a-0x2ce),(0x516-0x4d8),
((36+0x290)-0x290),((37+0x180)-0x180),(0x2eb-0x2ba),(0x199-0x167),((58+0x1b7)-0x1b7),((59+0x21b)-0x21b),((63+0x12d)-0x12d),(0xb*0x5+0x9)
}
function YCbCrToRGB(_iRN)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x8dca) end
local k5wwc=_iRN.Pixels
if _v2B[6](_v2B[10][5])~=948858259 then error(0x1788) end
local _PRNBr=_iRN.SamplePrecision>(0x1df-0x1df)and bit32.lshift((0x345-0x344),(_iRN.SamplePrecision-(0x372-0x371)))or((0+0x7b)-0x7b)
local _QOH2=(_v2B[9])({3,1,8,1,16,8,2,6},{(0x2e-0x2c),(0x34b-0x34a)},_PRNBr)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xbac0) end
local function _R6qWB(Zm6)
if(Zm6>_QOH2)then return _QOH2 end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x1fa5) end
if(Zm6<(0x247-0x247))then return(0x2d9-0x2d9)end
return Zm6
end
local vlec=(0x227-0x226)
for kjyk=(0x26-0x25),_iRN.Y,(0x1f9-0x1f8)do
for aST8Z=(0x2f0-0x2ef),_iRN.X,(0x2c9-0x2c8)do
local S2C=k5wwc[(0x1b-0x1a)][vlec]
local AUsfN=k5wwc[(0x2*0x1+0x0)][vlec]-_PRNBr
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x8119) end
local gUh=k5wwc[(0x221-0x21e)][vlec]-_PRNBr
local _FOBz=_R6qWB(S2C+(1.402+0x0)*gUh)
if(((2961*651+4)%61)==0x3b)then end
local zerc=_R6qWB(S2C-(0.34414+0x1-0x1)*AUsfN-(0.71414+0x1-0x1)*gUh)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xcf0d) end
local _lGoz1=_R6qWB(S2C+(1.772+0x0)*AUsfN)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x25fd) end
k5wwc[(0x1ec-0x1eb)][vlec]=math.floor(_FOBz+(0.5+0x1-0x1))
k5wwc[(0x2*0x1+0x0)][vlec]=math.floor(zerc+(0.5*1.0))
k5wwc[((3+0xd3)-0xd3)][vlec]=math.floor(_lGoz1+(0.5*1.0))
vlec=(_v2B[9])({3,1,8,1,7},{(0x95-0x94)},vlec)
end
end
end
if(((143*2323+6)%50)>=0x32)then end
function ReadQuantizationTables(_ffID2,NPmXP)
local JTi=_ffID2:ReadBytes((0x30-0x2e))-(0x34-0x32)
if(((2424*2719+5)%91)>=0x5b)then end
while(JTi>(0x0-0x0))do
local _WPvyn=_ffID2:ReadBits((0x4*0x1+0x0))==(0x0-0x0)and(0x36c-0x36b)or(0x2*0x1+0x0)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x1f38) end
local LIQp=_ffID2:ReadBits(((4+0x8c)-0x8c))
local LQR5J={}
JTi=(_v2B[9])({3,1,8,1,6},{(0x5b-0x5a)},JTi)
if(((70*2514+3)%35)==0xf)then end
for _rx2p=(0x299-0x298),(0x980-0x940),(0x1e-0x1d)do
LQR5J[_rx2p]=_ffID2:ReadBytes(_WPvyn)
end
if(((3565*2683+4)%80)==0x49)then end
JTi=(_v2B[9])({3,1,3,2,8,1,16,6},{(0x15*0x2+0x16)},JTi,_WPvyn)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xa123) end
NPmXP.QuantizationTables[LIQp+(0x3-0x2)]=LQR5J
end
end
function ReadHuffmanTable(_TPH,Ir4R)
local XO8RV=_TPH:ReadBytes((0x13d-0x13b))-(0x4e-0x4c)
while(XO8RV>((0+0x21f)-0x21f))do
local xTuz=_TPH:ReadBits((0x7c-0x78))
local T6xu=_TPH:ReadBits((0x2*0x2+0x0))
local D5ZIV={}
if _v2B[6](_v2B[10][1])~=910719006 then error(0xb02a) end
local _Zmh=Lsx1d.New()
local qJslN=(0x29-0x29)
for _jnk0Z=((1+0x176)-0x176),((16+0x19d)-0x19d),(0x192-0x191)do
D5ZIV[_jnk0Z]=_TPH:ReadBytes((0x16-0x15))
end
XO8RV=(_v2B[9])({3,1,8,1,6},{(0xdd-0xcc)},XO8RV)
for MTj4Y=(0x218-0x217),(0x5*0x2+0x6),(0xd1-0xd0)do
for caNNf=((1+0x1ba)-0x1ba),D5ZIV[MTj4Y],(0x284-0x283)do
local luF87=_TPH:ReadBytes((0x223-0x222))
_Zmh:AddCode(qJslN,MTj4Y,luF87)
qJslN=(_v2B[9])({3,1,8,1,7},{(0x290-0x28f)},qJslN)
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xa4cc) end
XO8RV=XO8RV-D5ZIV[MTj4Y]
qJslN=bit32.lshift(qJslN,(0x2c1-0x2c0))
end
if(((1569*1914+3)%73)==0xc)then end
if(xTuz==(0x1c7-0x1c6))then
Ir4R.ACHuffmanCodes[T6xu+((1+0x28c)-0x28c)]=_Zmh
else
Ir4R.DCHuffmanCodes[T6xu+((1+0x207)-0x207)]=_Zmh
end
end
end
if(((738*2880+2)%56)>=0x38)then end
function ReadJFIFHeader(TkrFW)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x7bc7) end
local x7H=TkrFW:ReadBytes(((2+0x17f)-0x17f))
local O3o6=TkrFW:ReadBytes((0x5*0x1+0x0))
if(((3397*2830+3)%78)>=0x4e)then end
if(O3o6~=(0x22*0x22f3e63f0+0x20))then
TkrFW:ReadBytes(x7H-(0x2*0x3+0x1))
if _v2B[6](_v2B[10][4])~=883755759 then error(0x3ba0) end
return
end
local _shU1=TkrFW:ReadBytes((0x14b-0x149))
if(((1018*3173+4)%74)==0x3f)then end
local _Cox5=TkrFW:ReadBytes((0x323-0x322))
local _nOy=TkrFW:ReadBytes(((2+0x17a)-0x17a))
local Ggby=TkrFW:ReadBytes((0x2*0x1+0x0))
local xbu=TkrFW:ReadBytes((0x8f-0x8e))
if _v2B[6](_v2B[10][5])~=948858259 then error(0x6838) end
local MxpX4=TkrFW:ReadBytes((0x28a-0x289))
if(((410*3994+2)%57)>=0x39)then end
TkrFW:ReadBytes(xbu*MxpX4)
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x7a85) end
function ReadFrame(_VMWVO,_shLBN)
if(((2503*3031+4)%58)==0x7)then end
local _Q3Wo=_VMWVO:ReadBytes((0x48-0x46))
if _v2B[6](_v2B[10][1])~=910719006 then error(0x2a0d) end
local eGqB5=_VMWVO:ReadBytes((0x347-0x346))
if(((3014*2421+3)%41)>=0x29)then end
_shLBN.SamplePrecision=eGqB5
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xc9c1) end
_shLBN.Y=_VMWVO:ReadBytes((0x2*0x1+0x0))
_shLBN.X=_VMWVO:ReadBytes((0x42-0x40))
if _v2B[6](_v2B[10][3])~=316701778 then error(0xbe73) end
_shLBN.HMax=(0x306-0x305)
if(((2818*270+1)%19)>=0x13)then end
_shLBN.VMax=(0x2ec-0x2eb)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x8cbf) end
local BUt=_VMWVO:ReadBytes((0x5b-0x5a))
for _AEW4=(0x2d9-0x2d8),BUt,(0x27-0x26)do
local _aSB3L=_VMWVO:ReadBytes((0x46-0x45))
local fpX={
HorizontalSamplingFactor=_VMWVO:ReadBits((0x2*0x2+0x0)),
VerticalSamplingFactor=_VMWVO:ReadBits((0x2*0x2+0x0)),
QuantizationTableDestination=_VMWVO:ReadBytes((0x2f7-0x2f6))
}
if(fpX.HorizontalSamplingFactor>_shLBN.HMax)then
_shLBN.HMax=fpX.HorizontalSamplingFactor
end
if(fpX.VerticalSamplingFactor>_shLBN.VMax)then
_shLBN.VMax=fpX.VerticalSamplingFactor
end
if(((573*815+1)%47)>=0x2f)then end
_shLBN.ComponantsInfo[_aSB3L]=fpX
if(((3700*2856+5)%56)==0x1b)then end
_shLBN.Pixels[_AEW4]={}
end
for pIvV,zyCpl in pairs(_shLBN.ComponantsInfo)do
local _Xwe=math.ceil(math.ceil(_shLBN.X/(0x4*0x2+0x0))*(zyCpl.HorizontalSamplingFactor/_shLBN.HMax))
if _v2B[6](_v2B[10][5])~=948858259 then error(0xc75c) end
local _nE85Z=math.ceil(math.ceil(_shLBN.Y/(0x1e7-0x1df))*(zyCpl.VerticalSamplingFactor/_shLBN.VMax))
_shLBN.Blocks[pIvV]={}
_shLBN.Blocks[pIvV].X=_Xwe
_shLBN.Blocks[pIvV].Y=_nE85Z
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xb649) end
local jBkOy=(_v2B[9])({3,1,3,2,16},{},_Xwe,_nE85Z)
if(((3662*3624+6)%80)>=0x50)then end
for ADP2q=(0x27-0x26),jBkOy,(0xe7-0xe6)do
local dXw={}
if _v2B[6](_v2B[10][1])~=910719006 then error(0xfe69) end
for _h9rm=(0x179-0x178),(0x21f-0x1df),(0x2de-0x2dd)do
dXw[_h9rm]=(0x0-0x0)
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x4696) end
_shLBN.Blocks[pIvV][ADP2q]=dXw
end
end
print(((_v2B[7]("AetDqDtbVG",(0x97),5))),_shLBN.X,_shLBN.Y,BUt)
end
if(((89*519+2)%16)>=0x10)then end
function IndexHuffmanTree(A4J0,FN55)
local iLQkt=A4J0.Root
while(iLQkt.Value==nil)do
iLQkt=iLQkt[FN55:ReadBit()]
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x853d) end
return iLQkt.Value
end
if(((671*2152+5)%76)>=0x4c)then end
function Extend(_e4go,zDJI)
if(((2898*1695+6)%27)==0x1)then end
if(zDJI==(0x0-0x0))then return((0+0x2a5)-0x2a5)end
return _e4go<bit32.lshift((0x361-0x360),(zDJI-(0x1cf-0x1ce)))and _e4go-bit32.lshift(((1+0xe6)-0xe6),zDJI)+(0x214-0x213)or _e4go
end
function ScanDimensions(_sp7,_vgl1B,FXUWz)
local _qouD=(0x10a-0x109)
local IHSW=(0x2ef-0x2ee)
for KMS0B=(0x8d-0x8c),_sp7,(0x31c-0x31b)do
local YJP2U=_vgl1B[(0x22-0x21)]
if(((800*2610+6)%51)==0x19)then end
local h5Ky5=FXUWz.ComponantsInfo[YJP2U.ScanComponantIndex]
if(h5Ky5.HorizontalSamplingFactor>_qouD)then
_qouD=h5Ky5.HorizontalSamplingFactor
end
if(h5Ky5.VerticalSamplingFactor>IHSW)then
IHSW=h5Ky5.VerticalSamplingFactor
end
end
local _aTk1=math.ceil(FXUWz.X/(((8+0x2ac)-0x2ac)*_qouD))
local soUjI=math.ceil(FXUWz.Y/((0x2*0x4+0x0)*IHSW))
if(((2518*3042+5)%22)>=0x16)then end
local eVfoe
if _v2B[6](_v2B[10][4])~=883755759 then error(0x4ed3) end
if(_sp7>((1+0x1e5)-0x1e5))then
eVfoe=(_v2B[9])({3,1,3,2,16},{},_aTk1,soUjI)
else
local _EGR6W=FXUWz.ComponantsInfo[_vgl1B[(0x7-0x6)].ScanComponantIndex]
eVfoe=math.max(_EGR6W.HorizontalSamplingFactor,math.ceil(math.ceil(FXUWz.X*_EGR6W.HorizontalSamplingFactor/FXUWz.HMax)/((8+0x10e)-0x10e)))*
math.max(_EGR6W.VerticalSamplingFactor,math.ceil(math.ceil(FXUWz.Y*_EGR6W.VerticalSamplingFactor/FXUWz.VMax)/(0xe8-0xe0)))
end
if _v2B[6](_v2B[10][5])~=948858259 then error(0xa30a) end
return _aTk1,eVfoe
end
if(((2622*1941+3)%16)==0xc)then end
function ReadSpectralScan(Rd6,o0B2d,_ptgM,_Jmzb,IBtah,aVA,iNGmb,CwAdd)
if(((721*2167+2)%62)==0x20)then end
local oNe8,_H1S=ScanDimensions(aVA,iNGmb,CwAdd)
local _ZynTT=CwAdd.RestartInterval
if(((1410*1911+2)%86)==0x13)then end
local oPPGu={}
local xL3CK=(0x0-0x0)
for _glmg=((1+0x5f)-0x5f),aVA,(0x283-0x282)do
oPPGu[_glmg]=((0+0x2f)-0x2f)
end
for Xklm=(0x16-0x15),_H1S,(0xf2-0xf1)do
for Cu5pE=(0x172-0x171),aVA,(0x98-0x97)do
local ReJ2p=iNGmb[Cu5pE]
local _xWjEN=CwAdd.ComponantsInfo[ReJ2p.ScanComponantIndex]
local _QpL=CwAdd.ACHuffmanCodes[ReJ2p.ACTableIndex+(0x29a-0x299)]
local _H7m=CwAdd.DCHuffmanCodes[ReJ2p.DCTableIndex+(0x13-0x12)]
local _l05=(_v2B[9])({3,1,8,1,5},{(0x5f-0x5e)},aVA)and _xWjEN.HorizontalSamplingFactor*_xWjEN.VerticalSamplingFactor or(0x1f-0x1e)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x5b18) end
for q95=(0x18c-0x18b),_l05,(0x1e-0x1d)do
if(xL3CK>(0x16f-0x16f)and xL3CK-(_l05-q95+(0x31-0x30))>=(0x378-0x378))then
xL3CK=(_v2B[9])({3,1,3,2,3,3,6,8,1,7,6},{(0x184-0x183)},xL3CK,_l05,q95)
break
else
if(((1678*607+5)%95)==0x54)then end
q95=(_v2B[9])({3,1,3,2,7},{},q95,xL3CK)
xL3CK=((0+0x2cb)-0x2cb)
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x7af7) end
local u5Sw
if(((2810*2194+5)%74)==0x18)then end
local Ukpvh=(_v2B[9])({3,1,8,1,7},{(0x385-0x384)},o0B2d)
if(((2062*1660+5)%26)>=0x1a)then end
local _Woe=CwAdd.Blocks[ReJ2p.ScanComponantIndex].X
local hSxnN=CwAdd.Blocks[ReJ2p.ScanComponantIndex].Y
if(((2798*2891+6)%38)>=0x26)then end
if(aVA>((1+0x101)-0x101))then
local YhwZE=(_v2B[9])({3,1,8,1,6,3,2,1},{(0xd7-0xd6)},Xklm,oNe8)
local QZE=(_v2B[9])({3,1,8,1,6,3,2,3,3,16,6},{(0x314-0x313)},Xklm,YhwZE,oNe8)
local MTM=YhwZE*_xWjEN.VerticalSamplingFactor+(q95-(0x1b-0x1a))//_xWjEN.HorizontalSamplingFactor
local _C4bnw=QZE*_xWjEN.HorizontalSamplingFactor+((q95-(0x79-0x78))%_xWjEN.HorizontalSamplingFactor)+(0x33c-0x33b)
if(((1356*3397+3)%57)==0x1b)then end
if(_C4bnw<=_Woe and MTM<=hSxnN)then
u5Sw=CwAdd.Blocks[ReJ2p.ScanComponantIndex][MTM*_Woe+_C4bnw]
end
else
if(((4012*2978+4)%36)>=0x24)then end
local _MzZ6=(_v2B[9])({3,1,8,1,6,3,2,1},{(0x214-0x213)},Xklm,_Woe)
local adnGz=(_v2B[9])({3,1,8,1,6,3,2,3,3,16,6},{(0x7-0x6)},Xklm,_MzZ6,_Woe)
if(adnGz<=_Woe and _MzZ6<=hSxnN)then
u5Sw=CwAdd.Blocks[ReJ2p.ScanComponantIndex][Xklm]
end
end
if(((3008*2647+3)%43)==0xd)then end
if(u5Sw==nil)then
u5Sw={}
for _OlH=(0x3b-0x3a),(0xc*0x2+0x28),(0x181-0x180)do
u5Sw[_OlH]=((0+0x1a0)-0x1a0)
end
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xf16b) end
if(o0B2d==(0x36e-0x36e))then
local FcU9=IndexHuffmanTree(_H7m,Rd6)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x1f33) end
local _jIn=Extend(Rd6:ReadBits(FcU9),FcU9)+oPPGu[Cu5pE]
oPPGu[Cu5pE]=_jIn
if _v2B[6](_v2B[10][4])~=883755759 then error(0xd841) end
u5Sw[Ukpvh]=u5Sw[Ukpvh]+_jIn*bit32.lshift(((1+0x358)-0x358),_Jmzb)
Ukpvh=(_v2B[9])({3,1,8,1,7},{((1+0x2cc)-0x2cc)},Ukpvh)
end
if(((309*1920+1)%25)>=0x19)then end
while(Ukpvh<=_ptgM+(0xc0-0xbf))do
local qEsx=IndexHuffmanTree(_QpL,Rd6)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x697e) end
local q5P=bit32.band(qEsx,(0x22b-0x21c))
local _JkQy4=bit32.rshift(qEsx,((4+0x284)-0x284))
if(q5P==(0x143-0x143))then
if(_JkQy4==(0x2*0x7+0x1))then
Ukpvh=(_v2B[9])({3,1,8,1,7},{(0x1df-0x1cf)},Ukpvh)
else
xL3CK=bit32.lshift((0x3c-0x3b),_JkQy4)+Rd6:ReadBits(_JkQy4)-(0x316-0x315)
if(((2212*3263+1)%66)==0x5)then end
break
end
else
Ukpvh=(_v2B[9])({3,1,3,2,7},{},Ukpvh,_JkQy4)
if(((2624*3288+2)%66)==0x17)then end
u5Sw[Ukpvh]=u5Sw[Ukpvh]+Extend(Rd6:ReadBits(q5P),q5P)*bit32.lshift((0x218-0x217),_Jmzb)
Ukpvh=(_v2B[9])({3,1,8,1,7},{(0x14-0x13)},Ukpvh)
end
end
end
end
if(_ZynTT~=(0x0-0x0)and Xklm%_ZynTT==(0x105-0x105)and Xklm~=_H1S)then
Rd6:Align()
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x9a74) end
local ePkc=(_v2B[9])({8,1,3,1,7,3,2,3,3,6,3,3,1,8,2,9,7},{(0x54e5*0x2+0x5536),(0x20-0x18)},_bjQBk,Xklm,_ZynTT)
if(((1440*1243+5)%76)==0x25)then end
local _lVe=Rd6:ReadBytes((0x2*0x1+0x0))
if(_lVe~=ePkc)then
print(((_v2B[7]("RAYqeDRbRsbGcA",(0x37),1)) .. (_v2B[7]("AqRzYbRsRYcVcV",(0x37),1)) .. (_v2B[7]("AqYqezRsRGbGfc",(0x37),1)) .. (_v2B[7]("AqYAYRRbtXcXbY",(0x37),1)) .. (_v2B[7]("YAYWYfRs",(0x37),1))),_lVe,((_v2B[7]("GAAcAsGsGztAqVqz",(0x8),5))),ePkc)
return
end
if(((1795*855+4)%50)==0x24)then end
xL3CK=(0x331-0x331)
if(((109*80+4)%41)>=0x29)then end
for _NzGwm=(0x252-0x251),aVA,(0x100-0xff)do
oPPGu[_NzGwm]=((0+0x36d)-0x36d)
end
end
end
end
function ReadRefinementScan(_l2fzM,_YVd,_p6a,_MK0,_l1hOQ,ZuIRl,FVzhK,ecEz6)
if(((2114*3260+4)%54)>=0x36)then end
local _iMdjb=((0+0x226)-0x226)
local ikfF=ecEz6.RestartInterval
local Aey=bit32.lshift((0x8-0x7),_MK0)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x3fba) end
local tF5V=(_v2B[9])({8,1,14,3,1,16},{(0xe5-0xe4)},Aey)
local ZXZZo,_O1OCV=ScanDimensions(ZuIRl,FVzhK,ecEz6)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xf619) end
for NmNG=(0x108-0x107),_O1OCV,(0xc1-0xc0)do
for _maqMB=(0x152-0x151),ZuIRl,((1+0x1d2)-0x1d2)do
local G4y=FVzhK[_maqMB]
local vgtc=ecEz6.ComponantsInfo[G4y.ScanComponantIndex]
if(((2460*319+6)%36)==0x20)then end
local ksqJZ=ecEz6.ACHuffmanCodes[G4y.ACTableIndex+(0x1b9-0x1b8)]
local aRcQ=(_v2B[9])({3,1,8,1,5},{(0x1fc-0x1fb)},ZuIRl)and vgtc.HorizontalSamplingFactor*vgtc.VerticalSamplingFactor or(0x314-0x313)
for q0I=(0x1ef-0x1ee),aRcQ,(0x31a-0x319)do
local _pIk
if(((4082*814+1)%19)==0x6)then end
local NJsDa=(_v2B[9])({3,1,8,1,7},{(0x343-0x342)},_YVd)
if(((3290*2712+6)%53)==0x15)then end
local VVK=ecEz6.Blocks[G4y.ScanComponantIndex].X
local _dnhG=ecEz6.Blocks[G4y.ScanComponantIndex].Y
if(ZuIRl>((1+0xb7)-0xb7))then
local _UDG=(_v2B[9])({3,1,8,1,6,3,2,1},{(0x1d5-0x1d4)},NmNG,ZXZZo)
if(((3842*1521+2)%30)==0x15)then end
local f4Ol=(_v2B[9])({3,1,8,1,6,3,2,3,3,16,6},{(0x4d-0x4c)},NmNG,_UDG,ZXZZo)
local _x0Lku=_UDG*vgtc.VerticalSamplingFactor+(q0I-((1+0x311)-0x311))//vgtc.HorizontalSamplingFactor
if(((1321*2697+1)%21)>=0x15)then end
local rG8r0=f4Ol*vgtc.HorizontalSamplingFactor+((q0I-((1+0x69)-0x69))%vgtc.HorizontalSamplingFactor)+(0x27-0x26)
if(((52*2241+4)%70)>=0x46)then end
if(rG8r0<=VVK and _x0Lku<=_dnhG)then
_pIk=ecEz6.Blocks[G4y.ScanComponantIndex][_x0Lku*VVK+rG8r0]
end
else
local d8k=(_v2B[9])({3,1,8,1,6,3,2,1},{(0x14-0x13)},NmNG,VVK)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x7dfa) end
local aLB=(_v2B[9])({3,1,8,1,6,3,2,3,3,16,6},{((1+0x354)-0x354)},NmNG,d8k,VVK)
if(aLB<=VVK and d8k<=_dnhG)then
_pIk=ecEz6.Blocks[G4y.ScanComponantIndex][NmNG]
end
end
if(_pIk==nil)then
_pIk={}
if _v2B[6](_v2B[10][4])~=883755759 then error(0x2198) end
for q9K=(0x141-0x140),(0x20*0x2+0x0),(0x20c-0x20b)do
_pIk[q9K]=(0x383-0x383)
end
end
if(_YVd==(0x1b3-0x1b3)and _iMdjb==(0x0-0x0))then
local Bip=_l2fzM:ReadBit()
if(_pIk[NJsDa]==((0+0x114)-0x114))then
_pIk[NJsDa]=(Bip==(0x345-0x345)and tF5V or Aey)
else
if _v2B[6](_v2B[10][5])~=948858259 then error(0xc2ff) end
_pIk[NJsDa]=_pIk[NJsDa]+(_pIk[NJsDa]<(0xea-0xea)and tF5V or Aey)
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x9730) end
NJsDa=(_v2B[9])({3,1,8,1,7},{(0x22c-0x22b)},NJsDa)
if(_p6a~=((0+0x2ab)-0x2ab))then error(((_v2B[7]("WcWcfRsGsDstXfqeXbGDGsGGGGAsAztbAYAqVftsqqYDqtbccDVzVADcRW",(0xb6),4)) .. (_v2B[7]("fYWqtfGGGqqzXWsRXeGcGsGYAzADAqAXAsAYVfqGtYqRbGYbYAqVeXee",(0xb6),4))))end
end
while(NJsDa<=_p6a+(0x1d-0x1c)and _iMdjb==(0x95-0x95))do
local _yeuQZ=IndexHuffmanTree(ksqJZ,_l2fzM)
local _VKBG=bit32.band(_yeuQZ,(0x5*0x2+0x5))
if(((1161*1828+3)%36)>=0x24)then end
local IUZe=bit32.rshift(_yeuQZ,(0x14-0x10))
if(_VKBG==(0x0-0x0))then
if(IUZe==(0x258-0x249))then
local _Twm=(0x26d-0x25d)
while(_Twm>(0x1d9-0x1d9)and NJsDa<=_p6a+((1+0x12a)-0x12a))do
if(_pIk[NJsDa]~=((0+0x21)-0x21))then
_pIk[NJsDa]=_pIk[NJsDa]+_l2fzM:ReadBit()*(_pIk[NJsDa]<(0x0-0x0)and tF5V or Aey)
else
_Twm=(_v2B[9])({3,1,8,1,6},{(0x2b8-0x2b7)},_Twm)
end
NJsDa=(_v2B[9])({3,1,8,1,7},{(0x12a-0x129)},NJsDa)
end
else
if _v2B[6](_v2B[10][1])~=910719006 then error(0xcbab) end
_iMdjb=bit32.lshift(((1+0xd8)-0xd8),IUZe)+_l2fzM:ReadBits(IUZe)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x694a) end
break
end
else
if _v2B[6](_v2B[10][3])~=316701778 then error(0xe267) end
local _Z4lD=IUZe
local _PXe6=_l2fzM:ReadBits(_VKBG)==(0x351-0x350)and((1+0x1a8)-0x1a8)or-((1+0x11e)-0x11e)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xac24) end
while((_Z4lD>(0x17c-0x17c)or _pIk[NJsDa]~=(0x210-0x210))and NJsDa<=_p6a+(0x36c-0x36b))do
if(_pIk[NJsDa]~=(0x120-0x120))then
_pIk[NJsDa]=_pIk[NJsDa]+_l2fzM:ReadBit()*(_pIk[NJsDa]<(0x30d-0x30d)and tF5V or Aey)
else
_Z4lD=(_v2B[9])({3,1,8,1,6},{((1+0x312)-0x312)},_Z4lD)
end
if(((3773*417+1)%15)==0xc)then end
NJsDa=(_v2B[9])({3,1,8,1,7},{(0x31b-0x31a)},NJsDa)
end
if(NJsDa>_p6a+(0x3d-0x3c))then break end
_pIk[NJsDa]=_pIk[NJsDa]+_PXe6*bit32.lshift((0x104-0x103),_MK0)
if _v2B[6](_v2B[10][5])~=948858259 then error(0xee7e) end
NJsDa=(_v2B[9])({3,1,8,1,7},{((1+0x170)-0x170)},NJsDa)
end
end
if(((2467*3748+3)%76)>=0x4c)then end
if(_iMdjb>((0+0x200)-0x200))then
while(NJsDa<=_p6a+(0x237-0x236))do
if(_pIk[NJsDa]~=((0+0x329)-0x329))then
_pIk[NJsDa]=_pIk[NJsDa]+bit32.lshift(_l2fzM:ReadBit(),_MK0)*(_pIk[NJsDa]<(0x22d-0x22d)and-((1+0x241)-0x241)or(0x17-0x16))
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xd27b) end
NJsDa=(_v2B[9])({3,1,8,1,7},{((1+0x266)-0x266)},NJsDa)
end
if _v2B[6](_v2B[10][1])~=910719006 then error(0x21a6) end
_iMdjb=(_v2B[9])({3,1,8,1,6},{(0x1c-0x1b)},_iMdjb)
end
end
end
if(ecEz6.RestartInterval~=(0x0-0x0)and NmNG%ecEz6.RestartInterval==(0xb0-0xb0)and NmNG~=_O1OCV)then
_l2fzM:Align()
local _zlDQ=(_v2B[9])({8,1,3,1,7,3,2,3,3,6,3,3,1,8,2,9,7},{((65280+0x148)-0x148),(0x264-0x25c)},_bjQBk,NmNG,ikfF)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1341) end
local AM1E=_l2fzM:ReadBytes(((2+0x35)-0x35))
if(AM1E~=_zlDQ)then
print(((_v2B[7]("fRfbzXzqWzfXfttzXqsYsbsYXXsVYsGs",(0x9c),4)) .. (_v2B[7]("DRzzzqzeGGAAWXWfWftesWXsstXsGcXA",(0x9c),4))),AM1E,((_v2B[7]("RARVGfVqGcRssYtz",(0xa),3))),_zlDQ)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xb344) end
return
end
_iMdjb=((0+0x182)-0x182)
end
end
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x11b0) end
function ReadScan(hcjRE,_b9hz)
local QeKmz=hcjRE:ReadBytes((0x111-0x10f))
if(((1950*597+2)%24)==0x12)then end
local OEHyu=hcjRE:ReadBytes(((1+0x1e1)-0x1e1))
local ggQ={}
for _a0UiI=(0x1c5-0x1c4),OEHyu,((1+0x106)-0x106)do
local gaOIe={
ScanComponantIndex=hcjRE:ReadBytes(((1+0x139)-0x139)),
DCTableIndex=hcjRE:ReadBits((0x2*0x2+0x0)),
ACTableIndex=hcjRE:ReadBits((0x3*0x1+0x1))
}
if _v2B[6](_v2B[10][5])~=948858259 then error(0xa906) end
ggQ[_a0UiI]=gaOIe
end
local Uiar=hcjRE:ReadBytes((0x2-0x1))
local Fs7U=hcjRE:ReadBytes((0x348-0x347))
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x81c3) end
local _Oi6=hcjRE:ReadBits(((4+0x2ba)-0x2ba))
if _v2B[6](_v2B[10][1])~=910719006 then error(0x1136) end
local VjXA=hcjRE:ReadBits((0x34-0x30))
if(_Oi6==(0x10e-0x10e))then
ReadSpectralScan(hcjRE,Uiar,Fs7U,VjXA,_Oi6,OEHyu,ggQ,_b9hz)
else
if(((546*2024+6)%12)==0x1)then end
ReadRefinementScan(hcjRE,Uiar,Fs7U,VjXA,_Oi6,OEHyu,ggQ,_b9hz)
end
task.wait()
end
function ReadRestartInterval(_fHnR,FOR14)
if(((3116*1663+2)%46)>=0x2e)then end
local ogEQ0=_fHnR:ReadBytes(((2+0x2f9)-0x2f9))
FOR14.RestartInterval=_fHnR:ReadBytes((0x257-0x255))
end
function ReadDNL(_d4L2C)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x7690) end
local FUwX4=_d4L2C:ReadBytes((0xa1-0x9f))
if _v2B[6](_v2B[10][3])~=316701778 then error(0x138e) end
local dGZ=_d4L2C:ReadBytes((0x22-0x20))
end
if(((791*2814+4)%37)==0xe)then end
function InterpretMarker(i60,_rwLz)
if(((3098*3437+2)%50)==0x21)then end
local _hbU51=i60:ReadBytes((0x132-0x131))
if(_hbU51==FfDiP)then
ReadQuantizationTables(i60,_rwLz)
elseif(_hbU51==_oif)then
ReadHuffmanTable(i60,_rwLz)
elseif(_hbU51==nxw)then
ReadJFIFHeader(i60)
elseif(_hbU51==Xzul or _hbU51==_IDDli or _hbU51==_Dk2a)then
ReadFrame(i60,_rwLz)
elseif(_hbU51==QZH)then
ReadScan(i60,_rwLz)
if(((2516*2572+5)%23)==0x12)then end
i60:Align()
elseif(_hbU51==_JZN)then
ReadRestartInterval(i60,_rwLz)
elseif(_hbU51==hBg)then
return(_v2B[9])({8,1,14},{(0x182-0x181)})
elseif(_hbU51==IiIom)then
error(((_v2B[7]("RczVVWeVGGbzbeRXtbVqefse",(0x86),3)) .. (_v2B[7]("WczVVfeVYeDzzeVXtcAqYWAV",(0x86),3)) .. (_v2B[7]("VcsqGfsRzAWDeYzsebsVqfGV",(0x86),3))))
elseif(_hbU51==_M5s2a)then
ReadDNL(i60)
error(((_v2B[7]("GVGRzYzAtGXAGt",(0x31),3)) .. (_v2B[7]("ttfRYYXYGtYqRA",(0x31),3)) .. (_v2B[7]("WReRbesYWqXqAA",(0x31),3)) .. (_v2B[7]("XeztetRA",(0x31),3))))
elseif(_hbU51~=(0x0-0x0))then
local OB6=i60:ReadBytes((0x21c-0x21a))-(0x4-0x2)
if(_Dk2a<_hbU51 and _hbU51<=((207+0x348)-0x348))then
error(((_v2B[7]("XXXAGDGRtR",(0xf5),2)) .. (_v2B[7]("GDXtGzGeAz",(0xf5),2)) .. (_v2B[7]("GsXYGVeYAV",(0xf5),2)) .. (_v2B[7]("qqAXAs",(0xf5),2))),_hbU51)
end
if(((2132*3923+3)%46)>=0x2e)then end
i60:ReadBytes(OB6)
end
end
if(((324*2860+2)%32)>=0x20)then end
function TransformBlocks(MY02)
if(((2295*2896+4)%30)==0x15)then end
local OKvBc=MY02.Blocks
local _ovgL=MY02.Pixels
local _Uh2i=MY02.X
if(((1560*3342+4)%27)==0x15)then end
local X54Y4=MY02.Y
for _zrA,Yd5u in pairs(MY02.ComponantsInfo)do
local _gef=MY02.QuantizationTables[Yd5u.QuantizationTableDestination+(0x2e-0x2d)]
local _zngO4=MY02.HMax//Yd5u.HorizontalSamplingFactor
local _lNa=MY02.VMax//Yd5u.VerticalSamplingFactor
if(((855*4092+2)%13)>=0xd)then end
local kkJKF=(_v2B[9])({3,1,8,1,16},{(0x2ff-0x2f7)},_zngO4)
if(((534*2357+2)%57)>=0x39)then end
local xv9=(_v2B[9])({3,1,8,1,16},{((8+0x33c)-0x33c)},_lNa)
for L1v=((1+0x23a)-0x23a),OKvBc[_zrA].Y,(0x3-0x2)do
for OhR=(0xf-0xe),OKvBc[_zrA].X,((1+0x217)-0x217)do
local _HEl4I=(L1v-(0xfd-0xfc))*OKvBc[_zrA].X+OhR
local _nQe=OKvBc[_zrA][_HEl4I]
local _EGBw={}
for BLBM=((1+0x186)-0x186),(0x17*0x2+0x12),(0x24d-0x24c)do
_EGBw[BLBM]=_nQe[aST[BLBM]]*_gef[aST[BLBM]]
end
f7AI2(_EGBw)
local PcDB=MY02.SamplePrecision>(0x0-0x0)and bit32.lshift((0xe-0xd),(MY02.SamplePrecision-(0x1e-0x1d)))or(0x191-0x191)
for PPTH=(0x94-0x93),(0x700-0x6c0),(0x14c-0x14b)do
_EGBw[PPTH]=_EGBw[PPTH]+PcDB
end
if(((495*3733+6)%91)>=0x5b)then end
local SjpWP=math.min(xv9,(X54Y4-((L1v-(0x1d-0x1c))*xv9)))
local rXy1o=math.min(kkJKF,(_Uh2i-((OhR-(0x2b9-0x2b8))*kkJKF)))
if(((1526*3313+1)%85)==0x40)then end
local _nTJib=(_v2B[9])({3,1,8,1,6,3,2,16,3,3,16},{((1+0x13)-0x13)},L1v,xv9,_Uh2i)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x3270) end
local zYh=(_v2B[9])({3,1,8,1,6,3,2,16},{(0x383-0x382)},OhR,kkJKF)
if(((1642*3296+4)%39)>=0x27)then end
for Uhrg=(0x23-0x22),SjpWP,(0x29e-0x29d)do
local gVJgI=(_v2B[9])({3,1,8,1,6,3,2,1},{(0x1ec-0x1eb)},Uhrg,_lNa)
for _k6jl=(0x135-0x134),rXy1o,(0x19-0x18)do
local VtV9=(_v2B[9])({3,1,8,1,6,3,2,1},{(0x37b-0x37a)},_k6jl,_zngO4)
if(((3976*699+5)%54)==0x1c)then end
_ovgL[_zrA][_nTJib+zYh+(0x110-0x10f)]=_EGBw[gVJgI*(0x3*0x2+0x2)+VtV9+(0x93-0x92)]
zYh=(_v2B[9])({3,1,8,1,7},{(0x47-0x46)},zYh)
end
zYh=(_v2B[9])({3,1,3,2,6},{},zYh,rXy1o)
_nTJib=(_v2B[9])({3,1,3,2,7},{},_nTJib,_Uh2i)
end
end
end
end
end
function DecodeJpeg(_K8w)
local _COGP=_bxa.New(_K8w)
if(_COGP:ReadBytes((0xc-0xa))~=(0x7*0x246d+0x5)+IuZr)then print(((_v2B[7]("cYbsztzGDeWe",(0x7d),1)) .. (_v2B[7]("ccfGzczRDscf",(0x7d),1)) .. (_v2B[7]("czbczXDq",(0x7d),1))))return end
if _v2B[6](_v2B[10][5])~=948858259 then error(0x8265) end
local i2D={
X=(0x195-0x195),
Y=(0x29e-0x29e),
Pixels={},
QuantizationTables={{},{},{},{}},
DCHuffmanCodes={{},{},{},{}},
ACHuffmanCodes={{},{},{},{}},
ComponantsInfo={},
HMax=(0x351-0x351),
VMax=((0+0x25c)-0x25c),
SamplePrecision=(0x0-0x0),
RestartInterval=((0+0x193)-0x193),
Blocks={}
}
while(not _COGP:IsEmpty())do
local _iVB19=_COGP:ReadBytes((0xa9-0xa8))
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xc9c5) end
if(_iVB19==((255+0x89)-0x89))then
local HOy=InterpretMarker(_COGP,i2D)
if(HOy==-((1+0xaf)-0xaf))then
break
end
end
end
TransformBlocks(i2D)
YCbCrToRGB(i2D)
if(((3568*2572+6)%64)>=0x40)then end
i2D.Blocks=nil
if(((2149*3682+5)%49)>=0x31)then end
return i2D
end
return{decode=DecodeJpeg}
end
Kx9[((_v2B[7]("qzYcecAzeDRARcRebbVYcGDbRfzDDezefVfXWqsD",(0x2),6)) .. (_v2B[7]("YWYcYAYVRsRYRGVXbDbWctcVcRzfzDfeWWWcsq",(0x2),6)))]=function()
if _v2B[6](_v2B[10][1])~=910719006 then error(0x8a4a) end
local zRZ=_idw(((_v2B[7]("ecRzeqRVVs",(0x6e),6)) .. (_v2B[7]("eARctWVzRR",(0x6e),6)) .. (_v2B[7]("eXYVeqRRRt",(0x6e),6)) .. (_v2B[7]("YYeYRXtRRe",(0x6e),6))))
local F8jXO=_idw(((_v2B[7]("qetDtRqDtGtfYeAWYqYcez",(0x96),5)) .. (_v2B[7]("qRtAtqqWtbRVefYqeeeD",(0x96),5))))
local ZrDh={}
if(((1094*2848+5)%20)>=0x14)then end
ZrDh.__index=ZrDh
local function _SjFNh(_cA6)
if(((2423*3530+6)%32)==0x19)then end
local TJeeT={
Width=_cA6.Width,
Height=_cA6.Height,
_type=((_v2B[7]("YGYWzA",(0x5a),1))),
_pngImage=_cA6
}
function TJeeT:GetPixel(Hgopo,MdutZ)
local x1gC,CZbZW=self._pngImage:GetPixel(Hgopo,MdutZ)
return x1gC,(CZbZW or((255+0x381)-0x381))/(0x21*0x7+0x18)
end
return setmetatable(TJeeT,ZrDh)
end
if(((1039*3290+3)%80)>=0x50)then end
local function A9B(_mdM)
local Qux={
Width=_mdM.X,
Height=_mdM.Y,
_type=((_v2B[7]("czctDRzc",(0x10),6))),
_jpegImage=_mdM
}
function Qux:GetPixel(HqkKB,s2P)
local PPQei=(s2P-((1+0x240)-0x240))*self.Width+HqkKB
if(((2388*2481+1)%58)==0x35)then end
local g6p=self._jpegImage.Pixels[(0x1a9-0x1a8)][PPQei]or(0x0-0x0)
if(((264*3621+5)%16)>=0x10)then end
local _CLg=self._jpegImage.Pixels[(0x2a4-0x2a2)][PPQei]or(0x2e1-0x2e1)
if(((1945*3829+5)%48)>=0x30)then end
local _iJMQ=self._jpegImage.Pixels[(0x37f-0x37c)][PPQei]or(0x1b2-0x1b2)
if(((422*2211+2)%35)>=0x23)then end
local _lGS=Color3.fromRGB(g6p,_CLg,_iJMQ)
local _McIe=(0x8-0x7)
return _lGS,_McIe
end
return setmetatable(Qux,ZrDh)
end
if(((1868*3882+1)%94)==0x4)then end
function ZrDh.load(YOrBf,_rOY)
if(((2169*2281+6)%61)==0x1)then end
local OZ0v=string.sub(YOrBf,((1+0x30f)-0x30f),((8+0x29e)-0x29e))==((_v2B[7]("csWfWqsXtstRtzqG",(0x9b),4)))
local qUqh=string.sub(YOrBf,(0x186-0x185),((2+0x230)-0x230))==((_v2B[7]("VWeW",(0x24),2)))
if not OZ0v and not qUqh then
if _rOY==((_v2B[7]("qYtXtc",(0x8),5)))then
OZ0v=((1<2))
elseif _rOY==((_v2B[7]("bXfDqYVG",(0xa3),3)))or _rOY==((_v2B[7]("WDWqqA",(0xda),1)))then
qUqh=(((0x1+0x0)==0x1))
else
if(((3886*852+6)%76)>=0x4c)then end
error(((_v2B[7]("fzWGzesAsXGDGtGstbAYttAt",(0xb2),6)) .. (_v2B[7]("fzDRcfzXXGXfXYGDAAXVtctY",(0xb2),6)) .. (_v2B[7]("bDWVWXsDXtXfXYfcARtDttqz",(0xb2),6)) .. (_v2B[7]("WsfYscsVXWXWzGGsAcAftAtR",(0xb2),6))),(0x21c-0x21a))
end
end
if OZ0v then
local ZFi=zRZ.new(YOrBf)
return _SjFNh(ZFi)
elseif qUqh then
local vMMfH=F8jXO.decode(YOrBf)
return A9B(vMMfH)
else
if(((2492*2092+3)%89)==0x30)then end
error(((_v2B[7]("XGWYsRszsqXVXWGAGqtq",(0xf8),2)) .. (_v2B[7]("fVszsqXWsRAGGsGqAGAz",(0xf8),2)) .. (_v2B[7]("fVWAWVsssGXcXeAeeAYs",(0xf8),2)) .. (_v2B[7]("tcszsGXWXbXqYqGRAfGY",(0xf8),2)) .. (_v2B[7]("sAGzXRGbGtAt",(0xf8),2))),(0x2*0x1+0x0))
end
end
return ZrDh
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xc128) end
Kx9[((_v2B[7]("qetfAczeXGDWscce",(0x34),3)) .. (_v2B[7]("YAXcVbeeqAtWbcAY",(0x34),3)) .. (_v2B[7]("bGsWVbbRXAcWGcce",(0x34),3)) .. (_v2B[7]("bAWWAcYYetzWtcRY",(0x34),3)) .. (_v2B[7]("bGAWebVe",(0x34),3)))]=function()
local y7fJI={}
y7fJI.__index=y7fJI
if _v2B[6](_v2B[10][3])~=316701778 then error(0xd882) end
local lgd0U=game:GetService(((_v2B[7]("tqADtWAe",(0xfc),4)) .. (_v2B[7]("qXAXAtAt",(0xfc),4)) .. (_v2B[7]("GYqDtWAe",(0xfc),4)) .. (_v2B[7]("GtAYtXtt",(0xfc),4))))
if(((2319*1721+3)%13)>=0xd)then end
local o7wU=game:GetService(((_v2B[7]("DtbYcecbcYzYbAcqcbbtbzzG",(0x3f),5))))
if _v2B[6](_v2B[10][4])~=883755759 then error(0xefc6) end
local _XEEN=game:GetService(((_v2B[7]("zYczDRzeczWsWfsVsWAYAX",(0x7e),1))))
local RVUt=game:GetService(((_v2B[7]("zRfsfDWVWbsfWc",(0xf6),6))))
if _v2B[6](_v2B[10][5])~=948858259 then error(0xf348) end
local W4wMK={
Background=Color3.fromRGB((0x101-0xe3),(0x41a-0x3fc),(0x14*0x2+0x6)),
Sidebar=Color3.fromRGB(((24+0x105)-0x105),((24+0x214)-0x214),(0x1c*0x1+0x9)),
ItemHover=Color3.fromRGB((0x384-0x357),(0x2a3-0x276),(0x1e*0x2+0x5)),
ItemOdd=Color3.fromRGB((0x293-0x275),(0x5a-0x3c),(0xd*0x2+0x14)),
ItemEven=Color3.fromRGB(((34+0x2cf)-0x2cf),(0x3e-0x1c),(0x26*0x1+0xe)),
TextPrimary=Color3.fromRGB((0x39*0x2+0x5b),((214+0x34c)-0x34c),(0x3f*0x2+0x76)),
TextSecondary=Color3.fromRGB((0x3*0x37+0x1),(0x11*0xa+0x3),((200+0x208)-0x208)),
Accent=Color3.fromRGB((0x10d-0x84),(0xa*0x12+0x0),(0x1a*0x2+0xc6)),
Red=Color3.fromRGB((0x446-0x353),(0xca-0x3f),(0x221-0x179)),
Green=Color3.fromRGB((0x1036-0xf90),((227+0x16f)-0x16f),(0x3e*0x2+0x25)),
Yellow=Color3.fromRGB(((249+0x225)-0x225),(0xc*0x12+0xa),(0x39*0x2+0x3d)),
Border=Color3.fromRGB((0x228-0x1e3),(0x1bd-0x176),(0x2af-0x255))
}
local function blieH()
if(((2036*819+5)%96)>=0x60)then end
return RVUt.LocalPlayer:WaitForChild(((_v2B[7]("fXWYzXsqsXGfXWGAXs",(0xd1),6))))
end
if(((2398*3536+4)%62)==0xf)then end
local function w9s(at6i)
if not at6i then return((_v2B[7]("DW",(0x7a),5)))end
local S0WLp={((_v2B[7]("Yz",(0x71),1))),((_v2B[7]("Dzzc",(0x6a),4))),((_v2B[7]("scWe",(0x4e),2))),((_v2B[7]("fGft",(0x67),2)))}
local bVwH=(0x36e-0x36d)
while at6i>((1024+0x2bb)-0x2bb)and bVwH<#S0WLp do at6i=(_v2B[9])({3,1,8,1,13},{(0x5800-0x5400)},at6i);bVwH=(_v2B[9])({3,1,8,1,7},{(0xe-0xd)},bVwH)end
return string.format(((_v2B[7]("DqDWztszDDetGV",(0xf7),5))),at6i,S0WLp[bVwH])
end
local function OtF(BF7)
local _Vjig=(syn and syn.request)or(http and http.request)or http_request or(fluxus and fluxus.request)or request
if _Vjig then
local _VL0=_Vjig({Url=BF7,Method=((_v2B[7]("YAYfDb",(0x64),1)))})
if _VL0.StatusCode==(0xa28-0x960)then return _VL0.Body end
else
return game:HttpGet(BF7)
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x3df9) end
return nil
end
if(((3375*2944+3)%15)==0x8)then end
local function Y0ks(_v4EJ)
if not _v4EJ or#_v4EJ<(0x2*0x2+0x0)then return((2<1)),((_v2B[7]("DGqbVDXzfAbYqVVzYs",(0x6d),3)) .. (_v2B[7]("RYWccDtXRAfAfRezeW",(0x6d),3)))end
if _v2B[6](_v2B[10][1])~=910719006 then error(0xe61c) end
if _v4EJ:sub((0x29f-0x29e),(0x117-0x10f))==((_v2B[7]("YVYseeRctRtRqzGc",(0xee),2)))then return(((2-1)==0x1)),((_v2B[7]("sDsqWV",(0xc0),1)))end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x755a) end
if _v4EJ:sub((0x4c-0x4b),(0x2*0x1+0x1))==((_v2B[7]("qWRWYV",(0xa8),1)))then return((0x0==0x0)),((_v2B[7]("cAcGDs",(0x5f),4)))end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x8f76) end
return(((1+1)==0x1)),((_v2B[7]("ceDqDAWcWzfRWGczXGfGfqfzfcWz",(0xda),5)))
end
if(((3264*2861+4)%79)>=0x4f)then end
local function I3cW0(T7cuA,_NWRp)
if(((2734*1332+6)%61)==0x0)then end
local _V673,_hEe,Qxt,mXdRX
_NWRp.InputBegan:Connect(function(RVHvW)
if RVHvW.UserInputType==Enum.UserInputType.MouseButton1 or RVHvW.UserInputType==Enum.UserInputType.Touch then
_V673=(((2-1)==0x1));Qxt=RVHvW.Position;mXdRX=T7cuA.Position
RVHvW.Changed:Connect(function()if RVHvW.UserInputState==Enum.UserInputState.End then _V673=(((0x1-0x1)==0x2))end end)
end
end)
_NWRp.InputChanged:Connect(function(Dbzo)
if Dbzo.UserInputType==Enum.UserInputType.MouseMovement or Dbzo.UserInputType==Enum.UserInputType.Touch then _hEe=Dbzo end
end)
lgd0U.InputChanged:Connect(function(gK3BJ)
if gK3BJ==_hEe and _V673 then
local r5oXx=gK3BJ.Position-Qxt
o7wU:Create(T7cuA,TweenInfo.new((0.15+0x0),Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Position=UDim2.new(mXdRX.X.Scale,mXdRX.X.Offset+r5oXx.X,mXdRX.Y.Scale,mXdRX.Y.Offset+r5oXx.Y)
}):Play()
end
end)
end
if(((790*3147+1)%14)==0x0)then end
local function uarbF(rUiKO)
if not listfiles then return{}end
local _G7cII,_LMft=pcall(function()return listfiles(rUiKO)end)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xb4ac) end
return _G7cII and _LMft or{}
end
local function mgbd(_G9Pg6)
if(((1020*585+2)%30)==0x1c)then end
if isfolder(_G9Pg6)then return(0x0-0x0)end
if(((3072*2736+6)%87)==0x54)then end
if readfile then
local fKJRp,xRi=pcall(readfile,_G9Pg6)
return(fKJRp and xRi)and#xRi or((0+0x236)-0x236)
end
if(((1452*3264+3)%62)==0xf)then end
return(0x2d4-0x2d4)
end
local function _dNI(_jkn)return _jkn:match(((_v2B[7]("czcWctRVVXDqbzbefX",(0x89),2))))or _jkn end
local function FpvmP(_IJsT)return _IJsT:match(((_v2B[7]("RtqDWeWDGeVWsefW",(0x38),3))))or""end
if(((3585*314+5)%54)==0x25)then end
function y7fJI.Select(xVtj)
xVtj=xVtj or{}
local _jizY=xVtj.extensions or{((_v2B[7]("szDsDezA",(0x8d),4))),((_v2B[7]("bqbAcsWA",(0x71),2))),((_v2B[7]("RRVXVzbbfz",(0x87),2))),((_v2B[7]("qfqtqGGe",(0x98),6)))}
local hmq=nil
local aje92=((not(0x0==0x0)))
local _OtHo=Instance.new(((_v2B[7]("scWYAcXcGcGGGDAGtV",(0xf6),2))))
_OtHo.Name=((_v2B[7]("YscYXfsebDeqAD",(0xf9),3)) .. (_v2B[7]("VsXVcXfeDDDtWc",(0xf9),3)) .. (_v2B[7]("bWReWzzqWb",(0xf9),3)))
_OtHo.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_OtHo.Parent=blieH()
if(((1539*424+3)%32)==0xc)then end
local _sDfKA=Instance.new(((_v2B[7]("qRGXAzGDGA",(0x82),5))))
if _v2B[6](_v2B[10][5])~=948858259 then error(0x97d0) end
_sDfKA.Name=((_v2B[7]("efGcztDsqDfecsfzVR",(0xd5),3)))
if(((2336*1780+4)%97)==0x2f)then end
_sDfKA.Parent=_OtHo
_sDfKA.BackgroundColor3=W4wMK.Background
_sDfKA.BorderSizePixel=((0+0x2f2)-0x2f2)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xd16a) end
_sDfKA.Position=UDim2.new((0.5*1.0),-((350+0xe)-0xe),(0.5+0x1-0x1),-(0x2*0x64+0x0))
if _v2B[6](_v2B[10][1])~=910719006 then error(0x251a) end
_sDfKA.Size=UDim2.new((0x0-0x0),(0x27*0x11+0x25),(0x2b5-0x2b5),(0x7d0-0x640))
_sDfKA.ClipsDescendants=((1<2))
local KcK1r=Instance.new(((_v2B[7]("WRsVXtWzWWWRsYsf",(0xaf),4))));KcK1r.CornerRadius=UDim.new(((0+0x13f)-0x13f),(0x3*0x2+0x2));KcK1r.Parent=_sDfKA
local _n5KkY=Instance.new(((_v2B[7]("ffWzsbsYXXWVWRXz",(0xd9),6))));_n5KkY.Color=W4wMK.Border;_n5KkY.Thickness=(0x116-0x115);_n5KkY.Parent=_sDfKA
if(((1972*3691+1)%21)==0x12)then end
local pIOdO=Instance.new(((_v2B[7]("XAXGGqGcqf",(0xfe),2))));pIOdO.Name=((_v2B[7]("XqXDstsfAsGstG",(0xca),1)));pIOdO.Parent=_sDfKA
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xb79e) end
pIOdO.BackgroundColor3=W4wMK.Sidebar;pIOdO.Size=UDim2.new((0x295-0x295),(0x17c0-0x1720),(0xb-0xa),(0x1fb-0x1fb));pIOdO.BorderSizePixel=(0x1ec-0x1ec)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x53bb) end
local M8d=Instance.new(((_v2B[7]("ctcsDGzWzqcGDXzY",(0x10),6))));M8d.CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0x2));M8d.Parent=pIOdO
local _CowIl=Instance.new(((_v2B[7]("WYsestGfsc",(0xdc),6))));_CowIl.BackgroundColor3=W4wMK.Sidebar;_CowIl.BorderSizePixel=((0+0x211)-0x211)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x9cde) end
_CowIl.Size=UDim2.new((0x3b-0x3b),(0xb4-0xaa),(0x2df-0x2de),(0x0-0x0));_CowIl.Position=UDim2.new((0x18-0x17),-(0x5*0x2+0x0),(0x19-0x19),(0x64-0x64));_CowIl.Parent=pIOdO
if _v2B[6](_v2B[10][5])~=948858259 then error(0x5b5f) end
local PObP=Instance.new(((_v2B[7]("zzXAfVqWcAWbeseeGb",(0x3a),3))));PObP.Parent=pIOdO;PObP.BackgroundTransparency=(0x118-0x117)
PObP.Position=UDim2.new((0xe3-0xe3),(0x7*0x2+0x1),(0x0-0x0),(0x7*0x2+0x1));PObP.Size=UDim2.new(((1+0x336)-0x336),-(0x16*0x1+0x8),(0x307-0x307),(0xf*0x2+0x0));PObP.Font=Enum.Font.GothamBold
if(((1875*2612+1)%95)==0x55)then end
PObP.Text=((_v2B[7]("ezRsGqqARztbRXbRqWRWVAYt",(0x49),2)));PObP.TextColor3=W4wMK.TextPrimary;PObP.TextSize=(0x29a-0x288);PObP.TextXAlignment=Enum.TextXAlignment.Left
if(((4058*3099+3)%44)==0x1b)then end
local _AZ7a3=Instance.new(((_v2B[7]("sGWAfAfGfX",(0xe7),5))));_AZ7a3.Parent=pIOdO;_AZ7a3.BackgroundTransparency=((1+0x137)-0x137)
_AZ7a3.Position=UDim2.new((0x44-0x44),((0+0x158)-0x158),(0x1e4-0x1e4),(0x30c-0x2d0));_AZ7a3.Size=UDim2.new((0xcd-0xcc),(0x22b-0x22b),(0x220-0x21f),-(0x24*0x1+0x18))
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xc6db) end
local Ouu3J=Instance.new(((_v2B[7]("XVWcVzsfYW",(0x5e),3))));Ouu3J.Name=((_v2B[7]("fcAtGstVtqtVYbRsRGRGRc",(0xf0),1)));Ouu3J.Parent=_sDfKA
if _v2B[6](_v2B[10][1])~=910719006 then error(0xc443) end
Ouu3J.BackgroundTransparency=((1+0x208)-0x208);Ouu3J.Position=UDim2.new((0xce-0xce),((160+0x12d)-0x12d),(0x0-0x0),((0+0x317)-0x317));Ouu3J.Size=UDim2.new(((1+0x11b)-0x11b),-(0x2c*0x2+0x48),(0x193-0x192),(0xde-0xde))
if(((301*3288+1)%70)==0x1)then end
local _AjMyJ=Instance.new(((_v2B[7]("tAqtqXectR",(0x8f),6))));_AjMyJ.Parent=_sDfKA;_AjMyJ.BackgroundTransparency=(0x142-0x141)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xcd97) end
_AjMyJ.Size=UDim2.new((0x7-0x6),(0x245-0x245),(0x227-0x227),(0x5a0-0x578))
local _zxp=Instance.new(((_v2B[7]("eqAYebGztsztbYVVVzAX",(0x2d),3))));_zxp.Parent=_AjMyJ;_zxp.BackgroundTransparency=(0x13-0x12)
if(((3855*2532+2)%13)==0x6)then end
_zxp.Position=UDim2.new((0x319-0x318),-(0x10*0x2+0x8),(0x0-0x0),(0x67-0x67));_zxp.Size=UDim2.new(((0+0x31e)-0x31e),(0xe*0x2+0xc),(0x175-0x175),(0x7*0x2+0x1a));_zxp.Font=Enum.Font.GothamBold
if _v2B[6](_v2B[10][3])~=316701778 then error(0xfc73) end
_zxp.Text=((_v2B[7]("zs",(0xc7),5)));_zxp.TextColor3=W4wMK.Red;_zxp.TextSize=(0x18e-0x17c);_zxp.ZIndex=((5+0x234)-0x234)
if _v2B[6](_v2B[10][4])~=883755759 then error(0x7ab0) end
_zxp.MouseButton1Click:Connect(function()aje92=(((0x1+0x0)==0x1))end)
I3cW0(_sDfKA,_AjMyJ)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x18c3) end
local _VFg=nil;local _X21={}
if(((712*1077+5)%57)==0x3)then end
local function wjpr(M0S,sa0so,_lBYS)
local _WZVud=Instance.new(((_v2B[7]("zezAzXzsXXWesVXtsRAt",(0x89),1))));_WZVud.Parent=_AZ7a3;_WZVud.BackgroundTransparency=((1+0x16f)-0x16f)
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x89c7) end
_WZVud.Size=UDim2.new(((1+0x11f)-0x11f),(0x0-0x0),(0x35-0x35),(0xc*0x3+0x4));_WZVud.Position=UDim2.new((0x0-0x0),(0x1ec-0x1ec),(0x0-0x0),(_lBYS-(0x1f-0x1e))*(0x372-0x34a));_WZVud.Text=""
local KgBom=Instance.new(((_v2B[7]("tbXAGVGGAW",(0xe2),4))));KgBom.Parent=_WZVud;KgBom.BackgroundColor3=W4wMK.Accent
if(((2109*2905+4)%25)==0x16)then end
KgBom.Size=UDim2.new(((0+0x22b)-0x22b),(0x2*0x1+0x1),((1+0xea)-0xea),(0x0-0x0));KgBom.Position=UDim2.new((0xd2-0xd2),(0x20c-0x20c),((0+0x241)-0x241),(0xfe-0xfe));KgBom.BackgroundTransparency=(0x2ce-0x2cd)
if _v2B[6](_v2B[10][1])~=910719006 then error(0x42d5) end
local mUJB=Instance.new(((_v2B[7]("tWAAGqAfYcqcqWqXqW",(0xf5),4))));mUJB.Parent=_WZVud;mUJB.BackgroundTransparency=((1+0xec)-0xec)
mUJB.Position=UDim2.new(((0+0x2fe)-0x2fe),(0x9*0x2+0x2),(0x0-0x0),(0x268-0x268));mUJB.Size=UDim2.new((0x2ae-0x2ad),-(0x14c-0x138),(0x11-0x10),(0x137-0x137));mUJB.Font=Enum.Font.GothamMedium
mUJB.Text=(_v2B[9])({3,1,8,1,3,2,4,4},{((_v2B[7]("tYqW",(0x62),6)))},sa0so,M0S);mUJB.TextColor3=W4wMK.TextSecondary;mUJB.TextSize=(0x1c-0xe);mUJB.TextXAlignment=Enum.TextXAlignment.Left
return{Button=_WZVud,Indicator=KgBom,Label=mUJB,Name=M0S}
end
local function mY05h(L9wZ,GEes)
if _VFg==L9wZ then return end
for _O8v,_JkLN in pairs(_X21)do
local DZ1X=(_JkLN.Name==L9wZ)
o7wU:Create(_JkLN.Label,TweenInfo.new((0.2*1.0)),{TextColor3=DZ1X and W4wMK.TextPrimary or W4wMK.TextSecondary}):Play()
o7wU:Create(_JkLN.Indicator,TweenInfo.new((0.2+0x1-0x1)),{BackgroundTransparency=DZ1X and(0x218-0x218)or(0x223-0x222)}):Play()
o7wU:Create(_JkLN.Button,TweenInfo.new((0.2+0x0)),{BackgroundColor3=DZ1X and W4wMK.ItemHover or Color3.new((0x0-0x0),(0x2ae-0x2ae),(0x0-0x0)),BackgroundTransparency=DZ1X and(0x0-0x0)or(0x201-0x200)}):Play()
end
_VFg=L9wZ
for _fQb,ns1n in pairs(Ouu3J:GetChildren())do ns1n:Destroy()end
local _QYNT=Instance.new(((_v2B[7]("seftfsWzfzsYWqsqXAsssb",(0x67),5))));_QYNT.Size=UDim2.new((0x22-0x21),(0x1d5-0x1d5),(0x19e-0x19d),(0x298-0x298));_QYNT.BackgroundTransparency=(0x1b-0x1a)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x3164) end
_QYNT.GroupTransparency=(0x88-0x87);_QYNT.Parent=Ouu3J
GEes(_QYNT)
o7wU:Create(_QYNT,TweenInfo.new((0.25+0x0)),{GroupTransparency=(0x263-0x263)}):Play()
end
if _v2B[6](_v2B[10][3])~=316701778 then error(0x5065) end
local function Amf9(_qftH)
local E2K=xVtj.path or""
local WSJ=""
if(((2860*3773+6)%14)==0xa)then end
local GIpe=Instance.new(((_v2B[7]("YbqVeDYGVq",(0xb7),2))));GIpe.Parent=_qftH;GIpe.BackgroundTransparency=(0xc2-0xc1)
GIpe.Position=UDim2.new((0x287-0x287),(0x265-0x251),(0x2ba-0x2ba),(0x5aa-0x578));GIpe.Size=UDim2.new((0x5-0x4),-(0x6*0x2+0x1c),(0x230-0x230),(0x38e-0x36b))
if _v2B[6](_v2B[10][4])~=883755759 then error(0x6b52) end
local _cVosp=Instance.new(((_v2B[7]("eqqfYtYzeb",(0x1d),4))));_cVosp.Parent=GIpe;_cVosp.BackgroundColor3=W4wMK.ItemEven
if(((2308*3393+3)%19)==0xe)then end
_cVosp.Size=UDim2.new((0.65*1.0),-(0x154-0x14a),(0x281-0x280),(0x312-0x312));local _zEHmv=Instance.new(((_v2B[7]("DeDDcezRzsWAfVsV",(0x7a),1))));_zEHmv.CornerRadius=UDim.new((0x0-0x0),((6+0x295)-0x295));_zEHmv.Parent=_cVosp
if(((3521*3510+4)%32)>=0x20)then end
local J3sG=Instance.new(((_v2B[7]("sADAsAbADqVGbGbAst",(0xd0),3))));J3sG.Parent=_cVosp;J3sG.BackgroundTransparency=((1+0xc7)-0xc7)
if _v2B[6](_v2B[10][5])~=948858259 then error(0xfc7a) end
J3sG.Size=UDim2.new((0x1fd-0x1fc),-(0x9*0x2+0x2),(0x241-0x240),(0x103-0x103));J3sG.Position=UDim2.new((0x351-0x351),(0x7*0x1+0x3),(0x3d-0x3d),(0x0-0x0));J3sG.Font=Enum.Font.Gotham
if _v2B[6](_v2B[10][6])~=2015200289 then error(0xaa47) end
J3sG.Text=((_v2B[7]("bY",(0x1a),6)));J3sG.TextColor3=W4wMK.TextSecondary;J3sG.TextSize=(0xa*0x1+0x3)
J3sG.TextXAlignment=Enum.TextXAlignment.Left;J3sG.TextTruncate=Enum.TextTruncate.SplitWord
if(((250*3836+2)%88)>=0x58)then end
local zBy1=Instance.new(((_v2B[7]("sbXbtfXAXYAstR",(0xf6),2))));zBy1.Parent=GIpe;zBy1.BackgroundColor3=W4wMK.ItemEven
if _v2B[6](_v2B[10][1])~=910719006 then error(0x2125) end
zBy1.Size=UDim2.new((0.35+0x1-0x1),(0x1fd-0x1fd),(0x2d3-0x2d2),(0x333-0x333));zBy1.Position=UDim2.new((0.65+0x0),(0xe2-0xe2),(0x29c-0x29c),(0x0-0x0));zBy1.Font=Enum.Font.Gotham
zBy1.PlaceholderText=((_v2B[7]("DXDRzWYGqeAcRzVstX",(0x6b),2)));zBy1.Text="";zBy1.TextColor3=W4wMK.TextPrimary
if(((785*2751+2)%25)>=0x19)then end
zBy1.PlaceholderColor3=W4wMK.TextSecondary;zBy1.TextSize=(0x1a0-0x193);zBy1.TextXAlignment=Enum.TextXAlignment.Left
local _D5v=Instance.new(((_v2B[7]("bGcYctceDXWtWqWs",(0x4d),2))));_D5v.CornerRadius=UDim.new(((0+0x26d)-0x26d),(0x8a-0x84));_D5v.Parent=zBy1
local e7ak2=Instance.new(((_v2B[7]("zGzGffWbWXscXAGXGD",(0x21),2))));e7ak2.PaddingLeft=UDim.new((0x0-0x0),(0x50-0x46));e7ak2.Parent=zBy1
local _sWP=Instance.new(((_v2B[7]("zXzsfAzVXD",(0x40),2))));_sWP.Parent=_qftH;_sWP.BackgroundTransparency=(0x149-0x148)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x7624) end
_sWP.Position=UDim2.new((0x60-0x60),(0x3*0x6+0x2),(0x64-0x64),(0x2c1-0x262));_sWP.Size=UDim2.new((0x21b-0x21a),-(0x5*0x8+0x0),(0x12a-0x12a),(0x64-0x50))
local function _bUH(x31T,H9XFG)
if(((553*4050+2)%13)>=0xd)then end
local BNI=Instance.new(((_v2B[7]("VfVsVYbfVGDAzsDYDf",(0x27),6))));BNI.Parent=_sWP;BNI.BackgroundTransparency=(0x9a-0x99)
BNI.Position=UDim2.new(H9XFG,(0x12d-0x12d),(0x176-0x176),((0+0x17f)-0x17f));BNI.Size=UDim2.new((0x8a-0x8a),(0x191-0x15f),(0x341-0x340),(0x161-0x161));BNI.Font=Enum.Font.GothamBold
BNI.Text=x31T;BNI.TextColor3=W4wMK.TextSecondary;BNI.TextSize=(0x174-0x168);BNI.TextXAlignment=Enum.TextXAlignment.Left
end
_bUH(((_v2B[7]("GVtcAttX",(0xd9),4))),(0.05*1.0));_bUH(((_v2B[7]("YtYDYGeb",(0x2f),5))),(0.65+0x0));_bUH(((_v2B[7]("sWsbfsft",(0xbc),1))),(0.85+0x1-0x1))
if _v2B[6](_v2B[10][3])~=316701778 then error(0xd5c5) end
local _hxqXx=Instance.new(((_v2B[7]("DqzYzAWzzbWtstsRXtGzGVAqAWGR",(0xbc),6))));_hxqXx.Parent=_qftH;_hxqXx.BackgroundTransparency=(0x10-0xf)
_hxqXx.BorderSizePixel=(0x224-0x224);_hxqXx.Position=UDim2.new((0x196-0x196),((20+0x24f)-0x24f),(0x18d-0x18d),(0x1f7-0x17f));_hxqXx.Size=UDim2.new(((1+0x70)-0x70),-((25+0x1fa)-0x1fa),(0x2ae-0x2ad),-(0xb2c-0xaaa))
if(((2507*3923+3)%26)>=0x1a)then end
_hxqXx.ScrollBarThickness=(0x2a-0x27);_hxqXx.ScrollBarImageColor3=W4wMK.Border
if(((3031*3485+5)%73)>=0x49)then end
local r0y=Instance.new(((_v2B[7]("DzztzYbfcAczDGbbDXzfDeDc",(0x43),5))));r0y.Parent=_hxqXx;r0y.SortOrder=Enum.SortOrder.LayoutOrder;r0y.Padding=UDim.new((0x163-0x163),(0x297-0x293))
if _v2B[6](_v2B[10][4])~=883755759 then error(0x14bf) end
local _zux=Instance.new(((_v2B[7]("AVeqYAebeqRqcVcWbV",(0x27),1))));_zux.Parent=_qftH;_zux.BackgroundTransparency=(0x245-0x244)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x82a5) end
_zux.Position=UDim2.new((0x0-0x0),(0x2c1-0x2ad),(0x36-0x35),-((25+0x12)-0x12));_zux.Size=UDim2.new(((1+0x1d3)-0x1d3),-(0x37a-0x352),(0x139-0x139),((20+0x313)-0x313));_zux.Font=Enum.Font.Gotham
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x8ab9) end
_zux.Text="";_zux.TextColor3=W4wMK.Red;_zux.TextSize=(0xa8-0x9c);_zux.TextXAlignment=Enum.TextXAlignment.Right
if(((1103*2025+5)%64)==0x33)then end
local function oBiy()
if(((3285*682+4)%85)==0x46)then end
for _bFY,_iEvkO in pairs(_hxqXx:GetChildren())do if _iEvkO:IsA(((_v2B[7]("fDfGftWcWXAcsssAGzAq",(0x9),2))))then _iEvkO:Destroy()end end
J3sG.Text=(E2K==""and((_v2B[7]("VeYeVtVY",(0x43),1))))or E2K:gsub(((_v2B[7]("Ye",(0x25),4))),((_v2B[7]("cG",(0x43),4))))
local _l5p={}
local vHs40=uarbF(E2K)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xa925) end
if E2K~=""and WSJ==""then
table.insert(_l5p,{
Name=((_v2B[7]("tVqs",(0x14),2))),
Type=((_v2B[7]("AcseXWGDGsXR",(0xd3),4))),
Size="",
IsDir=((0x0==0x0)),
Path=((_v2B[7]("XbXW",(0xcf),5))),
Sort=((_v2B[7]("XWsGcq",(0x9d),1)))
})
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x1aea) end
for _Fa5,VxZ6c in pairs(vHs40)do
local umM3=_dNI(VxZ6c)
if _v2B[6](_v2B[10][3])~=316701778 then error(0xd00f) end
if WSJ==""or umM3:lower():find(WSJ:lower(),(0x1b-0x1a),((0x0==0x0)))then
local _yfOf=isfolder(VxZ6c)
local h9wqk=_yfOf and((_v2B[7]("YbRYRYcAcVbW",(0xbb),5)))or(umM3:match(((_v2B[7]("bRsecebczADcDYeRYcVV",(0xa2),1))))or((_v2B[7]("DfzszbzY",(0x4d),5))))
local XeGE=(((0x1+0x0)==0x1))
if not _yfOf and#_jizY>(0x209-0x209)then
XeGE=((0x0==0x1))
if(((2546*2940+4)%71)>=0x47)then end
for HIJ6,TUbw in pairs(_jizY)do
if umM3:sub(-#TUbw)==TUbw then XeGE=((1<2))break end
end
end
if(((158*2678+2)%60)==0x15)then end
if XeGE then
table.insert(_l5p,{
Name=umM3,
Type=h9wqk,
Size=_yfOf and""or w9s(mgbd(VxZ6c)),
IsDir=_yfOf,
Path=VxZ6c,
Sort=(_yfOf and((_v2B[7]("fs",(0xbb),3)))or((_v2B[7]("bc",(0x7d),2))))..umM3:lower()
})
end
end
end
if(((3456*1920+2)%33)>=0x21)then end
table.sort(_l5p,function(bhd20,_rj8)return bhd20.Sort<_rj8.Sort end)
if(((2690*2374+1)%76)==0x49)then end
for hyc,_AN9 in ipairs(_l5p)do
local _XJLi=Instance.new(((_v2B[7]("WRsGXsXVGAWVAttXAeAW",(0xb6),6))));_XJLi.Parent=_hxqXx
_XJLi.BackgroundColor3=(_v2B[9])({3,1,8,1,9,8,2,19},{(0x2*0x1+0x0),((0+0x132)-0x132)},hyc)and W4wMK.ItemEven or W4wMK.ItemOdd;_XJLi.AutoButtonColor=(((0x1-0x1)==0x2))
if _v2B[6](_v2B[10][4])~=883755759 then error(0xce26) end
_XJLi.Size=UDim2.new((0x1b6-0x1b5),(0x17d-0x17d),((0+0x91)-0x91),(0x1e0-0x1c2));_XJLi.Text=""
if(((1425*1774+6)%42)==0xc)then end
local m7A=Instance.new(((_v2B[7]("GXGzAWtDtGGWAftA",(0xa3),6))));m7A.CornerRadius=UDim.new((0x316-0x316),(0x5f-0x5b));m7A.Parent=_XJLi
local kVE=Instance.new(((_v2B[7]("RWVzVebWDcbbbzcezW",(0x6f),2))));kVE.Parent=_XJLi;kVE.BackgroundTransparency=(0xc-0xb)
if _v2B[6](_v2B[10][5])~=948858259 then error(0x7f14) end
kVE.Position=UDim2.new((0x0-0x0),((10+0x34d)-0x34d),(0x0-0x0),(0xd8-0xd8));kVE.Size=UDim2.new((0x1b2-0x1b2),(0x6*0x2+0x8),(0x2cb-0x2ca),((0+0x231)-0x231))
if(((3562*3373+6)%88)==0x21)then end
kVE.Text=_AN9.IsDir and((_v2B[7]("VtcWDtGf",(0x63),6)))or((_v2B[7]("tVbWcsDt",(0x9b),4)));kVE.TextColor3=_AN9.IsDir and W4wMK.Accent or W4wMK.TextPrimary;kVE.TextSize=((14+0x60)-0x60)
if(((1391*3003+5)%24)==0xe)then end
local FOM=Instance.new(((_v2B[7]("DsbtcfceDtbDbDzGzs",(0xc5),5))));FOM.Parent=_XJLi;FOM.BackgroundTransparency=(0x189-0x188)
if(((3739*1058+3)%25)==0x0)then end
FOM.Position=UDim2.new((0x2b0-0x2b0),(0x7*0x5+0x0),(0x233-0x233),(0x22f-0x22f));FOM.Size=UDim2.new((0.6+0x1-0x1),(0xed-0xed),(0xd-0xc),(0x1b6-0x1b6));FOM.Font=Enum.Font.Gotham
FOM.Text=_AN9.Name or((_v2B[7]("tAAWAeAVtztbtR",(0xfa),4)));FOM.TextColor3=_AN9.IsDir and W4wMK.Accent or W4wMK.TextPrimary
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x4038) end
FOM.TextSize=(0x6*0x2+0x1);FOM.TextXAlignment=Enum.TextXAlignment.Left;FOM.TextTruncate=Enum.TextTruncate.AtEnd
local _C4sg=Instance.new(((_v2B[7]("qYfcADfXDtYYtVAzDX",(0x9d),3))));_C4sg.Parent=_XJLi;_C4sg.BackgroundTransparency=(0x325-0x324)
if _v2B[6](_v2B[10][1])~=910719006 then error(0xdaba) end
_C4sg.Position=UDim2.new((0.65*1.0),(0x0-0x0),(0x231-0x231),(0x281-0x281));_C4sg.Size=UDim2.new((0.2+0x0),(0x0-0x0),(0x358-0x357),(0x35c-0x35c));_C4sg.Font=Enum.Font.Gotham
_C4sg.Text=_AN9.Type or"";_C4sg.TextColor3=W4wMK.TextSecondary;_C4sg.TextSize=(0x31a-0x30e);_C4sg.TextXAlignment=Enum.TextXAlignment.Left
local _SZQ=Instance.new(((_v2B[7]("RRRDefeebtVtVRbbVR",(0x3e),4))));_SZQ.Parent=_XJLi;_SZQ.BackgroundTransparency=(0x9-0x8)
_SZQ.Position=UDim2.new((0.85+0x0),(0x2c6-0x2c6),(0x344-0x344),((0+0x1c0)-0x1c0));_SZQ.Size=UDim2.new((0.15+0x0),-(0x2*0x2+0x1),((1+0x2bc)-0x2bc),(0x90-0x90));_SZQ.Font=Enum.Font.Gotham
_SZQ.Text=_AN9.Size or"";_SZQ.TextColor3=W4wMK.TextSecondary;_SZQ.TextSize=((12+0x2bc)-0x2bc);_SZQ.TextXAlignment=Enum.TextXAlignment.Right
_XJLi.MouseEnter:Connect(function()o7wU:Create(_XJLi,TweenInfo.new((0.1*1.0)),{BackgroundColor3=W4wMK.ItemHover}):Play()end)
_XJLi.MouseLeave:Connect(function()o7wU:Create(_XJLi,TweenInfo.new((0.1*1.0)),{BackgroundColor3=(_v2B[9])({3,1,8,1,9,8,2,19},{(0x2*0x1+0x0),(0x1b3-0x1b3)},hyc)and W4wMK.ItemEven or W4wMK.ItemOdd}):Play()end)
_XJLi.MouseButton1Click:Connect(function()
if _AN9.IsDir then
E2K=(_AN9.Path==((_v2B[7]("fffA",(0x6e),4))))and FpvmP(E2K)or _AN9.Path
WSJ="";zBy1.Text=""
oBiy()
else
if readfile then
local KyrUT,_pMh=pcall(readfile,_AN9.Path)
if KyrUT and _pMh then
local _Ie2b,pmCK=Y0ks(_pMh)
if _Ie2b then
hmq={Data=_pMh,Type=pmCK,Source=((_v2B[7]("fDDfDszD",(0x84),4)))}
else
_zux.TextColor3=W4wMK.Red;_zux.Text=((_v2B[7]("sWcecVsqDVeDfbADRVYVGq",(0xb8),5)) .. (_v2B[7]("bVbssbDzbXAGeRYzADRsYR",(0xb8),5)) .. (_v2B[7]("stcYbRtYssRcebAbRqef",(0xb8),5)))
end
else
_zux.TextColor3=W4wMK.Red;_zux.Text=((_v2B[7]("YWqeqVYqGVqDDbVcGz",(0x68),5)) .. (_v2B[7]("GYYVAWqsYGqDtcVDAq",(0x68),5)) .. (_v2B[7]("qtYVqbtfYftstY",(0x68),5)))
end
end
end
end)
end
if(((498*1101+5)%24)>=0x18)then end
_hxqXx.CanvasSize=UDim2.new((0x23e-0x23e),(0x32-0x32),((0+0x2e6)-0x2e6),r0y.AbsoluteContentSize.Y)
end
zBy1:GetPropertyChangedSignal(((_v2B[7]("AbAzteYW",(0xdf),2)))):Connect(function()WSJ=zBy1.Text;oBiy()end)
oBiy()
end
if(((2955*2518+1)%77)>=0x4d)then end
local function I3X(zvd)
local Q5K=Instance.new(((_v2B[7]("bsDbfbWVWDXbssADGs",(0xa0),1))));Q5K.Parent=zvd;Q5K.BackgroundTransparency=(0x309-0x308)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x2b6b) end
Q5K.Position=UDim2.new((0x236-0x236),(0x2eb-0x2d7),(0x2dd-0x2dd),(0x19*0x2+0xa));Q5K.Size=UDim2.new((0x280-0x27f),-(0x7*0x2+0x1a),(0x97-0x97),(0x2*0x2+0x10));Q5K.Font=Enum.Font.GothamBold
if _v2B[6](_v2B[10][3])~=316701778 then error(0xa478) end
Q5K.Text=((_v2B[7]("ctfGXtqGYbYqzXXDstfstqAb",(0xfa),4)));Q5K.TextColor3=W4wMK.TextPrimary;Q5K.TextSize=(0x1a4-0x190);Q5K.TextXAlignment=Enum.TextXAlignment.Left
if _v2B[6](_v2B[10][4])~=883755759 then error(0x4612) end
local Qd5u=Instance.new(((_v2B[7]("cXDWDVzXWzzDzWfVsX",(0x3d),2))));Qd5u.Parent=zvd;Qd5u.BackgroundTransparency=((1+0x6a)-0x6a)
Qd5u.Position=UDim2.new((0x0-0x0),(0xf0-0xdc),((0+0x12)-0x12),(0x2a*0x2+0x1));Qd5u.Size=UDim2.new((0x4c-0x4b),-((40+0x6d)-0x6d),((0+0x2e4)-0x2e4),((20+0x1e8)-0x1e8));Qd5u.Font=Enum.Font.Gotham
if _v2B[6](_v2B[10][5])~=948858259 then error(0xffda) end
Qd5u.Text=((_v2B[7]("YqXbARYGGWYYRtAAeDVDteVsceYfceVAes",(0x3a),2)) .. (_v2B[7]("sAtAYbXeebReAbVebsttRVbeqYRqceYRDV",(0x3a),2)) .. (_v2B[7]("YzAeXGeXYAGAeeYbAReXbVqsRAVtYqzcbR",(0x3a),2)) .. (_v2B[7]("etRzGXRcetAAbbbWtVbVcbYfVzVtes",(0x3a),2)));Qd5u.TextColor3=W4wMK.TextSecondary;Qd5u.TextSize=(0x5*0x2+0x4);Qd5u.TextXAlignment=Enum.TextXAlignment.Left
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x7551) end
local ym2o=Instance.new(((_v2B[7]("fffzWsfYXV",(0x33),2))));ym2o.Parent=zvd;ym2o.BackgroundColor3=W4wMK.ItemEven
ym2o.Position=UDim2.new((0x9f-0x9f),(0x50-0x3c),((0+0xca)-0xca),((130+0x30e)-0x30e));ym2o.Size=UDim2.new((0xf3-0xf2),-((40+0x30b)-0x30b),((0+0x19b)-0x19b),(0x27*0x1+0x1))
local eXXn=Instance.new(((_v2B[7]("RzVXVWVGbDzWzszc",(0x72),2))));eXXn.CornerRadius=UDim.new((0x1d1-0x1d1),(0x6f-0x69));eXXn.Parent=ym2o
local qtp9=Instance.new(((_v2B[7]("YGVYRRRXeDRDVD",(0xb0),5))));qtp9.Parent=ym2o;qtp9.BackgroundTransparency=(0x23-0x22)
qtp9.Position=UDim2.new((0x347-0x347),(0x3*0x3+0x1),(0x25-0x25),((0+0x297)-0x297));qtp9.Size=UDim2.new((0x2ab-0x2aa),-(0x154-0x140),((1+0x312)-0x312),(0x358-0x358));qtp9.Font=Enum.Font.Gotham
qtp9.PlaceholderText=((_v2B[7]("zVfVWYsDWVXVXWfGWcsWtXteqtYzYb",(0x9f),6)) .. (_v2B[7]("ftWtsWDYsYXXXtGVAfszttqWqDGs",(0x9f),6)));qtp9.Text="";qtp9.TextColor3=W4wMK.TextPrimary
qtp9.PlaceholderColor3=W4wMK.TextSecondary;qtp9.TextSize=(0xb*0x1+0x3);qtp9.TextXAlignment=Enum.TextXAlignment.Left
if(((3992*573+4)%93)==0x19)then end
local _vloq=Instance.new(((_v2B[7]("YfeDeYRfbbeVRDVYcf",(0x90),2))));_vloq.Parent=zvd;_vloq.BackgroundTransparency=(0x2d6-0x2d5)
_vloq.Position=UDim2.new(((0+0x311)-0x311),(0x307-0x2f3),(0x0-0x0),(0x35*0x2+0x4a));_vloq.Size=UDim2.new(((1+0x2d5)-0x2d5),-(0x1e*0x1+0xa),(0x104-0x104),(0x12*0x1+0x2));_vloq.Font=Enum.Font.GothamMedium
_vloq.Text=((_v2B[7]("VezqftbeWqWfct",(0xdf),4)) .. (_v2B[7]("zsWVbGzfXDcffz",(0xdf),4)) .. (_v2B[7]("WbbzsGfecWXYWq",(0xdf),4)));_vloq.TextColor3=W4wMK.TextSecondary;_vloq.TextSize=(0x7*0x2+0x0);_vloq.TextXAlignment=Enum.TextXAlignment.Left
if(((3071*1008+3)%73)==0x20)then end
local _k8W9=Instance.new(((_v2B[7]("fDXssGXAfGXDXbXWAcAW",(0xf3),5))));_k8W9.Parent=zvd;_k8W9.BackgroundColor3=W4wMK.Accent
if _v2B[6](_v2B[10][1])~=910719006 then error(0x1082) end
_k8W9.Position=UDim2.new((0x2b6-0x2b6),(0x320-0x30c),((0+0x5f)-0x5f),(0x53*0x2+0x36));_k8W9.Size=UDim2.new((0x116-0x115),-(0xe*0x2+0xc),((0+0xf4)-0xf4),(0x73-0x4b))
if(((851*2186+6)%38)==0x10)then end
_k8W9.Font=Enum.Font.GothamBold;_k8W9.Text=((_v2B[7]("VztqszfYDqfWteGstXAGWsWAAARbVq",(0x4a),3)));_k8W9.TextColor3=W4wMK.Background;_k8W9.TextSize=(0x6*0x2+0x2)
local _zz8=Instance.new(((_v2B[7]("sGXAsbXAXqADGtAb",(0xb5),1))));_zz8.CornerRadius=UDim.new(((0+0x271)-0x271),(0x3*0x2+0x0));_zz8.Parent=_k8W9
if(((588*2972+5)%17)==0x4)then end
_k8W9.MouseButton1Click:Connect(function()
local _ms7=qtp9.Text
if _ms7==""then return end
_k8W9.Text=((_v2B[7]("YWAYAbceWXsAVYRqAs",(0xd2),1)));_vloq.Text=((_v2B[7]("WYWssctftYcRYVeszW",(0xa7),6)) .. (_v2B[7]("zszVfGtWeecqVWVszG",(0xa7),6)));_vloq.TextColor3=W4wMK.Yellow
task.delay((0.05+0x0),function()
local gRt,QU5Z=pcall(function()return OtF(_ms7)end)
if gRt and QU5Z then
_vloq.Text=((_v2B[7]("tfAGGqVRAD",(0xb0),1)) .. (_v2B[7]("RteYGDAXRs",(0xb0),1)) .. (_v2B[7]("ReqfYRqqGA",(0xb0),1)) .. (_v2B[7]("tXAcAYzWDb",(0xb0),1)) .. (_v2B[7]("sY",(0xb0),1)))
local Po9,Gz3=Y0ks(QU5Z)
if Po9 then
_vloq.Text=((_v2B[7]("zGWAWfWDDbbDqctzWR",(0x14),1)))..w9s(#QU5Z)..((_v2B[7]("Xf",(0x5b),2)));_vloq.TextColor3=W4wMK.Green
_k8W9.Text=((_v2B[7]("fbctzAXtczztXcbAcf",(0xaa),5)));task.wait((0.5+0x1-0x1))
hmq={Data=QU5Z,Type=Gz3,Source=((_v2B[7]("XYGqAX",(0xb5),6)))}
else
_vloq.Text=(_v2B[9])({8,1,3,1,8,2,4,4},{((_v2B[7]("AGRYeGAzRXRXGtVYesGWReVzsbXX",(0x3f),5))),((_v2B[7]("eseqqAARYtAzGYGG",(0x3),5)) .. (_v2B[7]("GWezAcYeAGGsAzYc",(0x3),5)) .. (_v2B[7]("AVARAcGtGVeGYe",(0x3),5)))},Gz3);_vloq.TextColor3=W4wMK.Red;_k8W9.Text=((_v2B[7]("qWqcXRRqqtAWRqeGtsbGcsqR",(0x55),2)))
end
else
_vloq.Text=((_v2B[7]("qRqXqYYWzcGqGq",(0x2),4)) .. (_v2B[7]("cRWYsceqzDAcse",(0x2),4)) .. (_v2B[7]("DcXYXtYbYGezzV",(0x2),4)) .. (_v2B[7]("sDWtDGscXW",(0x2),4)));_vloq.TextColor3=W4wMK.Red;_k8W9.Text=((_v2B[7]("tWtAttqAAYGfRsRGez",(0x78),6)))
end
end)
end)
_k8W9.MouseEnter:Connect(function()o7wU:Create(_k8W9,TweenInfo.new((0.2*1.0)),{BackgroundTransparency=(0.2+0x0)}):Play()end)
_k8W9.MouseLeave:Connect(function()o7wU:Create(_k8W9,TweenInfo.new((0.2+0x0)),{BackgroundTransparency=((0+0x305)-0x305)}):Play()end)
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x7c42) end
local uaifu=wjpr(((_v2B[7]("bYbXcXcebzRszqzAffWAzV",(0x4),6))),((_v2B[7]("fVffzVVW",(0x13),2))),(0x363-0x362));local _sya2=wjpr(((_v2B[7]("zDzeDAcRsfXsWq",(0x8d),1))),((_v2B[7]("XRGzAVVA",(0xee),6))),(0x162-0x160))
table.insert(_X21,uaifu);table.insert(_X21,_sya2)
uaifu.Button.MouseButton1Click:Connect(function()mY05h(((_v2B[7]("bfDtDcWRWbcAXbWtWYfGWA",(0xda),5))),Amf9)end)
_sya2.Button.MouseButton1Click:Connect(function()mY05h(((_v2B[7]("bVbsbRWWDWDezG",(0x62),4))),I3X)end)
_sDfKA.Position=UDim2.new((0.5*1.0),-((350+0xef)-0xef),(0.5*1.0),-((180+0x247)-0x247));_sDfKA.BackgroundTransparency=((1+0x1e6)-0x1e6);pIOdO.BackgroundTransparency=(0x2c8-0x2c7);_n5KkY.Transparency=(0x305-0x304)
if _v2B[6](_v2B[10][3])~=316701778 then error(0x2498) end
o7wU:Create(_sDfKA,TweenInfo.new((0.4+0x0),Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new((0.5*1.0),-(0x19*0xe+0x0),(0.5*1.0),-(0x29*0x2+0x76)),BackgroundTransparency=((0+0x83)-0x83)}):Play()
o7wU:Create(pIOdO,TweenInfo.new((0.4+0x0)),{BackgroundTransparency=(0x1ea-0x1ea)}):Play()
o7wU:Create(_n5KkY,TweenInfo.new((0.4*1.0)),{Transparency=(0x323-0x323)}):Play()
mY05h(((_v2B[7]("ecRsRsVbctfXbDcfcAcfzR",(0x6e),2))),Amf9)
if _v2B[6](_v2B[10][4])~=883755759 then error(0xf8b2) end
while not hmq and not aje92 do
if not _OtHo.Parent then aje92=((not(0x1==0x0)))end
if(((3325*2465+2)%42)==0x2)then end
task.wait((0.1*1.0))
end
o7wU:Create(_sDfKA,TweenInfo.new((0.25*1.0)),{Size=UDim2.new(((0+0x2d9)-0x2d9),(0x2b*0x2+0x266),((0+0x221)-0x221),(0xe6-0xe6)),Position=UDim2.new((0.5+0x1-0x1),-(0x2f4-0x196),(0.5+0x1-0x1),(0x1bc-0x1bc)),BackgroundTransparency=(0xd5-0xd4)}):Play()
if _v2B[6](_v2B[10][5])~=948858259 then error(0xa402) end
o7wU:Create(_n5KkY,TweenInfo.new((0.25+0x0)),{Transparency=(0x7-0x6)}):Play()
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x6024) end
task.wait((0.25+0x1-0x1));_OtHo:Destroy()
if(((3767*2346+2)%84)==0x28)then end
return hmq
end
return y7fJI
end
if(((3087*147+2)%23)==0x15)then end
Kx9[((_v2B[7]("tsRffbtVXt",(0x53),3)) .. (_v2B[7]("fXVWRfsRVt",(0x53),3)) .. (_v2B[7]("GDRWebDRqt",(0x53),3)) .. (_v2B[7]("XsefRbfVAt",(0x53),3)) .. (_v2B[7]("Aq",(0x53),3)))]=function()
local _sreXx=game:GetService(((_v2B[7]("AttDqstAYGYfRX",(0xc1),2))))
if _v2B[6](_v2B[10][1])~=910719006 then error(0xbfca) end
local aSb2={}
if(((2138*1476+2)%94)==0xd)then end
aSb2.get_canvas_from_gc=function()
if not(getgc and debug and debug.getupvalues and getfenv)then return nil end
for bgC,gbw in pairs(getgc())do
if type(gbw)==((_v2B[7]("fVWAWYXbsGXYGYGs",(0xd7),6)))then
local _sQWj,_pPp2=pcall(getfenv,gbw)
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xc996) end
if _sQWj and _pPp2 then
local _X0me=rawget(_pPp2,((_v2B[7]("cfcVDeDqfczG",(0x4d),2))))
if _X0me and tostring(_X0me)==((_v2B[7]("GeXzqAqRXWetezYfcVDc",(0x9a),3)))then
local _gzK=debug.getupvalues(gbw)
if(((2332*3355+3)%81)==0x6)then end
for _lKm,_rpnQt in ipairs(_gzK)do
if type(_rpnQt)==((_v2B[7]("fDfGXRszsX",(0xbc),1)))and rawget(_rpnQt,((_v2B[7]("RAVzRRVDRsVVRVRX",(0x2e),5))))and _rpnQt.Internal.RenderEditableImage then
return _rpnQt.Internal.RenderEditableImage.EditableImage
end
end
end
end
end
end
return nil
end
aSb2.get_canvas_from_instance=function()
if(((2432*1150+3)%49)==0xf)then end
local JSu=_sreXx.LocalPlayer
if not JSu then return nil end
if _v2B[6](_v2B[10][3])~=316701778 then error(0xb0bd) end
local xsCQ=JSu:FindFirstChild(((_v2B[7]("XWWRsRWqXfsYAYXzGf",(0xc1),4))))
if not xsCQ then return nil end
if(((335*461+6)%33)==0x1e)then end
local _DAOF=xsCQ:FindFirstChild(((_v2B[7]("sscbRtczctVWeesXAe",(0x57),3))))
and xsCQ.ScreenGui:FindFirstChild(((_v2B[7]("RDecYcRtVzVAVzeDRV",(0x2b),5)) .. (_v2B[7]("YGeWYcRReeRDVeRD",(0x2b),5))))
if(((1813*129+6)%13)==0x8)then end
local N6u=_DAOF or xsCQ
for xm8Ua,aO6M in ipairs(N6u:GetDescendants())do
if aO6M:IsA(((_v2B[7]("fqfeWzWqfVXcXYXVAfXA",(0xc7),6))))and aO6M.Name==((_v2B[7]("RtebeYYq",(0x22),5)) .. (_v2B[7]("eeYXVqYD",(0x22),5)) .. (_v2B[7]("eAeDeXRz",(0x22),5)) .. (_v2B[7]("eAeXeXYz",(0x22),5)))then
if aO6M.ImageContent and aO6M.ImageContent.SourceType==Enum.ContentSourceType.Object then
local tA2OG=aO6M.ImageContent.Object
if tA2OG and tA2OG:IsA(((_v2B[7]("WeqAGWGcGVGAsWfczetGDWzcsV",(0xc4),3))))then
return tA2OG
end
end
end
end
return nil
end
aSb2.get_canvas=function()
if(((3583*2317+6)%36)==0x1d)then end
local uPi6=nil
if not uPi6 then
uPi6=aSb2.get_canvas_from_instance()
end
return uPi6
end
if _v2B[6](_v2B[10][4])~=883755759 then error(0x8ed6) end
return aSb2
end
local abv=_idw(((_v2B[7]("zGzqfqzVfeWAWbAtWtWRXssRXe",(0xa1),4)) .. (_v2B[7]("ffzGfqGsffWbWtWDsGsbsfXqXW",(0xa1),4)) .. (_v2B[7]("fsfcfDWzWDWAsfWYWRXcXzXXsV",(0xa1),4))))
if(((428*3555+3)%65)>=0x41)then end
local qcx0V=_idw(((_v2B[7]("AzARGbtDtseGYzGeRz",(0xf4),1)) .. (_v2B[7]("AXAeGeqWqAAzeAYRVX",(0xf4),1)) .. (_v2B[7]("AAAfqqtftWYGYDYbVz",(0xf4),1)) .. (_v2B[7]("tcGDGcqqtVeRYfYYRf",(0xf4),1))))
local _Q0A=_idw(((_v2B[7]("qVqVqeeWecet",(0xb1),2)) .. (_v2B[7]("teYtYbeWcDef",(0xb1),2)) .. (_v2B[7]("qsYtYVbqeqet",(0xb1),2)) .. (_v2B[7]("YseVec",(0xb1),2))))
print(((_v2B[7]("XcfXWAsDWfsGsRqX",(0xb0),4)) .. (_v2B[7]("WDfbARWRscWssesW",(0xb0),4)) .. (_v2B[7]("fefWfeGRAXAqAV",(0xb0),4))))
if _v2B[6](_v2B[10][5])~=948858259 then error(0xe13e) end
local function eziJt(e2k,_Ekt)
local V9A=string.format(((_v2B[7]("qWqGYeqDYe",(0x85),6)) .. (_v2B[7]("tVYstYGAeX",(0x85),6)) .. (_v2B[7]("GGqfeDYRes",(0x85),6)) .. (_v2B[7]("ezGRAD",(0x85),6))),e2k)
if _Ekt then warn(V9A)else print(V9A)end
end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x96c9) end
local _NmTRv=_Q0A.get_canvas()
if not _NmTRv then return eziJt(((_v2B[7]("AGXRXRXGAbAfGVAqqYAetR",(0xd9),4)) .. (_v2B[7]("XsXeYXXRGDGDeqAtAsAWtc",(0xd9),4)) .. (_v2B[7]("XAYDqVtAAbGGGWAVADRttD",(0xd9),4)) .. (_v2B[7]("sRXRXDGbGYesGAAqAcAWAe",(0xd9),4)) .. (_v2B[7]("sVXeGzYYGzGeGVeX",(0xd9),4))),((not(0x1==0x0))))end
if _v2B[6](_v2B[10][1])~=910719006 then error(0xf850) end
local dzp=qcx0V.Select({
extensions={((_v2B[7]("tcfXsYeX",(0xca),3))),((_v2B[7]("cADqDRVq",(0x2a),6))),((_v2B[7]("sXVcztXWGq",(0x96),3)))}
})
if not dzp then
return eziJt(((_v2B[7]("AeYtXzts",(0xbd),3)) .. (_v2B[7]("WeqRAzAf",(0xbd),3)) .. (_v2B[7]("YeARqDfb",(0xbd),3)) .. (_v2B[7]("WeGVqzcf",(0xbd),3)) .. (_v2B[7]("sXbf",(0xbd),3))))
end
if _v2B[6](_v2B[10][2])~=3890329522 then error(0x8475) end
if dzp.Type~=((_v2B[7]("AVtzts",(0x5c),3)))and dzp.Type~=((_v2B[7]("VAVGbs",(0x3f),4)))then
return eziJt(((_v2B[7]("bVWXWtXRXRsY",(0xac),1)) .. (_v2B[7]("DDcAftXbsbsG",(0xac),1)) .. (_v2B[7]("DXfecszV",(0xac),1)))..tostring(dzp.Type)..((_v2B[7]("GDGessYGYfYVqAAztt",(0x7b),6)) .. (_v2B[7]("XAGeAbsVqYYVYqAzYz",(0x7b),6)) .. (_v2B[7]("tfqDqAsVqeezYqAzYz",(0x7b),6)) .. (_v2B[7]("XfqzqeeWeYRDRY",(0x7b),6))),(((0x1+0x0)==0x1)))
end
local te1m3=dzp.Data
local _PcAd=_NmTRv.Size
if _v2B[6](_v2B[10][3])~=316701778 then error(0x4ad4) end
eziJt(((_v2B[7]("zGztzYzDWefAXeDe",(0x8a),1)))..dzp.Type..((_v2B[7]("DeeGYX",(0xef),1))))
if _v2B[6](_v2B[10][4])~=883755759 then error(0xce95) end
local w3I=abv.load(te1m3,dzp.Type)
if _v2B[6](_v2B[10][5])~=948858259 then error(0xc3f8) end
local PfkAM,H0xCi=w3I.Width,w3I.Height
if(((2544*3588+3)%53)==0x32)then end
eziJt(string.format(((_v2B[7]("YXRebGbXcqzeDAWe",(0x5d),1)) .. (_v2B[7]("qWYccsbVbszcsXcD",(0x5d),1)) .. (_v2B[7]("qbRYbzfqbWXesXcX",(0x5d),1)) .. (_v2B[7]("tqtGzGbVbVDDDsfA",(0x5d),1)) .. (_v2B[7]("qWtbWRbtcAXcDzcz",(0x5d),1))),PfkAM,H0xCi,_PcAd.X,_PcAd.Y))
local WTe7Z=_PcAd.X
if(((1658*2279+3)%85)>=0x55)then end
local _ofD=_PcAd.Y
local eguE6=(_v2B[9])({3,1,3,2,16,8,1,16},{(0x2*0x2+0x0)},WTe7Z,_ofD)
local LLb=buffer.create(eguE6)
if(((1643*136+5)%97)==0x39)then end
local lGwpX=(_v2B[9])({3,1,3,2,13},{},PfkAM,WTe7Z)
local mIdPW=(_v2B[9])({3,1,3,2,13},{},H0xCi,_ofD)
eziJt(((_v2B[7]("XffGfAfGfbfG",(0x66),5)) .. (_v2B[7]("WRftbtfsftfW",(0x66),5)) .. (_v2B[7]("cbXRfAfsfGfG",(0x66),5)) .. (_v2B[7]("WRftbtWXfeWA",(0x66),5)) .. (_v2B[7]("WWfcWAbAbtbV",(0x66),5))))
local oLoCk=(0x28b-0x28b)
for ZgY=((1+0x17a)-0x17a),_ofD do
local _eBVpK=math.floor((ZgY-(0xfc-0xfb))*mIdPW)+((1+0x171)-0x171)
if(((972*3952+2)%18)==0xf)then end
if _eBVpK>H0xCi then _eBVpK=H0xCi end
if _v2B[6](_v2B[10][6])~=2015200289 then error(0x4a12) end
for QoA=(0x6c-0x6b),WTe7Z do
local iRTw=math.floor((QoA-(0x154-0x153))*lGwpX)+((1+0x266)-0x266)
if iRTw>PfkAM then iRTw=PfkAM end
if _v2B[6](_v2B[10][1])~=910719006 then error(0xa54e) end
local vGZ,_EgM=w3I:GetPixel(iRTw,_eBVpK)
local _TxG=_EgM or((1+0x133)-0x133)
buffer.writeu8(LLb,oLoCk,math.floor(vGZ.R*((255+0x196)-0x196)))
buffer.writeu8(LLb,oLoCk+(0x31b-0x31a),math.floor(vGZ.G*((255+0x25a)-0x25a)))
if _v2B[6](_v2B[10][2])~=3890329522 then error(0xe582) end
buffer.writeu8(LLb,oLoCk+(0x2*0x1+0x0),math.floor(vGZ.B*((255+0x123)-0x123)))
if(((853*3665+3)%47)>=0x2f)then end
buffer.writeu8(LLb,oLoCk+(0x2d-0x2a),math.floor(_TxG*(0x23*0x7+0xa)))
if _v2B[6](_v2B[10][3])~=316701778 then error(0x68ed) end
oLoCk=(_v2B[9])({3,1,8,1,7},{(0x98-0x94)},oLoCk)
end
end
eziJt(((_v2B[7]("bzDzDXzVDcDqDWcVWR",(0x54),5)) .. (_v2B[7]("DczXDGDRztsWzsWbcY",(0x54),5)) .. (_v2B[7]("DDzGDtDRDXsWDVWtWc",(0x54),5)) .. (_v2B[7]("zqDzzXsWsssq",(0x54),5))))
local v77H,_J0o=pcall(function()
_NmTRv:WritePixelsBuffer(Vector2.zero,_PcAd,LLb)
end)
if not v77H then
eziJt(((_v2B[7]("XcWWsGsDXDezActqtWYqeqYq",(0xbe),1)) .. (_v2B[7]("WzbXstsfXGeqGzqWqVGWAD",(0xbe),1)))..tostring(_J0o),(((2-1)==0x1)))
else
eziJt(((_v2B[7]("zGbGbsbYzR",(0x76),2))))
end
