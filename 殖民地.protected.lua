--[[ This file is protected by ylw ]]
local vw={}
vw[1],vw[2],vw[3]=string.byte,string.char,table.concat
vw[4]=(function()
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
vw[6]=function(s)
local h=0
for i=1,#s do h=(h*131+vw[1](s,i))%0x100000000 end
return h%0x100000000
end
vw[5]={}
do local t="fYAszWRVDeXbtqcG" for i=1,#t do vw[5][vw[1](t,i)]=i-1 end end
vw[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=vw[2](vw[4](vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=vw[2]((vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=vw[4](vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)],(k*j)%256) o[j]=vw[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=vw[2]((vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=vw[2](vw[4](vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=vw[5][vw[1](s,i*2-1)]*16+vw[5][vw[1](s,i*2)] o[j]=vw[2]((255-((e-(k+j*9)%256))%256)) end
end
return vw[3](o)
end
vw[8]={((vw[7]("ADseAcYVfVbbXYbzqXqzbWcYbbDfDARbRWVG",(0x33),1)) .. (vw[7]("sWscsGYWYVcccfcGtqqbbRcYbGDRebAtzeVD",(0x33),1)) .. (vw[7]("seAYAqWRzWbfXYbRDVtVXVXeXGtRecRRVYVe",(0x33),1)) .. (vw[7]("ssRAsVfRYqcGXYGRteqtXtcYXDeYDA",(0x33),1))),((vw[7]("DbVVcWDXRVXfsG",(0xfb),3))),((vw[7]("zWzcAGAW",(0x23),1))),((vw[7]("fGYYGbzbceGV",(0x51),6))),((vw[7]("DsbeDfefAszeVD",(0xc2),1))),((vw[7]("DXebDDVeRWYeYGYAAqscYfYefbcebRtRqqqAcsDfDsDXRtVXAbYRfWRcAzsAfeYXXqGqGqqceebYbWbbeeqDRt",(0xd5),1)) .. (vw[7]("DVDceDVXsezcWYWzAzVDfqYtYGctGqGXqRqfbbbVDXetRYRezWYRfsVDVDRbWqztbXbbXeeXDzGXGcXqDzef",(0xd5),1))),((vw[7]("eAeAVXWR",(0xb),2))),((vw[7]("zDsVstWDWYzezfsW",(0x8),4))),((vw[7]("RezAzzWYRzzczGAGADAs",(0x14),5))),((vw[7]("VWVAVARWRYWbzYRsWDzs",(0x90),6))),((vw[7]("AYzRzXsWYAsDAAAfAfYVYbYt",(0x1c),4))),((vw[7]("RstVRqcXsGefAV",(0xe3),3))),((vw[7]("XVzfWReX",(0x3a),4)) .. (vw[7]("VYWcetWR",(0x3a),4)) .. (vw[7]("RDXYRWRD",(0x3a),4)) .. (vw[7]("XVVzRGee",(0x3a),4)) .. (vw[7]("zGRW",(0x3a),4))),((vw[7]("fcVtVAYAWzADzc",(0x20),1))),((vw[7]("eeVctfRWVqXtWWRReV",(0xaa),2))),((vw[7]("fsGXqbqAtetfqX",(0xf5),6))),((vw[7]("sRsqzsfbzAAqteVzWtVRfRGbGVtD",(0x96),3))),((vw[7]("qRefeYtXVbVtXYRR",(0x3a),2))),((vw[7]("sRAfAtWqRzRYRW",(0x89),5))),((vw[7]("sfRYGssssGqbsRfDbqcYqbXR",(0x82),6))),((vw[7]("sqsVAcAqfz",(0x29),5))),((vw[7]("YYDWeqGVDbbGXAcbccDbGAYGVAsVse",(0xeb),1))),((vw[7]("DYeeDeeeRzVf",(0x79),5))),((vw[7]("GeGqefbXqAVR",(0x55),6)) .. (vw[7]("qVGtescGXXVD",(0x55),6)) .. (vw[7]("cVGAesqDbtVR",(0x55),6))),((vw[7]("VWzbbcXWAbWceAVeetAf",(0x5),3))),((vw[7]("bsDVetRfRYVYzVWWAGAA",(0xd4),1))),((vw[7]("sRqXVRVzcttz",(0x4a),3)) .. (vw[7]("tzDeXRcWcGtz",(0x4a),3)) .. (vw[7]("ARsDVRqRYGfz",(0x4a),3))),((vw[7]("fzYAYDfG",(0x49),4)) .. (vw[7]("YbYffeYV",(0x49),4)) .. (vw[7]("YVYYGbYV",(0x49),4)) .. (vw[7]("AYYGfefX",(0x49),4)) .. (vw[7]("YV",(0x49),4))),((vw[7]("GYYtqWsXcYzXeV",(0x19),3)) .. (vw[7]("DRtDRRzqqWzeeY",(0x19),3)) .. (vw[7]("AWstcsAGfYRtqY",(0x19),3))),((vw[7]("beqftfqsbXtAbc",(0x92),4))),((vw[7]("tRcsqqtGqc",(0x82),4))),((vw[7]("tVbbcsbsceqDeDfWsbzYAWYXAcRYWqYVWA",(0x22),1)) .. (vw[7]("bVqzteqsDRcAGYRGYGYsWzYXVGsYzGWX",(0x22),1))),((vw[7]("tYsbYzGGeDVAqG",(0xda),3))),((vw[7]("ecXWXYXfbfXXbfefeR",(0xe5),5))),((vw[7]("fVtReWGzbqeWqq",(0xf1),2)) .. (vw[7]("XtffbcezccXVeY",(0xf1),2)) .. (vw[7]("tqetGbDqtAczXf",(0xf1),2))),((vw[7]("RbDqXqfcDXsYqfDsYAYYGWeV",(0xb1),3))),((vw[7]("RfWDWtsGzcsXzq",(0x95),6))),((vw[7]("zWqGGqss",(0x9e),4)) .. (vw[7]("cVffsDqR",(0x9e),4)) .. (vw[7]("GDsqfcfD",(0x9e),4)) .. (vw[7]("zzGVfRss",(0x9e),4)) .. (vw[7]("fYft",(0x9e),4))),((vw[7]("XseYDVeR",(0x77),5)) .. (vw[7]("eDeVeRDc",(0x77),5)) .. (vw[7]("ezefXzDc",(0x77),5)) .. (vw[7]("ecDReReq",(0x77),5)) .. (vw[7]("ez",(0x77),5))),((vw[7]("cccXcfqXttes",(0x80),4))),((vw[7]("cbeVbVtGbq",(0xf6),1)) .. (vw[7]("XbGReRbYqA",(0xf6),1)) .. (vw[7]("DDDGGDesDG",(0xf6),1)) .. (vw[7]("cRbqDWtAbV",(0xf6),1)) .. (vw[7]("DR",(0xf6),1))),((vw[7]("YzYYfefDGRGcGAGf",(0x5a),4))),((vw[7]("DzGcAtVRAXfWWtWsRAfDVWVq",(0x5f),1))),((vw[7]("zGWfcGsRsVqzfeYcbXctfRet",(0x7c),6))),((vw[7]("AcYDfAbG",(0xfa),3))),((vw[7]("VsWeWcAYsRYtYz",(0x16),1))),((vw[7]("bzDAeWRb",(0xd3),1))),((vw[7]("XzbfeAeWDRDWRW",(0xe),2))),((vw[7]("YRReAXfqeYcs",(0xad),3)) .. (vw[7]("XWeDcXftqAGs",(0xad),3)) .. (vw[7]("YRYDqXftesGs",(0xad),3)) .. (vw[7]("etbYAs",(0xad),3))),((vw[7]("VzfDftWGWsWGfDVqWGcADDeY",(0x85),1))),((vw[7]("qGVAXstDReDzbzDYzsXY",(0xb3),2)) .. (vw[7]("bWqRXAestWRzWGXqRARR",(0xb3),2)) .. (vw[7]("bzDfqfRbetbcWfzDXXWX",(0xb3),2))),((vw[7]("eWXGbqbtbX",(0xe2),5)) .. (vw[7]("XzXbbebWbV",(0xe2),5)) .. (vw[7]("ezbcXAXAbA",(0xe2),5)) .. (vw[7]("XfXG",(0xe2),5))),((vw[7]("DccXcAeDqzGfeGGtqW",(0xb2),5)) .. (vw[7]("DfcstzeRtRqteGtYqY",(0xb2),5))),((vw[7]("cztstbqVqe",(0x53),5))),((vw[7]("sXRztcfVcGWeAfVbAAXqRzWq",(0x79),3))),((vw[7]("fesYfeYcYqcsGDqzqVDVbDbs",(0x3e),1))),((vw[7]("fGfqfqGRtsGqtbqsXG",(0x4e),1))),((vw[7]("ceqcqXXcbz",(0x97),1))),((vw[7]("YWYXcWGbfAcXGYqqcfqetGXY",(0x58),2))),((vw[7]("eGDsebRDVsVYzXzXAYYWAXfW",(0xd0),1))),((vw[7]("YzfRGtGzqDGeGRqttz",(0x69),2))),((vw[7]("WbVWVszczVzVzXWtWWVszAWs",(0x8b),5))),((vw[7]("fqeGXeGqbVeYcbeqXt",(0xd7),4)) .. (vw[7]("febXqDGbefbWcqDXXW",(0xd7),4))),((vw[7]("RAWzztWfAV",(0xd3),2))),((vw[7]("zWRsRYVtVYVeVDRcVbRWWfzY",(0x2),5))),((vw[7]("zcqYzfXzbVADYXbtDcsfsAVR",(0x52),3))),((vw[7]("bYXseeeYVWeResVeRY",(0x6),2))),((vw[7]("XVcAzYXtVe",(0xad),3))),((vw[7]("sDsqfDYcAWfqYzfffsGtGAtz",(0x7b),2))),((vw[7]("ceqzGeqsbttzXqbYeceWDGXq",(0xe7),6))),((vw[7]("RtAfAXAbAfYDczGRtt",(0x2b),1))),((vw[7]("zARzVRzbWRAcAGAeftsAGVcR",(0xf3),1))),((vw[7]("zqXfqWbzXezXbGzAWs",(0xd),3)) .. (vw[7]("WqtfqWVRzXbXRtXsWs",(0xd),3))),((vw[7]("GA",(0xb),6))),((vw[7]("eWYqfqVtAGYXAzzbWA",(0x66),1)) .. (vw[7]("ezfcAAbAzYsGVcARRc",(0x66),1)) .. (vw[7]("tzRVAqYVzAstzYcV",(0x66),1))),((vw[7]("ectRbeXDbfXtXYeV",(0xa5),4))),((vw[7]("XtecDGDVDbVRRWDe",(0xc9),6))),((vw[7]("tGqzeAcGteVV",(0x55),6)) .. (vw[7]("cAGcDGtVcYVD",(0x55),6)) .. (vw[7]("qWeebeczDfsW",(0x55),6)) .. (vw[7]("fAetcbtGVGXR",(0x55),6)) .. (vw[7]("sqqq",(0x55),6))),((vw[7]("fbGqcccRcXqWtzcD",(0x28),6))),((vw[7]("bsVqVDzszYWsAfsA",(0xee),1)))}
do
local ok3,b=pcall(function() return vw[1]("A",1)==65 and vw[2](66)=="B" and vw[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5fa7) end
end
vw[10]={"e600b9b9110d5083bf2c9f7e807","fdb37e4c3c464b80","b00db4dfc04d551cd98157997","3c13de81fe0ef6"}
if vw[6](vw[10][1])~=183410982 or vw[6](vw[10][2])~=2884332924 or vw[6](vw[10][3])~=692074106 or vw[6](vw[10][4])~=1735881696 then error(0x7095) end
vw[11]=loadstring or load
local HCL=(vw[11])(game:HttpGet((vw[8][1])))()
local MKE=HCL:CreateWindow({
Title=(vw[8][2]),
Icon=(vw[8][3]),
Author=(vw[8][4]),
Folder=(vw[8][5]),
Background=(vw[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xad*0x2+0xea),(0x3e*0x2+0x150)),
Transparency=(0.0+0x0),
Theme=(vw[8][7]),
SideBarWidth=(0x12*0xb+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
if vw[6](vw[10][1])~=183410982 then error(0xf81a) end
local v73=MKE.UIElements.Main
if vw[6](vw[10][2])~=2884332924 then error(0xcd70) end
if v73 then
local fR8=Instance.new((vw[8][8]))
if vw[6](vw[10][3])~=692074106 then error(0x4ff8) end
fR8.Name=(vw[8][9])
fR8.Thickness=(1.5+0x0)
fR8.Color=Color3.fromRGB((0x7*0x8+0x4),((150+0x2c9)-0x2c9),(0x1bc-0xbd))
fR8.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3902*2649+3)%91)==0x34)then end
local U5ruy=Instance.new((vw[8][10]))
if(((509*3864+5)%75)>=0x4b)then end
U5ruy.Name=(vw[8][11])
if vw[6](vw[10][4])~=1735881696 then error(0xb6d7) end
U5ruy.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x33e-0x33e),Color3.fromRGB((0x23*0x5+0x19),((235+0x35f)-0x35f),((255+0x35a)-0x35a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1b*0x4+0xc),(0xd*0xe+0x8),(0xa*0x19+0x5))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xf5-0xcd),(0x3e*0x2+0x6),((255+0x211)-0x211))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x1d9)-0x1d9),((70+0x103)-0x103),(0xc*0x10+0x8))),
ColorSequenceKeypoint.new(((1+0x282)-0x282),Color3.fromRGB((0x344-0x33c),(0x12c-0x118),(0x1e0-0x1a4)))
})
U5ruy.Enabled=((1<2))
if(((2943*897+1)%32)==0x10)then end
U5ruy.Offset=Vector2.new((0x0-0x0),((0+0xab)-0xab))
if vw[6](vw[10][1])~=183410982 then error(0xdaf9) end
fR8.Parent=v73
U5ruy.Parent=fR8
task.spawn(function()
local t5q=(0x10*0x2+0x8)
while v73 and v73.Parent do
task.wait((0.01*1.0))
U5ruy.Rotation=(U5ruy.Rotation+t5q*(0.1*1.0))%(0x14*0x12+0x0)
end
end)
end
if(((3282*3829+2)%81)>=0x51)then end
MKE:EditOpenButton({
Title=(vw[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x2d1)-0x2d1),(0x348-0x338)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x32c-0x32c),Color3.fromRGB(((200+0x26b)-0x26b),((235+0xd0)-0xd0),(0x4*0x3f+0x3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x26*0x2+0xe),(0x341-0x297),((255+0x28)-0x28))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x34f)-0x34f),(0x370-0x302),(0x33b-0x23c))),
ColorSequenceKeypoint.new((0x193-0x192),Color3.fromRGB((0x3*0x2+0x4),((30+0x92)-0x92),(0x224-0x1d4)))
}),
Draggable=((not(0x1==0x0))),
})
if vw[6](vw[10][2])~=2884332924 then error(0xbc6b) end
MKE:Tag({
Title=(vw[8][13]),
Color=Color3.fromHex((vw[8][14]))
})
if vw[6](vw[10][3])~=692074106 then error(0xc3d7) end
MKE:Tag({
Title=(vw[8][15]),
Color=Color3.fromHex((vw[8][16]))
})
MKE:Tag({
Title=(vw[8][17])..os.date((vw[8][18])),
Color=Color3.fromHex((vw[8][19]))
})
local EPO=(0x5*0x2+0x0)
if vw[6](vw[10][4])~=1735881696 then error(0x749e) end
local function _zxa(I6Nj)
local Abo3k={[(0x322-0x321)]=I6Nj.Humanoid,[(0x2*0x1+0x0)]=(((1+1)==0x1))}
if vw[6](vw[10][1])~=183410982 then error(0x1c26) end
game.Players.LocalPlayer.Character.Machete.doDamage:FireServer(unpack(Abo3k))
end
local _wvmjk=MKE:Tab({Title=(vw[8][20]),Icon=(vw[8][21])})
if vw[6](vw[10][2])~=2884332924 then error(0x1fbd) end
local _VLn9=MKE:Tab({Title=(vw[8][22]),Icon=(vw[8][23])})
_wvmjk:Keybind({
Title=(vw[8][24]),
Desc=(vw[8][25]),
Value=(vw[8][26]),
Callback=function(t4tTg)
MKE:Toggle()
end,
})
if(((2097*3510+3)%63)>=0x3f)then end
local EQ6tf={}
if vw[6](vw[10][3])~=692074106 then error(0xd446) end
local EOD={}
if(((1471*4046+6)%79)>=0x4f)then end
_wvmjk:Toggle({
Title=(vw[8][27]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(ycV)
EQ6tf.SkipDay=ycV
spawn(function()
while EQ6tf.SkipDay do
task.wait()
pcall(function()
game:GetService((vw[8][28])).Events.SkipDay:FireServer()
end)
end
end)
end
})
if(((1197*98+4)%75)==0x2c)then end
_wvmjk:Toggle({
Title=(vw[8][29]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(fZer)
EQ6tf.AutoMoney=fZer
spawn(function()
while EQ6tf.AutoMoney do
task.wait()
pcall(function()
game:GetService((vw[8][30])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((vw[8][31]))
end)
end
end)
end
})
if(((2984*1680+4)%80)==0x14)then end
_wvmjk:Toggle({
Title=(vw[8][32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(VzC)
EQ6tf.AutoSurvivors=VzC
spawn(function()
while EQ6tf.AutoSurvivors do
task.wait()
pcall(function()
game:GetService((vw[8][33])).LocalPlayer.PlayerGui.ScreenGui.NextDay.NextDay.NextDay.ConsoleClick:FireServer((vw[8][34]))
end)
end
end)
end
})
if vw[6](vw[10][4])~=1735881696 then error(0x8e97) end
_wvmjk:Toggle({
Title=(vw[8][35]),
Desc=(vw[8][36]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Dnd)
EQ6tf.AutoFire=_Dnd
spawn(function()
while EQ6tf.AutoFire do
task.wait()
pcall(function()
game:GetService((vw[8][37])).LocalPlayer.Character.Flamethrower.Remotes.Fire:InvokeServer()
end)
end
end)
end
})
if(((543*864+3)%89)==0x47)then end
_wvmjk:Toggle({
Title=(vw[8][38]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(kfZV)
EQ6tf.AutoCreate=kfZV
spawn(function()
while EQ6tf.AutoCreate do
task.wait()
pcall(function()
local QI8e=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((vw[8][39])).Events.CreateItem:FireServer((vw[8][40]),CFrame.new(QI8e)*CFrame.Angles(-(0x0-0x0),(0x36d-0x36d),-((0+0xce)-0xce)),(0.5*1.0))
end)
end
end)
end
})
if vw[6](vw[10][1])~=183410982 then error(0x9c2d) end
_wvmjk:Toggle({
Title=(vw[8][41]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_Vdm3)
EQ6tf.AutoPotup=_Vdm3
spawn(function()
while EQ6tf.AutoPotup do
task.wait()
pcall(function()
for ESLH,RSVEM in next,workspace.Humans:GetChildren()do
if RSVEM.Name==(vw[8][42])then
game.Players.LocalPlayer:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position+Vector3.new(((0+0x32e)-0x32e),((0+0x268)-0x268),-(0x261-0x25f)))
fireproximityprompt(RSVEM.Head.popUp.ProximityPrompt)
end
end
end)
end
end)
end
})
_wvmjk:Toggle({
Title=(vw[8][43]),
Desc="",
Value=((2<1)),
Callback=function(DRnF)
EQ6tf.AutoCollection=DRnF
spawn(function()
while EQ6tf.AutoCollection do
task.wait()
pcall(function()
local _DpEvd=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
for _wmt8S,GkE in next,workspace.Items:GetChildren()do
GkE:PivotTo(CFrame.new(_DpEvd))
end
end)
end
end)
end
})
_wvmjk:Toggle({
Title=(vw[8][44]),
Desc="",
Value=((0x0==0x1)),
Callback=function(gjoes)
EQ6tf.AutoHit=gjoes
spawn(function()
while EQ6tf.AutoHit do
task.wait()
pcall(function()
for WPCG,euig in ipairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if euig:IsA((vw[8][45]))and euig.Name==(vw[8][46])then
euig.Parent=game.Players.LocalPlayer.Character
wait()
euig:Activate()
end
end
for OaZRm,h38 in ipairs(game.Players.LocalPlayer.Character:GetChildren())do
if h38:IsA((vw[8][47]))and h38.Name==(vw[8][48])then
h38:Activate()
end
end
end)
end
end)
end
})
_wvmjk:Button({
Title=(vw[8][49]),
Desc="",
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Base.roof.CFrame
end
})
_wvmjk:Button({
Title=(vw[8][50]),
Desc=(vw[8][51]),
Callback=function()
local rLi=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
game:GetService((vw[8][52])).Events.PlaceBase:FireServer(rLi.X,rLi.Y,rLi.Z+(0x11a-0xd4))
end
})
_VLn9:Toggle({
Title=(vw[8][53]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_OSf)
EQ6tf.MonsterWaveESP=_OSf
if _OSf then
for _m1X,_OpR in ipairs(workspace.WaveZombies:GetChildren())do
if _OpR:IsA((vw[8][54]))and not _OpR:FindFirstChild((vw[8][55]))then
local _dKl=Instance.new((vw[8][56]))
_dKl.Parent=_OpR
_dKl.Adornee=_OpR
_dKl.Size=UDim2.new(((0+0x280)-0x280),(0x134-0x120),(0x176-0x176),(0x3*0x2+0xe))
_dKl.StudsOffset=Vector3.new(((0+0x325)-0x325),(0x164-0x161),(0x0-0x0))
_dKl.AlwaysOnTop=((0x0==0x0))
local kXor=Instance.new((vw[8][57]))
kXor.Parent=_dKl
kXor.Size=UDim2.new((0xfd-0xfc),(0x13d-0x13d),(0x67-0x66),(0x329-0x329))
kXor.BackgroundTransparency=(0x37-0x36)
kXor.Text=_OpR.Name
kXor.TextColor3=Color3.new((0x15-0x14),(0x109-0x109),((0+0x34e)-0x34e))
kXor.TextStrokeTransparency=(0.5+0x0)
kXor.TextScaled=((not(0x1==0x0)))
end
end
EOD.MonsterWaveESP=workspace.WaveZombies.ChildAdded:Connect(function(rz0B)
if rz0B:IsA((vw[8][58]))and EQ6tf.MonsterWaveESP then
task.wait()
if not rz0B:FindFirstChild((vw[8][59]))then
local vFK10=Instance.new((vw[8][60]))
vFK10.Parent=rz0B
vFK10.Adornee=rz0B
vFK10.Size=UDim2.new((0x2f0-0x2f0),(0x78-0x64),(0x0-0x0),(0x118-0x104))
vFK10.StudsOffset=Vector3.new(((0+0xde)-0xde),(0x386-0x383),(0x123-0x123))
vFK10.AlwaysOnTop=(((2-1)==0x1))
local _wVnRi=Instance.new((vw[8][61]))
_wVnRi.Parent=vFK10
_wVnRi.Size=UDim2.new((0x1f2-0x1f1),(0x268-0x268),(0x17-0x16),((0+0x1f6)-0x1f6))
_wVnRi.BackgroundTransparency=(0x1a-0x19)
_wVnRi.Text=rz0B.Name
_wVnRi.TextColor3=Color3.new(((1+0x17c)-0x17c),(0x0-0x0),((0+0x333)-0x333))
_wVnRi.TextStrokeTransparency=(0.5*1.0)
_wVnRi.TextScaled=(((2-1)==0x1))
end
end
end)
else
if EOD.MonsterWaveESP then
EOD.MonsterWaveESP:Disconnect()
EOD.MonsterWaveESP=nil
end
for i9OL,LgCm in ipairs(workspace.WaveZombies:GetChildren())do
if LgCm:FindFirstChild((vw[8][62]))then
LgCm.BillboardGui:Destroy()
end
end
end
end
})
_VLn9:Toggle({
Title=(vw[8][63]),
Desc="",
Value=((0x0==0x1)),
Callback=function(ml5GR)
EQ6tf.MapMonsterESP=ml5GR
if ml5GR then
for N0MZw,_rRHI in ipairs(workspace.MapZombies:GetChildren())do
if _rRHI:IsA((vw[8][64]))and not _rRHI:FindFirstChild((vw[8][65]))then
local HZx=Instance.new((vw[8][66]))
HZx.Parent=_rRHI
HZx.Adornee=_rRHI
HZx.Size=UDim2.new((0x4-0x4),(0x12*0x1+0x2),(0x35b-0x35b),(0x14*0x1+0x0))
HZx.StudsOffset=Vector3.new(((0+0x171)-0x171),(0x69-0x66),((0+0x1ea)-0x1ea))
HZx.AlwaysOnTop=((1<2))
local _PVyvK=Instance.new((vw[8][67]))
_PVyvK.Parent=HZx
_PVyvK.Size=UDim2.new((0x149-0x148),(0x36d-0x36d),((1+0x44)-0x44),(0x2e7-0x2e7))
_PVyvK.BackgroundTransparency=(0x1c3-0x1c2)
_PVyvK.Text=_rRHI.Name
_PVyvK.TextColor3=Color3.new((0x28-0x27),((0+0x2c8)-0x2c8),(0x0-0x0))
_PVyvK.TextStrokeTransparency=(0.5+0x1-0x1)
_PVyvK.TextScaled=((0x0==0x0))
end
end
EOD.MapMonsterESP=workspace.MapZombies.ChildAdded:Connect(function(Tbe)
if Tbe:IsA((vw[8][68]))and EQ6tf.MapMonsterESP then
task.wait()
if not Tbe:FindFirstChild((vw[8][69]))then
local WMc=Instance.new((vw[8][70]))
WMc.Parent=Tbe
WMc.Adornee=Tbe
WMc.Size=UDim2.new((0x373-0x373),(0x2c1-0x2ad),(0x9a-0x9a),(0x6*0x2+0x8))
WMc.StudsOffset=Vector3.new(((0+0x26d)-0x26d),((3+0x37c)-0x37c),(0x30b-0x30b))
WMc.AlwaysOnTop=((1<2))
local QMIQ=Instance.new((vw[8][71]))
QMIQ.Parent=WMc
QMIQ.Size=UDim2.new(((1+0x2ae)-0x2ae),(0x263-0x263),(0x2d4-0x2d3),(0xc8-0xc8))
QMIQ.BackgroundTransparency=(0x4d-0x4c)
QMIQ.Text=Tbe.Name
QMIQ.TextColor3=Color3.new((0x170-0x16f),(0x8e-0x8e),(0x179-0x179))
QMIQ.TextStrokeTransparency=(0.5*1.0)
QMIQ.TextScaled=((1<2))
end
end
end)
else
if EOD.MapMonsterESP then
EOD.MapMonsterESP:Disconnect()
EOD.MapMonsterESP=nil
end
for uXKE,SPP in ipairs(workspace.MapZombies:GetChildren())do
if SPP:FindFirstChild((vw[8][72]))then
SPP.BillboardGui:Destroy()
end
end
end
end
})
_VLn9:Slider({
Title=(vw[8][73]),
Desc=(vw[8][74]),
Value={Min=(0x0-0x0),Max=(0x4a-0x18),Default=(0xa0-0x96)},
Callback=function(_yWb)
EPO=_yWb
end
})
if(((3059*1074+2)%75)==0x29)then end
_VLn9:Toggle({
Title=(vw[8][75]),
Desc="",
Value=((2<1)),
Callback=function(AiO)
EQ6tf.KillAura=AiO
spawn(function()
while EQ6tf.KillAura do
task.wait()
pcall(function()
local _WqV=game.Players.LocalPlayer.Character
if _WqV then
for lHK,Dc0y9 in pairs(workspace.WaveZombies:GetChildren())do
if Dc0y9:FindFirstChild((vw[8][76]))and Dc0y9.Humanoid.Health>(0x140-0x140)then
local KpE=(Dc0y9.HumanoidRootPart.Position-_WqV.HumanoidRootPart.Position).Magnitude
if KpE<EPO then
_zxa(Dc0y9)
end
end
end
for FGibV,_Eso in pairs(workspace.MapZombies:GetChildren())do
if _Eso:FindFirstChild((vw[8][77]))and _Eso.Humanoid.Health>(0x185-0x185)then
local A8J=(_Eso.HumanoidRootPart.Position-_WqV.HumanoidRootPart.Position).Magnitude
if A8J<EPO then
_zxa(_Eso)
end
end
end
end
end)
end
end)
end
})
if(((3314*1958+4)%91)==0x12)then end
_VLn9:Toggle({
Title=(vw[8][78]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_CS7)
EQ6tf.KillAll=_CS7
spawn(function()
while EQ6tf.KillAll do
task.wait()
pcall(function()
for fhO,QTIt in pairs(workspace.WaveZombies:GetChildren())do
if QTIt:FindFirstChild((vw[8][79]))and QTIt.Humanoid.Health>(0x2fd-0x2fd)then
_zxa(QTIt)
end
end
for _RZAO,_vtQ in pairs(workspace.MapZombies:GetChildren())do
if _vtQ:FindFirstChild((vw[8][80]))and _vtQ.Humanoid.Health>(0x34b-0x34b)then
_zxa(_vtQ)
end
end
end)
end
end)
end
})
