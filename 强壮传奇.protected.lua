--[[ This file is protected by ylw ]]
local _fSA={}
_fSA[1],_fSA[2],_fSA[3]=string.byte,string.char,table.concat
_fSA[4]=(function()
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
_fSA[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_fSA[1](s,i))%0x100000000 end
return h%0x100000000
end
_fSA[5]={}
do local t="seGtWfXDzcAbYRVq" for i=1,#t do _fSA[5][_fSA[1](t,i)]=i-1 end end
_fSA[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_fSA[2](_fSA[4](_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_fSA[2]((_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_fSA[4](_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)],(k*j)%256) o[j]=_fSA[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_fSA[2]((_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_fSA[2](_fSA[4](_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_fSA[5][_fSA[1](s,i*2-1)]*16+_fSA[5][_fSA[1](s,i*2)] o[j]=_fSA[2]((255-((e-(k+j*9)%256))%256)) end
end
return _fSA[3](o)
end
_fSA[8]={((_fSA[7]("AeAGcDzszVtstzsbWtfqtYDXsGebsbVWVYYW",(0xbc),1)) .. (_fSA[7]("bYAfzXzGcVXfDcfsfWfstqDXsXeReGAtYsYt",(0xbc),1)) .. (_fSA[7]("bsbAcWYeYYtbtzsceVWYGVtVeXfReDVcqzYG",(0xbc),1)) .. (_fSA[7]("bAqczVcecWXWtzWcfsfDGfDXeesAsb",(0xbc),1))),((_fSA[7]("DtzDzXDVttXDXV",(0xd4),4))),((_fSA[7]("zDDtDADf",(0xf9),2))),((_fSA[7]("qbsRAqstqeqD",(0x62),4))),((_fSA[7]("sAsRRXDXRARVss",(0xc4),3))),((_fSA[7]("sceseteAeVWAfYfceVefsbVAqsVAAfVRqVqcbzYtqzRcYqReczcRcVcRRqReRAReVVbXAXbRVGAGbXbsAAqtbD",(0x2f),5)) .. (_fSA[7]("sWsfstecWGeReGeqeDfteXVqVWVqVVReqfqbVsqWqeYqYGYGqXcRczzbztzzzVzDqcqsqGqcqqVcqRAXbDbb",(0x2f),5))),((_fSA[7]("fVzcXGDV",(0x3a),3))),((_fSA[7]("bVbRRzDXttAGGVzz",(0xdd),3))),((_fSA[7]("eAXzzXGfRtetVVeReAWA",(0x6e),3))),((_fSA[7]("XsfRfRfsWYWXGYWVWtGV",(0x7b),6))),((_fSA[7]("AqcXDGDeXXfYfAGYtYsDsesz",(0xe0),1))),((_fSA[7]("VVAfAAWXsVWXWY",(0x88),3))),((_fSA[7]("YqAzbsRAzfcA",(0x93),5)) .. (_fSA[7]("YYzzzzRDcbzV",(0x93),5)) .. (_fSA[7]("YqcWcDRfbbce",(0x93),5))),((_fSA[7]("VWsGVYqzVGVVRz",(0x3a),4))),((_fSA[7]("cAbeVAcVbtRWcDzfYszVzcAb",(0xbf),2))),((_fSA[7]("RzWVftXWXcsYDc",(0xee),1))),((_fSA[7]("cYYeVYXDsYsfXRecGDDRssGVADzs",(0x3b),5))),((_fSA[7]("eVXDXYXeGAXDXztW",(0x1c),5))),((_fSA[7]("qWRYYXbRWVfRXD",(0xca),1))),((_fSA[7]("XYtstfDDtXtXDqGGseWesGGR",(0xc3),5))),((_fSA[7]("DAXbXDft",(0xea),2))),((_fSA[7]("cVDDYVDqDYbbWVfWAGfVtczRWbGeDb",(0x8c),2))),((_fSA[7]("eGGzGAsb",(0x33),1)) .. (_fSA[7]("GcGVtbet",(0x33),1)) .. (_fSA[7]("GfGcscet",(0x33),1)) .. (_fSA[7]("Gqtqtbss",(0x33),1)) .. (_fSA[7]("Gf",(0x33),1))),((_fSA[7]("ccAbbYbbAtbqAV",(0xe4),5))),((_fSA[7]("RsVeqAqzRXAcbq",(0x78),1))),((_fSA[7]("DefffGGW",(0x1a),5))),((_fSA[7]("eqRRYzXRtetDRsVtXGzDXXze",(0xf),3))),((_fSA[7]("VtzDctRWzXcfYfXqzWbXftzebeDcDtczttfYzzfcGsDAGW",(0xfd),4)) .. (_fSA[7]("AYRVzezfYqctXtbqzqDsbWWADqAGWYXecttsfVzVfXfG",(0xfd),4))),((_fSA[7]("fqDfXtDADsDq",(0x85),5)) .. (_fSA[7]("XYXWDXDGWAXz",(0x85),5)) .. (_fSA[7]("XGXGDGDeDY",(0x85),5))),((_fSA[7]("AccWcYcszDDzfV",(0x5),2))),((_fSA[7]("sztDsVeWVeYeqAYsRf",(0x44),1))),((_fSA[7]("DbcAtXXVDVebfsXfsettWRVt",(0xc3),6))),((_fSA[7]("VAAsAGbtzfcA",(0xab),1)) .. (_fSA[7]("RcbebDbbbqzR",(0xab),1)) .. (_fSA[7]("RDbDbtbzzc",(0xab),1))),((_fSA[7]("sWscqeVRVXVfVq",(0x39),6))),((_fSA[7]("ctzDDVcsDXfqDW",(0xc1),6))),((_fSA[7]("sbGbeqsqsq",(0x40),4))),((_fSA[7]("YcAtzRYqADczRbzeztRWbbRz",(0x8f),5))),((_fSA[7]("XebqAqWYARtAbAGzeA",(0x3f),3)) .. (_fSA[7]("AVYqXYeYsAqAWbDc",(0x3f),3))),((_fSA[7]("DDDYXWXsfcfzXG",(0xac),6))),((_fSA[7]("XDDYzfecetecWG",(0x17),3))),((_fSA[7]("VDbfAebXcz",(0xa7),1))),((_fSA[7]("qcbtbWqtzcAeYfAqAc",(0x7),5)) .. (_fSA[7]("qDzzcVqqAqbbYXcDcX",(0x7),5))),((_fSA[7]("YVbtDXAAAVcccqzYzWzA",(0x11),2))),((_fSA[7]("sbetsVscsWqqqA",(0x13),4))),((_fSA[7]("tqtDtbGXeftc",(0x79),6)) .. (_fSA[7]("tAtXGRWeGXez",(0x79),6)) .. (_fSA[7]("GzGeGcte",(0x79),6))),((_fSA[7]("bqbDAtAzAcDf",(0x26),2)) .. (_fSA[7]("YWbzbezRczcX",(0x26),2)) .. (_fSA[7]("bXARcfDR",(0x26),2))),((_fSA[7]("VAYfcWRsVXDWAczYfR",(0x3a),6)) .. (_fSA[7]("YbRsctRWbWDzRtYbfc",(0x3a),6))),((_fSA[7]("DXtqeWGRfRWtsWDWzqqXbYcR",(0x91),1))),((_fSA[7]("AWftftcettGDztWAGYDWWfGW",(0x40),4))),((_fSA[7]("XeqRGGfteqVAWWesRqtWRsssGfYcRf",(0x7f),4))),((_fSA[7]("qGRDecbqbtsDYsAeqGAVzXRb",(0xee),2))),((_fSA[7]("AsczYfzVXWbtWbfzcAWAtbzDtfGXDG",(0x84),2))),((_fSA[7]("ztWzWDDWGGtAXXGRsbfXscsGWXsVqG",(0x5e),4))),((_fSA[7]("DAWDtGXbsXsDfYqYszWqqeVctVVqsY",(0x66),4))),((_fSA[7]("RRRzstRfYAVqzzzcRbDRDRYX",(0xd7),2))),((_fSA[7]("sRezYXecsYAzVbVqzRYsYqDG",(0x52),6))),((_fSA[7]("zfVVGbDYGVtGftWffYsDDtWY",(0x60),1))),((_fSA[7]("VWbqzYRsAVDeYcbcfDcezRtz",(0x19),6))),((_fSA[7]("GqtDRDqzGWbYsRRzAsqXbRzfbGRtXb",(0x48),6))),((_fSA[7]("qtRzeAYsbWszYeAGqtAqzDRY",(0xef),2))),((_fSA[7]("GeYcYYeGbAbRsebtcAqXcbbcVWAbAD",(0xc1),4))),((_fSA[7]("WXeRsVGeWRfDscWzcVqtbYbtRcqbYR",(0x93),1))),((_fSA[7]("qAReeWbtAqseAVcXVAzcDYRfcsccYs",(0xd4),2))),((_fSA[7]("VYVDeGVWRcqVcDczVAzYzYRf",(0xe6),2))),((_fSA[7]("tDqDVzVcVfVeqzqs",(0xbe),5)) .. (_fSA[7]("GRVRVAqYRbVqVtVs",(0xbe),5)))}
do
local ok3,b=pcall(function() return _fSA[1]("A",1)==65 and _fSA[2](66)=="B" and _fSA[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcb71) end
end
_fSA[10]={"5b40707b89eecbe3b1510fbffea3","96cb1fdca852e6864b6cb07","dc2851937d6b848a5dcf6550","31655e51f223235b50a6ff2","c9c53a397ef7f","ec9711e4ee3083730941852dee61"}
if _fSA[6](_fSA[10][1])~=104251489 or _fSA[6](_fSA[10][2])~=1453442187 or _fSA[6](_fSA[10][3])~=240547173 or _fSA[6](_fSA[10][4])~=847088966 or _fSA[6](_fSA[10][5])~=151608883 or _fSA[6](_fSA[10][6])~=3808803303 then error(0xf44a) end
_fSA[11]=loadstring or load
local dEnUJ=(_fSA[11])(game:HttpGet((_fSA[8][1])))()
if _fSA[6](_fSA[10][1])~=104251489 then error(0x7e27) end
local _RVq9v=dEnUJ:CreateWindow({
Title=(_fSA[8][2]),
Icon=(_fSA[8][3]),
Author=(_fSA[8][4]),
Folder=(_fSA[8][5]),
Background=(_fSA[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x1a*0x2+0x210),(0x3084-0x2eb8)),
Transparency=(0.0+0x0),
Theme=(_fSA[8][7]),
SideBarWidth=(0x8*0x2+0xb8),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _RyqJV=_RVq9v.UIElements.Main
if _RyqJV then
local nTlFO=Instance.new((_fSA[8][8]))
if _fSA[6](_fSA[10][2])~=1453442187 then error(0xde91) end
nTlFO.Name=(_fSA[8][9])
nTlFO.Thickness=(1.5+0x1-0x1)
if _fSA[6](_fSA[10][3])~=240547173 then error(0x55ed) end
nTlFO.Color=Color3.fromRGB((0x1a*0x2+0x8),((150+0x2fb)-0x2fb),(0x2e*0x2+0xa3))
if _fSA[6](_fSA[10][4])~=847088966 then error(0x43d7) end
nTlFO.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _B2i=Instance.new((_fSA[8][10]))
_B2i.Name=(_fSA[8][11])
_B2i.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x28*0x2+0x78),(0x144-0x59),(0x25*0x2+0xb5))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x168-0xf0),((190+0x16e)-0x16e),(0x354-0x255))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x8*0x2+0x18),(0xcb2-0xc30),(0x6b*0x2+0x29))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x280-0x26c),(0x26*0x1+0x20),(0x26*0x5+0xa))),
ColorSequenceKeypoint.new((0x78-0x77),Color3.fromRGB((0x2*0x2+0x4),(0x12*0x1+0x2),(0x348-0x30c)))
})
if _fSA[6](_fSA[10][5])~=151608883 then error(0x74b3) end
_B2i.Enabled=((not(0x1==0x0)))
_B2i.Offset=Vector2.new((0x106-0x106),(0x11a-0x11a))
if _fSA[6](_fSA[10][6])~=3808803303 then error(0x6c58) end
nTlFO.Parent=_RyqJV
if _fSA[6](_fSA[10][1])~=104251489 then error(0xdba0) end
_B2i.Parent=nTlFO
task.spawn(function()
local _qT6=(0x460-0x438)
while _RyqJV and _RyqJV.Parent do
task.wait((0.01*1.0))
_B2i.Rotation=(_B2i.Rotation+_qT6*(0.1+0x0))%(0x16*0x10+0x8)
end
end)
end
_RVq9v:EditOpenButton({
Title=(_fSA[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0xe0-0xd0)),
StrokeThickness=(0x1c-0x1a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x53-0x53),Color3.fromRGB((0x1c20-0x1b58),(0x21*0x7+0x4),(0x60*0x2+0x3f))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x26b-0x211),((170+0x375)-0x375),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xb*0x2+0x8),(0x7bc-0x74e),((255+0x16a)-0x16a))),
ColorSequenceKeypoint.new((0x1c-0x1b),Color3.fromRGB((0x4*0x2+0x2),(0x5*0x2+0x14),((80+0x36f)-0x36f)))
}),
Draggable=((0x0==0x0)),
})
if _fSA[6](_fSA[10][2])~=1453442187 then error(0xc3b5) end
_RVq9v:Tag({
Title=(_fSA[8][13]),
Color=Color3.fromHex((_fSA[8][14]))
})
_RVq9v:Tag({
Title=(_fSA[8][15]),
Color=Color3.fromHex((_fSA[8][16]))
})
if(((3023*3377+4)%51)>=0x33)then end
_RVq9v:Tag({
Title=(_fSA[8][17])..os.date((_fSA[8][18])),
Color=Color3.fromHex((_fSA[8][19]))
})
local yjR=_RVq9v:Tab({
Title=(_fSA[8][20]),
Icon=(_fSA[8][21])
})
yjR:Toggle({
Title=(_fSA[8][22]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(wfLB6)
getgenv().autousefood=wfLB6
task.spawn(function()
local KO2U=game:GetService((_fSA[8][23])):WaitForChild((_fSA[8][24]),((5+0xeb)-0xeb))
if not KO2U then return end
KO2U=KO2U:WaitForChild((_fSA[8][25]),(0x2f6-0x2f1))
if not KO2U then return end
while getgenv().autousefood do
pcall(function()
KO2U:FireServer((_fSA[8][26]))
end)
task.wait((0.1+0x0))
end
end)
end
})
yjR:Toggle({
Title=(_fSA[8][27]),
Desc=(_fSA[8][28]),
Default=((not(0x0==0x0))),
Callback=function(Vg4kM)
getgenv().autosell=Vg4kM
local Vqix=nil
if Vqix then task.cancel(Vqix)end
if not Vg4kM then return end
Vqix=task.spawn(function()
local FFQ=game:GetService((_fSA[8][29])):WaitForChild((_fSA[8][30])):WaitForChild((_fSA[8][31]))
while getgenv().autosell do
pcall(function()
FFQ:InvokeServer()
end)
task.wait((0x183-0x182))
end
end)
end
})
if _fSA[6](_fSA[10][3])~=240547173 then error(0xbcf9) end
yjR:Toggle({
Title=(_fSA[8][32]),
Desc="",
Default=((2<1)),
Callback=function(_zIT)
if _G.PunchLoop then
task.cancel(_G.PunchLoop)
_G.PunchLoop=nil
end
if not _zIT then return end
_G.PunchLoop=task.spawn(function()
local _RQZZf=game:GetService((_fSA[8][33])):WaitForChild((_fSA[8][34]),(0x87-0x82))
if not _RQZZf then return end
_RQZZf=_RQZZf:WaitForChild((_fSA[8][35]),(0x4*0x1+0x1))
if not _RQZZf then return end
while _zIT do
pcall(function()
_RQZZf:FireServer((_fSA[8][36]))
end)
task.wait((0.1*1.0))
end
end)
end
})
yjR:Toggle({
Title=(_fSA[8][37]),
Desc="",
Default=((2<1)),
Callback=function(hGJtW)
if _G.StompLoop then
task.cancel(_G.StompLoop)
_G.StompLoop=nil
end
if not hGJtW then return end
_G.StompLoop=task.spawn(function()
local bzs=game:GetService((_fSA[8][38])):WaitForChild((_fSA[8][39]),(0x2*0x2+0x1))
if not bzs then return end
bzs=bzs:WaitForChild((_fSA[8][40]),((5+0x94)-0x94))
if not bzs then return end
while hGJtW do
pcall(function()
bzs:FireServer((_fSA[8][41]))
end)
task.wait((0.3+0x1-0x1))
end
end)
end
})
yjR:Button({
Title=(_fSA[8][42]),
Icon=(_fSA[8][43]),
Color=Color3.fromHex((_fSA[8][44])),
Callback=function()
local L8U=game.Players.LocalPlayer
local UycyB=L8U.Character
if not UycyB or not UycyB:FindFirstChild((_fSA[8][45]))then
return
end
local gNcNa={
CFrame.new((697.86+0x1-0x1),(1698.29+0x0),(2048.0*1.0)),
CFrame.new((718.67*1.0),(3287.09+0x0),(2079.9+0x1-0x1)),
CFrame.new((710.93+0x1-0x1),(5936.99+0x1-0x1),(2051.8+0x1-0x1)),
CFrame.new((721.18+0x0),(9169.49+0x0),(2051.66*1.0)),
CFrame.new((717.12+0x1-0x1),(12844.32+0x1-0x1),(2047.88+0x1-0x1)),
CFrame.new((713.28+0x1-0x1),(16592.55+0x1-0x1),(2061.3*1.0)),
CFrame.new((699.6+0x1-0x1),(21918.35+0x1-0x1),(2048.25+0x0)),
CFrame.new((722.07+0x0),(30300.52+0x1-0x1),(2046.58+0x1-0x1))
}
task.spawn(function()
for nta,_MyU in ipairs(gNcNa)do
local _bSB=L8U.Character or L8U.CharacterAdded:Wait()
local exu5=_bSB:FindFirstChild((_fSA[8][46]))
if not exu5 then break end
pcall(function()
exu5.CFrame=_MyU
end)
task.wait((1.5+0x1-0x1))
end
end)
end
})
if(((2641*2427+6)%25)==0x4)then end
yjR:Dropdown({
Title=(_fSA[8][47]),
Values={(_fSA[8][48]),(_fSA[8][49]),(_fSA[8][50]),(_fSA[8][51]),(_fSA[8][52]),(_fSA[8][53]),(_fSA[8][54]),(_fSA[8][55])},
Value=(_fSA[8][56]),
Callback=function(Lse8i)
local OyGq={
[(_fSA[8][57])]=CFrame.new((697.86+0x0),(1698.29+0x1-0x1),(2048.0+0x0)),
[(_fSA[8][58])]=CFrame.new((718.67+0x0),(3287.09*1.0),(2079.9*1.0)),
[(_fSA[8][59])]=CFrame.new((710.93+0x1-0x1),(5936.99+0x0),(2051.8+0x1-0x1)),
[(_fSA[8][60])]=CFrame.new((721.18+0x0),(9169.49*1.0),(2051.66*1.0)),
[(_fSA[8][61])]=CFrame.new((717.12*1.0),(12844.32+0x0),(2047.88*1.0)),
[(_fSA[8][62])]=CFrame.new((713.28+0x0),(16592.55+0x0),(2061.3*1.0)),
[(_fSA[8][63])]=CFrame.new((699.6+0x0),(21918.35*1.0),(2048.25*1.0)),
[(_fSA[8][64])]=CFrame.new((722.07*1.0),(30300.52+0x1-0x1),(2046.58+0x1-0x1))
}
local b34Zc=game.Players.LocalPlayer
local J8y=b34Zc.Character
if not J8y or not J8y:FindFirstChild((_fSA[8][65]))then
return
end
local _vmVcI=OyGq[Lse8i]
if _vmVcI then
pcall(function()
J8y.HumanoidRootPart.CFrame=_vmVcI
end)
end
end
})
