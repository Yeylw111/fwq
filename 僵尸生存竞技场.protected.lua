--[[ This file is protected by ylw ]]
local _qSbq,_HSQNL,_W7hFi=string.byte,string.char,table.concat
local _lYsi=(function()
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
local function kaEU(s)
local h=0
for i=1,#s do h=(h*131+_qSbq(s,i))%0x100000000 end
return h%0x100000000
end
local rFP3={}
do local t="bDRYfqtcsGeXWVzA" for i=1,#t do rFP3[_qSbq(t,i)]=i-1 end end
local Jkun={}
local function xnH10(s,k)
local c=Jkun[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_HSQNL(_lYsi(rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)],(k+i*13)%256)) end
c=_W7hFi(o)
Jkun[k..":"..s]=c
return c
end
local S4Jf={}
local function G6lx(s,k)
local c=S4Jf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_HSQNL((rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)]-(k+j*7)%256)%256) end
c=_W7hFi(o)
S4Jf[k..":"..s]=c
return c
end
local _BH9v0={}
local function _hRUHp(s,k)
local c=_BH9v0[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_lYsi(rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)],(k*j)%256) o[j]=_HSQNL((t%16)*16+(t-t%16)//16) end
c=_W7hFi(o)
_BH9v0[k..":"..s]=c
return c
end
local ylCq5={}
local function wgAzJ(s,k)
local c=ylCq5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_HSQNL((rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)]+(k+i*5)%256)%256) end
c=_W7hFi(o)
ylCq5[k..":"..s]=c
return c
end
local _xr3={}
local function KZGpB(s,k)
local c=_xr3[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_HSQNL(_lYsi(rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)],(k*2+i*3)%256)) end
c=_W7hFi(o)
_xr3[k..":"..s]=c
return c
end
local G7A={}
local function Jop(s,k)
local c=G7A[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=rFP3[_qSbq(s,i*2-1)]*16+rFP3[_qSbq(s,i*2)] o[j]=_HSQNL((255-((e-(k+j*9)%256))%256)) end
c=_W7hFi(o)
G7A[k..":"..s]=c
return c
end
local JPC={(Jop("cXGWqqfefVcGReRcRcbAbWbRbqzVADVeWAVGXVWDeWezecVcsqGRcsXReGGqqYfVfbYcYe",(0x9a)) .. Jop("qcfefqsRYGYqYfDAqfbWbsbcARRcVezbVeWVWDADefesebseWfXVXRecGzGqftfsYRYV",(0x9a))),(_hRUHp("zYWczVzeXAGbec",(0x63))),(KZGpB("RWRAYeDb",(0x2b))),(_hRUHp("sGtAWYAVYVcY",(0x55))),(_hRUHp("tqRXfXXRWGXWXD",(0x75))),(KZGpB("RqRfRcRtRettcbfVbRbDDAbtbfDtqGDGDRzVeWVAzWAq",(0xa5)) .. KZGpB("RDRctRtctscYYqbXbfbcffDWDbbYqsbsDsztAbeGzDzG",(0xa5)) .. KZGpB("RWYfRbcGYfYVYtbWfebDbtbADtDDRsDzDRAczVzeztzV",(0xa5)) .. KZGpB("RGbAtRtDtbtetAqcqWqbqAqXfRftfzqfbVzzzf",(0xa5))),(G6lx("ttttfzRe",(0xdf))),(Jop("tsqGfWfbYqfVfzYG",(0x86))),(wgAzJ("AsDVRDbWAqDDbebRAGzz",(0x45))),(xnH10("eefqqzqfqRRfRfYAbGbb",(0xf2))),(Jop("bWbGbGAWAsARVsAeVYXeXeVX",(0x15))),(KZGpB("fGtVtRtsYDfVcR",(0x1))),(wgAzJ("zAssGzzReqGR",(0xf2)) .. wgAzJ("zzesetVAeYet",(0xf2)) .. wgAzJ("zAXWXczDsYGG",(0xf2))),(_hRUHp("zeDztsGszzDebV",(0x3f))),(wgAzJ("WVttGYXzsfscXDqGqAebtY",(0x13)) .. wgAzJ("sbWesGccXeqGfeeeqWcq",(0x13))),(wgAzJ("AXDGDfbAbezAze",(0x23))),(G6lx("RtYGeWssVYGGcYXXqXqbeqfWtAGb",(0xa4))),(Jop("XqzXVeGDVbXAseXq",(0xd2))),(G6lx("scsYcWcYtbqeYz",(0x14))),(Jop("VeVYWfezeGeVXtGRsRGW",(0xe6))),(Jop("RXDWDbbYbqbA",(0x59)) .. Jop("DeYRDsbzAtbb",(0x59)) .. Jop("RbDqDRAsAR",(0x59))),(Jop("eteXGYsAssscGDcqtVtcfVfAYVfA",(0x9c))),(Jop("fffVYVYGRDDqYD",(0x79)) .. Jop("fAYeYGYXRzfRDW",(0x79)) .. Jop("qRfeffReRWDeRW",(0x79))),(Jop("qeqtYzYRfz",(0x96)) .. Jop("qVtRfXYfYV",(0x96)) .. Jop("tVfXfDYcYV",(0x96)) .. Jop("qzqsYzfbRz",(0x96)) .. Jop("YG",(0x96))),(_hRUHp("bADeRcsRqzWeGqRRsAGs",(0xec))),(wgAzJ("ceeYGctWsssz",(0xc8))),(xnH10("RszVzAWYzDeqebXqGYGDcR",(0x72))),(xnH10("GtXGXtGWeAtGtcfq",(0xb8))),(wgAzJ("AVbVbtAtAszAAsVAWczqVfWVVY",(0x58))),(wgAzJ("VzAXzXzczG",(0x6a))),(G6lx("DGDtbsbWbczX",(0x8a))),(wgAzJ("zzDtbGAsbbAWADzc",(0x55)) .. wgAzJ("AsDbbXbXzRzzAeAc",(0x55))),(G6lx("ReRbDVAG",(0xaa))),(Jop("AbzRVcGqWXXA",(0xdf))),(G6lx("XeeWefescA",(0x2b))),(KZGpB("fccGctcb",(0x88))),(G6lx("WfWbXzXteqsq",(0x2e))),(_hRUHp("scczzcqzqttVetAzbtDV",(0x78))),(Jop("ReRYRXYYDqAzbcDV",(0x57))),(xnH10("DcbsDbzfzR",(0x4d))),(wgAzJ("WYzXVzWVVqVDWtXW",(0x80))),(G6lx("tXcbcDYV",(0xee)) .. G6lx("tztWtXtY",(0xee)) .. G6lx("czcRtXfc",(0xee)) .. G6lx("czcqqVfq",(0xee))),(_hRUHp("GzfXDfbDAeRceDcA",(0xfb))),(xnH10("eYWWVeseVXbc",(0x39))),(_hRUHp("GAeqDsXADYYsAWzR",(0xd5))),(G6lx("XqGbzfXYGsVDsRqWXztzqDeq",(0xb9))),(wgAzJ("DGzXeebeXbWeAX",(0xc7)) .. wgAzJ("WfXVDRWWXRbYGA",(0xc7)) .. wgAzJ("ztDtVDzbbqeqXz",(0xc7)) .. wgAzJ("DVeAWGbeVeWDAX",(0xc7)) .. wgAzJ("XzWAbAzfWX",(0xc7))),(Jop("bYAqztVzzRWVXWzb",(0x20))),(KZGpB("qqtDfARzcWcWRtqRfeYVtDcs",(0x5d))),(xnH10("qsfbfzbbcsqczfeGeqVq",(0xb1)) .. xnH10("RXcAYAfRfGDestXDWAXY",(0xb1)) .. xnH10("RDRztRfYDVfYsfRsDbVW",(0xb1)) .. xnH10("bYqqzGVbWRDbXbGb",(0xb1))),(G6lx("ssstsqcVtGtztAYX",(0xec))),(wgAzJ("DYVbzDbRXeeWAfXDeqzfXtsf",(0xcf))),(KZGpB("WDzcAezGVAAYzczW",(0x40))),(_hRUHp("XcVqzRAYezWVzeVe",(0xfe))),(Jop("bzRzWtzWDYeW",(0x8b))),(_hRUHp("DWbfez",(0x9))),(xnH10("XXcqtbcX",(0xe6)) .. xnH10("GVtAtfcz",(0xe6)) .. xnH10("eDtAtRtz",(0xe6)) .. xnH10("eYtDcAtz",(0xe6))),(KZGpB("AseqsXWYXRGRWGeAXqVzXYGb",(0xd))),(wgAzJ("tWbVAVqzRV",(0x75)) .. wgAzJ("YYtcDbYRqc",(0x75)) .. wgAzJ("bVYWtRbbAR",(0x75)) .. wgAzJ("tWDVbqqWAq",(0x75)) .. wgAzJ("YXttRWRA",(0x75))),(Jop("DYbYWtAVDRezzbAeGb",(0x70)) .. Jop("bYRtWGbtbseWVeWsGf",(0x70))),(wgAzJ("bYeXXDARGGWbzRXt",(0xdf)) .. wgAzJ("eeAXWWGXYXYYzfGb",(0xdf)) .. wgAzJ("VRAAGGXczVsVetzD",(0xdf)) .. wgAzJ("VbWfAtWtXs",(0xdf))),(wgAzJ("XszbVYWRWeWtXXXD",(0x8b))),(KZGpB("AceqsAWV",(0x8e)) .. KZGpB("GqseWbeq",(0x8e)) .. KZGpB("GsWqGAsA",(0x8e)) .. KZGpB("AGsAsYWV",(0x8e)) .. KZGpB("stse",(0x8e))),(xnH10("qbztef",(0x68))),(wgAzJ("tYAVDXqDADbe",(0x80))),(KZGpB("fzfbft",(0x15))),(wgAzJ("WAtGscXVqVct",(0x14)) .. wgAzJ("WAGGGbWbGRqq",(0x14)) .. wgAzJ("WWcVcXXVtYqt",(0x14))),(Jop("qssRDzqYtsbfYtqbzt",(0xc6)) .. Jop("tbcfDzfcfRbYfefszG",(0xc6))),(G6lx("DXDYAAbfbqVD",(0x82)) .. G6lx("RbDfbVzGAfAR",(0x82)) .. G6lx("DRbGADVG",(0x82))),(_hRUHp("ecfYAztGetfYzzqs",(0x7c)))}
local function Jdp(a,b,c)
return (a*b+c)
end
local ubr9=function(a,b)return ((a+b)*26)%238 end
local _Dm4l=function(a,b)return (a*44+b)%2143 end
local _YHmDR=function(a,b)return ((a+b)*84)%2536 end
do
local ok3,b=pcall(function() return _qSbq("A",1)==65 and _HSQNL(66)=="B" and _W7hFi({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x55f4) end
end
local O4K={"ae4b26b0a088f2f9","cd8e98ce5dce2bb3f79","01fe58b8084060af1330246eafe","afe494c1ac7145d320749e8efb"}
local function o7uQ(i)
return kaEU(O4K[i+1])%0x100000000
end
if o7uQ(0)~=724190802 or o7uQ(1)~=3959643819 or o7uQ(2)~=1923762708 or o7uQ(3)~=884318273 then error(0x553e) end
local undefined=load or loadstring
local BMI2y=loadstring or load
local _Cml=BMI2y(game:HttpGet((JPC[1])))()
if(((Jdp(1571,3630,5)%26)==0x18))then local _S3ao=0 _S3ao=_S3ao+1 end
local _Ay5U=_Cml:CreateWindow({
Title=(JPC[2]),
Icon=(JPC[3]),
Author=(JPC[4]),
Folder=(JPC[5]),
Background=(JPC[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0x518-0x2d4),(0x3d8-0x20c)),
Transparency=(0.0*2/2),
Theme=(JPC[7]),
SideBarWidth=(0x11f8-0x1130),
ScrollBarEnabled=((1<2)),
})
if o7uQ(0)~=724190802 then error(0xaebb) end
local _AMCq6=_Ay5U.UIElements.Main
if(((Jdp(1381,669,2)%52)==0x26))then end
if _AMCq6 then
local _BTP=Instance.new((JPC[8]))
_BTP.Name=(JPC[9])
if o7uQ(1)~=3959643819 then error(0x342f) end
_BTP.Thickness=(1.5+0x0)
_BTP.Color=Color3 .fromRGB((0x9*0x2+0x2a),(0x8ca-0x834),(0x76*0x2+0x13))
_BTP.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local htv=Instance.new((JPC[10]))
if o7uQ(2)~=1923762708 then error(0x92b5) end
htv.Name=(JPC[11])
htv.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x28d-0x28d),Color3 .fromRGB(((200+0x315)-0x315),(0x56*0x2+0x3f),(0x36e-0x26f))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x32b-0x2b3),(0x193c-0x187e),((255+0x15)-0x15))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x410//0x1a),(0x69a-0x618),(0x5fa-0x4fb))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x396-0x382),(0xa8-0x62),(0x1a9-0xe1))),
ColorSequenceKeypoint.new((0x1e9-0x1e8),Color3 .fromRGB((0x2*0x2+0x4),(0x28-0x14),(0x780-0x744)))
})
if(((Jdp(1507,2187,3)%81)==0xf))then local _O6pQ=0 _O6pQ=_O6pQ+1 end
htv.Enabled=(((2-1)==0x1))
if o7uQ(3)~=884318273 then error(0x7dfd) end
htv.Offset=Vector2 .new((0x195-0x195),(0x0-0x0))
_BTP.Parent=_AMCq6
htv.Parent=_BTP
task.spawn(function()
local j5V=((40+0x28b)-0x28b)
while _AMCq6 and _AMCq6 .Parent do
task.wait((0.01*2/2))
htv.Rotation=(htv.Rotation+j5V*(0.1*1.0))%(0x2490-0x2328)
end
end)
end
if o7uQ(0)~=724190802 then error(0x7419) end
_Ay5U:EditOpenButton({
Title=(JPC[12]),
Icon="",
CornerRadius=UDim.new(((0+0x13d)-0x13d),(0x4*0x2+0x8)),
StrokeThickness=(0x26d-0x26b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xe6-0xe6),Color3 .fromRGB(((200+0x2d3)-0x2d3),(0x1432-0x1347),((255+0x2f2)-0x2f2))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x24*0x2+0x12),(0x3bb-0x311),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x23a-0x21c),((110+0x27a)-0x27a),(0x413-0x314))),
ColorSequenceKeypoint.new((0xca-0xc9),Color3 .fromRGB(((10+0x1dd)-0x1dd),(0x181-0x163),(0x1e0-0x190)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_Ay5U:Tag({
Title=(JPC[13]),
Color=Color3 .fromHex((JPC[14]))
})
_Ay5U:Tag({
Title=(JPC[15]),
Color=Color3 .fromHex((JPC[16]))
})
_Ay5U:Tag({
Title=(JPC[17])..os.date((JPC[18])),
Color=Color3 .fromHex((JPC[19]))
})
local oCD,_Pt458,PdXt,jbmO,_JAI,_Rmqt,B8E8o
do
local zoA=27188
while zoA~=27338 do
if zoA==27188 then
oCD=game.Players.LocalPlayer
zoA=27393
elseif zoA==27393 then
_Pt458=game:GetService((JPC[20]))
zoA=27103
elseif zoA==27103 then
PdXt=game:GetService((JPC[21]))
zoA=27338
else
zoA=27338
end
end
end
if((Jdp(3555,61,6)%81)>=0x51)then end
pcall(function()
local zwDk=PdXt:WaitForChild((JPC[22]))
jbmO=zwDk:WaitForChild((JPC[23]))
_JAI=zwDk:WaitForChild((JPC[24]))
_Rmqt=PdXt:WaitForChild((JPC[25])):WaitForChild((JPC[26]))
B8E8o=PdXt:WaitForChild((JPC[27])):WaitForChild((JPC[28]))
end)
if(((Jdp(1627,3071,6)%28)==0x19))then end
local function fO7Gm()
if o7uQ(1)~=3959643819 then error(0x3bfd) end
local MX3={}
local I5J=workspace:FindFirstChild((JPC[29]))
if(((Jdp(323,3315,5)%81)==0x4a))then local qfrz=0 qfrz=qfrz+1 end
if not I5J then return MX3 end
for Zaa,_ELshL in ipairs(I5J:GetChildren())do
if _ELshL:IsA((JPC[30]))and string.find(_ELshL.Name,(JPC[31]))then
local _WKt=_ELshL:FindFirstChild((JPC[32]))or _ELshL:FindFirstChild((JPC[33]))or _ELshL.PrimaryPart
if(((Jdp(3758,1698,6)%48)==0x17))then end
if _WKt then
local VpqZ=string.match(_ELshL.Name,(JPC[34]))
table.insert(MX3,{
position=_WKt.Position,
id=VpqZ and tonumber(VpqZ)or(0x367-0x367)
})
end
end
end
return MX3
end
if o7uQ(2)~=1923762708 then error(0x6f86) end
local function _TTA()
if((Jdp(117,1526,5)%44)>=0x2c)then end
local RHa=workspace:FindFirstChild(oCD.Name)
if(((Jdp(3737,3199,2)%47)==0x2d))then local _d5z=0 _d5z=_d5z+1 end
if RHa then
for Sh7C,_AeQ in ipairs(RHa:GetChildren())do
if _AeQ:IsA((JPC[35]))or _AeQ:IsA((JPC[36]))then return _AeQ.Name end
end
end
return(JPC[37])
end
local function PBrDH(tapm)
local egPSM=workspace:FindFirstChild((JPC[38]))
if(((Jdp(702,1234,1)%85)==0x3f))then end
if not egPSM then return nil end
if(((Jdp(3272,3997,6)%84)==0x38))then end
local mo5j,_XLBT=nil,math.huge
for jD4I,CXB5x in ipairs(egPSM:GetChildren())do
local _dl6P=(CXB5x:IsA((JPC[39]))and CXB5x.Position)or(CXB5x:IsA((JPC[40]))and CXB5x:GetPivot().Position)
if _dl6P then
local _bHki=(_dl6P-tapm).Magnitude
if _bHki<_XLBT then
_XLBT=_bHki
if(((Jdp(1369,3799,5)%35)==0x14))then local UO0=0 UO0=UO0+1 end
mo5j=CXB5x
end
end
end
if o7uQ(3)~=884318273 then error(0x358c) end
return mo5j
end
if(((Jdp(3950,2071,4)%68)==0x26))then local _lGY=0 _lGY=_lGY+1 end
local RGN=nil
if o7uQ(0)~=724190802 then error(0x50e3) end
local function _vrVew(_b65)
if(((Jdp(146,3696,3)%83)==0x38))then end
if RGN then RGN:Disconnect()end
local Jpy=oCD.Character
if not Jpy then return end
if(((Jdp(3644,2116,4)%77)==0x2f))then local h0G=0 h0G=h0G+1 end
local PtocQ=Jpy:FindFirstChildOfClass((JPC[41]))
if o7uQ(1)~=3959643819 then error(0xb2ae) end
if PtocQ then
PtocQ.PlatformStand=(((0x1+0x0)==0x1))
if((Jdp(2821,954,4)%84)>=0x54)then end
PtocQ.AutoRotate=((not(0x0==0x0)))
end
if o7uQ(2)~=1923762708 then error(0x898d) end
RGN=_Pt458 .Heartbeat:Connect(function()
local uU9A=Jpy:FindFirstChild((JPC[42]))
if uU9A then uU9A.CFrame=_b65 end
if PtocQ then
PtocQ.WalkSpeed=(0x0-0x0)
PtocQ.JumpPower=(0x0-0x0)
end
end)
end
local function _H7j()
if o7uQ(3)~=884318273 then error(0x601a) end
if RGN then RGN:Disconnect();RGN=nil end
if o7uQ(0)~=724190802 then error(0x8ab3) end
local hj9=oCD.Character
if hj9 then
local qxhC=hj9:FindFirstChildOfClass((JPC[43]))
if qxhC then
qxhC.PlatformStand=(((0x1-0x1)==0x2))
if((Jdp(3853,3787,4)%70)>=0x46)then end
qxhC.AutoRotate=(((0x1+0x0)==0x1))
if((Jdp(1036,3310,1)%25)>=0x19)then end
qxhC.WalkSpeed=speedEnabled and currentSpeed or(0x250//0x25)
qxhC.JumpPower=((50+0x1c7)-0x1c7)
end
end
end
if(((Jdp(1097,1585,6)%34)==0x9))then local hClG=0 hClG=hClG+1 end
local PWg=_Ay5U:Tab({
Title=(JPC[44]),
Icon=(JPC[45]),
})
local crf=(((0x1-0x1)==0x2))
local zOlhw=(0x2b4-0x2a4)
PWg:Toggle({
Title=(JPC[46]),
Desc=(JPC[47]),
Value=(((1+1)==0x1)),
Callback=function(_X9tF)
crf=_X9tF
local YUZH=oCD.Character and oCD.Character:FindFirstChild((JPC[48]))
if YUZH then YUZH.WalkSpeed=_X9tF and zOlhw or(0x130//0x13)end
end
})
if(((Jdp(727,2388,5)%63)==0x14))then end
PWg:Slider({
Title=(JPC[49]),
Desc=(JPC[50]),
Step=(0x9-0x8),
Value={
Min=(0x1e0-0x1d0),
Max=(0x216-0x180),
Default=((50+0x19f)-0x19f),
},
Callback=function(AjdQ)
zOlhw=AjdQ
local SsaIa=oCD.Character and oCD.Character:FindFirstChild((JPC[51]))
if crf and SsaIa then SsaIa.WalkSpeed=AjdQ end
end
})
if(((Jdp(2769,2451,1)%11)==0x6))then local krmw=0 krmw=krmw+1 end
local _b81d=((0x0==0x1))
if o7uQ(1)~=3959643819 then error(0xdec1) end
local _Es63m=nil
if((Jdp(3675,3237,2)%62)>=0x3e)then end
PWg:Toggle({
Title=(JPC[52]),
Desc="",
Value=((2<1)),
Callback=function(JS6)
_b81d=JS6
if _Es63m then task.cancel(_Es63m)end
if JS6 then
_Es63m=task.spawn(function()
while _b81d do
if oCD.Character then
for xQ3,KDi in ipairs(oCD.Character:GetDescendants())do
if KDi:IsA((JPC[53]))then KDi.CanCollide=((2<1))end
end
end
task.wait()
end
end)
else
if oCD.Character then
for _cbjp,_UnyIx in ipairs(oCD.Character:GetDescendants())do
if _UnyIx:IsA((JPC[54]))then _UnyIx.CanCollide=((0x0==0x0))end
end
end
end
end
})
if o7uQ(2)~=1923762708 then error(0xfeee) end
local _eNHJl=_Ay5U:Tab({
Title=(JPC[55]),
Icon=(JPC[56]),
})
if((Jdp(2205,2180,4)%94)>=0x5e)then end
local _pluy5=(((0x1-0x1)==0x2))
if(((Jdp(2757,61,5)%69)==0x3b))then local FCj=0 FCj=FCj+1 end
local tUDO=nil
local function wce()
while _pluy5 do
local _dbOmf=oCD.Character
if((Jdp(217,2061,1)%66)>=0x42)then end
local QY0=_dbOmf and _dbOmf:FindFirstChild((JPC[57]))
if o7uQ(3)~=884318273 then error(0x7033) end
if QY0 then
local fIjsQ=fO7Gm()
if(((Jdp(3383,2826,6)%19)==0x0))then end
local C6EW=_TTA()
for _TAh3U,tpqz in ipairs(fIjsQ)do
if not _pluy5 then break end
if o7uQ(0)~=724190802 then error(0x71ed) end
pcall(function()_Rmqt:FireServer(C6EW,tpqz.id,tpqz.position)end)
task.wait((0.02+0x0))
end
end
task.wait((0.05*1.0))
end
end
if o7uQ(1)~=3959643819 then error(0xb1eb) end
_eNHJl:Toggle({
Title=(JPC[58]),
Desc=(JPC[59]),
Value=((0x0==0x1)),
Callback=function(e60)
_pluy5=e60
if tUDO then task.cancel(tUDO)end
if e60 then tUDO=task.spawn(wce)end
end
})
local k2z,_Hns,Svn
do
local Uoq9R=8296
while Uoq9R~=22820 do
if Uoq9R==8296 then
k2z=((0x0==0x1))
Uoq9R=24644
elseif Uoq9R==24644 then
_Hns=nil
Uoq9R=12261
elseif Uoq9R==12261 then
Svn=(0x0-0x0)
Uoq9R=22820
else
Uoq9R=22820
end
end
end
if o7uQ(2)~=1923762708 then error(0x61c2) end
_eNHJl:Toggle({
Title=(JPC[60]),
Desc=(JPC[61]),
Value=((not(0x0==0x0))),
Callback=function(hsvy)
k2z=hsvy
if _Hns then task.cancel(_Hns)end
if hsvy then
_Hns=task.spawn(function()
while k2z do
local _izFp=oCD.Character and oCD.Character:FindFirstChild((JPC[62]))
if _izFp and _izFp.Health<(0x5*0x2+0x14)and tick()-Svn>=(0x34-0x32)then
Svn=tick()
if jbmO then pcall(function()jbmO:FireServer()end)end
end
task.wait((0.5+0x0))
end
end)
end
end
})
local fiX,MkUzR,_o0WGd,_ILfI
do
local _Fsy=9184
while _Fsy~=28301 do
if _Fsy==9184 then
fiX=(((0x1-0x1)==0x2))
_Fsy=8310
elseif _Fsy==8310 then
MkUzR=nil
_Fsy=16783
elseif _Fsy==16783 then
_o0WGd={(((0x1-0x1)==0x2)),(((1+1)==0x1)),(((1+1)==0x1))}
_Fsy=24506
elseif _Fsy==24506 then
_ILfI={(0x1356//0x21),(0x34bc//0x12),(0xfde8//0x1a)}
_Fsy=28301
else
_Fsy=28301
end
end
end
_eNHJl:Toggle({
Title=(JPC[63]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(WAO3P)
fiX=WAO3P
if WAO3P then
_o0WGd={((not(0x0==0x0))),(((0x1-0x1)==0x2)),((0x0==0x1))}
MkUzR=task.spawn(function()
while fiX do
local AeS,_c420=pcall(function()return oCD.PlayerGui.MainGui.ControlPanel2 .NextUpgrade.TextLabel.Text end)
if AeS and _c420 then
local xaJ=tonumber(_c420:match((JPC[64])))or(0x37d-0x37d)
for V82sX,Xpfoq in ipairs(_ILfI)do
if not _o0WGd[V82sX]and xaJ>Xpfoq then
if _JAI then pcall(function()_JAI:FireServer()end)end
_o0WGd[V82sX]=((0x0==0x0))
end
end
end
task.wait((0xd6-0xd5))
end
end)
elseif MkUzR then
task.cancel(MkUzR)
end
end
})
if((Jdp(1534,3188,3)%39)>=0x27)then end
local _hFz02=_Ay5U:Tab({
Title=(JPC[65]),
Icon=(JPC[66]),
})
local PKLam=((2<1))
if o7uQ(3)~=884318273 then error(0x18cf) end
local _JXO=nil
if o7uQ(0)~=724190802 then error(0x5806) end
_hFz02:Toggle({
Title=(JPC[67]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_AgpM)
PKLam=_AgpM
if _JXO then task.cancel(_JXO)end
if _AgpM then
_JXO=task.spawn(function()
while PKLam do
if B8E8o then pcall(function()B8E8o:FireServer((((0x1+0x0)==0x1)))end)end
task.wait((0x213-0x20e))
end
end)
end
end
})
if(((Jdp(2033,1228,1)%43)==0x7))then end
local JAZ=((0x0==0x1))
if o7uQ(1)~=3959643819 then error(0xaf21) end
local fy7y=nil
if o7uQ(2)~=1923762708 then error(0x1d97) end
_hFz02:Toggle({
Title=(JPC[68]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_OXl)
JAZ=_OXl
if fy7y then task.cancel(fy7y)end
if _OXl then
fy7y=task.spawn(function()
while JAZ do
task.wait((0xf2-0xf1))
local TdD=oCD.Character and oCD.Character:FindFirstChild((JPC[69]))
if TdD then
local _DiSHf=PBrDH(TdD.Position)
if _DiSHf then
local _wGqwR=_DiSHf:IsA((JPC[70]))and _DiSHf.Position or _DiSHf:GetPivot().Position
local eW0c=TdD.CFrame
TdD.CFrame=CFrame.new(_wGqwR)+Vector3 .new((0x137-0x137),((3+0x8e)-0x8e),((0+0x6f)-0x6f))
task.wait((0.3*2/2))
TdD.CFrame=eW0c
task.wait((0x36d-0x36b))
end
end
end
end)
end
end
})
