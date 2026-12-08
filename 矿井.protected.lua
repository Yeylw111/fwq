--[[ This file is protected by ylw ]]
local _QkS={}
_QkS[1],_QkS[2],_QkS[3]=string.byte,string.char,table.concat
_QkS[4]=(function()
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
_QkS[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_QkS[1](s,i))%0x100000000 end
return h%0x100000000
end
_QkS[5]={}
do local t="fVcGYeszWqDbRXtA" for i=1,#t do _QkS[5][_QkS[1](t,i)]=i-1 end end
_QkS[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_QkS[2](_QkS[4](_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_QkS[2]((_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_QkS[4](_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)],(k*j)%256) o[j]=_QkS[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_QkS[2]((_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_QkS[2](_QkS[4](_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_QkS[5][_QkS[1](s,i*2-1)]*16+_QkS[5][_QkS[1](s,i*2)] o[j]=_QkS[2]((255-((e-(k+j*9)%256))%256)) end
end
return _QkS[3](o)
end
_QkS[8]={((_QkS[7]("tqADtAXWRsAWtfAGqbqzzYGtzDYGYGcRcYGRVtfbtftfARRGXzbcbsWtqqXYsYzbYRfVsc",(0x74),1)) .. (_QkS[7]("tYAzAzXAWYAGAtAGRYXqzVzezbeqVWcRGYGAfAfbDDAAAtReXztqbtWVWYqYcqsfeqeD",(0x74),1))),((_QkS[7]("bbbtttqAqGWtqt",(0xe2),6))),((_QkS[7]("sGYAeseV",(0xd5),2))),((_QkS[7]("RcXYqDbtbWqs",(0x93),1))),((_QkS[7]("RztbAWAcbzRGAW",(0xc4),5))),((_QkS[7]("RRWDqeWzbVRzzWebWRzXfYXctYVsRRVDVXXtcVtcAYscsRfAWXRAqVDGzY",(0xf2),3)) .. (_QkS[7]("GRftqfYcGYYceWeDRRGtfYGGeYGszWbDbWsAffccDesctqbDqXGDcfAcsY",(0xf2),3)) .. (_QkS[7]("AfzcDeeccXtAtqbbbeWzWVzGcXeAXqcbzeWVRYWssWsDeRbAcfDcfz",(0xf2),3))),((_QkS[7]("bDDtVfRz",(0x83),3))),((_QkS[7]("YtcGtYDWYbbRqcXs",(0x83),3))),((_QkS[7]("VDVqVsVcfXteAfAqtqbW",(0x6f),2))),((_QkS[7]("VDVbVccDGDGDfWfVfqVt",(0xa6),5))),((_QkS[7]("tGRcRtDXqcqfWtqWsfzGYXYY",(0x94),1))),((_QkS[7]("zGWzWsztGGszst",(0xd4),4))),((_QkS[7]("AqDWDsDttGRcWWXtcf",(0x12),1)) .. (_QkS[7]("ADWcWADftbXWWDAYct",(0x12),1))),((_QkS[7]("qfAfWRADWDWYAf",(0xd8),5))),((_QkS[7]("YYGqVsYWVecz",(0xd0),5))),((_QkS[7]("DsqXztzesRsGzX",(0x98),6))),((_QkS[7]("DRetfztczYecAVbqAttXqDcDbqtA",(0xb1),3))),((_QkS[7]("YtqeeYqGesVVVzVG",(0x41),3))),((_QkS[7]("sbsXeecRGqRRXY",(0x3b),1))),((_QkS[7]("YcAeVfGffVXz",(0xa0),4))),((_QkS[7]("DADsbcWR",(0xb5),1))),((_QkS[7]("csVzzcVXfeeqVYfDYYXWtXGf",(0x43),2))),((_QkS[7]("eGfDVDeWeXYXcV",(0xd9),5)) .. (_QkS[7]("cGGAetVGesccYW",(0xd9),5)) .. (_QkS[7]("ceeAVAfYctzWYb",(0xd9),5)) .. (_QkS[7]("eVfeGXeWeqsbcV",(0xd9),5)) .. (_QkS[7]("cqGVeXcbYq",(0xd9),5))),((_QkS[7]("fVfAVefR",(0x4c),4)) .. (_QkS[7]("VWfXfsVY",(0x4c),4)) .. (_QkS[7]("VYftAWVY",(0x4c),4)) .. (_QkS[7]("VtVRfsfz",(0x4c),4)) .. (_QkS[7]("VY",(0x4c),4))),((_QkS[7]("YAGAGGGAcXcztXczVqcGcVVYVcfsReXt",(0x1f),4)) .. (_QkS[7]("YeYeGbGbcAVVcGcXcbVtVRVftftcfcff",(0x1f),4)) .. (_QkS[7]("GtGWGtVDGVGVczczVbAYcffDftfAfq",(0x1f),4))),((_QkS[7]("cVVRcsVYVbftfzfffsfV",(0x39),4))),((_QkS[7]("XVDVqAXtDRRtDDXDsWqb",(0xff),3))),((_QkS[7]("XAAYqfRcXRzc",(0x52),6)) .. (_QkS[7]("fVtGWRbsRAzY",(0x52),6)) .. (_QkS[7]("XtAeWtDXRYzG",(0x52),6))),((_QkS[7]("YefeeRGVsYYbVXbRWbRe",(0xa0),1)) .. (_QkS[7]("fYftccYYsAfszRDcAfDW",(0xa0),1)) .. (_QkS[7]("feeRYRsDfYsVsXttqRDc",(0xa0),1)) .. (_QkS[7]("YbcsYtGGzteVVRWVbR",(0xa0),1))),((_QkS[7]("scsDefYbYDYsYGGVVz",(0xbe),2)) .. (_QkS[7]("ebesYqeGYqYzVAcq",(0xbe),2))),((_QkS[7]("RtDWDcbYDRDWtfbRbfDRDRbVqGWARWDzWYqtqDqWqtbcqDzs",(0xdd),5)) .. (_QkS[7]("RDDAbVDXWqWbDGbXbzbqbzqGWWWDWtWYWDbeWeqGqzWWWR",(0xdd),5))),((_QkS[7]("qqRYVsqttqqczcWRftXsXfeD",(0xd4),3))),((_QkS[7]("GtXWAscRRRteVAXDtqftDtRzAAqXRfAfqbWztfbVDR",(0xa5),4)) .. (_QkS[7]("GbAeXfcRRqAzVXRzXRVVDzDbAADVqeAcDeRftGWfqb",(0xa5),4))),((_QkS[7]("GseGYGGAYV",(0x12),4))),((_QkS[7]("RbXqtfXG",(0x7e),4))),((_QkS[7]("RGbWRDAeqDqtqsqfzsWb",(0xd7),6))),((_QkS[7]("VXcXGsGA",(0x29),5)) .. (_QkS[7]("GbGzGcGD",(0x29),5)) .. (_QkS[7]("fzGzGYcD",(0x29),5)) .. (_QkS[7]("feGqcqcD",(0x29),5))),((_QkS[7]("XzXzRWRq",(0xce),5)) .. (_QkS[7]("AVRXRRRR",(0xce),5)) .. (_QkS[7]("RXRXRDXR",(0xce),5)) .. (_QkS[7]("RARGXzXR",(0xce),5))),((_QkS[7]("YXYqYqcDGDfG",(0x12),1)) .. (_QkS[7]("zteWeRccffVY",(0x12),1)) .. (_QkS[7]("zfeteWcVGs",(0x12),1)))}
do
local ok3,b=pcall(function() return _QkS[1]("A",1)==65 and _QkS[2](66)=="B" and _QkS[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd621) end
end
_QkS[10]={"7acc634a63a09","07d5483f764d04479ddca1bf","82b544c8ab948535902d48","a297ed59d8c5dbc4468acf4","03ac4150841fe4efaf3","e28a81004de5e7"}
if _QkS[6](_QkS[10][1])~=2360579837 or _QkS[6](_QkS[10][2])~=167794851 or _QkS[6](_QkS[10][3])~=2263166854 or _QkS[6](_QkS[10][4])~=2193725743 or _QkS[6](_QkS[10][5])~=2364970172 or _QkS[6](_QkS[10][6])~=2948281829 then error(0x4806) end
_QkS[11]=loadstring or load
local B2Kf=(_QkS[11])(game:HttpGet((_QkS[8][1])))()
local K37=B2Kf:CreateWindow({
Title=(_QkS[8][2]),
Icon=(_QkS[8][3]),
Author=(_QkS[8][4]),
Folder=(_QkS[8][5]),
Background=(_QkS[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x8e*0x2+0x128),(0x1928-0x175c)),
Transparency=(0.0+0x1-0x1),
Theme=(_QkS[8][7]),
SideBarWidth=(0x17c-0xb4),
ScrollBarEnabled=((0x0==0x0)),
})
if(((3795*2258+1)%30)>=0x1e)then end
local _fpJ=K37.UIElements.Main
if _QkS[6](_QkS[10][1])~=2360579837 then error(0x2687) end
if _fpJ then
local Mbh=Instance.new((_QkS[8][8]))
if _QkS[6](_QkS[10][2])~=167794851 then error(0xd509) end
Mbh.Name=(_QkS[8][9])
Mbh.Thickness=(1.5+0x0)
if(((2898*1610+6)%89)==0x10)then end
Mbh.Color=Color3.fromRGB(((60+0xc3)-0xc3),(0x3e3-0x34d),(0x1be4-0x1ae5))
Mbh.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((919*3799+6)%44)==0xe)then end
local sLoa=Instance.new((_QkS[8][10]))
sLoa.Name=(_QkS[8][11])
if _QkS[6](_QkS[10][3])~=2263166854 then error(0xb02a) end
sLoa.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x27b-0x27b),Color3.fromRGB((0x12*0xb+0x2),(0x286-0x19b),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0x148)-0x148),(0x21*0x5+0x19),(0x43*0x2+0x79))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x78-0x50),((130+0x2a5)-0x2a5),((255+0x1f3)-0x1f3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x7*0x2+0x6),(0x8*0x2+0x36),(0xe*0x2+0xac))),
ColorSequenceKeypoint.new((0x1b1-0x1b0),Color3.fromRGB((0x3*0x2+0x2),(0x9*0x2+0x2),(0x1b*0x2+0x6)))
})
if _QkS[6](_QkS[10][4])~=2193725743 then error(0x9bbc) end
sLoa.Enabled=((not(0x1==0x0)))
if(((683*607+5)%81)>=0x51)then end
sLoa.Offset=Vector2.new((0x0-0x0),((0+0x215)-0x215))
Mbh.Parent=_fpJ
sLoa.Parent=Mbh
if(((1259*628+4)%16)==0x9)then end
task.spawn(function()
local _Oh9=(0xf*0x2+0xa)
while _fpJ and _fpJ.Parent do
task.wait((0.01+0x1-0x1))
sLoa.Rotation=(sLoa.Rotation+_Oh9*(0.1*1.0))%(0x31*0x2+0x106)
end
end)
end
K37:EditOpenButton({
Title=(_QkS[8][12]),
Icon="",
CornerRadius=UDim.new((0x19d-0x19d),(0x175-0x165)),
StrokeThickness=((2+0x233)-0x233),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x12c-0x12c),Color3.fromRGB(((200+0x28c)-0x28c),(0x22e2-0x21f7),(0x2e*0x2+0xa3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xd*0x2+0x40),((170+0x384)-0x384),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x16*0x1+0x8),((110+0x100)-0x100),(0x1c5-0xc6))),
ColorSequenceKeypoint.new(((1+0x13d)-0x13d),Color3.fromRGB(((10+0xa9)-0xa9),(0x3c-0x1e),(0x10*0x2+0x30)))
}),
Draggable=((not(0x1==0x0))),
})
K37:Tag({
Title=(_QkS[8][13]),
Color=Color3.fromHex((_QkS[8][14]))
})
K37:Tag({
Title=(_QkS[8][15]),
Color=Color3.fromHex((_QkS[8][16]))
})
K37:Tag({
Title=(_QkS[8][17])..os.date((_QkS[8][18])),
Color=Color3.fromHex((_QkS[8][19]))
})
if _QkS[6](_QkS[10][5])~=2364970172 then error(0x3460) end
local rdrG=K37:Tab({
Title=(_QkS[8][20]),
Icon=(_QkS[8][21]),
})
if(((3593*1620+1)%97)==0x52)then end
rdrG:Button({
Title=(_QkS[8][22]),
Desc=(_QkS[8][23]),
Callback=function()
local l2YCH
l2YCH=hookmetamethod(game:GetService((_QkS[8][24]))[(_QkS[8][25])].Mine,(_QkS[8][26]),function(self,...)
local _UFt={...}
if getnamecallmethod()==(_QkS[8][27])then
_UFt[(0x2*0x1+0x0)]=(0xf-0xe)
end
return l2YCH(self,unpack(_UFt))
end)
end
})
local GHOTL=(((1+1)==0x1))
rdrG:Toggle({
Title=(_QkS[8][28]),
Desc=(_QkS[8][29]),
Value=(((0x1-0x1)==0x2)),
Callback=function(nzu)
GHOTL=nzu
while GHOTL and task.wait()do
for WwHKl,rcBjo in pairs(workspace.Items:GetChildren())do
if rcBjo then
local D9uTa={rcBjo.Name}
game:GetService((_QkS[8][30])):FindFirstChild((_QkS[8][31])).CollectItem:FireServer(unpack(D9uTa))
end
end
end
end
})
if _QkS[6](_QkS[10][6])~=2948281829 then error(0x691f) end
local Rtn=((0x0==0x1))
rdrG:Toggle({
Title=(_QkS[8][32]),
Desc=(_QkS[8][33]),
Value=((2<1)),
Callback=function(x93Uf)
Rtn=x93Uf
while Rtn and task.wait()do
for _Yzk2l,IpLT9 in pairs(workspace:GetChildren())do
if IpLT9:IsA((_QkS[8][34]))and IpLT9:GetAttribute((_QkS[8][35]))==(_QkS[8][36])then
game.Players.LocalPlayer.Character:FindFirstChild((_QkS[8][37])).CFrame=IpLT9:FindFirstChild((_QkS[8][38])).CFrame
game:GetService((_QkS[8][39])).Ml.SellInventory:FireServer()
break
end
end
end
end
})
