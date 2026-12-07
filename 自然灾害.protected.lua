--[[ This file is protected by ylw ]]
local CWlr,KJIk5,dxx=string.byte,string.char,table.concat
local OfBxJ=(function()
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
local function nrA2(s)
local h=0
for i=1,#s do h=(h*131+CWlr(s,i))%0x100000000 end
return h%0x100000000
end
local HEs9n={}
do local t="WbYRGXDAqestVzcf" for i=1,#t do HEs9n[CWlr(t,i)]=i-1 end end
local ZSR={}
local function _Gbedu(s,k)
local c=ZSR[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=KJIk5(OfBxJ(HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)],(k+i*13)%256)) end
c=dxx(o)
ZSR[k..":"..s]=c
return c
end
local cw3c={}
local function _Cg2(s,k)
local c=cw3c[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=KJIk5((HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)]-(k+j*7)%256)%256) end
c=dxx(o)
cw3c[k..":"..s]=c
return c
end
local hL6={}
local function _Voy(s,k)
local c=hL6[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=OfBxJ(HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)],(k*j)%256) o[j]=KJIk5((t%16)*16+(t-t%16)//16) end
c=dxx(o)
hL6[k..":"..s]=c
return c
end
local ea8qW={}
local function _bexpQ(s,k)
local c=ea8qW[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=KJIk5((HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)]+(k+i*5)%256)%256) end
c=dxx(o)
ea8qW[k..":"..s]=c
return c
end
local _mpN1j={}
local function _yNQ(s,k)
local c=_mpN1j[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=KJIk5(OfBxJ(HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)],(k*2+i*3)%256)) end
c=dxx(o)
_mpN1j[k..":"..s]=c
return c
end
local _rwiq={}
local function RAT(s,k)
local c=_rwiq[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=HEs9n[CWlr(s,i*2-1)]*16+HEs9n[CWlr(s,i*2)] o[j]=KJIk5((255-((e-(k+j*9)%256))%256)) end
c=dxx(o)
_rwiq[k..":"..s]=c
return c
end
local _ULC={(_bexpQ("setWstsYsWDYXYGzqtAXqDRqDVDeDfXcDDGcXVXXGYGsRDRzRARqYGYqYezcWcbXWcVtfW",(0xba)) .. _bexpQ("sDtXsRseXcXeXGGzGDGRqbDfDtARYsXcXDGzGtXXWVGXRGRARAfRYVbtbcbczebsbebW",(0xba))),(_yNQ("teezeYeqYbXzDY",(0xf9))),(_yNQ("VWVtzcVV",(0xd9))),(_Voy("zAfDXAXYAAXD",(0x70))),(_yNQ("ettftGqDVRtfqV",(0x6a))),(_Cg2("RYbfcRbWbVWqWzftfYtRsVtWcYzqzXVctt",(0x4c)) .. _Cg2("RXctYGWfbWWsVqVRtVtXfGcYcqVztsqeVW",(0x4c)) .. _Cg2("YVbzYYzzbsWGfsfAfRtRfWzVzGzseWzbtG",(0x4c)) .. _Cg2("YYYWbDbzbRWcbWWbcfcRcYzzzWzXVsqeVb",(0x4c)) .. _Cg2("YsYsYXzVcWzYVVVAtftVtDstefecesebqG",(0x4c))),(_Voy("tccbeYWD",(0x42))),(_Cg2("bcbzbsbDbbcezqzz",(0x81))),(RAT("cRzGVAtttWVqszeGeGtX",(0xef))),(_yNQ("VWzbzVcVVWVWVcVfVRVG",(0xc9))),(_bexpQ("RsXfDRGcYtXbRtReReRWRGRX",(0x3))),(_Gbedu("WqRGRAWzXqzVfA",(0x37))),(_Gbedu("AVYRYtYeAcAeWzXbsX",(0x8d)) .. _Gbedu("AfWeWYYAADDRWfAtst",(0x8d))),(_Voy("RWfsqsAWbVccfA",(0xc5))),(_Gbedu("sWzYVqqqfqRfAbYYWcXqDGDG",(0x3b))),(_Gbedu("RDDGDeAsWfDDXR",(0x8))),(_bexpQ("qqXtYVAebqbADtbARbXfWqYWsbqY",(0x58))),(_yNQ("qGfzqsqfVWezeDzY",(0xcf))),(_bexpQ("AAqAqbqqqXqWAq",(0xa7))),(_bexpQ("sGRcXVeGYVXeqXbsXYAGRqRq",(0x3f))),(_yNQ("eeetqYqeeq",(0xf7))),(_Gbedu("WAAtsRfRseeqzXfffX",(0xe2))),(_Gbedu("fteWeesfzRcb",(0x12)) .. _Gbedu("fssGqesRfzce",(0x12)) .. _Gbedu("fsseebsYcccz",(0x12)) .. _Gbedu("fqebeA",(0x12))),(_Gbedu("qWsWqfqc",(0xbb)) .. _Gbedu("sDtsqtqt",(0xbb)) .. _Gbedu("estsqzet",(0xbb)) .. _Gbedu("eqtGeWet",(0xbb))),(_Voy("zffVWqDVtbzAbWfbVYeGADqb",(0xef))),(_bexpQ("qDRRXGAqRWGb",(0x5b)) .. _bexpQ("qDYRYVAsYDbA",(0x5b)) .. _bexpQ("qqRYYXAAbDbV",(0x5b)) .. _bexpQ("qAGWRcAqYbbR",(0x5b)) .. _bexpQ("qeRqRq",(0x5b))),(_yNQ("fczAzWzYfqtAsV",(0xd8))),(RAT("zqVzVszYtGeVeqsqqXqteD",(0xdb))),(_Voy("ftttXcWqssYcRqWtRcYtXtYctsceGc",(0x10))),(_Cg2("AVVsqzDAtXGeAcsW",(0xb4)) .. _Cg2("zbqAAtVWqGAesqGe",(0xb4)) .. _Cg2("AAeWVXAWAttWAbGs",(0xb4))),(_bexpQ("ezsYtWeVsGAeqzeeqRqX",(0xb5))),(_Gbedu("WDAqXzcRqcqWzGsR",(0xd6)) .. _Gbedu("GRbqDztAfReqeXzt",(0xd6)) .. _Gbedu("GzGRsDcVqtszXRGt",(0xd6)) .. _Gbedu("qGbAXWqRfRetefDR",(0xd6))),(RAT("DRWsYfRsfb",(0xd0)) .. RAT("bGXfXeftRG",(0xd0)) .. RAT("XqRAWDYGGq",(0xd0)) .. RAT("AqWtRARRfR",(0xd0)) .. RAT("GAGcftRc",(0xd0))),(_yNQ("qzsftztq",(0x64)) .. _yNQ("qfsftVtX",(0x64)) .. _yNQ("sVstqYtA",(0x64)) .. _yNQ("tesAsbsW",(0x64))),(_Cg2("fDcGYzzztcbG",(0x28)) .. _Cg2("cWccYzfbzWbX",(0x28)) .. _Cg2("ctfzYscAzbbq",(0x28)) .. _Cg2("WDcXYszXcDbG",(0x28))),(_Gbedu("XbDGDtRGARXR",(0xa9)) .. _Gbedu("XRDAAeRtXsDR",(0xa9)) .. _Gbedu("XbGsDeRtAfAf",(0xa9)) .. _Gbedu("fbeDee",(0xa9))),(RAT("DDXbADXWReGbbfbDbcbYRR",(0x6d))),(_Cg2("AGAeGGDRDbXAXXYzRARsYDbb",(0xb7))),(_Voy("GRWcXsqttqfWXGcYbDYVWfYV",(0x62))),(_Voy("DARWzssGDfXeGYRz",(0xa))),(_bexpQ("tsqzDVtWGYRcezRtXcqcGWGfAfRWGc",(0x25))),(RAT("WGDYXscqYqWRzY",(0xae)) .. RAT("XbfcYsRXcRWVYf",(0xae)) .. RAT("RcRffXYGbWztfq",(0xae))),(_Cg2("VbtftctDsYsAsqAG",(0x25)) .. _Cg2("zbVqtWeqtXsesYAc",(0x25))),(_bexpQ("bzcscXWcstszfcVDss",(0xc4))),(_Voy("eDGVGfqV",(0xc2)) .. _Voy("AWVqeVVs",(0xc2)) .. _Voy("qRVzcsfe",(0xc2)) .. _Voy("XDtcWVsV",(0xc2)) .. _Voy("Rzce",(0xc2))),(RAT("XfXbGYRsRcYebqRV",(0x7c)) .. RAT("GfGqXWXqYtYAbcRY",(0x7c))),(_Cg2("AsqWtzqDXAsqDRDfeY",(0xa7))),(_bexpQ("qRXDRXAeWt",(0x5c)) .. _bexpQ("YWqYbVGRDf",(0x5c)) .. _bexpQ("XeGbAsbzGW",(0x5c)) .. _bexpQ("qGRtYe",(0x5c))),(_yNQ("AfGfXWYb",(0x1a)) .. _yNQ("XeXXXGYG",(0x1a)) .. _yNQ("DXXXXYRG",(0x1a)) .. _yNQ("DAXtGfRG",(0x1a)))}
local function p4HS7(a,b,c)
return (a*b+c)
end
local tza4=function(a,b)return ((a+b)*6)%3112 end
local DSweun=function(a,b)return ((a+b)*81)%667 end
local Ulh=function(a,b)return ((a+b)*87)%2577 end
do
local ok3,b=pcall(function() return CWlr("A",1)==65 and KJIk5(66)=="B" and dxx({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7a29) end
end
local Cq7X={"28d3af58c6e040f4e1181572","ac0a90aacb31c744a","e8a4be59268cc7f9f50cda6954c0","a71fd905de8b367f4d5b1742","8edc61939188604a12fbf98560c","5d857bcb10e3eafb3b3030c"}
local function _uR1j(i)
return nrA2(Cq7X[i+1])%0x100000000
end
if _uR1j(0)~=1552511799 or _uR1j(1)~=560759826 or _uR1j(2)~=3721069721 or _uR1j(3)~=4271281251 or _uR1j(4)~=444285884 or _uR1j(5)~=4186855715 then error(0x3388) end
local undefined=load or loadstring
local jmgT4=loadstring or load
local SQc=jmgT4(game:HttpGet((_ULC[1])))()
if(((p4HS7(1983,3574,5)%95)==0x21))then end
local _yXwjd=SQc:CreateWindow({
Title=(_ULC[2]),
Icon=(_ULC[3]),
Author=(_ULC[4]),
Folder=(_ULC[5]),
Background=(_ULC[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset(((580+0x53)-0x53),(0x40b0-0x3ee4)),
Transparency=(0.0+0x0),
Theme=(_ULC[7]),
SideBarWidth=(0xe10//0x12),
ScrollBarEnabled=((0x0==0x0)),
})
local gLmn=_yXwjd.UIElements.Main
if gLmn then
local xR4m=Instance.new((_ULC[8]))
xR4m.Name=(_ULC[9])
if _uR1j(0)~=1552511799 then error(0x807c) end
xR4m.Thickness=(1.5*2/2)
if(((p4HS7(2940,3791,2)%78)==0x4a))then end
xR4m.Color=Color3 .fromRGB((0x1a*0x2+0x8),((150+0x167)-0x167),(0x34*0x2+0x97))
if(((p4HS7(1506,405,2)%84)==0x2d))then local IXAj=0 IXAj=IXAj+1 end
xR4m.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _IC3oP=Instance.new((_ULC[10]))
_IC3oP.Name=(_ULC[11])
if(((p4HS7(447,4074,3)%61)==0x1f))then end
_IC3oP.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x34f)-0x34f),Color3 .fromRGB((0x127-0x5f),(0x1086-0xf9b),(0x480-0x381))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x21*0x2+0x36),(0x5f0//0x8),(0x403-0x304))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x3a6-0x37e),(0xe*0x2+0x66),(0x335-0x236))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x6*0x2+0x8),(0x372-0x32c),(0x16a8-0x15e0))),
ColorSequenceKeypoint.new(((1+0x7a)-0x7a),Color3 .fromRGB((0x24d-0x245),(0x2bc//0x23),(0x38a-0x34e)))
})
_IC3oP.Enabled=((0x0==0x0))
if _uR1j(1)~=560759826 then error(0x12dc) end
_IC3oP.Offset=Vector2 .new(((0+0x194)-0x194),(0xb7-0xb7))
xR4m.Parent=gLmn
_IC3oP.Parent=xR4m
if _uR1j(2)~=3721069721 then error(0x93b6) end
task.spawn(function()
local _SS6e=(0x5c8//0x25)
while gLmn and gLmn.Parent do
task.wait((0.01*2/2))
_IC3oP.Rotation=(_IC3oP.Rotation+_SS6e*(0.1*2/2))%((360+0x2b6)-0x2b6)
end
end)
end
if(((p4HS7(2407,3723,5)%79)==0x3e))then end
_yXwjd:EditOpenButton({
Title=(_ULC[12]),
Icon="",
CornerRadius=UDim.new((0x168-0x168),(0xd2-0xc2)),
StrokeThickness=(0x1c//0xe),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1dc-0x1dc),Color3 .fromRGB((0xe3-0x1b),(0xa19-0x92e),(0x69*0x2+0x2d))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x924-0x8ca),((170+0x158)-0x158),(0x55*0x2+0x55))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x2*0x2+0x1a),((110+0x12b)-0x12b),(0x3da-0x2db))),
ColorSequenceKeypoint.new((0xb-0xa),Color3 .fromRGB((0xa0-0x96),(0x318-0x2fa),(0x190//0x5)))
}),
Draggable=((0x0==0x0)),
})
_yXwjd:Tag({
Title=(_ULC[13]),
Color=Color3 .fromHex((_ULC[14]))
})
_yXwjd:Tag({
Title=(_ULC[15]),
Color=Color3 .fromHex((_ULC[16]))
})
_yXwjd:Tag({
Title=(_ULC[17])..os.date((_ULC[18])),
Color=Color3 .fromHex((_ULC[19]))
})
if(((p4HS7(829,2403,5)%25)==0x8))then local lsI=0 lsI=lsI+1 end
local KzOj=_yXwjd:Tab({
Title=(_ULC[20]),
Icon=(_ULC[21]),
})
if(((p4HS7(296,988,3)%31)==0x3))then local wKOP=0 wKOP=wKOP+1 end
KzOj:Toggle({
Title=(_ULC[22]),
Desc=(_ULC[23]),
Value=((0x0==0x1)),
Callback=function(pkR)
_G.autowinfarm=pkR
spawn(function()
while _G.autowinfarm do
task.wait((0.1+0x0))
local _jJq=game.Players.LocalPlayer.Character
if _jJq and _jJq:FindFirstChild((_ULC[24]))then
_jJq.HumanoidRootPart.CFrame=CFrame.new(-(0x11b-0x2f),(0x31*0x2+0x52),(0xf78//0xb))
end
end
end)
end
})
if(((p4HS7(4072,90,4)%52)==0x1a))then local ap8I=0 ap8I=ap8I+1 end
KzOj:Toggle({
Title=(_ULC[25]),
Desc=(_ULC[26]),
Value=(((0x1-0x1)==0x2)),
Callback=function(Scc0)
local _x0PTt=game.Players.LocalPlayer.PlayerGui:FindFirstChild((_ULC[27]))
if _x0PTt and _x0PTt:FindFirstChild((_ULC[28]))then
_x0PTt.MapVotePage.Visible=Scc0
end
end
})
if(((p4HS7(2835,1892,6)%31)==0xc))then local HNoi=0 HNoi=HNoi+1 end
KzOj:Toggle({
Title=(_ULC[29]),
Desc=(_ULC[30]),
Value=((0x0==0x1)),
Callback=function(BHngz)
local g1Mj2=game.Workspace:FindFirstChild((_ULC[31]))
if g1Mj2 then
g1Mj2 .CanCollide=BHngz
g1Mj2 .Size=BHngz and Vector3 .new((0x1c138-0x1adb0),(0x293-0x292),(0x11170//0xe))or Vector3 .new((0x122-0x118),((1+0x147)-0x147),((10+0x1cb)-0x1cb))
end
end
})
KzOj:Toggle({
Title=(_ULC[32]),
Desc=(_ULC[33]),
Value=(((0x1-0x1)==0x2)),
Callback=function(mDfH)
_G.NoFallDamage=mDfH
spawn(function()
while _G.NoFallDamage do
task.wait((0.5*1.0))
local qa3x=game.Players.LocalPlayer.Character
if qa3x then
local _rLI=qa3x:FindFirstChild((_ULC[34]))
if _rLI then _rLI:Destroy()end
end
end
end)
end
})
if(((p4HS7(2555,1308,2)%94)==0xa))then end
KzOj:Button({
Title=(_ULC[35]),
Desc=(_ULC[36]),
Callback=function()
local _Czg=game.Players.LocalPlayer
local _jXz=_Czg.PlayerGui
local WT4=_jXz:FindFirstChild((_ULC[37]))
local _Les=_jXz:FindFirstChild((_ULC[38]))
if WT4 then WT4:Destroy()end
if _Les then _Les:Destroy()end
end
})
if _uR1j(3)~=4271281251 then error(0x2688) end
local _xXS=_yXwjd:Tab({
Title=(_ULC[39]),
Icon=(_ULC[40]),
})
if _uR1j(4)~=444285884 then error(0x7ed8) end
_xXS:Button({
Title=(_ULC[41]),
Desc=(_ULC[42]),
Callback=function()
local _W7Q=game.Players.LocalPlayer.Character
if _W7Q and _W7Q:FindFirstChild((_ULC[43]))then
_W7Q.HumanoidRootPart.CFrame=CFrame.new(-(115.828506*2/2),(65.4863434+0x0),(18.8461514*1.0))
end
end
})
_xXS:Button({
Title=(_ULC[44]),
Desc=(_ULC[45]),
Callback=function()
local _YKokq=game.Players.LocalPlayer.Character
if _YKokq and _YKokq:FindFirstChild((_ULC[46]))then
_YKokq.HumanoidRootPart.CFrame=CFrame.new(-(83.5*1.0),(38.5+0x0),-(27.5+0x0))
end
end
})
_xXS:Button({
Title=(_ULC[47]),
Desc=(_ULC[48]),
Callback=function()
local LUxo=game.Players.LocalPlayer.Character
if LUxo and LUxo:FindFirstChild((_ULC[49]))then
LUxo.HumanoidRootPart.CFrame=CFrame.new(-(0x14c8-0x13b0),(0x183-0xd9),(0x2fe-0x1a9))
end
end
})
