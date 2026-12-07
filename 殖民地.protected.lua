--[[ This file is protected by ylw ]]
local _o7sQT,rKe,_HuCf=string.byte,string.char,table.concat
local mgi=(function()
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
local function hJ0(s)
local h=0
for i=1,#s do h=(h*131+_o7sQT(s,i))%0x100000000 end
return h%0x100000000
end
local VtNKV={}
do local t="tbcARXGeVzsDqWYf" for i=1,#t do VtNKV[_o7sQT(t,i)]=i-1 end end
local _CoGpT={}
local function _Z8Bm(s,k)
local c=_CoGpT[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rKe(mgi(VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)],(k+i*13)%256)) end
c=_HuCf(o)
_CoGpT[k..":"..s]=c
return c
end
local XisYh={}
local function u0Y3(s,k)
local c=XisYh[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=rKe((VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)]-(k+j*7)%256)%256) end
c=_HuCf(o)
XisYh[k..":"..s]=c
return c
end
local TtvFl={}
local function Czqs(s,k)
local c=TtvFl[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=mgi(VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)],(k*j)%256) o[j]=rKe((t%16)*16+(t-t%16)//16) end
c=_HuCf(o)
TtvFl[k..":"..s]=c
return c
end
local Jy6y={}
local function x94(s,k)
local c=Jy6y[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rKe((VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)]+(k+i*5)%256)%256) end
c=_HuCf(o)
Jy6y[k..":"..s]=c
return c
end
local Bo9={}
local function Myw(s,k)
local c=Bo9[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rKe(mgi(VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)],(k*2+i*3)%256)) end
c=_HuCf(o)
Bo9[k..":"..s]=c
return c
end
local lqU={}
local function CR9Qj(s,k)
local c=lqU[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=VtNKV[_o7sQT(s,i*2-1)]*16+VtNKV[_o7sQT(s,i*2)] o[j]=rKe((255-((e-(k+j*9)%256))%256)) end
c=_HuCf(o)
lqU[k..":"..s]=c
return c
end
local _yQ5mW={(Myw("tfbYbzttttRqXGXAtWYAfcsGYqYeYXfqYcfV",(0x32)) .. Myw("bcbztVtcbtbzbetVbsYqfbsGYVYbfqDDqYff",(0x32)) .. Myw("bYtGbsRbRcReXGXbXtftYtYYfVsbfzfbfGfY",(0x32)) .. Myw("bRRXttbbbsbVXGbbbYYDYDsGfffGYX",(0x32))),(CR9Qj("qzqqfqsWsbzqsq",(0xf0))),(CR9Qj("GbGXRYRA",(0xb0))),(Myw("cDAXGfcDAzcf",(0xa3))),(x94("tAbebGtYqAfefY",(0x44))),(x94("bRbDbGtWtDqWDWDVYDYVYYWWYXqWzRqRqDqRVbsGsWDqssDtGXGtXDXRVs",(0x4f)) .. x94("bXtVbbqqtsfRtXDVfGYRYtYVzfWAqDqcqtqsVbDsszsqsqGVzWzqVDVqVX",(0x4f)) .. x94("tDtDbbbRtGfffWYsYVWYsDsqszsbzGzGzXVfVGVceDeXeeGesRzWzb",(0x4f))),(Myw("XfefXARf",(0xc))),(Czqs("XGWGAGteqeWXWRfX",(0xa0))),(Myw("DbzsVqzzsqeGeeGeGtGD",(0x78))),(CR9Qj("cqczczbqbVbcfVbstffs",(0x47))),(Czqs("seXYqGfYtGtYWeDqfGcfzGtq",(0x28))),(Czqs("WRtbsRWYXqVscs",(0xee))),(u0Y3("YWYAbWWAWstDDDzzfR",(0x7)) .. u0Y3("YfqWbfYzYctzWcqAfA",(0x7))),(Czqs("tffqVeeRbfYqfG",(0xc4))),(u0Y3("VXGssqXbGzzVRbXcVA",(0x96))),(u0Y3("sAzqsDsRzWzGGq",(0x42))),(_Z8Bm("bzDRVXqGDzDtsqqtWczVYzAfscVX",(0xef))),(u0Y3("fWDeDVfbscsAqVVW",(0x61))),(x94("fetetbtVtXttfV",(0x27))),(x94("ztXfXWVXAYbReAbAcAGefWAc",(0x4f))),(x94("sbsAsRzWVs",(0xc2))),(Czqs("WGceVAtXsAsRVbVAYzcYzftsWDqsff",(0x61))),(_Z8Bm("DcDczcVszfeA",(0xb9))),(x94("efbzAeGW",(0x64)) .. x94("cbAseXAf",(0x64)) .. x94("RsesRqtf",(0x64)) .. x94("eDRstWGW",(0x64)) .. x94("ADAD",(0x64))),(CR9Qj("RDAfAcARAY",(0x88)) .. CR9Qj("XtRGcYAVcW",(0x88)) .. CR9Qj("XAAzAAcXAW",(0x88)) .. CR9Qj("ARcz",(0x88))),(Czqs("YDWVReWcVADYYW",(0x63)) .. Czqs("zqtqfRsXDeDWYD",(0x63)) .. Czqs("AffVebqeGAzVsD",(0x63))),(u0Y3("AWAXcbcYtfbAft",(0x99))),(Czqs("AztYYRXsVc",(0x56))),(u0Y3("AVVcRcbYGWcztRXVbGYqRG",(0x57)) .. u0Y3("VzccbGeectcYXfcDcXRstc",(0x57)) .. u0Y3("RqReefRAcqGGAbfDXbfbft",(0x57))),(CR9Qj("tWtXtzYqfDYefs",(0x42))),(Czqs("bXDetVtDRqcfzbeAse",(0x92))),(_Z8Bm("tVGqDtfAstVXWY",(0xe0)) .. _Z8Bm("eRXcYfzAVDqDDb",(0xe0)) .. _Z8Bm("RXbfDDzRqGsfzt",(0xe0))),(CR9Qj("qbqzsWsXYfzVVYVXeYqcGtGY",(0xc8))),(u0Y3("RzRbcWAsbDbffq",(0xa5))),(CR9Qj("DRXtVczqAc",(0x12)) .. CR9Qj("XzzssRAYec",(0x12)) .. CR9Qj("VDzGRXGzXf",(0x12)) .. CR9Qj("eVefAX",(0x12))),(x94("qWWDYbWVWtqX",(0x80)) .. x94("WqYsWGWtDsWG",(0x80)) .. x94("YsYVWcWAqq",(0x80))),(u0Y3("eesRsGstzYzG",(0x1c))),(x94("XqfGbRRsYstAAqWqYecqqW",(0x87)) .. x94("bAXRcAbWRXtVYYAzqqqq",(0x87))),(CR9Qj("VGVteteRXYXzRWRG",(0xb1))),(CR9Qj("esXqtXcfRVYWccAeWAtXbfDX",(0x95))),(x94("zAcWRDVbcbAseAbRbzGRtetq",(0x50))),(u0Y3("WVWRqWsD",(0x50))),(x94("YAfeYqYfYtfcWs",(0x68))),(CR9Qj("cYccbzcD",(0x77))),(_Z8Bm("DVzqGbGReWXbXA",(0xdb))),(x94("tqWfDYtczRztYfVWDtYtzX",(0xd3)) .. x94("YctVDsqzfssGVDYWDYDR",(0xd3))),(Myw("bXGbXzbsGsVYYWzVsYYDVWsR",(0xf8))),(_Z8Bm("qRDcVRsffzYV",(0x16)) .. _Z8Bm("qeVVDWsqfDqX",(0x16)) .. _Z8Bm("qGstDAscfVWA",(0x16)) .. _Z8Bm("qeVqzWsAWeYX",(0x16)) .. _Z8Bm("qDVfDssfWzWf",(0x16))),(x94("sfDWqADsDc",(0x9e)) .. x94("qtDzqeDAsW",(0x9e)) .. x94("Dtqqqcqtss",(0x9e)) .. x94("qRDW",(0x9e))),(x94("eRtGbtGRbY",(0x70)) .. x94("bbGqtbcGXY",(0x70)) .. x94("bRcfGeAbcb",(0x70)) .. x94("ebRAcf",(0x70))),(Myw("AYbzbWbzbA",(0x38))),(_Z8Bm("RGeVecReXscsAAcWtVAYfAfs",(0xf7))),(u0Y3("ARAztRbscbtzbtfqfffVYYqt",(0x77))),(_Z8Bm("WbfeYeWVfXseDbVXVb",(0x78))),(CR9Qj("GXGAXDReGt",(0xa5))),(Myw("qbYfYXYtYWfWfRYsffWzWRqW",(0x40))),(Czqs("XYDXVVXtbeXqzcXVXYeRXsqc",(0xe6))),(u0Y3("zqVYVReqGtVbeYGRRq",(0xf1))),(u0Y3("YffRDfWXWqqRqDDeDsDAszeD",(0x32))),(Czqs("eXVcfbtYzW",(0x3)) .. Czqs("XbteqtXVGD",(0x3)) .. Czqs("sXtRGeYWDs",(0x3)) .. Czqs("zAzYeW",(0x3))),(CR9Qj("fsfVftWqfX",(0x3a))),(x94("ttccctbDtqbRtbtWfsWVtbft",(0x3d))),(_Z8Bm("fYstDsVfzczcGDGXRteGRDcc",(0xaf))),(_Z8Bm("bDAzbbtcqffbffqfWD",(0x42))),(Czqs("DAzcXXzRGX",(0xb1))),(Czqs("ssstqGcDtffXGVefWctzbqGb",(0x45))),(CR9Qj("DssXqssRVWzXeYVcGfGGGteY",(0xb8))),(CR9Qj("fDfzfAYDfeqGDzqAqD",(0x17))),(CR9Qj("AWcVRWcebtbVtbtXfcYzYAtb",(0x3b))),(CR9Qj("zeYqYeeY",(0x5b)) .. CR9Qj("fcVWDWWX",(0x5b)) .. CR9Qj("qsWsVeYt",(0x5b)) .. CR9Qj("zGfcDqeD",(0x5b)) .. CR9Qj("YsWz",(0x5b))),(u0Y3("Wc",(0xaa))),(x94("eRcGtRGXtccAXXftYfRVYstGes",(0x6d)) .. x94("eRbRRAGecfcqXetDfARGYRWeeD",(0x6d))),(x94("YAtDfYYWfXfbYGWq",(0x60))),(_Z8Bm("qzfDfGqzWDsWsGDV",(0x74))),(x94("AtYcqtcbYAYq",(0xb1)) .. x94("cfqsYVcRDzWz",(0xb1)) .. x94("eccDqDfsbYYG",(0xb1)) .. x94("tbcqYtqVbDDz",(0xb1)) .. x94("qsGY",(0xb1))),(u0Y3("VteYeWeXGbGGGeAA",(0xe4))),(Myw("sWzWVGVfzfzDzYzY",(0x71)))}
local function cSMp(a,b,c)
return (a*b+c)
end
local oWvY=function(a,b)return ((a+b)*74)%1512 end
local bF3J=function(a,b)return ((a+b)*52)%3227 end
local _QYq=function(a,b)return (a*93+b)%3435 end
do
local ok3,b=pcall(function() return _o7sQT("A",1)==65 and rKe(66)=="B" and _HuCf({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc10d) end
end
local Oi7={"65b7e4dac271a96837e6bd54","2f9070a24709242812f252808ec","55fe84ba00d1f7","1c488f1f59c8c69431afbe8e2b"}
local function _x6U(i)
return hJ0(Oi7[i+1])%0x100000000
end
if _x6U(0)~=639632501 or _x6U(1)~=618315943 or _x6U(2)~=2163608316 or _x6U(3)~=2988943043 then error(0x9f58) end
local undefined=load or loadstring
local Gz2fN=loadstring or load
local _L2O=Gz2fN(game:HttpGet((_yQ5mW[1])))()
local Xw3=_L2O:CreateWindow({
Title=(_yQ5mW[2]),
Icon=(_yQ5mW[3]),
Author=(_yQ5mW[4]),
Folder=(_yQ5mW[5]),
Background=(_yQ5mW[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0x38a4-0x3660),((460+0xfa)-0xfa)),
Transparency=(0.0*2/2),
Theme=(_yQ5mW[7]),
SideBarWidth=((200+0x184)-0x184),
ScrollBarEnabled=((1<2)),
})
local _bWy=Xw3 .UIElements.Main
if _bWy then
local _JfOr=Instance.new((_yQ5mW[8]))
if(((cSMp(3297,3977,6)%59)==0x2f))then local sbBH=0 sbBH=sbBH+1 end
_JfOr.Name=(_yQ5mW[9])
_JfOr.Thickness=(1.5*1.0)
_JfOr.Color=Color3 .fromRGB((0x1b8-0x17c),(0xbb8//0x14),(0x1d3-0xd4))
_JfOr.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _TmLnA=Instance.new((_yQ5mW[10]))
_TmLnA.Name=(_yQ5mW[11])
if _x6U(0)~=639632501 then error(0x568d) end
_TmLnA.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x68-0x68),Color3 .fromRGB(((200+0x1c7)-0x1c7),(0x2ae-0x1c3),((255+0xaf)-0xaf))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x258-0x1e0),(0x21c-0x15e),((255+0x2ac)-0x2ac))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x352-0x32a),(0xb2c-0xaaa),(0x1be4//0x1c))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB(((20+0xf9)-0xf9),(0x1c9-0x183),((200+0x34f)-0x34f))),
ColorSequenceKeypoint.new((0x32-0x31),Color3 .fromRGB((0x14c-0x144),(0xbe-0xaa),(0x618-0x5dc)))
})
if((cSMp(827,2501,6)%12)>=0xc)then end
_TmLnA.Enabled=(((0x1+0x0)==0x1))
if(((cSMp(2486,230,6)%40)==0x5))then end
_TmLnA.Offset=Vector2 .new((0x0-0x0),(0x1a6-0x1a6))
if(((cSMp(1423,3783,4)%76)==0x21))then local _TMhU=0 _TMhU=_TMhU+1 end
_JfOr.Parent=_bWy
if _x6U(1)~=618315943 then error(0x7c42) end
_TmLnA.Parent=_JfOr
if(((cSMp(2725,645,3)%49)==0xc))then end
task.spawn(function()
local CMME=(0x123-0xfb)
while _bWy and _bWy.Parent do
task.wait((0.01*2/2))
_TmLnA.Rotation=(_TmLnA.Rotation+CMME*(0.1+0x0))%(0x4a0-0x338)
end
end)
end
Xw3:EditOpenButton({
Title=(_yQ5mW[12]),
Icon="",
CornerRadius=UDim.new((0x239-0x239),(0x160-0x150)),
StrokeThickness=(0x13e-0x13c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x9a-0x9a),Color3 .fromRGB((0x41*0x2+0x46),(0x1b8a-0x1a9f),(0x1b5-0xb6))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x1f*0x2+0x1c),((170+0x50)-0x50),(0xa*0x2+0xeb))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x113-0xf5),(0x2c*0x2+0x16),(0x4c*0x2+0x67))),
ColorSequenceKeypoint.new((0x371-0x370),Color3 .fromRGB((0xfa//0x19),(0xd7-0xb9),(0xc30-0xbe0)))
}),
Draggable=((0x0==0x0)),
})
if(((cSMp(1176,96,4)%80)==0x5))then local _prf=0 _prf=_prf+1 end
Xw3:Tag({
Title=(_yQ5mW[13]),
Color=Color3 .fromHex((_yQ5mW[14]))
})
if _x6U(2)~=2163608316 then error(0xf11b) end
Xw3:Tag({
Title=(_yQ5mW[15]),
Color=Color3 .fromHex((_yQ5mW[16]))
})
if _x6U(3)~=2988943043 then error(0x5d7d) end
Xw3:Tag({
Title=(_yQ5mW[17])..os.date((_yQ5mW[18])),
Color=Color3 .fromHex((_yQ5mW[19]))
})
local _FFba=(0xb4//0x12)
if(((cSMp(914,1615,2)%50)==0x22))then local gX57=0 gX57=gX57+1 end
local function NVUn(_PIYfc)
if(((cSMp(1558,3525,1)%94)==0x40))then end
local _UfLw={[(0xee-0xed)]=_PIYfc.Humanoid,[((2+0x1ed)-0x1ed)]=((2<1))}
if _x6U(0)~=639632501 then error(0x8872) end
game.Players.LocalPlayer.Character.Machete.doDamage:FireServer(unpack(_UfLw))
end
local J0V,_bfTm,o05R1,_yvYf
do
local nMzU=19422
while nMzU~=25446 do
if nMzU==19422 then
J0V=Xw3:Tab({Title=(_yQ5mW[20]),Icon=(_yQ5mW[21])})
nMzU=11202
elseif nMzU==11202 then
_bfTm=Xw3:Tab({Title=(_yQ5mW[22]),Icon=(_yQ5mW[23])})
nMzU=22932
elseif nMzU==22932 then
o05R1={}
nMzU=12159
elseif nMzU==12159 then
_yvYf={}
nMzU=25446
else
nMzU=25446
end
end
end
if(((cSMp(2117,238,1)%75)==0x35))then local Q0K=0 Q0K=Q0K+1 end
J0V:Toggle({
Title=(_yQ5mW[24]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(MeMV)
o05R1 .SkipDay=MeMV
spawn(function()
while o05R1 .SkipDay do
task.wait()
pcall(function()
game:GetService((_yQ5mW[25])).Events.SkipDay:FireServer()
end)
end
end)
end
})
J0V:Toggle({
Title=(_yQ5mW[26]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_eV27T)
o05R1 .AutoMoney=_eV27T
spawn(function()
while o05R1 .AutoMoney do
task.wait()
pcall(function()
game:GetService((_yQ5mW[27])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((_yQ5mW[28]))
end)
end
end)
end
})
J0V:Toggle({
Title=(_yQ5mW[29]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(E6A)
o05R1 .AutoSurvivors=E6A
spawn(function()
while o05R1 .AutoSurvivors do
task.wait()
pcall(function()
game:GetService((_yQ5mW[30])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((_yQ5mW[31]))
end)
end
end)
end
})
if(((cSMp(415,768,5)%13)==0x8))then end
J0V:Toggle({
Title=(_yQ5mW[32]),
Desc=(_yQ5mW[33]),
Value=((0x0==0x1)),
Callback=function(Cp0hi)
o05R1 .AutoFire=Cp0hi
spawn(function()
while o05R1 .AutoFire do
task.wait()
pcall(function()
game:GetService((_yQ5mW[34])).LocalPlayer.Character.Flamethrower.Remotes.Fire:InvokeServer()
end)
end
end)
end
})
if(((cSMp(645,1783,2)%44)==0x19))then end
J0V:Toggle({
Title=(_yQ5mW[35]),
Desc="",
Value=((2<1)),
Callback=function(_SDk)
o05R1 .AutoCreate=_SDk
spawn(function()
while o05R1 .AutoCreate do
task.wait()
pcall(function()
local _NU8Q=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((_yQ5mW[36])).Events.CreateItem:FireServer((_yQ5mW[37]),CFrame.new(_NU8Q)*CFrame.Angles(-((0+0x223)-0x223),(0x155-0x155),-(0x22c-0x22c)),(0.5*1.0))
end)
end
end)
end
})
J0V:Toggle({
Title=(_yQ5mW[38]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(WW0Zv)
o05R1 .AutoPotup=WW0Zv
spawn(function()
while o05R1 .AutoPotup do
task.wait()
pcall(function()
for _TNLq,_krdU in next,workspace.Humans:GetChildren()do
if _krdU.Name==(_yQ5mW[39])then
game.Players.LocalPlayer:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position+Vector3 .new((0x130-0x130),(0x106-0x106),-(0x14//0xa)))
fireproximityprompt(_krdU.Head.popUp.ProximityPrompt)
end
end
end)
end
end)
end
})
J0V:Toggle({
Title=(_yQ5mW[40]),
Desc="",
Value=((2<1)),
Callback=function(UcPpF)
o05R1 .AutoCollection=UcPpF
spawn(function()
while o05R1 .AutoCollection do
task.wait()
pcall(function()
local MSSc=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
for _Wc4a,kcX in next,workspace.Items:GetChildren()do
kcX:PivotTo(CFrame.new(MSSc))
end
end)
end
end)
end
})
if _x6U(1)~=618315943 then error(0x5155) end
J0V:Toggle({
Title=(_yQ5mW[41]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_LsI)
o05R1 .AutoHit=_LsI
spawn(function()
while o05R1 .AutoHit do
task.wait()
pcall(function()
for _ntwW,Ri4 in ipairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if Ri4:IsA((_yQ5mW[42]))and Ri4 .Name==(_yQ5mW[43])then
Ri4 .Parent=game.Players.LocalPlayer.Character
wait()
Ri4:Activate()
end
end
for jtgF,VED9 in ipairs(game.Players.LocalPlayer.Character:GetChildren())do
if VED9:IsA((_yQ5mW[44]))and VED9 .Name==(_yQ5mW[45])then
VED9:Activate()
end
end
end)
end
end)
end
})
if(((cSMp(2386,464,3)%23)==0x0))then end
J0V:Button({
Title=(_yQ5mW[46]),
Desc="",
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Base.roof.CFrame
end
})
J0V:Button({
Title=(_yQ5mW[47]),
Desc=(_yQ5mW[48]),
Callback=function()
local L80v=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((_yQ5mW[49])).Events.PlaceBase:FireServer(L80v.X,L80v.Y,L80v.Z+(0x276//0x9))
end
})
_bfTm:Toggle({
Title=(_yQ5mW[50]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(BJCyj)
o05R1 .MonsterWaveESP=BJCyj
if BJCyj then
for T8vF,Itmz in ipairs(workspace.WaveZombies:GetChildren())do
if Itmz:IsA((_yQ5mW[51]))and not Itmz:FindFirstChild((_yQ5mW[52]))then
local C0em=Instance.new((_yQ5mW[53]))
C0em.Parent=Itmz
C0em.Adornee=Itmz
C0em.Size=UDim2 .new(((0+0x70)-0x70),(0x160-0x14c),(0x8-0x8),(0x279-0x265))
C0em.StudsOffset=Vector3 .new((0x0-0x0),(0x42//0x16),(0x0-0x0))
C0em.AlwaysOnTop=((not(0x1==0x0)))
local VYO=Instance.new((_yQ5mW[54]))
VYO.Parent=C0em
VYO.Size=UDim2 .new((0x316-0x315),(0x1b4-0x1b4),(0x48-0x47),(0x29-0x29))
VYO.BackgroundTransparency=(0x95-0x94)
VYO.Text=Itmz.Name
VYO.TextColor3=Color3 .new((0x1d-0x1c),(0x0-0x0),(0x0-0x0))
VYO.TextStrokeTransparency=(0.5*1.0)
VYO.TextScaled=((0x0==0x0))
end
end
_yvYf.MonsterWaveESP=workspace.WaveZombies.ChildAdded:Connect(function(Bhu)
if Bhu:IsA((_yQ5mW[55]))and o05R1 .MonsterWaveESP then
task.wait()
if not Bhu:FindFirstChild((_yQ5mW[56]))then
local nbImj=Instance.new((_yQ5mW[57]))
nbImj.Parent=Bhu
nbImj.Adornee=Bhu
nbImj.Size=UDim2 .new(((0+0x241)-0x241),(0x140//0x10),(0x37c-0x37c),(0x309-0x2f5))
nbImj.StudsOffset=Vector3 .new((0x0-0x0),((3+0x34d)-0x34d),(0x126-0x126))
nbImj.AlwaysOnTop=(((2-1)==0x1))
local IXkFm=Instance.new((_yQ5mW[58]))
IXkFm.Parent=nbImj
IXkFm.Size=UDim2 .new(((1+0x289)-0x289),(0x206-0x206),(0x27-0x26),(0x1fc-0x1fc))
IXkFm.BackgroundTransparency=(0x66-0x65)
IXkFm.Text=Bhu.Name
IXkFm.TextColor3=Color3 .new((0x2dc-0x2db),(0x0-0x0),(0xd8-0xd8))
IXkFm.TextStrokeTransparency=(0.5*2/2)
IXkFm.TextScaled=(((2-1)==0x1))
end
end
end)
else
if _yvYf.MonsterWaveESP then
_yvYf.MonsterWaveESP:Disconnect()
_yvYf.MonsterWaveESP=nil
end
for Up6g,Al4 in ipairs(workspace.WaveZombies:GetChildren())do
if Al4:FindFirstChild((_yQ5mW[59]))then
Al4 .BillboardGui:Destroy()
end
end
end
end
})
if _x6U(2)~=2163608316 then error(0x1a1f) end
_bfTm:Toggle({
Title=(_yQ5mW[60]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(CHU)
o05R1 .MapMonsterESP=CHU
if CHU then
for A1i,D7ao1 in ipairs(workspace.MapZombies:GetChildren())do
if D7ao1:IsA((_yQ5mW[61]))and not D7ao1:FindFirstChild((_yQ5mW[62]))then
local _uIGdv=Instance.new((_yQ5mW[63]))
_uIGdv.Parent=D7ao1
_uIGdv.Adornee=D7ao1
_uIGdv.Size=UDim2 .new((0x195-0x195),(0x64-0x50),(0x14d-0x14d),(0x381-0x36d))
_uIGdv.StudsOffset=Vector3 .new((0x0-0x0),(0x34a-0x347),(0x0-0x0))
_uIGdv.AlwaysOnTop=((not(0x1==0x0)))
local ZKa=Instance.new((_yQ5mW[64]))
ZKa.Parent=_uIGdv
ZKa.Size=UDim2 .new((0x1c8-0x1c7),(0x146-0x146),(0x22f-0x22e),(0x1b0-0x1b0))
ZKa.BackgroundTransparency=(0x381-0x380)
ZKa.Text=D7ao1 .Name
ZKa.TextColor3=Color3 .new((0x249-0x248),(0x0-0x0),(0x1ec-0x1ec))
ZKa.TextStrokeTransparency=(0.5*2/2)
ZKa.TextScaled=((0x0==0x0))
end
end
_yvYf.MapMonsterESP=workspace.MapZombies.ChildAdded:Connect(function(_v2Tt9)
if _v2Tt9:IsA((_yQ5mW[65]))and o05R1 .MapMonsterESP then
task.wait()
if not _v2Tt9:FindFirstChild((_yQ5mW[66]))then
local oTO=Instance.new((_yQ5mW[67]))
oTO.Parent=_v2Tt9
oTO.Adornee=_v2Tt9
oTO.Size=UDim2 .new((0x1b0-0x1b0),((20+0xcb)-0xcb),(0x127-0x127),(0xb4-0xa0))
oTO.StudsOffset=Vector3 .new(((0+0x341)-0x341),(0x2a//0xe),(0x0-0x0))
oTO.AlwaysOnTop=(((0x1+0x0)==0x1))
local xF0=Instance.new((_yQ5mW[68]))
xF0 .Parent=oTO
xF0 .Size=UDim2 .new((0x254-0x253),(0xa9-0xa9),(0x2d4-0x2d3),(0x0-0x0))
xF0 .BackgroundTransparency=(0xdc-0xdb)
xF0 .Text=_v2Tt9 .Name
xF0 .TextColor3=Color3 .new((0x21-0x20),(0x2c6-0x2c6),(0x0-0x0))
xF0 .TextStrokeTransparency=(0.5+0x0)
xF0 .TextScaled=((not(0x1==0x0)))
end
end
end)
else
if _yvYf.MapMonsterESP then
_yvYf.MapMonsterESP:Disconnect()
_yvYf.MapMonsterESP=nil
end
for p47,Ijx in ipairs(workspace.MapZombies:GetChildren())do
if Ijx:FindFirstChild((_yQ5mW[69]))then
Ijx.BillboardGui:Destroy()
end
end
end
end
})
_bfTm:Slider({
Title=(_yQ5mW[70]),
Desc=(_yQ5mW[71]),
Value={Min=(0x1c4-0x1c4),Max=(0x15a-0x128),Default=(0x7f-0x75)},
Callback=function(_YkJ)
_FFba=_YkJ
end
})
_bfTm:Toggle({
Title=(_yQ5mW[72]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(jeojK)
o05R1 .KillAura=jeojK
spawn(function()
while o05R1 .KillAura do
task.wait()
pcall(function()
local ab5M=game.Players.LocalPlayer.Character
if ab5M then
for FVH0f,fLsiz in pairs(workspace.WaveZombies:GetChildren())do
if fLsiz:FindFirstChild((_yQ5mW[73]))and fLsiz.Humanoid.Health>(0x127-0x127)then
local ycew7=(fLsiz.HumanoidRootPart.Position-ab5M.HumanoidRootPart.Position).Magnitude
if ycew7<_FFba then
NVUn(fLsiz)
end
end
end
for nGVWg,nYvF3 in pairs(workspace.MapZombies:GetChildren())do
if nYvF3:FindFirstChild((_yQ5mW[74]))and nYvF3 .Humanoid.Health>(0x2fb-0x2fb)then
local Kwfd=(nYvF3 .HumanoidRootPart.Position-ab5M.HumanoidRootPart.Position).Magnitude
if Kwfd<_FFba then
NVUn(nYvF3)
end
end
end
end
end)
end
end)
end
})
if(((cSMp(686,3462,5)%13)==0x4))then local wxy=0 wxy=wxy+1 end
_bfTm:Toggle({
Title=(_yQ5mW[75]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(w86)
o05R1 .KillAll=w86
spawn(function()
while o05R1 .KillAll do
task.wait()
pcall(function()
for _DEET7,WOkJ in pairs(workspace.WaveZombies:GetChildren())do
if WOkJ:FindFirstChild((_yQ5mW[76]))and WOkJ.Humanoid.Health>(0x150-0x150)then
NVUn(WOkJ)
end
end
for qYbr,Igs in pairs(workspace.MapZombies:GetChildren())do
if Igs:FindFirstChild((_yQ5mW[77]))and Igs.Humanoid.Health>(0x2ee-0x2ee)then
NVUn(Igs)
end
end
end)
end
end)
end
})
