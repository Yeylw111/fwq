--[[ This file is protected by ylw ]]
local NiD={}
NiD[1],NiD[2],NiD[3]=string.byte,string.char,table.concat
NiD[4]=(function()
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
NiD[6]=function(s)
local h=0
for i=1,#s do h=(h*131+NiD[1](s,i))%0x100000000 end
return h%0x100000000
end
NiD[5]={}
do local t="fVstqGRXecDYAzWb" for i=1,#t do NiD[5][NiD[1](t,i)]=i-1 end end
NiD[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=NiD[2](NiD[4](NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=NiD[2]((NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=NiD[4](NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)],(k*j)%256) o[j]=NiD[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=NiD[2]((NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=NiD[2](NiD[4](NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=NiD[5][NiD[1](s,i*2-1)]*16+NiD[5][NiD[1](s,i*2)] o[j]=NiD[2]((255-((e-(k+j*9)%256))%256)) end
end
return NiD[3](o)
end
NiD[9]=function(stk,_rH,...)
local Y1={}
local _hd6=0
local _HH8={...}
local _lk=1
while _lk<=#stk do
local iN4=stk[_lk]
if iN4==18 then _lk=_lk+1 _hd6=_hd6+1 Y1[_hd6]=_rH[stk[_lk]]
elseif iN4==4 then _lk=_lk+1 _hd6=_hd6+1 Y1[_hd6]=_HH8[stk[_lk]]
elseif iN4==1 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]+Y1[_hd6+1]
elseif iN4==19 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]-Y1[_hd6+1]
elseif iN4==11 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]*Y1[_hd6+1]
elseif iN4==5 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]/Y1[_hd6+1]
elseif iN4==3 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]%Y1[_hd6+1]
elseif iN4==6 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]//Y1[_hd6+1]
elseif iN4==2 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]^Y1[_hd6+1]
elseif iN4==15 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]..Y1[_hd6+1]
elseif iN4==16 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]==Y1[_hd6+1]
elseif iN4==17 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]~=Y1[_hd6+1]
elseif iN4==7 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]<Y1[_hd6+1]
elseif iN4==10 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]<=Y1[_hd6+1]
elseif iN4==9 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]>Y1[_hd6+1]
elseif iN4==8 then _hd6=_hd6-1 Y1[_hd6]=Y1[_hd6]>=Y1[_hd6+1]
elseif iN4==14 then Y1[_hd6]=-Y1[_hd6]
elseif iN4==12 then Y1[_hd6]=not Y1[_hd6]
elseif iN4==13 then Y1[_hd6]=#Y1[_hd6]
end
_lk=_lk+1
end
return Y1[_hd6]
end
do
local ok3,b=pcall(function() return NiD[1]("A",1)==65 and NiD[2](66)=="B" and NiD[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3e1c) end
end
NiD[10]={"0da0ce9be17ed724550dc35e","d8664bbfd60c0a532b9","f9033c7c0f0133731acd9ba7677","21a49c0c29875a486c108968a4","1be9e0fd69dc15e4d"}
if NiD[6](NiD[10][1])~=872724729 or NiD[6](NiD[10][2])~=3934860659 or NiD[6](NiD[10][3])~=2349058505 or NiD[6](NiD[10][4])~=3031674283 or NiD[6](NiD[10][5])~=1338198929 then error(0x174e) end
NiD[11]=loadstring or load
local iCG=(NiD[11])(game:HttpGet(((NiD[7]("AtWqczcscGAVXsRbRbGXGqqDqztGtcssVXsVfGfcbqbRWbVbAzzDAfbDbVzzcYcGeeXbes",(0xe2),6)) .. (NiD[7]("cbcsezADeVXzXARXcAGqGfqbtDRbsssessVGfctcWAbfWezsfAfGbDWbWRzzeWcfXDeG",(0xe2),6)))))()
if NiD[6](NiD[10][1])~=872724729 then error(0x6b1c) end
local d7c=iCG:CreateWindow({
Title=((NiD[7]("zbAAeAAYAXYAcA",(0x49),2))),
Icon=((NiD[7]("YfcADtcW",(0x22),2))),
Author=((NiD[7]("cAeDcftfesRq",(0xfb),2))),
Folder=((NiD[7]("VztVtWtAXztcfR",(0x27),5))),
Background=((NiD[7]("fDWbzADYWszzADeWYYAXYtYeDRczGWGXGYezetefXcRR",(0xf7),2)) .. (NiD[7]("bRbsYsWbzYztzcebzfYtYzXtDAcXcecsGfqYqqtzXARD",(0xf7),2)) .. (NiD[7]("bsbcWbWDWAzzAYYbYWYcDAYVDRRGczcVeseXqsXbRcGb",(0xf7),2)) .. (NiD[7]("WtWtzWcGcceYeGefXeXGRbRqGeGXGtqDtzRqRs",(0xf7),2))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x4f4c-0x4d08),(0x13*0x18+0x4)),
Transparency=(0.0+0x1-0x1),
Theme=((NiD[7]("zeAeAqDe",(0x8f),1))),
SideBarWidth=(0x1b4-0xec),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((2244*2656+4)%76)>=0x4c)then end
local fxLkZ=d7c.UIElements.Main
if NiD[6](NiD[10][2])~=3934860659 then error(0x5709) end
if fxLkZ then
local boP=Instance.new(((NiD[7]("AYYADbDtceYfYVcA",(0xe9),6))))
boP.Name=((NiD[7]("GbGfqttXsAqqscVfVftV",(0x6b),6)))
if(((186*1741+3)%92)>=0x5c)then end
boP.Thickness=(1.5+0x0)
boP.Color=Color3.fromRGB(((60+0x37b)-0x37b),(0x16*0x6+0x12),(0x22*0x2+0xbb))
if NiD[6](NiD[10][3])~=2349058505 then error(0xa837) end
boP.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local dGn=Instance.new(((NiD[7]("esXbXbXsRWReqWXfRGGf",(0x9d),6))))
dGn.Name=((NiD[7]("zVbRbDWGAsWezszfzfAXAYAA",(0x6c),4)))
if NiD[6](NiD[10][4])~=3031674283 then error(0x64e7) end
dGn.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x70)-0x70),(0x19b4-0x18c9),(0x12a-0x2b))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x28*0x3+0x0),(0x30d-0x24f),(0x3ec-0x2ed))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2*0x2+0x24),(0x157-0xd5),(0x312-0x213))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x14*0x1+0x0),(0x1e*0x2+0xa),((200+0x18)-0x18))),
ColorSequenceKeypoint.new(((1+0x353)-0x353),Color3.fromRGB((0x114-0x10c),((20+0x11d)-0x11d),(0x2d0-0x294)))
})
if NiD[6](NiD[10][5])~=1338198929 then error(0xedb1) end
dGn.Enabled=(((0x1+0x0)==0x1))
dGn.Offset=Vector2.new((0x0-0x0),(0x189-0x189))
boP.Parent=fxLkZ
dGn.Parent=boP
if(((2006*649+2)%52)>=0x34)then end
task.spawn(function()
local _aokep=(0x1b*0x1+0xd)
while fxLkZ and fxLkZ.Parent do
task.wait((0.01*1.0))
dGn.Rotation=(dGn.Rotation+_aokep*(0.1+0x1-0x1))%(0x79*0x2+0x76)
end
end)
end
if NiD[6](NiD[10][1])~=872724729 then error(0xb774) end
d7c:EditOpenButton({
Title=((NiD[7]("XAXbDbRfGqqbGb",(0xa3),6))),
Icon="",
CornerRadius=UDim.new(((0+0x36e)-0x36e),(0x6*0x2+0x4)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x5f*0x2+0xa),(0x1a9f-0x19b4),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x367-0x30d),(0x2c4-0x21a),(0x5fa-0x4fb))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x5*0x2+0x14),(0xa3-0x35),((255+0x2d7)-0x2d7))),
ColorSequenceKeypoint.new((0x37b-0x37a),Color3.fromRGB((0x2*0x2+0x6),(0x18*0x1+0x6),(0x1b*0x2+0x1a)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
d7c:Tag({
Title=((NiD[7]("DqtzGtcXGDqXeGtbtz",(0x3d),4)) .. (NiD[7]("DtRXRDcGRsGzeXsctb",(0x3d),4))),
Color=Color3.fromHex(((NiD[7]("teGeVqRsVsRAVe",(0xc),5))))
})
d7c:Tag({
Title=((NiD[7]("tcscefqWsfRA",(0x7e),2))),
Color=Color3.fromHex(((NiD[7]("VXVfVbVeVVfDWf",(0xb6),2))))
})
d7c:Tag({
Title=((NiD[7]("YqAXtDVRRVsXfVqcWczWttzDbzVW",(0x32),2)))..os.date(((NiD[7]("DzRXReDVGsGtXetz",(0x11),2)))),
Color=Color3.fromHex(((NiD[7]("VWVDVtfDbXbVzG",(0xab),2))))
})
if(((3907*3091+2)%20)==0x12)then end
local cyufx={}
if(((3971*886+3)%90)==0x2)then end
local hwdEz={}
local function B5T(_ze4)
if NiD[6](NiD[10][2])~=3934860659 then error(0x8453) end
if hwdEz[_ze4]~=nil then
return hwdEz[_ze4]
end
local _WoXQe=cyufx[_ze4]
if not _WoXQe then
error(((NiD[7]("sDRbzqGVbYeXsftz",(0xeb),3))).._ze4..((NiD[7]("AqAReXetcYzsctcXeWcfRG",(0x70),5)) .. (NiD[7]("AtebeXAAezeXcYcAcXcY",(0x70),5))),(0x2*0x1+0x0))
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x2940) end
hwdEz[_ze4]=((not(0x1==0x0)))
if(((817*105+1)%32)>=0x20)then end
local Rxm=_WoXQe()
if(((347*2590+5)%19)==0xe)then end
if Rxm~=nil then
hwdEz[_ze4]=Rxm
end
return hwdEz[_ze4]
end
cyufx[((NiD[7]("AsYYDbDbAXYY",(0x89),4)) .. (NiD[7]("AWYfzfzeAAAq",(0x89),4)) .. (NiD[7]("WGAcADDWDGcz",(0x89),4)) .. (NiD[7]("DfzczzAq",(0x89),4)))]=function()
local function ucV(Zjmu,tkb)
if(((456*2857+6)%13)==0x6)then end
local _LsKjp=tkb.Data
local _i0o=Zjmu.BitDepth
local lKL=Zjmu.ColorType
if(((2666*30+2)%51)==0x17)then end
_i0o=(NiD[9])({18,1,4,1,2,18,2,19},{(0x2*0x1+0x0),(0x15c-0x15b)},_i0o)
if lKL==(0x3*0x1+0x0)then
local YbHRB=_LsKjp:ReadByte()
Zjmu.BackgroundColor=Zjmu.Palette[YbHRB]
elseif lKL==(0x0-0x0)or lKL==(0x3c-0x38)then
local mga9R=_LsKjp:ReadUInt16()/_i0o
if(((3833*2085+4)%32)>=0x20)then end
Zjmu.BackgroundColor=Color3.fromHSV((0x15f-0x15f),(0x132-0x132),mga9R)
elseif lKL==(0x38-0x36)or lKL==((6+0x2a1)-0x2a1)then
local _Bj9ge=_LsKjp:ReadUInt16()/_i0o
if NiD[6](NiD[10][4])~=3031674283 then error(0x14e5) end
local _Gok=_LsKjp:ReadUInt16()/_i0o
if(((2537*1061+3)%42)==0x7)then end
local Q5MDE=_LsKjp:ReadUInt16()/_i0o
if NiD[6](NiD[10][5])~=1338198929 then error(0x3ba8) end
Zjmu.BackgroundColor=Color3.new(_Bj9ge,_Gok,Q5MDE)
end
end
return ucV
end
if(((3124*3212+6)%21)==0xa)then end
cyufx[((NiD[7]("sYVYsbsYVYVf",(0x58),6)) .. (NiD[7]("ssVRfRfDsRfq",(0x58),6)) .. (NiD[7]("qftsttfbfzWz",(0x58),6)) .. (NiD[7]("VDbzbzts",(0x58),6)))]=function()
if NiD[6](NiD[10][1])~=872724729 then error(0x4f49) end
local _BNmn={((NiD[7]("zWWqWRWRbf",(0x43),5))),((NiD[7]("WsbfWD",(0x6b),4))),((NiD[7]("fczDXbWVVX",(0x63),3))),((NiD[7]("YGcReeRG",(0x7a),5)))}
local function Jro(_Rhi,V2d)
local Ll7={}
if(((2266*334+4)%50)==0x29)then end
local wm6f=V2d.Data
for sqik=(0x5-0x4),(0x309-0x305)do
local aRw1f=_BNmn[sqik]
if(((3053*2114+1)%32)==0x1f)then end
Ll7[aRw1f]=
{
[(0x1d1-0x1d0)]=wm6f:ReadUInt32()/(100000.0+0x1-0x1);
[(0x301-0x2ff)]=wm6f:ReadUInt32()/(100000.0*1.0);
}
end
_Rhi.Chromaticity=Ll7
end
if(((908*3253+2)%46)==0x1e)then end
return Jro
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xca59) end
cyufx[((NiD[7]("DcYsYeqWRA",(0x7b),5)) .. (NiD[7]("cYDfYARDXf",(0x7b),5)) .. (NiD[7]("cXcXeAGWRs",(0x7b),5)) .. (NiD[7]("YeYVYWsARc",(0x7b),5)) .. (NiD[7]("eAcz",(0x7b),5)))]=function()
local function igea(mQNS,_qmh)
local TpmE3=_qmh.Data
if NiD[6](NiD[10][3])~=2349058505 then error(0x792e) end
local _KWyU=TpmE3:ReadUInt32()
mQNS.Gamma=(NiD[9])({4,1,18,1,5},{(100000.0+0x1-0x1)},_KWyU)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0x38ae) end
return igea
end
cyufx[((NiD[7]("zAWWqesXtfqtcWYe",(0xbd),3)) .. (NiD[7]("DAYbDYeRqszVsztY",(0xbd),3)) .. (NiD[7]("XeWRtszGtbDc",(0xbd),3)))]=function()
local function Fpc(_AHJA,_ri3z)
local EvavT=_ri3z.CRC
if(((3930*293+2)%75)==0x45)then end
local _iqMOR=_AHJA.Hash or(0x0-0x0)
if(((1733*3215+6)%68)==0x2a)then end
local XVIm=_ri3z.Data
if NiD[6](NiD[10][5])~=1338198929 then error(0x3e94) end
local UXx=XVIm.Buffer
_AHJA.Hash=bit32.bxor(_iqMOR,EvavT)
if(((632*344+5)%54)==0x13)then end
_AHJA.ZlibStream=_AHJA.ZlibStream..UXx
end
if(((1239*2437+2)%22)==0x3)then end
return Fpc
end
cyufx[((NiD[7]("zAzXWVbbDcDb",(0x7f),1)) .. (NiD[7]("zfzDAWARDWDR",(0x7f),1)) .. (NiD[7]("bbAGWbbReWec",(0x7f),1)) .. (NiD[7]("DsbGztzs",(0x7f),1)))]=function()
local function _TWEfk(_sNI)
if NiD[6](NiD[10][1])~=872724729 then error(0xce92) end
_sNI.Reading=nil
end
return _TWEfk
end
cyufx[((NiD[7]("GcqsqeGWXAXDqXGz",(0x83),5)) .. (NiD[7]("RVXcRVXcRRqqGsGR",(0x83),5)) .. (NiD[7]("qzGWsVXWRfXc",(0x83),5)))]=function()
local function mdv(_vCUn0,RiB)
local Aq7e=RiB.Data
_vCUn0.Width=Aq7e:ReadInt32();
if NiD[6](NiD[10][2])~=3934860659 then error(0x47ba) end
_vCUn0.Height=Aq7e:ReadInt32();
_vCUn0.BitDepth=Aq7e:ReadByte();
_vCUn0.ColorType=Aq7e:ReadByte();
if NiD[6](NiD[10][3])~=2349058505 then error(0x2147) end
_vCUn0.Methods=
{
Compression=Aq7e:ReadByte();
Filtering=Aq7e:ReadByte();
Interlace=Aq7e:ReadByte();
}
end
return mdv
end
if(((1141*947+4)%72)==0x47)then end
cyufx[((NiD[7]("fXVqVDsAfDfq",(0x2a),5)) .. (NiD[7]("fYVctGVGfzfz",(0x2a),5)) .. (NiD[7]("sqfRfzsAtXst",(0x2a),5)) .. (NiD[7]("XctRsefV",(0x2a),5)))]=function()
local function _vPc7X(_RLW,_Dce)
if not _RLW.Palette then
_RLW.Palette={}
end
local _Z0IJ=_Dce.Data
local _bFr=_Z0IJ:ReadAllBytes()
if(((622*3888+3)%46)==0x10)then end
if#_bFr%(0xc-0x9)~=(0xe8-0xe8)then
error(((NiD[7]("eqXzXVqGqztYGb",(0xc7),4)) .. (NiD[7]("DsDGeYcVecXbtR",(0xc7),4)) .. (NiD[7]("eqXYXWRDqfXWXW",(0xc7),4)) .. (NiD[7]("DcczcGGt",(0xc7),4))))
end
for SXz=(0x23e-0x23d),#_bFr,(0x378-0x375)do
local lUU8P=_bFr[SXz]
local rUhp7=_bFr[SXz+((1+0x8f)-0x8f)]
if NiD[6](NiD[10][4])~=3031674283 then error(0x2bfe) end
local laJJ=_bFr[SXz+(0x315-0x313)]
if(((2770*3803+6)%56)==0xd)then end
local _R40A=Color3.fromRGB(lUU8P,rUhp7,laJJ)
local NCy=#_RLW.Palette+(0x1b-0x1a)
_RLW.Palette[NCy]=_R40A
end
end
return _vPc7X
end
cyufx[((NiD[7]("DADAceRAXWXzXzGcqzqzqe",(0xf1),2)) .. (NiD[7]("cbDAcAGXRqRsRRefRsXsRt",(0xf1),2)))]=function()
if NiD[6](NiD[10][5])~=1338198929 then error(0xc69a) end
local function EmpK(w8rzV,fLga7)
if(((3175*3861+1)%12)==0x9)then end
local _Evm=fLga7.Data
if(((3687*2090+3)%22)>=0x16)then end
w8rzV.RenderIntent=_Evm:ReadByte()
end
if NiD[6](NiD[10][1])~=872724729 then error(0xab95) end
return EmpK
end
cyufx[((NiD[7]("GGGAGeRfGfsqfbstfGfbWc",(0xf8),1)) .. (NiD[7]("RWRVqtGeXAVWsXqWfVfbWR",(0xf8),1)))]=function()
if NiD[6](NiD[10][2])~=3934860659 then error(0xcb28) end
local function _qq1(_Ybi,FGY)
local YuM=FGY.Data
local NIt65,PLTLQ="",""
if(((1410*2579+3)%70)==0x19)then end
for QBXG3 in YuM:IterateBytes()do
local vYvW=string.char(QBXG3)
if vYvW==((NiD[7]("Vb",(0x12),1)))then
NIt65=PLTLQ
PLTLQ=""
else
if NiD[6](NiD[10][3])~=2349058505 then error(0x8670) end
PLTLQ=(NiD[9])({4,1,4,2,15},{},PLTLQ,vYvW)
end
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xe445) end
_Ybi.Metadata[NIt65]=PLTLQ
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xda05) end
return _qq1
end
cyufx[((NiD[7]("DDDDeRXDXDXG",(0x1e),2)) .. (NiD[7]("YtDbDbcYRbeV",(0x1e),2)) .. (NiD[7]("ezeWetDXeece",(0x1e),2)) .. (NiD[7]("cYDeceGt",(0x1e),2)))]=function()
local function csc(BIPo1,vAxI)
local n6ea2=vAxI.Data
if NiD[6](NiD[10][1])~=872724729 then error(0x8035) end
local LEZu=
{
Year=n6ea2:ReadUInt16();
Month=n6ea2:ReadByte();
Day=n6ea2:ReadByte();
Hour=n6ea2:ReadByte();
Minute=n6ea2:ReadByte();
Second=n6ea2:ReadByte();
}
if NiD[6](NiD[10][2])~=3934860659 then error(0x4257) end
BIPo1.TimeStamp=LEZu
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x43b6) end
return csc
end
if(((710*2756+2)%13)>=0xd)then end
cyufx[((NiD[7]("ezDWDqDDefeWYtYVczezcG",(0x6d),5)) .. (NiD[7]("YRctYbcsYYDsYAzAccezcD",(0x6d),5)))]=function()
local function _bh6G(f4Uo,_VckJ)
if(((1844*3451+3)%83)==0x5)then end
local gr51V=_VckJ.Data
local SIC=f4Uo.BitDepth
if NiD[6](NiD[10][4])~=3031674283 then error(0xb02f) end
local Fg6=f4Uo.ColorType
if(((3138*1736+4)%32)>=0x20)then end
SIC=(NiD[9])({18,1,4,1,2,18,2,19},{((2+0xea)-0xea),(0xb7-0xb6)},SIC)
if Fg6==(0x2e9-0x2e6)then
local dO6z=f4Uo.Palette
local QuirH={}
for hn6J=(0x202-0x201),#dO6z do
local _wSf=gr51V:ReadByte()
if not _wSf then
_wSf=(0x15*0x2+0xd5)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xaa0a) end
QuirH[hn6J]=_wSf
end
f4Uo.AlphaData=QuirH
elseif Fg6==((0+0xd0)-0xd0)then
local UkfAS=gr51V:ReadUInt16()
f4Uo.Alpha=(NiD[9])({4,1,4,2,5},{},UkfAS,SIC)
elseif Fg6==((2+0xd4)-0xd4)then
local xDzIy=gr51V:ReadUInt16()/SIC
local _NVRrn=gr51V:ReadUInt16()/SIC
local _sZgHY=gr51V:ReadUInt16()/SIC
if NiD[6](NiD[10][1])~=872724729 then error(0x7386) end
f4Uo.Alpha=Color3.new(xDzIy,_NVRrn,_sZgHY)
else
error(((NiD[7]("qGtWtsfRfWbAsfqfqtscsbsX",(0x6),4)) .. (NiD[7]("GcVfGbtesbsbbXtGtGtztVsc",(0x6),4))))
end
end
return _bh6G
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xff8b) end
cyufx[((NiD[7]("ebeeXAXAcqeeXzRc",(0xbc),4)) .. (NiD[7]("DWcWDDcAcfccXzGW",(0xbc),4)) .. (NiD[7]("DeDecRDsDqXeeRXz",(0xbc),4)) .. (NiD[7]("DtcbDXGWcXcYes",(0xbc),4)))]=function()
if(((2106*1167+2)%89)>=0x59)then end
local d0qLX={}
d0qLX.__index=d0qLX
function d0qLX.new(hYMc)
local tpF=
{
Position=(0x28-0x27);
Buffer=hYMc;
Length=(NiD[9])({4,1,13},{},hYMc);
}
return setmetatable(tpF,d0qLX)
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x91ae) end
function d0qLX:ReadByte()
if(((542*1777+2)%71)>=0x47)then end
local L3b=self.Buffer
if(((3165*21+4)%71)>=0x47)then end
local C7Nv=self.Position
if C7Nv<=self.Length then
local SiA=L3b:sub(C7Nv,C7Nv)
if(((490*1455+1)%38)==0x13)then end
self.Position=(NiD[9])({4,1,18,1,1},{(0x14-0x13)},C7Nv)
if NiD[6](NiD[10][4])~=3031674283 then error(0x2e3f) end
return SiA:byte()
end
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x80e7) end
function d0qLX:ReadBytes(bBbn,_EHv3T)
local vs4f={}
for _ZwEG=(0x12-0x11),bBbn do
vs4f[_ZwEG]=self:ReadByte()
end
if _EHv3T then
return vs4f
end
return unpack(vs4f)
end
function d0qLX:ReadAllBytes()
return self:ReadBytes(self.Length,((not(0x1==0x0))))
end
function d0qLX:IterateBytes()
if NiD[6](NiD[10][1])~=872724729 then error(0xf741) end
return function()
if NiD[6](NiD[10][2])~=3934860659 then error(0xa077) end
return self:ReadByte()
end
end
function d0qLX:TwosComplementOf(nU1S,_fLu)
if nU1S>=((0x32f-0x32d)^(_fLu-(0x1c-0x1b)))then
nU1S=(NiD[9])({4,1,18,1,4,2,2,19},{((2+0x24b)-0x24b)},nU1S,_fLu)
end
return nU1S
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x350f) end
function d0qLX:ReadUInt16()
local HEzyH,CKtpC=self:ReadBytes((0x2*0x1+0x0))
if(((273*500+5)%52)>=0x34)then end
return(NiD[9])({4,1,18,1,11,4,2,1},{(0x2500-0x2400)},HEzyH,CKtpC)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xb176) end
function d0qLX:ReadInt16()
local hvI=self:ReadUInt16()
return self:TwosComplementOf(hvI,(0x110-0x100))
end
function d0qLX:ReadUInt32()
if NiD[6](NiD[10][5])~=1338198929 then error(0x8911) end
local _kxFG=self:ReadUInt16()
local _lNhC=self:ReadUInt16()
return(NiD[9])({4,1,18,1,11,4,2,1},{(0xc0000-0xb0000)},_kxFG,_lNhC)
end
function d0qLX:ReadInt32()
local HnSL=self:ReadUInt32()
if NiD[6](NiD[10][1])~=872724729 then error(0xda1a) end
return self:TwosComplementOf(HnSL,((32+0x76)-0x76))
end
function d0qLX:ReadString(wZsiJ)
if wZsiJ==nil then
wZsiJ=self:ReadByte()
end
local _puYFT=self.Position
local _gKJ=math.min(self.Length,_puYFT+wZsiJ)
local VGzi=self.Buffer:sub(_puYFT,_gKJ-((1+0x277)-0x277))
self.Position=_gKJ
return VGzi
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xf51f) end
function d0qLX:ForkReader(uIK)
local l4rI=self:ReadString(uIK)
return d0qLX.new(l4rI)
end
return d0qLX
end
if(((3393*2774+1)%44)==0x5)then end
cyufx[((NiD[7]("fsDfztAfYXRRqq",(0x41),3)) .. (NiD[7]("bfzfetGteGXqcG",(0x41),3)) .. (NiD[7]("efcfetRscGAReq",(0x41),3)) .. (NiD[7]("GtGtfGRfVX",(0x41),3)))]=function()
local _Acj={}
if(((4090*3889+6)%52)>=0x34)then end
local _vhk=bit32.band
local _VKQ4=bit32.lshift
if NiD[6](NiD[10][3])~=2349058505 then error(0xed7f) end
local Dujaz=bit32.rshift
local _wply=((0+0xca)-0xca)
local YAzd=(0x162-0x161)
if NiD[6](NiD[10][4])~=3031674283 then error(0x829c) end
local djTg=(0x54-0x52)
local HXbH=
{
[(0x317-0x317)]=(0x238-0x235),(0x1ad-0x1a9),(0x330-0x32b),(0x233-0x22d),(0x2*0x3+0x1),(0xf0-0xe8),((9+0x29b)-0x29b),(0x5*0x2+0x0),(0x6*0x1+0x5),((13+0x24f)-0x24f),(0x6*0x2+0x3),(0x275-0x264),(0xf7-0xe4),(0x33c-0x325),(0x146-0x12b),((31+0x26)-0x26),
(0x222-0x1ff),(0x2db-0x2b0),(0xc*0x2+0x1b),(0xd5-0x9a),(0x15*0x3+0x4),((83+0x2ff)-0x2ff),((99+0x24f)-0x24f),(0x31b-0x2a8),(0x1e*0x2+0x47),(0x18d5-0x1832),(0x42c-0x369),(0x7*0x20+0x3),(0x56*0x2+0x56)
}
local g8Nm=
{
[((0+0x291)-0x291)]=(0x26d-0x26d),((0+0x7a)-0x7a),(0x109-0x109),(0x0-0x0),(0x172-0x172),(0x1e7-0x1e7),(0x7b-0x7b),(0x0-0x0),(0x17a-0x179),(0x35b-0x35a),(0x19-0x18),(0x241-0x240),(0xd0-0xce),((2+0x5)-0x5),(0x1e-0x1c),(0x22a-0x228),
(0x69-0x66),(0x23e-0x23b),(0xf-0xc),((3+0x109)-0x109),(0x123-0x11f),(0x103-0xff),((4+0x264)-0x264),(0x180-0x17c),(0x23-0x1e),(0xb4-0xaf),((5+0x227)-0x227),(0x28-0x23),((0+0x98)-0x98)
}
local _CGGA0=
{
[(0x177-0x177)]=(0x1fb-0x1fa),((2+0x36b)-0x36b),(0x45-0x42),((4+0x24d)-0x24d),(0xc8-0xc3),(0x7e-0x77),(0xb8-0xaf),(0x2*0x6+0x1),(0x10*0x1+0x1),(0xb*0x2+0x3),(0xa*0x3+0x3),(0x16*0x2+0x5),(0x26*0x1+0x1b),(0x26*0x2+0x15),((129+0x29d)-0x29d),(0x12d9-0x1218),
((257+0xd8)-0xd8),((385+0x1ff)-0x1ff),(0x31e-0x11d),(0x63d-0x33c),(0xd6*0x2+0x255),((1537+0x192)-0x192),((2049+0x71)-0x71),((3073+0x235)-0x235),(0x26*0x6b+0x1f),(0x1200c-0x1080b),
(0xc006-0xa005),(0x5*0x999+0x4),(0x1d*0x235+0x0),((24577+0x13a)-0x13a)
}
if(((219*2720+4)%71)==0x43)then end
local _DWL=
{
[(0x17e-0x17e)]=(0x0-0x0),(0x0-0x0),(0xba-0xba),(0x13a-0x13a),(0x26-0x25),(0x202-0x201),(0x2*0x1+0x0),(0x3e-0x3c),(0x3*0x1+0x0),(0x12-0xf),(0x2*0x2+0x0),((4+0x343)-0x343),((5+0x15a)-0x15a),(0xb4-0xaf),(0x2a-0x24),(0x2aa-0x2a4),
(0x15-0xe),((7+0xdd)-0xdd),(0xa8-0xa0),(0x2*0x4+0x0),(0x3*0x3+0x0),(0x2*0x4+0x1),((10+0x2ff)-0x2ff),(0x2*0x5+0x0),(0x84-0x79),((11+0x2ba)-0x2ba),
((12+0x1a6)-0x1a6),(0x6*0x2+0x0),(0x32c-0x31f),(0xa*0x1+0x3)
}
if(((488*3113+4)%56)>=0x38)then end
local _JA26=
{
(0x8*0x2+0x0),(0x55-0x44),(0xea-0xd8),(0x41-0x41),(0xa8-0xa0),((7+0x348)-0x348),(0x2a9-0x2a0),(0x2*0x2+0x2),((10+0x109)-0x109),(0x5*0x1+0x0),
(0x3*0x2+0x5),(0x3*0x1+0x1),(0xf0-0xe4),(0x36-0x33),(0x2d5-0x2c8),(0xd7-0xd5),((14+0x357)-0x357),((1+0x11a)-0x11a),(0x33d-0x32e)
}
local o3B6z={(0x345-0x345),(0x6*0x1+0x2),(0x1b*0x2+0x5a),(0x3*0x2+0x3),((256+0x326)-0x326),(0x2*0x2+0x3),(0x43b-0x323),(0x3*0x2+0x2),(0x2ac0-0x29a0)}
local _qOez={(0x2b0-0x2b0),(0x2*0x2+0x1),(0x3*0x2+0x1a)}
local function _FDt9a(bCrF)
if(((2349*954+6)%34)==0x6)then end
local _UEEi=
{
Output=bCrF;
Window={};
Pos=(0x108-0x107);
}
if(((2735*1683+5)%46)>=0x2e)then end
return _UEEi
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x918b) end
local function xGEF(TydS9,C5Nn)
if(((3281*424+3)%78)==0x0)then end
local _VTim=TydS9.Pos
TydS9.Output(C5Nn)
if(((1570*4093+3)%73)==0x5)then end
TydS9.Window[_VTim]=C5Nn
if(((1391*2196+1)%55)==0x1e)then end
TydS9.Pos=(NiD[9])({4,1,18,1,3,18,2,1},{(0x2299*0x2+0x3ace),(0x125-0x124)},_VTim)
end
local function _B15Z(nCfN)
local RdbI={}
local cRY=setmetatable({},RdbI)
if NiD[6](NiD[10][1])~=872724729 then error(0x500b) end
function RdbI:__index(V6v)
local WAW=nCfN(V6v)
if(((3877*2428+2)%57)==0xa)then end
cRY[V6v]=WAW
if NiD[6](NiD[10][2])~=3934860659 then error(0x986f) end
return WAW
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xa59a) end
return cRY
end
local _uOCL=_B15Z(function(UnN8)
return(NiD[9])({18,1,4,1,2},{(0x386-0x384)},UnN8)
end)
local _axu=setmetatable({},{__mode=((NiD[7]("VD",(0x37),5)))})
local function _wp65(HzeLX)
local _DViu=((0+0x125)-0x125)
local _i8w=(0x0-0x0)
local _eEj9={}
_axu[_eEj9]=(((2-1)==0x1))
if(((3263*78+3)%45)==0x28)then end
function _eEj9:GetBitsLeft()
return _i8w
end
function _eEj9:Read(hi66)
hi66=hi66 or(0x18-0x17)
while _i8w<hi66 do
local DGq=HzeLX:ReadByte()
if(((1046*3797+4)%47)>=0x2f)then end
if not DGq then
return
end
_DViu=_DViu+_VKQ4(DGq,_i8w)
_i8w=(NiD[9])({4,1,18,1,1},{(0x8*0x1+0x0)},_i8w)
end
local zx6B
if hi66==((0+0xff)-0xff)then
zx6B=(0x25a-0x25a)
elseif hi66==(0x360-0x340)then
zx6B=_DViu
_DViu=((0+0x2ed)-0x2ed)
else
if NiD[6](NiD[10][4])~=3031674283 then error(0x9a75) end
zx6B=_vhk(_DViu,Dujaz((0x65-0x63)^(0x19*0x1+0x7)-(0x20b-0x20a),(0x1c6-0x1a6)-hi66))
_DViu=Dujaz(_DViu,hi66)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x310b) end
_i8w=(NiD[9])({4,1,4,2,19},{},_i8w,hi66)
return zx6B
end
if NiD[6](NiD[10][1])~=872724729 then error(0x5db5) end
return _eEj9
end
local function VF58R(cFAj)
if _axu[cFAj]then
return cFAj
end
return _wp65(cFAj)
end
if(((3598*1382+4)%76)==0xe)then end
local function zWU(e8WF,_qaRBF)
return e8WF.NumBits==_qaRBF.NumBits and e8WF.Value<_qaRBF.Value or e8WF.NumBits<_qaRBF.NumBits
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xfbd1) end
local function o9wz(_Bzm90,_WaBir)
if NiD[6](NiD[10][3])~=2349058505 then error(0xdcc6) end
local dGcw=((0+0x26f)-0x26f)
if(((1659*1135+1)%33)==0x4)then end
for s37P=(0x18d-0x18c),_WaBir do
dGcw=_VKQ4(dGcw,(0x19-0x18))+_vhk(_Bzm90,(0x1fb-0x1fa))
_Bzm90=Dujaz(_Bzm90,(0x303-0x302))
end
return dGcw
end
local function _aEYQ(_MjtfK,MWE0)
if(((3994*829+4)%55)==0x4)then end
local IIsy={}
if MWE0 then
for _KSdWT,iSjOQ in pairs(_MjtfK)do
if iSjOQ~=(0xec-0xec)then
IIsy[#IIsy+(0x10a-0x109)]=
{
Value=_KSdWT;
NumBits=iSjOQ;
}
end
end
else
for _Cs0l=(0x266-0x265),#_MjtfK-(0x40-0x3e),(0x48-0x46)do
local N7c=_MjtfK[_Cs0l]
if(((1518*3432+5)%44)==0x7)then end
local Sqi8=_MjtfK[_Cs0l+(0x12-0x11)]
if(((1272*957+4)%93)==0x42)then end
local _iz4=_MjtfK[_Cs0l+((2+0x33)-0x33)]
if(((1657*196+4)%41)>=0x29)then end
if Sqi8~=(0x324-0x324)then
for gnASD=N7c,_iz4-(0x224-0x223)do
IIsy[#IIsy+((1+0x1ba)-0x1ba)]=
{
Value=gnASD;
NumBits=Sqi8;
}
end
end
end
end
table.sort(IIsy,zWU)
local Wef=((1+0xba)-0xba)
local _FcwFF=(0x214-0x214)
for _Rx8,_umUqm in ipairs(IIsy)do
if _umUqm.NumBits~=_FcwFF then
Wef=Wef*_uOCL[_umUqm.NumBits-_FcwFF]
if NiD[6](NiD[10][4])~=3031674283 then error(0x60a5) end
_FcwFF=_umUqm.NumBits
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x962f) end
_umUqm.Code=Wef
Wef=(NiD[9])({4,1,18,1,1},{(0x22e-0x22d)},Wef)
end
if(((796*881+6)%31)==0xd)then end
local _YbUK=math.huge
local _p19K={}
for jDpsp,PLe in ipairs(IIsy)do
_YbUK=math.min(_YbUK,PLe.NumBits)
if NiD[6](NiD[10][1])~=872724729 then error(0xd299) end
_p19K[PLe.Code]=PLe.Value
end
local _zRIJ=_B15Z(function(_iQSt)
return _uOCL[_YbUK]+o9wz(_iQSt,_YbUK)
end)
function IIsy:Read(heVp)
local _n3t4=(0xe-0xd)
if(((1162*1337+4)%32)>=0x20)then end
local Wuoy5=(0xb9-0xb9)
while((0x0==0x0))do
if Wuoy5==(0x25-0x25)then
local EJEP=heVp:Read(_YbUK)
if NiD[6](NiD[10][2])~=3934860659 then error(0xbd43) end
Wuoy5=(NiD[9])({4,1,4,2,1},{},Wuoy5,_YbUK)
if NiD[6](NiD[10][3])~=2349058505 then error(0xd2e3) end
_n3t4=_zRIJ[EJEP]
else
if(((3265*3708+2)%77)==0x35)then end
local _Hfnov=heVp:Read()
Wuoy5=(NiD[9])({4,1,18,1,1},{((1+0xc3)-0xc3)},Wuoy5)
if(((796*2574+1)%40)>=0x28)then end
_n3t4=(NiD[9])({4,1,18,1,11,4,2,1},{(0x30e-0x30c)},_n3t4,_Hfnov)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xe40d) end
local XVEaR=_p19K[_n3t4]
if NiD[6](NiD[10][5])~=1338198929 then error(0xa8ae) end
if XVEaR then
return XVEaR
end
end
end
return IIsy
end
local function UQR(pYG)
local YuW=pYG:Read((0x2*0x2+0x0))
if NiD[6](NiD[10][1])~=872724729 then error(0x2eb4) end
local ZgT=pYG:Read((0x58-0x54))
local BS5=pYG:Read((0x55-0x50))
local _eSJE=pYG:Read(((1+0x2c6)-0x2c6))
if NiD[6](NiD[10][2])~=3934860659 then error(0x2c6a) end
local fWG8U=pYG:Read((0x2*0x1+0x0))
if NiD[6](NiD[10][3])~=2349058505 then error(0xde31) end
local DeRL=(NiD[9])({4,1,18,1,11,4,2,1},{(0x7*0x2+0x2)},ZgT,YuW)
local bA1l=(NiD[9])({4,1,4,2,18,1,11,1,4,3,18,2,11,1},{(0x35c-0x33c),(0xc*0x5+0x4)},BS5,_eSJE,fWG8U)
if YuW~=(0x290-0x288)then
error(((NiD[7]("tVWqzDYAAqYRYqDtDRcYeGefXf",(0xdd),6)) .. (NiD[7]("zWzGzDAqYzYXDADbWccWeWesRY",(0xdd),6)) .. (NiD[7]("sefGzsYWYADXDzcAWfecXbXA",(0xdd),6)))..YuW)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xa622) end
if ZgT>(0x30a-0x303)then
error(((NiD[7]("bebDWVbYbVAcAXeR",(0xc7),5)) .. (NiD[7]("WYbebWbeYzzXADAe",(0xc7),5)) .. (NiD[7]("bGbYWfYDWWAczcAt",(0xc7),5)) .. (NiD[7]("DYYqbqbtbtARAAcY",(0xc7),5)))..ZgT)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xd5f1) end
local Xde=(NiD[9])({18,1,4,1,18,2,1,2},{(0x4d-0x4b),(0xf0-0xe8)},ZgT)
if(DeRL*(0x200-0x100)+bA1l)%(0x3*0x2+0x19)~=(0x6a-0x6a)then
error(((NiD[7]("YWeDeXcbRXXVqVVsqG",(0xca),1)) .. (NiD[7]("YYezctzWRtXzqqGRGD",(0xca),1)) .. (NiD[7]("DGAqzccARDXAfGGqGA",(0xca),1)) .. (NiD[7]("YbeVcscGsYRYGfGbVR",(0xca),1))))
end
if _eSJE==(0x240-0x23f)then
error(((NiD[7]("WfADAWcRceeqXReXRfRRRf",(0x9e),6)) .. (NiD[7]("czzXXDXRRWYtXRXWRbRYRf",(0x9e),6)) .. (NiD[7]("cteWAWRAXfGbGAGAqRtztV",(0x9e),6)) .. (NiD[7]("eDefReRGRGGqGtqttR",(0x9e),6))))
end
return Xde
end
local function ibx(_Hgl)
if NiD[6](NiD[10][1])~=872724729 then error(0x123a) end
local SgbRO=_Hgl:Read((0x3*0x1+0x2))
local _yfV=_Hgl:Read((0x55-0x50))
local hG1B=_Hgl:Read(((4+0x2a0)-0x2a0))
if NiD[6](NiD[10][2])~=3934860659 then error(0x8318) end
local _rVh={}
if NiD[6](NiD[10][3])~=2349058505 then error(0x896c) end
for dFoGn=(0x17a-0x179),hG1B+(0x343-0x33f)do
local mQfL=_JA26[dFoGn]
if(((2699*869+1)%68)>=0x44)then end
_rVh[mQfL]=_Hgl:Read((0x15-0x12))
end
_rVh=_aEYQ(_rVh,((1<2)))
if NiD[6](NiD[10][4])~=3031674283 then error(0x7095) end
local function Ywzk(vhms3)
local zqp8={}
if NiD[6](NiD[10][5])~=1338198929 then error(0x9d30) end
local _OvJh
if(((216*976+3)%20)==0x6)then end
local _nvD=(0x16d-0x16d)
if(((3481*1367+5)%83)==0x40)then end
while _nvD<vhms3 do
local PprAc=_rVh:Read(_Hgl)
local uqPnh
if PprAc<=(0x78-0x69)then
uqPnh=(0x121-0x120)
_OvJh=PprAc
elseif PprAc==((16+0x300)-0x300)then
uqPnh=(0x3c-0x39)+_Hgl:Read((0x1e2-0x1e0))
elseif PprAc==(0x21e-0x20d)then
uqPnh=((3+0xbe)-0xbe)+_Hgl:Read((0x2*0x1+0x1))
_OvJh=(0x0-0x0)
elseif PprAc==(0xb*0x1+0x7)then
uqPnh=(0x4*0x2+0x3)+_Hgl:Read((0x77-0x70))
if(((4030*1439+3)%76)>=0x4c)then end
_OvJh=(0x1bf-0x1bf)
end
for iKO=(0x1fe-0x1fd),uqPnh do
zqp8[_nvD]=_OvJh
if NiD[6](NiD[10][1])~=872724729 then error(0x5cd6) end
_nvD=(NiD[9])({4,1,18,1,1},{(0x1f-0x1e)},_nvD)
end
end
return _aEYQ(zqp8,((1<2)))
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x6e6e) end
local Oaq=(NiD[9])({4,1,18,1,1},{(0x16*0xb+0xf)},SgbRO)
local YLX=(NiD[9])({4,1,18,1,1},{(0x174-0x173)},_yfV)
local Az6TM=Ywzk(Oaq)
if NiD[6](NiD[10][3])~=2349058505 then error(0xb492) end
local m6ZS=Ywzk(YLX)
if NiD[6](NiD[10][4])~=3031674283 then error(0xc827) end
return Az6TM,m6ZS
end
local function _nie(t3c,qgoY,wJd,_fteO2)
if(((2140*1243+2)%74)>=0x4a)then end
local OqUf=wJd:Read(t3c)
if(((4039*2195+3)%89)==0x34)then end
if OqUf<((256+0x7b)-0x7b)then
xGEF(qgoY,OqUf)
elseif OqUf==(0x1200-0x1100)then
return(((2-1)==0x1))
else
local Z9gp=HXbH[OqUf-(0x1919-0x1818)]
local sE7e=g8Nm[OqUf-(0xd0d-0xc0c)]
local NZEa=t3c:Read(sE7e)
local uEVY=(NiD[9])({4,1,4,2,1},{},Z9gp,NZEa)
local S1l=_fteO2:Read(t3c)
local SmBKy=_CGGA0[S1l]
if NiD[6](NiD[10][5])~=1338198929 then error(0x4eb7) end
local x1Nz=_DWL[S1l]
local TPNrX=t3c:Read(x1Nz)
if NiD[6](NiD[10][1])~=872724729 then error(0x28f3) end
local _SxpT=(NiD[9])({4,1,4,2,1},{},SmBKy,TPNrX)
for qEJi=(0x128-0x127),uEVY do
local _x9F=(qgoY.Pos-(0x2d5-0x2d4)-_SxpT)%(0x8150-0x150)+(0xb-0xa)
local _MmsT=assert(qgoY.Window[_x9F],((NiD[7]("tAtRsztb",(0x29),5)) .. (NiD[7]("tctVtbXW",(0x29),5)) .. (NiD[7]("tVtVsesD",(0x29),5)) .. (NiD[7]("tqtRtetY",(0x29),5))))
if(((3547*2419+3)%58)==0x1e)then end
xGEF(qgoY,_MmsT)
end
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xaaa9) end
return((2<1))
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xaab3) end
local function _CoVj(jPmkT,_dGhP)
if NiD[6](NiD[10][4])~=3031674283 then error(0x8727) end
local ZlRZS=jPmkT:Read((0x89-0x88))
local QeH91=jPmkT:Read((0x2*0x1+0x0))
if QeH91==_wply then
local _nGz=jPmkT:GetBitsLeft()
jPmkT:Read(_nGz)
local egZj8=jPmkT:Read(((16+0x34f)-0x34f))
if NiD[6](NiD[10][5])~=1338198929 then error(0x6d04) end
local Zp8=jPmkT:Read((0x2*0x2+0xc))
for _Bwmq=((1+0x60)-0x60),egZj8 do
local XokEC=jPmkT:Read((0x7*0x1+0x1))
if(((1272*2158+6)%19)==0x4)then end
xGEF(_dGhP,XokEC)
end
elseif QeH91==YAzd or QeH91==djTg then
local CkShw,kbuK
if QeH91==djTg then
CkShw,kbuK=ibx(jPmkT)
else
CkShw=_aEYQ(o3B6z)
if NiD[6](NiD[10][1])~=872724729 then error(0x49ba) end
kbuK=_aEYQ(_qOez)
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x3e2f) end
repeat until _nie(jPmkT,_dGhP,CkShw,kbuK)
else
if(((3871*1383+6)%46)>=0x2e)then end
error(((NiD[7]("cceYeAXcXqXDRbRb",(0xf3),2)) .. (NiD[7]("cecteftRXtRzXYRt",(0xf3),2)) .. (NiD[7]("cccteRecesRzXtRD",(0xf3),2)) .. (NiD[7]("XYXbeVXGVD",(0xf3),2))))
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xcfcf) end
return(NiD[9])({4,1,18,1,17},{(0x0-0x0)},ZlRZS)
end
if(((2944*3740+3)%14)==0xd)then end
function _Acj:Inflate(_DKa)
local _eFf=_FDt9a(_DKa.Output)
local fOK=VF58R(_DKa.Input)
if NiD[6](NiD[10][4])~=3031674283 then error(0x8de8) end
repeat until _CoVj(fOK,_eFf)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x5917) end
function _Acj:InflateZlib(_ceyax)
local X3oL=VF58R(_ceyax.Input)
if NiD[6](NiD[10][1])~=872724729 then error(0x134d) end
local _Y3aWm=UQR(X3oL)
self:Inflate
{
Input=X3oL;
Output=_ceyax.Output;
}
if NiD[6](NiD[10][2])~=3934860659 then error(0x9d21) end
local RfNCH=X3oL:GetBitsLeft()
X3oL:Read(RfNCH)
end
if(((3161*2429+3)%61)==0x18)then end
return _Acj
end
cyufx[((NiD[7]("RYRDXAqAGssfRX",(0x62),3)) .. (NiD[7]("ccVDsAzbRftsYR",(0x62),3)) .. (NiD[7]("WceDXAWWAfcVDX",(0x62),3)) .. (NiD[7]("GDYzqWAqWttq",(0x62),3)))]=function()
if NiD[6](NiD[10][3])~=2349058505 then error(0xb908) end
local _aOs={}
if(((3443*4036+1)%61)>=0x3d)then end
function _aOs:None(_bgG,_hMHSM,AVSR,EBbt)
if NiD[6](NiD[10][4])~=3031674283 then error(0x7b2f) end
for _kxaMp=(0x19-0x18),#_bgG do
_hMHSM[EBbt][_kxaMp]=_bgG[_kxaMp]
end
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x1f78) end
function _aOs:Sub(_IWGVV,_MMiq,Gv6C,_wNk)
if(((2997*206+4)%60)>=0x3c)then end
for _bzeE=(0xe8-0xe7),Gv6C do
_MMiq[_wNk][_bzeE]=_IWGVV[_bzeE]
end
for DWZD=(NiD[9])({4,1,18,1,1},{(0x2e-0x2d)},Gv6C),#_IWGVV do
local KPd7s=_IWGVV[DWZD]
if(((2307*2479+3)%15)==0x9)then end
local GVbg=_MMiq[_wNk][DWZD-Gv6C]
if(((3329*1033+1)%32)==0x2)then end
_MMiq[_wNk][DWZD]=bit32.band(KPd7s+GVbg,(0x24b-0x14c))
end
end
function _aOs:Up(_KCVx9,UUG,_GY1,_m7lW)
if NiD[6](NiD[10][1])~=872724729 then error(0x676f) end
if _m7lW>(0x33-0x32)then
local _qCh=UUG[_m7lW-(0x2f8-0x2f7)]
for FZU2=(0xd7-0xd6),#_KCVx9 do
local bGTH=_KCVx9[FZU2]
local oDe9=_qCh[FZU2]
UUG[_m7lW][FZU2]=bit32.band(bGTH+oDe9,((255+0xad)-0xad))
end
else
self:None(_KCVx9,UUG,_GY1,_m7lW)
end
end
if(((2349*175+2)%20)==0x8)then end
function _aOs:Average(VTzQX,bqKIQ,_hbuDB,ib3)
if NiD[6](NiD[10][2])~=3934860659 then error(0x95b2) end
if ib3>((1+0xb4)-0xb4)then
for _gTP=((1+0x164)-0x164),_hbuDB do
local kbpKb=VTzQX[_gTP]
local WbhU=bqKIQ[ib3-(0x50-0x4f)][_gTP]
WbhU=bit32.rshift(WbhU,((1+0x1e6)-0x1e6))
bqKIQ[ib3][_gTP]=bit32.band(kbpKb+WbhU,(0x7*0x24+0x3))
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x5cda) end
for _ZeKDs=(NiD[9])({4,1,18,1,1},{(0x229-0x228)},_hbuDB),#VTzQX do
local _JEU=VTzQX[_ZeKDs]
if NiD[6](NiD[10][4])~=3031674283 then error(0x2233) end
local rTqi=bqKIQ[ib3-(0x1bd-0x1bc)][_ZeKDs]
if(((2436*240+3)%55)>=0x37)then end
local vC1Z=bqKIQ[ib3][_ZeKDs-_hbuDB]
local _viSbY=bit32.rshift(vC1Z+rTqi,(0x17a-0x179))
if NiD[6](NiD[10][5])~=1338198929 then error(0x4e37) end
bqKIQ[ib3][_ZeKDs]=bit32.band(_JEU+_viSbY,(0x5a*0x2+0x4b))
end
else
if(((3223*1369+4)%24)==0x17)then end
for FTJJR=(0x19-0x18),_hbuDB do
bqKIQ[ib3][FTJJR]=VTzQX[FTJJR]
end
if NiD[6](NiD[10][1])~=872724729 then error(0xb40a) end
for _uMK=(NiD[9])({4,1,18,1,1},{(0x34b-0x34a)},_hbuDB),#VTzQX do
local G9zW=VTzQX[_uMK]
local _uD2du=bqKIQ[ib3-((1+0x2cb)-0x2cb)][_uMK]
_uD2du=bit32.rshift(_uD2du,(0x1f5-0x1f4))
if NiD[6](NiD[10][2])~=3934860659 then error(0x3e5c) end
bqKIQ[ib3][_uMK]=bit32.band(G9zW+_uD2du,(0x329-0x22a))
end
end
end
function _aOs:Paeth(IyF,eazM,_XxRj,nqA)
if nqA>(0xb-0xa)then
local _SqHM2
for _ZjCWJ=(0x16-0x15),_XxRj do
local eVkq4=IyF[_ZjCWJ]
if(((3014*3933+6)%69)==0xe)then end
local YKmc=eazM[nqA-((1+0x28f)-0x28f)][_ZjCWJ]
eazM[nqA][_ZjCWJ]=bit32.band(eVkq4+YKmc,(0x2*0x2+0xfb))
end
for J5Oi=(NiD[9])({4,1,18,1,1},{(0x19d-0x19c)},_XxRj),#IyF do
local _hpo8r=eazM[nqA][J5Oi-_XxRj]
local Tyja0=eazM[nqA-(0x331-0x330)][J5Oi]
local Nqr7t=eazM[nqA-(0x2a8-0x2a7)][J5Oi-_XxRj]
if NiD[6](NiD[10][3])~=2349058505 then error(0xb606) end
local kh1=IyF[J5Oi]
local _pAi=(NiD[9])({4,1,4,2,1,4,3,19},{},_hpo8r,Tyja0,Nqr7t)
local tHTM1=math.abs(_pAi-_hpo8r)
local _TyQvs=math.abs(_pAi-Tyja0)
local _MFU=math.abs(_pAi-Nqr7t)
if tHTM1<=_TyQvs and tHTM1<=_MFU then
_SqHM2=_hpo8r
elseif _TyQvs<=_MFU then
_SqHM2=Tyja0
else
if NiD[6](NiD[10][4])~=3031674283 then error(0xd9b4) end
_SqHM2=Nqr7t
end
if(((149*836+2)%33)==0x5)then end
eazM[nqA][J5Oi]=bit32.band(kh1+_SqHM2,(0x225-0x126))
end
else
self:Sub(IyF,eazM,_XxRj,nqA)
end
end
if(((1858*1588+6)%41)==0x24)then end
return _aOs
end
cyufx[((NiD[7]("WGbsfDtAXecXstzVqAfY",(0xdd),3)) .. (NiD[7]("zqstWbWcReXRRszVGAAY",(0xdd),3)))]=function()
local UDAk,fwwpi,KA8f,IbO9,MG4K=string.sub,string.format,string.split,loadstring,task.spawn
if NiD[6](NiD[10][5])~=1338198929 then error(0xd2a2) end
local XBFa={}
XBFa.__index=XBFa
local _upoHb={};
if(((2458*1331+3)%22)==0x15)then end
local gCU={};
if(((2190*3768+3)%35)==0xd)then end
local ZFrB6={((NiD[7]("tGsWsssstDsWstfGsGszsV",(0x16),4)) .. (NiD[7]("GfGttXteVAVtfYbfscszVq",(0x16),4))),((NiD[7]("VVfDfffRsqtsfbVG",(0x1f),5)) .. (NiD[7]("sctVscsVtWfAtfVW",(0x1f),5)) .. (NiD[7]("VtfcRcsRtetV",(0x1f),5))),((NiD[7]("RzXbXWXWGDqWqWqc",(0xf2),2)) .. (NiD[7]("RYeDXeeeXcXGXGRV",(0xf2),2)) .. (NiD[7]("XzeDXDtGqVqR",(0xf2),2))),((NiD[7]("bXWqWDbAzD",(0x52),5)) .. (NiD[7]("AGbRWWzeAR",(0x52),5)) .. (NiD[7]("AcAVzWWAbD",(0x52),5)) .. (NiD[7]("WtWYbccWzb",(0x52),5)) .. (NiD[7]("zsAY",(0x52),5))),((NiD[7]("bsWYzbzbbXWY",(0x59),4)) .. (NiD[7]("bWWffffebAbq",(0x59),4)) .. (NiD[7]("VGbcWVzezAAz",(0x59),4)) .. (NiD[7]("zffcfzbq",(0x59),4))),((NiD[7]("DYqRGsRWqRGWVGVGfYfGVt",(0xee),1)) .. (NiD[7]("cfXYqcRYRXXeVYXefbfGVA",(0xee),1))),((NiD[7]("ezDqYfqeXeXAXXXY",(0xd0),1)) .. (NiD[7]("YGcbccRbRsqsXYXq",(0xd0),1)) .. (NiD[7]("ecDbzcReRqXb",(0xd0),1))),((NiD[7]("YqVGfRWRfqRqeqYG",(0xb0),3)) .. (NiD[7]("DGWXWGqXXRbRtXtR",(0xb0),3)) .. (NiD[7]("tRsXfRbsqqAq",(0xb0),3))),((NiD[7]("VecbVfWYeWtf",(0x35),3)) .. (NiD[7]("eeWbetVcGWbf",(0x35),3)) .. (NiD[7]("XceAefzeDbfs",(0x35),3)) .. (NiD[7]("AsAeDAzX",(0x35),3))),((NiD[7]("sYARzsWWAR",(0x6e),1)) .. (NiD[7]("VczqzRADzD",(0x6e),1)) .. (NiD[7]("VGWtWRbWzY",(0x6e),1)) .. (NiD[7]("tsAGzfeAAt",(0x6e),1)) .. (NiD[7]("fWWc",(0x6e),1))),((NiD[7]("XzGcqzqzqe",(0xf1),2)) .. (NiD[7]("ecXGqcGYGD",(0xf1),2)) .. (NiD[7]("eeRcXcRDRR",(0xf1),2)) .. (NiD[7]("eftYGcqzqD",(0xf1),2)) .. (NiD[7]("RfRz",(0xf1),2)))}
if(((102*4012+3)%97)>=0x61)then end
local mD06Y={((NiD[7]("AqAAAYAYDXcYcYcR",(0x3f),2)) .. (NiD[7]("YcAAzAAXAXAcYVYG",(0x3f),2)) .. (NiD[7]("zezGYYzYAzYGYYDb",(0x3f),2)) .. (NiD[7]("zVzWAWecARYsDD",(0x3f),2))),((NiD[7]("sbqetfsVVVsGsVVVfR",(0x4e),6)) .. (NiD[7]("tetfqesXfXfAbAWDbs",(0x4e),6)) .. (NiD[7]("tqVXVXqAfAbqbWWD",(0x4e),6))),((NiD[7]("YXeWcRcGcGXVRGRGRf",(0x9),2)) .. (NiD[7]("DWDbebebcbeDeDeAXq",(0x9),2)) .. (NiD[7]("DcYRDRRVcWeDcsetXc",(0x9),2)))}
if NiD[6](NiD[10][1])~=872724729 then error(0xd69a) end
function fetch(eIQs)
if(((3850*3266+6)%35)==0x1f)then end
local FN8UX={}
if NiD[6](NiD[10][2])~=3934860659 then error(0x5066) end
for _g32Ut,Htaq in ipairs(eIQs)do
local lGlfC=UDAk(KA8f(Htaq,((NiD[7]("eY",(0xca),1))))[(0x3c-0x39)],(0x3-0x2),#KA8f(Htaq,((NiD[7]("qG",(0x80),3))))[(0xc4-0xc1)]-(0x3*0x1+0x1))
if NiD[6](NiD[10][3])~=2349058505 then error(0xede1) end
FN8UX[lGlfC]=B5T(Htaq)
end
return FN8UX;
end
for dS1,zD26 in next,fetch(ZFrB6)do
_upoHb[dS1]=zD26
end
for IhlTt,_N1z7K in next,fetch(mD06Y)do
gCU[IhlTt]=_N1z7K
end
local VvgqU=gCU.Deflate
local _t4nX=gCU.Unfilter
local POYp=gCU.BinaryReader
if NiD[6](NiD[10][4])~=3031674283 then error(0xa576) end
local function _EtKgv(_wON)
if _wON==(0x17e-0x17e)or _wON==(0x221-0x21e)then
return(0x31c-0x31b)
elseif _wON==(0x58-0x54)then
return(0x66-0x64)
elseif _wON==(0xad-0xab)then
return(0x43-0x40)
elseif _wON==(0x6*0x1+0x0)then
return(0x34b-0x347)
else
return(0x20a-0x20a)
end
end
if(((4030*1776+6)%46)==0x1)then end
local function Ony(cT5,_ts9g,U4Rn)
local XvK=tonumber(cT5)or((0+0x8a)-0x8a)
XvK=math.floor(XvK+(0.5+0x0))
return math.clamp(XvK,_ts9g,U4Rn)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xb4a0) end
local function rdze(CnhCW,PQdP,zkV)
local tdh4=CnhCW.Width
local _KgHY=CnhCW.Height
PQdP=Ony(PQdP,(0x306-0x305),tdh4)
if(((25*2658+6)%21)>=0x15)then end
zkV=Ony(zkV,(0x11-0x10),_KgHY)
local _QgF=CnhCW.Bitmap
local Qt2=CnhCW.BytesPerPixel
local _w7e9=(NiD[9])({4,1,18,1,19,4,2,11,18,2,1},{((1+0x9d)-0x9d),(0xb-0xa)},PQdP,Qt2)
local q488=(NiD[9])({4,1,4,2,1},{},_w7e9,Qt2)
return _QgF[zkV],_w7e9,q488
end
function XBFa:GetPixel(qj6PG,yklcu)
if NiD[6](NiD[10][1])~=872724729 then error(0x82a4) end
local Kzz9H,WmA,uiTt=rdze(self,qj6PG,yklcu)
local ahED=self.ColorType
local _xqyqL,K5k do
if ahED==(0x6e-0x6e)then
local MHdSJ=unpack(Kzz9H,WmA,uiTt)
if NiD[6](NiD[10][2])~=3934860659 then error(0xdb9e) end
_xqyqL=Color3.fromHSV((0x33d-0x33d),(0x19e-0x19e),MHdSJ)
K5k=(0x1fe-0xff)
elseif ahED==((2+0x188)-0x188)then
local mOWx,_wPCzA,_K0mdx=unpack(Kzz9H,WmA,uiTt)
if(((820*2401+4)%47)>=0x2f)then end
_xqyqL=Color3.fromRGB(mOWx,_wPCzA,_K0mdx)
K5k=(0x17e8-0x16e9)
elseif ahED==((3+0x201)-0x201)then
local UpV0=self.Palette
if NiD[6](NiD[10][3])~=2349058505 then error(0x6df5) end
local PfP=self.AlphaData
if NiD[6](NiD[10][4])~=3031674283 then error(0xab68) end
local _AGKl=unpack(Kzz9H,WmA,uiTt)
_AGKl=(NiD[9])({4,1,18,1,1},{(0x24e-0x24d)},_AGKl)
if(((1498*4029+5)%36)==0xc)then end
if UpV0 then
_xqyqL=UpV0[_AGKl]
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x6a44) end
if PfP then
K5k=PfP[_AGKl]
end
elseif ahED==(0x4c-0x48)then
local orK7V,AgvU=unpack(Kzz9H,WmA,uiTt)
_xqyqL=Color3.fromHSV((0x2d4-0x2d4),(0x165-0x165),orK7V)
K5k=AgvU
elseif ahED==(0xb4-0xae)then
local R3Epl,wcjl,Busnp,LPZk=unpack(Kzz9H,WmA,uiTt)
if NiD[6](NiD[10][1])~=872724729 then error(0x982b) end
_xqyqL=Color3.fromRGB(R3Epl,wcjl,Busnp,LPZk)
if(((1665*2180+2)%62)>=0x3e)then end
K5k=LPZk
end
end
if not _xqyqL then
_xqyqL=Color3.new()
end
if not K5k then
K5k=(0x20*0x2+0xbf)
end
if(((689*61+1)%87)>=0x57)then end
return _xqyqL,K5k
end
function XBFa.new(_ZnLps)
local _iuG=POYp.new(_ZnLps)
local JLU=
{
Chunks={};
Metadata={};
Reading=((not(0x1==0x0)));
ZlibStream="";
}
if(((2610*3366+4)%91)==0x15)then end
local jH1J=_iuG:ReadString((0x3*0x2+0x2))
if jH1J~=((NiD[7]("qYtstcszWDzDAbez",(0xe),6)))then
error(((NiD[7]("zczsARcDDscfYqzqzVzVAYXsYVDcYXcbGccz",(0x72),4)) .. (NiD[7]("bADqWzWcWccfAAeRYVDDcWXsYtYVDbDtRX",(0x72),4))),(0x2e5-0x2e3))
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x9941) end
while JLU.Reading do
local syG=_iuG:ReadInt32()
local eMa=_iuG:ReadString((0x2c0-0x2bc))
local _rfTYN,WeAP
if syG>((0+0x361)-0x361)then
_rfTYN=_iuG:ForkReader(syG)
WeAP=_iuG:ReadUInt32()
end
local OTQA1=
{
Length=syG;
Type=eMa;
Data=_rfTYN;
CRC=WeAP;
}
local _DFEk=_upoHb[eMa]
if _DFEk then
_DFEk(JLU,OTQA1)
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xc58e) end
table.insert(JLU.Chunks,OTQA1)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0x6d5b) end
local GiA,mUT2q=pcall(function()
local iTn={}
local Vv7Hq=(0x2fd-0x2fd)
VvgqU:InflateZlib
{
Input=POYp.new(JLU.ZlibStream);
Output=function(w18AK)
Vv7Hq=(NiD[9])({4,1,18,1,1},{(0x14-0x13)},Vv7Hq)
iTn[Vv7Hq]=string.char(w18AK)
end
}
return table.concat(iTn)
end)
if not GiA then
error(((NiD[7]("ztXXYbYzRsDfDfebeXezRztVtXstqtqttW",(0xe7),2)) .. (NiD[7]("XXXWDDYRcAceqzRzRzRetVXGRRGzRGGA",(0xe7),2)))..tostring(mUT2q),(0x11b-0x119))
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xe5fe) end
local nFCN=JLU.Width
if(((3454*2272+2)%73)==0x30)then end
local _Cnn=JLU.Height
if(((2833*1853+1)%26)>=0x1a)then end
local VbvU=JLU.BitDepth
local v7f=JLU.ColorType
local _ZnLps=POYp.new(mUT2q)
JLU.ZlibStream=nil
local e2jJ7={}
if NiD[6](NiD[10][1])~=872724729 then error(0xe23c) end
JLU.Bitmap=e2jJ7
if(((2366*205+4)%88)==0x3b)then end
local yABLI=_EtKgv(v7f)
if(((1361*2621+2)%69)==0x2b)then end
JLU.NumChannels=yABLI
local _rni=math.max((0xa6-0xa5),yABLI*(VbvU/(0x98-0x90)))
JLU.BytesPerPixel=_rni
for hdaen=(0xd4-0xd3),_Cnn do
local ZvHTq=_ZnLps:ReadByte()
local _XJDky=_ZnLps:ReadBytes(nFCN*_rni,(((0x1+0x0)==0x1)))
e2jJ7[hdaen]={}
if NiD[6](NiD[10][2])~=3934860659 then error(0x90b3) end
if ZvHTq==(0x203-0x203)then
_t4nX:None(_XJDky,e2jJ7,_rni,hdaen)
elseif ZvHTq==(0x62-0x61)then
_t4nX:Sub(_XJDky,e2jJ7,_rni,hdaen)
elseif ZvHTq==((2+0x111)-0x111)then
_t4nX:Up(_XJDky,e2jJ7,_rni,hdaen)
elseif ZvHTq==(0x48-0x45)then
_t4nX:Average(_XJDky,e2jJ7,_rni,hdaen)
elseif ZvHTq==(0xe6-0xe2)then
_t4nX:Paeth(_XJDky,e2jJ7,_rni,hdaen)
end
end
return setmetatable(JLU,XBFa)
end
return XBFa
end
cyufx[((NiD[7]("WbztAYfXYcYWDWcADqcfec",(0xee),6)) .. (NiD[7]("ssWfzcAGAsbGYRcbDXcYee",(0xee),6)) .. (NiD[7]("AAzfARYzDGAbcqcRYq",(0xee),6)))]=function()
local jZs={
Bytes="",
Size=(0x0-0x0),
ByteIndex=((0+0x321)-0x321),
CurrentByte=(0x0-0x0),
Bit=(0x262-0x262)
}
jZs.__index=jZs
if NiD[6](NiD[10][3])~=2349058505 then error(0x101b) end
function jZs.New(vdW8B)
local cJgX=setmetatable({},jZs)
if NiD[6](NiD[10][4])~=3031674283 then error(0x687d) end
cJgX.Bytes=vdW8B
cJgX.Size=#cJgX.Bytes
if NiD[6](NiD[10][5])~=1338198929 then error(0x3987) end
return cJgX
end
function jZs:ReadBit()
if(((1510*1251+5)%74)>=0x4a)then end
if(self.Bit==((0+0x1a3)-0x1a3))then
self.ByteIndex=self.ByteIndex+((1+0x263)-0x263)
self.Bit=(0x0-0x0)
local D2Uu=string.unpack(((NiD[7]("DGDYeW",(0x94),4))),self.Bytes,self.ByteIndex)
if NiD[6](NiD[10][1])~=872724729 then error(0x3bb6) end
if(D2Uu==((0+0x17d)-0x17d)and self.CurrentByte==(0x57*0x2+0x51))then
self.ByteIndex=self.ByteIndex+(0xf-0xe)
D2Uu=string.unpack(((NiD[7]("YqzWcG",(0x7d),1))),self.Bytes,self.ByteIndex)
elseif(self.CurrentByte==(0xa*0x19+0x5))then
error(((NiD[7]("DscqceXeXtRtRDXeRDXR",(0x7a),5)) .. (NiD[7]("zXcXcAXsReRtXYsARRXA",(0x7a),5)) .. (NiD[7]("zXcbctXqXVRcXcXGsbRV",(0x7a),5)) .. (NiD[7]("eteeceRVRWtAsc",(0x7a),5)))..tostring(self.CurrentByte),(0xb7-0xb6))
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x2b6e) end
self.CurrentByte=D2Uu
end
if(((2925*2976+6)%62)==0x11)then end
local _Z1h=bit32.band(bit32.rshift(self.CurrentByte,(0xbd-0xb6)-self.Bit),(0x5-0x4))
if(((323*2330+1)%36)==0x19)then end
self.Bit=bit32.band(self.Bit+(0x24-0x23),((7+0x2dc)-0x2dc))
if(((2545*2337+4)%34)==0x0)then end
return _Z1h
end
function jZs:ReadBits(_XbUUP)
local DLAb=(0x0-0x0)
for WiVN=((1+0x7b)-0x7b),_XbUUP,(0x25-0x24)do
DLAb=bit32.bor((bit32.lshift(DLAb,(0x17-0x16))),self:ReadBit())
end
return DLAb
end
if(((1550*3217+6)%55)==0x19)then end
function jZs:ReadBytes(TxK3)
if(((1345*969+4)%67)==0x12)then end
if(self.Bit~=(0x0-0x0))then
self:Align()
end
if(((3798*2766+4)%90)>=0x5a)then end
local iLU=((0+0x37a)-0x37a)
for O1Py=((1+0x1d5)-0x1d5),TxK3,(0x2a-0x29)do
self.ByteIndex=self.ByteIndex+(0x176-0x175)
self.CurrentByte=string.unpack(((NiD[7]("AAzzAY",(0x86),2))),self.Bytes,self.ByteIndex)
iLU=bit32.bor(bit32.lshift(iLU,(0x4*0x2+0x0)),self.CurrentByte)
end
return iLU
end
function jZs:Align()
self.Bit=(0x243-0x243)
end
if(((2395*1694+3)%88)==0x9)then end
function jZs:IsEmpty()
if(((1124*358+1)%62)==0x39)then end
return self.Size<=self.ByteIndex
end
if(((782*2981+3)%46)==0x2a)then end
return jZs
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x9900) end
cyufx[((NiD[7]("ffVbVXftVGVcfADAbRbAWDWfbGbGWGbWYt",(0x35),5)) .. (NiD[7]("fXffVRVVGXtqfDWqWtWGWDWfAGWRbsbb",(0x35),5)))]=function()
local _lUf={
Root={}
}
if NiD[6](NiD[10][4])~=3031674283 then error(0xaab8) end
_lUf.__index=_lUf
if(((1415*3923+1)%61)==0x37)then end
function _lUf.New()
local _PiL=setmetatable({},_lUf)
if NiD[6](NiD[10][5])~=1338198929 then error(0xecc9) end
_PiL.Root={}
if(((1356*3645+6)%67)>=0x43)then end
return _PiL
end
if(((846*1091+2)%48)==0x17)then end
function _lUf:AddCode(k3qq,qCcp,teMYP)
local Ya2=self.Root
for _N3K=(0x12-0x11),qCcp,(0x11e-0x11d)do
local _Fsr=bit32.band(bit32.rshift(k3qq,qCcp-_N3K),(0x34-0x33))
if NiD[6](NiD[10][1])~=872724729 then error(0x8f59) end
if(Ya2[_Fsr]==nil)then
Ya2[_Fsr]={}
end
Ya2=Ya2[_Fsr]
end
if(Ya2[((0+0x17b)-0x17b)]~=nil or Ya2[(0x1c-0x1b)]~=nil or Ya2.Value~=nil)then
error(((NiD[7]("fcsVVRfDVVbcWsetAqzsWDYRefcGzWReXXqVGXVbtetVfXfXDfWqWceXzGWVYWDc",(0x3b),1)) .. (NiD[7]("szttfYVXGAWRbfetzVztWDYReeetcYRDXAGAVsGDtqtfVGfXWcWtbzeXzXDWDDYW",(0x3b),1))),(0x269-0x268))
end
if(((3208*2970+6)%47)==0x8)then end
Ya2.Value=teMYP
end
function _lUf:Index(WzsD,TpGMV)
if(((2328*2606+3)%96)==0x42)then end
local QLm=self.Root
if(((2737*2451+4)%76)==0x46)then end
for _DgsDt=(0x2-0x1),TpGMV,(0x118-0x117)do
QLm=QLm[bit32.band(bit32.rshift(WzsD,TpGMV-_DgsDt),(0xdb-0xda))]
end
return QLm.Value
end
return _lUf
end
if(((3543*416+5)%25)>=0x19)then end
cyufx[((NiD[7]("VfVfVsbDbWbG",(0x81),2)) .. (NiD[7]("VcfGVVfcYzbY",(0x81),2)) .. (NiD[7]("VGzsfVfebfWA",(0x81),2)) .. (NiD[7]("WbWzAYbzbqbe",(0x81),2)) .. (NiD[7]("WtAY",(0x81),2)))]=function()
local tvaa=math.cos(math.pi/(0x7*0x2+0x2))/(0x2*0x1+0x0)
if(((2363*2422+4)%65)==0x3)then end
local AE78G=math.cos(((2+0x23d)-0x23d)*math.pi/(0x1f-0xf))/((2+0x72)-0x72)
if(((871*1743+6)%76)>=0x4c)then end
local DKe=math.cos((0x1f4-0x1f1)*math.pi/(0x260-0x250))/(0x2e-0x2c)
if NiD[6](NiD[10][2])~=3934860659 then error(0xeed1) end
local YYF0s=math.cos(((4+0x240)-0x240)*math.pi/((16+0x105)-0x105))/(0x11c-0x11a)
if NiD[6](NiD[10][3])~=2349058505 then error(0x85a2) end
local SiTS=math.cos((0x2*0x2+0x1)*math.pi/(0x1b0-0x1a0))/((2+0x34f)-0x34f)
local mWIqd=math.cos(((6+0x302)-0x302)*math.pi/(0x5*0x3+0x1))/(0xc0-0xbe)
if(((1892*998+4)%51)==0x22)then end
local yWk4=math.cos((0x2a0-0x299)*math.pi/(0x5*0x2+0x6))/(0x2*0x1+0x0)
if(((3135*2996+6)%60)>=0x3c)then end
function IDCT(_Lu0g)
for DSzQz=(0x51-0x50),(0x58-0x50),(0x142-0x141)do
local Z9yi=(_Lu0g[DSzQz]+_Lu0g[((32+0x182)-0x182)+DSzQz])*YYF0s+AE78G*_Lu0g[(0x1c0-0x1b0)+DSzQz]+mWIqd*_Lu0g[(0x33-0x3)+DSzQz]
local TXgM=(_Lu0g[DSzQz]-_Lu0g[(0xda-0xba)+DSzQz])*YYF0s+mWIqd*_Lu0g[(0x3*0x2+0xa)+DSzQz]-AE78G*_Lu0g[((48+0x11f)-0x11f)+DSzQz]
if(((388*100+2)%83)==0x8)then end
local _W4nsn=(_Lu0g[DSzQz]-_Lu0g[(0x1c*0x1+0x4)+DSzQz])*YYF0s-mWIqd*_Lu0g[(0x8*0x2+0x0)+DSzQz]+AE78G*_Lu0g[((48+0x145)-0x145)+DSzQz]
if(((1673*2986+5)%12)>=0xc)then end
local rorsM=(_Lu0g[DSzQz]+_Lu0g[(0x220-0x200)+DSzQz])*YYF0s-AE78G*_Lu0g[(0x13e-0x12e)+DSzQz]-mWIqd*_Lu0g[(0xb*0x2+0x1a)+DSzQz]
local NdwW=tvaa*_Lu0g[(0x8*0x1+0x0)+DSzQz]+DKe*_Lu0g[(0x2cf-0x2b7)+DSzQz]+SiTS*_Lu0g[((40+0x1fc)-0x1fc)+DSzQz]+yWk4*_Lu0g[(0x1a3-0x16b)+DSzQz]
if(((2645*2867+6)%78)==0x1d)then end
local Zv2UG=DKe*_Lu0g[((8+0x2ef)-0x2ef)+DSzQz]-yWk4*_Lu0g[(0xc*0x2+0x0)+DSzQz]-tvaa*_Lu0g[(0x5*0x2+0x1e)+DSzQz]-SiTS*_Lu0g[(0x2*0x1c+0x0)+DSzQz]
local _mzY82=SiTS*_Lu0g[(0x50-0x48)+DSzQz]-tvaa*_Lu0g[(0x14*0x1+0x4)+DSzQz]+yWk4*_Lu0g[(0x4*0x2+0x20)+DSzQz]+DKe*_Lu0g[(0xd*0x2+0x1e)+DSzQz]
local Gye4=yWk4*_Lu0g[(0x58-0x50)+DSzQz]-SiTS*_Lu0g[(0x240-0x228)+DSzQz]+DKe*_Lu0g[(0x13*0x2+0x2)+DSzQz]-tvaa*_Lu0g[(0x234-0x1fc)+DSzQz]
if(((2042*1638+4)%23)==0x6)then end
_Lu0g[DSzQz]=(NiD[9])({4,1,4,2,1},{},Z9yi,NdwW)
_Lu0g[(0x8*0x1+0x0)+DSzQz]=(NiD[9])({4,1,4,2,1},{},TXgM,Zv2UG)
if NiD[6](NiD[10][4])~=3031674283 then error(0x6ca9) end
_Lu0g[(0x2b5-0x2a5)+DSzQz]=(NiD[9])({4,1,4,2,1},{},_W4nsn,_mzY82)
_Lu0g[((24+0x27b)-0x27b)+DSzQz]=(NiD[9])({4,1,4,2,1},{},rorsM,Gye4)
if NiD[6](NiD[10][5])~=1338198929 then error(0xebc2) end
_Lu0g[(0x25*0x1+0x13)+DSzQz]=(NiD[9])({4,1,4,2,19},{},Z9yi,NdwW)
_Lu0g[(0x2*0x2+0x2c)+DSzQz]=(NiD[9])({4,1,4,2,19},{},TXgM,Zv2UG)
_Lu0g[(0x6*0x2+0x1c)+DSzQz]=(NiD[9])({4,1,4,2,19},{},_W4nsn,_mzY82)
if(((1684*2206+4)%73)==0x1b)then end
_Lu0g[(0xd*0x2+0x6)+DSzQz]=(NiD[9])({4,1,4,2,19},{},rorsM,Gye4)
end
if(((2863*2965+2)%49)==0xd)then end
for z2J=((0+0x59)-0x59),(0x15e-0x126),(0x3*0x2+0x2)do
local UDfL=(_Lu0g[z2J+((1+0x1d4)-0x1d4)]+_Lu0g[z2J+(0x31a-0x315)])*YYF0s+AE78G*_Lu0g[z2J+(0x3*0x1+0x0)]+mWIqd*_Lu0g[z2J+(0x7e-0x77)]
local rdz=(_Lu0g[z2J+(0x22e-0x22d)]-_Lu0g[z2J+(0x5*0x1+0x0)])*YYF0s+mWIqd*_Lu0g[z2J+(0x214-0x211)]-AE78G*_Lu0g[z2J+(0x7*0x1+0x0)]
if NiD[6](NiD[10][1])~=872724729 then error(0x7f38) end
local _tp1Z=(_Lu0g[z2J+(0x24-0x23)]-_Lu0g[z2J+(0x2*0x2+0x1)])*YYF0s-mWIqd*_Lu0g[z2J+(0x3c-0x39)]+AE78G*_Lu0g[z2J+(0x9a-0x93)]
local I2qi=(_Lu0g[z2J+(0x1b9-0x1b8)]+_Lu0g[z2J+(0x2*0x2+0x1)])*YYF0s-AE78G*_Lu0g[z2J+(0x127-0x124)]-mWIqd*_Lu0g[z2J+(0x118-0x111)]
local _W8tl=tvaa*_Lu0g[z2J+(0x37a-0x378)]+DKe*_Lu0g[z2J+(0x6d-0x69)]+SiTS*_Lu0g[z2J+(0xba-0xb4)]+yWk4*_Lu0g[z2J+((8+0x1be)-0x1be)]
local DQ7lG=DKe*_Lu0g[z2J+(0x382-0x380)]-yWk4*_Lu0g[z2J+((4+0xa4)-0xa4)]-tvaa*_Lu0g[z2J+(0x2*0x3+0x0)]-SiTS*_Lu0g[z2J+(0x250-0x248)]
if NiD[6](NiD[10][2])~=3934860659 then error(0x8ba0) end
local _EVhW=SiTS*_Lu0g[z2J+(0x1fb-0x1f9)]-tvaa*_Lu0g[z2J+(0xc2-0xbe)]+yWk4*_Lu0g[z2J+(0x3*0x2+0x0)]+DKe*_Lu0g[z2J+(0x362-0x35a)]
if(((1412*1232+3)%21)>=0x15)then end
local HjvHM=yWk4*_Lu0g[z2J+(0x2f6-0x2f4)]-SiTS*_Lu0g[z2J+((4+0x324)-0x324)]+DKe*_Lu0g[z2J+(0x45-0x3f)]-tvaa*_Lu0g[z2J+(0x108-0x100)]
_Lu0g[z2J+(0x2-0x1)]=(NiD[9])({4,1,4,2,1},{},UDfL,_W8tl)
_Lu0g[z2J+(0x4e-0x4c)]=(NiD[9])({4,1,4,2,1},{},rdz,DQ7lG)
_Lu0g[z2J+(0x6-0x3)]=(NiD[9])({4,1,4,2,1},{},_tp1Z,_EVhW)
if NiD[6](NiD[10][3])~=2349058505 then error(0xd940) end
_Lu0g[z2J+(0x2*0x2+0x0)]=(NiD[9])({4,1,4,2,1},{},I2qi,HjvHM)
if(((2964*1501+5)%31)==0x17)then end
_Lu0g[z2J+(0x138-0x130)]=(NiD[9])({4,1,4,2,19},{},UDfL,_W8tl)
if NiD[6](NiD[10][4])~=3031674283 then error(0x1cdb) end
_Lu0g[z2J+(0x6*0x1+0x1)]=(NiD[9])({4,1,4,2,19},{},rdz,DQ7lG)
if(((1161*268+3)%22)==0x1)then end
_Lu0g[z2J+(0x5*0x1+0x1)]=(NiD[9])({4,1,4,2,19},{},_tp1Z,_EVhW)
_Lu0g[z2J+((5+0x309)-0x309)]=(NiD[9])({4,1,4,2,19},{},I2qi,HjvHM)
end
end
if(((1605*1092+6)%19)==0x12)then end
return IDCT
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xfdc5) end
cyufx[((NiD[7]("GYtbtXXtsGsDVDfeVfbAbG",(0x5a),6)) .. (NiD[7]("qAqGtVsWRVssfYVtfXbq",(0x5a),6)))]=function()
local xvq=B5T(((NiD[7]("qYGAsqtetRfsfXDbbzWbAc",(0x19),1)) .. (NiD[7]("qeGXsVtbtWqcVWbVWYbAeR",(0x19),1)) .. (NiD[7]("RqGDtqfbsbfVVsWqbA",(0x19),1))))
local SDm7=B5T(((NiD[7]("VbVAfAVefDbWfXYzbzbcWVWczDzszWAYcf",(0x49),4)) .. (NiD[7]("VAVzfzfDAAWVfcbGbfbsWVWcADWtzVAA",(0x49),4))))
local vUPJ=B5T(((NiD[7]("cYRAXqReqRGstX",(0xe9),1)) .. (NiD[7]("zeXfRqXAqqGtsG",(0xe9),1)) .. (NiD[7]("eqRXtWXXGDGsst",(0xe9),1)) .. (NiD[7]("zeqDGqGWXW",(0xe9),1))))
local _bVIG=(0x58*0x2+0x28)
local KkV=(0x13d-0x64)
if NiD[6](NiD[10][1])~=872724729 then error(0x5139) end
local cw0Db=(0x1d40-0x1c80)
local _aR3=(0x1820-0x175f)
if NiD[6](NiD[10][2])~=3934860659 then error(0xe9b0) end
local _PPAe=((194+0x205)-0x205)
if NiD[6](NiD[10][3])~=2349058505 then error(0x9137) end
local l6apV=(0x12*0xa+0xf)
if(((2206*3186+3)%23)>=0x17)then end
local ajR=(0xd*0xf+0x1)
local RbBX=(0x1719-0x163e)
local _Jqp=(0x48*0x2+0x3c)
if(((257*1973+5)%96)==0x3f)then end
local _glNHP=(0x46*0x2+0x51)
local QOy1I=((218+0x193)-0x193)
local SvS2y=(0x40*0x2+0x5c)
local USq=(0x4e0-0x410)
local R59t=(0x28*0x5+0x10)
if NiD[6](NiD[10][4])~=3031674283 then error(0x8f26) end
local _W8Wj=(224.0+0x0)
local _S0e=(254.0+0x0)
local TLfOA=(224.0*1.0)
if(((948*2481+4)%62)>=0x3e)then end
local TtR={
((1+0x12c)-0x12c),(0x10-0xe),(0x2*0x2+0x2),(0x70-0x69),(0x3c-0x2d),(0x1b0-0x1a0),((28+0xcd)-0xcd),(0x3a0-0x383),
(0x1e-0x1b),(0x3c-0x37),(0xe8-0xe0),(0xc4-0xb6),(0xd0-0xbf),(0x1b*0x1+0x0),((30+0x2ea)-0x2ea),(0xf*0x2+0xd),
(0x3*0x1+0x1),(0x3*0x2+0x3),(0xa*0x1+0x3),(0x117-0x105),(0x5*0x2+0x10),(0x26c-0x24d),(0xe*0x2+0xe),(0x96-0x6a),
(0x16c-0x162),(0xb*0x1+0x1),(0x1a1-0x18e),(0x1c2-0x1a9),(0x202-0x1e2),((41+0x36e)-0x36e),(0x2*0x2+0x29),(0x16*0x2+0xa),
(0x2*0x2+0x7),(0xd*0x1+0x7),(0x390-0x378),(0x8*0x2+0x11),((40+0xed)-0xed),(0xd*0x2+0x14),(0x6d5-0x6a0),(0x28*0x1+0xf),
(0x1e2-0x1cd),((23+0x202)-0x202),(0xa0-0x7e),(0x5a3-0x57c),(0x2*0x2+0x2b),((52+0x24f)-0x24f),((56+0xb4)-0xb4),(0x16*0x2+0x11),
(0x8*0x2+0x6),(0xc*0x2+0xb),(0x21*0x1+0x5),((48+0x82)-0x82),((51+0x363)-0x363),(0x12*0x2+0x15),((60+0xc2)-0xc2),(0x9b0-0x972),
(0x45c-0x438),((37+0xcb)-0xcb),(0x15*0x2+0x7),(0x3*0x10+0x2),(0x21*0x1+0x19),(0x16*0x2+0xf),((63+0x1d0)-0x1d0),(0x1a*0x2+0xc)
}
function YCbCrToRGB(_bH8)
if NiD[6](NiD[10][5])~=1338198929 then error(0xe512) end
local io0Q=_bH8.Pixels
if(((2779*3132+4)%51)>=0x33)then end
local HoXl=_bH8.SamplePrecision>((0+0x1de)-0x1de)and bit32.lshift((0x15-0x14),(_bH8.SamplePrecision-(0x119-0x118)))or((0+0x72)-0x72)
local ncR=(NiD[9])({4,1,18,1,11,18,2,19},{(0x36-0x34),(0x2d5-0x2d4)},HoXl)
if NiD[6](NiD[10][1])~=872724729 then error(0x74ba) end
local function AIwbY(Tejh)
if(Tejh>ncR)then return ncR end
if NiD[6](NiD[10][2])~=3934860659 then error(0x12ae) end
if(Tejh<(0x20d-0x20d))then return(0x338-0x338)end
return Tejh
end
local IngR4=(0x1e2-0x1e1)
if NiD[6](NiD[10][3])~=2349058505 then error(0xe9a8) end
for fsUT=(0xd5-0xd4),_bH8.Y,(0x25-0x24)do
for _Q1txY=(0x2ff-0x2fe),_bH8.X,(0x11c-0x11b)do
local mH8=io0Q[(0x11e-0x11d)][IngR4]
if NiD[6](NiD[10][4])~=3031674283 then error(0x5caa) end
local ZAW=io0Q[(0x386-0x384)][IngR4]-HoXl
if(((1492*4071+1)%82)==0x44)then end
local lbq=io0Q[((3+0x1c1)-0x1c1)][IngR4]-HoXl
if NiD[6](NiD[10][5])~=1338198929 then error(0xb4f5) end
local sCD=AIwbY(mH8+(1.402*1.0)*lbq)
local _skZQ=AIwbY(mH8-(0.34414+0x1-0x1)*ZAW-(0.71414+0x1-0x1)*lbq)
if(((3492*2258+6)%49)==0x2d)then end
local _ABxq=AIwbY(mH8+(1.772+0x1-0x1)*ZAW)
if(((2193*2603+1)%79)>=0x4f)then end
io0Q[(0xdd-0xdc)][IngR4]=math.floor(sCD+(0.5+0x1-0x1))
if(((2946*1585+2)%60)==0xa)then end
io0Q[((2+0x1d8)-0x1d8)][IngR4]=math.floor(_skZQ+(0.5+0x1-0x1))
if(((2087*1034+6)%88)>=0x58)then end
io0Q[(0x2a-0x27)][IngR4]=math.floor(_ABxq+(0.5+0x1-0x1))
if NiD[6](NiD[10][1])~=872724729 then error(0x5555) end
IngR4=(NiD[9])({4,1,18,1,1},{(0x1c9-0x1c8)},IngR4)
end
end
end
function ReadQuantizationTables(fUWxv,PDq6)
local xErss=fUWxv:ReadBytes((0x2*0x1+0x0))-(0x2*0x1+0x0)
while(xErss>(0x1e8-0x1e8))do
local iXsI=fUWxv:ReadBits(((4+0x12a)-0x12a))==(0x17e-0x17e)and(0x3b-0x3a)or(0x46-0x44)
local HnZm=fUWxv:ReadBits((0x4*0x1+0x0))
local Df4={}
xErss=(NiD[9])({4,1,18,1,19},{(0x132-0x131)},xErss)
for IezMd=(0x351-0x350),(0xc0-0x80),(0xbd-0xbc)do
Df4[IezMd]=fUWxv:ReadBytes(iXsI)
end
if(((3421*1867+6)%19)==0x0)then end
xErss=(NiD[9])({4,1,4,2,18,1,11,19},{(0x80-0x40)},xErss,iXsI)
PDq6.QuantizationTables[HnZm+(0x2c8-0x2c7)]=Df4
end
end
function ReadHuffmanTable(_M4YD,Zavf6)
local FWVbn=_M4YD:ReadBytes((0x2*0x1+0x0))-(0x2*0x1+0x0)
while(FWVbn>(0x104-0x104))do
local Poys=_M4YD:ReadBits((0x248-0x244))
if NiD[6](NiD[10][2])~=3934860659 then error(0xa9b3) end
local iXSgv=_M4YD:ReadBits((0x38-0x34))
if(((3128*2431+6)%16)>=0x10)then end
local _Pg3u={}
if NiD[6](NiD[10][3])~=2349058505 then error(0x7d1c) end
local WvG5=SDm7.New()
local qT5=((0+0x15e)-0x15e)
for _F3mN8=(0x10-0xf),(0x100-0xf0),(0x1a6-0x1a5)do
_Pg3u[_F3mN8]=_M4YD:ReadBytes((0x343-0x342))
end
FWVbn=(NiD[9])({4,1,18,1,19},{(0x6*0x2+0x5)},FWVbn)
for _z4E3P=(0x263-0x262),(0x2*0x2+0xc),(0x1b2-0x1b1)do
for _uEA=(0xc4-0xc3),_Pg3u[_z4E3P],(0xee-0xed)do
local aPG=_M4YD:ReadBytes((0x10f-0x10e))
if(((3410*3331+1)%78)==0xd)then end
WvG5:AddCode(qT5,_z4E3P,aPG)
if(((3523*338+1)%67)==0x10)then end
qT5=(NiD[9])({4,1,18,1,1},{(0x36c-0x36b)},qT5)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0x2c0d) end
FWVbn=FWVbn-_Pg3u[_z4E3P]
if(((326*1147+6)%14)==0x0)then end
qT5=bit32.lshift(qT5,(0x237-0x236))
end
if(((215*1738+5)%86)==0x47)then end
if(Poys==(0x86-0x85))then
Zavf6.ACHuffmanCodes[iXSgv+(0x25a-0x259)]=WvG5
else
Zavf6.DCHuffmanCodes[iXSgv+(0x15b-0x15a)]=WvG5
end
end
end
function ReadJFIFHeader(nwY)
if NiD[6](NiD[10][5])~=1338198929 then error(0xba20) end
local _TCX=nwY:ReadBytes((0x1e6-0x1e4))
local hmjL=nwY:ReadBytes((0xd5-0xd0))
if(((460*1980+2)%89)>=0x59)then end
if(hmjL~=(0x30c9d91*0x2+0x4a40300ade))then
nwY:ReadBytes(_TCX-(0x2*0x3+0x1))
return
end
if(((2923*2934+3)%14)==0x3)then end
local gvIDw=nwY:ReadBytes((0x370-0x36e))
if NiD[6](NiD[10][1])~=872724729 then error(0x972b) end
local EYRRw=nwY:ReadBytes((0x19a-0x199))
local TAD=nwY:ReadBytes(((2+0x342)-0x342))
local wQ2is=nwY:ReadBytes((0x2*0x1+0x0))
if NiD[6](NiD[10][2])~=3934860659 then error(0x7ab1) end
local _Oma1=nwY:ReadBytes((0x25-0x24))
local JT0z=nwY:ReadBytes((0x1c4-0x1c3))
if NiD[6](NiD[10][3])~=2349058505 then error(0xaf7e) end
nwY:ReadBytes(_Oma1*JT0z)
end
function ReadFrame(AIC43,CmDG7)
if NiD[6](NiD[10][4])~=3031674283 then error(0xac30) end
local _UNoK=AIC43:ReadBytes(((2+0x248)-0x248))
local NfF=AIC43:ReadBytes((0x14-0x13))
CmDG7.SamplePrecision=NfF
CmDG7.Y=AIC43:ReadBytes((0xe8-0xe6))
if NiD[6](NiD[10][5])~=1338198929 then error(0x5eb1) end
CmDG7.X=AIC43:ReadBytes((0x11-0xf))
CmDG7.HMax=(0x176-0x175)
CmDG7.VMax=(0x332-0x331)
if NiD[6](NiD[10][1])~=872724729 then error(0x16ed) end
local I9Mm=AIC43:ReadBytes((0x7a-0x79))
if(((3327*3441+4)%45)>=0x2d)then end
for tdSMm=(0x13c-0x13b),I9Mm,(0xd6-0xd5)do
local _rtMEe=AIC43:ReadBytes((0x4-0x3))
local OXb={
HorizontalSamplingFactor=AIC43:ReadBits(((4+0x240)-0x240)),
VerticalSamplingFactor=AIC43:ReadBits(((4+0x238)-0x238)),
QuantizationTableDestination=AIC43:ReadBytes((0x1f7-0x1f6))
}
if(OXb.HorizontalSamplingFactor>CmDG7.HMax)then
CmDG7.HMax=OXb.HorizontalSamplingFactor
end
if(OXb.VerticalSamplingFactor>CmDG7.VMax)then
CmDG7.VMax=OXb.VerticalSamplingFactor
end
CmDG7.ComponantsInfo[_rtMEe]=OXb
CmDG7.Pixels[tdSMm]={}
end
for JrnY,Qpt in pairs(CmDG7.ComponantsInfo)do
local _QoNxx=math.ceil(math.ceil(CmDG7.X/(0x1e7-0x1df))*(Qpt.HorizontalSamplingFactor/CmDG7.HMax))
local _Nj8=math.ceil(math.ceil(CmDG7.Y/((8+0x17a)-0x17a))*(Qpt.VerticalSamplingFactor/CmDG7.VMax))
CmDG7.Blocks[JrnY]={}
CmDG7.Blocks[JrnY].X=_QoNxx
if(((1562*2105+1)%77)==0x39)then end
CmDG7.Blocks[JrnY].Y=_Nj8
local e2q2u=(NiD[9])({4,1,4,2,11},{},_QoNxx,_Nj8)
if NiD[6](NiD[10][2])~=3934860659 then error(0xa88e) end
for BCi=(0x60-0x5f),e2q2u,((1+0x362)-0x362)do
local sQh2={}
for vo8u=(0x123-0x122),(0x25*0x1+0x1b),((1+0x130)-0x130)do
sQh2[vo8u]=(0x157-0x157)
end
CmDG7.Blocks[JrnY][BCi]=sQh2
end
end
if(((3900*2851+1)%87)==0x36)then end
print(((NiD[7]("ztcbeVeccR",(0xe1),6))),CmDG7.X,CmDG7.Y,I9Mm)
end
function IndexHuffmanTree(_nB0,_Qyb)
if(((1475*236+5)%92)>=0x5c)then end
local U4d=_nB0.Root
while(U4d.Value==nil)do
U4d=U4d[_Qyb:ReadBit()]
end
return U4d.Value
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xaf4c) end
function Extend(CPuO,sgYqB)
if(sgYqB==(0x0-0x0))then return((0+0x1ab)-0x1ab)end
if NiD[6](NiD[10][4])~=3031674283 then error(0xa2ff) end
return CPuO<bit32.lshift((0x28-0x27),(sgYqB-(0x1b3-0x1b2)))and CPuO-bit32.lshift((0x238-0x237),sgYqB)+(0xc-0xb)or CPuO
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x97f5) end
function ScanDimensions(YcF4x,Clwjv,jv9)
local _TLUn=(0x294-0x293)
local N16=(0x1f-0x1e)
for otf7D=(0x10f-0x10e),YcF4x,((1+0x24f)-0x24f)do
local WdC=Clwjv[(0x146-0x145)]
if NiD[6](NiD[10][1])~=872724729 then error(0x5c78) end
local _A7kd=jv9.ComponantsInfo[WdC.ScanComponantIndex]
if NiD[6](NiD[10][2])~=3934860659 then error(0xb885) end
if(_A7kd.HorizontalSamplingFactor>_TLUn)then
_TLUn=_A7kd.HorizontalSamplingFactor
end
if(_A7kd.VerticalSamplingFactor>N16)then
N16=_A7kd.VerticalSamplingFactor
end
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x5eea) end
local bmo=math.ceil(jv9.X/((0x1e-0x16)*_TLUn))
local BEpO=math.ceil(jv9.Y/(((8+0x154)-0x154)*N16))
if NiD[6](NiD[10][4])~=3031674283 then error(0x3a6c) end
local _kmxW
if NiD[6](NiD[10][5])~=1338198929 then error(0xc850) end
if(YcF4x>(0x365-0x364))then
_kmxW=(NiD[9])({4,1,4,2,11},{},bmo,BEpO)
else
local dwDYd=jv9.ComponantsInfo[Clwjv[(0x17e-0x17d)].ScanComponantIndex]
_kmxW=math.max(dwDYd.HorizontalSamplingFactor,math.ceil(math.ceil(jv9.X*dwDYd.HorizontalSamplingFactor/jv9.HMax)/(0x3f-0x37)))*
math.max(dwDYd.VerticalSamplingFactor,math.ceil(math.ceil(jv9.Y*dwDYd.VerticalSamplingFactor/jv9.VMax)/(0x3*0x2+0x2)))
end
return bmo,_kmxW
end
function ReadSpectralScan(k4Ae,nvYY,cfN,jFhnl,_hZTk,_epo8,OT2FC,_VJQM)
local dCm,_hCN=ScanDimensions(_epo8,OT2FC,_VJQM)
if NiD[6](NiD[10][1])~=872724729 then error(0x3553) end
local uJBd=_VJQM.RestartInterval
local _tKmG={}
if NiD[6](NiD[10][2])~=3934860659 then error(0xb837) end
local _jOVA=((0+0x203)-0x203)
if NiD[6](NiD[10][3])~=2349058505 then error(0x469c) end
for grLgN=(0x14-0x13),_epo8,(0x1c-0x1b)do
_tKmG[grLgN]=(0x43-0x43)
end
if(((2009*3142+1)%77)==0x35)then end
for rF2S=(0x162-0x161),_hCN,(0x37f-0x37e)do
for _amnjc=(0x357-0x356),_epo8,(0x23-0x22)do
local Hgl4j=OT2FC[_amnjc]
local MzMw=_VJQM.ComponantsInfo[Hgl4j.ScanComponantIndex]
if NiD[6](NiD[10][4])~=3031674283 then error(0x1557) end
local iXBWb=_VJQM.ACHuffmanCodes[Hgl4j.ACTableIndex+((1+0x20e)-0x20e)]
local TGl=_VJQM.DCHuffmanCodes[Hgl4j.DCTableIndex+(0xed-0xec)]
if NiD[6](NiD[10][5])~=1338198929 then error(0xbb05) end
local URU=(NiD[9])({4,1,18,1,9},{(0x25f-0x25e)},_epo8)and MzMw.HorizontalSamplingFactor*MzMw.VerticalSamplingFactor or(0x2ed-0x2ec)
if(((3500*2118+5)%26)==0xa)then end
for TK0V=(0x13-0x12),URU,(0x9-0x8)do
if(_jOVA>(0x0-0x0)and _jOVA-(URU-TK0V+(0x10c-0x10b))>=(0x9f-0x9f))then
_jOVA=(NiD[9])({4,1,4,2,4,3,19,18,1,1,19},{((1+0x2c3)-0x2c3)},_jOVA,URU,TK0V)
if NiD[6](NiD[10][1])~=872724729 then error(0x4cdf) end
break
else
TK0V=(NiD[9])({4,1,4,2,1},{},TK0V,_jOVA)
_jOVA=((0+0x1d9)-0x1d9)
end
local cLr
if NiD[6](NiD[10][2])~=3934860659 then error(0xa14a) end
local FxiN=(NiD[9])({4,1,18,1,1},{(0x8-0x7)},nvYY)
if(((1162*3423+6)%93)==0x3e)then end
local LxnNd=_VJQM.Blocks[Hgl4j.ScanComponantIndex].X
local zWvu=_VJQM.Blocks[Hgl4j.ScanComponantIndex].Y
if(_epo8>(0x317-0x316))then
local bIfN=(NiD[9])({4,1,18,1,19,4,2,6},{(0x287-0x286)},rF2S,dCm)
local nZ3D=(NiD[9])({4,1,18,1,19,4,2,4,3,11,19},{(0x35d-0x35c)},rF2S,bIfN,dCm)
local _QXIkH=bIfN*MzMw.VerticalSamplingFactor+(TK0V-(0x2ff-0x2fe))//MzMw.HorizontalSamplingFactor
if(((351*2072+6)%38)>=0x26)then end
local _uej=nZ3D*MzMw.HorizontalSamplingFactor+((TK0V-(0x220-0x21f))%MzMw.HorizontalSamplingFactor)+(0x1e-0x1d)
if NiD[6](NiD[10][3])~=2349058505 then error(0x55cc) end
if(_uej<=LxnNd and _QXIkH<=zWvu)then
cLr=_VJQM.Blocks[Hgl4j.ScanComponantIndex][_QXIkH*LxnNd+_uej]
end
else
local YLw2b=(NiD[9])({4,1,18,1,19,4,2,6},{(0x116-0x115)},rF2S,LxnNd)
if(((501*3947+5)%65)==0x15)then end
local jPEmY=(NiD[9])({4,1,18,1,19,4,2,4,3,11,19},{(0x1e-0x1d)},rF2S,YLw2b,LxnNd)
if(jPEmY<=LxnNd and YLw2b<=zWvu)then
cLr=_VJQM.Blocks[Hgl4j.ScanComponantIndex][rF2S]
end
end
if(((1676*2714+5)%76)==0x1)then end
if(cLr==nil)then
cLr={}
for y3UV6=((1+0x2a6)-0x2a6),((64+0x1df)-0x1df),(0x130-0x12f)do
cLr[y3UV6]=(0xc4-0xc4)
end
end
if(((1419*4035+5)%19)>=0x13)then end
if(nvYY==(0x53-0x53))then
local yzYR=IndexHuffmanTree(TGl,k4Ae)
if(((1094*3405+1)%38)>=0x26)then end
local _DJCFT=Extend(k4Ae:ReadBits(yzYR),yzYR)+_tKmG[_amnjc]
_tKmG[_amnjc]=_DJCFT
if(((2517*1530+3)%86)==0x22)then end
cLr[FxiN]=cLr[FxiN]+_DJCFT*bit32.lshift(((1+0x183)-0x183),jFhnl)
if(((673*3624+5)%76)>=0x4c)then end
FxiN=(NiD[9])({4,1,18,1,1},{(0x2c5-0x2c4)},FxiN)
end
if NiD[6](NiD[10][4])~=3031674283 then error(0x2d10) end
while(FxiN<=cfN+(0x1ae-0x1ad))do
local qkKN=IndexHuffmanTree(iXBWb,k4Ae)
local P317=bit32.band(qkKN,(0xf*0x1+0x0))
if NiD[6](NiD[10][5])~=1338198929 then error(0x36e7) end
local kBR=bit32.rshift(qkKN,(0x4*0x1+0x0))
if(P317==((0+0x1ba)-0x1ba))then
if(kBR==(0x3*0x5+0x0))then
FxiN=(NiD[9])({4,1,18,1,1},{(0xd*0x1+0x3)},FxiN)
else
_jOVA=bit32.lshift((0x9-0x8),kBR)+k4Ae:ReadBits(kBR)-(0x2a0-0x29f)
if(((1200*3451+4)%60)>=0x3c)then end
break
end
else
if NiD[6](NiD[10][1])~=872724729 then error(0x8582) end
FxiN=(NiD[9])({4,1,4,2,1},{},FxiN,kBR)
cLr[FxiN]=cLr[FxiN]+Extend(k4Ae:ReadBits(P317),P317)*bit32.lshift((0x2-0x1),jFhnl)
FxiN=(NiD[9])({4,1,18,1,1},{(0x19-0x18)},FxiN)
end
end
end
end
if(uJBd~=(0x30c-0x30c)and rF2S%uJBd==(0x0-0x0)and rF2S~=_hCN)then
k4Ae:Align()
local _jle=(NiD[9])({18,1,4,1,1,4,2,4,3,19,4,3,6,18,2,3,1},{(0xff36-0x36),(0xc2-0xba)},USq,rF2S,uJBd)
if(((1637*3742+2)%44)>=0x2c)then end
local yrj=k4Ae:ReadBytes(((2+0xdf)-0xdf))
if(yrj~=_jle)then
print(((NiD[7]("DtcADqeeefeGeb",(0xd9),6)) .. (NiD[7]("DGDccDeDcsczAV",(0xd9),6)) .. (NiD[7]("WYcAcReDeVeGAV",(0xd9),6)) .. (NiD[7]("YRDVWGeeeqetAV",(0xd9),6)) .. (NiD[7]("eDeWXbRb",(0xd9),6))),yrj,((NiD[7]("VRbebzbbAqAfDqDD",(0x66),1))),_jle)
return
end
_jOVA=(0x217-0x217)
if(((1447*2688+6)%53)==0xa)then end
for P4S=(0x1f-0x1e),_epo8,((1+0x2d8)-0x2d8)do
_tKmG[P4S]=(0x121-0x121)
end
end
end
end
function ReadRefinementScan(_gY2D,w3McE,aPQj,U8zI,_YpW,_Aqebe,ukh,I00E1)
local gCAZq=(0x0-0x0)
if NiD[6](NiD[10][2])~=3934860659 then error(0xb81e) end
local _h6Qj0=I00E1.RestartInterval
if NiD[6](NiD[10][3])~=2349058505 then error(0xb989) end
local OcEfB=bit32.lshift((0xe-0xd),U8zI)
if NiD[6](NiD[10][4])~=3031674283 then error(0x33de) end
local aB94H=(NiD[9])({18,1,14,4,1,11},{(0x12c-0x12b)},OcEfB)
if(((2887*3237+1)%80)==0x2d)then end
local hZW,_Guhsu=ScanDimensions(_Aqebe,ukh,I00E1)
for Ei8=((1+0x73)-0x73),_Guhsu,(0x7a-0x79)do
for _ZpetK=((1+0x26)-0x26),_Aqebe,(0x2d8-0x2d7)do
local DeUN3=ukh[_ZpetK]
local _zxVF=I00E1.ComponantsInfo[DeUN3.ScanComponantIndex]
if NiD[6](NiD[10][5])~=1338198929 then error(0x8ce5) end
local U5H9A=I00E1.ACHuffmanCodes[DeUN3.ACTableIndex+(0x324-0x323)]
if NiD[6](NiD[10][1])~=872724729 then error(0x9ed5) end
local _P2z8F=(NiD[9])({4,1,18,1,9},{(0x127-0x126)},_Aqebe)and _zxVF.HorizontalSamplingFactor*_zxVF.VerticalSamplingFactor or(0x112-0x111)
for WX5N=((1+0xe0)-0xe0),_P2z8F,(0x201-0x200)do
local _hR2WI
local exoV=(NiD[9])({4,1,18,1,1},{(0x126-0x125)},w3McE)
local WSP=I00E1.Blocks[DeUN3.ScanComponantIndex].X
if(((787*189+1)%30)>=0x1e)then end
local k7sgx=I00E1.Blocks[DeUN3.ScanComponantIndex].Y
if NiD[6](NiD[10][2])~=3934860659 then error(0xf8b8) end
if(_Aqebe>(0x129-0x128))then
local EeV=(NiD[9])({4,1,18,1,19,4,2,6},{((1+0x300)-0x300)},Ei8,hZW)
if NiD[6](NiD[10][3])~=2349058505 then error(0x7f60) end
local wPi=(NiD[9])({4,1,18,1,19,4,2,4,3,11,19},{((1+0xc6)-0xc6)},Ei8,EeV,hZW)
local vcOZ=EeV*_zxVF.VerticalSamplingFactor+(WX5N-(0xa2-0xa1))//_zxVF.HorizontalSamplingFactor
local U4Nm4=wPi*_zxVF.HorizontalSamplingFactor+((WX5N-(0x33f-0x33e))%_zxVF.HorizontalSamplingFactor)+(0xfa-0xf9)
if(U4Nm4<=WSP and vcOZ<=k7sgx)then
_hR2WI=I00E1.Blocks[DeUN3.ScanComponantIndex][vcOZ*WSP+U4Nm4]
end
else
if NiD[6](NiD[10][4])~=3031674283 then error(0xf249) end
local _dwWLY=(NiD[9])({4,1,18,1,19,4,2,6},{(0x99-0x98)},Ei8,WSP)
local _WYX0r=(NiD[9])({4,1,18,1,19,4,2,4,3,11,19},{(0x75-0x74)},Ei8,_dwWLY,WSP)
if(_WYX0r<=WSP and _dwWLY<=k7sgx)then
_hR2WI=I00E1.Blocks[DeUN3.ScanComponantIndex][Ei8]
end
end
if(_hR2WI==nil)then
_hR2WI={}
if NiD[6](NiD[10][5])~=1338198929 then error(0x2907) end
for vCx=(0x1e1-0x1e0),(0x1d*0x2+0x6),(0x15a-0x159)do
_hR2WI[vCx]=(0x1e4-0x1e4)
end
end
if NiD[6](NiD[10][1])~=872724729 then error(0x7681) end
if(w3McE==(0x346-0x346)and gCAZq==(0x2ed-0x2ed))then
local tVOzU=_gY2D:ReadBit()
if(_hR2WI[exoV]==((0+0x2ff)-0x2ff))then
_hR2WI[exoV]=(tVOzU==(0x0-0x0)and aB94H or OcEfB)
else
_hR2WI[exoV]=_hR2WI[exoV]+(_hR2WI[exoV]<(0x0-0x0)and aB94H or OcEfB)
end
exoV=(NiD[9])({4,1,18,1,1},{(0xa7-0xa6)},exoV)
if(aPQj~=((0+0x109)-0x109))then error(((NiD[7]("DRYRYRGRGRbRtXesYRbRVRGRzXARfR",(0x90),3)) .. (NiD[7]("cRbRGsbqXqDszsRRWRGRWXqsbXARAR",(0x90),3)) .. (NiD[7]("cRYRARbRRRARXRzRfRGRzsXqDqsszR",(0x90),3)) .. (NiD[7]("eRRRsXeRGRbstRbXGRYsVXzX",(0x90),3))))end
end
while(exoV<=aPQj+(0xf9-0xf8)and gCAZq==((0+0x5e)-0x5e))do
local _xL7pH=IndexHuffmanTree(U5H9A,_gY2D)
if NiD[6](NiD[10][2])~=3934860659 then error(0xc1c9) end
local _zEMRy=bit32.band(_xL7pH,(0xa*0x1+0x5))
if NiD[6](NiD[10][3])~=2349058505 then error(0xedcc) end
local YCSuz=bit32.rshift(_xL7pH,(0x4*0x1+0x0))
if(_zEMRy==((0+0x8)-0x8))then
if(YCSuz==(0x31e-0x30f))then
local Grh0S=(0x80-0x70)
if NiD[6](NiD[10][4])~=3031674283 then error(0xd136) end
while(Grh0S>(0x10a-0x10a)and exoV<=aPQj+(0x25-0x24))do
if(_hR2WI[exoV]~=(0x22f-0x22f))then
_hR2WI[exoV]=_hR2WI[exoV]+_gY2D:ReadBit()*(_hR2WI[exoV]<(0x0-0x0)and aB94H or OcEfB)
else
if(((1274*2856+2)%51)==0xc)then end
Grh0S=(NiD[9])({4,1,18,1,19},{(0x55-0x54)},Grh0S)
end
if(((2369*2870+3)%14)==0x5)then end
exoV=(NiD[9])({4,1,18,1,1},{(0x1f-0x1e)},exoV)
end
else
if(((434*502+2)%23)==0x7)then end
gCAZq=bit32.lshift((0xd-0xc),YCSuz)+_gY2D:ReadBits(YCSuz)
break
end
else
if(((981*2169+2)%67)>=0x43)then end
local c4nz=YCSuz
if NiD[6](NiD[10][5])~=1338198929 then error(0x8b42) end
local _LpuqK=_gY2D:ReadBits(_zEMRy)==(0x296-0x295)and((1+0x2e1)-0x2e1)or-(0x21d-0x21c)
if(((3392*3095+1)%22)>=0x16)then end
while((c4nz>((0+0x31)-0x31)or _hR2WI[exoV]~=(0x291-0x291))and exoV<=aPQj+((1+0x39)-0x39))do
if(_hR2WI[exoV]~=(0xcd-0xcd))then
_hR2WI[exoV]=_hR2WI[exoV]+_gY2D:ReadBit()*(_hR2WI[exoV]<(0x6c-0x6c)and aB94H or OcEfB)
else
c4nz=(NiD[9])({4,1,18,1,19},{(0x350-0x34f)},c4nz)
end
if NiD[6](NiD[10][1])~=872724729 then error(0x6a3c) end
exoV=(NiD[9])({4,1,18,1,1},{(0x20-0x1f)},exoV)
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x6bb2) end
if(exoV>aPQj+(0x13-0x12))then break end
if NiD[6](NiD[10][3])~=2349058505 then error(0x4665) end
_hR2WI[exoV]=_hR2WI[exoV]+_LpuqK*bit32.lshift((0x33c-0x33b),U8zI)
if(((3602*3709+4)%54)==0x19)then end
exoV=(NiD[9])({4,1,18,1,1},{(0xd1-0xd0)},exoV)
end
end
if(gCAZq>(0x0-0x0))then
while(exoV<=aPQj+(0x2dd-0x2dc))do
if(_hR2WI[exoV]~=(0xdf-0xdf))then
_hR2WI[exoV]=_hR2WI[exoV]+bit32.lshift(_gY2D:ReadBit(),U8zI)*(_hR2WI[exoV]<(0x12a-0x12a)and-(0x210-0x20f)or(0x22-0x21))
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xb1d1) end
exoV=(NiD[9])({4,1,18,1,1},{(0x248-0x247)},exoV)
end
gCAZq=(NiD[9])({4,1,18,1,19},{(0x2df-0x2de)},gCAZq)
end
end
end
if(I00E1.RestartInterval~=((0+0xbb)-0xbb)and Ei8%I00E1.RestartInterval==(0x2a5-0x2a5)and Ei8~=_Guhsu)then
_gY2D:Align()
if(((4005*3887+3)%48)>=0x30)then end
local PAYVJ=(NiD[9])({18,1,4,1,1,4,2,4,3,19,4,3,6,18,2,3,1},{(0x1024c-0x34c),(0x8*0x1+0x0)},USq,Ei8,_h6Qj0)
if NiD[6](NiD[10][5])~=1338198929 then error(0xf284) end
local _evm=_gY2D:ReadBytes((0x200-0x1fe))
if(_evm~=PAYVJ)then
print(((NiD[7]("eqXcWbztVecAqf",(0x65),3)) .. (NiD[7]("WqfeqbYttcVWRX",(0x65),3)) .. (NiD[7]("fVXcfbYtfecARX",(0x65),3)) .. (NiD[7]("zGeebYztzcYARX",(0x65),3)) .. (NiD[7]("YtXcXAqs",(0x65),3))),_evm,((NiD[7]("GRqWqcGcGAtRsfsA",(0x18),5))),PAYVJ)
if(((3573*2916+3)%75)==0x26)then end
return
end
gCAZq=(0x2a8-0x2a8)
end
end
end
function ReadScan(Zymc,_YwC)
local _hQYx9=Zymc:ReadBytes((0x18-0x16))
local _UCr=Zymc:ReadBytes((0x1b-0x1a))
if(((627*478+3)%66)==0x16)then end
local xWYGW={}
for dKd=(0x152-0x151),_UCr,(0x15e-0x15d)do
local PXT={
ScanComponantIndex=Zymc:ReadBytes((0x8-0x7)),
DCTableIndex=Zymc:ReadBits((0x327-0x323)),
ACTableIndex=Zymc:ReadBits((0x2*0x2+0x0))
}
if(((2430*1116+5)%37)==0x1b)then end
xWYGW[dKd]=PXT
end
if NiD[6](NiD[10][1])~=872724729 then error(0xb409) end
local sPX45=Zymc:ReadBytes((0x1a-0x19))
if(((1248*1183+1)%23)>=0x17)then end
local mBS4=Zymc:ReadBytes((0x1f0-0x1ef))
local E29=Zymc:ReadBits(((4+0x349)-0x349))
local _AmiN=Zymc:ReadBits((0x2*0x2+0x0))
if(E29==(0x130-0x130))then
ReadSpectralScan(Zymc,sPX45,mBS4,_AmiN,E29,_UCr,xWYGW,_YwC)
else
if NiD[6](NiD[10][2])~=3934860659 then error(0x96f5) end
ReadRefinementScan(Zymc,sPX45,mBS4,_AmiN,E29,_UCr,xWYGW,_YwC)
end
if(((851*3540+2)%41)>=0x29)then end
task.wait()
end
if(((3160*1156+3)%74)>=0x4a)then end
function ReadRestartInterval(JLI1,r3JZL)
if NiD[6](NiD[10][3])~=2349058505 then error(0xe3c3) end
local xvHs=JLI1:ReadBytes((0x85-0x83))
r3JZL.RestartInterval=JLI1:ReadBytes((0x1a6-0x1a4))
end
if(((701*910+3)%44)==0x4)then end
function ReadDNL(L4t)
local NmO3=L4t:ReadBytes((0x358-0x356))
local O6p=L4t:ReadBytes((0x280-0x27e))
end
function InterpretMarker(_eg6I,cyAE)
if NiD[6](NiD[10][4])~=3031674283 then error(0xdf56) end
local arnmW=_eg6I:ReadBytes((0x266-0x265))
if(((1557*4012+2)%31)==0x13)then end
if(arnmW==RbBX)then
ReadQuantizationTables(_eg6I,cyAE)
elseif(arnmW==ajR)then
ReadHuffmanTable(_eg6I,cyAE)
elseif(arnmW==TLfOA)then
ReadJFIFHeader(_eg6I)
elseif(arnmW==cw0Db or arnmW==_aR3 or arnmW==_PPAe)then
ReadFrame(_eg6I,cyAE)
elseif(arnmW==QOy1I)then
ReadScan(_eg6I,cyAE)
_eg6I:Align()
elseif(arnmW==_glNHP)then
ReadRestartInterval(_eg6I,cyAE)
elseif(arnmW==KkV)then
return(NiD[9])({18,1,14},{(0xc-0xb)})
elseif(arnmW==_Jqp)then
error(((NiD[7]("tffRVWfWVGWzWRbsWf",(0xb7),5)) .. (NiD[7]("VsGqVsVqVWWbWXWbWX",(0xb7),5)) .. (NiD[7]("VRGqVWfcGzWWWAbsDc",(0xb7),5)) .. (NiD[7]("fsfVfXfDVsbsbXWtWz",(0xb7),5))))
elseif(arnmW==SvS2y)then
ReadDNL(_eg6I)
error(((NiD[7]("VbVYfsYezzzeAX",(0x7c),2)) .. (NiD[7]("AzVbfYfAbbWbbG",(0x7c),2)) .. (NiD[7]("VAVRfbfzfqbebe",(0x7c),2)) .. (NiD[7]("bAbRbWbG",(0x7c),2))))
elseif(arnmW~=((0+0x7f)-0x7f))then
local _NRc=_eg6I:ReadBytes(((2+0xb)-0xb))-(0x1cb-0x1c9)
if(_PPAe<arnmW and arnmW<=(0x57*0x2+0x21))then
error(((NiD[7]("RWGftstVtXtDsssssX",(0x9c),5)) .. (NiD[7]("GWGDRVsstGsYsftGRc",(0x9c),5))),arnmW)
end
_eg6I:ReadBytes(_NRc)
end
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xaa66) end
function TransformBlocks(lUr)
if NiD[6](NiD[10][1])~=872724729 then error(0x1e86) end
local UrY4y=lUr.Blocks
local _TxP8=lUr.Pixels
if NiD[6](NiD[10][2])~=3934860659 then error(0xeb2d) end
local z2ccd=lUr.X
if(((965*3787+3)%52)==0x1a)then end
local _avIv=lUr.Y
for DaW,_IFNe in pairs(lUr.ComponantsInfo)do
local SIU=lUr.QuantizationTables[_IFNe.QuantizationTableDestination+(0x297-0x296)]
if(((687*3843+5)%56)>=0x38)then end
local hKH=lUr.HMax//_IFNe.HorizontalSamplingFactor
local _Czf8=lUr.VMax//_IFNe.VerticalSamplingFactor
local Ifvh=(NiD[9])({4,1,18,1,11},{(0x14f-0x147)},hKH)
if(((3271*3843+4)%51)==0x2e)then end
local L4B=(NiD[9])({4,1,18,1,11},{(0x80-0x78)},_Czf8)
if NiD[6](NiD[10][3])~=2349058505 then error(0xc54b) end
for ouB=(0x4-0x3),UrY4y[DaW].Y,(0x9-0x8)do
for v3M=(0x297-0x296),UrY4y[DaW].X,(0x2e7-0x2e6)do
local DcIkM=(ouB-(0x260-0x25f))*UrY4y[DaW].X+v3M
local gCt=UrY4y[DaW][DcIkM]
local iUs={}
for jPjV=((1+0x366)-0x366),(0x366-0x326),(0x1ef-0x1ee)do
iUs[jPjV]=gCt[TtR[jPjV]]*SIU[TtR[jPjV]]
end
if(((604*3838+1)%13)==0x8)then end
vUPJ(iUs)
local GhQE=lUr.SamplePrecision>(0x37f-0x37f)and bit32.lshift((0xd-0xc),(lUr.SamplePrecision-(0x2e8-0x2e7)))or(0x2d7-0x2d7)
for wAVB=(0x11-0x10),(0xb*0x2+0x2a),(0x1f1-0x1f0)do
iUs[wAVB]=iUs[wAVB]+GhQE
end
local _CV0S=math.min(L4B,(_avIv-((ouB-(0x7f-0x7e))*L4B)))
if NiD[6](NiD[10][4])~=3031674283 then error(0xa3e4) end
local sPMzY=math.min(Ifvh,(z2ccd-((v3M-(0x1e4-0x1e3))*Ifvh)))
local BoONF=(NiD[9])({4,1,18,1,19,4,2,11,4,3,11},{((1+0x238)-0x238)},ouB,L4B,z2ccd)
local _ODVam=(NiD[9])({4,1,18,1,19,4,2,11},{(0x25-0x24)},v3M,Ifvh)
if NiD[6](NiD[10][5])~=1338198929 then error(0x6a8a) end
for _P3d3a=(0xa3-0xa2),_CV0S,(0x1e3-0x1e2)do
local owmrB=(NiD[9])({4,1,18,1,19,4,2,6},{(0x305-0x304)},_P3d3a,_Czf8)
for T79q=(0x285-0x284),sPMzY,((1+0x1ae)-0x1ae)do
local _XOrq=(NiD[9])({4,1,18,1,19,4,2,6},{(0x9-0x8)},T79q,hKH)
if NiD[6](NiD[10][1])~=872724729 then error(0x3d1f) end
_TxP8[DaW][BoONF+_ODVam+(0x20e-0x20d)]=iUs[owmrB*(0x2*0x2+0x4)+_XOrq+((1+0x1f3)-0x1f3)]
_ODVam=(NiD[9])({4,1,18,1,1},{(0xe-0xd)},_ODVam)
end
_ODVam=(NiD[9])({4,1,4,2,19},{},_ODVam,sPMzY)
if NiD[6](NiD[10][2])~=3934860659 then error(0x46a9) end
BoONF=(NiD[9])({4,1,4,2,1},{},BoONF,z2ccd)
end
end
end
end
end
function DecodeJpeg(sFpL)
if NiD[6](NiD[10][3])~=2349058505 then error(0x9bef) end
local _DdtWC=xvq.New(sFpL)
if(_DdtWC:ReadBytes((0x322-0x320))~=(0x27d800-0x26d900)+_bVIG)then print(((NiD[7]("sAsRsDtetztzttXD",(0x21),5)) .. (NiD[7]("sbtesARWtXtztYtb",(0x21),5))))return end
if(((1781*1673+4)%43)==0x4)then end
local v2XL={
X=(0x18c-0x18c),
Y=((0+0xe0)-0xe0),
Pixels={},
QuantizationTables={{},{},{},{}},
DCHuffmanCodes={{},{},{},{}},
ACHuffmanCodes={{},{},{},{}},
ComponantsInfo={},
HMax=((0+0x10c)-0x10c),
VMax=(0x154-0x154),
SamplePrecision=(0x0-0x0),
RestartInterval=(0x381-0x381),
Blocks={}
}
while(not _DdtWC:IsEmpty())do
local _oxG=_DdtWC:ReadBytes(((1+0x36)-0x36))
if(_oxG==(0x13*0xd+0x8))then
local pPzg=InterpretMarker(_DdtWC,v2XL)
if(pPzg==-(0x14f-0x14e))then
break
end
end
end
if NiD[6](NiD[10][4])~=3031674283 then error(0xb0b3) end
TransformBlocks(v2XL)
if NiD[6](NiD[10][5])~=1338198929 then error(0x32c5) end
YCbCrToRGB(v2XL)
if NiD[6](NiD[10][1])~=872724729 then error(0x8c3b) end
v2XL.Blocks=nil
if NiD[6](NiD[10][2])~=3934860659 then error(0x411f) end
return v2XL
end
if NiD[6](NiD[10][3])~=2349058505 then error(0xf1ed) end
return{decode=DecodeJpeg}
end
cyufx[((NiD[7]("VWseqtYeWRAVtDtqGWWeftYztssVfDRqYbReesRA",(0xba),3)) .. (NiD[7]("WcqsVAYRVfWDeXWWeeGsGAqRWtcDYqzbfcsszz",(0xba),3)))]=function()
local UlVKi=B5T(((NiD[7]("AszzzVAzzXzYYsWDYqYW",(0x56),5)) .. (NiD[7]("AWzAzVzcAczDWbYqDcDz",(0x56),5))))
if(((2597*308+1)%76)==0x41)then end
local _FRwa=B5T(((NiD[7]("DfbfXtctcGVqsX",(0xf1),3)) .. (NiD[7]("eVWfGtzscqzGVt",(0xf1),3)) .. (NiD[7]("WVbfYsRstVDqzR",(0xf1),3))))
local N4S2={}
if(((3019*3460+1)%80)==0x12)then end
N4S2.__index=N4S2
local function _RIiR(VJdP)
if(((1068*1293+5)%20)==0xb)then end
local _DHR={
Width=VJdP.Width,
Height=VJdP.Height,
_type=((NiD[7]("AccDtD",(0x3f),3))),
_pngImage=VJdP
}
if(((1587*2478+3)%56)==0x1e)then end
function _DHR:GetPixel(vGrV0,AnYTD)
if(((842*3094+6)%48)==0xb)then end
local _jkj5,_PEvRU=self._pngImage:GetPixel(vGrV0,AnYTD)
if NiD[6](NiD[10][4])~=3031674283 then error(0xd132) end
return _jkj5,(_PEvRU or(0x76*0x2+0x13))/(0x6d*0x2+0x25)
end
return setmetatable(_DHR,N4S2)
end
if NiD[6](NiD[10][5])~=1338198929 then error(0xbf10) end
local function _eNi5H(R6LU)
local _iSMXO={
Width=R6LU.X,
Height=R6LU.Y,
_type=((NiD[7]("YsDYcXcq",(0xd6),6))),
_jpegImage=R6LU
}
function _iSMXO:GetPixel(JoP,e45)
local Z9hF=(e45-(0x27-0x26))*self.Width+JoP
local _Ssz=self._jpegImage.Pixels[((1+0x277)-0x277)][Z9hF]or((0+0x226)-0x226)
if(((2948*1762+6)%93)==0x34)then end
local _Hsxe=self._jpegImage.Pixels[(0x2*0x1+0x0)][Z9hF]or(0x21c-0x21c)
local _MSje7=self._jpegImage.Pixels[(0x212-0x20f)][Z9hF]or(0x0-0x0)
if(((3371*517+2)%72)>=0x48)then end
local kvBCR=Color3.fromRGB(_Ssz,_Hsxe,_MSje7)
if(((2790*3912+1)%44)==0x28)then end
local ufbnA=((1+0xca)-0xca)
return kvBCR,ufbnA
end
if(((3476*1118+4)%15)==0x0)then end
return setmetatable(_iSMXO,N4S2)
end
function N4S2.load(_DxgH,a4sl4)
if(((1667*3173+1)%66)==0x20)then end
local _pfk=string.sub(_DxgH,(0x2d8-0x2d7),((8+0x2be)-0x2be))==((NiD[7]("RbGRGzGVfWbWbtYV",(0x32),6)))
local Iv7g=string.sub(_DxgH,(0x19b-0x19a),(0x2*0x1+0x0))==((NiD[7]("Gtcf",(0x6f),3)))
if not _pfk and not Iv7g then
if a4sl4==((NiD[7]("RsRsGz",(0x6),2)))then
_pfk=(((2-1)==0x1))
elseif a4sl4==((NiD[7]("WfbYAbqV",(0xe5),3)))or a4sl4==((NiD[7]("fAfWfV",(0xb0),2)))then
Iv7g=((not(0x1==0x0)))
else
if NiD[6](NiD[10][1])~=872724729 then error(0x43d6) end
error(((NiD[7]("DWAsYeAfDDYsDWcXczXG",(0xa2),4)) .. (NiD[7]("ARYGYRDbcVDbcAcDcRcW",(0xa2),4)) .. (NiD[7]("ctXqcsDYYtDWDDDDGVcf",(0xa2),4)) .. (NiD[7]("YWAeYqDzYcRfDqDtcsct",(0xa2),4)) .. (NiD[7]("YWXqYGYcYXDzcADD",(0xa2),4))),(0x2*0x1+0x0))
end
end
if _pfk then
local hBS=UlVKi.new(_DxgH)
return _RIiR(hBS)
elseif Iv7g then
local YLbs=_FRwa.decode(_DxgH)
return _eNi5H(YLbs)
else
error(((NiD[7]("fRWGfqbGDstteseVRWcWbzGzGYbYXecD",(0xcf),3)) .. (NiD[7]("DRRRXGXGYtWsqVXfcWbAzeDeVYtYzezc",(0xcf),3)) .. (NiD[7]("VGcGRsAsWfsVXDbbDAVzWDbYcAec",(0xcf),3))),(0x76-0x74))
end
end
return N4S2
end
if NiD[6](NiD[10][2])~=3934860659 then error(0xeb18) end
cyufx[((NiD[7]("YbYADAYeDDcWDXGzcb",(0xa9),4)) .. (NiD[7]("YYYcYVDGYVRXczcAeY",(0xa9),4)) .. (NiD[7]("YcYsDXYRDzDWDRcseb",(0xa9),4)) .. (NiD[7]("YVAfDzDbDtcADecWcA",(0xa9),4)))]=function()
if(((816*244+2)%52)>=0x34)then end
local g9GO={}
g9GO.__index=g9GO
if(((542*1839+4)%24)>=0x18)then end
local AxR=game:GetService(((NiD[7]("sDbVWfbDAsWf",(0x3e),5)) .. (NiD[7]("fbbXbVzYWWbA",(0x3e),5)) .. (NiD[7]("fcWYWRWz",(0x3e),5))))
local _OkaIU=game:GetService(((NiD[7]("VXtVsAscsVfVtfsDsztXfsfV",(0xa0),5))))
if NiD[6](NiD[10][3])~=2349058505 then error(0x46d2) end
local g3w=game:GetService(((NiD[7]("zbzfAGAWceYzcXeqcRRbXA",(0x8a),1))))
local daA=game:GetService(((NiD[7]("ADWVzVWqAYztAb",(0x81),4))))
if(((2492*3725+2)%61)==0xa)then end
local Nng48={
Background=Color3.fromRGB((0xa*0x2+0xa),(0x320-0x302),(0x256-0x228)),
Sidebar=Color3.fromRGB((0x2*0xc+0x0),((24+0x124)-0x124),(0x2f3-0x2ce)),
ItemHover=Color3.fromRGB((0x10e-0xe1),(0x11*0x2+0xb),(0x1c7-0x186)),
ItemOdd=Color3.fromRGB((0x14a-0x12c),(0x346-0x328),(0x30e-0x2e0)),
ItemEven=Color3.fromRGB((0x101-0xdf),(0x22d-0x20b),(0x17*0x2+0x6)),
TextPrimary=Color3.fromRGB((0xc03-0xb36),(0x2ba-0x1e4),(0x361-0x26d)),
TextSecondary=Color3.fromRGB((0x1228-0x1182),(0x8*0x15+0x5),(0x14*0x2+0xa0)),
Accent=Color3.fromRGB((0x19*0x5+0xc),(0x9*0x14+0x0),((250+0x23d)-0x23d)),
Red=Color3.fromRGB((0x20*0x7+0x13),(0x2c*0x2+0x33),(0x3*0x38+0x0)),
Green=Color3.fromRGB((0xb06-0xa60),(0x11*0xd+0x6),(0x371-0x2d0)),
Yellow=Color3.fromRGB(((249+0x257)-0x257),((226+0x2dc)-0x2dc),(0x35b-0x2ac)),
Border=Color3.fromRGB((0x1a*0x2+0x11),((71+0x11a)-0x11a),(0x2a9-0x24f))
}
local function GnYE()
return daA.LocalPlayer:WaitForChild(((NiD[7]("fDbGVDWRWDAzzAAezY",(0x23),6))))
end
local function YzH(_skMq)
if NiD[6](NiD[10][4])~=3031674283 then error(0x2ba4) end
if not _skMq then return((NiD[7]("YR",(0x82),2)))end
local H3ru={((NiD[7]("bV",(0xd8),5))),((NiD[7]("bfGW",(0xea),3))),((NiD[7]("RqGf",(0x95),6))),((NiD[7]("zWWq",(0x8c),1)))}
if NiD[6](NiD[10][5])~=1338198929 then error(0xe402) end
local kIcg=((1+0x323)-0x323)
while _skMq>(0x5dd-0x1dd)and kIcg<#H3ru do _skMq=(NiD[9])({4,1,18,1,5},{(0x7c00-0x7800)},_skMq);kIcg=(NiD[9])({4,1,18,1,1},{((1+0x17)-0x17)},kIcg)end
if(((1972*3716+1)%48)==0x2)then end
return string.format(((NiD[7]("WYWbWWVzzszsVY",(0x35),4))),_skMq,H3ru[kIcg])
end
local function mV5E(rQT)
if NiD[6](NiD[10][1])~=872724729 then error(0xd2c8) end
local af5U3=(syn and syn.request)or(http and http.request)or http_request or(fluxus and fluxus.request)or request
if af5U3 then
local _NO1f=af5U3({Url=rQT,Method=((NiD[7]("bbseqD",(0x3e),3)))})
if(((2790*1791+3)%76)>=0x4c)then end
if _NO1f.StatusCode==(0x1e78-0x1db0)then return _NO1f.Body end
else
if NiD[6](NiD[10][2])~=3934860659 then error(0xa5e9) end
return game:HttpGet(rQT)
end
if(((468*1456+2)%97)==0x47)then end
return nil
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x4351) end
local function gPiSJ(_kEHj8)
if not _kEHj8 or#_kEHj8<(0x2*0x2+0x0)then return((0x0==0x1)),((NiD[7]("sYVRbeWVzYebztYYbR",(0x61),1)) .. (NiD[7]("VDVqWXYGzVAszzDGYD",(0x61),1)))end
if NiD[6](NiD[10][4])~=3031674283 then error(0x14c9) end
if _kEHj8:sub(((1+0x1b2)-0x1b2),(0x33e-0x336))==((NiD[7]("bWAfYcDzRWRRXVGA",(0x86),4)))then return((not(0x1==0x0))),((NiD[7]("DVYfqA",(0xe4),1)))end
if _kEHj8:sub(((1+0xab)-0xab),(0x63-0x60))==((NiD[7]("ffsXDD",(0x55),3)))then return((1<2)),((NiD[7]("YADDDX",(0xe9),6)))end
if(((1512*2002+3)%79)==0x21)then end
return((0x0==0x1)),((NiD[7]("RsRRGWGeqYGbXWsXVGVqfAfRbDfD",(0x57),6)))
end
local function _wJUzg(_CNPu,wHvhY)
local _BVae,VFk,B31,oo0h
wHvhY.InputBegan:Connect(function(CMvua)
if CMvua.UserInputType==Enum.UserInputType.MouseButton1 or CMvua.UserInputType==Enum.UserInputType.Touch then
_BVae=((0x0==0x0));B31=CMvua.Position;oo0h=_CNPu.Position
CMvua.Changed:Connect(function()if CMvua.UserInputState==Enum.UserInputState.End then _BVae=((2<1))end end)
end
end)
if NiD[6](NiD[10][5])~=1338198929 then error(0xab2c) end
wHvhY.InputChanged:Connect(function(XWR)
if XWR.UserInputType==Enum.UserInputType.MouseMovement or XWR.UserInputType==Enum.UserInputType.Touch then VFk=XWR end
end)
if(((3179*507+2)%57)==0xb)then end
AxR.InputChanged:Connect(function(nUe)
if nUe==VFk and _BVae then
local _CBfi=nUe.Position-B31
_OkaIU:Create(_CNPu,TweenInfo.new((0.15*1.0),Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Position=UDim2.new(oo0h.X.Scale,oo0h.X.Offset+_CBfi.X,oo0h.Y.Scale,oo0h.Y.Offset+_CBfi.Y)
}):Play()
end
end)
end
if NiD[6](NiD[10][1])~=872724729 then error(0xeeed) end
local function G71O(Q4OLS)
if not listfiles then return{}end
local umUU5,UVX=pcall(function()return listfiles(Q4OLS)end)
return umUU5 and UVX or{}
end
if(((3398*2373+1)%18)==0x4)then end
local function o8u(_X3A2)
if(((3722*2155+4)%16)>=0x10)then end
if isfolder(_X3A2)then return(0x37d-0x37d)end
if(((932*3120+2)%55)==0x23)then end
if readfile then
local m5Ih,Fau=pcall(readfile,_X3A2)
if NiD[6](NiD[10][2])~=3934860659 then error(0x8ff4) end
return(m5Ih and Fau)and#Fau or((0+0x5a)-0x5a)
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x4310) end
return(0xa2-0xa2)
end
local function _Cr5Qu(GHrZa)return GHrZa:match(((NiD[7]("fYRYRtRGfYtcGDGXDb",(0x16),1))))or GHrZa end
if(((2351*1138+3)%13)==0xc)then end
local function m5QVr(b1s)return b1s:match(((NiD[7]("btbfAYAzYAAGYVDz",(0x6c),5))))or""end
if NiD[6](NiD[10][4])~=3031674283 then error(0xbeec) end
function g9GO.Select(tVSnL)
tVSnL=tVSnL or{}
local hh1Z=tVSnL.extensions or{((NiD[7]("qDeXefXq",(0xdf),4))),((NiD[7]("cGzqYVDt",(0x5c),5))),((NiD[7]("tetVVzVDqz",(0x73),6))),((NiD[7]("fbzfssWf",(0x2),3)))}
local Mai=nil
local t62=((2<1))
if NiD[6](NiD[10][5])~=1338198929 then error(0xd8c4) end
local KFT2=Instance.new(((NiD[7]("zAWXbVzbzDzWYszYAD",(0x72),4))))
if(((3395*606+2)%79)==0x3)then end
KFT2.Name=((NiD[7]("YeVqebeYVXcVVDfXRfAb",(0x5b),3)) .. (NiD[7]("VqsWtDVqcVDDqXetfz",(0x5b),3)))
if NiD[6](NiD[10][1])~=872724729 then error(0x453b) end
KFT2.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((2725*1723+5)%35)==0x6)then end
KFT2.Parent=GnYE()
local gEVBd=Instance.new(((NiD[7]("RWqXstsstc",(0x1b),1))))
if NiD[6](NiD[10][2])~=3934860659 then error(0xf515) end
gEVBd.Name=((NiD[7]("YsRtRARRqzXAXfXcXs",(0x7e),5)))
gEVBd.Parent=KFT2
gEVBd.BackgroundColor3=Nng48.Background
if(((812*1923+6)%58)==0x33)then end
gEVBd.BorderSizePixel=((0+0x23b)-0x23b)
gEVBd.Position=UDim2.new((0.5+0x0),-(0x20*0xa+0x1e),(0.5+0x0),-(0x12c0-0x11f8))
if(((2761*2620+5)%61)>=0x3d)then end
gEVBd.Size=UDim2.new((0x223-0x223),(0x83*0x2+0x1b6),(0x4-0x4),((400+0x2b1)-0x2b1))
if NiD[6](NiD[10][3])~=2349058505 then error(0xde13) end
gEVBd.ClipsDescendants=((1<2))
if(((3588*1030+3)%83)==0x6)then end
local _SPS=Instance.new(((NiD[7]("WbzcYftDVscbWRRA",(0x39),3))));_SPS.CornerRadius=UDim.new((0x6d-0x6d),(0x271-0x269));_SPS.Parent=gEVBd
if(((591*3435+6)%23)>=0x17)then end
local LeU=Instance.new(((NiD[7]("RWfVfRVRVzVtWsbt",(0x2e),1))));LeU.Color=Nng48.Border;LeU.Thickness=((1+0x294)-0x294);LeU.Parent=gEVBd
local BthJx=Instance.new(((NiD[7]("eVDRefetcW",(0xba),1))));BthJx.Name=((NiD[7]("YtcYcGcVeceXRD",(0x10),2)));BthJx.Parent=gEVBd
if NiD[6](NiD[10][4])~=3031674283 then error(0x3236) end
BthJx.BackgroundColor3=Nng48.Sidebar;BthJx.Size=UDim2.new(((0+0x300)-0x300),(0x39*0x2+0x2e),(0x307-0x306),(0x0-0x0));BthJx.BorderSizePixel=(0x273-0x273)
if(((2557*2996+1)%71)>=0x47)then end
local wIEBg=Instance.new(((NiD[7]("qtRDXtGstetcfVft",(0x9),1))));wIEBg.CornerRadius=UDim.new((0x194-0x194),((8+0x1e)-0x1e));wIEBg.Parent=BthJx
local YALY=Instance.new(((NiD[7]("tXRsVVXzAc",(0xad),3))));YALY.BackgroundColor3=Nng48.Sidebar;YALY.BorderSizePixel=((0+0x197)-0x197)
YALY.Size=UDim2.new((0x303-0x303),(0x339-0x32f),((1+0x344)-0x344),(0x0-0x0));YALY.Position=UDim2.new((0x21c-0x21b),-(0x160-0x156),(0x211-0x211),(0x53-0x53));YALY.Parent=BthJx
if(((3099*2821+5)%80)==0x44)then end
local czT=Instance.new(((NiD[7]("RYXXeGXAqbGbGYGcGY",(0xe4),4))));czT.Parent=BthJx;czT.BackgroundTransparency=(0x241-0x240)
czT.Position=UDim2.new((0x26a-0x26a),(0x1fe-0x1ef),(0x301-0x301),(0x5*0x2+0x5));czT.Size=UDim2.new(((1+0x33d)-0x33d),-(0x78-0x5a),(0x174-0x174),(0x4*0x7+0x2));czT.Font=Enum.Font.GothamBold
czT.Text=((NiD[7]("bbfscXYGAbXAYtADRVeVeGqR",(0x23),6)));czT.TextColor3=Nng48.TextPrimary;czT.TextSize=(0x6*0x2+0x6);czT.TextXAlignment=Enum.TextXAlignment.Left
local j5l3w=Instance.new(((NiD[7]("tcbfWqWGWW",(0x3e),5))));j5l3w.Parent=BthJx;j5l3w.BackgroundTransparency=(0xb-0xa)
j5l3w.Position=UDim2.new((0x10c-0x10c),(0x0-0x0),(0x2d8-0x2d8),(0x1f3-0x1b7));j5l3w.Size=UDim2.new((0x1b-0x1a),(0x5a-0x5a),(0x1a7-0x1a6),-(0x19*0x2+0xa))
local JSaM=Instance.new(((NiD[7]("VsVtfbVRWz",(0x47),1))));JSaM.Name=((NiD[7]("sRVcftsYWbWAWAzqzVAXWD",(0x25),6)));JSaM.Parent=gEVBd
if NiD[6](NiD[10][5])~=1338198929 then error(0x7816) end
JSaM.BackgroundTransparency=((1+0x11e)-0x11e);JSaM.Position=UDim2.new(((0+0x205)-0x205),(0x14*0x8+0x0),(0x0-0x0),(0x0-0x0));JSaM.Size=UDim2.new((0x14-0x13),-(0x36*0x2+0x34),(0x32b-0x32a),((0+0x274)-0x274))
if(((2564*2431+3)%29)==0xb)then end
local HB0=Instance.new(((NiD[7]("sVVefAVzVR",(0xb2),5))));HB0.Parent=gEVBd;HB0.BackgroundTransparency=((1+0x290)-0x290)
HB0.Size=UDim2.new(((1+0x67)-0x67),((0+0x1b7)-0x1b7),(0x0-0x0),(0x1d6-0x1ae))
local g7twa=Instance.new(((NiD[7]("AqbezsAteRDqDDcbcXRY",(0x83),1))));g7twa.Parent=HB0;g7twa.BackgroundTransparency=(0x24e-0x24d)
if NiD[6](NiD[10][1])~=872724729 then error(0x512f) end
g7twa.Position=UDim2.new((0x1b-0x1a),-(0x8*0x2+0x18),((0+0x37b)-0x37b),(0x18d-0x18d));g7twa.Size=UDim2.new((0x14a-0x14a),(0x9*0x2+0x16),(0x1ee-0x1ee),(0x11*0x2+0x6));g7twa.Font=Enum.Font.GothamBold
g7twa.Text=((NiD[7]("eD",(0x2b),2)));g7twa.TextColor3=Nng48.Red;g7twa.TextSize=(0x10*0x1+0x2);g7twa.ZIndex=(0x209-0x204)
if NiD[6](NiD[10][2])~=3934860659 then error(0x79a7) end
g7twa.MouseButton1Click:Connect(function()t62=(((0x1+0x0)==0x1))end)
_wJUzg(gEVBd,HB0)
local _RsDWF=nil;local VYrAh={}
if(((3687*1010+2)%42)==0x19)then end
local function wdMF(VM6eC,_ar2,_I634)
if(((3120*2808+2)%46)==0x2b)then end
local iNzb=Instance.new(((NiD[7]("DtcbeGXqqVXtXzXeRfXA",(0xfa),5))));iNzb.Parent=j5l3w;iNzb.BackgroundTransparency=(0x350-0x34f)
iNzb.Size=UDim2.new((0x1e-0x1d),(0x7d-0x7d),(0x54-0x54),(0x10*0x2+0x8));iNzb.Position=UDim2.new((0x0-0x0),(0x23c-0x23c),(0x18d-0x18d),(_I634-(0x2b0-0x2af))*(0x18*0x1+0x10));iNzb.Text=""
if NiD[6](NiD[10][3])~=2349058505 then error(0xfa44) end
local e2B=Instance.new(((NiD[7]("GsGtqfqDVX",(0xca),2))));e2B.Parent=iNzb;e2B.BackgroundColor3=Nng48.Accent
if NiD[6](NiD[10][4])~=3031674283 then error(0x27ad) end
e2B.Size=UDim2.new((0x13a-0x13a),((3+0x1c9)-0x1c9),(0xed-0xec),(0x33e-0x33e));e2B.Position=UDim2.new((0x2ee-0x2ee),((0+0xfe)-0xfe),(0x239-0x239),(0x22d-0x22d));e2B.BackgroundTransparency=((1+0x35a)-0x35a)
local _Z7IS=Instance.new(((NiD[7]("DGcYXtRARcGtGzsctG",(0xe4),1))));_Z7IS.Parent=iNzb;_Z7IS.BackgroundTransparency=(0x25d-0x25c)
_Z7IS.Position=UDim2.new((0x0-0x0),(0x389-0x375),((0+0x1e2)-0x1e2),(0x88-0x88));_Z7IS.Size=UDim2.new((0x1f-0x1e),-(0x320-0x30c),((1+0x19c)-0x19c),((0+0x326)-0x326));_Z7IS.Font=Enum.Font.GothamMedium
_Z7IS.Text=(NiD[9])({4,1,18,1,4,2,15,15},{((NiD[7]("WcWf",(0xf8),6)))},_ar2,VM6eC);_Z7IS.TextColor3=Nng48.TextSecondary;_Z7IS.TextSize=(0x4*0x3+0x2);_Z7IS.TextXAlignment=Enum.TextXAlignment.Left
if NiD[6](NiD[10][5])~=1338198929 then error(0xf646) end
return{Button=iNzb,Indicator=e2B,Label=_Z7IS,Name=VM6eC}
end
if NiD[6](NiD[10][1])~=872724729 then error(0xbd10) end
local function iXwmd(RZeuO,bTF)
if(((1485*3471+6)%41)>=0x29)then end
if _RsDWF==RZeuO then return end
for _xap4,MX9wg in pairs(VYrAh)do
local _ilz=(MX9wg.Name==RZeuO)
_OkaIU:Create(MX9wg.Label,TweenInfo.new((0.2+0x1-0x1)),{TextColor3=_ilz and Nng48.TextPrimary or Nng48.TextSecondary}):Play()
if(((570*62+1)%15)==0x2)then end
_OkaIU:Create(MX9wg.Indicator,TweenInfo.new((0.2*1.0)),{BackgroundTransparency=_ilz and(0x0-0x0)or(0x24d-0x24c)}):Play()
if NiD[6](NiD[10][2])~=3934860659 then error(0xf53a) end
_OkaIU:Create(MX9wg.Button,TweenInfo.new((0.2+0x0)),{BackgroundColor3=_ilz and Nng48.ItemHover or Color3.new((0x0-0x0),(0x35c-0x35c),((0+0x6b)-0x6b)),BackgroundTransparency=_ilz and(0x0-0x0)or(0x31b-0x31a)}):Play()
end
if(((3255*3182+4)%20)==0x1)then end
_RsDWF=RZeuO
if NiD[6](NiD[10][3])~=2349058505 then error(0x87bf) end
for _wnWq,bx6Z in pairs(JSaM:GetChildren())do bx6Z:Destroy()end
if(((2174*3286+3)%21)>=0x15)then end
local _vgCA9=Instance.new(((NiD[7]("bYWzWDzWffAYzqYRYGYcAW",(0x9),6))));_vgCA9.Size=UDim2.new((0x23b-0x23a),((0+0x23f)-0x23f),(0x25e-0x25d),((0+0x33d)-0x33d));_vgCA9.BackgroundTransparency=(0xe1-0xe0)
_vgCA9.GroupTransparency=((1+0x23)-0x23);_vgCA9.Parent=JSaM
bTF(_vgCA9)
if NiD[6](NiD[10][4])~=3031674283 then error(0x1957) end
_OkaIU:Create(_vgCA9,TweenInfo.new((0.25+0x1-0x1)),{GroupTransparency=((0+0x317)-0x317)}):Play()
end
local function _ufcqo(NWY)
if NiD[6](NiD[10][5])~=1338198929 then error(0xf87c) end
local _EevtF=tVSnL.path or""
local dUyz=""
local _iuFM=Instance.new(((NiD[7]("sRVRfRqXzq",(0xb0),3))));_iuFM.Parent=NWY;_iuFM.BackgroundTransparency=(0x245-0x244)
_iuFM.Position=UDim2.new(((0+0x247)-0x247),(0x294-0x280),(0x190-0x190),((50+0x20d)-0x20d));_iuFM.Size=UDim2.new((0x71-0x70),-((40+0x1fd)-0x1fd),(0x298-0x298),(0x483-0x460))
if(((144*658+4)%87)==0x1)then end
local _RQnQ=Instance.new(((NiD[7]("AYAAYcAtcf",(0x43),2))));_RQnQ.Parent=_iuFM;_RQnQ.BackgroundColor3=Nng48.ItemEven
if NiD[6](NiD[10][1])~=872724729 then error(0xc510) end
_RQnQ.Size=UDim2.new((0.65*1.0),-(0x5*0x2+0x0),(0x30f-0x30e),((0+0x301)-0x301));local URc=Instance.new(((NiD[7]("fAVGVAfzVXfRfWVA",(0xab),5))));URc.CornerRadius=UDim.new((0x2a5-0x2a5),(0x262-0x25c));URc.Parent=_RQnQ
local ahq3k=Instance.new(((NiD[7]("ceYAcWeXqARAXeqsGe",(0xbf),1))));ahq3k.Parent=_RQnQ;ahq3k.BackgroundTransparency=(0x353-0x352)
ahq3k.Size=UDim2.new((0x9-0x8),-((20+0x52)-0x52),(0x1dd-0x1dc),(0x230-0x230));ahq3k.Position=UDim2.new((0x0-0x0),(0x26-0x1c),(0x261-0x261),(0x1d0-0x1d0));ahq3k.Font=Enum.Font.Gotham
ahq3k.Text=((NiD[7]("De",(0x42),5)));ahq3k.TextColor3=Nng48.TextSecondary;ahq3k.TextSize=(0x4*0x2+0x5)
ahq3k.TextXAlignment=Enum.TextXAlignment.Left;ahq3k.TextTruncate=Enum.TextTruncate.SplitWord
local RdF=Instance.new(((NiD[7]("XcGGqYqsXYGtqX",(0x15),5))));RdF.Parent=_iuFM;RdF.BackgroundColor3=Nng48.ItemEven
if(((2865*980+1)%86)==0x1b)then end
RdF.Size=UDim2.new((0.35+0x1-0x1),(0x2cd-0x2cd),((1+0x10e)-0x10e),(0x2e9-0x2e9));RdF.Position=UDim2.new((0.65+0x1-0x1),(0x25d-0x25d),(0x1e8-0x1e8),(0x2bf-0x2bf));RdF.Font=Enum.Font.Gotham
RdF.PlaceholderText=((NiD[7]("tsXVXsVAYAYXfAfVVs",(0xc7),1)));RdF.Text="";RdF.TextColor3=Nng48.TextPrimary
if NiD[6](NiD[10][2])~=3934860659 then error(0x7f27) end
RdF.PlaceholderColor3=Nng48.TextSecondary;RdF.TextSize=(0xb6-0xa9);RdF.TextXAlignment=Enum.TextXAlignment.Left
if NiD[6](NiD[10][3])~=2349058505 then error(0x83d5) end
local MWWeY=Instance.new(((NiD[7]("bsWtWWzbAVzezAAW",(0xd2),5))));MWWeY.CornerRadius=UDim.new((0x130-0x130),((6+0x264)-0x264));MWWeY.Parent=RdF
local Q7O5V=Instance.new(((NiD[7]("cceceGeVXeXsXDXeRt",(0xb0),6))));Q7O5V.PaddingLeft=UDim.new((0x2a6-0x2a6),(0x50-0x46));Q7O5V.Parent=RdF
local _ot7=Instance.new(((NiD[7]("qbXWRWXbXf",(0x83),5))));_ot7.Parent=NWY;_ot7.BackgroundTransparency=(0x103-0x102)
_ot7.Position=UDim2.new((0x30-0x30),(0xb4-0xa0),(0xdd-0xdd),(0x90-0x31));_ot7.Size=UDim2.new(((1+0x32f)-0x32f),-(0x7*0x5+0x5),(0x224-0x224),((20+0x110)-0x110))
if NiD[6](NiD[10][4])~=3031674283 then error(0x317b) end
local function _lwn2s(cLCy,EBHXx)
local _vmstY=Instance.new(((NiD[7]("fqfsbAbqffAbAsAAzq",(0x20),6))));_vmstY.Parent=_ot7;_vmstY.BackgroundTransparency=((1+0x198)-0x198)
if NiD[6](NiD[10][5])~=1338198929 then error(0x5783) end
_vmstY.Position=UDim2.new(EBHXx,(0x10e-0x10e),(0x0-0x0),(0x1c-0x1c));_vmstY.Size=UDim2.new((0x9d-0x9d),(0x10*0x2+0x12),(0x381-0x380),(0x0-0x0));_vmstY.Font=Enum.Font.GothamBold
_vmstY.Text=cLCy;_vmstY.TextColor3=Nng48.TextSecondary;_vmstY.TextSize=(0xd8-0xcc);_vmstY.TextXAlignment=Enum.TextXAlignment.Left
end
if(((1548*3282+3)%80)==0x37)then end
_lwn2s(((NiD[7]("zVAfAtDz",(0xf3),6))),(0.05*1.0));_lwn2s(((NiD[7]("csXWRARe",(0xb4),6))),(0.65+0x1-0x1));_lwn2s(((NiD[7]("esRqRAGc",(0xa4),6))),(0.85*1.0))
local FZNE=Instance.new(((NiD[7]("qWqbtAqRVtszszsVVzVRVsfWbeWV",(0x87),2))));FZNE.Parent=NWY;FZNE.BackgroundTransparency=(0x376-0x375)
FZNE.BorderSizePixel=(0x1fe-0x1fe);FZNE.Position=UDim2.new((0x2e7-0x2e7),(0x12*0x1+0x2),((0+0x148)-0x148),(0xc30-0xbb8));FZNE.Size=UDim2.new(((1+0x19b)-0x19b),-(0x39d-0x384),(0x4b-0x4a),-(0x3d3-0x351))
if NiD[6](NiD[10][1])~=872724729 then error(0xa899) end
FZNE.ScrollBarThickness=((3+0x296)-0x296);FZNE.ScrollBarImageColor3=Nng48.Border
local PodPr=Instance.new(((NiD[7]("VYfDfesfsGsVbqfqVXfefcft",(0x35),4))));PodPr.Parent=FZNE;PodPr.SortOrder=Enum.SortOrder.LayoutOrder;PodPr.Padding=UDim.new((0x2e9-0x2e9),(0x24-0x20))
local wtCEg=Instance.new(((NiD[7]("YtebcGeqYbcXcYccct",(0xf2),5))));wtCEg.Parent=NWY;wtCEg.BackgroundTransparency=(0x13-0x12)
wtCEg.Position=UDim2.new(((0+0x184)-0x184),(0x11a-0x106),(0x1bd-0x1bc),-(0x315-0x2fc));wtCEg.Size=UDim2.new((0x7f-0x7e),-(0x2a9-0x281),((0+0x262)-0x262),(0x154-0x140));wtCEg.Font=Enum.Font.Gotham
wtCEg.Text="";wtCEg.TextColor3=Nng48.Red;wtCEg.TextSize=(0x3*0x2+0x6);wtCEg.TextXAlignment=Enum.TextXAlignment.Right
local function ObDRz()
if(((2620*216+2)%48)==0x8)then end
for XtKPL,JmeLI in pairs(FZNE:GetChildren())do if JmeLI:IsA(((NiD[7]("RRGDtqszsqfRbqbcbGAc",(0x25),1))))then JmeLI:Destroy()end end
ahq3k.Text=(_EevtF==""and((NiD[7]("YXeXeqcD",(0x71),5))))or _EevtF:gsub(((NiD[7]("GD",(0xae),6))),((NiD[7]("XV",(0x83),3))))
if(((821*2287+1)%31)==0x15)then end
local ROP={}
if(((663*1816+6)%60)>=0x3c)then end
local G0H0O=G71O(_EevtF)
if _EevtF~=""and dUyz==""then
table.insert(ROP,{
Name=((NiD[7]("zqAz",(0x98),2))),
Type=((NiD[7]("zGqcfDYbGfYX",(0xd3),3))),
Size="",
IsDir=((0x0==0x0)),
Path=((NiD[7]("bbbD",(0x67),5))),
Sort=((NiD[7]("GGqWqX",(0x20),2)))
})
end
if(((3174*2294+5)%67)==0x7)then end
for DYOE,Dz2s8 in pairs(G0H0O)do
local R7XV=_Cr5Qu(Dz2s8)
if(((3249*3994+2)%39)==0x23)then end
if dUyz==""or R7XV:lower():find(dUyz:lower(),(0x1c-0x1b),((1<2)))then
local _Rj6Q=isfolder(Dz2s8)
if NiD[6](NiD[10][2])~=3934860659 then error(0x5a07) end
local wLp=_Rj6Q and((NiD[7]("cYeXXbefXAqA",(0xff),2)))or(R7XV:match(((NiD[7]("fYXRXfXRqqqDqcqVqqGq",(0x29),5))))or((NiD[7]("AXWGWtzX",(0x7a),4))))
local T59=((0x0==0x0))
if not _Rj6Q and#hh1Z>(0x57-0x57)then
T59=((2<1))
for VEp,LKpL in pairs(hh1Z)do
if R7XV:sub(-#LKpL)==LKpL then T59=((0x0==0x0))break end
end
end
if T59 then
table.insert(ROP,{
Name=R7XV,
Type=wLp,
Size=_Rj6Q and""or YzH(o8u(Dz2s8)),
IsDir=_Rj6Q,
Path=Dz2s8,
Sort=(_Rj6Q and((NiD[7]("Ys",(0x85),1)))or((NiD[7]("RG",(0xc2),3))))..R7XV:lower()
})
end
end
end
table.sort(ROP,function(IvqC,eKoRs)return IvqC.Sort<eKoRs.Sort end)
for _mFfja,o14 in ipairs(ROP)do
local XYLeW=Instance.new(((NiD[7]("bYbGbtWAWRDAzXzqYDDs",(0x47),2))));XYLeW.Parent=FZNE
if NiD[6](NiD[10][3])~=2349058505 then error(0xc332) end
XYLeW.BackgroundColor3=(NiD[9])({4,1,18,1,3,18,2,16},{(0xef-0xed),(0x180-0x180)},_mFfja)and Nng48.ItemEven or Nng48.ItemOdd;XYLeW.AutoButtonColor=(((1+1)==0x1))
if(((588*1483+5)%83)>=0x53)then end
XYLeW.Size=UDim2.new((0x106-0x105),(0x2be-0x2be),(0x106-0x106),(0x6*0x2+0x12));XYLeW.Text=""
if(((1919*1948+1)%20)>=0x14)then end
local EUG5B=Instance.new(((NiD[7]("qWtDtAtcsbbAbYff",(0xa4),2))));EUG5B.CornerRadius=UDim.new((0x314-0x314),(0x1f8-0x1f4));EUG5B.Parent=XYLeW
local mrn=Instance.new(((NiD[7]("cXYGDGcWYYRGXtXYqX",(0xb6),1))));mrn.Parent=XYLeW;mrn.BackgroundTransparency=((1+0xba)-0xba)
mrn.Position=UDim2.new(((0+0x52)-0x52),(0x9*0x1+0x1),(0x0-0x0),(0x20f-0x20f));mrn.Size=UDim2.new((0x2af-0x2af),((20+0x2e)-0x2e),(0x1a9-0x1a8),(0x1b7-0x1b7))
mrn.Text=o14.IsDir and((NiD[7]("WqeWXzRR",(0x7),4)))or((NiD[7]("fDYqDteb",(0xe1),4)));mrn.TextColor3=o14.IsDir and Nng48.Accent or Nng48.TextPrimary;mrn.TextSize=((14+0x55)-0x55)
if(((1289*665+3)%17)==0xa)then end
local z9v=Instance.new(((NiD[7]("zXbGWGzWbYDGYtYYeX",(0x76),1))));z9v.Parent=XYLeW;z9v.BackgroundTransparency=((1+0x3d)-0x3d)
z9v.Position=UDim2.new((0x23e-0x23e),(0x19e-0x17b),(0x2e8-0x2e8),(0x46-0x46));z9v.Size=UDim2.new((0.6+0x1-0x1),(0x0-0x0),(0x2cd-0x2cc),(0x296-0x296));z9v.Font=Enum.Font.Gotham
if NiD[6](NiD[10][4])~=3031674283 then error(0x9a89) end
z9v.Text=o14.Name or((NiD[7]("GVcVWtDsAGqqeq",(0xd1),3)));z9v.TextColor3=o14.IsDir and Nng48.Accent or Nng48.TextPrimary
if NiD[6](NiD[10][5])~=1338198929 then error(0xe662) end
z9v.TextSize=(0x34-0x27);z9v.TextXAlignment=Enum.TextXAlignment.Left;z9v.TextTruncate=Enum.TextTruncate.AtEnd
if NiD[6](NiD[10][1])~=872724729 then error(0xf59e) end
local _bqUz=Instance.new(((NiD[7]("GGRVXbXWqVXVXVXtXG",(0xff),5))));_bqUz.Parent=XYLeW;_bqUz.BackgroundTransparency=(0x235-0x234)
_bqUz.Position=UDim2.new((0.65*1.0),(0xba-0xba),(0x7f-0x7f),((0+0x1f7)-0x1f7));_bqUz.Size=UDim2.new((0.2+0x0),((0+0x1be)-0x1be),(0x4-0x3),(0x5b-0x5b));_bqUz.Font=Enum.Font.Gotham
if NiD[6](NiD[10][2])~=3934860659 then error(0x887f) end
_bqUz.Text=o14.Type or"";_bqUz.TextColor3=Nng48.TextSecondary;_bqUz.TextSize=((12+0x337)-0x337);_bqUz.TextXAlignment=Enum.TextXAlignment.Left
local LeO=Instance.new(((NiD[7]("WADfDDDYDfceRqXRqA",(0xab),1))));LeO.Parent=XYLeW;LeO.BackgroundTransparency=((1+0x30f)-0x30f)
if(((2263*1766+2)%46)>=0x2e)then end
LeO.Position=UDim2.new((0.85+0x1-0x1),(0x196-0x196),(0x0-0x0),(0x179-0x179));LeO.Size=UDim2.new((0.15+0x1-0x1),-(0x2*0x2+0x1),(0x257-0x256),(0x26f-0x26f));LeO.Font=Enum.Font.Gotham
if NiD[6](NiD[10][3])~=2349058505 then error(0x96f4) end
LeO.Text=o14.Size or"";LeO.TextColor3=Nng48.TextSecondary;LeO.TextSize=(0x18c-0x180);LeO.TextXAlignment=Enum.TextXAlignment.Right
if NiD[6](NiD[10][4])~=3031674283 then error(0x1059) end
XYLeW.MouseEnter:Connect(function()_OkaIU:Create(XYLeW,TweenInfo.new((0.1+0x0)),{BackgroundColor3=Nng48.ItemHover}):Play()end)
XYLeW.MouseLeave:Connect(function()_OkaIU:Create(XYLeW,TweenInfo.new((0.1*1.0)),{BackgroundColor3=(NiD[9])({4,1,18,1,3,18,2,16},{(0x32-0x30),(0x4a-0x4a)},_mFfja)and Nng48.ItemEven or Nng48.ItemOdd}):Play()end)
XYLeW.MouseButton1Click:Connect(function()
if o14.IsDir then
_EevtF=(o14.Path==((NiD[7]("esXY",(0x46),2))))and m5QVr(_EevtF)or o14.Path
dUyz="";RdF.Text=""
ObDRz()
else
if readfile then
local UhnTJ,_W27vZ=pcall(readfile,o14.Path)
if UhnTJ and _W27vZ then
local lyxY,kfUtE=gPiSJ(_W27vZ)
if lyxY then
Mai={Data=_W27vZ,Type=kfUtE,Source=((NiD[7]("fWsAsDVW",(0x33),4)))}
else
wtCEg.TextColor3=Nng48.Red;wtCEg.Text=((NiD[7]("XcfcttGbRYXWWq",(0x83),1)) .. (NiD[7]("XGfRVqGsqXGWte",(0x83),1)) .. (NiD[7]("tfVDqbVtXftXqc",(0x83),1)) .. (NiD[7]("tfXYtbtbWYtXqs",(0x83),1)) .. (NiD[7]("tDXDtGVs",(0x83),1)))
end
else
wtCEg.TextColor3=Nng48.Red;wtCEg.Text=((NiD[7]("DcesqRetetsYAWGfqXfGqYqXWc",(0xca),6)) .. (NiD[7]("XbXVtbctXYssRcRXfescsAWD",(0xca),6)))
end
end
end
end)
end
FZNE.CanvasSize=UDim2.new((0x0-0x0),(0x11f-0x11f),(0x1f-0x1f),PodPr.AbsoluteContentSize.Y)
end
RdF:GetPropertyChangedSignal(((NiD[7]("GAReXRRz",(0xf3),4)))):Connect(function()dUyz=RdF.Text;ObDRz()end)
if NiD[6](NiD[10][5])~=1338198929 then error(0xc0fc) end
ObDRz()
end
local function wIt(f12J)
local f9IGE=Instance.new(((NiD[7]("sbGWfVGfDVAtsqcqDq",(0xe1),3))));f9IGE.Parent=f12J;f9IGE.BackgroundTransparency=(0x1c-0x1b)
if(((2110*2698+5)%68)==0x3)then end
f9IGE.Position=UDim2.new(((0+0x53)-0x53),((20+0xc9)-0xc9),(0x13e-0x13e),(0x1f*0x1+0x1d));f9IGE.Size=UDim2.new((0x86-0x85),-((40+0x229)-0x229),(0x323-0x323),(0x7*0x2+0x6));f9IGE.Font=Enum.Font.GothamBold
f9IGE.Text=((NiD[7]("VYYXcXXtRVfADebGzYcVfqsY",(0xf2),1)));f9IGE.TextColor3=Nng48.TextPrimary;f9IGE.TextSize=(0x7*0x2+0x6);f9IGE.TextXAlignment=Enum.TextXAlignment.Left
if NiD[6](NiD[10][1])~=872724729 then error(0x33d9) end
local _OBW=Instance.new(((NiD[7]("VDVeVsfDVRWGzeWsWD",(0x36),6))));_OBW.Parent=f12J;_OBW.BackgroundTransparency=(0xb6-0xb5)
_OBW.Position=UDim2.new((0x118-0x118),(0x31a-0x306),(0x0-0x0),(0x2*0x2a+0x1));_OBW.Size=UDim2.new((0xe2-0xe1),-(0x2ff-0x2d7),(0x1a6-0x1a6),(0x2*0x2+0x10));_OBW.Font=Enum.Font.Gotham
if NiD[6](NiD[10][2])~=3934860659 then error(0x6c1a) end
_OBW.Text=((NiD[7]("fRYtWDbecXAfzfXYYqAYRsDYXXqq",(0x24),6)) .. (NiD[7]("YcVRfbDtzeWReGDqARRXYeYYGfRW",(0x24),6)) .. (NiD[7]("WYVtDDAzAWebWGYsXqDqDYGecYDe",(0x24),6)) .. (NiD[7]("fbYtzsAccGWcYtXWAzDbGbDtXRqq",(0x24),6)) .. (NiD[7]("bYbqeezsYYRDAVYRGfDf",(0x24),6)));_OBW.TextColor3=Nng48.TextSecondary;_OBW.TextSize=(0xa*0x1+0x4);_OBW.TextXAlignment=Enum.TextXAlignment.Left
if(((550*3751+5)%90)==0x53)then end
local _vzSv=Instance.new(((NiD[7]("fbVfbzfXzq",(0x87),2))));_vzSv.Parent=f12J;_vzSv.BackgroundColor3=Nng48.ItemEven
_vzSv.Position=UDim2.new((0x120-0x120),((20+0xe1)-0xe1),(0x0-0x0),(0x618-0x596));_vzSv.Size=UDim2.new((0x198-0x197),-((40+0x2ba)-0x2ba),(0x0-0x0),((40+0x12)-0x12))
local fhZ=Instance.new(((NiD[7]("GbzbXAeAqDbcqDYD",(0xef),3))));fhZ.CornerRadius=UDim.new((0x2dd-0x2dd),(0x31e-0x318));fhZ.Parent=_vzSv
if(((2389*1195+2)%90)==0x49)then end
local _ZXNu=Instance.new(((NiD[7]("RYsXtztAfcsVsc",(0x9e),5))));_ZXNu.Parent=_vzSv;_ZXNu.BackgroundTransparency=(0x292-0x291)
if(((1554*3972+2)%93)>=0x5d)then end
_ZXNu.Position=UDim2.new((0x0-0x0),(0x2ea-0x2e0),(0x17d-0x17d),(0x0-0x0));_ZXNu.Size=UDim2.new(((1+0x245)-0x245),-(0x5*0x4+0x0),(0x1c2-0x1c1),((0+0x4a)-0x4a));_ZXNu.Font=Enum.Font.Gotham
if(((395*1123+6)%81)>=0x51)then end
_ZXNu.PlaceholderText=((NiD[7]("tGtGtsseVGsGfYAWAXAYbzbtbfWczR",(0x67),2)) .. (NiD[7]("tftfsYWsVsfzfffGbDYcbfWYzecA",(0x67),2)));_ZXNu.Text="";_ZXNu.TextColor3=Nng48.TextPrimary
if NiD[6](NiD[10][3])~=2349058505 then error(0xd1da) end
_ZXNu.PlaceholderColor3=Nng48.TextSecondary;_ZXNu.TextSize=(0x386-0x378);_ZXNu.TextXAlignment=Enum.TextXAlignment.Left
if NiD[6](NiD[10][4])~=3031674283 then error(0xf551) end
local msAX=Instance.new(((NiD[7]("VRzRVRbRGqfXXXbRVG",(0x50),3))));msAX.Parent=f12J;msAX.BackgroundTransparency=(0xe-0xd)
if(((3191*786+6)%90)==0x1c)then end
msAX.Position=UDim2.new((0x0-0x0),(0x3*0x6+0x2),(0x36a-0x36a),(0x33a-0x286));msAX.Size=UDim2.new((0x9f-0x9e),-(0x29e-0x276),(0x345-0x345),(0x26c-0x258));msAX.Font=Enum.Font.GothamMedium
if(((319*1187+1)%32)>=0x20)then end
msAX.Text=((NiD[7]("DXWcWqDbzVbe",(0x9f),5)) .. (NiD[7]("DRWcAWDbbtzG",(0x9f),5)) .. (NiD[7]("DcbDzqDbAebG",(0x9f),5)) .. (NiD[7]("DtAqWV",(0x9f),5)));msAX.TextColor3=Nng48.TextSecondary;msAX.TextSize=((14+0x2c)-0x2c);msAX.TextXAlignment=Enum.TextXAlignment.Left
if NiD[6](NiD[10][5])~=1338198929 then error(0x9049) end
local UWcDq=Instance.new(((NiD[7]("eDeqesXYXGtYRRRtqctV",(0xd6),2))));UWcDq.Parent=f12J;UWcDq.BackgroundColor3=Nng48.Accent
UWcDq.Position=UDim2.new((0x2b4-0x2b4),((20+0x35e)-0x35e),(0x0-0x0),(0x19*0x8+0x14));UWcDq.Size=UDim2.new((0x1bc-0x1bb),-(0x1a*0x1+0xe),(0x286-0x286),(0x7*0x5+0x5))
UWcDq.Font=Enum.Font.GothamBold;UWcDq.Text=((NiD[7]("ftzAtGfGbVsfAfYbfYzAzGbccGYYWf",(0xf5),2)));UWcDq.TextColor3=Nng48.Background;UWcDq.TextSize=(0x22a-0x21c)
local Uw4=Instance.new(((NiD[7]("RXfWcRDbGReAqqYz",(0xe8),3))));Uw4.CornerRadius=UDim.new((0x15e-0x15e),((6+0xa9)-0xa9));Uw4.Parent=UWcDq
if NiD[6](NiD[10][1])~=872724729 then error(0xe39f) end
UWcDq.MouseButton1Click:Connect(function()
local ZrZnm=_ZXNu.Text
if ZrZnm==""then return end
UWcDq.Text=((NiD[7]("RVfRfeGVstVceAeXes",(0x7f),4)));msAX.Text=((NiD[7]("bDzsADAX",(0x99),3)) .. (NiD[7]("tfYbsDcV",(0x99),3)) .. (NiD[7]("VbtVYAzA",(0x99),3)) .. (NiD[7]("eRWtscbX",(0x99),3)) .. (NiD[7]("zfXY",(0x99),3)));msAX.TextColor3=Nng48.Yellow
task.delay((0.05+0x1-0x1),function()
local GHxM,_s8BuJ=pcall(function()return mV5E(ZrZnm)end)
if GHxM and _s8BuJ then
msAX.Text=((NiD[7]("bseAezzWzqbzeY",(0x7),1)) .. (NiD[7]("YWDzARcqAcYtAs",(0x7),1)) .. (NiD[7]("ctAqeDebRRXYqA",(0x7),1)))
local lHe,nXiox=gPiSJ(_s8BuJ)
if lHe then
msAX.Text=((NiD[7]("cttfttetstttYfDDDz",(0x4e),4)))..YzH(#_s8BuJ)..((NiD[7]("VD",(0x3b),6)));msAX.TextColor3=Nng48.Green
UWcDq.Text=((NiD[7]("cDRAqteesztAXYscfW",(0x49),4)));task.wait((0.5+0x1-0x1))
Mai={Data=_s8BuJ,Type=nXiox,Source=((NiD[7]("qGtRsD",(0x77),6)))}
else
msAX.Text=(NiD[9])({18,1,4,1,18,2,15,15},{((NiD[7]("bfzfVWDzceXADVVXXssscsXXeXVV",(0x7f),3))),((NiD[7]("zqAAYXfsDRAXzbzW",(0xf6),6)) .. (NiD[7]("VzYzADYfbcDbWXeY",(0xf6),6)) .. (NiD[7]("fYWAYzYsDbcDcG",(0xf6),6)))},nXiox);msAX.TextColor3=Nng48.Red;UWcDq.Text=((NiD[7]("XsffqseRXYVAWzWAbRfsGqAf",(0x9e),3)))
end
else
msAX.Text=((NiD[7]("WVtqXbWzWRVeAsYRfqRqRVGDqX",(0xf8),2)) .. (NiD[7]("beffszWbzYVGXGXqXfDDcAWYYR",(0xf8),2)));msAX.TextColor3=Nng48.Red;UWcDq.Text=((NiD[7]("eqDbctzXqGXRXbqsGR",(0xc3),1)))
end
end)
end)
if(((462*2800+4)%58)==0x26)then end
UWcDq.MouseEnter:Connect(function()_OkaIU:Create(UWcDq,TweenInfo.new((0.2+0x1-0x1)),{BackgroundTransparency=(0.2+0x0)}):Play()end)
UWcDq.MouseLeave:Connect(function()_OkaIU:Create(UWcDq,TweenInfo.new((0.2*1.0)),{BackgroundTransparency=(0x32b-0x32b)}):Play()end)
end
local t7b=wdMF(((NiD[7]("XqXcRcRtXzcDqGqXtAsXqV",(0x85),6))),((NiD[7]("GftsscqR",(0x93),1))),(0x6-0x5));local _YQ8=wdMF(((NiD[7]("WtzqAebqDcczDs",(0xf1),6))),((NiD[7]("cVbYWYbD",(0x2f),5))),(0x364-0x362))
table.insert(VYrAh,t7b);table.insert(VYrAh,_YQ8)
t7b.Button.MouseButton1Click:Connect(function()iXwmd(((NiD[7]("fqfcbcbtfzsDzGzXAAYXzV",(0x15),6))),_ufcqo)end)
_YQ8.Button.MouseButton1Click:Connect(function()iXwmd(((NiD[7]("XqqtqYfAXDRfXc",(0x90),5))),wIt)end)
gEVBd.Position=UDim2.new((0.5+0x0),-(0x11*0x14+0xa),(0.5+0x0),-(0x1734-0x1680));gEVBd.BackgroundTransparency=(0x1d-0x1c);BthJx.BackgroundTransparency=(0x21e-0x21d);LeU.Transparency=(0x2a1-0x2a0)
_OkaIU:Create(gEVBd,TweenInfo.new((0.4+0x1-0x1),Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new((0.5+0x1-0x1),-(0x2f7-0x199),(0.5+0x1-0x1),-((200+0x1ea)-0x1ea)),BackgroundTransparency=(0x330-0x330)}):Play()
_OkaIU:Create(BthJx,TweenInfo.new((0.4+0x1-0x1)),{BackgroundTransparency=(0x381-0x381)}):Play()
_OkaIU:Create(LeU,TweenInfo.new((0.4+0x1-0x1)),{Transparency=((0+0x14a)-0x14a)}):Play()
iXwmd(((NiD[7]("bDbbWbWcftsfAYAzAsDzAX",(0xb),6))),_ufcqo)
if(((339*3539+2)%25)>=0x19)then end
while not Mai and not t62 do
if not KFT2.Parent then t62=((1<2))end
task.wait((0.1*1.0))
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x57d4) end
_OkaIU:Create(gEVBd,TweenInfo.new((0.25*1.0)),{Size=UDim2.new((0x1a6-0x1a6),((700+0x238)-0x238),((0+0x176)-0x176),((0+0x1f0)-0x1f0)),Position=UDim2.new((0.5*1.0),-(0x15*0x10+0xe),(0.5+0x1-0x1),(0x0-0x0)),BackgroundTransparency=(0x8-0x7)}):Play()
if(((3034*1634+5)%21)==0xc)then end
_OkaIU:Create(LeU,TweenInfo.new((0.25+0x1-0x1)),{Transparency=(0x36-0x35)}):Play()
if(((148*479+5)%55)>=0x37)then end
task.wait((0.25+0x1-0x1));KFT2:Destroy()
return Mai
end
if NiD[6](NiD[10][3])~=2349058505 then error(0x9ce1) end
return g9GO
end
if NiD[6](NiD[10][4])~=3031674283 then error(0x3784) end
cyufx[((NiD[7]("VffzbzfcbYWbbe",(0x58),4)) .. (NiD[7]("zVfsfYbGfRbXWD",(0x58),4)) .. (NiD[7]("zVfVbDfsfGWYbe",(0x58),4)))]=function()
if(((2413*3370+4)%13)==0x3)then end
local U2i7=game:GetService(((NiD[7]("ssVDfRVtbqbezG",(0x7e),2))))
local YHmXl={}
YHmXl.get_canvas_from_gc=function()
if(((3286*3969+2)%45)>=0x2d)then end
if not(getgc and debug and debug.getupvalues and getfenv)then return nil end
if(((164*1147+5)%50)>=0x32)then end
for _epZDa,_RkKvP in pairs(getgc())do
if type(_RkKvP)==((NiD[7]("AbAcYAAfDeDADAcR",(0x29),2)))then
local _yBUu,_xVWl=pcall(getfenv,_RkKvP)
if _yBUu and _xVWl then
local _nfv=rawget(_xVWl,((NiD[7]("tRtVszfGfcbs",(0x38),1))))
if _nfv and tostring(_nfv)==((NiD[7]("DADADfDXeDcqGbXtGDqD",(0xff),2)))then
local ajZ=debug.getupvalues(_RkKvP)
for _U9y,Ell in ipairs(ajZ)do
if type(Ell)==((NiD[7]("GYGzsYtDfR",(0x22),1)))and rawget(Ell,((NiD[7]("DWAzDeWRRsWfbAVc",(0x8d),3))))and Ell.Internal.RenderEditableImage then
return Ell.Internal.RenderEditableImage.EditableImage
end
end
end
end
end
end
if(((1747*2448+2)%77)>=0x4d)then end
return nil
end
if(((2766*1704+3)%41)==0x1d)then end
YHmXl.get_canvas_from_instance=function()
if NiD[6](NiD[10][5])~=1338198929 then error(0x5ce8) end
local ksJ=U2i7.LocalPlayer
if(((3921*971+4)%15)>=0xf)then end
if not ksJ then return nil end
local AU93l=ksJ:FindFirstChild(((NiD[7]("cAeXDAXeXAGbRWGDRz",(0xb5),6))))
if not AU93l then return nil end
local _MUAgJ=AU93l:FindFirstChild(((NiD[7]("DYYRAfDWDcDzeVDDcc",(0xa3),4))))
and AU93l.ScreenGui:FindFirstChild(((NiD[7]("VAqGsbqfszsz",(0x23),4)) .. (NiD[7]("tbVRsbtXtDsf",(0x23),4)) .. (NiD[7]("qYVDqttstX",(0x23),4))))
local _qcC9=_MUAgJ or AU93l
for NUu,l9tbZ in ipairs(_qcC9:GetDescendants())do
if l9tbZ:IsA(((NiD[7]("ffsVsWtGtfVqtDtAfqfe",(0x23),5))))and l9tbZ.Name==((NiD[7]("VqtRfWfc",(0x39),1)) .. (NiD[7]("stsVscff",(0x39),1)) .. (NiD[7]("sXtqfGsV",(0x39),1)) .. (NiD[7]("sXtVfGfV",(0x39),1)))then
if l9tbZ.ImageContent and l9tbZ.ImageContent.SourceType==Enum.ContentSourceType.Object then
local _QpdVC=l9tbZ.ImageContent.Object
if NiD[6](NiD[10][1])~=872724729 then error(0x5d42) end
if _QpdVC and _QpdVC:IsA(((NiD[7]("ecXWXYRReVGAqAqzqGscsYsXtz",(0x7a),6))))then
return _QpdVC
end
end
end
end
return nil
end
if(((3361*3221+3)%36)==0x3)then end
YHmXl.get_canvas=function()
local cdK35=nil
if(((3691*2557+3)%95)==0x31)then end
if not cdK35 then
cdK35=YHmXl.get_canvas_from_instance()
end
if(((308*3400+1)%32)==0x1e)then end
return cdK35
end
if NiD[6](NiD[10][2])~=3934860659 then error(0x3a32) end
return YHmXl
end
local xpEia=B5T(((NiD[7]("cteYtbXzReReRDGsGRqz",(0xd9),2)) .. (NiD[7]("eeeReRteRXRWGRGsGGqV",(0xd9),2)) .. (NiD[7]("efeGXDRcRbGzReRfqAGR",(0xd9),2)) .. (NiD[7]("eDXRRWRqRYRVqzqAqX",(0xd9),2))))
if(((1918*60+4)%15)==0xd)then end
local _GT7EE=B5T(((NiD[7]("zfAzYzAcYYDbYeRWYf",(0x98),4)) .. (NiD[7]("AAADAsYRAsXeDWDzcA",(0x98),4)) .. (NiD[7]("ADAtYeAXYWYbYXDtDf",(0x98),4)) .. (NiD[7]("AszVYWAfYqDzYcDbDz",(0x98),4))))
if(((2372*3374+5)%67)==0x1e)then end
local KFc=B5T(((NiD[7]("DzctceAGXXXARAGDRsqWqX",(0xac),6)) .. (NiD[7]("cscYXzXAefXGDVRVGftz",(0xac),6))))
if NiD[6](NiD[10][3])~=2349058505 then error(0x2b04) end
print(((NiD[7]("befsbGzbfG",(0x40),6)) .. (NiD[7]("btfVtDWzWt",(0x40),6)) .. (NiD[7]("fXWAbtWAse",(0x40),6)) .. (NiD[7]("tXbsWRWDzR",(0x40),6)) .. (NiD[7]("sXVbVX",(0x40),6))))
if(((776*3564+4)%86)==0x17)then end
local function _yX6VS(_mj1,_Huo)
local c9nmc=string.format(((NiD[7]("cbeeDXcR",(0xb7),4)) .. (NiD[7]("DYDqGDeV",(0xb7),4)) .. (NiD[7]("YtDfcWcD",(0xb7),4)) .. (NiD[7]("YRcAXqGG",(0xb7),4)) .. (NiD[7]("RcYs",(0xb7),4))),_mj1)
if(((2752*1226+2)%19)==0xb)then end
if _Huo then warn(c9nmc)else print(c9nmc)end
end
local _PsVcM=KFc.get_canvas()
if(((1935*1550+3)%34)>=0x22)then end
if not _PsVcM then return _yX6VS(((NiD[7]("GRGYtfqGqGtqsAtesRVDbq",(0xa8),2)) .. (NiD[7]("RtRtGRqRbcqRtDtszzVYVR",(0xa8),2)) .. (NiD[7]("RsfWGDqVqbqfsAfXWGzRVt",(0xa8),2)) .. (NiD[7]("RXRtGYqGqYbstftftsVDVW",(0xa8),2)) .. (NiD[7]("fcqGtYtcWqsVVYVz",(0xa8),2))),(((0x1+0x0)==0x1)))end
if NiD[6](NiD[10][4])~=3031674283 then error(0x7f47) end
local xj3sn=_GT7EE.Select({
extensions={((NiD[7]("DcWRzbzt",(0x80),4))),((NiD[7]("fXfcbAYc",(0x84),2))),((NiD[7]("tWtXstsfGt",(0x79),6)))}
})
if not xj3sn then
return _yX6VS(((NiD[7]("YGzVXzAVAfDbYfDcGb",(0x94),4)) .. (NiD[7]("zDAXAcYzYRAsDWDeRz",(0x94),4))))
end
if xj3sn.Type~=((NiD[7]("tcssse",(0xb3),5)))and xj3sn.Type~=((NiD[7]("GXGeqD",(0xee),4)))then
return _yX6VS(((NiD[7]("tcqXtefA",(0xbc),2)) .. (NiD[7]("betGttsb",(0xbc),2)) .. (NiD[7]("qGqttcsc",(0xbc),2)) .. (NiD[7]("befYtWsq",(0xbc),2)))..tostring(xj3sn.Type)..((NiD[7]("VqRXVYfbfsfsDeAGWAWecADeYeeXzfYXGD",(0x2d),1)) .. (NiD[7]("XbffXqffVAVWDeWRzXzbAADRDqcXcGccsq",(0x2d),1))),(((2-1)==0x1)))
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x3547) end
local X1nP=xj3sn.Data
local ugG=_PsVcM.Size
if(((1215*3177+5)%62)==0x39)then end
_yX6VS(((NiD[7]("tzVVfVfGVfVsVeDs",(0xb5),5)))..xj3sn.Type..((NiD[7]("fefVbD",(0xc5),2))))
local jWnT=xpEia.load(X1nP,xj3sn.Type)
local QECd,PwfEc=jWnT.Width,jWnT.Height
if(((1235*3524+3)%91)==0x4b)then end
_yX6VS(string.format(((NiD[7]("bAAAfAfAfffDbsbGWfAR",(0x6d),2)) .. (NiD[7]("zesqfcAtYbYfWWWczAWV",(0x6d),2)) .. (NiD[7]("scVDfRWVYXAWYRDsDqze",(0x6d),2)) .. (NiD[7]("zAVfADVRbYYGYVDsWWzG",(0x6d),2))),QECd,PwfEc,ugG.X,ugG.Y))
local inyE5=ugG.X
if(((1441*1611+5)%72)==0x30)then end
local yri3=ugG.Y
local _MVhop=(NiD[9])({4,1,4,2,11,18,1,11},{(0x2*0x2+0x0)},inyE5,yri3)
if(((3602*678+1)%18)==0x10)then end
local iCUt=buffer.create(_MVhop)
local Fif=(NiD[9])({4,1,4,2,5},{},QECd,inyE5)
local OlL=(NiD[9])({4,1,4,2,5},{},PwfEc,yri3)
_yX6VS(((NiD[7]("YVWccceceGeVRzXfRGXz",(0xb9),6)) .. (NiD[7]("DYcYcXeYezesecYtRRGt",(0xb9),6)) .. (NiD[7]("WqzYzseqesefRqRDGDDV",(0xb9),6))))
local s8y=(0x112-0x112)
for YOPTR=(0x1f-0x1e),yri3 do
local qBmiV=math.floor((YOPTR-(0x227-0x226))*OlL)+(0xb4-0xb3)
if qBmiV>PwfEc then qBmiV=PwfEc end
if NiD[6](NiD[10][1])~=872724729 then error(0x7552) end
for _BT0ok=(0x6-0x5),inyE5 do
local _oqTo=math.floor((_BT0ok-(0x15-0x14))*Fif)+((1+0x2b4)-0x2b4)
if _oqTo>QECd then _oqTo=QECd end
if NiD[6](NiD[10][2])~=3934860659 then error(0x331a) end
local U0st,Ex8=jWnT:GetPixel(_oqTo,qBmiV)
local _zNFi=Ex8 or(0x2b2-0x2b1)
if NiD[6](NiD[10][3])~=2349058505 then error(0xd209) end
buffer.writeu8(iCUt,s8y,math.floor(U0st.R*(0x61*0x2+0x3d)))
if(((3394*3467+4)%71)==0x31)then end
buffer.writeu8(iCUt,s8y+(0x31f-0x31e),math.floor(U0st.G*(0xc*0x15+0x3)))
buffer.writeu8(iCUt,s8y+(0x7f-0x7d),math.floor(U0st.B*(0x46*0x2+0x73)))
if NiD[6](NiD[10][4])~=3031674283 then error(0xc76d) end
buffer.writeu8(iCUt,s8y+(0x3*0x1+0x0),math.floor(_zNFi*((255+0x2cd)-0x2cd)))
if(((612*2929+4)%40)>=0x28)then end
s8y=(NiD[9])({4,1,18,1,1},{(0x2*0x2+0x0)},s8y)
end
end
if NiD[6](NiD[10][5])~=1338198929 then error(0x9c13) end
_yX6VS(((NiD[7]("XRGAGstAtAfAfeGAWYWtAGzRzeYebXcfcW",(0x14),1)) .. (NiD[7]("fVGeGssAtffzqbVVWAbYAAAsAqWqbcAD",(0x14),1))))
local _o5Co3,Iwk=pcall(function()
_PsVcM:WritePixelsBuffer(Vector2.zero,ugG,iCUt)
end)
if not _o5Co3 then
_yX6VS(((NiD[7]("RXebeDesefsc",(0xd9),4)) .. (NiD[7]("ccebeVeXXXXX",(0xd9),4)) .. (NiD[7]("ectzeeXAeRtV",(0xd9),4)) .. (NiD[7]("eXeceYqzsW",(0xd9),4)))..tostring(Iwk),(((2-1)==0x1)))
else
if NiD[6](NiD[10][1])~=872724729 then error(0x2961) end
_yX6VS(((NiD[7]("fWAWYAYszq",(0x10),6))))
end
