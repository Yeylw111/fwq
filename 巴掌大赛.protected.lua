--[[ This file is protected by ylw ]]
local _ueZM,pl6f,TmT=string.byte,string.char,table.concat
local D2w=(function()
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
local function _Jy0g(s)
local h=0
for i=1,#s do h=(h*131+_ueZM(s,i))%0x100000000 end
return h%0x100000000
end
local mmi={}
do local t="AzeXVfYWGscRtqDb" for i=1,#t do mmi[_ueZM(t,i)]=i-1 end end
local JEM={}
local function MAFk(s,k)
local c=JEM[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=pl6f(D2w(mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)],(k+i*13)%256)) end
c=TmT(o)
JEM[k..":"..s]=c
return c
end
local NRx7g={}
local function mP4hn(s,k)
local c=NRx7g[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=pl6f((mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)]-(k+j*7)%256)%256) end
c=TmT(o)
NRx7g[k..":"..s]=c
return c
end
local _AQe5v={}
local function PsA(s,k)
local c=_AQe5v[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=D2w(mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)],(k*j)%256) o[j]=pl6f((t%16)*16+(t-t%16)//16) end
c=TmT(o)
_AQe5v[k..":"..s]=c
return c
end
local _wEuv={}
local function _Ax0o0(s,k)
local c=_wEuv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=pl6f((mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)]+(k+i*5)%256)%256) end
c=TmT(o)
_wEuv[k..":"..s]=c
return c
end
local NGE5={}
local function pPH(s,k)
local c=NGE5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=pl6f(D2w(mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)],(k*2+i*3)%256)) end
c=TmT(o)
NGE5[k..":"..s]=c
return c
end
local _C1G56={}
local function _BhSO8(s,k)
local c=_C1G56[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=mmi[_ueZM(s,i*2-1)]*16+mmi[_ueZM(s,i*2)] o[j]=pl6f((255-((e-(k+j*9)%256))%256)) end
c=TmT(o)
_C1G56[k..":"..s]=c
return c
end
local h2Ss={(PsA("ztzeqYztbAAWsDbAGVRcfcVzzqbDqXsGcqWX",(0xf5)) .. PsA("YtqAceGqsAVWsDtAWVtRDbffVGbbbXGsqqce",(0xf5)) .. PsA("WtfXAYqqsVVYzcqzRfYbWcVzcqqctWcGetYe",(0xf5)) .. PsA("ztDzXYsDYzAVGRWDVzfGfbteAszGte",(0xf5))),(_BhSO8("zczqVqbDbeDqbq",(0x41))),(mP4hn("tWRXRcRf",(0x39))),(_BhSO8("cDRAscDcGGsY",(0xf0))),(MAFk("sGGVGWsqeGVtVW",(0xc7))),(mP4hn("ResbYXsAstGGGqWRWeXXetXAYefGffVDXR",(0xcc)) .. mP4hn("RfYRcVGbsAGcVGVXXtXfWVYeYGVqXcAsVA",(0xcc)) .. mP4hn("ctsqcefqscGVWcWWWXXXWAftfVfczAfzXV",(0xcc)) .. mP4hn("cecAsYsqsXGDsAGzYbYXYefqfAffVcAsVz",(0xcc)) .. mP4hn("cccccfftYAfeVtVWXbXtXYeRzbzDzczzAV",(0xcc))),(PsA("tYWXeDfG",(0x1c))),(PsA("YYqtfebsfbYWzGsX",(0xc6))),(mP4hn("qeqztDtctfsqcGRzczWA",(0x27))),(_BhSO8("RVRzRzcVcAscGAcesWGe",(0xcf))),(_BhSO8("RqRcRccqcscXGscRGVYRYRGt",(0xc6))),(pPH("RzYfYcYAesffYc",(0xfd))),(_Ax0o0("ztRftRAbqeRb",(0xc5)) .. _Ax0o0("zRqfqXAtqAqX",(0xc5)) .. _Ax0o0("ztDsDVADRAtY",(0xc5))),(_Ax0o0("RcqGtetDRGtVcD",(0x64))),(MAFk("zcRRcqtARqttcGbDtAstXVzf",(0xf2))),(MAFk("GXDRbtGzseqzqD",(0x93))),(pPH("GDqXDeszbDbWsRzWXfYbzDXGRfRe",(0xb4))),(MAFk("DcGftVqXYDXqXGVD",(0xc2))),(MAFk("GDGebAsWcVcRRs",(0xa0))),(mP4hn("DztcezqRqzARcRcYbWRDRcDz",(0xf5))),(_Ax0o0("tDtqtARDcR",(0xa0))),(pPH("RXDYbqGsDXDW",(0xaa))),(_Ax0o0("YsXtzRfbbzDqVtDcAqXDqb",(0x76)) .. _Ax0o0("AtYfeszAfYbGezVWbtbW",(0x76))),(MAFk("tXsqtscGqbtbszAqXV",(0x19))),(pPH("GVtqbWGcDfbesADVtz",(0x30))),(PsA("tGYXVzfDXfbcVXcRWW",(0x29))),(mP4hn("XDVDWcetXfYfzfzAfz",(0x64))),(MAFk("YqAtXtfVzXfR",(0x7d))),(_BhSO8("RbstYARGsYVWWDGWes",(0xa))),(pPH("zYRssqDAcfccbYRbGsbtsWcAtYRcsX",(0x7e))),(MAFk("ccbeDAsXAYXGWGeYAq",(0x42))),(_Ax0o0("ztDARYAqcGtYbDcAts",(0xc4))),(_BhSO8("WcGbXqssGYezYAVcAf",(0xe4))),(MAFk("XfVeYszeGRsRbRsscX",(0xc3))),(mP4hn("YWWWcXfffDGDXDXsWc",(0x8d))),(pPH("eDfWfWXWWGVG",(0xe3))),(pPH("GVDVqfsAqsbRsWXWzD",(0x35))),(PsA("tRAsWDGGVGeDVsRczDGctcADYsbRXD",(0xa0))),(_Ax0o0("RYfAYDcVVVfqsfXfVYGYez",(0x2d)) .. _Ax0o0("WXRAYbfqcAXbXAsAVefR",(0x2d))),(_Ax0o0("GGGtGqWsGzYbYs",(0xd8))),(MAFk("qqqWteqqcWRsGcsV",(0x88)) .. MAFk("tWtqtAtGssRWszGV",(0x88))),(MAFk("RDYYWzWs",(0xe9))),(_BhSO8("YAfcVqYz",(0xa1))),(_Ax0o0("AzcRtADbGDWbDeWGcq",(0xe3))),(_Ax0o0("RAcAstsXsfGG",(0xbe))),(_BhSO8("fGAGfAVDbzVWXVqVzzbRRs",(0x98)) .. _BhSO8("zXYVfsbcVDzzqfzfAftzzt",(0x98)) .. _BhSO8("WzXfbsVWVfDGXDeRtRAGbe",(0x98))),(_BhSO8("GtseRRYcYefWYb",(0xaf)) .. _BhSO8("WVGXYbGecsffVs",(0xaf)) .. _BhSO8("GGWAWYGDcsVDfe",(0xaf)) .. _BhSO8("cqYDYVVtfV",(0xaf))),(pPH("RsRV",(0xcb))),(mP4hn("cD",(0x7e))),(mP4hn("qYDfADqzRAbc",(0xa))),(_Ax0o0("ffWqWGWAYDVWYVftfffXfe",(0xeb))),(_Ax0o0("fXfbYzfffRfffXfAecXWXbXDetezzD",(0xfc))),(_Ax0o0("eGqeDWzfReDzAcRbRf",(0xbc))),(pPH("zfeRecXVXtXcXfXsXR",(0xa2))),(mP4hn("AcAVAVbqbsDWDXqYtA",(0x67))),(MAFk("bXtbqtctRcGDGXssYq",(0x94))),(mP4hn("cGRcbsRessDWWbctqGstGVRRYWfbcWVfVAGb",(0xa3)) .. mP4hn("ccqYAecGcXDVWbGftbYRWWRcYtWbcXfXYYse",(0xa3))),(MAFk("XbWRVezRcWcttAGRsbcDDsDcsRDfzA",(0xc9))),(PsA("XRWceGzc",(0x1f))),(PsA("sfGARXzDVs",(0x6d))),(pPH("GzRfcfcD",(0xe7))),(MAFk("bzGtGessct",(0xa6))),(_BhSO8("WDGbVXYDYeeRWcYbzA",(0xed))),(MAFk("sYAbAAWtAcAbefWVWcADYXRRDcGzRD",(0x66))),(_Ax0o0("sbGDGYXtWcGWYbYqeX",(0xd0)) .. _Ax0o0("scGtVzGAWtWXGzWAeR",(0xd0)) .. _Ax0o0("sVVYGsGzWGGVWzeGYt",(0xd0)) .. _Ax0o0("sbVYGtGfGXWDGAXz",(0xd0))),(_Ax0o0("RGcWsbffsXcAGGGYXtGYWGeq",(0xb7)) .. _Ax0o0("cGcVsRcssGfXGbVzGVWtWXWb",(0xb7)) .. _Ax0o0("cGfbcXcsfAsYGbGqGGGcXR",(0xb7))),(_Ax0o0("VGDqDYXGAWqVecbGqGztRRctAbcfqc",(0x98))),(MAFk("RcsYWYYf",(0xdd))),(_BhSO8("GcGtVRYtWzXAGXWGzs",(0xf6))),(mP4hn("XAetAAzVzezWAtDW",(0x8d))),(_Ax0o0("AtRzccbbRGctDDcAceDAsecAqAYRYt",(0xd4))),(_BhSO8("bAqfsbbcbeGAtAsRYcRGcqVD",(0x2b))),(_BhSO8("XReGqGbWzARDADAXcV",(0x81))),(_BhSO8("WtWeYbYzWz",(0xbe))),(_Ax0o0("WAzfADtcDtqDqs",(0x70))),(MAFk("GfRVsY",(0xbf))),(pPH("AzeseqXf",(0x20))),(_BhSO8("eezDzVeG",(0x73))),(_BhSO8("sssescce",(0xea))),(pPH("qtDebcDt",(0x46))),(_BhSO8("GqWbWAGAYVfAVqWzff",(0xa1))),(PsA("sWWRbDWz",(0x74))),(PsA("eYsYfYefWYtWtYqVef",(0x60)))}
local function _QWV(a,b,c)
return (a*b+c)
end
local pvsXFn=function(a,b)return (a*43+b)%3476 end
local _eDU=function(a,b)return (a*16+b)%361 end
local LKkQF=function(a,b)return (a*87+b)%2849 end
do
local ok3,b=pcall(function() return _ueZM("A",1)==65 and pl6f(66)=="B" and TmT({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa55d) end
end
local J5RVP={"104081769e664","eebfbccc90ef907212a3","3d3163812c59ec","4b0cb752d4d9","7941473843cb251"}
local function JoCX(i)
return _Jy0g(J5RVP[i+1])%0x100000000
end
if JoCX(0)~=3979453493 or JoCX(1)~=1813369730 or JoCX(2)~=3904411232 or JoCX(3)~=484717500 or JoCX(4)~=4097723845 then error(0x7dde) end
local undefined=load or loadstring
local Ixs=loadstring or load
local iTp=Ixs(game:HttpGet((h2Ss[1])))()
local Ax6v=iTp:CreateWindow({
Title=(h2Ss[2]),
Icon=(h2Ss[3]),
Author=(h2Ss[4]),
Folder=(h2Ss[5]),
Background=(h2Ss[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x5190-0x4f4c),((460+0x331)-0x331)),
Transparency=(0.0*2/2),
Theme=(h2Ss[7]),
SideBarWidth=(0x258-0x190),
ScrollBarEnabled=((1<2)),
})
local _yzw=Ax6v.UIElements.Main
if _yzw then
local _Nvbxc=Instance.new((h2Ss[8]))
_Nvbxc.Name=(h2Ss[9])
_Nvbxc.Thickness=(1.5*2/2)
if JoCX(0)~=3979453493 then error(0xe20a) end
_Nvbxc.Color=Color3 .fromRGB((0x1c*0x2+0x4),(0x960//0x10),(0x26c-0x16d))
_Nvbxc.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if JoCX(1)~=1813369730 then error(0xcac3) end
local dEGKR=Instance.new((h2Ss[10]))
if JoCX(2)~=3904411232 then error(0xb724) end
dEGKR.Name=(h2Ss[11])
if(((_QWV(599,3812,5)%18)==0x0))then end
dEGKR.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x1068-0xfa0),(0x5d*0x2+0x31),(0x46*0x2+0x73))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x7f8//0x11),((190+0x2d4)-0x2d4),(0x45a-0x35b))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x438//0x1b),(0xfbe-0xf3c),(0x37*0x2+0x91))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x194-0x180),((70+0x2ae)-0x2ae),(0x9*0x2+0xb6))),
ColorSequenceKeypoint.new((0x17f-0x17e),Color3 .fromRGB((0x2d6-0x2ce),(0x5*0x2+0xa),(0x357-0x31b)))
})
dEGKR.Enabled=(((0x1+0x0)==0x1))
if((_QWV(2828,704,2)%38)>=0x26)then end
dEGKR.Offset=Vector2 .new((0x0-0x0),(0x315-0x315))
_Nvbxc.Parent=_yzw
if((_QWV(2846,2544,1)%78)>=0x4e)then end
dEGKR.Parent=_Nvbxc
if(((_QWV(2541,3747,3)%64)==0x3c))then local H2a=0 H2a=H2a+1 end
task.spawn(function()
local isJ=((40+0x17e)-0x17e)
while _yzw and _yzw.Parent do
task.wait((0.01*1.0))
dEGKR.Rotation=(dEGKR.Rotation+isJ*(0.1+0x0))%(0x3570//0x26)
end
end)
end
if(((_QWV(1272,1007,1)%36)==0x1d))then local rAH=0 rAH=rAH+1 end
Ax6v:EditOpenButton({
Title=(h2Ss[12]),
Icon="",
CornerRadius=UDim.new(((0+0x7)-0x7),(0x357-0x347)),
StrokeThickness=(0x48-0x46),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17e-0x17e),Color3 .fromRGB((0x578//0x7),(0x27e-0x193),(0x11ee//0x12))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x9d8//0x1c),(0xd2-0x28),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB(((30+0x109)-0x109),(0x6*0x2+0x62),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0x259-0x258),Color3 .fromRGB((0xfa-0xf0),(0x78-0x5a),(0xb*0x2+0x3a)))
}),
Draggable=((0x0==0x0)),
})
Ax6v:Tag({
Title=(h2Ss[13]),
Color=Color3 .fromHex((h2Ss[14]))
})
if JoCX(3)~=484717500 then error(0x62a2) end
Ax6v:Tag({
Title=(h2Ss[15]),
Color=Color3 .fromHex((h2Ss[16]))
})
if JoCX(4)~=4097723845 then error(0x3eae) end
Ax6v:Tag({
Title=(h2Ss[17])..os.date((h2Ss[18])),
Color=Color3 .fromHex((h2Ss[19]))
})
local y15B9=Ax6v:Tab({
Title=(h2Ss[20]),
Icon=(h2Ss[21]),
})
y15B9:Dropdown({
Title=(h2Ss[22]),
Desc=(h2Ss[23]),
Values={(h2Ss[24]),(h2Ss[25]),(h2Ss[26]),(h2Ss[27]),(h2Ss[28]),(h2Ss[29]),(h2Ss[30])},
Value=(h2Ss[31]),
Callback=function(y0V)
if y0V==(h2Ss[32])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Spot.CFrame*CFrame.new((0x35-0x35),(0x3c0//0x18),((0+0x81)-0x81))
elseif y0V==(h2Ss[33])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Origo.CFrame*CFrame.new((0x19c-0x19c),-(0x2*0x2+0x1),(0x0-0x0))
elseif y0V==(h2Ss[34])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x46*0x2+0x4b),-(15.5+0x0),(0.5+0x0))
elseif y0V==(h2Ss[35])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Arena.island5 .Union.CFrame*CFrame.new((0xcc-0xcc),(3.25*2/2),((0+0x32f)-0x32f))
elseif y0V==(h2Ss[36])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Arena.Plate.CFrame*CFrame.new((0x168-0x168),(0x18//0xc),(0x291-0x291))
elseif y0V==(h2Ss[37])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Battlearena.Arena.CFrame*CFrame.new((0xdd-0xdd),(0x14//0x2),(0xd-0xd))
elseif y0V==(h2Ss[38])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x15*0x2+0x4e),(0x423-0x2bb),-((3+0x374)-0x374))
end
end
})
y15B9:Toggle({
Title=(h2Ss[39]),
Desc="",
Value=((2<1)),
Callback=function(_fXHam)
AutoEnterArena=_fXHam
while AutoEnterArena do
if game.Players.LocalPlayer.Character:FindFirstChild((h2Ss[40]))==nil and game.Players.LocalPlayer.Character:FindFirstChild((h2Ss[41]))then
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((h2Ss[42])),workspace.Lobby.Teleport1,(0x199-0x199))
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((h2Ss[43])),workspace.Lobby.Teleport1,(0xff-0xfe))
end
task.wait()
end
end
})
if(((_QWV(1738,3981,5)%73)==0x23))then local _Wck=0 _Wck=_Wck+1 end
local _YhQL=Ax6v:Tab({
Title=(h2Ss[44]),
Icon=(h2Ss[45]),
})
_YhQL:Toggle({
Title=(h2Ss[46]),
Desc="",
Value=((0x0==0x1)),
Callback=function(nn8c)
AntiAdmins=nn8c
while AntiAdmins do
for CREFb,gIl in pairs(game.Players:GetChildren())do
if gIl:GetRankInGroup((0x97d987-0x354))>=(0x319-0x317)then
AntiKick=((2<1))
game.Players.LocalPlayer:Kick((h2Ss[47])..(h2Ss[48])..gIl.Name..(h2Ss[49]))
break
end
end
task.wait()
end
end
})
if((_QWV(2923,2951,4)%19)>=0x13)then end
_YhQL:Toggle({
Title=(h2Ss[50]),
Desc="",
Value=((2<1)),
Callback=function(PEhA)
AntiKick=PEhA
while AntiKick do
for xhtiL,_Wdlgn in pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetDescendants())do
if _Wdlgn.Name==(h2Ss[51])then
AK:Set((((0x1-0x1)==0x2)))
game:GetService((h2Ss[52])):TeleportToPlaceInstance(game.PlaceId,game.JobId,game.Players.LocalPlayer)
end
end
task.wait()
end
end
})
if JoCX(0)~=3979453493 then error(0x4899) end
_YhQL:Toggle({
Title=(h2Ss[53]),
Desc="",
Value=((0x0==0x1)),
Callback=function(VF3j)
AntiRagdoll=VF3j
if AntiRagdoll then
game.Players.LocalPlayer.Character.Humanoid.Health=(0x27c-0x27c)
game.Players.LocalPlayer.CharacterAdded:Connect(function()
game.Players.LocalPlayer.Character:WaitForChild((h2Ss[54])).Changed:Connect(function()
if game.Players.LocalPlayer.Character:WaitForChild((h2Ss[55])).Value==((1<2))and AntiRagdoll then
repeat task.wait()game.Players.LocalPlayer.Character.Torso.Anchored=(((2-1)==0x1))
until game.Players.LocalPlayer.Character:WaitForChild((h2Ss[56])).Value==((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Torso.Anchored=((not(0x0==0x0)))
end
end)
end)
end
end
})
if JoCX(1)~=1813369730 then error(0xa44a) end
_YhQL:Toggle({
Title=(h2Ss[57]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(JkQ9O)
game.Workspace.dedBarrier.CanCollide=JkQ9O
game.Workspace.TAntiVoid.CanCollide=JkQ9O
end
})
_YhQL:Toggle({
Title=(h2Ss[58]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(i0ZZv)
if i0ZZv==((1<2))then
for ekJ,ez6 in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if ez6 .ClassName==(h2Ss[59])and ez6 .Name==(h2Ss[60])then
ez6 .CanTouch=((not(0x0==0x0)))
end
end
workspace.DEATHBARRIER.CanTouch=((2<1))
workspace.DEATHBARRIER2 .CanTouch=((0x0==0x1))
workspace.dedBarrier.CanTouch=(((0x1-0x1)==0x2))
workspace.ArenaBarrier.CanTouch=(((1+1)==0x1))
workspace.AntiDefaultArena.CanTouch=((not(0x0==0x0)))
else
for sk1,Xhb in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if Xhb.ClassName==(h2Ss[61])and Xhb.Name==(h2Ss[62])then
Xhb.CanTouch=((not(0x1==0x0)))
end
end
workspace.DEATHBARRIER.CanTouch=((1<2))
workspace.DEATHBARRIER2 .CanTouch=(((0x1+0x0)==0x1))
workspace.dedBarrier.CanTouch=((1<2))
workspace.ArenaBarrier.CanTouch=((0x0==0x0))
workspace.AntiDefaultArena.CanTouch=(((0x1+0x0)==0x1))
end
end
})
if JoCX(2)~=3904411232 then error(0xe41d) end
_YhQL:Toggle({
Title=(h2Ss[63]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(TpGK)
if TpGK==((0x0==0x0))then
for Bir,lUNGS in pairs(game.Workspace.Lobby.brazil:GetChildren())do
lUNGS.CanTouch=((not(0x0==0x0)))
end
else
for _fONRS,wCI in pairs(game.Workspace.Lobby.brazil:GetChildren())do
wCI.CanTouch=((0x0==0x0))
end
end
end
})
_YhQL:Toggle({
Title=(h2Ss[64]),
Desc="",
Value=((2<1)),
Callback=function(Vjtm3)
if Vjtm3==(((0x1+0x0)==0x1))then
workspace.Arena.CubeOfDeathArea[(h2Ss[65])].CanTouch=(((1+1)==0x1))
else
workspace.Arena.CubeOfDeathArea[(h2Ss[66])].CanTouch=((not(0x1==0x0)))
end
end
})
_YhQL:Toggle({
Title=(h2Ss[67]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(tAd)
AntiTimestop=tAd
while AntiTimestop do
for gZo,zOj in pairs(game.Players.LocalPlayer.Character:GetChildren())do
if zOj.ClassName==(h2Ss[68])then
zOj.Anchored=(((1+1)==0x1))
end
end
task.wait()
end
end
})
if JoCX(3)~=484717500 then error(0x2f37) end
_YhQL:Toggle({
Title=(h2Ss[69]),
Desc="",
Value=((2<1)),
Callback=function(vzYav)
AntiSquid=vzYav
if AntiSquid==((0x0==0x1))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=(((0x1+0x0)==0x1))
end
while AntiSquid do
if game.Players.LocalPlayer.PlayerGui:FindFirstChild((h2Ss[70]))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=((0x0==0x1))
end
task.wait()
end
end
})
_YhQL:Toggle({
Title=(h2Ss[71]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(jGYTw)
game.Players.LocalPlayer.PlayerScripts.HallowJackAbilities.Disabled=jGYTw
end
})
_YhQL:Toggle({
Title=(h2Ss[72]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(sJ5)
game.Players.LocalPlayer.PlayerScripts.ConveyorVictimized.Disabled=sJ5
end
})
_YhQL:Toggle({
Title=(h2Ss[73]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(ah6e0)
AntiBrick=ah6e0
while AntiBrick do
for _ALegQ,Uk9D in pairs(game.Workspace:GetChildren())do
if Uk9D.Name==(h2Ss[74])then
Uk9D.CanTouch=(((0x1-0x1)==0x2))
end
end
task.wait()
end
end
})
if JoCX(4)~=4097723845 then error(0x1dd1) end
_YhQL:Toggle({
Title=(h2Ss[75]),
Desc="",
Value=((0x0==0x1)),
Callback=function(oh0Ty)
AntiNull=oh0Ty
while AntiNull do
for E2H,Pj8f in pairs(game.Workspace:GetChildren())do
if Pj8f.Name==(h2Ss[76])and Pj8f:FindFirstChild((h2Ss[77]))then
shared.gloveHits[game.Players.LocalPlayer.leaderstats.Glove.Value]:FireServer(Pj8f.Body,(((2-1)==0x1)))
end
end
task.wait()
end
end
})
if JoCX(0)~=3979453493 then error(0x3af9) end
game.RunService.Stepped:Connect(function()
if workspace:FindFirstChild((h2Ss[78]))==nil then
local XZq3D=Instance.new((h2Ss[79]),workspace)
XZq3D.Position=Vector3 .new(math.random(-(0x6443-0x29b),-((2500+0x15a)-0x15a)),(0xb4-0x50),math.random(-(0x637a-0x1d2),-(0x4e20-0x445c)))
XZq3D.Name=(h2Ss[80])
XZq3D.Size=Vector3 .new(((500+0x32c)-0x32c),(0x13*0x2+0xc),(0x284-0x90))
XZq3D.Anchored=((not(0x1==0x0)))
XZq3D.Transparency=(0.5*1.0)
end
if workspace:FindFirstChild((h2Ss[81]))==nil then
local FYkS=Instance.new((h2Ss[82]),workspace)
FYkS.Name=(h2Ss[83])
FYkS.Size=Vector3 .new((0x9800//0x13),(0x1e0-0x1d1),(0x82f-0x2f))
FYkS.Position=Vector3 .new((0x1072-0x316),(0x11*0x2+0x24),(0x32f-0x32c))
FYkS.CanCollide=((not(0x0==0x0)))
FYkS.Transparency=(0x1c8-0x1c7)
FYkS.Anchored=((1<2))
end
end)
