--[[ This file is protected by ylw ]]
local X6c9,_aFjc,_sywNU=string.byte,string.char,table.concat
local OV9=(function()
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
local function JFH(s)
local h=0
for i=1,#s do h=(h*131+X6c9(s,i))%0x100000000 end
return h%0x100000000
end
local UoV={}
do local t="efWbYXtsDAVzcRGq" for i=1,#t do UoV[X6c9(t,i)]=i-1 end end
local YCyN={}
local function _cvDk(s,k)
local c=YCyN[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_aFjc(OV9(UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)],(k+i*13)%256)) end
c=_sywNU(o)
YCyN[k..":"..s]=c
return c
end
local plP4V={}
local function LPAm(s,k)
local c=plP4V[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_aFjc((UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)]-(k+j*7)%256)%256) end
c=_sywNU(o)
plP4V[k..":"..s]=c
return c
end
local aIkha={}
local function _kjkT(s,k)
local c=aIkha[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=OV9(UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)],(k*j)%256) o[j]=_aFjc((t%16)*16+(t-t%16)//16) end
c=_sywNU(o)
aIkha[k..":"..s]=c
return c
end
local _S5c={}
local function vad8(s,k)
local c=_S5c[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_aFjc((UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)]+(k+i*5)%256)%256) end
c=_sywNU(o)
_S5c[k..":"..s]=c
return c
end
local _Iq0={}
local function FTuo(s,k)
local c=_Iq0[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_aFjc(OV9(UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)],(k*2+i*3)%256)) end
c=_sywNU(o)
_Iq0[k..":"..s]=c
return c
end
local LKhr3={}
local function eAm(s,k)
local c=LKhr3[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=UoV[X6c9(s,i*2-1)]*16+UoV[X6c9(s,i*2)] o[j]=_aFjc((255-((e-(k+j*9)%256))%256)) end
c=_sywNU(o)
LKhr3[k..":"..s]=c
return c
end
local AQz9r={(eAm("sWXtXVYXYsYesefGWzffYzYWWGGcGtRAReRb",(0x33)) .. eAm("tqsWAbYcYfYYseWffGfGetebqAqcGYGDRfct",(0x33)) .. eAm("setVXRXfDfbYbDbefVXYYRYWbsWGWXRtRDcW",(0x33)) .. eAm("YXbDbbseWsWbWWeRYWqVqtqXGefXcD",(0x33))),(_kjkT("qYYfeYXGqccVeV",(0xce))),(_cvDk("AqDYtftb",(0xdd))),(_kjkT("cRRRGzRqVAzA",(0x9f))),(FTuo("ARzfzGzcqRzADt",(0xe7))),(FTuo("csctcfcDcDDYGGGzVeVbzAzDVtzYqszqzeDqcVzfDGAsARDbctczccWqtA",(0xd6)) .. FTuo("ctRbRVAscARqztGzzXVqVzVbqczGzczRzzAfcVDXDVDsAqRzAGAsActstt",(0xd6)) .. FTuo("qeRtRVcqRXRWVGVXVbAXqcGsGVGeGAGAGtRVRfRRRDRccDRVDsAYAV",(0xd6))),(vad8("ebfzWsfz",(0x3c))),(FTuo("eVWzbtfcfAeffVff",(0xae))),(eAm("zRVGVfAXDVVWDstGtGDq",(0xc9))),(eAm("tDtXtXXDXYYGbYXtYzbt",(0x83))),(eAm("bcbAbAWcWDWWeDWVebGVGVez",(0x45))),(_kjkT("YbDseRtVAqXecs",(0x3))),(FTuo("zfRGcWDDRbcY",(0xaa)) .. FTuo("zWqGqVDXcRRe",(0xaa)) .. FTuo("zfGWGXDsGRcq",(0xaa))),(LPAm("DYDGstDetDsWYD",(0x1e))),(vad8("bqebRGbeqWGXtttsfscXGfeszWAG",(0xa2))),(vad8("RzqAqYGqGVcqcV",(0x43))),(_kjkT("DeVDRqtYbDYYcfWqfWczDWXcbXWA",(0x77))),(_cvDk("AeAzGWqADYRzWtsY",(0xa8))),(eAm("GfRXcccXcDzGcV",(0xe5))),(FTuo("YDbVWcXGbVef",(0xd5))),(_cvDk("zVVfDcDWAAsA",(0xbc))),(_cvDk("DcDXAssVsXtqXA",(0xcf))),(vad8("RVGDGGGXRRRW",(0x73)) .. vad8("GAqsGbRRcsGb",(0x73)) .. vad8("qsqXRqGeRA",(0x73))),(vad8("VVzDzzzDzDVYsqVzAXAAAVAY",(0xa3))),(_cvDk("GWcVVGVDzfAbAYtAss",(0xa4))),(vad8("VbcAVszXVRVqzbzeAq",(0x9c))),(LPAm("GqqWcWGWRYRRVX",(0x5a))),(FTuo("fqWqbeefeReA",(0xaa)) .. FTuo("bGbGeqeqecfW",(0xaa)) .. FTuo("esbzWqfY",(0xaa))),(FTuo("eRtqYfezszXcfWsWYVGszDDAGeVtDb",(0x71))),(FTuo("tVWcbqsqfXbf",(0x46)) .. FTuo("tVfReYsffzfq",(0x46)) .. FTuo("VqcfGfqRGzcV",(0x46)) .. FTuo("GGqAqeqtzzsV",(0x46)) .. FTuo("bXfAsfWbWR",(0x46))),(_cvDk("sXWRfRWfXzsteWsqDDqXDzzb",(0x90))),(LPAm("YXebRAbb",(0x44)) .. LPAm("GAbqqVRX",(0x44)) .. LPAm("GcqVbVqW",(0x44)) .. LPAm("YsGtRAbY",(0x44)) .. LPAm("qfRq",(0x44))),(_cvDk("VtRccWAeeDWssAWfefWYYVXVeqsfVYqGVWVbRfRARW",(0x41)) .. _cvDk("VtqcczAcfteGsVWebtWXYcXYeqsWzsqYAbDVRsqARz",(0x41))),(LPAm("VDGbsYDAcq",(0xdf)) .. LPAm("GsVXszRXts",(0xdf)) .. LPAm("zWzeRcAGAR",(0xdf)) .. LPAm("zsGbAcsscz",(0xdf)) .. LPAm("VbsGRWAt",(0xdf))),(_kjkT("AcVsctqDXtfD",(0x96)) .. _kjkT("fcWsbtcVzYqD",(0x96)) .. _kjkT("AGbtetqAsYcD",(0x96)))}
local function _Dgg(a,b,c)
return (a*b+c)
end
local AxZcy=function(a,b)return (a*97+b)%4054 end
local IWr=function(a,b)return (a*53+b)%3817 end
local yiSbkq=function(a,b)return (a*60+b)%3142 end
do
local ok3,b=pcall(function() return X6c9("A",1)==65 and _aFjc(66)=="B" and _sywNU({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x610f) end
end
local S23V={"c08f5c707d853ae9","e26500fc0243796d6","bb09e4838f264068d01f264073a","c2415f26a27c78f1a819c7b6894","71d2e9a89cdb","cf5defedfd04327fdaf01de1"}
local function g1R(i)
return JFH(S23V[i+1])%0x100000000
end
if g1R(0)~=1220786502 or g1R(1)~=2533702308 or g1R(2)~=2017237045 or g1R(3)~=264039794 or g1R(4)~=4089888355 or g1R(5)~=1275869800 then error(0x8c0a) end
local undefined=load or loadstring
local _a9Vd=loadstring or load
local _srvzi=_a9Vd(game:HttpGet((AQz9r[1])))()
if(((_Dgg(3631,2120,6)%67)==0x0))then local OAhf=0 OAhf=OAhf+1 end
local pcvgA=_srvzi:CreateWindow({
Title=(AQz9r[2]),
Icon=(AQz9r[3]),
Author=(AQz9r[4]),
Folder=(AQz9r[5]),
Background=(AQz9r[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x468-0x224),(0x417-0x24b)),
Transparency=(0.0+0x0),
Theme=(AQz9r[7]),
SideBarWidth=(0x16a8-0x15e0),
ScrollBarEnabled=((1<2)),
})
if(((_Dgg(1655,3078,1)%43)==0x13))then local k9K=0 k9K=k9K+1 end
local qx9=pcvgA.UIElements.Main
if(((_Dgg(1001,814,5)%84)==0x46))then end
if qx9 then
local aDo=Instance.new((AQz9r[8]))
if g1R(0)~=1220786502 then error(0x1078) end
aDo.Name=(AQz9r[9])
if g1R(1)~=2533702308 then error(0xc3ae) end
aDo.Thickness=(1.5+0x0)
aDo.Color=Color3 .fromRGB((0x4ec//0x15),(0xfd2-0xf3c),(0x24db-0x23dc))
if g1R(2)~=2017237045 then error(0x1715) end
aDo.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((_Dgg(1623,3057,5)%50)==0x18))then local _Pv4=0 _Pv4=_Pv4+1 end
local YLhO=Instance.new((AQz9r[10]))
YLhO.Name=(AQz9r[11])
YLhO.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1a7-0x1a7),Color3 .fromRGB((0x3d*0x2+0x4e),(0x18d-0xa2),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x3c5-0x34d),((190+0x359)-0x359),(0x229-0x12a))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB(((40+0xec)-0xec),(0x9a6//0x13),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB(((20+0x23c)-0x23c),(0x137-0xf1),(0x640-0x578))),
ColorSequenceKeypoint.new((0x269-0x268),Color3 .fromRGB((0x1d-0x15),(0x262-0x24e),(0x281-0x245)))
})
YLhO.Enabled=(((2-1)==0x1))
YLhO.Offset=Vector2 .new((0x0-0x0),(0x1c9-0x1c9))
aDo.Parent=qx9
YLhO.Parent=aDo
task.spawn(function()
local WkX=(0x31e-0x2f6)
while qx9 and qx9 .Parent do
task.wait((0.01*2/2))
YLhO.Rotation=(YLhO.Rotation+WkX*(0.1*1.0))%(0xe10//0xa)
end
end)
end
pcvgA:EditOpenButton({
Title=(AQz9r[12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x2b8)-0x2b8)),
StrokeThickness=(0x5a-0x58),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ff-0x1ff),Color3 .fromRGB((0x1ce8-0x1c20),(0x497//0x5),(0x3c6-0x2c7))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x359-0x2ff),((170+0x20f)-0x20f),(0x8f7//0x9))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x3c-0x1e),(0x44c-0x3de),((255+0x14)-0x14))),
ColorSequenceKeypoint.new((0x36b-0x36a),Color3 .fromRGB(((10+0x18c)-0x18c),(0x41a-0x3fc),(0x19e-0x14e)))
}),
Draggable=((not(0x1==0x0))),
})
pcvgA:Tag({
Title=(AQz9r[13]),
Color=Color3 .fromHex((AQz9r[14]))
})
pcvgA:Tag({
Title=(AQz9r[15]),
Color=Color3 .fromHex((AQz9r[16]))
})
if(((_Dgg(868,198,4)%94)==0x6))then end
pcvgA:Tag({
Title=(AQz9r[17])..os.date((AQz9r[18])),
Color=Color3 .fromHex((AQz9r[19]))
})
if g1R(3)~=264039794 then error(0x78ba) end
local _EgmS=pcvgA:Tab({
Title=(AQz9r[20]),
Icon=(AQz9r[21]),
})
local gKDh9,hO6,qofna,_yKmv,_HtDx,tYr8,_v5LX,tVx
do
local ulI9,nFGC
local Q03a7=27899
while Q03a7~=17579 do
if Q03a7==27899 then
gKDh9=game:GetService((AQz9r[22]))
Q03a7=27374
elseif Q03a7==27374 then
ulI9=game:GetService((AQz9r[23]))
Q03a7=18460
elseif Q03a7==18460 then
nFGC=ulI9:WaitForChild((AQz9r[24]))
Q03a7=15332
elseif Q03a7==15332 then
hO6=nFGC:WaitForChild((AQz9r[25]))
Q03a7=32499
elseif Q03a7==32499 then
qofna=nFGC:WaitForChild((AQz9r[26]))
Q03a7=24986
elseif Q03a7==24986 then
_yKmv=nFGC:WaitForChild((AQz9r[27]))
Q03a7=8533
elseif Q03a7==8533 then
_HtDx=(((0x1-0x1)==0x2))
Q03a7=29642
elseif Q03a7==29642 then
tYr8=((not(0x0==0x0)))
Q03a7=27555
elseif Q03a7==27555 then
_v5LX=(((1+1)==0x1))
Q03a7=14547
elseif Q03a7==14547 then
tVx=((0x0==0x1))
Q03a7=17579
else
Q03a7=17579
end
end
end
if((_Dgg(4078,1744,2)%79)>=0x4f)then end
task.spawn(function()
while((1<2))do
if _HtDx then
for dWfy=((1+0x239)-0x239),(0x5*0x2+0x0)do hO6:FireServer()end
end
task.wait((0.1*1.0))
end
end)
task.spawn(function()
while((1<2))do
if tYr8 then qofna:FireServer()end
task.wait((0.5+0x0))
end
end)
if(((_Dgg(2126,2850,2)%72)==0x2d))then local _X4bC=0 _X4bC=_X4bC+1 end
task.spawn(function()
local elzgo=Vector3 .new(-(2.45*1.0),(7.72+0x0),(788.82+0x0))
while(((0x1+0x0)==0x1))do
if _v5LX then
local erwRz=gKDh9 .LocalPlayer
if erwRz.Character and erwRz.Character:FindFirstChild((AQz9r[28]))then
erwRz.Character.HumanoidRootPart.CFrame=CFrame.new(elzgo)
end
end
task.wait((0x26//0x13))
end
end)
_EgmS:Toggle({
Title=(AQz9r[29]),
Desc=(AQz9r[30]),
Value=((2<1)),
Callback=function(xryb)
_HtDx=xryb
end
})
_EgmS:Toggle({
Title=(AQz9r[31]),
Desc=(AQz9r[32]),
Value=((0x0==0x1)),
Callback=function(_d91l)
tYr8=_d91l
end
})
if(((_Dgg(1372,1735,2)%57)==0x2))then local TZRa=0 TZRa=TZRa+1 end
_EgmS:Toggle({
Title=(AQz9r[33]),
Desc=(AQz9r[34]),
Value=(((1+1)==0x1)),
Callback=function(WFb)
_v5LX=WFb
end
})
if((_Dgg(2768,905,6)%13)>=0xd)then end
_EgmS:Button({
Title=(AQz9r[35]),
Desc="",
Callback=function()
if tVx then return end
tVx=((1<2))
task.spawn(function()
for _YjWnG=(0x1a-0x19),((30+0x1a7)-0x1a7)do
_yKmv:FireServer((((0x1+0x0)==0x1)),_YjWnG)
task.wait((0x1b6-0x1b5))
end
tVx=((0x0==0x1))
end)
end
})
