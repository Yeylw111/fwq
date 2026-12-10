--[[ This file is protected by ylw ]]
local zmO={}
zmO[1],zmO[2],zmO[3]=string.byte,string.char,table.concat
zmO[4]=(function()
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
zmO[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zmO[1](s,i))%0x100000000 end
return h%0x100000000
end
zmO[5]={}
do local t="VtqXzAGbWRYDcfes" for i=1,#t do zmO[5][zmO[1](t,i)]=i-1 end end
zmO[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zmO[2](zmO[4](zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zmO[2]((zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zmO[4](zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)],(k*j)%256) o[j]=zmO[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zmO[2]((zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zmO[2](zmO[4](zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zmO[5][zmO[1](s,i*2-1)]*16+zmO[5][zmO[1](s,i*2)] o[j]=zmO[2]((255-((e-(k+j*9)%256))%256)) end
end
return zmO[3](o)
end
zmO[8]={((zmO[7]("eAfcRcfectcDWtbYbeDVYGYXRcWR",(0x1a),2)) .. (zmO[7]("eYfYeqfAcsDcczDVDbDqRWYzRVRA",(0x1a),2)) .. (zmO[7]("YfYGRsfeccfqDbYzbXYYYARqAGRA",(0x1a),2)) .. (zmO[7]("YDeWfqcWcActWtDeYYYqYWAeAAAV",(0x1a),2)) .. (zmO[7]("eReGfDWecbDDYcDtGcYzRWWRWe",(0x1a),2))),((zmO[7]("qszXzqXYesqXqY",(0x18),4))),((zmO[7]("XAqetDqX",(0x3b),4))),((zmO[7]("DsRRcXRsWARD",(0x6d),5))),((zmO[7]("YXYGfGWbbDbGWG",(0xca),6))),((zmO[7]("ccWYWAbebbDGYzYYWsbczDWqbfGYqeADGbAXAWzGXfsesbsDqfqXqVtRVG",(0x97),2)) .. (zmO[7]("cbcqDADYYsGeYGRYWDRVzDWWbqGWGAGtqtAezYzqzWseXsqqqceqtDVGVb",(0x97),2)) .. (zmO[7]("DDDDDGGfbtGXAfAWAVzfzbXcXVqsqDqqtAXcXYXVXbqfqWqYtDVRsf",(0x97),2))),((zmO[7]("efcffffR",(0x53),5))),((zmO[7]("YRYWYAYtRcbzGXGW",(0xc),2))),((zmO[7]("zsbcGGbXzYGWGfzfzezf",(0x5),5))),((zmO[7]("eqWfRGYcWYRcGcbbbtAW",(0xaa),1))),((zmO[7]("qeAXAbzqtszAqsqfqfqzqWqR",(0xf),4))),((zmO[7]("XetYeAssWGeYYA",(0x65),1))),((zmO[7]("ttctRssY",(0xd),2)) .. (zmO[7]("cfVbDfcz",(0xd),2)) .. (zmO[7]("fsfVVVDD",(0xd),2)) .. (zmO[7]("tVfYfXsY",(0xd),2)) .. (zmO[7]("czYq",(0xd),2))),((zmO[7]("VVGVtcGYtYbzVV",(0x10),5))),((zmO[7]("csWDseDzsfcARcXRXqbYVRXe",(0x1d),1))),((zmO[7]("DVYRDWDtYYYXbR",(0x4f),2))),((zmO[7]("VVGWfsqzDWWzctesRqWDWqRcDAGR",(0x37),3))),((zmO[7]("czDbfGqfbWVsVYAW",(0xd4),1))),((zmO[7]("YWDGYGfbfqfsfs",(0xc4),5))),((zmO[7]("AqGRYqAGGDWczsXfbWzGztGX",(0x77),2))),((zmO[7]("zqzqAGXX",(0x13),1))),((zmO[7]("YAGDzXWs",(0xa1),2)) .. (zmO[7]("bRRDzVqc",(0xa1),2)) .. (zmO[7]("bVXDRzqW",(0xa1),2)) .. (zmO[7]("YqzfARWs",(0xa1),2)) .. (zmO[7]("AqXb",(0xa1),2))),((zmO[7]("AVGqADAbAeXWzWzzXczA",(0xfd),4))),((zmO[7]("fteteeesGsVcDYADWWqY",(0xf),3))),((zmO[7]("YAbefAWGWXcqAAADYRGAzVRzAqqWWq",(0x93),2))),((zmO[7]("YDDXRRRzRXWsWcbYGV",(0x7),2)) .. (zmO[7]("YzRsRqRcRqRVGWbq",(0x7),2))),((zmO[7]("bXztzYzAARAAzV",(0xf),5))),((zmO[7]("zRGqzsXRzszYzq",(0x7),4))),((zmO[7]("RcYVRRGR",(0x1c),2))),((zmO[7]("cWGqWVDGAGGsYbAtGGRWXAGX",(0x1b),4))),((zmO[7]("sARRYAeGRWYbfbWtRGcWGARXcXWDWAYYzAGeRYGDXqWcXG",(0xeb),4)) .. (zmO[7]("DesVRXRbetYAbAftYtWqcGAcRtDzAebXYAzqbVYVGWGz",(0xeb),4))),((zmO[7]("GfqbXAqzqq",(0x9e),5)) .. (zmO[7]("AcqXXtqfqs",(0x9e),5)) .. (zmO[7]("GcXGqYXYqY",(0x9e),5)) .. (zmO[7]("AWqb",(0x9e),5))),((zmO[7]("ffsRczfRDbDAYe",(0x82),1))),((zmO[7]("VVXAXYVeVtXDVeVqtf",(0xab),5))),((zmO[7]("eVssRDfXeXWVDAcYGGRWDqzW",(0x28),6))),((zmO[7]("becfWYcD",(0xee),3)) .. (zmO[7]("ssfceYbW",(0xee),3)) .. (zmO[7]("ssssRYDW",(0xee),3)) .. (zmO[7]("cefcsDtW",(0xee),3)) .. (zmO[7]("DW",(0xee),3))),((zmO[7]("bAGVGWAcAXzzqY",(0xd1),2))),((zmO[7]("GeWbbzAebzGsGb",(0xe2),4))),((zmO[7]("bRARztAtAf",(0x13),5))),((zmO[7]("GAtbXRbXtXXzbbtAtszVqsXz",(0xc5),5))),((zmO[7]("fteXsReV",(0xc0),5)) .. (zmO[7]("eYeAeWsW",(0xc0),5)) .. (zmO[7]("eGeqfYsW",(0xc0),5)) .. (zmO[7]("ecszeWeD",(0xc0),5)) .. (zmO[7]("eG",(0xc0),5))),((zmO[7]("GAbXbGbXbXAsGW",(0xe8),4))),((zmO[7]("GRGAAeXczGzfqW",(0xcc),2))),((zmO[7]("qzcYeXzRXq",(0x7),3))),((zmO[7]("AXWVDDWYVGRqsXsccf",(0x43),3)) .. (zmO[7]("YVVXWDqDGzAqAtzsqf",(0x43),3))),((zmO[7]("XGXzXWtRtfsGsYDqcsce",(0x37),1))),((zmO[7]("tGVsVWVtsYsXfs",(0xb5),2))),((zmO[7]("XWXVXztsVeXq",(0x72),6)) .. (zmO[7]("XXqsqGXYtstt",(0x72),6)) .. (zmO[7]("qttYqqqY",(0x72),6))),((zmO[7]("bGReRtWVWWWzbRGs",(0xcd),4)) .. (zmO[7]("WVRWRXRXGYbGWqbs",(0xcd),4))),((zmO[7]("RRXGXfzYXV",(0x6f),1)) .. (zmO[7]("eXGfqYVXAR",(0x6f),1)) .. (zmO[7]("scVWbXttqD",(0x6f),1)) .. (zmO[7]("RRXWqR",(0x6f),1))),((zmO[7]("DXDeGcDsDqzeRtRAXXGGbAtW",(0xf8),6))),((zmO[7]("zYRDVeeRYDsesWbWResYXRGe",(0xf0),3))),((zmO[7]("zAetVGXbVXceqWszcXtWDzezVRYfDR",(0x9b),4))),((zmO[7]("fbDzeVDVsAfYRbVtVDzXqsbV",(0x24),1))),((zmO[7]("scDcYRYAfDcVWceYVDbRVetcAtbGGq",(0xe),1))),((zmO[7]("AbVzVXAcqzbGqzbAAsqYAtzeXVGYzV",(0x57),5))),((zmO[7]("qAscXsfefYqcfRcttADzYbVVDDczeD",(0xff),2))),((zmO[7]("tqVbcceYeADVVbsGRzeqfqbR",(0x59),6))),((zmO[7]("qDXGezXbqYcGVRVfYDfeefRV",(0x70),6))),((zmO[7]("WVWDXRWcbstDAeGqVVXXzqeA",(0xc5),6))),((zmO[7]("fWDXWVczYqGADfYfzDWAWtqc",(0xd),6))),((zmO[7]("XqtYGYXRsfAAsztRztfDVzqcesDetG",(0x2a),2))),((zmO[7]("ARGztqAcAWszqDXYfRVfqAcV",(0x9e),6))),((zmO[7]("DXDDsGcDRtqeXVVRRGtRRtReqtDRWG",(0xf8),3))),((zmO[7]("DXRXAbRbWcXDWqActszbADVAqeqReY",(0xc8),6))),((zmO[7]("teXbezXAqRcbVYtqYessscRXcWYsbW",(0x55),6))),((zmO[7]("cstYfVfVqXbDVYqbcqYVYstf",(0x93),3))),((zmO[7]("XYqAtzXW",(0x78),6)) .. (zmO[7]("XbqRtYtq",(0x78),6)) .. (zmO[7]("qbqXtYqe",(0x78),6)) .. (zmO[7]("qbqVqWXV",(0x78),6)))}
do
local ok3,b=pcall(function() return zmO[1]("A",1)==65 and zmO[2](66)=="B" and zmO[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa37b) end
end
zmO[10]={"477c01de3a7fda","b948e72f249f8","187816cd76e5fd7f94b469","f1c23892704bde1216e554866","096251c4bb45fb6"}
if zmO[6](zmO[10][1])~=435556031 or zmO[6](zmO[10][2])~=3569151600 or zmO[6](zmO[10][3])~=2350813722 or zmO[6](zmO[10][4])~=726962335 or zmO[6](zmO[10][5])~=2096146955 then error(0x4337) end
zmO[11]=loadstring or load
local _mls=(zmO[11])(game:HttpGet((zmO[8][1])))()
local _XK4n1=_mls:CreateWindow({
Title=(zmO[8][2]),
Icon=(zmO[8][3]),
Author=(zmO[8][4]),
Folder=(zmO[8][5]),
Background=(zmO[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x27*0xe+0x22),(0x39d-0x1d1)),
Transparency=(0.0+0x0),
Theme=(zmO[8][7]),
SideBarWidth=(0x2ed-0x225),
ScrollBarEnabled=((not(0x1==0x0))),
})
local ed5JR=_XK4n1.UIElements.Main
if ed5JR then
local S8A4=Instance.new((zmO[8][8]))
if(((120*2618+6)%90)==0x53)then end
S8A4.Name=(zmO[8][9])
S8A4.Thickness=(1.5+0x1-0x1)
if(((829*713+2)%82)==0x8)then end
S8A4.Color=Color3.fromRGB(((60+0x14e)-0x14e),(0x3b*0x2+0x20),(0x21*0x2+0xbd))
if zmO[6](zmO[10][1])~=435556031 then error(0xacc8) end
S8A4.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((285*968+2)%45)==0x2a)then end
local E4FC=Instance.new((zmO[8][10]))
E4FC.Name=(zmO[8][11])
if zmO[6](zmO[10][2])~=3569151600 then error(0xfe5a) end
E4FC.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xa8-0xa8),Color3.fromRGB((0x14f-0x87),(0x10*0x2+0xcb),((255+0x22a)-0x22a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x7*0x2+0x6a),(0xec-0x2e),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x2f6-0x2ce),(0x14*0x2+0x5a),(0x26*0x6+0x1b))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0xb3)-0xb3),(0x17*0x2+0x18),(0x1ce8-0x1c20))),
ColorSequenceKeypoint.new((0x20-0x1f),Color3.fromRGB((0x4*0x2+0x0),(0x7*0x2+0x6),(0x17c-0x140)))
})
E4FC.Enabled=((not(0x1==0x0)))
if(((2933*2886+2)%43)==0x1d)then end
E4FC.Offset=Vector2.new((0x0-0x0),((0+0x33b)-0x33b))
S8A4.Parent=ed5JR
E4FC.Parent=S8A4
if zmO[6](zmO[10][3])~=2350813722 then error(0xd6f0) end
task.spawn(function()
local hGs=(0x21*0x1+0x7)
while ed5JR and ed5JR.Parent do
task.wait((0.01*1.0))
E4FC.Rotation=(E4FC.Rotation+hGs*(0.1+0x1-0x1))%((360+0x313)-0x313)
end
end)
end
_XK4n1:EditOpenButton({
Title=(zmO[8][12]),
Icon="",
CornerRadius=UDim.new((0x2cc-0x2cc),(0x2d5-0x2c5)),
StrokeThickness=(0x199-0x197),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xd0-0xd0),Color3.fromRGB((0x2cc-0x204),(0x39e-0x2b3),(0x1f2-0xf3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x5fa-0x5a0),(0x42e-0x384),(0x262-0x163))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1a*0x1+0x4),((110+0xdb)-0xdb),((255+0x6e)-0x6e))),
ColorSequenceKeypoint.new(((1+0xb9)-0xb9),Color3.fromRGB((0xa*0x1+0x0),(0x3de-0x3c0),(0xb*0x7+0x3)))
}),
Draggable=(((2-1)==0x1)),
})
if(((3235*3641+3)%55)==0x21)then end
_XK4n1:Tag({
Title=(zmO[8][13]),
Color=Color3.fromHex((zmO[8][14]))
})
if(((820*2929+1)%89)==0x1d)then end
_XK4n1:Tag({
Title=(zmO[8][15]),
Color=Color3.fromHex((zmO[8][16]))
})
_XK4n1:Tag({
Title=(zmO[8][17])..os.date((zmO[8][18])),
Color=Color3.fromHex((zmO[8][19]))
})
local _JOGU=_XK4n1:Tab({
Title=(zmO[8][20]),
Icon=(zmO[8][21])
})
_JOGU:Keybind({
Title=(zmO[8][22]),
Desc=(zmO[8][23]),
Value=(zmO[8][24]),
Callback=function(_anJf)
_XK4n1:Toggle()
end,
})
if(((2028*315+4)%29)==0x1c)then end
_JOGU:Toggle({
Title=(zmO[8][25]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(pt5Qo)
getgenv().autousefood=pt5Qo
task.spawn(function()
local HTpe=game:GetService((zmO[8][26])):WaitForChild((zmO[8][27]),(0x73-0x6e))
if not HTpe then return end
HTpe=HTpe:WaitForChild((zmO[8][28]),(0x73-0x6e))
if not HTpe then return end
while getgenv().autousefood do
pcall(function()
HTpe:FireServer((zmO[8][29]))
end)
task.wait((0.1+0x0))
end
end)
end
})
_JOGU:Toggle({
Title=(zmO[8][30]),
Desc=(zmO[8][31]),
Default=(((0x1-0x1)==0x2)),
Callback=function(nOp8N)
getgenv().autosell=nOp8N
local GPy=nil
if GPy then task.cancel(GPy)end
if not nOp8N then return end
GPy=task.spawn(function()
local tpFN=game:GetService((zmO[8][32])):WaitForChild((zmO[8][33])):WaitForChild((zmO[8][34]))
while getgenv().autosell do
pcall(function()
tpFN:InvokeServer()
end)
task.wait((0xe0-0xdf))
end
end)
end
})
if zmO[6](zmO[10][4])~=726962335 then error(0xcf07) end
_JOGU:Toggle({
Title=(zmO[8][35]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(JAkf)
if _G.PunchLoop then
task.cancel(_G.PunchLoop)
_G.PunchLoop=nil
end
if not JAkf then return end
_G.PunchLoop=task.spawn(function()
local _IYsM=game:GetService((zmO[8][36])):WaitForChild((zmO[8][37]),(0xa0-0x9b))
if not _IYsM then return end
_IYsM=_IYsM:WaitForChild((zmO[8][38]),(0x4*0x1+0x1))
if not _IYsM then return end
while JAkf do
pcall(function()
_IYsM:FireServer((zmO[8][39]))
end)
task.wait((0.1+0x0))
end
end)
end
})
_JOGU:Toggle({
Title=(zmO[8][40]),
Desc="",
Default=((2<1)),
Callback=function(YIg)
if _G.StompLoop then
task.cancel(_G.StompLoop)
_G.StompLoop=nil
end
if not YIg then return end
_G.StompLoop=task.spawn(function()
local yNXL=game:GetService((zmO[8][41])):WaitForChild((zmO[8][42]),(0x3*0x1+0x2))
if not yNXL then return end
yNXL=yNXL:WaitForChild((zmO[8][43]),((5+0x7b)-0x7b))
if not yNXL then return end
while YIg do
pcall(function()
yNXL:FireServer((zmO[8][44]))
end)
task.wait((0.3*1.0))
end
end)
end
})
_JOGU:Button({
Title=(zmO[8][45]),
Icon=(zmO[8][46]),
Color=Color3.fromHex((zmO[8][47])),
Callback=function()
local _ubku=game.Players.LocalPlayer
local k6j=_ubku.Character
if not k6j or not k6j:FindFirstChild((zmO[8][48]))then
return
end
local _URj={
CFrame.new((697.86+0x1-0x1),(1698.29+0x0),(2048.0+0x0)),
CFrame.new((718.67*1.0),(3287.09+0x1-0x1),(2079.9+0x1-0x1)),
CFrame.new((710.93+0x1-0x1),(5936.99+0x1-0x1),(2051.8+0x0)),
CFrame.new((721.18+0x1-0x1),(9169.49+0x0),(2051.66*1.0)),
CFrame.new((717.12+0x1-0x1),(12844.32+0x0),(2047.88+0x1-0x1)),
CFrame.new((713.28+0x1-0x1),(16592.55+0x0),(2061.3+0x1-0x1)),
CFrame.new((699.6*1.0),(21918.35+0x0),(2048.25*1.0)),
CFrame.new((722.07+0x1-0x1),(30300.52*1.0),(2046.58+0x0))
}
task.spawn(function()
for oBg,pyG in ipairs(_URj)do
local _hynLJ=_ubku.Character or _ubku.CharacterAdded:Wait()
local _zOD=_hynLJ:FindFirstChild((zmO[8][49]))
if not _zOD then break end
pcall(function()
_zOD.CFrame=pyG
end)
task.wait((1.5+0x0))
end
end)
end
})
_JOGU:Dropdown({
Title=(zmO[8][50]),
Values={(zmO[8][51]),(zmO[8][52]),(zmO[8][53]),(zmO[8][54]),(zmO[8][55]),(zmO[8][56]),(zmO[8][57]),(zmO[8][58])},
Value=(zmO[8][59]),
Callback=function(pvZ4)
local _an5j0={
[(zmO[8][60])]=CFrame.new((697.86+0x1-0x1),(1698.29*1.0),(2048.0+0x0)),
[(zmO[8][61])]=CFrame.new((718.67*1.0),(3287.09+0x0),(2079.9+0x1-0x1)),
[(zmO[8][62])]=CFrame.new((710.93*1.0),(5936.99*1.0),(2051.8*1.0)),
[(zmO[8][63])]=CFrame.new((721.18+0x0),(9169.49*1.0),(2051.66+0x0)),
[(zmO[8][64])]=CFrame.new((717.12+0x1-0x1),(12844.32+0x0),(2047.88+0x0)),
[(zmO[8][65])]=CFrame.new((713.28*1.0),(16592.55*1.0),(2061.3+0x1-0x1)),
[(zmO[8][66])]=CFrame.new((699.6*1.0),(21918.35+0x1-0x1),(2048.25+0x0)),
[(zmO[8][67])]=CFrame.new((722.07+0x1-0x1),(30300.52+0x0),(2046.58+0x1-0x1))
}
local _x8q=game.Players.LocalPlayer
local gA2=_x8q.Character
if not gA2 or not gA2:FindFirstChild((zmO[8][68]))then
return
end
local dwEhY=_an5j0[pvZ4]
if dwEhY then
pcall(function()
gA2.HumanoidRootPart.CFrame=dwEhY
end)
end
end
})
