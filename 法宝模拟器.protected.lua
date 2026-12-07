--[[ This file is protected by ylw ]]
local Hnybt,Yoru,_Gv4up=string.byte,string.char,table.concat
local _ZyZ=(function()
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
local function _OX9y(s)
local h=0
for i=1,#s do h=(h*131+Hnybt(s,i))%0x100000000 end
return h%0x100000000
end
local _agsBB={}
do local t="eYbzWAVDRGfsctqX" for i=1,#t do _agsBB[Hnybt(t,i)]=i-1 end end
local r5f39={}
local function SLDd(s,k)
local c=r5f39[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Yoru(_ZyZ(_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)],(k+i*13)%256)) end
c=_Gv4up(o)
r5f39[k..":"..s]=c
return c
end
local jJb6A={}
local function _GZpiY(s,k)
local c=jJb6A[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=Yoru((_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)]-(k+j*7)%256)%256) end
c=_Gv4up(o)
jJb6A[k..":"..s]=c
return c
end
local _DuPm={}
local function _CIPDJ(s,k)
local c=_DuPm[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_ZyZ(_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)],(k*j)%256) o[j]=Yoru((t%16)*16+(t-t%16)//16) end
c=_Gv4up(o)
_DuPm[k..":"..s]=c
return c
end
local J65I={}
local function _JaZ(s,k)
local c=J65I[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Yoru((_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)]+(k+i*5)%256)%256) end
c=_Gv4up(o)
J65I[k..":"..s]=c
return c
end
local bTQAf={}
local function vE2FS(s,k)
local c=bTQAf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Yoru(_ZyZ(_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)],(k*2+i*3)%256)) end
c=_Gv4up(o)
bTQAf[k..":"..s]=c
return c
end
local j3b={}
local function tjmv(s,k)
local c=j3b[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_agsBB[Hnybt(s,i*2-1)]*16+_agsBB[Hnybt(s,i*2)] o[j]=Yoru((255-((e-(k+j*9)%256))%256)) end
c=_Gv4up(o)
j3b[k..":"..s]=c
return c
end
local _q2Sn={(_JaZ("cVctcRsXstDXVXVffRGbfzAARGRVRcDsRzVsDGDbAXVDAzAfAWAAWYWAWVXsbszbbsqRet",(0x9d)) .. _JaZ("cztbcecVDsDVDYVfVzVeGqRcRRGeWDDsDzVfVRDbbGVbAYAWAWYeWGzRzszsXVzDzVbt",(0x9d))),(vE2FS("DzbDbcbqVsYDzW",(0x1e))),(_CIPDJ("YDsbfXYs",(0x4c))),(tjmv("fRffGWqWRbGe",(0xea))),(vE2FS("szVDVcVqbsADDW",(0x7e))),(tjmv("RWsWVDVsVzWtRDzVWzbGVzYfYXeqeWzVbsbbYGcfccsVcYcWqAGqGzGVcbRAVGVtARAfAzRbDGVAbzYtYeeDef",(0x6a)) .. tjmv("DcVcVYGfRVRWDfVXVDAfAeWsWDzRbcbAbbqstttDcesffXGtGcGqGfRsReDtVRVzGWWcWRWDzbVDYfbeYfet",(0x6a))),(_GZpiY("qAqActfG",(0x5e))),(_CIPDJ("RVVebfcAfXtsVefX",(0xfa))),(vE2FS("qAcVtRtAqecbcstztWfD",(0xd2))),(SLDd("VbetYVbcefYcqcXDXYtR",(0x2a))),(_JaZ("bfWXAzzqYsWYbsbGbGbebWbA",(0x13))),(vE2FS("sDGsVRVbbDAzVR",(0x7c))),(SLDd("cYsetqfV",(0x1a)) .. SLDd("GDGVfWqf",(0x1a)) .. SLDd("RetYqXXR",(0x1a)) .. SLDd("cYRcXGfG",(0x1a)) .. SLDd("fGGt",(0x1a))),(_JaZ("GRsVfefcGVfbRc",(0x86))),(vE2FS("YsszGVqzfDGYqGsfsWXqGeRYcWstRX",(0xfd))),(_GZpiY("ARAYVeAGAbWsbY",(0xf7))),(_JaZ("fVDGWfGDzVzARGzAWXDtbVzqsXfe",(0x3a))),(_JaZ("ADRVAAWRRsWVzGDz",(0xc9))),(SLDd("cGcXzzAbAsVqDf",(0xdd))),(_GZpiY("cDccGDfqsWffDD",(0x2d))),(_JaZ("ftsfsffs",(0xa5)) .. _JaZ("fsGffsRs",(0xa5)) .. _JaZ("cRsbszsV",(0xa5)) .. _JaZ("cWfWfXsG",(0xa5)) .. _JaZ("sXcYce",(0xa5))),(tjmv("sbsRVzfefsWDRzDzbcVcAbYbAGzbXV",(0xd4))),(SLDd("eVXAqeqqct",(0x68))),(_GZpiY("AfbGRRbqYtDzbqeGAtYsXYWs",(0x5c))),(vE2FS("tXstGDfAcGqqfXtRXGsscqtq",(0x9a)))}
local function fMG(a,b,c)
return (a*b+c)
end
local cU0MIy=function(a,b)return (a*82+b)%3385 end
local Qbz5om=function(a,b)return ((a+b)*30)%2617 end
local TabV9=function(a,b)return ((a+b)*47)%3495 end
do
local ok3,b=pcall(function() return Hnybt("A",1)==65 and Yoru(66)=="B" and _Gv4up({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3352) end
end
local Qg4={"8523026c0583020efa2304c9a","1653204471980eef117","ee8856edd4bd57a8c1","70f20c0d15924be8ff","9048efc58f71"}
local function Nm75Z(i)
return _OX9y(Qg4[i+1])%0x100000000
end
if Nm75Z(0)~=33597867 or Nm75Z(1)~=3776456399 or Nm75Z(2)~=3956005281 or Nm75Z(3)~=1668893922 or Nm75Z(4)~=776990790 then error(0x3621) end
local undefined=load or loadstring
local _M73J=loadstring or load
local _EGA=_M73J(game:HttpGet((_q2Sn[1])))()
local mE5=_EGA:CreateWindow({
Title=(_q2Sn[2]),
Icon=(_q2Sn[3]),
Author=(_q2Sn[4]),
Folder=(_q2Sn[5]),
Background=(_q2Sn[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x2684//0x11),(0xbc*0x2+0x54)),
Transparency=(0.0+0x0),
Theme=(_q2Sn[7]),
SideBarWidth=(0x435-0x36d),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _tp42=mE5 .UIElements.Main
if _tp42 then
local _wYG=Instance.new((_q2Sn[8]))
_wYG.Name=(_q2Sn[9])
if(((fMG(3143,4029,5)%63)==0x3a))then end
_wYG.Thickness=(1.5*2/2)
if(((fMG(2396,2140,1)%26)==0x4))then end
_wYG.Color=Color3 .fromRGB((0x5*0x2+0x32),(0x122a//0x1f),(0xbf4-0xaf5))
if Nm75Z(0)~=33597867 then error(0xc661) end
_wYG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if Nm75Z(1)~=3776456399 then error(0x36d5) end
local _T61K=Instance.new((_q2Sn[10]))
if(((fMG(2006,3357,1)%40)==0x8))then local _tr1K=0 _tr1K=_tr1K+1 end
_T61K.Name=(_q2Sn[11])
_T61K.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x154-0x154),Color3 .fromRGB((0x19c8//0x21),(0x210c//0x24),(0x12*0x2+0xdb))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x348-0x2d0),(0x3*0x2+0xb8),(0x33d-0x23e))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x4d8-0x4b0),(0x202-0x180),(0x24db//0x25))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x261-0x24d),(0x198-0x152),(0x1a90-0x19c8))),
ColorSequenceKeypoint.new((0x59-0x58),Color3 .fromRGB(((8+0xec)-0xec),(0x2d3-0x2bf),(0x8ac-0x870)))
})
_T61K.Enabled=(((2-1)==0x1))
if((fMG(1205,266,3)%44)>=0x2c)then end
_T61K.Offset=Vector2 .new((0x36a-0x36a),(0x14d-0x14d))
if(((fMG(1065,3896,2)%59)==0x23))then end
_wYG.Parent=_tp42
_T61K.Parent=_wYG
task.spawn(function()
local XBfEV=(0xa*0x2+0x14)
while _tp42 and _tp42 .Parent do
task.wait((0.01*1.0))
_T61K.Rotation=(_T61K.Rotation+XBfEV*(0.1*2/2))%(0x2d0-0x168)
end
end)
end
mE5:EditOpenButton({
Title=(_q2Sn[12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x150-0x140)),
StrokeThickness=(0x8//0x4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2e9-0x2e9),Color3 .fromRGB((0x1068-0xfa0),(0x23*0x2+0xa5),(0x28b-0x18c))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x365-0x30b),(0x25b-0x1b1),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x5a//0x3),((110+0x371)-0x371),(0x2ac-0x1ad))),
ColorSequenceKeypoint.new((0x25f-0x25e),Color3 .fromRGB(((10+0x160)-0x160),(0x261-0x243),(0x3ba-0x36a)))
}),
Draggable=(((2-1)==0x1)),
})
if Nm75Z(2)~=3956005281 then error(0xaf16) end
mE5:Tag({
Title=(_q2Sn[13]),
Color=Color3 .fromHex((_q2Sn[14]))
})
if((fMG(4086,3792,6)%11)>=0xb)then end
mE5:Tag({
Title=(_q2Sn[15]),
Color=Color3 .fromHex((_q2Sn[16]))
})
mE5:Tag({
Title=(_q2Sn[17])..os.date((_q2Sn[18])),
Color=Color3 .fromHex((_q2Sn[19]))
})
_G.farmNearest=(((1+1)==0x1))
_G.autoCollect=((not(0x0==0x0)))
if Nm75Z(3)~=1668893922 then error(0xa339) end
local hdtI=game.Players.LocalPlayer.Character.HumanoidRootPart
function getNear()
if Nm75Z(4)~=776990790 then error(0x8a96) end
local kp1In
local auh=math.huge
for _SiZm,_CA9j in pairs(workspace.Fight.ClientChests:GetChildren())do
local _C3f9C=(hdtI.Position-_CA9j.Root.Position).Magnitude
if _C3f9C<auh then
kp1In=_CA9j
if(((fMG(1827,3651,6)%57)==0x1a))then end
auh=_C3f9C
end
end
return kp1In
end
local function XNc7()
if((fMG(933,2653,4)%64)>=0x40)then end
return game:GetService((_q2Sn[20])):FindFirstChild((_q2Sn[21]))
end
local function F8Zp()
if Nm75Z(0)~=33597867 then error(0xe4db) end
local _Pexo=XNc7()
if((fMG(1292,3940,1)%15)>=0xf)then end
if _Pexo then
_Pexo.Enabled=not _Pexo.Enabled
end
end
if Nm75Z(1)~=3776456399 then error(0x94b2) end
local kbSx=mE5:Tab({
Title=(_q2Sn[22]),
Icon=(_q2Sn[23]),
})
if Nm75Z(2)~=3956005281 then error(0x6679) end
kbSx:Toggle({
Title=(_q2Sn[24]),
Desc="",
Value=((0x0==0x1)),
Callback=function(nimW)
_G.farmNearest=nimW
spawn(function()
while task.wait()do
if not _G.farmNearest then break end
pcall(function()
local J4S9F=getNear()
if J4S9F and J4S9F.Root then
hdtI.CFrame=J4S9F.Root.CFrame*CFrame.new((0x23c-0x23c),(0x186-0x186),(0x2*0x2+0x6))
wait((0.2+0x0))
workspace.Fight.Events.FightAttack:InvokeServer((0x0-0x0),J4S9F.Name)
repeat
task.wait()
hdtI.CFrame=J4S9F.Root.CFrame*CFrame.new(((0+0x14b)-0x14b),(0x327-0x327),((10+0xdd)-0xdd))
until J4S9F.Root==nil or not _G.farmNearest
end
end)
end
end)
end
})
if Nm75Z(3)~=1668893922 then error(0xba65) end
kbSx:Toggle({
Title=(_q2Sn[25]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_hRN)
_G.autoCollect=_hRN
spawn(function()
while task.wait()do
if not _G.autoCollect then break end
for Av2,yjyfr in pairs(workspace.Rewards:GetChildren())do
if yjyfr then
yjyfr.CFrame=hdtI.CFrame
end
end
end
end)
end
})
