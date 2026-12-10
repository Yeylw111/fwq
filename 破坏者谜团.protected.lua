--[[ This file is protected by ylw ]]
local kh={}
kh[1],kh[2],kh[3]=string.byte,string.char,table.concat
kh[4]=(function()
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
kh[6]=function(s)
local h=0
for i=1,#s do h=(h*131+kh[1](s,i))%0x100000000 end
return h%0x100000000
end
kh[5]={}
do local t="VWzeAcbfDXsqtGRY" for i=1,#t do kh[5][kh[1](t,i)]=i-1 end end
kh[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=kh[2](kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=kh[2]((kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k*j)%256) o[j]=kh[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=kh[2]((kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=kh[2](kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)] o[j]=kh[2]((255-((e-(k+j*9)%256))%256)) end
end
return kh[3](o)
end
kh[8]={((kh[7]("RqYzRGRARzsAXADYtGqftDfssRsqqWsVsDXVXRXfDADtfD",(0x78),4)) .. (kh[7]("YzRtRGGXGGGRXetetsteDVscstqqsXsYbAcYcsceAtAXDf",(0x78),4)) .. (kh[7]("RDRARtseGftYtbtAtRDcqRsGqVqVbtscXAXfXfczXeXzDX",(0x78),4))),((kh[7]("sfssGsDqfYfsDs",(0xce),6))),((kh[7]("GYtAsWse",(0x9d),1))),((kh[7]("RzGVGbfbtDss",(0x41),2))),((kh[7]("DqDRqRbYbecRbR",(0xb2),6))),((kh[7]("WtzeWRWcWeGctctVYeYVYbRcRGGcXtttGe",(0x47),4)) .. (kh[7]("zWGRVeVsWXVfVGtzqGqDqWRfRWGAGGXDGb",(0x47),4)) .. (kh[7]("WczbGXWfVcVWVXtVYARtReRWRqszGqtstG",(0x47),4)) .. (kh[7]("zzGRWeWzVWVzYqYVYVYbYXRqRARztYtGte",(0x47),4)) .. (kh[7]("RcRbReGqGVGVtYtXtVqtqcsYqWsWGRGftq",(0x47),4))),((kh[7]("sDsDXVbt",(0x21),2))),((kh[7]("WDWXVVzzzqeeeAVf",(0x25),5))),((kh[7]("WeVAYfRqRVYDGGtAtARc",(0x1f),6))),((kh[7]("YYbsebszARtsXfYVttfX",(0x2c),3))),((kh[7]("VzzfzqWbYeWXVeVWVWYDYtYG",(0x3b),4))),((kh[7]("cebfbbcRWeAfAR",(0xf4),4))),((kh[7]("qzfWqWtecD",(0x36),6)) .. (kh[7]("fGqzstbzXt",(0x36),6)) .. (kh[7]("sssWbsXWXV",(0x36),6)) .. (kh[7]("sfqXcf",(0x36),6))),((kh[7]("GRsbsAADezYzYX",(0xcb),3))),((kh[7]("cqcXVbAbzXRDAzeRtGWGVbqcGGRDXD",(0x77),6))),((kh[7]("tYtDGfGVtXtzXD",(0x6e),2))),((kh[7]("eRWqXDstcWfqXWeXDXDAWYbDecVA",(0xe1),6))),((kh[7]("WWAVVYVzAcVVYezG",(0xf),4))),((kh[7]("VzWtWVbXbDfcfW",(0x8f),5))),((kh[7]("AXWqfteVfYbVWADXXetqDVsWsYtttb",(0xa1),1))),((kh[7]("qtXYXb",(0xcc),1))),((kh[7]("bqWftzbzbYbG",(0x13),3)) .. (kh[7]("AXVfWzeWRGAG",(0x13),3)) .. (kh[7]("ADsfWzAVDtbG",(0x13),3))),((kh[7]("YXtfGbGtteRXGcsXscqz",(0xd4),5))),((kh[7]("bzfAbGbXfVAscscbARcf",(0xeb),4))),((kh[7]("zXWGWXWtWRVt",(0x36),5))),((kh[7]("bWbXfRYfGtsfWRWVeqce",(0x7),3))),((kh[7]("seDfXfbAffAGARARzGWWWbWX",(0xd4),1))),((kh[7]("RqYzGsRWtGGVtXqYXW",(0x48),2))),((kh[7]("DAfbbtbAADbXbbAteA",(0xd9),2))),((kh[7]("WAVtVtVRVR",(0xae),5))),((kh[7]("sbsVXtXsfV",(0x1e),2))),((kh[7]("ffbfDt",(0xcb),6))),((kh[7]("qsqYVV",(0x74),3))),((kh[7]("eGzbzRWfWqVDYYYXWf",(0x51),6))),((kh[7]("zqVcVeWRWfWfWsVtRcteYzRe",(0x33),5))),((kh[7]("RfRWGGGqqW",(0x5f),2))),((kh[7]("bsAVczzReV",(0x14),1))),((kh[7]("GbRWYX",(0x47),5))),((kh[7]("WtzqVY",(0xac),5))),((kh[7]("ctezRDeDeRttYbYcqcRDYsXD",(0x77),6))),((kh[7]("YtbfzDGfqVGYeWVsAzVYeAYX",(0x77),3))),((kh[7]("XRtDYYXzRRWGbqVYeqbeeeWq",(0xb7),5))),((kh[7]("qRfVARsYAGAsseeceYXeAGzf",(0x23),4))),((kh[7]("qVfWqzYcRDDtqRDGtbtzWfXV",(0x6e),3))),((kh[7]("tWXqRcqXtDGcXzVRVRfbzDVc",(0x1c),1))),((kh[7]("AVcRcVcXcezb",(0x98),5))),((kh[7]("qDtGYeDeGcGcDfYRYbXGRVts",(0xad),5))),((kh[7]("XqXbsVDRXcDDDWfsDVfq",(0xbf),4))),((kh[7]("zbWAezXVfYGGfsGs",(0x4e),3))),((kh[7]("WGVGezYtYDRYRGYX",(0x44),6))),((kh[7]("sRqzXDXeXfsVDcfbbXcXcDfA",(0xb5),6))),((kh[7]("DteRWtfGWqWDbGVGWGbWYfzt",(0x55),4))),((kh[7]("VGVbVDYfYD",(0x7e),2))),((kh[7]("tDeGYbeAfDRsXeWbWRWtbWez",(0x5c),3))),((kh[7]("tWRXGttq",(0x82),4)) .. (kh[7]("RfReGDtR",(0x82),4)) .. (kh[7]("tqReGRGR",(0x82),4)) .. (kh[7]("tXGcRWGR",(0x82),4))),((kh[7]("qbzRVfzt",(0xa8),3)) .. (kh[7]("RbbRsbAR",(0xa8),3)) .. (kh[7]("RfVRsbDG",(0xa8),3)) .. (kh[7]("RfGYAbsG",(0xa8),3)))}
do
local ok3,b=pcall(function() return kh[1]("A",1)==65 and kh[2](66)=="B" and kh[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa856) end
end
kh[10]={"f45970d2a5f12e378931515c","3c5e52abb12c276b98","b17a2023b9363994d70ef","326e2bd8a9e728a81ff0e95","7e378aba82d71d12265d4","3d3e05c97650491677"}
if kh[6](kh[10][1])~=1690516396 or kh[6](kh[10][2])~=2334237082 or kh[6](kh[10][3])~=2606743559 or kh[6](kh[10][4])~=2002217129 or kh[6](kh[10][5])~=323561194 or kh[6](kh[10][6])~=727921526 then error(0xe13c) end
kh[11]=loadstring or load
local XqUTh=(kh[11])(game:HttpGet((kh[8][1])))()
local hbm=XqUTh:CreateWindow({
Title=(kh[8][2]),
Icon=(kh[8][3]),
Author=(kh[8][4]),
Folder=(kh[8][5]),
Background=(kh[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x9*0x40+0x4),(0x4b7-0x2eb)),
Transparency=(0.0*1.0),
Theme=(kh[8][7]),
SideBarWidth=(0x15e0-0x1518),
ScrollBarEnabled=((0x0==0x0)),
})
local BIy=hbm.UIElements.Main
if BIy then
local EDaE=Instance.new((kh[8][8]))
EDaE.Name=(kh[8][9])
EDaE.Thickness=(1.5+0x1-0x1)
if kh[6](kh[10][1])~=1690516396 then error(0x33a1) end
EDaE.Color=Color3.fromRGB((0xf*0x4+0x0),(0x26*0x2+0x4a),((255+0xe4)-0xe4))
if kh[6](kh[10][2])~=2334237082 then error(0x9223) end
EDaE.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if kh[6](kh[10][3])~=2606743559 then error(0xee3b) end
local _f9BE=Instance.new((kh[8][10]))
_f9BE.Name=(kh[8][11])
_f9BE.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x33c)-0x33c),Color3.fromRGB((0xaf0-0xa28),(0x4b*0x2+0x55),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x22*0x3+0x12),(0x9a6-0x8e8),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x308)-0x308),(0x2e*0x2+0x26),(0x3b1-0x2b2))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x14*0x1+0x0),(0x232-0x1ec),(0x33*0x2+0x62))),
ColorSequenceKeypoint.new((0xba-0xb9),Color3.fromRGB((0x130-0x128),(0x294-0x280),(0x7*0x2+0x2e)))
})
_f9BE.Enabled=(((0x1+0x0)==0x1))
if kh[6](kh[10][4])~=2002217129 then error(0x761b) end
_f9BE.Offset=Vector2.new((0x0-0x0),((0+0x155)-0x155))
EDaE.Parent=BIy
if kh[6](kh[10][5])~=323561194 then error(0xc5fe) end
_f9BE.Parent=EDaE
task.spawn(function()
local SeMsd=(0x488-0x460)
while BIy and BIy.Parent do
task.wait((0.01+0x0))
_f9BE.Rotation=(_f9BE.Rotation+SeMsd*(0.1+0x0))%((360+0xad)-0xad)
end
end)
end
if kh[6](kh[10][6])~=727921526 then error(0xf2e2) end
hbm:EditOpenButton({
Title=(kh[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x87)-0x87)),
StrokeThickness=(0x1a-0x18),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x173-0x173),Color3.fromRGB((0x1c20-0x1b58),((235+0x150)-0x150),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x240-0x1e6),(0x2a8-0x1fe),(0x35e-0x25f))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x6*0x5+0x0),(0x6*0x2+0x62),(0x3a9-0x2aa))),
ColorSequenceKeypoint.new((0x2a5-0x2a4),Color3.fromRGB((0x5*0x2+0x0),(0x5*0x6+0x0),(0x288-0x238)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if kh[6](kh[10][1])~=1690516396 then error(0xb8d0) end
hbm:Tag({
Title=(kh[8][13]),
Color=Color3.fromHex((kh[8][14]))
})
hbm:Tag({
Title=(kh[8][15]),
Color=Color3.fromHex((kh[8][16]))
})
if(((2493*1309+2)%42)>=0x2a)then end
hbm:Tag({
Title=(kh[8][17])..os.date((kh[8][18])),
Color=Color3.fromHex((kh[8][19]))
})
if(((1273*1228+1)%70)==0x6)then end
getgenv().AllEsp=(((0x1-0x1)==0x2))
if(((3032*3317+3)%21)==0x6)then end
getgenv().SheriffEsp=(((0x1-0x1)==0x2))
getgenv().MurderEsp=((not(0x0==0x0)))
if kh[6](kh[10][2])~=2334237082 then error(0x2094) end
local _UML9w=((0x0==0x1))
local hWZd=((not(0x0==0x0)))
local T3q=hbm:Tab({
Title=(kh[8][20]),
Icon=(kh[8][21]),
})
if(((3831*1589+4)%70)==0x24)then end
T3q:Keybind({
Title=(kh[8][22]),
Desc=(kh[8][23]),
Value=(kh[8][24]),
Callback=function(wCAC)
hbm:Toggle()
end,
})
if kh[6](kh[10][3])~=2606743559 then error(0xeda4) end
local _uum=Instance.new((kh[8][25]))
_uum.Name=(kh[8][26])
if(((1290*3352+5)%21)==0x1)then end
_uum.Parent=game.CoreGui
local function sZIX(Zj8f)
local _VRI9Z=Instance.new((kh[8][27]))
if(((277*3549+5)%26)==0x16)then end
_VRI9Z.Name=Zj8f.Name..(kh[8][28])
if(((2609*3490+1)%75)==0x25)then end
_VRI9Z.AlwaysOnTop=((not(0x1==0x0)))
if kh[6](kh[10][4])~=2002217129 then error(0x8f48) end
_VRI9Z.Size=UDim2.new((0x0-0x0),(0x1f40-0x1e78),((0+0x374)-0x374),(0x5aa-0x578))
if(((2290*1585+3)%15)==0x8)then end
_VRI9Z.ExtentsOffset=Vector3.new((0x0-0x0),(0x3*0x1+0x0),(0x26a-0x26a))
if(((2097*1370+4)%63)>=0x3f)then end
_VRI9Z.Enabled=((0x0==0x1))
if kh[6](kh[10][5])~=323561194 then error(0x81f7) end
_VRI9Z.Parent=_uum
local fyYB=Instance.new((kh[8][29]))
if kh[6](kh[10][6])~=727921526 then error(0x6bc2) end
fyYB.TextSize=(0x2*0x2+0x10)
if kh[6](kh[10][1])~=1690516396 then error(0x9f3a) end
fyYB.Text=Zj8f.Name
fyYB.Font=Enum.Font.FredokaOne
fyYB.BackgroundTransparency=((1+0x108)-0x108)
fyYB.Size=UDim2.new(((1+0xc)-0xc),(0x136-0x136),(0x20-0x1f),((0+0x2e5)-0x2e5))
if(((120*3818+1)%69)>=0x45)then end
fyYB.TextStrokeTransparency=(0xc6-0xc6)
fyYB.TextStrokeColor3=Color3.new((0xd-0xd),((0+0x1eb)-0x1eb),(0x0-0x0))
fyYB.Parent=_VRI9Z
if(((1270*393+5)%14)==0xa)then end
repeat
if(((1209*2646+1)%97)>=0x61)then end
wait()
if kh[6](kh[10][2])~=2334237082 then error(0xcd9a) end
pcall(function()
_VRI9Z.Adornee=Zj8f.Character.Head
if Zj8f.Character:FindFirstChild((kh[8][30]))or Zj8f.Backpack:FindFirstChild((kh[8][31]))then
fyYB.TextColor3=Color3.new((0x7-0x6),(0x0-0x0),(0x2a3-0x2a3))
if getgenv().MurderEsp then
_VRI9Z.Enabled=(((2-1)==0x1))
end
elseif Zj8f.Character:FindFirstChild((kh[8][32]))or Zj8f.Backpack:FindFirstChild((kh[8][33]))then
fyYB.TextColor3=Color3.new((0x0-0x0),(0x9e-0x9e),(0x87-0x86))
if getgenv().SheriffEsp then
_VRI9Z.Enabled=((0x0==0x0))
end
else
fyYB.TextColor3=Color3.new(((0+0x2ad)-0x2ad),(0x31c-0x31b),((0+0x2de)-0x2de))
if getgenv().AllEsp then
_VRI9Z.Enabled=((not(0x1==0x0)))
end
end
end)
until not Zj8f.Parent
end
for xdUBY,_xl3 in pairs(game.Players:GetPlayers())do
if _xl3~=game.Players.LocalPlayer then
coroutine.wrap(sZIX)(_xl3)
end
end
game.Players.PlayerAdded:Connect(function(nmdvR)
if nmdvR~=game.Players.LocalPlayer then
coroutine.wrap(sZIX)(nmdvR)
end
end)
if(((3026*3592+5)%22)>=0x16)then end
game.Players.PlayerRemoving:Connect(function(GSd7S)
local _rYK=_uum:FindFirstChild(GSd7S.Name..(kh[8][34]))
if _rYK then
_rYK:Destroy()
end
end)
if kh[6](kh[10][3])~=2606743559 then error(0xf618) end
local function _f99w()
for _S77m,UfKQa in ipairs(_uum:GetChildren())do
if UfKQa:IsA((kh[8][35]))then
local ebm=UfKQa.Name:sub((0x2d6-0x2d5),-(0x172-0x168))
local _My2T=game.Players:FindFirstChild(ebm)
if _My2T and _My2T.Character then
local _LSF=_My2T.Character:FindFirstChild((kh[8][36]))or _My2T.Backpack:FindFirstChild((kh[8][37]))
if kh[6](kh[10][4])~=2002217129 then error(0x9137) end
local _He09=_My2T.Character:FindFirstChild((kh[8][38]))or _My2T.Backpack:FindFirstChild((kh[8][39]))
if kh[6](kh[10][5])~=323561194 then error(0x6263) end
if _LSF then
UfKQa.Enabled=getgenv().MurderEsp
elseif _He09 then
UfKQa.Enabled=getgenv().SheriffEsp
else
if(((2187*1847+5)%41)==0x23)then end
UfKQa.Enabled=getgenv().AllEsp
end
end
end
end
end
T3q:Toggle({
Title=(kh[8][40]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_kwv8t)
getgenv().AllEsp=_kwv8t
_f99w()
end
})
T3q:Toggle({
Title=(kh[8][41]),
Desc=(kh[8][42]),
Value=((not(0x0==0x0))),
Callback=function(GBas)
getgenv().SheriffEsp=GBas
_f99w()
end
})
T3q:Toggle({
Title=(kh[8][43]),
Desc=(kh[8][44]),
Value=(((1+1)==0x1)),
Callback=function(_j1o3p)
getgenv().MurderEsp=_j1o3p
_f99w()
end
})
local Ekdj=hbm:Tab({
Title=(kh[8][45]),
Icon=(kh[8][46]),
})
if(((790*4086+6)%84)==0x3b)then end
local YBy
Ekdj:Toggle({
Title=(kh[8][47]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_l3jV)
_UML9w=_l3jV
if _l3jV then
if not YBy then
YBy=hookmetamethod(game,(kh[8][48]),function(self,...)
local _HzO=getnamecallmethod()
local xeZ={...}
if not checkcaller()then
if typeof(self)==(kh[8][49])and self.Name==(kh[8][50])and _HzO==(kh[8][51])then
if _UML9w then
if murderer then
local rE3=murderer.Character.PrimaryPart
local uLl=rE3.AssemblyLinearVelocity
local _Oir39=rE3.Position
+(
uLl
*Vector3.new(Options.Prediction.Value/(0x960-0x898),(0x196-0x196),Options.Prediction.Value/(0x4f*0x2+0x2a))
)
xeZ[((2+0x1b9)-0x1b9)]=_Oir39
end
end
end
end
return YBy(self,unpack(xeZ))
end)
end
else
end
end
})
if kh[6](kh[10][6])~=727921526 then error(0x191f) end
local Xm3eU=hbm:Tab({
Title=(kh[8][52]),
Icon=(kh[8][53]),
})
if kh[6](kh[10][1])~=1690516396 then error(0x9c7c) end
Xm3eU:Toggle({
Title=(kh[8][54]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(fVS4T)
hWZd=fVS4T
end
})
if kh[6](kh[10][2])~=2334237082 then error(0x8072) end
task.spawn(function()
while((1<2))do
if hWZd then
for LmHZA,_VQGU in pairs(game.Players:GetPlayers())do
if _VQGU~=game.Players.LocalPlayer then
local kzA=_VQGU.Character and _VQGU.Character:FindFirstChild((kh[8][55]))
local cnxJ=game.Players.LocalPlayer.Character
local RPd=cnxJ and cnxJ:FindFirstChild((kh[8][56]))
if kzA and RPd and _VQGU.Character.Humanoid.Health~=(0x2c5-0x2c5)then
RPd.CFrame=kzA.CFrame
end
end
task.wait((0.2+0x1-0x1))
end
else
task.wait((0x34a-0x349))
end
end
end)
