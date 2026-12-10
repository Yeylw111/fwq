--[[ This file is protected by ylw ]]
local Sgh={}
Sgh[1],Sgh[2],Sgh[3]=string.byte,string.char,table.concat
Sgh[4]=(function()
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
Sgh[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Sgh[1](s,i))%0x100000000 end
return h%0x100000000
end
Sgh[5]={}
do local t="AczbsRYqWeVfXDGt" for i=1,#t do Sgh[5][Sgh[1](t,i)]=i-1 end end
Sgh[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Sgh[2](Sgh[4](Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Sgh[2]((Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Sgh[4](Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)],(k*j)%256) o[j]=Sgh[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Sgh[2]((Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Sgh[2](Sgh[4](Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Sgh[5][Sgh[1](s,i*2-1)]*16+Sgh[5][Sgh[1](s,i*2)] o[j]=Sgh[2]((255-((e-(k+j*9)%256))%256)) end
end
return Sgh[3](o)
end
Sgh[8]={((Sgh[7]("tVtcfctbDYGAeYWtebXRfffWfceG",(0x2f),2)) .. (Sgh[7]("ttGttqGVGsDcDeXRXXXqVDfeVRVV",(0x2f),2)) .. (Sgh[7]("XzfffstbGcGqXXfeWWftfVVqYfVV",(0x2f),2)) .. (Sgh[7]("XAtDGqDDDVDYeYDbftfqfDqbYVYR",(0x2f),2)) .. (Sgh[7]("tGtftAVbDXDAXcXYWcfeVDeGVb",(0x2f),2))),((Sgh[7]("tGczccAefGtzte",(0x49),4))),((Sgh[7]("eAWceVqG",(0xd8),1))),((Sgh[7]("sGRAbVWVzWbY",(0x90),6))),((Sgh[7]("fGeVYRqtAYYVzR",(0xe5),1))),((Sgh[7]("cAtcGYGtDtWbGetXWqWsWGYtYcsbAARWzqbWsDbYcetA",(0x6b),1)) .. (Sgh[7]("cstzVbVGeDeYVXfVWcWzDRqRqRRYAcsezDbbccsAcsGX",(0x6b),1)) .. (Sgh[7]("ceGcGcfAXcDWVtfDXtWseqYYqbssqcRtzqzzAXAbcbGW",(0x6b),1)) .. (Sgh[7]("cXDVVbVWeRWttYGYDeDRXGbzzqcbcqcRbWbfAR",(0x6b),1))),((Sgh[7]("XzfzfVXG",(0xa),6))),((Sgh[7]("DcDAXDXeXseXWfeA",(0x34),2))),((Sgh[7]("YVRebqzVAtcDAsGXtftW",(0x1b),1))),((Sgh[7]("DVDRGGXsVzfsfsWteeqA",(0x82),1))),((Sgh[7]("ctcXcXAtAfARGfADGYXDXDGG",(0x28),6))),((Sgh[7]("VYfVfefcYYeVVc",(0xa1),4))),((Sgh[7]("ssbVqszVbcYzcztAsf",(0x5e),2)) .. (Sgh[7]("sYzsqYsAbeYAzecVsV",(0x5e),2))),((Sgh[7]("feDqXcXDfqXbVD",(0x65),4))),((Sgh[7]("cWttszAqDebAXGDGcefeXXAR",(0x17),2))),((Sgh[7]("ztzYAqtGtRGXAY",(0x21),6))),((Sgh[7]("zftGXtcXfffVAGfVDsAzVfXbsszR",(0xb5),4))),((Sgh[7]("XRtfGVVcGAXteVXR",(0xe2),6))),((Sgh[7]("WVWYqtqYYbRDsc",(0x17),2))),((Sgh[7]("GqDYDXfeVYfsfV",(0x5a),5))),((Sgh[7]("VeXqffefVWfAVteDezWt",(0xa4),4))),((Sgh[7]("GeAqtAGfGtXtDXGsGbDcXYXb",(0x66),4))),((Sgh[7]("VszbAftqzcDG",(0x8b),3)) .. (Sgh[7]("YRGcceGYscWX",(0x8b),3)) .. (Sgh[7]("qVeqWAGX",(0x8b),3))),((Sgh[7]("AXAGtcGeGzGzGX",(0x3a),6)) .. (Sgh[7]("cqzztzGWGsDDte",(0x3a),6)) .. (Sgh[7]("tstWGDGVDs",(0x3a),6))),((Sgh[7]("VcYRqDqYsG",(0xe6),1)) .. (Sgh[7]("eAYcqeqtsb",(0xe6),1)) .. (Sgh[7]("VAqsYzYWsY",(0xe6),1)) .. (Sgh[7]("esYR",(0xe6),1))),((Sgh[7]("tAcWAftVAztGtbGe",(0x53),4))),((Sgh[7]("zDRRsWbqbtbf",(0x16),4)) .. (Sgh[7]("sGsszDsRsAsA",(0x16),4)) .. (Sgh[7]("bRscsDsV",(0x16),4))),((Sgh[7]("tYGVzsfVYAYcXGqqAVRbXWVq",(0xd9),3))),((Sgh[7]("qqqARGRe",(0xf8),4))),((Sgh[7]("tzWXVGtYVRfRXzeYVD",(0x89),5)) .. (Sgh[7]("tAeDVWteWffbXzVRWG",(0x89),5))),((Sgh[7]("AtAeAsAGcDbtAqcfcbAX",(0xad),5))),((Sgh[7]("bXscbRzDbeAtczAVttAD",(0x57),6))),((Sgh[7]("sfbXWDbDzeqfbRAGYRzszsRc",(0x62),2))),((Sgh[7]("DqtWXADqDGfVVY",(0x7a),1))),((Sgh[7]("GeezVtDXqGWYXVYRYsfDRtqf",(0xf8),4))),((Sgh[7]("XVtWDsDG",(0x7f),1))),((Sgh[7]("WRVeVRVWVVVA",(0xe0),5))),((Sgh[7]("zYctARcqAeAVGAGVtb",(0x36),5))),((Sgh[7]("VzWAXXVe",(0xed),3))),((Sgh[7]("DWGDtbXRDc",(0xca),5))),((Sgh[7]("XGDGXRVDftfefDeeYeYqqV",(0x90),1))),((Sgh[7]("WtbsXDszeVccDebDGsDDWsqVYbWWzz",(0x27),3))),((Sgh[7]("GYfcftVRWbeVYDYRYqqfsVzVbtztcW",(0xa9),1))),((Sgh[7]("ActttqGbtX",(0x41),6))),((Sgh[7]("DYtAtDGVDADXGWGR",(0x67),4))),((Sgh[7]("cWADAfceGR",(0x48),1))),((Sgh[7]("zAAGAtGXXYXzXzXe",(0x55),1))),((Sgh[7]("sDsWszbqzfssczAGcAAbtGGYGYDVtb",(0x3b),6))),((Sgh[7]("GbDRXDDcVW",(0x54),2))),((Sgh[7]("qtzcbAzbcezDbDzY",(0x1d),5))),((Sgh[7]("DfDeDcfDDY",(0x1b),6))),((Sgh[7]("etfbVqVX",(0x66),5))),((Sgh[7]("ctbqDRzVzRfXGVtfVcXbGDWY",(0x63),6))),((Sgh[7]("bbAWcYGffstzDVDVVYfcec",(0x53),1))),((Sgh[7]("cDtXsYcsDVbcGDXWcXDVfAAV",(0x1b),2))),((Sgh[7]("zWbRbqbzGcAtzfcbcfAXcY",(0x26),4)))}
do
local ok3,b=pcall(function() return Sgh[1]("A",1)==65 and Sgh[2](66)=="B" and Sgh[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xe903) end
end
Sgh[10]={"402d326e7df34ab","d67a8f91505f77b13e67fbf","92628e37d6448caaff8bfa40c6","2b3aa3ded730d73038e4e6"}
if Sgh[6](Sgh[10][1])~=2516069915 or Sgh[6](Sgh[10][2])~=1922236474 or Sgh[6](Sgh[10][3])~=6830447 or Sgh[6](Sgh[10][4])~=1054287402 then error(0x54d3) end
Sgh[11]=loadstring or load
local AOvcC=(Sgh[11])(game:HttpGet((Sgh[8][1])))()
if Sgh[6](Sgh[10][1])~=2516069915 then error(0xfbe0) end
local _wvv=AOvcC:CreateWindow({
Title=(Sgh[8][2]),
Icon=(Sgh[8][3]),
Author=(Sgh[8][4]),
Folder=(Sgh[8][5]),
Background=(Sgh[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset(((580+0x208)-0x208),(0x11*0x1b+0x1)),
Transparency=(0.0*1.0),
Theme=(Sgh[8][7]),
SideBarWidth=(0x21*0x6+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
local VeYi2=_wvv.UIElements.Main
if Sgh[6](Sgh[10][2])~=1922236474 then error(0x4693) end
if VeYi2 then
local _NQilt=Instance.new((Sgh[8][8]))
if Sgh[6](Sgh[10][3])~=6830447 then error(0xf0ed) end
_NQilt.Name=(Sgh[8][9])
if(((2526*2769+6)%36)==0x1f)then end
_NQilt.Thickness=(1.5*1.0)
_NQilt.Color=Color3.fromRGB((0x15*0x2+0x12),((150+0x7c)-0x7c),((255+0x282)-0x282))
_NQilt.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local t06mS=Instance.new((Sgh[8][10]))
if Sgh[6](Sgh[10][4])~=1054287402 then error(0x8c3d) end
t06mS.Name=(Sgh[8][11])
if(((838*4039+3)%72)>=0x48)then end
t06mS.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x40*0x2+0x48),(0x14*0xb+0xf),(0x127-0x28))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x4*0x2+0x70),((190+0x4c)-0x4c),(0x69*0x2+0x2d))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x24e-0x226),(0x231-0x1af),(0x2de-0x1df))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x210-0x1fc),(0x64a-0x604),(0x1d*0x6+0x1a))),
ColorSequenceKeypoint.new((0x118-0x117),Color3.fromRGB((0x2b1-0x2a9),(0x50-0x3c),(0x50-0x14)))
})
t06mS.Enabled=((not(0x1==0x0)))
t06mS.Offset=Vector2.new((0x270-0x270),((0+0x25a)-0x25a))
if(((3435*2890+1)%62)==0x1)then end
_NQilt.Parent=VeYi2
t06mS.Parent=_NQilt
if Sgh[6](Sgh[10][1])~=2516069915 then error(0x6d86) end
task.spawn(function()
local eLmq=(0x5c8-0x5a0)
while VeYi2 and VeYi2.Parent do
task.wait((0.01+0x0))
t06mS.Rotation=(t06mS.Rotation+eLmq*(0.1+0x1-0x1))%(0x245-0xdd)
end
end)
end
if(((608*376+4)%27)>=0x1b)then end
_wvv:EditOpenButton({
Title=(Sgh[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0xfb)-0xfb),(0x3*0x2+0xa)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2d0)-0x2d0),Color3.fromRGB((0x578-0x4b0),(0x19*0x9+0xa),(0x7*0x24+0x3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xb4-0x5a),((170+0x286)-0x286),(0x45f-0x360))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x203)-0x203),((110+0x1f3)-0x1f3),(0x63*0x2+0x39))),
ColorSequenceKeypoint.new((0x27-0x26),Color3.fromRGB((0x172-0x168),(0x6*0x2+0x12),(0x9b0-0x960)))
}),
Draggable=(((2-1)==0x1)),
})
_wvv:Tag({
Title=(Sgh[8][13]),
Color=Color3.fromHex((Sgh[8][14]))
})
_wvv:Tag({
Title=(Sgh[8][15]),
Color=Color3.fromHex((Sgh[8][16]))
})
if(((2288*282+6)%64)>=0x40)then end
_wvv:Tag({
Title=(Sgh[8][17])..os.date((Sgh[8][18])),
Color=Color3.fromHex((Sgh[8][19]))
})
local alw=game:GetService((Sgh[8][20]))
local Zuom=game:GetService((Sgh[8][21]))
local C1TxL=game:GetService((Sgh[8][22]))
local _FEHN=game:GetService((Sgh[8][23]))
if Sgh[6](Sgh[10][2])~=1922236474 then error(0x83b2) end
local PDD=game:GetService((Sgh[8][24]))
if(((3977*3390+1)%14)==0xd)then end
local DJQm=game:GetService((Sgh[8][25]))
local UOCfX=alw.LocalPlayer
if(((1211*2308+6)%71)==0x1f)then end
local dQz=workspace.CurrentCamera
if Sgh[6](Sgh[10][3])~=6830447 then error(0x585a) end
local _UGs,_EFYS,VAX4
function updateCharacter()
_UGs=UOCfX.Character or UOCfX.CharacterAdded:Wait()
_EFYS=_UGs:WaitForChild((Sgh[8][26]))
VAX4=_UGs:WaitForChild((Sgh[8][27]))
end
if(((929*1704+1)%56)==0xb)then end
function setupCharacter()
updateCharacter()
if(((3028*3564+1)%87)==0x28)then end
if _EFYS then
_EFYS.Died:Connect(function()
UOCfX.CharacterAdded:Wait()
setupCharacter()
end)
end
end
if Sgh[6](Sgh[10][4])~=1054287402 then error(0xd8c0) end
UOCfX.CharacterAdded:Connect(function()
setupCharacter()
end)
if Sgh[6](Sgh[10][1])~=2516069915 then error(0x5d7f) end
setupCharacter()
local cR36r=_wvv:Tab({
Title=(Sgh[8][28]),
Icon=(Sgh[8][29]),
})
cR36r:Keybind({
Title=(Sgh[8][30]),
Desc=(Sgh[8][31]),
Value=(Sgh[8][32]),
Callback=function(DqTL)
_wvv:Toggle()
end,
})
if Sgh[6](Sgh[10][2])~=1922236474 then error(0x2e1e) end
cR36r:Toggle({
Title=(Sgh[8][33]),
Desc="",
Value=((0x0==0x1)),
Callback=function(CJn2)
game:GetService((Sgh[8][34])).LocalPlayer.PlayerGui.Seed_Shop.Enabled=CJn2
end
})
if(((1926*3084+6)%68)==0x2a)then end
local nnMJE=(((1+1)==0x1))
cR36r:Toggle({
Title=(Sgh[8][35]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_WvK)
nnMJE=_WvK
if _WvK then
task.spawn(function()
while nnMJE and task.wait((0.3+0x0))do
for R0onI,DAkK in ipairs(workspace.Farm:GetChildren())do
if DAkK.Name==(Sgh[8][36])and DAkK:IsA((Sgh[8][37]))then
local MNQrF=DAkK:FindFirstChild((Sgh[8][38]))
if MNQrF then
local _l7pe=MNQrF:FindFirstChild((Sgh[8][39]))
if _l7pe then
local _bpDQ=_l7pe:FindFirstChild((Sgh[8][40]))
if _bpDQ and _bpDQ:IsA((Sgh[8][41]))and _bpDQ.Value==tostring(UOCfX.Name)then
local zmsUb=MNQrF:FindFirstChild((Sgh[8][42]))
if zmsUb then
local function _aQvJX(_EVtY)
_EVtY.HoldDuration=(0x35d-0x35d)
_EVtY.RequiresLineOfSight=((0x0==0x1))
_EVtY.MaxActivationDistance=(0x492-0x474)
fireproximityprompt(_EVtY)
end
for Qoa6S,_fJnd in ipairs(zmsUb:GetDescendants())do
if _fJnd:IsA((Sgh[8][43]))then
local _GRU=_fJnd.Parent
if _GRU:IsA((Sgh[8][44]))or _GRU:IsA((Sgh[8][45]))then
local sCy=_GRU:IsA((Sgh[8][46]))and(_GRU.PrimaryPart or _GRU:FindFirstChildWhichIsA((Sgh[8][47]))).Position or _GRU.Position
if sCy and(sCy-VAX4.Position).Magnitude<=(0x1d*0x1+0x1)then
_aQvJX(_fJnd)
end
end
end
end
zmsUb.DescendantAdded:Connect(function(O0H3)
if O0H3:IsA((Sgh[8][48]))and nnMJE then
local g5hg=O0H3.Parent
if g5hg:IsA((Sgh[8][49]))or g5hg:IsA((Sgh[8][50]))then
local Or4=g5hg:IsA((Sgh[8][51]))and(g5hg.PrimaryPart or g5hg:FindFirstChildWhichIsA((Sgh[8][52]))).Position or g5hg.Position
if Or4 and(Or4-VAX4.Position).Magnitude<=((30+0x105)-0x105)then
_aQvJX(O0H3)
end
end
end
end)
end
end
end
end
end
end
end
end)
end
end
})
local rmI=((not(0x0==0x0)))
if(((1440*2999+4)%61)>=0x3d)then end
cR36r:Toggle({
Title=(Sgh[8][53]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(rIXA)
rmI=rIXA
if rIXA then
task.spawn(function()
while rmI and task.wait()do
if not rmI then break end
local _TyD2=workspace.NPCS:FindFirstChild((Sgh[8][54]))
if VAX4 and _TyD2 and _TyD2.PrimaryPart then
local _EAL3=(VAX4.Position-_TyD2.PrimaryPart.Position).Magnitude
if _EAL3<=(0x11*0x1+0x3)then
DJQm.GameEvents.Sell_Inventory:FireServer(((not(0x1==0x0))))
end
end
end
end)
end
end
})
local HGua=((not(0x0==0x0)))
cR36r:Toggle({
Title=(Sgh[8][55]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_FuyvF)
HGua=_FuyvF
if _FuyvF then
task.spawn(function()
while HGua and task.wait((0x21b-0x216))do
if not HGua then break end
local SyB=VAX4.CFrame
if SyB then
VAX4.CFrame=workspace.NPCS[(Sgh[8][56])].PrimaryPart.CFrame
task.wait((0.5+0x1-0x1))
VAX4.CFrame=SyB
end
end
end)
end
end
})
