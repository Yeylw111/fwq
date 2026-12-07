--[[ This file is protected by ylw ]]
local MfFM,JGS,_S7Vm0=string.byte,string.char,table.concat
local MET=(function()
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
local function qDk(s)
local h=0
for i=1,#s do h=(h*131+MfFM(s,i))%0x100000000 end
return h%0x100000000
end
local Tw3s3={}
do local t="tXWqRzbfAYVcGseD" for i=1,#t do Tw3s3[MfFM(t,i)]=i-1 end end
local _WcKC2={}
local function GcL(s,k)
local c=_WcKC2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=JGS(MET(Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)],(k+i*13)%256)) end
c=_S7Vm0(o)
_WcKC2[k..":"..s]=c
return c
end
local HXlX={}
local function _yHSmT(s,k)
local c=HXlX[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=JGS((Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)]-(k+j*7)%256)%256) end
c=_S7Vm0(o)
HXlX[k..":"..s]=c
return c
end
local D02xT={}
local function _EJ3NS(s,k)
local c=D02xT[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=MET(Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)],(k*j)%256) o[j]=JGS((t%16)*16+(t-t%16)//16) end
c=_S7Vm0(o)
D02xT[k..":"..s]=c
return c
end
local isryh={}
local function Mf6A(s,k)
local c=isryh[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=JGS((Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)]+(k+i*5)%256)%256) end
c=_S7Vm0(o)
isryh[k..":"..s]=c
return c
end
local RTmE9={}
local function _WGs(s,k)
local c=RTmE9[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=JGS(MET(Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)],(k*2+i*3)%256)) end
c=_S7Vm0(o)
RTmE9[k..":"..s]=c
return c
end
local SfwYD={}
local function QtD(s,k)
local c=SfwYD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=Tw3s3[MfFM(s,i*2-1)]*16+Tw3s3[MfFM(s,i*2)] o[j]=JGS((255-((e-(k+j*9)%256))%256)) end
c=_S7Vm0(o)
SfwYD[k..":"..s]=c
return c
end
local h9Uel={(GcL("RWRqqtWXWszXzfVVetDescYfVXcV",(0x1d)) .. GcL("zezDqXqqWcXAXsDfDXDtGWGsVqcs",(0x1d)) .. GcL("zeXYWfqeqqRRWXetecDqscAADfeW",(0x1d)) .. GcL("tzXVbcWqqctstcVVDVDVGsssczDG",(0x1d)) .. GcL("RfzbWsqDfXtbXYeGDGcXsAGXcW",(0x1d))),(GcL("fbWWqstfReWWes",(0x2d))),(_yHSmT("sDGcsWGs",(0x51))),(_EJ3NS("WzWYXcWczXRz",(0x63))),(_EJ3NS("WADYzAWeVtfWsb",(0x12))),(GcL("RfRAqsWbXtRVzWVzDtGsGzsbcecVGcYXYtbXqbfDzbqYWXWszbRzctVXDXGXsRVsetVeAAAXWGbWfARGRRbcqY",(0x22)) .. GcL("RVzsWsWzRGXsXGeqDYAcsAsqVVcDAtVsYcbqbeRAzDWDWGqeqARzcbcfVsYAAtDcDfeAsGGzqXWYqqzVzYWq",(0x22))),(GcL("XDtYtfeY",(0x4e))),(Mf6A("bqzWzffqbGbRzczt",(0xed))),(QtD("XttXDReAssDzsVGXGXeW",(0x1c))),(GcL("GRsfeGGVVRcbcbAYYffW",(0x84))),(GcL("DbVsccceVDAfbqbcfzRGzAqf",(0xa7))),(_WGs("VzAYAbYRszVXYe",(0xf3))),(QtD("fsbbWzbzfftG",(0xea)) .. QtD("bYbAWAzszfts",(0xea)) .. QtD("fbAAWbRGRqtG",(0xea))),(QtD("stcbceVRVGYWVG",(0xc7))),(_WGs("zGqAXczbRYfsWWbzfbqzfsRc",(0xd9))),(_EJ3NS("eGXzzYtteDsbec",(0xd9))),(QtD("qfXRYXVzRVfRAVqWAWfsXAbXWeDs",(0xda))),(_EJ3NS("zeWfttDYseqcsqDX",(0xa3))),(_yHSmT("qXWsWbXstVtReA",(0xbe))),(_EJ3NS("tXWGeVXYbVWtDfsWGbqGWGAG",(0x12))),(_WGs("zzzzzXqR",(0x9a))),(GcL("XzAscsGXccYbVestsWYcDAXsfGXeqW",(0xf0))),(_yHSmT("DAeYezsX",(0x68))),(GcL("qsXctAfzbWbDzG",(0x11))),(GcL("qVXcezeADcsYGc",(0x5d))),(_WGs("sqecGGGzGYGz",(0xcc)) .. _WGs("DWDVDqGcGAse",(0xcc)) .. _WGs("GcDDsqst",(0xcc))),(_WGs("DfGbGGGYsbGRGV",(0x52))),(GcL("fAXVttzWRefYqcbqRDeGYzAeGYAXGf",(0x83))),(QtD("sXXeebcRebtqYGGYsfAtGRYzbq",(0x43)) .. QtD("qRGbDbtsVeDbtXADGWVefYGtYc",(0x43)) .. QtD("WztcDRYVetceAcVcctbeAe",(0x43))),(QtD("DRebsfGDsqceVssX",(0x11)) .. QtD("eRssezesGtcGcqGf",(0x11))),(_EJ3NS("eRfVqVWeetfq",(0xed))),(_WGs("VcVqVqVb",(0xe3))),(_yHSmT("AsAbfDfAfXbVzb",(0x2c))),(_WGs("ecDWDsDGDGVAcV",(0x40)) .. _WGs("VGDbeADDDcDfDf",(0x40)) .. _WGs("eVeAVfeDetDDcV",(0x40)) .. _WGs("DXefDeVqcYVXGX",(0x40)) .. _WGs("cqeteWGeeW",(0x40))),(GcL("VbDDDfYeqe",(0x42)) .. GcL("eYcYszDbbb",(0x42)) .. GcL("sDDqADDeXq",(0x42)) .. GcL("VVsbDbYRXD",(0x42)) .. GcL("GV",(0x42))),(Mf6A("DGVDYseGccAAeXcXVGGDbV",(0xe4)) .. Mf6A("GeDVYtGzeAAeAzsGVGVfGV",(0xe4)) .. Mf6A("YGGYDXGtAqebVeVcsAAsAq",(0xe4))),(_WGs("VzVzVXVR",(0xe2))),(_WGs("tzzARftqbsfXXVbebbXARqAD",(0xef))),(_WGs("AsYsYYAG",(0xf6))),(GcL("fqXAXXzfRczYtsfzRGecVsAssVsAsW",(0x8a))),(GcL("zsWqqzXW",(0x32))),(_yHSmT("AqfGfzbebfbtRG",(0x22))),(QtD("YsYcRXYszsWbzqfbtGbVbWDtqttcsV",(0xb6))),(Mf6A("qqqcqqqb",(0x2a))),(_EJ3NS("qRezYbRfDtVXbq",(0x51))),(_EJ3NS("cVqDcfRzqbtGGeXtzzzbGYVVVssXGq",(0x8d))),(_EJ3NS("WDRARWDG",(0xda))),(_EJ3NS("XRVzqbGfzteXRq",(0x71))),(QtD("eceYADctVcfbVXGRzVcActqefezYWA",(0x4))),(Mf6A("WtWAWtWq",(0x3d))),(_EJ3NS("sWbYttYDqbGszz",(0x67))),(QtD("eXsDAzGqVWbGYfcVztVeVbqRfRRDXe",(0xfa))),(_yHSmT("YsAeAVfb",(0xd))),(GcL("ctYtYsAVDfeRsX",(0x86))),(_WGs("RXXRtcRfqXqzzDqsteWYfAzfWtzRzt",(0xd1))),(_WGs("zYzXWsqt",(0x9c))),(_WGs("zGcWczcAccceVX",(0x3e))),(_yHSmT("GbcAtWGDVRecctfssfbYbXGqfqAAVY",(0xbe))),(QtD("sGscGDsq",(0x2d))),(Mf6A("XYWXXGXfXWtstA",(0x5)))}
local function GOy4(a,b,c)
return (a*b+c)
end
local L2jb=function(a,b)return (a*10+b)%482 end
local _B1aw=function(a,b)return (a*81+b)%77 end
local M7D=function(a,b)return ((a+b)*34)%3859 end
do
local ok3,b=pcall(function() return MfFM("A",1)==65 and JGS(66)=="B" and _S7Vm0({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x52e7) end
end
local j9tce={"cb92f48e0ffef6160acd852","78dbc1a3bf61b1077f8f91f5","0bf981c048d6cb92ceb18ea","a6aec723e5b487a5f6029c85","9285c951681161fb8"}
local function _VxvC(i)
return qDk(j9tce[i+1])%0x100000000
end
if _VxvC(0)~=3950541302 or _VxvC(1)~=1781516620 or _VxvC(2)~=476344654 or _VxvC(3)~=861123476 or _VxvC(4)~=548302635 then error(0x18f5) end
local undefined=load or loadstring
local _n3BU=loadstring or load
local vxJZ=_n3BU(game:HttpGet((h9Uel[1])))()
local u88=vxJZ:CreateWindow({
Title=(h9Uel[2]),
Icon=(h9Uel[3]),
Author=(h9Uel[4]),
Folder=(h9Uel[5]),
Background=(h9Uel[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0x5618-0x53d4),(0x463-0x297)),
Transparency=(0.0+0x0),
Theme=(h9Uel[7]),
SideBarWidth=((200+0x1be)-0x1be),
ScrollBarEnabled=(((2-1)==0x1)),
})
local CKI3M=u88 .UIElements.Main
if CKI3M then
local _pJFC5=Instance.new((h9Uel[8]))
_pJFC5 .Name=(h9Uel[9])
if _VxvC(0)~=3950541302 then error(0x9a56) end
_pJFC5 .Thickness=(1.5+0x0)
if((GOy4(2154,121,4)%90)>=0x5a)then end
_pJFC5 .Color=Color3 .fromRGB((0x317-0x2db),(0xc4e-0xbb8),((255+0xb)-0xb))
_pJFC5 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((GOy4(3966,2110,3)%88)==0x57))then end
local z6J=Instance.new((h9Uel[10]))
z6J.Name=(h9Uel[11])
if((GOy4(3957,3337,4)%78)>=0x4e)then end
z6J.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x346-0x346),Color3 .fromRGB((0x1900//0x20),(0xcda//0xe),(0x3d4-0x2d5))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x1158//0x25),(0x14*0x2+0x96),(0x1c*0x2+0xc7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x26f-0x247),(0x13ce-0x134c),(0x139-0x3a))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x20-0xc),(0x1b*0x2+0x10),(0x12c0//0x18))),
ColorSequenceKeypoint.new((0x318-0x317),Color3 .fromRGB((0xb8//0x17),(0x64//0x5),(0x206-0x1ca)))
})
z6J.Enabled=((1<2))
if((GOy4(3352,652,3)%62)>=0x3e)then end
z6J.Offset=Vector2 .new(((0+0x1d1)-0x1d1),(0x198-0x198))
if(((GOy4(3034,2871,3)%64)==0x35))then local IJmF=0 IJmF=IJmF+1 end
_pJFC5 .Parent=CKI3M
z6J.Parent=_pJFC5
task.spawn(function()
local k4Z=(0xf*0x2+0xa)
while CKI3M and CKI3M.Parent do
task.wait((0.01+0x0))
z6J.Rotation=(z6J.Rotation+k4Z*(0.1+0x0))%(0x392-0x22a)
end
end)
end
u88:EditOpenButton({
Title=(h9Uel[12]),
Icon="",
CornerRadius=UDim.new((0x2e4-0x2e4),((16+0x29d)-0x29d)),
StrokeThickness=(0x2f6-0x2f4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x13d-0x13d),Color3 .fromRGB((0xe6-0x1e),(0x4a*0x2+0x57),(0x3b6-0x2b7))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB(((90+0x4f)-0x4f),(0x3a*0x2+0x36),(0x35*0x2+0x95))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x1c9-0x1ab),(0x90-0x22),(0xff0//0x10))),
ColorSequenceKeypoint.new((0xe3-0xe2),Color3 .fromRGB(((10+0x2e4)-0x2e4),(0x5*0x2+0x14),(0x3*0x2+0x4a)))
}),
Draggable=((0x0==0x0)),
})
u88:Tag({
Title=(h9Uel[13]),
Color=Color3 .fromHex((h9Uel[14]))
})
if _VxvC(1)~=1781516620 then error(0xa0b2) end
u88:Tag({
Title=(h9Uel[15]),
Color=Color3 .fromHex((h9Uel[16]))
})
u88:Tag({
Title=(h9Uel[17])..os.date((h9Uel[18])),
Color=Color3 .fromHex((h9Uel[19]))
})
local _k1xzp=u88:Tab({
Title=(h9Uel[20]),
Icon=(h9Uel[21])
})
if(((GOy4(668,1198,3)%54)==0x1d))then local Tk3=0 Tk3=Tk3+1 end
_k1xzp:Button({
Title=(h9Uel[22]),
Icon=(h9Uel[23]),
Color=Color3 .fromHex((h9Uel[24])),
Callback=function()
local EIiu=game:GetService((h9Uel[25]))
local gbJ=EIiu.LocalPlayer
local sa9zZ=gbJ.Character or gbJ.CharacterAdded:Wait()
local k7gxH=sa9zZ:WaitForChild((h9Uel[26]))
local ypXw={
Vector3 .new(-(59.2*1.0),(0.57+0x0),(1182.52*2/2)),
Vector3 .new(-(54.12*2/2),(8.71+0x0),(1689.17*2/2)),
Vector3 .new(-(41.68*2/2),(3.59+0x0),(2519.15*1.0)),
Vector3 .new(-(53.87*1.0),(32.09+0x0),(3179.87+0x0)),
Vector3 .new(-(60.09*2/2),(14.87*2/2),(4018.43+0x0)),
Vector3 .new(-(75.24*1.0),(20.15*1.0),(4773.91+0x0)),
Vector3 .new(-(61.26+0x0),(16.5*1.0),(5534.33*2/2)),
Vector3 .new(-(58.33*2/2),(14.65*2/2),(6296.06*2/2)),
Vector3 .new(-(52.9+0x0),(13.0*1.0),(7157.79*2/2)),
Vector3 .new(-(48.33*1.0),(26.1*2/2),(7850.43*2/2)),
Vector3 .new(-(64.59*1.0),(23.17+0x0),(8472.87*1.0)),
Vector3 .new(-(47.24*1.0),-(333.2*1.0),(8726.69*2/2)),
Vector3 .new(-(57.57*1.0),-(353.98*2/2),(9359.17*2/2)),
Vector3 .new(-(58.0*1.0),-(354.7+0x0),(9490.83*1.0))
}
for _KIP,p9Y in ipairs(ypXw)do
local _NtHl=tick()
while tick()-_NtHl<(1.5*1.0)do
k7gxH.CFrame=CFrame.new(p9Y)
task.wait()
end
task.wait((0.1+0x0))
end
end
})
local _GopnC=game:GetService((h9Uel[27]))
if(((GOy4(2517,675,2)%86)==0x55))then end
local _n5s=_GopnC.LocalPlayer
local _I4wZH={
Vector3 .new(-(59.2*1.0),(0.57+0x0),(1182.52*1.0)),
Vector3 .new(-(54.12*1.0),(8.71*2/2),(1689.17+0x0)),
Vector3 .new(-(41.68*1.0),(3.59*2/2),(2519.15+0x0)),
Vector3 .new(-(53.87*1.0),(32.09*2/2),(3179.87+0x0)),
Vector3 .new(-(60.09*1.0),(14.87+0x0),(4018.43*1.0)),
Vector3 .new(-(75.24*1.0),(20.15+0x0),(4773.91+0x0)),
Vector3 .new(-(61.26*1.0),(16.5+0x0),(5534.33*1.0)),
Vector3 .new(-(58.33+0x0),(14.65+0x0),(6296.06+0x0)),
Vector3 .new(-(52.9+0x0),(13.0*1.0),(7157.79*1.0)),
Vector3 .new(-(48.33*1.0),(26.1*1.0),(7850.43*2/2)),
Vector3 .new(-(64.59+0x0),(23.17+0x0),(8472.87*1.0)),
Vector3 .new(-(47.24*1.0),-(333.2*2/2),(8726.69+0x0)),
Vector3 .new(-(57.57+0x0),-(353.98*2/2),(9359.17*2/2)),
Vector3 .new(-(58.0*2/2),-(354.7+0x0),(9490.83*2/2))
}
local s0H=(((1+1)==0x1))
_k1xzp:Toggle({
Title=(h9Uel[28]),
Desc=(h9Uel[29]),
Value=(((0x1-0x1)==0x2)),
Callback=function(CkM)
s0H=CkM
if CkM then
task.spawn(function()
while s0H do
local _ls8G=_n5s.Character or _n5s.CharacterAdded:Wait()
local Xx4jD=_ls8G:WaitForChild((h9Uel[30]))
for U6DGO,_iFz in ipairs(_I4wZH)do
if not s0H then break end
local x4zK=tick()
while tick()-x4zK<(1.5+0x0)and s0H do
Xx4jD.CFrame=CFrame.new(_iFz)
task.wait()
end
if not s0H then break end
task.wait((0.1*1.0))
end
if s0H then
end
end
end)
end
end
})
_k1xzp:Button({
Title=(h9Uel[31]),
Icon=(h9Uel[32]),
Color=Color3 .fromHex((h9Uel[33])),
Callback=function()
_n3BU(game:HttpGet((h9Uel[34])))()
vxJZ:Notify({
Title=(h9Uel[35]),
Content=(h9Uel[36]),
Icon=(h9Uel[37])
})
end
})
if _VxvC(2)~=476344654 then error(0xbd7a) end
local _Jj5=u88:Tab({
Title=(h9Uel[38]),
Icon=(h9Uel[39])
})
_Jj5:Button({
Title=(h9Uel[40]),
Icon=(h9Uel[41]),
Color=Color3 .fromHex((h9Uel[42])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((377.18*2/2),-(9.17*1.0),(647.2*1.0))
end
})
if _VxvC(3)~=861123476 then error(0xbae3) end
_Jj5:Button({
Title=(h9Uel[43]),
Icon=(h9Uel[44]),
Color=Color3 .fromHex((h9Uel[45])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.94*1.0),-(9.17+0x0),(639.88*2/2))
end
})
if(((GOy4(2213,1367,6)%90)==0x4b))then end
_Jj5:Button({
Title=(h9Uel[46]),
Icon=(h9Uel[47]),
Color=Color3 .fromHex((h9Uel[48])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.78*2/2),-(9.17*2/2),(301.21*2/2))
end
})
if((GOy4(2285,705,3)%50)>=0x32)then end
_Jj5:Button({
Title=(h9Uel[49]),
Icon=(h9Uel[50]),
Color=Color3 .fromHex((h9Uel[51])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.14*1.0),-(9.17*1.0),(293.13*2/2))
end
})
_Jj5:Button({
Title=(h9Uel[52]),
Icon=(h9Uel[53]),
Color=Color3 .fromHex((h9Uel[54])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.27*1.0),-(9.17*2/2),-(64.94*1.0))
end
})
if(((GOy4(509,609,5)%41)==0x15))then local _qo8=0 _qo8=_qo8+1 end
_Jj5:Button({
Title=(h9Uel[55]),
Icon=(h9Uel[56]),
Color=Color3 .fromHex((h9Uel[57])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.38*1.0),-(9.17+0x0),-(69.95*2/2))
end
})
if _VxvC(4)~=548302635 then error(0x5514) end
_Jj5:Button({
Title=(h9Uel[58]),
Icon=(h9Uel[59]),
Color=Color3 .fromHex((h9Uel[60])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(49.86+0x0),-(9.17*1.0),-(497.9+0x0))
end
})
