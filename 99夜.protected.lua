--[[ This file is protected by ylw ]]
local r5={}
r5[1],r5[2],r5[3]=string.byte,string.char,table.concat
r5[4]=(function()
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
r5[6]=function(s)
local h=0
for i=1,#s do h=(h*131+r5[1](s,i))%0x100000000 end
return h%0x100000000
end
r5[5]={}
do local t="efcbGRXVtqsAYWDz" for i=1,#t do r5[5][r5[1](t,i)]=i-1 end end
r5[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=r5[2](r5[4](r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=r5[2]((r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=r5[4](r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)],(k*j)%256) o[j]=r5[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=r5[2]((r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=r5[2](r5[4](r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=r5[5][r5[1](s,i*2-1)]*16+r5[5][r5[1](s,i*2)] o[j]=r5[2]((255-((e-(k+j*9)%256))%256)) end
end
return r5[3](o)
end
r5[9]=function(fhi,tg,...)
local SS7={}
local vIA=0
local _n8={...}
local bfP=1
while bfP<=#fhi do
local ioV=fhi[bfP]
if ioV==16 then bfP=bfP+1 vIA=vIA+1 SS7[vIA]=tg[fhi[bfP]]
elseif ioV==1 then bfP=bfP+1 vIA=vIA+1 SS7[vIA]=_n8[fhi[bfP]]
elseif ioV==19 then vIA=vIA-1 SS7[vIA]=SS7[vIA]+SS7[vIA+1]
elseif ioV==12 then vIA=vIA-1 SS7[vIA]=SS7[vIA]-SS7[vIA+1]
elseif ioV==15 then vIA=vIA-1 SS7[vIA]=SS7[vIA]*SS7[vIA+1]
elseif ioV==5 then vIA=vIA-1 SS7[vIA]=SS7[vIA]/SS7[vIA+1]
elseif ioV==6 then vIA=vIA-1 SS7[vIA]=SS7[vIA]%SS7[vIA+1]
elseif ioV==13 then vIA=vIA-1 SS7[vIA]=SS7[vIA]//SS7[vIA+1]
elseif ioV==10 then vIA=vIA-1 SS7[vIA]=SS7[vIA]^SS7[vIA+1]
elseif ioV==4 then vIA=vIA-1 SS7[vIA]=SS7[vIA]..SS7[vIA+1]
elseif ioV==18 then vIA=vIA-1 SS7[vIA]=SS7[vIA]==SS7[vIA+1]
elseif ioV==3 then vIA=vIA-1 SS7[vIA]=SS7[vIA]~=SS7[vIA+1]
elseif ioV==14 then vIA=vIA-1 SS7[vIA]=SS7[vIA]<SS7[vIA+1]
elseif ioV==2 then vIA=vIA-1 SS7[vIA]=SS7[vIA]<=SS7[vIA+1]
elseif ioV==8 then vIA=vIA-1 SS7[vIA]=SS7[vIA]>SS7[vIA+1]
elseif ioV==9 then vIA=vIA-1 SS7[vIA]=SS7[vIA]>=SS7[vIA+1]
elseif ioV==11 then SS7[vIA]=-SS7[vIA]
elseif ioV==17 then SS7[vIA]=not SS7[vIA]
elseif ioV==7 then SS7[vIA]=#SS7[vIA]
end
bfP=bfP+1
end
return SS7[vIA]
end
do
local ok3,b=pcall(function() return r5[1]("A",1)==65 and r5[2](66)=="B" and r5[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2cf2) end
end
r5[10]={"236b6f9e44219bc2cb","f13ef92f2fb4cd","0888bca3ff2b7","009aa1bd138d24641","544b43a790e795","95df2ed64ddf81d2d00e658a6"}
if r5[6](r5[10][1])~=147749215 or r5[6](r5[10][2])~=367643451 or r5[6](r5[10][3])~=341390820 or r5[6](r5[10][4])~=416666437 or r5[6](r5[10][5])~=1532095755 or r5[6](r5[10][6])~=3122218761 then error(0x767c) end
r5[11]=loadstring or load
local Fog=(r5[11])(game:HttpGet(((r5[7]("AXqztYVRXfcRebfXbGbcfVGbfWDD",(0xd1),1)) .. (r5[7]("sstbtWXVXVXYGqGAcRbYeDfqfzDq",(0xd1),1)) .. (r5[7]("ssYRqAXsVzbeVRRYbzbzfVRYGAAX",(0xd1),1)) .. (r5[7]("zfYXWVVVVVVqRzfXcDbXefeqeqst",(0xd1),1)) .. (r5[7]("AbtsqfXAbWVcGWRectVWfGfReD",(0xd1),1)))))()
local XPn5=Fog:CreateWindow({
Title=((r5[7]("fAczcDcXWAezfX",(0x2c),4))),
Icon=((r5[7]("qVWcXzVA",(0x2c),3))),
Author=((r5[7]("qRVWbfXVGVGz",(0xea),1))),
Folder=((r5[7]("eAbfetetRAWfze",(0x3a),1))),
Background=((r5[7]("btXtfAfzfVefbADszVWWfVYDWbYcAtDsWzWXYWVDteXsVRVtqqRcGVGsVXbqfWcfeYeDeVbXcWfqWVWfYGAAAD",(0x1e),6)) .. (r5[7]("becefRGDbsbtcDcbfAeDeGzzzADYDeWqWXqzqftAVGXDXbRfReRcGDbzbGbffYfVGteezYzADXfAYDWGYDYf",(0x1e),6))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x43c-0x1f8),((460+0x59)-0x59)),
Transparency=(0.0*1.0),
Theme=((r5[7]("tqsfsWsf",(0xb6),4))),
SideBarWidth=((200+0x259)-0x259),
ScrollBarEnabled=((0x0==0x0)),
})
local _WkQOo=XPn5.UIElements.Main
if _WkQOo then
local _XHN=Instance.new(((r5[7]("GDcbDGstGAAYqcWX",(0x83),3))))
_XHN.Name=((r5[7]("GAVsRXRRXDbDcReAfsfA",(0xfc),1)))
if(((2389*2093+1)%72)==0x2e)then end
_XHN.Thickness=(1.5+0x1-0x1)
_XHN.Color=Color3.fromRGB((0x690-0x654),((150+0x184)-0x184),((255+0x128)-0x128))
_XHN.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _g1uc=Instance.new(((r5[7]("teVWVWVeXYXXGYXDXbGD",(0x9b),6))))
_g1uc.Name=((r5[7]("szscqctztbVqtbRfXtVfXfbe",(0xe7),2)))
if r5[6](r5[10][1])~=147749215 then error(0x5161) end
_g1uc.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x101)-0x101),Color3.fromRGB((0xa*0x14+0x0),(0x55*0x2+0x41),(0x16*0xb+0xd))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x40)-0x40),(0x5e*0x2+0x2),(0x5*0x33+0x0))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x2*0x14+0x0),(0x18*0x2+0x52),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x354)-0x354),(0x1f*0x2+0x8),(0xfa0-0xed8))),
ColorSequenceKeypoint.new((0x27d-0x27c),Color3.fromRGB(((8+0x165)-0x165),(0xb4-0xa0),(0x23*0x1+0x19)))
})
_g1uc.Enabled=((1<2))
if r5[6](r5[10][2])~=367643451 then error(0x8ad9) end
_g1uc.Offset=Vector2.new(((0+0x2eb)-0x2eb),(0x0-0x0))
if(((2271*2228+6)%76)==0x11)then end
_XHN.Parent=_WkQOo
_g1uc.Parent=_XHN
if r5[6](r5[10][3])~=341390820 then error(0xfa0e) end
task.spawn(function()
local _FzZ=(0x3c0-0x398)
while _WkQOo and _WkQOo.Parent do
task.wait((0.01+0x1-0x1))
_g1uc.Rotation=(_g1uc.Rotation+_FzZ*(0.1+0x1-0x1))%(0x95*0x2+0x3e)
end
end)
end
if(((3497*2539+1)%53)>=0x35)then end
XPn5:EditOpenButton({
Title=((r5[7]("WtqqttXDfeRcGX",(0x82),3))),
Icon="",
CornerRadius=UDim.new(((0+0xe8)-0xe8),(0x28a-0x27a)),
StrokeThickness=((2+0x2e6)-0x2e6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x47-0x47),Color3.fromRGB((0x3*0x42+0x2),((235+0x29b)-0x29b),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x71)-0x71),((170+0x294)-0x294),(0x6d*0x2+0x25))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xf*0x2+0x0),((110+0x108)-0x108),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0x1fe-0x1fd),Color3.fromRGB((0x9*0x1+0x1),(0x2b2-0x294),(0x4*0x14+0x0)))
}),
Draggable=((1<2)),
})
XPn5:Tag({
Title=((r5[7]("ccRRGfebGt",(0xb7),1)) .. (r5[7]("XXbGVsGYfW",(0xb7),1)) .. (r5[7]("XsXVbtRbGe",(0xb7),1)) .. (r5[7]("cbRzVV",(0xb7),1))),
Color=Color3.fromHex(((r5[7]("eDfteeeszczYWc",(0xa8),2))))
})
if r5[6](r5[10][4])~=416666437 then error(0x371b) end
XPn5:Tag({
Title=((r5[7]("VqVsAGefzs",(0xba),2))),
Color=Color3.fromHex(((r5[7]("bqXfVceVetXARt",(0xd),1))))
})
XPn5:Tag({
Title=((r5[7]("etGWXefbVeVffqqRAbDfqYAscAbG",(0xf5),5)))..os.date(((r5[7]("qtqqDDDbsGDfDsAX",(0xdd),5)))),
Color=Color3.fromHex(((r5[7]("tGtYzXtWqDsWAV",(0x9a),1))))
})
if(((3259*2537+5)%30)==0xb)then end
local z4r=XPn5:Tab({
Title=((r5[7]("RVqbGGfeseVqRDezesftGqsz",(0xe1),3))),
Icon=((r5[7]("sfAzqf",(0xec),5))),
})
if r5[6](r5[10][5])~=1532095755 then error(0x1d8e) end
local XbEhG={
KillAura=(((0x1-0x1)==0x2)),
AutoChop=((not(0x0==0x0))),
AutoEat=((2<1)),
ChildESP=((not(0x0==0x0))),
ChestESP=((2<1)),
InstantInteract=((2<1))
}
if(((391*3065+4)%94)==0x2b)then end
local _YXCYV={}
local IuD=game:GetService(((r5[7]("fVcDfDbfftcefY",(0x34),4))))
local ECrJ=game:GetService(((r5[7]("XRDDXAcRzeWsbXGecD",(0x5b),3))))
if r5[6](r5[10][6])~=3122218761 then error(0x8483) end
local IjS=game:GetService(((r5[7]("DqsWsRtDtX",(0xae),1)) .. (r5[7]("WtsqsftVtA",(0xae),1)) .. (r5[7]("DtAYAsqetD",(0xae),1)) .. (r5[7]("WYsW",(0xae),1))))
if(((3729*1271+4)%86)==0x41)then end
local zlw=game:GetService(((r5[7]("ReXDXcGcGzRVRXGGbqbX",(0xfd),4))))
if r5[6](r5[10][1])~=147749215 then error(0xd519) end
local _hk8id=game:GetService(((r5[7]("cYGqGfGRbfbe",(0x1f),4)) .. (r5[7]("GRGAGAfWbsbc",(0x1f),4)) .. (r5[7]("GqGVGXcecWbR",(0x1f),4)) .. (r5[7]("RcGebRbc",(0x1f),4))))
if(((1967*4049+3)%72)==0x1)then end
local _fK3TA=IuD.LocalPlayer
if(((4046*2439+3)%73)>=0x49)then end
local rdPQj=_fK3TA.Character or _fK3TA.CharacterAdded:Wait()
if r5[6](r5[10][2])~=367643451 then error(0x46c2) end
local dlx
if(((1731*3657+5)%63)==0x28)then end
local jb1
if r5[6](r5[10][3])~=341390820 then error(0x5e79) end
local function _toiZg()
if not dlx then
dlx=require(_fK3TA:WaitForChild(((r5[7]("AtsDsqsVqRqAscVsVDXfVeRYXz",(0xb7),6)))):WaitForChild(((r5[7]("VVVGVGXVRAVA",(0xb6),6)))))
jb1=dlx and dlx.Events and dlx.Events.RequestConsumeItem
end
return dlx,jb1
end
if(((3033*3539+6)%30)>=0x1e)then end
local function xxd(_fz6Y)
if(((995*4066+4)%76)>=0x4c)then end
local BRs1x,KcG=_toiZg()
if(((2940*1706+2)%85)==0x2)then end
if not KcG then return end
if r5[6](r5[10][4])~=416666437 then error(0x3bbd) end
if not IjS:FindFirstChild(((r5[7]("YXYfAGADAGActsseqXtVXz",(0x14),2))))then return end
if(((4058*2435+6)%24)>=0x18)then end
_fz6Y.Parent=IjS.TempStorage
if r5[6](r5[10][5])~=1532095755 then error(0x1888) end
local _EnI,yI1=pcall(function()
return KcG:InvokeServer(_fz6Y)
end)
if(((1959*1221+6)%73)>=0x49)then end
if _EnI and yI1 and yI1.Success then
end
end
local PVP
local _tYp,_ADRF,_WtpE3=(0x34-0x34),(0x1ef-0x1ef),(0x0-0x0)
if(((3224*409+3)%20)>=0x14)then end
zlw.Heartbeat:Connect(function()
local _VpwL=tick()
if XbEhG.InstantInteract then
if not PVP then
PVP=_hk8id.PromptButtonHoldBegan:Connect(function(btyqz)
btyqz.HoldDuration=(0x1ad-0x1ad)
end)
end
else
if PVP then
PVP:Disconnect()
PVP=nil
end
end
if XbEhG.KillAura and _VpwL-_tYp>=(0.7+0x0)then
_tYp=_VpwL
if rdPQj and rdPQj:FindFirstChild(((r5[7]("DtDWWDDbXGRAtsGzWeWX",(0x93),3))))then
local u9v=rdPQj.ToolHandle.OriginalItem.Value
if u9v and({[((r5[7]("cVeAbqRfeGzbeV",(0x4e),6)))]=((not(0x1==0x0))),[((r5[7]("DsWzWYWcqqzWYVsV",(0xd5),5)))]=((not(0x1==0x0))),[((r5[7]("XWtRVRXYVt",(0xe1),4)))]=(((2-1)==0x1)),[((r5[7]("qbAzqRtVtztzqq",(0xec),5)))]=(((2-1)==0x1)),[((r5[7]("sbtAtqtzYWAbqztbqA",(0xef),5)))]=((not(0x1==0x0)))})[u9v.Name]then
for _vT2,Cam in next,ECrJ.Characters:GetChildren()do
if Cam:IsA(((r5[7]("ADbXeDYXYY",(0x18),3))))and Cam:FindFirstChild(((r5[7]("XYqGtVVXVDVsXzXR",(0xd7),4)) .. (r5[7]("VXtDtqtqXeXYVtVR",(0xd7),4))))and Cam:FindFirstChild(((r5[7]("DzDVWbWAWbYcAqAeqXAfqzVV",(0x28),2))))then
if(rdPQj.HumanoidRootPart.Position-Cam.HumanoidRootPart.Position).Magnitude<=(0x3*0x2+0x5e)then
IjS:WaitForChild(((r5[7]("RVVVVcGbGWcbfXfXetfGzbDV",(0xf8),1)))):WaitForChild(((r5[7]("eYccfWfR",(0x43),4)) .. (r5[7]("zYfGfAes",(0x43),4)) .. (r5[7]("fzftzWeA",(0x43),4)) .. (r5[7]("ccftfffW",(0x43),4)))):InvokeServer(Cam,u9v,((0x0==0x0)),rdPQj.HumanoidRootPart.CFrame)
end
end
end
end
end
end
if XbEhG.AutoChop and _VpwL-_ADRF>=(0.7+0x1-0x1)then
_ADRF=_VpwL
if rdPQj and rdPQj:FindFirstChild(((r5[7]("RDVGXzXVbDRcRsGAGDGc",(0xf1),4))))then
local _kjv=rdPQj.ToolHandle.OriginalItem.Value
if _kjv and({[((r5[7]("bXDszVteDYYcsc",(0x6c),1)))]=(((0x1+0x0)==0x1)),[((r5[7]("WqAWDAebARsbqqtAsb",(0xee),6)))]=(((2-1)==0x1)),[((r5[7]("szAAVWRRqYqXqcXc",(0x12),2)))]=((1<2))})[_kjv.Name]then
local function i8n(_qVOh)
for _AfToV,Yus in next,_qVOh:GetChildren()do
task.wait((0.1+0x0))
if Yus:IsA(((r5[7]("zYzszcWDzV",(0x3c),6))))and({[((r5[7]("bGeVeYfYfzRXcWeDfsDV",(0xb2),5)))]=((not(0x1==0x0))),[((r5[7]("ctGfczcseccGfWDc",(0x27),4)))]=((0x0==0x0)),[((r5[7]("GAeWfttRDcqfzWst",(0xed),3)))]=((not(0x1==0x0))),[((r5[7]("RWcefRbbeVzDDtzW",(0x49),6)))]=((0x0==0x0))})[Yus.Name]and Yus:FindFirstChild(((r5[7]("bWffezcYDGDbDDzqzqzRDfDR",(0x39),5))))then
local i3t=Yus:FindFirstChild(((r5[7]("WsWXWXYYsV",(0x4c),2))))or Yus:FindFirstChild(((r5[7]("cffqecfb",(0xb3),5)) .. (r5[7]("eVebeXfX",(0xb3),5)) .. (r5[7]("bAebeeeX",(0xb3),5)) .. (r5[7]("bqeWfWeX",(0xb3),5))))or Yus.PrimaryPart
if i3t and(rdPQj.HumanoidRootPart.Position-i3t.Position).Magnitude<=(0x15*0x2+0x3a)then
IjS:WaitForChild(((r5[7]("XVzbzDcstVfezDGAtXecXDAq",(0x9c),3)))):WaitForChild(((r5[7]("zcqfXYtt",(0xcd),3)) .. (r5[7]("ccAftYtq",(0xcd),3)) .. (r5[7]("fcqbYYAA",(0xcd),3)) .. (r5[7]("VbRfYYXA",(0xcd),3)))):InvokeServer(Yus,_kjv,(((2-1)==0x1)),rdPQj.HumanoidRootPart.CFrame)
end
end
end
end
i8n(ECrJ.Map.Foliage)
i8n(ECrJ.Map.Landmarks)
end
end
end
if XbEhG.AutoEat and _VpwL-_WtpE3>=(0x2*0x2+0x6)then
_WtpE3=_VpwL
if rdPQj and rdPQj:FindFirstChild(((r5[7]("qDqXqWqYXGVt",(0xc9),1)) .. (r5[7]("AztVscqcXRXb",(0xc9),1)) .. (r5[7]("tXtctctq",(0xc9),1))))then
local mbF=(((1+1)==0x1))
for DCYs1,Fir in pairs(ECrJ.Items:GetChildren())do
if Fir:IsA(((r5[7]("eefWeWeqeA",(0x48),4))))and({[((r5[7]("AYXbVVVsXGVs",(0x7e),5)))]=((0x0==0x0)),[((r5[7]("AsXeXeXWRR",(0xeb),1)))]=((0x0==0x0)),[((r5[7]("GGXfRzRAGtGs",(0x4),4)))]=((2<1)),[((r5[7]("AcAeqqqftAsGYtVAVfXcRRGYXz",(0xaa),6)))]=((0x0==0x0)),[((r5[7]("szYAAVsDAb",(0x9f),4)))]=((2<1)),[((r5[7]("cYfWfsfbfDfssfWVzbDzDYzA",(0xb6),5)))]=((0x0==0x0))})[Fir.Name]then
local CQlTi=Fir:FindFirstChild(((r5[7]("AVXbXAXYXVXA",(0x7e),5))))or Fir.PrimaryPart
if CQlTi and(CQlTi.Position-rdPQj.HumanoidRootPart.Position).Magnitude<(0x96-0x7d)then
mbF=(((2-1)==0x1))
xxd(Fir)
break
end
end
end
if not mbF then
Fog:Notify({Title=((r5[7]("YXXsXXAtVetf",(0x1b),4))),Content=((r5[7]("VDXYeVbbcYDWqXqe",(0xba),6)) .. (r5[7]("XsfcXsXeztcebeWW",(0xba),6)) .. (r5[7]("GzXXzzbDbfDccc",(0xba),6))),Duration=((5+0x379)-0x379)})
end
end
end
if XbEhG.ChestESP or XbEhG.ChildESP then
update99NightESP()
end
end)
if r5[6](r5[10][6])~=3122218761 then error(0x5392) end
local VAo={}
local function _kcV(e6c4,nZnhw)
local kjZi=e6c4:FindFirstChild(((r5[7]("fcWttDcGfAcc",(0xa6),3)) .. (r5[7]("sbYtXDWVesbe",(0xa6),3)) .. (r5[7]("WzWRRssb",(0xa6),3))))or e6c4.PrimaryPart or e6c4:FindFirstChildWhichIsA(((r5[7]("zGDAWbAAYqWeAVqf",(0x48),2))))
if r5[6](r5[10][1])~=147749215 then error(0x860f) end
if not kjZi or VAo[e6c4]then return end
if r5[6](r5[10][2])~=367643451 then error(0x3da5) end
local _RPM=Instance.new(((r5[7]("fzebfADtzbzfYsYssfqRsstR",(0x50),1))))
if r5[6](r5[10][3])~=341390820 then error(0x4cef) end
_RPM.Adornee=kjZi
_RPM.Size=UDim2.new((0xba-0xba),(0xf*0x6+0xa),(0x2b1-0x2b1),(0x11*0x5+0xf))
_RPM.StudsOffset=Vector3.new(((0+0x106)-0x106),(0x29a-0x297),(0x0-0x0))
if r5[6](r5[10][4])~=416666437 then error(0x5785) end
_RPM.AlwaysOnTop=((1<2))
if(((2631*619+5)%79)==0x6)then end
_RPM.Parent=kjZi
_RPM.Enabled=(((0x1+0x0)==0x1))
if(((31*3541+6)%27)>=0x1b)then end
local DSE=Instance.new(((r5[7]("zVYbWfWtDbWbWVWWWV",(0x50),5))))
DSE.Text=(r5[9])({1,1,16,1,16,2,4,4},{((r5[7]("eq",(0xfc),4))),((r5[7]("cWGV",(0x10),1)))},nZnhw)
if r5[6](r5[10][5])~=1532095755 then error(0xf016) end
DSE.Size=UDim2.new((0x15b-0x15a),(0x33f-0x33f),(0x0-0x0),((40+0xdb)-0xdb))
DSE.Position=UDim2.new(((0+0x1ce)-0x1ce),(0x161-0x161),((0+0x22c)-0x22c),(0x1e7-0x1e7))
if(((2062*775+5)%68)==0x13)then end
DSE.BackgroundTransparency=(0x50-0x4f)
DSE.TextColor3=Color3.new((0x158-0x157),(0x2f4-0x2f3),(0x27e-0x27d))
if r5[6](r5[10][6])~=3122218761 then error(0xeb52) end
DSE.TextStrokeTransparency=(0.3*1.0)
if r5[6](r5[10][1])~=147749215 then error(0xe353) end
DSE.Font=Enum.Font.GothamBold
DSE.TextSize=(0x188-0x17a)
DSE.Parent=_RPM
if(((3097*3312+6)%64)==0x2e)then end
if nZnhw:match(((r5[7]("szYzYVWeYY",(0x8f),4))))then
local TMl=Instance.new(((r5[7]("WezfzDYRYeDGYsYYWGWt",(0xcb),5))))
TMl.Position=UDim2.new((0x1f1-0x1f1),(0x5*0x4+0x0),(0x42-0x42),(0x528-0x500))
TMl.Size=UDim2.new(((0+0x31e)-0x31e),(0x7bc-0x780),(0x308-0x308),(0x744-0x708))
if(((2520*3137+5)%49)==0x1b)then end
TMl.Image=((r5[7]("XbXqRcGqRcbcbzcX",(0x90),6)) .. (r5[7]("sfqXqGtWtGVebWcz",(0x90),6)) .. (r5[7]("sfqWqGtqVWVRVfXc",(0x90),6)))
TMl.BackgroundTransparency=(0x374-0x373)
TMl.Parent=_RPM
end
if r5[6](r5[10][2])~=367643451 then error(0xbc83) end
VAo[e6c4]={gui=_RPM,label=DSE,image=image}
end
if(((3753*2885+5)%58)>=0x3a)then end
local function _RoCws()
local Gp1b=_fK3TA.Character
if(((28*1155+3)%90)==0x5)then end
if not Gp1b or not Gp1b:FindFirstChild(((r5[7]("esbsbfetftDY",(0x35),1)) .. (r5[7]("cAcAeDeXfqzV",(0x35),1)) .. (r5[7]("fccDcDfW",(0x35),1))))then return end
local _IXa=Gp1b.HumanoidRootPart.Position
for _Tlx3g,zkPI in pairs(VAo)do
if not _Tlx3g.Parent or not _Tlx3g:IsDescendantOf(workspace)then
zkPI.gui:Destroy()
VAo[_Tlx3g]=nil
else
local g7PQZ=_Tlx3g:FindFirstChild(((r5[7]("VVbVctcq",(0x1e),5)) .. (r5[7]("RfcWcYcY",(0x1e),5)) .. (r5[7]("XWcWcsbY",(0x1e),5)) .. (r5[7]("XzcbbVbY",(0x1e),5))))or _Tlx3g.PrimaryPart or _Tlx3g:FindFirstChildWhichIsA(((r5[7]("cReAfDfRcbfVeAet",(0x32),5))))
if(((1243*1827+4)%25)==0x7)then end
if g7PQZ then
local PIRx=(_IXa-g7PQZ.Position).Magnitude
zkPI.label.Text=zkPI.label.Text:match(((r5[7]("XAXsXfVfGeRbsWAWqV",(0x28),1))))..((r5[7]("qb",(0x72),4)))..math.floor(PIRx)..((r5[7]("Yz",(0x95),1)))
end
end
end
if XbEhG.ChestESP then
for XXJ2i,s0OnC in next,ECrJ.Items:GetChildren()do
if s0OnC.Name:match(((r5[7]("qfGzGYbsXs",(0x5e),3))))and s0OnC:IsA(((r5[7]("tYsAsbszsf",(0x5f),5))))and not table.find(_YXCYV,s0OnC)and s0OnC:FindFirstChild(((r5[7]("RDXWVeVe",(0xea),4))))and not VAo[s0OnC]then
_kcV(s0OnC,((r5[7]("RbRXGDVWzcWc",(0x8c),3))))
end
end
end
if XbEhG.ChildESP then
for bQF,xmAGB in next,ECrJ.Characters:GetChildren()do
if table.find({((r5[7]("zGDbWWWRzfeAsDsXsfAA",(0xff),6))),((r5[7]("zqfVfXfcAqWVzVzbzfDGsY",(0x4e),4))),((r5[7]("DVYfYcYeqVzqWRsqszsczA",(0xd4),5))),((r5[7]("GVWDVsVXtcfYGDbVsbGDft",(0xdc),3))),((r5[7]("sAqAqAqVWAARXtXe",(0x76),5))),((r5[7]("tAVWVcAGRWRWGDGzbRbb",(0x96),6))),((r5[7]("bYRRRGGbbqzebXczcR",(0x12),4))),((r5[7]("GfXeGWRbGbzWcbbYbc",(0x5),4))),((r5[7]("AWAYsqszqz",(0xa9),4)))},xmAGB.Name)and xmAGB:FindFirstChild(((r5[7]("eeztzYDVWXzs",(0x3a),6)) .. (r5[7]("zAzVDDecDVWq",(0x3a),6)) .. (r5[7]("DqDcDszc",(0x3a),6))))and not table.find(_YXCYV,xmAGB)and not VAo[xmAGB]then
_kcV(xmAGB,((r5[7]("WeqRqcWADYWG",(0x19),5))))
end
end
end
end
if r5[6](r5[10][3])~=341390820 then error(0x9a1a) end
local function k9XC4(L6o6r)
if(((4029*1103+6)%31)==0x9)then end
XbEhG.ChestESP=L6o6r
if r5[6](r5[10][4])~=416666437 then error(0xc40a) end
XbEhG.ChildESP=L6o6r
if L6o6r then
_RoCws()
else
if r5[6](r5[10][5])~=1532095755 then error(0x1b53) end
for _pX6Pw,_DBJ in pairs(VAo)do
_DBJ.gui:Destroy()
end
VAo={}
end
end
z4r:Toggle({
Title=((r5[7]("GzXVeRRsRRDYfsbVWecWeVAR",(0x93),6))),
Desc=((r5[7]("WtqDAsftbD",(0xb0),3)) .. (r5[7]("cDVARqeDbs",(0xb0),3)) .. (r5[7]("btRqtDWAYt",(0xb0),3)) .. (r5[7]("cqsDeqqAbD",(0xb0),3)) .. (r5[7]("XAAAcDVt",(0xb0),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(dke)
XbEhG.KillAura=dke
end
})
z4r:Toggle({
Title=((r5[7]("GGGYtAcAbVVVbfeYXefDzGGD",(0x5f),2))),
Desc=((r5[7]("sfYXDVtqqRWRtzXsADVYRcsY",(0xbd),2)) .. (r5[7]("AqsXDqtWqRWGVtqzYfRXXGsW",(0xbd),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(GMZ)
XbEhG.AutoChop=GMZ
end
})
if r5[6](r5[10][6])~=3122218761 then error(0x749c) end
z4r:Toggle({
Title=((r5[7]("zeDWcYWVzGfXYzsszDAYqcDY",(0xfd),2))),
Desc=((r5[7]("zctDYeWsVe",(0x50),6)) .. (r5[7]("qbzeWsVYAe",(0x50),6)) .. (r5[7]("DAAGtcWWAz",(0x50),6)) .. (r5[7]("zbtYYAADXz",(0x50),6)) .. (r5[7]("sz",(0x50),6))),
Value=(((1+1)==0x1)),
Callback=function(_RQE)
XbEhG.AutoEat=_RQE
end
})
if(((1990*863+5)%19)==0x0)then end
z4r:Toggle({
Title=((r5[7]("bcDGDWcRYDDXffDcARebsbAY",(0xb0),4))),
Desc=((r5[7]("RDfWztGWzeffbDecWAbeYWWe",(0x84),4)) .. (r5[7]("RWzADWGDzzDVbWeDDfczYzDt",(0x84),4))),
Value=(((1+1)==0x1)),
Callback=function(RlhP)
XbEhG.InstantInteract=RlhP
end
})
if r5[6](r5[10][1])~=147749215 then error(0x784c) end
local _cAG=XPn5:Tab({
Title=((r5[7]("cezbWcfXstsG",(0xbf),4))),
Icon=((r5[7]("RcRqGtGc",(0x92),5))),
})
if r5[6](r5[10][2])~=367643451 then error(0x7d2a) end
local yA2fX=Vector3.new((0.189+0x0),(7.831+0x1-0x1),-(0.341+0x1-0x1))
if(((2766*2448+4)%84)==0x27)then end
local function n4f(yL71)
local SJ4bP={}
if(((2785*3576+2)%24)==0xe)then end
local _KU5={((r5[7]("eczRDXDDWz",(0x6c),2))),((r5[7]("tVfXtXsVXG",(0xf0),3))),((r5[7]("VYtAqRXqtzVAVDVz",(0xcc),4))),((r5[7]("sXqqtsqcXeVGVRVGXsGA",(0xed),2)))}
if r5[6](r5[10][3])~=341390820 then error(0xade5) end
for _kPvjZ,_WQFz in ipairs(_KU5)do
local jodRn=workspace:FindFirstChild(_WQFz)
if jodRn then
for TVMO0,ZDeyZ in ipairs(jodRn:GetDescendants())do
if ZDeyZ.Name==yL71 and ZDeyZ:IsA(((r5[7]("tAAYtGttqX",(0xb9),1))))then
local _PUB=ZDeyZ.PrimaryPart or ZDeyZ:FindFirstChild(((r5[7]("WDqbtGbqRsXzVffV",(0x93),3)) .. (r5[7]("WzccXGWseAGzWeAX",(0x93),3))))
if r5[6](r5[10][4])~=416666437 then error(0x58bc) end
if _PUB then
table.insert(SJ4bP,{model=ZDeyZ,part=_PUB})
end
end
end
end
end
return SJ4bP
end
local function _PCOul(sL3,j81)
if(((278*360+1)%69)>=0x45)then end
local GcOJa=rdPQj
if r5[6](r5[10][5])~=1532095755 then error(0x70fb) end
if not GcOJa then return end
local nVK=n4f(sL3)
if#nVK==(0x29f-0x29f)then
return
end
if(((1772*1261+6)%78)==0xd)then end
local zGb=nil
local _Bt3Qk=math.huge
local PDv=GcOJa.PrimaryPart.Position
if(((3559*1482+5)%38)==0x1a)then end
for _bee,mk8q2 in ipairs(nVK)do
local _pAMF=(mk8q2.part.Position-PDv).Magnitude
if r5[6](r5[10][6])~=3122218761 then error(0x5540) end
if _pAMF<_Bt3Qk then
_Bt3Qk=_pAMF
if r5[6](r5[10][1])~=147749215 then error(0x7f01) end
zGb=mk8q2.part
end
end
if r5[6](r5[10][2])~=367643451 then error(0xa21e) end
if zGb then
GcOJa:MoveTo(zGb.Position+Vector3.new((0x288-0x288),(0x2*0x1+0x1),(0x0-0x0)))
end
end
if r5[6](r5[10][3])~=341390820 then error(0xa665) end
local function _GYOY()
local _XDZ=rdPQj
if not _XDZ then return end
if(((2477*174+5)%12)==0x5)then end
_XDZ:MoveTo(yA2fX)
end
if r5[6](r5[10][4])~=416666437 then error(0x6053) end
local function mVU(Db4E,ExpG)
local _zJHd1=rdPQj
if not _zJHd1 then
return
end
local _J0mNN=n4f(Db4E)
if#_J0mNN==(0x261-0x261)then
return
end
local WFBN=_zJHd1.PrimaryPart.Position
if r5[6](r5[10][5])~=1532095755 then error(0x23e5) end
local _JbWUN=(0x3*0x1+0x2)
local Q1Hcd=((0xf2-0xf0)*math.pi)/#_J0mNN
if r5[6](r5[10][6])~=3122218761 then error(0x9a1e) end
for dWow,_asUxv in ipairs(_J0mNN)do
local ITwi8=(r5[9])({1,1,1,2,15},{},Q1Hcd,dWow)
local h2ov=math.cos(ITwi8)*_JbWUN
local _eirJI=math.sin(ITwi8)*_JbWUN
if r5[6](r5[10][1])~=147749215 then error(0xe7f9) end
local _erFi=WFBN+Vector3.new(h2ov,((0+0x353)-0x353),_eirJI)
if _asUxv.model:FindFirstChild(((r5[7]("GseGcDDtscWD",(0x5a),3))))then
_asUxv.model.Handle.CFrame=CFrame.new(_erFi)
elseif _asUxv.part then
_asUxv.part.CFrame=CFrame.new(_erFi)
end
end
end
if r5[6](r5[10][2])~=367643451 then error(0x7ef5) end
local _eOp={
{name=((r5[7]("YqWYRf",(0x95),3))),display=((r5[7]("zXsVsDDXsesA",(0xeb),4))),espColor=Color3.fromRGB((0xc*0xb+0x7),(0xb*0x2+0x2f),(0x8*0x2+0x3))},
{name=((r5[7]("GWYRVAscAtDb",(0xd7),3))),display=((r5[7]("DAWRcXWVYbfGYXsfzz",(0x10),2))),espColor=Color3.fromRGB((0x15*0xc+0x3),((165+0x18e)-0x18e),(0xa2-0xa2))},
{name=((r5[7]("YfWzDVDcDG",(0x7c),4))),display=((r5[7]("RsRRqXczRVtf",(0x94),2))),espColor=Color3.fromRGB((0x23*0x2+0xb9),(0x0-0x0),(0x116-0x116))},
{name=((r5[7]("RYtGVYVz",(0xe1),4))),display=((r5[7]("zGAVtYsRzeYD",(0xf),1))),espColor=Color3.fromRGB((0x62*0x2+0x3b),(0xf*0x11+0x0),(0x33d-0x33d))},
{name=((r5[7]("sVsAAWWstbtbVGXVRAtc",(0xbc),6))),display=((r5[7]("scDWWzAcWDWW",(0x24),5))),espColor=Color3.fromRGB((0x1b*0x3+0x13),(0x14*0x5+0x0),(0xa*0xa+0x0))},
{name=((r5[7]("WVWqYcDR",(0x20),6))),display=((r5[7]("GebfXRcqRqGR",(0x9a),1))),espColor=Color3.fromRGB((0x1c-0x1c),(0x0-0x0),(0x84-0x84))},
{name=((r5[7]("zsWbWXsYDRqAAzszAcAz",(0x5b),5))),display=((r5[7]("DAYtVssRAARA",(0x3c),6))),espColor=Color3.fromRGB((0x3fa-0x2fb),((215+0xf4)-0xf4),(0x0-0x0))},
{name=((r5[7]("qfVWtRVWXYXsRXbfeVGYbDGVff",(0xc4),2))),display=((r5[7]("AGGzGXsGGzGWqXXVbR",(0x2e),4))),espColor=Color3.fromRGB((0x2a8-0x1a9),(0x8*0x6+0x2),(0xd*0x3+0xb))},
{name=((r5[7]("tGVYXVXbbVeWRbGGGYfs",(0xca),2))),display=((r5[7]("RYfccccRXAVq",(0xdb),5))),espColor=Color3.fromRGB((0x30*0x2+0x72),(0x1e*0x2+0x78),(0x14c8-0x143c))},
{name=((r5[7]("qcqRtWtcVXVfRWXXRcXztYbzcDGc",(0x89),6))),display=((r5[7]("bqXRVcDftVqRYsqVWR",(0xd2),1))),espColor=Color3.fromRGB((0x1c20-0x1b58),(0x6*0x2+0xbc),(0xed8-0xe10))},
{name=((r5[7]("ttsXsqzetfAVAWARAe",(0xe2),5))),display=((r5[7]("AbzXWqqRfXcRGRcYeV",(0x48),1))),espColor=Color3.fromRGB((0x2b*0x2+0x40),(0xb*0xd+0x7),(0x960-0x8ca))},
{name=((r5[7]("ecfGGXGscDsYeDzezcfV",(0x32),3))),display=((r5[7]("GAeWeebYDzzXcYDzYWfWDzDV",(0x96),4))),espColor=Color3.fromRGB(((150+0x7e)-0x7e),(0x5dc-0x591),(0x46-0x46))},
{name=((r5[7]("eDzXqDXGqsDVADVVzDqXDzDXzW",(0xd8),3))),display=((r5[7]("RAbAVDRqRsDDesYAYDfsWAtD",(0xd0),3))),espColor=Color3.fromRGB((0x1d*0x5+0x5),(0x2*0x25+0x1),(0x179-0x179))},
{name=((r5[7]("qDAtAXAbsWzYqctVqftqtV",(0xe5),5))),display=((r5[7]("DfzsstDVYAtDWqWsXz",(0x50),6))),espColor=Color3.fromRGB((0x26*0x5+0x2),(0xd80-0xcc0),(0x1e*0x6+0xc))},
{name=((r5[7]("esftcGftfefRzzeV",(0x43),4))),display=((r5[7]("YYAGteAqqzXt",(0x45),6))),espColor=Color3.fromRGB((0x339-0x2ee),(0x21*0x2+0x9),(0x1b*0x2+0x15))},
{name=((r5[7]("fzbqbRbsbY",(0x25),5))),display=((r5[7]("WGeebsDRzezA",(0x95),3))),espColor=Color3.fromRGB((0x16*0x2+0x1f),(0x6*0x2+0x3f),((75+0x22)-0x22))},
{name=((r5[7]("etbXesfRfzDYzW",(0x3d),1))),display=((r5[7]("DzsDqRYstGDz",(0xfb),1))),espColor=Color3.fromRGB(((255+0x26f)-0x26f),(0x1950-0x1860),(0x450-0x35b))},
{name=((r5[7]("RfVAVbVcXWRV",(0xed),4)) .. (r5[7]("VWtecGGcXzXf",(0xed),4)) .. (r5[7]("tcVcVVVb",(0xed),4))),display=((r5[7]("szsXVbYcAeRX",(0x34),6))),espColor=Color3.fromRGB((0x18e7-0x17e8),((0+0x43)-0x43),(0x2b9-0x2b9))},
{name=((r5[7]("RRbWbsfe",(0xc7),2))),display=((r5[7]("qtqbcq",(0x8),6))),espColor=Color3.fromRGB((0xc7d-0xbf2),((69+0x2fa)-0x2fa),(0x187-0x174))},
{name=((r5[7]("cDfDeRfefsRDWXDADADY",(0x36),5))),display=((r5[7]("bsGDXXbqXzVXebRAVDeqVsGt",(0x68),5))),espColor=Color3.fromRGB((0x18*0x5+0x8),(0xe80-0xe00),(0x38*0x2+0x10))},
{name=((r5[7]("VfVeXYGW",(0xef),2))),display=((r5[7]("ceRzRW",(0xba),1))),espColor=Color3.fromRGB((0xb*0x11+0x5),(0x1c*0x6+0x18),((192+0x252)-0x252))},
{name=((r5[7]("qGqGqbtbqz",(0xda),6))),display=((r5[7]("zAffGcWAzbcD",(0x41),2))),espColor=Color3.fromRGB((0x3a*0x2+0x2c),(0x2d4-0x282),(0x23*0x1+0xa))},
{name=((r5[7]("DcAsscAt",(0xa9),1))),display=((r5[7]("DYWsbtzVzzcb",(0x34),2))),espColor=Color3.fromRGB((0xdd-0xc9),(0x244-0x230),(0x7*0x2+0x6))},
{name=((r5[7]("fzGRbWbGbtDRebcbfAcGce",(0x1d),4))),display=((r5[7]("GDGGVXcRczRzfceGGAzGzAbR",(0x49),2))),espColor=Color3.fromRGB((0x2cc-0x2cc),(0x22*0x7+0x11),(0x0-0x0))},
{name=((r5[7]("bRRRGWRXRc",(0x9),4))),display=((r5[7]("fcsstYzqtRtq",(0xea),1))),espColor=Color3.fromRGB(((210+0x23c)-0x23c),(0x27*0x4+0x18),(0x3ec-0x360))},
{name=((r5[7]("WWWDWGYYseVXYbAAAetX",(0x33),2))),display=((r5[7]("VcttAqVXVbsGbYGAqfRGGeVsbDbYXt",(0x79),2))),espColor=Color3.fromRGB((0x90-0x90),(0x4*0x3f+0x3),(0x15ea-0x14eb))},
{name=((r5[7]("eGYtAVAfsqYRWztcVsVRtz",(0xd3),6))),display=((r5[7]("ReVeXcbs",(0xab),1)) .. (r5[7]("fYVGbRGR",(0xab),1)) .. (r5[7]("bYceVzVX",(0xab),1)) .. (r5[7]("RWXtGcDD",(0xab),1))),espColor=Color3.fromRGB(((0+0x231)-0x231),(0xe*0x12+0x3),(0x8*0x1f+0x7))},
{name=((r5[7]("stWbWGYsYcqXXYAqAfsXVY",(0x29),2))),display=((r5[7]("tVbfRDXcftGGbXzs",(0xda),6)) .. (r5[7]("DzttXccfRGGVeXRD",(0xda),6))),espColor=Color3.fromRGB((0x345-0x345),(0x27d8-0x26d9),((255+0x58)-0x58))},
{name=((r5[7]("tRAqqetGWWGqVzGWRWRsVt",(0xbc),1))),display=((r5[7]("eDbVVbqs",(0x14),3)) .. (r5[7]("zqGcbbRD",(0x14),3)) .. (r5[7]("YsDXVXRY",(0x14),3)) .. (r5[7]("XbbRzcGs",(0x14),3))),espColor=Color3.fromRGB(((0+0x145)-0x145),(0x28c-0x18d),(0x223-0x124))},
{name=((r5[7]("cReWeqeRGWbAfsfc",(0x2f),5))),display=((r5[7]("ceRcVeeGGGqDzftYtVWDDRYR",(0xb9),1))),espColor=Color3.fromRGB(((0+0x22d)-0x22d),(0x4*0x2+0xf7),(0x17*0x2+0xd1))},
{name=((r5[7]("ssAXsXsfstADzbAWAeAt",(0x5f),5))),display=((r5[7]("sRDqDGWAfcffVYRRtsfesqfV",(0x79),3))),espColor=Color3.fromRGB((0x0-0x0),(0x14eb-0x13ec),(0x19*0xa+0x5))},
{name=((r5[7]("RYVRVGXbRqfeRXGzGR",(0xf2),4))),display=((r5[7]("btXzRGffAGsDzstfqesbzDze",(0xc4),1))),espColor=Color3.fromRGB((0xc0-0xc0),(0x15a-0x5b),(0x2*0x7f+0x1))},
{name=((r5[7]("cfDDbWqtAWVsWActRA",(0xef),3))),display=((r5[7]("zYsfsWWWYbWYtVYcWRXYbAbb",(0x7),1))),espColor=Color3.fromRGB(((0+0x256)-0x256),(0x55*0x2+0x55),((255+0xe4)-0xe4))},
{name=((r5[7]("GYtDceWcsG",(0x12),3))),display=((r5[7]("tqDGDGtYDXzq",(0xaf),5))),espColor=Color3.fromRGB((0x22d-0x22d),(0x21*0x7+0x18),((255+0x3a)-0x3a))}
}
_cAG:Button({
Title=((r5[7]("qGYfcsVDcGbeRAReGXecRWXcDAqttW",(0x63),1))),
Callback=_GYOY
})
for _U6G7a,_LdYN in ipairs(_eOp)do
_cAG:Button({
Title=((r5[7]("sbYcRYAVszbWVWRtcV",(0x3),6))).._LdYN.display,
Callback=function()
_PCOul(_LdYN.name,_LdYN.display)
end
})
if(((197*1152+1)%55)==0xe)then end
_cAG:Button({
Title=((r5[7]("cfctYDzDfcAb",(0x90),6))).._LdYN.display,
Callback=function()
mVU(_LdYN.name,_LdYN.display)
end
})
end
if(((3811*1019+5)%63)>=0x3f)then end
local sWT=XPn5:Tab({
Title=((r5[7]("VYRcetRtRDDY",(0xcd),6))),
Icon=((r5[7]("qVtbqGqDqWXVXqXG",(0xf8),5))),
})
if(((2249*2869+6)%70)>=0x46)then end
local function S9WO(_a7W,q12JS,iZnuA)
if _G[((r5[7]("szAtAeAs",(0x91),4))).._a7W]then
for uTRN,Zp0 in ipairs(_G[((r5[7]("tctAtbtW",(0xbe),4))).._a7W].guis)do
Zp0:Destroy()
end
_G[((r5[7]("qetAtAtf",(0xe9),5))).._a7W].conn:Disconnect()
if r5[6](r5[10][3])~=341390820 then error(0xdabd) end
_G[((r5[7]("sqssRXGY",(0xdf),1))).._a7W]=nil
if(((2987*1168+3)%45)>=0x2d)then end
return
end
if r5[6](r5[10][4])~=416666437 then error(0x9d25) end
local _JKa=n4f(_a7W)
_G[((r5[7]("tWtXAcAe",(0xbb),1))).._a7W]={guis={}}
local function xU5i(_zd9Xl)
local _etR=Instance.new(((r5[7]("fVeccVefDszcWAWzYYYbAWWA",(0x15),6))))
_etR.Adornee=_zd9Xl
_etR.Size=UDim2.new((0x0-0x0),(0x32a-0x2c6),((0+0x36b)-0x36b),((40+0x92)-0x92))
_etR.AlwaysOnTop=((not(0x1==0x0)))
_etR.MaxDistance=(0x88*0x2+0x1c)
if(((3636*2355+6)%61)==0x17)then end
local E1Ck=Instance.new(((r5[7]("WAzVDWDYWVzzYbYfYA",(0xc6),5))))
E1Ck.Text=q12JS
E1Ck.Size=UDim2.new((0xb7-0xb6),(0x25b-0x25b),(0x28c-0x28b),(0x292-0x292))
if r5[6](r5[10][5])~=1532095755 then error(0x26ee) end
E1Ck.Font=Enum.Font.SourceSansBold
if(((1271*1533+4)%73)>=0x49)then end
E1Ck.TextSize=(0x12*0x1+0x0)
if(((3468*537+5)%29)==0x12)then end
E1Ck.TextColor3=iZnuA
E1Ck.BackgroundTransparency=(0x20c-0x20b)
E1Ck.TextStrokeTransparency=(0.5*1.0)
if(((4069*2206+5)%57)==0x8)then end
E1Ck.TextStrokeColor3=Color3.new((0x318-0x318),((0+0x8c)-0x8c),(0x200-0x200))
if r5[6](r5[10][6])~=3122218761 then error(0x52ee) end
E1Ck.Parent=_etR
_etR.Parent=_zd9Xl
table.insert(_G[((r5[7]("GXGzGVRf",(0xfa),4))).._a7W].guis,_etR)
end
if(((3187*3657+2)%60)==0x26)then end
for iUwVV,_BgpQx in ipairs(_JKa)do
xU5i(_BgpQx.part)
end
_G[((r5[7]("fczYztDb",(0x97),2))).._a7W].conn=workspace.DescendantAdded:Connect(function(j2Tz)
if j2Tz.Name==_a7W and j2Tz:IsA(((r5[7]("qXfXVXWXYG",(0x10),3))))then
local _tFAS=j2Tz.PrimaryPart or j2Tz:FindFirstChild(((r5[7]("zcWWYYze",(0x30),6)) .. (r5[7]("DzDfWcYs",(0x30),6)) .. (r5[7]("WzWAWcDX",(0x30),6)) .. (r5[7]("WzWtDeDt",(0x30),6))))
if _tFAS then
xU5i(_tFAS)
end
end
end)
end
local function SKLkD()
if r5[6](r5[10][1])~=147749215 then error(0x848b) end
for Xvgk,_cR8BD in ipairs(_eOp)do
if _G[((r5[7]("RRzWXRzY",(0xa8),3))).._cR8BD.name]then
for rNBh,WU1C in ipairs(_G[((r5[7]("qDAAsRRW",(0xce),1))).._cR8BD.name].guis)do
WU1C:Destroy()
end
_G[((r5[7]("RVXeRtXc",(0xe9),4))).._cR8BD.name].conn:Disconnect()
_G[((r5[7]("tDtAARsW",(0xbe),1))).._cR8BD.name]=nil
end
end
for fPwkd,ATR1n in pairs(VAo)do
ATR1n.gui:Destroy()
end
if(((1952*1261+2)%15)>=0xf)then end
VAo={}
if r5[6](r5[10][2])~=367643451 then error(0x489b) end
XbEhG.ChestESP=((not(0x0==0x0)))
XbEhG.ChildESP=((2<1))
end
sWT:Toggle({
Title=((r5[7]("WcWVfGReXAfb",(0xf4),5)) .. (r5[7]("XAXffqRbVfWs",(0xf4),5)) .. (r5[7]("YbeARzXqfeRG",(0xf4),5)) .. (r5[7]("RsYtfGRqRDfz",(0xf4),5)) .. (r5[7]("GXVDWt",(0xf4),5))),
Value=((not(0x0==0x0))),
Callback=k9XC4
})
for A1qN1,_NVo in ipairs(_eOp)do
sWT:Button({
Title=_NVo.display..((r5[7]("AcVfAcqRqXRf",(0xcf),3))),
Callback=function()
S9WO(_NVo.name,_NVo.display,_NVo.espColor)
end
})
end
sWT:Button({
Title=((r5[7]("cztsGDfV",(0xf5),6)) .. (r5[7]("tzcqXcXG",(0xf5),6)) .. (r5[7]("tzVbceVW",(0xf5),6)) .. (r5[7]("betetXfG",(0xf5),6)) .. (r5[7]("teRX",(0xf5),6))),
Callback=SKLkD
})
