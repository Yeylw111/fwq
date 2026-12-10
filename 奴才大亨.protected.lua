--[[ This file is protected by ylw ]]
local ZV4={}
ZV4[1],ZV4[2],ZV4[3]=string.byte,string.char,table.concat
ZV4[4]=(function()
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
ZV4[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ZV4[1](s,i))%0x100000000 end
return h%0x100000000
end
ZV4[5]={}
do local t="VWGfeYqbADzRtscX" for i=1,#t do ZV4[5][ZV4[1](t,i)]=i-1 end end
ZV4[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ZV4[2](ZV4[4](ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ZV4[2]((ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ZV4[4](ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)],(k*j)%256) o[j]=ZV4[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ZV4[2]((ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ZV4[2](ZV4[4](ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ZV4[5][ZV4[1](s,i*2-1)]*16+ZV4[5][ZV4[1](s,i*2)] o[j]=ZV4[2]((255-((e-(k+j*9)%256))%256)) end
end
return ZV4[3](o)
end
ZV4[8]={((ZV4[7]("fYWcVfXecGzeAeDbRbRfzAtGDcqXqbeAYAYA",(0x50),1)) .. (ZV4[7]("GAWDWGXqXGXWtYttzVRtzRtGDzqDbcVXbeYX",(0x50),1)) .. (ZV4[7]("GeVqVVRYzVzXAeDYczzVRzAzAzGDbReYetYc",(0x50),1)) .. (ZV4[7]("GceYWzcYXAXVAesYzeRRRWtGAsbcqb",(0x50),1))),((ZV4[7]("cqcDWDtzRcRDtD",(0xd),6))),((ZV4[7]("ctcXXzsV",(0xcb),5))),((ZV4[7]("VDVRXYeYcfXW",(0x4b),6))),((ZV4[7]("bRqAGAqbqfYAfA",(0xe5),2))),((ZV4[7]("RXzeDWqVDbDGbXefbVbtqAqsYRYGWfVtWVeGfAfYGcWR",(0xac),2)) .. (ZV4[7]("zRzbqbzeDVAAAceeAYqAbGGAqWetesebVYVVXDXGfWWX",(0xac),2)) .. (ZV4[7]("zbzczeDXzWDGAVbebfqcqWqqYRWzYGeqfbftXbfeWcWe",(0xac),2)) .. (ZV4[7]("DADADfezeceVfzfYGsGzGeWDVsVtVAXXXGWDWb",(0xac),2))),((ZV4[7]("bbqbqXAf",(0xbf),6))),((ZV4[7]("qXYcqfbXbAbVqbYt",(0xe1),4))),((ZV4[7]("esfcfWGYWzfGWbXcXcWX",(0x59),6))),((ZV4[7]("YAYDYeqebAbAbqebeRYt",(0x85),5))),((ZV4[7]("GfWbGADsscffDYeRDzVcGVYb",(0x73),3))),((ZV4[7]("qWYYYzYVWDqYYz",(0x95),5))),((ZV4[7]("RqbYRYtbYt",(0x3a),6)) .. (ZV4[7]("AWRqRVqqzV",(0x3a),6)) .. (ZV4[7]("zczYqcDYDe",(0x3a),6)) .. (ZV4[7]("zRRsYR",(0x3a),6))),((ZV4[7]("eqGcYcGAeefGeG",(0x31),5))),((ZV4[7]("czRbzWXcDGDfteAVAVtcDbDA",(0x6),5))),((ZV4[7]("zYDczszqDXDAqc",(0x44),2))),((ZV4[7]("sGzXGteVcYVXGYtsWsWARfXttDDA",(0x75),6))),((ZV4[7]("fbeqVWWtGRbceYVD",(0x5),1))),((ZV4[7]("YAeqRqtbtGtXtX",(0x3c),5))),((ZV4[7]("sDtftDARXftV",(0x2f),1))),((ZV4[7]("tWzRRGzAzDDc",(0x24),2))),((ZV4[7]("XqAVzGXGDDRW",(0x7),5)) .. (ZV4[7]("XezADbXXDADf",(0x7),5)) .. (ZV4[7]("XqRcAVXXDGAf",(0x7),5))),((ZV4[7]("GefqGXGRfGVtWtWAWVWD",(0x29),4))),((ZV4[7]("XbcGscsqRzsetWRDReDq",(0x3d),2))),((ZV4[7]("WtWeVVVsccXGtX",(0x78),2))),((ZV4[7]("cbtssYcszeRqRWzfzcRY",(0xd9),5))),((ZV4[7]("XGcRcetttVRXzXzDRA",(0x7),6))),((ZV4[7]("zsRWDzzXAXDWbeqtqYqYqX",(0xbd),6))),((ZV4[7]("XVcccscYsWsqsbzf",(0x54),2)) .. (ZV4[7]("VVXbsXtbcesAsWzs",(0x54),2))),((ZV4[7]("DbDtDsqD",(0x1a),2)) .. (ZV4[7]("DzDADbAX",(0x1a),2)) .. (ZV4[7]("zzDcDbbf",(0x1a),2)) .. (ZV4[7]("zzzWADbW",(0x1a),2))),((ZV4[7]("GbGqVcGq",(0x71),6))),((ZV4[7]("fAqqqWeDeqeqeqfDfsfc",(0x4),4))),((ZV4[7]("XRtzzzzzRqAWDVbGqzbVYXYYGzGeWY",(0x9e),1))),((ZV4[7]("DbReztRVDtDRDGDADAqzAbbXbAbqbY",(0xb4),4))),((ZV4[7]("RzqAcR",(0x3f),3))),((ZV4[7]("GeVfVRWbWDVR",(0x33),5))),((ZV4[7]("DAztAVDX",(0xbe),1))),((ZV4[7]("qYeRYcYYqfYbeReA",(0x12),5))),((ZV4[7]("GcqtfRAR",(0xbe),3))),((ZV4[7]("fDfGfzeGGeVsWqGt",(0x66),6))),((ZV4[7]("YAYWYDqWefGtfYeR",(0x85),6))),((ZV4[7]("XbXqscXq",(0x41),6))),((ZV4[7]("qbqsbA",(0xbd),6))),((ZV4[7]("XXWqDXqbDXfqtcfbts",(0x88),3))),((ZV4[7]("cVtssWsszbRYztRq",(0xfd),6))),((ZV4[7]("tbXfXYXDcXtssbsttcsttG",(0xc8),5))),((ZV4[7]("sYXXXbXYcttz",(0xc8),5))),((ZV4[7]("RbzG",(0x79),1))),((ZV4[7]("ftfY",(0xfd),2))),((ZV4[7]("XbcW",(0xf2),3))),((ZV4[7]("WsWAWGVbXRWecGsccVsftcRqRqzztf",(0xb),6))),((ZV4[7]("RzsbtXsfRXRcRYRRRRAszzzGDRDDDA",(0x91),4))),((ZV4[7]("VWXqctcbcfRzstsVRcRRRVRAzAzebR",(0x24),2))),((ZV4[7]("YXeReeGWVWfXWDVt",(0x10),1))),((ZV4[7]("qbfDDVGAGWbtfeVXqfGWXbYW",(0x62),2))),((ZV4[7]("zGftYzDVfV",(0x41),4)) .. (ZV4[7]("qGDcfbfGAc",(0x41),4)) .. (ZV4[7]("eeqqDYqGYA",(0x41),4)) .. (ZV4[7]("DXbWfVDVfq",(0x41),4)) .. (ZV4[7]("qD",(0x41),4))),((ZV4[7]("ebfYWXYsfWWq",(0xd6),5)) .. (ZV4[7]("eqfYfGYVfWVX",(0xd6),5)) .. (ZV4[7]("ezVYVbYsfcVs",(0xd6),5)) .. (ZV4[7]("eqGYWA",(0xd6),5))),((ZV4[7]("RssXXWRRcRttAGcGszDDcWtb",(0xa9),5))),((ZV4[7]("zAtVsXRVtcczRDXqsf",(0x25),5)) .. (ZV4[7]("zetRsYRfXbtWRbXYcz",(0x25),5)))}
do
local ok3,b=pcall(function() return ZV4[1]("A",1)==65 and ZV4[2](66)=="B" and ZV4[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3ff4) end
end
ZV4[10]={"8ffb0a8639f338e3bcbbca2","ba21b5c238b7633a","55f90d709ab104","acd303a7ec7a971bdd","5b2e8e5cdf1d23e7d0b1e84be","07b7552ae4734"}
if ZV4[6](ZV4[10][1])~=744193948 or ZV4[6](ZV4[10][2])~=1906066433 or ZV4[6](ZV4[10][3])~=2016351319 or ZV4[6](ZV4[10][4])~=1789886337 or ZV4[6](ZV4[10][5])~=2468766294 or ZV4[6](ZV4[10][6])~=2432964562 then error(0x50d8) end
ZV4[11]=loadstring or load
local NlrU=(ZV4[11])(game:HttpGet((ZV4[8][1])))()
local _aD6o=NlrU:CreateWindow({
Title=(ZV4[8][2]),
Icon=(ZV4[8][3]),
Author=(ZV4[8][4]),
Folder=(ZV4[8][5]),
Background=(ZV4[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x1fb8-0x1d74),(0x23f0-0x2224)),
Transparency=(0.0+0x0),
Theme=(ZV4[8][7]),
SideBarWidth=(0x28*0x2+0x78),
ScrollBarEnabled=((not(0x1==0x0))),
})
local acW=_aD6o.UIElements.Main
if acW then
local wyA2a=Instance.new((ZV4[8][8]))
wyA2a.Name=(ZV4[8][9])
if ZV4[6](ZV4[10][1])~=744193948 then error(0xfc8f) end
wyA2a.Thickness=(1.5*1.0)
if ZV4[6](ZV4[10][2])~=1906066433 then error(0xa0e1) end
wyA2a.Color=Color3.fromRGB((0x348-0x30c),(0x1b4-0x11e),(0x21*0x7+0x18))
if(((379*2701+6)%47)==0x23)then end
wyA2a.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local JGc2=Instance.new((ZV4[8][10]))
if ZV4[6](ZV4[10][3])~=2016351319 then error(0x2af1) end
JGc2.Name=(ZV4[8][11])
if(((539*196+1)%57)==0x1d)then end
JGc2.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2b3-0x2b3),Color3.fromRGB((0x1f2-0x12a),((235+0xfc)-0xfc),(0x9*0x1c+0x3))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x438-0x3c0),((190+0xe2)-0xe2),(0x400-0x301))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x368)-0x368),(0xfbe-0xf3c),(0x245-0x146))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x9*0x2+0x2),(0x15*0x3+0x7),(0x1130-0x1068))),
ColorSequenceKeypoint.new((0x252-0x251),Color3.fromRGB((0x5*0x1+0x3),(0x5*0x2+0xa),(0xf*0x2+0x1e)))
})
JGc2.Enabled=((not(0x1==0x0)))
JGc2.Offset=Vector2.new((0x6e-0x6e),(0xf0-0xf0))
if ZV4[6](ZV4[10][4])~=1789886337 then error(0x9ea1) end
wyA2a.Parent=acW
JGc2.Parent=wyA2a
if(((688*1911+6)%18)>=0x12)then end
task.spawn(function()
local _VwdG6=(0x13*0x2+0x2)
while acW and acW.Parent do
task.wait((0.01+0x0))
JGc2.Rotation=(JGc2.Rotation+_VwdG6*(0.1+0x0))%(0x15*0x2+0x13e)
end
end)
end
_aD6o:EditOpenButton({
Title=(ZV4[8][12]),
Icon="",
CornerRadius=UDim.new((0x17-0x17),(0x8*0x2+0x0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x313)-0x313),Color3.fromRGB((0x11f8-0x1130),(0xcda-0xbef),(0x1ae5-0x19e6))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x5*0x12+0x0),((170+0x10f)-0x10f),(0x20*0x7+0x1f))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x1f4)-0x1f4),(0xf*0x7+0x5),(0x58*0x2+0x4f))),
ColorSequenceKeypoint.new((0x308-0x307),Color3.fromRGB((0x5*0x2+0x0),(0x6*0x2+0x12),((80+0xb2)-0xb2)))
}),
Draggable=((0x0==0x0)),
})
_aD6o:Tag({
Title=(ZV4[8][13]),
Color=Color3.fromHex((ZV4[8][14]))
})
_aD6o:Tag({
Title=(ZV4[8][15]),
Color=Color3.fromHex((ZV4[8][16]))
})
if ZV4[6](ZV4[10][5])~=2468766294 then error(0x1a7b) end
_aD6o:Tag({
Title=(ZV4[8][17])..os.date((ZV4[8][18])),
Color=Color3.fromHex((ZV4[8][19]))
})
if(((2555*2312+1)%17)>=0x11)then end
local WeHR=_aD6o:Tab({Title=(ZV4[8][20]),Icon=(ZV4[8][21])})
WeHR:Keybind({
Title=(ZV4[8][22]),
Desc=(ZV4[8][23]),
Value=(ZV4[8][24]),
Callback=function(_DYK8)
_aD6o:Toggle()
end,
})
if ZV4[6](ZV4[10][6])~=2432964562 then error(0xafb8) end
local _KyC=game:GetService((ZV4[8][25]))
if(((3854*3869+2)%81)==0x39)then end
local _Qwbw=_KyC.LocalPlayer
if ZV4[6](ZV4[10][1])~=744193948 then error(0x3be9) end
local _hvZ=game:GetService((ZV4[8][26]))
if ZV4[6](ZV4[10][2])~=1906066433 then error(0xb2b0) end
local _m5XCf=_Qwbw
if(((3384*1613+6)%66)==0x1b)then end
local vzh=game:GetService((ZV4[8][27]))
local _CRr=game:GetService((ZV4[8][28]))
if ZV4[6](ZV4[10][3])~=2016351319 then error(0x1af8) end
getgenv().settings={
auto_farm=(((0x1-0x1)==0x2)),
farm_treasures=((1<2)),
anti_afk=((not(0x1==0x0)))
}
if getgenv().settings.anti_afk then
for _FEfMa,uYc in pairs(getconnections(_m5XCf.Idled))do
uYc:Disable()
end
if(((462*1868+2)%31)==0x1d)then end
_m5XCf.Idled:Connect(function()
_CRr:Button2Down(Vector2.new((0x1ae-0x1ae),(0x1b0-0x1b0)),vzh.CurrentCamera.CFrame)
task.wait((0x5-0x4))
_CRr:Button2Up(Vector2.new((0x312-0x312),(0x0-0x0)),vzh.CurrentCamera.CFrame)
end)
end
local function _oeZH()
if(((1050*1429+1)%95)==0x49)then end
local _aPapk=_m5XCf.Character or _m5XCf.CharacterAdded:Wait()
return _aPapk:WaitForChild((ZV4[8][29]),(0x2ea-0x2e5))
end
if ZV4[6](ZV4[10][4])~=1789886337 then error(0x169c) end
local function _D5rY(_cRWZW)
if(((3546*1008+5)%45)==0xd)then end
local _Iipf1=_oeZH()
if _Iipf1 then
_Iipf1.CFrame=_cRWZW
_Iipf1.AssemblyLinearVelocity=Vector3.new(((0+0x32c)-0x32c),(0x2c7-0x2c7),(0x12e-0x12e))
_Iipf1.AssemblyAngularVelocity=Vector3.new((0x26f-0x26f),(0x2e5-0x2e5),((0+0x100)-0x100))
end
end
local nRM={
TeleportHeight=(2.5*1.0),
MaxWaitTime=(0.6+0x0),
LoopInterval=(0.3*1.0),
}
local z3csP=(((0x1-0x1)==0x2))
if(((126*559+1)%28)>=0x1c)then end
local function _QMe()
local a3Y=_m5XCf.Character or _m5XCf.CharacterAdded:Wait()
return a3Y:WaitForChild((ZV4[8][30]),(0x2*0x2+0x1))
end
local function _eGk6M(xdN)
if(((3676*1646+2)%48)>=0x30)then end
local _jPM=xdN:FindFirstChild((ZV4[8][31]))
if(((1583*3248+2)%43)>=0x2b)then end
local aboG=nil
if ZV4[6](ZV4[10][5])~=2468766294 then error(0xfb04) end
if _jPM then
local _CraN=_jPM:FindFirstChild((ZV4[8][32]))
if ZV4[6](ZV4[10][6])~=2432964562 then error(0x550e) end
if _CraN then
aboG=_CraN:FindFirstChildOfClass((ZV4[8][33]))
end
end
if not aboG then
aboG=xdN:FindFirstChildWhichIsA((ZV4[8][34]),((0x0==0x0)))
end
if ZV4[6](ZV4[10][1])~=744193948 then error(0x2787) end
return aboG
end
local function _N5zd()
if ZV4[6](ZV4[10][2])~=1906066433 then error(0x5a26) end
local _hA25=_QMe()
if(((3175*3794+2)%43)>=0x2b)then end
if not _hA25 then return end
local _cYwhw=workspace:FindFirstChild((ZV4[8][35]))
and workspace.Map.Flowers:FindFirstChild((ZV4[8][36]))
if not _cYwhw then return end
local o2rG=_cYwhw:GetChildren()
if ZV4[6](ZV4[10][3])~=2016351319 then error(0x6c95) end
table.sort(o2rG,function(ISK,qySE2)
local H5tAv=ISK:FindFirstChild((ZV4[8][37]))or ISK.PrimaryPart or ISK:FindFirstChildWhichIsA((ZV4[8][38]))
local _dUVhb=qySE2:FindFirstChild((ZV4[8][39]))or qySE2.PrimaryPart or qySE2:FindFirstChildWhichIsA((ZV4[8][40]))
if H5tAv and _dUVhb then
return(H5tAv.Position-_hA25.Position).Magnitude<(_dUVhb.Position-_hA25.Position).Magnitude
end
return(((1+1)==0x1))
end)
for _RK28,ecL in ipairs(o2rG)do
if not z3csP then break end
local P5Td=_eGk6M(ecL)
if P5Td and P5Td.Enabled and P5Td.Parent then
local rcOKn=P5Td.Parent:IsA((ZV4[8][41]))and P5Td.Parent
or ecL:FindFirstChild((ZV4[8][42]))or ecL.PrimaryPart
if rcOKn then
_hA25.CFrame=rcOKn.CFrame+Vector3.new((0x1cc-0x1cc),nRM.TeleportHeight,(0x248-0x248))
_hA25.Velocity=Vector3.new(((0+0x265)-0x265),((0+0x20d)-0x20d),(0x3d-0x3d))
if ZV4[6](ZV4[10][4])~=1789886337 then error(0x4440) end
P5Td.HoldDuration=((0+0x2a9)-0x2a9)
if ZV4[6](ZV4[10][5])~=2468766294 then error(0xd6d1) end
P5Td.MaxActivationDistance=(0x4*0x5+0x0)
if ZV4[6](ZV4[10][6])~=2432964562 then error(0x3cb0) end
task.wait((0.05+0x1-0x1))
fireproximityprompt(P5Td)
local _sO0=tick()
if ZV4[6](ZV4[10][1])~=744193948 then error(0x74e3) end
while P5Td.Parent and P5Td.Enabled and(tick()-_sO0)<nRM.MaxWaitTime do
if not z3csP then break end
if(tick()-_sO0)>(0.2*1.0)then
fireproximityprompt(P5Td)
end
_hvZ.Heartbeat:Wait()
end
end
end
end
end
if(((3129*1936+6)%37)>=0x25)then end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if z3csP then
pcall(_N5zd)
end
task.wait(nRM.LoopInterval)
end
end)
if ZV4[6](ZV4[10][2])~=1906066433 then error(0x2435) end
task.spawn(function()
while task.wait((0.5*1.0))do
if getgenv().settings.auto_farm then
pcall(function()
local I7L=vzh:FindFirstChild((ZV4[8][43]))
local PPav=I7L and I7L:FindFirstChild((ZV4[8][44]))
local MkR=I7L and I7L:FindFirstChild((ZV4[8][45]))
if not MkR then return end
local j7T=MkR:FindFirstChild((ZV4[8][46]))
local Sn1=MkR:FindFirstChild((ZV4[8][47]))
if not j7T or not j7T:FindFirstChild((ZV4[8][48]))then
_D5rY(MkR.Model:GetPivot())
task.wait((0x377-0x375))
return
end
local wAW=j7T[(ZV4[8][49])]
local _hkH=Sn1[(ZV4[8][50])]
_D5rY(wAW.CFrame)
task.wait((0.3+0x0))
fireproximityprompt(wAW:FindFirstChildOfClass((ZV4[8][51])))
task.wait((4.8*1.0))
_D5rY(_hkH.CFrame)
task.wait((0.3+0x1-0x1))
fireproximityprompt(_hkH:FindFirstChildOfClass((ZV4[8][52])))
if getgenv().settings.farm_treasures and PPav and#PPav:GetChildren()>(0x38-0x38)then
for nHKuU,xzhH in pairs(PPav:GetChildren())do
if not getgenv().settings.auto_farm then break end
local _ZVi2r=xzhH:FindFirstChildWhichIsA((ZV4[8][53]))
if xzhH:IsA((ZV4[8][54]))and _ZVi2r then
_D5rY(xzhH.CFrame*CFrame.new((0xcd-0xcd),(0x5*0x2+0x2),(0x7d-0x7d)))
task.wait((0.2+0x0))
fireproximityprompt(_ZVi2r)
task.wait((0.2+0x0))
end
end
end
end)
end
end
end)
WeHR:Toggle({
Title=(ZV4[8][55]),
Default=(((1+1)==0x1)),
Callback=function(_zFzNj)
z3csP=_zFzNj
print(_zFzNj and(ZV4[8][56])or(ZV4[8][57]))
end
})
if ZV4[6](ZV4[10][3])~=2016351319 then error(0xd0e8) end
WeHR:Toggle({
Title=(ZV4[8][58]),
Default=(((1+1)==0x1)),
Callback=function(_vpxwu)
getgenv().settings.auto_farm=_vpxwu
end
})
WeHR:Toggle({
Title=(ZV4[8][59]),
Default=((1<2)),
Callback=function(eU9E)
getgenv().settings.farm_treasures=eU9E
end
})
