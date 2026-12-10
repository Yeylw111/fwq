--[[ This file is protected by ylw ]]
local _lx={}
_lx[1],_lx[2],_lx[3]=string.byte,string.char,table.concat
_lx[4]=(function()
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
_lx[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_lx[1](s,i))%0x100000000 end
return h%0x100000000
end
_lx[5]={}
do local t="qfWXVtAsGRcYbezD" for i=1,#t do _lx[5][_lx[1](t,i)]=i-1 end end
_lx[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_lx[2](_lx[4](_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_lx[2]((_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_lx[4](_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)],(k*j)%256) o[j]=_lx[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_lx[2]((_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_lx[2](_lx[4](_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_lx[5][_lx[1](s,i*2-1)]*16+_lx[5][_lx[1](s,i*2)] o[j]=_lx[2]((255-((e-(k+j*9)%256))%256)) end
end
return _lx[3](o)
end
_lx[8]={((_lx[7]("tYsbXtWcWetRqcqsqszDzbzWztbeefYccDYRRecfGbGzGsYsAtsWtGRWGRstXXWeWqfsfc",(0x7a),6)) .. (_lx[7]("XsWcWtAWfRftfVDDXVzbzGzseWqsYcbqYccecfefGVGGGqAccVReRWGsszstWAWGfWfe",(0x7a),6))),((_lx[7]("WcXzXeXtzcfzWt",(0x1d),4))),((_lx[7]("XsfcYDRX",(0xc4),3))),((_lx[7]("zbzWGGbbczYG",(0x81),1))),((_lx[7]("efbDezcWDfGsGz",(0x90),1))),((_lx[7]("WfbqGcWzGtsRfYqXzRcezstAXeWqzsXzVVDfszGDVtRRbDYftezbXXAAXRVqcADcVqqVAYtcbffeszeXfGceDX",(0x75),3)) .. (_lx[7]("VVtYVDXfbebcVscbbRRAXXsGYtWWtDWVDfRGYzRtDGtDbWeGbbGXctGefqzsccRfAqDYXzWtAGYYzXfRDbWX",(0x75),3))),((_lx[7]("bYDXzsDX",(0xc6),5))),((_lx[7]("GzcfcAsAsesXVWtX",(0xce),1))),((_lx[7]("DXeWYzYeYAGAGeAXsWVX",(0xa4),1))),((_lx[7]("bqzYzGbzcGYWGcRtRXsz",(0x88),1))),((_lx[7]("eDebebbDbYbtcYbecAGeGecz",(0xe8),6))),((_lx[7]("ssGYGcGWXsAYsW",(0xd0),4))),((_lx[7]("qfsqRzzAcY",(0xda),1)) .. (_lx[7]("VtffctcRDz",(0xda),1)) .. (_lx[7]("VRVWzsYAcX",(0xda),1)) .. (_lx[7]("qqsccG",(0xda),1))),((_lx[7]("zzqbDAqWzbDGzW",(0x30),4))),((_lx[7]("cGbcDqGqDqXsARfcfAtqAbsb",(0x33),1))),((_lx[7]("YAezeeeGzsRVRs",(0xc9),5))),((_lx[7]("GbAzVsXWfVcWsfWRtztetcsctRRD",(0xc1),3))),((_lx[7]("DsWADtzGWYzAeRfX",(0x29),4))),((_lx[7]("cWRzRsGzsYsttR",(0x2f),2))),((_lx[7]("qsRezbqAXqfeDtRfAcztDWVY",(0xc5),3))),((_lx[7]("WffYYAAqbe",(0x4b),3))),((_lx[7]("bVYqqeeXcYDs",(0x9),2)) .. (_lx[7]("zAYfqcRzeXDt",(0x9),2)) .. (_lx[7]("eAYYqcYtbfDs",(0x9),2))),((_lx[7]("eqzADYbfbWRqYGYVGbGX",(0x75),1))),((_lx[7]("XGXeXfWRXtqYqzqADYqR",(0x53),6))),((_lx[7]("XsDXYeXVzfGcDtRWDY",(0x75),3))),((_lx[7]("DVbscAzcsbsGes",(0xeb),4)) .. (_lx[7]("RGYYzYcDGtebss",(0xeb),4)) .. (_lx[7]("YGzDbXGzzXYVcq",(0xeb),4))),((_lx[7]("ezzXzVYq",(0x61),2)) .. (_lx[7]("zfeDezeA",(0x61),2)) .. (_lx[7]("DfztezYc",(0x61),2)) .. (_lx[7]("DfzGeqYG",(0x61),2))),((_lx[7]("DXbRqbeqYtDsYXcRzVGYsRbz",(0xe1),2))),((_lx[7]("WefqVbfbzDXA",(0x49),2)) .. (_lx[7]("qXqAVzDVeDXA",(0x49),2)) .. (_lx[7]("qGDAVYzezzXG",(0x49),2)) .. (_lx[7]("DDqfVbqADbXs",(0x49),2)) .. (_lx[7]("qqDVXR",(0x49),2))),((_lx[7]("VDtVfDXDXXWVqR",(0xb5),2))),((_lx[7]("czGsRRYcGqGARqcGRcRRAV",(0x70),5))),((_lx[7]("GeGYYstVAWcWXeAVGRtWVssAXffzAq",(0x74),2))),((_lx[7]("bVRAttYttYstcAVbVtRGtetb",(0x1c),4)) .. (_lx[7]("bGssssYttcstcGAstqRRtGXX",(0x1c),4))),((_lx[7]("sDseAXAYsYVbtqXGVWVX",(0x92),6))),((_lx[7]("GtXeWYsVWVqttY",(0x6f),2)) .. (_lx[7]("tbseVDfYAbfefX",(0x6f),2)) .. (_lx[7]("XbsDzeXzXWAWfc",(0x6f),2)) .. (_lx[7]("WRVAsRDWDReDDD",(0x6f),2)) .. (_lx[7]("zGXWXbtc",(0x6f),2))),((_lx[7]("GWGVWYtqtYfW",(0xf1),6)) .. (_lx[7]("ARGeWbsssffX",(0xf1),6)) .. (_lx[7]("sXADWDAsVAft",(0xf1),6)) .. (_lx[7]("scGfWzsfszff",(0xf1),6))),((_lx[7]("YzRbWcsc",(0x1e),3)) .. (_lx[7]("AzGbWctc",(0x1e),3)) .. (_lx[7]("VzADAcAG",(0x1e),3)) .. (_lx[7]("XDteccXR",(0x1e),3))),((_lx[7]("fzsAcfzeRzcz",(0x7c),5)) .. (_lx[7]("feAVYtzecVGV",(0x7c),5)) .. (_lx[7]("fWAtcYzWYtRX",(0x7c),5)) .. (_lx[7]("fzVzRRzWReYz",(0x7c),5))),((_lx[7]("tVqDfzVsDW",(0x8e),4)) .. (_lx[7]("ffVeqsqsXD",(0x8e),4)) .. (_lx[7]("feDbVczsfW",(0x8e),4)) .. (_lx[7]("tXDezYctcz",(0x8e),4)) .. (_lx[7]("YA",(0x8e),4))),((_lx[7]("tWXeAWXbWtWeqYqWqcDzfD",(0x59),6))),((_lx[7]("fRqVWRDczbzAeGDqeAbXbsbb",(0x17),6))),((_lx[7]("AARsWRARstffAbAVDWXWqeeb",(0xb8),6))),((_lx[7]("fqqXfefGqAfbfWqY",(0x30),5))),((_lx[7]("tsGfzcXYAtsAcDcGbWqqRbGzGAbXbc",(0x84),3))),((_lx[7]("tWzqWqDYbc",(0xa6),6)) .. (_lx[7]("zefAXRbDWe",(0xa6),6)) .. (_lx[7]("fVWzeYqsfW",(0xa6),6)) .. (_lx[7]("WzzVfXDDbc",(0xa6),6)) .. (_lx[7]("qq",(0xa6),6))),((_lx[7]("YtceYfRbGYcD",(0xef),6)) .. (_lx[7]("YqcbcXYsRbGz",(0xef),6)) .. (_lx[7]("RzRsRDcs",(0xef),6))),((_lx[7]("tRscseWzVXVfXVAAVb",(0xde),5))),((_lx[7]("WDtWzGVAXzbbqbzsYA",(0x92),6)) .. (_lx[7]("VsWszYXGXAbDDVzYYV",(0x92),6))),((_lx[7]("sfAXtVVbtqXYWcVz",(0x8e),6)) .. (_lx[7]("AftcAWAcXeXRXqVV",(0x8e),6))),((_lx[7]("ezbGsYcWbfAqRtsRVA",(0x22),6))),((_lx[7]("btRWRYcf",(0x14),1)) .. (_lx[7]("cfcDeXbD",(0x14),1)) .. (_lx[7]("RWbcGfzD",(0x14),1)) .. (_lx[7]("bVcXGzce",(0x14),1)) .. (_lx[7]("GqYc",(0x14),1))),((_lx[7]("RAsARsAV",(0xe0),3)) .. (_lx[7]("bAXAXAqA",(0xe0),3)) .. (_lx[7]("bstAXAbt",(0xe0),3)) .. (_lx[7]("bsGseAzt",(0xe0),3)))}
do
local ok3,b=pcall(function() return _lx[1]("A",1)==65 and _lx[2](66)=="B" and _lx[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2bd1) end
end
_lx[10]={"883f5be58273cab4dc","c1f6feb4fa5894ebdb29ed88502f","e5640f45d9056f","548019fdf4b38af9f1d086c5cd","cf04cfd1fdff"}
if _lx[6](_lx[10][1])~=3770896497 or _lx[6](_lx[10][2])~=1956752672 or _lx[6](_lx[10][3])~=1183972787 or _lx[6](_lx[10][4])~=3991470920 or _lx[6](_lx[10][5])~=85713453 then error(0x94d4) end
_lx[11]=loadstring or load
local _p6CuC=(_lx[11])(game:HttpGet((_lx[8][1])))()
if _lx[6](_lx[10][1])~=3770896497 then error(0x8af2) end
local hcT=_p6CuC:CreateWindow({
Title=(_lx[8][2]),
Icon=(_lx[8][3]),
Author=(_lx[8][4]),
Folder=(_lx[8][5]),
Background=(_lx[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xe*0x29+0x6),((460+0xcb)-0xcb)),
Transparency=(0.0*1.0),
Theme=(_lx[8][7]),
SideBarWidth=(0x190-0xc8),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((3561*1612+6)%28)==0x12)then end
local uw2xn=hcT.UIElements.Main
if uw2xn then
local wOmPf=Instance.new((_lx[8][8]))
wOmPf.Name=(_lx[8][9])
wOmPf.Thickness=(1.5*1.0)
if(((2716*3958+1)%11)==0x4)then end
wOmPf.Color=Color3.fromRGB((0x7bc-0x780),((150+0x25f)-0x25f),(0x20*0x2+0xbf))
wOmPf.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Am9=Instance.new((_lx[8][10]))
Am9.Name=(_lx[8][11])
if _lx[6](_lx[10][2])~=1956752672 then error(0x1bd1) end
Am9.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1c4-0x1c4),Color3.fromRGB((0x4b0-0x3e8),((235+0x202)-0x202),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x278-0x200),(0x187e-0x17c0),((255+0x324)-0x324))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xd*0x2+0xe),(0x3ad-0x32b),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x11a)-0x11a),(0x9f-0x59),(0x1a*0x7+0x12))),
ColorSequenceKeypoint.new(((1+0x1d5)-0x1d5),Color3.fromRGB((0x40-0x38),((20+0x107)-0x107),(0xc*0x5+0x0)))
})
Am9.Enabled=((not(0x1==0x0)))
Am9.Offset=Vector2.new((0x1ce-0x1ce),(0x11-0x11))
wOmPf.Parent=uw2xn
Am9.Parent=wOmPf
if(((3995*2856+4)%72)==0x38)then end
task.spawn(function()
local _TQU=(0x578-0x550)
while uw2xn and uw2xn.Parent do
task.wait((0.01*1.0))
Am9.Rotation=(Am9.Rotation+_TQU*(0.1+0x0))%(0x17e8-0x1680)
end
end)
end
hcT:EditOpenButton({
Title=(_lx[8][12]),
Icon="",
CornerRadius=UDim.new((0x348-0x348),(0xb0-0xa0)),
StrokeThickness=((2+0xef)-0xef),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xa*0x14+0x0),((235+0x17c)-0x17c),((255+0xe1)-0xe1))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x1d*0x2+0x20),((170+0x24a)-0x24a),(0x6*0x2a+0x3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xf*0x2+0x0),(0x906-0x898),(0x43*0x2+0x79))),
ColorSequenceKeypoint.new(((1+0x146)-0x146),Color3.fromRGB((0x64-0x5a),((30+0x33e)-0x33e),(0x9b0-0x960)))
}),
Draggable=((not(0x1==0x0))),
})
hcT:Tag({
Title=(_lx[8][13]),
Color=Color3.fromHex((_lx[8][14]))
})
if _lx[6](_lx[10][3])~=1183972787 then error(0x464f) end
hcT:Tag({
Title=(_lx[8][15]),
Color=Color3.fromHex((_lx[8][16]))
})
hcT:Tag({
Title=(_lx[8][17])..os.date((_lx[8][18])),
Color=Color3.fromHex((_lx[8][19]))
})
local C2lwL=hcT:Tab({
Title=(_lx[8][20]),
Icon=(_lx[8][21]),
})
C2lwL:Keybind({
Title=(_lx[8][22]),
Desc=(_lx[8][23]),
Value=(_lx[8][24]),
Callback=function(mq8V)
hcT:Toggle()
end,
})
if _lx[6](_lx[10][4])~=3991470920 then error(0xc9fd) end
C2lwL:Toggle({
Title=(_lx[8][25]),
Desc=(_lx[8][26]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_W9T)
_G.autowinfarm=_W9T
spawn(function()
while _G.autowinfarm do
task.wait((0.1+0x0))
local FP6b=game.Players.LocalPlayer.Character
if FP6b and FP6b:FindFirstChild((_lx[8][27]))then
FP6b.HumanoidRootPart.CFrame=CFrame.new(-(0x21b-0x12f),(0x407-0x353),((360+0x183)-0x183))
end
end
end)
end
})
if(((747*894+3)%58)>=0x3a)then end
C2lwL:Toggle({
Title=(_lx[8][28]),
Desc=(_lx[8][29]),
Value=((0x0==0x1)),
Callback=function(ZQc2)
local _H2Wp=game.Players.LocalPlayer.PlayerGui:FindFirstChild((_lx[8][30]))
if _H2Wp and _H2Wp:FindFirstChild((_lx[8][31]))then
_H2Wp.MapVotePage.Visible=ZQc2
end
end
})
if(((3688*2420+2)%82)==0x21)then end
C2lwL:Toggle({
Title=(_lx[8][32]),
Desc=(_lx[8][33]),
Value=((2<1)),
Callback=function(_va9W)
local XPJEh=game.Workspace:FindFirstChild((_lx[8][34]))
if XPJEh then
XPJEh.CanCollide=_va9W
XPJEh.Size=_va9W and Vector3.new((0x16bf-0x337),(0x35c-0x35b),(0x27100-0x25d78))or Vector3.new(((10+0x306)-0x306),(0xf-0xe),(0x35a-0x350))
end
end
})
if _lx[6](_lx[10][5])~=85713453 then error(0x8146) end
C2lwL:Toggle({
Title=(_lx[8][35]),
Desc=(_lx[8][36]),
Value=(((1+1)==0x1)),
Callback=function(_rDMT)
_G.NoFallDamage=_rDMT
spawn(function()
while _G.NoFallDamage do
task.wait((0.5*1.0))
local J41=game.Players.LocalPlayer.Character
if J41 then
local _ee0MS=J41:FindFirstChild((_lx[8][37]))
if _ee0MS then _ee0MS:Destroy()end
end
end
end)
end
})
if _lx[6](_lx[10][1])~=3770896497 then error(0xcc8a) end
C2lwL:Button({
Title=(_lx[8][38]),
Desc=(_lx[8][39]),
Callback=function()
local mNmBN=game.Players.LocalPlayer
local vZdDc=mNmBN.PlayerGui
local _XBPf=vZdDc:FindFirstChild((_lx[8][40]))
local _tps=vZdDc:FindFirstChild((_lx[8][41]))
if _XBPf then _XBPf:Destroy()end
if _tps then _tps:Destroy()end
end
})
local Mat=hcT:Tab({
Title=(_lx[8][42]),
Icon=(_lx[8][43]),
})
Mat:Button({
Title=(_lx[8][44]),
Desc=(_lx[8][45]),
Callback=function()
local _ZDusM=game.Players.LocalPlayer.Character
if _ZDusM and _ZDusM:FindFirstChild((_lx[8][46]))then
_ZDusM.HumanoidRootPart.CFrame=CFrame.new(-(115.828506+0x1-0x1),(65.4863434+0x0),(18.8461514+0x0))
end
end
})
if(((3258*3830+5)%76)==0x8)then end
Mat:Button({
Title=(_lx[8][47]),
Desc=(_lx[8][48]),
Callback=function()
local wTNx=game.Players.LocalPlayer.Character
if wTNx and wTNx:FindFirstChild((_lx[8][49]))then
wTNx.HumanoidRootPart.CFrame=CFrame.new(-(83.5+0x0),(38.5+0x0),-(27.5+0x1-0x1))
end
end
})
Mat:Button({
Title=(_lx[8][50]),
Desc=(_lx[8][51]),
Callback=function()
local _VtjW=game.Players.LocalPlayer.Character
if _VtjW and _VtjW:FindFirstChild((_lx[8][52]))then
_VtjW.HumanoidRootPart.CFrame=CFrame.new(-(0x52*0x2+0x74),(0x6*0x1c+0x2),(0x2a6-0x151))
end
end
})
