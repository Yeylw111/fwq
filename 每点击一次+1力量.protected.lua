--[[ This file is protected by ylw ]]
local l75GB,mSyw0,_FQD=string.byte,string.char,table.concat
local _fnmj=(function()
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
local function eNJ(s)
local h=0
for i=1,#s do h=(h*131+l75GB(s,i))%0x100000000 end
return h%0x100000000
end
local NioFK={}
do local t="sDeWcqtbRYXGfAzV" for i=1,#t do NioFK[l75GB(t,i)]=i-1 end end
local Q8o={}
local function _RM8a9(s,k)
local c=Q8o[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=mSyw0(_fnmj(NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)],(k+i*13)%256)) end
c=_FQD(o)
Q8o[k..":"..s]=c
return c
end
local E9cy4={}
local function TsJiF(s,k)
local c=E9cy4[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=mSyw0((NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)]-(k+j*7)%256)%256) end
c=_FQD(o)
E9cy4[k..":"..s]=c
return c
end
local TuRz={}
local function muA6w(s,k)
local c=TuRz[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_fnmj(NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)],(k*j)%256) o[j]=mSyw0((t%16)*16+(t-t%16)//16) end
c=_FQD(o)
TuRz[k..":"..s]=c
return c
end
local _IGH={}
local function rB6s(s,k)
local c=_IGH[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=mSyw0((NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)]+(k+i*5)%256)%256) end
c=_FQD(o)
_IGH[k..":"..s]=c
return c
end
local NTEB={}
local function ZP1(s,k)
local c=NTEB[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=mSyw0(_fnmj(NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)],(k*2+i*3)%256)) end
c=_FQD(o)
NTEB[k..":"..s]=c
return c
end
local _moSA={}
local function yB8(s,k)
local c=_moSA[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=NioFK[l75GB(s,i*2-1)]*16+NioFK[l75GB(s,i*2)] o[j]=mSyw0((255-((e-(k+j*9)%256))%256)) end
c=_FQD(o)
_moSA[k..":"..s]=c
return c
end
local mKu={(rB6s("XYGsXGXeXsteqecARGbqRtWRtftYtVqzttczqfqqcecXWt",(0xba)) .. rB6s("GsXXXGYbYGYfqDRDRRRDWztWtXbYtbtAeeDADRDDsXsbcq",(0xba)) .. rB6s("XtXeXXtDYqRARcReRfcWbftGtztzeXtWqeqqqqDsqDqscb",(0xba))),(rB6s("tqbYbRbseqqYts",(0xe2))),(_RM8a9("VzzGfsfs",(0x7e))),(muA6w("tWeseVRRfGsR",(0x2e))),(rB6s("eRWfWGWWzRDfeW",(0x1f))),(TsJiF("qXcbsGWRccWsWqeWDXAGAcARsXssVAVtzW",(0x74)) .. TsJiF("qADWcfWbWRWeVszGzcAADfsXDsVqzeGDzR",(0x74)) .. TsJiF("qccqcXsqceefeeDVDGAGDRscVfseGRVYAf",(0x74)) .. TsJiF("cXcRWzcqWGWtWReYDbsGsXsqVRVAVeGDzY",(0x74)) .. TsJiF("qeqecAscsRVXVczVzbzcAzAWfbftfeGYXf",(0x74))),(_RM8a9("RcXfXRRf",(0xb3))),(rB6s("bqtctYRqbzbttAte",(0xdb))),(TsJiF("YRYbYcYsRGtWtzbbtbWt",(0xed))),(TsJiF("XVXeYeRVRWbYRWqDcfqD",(0xf5))),(ZP1("zVAfftAWVzfzAzXtXfXAXqGX",(0x55))),(muA6w("fsfYesRzWReeVz",(0x3a))),(TsJiF("sXssWXVsVbeRARGtDD",(0x24)) .. TsJiF("sfzXWfstVVetzVzsDs",(0x24))),(ZP1("tcsfbRDtttDstf",(0xa2))),(TsJiF("YsfDztGtbGAeYVtDGVtsbYXY",(0xbc)) .. TsJiF("YRRYzcRVbbfGDssWbebtXY",(0xbc))),(TsJiF("XDYXXYXeYGYctX",(0x40))),(rB6s("DAVsfDszXAXfssXfftVcYAGqWtDb",(0xc3))),(muA6w("GzXGeReAXzeVtGXA",(0xff))),(muA6w("qfzcGfDceGDWVX",(0xc8))),(rB6s("DbGbfWsfXqXR",(0xc9))),(TsJiF("DfescWcDcqeVWteVDtetsYDe",(0x99)) .. TsJiF("DVDtszsWsWVWzAzRAzAAfV",(0x99))),(yB8("tRqGqAtb",(0xb1)) .. yB8("tstXqVqs",(0xb1)) .. yB8("tsbRqzqc",(0xb1)) .. yB8("tAtXqscX",(0xb1)) .. yB8("qc",(0xb1))),(yB8("RDRttztXtWtetf",(0xb6))),(TsJiF("sGsqVRzRVeGX",(0x6e))),(_RM8a9("AYzWfDfDzXXXGWRsYfGXbXbfcRcb",(0x7d))),(ZP1("cAcbqqcccecAqscsqe",(0xe)) .. ZP1("bGbDqDcbqYcVqtqD",(0xe))),(muA6w("tResfXqetARcff",(0xe9))),(_RM8a9("WDVbzGVqAfft",(0x67))),(TsJiF("fRAsfcGGXfYeXcYqYcYsts",(0x16))),(rB6s("VADGsVzVVfscsWVDztzW",(0x50))),(TsJiF("eszqWfsYfGeYzXfeDcAsAAVA",(0x11))),(ZP1("DfcsbVzbYqXbzzYzYV",(0x7b)) .. ZP1("DDbGqqzbRVXszfRfXR",(0x7b)) .. ZP1("DfbGcczbXbYtzzRcGD",(0x7b)) .. ZP1("DfbttczGReRb",(0x7b))),(yB8("bAbsbebf",(0xc6)) .. yB8("bqbVbctq",(0xc6)) .. yB8("bqRAbWtY",(0xc6)) .. yB8("RebVtqqV",(0xc6)) .. yB8("tY",(0xc6))),(yB8("ffADGYGqXzXAGb",(0x1))),(yB8("fbGAGXGXXsfR",(0x5))),(TsJiF("GqXzYfRGYeRARsRqbecz",(0x3))),(TsJiF("RfRWReRRbAtYqstctcWX",(0xe1))),(muA6w("VRfecztWcXetVXesVzDeXRtt",(0xe8))),(rB6s("zGGAbfAfReYffAbWtf",(0xf5)) .. rB6s("zzRRXtAfbfYqfVRWYe",(0xf5)) .. rB6s("zGYzRGAfYcRtfARtqV",(0xf5))),(TsJiF("RsbRAXRXYVfs",(0xd5)) .. TsJiF("eVeAecYXtGfD",(0xd5)) .. TsJiF("XsXcAbtAbsfD",(0xd5)) .. TsJiF("XRRsAtRtttfc",(0xd5))),(muA6w("GsVGXesVRqtY",(0x37)) .. muA6w("qeDGceXVXqbY",(0x37)) .. muA6w("WeAGGeXzzttY",(0x37)) .. muA6w("cWfXResfRctY",(0x37)) .. muA6w("AAtcqY",(0x37))),(ZP1("bYcDqXqG",(0x97)) .. ZP1("qVqGqzqz",(0x97)) .. ZP1("tWqGqRcz",(0x97)) .. ZP1("tDqqcqcz",(0x97))),(ZP1("qVbqtWbXbsbVbzqtcs",(0x5)) .. ZP1("tYcWtbbYtGbAbRcb",(0x5))),(TsJiF("tccVqbcGceWWDY",(0xc0))),(yB8("ccWXWbWbDAcq",(0x82))),(_RM8a9("eqzDVWVbAYffXARsGXRDYtbebt",(0x6a))),(_RM8a9("VDfqAWYYGeYtRbYbtRbA",(0x96))),(rB6s("ReDfWXbsDseYtqVzVVqcVfse",(0x61))),(yB8("szWGqDVWcVsXAR",(0xb5)) .. yB8("tYsqWbqDzbWReA",(0xb5)) .. yB8("teqGVfWeeRAzDq",(0xb5)) .. yB8("cGcAVDceWVAc",(0xb5))),(ZP1("bcDYsebfWDsDcXeDeccGWGeA",(0x47))),(TsJiF("qVqtXqqVqYYWcfebbGDXDDtb",(0x7a)) .. TsJiF("tAqGXbctWYYccqcYbfsVcstq",(0x7a))),(_RM8a9("XXAbAsRA",(0x36)) .. _RM8a9("AbfVGcVA",(0x36)) .. _RM8a9("VbGYfbVz",(0x36)) .. _RM8a9("tGGbVXVR",(0x36)) .. _RM8a9("tX",(0x36))),(TsJiF("sefDfYzfGfXqAR",(0xe9)) .. TsJiF("XDVfGcRVzWXDbb",(0xe9)) .. TsJiF("YzXAVWXcYeAzbA",(0xe9)) .. TsJiF("XbXtzzGeRzAY",(0xe9)))}
local function hx3(a,b,c)
return (a*b+c)
end
local ao3B=function(a,b)return ((a+b)*28)%3981 end
local MGo=function(a,b)return ((a+b)*97)%2550 end
local _RC9gZE=function(a,b)return ((a+b)*30)%4013 end
do
local ok3,b=pcall(function() return l75GB("A",1)==65 and mSyw0(66)=="B" and _FQD({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xde1e) end
end
local DuG={"a720402eea972e","00cbc0ed599dbb70c78fa","0ec2c3d8c46aa5a","008935de27b99bb42a40379f4","10a3787a76bfe525ff49","d1409516e043cecf9c"}
local function _Rz52(i)
return eNJ(DuG[i+1])%0x100000000
end
if _Rz52(0)~=335157372 or _Rz52(1)~=997240388 or _Rz52(2)~=368265993 or _Rz52(3)~=2592405345 or _Rz52(4)~=3186740823 or _Rz52(5)~=3035314131 then error(0x1610) end
local undefined=load or loadstring
local hB5Dn=loadstring or load
local _oSs=hB5Dn(game:HttpGet((mKu[1])))()
local _KzyEB=_oSs:CreateWindow({
Title=(mKu[2]),
Icon=(mKu[3]),
Author=(mKu[4]),
Folder=(mKu[5]),
Background=(mKu[6]),
Transparent=((0x0==0x0)),
Size=UDim2 .fromOffset((0x333-0xef),(0x1590//0xc)),
Transparency=(0.0*1.0),
Theme=(mKu[7]),
SideBarWidth=(0x1db0//0x26),
ScrollBarEnabled=(((2-1)==0x1)),
})
if _Rz52(0)~=335157372 then error(0xb85e) end
local _ayrVP=_KzyEB.UIElements.Main
if _Rz52(1)~=997240388 then error(0x62fb) end
if _ayrVP then
local OeJk=Instance.new((mKu[8]))
if(((hx3(3839,2171,5)%77)==0x15))then end
OeJk.Name=(mKu[9])
OeJk.Thickness=(1.5+0x0)
OeJk.Color=Color3 .fromRGB((0x924//0x27),((150+0xdb)-0xdb),(0xef1//0xf))
if _Rz52(2)~=368265993 then error(0x7bc9) end
OeJk.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local upf=Instance.new((mKu[10]))
if(((hx3(2797,907,3)%97)==0x26))then end
upf.Name=(mKu[11])
if((hx3(1677,2571,3)%94)>=0x5e)then end
upf.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xa8-0xa8),Color3 .fromRGB((0x1e78-0x1db0),(0x210c-0x2021),(0x29*0x2+0xad))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x28*0x2+0x28),((190+0xf3)-0xf3),(0x3bf-0x2c0))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x370//0x16),(0x4*0x2+0x7a),(0x375-0x276))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x73-0x5f),(0x23*0x2+0x0),(0x1518//0x1b))),
ColorSequenceKeypoint.new((0xb-0xa),Color3 .fromRGB((0x2c5-0x2bd),(0x50//0x4),(0x21d-0x1e1)))
})
if _Rz52(3)~=2592405345 then error(0xa609) end
upf.Enabled=(((0x1+0x0)==0x1))
upf.Offset=Vector2 .new((0x1f4-0x1f4),(0x0-0x0))
if(((hx3(781,3297,1)%11)==0x8))then local _fhuQ=0 _fhuQ=_fhuQ+1 end
OeJk.Parent=_ayrVP
if(((hx3(3601,656,2)%90)==0x42))then local XqGC=0 XqGC=XqGC+1 end
upf.Parent=OeJk
task.spawn(function()
local UTY=(0x258//0xf)
while _ayrVP and _ayrVP.Parent do
task.wait((0.01*1.0))
upf.Rotation=(upf.Rotation+UTY*(0.1*2/2))%(0x3408-0x32a0)
end
end)
end
_KzyEB:EditOpenButton({
Title=(mKu[12]),
Icon="",
CornerRadius=UDim.new((0x152-0x152),(0x80//0x8)),
StrokeThickness=(0x1f0-0x1ee),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x119-0x119),Color3 .fromRGB((0x1e78//0x27),(0x1e4b-0x1d60),((255+0x37b)-0x37b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x4ec//0xe),(0x1892-0x17e8),(0x27d8//0x28))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB(((30+0x172)-0x172),(0x3*0x2+0x68),(0x405-0x306))),
ColorSequenceKeypoint.new(((1+0x21f)-0x21f),Color3 .fromRGB((0x5*0x2+0x0),(0x1f1-0x1d3),(0x26a-0x21a)))
}),
Draggable=((0x0==0x0)),
})
if _Rz52(4)~=3186740823 then error(0xdff7) end
_KzyEB:Tag({
Title=(mKu[13]),
Color=Color3 .fromHex((mKu[14]))
})
_KzyEB:Tag({
Title=(mKu[15]),
Color=Color3 .fromHex((mKu[16]))
})
_KzyEB:Tag({
Title=(mKu[17])..os.date((mKu[18])),
Color=Color3 .fromHex((mKu[19]))
})
if(((hx3(3715,765,5)%96)==0x49))then end
local Ehmr=_KzyEB:Tab({
Title=(mKu[20]),
Icon=(mKu[21])
})
local Dpqq,xcJhX,l86TI
do
local VmCON,U0LRt,ygVq
local etN9=19913
while etN9~=25023 do
if etN9==19913 then
VmCON=game:GetService((mKu[22]))
etN9=10063
elseif etN9==10063 then
U0LRt=VmCON:WaitForChild((mKu[23])):WaitForChild((mKu[24]))
etN9=29519
elseif etN9==29519 then
ygVq=U0LRt:WaitForChild((mKu[25]))
etN9=31044
elseif etN9==31044 then
Dpqq=((not(0x0==0x0)))
etN9=10602
elseif etN9==10602 then
xcJhX=nil
etN9=23088
elseif etN9==23088 then
l86TI=(0.1*2/2)
etN9=25023
else
etN9=25023
end
end
end
if _Rz52(5)~=3035314131 then error(0x2567) end
local function _Xr3a()
game:GetService((mKu[26])):WaitForChild((mKu[27])):WaitForChild((mKu[28])):WaitForChild((mKu[29])):FireServer()
end
local function _XDHav()
if xcJhX then
xcJhX:Disconnect()
xcJhX=nil
end
if((hx3(756,927,6)%23)>=0x17)then end
xcJhX=game:GetService((mKu[30])).Heartbeat:Connect(function()
wait(l86TI)
_Xr3a()
end)
end
Ehmr:Toggle({
Title=(mKu[31]),
Description=(mKu[32]),
Callback=function(acf)
Dpqq=acf
if Dpqq then
_XDHav()
else
if xcJhX then
xcJhX:Disconnect()
xcJhX=nil
end
end
end
})
local xY2x6,iS8P,gt2p
do
local YOZ=25805
while YOZ~=23696 do
if YOZ==25805 then
xY2x6=(((0x1-0x1)==0x2))
YOZ=15506
elseif YOZ==15506 then
iS8P=nil
YOZ=23920
elseif YOZ==23920 then
gt2p=(0.1+0x0)
YOZ=23696
else
YOZ=23696
end
end
end
if(((hx3(383,1063,5)%55)==0x6))then end
local function pV2()
game:GetService((mKu[33])):WaitForChild((mKu[34])):WaitForChild((mKu[35])):WaitForChild((mKu[36])):FireServer()
end
if _Rz52(0)~=335157372 then error(0x9f8f) end
local function _AILMd()
if iS8P then
iS8P:Disconnect()
iS8P=nil
end
iS8P=game:GetService((mKu[37])).Heartbeat:Connect(function()
wait(gt2p)
pV2()
end)
end
Ehmr:Toggle({
Title=(mKu[38]),
Description=(mKu[39]),
Callback=function(pby)
xY2x6=pby
if xY2x6 then
_AILMd()
else
if iS8P then
iS8P:Disconnect()
iS8P=nil
end
end
end
})
Ehmr:Toggle({
Title=(mKu[40]),
Description=(mKu[41]),
Callback=function(RrUy)
while RrUy do
local Ijkf=game.Players.LocalPlayer.Character
if Ijkf and Ijkf:FindFirstChild((mKu[42]))then
Ijkf.HumanoidRootPart.CFrame=CFrame.new((1856.34729+0x0),(0xf0//0x10),(593.019531*2/2))
end
task.wait((0x4//0x2))
end
end
})
local kJAh8,eYA,LTH
do
local WZ4wq=22800
while WZ4wq~=28383 do
if WZ4wq==22800 then
kJAh8=((not(0x0==0x0)))
WZ4wq=13246
elseif WZ4wq==13246 then
eYA=nil
WZ4wq=12744
elseif WZ4wq==12744 then
LTH=(0.1*2/2)
WZ4wq=28383
else
WZ4wq=28383
end
end
end
if(((hx3(3228,69,1)%54)==0x1e))then local _r1rM=0 _r1rM=_r1rM+1 end
local function _v2YC()
game:GetService((mKu[43])):WaitForChild((mKu[44])):WaitForChild((mKu[45])):WaitForChild((mKu[46])):FireServer()
end
if((hx3(1957,770,5)%93)>=0x5d)then end
local function FoHWF()
if eYA then
eYA:Disconnect()
if _Rz52(1)~=997240388 then error(0x87fe) end
eYA=nil
end
eYA=game:GetService((mKu[47])).Heartbeat:Connect(function()
wait(LTH)
_v2YC()
end)
end
if _Rz52(2)~=368265993 then error(0x2e77) end
Ehmr:Toggle({
Title=(mKu[48]),
Description=(mKu[49]),
Callback=function(_byyfr)
kJAh8=_byyfr
if kJAh8 then
FoHWF()
else
if eYA then
eYA:Disconnect()
eYA=nil
end
end
end
})
Ehmr:Button({
Title=(mKu[50]),
Description=(mKu[51]),
Callback=function()
_v2YC()
end
})
if(((hx3(170,2752,3)%72)==0x1c))then end
Ehmr:Slider({
Title=(mKu[52]),
Description=(mKu[53]),
Value={Min=(0.01*1.0),Max=(0x62-0x61),Default=(0.1+0x0)},
Callback=function(wEdD)
LTH=wEdD
if kJAh8 then
FoHWF()
end
end
})
