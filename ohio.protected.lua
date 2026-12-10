--[[ This file is protected by ylw ]]
local jU={}
jU[1],jU[2],jU[3]=string.byte,string.char,table.concat
jU[4]=(function()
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
jU[6]=function(s)
local h=0
for i=1,#s do h=(h*131+jU[1](s,i))%0x100000000 end
return h%0x100000000
end
jU[5]={}
do local t="RXGqbtYzfcWAVseD" for i=1,#t do jU[5][jU[1](t,i)]=i-1 end end
jU[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=jU[2](jU[4](jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=jU[2]((jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=jU[4](jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)],(k*j)%256) o[j]=jU[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=jU[2]((jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=jU[2](jU[4](jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=jU[5][jU[1](s,i*2-1)]*16+jU[5][jU[1](s,i*2)] o[j]=jU[2]((255-((e-(k+j*9)%256))%256)) end
end
return jU[3](o)
end
jU[9]=function(_mW,quz,...)
local H4N={}
local w8T=0
local MiS={...}
local mf=1
while mf<=#_mW do
local _u6u=_mW[mf]
if _u6u==15 then mf=mf+1 w8T=w8T+1 H4N[w8T]=quz[_mW[mf]]
elseif _u6u==7 then mf=mf+1 w8T=w8T+1 H4N[w8T]=MiS[_mW[mf]]
elseif _u6u==3 then w8T=w8T-1 H4N[w8T]=H4N[w8T]+H4N[w8T+1]
elseif _u6u==13 then w8T=w8T-1 H4N[w8T]=H4N[w8T]-H4N[w8T+1]
elseif _u6u==14 then w8T=w8T-1 H4N[w8T]=H4N[w8T]*H4N[w8T+1]
elseif _u6u==10 then w8T=w8T-1 H4N[w8T]=H4N[w8T]/H4N[w8T+1]
elseif _u6u==1 then w8T=w8T-1 H4N[w8T]=H4N[w8T]%H4N[w8T+1]
elseif _u6u==8 then w8T=w8T-1 H4N[w8T]=H4N[w8T]//H4N[w8T+1]
elseif _u6u==19 then w8T=w8T-1 H4N[w8T]=H4N[w8T]^H4N[w8T+1]
elseif _u6u==5 then w8T=w8T-1 H4N[w8T]=H4N[w8T]..H4N[w8T+1]
elseif _u6u==17 then w8T=w8T-1 H4N[w8T]=H4N[w8T]==H4N[w8T+1]
elseif _u6u==18 then w8T=w8T-1 H4N[w8T]=H4N[w8T]~=H4N[w8T+1]
elseif _u6u==6 then w8T=w8T-1 H4N[w8T]=H4N[w8T]<H4N[w8T+1]
elseif _u6u==9 then w8T=w8T-1 H4N[w8T]=H4N[w8T]<=H4N[w8T+1]
elseif _u6u==16 then w8T=w8T-1 H4N[w8T]=H4N[w8T]>H4N[w8T+1]
elseif _u6u==11 then w8T=w8T-1 H4N[w8T]=H4N[w8T]>=H4N[w8T+1]
elseif _u6u==4 then H4N[w8T]=-H4N[w8T]
elseif _u6u==12 then H4N[w8T]=not H4N[w8T]
elseif _u6u==2 then H4N[w8T]=#H4N[w8T]
end
mf=mf+1
end
return H4N[w8T]
end
do
local ok3,b=pcall(function() return jU[1]("A",1)==65 and jU[2](66)=="B" and jU[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7703) end
end
jU[10]={"950f886dc55eb2ad8086","13f0a29275d29a0b7","d64c921aacae39b49a9eb5a2b","8f2a5100575c6dae7bd1ff3f91","8b4c4db6f04632977c8af","635f2234536f"}
if jU[6](jU[10][1])~=2745134643 or jU[6](jU[10][2])~=1314675775 or jU[6](jU[10][3])~=3089534058 or jU[6](jU[10][4])~=59696218 or jU[6](jU[10][5])~=3083329283 or jU[6](jU[10][6])~=587729681 then error(0x807b) end
jU[11]=loadstring or load
local _ORW=(jU[11])(game:HttpGet(((jU[7]("bztqqDbbqGGcecGAReXfVeVzVADsDqDRecsY",(0x67),2)) .. (jU[7]("bWqzRYqsqfGtecGfXARAXqRYRResDteXefeq",(0x67),2)) .. (jU[7]("bcqDqVqfDfqtGXXcXDstVVVzVGAAAbDqeXez",(0x67),2)) .. (jU[7]("bbbXqYecGGXYRzRVVzDDDqebecWbeX",(0x67),2)))))()
local _xl4=_ORW:CreateWindow({
Title=((jU[7]("zsYWGWYcYttWqW",(0xe7),2))),
Icon=((jU[7]("ztzcYGtz",(0xc4),6))),
Author=((jU[7]("YXzADqRcGtzD",(0x59),3))),
Folder=((jU[7]("bqzcbRtRYqRcqf",(0x2),1))),
Background=((jU[7]("tGtctbbAbcRADADYGcGYGVXAGqRAsGRGRc",(0x11),4)) .. (jU[7]("tzXbqcbRbDqsbqDfDqeeezXsXzRWXqVeRV",(0x11),4)) .. (jU[7]("bAtVRDbsqAqzqDDYGWGGXcXzGXsfXXRRRq",(0x11),4)) .. (jU[7]("tfXbbcbfqzqfqXGYGYGVGDGXXWXfRtRqDc",(0x11),4)) .. (jU[7]("XAXVXcXXRYRYRtDDDYDGeAetezszXbRsRX",(0x11),4))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x11*0x22+0x2),(0x13c4-0x11f8)),
Transparency=(0.0*1.0),
Theme=((jU[7]("AcWcAXVt",(0x1),6))),
SideBarWidth=(0x7*0x1c+0x4),
ScrollBarEnabled=((not(0x1==0x0))),
})
if jU[6](jU[10][1])~=2745134643 then error(0x2fd1) end
local b9Mqc=_xl4.UIElements.Main
if(((778*1288+5)%49)>=0x31)then end
if b9Mqc then
local _idod=Instance.new(((jU[7]("AGWqcYfWzDczcffq",(0xd0),6))))
if(((1742*3922+4)%38)==0x13)then end
_idod.Name=((jU[7]("RsqRXVXqsRebeDVtsVWX",(0x42),1)))
if(((1322*1140+2)%64)==0x27)then end
_idod.Thickness=(1.5+0x1-0x1)
if(((1017*2776+3)%82)==0x7)then end
_idod.Color=Color3.fromRGB((0x2*0x1e+0x0),(0x15*0x7+0x3),(0x9*0x1c+0x3))
_idod.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _DG3Q=Instance.new(((jU[7]("btqbGstqqsqAqAqGqYqz",(0xb),4))))
_DG3Q.Name=((jU[7]("ttbfbbtARVGWRbXYXYecDzsG",(0xa),1)))
if jU[6](jU[10][2])~=1314675775 then error(0xc326) end
_DG3Q.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x130)-0x130),Color3.fromRGB((0x1db0-0x1ce8),(0x1b*0x8+0x13),(0x24db-0x23dc))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x528-0x4b0),(0x3*0x2+0xb8),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x2f6-0x2ce),((130+0x53)-0x53),((255+0x373)-0x373))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x4*0x2+0xc),(0x173-0x12d),((200+0x35e)-0x35e))),
ColorSequenceKeypoint.new((0x327-0x326),Color3.fromRGB((0x2*0x2+0x4),((20+0x112)-0x112),((60+0x366)-0x366)))
})
_DG3Q.Enabled=(((2-1)==0x1))
if jU[6](jU[10][3])~=3089534058 then error(0xd1fa) end
_DG3Q.Offset=Vector2.new((0x80-0x80),(0x2ec-0x2ec))
_idod.Parent=b9Mqc
_DG3Q.Parent=_idod
task.spawn(function()
local PQPV3=((40+0x2b2)-0x2b2)
while b9Mqc and b9Mqc.Parent do
task.wait((0.01+0x0))
_DG3Q.Rotation=(_DG3Q.Rotation+PQPV3*(0.1*1.0))%((360+0x6d)-0x6d)
end
end)
end
if jU[6](jU[10][4])~=59696218 then error(0xe48a) end
_xl4:EditOpenButton({
Title=((jU[7]("XVqfRqXXWbVfDA",(0x43),1))),
Icon="",
CornerRadius=UDim.new((0x2ee-0x2ee),((16+0x2a0)-0x2a0)),
StrokeThickness=(0x3e-0x3c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x12c0-0x11f8),(0x10*0x2+0xcb),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xdf-0x85),(0x313-0x269),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x24e-0x230),(0x906-0x898),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0x217-0x216),Color3.fromRGB((0xde-0xd4),(0x23a-0x21c),(0x267-0x217)))
}),
Draggable=((0x0==0x0)),
})
_xl4:Tag({
Title=((jU[7]("qbtAzqXX",(0xc5),1)) .. (jU[7]("YGzsRcts",(0xc5),1)) .. (jU[7]("ztqWbGbD",(0xc5),1)) .. (jU[7]("qbYztbXe",(0xc5),1)) .. (jU[7]("tVzY",(0xc5),1))),
Color=Color3.fromHex(((jU[7]("cGcVfbfezYfRtY",(0x2c),2))))
})
if jU[6](jU[10][5])~=3083329283 then error(0x7aa9) end
_xl4:Tag({
Title=((jU[7]("AtYqXfXtRsDs",(0x64),6)) .. (jU[7]("AteAVscWDXWs",(0x64),6)) .. (jU[7]("DGsRccDXWs",(0x64),6))),
Color=Color3.fromHex(((jU[7]("sYbbbctWYDRYzq",(0xe8),1))))
})
if(((2510*2859+3)%18)>=0x12)then end
_xl4:Tag({
Title=((jU[7]("DYWAfWDccYWDVqADcsVzWYfRRsXW",(0x88),5)))..os.date(((jU[7]("cYbbfezbAWDVeXef",(0xba),3)))),
Color=Color3.fromHex(((jU[7]("seqGGRYzzbzARc",(0xf0),1))))
})
if jU[6](jU[10][6])~=587729681 then error(0xdaaa) end
local ybNR=game:GetService(((jU[7]("bYfsAtfAbqbfVG",(0xc7),3))))
local QWUE3=game:GetService(((jU[7]("eteXseVVAG",(0x59),2)) .. (jU[7]("eRsWeGVfVq",(0x59),2)) .. (jU[7]("ssezsssAAq",(0x59),2)) .. (jU[7]("VVVz",(0x59),2))))
local rqDs=game:GetService(((jU[7]("sRetDDDAeReYDfDDDW",(0xc2),5))))
if jU[6](jU[10][1])~=2745134643 then error(0x739e) end
local F4l=game:GetService(((jU[7]("szDXeVeceXVXDReWesDzVGVX",(0xc0),5))))
if jU[6](jU[10][2])~=1314675775 then error(0xca11) end
local _VpW=game:GetService(((jU[7]("cectcbcWfDzAYGzYzYbV",(0xf3),2))))
if jU[6](jU[10][3])~=3089534058 then error(0x6160) end
local CTuD=game:GetService(((jU[7]("AzWzWqfDcGfWzDcq",(0xd7),6))))
if(((1512*692+3)%93)==0x4)then end
local GQs=game:GetService(((jU[7]("fGWcAfcG",(0x6a),5)) .. (jU[7]("ceAbWsct",(0x6a),5)) .. (jU[7]("WqfcAfcG",(0x6a),5)) .. (jU[7]("WXAqAeft",(0x6a),5))))
if(((879*2544+3)%43)>=0x2b)then end
local _itK8G=ybNR.LocalPlayer
if(((3339*594+2)%94)>=0x5e)then end
local GANL=require(QWUE3:WaitForChild(((jU[7]("zWbebeqq",(0x11),1)))))
local _Nemw=GANL.load(((jU[7]("ftfWczcqYAzA",(0xc9),1))))
if(((1792*2136+1)%77)==0x32)then end
local HEheu=GANL.load(((jU[7]("qeqsGtGztbRf",(0x76),6))))
if(((424*616+2)%57)>=0x39)then end
local Bdt1=require(QWUE3.devv.shared.Helpers.string.GUID)
if(((3824*3429+1)%20)>=0x14)then end
local hQn=_xl4:Tab({Title=((jU[7]("bbRqYXXXDtbcssDzqYRGeRXD",(0x33),2))),Icon=((jU[7]("GYqRGGXc",(0xa5),2)))})
local PZq=_xl4:Tab({Title=((jU[7]("RAYeAVDXWYctseVGVWfWeVVX",(0xe0),1))),Icon=((jU[7]("AqGfzDAbtAGX",(0x16),3)))})
local XU6=_xl4:Tab({Title=((jU[7]("AfzztcWYYebAczbRYGfzGbtq",(0x2c),4))),Icon=((jU[7]("YDzcYA",(0x9),5)))})
if(((3916*1480+3)%78)>=0x4e)then end
local _HPTk=_xl4:Tab({Title=((jU[7]("WXqAtcfDGDbffRXebfztXcqq",(0x42),4))),Icon=((jU[7]("fsfAfRYsWWtVYbtRbzqAqs",(0x99),6)))})
local JdpF=_xl4:Tab({Title=((jU[7]("ccRGqXbRGXqeGfYXYfXbcWWqDGWtcR",(0x71),1))),Icon=((jU[7]("AtWcWfWtARAqAG",(0x61),5)))})
if jU[6](jU[10][4])~=59696218 then error(0x8402) end
local cNmMe=_xl4:Tab({Title=((jU[7]("fYAzsczDceVqYqfYWAzYYzcztbqGfb",(0x96),2))),Icon=((jU[7]("AYWqAfcf",(0xb6),1)))})
if jU[6](jU[10][5])~=3083329283 then error(0x2b96) end
local t6Cca=_xl4:Tab({Title=((jU[7]("GYtzecGcqtsXDsXAAtDfsDcz",(0x78),6))),Icon=((jU[7]("sebYbetYeD",(0xe8),3)))})
if(((3543*1528+1)%55)==0x11)then end
local PLMP=_xl4:Tab({Title=((jU[7]("YbGqfXqXXtYcDeDYtfRfXsqe",(0x53),2))),Icon=((jU[7]("fAfccsfzcYctfqcqcGYe",(0x71),5)))})
if(((427*1328+6)%93)>=0x5d)then end
local K0oJG=_xl4:Tab({Title=((jU[7]("cYqRbefbGbqszYXYbbYYRARs",(0x4d),4))),Icon=((jU[7]("VtVtst",(0x52),5)))})
hQn:Keybind({
Title=((jU[7]("XtAsscRz",(0xcd),4)) .. (jU[7]("AGAWRcsA",(0xcd),4)) .. (jU[7]("WeReWcsG",(0xcd),4)) .. (jU[7]("XtsqAARb",(0xcd),4)) .. (jU[7]("AsVV",(0xcd),4))),
Desc=((jU[7]("WbWccsctWXzzzWzGYzzt",(0xbf),6))),
Value=((jU[7]("ccWzAYAVWqfcAtfcftcG",(0xe4),5))),
Callback=function(pLqjp)
_xl4:Toggle()
end,
})
if(((1539*755+4)%39)==0x1f)then end
hQn:Section({Title=((jU[7]("ffbGXVzcqqXRYYqtRYtAXtDAbVefRV",(0x5b),4))),Icon=((jU[7]("tfqAbY",(0xa3),6)))})
if jU[6](jU[10][6])~=587729681 then error(0x9731) end
local LOm={antifog=(((0x1+0x0)==0x1))}
local n31v,vqs,WdIm=nil,nil,nil
local function boUK(C8ws)
if jU[6](jU[10][1])~=2745134643 then error(0x31e1) end
LOm.antifog=C8ws
if jU[6](jU[10][2])~=1314675775 then error(0x6097) end
local K1em6=CTuD:FindFirstChildOfClass(((jU[7]("tAYXbsbcbWbYqAqGqGDf",(0xb0),2))))
if C8ws then
if not K1em6 then return end
if(((161*47+4)%43)>=0x2b)then end
if n31v then n31v:Disconnect()end
if(((1242*3957+1)%35)==0x1d)then end
vqs,WdIm=K1em6,K1em6.Density
if jU[6](jU[10][3])~=3089534058 then error(0x20b9) end
K1em6.Density=((0+0xfc)-0xfc)
n31v=K1em6:GetPropertyChangedSignal(((jU[7]("sXVzVXVDWRWGcW",(0x88),1)))):Connect(function()
if K1em6.Density>((0+0x5b)-0x5b)then K1em6.Density=((0+0x3e)-0x3e)end
end)
else
if(((326*1018+1)%38)==0x1e)then end
if n31v then n31v:Disconnect();n31v=nil end
if jU[6](jU[10][4])~=59696218 then error(0x5485) end
if vqs and vqs.Parent then
vqs.Density=WdIm or(0xdd-0xdd)
end
if(((616*883+2)%49)>=0x31)then end
vqs=nil
end
end
if(((2528*4000+6)%95)==0x26)then end
hQn:Toggle({
Title=((jU[7]("csbztVfeqA",(0x47),4)) .. (jU[7]("zGVDsGeYRe",(0x47),4)) .. (jU[7]("GfXfszeARD",(0x47),4)) .. (jU[7]("XAsf",(0x47),4))),
Value=(((2-1)==0x1)),
Callback=function(NIFP)
boUK(NIFP)
end
})
if(((2055*2543+1)%89)==0x52)then end
boUK(((not(0x1==0x0))))
local _YfEZG=nil
hQn:Toggle({
Title=((jU[7]("bVGfGDGbYqbssqGfbbzbtX",(0x98),1)) .. (jU[7]("VVVXsYWeARfWcWzbzbqq",(0x98),1))),
Description=((jU[7]("WszzYGctYGtAzeXWRsYWGYRAtzXGeWbR",(0x54),2)) .. (jU[7]("tqWGbGYAcztRbtzWbqRsYbXcXebeDcRt",(0x54),2)) .. (jU[7]("YqzVceYtYqfYGqGDzGXDqWtAGseVbWRW",(0x54),2))),
Value=((not(0x0==0x0))),
Callback=function(_DgPt)
if _YfEZG then task.cancel(_YfEZG);invisThread=nil end
if _DgPt then
_YfEZG=task.spawn(function()
local _MrL=ybNR.LocalPlayer
local _KoN=_MrL.Character or _MrL.CharacterAdded:Wait()
_KoN.Archivable=(((2-1)==0x1))
local _EnwGX=_KoN:Clone()
local _EBgSr=Instance.new(((jU[7]("AscXfXfG",(0x75),5))))
_EBgSr.Anchored=((1<2))
_EBgSr.Size=Vector3.new((0x34*0x2+0x60),(0x9-0x8),(0x10*0xc+0x8))
_EBgSr.CFrame=CFrame.new(((0+0x22f)-0x22f),-((500+0x245)-0x245),(0x372-0x372))
_EBgSr.CanCollide=((not(0x1==0x0)))
_EBgSr.Parent=workspace
_EnwGX.Parent=workspace
_EnwGX.HumanoidRootPart.CFrame=_EBgSr.CFrame*CFrame.new((0x2cd-0x2cd),(0x2*0x2+0x1),(0x229-0x229))
for _U1RfC,hqbJl in pairs(_KoN:GetChildren())do
if hqbJl:IsA(((jU[7]("esVAVbVAVXeqsRVbsRVVVA",(0x4f),5))))then
local _Bt3GM=hqbJl:Clone()
_Bt3GM.Disabled=(((2-1)==0x1))
_Bt3GM.Parent=_EnwGX
end
end
for UUqg,_Sqp in pairs(_EnwGX:GetDescendants())do
if _Sqp:IsA(((jU[7]("ReRzRDXzDceGeARX",(0x3b),6))))then _Sqp.Transparency=(0.7+0x1-0x1)end
end
local function _drq()
local Mog=_KoN.HumanoidRootPart.CFrame
_KoN.HumanoidRootPart.CFrame=_EnwGX.HumanoidRootPart.CFrame
_EnwGX.HumanoidRootPart.CFrame=Mog
_KoN.Humanoid:UnequipTools()
_MrL.Character=_EnwGX
workspace.CurrentCamera.CameraSubject=_EnwGX.Humanoid
_KoN.HumanoidRootPart.Anchored=(((0x1+0x0)==0x1))
for c8sHL,FS0O in pairs(_EnwGX:GetChildren())do
if FS0O:IsA(((jU[7]("eXsDsRszsteDsVARWVAfAD",(0x55),5))))then FS0O.Disabled=((0x0==0x1))end
end
end
_KoN.Humanoid.Died:Connect(function()
if _EBgSr then _EBgSr:Destroy()end
if _EnwGX then _EnwGX:Destroy()end
_MrL.Character=_KoN
end)
_drq()
_VpW.RenderStepped:Connect(function()
if _KoN and _KoN:FindFirstChild(((jU[7]("WAcqfbfsfXcscVcV",(0x70),5)) .. (jU[7]("AXfcfYcfADcqfzfV",(0x70),5))))and _EBgSr then
_KoN.HumanoidRootPart.CFrame=_EBgSr.CFrame*CFrame.new((0x0-0x0),(0x2*0x2+0x1),((0+0x2ac)-0x2ac))
end
end)
end)
else
local _V2a=_itK8G.Character
if _V2a then _V2a:BreakJoints()end
end
end
})
if(((3036*799+2)%97)==0x10)then end
hQn:Section({Title=((jU[7]("WGtsYVcXqXbWftbYtXztbYqG",(0x40),4))),Icon=((jU[7]("YYzztqtz",(0xfe),1)))})
if jU[6](jU[10][5])~=3083329283 then error(0xff0c) end
local RPdOS=(((1+1)==0x1))
local haY=(3.5+0x1-0x1)
if jU[6](jU[10][6])~=587729681 then error(0x1e62) end
hQn:Toggle({
Title=((jU[7]("RsYRbGDGfXzb",(0xc0),6)) .. (jU[7]("WtcfAAAWGXXq",(0xc0),6)) .. (jU[7]("VVfXzzzczWWf",(0xc0),6))),
Value=((not(0x0==0x0))),
Callback=function(_Avixv)
RPdOS=_Avixv
if _Avixv then
task.spawn(function()
while RPdOS do
if _itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("VtVqVGAWWYWAWVzf",(0x29),2))))then
local HM5q=_itK8G.Character.Humanoid
local NCUTf=_itK8G.Character:FindFirstChild(((jU[7]("ttzszRtD",(0xee),4)) .. (jU[7]("zAzzYVYG",(0xee),4)) .. (jU[7]("tDzzzGzG",(0xee),4)) .. (jU[7]("tsYcztzG",(0xee),4))))
if HM5q.MoveDirection.Magnitude>(0x3f-0x3f)and NCUTf then
NCUTf.CFrame=NCUTf.CFrame+HM5q.MoveDirection*haY
end
end
_VpW.Heartbeat:Wait()
end
end)
end
end
})
if(((980*3063+6)%80)>=0x50)then end
hQn:Slider({
Title=((jU[7]("GYqqtzRWebbYRYRbqRVssAXAzVzc",(0x1e),2))),
Value={Min=(0.1*1.0),Max=(0x4*0x2+0x2),Default=(3.5*1.0)},
Step=(0.1+0x0),
Callback=function(ebVI)haY=ebVI end
})
local gXxg
hQn:Toggle({
Title=((jU[7]("VWGGzebGRfGY",(0x48),3)) .. (jU[7]("tfXRAeAReWVY",(0x48),3)) .. (jU[7]("AGRssbAVXGbW",(0x48),3)) .. (jU[7]("AGsAAqtA",(0x48),3))),
Value=((not(0x0==0x0))),
Callback=function(neH)
if neH then
gXxg=_VpW.Heartbeat:Connect(function()workspace.CurrentCamera.FieldOfView=(0xff0-0xf78)end)
else
if gXxg then gXxg:Disconnect()end
workspace.CurrentCamera.FieldOfView=(0x14*0x2+0x1e)
end
end
})
local _NdJE=(((0x1-0x1)==0x2))
GQs.JumpRequest:Connect(function()
if _NdJE and _itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("qDqXGGXWXeRcDfXV",(0x5c),6))))then
_itK8G.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
hQn:Toggle({
Title=((jU[7]("eqcDWAezfffbDDWsWeVfcbWtRcRb",(0x81),5)) .. (jU[7]("bVYYYsYzzDzsYqzDqsYWtYbAtcRt",(0x81),5))),
Value=((2<1)),
Callback=function(mtm)
_NdJE=mtm
end
})
hQn:Slider({
Title=((jU[7]("tqqYRGbYGWeqbRRqVcDtefWe",(0x8e),6))),
Value={Min=(0x2a1-0x26f),Max=(0x960-0x834),Default=(0x76c-0x73a)},
Callback=function(dvcx)
if _itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("DeAYAsAVfbcfYszt",(0xa9),1))))then
_itK8G.Character.Humanoid.UseJumpPower=(((2-1)==0x1))
_itK8G.Character.Humanoid.JumpPower=dvcx
end
end
})
hQn:Slider({
Title=((jU[7]("fAXsqzzfbfGDYcDDRztARtXA",(0x59),4))),
Value={Min=(0x113-0x112),Max=(0x1c*0x1+0x2),Default=(0x2b-0x2a)},
Callback=function(TPq)_itK8G:SetAttribute(((jU[7]("scsXVXAVAYcWAzWzWzcDcscbcV",(0x95),4))),TPq)end
})
if(((217*3760+5)%57)==0x6)then end
hQn:Slider({
Title=((jU[7]("XfcGcsVqAbVY",(0xf2),1)) .. (jU[7]("XzAGcVVqAcec",(0xf2),1)) .. (jU[7]("XffsWVVRWYVD",(0xf2),1)) .. (jU[7]("XWAYAD",(0xf2),1))),
Value={Min=(0x334-0x334),Max=(0xe*0x1+0x6),Default=(0x0-0x0)},
Callback=function(_PpAUz)_itK8G:SetAttribute(((jU[7]("DGVcVRDAAb",(0x86),1)) .. (jU[7]("eRVcseVecb",(0x86),1)) .. (jU[7]("DYVesesqAq",(0x86),1)) .. (jU[7]("DWsYVbVeAe",(0x86),1))),_PpAUz)end
})
hQn:Section({Title=((jU[7]("zGGARYtAtctRRbtGbseqAbAW",(0x88),1))),Icon=((jU[7]("GYRfRY",(0x4f),1)))})
local NQht=(((1+1)==0x1))
if jU[6](jU[10][1])~=2745134643 then error(0xeed9) end
local _EzI=(0x2*0x1388+0x0)
hQn:Input({
Title=((jU[7]("GRRqVDXRXfAbDGebctVtVWzV",(0x5b),6))),
Value=((jU[7]("VeqGqtqfqA",(0x7e),5))),
Placeholder=((jU[7]("AVfstsWWbtYRcVbYtVfVbDqb",(0x27),4))),
Callback=function(tBeK)_EzI=tonumber(tBeK)or(0x3d090-0x3a980)end
})
if jU[6](jU[10][2])~=1314675775 then error(0xd096) end
hQn:Toggle({
Title=((jU[7]("RtWzRqAefV",(0x69),6)) .. (jU[7]("WVsVeXcqVG",(0x69),6)) .. (jU[7]("bDYbYqsVVe",(0x69),6)) .. (jU[7]("YVGtXtXXRt",(0x69),6))),
Value=(((1+1)==0x1)),
Callback=function(_F2Ql)
NQht=_F2Ql
if _F2Ql then
task.spawn(function()
while NQht do
local lBDVg=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("eXsqVbAVVRWAcWAe",(0xfe),6)) .. (jU[7]("sXVWsGsWWsWcWRAb",(0xfe),6))))
if lBDVg then
local RPFv8=lBDVg.Velocity
lBDVg.Velocity=RPFv8*_EzI+Vector3.new(((0+0xd8)-0xd8),_EzI,(0x22f-0x22f))
_VpW.RenderStepped:Wait()
lBDVg.Velocity=RPFv8
_VpW.Stepped:Wait()
lBDVg.Velocity=RPFv8+Vector3.new((0x71-0x71),(0.1+0x0),(0x56-0x56))
end
_VpW.Heartbeat:Wait()
end
end)
end
end
})
PZq:Section({Title=((jU[7]("XfeWAzRzWbWDDzWDWYefAWAq",(0xcb),4))),Icon=((jU[7]("bVbeGYGtXRXfXVeqet",(0x22),1)))})
if(((2372*3851+4)%88)==0x37)then end
PZq:Toggle({
Title=((jU[7]("RtzztcXqzqtbXfWGAX",(0xf5),5)) .. (jU[7]("RfYszVXebbtWXzAVfq",(0xf5),5))),
Value=((not(0x0==0x0))),
Callback=function(rFfLN)
local m7kG=rFfLN
if m7kG then
task.spawn(function()
while m7kG do
local RMG=HEheu.inventory.getEquippedItem()
local _dVtH0=RMG and RMG.name
local wSj={}
for _ocM,sUXfA in pairs(ybNR:GetPlayers())do
if sUXfA~=_itK8G and _itK8G:IsFriendsWith(sUXfA.UserId)then table.insert(wSj,sUXfA.UserId)end
end
for _XF5a,AgQf in pairs(rqDs.Game.Vehicles:GetChildren())do
if AgQf.PrimaryPart then
local bxy7=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("cGAtXtWt",(0x21),3)) .. (jU[7]("VGDtAbVz",(0x21),3)) .. (jU[7]("VqctAbRb",(0x21),3)) .. (jU[7]("VqbbtbGb",(0x21),3))))
if bxy7 then
local R6iN=(bxy7.Position-AgQf.PrimaryPart.Position).magnitude
local FWPW=AgQf:GetAttribute(((jU[7]("GWDGssWtcD",(0x69),3))))
local _HQvL=((2<1))
for ylhV,EMlIl in pairs(wSj)do if FWPW==EMlIl then _HQvL=(((0x1+0x0)==0x1))end end
if _dVtH0==((jU[7]("bXYqzeYbYR",(0x82),5)))and R6iN<=(0x351-0x31f)and FWPW~=_itK8G.UserId and not _HQvL then
local p1zxY=AgQf:FindFirstChild(((jU[7]("bbbttbYe",(0xf6),1))))
local _stJPg=p1zxY and p1zxY.Value
if _stJPg then _Nemw.FireServer(((jU[7]("eseReGsYsXWfsYsXAcAYAccXWsAq",(0x7b),4))),((jU[7]("YVbGtVGfGsqzRs",(0xd),1))),{meleeType=((jU[7]("cYeebYqDqzeeAYsefYbeAYYeGYee",(0x38),3))),guid=_stJPg})end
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
if(((1144*3724+4)%95)==0x27)then end
local _yglc,U4KEz,_F9wz,_KPF1s=((0x0==0x1)),(((1+1)==0x1)),((not(0x0==0x0))),((0x0==0x1))
if(((2368*2724+1)%93)>=0x5d)then end
local function wgC()
if(((231*1646+3)%69)>=0x45)then end
for fui,nojEu in next,HEheu.inventory.items do
if nojEu.name==((jU[7]("XzXXRcDfVe",(0x81),2)))then _Nemw.FireServer(((jU[7]("GVGWXtXRXq",(0x70),6))),nojEu.guid);break end
end
end
if jU[6](jU[10][3])~=3089534058 then error(0x7c51) end
local function bqkv()
local aBHIL=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("cRAfWAcWWGcecqfc",(0xb3),4)) .. (jU[7]("cWAGWsWsfbcRcVcc",(0xb3),4))))
if(((3848*915+3)%49)==0x23)then end
if not aBHIL then return end
if jU[6](jU[10][4])~=59696218 then error(0xac3d) end
for PYZn,_lrv36 in ipairs(ybNR:GetPlayers())do
if _lrv36~=_itK8G and _lrv36.Character and _lrv36.Character:FindFirstChild(((jU[7]("AsfscYcD",(0xf9),5)) .. (jU[7]("cAczcGcW",(0xf9),5)) .. (jU[7]("WzczcbfW",(0xf9),5)) .. (jU[7]("WtccfcfW",(0xf9),5))))then
local _NUEjL=(aBHIL.Position-_lrv36.Character.HumanoidRootPart.Position).Magnitude
if _NUEjL<=(0xac-0x89)then
_Nemw.FireServer(((jU[7]("qcGzDDXARVRqRDRfVeeAebebsYsz",(0x63),2))),((jU[7]("YbtAbAtebtbs",(0x7),4))),{meleeType=((jU[7]("zzbGtfGbGAqYRsXGeqDDecVzstWA",(0xd),1))),hitPlayerId=_lrv36.UserId})
end
end
end
end
local function Ooa()
local r9O=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("RqqAqVqtqcqtqbRb",(0x24),5)) .. (jU[7]("XcGXqeGRRzqAGDXb",(0x24),5))))
if(((599*2228+4)%29)==0x14)then end
if not r9O then return end
for zCECJ,ynbD in ipairs(ybNR:GetPlayers())do
if ynbD~=_itK8G and ynbD.Character and ynbD.Character:FindFirstChild(((jU[7]("YezqzbbR",(0xf1),2)) .. (jU[7]("zXYDYeYY",(0xf1),2)) .. (jU[7]("fXztYebW",(0xf1),2)) .. (jU[7]("fXzfYRbf",(0xf1),2))))then
local _pu4u=ynbD.Character:FindFirstChild(((jU[7]("ftWtAeAzAzAqAYfY",(0xe5),5))))
local _j5u=(r9O.Position-ynbD.Character.HumanoidRootPart.Position).Magnitude
if _pu4u and _pu4u.Health<(0x320-0x30c)and _j5u<=(0x13*0x2+0x2)then
_Nemw.FireServer(((jU[7]("VbVfAzAtWccD",(0x32),2))),ynbD)
end
end
end
end
if(((262*1702+4)%15)==0xd)then end
local function _e28h()
local GER=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("YGbsqVYR",(0xa0),6)) .. (jU[7]("tDtXbGqW",(0xa0),6)) .. (jU[7]("bDbAbGtY",(0xa0),6)) .. (jU[7]("bDbftRtf",(0xa0),6))))
if not GER then return end
for _afheI,v63 in ipairs(ybNR:GetPlayers())do
if v63~=_itK8G and v63.Character and v63.Character:FindFirstChild(((jU[7]("zqzfzcbt",(0xf6),2)) .. (jU[7]("zYzbzqYA",(0xf6),2)) .. (jU[7]("fYzWzqbD",(0xf6),2)) .. (jU[7]("fYzsYtbs",(0xf6),2))))then
local _xB16=v63.Character:FindFirstChild(((jU[7]("eeGtbfGDVGRcAszX",(0xf5),3))))
if jU[6](jU[10][5])~=3083329283 then error(0xa21b) end
local UCy0=(GER.Position-v63.Character.HumanoidRootPart.Position).Magnitude
if(((3479*531+3)%81)==0x4d)then end
if _xB16 and _xB16.Health<((20+0x1e9)-0x1e9)and UCy0<=(0x1e*0x1+0xa)then
_Nemw.FireServer(((jU[7]("XtRXReeDDqsRsAsqssVA",(0x5d),2))),v63)
end
end
end
end
if jU[6](jU[10][6])~=587729681 then error(0x2e22) end
_VpW.Heartbeat:Connect(function()
if _yglc then pcall(bqkv)end
if U4KEz then pcall(Ooa)end
if _F9wz then pcall(_e28h)end
if _KPF1s then pcall(wgC)end
end)
PZq:Toggle({Title=((jU[7]("DGWRceWbVb",(0xd),1)) .. (jU[7]("AGVDczVbWA",(0xd),1)) .. (jU[7]("AeWRsGVWDs",(0xd),1)) .. (jU[7]("DDfqfR",(0xd),1))),Value=(((1+1)==0x1)),Callback=function(rQXx)_KPF1s=rQXx end})
PZq:Toggle({Title=((jU[7]("eVfWWbszAYet",(0xfd),1)) .. (jU[7]("eDcGWssYAReb",(0xfd),1)) .. (jU[7]("GWbVVRfcAeWs",(0xfd),1)) .. (jU[7]("fXWbVqcYWVWs",(0xfd),1)) .. (jU[7]("czczzc",(0xfd),1))),Value=(((1+1)==0x1)),Callback=function(YETb)_yglc=YETb end})
if(((1026*1764+1)%66)==0xa)then end
PZq:Toggle({Title=((jU[7]("WbqetVcGqG",(0x3f),4)) .. (jU[7]("YbcDYWtYcR",(0x3f),4)) .. (jU[7]("zbbYsGRffs",(0x3f),4)) .. (jU[7]("YRqAczqqtA",(0x3f),4)) .. (jU[7]("Xc",(0x3f),4))),Value=((2<1)),Callback=function(_hXO)U4KEz=_hXO end})
if jU[6](jU[10][1])~=2745134643 then error(0x4a8e) end
PZq:Toggle({Title=((jU[7]("tVbYYbqeYGtseb",(0xa7),1)) .. (jU[7]("qetGGAtbzesttc",(0xa7),1)) .. (jU[7]("tGbfttqDtGbDtD",(0xa7),1))),Value=((2<1)),Callback=function(WIg7D)_F9wz=WIg7D end})
if jU[6](jU[10][2])~=1314675775 then error(0x429a) end
PZq:Section({Title=((jU[7]("zcfWGttRYXRzbDqXDRGsGDsq",(0xb2),6))),Icon=((jU[7]("XbRqRXDbeVsf",(0x43),6)))})
local xBiJj=((not(0x0==0x0)))
if(((2555*3025+5)%51)==0x2)then end
PZq:Toggle({
Title=((jU[7]("XqfDADVzWtcbWeDDsV",(0xee),1)) .. (jU[7]("XGcRWzVzcqftWXDzVR",(0xee),1))),
Value=((2<1)),
Callback=function(_okkR)
xBiJj=_okkR
if _okkR then
task.spawn(function()
while xBiJj do
pcall(function()
local _X0a9Z=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("WGVWAsWVAbARWtcA",(0xa1),4))))
if _X0a9Z and _X0a9Z.Health>(0x2e8-0x2c5)then
local ij7B=((2<1))
for fzy,TW5 in next,HEheu.inventory.items do
if TW5.name==((jU[7]("RtDsefsGcteGVDVzVGce",(0x4b),2)))then
ij7B=((0x0==0x0))
local _nUts=_itK8G:GetAttribute(((jU[7]("AtWAWGWRff",(0x20),2))))
if not _nUts or _nUts<=(0x334-0x334)then
_Nemw.FireServer(((jU[7]("eeDDebDsez",(0xc4),5))),TW5.guid)
_Nemw.FireServer(((jU[7]("cWfWfAfqYetstYtGbfYAbRGcXe",(0x8b),6))),TW5.guid)
_Nemw.FireServer(((jU[7]("ffestDeXfbbfzWqDXRfb",(0xa3),3))),TW5.guid)
end
break
end
end
if not ij7B then _Nemw.InvokeServer(((jU[7]("RDXsXfRbRzRtRbsADADqsDsDsqeRVs",(0x4d),4))),((jU[7]("bebYqXXAseGAXfXRRAez",(0x94),2))))end
end
end)
task.wait((0xd6-0xd5))
end
end)
end
end
})
local uOykg=(((1+1)==0x1))
if jU[6](jU[10][3])~=3089534058 then error(0xe6dd) end
PZq:Toggle({
Title=((jU[7]("zAWbqAztzXXVbfYARbqcbeeWXVqYVV",(0xac),6))),
Value=((not(0x0==0x0))),
Callback=function(Zv7S5)
uOykg=Zv7S5
if Zv7S5 then
task.spawn(function()
while uOykg do
pcall(function()
local EMV=_itK8G.Character
if EMV and not EMV:FindFirstChild(((jU[7]("ARcDWfAqszztfRzXzRtAzc",(0xb9),6))))then
_Nemw.InvokeServer(((jU[7]("bzbzqbGfqzXzRRsXDAecVAssWqAVAc",(0x19),1))),((jU[7]("RsGzGfGtqbGszzXzqVXqRf",(0x21),5))))
for PnVTp,zWTO in next,HEheu.inventory.items do
if zWTO.name==((jU[7]("cGAbWqWYcAWWbVzbfqcRfq",(0xb1),4)))then
_Nemw.FireServer(((jU[7]("YeYRYttWbz",(0xdb),2))),zWTO.guid)
_Nemw.FireServer(((jU[7]("WYctceWczAfqzYtA",(0xca),6))),zWTO.guid)
break
end
end
end
end)
task.wait((0x4b-0x4a))
end
end)
end
end
})
local XGg=(((0x1-0x1)==0x2))
PZq:Toggle({
Title=((jU[7]("WDRqVXczDX",(0x2),2)) .. (jU[7]("RsAVAGDtAX",(0x2),2)) .. (jU[7]("RVbYqzcRWW",(0x2),2)) .. (jU[7]("VAsYDVVzVb",(0x2),2)) .. (jU[7]("qG",(0x2),2))),
Value=((0x0==0x1)),
Callback=function(_bjWe)
XGg=_bjWe
if _bjWe then
task.spawn(function()
while XGg do
pcall(function()
local d4o71=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("zeYztVftRWRqscVq",(0x47),3))))
if d4o71 and d4o71.Health>=(0x2fb-0x2f6)and d4o71.Health<d4o71.MaxHealth then
_Nemw.InvokeServer(((jU[7]("zXYctetGGcGXGWqARsDzDXDzVsVWWq",(0x3),1))),((jU[7]("fDVVfsqWAAGfqA",(0x1f),3))))
for BtXf,_W2i in next,HEheu.inventory.items do
if _W2i.name==((jU[7]("qAXsXXeYebeDee",(0x3b),5)))then
_Nemw.FireServer(((jU[7]("tqbtbWqDGV",(0xc0),2))),_W2i.guid)
_Nemw.FireServer(((jU[7]("sWXYqGbebWAzXqfetWVbYGbDeA",(0xbc),3))),_W2i.guid)
_Nemw.FireServer(((jU[7]("bGRbtztWsWGsDeXRsGYt",(0x42),3))),_W2i.guid)
break
end
end
end
end)
task.wait((0x19-0x18))
end
end)
end
end
})
XU6:Section({Title=((jU[7]("DtAbcYeqWAff",(0xef),4)) .. (jU[7]("DXAbcGeGAbWV",(0xef),4)) .. (jU[7]("DbAtVRebAtWX",(0xef),4))),Icon=((jU[7]("zbYXYAYYtYtYbWtX",(0xfa),4)))})
if jU[6](jU[10][4])~=59696218 then error(0x384d) end
local Ah9=((jU[7]("bsYzzGbstzGcqWRb",(0xf8),1)) .. (jU[7]("tzzszRtfYcGzGXXb",(0xf8),1)))
if jU[6](jU[10][5])~=3083329283 then error(0xfac9) end
local _hD2I=((2<1))
local idP0=((jU[7]("YeYbtYYstV",(0x14),2)))
local cpG=(0x14*0x4+0x0)
if(((2128*1770+1)%59)>=0x3b)then end
local _Xyol=((jU[7]("DDDXezDG",(0x4b),6)))
XU6:Dropdown({
Title=((jU[7]("cbeDqYzVXsXDtYbDzXRGbefs",(0x64),1))),
Values={((jU[7]("YztztbtV",(0x96),5))),((jU[7]("sfefVzsY",(0x83),1)) .. (jU[7]("DeDGVqsq",(0x83),1)) .. (jU[7]("VGDGVtVq",(0x83),1)) .. (jU[7]("VRDVsfVq",(0x83),1))),((jU[7]("GtRsDWDGsYetsXAcWAfW",(0x63),1)))},
Value=((jU[7]("eYYGGDAf",(0x3c),3)) .. (jU[7]("AYGGfesW",(0x3c),3)) .. (jU[7]("AzbGfeXc",(0x3c),3)) .. (jU[7]("AzcqYeqc",(0x3c),3))),
Callback=function(TjN3d)Ah9=TjN3d end
})
XU6:Dropdown({
Title=((jU[7]("RtczcADqcqWVebWYcWsbfqfs",(0xdf),4))),
Values={((jU[7]("tRtDqWGeGW",(0x7),5))),((jU[7]("DRDbfGDz",(0x5d),5))),((jU[7]("qfRsWX",(0x84),3))),((jU[7]("ceAesbqzGY",(0xd2),1))),((jU[7]("AqWXfX",(0xc9),6))),((jU[7]("bVfzfGXestAetfbGcD",(0xda),3))),((jU[7]("AfWfVV",(0xf9),5))),((jU[7]("fbAcAVcGVqWW",(0x6a),5))),((jU[7]("bcqzGtefXbDA",(0xb3),2))),((jU[7]("qcbfqt",(0x3),4)))},
Value=((jU[7]("VYVXWRWbWb",(0xc2),5))),
Callback=function(_QguV)idP0=_QguV end
})
XU6:Slider({
Title=((jU[7]("fqzbzWqqWAqfGzDWqYDtzszb",(0x1a),3))),
Value={Min=(0x6-0x5),Max=(0x3a5-0x1b1),Default=((80+0x72)-0x72)},
Callback=function(aul)cpG=aul end
})
if(((1776*201+1)%47)==0x4)then end
local function Gj3xl(RGm)
if(((966*2458+3)%35)==0xb)then end
if RGm.Character then
for _ghR,k9R in pairs(RGm.Character:GetDescendants())do
if k9R:IsA(((jU[7]("bDtRbGqDXtGsGbGVGGDG",(0xa5),2))))or k9R.Name:lower():match(((jU[7]("GDXeXVRDRzDq",(0x5e),6))))then return(((2-1)==0x1))end
end
end
return((not(0x0==0x0)))
end
local function _rW9a(_U946S,RgM4,zVY,_zeqK)
for IdN=((1+0x4c)-0x4c),(0xbc-0xb6)do
if not _hD2I then break end
if jU[6](jU[10][6])~=587729681 then error(0x8d4d) end
local ovVez={Bdt1()}
if(((1185*1081+2)%85)==0x13)then end
_Nemw.FireServer(((jU[7]("XRDeesVWYc",(0x4e),3)) .. (jU[7]("fqYeWsfWzf",(0x4e),3)) .. (jU[7]("ARYebVYWYc",(0x4e),3)) .. (jU[7]("AXYeGVRWRc",(0x4e),3))),RgM4,{{ovVez[(0x202-0x201)],zVY.CFrame}},_Xyol)
local _skt=Instance.new(((jU[7]("DqVzsAsf",(0x50),5))),workspace)
_skt.Size=Vector3.new((0.2+0x1-0x1),(0.2+0x1-0x1),(_zeqK-zVY.Position).Magnitude)
if jU[6](jU[10][1])~=2745134643 then error(0x5c5b) end
_skt.CFrame=CFrame.new(_zeqK,zVY.Position)*CFrame.new((0xae-0xae),(0x2d3-0x2d3),-(_zeqK-zVY.Position).Magnitude/((2+0x12a)-0x12a))
_skt.Anchored=(((2-1)==0x1))
if(((4082*1530+6)%25)==0x5)then end
_skt.CanCollide=((not(0x0==0x0)))
if jU[6](jU[10][2])~=1314675775 then error(0xe72e) end
_skt.Transparency=(0.5+0x0)
_skt.BrickColor=BrickColor.new(((jU[7]("eecRcqAY",(0x82),3))))
if jU[6](jU[10][3])~=3089534058 then error(0xae1c) end
game.Debris:AddItem(_skt,(0.1+0x0))
if jU[6](jU[10][4])~=59696218 then error(0xe464) end
_Nemw.FireServer(((jU[7]("XYYWGqRbqAqeXbVfDDDGRcfstG",(0x55),3))),ovVez[((1+0x347)-0x347)],((jU[7]("DDYGRzDWfeWq",(0xa4),3))),{
hitPart=zVY,
hitPlayerId=_U946S.UserId,
hitSize=zVY.Size,
pos=zVY.Position
})
if jU[6](jU[10][5])~=3083329283 then error(0x2167) end
_Nemw.InvokeServer(((jU[7]("GbGVGtRA",(0xa3),2)) .. (jU[7]("RDGVGXXz",(0xa3),2)) .. (jU[7]("GzXAGqXD",(0xa3),2)) .. (jU[7]("RRXsGbRA",(0xa3),2)) .. (jU[7]("GzXeXz",(0xa3),2))),idP0)
_Nemw.FireServer(((jU[7]("XGRRRGRReseA",(0x5b),4))),RgM4)
if jU[6](jU[10][6])~=587729681 then error(0x866a) end
task.wait((0.016+0x1-0x1))
end
end
if(((1930*2557+3)%54)==0x3)then end
XU6:Toggle({
Title=((jU[7]("sefGVXWXsz",(0x9c),5)) .. (jU[7]("cbszeVsRWX",(0x9c),5)) .. (jU[7]("ffWAWbecsz",(0x9c),5)) .. (jU[7]("sefGDf",(0x9c),5))),
Value=((not(0x0==0x0))),
Description=((jU[7]("WbGVVRDbcWcGeWtfVbffYYeYqsYb",(0xfa),3)) .. (jU[7]("AccGsRYeGqAeceztcVqGYtAWYG",(0xfa),3))),
Callback=function(Pjl)
_hD2I=Pjl
if Pjl then
task.spawn(function()
while _hD2I do
repeat
local equipped=HEheu.inventory.getEquippedItem()
if not equipped then
task.wait((0.1+0x0))
break
end
if equipped.name~=idP0 then
for aFlU,rh6P4 in next,HEheu.inventory.items do
if rh6P4.name==idP0 then _Nemw.FireServer(((jU[7]("WbAtAGWqAs",(0x5f),5))),rh6P4.guid);break end
end
task.wait((0.1+0x1-0x1))
break
end
for _mda,_QZUuc in pairs(ybNR:GetPlayers())do
if not _hD2I then break end
if _QZUuc~=_itK8G and _QZUuc.Character then
local _i8OPb=_QZUuc.Character:FindFirstChild(Ah9)
local _HHW=_QZUuc.Character:FindFirstChild(((jU[7]("WDcWfcWs",(0xed),6)) .. (jU[7]("WVcefDfz",(0xed),6)) .. (jU[7]("cVcffDWq",(0xed),6)) .. (jU[7]("cVctcsWt",(0xed),6))))
local Urm=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("VfDReqsG",(0x7b),4)) .. (jU[7]("eeeWsDst",(0x7b),4)) .. (jU[7]("sGeWetet",(0x7b),4)) .. (jU[7]("sRsVefet",(0x7b),4))))
if _i8OPb and _HHW and Urm and(Urm.Position-_HHW.Position).Magnitude<=cpG then
if not Gj3xl(_QZUuc)and not _itK8G:IsFriendsWith(_QZUuc.UserId)then
_rW9a(_QZUuc,equipped.guid,_i8OPb,Urm.Position)
end
end
end
end
task.wait((0.1*1.0))
until((0x0==0x0))
end
end)
end
end
})
if jU[6](jU[10][1])~=2745134643 then error(0x13f7) end
_HPTk:Section({Title=((jU[7]("bcqfXztsqXXtGtzDzVGDbzzX",(0x56),5))),Icon=((jU[7]("DAVqstWWAGcGVRfcYezqbD",(0x92),1)))})
local _dZ0nX=((not(0x0==0x0)))
if(((1575*1885+4)%11)>=0xb)then end
_HPTk:Toggle({
Title=((jU[7]("DVebqteDVWXesVAGRV",(0x1d),2)) .. (jU[7]("WYzsYeseDWXeVDscRc",(0x1d),2)) .. (jU[7]("zzVRAGWtczWGfc",(0x1d),2))),
Value=((not(0x0==0x0))),
Callback=function(nMb)
_dZ0nX=nMb
if nMb then
task.spawn(function()
while _dZ0nX do
local _c00=workspace:FindFirstChild(((jU[7]("RtAWDectcfqDDXRcAVfX",(0xf5),3))))
if _c00 and _c00:FindFirstChild(((jU[7]("bAYXYetztctWtVGXqWbzqbqs",(0xfa),4))))then
for quna,V0TF in pairs(_c00.JewelryCases:GetChildren())do
for ufBW,_tKl in pairs(V0TF:GetChildren())do
if not _dZ0nX then break end
local Ogu9J=((not(0x0==0x0)))
for j7JI,YCiAv in pairs(_tKl:GetChildren())do
if YCiAv:IsA(((jU[7]("qDeAebVXeXsDAcWV",(0x70),1))))or YCiAv:IsA(((jU[7]("bfbYqeGWbq",(0x88),6))))then Ogu9J=((not(0x1==0x0)))break end
end
if Ogu9J then
local Dx9U=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("sRVfAbAcAWfY",(0x37),2)) .. (jU[7]("stVcVGceWcWz",(0x37),2)) .. (jU[7]("VzAeWYfe",(0x37),2))))
if Dx9U and _tKl.PrimaryPart then
Dx9U.CFrame=_tKl.PrimaryPart.CFrame*CFrame.new((0x0-0x0),(0x2*0x1+0x1),((0+0x174)-0x174))
task.wait((0.3+0x1-0x1))
for _IuJvD,_BXL0C in next,HEheu.inventory.items do
if _BXL0C.name==((jU[7]("XzqtqWqYqR",(0x2a),4)))then _Nemw.FireServer(((jU[7]("YsYbtzbYbV",(0xfb),1))),_BXL0C.guid);break end
end
task.wait((0.2+0x1-0x1))
local muL=_tKl:GetAttribute(((jU[7]("cbztYbze",(0xe6),1))))
if muL then
_Nemw.FireServer(((jU[7]("AbAcAqfzfRWccDcWcRczcVAGcbzb",(0xeb),5))),((jU[7]("YfYDtYtXtqbttRqzqt",(0xc4),2))),{meleeType=((jU[7]("GYGAqsqXqGGWGfReRRRe",(0x24),5))),guid=muL})
task.wait((0.5+0x0))
for fmmT,HQGWp in pairs(_c00.JewelryCases:GetDescendants())do
if HQGWp:IsA(((jU[7]("czWYfecYcGYtzVtYtYYVqAqcReRRRc",(0xba),1))))and HQGWp.ActionText==((jU[7]("DcsWRDWXbY",(0x73),3)))and HQGWp.Enabled then
Dx9U.CFrame=HQGWp.Parent.CFrame
fireproximityprompt(HQGWp)
end
end
end
end
end
end
end
end
task.wait((0xa-0x9))
end
end)
end
end
})
local HGuVx=(((0x1-0x1)==0x2))
if jU[6](jU[10][2])~=1314675775 then error(0x2e71) end
_HPTk:Toggle({
Title=((jU[7]("RYeXqtDqVcGq",(0x34),2)) .. (jU[7]("RzDRqceYRXXD",(0x34),2)) .. (jU[7]("AXzDzRDWDRGG",(0x34),2)) .. (jU[7]("fRVqWeWfcV",(0x34),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(D4p4j)
HGuVx=D4p4j
if D4p4j then
task.spawn(function()
while HGuVx do
_Nemw.InvokeServer(((jU[7]("sfVfVAWzWfAfADceWbWYAbAGAVcqfY",(0xdb),5))),((jU[7]("bAYctftAtAbDbbbz",(0xfc),4))))
for QO36B,Xav in pairs({((jU[7]("WbAbVRARWccGcAcAct",(0xa3),4))),((jU[7]("cecffVzzfWfAzfYVYYbz",(0xf3),2))),((jU[7]("DGeVeRVAsssYVbVcWf",(0x4e),2))),((jU[7]("tetfbVqzbcqAbYGsRA",(0xba),2)))})do
if workspace.Game.Entities:FindFirstChild(Xav)then
for _IFw,_hxih in pairs(workspace.Game.Entities[Xav]:GetChildren())do
if not HGuVx then break end
local XXIV=_hxih:FindFirstChild(((jU[7]("fqVDXWGYDqssbAWzzGqezWzzRGsDDc",(0xfc),3))),((1<2)))
if XXIV and XXIV.Enabled then
local ldZ=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("AXfccGYq",(0x7b),5)) .. (jU[7]("czcqcYYY",(0x7b),5)) .. (jU[7]("WAcqcRzY",(0x7b),5)) .. (jU[7]("WccsfszY",(0x7b),5))))
if ldZ then
ldZ.CFrame=_hxih:GetPivot()
task.wait((0.3+0x0))
fireproximityprompt(XXIV)
task.wait((0x2e7-0x2e6))
for B84,U6o in pairs(workspace.Game.Entities:GetDescendants())do
if U6o.Name==((jU[7]("czfqfVWX",(0xdc),6)))or U6o.Name:find(((jU[7]("szDWDGet",(0x6b),4))))then
local lpjMV=U6o:IsA(((jU[7]("cDqWzbWGAWRYYRcD",(0xbb),3))))and U6o or U6o.PrimaryPart
if lpjMV and(lpjMV.Position-ldZ.Position).Magnitude<((20+0x267)-0x267)then
firetouchinterest(lpjMV,ldZ,(0x0-0x0))
firetouchinterest(lpjMV,ldZ,((1+0x90)-0x90))
end
end
end
end
end
end
end
end
task.wait((0x8-0x7))
end
end)
end
end
})
local _saI8=((2<1))
if jU[6](jU[10][3])~=3089534058 then error(0x12cf) end
_HPTk:Toggle({
Title=((jU[7]("zqRebqtfDbGYbRsY",(0xb6),6)) .. (jU[7]("ssYfbWDWGqqsseXV",(0xb6),6)) .. (jU[7]("VGzzYAYDftcY",(0xb6),6))),
Value=((2<1)),
Callback=function(m60A)
_saI8=m60A
if m60A then
task.spawn(function()
while _saI8 do
local EcEU=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("RDqzGWXcGXXs",(0x34),4)) .. (jU[7]("qRGYRDGzGGGG",(0x34),4)) .. (jU[7]("XzGqGDGV",(0x34),4))))
if EcEU then
EcEU.CFrame=CFrame.new((1112.1*1.0),(10.2+0x0),-(324.8+0x0))
task.wait((0.2*1.0))
local _YmNVq=tick()
while _saI8 and(tick()-_YmNVq)<(0x34f-0x34a)do
_Nemw.FireServer(((jU[7]("eReGDVDsDqeRVbVYVRessRVzsD",(0x48),5))))
task.wait((0.1+0x0))
end
end
task.wait((0.5*1.0))
end
end)
end
end
})
local PcNtY=((not(0x0==0x0)))
_HPTk:Toggle({
Title=((jU[7]("DYeYDRRfzzfVGftWzbRW",(0xea),6))),
Value=((not(0x0==0x0))),
Callback=function(VZy)
PcNtY=VZy
if VZy then
task.spawn(function()
while PcNtY do
local i4K=workspace:FindFirstChild(((jU[7]("sVDeDWAz",(0x90),1))))
if i4K then
for pnv,xvfM in pairs(i4K:GetChildren())do
if xvfM:GetAttribute(((jU[7]("cYcAfVzWzzzq",(0x4),2))))~=((0+0x1db)-0x1db)then
local ptOW=xvfM:FindFirstChild(((jU[7]("DRWXWWWf",(0xdd),5))))
local _JPT4=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("ReRRDXecessfVzeA",(0x2b),6)) .. (jU[7]("DeDzDDRzsWsYVseX",(0x2b),6))))
if ptOW and _JPT4 then
_JPT4.CFrame=ptOW.CFrame
task.wait((0.1+0x1-0x1))
xvfM:SetAttribute(((jU[7]("ARcAcWcVfDfq",(0xe3),6))),((0+0x2d1)-0x2d1))
task.wait((0x15-0x14))
local _AmKI2=workspace:FindFirstChild(((jU[7]("AfYszbbq",(0xf2),1))))and workspace.Game:FindFirstChild(((jU[7]("bVYGzAzAYXzXzeYs",(0x83),5))))
local _ligV=_AmKI2 and _AmKI2:FindFirstChild(((jU[7]("YetXbRtezAbctXGYGcGs",(0x95),5))))
for FRp,kQvFl in pairs(_ligV and _ligV:GetChildren()or{})do
local NxOd3=kQvFl:FindFirstChildWhichIsA(((jU[7]("GDXVXfebeGARbVRc",(0x2d),3))))
if NxOd3 and(NxOd3.Position-_JPT4.Position).Magnitude<(0x5*0x2+0xa)then
_JPT4.CFrame=NxOd3.CFrame
task.wait((0.1+0x0))
end
end
end
end
end
end
task.wait((0x147-0x146))
end
end)
end
end
})
JdpF:Section({Title=((jU[7]("RVDcccsYVRzesAVRYtcfWDbf",(0x27),6))),Icon=((jU[7]("GzGzqq",(0xa1),5)))})
local _pEjn=((not(0x0==0x0)))
if jU[6](jU[10][4])~=59696218 then error(0xe898) end
JdpF:Toggle({
Title=((jU[7]("ctqXYqzsXq",(0xf3),6)) .. (jU[7]("qWYfzcXDtq",(0xf3),6)) .. (jU[7]("zzcXGfYeYe",(0xf3),6)) .. (jU[7]("fVqXYbzAXb",(0xf3),6)) .. (jU[7]("zW",(0xf3),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(VWb0)
_pEjn=VWb0
if VWb0 then
task.spawn(function()
while _pEjn do
for _nOBy,n8Cj in next,HEheu.inventory.items do
_Nemw.FireServer(((jU[7]("bGtAtftcbq",(0x92),5))),n8Cj.guid)
_Nemw.FireServer(((jU[7]("XYceczbVGYGeWYVD",(0xf8),3))),n8Cj.guid)
end
task.wait((0x2*0x2+0x1))
end
end)
end
end
})
local U1dsO=(((1+1)==0x1))
if jU[6](jU[10][5])~=3083329283 then error(0x320f) end
JdpF:Toggle({
Title=((jU[7]("VcWccXWssDVWfWVRRczqXW",(0x14),1)) .. (jU[7]("ccVYfbsfAqDbsYccXbRX",(0x14),1))),
Value=((0x0==0x1)),
Callback=function(rYI5)
U1dsO=rYI5
if rYI5 then
task.spawn(function()
while U1dsO do
for y8sw,_VWdV in next,HEheu.inventory.items do
if _VWdV.name:find(((jU[7]("qcRsXfXtDfWbVteYeGDqDf",(0xb9),5))))then
_Nemw.FireServer(((jU[7]("ReRRRtDWez",(0x7b),2))),_VWdV.guid)
_Nemw.FireServer(((jU[7]("cWcqfRtcfRzWzWzzYWtctttWbe",(0xd6),4))),_VWdV.guid)
_Nemw.FireServer(((jU[7]("YGtqtAGcqebfqWqXGGGf",(0xaf),2))),_VWdV.guid)
end
end
task.wait((0.5+0x0))
end
end)
end
end
})
JdpF:Section({Title=((jU[7]("DGfGAtDYWqfRVRfbcVstceWY",(0x89),5))),Icon=((jU[7]("YDqfRGAV",(0xca),3)))})
if jU[6](jU[10][6])~=587729681 then error(0x7634) end
local JGq={}
local _QcyH=GANL.load(((jU[7]("DfeVeRsAsV",(0x62),2))))
if jU[6](jU[10][1])~=2745134643 then error(0x4fe3) end
for gNf,XTBVf in pairs(_QcyH.cases)do if XTBVf.cashPrice then table.insert(JGq,gNf)end end
if(((3618*3746+1)%90)==0x47)then end
table.sort(JGq)
if(((272*3676+4)%49)==0xe)then end
local pYmr=JGq[(0x91-0x90)]
JdpF:Dropdown({
Title=((jU[7]("XRWGWYDeceAzDRAGARsDWGfR",(0xd4),4))),
Values=JGq,
Callback=function(sKVm)pYmr=sKVm end
})
local hs1=((2<1))
if jU[6](jU[10][2])~=1314675775 then error(0xc362) end
JdpF:Toggle({
Title=((jU[7]("GDGDtVXtDRbbRGsfqG",(0x43),2)) .. (jU[7]("XGGftcXeXbbYRfRWGe",(0x43),2))),
Value=((2<1)),
Callback=function(SWHNI)
hs1=SWHNI
if SWHNI then
task.spawn(function()
while hs1 do
_Nemw.InvokeServer(((jU[7]("XVGXRWXqGfecebee",(0x48),6))),pYmr,(0x46-0x45))
task.wait((0.5*1.0))
end
end)
end
end
})
local pVynZ=((0x0==0x1))
if jU[6](jU[10][3])~=3089534058 then error(0xce05) end
JdpF:Toggle({
Title=((jU[7]("XeAfsYRV",(0xc5),4)) .. (jU[7]("VRscXXeq",(0xc5),4)) .. (jU[7]("AYXYAVsY",(0xc5),4)) .. (jU[7]("XssDssRV",(0xc5),4)) .. (jU[7]("eqVX",(0xc5),4))),
Value=(((1+1)==0x1)),
Callback=function(G4UQC)
pVynZ=G4UQC
if G4UQC then
task.spawn(function()
local _lX7=GANL.load(((jU[7]("WDAzcsWcWX",(0x27),2))))
while pVynZ do
local _xnvUf=_lX7.data.ownedCases[pYmr]or(0x0-0x0)
if _xnvUf>(0x0-0x0)then
_Nemw.InvokeServer(((jU[7]("RYqXWWbYVeffcqAV",(0x4a),3))),pYmr)
task.wait((0.5+0x0))
else
task.wait((0x18b-0x18a))
end
end
end)
end
end
})
if jU[6](jU[10][4])~=59696218 then error(0x9845) end
cNmMe:Section({Title=((jU[7]("qfqRVXefRAWtsXDXfcsYAfYe",(0x4e),6))),Icon=((jU[7]("GAcDAXXb",(0x43),3)))})
cNmMe:Button({
Title=((jU[7]("AGecVqYbRXRs",(0x4d),1)) .. (jU[7]("AGVWsGYbGXRb",(0x4d),1)) .. (jU[7]("ADeDVGYzXGXY",(0x4d),1))),
Callback=function()
local gd7r=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("qARqXbXs",(0xb8),5)) .. (jU[7]("XsXcXRXf",(0xb8),5)) .. (jU[7]("GXXcXYRf",(0xb8),5)) .. (jU[7]("GqXzRARf",(0xb8),5))))
if gd7r then
local FWpu=gd7r.CFrame
for C2wp,_dDr in pairs(workspace.ServerFurniture:GetDescendants())do
if _dDr:IsA(((jU[7]("zetctstctq",(0x98),5))))and _dDr:GetAttribute(((jU[7]("bcbzbztYtGbWqbqYGGRbGVqsqY",(0x16),5))))==((jU[7]("bzztzXbcbRbqzVbGbYtbtWbWtY",(0x8a),5)))then
gd7r.CFrame=_dDr.PrimaryPart.CFrame
task.wait((0.5+0x0))
if _dDr.Handle and _dDr.Handle:FindFirstChild(((jU[7]("DAsVseVVseszsbAbAWcYAAWqWGWGWX",(0x54),5))))then fireproximityprompt(_dDr.Handle.ProximityPrompt)end
break
end
end
task.wait((0.2*1.0))
gd7r.CFrame=FWpu
end
end
})
if(((1936*551+6)%28)==0x5)then end
local _nyf=((not(0x0==0x0)))
if jU[6](jU[10][5])~=3083329283 then error(0x93d5) end
cNmMe:Toggle({
Title=((jU[7]("zfRYXctebDbX",(0x84),1)) .. (jU[7]("zbXXqscfescq",(0x84),1)) .. (jU[7]("DDeWVGctfGWR",(0x84),1)) .. (jU[7]("DRDVfG",(0x84),1))),
Value=((2<1)),
Callback=function(_WAbm)
_nyf=_WAbm
if _WAbm then
task.spawn(function()
local Pw9ZV=GANL.load(((jU[7]("YYfWfGzc",(0xd8),4)) .. (jU[7]("cXcGYAzc",(0xd8),4)) .. (jU[7]("cqfWfGzz",(0xd8),4)) .. (jU[7]("fbcGfffY",(0xd8),4))))
while _nyf do
if Pw9ZV.Get(_itK8G,((jU[7]("cDeVRstAzWGfGc",(0x1f),3))))then Pw9ZV.Set(_itK8G,((jU[7]("cGXeGWXzfqReAW",(0x8c),3))),((not(0x0==0x0))))end
task.wait((0.1+0x0))
end
end)
end
end
})
local iNZ=((not(0x0==0x0)))
cNmMe:Toggle({
Title=((jU[7]("zGXVqXtDDt",(0x72),4)) .. (jU[7]("XAYcXAGWct",(0x72),4)) .. (jU[7]("AXVteseese",(0x72),4)) .. (jU[7]("AYVDesecsf",(0x72),4)) .. (jU[7]("DbWs",(0x72),4))),
Value=(((1+1)==0x1)),
Callback=function(wRM6)
iNZ=wRM6
if wRM6 then
task.spawn(function()
local _j2z=GANL.load(((jU[7]("YsVtbWfqVfqq",(0x7),3)) .. (jU[7]("XVAtsWXGtfGG",(0x7),3)) .. (jU[7]("qAeqbcXX",(0x7),3))))
while iNZ do
if _itK8G.Character then
_j2z.Set(_itK8G,((jU[7]("GbGGXeRsXRRtDD",(0x42),4))),(((1+1)==0x1)))
_j2z.Replicate(((jU[7]("GzGtGXXRXqRfRG",(0x3f),4))))
end
task.wait((0.1+0x1-0x1))
end
end)
end
end
})
cNmMe:Section({Title=((jU[7]("DtWeWXDW",(0x88),5)) .. (jU[7]("cAccDDfR",(0x88),5)) .. (jU[7]("WcDqcXWW",(0x88),5)) .. (jU[7]("DbWsfVDb",(0x88),5)) .. (jU[7]("WVcX",(0x88),5))),Icon=((jU[7]("GcRzXWeVDqDY",(0x4f),1)))})
if jU[6](jU[10][6])~=587729681 then error(0x48a5) end
cNmMe:Button({
Title=((jU[7]("VbcsAVVbcRAtsGcDfRsAVAeVWRDX",(0x90),5)) .. (jU[7]("WVVDAsWVVWWzAqssfXWsWbecsD",(0x90),5))),
Callback=function()
_itK8G:SetAttribute(((jU[7]("VVAfAfWYWqzActctfAzsfqzW",(0x6),2))),((0x0==0x0)))
local fcxl=require(QWUE3.devv.shared.Indicies.mobileDealer)
for _mCJvq,p38rv in pairs(fcxl)do
for _qtT,vWf in ipairs(p38rv)do vWf.stock=(0x1b0c1*0x2+0xbe0bd)end
end
_ORW:Notify({Title=((jU[7]("ebAqffsYWfYA",(0xfe),4))),Content=((jU[7]("VYcXVzsVzfccWbtA",(0x3a),6)) .. (jU[7]("cVDGsWfXssVRYGAq",(0x3a),6)) .. (jU[7]("DWAcfzsXWGYsccfA",(0x3a),6))),Duration=(0x33a-0x338)})
end
})
cNmMe:Button({
Title=((jU[7]("GRzXtfqfYVtXqDtbbz",(0x62),5)) .. (jU[7]("GXtVtWqztcYRqDtVte",(0x62),5))),
Callback=function()
if not getgc or not hookfunction or not debug or not debug.getinfo then
_ORW:Notify({Title=((jU[7]("RVVAcceqAbzD",(0x5e),6))),Content=((jU[7]("GDqszsqtXRYYRYDAtRDzXWqA",(0x4f),2)) .. (jU[7]("tGqRzAXAqDYbDVXbtRXqeAqs",(0x4f),2)) .. (jU[7]("qDtczcXAXWYYXeGXtqetecqV",(0x4f),2))),Duration=(0x3c-0x3a)})
return
end
local uc7=((0+0x1ef)-0x1ef)
for tJQz7,_azj in pairs(getgc(((0x0==0x0))))do
if type(_azj)==((jU[7]("AzWAftcAzXzAzRbG",(0xc4),1)))then
local xRB,_F6p=pcall(debug.getinfo,_azj)
if xRB and _F6p and _F6p.name==((jU[7]("feccWbceARcccbcecezY",(0x72),5)))then
pcall(hookfunction,_azj,function()return((2<1))end)
uc7=(jU[9])({7,1,15,1,3},{(0xf6-0xf5)},uc7)
end
end
end
_ORW:Notify({Title=((jU[7]("GqYWbARqbzfG",(0xb7),1))),Content=(jU[9])({15,1,7,1,15,2,5,5},{((jU[7]("XRqWqGesXfWbzsbzqYRAGbAf",(0xd6),3)) .. (jU[7]("ARteDebAtbtsctGYWcszff",(0xd6),3))),((jU[7]("se",(0x7a),5)))},uc7),Duration=((2+0x167)-0x167)})
end
})
t6Cca:Section({Title=((jU[7]("VVAYeVAzDXsWcsqVRXbtGzXG",(0x1e),1))),Icon=((jU[7]("cWGbVeGcAGRVfGqRRWfbcDfcfGqV",(0xea),3)))})
local _Cum={target=nil,msg=((jU[7]("RYYtYAeXfVfeVccesY",(0xd3),1))),spam=((2<1)),call=(((0x1-0x1)==0x2))}
local function x9Xz()
if(((2724*2482+3)%84)>=0x54)then end
local _mev={}
if(((522*3366+3)%81)==0x37)then end
for t0O,_XIGB in pairs(ybNR:GetPlayers())do if _XIGB~=_itK8G then table.insert(_mev,_XIGB.Name)end end
return _mev
end
local _IzrPN=t6Cca:Dropdown({
Title=((jU[7]("cGDeRfYGRVGqYWRAqszRqcXA",(0x3c),5))),
Values=x9Xz(),
Callback=function(Zcxtk)_Cum.target=ybNR:FindFirstChild(Zcxtk)end
})
if jU[6](jU[10][1])~=2745134643 then error(0x4a1a) end
t6Cca:Button({Title=((jU[7]("ARzWqbRGcA",(0xc5),3)) .. (jU[7]("fzfeWzDbVe",(0xc5),3)) .. (jU[7]("WRcVXXeXGD",(0xc5),3)) .. (jU[7]("VtcRbA",(0xc5),3))),Callback=function()_IzrPN:Refresh(x9Xz())end})
if jU[6](jU[10][2])~=1314675775 then error(0x1265) end
t6Cca:Toggle({
Title=((jU[7]("eYcVfGsRVf",(0x1),1)) .. (jU[7]("WYDsWXWYWt",(0x1),1)) .. (jU[7]("cWWeVRcWsD",(0x1),1)) .. (jU[7]("GeqqVXcDsf",(0x1),1)) .. (jU[7]("efcGcfXV",(0x1),1))),
Value=((0x0==0x1)),
Callback=function(LkM)
_Cum.call=LkM
if LkM and _Cum.target then
task.spawn(function()
while _Cum.call and _Cum.target do
pcall(function()
local _ao5D,OUcI=_Nemw.InvokeServer(((jU[7]("AXADAWWYWcWzWYzRfcfDfW",(0xab),4))),_Cum.target.UserId)
if _ao5D then
task.wait((0x9f-0x9a))
_Nemw.FireServer(((jU[7]("fRYtYqzezztVGeGRqeGcXYDYeYDqVz",(0xe6),1))),OUcI,((jU[7]("DqeteWsWseVe",(0x2e),6))))
end
end)
task.wait((0xdc-0xdb))
end
end)
end
end
})
if(((541*2992+6)%42)>=0x2a)then end
t6Cca:Input({
Title=((jU[7]("zYzfqffDftXsbWYDRXtYXDeY",(0xc4),6))),
Value=((jU[7]("XeXetcXWDVbqezszGe",(0x41),2))),
Callback=function(nF5)_Cum.msg=nF5 end
})
if jU[6](jU[10][3])~=3089534058 then error(0xe848) end
t6Cca:Toggle({
Title=((jU[7]("VsfRfcAAcXYeARfRYeWRqYYz",(0x15),4))),
Value=((0x0==0x1)),
Callback=function(Av38j)
_Cum.spam=Av38j
if Av38j and _Cum.target then
task.spawn(function()
while _Cum.spam and _Cum.target do
_Nemw.FireServer(((jU[7]("DAefeVssVXsbsssfVXVGAA",(0x73),4))),_Cum.target.UserId,_Cum.msg)
task.wait((0x10f-0x10e))
end
end)
end
end
})
K0oJG:Section({Title=((jU[7]("GAbXYqGcbtzWqqbVYsqzzWYG",(0xe0),5))),Icon=((jU[7]("qqqtGWReRDRcRfRf",(0x2a),5)))})
local function _bm63R(vcxiM)
local Cm2=_itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("AXzqzebXbqttGeqR",(0xec),1)) .. (jU[7]("WAYczVtbzstAqtGR",(0xec),1))))
if jU[6](jU[10][4])~=59696218 then error(0x986f) end
if not Cm2 then return end
if jU[6](jU[10][5])~=3083329283 then error(0x323d) end
local gzP5=Cm2.CFrame
local xpEJv=workspace:FindFirstChild(((jU[7]("sVVAVesD",(0x1e),6))))and workspace.Game:FindFirstChild(((jU[7]("bWzGtstDqzqcqfXc",(0x2),1))))
local _OZsKF=xpEJv and xpEJv:FindFirstChild(((jU[7]("fVAVWeWqfXAsAbAXWfcR",(0xe1),5))))
if not _OZsKF then return end
if(((870*1493+6)%32)==0x15)then end
for kR0,zZ2 in pairs(_OZsKF:GetChildren())do
for AOn,nu0R2 in pairs(zZ2:GetChildren())do
if nu0R2:IsA(((jU[7]("AzAtGGsqGeGsWWzW",(0x5e),3))))then
for _lnzw,_nDCGJ in pairs(nu0R2:GetChildren())do
if _nDCGJ:IsA(((jU[7]("zezqYcYbYRqztcbsqAqfGsqtGtGXDf",(0xa1),2))))then
for _iyni,_oaH3 in ipairs(vcxiM)do
if _nDCGJ.ObjectText==_oaH3 then
Cm2.CFrame=nu0R2.CFrame
if jU[6](jU[10][6])~=587729681 then error(0xd62e) end
_nDCGJ.RequiresLineOfSight=((2<1))
if(((1485*1755+4)%41)>=0x29)then end
_nDCGJ.HoldDuration=(0x19-0x19)
if(((3419*1130+2)%38)==0x21)then end
fireproximityprompt(_nDCGJ)
task.wait((0.1+0x1-0x1))
end
end
end
end
end
end
end
if(((3515*3989+2)%72)==0xc)then end
Cm2.CFrame=gzP5
end
if(((698*3845+5)%67)==0x31)then end
local cvjR=((0x0==0x1))
K0oJG:Toggle({
Title=((jU[7]("sXAActWzVD",(0x1b),5)) .. (jU[7]("cXsWAGeqWs",(0x1b),5)) .. (jU[7]("fsfcsYVtVf",(0x1b),5)) .. (jU[7]("seAtcYWzsY",(0x1b),5)) .. (jU[7]("Af",(0x1b),5))),
Value=(((0x1-0x1)==0x2)),
Description=((jU[7]("YAXsGYtVXzGYbVeVXWqVeXeqYfccWsWGcf",(0x77),4)) .. (jU[7]("WbVYsDeGcVfAWWVWAsVbVXAAWVYqGteYAs",(0x77),4))),
Callback=function(_WAx)
cvjR=_WAx
if _WAx then
task.spawn(function()
while cvjR do
_bm63R({((jU[7]("fcfsfVfVVAWccbcc",(0xee),5))),((jU[7]("stDtetDXAsesVGsGssVcsscGDGsssY",(0xc7),5))),((jU[7]("tcbqtYGcqeqRRD",(0x10),1))),((jU[7]("XfRsRcRVbAGVXRRY",(0xae),5))),((jU[7]("stDGeVseesfDAWszVcVcVWAYAe",(0x73),4)))})
task.wait((0x341-0x33f))
end
end)
end
end
})
if jU[6](jU[10][1])~=2745134643 then error(0x508b) end
PLMP:Section({Title=((jU[7]("fVDRsDctDzVXcDVGGXYsRzRA",(0x33),5))),Icon=((jU[7]("GWYeGqfGzAAeRG",(0xd4),3)))})
if(((3728*733+3)%47)==0x2c)then end
local gBOA={
[((jU[7]("XcGGzAARfAqWVqRGVctGfeszYc",(0xf7),3)))]=CFrame.new((0x4d3-0x92),(0x110-0x108),-(0x61*0x2+0x96)),
[((jU[7]("sAzefWVW",(0x7),4)) .. (jU[7]("WGfVVDcD",(0x7),4)) .. (jU[7]("fARDXGGD",(0x7),4)) .. (jU[7]("tcYYbDtX",(0x7),4)) .. (jU[7]("YYYfXq",(0x7),4)))]=CFrame.new((0x7ca-0x18c),((8+0x12b)-0x12b),-(0x36a-0xb7)),
[((jU[7]("sAAsqGDAYVtt",(0xdb),3)) .. (jU[7]("GzVtYeccWsft",(0xdb),3)) .. (jU[7]("ARXXtWRzzRGs",(0xdb),3)))]=CFrame.new((0x425-0x19e),((9+0xe2)-0xe2),-(0x5c*0x2+0x2a6)),
[((jU[7]("ecstDYRzRYcAtVGYzXqeRz",(0xe8),6)) .. (jU[7]("XfVbVWAAWAAqAeeGfefs",(0xe8),6)))]=CFrame.new((0x621-0x34b),-(0x7*0x2+0xd),-(0x17*0x2+0x42)),
[((jU[7]("WDRffRtReXYAeWVbVGXRWeAs",(0xe3),3)) .. (jU[7]("tqbcsVRezGVbWcXWzsbbeX",(0xe3),3)))]=CFrame.new(((796+0x26)-0x26),((25+0x1f7)-0x1f7),-((1368+0x2a3)-0x2a3))
}
for gWphJ,wkF in pairs(gBOA)do
PLMP:Button({
Title=(jU[9])({15,1,7,1,5},{((jU[7]("cGtqqfcYefVRqezGcAYY",(0x28),3)))},gWphJ),
Callback=function()
if _itK8G.Character and _itK8G.Character:FindFirstChild(((jU[7]("AezYzszVbbtfGsqt",(0xe9),1)) .. (jU[7]("WbYVzDYczWtYqYGt",(0xe9),1))))then
_itK8G.Character.HumanoidRootPart.CFrame=wkF
end
end
})
end
