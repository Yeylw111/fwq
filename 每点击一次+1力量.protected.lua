--[[ This file is protected by ylw ]]
local N1={}
N1[1],N1[2],N1[3]=string.byte,string.char,table.concat
N1[4]=(function()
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
N1[6]=function(s)
local h=0
for i=1,#s do h=(h*131+N1[1](s,i))%0x100000000 end
return h%0x100000000
end
N1[5]={}
do local t="qzAYsbeDWRftXVcG" for i=1,#t do N1[5][N1[1](t,i)]=i-1 end end
N1[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=N1[2](N1[4](N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=N1[2]((N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=N1[4](N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)],(k*j)%256) o[j]=N1[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=N1[2]((N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=N1[2](N1[4](N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=N1[5][N1[1](s,i*2-1)]*16+N1[5][N1[1](s,i*2)] o[j]=N1[2]((255-((e-(k+j*9)%256))%256)) end
end
return N1[3](o)
end
N1[8]={((N1[7]("WfbRRqWtDWYXDtecbceebRbYsqsWYsYtYezXAWzszRqDGctcqqcYcVfYRXfqVAXWXbtcft",(0x3c),2)) .. (N1[7]("RcRtRqsYDXDqezeeAzbRsVYcsYGcYtAbztzWzsVszzGVGbGttzfWfYRcRDRqXGtVXYfW",(0x3c),2))),((N1[7]("WccbqfXefcWefX",(0x68),3))),((N1[7]("WRDbDXDD",(0xfb),2))),((N1[7]("RGtzbYfDRbRt",(0xbe),4))),((N1[7]("ebbYAfYeDVYYzA",(0x1c),1))),((N1[7]("sVsestYXAfbXbXfGcfGYVYVXtsfXGbWtRfeGAqsbsXsGAGADeXbtseftGt",(0x18),1)) .. (N1[7]("sXbYbqeYAtqDqsfGGGGGXzXDccfetcWRRzDzAqDzsWbGAVDGYsqDzecYGs",(0x18),1)) .. (N1[7]("DfbebqYtYDqfzXczcRXbReWYGWGWctVVXXYfYtARzfqsDfDcAVqszq",(0x18),1))),((N1[7]("tRezDzeV",(0xfd),5))),((N1[7]("beVeYeqDXDVbVsGb",(0xa0),3))),((N1[7]("fGfcftfDfADfWbWcDcsV",(0x4),2))),((N1[7]("DeeGecbcscbebXbVbbsf",(0x10),5))),((N1[7]("fGRXWeRYtcWcRceeeXeVebDf",(0xf5),5))),((N1[7]("RzWGRceAYzsDsc",(0xd0),1))),((N1[7]("DeqGAbeRAXzR",(0x6b),4)) .. (N1[7]("DbAGAVeeAfAV",(0x6b),4)) .. (N1[7]("DesYYceWqfAq",(0x6b),4))),((N1[7]("WDfbWGRtWbRzDt",(0x97),4))),((N1[7]("VbqeAtGtXqzDcsfeqsfbtccc",(0x1),2)) .. (N1[7]("VVXcARVstXzqbbsWtDttcc",(0x1),2))),((N1[7]("csqAGVGWGYVWVY",(0x3a),4))),((N1[7]("YssDtfReczfDWzXReRbctYbfDVRc",(0xb2),2))),((N1[7]("WcGVssftYeRRfDst",(0x19),3))),((N1[7]("zsDXeezVAcYVXD",(0x2a),1))),((N1[7]("AtAftGqsqXfW",(0x85),6))),((N1[7]("efbbeesfbDbA",(0x3),4)) .. (N1[7]("bVeDbDsVzcqc",(0x3),4)) .. (N1[7]("ADARzczXzbqG",(0x3),4)) .. (N1[7]("YzAbAsAqzV",(0x3),4))),((N1[7]("zfYsqYbt",(0x25),3)) .. (N1[7]("bGYzbYeV",(0x25),3)) .. (N1[7]("fGYDzsAV",(0x25),3)) .. (N1[7]("Xfzecqbt",(0x25),3)) .. (N1[7]("DqVV",(0x25),3))),((N1[7]("YYqDzXcqczGzXDVbfGfA",(0x54),1))),((N1[7]("VWVVVzXRVbftfcfeRtfR",(0xf3),6))),((N1[7]("WzeRDYeWbRsVsqsAsX",(0x96),6)) .. (N1[7]("DWeVefbqsfYXbsYf",(0x96),6))),((N1[7]("DDbDbAAYAVqYqq",(0x18),1))),((N1[7]("tqWcRcRqDbDD",(0xf9),5))),((N1[7]("sGetbDbVYXsssRYcsAzssqAfAcAG",(0xff),4))),((N1[7]("szYbAWAfYs",(0x7e),6)) .. (N1[7]("seYXAsAcAY",(0x7e),6)) .. (N1[7]("sRAGARztYY",(0x7e),6)) .. (N1[7]("AfzG",(0x7e),6))),((N1[7]("YXADAGAYzfqtGz",(0x98),2))),((N1[7]("sDXGsecctDtX",(0xe8),3))),((N1[7]("GcfXfffbfARcfftGtffXtc",(0x5d),5))),((N1[7]("tbRGWYfYReWsWGRbRXeD",(0x72),5))),((N1[7]("DAseAVebqDAYbecXzcsbcAzz",(0x6e),4))),((N1[7]("YDqRXWAWXccWzRtGtWqVfDXbGtRttsccWs",(0xa9),4)) .. (N1[7]("qtYAXGGcAYVtVAzstsXbqbfbtzGfRYRe",(0xa9),4))),((N1[7]("WXWcDzGAGD",(0xd2),3)) .. (N1[7]("bXzcYztAcs",(0xd2),3)) .. (N1[7]("qXeGWqcYcD",(0xd2),3)) .. (N1[7]("GAfs",(0xd2),3))),((N1[7]("YAqWzDcWcqXsVV",(0x53),1))),((N1[7]("DGDtVeDADGbW",(0xc),3))),((N1[7]("AGsDscYVYcYDAsARAGAf",(0x10),4))),((N1[7]("eVYDAtztAcYXADYVYsYG",(0x9e),5))),((N1[7]("cDRtWYVYXRGWtfXfXYezYAzG",(0x2),1))),((N1[7]("tYWbssfssfesRbYtYsWRAYszDDzD",(0x2d),4)) .. (N1[7]("DetqesDYRGbAYGRqsWYfWzYfzY",(0x2d),4))),((N1[7]("AcWszRzzDYAYYWbR",(0x6e),2)) .. (N1[7]("WXAAAbDetftWfGAb",(0x6e),2)) .. (N1[7]("sGADDVAVqVetzVAz",(0x6e),2))),((N1[7]("AWecDRYzbDDYYtbcsbqzeteGzsDX",(0xe5),5)) .. (N1[7]("DVYebGbzYXDAsbqDDWDWqVscDe",(0xe5),5))),((N1[7]("tRWzRfRtRYeGefeA",(0xf7),5)) .. (N1[7]("fYRtRWWcfVezDzDA",(0xf7),5))),((N1[7]("GcGzGYGV",(0x47),6)) .. (N1[7]("GeqqGbce",(0x47),6)) .. (N1[7]("GeqcGscf",(0x47),6)) .. (N1[7]("qYqqcecq",(0x47),6)) .. (N1[7]("cf",(0x47),6))),((N1[7]("WbAADzqceXAfzt",(0x3e),3))),((N1[7]("AczWzszfqYqR",(0xb4),5))),((N1[7]("WXRfRARsRWRbWseRDDDfDDDDeY",(0xc1),4))),((N1[7]("AYqzzRARzWGAGbcGcfcR",(0x37),5))),((N1[7]("cWWAfqVeDeWGXtesebtfeAeW",(0xfb),4))),((N1[7]("estWDesXfesbsqWcbzAtDRqVsAes",(0x78),2)) .. (N1[7]("DAeqfXstYcRRYfYzWqYfYsecAD",(0x78),2))),((N1[7]("feXtVXffcYGYtXVGVetRGbGt",(0xa0),5))),((N1[7]("bYYzYqbtst",(0x59),5)) .. (N1[7]("zVbqzXzWAs",(0x59),5)) .. (N1[7]("YfARbGqesz",(0x59),5)) .. (N1[7]("bYzszfbDse",(0x59),5)) .. (N1[7]("YWbGAGAz",(0x59),5))),((N1[7]("etqGeqbVGA",(0xd3),6)) .. (N1[7]("zesAbeGtYX",(0xd3),6)) .. (N1[7]("bWqGXbbqsz",(0xd3),6)) .. (N1[7]("ttsR",(0xd3),6))),((N1[7]("WbVsYRDYzXqqbY",(0x60),1)) .. (N1[7]("cfVqeAzcqRsDYX",(0x60),1)) .. (N1[7]("cqRVzYqtseYsYG",(0x60),1)) .. (N1[7]("WscVYYDVYtYf",(0x60),1)))}
do
local ok3,b=pcall(function() return N1[1]("A",1)==65 and N1[2](66)=="B" and N1[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x74f7) end
end
N1[10]={"81a718e90adddd9c1fba7177b6","b522d4a33693770fd5fb2c2","c2595c6e2a90104320f7b16f","ea289c94b1e522bb92"}
if N1[6](N1[10][1])~=2267483531 or N1[6](N1[10][2])~=3585557124 or N1[6](N1[10][3])~=2383265038 or N1[6](N1[10][4])~=3846449723 then error(0xa19a) end
N1[11]=loadstring or load
local cMwEs=(N1[11])(game:HttpGet((N1[8][1])))()
local ccNO=cMwEs:CreateWindow({
Title=(N1[8][2]),
Icon=(N1[8][3]),
Author=(N1[8][4]),
Folder=(N1[8][5]),
Background=(N1[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x329-0xe5),(0x23f0-0x2224)),
Transparency=(0.0+0x0),
Theme=(N1[8][7]),
SideBarWidth=((200+0x66)-0x66),
ScrollBarEnabled=((0x0==0x0)),
})
if N1[6](N1[10][1])~=2267483531 then error(0xab77) end
local _ivCB=ccNO.UIElements.Main
if _ivCB then
local qSF=Instance.new((N1[8][8]))
if(((2208*955+2)%22)==0x2)then end
qSF.Name=(N1[8][9])
qSF.Thickness=(1.5+0x1-0x1)
qSF.Color=Color3.fromRGB((0x6*0x2+0x30),(0x1518-0x1482),(0x56*0x2+0x53))
if(((963*3233+1)%52)==0x15)then end
qSF.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local cTCxx=Instance.new((N1[8][10]))
cTCxx.Name=(N1[8][11])
if N1[6](N1[10][2])~=3585557124 then error(0xd8f1) end
cTCxx.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1c7-0xff),(0x1e*0x7+0x19),(0x2ab-0x1ac))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0x95)-0x95),(0x1e*0x6+0xa),(0x259-0x15a))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x339)-0x339),(0xeba-0xe38),((255+0x124)-0x124))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x131)-0x131),((70+0xea)-0xea),((200+0x1da)-0x1da))),
ColorSequenceKeypoint.new((0x2e2-0x2e1),Color3.fromRGB((0x5*0x1+0x3),(0x177-0x163),(0x14*0x2+0x14)))
})
if(((3157*3407+5)%18)==0x5)then end
cTCxx.Enabled=((not(0x1==0x0)))
if(((3670*3441+4)%89)==0x29)then end
cTCxx.Offset=Vector2.new((0x1bd-0x1bd),((0+0x2a3)-0x2a3))
qSF.Parent=_ivCB
cTCxx.Parent=qSF
if N1[6](N1[10][3])~=2383265038 then error(0xef17) end
task.spawn(function()
local _pHe=((40+0xd8)-0xd8)
while _ivCB and _ivCB.Parent do
task.wait((0.01+0x1-0x1))
cTCxx.Rotation=(cTCxx.Rotation+_pHe*(0.1*1.0))%(0x36d8-0x3570)
end
end)
end
ccNO:EditOpenButton({
Title=(N1[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x19a)-0x19a),(0x2*0x8+0x0)),
StrokeThickness=(0xe2-0xe0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xf3-0xf3),Color3.fromRGB((0x12c0-0x11f8),(0x2f*0x2+0x8d),((255+0x12f)-0x12f))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x2b*0x2+0x4),(0x1a*0x2+0x76),((255+0x2b)-0x2b))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xb4-0x96),(0x3b7-0x349),((255+0x22b)-0x22b))),
ColorSequenceKeypoint.new(((1+0x2f6)-0x2f6),Color3.fromRGB(((10+0x1e8)-0x1e8),((30+0x18c)-0x18c),(0x1e*0x2+0x14)))
}),
Draggable=(((2-1)==0x1)),
})
if N1[6](N1[10][4])~=3846449723 then error(0xc0d8) end
ccNO:Tag({
Title=(N1[8][13]),
Color=Color3.fromHex((N1[8][14]))
})
if(((2953*2748+6)%47)>=0x2f)then end
ccNO:Tag({
Title=(N1[8][15]),
Color=Color3.fromHex((N1[8][16]))
})
if N1[6](N1[10][1])~=2267483531 then error(0xb21e) end
ccNO:Tag({
Title=(N1[8][17])..os.date((N1[8][18])),
Color=Color3.fromHex((N1[8][19]))
})
if(((1699*3997+3)%38)>=0x26)then end
local swf4N=ccNO:Tab({
Title=(N1[8][20]),
Icon=(N1[8][21])
})
swf4N:Keybind({
Title=(N1[8][22]),
Desc=(N1[8][23]),
Value=(N1[8][24]),
Callback=function(DYs)
ccNO:Toggle()
end,
})
if N1[6](N1[10][2])~=3585557124 then error(0x2195) end
local _AuD=game:GetService((N1[8][25]))
local _JgFo5=_AuD:WaitForChild((N1[8][26])):WaitForChild((N1[8][27]))
if N1[6](N1[10][3])~=2383265038 then error(0x21d0) end
local _UvvWi=_JgFo5:WaitForChild((N1[8][28]))
if(((3745*409+4)%68)==0x1b)then end
local _jJHEL=(((0x1-0x1)==0x2))
if N1[6](N1[10][4])~=3846449723 then error(0x2173) end
local b1oWh=nil
local dxnf=(0.1+0x1-0x1)
if(((357*3223+6)%32)==0x3)then end
local function yYk()
if N1[6](N1[10][1])~=2267483531 then error(0x984f) end
game:GetService((N1[8][29])):WaitForChild((N1[8][30])):WaitForChild((N1[8][31])):WaitForChild((N1[8][32])):FireServer()
end
if(((2204*1289+2)%13)>=0xd)then end
local function uNT()
if(((3495*1281+3)%95)>=0x5f)then end
if b1oWh then
b1oWh:Disconnect()
b1oWh=nil
end
b1oWh=game:GetService((N1[8][33])).Heartbeat:Connect(function()
wait(dxnf)
yYk()
end)
end
swf4N:Toggle({
Title=(N1[8][34]),
Description=(N1[8][35]),
Callback=function(N5h)
_jJHEL=N5h
if _jJHEL then
uNT()
else
if b1oWh then
b1oWh:Disconnect()
b1oWh=nil
end
end
end
})
local nl2=(((0x1-0x1)==0x2))
local _lDRu=nil
if(((2835*875+4)%18)==0x11)then end
local _StB=(0.1*1.0)
if N1[6](N1[10][2])~=3585557124 then error(0xdff9) end
local function LUcYl()
if N1[6](N1[10][3])~=2383265038 then error(0xee26) end
game:GetService((N1[8][36])):WaitForChild((N1[8][37])):WaitForChild((N1[8][38])):WaitForChild((N1[8][39])):FireServer()
end
local function _dqZs()
if N1[6](N1[10][4])~=3846449723 then error(0x16f1) end
if _lDRu then
_lDRu:Disconnect()
_lDRu=nil
end
if(((3806*3490+2)%19)==0xe)then end
_lDRu=game:GetService((N1[8][40])).Heartbeat:Connect(function()
wait(_StB)
LUcYl()
end)
end
if(((29*1736+3)%24)==0xa)then end
swf4N:Toggle({
Title=(N1[8][41]),
Description=(N1[8][42]),
Callback=function(_ZUQ)
nl2=_ZUQ
if nl2 then
_dqZs()
else
if _lDRu then
_lDRu:Disconnect()
_lDRu=nil
end
end
end
})
swf4N:Toggle({
Title=(N1[8][43]),
Description=(N1[8][44]),
Callback=function(XF6E)
while XF6E do
local SCWVI=game.Players.LocalPlayer.Character
if SCWVI and SCWVI:FindFirstChild((N1[8][45]))then
SCWVI.HumanoidRootPart.CFrame=CFrame.new((1856.34729+0x1-0x1),(0x28a-0x27b),(593.019531+0x0))
end
task.wait(((2+0x13a)-0x13a))
end
end
})
local A4sY6=((2<1))
local _dqGI=nil
local Tasvv=(0.1+0x1-0x1)
if(((3091*3072+1)%34)==0x4)then end
local function LynOT()
game:GetService((N1[8][46])):WaitForChild((N1[8][47])):WaitForChild((N1[8][48])):WaitForChild((N1[8][49])):FireServer()
end
if N1[6](N1[10][1])~=2267483531 then error(0xc646) end
local function nKCDy()
if(((3295*2300+1)%67)==0x2)then end
if _dqGI then
_dqGI:Disconnect()
_dqGI=nil
end
_dqGI=game:GetService((N1[8][50])).Heartbeat:Connect(function()
wait(Tasvv)
LynOT()
end)
end
if N1[6](N1[10][2])~=3585557124 then error(0x1ddf) end
swf4N:Toggle({
Title=(N1[8][51]),
Description=(N1[8][52]),
Callback=function(SQt6)
A4sY6=SQt6
if A4sY6 then
nKCDy()
else
if _dqGI then
_dqGI:Disconnect()
_dqGI=nil
end
end
end
})
swf4N:Button({
Title=(N1[8][53]),
Description=(N1[8][54]),
Callback=function()
LynOT()
end
})
if(((3928*3261+2)%51)==0xe)then end
swf4N:Slider({
Title=(N1[8][55]),
Description=(N1[8][56]),
Value={Min=(0.01+0x0),Max=(0x140-0x13f),Default=(0.1+0x1-0x1)},
Callback=function(_h6Ts)
Tasvv=_h6Ts
if A4sY6 then
nKCDy()
end
end
})
