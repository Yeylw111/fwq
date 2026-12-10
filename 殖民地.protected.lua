--[[ This file is protected by ylw ]]
local _Gu={}
_Gu[1],_Gu[2],_Gu[3]=string.byte,string.char,table.concat
_Gu[4]=(function()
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
_Gu[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Gu[1](s,i))%0x100000000 end
return h%0x100000000
end
_Gu[5]={}
do local t="YqzVXAtbReWGfDcs" for i=1,#t do _Gu[5][_Gu[1](t,i)]=i-1 end end
_Gu[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Gu[2](_Gu[4](_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Gu[2]((_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Gu[4](_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)],(k*j)%256) o[j]=_Gu[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Gu[2]((_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Gu[2](_Gu[4](_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Gu[5][_Gu[1](s,i*2-1)]*16+_Gu[5][_Gu[1](s,i*2)] o[j]=_Gu[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Gu[3](o)
end
_Gu[8]={((_Gu[7]("eGRzRDRfRfVRzWzbbetsttVWbYbVteXRAtXX",(0xf8),5)) .. (_Gu[7]("RtRAefRceftDtGbftctYtAVWbXbAbYYsbWXV",(0xf8),5)) .. (_Gu[7]("RWeWRcfDfcVVzWzAzXbfbXbztXVAbAXAXzXz",(0xf8),5)) .. (_Gu[7]("RYDeeXeDettfzWtAtWtbbsVWtVtzte",(0xf8),5))),((_Gu[7]("sRYfYGYVGRcfsV",(0x4f),4))),((_Gu[7]("fYfXWDWz",(0xf),6))),((_Gu[7]("ezRXzWtcXRXt",(0xe3),1))),((_Gu[7]("qqzAzXqfDqYAYf",(0x36),4))),((_Gu[7]("ftfDfRGsGDbststWeDeWWYRsebbsXtbtbDbtVVARAstc",(0x9d),4)) .. (_Gu[7]("fWDYRARYbGbXWWWXebWYAGeeRVeXXbRAbVtsbbzctzAW",(0x9d),4)) .. (_Gu[7]("GsGDfbbcGbWtWeWetAeWeeRRReRzbbbbbDRYbztGteAt",(0x9d),4)) .. (_Gu[7]("fzGRRARtRVbGbYbYtstetYAfAAXsAqXqbcbbtG",(0x9d),4))),((_Gu[7]("GAeARAeq",(0xf7),5))),((_Gu[7]("sYcqsRDWfVDGDfDs",(0xd1),5))),((_Gu[7]("GtWbeWRcRVeGRYtbtbRR",(0xc2),6))),((_Gu[7]("WteARcGXecefefeVebeR",(0xaa),4))),((_Gu[7]("zeYzYXqqVYYRqfcXcWcVcbsR",(0x34),5))),((_Gu[7]("qXRqcXDcqfYWcW",(0x2e),3))),((_Gu[7]("bAYczXtRzG",(0x6c),4)) .. (_Gu[7]("VqtszezbtY",(0x6c),4)) .. (_Gu[7]("VDXYtGVRVV",(0x6c),4)) .. (_Gu[7]("btqRzc",(0x6c),4))),((_Gu[7]("tRRtbYbfttbzAf",(0xb6),4))),((_Gu[7]("RczqqAGbqWqWGcDYsV",(0x9d),3))),((_Gu[7]("qVYWcGczDeDYcW",(0x5),6))),((_Gu[7]("bYzAYRbGzRzeXqVDqGAezXYzRVef",(0xc9),5))),((_Gu[7]("qzXqqYYVXtYqsXzc",(0xe),4))),((_Gu[7]("cYscscRsRWebeb",(0xe0),5))),((_Gu[7]("RzfGVGtAVfztAqXGAqVVtGXR",(0x59),1))),((_Gu[7]("RRbqtttVtq",(0xc1),6))),((_Gu[7]("GfGXAGWYWbXYRsAfzbbfAzYRARAccf",(0xcd),6))),((_Gu[7]("sqGGAzbfRXRc",(0xc9),3))),((_Gu[7]("VetceYVAzqbcXXqftR",(0x7a),2)) .. (_Gu[7]("AfXqeYVGXbbDXzYDtt",(0x7a),2))),((_Gu[7]("eWWfWAWqWRRzezRcRtRs",(0xb3),4))),((_Gu[7]("csWeWXWcGDesWbGGGVWf",(0x5d),5))),((_Gu[7]("YstDXbqAbeAcqqXGXf",(0x72),5)) .. (_Gu[7]("YsAAtWqXXGbtqfARAt",(0x72),5))),((_Gu[7]("qeVDqAqcqtcs",(0x3e),1)) .. (_Gu[7]("zWzfYYqtzfsR",(0x3e),1)) .. (_Gu[7]("zXzWYXqAqW",(0x3e),1))),((_Gu[7]("RqqGVetsYszRtYsczRAAse",(0x62),4)) .. (_Gu[7]("XWbezqqttWzXzsAsqGqX",(0x62),4))),((_Gu[7]("RtYDsARGRVfRRz",(0x87),3))),((_Gu[7]("zqVcVRzWVe",(0x27),4))),((_Gu[7]("DfztctfzqqfDWRsfGWeYcW",(0xfb),2)) .. (_Gu[7]("zDftGWqGfXDzYVfsfeccWt",(0xfb),2)) .. (_Gu[7]("sYcGzVcbDYYWDAessAeAeX",(0xfb),2))),((_Gu[7]("ssDcDXfqDcffGz",(0x56),5))),((_Gu[7]("VeYzstcbsbDDDbGbWq",(0x5d),1))),((_Gu[7]("GbtVbsWWVstXeeXRAzRDzb",(0x29),4)) .. (_Gu[7]("bfGzAztGWVbAVXetzGAY",(0x29),4))),((_Gu[7]("bRRWzfbXbqtfttqVtqADXAAq",(0xe5),4))),((_Gu[7]("VXXGVGXcVAVDVe",(0x17),4))),((_Gu[7]("DsfVsGGGcqDYtYqWYX",(0x2a),1)) .. (_Gu[7]("DzsscGGesXfGtYVtzG",(0x2a),1))),((_Gu[7]("fAGtWWeDesWe",(0xf3),6)) .. (_Gu[7]("GXffGzWReYeW",(0xf3),6)) .. (_Gu[7]("GWWsWfezRf",(0xf3),6))),((_Gu[7]("AtAfXXXYAXYA",(0x11),5))),((_Gu[7]("GsDDsbRAce",(0x2a),5)) .. (_Gu[7]("ssGfDtsGRt",(0x2a),5)) .. (_Gu[7]("DffAGRDeDG",(0x2a),5)) .. (_Gu[7]("GzsbfARRcV",(0x2a),5)) .. (_Gu[7]("Dz",(0x2a),5))),((_Gu[7]("ebRfzVeRGsRAVGYq",(0x36),3))),((_Gu[7]("eWbfzAXstRYDXzAbsVzAVsDA",(0xb5),6))),((_Gu[7]("ecesVcRARtzVARtDYeVGAAcG",(0xcb),6))),((_Gu[7]("tftRtqVs",(0xe4),2))),((_Gu[7]("fzWtGXWqWYeqWq",(0xe9),6))),((_Gu[7]("qeYDYXqt",(0x62),6))),((_Gu[7]("sGDscDDWDefWDW",(0x22),6))),((_Gu[7]("sRAWYWqsXY",(0x55),2)) .. (_Gu[7]("ADzqszXRDD",(0x55),2)) .. (_Gu[7]("zRYDXsqDsG",(0x55),2)) .. (_Gu[7]("VtAecGsWXz",(0x55),2)) .. (_Gu[7]("qA",(0x55),2))),((_Gu[7]("eVcsDGeRqXYRtsqWzRbAYszt",(0xb9),5))),((_Gu[7]("efGbcbGXbtDX",(0xe6),2)) .. (_Gu[7]("GqGAcRbGWfDq",(0xe6),2)) .. (_Gu[7]("fbGRcWReRXDz",(0xe6),2)) .. (_Gu[7]("eqRecGeGGYDq",(0xe6),2)) .. (_Gu[7]("fGebcbRzGVDA",(0xe6),2))),((_Gu[7]("ttbXbWbq",(0xe7),4)) .. (_Gu[7]("bDbztGbe",(0xe7),4)) .. (_Gu[7]("bebVADbe",(0xe7),4)) .. (_Gu[7]("RVRqtGtf",(0xe7),4)) .. (_Gu[7]("be",(0xe7),4))),((_Gu[7]("WXVtXYeX",(0x40),4)) .. (_Gu[7]("tzVfebzf",(0x40),4)) .. (_Gu[7]("tAeDVWAA",(0x40),4)) .. (_Gu[7]("WqtGAGez",(0x40),4)) .. (_Gu[7]("bRtX",(0x40),4))),((_Gu[7]("ftcqsAsqsG",(0x44),5))),((_Gu[7]("DXGscXGcWbWseRefReRYbWeR",(0xd2),6))),((_Gu[7]("RGeYAGbqbRtYtbAVAtXsXAqb",(0xce),2))),((_Gu[7]("sGcDcVDGGscYDDfVWG",(0x50),2))),((_Gu[7]("VVezDAeXcA",(0x31),3))),((_Gu[7]("YAsYqAcsDRcYfefDGWGqWGfe",(0x3),6))),((_Gu[7]("ftsRszfbDWWWGVWDRRGcbVbW",(0x77),1))),((_Gu[7]("GGWDWVeGbsWYeDRVtG",(0x10),2))),((_Gu[7]("qfzqcfYzYesqsRcXcbcYDtWR",(0x5f),2))),((_Gu[7]("DtVVAWWbczcG",(0x75),3)) .. (_Gu[7]("AAsYRWAXzVzG",(0x75),3)) .. (_Gu[7]("zXDqWWsAczqG",(0x75),3))),((_Gu[7]("GADzfzGcfY",(0x93),4))),((_Gu[7]("sVDDDGDtDsWsWzGXWDRGGWGG",(0x57),5))),((_Gu[7]("qcXYVcVezWVzqszGqRstqsYc",(0x1f),4))),((_Gu[7]("fDfcYVWXsGRGDcGYVt",(0x73),3))),((_Gu[7]("YVAzYAbXqA",(0xc1),3))),((_Gu[7]("VscecscWcGcVcccYsqDsccsb",(0x3d),5))),((_Gu[7]("GWXXRcWbcsGetYAGWzRDWXVD",(0x19),3))),((_Gu[7]("eWeRezRWettAARtztW",(0xb6),6))),((_Gu[7]("tqXfbqXGVXVfzAzeqtYDYbzA",(0x5f),6))),((_Gu[7]("scAVXccA",(0xc2),6)) .. (_Gu[7]("AesXzXVf",(0xc2),6)) .. (_Gu[7]("VqXqccXb",(0xc2),6)) .. (_Gu[7]("sDAezVcz",(0xc2),6)) .. (_Gu[7]("AqXY",(0xc2),6))),((_Gu[7]("tq",(0x39),2))),((_Gu[7]("sffsztGefsqq",(0x24),2)) .. (_Gu[7]("sDDAzbfzGbqY",(0x24),2)) .. (_Gu[7]("YVzsssfXqRAV",(0x24),2)) .. (_Gu[7]("DtzffDDeqecz",(0x24),2)) .. (_Gu[7]("AGWG",(0x24),2))),((_Gu[7]("RYWYRsRcezttbsXb",(0xbb),1))),((_Gu[7]("zqYVccsqsVfADcWY",(0x5c),1))),((_Gu[7]("zXYsXqDXcWzf",(0x3f),2)) .. (_Gu[7]("qqcAXXsfDzzG",(0x3f),2)) .. (_Gu[7]("qcXWqWDsVVtc",(0x3f),2)) .. (_Gu[7]("sqXbcRsXVXsD",(0x3f),2)) .. (_Gu[7]("btft",(0x3f),2))),((_Gu[7]("tGtetRtYXfAqAzqc",(0xcf),2))),((_Gu[7]("YtccXtYcVtRcfbXf",(0xc8),3)))}
do
local ok3,b=pcall(function() return _Gu[1]("A",1)==65 and _Gu[2](66)=="B" and _Gu[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x80c1) end
end
_Gu[10]={"8017d22099ca34001989cb2","3a652d1b373e","4f65e31e29e9015d20272e6","a6cf0f732777fe6d498","00b6a0fcdb132ca1d8b15309"}
if _Gu[6](_Gu[10][1])~=2060973093 or _Gu[6](_Gu[10][2])~=1131841534 or _Gu[6](_Gu[10][3])~=428308914 or _Gu[6](_Gu[10][4])~=1083765379 or _Gu[6](_Gu[10][5])~=517236363 then error(0xf449) end
_Gu[11]=loadstring or load
local EkhyO=(_Gu[11])(game:HttpGet((_Gu[8][1])))()
if(((2777*2942+2)%81)==0x49)then end
local mdxZ=EkhyO:CreateWindow({
Title=(_Gu[8][2]),
Icon=(_Gu[8][3]),
Author=(_Gu[8][4]),
Folder=(_Gu[8][5]),
Background=(_Gu[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x498-0x254),(0x8b*0x2+0xb6)),
Transparency=(0.0*1.0),
Theme=(_Gu[8][7]),
SideBarWidth=((200+0x2a2)-0x2a2),
ScrollBarEnabled=((1<2)),
})
local BNf=mdxZ.UIElements.Main
if _Gu[6](_Gu[10][1])~=2060973093 then error(0x8ac1) end
if BNf then
local _LPpi=Instance.new((_Gu[8][8]))
_LPpi.Name=(_Gu[8][9])
_LPpi.Thickness=(1.5+0x1-0x1)
_LPpi.Color=Color3.fromRGB((0x16*0x2+0x10),(0x156-0xc0),(0x312-0x213))
_LPpi.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _X9P=Instance.new((_Gu[8][10]))
_X9P.Name=(_Gu[8][11])
_X9P.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x289)-0x289),Color3.fromRGB((0xb*0x12+0x2),(0x43d-0x352),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x1fc-0x184),((190+0x167)-0x167),(0x414-0x315))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x1a*0x1+0xe),(0x17c-0xfa),(0x5f*0x2+0x41))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x31e)-0x31e),(0x9f-0x59),(0x397-0x2cf))),
ColorSequenceKeypoint.new(((1+0x83)-0x83),Color3.fromRGB(((8+0x17d)-0x17d),(0xd3-0xbf),((60+0x46)-0x46)))
})
_X9P.Enabled=((0x0==0x0))
_X9P.Offset=Vector2.new((0x276-0x276),(0x144-0x144))
_LPpi.Parent=BNf
if _Gu[6](_Gu[10][2])~=1131841534 then error(0x1f00) end
_X9P.Parent=_LPpi
if(((1946*3397+5)%27)>=0x1b)then end
task.spawn(function()
local wGR=((40+0x5d)-0x5d)
while BNf and BNf.Parent do
task.wait((0.01*1.0))
_X9P.Rotation=(_X9P.Rotation+wGR*(0.1+0x0))%(0x2dd-0x175)
end
end)
end
mdxZ:EditOpenButton({
Title=(_Gu[8][12]),
Icon="",
CornerRadius=UDim.new((0x2c3-0x2c3),(0x8*0x2+0x0)),
StrokeThickness=(0x35-0x33),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x4b-0x4b),Color3.fromRGB((0x10*0x2+0xa8),(0x58*0x2+0x3b),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x27*0x2+0xc),(0x42*0x2+0x26),(0x50*0x2+0x5f))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1e0-0x1c2),((110+0x323)-0x323),(0x51*0x2+0x5d))),
ColorSequenceKeypoint.new((0x1e-0x1d),Color3.fromRGB(((10+0x128)-0x128),(0x276-0x258),(0x320-0x2d0)))
}),
Draggable=((1<2)),
})
if(((2792*3749+1)%95)==0x4d)then end
mdxZ:Tag({
Title=(_Gu[8][13]),
Color=Color3.fromHex((_Gu[8][14]))
})
if _Gu[6](_Gu[10][3])~=428308914 then error(0xe599) end
mdxZ:Tag({
Title=(_Gu[8][15]),
Color=Color3.fromHex((_Gu[8][16]))
})
mdxZ:Tag({
Title=(_Gu[8][17])..os.date((_Gu[8][18])),
Color=Color3.fromHex((_Gu[8][19]))
})
local g6F=(0x184-0x17a)
local function kOHaQ(nig1F)
local ZsNML={[(0x98-0x97)]=nig1F.Humanoid,[((2+0xe8)-0xe8)]=((not(0x0==0x0)))}
game.Players.LocalPlayer.Character.Machete.doDamage:FireServer(unpack(ZsNML))
end
local aWwMZ=mdxZ:Tab({Title=(_Gu[8][20]),Icon=(_Gu[8][21])})
local Xn2=mdxZ:Tab({Title=(_Gu[8][22]),Icon=(_Gu[8][23])})
if _Gu[6](_Gu[10][4])~=1083765379 then error(0x511d) end
aWwMZ:Keybind({
Title=(_Gu[8][24]),
Desc=(_Gu[8][25]),
Value=(_Gu[8][26]),
Callback=function(_PGtRI)
mdxZ:Toggle()
end,
})
if _Gu[6](_Gu[10][5])~=517236363 then error(0xb90e) end
local _cLCD={}
local zBgx9={}
if(((2964*514+4)%36)==0x15)then end
aWwMZ:Toggle({
Title=(_Gu[8][27]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_oZ2j)
_cLCD.SkipDay=_oZ2j
spawn(function()
while _cLCD.SkipDay do
task.wait()
pcall(function()
game:GetService((_Gu[8][28])).Events.SkipDay:FireServer()
end)
end
end)
end
})
if _Gu[6](_Gu[10][1])~=2060973093 then error(0x2e96) end
aWwMZ:Toggle({
Title=(_Gu[8][29]),
Desc="",
Value=((2<1)),
Callback=function(_leLq3)
_cLCD.AutoMoney=_leLq3
spawn(function()
while _cLCD.AutoMoney do
task.wait()
pcall(function()
game:GetService((_Gu[8][30])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((_Gu[8][31]))
end)
end
end)
end
})
aWwMZ:Toggle({
Title=(_Gu[8][32]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_WlTs)
_cLCD.AutoSurvivors=_WlTs
spawn(function()
while _cLCD.AutoSurvivors do
task.wait()
pcall(function()
game:GetService((_Gu[8][33])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((_Gu[8][34]))
end)
end
end)
end
})
aWwMZ:Toggle({
Title=(_Gu[8][35]),
Desc=(_Gu[8][36]),
Value=((2<1)),
Callback=function(bVqY)
_cLCD.AutoFire=bVqY
spawn(function()
while _cLCD.AutoFire do
task.wait()
pcall(function()
game:GetService((_Gu[8][37])).LocalPlayer.Character.Flamethrower.Remotes.Fire:InvokeServer()
end)
end
end)
end
})
if(((1484*2610+2)%92)>=0x5c)then end
aWwMZ:Toggle({
Title=(_Gu[8][38]),
Desc="",
Value=((2<1)),
Callback=function(Re6G)
_cLCD.AutoCreate=Re6G
spawn(function()
while _cLCD.AutoCreate do
task.wait()
pcall(function()
local RI8=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((_Gu[8][39])).Events.CreateItem:FireServer((_Gu[8][40]),CFrame.new(RI8)*CFrame.Angles(-(0x123-0x123),(0x321-0x321),-((0+0x2db)-0x2db)),(0.5+0x1-0x1))
end)
end
end)
end
})
aWwMZ:Toggle({
Title=(_Gu[8][41]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(OYVZ)
_cLCD.AutoPotup=OYVZ
spawn(function()
while _cLCD.AutoPotup do
task.wait()
pcall(function()
for hiW,JgQl in next,workspace.Humans:GetChildren()do
if JgQl.Name==(_Gu[8][42])then
game.Players.LocalPlayer:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position+Vector3.new(((0+0xc1)-0xc1),(0x12b-0x12b),-(0x25d-0x25b)))
fireproximityprompt(JgQl.Head.popUp.ProximityPrompt)
end
end
end)
end
end)
end
})
aWwMZ:Toggle({
Title=(_Gu[8][43]),
Desc="",
Value=((2<1)),
Callback=function(Kb10)
_cLCD.AutoCollection=Kb10
spawn(function()
while _cLCD.AutoCollection do
task.wait()
pcall(function()
local _kVoI2=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
for _HHU7,r3w in next,workspace.Items:GetChildren()do
r3w:PivotTo(CFrame.new(_kVoI2))
end
end)
end
end)
end
})
aWwMZ:Toggle({
Title=(_Gu[8][44]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_wRG)
_cLCD.AutoHit=_wRG
spawn(function()
while _cLCD.AutoHit do
task.wait()
pcall(function()
for BDiam,T4UwE in ipairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if T4UwE:IsA((_Gu[8][45]))and T4UwE.Name==(_Gu[8][46])then
T4UwE.Parent=game.Players.LocalPlayer.Character
wait()
T4UwE:Activate()
end
end
for UfW,uO8B in ipairs(game.Players.LocalPlayer.Character:GetChildren())do
if uO8B:IsA((_Gu[8][47]))and uO8B.Name==(_Gu[8][48])then
uO8B:Activate()
end
end
end)
end
end)
end
})
if(((1031*3471+2)%48)==0x3)then end
aWwMZ:Button({
Title=(_Gu[8][49]),
Desc="",
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Base.roof.CFrame
end
})
if _Gu[6](_Gu[10][2])~=1131841534 then error(0x4392) end
aWwMZ:Button({
Title=(_Gu[8][50]),
Desc=(_Gu[8][51]),
Callback=function()
local _bu5s9=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((_Gu[8][52])).Events.PlaceBase:FireServer(_bu5s9.X,_bu5s9.Y,_bu5s9.Z+(0x10*0x2+0x26))
end
})
Xn2:Toggle({
Title=(_Gu[8][53]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_maI)
_cLCD.MonsterWaveESP=_maI
if _maI then
for GXw,DkhB in ipairs(workspace.WaveZombies:GetChildren())do
if DkhB:IsA((_Gu[8][54]))and not DkhB:FindFirstChild((_Gu[8][55]))then
local btfD=Instance.new((_Gu[8][56]))
btfD.Parent=DkhB
btfD.Adornee=DkhB
btfD.Size=UDim2.new((0x123-0x123),(0x168-0x154),(0x124-0x124),((20+0x2e5)-0x2e5))
btfD.StudsOffset=Vector3.new(((0+0xf9)-0xf9),(0x6c-0x69),(0x192-0x192))
btfD.AlwaysOnTop=((not(0x1==0x0)))
local hUYJM=Instance.new((_Gu[8][57]))
hUYJM.Parent=btfD
hUYJM.Size=UDim2.new(((1+0x328)-0x328),(0x247-0x247),(0x221-0x220),(0x0-0x0))
hUYJM.BackgroundTransparency=(0x1ef-0x1ee)
hUYJM.Text=DkhB.Name
hUYJM.TextColor3=Color3.new((0x1a-0x19),(0x156-0x156),((0+0x1fb)-0x1fb))
hUYJM.TextStrokeTransparency=(0.5+0x1-0x1)
hUYJM.TextScaled=(((0x1+0x0)==0x1))
end
end
zBgx9.MonsterWaveESP=workspace.WaveZombies.ChildAdded:Connect(function(_cd85J)
if _cd85J:IsA((_Gu[8][58]))and _cLCD.MonsterWaveESP then
task.wait()
if not _cd85J:FindFirstChild((_Gu[8][59]))then
local shN0=Instance.new((_Gu[8][60]))
shN0.Parent=_cd85J
shN0.Adornee=_cd85J
shN0.Size=UDim2.new((0xc6-0xc6),(0x6*0x3+0x2),(0x0-0x0),(0x2*0xa+0x0))
shN0.StudsOffset=Vector3.new(((0+0x87)-0x87),(0x1e-0x1b),((0+0x202)-0x202))
shN0.AlwaysOnTop=(((0x1+0x0)==0x1))
local I1MSn=Instance.new((_Gu[8][61]))
I1MSn.Parent=shN0
I1MSn.Size=UDim2.new(((1+0x30b)-0x30b),((0+0x1c6)-0x1c6),(0x25-0x24),(0xee-0xee))
I1MSn.BackgroundTransparency=(0x373-0x372)
I1MSn.Text=_cd85J.Name
I1MSn.TextColor3=Color3.new((0x1fe-0x1fd),(0x349-0x349),(0x2a2-0x2a2))
I1MSn.TextStrokeTransparency=(0.5+0x1-0x1)
I1MSn.TextScaled=((1<2))
end
end
end)
else
if zBgx9.MonsterWaveESP then
zBgx9.MonsterWaveESP:Disconnect()
zBgx9.MonsterWaveESP=nil
end
for nO3RB,YeD in ipairs(workspace.WaveZombies:GetChildren())do
if YeD:FindFirstChild((_Gu[8][62]))then
YeD.BillboardGui:Destroy()
end
end
end
end
})
Xn2:Toggle({
Title=(_Gu[8][63]),
Desc="",
Value=((0x0==0x1)),
Callback=function(gIA6)
_cLCD.MapMonsterESP=gIA6
if gIA6 then
for lOAm,Gdezj in ipairs(workspace.MapZombies:GetChildren())do
if Gdezj:IsA((_Gu[8][64]))and not Gdezj:FindFirstChild((_Gu[8][65]))then
local AWe=Instance.new((_Gu[8][66]))
AWe.Parent=Gdezj
AWe.Adornee=Gdezj
AWe.Size=UDim2.new((0x1a3-0x1a3),((20+0x93)-0x93),(0x343-0x343),((20+0x27b)-0x27b))
AWe.StudsOffset=Vector3.new((0x12a-0x12a),(0x18-0x15),(0x45-0x45))
AWe.AlwaysOnTop=((1<2))
local klBjs=Instance.new((_Gu[8][67]))
klBjs.Parent=AWe
klBjs.Size=UDim2.new((0x37b-0x37a),(0x2d3-0x2d3),(0x97-0x96),(0x132-0x132))
klBjs.BackgroundTransparency=((1+0x89)-0x89)
klBjs.Text=Gdezj.Name
klBjs.TextColor3=Color3.new(((1+0x261)-0x261),(0xf1-0xf1),(0x37-0x37))
klBjs.TextStrokeTransparency=(0.5+0x0)
klBjs.TextScaled=(((0x1+0x0)==0x1))
end
end
zBgx9.MapMonsterESP=workspace.MapZombies.ChildAdded:Connect(function(wva)
if wva:IsA((_Gu[8][68]))and _cLCD.MapMonsterESP then
task.wait()
if not wva:FindFirstChild((_Gu[8][69]))then
local eAVfT=Instance.new((_Gu[8][70]))
eAVfT.Parent=wva
eAVfT.Adornee=wva
eAVfT.Size=UDim2.new(((0+0x2f8)-0x2f8),(0xf*0x1+0x5),(0x22b-0x22b),(0xa*0x2+0x0))
eAVfT.StudsOffset=Vector3.new((0x1e4-0x1e4),(0x24-0x21),(0x190-0x190))
eAVfT.AlwaysOnTop=(((2-1)==0x1))
local _y3h=Instance.new((_Gu[8][71]))
_y3h.Parent=eAVfT
_y3h.Size=UDim2.new((0x3e-0x3d),(0x10c-0x10c),(0x26-0x25),(0x22a-0x22a))
_y3h.BackgroundTransparency=(0x9b-0x9a)
_y3h.Text=wva.Name
_y3h.TextColor3=Color3.new((0xde-0xdd),(0x22c-0x22c),(0x1b1-0x1b1))
_y3h.TextStrokeTransparency=(0.5+0x1-0x1)
_y3h.TextScaled=((0x0==0x0))
end
end
end)
else
if zBgx9.MapMonsterESP then
zBgx9.MapMonsterESP:Disconnect()
zBgx9.MapMonsterESP=nil
end
for rgmG,WhokS in ipairs(workspace.MapZombies:GetChildren())do
if WhokS:FindFirstChild((_Gu[8][72]))then
WhokS.BillboardGui:Destroy()
end
end
end
end
})
Xn2:Slider({
Title=(_Gu[8][73]),
Desc=(_Gu[8][74]),
Value={Min=(0x25a-0x25a),Max=(0x3*0x2+0x2c),Default=(0x2*0x2+0x6)},
Callback=function(_DyN1Y)
g6F=_DyN1Y
end
})
Xn2:Toggle({
Title=(_Gu[8][75]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(aptVK)
_cLCD.KillAura=aptVK
spawn(function()
while _cLCD.KillAura do
task.wait()
pcall(function()
local Irb=game.Players.LocalPlayer.Character
if Irb then
for AxJqJ,Mau in pairs(workspace.WaveZombies:GetChildren())do
if Mau:FindFirstChild((_Gu[8][76]))and Mau.Humanoid.Health>(0x2d9-0x2d9)then
local _ffQ3=(Mau.HumanoidRootPart.Position-Irb.HumanoidRootPart.Position).Magnitude
if _ffQ3<g6F then
kOHaQ(Mau)
end
end
end
for ttoHZ,OZrg in pairs(workspace.MapZombies:GetChildren())do
if OZrg:FindFirstChild((_Gu[8][77]))and OZrg.Humanoid.Health>(0x1df-0x1df)then
local zxD=(OZrg.HumanoidRootPart.Position-Irb.HumanoidRootPart.Position).Magnitude
if zxD<g6F then
kOHaQ(OZrg)
end
end
end
end
end)
end
end)
end
})
Xn2:Toggle({
Title=(_Gu[8][78]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(qOTs)
_cLCD.KillAll=qOTs
spawn(function()
while _cLCD.KillAll do
task.wait()
pcall(function()
for TL1,ZV8w in pairs(workspace.WaveZombies:GetChildren())do
if ZV8w:FindFirstChild((_Gu[8][79]))and ZV8w.Humanoid.Health>(0x379-0x379)then
kOHaQ(ZV8w)
end
end
for _Cj9j,l2p in pairs(workspace.MapZombies:GetChildren())do
if l2p:FindFirstChild((_Gu[8][80]))and l2p.Humanoid.Health>((0+0x383)-0x383)then
kOHaQ(l2p)
end
end
end)
end
end)
end
})
