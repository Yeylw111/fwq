--[[ This file is protected by ylw ]]
local OyV={}
OyV[1],OyV[2],OyV[3]=string.byte,string.char,table.concat
OyV[4]=(function()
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
OyV[6]=function(s)
local h=0
for i=1,#s do h=(h*131+OyV[1](s,i))%0x100000000 end
return h%0x100000000
end
OyV[5]={}
do local t="tebDWXRYqszfGVAc" for i=1,#t do OyV[5][OyV[1](t,i)]=i-1 end end
OyV[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=OyV[2](OyV[4](OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=OyV[2]((OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=OyV[4](OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)],(k*j)%256) o[j]=OyV[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=OyV[2]((OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=OyV[2](OyV[4](OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=OyV[5][OyV[1](s,i*2-1)]*16+OyV[5][OyV[1](s,i*2)] o[j]=OyV[2]((255-((e-(k+j*9)%256))%256)) end
end
return OyV[3](o)
end
OyV[9]=function(_XY,_Fq,...)
local l6={}
local CSW=0
local _lF={...}
local _YXA=1
while _YXA<=#_XY do
local _lkZ=_XY[_YXA]
if _lkZ==13 then _YXA=_YXA+1 CSW=CSW+1 l6[CSW]=_Fq[_XY[_YXA]]
elseif _lkZ==1 then _YXA=_YXA+1 CSW=CSW+1 l6[CSW]=_lF[_XY[_YXA]]
elseif _lkZ==12 then CSW=CSW-1 l6[CSW]=l6[CSW]+l6[CSW+1]
elseif _lkZ==10 then CSW=CSW-1 l6[CSW]=l6[CSW]-l6[CSW+1]
elseif _lkZ==8 then CSW=CSW-1 l6[CSW]=l6[CSW]*l6[CSW+1]
elseif _lkZ==18 then CSW=CSW-1 l6[CSW]=l6[CSW]/l6[CSW+1]
elseif _lkZ==19 then CSW=CSW-1 l6[CSW]=l6[CSW]%l6[CSW+1]
elseif _lkZ==4 then CSW=CSW-1 l6[CSW]=l6[CSW]//l6[CSW+1]
elseif _lkZ==7 then CSW=CSW-1 l6[CSW]=l6[CSW]^l6[CSW+1]
elseif _lkZ==5 then CSW=CSW-1 l6[CSW]=l6[CSW]..l6[CSW+1]
elseif _lkZ==11 then CSW=CSW-1 l6[CSW]=l6[CSW]==l6[CSW+1]
elseif _lkZ==3 then CSW=CSW-1 l6[CSW]=l6[CSW]~=l6[CSW+1]
elseif _lkZ==2 then CSW=CSW-1 l6[CSW]=l6[CSW]<l6[CSW+1]
elseif _lkZ==9 then CSW=CSW-1 l6[CSW]=l6[CSW]<=l6[CSW+1]
elseif _lkZ==14 then CSW=CSW-1 l6[CSW]=l6[CSW]>l6[CSW+1]
elseif _lkZ==15 then CSW=CSW-1 l6[CSW]=l6[CSW]>=l6[CSW+1]
elseif _lkZ==16 then l6[CSW]=-l6[CSW]
elseif _lkZ==6 then l6[CSW]=not l6[CSW]
elseif _lkZ==17 then l6[CSW]=#l6[CSW]
end
_YXA=_YXA+1
end
return l6[CSW]
end
do
local ok3,b=pcall(function() return OyV[1]("A",1)==65 and OyV[2](66)=="B" and OyV[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xef56) end
end
OyV[10]={"b16b5f6dfbd3b90de16fd","65000f122a1ff782103ee9","6bf673d22fc65230f","2087042c68a34f1818","7693303971b4dc","803958c6c6ac627dd2be0"}
if OyV[6](OyV[10][1])~=2919978920 or OyV[6](OyV[10][2])~=2469458270 or OyV[6](OyV[10][3])~=1077572307 or OyV[6](OyV[10][4])~=4252290466 or OyV[6](OyV[10][5])~=772212243 or OyV[6](OyV[10][6])~=1442993857 then error(0x3435) end
OyV[11]=loadstring or load
local _AJlV=(OyV[11])(game:HttpGet(((OyV[7]("VzVcXbbYWftARDGRtfGAebsbtfsAfDXbXAefcDVYsfzcYb",(0xf4),3)) .. (OyV[7]("GftzVRAbtcDfbYDYqzGcDbAXqAXARbsRWAccbbqRsftAtb",(0xf4),3)) .. (OyV[7]("zfYcWDcbczfAbbsRfAfAcbRRzzYzzDARfzAAWbbbAfqAzb",(0xf4),3)))))()
local rx6nL=_AJlV:CreateWindow({
Title=((OyV[7]("AVtettcqzVAeAq",(0x5a),4))),
Icon=((OyV[7]("qfqWYeYs",(0xe5),4))),
Author=((OyV[7]("eYteXftYAVcD",(0x39),5))),
Folder=((OyV[7]("RYXWeWXDWcWWbW",(0xd1),2))),
Background=((OyV[7]("GeGbfYztzAVtVqbfYRYYXcXtDtDtYetceRAffGcsGqGDzfzDVtVcGzbYYcWfWAXDRRbWtbtYXbcqcbGbGbsezD",(0x9c),1)) .. (OyV[7]("GGVYzYzDcbqYsRRVYcDeWbXXbWDXDzDDeVAsAWGAGeVXzRftfAVcGGDebDebeztXYeRbXRWDWcfDfsVWVcVs",(0x9c),1))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x1464-0x1220),(0xb*0x29+0x9)),
Transparency=(0.0*1.0),
Theme=((OyV[7]("VARsbbXA",(0x1a),3))),
SideBarWidth=(0x16*0x9+0x2),
ScrollBarEnabled=((0x0==0x0)),
})
local _fUc=rx6nL.UIElements.Main
if(((744*1061+1)%97)==0x10)then end
if _fUc then
local HQcEs=Instance.new(((OyV[7]("cWAVcWVAVcVcVqVD",(0xcf),5))))
if OyV[6](OyV[10][1])~=2919978920 then error(0xf6c7) end
HQcEs.Name=((OyV[7]("eqzXbAfzbXebfzARftec",(0x3b),3)))
HQcEs.Thickness=(1.5*1.0)
if OyV[6](OyV[10][2])~=2469458270 then error(0xfe1a) end
HQcEs.Color=Color3.fromRGB(((60+0x7)-0x7),(0x14*0x2+0x6e),(0x1b*0x9+0xc))
if(((1486*2554+6)%61)>=0x3d)then end
HQcEs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local VI1B=Instance.new(((OyV[7]("GbfezzVtfzfqfqzcfDfW",(0x8e),4))))
VI1B.Name=((OyV[7]("ezeYeYtztRttARtqAeGqGqAs",(0x23),6)))
VI1B.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x241-0x241),Color3.fromRGB((0x1e0-0x118),(0x22c-0x141),(0x22dd-0x21de))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x25e-0x1e6),(0x33a-0x27c),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x618-0x5f0),(0x102-0x80),(0x169-0x6a))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x122)-0x122),(0x18b-0x145),(0x320-0x258))),
ColorSequenceKeypoint.new((0x17-0x16),Color3.fromRGB((0x2*0x2+0x4),(0xb4-0xa0),(0x141-0x105)))
})
VI1B.Enabled=((0x0==0x0))
VI1B.Offset=Vector2.new((0x0-0x0),(0x9-0x9))
HQcEs.Parent=_fUc
VI1B.Parent=HQcEs
if OyV[6](OyV[10][3])~=1077572307 then error(0xd911) end
task.spawn(function()
local p4YY=(0x2*0x2+0x24)
while _fUc and _fUc.Parent do
task.wait((0.01+0x0))
VI1B.Rotation=(VI1B.Rotation+p4YY*(0.1*1.0))%((360+0x21a)-0x21a)
end
end)
end
if OyV[6](OyV[10][4])~=4252290466 then error(0x240a) end
rx6nL:EditOpenButton({
Title=((OyV[7]("RWRYsYWqDGDYWY",(0x8b),6))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x50-0x40)),
StrokeThickness=((2+0x227)-0x227),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x100)-0x100),(0x14*0x2+0xc3),(0x7b*0x2+0x9))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x762-0x708),(0x3*0x38+0x2),((255+0x1b4)-0x1b4))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x80)-0x80),(0x1054-0xfe6),(0x334-0x235))),
ColorSequenceKeypoint.new((0x292-0x291),Color3.fromRGB((0x28-0x1e),(0x5*0x2+0x14),(0x147-0xf7)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if OyV[6](OyV[10][5])~=772212243 then error(0x857b) end
rx6nL:Tag({
Title=((OyV[7]("WfYGbGtzRX",(0x78),2)) .. (OyV[7]("qtDfDeRfbe",(0x78),2)) .. (OyV[7]("XDWGYDDGbV",(0x78),2)) .. (OyV[7]("DReWRR",(0x78),2))),
Color=Color3.fromHex(((OyV[7]("qVzfsXzeqfsYqe",(0x91),4))))
})
rx6nL:Tag({
Title=((OyV[7]("sGseWAtzbV",(0xd1),5))),
Color=Color3.fromHex(((OyV[7]("WVqczARGbbAtct",(0xc2),3))))
})
rx6nL:Tag({
Title=((OyV[7]("ccszzYzWGYVRqAAbDWRRtfeVqGAD",(0xd),1)))..os.date(((OyV[7]("XAVefqqYGbseAGfb",(0x6e),1)))),
Color=Color3.fromHex(((OyV[7]("RXXsXtWsWGWbWA",(0x69),6))))
})
local aGH=rx6nL:Tab({
Title=((OyV[7]("qYfqWzqzsRDbqVXceWDqDbcV",(0xd9),6))),
Icon=((OyV[7]("fWsRzt",(0xc1),4))),
})
aGH:Keybind({
Title=((OyV[7]("tbXcbXcVWs",(0x5b),2)) .. (OyV[7]("RDcYbGWAcD",(0x5b),2)) .. (OyV[7]("eXbeXYeGAY",(0x5b),2)) .. (OyV[7]("eDcqWY",(0x5b),2))),
Desc=((OyV[7]("qfcqARGWbezeDAcGGztf",(0x2e),3))),
Value=((OyV[7]("bYeReReRsXcYWRzRYRVX",(0xf0),3))),
Callback=function(yCoo)
rx6nL:Toggle()
end,
})
local _AFtO={
KillAura=((not(0x0==0x0))),
AutoChop=(((1+1)==0x1)),
AutoEat=((0x0==0x1)),
ChildESP=((0x0==0x1)),
ChestESP=((0x0==0x1)),
InstantInteract=((2<1))
}
if OyV[6](OyV[10][6])~=1442993857 then error(0x7faa) end
local THlS={}
if OyV[6](OyV[10][1])~=2919978920 then error(0x90f8) end
local _nLxDx=game:GetService(((OyV[7]("qfqWsWYfRzRAXz",(0xce),1))))
if OyV[6](OyV[10][2])~=2469458270 then error(0x1eaa) end
local jpE=game:GetService(((OyV[7]("eAbDDVDsbRbqDzDVtW",(0x23),5))))
local uMt1=game:GetService(((OyV[7]("tscGcAtq",(0x52),6)) .. (OyV[7]("tetfttce",(0x52),6)) .. (OyV[7]("teescccX",(0x52),6)) .. (OyV[7]("tAtfceAf",(0x52),6)) .. (OyV[7]("cX",(0x52),6))))
local _IOKL=game:GetService(((OyV[7]("AWVVGAfqfDfYGtsGqGzR",(0xf0),6))))
local _l9HwH=game:GetService(((OyV[7]("WsXWXGDqbW",(0xc),1)) .. (OyV[7]("YWWcWYDseV",(0xc),1)) .. (OyV[7]("RfWsXADtDs",(0xc),1)) .. (OyV[7]("WzWDWeDRbW",(0xc),1)) .. (OyV[7]("YzWD",(0xc),1))))
if(((77*2897+4)%47)==0x20)then end
local IPZ=_nLxDx.LocalPlayer
if OyV[6](OyV[10][3])~=1077572307 then error(0xf9e5) end
local B9m7=IPZ.Character or IPZ.CharacterAdded:Wait()
if(((1240*665+1)%85)==0x4e)then end
local C3eW
local jxn
if OyV[6](OyV[10][4])~=4252290466 then error(0x6c38) end
local function qIPU5()
if not C3eW then
C3eW=require(IPZ:WaitForChild(((OyV[7]("efbbDtbVDbbqtAtDeetceseqeG",(0xa4),5)))):WaitForChild(((OyV[7]("DsXVXXWGXtXe",(0x5),4)))))
if OyV[6](OyV[10][5])~=772212243 then error(0xd081) end
jxn=C3eW and C3eW.Events and C3eW.Events.RequestConsumeItem
end
if OyV[6](OyV[10][6])~=1442993857 then error(0x50e0) end
return C3eW,jxn
end
local function _tSdNI(zcwBj)
if(((2732*2732+1)%64)>=0x40)then end
local _SZLXq,T7go2=qIPU5()
if(((3821*407+2)%56)==0x31)then end
if not T7go2 then return end
if OyV[6](OyV[10][1])~=2919978920 then error(0x50ac) end
if not uMt1:FindFirstChild(((OyV[7]("fRGbGXGDzefVfDfesfsGsX",(0x99),4))))then return end
if OyV[6](OyV[10][2])~=2469458270 then error(0xdbe6) end
zcwBj.Parent=uMt1.TempStorage
local ddIdA,_qAx=pcall(function()
return T7go2:InvokeServer(zcwBj)
end)
if OyV[6](OyV[10][3])~=1077572307 then error(0x5c64) end
if ddIdA and _qAx and _qAx.Success then
end
end
if(((1512*3480+1)%69)==0x7)then end
local NBpEs
local LAL,_LKBDT,_F4y=((0+0x14f)-0x14f),(0x0-0x0),((0+0x1fc)-0x1fc)
_IOKL.Heartbeat:Connect(function()
local LbJ=tick()
if _AFtO.InstantInteract then
if not NBpEs then
NBpEs=_l9HwH.PromptButtonHoldBegan:Connect(function(_n6vs)
_n6vs.HoldDuration=(0x0-0x0)
end)
end
else
if NBpEs then
NBpEs:Disconnect()
NBpEs=nil
end
end
if _AFtO.KillAura and LbJ-LAL>=(0.7+0x0)then
LAL=LbJ
if B9m7 and B9m7:FindFirstChild(((OyV[7]("XeRYRbXzDeWXWVDAWeDX",(0xfe),4))))then
local GQS=B9m7.ToolHandle.OriginalItem.Value
if GQS and({[((OyV[7]("sRtYXWtbqRWRfW",(0x40),3)))]=((not(0x1==0x0))),[((OyV[7]("GAcsGGVWsVqfzcqe",(0x7c),1)))]=((not(0x1==0x0))),[((OyV[7]("cAGtVRVYGf",(0xd5),5)))]=((1<2)),[((OyV[7]("GGYqXYWbXtzGVs",(0x5d),3)))]=(((0x1+0x0)==0x1)),[((OyV[7]("tqAGAGtGbRVqGRfGAt",(0x1a),6)))]=((0x0==0x0))})[GQS.Name]then
for _ZzbYQ,Tp3I in next,jpE.Characters:GetChildren()do
if Tp3I:IsA(((OyV[7]("AtVcVYVDVX",(0x55),5))))and Tp3I:FindFirstChild(((OyV[7]("tfDDbWbVbeDV",(0xa0),5)) .. (OyV[7]("bzbbefbDbtbR",(0xa0),5)) .. (OyV[7]("eDbYDfDq",(0xa0),5))))and Tp3I:FindFirstChild(((OyV[7]("WYYfReWzYAYsWqXYXDWcXcWD",(0x6),5))))then
if(B9m7.HumanoidRootPart.Position-Tp3I.HumanoidRootPart.Position).Magnitude<=(0x26*0x2+0x18)then
uMt1:WaitForChild(((OyV[7]("YYqXqqqXqXYeWGYqRbRRRYRe",(0xd6),4)))):WaitForChild(((OyV[7]("cfVDzRfzzYsestRf",(0xa2),1)) .. (OyV[7]("GqVsqRfWqssXsAYA",(0xa2),1)))):InvokeServer(Tp3I,GQS,(((0x1+0x0)==0x1)),B9m7.HumanoidRootPart.CFrame)
end
end
end
end
end
end
if _AFtO.AutoChop and LbJ-_LKBDT>=(0.7+0x0)then
_LKBDT=LbJ
if B9m7 and B9m7:FindFirstChild(((OyV[7]("qVYVYGRsRVYVXtWWDfWV",(0x99),6))))then
local _MW48Z=B9m7.ToolHandle.OriginalItem.Value
if _MW48Z and({[((OyV[7]("ebbceqYbsbcARq",(0x9c),3)))]=((1<2)),[((OyV[7]("qzzqftqGqtGqzzsRsW",(0xeb),5)))]=((0x0==0x0)),[((OyV[7]("zRVXzteWsAbGeftz",(0x9e),3)))]=((1<2))})[_MW48Z.Name]then
local function Btj(_fjhQm)
for _wA8,_URy in next,_fjhQm:GetChildren()do
task.wait((0.1*1.0))
if _URy:IsA(((OyV[7]("qXYYRcYDWz",(0xf6),2))))and({[((OyV[7]("eWqDWcfAqGAYYbXetGXq",(0x6d),3)))]=(((2-1)==0x1)),[((OyV[7]("WfXtWtWVRsWYXRtX",(0xe),5)))]=((0x0==0x0)),[((OyV[7]("XAYYRXRtDqXzXDes",(0xf1),4)))]=((not(0x1==0x0))),[((OyV[7]("zcqGRWReWXRDRzbD",(0xfc),5)))]=((1<2))})[_URy.Name]and _URy:FindFirstChild(((OyV[7]("GYADAsGbVtGVGzGcGffYfcff",(0x7c),4))))then
local qeez=_URy:FindFirstChild(((OyV[7]("DVDsDsbctz",(0xaf),2))))or _URy:FindFirstChild(((OyV[7]("tcDYbzes",(0x34),4)) .. (OyV[7]("DXDebReG",(0x34),4)) .. (OyV[7]("esDebGbG",(0x34),4)) .. (OyV[7]("eYbDbcbG",(0x34),4))))or _URy.PrimaryPart
if qeez and(B9m7.HumanoidRootPart.Position-qeez.Position).Magnitude<=(0xd48-0xce4)then
uMt1:WaitForChild(((OyV[7]("sDzezWzezeqVRqsWYAqbqDYV",(0xba),4)))):WaitForChild(((OyV[7]("VbAqADVfzAGR",(0x7d),4)) .. (OyV[7]("AfVzVfVWfsGY",(0x7d),4)) .. (OyV[7]("AqVAVYAD",(0x7d),4)))):InvokeServer(_URy,_MW48Z,((1<2)),B9m7.HumanoidRootPart.CFrame)
end
end
end
end
Btj(jpE.Map.Foliage)
Btj(jpE.Map.Landmarks)
end
end
end
if _AFtO.AutoEat and LbJ-_F4y>=(0xa*0x1+0x0)then
_F4y=LbJ
if B9m7 and B9m7:FindFirstChild(((OyV[7]("bzqWcAfqzDcA",(0x7a),3)) .. (OyV[7]("sfsWeAWffbAG",(0x7a),3)) .. (OyV[7]("zcWsAbYc",(0x7a),3))))then
local _xsuj9=(((1+1)==0x1))
for SA8el,hDtRt in pairs(jpE.Items:GetChildren())do
if hDtRt:IsA(((OyV[7]("szqfsXsfRY",(0xca),1))))and({[((OyV[7]("GtVsAXAtVqVq",(0x7e),4)))]=(((0x1+0x0)==0x1)),[((OyV[7]("cYAsAbGAzW",(0x5b),2)))]=((1<2)),[((OyV[7]("bbeDcfAXGRVG",(0x62),1)))]=(((0x1-0x1)==0x2)),[((OyV[7]("DDbXbGbWezcefVczcWcDctAsfR",(0x6c),2)))]=((1<2)),[((OyV[7]("bctbVsWVft",(0x85),3)))]=(((0x1-0x1)==0x2)),[((OyV[7]("VAsGczqsGXetYbttGARGWzAz",(0xde),3)))]=((0x0==0x0))})[hDtRt.Name]then
local EeZ=hDtRt:FindFirstChild(((OyV[7]("tteWeGtVettW",(0x43),4))))or hDtRt.PrimaryPart
if EeZ and(EeZ.Position-B9m7.HumanoidRootPart.Position).Magnitude<((25+0xd5)-0xd5)then
_xsuj9=(((2-1)==0x1))
_tSdNI(hDtRt)
break
end
end
end
if not _xsuj9 then
_AJlV:Notify({Title=((OyV[7]("ceVWetfbzzcz",(0xd),2))),Content=((OyV[7]("eYeXGbqYqWfWXDWXzbXDRYsD",(0x16),4)) .. (OyV[7]("RfRXGeRVYefXRzRezWWeXG",(0x16),4))),Duration=(0x5*0x1+0x0)})
end
end
end
if _AFtO.ChestESP or _AFtO.ChildESP then
update99NightESP()
end
end)
local ffPRI={}
local function _ZAf(FDSwR,_QkwQs)
if OyV[6](OyV[10][4])~=4252290466 then error(0x41b6) end
local iim=FDSwR:FindFirstChild(((OyV[7]("AzVzVezq",(0x95),1)) .. (OyV[7]("GGGtVXzV",(0x95),1)) .. (OyV[7]("ctGtVDfV",(0x95),1)) .. (OyV[7]("cbGAGAfV",(0x95),1))))or FDSwR.PrimaryPart or FDSwR:FindFirstChildWhichIsA(((OyV[7]("tcDqAtGqcbWGWWtV",(0x29),3))))
if(((3730*2226+2)%87)>=0x57)then end
if not iim or ffPRI[FDSwR]then return end
local _CJ7Q=Instance.new(((OyV[7]("eteXAtcRcVAXAGVqVfVWGzsG",(0x53),2))))
if(((3788*29+6)%45)>=0x2d)then end
_CJ7Q.Adornee=iim
if(((2614*1159+6)%75)>=0x4b)then end
_CJ7Q.Size=UDim2.new(((0+0x278)-0x278),((100+0x325)-0x325),(0x1a4-0x1a4),((100+0x2cb)-0x2cb))
if(((3706*3197+1)%75)>=0x4b)then end
_CJ7Q.StudsOffset=Vector3.new((0x1fe-0x1fe),(0x39-0x36),(0xc4-0xc4))
if OyV[6](OyV[10][5])~=772212243 then error(0x8921) end
_CJ7Q.AlwaysOnTop=((0x0==0x0))
if OyV[6](OyV[10][6])~=1442993857 then error(0x7fe4) end
_CJ7Q.Parent=iim
_CJ7Q.Enabled=((not(0x1==0x0)))
if(((2641*1348+2)%86)>=0x56)then end
local oQkf=Instance.new(((OyV[7]("AcXAGeVtReGDAWeWRW",(0x21),3))))
if(((3151*2419+3)%13)==0x2)then end
oQkf.Text=(OyV[9])({1,1,13,1,13,2,5,5},{((OyV[7]("VR",(0xcf),1))),((OyV[7]("bRYf",(0x78),3)))},_QkwQs)
oQkf.Size=UDim2.new((0x107-0x106),(0x292-0x292),((0+0x1d1)-0x1d1),(0x5c8-0x5a0))
oQkf.Position=UDim2.new((0x326-0x326),(0x11e-0x11e),(0x0-0x0),(0x93-0x93))
if OyV[6](OyV[10][1])~=2919978920 then error(0xe7af) end
oQkf.BackgroundTransparency=(0x2d-0x2c)
if OyV[6](OyV[10][2])~=2469458270 then error(0x16a1) end
oQkf.TextColor3=Color3.new((0x203-0x202),((1+0xab)-0xab),(0x4-0x3))
if(((1603*3213+2)%21)==0x0)then end
oQkf.TextStrokeTransparency=(0.3+0x1-0x1)
oQkf.Font=Enum.Font.GothamBold
if OyV[6](OyV[10][3])~=1077572307 then error(0xebc5) end
oQkf.TextSize=(0x2*0x2+0xa)
oQkf.Parent=_CJ7Q
if OyV[6](OyV[10][4])~=4252290466 then error(0xae96) end
if _QkwQs:match(((OyV[7]("zYsssfYqRG",(0xd7),1))))then
local _SGVwW=Instance.new(((OyV[7]("qRcRbRYRtWYRcRcRsRDW",(0xa0),3))))
_SGVwW.Position=UDim2.new((0x39-0x39),((20+0x32f)-0x32f),(0x0-0x0),((40+0x198)-0x198))
if(((2522*2015+6)%14)==0xa)then end
_SGVwW.Size=UDim2.new((0xad-0xad),(0x24c-0x210),(0x0-0x0),(0xd*0x2+0x22))
if OyV[6](OyV[10][5])~=772212243 then error(0xd6f8) end
_SGVwW.Image=((OyV[7]("ccXYYVzWGzzbWqst",(0xb7),3)) .. (OyV[7]("VfqbXsRebAqRbqbe",(0xb7),3)) .. (OyV[7]("VfebXsztfcYRRVVW",(0xb7),3)))
if OyV[6](OyV[10][6])~=1442993857 then error(0xfe32) end
_SGVwW.BackgroundTransparency=((1+0x93)-0x93)
if OyV[6](OyV[10][1])~=2919978920 then error(0x5853) end
_SGVwW.Parent=_CJ7Q
end
ffPRI[FDSwR]={gui=_CJ7Q,label=oQkf,image=image}
end
if(((767*51+3)%63)==0x9)then end
local function _R82()
local iot=IPZ.Character
if OyV[6](OyV[10][2])~=2469458270 then error(0x2836) end
if not iot or not iot:FindFirstChild(((OyV[7]("cReAeett",(0x4d),4)) .. (OyV[7]("eGeqtVtD",(0x4d),4)) .. (OyV[7]("tteqeDeD",(0x4d),4)) .. (OyV[7]("cAtzeReD",(0x4d),4))))then return end
local _jZN=iot.HumanoidRootPart.Position
if(((2849*2127+1)%45)==0xb)then end
for VHOl,_fy3Y in pairs(ffPRI)do
if not VHOl.Parent or not VHOl:IsDescendantOf(workspace)then
_fy3Y.gui:Destroy()
if(((1423*3834+5)%33)>=0x21)then end
ffPRI[VHOl]=nil
else
local njg=VHOl:FindFirstChild(((OyV[7]("YbDbDstt",(0x2d),1)) .. (OyV[7]("XWbqDVtX",(0x2d),1)) .. (OyV[7]("RqbqDfeX",(0x2d),1)) .. (OyV[7]("RzbRbReX",(0x2d),1))))or VHOl.PrimaryPart or VHOl:FindFirstChildWhichIsA(((OyV[7]("DfeVtGAYVXAscscz",(0xbb),5))))
if(((2910*1474+2)%92)>=0x5c)then end
if njg then
local ceicD=(_jZN-njg.Position).Magnitude
_fy3Y.label.Text=_fy3Y.label.Text:match(((OyV[7]("GAsDsWqAqXYGqtYzXb",(0x8b),4))))..((OyV[7]("YY",(0xbd),5)))..math.floor(ceicD)..((OyV[7]("eW",(0x3b),5)))
end
end
end
if(((1789*3038+2)%76)==0x18)then end
if _AFtO.ChestESP then
for hrKs,hyl in next,jpE.Items:GetChildren()do
if hyl.Name:match(((OyV[7]("AtttcqtecV",(0x5e),4))))and hyl:IsA(((OyV[7]("qYRbReAGVs",(0xd),3))))and not table.find(THlS,hyl)and hyl:FindFirstChild(((OyV[7]("WYXRXsXs",(0x1),4))))and not ffPRI[hyl]then
_ZAf(hyl,((OyV[7]("fcqDRVfbYWYb",(0x21),4))))
end
end
end
if _AFtO.ChildESP then
for gla9,_AhvlF in next,jpE.Characters:GetChildren()do
if table.find({((OyV[7]("bWRDYAzVXzfDfDttqGYs",(0xbd),3))),((OyV[7]("eeczftzRRGstXGXcAXYzqb",(0x46),3))),((OyV[7]("eVDfbWbAYVbDtftctXtqXV",(0x27),5))),((OyV[7]("DYeecbctzYGsAXcscccbzz",(0xbc),5))),((OyV[7]("sXfXfXfeXVqDsGsb",(0xaa),4))),((OyV[7]("VYVXVtYAGXfXfWzDzVsc",(0x2d),2))),((OyV[7]("RADeDRbcbVRGbWDfDe",(0x1d),5))),((OyV[7]("tGbXbGDGDbYRebDXDf",(0xa2),5))),((OyV[7]("qfqcYVqWYs",(0x7),2)))},_AhvlF.Name)and _AhvlF:FindFirstChild(((OyV[7]("cAbRestq",(0x45),4)) .. (OyV[7]("bWbteXtf",(0x45),4)) .. (OyV[7]("tqbtefef",(0x45),4)) .. (OyV[7]("tRebeAef",(0x45),4))))and not table.find(THlS,_AhvlF)and not ffPRI[_AhvlF]then
_ZAf(_AhvlF,((OyV[7]("stbcbRYstWbR",(0x68),1))))
end
end
end
end
local function nebCA(gUK)
_AFtO.ChestESP=gUK
if OyV[6](OyV[10][3])~=1077572307 then error(0x261f) end
_AFtO.ChildESP=gUK
if(((424*1646+2)%48)==0x1)then end
if gUK then
_R82()
else
for Kwklt,_aLTK in pairs(ffPRI)do
_aLTK.gui:Destroy()
end
ffPRI={}
end
end
aGH:Toggle({
Title=((OyV[7]("sDectcYzbeeqbRXXXWtVYszf",(0x68),1))),
Desc=((OyV[7]("WAARbtbWzt",(0x2e),3)) .. (OyV[7]("fqtDGDDbzW",(0x2e),3)) .. (OyV[7]("zAbeeWAYXR",(0x2e),3)) .. (OyV[7]("fcVRsDzYzt",(0x2e),3)) .. (OyV[7]("eDbeebAR",(0x2e),3))),
Value=((2<1)),
Callback=function(sg6)
_AFtO.KillAura=sg6
end
})
aGH:Toggle({
Title=((OyV[7]("ffXXYDzsWsRbsGXtDqqGWebV",(0x28),4))),
Desc=((OyV[7]("GDYDzsfAXzqGzRDG",(0x1c),6)) .. (OyV[7]("YfVRfqXczcYzWssY",(0x1c),6)) .. (OyV[7]("fffARffYscXtsGRX",(0x1c),6))),
Value=((0x0==0x1)),
Callback=function(_Q42v)
_AFtO.AutoChop=_Q42v
end
})
if(((537*1143+6)%13)>=0xd)then end
aGH:Toggle({
Title=((OyV[7]("DVXcYeDfRfWGtcXXYResXtRs",(0x69),5))),
Desc=((OyV[7]("sbYbqGtAVRVtXz",(0xd4),3)) .. (OyV[7]("DYYRRGGsAbstVV",(0xd4),3)) .. (OyV[7]("XRRtXzzsWRDRGV",(0xd4),3))),
Value=(((1+1)==0x1)),
Callback=function(_kttLm)
_AFtO.AutoEat=_kttLm
end
})
aGH:Toggle({
Title=((OyV[7]("DzRWfRbVqfYbeDtVtARRbesz",(0xe4),3))),
Desc=((OyV[7]("WXtWDYbGXfXt",(0x95),1)) .. (OyV[7]("WYteDtbcXAYD",(0x95),1)) .. (OyV[7]("WWbRDGbcWzRz",(0x95),1)) .. (OyV[7]("WReXbAbGXGWf",(0x95),1))),
Value=((0x0==0x1)),
Callback=function(yvO)
_AFtO.InstantInteract=yvO
end
})
local _M03=rx6nL:Tab({
Title=((OyV[7]("AcAYWscstAbc",(0x44),2))),
Icon=((OyV[7]("AftcVebW",(0x73),3))),
})
if OyV[6](OyV[10][4])~=4252290466 then error(0x495a) end
local dpGot=Vector3.new((0.189+0x0),(7.831+0x1-0x1),-(0.341+0x1-0x1))
if(((1114*1310+3)%91)==0x1)then end
local function _Z0t(MDhOp)
local _S0Y={}
if OyV[6](OyV[10][5])~=772212243 then error(0xe22d) end
local pBXRq={((OyV[7]("GAVfVszWzX",(0x95),1))),((OyV[7]("XcXYXXXtDs",(0x9),1))),((OyV[7]("cGAcAtAqfRVRGtzX",(0x51),2))),((OyV[7]("RWYYYXRzXVDVRDWcXbXD",(0xee),4)))}
if(((2486*2707+4)%32)>=0x20)then end
for _JtN,_JWYn in ipairs(pBXRq)do
local _oCOH=workspace:FindFirstChild(_JWYn)
if _oCOH then
for DRR8,_sFN in ipairs(_oCOH:GetDescendants())do
if _sFN.Name==MDhOp and _sFN:IsA(((OyV[7]("scseqsqVRW",(0x10),2))))then
local _nHk=_sFN.PrimaryPart or _sFN:FindFirstChild(((OyV[7]("sWssszRR",(0x17),2)) .. (OyV[7]("sYsXsWqG",(0x17),2)) .. (OyV[7]("zYsfsWYt",(0x17),2)) .. (OyV[7]("zYsAqRRA",(0x17),2))))
if _nHk then
table.insert(_S0Y,{model=_sFN,part=_nHk})
end
end
end
end
end
if(((3876*3606+2)%20)==0x5)then end
return _S0Y
end
local function Yb2k(_cyfv,EquK)
if(((2869*2943+5)%83)==0x4e)then end
local _hpa=B9m7
if not _hpa then return end
local _OeA=_Z0t(_cyfv)
if#_OeA==((0+0x135)-0x135)then
return
end
if OyV[6](OyV[10][6])~=1442993857 then error(0x765b) end
local AtJ=nil
local J6yL=math.huge
local _Sncu=_hpa.PrimaryPart.Position
for _H6IZ,zmShl in ipairs(_OeA)do
local CleW=(zmShl.part.Position-_Sncu).Magnitude
if OyV[6](OyV[10][1])~=2919978920 then error(0xd5ff) end
if CleW<J6yL then
J6yL=CleW
if OyV[6](OyV[10][2])~=2469458270 then error(0x2482) end
AtJ=zmShl.part
end
end
if OyV[6](OyV[10][3])~=1077572307 then error(0x6aca) end
if AtJ then
_hpa:MoveTo(AtJ.Position+Vector3.new((0x202-0x202),(0x48-0x45),(0x12d-0x12d)))
end
end
local function Lp9()
if OyV[6](OyV[10][4])~=4252290466 then error(0xa01d) end
local _P2U=B9m7
if not _P2U then return end
if OyV[6](OyV[10][5])~=772212243 then error(0x3d25) end
_P2U:MoveTo(dpGot)
end
local function dqpL8(_aMjK,SvvRM)
if(((2765*2713+6)%75)>=0x4b)then end
local BfBV=B9m7
if not BfBV then
return
end
local _u9p=_Z0t(_aMjK)
if#_u9p==((0+0x293)-0x293)then
return
end
if(((2508*3065+1)%80)==0x4)then end
local kV3=BfBV.PrimaryPart.Position
local KVv=((5+0x28)-0x28)
local _EP8=(((2+0x264)-0x264)*math.pi)/#_u9p
for wOsyW,gaI in ipairs(_u9p)do
local hCe=(OyV[9])({1,1,1,2,8},{},_EP8,wOsyW)
local yLsM=math.cos(hCe)*KVv
local jJ2o=math.sin(hCe)*KVv
if OyV[6](OyV[10][6])~=1442993857 then error(0x7816) end
local _HzDU=kV3+Vector3.new(yLsM,(0x24a-0x24a),jJ2o)
if gaI.model:FindFirstChild(((OyV[7]("DYDYbqbfeYcY",(0xa8),2))))then
gaI.model.Handle.CFrame=CFrame.new(_HzDU)
elseif gaI.part then
gaI.part.CFrame=CFrame.new(_HzDU)
end
end
end
local qq6j={
{name=((OyV[7]("VfAqWf",(0x8f),3))),display=((OyV[7]("cYDqYRXWXVbW",(0x4a),3))),espColor=Color3.fromRGB((0x4*0x22+0x3),(0x9*0x7+0x6),((19+0xdf)-0xdf))},
{name=((OyV[7]("DzDRbzbebsDA",(0x79),6))),display=((OyV[7]("tXAcWtceVVbAAtffes",(0x2a),2))),espColor=Color3.fromRGB((0x22*0x2+0xbb),(0x19c8-0x1923),(0x0-0x0))},
{name=((OyV[7]("VDVeGqGGAR",(0x20),6))),display=((OyV[7]("VcXWtzRDAsDY",(0x59),3))),espColor=Color3.fromRGB((0x5a*0x2+0x4b),(0x182-0x182),(0xc9-0xc9))},
{name=((OyV[7]("WeYcYeXA",(0xf6),1))),display=((OyV[7]("qDARDcYWDcDc",(0x5e),1))),espColor=Color3.fromRGB((0x5b*0x2+0x49),(0x57*0x2+0x51),(0x1f3-0x1f3))},
{name=((OyV[7]("ReWbXbbeDbtzXeDqAzcR",(0x16),1))),display=((OyV[7]("tWtzGRXRAAYW",(0xea),3))),espColor=Color3.fromRGB((0x76-0x12),(0xe74-0xe10),(0x12*0x5+0xa))},
{name=((OyV[7]("YWXXXGbG",(0x9a),5))),display=((OyV[7]("fbqtVAsWRAGs",(0xdb),2))),espColor=Color3.fromRGB((0x28e-0x28e),(0x4a-0x4a),(0xbe-0xbe))},
{name=((OyV[7]("zfsGsDscYYDVqWYqYYWW",(0xfa),2))),display=((OyV[7]("GAzfXVqqsADA",(0x1f),6))),espColor=Color3.fromRGB((0xe*0x12+0x3),(0x2f5-0x21e),(0x328-0x328))},
{name=((OyV[7]("qDqYRcRYRqXzXAYDqVDqDReVWD",(0x81),6))),display=((OyV[7]("eRYsqqcAfDzfVqceGs",(0xe4),1))),espColor=Color3.fromRGB((0x3*0x2+0xf9),(0xe2-0xb0),((50+0x36f)-0x36f))},
{name=((OyV[7]("szGtzGzcXVYfsfsDsGsq",(0xaa),4))),display=((OyV[7]("seqfWsqzYtDt",(0xd),6))),espColor=Color3.fromRGB((0x20a-0x138),((180+0x17b)-0x17b),(0x287-0x1fb))},
{name=((OyV[7]("AWVWzecbssqtsqYXYfWGWWXVbcbt",(0x9e),1))),display=((OyV[7]("VezVRzsDzfWczbsfDX",(0x13),6))),espColor=Color3.fromRGB(((200+0xab)-0xab),(0x25*0x2+0x7e),(0xf7-0x2f))},
{name=((OyV[7]("DtAtcVqRAezezsfDqq",(0x72),1))),display=((OyV[7]("sfeWDXRceRDcRstAbc",(0xbd),5))),espColor=Color3.fromRGB(((150+0x1d6)-0x1d6),((150+0x60)-0x60),(0x16da-0x1644))},
{name=((OyV[7]("AXzVfYfbqAVqWWYcYbWD",(0xaa),1))),display=((OyV[7]("XDRsbbXcAzXWWAXYcRbqsRWq",(0x26),3))),espColor=Color3.fromRGB((0x15*0x7+0x3),(0x8*0x2+0x3b),(0x0-0x0))},
{name=((OyV[7]("XzRqYWRqRtRXWcXYtteGWDDADf",(0xf3),4))),display=((OyV[7]("zWsqRRfbqGWfYsRebVRRWGeX",(0xf2),6))),espColor=Color3.fromRGB((0x15d-0xc7),(0x67-0x1c),(0x2e8-0x2e8))},
{name=((OyV[7]("YGRzYRRtWetVXzWWDVDseV",(0xc3),2))),display=((OyV[7]("DDtzWGcVtsDRVfGzbX",(0x35),2))),espColor=Color3.fromRGB((0x2*0x2+0xbc),((192+0xf9)-0xf9),((192+0x2fd)-0x2fd))},
{name=((OyV[7]("ecqYtVGXRzXbsqWb",(0x67),3))),display=((OyV[7]("YARRDbRfXeez",(0xf7),6))),espColor=Color3.fromRGB((0x26*0x1+0x25),(0x1a1-0x156),((75+0x35)-0x35))},
{name=((OyV[7]("AqVqVXGsVY",(0x21),6))),display=((OyV[7]("cbsVcAcRebqz",(0xe4),3))),espColor=Color3.fromRGB(((75+0x2b5)-0x2b5),(0x7*0xa+0x5),(0x258-0x20d))},
{name=((OyV[7]("ebVAezDRDbbAfq",(0x9c),3))),display=((OyV[7]("DGWYRVDqDXXz",(0x6c),2))),espColor=Color3.fromRGB(((255+0x347)-0x347),(0x3b*0x2+0x7a),(0x6b3-0x5be))},
{name=((OyV[7]("tGtecVGY",(0x7d),2)) .. (OyV[7]("etteAVcY",(0x7d),2)) .. (OyV[7]("tXtYGAzW",(0x7d),2)) .. (OyV[7]("tVtXcWcq",(0x7d),2))),display=((OyV[7]("bWefAqDYbXGf",(0xa9),6))),espColor=Color3.fromRGB((0x2eb-0x1ec),(0x0-0x0),(0x0-0x0))},
{name=((OyV[7]("sRqWqcqs",(0xc7),1))),display=((OyV[7]("XYcect",(0x8b),4))),espColor=Color3.fromRGB((0x2d7-0x24c),((69+0x276)-0x276),(0x8*0x2+0x3))},
{name=((OyV[7]("RcRtXWRDseWYDYbRbeWD",(0x7c),6))),display=((OyV[7]("RGsWbcYqXeeXXADscfeqDRVG",(0xbd),6))),espColor=Color3.fromRGB((0xf*0x8+0x8),(0x3d1-0x351),((128+0x31)-0x31))},
{name=((OyV[7]("YDqRYAYD",(0xdf),4))),display=((OyV[7]("AXqWzt",(0xf5),1))),espColor=Color3.fromRGB((0x51*0x2+0x1e),(0x1c80-0x1bc0),(0xe40-0xd80))},
{name=((OyV[7]("fYRsRcYbXz",(0xe7),1))),display=((OyV[7]("VYfeYtGYscXW",(0x32),6))),espColor=Color3.fromRGB((0x38*0x2+0x30),(0x27d-0x22b),((45+0x71)-0x71))},
{name=((OyV[7]("sRsGsGYt",(0x15),2))),display=((OyV[7]("zqYqRWssbcDX",(0x3b),4))),espColor=Color3.fromRGB((0x2*0xa+0x0),(0x50-0x3c),(0xd9-0xc5))},
{name=((OyV[7]("zczYzGztfGVRYcYcYbRRqq",(0xc1),6))),display=((OyV[7]("WXtsbGbeWGYAtfXXsXcbqGsA",(0x93),1))),espColor=Color3.fromRGB((0x33a-0x33a),(0x8*0x2+0xef),(0x0-0x0))},
{name=((OyV[7]("GzAWAzAeAe",(0x43),5))),display=((OyV[7]("fRzGVAqVsYGY",(0xdb),2))),espColor=Color3.fromRGB(((210+0x377)-0x377),((180+0x1e1)-0x1e1),(0x34f-0x2c3))},
{name=((OyV[7]("ztsRYXRYttRAXbbADqtX",(0xdf),1))),display=((OyV[7]("YebsbcWYteesWGDWDXXeezeDXqRVXD",(0x4b),5))),espColor=Color3.fromRGB((0x31e-0x31e),((255+0x381)-0x381),((255+0x5c)-0x5c))},
{name=((OyV[7]("sAftscqVbRXtWqWWXRbDRX",(0xc5),1))),display=((OyV[7]("cfGDfsAs",(0xe8),4)) .. (OyV[7]("fYfcctsA",(0xe8),4)) .. (OyV[7]("sYcDfRzV",(0xe8),4)) .. (OyV[7]("cqffssDX",(0xe8),4))),espColor=Color3.fromRGB((0x325-0x325),(0x6*0x2a+0x3),(0x103-0x4))},
{name=((OyV[7]("VzscqAqqqtsGfRXsXeWGRR",(0xaa),6))),display=((OyV[7]("AffDzsVssDsf",(0xf8),4)) .. (OyV[7]("AzsqYVVssGsD",(0xf8),4)) .. (OyV[7]("AqzfqsbR",(0xf8),4))),espColor=Color3.fromRGB(((0+0x132)-0x132),((255+0x1ab)-0x1ab),(0x2d9-0x1da))},
{name=((OyV[7]("WtRzRfReXsbVtDXtWqDVeD",(0xc0),2))),display=((OyV[7]("zDAVVXsY",(0x3e),1)) .. (OyV[7]("AcAsqbAq",(0x3e),1)) .. (OyV[7]("GcfVGqVf",(0x3e),1)) .. (OyV[7]("zAcXcXWe",(0x3e),1))),espColor=Color3.fromRGB((0x128-0x128),((255+0x43)-0x43),(0x7c*0x2+0x7))},
{name=((OyV[7]("YGRAqDzXWVWXWeXV",(0x99),6))),display=((OyV[7]("VRAGeVVzVYtqfXVDcYsYqeVc",(0xf2),2))),espColor=Color3.fromRGB((0xcc-0xcc),(0x23f-0x140),((255+0x89)-0x89))},
{name=((OyV[7]("etczcWGsGzVbAsfVqzsW",(0x6e),1))),display=((OyV[7]("VXtXfGYcDbfXWWcsszqGzesD",(0xfd),3))),espColor=Color3.fromRGB((0x131-0x131),(0x7a*0x2+0xb),((255+0x187)-0x187))},
{name=((OyV[7]("bqtccWAVADzzARcscY",(0xbc),5))),display=((OyV[7]("YVsDGWqeYAzcYcRVsARVXqqs",(0x99),2))),espColor=Color3.fromRGB((0x0-0x0),(0x34*0x2+0x97),((255+0x140)-0x140))},
{name=((OyV[7]("AcsAVDGWDDWbcXfWeX",(0xa1),3))),display=((OyV[7]("DXGqGRbWGWfVeWVYGAtXGqzR",(0xae),4))),espColor=Color3.fromRGB((0x224-0x224),(0x4fb-0x3fc),(0x18*0xa+0xf))},
{name=((OyV[7]("GeVqzXfVfc",(0x9d),1))),display=((OyV[7]("tsRWRWtGRRYs",(0x6f),5))),espColor=Color3.fromRGB(((0+0x317)-0x317),((255+0x156)-0x156),(0x11*0x2+0xdd))}
}
_M03:Button({
Title=((OyV[7]("qYzqDsYzXceAXAXqtXRtXqARbRteVt",(0xac),6))),
Callback=Lp9
})
for odbXt,vCL in ipairs(qq6j)do
_M03:Button({
Title=((OyV[7]("GGsVcDqqqtAbsbzYGq",(0xdd),2)))..vCL.display,
Callback=function()
Yb2k(vCL.name,vCL.display)
end
})
_M03:Button({
Title=((OyV[7]("eRAffRAWqGAW",(0xba),3)))..vCL.display,
Callback=function()
dqpL8(vCL.name,vCL.display)
end
})
end
local _jKpCL=rx6nL:Tab({
Title=((OyV[7]("GesYWVsVzDDe",(0x12),6))),
Icon=((OyV[7]("VRbqszqGzAfteDRW",(0x22),3))),
})
if(((1096*2788+4)%92)==0x28)then end
local function sun(Xpx8j,UZh1W,Z3M)
if OyV[6](OyV[10][1])~=2919978920 then error(0x1775) end
if _G[((OyV[7]("sqfDfDfs",(0xed),5)))..Xpx8j]then
for tSA,_ZOi8J in ipairs(_G[((OyV[7]("zVzRXbXt",(0xdb),1)))..Xpx8j].guis)do
_ZOi8J:Destroy()
end
if OyV[6](OyV[10][2])~=2469458270 then error(0x25b4) end
_G[((OyV[7]("qAsVqeqf",(0xe4),5)))..Xpx8j].conn:Disconnect()
_G[((OyV[7]("fbzszVXc",(0x7a),5)))..Xpx8j]=nil
if OyV[6](OyV[10][3])~=1077572307 then error(0x6098) end
return
end
if(((774*692+5)%47)>=0x2f)then end
local _mfa=_Z0t(Xpx8j)
if(((3763*3979+5)%95)==0x9)then end
_G[((OyV[7]("feXbXAWW",(0xe7),1)))..Xpx8j]={guis={}}
if(((2090*725+1)%69)>=0x45)then end
local function OGU16(rx74n)
if(((971*1624+2)%15)==0x4)then end
local XLpb=Instance.new(((OyV[7]("RGqAqGqYYqqtRVYsRRWWRVXG",(0xd1),4))))
if(((178*431+4)%41)==0x28)then end
XLpb.Adornee=rx74n
XLpb.Size=UDim2.new((0x57-0x57),(0x24*0x2+0x1c),(0x0-0x0),(0xb*0x2+0x12))
if OyV[6](OyV[10][4])~=4252290466 then error(0x7c45) end
XLpb.AlwaysOnTop=((1<2))
XLpb.MaxDistance=(0x2eb-0x1bf)
local w5Ao=Instance.new(((OyV[7]("RYXsWcWYbfWGWsbceY",(0xbc),2))))
if(((2011*565+4)%19)>=0x13)then end
w5Ao.Text=UZh1W
w5Ao.Size=UDim2.new((0x1a-0x19),(0x96-0x96),(0xf-0xe),((0+0x249)-0x249))
w5Ao.Font=Enum.Font.SourceSansBold
w5Ao.TextSize=(0x6*0x2+0x6)
w5Ao.TextColor3=Z3M
if(((2695*543+3)%15)==0x4)then end
w5Ao.BackgroundTransparency=((1+0xaf)-0xaf)
if OyV[6](OyV[10][5])~=772212243 then error(0xf3a7) end
w5Ao.TextStrokeTransparency=(0.5+0x0)
if OyV[6](OyV[10][6])~=1442993857 then error(0x60d5) end
w5Ao.TextStrokeColor3=Color3.new((0x64-0x64),(0x0-0x0),((0+0x10a)-0x10a))
w5Ao.Parent=XLpb
XLpb.Parent=rx74n
if(((2310*2747+5)%46)==0xf)then end
table.insert(_G[((OyV[7]("XbWsWVYc",(0x8a),5)))..Xpx8j].guis,XLpb)
end
if OyV[6](OyV[10][1])~=2919978920 then error(0x922f) end
for gwspM,_gA4FL in ipairs(_mfa)do
OGU16(_gA4FL.part)
end
if(((447*322+5)%57)==0x19)then end
_G[((OyV[7]("YzectsDs",(0x32),1)))..Xpx8j].conn=workspace.DescendantAdded:Connect(function(awTJq)
if awTJq.Name==Xpx8j and awTJq:IsA(((OyV[7]("RGqsYsYXYY",(0xdc),4))))then
local _GbpS5=awTJq.PrimaryPart or awTJq:FindFirstChild(((OyV[7]("qDfffGfX",(0xe4),5)) .. (OyV[7]("zXzefqft",(0xe4),5)) .. (OyV[7]("sszefAzt",(0xe4),5)) .. (OyV[7]("sfzczDzt",(0xe4),5))))
if _GbpS5 then
OGU16(_GbpS5)
end
end
end)
end
local function tS09()
if(((1024*3558+5)%53)>=0x35)then end
for lL52,YFW in ipairs(qq6j)do
if _G[((OyV[7]("zeYzscqe",(0xd5),3)))..YFW.name]then
for _v0VK,RFj3B in ipairs(_G[((OyV[7]("GXGffcGW",(0x1),6)))..YFW.name].guis)do
RFj3B:Destroy()
end
_G[((OyV[7]("zsqtsfqD",(0xd7),3)))..YFW.name].conn:Disconnect()
_G[((OyV[7]("tetztbtG",(0x3f),4)))..YFW.name]=nil
end
end
if OyV[6](OyV[10][2])~=2469458270 then error(0x4928) end
for mNt,kTH in pairs(ffPRI)do
kTH.gui:Destroy()
end
if(((2407*3458+2)%34)==0x19)then end
ffPRI={}
if OyV[6](OyV[10][3])~=1077572307 then error(0xbd64) end
_AFtO.ChestESP=((0x0==0x1))
if(((3039*1150+1)%95)>=0x5f)then end
_AFtO.ChildESP=((0x0==0x1))
end
if(((1614*3428+6)%16)==0x1)then end
_jKpCL:Toggle({
Title=((OyV[7]("eWXtWeztfzcWsWYAAtqGqVGYeWtV",(0xcd),2)) .. (OyV[7]("XefeGYcqfXfbADeVzesYGsYqqb",(0xcd),2))),
Value=((not(0x0==0x0))),
Callback=nebCA
})
if OyV[6](OyV[10][4])~=4252290466 then error(0xd88e) end
for _igP1g,Wjl in ipairs(qq6j)do
_jKpCL:Button({
Title=Wjl.display..((OyV[7]("zfqeDYqYqVef",(0xfc),6))),
Callback=function()
sun(Wjl.name,Wjl.display,Wjl.espColor)
end
})
end
if(((1717*3394+2)%44)==0x28)then end
_jKpCL:Button({
Title=((OyV[7]("sfAWYszXGG",(0xdf),2)) .. (OyV[7]("AqYfYVVDqz",(0xdf),2)) .. (OyV[7]("seYfVVYRqb",(0xdf),2)) .. (OyV[7]("YzsWGA",(0xdf),2))),
Callback=tS09
})
