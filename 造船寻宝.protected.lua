--[[ This file is protected by ylw ]]
local _tJw={}
_tJw[1],_tJw[2],_tJw[3]=string.byte,string.char,table.concat
_tJw[4]=(function()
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
_tJw[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_tJw[1](s,i))%0x100000000 end
return h%0x100000000
end
_tJw[5]={}
do local t="fXecbWRAGVzDYqst" for i=1,#t do _tJw[5][_tJw[1](t,i)]=i-1 end end
_tJw[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_tJw[2](_tJw[4](_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_tJw[2]((_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_tJw[4](_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)],(k*j)%256) o[j]=_tJw[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_tJw[2]((_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_tJw[2](_tJw[4](_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_tJw[5][_tJw[1](s,i*2-1)]*16+_tJw[5][_tJw[1](s,i*2)] o[j]=_tJw[2]((255-((e-(k+j*9)%256))%256)) end
end
return _tJw[3](o)
end
_tJw[8]={((_tJw[7]("VWRVztVcXGqYteqRDYcfeAXsqfbbqzWzzXWqVsWcDGsqqc",(0x55),3)) .. (_tJw[7]("GbDYeDWRWYsVDReAcqcXfARVWWGbfDVsDXDVbtfeDGbYzc",(0x55),3)) .. (_tJw[7]("sbYVDsbRzVRYDcGRfVbfYAszAXzfYzssbWzGetzRYGYYfc",(0x55),3))),((_tJw[7]("tAqDzGzesAVczG",(0x5c),5))),((_tJw[7]("tbsfsAse",(0x66),2))),((_tJw[7]("qXYtVVYWqcDW",(0x58),5))),((_tJw[7]("sztstqtWzzqssW",(0x5d),4))),((_tJw[7]("AWReeRWcWtbDWfcscWtRsttceWXDXGXXts",(0x8f),2)) .. (_tJw[7]("AGesRAWeWcbqfDfRtttGcAeWeDXftqYYfc",(0x8f),2)) .. (_tJw[7]("RtRfRWefWqbAcqczcRtRccXtXAXqqcXbtA",(0x8f),2)) .. (_tJw[7]("RWRcWVRfWRWXWcbbceeReWefXcXGfqYYfb",(0x8f),2)) .. (_tJw[7]("RqRqRGXtecXWftfzfetttVsssesXqqqbYA",(0x8f),2))),((_tJw[7]("GbGbRYbG",(0xfd),2))),((_tJw[7]("zsbXbRWRWqWceecc",(0xee),1))),((_tJw[7]("zfVXGbAGRqGWRzWXWXAe",(0xac),6))),((_tJw[7]("DXDGDVAVAVbXWDWzeeeq",(0xd7),1))),((_tJw[7]("zcYGYYDAVbDzzbzezeVVVqVs",(0x9a),4))),((_tJw[7]("eceRWRfAtDtRfR",(0x4a),6))),((_tJw[7]("XAXXYAfXszzVsVtDVf",(0x6e),6)) .. (_tJw[7]("XWeAYWsDsezDqeqXVX",(0x6e),6))),((_tJw[7]("ebWeXbRGfsfsRf",(0xfa),1))),((_tJw[7]("AeXsfXbYetXcbGXtfGWcXAeX",(0x4c),5))),((_tJw[7]("etDDefDbcGGYbR",(0x74),3))),((_tJw[7]("YRzcefcbqVfcXVYXXXfYzAtfDqGY",(0x69),6))),((_tJw[7]("cbbqczctAffqfRbe",(0x7),5))),((_tJw[7]("zfzGzzsVteGXVc",(0x76),1))),((_tJw[7]("cecYRYcDeGWAebsYbWtRYtcX",(0x41),2))),((_tJw[7]("GXGfAbAG",(0xd2),6))),((_tJw[7]("qXGYWzzWzVcYRRAsee",(0x1),6)) .. (_tJw[7]("zsDVWzVtGccqRGGqeb",(0x1),6))),((_tJw[7]("zWVcVzRGAAWWRXRWRVRR",(0x7a),5))),((_tJw[7]("qttcYfqYDWVqDcGXVcAR",(0x80),1))),((_tJw[7]("bGfGqeXqXsDcqYfeVYqfsWGXDcYqRc",(0x43),6))),((_tJw[7]("XcXDXDfs",(0x37),5))),((_tJw[7]("cscAcfeVeeXDfA",(0xdd),2))),((_tJw[7]("eqeWXXXsttfcsf",(0x89),2))),((_tJw[7]("GqDqzRzt",(0xe1),5)) .. (_tJw[7]("zDzAzezz",(0xe1),5)) .. (_tJw[7]("VAzAzbDz",(0xe1),5)) .. (_tJw[7]("VWzVDVDz",(0xe1),5))),((_tJw[7]("WXReAzWXWfcfcY",(0xf4),1))),((_tJw[7]("YXGXbDVRVAeYWWADXWbVWstzeYbRqY",(0xbc),6))),((_tJw[7]("VXYcsRRbXqeARsfVcYAYeGfzAD",(0xbb),5)) .. (_tJw[7]("YVsGVDczeGRXfDXzAbXDcGAeXs",(0xbb),5)) .. (_tJw[7]("YbVzqecVRXceezAsfsfWXA",(0xbb),5))),((_tJw[7]("XsXRXqXY",(0x49),1)) .. (_tJw[7]("cGfYXVXV",(0x49),1)) .. (_tJw[7]("fbfYXtfV",(0x49),1)) .. (_tJw[7]("fRfefefV",(0x49),1))),((_tJw[7]("XWzzGGYDGqVD",(0xef),1))),((_tJw[7]("WVWXeqcf",(0x1c),5))),((_tJw[7]("XVXefDfbtqtRse",(0xb8),2))),((_tJw[7]("seYVqXGVGeGRDGzszDzbVX",(0x22),2)) .. (_tJw[7]("sXVAYsYVDRAzDczAVVVWVq",(0x22),2)) .. (_tJw[7]("qYzzYYYfGczfAGAbRRzAGz",(0x22),2))),((_tJw[7]("WfRfGbcccXAf",(0x80),2)) .. (_tJw[7]("WVccGXXWbzRY",(0x80),2)) .. (_tJw[7]("bVeqGXeWXRRq",(0x80),2)) .. (_tJw[7]("XzezRV",(0x80),2))),((_tJw[7]("VRsDsVVGYAfGRqcWcR",(0xb8),5)) .. (_tJw[7]("VRtcYsVbtYctRfXGfA",(0xb8),5)) .. (_tJw[7]("VDYDYbVVtzcWRXcffD",(0xb8),5)) .. (_tJw[7]("VDYcYsVWqYXY",(0xb8),5))),((_tJw[7]("DsYRDsYX",(0x9f),4))),((_tJw[7]("bbRYGqbXccAqfsfRRGXGeqbs",(0x63),2))),((_tJw[7]("WcWXeAeY",(0x24),1))),((_tJw[7]("DAGzRVzqctcDVqcAWsGqWWbAGfezeY",(0x28),4))),((_tJw[7]("AAzeRssz",(0xcc),3))),((_tJw[7]("DfzRzVzYztVeVW",(0xc8),5))),((_tJw[7]("WtfeRXeqbAbDeWWARfctReWGcRAzAz",(0x5c),5))),((_tJw[7]("YVqAzVzR",(0x9e),1))),((_tJw[7]("sftRtVtYttsesW",(0x60),5))),((_tJw[7]("qVYVtsWVVVbsqDAGzsWGRGXszzfDzs",(0xe0),3))),((_tJw[7]("zGDfzGzD",(0xb5),4))),((_tJw[7]("RtRVWRbcDfDqzz",(0x3f),1))),((_tJw[7]("csAAzDVAXGzbezcftXzssWDzWXWVGA",(0xc9),3))),((_tJw[7]("ftDfWetb",(0xd2),3))),((_tJw[7]("scqYqWYsYAYfzY",(0x82),2))),((_tJw[7]("YRVVAGDYbsbzzYbRRqVYRzbqGtcVcD",(0x19),4))),((_tJw[7]("ebXWXXtq",(0x94),2))),((_tJw[7]("cRWXRYGtzzYWqX",(0xe3),3))),((_tJw[7]("RtfWXYRXqWtzRXeGYGebczDRXbqtbb",(0xa),3))),((_tJw[7]("ebeYebeA",(0x39),4))),((_tJw[7]("fAftfzfWfftDtR",(0x17),4))),((_tJw[7]("bYbztfXcesqAfeeWDDXVXXVtqtDzGV",(0x65),6))),((_tJw[7]("AVAXbqWf",(0xc),5))),((_tJw[7]("fGXsfXfbfAfzfq",(0x14),5)))}
do
local ok3,b=pcall(function() return _tJw[1]("A",1)==65 and _tJw[2](66)=="B" and _tJw[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6a00) end
end
_tJw[10]={"16ae342729c862","73e55f4efe6be01cd75f47","b6f18d7e1735","fca8e45964a8d1540","1c2ed38e65fbb","990392a6556a9a0"}
if _tJw[6](_tJw[10][1])~=3226372207 or _tJw[6](_tJw[10][2])~=3029017597 or _tJw[6](_tJw[10][3])~=1584320189 or _tJw[6](_tJw[10][4])~=4040768620 or _tJw[6](_tJw[10][5])~=2174914554 or _tJw[6](_tJw[10][6])~=3685813960 then error(0x3988) end
_tJw[11]=loadstring or load
local FbmLN=(_tJw[11])(game:HttpGet((_tJw[8][1])))()
if(((417*2714+4)%53)>=0x35)then end
local _Z2n=FbmLN:CreateWindow({
Title=(_tJw[8][2]),
Icon=(_tJw[8][3]),
Author=(_tJw[8][4]),
Folder=(_tJw[8][5]),
Background=(_tJw[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x3ed-0x1a9),(0x175c-0x1590)),
Transparency=(0.0+0x0),
Theme=(_tJw[8][7]),
SideBarWidth=(0x11*0xb+0xd),
ScrollBarEnabled=((1<2)),
})
local _cznFI=_Z2n.UIElements.Main
if(((1830*2474+6)%77)>=0x4d)then end
if _cznFI then
local qsf77=Instance.new((_tJw[8][8]))
qsf77.Name=(_tJw[8][9])
qsf77.Thickness=(1.5+0x0)
qsf77.Color=Color3.fromRGB((0x8*0x2+0x2c),(0x258-0x1c2),(0x10*0xf+0xf))
qsf77.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2980*2179+4)%85)>=0x55)then end
local lm4=Instance.new((_tJw[8][10]))
lm4.Name=(_tJw[8][11])
if(((2048*3830+1)%43)>=0x2b)then end
lm4.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x226-0x226),Color3.fromRGB((0x1b*0x2+0x92),(0x36*0x2+0x7f),(0x1fe-0xff))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x438-0x3c0),(0x19fa-0x193c),(0x68*0x2+0x2f))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x348-0x320),((130+0x7f)-0x7f),((255+0x355)-0x355))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2bc-0x2a8),(0x4*0x11+0x2),((200+0x31)-0x31))),
ColorSequenceKeypoint.new((0xf1-0xf0),Color3.fromRGB((0x2f-0x27),(0x24e-0x23a),(0x5dc-0x5a0)))
})
lm4.Enabled=(((2-1)==0x1))
lm4.Offset=Vector2.new((0x0-0x0),((0+0x64)-0x64))
qsf77.Parent=_cznFI
if _tJw[6](_tJw[10][1])~=3226372207 then error(0xfda4) end
lm4.Parent=qsf77
task.spawn(function()
local _lXVQ=(0xb*0x3+0x7)
while _cznFI and _cznFI.Parent do
task.wait((0.01+0x1-0x1))
lm4.Rotation=(lm4.Rotation+_lXVQ*(0.1+0x1-0x1))%(0x3570-0x3408)
end
end)
end
if _tJw[6](_tJw[10][2])~=3029017597 then error(0xd943) end
_Z2n:EditOpenButton({
Title=(_tJw[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x1b9)-0x1b9),(0x210-0x200)),
StrokeThickness=(0x1e-0x1c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x15f-0x15f),Color3.fromRGB(((200+0x320)-0x320),((235+0x36c)-0x36c),(0x5*0x33+0x0))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xae6-0xa8c),(0xc9e-0xbf4),((255+0x8d)-0x8d))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x17*0x1+0x7),((110+0x82)-0x82),(0x3*0x55+0x0))),
ColorSequenceKeypoint.new((0x128-0x127),Color3.fromRGB((0x4*0x2+0x2),((30+0x1c6)-0x1c6),((80+0x305)-0x305)))
}),
Draggable=((0x0==0x0)),
})
if(((62*1116+5)%78)>=0x4e)then end
_Z2n:Tag({
Title=(_tJw[8][13]),
Color=Color3.fromHex((_tJw[8][14]))
})
if _tJw[6](_tJw[10][3])~=1584320189 then error(0xdec8) end
_Z2n:Tag({
Title=(_tJw[8][15]),
Color=Color3.fromHex((_tJw[8][16]))
})
if(((3015*3398+1)%80)>=0x50)then end
_Z2n:Tag({
Title=(_tJw[8][17])..os.date((_tJw[8][18])),
Color=Color3.fromHex((_tJw[8][19]))
})
if(((1789*3292+1)%62)>=0x3e)then end
local DWtBT=_Z2n:Tab({
Title=(_tJw[8][20]),
Icon=(_tJw[8][21])
})
DWtBT:Keybind({
Title=(_tJw[8][22]),
Desc=(_tJw[8][23]),
Value=(_tJw[8][24]),
Callback=function(JRj9)
_Z2n:Toggle()
end,
})
if(((2387*1648+2)%24)==0x3)then end
DWtBT:Button({
Title=(_tJw[8][25]),
Icon=(_tJw[8][26]),
Color=Color3.fromHex((_tJw[8][27])),
Callback=function()
local vYu9t=game:GetService((_tJw[8][28]))
local Mt0Ds=vYu9t.LocalPlayer
local _Rgtd=Mt0Ds.Character or Mt0Ds.CharacterAdded:Wait()
local fxu6t=_Rgtd:WaitForChild((_tJw[8][29]))
local Zo7re={
Vector3.new(-(59.2*1.0),(0.57+0x0),(1182.52*1.0)),
Vector3.new(-(54.12+0x1-0x1),(8.71*1.0),(1689.17+0x0)),
Vector3.new(-(41.68+0x1-0x1),(3.59*1.0),(2519.15+0x0)),
Vector3.new(-(53.87+0x0),(32.09+0x0),(3179.87+0x0)),
Vector3.new(-(60.09+0x1-0x1),(14.87*1.0),(4018.43+0x1-0x1)),
Vector3.new(-(75.24+0x1-0x1),(20.15+0x0),(4773.91*1.0)),
Vector3.new(-(61.26*1.0),(16.5+0x1-0x1),(5534.33+0x1-0x1)),
Vector3.new(-(58.33+0x0),(14.65+0x0),(6296.06+0x1-0x1)),
Vector3.new(-(52.9*1.0),(13.0+0x1-0x1),(7157.79+0x1-0x1)),
Vector3.new(-(48.33*1.0),(26.1+0x1-0x1),(7850.43+0x0)),
Vector3.new(-(64.59+0x1-0x1),(23.17+0x1-0x1),(8472.87*1.0)),
Vector3.new(-(47.24+0x0),-(333.2+0x1-0x1),(8726.69*1.0)),
Vector3.new(-(57.57+0x1-0x1),-(353.98+0x0),(9359.17+0x0)),
Vector3.new(-(58.0*1.0),-(354.7+0x0),(9490.83*1.0))
}
for Fo2Bk,_Nfkwb in ipairs(Zo7re)do
local _IrPg=tick()
while tick()-_IrPg<(1.5*1.0)do
fxu6t.CFrame=CFrame.new(_Nfkwb)
task.wait()
end
task.wait((0.1+0x1-0x1))
end
end
})
local njy3=game:GetService((_tJw[8][30]))
local xL4I=njy3.LocalPlayer
local FH2q={
Vector3.new(-(59.2*1.0),(0.57*1.0),(1182.52+0x0)),
Vector3.new(-(54.12+0x0),(8.71*1.0),(1689.17+0x0)),
Vector3.new(-(41.68+0x0),(3.59*1.0),(2519.15+0x1-0x1)),
Vector3.new(-(53.87+0x0),(32.09+0x0),(3179.87*1.0)),
Vector3.new(-(60.09+0x0),(14.87+0x1-0x1),(4018.43+0x0)),
Vector3.new(-(75.24+0x0),(20.15+0x0),(4773.91*1.0)),
Vector3.new(-(61.26*1.0),(16.5*1.0),(5534.33+0x1-0x1)),
Vector3.new(-(58.33*1.0),(14.65+0x0),(6296.06+0x1-0x1)),
Vector3.new(-(52.9+0x0),(13.0+0x1-0x1),(7157.79+0x0)),
Vector3.new(-(48.33+0x0),(26.1+0x0),(7850.43+0x1-0x1)),
Vector3.new(-(64.59+0x0),(23.17+0x1-0x1),(8472.87+0x1-0x1)),
Vector3.new(-(47.24+0x1-0x1),-(333.2*1.0),(8726.69*1.0)),
Vector3.new(-(57.57+0x0),-(353.98+0x1-0x1),(9359.17+0x0)),
Vector3.new(-(58.0+0x1-0x1),-(354.7+0x0),(9490.83*1.0))
}
local FkR=((2<1))
if(((1027*723+6)%84)==0x4e)then end
DWtBT:Toggle({
Title=(_tJw[8][31]),
Desc=(_tJw[8][32]),
Value=((not(0x0==0x0))),
Callback=function(_u0y)
FkR=_u0y
if _u0y then
task.spawn(function()
while FkR do
local _R49X=xL4I.Character or xL4I.CharacterAdded:Wait()
local _gkC4=_R49X:WaitForChild((_tJw[8][33]))
for _Nbg05,QXnYs in ipairs(FH2q)do
if not FkR then break end
local tgaoB=tick()
while tick()-tgaoB<(1.5*1.0)and FkR do
_gkC4.CFrame=CFrame.new(QXnYs)
task.wait()
end
if not FkR then break end
task.wait((0.1*1.0))
end
if FkR then
end
end
end)
end
end
})
DWtBT:Button({
Title=(_tJw[8][34]),
Icon=(_tJw[8][35]),
Color=Color3.fromHex((_tJw[8][36])),
Callback=function()
(_tJw[11])(game:HttpGet((_tJw[8][37])))()
FbmLN:Notify({
Title=(_tJw[8][38]),
Content=(_tJw[8][39]),
Icon=(_tJw[8][40])
})
end
})
if(((1721*217+1)%13)==0x3)then end
local c1x8G=_Z2n:Tab({
Title=(_tJw[8][41]),
Icon=(_tJw[8][42])
})
c1x8G:Button({
Title=(_tJw[8][43]),
Icon=(_tJw[8][44]),
Color=Color3.fromHex((_tJw[8][45])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((377.18*1.0),-(9.17+0x1-0x1),(647.2+0x1-0x1))
end
})
c1x8G:Button({
Title=(_tJw[8][46]),
Icon=(_tJw[8][47]),
Color=Color3.fromHex((_tJw[8][48])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.94+0x0),-(9.17+0x0),(639.88+0x0))
end
})
if(((710*1146+5)%52)>=0x34)then end
c1x8G:Button({
Title=(_tJw[8][49]),
Icon=(_tJw[8][50]),
Color=Color3.fromHex((_tJw[8][51])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.78+0x1-0x1),-(9.17+0x0),(301.21*1.0))
end
})
c1x8G:Button({
Title=(_tJw[8][52]),
Icon=(_tJw[8][53]),
Color=Color3.fromHex((_tJw[8][54])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.14+0x1-0x1),-(9.17+0x1-0x1),(293.13+0x1-0x1))
end
})
if(((2435*648+2)%51)==0xf)then end
c1x8G:Button({
Title=(_tJw[8][55]),
Icon=(_tJw[8][56]),
Color=Color3.fromHex((_tJw[8][57])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.27+0x1-0x1),-(9.17*1.0),-(64.94+0x1-0x1))
end
})
c1x8G:Button({
Title=(_tJw[8][58]),
Icon=(_tJw[8][59]),
Color=Color3.fromHex((_tJw[8][60])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.38+0x0),-(9.17+0x0),-(69.95+0x1-0x1))
end
})
c1x8G:Button({
Title=(_tJw[8][61]),
Icon=(_tJw[8][62]),
Color=Color3.fromHex((_tJw[8][63])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(49.86+0x1-0x1),-(9.17*1.0),-(497.9+0x0))
end
})
