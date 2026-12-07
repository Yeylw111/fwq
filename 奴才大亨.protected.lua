--[[ This file is protected by ylw ]]
local LMc5,vM8nc,_lpr=string.byte,string.char,table.concat
local jLs=(function()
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
local function _oWk(s)
local h=0
for i=1,#s do h=(h*131+LMc5(s,i))%0x100000000 end
return h%0x100000000
end
local erRTh={}
do local t="qRcAGVbeXtDzfYWs" for i=1,#t do erRTh[LMc5(t,i)]=i-1 end end
local DHnRe={}
local function PYBU(s,k)
local c=DHnRe[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vM8nc(jLs(erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)],(k+i*13)%256)) end
c=_lpr(o)
DHnRe[k..":"..s]=c
return c
end
local l3X7={}
local function mW1hp(s,k)
local c=l3X7[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=vM8nc((erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)]-(k+j*7)%256)%256) end
c=_lpr(o)
l3X7[k..":"..s]=c
return c
end
local bViG={}
local function nuL(s,k)
local c=bViG[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=jLs(erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)],(k*j)%256) o[j]=vM8nc((t%16)*16+(t-t%16)//16) end
c=_lpr(o)
bViG[k..":"..s]=c
return c
end
local P6Rp={}
local function enNB5(s,k)
local c=P6Rp[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vM8nc((erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)]+(k+i*5)%256)%256) end
c=_lpr(o)
P6Rp[k..":"..s]=c
return c
end
local _yxE={}
local function _gnp(s,k)
local c=_yxE[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vM8nc(jLs(erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)],(k*2+i*3)%256)) end
c=_lpr(o)
_yxE[k..":"..s]=c
return c
end
local jwto={}
local function TvLA(s,k)
local c=jwto[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=erRTh[LMc5(s,i*2-1)]*16+erRTh[LMc5(s,i*2)] o[j]=vM8nc((255-((e-(k+j*9)%256))%256)) end
c=_lpr(o)
jwto[k..":"..s]=c
return c
end
local x5M={(TvLA("cXqfRqszsYsbcbYGWRfeqRsXWGDctfXsXbXt",(0xe9)) .. TvLA("cVcXGtqcsesDcbYeYGYGzfztDszctDtWXeef",(0xe9)) .. TvLA("cbcqRAqeAeWDWWWbYqqDqAsXWYWGYzXfXWeX",(0xe9)) .. TvLA("szWWWtcbYYYtYXfAsXzqDfDztbfzeW",(0xe9))),(PYBU("VcGWVRcAecqbqt",(0x11))),(mW1hp("VYGtVqGz",(0xcf))),(PYBU("qXqWDGWXscYf",(0x5d))),(_gnp("etVYVcVXbRRYcc",(0x19))),(nuL("DYtVYtceXXRRGbRzDGVfRcVDAqVtGDzAbtbGYzccDtsR",(0x77)) .. nuL("bfGVzWWcAXzRVeqzsVRYzAWsVqAtcWWeAXGqfsebttzR",(0x77)) .. nuL("cfAVXDAActRRAbqfYGeYXcfzAqYYVWYeYfXVcWVcDXbR",(0x77)) .. nuL("DAzXWqtcbDDRAXfeVWcVzfWzGcDtfqDsebRzAR",(0x77))),(nuL("AbqeYbcG",(0x60))),(TvLA("bAVGGeAzAqGXGtAG",(0x81))),(_gnp("YesGWWszscYqYVfVfbYV",(0xc9))),(TvLA("tqXYXYXqefebVfeWeAVW",(0xab))),(_gnp("zetGXWtzGbebbbbWbGeVeYbc",(0x79))),(PYBU("WcYWDRzAfczbtt",(0xa1))),(nuL("zbYAVGbq",(0xe)) .. nuL("eceGAbqV",(0xe)) .. nuL("VAfqGceG",(0xe)) .. nuL("GbDRtebq",(0xe)) .. nuL("XbWb",(0xe))),(PYBU("YGGccGVXRWeWeq",(0xea))),(TvLA("VbAzqXAfAbWfAzAbYqstsszb",(0x93))),(mW1hp("WDWAscWzWGYYzA",(0x89))),(enNB5("AVqXYtcbfVfGRXfGYWqfzVfYGWcs",(0xab))),(enNB5("YtqXYefDqYfXzzsV",(0x47))),(_gnp("qqRWRWbsbDeeee",(0x10))),(_gnp("zWYGsWXfWGYe",(0xac))),(enNB5("RcRRqGqcWsst",(0x5c))),(_gnp("RsAWAGcRAWcfRc",(0xa6))),(PYBU("VRbVeAetVcAbceAeqXRY",(0xf6))),(enNB5("qfRsRYRRRGqfsXsVsc",(0x46))),(PYBU("GDGqGGAecVAfqbccsesGWf",(0xf))),(_gnp("WefeYXYtYVYR",(0xd6)) .. _gnp("fbYbWeYeYGfD",(0xd6)) .. _gnp("ssYAfeff",(0xd6))),(PYBU("RRRARWWR",(0x4c)) .. PYBU("AeqtRDWG",(0x4c)) .. PYBU("qzqtRfsG",(0x4c)) .. PYBU("qtqeqRsG",(0x4c))),(_gnp("RXADAGAt",(0xa4))),(TvLA("bfbtbtVXVGVqGtcYcGGW",(0x87))),(mW1hp("AVcDcqRzReWWRqqGscWsWGWfYfYXDs",(0x58))),(_gnp("cVqDRGqbWXWtWWsWsGfqWRstsGWfWz",(0xb9))),(enNB5("tqtsDt",(0xb8))),(_gnp("bqVsVeVAVVGs",(0x95))),(PYBU("eeGVVzcb",(0x17))),(_gnp("GzbYefeeGVetbtbD",(0x3))),(mW1hp("RsRqRXsq",(0x96))),(TvLA("tttctDDcXGbYebXf",(0xc6))),(TvLA("cVRWcbcWRqstqcRX",(0x52))),(mW1hp("XzefXGVf",(0x2))),(enNB5("teDbzq",(0xb1))),(_gnp("tVzbDcDzzWDVDRzADD",(0x5f))),(PYBU("DbtGbRbtVRGzVtcq",(0xdc))),(PYBU("ecVbcfcXcDqXqbsVWzWtYz",(0x19))),(_gnp("cVqsqeqVRfRD",(0xb0))),(PYBU("DctR",(0x86))),(nuL("Yteb",(0x65))),(_gnp("DqDV",(0xc7))),(enNB5("GRVWVbVDGbGVAfGcGcRGARctcccqRs",(0xa))),(enNB5("XWDzDADetAtcXtXsXsbReWebbsbYbf",(0xbd))),(_gnp("feWXscYXfDfzfqYXYbWcfeYeYbfWzV",(0x4a))),(TvLA("YDYAYzWAfVDWzefY",(0x7))),(_gnp("tAstczbRqYccbGReRGeWRAcY",(0xbc))),(_gnp("VYAsRRVzGzbf",(0x59)) .. _gnp("VfAsAfVbGzeV",(0x59)) .. _gnp("VqqsqtVzeYGG",(0x59)) .. _gnp("VqcXRG",(0x59))),(mW1hp("cAsWVcRqWbGq",(0x51)) .. mW1hp("cfsWVVWYWbGR",(0x51)) .. mW1hp("cWstVcRXRbAY",(0x51)) .. mW1hp("RAsbGR",(0x51))),(PYBU("sDtXXbYfffszXVWVfYbWqbRq",(0x5))),(enNB5("sttstbWztezR",(0xe7)) .. enNB5("sDDAfqWWtzXR",(0xe7)) .. enNB5("stzYDeWYteXD",(0xe7)))}
local function KSGR(a,b,c)
return (a*b+c)
end
local MB1=function(a,b)return (a*85+b)%584 end
local fsKyjz=function(a,b)return ((a+b)*11)%142 end
local F9ib=function(a,b)return ((a+b)*58)%2211 end
do
local ok3,b=pcall(function() return LMc5("A",1)==65 and vM8nc(66)=="B" and _lpr({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7d3d) end
end
local Da7g={"74b857da9db435e","408785293c1b0fdf","84a3e8b030bb70e5","6f32b7f48327d23"}
local function dKdbk(i)
return _oWk(Da7g[i+1])%0x100000000
end
if dKdbk(0)~=1794215008 or dKdbk(1)~=503687624 or dKdbk(2)~=427635409 or dKdbk(3)~=2541049799 then error(0x5ff7) end
local undefined=load or loadstring
local bzP=loadstring or load
local _QL6Aa=bzP(game:HttpGet((x5M[1])))()
local Vq0ws=_QL6Aa:CreateWindow({
Title=(x5M[2]),
Icon=(x5M[3]),
Author=(x5M[4]),
Folder=(x5M[5]),
Background=(x5M[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x4ba-0x276),(0x3980//0x20)),
Transparency=(0.0*1.0),
Theme=(x5M[7]),
SideBarWidth=(0x35*0x2+0x5e),
ScrollBarEnabled=(((2-1)==0x1)),
})
if dKdbk(0)~=1794215008 then error(0x5647) end
local VPqx=Vq0ws.UIElements.Main
if VPqx then
local _FXZb2=Instance.new((x5M[8]))
_FXZb2 .Name=(x5M[9])
if(((KSGR(2532,2570,5)%78)==0x1d))then end
_FXZb2 .Thickness=(1.5*1.0)
if dKdbk(1)~=503687624 then error(0xde06) end
_FXZb2 .Color=Color3 .fromRGB((0x71-0x35),(0x240-0x1aa),(0x183-0x84))
if dKdbk(2)~=427635409 then error(0x4aa3) end
_FXZb2 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if dKdbk(3)~=2541049799 then error(0x4f89) end
local zNZ=Instance.new((x5M[10]))
if(((KSGR(3075,861,6)%64)==0x2b))then local YCqz=0 YCqz=YCqz+1 end
zNZ.Name=(x5M[11])
if dKdbk(0)~=1794215008 then error(0x74c4) end
zNZ.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x61-0x61),Color3 .fromRGB((0x578//0x7),((235+0x1e6)-0x1e6),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x3c0//0x8),(0x1054-0xf96),(0x5fa-0x4fb))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0xa*0x2+0x14),(0x11c6//0x23),(0x10b-0xc))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x5*0x2+0xa),((70+0x16d)-0x16d),(0x17a-0xb2))),
ColorSequenceKeypoint.new(((1+0x336)-0x336),Color3 .fromRGB((0x2b6-0x2ae),(0x1db-0x1c7),((60+0x72)-0x72)))
})
if dKdbk(1)~=503687624 then error(0xf6f0) end
zNZ.Enabled=((0x0==0x0))
if(((KSGR(2957,358,1)%43)==0x12))then end
zNZ.Offset=Vector2 .new((0x0-0x0),(0x22a-0x22a))
_FXZb2 .Parent=VPqx
if dKdbk(2)~=427635409 then error(0x1bd0) end
zNZ.Parent=_FXZb2
if dKdbk(3)~=2541049799 then error(0xf643) end
task.spawn(function()
local g28=((40+0x61)-0x61)
while VPqx and VPqx.Parent do
task.wait((0.01+0x0))
zNZ.Rotation=(zNZ.Rotation+g28*(0.1+0x0))%(0x1d5-0x6d)
end
end)
end
Vq0ws:EditOpenButton({
Title=(x5M[12]),
Icon="",
CornerRadius=UDim.new((0x30f-0x30f),(0x4*0x2+0x8)),
StrokeThickness=(0x35f-0x35d),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ff-0x1ff),Color3 .fromRGB((0x61*0x2+0x6),((235+0x347)-0x347),((255+0x240)-0x240))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0xa8-0x4e),(0x418-0x36e),((255+0x231)-0x231))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x3a2-0x384),(0x2c*0x2+0x16),((255+0x91)-0x91))),
ColorSequenceKeypoint.new((0x163-0x162),Color3 .fromRGB((0x28//0x4),(0xf0-0xd2),(0x261-0x211)))
}),
Draggable=((not(0x1==0x0))),
})
if(((KSGR(3836,3083,6)%27)==0x18))then local _ZyBZ=0 _ZyBZ=_ZyBZ+1 end
Vq0ws:Tag({
Title=(x5M[13]),
Color=Color3 .fromHex((x5M[14]))
})
if(((KSGR(3041,1469,1)%92)==0x13))then end
Vq0ws:Tag({
Title=(x5M[15]),
Color=Color3 .fromHex((x5M[16]))
})
Vq0ws:Tag({
Title=(x5M[17])..os.date((x5M[18])),
Color=Color3 .fromHex((x5M[19]))
})
local _qeL,qKEOA,U43g7,MAq,XkRS6
do
local _kGWGs,_nv4D
local _P4l=29983
while _P4l~=26650 do
if _P4l==29983 then
_qeL=Vq0ws:Tab({Title=(x5M[20]),Icon=(x5M[21])})
_P4l=11476
elseif _P4l==11476 then
_kGWGs=game:GetService((x5M[22]))
_P4l=30544
elseif _P4l==30544 then
_nv4D=_kGWGs.LocalPlayer
_P4l=26203
elseif _P4l==26203 then
qKEOA=game:GetService((x5M[23]))
_P4l=20106
elseif _P4l==20106 then
U43g7=_nv4D
_P4l=13568
elseif _P4l==13568 then
MAq=game:GetService((x5M[24]))
_P4l=16693
elseif _P4l==16693 then
XkRS6=game:GetService((x5M[25]))
_P4l=26650
else
_P4l=26650
end
end
end
if(((KSGR(3169,3893,1)%15)==0x7))then end
getgenv().settings={
auto_farm=((2<1)),
farm_treasures=(((0x1+0x0)==0x1)),
anti_afk=(((2-1)==0x1))
}
if getgenv().settings.anti_afk then
for xlt92,Adf in pairs(getconnections(U43g7 .Idled))do
Adf:Disable()
end
if((KSGR(3295,3872,1)%22)>=0x16)then end
U43g7 .Idled:Connect(function()
XkRS6:Button2Down(Vector2 .new((0xfc-0xfc),((0+0x4c)-0x4c)),MAq.CurrentCamera.CFrame)
task.wait((0x285-0x284))
XkRS6:Button2Up(Vector2 .new((0xda-0xda),((0+0x139)-0x139)),MAq.CurrentCamera.CFrame)
end)
end
if(((KSGR(1284,3662,5)%41)==0x13))then local _ey6=0 _ey6=_ey6+1 end
local function _SLrIi()
if(((KSGR(2781,2407,2)%63)==0x3c))then end
local _bghU=U43g7 .Character or U43g7 .CharacterAdded:Wait()
return _bghU:WaitForChild((x5M[26]),(0xa2-0x9d))
end
local function _Nmco(Lvu)
if dKdbk(0)~=1794215008 then error(0x5360) end
local Qw81=_SLrIi()
if Qw81 then
Qw81 .CFrame=Lvu
if dKdbk(1)~=503687624 then error(0xd944) end
Qw81 .AssemblyLinearVelocity=Vector3 .new((0xc5-0xc5),(0x0-0x0),(0x31d-0x31d))
Qw81 .AssemblyAngularVelocity=Vector3 .new((0x110-0x110),(0x32f-0x32f),(0x380-0x380))
end
end
if(((KSGR(3054,1188,1)%25)==0x12))then local _as4Y=0 _as4Y=_as4Y+1 end
local cKd6={
TeleportHeight=(2.5+0x0),
MaxWaitTime=(0.6+0x0),
LoopInterval=(0.3*1.0),
}
local F6rsg=((2<1))
if((KSGR(2162,3356,3)%71)>=0x47)then end
local function pozs()
if(((KSGR(694,1483,5)%69)==0x21))then local PqK9=0 PqK9=PqK9+1 end
local _X97k=U43g7 .Character or U43g7 .CharacterAdded:Wait()
if(((KSGR(3211,1912,5)%47)==0x1c))then end
return _X97k:WaitForChild((x5M[27]),(0x87-0x82))
end
if(((KSGR(622,1402,6)%26)==0x0))then local _tti=0 _tti=_tti+1 end
local function zexD(_DavzO)
local Fd9M=_DavzO:FindFirstChild((x5M[28]))
if(((KSGR(1868,3772,1)%46)==0x0))then end
local _HIZ=nil
if Fd9M then
local eZBs=Fd9M:FindFirstChild((x5M[29]))
if((KSGR(3644,2331,1)%86)>=0x56)then end
if eZBs then
_HIZ=eZBs:FindFirstChildOfClass((x5M[30]))
end
end
if dKdbk(2)~=427635409 then error(0x3df9) end
if not _HIZ then
_HIZ=_DavzO:FindFirstChildWhichIsA((x5M[31]),(((0x1+0x0)==0x1)))
end
return _HIZ
end
if dKdbk(3)~=2541049799 then error(0x2549) end
local function _LeU()
if(((KSGR(3349,2101,3)%43)==0x3))then end
local dnar=pozs()
if not dnar then return end
local fi4Cb=workspace:FindFirstChild((x5M[32]))
and workspace.Map.Flowers:FindFirstChild((x5M[33]))
if(((KSGR(1974,2017,4)%68)==0x2))then end
if not fi4Cb then return end
local JwON=fi4Cb:GetChildren()
table.sort(JwON,function(Vmy5,yd1Jd)
local oMNXd=Vmy5:FindFirstChild((x5M[34]))or Vmy5 .PrimaryPart or Vmy5:FindFirstChildWhichIsA((x5M[35]))
local L0wo=yd1Jd:FindFirstChild((x5M[36]))or yd1Jd.PrimaryPart or yd1Jd:FindFirstChildWhichIsA((x5M[37]))
if oMNXd and L0wo then
return(oMNXd.Position-dnar.Position).Magnitude<(L0wo.Position-dnar.Position).Magnitude
end
return(((1+1)==0x1))
end)
if dKdbk(0)~=1794215008 then error(0x5d54) end
for H5o,MdBW in ipairs(JwON)do
if not F6rsg then break end
local _kPfs=zexD(MdBW)
if(((KSGR(3589,964,3)%72)==0x30))then end
if _kPfs and _kPfs.Enabled and _kPfs.Parent then
local qBFaZ=_kPfs.Parent:IsA((x5M[38]))and _kPfs.Parent
or MdBW:FindFirstChild((x5M[39]))or MdBW.PrimaryPart
if qBFaZ then
dnar.CFrame=qBFaZ.CFrame+Vector3 .new((0x1dc-0x1dc),cKd6 .TeleportHeight,((0+0x13d)-0x13d))
dnar.Velocity=Vector3 .new(((0+0x7d)-0x7d),(0x6a-0x6a),(0xe4-0xe4))
if(((KSGR(3940,472,2)%61)==0x2e))then end
_kPfs.HoldDuration=(0x211-0x211)
if(((KSGR(3644,554,6)%55)==0x35))then local _bvM=0 _bvM=_bvM+1 end
_kPfs.MaxActivationDistance=(0x230//0x1c)
if dKdbk(1)~=503687624 then error(0x9a08) end
task.wait((0.05+0x0))
fireproximityprompt(_kPfs)
local bZye=tick()
if dKdbk(2)~=427635409 then error(0xc7e4) end
while _kPfs.Parent and _kPfs.Enabled and(tick()-bZye)<cKd6 .MaxWaitTime do
if not F6rsg then break end
if(((KSGR(555,279,3)%77)==0x20))then end
if(tick()-bZye)>(0.2+0x0)then
fireproximityprompt(_kPfs)
end
if dKdbk(3)~=2541049799 then error(0x1351) end
qKEOA.Heartbeat:Wait()
end
end
end
end
end
task.spawn(function()
while((0x0==0x0))do
if F6rsg then
pcall(_LeU)
end
task.wait(cKd6 .LoopInterval)
end
end)
task.spawn(function()
while task.wait((0.5+0x0))do
if getgenv().settings.auto_farm then
pcall(function()
local mvOEJ=MAq:FindFirstChild((x5M[40]))
local _jis=mvOEJ and mvOEJ:FindFirstChild((x5M[41]))
local s4e=mvOEJ and mvOEJ:FindFirstChild((x5M[42]))
if not s4e then return end
local _auLII=s4e:FindFirstChild((x5M[43]))
local dx87=s4e:FindFirstChild((x5M[44]))
if not _auLII or not _auLII:FindFirstChild((x5M[45]))then
_Nmco(s4e.Model:GetPivot())
task.wait((0x24b-0x249))
return
end
local _kRKO=_auLII[(x5M[46])]
local P3y8f=dx87[(x5M[47])]
_Nmco(_kRKO.CFrame)
task.wait((0.3+0x0))
fireproximityprompt(_kRKO:FindFirstChildOfClass((x5M[48])))
task.wait((4.8*1.0))
_Nmco(P3y8f.CFrame)
task.wait((0.3*2/2))
fireproximityprompt(P3y8f:FindFirstChildOfClass((x5M[49])))
if getgenv().settings.farm_treasures and _jis and#_jis:GetChildren()>(0x61-0x61)then
for _fOLJ,_H7j1K in pairs(_jis:GetChildren())do
if not getgenv().settings.auto_farm then break end
local ZB1A=_H7j1K:FindFirstChildWhichIsA((x5M[50]))
if _H7j1K:IsA((x5M[51]))and ZB1A then
_Nmco(_H7j1K.CFrame*CFrame.new((0x22b-0x22b),((12+0x246)-0x246),(0x0-0x0)))
task.wait((0.2+0x0))
fireproximityprompt(ZB1A)
task.wait((0.2*2/2))
end
end
end
end)
end
end
end)
_qeL:Toggle({
Title=(x5M[52]),
Default=((2<1)),
Callback=function(EHaH)
F6rsg=EHaH
print(EHaH and(x5M[53])or(x5M[54]))
end
})
if(((KSGR(3440,227,5)%49)==0x18))then end
_qeL:Toggle({
Title=(x5M[55]),
Default=((not(0x0==0x0))),
Callback=function(Rn9a)
getgenv().settings.auto_farm=Rn9a
end
})
_qeL:Toggle({
Title=(x5M[56]),
Default=((0x0==0x0)),
Callback=function(GGh9y)
getgenv().settings.farm_treasures=GGh9y
end
})
