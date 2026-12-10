--[[ This file is protected by ylw ]]
local sV={}
sV[1],sV[2],sV[3]=string.byte,string.char,table.concat
sV[4]=(function()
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
sV[6]=function(s)
local h=0
for i=1,#s do h=(h*131+sV[1](s,i))%0x100000000 end
return h%0x100000000
end
sV[5]={}
do local t="zfGAVXcbDYsWtRqe" for i=1,#t do sV[5][sV[1](t,i)]=i-1 end end
sV[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=sV[2](sV[4](sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=sV[2]((sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=sV[4](sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)],(k*j)%256) o[j]=sV[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=sV[2]((sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=sV[2](sV[4](sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=sV[5][sV[1](s,i*2-1)]*16+sV[5][sV[1](s,i*2)] o[j]=sV[2]((255-((e-(k+j*9)%256))%256)) end
end
return sV[3](o)
end
sV[8]={((sV[7]("fsGcfGfbzXetWteqqfqWsfYsYqRztctAWtsY",(0x3a),2)) .. (sV[7]("fRzsRYfzzWeDWteWqqRqqcRYRAtztDWVWWWc",(0x3a),2)) .. (sV[7]("ftfGzezWtWzDeVqteGsDYeYsYXDqDbtcWVWs",(0x3a),2)) .. (sV[7]("fbfVzYWteXqYRsReYsRGtcWbWtbbWV",(0x3a),2))),((sV[7]("YesGRGDAbbbGDG",(0xc6),6))),((sV[7]("sRYcYbDR",(0xcb),1))),((sV[7]("DADXceWeXRcW",(0xc5),6))),((sV[7]("bbGRAtzVVeGXqt",(0x2e),1))),((sV[7]("DDDeDsDfbeVfAfGtXeXtcGXfXYVfzDADAeADeXfsGfAzfqGVRYRVtetDeq",(0xdb),4)) .. (sV[7]("DYbtDXVzbqcDbYGtcsXDXVXtfAVbAeAcAVAqeXGqfRGzGzRtfffzeezzeY",(0xdb),4)) .. (sV[7]("bebeDXDDbsbAbfXqXtXGfeGzfRfXzszszYzAesecqeqYqWRWfDffzX",(0xdb),4))),((sV[7]("RRRRtXsf",(0x56),2))),((sV[7]("RttXRtqcqbebezeW",(0xc3),5))),((sV[7]("WXWVWfsRsDDzDWYVDVXA",(0xa),2))),((sV[7]("AezsAcVGzqssfbRzDtRY",(0x8c),3))),((sV[7]("eVfYfRzDqXzWeXeAeAqsqqqe",(0x49),4))),((sV[7]("zYztAtqRqfRtqt",(0x30),6))),((sV[7]("XqebzRXffV",(0x83),4)) .. (sV[7]("fsXDfGfzVY",(0x83),4)) .. (sV[7]("GcGYXVGfft",(0x83),4)) .. (sV[7]("Xezffb",(0x83),4))),((sV[7]("qeeYqfqWRARRWA",(0x89),2))),((sV[7]("zeXGVefVVWbcfR",(0xf2),5)) .. (sV[7]("XeVzzDVYVWfqVc",(0xf2),5)) .. (sV[7]("bbztbWVYfccWcq",(0xf2),5))),((sV[7]("fsffeGqYqzRbef",(0xc),6))),((sV[7]("efzVbbXAYqcVAqDcGcfWbzfbAsXW",(0x6f),2))),((sV[7]("tqDXeVsAYctfebqA",(0xb1),3))),((sV[7]("tsRsRVRWRDRAtW",(0x54),4))),((sV[7]("eWRebGtbcscqRf",(0xd4),3))),((sV[7]("zYGWzeAbzGfDfWfYfzfA",(0xac),5))),((sV[7]("sVYcbqcRXAXGGtzVAVfb",(0xe5),1)) .. (sV[7]("DbDWVfbDVDXGGbGDGD",(0xe5),1))),((sV[7]("cYbbbRbV",(0xe4),4)) .. (sV[7]("DzbXcqbt",(0xe4),4)) .. (sV[7]("btbcczbt",(0xe4),4)) .. (sV[7]("DcDVcqce",(0xe4),4)) .. (sV[7]("bt",(0xe4),4))),((sV[7]("fcAefAzezG",(0xac),5)) .. (sV[7]("GeGqzRzXzV",(0xac),5)) .. (sV[7]("AqzRzVfcff",(0xac),5)) .. (sV[7]("AGARzV",(0xac),5))),((sV[7]("GDeqeAtcRqqqsesXYGYDYRcq",(0x6f),1))),((sV[7]("WAtbWeWRWYWtsq",(0x9d),4))),((sV[7]("zcAzAsGtzVzz",(0xa9),5))),((sV[7]("sbcXbGbXVsXeGzGf",(0xea),1))),((sV[7]("XWXWXfXGVDAGfV",(0xbf),2))),((sV[7]("eRRtRGteRttqeDWbst",(0xd5),5))),((sV[7]("WbAczcAcGbYctbeXAcXcRcYV",(0x20),3))),((sV[7]("WDbAbebWXY",(0xea),1))),((sV[7]("tWtDtDsqRcsbscYbstDecebbcf",(0xcb),6))),((sV[7]("qAWbsVWzDsYXct",(0xaa),1))),((sV[7]("eGezqDRVqR",(0x32),6))),((sV[7]("VbbDVzXVXG",(0xfd),1))),((sV[7]("GXfqGcGq",(0x76),6))),((sV[7]("GqfYqzqYeqqstzWcWWWADb",(0x5a),1))),((sV[7]("DAtbDsWqzz",(0x24),3))),((sV[7]("VXzVcGfGecVs",(0x5e),2))),((sV[7]("RVRVeDWGqA",(0x26),1)) .. (sV[7]("sGsXefRsDG",(0x26),1)) .. (sV[7]("WceAssezez",(0x26),1)) .. (sV[7]("Rcteqq",(0x26),1))),((sV[7]("zRzWzGzzfeARfYfRffzq",(0xae),5))),((sV[7]("sqYYYXDRbfDWbDbzcWVR",(0xf4),2))),((sV[7]("RfqzzYtGYRefseDXRe",(0xf0),2))),((sV[7]("tftDsAsWDG",(0xa5),1))),((sV[7]("tDYAbDWcXADGsbVbXbYWAfcc",(0x1b),4))),((sV[7]("VGzReGAztRetGftfRffXsWqz",(0xa1),4))),((sV[7]("eeeqefqeRt",(0x6f),4))),((sV[7]("bAbebWDfcR",(0xdf),4))),((sV[7]("DYetGqbcGsAcXGbebczVcYVz",(0x5f),1))),((sV[7]("XXXAVX",(0x16),5))),((sV[7]("qcDzYqRVbVDRtDYAbDWcXADG",(0xfd),4))),((sV[7]("WXVecRsAVAXtYXAAVt",(0x2e),4)) .. (sV[7]("WXcYVescbfXcYVAfcz",(0x2e),4))),((sV[7]("qtGtqVWefARfsbzf",(0x12),2)) .. (sV[7]("AARztAfqtVWczXYe",(0x12),2)) .. (sV[7]("eWtRGftWRAztsesz",(0x12),2))),((sV[7]("zRbXXXqYYA",(0xd8),1)) .. (sV[7]("VRfWXRDset",(0xd8),1)) .. (sV[7]("cscVfcDWYV",(0xd8),1)) .. (sV[7]("ztbXbzqYWt",(0xd8),1)) .. (sV[7]("bAfbbXWR",(0xd8),1))),((sV[7]("GYfXRWfzeDtf",(0x9e),6))),((sV[7]("GWAzfcGGzA",(0x72),6))),((sV[7]("fGfeWqRcYAGs",(0x74),3))),((sV[7]("WGWqbVtetYXbDRbYAebVXtGX",(0x2),6))),((sV[7]("GVzYfYzAzt",(0x4e),4))),((sV[7]("cDbVbzbccG",(0xea),4))),((sV[7]("YfGeGtDfGf",(0x50),4)) .. (sV[7]("XADeGffebq",(0x50),4)) .. (sV[7]("XfcfDcXAAe",(0x50),4)) .. (sV[7]("YfXWVW",(0x50),4))),((sV[7]("RXtYRftG",(0x8e),4))),((sV[7]("fWGfGzAcAsAAzD",(0x26),5))),((sV[7]("YVXGGDDG",(0x93),2)) .. (sV[7]("GeYfVYGV",(0x93),2)) .. (sV[7]("csVqDDfR",(0x93),2)) .. (sV[7]("YXXzXDbe",(0x93),2)) .. (sV[7]("VWVe",(0x93),2))),((sV[7]("sAtYeWWfRR",(0xa4),5)) .. (sV[7]("qAsbRfRbWz",(0xa4),5)) .. (sV[7]("qReXWVqAee",(0xa4),5)) .. (sV[7]("sReWeW",(0xa4),5))),((sV[7]("RAYGezszDVRDDGsztGDRXXsq",(0xc2),2))),((sV[7]("betYRzAWcARtVVWq",(0x89),3))),((sV[7]("YfXzsqXqVGYccAVVDXfbGWcR",(0x80),2))),((sV[7]("tYcVYzWYDWcfsWVWXWYeAXcs",(0x17),4))),((sV[7]("zbRttGzDXeRXXsWf",(0x86),3))),((sV[7]("bGVzVGXsXV",(0x91),5))),((sV[7]("GAGXtYeWqfsRqVeYYXtbqfbb",(0x57),6))),((sV[7]("fttqtcAzss",(0x24),3)) .. (sV[7]("AsqseVGcsq",(0x24),3)) .. (sV[7]("bqVWqGDzAq",(0x24),3)) .. (sV[7]("YXzfXs",(0x24),3))),((sV[7]("szDzDDbG",(0xdc),6)) .. (sV[7]("YcYVDDYG",(0xdc),6)) .. (sV[7]("sRDqbYbG",(0xdc),6)) .. (sV[7]("YsDfbtbe",(0xdc),6)) .. (sV[7]("bYbf",(0xdc),6))),((sV[7]("fXXDWbetstYWsXtbesDqeVfq",(0xe5),1))),((sV[7]("VzGbGbVW",(0xd1),5)) .. (sV[7]("GXGXVtzY",(0xd1),5)) .. (sV[7]("fqVRGfzc",(0xd1),5)) .. (sV[7]("VtGDAVVW",(0xd1),5)) .. (sV[7]("fezq",(0xd1),5))),((sV[7]("fRcqcbzf",(0xdf),6)) .. (sV[7]("czfzVDXR",(0xdf),6)) .. (sV[7]("ctcszWcf",(0xdf),6)) .. (sV[7]("fRcDcYeq",(0xdf),6)) .. (sV[7]("ceGe",(0xdf),6))),((sV[7]("zszAzcftzc",(0x33),5))),((sV[7]("qezVVVetRbGWqYWefY",(0x2a),2)) .. (sV[7]("qsfsVzqXRVGeRXtbfc",(0x2a),2))),((sV[7]("etRbDbWeRVbzsGWtXG",(0x32),6)) .. (sV[7]("zftfDWRcRbctWcWVXX",(0x32),6)))}
do
local ok3,b=pcall(function() return sV[1]("A",1)==65 and sV[2](66)=="B" and sV[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6700) end
end
sV[10]={"30d81245b4ff44d6","4e93f1e57ace2a1d6","b998543d0517ec5b4e620533779","2eb12470fc8e3","2ae2bbd85a65251e063bc908"}
if sV[6](sV[10][1])~=1312465079 or sV[6](sV[10][2])~=2689070806 or sV[6](sV[10][3])~=3460510227 or sV[6](sV[10][4])~=1539015468 or sV[6](sV[10][5])~=3784371353 then error(0xe351) end
sV[11]=loadstring or load
local _IXua=(sV[11])(game:HttpGet((sV[8][1])))()
local _QRvfw=_IXua:CreateWindow({
Title=(sV[8][2]),
Icon=(sV[8][3]),
Author=(sV[8][4]),
Folder=(sV[8][5]),
Background=(sV[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x2f94-0x2d50),(0x1a*0x2+0x198)),
Transparency=(0.0*1.0),
Theme=(sV[8][7]),
SideBarWidth=(0x1450-0x1388),
ScrollBarEnabled=((0x0==0x0)),
})
if sV[6](sV[10][1])~=1312465079 then error(0xdc2e) end
local _Qvnn5=_QRvfw.UIElements.Main
if _Qvnn5 then
local Etd=Instance.new((sV[8][8]))
Etd.Name=(sV[8][9])
Etd.Thickness=(1.5+0x0)
if(((2804*3939+4)%24)==0x1)then end
Etd.Color=Color3.fromRGB((0x8d-0x51),(0x2*0x2+0x92),(0x2*0x2+0xfb))
Etd.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local aYg=Instance.new((sV[8][10]))
if sV[6](sV[10][2])~=2689070806 then error(0xc9f5) end
aYg.Name=(sV[8][11])
if sV[6](sV[10][3])~=3460510227 then error(0xc0d5) end
aYg.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x111-0x111),Color3.fromRGB((0x1c20-0x1b58),((235+0x2ef)-0x2ef),(0x25*0x6+0x21))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x2b*0x2+0x22),(0x21*0x5+0x19),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x354)-0x354),(0xb4-0x32),(0x41b-0x31c))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x2+0xe),((70+0x1f0)-0x1f0),((200+0x70)-0x70))),
ColorSequenceKeypoint.new((0x2c9-0x2c8),Color3.fromRGB((0x36-0x2e),((20+0x182)-0x182),(0x17*0x2+0xe)))
})
aYg.Enabled=((not(0x1==0x0)))
if sV[6](sV[10][4])~=1539015468 then error(0xa688) end
aYg.Offset=Vector2.new((0x234-0x234),((0+0x332)-0x332))
Etd.Parent=_Qvnn5
aYg.Parent=Etd
task.spawn(function()
local Lsa83=(0x5a0-0x578)
while _Qvnn5 and _Qvnn5.Parent do
task.wait((0.01+0x1-0x1))
aYg.Rotation=(aYg.Rotation+Lsa83*(0.1*1.0))%(0x2a*0x2+0x114)
end
end)
end
_QRvfw:EditOpenButton({
Title=(sV[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x5*0x2+0x6)),
StrokeThickness=(0x16-0x14),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x20e-0x20e),Color3.fromRGB((0x33*0x2+0x62),(0x2b0-0x1c5),((255+0x10f)-0x10f))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x7*0x2+0x4c),(0x4*0x2a+0x2),(0x271-0x172))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x4*0x7+0x2),(0x1130-0x10c2),(0xff0-0xef1))),
ColorSequenceKeypoint.new(((1+0x324)-0x324),Color3.fromRGB((0x172-0x168),((30+0x227)-0x227),(0x4b0-0x460)))
}),
Draggable=(((2-1)==0x1)),
})
if sV[6](sV[10][5])~=3784371353 then error(0x996c) end
_QRvfw:Tag({
Title=(sV[8][13]),
Color=Color3.fromHex((sV[8][14]))
})
_QRvfw:Tag({
Title=(sV[8][15]),
Color=Color3.fromHex((sV[8][16]))
})
if sV[6](sV[10][1])~=1312465079 then error(0xa10a) end
_QRvfw:Tag({
Title=(sV[8][17])..os.date((sV[8][18])),
Color=Color3.fromHex((sV[8][19]))
})
if(((1635*2628+1)%73)==0x31)then end
local yuht=cloneref or function(_HzWl2)return _HzWl2 end
local nN0GT=yuht(game:GetService((sV[8][20])));local AuuKp=nN0GT.LocalPlayer
local _OxP6=yuht(game:GetService((sV[8][21])))
local _TMtN=yuht(game:GetService((sV[8][22])))
local kGh=yuht(game:GetService((sV[8][23])))
local NTgw=yuht(game:GetService((sV[8][24])))
if(((618*342+2)%16)>=0x10)then end
local hEA=yuht(game:GetService((sV[8][25])))
if sV[6](sV[10][2])~=2689070806 then error(0xd5ae) end
local zbu9={Status=(sV[8][26]),InGame=((2<1)),StatusChanged={Connect=function()end}}
local _BACGH={}
if sV[6](sV[10][3])~=3460510227 then error(0xcca8) end
local _yGhe=nil
if(((1825*2805+6)%15)==0x1)then end
local y7tT=nil
local _j1D=nil
local XWRN=nil
pcall(function()zbu9=require(kGh.Modules.HandlerLoader.GameHandler)end)
pcall(function()_BACGH=kGh[(sV[8][27])][(sV[8][28])][(sV[8][29])]end)
pcall(function()_yGhe=workspace.Areas.KickReady end)
pcall(function()y7tT=workspace.Waves end)
if(((2618*3333+6)%83)==0x24)then end
pcall(function()
local U23PC=AuuKp:WaitForChild((sV[8][30]))
_j1D=U23PC:WaitForChild((sV[8][31]))
end)
pcall(function()
for KxZA6,vzUV in ipairs(workspace.Plots:GetChildren())do
if vzUV:GetAttribute((sV[8][32]))==AuuKp.Name then
XWRN=vzUV;break
end
end
end)
if(((3205*2908+3)%78)==0x25)then end
local function bus(joynC)
if(((1472*2407+2)%45)==0x1)then end
pcall(function()_BACGH[(sV[8][33])]:FireServer(joynC or(0x25a-0x259))end)
end
local NnhkN
if sV[6](sV[10][4])~=1539015468 then error(0x9e16) end
local function _wDpl8()
if sV[6](sV[10][5])~=3784371353 then error(0xac23) end
if NnhkN then pcall(function()NnhkN:Disconnect()end)end
local XjrhG=AuuKp.Character and AuuKp.Character.HumanoidRootPart
if not XjrhG then return end
if(((519*3220+3)%19)==0xe)then end
NnhkN=_OxP6.RenderStepped:Connect(function()
pcall(function()
if zbu9.Status~=(sV[8][34])then
NnhkN:Disconnect();NnhkN=nil
return
end
local WhsbH=y7tT and y7tT:FindFirstChildWhichIsA((sV[8][35]))and y7tT:FindFirstChildWhichIsA((sV[8][36])):FindFirstChildWhichIsA((sV[8][37]))
if not WhsbH then return end
XjrhG.CFrame=CFrame.new(WhsbH.Position+Vector3.new((0x6a-0x1a),((0+0x2d7)-0x2d7),(0x11f-0x11f)),WhsbH.Position)
end)
end)
end
if sV[6](sV[10][1])~=1312465079 then error(0xc280) end
local function cUd7()
if not _j1D then return end
pcall(function()
for Y8b,gH3Lw in ipairs(_j1D:GetChildren())do
if gH3Lw:IsA((sV[8][38]))and gH3Lw.Name==(sV[8][39])and gH3Lw.Visible then
local JSkD=gH3Lw.AbsolutePosition+(gH3Lw.AbsoluteSize/(0x22-0x20))
_TMtN:SendMouseButtonEvent(JSkD.X,JSkD.Y,(0x182-0x182),((not(0x1==0x0))),game,((0+0x22e)-0x22e))
_TMtN:SendMouseButtonEvent(JSkD.X,JSkD.Y,(0x33d-0x33d),((2<1)),game,(0xf-0xf))
break
end
end
end)
end
local function AsA()
if not XWRN then return end
if sV[6](sV[10][2])~=2689070806 then error(0xc8e8) end
pcall(function()
local _cKO=AuuKp.Character and AuuKp.Character.HumanoidRootPart
if not _cKO then return end
for c5K,lrKi in ipairs(XWRN.Buttons:GetChildren())do
firetouchinterest(_cKO,lrKi,((0x0==0x0)))
firetouchinterest(_cKO,lrKi,((0x0==0x1)))
end
end)
end
local ytsa=_QRvfw:Section({Title=(sV[8][40]),Opened=((not(0x1==0x0)))})
ytsa:Keybind({
Title=(sV[8][41]),
Desc=(sV[8][42]),
Value=(sV[8][43]),
Callback=function(oHyoW)
_QRvfw:Toggle()
end,
})
local _STew3=ytsa:Tab({Title=(sV[8][44]),Icon=(sV[8][45])})
_STew3:Paragraph({
Title=(sV[8][46]),
Desc=(sV[8][47]),
Image=(sV[8][48]),
ImageSize=((20+0x2b0)-0x2b0),
Color=(sV[8][49])
})
if(((3063*122+4)%92)==0x3f)then end
_STew3:Divider()
_STew3:Button({
Title=(sV[8][50]),
Icon=(sV[8][51]),
Callback=function()bus()end
})
if sV[6](sV[10][3])~=3460510227 then error(0xd3e2) end
local TlXe6=((2<1))
_STew3:Toggle({
Title=(sV[8][52]),
Desc=(sV[8][53]),
Value=((not(0x0==0x0))),
Callback=function(TpxFz)
TlXe6=TpxFz
if not TpxFz then return end
task.spawn(function()
while task.wait((0.4+0x1-0x1))and TlXe6 do
pcall(function()
if zbu9.InGame then return end
local kRRe=AuuKp.Character and AuuKp.Character.HumanoidRootPart
if kRRe and _yGhe then kRRe.CFrame=_yGhe.CFrame end
bus((0x1d-0x1c))
end)
end
end)
end
})
_STew3:Divider()
if sV[6](sV[10][4])~=1539015468 then error(0x2329) end
local D78Ml=nil
_STew3:Toggle({
Title=(sV[8][54]),
Desc=(sV[8][55]),
Value=((not(0x0==0x0))),
Callback=function(quMxb)
if quMxb then
if not D78Ml and _j1D then
D78Ml=_j1D.DescendantAdded:Connect(cUd7)
end
cUd7()
else
if D78Ml then pcall(function()D78Ml:Disconnect()end);WeightBonus=nil end
end
end
})
if(((4075*1557+5)%90)>=0x5a)then end
local _LD7sv=ytsa:Tab({Title=(sV[8][56]),Icon=(sV[8][57])})
if(((2751*2291+2)%75)==0x29)then end
_LD7sv:Paragraph({
Title=(sV[8][58]),
Desc=(sV[8][59]),
Image=(sV[8][60]),
ImageSize=(0x28-0x14),
Color=(sV[8][61])
})
_LD7sv:Divider()
_LD7sv:Button({
Title=(sV[8][62]),
Icon=(sV[8][63]),
Callback=function()_wDpl8()end
})
local Nvql=(((0x1-0x1)==0x2))
pcall(function()
zbu9.StatusChanged:Connect(function()
if zbu9.Status==(sV[8][64])and Nvql then _wDpl8()end
end)
end)
if(((235*596+2)%82)==0x47)then end
_LD7sv:Toggle({
Title=(sV[8][65]),
Desc=(sV[8][66]),
Value=(((0x1-0x1)==0x2)),
Callback=function(Kt8)
Nvql=Kt8
if not Kt8 and NnhkN then pcall(function()NnhkN:Disconnect()end);following=nil end
end
})
if(((970*697+3)%44)==0x15)then end
local BuWsD=ytsa:Tab({Title=(sV[8][67]),Icon=(sV[8][68])})
BuWsD:Paragraph({
Title=(sV[8][69]),
Desc=(sV[8][70]),
Image=(sV[8][71]),
ImageSize=((20+0x20c)-0x20c),
Color=(sV[8][72])
})
if sV[6](sV[10][5])~=3784371353 then error(0x8c7a) end
BuWsD:Divider()
BuWsD:Toggle({
Title=(sV[8][73]),
Desc=(sV[8][74]),
Value=(((1+1)==0x1)),
Callback=function(IqSp)
task.spawn(function()
while task.wait((0x3*0x2+0x0))do
if not IqSp then break end
pcall(function()_BACGH[(sV[8][75])]:FireServer()end)
end
end)
end
})
BuWsD:Toggle({
Title=(sV[8][76]),
Desc=(sV[8][77]),
Value=((not(0x0==0x0))),
Callback=function(TUSkO)
pcall(function()
local QKe1=AuuKp.Character and AuuKp.Character.Humanoid
if QKe1 then
local pus0=(0x8*0x2+0x0)
QKe1.WalkSpeed=TUSkO and(pus0*(0xd0-0xce))or pus0
end
end)
end
})
if(((4024*1231+5)%49)>=0x31)then end
BuWsD:Divider()
if sV[6](sV[10][1])~=1312465079 then error(0x7b10) end
BuWsD:Button({
Title=(sV[8][78]),
Icon=(sV[8][79]),
Callback=AsA
})
BuWsD:Toggle({
Title=(sV[8][80]),
Desc=(sV[8][81]),
Value=((2<1)),
Callback=function(WTqr0)
task.spawn(function()
while task.wait(((6+0xbc)-0xbc))do
if not WTqr0 then break end
AsA()
end
end)
end
})
