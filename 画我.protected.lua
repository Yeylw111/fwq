--[[ This file is protected by ylw ]]
local zN={}
zN[1],zN[2],zN[3]=string.byte,string.char,table.concat
zN[4]=(function()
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
zN[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zN[1](s,i))%0x100000000 end
return h%0x100000000
end
zN[5]={}
do local t="fqbeDtVzARWcYsXG" for i=1,#t do zN[5][zN[1](t,i)]=i-1 end end
zN[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zN[2](zN[4](zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zN[2]((zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zN[4](zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)],(k*j)%256) o[j]=zN[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zN[2]((zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zN[2](zN[4](zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zN[5][zN[1](s,i*2-1)]*16+zN[5][zN[1](s,i*2)] o[j]=zN[2]((255-((e-(k+j*9)%256))%256)) end
end
return zN[3](o)
end
zN[9]=function(l3,_x9,...)
local s7={}
local _v31=0
local _m4I={...}
local _Nk=1
while _Nk<=#l3 do
local mD=l3[_Nk]
if mD==10 then _Nk=_Nk+1 _v31=_v31+1 s7[_v31]=_x9[l3[_Nk]]
elseif mD==1 then _Nk=_Nk+1 _v31=_v31+1 s7[_v31]=_m4I[l3[_Nk]]
elseif mD==11 then _v31=_v31-1 s7[_v31]=s7[_v31]+s7[_v31+1]
elseif mD==6 then _v31=_v31-1 s7[_v31]=s7[_v31]-s7[_v31+1]
elseif mD==12 then _v31=_v31-1 s7[_v31]=s7[_v31]*s7[_v31+1]
elseif mD==2 then _v31=_v31-1 s7[_v31]=s7[_v31]/s7[_v31+1]
elseif mD==3 then _v31=_v31-1 s7[_v31]=s7[_v31]%s7[_v31+1]
elseif mD==16 then _v31=_v31-1 s7[_v31]=s7[_v31]//s7[_v31+1]
elseif mD==18 then _v31=_v31-1 s7[_v31]=s7[_v31]^s7[_v31+1]
elseif mD==15 then _v31=_v31-1 s7[_v31]=s7[_v31]..s7[_v31+1]
elseif mD==13 then _v31=_v31-1 s7[_v31]=s7[_v31]==s7[_v31+1]
elseif mD==9 then _v31=_v31-1 s7[_v31]=s7[_v31]~=s7[_v31+1]
elseif mD==7 then _v31=_v31-1 s7[_v31]=s7[_v31]<s7[_v31+1]
elseif mD==19 then _v31=_v31-1 s7[_v31]=s7[_v31]<=s7[_v31+1]
elseif mD==14 then _v31=_v31-1 s7[_v31]=s7[_v31]>s7[_v31+1]
elseif mD==17 then _v31=_v31-1 s7[_v31]=s7[_v31]>=s7[_v31+1]
elseif mD==4 then s7[_v31]=-s7[_v31]
elseif mD==8 then s7[_v31]=not s7[_v31]
elseif mD==5 then s7[_v31]=#s7[_v31]
end
_Nk=_Nk+1
end
return s7[_v31]
end
do
local ok3,b=pcall(function() return zN[1]("A",1)==65 and zN[2](66)=="B" and zN[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4897) end
end
zN[10]={"2b6da1a89c16e","76e1bdbc34d443b527f474ca3fec","bd7a2e665ddc5b49699","3233188dfc9615cc"}
if zN[6](zN[10][1])~=2786700465 or zN[6](zN[10][2])~=3531170876 or zN[6](zN[10][3])~=1191551819 or zN[6](zN[10][4])~=2947063456 then error(0xe1f6) end
zN[11]=loadstring or load
local _hGqli=(zN[11])(game:HttpGet(((zN[7]("WtWsRRWfRcAqAszRzXVYVebeVtDAtbfAfqftezbsbWbeqf",(0xa1),2)) .. (zN[7]("cDVWVqtYtztfDRAAzVzYVqDXqstDDGeYffeGebbbbWqsqz",(0xa1),2)) .. (zN[7]("cVceWAtcRDAAzRzXeRzqVttVtcqVteeseeefbYXYbRqtfs",(0xa1),2)))))()
if zN[6](zN[10][1])~=2786700465 then error(0xbdcc) end
local FCj=_hGqli:CreateWindow({
Title=((zN[7]("tcDAfADzDeeAqA",(0xc5),2))),
Icon=((zN[7]("cYWtAVAb",(0xbc),1))),
Author=((zN[7]("zXtfqVeWeYbW",(0xf),1))),
Folder=((zN[7]("AGbGRRqWYcVAsc",(0x1f),3))),
Background=((zN[7]("qqDeeAbGbVszsRYeYXsqGbWcWfWeYGRbzVzWVtVzVfAGAVzbefbWqsqDqz",(0x77),6)) .. (zN[7]("qVfcfAGeXXqGszsesbcsGbWtWcWtRAAYcYVGzeVcttAGeXDceqVcbbbzqV",(0x77),6)) .. (zN[7]("fbGbXzbffYfWffGtXsXfsVsqYscXcbWcWAzqVetsDVDfetbebbbDbf",(0x77),6))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x2*0x122+0x0),(0xc0*0x2+0x4c)),
Transparency=(0.0+0x0),
Theme=((zN[7]("tXYRXbcX",(0xfa),3))),
SideBarWidth=(0x2c8-0x200),
ScrollBarEnabled=((1<2)),
})
if(((1994*3439+2)%54)>=0x36)then end
local QH48=FCj.UIElements.Main
if(((3652*3536+2)%15)==0x5)then end
if QH48 then
local KhID=Instance.new(((zN[7]("bbeebXGDGqXRXbXR",(0xba),5))))
KhID.Name=((zN[7]("AccWRVRtWXzXVtDctWtc",(0xbc),1)))
KhID.Thickness=(1.5*1.0)
KhID.Color=Color3.fromRGB((0x16b-0x12f),(0x32*0x2+0x32),(0x3b1-0x2b2))
KhID.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _eVERE=Instance.new(((zN[7]("AGAYAYzGzczttczszbts",(0xaa),6))))
_eVERE.Name=((zN[7]("WzADRXAccVAVRVRXRDVtVszb",(0x71),5)))
if zN[6](zN[10][2])~=3531170876 then error(0x4281) end
_eVERE.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x3c*0x2+0x50),(0x3e1-0x2f6),(0xc*0x15+0x3))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x6*0x14+0x0),(0x3e*0x2+0x42),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x14f)-0x14f),(0x29*0x2+0x30),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x20b)-0x20b),((70+0xcc)-0xcc),(0x51*0x2+0x26))),
ColorSequenceKeypoint.new((0x22-0x21),Color3.fromRGB((0x4*0x2+0x0),(0x17c-0x168),(0x15*0x2+0x12)))
})
if(((308*1523+5)%89)==0xb)then end
_eVERE.Enabled=(((2-1)==0x1))
_eVERE.Offset=Vector2.new(((0+0x263)-0x263),(0x1e3-0x1e3))
if zN[6](zN[10][3])~=1191551819 then error(0xa762) end
KhID.Parent=QH48
if zN[6](zN[10][4])~=2947063456 then error(0xb718) end
_eVERE.Parent=KhID
task.spawn(function()
local VQpF=(0x1a*0x1+0xe)
while QH48 and QH48.Parent do
task.wait((0.01*1.0))
_eVERE.Rotation=(_eVERE.Rotation+VQpF*(0.1+0x0))%(0x19*0xe+0xa)
end
end)
end
FCj:EditOpenButton({
Title=((zN[7]("RbAXRqVeebDVDR",(0xd1),1))),
Icon="",
CornerRadius=UDim.new((0x134-0x134),(0x130-0x120)),
StrokeThickness=(0xfb-0xf9),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x2*0x2+0xc4),(0x27b-0x190),((255+0x1b3)-0x1b3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x1b*0x3+0x9),(0x4d*0x2+0x10),(0x25e-0x15f))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x7f-0x61),(0xd*0x2+0x54),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0x223-0x222),Color3.fromRGB((0x5*0x2+0x0),((30+0x13e)-0x13e),(0x191-0x141)))
}),
Draggable=((1<2)),
})
if zN[6](zN[10][1])~=2786700465 then error(0x2662) end
FCj:Tag({
Title=((zN[7]("eDYsXebzXWsz",(0xad),4)) .. (zN[7]("eeXsXcbDXAXc",(0xad),4)) .. (zN[7]("eDfqGYbVYAsX",(0xad),4))),
Color=Color3.fromHex(((zN[7]("VDAbYVbfWfYVVe",(0x51),3))))
})
if(((2980*2800+4)%60)>=0x3c)then end
FCj:Tag({
Title=((zN[7]("zGtsbWfAVcXG",(0x91),3))),
Color=Color3.fromHex(((zN[7]("WYsDsesXssWXRq",(0xc6),5))))
})
FCj:Tag({
Title=((zN[7]("sYWGAfYsVYVccGVcAtcetYzDGtsV",(0x4),4)))..os.date(((zN[7]("fGDteDXcbWqRXDfG",(0x2c),6)))),
Color=Color3.fromHex(((zN[7]("tGtctDDceAebqV",(0xec),2))))
})
if zN[6](zN[10][2])~=3531170876 then error(0x3ae9) end
local Olcn={}
local _pitV={}
local function tO2Ch(MNtdC)
if _pitV[MNtdC]~=nil then
return _pitV[MNtdC]
end
local VmHi=Olcn[MNtdC]
if zN[6](zN[10][3])~=1191551819 then error(0xbf4f) end
if not VmHi then
error(((zN[7]("VbzszqVszzzcfqfe",(0x86),5)))..MNtdC..((zN[7]("AGDbAGAezcbVbV",(0xf8),2)) .. (zN[7]("RzAceczAzczcVX",(0xf8),2)) .. (zN[7]("AXAXzGAbAbVAqG",(0xf8),2))),((2+0x1b0)-0x1b0))
end
_pitV[MNtdC]=((1<2))
local ef0z=VmHi()
if(((2725*1888+4)%29)==0x1a)then end
if ef0z~=nil then
_pitV[MNtdC]=ef0z
end
return _pitV[MNtdC]
end
if(((3941*1660+3)%20)==0x2)then end
Olcn[((zN[7]("XcGGGcXcXf",(0x28),6)) .. (zN[7]("sGXeGGssYX",(0x28),6)) .. (zN[7]("GbXGYGYXYb",(0x28),6)) .. (zN[7]("XAqsGXGbXt",(0x28),6)) .. (zN[7]("sAcc",(0x28),6)))]=function()
local function ukrQ(YbYU9,qMpTj)
local D4bKy=qMpTj.Data
local CM4=YbYU9.BitDepth
if(((3388*3506+4)%84)==0x3d)then end
local _IQMvJ=YbYU9.ColorType
CM4=(zN[9])({10,1,1,1,18,10,2,6},{(0x73-0x71),(0x251-0x250)},CM4)
if _IQMvJ==((3+0x173)-0x173)then
local r0Ks=D4bKy:ReadByte()
if(((525*3301+3)%50)==0x1e)then end
YbYU9.BackgroundColor=YbYU9.Palette[r0Ks]
elseif _IQMvJ==(0x0-0x0)or _IQMvJ==(0x4*0x1+0x0)then
local _wPx=D4bKy:ReadUInt16()/CM4
YbYU9.BackgroundColor=Color3.fromHSV((0x0-0x0),(0x170-0x170),_wPx)
elseif _IQMvJ==(0x2*0x1+0x0)or _IQMvJ==(0x3*0x2+0x0)then
local _Kmd=D4bKy:ReadUInt16()/CM4
local qPsAv=D4bKy:ReadUInt16()/CM4
local _QNT67=D4bKy:ReadUInt16()/CM4
YbYU9.BackgroundColor=Color3.new(_Kmd,qPsAv,_QNT67)
end
end
if zN[6](zN[10][4])~=2947063456 then error(0x4af9) end
return ukrQ
end
Olcn[((zN[7]("tGzeVGtGtD",(0x9c),6)) .. (zN[7]("tetzzetqDb",(0x9c),6)) .. (zN[7]("VtVeDeDbeV",(0x9c),6)) .. (zN[7]("tYRqVRtctY",(0x9c),6)) .. (zN[7]("DYbG",(0x9c),6)))]=function()
if(((3600*3523+2)%35)>=0x23)then end
local _SjQO={((zN[7]("GfYbYDYDsV",(0xd2),5))),((zN[7]("WDRWWD",(0xee),6))),((zN[7]("tWtbDVDeDz",(0xd),5))),((zN[7]("YGGDGAXe",(0x6e),4)))}
local function JRa(KBo,ENU)
local A8Klz={}
local _Sfrg9=ENU.Data
for If2T=((1+0x133)-0x133),(0xda-0xd6)do
local QuY=_SjQO[If2T]
if(((738*3203+5)%67)>=0x43)then end
A8Klz[QuY]=
{
[(0x30d-0x30c)]=_Sfrg9:ReadUInt32()/(100000.0+0x1-0x1);
[((2+0x279)-0x279)]=_Sfrg9:ReadUInt32()/(100000.0+0x0);
}
end
KBo.Chromaticity=A8Klz
end
if zN[6](zN[10][1])~=2786700465 then error(0x10d2) end
return JRa
end
if zN[6](zN[10][2])~=3531170876 then error(0x5b8a) end
Olcn[((zN[7]("WGYecGWGWD",(0xec),6)) .. (zN[7]("WeWzYeWqRb",(0xec),6)) .. (zN[7]("cqceReRbAV",(0xec),6)) .. (zN[7]("WYXqYtcfce",(0xec),6)) .. (zN[7]("RYzG",(0xec),6)))]=function()
local function liEIA(f48,_F0mw)
if zN[6](zN[10][3])~=1191551819 then error(0x5e97) end
local D50=_F0mw.Data
if(((4009*1783+5)%62)==0x3)then end
local OpYO5=D50:ReadUInt32()
if zN[6](zN[10][4])~=2947063456 then error(0xe333) end
f48.Gamma=(zN[9])({1,1,10,1,2},{(100000.0*1.0)},OpYO5)
end
return liEIA
end
if zN[6](zN[10][1])~=2786700465 then error(0xa0b1) end
Olcn[((zN[7]("RXRtWGcRVcVsDfVW",(0xc1),1)) .. (zN[7]("WVWXAVRXzqtettVs",(0xc1),1)) .. (zN[7]("AGAGYVRRzzVX",(0xc1),1)))]=function()
if(((1265*2444+5)%32)==0x1b)then end
local function v1Prc(f9T8,AaV)
if(((3813*1917+4)%92)>=0x5c)then end
local AKE=AaV.CRC
if(((3293*2641+4)%16)>=0x10)then end
local _pWq=f9T8.Hash or((0+0x335)-0x335)
local _Ch2=AaV.Data
if zN[6](zN[10][2])~=3531170876 then error(0x1936) end
local _dLmz=_Ch2.Buffer
if zN[6](zN[10][3])~=1191551819 then error(0xac30) end
f9T8.Hash=bit32.bxor(_pWq,AKE)
f9T8.ZlibStream=f9T8.ZlibStream.._dLmz
end
if zN[6](zN[10][4])~=2947063456 then error(0x7ceb) end
return v1Prc
end
if zN[6](zN[10][1])~=2786700465 then error(0xe72d) end
Olcn[((zN[7]("GqbAftqbzX",(0x7b),3)) .. (zN[7]("efVWDteets",(0x7b),3)) .. (zN[7]("GebRDVDfRs",(0x7b),3)) .. (zN[7]("WqfXetqbbG",(0x7b),3)) .. (zN[7]("XfbY",(0x7b),3)))]=function()
if zN[6](zN[10][2])~=3531170876 then error(0x3dfe) end
local function M9LE3(eFDBA)
eFDBA.Reading=nil
end
if zN[6](zN[10][3])~=1191551819 then error(0x3c94) end
return M9LE3
end
Olcn[((zN[7]("YqcqctsqWGWfRfWDWfRfAt",(0xcd),6)) .. (zN[7]("YXcqcqXVcRcXcqWzAcVcVW",(0xcd),6)))]=function()
if zN[6](zN[10][4])~=2947063456 then error(0x99b8) end
local function apLz(EADE,UewbP)
if(((1231*3984+5)%55)>=0x37)then end
local _iJC=UewbP.Data
if(((1655*3524+1)%25)==0x3)then end
EADE.Width=_iJC:ReadInt32();
if zN[6](zN[10][1])~=2786700465 then error(0xdddc) end
EADE.Height=_iJC:ReadInt32();
if(((424*2895+3)%33)>=0x21)then end
EADE.BitDepth=_iJC:ReadByte();
EADE.ColorType=_iJC:ReadByte();
EADE.Methods=
{
Compression=_iJC:ReadByte();
Filtering=_iJC:ReadByte();
Interlace=_iJC:ReadByte();
}
end
return apLz
end
Olcn[((zN[7]("sscRWsWsWA",(0x51),2)) .. (zN[7]("XRstWRcccW",(0x51),2)) .. (zN[7]("YDYRsRYWYV",(0x51),2)) .. (zN[7]("XfRcWcceWD",(0x51),2)) .. (zN[7]("YfYs",(0x51),2)))]=function()
if(((3625*991+4)%60)==0xd)then end
local function BYFFF(XVgqx,_KCY)
if zN[6](zN[10][2])~=3531170876 then error(0xe298) end
if not XVgqx.Palette then
XVgqx.Palette={}
end
if(((3753*2806+2)%16)==0xd)then end
local kmljt=_KCY.Data
local _g0P=kmljt:ReadAllBytes()
if#_g0P%(0x48-0x45)~=(0x225-0x225)then
error(((zN[7]("YcsfXVADAWAWXDsXYt",(0xcc),5)) .. (zN[7]("GWGbYAYfAzGWXqXDGV",(0xcc),5)) .. (zN[7]("ccGsYRsqYRYqAe",(0xcc),5))))
end
if(((1762*3013+4)%11)>=0xb)then end
for CcRIU=((1+0x9b)-0x9b),#_g0P,(0x2a9-0x2a6)do
local zZuZ=_g0P[CcRIU]
if zN[6](zN[10][3])~=1191551819 then error(0xc80d) end
local VROF=_g0P[CcRIU+((1+0x13e)-0x13e)]
if(((2589*1762+6)%18)==0x9)then end
local Jhg=_g0P[CcRIU+(0x12-0x10)]
if zN[6](zN[10][4])~=2947063456 then error(0xc7d2) end
local _Q0x7=Color3.fromRGB(zZuZ,VROF,Jhg)
if zN[6](zN[10][1])~=2786700465 then error(0x6b9a) end
local _CTiq=#XVgqx.Palette+(0x37b-0x37a)
if(((3028*3167+6)%74)==0x1b)then end
XVgqx.Palette[_CTiq]=_Q0x7
end
end
return BYFFF
end
if(((1742*1925+2)%86)==0x1d)then end
Olcn[((zN[7]("cWceWzWzcGce",(0x91),4)) .. (zN[7]("YVWAYAsfYDcY",(0x91),4)) .. (zN[7]("ssYqseWsRsRe",(0x91),4)) .. (zN[7]("RAsqstcY",(0x91),4)))]=function()
if(((131*1885+5)%71)>=0x47)then end
local function hI4(y8A,qYwi)
local _w2f6=qYwi.Data
y8A.RenderIntent=_w2f6:ReadByte()
end
return hI4
end
if zN[6](zN[10][2])~=3531170876 then error(0x218d) end
Olcn[((zN[7]("cscXcDcWRfRX",(0x75),5)) .. (zN[7]("cqceRcAeRzRz",(0x75),5)) .. (zN[7]("RXWYAzceWqAA",(0x75),5)) .. (zN[7]("YeRYAVRz",(0x75),5)))]=function()
if zN[6](zN[10][3])~=1191551819 then error(0x1de6) end
local function _kQ7Z(sDM,_tz78)
if zN[6](zN[10][4])~=2947063456 then error(0xe221) end
local lRZu=_tz78.Data
local _syO,JPy="",""
if zN[6](zN[10][1])~=2786700465 then error(0x3caf) end
for YLAi in lRZu:IterateBytes()do
local oNsM=string.char(YLAi)
if zN[6](zN[10][2])~=3531170876 then error(0x8f64) end
if oNsM==((zN[7]("te",(0xa8),4)))then
_syO=JPy
if(((2855*3591+4)%78)==0x1a)then end
JPy=""
else
JPy=(zN[9])({1,1,1,2,15},{},JPy,oNsM)
end
end
sDM.Metadata[_syO]=JPy
end
return _kQ7Z
end
Olcn[((zN[7]("XsAXADAWWfWXReRqcsWsct",(0xdd),5)) .. (zN[7]("sVceRGcbAfAqAWGYcRWscW",(0xdd),5)))]=function()
if zN[6](zN[10][3])~=1191551819 then error(0x4eeb) end
local function gty6j(_HHp,_C8on)
local abTGM=_C8on.Data
local lTC=
{
Year=abTGM:ReadUInt16();
Month=abTGM:ReadByte();
Day=abTGM:ReadByte();
Hour=abTGM:ReadByte();
Minute=abTGM:ReadByte();
Second=abTGM:ReadByte();
}
if(((3929*1124+6)%33)==0xc)then end
_HHp.TimeStamp=lTC
end
return gty6j
end
Olcn[((zN[7]("sbXDXeXecGceceWX",(0x57),2)) .. (zN[7]("XqGYssXssXsWsWYV",(0x57),2)) .. (zN[7]("XbXGsGRWcAWY",(0x57),2)))]=function()
local function LndR(lFV5,_SYbx)
local LLlU=_SYbx.Data
if zN[6](zN[10][4])~=2947063456 then error(0x47b0) end
local QRqq7=lFV5.BitDepth
local lRf=lFV5.ColorType
if(((2496*1064+4)%74)>=0x4a)then end
QRqq7=(zN[9])({10,1,1,1,18,10,2,6},{(0x2*0x1+0x0),(0x2fd-0x2fc)},QRqq7)
if lRf==(0x18-0x15)then
local xIS8=lFV5.Palette
if zN[6](zN[10][1])~=2786700465 then error(0xf359) end
local WK9F={}
if zN[6](zN[10][2])~=3531170876 then error(0x40ac) end
for CAr=(0x29a-0x299),#xIS8 do
local GB3=LLlU:ReadByte()
if zN[6](zN[10][3])~=1191551819 then error(0x2497) end
if not GB3 then
GB3=(0x1b7-0xb8)
end
if zN[6](zN[10][4])~=2947063456 then error(0xa161) end
WK9F[CAr]=GB3
end
if zN[6](zN[10][1])~=2786700465 then error(0xd051) end
lFV5.AlphaData=WK9F
elseif lRf==(0x237-0x237)then
local _Z4XkA=LLlU:ReadUInt16()
lFV5.Alpha=(zN[9])({1,1,1,2,2},{},_Z4XkA,QRqq7)
elseif lRf==(0x228-0x226)then
local NcClr=LLlU:ReadUInt16()/QRqq7
if zN[6](zN[10][2])~=3531170876 then error(0x52ae) end
local _Oho9=LLlU:ReadUInt16()/QRqq7
local _q2vAI=LLlU:ReadUInt16()/QRqq7
lFV5.Alpha=Color3.new(NcClr,_Oho9,_q2vAI)
else
error(((zN[7]("tGtYtbeAeVeX",(0x86),5)) .. (zN[7]("DVzYVezRzzzz",(0x86),5)) .. (zN[7]("VcebVqDWttDs",(0x86),5)) .. (zN[7]("bGzqzsVsztzt",(0x86),5))))
end
end
if(((2495*1038+5)%41)==0xb)then end
return LndR
end
if zN[6](zN[10][3])~=1191551819 then error(0x1186) end
Olcn[((zN[7]("bsbVqWqWebbVqcfz",(0x1e),4)) .. (zN[7]("DYeYDAeWbXezqcGY",(0x1e),4)) .. (zN[7]("DVDVeDDfDbqVbDqc",(0x1e),4)) .. (zN[7]("DqesDtGYeteRbf",(0x1e),4)))]=function()
local _zUBw={}
_zUBw.__index=_zUBw
if(((791*3595+3)%31)==0xf)then end
function _zUBw.new(lPY)
local Jjy=
{
Position=(0x142-0x141);
Buffer=lPY;
Length=(zN[9])({1,1,5},{},lPY);
}
if(((2015*2818+3)%34)>=0x22)then end
return setmetatable(Jjy,_zUBw)
end
if zN[6](zN[10][4])~=2947063456 then error(0x3ee7) end
function _zUBw:ReadByte()
local yJyGb=self.Buffer
if zN[6](zN[10][1])~=2786700465 then error(0xe8f7) end
local JBg=self.Position
if JBg<=self.Length then
local shxWM=yJyGb:sub(JBg,JBg)
if(((1991*3299+3)%59)==0x2a)then end
self.Position=(zN[9])({1,1,10,1,11},{(0x7-0x6)},JBg)
return shxWM:byte()
end
end
if zN[6](zN[10][2])~=3531170876 then error(0x95d8) end
function _zUBw:ReadBytes(V7A,Pdx)
local p3hh3={}
if(((1119*3781+6)%13)>=0xd)then end
for zRs=((1+0xbe)-0xbe),V7A do
p3hh3[zRs]=self:ReadByte()
end
if(((3128*3599+6)%48)>=0x30)then end
if Pdx then
return p3hh3
end
return unpack(p3hh3)
end
if zN[6](zN[10][3])~=1191551819 then error(0xf441) end
function _zUBw:ReadAllBytes()
if(((1249*3523+5)%57)==0x7)then end
return self:ReadBytes(self.Length,(((2-1)==0x1)))
end
function _zUBw:IterateBytes()
return function()
return self:ReadByte()
end
end
function _zUBw:TwosComplementOf(_ApNft,S300)
if(((3128*4079+1)%72)==0x9)then end
if _ApNft>=((0x2*0x1+0x0)^(S300-(0x163-0x162)))then
_ApNft=(zN[9])({1,1,10,1,1,2,18,6},{(0x2ab-0x2a9)},_ApNft,S300)
end
if(((225*51+6)%78)==0x15)then end
return _ApNft
end
if zN[6](zN[10][4])~=2947063456 then error(0x5d24) end
function _zUBw:ReadUInt16()
local iPH4,ARp6=self:ReadBytes((0x2*0x1+0x0))
if zN[6](zN[10][1])~=2786700465 then error(0x5ae0) end
return(zN[9])({1,1,10,1,12,1,2,11},{(0x340-0x240)},iPH4,ARp6)
end
if(((2725*1378+4)%94)==0x5a)then end
function _zUBw:ReadInt16()
if(((3543*1971+1)%72)==0x3a)then end
local PE9=self:ReadUInt16()
return self:TwosComplementOf(PE9,(0x8*0x2+0x0))
end
if zN[6](zN[10][2])~=3531170876 then error(0x5ed5) end
function _zUBw:ReadUInt32()
local _NXt3=self:ReadUInt16()
local jKrQw=self:ReadUInt16()
return(zN[9])({1,1,10,1,12,1,2,11},{(0x1022f-0x22f)},_NXt3,jKrQw)
end
function _zUBw:ReadInt32()
if(((3537*3534+2)%86)==0x25)then end
local _r52=self:ReadUInt32()
if(((3543*3136+6)%57)==0x37)then end
return self:TwosComplementOf(_r52,(0x19*0x1+0x7))
end
function _zUBw:ReadString(_JHc)
if _JHc==nil then
_JHc=self:ReadByte()
end
local _UK9J=self.Position
local ZiPj=math.min(self.Length,_UK9J+_JHc)
if zN[6](zN[10][3])~=1191551819 then error(0x85bf) end
local UpAc=self.Buffer:sub(_UK9J,ZiPj-((1+0x371)-0x371))
if(((2541*1761+1)%30)==0x2)then end
self.Position=ZiPj
return UpAc
end
function _zUBw:ForkReader(_EpuQ)
local sjKF=self:ReadString(_EpuQ)
if(((3949*144+5)%58)==0x1e)then end
return _zUBw.new(sjKF)
end
if(((4077*740+1)%19)==0x6)then end
return _zUBw
end
Olcn[((zN[7]("tRtAVDzYtDbAfc",(0xfc),1)) .. (zN[7]("DDzRDzDttqbGbD",(0xfc),1)) .. (zN[7]("tttbDVtVtqbcbe",(0xfc),1)) .. (zN[7]("VYeADGDttY",(0xfc),1)))]=function()
local Nuq={}
local RRO=bit32.band
if(((2556*1494+6)%22)>=0x16)then end
local TwiC7=bit32.lshift
local _M74=bit32.rshift
local A6Q4f=(0x0-0x0)
local sRFe=(0x12b-0x12a)
if zN[6](zN[10][4])~=2947063456 then error(0x3efd) end
local _PkVe=((2+0x181)-0x181)
if zN[6](zN[10][1])~=2786700465 then error(0xbf15) end
local wQitU=
{
[(0x5a-0x5a)]=(0x30-0x2d),(0x2*0x2+0x0),(0xaa-0xa5),((6+0x366)-0x366),(0xe7-0xe0),((8+0x30e)-0x30e),(0x168-0x15f),(0x4*0x2+0x2),((11+0x1b5)-0x1b5),(0x12c-0x11f),(0xe*0x1+0x1),(0x4*0x2+0x9),(0x4*0x2+0xb),(0xc7-0xb0),(0x30f-0x2f4),(0xb*0x2+0x9),
(0x23*0x1+0x0),(0x22f-0x204),((51+0xe2)-0xe2),(0x4*0x2+0x33),(0x4f9-0x4b6),(0x24*0x2+0xb),(0x2*0x2+0x5f),(0x7*0x2+0x65),(0xccb-0xc48),(0x11*0x2+0x81),(0x16*0x8+0x13),(0x718-0x635),(0x402-0x300)
}
if zN[6](zN[10][2])~=3531170876 then error(0xaeb3) end
local gqU=
{
[((0+0x236)-0x236)]=(0x7a-0x7a),((0+0x309)-0x309),(0x282-0x282),(0x0-0x0),((0+0x190)-0x190),(0x0-0x0),(0x0-0x0),(0x2b-0x2b),(0xeb-0xea),((1+0x2f1)-0x2f1),(0x9-0x8),(0x1d-0x1c),(0x2*0x1+0x0),(0x31f-0x31d),(0x2bc-0x2ba),(0x4c-0x4a),
(0x110-0x10d),(0x385-0x382),(0x2e5-0x2e2),(0x2e4-0x2e1),(0x2*0x2+0x0),(0x2*0x2+0x0),(0x3*0x1+0x1),((4+0x32c)-0x32c),(0x2*0x2+0x1),(0x40-0x3b),(0x31e-0x319),(0x4*0x1+0x1),(0x7-0x7)
}
local NEjW=
{
[(0x22-0x22)]=((1+0x34e)-0x34e),(0x2c5-0x2c3),(0x3*0x1+0x0),(0x2*0x2+0x0),(0x5*0x1+0x0),(0x5*0x1+0x2),(0x11-0x8),(0x2*0x2+0x9),(0xdd-0xcc),(0x258-0x23f),(0xa*0x3+0x3),(0x2d9-0x2a8),(0xb*0x2+0x2b),(0x9da-0x979),(0x810-0x78f),((193+0x179)-0x179),
(0x356-0x255),(0x4bb-0x33a),(0xe8*0x2+0x31),(0x9*0x55+0x4),(0x512-0x111),(0x734-0x133),(0x11022-0x10821),(0x1501c-0x1441b),((4097+0x17)-0x17),(0xb*0x22e+0x7),
(0x2122-0x121),(0x30cd-0xcc),(0x28*0x199+0x19),(0x7e015-0x78014)
}
if zN[6](zN[10][3])~=1191551819 then error(0xe8f9) end
local NNW5=
{
[(0x0-0x0)]=((0+0x2ed)-0x2ed),((0+0x88)-0x88),((0+0x249)-0x249),(0x104-0x104),((1+0x239)-0x239),((1+0x1be)-0x1be),(0x1a-0x18),((2+0x1b0)-0x1b0),(0x283-0x280),(0x2*0x1+0x1),((4+0x228)-0x228),(0x4*0x1+0x0),(0x88-0x83),((5+0x27c)-0x27c),(0x9c-0x96),(0x253-0x24d),
(0x3*0x2+0x1),(0xaf-0xa8),(0x2*0x4+0x0),(0x4*0x2+0x0),(0x8*0x1+0x1),(0x12-0x9),((10+0xed)-0xed),(0x7*0x1+0x3),(0x1b8-0x1ad),(0x9*0x1+0x2),
(0xf6-0xea),(0x6*0x2+0x0),(0x6*0x2+0x1),(0x5*0x2+0x3)
}
if(((1940*2036+3)%24)==0x8)then end
local _Wnq2M=
{
(0x8*0x2+0x0),(0x8*0x2+0x1),((18+0x70)-0x70),((0+0x2d6)-0x2d6),(0x5*0x1+0x3),(0x208-0x201),(0x1f-0x16),(0x72-0x6c),(0xb4-0xaa),(0x216-0x211),
(0x7*0x1+0x4),(0xe9-0xe5),(0x4*0x3+0x0),(0x2*0x1+0x1),(0x15d-0x150),(0x20-0x1e),(0xb1-0xa3),((1+0x163)-0x163),(0x9*0x1+0x6)
}
local DWT={((0+0x1f)-0x1f),((8+0x252)-0x252),(0x2d*0x2+0x36),(0x3*0x2+0x3),(0x18*0x2+0xd0),(0x5*0x1+0x2),(0x34*0x2+0xb0),(0x4*0x2+0x0),((288+0x52)-0x52)}
local _ygL={((0+0x374)-0x374),(0x2*0x2+0x1),((32+0x44)-0x44)}
local function YQnGD(udD8j)
local _mfNzt=
{
Output=udD8j;
Window={};
Pos=(0x12-0x11);
}
if zN[6](zN[10][4])~=2947063456 then error(0x29a7) end
return _mfNzt
end
local function Hz3(_rQBGj,x7CBS)
if zN[6](zN[10][1])~=2786700465 then error(0x4421) end
local _sRE=_rQBGj.Pos
_rQBGj.Output(x7CBS)
_rQBGj.Window[_sRE]=x7CBS
if zN[6](zN[10][2])~=3531170876 then error(0xb66c) end
_rQBGj.Pos=(zN[9])({1,1,10,1,3,10,2,11},{(0x98000-0x90000),(0x28-0x27)},_sRE)
end
local function _o3oD(_gsw)
if zN[6](zN[10][3])~=1191551819 then error(0x952f) end
local Mxe={}
if(((213*1466+4)%43)==0x20)then end
local LAmDp=setmetatable({},Mxe)
if(((2239*1049+2)%83)>=0x53)then end
function Mxe:__index(ZZI48)
if(((1381*3471+2)%46)==0x19)then end
local ExgN=_gsw(ZZI48)
if(((3140*3842+2)%69)==0x5)then end
LAmDp[ZZI48]=ExgN
if zN[6](zN[10][4])~=2947063456 then error(0xd2ec) end
return ExgN
end
return LAmDp
end
if zN[6](zN[10][1])~=2786700465 then error(0xca3a) end
local tpM=_o3oD(function(_VFy)
return(zN[9])({10,1,1,1,18},{(0x32-0x30)},_VFy)
end)
local ThXV=setmetatable({},{__mode=((zN[7]("GW",(0x84),1)))})
if(((1899*1150+5)%14)>=0xe)then end
local function V6Dkc(CvEjS)
local _GlQL=(0x290-0x290)
local xGyA=(0xfe-0xfe)
local t5MR={}
ThXV[t5MR]=((not(0x1==0x0)))
function t5MR:GetBitsLeft()
if(((3069*2911+6)%53)>=0x35)then end
return xGyA
end
function t5MR:Read(rg3tC)
if zN[6](zN[10][2])~=3531170876 then error(0xf942) end
rg3tC=rg3tC or(0x2bd-0x2bc)
while xGyA<rg3tC do
local T1jN=CvEjS:ReadByte()
if(((3094*1530+1)%43)>=0x2b)then end
if not T1jN then
return
end
_GlQL=_GlQL+TwiC7(T1jN,xGyA)
xGyA=(zN[9])({1,1,10,1,11},{(0x4*0x2+0x0)},xGyA)
end
local _y7eUT
if(((327*899+3)%82)==0x1e)then end
if rg3tC==(0x0-0x0)then
_y7eUT=(0x14b-0x14b)
elseif rg3tC==(0x17*0x1+0x9)then
_y7eUT=_GlQL
if(((3759*735+2)%75)>=0x4b)then end
_GlQL=(0x2e1-0x2e1)
else
if(((2708*3737+2)%22)==0x8)then end
_y7eUT=RRO(_GlQL,_M74((0x250-0x24e)^(0x8*0x2+0x10)-(0x6-0x5),((32+0x9e)-0x9e)-rg3tC))
_GlQL=_M74(_GlQL,rg3tC)
end
if zN[6](zN[10][3])~=1191551819 then error(0xea97) end
xGyA=(zN[9])({1,1,1,2,6},{},xGyA,rg3tC)
if(((186*1929+1)%90)==0x49)then end
return _y7eUT
end
if(((2345*2305+1)%40)==0x21)then end
return t5MR
end
local function _Armp(AFV)
if zN[6](zN[10][4])~=2947063456 then error(0x3e56) end
if ThXV[AFV]then
return AFV
end
if(((2779*907+4)%83)==0x33)then end
return V6Dkc(AFV)
end
local function vhPC(duNF,_AWFND)
if zN[6](zN[10][1])~=2786700465 then error(0xf4f1) end
return duNF.NumBits==_AWFND.NumBits and duNF.Value<_AWFND.Value or duNF.NumBits<_AWFND.NumBits
end
local function EkKt(_UxUhB,_oJo)
if(((1712*765+1)%30)==0x7)then end
local _l5vaR=(0x36-0x36)
if zN[6](zN[10][2])~=3531170876 then error(0x8a58) end
for z6YXt=(0x26-0x25),_oJo do
_l5vaR=TwiC7(_l5vaR,(0x225-0x224))+RRO(_UxUhB,(0x15d-0x15c))
_UxUhB=_M74(_UxUhB,(0x28-0x27))
end
return _l5vaR
end
local function _Cgc1(LAH1,_puhu)
if(((1037*1877+1)%73)>=0x49)then end
local hHxS={}
if _puhu then
for uzbL,HQy in pairs(LAH1)do
if HQy~=((0+0x144)-0x144)then
hHxS[#hHxS+(0x1d6-0x1d5)]=
{
Value=uzbL;
NumBits=HQy;
}
end
end
else
if(((2882*937+1)%19)>=0x13)then end
for _CdBlf=(0xce-0xcd),#LAH1-(0x2*0x1+0x0),((2+0x124)-0x124)do
local _t4S4=LAH1[_CdBlf]
if zN[6](zN[10][3])~=1191551819 then error(0x50ce) end
local _rS7=LAH1[_CdBlf+(0x22c-0x22b)]
local iMU=LAH1[_CdBlf+(0xf7-0xf5)]
if _rS7~=(0x2c4-0x2c4)then
for Tet=_t4S4,iMU-(0x36e-0x36d)do
hHxS[#hHxS+(0x25-0x24)]=
{
Value=Tet;
NumBits=_rS7;
}
end
end
end
end
table.sort(hHxS,vhPC)
local Wm0G=((1+0x50)-0x50)
local Wa9X=(0x10d-0x10d)
if zN[6](zN[10][4])~=2947063456 then error(0x1ffb) end
for _rc4e,_dGc8Z in ipairs(hHxS)do
if _dGc8Z.NumBits~=Wa9X then
Wm0G=Wm0G*tpM[_dGc8Z.NumBits-Wa9X]
Wa9X=_dGc8Z.NumBits
end
if(((2703*975+2)%76)==0x45)then end
_dGc8Z.Code=Wm0G
if(((2883*3055+6)%39)>=0x27)then end
Wm0G=(zN[9])({1,1,10,1,11},{(0xcb-0xca)},Wm0G)
end
local WBu=math.huge
if(((590*2859+3)%92)==0x59)then end
local UPy={}
for _Ecx,krNvT in ipairs(hHxS)do
WBu=math.min(WBu,krNvT.NumBits)
if zN[6](zN[10][1])~=2786700465 then error(0x8d73) end
UPy[krNvT.Code]=krNvT.Value
end
if zN[6](zN[10][2])~=3531170876 then error(0x1e2b) end
local s6Gx=_o3oD(function(_sVGdR)
return tpM[WBu]+EkKt(_sVGdR,WBu)
end)
if zN[6](zN[10][3])~=1191551819 then error(0xb99f) end
function hHxS:Read(C4Ts)
if(((4064*1355+2)%53)==0x5)then end
local jfq4L=(0x12-0x11)
local _Lk4=((0+0x329)-0x329)
while(((0x1+0x0)==0x1))do
if _Lk4==(0x5c-0x5c)then
local _Y31K=C4Ts:Read(WBu)
_Lk4=(zN[9])({1,1,1,2,11},{},_Lk4,WBu)
jfq4L=s6Gx[_Y31K]
else
if zN[6](zN[10][4])~=2947063456 then error(0x4c12) end
local ZIcYS=C4Ts:Read()
_Lk4=(zN[9])({1,1,10,1,11},{(0x11-0x10)},_Lk4)
if zN[6](zN[10][1])~=2786700465 then error(0x8e7e) end
jfq4L=(zN[9])({1,1,10,1,12,1,2,11},{(0x1d5-0x1d3)},jfq4L,ZIcYS)
end
if zN[6](zN[10][2])~=3531170876 then error(0x5159) end
local _GQGw=UPy[jfq4L]
if zN[6](zN[10][3])~=1191551819 then error(0xd0bd) end
if _GQGw then
return _GQGw
end
end
end
return hHxS
end
if zN[6](zN[10][4])~=2947063456 then error(0x7951) end
local function jjNl(fdY7l)
if(((1710*991+5)%48)==0x14)then end
local oWGT=fdY7l:Read((0x4*0x1+0x0))
if(((1405*3585+6)%88)==0x20)then end
local TYV=fdY7l:Read((0x2*0x2+0x0))
if zN[6](zN[10][1])~=2786700465 then error(0xba9e) end
local aC7=fdY7l:Read(((5+0x110)-0x110))
if zN[6](zN[10][2])~=3531170876 then error(0x57b0) end
local _sRw=fdY7l:Read(((1+0x19a)-0x19a))
if zN[6](zN[10][3])~=1191551819 then error(0x331c) end
local wV0FW=fdY7l:Read((0x2be-0x2bc))
local c1rjX=(zN[9])({1,1,10,1,12,1,2,11},{(0x8*0x2+0x0)},TYV,oWGT)
if(((156*3374+4)%26)==0x11)then end
local _xAc=(zN[9])({1,1,1,2,10,1,12,11,1,3,10,2,12,11},{(0x40-0x20),(0x9*0x7+0x1)},aC7,_sRw,wV0FW)
if oWGT~=(0x54-0x4c)then
error(((zN[7]("AfRVARRcVbVcVfVDVDVWzVzbeR",(0x79),5)) .. (zN[7]("AGRDRbRYbqVzVAVzzsVbzVVtVW",(0x79),5)) .. (zN[7]("RYRzRtsXVYVqzeVbVbzDbReV",(0x79),5)))..oWGT)
end
if zN[6](zN[10][4])~=2947063456 then error(0xd7d1) end
if TYV>(0x9a-0x93)then
error(((zN[7]("DDGzXRsssGYqYfcY",(0x1d),6)) .. (zN[7]("GVGbscbRsXYXYbWc",(0x1d),6)) .. (zN[7]("GGXqXRsVbfYfcGYq",(0x1d),6)) .. (zN[7]("bzXYXYscszsDfXXc",(0x1d),6)))..TYV)
end
local a9Mk=(zN[9])({10,1,1,1,10,2,11,18},{(0x328-0x326),(0x8*0x1+0x0)},TYV)
if(c1rjX*(0x69*0x2+0x2e)+_xAc)%(0xf*0x2+0x1)~=(0x180-0x180)then
error(((zN[7]("WDDzfVDRWAeGVWYsWYsXAWsqefzesbcDfDVz",(0xf1),3)) .. (zN[7]("VfszDzbAbYAczWfsXYDGXXRtXfWeXbtqXfsV",(0xf1),3))))
end
if _sRw==((1+0x128)-0x128)then
error(((zN[7]("GDYDbXtfRcccszqAWb",(0xc6),3)) .. (zN[7]("qfebbGRfDWtYeVAXqD",(0xc6),3)) .. (zN[7]("qfVVDsAeARbXtfYcef",(0xc6),3)) .. (zN[7]("WfGVVszbDAqWYtDWAq",(0xc6),3)) .. (zN[7]("XbAAtGcDsWqf",(0xc6),3))))
end
if zN[6](zN[10][1])~=2786700465 then error(0x3c1a) end
return a9Mk
end
if zN[6](zN[10][2])~=3531170876 then error(0x905c) end
local function dbHN(mJ2)
local yud=mJ2:Read((0x32-0x2d))
if zN[6](zN[10][3])~=1191551819 then error(0xb828) end
local _GoFZ=mJ2:Read((0x9b-0x96))
if(((2299*1388+3)%51)>=0x33)then end
local Wu6q=mJ2:Read(((4+0x2a9)-0x2a9))
local WFC={}
for fHza=((1+0x361)-0x361),Wu6q+((4+0x1aa)-0x1aa)do
local _eKB=_Wnq2M[fHza]
if zN[6](zN[10][4])~=2947063456 then error(0x3eeb) end
WFC[_eKB]=mJ2:Read((0x25e-0x25b))
end
if zN[6](zN[10][1])~=2786700465 then error(0x47d2) end
WFC=_Cgc1(WFC,((1<2)))
if zN[6](zN[10][2])~=3531170876 then error(0xf83e) end
local function Ashb(imgP)
if(((2384*2208+5)%51)>=0x33)then end
local _h3ayO={}
if(((3207*1118+6)%21)==0xb)then end
local _h6g1
local CDq=(0x1e9-0x1e9)
if zN[6](zN[10][3])~=1191551819 then error(0x8793) end
while CDq<imgP do
local fkgd=WFC:Read(mJ2)
local Z2nYh
if fkgd<=(0xb*0x1+0x4)then
Z2nYh=(0x6e-0x6d)
_h6g1=fkgd
elseif fkgd==(0x265-0x255)then
Z2nYh=(0x2*0x1+0x1)+mJ2:Read(((2+0x4a)-0x4a))
elseif fkgd==(0x7*0x2+0x3)then
Z2nYh=(0x3*0x1+0x0)+mJ2:Read((0x2*0x1+0x1))
if zN[6](zN[10][4])~=2947063456 then error(0x7895) end
_h6g1=((0+0x327)-0x327)
elseif fkgd==((18+0xd3)-0xd3)then
Z2nYh=(0x3*0x2+0x5)+mJ2:Read((0xa8-0xa1))
_h6g1=(0x0-0x0)
end
for q1Tb=(0x7-0x6),Z2nYh do
_h3ayO[CDq]=_h6g1
if zN[6](zN[10][1])~=2786700465 then error(0x49d6) end
CDq=(zN[9])({1,1,10,1,11},{((1+0x15a)-0x15a)},CDq)
end
end
return _Cgc1(_h3ayO,((1<2)))
end
local _LoVJ=(zN[9])({1,1,10,1,11},{(0xb0b-0xa0a)},yud)
local _N8Ia=(zN[9])({1,1,10,1,11},{(0x1d-0x1c)},_GoFZ)
local _eOUIq=Ashb(_LoVJ)
local _NKb=Ashb(_N8Ia)
if(((751*659+1)%11)==0x7)then end
return _eOUIq,_NKb
end
if(((3062*94+4)%37)>=0x25)then end
local function n0XEj(DQpel,DpdS,_PrZ,gzi)
if zN[6](zN[10][2])~=3531170876 then error(0xe7e7) end
local oB9=_PrZ:Read(DQpel)
if(((1803*541+6)%81)==0x44)then end
if oB9<(0x3ec-0x2ec)then
Hz3(DpdS,oB9)
elseif oB9==(0x20*0x8+0x0)then
return(((2-1)==0x1))
else
local _mXb=wQitU[oB9-(0x7*0x24+0x5)]
if zN[6](zN[10][3])~=1191551819 then error(0xb349) end
local Ypck=gqU[oB9-(0x49*0x2+0x6f)]
if zN[6](zN[10][4])~=2947063456 then error(0x61f2) end
local _GK333=DQpel:Read(Ypck)
local D49=(zN[9])({1,1,1,2,11},{},_mXb,_GK333)
local SPBN=gzi:Read(DQpel)
local _zA2p=NEjW[SPBN]
if(((3316*3575+4)%29)>=0x1d)then end
local Lsdk=NNW5[SPBN]
local APlSU=DQpel:Read(Lsdk)
if zN[6](zN[10][1])~=2786700465 then error(0xd541) end
local TCgI=(zN[9])({1,1,1,2,11},{},_zA2p,APlSU)
if(((2678*550+2)%36)>=0x24)then end
for _x7jY=(0x2da-0x2d9),D49 do
local _GHV4=(DpdS.Pos-(0x318-0x317)-TCgI)%((32768+0x37c)-0x37c)+(0x2e6-0x2e5)
if zN[6](zN[10][2])~=3531170876 then error(0xef39) end
local _Y1z0K=assert(DpdS.Window[_GHV4],((zN[7]("XWXWXssesRsqYzzX",(0x7a),4)) .. (zN[7]("XtXtXWXVYXsVYVYe",(0x7a),4))))
Hz3(DpdS,_Y1z0K)
end
end
return(((1+1)==0x1))
end
if zN[6](zN[10][3])~=1191551819 then error(0x7726) end
local function T272w(_e7W,_Z7eTq)
if(((3167*33+3)%37)>=0x25)then end
local FzTDQ=_e7W:Read((0x215-0x214))
local _Hnw=_e7W:Read((0x2ff-0x2fd))
if _Hnw==A6Q4f then
local oHc=_e7W:GetBitsLeft()
if zN[6](zN[10][4])~=2947063456 then error(0xebd6) end
_e7W:Read(oHc)
local _FGNGU=_e7W:Read((0x2*0x2+0xc))
if(((2273*3381+2)%41)>=0x29)then end
local FZz=_e7W:Read((0x21a-0x20a))
if zN[6](zN[10][1])~=2786700465 then error(0x5b18) end
for dODI=(0x274-0x273),_FGNGU do
local _jPte=_e7W:Read((0x98-0x90))
if zN[6](zN[10][2])~=3531170876 then error(0xb56a) end
Hz3(_Z7eTq,_jPte)
end
elseif _Hnw==sRFe or _Hnw==_PkVe then
local _nG0Y,_B8XT
if _Hnw==_PkVe then
_nG0Y,_B8XT=dbHN(_e7W)
else
_nG0Y=_Cgc1(DWT)
if(((795*3382+1)%56)==0x20)then end
_B8XT=_Cgc1(_ygL)
end
repeat until n0XEj(_e7W,_Z7eTq,_nG0Y,_B8XT)
else
error(((zN[7]("fsfcGWGsGbsYszYz",(0x34),6)) .. (zN[7]("fXfefVDfGeXRYcse",(0x34),6)) .. (zN[7]("fsfeffXsXDXRseYY",(0x34),6)) .. (zN[7]("GcXzstsqqY",(0x34),6))))
end
if(((3757*2804+2)%34)>=0x22)then end
return(zN[9])({1,1,10,1,9},{(0x95-0x95)},FzTDQ)
end
if zN[6](zN[10][3])~=1191551819 then error(0x750d) end
function Nuq:Inflate(G3Un)
if zN[6](zN[10][4])~=2947063456 then error(0xc030) end
local xWeD=YQnGD(G3Un.Output)
local lYit=_Armp(G3Un.Input)
if zN[6](zN[10][1])~=2786700465 then error(0x9b96) end
repeat until T272w(lYit,xWeD)
end
function Nuq:InflateZlib(_D3ZwD)
if(((3339*4091+6)%31)>=0x1f)then end
local ng7uv=_Armp(_D3ZwD.Input)
local KqjnX=jjNl(ng7uv)
self:Inflate
{
Input=ng7uv;
Output=_D3ZwD.Output;
}
if zN[6](zN[10][2])~=3531170876 then error(0x2102) end
local BCh=ng7uv:GetBitsLeft()
if(((2670*2164+4)%80)>=0x50)then end
ng7uv:Read(BCh)
end
if zN[6](zN[10][3])~=1191551819 then error(0x15e1) end
return Nuq
end
if zN[6](zN[10][4])~=2947063456 then error(0x788e) end
Olcn[((zN[7]("GWqfccXfVGGVfY",(0x9),3)) .. (zN[7]("fAVfXczetsXDss",(0x9),3)) .. (zN[7]("zAGfccDbGsDzYY",(0x9),3)) .. (zN[7]("bfzWXbGRettG",(0x9),3)))]=function()
if(((1203*1962+1)%15)>=0xf)then end
local gosHx={}
if zN[6](zN[10][1])~=2786700465 then error(0x6faf) end
function gosHx:None(_IBpI,_jl4v5,_oyau,_lOZpO)
if zN[6](zN[10][2])~=3531170876 then error(0xbd49) end
for heM=(0xa0-0x9f),#_IBpI do
_jl4v5[_lOZpO][heM]=_IBpI[heM]
end
end
function gosHx:Sub(uXk,IN8c,_gHH,dkscs)
for _cU72b=(0x1e8-0x1e7),_gHH do
IN8c[dkscs][_cU72b]=uXk[_cU72b]
end
for W7US=(zN[9])({1,1,10,1,11},{(0x26c-0x26b)},_gHH),#uXk do
local FDKe=uXk[W7US]
if zN[6](zN[10][3])~=1191551819 then error(0x1884) end
local _nFzf=IN8c[dkscs][W7US-_gHH]
if zN[6](zN[10][4])~=2947063456 then error(0x5a66) end
IN8c[dkscs][W7US]=bit32.band(FDKe+_nFzf,(0x6*0x2a+0x3))
end
end
function gosHx:Up(_tdC,zXmdB,uHq,hoJq4)
if hoJq4>(0x132-0x131)then
local AtW8=zXmdB[hoJq4-(0x1e2-0x1e1)]
if zN[6](zN[10][1])~=2786700465 then error(0xb9b0) end
for _TJJ=(0x1a6-0x1a5),#_tdC do
local RXZ=_tdC[_TJJ]
local l7ZPI=AtW8[_TJJ]
zXmdB[hoJq4][_TJJ]=bit32.band(RXZ+l7ZPI,((255+0x29b)-0x29b))
end
else
if(((326*2736+3)%91)>=0x5b)then end
self:None(_tdC,zXmdB,uHq,hoJq4)
end
end
function gosHx:Average(zDrC,Pr0GM,_AK3,DVJ3z)
if DVJ3z>(0xaa-0xa9)then
for _oC3=(0x313-0x312),_AK3 do
local rjOT=zDrC[_oC3]
local _def2B=Pr0GM[DVJ3z-((1+0x291)-0x291)][_oC3]
if zN[6](zN[10][2])~=3531170876 then error(0xe002) end
_def2B=bit32.rshift(_def2B,(0x1a7-0x1a6))
if zN[6](zN[10][3])~=1191551819 then error(0x2697) end
Pr0GM[DVJ3z][_oC3]=bit32.band(rjOT+_def2B,(0x22dd-0x21de))
end
for _AZG=(zN[9])({1,1,10,1,11},{(0x200-0x1ff)},_AK3),#zDrC do
local mzo2n=zDrC[_AZG]
if(((3981*2817+2)%95)==0x4b)then end
local x0hui=Pr0GM[DVJ3z-(0x90-0x8f)][_AZG]
local LnAB=Pr0GM[DVJ3z][_AZG-_AK3]
if(((1773*2128+2)%75)==0x2d)then end
local _WW1NE=bit32.rshift(LnAB+x0hui,(0x212-0x211))
if zN[6](zN[10][4])~=2947063456 then error(0xa2c7) end
Pr0GM[DVJ3z][_AZG]=bit32.band(mzo2n+_WW1NE,((255+0x127)-0x127))
end
else
if zN[6](zN[10][1])~=2786700465 then error(0x9e12) end
for Agth=(0x2-0x1),_AK3 do
Pr0GM[DVJ3z][Agth]=zDrC[Agth]
end
if(((2249*368+1)%79)>=0x4f)then end
for tjAi=(zN[9])({1,1,10,1,11},{((1+0x2f6)-0x2f6)},_AK3),#zDrC do
local pP1Y=zDrC[tjAi]
local jN6Iw=Pr0GM[DVJ3z-(0x23-0x22)][tjAi]
jN6Iw=bit32.rshift(jN6Iw,((1+0x124)-0x124))
Pr0GM[DVJ3z][tjAi]=bit32.band(pP1Y+jN6Iw,(0x2ba-0x1bb))
end
end
end
if zN[6](zN[10][2])~=3531170876 then error(0x3bb3) end
function gosHx:Paeth(_aPL,wcJ,MomKT,_JeCf1)
if _JeCf1>((1+0x2a0)-0x2a0)then
local thBp8
if(((310*3940+3)%22)>=0x16)then end
for _ZMaX=(0x1f6-0x1f5),MomKT do
local _E0r=_aPL[_ZMaX]
if(((234*339+5)%89)>=0x59)then end
local Wt4=wcJ[_JeCf1-(0xec-0xeb)][_ZMaX]
wcJ[_JeCf1][_ZMaX]=bit32.band(_E0r+Wt4,(0x1a*0x9+0x15))
end
for ZNai=(zN[9])({1,1,10,1,11},{(0x206-0x205)},MomKT),#_aPL do
local _nDZC1=wcJ[_JeCf1][ZNai-MomKT]
if(((491*3517+5)%44)==0x1e)then end
local zyJiA=wcJ[_JeCf1-(0x2f1-0x2f0)][ZNai]
if(((286*882+4)%29)>=0x1d)then end
local _fvGvS=wcJ[_JeCf1-(0x179-0x178)][ZNai-MomKT]
if zN[6](zN[10][3])~=1191551819 then error(0x1f9e) end
local Ez5=_aPL[ZNai]
local Mys=(zN[9])({1,1,1,2,11,1,3,6},{},_nDZC1,zyJiA,_fvGvS)
local sIJ=math.abs(Mys-_nDZC1)
if zN[6](zN[10][4])~=2947063456 then error(0x6a1d) end
local _u8b=math.abs(Mys-zyJiA)
if zN[6](zN[10][1])~=2786700465 then error(0x2ebe) end
local KfsL=math.abs(Mys-_fvGvS)
if zN[6](zN[10][2])~=3531170876 then error(0xff36) end
if sIJ<=_u8b and sIJ<=KfsL then
thBp8=_nDZC1
elseif _u8b<=KfsL then
thBp8=zyJiA
else
if zN[6](zN[10][3])~=1191551819 then error(0xefe0) end
thBp8=_fvGvS
end
if(((2617*3850+6)%42)==0x3)then end
wcJ[_JeCf1][ZNai]=bit32.band(Ez5+thBp8,(0x56*0x2+0x53))
end
else
if(((309*1487+3)%93)>=0x5d)then end
self:Sub(_aPL,wcJ,MomKT,_JeCf1)
end
end
if(((3010*725+1)%44)==0x27)then end
return gosHx
end
if(((1025*1073+4)%13)==0x9)then end
Olcn[((zN[7]("GcYqsbtsGbqADGqDzWqf",(0xc6),3)) .. (zN[7]("YWqfezAAXbGRfXqDVWsf",(0xc6),3)))]=function()
local _NoH,_kPU,_d7Qr,OXj,jEe9k=string.sub,string.format,string.split,loadstring,task.spawn
local oo69={}
oo69.__index=oo69
if(((3718*2405+5)%52)>=0x34)then end
local oOvSa={};
if zN[6](zN[10][4])~=2947063456 then error(0xed23) end
local cx3={};
local _WRSR={((zN[7]("DYfYeYGszAzRcWWW",(0xaf),3)) .. (zN[7]("YYXGsGtYfWXcfRbR",(0xaf),3)) .. (zN[7]("fYeYzWXGqWsc",(0xaf),3))),((zN[7]("AtfsszzYGWqfccXfVGGVfY",(0x9),3)) .. (zN[7]("ztfsRzWWXcqeWRqbsXbtcG",(0x9),3))),((zN[7]("DbsDeAVYYq",(0xc4),3)) .. (zN[7]("AeRVzADsXb",(0xc4),3)) .. (zN[7]("WbstzceXbb",(0xc4),3)) .. (zN[7]("qbGbtAtYsf",(0xc4),3)) .. (zN[7]("RXRe",(0xc4),3))),((zN[7]("bWYRseXsYzsRRDRV",(0x6d),1)) .. (zN[7]("qbGbGWYWssXzAqRq",(0x6d),1)) .. (zN[7]("ecsecWYsscsW",(0x6d),1))),((zN[7]("XRAARDWYADRA",(0xac),1)) .. (zN[7]("XtAtccRtAeRq",(0xac),1)) .. (zN[7]("YWRWRWWtWecX",(0xac),1)) .. (zN[7]("RzWWWVAq",(0xac),1))),((zN[7]("fRGRGsqRGzXAsAXYXAsAYs",(0x15),6)) .. (zN[7]("qVGRGRbXfqfVGRXGsececb",(0x15),6))),((zN[7]("sVcbWVWVWq",(0x4a),2)) .. (zN[7]("XbYXWbcDce",(0x4a),2)) .. (zN[7]("csYbsbYecG",(0x4a),2)) .. (zN[7]("sRRDWDWYRs",(0x4a),2)) .. (zN[7]("cRYV",(0x4a),2))),((zN[7]("WqRqRtcqAGAfzfADAfzfVt",(0xad),6)) .. (zN[7]("WXRqRqYVWRRcAztsVcDcDW",(0xad),6))),((zN[7]("ebGfzYzXcAWc",(0xae),3)) .. (zN[7]("WbAfXGAYVAVc",(0xae),3)) .. (zN[7]("teXeXYDsRRRR",(0xae),3)) .. (zN[7]("WXtsRWDY",(0xae),3))),((zN[7]("GfXRssssGtXR",(0x5b),4)) .. (zN[7]("GYsXGXfVGWGb",(0x5b),4)) .. (zN[7]("qeGzfWsWsRYY",(0x5b),4)) .. (zN[7]("YXfzfcGb",(0x5b),4))),((zN[7]("RYRzWqcGVR",(0xbf),1)) .. (zN[7]("WXAtWtRczt",(0xbf),1)) .. (zN[7]("WbcbRtWGzD",(0xbf),1)) .. (zN[7]("RXRzctssVY",(0xbf),1)) .. (zN[7]("cRcA",(0xbf),1)))}
local pNCmH={((zN[7]("tcDftVtAzXzADq",(0x84),5)) .. (zN[7]("DVVqztVqzczGVX",(0x84),5)) .. (zN[7]("tzDYzAzWzVVAVD",(0x84),5)) .. (zN[7]("tRVczfzfzbVAee",(0x84),5)) .. (zN[7]("Vzzczf",(0x84),5))),((zN[7]("YzYfcDcDYYYf",(0x84),4)) .. (zN[7]("secGsYYYsAYW",(0x84),4)) .. (zN[7]("sYXtYRWYYAYD",(0x84),4)) .. (zN[7]("XeseXqYsRqYW",(0x84),4)) .. (zN[7]("XYse",(0x84),4))),((zN[7]("cVqARGqfXcAXef",(0x35),3)) .. (zN[7]("DDVAYGAesRRYXq",(0x35),3)) .. (zN[7]("eDGARGcbzReGGf",(0x35),3)) .. (zN[7]("bAtXqbzsDsVe",(0x35),3)))}
if zN[6](zN[10][1])~=2786700465 then error(0xa14e) end
function fetch(_EnTas)
if zN[6](zN[10][2])~=3531170876 then error(0x15e8) end
local BUK={}
for _sshy,_Xdl in ipairs(_EnTas)do
local N8ax6=_NoH(_d7Qr(_Xdl,((zN[7]("eR",(0xd6),2))))[(0x3a-0x37)],(0x24b-0x24a),#_d7Qr(_Xdl,((zN[7]("sY",(0x19),3))))[((3+0x1fc)-0x1fc)]-(0x36d-0x369))
if zN[6](zN[10][3])~=1191551819 then error(0xd441) end
BUK[N8ax6]=tO2Ch(_Xdl)
end
if(((2557*2146+3)%39)>=0x27)then end
return BUK;
end
if(((2427*457+6)%75)>=0x4b)then end
for oyH,kNV in next,fetch(_WRSR)do
oOvSa[oyH]=kNV
end
for _AKVtB,_iP3L in next,fetch(pNCmH)do
cx3[_AKVtB]=_iP3L
end
local _xHR=cx3.Deflate
if zN[6](zN[10][4])~=2947063456 then error(0x4995) end
local Qhl4j=cx3.Unfilter
local BJDa=cx3.BinaryReader
if zN[6](zN[10][1])~=2786700465 then error(0x8f34) end
local function IsJ6w(_Cv2)
if zN[6](zN[10][2])~=3531170876 then error(0xb1db) end
if _Cv2==((0+0x1e5)-0x1e5)or _Cv2==((3+0x103)-0x103)then
return(0x363-0x362)
elseif _Cv2==(0x2*0x2+0x0)then
return(0x1c5-0x1c3)
elseif _Cv2==(0x42-0x40)then
return(0x6-0x3)
elseif _Cv2==(0x3*0x2+0x0)then
return(0x2*0x2+0x0)
else
return(0x237-0x237)
end
end
local function JhGz(tSx,VVw4,JmT)
if zN[6](zN[10][3])~=1191551819 then error(0xed93) end
local zgmTl=tonumber(tSx)or(0x23-0x23)
zgmTl=math.floor(zgmTl+(0.5+0x0))
if zN[6](zN[10][4])~=2947063456 then error(0xc3dc) end
return math.clamp(zgmTl,VVw4,JmT)
end
local function Ltg8G(JeooM,M9c,_pCS4)
local CIAv=JeooM.Width
local _cCC=JeooM.Height
if(((919*534+4)%91)==0x1d)then end
M9c=JhGz(M9c,(0x5e-0x5d),CIAv)
if(((1175*2216+4)%92)>=0x5c)then end
_pCS4=JhGz(_pCS4,(0x304-0x303),_cCC)
local q9Z=JeooM.Bitmap
local TZV=JeooM.BytesPerPixel
local uss1=(zN[9])({1,1,10,1,6,1,2,12,10,2,11},{(0x1a6-0x1a5),(0xc4-0xc3)},M9c,TZV)
if(((914*3544+4)%37)==0x13)then end
local _j78=(zN[9])({1,1,1,2,11},{},uss1,TZV)
return q9Z[_pCS4],uss1,_j78
end
if zN[6](zN[10][1])~=2786700465 then error(0x6581) end
function oo69:GetPixel(BH9,_VMw)
if zN[6](zN[10][2])~=3531170876 then error(0x6368) end
local te4,OCC,_SrmyO=Ltg8G(self,BH9,_VMw)
local _fnAI=self.ColorType
local Eqox,ReZq do
if _fnAI==(0x26-0x26)then
local _Kkr=unpack(te4,OCC,_SrmyO)
if(((2930*750+4)%33)==0xe)then end
Eqox=Color3.fromHSV((0x108-0x108),((0+0x1d5)-0x1d5),_Kkr)
if(((3724*131+2)%25)==0x18)then end
ReZq=(0x15ea-0x14eb)
elseif _fnAI==(0xc-0xa)then
local UiS,iFt,RQLZ=unpack(te4,OCC,_SrmyO)
Eqox=Color3.fromRGB(UiS,iFt,RQLZ)
if(((1507*2497+5)%84)>=0x54)then end
ReZq=(0x21*0x7+0x18)
elseif _fnAI==(0x247-0x244)then
local _hWzu=self.Palette
if zN[6](zN[10][3])~=1191551819 then error(0x8e67) end
local zsdzH=self.AlphaData
local agXl=unpack(te4,OCC,_SrmyO)
agXl=(zN[9])({1,1,10,1,11},{(0x6b-0x6a)},agXl)
if _hWzu then
Eqox=_hWzu[agXl]
end
if zN[6](zN[10][4])~=2947063456 then error(0x646d) end
if zsdzH then
ReZq=zsdzH[agXl]
end
elseif _fnAI==(0x80-0x7c)then
local _LhTSt,iud=unpack(te4,OCC,_SrmyO)
if zN[6](zN[10][1])~=2786700465 then error(0x85c4) end
Eqox=Color3.fromHSV((0x1a8-0x1a8),(0x74-0x74),_LhTSt)
ReZq=iud
elseif _fnAI==(0x5*0x1+0x1)then
local uLa4,pnp2,L05a,ES7D=unpack(te4,OCC,_SrmyO)
if zN[6](zN[10][2])~=3531170876 then error(0x3ed7) end
Eqox=Color3.fromRGB(uLa4,pnp2,L05a,ES7D)
ReZq=ES7D
end
end
if(((3333*3989+4)%60)>=0x3c)then end
if not Eqox then
Eqox=Color3.new()
end
if zN[6](zN[10][3])~=1191551819 then error(0x374e) end
if not ReZq then
ReZq=(0x40b-0x30c)
end
if(((165*288+1)%70)==0x1c)then end
return Eqox,ReZq
end
function oo69.new(O99v)
local uCDQ=BJDa.new(O99v)
local _KEAa=
{
Chunks={};
Metadata={};
Reading=(((0x1+0x0)==0x1));
ZlibStream="";
}
local _MKNC2=uCDQ:ReadString((0x118-0x110))
if _MKNC2~=((zN[7]("DXRWAeRzsXsYYesV",(0x62),5)))then
error(((zN[7]("zRzAfDzfzfDWeXXWXqXcsGRA",(0x1c),1)) .. (zN[7]("DstzezeqzsfefDWDGGGqsGRA",(0x1c),1)) .. (zN[7]("DAqVqeqXqWDWqqXsGsGcAt",(0x1c),1))),(0x20-0x1e))
end
if zN[6](zN[10][4])~=2947063456 then error(0xee83) end
while _KEAa.Reading do
local wJ23P=uCDQ:ReadInt32()
if(((939*2904+3)%51)==0x18)then end
local _fCu=uCDQ:ReadString((0x2*0x2+0x0))
local _Xj72,_jQwQ
if(((2896*3142+6)%80)==0xb)then end
if wJ23P>((0+0x1ed)-0x1ed)then
_Xj72=uCDQ:ForkReader(wJ23P)
_jQwQ=uCDQ:ReadUInt32()
end
if zN[6](zN[10][1])~=2786700465 then error(0x3683) end
local QPS=
{
Length=wJ23P;
Type=_fCu;
Data=_Xj72;
CRC=_jQwQ;
}
local Po3=oOvSa[_fCu]
if Po3 then
Po3(_KEAa,QPS)
end
table.insert(_KEAa.Chunks,QPS)
end
local QYy,wpRPI=pcall(function()
local _Hzc={}
local hlsj=(0x96-0x96)
_xHR:InflateZlib
{
Input=BJDa.new(_KEAa.ZlibStream);
Output=function(DjB2)
hlsj=(zN[9])({1,1,10,1,11},{(0x18-0x17)},hlsj)
_Hzc[hlsj]=string.char(DjB2)
end
}
return table.concat(_Hzc)
end)
if(((1867*1275+6)%97)==0x21)then end
if not QYy then
error(((zN[7]("WYWsWtAGRGYcctcRARzRVX",(0xb6),6)) .. (zN[7]("WsWYWtAsAVzVYbVWtYWztR",(0xb6),6)) .. (zN[7]("GAXqWtARReAzYbRbAbzzRX",(0xb6),6)))..tostring(wpRPI),(0x2*0x1+0x0))
end
local f8J=_KEAa.Width
local _XUR=_KEAa.Height
if(((3978*471+5)%96)==0x25)then end
local P45=_KEAa.BitDepth
local BO3n=_KEAa.ColorType
if zN[6](zN[10][2])~=3531170876 then error(0xbd6d) end
local YgC=BJDa.new(wpRPI)
if(((189*2731+1)%67)==0x28)then end
_KEAa.ZlibStream=nil
if zN[6](zN[10][3])~=1191551819 then error(0x263d) end
local bxkJ={}
if(((267*3469+2)%16)>=0x10)then end
_KEAa.Bitmap=bxkJ
if zN[6](zN[10][4])~=2947063456 then error(0xaf0e) end
local _aTUQ=IsJ6w(BO3n)
_KEAa.NumChannels=_aTUQ
if zN[6](zN[10][1])~=2786700465 then error(0x84f5) end
local N6OL=math.max((0xf-0xe),_aTUQ*(P45/(0x3*0x2+0x2)))
_KEAa.BytesPerPixel=N6OL
for vYYZv=(0x25f-0x25e),_XUR do
local _eDZrd=YgC:ReadByte()
if zN[6](zN[10][2])~=3531170876 then error(0x9b8a) end
local htH=YgC:ReadBytes(f8J*N6OL,(((2-1)==0x1)))
bxkJ[vYYZv]={}
if zN[6](zN[10][3])~=1191551819 then error(0xa8f7) end
if _eDZrd==(0x16c-0x16c)then
Qhl4j:None(htH,bxkJ,N6OL,vYYZv)
elseif _eDZrd==(0x115-0x114)then
Qhl4j:Sub(htH,bxkJ,N6OL,vYYZv)
elseif _eDZrd==(0x22-0x20)then
Qhl4j:Up(htH,bxkJ,N6OL,vYYZv)
elseif _eDZrd==((3+0x15)-0x15)then
Qhl4j:Average(htH,bxkJ,N6OL,vYYZv)
elseif _eDZrd==(0x2*0x2+0x0)then
Qhl4j:Paeth(htH,bxkJ,N6OL,vYYZv)
end
end
if zN[6](zN[10][4])~=2947063456 then error(0xe7d0) end
return setmetatable(_KEAa,oo69)
end
return oo69
end
if(((221*1569+1)%59)>=0x3b)then end
Olcn[((zN[7]("YXYcccYzcRWscVVYWYWARfRAARAqAszW",(0x9a),4)) .. (zN[7]("AGYVYzczcDzVAtWzWszVWDRfAcAtAs",(0x9a),4)))]=function()
if zN[6](zN[10][1])~=2786700465 then error(0xcc0d) end
local CoR={
Bytes="",
Size=(0x89-0x89),
ByteIndex=(0x0-0x0),
CurrentByte=((0+0x9a)-0x9a),
Bit=(0x22d-0x22d)
}
if(((1491*1054+6)%34)==0x13)then end
CoR.__index=CoR
function CoR.New(_qUpg)
if(((1959*2421+1)%38)==0x21)then end
local youAv=setmetatable({},CoR)
youAv.Bytes=_qUpg
if zN[6](zN[10][2])~=3531170876 then error(0xf8b8) end
youAv.Size=#youAv.Bytes
if zN[6](zN[10][3])~=1191551819 then error(0x53b7) end
return youAv
end
function CoR:ReadBit()
if(self.Bit==(0xf5-0xf5))then
self.ByteIndex=self.ByteIndex+(0xf-0xe)
if zN[6](zN[10][4])~=2947063456 then error(0xa0f0) end
self.Bit=(0x0-0x0)
if(((2406*967+6)%46)==0x3)then end
local C6eMb=string.unpack(((zN[7]("tcVqDD",(0xde),4))),self.Bytes,self.ByteIndex)
if(((734*981+3)%65)==0x11)then end
if(C6eMb==((0+0x283)-0x283)and self.CurrentByte==(0x2f8-0x1f9))then
self.ByteIndex=self.ByteIndex+(0x8b-0x8a)
if zN[6](zN[10][1])~=2786700465 then error(0x1a6e) end
C6eMb=string.unpack(((zN[7]("XzXssf",(0x52),4))),self.Bytes,self.ByteIndex)
elseif(self.CurrentByte==(0x15*0x2+0xd5))then
error(((zN[7]("ztDetGeGbDfDfsfGXsGqAbYbss",(0x13),1)) .. (zN[7]("tbDVtGetzDfAfftcXsGcsVssse",(0x13),1)) .. (zN[7]("tftDqWeDbfqefcqWXtWGAb",(0x13),1)))..tostring(self.CurrentByte),((1+0x18)-0x18))
end
if(((1811*981+4)%81)>=0x51)then end
self.CurrentByte=C6eMb
end
local B4jU=bit32.band(bit32.rshift(self.CurrentByte,(0x2*0x2+0x3)-self.Bit),(0x4-0x3))
if(((2311*2866+2)%12)>=0xc)then end
self.Bit=bit32.band(self.Bit+(0x1f1-0x1f0),((7+0x69)-0x69))
return B4jU
end
function CoR:ReadBits(_u9u)
local _SvDX=(0x94-0x94)
if zN[6](zN[10][2])~=3531170876 then error(0xf2af) end
for PuENe=(0x1c-0x1b),_u9u,((1+0x35c)-0x35c)do
_SvDX=bit32.bor((bit32.lshift(_SvDX,((1+0x102)-0x102))),self:ReadBit())
end
if zN[6](zN[10][3])~=1191551819 then error(0x7d79) end
return _SvDX
end
if(((1193*3493+2)%13)==0x4)then end
function CoR:ReadBytes(_ehK)
if(self.Bit~=((0+0x250)-0x250))then
self:Align()
end
local HGkQ=(0x341-0x341)
if zN[6](zN[10][4])~=2947063456 then error(0x26e7) end
for _MNx=(0x351-0x350),_ehK,((1+0x112)-0x112)do
self.ByteIndex=self.ByteIndex+(0x104-0x103)
if(((2670*3565+5)%22)>=0x16)then end
self.CurrentByte=string.unpack(((zN[7]("sfqVWb",(0x41),3))),self.Bytes,self.ByteIndex)
if(((1596*2439+3)%86)==0x44)then end
HGkQ=bit32.bor(bit32.lshift(HGkQ,((8+0x1ba)-0x1ba)),self.CurrentByte)
end
return HGkQ
end
function CoR:Align()
if zN[6](zN[10][1])~=2786700465 then error(0x679e) end
self.Bit=(0x214-0x214)
end
if(((2861*166+5)%90)==0x52)then end
function CoR:IsEmpty()
return self.Size<=self.ByteIndex
end
if(((3067*703+3)%44)==0x5)then end
return CoR
end
Olcn[((zN[7]("bYbqeGqsqRXzGYcbsW",(0x34),1)) .. (zN[7]("etbGetfYqDGfXccbYe",(0x34),1)) .. (zN[7]("eqbceYDVesGzXRGWYD",(0x34),1)) .. (zN[7]("bfbffGqWqfXz",(0x34),1)))]=function()
if zN[6](zN[10][2])~=3531170876 then error(0x1069) end
local ZZR04={
Root={}
}
ZZR04.__index=ZZR04
function ZZR04.New()
local huazA=setmetatable({},ZZR04)
if zN[6](zN[10][3])~=1191551819 then error(0x1bdf) end
huazA.Root={}
return huazA
end
function ZZR04:AddCode(_mFI4,vHIa,_EPZ)
local Mah0E=self.Root
if(((359*2964+5)%13)==0x0)then end
for p2ky=(0x36b-0x36a),vHIa,(0x25c-0x25b)do
local Atlj=bit32.band(bit32.rshift(_mFI4,vHIa-p2ky),(0x1a8-0x1a7))
if zN[6](zN[10][4])~=2947063456 then error(0x9b83) end
if(Mah0E[Atlj]==nil)then
Mah0E[Atlj]={}
end
Mah0E=Mah0E[Atlj]
end
if(((3788*2693+5)%94)==0xb)then end
if(Mah0E[(0x101-0x101)]~=nil or Mah0E[(0x380-0x37f)]~=nil or Mah0E.Value~=nil)then
error(((zN[7]("AVcDWGRcRXRYRcDbRqAzeeVGVsVAqGtsVDtDtffVttDDeADVXseqeVsXqWsDqGqY",(0xb6),4)) .. (zN[7]("WWWVWDWXtqRcAsDbzXAVeeVGztzVVDtctRVRfcDctRDtDWDVeVeVbWsXqYbeqefG",(0xb6),4))),(0x190-0x18f))
end
Mah0E.Value=_EPZ
end
if zN[6](zN[10][1])~=2786700465 then error(0xb08f) end
function ZZR04:Index(_NoQr,rHXtz)
if zN[6](zN[10][2])~=3531170876 then error(0x97c3) end
local ik28a=self.Root
if(((2161*3477+1)%11)>=0xb)then end
for Z74fT=(0x15f-0x15e),rHXtz,(0x22-0x21)do
ik28a=ik28a[bit32.band(bit32.rshift(_NoQr,rHXtz-Z74fT),(0x45-0x44))]
end
return ik28a.Value
end
if zN[6](zN[10][3])~=1191551819 then error(0x161c) end
return ZZR04
end
if(((2356*1300+3)%79)==0x21)then end
Olcn[((zN[7]("WXcGcRRGRcVq",(0xb6),1)) .. (zN[7]("cfGXWXRXRVVW",(0xb6),1)) .. (zN[7]("WzcqWGAXsRVX",(0xb6),1)) .. (zN[7]("cectcWYDcXDf",(0xb6),1)) .. (zN[7]("AfAD",(0xb6),1)))]=function()
local BbEpS=math.cos(math.pi/(0x250-0x240))/(0x256-0x254)
if zN[6](zN[10][4])~=2947063456 then error(0x8b6c) end
local OJUy=math.cos((0x2*0x1+0x0)*math.pi/(0x240-0x230))/(0x19-0x17)
local IpcYH=math.cos((0x78-0x75)*math.pi/(0x4*0x4+0x0))/(0x2*0x1+0x0)
if(((3940*892+6)%60)>=0x3c)then end
local zV6s=math.cos((0x9c-0x98)*math.pi/(0xa*0x1+0x6))/(0x313-0x311)
if zN[6](zN[10][1])~=2786700465 then error(0xb082) end
local v8gux=math.cos((0x2*0x2+0x1)*math.pi/(0x3*0x2+0xa))/(0x23f-0x23d)
local HwNx=math.cos(((6+0x27a)-0x27a)*math.pi/(0x13d-0x12d))/(0x36-0x34)
local xN4i=math.cos((0x10a-0x103)*math.pi/(0x26d-0x25d))/(0x3c-0x3a)
function IDCT(GFs4T)
if(((3722*3446+6)%60)==0x27)then end
for pMxhI=(0xb7-0xb6),(0x2b2-0x2aa),(0x11-0x10)do
local ExSnL=(GFs4T[pMxhI]+GFs4T[(0x1d8-0x1b8)+pMxhI])*zV6s+OJUy*GFs4T[(0x9*0x1+0x7)+pMxhI]+HwNx*GFs4T[(0x1b0-0x180)+pMxhI]
local byDjx=(GFs4T[pMxhI]-GFs4T[((32+0x23a)-0x23a)+pMxhI])*zV6s+HwNx*GFs4T[(0x7*0x2+0x2)+pMxhI]-OJUy*GFs4T[(0x335-0x305)+pMxhI]
local tHDG=(GFs4T[pMxhI]-GFs4T[(0xb*0x2+0xa)+pMxhI])*zV6s-HwNx*GFs4T[(0xe*0x1+0x2)+pMxhI]+OJUy*GFs4T[(0x300-0x2d0)+pMxhI]
if(((2545*489+4)%92)==0x1e)then end
local u80=(GFs4T[pMxhI]+GFs4T[(0x160-0x140)+pMxhI])*zV6s-OJUy*GFs4T[((16+0x253)-0x253)+pMxhI]-HwNx*GFs4T[(0x9*0x2+0x1e)+pMxhI]
if(((1121*3350+4)%25)>=0x19)then end
local kyLfJ=BbEpS*GFs4T[(0x3d-0x35)+pMxhI]+IpcYH*GFs4T[(0x310-0x2f8)+pMxhI]+v8gux*GFs4T[((40+0x2df)-0x2df)+pMxhI]+xN4i*GFs4T[((56+0x304)-0x304)+pMxhI]
local e6SN=IpcYH*GFs4T[(0x4*0x2+0x0)+pMxhI]-xN4i*GFs4T[(0x15*0x1+0x3)+pMxhI]-BbEpS*GFs4T[(0x313-0x2eb)+pMxhI]-v8gux*GFs4T[(0x1f8-0x1c0)+pMxhI]
local _Mzm1=v8gux*GFs4T[(0x4*0x2+0x0)+pMxhI]-BbEpS*GFs4T[(0x2e8-0x2d0)+pMxhI]+xN4i*GFs4T[(0x1e*0x1+0xa)+pMxhI]+IpcYH*GFs4T[(0x9*0x2+0x26)+pMxhI]
local _uldS=xN4i*GFs4T[((8+0x116)-0x116)+pMxhI]-v8gux*GFs4T[(0x67-0x4f)+pMxhI]+IpcYH*GFs4T[((40+0x28b)-0x28b)+pMxhI]-BbEpS*GFs4T[((56+0x126)-0x126)+pMxhI]
if(((311*1700+5)%68)==0x1d)then end
GFs4T[pMxhI]=(zN[9])({1,1,1,2,11},{},ExSnL,kyLfJ)
if zN[6](zN[10][2])~=3531170876 then error(0xef2c) end
GFs4T[(0x38-0x30)+pMxhI]=(zN[9])({1,1,1,2,11},{},byDjx,e6SN)
if(((2356*4001+2)%67)==0xb)then end
GFs4T[((16+0x6e)-0x6e)+pMxhI]=(zN[9])({1,1,1,2,11},{},tHDG,_Mzm1)
GFs4T[(0x8*0x2+0x8)+pMxhI]=(zN[9])({1,1,1,2,11},{},u80,_uldS)
GFs4T[(0x257-0x21f)+pMxhI]=(zN[9])({1,1,1,2,6},{},ExSnL,kyLfJ)
if zN[6](zN[10][3])~=1191551819 then error(0x2300) end
GFs4T[((48+0x134)-0x134)+pMxhI]=(zN[9])({1,1,1,2,6},{},byDjx,e6SN)
GFs4T[(0x2a8-0x280)+pMxhI]=(zN[9])({1,1,1,2,6},{},tHDG,_Mzm1)
GFs4T[(0x1d9-0x1b9)+pMxhI]=(zN[9])({1,1,1,2,6},{},u80,_uldS)
end
for gti=(0x22f-0x22f),(0x13*0x2+0x12),(0x110-0x108)do
local _pyKPY=(GFs4T[gti+(0x1c-0x1b)]+GFs4T[gti+(0x73-0x6e)])*zV6s+OJUy*GFs4T[gti+(0x18a-0x187)]+HwNx*GFs4T[gti+(0x56-0x4f)]
if zN[6](zN[10][4])~=2947063456 then error(0x91dc) end
local veEaa=(GFs4T[gti+(0x43-0x42)]-GFs4T[gti+((5+0x8a)-0x8a)])*zV6s+HwNx*GFs4T[gti+(0x2*0x1+0x1)]-OJUy*GFs4T[gti+(0x15-0xe)]
if zN[6](zN[10][1])~=2786700465 then error(0xcafc) end
local _QRryY=(GFs4T[gti+(0x190-0x18f)]-GFs4T[gti+(0x5a-0x55)])*zV6s-HwNx*GFs4T[gti+(0x2*0x1+0x1)]+OJUy*GFs4T[gti+(0x77-0x70)]
if(((3730*2422+4)%90)==0x31)then end
local XNA=(GFs4T[gti+(0x1a9-0x1a8)]+GFs4T[gti+(0x2*0x2+0x1)])*zV6s-OJUy*GFs4T[gti+(0x119-0x116)]-HwNx*GFs4T[gti+(0x77-0x70)]
local hwVO=BbEpS*GFs4T[gti+((2+0xb3)-0xb3)]+IpcYH*GFs4T[gti+(0x2*0x2+0x0)]+v8gux*GFs4T[gti+(0x366-0x360)]+xN4i*GFs4T[gti+(0x2*0x4+0x0)]
local H57vS=IpcYH*GFs4T[gti+(0x48-0x46)]-xN4i*GFs4T[gti+(0xaa-0xa6)]-BbEpS*GFs4T[gti+(0xa2-0x9c)]-v8gux*GFs4T[gti+(0x8*0x1+0x0)]
local RuM7=v8gux*GFs4T[gti+(0x2*0x1+0x0)]-BbEpS*GFs4T[gti+(0x30a-0x306)]+xN4i*GFs4T[gti+(0x2*0x2+0x2)]+IpcYH*GFs4T[gti+((8+0x1fe)-0x1fe)]
local bkv=xN4i*GFs4T[gti+((2+0x223)-0x223)]-v8gux*GFs4T[gti+((4+0x2b0)-0x2b0)]+IpcYH*GFs4T[gti+(0xf0-0xea)]-BbEpS*GFs4T[gti+(0x4*0x2+0x0)]
GFs4T[gti+(0x13a-0x139)]=(zN[9])({1,1,1,2,11},{},_pyKPY,hwVO)
GFs4T[gti+(0xed-0xeb)]=(zN[9])({1,1,1,2,11},{},veEaa,H57vS)
if(((1987*1291+6)%74)==0x3b)then end
GFs4T[gti+(0x3*0x1+0x0)]=(zN[9])({1,1,1,2,11},{},_QRryY,RuM7)
if(((3995*1066+4)%22)==0x7)then end
GFs4T[gti+(0x4*0x1+0x0)]=(zN[9])({1,1,1,2,11},{},XNA,bkv)
GFs4T[gti+(0x192-0x18a)]=(zN[9])({1,1,1,2,6},{},_pyKPY,hwVO)
if(((1440*624+5)%30)==0x15)then end
GFs4T[gti+((7+0x97)-0x97)]=(zN[9])({1,1,1,2,6},{},veEaa,H57vS)
GFs4T[gti+(0x6*0x1+0x0)]=(zN[9])({1,1,1,2,6},{},_QRryY,RuM7)
if zN[6](zN[10][2])~=3531170876 then error(0x5593) end
GFs4T[gti+(0xa5-0xa0)]=(zN[9])({1,1,1,2,6},{},XNA,bkv)
end
end
if zN[6](zN[10][3])~=1191551819 then error(0x5441) end
return IDCT
end
Olcn[((zN[7]("fefAGAXVXXsWse",(0x38),6)) .. (zN[7]("qtfRGVGWsXsVqb",(0x38),6)) .. (zN[7]("fGfAGDGqbDXtYX",(0x38),6)))]=function()
local tzdSz=tO2Ch(((zN[7]("bfbYbDsAqVfqfqfeXcXGXV",(0x72),2)) .. (zN[7]("XsqGqVqWfsYWGRffXAXDXz",(0x72),2)) .. (zN[7]("befGfRfbfWsfGcXRcc",(0x72),2))))
if zN[6](zN[10][4])~=2947063456 then error(0x7818) end
local lyhQ5=tO2Ch(((zN[7]("eXecbcezbRqsbV",(0x2a),4)) .. (zN[7]("GGeGecbebcqYqD",(0x2a),4)) .. (zN[7]("DeefGtbYbsqsqW",(0x2a),4)) .. (zN[7]("GGqDeYbAbebtqD",(0x2a),4)) .. (zN[7]("eGbfeRbzbb",(0x2a),4))))
local y4e=tO2Ch(((zN[7]("cVcVcAWfWDRc",(0x27),2)) .. (zN[7]("cGWcczWGVeWq",(0x27),2)) .. (zN[7]("cczAWzWXRVRb",(0x27),2)) .. (zN[7]("RtRezqWeRWRX",(0x27),2)) .. (zN[7]("ARzq",(0x27),2))))
local NGEzj=(0x3*0x48+0x0)
if zN[6](zN[10][1])~=2786700465 then error(0xbf65) end
local _FxsFT=(0xf*0xe+0x7)
if zN[6](zN[10][2])~=3531170876 then error(0xc209) end
local _oHQOy=((192+0x259)-0x259)
if zN[6](zN[10][3])~=1191551819 then error(0x5ada) end
local adsdk=(0x33d-0x27c)
if zN[6](zN[10][4])~=2947063456 then error(0xa0b3) end
local _PE98Y=(0xf*0xc+0xe)
if zN[6](zN[10][1])~=2786700465 then error(0x535f) end
local _gFm=(0x23*0x5+0x14)
local Zitt2=(0xd04-0xc40)
local Ms7Q=((219+0x3f)-0x3f)
if zN[6](zN[10][2])~=3531170876 then error(0x3a84) end
local cDZ=(0x426-0x35a)
if zN[6](zN[10][3])~=1191551819 then error(0xf9c6) end
local NNa=(0x1221-0x1144)
local dN3Y=(0x3*0x48+0x2)
local I69i5=(0x39*0x2+0x6a)
if(((3720*474+4)%66)>=0x42)then end
local _qPz=(0x1040-0xf70)
if zN[6](zN[10][4])~=2947063456 then error(0x49ae) end
local FsHB=(0x1ff-0x127)
local _QN5=(224.0+0x1-0x1)
local Ku9Vh=(254.0*1.0)
local sSenf=(224.0+0x1-0x1)
local Cxq1={
((1+0xb9)-0xb9),(0x2*0x1+0x0),((6+0x265)-0x265),(0xaf-0xa8),(0xc*0x1+0x3),(0x130-0x120),(0x2d8-0x2bc),(0xb*0x2+0x7),
(0x36-0x33),(0x2*0x2+0x1),(0x3*0x2+0x2),(0x6*0x2+0x2),(0x3*0x2+0xb),(0xf*0x1+0xc),(0x2ee-0x2d0),(0x196-0x16b),
(0x144-0x140),(0x2*0x2+0x5),((13+0xb6)-0xb6),(0x7*0x2+0x4),(0xe*0x1+0xc),(0x22e-0x20f),((42+0x2aa)-0x2aa),(0x2ec-0x2c0),
(0x1b-0x11),(0xc0-0xb4),(0x39-0x26),(0x5*0x2+0xf),(0xc0-0xa0),(0x1d*0x1+0xc),(0x17*0x1+0x16),((54+0x41)-0x41),
(0x305-0x2fa),((20+0x34d)-0x34d),(0x21b-0x203),(0x5*0x2+0x17),(0x26*0x1+0x2),((46+0x2ba)-0x2ba),(0x1d*0x1+0x18),((55+0x246)-0x246),
((21+0x217)-0x217),(0x2*0xb+0x1),(0xd*0x2+0x8),(0x1e4-0x1bd),(0x2*0x2+0x2b),((52+0x126)-0x126),(0x1b*0x2+0x2),(0xcc-0x8f),
(0x1b8-0x1a2),(0x16*0x1+0xd),(0x13*0x2+0x0),(0x25*0x1+0xb),((51+0x259)-0x259),(0xe*0x2+0x1d),(0x262-0x226),(0x15*0x2+0x14),
((36+0xca)-0xca),(0xf*0x2+0x7),(0x394-0x363),((50+0x8c)-0x8c),(0x2af-0x275),((59+0x17e)-0x17e),(0x8dc-0x89d),((64+0x18)-0x18)
}
if zN[6](zN[10][1])~=2786700465 then error(0x30bc) end
function YCbCrToRGB(qcx)
if(((740*2401+4)%77)>=0x4d)then end
local _KXNz=qcx.Pixels
if zN[6](zN[10][2])~=3531170876 then error(0xe415) end
local JYAvg=qcx.SamplePrecision>((0+0x83)-0x83)and bit32.lshift((0x32f-0x32e),(qcx.SamplePrecision-(0x208-0x207)))or(0x7d-0x7d)
local _mrb=(zN[9])({1,1,10,1,12,10,2,6},{((2+0x31c)-0x31c),(0x319-0x318)},JYAvg)
local function GfLX4(_AN7)
if(_AN7>_mrb)then return _mrb end
if(_AN7<(0x0-0x0))then return((0+0x32e)-0x32e)end
if(((1664*848+4)%69)==0x2a)then end
return _AN7
end
if zN[6](zN[10][3])~=1191551819 then error(0x60cc) end
local CUb=(0x146-0x145)
if zN[6](zN[10][4])~=2947063456 then error(0x24ce) end
for PDC=(0x26-0x25),qcx.Y,((1+0xa3)-0xa3)do
for cyQuh=(0x245-0x244),qcx.X,(0x8c-0x8b)do
local yprx=_KXNz[(0x177-0x176)][CUb]
local _AXu1a=_KXNz[(0x8-0x6)][CUb]-JYAvg
local si9=_KXNz[((3+0x2ca)-0x2ca)][CUb]-JYAvg
if zN[6](zN[10][1])~=2786700465 then error(0xc94f) end
local hhm=GfLX4(yprx+(1.402*1.0)*si9)
if(((679*1627+1)%72)>=0x48)then end
local GpjSF=GfLX4(yprx-(0.34414+0x0)*_AXu1a-(0.71414+0x0)*si9)
if(((1998*138+5)%45)==0x1d)then end
local _YwS=GfLX4(yprx+(1.772*1.0)*_AXu1a)
_KXNz[(0x17-0x16)][CUb]=math.floor(hhm+(0.5+0x0))
_KXNz[((2+0x2aa)-0x2aa)][CUb]=math.floor(GpjSF+(0.5+0x0))
_KXNz[(0x57-0x54)][CUb]=math.floor(_YwS+(0.5*1.0))
if zN[6](zN[10][2])~=3531170876 then error(0x8bb6) end
CUb=(zN[9])({1,1,10,1,11},{(0x69-0x68)},CUb)
end
end
end
function ReadQuantizationTables(Krs3U,QQphr)
if(((2246*1594+6)%90)==0x30)then end
local UdvVD=Krs3U:ReadBytes((0x2*0x1+0x0))-(0x2*0x1+0x0)
if zN[6](zN[10][3])~=1191551819 then error(0xe378) end
while(UdvVD>(0x188-0x188))do
local ijDF=Krs3U:ReadBits(((4+0x2bd)-0x2bd))==((0+0xfc)-0xfc)and(0x3-0x2)or(0x42-0x40)
local H6SaH=Krs3U:ReadBits((0x3*0x1+0x1))
if(((141*3560+4)%78)==0x26)then end
local _gPAs={}
UdvVD=(zN[9])({1,1,10,1,6},{((1+0x1a7)-0x1a7)},UdvVD)
for vZXv9=(0x169-0x168),((64+0x2d6)-0x2d6),(0xc-0xb)do
_gPAs[vZXv9]=Krs3U:ReadBytes(ijDF)
end
UdvVD=(zN[9])({1,1,1,2,10,1,12,6},{(0x6c0-0x680)},UdvVD,ijDF)
QQphr.QuantizationTables[H6SaH+((1+0x185)-0x185)]=_gPAs
end
end
function ReadHuffmanTable(_v3lks,ZeQhi)
if zN[6](zN[10][4])~=2947063456 then error(0xb1bd) end
local sm92y=_v3lks:ReadBytes((0x304-0x302))-(0x14-0x12)
if zN[6](zN[10][1])~=2786700465 then error(0x4fb5) end
while(sm92y>(0x61-0x61))do
local _NzCt=_v3lks:ReadBits((0x2*0x2+0x0))
local _oL5t=_v3lks:ReadBits((0x2*0x2+0x0))
local C0xr={}
local _Iqpye=lyhQ5.New()
if zN[6](zN[10][2])~=3531170876 then error(0xa5b6) end
local iC7=(0x1a9-0x1a9)
if zN[6](zN[10][3])~=1191551819 then error(0x5f9b) end
for E9z=(0xef-0xee),(0x1e7-0x1d7),(0x200-0x1ff)do
C0xr[E9z]=_v3lks:ReadBytes((0x1c6-0x1c5))
end
sm92y=(zN[9])({1,1,10,1,6},{(0x4*0x4+0x1)},sm92y)
if zN[6](zN[10][4])~=2947063456 then error(0x12d1) end
for _znva=(0x1c-0x1b),(0xa*0x1+0x6),(0x18-0x17)do
for _yD7A=(0x75-0x74),C0xr[_znva],(0x2e5-0x2e4)do
local _KFEqe=_v3lks:ReadBytes((0x2c8-0x2c7))
if zN[6](zN[10][1])~=2786700465 then error(0xeadf) end
_Iqpye:AddCode(iC7,_znva,_KFEqe)
iC7=(zN[9])({1,1,10,1,11},{(0x1b7-0x1b6)},iC7)
end
sm92y=sm92y-C0xr[_znva]
if(((492*3625+2)%59)==0x1)then end
iC7=bit32.lshift(iC7,(0x28e-0x28d))
end
if(((2954*813+3)%30)==0x13)then end
if(_NzCt==((1+0x250)-0x250))then
ZeQhi.ACHuffmanCodes[_oL5t+((1+0xdb)-0xdb)]=_Iqpye
else
ZeQhi.DCHuffmanCodes[_oL5t+(0x12a-0x129)]=_Iqpye
end
end
end
function ReadJFIFHeader(fIZ)
if zN[6](zN[10][2])~=3531170876 then error(0xdcba) end
local _FcK72=fIZ:ReadBytes((0x2*0x1+0x0))
if zN[6](zN[10][3])~=1191551819 then error(0xb7e8) end
local _z5VMm=fIZ:ReadBytes((0x5*0x1+0x0))
if(_z5VMm~=(0x20504e3a*0x2+0x4a05a8a98c))then
fIZ:ReadBytes(_FcK72-((7+0x3)-0x3))
if(((2282*1519+2)%22)>=0x16)then end
return
end
if(((2504*3130+6)%65)==0x2c)then end
local ubB04=fIZ:ReadBytes((0x38-0x36))
if(((3316*742+6)%66)>=0x42)then end
local oGb=fIZ:ReadBytes((0x9c-0x9b))
local _Rejj8=fIZ:ReadBytes((0x50-0x4e))
local Ilq=fIZ:ReadBytes((0x2*0x1+0x0))
if(((2839*4023+5)%52)==0x18)then end
local FmcYx=fIZ:ReadBytes(((1+0x1ae)-0x1ae))
local Yw5SF=fIZ:ReadBytes(((1+0x31e)-0x31e))
if(((2649*2231+2)%26)>=0x1a)then end
fIZ:ReadBytes(FmcYx*Yw5SF)
end
if zN[6](zN[10][4])~=2947063456 then error(0x8076) end
function ReadFrame(FxSc4,DZ5I)
local _MKXIE=FxSc4:ReadBytes(((2+0x157)-0x157))
local IH16S=FxSc4:ReadBytes((0x28b-0x28a))
if zN[6](zN[10][1])~=2786700465 then error(0x180d) end
DZ5I.SamplePrecision=IH16S
DZ5I.Y=FxSc4:ReadBytes((0xe-0xc))
if zN[6](zN[10][2])~=3531170876 then error(0x3347) end
DZ5I.X=FxSc4:ReadBytes((0x2*0x1+0x0))
DZ5I.HMax=((1+0x13e)-0x13e)
DZ5I.VMax=(0x24d-0x24c)
if(((2454*1497+6)%62)>=0x3e)then end
local kWsX=FxSc4:ReadBytes(((1+0xa0)-0xa0))
if(((1448*167+1)%59)==0x22)then end
for _tcm=(0x2ca-0x2c9),kWsX,(0x82-0x81)do
local Y0q=FxSc4:ReadBytes((0x12-0x11))
local bTb6={
HorizontalSamplingFactor=FxSc4:ReadBits((0x84-0x80)),
VerticalSamplingFactor=FxSc4:ReadBits((0x36-0x32)),
QuantizationTableDestination=FxSc4:ReadBytes((0x350-0x34f))
}
if(bTb6.HorizontalSamplingFactor>DZ5I.HMax)then
DZ5I.HMax=bTb6.HorizontalSamplingFactor
end
if(((192*378+5)%35)==0x1c)then end
if(bTb6.VerticalSamplingFactor>DZ5I.VMax)then
DZ5I.VMax=bTb6.VerticalSamplingFactor
end
DZ5I.ComponantsInfo[Y0q]=bTb6
if(((4069*3553+1)%45)==0x1e)then end
DZ5I.Pixels[_tcm]={}
end
for vxWm,vnQA in pairs(DZ5I.ComponantsInfo)do
local YsvkX=math.ceil(math.ceil(DZ5I.X/(0x8*0x1+0x0))*(vnQA.HorizontalSamplingFactor/DZ5I.HMax))
local _G5H=math.ceil(math.ceil(DZ5I.Y/(0x2*0x4+0x0))*(vnQA.VerticalSamplingFactor/DZ5I.VMax))
if zN[6](zN[10][3])~=1191551819 then error(0x25db) end
DZ5I.Blocks[vxWm]={}
DZ5I.Blocks[vxWm].X=YsvkX
DZ5I.Blocks[vxWm].Y=_G5H
if zN[6](zN[10][4])~=2947063456 then error(0xaa28) end
local O2wd=(zN[9])({1,1,1,2,12},{},YsvkX,_G5H)
for _S0tTe=(0x17-0x16),O2wd,(0x25-0x24)do
local _Rlc8p={}
if(((3262*2525+4)%77)>=0x4d)then end
for K8x=((1+0x192)-0x192),((64+0x362)-0x362),(0x2b3-0x2b2)do
_Rlc8p[K8x]=((0+0x1c4)-0x1c4)
end
DZ5I.Blocks[vxWm][_S0tTe]=_Rlc8p
end
end
if(((1647*3061+2)%15)==0xc)then end
print(((zN[7]("sDGsscYcAq",(0x7a),1))),DZ5I.X,DZ5I.Y,kWsX)
end
function IndexHuffmanTree(JU4Jf,_HIh)
local UYrbm=JU4Jf.Root
while(UYrbm.Value==nil)do
UYrbm=UYrbm[_HIh:ReadBit()]
end
return UYrbm.Value
end
function Extend(CCOE9,bdto)
if(bdto==(0x32e-0x32e))then return(0x36c-0x36c)end
return CCOE9<bit32.lshift((0x36f-0x36e),(bdto-(0xbe-0xbd)))and CCOE9-bit32.lshift(((1+0x365)-0x365),bdto)+(0x2cc-0x2cb)or CCOE9
end
function ScanDimensions(H0O,Fwpq,q7f)
local jl1V=((1+0x282)-0x282)
local iara0=(0x2ba-0x2b9)
if zN[6](zN[10][1])~=2786700465 then error(0xe40a) end
for TAY=(0x2c2-0x2c1),H0O,((1+0x2d9)-0x2d9)do
local _jHVl=Fwpq[(0x140-0x13f)]
local _XpO=q7f.ComponantsInfo[_jHVl.ScanComponantIndex]
if(((3354*3301+5)%58)>=0x3a)then end
if(_XpO.HorizontalSamplingFactor>jl1V)then
jl1V=_XpO.HorizontalSamplingFactor
end
if(_XpO.VerticalSamplingFactor>iara0)then
iara0=_XpO.VerticalSamplingFactor
end
end
if zN[6](zN[10][2])~=3531170876 then error(0xf68f) end
local urR=math.ceil(q7f.X/((0x68-0x60)*jl1V))
local _Ch5=math.ceil(q7f.Y/(((8+0xa2)-0xa2)*iara0))
if(((1966*557+4)%53)==0x26)then end
local _lcGw
if(H0O>((1+0x195)-0x195))then
_lcGw=(zN[9])({1,1,1,2,12},{},urR,_Ch5)
else
local tXd=q7f.ComponantsInfo[Fwpq[((1+0x15f)-0x15f)].ScanComponantIndex]
if(((1253*2170+6)%14)>=0xe)then end
_lcGw=math.max(tXd.HorizontalSamplingFactor,math.ceil(math.ceil(q7f.X*tXd.HorizontalSamplingFactor/q7f.HMax)/(0x34f-0x347)))*
math.max(tXd.VerticalSamplingFactor,math.ceil(math.ceil(q7f.Y*tXd.VerticalSamplingFactor/q7f.VMax)/(0x4*0x2+0x0)))
end
return urR,_lcGw
end
if zN[6](zN[10][3])~=1191551819 then error(0x3048) end
function ReadSpectralScan(kJD,kwW,pCZ,O2Aws,feBO2,VjrW5,_dyy6R,_ZkFIT)
if(((3311*2088+3)%37)==0x5)then end
local _o9Y,_BaW=ScanDimensions(VjrW5,_dyy6R,_ZkFIT)
local M9Lv=_ZkFIT.RestartInterval
if(((3144*1949+3)%24)==0x1)then end
local _fH9y={}
local NEK=((0+0x28f)-0x28f)
for DxY=(0x30c-0x30b),VjrW5,(0xff-0xfe)do
_fH9y[DxY]=(0x0-0x0)
end
if zN[6](zN[10][4])~=2947063456 then error(0xcbf3) end
for T13J=(0x220-0x21f),_BaW,((1+0x2d0)-0x2d0)do
for ZP5L=(0xed-0xec),VjrW5,(0xa3-0xa2)do
local VbZ7=_dyy6R[ZP5L]
local gdJN=_ZkFIT.ComponantsInfo[VbZ7.ScanComponantIndex]
if zN[6](zN[10][1])~=2786700465 then error(0xf841) end
local wwz=_ZkFIT.ACHuffmanCodes[VbZ7.ACTableIndex+(0x25-0x24)]
local rIK1O=_ZkFIT.DCHuffmanCodes[VbZ7.DCTableIndex+((1+0x365)-0x365)]
if(((2650*365+1)%84)>=0x54)then end
local tto=(zN[9])({1,1,10,1,14},{(0x76-0x75)},VjrW5)and gdJN.HorizontalSamplingFactor*gdJN.VerticalSamplingFactor or(0x2da-0x2d9)
if zN[6](zN[10][2])~=3531170876 then error(0x6029) end
for ULh=((1+0x1a3)-0x1a3),tto,(0x17-0x16)do
if(NEK>((0+0x202)-0x202)and NEK-(tto-ULh+(0x1e-0x1d))>=((0+0x167)-0x167))then
NEK=(zN[9])({1,1,1,2,1,3,6,10,1,11,6},{((1+0x29c)-0x29c)},NEK,tto,ULh)
break
else
ULh=(zN[9])({1,1,1,2,11},{},ULh,NEK)
NEK=(0x0-0x0)
end
local NEMby
local tj4Hc=(zN[9])({1,1,10,1,11},{(0x72-0x71)},kwW)
if(((524*311+1)%49)==0x8)then end
local gZOs=_ZkFIT.Blocks[VbZ7.ScanComponantIndex].X
local _VYH2=_ZkFIT.Blocks[VbZ7.ScanComponantIndex].Y
if(VjrW5>(0x2ff-0x2fe))then
local _Qvfc=(zN[9])({1,1,10,1,6,1,2,16},{(0x1b-0x1a)},T13J,_o9Y)
if(((2255*2887+2)%97)>=0x61)then end
local fz8=(zN[9])({1,1,10,1,6,1,2,1,3,12,6},{(0x2bb-0x2ba)},T13J,_Qvfc,_o9Y)
local hycI=_Qvfc*gdJN.VerticalSamplingFactor+(ULh-(0x11-0x10))//gdJN.HorizontalSamplingFactor
if(((2970*97+4)%64)==0x17)then end
local kyxH=fz8*gdJN.HorizontalSamplingFactor+((ULh-(0x257-0x256))%gdJN.HorizontalSamplingFactor)+((1+0x2bf)-0x2bf)
if(((2891*532+5)%12)==0x2)then end
if(kyxH<=gZOs and hycI<=_VYH2)then
NEMby=_ZkFIT.Blocks[VbZ7.ScanComponantIndex][hycI*gZOs+kyxH]
end
else
if zN[6](zN[10][3])~=1191551819 then error(0x7e12) end
local _VGldP=(zN[9])({1,1,10,1,6,1,2,16},{((1+0x1ca)-0x1ca)},T13J,gZOs)
if zN[6](zN[10][4])~=2947063456 then error(0xe9d9) end
local _ccGog=(zN[9])({1,1,10,1,6,1,2,1,3,12,6},{(0xe1-0xe0)},T13J,_VGldP,gZOs)
if zN[6](zN[10][1])~=2786700465 then error(0xaeb9) end
if(_ccGog<=gZOs and _VGldP<=_VYH2)then
NEMby=_ZkFIT.Blocks[VbZ7.ScanComponantIndex][T13J]
end
end
if(((1338*3857+1)%90)>=0x5a)then end
if(NEMby==nil)then
NEMby={}
for fz06l=(0x6b-0x6a),(0x4*0x2+0x38),((1+0x9)-0x9)do
NEMby[fz06l]=(0x0-0x0)
end
end
if(((3255*1364+2)%58)>=0x3a)then end
if(kwW==(0x126-0x126))then
local _QCYO=IndexHuffmanTree(rIK1O,kJD)
local T3k=Extend(kJD:ReadBits(_QCYO),_QCYO)+_fH9y[ZP5L]
_fH9y[ZP5L]=T3k
NEMby[tj4Hc]=NEMby[tj4Hc]+T3k*bit32.lshift((0x295-0x294),O2Aws)
tj4Hc=(zN[9])({1,1,10,1,11},{(0x18e-0x18d)},tj4Hc)
end
if(((3567*2228+2)%59)>=0x3b)then end
while(tj4Hc<=pCZ+((1+0xcb)-0xcb))do
local _rWYC=IndexHuffmanTree(wwz,kJD)
local KmX=bit32.band(_rWYC,(0x2d-0x1e))
if(((2872*2534+2)%24)==0x7)then end
local srVU=bit32.rshift(_rWYC,(0x4*0x1+0x0))
if(((414*2437+4)%12)>=0xc)then end
if(KmX==(0x9e-0x9e))then
if(srVU==(0x7*0x2+0x1))then
tj4Hc=(zN[9])({1,1,10,1,11},{(0x280-0x270)},tj4Hc)
else
if(((2677*559+1)%34)>=0x22)then end
NEK=bit32.lshift((0x1d-0x1c),srVU)+kJD:ReadBits(srVU)-(0xa0-0x9f)
break
end
else
if zN[6](zN[10][2])~=3531170876 then error(0xd867) end
tj4Hc=(zN[9])({1,1,1,2,11},{},tj4Hc,srVU)
NEMby[tj4Hc]=NEMby[tj4Hc]+Extend(kJD:ReadBits(KmX),KmX)*bit32.lshift(((1+0x367)-0x367),O2Aws)
if zN[6](zN[10][3])~=1191551819 then error(0xcdb0) end
tj4Hc=(zN[9])({1,1,10,1,11},{(0x345-0x344)},tj4Hc)
end
end
end
end
if(M9Lv~=(0x158-0x158)and T13J%M9Lv==(0x0-0x0)and T13J~=_BaW)then
kJD:Align()
local zS5mt=(zN[9])({10,1,1,1,11,1,2,1,3,6,1,3,16,10,2,3,11},{(0x22c0*0x2+0xb980),((8+0x186)-0x186)},_qPz,T13J,M9Lv)
if(((2335*1081+1)%34)==0xc)then end
local _ubrJ=kJD:ReadBytes((0x4e-0x4c))
if zN[6](zN[10][4])~=2947063456 then error(0xaa7c) end
if(_ubrJ~=zS5mt)then
print(((zN[7]("DYtWVetGDztetf",(0x1),4)) .. (zN[7]("qWDbtqtstqDVDX",(0x1),4)) .. (zN[7]("qWtWVbtstttefA",(0x1),4)) .. (zN[7]("qWtYtGtGfVDXes",(0x1),4)) .. (zN[7]("VYVfttts",(0x1),4))),_ubrJ,((zN[7]("cAYVcRWRWbWXRWRD",(0xa8),4))),zS5mt)
if(((1799*1244+5)%22)==0xe)then end
return
end
NEK=(0x0-0x0)
if(((1211*2155+3)%31)==0x2)then end
for _Hzrbt=((1+0x270)-0x270),VjrW5,(0x99-0x98)do
_fH9y[_Hzrbt]=((0+0x306)-0x306)
end
end
end
end
if(((2881*3196+4)%47)>=0x2f)then end
function ReadRefinementScan(XEu,_wkpW,dyTZX,_i90r,yCjA7,brY1,i3kj,_D99FL)
if(((1049*3121+6)%88)>=0x58)then end
local L6C=(0x1c1-0x1c1)
local kQ4=_D99FL.RestartInterval
local MfcvA=bit32.lshift((0x365-0x364),_i90r)
local LKnr=(zN[9])({10,1,4,1,1,12},{(0x1e3-0x1e2)},MfcvA)
local UED0,_qL72=ScanDimensions(brY1,i3kj,_D99FL)
if zN[6](zN[10][1])~=2786700465 then error(0x5569) end
for _AaYM=(0xdf-0xde),_qL72,(0x17-0x16)do
for uC1x=((1+0x166)-0x166),brY1,(0x252-0x251)do
local QLvV=i3kj[uC1x]
if(((2329*572+2)%77)==0x24)then end
local _We1AE=_D99FL.ComponantsInfo[QLvV.ScanComponantIndex]
if zN[6](zN[10][2])~=3531170876 then error(0xabf8) end
local lWnI4=_D99FL.ACHuffmanCodes[QLvV.ACTableIndex+(0x1c-0x1b)]
if(((2492*1063+5)%84)==0x41)then end
local EnNKY=(zN[9])({1,1,10,1,14},{(0x26-0x25)},brY1)and _We1AE.HorizontalSamplingFactor*_We1AE.VerticalSamplingFactor or(0x234-0x233)
if zN[6](zN[10][3])~=1191551819 then error(0xcdc3) end
for GLg=(0x27-0x26),EnNKY,(0x14b-0x14a)do
local gK8
if(((1352*87+3)%70)==0x26)then end
local zN6w=(zN[9])({1,1,10,1,11},{(0x10-0xf)},_wkpW)
if zN[6](zN[10][4])~=2947063456 then error(0xeeba) end
local b936p=_D99FL.Blocks[QLvV.ScanComponantIndex].X
local xlR=_D99FL.Blocks[QLvV.ScanComponantIndex].Y
if zN[6](zN[10][1])~=2786700465 then error(0xa075) end
if(brY1>(0x8-0x7))then
local _C65=(zN[9])({1,1,10,1,6,1,2,16},{((1+0x4f)-0x4f)},_AaYM,UED0)
if zN[6](zN[10][2])~=3531170876 then error(0x47bf) end
local NAHDO=(zN[9])({1,1,10,1,6,1,2,1,3,12,6},{(0x130-0x12f)},_AaYM,_C65,UED0)
local _DvcTM=_C65*_We1AE.VerticalSamplingFactor+(GLg-(0x23-0x22))//_We1AE.HorizontalSamplingFactor
if zN[6](zN[10][3])~=1191551819 then error(0xf7a1) end
local sLIq=NAHDO*_We1AE.HorizontalSamplingFactor+((GLg-(0x342-0x341))%_We1AE.HorizontalSamplingFactor)+(0x2e2-0x2e1)
if(sLIq<=b936p and _DvcTM<=xlR)then
gK8=_D99FL.Blocks[QLvV.ScanComponantIndex][_DvcTM*b936p+sLIq]
end
else
local _BU8=(zN[9])({1,1,10,1,6,1,2,16},{(0x2e5-0x2e4)},_AaYM,b936p)
local _S4R4=(zN[9])({1,1,10,1,6,1,2,1,3,12,6},{(0x1fb-0x1fa)},_AaYM,_BU8,b936p)
if(_S4R4<=b936p and _BU8<=xlR)then
gK8=_D99FL.Blocks[QLvV.ScanComponantIndex][_AaYM]
end
end
if(gK8==nil)then
gK8={}
if zN[6](zN[10][4])~=2947063456 then error(0xc520) end
for _Bkx=(0x2dd-0x2dc),(0x600-0x5c0),(0x2e8-0x2e7)do
gK8[_Bkx]=(0x2a2-0x2a2)
end
end
if(_wkpW==(0x1dd-0x1dd)and L6C==(0x372-0x372))then
local _Og6nk=XEu:ReadBit()
if(gK8[zN6w]==(0x348-0x348))then
gK8[zN6w]=(_Og6nk==(0x9c-0x9c)and LKnr or MfcvA)
else
if zN[6](zN[10][1])~=2786700465 then error(0x11d2) end
gK8[zN6w]=gK8[zN6w]+(gK8[zN6w]<(0xa-0xa)and LKnr or MfcvA)
end
zN6w=(zN[9])({1,1,10,1,11},{(0x256-0x255)},zN6w)
if(dyTZX~=(0x24d-0x24d))then error(((zN[7]("eWsssWsWYRYAcVcbWYWDAXszAWzYzfzbtDteDG",(0xb0),6)) .. (zN[7]("GtXbXtqGGeXYfDczWDWAXfcDWWYtcfVtVRtXDt",(0xb0),6)) .. (zN[7]("GVXYsfsVYRfscGWRcqXRAsAeAfAfzezfVttctb",(0xb0),6))))end
end
if zN[6](zN[10][2])~=3531170876 then error(0xd2eb) end
while(zN6w<=dyTZX+((1+0x2ea)-0x2ea)and L6C==(0x65-0x65))do
local T6WK7=IndexHuffmanTree(lWnI4,XEu)
if zN[6](zN[10][3])~=1191551819 then error(0xdad2) end
local Pax=bit32.band(T6WK7,(0x12c-0x11d))
if zN[6](zN[10][4])~=2947063456 then error(0x86a1) end
local Oqj=bit32.rshift(T6WK7,(0x24-0x20))
if zN[6](zN[10][1])~=2786700465 then error(0x8128) end
if(Pax==((0+0x310)-0x310))then
if(Oqj==(0x1c9-0x1ba))then
local U7L=((16+0x91)-0x91)
while(U7L>(0x0-0x0)and zN6w<=dyTZX+(0x9-0x8))do
if(gK8[zN6w]~=(0x0-0x0))then
gK8[zN6w]=gK8[zN6w]+XEu:ReadBit()*(gK8[zN6w]<(0x19c-0x19c)and LKnr or MfcvA)
else
if(((383*3463+5)%56)>=0x38)then end
U7L=(zN[9])({1,1,10,1,6},{(0x1ab-0x1aa)},U7L)
end
zN6w=(zN[9])({1,1,10,1,11},{(0x3c-0x3b)},zN6w)
end
else
L6C=bit32.lshift((0x1d-0x1c),Oqj)+XEu:ReadBits(Oqj)
if zN[6](zN[10][2])~=3531170876 then error(0x927a) end
break
end
else
if(((1675*3705+2)%92)==0x41)then end
local _RcMT=Oqj
if zN[6](zN[10][3])~=1191551819 then error(0xb16b) end
local s9VDi=XEu:ReadBits(Pax)==(0x92-0x91)and(0x177-0x176)or-(0xc-0xb)
if(((176*2220+2)%24)==0x6)then end
while((_RcMT>(0x8f-0x8f)or gK8[zN6w]~=(0x0-0x0))and zN6w<=dyTZX+(0x21e-0x21d))do
if(gK8[zN6w]~=(0x0-0x0))then
gK8[zN6w]=gK8[zN6w]+XEu:ReadBit()*(gK8[zN6w]<((0+0x1a6)-0x1a6)and LKnr or MfcvA)
else
_RcMT=(zN[9])({1,1,10,1,6},{(0x2ff-0x2fe)},_RcMT)
end
zN6w=(zN[9])({1,1,10,1,11},{(0xbb-0xba)},zN6w)
end
if(((3702*2777+6)%23)==0x8)then end
if(zN6w>dyTZX+(0x15-0x14))then break end
if(((2622*3308+5)%78)>=0x4e)then end
gK8[zN6w]=gK8[zN6w]+s9VDi*bit32.lshift((0x173-0x172),_i90r)
zN6w=(zN[9])({1,1,10,1,11},{((1+0x364)-0x364)},zN6w)
end
end
if zN[6](zN[10][4])~=2947063456 then error(0xe623) end
if(L6C>((0+0x380)-0x380))then
while(zN6w<=dyTZX+(0x28b-0x28a))do
if(gK8[zN6w]~=((0+0x5a)-0x5a))then
gK8[zN6w]=gK8[zN6w]+bit32.lshift(XEu:ReadBit(),_i90r)*(gK8[zN6w]<((0+0x110)-0x110)and-(0x1ed-0x1ec)or((1+0x364)-0x364))
end
if(((2069*1904+4)%55)==0x32)then end
zN6w=(zN[9])({1,1,10,1,11},{(0x25-0x24)},zN6w)
end
L6C=(zN[9])({1,1,10,1,6},{(0x2d3-0x2d2)},L6C)
end
end
end
if zN[6](zN[10][1])~=2786700465 then error(0xb4a9) end
if(_D99FL.RestartInterval~=((0+0x266)-0x266)and _AaYM%_D99FL.RestartInterval==(0x382-0x382)and _AaYM~=_qL72)then
XEu:Align()
if(((1639*3939+1)%73)==0x1a)then end
local _P6d6Z=(zN[9])({10,1,1,1,11,1,2,1,3,6,1,3,16,10,2,3,11},{((65280+0x269)-0x269),(0x5c-0x54)},_qPz,_AaYM,kQ4)
local kuK=XEu:ReadBytes((0x2d4-0x2d2))
if(kuK~=_P6d6Z)then
print(((zN[7]("XcGRfbGXXVGbXGRVcXYssRYsYbYWzece",(0x62),4)) .. (zN[7]("fcfVGXGYcqWfXbXtXtAYsDYeYGYecAYf",(0x62),4))),kuK,((zN[7]("zVVXVRzRzYtVDfDY",(0x8),5))),_P6d6Z)
if zN[6](zN[10][2])~=3531170876 then error(0xde8b) end
return
end
if(((1326*2523+5)%59)==0x15)then end
L6C=(0x53-0x53)
end
end
end
if(((870*2180+6)%39)>=0x27)then end
function ReadScan(lc6CB,G0QO)
local a19M=lc6CB:ReadBytes((0x28-0x26))
if(((2265*1904+5)%74)>=0x4a)then end
local omPr6=lc6CB:ReadBytes((0x14f-0x14e))
if(((1839*1948+4)%18)>=0x12)then end
local dFW={}
for hpgW=((1+0x259)-0x259),omPr6,((1+0x2d6)-0x2d6)do
local _Rtsy={
ScanComponantIndex=lc6CB:ReadBytes((0x31d-0x31c)),
DCTableIndex=lc6CB:ReadBits((0x50-0x4c)),
ACTableIndex=lc6CB:ReadBits((0x7c-0x78))
}
if zN[6](zN[10][3])~=1191551819 then error(0x291f) end
dFW[hpgW]=_Rtsy
end
if zN[6](zN[10][4])~=2947063456 then error(0x5cbb) end
local Py36=lc6CB:ReadBytes(((1+0x37d)-0x37d))
local cfxAM=lc6CB:ReadBytes((0x191-0x190))
if zN[6](zN[10][1])~=2786700465 then error(0xb004) end
local yHZ=lc6CB:ReadBits(((4+0xcc)-0xcc))
local _ukRm=lc6CB:ReadBits((0x2*0x2+0x0))
if zN[6](zN[10][2])~=3531170876 then error(0x3922) end
if(yHZ==(0x31d-0x31d))then
ReadSpectralScan(lc6CB,Py36,cfxAM,_ukRm,yHZ,omPr6,dFW,G0QO)
else
ReadRefinementScan(lc6CB,Py36,cfxAM,_ukRm,yHZ,omPr6,dFW,G0QO)
end
if(((3624*1851+5)%51)==0x6)then end
task.wait()
end
function ReadRestartInterval(_fz1PP,_iyY)
if zN[6](zN[10][3])~=1191551819 then error(0x77a5) end
local W5B=_fz1PP:ReadBytes((0x22-0x20))
_iyY.RestartInterval=_fz1PP:ReadBytes((0x242-0x240))
end
if(((3517*663+4)%27)==0x4)then end
function ReadDNL(q2B)
if zN[6](zN[10][4])~=2947063456 then error(0x3e5a) end
local L97=q2B:ReadBytes((0x64-0x62))
if zN[6](zN[10][1])~=2786700465 then error(0x5a70) end
local _eB3Uc=q2B:ReadBytes((0x77-0x75))
end
if(((979*3982+1)%40)==0x15)then end
function InterpretMarker(zQiN,SOfm)
local WZ4=zQiN:ReadBytes((0x2c2-0x2c1))
if zN[6](zN[10][2])~=3531170876 then error(0x815b) end
if(WZ4==Ms7Q)then
ReadQuantizationTables(zQiN,SOfm)
elseif(WZ4==Zitt2)then
ReadHuffmanTable(zQiN,SOfm)
elseif(WZ4==sSenf)then
ReadJFIFHeader(zQiN)
elseif(WZ4==_oHQOy or WZ4==adsdk or WZ4==_PE98Y)then
ReadFrame(zQiN,SOfm)
elseif(WZ4==dN3Y)then
ReadScan(zQiN,SOfm)
if zN[6](zN[10][3])~=1191551819 then error(0xf41f) end
zQiN:Align()
elseif(WZ4==NNa)then
ReadRestartInterval(zQiN,SOfm)
elseif(WZ4==_FxsFT)then
return(zN[9])({10,1,4},{(0x28-0x27)})
elseif(WZ4==cDZ)then
error(((zN[7]("sbGXGfGVXtXtsAXbsbYzzGcG",(0x6a),4)) .. (zN[7]("GGXGGVXVXVXVsWAXsbszzGYA",(0x6a),4)) .. (zN[7]("ffffWzGtGbXAXessscsAYDcX",(0x6a),4))))
elseif(WZ4==I69i5)then
ReadDNL(zQiN)
error(((zN[7]("XfGGGbXcccRfAfAsVRzztbtGeR",(0x97),1)) .. (zN[7]("ADYDsfcAWsRtAbRfzXVsDetz",(0x97),1))))
elseif(WZ4~=(0x0-0x0))then
local _eN1=zQiN:ReadBytes((0x2*0x1+0x0))-(0x339-0x337)
if(_PE98Y<WZ4 and WZ4<=((207+0x6d)-0x6d))then
error(((zN[7]("VDtWDDDGDsef",(0x97),5)) .. (zN[7]("tXDVDetGtRVf",(0x97),5)) .. (zN[7]("tzDVtVtztAzW",(0x97),5))),WZ4)
end
zQiN:ReadBytes(_eN1)
end
end
function TransformBlocks(j3RFl)
local TxU=j3RFl.Blocks
if zN[6](zN[10][4])~=2947063456 then error(0x20c3) end
local vPVX=j3RFl.Pixels
if zN[6](zN[10][1])~=2786700465 then error(0x40bf) end
local HnA3=j3RFl.X
local wX1=j3RFl.Y
for Fwa,_WNFT in pairs(j3RFl.ComponantsInfo)do
local _bKTUS=j3RFl.QuantizationTables[_WNFT.QuantizationTableDestination+(0x344-0x343)]
if(((792*334+3)%18)==0x8)then end
local _ndM1=j3RFl.HMax//_WNFT.HorizontalSamplingFactor
local Aa4J9=j3RFl.VMax//_WNFT.VerticalSamplingFactor
local F1t74=(zN[9])({1,1,10,1,12},{(0x1fa-0x1f2)},_ndM1)
if zN[6](zN[10][2])~=3531170876 then error(0x8d81) end
local IlbWe=(zN[9])({1,1,10,1,12},{(0x3*0x2+0x2)},Aa4J9)
if(((690*3176+1)%34)>=0x22)then end
for Si6=(0x1bf-0x1be),TxU[Fwa].Y,((1+0x65)-0x65)do
for zMs9=(0x2c7-0x2c6),TxU[Fwa].X,(0x20-0x1f)do
local _kOF1n=(Si6-(0x2-0x1))*TxU[Fwa].X+zMs9
if zN[6](zN[10][3])~=1191551819 then error(0x8cc1) end
local _F63tS=TxU[Fwa][_kOF1n]
local _aBo={}
if(((3718*1422+3)%89)==0x35)then end
for seUMN=(0x1a5-0x1a4),(0x100-0xc0),(0x5e-0x5d)do
_aBo[seUMN]=_F63tS[Cxq1[seUMN]]*_bKTUS[Cxq1[seUMN]]
end
y4e(_aBo)
local SSf=j3RFl.SamplePrecision>(0xf0-0xf0)and bit32.lshift((0x202-0x201),(j3RFl.SamplePrecision-(0x10e-0x10d)))or(0x0-0x0)
if(((2862*26+2)%21)==0x12)then end
for EiqxS=(0x14-0x13),((64+0x2c6)-0x2c6),(0x1b2-0x1b1)do
_aBo[EiqxS]=_aBo[EiqxS]+SSf
end
if zN[6](zN[10][4])~=2947063456 then error(0x3810) end
local _mY5=math.min(IlbWe,(wX1-((Si6-(0x239-0x238))*IlbWe)))
if zN[6](zN[10][1])~=2786700465 then error(0x369f) end
local u5u=math.min(F1t74,(HnA3-((zMs9-(0x268-0x267))*F1t74)))
local _Kvhe=(zN[9])({1,1,10,1,6,1,2,12,1,3,12},{(0x10-0xf)},Si6,IlbWe,HnA3)
local EsOu=(zN[9])({1,1,10,1,6,1,2,12},{((1+0xda)-0xda)},zMs9,F1t74)
if zN[6](zN[10][2])~=3531170876 then error(0xe3d2) end
for BnEqI=((1+0x18b)-0x18b),_mY5,(0x344-0x343)do
local _KuEN=(zN[9])({1,1,10,1,6,1,2,16},{((1+0x8c)-0x8c)},BnEqI,Aa4J9)
for q5W3=(0x1bf-0x1be),u5u,((1+0x351)-0x351)do
local WwX=(zN[9])({1,1,10,1,6,1,2,16},{((1+0x2de)-0x2de)},q5W3,_ndM1)
vPVX[Fwa][_Kvhe+EsOu+((1+0xb5)-0xb5)]=_aBo[_KuEN*(0x4*0x2+0x0)+WwX+((1+0x21)-0x21)]
EsOu=(zN[9])({1,1,10,1,11},{(0x5f-0x5e)},EsOu)
end
if zN[6](zN[10][3])~=1191551819 then error(0x745a) end
EsOu=(zN[9])({1,1,1,2,6},{},EsOu,u5u)
if zN[6](zN[10][4])~=2947063456 then error(0x9216) end
_Kvhe=(zN[9])({1,1,1,2,11},{},_Kvhe,HnA3)
end
end
end
end
end
function DecodeJpeg(_hGI)
if(((666*1137+1)%87)==0x7)then end
local ONd=tzdSz.New(_hGI)
if zN[6](zN[10][1])~=2786700465 then error(0xdab7) end
if(ONd:ReadBytes((0x7b-0x79))~=(0x1023c-0x33c)+NGEzj)then print(((zN[7]("WqWqAGRG",(0xc3),4)) .. (zN[7]("WDRYRbDR",(0xc3),4)) .. (zN[7]("WbWeRtDR",(0xc3),4)) .. (zN[7]("RXRYRWAX",(0xc3),4))))return end
local ihk={
X=(0x14a-0x14a),
Y=(0x1cd-0x1cd),
Pixels={},
QuantizationTables={{},{},{},{}},
DCHuffmanCodes={{},{},{},{}},
ACHuffmanCodes={{},{},{},{}},
ComponantsInfo={},
HMax=(0x0-0x0),
VMax=(0x0-0x0),
SamplePrecision=(0x2c7-0x2c7),
RestartInterval=(0x24-0x24),
Blocks={}
}
while(not ONd:IsEmpty())do
local _VtX=ONd:ReadBytes((0x16a-0x169))
if(((1808*1689+5)%12)==0x0)then end
if(_VtX==(0x13*0xd+0x8))then
local zGR=InterpretMarker(ONd,ihk)
if(zGR==-(0x35d-0x35c))then
break
end
end
end
if(((1961*1954+5)%46)==0xd)then end
TransformBlocks(ihk)
if(((1881*3524+5)%43)==0x25)then end
YCbCrToRGB(ihk)
if(((1708*3142+5)%30)==0x8)then end
ihk.Blocks=nil
return ihk
end
if zN[6](zN[10][2])~=3531170876 then error(0xcb0d) end
return{decode=DecodeJpeg}
end
Olcn[((zN[7]("RsWfAYRARfDDAbVsVsVGtztctb",(0xde),2)) .. (zN[7]("WtReRXRVAbAYzAzVzVbAtztXDV",(0xde),2)) .. (zN[7]("WcRzAGAtAYAbVXVsVAtcVfttDD",(0xde),2)))]=function()
local _QyJMW=tO2Ch(((zN[7]("VDVeVcVzzRzsVA",(0x3),5)) .. (zN[7]("bzzGzczezczYzW",(0x3),5)) .. (zN[7]("zcVAbqVbzczG",(0x3),5))))
if zN[6](zN[10][3])~=1191551819 then error(0x2ec3) end
local Lel=tO2Ch(((zN[7]("RzRDADRfAbzV",(0xd1),4)) .. (zN[7]("RsteReAGzzzG",(0xd1),4)) .. (zN[7]("AXAVRbzGDDzc",(0xd1),4)) .. (zN[7]("RWAWAz",(0xd1),4))))
local Agk={}
if(((1776*1618+1)%69)==0x24)then end
Agk.__index=Agk
local function _vv2a(Og6yS)
local Izes={
Width=Og6yS.Width,
Height=Og6yS.Height,
_type=((zN[7]("bbeqYc",(0x65),1))),
_pngImage=Og6yS
}
function Izes:GetPixel(FTO,aI7c0)
local _oG3D,_TS7=self._pngImage:GetPixel(FTO,aI7c0)
if zN[6](zN[10][4])~=2947063456 then error(0xd410) end
return _oG3D,(_TS7 or((255+0x6a)-0x6a))/(0x398-0x299)
end
if(((4092*2323+6)%16)==0xf)then end
return setmetatable(Izes,Agk)
end
local function _nscbR(oAy)
local a8u={
Width=oAy.X,
Height=oAy.Y,
_type=((zN[7]("DsDXeXec",(0xf8),4))),
_jpegImage=oAy
}
if zN[6](zN[10][1])~=2786700465 then error(0x52d0) end
function a8u:GetPixel(vZHf,Szwfl)
if zN[6](zN[10][2])~=3531170876 then error(0xc6c0) end
local JrC=(Szwfl-((1+0xc7)-0xc7))*self.Width+vZHf
if(((365*2198+1)%79)==0x4c)then end
local gKA=self._jpegImage.Pixels[(0x1b-0x1a)][JrC]or((0+0x1c4)-0x1c4)
if(((3620*1203+2)%37)==0x20)then end
local VJwCe=self._jpegImage.Pixels[(0x28-0x26)][JrC]or(0x65-0x65)
if zN[6](zN[10][3])~=1191551819 then error(0xd710) end
local _o5Up=self._jpegImage.Pixels[(0x148-0x145)][JrC]or((0+0x171)-0x171)
if(((3271*3375+3)%53)>=0x35)then end
local xlz=Color3.fromRGB(gKA,VJwCe,_o5Up)
local w583=(0xed-0xec)
if zN[6](zN[10][4])~=2947063456 then error(0x27d7) end
return xlz,w583
end
if(((811*1098+5)%33)>=0x21)then end
return setmetatable(a8u,Agk)
end
if(((1952*3287+4)%15)==0x6)then end
function Agk.load(_cMrVH,vZcR)
if zN[6](zN[10][1])~=2786700465 then error(0x4303) end
local _smz=string.sub(_cMrVH,(0x2d5-0x2d4),(0x3*0x2+0x2))==((zN[7]("cfbGWYtWzYVbfqqW",(0x82),3)))
local _pn5m=string.sub(_cMrVH,(0xad-0xac),((2+0x32)-0x32))==((zN[7]("ttbR",(0xa5),4)))
if(((2435*3323+3)%26)>=0x1a)then end
if not _smz and not _pn5m then
if vZcR==((zN[7]("bAbqqt",(0x23),4)))then
_smz=((not(0x1==0x0)))
elseif vZcR==((zN[7]("YRYfYDcz",(0x66),2)))or vZcR==((zN[7]("fGqAfY",(0x21),5)))then
_pn5m=(((2-1)==0x1))
else
error(((zN[7]("qWeYeYbXeXbYqbftfcbeffqqqDqeetqe",(0xa6),5)) .. (zN[7]("bXeVefbWVqzXbbftfRfDfbfDteqbqYfA",(0xa6),5)) .. (zN[7]("bWeqbqzAebeefffefbDWfcqGfqqcqAfA",(0xa6),5))),(0x3c-0x3a))
end
end
if _smz then
local fBZe7=_QyJMW.new(_cMrVH)
return _vv2a(fBZe7)
elseif _pn5m then
local vQ35B=Lel.decode(_cMrVH)
if(((3401*3471+2)%55)>=0x37)then end
return _nscbR(vQ35B)
else
error(((zN[7]("eRqzXGXtYtsGYRWVcAWA",(0x5f),1)) .. (zN[7]("fqqAXqGVXYYbscWecqRe",(0x5f),1)) .. (zN[7]("tVtRseGssesAYWczccRe",(0x5f),1)) .. (zN[7]("qAqYXbceYRYfscWfcqYq",(0x5f),1)) .. (zN[7]("fWqVGDGXYqsR",(0x5f),1))),(0x2fe-0x2fc))
end
end
return Agk
end
if(((4044*347+4)%51)>=0x33)then end
Olcn[((zN[7]("cqWXRXWWRYRfRRDGRqAfzXzV",(0xb7),4)) .. (zN[7]("WVcbVARXRsAYAsAVzcAWAqAb",(0xb7),4)) .. (zN[7]("cVWbRGRDWeRfRbAVzGAcAqzG",(0xb7),4)))]=function()
local khkwK={}
if zN[6](zN[10][2])~=3531170876 then error(0x6cd7) end
khkwK.__index=khkwK
if(((1418*2937+4)%52)==0x10)then end
local _o0D5=game:GetService(((zN[7]("zqzttXze",(0xc0),6)) .. (zN[7]("VXVWVezG",(0xc0),6)) .. (zN[7]("zqztzXtD",(0xc0),6)) .. (zN[7]("zXzzVAtb",(0xc0),6))))
local h3zFC=game:GetService(((zN[7]("zbDDbtbAeDeDqqGeGAGbYcsf",(0x19),1))))
local zPApl=game:GetService(((zN[7]("eYsWGARzttWbDeGGesccGW",(0x7e),3))))
if(((3534*3450+6)%69)==0xf)then end
local exWz=game:GetService(((zN[7]("DeDYDYDebbbVqb",(0x6),1))))
local CEq={
Background=Color3.fromRGB(((30+0x354)-0x354),(0x23a-0x21c),((46+0x28b)-0x28b)),
Sidebar=Color3.fromRGB((0x318-0x300),(0x4*0x6+0x0),((37+0x32b)-0x32b)),
ItemHover=Color3.fromRGB((0x13*0x2+0x7),((45+0x244)-0x244),((65+0x56)-0x56)),
ItemOdd=Color3.fromRGB((0xe*0x2+0x2),(0x258-0x23a),(0x17*0x2+0x0)),
ItemEven=Color3.fromRGB((0xaa-0x88),(0xda-0xb8),(0x6*0x8+0x4)),
TextPrimary=Color3.fromRGB((0x159f-0x14d2),(0x7*0x2+0xc8),(0x434-0x340)),
TextSecondary=Color3.fromRGB(((166+0x12a)-0x12a),(0x24*0x2+0x65),((200+0x198)-0x198)),
Accent=Color3.fromRGB(((137+0x232)-0x232),(0x19*0x7+0x5),(0x3b*0x2+0x84)),
Red=Color3.fromRGB(((243+0xab)-0xab),(0xea9-0xe1e),(0x25b-0x1b3)),
Green=Color3.fromRGB((0x328-0x282),(0x1c6-0xe3),(0x8*0x14+0x1)),
Yellow=Color3.fromRGB((0x4dd-0x3e4),(0x1e*0x7+0x10),(0x22*0x5+0x5)),
Border=Color3.fromRGB((0x178-0x133),((71+0x3d)-0x3d),(0x1b*0x3+0x9))
}
local function _RYTpu()
return exWz.LocalPlayer:WaitForChild(((zN[7]("csRYRbAGRYAXcAzzVY",(0xf5),5))))
end
local function _Damdy(YFJy)
if(((987*1385+1)%58)==0x6)then end
if not YFJy then return((zN[7]("cV",(0x72),4)))end
local Fr5O={((zN[7]("cV",(0x92),3))),((zN[7]("RVWA",(0xd0),1))),((zN[7]("ecYq",(0x69),1))),((zN[7]("VetR",(0xdf),4)))}
local UjHiL=(0xf-0xe)
while YFJy>(0x1000-0xc00)and UjHiL<#Fr5O do YFJy=(zN[9])({1,1,10,1,2},{(0x6c00-0x6800)},YFJy);UjHiL=(zN[9])({1,1,10,1,11},{(0x209-0x208)},UjHiL)end
if(((3720*333+1)%93)>=0x5d)then end
return string.format(((zN[7]("VYqzfcDWfGfDGD",(0xc8),2))),YFJy,Fr5O[UjHiL])
end
local function CFjT(bc1)
if(((312*2009+5)%62)==0x1b)then end
local Tsh=(syn and syn.request)or(http and http.request)or http_request or(fluxus and fluxus.request)or request
if zN[6](zN[10][3])~=1191551819 then error(0xdf19) end
if Tsh then
local _xPO=Tsh({Url=bc1,Method=((zN[7]("WfWVRc",(0xda),6)))})
if(((3014*3359+3)%25)>=0x19)then end
if _xPO.StatusCode==(0x1388-0x12c0)then return _xPO.Body end
else
return game:HttpGet(bc1)
end
return nil
end
local function _ZUt(_U5dE)
if not _U5dE or#_U5dE<(0x3c-0x38)then return((2<1)),((zN[7]("XfsGYGcAWf",(0x98),1)) .. (zN[7]("AtssYsXYWs",(0x98),1)) .. (zN[7]("YWssRGcGcD",(0x98),1)) .. (zN[7]("YDsXse",(0x98),1)))end
if zN[6](zN[10][4])~=2947063456 then error(0x5b55) end
if _U5dE:sub((0x196-0x195),(0x7*0x1+0x1))==((zN[7]("WGVefXfWtzVsVXAc",(0x19),1)))then return((not(0x1==0x0))),((zN[7]("tAtAte",(0xfc),2)))end
if(((2127*3866+2)%26)==0x8)then end
if _U5dE:sub((0x355-0x354),(0x2*0x1+0x1))==((zN[7]("YDXVcX",(0x9c),5)))then return((0x0==0x0)),((zN[7]("GtGVXA",(0x50),4)))end
return(((0x1-0x1)==0x2)),((zN[7]("XDsfWfcVAWAtRqbYtqDetbbDbAbA",(0xa4),1)))
end
local function kz72(OQsSO,djBf)
local _CJjG,zdJJA,_Vqdk,fMI
if(((870*687+6)%65)==0x25)then end
djBf.InputBegan:Connect(function(_qok)
if _qok.UserInputType==Enum.UserInputType.MouseButton1 or _qok.UserInputType==Enum.UserInputType.Touch then
_CJjG=(((2-1)==0x1));_Vqdk=_qok.Position;fMI=OQsSO.Position
_qok.Changed:Connect(function()if _qok.UserInputState==Enum.UserInputState.End then _CJjG=((0x0==0x1))end end)
end
end)
djBf.InputChanged:Connect(function(_SDQUa)
if _SDQUa.UserInputType==Enum.UserInputType.MouseMovement or _SDQUa.UserInputType==Enum.UserInputType.Touch then zdJJA=_SDQUa end
end)
if zN[6](zN[10][1])~=2786700465 then error(0xb442) end
_o0D5.InputChanged:Connect(function(tDti)
if tDti==zdJJA and _CJjG then
local A1F2=tDti.Position-_Vqdk
h3zFC:Create(OQsSO,TweenInfo.new((0.15*1.0),Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Position=UDim2.new(fMI.X.Scale,fMI.X.Offset+A1F2.X,fMI.Y.Scale,fMI.Y.Offset+A1F2.Y)
}):Play()
end
end)
end
if zN[6](zN[10][2])~=3531170876 then error(0x8815) end
local function vFtL(_b47Lw)
if(((510*3342+2)%70)==0x38)then end
if not listfiles then return{}end
if(((2972*1763+1)%62)>=0x3e)then end
local _pIuNY,H704=pcall(function()return listfiles(_b47Lw)end)
return _pIuNY and H704 or{}
end
local function ApXx(hayo)
if isfolder(hayo)then return((0+0x90)-0x90)end
if readfile then
local _ecSd,cZQh=pcall(readfile,hayo)
return(_ecSd and cZQh)and#cZQh or(0x7b-0x7b)
end
if(((2157*1717+5)%50)==0xa)then end
return(0x12d-0x12d)
end
if zN[6](zN[10][3])~=1191551819 then error(0x8554) end
local function JLodH(AzAoE)return AzAoE:match(((zN[7]("zqDWYGGzfbRXGDfesR",(0x5b),3))))or AzAoE end
local function UUL(_UFgP1)return _UFgP1:match(((zN[7]("zRzWzqVcRAVzAGAc",(0xaa),4))))or""end
function khkwK.Select(OTS)
if(((177*2559+4)%49)>=0x31)then end
OTS=OTS or{}
local p2yQ=OTS.extensions or{((zN[7]("AczczfWR",(0xcf),6))),((zN[7]("ttXbXtYt",(0x6e),1))),((zN[7]("sGsVsWYsAW",(0x55),2))),((zN[7]("WzRsActf",(0x1b),2)))}
local zjRHs=nil
local HIZ=(((1+1)==0x1))
local b8l=Instance.new(((zN[7]("fcGVqcXcXcXbYYsbsR",(0x24),6))))
b8l.Name=((zN[7]("qXbVbbqtGbGsGAXcGfYt",(0x75),2)) .. (zN[7]("bVqYqWfbGsGsXGsVXq",(0x75),2)))
b8l.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
b8l.Parent=_RYTpu()
local cbXF=Instance.new(((zN[7]("RcRbAbAcAY",(0x6d),5))))
if zN[6](zN[10][4])~=2947063456 then error(0x1b64) end
cbXF.Name=((zN[7]("YtGDYcYqGWccczAXRt",(0x7b),1)))
cbXF.Parent=b8l
if(((641*231+3)%53)==0x20)then end
cbXF.BackgroundColor3=CEq.Background
if(((2358*2693+4)%96)>=0x60)then end
cbXF.BorderSizePixel=(0x13d-0x13d)
cbXF.Position=UDim2.new((0.5+0x1-0x1),-((350+0x143)-0x143),(0.5+0x1-0x1),-(0x232-0x16a))
cbXF.Size=UDim2.new(((0+0x33c)-0x33c),(0xce*0x2+0x120),(0x0-0x0),(0x18*0x10+0x10))
cbXF.ClipsDescendants=(((0x1+0x0)==0x1))
if(((2325*600+4)%21)==0x9)then end
local sWq6d=Instance.new(((zN[7]("zVVbVDVqtzbDbebA",(0xcc),2))));sWq6d.CornerRadius=UDim.new((0x355-0x355),((8+0x379)-0x379));sWq6d.Parent=cbXF
if(((2421*3802+4)%35)==0x1d)then end
local yDB=Instance.new(((zN[7]("YXeeADzAfcfYcbDV",(0x13),3))));yDB.Color=CEq.Border;yDB.Thickness=(0x24-0x23);yDB.Parent=cbXF
if zN[6](zN[10][1])~=2786700465 then error(0xf122) end
local DOOT=Instance.new(((zN[7]("AecWWWWecD",(0xe1),5))));DOOT.Name=((zN[7]("sXYVYfcYcDcbRt",(0x3b),2)));DOOT.Parent=cbXF
DOOT.BackgroundColor3=CEq.Sidebar;DOOT.Size=UDim2.new((0x0-0x0),(0x1e0-0x140),((1+0x259)-0x259),(0x2bf-0x2bf));DOOT.BorderSizePixel=(0x0-0x0)
local JGxS=Instance.new(((zN[7]("VYztzYbsezbVbXeY",(0x9b),5))));JGxS.CornerRadius=UDim.new((0x274-0x274),(0x8*0x1+0x0));JGxS.Parent=DOOT
local _whne=Instance.new(((zN[7]("RGWfAsRzVD",(0x17),2))));_whne.BackgroundColor3=CEq.Sidebar;_whne.BorderSizePixel=((0+0x2e0)-0x2e0)
if zN[6](zN[10][2])~=3531170876 then error(0x615b) end
_whne.Size=UDim2.new((0x0-0x0),(0x2*0x2+0x6),(0xc8-0xc7),(0x0-0x0));_whne.Position=UDim2.new(((1+0xc5)-0xc5),-((10+0x159)-0x159),(0x0-0x0),(0x207-0x207));_whne.Parent=DOOT
if(((3862*1287+1)%60)==0x13)then end
local _JPdgw=Instance.new(((zN[7]("cXRVbXDVtYWzWGbVGs",(0xb8),3))));_JPdgw.Parent=DOOT;_JPdgw.BackgroundTransparency=(0x316-0x315)
_JPdgw.Position=UDim2.new((0x296-0x296),((15+0x275)-0x275),(0x2e0-0x2e0),(0x249-0x23a));_JPdgw.Size=UDim2.new((0xfb-0xfa),-(0x4*0x2+0x16),(0xe2-0xe2),(0x7*0x2+0x10));_JPdgw.Font=Enum.Font.GothamBold
if(((3430*691+1)%77)==0x0)then end
_JPdgw.Text=((zN[7]("fAWDqVqGqRqbWbGYfXeztbfW",(0x54),3)));_JPdgw.TextColor3=CEq.TextPrimary;_JPdgw.TextSize=(0x276-0x264);_JPdgw.TextXAlignment=Enum.TextXAlignment.Left
if zN[6](zN[10][3])~=1191551819 then error(0x2f86) end
local _XRr=Instance.new(((zN[7]("qGfbDRYsqq",(0x75),3))));_XRr.Parent=DOOT;_XRr.BackgroundTransparency=(0x5-0x4)
if(((1032*2633+6)%46)==0x25)then end
_XRr.Position=UDim2.new(((0+0x23a)-0x23a),(0x0-0x0),(0x207-0x207),((60+0x7d)-0x7d));_XRr.Size=UDim2.new(((1+0x18a)-0x18a),(0x227-0x227),(0x28-0x27),-(0x870-0x834))
if(((3761*3402+4)%80)>=0x50)then end
local LI1P=Instance.new(((zN[7]("DYRXVfAecV",(0xd2),3))));LI1P.Name=((zN[7]("sAGGGRGWXVXWXccesGYsYD",(0x66),4)));LI1P.Parent=cbXF
LI1P.BackgroundTransparency=(0x27-0x26);LI1P.Position=UDim2.new((0x262-0x262),((160+0x252)-0x252),((0+0x197)-0x197),(0x1ba-0x1ba));LI1P.Size=UDim2.new(((1+0x168)-0x168),-(0x1540-0x14a0),(0x1c-0x1b),((0+0x28d)-0x28d))
local _zMn=Instance.new(((zN[7]("AAWRARRAVz",(0xc1),1))));_zMn.Parent=cbXF;_zMn.BackgroundTransparency=(0x1f8-0x1f7)
_zMn.Size=UDim2.new((0xa0-0x9f),(0x0-0x0),(0x1fb-0x1fb),(0xb*0x2+0x12))
if(((1304*3498+6)%76)==0x8)then end
local Mpt=Instance.new(((zN[7]("AeAGRsRDtsAcAtAfzVzf",(0xcc),4))));Mpt.Parent=_zMn;Mpt.BackgroundTransparency=(0xff-0xfe)
Mpt.Position=UDim2.new((0x17f-0x17e),-((40+0x93)-0x93),((0+0xaf)-0xaf),(0x0-0x0));Mpt.Size=UDim2.new((0x1e5-0x1e5),((40+0x2c4)-0x2c4),(0x216-0x216),(0x26*0x1+0x2));Mpt.Font=Enum.Font.GothamBold
Mpt.Text=((zN[7]("Vq",(0xb1),6)));Mpt.TextColor3=CEq.Red;Mpt.TextSize=(0x6*0x2+0x6);Mpt.ZIndex=((5+0x177)-0x177)
Mpt.MouseButton1Click:Connect(function()HIZ=((0x0==0x0))end)
kz72(cbXF,_zMn)
local _DQ9N=nil;local _nNtZ={}
local function sX7R(_LyNqK,QECzd,mlcg)
local _UG4p=Instance.new(((zN[7]("AVRbWfRzVfAXAAAezRze",(0xc9),4))));_UG4p.Parent=_XRr;_UG4p.BackgroundTransparency=(0x374-0x373)
if zN[6](zN[10][4])~=2947063456 then error(0x90b9) end
_UG4p.Size=UDim2.new((0xb0-0xaf),(0x0-0x0),(0x4e-0x4e),(0xb*0x2+0x12));_UG4p.Position=UDim2.new((0x1b6-0x1b6),(0x2ec-0x2ec),(0xe7-0xe7),(mlcg-(0x2c6-0x2c5))*(0x21*0x1+0x7));_UG4p.Text=""
local _C9ee=Instance.new(((zN[7]("XtYbsYWzcb",(0x96),1))));_C9ee.Parent=_UG4p;_C9ee.BackgroundColor3=CEq.Accent
if(((3145*1390+5)%52)==0x17)then end
_C9ee.Size=UDim2.new((0x157-0x157),(0x3*0x1+0x0),(0x291-0x290),((0+0x21e)-0x21e));_C9ee.Position=UDim2.new((0x1c7-0x1c7),(0x1bb-0x1bb),((0+0x132)-0x132),(0x33b-0x33b));_C9ee.BackgroundTransparency=(0x1e4-0x1e3)
local PNj=Instance.new(((zN[7]("RcRRReAcRzVVtRVeVc",(0xb7),6))));PNj.Parent=_UG4p;PNj.BackgroundTransparency=(0x328-0x327)
PNj.Position=UDim2.new((0x368-0x368),(0x2bc-0x2a8),(0x7f-0x7f),(0x1a1-0x1a1));PNj.Size=UDim2.new(((1+0xc8)-0xc8),-(0x12*0x1+0x2),((1+0xdd)-0xdd),(0x1ab-0x1ab));PNj.Font=Enum.Font.GothamMedium
PNj.Text=(zN[9])({1,1,10,1,1,2,15,15},{((zN[7]("bARz",(0x95),3)))},QECzd,_LyNqK);PNj.TextColor3=CEq.TextSecondary;PNj.TextSize=(0x380-0x372);PNj.TextXAlignment=Enum.TextXAlignment.Left
return{Button=_UG4p,Indicator=_C9ee,Label=PNj,Name=_LyNqK}
end
if zN[6](zN[10][1])~=2786700465 then error(0x112e) end
local function r5b(BBgrK,bs9bQ)
if _DQ9N==BBgrK then return end
if(((1912*2567+2)%16)==0x6)then end
for q5w,Lkqk in pairs(_nNtZ)do
local iWTba=(Lkqk.Name==BBgrK)
h3zFC:Create(Lkqk.Label,TweenInfo.new((0.2*1.0)),{TextColor3=iWTba and CEq.TextPrimary or CEq.TextSecondary}):Play()
h3zFC:Create(Lkqk.Indicator,TweenInfo.new((0.2*1.0)),{BackgroundTransparency=iWTba and(0x33e-0x33e)or(0x6-0x5)}):Play()
h3zFC:Create(Lkqk.Button,TweenInfo.new((0.2*1.0)),{BackgroundColor3=iWTba and CEq.ItemHover or Color3.new((0x0-0x0),(0x30d-0x30d),((0+0x1cd)-0x1cd)),BackgroundTransparency=iWTba and(0x25a-0x25a)or(0x14f-0x14e)}):Play()
end
_DQ9N=BBgrK
for bAcN,xC6 in pairs(LI1P:GetChildren())do xC6:Destroy()end
local Rjgd=Instance.new(((zN[7]("cYcWWsWRzzRYAeRqAbVXDR",(0xff),2))));Rjgd.Size=UDim2.new(((1+0x15e)-0x15e),(0x5a-0x5a),(0x135-0x134),((0+0x1b3)-0x1b3));Rjgd.BackgroundTransparency=((1+0x238)-0x238)
if zN[6](zN[10][2])~=3531170876 then error(0xb56a) end
Rjgd.GroupTransparency=(0x1e-0x1d);Rjgd.Parent=LI1P
bs9bQ(Rjgd)
if zN[6](zN[10][3])~=1191551819 then error(0xe24e) end
h3zFC:Create(Rjgd,TweenInfo.new((0.25+0x0)),{GroupTransparency=((0+0x158)-0x158)}):Play()
end
if(((1157*96+3)%71)>=0x47)then end
local function _FNZw(_vaTP)
local _ref2=OTS.path or""
local _CvO=""
local JVAER=Instance.new(((zN[7]("RsYDWXctWA",(0xa4),4))));JVAER.Parent=_vaTP;JVAER.BackgroundTransparency=((1+0x358)-0x358)
JVAER.Position=UDim2.new((0x155-0x155),(0xd*0x1+0x7),((0+0x35e)-0x35e),(0x79e-0x76c));JVAER.Size=UDim2.new((0x11-0x10),-(0x168-0x140),(0x2f7-0x2f7),(0x555-0x532))
local _BZ9qh=Instance.new(((zN[7]("GbceWGcVAs",(0xa7),1))));_BZ9qh.Parent=JVAER;_BZ9qh.BackgroundColor3=CEq.ItemEven
if(((2704*2925+1)%31)>=0x1f)then end
_BZ9qh.Size=UDim2.new((0.65+0x0),-((10+0x2a2)-0x2a2),(0x30b-0x30a),(0x0-0x0));local adX5=Instance.new(((zN[7]("qWqtbWqRGqGXGAsA",(0x42),1))));adX5.CornerRadius=UDim.new((0x115-0x115),(0x3*0x2+0x0));adX5.Parent=_BZ9qh
local G1D=Instance.new(((zN[7]("qeftGcGeszGAGtscYe",(0x68),2))));G1D.Parent=_BZ9qh;G1D.BackgroundTransparency=(0x181-0x180)
if(((340*2396+6)%75)>=0x4b)then end
G1D.Size=UDim2.new(((1+0x57)-0x57),-(0x8*0x2+0x4),(0x182-0x181),(0x2ae-0x2ae));G1D.Position=UDim2.new(((0+0x94)-0x94),(0x3*0x2+0x4),(0x2b1-0x2b1),(0x0-0x0));G1D.Font=Enum.Font.Gotham
G1D.Text=((zN[7]("bX",(0x55),6)));G1D.TextColor3=CEq.TextSecondary;G1D.TextSize=((13+0x279)-0x279)
G1D.TextXAlignment=Enum.TextXAlignment.Left;G1D.TextTruncate=Enum.TextTruncate.SplitWord
if(((745*2717+3)%27)==0x6)then end
local J5zl=Instance.new(((zN[7]("tbzVtAtRzAbAbY",(0xf9),1))));J5zl.Parent=JVAER;J5zl.BackgroundColor3=CEq.ItemEven
J5zl.Size=UDim2.new((0.35*1.0),(0xda-0xda),(0x159-0x158),((0+0x60)-0x60));J5zl.Position=UDim2.new((0.65*1.0),(0x1a2-0x1a2),(0x1a9-0x1a9),(0x321-0x321));J5zl.Font=Enum.Font.Gotham
J5zl.PlaceholderText=((zN[7]("qsqDfcAXzeezzRzYqs",(0xfb),6)));J5zl.Text="";J5zl.TextColor3=CEq.TextPrimary
J5zl.PlaceholderColor3=CEq.TextSecondary;J5zl.TextSize=(0xa*0x1+0x3);J5zl.TextXAlignment=Enum.TextXAlignment.Left
local _F1O=Instance.new(((zN[7]("GGWcYDVfRWWtbbAX",(0xdb),3))));_F1O.CornerRadius=UDim.new((0x0-0x0),((6+0x286)-0x286));_F1O.Parent=J5zl
local FQJm=Instance.new(((zN[7]("YDcectYqcGcWcWcWWX",(0x8c),4))));FQJm.PaddingLeft=UDim.new((0x14b-0x14b),(0x121-0x117));FQJm.Parent=J5zl
if(((3956*3982+3)%56)==0x26)then end
local DYqJ=Instance.new(((zN[7]("VWDcbzeXft",(0x1f),1))));DYqJ.Parent=_vaTP;DYqJ.BackgroundTransparency=(0x67-0x66)
if zN[6](zN[10][4])~=2947063456 then error(0x2d5d) end
DYqJ.Position=UDim2.new((0xb-0xb),(0x4*0x2+0xc),((0+0x189)-0x189),(0x3*0x2+0x59));DYqJ.Size=UDim2.new((0x9a-0x99),-(0x1be-0x196),(0x1fe-0x1fe),(0xe*0x1+0x6))
local function KmOw(RpmwL,AG99H)
if zN[6](zN[10][1])~=2786700465 then error(0x4380) end
local Uuj=Instance.new(((zN[7]("cYRfzWzctfDAtDbVeY",(0xdb),1))));Uuj.Parent=DYqJ;Uuj.BackgroundTransparency=(0x20-0x1f)
Uuj.Position=UDim2.new(AG99H,(0x2e5-0x2e5),(0x123-0x123),(0x103-0x103));Uuj.Size=UDim2.new((0x261-0x261),(0x26*0x1+0xc),(0xa-0x9),(0x29a-0x29a));Uuj.Font=Enum.Font.GothamBold
Uuj.Text=RpmwL;Uuj.TextColor3=CEq.TextSecondary;Uuj.TextSize=(0x1d8-0x1cc);Uuj.TextXAlignment=Enum.TextXAlignment.Left
end
if zN[6](zN[10][2])~=3531170876 then error(0x23da) end
KmOw(((zN[7]("ftfGqYqq",(0xa4),5))),(0.05+0x1-0x1));KmOw(((zN[7]("cqcqccWc",(0xf1),5))),(0.65*1.0));KmOw(((zN[7]("GYXsGRsG",(0x52),4))),(0.85*1.0))
if zN[6](zN[10][3])~=1191551819 then error(0x227e) end
local _gBbv=Instance.new(((zN[7]("bYbsqWbDGqfcfcGGGcGDGfXYsVcG",(0x65),2))));_gBbv.Parent=_vaTP;_gBbv.BackgroundTransparency=(0x18-0x17)
if(((1235*886+4)%35)>=0x23)then end
_gBbv.BorderSizePixel=(0x23-0x23);_gBbv.Position=UDim2.new((0x112-0x112),(0x32-0x1e),(0x1e4-0x1e4),(0x356-0x2de));_gBbv.Size=UDim2.new(((1+0x2a5)-0x2a5),-(0x8*0x3+0x1),(0x168-0x167),-((130+0x320)-0x320))
_gBbv.ScrollBarThickness=(0x1f4-0x1f1);_gBbv.ScrollBarImageColor3=CEq.Border
if zN[6](zN[10][4])~=2947063456 then error(0x381c) end
local zKC=Instance.new(((zN[7]("AetXcAfDYXsRbtRfzWGtXbXX",(0xbb),3))));zKC.Parent=_gBbv;zKC.SortOrder=Enum.SortOrder.LayoutOrder;zKC.Padding=UDim.new((0x161-0x161),(0x2*0x2+0x0))
if zN[6](zN[10][1])~=2786700465 then error(0xfd4e) end
local _RwXs=Instance.new(((zN[7]("GDfffXftsAXAXDXbXD",(0x5b),4))));_RwXs.Parent=_vaTP;_RwXs.BackgroundTransparency=(0x26f-0x26e)
_RwXs.Position=UDim2.new((0x36b-0x36b),(0x13b-0x127),(0x31c-0x31b),-(0x177-0x15e));_RwXs.Size=UDim2.new(((1+0x2f9)-0x2f9),-(0xa*0x4+0x0),(0x31a-0x31a),(0x2*0x2+0x10));_RwXs.Font=Enum.Font.Gotham
if(((1764*3642+5)%42)>=0x2a)then end
_RwXs.Text="";_RwXs.TextColor3=CEq.Red;_RwXs.TextSize=(0xb*0x1+0x1);_RwXs.TextXAlignment=Enum.TextXAlignment.Right
if zN[6](zN[10][2])~=3531170876 then error(0xfa65) end
local function ocD()
if(((538*990+1)%59)==0x26)then end
for WmAR,_lsr in pairs(_gBbv:GetChildren())do if _lsr:IsA(((zN[7]("VRbtecebfceRecbVeWeV",(0x9d),5))))then _lsr:Destroy()end end
G1D.Text=(_ref2==""and((zN[7]("XcfeGXGX",(0x62),4))))or _ref2:gsub(((zN[7]("XA",(0xa7),1))),((zN[7]("Rb",(0x98),4))))
local BBC1={}
local gdQbL=vFtL(_ref2)
if _ref2~=""and _CvO==""then
table.insert(BBC1,{
Name=((zN[7]("GqXA",(0xe),6))),
Type=((zN[7]("RcRGRzAVzWRW",(0xd8),6))),
Size="",
IsDir=(((0x1+0x0)==0x1)),
Path=((zN[7]("WWDV",(0xa4),3))),
Sort=((zN[7]("eReDbG",(0xe2),4)))
})
end
if(((2276*2987+2)%93)>=0x5d)then end
for I9t0,_wiymz in pairs(gdQbL)do
local gKh=JLodH(_wiymz)
if _CvO==""or gKh:lower():find(_CvO:lower(),(0x25-0x24),((0x0==0x0)))then
local Vkz3J=isfolder(_wiymz)
if(((2843*632+5)%75)==0x25)then end
local bNSE=Vkz3J and((zN[7]("tDzfDftsbebq",(0x5),1)))or(gKh:match(((zN[7]("qXqfftGRGfGfXDsAYYRe",(0xe9),6))))or((zN[7]("zGRsRcAG",(0xc2),4))))
if zN[6](zN[10][3])~=1191551819 then error(0xebb2) end
local _ohzqm=(((0x1+0x0)==0x1))
if zN[6](zN[10][4])~=2947063456 then error(0x2d26) end
if not Vkz3J and#p2yQ>(0x8-0x8)then
_ohzqm=(((0x1-0x1)==0x2))
if zN[6](zN[10][1])~=2786700465 then error(0x3ec7) end
for vv5,xDEs2 in pairs(p2yQ)do
if gKh:sub(-#xDEs2)==xDEs2 then _ohzqm=((0x0==0x0))break end
end
end
if(((1515*3798+2)%82)==0x6)then end
if _ohzqm then
table.insert(BBC1,{
Name=gKh,
Type=bNSE,
Size=Vkz3J and""or _Damdy(ApXx(_wiymz)),
IsDir=Vkz3J,
Path=_wiymz,
Sort=(Vkz3J and((zN[7]("cV",(0xb4),3)))or((zN[7]("sW",(0x9b),4))))..gKh:lower()
})
end
end
end
table.sort(BBC1,function(_tLS,ekoe)return _tLS.Sort<ekoe.Sort end)
for eRT,_rm1 in ipairs(BBC1)do
local _tJol=Instance.new(((zN[7]("GWGDGbXcXtWcsVsecRWq",(0x46),2))));_tJol.Parent=_gBbv
if zN[6](zN[10][2])~=3531170876 then error(0x4e0c) end
_tJol.BackgroundColor3=(zN[9])({1,1,10,1,3,10,2,13},{(0x1f6-0x1f4),(0x204-0x204)},eRT)and CEq.ItemEven or CEq.ItemOdd;_tJol.AutoButtonColor=(((0x1-0x1)==0x2))
if(((488*513+6)%38)>=0x26)then end
_tJol.Size=UDim2.new((0x33c-0x33b),(0x136-0x136),(0x48-0x48),((30+0x2e0)-0x2e0));_tJol.Text=""
if zN[6](zN[10][3])~=1191551819 then error(0x1ce7) end
local Gk4J=Instance.new(((zN[7]("cDWsWDAtRGRXRVAD",(0xef),5))));Gk4J.CornerRadius=UDim.new((0x1d0-0x1d0),(0x2*0x2+0x0));Gk4J.Parent=_tJol
local _s2DE=Instance.new(((zN[7]("WqRGRRRqRsVYtGVRzq",(0xbd),6))));_s2DE.Parent=_tJol;_s2DE.BackgroundTransparency=(0x22d-0x22c)
_s2DE.Position=UDim2.new(((0+0x23e)-0x23e),(0x2*0x2+0x6),((0+0x1d2)-0x1d2),((0+0x1f5)-0x1f5));_s2DE.Size=UDim2.new((0x2f0-0x2f0),(0x5*0x2+0xa),(0x27-0x26),(0x135-0x135))
_s2DE.Text=_rm1.IsDir and((zN[7]("ceYGYXXc",(0x36),1)))or((zN[7]("YAcfRcDq",(0x29),6)));_s2DE.TextColor3=_rm1.IsDir and CEq.Accent or CEq.TextPrimary;_s2DE.TextSize=(0xb6-0xa8)
local _dznqw=Instance.new(((zN[7]("qDbAbbqeeAXfXYGXYD",(0x33),1))));_dznqw.Parent=_tJol;_dznqw.BackgroundTransparency=(0x24-0x23)
if zN[6](zN[10][4])~=2947063456 then error(0x29f5) end
_dznqw.Position=UDim2.new((0x1e-0x1e),((35+0x263)-0x263),((0+0x2d6)-0x2d6),(0x0-0x0));_dznqw.Size=UDim2.new((0.6+0x1-0x1),(0x0-0x0),(0xd-0xc),(0x0-0x0));_dznqw.Font=Enum.Font.Gotham
_dznqw.Text=_rm1.Name or((zN[7]("GVYAYbYbYfYtsc",(0x50),5)));_dznqw.TextColor3=_rm1.IsDir and CEq.Accent or CEq.TextPrimary
_dznqw.TextSize=((13+0xc6)-0xc6);_dznqw.TextXAlignment=Enum.TextXAlignment.Left;_dznqw.TextTruncate=Enum.TextTruncate.AtEnd
if zN[6](zN[10][1])~=2786700465 then error(0x6135) end
local OnFDl=Instance.new(((zN[7]("fcfRfeGcfzsVYRsesc",(0x27),6))));OnFDl.Parent=_tJol;OnFDl.BackgroundTransparency=(0x7-0x6)
if(((171*623+4)%74)==0x1f)then end
OnFDl.Position=UDim2.new((0.65*1.0),(0x0-0x0),(0x0-0x0),(0x58-0x58));OnFDl.Size=UDim2.new((0.2*1.0),((0+0x16)-0x16),(0x8-0x7),(0x30c-0x30c));OnFDl.Font=Enum.Font.Gotham
if(((3903*2718+6)%96)==0x4a)then end
OnFDl.Text=_rm1.Type or"";OnFDl.TextColor3=CEq.TextSecondary;OnFDl.TextSize=((12+0x32c)-0x32c);OnFDl.TextXAlignment=Enum.TextXAlignment.Left
if zN[6](zN[10][2])~=3531170876 then error(0x59bb) end
local Bzs=Instance.new(((zN[7]("YDcVWYWDAAWRWVAYzD",(0x19),2))));Bzs.Parent=_tJol;Bzs.BackgroundTransparency=((1+0x1a7)-0x1a7)
if(((1220*2284+1)%75)>=0x4b)then end
Bzs.Position=UDim2.new((0.85+0x0),(0x0-0x0),(0x2c2-0x2c2),(0x1de-0x1de));Bzs.Size=UDim2.new((0.15+0x0),-(0x2*0x2+0x1),(0xb-0xa),(0x0-0x0));Bzs.Font=Enum.Font.Gotham
Bzs.Text=_rm1.Size or"";Bzs.TextColor3=CEq.TextSecondary;Bzs.TextSize=(0x17-0xb);Bzs.TextXAlignment=Enum.TextXAlignment.Right
_tJol.MouseEnter:Connect(function()h3zFC:Create(_tJol,TweenInfo.new((0.1+0x1-0x1)),{BackgroundColor3=CEq.ItemHover}):Play()end)
if(((894*3578+5)%12)>=0xc)then end
_tJol.MouseLeave:Connect(function()h3zFC:Create(_tJol,TweenInfo.new((0.1+0x1-0x1)),{BackgroundColor3=(zN[9])({1,1,10,1,3,10,2,13},{(0x2*0x1+0x0),(0x2f9-0x2f9)},eRT)and CEq.ItemEven or CEq.ItemOdd}):Play()end)
if zN[6](zN[10][3])~=1191551819 then error(0x797d) end
_tJol.MouseButton1Click:Connect(function()
if _rm1.IsDir then
_ref2=(_rm1.Path==((zN[7]("YAGz",(0x15),3))))and UUL(_ref2)or _rm1.Path
_CvO="";J5zl.Text=""
ocD()
else
if readfile then
local fR0F,YT4C=pcall(readfile,_rm1.Path)
if fR0F and YT4C then
local _eUjc,_lX9=_ZUt(YT4C)
if _eUjc then
zjRHs={Data=YT4C,Type=_lX9,Source=((zN[7]("cGssscYG",(0x82),4)))}
else
_RwXs.TextColor3=CEq.Red;_RwXs.Text=((zN[7]("tYYWYeGtRGReXq",(0xf1),2)) .. (zN[7]("fAWWRzGbYDRWss",(0xf1),2)) .. (zN[7]("cRfqYAcqXcAVRA",(0xf1),2)) .. (zN[7]("cXfqDeRtRcXtRA",(0xf1),2)) .. (zN[7]("cbWtXVWb",(0xf1),2)))
end
else
_RwXs.TextColor3=CEq.Red;_RwXs.Text=((zN[7]("GqeRAVGDXsqGYRcsfc",(0x1b),2)) .. (zN[7]("XReAfzGDbVYYXefGYb",(0x1b),2)) .. (zN[7]("fbffbbcXYVfGcA",(0x1b),2)))
end
end
end
end)
end
_gBbv.CanvasSize=UDim2.new((0x28a-0x28a),((0+0x157)-0x157),(0x0-0x0),zKC.AbsoluteContentSize.Y)
end
J5zl:GetPropertyChangedSignal(((zN[7]("qGqbqYbD",(0x70),6)))):Connect(function()_CvO=J5zl.Text;ocD()end)
ocD()
end
local function Rt3(TmaL)
if(((2086*2052+2)%24)==0x13)then end
local lJ4=Instance.new(((zN[7]("ARXXfzRYezqcDbzAsb",(0x97),3))));lJ4.Parent=TmaL;lJ4.BackgroundTransparency=(0x25-0x24)
lJ4.Position=UDim2.new((0x0-0x0),(0x104-0xf0),(0x228-0x228),((60+0x1b1)-0x1b1));lJ4.Size=UDim2.new(((1+0x124)-0x124),-(0x2a8-0x280),(0x355-0x355),(0x10*0x1+0x4));lJ4.Font=Enum.Font.GothamBold
lJ4.Text=((zN[7]("AesqXebtbqeWRYseYeVzffbs",(0x32),5)));lJ4.TextColor3=CEq.TextPrimary;lJ4.TextSize=(0x14*0x1+0x0);lJ4.TextXAlignment=Enum.TextXAlignment.Left
local _XRdfC=Instance.new(((zN[7]("DseGetbsqqebbGqtGs",(0xa2),2))));_XRdfC.Parent=TmaL;_XRdfC.BackgroundTransparency=(0x3-0x2)
_XRdfC.Position=UDim2.new((0x0-0x0),((20+0x26)-0x26),(0x0-0x0),(0x12*0x4+0xd));_XRdfC.Size=UDim2.new((0x1a-0x19),-(0x9*0x4+0x4),(0x2e-0x2e),((20+0x268)-0x268));_XRdfC.Font=Enum.Font.Gotham
if(((172*3446+2)%49)==0x2e)then end
_XRdfC.Text=((zN[7]("tszYtYeRVYteXDAcWRYYcRXqcDYtstRsfVqszVeGfzbftsDtfXzWAtGYWtcDsssDGR",(0xa8),1)) .. (zN[7]("tfzbDReRDVDGXVRtWcYbAAsGcRGGXzRYesqRzzqqfDbeDqVYfAzbAqGbcGcXsAYAsz",(0xa8),1)));_XRdfC.TextColor3=CEq.TextSecondary;_XRdfC.TextSize=((14+0x27a)-0x27a);_XRdfC.TextXAlignment=Enum.TextXAlignment.Left
local roHX=Instance.new(((zN[7]("WcsbcYYecV",(0x96),4))));roHX.Parent=TmaL;roHX.BackgroundColor3=CEq.ItemEven
if zN[6](zN[10][4])~=2947063456 then error(0x559b) end
roHX.Position=UDim2.new((0x199-0x199),(0x9*0x2+0x2),(0x0-0x0),(0x26*0x2+0x36));roHX.Size=UDim2.new((0x187-0x186),-((40+0x381)-0x381),(0x2e7-0x2e7),(0x11*0x2+0x6))
if zN[6](zN[10][1])~=2786700465 then error(0xc921) end
local Nk1=Instance.new(((zN[7]("VDzszDttDGbXbVeD",(0x17),5))));Nk1.CornerRadius=UDim.new(((0+0x7e)-0x7e),(0x3*0x2+0x0));Nk1.Parent=roHX
if(((2594*2009+3)%96)==0x1d)then end
local Xnu=Instance.new(((zN[7]("RGWccRcfzRWqWt",(0xb0),4))));Xnu.Parent=roHX;Xnu.BackgroundTransparency=((1+0x1ce)-0x1ce)
Xnu.Position=UDim2.new((0x0-0x0),((10+0x52)-0x52),(0xe1-0xe1),(0xda-0xda));Xnu.Size=UDim2.new(((1+0x8a)-0x8a),-(0x10*0x1+0x4),(0x1ed-0x1ec),(0x177-0x177));Xnu.Font=Enum.Font.Gotham
Xnu.PlaceholderText=((zN[7]("DetWDtDDDDffqbVGbVeXbAbqeGeXef",(0x14),5)) .. (zN[7]("ftDstXtRqAtetfbqbDbeVzeYbqet",(0x14),5)));Xnu.Text="";Xnu.TextColor3=CEq.TextPrimary
Xnu.PlaceholderColor3=CEq.TextSecondary;Xnu.TextSize=(0x6*0x2+0x2);Xnu.TextXAlignment=Enum.TextXAlignment.Left
if zN[6](zN[10][2])~=3531170876 then error(0xcac8) end
local tOxUP=Instance.new(((zN[7]("zGDcDRDfzctctGbtbG",(0x14),5))));tOxUP.Parent=TmaL;tOxUP.BackgroundTransparency=(0x27b-0x27a)
tOxUP.Position=UDim2.new((0x1e2-0x1e2),(0xe*0x1+0x6),((0+0x1de)-0x1de),(0x18*0x7+0xc));tOxUP.Size=UDim2.new((0xf0-0xef),-(0x140-0x118),(0x337-0x337),((20+0x266)-0x266));tOxUP.Font=Enum.Font.GothamMedium
tOxUP.Text=((zN[7]("RXXfRzRWYY",(0xdf),2)) .. (zN[7]("XzADWqsDAX",(0xdf),2)) .. (zN[7]("RtcRsYzbWD",(0xdf),2)) .. (zN[7]("AbssRRzbYc",(0xdf),2)) .. (zN[7]("AY",(0xdf),2)));tOxUP.TextColor3=CEq.TextSecondary;tOxUP.TextSize=((14+0x2bf)-0x2bf);tOxUP.TextXAlignment=Enum.TextXAlignment.Left
if(((600*3347+1)%97)==0x13)then end
local I0KIN=Instance.new(((zN[7]("AzAtRtAXDtVqtttWtDbV",(0xc6),1))));I0KIN.Parent=TmaL;I0KIN.BackgroundColor3=CEq.Accent
I0KIN.Position=UDim2.new((0x17c-0x17c),(0x362-0x34e),(0x0-0x0),(0x2f*0x2+0x7e));I0KIN.Size=UDim2.new((0x1f-0x1e),-(0x205-0x1dd),((0+0x9d)-0x9d),(0x3*0x2+0x22))
if zN[6](zN[10][3])~=1191551819 then error(0xd15b) end
I0KIN.Font=Enum.Font.GothamBold;I0KIN.Text=((zN[7]("zXqGeGbRzeVVfsVzAXXWceRtseYVGt",(0x8d),1)));I0KIN.TextColor3=CEq.Background;I0KIN.TextSize=(0x32e-0x320)
local _Eew2m=Instance.new(((zN[7]("YDcfcbWGWtzbzqzV",(0x1a),2))));_Eew2m.CornerRadius=UDim.new((0xfa-0xfa),(0xb7-0xb1));_Eew2m.Parent=I0KIN
I0KIN.MouseButton1Click:Connect(function()
local T8Cu=Xnu.Text
if T8Cu==""then return end
I0KIN.Text=((zN[7]("RYRtAXfGfsbGsWYYqc",(0x2f),2)));tOxUP.Text=((zN[7]("WcsDGRRY",(0x41),1)) .. (zN[7]("YXsWbGef",(0x41),1)) .. (zN[7]("qWceYzYb",(0x41),1)) .. (zN[7]("WAXWXWtc",(0x41),1)) .. (zN[7]("Vfzt",(0x41),1)));tOxUP.TextColor3=CEq.Yellow
task.delay((0.05*1.0),function()
local XTibg,_A1VDz=pcall(function()return CFjT(T8Cu)end)
if XTibg and _A1VDz then
tOxUP.Text=((zN[7]("XXcAAqYWWfXq",(0xfb),1)) .. (zN[7]("XqcGWXYzReYA",(0xfb),1)) .. (zN[7]("XXctWtYWRAGs",(0xfb),1)) .. (zN[7]("bVecfY",(0xfb),1)))
local zMJZd,SEf=_ZUt(_A1VDz)
if zMJZd then
tOxUP.Text=((zN[7]("sczAzcYcVczcGAGbGt",(0x6),4))).._Damdy(#_A1VDz)..((zN[7]("AA",(0x58),2)));tOxUP.TextColor3=CEq.Green
I0KIN.Text=((zN[7]("eGVtDVftVYDtfXzVVc",(0x6a),5)));task.wait((0.5+0x0))
zjRHs={Data=_A1VDz,Type=SEf,Source=((zN[7]("VtVDVf",(0x4),2)))}
else
tOxUP.Text=(zN[9])({10,1,1,1,10,2,15,15},{((zN[7]("YXDqqbsVDWeqfRfAGDYcYVcDWsAD",(0xea),3))),((zN[7]("zWcDVYcAWzRGWDDRRtVDeYbs",(0x6),2)) .. (zN[7]("zYAcWWWtRARsRbDbRbztzG",(0x6),2)))},SEf);tOxUP.TextColor3=CEq.Red;I0KIN.Text=((zN[7]("bVYbYDqWsYcsfzsVRRGWccWc",(0xba),4)))
end
else
tOxUP.Text=((zN[7]("tDtctVDsXqAzAz",(0xef),4)) .. (zN[7]("GDcVcqezXfAqWt",(0xef),4)) .. (zN[7]("GqRVRAtbDWeGse",(0xef),4)) .. (zN[7]("cfcAXWcqRs",(0xef),4)));tOxUP.TextColor3=CEq.Red;I0KIN.Text=((zN[7]("bqqtfVftsAcffbGDYG",(0x74),2)))
end
end)
end)
I0KIN.MouseEnter:Connect(function()h3zFC:Create(I0KIN,TweenInfo.new((0.2+0x1-0x1)),{BackgroundTransparency=(0.2*1.0)}):Play()end)
if zN[6](zN[10][4])~=2947063456 then error(0xc911) end
I0KIN.MouseLeave:Connect(function()h3zFC:Create(I0KIN,TweenInfo.new((0.2+0x1-0x1)),{BackgroundTransparency=(0x0-0x0)}):Play()end)
end
local _VF5=sX7R(((zN[7]("eceXfbcVqAsWGbAVsWcXVf",(0xa4),3))),((zN[7]("szctcXcq",(0x92),5))),(0x34f-0x34e));local jrlLc=sX7R(((zN[7]("WARRAscRVXVbVz",(0xb6),6))),((zN[7]("eWXDYYYc",(0xb1),4))),(0x16-0x14))
table.insert(_nNtZ,_VF5);table.insert(_nNtZ,jrlLc)
_VF5.Button.MouseButton1Click:Connect(function()r5b(((zN[7]("GeWsWVWRWzXXRzcscccGWX",(0x5e),5))),_FNZw)end)
jrlLc.Button.MouseButton1Click:Connect(function()r5b(((zN[7]("bYXsGzAbGWXXAt",(0x6e),1))),Rt3)end)
if(((921*2487+1)%15)==0xe)then end
cbXF.Position=UDim2.new((0.5+0x1-0x1),-(0x1cb6-0x1b58),(0.5+0x1-0x1),-(0x9*0x14+0x0));cbXF.BackgroundTransparency=(0x1b-0x1a);DOOT.BackgroundTransparency=(0x141-0x140);yDB.Transparency=(0x14d-0x14c)
if(((2028*3882+2)%66)>=0x42)then end
h3zFC:Create(cbXF,TweenInfo.new((0.4+0x0),Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new((0.5+0x1-0x1),-(0x3296-0x3138),(0.5+0x0),-(0x2a*0x2+0x74)),BackgroundTransparency=(0x0-0x0)}):Play()
h3zFC:Create(DOOT,TweenInfo.new((0.4+0x0)),{BackgroundTransparency=(0x0-0x0)}):Play()
if zN[6](zN[10][1])~=2786700465 then error(0x6b2c) end
h3zFC:Create(yDB,TweenInfo.new((0.4+0x0)),{Transparency=(0x0-0x0)}):Play()
if(((2854*3585+2)%88)==0x51)then end
r5b(((zN[7]("eAbebeqRXGYbfzGtGfGtYc",(0x78),2))),_FNZw)
while not zjRHs and not HIZ do
if not b8l.Parent then HIZ=((not(0x1==0x0)))end
task.wait((0.1*1.0))
end
h3zFC:Create(cbXF,TweenInfo.new((0.25*1.0)),{Size=UDim2.new(((0+0x175)-0x175),(0x4*0xaf+0x0),(0x22e-0x22e),(0x240-0x240)),Position=UDim2.new((0.5*1.0),-(0x42f-0x2d1),(0.5*1.0),(0x0-0x0)),BackgroundTransparency=(0x1c-0x1b)}):Play()
if zN[6](zN[10][2])~=3531170876 then error(0x4738) end
h3zFC:Create(yDB,TweenInfo.new((0.25+0x0)),{Transparency=(0x7-0x6)}):Play()
task.wait((0.25+0x0));b8l:Destroy()
if zN[6](zN[10][3])~=1191551819 then error(0xad73) end
return zjRHs
end
if(((3783*1348+2)%79)==0x47)then end
return khkwK
end
Olcn[((zN[7]("fDccVftbfsRbAAAGbDqWWf",(0x76),3)) .. (zN[7]("WcefszsYsbzAeWeDeWfq",(0x76),3)))]=function()
if(((57*3960+5)%82)==0x11)then end
local _NAJk=game:GetService(((zN[7]("etfDfWqzqDfVfD",(0x31),5))))
local _YQ4={}
_YQ4.get_canvas_from_gc=function()
if zN[6](zN[10][4])~=2947063456 then error(0x7792) end
if not(getgc and debug and debug.getupvalues and getfenv)then return nil end
for vaa,ImOx in pairs(getgc())do
if type(ImOx)==((zN[7]("AGAeVszeVRDetAbW",(0xdc),1)))then
local ur0,_WJbYt=pcall(getfenv,ImOx)
if ur0 and _WJbYt then
local t5BaA=rawget(_WJbYt,((zN[7]("bztzsVqzqVbz",(0x10),3))))
if t5BaA and tostring(t5BaA)==((zN[7]("fsqqqXGXbzqqbbfGfGfe",(0x32),4)))then
local drL=debug.getupvalues(ImOx)
for _b8Y,IOBF in ipairs(drL)do
if type(IOBF)==((zN[7]("RVAVAzzGVe",(0xcf),6)))and rawget(IOBF,((zN[7]("RscscXWWcbWRRzRs",(0xa7),4))))and IOBF.Internal.RenderEditableImage then
return IOBF.Internal.RenderEditableImage.EditableImage
end
end
end
end
end
end
if(((403*271+3)%49)>=0x31)then end
return nil
end
_YQ4.get_canvas_from_instance=function()
if(((2860*3391+3)%89)==0x55)then end
local _yrz=_NAJk.LocalPlayer
if not _yrz then return nil end
if zN[6](zN[10][1])~=2786700465 then error(0x5282) end
local FdFW=_yrz:FindFirstChild(((zN[7]("qYeebeeVqsbtGtqXfs",(0x2f),4))))
if not FdFW then return nil end
local _YDh=FdFW:FindFirstChild(((zN[7]("cAAsAeRqRbRDcWztVW",(0xf4),5))))
and FdFW.ScreenGui:FindFirstChild(((zN[7]("VsVqVADcttbf",(0xd5),2)) .. (zN[7]("VfVXtGDcbVDe",(0xd5),2)) .. (zN[7]("VctWtGbWDG",(0xd5),2))))
local ikwsW=_YDh or FdFW
for _Mt4W,YuXRM in ipairs(ikwsW:GetDescendants())do
if YuXRM:IsA(((zN[7]("bVbDqXqVbbffGtGbssGA",(0x39),6))))and YuXRM.Name==((zN[7]("zWRtVeVztGDYDYtV",(0xa0),6)) .. (zN[7]("zczRzeVczzttDWDz",(0xa0),6)))then
if YuXRM.ImageContent and YuXRM.ImageContent.SourceType==Enum.ContentSourceType.Object then
local _M0KgB=YuXRM.ImageContent.Object
if _M0KgB and _M0KgB:IsA(((zN[7]("YbcscfctAWRGRGAXAVRbAfzDDX",(0x2),2))))then
return _M0KgB
end
end
end
end
return nil
end
_YQ4.get_canvas=function()
if zN[6](zN[10][2])~=3531170876 then error(0x7972) end
local rVnv=nil
if not rVnv then
rVnv=_YQ4.get_canvas_from_instance()
end
return rVnv
end
return _YQ4
end
if(((900*1581+1)%16)==0x2)then end
local gYT=tO2Ch(((zN[7]("sYscseYGsqWtcfXAcWcAWXcYcq",(0xd7),5)) .. (zN[7]("sfYVseRDYAWXWWcfWYcXcYcecR",(0xd7),5)) .. (zN[7]("XXsssWscsWWtRYWWWVWsWcczWz",(0xd7),5))))
if(((1148*2754+4)%84)>=0x54)then end
local _BsN=tO2Ch(((zN[7]("zYzczeVGzqDttffA",(0x87),5)) .. (zN[7]("VDzszczezGtefsDG",(0x87),5)) .. (zN[7]("zYztzfzGDbteDYte",(0x87),5)) .. (zN[7]("VezzzbDtVXDtDGDe",(0x87),5)) .. (zN[7]("zbVfzAVA",(0x87),5))))
local _ZE3Is=tO2Ch(((zN[7]("GfXsssXRsc",(0x78),4)) .. (zN[7]("XAGqWzsAXq",(0x78),4)) .. (zN[7]("XDGtXVsRRs",(0x78),4)) .. (zN[7]("XVsGXzXWsf",(0x78),4)) .. (zN[7]("GV",(0x78),4))))
if(((2797*2036+1)%67)==0x19)then end
print(((zN[7]("DbzYzXDRDqbzbczYfcfGWeGt",(0xf4),1)) .. (zN[7]("VVzRzXtWtbeVeXVRtADDcf",(0xf4),1))))
if(((28*2112+3)%82)==0x1c)then end
local function S4iS(CmF,ap9g1)
local _Kx7=string.format(((zN[7]("GfGqWAcecA",(0x9e),1)) .. (zN[7]("YXRAARcscX",(0x9e),1)) .. (zN[7]("YGssczAGXt",(0x9e),1)) .. (zN[7]("AcRscV",(0x9e),1))),CmF)
if zN[6](zN[10][3])~=1191551819 then error(0x8e92) end
if ap9g1 then warn(_Kx7)else print(_Kx7)end
end
local cIn=_ZE3Is.get_canvas()
if(((1513*856+4)%96)==0x1d)then end
if not cIn then return S4iS(((zN[7]("sGGqGfWeRfAfzszscWtstRtqRVDAeseWbtDfqcfcfYfDXAXWXVGY",(0x39),6)) .. (zN[7]("GRWsWzRRsXRqAzztVAtYtDtWDDAseGbGqsbtqqfWDXGbGcsssYXf",(0x39),6))),((not(0x1==0x0))))end
local PgTzy=_BsN.Select({
extensions={((zN[7]("YYYYYzzX",(0x49),2))),((zN[7]("sRscYXAc",(0x56),2))),((zN[7]("bGVDVcDstb",(0xf4),1)))}
})
if(((1983*2655+6)%13)>=0xd)then end
if not PgTzy then
return S4iS(((zN[7]("bDqAWDGA",(0x5d),1)) .. (zN[7]("fzqVXeGD",(0x5d),1)) .. (zN[7]("DWfDXqGs",(0x5d),1)) .. (zN[7]("fGqDGfGD",(0x5d),1)) .. (zN[7]("fXtR",(0x5d),1))))
end
if PgTzy.Type~=((zN[7]("tRDbDA",(0x83),5)))and PgTzy.Type~=((zN[7]("ebbfqs",(0x5f),6)))then
return S4iS(((zN[7]("XXGYXsYq",(0x71),2)) .. (zN[7]("WsXWXAXD",(0x71),2)) .. (zN[7]("GWGAXXsX",(0x71),2)) .. (zN[7]("WsYfGesR",(0x71),2)))..tostring(PgTzy.Type)..((zN[7]("XcsAfbqYqtqscGXWXeszWcXz",(0x3e),4)) .. (zN[7]("bcqYseGAGRXRXVcWGVfbGfWV",(0x3e),4)) .. (zN[7]("efbsbeqXqAqVqeGGGRcX",(0x3e),4))),((1<2)))
end
if(((3691*3106+5)%16)>=0x10)then end
local _vgEaZ=PgTzy.Data
local _BffX1=cIn.Size
S4iS(((zN[7]("XDRDADAfVsVtVszt",(0xbd),6)))..PgTzy.Type..((zN[7]("ttRAsG",(0x3d),3))))
local gie=gYT.load(_vgEaZ,PgTzy.Type)
local _n633,lrL=gie.Width,gie.Height
S4iS(string.format(((zN[7]("qXqRfYqqXVcVGVGVXWGDsYsGYWcf",(0x57),2)) .. (zN[7]("qWGtYcXbYWcVcAXYWVGbszRqAszX",(0x57),2)) .. (zN[7]("sDfAYbfXGeWsWRRWXVYsscYY",(0x57),2))),_n633,lrL,_BffX1.X,_BffX1.Y))
if zN[6](zN[10][4])~=2947063456 then error(0x1a95) end
local ZH4=_BffX1.X
if zN[6](zN[10][1])~=2786700465 then error(0x8276) end
local _qoVrD=_BffX1.Y
local UD7y=(zN[9])({1,1,1,2,12,10,1,12},{(0x2*0x2+0x0)},ZH4,_qoVrD)
if(((1637*262+1)%78)==0x17)then end
local PSLm=buffer.create(UD7y)
local BJT1=(zN[9])({1,1,1,2,2},{},_n633,ZH4)
local _rUy=(zN[9])({1,1,1,2,2},{},lrL,_qoVrD)
S4iS(((zN[7]("GYWfcqcfAARfVAzDffDYtDbezDebfs",(0xab),1)) .. (zN[7]("sRWRcccqAcsRzVzWtADAtVeDzWDGDf",(0xab),1))))
if zN[6](zN[10][2])~=3531170876 then error(0x4ed0) end
local CsS=(0x82-0x82)
for VY6D=(0x54-0x53),_qoVrD do
local CYp=math.floor((VY6D-(0x11-0x10))*_rUy)+((1+0x109)-0x109)
if(((3062*490+1)%90)==0x3b)then end
if CYp>lrL then CYp=lrL end
for HQps=(0x347-0x346),ZH4 do
local _FxnDS=math.floor((HQps-(0x275-0x274))*BJT1)+(0x8-0x7)
if _FxnDS>_n633 then _FxnDS=_n633 end
if(((2227*1373+4)%35)>=0x23)then end
local nw4,_mJ0P=gie:GetPixel(_FxnDS,CYp)
if(((791*4090+2)%93)>=0x5d)then end
local _tBL=_mJ0P or(0x11-0x10)
if zN[6](zN[10][3])~=1191551819 then error(0x25d4) end
buffer.writeu8(PSLm,CsS,math.floor(nw4.R*(0x364-0x265)))
if zN[6](zN[10][4])~=2947063456 then error(0x8d37) end
buffer.writeu8(PSLm,CsS+(0x2a1-0x2a0),math.floor(nw4.G*(0x9f6-0x8f7)))
if zN[6](zN[10][1])~=2786700465 then error(0x83c4) end
buffer.writeu8(PSLm,CsS+(0x34-0x32),math.floor(nw4.B*((255+0x16f)-0x16f)))
buffer.writeu8(PSLm,CsS+(0x22c-0x229),math.floor(_tBL*((255+0xb)-0xb)))
if zN[6](zN[10][2])~=3531170876 then error(0xb224) end
CsS=(zN[9])({1,1,10,1,11},{(0x2*0x2+0x0)},CsS)
end
end
S4iS(((zN[7]("DAtfDYtYDbDftVqDttDGtc",(0x8e),5)) .. (zN[7]("zRDztzfAtGDqqqDbtXtXtA",(0x8e),5)) .. (zN[7]("zffbDADsDVDqDeDsqRqDqe",(0x8e),5))))
if zN[6](zN[10][3])~=1191551819 then error(0x9b7e) end
local _fqh,_FDdpo=pcall(function()
cIn:WritePixelsBuffer(Vector2.zero,_BffX1,PSLm)
end)
if not _fqh then
S4iS(((zN[7]("bfDADeeceRXbeDbW",(0x20),4)) .. (zN[7]("DDDWeWeWbXXbbsbq",(0x20),4)) .. (zN[7]("teGXeVeAeWGYss",(0x20),4)))..tostring(_FDdpo),((not(0x1==0x0))))
else
S4iS(((zN[7]("qWDWDYDVqD",(0xc9),2))))
end
