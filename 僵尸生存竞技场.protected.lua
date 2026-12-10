--[[ This file is protected by ylw ]]
local K7d={}
K7d[1],K7d[2],K7d[3]=string.byte,string.char,table.concat
K7d[4]=(function()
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
K7d[6]=function(s)
local h=0
for i=1,#s do h=(h*131+K7d[1](s,i))%0x100000000 end
return h%0x100000000
end
K7d[5]={}
do local t="bfDtsqVYWGeRzAcX" for i=1,#t do K7d[5][K7d[1](t,i)]=i-1 end end
K7d[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=K7d[2](K7d[4](K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=K7d[2]((K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=K7d[4](K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)],(k*j)%256) o[j]=K7d[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=K7d[2]((K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=K7d[2](K7d[4](K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=K7d[5][K7d[1](s,i*2-1)]*16+K7d[5][K7d[1](s,i*2)] o[j]=K7d[2]((255-((e-(k+j*9)%256))%256)) end
end
return K7d[3](o)
end
K7d[8]={((K7d[7]("ARzDzAzzzzXWcecYRGeXeVXeRbRteGWWGVWsGzGXWeWbGV",(0xd8),5)) .. (K7d[7]("AzAWzAAGAfRVcReResetXcWARDetRfGYADAYAWztzDAAWY",(0xd8),5)) .. (K7d[7]("AVAbzeGtAYeYesezRWcfRzRqRcRsXDWAWDWXWYzDGRWeWf",(0xd8),5))),((K7d[7]("WWYqtqYsYbVqsq",(0xf2),2))),((K7d[7]("YtVzqGVf",(0xfd),4))),((K7d[7]("sfqXbGqqstsq",(0x10),5))),((K7d[7]("tYteVefRbXbefe",(0x5e),6))),((K7d[7]("DfDsqbftXYXRcVcWcffbbYXtRfeRGcGqGW",(0xf8),6)) .. (K7d[7]("fcqWbXfsbtXGDRDbfYbcRXzfeRRVRGAeGt",(0xf8),6)) .. (K7d[7]("DYDVffsVXGXXXGczcbfbztzYRXeGctGDGX",(0xf8),6)) .. (K7d[7]("tfDtfAbVbbXqctcDcscbAfzVzteceGAeGD",(0xf8),6)) .. (K7d[7]("DGfGbcsYtttfDYfzfsbYXAXWXscqAGADzX",(0xf8),6))),((K7d[7]("sWVbVzVb",(0xf7),4))),((K7d[7]("tcVARWcVYtGDWcAW",(0x8d),3))),((K7d[7]("fcbqbtcVztcGAWAWeXRs",(0x4f),1))),((K7d[7]("AWAtcbzVebeeRDWAGRYV",(0x80),1))),((K7d[7]("tAccXbcAzzXzXbXbXcXXXtAs",(0xbe),5))),((K7d[7]("fXbzzzbRbYXzAz",(0x89),2))),((K7d[7]("DDqtbtcftz",(0x4f),2)) .. (K7d[7]("qYfDbWsDXW",(0x4f),2)) .. (K7d[7]("DeDtseftbs",(0x4f),2)) .. (K7d[7]("bAcRtA",(0x4f),2))),((K7d[7]("YXAzfYRsbXWzsV",(0x74),3))),((K7d[7]("zfWRYzeeYtteGq",(0xa9),2)) .. (K7d[7]("WqReVsYDetqVss",(0xa9),2)) .. (K7d[7]("GsVXRfsqsWGAsc",(0xa9),2))),((K7d[7]("csARRzRteeefRR",(0xd6),6))),((K7d[7]("zDbtzRfGAcsRYGWcfWtWAcqGGRYc",(0x20),3))),((K7d[7]("qRfqfVsXbbbfDVcR",(0xbf),2))),((K7d[7]("RfeAeVGAWeWsVW",(0x3e),2))),((K7d[7]("XtcecGcXcsAbRYzRzRef",(0x48),2))),((K7d[7]("sRtttAtDDtfYbebzfV",(0x60),6)) .. (K7d[7]("sDtYtsfefsbVfcbs",(0x60),6))),((K7d[7]("eXzqRYRAeYeqefWGGYGeGYGYWtWz",(0xa1),4))),((K7d[7]("RfeAGqWGeq",(0xed),6)) .. (K7d[7]("RszWeDWRGs",(0xed),6)) .. (K7d[7]("zseWGtGDGs",(0xed),6)) .. (K7d[7]("RqeXGqGYWq",(0xed),6)) .. (K7d[7]("Gb",(0xed),6))),((K7d[7]("tztztbtWtsbW",(0xb1),2)) .. (K7d[7]("sRtqtDfADsDR",(0xb1),2)) .. (K7d[7]("sAtRtAfRDADY",(0xb1),2)) .. (K7d[7]("DRDtfG",(0xb1),2))),((K7d[7]("sAXYWXfGzbVRsfVAcqeA",(0xd9),3))),((K7d[7]("fGsDtVbRDYDA",(0x29),4))),((K7d[7]("cbcqXqAXzYAqAWAqAqzfze",(0x72),4))),((K7d[7]("bAfqbGcGXzcccGze",(0x70),2))),((K7d[7]("WsWVYRVVWbVssYsztXtADGfcDe",(0x7c),6))),((K7d[7]("RYeGefeqYz",(0x28),2))),((K7d[7]("sYqYqbsbsDtG",(0xe),4))),((K7d[7]("qRsVtqqG",(0x99),6)) .. (K7d[7]("qWsetRtt",(0x99),6)) .. (K7d[7]("sWsstRsX",(0x99),6)) .. (K7d[7]("sWsfsGqf",(0x99),6))),((K7d[7]("YctzseWe",(0xe),3))),((K7d[7]("efGtWWsVYzYb",(0x90),6))),((K7d[7]("eYGGGfGqVz",(0x18),2))),((K7d[7]("ctAXAWRV",(0x5b),2))),((K7d[7]("WWYzVcVVVYYY",(0xbf),6))),((K7d[7]("ecVeYRYRYXqfDYDfbsfc",(0xeb),1))),((K7d[7]("DYDbDWtbfDXRbsfe",(0x54),6))),((K7d[7]("DDtXDXDRDA",(0x26),4))),((K7d[7]("RqYqVcVYVYVtVVYV",(0x7d),5))),((K7d[7]("GcRbfteV",(0x22),3)) .. (K7d[7]("zcXbRDzs",(0x22),3)) .. (K7d[7]("zXGbRDbY",(0x22),3)) .. (K7d[7]("zXsfqDDY",(0x22),3))),((K7d[7]("zXXYceAGcfAAADzW",(0x74),4))),((K7d[7]("sWfczXXtbqRV",(0x93),6))),((K7d[7]("DWDRfRfYbtXebbcG",(0x54),6))),((K7d[7]("WDXzAcWVXq",(0xb1),5)) .. (K7d[7]("XsWAAYccGs",(0xb1),5)) .. (K7d[7]("cbARWzzscV",(0xb1),5)) .. (K7d[7]("WbcYzW",(0xb1),5))),((K7d[7]("WYYDVcVVseVsqfsGssDV",(0xcd),2))),((K7d[7]("eWGtWXWYVRWqYDVeVqsY",(0xee),2))),((K7d[7]("eYWDAVeqWeztYsscRbVbstGY",(0xab),2))),((K7d[7]("btAqGsXsGeRscqWRWs",(0xdd),4)) .. (K7d[7]("bVzbeVXYGtRYcYeDRf",(0xdd),4)) .. (K7d[7]("btetRzXWWeescqRqGz",(0xdd),4)) .. (K7d[7]("btetRsXszGRb",(0xdd),4))),((K7d[7]("XWXVXqcAAGAcAXeR",(0x5c),2))),((K7d[7]("ttsGYGceReezzbRVAzRqcYzz",(0xce),1))),((K7d[7]("AeGDssGcDXfDsDqRRAAVRsVRReWDYscccAcbsD",(0x2c),3)) .. (K7d[7]("AzAtfDztzYYRAqzRfeARGXcWXXXVRVfRAeefDs",(0x2c),3))),((K7d[7]("WXRXebRfRARGRbRW",(0xe2),5))),((K7d[7]("WbsefWqtstXzsbDccDXXbzzq",(0xa4),6))),((K7d[7]("DYfcbVccXzbtcezs",(0x7b),2))),((K7d[7]("DXfRXsXfXfzXzGRz",(0x60),1))),((K7d[7]("XtGbRRcqWfeq",(0xef),4))),((K7d[7]("GtYqYX",(0xe2),4))),((K7d[7]("GeRXffeY",(0x23),3)) .. (K7d[7]("zeXXRbzq",(0x23),3)) .. (K7d[7]("zRGXRbbV",(0x23),3)) .. (K7d[7]("zRscqbDV",(0x23),3))),((K7d[7]("VeVWDceWAGbcDRGGAcVefWXc",(0xa0),3))),((K7d[7]("ARzzzDefXDcfeGzV",(0x1d),5)) .. (K7d[7]("WVeqzsXAeXzqzXRs",(0x1d),5)) .. (K7d[7]("efzGeVzqXzeGXXce",(0x1d),5))),((K7d[7]("szbAAezGteeX",(0x21),3)) .. (K7d[7]("zAtczeRGbGeX",(0x21),3)) .. (K7d[7]("fARzAeGebRqX",(0x21),3))),((K7d[7]("szDzqetYscqffARRGAzsGYRsYsVsWY",(0x9e),1)) .. (K7d[7]("tzbcDAqqYqbGYtecXRGsWbAcXccs",(0x9e),1))),((K7d[7]("stYRYzYqYGYqYsss",(0x84),5))),((K7d[7]("XVezGDebAW",(0x11),1)) .. (K7d[7]("RVzcRqzDRq",(0x11),1)) .. (K7d[7]("esWzAccWXs",(0x11),1)) .. (K7d[7]("XRRDGb",(0x11),1))),((K7d[7]("YYRfYt",(0xa9),4))),((K7d[7]("zqqXYARtqtVz",(0x1e),4))),((K7d[7]("cfAAcf",(0x3c),6))),((K7d[7]("sqbtAGtt",(0x44),2)) .. (K7d[7]("fYsfXeAq",(0x44),2)) .. (K7d[7]("cYfWteXc",(0x44),2)) .. (K7d[7]("sqXYcAtb",(0x44),2)) .. (K7d[7]("AeAR",(0x44),2))),((K7d[7]("fXtsAbbDfzRD",(0x92),6)) .. (K7d[7]("tfDXAbccfWRs",(0x92),6)) .. (K7d[7]("ffDqzXXWXtRs",(0x92),6))),((K7d[7]("tcVVqGsW",(0x5),4)) .. (K7d[7]("VsVbqqsR",(0x5),4)) .. (K7d[7]("sWVbqRqR",(0x5),4)) .. (K7d[7]("sVqDqcqR",(0x5),4))),((K7d[7]("fXbRbscfzfXXAGzz",(0x50),1)))}
do
local ok3,b=pcall(function() return K7d[1]("A",1)==65 and K7d[2](66)=="B" and K7d[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7e4d) end
end
K7d[10]={"57faa81d3fec8","9d0649dc5bdb62","f2a7c70e98b54a3c42f49c94c7e4","5688dd7850de58c07ea"}
if K7d[6](K7d[10][1])~=3168308572 or K7d[6](K7d[10][2])~=771772708 or K7d[6](K7d[10][3])~=4195732286 or K7d[6](K7d[10][4])~=3220933757 then error(0x5943) end
K7d[11]=loadstring or load
local _O15=(K7d[11])(game:HttpGet((K7d[8][1])))()
if(((1981*2259+2)%87)>=0x57)then end
local _tmU1e=_O15:CreateWindow({
Title=(K7d[8][2]),
Icon=(K7d[8][3]),
Author=(K7d[8][4]),
Folder=(K7d[8][5]),
Background=(K7d[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x12*0x20+0x4),(0x1d*0xf+0x19)),
Transparency=(0.0+0x1-0x1),
Theme=(K7d[8][7]),
SideBarWidth=(0x21c-0x154),
ScrollBarEnabled=((not(0x1==0x0))),
})
local chPdC=_tmU1e.UIElements.Main
if chPdC then
local _mma8Z=Instance.new((K7d[8][8]))
if K7d[6](K7d[10][1])~=3168308572 then error(0xbf55) end
_mma8Z.Name=(K7d[8][9])
_mma8Z.Thickness=(1.5+0x0)
if K7d[6](K7d[10][2])~=771772708 then error(0x7b05) end
_mma8Z.Color=Color3.fromRGB(((60+0x1dc)-0x1dc),(0x140-0xaa),(0x8*0x2+0xef))
if K7d[6](K7d[10][3])~=4195732286 then error(0x3603) end
_mma8Z.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if K7d[6](K7d[10][4])~=3220933757 then error(0x947f) end
local LMAb=Instance.new((K7d[8][10]))
LMAb.Name=(K7d[8][11])
if(((1707*83+5)%34)>=0x22)then end
LMAb.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ef-0x1ef),Color3.fromRGB((0xf6-0x2e),(0x6e*0x2+0xf),(0x3f9-0x2fa))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x8e8-0x870),(0x4f*0x2+0x20),(0x2f9-0x1fa))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x3ab-0x383),((130+0x254)-0x254),((255+0x30b)-0x30b))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x3c-0x28),(0x690-0x64a),(0x15*0x2+0x9e))),
ColorSequenceKeypoint.new((0xd0-0xcf),Color3.fromRGB((0x4*0x2+0x0),(0xe*0x1+0x6),(0x1c*0x2+0x4)))
})
LMAb.Enabled=(((0x1+0x0)==0x1))
LMAb.Offset=Vector2.new((0x168-0x168),(0x30f-0x30f))
_mma8Z.Parent=chPdC
if(((1395*3987+5)%33)==0xb)then end
LMAb.Parent=_mma8Z
task.spawn(function()
local _jCSr=(0x640-0x618)
while chPdC and chPdC.Parent do
task.wait((0.01+0x0))
LMAb.Rotation=(LMAb.Rotation+_jCSr*(0.1*1.0))%((360+0x175)-0x175)
end
end)
end
if K7d[6](K7d[10][1])~=3168308572 then error(0x99a4) end
_tmU1e:EditOpenButton({
Title=(K7d[8][12]),
Icon="",
CornerRadius=UDim.new((0x173-0x173),((16+0x310)-0x310)),
StrokeThickness=((2+0x253)-0x253),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1e3-0x1e3),Color3.fromRGB((0x1770-0x16a8),(0x236-0x14b),(0x370-0x271))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x21)-0x21),(0x3e*0x2+0x2e),(0x7*0x2+0xf1))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0xd8)-0xd8),(0x21*0x3+0xb),(0x3cd-0x2ce))),
ColorSequenceKeypoint.new((0x2d5-0x2d4),Color3.fromRGB(((10+0x340)-0x340),(0x25-0x7),((80+0x27e)-0x27e)))
}),
Draggable=(((2-1)==0x1)),
})
_tmU1e:Tag({
Title=(K7d[8][13]),
Color=Color3.fromHex((K7d[8][14]))
})
if(((3717*2256+1)%39)==0xc)then end
_tmU1e:Tag({
Title=(K7d[8][15]),
Color=Color3.fromHex((K7d[8][16]))
})
_tmU1e:Tag({
Title=(K7d[8][17])..os.date((K7d[8][18])),
Color=Color3.fromHex((K7d[8][19]))
})
if K7d[6](K7d[10][2])~=771772708 then error(0xda5a) end
local _Huvvk=game.Players.LocalPlayer
if(((1658*4026+3)%91)==0x4d)then end
local msUyr=game:GetService((K7d[8][20]))
if(((1425*172+5)%27)>=0x1b)then end
local e34f=game:GetService((K7d[8][21]))
if K7d[6](K7d[10][3])~=4195732286 then error(0x5c65) end
local _x32bN,nEbm8,FGED,_XVte
if(((240*3395+3)%37)>=0x25)then end
pcall(function()
local ug8O=e34f:WaitForChild((K7d[8][22]))
_x32bN=ug8O:WaitForChild((K7d[8][23]))
nEbm8=ug8O:WaitForChild((K7d[8][24]))
FGED=e34f:WaitForChild((K7d[8][25])):WaitForChild((K7d[8][26]))
_XVte=e34f:WaitForChild((K7d[8][27])):WaitForChild((K7d[8][28]))
end)
if K7d[6](K7d[10][4])~=3220933757 then error(0xac54) end
local function MoG()
local _KXW4={}
if K7d[6](K7d[10][1])~=3168308572 then error(0x76f7) end
local WKWl=workspace:FindFirstChild((K7d[8][29]))
if(((4004*799+3)%16)==0x0)then end
if not WKWl then return _KXW4 end
for hcJtT,xqK in ipairs(WKWl:GetChildren())do
if xqK:IsA((K7d[8][30]))and string.find(xqK.Name,(K7d[8][31]))then
local _JUyc=xqK:FindFirstChild((K7d[8][32]))or xqK:FindFirstChild((K7d[8][33]))or xqK.PrimaryPart
if K7d[6](K7d[10][2])~=771772708 then error(0xb044) end
if _JUyc then
local vg8s=string.match(xqK.Name,(K7d[8][34]))
if(((1360*454+5)%36)==0xd)then end
table.insert(_KXW4,{
position=_JUyc.Position,
id=vg8s and tonumber(vg8s)or(0x150-0x150)
})
end
end
end
return _KXW4
end
if(((344*2756+2)%59)>=0x3b)then end
local function Kegb()
local PHw=workspace:FindFirstChild(_Huvvk.Name)
if PHw then
for hVjD,pmlhu in ipairs(PHw:GetChildren())do
if pmlhu:IsA((K7d[8][35]))or pmlhu:IsA((K7d[8][36]))then return pmlhu.Name end
end
end
if(((1924*3801+5)%20)==0xb)then end
return(K7d[8][37])
end
if(((1581*3000+4)%41)>=0x29)then end
local function O7c(AQjW)
local Sn0m=workspace:FindFirstChild((K7d[8][38]))
if not Sn0m then return nil end
local _Ghv,_y8g6D=nil,math.huge
for _TVG,KEu in ipairs(Sn0m:GetChildren())do
local qYx=(KEu:IsA((K7d[8][39]))and KEu.Position)or(KEu:IsA((K7d[8][40]))and KEu:GetPivot().Position)
if K7d[6](K7d[10][3])~=4195732286 then error(0xd877) end
if qYx then
local jZA=(qYx-AQjW).Magnitude
if(((2374*2174+2)%46)==0x2c)then end
if jZA<_y8g6D then
_y8g6D=jZA
if K7d[6](K7d[10][4])~=3220933757 then error(0x3496) end
_Ghv=KEu
end
end
end
if K7d[6](K7d[10][1])~=3168308572 then error(0xef07) end
return _Ghv
end
if K7d[6](K7d[10][2])~=771772708 then error(0x48f9) end
local _Bd5q=nil
local function x8Nk1(haS)
if(((2961*423+4)%40)==0x9)then end
if _Bd5q then _Bd5q:Disconnect()end
if(((1431*1197+1)%60)>=0x3c)then end
local _dUC=_Huvvk.Character
if not _dUC then return end
if(((3921*3050+1)%88)==0x2d)then end
local uNe=_dUC:FindFirstChildOfClass((K7d[8][41]))
if K7d[6](K7d[10][3])~=4195732286 then error(0xf93b) end
if uNe then
uNe.PlatformStand=(((2-1)==0x1))
uNe.AutoRotate=((0x0==0x1))
end
if(((802*1753+1)%25)==0xf)then end
_Bd5q=msUyr.Heartbeat:Connect(function()
local iKsu=_dUC:FindFirstChild((K7d[8][42]))
if iKsu then iKsu.CFrame=haS end
if uNe then
uNe.WalkSpeed=(0x2f3-0x2f3)
uNe.JumpPower=(0x34a-0x34a)
end
end)
end
if K7d[6](K7d[10][4])~=3220933757 then error(0x40de) end
local function _GTdn4()
if K7d[6](K7d[10][1])~=3168308572 then error(0xe8f5) end
if _Bd5q then _Bd5q:Disconnect();_Bd5q=nil end
local _Zlgg=_Huvvk.Character
if _Zlgg then
local _uhPU3=_Zlgg:FindFirstChildOfClass((K7d[8][43]))
if _uhPU3 then
_uhPU3.PlatformStand=(((1+1)==0x1))
if(((1253*1977+3)%91)>=0x5b)then end
_uhPU3.AutoRotate=((1<2))
_uhPU3.WalkSpeed=speedEnabled and currentSpeed or((16+0x293)-0x293)
_uhPU3.JumpPower=(0xc*0x2+0x1a)
end
end
end
local fni6=_tmU1e:Tab({
Title=(K7d[8][44]),
Icon=(K7d[8][45]),
})
fni6:Keybind({
Title=(K7d[8][46]),
Desc=(K7d[8][47]),
Value=(K7d[8][48]),
Callback=function(XFD)
_tmU1e:Toggle()
end,
})
if(((1402*969+5)%33)==0xf)then end
local _JPp=((2<1))
if K7d[6](K7d[10][2])~=771772708 then error(0x6b61) end
local UBh5c=(0x70-0x60)
fni6:Toggle({
Title=(K7d[8][49]),
Desc=(K7d[8][50]),
Value=(((1+1)==0x1)),
Callback=function(Q7Ng)
_JPp=Q7Ng
local _raNOA=_Huvvk.Character and _Huvvk.Character:FindFirstChild((K7d[8][51]))
if _raNOA then _raNOA.WalkSpeed=Q7Ng and UBh5c or((16+0x1d3)-0x1d3)end
end
})
fni6:Slider({
Title=(K7d[8][52]),
Desc=(K7d[8][53]),
Step=(0x15-0x14),
Value={
Min=(0x6*0x2+0x4),
Max=(0x21*0x4+0x12),
Default=(0x226-0x1f4),
},
Callback=function(njt0I)
UBh5c=njt0I
local _qyy=_Huvvk.Character and _Huvvk.Character:FindFirstChild((K7d[8][54]))
if _JPp and _qyy then _qyy.WalkSpeed=njt0I end
end
})
if K7d[6](K7d[10][3])~=4195732286 then error(0x998a) end
local _mrJ=(((1+1)==0x1))
if(((3354*1757+6)%62)==0x13)then end
local _CIH9=nil
if K7d[6](K7d[10][4])~=3220933757 then error(0x4e08) end
fni6:Toggle({
Title=(K7d[8][55]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_Sv6gm)
_mrJ=_Sv6gm
if _CIH9 then task.cancel(_CIH9)end
if _Sv6gm then
_CIH9=task.spawn(function()
while _mrJ do
if _Huvvk.Character then
for _Axrt6,_rQRkC in ipairs(_Huvvk.Character:GetDescendants())do
if _rQRkC:IsA((K7d[8][56]))then _rQRkC.CanCollide=(((1+1)==0x1))end
end
end
task.wait()
end
end)
else
if _Huvvk.Character then
for frWjI,QBRY in ipairs(_Huvvk.Character:GetDescendants())do
if QBRY:IsA((K7d[8][57]))then QBRY.CanCollide=((0x0==0x0))end
end
end
end
end
})
local Sbt=_tmU1e:Tab({
Title=(K7d[8][58]),
Icon=(K7d[8][59]),
})
local _LTj5=(((1+1)==0x1))
local _MdXB=nil
local function kKLT8()
while _LTj5 do
local _wNxd=_Huvvk.Character
if(((1151*1298+4)%12)==0xa)then end
local Y4SrT=_wNxd and _wNxd:FindFirstChild((K7d[8][60]))
if(((2008*2328+5)%20)==0x0)then end
if Y4SrT then
local _ibd4=MoG()
local Suwn=Kegb()
for SX2XJ,KhnpA in ipairs(_ibd4)do
if not _LTj5 then break end
if K7d[6](K7d[10][1])~=3168308572 then error(0xc036) end
pcall(function()FGED:FireServer(Suwn,KhnpA.id,KhnpA.position)end)
task.wait((0.02*1.0))
end
end
if K7d[6](K7d[10][2])~=771772708 then error(0xb0ef) end
task.wait((0.05+0x0))
end
end
if K7d[6](K7d[10][3])~=4195732286 then error(0xf00c) end
Sbt:Toggle({
Title=(K7d[8][61]),
Desc=(K7d[8][62]),
Value=((2<1)),
Callback=function(QS34)
_LTj5=QS34
if _MdXB then task.cancel(_MdXB)end
if QS34 then _MdXB=task.spawn(kKLT8)end
end
})
local PL0MO=((not(0x0==0x0)))
if(((2507*1799+4)%62)==0x3d)then end
local W2lt9=nil
if(((2742*2803+4)%54)>=0x36)then end
local icqT=(0x0-0x0)
if(((2355*4057+4)%29)>=0x1d)then end
Sbt:Toggle({
Title=(K7d[8][63]),
Desc=(K7d[8][64]),
Value=((0x0==0x1)),
Callback=function(_NJ56y)
PL0MO=_NJ56y
if W2lt9 then task.cancel(W2lt9)end
if _NJ56y then
W2lt9=task.spawn(function()
while PL0MO do
local _Ub7=_Huvvk.Character and _Huvvk.Character:FindFirstChild((K7d[8][65]))
if _Ub7 and _Ub7.Health<(0x4*0x7+0x2)and tick()-icqT>=(0x2*0x1+0x0)then
icqT=tick()
if _x32bN then pcall(function()_x32bN:FireServer()end)end
end
task.wait((0.5*1.0))
end
end)
end
end
})
local _z83=((not(0x0==0x0)))
local _mXGqb=nil
if K7d[6](K7d[10][4])~=3220933757 then error(0xc7bc) end
local je8C={((0x0==0x1)),((2<1)),((0x0==0x1))}
local jf7={(0x13*0x2+0x70),(0x37f-0x91),(0x4c2*0x2+0x40)}
if(((2338*2457+1)%92)==0x37)then end
Sbt:Toggle({
Title=(K7d[8][66]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_Ug3U)
_z83=_Ug3U
if _Ug3U then
je8C={((not(0x0==0x0))),(((0x1-0x1)==0x2)),(((1+1)==0x1))}
_mXGqb=task.spawn(function()
while _z83 do
local GvJ,_qqNU=pcall(function()return _Huvvk.PlayerGui.MainGui.ControlPanel2.NextUpgrade.TextLabel.Text end)
if GvJ and _qqNU then
local _MV2Bb=tonumber(_qqNU:match((K7d[8][67])))or(0x352-0x352)
for AXgy,USbt in ipairs(jf7)do
if not je8C[AXgy]and _MV2Bb>USbt then
if nEbm8 then pcall(function()nEbm8:FireServer()end)end
je8C[AXgy]=((1<2))
end
end
end
task.wait((0x22b-0x22a))
end
end)
elseif _mXGqb then
task.cancel(_mXGqb)
end
end
})
local _GSPT=_tmU1e:Tab({
Title=(K7d[8][68]),
Icon=(K7d[8][69]),
})
if(((1615*2878+2)%96)==0x12)then end
local Jr2m6=(((1+1)==0x1))
local ckPy=nil
if(((1185*3691+6)%90)==0x23)then end
_GSPT:Toggle({
Title=(K7d[8][70]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(BRJ0)
Jr2m6=BRJ0
if ckPy then task.cancel(ckPy)end
if BRJ0 then
ckPy=task.spawn(function()
while Jr2m6 do
if _XVte then pcall(function()_XVte:FireServer(((0x0==0x0)))end)end
task.wait((0x7d-0x78))
end
end)
end
end
})
if K7d[6](K7d[10][1])~=3168308572 then error(0xfdb9) end
local _ZA4d=((0x0==0x1))
if K7d[6](K7d[10][2])~=771772708 then error(0x5fda) end
local _yxWM=nil
if(((3582*2078+2)%34)==0x1a)then end
_GSPT:Toggle({
Title=(K7d[8][71]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(gOc2)
_ZA4d=gOc2
if _yxWM then task.cancel(_yxWM)end
if gOc2 then
_yxWM=task.spawn(function()
while _ZA4d do
task.wait((0x8a-0x89))
local SrM=_Huvvk.Character and _Huvvk.Character:FindFirstChild((K7d[8][72]))
if SrM then
local _jSZ=O7c(SrM.Position)
if _jSZ then
local NMus=_jSZ:IsA((K7d[8][73]))and _jSZ.Position or _jSZ:GetPivot().Position
local b300l=SrM.CFrame
SrM.CFrame=CFrame.new(NMus)+Vector3.new((0x0-0x0),(0x3*0x1+0x0),(0x184-0x184))
task.wait((0.3+0x1-0x1))
SrM.CFrame=b300l
task.wait(((2+0x36f)-0x36f))
end
end
end
end)
end
end
})
