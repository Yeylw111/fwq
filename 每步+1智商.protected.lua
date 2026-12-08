--[[ This file is protected by ylw ]]
local LZ={}
LZ[1],LZ[2],LZ[3]=string.byte,string.char,table.concat
LZ[4]=(function()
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
LZ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+LZ[1](s,i))%0x100000000 end
return h%0x100000000
end
LZ[5]={}
do local t="fzYXWeVqbGsctADR" for i=1,#t do LZ[5][LZ[1](t,i)]=i-1 end end
LZ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=LZ[2](LZ[4](LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=LZ[2]((LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=LZ[4](LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)],(k*j)%256) o[j]=LZ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=LZ[2]((LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=LZ[2](LZ[4](LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=LZ[5][LZ[1](s,i*2-1)]*16+LZ[5][LZ[1](s,i*2)] o[j]=LZ[2]((255-((e-(k+j*9)%256))%256)) end
end
return LZ[3](o)
end
LZ[8]={((LZ[7]("DbRGDDAqtqRcDzRWGsGWqeYzqcWfWYYcYeXR",(0x73),1)) .. (LZ[7]("ReRDRRAeAqsDsfsRbAGcqVYzqRWVecVtfGXb",(0x73),1)) .. (LZ[7]("RGDzDAGVbeRfDzRVtqbqVqVGVRfVeDYVXzXG",(0x73),1)) .. (LZ[7]("RXsYRqtVAAsRDzcVbGGtVtYzVbezWY",(0x73),1))),((LZ[7]("VWVqGqWbXtXqWq",(0x8b),6))),((LZ[7]("WVWeetWD",(0x98),5))),((LZ[7]("RWAsGftWsVsf",(0x89),1))),((LZ[7]("RzAXDqDYceGWse",(0x61),3))),((LZ[7]("VqVVVzVbVbYWfDfcWfWXeGebWVeWzqeRefYRVszzYDXqXAYXVVVcVtWRfGfRfbfXWfffzWfReWftDWDYRWseDe",(0x6),5)) .. (LZ[7]("VsqXqzVcXWqXWfWAWGfeWWeAeYezetVXecYAXYYVYqYzXfXffbVcVseGeeeVeteeeqWVWfWcWGWqsRRWDGDA",(0x6),5))),((LZ[7]("WbqbeWeb",(0xff),1))),((LZ[7]("ssWeWseYWzYRYVXR",(0xf2),1))),((LZ[7]("XXzbfYzRYDRWRzDGDYDG",(0xb7),5))),((LZ[7]("fzYbYGfGDGRztctsAYcA",(0x47),1))),((LZ[7]("sAssssGAGGGXqGGcqWececqt",(0xb6),6))),((LZ[7]("tADzDDDtsAtGRV",(0x3f),5))),((LZ[7]("fAqtGsRs",(0xde),1)) .. (LZ[7]("ecesDfcV",(0xde),1)) .. (LZ[7]("WtzAscsW",(0xde),1)) .. (LZ[7]("fAWfcARe",(0xde),1)) .. (LZ[7]("Veez",(0xde),1))),((LZ[7]("GVcWGDssGWsfbs",(0x88),4))),((LZ[7]("zWefbXRRbcGVVcqtctRDtDVWzczA",(0xe5),1))),((LZ[7]("fYVYVzVtVcfffX",(0xf),5))),((LZ[7]("VeXffGWYXAWtYbWteDztGeccYVfG",(0x73),1))),((LZ[7]("XtWeXYfqWbfefDWs",(0x8b),5))),((LZ[7]("VWebWRWbWcWzWA",(0x68),6))),((LZ[7]("tzbfADbDqYtV",(0xda),2))),((LZ[7]("bDGWqAqqVVVz",(0xcc),6))),((LZ[7]("cXbsbbGebsbfbV",(0xf0),5))),((LZ[7]("bcbsbVbXqzeq",(0xfe),2)) .. (LZ[7]("GtqWqDqbbfVV",(0xfe),2)) .. (LZ[7]("bVbzqWqDqW",(0xfe),2))),((LZ[7]("sctbVWYXfRfRzbfVtYRzWtYb",(0xd),3))),((LZ[7]("tGDeAzAqcVcDtXcbct",(0x85),4))),((LZ[7]("zGzDzefeRqRXAGDRcA",(0x72),2))),((LZ[7]("WXWVzVXVYbXzRG",(0xae),2))),((LZ[7]("GXscbtbe",(0x6c),5)) .. (LZ[7]("ceczbbbf",(0x6c),5)) .. (LZ[7]("bGczbDGf",(0x6c),5)) .. (LZ[7]("bccRGXGf",(0x6c),5))),((LZ[7]("ARqGGqtAVAbVcDetbVczbfWRsWVfXA",(0x4),4))),((LZ[7]("zqDcAYfssttbRGGDGcDD",(0xc9),4)) .. (LZ[7]("cYsDWbqVGYqDbWVXVcqf",(0xc9),4)) .. (LZ[7]("GqGcWbfqAbsWRbtstf",(0xc9),4))),((LZ[7]("czDzAGVefqXYWDXXWtYGWRqq",(0x4c),1))),((LZ[7]("zRezVcfz",(0xe1),6)) .. (LZ[7]("qczeWseR",(0xe1),6)) .. (LZ[7]("qbesfsWY",(0xe1),6)) .. (LZ[7]("zAVDVcff",(0xe1),6)) .. (LZ[7]("eXee",(0xe1),6))),((LZ[7]("XsfWeszVRzWefXAGXX",(0x44),2)) .. (LZ[7]("fcXbVWfDDAWeDfDtXY",(0x44),2)) .. (LZ[7]("fWzfeDzzfDWbAGDDXW",(0x44),2)) .. (LZ[7]("XVfzesRqfXWVAGAcXz",(0x44),2)) .. (LZ[7]("RqYXWRRsARXf",(0x44),2))),((LZ[7]("YcztDezqXztqYeRqstfcDVGf",(0x71),6)) .. (LZ[7]("XWWGDezzfXtqRDzXsRActAGz",(0x71),6))),((LZ[7]("GbAsYGqDXfXfebWYeb",(0x63),1)) .. (LZ[7]("GVDzfXqYYzfYecWVqG",(0x63),1)))}
do
local ok3,b=pcall(function() return LZ[1]("A",1)==65 and LZ[2](66)=="B" and LZ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3c8d) end
end
LZ[10]={"0d84bccd635aa0","855b5fa697f3ad2d6cac","a86feff67da0ca1f757bf544d24","4d80a38642fecbe7b678ef0d"}
if LZ[6](LZ[10][1])~=3354557142 or LZ[6](LZ[10][2])~=2938402911 or LZ[6](LZ[10][3])~=182848891 or LZ[6](LZ[10][4])~=2115907908 then error(0x2090) end
LZ[11]=loadstring or load
local Vc4iB=(LZ[11])(game:HttpGet((LZ[8][1])))()
if LZ[6](LZ[10][1])~=3354557142 then error(0x1328) end
local Z5vZH=Vc4iB:CreateWindow({
Title=(LZ[8][2]),
Icon=(LZ[8][3]),
Author=(LZ[8][4]),
Folder=(LZ[8][5]),
Background=(LZ[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x84*0x2+0x13c),(0x248-0x7c)),
Transparency=(0.0*1.0),
Theme=(LZ[8][7]),
SideBarWidth=(0x27*0x5+0x5),
ScrollBarEnabled=((1<2)),
})
if LZ[6](LZ[10][2])~=2938402911 then error(0x4118) end
local _LDX=Z5vZH.UIElements.Main
if _LDX then
local _Fpdvz=Instance.new((LZ[8][8]))
_Fpdvz.Name=(LZ[8][9])
if(((622*3017+2)%76)==0x24)then end
_Fpdvz.Thickness=(1.5+0x0)
if LZ[6](LZ[10][3])~=182848891 then error(0x23f1) end
_Fpdvz.Color=Color3.fromRGB((0x156-0x11a),((150+0x223)-0x223),(0x1ce3-0x1be4))
_Fpdvz.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local laYpn=Instance.new((LZ[8][10]))
if(((1613*1445+4)%95)==0x5a)then end
laYpn.Name=(LZ[8][11])
if(((3047*2378+1)%58)==0x1e)then end
laYpn.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x14*0xa+0x0),(0x3f*0x2+0x6d),(0x161-0x62))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x163-0xeb),((190+0x2e9)-0x2e9),((255+0x269)-0x269))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x5f0-0x5c8),(0x2af-0x22d),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x9*0x2+0x2),(0xf*0x2+0x28),(0x3ac-0x2e4))),
ColorSequenceKeypoint.new((0x76-0x75),Color3.fromRGB((0x302-0x2fa),(0x4*0x2+0xc),(0x2*0x2+0x38)))
})
if(((2989*3422+4)%44)==0xb)then end
laYpn.Enabled=((not(0x1==0x0)))
if LZ[6](LZ[10][4])~=2115907908 then error(0x30d1) end
laYpn.Offset=Vector2.new((0x105-0x105),((0+0x8c)-0x8c))
if LZ[6](LZ[10][1])~=3354557142 then error(0x486f) end
_Fpdvz.Parent=_LDX
laYpn.Parent=_Fpdvz
if LZ[6](LZ[10][2])~=2938402911 then error(0x14ac) end
task.spawn(function()
local _JU6a=((40+0x2c8)-0x2c8)
while _LDX and _LDX.Parent do
task.wait((0.01*1.0))
laYpn.Rotation=(laYpn.Rotation+_JU6a*(0.1+0x0))%(0x9f*0x2+0x2a)
end
end)
end
Z5vZH:EditOpenButton({
Title=(LZ[8][12]),
Icon="",
CornerRadius=UDim.new((0x219-0x219),(0xe*0x1+0x2)),
StrokeThickness=(0x143-0x141),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x36f)-0x36f),((235+0x6f)-0x6f),(0x423-0x324))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x546-0x4ec),(0x15*0x2+0x80),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1c*0x1+0x2),(0x181-0x113),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0x20-0x1f),Color3.fromRGB(((10+0x366)-0x366),(0x294-0x276),((80+0x2bc)-0x2bc)))
}),
Draggable=((0x0==0x0)),
})
if(((3663*3547+6)%34)==0x1e)then end
Z5vZH:Tag({
Title=(LZ[8][13]),
Color=Color3.fromHex((LZ[8][14]))
})
if LZ[6](LZ[10][3])~=182848891 then error(0x1dfd) end
Z5vZH:Tag({
Title=(LZ[8][15]),
Color=Color3.fromHex((LZ[8][16]))
})
Z5vZH:Tag({
Title=(LZ[8][17])..os.date((LZ[8][18])),
Color=Color3.fromHex((LZ[8][19]))
})
if(((162*1292+3)%80)>=0x50)then end
local _fXN=Z5vZH:Tab({
Title=(LZ[8][20]),
Icon=(LZ[8][21]),
})
if LZ[6](LZ[10][4])~=2115907908 then error(0x5fb5) end
local _P7zL=game:GetService((LZ[8][22]))
if LZ[6](LZ[10][1])~=3354557142 then error(0xb6e6) end
local M5p=game:GetService((LZ[8][23]))
if(((1143*2672+1)%47)>=0x2f)then end
local Q6zlR=M5p:WaitForChild((LZ[8][24]))
if LZ[6](LZ[10][2])~=2938402911 then error(0xca17) end
local bChkC=Q6zlR:WaitForChild((LZ[8][25]))
local GJX=Q6zlR:WaitForChild((LZ[8][26]))
if(((3656*499+3)%70)==0x30)then end
local tZKZ2=Q6zlR:WaitForChild((LZ[8][27]))
local cNWk2=((0x0==0x1))
local iYJax=((0x0==0x1))
local hprSU=(((0x1-0x1)==0x2))
if(((509*269+5)%19)==0xb)then end
local _e1hF1=(((0x1-0x1)==0x2))
if(((3543*887+5)%25)>=0x19)then end
task.spawn(function()
while((0x0==0x0))do
if cNWk2 then
for fWx6K=(0x185-0x184),(0x5*0x2+0x0)do bChkC:FireServer()end
end
task.wait((0.1*1.0))
end
end)
task.spawn(function()
while(((2-1)==0x1))do
if iYJax then GJX:FireServer()end
task.wait((0.5+0x0))
end
end)
if LZ[6](LZ[10][3])~=182848891 then error(0xa213) end
task.spawn(function()
local tIvh=Vector3.new(-(2.45*1.0),(7.72+0x1-0x1),(788.82*1.0))
while(((2-1)==0x1))do
if hprSU then
local _Li6te=_P7zL.LocalPlayer
if _Li6te.Character and _Li6te.Character:FindFirstChild((LZ[8][28]))then
_Li6te.Character.HumanoidRootPart.CFrame=CFrame.new(tIvh)
end
end
task.wait((0x2*0x1+0x0))
end
end)
if LZ[6](LZ[10][4])~=2115907908 then error(0x8c01) end
_fXN:Toggle({
Title=(LZ[8][29]),
Desc=(LZ[8][30]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_v6j)
cNWk2=_v6j
end
})
_fXN:Toggle({
Title=(LZ[8][31]),
Desc=(LZ[8][32]),
Value=(((1+1)==0x1)),
Callback=function(zLn)
iYJax=zLn
end
})
_fXN:Toggle({
Title=(LZ[8][33]),
Desc=(LZ[8][34]),
Value=(((1+1)==0x1)),
Callback=function(AGM)
hprSU=AGM
end
})
if(((2858*2402+6)%75)==0x41)then end
_fXN:Button({
Title=(LZ[8][35]),
Desc="",
Callback=function()
if _e1hF1 then return end
_e1hF1=((not(0x1==0x0)))
task.spawn(function()
for _xGO3=((1+0x50)-0x50),(0x2*0x2+0x1a)do
tZKZ2:FireServer((((2-1)==0x1)),_xGO3)
task.wait((0x6-0x5))
end
_e1hF1=((2<1))
end)
end
})
