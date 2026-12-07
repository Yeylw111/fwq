--[[ This file is protected by ylw ]]
local glNF7,_EeM,BPA=string.byte,string.char,table.concat
local b8SKn=(function()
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
local function b0LY(s)
local h=0
for i=1,#s do h=(h*131+glNF7(s,i))%0x100000000 end
return h%0x100000000
end
local _QHBj={}
do local t="XsGWqeAbDczftYVR" for i=1,#t do _QHBj[glNF7(t,i)]=i-1 end end
local agor={}
local function _vcA(s,k)
local c=agor[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EeM(b8SKn(_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)],(k+i*13)%256)) end
c=BPA(o)
agor[k..":"..s]=c
return c
end
local _pi8j={}
local function gNlm(s,k)
local c=_pi8j[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_EeM((_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)]-(k+j*7)%256)%256) end
c=BPA(o)
_pi8j[k..":"..s]=c
return c
end
local lUOz={}
local function _C06ce(s,k)
local c=lUOz[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=b8SKn(_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)],(k*j)%256) o[j]=_EeM((t%16)*16+(t-t%16)//16) end
c=BPA(o)
lUOz[k..":"..s]=c
return c
end
local A7j={}
local function BP1(s,k)
local c=A7j[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EeM((_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)]+(k+i*5)%256)%256) end
c=BPA(o)
A7j[k..":"..s]=c
return c
end
local _ZSYEC={}
local function _dl0fX(s,k)
local c=_ZSYEC[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EeM(b8SKn(_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)],(k*2+i*3)%256)) end
c=BPA(o)
_ZSYEC[k..":"..s]=c
return c
end
local xHu0u={}
local function _eeA(s,k)
local c=xHu0u[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_QHBj[glNF7(s,i*2-1)]*16+_QHBj[glNF7(s,i*2)] o[j]=_EeM((255-((e-(k+j*9)%256))%256)) end
c=BPA(o)
xHu0u[k..":"..s]=c
return c
end
local _kTzv={(_C06ce("YAARXADRDAGVqGcRGAeRWGRzRWzRVbARWbWV",(0xb8)) .. _C06ce("zAzYbGsVVAAVqGzRYAGVDbVVzAzVtbbVqbVR",(0xb8)) .. _C06ce("fAGVYAqVVGARtAfVsbDzsGRzqWDfRWeRfAGR",(0xb8)) .. _C06ce("DRcbsRqGXVzAAVsARzfAXVRARVDGDR",(0xb8))),(BP1("zttXfRfbAtzXzb",(0x9b))),(gNlm("XzRARYRD",(0x7c))),(_C06ce("WebsffzWDszY",(0x8b))),(_C06ce("YVteszDAWVGARt",(0x38))),(_vcA("tttetzffzfYRYYYXAfbXeGefWeGRbqXqsf",(0x97)) .. _vcA("tccVVbzVzsDcDetVWYGDXcecGcGtWeqDXA",(0x97)) .. _vcA("tetAcsfcfYDWDsYXAqbtqbebWWAGWbXAsY",(0x97)) .. _vcA("tzcVYbzAfcDGcbzXADbAeseYGtGGWfXWGf",(0x97)) .. _vcA("ceDADbRYVDYXtftbWDGtseXsbcAWGzXcsW",(0x97))),(BP1("fXtDYqtD",(0x8f))),(_vcA("fXffztbDAfqceDGe",(0xd8))),(BP1("XbGtWXsfXqGXscssXDRY",(0x36))),(gNlm("XfRVVVVfYRYeYRzYzDzY",(0x51))),(_eeA("fVffffzVzzzqDzztDeAtAtDY",(0xc7))),(gNlm("AVefsfezeAqfGf",(0xd8))),(gNlm("tVbVetfb",(0xca)) .. gNlm("DztqbzDs",(0xca)) .. gNlm("ctDYfYbD",(0xca)) .. gNlm("tYcbcXfb",(0xca)) .. gNlm("DseR",(0xca))),(_dl0fX("zqttfDYAzAYXzt",(0xc2))),(_vcA("qWGRzDRVtXXqVV",(0x26))),(_vcA("bWsfGtWstGzszV",(0x43))),(_vcA("bDsbGqGseDeWXYARfWRfDDcDXWAA",(0x90))),(_dl0fX("DVRbctcsYzcbcDzq",(0x54))),(_dl0fX("RXVVVVcRczzbzb",(0xe8))),(_dl0fX("cYcRsAeGeVDtcX",(0xf5))),(_dl0fX("DqcDDGDbcY",(0x72))),(gNlm("qGWRGYsW",(0xba)) .. gNlm("qzWXGfGz",(0xba)) .. gNlm("qzGGGtGA",(0xba)) .. gNlm("WYWXWzWX",(0xba)) .. gNlm("GA",(0xba))),(_dl0fX("DfVstWDcVeYzcXVtYecfXtsG",(0x30))),(_C06ce("qbbGRcWVGcWXqGqXefRDbbsGsWeVsY",(0x93))),(_vcA("qGAAbVqfeVGXGXGq",(0xf4))),(gNlm("sVsz",(0x10))),(_vcA("VWcVDstfzAtz",(0xf9))),(_vcA("eXqDecWDeqbRVsfeDqtW",(0xa9)) .. _vcA("WsAVWDezqbYRVXzccVtR",(0xa9)) .. _vcA("XVAcWeeGeYsGDfffRAzD",(0xa9)) .. _vcA("XfGqqqbeXVqRDqRbfGDz",(0xa9)) .. _vcA("eGbRqzWDezbAVWfbcRXG",(0xa9))),(_eeA("sXsXsqXGXsRAVzXA",(0x41))),(_vcA("WzqbeqAs",(0x2d))),(gNlm("tAVGXRztzbRffAcsVezWbcYW",(0xe4))),(_vcA("YRtYYzDDVzYbARsWXt",(0x2c))),(_vcA("tzRVtAYWYAzDfDct",(0x7c))),(_C06ce("YqsRAzfe",(0xb5)))}
local function _KDrOl(a,b,c)
return (a*b+c)
end
local axEcrC=function(a,b)return (a*18+b)%4069 end
local OuWXPo=function(a,b)return ((a+b)*45)%3978 end
local Szgt=function(a,b)return (a*32+b)%1313 end
do
local ok3,b=pcall(function() return glNF7("A",1)==65 and _EeM(66)=="B" and BPA({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x492c) end
end
local wCdwL={"336b2843aff72147df97d6058a","f8b3fce8508fe9319f","3f6b2b5a216c12077","92e30308df8ac8a654e","c18e1713cba5dea0d","bf61a98602149e5e540a4c"}
local function _x7sYU(i)
return b0LY(wCdwL[i+1])%0x100000000
end
if _x7sYU(0)~=1566094925 or _x7sYU(1)~=4171456479 or _x7sYU(2)~=2695826472 or _x7sYU(3)~=2745566539 or _x7sYU(4)~=4066593950 or _x7sYU(5)~=1914100209 then error(0xbcb8) end
local undefined=load or loadstring
local ec48d=loadstring or load
local _QC73v=ec48d(game:HttpGet((_kTzv[1])))()
local bnvrr=_QC73v:CreateWindow({
Title=(_kTzv[2]),
Icon=(_kTzv[3]),
Author=(_kTzv[4]),
Folder=(_kTzv[5]),
Background=(_kTzv[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset(((580+0x348)-0x348),(0x427c-0x40b0)),
Transparency=(0.0*2/2),
Theme=(_kTzv[7]),
SideBarWidth=((200+0x27)-0x27),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local wlNJ=bnvrr.UIElements.Main
if _x7sYU(0)~=1566094925 then error(0x12fd) end
if wlNJ then
local _o7X=Instance.new((_kTzv[8]))
_o7X.Name=(_kTzv[9])
_o7X.Thickness=(1.5*1.0)
_o7X.Color=Color3 .fromRGB(((60+0x67)-0x67),(0x333-0x29d),((255+0x379)-0x379))
_o7X.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _qxz4A=Instance.new((_kTzv[10]))
if(((_KDrOl(809,1493,3)%45)==0x22))then end
_qxz4A.Name=(_kTzv[11])
if _x7sYU(1)~=4171456479 then error(0x6b8a) end
_qxz4A.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x330-0x330),Color3 .fromRGB((0x21a-0x152),(0x92e//0xa),((255+0x3c)-0x3c))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x3c0-0x348),((190+0x12e)-0x12e),(0x3ee-0x2ef))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x5f0-0x5c8),(0x618//0xc),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x9*0x2+0x2),((70+0x19d)-0x19d),(0x5b*0x2+0x12))),
ColorSequenceKeypoint.new((0x2e5-0x2e4),Color3 .fromRGB(((8+0x2ad)-0x2ad),(0x26c-0x258),(0x12*0x2+0x18)))
})
_qxz4A.Enabled=((0x0==0x0))
_qxz4A.Offset=Vector2 .new((0x0-0x0),(0x0-0x0))
if(((_KDrOl(720,3802,2)%80)==0x3f))then local siw=0 siw=siw+1 end
_o7X.Parent=wlNJ
if(((_KDrOl(283,255,3)%24)==0x17))then local RquT=0 RquT=RquT+1 end
_qxz4A.Parent=_o7X
task.spawn(function()
local z9Dm=(0x92-0x6a)
while wlNJ and wlNJ.Parent do
task.wait((0.01*1.0))
_qxz4A.Rotation=(_qxz4A.Rotation+z9Dm*(0.1*2/2))%(0x2fb-0x193)
end
end)
end
if _x7sYU(2)~=2695826472 then error(0x1092) end
bnvrr:EditOpenButton({
Title=(_kTzv[12]),
Icon="",
CornerRadius=UDim.new(((0+0x37a)-0x37a),(0x100//0x10)),
StrokeThickness=(0x297-0x295),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x20d-0x20d),Color3 .fromRGB((0x3c9-0x301),((235+0x2b3)-0x2b3),(0x20df-0x1fe0))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x26*0x2+0xe),(0x4e*0x2+0xe),(0x8f7//0x9))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x21c-0x1fe),(0x9e2-0x974),(0x50*0x2+0x5f))),
ColorSequenceKeypoint.new((0x311-0x310),Color3 .fromRGB((0x97-0x8d),(0x14a//0xb),(0x17d-0x12d)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
bnvrr:Tag({
Title=(_kTzv[13]),
Color=Color3 .fromHex((_kTzv[14]))
})
bnvrr:Tag({
Title=(_kTzv[15]),
Color=Color3 .fromHex((_kTzv[16]))
})
bnvrr:Tag({
Title=(_kTzv[17])..os.date((_kTzv[18])),
Color=Color3 .fromHex((_kTzv[19]))
})
if _x7sYU(3)~=2745566539 then error(0xdeba) end
local _D6K=bnvrr:Tab({
Title=(_kTzv[20]),
Icon=(_kTzv[21]),
})
local _kjacJ,QXaZ
do
local _FdGc2
local Tij0=31741
while Tij0~=22144 do
if Tij0==31741 then
_FdGc2=game:GetService((_kTzv[22]))
Tij0=30254
elseif Tij0==30254 then
_kjacJ=_FdGc2 .Packets.Packet.RemoteEvent
Tij0=29286
elseif Tij0==29286 then
QXaZ=((0x0==0x1))
Tij0=22144
else
Tij0=22144
end
end
end
if(((_KDrOl(2635,1773,5)%16)==0xe))then end
_D6K:Toggle({
Title=(_kTzv[23]),
Desc=(_kTzv[24]),
Type=(_kTzv[25]),
Default=((2<1)),
Callback=function(YnZ1h)
QXaZ=YnZ1h
if YnZ1h then
task.spawn(function()
while QXaZ do
_kjacJ:FireServer(buffer.fromstring((_kTzv[26])))
task.wait((0.0001+0x0))
end
end)
end
end
})
if(((_KDrOl(703,656,2)%54)==0x25))then local wKUF=0 wKUF=wKUF+1 end
local FeY=((0x0==0x1))
_D6K:Toggle({
Title=(_kTzv[27]),
Desc=(_kTzv[28]),
Type=(_kTzv[29]),
Default=((2<1)),
Callback=function(_LK9)
FeY=_LK9
if _LK9 then
task.spawn(function()
while FeY do
_kjacJ:FireServer(buffer.fromstring((_kTzv[30])))
task.wait((1e-15*1.0))
end
end)
end
end
})
if(((_KDrOl(3228,723,6)%66)==0x14))then local _vRQ=0 _vRQ=_vRQ+1 end
local _Aw7zL=(((0x1-0x1)==0x2))
_D6K:Toggle({
Title=(_kTzv[31]),
Desc=(_kTzv[32]),
Type=(_kTzv[33]),
Default=(((1+1)==0x1)),
Callback=function(J09By)
_Aw7zL=J09By
if J09By then
task.spawn(function()
while _Aw7zL do
_kjacJ:FireServer(buffer.fromstring((_kTzv[34])))
task.wait((0.5*2/2))
end
end)
end
end
})
