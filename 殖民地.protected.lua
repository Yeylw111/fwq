--[[ This file is protected by ylw ]]
local bO={}
bO[1],bO[2],bO[3]=string.byte,string.char,table.concat
bO[4]=(function()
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
bO[6]=function(s)
local h=0
for i=1,#s do h=(h*131+bO[1](s,i))%0x100000000 end
return h%0x100000000
end
bO[5]={}
do local t="WbeDstcqfARzXYGV" for i=1,#t do bO[5][bO[1](t,i)]=i-1 end end
bO[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=bO[2](bO[4](bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=bO[2]((bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=bO[4](bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)],(k*j)%256) o[j]=bO[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=bO[2]((bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=bO[2](bO[4](bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=bO[5][bO[1](s,i*2-1)]*16+bO[5][bO[1](s,i*2)] o[j]=bO[2]((255-((e-(k+j*9)%256))%256)) end
end
return bO[3](o)
end
bO[8]={((bO[7]("qWzzRsqVXAYebYeczbYRYsbRDAzeYYRetstVctRVzAbDeX",(0xaa),3)) .. (bO[7]("cbcGeWzRfYGqtAYqDWYzVscYzXqeWXccsszzzsVGzAzetX",(0xaa),3)) .. (bO[7]("WbbzztRRqfcetXqcWsRRDsGGAftcXYbczWRRYstRXADeVX",(0xaa),3))),((bO[7]("YYVbVGVXzYVAXc",(0x47),5))),((bO[7]("ffqAqetc",(0xf0),1))),((bO[7]("tqDctqAeVqbc",(0x30),3))),((bO[7]("tGszWzsRscDzbz",(0xc8),2))),((bO[7]("WVWWVtVGGfAeARGYRfztAYAGqcqeDDsAtf",(0x5a),1)) .. (bO[7]("WRtzYfGzGeXsXeVDVGGYXcAXcRqbqeWtst",(0x5a),1)) .. (bO[7]("WcWDRGVXVGXGXcGYRqzAffAeqWDVqWsztG",(0x5a),1)) .. (bO[7]("WAtzGfGDVRXVYWAYRzzDAGAfcVqVqXsGcf",(0x5a),1)) .. (bO[7]("tcsDzfzfRzAYfXVRVzGAYRXsDRDGcYsstW",(0x5a),1))),((bO[7]("qcfGARfG",(0xc9),4))),((bO[7]("DXDzDfDseVWqVcVz",(0x9f),2))),((bO[7]("eVeGezeqeeVRWtWGVGXY",(0x84),2))),((bO[7]("fRfqfqqRqcqWtcqfcYtf",(0xa5),6))),((bO[7]("zzzfzfRzRqRbfqRAfecAcAfR",(0xc4),6))),((bO[7]("szcVcsqcDDsVqX",(0x82),5))),((bO[7]("tXfceRseARfq",(0xe9),3)) .. (bO[7]("bYcqVRXbAfzq",(0xe9),3)) .. (bO[7]("GXctYRDWtAfq",(0xe9),3))),((bO[7]("zcAXRsfRAeqfAe",(0xad),6))),((bO[7]("GAzezVYWVDXbzfVcXq",(0x2),1))),((bO[7]("bqWqWfbYeGstze",(0x27),1))),((bO[7]("fzXcbzqWezeetRtGcWWRcqsADWDq",(0x61),1))),((bO[7]("zeXDzWftXGfzfXXf",(0x4a),5))),((bO[7]("qfcXcDtXtVttcb",(0x7c),6))),((bO[7]("VqzcbsXsRfVXAbRVGRzcRXYb",(0xe6),2))),((bO[7]("VVWbWeVzGf",(0x64),4))),((bO[7]("RcDfseActWeRfDteeDqcbDbGcqbeWG",(0x3e),4))),((bO[7]("bsVXWfVfVbVz",(0x5b),4))),((bO[7]("eYeWGcbYDeXGWWbRzW",(0x90),6)) .. (bO[7]("DqDDGAstWsXVeDGezW",(0x90),6))),((bO[7]("GWYRzXztfV",(0xa5),1)) .. (bO[7]("YbYGzfzXfe",(0xa5),1)) .. (bO[7]("GbXzRDRzfq",(0xa5),1)) .. (bO[7]("YtYR",(0xa5),1))),((bO[7]("RsYGXXAcWRetqVeVWDeftX",(0x3f),1)) .. (bO[7]("VYzXVsVVcteAeGsGbGcA",(0x3f),1))),((bO[7]("RVcGcsqbcGqXce",(0xfe),5))),((bO[7]("bcDbWVWbbG",(0xac),5))),((bO[7]("RezctqfzRWDXcGffbG",(0xfe),6)) .. (bO[7]("zcAftqqzqbDXqsqzeb",(0xfe),6)) .. (bO[7]("AqzYtqRqAfDXADfVbG",(0xfe),6)) .. (bO[7]("fzfWDfcsczeb",(0xfe),6))),((bO[7]("efYbAzDDcYAseX",(0x29),3))),((bO[7]("szsDDADAetezeWbXVD",(0x99),2))),((bO[7]("eYXDVRWWRzYXVYfGztXYqt",(0x52),6)) .. (bO[7]("WWebzebWXzAAXYGeqGzW",(0x52),6))),((bO[7]("GVGDfqYARGRbztXffcqccGcG",(0x80),1))),((bO[7]("eXesbWbYVGWeYV",(0x88),2))),((bO[7]("AAVAebqY",(0x64),1)) .. (bO[7]("VzYccGbW",(0x64),1)) .. (bO[7]("GRAzDWee",(0x64),1)) .. (bO[7]("AcGbDfqY",(0x64),1)) .. (bO[7]("YtXR",(0x64),1))),((bO[7]("cRqfqGqtcY",(0xe3),4)) .. (bO[7]("qzqsfecGcf",(0xe3),4)) .. (bO[7]("czfqqYqzct",(0xe3),4)) .. (bO[7]("qVqf",(0xe3),4))),((bO[7]("qcccqWsetXqq",(0xf8),1))),((bO[7]("bAqDtYbVqqRfGtfYAeGAfs",(0xf7),5)) .. (bO[7]("cGbbsGsebfRYAzGGfAfA",(0xf7),5))),((bO[7]("XGztzbzWRWzRRWRW",(0x5d),5))),((bO[7]("XccWqGzstscYRcsVcXARsqeY",(0x1d),4))),((bO[7]("AfAADfqVfWbYtecqWDDtsVGt",(0xc5),6))),((bO[7]("RDzAzsRX",(0xac),4))),((bO[7]("fqczqAcccttccc",(0xae),6))),((bO[7]("cGcetAcz",(0xb7),6))),((bO[7]("sDqVqRqqqGtRsW",(0x88),5))),((bO[7]("fVYeYbAYVqVz",(0x34),5)) .. (bO[7]("fGGcXbAbGfXW",(0x34),5)) .. (bO[7]("fGVeXbAeGWVz",(0x34),5)) .. (bO[7]("fDYWXf",(0x34),5))),((bO[7]("AVRRtffVAzDRfYqzebtGtGWc",(0xe4),6))),((bO[7]("YczcfGYVADXXRqVG",(0x97),5)) .. (bO[7]("zbYeAzAzYfYWXYRG",(0x97),5)) .. (bO[7]("AGfDYDfcAYRAXDXq",(0x97),5)) .. (bO[7]("YAfzzWYVzDVz",(0x97),5))),((bO[7]("WGbbDeAq",(0xb2),3)) .. (bO[7]("fVWWtees",(0xb2),3)) .. (bO[7]("fVeDeeGs",(0xb2),3)) .. (bO[7]("zGWWsDss",(0xb2),3)) .. (bO[7]("Gs",(0xb2),3))),((bO[7]("GffGAsXWAe",(0xf4),1)) .. (bO[7]("fqGfAzfeYe",(0xf4),1)) .. (bO[7]("ffRqVYAYAV",(0xf4),1)) .. (bO[7]("GqzDzt",(0xf4),1))),((bO[7]("GVGbYAYYzs",(0x60),2))),((bO[7]("WtDYWYWebAGqVsYWXzVzzXzV",(0x3a),1))),((bO[7]("GGYWRRzVfefeAzqtqWcctzte",(0x9f),1))),((bO[7]("VDDGzYYfXtqDGWXXff",(0xcd),3))),((bO[7]("qcAcAcbces",(0xf0),3))),((bO[7]("cRzWRcVzfVftffsVAeVAzXDb",(0x15),3))),((bO[7]("WbeDebbXWYbtWeWGVzYAWeVb",(0x3c),4))),((bO[7]("GeYsXRXeRcXqXsRRAe",(0x37),2))),((bO[7]("WbeDebbXWYbtWeWGVzYAWeVb",(0x3c),4))),((bO[7]("fWGXGWARYe",(0x33),5)) .. (bO[7]("GVfAVDXeAW",(0x33),5)) .. (bO[7]("VeYefAVeYV",(0x33),5)) .. (bO[7]("fGGtXc",(0x33),5))),((bO[7]("XtXRqDDfzD",(0x67),3))),((bO[7]("DebsGcVzXcYGYVzAzXRefqAc",(0x63),1))),((bO[7]("cDsqtqesDqWYWGWGGYYbYcYA",(0x14),1))),((bO[7]("WtWDVYVtWbYWXDXYYt",(0x21),6))),((bO[7]("cssDsztqtA",(0x13),5))),((bO[7]("RDfqAqcsqqsYsGsGeYbbbcbA",(0xd4),1))),((bO[7]("zRssfGRqGVzAcWtzRefYRsDY",(0x19),3))),((bO[7]("RfARAWffcXfYfRqWtf",(0xfd),2))),((bO[7]("DbtDtbsXDYstDeDGezWADeeb",(0xc),4))),((bO[7]("bAfXAVXs",(0xef),1)) .. (bO[7]("qeRcVGRV",(0xef),1)) .. (bO[7]("qVGXfYAq",(0xef),1)) .. (bO[7]("bszAAtXz",(0xef),1)) .. (bO[7]("qcfz",(0xef),1))),((bO[7]("zt",(0x67),4))),((bO[7]("qcVcXGeWzzzWWAXzAGVtffAGGW",(0xf3),2)) .. (bO[7]("qqXqXfbGzVXzWzYsXzVqXqfXGW",(0xf3),2))),((bO[7]("GGGWYbXAXYzfRqXz",(0xb),6))),((bO[7]("fRfffqqVczqWqbDY",(0xee),2))),((bO[7]("GzcsDfAqsVetqGsYDfcRVYbDtt",(0x68),2)) .. (bO[7]("GXDXDYADDssWfWsAsWcXDXWbtt",(0x68),2))),((bO[7]("qcAGAbfWfffsqAcV",(0xcd),4))),((bO[7]("cWffqzcRqecGcDtA",(0xe3),4)))}
do
local ok3,b=pcall(function() return bO[1]("A",1)==65 and bO[2](66)=="B" and bO[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf006) end
end
bO[10]={"16f25433ccd885aafb618","45d0ae6d9fcac495e","7f885d9b5a70","145122d0d760","6f4ec5e50423","4db4477b0664"}
if bO[6](bO[10][1])~=3869611388 or bO[6](bO[10][2])~=3533637094 or bO[6](bO[10][3])~=4131657248 or bO[6](bO[10][4])~=600256032 or bO[6](bO[10][5])~=3687102952 or bO[6](bO[10][6])~=1990724344 then error(0x71f5) end
bO[11]=loadstring or load
local _oMGUH=(bO[11])(game:HttpGet((bO[8][1])))()
if(((3206*122+2)%51)==0x26)then end
local kaPS8=_oMGUH:CreateWindow({
Title=(bO[8][2]),
Icon=(bO[8][3]),
Author=(bO[8][4]),
Folder=(bO[8][5]),
Background=(bO[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x9*0x40+0x4),((460+0x155)-0x155)),
Transparency=(0.0+0x1-0x1),
Theme=(bO[8][7]),
SideBarWidth=(0x3be-0x2f6),
ScrollBarEnabled=((0x0==0x0)),
})
local _e4PtT=kaPS8.UIElements.Main
if(((2304*1922+2)%30)>=0x1e)then end
if _e4PtT then
local giDL=Instance.new((bO[8][8]))
if(((508*4086+2)%36)==0xc)then end
giDL.Name=(bO[8][9])
if(((806*1738+1)%60)==0x5)then end
giDL.Thickness=(1.5+0x1-0x1)
if bO[6](bO[10][1])~=3869611388 then error(0x8da9) end
giDL.Color=Color3.fromRGB(((60+0xfe)-0xfe),(0x1b*0x2+0x60),((255+0x106)-0x106))
if(((3803*1223+1)%28)==0xd)then end
giDL.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((464*2762+6)%47)>=0x2f)then end
local Fz5f=Instance.new((bO[8][10]))
if bO[6](bO[10][2])~=3533637094 then error(0x866e) end
Fz5f.Name=(bO[8][11])
if(((1544*3093+3)%45)==0x19)then end
Fz5f.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1a3)-0x1a3),Color3.fromRGB((0x4*0x2+0xc0),(0x1432-0x1347),((255+0x1b7)-0x1b7))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x3d2-0x35a),((190+0x15b)-0x15b),((255+0x119)-0x119))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xc*0x2+0x10),(0xa*0xd+0x0),(0x2fd-0x1fe))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x5*0x2+0xa),((70+0x10d)-0x10d),(0x7*0x1c+0x4))),
ColorSequenceKeypoint.new((0x2cd-0x2cc),Color3.fromRGB((0x3*0x2+0x2),(0x2*0x2+0x10),(0xf*0x2+0x1e)))
})
Fz5f.Enabled=((0x0==0x0))
Fz5f.Offset=Vector2.new((0x0-0x0),((0+0x2cb)-0x2cb))
giDL.Parent=_e4PtT
if bO[6](bO[10][3])~=4131657248 then error(0xd1c4) end
Fz5f.Parent=giDL
task.spawn(function()
local yYnC=(0x78-0x50)
while _e4PtT and _e4PtT.Parent do
task.wait((0.01+0x0))
Fz5f.Rotation=(Fz5f.Rotation+yYnC*(0.1+0x0))%(0x5d*0x2+0xae)
end
end)
end
kaPS8:EditOpenButton({
Title=(bO[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x357)-0x357),((16+0x30e)-0x30e)),
StrokeThickness=(0x4c-0x4a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1bb)-0x1bb),Color3.fromRGB((0xbb8-0xaf0),(0x92e-0x843),(0x1d9-0xda))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x15f-0x105),(0xe*0x2+0x8e),(0x1f*0x2+0xc1))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x10c-0xee),(0x346-0x2d8),(0x55*0x2+0x55))),
ColorSequenceKeypoint.new(((1+0x24)-0x24),Color3.fromRGB((0x8c-0x82),((30+0x107)-0x107),(0xc30-0xbe0)))
}),
Draggable=((1<2)),
})
kaPS8:Tag({
Title=(bO[8][13]),
Color=Color3.fromHex((bO[8][14]))
})
if(((2897*2526+6)%20)>=0x14)then end
kaPS8:Tag({
Title=(bO[8][15]),
Color=Color3.fromHex((bO[8][16]))
})
kaPS8:Tag({
Title=(bO[8][17])..os.date((bO[8][18])),
Color=Color3.fromHex((bO[8][19]))
})
if bO[6](bO[10][4])~=600256032 then error(0x113d) end
local _QX5C=(0x2*0x2+0x6)
if bO[6](bO[10][5])~=3687102952 then error(0xab7f) end
local function _ikH(_INpl)
if bO[6](bO[10][6])~=1990724344 then error(0x8910) end
local YhOh={[((1+0x24b)-0x24b)]=_INpl.Humanoid,[(0x38-0x36)]=((not(0x0==0x0)))}
if bO[6](bO[10][1])~=3869611388 then error(0x7459) end
game.Players.LocalPlayer.Character.Machete.doDamage:FireServer(unpack(YhOh))
end
local c3YF7=kaPS8:Tab({Title=(bO[8][20]),Icon=(bO[8][21])})
local _uFzpK=kaPS8:Tab({Title=(bO[8][22]),Icon=(bO[8][23])})
if bO[6](bO[10][2])~=3533637094 then error(0xf1d1) end
local _eDM={}
local _t7v={}
if(((1762*540+5)%14)==0xa)then end
c3YF7:Toggle({
Title=(bO[8][24]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(rW169)
_eDM.SkipDay=rW169
spawn(function()
while _eDM.SkipDay do
task.wait()
pcall(function()
game:GetService((bO[8][25])).Events.SkipDay:FireServer()
end)
end
end)
end
})
if(((120*3010+5)%48)==0x24)then end
c3YF7:Toggle({
Title=(bO[8][26]),
Desc="",
Value=((2<1)),
Callback=function(wYQ)
_eDM.AutoMoney=wYQ
spawn(function()
while _eDM.AutoMoney do
task.wait()
pcall(function()
game:GetService((bO[8][27])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((bO[8][28]))
end)
end
end)
end
})
c3YF7:Toggle({
Title=(bO[8][29]),
Desc="",
Value=((2<1)),
Callback=function(NvoV)
_eDM.AutoSurvivors=NvoV
spawn(function()
while _eDM.AutoSurvivors do
task.wait()
pcall(function()
game:GetService((bO[8][30])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((bO[8][31]))
end)
end
end)
end
})
if bO[6](bO[10][3])~=4131657248 then error(0x14e4) end
c3YF7:Toggle({
Title=(bO[8][32]),
Desc=(bO[8][33]),
Value=((0x0==0x1)),
Callback=function(z6D7)
_eDM.AutoFire=z6D7
spawn(function()
while _eDM.AutoFire do
task.wait()
pcall(function()
game:GetService((bO[8][34])).LocalPlayer.Character.Flamethrower.Remotes.Fire:InvokeServer()
end)
end
end)
end
})
c3YF7:Toggle({
Title=(bO[8][35]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(y8nAX)
_eDM.AutoCreate=y8nAX
spawn(function()
while _eDM.AutoCreate do
task.wait()
pcall(function()
local _jaGEO=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((bO[8][36])).Events.CreateItem:FireServer((bO[8][37]),CFrame.new(_jaGEO)*CFrame.Angles(-(0x12b-0x12b),(0x9-0x9),-(0x134-0x134)),(0.5*1.0))
end)
end
end)
end
})
if bO[6](bO[10][4])~=600256032 then error(0xadca) end
c3YF7:Toggle({
Title=(bO[8][38]),
Desc="",
Value=((2<1)),
Callback=function(_Ngu)
_eDM.AutoPotup=_Ngu
spawn(function()
while _eDM.AutoPotup do
task.wait()
pcall(function()
for J7EPh,cav3O in next,workspace.Humans:GetChildren()do
if cav3O.Name==(bO[8][39])then
game.Players.LocalPlayer:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position+Vector3.new((0x293-0x293),(0x0-0x0),-(0x2*0x1+0x0)))
fireproximityprompt(cav3O.Head.popUp.ProximityPrompt)
end
end
end)
end
end)
end
})
c3YF7:Toggle({
Title=(bO[8][40]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_NMENM)
_eDM.AutoCollection=_NMENM
spawn(function()
while _eDM.AutoCollection do
task.wait()
pcall(function()
local gJx1Y=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
for crL8U,V8bL in next,workspace.Items:GetChildren()do
V8bL:PivotTo(CFrame.new(gJx1Y))
end
end)
end
end)
end
})
c3YF7:Toggle({
Title=(bO[8][41]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_vkyJ)
_eDM.AutoHit=_vkyJ
spawn(function()
while _eDM.AutoHit do
task.wait()
pcall(function()
for ex27Z,zbA in ipairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if zbA:IsA((bO[8][42]))and zbA.Name==(bO[8][43])then
zbA.Parent=game.Players.LocalPlayer.Character
wait()
zbA:Activate()
end
end
for _AZi9,MrH in ipairs(game.Players.LocalPlayer.Character:GetChildren())do
if MrH:IsA((bO[8][44]))and MrH.Name==(bO[8][45])then
MrH:Activate()
end
end
end)
end
end)
end
})
c3YF7:Button({
Title=(bO[8][46]),
Desc="",
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Base.roof.CFrame
end
})
if bO[6](bO[10][5])~=3687102952 then error(0xa2c8) end
c3YF7:Button({
Title=(bO[8][47]),
Desc=(bO[8][48]),
Callback=function()
local lGh=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((bO[8][49])).Events.PlaceBase:FireServer(lGh.X,lGh.Y,lGh.Z+(0x38e-0x348))
end
})
_uFzpK:Toggle({
Title=(bO[8][50]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(ZLdR)
_eDM.MonsterWaveESP=ZLdR
if ZLdR then
for sV2Y,_yvWT8 in ipairs(workspace.WaveZombies:GetChildren())do
if _yvWT8:IsA((bO[8][51]))and not _yvWT8:FindFirstChild((bO[8][52]))then
local _Rh3q=Instance.new((bO[8][53]))
_Rh3q.Parent=_yvWT8
_Rh3q.Adornee=_yvWT8
_Rh3q.Size=UDim2.new((0x17c-0x17c),(0x2d0-0x2bc),(0x25b-0x25b),(0x2*0x2+0x10))
_Rh3q.StudsOffset=Vector3.new((0x2a8-0x2a8),(0x3*0x1+0x0),(0xd1-0xd1))
_Rh3q.AlwaysOnTop=((1<2))
local _uWZLU=Instance.new((bO[8][54]))
_uWZLU.Parent=_Rh3q
_uWZLU.Size=UDim2.new((0x16-0x15),(0x243-0x243),(0x1da-0x1d9),((0+0x2ac)-0x2ac))
_uWZLU.BackgroundTransparency=((1+0x1ba)-0x1ba)
_uWZLU.Text=_yvWT8.Name
_uWZLU.TextColor3=Color3.new(((1+0x10f)-0x10f),(0x120-0x120),(0x0-0x0))
_uWZLU.TextStrokeTransparency=(0.5+0x1-0x1)
_uWZLU.TextScaled=((1<2))
end
end
_t7v.MonsterWaveESP=workspace.WaveZombies.ChildAdded:Connect(function(pQx)
if pQx:IsA((bO[8][55]))and _eDM.MonsterWaveESP then
task.wait()
if not pQx:FindFirstChild((bO[8][56]))then
local AYVt=Instance.new((bO[8][57]))
AYVt.Parent=pQx
AYVt.Adornee=pQx
AYVt.Size=UDim2.new((0xec-0xec),(0x7*0x2+0x6),((0+0xed)-0xed),(0x3*0x2+0xe))
AYVt.StudsOffset=Vector3.new((0x24c-0x24c),((3+0x27e)-0x27e),(0x124-0x124))
AYVt.AlwaysOnTop=((1<2))
local _uJb=Instance.new((bO[8][58]))
_uJb.Parent=AYVt
_uJb.Size=UDim2.new(((1+0x312)-0x312),((0+0x139)-0x139),((1+0x133)-0x133),(0x5e-0x5e))
_uJb.BackgroundTransparency=(0xb-0xa)
_uJb.Text=pQx.Name
_uJb.TextColor3=Color3.new((0x37c-0x37b),(0x32e-0x32e),(0x159-0x159))
_uJb.TextStrokeTransparency=(0.5*1.0)
_uJb.TextScaled=((not(0x1==0x0)))
end
end
end)
else
if _t7v.MonsterWaveESP then
_t7v.MonsterWaveESP:Disconnect()
_t7v.MonsterWaveESP=nil
end
for a7G,_PQ84C in ipairs(workspace.WaveZombies:GetChildren())do
if _PQ84C:FindFirstChild((bO[8][59]))then
_PQ84C.BillboardGui:Destroy()
end
end
end
end
})
_uFzpK:Toggle({
Title=(bO[8][60]),
Desc="",
Value=((2<1)),
Callback=function(_ublMK)
_eDM.MapMonsterESP=_ublMK
if _ublMK then
for wUg2K,gWOi in ipairs(workspace.MapZombies:GetChildren())do
if gWOi:IsA((bO[8][61]))and not gWOi:FindFirstChild((bO[8][62]))then
local _gj6=Instance.new((bO[8][63]))
_gj6.Parent=gWOi
_gj6.Adornee=gWOi
_gj6.Size=UDim2.new((0x0-0x0),(0x3*0x6+0x2),((0+0xfd)-0xfd),(0x2fd-0x2e9))
_gj6.StudsOffset=Vector3.new((0x371-0x371),(0x2a3-0x2a0),(0x6f-0x6f))
_gj6.AlwaysOnTop=((0x0==0x0))
local _rw6hU=Instance.new((bO[8][64]))
_rw6hU.Parent=_gj6
_rw6hU.Size=UDim2.new((0x26-0x25),(0x1a0-0x1a0),(0x6-0x5),((0+0x281)-0x281))
_rw6hU.BackgroundTransparency=(0xa8-0xa7)
_rw6hU.Text=gWOi.Name
_rw6hU.TextColor3=Color3.new((0xe9-0xe8),(0x37f-0x37f),(0x0-0x0))
_rw6hU.TextStrokeTransparency=(0.5*1.0)
_rw6hU.TextScaled=((not(0x1==0x0)))
end
end
_t7v.MapMonsterESP=workspace.MapZombies.ChildAdded:Connect(function(o203)
if o203:IsA((bO[8][65]))and _eDM.MapMonsterESP then
task.wait()
if not o203:FindFirstChild((bO[8][66]))then
local jh6WE=Instance.new((bO[8][67]))
jh6WE.Parent=o203
jh6WE.Adornee=o203
jh6WE.Size=UDim2.new((0x0-0x0),(0x3*0x2+0xe),(0xcf-0xcf),(0x6*0x2+0x8))
jh6WE.StudsOffset=Vector3.new((0x1d5-0x1d5),(0x35-0x32),(0x29d-0x29d))
jh6WE.AlwaysOnTop=((1<2))
local Bo77=Instance.new((bO[8][68]))
Bo77.Parent=jh6WE
Bo77.Size=UDim2.new((0x14-0x13),(0xda-0xda),(0x1b1-0x1b0),(0x0-0x0))
Bo77.BackgroundTransparency=(0x142-0x141)
Bo77.Text=o203.Name
Bo77.TextColor3=Color3.new((0x25b-0x25a),(0x2bb-0x2bb),((0+0x28d)-0x28d))
Bo77.TextStrokeTransparency=(0.5*1.0)
Bo77.TextScaled=((1<2))
end
end
end)
else
if _t7v.MapMonsterESP then
_t7v.MapMonsterESP:Disconnect()
_t7v.MapMonsterESP=nil
end
for IovL,bTc in ipairs(workspace.MapZombies:GetChildren())do
if bTc:FindFirstChild((bO[8][69]))then
bTc.BillboardGui:Destroy()
end
end
end
end
})
_uFzpK:Slider({
Title=(bO[8][70]),
Desc=(bO[8][71]),
Value={Min=(0x72-0x72),Max=((50+0x6d)-0x6d),Default=(0x7*0x1+0x3)},
Callback=function(nZ9)
_QX5C=nZ9
end
})
_uFzpK:Toggle({
Title=(bO[8][72]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_OmVa)
_eDM.KillAura=_OmVa
spawn(function()
while _eDM.KillAura do
task.wait()
pcall(function()
local WajN=game.Players.LocalPlayer.Character
if WajN then
for PvymC,C8R0 in pairs(workspace.WaveZombies:GetChildren())do
if C8R0:FindFirstChild((bO[8][73]))and C8R0.Humanoid.Health>(0xd8-0xd8)then
local THBCt=(C8R0.HumanoidRootPart.Position-WajN.HumanoidRootPart.Position).Magnitude
if THBCt<_QX5C then
_ikH(C8R0)
end
end
end
for a8P,eh9 in pairs(workspace.MapZombies:GetChildren())do
if eh9:FindFirstChild((bO[8][74]))and eh9.Humanoid.Health>(0x149-0x149)then
local _YkUX=(eh9.HumanoidRootPart.Position-WajN.HumanoidRootPart.Position).Magnitude
if _YkUX<_QX5C then
_ikH(eh9)
end
end
end
end
end)
end
end)
end
})
if(((1511*1694+5)%39)>=0x27)then end
_uFzpK:Toggle({
Title=(bO[8][75]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(tq5r)
_eDM.KillAll=tq5r
spawn(function()
while _eDM.KillAll do
task.wait()
pcall(function()
for wGjrD,_Y3olK in pairs(workspace.WaveZombies:GetChildren())do
if _Y3olK:FindFirstChild((bO[8][76]))and _Y3olK.Humanoid.Health>(0x1f4-0x1f4)then
_ikH(_Y3olK)
end
end
for Home,bifg7 in pairs(workspace.MapZombies:GetChildren())do
if bifg7:FindFirstChild((bO[8][77]))and bifg7.Humanoid.Health>(0x2a5-0x2a5)then
_ikH(bifg7)
end
end
end)
end
end)
end
})
