--[[ This file is protected by ylw ]]
local NA={}
NA[1],NA[2],NA[3]=string.byte,string.char,table.concat
NA[4]=(function()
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
NA[6]=function(s)
local h=0
for i=1,#s do h=(h*131+NA[1](s,i))%0x100000000 end
return h%0x100000000
end
NA[5]={}
do local t="cYqGRbzeXVWsfDAt" for i=1,#t do NA[5][NA[1](t,i)]=i-1 end end
NA[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=NA[2](NA[4](NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=NA[2]((NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=NA[4](NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)],(k*j)%256) o[j]=NA[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=NA[2]((NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=NA[2](NA[4](NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=NA[5][NA[1](s,i*2-1)]*16+NA[5][NA[1](s,i*2)] o[j]=NA[2]((255-((e-(k+j*9)%256))%256)) end
end
return NA[3](o)
end
NA[8]={((NA[7]("qYqVYbYfYetDcVtbtWAXDtVtAYfRfAXReDXYsGWVWzVtXf",(0x1d),2)) .. (NA[7]("GcAzDDDXDGfffbcRtqtXDDfWVVDcfssXefssWAVAWzVVVG",(0x1d),2)) .. (NA[7]("GqqtqRDeYccRtbtWsbADAYDqDeVqftsVWtWfWXzXWbVYXV",(0x1d),2))),((NA[7]("WesssWsqzeVsWq",(0xa0),4))),((NA[7]("VGVeXceb",(0xe2),6))),((NA[7]("qeGYzsGeGDqG",(0x21),5))),((NA[7]("sezDefRRctzbqf",(0xee),1))),((NA[7]("scAqDefAfbezeXzqzDecVYRWGtRqzAGYYbYVcRczttqAqbYYftfVsfsGsz",(0x16),6)) .. (NA[7]("sbWWWeVqXDsAezeqeYbfVYRRRWRRGeqsbscAYqcWtRqADDAWDccWfYfzsb",(0x16),6)) .. (NA[7]("WYVYXzstWsWVVtVRXfetebeczfbDbYRWReYccqtfAbDtDRfqfYfGst",(0x16),6))),((NA[7]("beeezsee",(0x8),5))),((NA[7]("YqcYczqqYsYGcWtt",(0x3e),4))),((NA[7]("eVzWbDbYRzbARGqWqWRs",(0x85),6))),((NA[7]("RAzYeqGcqAGXccYGADAR",(0xe),1))),((NA[7]("tcYbYVcRAYcetYAtAtAzAWAs",(0x4d),4))),((NA[7]("GXGszsYfYccsYs",(0x5f),6))),((NA[7]("GXDYAeqsAADsYVDGDY",(0xa9),4)) .. (NA[7]("GetstAqVtztYYssDDG",(0xa9),4))),((NA[7]("XYXseGeDzbztRb",(0x1b),2))),((NA[7]("GfbYRXcReszVcDbWRGYqeVbXYRVVWW",(0x6b),5))),((NA[7]("czzAzDzXeecRce",(0x91),5))),((NA[7]("ecqbcXesqXqVRYGDYsbVqRcqXGVf",(0xc9),5))),((NA[7]("GstbtzqtAcAYczfs",(0x9f),2))),((NA[7]("sRtRARtRWGzGfq",(0xf0),3))),((NA[7]("qqqVDccAYVsXAGDXVDtVDGXqfXfVzX",(0x45),6))),((NA[7]("ssXbXXVseVzs",(0xca),1))),((NA[7]("VzssYfcDWAGzDYYbbc",(0x2e),3)) .. (NA[7]("WRXXYfzDRffzsYcRec",(0x2e),3))),((NA[7]("qGYeAftcDYAYDeWbstVq",(0x64),1))),((NA[7]("WtVWVzXAeqXfeVeYzfRA",(0xf5),2))),((NA[7]("DbDsRtARcXfffqcXbfcY",(0x65),3))),((NA[7]("bARRbAbG",(0xb),1))),((NA[7]("RAezRVbcbVqA",(0xfd),1))),((NA[7]("AsAzXYzt",(0xeb),3))),((NA[7]("cqWYDADAXzsRfWzffXXGbY",(0x2e),6)) .. (NA[7]("DRDcVcfXWeezVRsXbeWD",(0x2e),6))),((NA[7]("qzXqGAVWqzGqftfX",(0x4c),3))),((NA[7]("fDWecVsVVftc",(0x4),2))),((NA[7]("YfRcetAeVbWeAAXRsYtDVeXb",(0x7b),5))),((NA[7]("qsbGRzGbGDGVqAqR",(0x18),4))),((NA[7]("VWstYYWe",(0x23),3)) .. (NA[7]("fWttscfb",(0x23),3)) .. (NA[7]("fsVtsccz",(0x23),3)) .. (NA[7]("fsRAbcqz",(0x23),3))),((NA[7]("stVYbcscbzecWqRAbqVzRYGGXzbcRe",(0x21),4))),((NA[7]("XDXsXWXqzAeGeRRc",(0xf1),2))),((NA[7]("AVDGfRDffzDfDq",(0xd0),5)))}
do
local ok3,b=pcall(function() return NA[1]("A",1)==65 and NA[2](66)=="B" and NA[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa16d) end
end
NA[10]={"91edf9c3f2cb61b3a216362048e0","9162b08930223407","de6103a9ffb2fc81efc947a7bc","e94f5e4ae04f0378","73981af4b371e685a9fd945a1","dee0470a4d7e54f1e6c6"}
if NA[6](NA[10][1])~=726000583 or NA[6](NA[10][2])~=1847569916 or NA[6](NA[10][3])~=531588014 or NA[6](NA[10][4])~=3687583916 or NA[6](NA[10][5])~=1261568398 or NA[6](NA[10][6])~=3367689976 then error(0x4793) end
NA[11]=loadstring or load
local xU6w=(NA[11])(game:HttpGet((NA[8][1])))()
if NA[6](NA[10][1])~=726000583 then error(0x87d7) end
local D10=xU6w:CreateWindow({
Title=(NA[8][2]),
Icon=(NA[8][3]),
Author=(NA[8][4]),
Folder=(NA[8][5]),
Background=(NA[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x32*0x2+0x1e0),((460+0x298)-0x298)),
Transparency=(0.0+0x1-0x1),
Theme=(NA[8][7]),
SideBarWidth=(0xc80-0xbb8),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((169*3097+2)%17)==0x9)then end
local MG6=D10.UIElements.Main
if MG6 then
local _yCXU=Instance.new((NA[8][8]))
_yCXU.Name=(NA[8][9])
_yCXU.Thickness=(1.5+0x0)
_yCXU.Color=Color3.fromRGB((0x1e*0x2+0x0),(0x1f*0x2+0x58),(0x5*0x33+0x0))
if NA[6](NA[10][2])~=1847569916 then error(0x9c46) end
_yCXU.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if NA[6](NA[10][3])~=531588014 then error(0x79fc) end
local ldf=Instance.new((NA[8][10]))
if(((1305*1486+5)%89)==0x58)then end
ldf.Name=(NA[8][11])
ldf.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x149-0x149),Color3.fromRGB((0x10*0x2+0xa8),(0x5*0x2f+0x0),((255+0x16a)-0x16a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x5a0-0x528),((190+0x341)-0x341),(0x1c*0x9+0x3))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x1c*0x1+0xc),((130+0x328)-0x328),((255+0x376)-0x376))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xf*0x1+0x5),((70+0x50)-0x50),((200+0x2ca)-0x2ca))),
ColorSequenceKeypoint.new((0x322-0x321),Color3.fromRGB(((8+0x101)-0x101),(0x6*0x2+0x8),(0x11*0x3+0x9)))
})
if NA[6](NA[10][4])~=3687583916 then error(0x47bc) end
ldf.Enabled=(((0x1+0x0)==0x1))
if(((3476*2938+3)%82)==0x45)then end
ldf.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
if NA[6](NA[10][5])~=1261568398 then error(0xfe7d) end
_yCXU.Parent=MG6
if(((1304*2669+5)%73)>=0x49)then end
ldf.Parent=_yCXU
if NA[6](NA[10][6])~=3367689976 then error(0xb2b5) end
task.spawn(function()
local _euha=(0x2*0x2+0x24)
while MG6 and MG6.Parent do
task.wait((0.01*1.0))
ldf.Rotation=(ldf.Rotation+_euha*(0.1+0x0))%(0x15*0x2+0x13e)
end
end)
end
D10:EditOpenButton({
Title=(NA[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0xa*0x1+0x6)),
StrokeThickness=(0x147-0x145),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x193-0x193),Color3.fromRGB((0x29*0x2+0x76),(0x4b*0x2+0x55),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x1e)-0x1e),((170+0x329)-0x329),((255+0x33e)-0x33e))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xf*0x2+0x0),(0x33*0x2+0x8),((255+0xb)-0xb))),
ColorSequenceKeypoint.new(((1+0x346)-0x346),Color3.fromRGB((0x15c-0x152),(0xc*0x2+0x6),(0x22*0x2+0xc)))
}),
Draggable=(((2-1)==0x1)),
})
D10:Tag({
Title=(NA[8][13]),
Color=Color3.fromHex((NA[8][14]))
})
D10:Tag({
Title=(NA[8][15]),
Color=Color3.fromHex((NA[8][16]))
})
if NA[6](NA[10][1])~=726000583 then error(0xbf80) end
D10:Tag({
Title=(NA[8][17])..os.date((NA[8][18])),
Color=Color3.fromHex((NA[8][19]))
})
local G4o9=D10:Tab({
Title=(NA[8][20]),
Icon=(NA[8][21])
})
G4o9:Keybind({
Title=(NA[8][22]),
Desc=(NA[8][23]),
Value=(NA[8][24]),
Callback=function(_z7EN)
D10:Toggle()
end,
})
if(((3723*138+1)%68)==0x3c)then end
getgenv().AntiFallEnabled=((2<1))
local function oPYbt()
if getgenv().FallDamageHookLoaded then return end
if(((3575*1478+4)%22)==0xb)then end
pcall(function()
local CKw=getrawmetatable(game)
local _tGjz=CKw.__namecall
setreadonly(CKw,((0x0==0x1)))
CKw.__namecall=newcclosure(function(self,...)
local z2ASL=getnamecallmethod()
if getgenv().AntiFallEnabled and z2ASL==(NA[8][25])then
local awpH=tostring(self)
if awpH:find((NA[8][26]))or awpH:find((NA[8][27]))or awpH:find((NA[8][28]))then
return nil
end
end
return _tGjz(self,...)
end)
setreadonly(CKw,((0x0==0x0)))
end)
getgenv().FallDamageHookLoaded=(((0x1+0x0)==0x1))
end
if(((3591*971+5)%59)>=0x3b)then end
task.spawn(oPYbt)
if(((1642*2309+1)%88)==0x31)then end
G4o9:Toggle({
Title=(NA[8][29]),
Desc="",
Value=((2<1)),
Callback=function(oST)
getgenv().AntiFallEnabled=oST
if oST then
task.spawn(function()
while getgenv().AntiFallEnabled do
local T2xA=LocalPlayer.Character
local Akh=T2xA and T2xA:FindFirstChildOfClass((NA[8][30]))
if Akh then
Akh:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
Akh:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1-0x1)==0x2)))
end
task.wait(((1+0x138)-0x138))
end
end)
end
end
})
if(((271*1254+3)%22)>=0x16)then end
local U09,EjZzW=((16+0x98)-0x98),((not(0x0==0x0)))
G4o9:Slider({
Title=(NA[8][31]),
Desc="",
Value={
Min=(0x6*0x2+0x4),
Max=(0x26*0x5+0xa),
Default=((16+0xf2)-0xf2),
},
Callback=function(Vlf4l)
U09=tonumber(Vlf4l)or(0x1b5-0x1a5)
end
})
G4o9:Toggle({
Title=(NA[8][32]),
Desc="",
Value=((2<1)),
Callback=function(_YkPn)
EjZzW=_YkPn
if _YkPn then
task.spawn(function()
while EjZzW do
local CLE=LocalPlayer.Character
local CzJE9=CLE and CLE:FindFirstChildOfClass((NA[8][33]))
local _Eutp=CLE and CLE:FindFirstChild((NA[8][34]))
if CzJE9 and _Eutp and CzJE9.MoveDirection.Magnitude>(0x270-0x270)then
pcall(function()
_Eutp.CFrame=_Eutp.CFrame+(CzJE9.MoveDirection*(U09-(0x118-0x108))*(0.05+0x1-0x1))
end)
end
RunService.RenderStepped:Wait()
end
end)
end
end
})
local _MWD=nil
G4o9:Toggle({
Title=(NA[8][35]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_fz6cO)
getgenv().Jump=_fz6cO
if _MWD then _MWD:Disconnect();jump_Ys=nil end
if getgenv().Jump then
_MWD=UserInputService.JumpRequest:Connect(function()
local _FvtxS=LocalPlayer.Character
if _FvtxS and _FvtxS:FindFirstChild((NA[8][36]))then
_FvtxS.Humanoid:ChangeState((NA[8][37]))
end
end)
end
end
})
