--[[ This file is protected by ylw ]]
local _O58Wm,_dT6D,zJwe=string.byte,string.char,table.concat
local kMhkx=(function()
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
local function _O7cJi(s)
local h=0
for i=1,#s do h=(h*131+_O58Wm(s,i))%0x100000000 end
return h%0x100000000
end
local nBMcb={}
do local t="ctzYqXfbWDRsGVeA" for i=1,#t do nBMcb[_O58Wm(t,i)]=i-1 end end
local IMD={}
local function _m60Rc(s,k)
local c=IMD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_dT6D(kMhkx(nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)],(k+i*13)%256)) end
c=zJwe(o)
IMD[k..":"..s]=c
return c
end
local BD8lz={}
local function cttZL(s,k)
local c=BD8lz[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_dT6D((nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)]-(k+j*7)%256)%256) end
c=zJwe(o)
BD8lz[k..":"..s]=c
return c
end
local Man={}
local function ZHb(s,k)
local c=Man[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=kMhkx(nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)],(k*j)%256) o[j]=_dT6D((t%16)*16+(t-t%16)//16) end
c=zJwe(o)
Man[k..":"..s]=c
return c
end
local kkGRL={}
local function w08vM(s,k)
local c=kkGRL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_dT6D((nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)]+(k+i*5)%256)%256) end
c=zJwe(o)
kkGRL[k..":"..s]=c
return c
end
local _Arf={}
local function Cjk(s,k)
local c=_Arf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_dT6D(kMhkx(nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)],(k*2+i*3)%256)) end
c=zJwe(o)
_Arf[k..":"..s]=c
return c
end
local _T2tf={}
local function xZt(s,k)
local c=_T2tf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=nBMcb[_O58Wm(s,i*2-1)]*16+nBMcb[_O58Wm(s,i*2)] o[j]=_dT6D((255-((e-(k+j*9)%256))%256)) end
c=zJwe(o)
_T2tf[k..":"..s]=c
return c
end
local dqCbx={(xZt("qbzAYYtGtttsAAcYeeAceDtDGbVqsRAqesVbDXWAWzbDbG",(0xdc)) .. xZt("YWbzfsfcXXqGqYAqAfeceseecAGWsVGceGDVDRDRWzbAbX",(0xdc)) .. xZt("YfzDzqfttWtqtYAeYYesebefVtcfsDsAsDRGRcVcWYWbbA",(0xdc))),(ZHb("VtDYWbfztXXqqX",(0x81))),(_m60Rc("cbcGeDes",(0x65))),(w08vM("bbWDzsbAfVbY",(0xe6))),(xZt("sVGcAcRtDXDcRc",(0xe4))),(_m60Rc("cVcfcsAGeRDGDGeARRsYDYDGbqfGYXqsXRzAfccXcGcAeAebRGDsWfessssbWRDbzRfcbeXstfYqYfcfteXXeA",(0x58)) .. _m60Rc("cctYtsAAsfGsVzRDRYAXWeDDfcfDbebbXtzVYWYzcXtDezAqGzDsWcAVebeeVeGtYVzfzRtAcsbAbVtccYtV",(0x58))),(_m60Rc("YeefefGR",(0x6d))),(Cjk("fWcDtcYzYszYzqYb",(0x9d))),(Cjk("zVtecctVzWcRAYeseGeA",(0x36))),(Cjk("VeGbVfefAfAeAqGXGVVz",(0x44))),(xZt("sXszszRXRtDsWtRYbGfYfYWq",(0xbe))),(Cjk("zscAcqtfXYzAtG",(0x32))),(ZHb("csczqtVGGfzRWztRqb",(0x29)) .. ZHb("esRcftbVqfGRtcsWbb",(0x29))),(w08vM("ecAeeWAqVeeRVq",(0x3e))),(_m60Rc("RRecVYDYzcYebDtftbztbqXD",(0x42))),(xZt("cfAVVeVXGGGYVV",(0xf8))),(_m60Rc("tXqcDDAzRVsGVWVGeeWGeXGssfsD",(0xe3))),(Cjk("zeXbYGYtbRYbYWqq",(0x84))),(_m60Rc("WAWtAtDcRXRWsW",(0x9f))),(cttZL("YqqsWqYWqVfeYttAXRzWzYqX",(0x59))),(xZt("WfWXbDbV",(0xd7))),(ZHb("sAczbtbVGYAcVsXtDYGWtAbzcsfecX",(0x8b))),(_m60Rc("DXstDtWzDzfs",(0xba)) .. _m60Rc("RfRcWqWRRWbG",(0xba)) .. _m60Rc("RWRfWcWDDe",(0xba))),(_m60Rc("DGseWXDRbffRfA",(0xc1))),(ZHb("YceRsqzVVWWYWA",(0xda))),(ZHb("ARYszWWs",(0xef))),(_m60Rc("sGefGqDeczYVqbYstzzGXtXD",(0x47))),(w08vM("GbfsbbsWfRbDRDXYfWDRYbfX",(0x19)) .. w08vM("VtDDDYsWXYbGRWbDqcDRqqXD",(0x19)) .. w08vM("GbfRfesWbGqGRWbWXDDVYYfW",(0x19)) .. w08vM("GbbtWfsWXXWYsYbsbb",(0x19))),(ZHb("beRRAfzYqezD",(0xc)) .. ZHb("cAcDbfbzXAtR",(0xc)) .. ZHb("fRqfYzYAAR",(0xc))),(_m60Rc("DcRRstWfWzfffY",(0xb5))),(_m60Rc("YqtYezAWGXAVVeRqsD",(0x60))),(cttZL("VDRRAesfDfeDRqbAVYDtfbGt",(0xd2))),(cttZL("GRGbsXDs",(0x42)) .. cttZL("VzsWsYsz",(0x42)) .. cttZL("VzRRsqRe",(0x42)) .. cttZL("GXsWGzsW",(0x42)) .. cttZL("Re",(0x42))),(ZHb("sRDqscVRsbGcee",(0xcb))),(ZHb("ebbGcXtDDYtDGz",(0x97))),(_m60Rc("ffYfYeYecz",(0x29))),(xZt("RzRAqzfbftzbXebYcAqtXsAt",(0xd1))),(cttZL("GbGAsXscRARsRWDfbG",(0x23)) .. cttZL("GcssResWReRGWqWe",(0x23))),(Cjk("GDAsGGGsVYGAVe",(0x4c))),(xZt("ctAXeGAeeqGVez",(0x2f))),(_m60Rc("XRfzqGXVqV",(0xfc))),(xZt("bctzqAqzAW",(0xd8)) .. xZt("tebsfDcYXA",(0xd8)) .. xZt("fDqDcVfcqq",(0xd8)) .. xZt("YYYWAs",(0xd8))),(ZHb("cVDbtRfDztfsqYeVeqAe",(0xd9))),(Cjk("beXcXYXfXDXGXA",(0x2d))),(Cjk("DtRDszWYWsWbWzWR",(0xeb)) .. Cjk("WssYscDfsXWDDDDR",(0xeb))),(w08vM("zDXtqqYY",(0x1a)) .. w08vM("qAqsqcYf",(0x1a)) .. w08vM("YYqsqfqf",(0x1a)) .. w08vM("YtYVqDqf",(0x1a))),(_m60Rc("fDzfcVXRqcXz",(0x7f)) .. _m60Rc("fWzXcfXRqcqG",(0x7f)) .. _m60Rc("fDzsYVXfbtbz",(0x7f))),(Cjk("eYDRsVAGDWWfAXRVRRGYsXDG",(0x84))),(xZt("WYXezsfAqVtcfWXWAfYczGVb",(0xb8))),(cttZL("YDztbtqccqXGAszcqWezcsYYAfGXtV",(0x31))),(xZt("WYWeYGWfWzteXXfqcYYbqAeR",(0xc8))),(cttZL("WVWXszbsXtRcYWqXWbYbzWbqzztYXA",(0x71))),(Cjk("tAqGqseqDGseeGsVWbAzWDWfAWDzsW",(0x7b))),(cttZL("GYDRVVbGbWGRbbXAsYXzqXDeXDfzWD",(0x9d))),(cttZL("YWYYXeYczXqReYeqYfVWVWzt",(0x32))),(_m60Rc("tqDVsRGssARtRzVReVDqezYs",(0xef))),(w08vM("GqfsbesXXbXARfqfYVDqqfXX",(0x1f))),(cttZL("RzsbVRWfDWGXXVXVRAfXXDDe",(0xae))),(_m60Rc("RAVtVqDbGDcGbetzYDXRqRfzcYbVDA",(0x3d))),(Cjk("XXYGtzXqzAfRzVqXXDzsqVfq",(0xd8))),(xZt("DtWDqGbYWVzeWffDtbXbXfARYGYsVA",(0xbe))),(w08vM("RGbtbcDVqsfYWAXfYqbAYzzsfAYbts",(0x35))),(cttZL("RVWqGbfffzsqftqDDVYGzAWWqYqGbY",(0x87))),(w08vM("sbfzXfRWqRYVDWfbffWWXtqR",(0x2c))),(Cjk("AVGVVfVARARs",(0xd9)) .. Cjk("VGVGeDVtResc",(0xd9)) .. Cjk("eXVDGDGR",(0xd9)))}
local function ZQ28(a,b,c)
return (a*b+c)
end
local _IUp=function(a,b)return (a*55+b)%3100 end
local _lApDTJ=function(a,b)return (a*61+b)%1113 end
local _jkvor=function(a,b)return (a*61+b)%3905 end
do
local ok3,b=pcall(function() return _O58Wm("A",1)==65 and _dT6D(66)=="B" and zJwe({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf510) end
end
local _xJmjt={"3967ff1baaf394ddcf7b","bd2dd544d83ba3","6d449fb504794ad727","5be2e6f33c5c4b7c9","b355352d208090c035c","52d0c5cf9a2341387af6"}
local function lNSyY(i)
return _O7cJi(_xJmjt[i+1])%0x100000000
end
if lNSyY(0)~=3736529862 or lNSyY(1)~=712403218 or lNSyY(2)~=4203762097 or lNSyY(3)~=1506503881 or lNSyY(4)~=3266747962 or lNSyY(5)~=757857499 then error(0x6e7e) end
local undefined=load or loadstring
local _Lifz=loadstring or load
local _Ngu=_Lifz(game:HttpGet((dqCbx[1])))()
if lNSyY(0)~=3736529862 then error(0x7277) end
local goQz=_Ngu:CreateWindow({
Title=(dqCbx[2]),
Icon=(dqCbx[3]),
Author=(dqCbx[4]),
Folder=(dqCbx[5]),
Background=(dqCbx[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset(((580+0x31c)-0x31c),(0x361-0x195)),
Transparency=(0.0*1.0),
Theme=(dqCbx[7]),
SideBarWidth=(0x7d0-0x708),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((ZQ28(1257,1802,4)%13)==0x2))then local mcX=0 mcX=mcX+1 end
local dC4a=goQz.UIElements.Main
if lNSyY(1)~=712403218 then error(0x13fd) end
if dC4a then
local He7H=Instance.new((dqCbx[8]))
if(((ZQ28(918,3878,4)%45)==0x27))then end
He7H.Name=(dqCbx[9])
He7H.Thickness=(1.5*2/2)
He7H.Color=Color3 .fromRGB(((60+0x2c7)-0x2c7),((150+0x1e0)-0x1e0),(0x51*0x2+0x5d))
He7H.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local VIv=Instance.new((dqCbx[10]))
if(((ZQ28(2404,449,1)%59)==0x2))then local _iXm0=0 _iXm0=_iXm0+1 end
VIv.Name=(dqCbx[11])
if lNSyY(2)~=4203762097 then error(0x6ef0) end
VIv.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2b1-0x2b1),Color3 .fromRGB((0x1130//0x16),((235+0x76)-0x76),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB(((120+0x235)-0x235),((190+0x6c)-0x6c),(0x1a3-0xa4))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB(((40+0x98)-0x98),(0x2*0x2+0x7e),(0x478-0x379))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB(((20+0x2cc)-0x2cc),(0x2bc//0xa),(0x1b3-0xeb))),
ColorSequenceKeypoint.new((0xa-0x9),Color3 .fromRGB((0x58//0xb),(0x50-0x3c),(0x38c-0x350)))
})
VIv.Enabled=((not(0x1==0x0)))
VIv.Offset=Vector2 .new((0x0-0x0),(0x0-0x0))
He7H.Parent=dC4a
if lNSyY(3)~=1506503881 then error(0xdf67) end
VIv.Parent=He7H
if(((ZQ28(2932,228,1)%77)==0x26))then end
task.spawn(function()
local _P85l=(0x3e8//0x19)
while dC4a and dC4a.Parent do
task.wait((0.01*1.0))
VIv.Rotation=(VIv.Rotation+_P85l*(0.1*2/2))%((360+0x17c)-0x17c)
end
end)
end
if((ZQ28(1491,3513,3)%80)>=0x50)then end
goQz:EditOpenButton({
Title=(dqCbx[12]),
Icon="",
CornerRadius=UDim.new((0x294-0x294),(0x1f0-0x1e0)),
StrokeThickness=(0x1e0-0x1de),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x2a*0x2+0x74),(0x1608-0x151d),(0x6f9//0x7))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x168-0x10e),(0x1d*0x2+0x70),((255+0x196)-0x196))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x366-0x348),(0x101-0x93),(0x263-0x164))),
ColorSequenceKeypoint.new((0x14-0x13),Color3 .fromRGB(((10+0x339)-0x339),(0x384-0x366),(0x1c2-0x172)))
}),
Draggable=((1<2)),
})
goQz:Tag({
Title=(dqCbx[13]),
Color=Color3 .fromHex((dqCbx[14]))
})
goQz:Tag({
Title=(dqCbx[15]),
Color=Color3 .fromHex((dqCbx[16]))
})
goQz:Tag({
Title=(dqCbx[17])..os.date((dqCbx[18])),
Color=Color3 .fromHex((dqCbx[19]))
})
local kH0t=goQz:Tab({
Title=(dqCbx[20]),
Icon=(dqCbx[21])
})
kH0t:Toggle({
Title=(dqCbx[22]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(SQwNv)
getgenv().autousefood=SQwNv
task.spawn(function()
local EJTo9=game:GetService((dqCbx[23])):WaitForChild((dqCbx[24]),(0x2*0x2+0x1))
if not EJTo9 then return end
EJTo9=EJTo9:WaitForChild((dqCbx[25]),(0x41//0xd))
if not EJTo9 then return end
while getgenv().autousefood do
pcall(function()
EJTo9:FireServer((dqCbx[26]))
end)
task.wait((0.1*1.0))
end
end)
end
})
if(((ZQ28(1606,2560,6)%92)==0x14))then end
kH0t:Toggle({
Title=(dqCbx[27]),
Desc=(dqCbx[28]),
Default=(((0x1-0x1)==0x2)),
Callback=function(SDgyB)
getgenv().autosell=SDgyB
local W8j=nil
if W8j then task.cancel(W8j)end
if not SDgyB then return end
W8j=task.spawn(function()
local ubTm=game:GetService((dqCbx[29])):WaitForChild((dqCbx[30])):WaitForChild((dqCbx[31]))
while getgenv().autosell do
pcall(function()
ubTm:InvokeServer()
end)
task.wait(((1+0x2b9)-0x2b9))
end
end)
end
})
if((ZQ28(3574,1560,3)%63)>=0x3f)then end
kH0t:Toggle({
Title=(dqCbx[32]),
Desc="",
Default=((2<1)),
Callback=function(SQZJ8)
if _G.PunchLoop then
task.cancel(_G.PunchLoop)
_G.PunchLoop=nil
end
if not SQZJ8 then return end
_G.PunchLoop=task.spawn(function()
local _iJr=game:GetService((dqCbx[33])):WaitForChild((dqCbx[34]),(0x3c-0x37))
if not _iJr then return end
_iJr=_iJr:WaitForChild((dqCbx[35]),((5+0x25e)-0x25e))
if not _iJr then return end
while SQZJ8 do
pcall(function()
_iJr:FireServer((dqCbx[36]))
end)
task.wait((0.1*2/2))
end
end)
end
})
kH0t:Toggle({
Title=(dqCbx[37]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(o807M)
if _G.StompLoop then
task.cancel(_G.StompLoop)
_G.StompLoop=nil
end
if not o807M then return end
_G.StompLoop=task.spawn(function()
local PyvJH=game:GetService((dqCbx[38])):WaitForChild((dqCbx[39]),((5+0x22)-0x22))
if not PyvJH then return end
PyvJH=PyvJH:WaitForChild((dqCbx[40]),(0xb4//0x24))
if not PyvJH then return end
while o807M do
pcall(function()
PyvJH:FireServer((dqCbx[41]))
end)
task.wait((0.3+0x0))
end
end)
end
})
kH0t:Button({
Title=(dqCbx[42]),
Icon=(dqCbx[43]),
Color=Color3 .fromHex((dqCbx[44])),
Callback=function()
local Bb1=game.Players.LocalPlayer
local _i3qT=Bb1 .Character
if not _i3qT or not _i3qT:FindFirstChild((dqCbx[45]))then
return
end
local nmtp8={
CFrame.new((697.86*2/2),(1698.29+0x0),(2048.0*2/2)),
CFrame.new((718.67*2/2),(3287.09*2/2),(2079.9*2/2)),
CFrame.new((710.93*1.0),(5936.99*2/2),(2051.8*2/2)),
CFrame.new((721.18*1.0),(9169.49*2/2),(2051.66+0x0)),
CFrame.new((717.12+0x0),(12844.32*2/2),(2047.88+0x0)),
CFrame.new((713.28+0x0),(16592.55*1.0),(2061.3*2/2)),
CFrame.new((699.6+0x0),(21918.35+0x0),(2048.25*1.0)),
CFrame.new((722.07*2/2),(30300.52+0x0),(2046.58+0x0))
}
task.spawn(function()
for RTtT,Hhy9 in ipairs(nmtp8)do
local Lky=Bb1 .Character or Bb1 .CharacterAdded:Wait()
local czVdY=Lky:FindFirstChild((dqCbx[46]))
if not czVdY then break end
pcall(function()
czVdY.CFrame=Hhy9
end)
task.wait((1.5*2/2))
end
end)
end
})
if(((ZQ28(3622,786,5)%22)==0x2))then end
kH0t:Dropdown({
Title=(dqCbx[47]),
Values={(dqCbx[48]),(dqCbx[49]),(dqCbx[50]),(dqCbx[51]),(dqCbx[52]),(dqCbx[53]),(dqCbx[54]),(dqCbx[55])},
Value=(dqCbx[56]),
Callback=function(_x4Abh)
local _Qz0o={
[(dqCbx[57])]=CFrame.new((697.86*1.0),(1698.29+0x0),(2048.0*2/2)),
[(dqCbx[58])]=CFrame.new((718.67*2/2),(3287.09+0x0),(2079.9*1.0)),
[(dqCbx[59])]=CFrame.new((710.93*1.0),(5936.99*2/2),(2051.8*1.0)),
[(dqCbx[60])]=CFrame.new((721.18+0x0),(9169.49+0x0),(2051.66*2/2)),
[(dqCbx[61])]=CFrame.new((717.12*1.0),(12844.32*1.0),(2047.88*2/2)),
[(dqCbx[62])]=CFrame.new((713.28+0x0),(16592.55*1.0),(2061.3*1.0)),
[(dqCbx[63])]=CFrame.new((699.6*1.0),(21918.35+0x0),(2048.25*1.0)),
[(dqCbx[64])]=CFrame.new((722.07*1.0),(30300.52*2/2),(2046.58*1.0))
}
local _dtX=game.Players.LocalPlayer
local _Xz0=_dtX.Character
if not _Xz0 or not _Xz0:FindFirstChild((dqCbx[65]))then
return
end
local _NKVXt=_Qz0o[_x4Abh]
if _NKVXt then
pcall(function()
_Xz0 .HumanoidRootPart.CFrame=_NKVXt
end)
end
end
})
