--[[ This file is protected by ylw ]]
local HtU={}
HtU[1],HtU[2],HtU[3]=string.byte,string.char,table.concat
HtU[4]=(function()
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
HtU[6]=function(s)
local h=0
for i=1,#s do h=(h*131+HtU[1](s,i))%0x100000000 end
return h%0x100000000
end
HtU[5]={}
do local t="btRGqYeVsDfAzcWX" for i=1,#t do HtU[5][HtU[1](t,i)]=i-1 end end
HtU[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=HtU[2](HtU[4](HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=HtU[2]((HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=HtU[4](HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)],(k*j)%256) o[j]=HtU[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=HtU[2]((HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=HtU[2](HtU[4](HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=HtU[5][HtU[1](s,i*2-1)]*16+HtU[5][HtU[1](s,i*2)] o[j]=HtU[2]((255-((e-(k+j*9)%256))%256)) end
end
return HtU[3](o)
end
HtU[8]={((HtU[7]("VVYsqcGeRbYfqRYYXYXYcesbczftftsfDfDWVzeYqeqRYW",(0x12),1)) .. (HtU[7]("VbqRqcRGGctqqGtDWsXDsWXVcWAtADDYcWzcGsGDbWtXqX",(0x12),1)) .. (HtU[7]("VfqfqfeDGAbYbztWXqAAzzzXcRfeXfsXsWDYeVGsYVqsqD",(0x12),1))),((HtU[7]("tXbYbqtzfVzczq",(0x46),1))),((HtU[7]("eteYqWqG",(0xb0),6))),((HtU[7]("WYXGfcWDXXWt",(0xc2),5))),((HtU[7]("zeAGVGARfWfGsG",(0x30),2))),((HtU[7]("XWbYbbXVXYAVfVfRcYcRcszVzXAVVWfWAYfWeADbDVfe",(0x65),4)) .. (HtU[7]("bRbsAcAsAGfzWRczzXcsDGctAAzzVXAcfAfVfXeeDfDR",(0x65),4)) .. (HtU[7]("XVXYXXAeWXcWWtWtDccRctzbztAffXfXAYAsfffGftsW",(0x65),4)) .. (HtU[7]("XfXbAcAWAAAGfsfsfVftDsDqscsVsDVDAefXfG",(0x65),4))),((HtU[7]("sWAeDeDf",(0xbd),1))),((HtU[7]("VReGVWqqqtYDYRYD",(0x92),5))),((HtU[7]("GAebeqqXGsYqqcqYGzGt",(0x2),4))),((HtU[7]("DqscsbAsfzAqAfAGAVfs",(0xdf),5))),((HtU[7]("GAtbbfWVzRXfWfWfXsXtXDWW",(0xbb),5))),((HtU[7]("YAqtYsYseAbtbb",(0xa),1))),((HtU[7]("esGzfRcsYWeY",(0xb),3)) .. (HtU[7]("RDccVRYAYzYY",(0xb),3)) .. (HtU[7]("cscXYRffDceY",(0xb),3))),((HtU[7]("AXcczVcGAczDAG",(0x5f),4))),((HtU[7]("fADcWbDbDczWeqYsADYDebfteDqWsW",(0xa0),2))),((HtU[7]("WcDcfWAGqqGXRz",(0xc1),1))),((HtU[7]("AccbqGtXefGbbfYRXRWVGzWGbeRV",(0x3b),2))),((HtU[7]("qDbGbqGcWWWXtqcD",(0xad),2))),((HtU[7]("bGtRGtAbcbqtcG",(0xe1),3))),((HtU[7]("bDzXDVcYeqqzqcebGYXeAsWfqzYbcG",(0xad),3))),((HtU[7]("DsVAse",(0xe3),6))),((HtU[7]("sWAfsWsADDVA",(0xbb),1))),((HtU[7]("XYXDXtWbcqXRttcszzct",(0xe),6))),((HtU[7]("VRVVqRYsYXqVqWGfGcGeRzXW",(0xb5),2))),((HtU[7]("bzXYXcWeWfcVzWzsWe",(0x20),6))),((HtU[7]("zYXtWXWWctztztzGzY",(0x47),5))),((HtU[7]("eVsYVAVGec",(0xdf),4))),((HtU[7]("bzRWfbzRfe",(0x12),3))),((HtU[7]("YVqVez",(0xab),6))),((HtU[7]("zAAAWb",(0x1f),6))),((HtU[7]("cGXYXGWWcXWVcqWbzc",(0x6a),4))),((HtU[7]("tcbAbDbqbDbttbbetGGcbsWD",(0x2e),5))),((HtU[7]("cActzYAVct",(0x14),6))),((HtU[7]("ssfeDzDqsW",(0xbe),4))),((HtU[7]("GfeGYV",(0x8),4))),((HtU[7]("ssVsDc",(0xdc),6))),((HtU[7]("qbqbzRfeVstzXXqzWeYbGqDb",(0xee),3))),((HtU[7]("ReWecftsAXWqbDDAfYXDAGsc",(0xbd),4))),((HtU[7]("WbfWDcXbsssGzDfcDYzYDtAD",(0x6),5))),((HtU[7]("czcXtsVXVbXVWRcGYRRYzVet",(0xf),3))),((HtU[7]("sWYRteqfefbRGXtWWsGWbtzY",(0xac),6))),((HtU[7]("GqeYXVGVqGcXXztczbXfWffe",(0x86),6))),((HtU[7]("sVssVfVVeXVG",(0xf9),2))),((HtU[7]("zesDeVAVsDstfAqfGzDDqfYW",(0x1a),4))),((HtU[7]("GRRYWDXYzzzAcsfDADsW",(0x60),1))),((HtU[7]("DetWVeWWRVXXcebz",(0x98),3))),((HtU[7]("YXeXVtezezGfeGYV",(0xef),4))),((HtU[7]("cbAzzeAAfVsWDDDsDYDYseYf",(0xa),2))),((HtU[7]("fVVXDzRqbbRcseDtAfDVAGYA",(0x35),3))),((HtU[7]("YzYVGzGfbX",(0x22),1))),((HtU[7]("ztzctbfGfYXAzDAqWeVDsXct",(0xe4),2))),((HtU[7]("DtADfzDA",(0xb2),4)) .. (HtU[7]("AVAGfsDW",(0xb2),4)) .. (HtU[7]("DAAGfWfW",(0xb2),4)) .. (HtU[7]("DDfYAtfW",(0xb2),4))),((HtU[7]("XsXeXYWccDcWcXfA",(0x5c),2)) .. (HtU[7]("bsXXWVzXWzWbcDAY",(0x5c),2)))}
do
local ok3,b=pcall(function() return HtU[1]("A",1)==65 and HtU[2](66)=="B" and HtU[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x818d) end
end
HtU[10]={"54789902d8f4f04","e24bdd083ef73e59fa59445","8a38af1d76ebb4bf1d93fb98d71","8ea24f309c29f","0458ff82eac89b83dfe7bc","fa82a019aba78c1f2"}
if HtU[6](HtU[10][1])~=2401893794 or HtU[6](HtU[10][2])~=485694762 or HtU[6](HtU[10][3])~=397886402 or HtU[6](HtU[10][4])~=3890572236 or HtU[6](HtU[10][5])~=1982785839 or HtU[6](HtU[10][6])~=542090063 then error(0xf13c) end
HtU[11]=loadstring or load
local _WNZ=(HtU[11])(game:HttpGet((HtU[8][1])))()
if(((3976*3858+2)%24)==0x16)then end
local rxl=_WNZ:CreateWindow({
Title=(HtU[8][2]),
Icon=(HtU[8][3]),
Author=(HtU[8][4]),
Folder=(HtU[8][5]),
Background=(HtU[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x83*0x2+0x13e),(0x45a-0x28e)),
Transparency=(0.0+0x0),
Theme=(HtU[8][7]),
SideBarWidth=(0x1ce8-0x1c20),
ScrollBarEnabled=((1<2)),
})
if(((3011*1023+2)%48)>=0x30)then end
local AA1t6=rxl.UIElements.Main
if HtU[6](HtU[10][1])~=2401893794 then error(0x5bda) end
if AA1t6 then
local TsuM=Instance.new((HtU[8][8]))
if(((1330*1928+4)%75)==0x8)then end
TsuM.Name=(HtU[8][9])
if(((1693*2879+4)%88)==0x2c)then end
TsuM.Thickness=(1.5+0x0)
if(((3288*1118+1)%24)>=0x18)then end
TsuM.Color=Color3.fromRGB((0x2d0-0x294),(0x1068-0xfd2),((255+0x203)-0x203))
if HtU[6](HtU[10][2])~=485694762 then error(0xbb74) end
TsuM.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _Yc9c=Instance.new((HtU[8][10]))
if(((2933*39+1)%63)>=0x3f)then end
_Yc9c.Name=(HtU[8][11])
if HtU[6](HtU[10][3])~=397886402 then error(0x542e) end
_Yc9c.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f1-0x1f1),Color3.fromRGB(((200+0x23c)-0x23c),(0x10*0x2+0xcb),((255+0x379)-0x379))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x9f-0x27),(0x134c-0x128e),(0x22dd-0x21de))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x67)-0x67),(0xe*0x9+0x4),(0x3c*0x2+0x87))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x2*0xa+0x0),(0x23*0x2+0x0),(0x19c8-0x1900))),
ColorSequenceKeypoint.new(((1+0x153)-0x153),Color3.fromRGB(((8+0x109)-0x109),(0x68-0x54),(0x3fc-0x3c0)))
})
if(((644*2747+5)%15)==0x1)then end
_Yc9c.Enabled=((0x0==0x0))
if HtU[6](HtU[10][4])~=3890572236 then error(0x9994) end
_Yc9c.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
if(((3114*1145+5)%56)==0x37)then end
TsuM.Parent=AA1t6
if(((3759*283+6)%60)==0x2f)then end
_Yc9c.Parent=TsuM
task.spawn(function()
local bSOU=(0xc*0x2+0x10)
while AA1t6 and AA1t6.Parent do
task.wait((0.01*1.0))
_Yc9c.Rotation=(_Yc9c.Rotation+bSOU*(0.1+0x1-0x1))%(0x8*0x2+0x158)
end
end)
end
rxl:EditOpenButton({
Title=(HtU[8][12]),
Icon="",
CornerRadius=UDim.new((0x383-0x383),(0x20-0x10)),
StrokeThickness=(0x115-0x113),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x193-0x193),Color3.fromRGB((0x27b-0x1b3),((235+0x35d)-0x35d),(0x2b4-0x1b5))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x1ce)-0x1ce),(0xee-0x44),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xc*0x2+0x6),(0x91-0x23),(0x3fc-0x2fd))),
ColorSequenceKeypoint.new((0x1ea-0x1e9),Color3.fromRGB((0x8*0x1+0x2),((30+0x1fa)-0x1fa),((80+0x263)-0x263)))
}),
Draggable=((1<2)),
})
rxl:Tag({
Title=(HtU[8][13]),
Color=Color3.fromHex((HtU[8][14]))
})
if HtU[6](HtU[10][5])~=1982785839 then error(0x1b2c) end
rxl:Tag({
Title=(HtU[8][15]),
Color=Color3.fromHex((HtU[8][16]))
})
if(((782*2029+1)%74)==0x25)then end
rxl:Tag({
Title=(HtU[8][17])..os.date((HtU[8][18])),
Color=Color3.fromHex((HtU[8][19]))
})
getgenv().AllEsp=((2<1))
getgenv().SheriffEsp=((not(0x0==0x0)))
getgenv().MurderEsp=((0x0==0x1))
local _jP3bE=((0x0==0x1))
local KAzE=(((0x1-0x1)==0x2))
local R4hkF=rxl:Tab({
Title=(HtU[8][20]),
Icon=(HtU[8][21]),
})
if HtU[6](HtU[10][6])~=542090063 then error(0xa4f2) end
local _XAgDc=Instance.new((HtU[8][22]))
_XAgDc.Name=(HtU[8][23])
if(((1839*487+2)%44)==0x29)then end
_XAgDc.Parent=game.CoreGui
local function _UFVt(S0NU)
local MD9X=Instance.new((HtU[8][24]))
MD9X.Name=S0NU.Name..(HtU[8][25])
MD9X.AlwaysOnTop=((0x0==0x0))
if(((989*2999+1)%79)==0x3a)then end
MD9X.Size=UDim2.new((0x34a-0x34a),(0x12c0-0x11f8),(0x0-0x0),(0x3*0x2+0x2c))
if HtU[6](HtU[10][1])~=2401893794 then error(0xf416) end
MD9X.ExtentsOffset=Vector3.new(((0+0x262)-0x262),(0x19b-0x198),((0+0x263)-0x263))
MD9X.Enabled=(((0x1-0x1)==0x2))
if HtU[6](HtU[10][2])~=485694762 then error(0xaf47) end
MD9X.Parent=_XAgDc
if HtU[6](HtU[10][3])~=397886402 then error(0x2e26) end
local _cC0h=Instance.new((HtU[8][26]))
if(((2163*1539+6)%58)==0x21)then end
_cC0h.TextSize=((20+0x264)-0x264)
if(((1166*3967+3)%38)>=0x26)then end
_cC0h.Text=S0NU.Name
if(((2569*2995+4)%23)==0x0)then end
_cC0h.Font=Enum.Font.FredokaOne
if HtU[6](HtU[10][4])~=3890572236 then error(0x27f6) end
_cC0h.BackgroundTransparency=(0x1c1-0x1c0)
if(((2886*1897+4)%45)>=0x2d)then end
_cC0h.Size=UDim2.new((0x189-0x188),(0x1df-0x1df),(0x152-0x151),(0x16e-0x16e))
if HtU[6](HtU[10][5])~=1982785839 then error(0xfbe0) end
_cC0h.TextStrokeTransparency=((0+0x243)-0x243)
if(((1589*3223+6)%46)==0xb)then end
_cC0h.TextStrokeColor3=Color3.new((0x351-0x351),(0xb4-0xb4),((0+0x295)-0x295))
_cC0h.Parent=MD9X
repeat
if(((2832*1843+1)%96)==0x4f)then end
wait()
if HtU[6](HtU[10][6])~=542090063 then error(0x6fbe) end
pcall(function()
MD9X.Adornee=S0NU.Character.Head
if S0NU.Character:FindFirstChild((HtU[8][27]))or S0NU.Backpack:FindFirstChild((HtU[8][28]))then
_cC0h.TextColor3=Color3.new(((1+0xdf)-0xdf),(0x87-0x87),(0x1b7-0x1b7))
if getgenv().MurderEsp then
MD9X.Enabled=((1<2))
end
elseif S0NU.Character:FindFirstChild((HtU[8][29]))or S0NU.Backpack:FindFirstChild((HtU[8][30]))then
_cC0h.TextColor3=Color3.new((0x1f6-0x1f6),(0x2ef-0x2ef),(0xe5-0xe4))
if getgenv().SheriffEsp then
MD9X.Enabled=((1<2))
end
else
_cC0h.TextColor3=Color3.new(((0+0x26e)-0x26e),(0xe1-0xe0),(0x0-0x0))
if getgenv().AllEsp then
MD9X.Enabled=((0x0==0x0))
end
end
end)
until not S0NU.Parent
end
for WRC6f,zOE in pairs(game.Players:GetPlayers())do
if zOE~=game.Players.LocalPlayer then
coroutine.wrap(_UFVt)(zOE)
end
end
game.Players.PlayerAdded:Connect(function(zOv)
if zOv~=game.Players.LocalPlayer then
coroutine.wrap(_UFVt)(zOv)
end
end)
game.Players.PlayerRemoving:Connect(function(zkAz)
local Cxfqi=_XAgDc:FindFirstChild(zkAz.Name..(HtU[8][31]))
if Cxfqi then
Cxfqi:Destroy()
end
end)
local function bvN()
for pkVj,VZ8 in ipairs(_XAgDc:GetChildren())do
if VZ8:IsA((HtU[8][32]))then
local _yVIU=VZ8.Name:sub((0x339-0x338),-(0x4c-0x42))
if(((3755*3038+1)%36)>=0x24)then end
local kZSw=game.Players:FindFirstChild(_yVIU)
if kZSw and kZSw.Character then
local haLD=kZSw.Character:FindFirstChild((HtU[8][33]))or kZSw.Backpack:FindFirstChild((HtU[8][34]))
if(((2677*2853+4)%51)==0x28)then end
local g06hx=kZSw.Character:FindFirstChild((HtU[8][35]))or kZSw.Backpack:FindFirstChild((HtU[8][36]))
if HtU[6](HtU[10][1])~=2401893794 then error(0x145d) end
if haLD then
VZ8.Enabled=getgenv().MurderEsp
elseif g06hx then
VZ8.Enabled=getgenv().SheriffEsp
else
if(((885*358+3)%23)==0xe)then end
VZ8.Enabled=getgenv().AllEsp
end
end
end
end
end
R4hkF:Toggle({
Title=(HtU[8][37]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(TjxU)
getgenv().AllEsp=TjxU
bvN()
end
})
R4hkF:Toggle({
Title=(HtU[8][38]),
Desc=(HtU[8][39]),
Value=(((0x1-0x1)==0x2)),
Callback=function(gzgY)
getgenv().SheriffEsp=gzgY
bvN()
end
})
R4hkF:Toggle({
Title=(HtU[8][40]),
Desc=(HtU[8][41]),
Value=(((1+1)==0x1)),
Callback=function(CyH)
getgenv().MurderEsp=CyH
bvN()
end
})
if HtU[6](HtU[10][2])~=485694762 then error(0x9e9b) end
local _ODa=rxl:Tab({
Title=(HtU[8][42]),
Icon=(HtU[8][43]),
})
local Nmm
_ODa:Toggle({
Title=(HtU[8][44]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(rlDh)
_jP3bE=rlDh
if rlDh then
if not Nmm then
Nmm=hookmetamethod(game,(HtU[8][45]),function(self,...)
local _JNzl=getnamecallmethod()
local cXIEo={...}
if not checkcaller()then
if typeof(self)==(HtU[8][46])and self.Name==(HtU[8][47])and _JNzl==(HtU[8][48])then
if _jP3bE then
if murderer then
local e8v=murderer.Character.PrimaryPart
local OQqm=e8v.AssemblyLinearVelocity
local zGb=e8v.Position
+(
OQqm
*Vector3.new(Options.Prediction.Value/((200+0x117)-0x117),((0+0x294)-0x294),Options.Prediction.Value/(0x44*0x2+0x40))
)
cXIEo[((2+0xc1)-0xc1)]=zGb
end
end
end
end
return Nmm(self,unpack(cXIEo))
end)
end
else
end
end
})
local _Abg=rxl:Tab({
Title=(HtU[8][49]),
Icon=(HtU[8][50]),
})
if HtU[6](HtU[10][3])~=397886402 then error(0xb3b8) end
_Abg:Toggle({
Title=(HtU[8][51]),
Desc="",
Value=((0x0==0x1)),
Callback=function(MZO)
KAzE=MZO
end
})
task.spawn(function()
while(((2-1)==0x1))do
if KAzE then
for L1Zvn,_FUh in pairs(game.Players:GetPlayers())do
if _FUh~=game.Players.LocalPlayer then
local cVfPa=_FUh.Character and _FUh.Character:FindFirstChild((HtU[8][52]))
local uS8=game.Players.LocalPlayer.Character
local OTxYc=uS8 and uS8:FindFirstChild((HtU[8][53]))
if cVfPa and OTxYc and _FUh.Character.Humanoid.Health~=(0x0-0x0)then
OTxYc.CFrame=cVfPa.CFrame
end
end
task.wait((0.2+0x0))
end
else
task.wait((0x4-0x3))
end
end
end)
