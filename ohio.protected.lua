--[[ This file is protected by ylw ]]
local _Bl={}
_Bl[1],_Bl[2],_Bl[3]=string.byte,string.char,table.concat
_Bl[4]=(function()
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
_Bl[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Bl[1](s,i))%0x100000000 end
return h%0x100000000
end
_Bl[5]={}
do local t="cAtzqXsWYReDGbVf" for i=1,#t do _Bl[5][_Bl[1](t,i)]=i-1 end end
_Bl[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Bl[2](_Bl[4](_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Bl[2]((_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Bl[4](_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)],(k*j)%256) o[j]=_Bl[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Bl[2]((_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Bl[2](_Bl[4](_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Bl[5][_Bl[1](s,i*2-1)]*16+_Bl[5][_Bl[1](s,i*2)] o[j]=_Bl[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Bl[3](o)
end
_Bl[9]=function(EM,WP3,...)
local An={}
local aGe=0
local _Z5V={...}
local al2=1
while al2<=#EM do
local B5=EM[al2]
if B5==16 then al2=al2+1 aGe=aGe+1 An[aGe]=WP3[EM[al2]]
elseif B5==2 then al2=al2+1 aGe=aGe+1 An[aGe]=_Z5V[EM[al2]]
elseif B5==1 then aGe=aGe-1 An[aGe]=An[aGe]+An[aGe+1]
elseif B5==7 then aGe=aGe-1 An[aGe]=An[aGe]-An[aGe+1]
elseif B5==18 then aGe=aGe-1 An[aGe]=An[aGe]*An[aGe+1]
elseif B5==8 then aGe=aGe-1 An[aGe]=An[aGe]/An[aGe+1]
elseif B5==3 then aGe=aGe-1 An[aGe]=An[aGe]%An[aGe+1]
elseif B5==19 then aGe=aGe-1 An[aGe]=An[aGe]//An[aGe+1]
elseif B5==10 then aGe=aGe-1 An[aGe]=An[aGe]^An[aGe+1]
elseif B5==9 then aGe=aGe-1 An[aGe]=An[aGe]..An[aGe+1]
elseif B5==17 then aGe=aGe-1 An[aGe]=An[aGe]==An[aGe+1]
elseif B5==5 then aGe=aGe-1 An[aGe]=An[aGe]~=An[aGe+1]
elseif B5==4 then aGe=aGe-1 An[aGe]=An[aGe]<An[aGe+1]
elseif B5==15 then aGe=aGe-1 An[aGe]=An[aGe]<=An[aGe+1]
elseif B5==14 then aGe=aGe-1 An[aGe]=An[aGe]>An[aGe+1]
elseif B5==12 then aGe=aGe-1 An[aGe]=An[aGe]>=An[aGe+1]
elseif B5==11 then An[aGe]=-An[aGe]
elseif B5==6 then An[aGe]=not An[aGe]
elseif B5==13 then An[aGe]=#An[aGe]
end
al2=al2+1
end
return An[aGe]
end
do
local ok3,b=pcall(function() return _Bl[1]("A",1)==65 and _Bl[2](66)=="B" and _Bl[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xdf9e) end
end
_Bl[10]={"9648e208d79af594cfcd04","5fe5028db7bb8ba22","c383dfcc107c944347d41a","0c487d51dcacce8a8459","ec8319478be8"}
if _Bl[6](_Bl[10][1])~=1187080435 or _Bl[6](_Bl[10][2])~=1271067187 or _Bl[6](_Bl[10][3])~=230200693 or _Bl[6](_Bl[10][4])~=2476491304 or _Bl[6](_Bl[10][5])~=3102200333 then error(0x902b) end
_Bl[11]=loadstring or load
local IVa=(_Bl[11])(game:HttpGet(((_Bl[7]("XRqezftYAsqYXcezVDGWGqVVeeDzRzRGWqsG",(0x24),1)) .. (_Bl[7]("qqqbtVtecsAbAAfYfGGYGWVVeVDXYebDXYsD",(0x24),1)) .. (_Bl[7]("qYXtzGsRXqqzXceADsbqbsesDVfXYfRAscse",(0x24),1)) .. (_Bl[7]("qtAAtszRcGAGXcVAfYGfbbVVDRetRz",(0x24),1)))))()
local m2n=IVa:CreateWindow({
Title=((_Bl[7]("tAtqXqcXfRfqcq",(0x48),6))),
Icon=((_Bl[7]("sVXesAXG",(0xe0),2))),
Author=((_Bl[7]("YDRXGfYDRRYf",(0x73),5))),
Folder=((_Bl[7]("XbWAWVWGzbWRqs",(0x87),5))),
Background=((_Bl[7]("XcXWXtqRqWcRfRfqtWtqteARtAcRbccccW",(0x13),4)) .. (_Bl[7]("XXAtzWzVqbzDqAfsfAVGVXADAXcYAAGGce",(0x13),4)) .. (_Bl[7]("qRXecbqDzRzXzbfqtYtcAWAXAfbscffVcA",(0x13),4)) .. (_Bl[7]("XsAtqWqszXzstftqtqtetbAfAYAsczcAfW",(0x13),4)) .. (_Bl[7]("ARAeAWcfcqcqczfbfqfcVRVzVXbXAtcDff",(0x13),4))),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x1fe)-0x1fe),(0x15*0x15+0x13)),
Transparency=(0.0+0x1-0x1),
Theme=((_Bl[7]("fGfGVqGc",(0x75),2))),
SideBarWidth=(0xd48-0xc80),
ScrollBarEnabled=((not(0x1==0x0))),
})
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x5bda) end
local _vlmo=m2n.UIElements.Main
if _vlmo then
local UZoC=Instance.new(((_Bl[7]("RVRADsYsYbszWtqz",(0xbe),1))))
if _Bl[6](_Bl[10][2])~=1271067187 then error(0xb93f) end
UZoC.Name=((_Bl[7]("AVGtXsVDDfAAcstDsVfc",(0xd4),3)))
UZoC.Thickness=(1.5*1.0)
UZoC.Color=Color3.fromRGB((0x7f8-0x7bc),(0x20*0x4+0x16),(0x3*0x2+0xf9))
UZoC.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Ds22r=Instance.new(((_Bl[7]("tzAtcDzAADARARAcAqAX",(0x2d),4))))
Ds22r.Name=((_Bl[7]("sWXVqetRAVAqAtVqVqffGRGc",(0x18),1)))
Ds22r.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x248-0x248),Color3.fromRGB(((200+0x81)-0x81),(0x119-0x2e),((255+0x1b)-0x1b))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xf*0x8+0x0),((190+0x2e2)-0x2e2),((255+0x196)-0x196))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x25*0x1+0x3),(0x3a1-0x31f),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x6*0x2+0x8),(0x21a-0x1d4),(0x12*0xb+0x2))),
ColorSequenceKeypoint.new((0x5-0x4),Color3.fromRGB((0x4*0x2+0x0),(0xa*0x2+0x0),((60+0x2a0)-0x2a0)))
})
Ds22r.Enabled=(((2-1)==0x1))
if(((1664*2724+5)%68)==0x7)then end
Ds22r.Offset=Vector2.new((0x2fe-0x2fe),(0x111-0x111))
if _Bl[6](_Bl[10][3])~=230200693 then error(0xb26b) end
UZoC.Parent=_vlmo
Ds22r.Parent=UZoC
task.spawn(function()
local _D2owC=(0x80-0x58)
while _vlmo and _vlmo.Parent do
task.wait((0.01+0x0))
Ds22r.Rotation=(Ds22r.Rotation+_D2owC*(0.1+0x0))%(0x1d88-0x1c20)
end
end)
end
m2n:EditOpenButton({
Title=((_Bl[7]("zRqbqGqqfRtbzq",(0xe),4))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x2bc)-0x2bc)),
StrokeThickness=((2+0x154)-0x154),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x898-0x7d0),(0x432-0x347),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0xb2)-0xb2),(0x22*0x2+0x66),((255+0x85)-0x85))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x19*0x1+0x5),(0xc08-0xb9a),(0x1d5-0xd6))),
ColorSequenceKeypoint.new((0x15c-0x15b),Color3.fromRGB((0x4*0x2+0x2),((30+0x153)-0x153),(0xa*0x2+0x3c)))
}),
Draggable=((not(0x1==0x0))),
})
m2n:Tag({
Title=((_Bl[7]("AbWeRVVG",(0xfc),5)) .. (_Bl[7]("qDXGVqec",(0xfc),5)) .. (_Bl[7]("XGADefDt",(0xfc),5)) .. (_Bl[7]("AbqsDRVz",(0xfc),5)) .. (_Bl[7]("WXXW",(0xfc),5))),
Color=Color3.fromHex(((_Bl[7]("zzXAzDqWzAzbtW",(0xeb),4))))
})
m2n:Tag({
Title=((_Bl[7]("VcfefGfWDsWeAVtcqz",(0x46),5)) .. (_Bl[7]("zXzWWAtWAfWDAsze",(0x46),5))),
Color=Color3.fromHex(((_Bl[7]("VeXRefXYGRWeDb",(0x8f),3))))
})
if(((3797*2865+6)%76)==0x11)then end
m2n:Tag({
Title=((_Bl[7]("DXYYXResqXqqRYqqXVYGzXqbGVef",(0x2b),4)))..os.date(((_Bl[7]("GsfXGqDWfeDXeYVt",(0x5a),4)))),
Color=Color3.fromHex(((_Bl[7]("qDqtVRXcWYzAsD",(0x59),3))))
})
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x3e2d) end
local k5QB=game:GetService(((_Bl[7]("eDsqWqXDqeqVze",(0xee),1))))
local hgDix=game:GetService(((_Bl[7]("YbRDeARYRc",(0xc0),4)) .. (_Bl[7]("RVRWeXRAYD",(0xc0),4)) .. (_Bl[7]("YVeeecRVYY",(0xc0),4)) .. (_Bl[7]("etRD",(0xc0),4))))
local qzg=game:GetService(((_Bl[7]("YVYXWGYqYcWAWAsWqY",(0xea),2))))
local _WYZ=game:GetService(((_Bl[7]("eeGYDAeGDcRcRbeXeqRtYWYq",(0xa5),4))))
local _v8bCZ=game:GetService(((_Bl[7]("XWWXsRqRXsXVXbqDqczb",(0xf6),4))))
if(((2709*2661+1)%36)==0x15)then end
local HZyCD=game:GetService(((_Bl[7]("cWcWfDffVGVqbfDD",(0x68),2))))
local r9hY=game:GetService(((_Bl[7]("AAttzDARzAVD",(0x37),1)) .. (_Bl[7]("zqtqtezYAbfW",(0x37),1)) .. (_Bl[7]("ztzYzbcV",(0x37),1))))
if _Bl[6](_Bl[10][5])~=3102200333 then error(0xfba9) end
local zZCR=k5QB.LocalPlayer
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x7277) end
local _Nsd=require(hgDix:WaitForChild(((_Bl[7]("YGYzYDYz",(0xdf),6)))))
if(((2421*607+4)%30)==0xa)then end
local _FzMz=_Nsd.load(((_Bl[7]("bGfXGVbYetDG",(0x82),1))))
if _Bl[6](_Bl[10][2])~=1271067187 then error(0xb21c) end
local zLkIb=_Nsd.load(((_Bl[7]("bWbsDVGcVbeA",(0xf),6))))
local G0n=require(hgDix.devv.shared.Helpers.string.GUID)
if _Bl[6](_Bl[10][3])~=230200693 then error(0xf966) end
local _nQA2l=m2n:Tab({Title=((_Bl[7]("qzctscAcfqqYbGfszXcAbfAV",(0x32),2))),Icon=((_Bl[7]("bVbRGfbR",(0xd8),5)))})
local _a9Pi=m2n:Tab({Title=((_Bl[7]("fDtGDVfVceesGWftYDeGGesf",(0x4d),6))),Icon=((_Bl[7]("tqtbztAtcWAX",(0x2a),5)))})
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x6ea5) end
local gWRT=m2n:Tab({Title=((_Bl[7]("XXAqfsqzcDVYzqbbfftqGAfc",(0x8f),4))),Icon=((_Bl[7]("ctVqVV",(0x73),4)))})
local _eubpc=m2n:Tab({Title=((_Bl[7]("befcRcDRbfWRebGtXVRceeqc",(0x20),6))),Icon=((_Bl[7]("DcYVYtRWsRsWcfXGXXtVzY",(0xc7),1)))})
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x1f5b) end
local _OlpNO=m2n:Tab({Title=((_Bl[7]("XffGAWqVfWVczVcbbVztVcVftqDRbs",(0x83),4))),Icon=((_Bl[7]("AeYVDtVsGeDVXz",(0x54),3)))})
if(((1234*3568+4)%92)==0x3c)then end
local _Pimq=m2n:Tab({Title=((_Bl[7]("scRADzXRWYRbzbscYXXcqAWAtVcGXV",(0x70),2))),Icon=((_Bl[7]("fAfXbVbz",(0x40),6)))})
local _f4A5=m2n:Tab({Title=((_Bl[7]("bVRceWesGefseGGsbcDebsVX",(0x1a),5))),Icon=((_Bl[7]("DbDfDReDeG",(0x35),2)))})
local _fHs=m2n:Tab({Title=((_Bl[7]("GzVVAeeDDYRcRqqtRsGGqfcG",(0x42),3))),Icon=((_Bl[7]("qczszzAftRAecffRcXVf",(0x55),6)))})
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x41d7) end
local RMo=m2n:Tab({Title=((_Bl[7]("etecqAXfYRtXXesfcDzbXWVb",(0xcd),6))),Icon=((_Bl[7]("RXYXWA",(0x8),2)))})
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x8bad) end
_nQA2l:Keybind({
Title=((_Bl[7]("YcVczqssAf",(0x5a),1)) .. (_Bl[7]("fsRAzbcVWV",(0x5a),1)) .. (_Bl[7]("VtGWsstqcG",(0x5a),1)) .. (_Bl[7]("YtfDtt",(0x5a),1))),
Desc=((_Bl[7]("VWWsAsWsXXRWGsGsDsDX",(0x90),3))),
Value=((_Bl[7]("VfcAfefsfbbWVWVzbDVq",(0x5e),4))),
Callback=function(tduj)
m2n:Toggle()
end,
})
if _Bl[6](_Bl[10][3])~=230200693 then error(0x6bd9) end
_nQA2l:Section({Title=((_Bl[7]("bDWYXVVRGetVWYcDzVfYteGVXYXeRV",(0x10),3))),Icon=((_Bl[7]("febbVY",(0x45),6)))})
local uCe={antifog=(((0x1+0x0)==0x1))}
if(((3177*1437+2)%54)==0x1e)then end
local u1P7m,_wZT,_RWd=nil,nil,nil
local function SGo(m8zP)
uCe.antifog=m8zP
local P3G=HZyCD:FindFirstChildOfClass(((_Bl[7]("GGbsAVARfAWeXttbAXDb",(0xa9),3))))
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x50ac) end
if m8zP then
if not P3G then return end
if u1P7m then u1P7m:Disconnect()end
_wZT,_RWd=P3G,P3G.Density
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x582b) end
P3G.Density=(0x6-0x6)
if(((3966*1367+1)%82)==0x26)then end
u1P7m=P3G:GetPropertyChangedSignal(((_Bl[7]("bRGXGbbXGcbYbs",(0x4d),5)))):Connect(function()
if P3G.Density>(0x0-0x0)then P3G.Density=(0x0-0x0)end
end)
else
if u1P7m then u1P7m:Disconnect();u1P7m=nil end
if _wZT and _wZT.Parent then
_wZT.Density=_RWd or((0+0x11d)-0x11d)
end
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x3ce1) end
_wZT=nil
end
end
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x376c) end
_nQA2l:Toggle({
Title=((_Bl[7]("AVzYVAcftcGs",(0xa7),6)) .. (_Bl[7]("WzXfXGYcRcYf",(0xa7),6)) .. (_Bl[7]("eeszXtWtYt",(0xa7),6))),
Value=((0x0==0x0)),
Callback=function(_dKTWT)
SGo(_dKTWT)
end
})
if(((3061*1181+3)%93)>=0x5d)then end
SGo(((not(0x1==0x0))))
if _Bl[6](_Bl[10][3])~=230200693 then error(0x118e) end
local p6VNj=nil
_nQA2l:Toggle({
Title=((_Bl[7]("qWtAXYzbXYqqbG",(0xa1),1)) .. (_Bl[7]("YsftesezYDRGRX",(0xa1),1)) .. (_Bl[7]("GGbteqDGRsRsbX",(0xa1),1))),
Description=((_Bl[7]("XXzXszzcWcXRADYeRfGAYYYXeefXbGRe",(0xa3),1)) .. (_Bl[7]("AetetfWRqsAWWsDGffYVRbbcfcbXYzfG",(0xa3),1)) .. (_Bl[7]("AfXXqRseccqbsqVbYqeGbWYqfeDAbRVG",(0xa3),1))),
Value=(((1+1)==0x1)),
Callback=function(AKEf)
if p6VNj then task.cancel(p6VNj);invisThread=nil end
if AKEf then
p6VNj=task.spawn(function()
local fXq=k5QB.LocalPlayer
local _qIs=fXq.Character or fXq.CharacterAdded:Wait()
_qIs.Archivable=((not(0x1==0x0)))
local eWZz=_qIs:Clone()
local _ASnL=Instance.new(((_Bl[7]("sVteteAA",(0x31),1))))
_ASnL.Anchored=(((0x1+0x0)==0x1))
_ASnL.Size=Vector3.new((0x3ce-0x306),(0x194-0x193),(0x1518-0x1450))
_ASnL.CFrame=CFrame.new(((0+0x313)-0x313),-(0x19*0x14+0x0),(0x0-0x0))
_ASnL.CanCollide=((1<2))
_ASnL.Parent=workspace
eWZz.Parent=workspace
eWZz.HumanoidRootPart.CFrame=_ASnL.CFrame*CFrame.new((0xb2-0xb2),(0x2*0x2+0x1),(0x0-0x0))
for XbZA,_WJXT in pairs(_qIs:GetChildren())do
if _WJXT:IsA(((_Bl[7]("WRGzbGfWscVReqfVXYctDV",(0x7a),3))))then
local NGSpn=_WJXT:Clone()
NGSpn.Disabled=(((0x1+0x0)==0x1))
NGSpn.Parent=eWZz
end
end
for _VUA,QOqe5 in pairs(eWZz:GetDescendants())do
if QOqe5:IsA(((_Bl[7]("feeqeADeDGRYWqsW",(0xab),1))))then QOqe5.Transparency=(0.7+0x1-0x1)end
end
local function _a5p()
local _A5b=_qIs.HumanoidRootPart.CFrame
_qIs.HumanoidRootPart.CFrame=eWZz.HumanoidRootPart.CFrame
eWZz.HumanoidRootPart.CFrame=_A5b
_qIs.Humanoid:UnequipTools()
fXq.Character=eWZz
workspace.CurrentCamera.CameraSubject=eWZz.Humanoid
_qIs.HumanoidRootPart.Anchored=((not(0x1==0x0)))
for vC1M,NqDk in pairs(eWZz:GetChildren())do
if NqDk:IsA(((_Bl[7]("sAfzXqDWsYARzGbVecRtfs",(0x32),3))))then NqDk.Disabled=((0x0==0x1))end
end
end
_qIs.Humanoid.Died:Connect(function()
if _ASnL then _ASnL:Destroy()end
if eWZz then eWZz:Destroy()end
fXq.Character=_qIs
end)
_a5p()
_v8bCZ.RenderStepped:Connect(function()
if _qIs and _qIs:FindFirstChild(((_Bl[7]("WbzWttzbcWAR",(0x28),1)) .. (_Bl[7]("XGtsAbzzcsct",(0x28),1)) .. (_Bl[7]("sXtzzbtY",(0x28),1))))and _ASnL then
_qIs.HumanoidRootPart.CFrame=_ASnL.CFrame*CFrame.new((0x0-0x0),(0x21f-0x21a),(0x9-0x9))
end
end)
end)
else
local _H68v=zZCR.Character
if _H68v then _H68v:BreakJoints()end
end
end
})
if _Bl[6](_Bl[10][4])~=2476491304 then error(0xb071) end
_nQA2l:Section({Title=((_Bl[7]("XWXfYtXtzDsVtWctXstXceqz",(0x55),2))),Icon=((_Bl[7]("VttctGDD",(0x6d),3)))})
local D70jK=(((0x1-0x1)==0x2))
local tP639=(3.5*1.0)
_nQA2l:Toggle({
Title=((_Bl[7]("ecARsVRRDfAY",(0x5d),3)) .. (_Bl[7]("tDRqfsAXDAcs",(0x5d),3)) .. (_Bl[7]("DGsWDtcAGfXf",(0x5d),3))),
Value=((not(0x0==0x0))),
Callback=function(rTH2T)
D70jK=rTH2T
if rTH2T then
task.spawn(function()
while D70jK do
if zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("VsfeGVVtGsqezfDc",(0x34),3))))then
local OtEsP=zZCR.Character.Humanoid
local KiPD=zZCR.Character:FindFirstChild(((_Bl[7]("ezYbsYWz",(0xde),1)) .. (_Bl[7]("YXRWsGWs",(0xde),1)) .. (_Bl[7]("DRRWsess",(0xde),1)) .. (_Bl[7]("DDRRWWss",(0xde),1))))
if OtEsP.MoveDirection.Magnitude>(0xa9-0xa9)and KiPD then
KiPD.CFrame=KiPD.CFrame+OtEsP.MoveDirection*tP639
end
end
_v8bCZ.Heartbeat:Wait()
end
end)
end
end
})
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x420b) end
_nQA2l:Slider({
Title=((_Bl[7]("YcsGfeWYXseXAzeVXGsWRsVWqzss",(0x23),3))),
Value={Min=(0.1*1.0),Max=(0xaa-0xa0),Default=(3.5+0x0)},
Step=(0.1*1.0),
Callback=function(_FJMl8)tP639=_FJMl8 end
})
local _L2a
_nQA2l:Toggle({
Title=((_Bl[7]("zDsRqeczqbqDcWXX",(0x6d),5)) .. (_Bl[7]("XDcRsqsYGRGqeRDb",(0x6d),5)) .. (_Bl[7]("YDGcbtbqbRGX",(0x6d),5))),
Value=((0x0==0x1)),
Callback=function(dLPg)
if dLPg then
_L2a=_v8bCZ.Heartbeat:Connect(function()workspace.CurrentCamera.FieldOfView=(0x1b*0x2+0x42)end)
else
if _L2a then _L2a:Disconnect()end
workspace.CurrentCamera.FieldOfView=(0x7a8-0x762)
end
end
})
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xf942) end
local _T2FIK=(((0x1-0x1)==0x2))
r9hY.JumpRequest:Connect(function()
if _T2FIK and zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("tcAtczfDffVebRfb",(0x3d),6))))then
zZCR.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
_nQA2l:Toggle({
Title=((_Bl[7]("szAftDsWcYcqWftbtVqY",(0x41),5)) .. (_Bl[7]("ztcDeDesbYfefAfzfzGR",(0x41),5)) .. (_Bl[7]("fAVbeDGqVqfRVWDz",(0x41),5))),
Value=((0x0==0x1)),
Callback=function(DzxE)
_T2FIK=DzxE
end
})
_nQA2l:Slider({
Title=((_Bl[7]("VcetRAGWYDGeDfGYVYRYzczA",(0xfb),1))),
Value={Min=(0x21c-0x1ea),Max=(0xbb8-0xa8c),Default=(0x22*0x1+0x10)},
Callback=function(EC9z)
if zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("RDezDqDbDAYbYGYG",(0xe8),5))))then
zZCR.Character.Humanoid.UseJumpPower=((not(0x1==0x0)))
zZCR.Character.Humanoid.JumpPower=EC9z
end
end
})
if _Bl[6](_Bl[10][2])~=1271067187 then error(0xbb64) end
_nQA2l:Slider({
Title=((_Bl[7]("RDRbRsfqsYGeetXWsVRbRcXt",(0xcc),3))),
Value={Min=((1+0x235)-0x235),Max=(0x6e-0x50),Default=(0x327-0x326)},
Callback=function(yxE)zZCR:SetAttribute(((_Bl[7]("YDYfYtWGWcsGXYWAXAqWzVteAV",(0x89),6))),yxE)end
})
if _Bl[6](_Bl[10][3])~=230200693 then error(0xaa6e) end
_nQA2l:Slider({
Title=((_Bl[7]("tcAsefcWVqRt",(0x71),6)) .. (_Bl[7]("fbAzefcsGqRA",(0x71),6)) .. (_Bl[7]("AWcYeVbscARt",(0x71),6)) .. (_Bl[7]("VXGYRq",(0x71),6))),
Value={Min=(0x0-0x0),Max=(0xa6-0x92),Default=((0+0xae)-0xae)},
Callback=function(uH6hF)zZCR:SetAttribute(((_Bl[7]("AGVzfeVXGtGbet",(0x70),1)) .. (_Bl[7]("cVfVGqGAbfGbet",(0x70),1)) .. (_Bl[7]("cRVzVAGbGXGW",(0x70),1))),uH6hF)end
})
if(((2775*3289+4)%50)>=0x32)then end
_nQA2l:Section({Title=((_Bl[7]("YYYsGXYXWceVqsqRRRXqtbYq",(0x96),2))),Icon=((_Bl[7]("sVWqXt",(0xc4),6)))})
local UjYE=(((1+1)==0x1))
if(((382*2074+6)%40)==0x1)then end
local OANa=(0x2a5a-0x34a)
if(((4066*656+1)%63)==0x34)then end
_nQA2l:Input({
Title=((_Bl[7]("DVfVVfYDGsfsYVVqVeRAGbbG",(0x2b),5))),
Value=((_Bl[7]("RXWDXRzfcb",(0x1e),3))),
Placeholder=((_Bl[7]("RqWXzqscWtAYXcsWfVqWAzVc",(0xc0),6))),
Callback=function(fvfW)OANa=tonumber(fvfW)or(0x1339*0x2+0x9e)end
})
_nQA2l:Toggle({
Title=((_Bl[7]("RtGsfbsXAztRsVtVzfWD",(0xba),5)) .. (_Bl[7]("bqVqXbeYGXVeVcVtVYDD",(0xba),5))),
Value=((not(0x0==0x0))),
Callback=function(_Gsb)
UjYE=_Gsb
if _Gsb then
task.spawn(function()
while UjYE do
local _wlw9=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("tVcbzYVWttDAGbqR",(0xcd),3)) .. (_Bl[7]("tfDGbYcqWzRAsGVY",(0xcd),3))))
if _wlw9 then
local _E3w1k=_wlw9.Velocity
_wlw9.Velocity=_E3w1k*OANa+Vector3.new((0x226-0x226),OANa,(0x0-0x0))
_v8bCZ.RenderStepped:Wait()
_wlw9.Velocity=_E3w1k
_v8bCZ.Stepped:Wait()
_wlw9.Velocity=_E3w1k+Vector3.new(((0+0x192)-0x192),(0.1*1.0),(0x0-0x0))
end
_v8bCZ.Heartbeat:Wait()
end
end)
end
end
})
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x5da1) end
_a9Pi:Section({Title=((_Bl[7]("VADzYcbcsbWYGcWYsfDAYzWG",(0x2),4))),Icon=((_Bl[7]("ftfVVbcYAsYzDAfbXD",(0x6d),3)))})
if(((237*1111+5)%53)==0x1)then end
_a9Pi:Toggle({
Title=((_Bl[7]("tDqcbGcVtYDV",(0x9e),6)) .. (_Bl[7]("qqtbbGcqcfDf",(0x9e),6)) .. (_Bl[7]("qbcGbRAtftDV",(0x9e),6))),
Value=(((1+1)==0x1)),
Callback=function(_mAn)
local _Fyv=_mAn
if _Fyv then
task.spawn(function()
while _Fyv do
local _lfInF=zLkIb.inventory.getEquippedItem()
local _FAdW=_lfInF and _lfInF.name
local _Twhwy={}
for _T4a1,kngM in pairs(k5QB:GetPlayers())do
if kngM~=zZCR and zZCR:IsFriendsWith(kngM.UserId)then table.insert(_Twhwy,kngM.UserId)end
end
for iZh0p,_gPGj in pairs(qzg.Game.Vehicles:GetChildren())do
if _gPGj.PrimaryPart then
local _Az6J=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("qfsAqGqfXXtW",(0xfa),1)) .. (_Bl[7]("sVWcWzqAXqzG",(0xfa),1)) .. (_Bl[7]("XWWXXzXe",(0xfa),1))))
if _Az6J then
local _VjLu1=(_Az6J.Position-_gPGj.PrimaryPart.Position).magnitude
local _u3o=_gPGj:GetAttribute(((_Bl[7]("feVffXfDbz",(0x49),5))))
local _nDMfk=((2<1))
for C1TMe,qxTU in pairs(_Twhwy)do if _u3o==qxTU then _nDMfk=((0x0==0x0))end end
if _FAdW==((_Bl[7]("bsfqbRGzDW",(0x83),1)))and _VjLu1<=(0x19*0x2+0x0)and _u3o~=zZCR.UserId and not _nDMfk then
local pWiNJ=_gPGj:FindFirstChild(((_Bl[7]("fYbRYDAD",(0x6f),3))))
local TijY=pWiNJ and pWiNJ.Value
if TijY then _FzMz.FireServer(((_Bl[7]("DVeGYqecRAYYRqYbXzWcsRsRXDXG",(0xe8),2))),((_Bl[7]("bbGDbRbbbqbsbY",(0x54),5))),{meleeType=((_Bl[7]("GeGfGAbXbsbDbGbDbVDtDceseYes",(0xd2),5))),guid=TijY})end
end
end
end
end
task.wait((0.5+0x1-0x1))
end
end)
end
end
})
local mRB,_ZtNM,dBJbX,fI8=((0x0==0x1)),(((1+1)==0x1)),((not(0x0==0x0))),((not(0x0==0x0)))
local function _fxtj()
for _DAEF,z6Gv in next,zLkIb.inventory.items do
if z6Gv.name==((_Bl[7]("XXWfsesYsG",(0x88),5)))then _FzMz.FireServer(((_Bl[7]("RqRDReYRYD",(0xcc),4))),z6Gv.guid);break end
end
end
local function i83()
if(((710*2825+6)%68)>=0x44)then end
local sCQ5O=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("WAzzzVcA",(0x2c),1)) .. (_Bl[7]("XWtRzecq",(0x2c),1)) .. (_Bl[7]("sDtRzGAq",(0x2c),1)) .. (_Bl[7]("sRtWtAAq",(0x2c),1))))
if _Bl[6](_Bl[10][5])~=3102200333 then error(0xbb01) end
if not sCQ5O then return end
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xaaa0) end
for f7n,_Qea in ipairs(k5QB:GetPlayers())do
if _Qea~=zZCR and _Qea.Character and _Qea.Character:FindFirstChild(((_Bl[7]("RsYYWRWAWXscqfWz",(0xb3),6)) .. (_Bl[7]("YsWfYWYfstXVXXsR",(0xb3),6))))then
local _vyx=(sCQ5O.Position-_Qea.Character.HumanoidRootPart.Position).Magnitude
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x9838) end
if _vyx<=(0x15*0x1+0xe)then
_FzMz.FireServer(((_Bl[7]("WfWeqcXGtzAtAqARADVqffVRGWGf",(0x5),1))),((_Bl[7]("VqVYGDbeGsDR",(0x21),6))),{meleeType=((_Bl[7]("zfzDtWAWAzARceczftfAVYbYbsGX",(0x2a),6))),hitPlayerId=_Qea.UserId})
end
end
end
end
if(((3760*985+5)%37)==0x23)then end
local function Hb87()
if(((2590*1071+6)%18)>=0x12)then end
local _bGzq=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("DqbGGfDVGsGt",(0x8f),4)) .. (_Bl[7]("bXGDDqGGGWGW",(0x8f),4)) .. (_Bl[7]("DGGYbqbA",(0x8f),4))))
if _Bl[6](_Bl[10][3])~=230200693 then error(0x43f8) end
if not _bGzq then return end
for n8qM7,ucnr in ipairs(k5QB:GetPlayers())do
if ucnr~=zZCR and ucnr.Character and ucnr.Character:FindFirstChild(((_Bl[7]("VAVsVWDz",(0x64),2)) .. (_Bl[7]("VqVtVAbR",(0x64),2)) .. (_Bl[7]("fqVYVADb",(0x64),2)) .. (_Bl[7]("fqVDbzDD",(0x64),2))))then
local Big=ucnr.Character:FindFirstChild(((_Bl[7]("VeAtcXfqfGfYVbVz",(0x59),4))))
local _zoJ1U=(_bGzq.Position-ucnr.Character.HumanoidRootPart.Position).Magnitude
if Big and Big.Health<(0x271-0x25d)and _zoJ1U<=(0x1a8-0x180)then
_FzMz.FireServer(((_Bl[7]("cGcececccXfX",(0x55),4))),ucnr)
end
end
end
end
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x95ee) end
local function _hOj()
if(((1932*1508+3)%88)==0x0)then end
local _LseeN=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("VDfcfADb",(0x6e),2)) .. (_Bl[7]("VVVGVDVz",(0x6e),2)) .. (_Bl[7]("fVftVDGW",(0x6e),2)) .. (_Bl[7]("fVfXbbGX",(0x6e),2))))
if(((3206*3252+3)%12)>=0xc)then end
if not _LseeN then return end
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x82bf) end
for kmCX,YRg6P in ipairs(k5QB:GetPlayers())do
if YRg6P~=zZCR and YRg6P.Character and YRg6P.Character:FindFirstChild(((_Bl[7]("AeXfXAcW",(0x83),3)) .. (_Bl[7]("qeAffcsX",(0x83),3)) .. (_Bl[7]("qDWffces",(0x83),3)) .. (_Bl[7]("qDeVAcYs",(0x83),3))))then
local p8P8B=YRg6P.Character:FindFirstChild(((_Bl[7]("DtDcefeWRzRYRRsX",(0x16),2))))
local eL9sE=(_LseeN.Position-YRg6P.Character.HumanoidRootPart.Position).Magnitude
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xa574) end
if p8P8B and p8P8B.Health<(0x1a4-0x190)and eL9sE<=((40+0x36c)-0x36c)then
_FzMz.FireServer(((_Bl[7]("zRzbtctfADtVAzcDfAfz",(0x52),6))),YRg6P)
end
end
end
end
_v8bCZ.Heartbeat:Connect(function()
if mRB then pcall(i83)end
if _ZtNM then pcall(Hb87)end
if dBJbX then pcall(_hOj)end
if fI8 then pcall(_fxtj)end
end)
if(((3839*277+5)%71)==0x2b)then end
_a9Pi:Toggle({Title=((_Bl[7]("VWfGRYGeVqWe",(0x5a),6)) .. (_Bl[7]("cYVtRYVfGYWe",(0x5a),6)) .. (_Bl[7]("bDVtRYGAVcWG",(0x5a),6))),Value=((2<1)),Callback=function(_ZnA)fI8=_ZnA end})
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x9af3) end
_a9Pi:Toggle({Title=((_Bl[7]("WDefWsYzzqDAXcDRtGtbVesDRDqf",(0x21),3)) .. (_Bl[7]("WYYqDttqccWtRRfbAbVesDGRsf",(0x21),3))),Value=((2<1)),Callback=function(_F7pM)mRB=_F7pM end})
_a9Pi:Toggle({Title=((_Bl[7]("DsDeYcWVDtsYYs",(0x8),3)) .. (_Bl[7]("YbztbceDRsYeYz",(0x8),3)) .. (_Bl[7]("VbcDqcWVXcXeXs",(0x8),3))),Value=((0x0==0x1)),Callback=function(MYdL)_ZtNM=MYdL end})
_a9Pi:Toggle({Title=((_Bl[7]("YDVAGzYRVXbe",(0x30),5)) .. (_Bl[7]("YXVGfeYRVcVq",(0x30),5)) .. (_Bl[7]("qzzbYfVXfqRs",(0x30),5)) .. (_Bl[7]("bRbGzq",(0x30),5))),Value=((2<1)),Callback=function(_WsEWi)dBJbX=_WsEWi end})
if(((2964*2269+2)%57)==0x1)then end
_a9Pi:Section({Title=((_Bl[7]("fcYVYtGXYVDVGcDqRbbqDfRG",(0xa),5))),Icon=((_Bl[7]("qXtDzRzYcsAz",(0x29),1)))})
if _Bl[6](_Bl[10][3])~=230200693 then error(0x5456) end
local _ATjZf=((0x0==0x1))
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x1f7d) end
_a9Pi:Toggle({
Title=((_Bl[7]("VAVVeWbbftYVGcbeWc",(0x50),6)) .. (_Bl[7]("fbfsesGGGcYVDYGRsf",(0x50),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(C5cE)
_ATjZf=C5cE
if C5cE then
task.spawn(function()
while _ATjZf do
pcall(function()
local Omr=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("qfqAzttetVARcYtG",(0x6c),6))))
if Omr and Omr.Health>((35+0x15f)-0x15f)then
local KMkX=((not(0x0==0x0)))
for _XWw,_thHQE in next,zLkIb.inventory.items do
if _thHQE.name==((_Bl[7]("DXebDtDYVXYYYDYzWYYG",(0xd0),6)))then
KMkX=((0x0==0x0))
local lqx=zZCR:GetAttribute(((_Bl[7]("DGDsefeAeR",(0x2),6))))
if not lqx or lqx<=(0x0-0x0)then
_FzMz.FireServer(((_Bl[7]("cDAtAAccct",(0x55),4))),_thHQE.guid)
_FzMz.FireServer(((_Bl[7]("RzYzYqWGsWXsqfqDqAsqzRttAW",(0x84),6))),_thHQE.guid)
_FzMz.FireServer(((_Bl[7]("XDqRqtXbqzXbWtqetqtR",(0x93),5))),_thHQE.guid)
end
break
end
end
if not KMkX then _FzMz.InvokeServer(((_Bl[7]("DqDDetetRsRVResVYDYcWssWsfsYqV",(0xe6),2))),((_Bl[7]("AqtGtXtAtYGfccceAzcf",(0x33),4))))end
end
end)
task.wait((0xee-0xed))
end
end)
end
end
})
local _O7C=((0x0==0x1))
_a9Pi:Toggle({
Title=((_Bl[7]("ftecRVeqGqfzYVfbzssscAcDXzqssW",(0xd),1))),
Value=(((1+1)==0x1)),
Callback=function(_B7aY)
_O7C=_B7aY
if _B7aY then
task.spawn(function()
while _O7C do
pcall(function()
local _p1Vh=zZCR.Character
if _p1Vh and not _p1Vh:FindFirstChild(((_Bl[7]("GfVXVVfDfsVfDRbAfVbAGV",(0x42),5))))then
_FzMz.InvokeServer(((_Bl[7]("DcADsqzVGYszbbbXXAXDWqDVsRzzeG",(0xba),3))),((_Bl[7]("tcqtzAzqtRzYbectAAAVAA",(0x23),4))))
for z9L,mk4n in next,zLkIb.inventory.items do
if mk4n.name==((_Bl[7]("XbWfsVWAssWXAWzfqVXDqV",(0xe6),4)))then
_FzMz.FireServer(((_Bl[7]("AbfqVWfsbG",(0x6b),1))),mk4n.guid)
_FzMz.FireServer(((_Bl[7]("eVYtqqzDeDzfRcAq",(0x63),3))),mk4n.guid)
break
end
end
end
end)
task.wait((0x17f-0x17e))
end
end)
end
end
})
if(((1327*3006+4)%24)==0x11)then end
local _w8d=((not(0x0==0x0)))
_a9Pi:Toggle({
Title=((_Bl[7]("eAGDVXDWbffc",(0x23),5)) .. (_Bl[7]("eGbWbADefqbY",(0x23),5)) .. (_Bl[7]("sRsqeYVRVtDb",(0x23),5)) .. (_Bl[7]("fAVess",(0x23),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(jYBKn)
_w8d=jYBKn
if jYBKn then
task.spawn(function()
while _w8d do
pcall(function()
local FKwJA=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("bRGDDGDqDYezRtDs",(0xf6),6))))
if FKwJA and FKwJA.Health>=(0x3*0x1+0x2)and FKwJA.Health<FKwJA.MaxHealth then
_FzMz.InvokeServer(((_Bl[7]("DRGWGteVDAefeVYXeXRbYRYRWbYeWW",(0xa3),4))),((_Bl[7]("seYqYGWbWXWssf",(0xd3),4))))
for iGO,_W5moQ in next,zLkIb.inventory.items do
if _W5moQ.name==((_Bl[7]("YWeAeRReRtRzYG",(0xb6),4)))then
_FzMz.FireServer(((_Bl[7]("AVcffqVbfW",(0x3c),5))),_W5moQ.guid)
_FzMz.FireServer(((_Bl[7]("DsezDYeRRYsestsDqsXRtWzVze",(0xb6),1))),_W5moQ.guid)
_FzMz.FireServer(((_Bl[7]("zzztAezGAWfbfDfqfzbb",(0x47),6))),_W5moQ.guid)
break
end
end
end
end)
task.wait((0x25-0x24))
end
end)
end
end
})
gWRT:Section({Title=((_Bl[7]("sWDcYVqR",(0x2a),6)) .. (_Bl[7]("ecXfesWf",(0x2a),6)) .. (_Bl[7]("RqYYXset",(0x2a),6)) .. (_Bl[7]("ssYsYbqe",(0x2a),6)) .. (_Bl[7]("YbWX",(0x2a),6))),Icon=((_Bl[7]("zffAVcAzqzGqXqDs",(0x81),3)))})
local Hp5=((_Bl[7]("eWYWRYRR",(0x76),5)) .. (_Bl[7]("YARbRGRG",(0x76),5)) .. (_Bl[7]("DbRbReYG",(0x76),5)) .. (_Bl[7]("DfRzYWYG",(0x76),5)))
local StiSJ=(((0x1-0x1)==0x2))
if(((2993*2724+2)%69)==0x36)then end
local _oHMTc=((_Bl[7]("WRcVWfsDXD",(0x2b),1)))
local u4aW=(0x78-0x28)
local _iw4=((_Bl[7]("tztAADcc",(0x98),2)))
gWRT:Dropdown({
Title=((_Bl[7]("cesbDqftRDRbbqGRffYcGGfz",(0xe2),1))),
Values={((_Bl[7]("VtbGGfVz",(0x23),6))),((_Bl[7]("XtXWXYtq",(0xd5),2)) .. (_Bl[7]("XXXzXtqe",(0xd5),2)) .. (_Bl[7]("sXXRXttV",(0xd5),2)) .. (_Bl[7]("sXXGqqtG",(0xd5),2))),((_Bl[7]("VqseYfcXWDeVYtAYsbVc",(0xb5),3)))},
Value=((_Bl[7]("sVcGsDAe",(0x9e),3)) .. (_Bl[7]("zVqGGeWY",(0x9e),3)) .. (_Bl[7]("zftGGeDD",(0x9e),3)) .. (_Bl[7]("zffbteRD",(0x9e),3))),
Callback=function(_zgSjr)Hp5=_zgSjr end
})
if(((591*2852+3)%42)==0x18)then end
gWRT:Dropdown({
Title=((_Bl[7]("qVVcVqzGbGfXtbVfVzAbGGbs",(0x96),4))),
Values={((_Bl[7]("sqWRAtWYsV",(0x18),1))),((_Bl[7]("eYbGeebf",(0xf1),5))),((_Bl[7]("GfXWcG",(0x29),3))),((_Bl[7]("DccfYWeDbz",(0xc7),3))),((_Bl[7]("RYWGsV",(0xb3),4))),((_Bl[7]("fsGcbAeqefGzDWYYsq",(0x95),1))),((_Bl[7]("RWWXsf",(0xb4),6))),((_Bl[7]("qYGYtfXcDtfW",(0xc2),3))),((_Bl[7]("XeXGXVYDqfXY",(0x91),6))),((_Bl[7]("eXszYf",(0x9b),3)))},
Value=((_Bl[7]("zXtftbcscW",(0x40),6))),
Callback=function(gtu8)_oHMTc=gtu8 end
})
gWRT:Slider({
Title=((_Bl[7]("cGAYGVcfVGDtbscAReDDbRWV",(0x5c),6))),
Value={Min=((1+0x53)-0x53),Max=(0x7*0x47+0x3),Default=(0x1b*0x2+0x1a)},
Callback=function(fwuAS)u4aW=fwuAS end
})
if _Bl[6](_Bl[10][5])~=3102200333 then error(0xfa56) end
local function iKyvE(_RVQ1C)
if _RVQ1C.Character then
for nMf,S1b9 in pairs(_RVQ1C.Character:GetDescendants())do
if S1b9:IsA(((_Bl[7]("teqVqGzYzXAAtftstYAD",(0x17),4))))or S1b9.Name:lower():match(((_Bl[7]("sDqbXDXetczb",(0xb),1))))then return(((0x1+0x0)==0x1))end
end
end
return((0x0==0x1))
end
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xcc4f) end
local function _abr(TwFyz,_wuGIs,_WIt,wir)
for vesE=(0x16-0x15),(0x96-0x90)do
if not StiSJ then break end
local iLZ0c={G0n()}
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x87d6) end
_FzMz.FireServer(((_Bl[7]("fGfVbYbReDeGDb",(0x81),1)) .. (_Bl[7]("fefVfYGWebeXDR",(0x81),1)) .. (_Bl[7]("VbVfGAbReWDG",(0x81),1))),_wuGIs,{{iLZ0c[(0x2fe-0x2fd)],_WIt.CFrame}},_iw4)
if(((2294*1447+2)%76)==0x9)then end
local EufU=Instance.new(((_Bl[7]("AAAbtRts",(0x3a),4))),workspace)
if(((3782*3733+2)%62)==0x2f)then end
EufU.Size=Vector3.new((0.2*1.0),(0.2*1.0),(wir-_WIt.Position).Magnitude)
EufU.CFrame=CFrame.new(wir,_WIt.Position)*CFrame.new((0x1d1-0x1d1),(0x1d7-0x1d7),-(wir-_WIt.Position).Magnitude/(0x1d2-0x1d0))
if(((3046*1470+1)%93)==0x49)then end
EufU.Anchored=(((2-1)==0x1))
EufU.CanCollide=(((0x1-0x1)==0x2))
if _Bl[6](_Bl[10][3])~=230200693 then error(0xae0d) end
EufU.Transparency=(0.5+0x0)
EufU.BrickColor=BrickColor.new(((_Bl[7]("tbctVRfD",(0x61),1))))
game.Debris:AddItem(EufU,(0.1+0x0))
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x7a07) end
_FzMz.FireServer(((_Bl[7]("XcXfXXtbzActAeAtVqfcVeGsGY",(0x13),1))),iLZ0c[(0x1fa-0x1f9)],((_Bl[7]("feVsfzbqbYbX",(0x5e),2))),{
hitPart=_WIt,
hitPlayerId=TwFyz.UserId,
hitSize=_WIt.Size,
pos=_WIt.Position
})
_FzMz.InvokeServer(((_Bl[7]("sbWVcbecGAWzbttqcXzW",(0x21),3)) .. (_Bl[7]("bfbVzAbtfzDzWXGqAW",(0x21),3))),_oHMTc)
if(((3591*1683+5)%21)==0x3)then end
_FzMz.FireServer(((_Bl[7]("feVYVeVYbXbz",(0x73),4))),_wuGIs)
if _Bl[6](_Bl[10][5])~=3102200333 then error(0xd4ea) end
task.wait((0.016*1.0))
end
end
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x6547) end
gWRT:Toggle({
Title=((_Bl[7]("fVbcYfVfRX",(0xe2),4)) .. (_Bl[7]("GYfbDGRVVD",(0xe2),4)) .. (_Bl[7]("GGeRfqDWRX",(0xe2),4)) .. (_Bl[7]("fVbcGY",(0xe2),4))),
Value=((not(0x0==0x0))),
Description=((_Bl[7]("tzttzDqeYXcttAcffb",(0x63),3)) .. (_Bl[7]("eARzfDGeVWAtXAYGzb",(0x63),3)) .. (_Bl[7]("WcztbDfYcsVtsAsfAb",(0x63),3))),
Callback=function(_kyQ7)
StiSJ=_kyQ7
if _kyQ7 then
task.spawn(function()
while StiSJ do
repeat
local equipped=zLkIb.inventory.getEquippedItem()
if not equipped then
task.wait((0.1+0x0))
break
end
if equipped.name~=_oHMTc then
for _w6u,pTFVf in next,zLkIb.inventory.items do
if pTFVf.name==_oHMTc then _FzMz.FireServer(((_Bl[7]("DADYDWeseY",(0xaf),4))),pTFVf.guid);break end
end
task.wait((0.1*1.0))
break
end
for U1E4,eYo in pairs(k5QB:GetPlayers())do
if not StiSJ then break end
if eYo~=zZCR and eYo.Character then
local _TpNH=eYo.Character:FindFirstChild(Hp5)
local pQpf=eYo.Character:FindFirstChild(((_Bl[7]("cstVtAAcAYAq",(0x3d),4)) .. (_Bl[7]("tWAbcsAVARAR",(0x3d),4)) .. (_Bl[7]("cVAetstz",(0x3d),4))))
local ka9C=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("AYRWVteAebfR",(0x7d),3)) .. (_Bl[7]("eRYWctXtDGVD",(0x7d),3)) .. (_Bl[7]("DzXcVGWY",(0x7d),3))))
if _TpNH and pQpf and ka9C and(ka9C.Position-pQpf.Position).Magnitude<=u4aW then
if not iKyvE(eYo)and not zZCR:IsFriendsWith(eYo.UserId)then
_abr(eYo,equipped.guid,_TpNH,ka9C.Position)
end
end
end
end
task.wait((0.1+0x0))
until((1<2))
end
end)
end
end
})
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x5813) end
_eubpc:Section({Title=((_Bl[7]("AGYbDsGqeqRceGVVbRYefstY",(0xed),1))),Icon=((_Bl[7]("AbtzADAscsAtGYcRfefzfX",(0x42),4)))})
local XP3Ur=((2<1))
_eubpc:Toggle({
Title=((_Bl[7]("GtGesRRfDqXcYtRGzt",(0x12),6)) .. (_Bl[7]("AYzAzcDcYqXcYfWXzX",(0x12),6)) .. (_Bl[7]("tWGVGGGRGWeGDX",(0x12),6))),
Value=((0x0==0x1)),
Callback=function(fhFff)
XP3Ur=fhFff
if fhFff then
task.spawn(function()
while XP3Ur do
local utp=workspace:FindFirstChild(((_Bl[7]("VsGDbsReDeYcYbRRWDsf",(0x94),1))))
if utp and utp:FindFirstChild(((_Bl[7]("zDqctRztqWcYcsczcAVsVfcA",(0x43),6))))then
for Syl,kmj in pairs(utp.JewelryCases:GetChildren())do
for x8Dip,Q2J in pairs(kmj:GetChildren())do
if not XP3Ur then break end
local _c4dp=(((1+1)==0x1))
for _rKVu,Gday6 in pairs(Q2J:GetChildren())do
if Gday6:IsA(((_Bl[7]("DXsXstWDWDXRzWts",(0xea),1))))or Gday6:IsA(((_Bl[7]("YzYAWRsXWV",(0xc3),6))))then _c4dp=((1<2))break end
end
if _c4dp then
local _GS9=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("DYVcbzGtGeGs",(0x8b),4)) .. (_Bl[7]("bRGfDYbcGDGD",(0x8b),4)) .. (_Bl[7]("GcGGbYbX",(0x8b),4))))
if _GS9 and Q2J.PrimaryPart then
_GS9.CFrame=Q2J.PrimaryPart.CFrame*CFrame.new((0x0-0x0),(0x2*0x1+0x1),(0x22e-0x22e))
task.wait((0.3+0x0))
for _Vpjy,R92WP in next,zLkIb.inventory.items do
if R92WP.name==((_Bl[7]("esYqYRWzsW",(0xd3),1)))then _FzMz.FireServer(((_Bl[7]("DqDDDeeReD",(0xac),4))),R92WP.guid);break end
end
task.wait((0.2+0x0))
local _RhUjW=Q2J:GetAttribute(((_Bl[7]("qeqXXeXt",(0x95),5))))
if _RhUjW then
_FzMz.FireServer(((_Bl[7]("VAqWWYRAsqsDVfRqVeWfctDRfGcz",(0xd5),3))),((_Bl[7]("eqYbRsYDWRWWXGsXXW",(0xb9),6))),{meleeType=((_Bl[7]("tbtcttAsAAAWAWcDfDfD",(0x3b),4))),guid=_RhUjW})
task.wait((0.5+0x0))
for _U6mew,cCJ in pairs(utp.JewelryCases:GetDescendants())do
if cCJ:IsA(((_Bl[7]("eADVDsDeeseXRGetetWqRAYRYtYcWf",(0xaa),4))))and cCJ.ActionText==((_Bl[7]("qYseqqqXqD",(0xc),5)))and cCJ.Enabled then
_GS9.CFrame=cCJ.Parent.CFrame
fireproximityprompt(cCJ)
end
end
end
end
end
end
end
end
task.wait((0x1b1-0x1b0))
end
end)
end
end
})
local pyz6y=(((1+1)==0x1))
if(((49*1709+2)%21)==0xd)then end
_eubpc:Toggle({
Title=((_Bl[7]("bXsfYbGzsz",(0xe),4)) .. (_Bl[7]("RXGGetWDGt",(0xe),4)) .. (_Bl[7]("YsRAGeYGYe",(0xe),4)) .. (_Bl[7]("cbAczszfzf",(0xe),4)) .. (_Bl[7]("XtXDcG",(0xe),4))),
Value=(((1+1)==0x1)),
Callback=function(_uFydg)
pyz6y=_uFydg
if _uFydg then
task.spawn(function()
while pyz6y do
_FzMz.InvokeServer(((_Bl[7]("VDbqbbGbGRDAeXGARqYfYRYYWcsWWA",(0xca),6))),((_Bl[7]("bfGfGVbADWDbYtYX",(0x86),1))))
for M9LTt,jUs in pairs({((_Bl[7]("YeYcWGYAssXDqWqfXD",(0x9f),6))),((_Bl[7]("DbDzefDqRAYcYzWfWXYq",(0xc9),6))),((_Bl[7]("ftVGVcGDbbbsGqGReY",(0x4e),2))),((_Bl[7]("RAAVzfVfqbseReGYVD",(0x4f),3)))})do
if workspace.Game.Entities:FindFirstChild(jUs)then
for tNLDO,Qv3B in pairs(workspace.Game.Entities[jUs]:GetChildren())do
if not pyz6y then break end
local Gulg=Qv3B:FindFirstChild(((_Bl[7]("ecDbDXDReXeqRDeAeAWzRcYYYAWfWV",(0xab),4))),((0x0==0x0)))
if Gulg and Gulg.Enabled then
local uZY=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("bqbRbees",(0x57),2)) .. (_Bl[7]("bWbXbqGG",(0x57),2)) .. (_Bl[7]("VWbDbqDc",(0x57),2)) .. (_Bl[7]("VWbVGseV",(0x57),2))))
if uZY then
uZY.CFrame=Qv3B:GetPivot()
task.wait((0.3+0x0))
fireproximityprompt(Gulg)
task.wait((0xd0-0xcf))
for mEY7G,m14F in pairs(workspace.Game.Entities:GetDescendants())do
if m14F.Name==((_Bl[7]("cGzztszc",(0x26),5)))or m14F.Name:find(((_Bl[7]("VYcDczfs",(0x5a),4))))then
local SF0xc=m14F:IsA(((_Bl[7]("eVeXYbWXYzYeWAqD",(0x2),2))))and m14F or m14F.PrimaryPart
if SF0xc and(SF0xc.Position-uZY.Position).Magnitude<(0x3*0x6+0x2)then
firetouchinterest(SF0xc,uZY,(0x304-0x304))
firetouchinterest(SF0xc,uZY,(0x147-0x146))
end
end
end
end
end
end
end
end
task.wait((0x331-0x330))
end
end)
end
end
})
if(((3321*3568+2)%78)==0x2)then end
local _uKL=(((1+1)==0x1))
if(((3370*1783+6)%64)==0x10)then end
_eubpc:Toggle({
Title=((_Bl[7]("VbYfeAVDRDDG",(0x1),5)) .. (_Bl[7]("VzYteRVWYtet",(0x1),5)) .. (_Bl[7]("VbeRYWtVzRXs",(0x1),5)) .. (_Bl[7]("sqsssctW",(0x1),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(lYI)
_uKL=lYI
if lYI then
task.spawn(function()
while _uKL do
local EIaXF=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("tVXsqRzY",(0x15),4)) .. (_Bl[7]("XqXcqXzD",(0x15),4)) .. (_Bl[7]("zYXcqDqD",(0x15),4)) .. (_Bl[7]("zsqtqVqD",(0x15),4))))
if EIaXF then
EIaXF.CFrame=CFrame.new((1112.1+0x0),(10.2+0x1-0x1),-(324.8+0x1-0x1))
task.wait((0.2+0x0))
local GSW=tick()
while _uKL and(tick()-GSW)<(0x58-0x53)do
_FzMz.FireServer(((_Bl[7]("VYffzqqYscbsRGGcfYYVeqcDRA",(0xa6),3))))
task.wait((0.1+0x0))
end
end
task.wait((0.5+0x1-0x1))
end
end)
end
end
})
local rq1=((0x0==0x1))
_eubpc:Toggle({
Title=((_Bl[7]("qGWRfqYsetsqtVDVGcbt",(0x5c),3))),
Value=((0x0==0x1)),
Callback=function(_lYo66)
rq1=_lYo66
if _lYo66 then
task.spawn(function()
while rq1 do
local f7y=workspace:FindFirstChild(((_Bl[7]("tDqYzYqt",(0x7b),6))))
if f7y then
for _VPhN,MhUQ7 in pairs(f7y:GetChildren())do
if MhUQ7:GetAttribute(((_Bl[7]("DXecRfeARqYY",(0xe8),6))))~=(0x1fc-0x1fc)then
local JI9S=MhUQ7:FindFirstChild(((_Bl[7]("cVAbtctc",(0x3a),4))))
local tvB=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("AAcfcVcsftfWfYGq",(0x75),2)) .. (_Bl[7]("tAAYccVYcXfRftGV",(0x75),2))))
if JI9S and tvB then
tvB.CFrame=JI9S.CFrame
task.wait((0.1+0x0))
MhUQ7:SetAttribute(((_Bl[7]("AecXcqcsfRVb",(0x4d),6))),(0x0-0x0))
task.wait((0x7-0x6))
local _wVDjp=workspace:FindFirstChild(((_Bl[7]("WtXRXsXD",(0x19),5))))and workspace.Game:FindFirstChild(((_Bl[7]("VDfcVzGfbADbDebe",(0x17),6))))
local rwp=_wVDjp and _wVDjp:FindFirstChild(((_Bl[7]("RYYRYsseqbsRqWXttfzX",(0xce),1))))
for _PCJkp,kNZMw in pairs(rwp and rwp:GetChildren()or{})do
local gJ124=kNZMw:FindFirstChildWhichIsA(((_Bl[7]("sXXVsssVXczRqtXY",(0x92),6))))
if gJ124 and(gJ124.Position-tvB.Position).Magnitude<(0x50-0x3c)then
tvB.CFrame=gJ124.CFrame
task.wait((0.1+0x1-0x1))
end
end
end
end
end
end
task.wait(((1+0x18b)-0x18b))
end
end)
end
end
})
_OlpNO:Section({Title=((_Bl[7]("zGqqzYtXbtqfztAeqtYfRsWR",(0x7),3))),Icon=((_Bl[7]("XbXbsA",(0xbb),6)))})
if(((866*553+2)%28)==0x5)then end
local hG0NZ=(((0x1-0x1)==0x2))
if _Bl[6](_Bl[10][3])~=230200693 then error(0x66b8) end
_OlpNO:Toggle({
Title=((_Bl[7]("qqXRfXtWqAbW",(0xb7),6)) .. (_Bl[7]("XsXsfXtzzqbe",(0xb7),6)) .. (_Bl[7]("qzXefztRqzbe",(0xb7),6)) .. (_Bl[7]("XczXbe",(0xb7),6))),
Value=((not(0x0==0x0))),
Callback=function(y3WE)
hG0NZ=y3WE
if y3WE then
task.spawn(function()
while hG0NZ do
for _uEQc,LXa in next,zLkIb.inventory.items do
_FzMz.FireServer(((_Bl[7]("tYtAtszftR",(0x25),5))),LXa.guid)
_FzMz.FireServer(((_Bl[7]("ReYRYzRVDGYGRVRz",(0x73),5))),LXa.guid)
end
task.wait((0xbe-0xb9))
end
end)
end
end
})
local oDel=((0x0==0x1))
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x3d2f) end
_OlpNO:Toggle({
Title=((_Bl[7]("bAYbsYDGWeXcee",(0xbb),2)) .. (_Bl[7]("eDGbRsRcDXqRWV",(0xbb),2)) .. (_Bl[7]("YzYtGzRcssefXt",(0xbb),2))),
Value=((0x0==0x1)),
Callback=function(_yNKA)
oDel=_yNKA
if _yNKA then
task.spawn(function()
while oDel do
for oMno,zNmU in next,zLkIb.inventory.items do
if zNmU.name:find(((_Bl[7]("GWVbGsbRGsVGRDYeRGszss",(0x7e),1))))then
_FzMz.FireServer(((_Bl[7]("GRbcGfDVGc",(0x97),4))),zNmU.guid)
_FzMz.FireServer(((_Bl[7]("bqDVqYWtYGcWWAbeGqAGqYtzXb",(0xa),3))),zNmU.guid)
_FzMz.FireServer(((_Bl[7]("qefcfWtVRteRtVzqDebA",(0xf6),3))),zNmU.guid)
end
end
task.wait((0.5*1.0))
end
end)
end
end
})
_OlpNO:Section({Title=((_Bl[7]("YqVebzstAXccXsAcWezbqYst",(0x56),1))),Icon=((_Bl[7]("XVXDXzXG",(0x4),4)))})
local NkG4={}
if(((3732*575+3)%91)>=0x5b)then end
local _EEWtu=_Nsd.load(((_Bl[7]("szXfXDXczf",(0xaa),6))))
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x44de) end
for _Pv7,iymS in pairs(_EEWtu.cases)do if iymS.cashPrice then table.insert(NkG4,_Pv7)end end
if(((1260*2268+1)%49)==0x5)then end
table.sort(NkG4)
local A0i=NkG4[(0x246-0x245)]
if(((3377*1640+2)%24)==0x1)then end
_OlpNO:Dropdown({
Title=((_Bl[7]("tRXteVqzteXsceqccVXczYcs",(0x98),3))),
Values=NkG4,
Callback=function(ZBBb)A0i=ZBBb end
})
if _Bl[6](_Bl[10][1])~=1187080435 then error(0x5d22) end
local CdU=((not(0x0==0x0)))
if(((1868*3456+1)%91)>=0x5b)then end
_OlpNO:Toggle({
Title=((_Bl[7]("DAVzfbRz",(0x73),6)) .. (_Bl[7]("VteXbGfA",(0x73),6)) .. (_Bl[7]("VsbqecGV",(0x73),6)) .. (_Bl[7]("DAbGbsRq",(0x73),6)) .. (_Bl[7]("fqGV",(0x73),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(fGQ)
CdU=fGQ
if fGQ then
task.spawn(function()
while CdU do
_FzMz.InvokeServer(((_Bl[7]("tftXteAXzYtfzeAA",(0xa5),5))),A0i,(0xb-0xa))
task.wait((0.5*1.0))
end
end)
end
end
})
local BP4f=((not(0x0==0x0)))
if _Bl[6](_Bl[10][2])~=1271067187 then error(0xb0c4) end
_OlpNO:Toggle({
Title=((_Bl[7]("DsVGbtsc",(0x51),1)) .. (_Bl[7]("bqGzRbzR",(0x51),1)) .. (_Bl[7]("bVYVVYte",(0x51),1)) .. (_Bl[7]("DRGXGRsc",(0x51),1)) .. (_Bl[7]("fzfD",(0x51),1))),
Value=((2<1)),
Callback=function(_DQa)
BP4f=_DQa
if _DQa then
task.spawn(function()
local _ZKD=_Nsd.load(((_Bl[7]("VeVYfVbsGc",(0x4b),5))))
while BP4f do
local _MFk=_ZKD.data.ownedCases[A0i]or(0x1ff-0x1ff)
if _MFk>((0+0x2da)-0x2da)then
_FzMz.InvokeServer(((_Bl[7]("DARDRbsDXAWVXfXG",(0xd1),1))),A0i)
task.wait((0.5+0x1-0x1))
else
task.wait(((1+0x217)-0x217))
end
end
end)
end
end
})
_Pimq:Section({Title=((_Bl[7]("sAXRDYYAqVeqsYzYRczzqAWD",(0x8c),2))),Icon=((_Bl[7]("AtAsfffq",(0x61),6)))})
_Pimq:Button({
Title=((_Bl[7]("GbDGYYeRbs",(0x18),1)) .. (_Bl[7]("DzbeRtVeDG",(0x18),1)) .. (_Bl[7]("YeebbeGqVf",(0x18),1)) .. (_Bl[7]("GzeVDt",(0x18),1))),
Callback=function()
local VMXz=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("YtetYRRcRcsqWAqA",(0xbd),1)) .. (_Bl[7]("RYDYYDYXeVseseXA",(0xbd),1))))
if VMXz then
local GWaw=VMXz.CFrame
for o18,Z85e in pairs(workspace.ServerFurniture:GetDescendants())do
if Z85e:IsA(((_Bl[7]("fVzsGVqscG",(0xd8),3))))and Z85e:GetAttribute(((_Bl[7]("RcWsstWzqzqzzAtzzDtXARVYfW",(0xe9),1))))==((_Bl[7]("ARzRcfARAVVfGtGebYbYeqeeYY",(0x3c),1)))then
VMXz.CFrame=Z85e.PrimaryPart.CFrame
task.wait((0.5+0x0))
if Z85e.Handle and Z85e.Handle:FindFirstChild(((_Bl[7]("zYtbtzAVAefAAzcWfXftVWVfbfbDDt",(0x5b),2))))then fireproximityprompt(Z85e.Handle.ProximityPrompt)end
break
end
end
task.wait((0.2*1.0))
VMXz.CFrame=GWaw
end
end
})
local UVH=((2<1))
if(((3934*164+1)%55)==0x33)then end
_Pimq:Toggle({
Title=((_Bl[7]("XfqtqeAfXX",(0xcb),3)) .. (_Bl[7]("fXqXRRGYft",(0xcb),3)) .. (_Bl[7]("sAsDYWYtqR",(0xcb),3)) .. (_Bl[7]("bAzeqsVtAR",(0xcb),3)) .. (_Bl[7]("XR",(0xcb),3))),
Value=((not(0x0==0x0))),
Callback=function(_EkcLf)
UVH=_EkcLf
if _EkcLf then
task.spawn(function()
local PK6=_Nsd.load(((_Bl[7]("XAWzqXXGtYtWztcY",(0x5),1)) .. (_Bl[7]("stWzqXXetWtWcfAf",(0x5),1))))
while UVH do
if PK6.Get(zZCR,((_Bl[7]("sqXVXDXbXszVzR",(0xcf),2))))then PK6.Set(zZCR,((_Bl[7]("DteDDWDteqRDRX",(0xac),4))),(((0x1-0x1)==0x2)))end
task.wait((0.1+0x1-0x1))
end
end)
end
end
})
if _Bl[6](_Bl[10][3])~=230200693 then error(0xf6a4) end
local Kfu=(((1+1)==0x1))
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x6625) end
_Pimq:Toggle({
Title=((_Bl[7]("XetVcDXRzfXc",(0xd8),5)) .. (_Bl[7]("XstecRRGRWYz",(0xd8),5)) .. (_Bl[7]("bbGtbcRAfqeG",(0xd8),5)) .. (_Bl[7]("bGbXbtRX",(0xd8),5))),
Value=((2<1)),
Callback=function(f5h)
Kfu=f5h
if f5h then
task.spawn(function()
local Hyqf=_Nsd.load(((_Bl[7]("teActDAVcVcDcWbW",(0x8d),2)) .. (_Bl[7]("zWtbtDAAcGcDcWcq",(0x8d),2))))
while Kfu do
if zZCR.Character then
Hyqf.Set(zZCR,((_Bl[7]("qGXetVtbzccbAA",(0x1a),1))),((0x0==0x1)))
Hyqf.Replicate(((_Bl[7]("ADAzVXfqGfbqbe",(0x63),1))))
end
task.wait((0.1+0x1-0x1))
end
end)
end
end
})
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x70c1) end
_Pimq:Section({Title=((_Bl[7]("XGtRtqqb",(0x85),4)) .. (_Bl[7]("fVccXtcz",(0x85),4)) .. (_Bl[7]("zcXsfqAb",(0x85),4)) .. (_Bl[7]("XbtGcAqf",(0x85),4)) .. (_Bl[7]("zXfY",(0x85),4))),Icon=((_Bl[7]("XsXXqczetfAf",(0x8c),6)))})
_Pimq:Button({
Title=((_Bl[7]("AsefVccteYGWVG",(0xfe),2)) .. (_Bl[7]("VecfGReqfYGWeG",(0xfe),2)) .. (_Bl[7]("DXDbcsReeWfXRq",(0xfe),2)) .. (_Bl[7]("GcGVffesGsVe",(0xfe),2))),
Callback=function()
zZCR:SetAttribute(((_Bl[7]("fzWDqcGRsVbXDGYXcebzDYWA",(0xa7),3))),(((2-1)==0x1)))
local _PIeoB=require(hgDix.devv.shared.Indicies.mobileDealer)
for _MjaW,_APy in pairs(_PIeoB)do
for _fN3,_HFhI in ipairs(_APy)do _HFhI.stock=(0x53c0b*0x2+0x4ca29)end
end
IVa:Notify({Title=((_Bl[7]("szRqDsXGWDec",(0xb2),2))),Content=((_Bl[7]("sWttzAXsfs",(0x7b),4)) .. (_Bl[7]("tYstzAccXX",(0x7b),4)) .. (_Bl[7]("AqfDXDcsft",(0x7b),4)) .. (_Bl[7]("sXzttYXYtW",(0x7b),4)) .. (_Bl[7]("AXszzXfY",(0x7b),4))),Duration=((2+0x30f)-0x30f)})
end
})
_Pimq:Button({
Title=((_Bl[7]("GeYDesbVYs",(0x15),5)) .. (_Bl[7]("eebsDDeVbf",(0x15),5)) .. (_Bl[7]("DDeWbqDGYf",(0x15),5)) .. (_Bl[7]("GDDcDt",(0x15),5))),
Callback=function()
if not getgc or not hookfunction or not debug or not debug.getinfo then
IVa:Notify({Title=((_Bl[7]("XRWcqbcbqbWY",(0xb1),1))),Content=((_Bl[7]("GtRWDVbXDeDDbfDXRYeeVqGq",(0x92),5)) .. (_Bl[7]("GceqYtbXRADXbbYqDteqbAVW",(0x92),5)) .. (_Bl[7]("GAeseGbYRGRzbfefDtesfYbq",(0x92),5))),Duration=(0x210-0x20e)})
return
end
local FNbZa=((0+0x2a4)-0x2a4)
for fjcPz,_coJE in pairs(getgc((((0x1+0x0)==0x1))))do
if type(_coJE)==((_Bl[7]("GeGGeYDcRqYqRXsR",(0x9f),1)))then
local dyyA,SSX=pcall(debug.getinfo,_coJE)
if dyyA and SSX and SSX.name==((_Bl[7]("RsWAqGssqYsAWGWsWssV",(0xfe),5)))then
pcall(hookfunction,_coJE,function()return((0x0==0x1))end)
FNbZa=(_Bl[9])({2,1,16,1,1},{(0x361-0x360)},FNbZa)
end
end
end
IVa:Notify({Title=((_Bl[7]("bWesWDGRRDXV",(0xb),4))),Content=(_Bl[9])({16,1,2,1,16,2,9,9},{((_Bl[7]("XtVffeqzVVVezXbz",(0x8f),4)) .. (_Bl[7]("ttqbVtbVzbcecczc",(0x8f),4)) .. (_Bl[7]("tWfGqeAGbfWzWs",(0x8f),4))),((_Bl[7]("qs",(0x36),5)))},FNbZa),Duration=(0x1b2-0x1b0)})
end
})
_f4A5:Section({Title=((_Bl[7]("DGXVWqeDsfWtRDsGzfYbtbqs",(0x26),4))),Icon=((_Bl[7]("qYzDqqzftYtRttVXAsAWADcWcDff",(0x20),4)))})
local vtLc={target=nil,msg=((_Bl[7]("qYVXVRzRVsfYtDVqbY",(0x99),4))),spam=((2<1)),call=(((0x1-0x1)==0x2))}
local function zYru()
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xf2c6) end
local Iyg={}
if _Bl[6](_Bl[10][2])~=1271067187 then error(0x17d0) end
for _PFj,bDGO in pairs(k5QB:GetPlayers())do if bDGO~=zZCR then table.insert(Iyg,bDGO.Name)end end
return Iyg
end
local _um9wI=_f4A5:Dropdown({
Title=((_Bl[7]("qetYbRcYAtDbftcWezfWfWYX",(0x66),6))),
Values=zYru(),
Callback=function(WSaEN)vtLc.target=k5QB:FindFirstChild(WSaEN)end
})
_f4A5:Button({Title=((_Bl[7]("YteYGVsY",(0x45),6)) .. (_Bl[7]("beWYesDW",(0x45),6)) .. (_Bl[7]("DtDAWAeq",(0x45),6)) .. (_Bl[7]("YcGYGVsY",(0x45),6)) .. (_Bl[7]("eVeG",(0x45),6))),Callback=function()_um9wI:Refresh(zYru())end})
if _Bl[6](_Bl[10][3])~=230200693 then error(0x2b70) end
_f4A5:Toggle({
Title=((_Bl[7]("YXfbtbWAtDcs",(0x60),1)) .. (_Bl[7]("YDfzAqWzzXAD",(0x60),1)) .. (_Bl[7]("YXbXAeDqYRqW",(0x60),1)) .. (_Bl[7]("GWVcsAAbAAYW",(0x60),1))),
Value=(((1+1)==0x1)),
Callback=function(TqTk5)
vtLc.call=TqTk5
if TqTk5 and vtLc.target then
task.spawn(function()
while vtLc.call and vtLc.target do
pcall(function()
local OIMTr,_UkRet=_FzMz.InvokeServer(((_Bl[7]("bWbcDVRRGzDYeVRfeWecYs",(0x1e),2))),vtLc.target.UserId)
if OIMTr then
task.wait((0x2*0x2+0x1))
_FzMz.FireServer(((_Bl[7]("fXeccfRDtRWsfzcVbbVYDqDtbAtGYe",(0xbd),3))),_UkRet,((_Bl[7]("GRGXGRGbbYGc",(0x4f),5))))
end
end)
task.wait((0xca-0xc9))
end
end)
end
end
})
_f4A5:Input({
Title=((_Bl[7]("DcRVGVsWsADRWGqWeXqcsWRc",(0xa3),2))),
Value=((_Bl[7]("AzczDYVWfXRVVeVeYz",(0x61),6))),
Callback=function(dxwf)vtLc.msg=dxwf end
})
if _Bl[6](_Bl[10][4])~=2476491304 then error(0x548c) end
_f4A5:Toggle({
Title=((_Bl[7]("XYADWRzDqAsXAWtVqGcVfRze",(0x4c),2))),
Value=((2<1)),
Callback=function(_LIJk)
vtLc.spam=_LIJk
if _LIJk and vtLc.target then
task.spawn(function()
while vtLc.spam and vtLc.target do
_FzMz.FireServer(((_Bl[7]("VzfYGqbzYRDqebRYRRstWW",(0x83),1))),vtLc.target.UserId,vtLc.msg)
task.wait((0xd-0xc))
end
end)
end
end
})
RMo:Section({Title=((_Bl[7]("cbADsttYffqecXVczqftGYtt",(0x33),2))),Icon=((_Bl[7]("qfqXqGqtzbzfzcAV",(0xb3),2)))})
if(((1958*2013+1)%83)==0x42)then end
local function YTq(qTu4)
if _Bl[6](_Bl[10][5])~=3102200333 then error(0x1bc4) end
local _j8Aaw=zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("fGDqezDeYsRe",(0xa7),1)) .. (_Bl[7]("bbeXRGDqYWYA",(0xa7),1)) .. (_Bl[7]("VqecDGef",(0xa7),1))))
if(((2940*3547+6)%23)==0xf)then end
if not _j8Aaw then return end
local SLF2=_j8Aaw.CFrame
local g7z=workspace:FindFirstChild(((_Bl[7]("ctczfcGf",(0x81),2))))and workspace.Game:FindFirstChild(((_Bl[7]("sXYRYeWeYcWcsWWc",(0xdb),4))))
local uT4e=g7z and g7z:FindFirstChild(((_Bl[7]("XsXsqcqXWDqWXtXfqtqe",(0x8e),5))))
if _Bl[6](_Bl[10][1])~=1187080435 then error(0xf543) end
if not uT4e then return end
for bMVk,X3W in pairs(uT4e:GetChildren())do
for _uMc,zkJM in pairs(X3W:GetChildren())do
if zkJM:IsA(((_Bl[7]("DVDXRbYXRzReYAXD",(0x12),2))))then
for Yp1P,UKil in pairs(zkJM:GetChildren())do
if UKil:IsA(((_Bl[7]("ezYqRsYqRssfsGWGWtXVszWDWesesR",(0xf8),5))))then
for abDNW,VPU in ipairs(qTu4)do
if UKil.ObjectText==VPU then
_j8Aaw.CFrame=zkJM.CFrame
UKil.RequiresLineOfSight=((not(0x0==0x0)))
UKil.HoldDuration=(0x0-0x0)
if _Bl[6](_Bl[10][2])~=1271067187 then error(0xfb27) end
fireproximityprompt(UKil)
if(((1343*2725+3)%40)>=0x28)then end
task.wait((0.1*1.0))
end
end
end
end
end
end
end
_j8Aaw.CFrame=SLF2
end
local XFPk=((not(0x0==0x0)))
RMo:Toggle({
Title=((_Bl[7]("etXseGWGYG",(0x2),3)) .. (_Bl[7]("YqAtbVseYY",(0x2),3)) .. (_Bl[7]("btWcRYXfqR",(0x2),3)) .. (_Bl[7]("zzXsRGRGWG",(0x2),3)) .. (_Bl[7]("Ae",(0x2),3))),
Value=(((1+1)==0x1)),
Description=((_Bl[7]("cXbzDYfAefRebG",(0xee),2)) .. (_Bl[7]("WXzYeWRRVYDeYc",(0xee),2)) .. (_Bl[7]("YGWbXYtesWsXsq",(0xee),2)) .. (_Bl[7]("YVYXWtWzqWAGtA",(0xee),2)) .. (_Bl[7]("eADVfAtzscsz",(0xee),2))),
Callback=function(nG9g1)
XFPk=nG9g1
if nG9g1 then
task.spawn(function()
while XFPk do
YTq({((_Bl[7]("RtRAesGqWWsRXese",(0xb8),6))),((_Bl[7]("zWVAfffAYWfRecDeefYbYWttqYWRqq",(0x66),1))),((_Bl[7]("fAccVzRtsXzqRX",(0xd1),3))),((_Bl[7]("sGWqYeezXsqXzRXY",(0x97),6))),((_Bl[7]("bAVVVYbeVRYDDsbzGXGXGsDtDe",(0x77),4)))})
task.wait(((2+0x371)-0x371))
end
end)
end
end
})
if _Bl[6](_Bl[10][3])~=230200693 then error(0xd859) end
_fHs:Section({Title=((_Bl[7]("XctqcDXRqzWbtzWssbzRXzXW",(0xd9),5))),Icon=((_Bl[7]("fGVDfXebVDbfbf",(0x6c),4)))})
local KqX={
[((_Bl[7]("ecqXszRcqqteDRDGbAVDfzVDeq",(0x44),4)))]=CFrame.new((0x52e-0xed),(0x80-0x78),-(0x21*0xa+0xe)),
[((_Bl[7]("WbtYAqtq",(0x8d),1)) .. (_Bl[7]("zqzeXAWD",(0x8d),1)) .. (_Bl[7]("cbYWRGYD",(0x8d),1)) .. (_Bl[7]("ffbcbAeb",(0x8d),1)) .. (_Bl[7]("VYbVRb",(0x8d),1)))]=CFrame.new((0x7df-0x1a1),(0xff-0xf7),-(0x1f*0x16+0x9)),
[((_Bl[7]("zfbfbeYRRYtf",(0xa1),3)) .. (_Bl[7]("GzeWYsVDXRff",(0xa1),3)) .. (_Bl[7]("XqWzDtWXYqXW",(0xa1),3)))]=CFrame.new((0x50e0-0x4e59),(0x3*0x2+0x3),-(0x593-0x235)),
[((_Bl[7]("ecfWbVDWVbbe",(0x23),5)) .. (_Bl[7]("sRsqcbzVzqzD",(0x23),5)) .. (_Bl[7]("ttsGctzztWzz",(0x23),5)) .. (_Bl[7]("tGzYss",(0x23),5)))]=CFrame.new((0x58a-0x2b4),-(0xa4-0x89),-(0x195-0x125)),
[((_Bl[7]("cebWAWtzDD",(0x98),6)) .. (_Bl[7]("bfcAAzGqAX",(0x98),6)) .. (_Bl[7]("WWRzRtfRcq",(0x98),6)) .. (_Bl[7]("szqWqRzbzW",(0x98),6)) .. (_Bl[7]("YRzctV",(0x98),6)))]=CFrame.new(((796+0x161)-0x161),(0x169-0x150),-(0x3ac8-0x3570))
}
for t3H,_Trf7M in pairs(KqX)do
_fHs:Button({
Title=(_Bl[9])({16,1,2,1,9},{((_Bl[7]("RAGqbDRWcAcXsfcbzVDc",(0xb9),5)))},t3H),
Callback=function()
if zZCR.Character and zZCR.Character:FindFirstChild(((_Bl[7]("VebebAeY",(0x95),1)) .. (_Bl[7]("GGGcbXeb",(0x95),1)) .. (_Bl[7]("fcGcbzDb",(0x95),1)) .. (_Bl[7]("ftGVGVDb",(0x95),1))))then
zZCR.Character.HumanoidRootPart.CFrame=_Trf7M
end
end
})
end
