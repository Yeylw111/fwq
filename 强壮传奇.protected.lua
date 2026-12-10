--[[ This file is protected by ylw ]]
local yWu={}
yWu[1],yWu[2],yWu[3]=string.byte,string.char,table.concat
yWu[4]=(function()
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
yWu[6]=function(s)
local h=0
for i=1,#s do h=(h*131+yWu[1](s,i))%0x100000000 end
return h%0x100000000
end
yWu[5]={}
do local t="feYGWDVsAzRXctbq" for i=1,#t do yWu[5][yWu[1](t,i)]=i-1 end end
yWu[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=yWu[2](yWu[4](yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=yWu[2]((yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=yWu[4](yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)],(k*j)%256) o[j]=yWu[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=yWu[2]((yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=yWu[2](yWu[4](yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=yWu[5][yWu[1](s,i*2-1)]*16+yWu[5][yWu[1](s,i*2)] o[j]=yWu[2]((255-((e-(k+j*9)%256))%256)) end
end
return yWu[3](o)
end
yWu[8]={((yWu[7]("qDqcqsbbbcRbzbzztscetYAWXAXDXXRRXYzRRAReAbzVAYAzAGAWsfsWsDYRDRVeDResGc",(0x6e),4)) .. (yWu[7]("qYfebqqDRRRDRfzzzYAqctXXXsXqsVRRRYzzzsReDAzeAfAGAGGqsAVsVRVRYDVVVDDc",(0x6e),4))),((yWu[7]("feGDGRGfszfDGR",(0xa5),5))),((yWu[7]("AsAXsWVz",(0xd6),6))),((yWu[7]("DzWsVeGtYXGt",(0x9c),5))),((yWu[7]("XGVsVcVbYXDssW",(0xfe),5))),((yWu[7]("VXsYVtVWVYYWeWfqWYGqWDGWGcYWbXeXYYeXtAqtfWeGfefsXcXsXYRXbetXcbtszYtfXRcXsbXcRRRVRbVDzz",(0xf8),4)) .. (yWu[7]("VADqDtVsebDsWVWzWzfDGRGzYAYzYYesesetYfeYfXfzqVqWbRXsXAXDRtRYRYRezXzYAbAsAeAGsGXfRzzt",(0xf8),4))),((yWu[7]("WbWbGVeY",(0xc7),2))),((yWu[7]("GRGXYVfcfzeebRbe",(0x36),5))),((yWu[7]("DWWDGAYcYeGzebfDfDYV",(0x60),6))),((yWu[7]("tWctcfqAbcqWqRqGqsbA",(0xbf),5))),((yWu[7]("GqcAXYfceVefzXfVsbAzDYVb",(0x4a),3))),((yWu[7]("GbeRbDqqAVbRRD",(0x65),1))),((yWu[7]("WAGbsAYbGDVVeVqWWq",(0x62),2)) .. (yWu[7]("WRYAsRWWGtVWYtebWb",(0x62),2))),((yWu[7]("fGbzqetstqcDtq",(0xfa),6))),((yWu[7]("tfAWAetXbYbRRGqVbtXDqVte",(0x99),5))),((yWu[7]("cbcDRVztzWAXRD",(0xc0),6))),((yWu[7]("eYbDXVfGRYReqDReXXbzzYRRYXfc",(0xce),4))),((yWu[7]("YsDVYDeADXeVfzWG",(0xf9),4))),((yWu[7]("tVcfccXtWWWeWD",(0x79),5))),((yWu[7]("DVYAYeWsfffVGsfRbzYzbWce",(0x8a),4))),((yWu[7]("bGbXbXqb",(0xbf),5))),((yWu[7]("cfXbzAtA",(0x12),5)) .. (yWu[7]("RGXXcAAc",(0x12),5)) .. (yWu[7]("RscqRAAG",(0x12),5)) .. (yWu[7]("cfAfXRtD",(0x12),5)) .. (yWu[7]("RAAz",(0x12),5))),((yWu[7]("cDqGqRcAtsqDcecDczcV",(0x4a),5))),((yWu[7]("eGDWAVVAqzbtfbeftYfs",(0x22),3))),((yWu[7]("ctAVzXDDWzRWGzcetetcXDXRfefRXs",(0x39),3))),((yWu[7]("szWXWeDADbDzDcGWYV",(0x14),5)) .. (yWu[7]("WqstWDDXWDDXDRYD",(0x14),5))),((yWu[7]("YbVcecARWXbAqR",(0xdf),3))),((yWu[7]("VYzbtRXDbYWqVz",(0x3c),3))),((yWu[7]("qftctGqG",(0x31),6))),((yWu[7]("tVccqYAfqAtsVzftfADVWsss",(0x31),1))),((yWu[7]("qezDRebYzWRGtGstzY",(0xef),4)) .. (yWu[7]("qeAbXcbcXWRbtGVbzs",(0xef),4)) .. (yWu[7]("qfceAAbYAcRetGsVsR",(0xef),4)) .. (yWu[7]("qeXDADbeXezYtVVcRe",(0xef),4)) .. (yWu[7]("qezXXfbYsqRtttRDRe",(0xef),4))),((yWu[7]("qDqWqfbttXce",(0x68),2)) .. (yWu[7]("fVtbbAbYbRtf",(0x68),2)) .. (yWu[7]("qfbXtbbAtb",(0x68),2))),((yWu[7]("sVAWAsAWAWsfsz",(0xd7),4))),((yWu[7]("zfqVDcteqADbYWtRXG",(0x26),3))),((yWu[7]("GXDRqVYbGbtXefYDceqGftRG",(0x83),6))),((yWu[7]("zzRXReXAXbXzXczWAV",(0x64),5)) .. (yWu[7]("RqztRDXXRDXXXRAD",(0x64),5))),((yWu[7]("bAbttDtecRcztG",(0x1d),6))),((yWu[7]("WDWeGReAYYYzfW",(0xa8),2))),((yWu[7]("RccccfXfXf",(0x9f),4))),((yWu[7]("eesVWRbeRXtADVcRXVcWAcqW",(0x7a),3))),((yWu[7]("AXYYRcYWec",(0x39),3)) .. (yWu[7]("DXXYbcVWfq",(0x39),3)) .. (yWu[7]("fXcGDtGDfc",(0x39),3)) .. (yWu[7]("YWWq",(0x39),3))),((yWu[7]("GzfXeceXfGeqfb",(0xb4),5))),((yWu[7]("sGVsDbsfDVGqDW",(0xa1),6))),((yWu[7]("VVGVYfGeez",(0x28),1))),((yWu[7]("feXXXYqGzz",(0xe2),4)) .. (yWu[7]("zRqRzAARbX",(0xe2),4)) .. (yWu[7]("XDztqWXcRf",(0xe2),4)) .. (yWu[7]("qbcDcb",(0xe2),4))),((yWu[7]("sAVVVYVzDsVfDfefWeDf",(0xf5),4))),((yWu[7]("VAbtsYqssWqzWq",(0x7d),3))),((yWu[7]("VtDtWVWq",(0x91),5)) .. (yWu[7]("WXWsWYWR",(0x91),5)) .. (yWu[7]("ssWsWWDR",(0x91),5)) .. (yWu[7]("sDWzDzDR",(0x91),5))),((yWu[7]("DqAssRVz",(0xe4),4)) .. (yWu[7]("ADAesVVc",(0xe4),4)) .. (yWu[7]("VzAescsc",(0xe4),4)) .. (yWu[7]("VssGsqsc",(0xe4),4))),((yWu[7]("VteRezGzXq",(0xe1),3)) .. (yWu[7]("qXAbVAAceA",(0xe1),3)) .. (yWu[7]("tcRqqttRbz",(0xe1),3)) .. (yWu[7]("DAtzXq",(0xe1),3))),((yWu[7]("tbADzAcqseszcfVfDsRbVfVq",(0x5),4))),((yWu[7]("GbfbGAsbDGVscYbGbYVsfsqe",(0x6f),3))),((yWu[7]("YfWbsXYAVVDGGeVtDVfDVDDtfcVYsf",(0xe1),5))),((yWu[7]("YXDRsAGbWzsWGsVqssftssDb",(0x65),5))),((yWu[7]("sctDtXfseRWWezAeResqYWDReYtXGs",(0x49),3))),((yWu[7]("ecYcDAfAfGWWbtfGGfqAtWeRbetVfD",(0x18),2))),((yWu[7]("cXbWzebYtVsWXsXqDXRcRzWfsDDcYD",(0x2),6))),((yWu[7]("RYcqqDzzqefcsqebftDzsAVX",(0x3d),1))),((yWu[7]("eDYfcbYeeWXfqGqszDcAtssR",(0x5a),6))),((yWu[7]("XqVccAeqRfbszGXGXYbsDsAe",(0xf),3))),((yWu[7]("XXVRVRRAWRGbzRVeWGAXDcGX",(0x29),4))),((yWu[7]("VRDYRYseGDAtYcDeszeGGcVWYsqVWb",(0x62),2))),((yWu[7]("WYYsVzfqfGDsefqeWYqbtVYX",(0x3e),2))),((yWu[7]("DcYRDtYGDGDVYAWcDXGqWRVRGzDfDV",(0x5c),5))),((yWu[7]("efYfWcqcqsGAbeqsYWbccAfbtDcRqz",(0xc),2))),((yWu[7]("RRssVYzXGVGsAcYcGAsqYeezVbeqGc",(0x36),4))),((yWu[7]("bGzVAfqczAztqRzXzccfztzb",(0x84),5))),((yWu[7]("DXDDWfDX",(0x6),1)) .. (yWu[7]("stWqWWDb",(0x6),1)) .. (yWu[7]("WeWqWYWb",(0x6),1)) .. (yWu[7]("WGWeDqWb",(0x6),1)))}
do
local ok3,b=pcall(function() return yWu[1]("A",1)==65 and yWu[2](66)=="B" and yWu[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xbab8) end
end
yWu[10]={"a5a514ed7ac26b84e921c3235","23bc565b48b7b1a8","f45e1a78a0ca5c6bdf9","cc23d24e96861b8b86b6b2aec941"}
if yWu[6](yWu[10][1])~=3390877482 or yWu[6](yWu[10][2])~=841785411 or yWu[6](yWu[10][3])~=984749041 or yWu[6](yWu[10][4])~=2914791003 then error(0x9647) end
yWu[11]=loadstring or load
local qy3wk=(yWu[11])(game:HttpGet((yWu[8][1])))()
local rmwjw=qy3wk:CreateWindow({
Title=(yWu[8][2]),
Icon=(yWu[8][3]),
Author=(yWu[8][4]),
Folder=(yWu[8][5]),
Background=(yWu[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x1f6)-0x1f6),(0x2cec-0x2b20)),
Transparency=(0.0+0x1-0x1),
Theme=(yWu[8][7]),
SideBarWidth=(0x1e*0x6+0x14),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local ROj=rmwjw.UIElements.Main
if ROj then
local nBc=Instance.new((yWu[8][8]))
nBc.Name=(yWu[8][9])
if yWu[6](yWu[10][1])~=3390877482 then error(0x45f4) end
nBc.Thickness=(1.5*1.0)
nBc.Color=Color3.fromRGB((0x7*0x8+0x4),(0x1e*0x5+0x0),((255+0xf6)-0xf6))
nBc.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local TvPJ=Instance.new((yWu[8][10]))
TvPJ.Name=(yWu[8][11])
if(((1957*1107+5)%19)>=0x13)then end
TvPJ.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1eb)-0x1eb),Color3.fromRGB((0x24*0x2+0x80),(0x4f*0x2+0x4d),((255+0x358)-0x358))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x28*0x3+0x0),(0x267-0x1a9),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x140-0x118),((130+0x39)-0x39),(0x389-0x28a))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x50-0x3c),(0x992-0x94c),(0x11f8-0x1130))),
ColorSequenceKeypoint.new((0x85-0x84),Color3.fromRGB(((8+0xd)-0xd),(0x1e5-0x1d1),(0x2a0-0x264)))
})
if(((1978*2396+3)%69)>=0x45)then end
TvPJ.Enabled=(((0x1+0x0)==0x1))
if yWu[6](yWu[10][2])~=841785411 then error(0xa64f) end
TvPJ.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
if(((3145*3290+1)%44)==0x13)then end
nBc.Parent=ROj
TvPJ.Parent=nBc
task.spawn(function()
local _rMV=(0xfb-0xd3)
while ROj and ROj.Parent do
task.wait((0.01+0x1-0x1))
TvPJ.Rotation=(TvPJ.Rotation+_rMV*(0.1*1.0))%(0x4b8-0x350)
end
end)
end
rmwjw:EditOpenButton({
Title=(yWu[8][12]),
Icon="",
CornerRadius=UDim.new((0x359-0x359),(0x208-0x1f8)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x125-0x125),Color3.fromRGB((0x2*0x64+0x0),(0x2c8-0x1dd),((255+0x124)-0x124))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x13f-0xe5),(0x24*0x2+0x62),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x5d-0x3f),(0x17*0x4+0x12),((255+0x33d)-0x33d))),
ColorSequenceKeypoint.new((0x347-0x346),Color3.fromRGB((0x326-0x31c),((30+0x139)-0x139),(0xb90-0xb40)))
}),
Draggable=((not(0x1==0x0))),
})
rmwjw:Tag({
Title=(yWu[8][13]),
Color=Color3.fromHex((yWu[8][14]))
})
if(((1459*2423+4)%74)==0x2b)then end
rmwjw:Tag({
Title=(yWu[8][15]),
Color=Color3.fromHex((yWu[8][16]))
})
if yWu[6](yWu[10][3])~=984749041 then error(0xe62b) end
rmwjw:Tag({
Title=(yWu[8][17])..os.date((yWu[8][18])),
Color=Color3.fromHex((yWu[8][19]))
})
local e8sE6=rmwjw:Tab({
Title=(yWu[8][20]),
Icon=(yWu[8][21])
})
if(((540*3753+6)%47)==0xd)then end
e8sE6:Keybind({
Title=(yWu[8][22]),
Desc=(yWu[8][23]),
Value=(yWu[8][24]),
Callback=function(_Nqm9w)
rmwjw:Toggle()
end,
})
e8sE6:Toggle({
Title=(yWu[8][25]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(_Sbwcd)
getgenv().autousefood=_Sbwcd
task.spawn(function()
local Cnkf=game:GetService((yWu[8][26])):WaitForChild((yWu[8][27]),(0x85-0x80))
if not Cnkf then return end
Cnkf=Cnkf:WaitForChild((yWu[8][28]),(0x2*0x2+0x1))
if not Cnkf then return end
while getgenv().autousefood do
pcall(function()
Cnkf:FireServer((yWu[8][29]))
end)
task.wait((0.1+0x0))
end
end)
end
})
if(((1642*3245+4)%18)==0x8)then end
e8sE6:Toggle({
Title=(yWu[8][30]),
Desc=(yWu[8][31]),
Default=((0x0==0x1)),
Callback=function(CEQ6w)
getgenv().autosell=CEQ6w
local LZoW=nil
if LZoW then task.cancel(LZoW)end
if not CEQ6w then return end
LZoW=task.spawn(function()
local _YfCE=game:GetService((yWu[8][32])):WaitForChild((yWu[8][33])):WaitForChild((yWu[8][34]))
while getgenv().autosell do
pcall(function()
_YfCE:InvokeServer()
end)
task.wait((0x111-0x110))
end
end)
end
})
e8sE6:Toggle({
Title=(yWu[8][35]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(_q8CXt)
if _G.PunchLoop then
task.cancel(_G.PunchLoop)
_G.PunchLoop=nil
end
if not _q8CXt then return end
_G.PunchLoop=task.spawn(function()
local _Ajxm=game:GetService((yWu[8][36])):WaitForChild((yWu[8][37]),(0x2*0x2+0x1))
if not _Ajxm then return end
_Ajxm=_Ajxm:WaitForChild((yWu[8][38]),(0x2*0x2+0x1))
if not _Ajxm then return end
while _q8CXt do
pcall(function()
_Ajxm:FireServer((yWu[8][39]))
end)
task.wait((0.1+0x0))
end
end)
end
})
e8sE6:Toggle({
Title=(yWu[8][40]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(GJP)
if _G.StompLoop then
task.cancel(_G.StompLoop)
_G.StompLoop=nil
end
if not GJP then return end
_G.StompLoop=task.spawn(function()
local _a9w4=game:GetService((yWu[8][41])):WaitForChild((yWu[8][42]),(0x5*0x1+0x0))
if not _a9w4 then return end
_a9w4=_a9w4:WaitForChild((yWu[8][43]),((5+0x25b)-0x25b))
if not _a9w4 then return end
while GJP do
pcall(function()
_a9w4:FireServer((yWu[8][44]))
end)
task.wait((0.3+0x0))
end
end)
end
})
if yWu[6](yWu[10][4])~=2914791003 then error(0x73cc) end
e8sE6:Button({
Title=(yWu[8][45]),
Icon=(yWu[8][46]),
Color=Color3.fromHex((yWu[8][47])),
Callback=function()
local _hRT=game.Players.LocalPlayer
local _FkC=_hRT.Character
if not _FkC or not _FkC:FindFirstChild((yWu[8][48]))then
return
end
local _xbpx={
CFrame.new((697.86+0x1-0x1),(1698.29*1.0),(2048.0*1.0)),
CFrame.new((718.67+0x1-0x1),(3287.09+0x0),(2079.9*1.0)),
CFrame.new((710.93+0x0),(5936.99+0x1-0x1),(2051.8*1.0)),
CFrame.new((721.18*1.0),(9169.49+0x1-0x1),(2051.66*1.0)),
CFrame.new((717.12+0x1-0x1),(12844.32+0x0),(2047.88+0x0)),
CFrame.new((713.28+0x0),(16592.55*1.0),(2061.3*1.0)),
CFrame.new((699.6+0x0),(21918.35*1.0),(2048.25+0x0)),
CFrame.new((722.07+0x1-0x1),(30300.52+0x0),(2046.58*1.0))
}
task.spawn(function()
for _HuviN,kHNI in ipairs(_xbpx)do
local hNrbY=_hRT.Character or _hRT.CharacterAdded:Wait()
local _FYOZ=hNrbY:FindFirstChild((yWu[8][49]))
if not _FYOZ then break end
pcall(function()
_FYOZ.CFrame=kHNI
end)
task.wait((1.5+0x0))
end
end)
end
})
e8sE6:Dropdown({
Title=(yWu[8][50]),
Values={(yWu[8][51]),(yWu[8][52]),(yWu[8][53]),(yWu[8][54]),(yWu[8][55]),(yWu[8][56]),(yWu[8][57]),(yWu[8][58])},
Value=(yWu[8][59]),
Callback=function(zYsb)
local _vpE={
[(yWu[8][60])]=CFrame.new((697.86*1.0),(1698.29+0x1-0x1),(2048.0*1.0)),
[(yWu[8][61])]=CFrame.new((718.67+0x0),(3287.09+0x1-0x1),(2079.9+0x0)),
[(yWu[8][62])]=CFrame.new((710.93+0x1-0x1),(5936.99+0x1-0x1),(2051.8*1.0)),
[(yWu[8][63])]=CFrame.new((721.18+0x0),(9169.49+0x0),(2051.66+0x1-0x1)),
[(yWu[8][64])]=CFrame.new((717.12+0x1-0x1),(12844.32+0x1-0x1),(2047.88+0x0)),
[(yWu[8][65])]=CFrame.new((713.28+0x1-0x1),(16592.55*1.0),(2061.3*1.0)),
[(yWu[8][66])]=CFrame.new((699.6+0x1-0x1),(21918.35*1.0),(2048.25*1.0)),
[(yWu[8][67])]=CFrame.new((722.07+0x1-0x1),(30300.52*1.0),(2046.58*1.0))
}
local _oNhd=game.Players.LocalPlayer
local Xlc6=_oNhd.Character
if not Xlc6 or not Xlc6:FindFirstChild((yWu[8][68]))then
return
end
local IhZt=_vpE[zYsb]
if IhZt then
pcall(function()
Xlc6.HumanoidRootPart.CFrame=IhZt
end)
end
end
})
