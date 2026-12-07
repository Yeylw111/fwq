--[[ This file is protected by ylw ]]
local _nVsXl,_pFDP7,_JLLN=string.byte,string.char,table.concat
local E3Xt=(function()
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
local function _K3Z09(s)
local h=0
for i=1,#s do h=(h*131+_nVsXl(s,i))%0x100000000 end
return h%0x100000000
end
local nyPmD={}
do local t="bfRDtcGVzqeXYAsW" for i=1,#t do nyPmD[_nVsXl(t,i)]=i-1 end end
local sbRAG={}
local function _Asx(s,k)
local c=sbRAG[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_pFDP7(E3Xt(nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)],(k+i*13)%256)) end
c=_JLLN(o)
sbRAG[k..":"..s]=c
return c
end
local _xCd={}
local function _UsAdL(s,k)
local c=_xCd[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_pFDP7((nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)]-(k+j*7)%256)%256) end
c=_JLLN(o)
_xCd[k..":"..s]=c
return c
end
local vuus={}
local function Ef2T(s,k)
local c=vuus[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=E3Xt(nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)],(k*j)%256) o[j]=_pFDP7((t%16)*16+(t-t%16)//16) end
c=_JLLN(o)
vuus[k..":"..s]=c
return c
end
local _gRpR={}
local function ha8m(s,k)
local c=_gRpR[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_pFDP7((nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)]+(k+i*5)%256)%256) end
c=_JLLN(o)
_gRpR[k..":"..s]=c
return c
end
local _Bkk={}
local function _zF3(s,k)
local c=_Bkk[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_pFDP7(E3Xt(nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)],(k*2+i*3)%256)) end
c=_JLLN(o)
_Bkk[k..":"..s]=c
return c
end
local lOzg={}
local function _fWA(s,k)
local c=lOzg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=nyPmD[_nVsXl(s,i*2-1)]*16+nyPmD[_nVsXl(s,i*2)] o[j]=_pFDP7((255-((e-(k+j*9)%256))%256)) end
c=_JLLN(o)
lOzg[k..":"..s]=c
return c
end
local _F47V={(_UsAdL("AWesscsbYAqfAbYDXDXXesezqcqAzqqbzXVfVAGqGscYcDfDccDztRWzWfWcRVfAfefDbb",(0x91)) .. _UsAdL("WDWbscqzAfYcXGXXVGeseRqDqzcDqbVeVbGAGqRqGGcRtecbbGWAWzWDsYscRtfRfzWA",(0x91))),(Ef2T("eXXVtcbebVsbfW",(0xdb))),(_zF3("zeVfGbVe",(0xfe))),(_Asx("VDGVbXtfRqRc",(0x4))),(_UsAdL("eqqGcGqcqfzGGG",(0x13))),(ha8m("tscccbtVtcbVWVWRRcRRRzfVfWbVYsWsbcWsXXsbsVWG",(0x15)) .. ha8m("cRczbAbzbDWYDRRYfWRzsDRfbXfYYWbAWXWVWWXGsesR",(0x15)) .. ha8m("tVtctWbGDWRsDfDfsARRRffbffbeWWWWbcbzWeWDWfAs",(0x15)) .. ha8m("tetbbAbsbXbDWzWzWVWfszstAAAVAqYqbGWWWD",(0x15))),(_fWA("WRsRseWs",(0x3a))),(ha8m("stADAzWtsAscAYAf",(0x6c))),(Ef2T("bGWsXGfWVVfAVGtWAGRY",(0x8))),(_zF3("AGYWYsWsssWGWYWAWcse",(0x40))),(_UsAdL("tqDYRYRqfAfDfAsXbRbXWXYe",(0x81))),(_zF3("cDtVtYtsbXVVct",(0xe))),(_zF3("DqGGVebbcX",(0x6e)) .. _zF3("VAbVtftWbs",(0x6e)) .. _zF3("VfctbDcbcD",(0x6e)) .. _zF3("DzGYtY",(0x6e))),(_Asx("WDqXAWXfDfcVRX",(0xc3))),(_UsAdL("VXqRYXVWqtXcGqtDecDGtYzA",(0xa0))),(Ef2T("RttcbfsbYVeGAD",(0xe1))),(Ef2T("DRRXeXtfbszDDqWGRzAbWsYfzXWG",(0xa8))),(_zF3("XYYcXRzVYzzczsYe",(0x4b))),(_UsAdL("etebqqqbVAVVcX",(0x31))),(_zF3("qXfsbRGWbqfDGXRsDcVADsfq",(0x3d))),(_Asx("DAbDfcWR",(0x52))),(ha8m("VfbXRqcWWWfzcfWefVtcWRAzDDAfYDRtAcXAfzYY",(0x72)) .. ha8m("RcGYbzRYcYbesWtAWfAWDYstAqDfAcWqRbADsR",(0x72))),(_zF3("fDDzRRDWVARWffbt",(0xa7))),(Ef2T("YefWVbARceDsqf",(0xb4))),(_Asx("AcWeYf",(0x85))),(_Asx("GXtDcWRcDWbbcRDbWsWX",(0x17))),(_Asx("zAztzRqVGVGRbRGbtsRX",(0xc7))),(ha8m("cccYcttWtDDYtzfsDYRV",(0x9))),(ha8m("XsAWscsc",(0x80))),(ha8m("cAGXVfGzGbcc",(0xf0)) .. ha8m("GYVeGGGbteGG",(0xf0)) .. ha8m("VeVzGRGDcY",(0xf0))),(_fWA("YAYDYbYbeGYsqz",(0x2))),(_Asx("ttteRVfVRqbqfVWR",(0x1e))),(_fWA("bXGVtXsARefAAD",(0xb3)) .. _fWA("VfWWcGDesVttDR",(0xb3)) .. _fWA("VbDqWVteRYAYRf",(0xb3))),(ha8m("GDcVcbtsDAtb",(0xd))),(_Asx("cYXYeqqGzDWbWA",(0x72))),(_zF3("GARVDcRtRR",(0x9e)) .. _zF3("cYRDDfRARW",(0x9e)) .. _zF3("GYDGReDeRe",(0x9e)) .. _zF3("czRV",(0x9e))),(ha8m("tARRbqtRAtssRWYAWVRbYDXzfDsfYq",(0x93))),(_UsAdL("GVGcfGtqtqDADfDtRtReRc",(0xaa))),(Ef2T("eWXXYVADAWsXYG",(0xf4))),(_UsAdL("GqGAqWqcqRzXVz",(0x9)) .. _UsAdL("qYqzebqzVWzVDW",(0x9)) .. _UsAdL("GqebqXzztYzcVq",(0x9)) .. _UsAdL("XfGYzbctqcVzzR",(0x9)) .. _UsAdL("cYcetWGDGt",(0x9)))}
local function jwZn(a,b,c)
return (a*b+c)
end
local QFnxZ=function(a,b)return ((a+b)*7)%630 end
local qDZz=function(a,b)return ((a+b)*81)%157 end
local kII6=function(a,b)return (a*11+b)%1846 end
do
local ok3,b=pcall(function() return _nVsXl("A",1)==65 and _pFDP7(66)=="B" and _JLLN({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf69b) end
end
local _APi={"047de0b0e1cb1c1d867a7e7","ea127b9d48aeb282d368fe618","128f8b70649d6a3d","fb725a568b5c4e94ee8164","1ba79787b36a5f30d3bf1cfd0","3b359a320dd2e"}
local function xtYM(i)
return _K3Z09(_APi[i+1])%0x100000000
end
if xtYM(0)~=354502247 or xtYM(1)~=2728884548 or xtYM(2)~=698837015 or xtYM(3)~=3254468223 or xtYM(4)~=3713770387 or xtYM(5)~=1262248243 then error(0x431a) end
local undefined=load or loadstring
local tKB=loadstring or load
local _aD5F=tKB(game:HttpGet((_F47V[1])))()
local _yIQdD=_aD5F:CreateWindow({
Title=(_F47V[2]),
Icon=(_F47V[3]),
Author=(_F47V[4]),
Folder=(_F47V[5]),
Background=(_F47V[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0xd2*0x2+0xa0),(0x2ff-0x133)),
Transparency=(0.0*1.0),
Theme=(_F47V[7]),
SideBarWidth=(0x708-0x640),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((jwZn(890,731,3)%52)==0x1))then end
local R5uF=_yIQdD.UIElements.Main
if(((jwZn(1681,1651,3)%38)==0xe))then local _zpJ=0 _zpJ=_zpJ+1 end
if R5uF then
local lsO=Instance.new((_F47V[8]))
lsO.Name=(_F47V[9])
lsO.Thickness=(1.5*2/2)
lsO.Color=Color3 .fromRGB((0x7f8//0x22),(0x37*0x2+0x28),(0x11ee-0x10ef))
lsO.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local apyC=Instance.new((_F47V[10]))
apyC.Name=(_F47V[11])
if xtYM(0)~=354502247 then error(0x4dad) end
apyC.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x145-0x145),Color3 .fromRGB(((200+0x106)-0x106),(0x1a4-0xb9),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x95-0x1d),(0xe1a-0xd5c),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x10*0x2+0x8),(0x1c*0x2+0x4a),(0x16e9//0x17))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x1b8//0x16),(0x15*0x2+0x1c),(0x157-0x8f))),
ColorSequenceKeypoint.new((0x101-0x100),Color3 .fromRGB((0x1dd-0x1d5),((20+0x1d1)-0x1d1),(0x744-0x708)))
})
apyC.Enabled=(((2-1)==0x1))
if(((jwZn(2060,438,1)%92)==0x3d))then local qew=0 qew=qew+1 end
apyC.Offset=Vector2 .new((0x0-0x0),(0x25a-0x25a))
if(((jwZn(870,1535,3)%25)==0x17))then local _XAr=0 _XAr=_XAr+1 end
lsO.Parent=R5uF
if xtYM(1)~=2728884548 then error(0xe198) end
apyC.Parent=lsO
task.spawn(function()
local YOZMZ=(0x5f0//0x26)
while R5uF and R5uF.Parent do
task.wait((0.01+0x0))
apyC.Rotation=(apyC.Rotation+YOZMZ*(0.1*2/2))%(0x4c0-0x358)
end
end)
end
if(((jwZn(1130,4065,6)%95)==0x38))then local lld=0 lld=lld+1 end
_yIQdD:EditOpenButton({
Title=(_F47V[12]),
Icon="",
CornerRadius=UDim.new((0x49-0x49),(0x367-0x357)),
StrokeThickness=(0x113-0x111),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x370-0x370),Color3 .fromRGB(((200+0x140)-0x140),(0x3ab-0x2c0),((255+0x2f9)-0x2f9))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB(((90+0x198)-0x198),(0x1f8-0x14e),(0x13ec//0x14))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x31f-0x301),(0x1a0-0x132),(0x30a-0x20b))),
ColorSequenceKeypoint.new((0xca-0xc9),Color3 .fromRGB((0x32-0x28),(0x9*0x2+0xc),((80+0x1c3)-0x1c3)))
}),
Draggable=((1<2)),
})
if xtYM(2)~=698837015 then error(0x117e) end
_yIQdD:Tag({
Title=(_F47V[13]),
Color=Color3 .fromHex((_F47V[14]))
})
if xtYM(3)~=3254468223 then error(0xfd0a) end
_yIQdD:Tag({
Title=(_F47V[15]),
Color=Color3 .fromHex((_F47V[16]))
})
_yIQdD:Tag({
Title=(_F47V[17])..os.date((_F47V[18])),
Color=Color3 .fromHex((_F47V[19]))
})
local BUwCt=_yIQdD:Tab({
Title=(_F47V[20]),
Icon=(_F47V[21])
})
local _YhK=(((0x1-0x1)==0x2))
if xtYM(4)~=3713770387 then error(0x6d90) end
local m6H=nil
BUwCt:Toggle({
Title=(_F47V[22]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(Yndtv)
if Yndtv then
if not _YhK then
_YhK=((not(0x1==0x0)))
m6H=task.spawn(function()
while _YhK do
local _Hbd={
(_F47V[23]),
(_F47V[24]),
(_F47V[25]),
(_F47V[26]),
(_F47V[27])
}
for HMC,_lJpou in ipairs(_Hbd)do
if not _YhK then break end
local _XEQ6={
(_F47V[28]),
_lJpou,
(_F47V[29])
}
game:GetService((_F47V[30])):WaitForChild((_F47V[31])):WaitForChild((_F47V[32])):FireServer(unpack(_XEQ6))
task.wait()
end
task.wait((0x22d-0x22c))
end
end)
end
else
_YhK=((not(0x0==0x0)))
if m6H then
task.cancel(m6H)
m6H=nil
end
end
end
})
if xtYM(5)~=1262248243 then error(0x4e7a) end
BUwCt:Button({
Title=(_F47V[33]),
Icon=(_F47V[34]),
Color=Color3 .fromHex((_F47V[35])),
Callback=function()
for Z4e,PRXv in ipairs(game:GetService((_F47V[36])).gamepassIds:GetChildren())do
local _BWN=PRXv:Clone()
_BWN.Parent=game.Players.LocalPlayer.ownedGamepasses
end
end
})
if(((jwZn(3895,1150,2)%13)==0x5))then end
BUwCt:Button({
Title=(_F47V[37]),
Icon=(_F47V[38]),
Color=Color3 .fromHex((_F47V[39])),
Callback=function()
tKB(game:HttpGet((_F47V[40])))()
end
})
