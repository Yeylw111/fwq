--[[ This file is protected by ylw ]]
local _XL={}
_XL[1],_XL[2],_XL[3]=string.byte,string.char,table.concat
_XL[4]=(function()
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
_XL[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_XL[1](s,i))%0x100000000 end
return h%0x100000000
end
_XL[5]={}
do local t="zeAqsDRYVbGXftWc" for i=1,#t do _XL[5][_XL[1](t,i)]=i-1 end end
_XL[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_XL[2](_XL[4](_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_XL[2]((_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_XL[4](_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)],(k*j)%256) o[j]=_XL[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_XL[2]((_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_XL[2](_XL[4](_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_XL[5][_XL[1](s,i*2-1)]*16+_XL[5][_XL[1](s,i*2)] o[j]=_XL[2]((255-((e-(k+j*9)%256))%256)) end
end
return _XL[3](o)
end
_XL[8]={((_XL[7]("XzYcXRXebWRAGebsVsVfYcYbRRRWDGReDfsAsWqGqcAtAsWsARzbeqfbfAfRcVWWWXWste",(0x62),2)) .. (_XL[7]("fsfeXRRbGAbRVYVfsYYcYqRsRbAsResXseqWqGcGqYAqeXAetYfWfbfsXtXRcDWqWbfW",(0x62),2))),((_XL[7]("fDcqfGtRbtbqXA",(0x7c),1))),((_XL[7]("GXbYbWbb",(0x1d),2))),((_XL[7]("XcXGGYWRzcRG",(0x4c),3))),((_XL[7]("qYWtcffsVcWDGf",(0x6e),1))),((_XL[7]("VtbVbXXfYDRGRtbbDfszssAcqeAGDbDzqfcGcsWYtWWe",(0x41),6)) .. (_XL[7]("GebDfDYVYfYsDWbVsYDsqGYsAXqzeceDsYqfqqAGtXtt",(0x41),6)) .. (_XL[7]("GDVWVVYtRXRGRfRVDbsWsXqRqeRAeGeReDzzqDWVWWWV",(0x41),6)) .. (_XL[7]("VsYsRbGAVWVfVAYYRcRADVDqscszqsAtAGcqWD",(0x41),6))),((_XL[7]("XzRzYfYz",(0xe7),1))),((_XL[7]("tXffXcXqGVfzfeGf",(0xf9),6))),((_XL[7]("eYqsAWqXqAezeDzDzReD",(0xa9),5))),((_XL[7]("bsVYbfbGbsRRRRYbsYsA",(0xb4),1))),((_XL[7]("XRGbbbbRVGVzVGDVRcYVRVqY",(0xee),2))),((_XL[7]("GRbqDqbAVWVqRq",(0x10),2))),((_XL[7]("tAzqXqbeWf",(0xff),2)) .. (_XL[7]("zYfAXVcAGV",(0xff),2)) .. (_XL[7]("tGtqcGfqXs",(0xff),2)) .. (_XL[7]("XtbXWt",(0xff),2))),((_XL[7]("beYYYcRDRtDqRt",(0x88),6))),((_XL[7]("DfzXcfstWfztqtzDzA",(0x86),4))),((_XL[7]("XWWRWDWzWcbfbc",(0x4d),5))),((_XL[7]("ttXGqYsXczeGqztVAVAqXWzYtsGq",(0x80),6))),((_XL[7]("eWXcDzfecWbqsqqb",(0x6b),3))),((_XL[7]("VqeAXeXzDzseDq",(0x61),3))),((_XL[7]("eWqDADqVecAYAq",(0x2d),4))),((_XL[7]("XAfbXbffXqXXXY",(0x99),4))),((_XL[7]("YzsDDcDXszsRDVDcDG",(0x92),5))),((_XL[7]("VAYARWDGDtDDsGDW",(0xa2),6))),((_XL[7]("tqcfcftqtAXRbRGXVA",(0x76),1))),((_XL[7]("VsbbsRGeVWAX",(0x9),6))),((_XL[7]("bfbbbGbqVzsqVe",(0xcc),4)) .. (_XL[7]("bWbqbqbsVzVVqW",(0xcc),4)) .. (_XL[7]("bAbRVWVqVR",(0xcc),4))),((_XL[7]("sRztGtzf",(0x72),3)) .. (_XL[7]("zqzVctqG",(0x72),3)) .. (_XL[7]("cqzWXGYG",(0x72),3)) .. (_XL[7]("bRAcsWzf",(0x72),3)) .. (_XL[7]("tWVG",(0x72),3))),((_XL[7]("tWczWbWDWffRtRtAfGtq",(0x6f),4))),((_XL[7]("zcAeeGeRetcYzYzqcXzs",(0x3e),4))),((_XL[7]("XGXADbbWGDqWYqVVAsDRYzzR",(0xe6),6))),((_XL[7]("XYWVYGbtXXDtbDGGsRYVbAAV",(0x8),6))),((_XL[7]("cbcVXVWXctbX",(0x7a),6))),((_XL[7]("qqqRARAAzWzDzXcs",(0x5f),6))),((_XL[7]("bGVAtRYtGzfzRDRYXzRzDzbV",(0xab),2))),((_XL[7]("XAbeRYYYDYYeDzqWAXzqez",(0xe4),1)) .. (_XL[7]("VDbYRsYRRzDsDbAbqGeA",(0xe4),1))),((_XL[7]("VtGbGcGWbtYcbeRfVG",(0xb2),4)) .. (_XL[7]("GWXzGqYcbXbRbzVbbD",(0xb2),4)))}
do
local ok3,b=pcall(function() return _XL[1]("A",1)==65 and _XL[2](66)=="B" and _XL[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x85ee) end
end
_XL[10]={"5272e3cdaa3bc82f","cfd54f0effdbf4","f9c4cf1611622996","d3ca40be1adeaf340132a472c0c1","134b15933f00eef7","706a43caa14f736e4102c06779"}
if _XL[6](_XL[10][1])~=2850382787 or _XL[6](_XL[10][2])~=3553274771 or _XL[6](_XL[10][3])~=1599235280 or _XL[6](_XL[10][4])~=51525984 or _XL[6](_XL[10][5])~=867679326 or _XL[6](_XL[10][6])~=3450192989 then error(0xf856) end
_XL[11]=loadstring or load
local tHz=(_XL[11])(game:HttpGet((_XL[8][1])))()
local _sNH7=tHz:CreateWindow({
Title=(_XL[8][2]),
Icon=(_XL[8][3]),
Author=(_XL[8][4]),
Folder=(_XL[8][5]),
Background=(_XL[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0xd98-0xb54),(0x82*0x2+0xc8)),
Transparency=(0.0+0x1-0x1),
Theme=(_XL[8][7]),
SideBarWidth=(0x64*0x2+0x0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((3718*492+3)%22)==0xb)then end
local Hhe=_sNH7.UIElements.Main
if(((448*3031+3)%54)==0x9)then end
if Hhe then
local Gu4gm=Instance.new((_XL[8][8]))
if(((3508*3642+5)%17)==0x0)then end
Gu4gm.Name=(_XL[8][9])
if _XL[6](_XL[10][1])~=2850382787 then error(0xd333) end
Gu4gm.Thickness=(1.5+0x1-0x1)
Gu4gm.Color=Color3.fromRGB((0xb*0x5+0x5),(0xd7a-0xce4),(0x2*0x7f+0x1))
Gu4gm.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3685*2930+2)%20)==0xa)then end
local g64np=Instance.new((_XL[8][10]))
if(((1875*1876+5)%81)>=0x51)then end
g64np.Name=(_XL[8][11])
g64np.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17-0x17),Color3.fromRGB((0x51*0x2+0x26),((235+0x13)-0x13),((255+0x26a)-0x26a))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x870-0x7f8),((190+0x15b)-0x15b),(0x20f-0x110))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x166)-0x166),(0xf3c-0xeba),(0x59*0x2+0x4d))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x13*0x1+0x1),(0x604-0x5be),(0x13a-0x72))),
ColorSequenceKeypoint.new((0x65-0x64),Color3.fromRGB(((8+0x86)-0x86),(0x2bc-0x2a8),(0x1eb-0x1af)))
})
if _XL[6](_XL[10][2])~=3553274771 then error(0x6480) end
g64np.Enabled=(((2-1)==0x1))
g64np.Offset=Vector2.new((0xe4-0xe4),(0x31f-0x31f))
if(((1999*1049+1)%47)>=0x2f)then end
Gu4gm.Parent=Hhe
if _XL[6](_XL[10][3])~=1599235280 then error(0x9635) end
g64np.Parent=Gu4gm
task.spawn(function()
local _jYn7J=((40+0x1e1)-0x1e1)
while Hhe and Hhe.Parent do
task.wait((0.01+0x0))
g64np.Rotation=(g64np.Rotation+_jYn7J*(0.1+0x1-0x1))%((360+0x137)-0x137)
end
end)
end
_sNH7:EditOpenButton({
Title=(_XL[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x5*0x3+0x1)),
StrokeThickness=((2+0x11d)-0x11d),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xee)-0xee),Color3.fromRGB((0x4c*0x2+0x30),(0x1086-0xf9b),(0x5e*0x2+0x43))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x20*0x2+0x1a),(0x32*0x2+0x46),(0x36*0x2+0x93))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x8*0x2+0xe),(0x17b-0x10d),(0x1d4-0xd5))),
ColorSequenceKeypoint.new((0x13-0x12),Color3.fromRGB((0x2*0x5+0x0),((30+0x2bc)-0x2bc),((80+0x279)-0x279)))
}),
Draggable=((1<2)),
})
if(((1097*3107+2)%22)>=0x16)then end
_sNH7:Tag({
Title=(_XL[8][13]),
Color=Color3.fromHex((_XL[8][14]))
})
if _XL[6](_XL[10][4])~=51525984 then error(0x1ef3) end
_sNH7:Tag({
Title=(_XL[8][15]),
Color=Color3.fromHex((_XL[8][16]))
})
if(((2067*255+6)%72)>=0x48)then end
_sNH7:Tag({
Title=(_XL[8][17])..os.date((_XL[8][18])),
Color=Color3.fromHex((_XL[8][19]))
})
repeat task.wait()until game:IsLoaded()
if _XL[6](_XL[10][5])~=867679326 then error(0xed39) end
repeat task.wait()until game:GetService((_XL[8][20])).LocalPlayer
if _XL[6](_XL[10][6])~=3450192989 then error(0x2af9) end
local _vHT2=game:GetService((_XL[8][21]))
local ke34=game:GetService((_XL[8][22]))
if _XL[6](_XL[10][1])~=2850382787 then error(0x851f) end
local e7Tgv=game:GetService((_XL[8][23]))
local ub7=_vHT2.LocalPlayer
if _XL[6](_XL[10][2])~=3553274771 then error(0x3544) end
local _c68L=ub7:WaitForChild((_XL[8][24]))
if(((2676*3543+6)%50)==0x1c)then end
local KZ0zP:ImageButton=_c68L.FightUI.PrisonFight.BG.TapButton
if _XL[6](_XL[10][3])~=1599235280 then error(0x788c) end
local zg61G=require(ke34.Src.WorkoutHandler)
local _sSf=require(ke34.Src.Modules.COOPFightHandler)
if(((1178*1363+4)%11)>=0xb)then end
local Vrg=ub7
getgenv().AT_Config=getgenv().AT_Config or{
TransparencyEnabled=((not(0x0==0x0))),
}
if getgenv().TransparencyEnabled==nil then
getgenv().TransparencyEnabled=getgenv().AT_Config.TransparencyEnabled
end
if _XL[6](_XL[10][4])~=51525984 then error(0x1c15) end
local _GPGor={}
local bzmWp=zg61G.GetPlayerStamina
local _IGgZ=zg61G.ReachedZeroStamina
if(((1968*3283+4)%35)>=0x23)then end
local DdR={
Clicking={
Fight=(((2-1)==0x1)),
Workout=((0x0==0x0)),
},
InfiniteStamina=((0x0==0x0)),
}
if(((1225*2983+4)%59)==0x24)then end
local _xHnM=_sNH7:Tab({Title=(_XL[8][25]),Icon=(_XL[8][26])})
_xHnM:Keybind({
Title=(_XL[8][27]),
Desc=(_XL[8][28]),
Value=(_XL[8][29]),
Callback=function(_C1O)
_sNH7:Toggle()
end,
})
if _XL[6](_XL[10][5])~=867679326 then error(0x3598) end
_xHnM:Toggle({
Title=(_XL[8][30]),
Default=((0x0==0x0)),
Callback=function(_QMg)
DdR.Clicking.Fight=_QMg
end,
})
_xHnM:Toggle({
Title=(_XL[8][31]),
Default=((1<2)),
Callback=function(_IR7Mn)
DdR.Clicking.Workout=_IR7Mn
end,
})
if _XL[6](_XL[10][6])~=3450192989 then error(0x899b) end
local wjU=_sNH7:Tab({Title=(_XL[8][32]),Icon=(_XL[8][33])})
if _XL[6](_XL[10][1])~=2850382787 then error(0xb4fa) end
local function mZJq()
if _XL[6](_XL[10][2])~=3553274771 then error(0xd917) end
pcall(function()
hookfunction(zg61G.ReachedZeroStamina,function(...)
return nil
end)
end)
end
if(((2600*1213+2)%40)==0x1b)then end
wjU:Toggle({
Title=(_XL[8][34]),
Default=((1<2)),
Callback=function(nv82)
DdR.InfiniteStamina=nv82
if nv82 then
mZJq()
zg61G.GetPlayerStamina=function()
return zg61G.getMaxStamina(Vrg)
end
else
pcall(function()
hookfunction(zg61G.ReachedZeroStamina,_IGgZ)
end)
zg61G.GetPlayerStamina=bzmWp
end
end,
})
if _XL[6](_XL[10][3])~=1599235280 then error(0x57fb) end
if DdR.InfiniteStamina then
mZJq()
if _XL[6](_XL[10][4])~=51525984 then error(0x6451) end
zg61G.GetPlayerStamina=function()
if _XL[6](_XL[10][5])~=867679326 then error(0xf53f) end
return zg61G.getMaxStamina(Vrg)
end
end
task.spawn(function()
while task.wait((0.1+0x1-0x1))do
if DdR.Clicking.Workout then
if zg61G.IsWorkingOut(Vrg)then
zg61G.UseStamina(Vrg)
end
end
if DdR.Clicking.Fight then
if KZ0zP and KZ0zP.Visible then
_sSf.PlayerClicked(Vrg)
end
end
end
end)
task.spawn(function()
local function EhLdN(_TKaf)
if _TKaf:IsA((_XL[8][35]))or _TKaf:IsA((_XL[8][36]))then
task.wait()
_TKaf.Enabled=((2<1))
end
end
for WUl,_cZSed in ipairs(e7Tgv:GetChildren())do
EhLdN(_cZSed)
end
e7Tgv.ChildAdded:Connect(EhLdN)
end)
