--[[ This file is protected by ylw ]]
local IU9w,F7uU,_Gb6=string.byte,string.char,table.concat
local _ZRW8=(function()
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
local function _rIVx(s)
local h=0
for i=1,#s do h=(h*131+IU9w(s,i))%0x100000000 end
return h%0x100000000
end
local _OmaV={}
do local t="tcsRfVzAbDWYXqeG" for i=1,#t do _OmaV[IU9w(t,i)]=i-1 end end
local GwPe={}
local function _jOD(s,k)
local c=GwPe[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=F7uU(_ZRW8(_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)],(k+i*13)%256)) end
c=_Gb6(o)
GwPe[k..":"..s]=c
return c
end
local YR6={}
local function dQ1jk(s,k)
local c=YR6[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=F7uU((_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)]-(k+j*7)%256)%256) end
c=_Gb6(o)
YR6[k..":"..s]=c
return c
end
local XQb={}
local function _rTt(s,k)
local c=XQb[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_ZRW8(_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)],(k*j)%256) o[j]=F7uU((t%16)*16+(t-t%16)//16) end
c=_Gb6(o)
XQb[k..":"..s]=c
return c
end
local _IRHez={}
local function _dSMt7(s,k)
local c=_IRHez[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=F7uU((_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)]+(k+i*5)%256)%256) end
c=_Gb6(o)
_IRHez[k..":"..s]=c
return c
end
local kjT={}
local function _ZLK(s,k)
local c=kjT[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=F7uU(_ZRW8(_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)],(k*2+i*3)%256)) end
c=_Gb6(o)
kjT[k..":"..s]=c
return c
end
local _ZmfYL={}
local function U9u(s,k)
local c=_ZmfYL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_OmaV[IU9w(s,i*2-1)]*16+_OmaV[IU9w(s,i*2)] o[j]=F7uU((255-((e-(k+j*9)%256))%256)) end
c=_Gb6(o)
_ZmfYL[k..":"..s]=c
return c
end
local _c2s={(U9u("WeDzDWbRAbbszzzWVVVAVtbtseRYscVYVsReGXGzeDeteR",(0x43)) .. U9u("DGqDqsXAYXYRWWVYVqfAVsVVAzsGsfsAVRtftctceDezqX",(0x43)) .. U9u("DqDtbYXbAGAYAWzVDWVsfefqRbzqstszstcRtARAeWeeez",(0x43))),(U9u("AqbtYtzcVVVtzt",(0xa4))),(_ZLK("VbfRVzff",(0x95))),(_rTt("sRbtWGsbbYsb",(0xe))),(_dSMt7("zXbtAGAAsXztzA",(0xdb))),(_dSMt7("YAYeYDYtWeAtztVYbebYDcbtbbAtRAzAze",(0xac)) .. _dSMt7("YXADDeWVYfWsWbVqVbVRfXbsAXzGAbRRAc",(0xac)) .. _dSMt7("YtXcAfYsWtDXWfVYbGbAAeAXbzRqAzzVzb",(0xac)) .. _dSMt7("YqADWeWqDXDqDzbYbYDcDfbzAGAqzWzbVe",(0xac)) .. _dSMt7("btbcAeAzzYzYzWzfVYVAVtfWfXRXADAszz",(0xac))),(_jOD("RAecGGGc",(0x66))),(_ZLK("YtWcYbDWbRDYDXDG",(0x71))),(dQ1jk("DeDqDWDzDczDAfAqzqRX",(0xf3))),(_ZLK("fbzDzfVffbfbfzVAVYfX",(0x8d))),(_dSMt7("beYRYAWsAGWVbGbqbqbfbbbD",(0xaf))),(_rTt("sbGDVbseWtAsqz",(0x12))),(dQ1jk("XDYGGDWGYzeADAAVqt",(0xe3)) .. dQ1jk("XYWDGYXVYeeVWeDGXG",(0xe3))),(dQ1jk("VAzcfDVRRYfVcY",(0xf1))),(U9u("DRzGsYVYfscszWfYGVftsYqYcDsYXt",(0x9e))),(U9u("qfXYWXWRDWDcWY",(0xc6))),(_jOD("RbVAzfecDbDRXqWGGRYYXbqbfRWz",(0xd0))),(_jOD("zXtGfeVVctWAYsXt",(0x3c))),(_rTt("VcbzAYYbDWXVDc",(0xa3))),(_jOD("XzbGDzWRqAGYDAqqtzAqtbss",(0x16))),(dQ1jk("RXRRRsRbsqcDttcfcfeW",(0x91))),(_dSMt7("zcAYbD",(0xdc))),(_ZLK("AesGsXsWsqsRRbRX",(0x9d))),(_rTt("cqsAYbWfbcqGARAYXsGGqVfD",(0x17))),(dQ1jk("AtzAzzzXzcfqRffbfbce",(0xc5))),(_dSMt7("ssfWfWfVRbsX",(0x1b))),(_dSMt7("eDcttYtRGzGXGGGc",(0x55))),(dQ1jk("ResGbffRRfzGsDsDVYtqeAfDtfccRt",(0x44))),(_ZLK("RGtVcqsVcXtetDeYezeq",(0x35))),(_rTt("VWbXDeecqsVz",(0xe2))),(_dSMt7("sWVcfXffRARqftRs",(0x14))),(dQ1jk("DeAXXAztVYYczfReWtVYzbbA",(0x9b))),(_dSMt7("RVVRfAsARfRXRYsDcecY",(0x18))),(_jOD("YsbGzYADfAVD",(0xe3))),(_jOD("zDVbsYRqRWtftGeY",(0x1d))),(dQ1jk("YRGsDcDtqXbtDzXADczAYf",(0xc6)) .. dQ1jk("XtWteRAWAXqcAGADYWVe",(0xc6))),(dQ1jk("XbcRXeWDGqYYDceY",(0xfc)) .. dQ1jk("cWfqVGRGqRDbeGYe",(0xfc)) .. dQ1jk("YbXAtqWfDeGzXzWR",(0xfc)) .. dQ1jk("XDcRWGYYGeDcDReD",(0xfc)) .. dQ1jk("qsXYeebG",(0xfc))),(_ZLK("tGtetfcctecXts",(0x2e))),(_ZLK("XGqVXqGVXXqeqDqYqzqq",(0xcd))),(_jOD("tsRRtqtteRecqR",(0x45))),(U9u("DsbfAVzqAcVXfYzG",(0xaf))),(_jOD("etXtWGWe",(0x9b)) .. _jOD("XzqWWYWY",(0x9b)) .. _jOD("GWqWWqYY",(0x9b)) .. _jOD("GbqfYtYY",(0x9b))),(U9u("VsfzRqfG",(0x9b))),(_rTt("btDYWsbqefGq",(0x79))),(dQ1jk("cecVGqeVGRGWecYY",(0x72))),(_ZLK("YfGbqcbtXfXebDGzeWDeefeq",(0x2d))),(_jOD("DqWDbAWVzzzszYfRVfsc",(0xc2))),(_dSMt7("VsAszVVGVbzfVWVb",(0xf2))),(_jOD("fcRDcessfc",(0x97)) .. _jOD("ttVbtVfGRc",(0x97)) .. _jOD("RRcDDzsezz",(0x97)) .. _jOD("tWVzcsVWGc",(0x97))),(_dSMt7("WRXcYVDVWsWWWDDAbXbD",(0xaa))),(_ZLK("tfszRGsAtsRDReRzRbcs",(0x21))),(dQ1jk("qYtzsbqbGscsYfWGGe",(0x12)))}
local function BdL(a,b,c)
return (a*b+c)
end
local _Ck6=function(a,b)return ((a+b)*84)%818 end
local _FJxB=function(a,b)return ((a+b)*41)%1497 end
local _pLiF3a=function(a,b)return (a*90+b)%3330 end
do
local ok3,b=pcall(function() return IU9w("A",1)==65 and F7uU(66)=="B" and _Gb6({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x293b) end
end
local b3B={"39741593fb70d984a2c0","6697d4c3c45e9","e92296db1a29436b4de8c0","fdd0a76c2b74a9e4de78de8f","ea5cf0925f706353ec2c6145"}
local function MzO61(i)
return _rIVx(b3B[i+1])%0x100000000
end
if MzO61(0)~=956377401 or MzO61(1)~=1646195510 or MzO61(2)~=1154146965 or MzO61(3)~=944364974 or MzO61(4)~=4212343065 then error(0xd50a) end
local undefined=load or loadstring
local _rGBLQ=loadstring or load
local w4cbk=_rGBLQ(game:HttpGet((_c2s[1])))()
if MzO61(0)~=956377401 then error(0xc04f) end
local tEO=w4cbk:CreateWindow({
Title=(_c2s[2]),
Icon=(_c2s[3]),
Author=(_c2s[4]),
Folder=(_c2s[5]),
Background=(_c2s[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0x1fb8//0xe),(0x67*0x2+0xfe)),
Transparency=(0.0*2/2),
Theme=(_c2s[7]),
SideBarWidth=((200+0x2f7)-0x2f7),
ScrollBarEnabled=((1<2)),
})
if((BdL(744,413,5)%49)>=0x31)then end
local wUy=tEO.UIElements.Main
if wUy then
local JSSd=Instance.new((_c2s[8]))
if(((BdL(1699,2585,5)%40)==0x3))then end
JSSd.Name=(_c2s[9])
if(((BdL(3948,2504,6)%45)==0xc))then local k9V=0 k9V=k9V+1 end
JSSd.Thickness=(1.5+0x0)
if(((BdL(1865,1684,5)%94)==0x55))then local t1B4=0 t1B4=t1B4+1 end
JSSd.Color=Color3 .fromRGB((0x6*0x2+0x30),(0x2f*0x2+0x38),(0x1ce3-0x1be4))
if((BdL(3222,1675,1)%32)>=0x20)then end
JSSd.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _bTX2=Instance.new((_c2s[10]))
if MzO61(1)~=1646195510 then error(0x799d) end
_bTX2 .Name=(_c2s[11])
if((BdL(2621,3845,2)%84)>=0x54)then end
_bTX2 .Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f4-0x2f4),Color3 .fromRGB((0x339-0x271),(0x92e//0xa),((255+0x217)-0x217))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x11a-0xa2),((190+0x2db)-0x2db),(0x117-0x18))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x36d-0x345),(0xc7-0x45),(0x19e6//0x1a))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x7*0x2+0x6),(0x7a-0x34),(0x1fe-0x136))),
ColorSequenceKeypoint.new((0x306-0x305),Color3 .fromRGB((0x10-0x8),(0x27a-0x266),(0x528-0x4ec)))
})
if(((BdL(2668,1126,4)%42)==0xc))then local bxi=0 bxi=bxi+1 end
_bTX2 .Enabled=((1<2))
_bTX2 .Offset=Vector2 .new(((0+0x23f)-0x23f),((0+0x128)-0x128))
if((BdL(3355,683,5)%87)>=0x57)then end
JSSd.Parent=wUy
_bTX2 .Parent=JSSd
if(((BdL(1775,1722,1)%64)==0x2c))then end
task.spawn(function()
local h3WP=((40+0x2ce)-0x2ce)
while wUy and wUy.Parent do
task.wait((0.01*2/2))
_bTX2 .Rotation=(_bTX2 .Rotation+h3WP*(0.1*1.0))%(0x3c5-0x25d)
end
end)
end
if((BdL(2550,390,3)%86)>=0x56)then end
tEO:EditOpenButton({
Title=(_c2s[12]),
Icon="",
CornerRadius=UDim.new((0x2ea-0x2ea),(0x180//0x18)),
StrokeThickness=(0x124-0x122),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x76)-0x76),Color3 .fromRGB(((200+0xa2)-0xa2),(0x154-0x69),((255+0x1bc)-0x1bc))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x273-0x219),(0x10f-0x65),(0x11b-0x1c))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x8*0x2+0xe),(0x14a-0xdc),(0x3e5-0x2e6))),
ColorSequenceKeypoint.new((0x2e6-0x2e5),Color3 .fromRGB((0x122-0x118),(0x1b0-0x192),(0x1a2-0x152)))
}),
Draggable=((not(0x1==0x0))),
})
if((BdL(207,2596,4)%75)>=0x4b)then end
tEO:Tag({
Title=(_c2s[13]),
Color=Color3 .fromHex((_c2s[14]))
})
tEO:Tag({
Title=(_c2s[15]),
Color=Color3 .fromHex((_c2s[16]))
})
tEO:Tag({
Title=(_c2s[17])..os.date((_c2s[18])),
Color=Color3 .fromHex((_c2s[19]))
})
local hfpn={}
Tab100:Toggle({
Title=(_c2s[20]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(PSvQf)
if PSvQf then
local WUP
WUP=game:GetService((_c2s[21])).RenderStepped:Connect(function()
local dHHon=game.Players.LocalPlayer
if dHHon and dHHon.Character then
local _FPzZ=dHHon.Character:FindFirstChild((_c2s[22]))
if _FPzZ and _FPzZ:FindFirstChild((_c2s[23]))then
_FPzZ.Cooldown.Value=((0+0xd6)-0xd6)
end
end
end)
hfpn[(0xa9-0xa8)]=WUP
else
if hfpn[(0xd-0xc)]then
hfpn[((1+0x11)-0x11)]:Disconnect()
hfpn[((1+0x27c)-0x27c)]=nil
end
end
end
})
if(((BdL(2960,2232,1)%65)==0x3d))then local oycc=0 oycc=oycc+1 end
local _QHrG={}
Tab100:Toggle({
Title=(_c2s[24]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(hOz8)
if hOz8 then
local b4Z
b4Z=game:GetService((_c2s[25])).RenderStepped:Connect(function()
local _LWBM=game.Players.LocalPlayer
if _LWBM and _LWBM.Character then
local _Bwm=_LWBM.Character:FindFirstChild((_c2s[26]))
if _Bwm and _Bwm:FindFirstChild((_c2s[27]))then
_Bwm.Cooldown.Value=(0xe3-0xe3)
end
end
end)
_QHrG[(0x1f8-0x1f7)]=b4Z
else
if _QHrG[(0x312-0x311)]then
_QHrG[(0x22a-0x229)]:Disconnect()
_QHrG[(0xc1-0xc0)]=nil
end
end
end
})
if(((BdL(837,134,5)%76)==0x41))then end
local cCe={}
if(((BdL(1963,3740,1)%74)==0x1c))then end
Tab100:Toggle({
Title=(_c2s[28]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(eVdJ)
if eVdJ then
local F5Xbb
F5Xbb=game:GetService((_c2s[29])).RenderStepped:Connect(function()
local _fYhWD=game.Players.LocalPlayer
if _fYhWD and _fYhWD.Character then
local _NKC=_fYhWD.Character:FindFirstChild((_c2s[30]))
if _NKC and _NKC:FindFirstChild((_c2s[31]))then
_NKC.Cooldown.Value=(0x0-0x0)
end
end
end)
cCe[((1+0x2c3)-0x2c3)]=F5Xbb
else
if cCe[(0xa-0x9)]then
cCe[(0x95-0x94)]:Disconnect()
cCe[(0x26a-0x269)]=nil
end
end
end
})
local irUUl={}
Tab100:Toggle({
Title=(_c2s[32]),
Desc="",
Value=((2<1)),
Callback=function(IfwWV)
if IfwWV then
local OoG
OoG=game:GetService((_c2s[33])).RenderStepped:Connect(function()
local _GBlf5=game.Players.LocalPlayer
if _GBlf5 and _GBlf5 .Character then
local jB8=_GBlf5 .Character:FindFirstChild((_c2s[34]))
if jB8 and jB8:FindFirstChild((_c2s[35]))then
jB8 .Cooldown.Value=(0x93-0x93)
end
end
end)
irUUl[(0x20e-0x20d)]=OoG
else
if irUUl[(0x37e-0x37d)]then
irUUl[((1+0x12b)-0x12b)]:Disconnect()
irUUl[(0x27e-0x27d)]=nil
end
end
end
})
if((BdL(1789,3843,4)%30)>=0x1e)then end
local fMBKa=nil
if(((BdL(1799,461,5)%25)==0x1))then end
Tab100:Toggle({
Title=(_c2s[36]),
Desc=(_c2s[37]),
Value=(((0x1-0x1)==0x2)),
Callback=function(wfjqF)
if wfjqF then
local DN0O=game:GetService((_c2s[38])).LocalPlayer
local KVG=(0x218-0x20f)
fMBKa=game:GetService((_c2s[39])).RenderStepped:Connect(function()
local _YVleT=game:GetService((_c2s[40])):GetPlayers()
for M17S=(0xc-0xa),#_YVleT do
local VdR4=_YVleT[M17S].Character
if VdR4 and VdR4:FindFirstChild((_c2s[41]))and VdR4 .Humanoid.Health>(0xd3-0xd3)
and VdR4:FindFirstChild((_c2s[42]))
and DN0O:DistanceFromCharacter(VdR4 .HumanoidRootPart.Position)<=KVG then
local fX1=DN0O.Character and DN0O.Character:FindFirstChildOfClass((_c2s[43]))
if fX1 and fX1:FindFirstChild((_c2s[44]))then
fX1:Activate()
for mh8,R5BHG in next,VdR4:GetChildren()do
if R5BHG:IsA((_c2s[45]))then
firetouchinterest(fX1 .Handle,R5BHG,(0x0-0x0))
firetouchinterest(fX1 .Handle,R5BHG,((1+0xdc)-0xdc))
end
end
end
end
end
end)
else
if fMBKa then
fMBKa:Disconnect()
fMBKa=nil
end
end
end
})
local _SPrA=nil
Tab100:Toggle({
Title=(_c2s[46]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_gfZlv)
if _gfZlv then
_SPrA=game:GetService((_c2s[47])).RenderStepped:Connect(function()
for Ezj,cn3C in pairs(game.workspace:GetDescendants())do
if string.find(cn3C.Name,(_c2s[48]))then
cn3C:Destroy()
end
end
end)
else
if _SPrA then
_SPrA:Disconnect()
_SPrA=nil
end
end
end
})
if(((BdL(3517,257,5)%65)==0x16))then local _y3s=0 _y3s=_y3s+1 end
local _f1fZu=nil
if(((BdL(2222,850,5)%85)==0xc))then local Nw45=0 Nw45=Nw45+1 end
Tab100:Toggle({
Title=(_c2s[49]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_etyNm)
if _etyNm then
_f1fZu=game:GetService((_c2s[50])).RenderStepped:Connect(function()
for _pXdMm,_woYEA in pairs(game.workspace:GetDescendants())do
if string.find(_woYEA.Name,(_c2s[51]))then
_woYEA:Destroy()
end
end
end)
else
if _f1fZu then
_f1fZu:Disconnect()
_f1fZu=nil
end
end
end
})
Tab100:Button({
Title=(_c2s[52]),
Desc="",
Callback=function()
pcall(function()
workspace.Map.AntiHack:Destroy()
end)
pcall(function()
game.Players.LocalPlayer.Character.AntiFly:Destroy()
end)
end
})
