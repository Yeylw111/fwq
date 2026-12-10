--[[ This file is protected by ylw ]]
local ICa={}
ICa[1],ICa[2],ICa[3]=string.byte,string.char,table.concat
ICa[4]=(function()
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
ICa[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ICa[1](s,i))%0x100000000 end
return h%0x100000000
end
ICa[5]={}
do local t="sYAVzGXWeqDftbcR" for i=1,#t do ICa[5][ICa[1](t,i)]=i-1 end end
ICa[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ICa[2](ICa[4](ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ICa[2]((ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ICa[4](ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)],(k*j)%256) o[j]=ICa[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ICa[2]((ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ICa[2](ICa[4](ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ICa[5][ICa[1](s,i*2-1)]*16+ICa[5][ICa[1](s,i*2)] o[j]=ICa[2]((255-((e-(k+j*9)%256))%256)) end
end
return ICa[3](o)
end
ICa[8]={((ICa[7]("cAeeXDXGeDsYzAteXWWqbRAGDfRs",(0x76),3)) .. (ICa[7]("qADetRRzXDYsqWXtRVYqRcVGXDVY",(0x76),3)) .. (ICa[7]("XWcbqfXGGDfYcXDRVXqeAcGzscVY",(0x76),3)) .. (ICa[7]("eXtqtcsztDDszAsbDAYeRRqsVcez",(0x76),3)) .. (ICa[7]("fqsRGGWctsAXAtYAftVcRzRDDs",(0x76),3))),((ICa[7]("VeVfXfYtYssfYf",(0x5f),6))),((ICa[7]("WVXtGqXY",(0xfd),4))),((ICa[7]("qDeeecAcesXA",(0xf9),2))),((ICa[7]("bbRYRcRtfbRqtX",(0x47),5))),((ICa[7]("czcbbAtVfVRWRGteqVXeWDWVGbGWXtAtVV",(0x7f),1)) .. (ICa[7]("cYfXRRbXfqDYDbbXtGVsAYWYzYGzAbXsAc",(0x7f),1)) .. (ICa[7]("cbcceqtYDGDfDqteqtXzXRWRGfYDARAcVG",(0x7f),1)) .. (ICa[7]("cAfXtRbcDYDDfRfeqsXcWqWGzzGDAVAfsV",(0x7f),1)) .. (ICa[7]("fbDcqReGRsRecVbRtsVzVbAqYYYfVAAYVf",(0x7f),1))),((ICa[7]("cAbeftYY",(0x55),3))),((ICa[7]("qceWeADsDGfGfXeG",(0xe4),5))),((ICa[7]("XXefeRWDXVWRWeWsXWGt",(0xd7),4))),((ICa[7]("scAYVARsccRetsbVDbDz",(0x4e),1))),((ICa[7]("RqbAfzDYesfeDtfzfDfVfWDe",(0x5c),5))),((ICa[7]("YcVAVYAqbcYAYq",(0x29),4))),((ICa[7]("sRXeWsYD",(0x73),5)) .. (ICa[7]("GqzcsDGX",(0x73),5)) .. (ICa[7]("zcsqzYzz",(0x73),5)) .. (ICa[7]("sRGzGWYG",(0x73),5)) .. (ICa[7]("XWzG",(0x73),5))),((ICa[7]("GztADzbeqcRcRs",(0x6a),1))),((ICa[7]("RbtWfecXDRWXbY",(0xe5),2)) .. (ICa[7]("tYRXDsDcbRqAes",(0xe5),2)) .. (ICa[7]("bsDfcbeYezbqeD",(0xe5),2))),((ICa[7]("bARscfcXcYtXtY",(0x4c),4))),((ICa[7]("stzfqsRGqzDWbYbVcWfWRtttfRfA",(0xdc),1))),((ICa[7]("RceWtttYeDtWteqz",(0x6c),5))),((ICa[7]("zeVtVVAtARAGVY",(0x4c),6))),((ICa[7]("XAesWzGzXYXqXeGXzfze",(0xeb),4))),((ICa[7]("DffqfRfXDcDVqtDDqX",(0xa2),4)) .. (ICa[7]("fbDWtVfqfWDYDAqf",(0xa2),4))),((ICa[7]("cDfADAfDDDDDfzeXfAfWfAqzeXqG",(0x5e),5))),((ICa[7]("ztVcXYbVtW",(0xc2),3)) .. (ICa[7]("qtetYsfVbz",(0xc2),3)) .. (ICa[7]("qRecsYzAbz",(0xc2),3)) .. (ICa[7]("etYcXYRAtG",(0xc2),3)) .. (ICa[7]("qz",(0xc2),3))),((ICa[7]("XcXcXAXDXXVD",(0xe3),2)) .. (ICa[7]("WbXWXzzRGXGb",(0xe3),2)) .. (ICa[7]("WRXbXRzbGRGq",(0xe3),2)) .. (ICa[7]("GbGGzf",(0xe3),2))),((ICa[7]("btcftRRXtAtWtAtzbXtG",(0xcc),5))),((ICa[7]("sAVbAGsXVeAs",(0x21),5))),((ICa[7]("zWVAVDAcAGYXRtseYARXcG",(0x87),2))),((ICa[7]("GXVcVDzDAWAGYDAq",(0x74),6))),((ICa[7]("fztzfbDbDRDXDRqXWcqtefezeD",(0xa1),4))),((ICa[7]("qDetezeeGR",(0xb),2))),((ICa[7]("eDfAeWqGXbWz",(0xc3),1))),((ICa[7]("DXYAbcADXXtAcRbe",(0x5c),3)) .. (ICa[7]("DWDVVctqVWcAzcWq",(0x5c),3))),((ICa[7]("bfbYtcDD",(0x5b),2))),((ICa[7]("eAfAVADXYAAA",(0xa0),3))),((ICa[7]("DtDDDAecDW",(0xec),6))),((ICa[7]("tRRYtcte",(0x4c),5))),((ICa[7]("fRqfeXetqzqA",(0xf6),5))),((ICa[7]("stAsYGsfRGsGRqsGRARt",(0x45),4))),((ICa[7]("tbRbbDbVqVfYDRqc",(0x82),1))),((ICa[7]("GbWDXDXXXe",(0xeb),4))),((ICa[7]("XqGfztzzzeVVAAzX",(0x86),6))),((ICa[7]("zqWYXDXf",(0xff),5)) .. (ICa[7]("XRXfXcXc",(0xff),5)) .. (ICa[7]("GVXfXeWc",(0xff),5)) .. (ICa[7]("GYXGWGWc",(0xff),5))),((ICa[7]("VRXWGDzqGYzbzAVe",(0x4),4))),((ICa[7]("XVWbfteeXXDG",(0xb9),2))),((ICa[7]("AWVeXDGtzRsYbARG",(0xc2),3))),((ICa[7]("YGXDVsffsW",(0x79),3)) .. (ICa[7]("sVctDsDtXs",(0x79),3)) .. (ICa[7]("AzzcYGtqAY",(0x79),3)) .. (ICa[7]("GYsDAW",(0x79),3))),((ICa[7]("cGbVbDDefWqGDYDGDqDX",(0x5a),5))),((ICa[7]("YARbRqRYbGcRbtbztRfY",(0x58),2))),((ICa[7]("XDWRYfVtzWRcVbGVcYAYActD",(0xa7),6))),((ICa[7]("DRcfczqzccAzWbVGVt",(0x3d),1)) .. (ICa[7]("DARsRXqqRWVqWRsAsq",(0x3d),1)) .. (ICa[7]("DRbbttqeRcYzWbYRYz",(0x3d),1)) .. (ICa[7]("DRbbtzqztYAs",(0x3d),1))),((ICa[7]("RbAGYesWsRsfssRX",(0x46),4))),((ICa[7]("tAfYbAsWWeWtGRqbfXXAsXss",(0x8e),3))),((ICa[7]("sGXbWRsqXGGDYbze",(0xf0),5)) .. (ICa[7]("XsssWtGeseGGzcYb",(0xf0),5)) .. (ICa[7]("XqzcssXtWsYWzRGc",(0xf0),5)) .. (ICa[7]("stGDXYbbbqYbzeXX",(0xf0),5)) .. (ICa[7]("bAbVbqsVGVWf",(0xf0),5))),((ICa[7]("GRXRWszYzbzqzsze",(0x8a),5))),((ICa[7]("ADGsWAAWAWGcsDstzeYfRcVG",(0x47),2))),((ICa[7]("zDWzGYzDXtAeAzYW",(0xfb),1))),((ICa[7]("GVWRGeGbYGVVAbYe",(0x4),1))),((ICa[7]("XRYXGXfqRzte",(0xb6),3))),((ICa[7]("YzRXss",(0x61),4))),((ICa[7]("zWXWWeWq",(0x6),5)) .. (ICa[7]("XYWbWtWt",(0x6),5)) .. (ICa[7]("GbWbWDXt",(0x6),5)) .. (ICa[7]("GRWVXWXt",(0x6),5))),((ICa[7]("WtzRDXVqzRqYXAVeWfVWsbXX",(0x7a),2))),((ICa[7]("WsGeXAzbzXDq",(0xc7),3)) .. (ICa[7]("YYqfzAcctWDq",(0xc7),3)) .. (ICa[7]("VAADWAGbYXDq",(0xc7),3)) .. (ICa[7]("AYcezAscfXqq",(0xc7),3))),((ICa[7]("ctWfDzDcfXzXfeWzee",(0x6),3)) .. (ICa[7]("cbAqWzbbGWXXYqqWze",(0x6),3))),((ICa[7]("eDGWDzGWzGqY",(0xa3),2)) .. (ICa[7]("GfesDVzXXcec",(0xa3),2)) .. (ICa[7]("fGWtGXqccYbb",(0xa3),2)) .. (ICa[7]("fGXczqqbGfVY",(0xa3),2)) .. (ICa[7]("WXWeqtGcGc",(0xa3),2))),((ICa[7]("YczXVqAeVsAtAYYW",(0x25),4))),((ICa[7]("AezDWssAWcDqcfqXDR",(0xb3),1)) .. (ICa[7]("AWWWWbsYGqDWcfeAes",(0xb3),1))),((ICa[7]("scttsA",(0x1f),6))),((ICa[7]("WGsRAbXVsVYt",(0x6e),4))),((ICa[7]("tGtYtG",(0x20),6))),((ICa[7]("qeDWGADVWceb",(0x3),3)) .. (ICa[7]("XDRzeAVAWbeb",(0x3),3)) .. (ICa[7]("qDsXGAcsfRGb",(0x3),3))),((ICa[7]("eYRYAqWGYW",(0x5c),1)) .. (ICa[7]("tYqsseAcWe",(0x5c),1)) .. (ICa[7]("cXcsXGAsAq",(0x5c),1)) .. (ICa[7]("eRcRVG",(0x5c),1))),((ICa[7]("cRYWsDRqsYRb",(0x54),4)) .. (ICa[7]("YssXcRsWsAsA",(0x54),4)) .. (ICa[7]("RWsVsRst",(0x54),4))),((ICa[7]("bRtYbstVRqtbbbtX",(0xcd),5)))}
do
local ok3,b=pcall(function() return ICa[1]("A",1)==65 and ICa[2](66)=="B" and ICa[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x995b) end
end
ICa[10]={"1d0fe35730670134f","132a27e02b66","8f26ae811e361f4a97ab25ad8dd0","77bc07085e8b1ba33cb5227f4","1a501ba811d326506520af331d"}
if ICa[6](ICa[10][1])~=390624541 or ICa[6](ICa[10][2])~=1896166257 or ICa[6](ICa[10][3])~=3625402697 or ICa[6](ICa[10][4])~=2637473881 or ICa[6](ICa[10][5])~=2684882634 then error(0xd36e) end
ICa[11]=loadstring or load
local ZPLNa=(ICa[11])(game:HttpGet((ICa[8][1])))()
local _ktQ=ZPLNa:CreateWindow({
Title=(ICa[8][2]),
Icon=(ICa[8][3]),
Author=(ICa[8][4]),
Folder=(ICa[8][5]),
Background=(ICa[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x23d)-0x23d),(0x341c-0x3250)),
Transparency=(0.0+0x0),
Theme=(ICa[8][7]),
SideBarWidth=(0x114-0x4c),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _HjWT2=_ktQ.UIElements.Main
if _HjWT2 then
local _pEztN=Instance.new((ICa[8][8]))
if ICa[6](ICa[10][1])~=390624541 then error(0x1bc4) end
_pEztN.Name=(ICa[8][9])
if(((1522*375+6)%74)>=0x4a)then end
_pEztN.Thickness=(1.5+0x0)
if(((896*1330+3)%85)==0x53)then end
_pEztN.Color=Color3.fromRGB(((60+0x2e2)-0x2e2),((150+0x63)-0x63),(0x42*0x2+0x7b))
_pEztN.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if ICa[6](ICa[10][2])~=1896166257 then error(0x4312) end
local CgQCh=Instance.new((ICa[8][10]))
if ICa[6](ICa[10][3])~=3625402697 then error(0x4e69) end
CgQCh.Name=(ICa[8][11])
CgQCh.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xef-0xef),Color3.fromRGB((0xd5-0xd),(0x458-0x36d),(0x7c*0x2+0x7))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x3c0-0x348),(0x5a*0x2+0xa),((255+0x95)-0x95))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x269)-0x269),((130+0x13f)-0x13f),((255+0x1f0)-0x1f0))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0xa1)-0xa1),(0xf*0x4+0xa),(0x578-0x4b0))),
ColorSequenceKeypoint.new((0x59-0x58),Color3.fromRGB(((8+0x15f)-0x15f),(0xc*0x1+0x8),(0x1c*0x2+0x4)))
})
CgQCh.Enabled=((not(0x1==0x0)))
CgQCh.Offset=Vector2.new((0x26c-0x26c),(0x7f-0x7f))
_pEztN.Parent=_HjWT2
CgQCh.Parent=_pEztN
if(((2225*378+4)%67)==0x35)then end
task.spawn(function()
local iJ0KZ=((40+0x1ae)-0x1ae)
while _HjWT2 and _HjWT2.Parent do
task.wait((0.01*1.0))
CgQCh.Rotation=(CgQCh.Rotation+iJ0KZ*(0.1+0x1-0x1))%(0x4e8-0x380)
end
end)
end
if(((2405*2225+2)%49)>=0x31)then end
_ktQ:EditOpenButton({
Title=(ICa[8][12]),
Icon="",
CornerRadius=UDim.new((0x1f9-0x1f9),(0x2*0x2+0xc)),
StrokeThickness=(0x154-0x152),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x4f)-0x4f),Color3.fromRGB((0x1068-0xfa0),(0x62*0x2+0x27),((255+0xa3)-0xa3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x870-0x816),(0x9*0x2+0x98),(0x151-0x52))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x10e-0xf0),(0x35*0x2+0x4),(0x481-0x382))),
ColorSequenceKeypoint.new((0x28-0x27),Color3.fromRGB((0x1f0-0x1e6),(0xd*0x2+0x4),((80+0x196)-0x196)))
}),
Draggable=((1<2)),
})
if ICa[6](ICa[10][4])~=2637473881 then error(0xb0a4) end
_ktQ:Tag({
Title=(ICa[8][13]),
Color=Color3.fromHex((ICa[8][14]))
})
if ICa[6](ICa[10][5])~=2684882634 then error(0x3408) end
_ktQ:Tag({
Title=(ICa[8][15]),
Color=Color3.fromHex((ICa[8][16]))
})
if ICa[6](ICa[10][1])~=390624541 then error(0x1111) end
_ktQ:Tag({
Title=(ICa[8][17])..os.date((ICa[8][18])),
Color=Color3.fromHex((ICa[8][19]))
})
if(((408*1282+3)%47)==0xb)then end
local dWU=game.Players.LocalPlayer
local CAitf=game:GetService((ICa[8][20]))
if ICa[6](ICa[10][2])~=1896166257 then error(0x7cf5) end
local Xwpi=game:GetService((ICa[8][21]))
local KDslY,_QXsW,tATWI,_oOnBm
if(((82*2023+3)%14)==0xd)then end
pcall(function()
local u37=Xwpi:WaitForChild((ICa[8][22]))
KDslY=u37:WaitForChild((ICa[8][23]))
_QXsW=u37:WaitForChild((ICa[8][24]))
tATWI=Xwpi:WaitForChild((ICa[8][25])):WaitForChild((ICa[8][26]))
_oOnBm=Xwpi:WaitForChild((ICa[8][27])):WaitForChild((ICa[8][28]))
end)
if(((208*1125+5)%47)==0x1)then end
local function _A2VJl()
local r2KxD={}
if ICa[6](ICa[10][3])~=3625402697 then error(0x2b39) end
local _GzpI=workspace:FindFirstChild((ICa[8][29]))
if(((3873*2780+4)%65)==0x28)then end
if not _GzpI then return r2KxD end
if ICa[6](ICa[10][4])~=2637473881 then error(0xf1eb) end
for czB3,_j9z6 in ipairs(_GzpI:GetChildren())do
if _j9z6:IsA((ICa[8][30]))and string.find(_j9z6.Name,(ICa[8][31]))then
local WyG9=_j9z6:FindFirstChild((ICa[8][32]))or _j9z6:FindFirstChild((ICa[8][33]))or _j9z6.PrimaryPart
if(((2401*3929+6)%45)==0xd)then end
if WyG9 then
local a8O=string.match(_j9z6.Name,(ICa[8][34]))
table.insert(r2KxD,{
position=WyG9.Position,
id=a8O and tonumber(a8O)or((0+0x1c0)-0x1c0)
})
end
end
end
return r2KxD
end
local function _pDIsf()
if(((727*3967+6)%82)>=0x52)then end
local _wUrEn=workspace:FindFirstChild(dWU.Name)
if(((3519*4055+5)%89)>=0x59)then end
if _wUrEn then
for TfU,ecj in ipairs(_wUrEn:GetChildren())do
if ecj:IsA((ICa[8][35]))or ecj:IsA((ICa[8][36]))then return ecj.Name end
end
end
return(ICa[8][37])
end
local function ufNc(_L0AR)
local cEeJn=workspace:FindFirstChild((ICa[8][38]))
if not cEeJn then return nil end
local xmK,X7T=nil,math.huge
if ICa[6](ICa[10][5])~=2684882634 then error(0x44c1) end
for aTPl,wcr in ipairs(cEeJn:GetChildren())do
local KwL1=(wcr:IsA((ICa[8][39]))and wcr.Position)or(wcr:IsA((ICa[8][40]))and wcr:GetPivot().Position)
if KwL1 then
local _A2X=(KwL1-_L0AR).Magnitude
if _A2X<X7T then
X7T=_A2X
xmK=wcr
end
end
end
return xmK
end
local _xq19B=nil
local function mhJR1(NW7)
if ICa[6](ICa[10][1])~=390624541 then error(0xdc22) end
if _xq19B then _xq19B:Disconnect()end
if(((3731*1338+2)%56)>=0x38)then end
local wKati=dWU.Character
if not wKati then return end
if(((4038*3945+1)%54)>=0x36)then end
local _yje=wKati:FindFirstChildOfClass((ICa[8][41]))
if _yje then
_yje.PlatformStand=((0x0==0x0))
_yje.AutoRotate=(((1+1)==0x1))
end
if(((1485*2373+2)%25)>=0x19)then end
_xq19B=CAitf.Heartbeat:Connect(function()
local _kG75=wKati:FindFirstChild((ICa[8][42]))
if _kG75 then _kG75.CFrame=NW7 end
if _yje then
_yje.WalkSpeed=(0x0-0x0)
_yje.JumpPower=(0x234-0x234)
end
end)
end
local function PE0TI()
if _xq19B then _xq19B:Disconnect();_xq19B=nil end
if(((1280*2117+6)%22)==0x1)then end
local _q2V2=dWU.Character
if ICa[6](ICa[10][2])~=1896166257 then error(0xbeaf) end
if _q2V2 then
local _pXj=_q2V2:FindFirstChildOfClass((ICa[8][43]))
if ICa[6](ICa[10][3])~=3625402697 then error(0x81a9) end
if _pXj then
_pXj.PlatformStand=((not(0x0==0x0)))
_pXj.AutoRotate=(((0x1+0x0)==0x1))
if(((2161*489+1)%92)>=0x5c)then end
_pXj.WalkSpeed=speedEnabled and currentSpeed or(0x7*0x2+0x2)
if(((3274*1533+2)%33)==0xd)then end
_pXj.JumpPower=(0x640-0x60e)
end
end
end
if ICa[6](ICa[10][4])~=2637473881 then error(0xb3c0) end
local ksDZc=_ktQ:Tab({
Title=(ICa[8][44]),
Icon=(ICa[8][45]),
})
ksDZc:Keybind({
Title=(ICa[8][46]),
Desc=(ICa[8][47]),
Value=(ICa[8][48]),
Callback=function(P5V)
_ktQ:Toggle()
end,
})
if(((257*46+1)%77)==0x2f)then end
local HpY=(((0x1-0x1)==0x2))
local UqZu=((16+0xa8)-0xa8)
ksDZc:Toggle({
Title=(ICa[8][49]),
Desc=(ICa[8][50]),
Value=((not(0x0==0x0))),
Callback=function(_GAhH)
HpY=_GAhH
local c2n=dWU.Character and dWU.Character:FindFirstChild((ICa[8][51]))
if c2n then c2n.WalkSpeed=_GAhH and UqZu or(0x140-0x130)end
end
})
if(((2912*2796+5)%83)==0x7)then end
ksDZc:Slider({
Title=(ICa[8][52]),
Desc=(ICa[8][53]),
Step=((1+0x258)-0x258),
Value={
Min=(0x220-0x210),
Max=(0xc*0xc+0x6),
Default=(0x1c*0x1+0x16),
},
Callback=function(SZ4)
UqZu=SZ4
local oZV=dWU.Character and dWU.Character:FindFirstChild((ICa[8][54]))
if HpY and oZV then oZV.WalkSpeed=SZ4 end
end
})
local mAl=((2<1))
local y6rB=nil
if ICa[6](ICa[10][5])~=2684882634 then error(0x6eac) end
ksDZc:Toggle({
Title=(ICa[8][55]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(qd9T)
mAl=qd9T
if y6rB then task.cancel(y6rB)end
if qd9T then
y6rB=task.spawn(function()
while mAl do
if dWU.Character then
for _H6P48,dXB in ipairs(dWU.Character:GetDescendants())do
if dXB:IsA((ICa[8][56]))then dXB.CanCollide=(((0x1-0x1)==0x2))end
end
end
task.wait()
end
end)
else
if dWU.Character then
for _Kec,ugW in ipairs(dWU.Character:GetDescendants())do
if ugW:IsA((ICa[8][57]))then ugW.CanCollide=(((0x1+0x0)==0x1))end
end
end
end
end
})
if(((2331*2679+1)%61)==0x22)then end
local P9BNV=_ktQ:Tab({
Title=(ICa[8][58]),
Icon=(ICa[8][59]),
})
local sO6JS=(((1+1)==0x1))
local pkAT=nil
local function pCqom()
while sO6JS do
local _hiU9=dWU.Character
if ICa[6](ICa[10][1])~=390624541 then error(0x9455) end
local _fFHs0=_hiU9 and _hiU9:FindFirstChild((ICa[8][60]))
if(((3736*2513+1)%61)==0x26)then end
if _fFHs0 then
local XzG=_A2VJl()
local _xbzdR=_pDIsf()
for _b9B,Ka5 in ipairs(XzG)do
if not sO6JS then break end
if(((2345*2769+4)%43)==0x24)then end
pcall(function()tATWI:FireServer(_xbzdR,Ka5.id,Ka5.position)end)
if ICa[6](ICa[10][2])~=1896166257 then error(0x7bd5) end
task.wait((0.02+0x0))
end
end
if(((1165*1584+3)%47)>=0x2f)then end
task.wait((0.05*1.0))
end
end
if ICa[6](ICa[10][3])~=3625402697 then error(0xdf59) end
P9BNV:Toggle({
Title=(ICa[8][61]),
Desc=(ICa[8][62]),
Value=((not(0x0==0x0))),
Callback=function(_Ops)
sO6JS=_Ops
if pkAT then task.cancel(pkAT)end
if _Ops then pkAT=task.spawn(pCqom)end
end
})
if(((3680*1757+6)%90)==0x3)then end
local VI5N=((0x0==0x1))
local BzR=nil
if ICa[6](ICa[10][4])~=2637473881 then error(0xf2e6) end
local _aRe=(0x264-0x264)
if(((2884*778+6)%33)==0x5)then end
P9BNV:Toggle({
Title=(ICa[8][63]),
Desc=(ICa[8][64]),
Value=((0x0==0x1)),
Callback=function(_oxd)
VI5N=_oxd
if BzR then task.cancel(BzR)end
if _oxd then
BzR=task.spawn(function()
while VI5N do
local _q7o=dWU.Character and dWU.Character:FindFirstChild((ICa[8][65]))
if _q7o and _q7o.Health<((30+0x1d4)-0x1d4)and tick()-_aRe>=(0x198-0x196)then
_aRe=tick()
if KDslY then pcall(function()KDslY:FireServer()end)end
end
task.wait((0.5*1.0))
end
end)
end
end
})
local VnRJf=((2<1))
local fDn90=nil
local Z3jC={(((0x1-0x1)==0x2)),((0x0==0x1)),((not(0x0==0x0)))}
local _yKjcX={(0x19*0x2+0x64),(0xa8*0x2+0x19e),(0x14*0x7d+0x0)}
P9BNV:Toggle({
Title=(ICa[8][66]),
Desc="",
Value=((2<1)),
Callback=function(_kw0)
VnRJf=_kw0
if _kw0 then
Z3jC={(((0x1-0x1)==0x2)),((0x0==0x1)),(((0x1-0x1)==0x2))}
fDn90=task.spawn(function()
while VnRJf do
local _zvkGX,_BqpI=pcall(function()return dWU.PlayerGui.MainGui.ControlPanel2.NextUpgrade.TextLabel.Text end)
if _zvkGX and _BqpI then
local PyLT=tonumber(_BqpI:match((ICa[8][67])))or(0x0-0x0)
for pbQz,nXkh in ipairs(_yKjcX)do
if not Z3jC[pbQz]and PyLT>nXkh then
if _QXsW then pcall(function()_QXsW:FireServer()end)end
Z3jC[pbQz]=((1<2))
end
end
end
task.wait(((1+0x2dd)-0x2dd))
end
end)
elseif fDn90 then
task.cancel(fDn90)
end
end
})
local Lqr5=_ktQ:Tab({
Title=(ICa[8][68]),
Icon=(ICa[8][69]),
})
if ICa[6](ICa[10][5])~=2684882634 then error(0x6f19) end
local vcus1=(((1+1)==0x1))
if ICa[6](ICa[10][1])~=390624541 then error(0xe433) end
local r70L=nil
Lqr5:Toggle({
Title=(ICa[8][70]),
Desc="",
Value=((2<1)),
Callback=function(IMCiV)
vcus1=IMCiV
if r70L then task.cancel(r70L)end
if IMCiV then
r70L=task.spawn(function()
while vcus1 do
if _oOnBm then pcall(function()_oOnBm:FireServer(((not(0x1==0x0))))end)end
task.wait(((5+0x21)-0x21))
end
end)
end
end
})
if(((2053*3706+4)%43)>=0x2b)then end
local _PKK=(((0x1-0x1)==0x2))
if(((1912*114+2)%36)>=0x24)then end
local tnC7q=nil
if(((3036*3785+6)%67)==0x20)then end
Lqr5:Toggle({
Title=(ICa[8][71]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(PcpYN)
_PKK=PcpYN
if tnC7q then task.cancel(tnC7q)end
if PcpYN then
tnC7q=task.spawn(function()
while _PKK do
task.wait((0x4-0x3))
local _VRTC=dWU.Character and dWU.Character:FindFirstChild((ICa[8][72]))
if _VRTC then
local KkRxE=ufNc(_VRTC.Position)
if KkRxE then
local _aSgY=KkRxE:IsA((ICa[8][73]))and KkRxE.Position or KkRxE:GetPivot().Position
local rAI=_VRTC.CFrame
_VRTC.CFrame=CFrame.new(_aSgY)+Vector3.new(((0+0xd0)-0xd0),(0x155-0x152),(0x0-0x0))
task.wait((0.3+0x1-0x1))
_VRTC.CFrame=rAI
task.wait((0x30-0x2e))
end
end
end
end)
end
end
})
