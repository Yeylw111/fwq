--[[ This file is protected by ylw ]]
local aEnO,qVAlS,al6JV=string.byte,string.char,table.concat
local _ikWGs=(function()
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
local function CDXbS(s)
local h=0
for i=1,#s do h=(h*131+aEnO(s,i))%0x100000000 end
return h%0x100000000
end
local u4UO={}
do local t="YXRqVtzAsbGfWceD" for i=1,#t do u4UO[aEnO(t,i)]=i-1 end end
local _pAo2p={}
local function j44uy(s,k)
local c=_pAo2p[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=qVAlS(_ikWGs(u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)],(k+i*13)%256)) end
c=al6JV(o)
_pAo2p[k..":"..s]=c
return c
end
local _pKZa={}
local function s1Q(s,k)
local c=_pKZa[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=qVAlS((u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)]-(k+j*7)%256)%256) end
c=al6JV(o)
_pKZa[k..":"..s]=c
return c
end
local _SkZFr={}
local function _DaZ(s,k)
local c=_SkZFr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_ikWGs(u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)],(k*j)%256) o[j]=qVAlS((t%16)*16+(t-t%16)//16) end
c=al6JV(o)
_SkZFr[k..":"..s]=c
return c
end
local pz5={}
local function _MmJ(s,k)
local c=pz5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=qVAlS((u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)]+(k+i*5)%256)%256) end
c=al6JV(o)
pz5[k..":"..s]=c
return c
end
local ekrT={}
local function _oTM(s,k)
local c=ekrT[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=qVAlS(_ikWGs(u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)],(k*2+i*3)%256)) end
c=al6JV(o)
ekrT[k..":"..s]=c
return c
end
local BsGr={}
local function _g6O(s,k)
local c=BsGr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=u4UO[aEnO(s,i*2-1)]*16+u4UO[aEnO(s,i*2)] o[j]=qVAlS((255-((e-(k+j*9)%256))%256)) end
c=al6JV(o)
BsGr[k..":"..s]=c
return c
end
local CLb={(_oTM("RXqsqfRRRzzRAVAXXqYtXYVVYGXbYAXeYWXe",(0xa3)) .. _oTM("qWqDRGRYqzqAqtRGYVYGXqVVYeXDXetbRYXb",(0xa3)) .. _oTM("qYRYqszqzVzbAVAqVeXzYRYWXetDXfXqXsXs",(0xa3)) .. _oTM("qGzqRRqqqWqzAVqqYYYcYbVVXbYsYA",(0xa3))),(_oTM("WceXeeeWGcWbDz",(0xbf))),(_MmJ("WRffGsfY",(0xae))),(j44uy("fWbRcsAWAezs",(0xd1))),(j44uy("zqtbRYqYVqRbXs",(0x22))),(_g6O("qXqWqDzYXbYeXXqcYYeVescqctWeDcDVeYbebssfsRst",(0xe5)) .. _g6O("VtqbzbXWRYXsYRqWefDsceXsWDcVWqfbefeYcAWeADsX",(0xe5)) .. _g6O("VbqRRWRXYDYeXYYWDcDReDcGctYzfefGfbGVcbsWbRsW",(0xe5)) .. _g6O("RsXsYcVzqRqYRzXfXqYzDWDADqeVcscXWebAsb",(0xe5))),(_DaZ("eRcsfWXX",(0x55))),(_MmJ("qtRVRbVtqeqzRcRR",(0x1b))),(j44uy("eRWXWDGRsAbtbWbVzqAY",(0x93))),(_DaZ("zcfDceRXGYYqzqYAqzsV",(0xd1))),(_MmJ("YcqRqzRXDeRVYeYWYWYqYAYs",(0x30))),(_DaZ("bsXbVszetYcRsz",(0x42))),(_DaZ("WDteRtGYbG",(0xf4)) .. _DaZ("bGGGbzfzce",(0xf4)) .. _DaZ("VDtffRsqXe",(0xf4)) .. _DaZ("VzYYsG",(0xf4))),(_DaZ("WfbVXfWVGfqVbG",(0xa8))),(s1Q("ssAXfGzWtXGRzAzRscRXqAAsRRXXzR",(0x76))),(s1Q("tWttzVtctzVDRt",(0xfb))),(_oTM("RGzDVzqctRtqYAAqtXYqAGVVWbcz",(0xe6))),(j44uy("ztXVAAVRXbGWGfDD",(0x33))),(s1Q("cqWDWsfDGWGzsG",(0x60))),(_DaZ("sbWDYADzDAYWseGqVtAztsbGVeGReq",(0xbd))),(_g6O("bcbtbbAWsfAA",(0xdb))),(_g6O("qeVRRsRqRAqYXtDDDDXb",(0x57))),(_DaZ("VRGttVVt",(0x21))),(s1Q("cXWWfDWVfXsc",(0x42))),(j44uy("AXqqRXXV",(0x2c))),(s1Q("bceeGXbXcbbfAtWqtAsWGe",(0xc2)) .. s1Q("ffGDcDbAGsWbbfzAfstR",(0xc2))),(_DaZ("bzGYzGeVAeXszqXe",(0x9a))),(s1Q("XGDVtzYzebqc",(0x51))),(j44uy("XGfYbbWqGqeDGscYWAbcYXXX",(0xf2))),(_DaZ("qeqDRWecRGffWbVf",(0xcf))),(_DaZ("beqYXqRz",(0xa2)) .. _DaZ("WeAYfRVV",(0xa2)) .. _DaZ("WDXYfRsA",(0xa2)) .. _DaZ("WDWXtRGA",(0xa2))),(_oTM("DzGGbbDbsDscWqfDsfWAGsGVcDscse",(0x8))),(_oTM("AAqARsRbRtRXqsqY",(0x1e))),(_DaZ("VVbRRYDDeWRfXG",(0xbe)))}
local function _WVGZn(a,b,c)
return (a*b+c)
end
local _feW1Z=function(a,b)return (a*54+b)%96 end
local ePB=function(a,b)return (a*79+b)%1100 end
local WvN=function(a,b)return ((a+b)*49)%1084 end
do
local ok3,b=pcall(function() return aEnO("A",1)==65 and qVAlS(66)=="B" and al6JV({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x66de) end
end
local _fK2={"6c8574deafe1a0fb4","92820cc72bc8181b7b5954","953c6d01e4a449f65eac34b5a","a2e9b2895fa14f2ef60b4eed0a","6ad8de4330af79cfd6336322a"}
local function _ldFY6(i)
return CDXbS(_fK2[i+1])%0x100000000
end
if _ldFY6(0)~=2516130504 or _ldFY6(1)~=387183077 or _ldFY6(2)~=2654379789 or _ldFY6(3)~=2460245987 or _ldFY6(4)~=2495359988 then error(0x531f) end
local undefined=load or loadstring
local YXQz9=loadstring or load
local _tpVRR=YXQz9(game:HttpGet((CLb[1])))()
if(((_WVGZn(1214,2675,6)%59)==0x20))then end
local Lh3R=_tpVRR:CreateWindow({
Title=(CLb[2]),
Icon=(CLb[3]),
Author=(CLb[4]),
Folder=(CLb[5]),
Background=(CLb[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x3f70-0x3d2c),(0xc0*0x2+0x4c)),
Transparency=(0.0*2/2),
Theme=(CLb[7]),
SideBarWidth=(0x3eb-0x323),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local Y9xy=Lh3R.UIElements.Main
if Y9xy then
local MBP=Instance.new((CLb[8]))
MBP.Name=(CLb[9])
MBP.Thickness=(1.5*1.0)
if(((_WVGZn(3980,2935,3)%55)==0x1c))then end
MBP.Color=Color3 .fromRGB((0x11f-0xe3),(0x960-0x8ca),(0x3ce-0x2cf))
if((_WVGZn(3447,313,2)%21)>=0x15)then end
MBP.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _ldFY6(0)~=2516130504 then error(0xc169) end
local IanO=Instance.new((CLb[10]))
IanO.Name=(CLb[11])
IanO.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB(((200+0x23f)-0x23f),(0x6*0x2+0xdf),(0x27d8//0x28))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB(((120+0x1f)-0x1f),(0x9*0x2+0xac),(0x23dc//0x24))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB(((40+0x123)-0x123),(0x3e1-0x35f),(0x261-0x162))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x351-0x33d),(0x3d4-0x38e),(0x12c0-0x11f8))),
ColorSequenceKeypoint.new((0x12-0x11),Color3 .fromRGB((0x1b3-0x1ab),(0x30c-0x2f8),(0x4ec//0x15)))
})
IanO.Enabled=((not(0x1==0x0)))
IanO.Offset=Vector2 .new((0x157-0x157),(0x2a1-0x2a1))
MBP.Parent=Y9xy
IanO.Parent=MBP
if(((_WVGZn(1284,3168,1)%28)==0x2))then local _zOZl=0 _zOZl=_zOZl+1 end
task.spawn(function()
local dtq=(0x2d0//0x12)
while Y9xy and Y9xy.Parent do
task.wait((0.01*2/2))
IanO.Rotation=(IanO.Rotation+dtq*(0.1*2/2))%(0x870//0x6)
end
end)
end
if(((_WVGZn(1019,576,6)%57)==0x29))then local E5A=0 E5A=E5A+1 end
Lh3R:EditOpenButton({
Title=(CLb[12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x1c6-0x1b6)),
StrokeThickness=(0x2a7-0x2a5),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x260-0x260),Color3 .fromRGB((0x1838-0x1770),(0x416-0x32b),(0x330-0x231))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x8b-0x31),(0xaa0-0x9f6),(0x20df//0x21))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x5*0x2+0x14),(0x166-0xf8),(0x1c4-0xc5))),
ColorSequenceKeypoint.new((0x1fe-0x1fd),Color3 .fromRGB((0x2bd-0x2b3),(0x1c1-0x1a3),((80+0xa1)-0xa1)))
}),
Draggable=((1<2)),
})
if _ldFY6(1)~=387183077 then error(0x2ab7) end
Lh3R:Tag({
Title=(CLb[13]),
Color=Color3 .fromHex((CLb[14]))
})
if(((_WVGZn(1549,3139,4)%85)==0x17))then local _Yz8=0 _Yz8=_Yz8+1 end
Lh3R:Tag({
Title=(CLb[15]),
Color=Color3 .fromHex((CLb[16]))
})
Lh3R:Tag({
Title=(CLb[17])..os.date((CLb[18])),
Color=Color3 .fromHex((CLb[19]))
})
local NvJh=Lh3R:Tab({
Title=(CLb[20]),
Icon=(CLb[21])
})
if _ldFY6(2)~=2654379789 then error(0xc55b) end
getgenv().AntiFallEnabled=(((0x1-0x1)==0x2))
if((_WVGZn(2570,1305,4)%19)>=0x13)then end
local function xQAF()
if getgenv().FallDamageHookLoaded then return end
if(((_WVGZn(943,1853,1)%61)==0x2a))then end
pcall(function()
local _fXM=getrawmetatable(game)
local IPz=_fXM.__namecall
setreadonly(_fXM,((0x0==0x1)))
_fXM.__namecall=newcclosure(function(self,...)
local qKr=getnamecallmethod()
if getgenv().AntiFallEnabled and qKr==(CLb[22])then
local iJxvg=tostring(self)
if iJxvg:find((CLb[23]))or iJxvg:find((CLb[24]))or iJxvg:find((CLb[25]))then
return nil
end
end
return IPz(self,...)
end)
setreadonly(_fXM,((1<2)))
end)
if((_WVGZn(2744,484,2)%47)>=0x2f)then end
getgenv().FallDamageHookLoaded=((1<2))
end
task.spawn(xQAF)
NvJh:Toggle({
Title=(CLb[26]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(vSglq)
getgenv().AntiFallEnabled=vSglq
if vSglq then
task.spawn(function()
while getgenv().AntiFallEnabled do
local xP9=LocalPlayer.Character
local DQGz=xP9 and xP9:FindFirstChildOfClass((CLb[27]))
if DQGz then
DQGz:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x0==0x0))))
DQGz:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((1+1)==0x1)))
end
task.wait((0x262-0x261))
end
end)
end
end
})
if(((_WVGZn(1752,3093,1)%59)==0x39))then end
local aydiU,QTb=(0x260-0x250),((not(0x0==0x0)))
NvJh:Slider({
Title=(CLb[28]),
Desc="",
Value={
Min=(0x30-0x20),
Max=(0xfa0//0x14),
Default=(0x70-0x60),
},
Callback=function(uX9z)
aydiU=tonumber(uX9z)or(0x1c3-0x1b3)
end
})
NvJh:Toggle({
Title=(CLb[29]),
Desc="",
Value=((2<1)),
Callback=function(Zfo)
QTb=Zfo
if Zfo then
task.spawn(function()
while QTb do
local OxpA=LocalPlayer.Character
local FFG1=OxpA and OxpA:FindFirstChildOfClass((CLb[30]))
local _VFaZ=OxpA and OxpA:FindFirstChild((CLb[31]))
if FFG1 and _VFaZ and FFG1 .MoveDirection.Magnitude>(0x58-0x58)then
pcall(function()
_VFaZ.CFrame=_VFaZ.CFrame+(FFG1 .MoveDirection*(aydiU-(0x8*0x2+0x0))*(0.05*1.0))
end)
end
RunService.RenderStepped:Wait()
end
end)
end
end
})
local kMVXe=nil
if(((_WVGZn(1528,1306,5)%55)==0x35))then local _x4Wr=0 _x4Wr=_x4Wr+1 end
NvJh:Toggle({
Title=(CLb[32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(U7t)
getgenv().Jump=U7t
if kMVXe then kMVXe:Disconnect();jump_Ys=nil end
if getgenv().Jump then
kMVXe=UserInputService.JumpRequest:Connect(function()
local NIQWF=LocalPlayer.Character
if NIQWF and NIQWF:FindFirstChild((CLb[33]))then
NIQWF.Humanoid:ChangeState((CLb[34]))
end
end)
end
end
})
