--[[ This file is protected by ylw ]]
local gFi={}
gFi[1],gFi[2],gFi[3]=string.byte,string.char,table.concat
gFi[4]=(function()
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
gFi[6]=function(s)
local h=0
for i=1,#s do h=(h*131+gFi[1](s,i))%0x100000000 end
return h%0x100000000
end
gFi[5]={}
do local t="zesVqGAYfRDctWXb" for i=1,#t do gFi[5][gFi[1](t,i)]=i-1 end end
gFi[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=gFi[2](gFi[4](gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=gFi[2]((gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=gFi[4](gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)],(k*j)%256) o[j]=gFi[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=gFi[2]((gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=gFi[2](gFi[4](gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=gFi[5][gFi[1](s,i*2-1)]*16+gFi[5][gFi[1](s,i*2)] o[j]=gFi[2]((255-((e-(k+j*9)%256))%256)) end
end
return gFi[3](o)
end
gFi[8]={((gFi[7]("tzDfDtRGfDRqYfYtAYARAsRsqzqWVVAWAqGzzXzfbcbsbG",(0x55),6)) .. (gFi[7]("ceXcXqWRtXtGctAWAbGRAqAYffqeVAVRAGeAeVeVbcbfXX",(0x55),6)) .. (gFi[7]("DbDsRWWDRefWftYYDtAqAzGbqDYbVsVfVssGeRqRbtzzbf",(0x55),6))),((gFi[7]("cbRVRzRDWbGcAz",(0xf8),5))),((gFi[7]("bAXVbfWf",(0x76),1))),((gFi[7]("zAbqbDRDXttX",(0x65),2))),((gFi[7]("steRWRefeqzRXR",(0x96),2))),((gFi[7]("zWbsWbDXXGXztWRecXtDcAccDRDzAeGDGXRzfAfVYtAR",(0xfa),2)) .. (gFi[7]("bRbGcGbsWXWAWtRsWVcAtzYADbRDRcRGGVqXqYqzYbAW",(0xfa),2)) .. (gFi[7]("bGbtbsXWXbXztXtstectDbcqDRAfDzRqfGfDqGfsAtAs",(0xfa),2)) .. (gFi[7]("XAXAXeRfRtfXfffVYcYfYsAYGcGDGAqWqzAYAG",(0xfa),2))),((gFi[7]("Gfqfqqsf",(0xf),1))),((gFi[7]("RefzfGDeRDRsfRYX",(0xbf),4))),((gFi[7]("ftDYcXGfbeWfYsztGqXW",(0xc9),3))),((gFi[7]("fVYAAAAVGYqWGYsGszsG",(0xc9),2))),((gFi[7]("ceRDftRRcfYzAqAtAsAcYbAz",(0xf8),5))),((gFi[7]("YXzGbDzAGXAAGt",(0x98),3))),((gFi[7]("ssYfeXqG",(0x2b),3)) .. (gFi[7]("XAWbYtsz",(0x2b),3)) .. (gFi[7]("tYAczfGe",(0x2b),3)) .. (gFi[7]("WszDWWqG",(0x2b),3)) .. (gFi[7]("tttV",(0x2b),3))),((gFi[7]("WWbcXGbeWcXYWe",(0x41),4))),((gFi[7]("AVqfeGqRqVbRqfqVWWzAzttV",(0xa0),6))),((gFi[7]("AAzXzWzfeYAqAY",(0xa1),5))),((gFi[7]("RqDYeDbAqezYXesRtRcXeVcDWWbX",(0x12),2))),((gFi[7]("eetcttzGcAcYWtDe",(0x75),2))),((gFi[7]("WtWztYtztVcRtG",(0xe0),6))),((gFi[7]("WeYefetGGcRz",(0xf),4))),((gFi[7]("XqXVWAWqtetc",(0x8a),4))),((gFi[7]("bqXtWfXGtAtDDY",(0x50),2))),((gFi[7]("fAcXWARbRYVXeGVXtYAW",(0x48),3))),((gFi[7]("RzccRVfGffYfYqqeqD",(0xba),1))),((gFi[7]("czsqYDYWtGtfXXWVqfWtqz",(0x25),3))),((gFi[7]("XbteDtDbcGfY",(0x9a),1)) .. (gFi[7]("tXWzRVDecqRt",(0x9a),1)) .. (gFi[7]("bYWGcVcD",(0x9a),1))),((gFi[7]("fsDDRWftRqRzfGYc",(0xc1),4)) .. (gFi[7]("ftDqRbRbYAfsfXfc",(0xc1),4))),((gFi[7]("bYbAWXbA",(0x41),6))),((gFi[7]("YtYRYRAfAqAzGRVWVqGX",(0x97),6))),((gFi[7]("AAfVYcYbAcADAeAYAYVRGAqXqYqGqq",(0xe5),4))),((gFi[7]("seztXqXzttWbWAcfDzcAfeAbAzADGV",(0x64),1))),((gFi[7]("qWGVGX",(0xa3),6))),((gFi[7]("GDYGYRqGqbGG",(0x8a),5))),((gFi[7]("AAAGqWAG",(0xb0),6))),((gFi[7]("YcGWqtsYeGsRVRVD",(0x9b),5))),((gFi[7]("bVWRWbDD",(0x93),1))),((gFi[7]("zGVGeszcscXRXYWA",(0x3a),1))),((gFi[7]("GzYXGbGteAVseseR",(0x5),1))),((gFi[7]("fVDRfbRD",(0xc3),1))),((gFi[7]("bGbczA",(0x4b),6))),((gFi[7]("WqcbtGtecfRbRtDsYW",(0x22),2))),((gFi[7]("RWDzftYzRAYfYeGY",(0x1),2))),((gFi[7]("ebscVWVesYVGsbeqzAeqeD",(0x24),5))),((gFi[7]("VcXRXWXbbDXq",(0xbd),5))),((gFi[7]("qRcX",(0xad),3))),((gFi[7]("bqXW",(0xb5),2))),((gFi[7]("tqVV",(0xe8),1))),((gFi[7]("qXAcAVAYGVGsqRqbqbseVXVAsbsWst",(0xfd),4))),((gFi[7]("eYsAzXeAesXGbtWAWAXtcccRfXfzfR",(0x3a),1))),((gFi[7]("zczAzzbGXRzsWztttXtectDqDqRfce",(0xf9),6))),((gFi[7]("eszceVecbWXAXbzG",(0x3f),6))),((gFi[7]("GcVeeVGRVGADstqbqtsAGcAG",(0x58),5))),((gFi[7]("eAAWzGbXGReeXtqzbXWqsX",(0x3f),2)) .. (gFi[7]("VqzXGtbzsGqYzWzcVsbY",(0x3f),2))),((gFi[7]("tGcYRRWVcVRqWAtGtsDzte",(0x95),5)) .. (gFi[7]("RtWGfqfqWtcRftDcWsXG",(0x95),5))),((gFi[7]("AXqfRfGbsRYbVceAADsfbXGf",(0x69),2))),((gFi[7]("escfDbzqcztD",(0xce),4)) .. (gFi[7]("eVctWRzYcqRD",(0xce),4)) .. (gFi[7]("esWAtzzAczDV",(0xce),4)))}
do
local ok3,b=pcall(function() return gFi[1]("A",1)==65 and gFi[2](66)=="B" and gFi[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc3a4) end
end
gFi[10]={"59b6062f6e4a079199d82032902c","daafe4eb8855","6494f32d26051b1f97","37803df489cbe18d02f8b","ee4fbc0eb8fa2"}
if gFi[6](gFi[10][1])~=1420587666 or gFi[6](gFi[10][2])~=143243454 or gFi[6](gFi[10][3])~=2189258317 or gFi[6](gFi[10][4])~=1724447807 or gFi[6](gFi[10][5])~=305918633 then error(0x31cc) end
gFi[11]=loadstring or load
local eBR=(gFi[11])(game:HttpGet((gFi[8][1])))()
if(((2247*2226+1)%36)==0x20)then end
local _nJ6a=eBR:CreateWindow({
Title=(gFi[8][2]),
Icon=(gFi[8][3]),
Author=(gFi[8][4]),
Folder=(gFi[8][5]),
Background=(gFi[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x7c)-0x7c),((460+0x30d)-0x30d)),
Transparency=(0.0+0x0),
Theme=(gFi[8][7]),
SideBarWidth=(0x18*0x8+0x8),
ScrollBarEnabled=(((2-1)==0x1)),
})
if gFi[6](gFi[10][1])~=1420587666 then error(0x51c3) end
local _SRfM=_nJ6a.UIElements.Main
if(((3980*1662+2)%11)==0x1)then end
if _SRfM then
local _BFcu2=Instance.new((gFi[8][8]))
if(((1796*30+1)%27)>=0x1b)then end
_BFcu2.Name=(gFi[8][9])
if gFi[6](gFi[10][2])~=143243454 then error(0xe77e) end
_BFcu2.Thickness=(1.5*1.0)
_BFcu2.Color=Color3.fromRGB((0xf*0x2+0x1e),(0xd3-0x3d),(0x14*0xc+0xf))
_BFcu2.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _VN9hm=Instance.new((gFi[8][10]))
_VN9hm.Name=(gFi[8][11])
_VN9hm.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x31a-0x31a),Color3.fromRGB((0x18*0x2+0x98),(0x58*0x2+0x3b),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x1cb-0x153),(0x1c*0x6+0x16),(0x2c*0x2+0xa7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x6*0x6+0x4),(0x2e*0x2+0x26),(0x3f*0x2+0x81))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x281-0x26d),(0x762-0x71c),(0x1dd-0x115))),
ColorSequenceKeypoint.new((0x116-0x115),Color3.fromRGB((0x118-0x110),(0x2*0x2+0x10),(0x2b9-0x27d)))
})
_VN9hm.Enabled=((not(0x1==0x0)))
_VN9hm.Offset=Vector2.new((0x31-0x31),(0x2e1-0x2e1))
if gFi[6](gFi[10][3])~=2189258317 then error(0x342c) end
_BFcu2.Parent=_SRfM
if(((1762*2675+2)%87)>=0x57)then end
_VN9hm.Parent=_BFcu2
task.spawn(function()
local noF=(0x1f*0x1+0x9)
while _SRfM and _SRfM.Parent do
task.wait((0.01+0x1-0x1))
_VN9hm.Rotation=(_VN9hm.Rotation+noF*(0.1+0x1-0x1))%((360+0x37c)-0x37c)
end
end)
end
_nJ6a:EditOpenButton({
Title=(gFi[8][12]),
Icon="",
CornerRadius=UDim.new((0xd1-0xd1),(0x2*0x2+0xc)),
StrokeThickness=((2+0x226)-0x226),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x9)-0x9),Color3.fromRGB((0x898-0x7d0),((235+0x2a3)-0x2a3),(0x12*0x2+0xdb))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x115)-0x115),(0x1a*0x6+0xe),((255+0x16a)-0x16a))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x2b1)-0x2b1),(0x6e0-0x672),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0x7-0x6),Color3.fromRGB((0x2*0x2+0x6),((30+0x2d3)-0x2d3),(0x15*0x2+0x26)))
}),
Draggable=((not(0x1==0x0))),
})
_nJ6a:Tag({
Title=(gFi[8][13]),
Color=Color3.fromHex((gFi[8][14]))
})
if(((114*1409+6)%24)>=0x18)then end
_nJ6a:Tag({
Title=(gFi[8][15]),
Color=Color3.fromHex((gFi[8][16]))
})
if gFi[6](gFi[10][4])~=1724447807 then error(0xa3de) end
_nJ6a:Tag({
Title=(gFi[8][17])..os.date((gFi[8][18])),
Color=Color3.fromHex((gFi[8][19]))
})
local IvHg=_nJ6a:Tab({Title=(gFi[8][20]),Icon=(gFi[8][21])})
local z4Rg=game:GetService((gFi[8][22]))
if gFi[6](gFi[10][5])~=305918633 then error(0x5334) end
local NPl=z4Rg.LocalPlayer
local ic2=game:GetService((gFi[8][23]))
local _fZ0cf=NPl
local teV=game:GetService((gFi[8][24]))
if(((1409*517+1)%33)>=0x21)then end
local KIy=game:GetService((gFi[8][25]))
getgenv().settings={
auto_farm=((0x0==0x1)),
farm_treasures=((not(0x1==0x0))),
anti_afk=((not(0x1==0x0)))
}
if getgenv().settings.anti_afk then
for w8IQI,z421 in pairs(getconnections(_fZ0cf.Idled))do
z421:Disable()
end
if gFi[6](gFi[10][1])~=1420587666 then error(0xeace) end
_fZ0cf.Idled:Connect(function()
KIy:Button2Down(Vector2.new((0x15d-0x15d),(0xfd-0xfd)),teV.CurrentCamera.CFrame)
task.wait(((1+0x19c)-0x19c))
KIy:Button2Up(Vector2.new((0x2f3-0x2f3),(0x215-0x215)),teV.CurrentCamera.CFrame)
end)
end
local function hjhw()
local dGpnC=_fZ0cf.Character or _fZ0cf.CharacterAdded:Wait()
if(((3714*1578+1)%77)>=0x4d)then end
return dGpnC:WaitForChild((gFi[8][26]),(0x3*0x1+0x2))
end
local function _Vib5(_htc)
local _DQJp=hjhw()
if _DQJp then
_DQJp.CFrame=_htc
if gFi[6](gFi[10][2])~=143243454 then error(0xe114) end
_DQJp.AssemblyLinearVelocity=Vector3.new((0x1db-0x1db),(0x1f9-0x1f9),((0+0x6d)-0x6d))
if(((1120*3412+4)%33)==0x13)then end
_DQJp.AssemblyAngularVelocity=Vector3.new((0x26a-0x26a),((0+0xbf)-0xbf),(0x0-0x0))
end
end
local NVUl={
TeleportHeight=(2.5*1.0),
MaxWaitTime=(0.6+0x0),
LoopInterval=(0.3+0x1-0x1),
}
local _blA=(((1+1)==0x1))
if gFi[6](gFi[10][3])~=2189258317 then error(0xf2c9) end
local function ad2()
local cb9=_fZ0cf.Character or _fZ0cf.CharacterAdded:Wait()
if gFi[6](gFi[10][4])~=1724447807 then error(0xb799) end
return cb9:WaitForChild((gFi[8][27]),(0x87-0x82))
end
local function SzbC(_hgnJ9)
local h5Vj=_hgnJ9:FindFirstChild((gFi[8][28]))
if gFi[6](gFi[10][5])~=305918633 then error(0x2c4a) end
local oYg=nil
if(((2090*3120+4)%23)>=0x17)then end
if h5Vj then
local xTl=h5Vj:FindFirstChild((gFi[8][29]))
if xTl then
oYg=xTl:FindFirstChildOfClass((gFi[8][30]))
end
end
if gFi[6](gFi[10][1])~=1420587666 then error(0x5709) end
if not oYg then
oYg=_hgnJ9:FindFirstChildWhichIsA((gFi[8][31]),(((2-1)==0x1)))
end
if gFi[6](gFi[10][2])~=143243454 then error(0xe8f0) end
return oYg
end
local function nTAmR()
local CmLm=ad2()
if not CmLm then return end
local _oZ34O=workspace:FindFirstChild((gFi[8][32]))
and workspace.Map.Flowers:FindFirstChild((gFi[8][33]))
if(((120*2927+3)%64)>=0x40)then end
if not _oZ34O then return end
if gFi[6](gFi[10][3])~=2189258317 then error(0xd62e) end
local InMU=_oZ34O:GetChildren()
if(((36*1044+4)%19)==0xb)then end
table.sort(InMU,function(BePL,o3lC)
local C4G=BePL:FindFirstChild((gFi[8][34]))or BePL.PrimaryPart or BePL:FindFirstChildWhichIsA((gFi[8][35]))
local _iRP=o3lC:FindFirstChild((gFi[8][36]))or o3lC.PrimaryPart or o3lC:FindFirstChildWhichIsA((gFi[8][37]))
if C4G and _iRP then
return(C4G.Position-CmLm.Position).Magnitude<(_iRP.Position-CmLm.Position).Magnitude
end
return((2<1))
end)
for _tD6,SaHWd in ipairs(InMU)do
if not _blA then break end
if gFi[6](gFi[10][4])~=1724447807 then error(0x8544) end
local LBE=SzbC(SaHWd)
if LBE and LBE.Enabled and LBE.Parent then
local _QNHTC=LBE.Parent:IsA((gFi[8][38]))and LBE.Parent
or SaHWd:FindFirstChild((gFi[8][39]))or SaHWd.PrimaryPart
if(((179*3814+2)%47)==0x2e)then end
if _QNHTC then
CmLm.CFrame=_QNHTC.CFrame+Vector3.new((0xce-0xce),NVUl.TeleportHeight,((0+0x6e)-0x6e))
if(((1189*1577+4)%23)==0x11)then end
CmLm.Velocity=Vector3.new((0xe7-0xe7),((0+0x7e)-0x7e),(0x179-0x179))
if gFi[6](gFi[10][5])~=305918633 then error(0x3d9a) end
LBE.HoldDuration=(0x177-0x177)
LBE.MaxActivationDistance=(0x8*0x2+0x4)
if(((3034*2313+4)%49)==0x18)then end
task.wait((0.05+0x0))
if(((2171*656+4)%22)==0xe)then end
fireproximityprompt(LBE)
local SqnT=tick()
while LBE.Parent and LBE.Enabled and(tick()-SqnT)<NVUl.MaxWaitTime do
if not _blA then break end
if(((4017*734+5)%53)==0x18)then end
if(tick()-SqnT)>(0.2+0x1-0x1)then
fireproximityprompt(LBE)
end
if gFi[6](gFi[10][1])~=1420587666 then error(0xac1d) end
ic2.Heartbeat:Wait()
end
end
end
end
end
if(((3387*915+1)%52)>=0x34)then end
task.spawn(function()
while((0x0==0x0))do
if _blA then
pcall(nTAmR)
end
task.wait(NVUl.LoopInterval)
end
end)
if(((2988*1634+5)%81)==0x1e)then end
task.spawn(function()
while task.wait((0.5+0x1-0x1))do
if getgenv().settings.auto_farm then
pcall(function()
local _uiN=teV:FindFirstChild((gFi[8][40]))
local nuL=_uiN and _uiN:FindFirstChild((gFi[8][41]))
local _vWUU=_uiN and _uiN:FindFirstChild((gFi[8][42]))
if not _vWUU then return end
local X3Wq=_vWUU:FindFirstChild((gFi[8][43]))
local rue=_vWUU:FindFirstChild((gFi[8][44]))
if not X3Wq or not X3Wq:FindFirstChild((gFi[8][45]))then
_Vib5(_vWUU.Model:GetPivot())
task.wait((0x2*0x1+0x0))
return
end
local _JTcQ=X3Wq[(gFi[8][46])]
local KDa=rue[(gFi[8][47])]
_Vib5(_JTcQ.CFrame)
task.wait((0.3+0x0))
fireproximityprompt(_JTcQ:FindFirstChildOfClass((gFi[8][48])))
task.wait((4.8+0x0))
_Vib5(KDa.CFrame)
task.wait((0.3*1.0))
fireproximityprompt(KDa:FindFirstChildOfClass((gFi[8][49])))
if getgenv().settings.farm_treasures and nuL and#nuL:GetChildren()>(0x1a2-0x1a2)then
for _kpx,q2ni in pairs(nuL:GetChildren())do
if not getgenv().settings.auto_farm then break end
local Xl9r=q2ni:FindFirstChildWhichIsA((gFi[8][50]))
if q2ni:IsA((gFi[8][51]))and Xl9r then
_Vib5(q2ni.CFrame*CFrame.new((0x0-0x0),((12+0x1a6)-0x1a6),(0x0-0x0)))
task.wait((0.2+0x0))
fireproximityprompt(Xl9r)
task.wait((0.2+0x0))
end
end
end
end)
end
end
end)
if gFi[6](gFi[10][2])~=143243454 then error(0x4226) end
IvHg:Toggle({
Title=(gFi[8][52]),
Default=((not(0x0==0x0))),
Callback=function(_qPULm)
_blA=_qPULm
print(_qPULm and(gFi[8][53])or(gFi[8][54]))
end
})
if(((2721*95+5)%60)>=0x3c)then end
IvHg:Toggle({
Title=(gFi[8][55]),
Default=((2<1)),
Callback=function(y9aV7)
getgenv().settings.auto_farm=y9aV7
end
})
if gFi[6](gFi[10][3])~=2189258317 then error(0x1e3f) end
IvHg:Toggle({
Title=(gFi[8][56]),
Default=(((2-1)==0x1)),
Callback=function(_WlKYy)
getgenv().settings.farm_treasures=_WlKYy
end
})
