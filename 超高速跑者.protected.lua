--[[ This file is protected by ylw ]]
local ku2GP,DQX,_KAC=string.byte,string.char,table.concat
local onH=(function()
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
local function _IqI(s)
local h=0
for i=1,#s do h=(h*131+ku2GP(s,i))%0x100000000 end
return h%0x100000000
end
local _FWu={}
do local t="YAXWsftRGVeqcbzD" for i=1,#t do _FWu[ku2GP(t,i)]=i-1 end end
local _hRg={}
local function _rKhdK(s,k)
local c=_hRg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=DQX(onH(_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)],(k+i*13)%256)) end
c=_KAC(o)
_hRg[k..":"..s]=c
return c
end
local _vd5={}
local function X351(s,k)
local c=_vd5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=DQX((_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)]-(k+j*7)%256)%256) end
c=_KAC(o)
_vd5[k..":"..s]=c
return c
end
local _uhpLE={}
local function h9EqG(s,k)
local c=_uhpLE[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=onH(_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)],(k*j)%256) o[j]=DQX((t%16)*16+(t-t%16)//16) end
c=_KAC(o)
_uhpLE[k..":"..s]=c
return c
end
local _APNx={}
local function i5Nn(s,k)
local c=_APNx[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=DQX((_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)]+(k+i*5)%256)%256) end
c=_KAC(o)
_APNx[k..":"..s]=c
return c
end
local _UnG={}
local function YAXw(s,k)
local c=_UnG[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=DQX(onH(_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)],(k*2+i*3)%256)) end
c=_KAC(o)
_UnG[k..":"..s]=c
return c
end
local _pT1e={}
local function wmE(s,k)
local c=_pT1e[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_FWu[ku2GP(s,i*2-1)]*16+_FWu[ku2GP(s,i*2)] o[j]=DQX((255-((e-(k+j*9)%256))%256)) end
c=_KAC(o)
_pT1e[k..":"..s]=c
return c
end
local eJH={(wmE("eRGqGDReRcRfeffWtYstGYRRtWXAAqYzYfYG",(0x68)) .. wmE("eseRcGGARtRVefftfWfWWqWGXzWAAVAbYtDq",(0x68)) .. wmE("efVDVXGtqttVtbtfsDGVGXRRtctWfeYqYbDR",(0x68)) .. wmE("RetbtGeffcfGfRsXRRXDXqXeAfseDb",(0x68))),(i5Nn("RAGfGsRcWAtftc",(0xd6))),(h9EqG("cWDbsftz",(0x39))),(h9EqG("zVVDGWcbAbtW",(0x45))),(_rKhdK("DGeseRqbcGectR",(0xa7))),(i5Nn("efeceRVzVcfzszsVRcRVRDtzRtfzXffffc",(0xbe)) .. i5Nn("eetRGcVWeXVYVtsqstsAWeRYtefbttXAfD",(0xbe)) .. i5Nn("VzeDtXeYGzGeVXsVRbRftcteRsXqtsfWft",(0xbe)) .. i5Nn("eqtRVcVqGeGqGsRVRVRDGXRstbtqfGftsc",(0xbe)) .. i5Nn("tztDtctsfVfVfGfXsVsfWzWGWeXetRtYfs",(0xbe))),(_rKhdK("WRzADDDA",(0x66))),(X351("bebVbtbXcbefVsVV",(0x3d))),(h9EqG("WXzcettARqYRRzsVbXXz",(0xa))),(YAXw("scfffGfYssscsXsqfDsY",(0x8b))),(YAXw("zqcYbebRDXcebebeeGeAeVqz",(0xd3))),(X351("eDVcfcVqVRGctc",(0x19))),(_rKhdK("RDXXXcXGRb",(0x8c)) .. _rKhdK("WqsWARtRXG",(0x8c)) .. _rKhdK("WRAYffRGRf",(0x8c)) .. _rKhdK("RzXGAe",(0x8c))),(i5Nn("ARWfADXqAfXAYq",(0x7))),(h9EqG("ctAsAsYAzbVetqAGAYGfWYVtbztDYc",(0x82))),(h9EqG("qszfRAXYARctzW",(0xd1))),(_rKhdK("WcfqtYzfGsVRcAeWDReRccbcsDeX",(0xcc))),(YAXw("ceeqbGbbVtbWXstY",(0x76))),(wmE("XGAcAWYcYDYfAA",(0x2c))),(h9EqG("qfGVReczbXzW",(0xbd))),(X351("fXfVfssRWV",(0xca))),(X351("qGRRbfGftVqbfAtqeeRtfsVW",(0xa7))),(h9EqG("bfAeYsRVqYRAVcVfWeXAcefR",(0xd9))),(h9EqG("GzRADXDR",(0xd2)) .. h9EqG("YDtYVXss",(0xd2)) .. h9EqG("YDsWzXGs",(0xd2)) .. h9EqG("WztYGWXs",(0xd2)) .. h9EqG("Gs",(0xd2))),(h9EqG("YeDssYVeYRtYqz",(0x9b))),(wmE("XfAYYVYVYRDqYfbebXbRqzqVqcct",(0x10))),(h9EqG("beRDzAYf",(0x63))),(X351("DVYfXqctzWAtbDeVDD",(0x13))),(i5Nn("eqqVqDqtezeWVceeVt",(0xa2)) .. i5Nn("qbeRcWqVqReAeXVq",(0xa2))),(h9EqG("GzXcRcYetqXGAe",(0x3f))),(X351("bGcGcRqteXqRefebGf",(0x2b))),(_rKhdK("sqYYtVWDtWRAAGVteRcWqWGR",(0xa2))),(i5Nn("RXGVRVGcRWRqRR",(0xd9))),(YAXw("eAVWGbGVGbtcsRRbRDReRzRets",(0xf8))),(i5Nn("GXeeVbGc",(0xc1)) .. i5Nn("eGesVVGD",(0xc1)) .. i5Nn("GcesVDVD",(0xc1)) .. i5Nn("GeVteXVD",(0xc1))),(X351("YbYRYfDzDGqz",(0x75))),(YAXw("ebDYzDqqbfbVqzDebYGcbWcD",(0x23))),(i5Nn("AtqszsYfbsesDRVfqG",(0xcb))),(X351("et",(0x27))),(YAXw("tYXtXARsXqAtRcAVXc",(0x42))),(YAXw("ztGtqzzDGeeqDReeqVDfVDeW",(0xff))),(_rKhdK("eWDbDXGDcXYVRRAeAD",(0x37))),(h9EqG("RstqcsfqGWRAGbffReGYWeRR",(0x9))),(YAXw("XeRcRDWXtAffWetRft",(0xe5))),(wmE("DAzVRRqRVXtAGAecsftGVtXG",(0x7))),(_rKhdK("AYeGqbDqqYeWeYbRzc",(0xea))),(X351("VVVADWeWqGbVeVtzcfVXfsqX",(0xc4))),(_rKhdK("qectbqtYXqYeszWbRt",(0x50))),(X351("RRtDbAGAVtqRGRsceWRYWXVY",(0xa2))),(h9EqG("WbzGYsbzDtYtcGttXG",(0x56))),(wmE("WGWYqzDzbVeGcGDWGceDbbtD",(0x4e))),(_rKhdK("bszczAqzbDDRtsYqXG",(0x26))),(wmE("WRXDqbDbbGeRcRDXGqezbctz",(0x4d))),(X351("XYzqssYWbtXDzDzGAc",(0x2e))),(X351("fWsqebfbRXVWtWXGRDscYztc",(0x7e))),(_rKhdK("zbqqGGbfGRbtqbzYcA",(0xfd))),(X351("WbWfVRsRfcRbsbAXtVWtDGft",(0x68))),(wmE("WWfGzDseWfbsYsDqqR",(0x96))),(X351("RVRAbWGWVGqVGVszefRXWsVX",(0xa4))),(X351("szAVRXYtWRfcDXDRsGYGYAWf",(0x47))),(wmE("DWzqRVqVVstWGWezsRteVGXe",(0x9))),(_rKhdK("eRzADtGXDVYYteXAXsfYsRRc",(0x33))),(YAXw("scXcYGfAWYYAfVRctWXDsVsb",(0xd4))),(i5Nn("bqVqVtcetbfcqeGVffecsRRY",(0x7))),(_rKhdK("qfbbbfVcYAXGssAAAeXzfstY",(0x45))),(h9EqG("RRGWWssYWAsVqzzbVeVVXGYD",(0x71))),(h9EqG("tcVbXGbbWWfRGAXWXXYtVteA",(0xdf))),(YAXw("qXzWbWqVzWbb",(0x29))),(YAXw("GszsbYGVzGcVVAcsbqVRYAYf",(0x30)))}
local function nDFx(Z7,_nS,...)
local Qx3={}
local _rp=0
local b3={...}
local xv=1
while xv<=#Z7 do
local _Ih=Z7[xv]
if _Ih==6 then xv=xv+1 _rp=_rp+1 Qx3[_rp]=_nS[Z7[xv]]
elseif _Ih==13 then xv=xv+1 _rp=_rp+1 Qx3[_rp]=b3[Z7[xv]]
elseif _Ih==9 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]+Qx3[_rp+1]
elseif _Ih==5 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]-Qx3[_rp+1]
elseif _Ih==2 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]*Qx3[_rp+1]
elseif _Ih==18 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]/Qx3[_rp+1]
elseif _Ih==4 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]%Qx3[_rp+1]
elseif _Ih==8 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]//Qx3[_rp+1]
elseif _Ih==15 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]^Qx3[_rp+1]
elseif _Ih==3 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]..Qx3[_rp+1]
elseif _Ih==11 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]==Qx3[_rp+1]
elseif _Ih==14 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]~=Qx3[_rp+1]
elseif _Ih==19 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]<Qx3[_rp+1]
elseif _Ih==10 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]<=Qx3[_rp+1]
elseif _Ih==1 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]>Qx3[_rp+1]
elseif _Ih==7 then _rp=_rp-1 Qx3[_rp]=Qx3[_rp]>=Qx3[_rp+1]
elseif _Ih==17 then Qx3[_rp]=-Qx3[_rp]
elseif _Ih==16 then Qx3[_rp]=not Qx3[_rp]
elseif _Ih==12 then Qx3[_rp]=#Qx3[_rp]
end
xv=xv+1
end
return Qx3[_rp]
end
local function _qEV(a,b,c)
return (a*b+c)
end
local uLZw=function(a,b)return (a*36+b)%458 end
local KW8Ow=function(a,b)return ((a+b)*68)%62 end
local _LqgQ=function(a,b)return ((a+b)*65)%2661 end
do
local ok3,b=pcall(function() return ku2GP("A",1)==65 and DQX(66)=="B" and _KAC({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc534) end
end
local eus={"11d79d634adff7e","9015a7274fe2e","fcfe6b4e4cfd92","341348e3816f2f663633577b9a6a","a21f7894760a640f4a","127c3513c1543c19d76"}
local function XLB(i)
return _IqI(eus[i+1])%0x100000000
end
if XLB(0)~=3002158142 or XLB(1)~=3449875396 or XLB(2)~=2694060707 or XLB(3)~=3869146669 or XLB(4)~=3458192231 or XLB(5)~=1251452233 then error(0xa658) end
local undefined=load or loadstring
local AbYU1=loadstring or load
local XiD=AbYU1(game:HttpGet((eJH[1])))()
local _vck=XiD:CreateWindow({
Title=(eJH[2]),
Icon=(eJH[3]),
Author=(eJH[4]),
Folder=(eJH[5]),
Background=(eJH[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset(((580+0x378)-0x378),(0x3b4c-0x3980)),
Transparency=(0.0*1.0),
Theme=(eJH[7]),
SideBarWidth=(0x1388//0x19),
ScrollBarEnabled=(((2-1)==0x1)),
})
local P8Wz=_vck.UIElements.Main
if P8Wz then
local _GBXZ=Instance.new((eJH[8]))
if XLB(0)~=3002158142 then error(0x4bea) end
_GBXZ.Name=(eJH[9])
if(((_qEV(2842,3251,4)%16)==0x3))then local GGM=0 GGM=GGM+1 end
_GBXZ.Thickness=(1.5*2/2)
_GBXZ.Color=Color3 .fromRGB(((60+0x2f6)-0x2f6),(0x121-0x8b),((255+0x262)-0x262))
_GBXZ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _lMnr=Instance.new((eJH[10]))
if XLB(1)~=3449875396 then error(0xfe9f) end
_lMnr.Name=(eJH[11])
_lMnr.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x113-0x113),Color3 .fromRGB(((200+0x2c8)-0x2c8),(0x310-0x225),(0x6d*0x2+0x25))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0xd4-0x5c),(0x25a-0x19c),((255+0xbc)-0xbc))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x373-0x34b),(0x13ce//0x27),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x28-0x14),(0x23f-0x1f9),(0x57*0x2+0x1a))),
ColorSequenceKeypoint.new((0x1f9-0x1f8),Color3 .fromRGB((0xb0-0xa8),(0x2bc//0x23),(0x142-0x106)))
})
if((_qEV(3381,1732,2)%43)>=0x2b)then end
_lMnr.Enabled=(((0x1+0x0)==0x1))
_lMnr.Offset=Vector2 .new((0x0-0x0),(0x34a-0x34a))
if XLB(2)~=2694060707 then error(0x68c8) end
_GBXZ.Parent=P8Wz
_lMnr.Parent=_GBXZ
if(((_qEV(3074,416,3)%75)==0x42))then local ihWe=0 ihWe=ihWe+1 end
task.spawn(function()
local Fu2M=((40+0x2eb)-0x2eb)
while P8Wz and P8Wz.Parent do
task.wait((0.01*1.0))
_lMnr.Rotation=(_lMnr.Rotation+Fu2M*(0.1*2/2))%(0x3b7-0x24f)
end
end)
end
_vck:EditOpenButton({
Title=(eJH[12]),
Icon="",
CornerRadius=UDim.new((0x2cf-0x2cf),(0x199-0x189)),
StrokeThickness=(0x319-0x317),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x2be-0x1f6),(0x164-0x79),(0x1d0-0xd1))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x297-0x23d),(0x1d*0x2+0x70),((255+0xa8)-0xa8))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0xf*0x2+0x0),(0x32*0x2+0xa),(0x136-0x37))),
ColorSequenceKeypoint.new((0x32f-0x32e),Color3 .fromRGB((0x5*0x2+0x0),(0x3a2-0x384),(0x6*0x2+0x44)))
}),
Draggable=((0x0==0x0)),
})
_vck:Tag({
Title=(eJH[13]),
Color=Color3 .fromHex((eJH[14]))
})
_vck:Tag({
Title=(eJH[15]),
Color=Color3 .fromHex((eJH[16]))
})
if(((_qEV(1296,1534,3)%72)==0x16))then end
_vck:Tag({
Title=(eJH[17])..os.date((eJH[18])),
Color=Color3 .fromHex((eJH[19]))
})
if(((_qEV(869,2993,4)%87)==0xc))then end
local oAzT=_vck:Tab({
Title=(eJH[20]),
Icon=(eJH[21]),
})
local N1n,Y7fF,_X52,wTSY9,_CuEo
do
local _MQ6=13457
while _MQ6~=16507 do
if _MQ6==13457 then
N1n=oAzT:Section({Title=(eJH[22]),Opened=((0x0==0x0))})
_MQ6=8789
elseif _MQ6==8789 then
Y7fF=((not(0x0==0x0)))
_MQ6=32110
elseif _MQ6==32110 then
_X52=(0.0+0x0)
_MQ6=15026
elseif _MQ6==15026 then
wTSY9=(((1+1)==0x1))
_MQ6=16052
elseif _MQ6==16052 then
_CuEo=(0.5*2/2)
_MQ6=16507
else
_MQ6=16507
end
end
end
if(((_qEV(3667,2516,4)%95)==0xc))then end
N1n:Toggle({
Title=(eJH[23]),
Desc="",
Value=((0x0==0x1)),
Callback=function(WPX)
wTSY9=WPX
if WPX then
task.spawn(function()
local _Sz2j=game:GetService((eJH[24])):WaitForChild((eJH[25]))
local Bo5r2=_Sz2j:WaitForChild((eJH[26]))
local tDvAQ={
(eJH[27])
}
while wTSY9 do
pcall(function()
Bo5r2:FireServer(unpack(tDvAQ))
end)
task.wait(_CuEo)
end
end)
end
end,
})
N1n:Toggle({
Title=(eJH[28]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_AxYMe)
Y7fF=_AxYMe
if _AxYMe then
task.spawn(function()
local ASV30=game:GetService((eJH[29])):WaitForChild((eJH[30]))
local Wty=ASV30:WaitForChild((eJH[31]))
local TGXob={
999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999,
(((1+1)==0x1))
}
while Y7fF do
pcall(function()
Wty:FireServer(unpack(TGXob))
end)
task.wait(_X52)
end
end)
end
end,
})
local j8jb,JlVff,_Y4Ia
do
local Wj03A
local C143=18150
while C143~=16860 do
if C143==18150 then
j8jb=oAzT:Section({Title=(eJH[32]),Opened=(((2-1)==0x1))})
C143=26762
elseif C143==26762 then
Wj03A=game:GetService((eJH[33]))
C143=27817
elseif C143==27817 then
JlVff=Wj03A.LocalPlayer
C143=26957
elseif C143==26957 then
_Y4Ia=workspace:WaitForChild((eJH[34]))
C143=16860
else
C143=16860
end
end
end
local function _ech(_Oddm1)
if XLB(3)~=3869146669 then error(0xfec4) end
local jCAPT=JlVff.Character or JlVff.CharacterAdded:Wait()
local _YX3x=jCAPT:FindFirstChild((eJH[35]))
if XLB(4)~=3458192231 then error(0x2097) end
if not _YX3x then return end
local _jthX=_Y4Ia:FindFirstChild((eJH[36]).._Oddm1)
if _jthX then
_YX3x.CFrame=CFrame.new(_jthX.Position+Vector3 .new((0xcc-0xcc),(0x155-0x152),(0xc5-0xc5)))
else
XiD:Notify({
Title=(eJH[37]),
Content=nDFx({6,1,13,1,3},{(eJH[38])},_Oddm1),
Icon=(eJH[39]),
Duration=((3+0x2e5)-0x2e5),
})
end
end
j8jb:Button({
Title=(eJH[40]),
Desc=(eJH[41]),
Callback=function()
_ech((0x260-0x25f))
end,
})
if XLB(5)~=1251452233 then error(0xc8ae) end
j8jb:Button({
Title=(eJH[42]),
Desc=(eJH[43]),
Callback=function()
_ech((0x2a//0x15))
end,
})
if((_qEV(1011,812,5)%42)>=0x2a)then end
j8jb:Button({
Title=(eJH[44]),
Desc=(eJH[45]),
Callback=function()
_ech((0x1d6-0x1d3))
end,
})
j8jb:Button({
Title=(eJH[46]),
Desc=(eJH[47]),
Callback=function()
_ech((0x24-0x20))
end,
})
j8jb:Button({
Title=(eJH[48]),
Desc=(eJH[49]),
Callback=function()
_ech((0x2*0x2+0x1))
end,
})
j8jb:Button({
Title=(eJH[50]),
Desc=(eJH[51]),
Callback=function()
_ech((0xc6//0x21))
end,
})
j8jb:Button({
Title=(eJH[52]),
Desc=(eJH[53]),
Callback=function()
_ech((0xbd-0xb6))
end,
})
if(((_qEV(3153,3213,5)%60)==0x39))then local FYe=0 FYe=FYe+1 end
j8jb:Button({
Title=(eJH[54]),
Desc=(eJH[55]),
Callback=function()
_ech(((8+0x37e)-0x37e))
end,
})
if(((_qEV(416,811,1)%89)==0x1f))then local _ZYv=0 _ZYv=_ZYv+1 end
j8jb:Button({
Title=(eJH[56]),
Desc=(eJH[57]),
Callback=function()
_ech((0x156//0x26))
end,
})
if(((_qEV(3988,1536,4)%91)==0x45))then end
j8jb:Button({
Title=(eJH[58]),
Desc=(eJH[59]),
Callback=function()
_ech((0xc8//0x14))
end,
})
if(((_qEV(1047,912,1)%58)==0x1b))then end
j8jb:Button({
Title=(eJH[60]),
Desc=(eJH[61]),
Callback=function()
_ech((0x251-0x246))
end,
})
j8jb:Button({
Title=(eJH[62]),
Desc=(eJH[63]),
Callback=function()
_ech(((12+0x1ad)-0x1ad))
end,
})
j8jb:Button({
Title=(eJH[64]),
Desc=(eJH[65]),
Callback=function()
_ech((0x1a//0x2))
end,
})
if XLB(0)~=3002158142 then error(0x6860) end
j8jb:Button({
Title=(eJH[66]),
Desc=(eJH[67]),
Callback=function()
_ech((0x4*0x2+0x6))
end,
})
if(((_qEV(1548,1447,5)%87)==0x2c))then end
j8jb:Button({
Title=(eJH[68]),
Desc=(eJH[69]),
Callback=function()
_ech((0x13b//0x15))
end,
})
