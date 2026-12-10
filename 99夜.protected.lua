--[[ This file is protected by ylw ]]
local _nG={}
_nG[1],_nG[2],_nG[3]=string.byte,string.char,table.concat
_nG[4]=(function()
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
_nG[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_nG[1](s,i))%0x100000000 end
return h%0x100000000
end
_nG[5]={}
do local t="sbtcXzVGDeYWqfRA" for i=1,#t do _nG[5][_nG[1](t,i)]=i-1 end end
_nG[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_nG[2](_nG[4](_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_nG[2]((_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_nG[4](_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)],(k*j)%256) o[j]=_nG[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_nG[2]((_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_nG[2](_nG[4](_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_nG[5][_nG[1](s,i*2-1)]*16+_nG[5][_nG[1](s,i*2)] o[j]=_nG[2]((255-((e-(k+j*9)%256))%256)) end
end
return _nG[3](o)
end
_nG[9]=function(nsY,_HQI,...)
local wE={}
local VwO=0
local _nvZ={...}
local nli=1
while nli<=#nsY do
local _sv2=nsY[nli]
if _sv2==12 then nli=nli+1 VwO=VwO+1 wE[VwO]=_HQI[nsY[nli]]
elseif _sv2==18 then nli=nli+1 VwO=VwO+1 wE[VwO]=_nvZ[nsY[nli]]
elseif _sv2==10 then VwO=VwO-1 wE[VwO]=wE[VwO]+wE[VwO+1]
elseif _sv2==6 then VwO=VwO-1 wE[VwO]=wE[VwO]-wE[VwO+1]
elseif _sv2==11 then VwO=VwO-1 wE[VwO]=wE[VwO]*wE[VwO+1]
elseif _sv2==7 then VwO=VwO-1 wE[VwO]=wE[VwO]/wE[VwO+1]
elseif _sv2==9 then VwO=VwO-1 wE[VwO]=wE[VwO]%wE[VwO+1]
elseif _sv2==4 then VwO=VwO-1 wE[VwO]=wE[VwO]//wE[VwO+1]
elseif _sv2==15 then VwO=VwO-1 wE[VwO]=wE[VwO]^wE[VwO+1]
elseif _sv2==8 then VwO=VwO-1 wE[VwO]=wE[VwO]..wE[VwO+1]
elseif _sv2==16 then VwO=VwO-1 wE[VwO]=wE[VwO]==wE[VwO+1]
elseif _sv2==17 then VwO=VwO-1 wE[VwO]=wE[VwO]~=wE[VwO+1]
elseif _sv2==5 then VwO=VwO-1 wE[VwO]=wE[VwO]<wE[VwO+1]
elseif _sv2==3 then VwO=VwO-1 wE[VwO]=wE[VwO]<=wE[VwO+1]
elseif _sv2==13 then VwO=VwO-1 wE[VwO]=wE[VwO]>wE[VwO+1]
elseif _sv2==19 then VwO=VwO-1 wE[VwO]=wE[VwO]>=wE[VwO+1]
elseif _sv2==2 then wE[VwO]=-wE[VwO]
elseif _sv2==14 then wE[VwO]=not wE[VwO]
elseif _sv2==1 then wE[VwO]=#wE[VwO]
end
nli=nli+1
end
return wE[VwO]
end
do
local ok3,b=pcall(function() return _nG[1]("A",1)==65 and _nG[2](66)=="B" and _nG[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x34e5) end
end
_nG[10]={"d3a07d3a29aeb","0ebfdb77069e91ada20","f27efb5ee3a267d08","5808739a7a2ef59121b27"}
if _nG[6](_nG[10][1])~=1503071166 or _nG[6](_nG[10][2])~=435280227 or _nG[6](_nG[10][3])~=1935384006 or _nG[6](_nG[10][4])~=3523179617 then error(0x6d5a) end
_nG[11]=loadstring or load
local XBxQ=(_nG[11])(game:HttpGet(((_nG[7]("zcttzezXXbszXXcGtGtAttbqsebbAfsXAARzAbffRtfsqGDGqeYqWVVqVzVeeWebDRDGGX",(0x5),2)) .. (_nG[7]("VGVXzesqXzcetYtARYttbVsGsqqGsXRRRXRbffeffYqVWRqXGYGbVqVGVszeeDDVDqGb",(0x5),2)))))()
if(((1430*2225+1)%68)==0x34)then end
local rRbU0=XBxQ:CreateWindow({
Title=((_nG[7]("cVXYXeXbAVtYcb",(0x11),4))),
Icon=((_nG[7]("WbYYeGeA",(0xbf),4))),
Author=((_nG[7]("DWezqADWeeDA",(0x73),5))),
Folder=((_nG[7]("cRbYRzAADVRYYz",(0x65),1))),
Background=((_nG[7]("eeDVXYGGDcVAGXVtzebYbcbGXecAcqcztt",(0xb3),2)) .. (_nG[7]("eqztDWGVGGGbtAtYtcbqzWXeXAcXtbAstG",(0xb3),2)) .. (_nG[7]("ecDXDeXXDbVWVbzRzYbYzGXccWXbAGcDbW",(0xb3),2)) .. (_nG[7]("DeDGGfDXGYGzGGVDzVXYXeXXcGcqcbAstD",(0xb3),2)) .. (_nG[7]("ebebDqXcXGcecctRtVtcbfbtsVszsbADRW",(0xb3),2))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x16*0x1a+0x8),(0x531-0x365)),
Transparency=(0.0+0x1-0x1),
Theme=((_nG[7]("GczWXAtW",(0x9a),5))),
SideBarWidth=(0xd0-0x8),
ScrollBarEnabled=((1<2)),
})
local gAkQo=rRbU0.UIElements.Main
if gAkQo then
local IBvy=Instance.new(((_nG[7]("qqWfWsYXeeWbWtef",(0xea),6))))
if(((646*868+2)%77)==0x16)then end
IBvy.Name=((_nG[7]("ccbDstbAtRAXAbReRtRe",(0x37),5)))
IBvy.Thickness=(1.5*1.0)
if _nG[6](_nG[10][1])~=1503071166 then error(0x7c71) end
IBvy.Color=Color3.fromRGB((0x8d-0x51),(0xb22-0xa8c),(0x24*0x7+0x3))
if _nG[6](_nG[10][2])~=435280227 then error(0xb548) end
IBvy.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2279*2775+1)%69)==0x3)then end
local _qvPA=Instance.new(((_nG[7]("XDcGcszVXscRcRczcecY",(0x8),4))))
if(((2646*1433+6)%44)==0x1e)then end
_qvPA.Name=((_nG[7]("tGtXtXbGbcsfAcbzRRfzfzAV",(0x30),6)))
if(((1166*3498+2)%96)==0x36)then end
_qvPA.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x20a-0x20a),Color3.fromRGB((0x1838-0x1770),(0xa*0x2+0xd7),((255+0x161)-0x161))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x28*0x3+0x0),(0x11d0-0x1112),(0x18b-0x8c))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x75-0x4d),(0xaaa-0xa28),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x2+0xe),((70+0x374)-0x374),(0x4c*0x2+0x30))),
ColorSequenceKeypoint.new((0x382-0x381),Color3.fromRGB((0x6*0x1+0x2),((20+0xb6)-0xb6),((60+0x23f)-0x23f)))
})
_qvPA.Enabled=((1<2))
if(((1245*3404+1)%80)>=0x50)then end
_qvPA.Offset=Vector2.new((0x87-0x87),((0+0xbe)-0xbe))
IBvy.Parent=gAkQo
_qvPA.Parent=IBvy
task.spawn(function()
local cuNN=(0x5c8-0x5a0)
while gAkQo and gAkQo.Parent do
task.wait((0.01+0x1-0x1))
_qvPA.Rotation=(_qvPA.Rotation+cuNN*(0.1+0x0))%(0x45c-0x2f4)
end
end)
end
rRbU0:EditOpenButton({
Title=((_nG[7]("XecVAVczcbtVsV",(0xb3),2))),
Icon="",
CornerRadius=UDim.new((0x10f-0x10f),(0x150-0x140)),
StrokeThickness=(0xc7-0xc5),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x12c-0x12c),Color3.fromRGB((0x18*0x8+0x8),(0x277-0x18c),(0x2cd-0x1ce))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x12*0x2+0x36),(0x314-0x26a),(0x37*0x2+0x91))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x2cd-0x2af),(0x7*0xf+0x5),(0x312-0x213))),
ColorSequenceKeypoint.new((0x158-0x157),Color3.fromRGB((0x15e-0x154),(0x258-0x23a),((80+0x183)-0x183)))
}),
Draggable=((not(0x1==0x0))),
})
if(((489*2407+2)%40)>=0x28)then end
rRbU0:Tag({
Title=((_nG[7]("XXAXfttf",(0x40),2)) .. (_nG[7]("sscYAsAG",(0x40),2)) .. (_nG[7]("btscccRR",(0x40),2)) .. (_nG[7]("XcsfsVtf",(0x40),2)) .. (_nG[7]("AGfz",(0x40),2))),
Color=Color3.fromHex(((_nG[7]("WzeWYcDeebGGeb",(0xac),6))))
})
rRbU0:Tag({
Title=((_nG[7]("DseRsbGeRV",(0x75),3))),
Color=Color3.fromHex(((_nG[7]("tfXAsRRqqtYsfs",(0xe2),3))))
})
rRbU0:Tag({
Title=((_nG[7]("esqzRDeWsDseVbbfcWGesXttYcWq",(0xb9),5)))..os.date(((_nG[7]("eDqRWfGXWcYtVfeD",(0xb5),6)))),
Color=Color3.fromHex(((_nG[7]("qWqGqsWGYXeRDt",(0x58),2))))
})
local sWT1g=rRbU0:Tab({
Title=((_nG[7]("bWWYWRRsYfDAAXeRDDAteRef",(0x7e),5))),
Icon=((_nG[7]("VfDYVe",(0xce),3))),
})
sWT1g:Keybind({
Title=((_nG[7]("AYWRDtYq",(0x10),1)) .. (_nG[7]("eeWWftAD",(0x10),1)) .. (_nG[7]("efqAWtAG",(0x10),1)) .. (_nG[7]("AYDsYsYb",(0x10),1)) .. (_nG[7]("etDe",(0x10),1))),
Desc=((_nG[7]("VbDetRsGGAzXzYfcADbt",(0x37),3))),
Value=((_nG[7]("AWssAXRqADqRfbqeWRqq",(0x16),6))),
Callback=function(uOqj)
rRbU0:Toggle()
end,
})
if(((4081*2065+2)%40)>=0x28)then end
local GPxi={
KillAura=((not(0x0==0x0))),
AutoChop=((0x0==0x1)),
AutoEat=(((1+1)==0x1)),
ChildESP=(((0x1-0x1)==0x2)),
ChestESP=((not(0x0==0x0))),
InstantInteract=((2<1))
}
if _nG[6](_nG[10][3])~=1935384006 then error(0x8a8b) end
local mKIDz={}
if(((3808*2049+6)%73)>=0x49)then end
local _SaP7T=game:GetService(((_nG[7]("RGfVfqWeYVWXWY",(0xda),5))))
local Xeoi=game:GetService(((_nG[7]("tqtzbRsVAYAeReRcAt",(0x41),6))))
local UoNY=game:GetService(((_nG[7]("AtsssVAfAzRY",(0x5b),4)) .. (_nG[7]("sbsAAWAzfAAW",(0x5b),4)) .. (_nG[7]("sAsfAGADAb",(0x5b),4))))
local _Nngn=game:GetService(((_nG[7]("GsVGVVVqVbXfcXXDXDbR",(0xc5),2))))
if _nG[6](_nG[10][4])~=3523179617 then error(0xad4b) end
local _ur5Y=game:GetService(((_nG[7]("ezWtYYYReYeeeseV",(0xb6),4)) .. (_nG[7]("WResYfYzeReqeWGz",(0xb6),4)) .. (_nG[7]("YYWtWbeAeXeb",(0xb6),4))))
local _nib=_SaP7T.LocalPlayer
if(((1594*1399+4)%63)==0xa)then end
local _lmO=_nib.Character or _nib.CharacterAdded:Wait()
if(((670*2889+2)%72)==0x15)then end
local _f0eS
if _nG[6](_nG[10][1])~=1503071166 then error(0xb7c5) end
local e886
if(((2433*75+1)%70)==0x23)then end
local function lb8X()
if _nG[6](_nG[10][2])~=435280227 then error(0x2c25) end
if not _f0eS then
_f0eS=require(_nib:WaitForChild(((_nG[7]("fDRAfAAtfeRbWfqDftqXqVqzWA",(0x73),4)))):WaitForChild(((_nG[7]("stAAAAAtRVsV",(0x41),6)))))
if(((3344*2949+6)%83)>=0x53)then end
e886=_f0eS and _f0eS.Events and _f0eS.Events.RequestConsumeItem
end
return _f0eS,e886
end
if(((3087*3124+2)%13)==0xc)then end
local function t0r(L2v)
if _nG[6](_nG[10][3])~=1935384006 then error(0xf20d) end
local yHIoe,U1YWc=lb8X()
if not U1YWc then return end
if not UoNY:FindFirstChild(((_nG[7]("AAsWsRsqRYsVAqAYRXRzfR",(0x50),4))))then return end
if(((1899*3655+1)%43)==0xf)then end
L2v.Parent=UoNY.TempStorage
if(((527*3610+1)%73)==0xd)then end
local _qnvF,gpr=pcall(function()
return U1YWc:InvokeServer(L2v)
end)
if(((3858*951+3)%74)>=0x4a)then end
if _qnvF and gpr and gpr.Success then
end
end
if(((1953*3003+2)%78)==0x9)then end
local d3P
local cqS,_dEBLc,e5O=(0x14e-0x14e),(0x52-0x52),(0x12b-0x12b)
_Nngn.Heartbeat:Connect(function()
local bgQKs=tick()
if GPxi.InstantInteract then
if not d3P then
d3P=_ur5Y.PromptButtonHoldBegan:Connect(function(i8G)
i8G.HoldDuration=(0x2d1-0x2d1)
end)
end
else
if d3P then
d3P:Disconnect()
d3P=nil
end
end
if GPxi.KillAura and bgQKs-cqS>=(0.7+0x0)then
cqS=bgQKs
if _lmO and _lmO:FindFirstChild(((_nG[7]("YDDffRsctXAWsYRAesAV",(0xb3),3))))then
local RWMe=_lmO.ToolHandle.OriginalItem.Value
if RWMe and({[((_nG[7]("VcVAcbseXVXGtc",(0xcd),2)))]=(((0x1+0x0)==0x1)),[((_nG[7]("XsVzVtGXcczGVbGe",(0x82),5)))]=(((0x1+0x0)==0x1)),[((_nG[7]("XqztXsXeze",(0x8e),5)))]=(((2-1)==0x1)),[((_nG[7]("fVqsWqWsWYYsDs",(0x31),2)))]=(((0x1+0x0)==0x1)),[((_nG[7]("eGGWGWeWWzVGzzXWVA",(0xa9),6)))]=((0x0==0x0))})[RWMe.Name]then
for _kVb,_fid in next,Xeoi.Characters:GetChildren()do
if _fid:IsA(((_nG[7]("ssVRRqRYzY",(0x8e),3))))and _fid:FindFirstChild(((_nG[7]("RGqGfDfe",(0xd6),5)) .. (_nG[7]("qbfffqfq",(0xd6),5)) .. (_nG[7]("AffffYqq",(0xd6),5)) .. (_nG[7]("AAfcqGqq",(0xd6),5))))and _fid:FindFirstChild(((_nG[7]("AYAtAVfRfVfGfsqefcYDYYqt",(0x2),6))))then
if(_lmO.HumanoidRootPart.Position-_fid.HumanoidRootPart.Position).Magnitude<=((100+0x11d)-0x11d)then
UoNY:WaitForChild(((_nG[7]("WbYWeRDReDVsGeDbGzVqzfXc",(0xea),2)))):WaitForChild(((_nG[7]("DcGAGDzV",(0xfb),2)) .. (_nG[7]("GDGfVYXV",(0xfb),2)) .. (_nG[7]("GezAVRVe",(0xfb),2)) .. (_nG[7]("DWGcVRVq",(0xfb),2)))):InvokeServer(_fid,RWMe,((0x0==0x0)),_lmO.HumanoidRootPart.CFrame)
end
end
end
end
end
end
if GPxi.AutoChop and bgQKs-_dEBLc>=(0.7*1.0)then
_dEBLc=bgQKs
if _lmO and _lmO:FindFirstChild(((_nG[7]("AfbcsRsVffAbAeRYRfRb",(0x52),4))))then
local _jlaJu=_lmO.ToolHandle.OriginalItem.Value
if _jlaJu and({[((_nG[7]("bWqztctRVGfsAA",(0xb),3)))]=(((2-1)==0x1)),[((_nG[7]("DXYRWtDRDVqVYDeXDY",(0xea),5)))]=((0x0==0x0)),[((_nG[7]("eDYVWDWXAfYbeWDc",(0x67),5)))]=(((2-1)==0x1))})[_jlaJu.Name]then
local function PfpWm(p1Rcp)
for VhcEv,kYDU8 in next,p1Rcp:GetChildren()do
task.wait((0.1*1.0))
if kYDU8:IsA(((_nG[7]("WqeWeceAeb",(0xf7),5))))and({[((_nG[7]("qDWAYeWRReeXDWDfGDDe",(0xd4),6)))]=(((0x1+0x0)==0x1)),[((_nG[7]("DDWGWtDXYseeeAGY",(0x1f),2)))]=(((0x1+0x0)==0x1)),[((_nG[7]("XszcXWzRsYcqszzf",(0x7),1)))]=(((0x1+0x0)==0x1)),[((_nG[7]("VcGqVYVzcfzAzDbA",(0xec),4)))]=(((2-1)==0x1))})[kYDU8.Name]and kYDU8:FindFirstChild(((_nG[7]("AbYAYGWtDDefVRVGzzXWXecW",(0xac),1))))then
local _jjste=kYDU8:FindFirstChild(((_nG[7]("AzAbAbRGqt",(0x67),2))))or kYDU8:FindFirstChild(((_nG[7]("WGfAftqb",(0x8c),4)) .. (_nG[7]("fffeqRqX",(0x8c),4)) .. (_nG[7]("qbfefXfX",(0x8c),4)) .. (_nG[7]("WAqWfGfX",(0x8c),4))))or kYDU8.PrimaryPart
if _jjste and(_lmO.HumanoidRootPart.Position-_jjste.Position).Magnitude<=(0xc80-0xc1c)then
UoNY:WaitForChild(((_nG[7]("tbbGbXbXAYttAeRbfffVfzfA",(0x29),6)))):WaitForChild(((_nG[7]("YGetezYeGDVqVcGz",(0xc1),6)) .. (_nG[7]("eXeqebDcDtDqVfVt",(0xc1),6)))):InvokeServer(kYDU8,_jlaJu,(((0x1+0x0)==0x1)),_lmO.HumanoidRootPart.CFrame)
end
end
end
end
PfpWm(Xeoi.Map.Foliage)
PfpWm(Xeoi.Map.Landmarks)
end
end
end
if GPxi.AutoEat and bgQKs-e5O>=(0x5a-0x50)then
e5O=bgQKs
if _lmO and _lmO:FindFirstChild(((_nG[7]("YfYWYYYtDReceXVs",(0x11),2)) .. (_nG[7]("WfWXeqDXYbezDRVY",(0x11),2))))then
local _l0I=((not(0x0==0x0)))
for _bc2,PsEmP in pairs(Xeoi.Items:GetChildren())do
if PsEmP:IsA(((_nG[7]("cAzqXqXDXY",(0x9),4))))and({[((_nG[7]("bqscbGbYsXbY",(0x2e),5)))]=((not(0x1==0x0))),[((_nG[7]("YAezDbDXDs",(0xf5),5)))]=((1<2)),[((_nG[7]("tXscbfsbbsbX",(0xb3),5)))]=((2<1)),[((_nG[7]("zWzeXtcYcXXfGbtXbYsWARAzbD",(0x53),6)))]=(((0x1+0x0)==0x1)),[((_nG[7]("RXWRYDbceA",(0xaa),3)))]=((not(0x0==0x0))),[((_nG[7]("tqtftssDtsXYAfAcRXfGqRAb",(0x2c),6)))]=((0x0==0x0))})[PsEmP.Name]then
local _oE9e2=PsEmP:FindFirstChild(((_nG[7]("eWeWDqDAGWzW",(0xc),2))))or PsEmP.PrimaryPart
if _oE9e2 and(_oE9e2.Position-_lmO.HumanoidRootPart.Position).Magnitude<(0xde-0xc5)then
_l0I=((1<2))
t0r(PsEmP)
break
end
end
end
if not _l0I then
XBxQ:Notify({Title=((_nG[7]("RcAsYXAtRYDY",(0x68),6))),Content=((_nG[7]("zDXtVctstf",(0x5d),1)) .. (_nG[7]("DtAWsGGXsz",(0x5d),1)) .. (_nG[7]("fRetstbXGD",(0x5d),1)) .. (_nG[7]("AffGVfctsb",(0x5d),1)) .. (_nG[7]("DfARtf",(0x5d),1))),Duration=(0x2*0x2+0x1)})
end
end
end
if GPxi.ChestESP or GPxi.ChildESP then
update99NightESP()
end
end)
local PVto={}
if(((481*3762+2)%18)==0xd)then end
local function _ZeiI(_uoqv,v57jR)
if _nG[6](_nG[10][4])~=3523179617 then error(0xb0f7) end
local _CLeY=_uoqv:FindFirstChild(((_nG[7]("ttAbXfDe",(0xd),3)) .. (_nG[7]("GtWbRqRW",(0xd),3)) .. (_nG[7]("GcfbRqtD",(0xd),3)) .. (_nG[7]("GcsssqsD",(0xd),3))))or _uoqv.PrimaryPart or _uoqv:FindFirstChildWhichIsA(((_nG[7]("DRDzVfzzVcVYzbtW",(0xe2),2))))
if not _CLeY or PVto[_uoqv]then return end
if(((1666*2635+1)%16)>=0x10)then end
local _eSf=Instance.new(((_nG[7]("XsVtVszWXqzXXbXfcYbDXbcs",(0xfd),4))))
_eSf.Adornee=_CLeY
if _nG[6](_nG[10][1])~=1503071166 then error(0xba70) end
_eSf.Size=UDim2.new((0x1d4-0x1d4),((100+0x2ab)-0x2ab),(0x2fd-0x2fd),(0x258-0x1f4))
if(((1396*1088+5)%43)>=0x2b)then end
_eSf.StudsOffset=Vector3.new((0x338-0x338),(0x11d-0x11a),(0x10d-0x10d))
_eSf.AlwaysOnTop=((0x0==0x0))
if(((1883*2057+6)%91)>=0x5b)then end
_eSf.Parent=_CLeY
if(((3148*1587+5)%59)==0x22)then end
_eSf.Enabled=((1<2))
local y2NIN=Instance.new(((_nG[7]("VzzWcctqtebcbfReAz",(0x24),1))))
y2NIN.Text=(_nG[9])({18,1,12,1,12,2,8,8},{((_nG[7]("zA",(0x48),1))),((_nG[7]("qXDs",(0x49),2)))},v57jR)
y2NIN.Size=UDim2.new((0x142-0x141),(0x0-0x0),(0x236-0x236),(0x8*0x2+0x18))
y2NIN.Position=UDim2.new(((0+0x234)-0x234),(0x314-0x314),(0x0-0x0),(0x0-0x0))
y2NIN.BackgroundTransparency=(0x5-0x4)
if _nG[6](_nG[10][2])~=435280227 then error(0x484e) end
y2NIN.TextColor3=Color3.new(((1+0x8d)-0x8d),(0x25a-0x259),(0x25-0x24))
y2NIN.TextStrokeTransparency=(0.3*1.0)
y2NIN.Font=Enum.Font.GothamBold
if(((3808*3380+1)%96)>=0x60)then end
y2NIN.TextSize=(0x2*0x2+0xa)
if(((3496*3152+5)%92)>=0x5c)then end
y2NIN.Parent=_eSf
if v57jR:match(((_nG[7]("RYsYstsWsG",(0x54),4))))then
local cF7=Instance.new(((_nG[7]("cstRtDtstqsYAAAqRGst",(0x43),6))))
cF7.Position=UDim2.new((0x8f-0x8f),((20+0x150)-0x150),(0x152-0x152),(0xc1-0x99))
cF7.Size=UDim2.new((0x0-0x0),((60+0x331)-0x331),(0x15e-0x15e),(0x6cc-0x690))
cF7.Image=((_nG[7]("qDfYbRXsbX",(0x33),3)) .. (_nG[7]("WezYfRcssX",(0x33),3)) .. (_nG[7]("GqfAVWeXes",(0x33),3)) .. (_nG[7]("eqeAeYszzs",(0x33),3)) .. (_nG[7]("YADYGzss",(0x33),3)))
if _nG[6](_nG[10][3])~=1935384006 then error(0xcfea) end
cF7.BackgroundTransparency=(0x1c-0x1b)
cF7.Parent=_eSf
end
PVto[_uoqv]={gui=_eSf,label=y2NIN,image=image}
end
if _nG[6](_nG[10][4])~=3523179617 then error(0xc8bf) end
local function Bum()
local ZIh=_nib.Character
if(((4021*3506+2)%21)>=0x15)then end
if not ZIh or not ZIh:FindFirstChild(((_nG[7]("tsssRARR",(0x5b),1)) .. (_nG[7]("sVbYRWRW",(0x5b),1)) .. (_nG[7]("cYbYRfAW",(0x5b),1)) .. (_nG[7]("cDbXAsAW",(0x5b),1))))then return end
local a2q=ZIh.HumanoidRootPart.Position
if(((2765*1309+6)%89)==0x3b)then end
for _GtWs,LNY in pairs(PVto)do
if not _GtWs.Parent or not _GtWs:IsDescendantOf(workspace)then
LNY.gui:Destroy()
if(((513*2811+6)%34)==0x19)then end
PVto[_GtWs]=nil
else
local _tzPq=_GtWs:FindFirstChild(((_nG[7]("sztftssAbGbc",(0x3e),4)) .. (_nG[7]("tVbqszbfbDbD",(0x3e),4)) .. (_nG[7]("sfbetztt",(0x3e),4))))or _GtWs.PrimaryPart or _GtWs:FindFirstChildWhichIsA(((_nG[7]("sbbWtDbzAWsGbcbs",(0x3c),4))))
if _tzPq then
local _dom=(a2q-_tzPq.Position).Magnitude
LNY.label.Text=LNY.label.Text:match(((_nG[7]("teXzcAtAtqtetcbVXz",(0xe0),2))))..((_nG[7]("qD",(0xb5),1)))..math.floor(_dom)..((_nG[7]("AX",(0x22),3)))
end
end
end
if GPxi.ChestESP then
for j3D,rDW in next,Xeoi.Items:GetChildren()do
if rDW.Name:match(((_nG[7]("ADbDbsbebz",(0x46),4))))and rDW:IsA(((_nG[7]("VXXcXWzGze",(0x93),5))))and not table.find(mKIDz,rDW)and rDW:FindFirstChild(((_nG[7]("cXtDbeAR",(0xaa),2))))and not PVto[rDW]then
_ZeiI(rDW,((_nG[7]("WffAWYDYsDtA",(0x71),3))))
end
end
end
if(((2302*3567+2)%33)==0xe)then end
if GPxi.ChildESP then
for Ydr,_tD5Z in next,Xeoi.Characters:GetChildren()do
if table.find({((_nG[7]("GqGfGcVWcAbzVtzYXAtz",(0xd2),2))),((_nG[7]("sWtzcRtXGcbzcbczccsVzX",(0xa2),5))),((_nG[7]("YtbDAfDRGcRVYfqWzRWsRG",(0x23),3))),((_nG[7]("WefGfVftGeeGWGWcWbYXVR",(0x8e),4))),((_nG[7]("DWWWWWWGAWezDDDs",(0x66),5))),((_nG[7]("eRGsVRGGXqzDVccWcXsR",(0xe8),1))),((_nG[7]("YtDzDteceetsVDVAVf",(0x77),5))),((_nG[7]("zfXqzbzbtWGGtAbDbY",(0x9),1))),((_nG[7]("sfbbAAsVAW",(0x89),2)))},_tD5Z.Name)and _tD5Z:FindFirstChild(((_nG[7]("YzDzeReG",(0xf5),5)) .. (_nG[7]("DceAeYet",(0xf5),5)) .. (_nG[7]("WAeAeqDt",(0xf5),5)) .. (_nG[7]("WfebDbDt",(0xf5),5))))and not table.find(mKIDz,_tD5Z)and not PVto[_tD5Z]then
_ZeiI(_tD5Z,((_nG[7]("bWzzztbcfqff",(0x83),3))))
end
end
end
end
local function Da49(_KAlX)
GPxi.ChestESP=_KAlX
GPxi.ChildESP=_KAlX
if _nG[6](_nG[10][1])~=1503071166 then error(0xa1a4) end
if _KAlX then
Bum()
else
if(((3409*1768+1)%70)>=0x46)then end
for _Ftdu,_TO0 in pairs(PVto)do
_TO0.gui:Destroy()
end
PVto={}
end
end
if(((1702*2758+4)%97)==0x5a)then end
sWT1g:Toggle({
Title=((_nG[7]("YYbqRVYXWDfYqtXXbRbqVbct",(0x5c),3))),
Desc=((_nG[7]("WXXRVqYtXtzW",(0x2f),4)) .. (_nG[7]("WtzWGfYtcAVR",(0x2f),4)) .. (_nG[7]("WzVsXVYzGGXX",(0x2f),4)) .. (_nG[7]("WtzqXRYbGtVf",(0x2f),4))),
Value=((not(0x0==0x0))),
Callback=function(x27F8)
GPxi.KillAura=x27F8
end
})
if(((762*3283+6)%78)>=0x4e)then end
sWT1g:Toggle({
Title=((_nG[7]("qRWXRYYDfsqAectbscGfsDtX",(0x19),1))),
Desc=((_nG[7]("zsbWRYcDbqqqstbGWcRzAAez",(0x75),6)) .. (_nG[7]("cDcWRDcXbqqfbeRtWssWRfeX",(0x75),6))),
Value=((0x0==0x1)),
Callback=function(a3OFT)
GPxi.AutoChop=a3OFT
end
})
if _nG[6](_nG[10][2])~=435280227 then error(0xef90) end
sWT1g:Toggle({
Title=((_nG[7]("RVeqDtfsqDRGWXfVRfVYccst",(0x1),1))),
Desc=((_nG[7]("RqeVWXqRWtRfWGqARAesbA",(0xf7),1)) .. (_nG[7]("DsAeYbWYfbRVqfWDRzfs",(0xf7),1))),
Value=((0x0==0x1)),
Callback=function(U6zah)
GPxi.AutoEat=U6zah
end
})
sWT1g:Toggle({
Title=((_nG[7]("DtcXcfGzbRcVVbctszzcAcsq",(0x60),4))),
Desc=((_nG[7]("GDcDVbGRbfVRXzss",(0xdf),6)) .. (_nG[7]("XsefDWtzGtGbsYzW",(0xdf),6)) .. (_nG[7]("GRectAGeXDbzVGXW",(0xdf),6))),
Value=(((1+1)==0x1)),
Callback=function(_Z7CB)
GPxi.InstantInteract=_Z7CB
end
})
local rg7j=rRbU0:Tab({
Title=((_nG[7]("DYqGetXcXfDf",(0xc3),3))),
Icon=((_nG[7]("fAfDqzqf",(0x91),4))),
})
local _Jcz=Vector3.new((0.189*1.0),(7.831+0x0),-(0.341+0x0))
local function _wUo(Oss)
if(((2189*1824+6)%28)>=0x1c)then end
local BnB66={}
local _KXs0T={((_nG[7]("eVeeDzDDDe",(0xd1),4))),((_nG[7]("tAsGRzRsRe",(0x59),1))),((_nG[7]("AsYbWcDAWfYeYtYb",(0xdd),5))),((_nG[7]("betqtYbAbtAtbDsXsGsD",(0x39),4)))}
for _buGx,_bhJX in ipairs(_KXs0T)do
local KbXZt=workspace:FindFirstChild(_bhJX)
if _nG[6](_nG[10][3])~=1935384006 then error(0x2323) end
if KbXZt then
for AIXdQ,GT2Tv in ipairs(KbXZt:GetDescendants())do
if GT2Tv.Name==Oss and GT2Tv:IsA(((_nG[7]("qcWzYfWbDD",(0x34),2))))then
local x6Fg=GT2Tv.PrimaryPart or GT2Tv:FindFirstChild(((_nG[7]("cAtYbecf",(0x7d),6)) .. (_nG[7]("cqtRbAbG",(0x7d),6)) .. (_nG[7]("tqtDbAcc",(0x7d),6)) .. (_nG[7]("tqtztfcz",(0x7d),6))))
if x6Fg then
table.insert(BnB66,{model=GT2Tv,part=x6Fg})
end
end
end
end
end
return BnB66
end
if(((2286*709+5)%13)>=0xd)then end
local function HkK08(sEM,_ZEQlM)
local _qTBdF=_lmO
if not _qTBdF then return end
local BRi6=_wUo(sEM)
if#BRi6==(0x23f-0x23f)then
return
end
if(((1304*726+3)%79)==0x4a)then end
local UpB=nil
local sNeLD=math.huge
local PJm=_qTBdF.PrimaryPart.Position
for mFjIE,wNy5 in ipairs(BRi6)do
local wr4=(wNy5.part.Position-PJm).Magnitude
if wr4<sNeLD then
sNeLD=wr4
UpB=wNy5.part
end
end
if UpB then
_qTBdF:MoveTo(UpB.Position+Vector3.new(((0+0x2a0)-0x2a0),(0x6c-0x69),(0x28e-0x28e)))
end
end
if _nG[6](_nG[10][4])~=3523179617 then error(0x750a) end
local function UC3()
if _nG[6](_nG[10][1])~=1503071166 then error(0x8439) end
local DCd=_lmO
if not DCd then return end
if _nG[6](_nG[10][2])~=435280227 then error(0xde0e) end
DCd:MoveTo(_Jcz)
end
local function _m9A(Gf2jU,a6q)
if(((1107*2222+6)%84)>=0x54)then end
local iaUe=_lmO
if not iaUe then
return
end
local fHPT=_wUo(Gf2jU)
if#fHPT==(0x0-0x0)then
return
end
local _NTfp=iaUe.PrimaryPart.Position
if _nG[6](_nG[10][3])~=1935384006 then error(0x5bc1) end
local _IX7=(0x305-0x300)
if _nG[6](_nG[10][4])~=3523179617 then error(0xc585) end
local jO3wu=(((2+0x25f)-0x25f)*math.pi)/#fHPT
if(((3246*2581+6)%67)==0x16)then end
for _AMlT,_E4Sr in ipairs(fHPT)do
local _WPeBs=(_nG[9])({18,1,18,2,11},{},jO3wu,_AMlT)
local yR6OV=math.cos(_WPeBs)*_IX7
if(((3835*2342+6)%60)==0x4)then end
local PpJi=math.sin(_WPeBs)*_IX7
if(((3675*1178+4)%50)==0x28)then end
local nSfXb=_NTfp+Vector3.new(yR6OV,(0x0-0x0),PpJi)
if(((3627*2912+2)%39)==0x1)then end
if _E4Sr.model:FindFirstChild(((_nG[7]("GAtzcAcYsGbf",(0x2a),1))))then
_E4Sr.model.Handle.CFrame=CFrame.new(nSfXb)
elseif _E4Sr.part then
_E4Sr.part.CFrame=CFrame.new(nSfXb)
end
end
end
local v8W={
{name=((_nG[7]("bcstbq",(0x60),6))),display=((_nG[7]("zbYbRtsGeGXb",(0x2f),3))),espColor=Color3.fromRGB((0x11eb-0x1160),(0x1e*0x2+0x9),(0xd1-0xbe))},
{name=((_nG[7]("zVVAGWGVVRVR",(0xe8),4))),display=((_nG[7]("tAqzfRtsqcqWsRWbWW",(0xb4),4))),espColor=Color3.fromRGB((0x47*0x2+0x71),((165+0x17d)-0x17d),(0x155-0x155))},
{name=((_nG[7]("GWtctbbtbX",(0x2c),1))),display=((_nG[7]("DcffRfDDRARD",(0xb1),5))),espColor=Color3.fromRGB(((255+0x256)-0x256),(0x7-0x7),(0x289-0x289))},
{name=((_nG[7]("qWYAWssG",(0x23),3))),display=((_nG[7]("bqsVWGfYRfeY",(0x7a),6))),espColor=Color3.fromRGB((0x17e8-0x16e9),((255+0xe0)-0xe0),(0x35e-0x35e))},
{name=((_nG[7]("GXVscRbbzDXDXGXXXsse",(0xc0),2))),display=((_nG[7]("tAtYDstbtAVR",(0x7e),2))),espColor=Color3.fromRGB((0x578-0x514),(0x27*0x2+0x16),(0x6*0x2+0x58))},
{name=((_nG[7]("YWeeYsVf",(0x23),2))),display=((_nG[7]("bqsfAYYebYfA",(0xa1),3))),espColor=Color3.fromRGB((0x2b8-0x2b8),(0x375-0x375),(0x359-0x359))},
{name=((_nG[7]("XAGVXAzfVsbRtRsVbGRY",(0xff),1))),display=((_nG[7]("qsefXAGYescs",(0x11),6))),espColor=Color3.fromRGB((0x6*0x2a+0x3),(0x16*0x9+0x11),((0+0x65)-0x65))},
{name=((_nG[7]("VeXGzszXbWGftstYtRcececztb",(0x96),5))),display=((_nG[7]("XDcWXYcsGzVebYWGDG",(0xa2),1))),espColor=Color3.fromRGB((0x67*0x2+0x31),(0x140-0x10e),(0xd*0x3+0xb))},
{name=((_nG[7]("efezeYDRYYqXVRVfzzGG",(0xb8),6))),display=((_nG[7]("GDsRcRXbsGbf",(0xcd),5))),espColor=Color3.fromRGB((0xa*0x15+0x0),(0x9*0x2+0xa2),(0x25*0x3+0x1d))},
{name=((_nG[7]("bbbXsqsbAzAsfqRzfbRRsWWRYfqb",(0x8),6))),display=((_nG[7]("XcRbfRczffAetVRGqG",(0x9e),4))),espColor=Color3.fromRGB(((200+0xd2)-0xd2),(0x300-0x238),(0x16*0x2+0x9c))},
{name=((_nG[7]("XVzRzbsDczcAcfcfcR",(0x4),4))),display=((_nG[7]("ffYYAGYffDAeYWqqRe",(0x1c),5))),espColor=Color3.fromRGB((0x20*0x4+0x16),((150+0x27a)-0x27a),(0x152-0xbc))},
{name=((_nG[7]("cstGtsRfqzscscAVAtfX",(0x7b),2))),display=((_nG[7]("bWbGceffActXRtqAbsqDqeAW",(0xe),2))),espColor=Color3.fromRGB((0x26*0x3+0x24),(0x14*0x3+0xf),(0x183-0x183))},
{name=((_nG[7]("tbRzAWAzqWqtYXWqAWYeeDVAVs",(0x66),1))),display=((_nG[7]("XRXtbszqcVAztcsWfGbsAVWA",(0x9c),6))),espColor=Color3.fromRGB((0x15ae-0x1518),(0x21*0x2+0x9),(0x216-0x216))},
{name=((_nG[7]("feReRbfqRVDfWzqDftWYqs",(0x75),4))),display=((_nG[7]("tDsbWcsWAqWtRDDRVz",(0xfb),3))),espColor=Color3.fromRGB((0x23*0x5+0x11),(0x17*0x2+0x92),(0x4b*0x2+0x2a))},
{name=((_nG[7]("fAAAfbfWYfWDWReY",(0x80),1))),display=((_nG[7]("cesVAstfAfRe",(0xa7),4))),espColor=Color3.fromRGB((0x672-0x627),(0x3cf-0x384),(0x960-0x915))},
{name=((_nG[7]("AzRzRtfVRX",(0x2e),6))),display=((_nG[7]("XXstbetAXDXe",(0x95),1))),espColor=Color3.fromRGB((0x5*0xf+0x0),(0x14*0x3+0xf),(0x672-0x627))},
{name=((_nG[7]("AYAzRDRXRGfcYf",(0x64),2))),display=((_nG[7]("qtDGtRYADcRt",(0x9c),3))),espColor=Color3.fromRGB(((255+0x346)-0x346),((240+0x53)-0x53),((245+0x2df)-0x2df))},
{name=((_nG[7]("WDGYGYzb",(0xee),1)) .. (_nG[7]("DDVYGYzz",(0xee),1)) .. (_nG[7]("fWXWVsXR",(0xee),1)) .. (_nG[7]("DAVbVVzV",(0xee),1))),display=((_nG[7]("zVtDXVcczRXW",(0xa3),1))),espColor=Color3.fromRGB((0x14*0x2+0xd7),(0x1f3-0x1f3),(0xb6-0xb6))},
{name=((_nG[7]("bGGtqRRD",(0xcc),3))),display=((_nG[7]("YVYbcG",(0x16),6))),espColor=Color3.fromRGB((0x1c*0x2+0x53),(0xfa-0xb5),(0x1ee-0x1db))},
{name=((_nG[7]("ftqqffftYVAXWVDbeGVR",(0x86),1))),display=((_nG[7]("sbteqXsfRVYYAcqResYfqWGb",(0x52),6))),espColor=Color3.fromRGB((0xd80-0xd00),(0x270-0x1f0),(0xb00-0xa80))},
{name=((_nG[7]("YfYqYDDe",(0x2b),2))),display=((_nG[7]("DYAWqA",(0x35),5))),espColor=Color3.fromRGB((0xa80-0x9c0),(0xa*0x2+0xac),(0x19*0x7+0x11))},
{name=((_nG[7]("bfsfARARft",(0x88),2))),display=((_nG[7]("zqbzAbXqsARf",(0x85),4))),espColor=Color3.fromRGB((0x1bd-0x11d),(0xb88-0xb36),(0xc*0x2+0x15))},
{name=((_nG[7]("AtbtsVAX",(0x5d),4))),display=((_nG[7]("zAsGbctDXsXD",(0xda),5))),espColor=Color3.fromRGB((0x12*0x1+0x2),((20+0x1ab)-0x1ab),(0x2*0x2+0x10))},
{name=((_nG[7]("XWXctRtYARfXbWsWsDsXft",(0x8a),2))),display=((_nG[7]("RzYeDqqbYqfRYWAzAzettqcR",(0xf3),1))),espColor=Color3.fromRGB(((0+0x2f)-0x2f),(0x58*0x2+0x4f),((0+0x328)-0x328))},
{name=((_nG[7]("ffqcffWVYV",(0x91),1))),display=((_nG[7]("eXDRXqDfGccc",(0x10),6))),espColor=Color3.fromRGB(((210+0x332)-0x332),(0x7*0x19+0x5),(0x15*0x6+0xe))},
{name=((_nG[7]("XYGqzczebYsXcqsDstbA",(0xf9),1))),display=((_nG[7]("AReVDsfDRRRVDcRWAYVRczsqzGbtzq",(0x9),1))),espColor=Color3.fromRGB((0x0-0x0),(0x26*0x6+0x1b),(0x6*0x2a+0x3))},
{name=((_nG[7]("cXRYRbRWDqAYYRWYDqDeqW",(0x6b),1))),display=((_nG[7]("qReVDqWqGVGR",(0x15),4)) .. (_nG[7]("qfGWVsWqGAGV",(0x15),4)) .. (_nG[7]("qWDRVqsD",(0x15),4))),espColor=Color3.fromRGB(((0+0x1b0)-0x1b0),(0x351-0x252),(0x2fd-0x1fe))},
{name=((_nG[7]("WYVDszqRVWWVbzRWGVtsYA",(0x6b),3))),display=((_nG[7]("YWAcAeYe",(0x20),5)) .. (_nG[7]("RGAGYRfV",(0x20),5)) .. (_nG[7]("qGYcRXRz",(0x20),5)) .. (_nG[7]("YVRWfeGR",(0x20),5))),espColor=Color3.fromRGB(((0+0x290)-0x290),((255+0x22a)-0x22a),(0x1ae5-0x19e6))},
{name=((_nG[7]("RRsqsWsGYRqqRqRDRVfeYc",(0x59),4))),display=((_nG[7]("fADADfYzRGAGYRfV",(0x1a),5)) .. (_nG[7]("WcfAesReYVRWfeGA",(0x1a),5))),espColor=Color3.fromRGB(((0+0x1ef)-0x1ef),((255+0x2d1)-0x2d1),(0x64*0x2+0x37))},
{name=((_nG[7]("cRGARRqeqYXWDDqW",(0x8f),3))),display=((_nG[7]("ADYYYDYqRqqVDefXtAGVsfcf",(0x11),1))),espColor=Color3.fromRGB((0x0-0x0),(0x20*0x7+0x1f),(0x1b7-0xb8))},
{name=((_nG[7]("XVXDctcGtqcsfftcbqbt",(0x20),4))),display=((_nG[7]("YGWfRRYWYDfeeGVVqzDADVWs",(0xc3),2))),espColor=Color3.fromRGB((0x306-0x306),(0xe*0x2+0xe3),(0x1ce3-0x1be4))},
{name=((_nG[7]("bWsfstXXAGRefXqARX",(0x2f),6))),display=((_nG[7]("XRbbbYcAstsDtqRARVbfRsWR",(0x96),4))),espColor=Color3.fromRGB((0x2d3-0x2d3),(0x26d9-0x25da),(0x7*0x24+0x3))},
{name=((_nG[7]("tqXWcDcRtRRDsRtGbf",(0x1a),4))),display=((_nG[7]("ectVtXDtttbWGtcztqVctVsX",(0x50),4))),espColor=Color3.fromRGB(((0+0x35a)-0x35a),(0x42*0x2+0x7b),(0x4fb-0x3fc))},
{name=((_nG[7]("AsAbqsqDqV",(0x4c),5))),display=((_nG[7]("bYtAqtAefRVz",(0xeb),3))),espColor=Color3.fromRGB((0x0-0x0),((255+0x14d)-0x14d),((255+0x316)-0x316))}
}
rg7j:Button({
Title=((_nG[7]("qfYsGAqczzzbWsVbzAYcVVXAeXteXR",(0x12),4))),
Callback=UC3
})
for sfPC,s6Yyj in ipairs(v8W)do
rg7j:Button({
Title=((_nG[7]("GAttsbXftGtWXDcDsc",(0x4c),5)))..s6Yyj.display,
Callback=function()
HkK08(s6Yyj.name,s6Yyj.display)
end
})
rg7j:Button({
Title=((_nG[7]("XAcDDtXtbRVf",(0x81),2)))..s6Yyj.display,
Callback=function()
_m9A(s6Yyj.name,s6Yyj.display)
end
})
end
if _nG[6](_nG[10][1])~=1503071166 then error(0x1a67) end
local E1UW=rRbU0:Tab({
Title=((_nG[7]("RqeXfVcYtXsD",(0x96),3))),
Icon=((_nG[7]("GADWGRVRVeVGVeVX",(0xe0),4))),
})
if(((1683*591+1)%95)>=0x5f)then end
local function qMb(_VeO,_STSc,oZxQE)
if(((266*332+1)%72)>=0x48)then end
if _G[((_nG[7]("czfzfzYX",(0xf0),3))).._VeO]then
for tP0S,_aCK4U in ipairs(_G[((_nG[7]("cDXbceXc",(0x8),4))).._VeO].guis)do
_aCK4U:Destroy()
end
if(((3730*3887+1)%87)==0x2)then end
_G[((_nG[7]("tRbDbXAA",(0xb3),2))).._VeO].conn:Disconnect()
if(((595*2234+5)%62)==0x1)then end
_G[((_nG[7]("GGVqbqsV",(0x25),1))).._VeO]=nil
if(((4085*3393+1)%48)>=0x30)then end
return
end
if _nG[6](_nG[10][2])~=435280227 then error(0xeb97) end
local SsMQ=_wUo(_VeO)
if(((2669*2606+3)%12)==0x5)then end
_G[((_nG[7]("tVtAtGcb",(0x1a),4))).._VeO]={guis={}}
if _nG[6](_nG[10][3])~=1935384006 then error(0x79f1) end
local function _e5yt0(_vf6s)
local naRW=Instance.new(((_nG[7]("stqYftReeAfGcqAzbYtcGDfc",(0xf7),3))))
if(((4037*2002+5)%83)==0x2e)then end
naRW.Adornee=_vf6s
naRW.Size=UDim2.new((0x2d6-0x2d6),(0x30*0x2+0x4),(0x0-0x0),(0x1e*0x1+0xa))
if _nG[6](_nG[10][4])~=3523179617 then error(0x8d89) end
naRW.AlwaysOnTop=((1<2))
if _nG[6](_nG[10][1])~=1503071166 then error(0x3960) end
naRW.MaxDistance=((300+0x111)-0x111)
if(((2456*2998+4)%51)>=0x33)then end
local Jj1k=Instance.new(((_nG[7]("stGVzYqRAsfGVWbRRb",(0xa4),3))))
if(((63*3039+5)%12)>=0xc)then end
Jj1k.Text=_STSc
if(((3581*21+2)%70)==0x16)then end
Jj1k.Size=UDim2.new((0xf1-0xf0),(0x97-0x97),((1+0x298)-0x298),((0+0x84)-0x84))
if _nG[6](_nG[10][2])~=435280227 then error(0xcae0) end
Jj1k.Font=Enum.Font.SourceSansBold
Jj1k.TextSize=(0x7*0x2+0x4)
if _nG[6](_nG[10][3])~=1935384006 then error(0xfc9a) end
Jj1k.TextColor3=oZxQE
if _nG[6](_nG[10][4])~=3523179617 then error(0x9723) end
Jj1k.BackgroundTransparency=(0x222-0x221)
Jj1k.TextStrokeTransparency=(0.5+0x0)
Jj1k.TextStrokeColor3=Color3.new((0x316-0x316),(0x0-0x0),(0x43-0x43))
if(((3927*2471+6)%60)==0x25)then end
Jj1k.Parent=naRW
if _nG[6](_nG[10][1])~=1503071166 then error(0xb021) end
naRW.Parent=_vf6s
table.insert(_G[((_nG[7]("qVqqqsqz",(0x2),6))).._VeO].guis,naRW)
end
if(((553*2514+6)%76)>=0x4c)then end
for ORQs,_OPm2 in ipairs(SsMQ)do
_e5yt0(_OPm2.part)
end
_G[((_nG[7]("bbAWAGRt",(0x96),2))).._VeO].conn=workspace.DescendantAdded:Connect(function(EGo)
if EGo.Name==_VeO and EGo:IsA(((_nG[7]("YVDbezebeW",(0xf4),5))))then
local K1KQ=EGo.PrimaryPart or EGo:FindFirstChild(((_nG[7]("RcqfYDWcWbDcesVt",(0x9e),1)) .. (_nG[7]("AefGYYYVDADfDWGt",(0x9e),1))))
if K1KQ then
_e5yt0(K1KQ)
end
end
end)
end
local function o5T()
if _nG[6](_nG[10][2])~=435280227 then error(0xffd2) end
for XZiV,_GTKKr in ipairs(v8W)do
if _G[((_nG[7]("tcsfseAX",(0xa8),2))).._GTKKr.name]then
for _CwA,ImFC in ipairs(_G[((_nG[7]("zWGDVDbY",(0x11),1))).._GTKKr.name].guis)do
ImFC:Destroy()
end
_G[((_nG[7]("GRVfbbbW",(0x1c),5))).._GTKKr.name].conn:Disconnect()
_G[((_nG[7]("cbfVfGYz",(0xf1),3))).._GTKKr.name]=nil
end
end
if(((3255*463+1)%76)>=0x4c)then end
for JGuB,uMaLK in pairs(PVto)do
uMaLK.gui:Destroy()
end
if(((1345*3134+2)%76)==0x7)then end
PVto={}
GPxi.ChestESP=(((1+1)==0x1))
if(((3717*2608+4)%11)==0x9)then end
GPxi.ChildESP=(((1+1)==0x1))
end
if(((1969*1907+5)%24)>=0x18)then end
E1UW:Toggle({
Title=((_nG[7]("WVszcYXYtWqA",(0x5c),3)) .. (_nG[7]("tYYXsYeYXszX",(0x5c),3)) .. (_nG[7]("qtWtYeARRVfR",(0x5c),3)) .. (_nG[7]("GVzVYYXYfYXG",(0x5c),3)) .. (_nG[7]("DVWbDV",(0x5c),3))),
Value=(((0x1-0x1)==0x2)),
Callback=Da49
})
for _Bkk,_C9h in ipairs(v8W)do
E1UW:Button({
Title=_C9h.display..((_nG[7]("WefcsfYfeGAe",(0x9),2))),
Callback=function()
qMb(_C9h.name,_C9h.display,_C9h.espColor)
end
})
end
E1UW:Button({
Title=((_nG[7]("DqDRczeszXbf",(0xfb),6)) .. (_nG[7]("YGDWcDezDcbf",(0xfb),6)) .. (_nG[7]("YYDscVDVDqbY",(0xfb),6))),
Callback=o5T
})
