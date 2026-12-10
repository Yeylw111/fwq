--[[ This file is protected by ylw ]]
local FB={}
FB[1],FB[2],FB[3]=string.byte,string.char,table.concat
FB[4]=(function()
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
FB[6]=function(s)
local h=0
for i=1,#s do h=(h*131+FB[1](s,i))%0x100000000 end
return h%0x100000000
end
FB[5]={}
do local t="GbVDceWsRXfAYzqt" for i=1,#t do FB[5][FB[1](t,i)]=i-1 end end
FB[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=FB[2](FB[4](FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=FB[2]((FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=FB[4](FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)],(k*j)%256) o[j]=FB[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=FB[2]((FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=FB[2](FB[4](FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=FB[5][FB[1](s,i*2-1)]*16+FB[5][FB[1](s,i*2)] o[j]=FB[2]((255-((e-(k+j*9)%256))%256)) end
end
return FB[3](o)
end
FB[8]={((FB[7]("XXXGeGXVsestDeVqDVWcefeseGDz",(0xce),2)) .. (FB[7]("XqRqXWRXRDsGsRWcWAWWcYeRcccX",(0xce),2)) .. (FB[7]("WbefeDXVRGRWWAeRVseqeXcWGfcX",(0xce),2)) .. (FB[7]("etXYRWsYsXseDesVeqeWeYbVGXGc",(0xce),2)) .. (FB[7]("XzXfRtcVsAWtWGWeVGeRcYDzcV",(0xce),2))),((FB[7]("AeXXXWWcVeebWq",(0x7b),5))),((FB[7]("zYYRYtYf",(0x4e),2))),((FB[7]("YetXeAeAsbee",(0x73),3))),((FB[7]("czWbWqWYVzcXsW",(0x7f),5))),((FB[7]("eRetefebctbbGbtYVtVYDVVbVXbbzRGRGtGRYeqftbGG",(0xb),4)) .. (FB[7]("eYWVbsbVGzGWDYDWVXDVqzVAbeVWzXbsGeGbGXYGtcqY",(0xb),4)) .. (FB[7]("ebcteXbGcXDRDADAtsVYVAbfbAbcGXGXGtbVGctztAqR",(0xb),4)) .. (FB[7]("eccfbsbRbeGzGVGVGbtAtVqqqsqbqDzDbGGXtz",(0xb),4))),((FB[7]("cfDfcVeW",(0x92),6))),((FB[7]("RWcGqfWeVtAAVGRt",(0xda),3))),((FB[7]("ztGcGRtDzYtRtbqXqGze",(0x5e),4))),((FB[7]("sGWbWYeYeGeGeqeteDDc",(0x11),5))),((FB[7]("csWYsGeADReqcRcWcWDzcbcV",(0xf6),4))),((FB[7]("YeqXqWtcAeYbtq",(0xc3),5))),((FB[7]("RfAfbqzVVD",(0x4d),3)) .. (FB[7]("ztcqfzYcWs",(0x4d),3)) .. (FB[7]("GfAtRXtbfs",(0x4d),3)) .. (FB[7]("szsVDD",(0x4d),3))),((FB[7]("tYfczGfqzqfRYc",(0xee),5))),((FB[7]("GqYcWbRqAe",(0x17),4)) .. (FB[7]("WAXsAqRzWW",(0x17),4)) .. (FB[7]("YAscWWAzes",(0x17),4)) .. (FB[7]("RqYWWqRWAc",(0x17),4)) .. (FB[7]("XYsfYGsDWs",(0x17),4))),((FB[7]("DWVtDqDsDGVXtt",(0xd5),2))),((FB[7]("fqtDYVAbzqzsAAtszeRttqzReeeV",(0x24),5))),((FB[7]("VDeVVbbcesbVGeDt",(0xfd),4))),((FB[7]("bqsRscGeGYGXGz",(0x9d),5))),((FB[7]("ffcsscXADRWc",(0x36),4)) .. (FB[7]("fXsRebXzcWDR",(0x36),4)) .. (FB[7]("fzcsWeXzceez",(0x36),4)) .. (FB[7]("fAWDWXXYctcD",(0x36),4))),((FB[7]("YGYRYGYD",(0x9d),4))),((FB[7]("zfDstzzeVb",(0x33),2)) .. (FB[7]("DAYtGcVWYA",(0x33),2)) .. (FB[7]("qztXVttcAt",(0x33),2)) .. (FB[7]("qAzGbt",(0x33),2))),((FB[7]("WeeDefVRDsbeVbVeVXVW",(0x1a),5))),((FB[7]("AsYXYVAqYeXtftfAfDfY",(0x96),4))),((FB[7]("GbWVeRbssfWq",(0xf3),5)) .. (FB[7]("GtWeWtbcWXsb",(0xf3),5)) .. (FB[7]("GbctWfbcsYeW",(0xf3),5))),((FB[7]("sDcbescWcc",(0xf),5)) .. (FB[7]("cVceeDctcX",(0xf),5)) .. (FB[7]("sVeGcReRcY",(0xf),5)) .. (FB[7]("cWcb",(0xf),5))),((FB[7]("VXbbGYGfGRGczA",(0x84),2))),((FB[7]("VYbtGtbXqbtfGVtWqzzqYc",(0x6b),2))),((FB[7]("esbYWczAbDARXD",(0xa7),3)) .. (FB[7]("YsXYeefAYVbRsD",(0xa7),3)) .. (FB[7]("GcsffDVXtD",(0xa7),3))),((FB[7]("ebDAzAbeVRYVbztVfcqzqARYAbzbWq",(0x4e),6))),((FB[7]("AGAqYcAAADfRfbftXA",(0x9d),4)) .. (FB[7]("YVfYYRAqAYfWfsfG",(0x9d),4))),((FB[7]("YVztzsYzYDAYYR",(0x89),4))),((FB[7]("AeXbWYWbWtczsGDcVfDVbz",(0xda),1))),((FB[7]("VADGWcDYAVfXXtYcXfRV",(0xb6),3)) .. (FB[7]("VbeWfYVDzfRqecsfRb",(0xb6),3)))}
do
local ok3,b=pcall(function() return FB[1]("A",1)==65 and FB[2](66)=="B" and FB[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x317c) end
end
FB[10]={"5b27e45f036d","4a1a72c03eef4","27fa80000210e54","2c3789663fd0","e591d8c601f2bd1b6b2","b0098dd59079267c6b8cb9fb7"}
if FB[6](FB[10][1])~=3863767927 or FB[6](FB[10][2])~=2311224800 or FB[6](FB[10][3])~=458849911 or FB[6](FB[10][4])~=2157879957 or FB[6](FB[10][5])~=2666733747 or FB[6](FB[10][6])~=1833326104 then error(0xfd50) end
FB[11]=loadstring or load
local _tzAI=(FB[11])(game:HttpGet((FB[8][1])))()
local qCI=_tzAI:CreateWindow({
Title=(FB[8][2]),
Icon=(FB[8][3]),
Author=(FB[8][4]),
Folder=(FB[8][5]),
Background=(FB[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0xc*0x30+0x4),(0x429-0x25d)),
Transparency=(0.0+0x0),
Theme=(FB[8][7]),
SideBarWidth=(0xb*0x12+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((2843*1977+2)%57)>=0x39)then end
local t7pi=qCI.UIElements.Main
if t7pi then
local hrgH=Instance.new((FB[8][8]))
if(((1217*2262+2)%79)==0x24)then end
hrgH.Name=(FB[8][9])
hrgH.Thickness=(1.5+0x0)
if(((3837*1139+1)%18)==0x0)then end
hrgH.Color=Color3.fromRGB((0x2e2-0x2a6),(0x3d0-0x33a),((255+0x1ca)-0x1ca))
hrgH.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Ipjh=Instance.new((FB[8][10]))
Ipjh.Name=(FB[8][11])
if(((547*2000+1)%68)>=0x44)then end
Ipjh.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x29-0x29),Color3.fromRGB((0x1a2-0xda),((235+0x1b8)-0x1b8),(0x1a*0x9+0x15))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x870-0x7f8),(0x52*0x2+0x1a),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x460-0x438),(0x41*0x2+0x0),(0x36e-0x26f))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x9*0x2+0x2),(0x12*0x3+0x10),((200+0x1ba)-0x1ba))),
ColorSequenceKeypoint.new((0x53-0x52),Color3.fromRGB((0x317-0x30f),(0x1a4-0x190),(0x438-0x3fc)))
})
if FB[6](FB[10][1])~=3863767927 then error(0xdef3) end
Ipjh.Enabled=(((2-1)==0x1))
Ipjh.Offset=Vector2.new(((0+0x365)-0x365),(0xd0-0xd0))
if FB[6](FB[10][2])~=2311224800 then error(0xa1bb) end
hrgH.Parent=t7pi
Ipjh.Parent=hrgH
task.spawn(function()
local k9Nq=((40+0x261)-0x261)
while t7pi and t7pi.Parent do
task.wait((0.01+0x0))
Ipjh.Rotation=(Ipjh.Rotation+k9Nq*(0.1+0x1-0x1))%(0x7d*0x2+0x6e)
end
end)
end
if(((52*3357+2)%19)==0x1)then end
qCI:EditOpenButton({
Title=(FB[8][12]),
Icon="",
CornerRadius=UDim.new((0x109-0x109),(0x280-0x270)),
StrokeThickness=(0x4a-0x48),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x344)-0x344),Color3.fromRGB((0x7d0-0x708),(0xd*0x12+0x1),(0x65*0x2+0x35))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x168-0x10e),(0x4f*0x2+0xc),((255+0x288)-0x288))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x5*0x2+0x14),((110+0xef)-0xef),(0x4e*0x2+0x63))),
ColorSequenceKeypoint.new((0x1c-0x1b),Color3.fromRGB((0x274-0x26a),(0x3*0x2+0x18),((80+0x24c)-0x24c)))
}),
Draggable=(((2-1)==0x1)),
})
qCI:Tag({
Title=(FB[8][13]),
Color=Color3.fromHex((FB[8][14]))
})
if(((567*3565+2)%42)==0x20)then end
qCI:Tag({
Title=(FB[8][15]),
Color=Color3.fromHex((FB[8][16]))
})
qCI:Tag({
Title=(FB[8][17])..os.date((FB[8][18])),
Color=Color3.fromHex((FB[8][19]))
})
if(((525*1891+1)%84)==0x1b)then end
local _RMiIQ=qCI:Tab({
Title=(FB[8][20]),
Icon=(FB[8][21])
})
if FB[6](FB[10][3])~=458849911 then error(0xccaf) end
_RMiIQ:Keybind({
Title=(FB[8][22]),
Desc=(FB[8][23]),
Value=(FB[8][24]),
Callback=function(_WPt)
qCI:Toggle()
end,
})
local wn7u=nil
if FB[6](FB[10][4])~=2157879957 then error(0xe405) end
wn7u=_RMiIQ:Toggle({
Title=(FB[8][25]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_iom)
if _iom then
local _Pdok2=game:GetService((FB[8][26])):WaitForChild((FB[8][27]),((5+0x319)-0x319))
if not _Pdok2 then return end
_Pdok2=_Pdok2:WaitForChild((FB[8][28]),(0x197-0x192))
if not _Pdok2 then return end
_Pdok2=_Pdok2:WaitForChild((FB[8][29]),(0x2*0x2+0x1))
if not _Pdok2 then return end
for _VJe=(0x31a-0x319),((4+0x212)-0x212)do
local _EQDmq={(0x24f-0x24d),{((2+0xcb)-0xcb),_VJe}}
pcall(function()_Pdok2:FireServer(unpack(_EQDmq))end)
end
if wn7u then
wn7u:SetValue(((0x0==0x1)))
end
end
end
})
local CUMU=nil
if FB[6](FB[10][5])~=2666733747 then error(0xd891) end
_RMiIQ:Toggle({
Title=(FB[8][30]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(JtjI)
if CUMU then
task.cancel(CUMU)
CUMU=nil
end
if JtjI then
CUMU=task.spawn(function()
local ZRee2=game:GetService((FB[8][31])):WaitForChild((FB[8][32]),(0x82-0x7d))
if not ZRee2 then return end
ZRee2=ZRee2:WaitForChild((FB[8][33]),((5+0x35)-0x35))
if not ZRee2 then return end
ZRee2=ZRee2:WaitForChild((FB[8][34]),(0xb9-0xb4))
if not ZRee2 then return end
local sy4={(0x1e8-0x1e6),{(0x2ce-0x2cd),((1+0x297)-0x297),((15+0x2ff)-0x2ff)}}
while JtjI do
pcall(function()ZRee2:FireServer(unpack(sy4))end)
task.wait((0.1+0x0))
end
end)
end
end
})
