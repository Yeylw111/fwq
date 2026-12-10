--[[ This file is protected by ylw ]]
local wq={}
wq[1],wq[2],wq[3]=string.byte,string.char,table.concat
wq[4]=(function()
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
wq[6]=function(s)
local h=0
for i=1,#s do h=(h*131+wq[1](s,i))%0x100000000 end
return h%0x100000000
end
wq[5]={}
do local t="WVczGteRsbfAXYqD" for i=1,#t do wq[5][wq[1](t,i)]=i-1 end end
wq[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=wq[2](wq[4](wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=wq[2]((wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=wq[4](wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)],(k*j)%256) o[j]=wq[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=wq[2]((wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=wq[2](wq[4](wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=wq[5][wq[1](s,i*2-1)]*16+wq[5][wq[1](s,i*2)] o[j]=wq[2]((255-((e-(k+j*9)%256))%256)) end
end
return wq[3](o)
end
wq[8]={((wq[7]("YqARfGfYbbXYcAzqeXGfGDeAztze",(0xa9),1)) .. (wq[7]("XcfAftADbDsGeVezRYGGtezVzRzV",(0xa9),1)) .. (wq[7]("XcqYAzAcsRYstYRGeRGRGDRGezeq",(0xa9),1)) .. (wq[7]("bbqqDDfDsDbVRRzqReGqtbcVcVRW",(0xa9),1)) .. (wq[7]("YAfcAbAzXtbfetRsRWWtGXzYce",(0xa9),1))),((wq[7]("VVWtWfWWGbztWf",(0xad),5))),((wq[7]("YGYRXcYs",(0x4f),5))),((wq[7]("stRzRbVbeAGY",(0xe4),2))),((wq[7]("eftecbcARfzqVV",(0x19),1))),((wq[7]("WXbefGXfXtAqbbVctXccsGADDteDGbDzYX",(0x5a),3)) .. (wq[7]("YYtcAWDfWGbqcXbRzbXzWVYfttzqbAGesX",(0x5a),3)) .. (wq[7]("eXAebWVqftRqXsYcfXccGVRfbGGDDXXzGX",(0x5a),3)) .. (wq[7]("WDqetWVftGYqfbRceXctcWefYGAqbsGeAX",(0x5a),3)) .. (wq[7]("sXGeGVWqWVVAqYYRebtzqtGDXVWAbYXRGb",(0x5a),3))),((wq[7]("eAtzGRtz",(0x16),5))),((wq[7]("sYsXsbstsWtsGRGX",(0xf0),2))),((wq[7]("AsYYqVXXAtYVXfXcAbfq",(0x85),4))),((wq[7]("tqGRteeeReRqRGGtGYtc",(0x84),5))),((wq[7]("WDqGqfqWReDXszcfGqstGfec",(0x46),3))),((wq[7]("RYbVbWsszYRVRs",(0xca),4))),((wq[7]("WfWGAfDGYYbXYXqqsz",(0x61),6)) .. (wq[7]("WsVfAsYqYtbqXtXGsG",(0x61),6))),((wq[7]("DqeeWGXstczcbb",(0xab),3))),((wq[7]("AeVfsGWfqWDVeqfRGfszqsAR",(0xc9),3))),((wq[7]("szqADXsVbcYVYq",(0x93),1))),((wq[7]("qqWVRGtWbAeVzAszczVseYVGzRts",(0x6c),2))),((wq[7]("ceqeYfsfqcYeXYDq",(0xac),3))),((wq[7]("sDsVDVbWftfsAs",(0x9f),1))),((wq[7]("WVDbqtDcYzYRAG",(0x5d),2))),((wq[7]("etGDtzVzcezGzDctcXzR",(0x9a),5))),((wq[7]("AYbAsfbRbAfAbqsXRReYeGeD",(0xf3),5))),((wq[7]("DsXbfcfe",(0xa0),1)) .. (wq[7]("qGYGARfV",(0xa0),1)) .. (wq[7]("Ybqbfcfe",(0xa0),1)) .. (wq[7]("YAYzfGAV",(0xa0),1))),((wq[7]("GGtctetzGD",(0xd),4)) .. (wq[7]("GDttcYGYGf",(0xd),4)) .. (wq[7]("eztYzVGWGs",(0xd),4)) .. (wq[7]("GDtWGbtV",(0xd),4))),((wq[7]("esReRXRzeAeWtbeRtz",(0xe5),4)) .. (wq[7]("RfeGsWReRGtqtDts",(0xe5),4))),((wq[7]("zzWAqXqtqbqtqGDG",(0xbc),5))),((wq[7]("WeDVqWWG",(0x44),6)) .. (wq[7]("WzDtqeYq",(0x44),6)) .. (wq[7]("DzqDqeDf",(0x44),6)) .. (wq[7]("DzqXDGDX",(0x44),6))),((wq[7]("qfbtRezDssbcXWtqRqYGRcRf",(0x4),3))),((wq[7]("ceVDctcW",(0xa5),2))),((wq[7]("eqbsAWtG",(0x33),6)) .. (wq[7]("bfesAzAR",(0x33),6)) .. (wq[7]("fzXstDAA",(0x33),6)) .. (wq[7]("RVAebftG",(0x33),6)) .. (wq[7]("fVfX",(0x33),6))),((wq[7]("bzVGsecsRbfYWqtWtcGR",(0x62),3))),((wq[7]("DsDYDVqbDtXAXqXeAAXb",(0x13),6))),((wq[7]("WAtcGGWAeetAVYRReRVAsXbV",(0xf0),5))),((wq[7]("sYqzbsGDDGcfDz",(0xf6),3))),((wq[7]("ecWtcsGzzRtbzRtfetVqssAX",(0x77),1))),((wq[7]("XXDeYeYX",(0x7d),1))),((wq[7]("VDWAWzWGWWYW",(0x83),2))),((wq[7]("WfcbcRcVVDVXWGWXWY",(0x3a),4))),((wq[7]("zcbXsGWY",(0x49),3))),((wq[7]("AbRGRqRsts",(0xe9),1))),((wq[7]("zfteGDGVGVztVDctcAcDVf",(0x14),4))),((wq[7]("XzXXXXYGAzfRAqAqbzRVeeGAGXtYct",(0x86),1))),((wq[7]("bYbsbcsRRAbGectqeWtzGqzezecfGz",(0x8b),6))),((wq[7]("tWeYtYtbtA",(0xf8),4))),((wq[7]("YRDbqsDADVXtYtYq",(0x49),5))),((wq[7]("zGzccfVecD",(0x74),6))),((wq[7]("zYqzDeqYYAqDqzqW",(0xbe),5))),((wq[7]("qzYqYsXYXVYffsfGfebbbGRXRXRWsb",(0xd1),6))),((wq[7]("tcGGzXGWVR",(0xc3),2))),((wq[7]("stRqsesqRWtbecRs",(0xb2),6))),((wq[7]("WfctcbztzD",(0xa2),5))),((wq[7]("XbDYqYYe",(0x4b),5))),((wq[7]("VWfYYAWVfAXWDcsYsXqtsRfz",(0xd0),4))),((wq[7]("GzRsGetAeGWccfWfVeqVqV",(0x3),1))),((wq[7]("ResetXbqVWXtGGfbefXYqcGz",(0xcd),3))),((wq[7]("YWqzqtqWfDXVqVDbDtDfYc",(0xc0),5)))}
do
local ok3,b=pcall(function() return wq[1]("A",1)==65 and wq[2](66)=="B" and wq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x179c) end
end
wq[10]={"c9eea878099a33","c994169a0782b51b1205aa761","642685a965345e16836","ec4064f815bbe2e45af7015225"}
if wq[6](wq[10][1])~=1878230871 or wq[6](wq[10][2])~=862087345 or wq[6](wq[10][3])~=3988372187 or wq[6](wq[10][4])~=2353081504 then error(0x16b5) end
wq[11]=loadstring or load
local _DfrM=(wq[11])(game:HttpGet((wq[8][1])))()
local a08=_DfrM:CreateWindow({
Title=(wq[8][2]),
Icon=(wq[8][3]),
Author=(wq[8][4]),
Folder=(wq[8][5]),
Background=(wq[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x1fb8-0x1d74),(0x45*0x2+0x142)),
Transparency=(0.0+0x0),
Theme=(wq[8][7]),
SideBarWidth=((200+0x30b)-0x30b),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((4012*2872+2)%21)==0x2)then end
local eTN6=a08.UIElements.Main
if eTN6 then
local _Xly=Instance.new((wq[8][8]))
_Xly.Name=(wq[8][9])
if(((2089*2295+6)%95)==0x43)then end
_Xly.Thickness=(1.5*1.0)
_Xly.Color=Color3.fromRGB((0x78-0x3c),(0x13ec-0x1356),(0x2a*0x2+0xab))
if(((1039*1025+3)%50)==0x31)then end
_Xly.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _XBzPT=Instance.new((wq[8][10]))
if wq[6](wq[10][1])~=1878230871 then error(0x1000) end
_XBzPT.Name=(wq[8][11])
if(((3953*2357+2)%60)==0x38)then end
_XBzPT.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1900-0x1838),(0x497-0x3ac),((255+0x202)-0x202))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x10*0x2+0x58),(0x18*0x7+0x16),(0x3b3-0x2b4))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x26b)-0x26b),(0x6*0x2+0x76),(0x77*0x2+0x11))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x23a-0x226),(0xaaa-0xa64),((200+0x77)-0x77))),
ColorSequenceKeypoint.new((0x19b-0x19a),Color3.fromRGB((0x5*0x1+0x3),(0x3*0x2+0xe),(0x18*0x2+0xc)))
})
_XBzPT.Enabled=((not(0x1==0x0)))
if(((1893*3635+3)%84)>=0x54)then end
_XBzPT.Offset=Vector2.new((0xd6-0xd6),(0x12a-0x12a))
_Xly.Parent=eTN6
_XBzPT.Parent=_Xly
task.spawn(function()
local VuM2F=(0x168-0x140)
while eTN6 and eTN6.Parent do
task.wait((0.01+0x0))
_XBzPT.Rotation=(_XBzPT.Rotation+VuM2F*(0.1+0x1-0x1))%((360+0xda)-0xda)
end
end)
end
if(((2154*852+6)%55)>=0x37)then end
a08:EditOpenButton({
Title=(wq[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x32d-0x31d)),
StrokeThickness=((2+0x100)-0x100),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x63*0x2+0x2),(0x4*0x3a+0x3),(0x398-0x299))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xa*0x9+0x0),((170+0xbe)-0xbe),(0x21c-0x11d))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x8f)-0x8f),((110+0x1fb)-0x1fb),(0x13*0xd+0x8))),
ColorSequenceKeypoint.new((0xc-0xb),Color3.fromRGB((0x186-0x17c),(0xc*0x2+0x6),(0x690-0x640)))
}),
Draggable=((1<2)),
})
if wq[6](wq[10][2])~=862087345 then error(0xa875) end
a08:Tag({
Title=(wq[8][13]),
Color=Color3.fromHex((wq[8][14]))
})
a08:Tag({
Title=(wq[8][15]),
Color=Color3.fromHex((wq[8][16]))
})
if wq[6](wq[10][3])~=3988372187 then error(0x817d) end
a08:Tag({
Title=(wq[8][17])..os.date((wq[8][18])),
Color=Color3.fromHex((wq[8][19]))
})
local HJvo=game:GetService((wq[8][20]))
local _EWKNX=game:GetService((wq[8][21]))
if(((3728*608+3)%18)>=0x12)then end
local VGk=game:GetService((wq[8][22]))
local _F7L3=game:GetService((wq[8][23]))
local _mDCly=game:GetService((wq[8][24]))
if(((89*2384+4)%58)==0x2f)then end
local _qUiZ=game:GetService((wq[8][25]))
local pjY=HJvo.LocalPlayer
local Bn4lA=workspace.CurrentCamera
if wq[6](wq[10][4])~=2353081504 then error(0xd57c) end
local _e70d,QcvaP,_F5Ba
if wq[6](wq[10][1])~=1878230871 then error(0x2488) end
function updateCharacter()
if wq[6](wq[10][2])~=862087345 then error(0x390c) end
_e70d=pjY.Character or pjY.CharacterAdded:Wait()
QcvaP=_e70d:WaitForChild((wq[8][26]))
_F5Ba=_e70d:WaitForChild((wq[8][27]))
end
function setupCharacter()
if wq[6](wq[10][3])~=3988372187 then error(0xc9da) end
updateCharacter()
if QcvaP then
QcvaP.Died:Connect(function()
pjY.CharacterAdded:Wait()
setupCharacter()
end)
end
end
pjY.CharacterAdded:Connect(function()
setupCharacter()
end)
setupCharacter()
if wq[6](wq[10][4])~=2353081504 then error(0x7d3a) end
local _vRua=a08:Tab({
Title=(wq[8][28]),
Icon=(wq[8][29]),
})
_vRua:Keybind({
Title=(wq[8][30]),
Desc=(wq[8][31]),
Value=(wq[8][32]),
Callback=function(XdJaB)
a08:Toggle()
end,
})
_vRua:Toggle({
Title=(wq[8][33]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_hnfc)
game:GetService((wq[8][34])).LocalPlayer.PlayerGui.Seed_Shop.Enabled=_hnfc
end
})
if(((2979*2535+6)%54)>=0x36)then end
local cgce=((0x0==0x1))
if(((756*105+6)%56)==0x21)then end
_vRua:Toggle({
Title=(wq[8][35]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(oLO)
cgce=oLO
if oLO then
task.spawn(function()
while cgce and task.wait((0.3+0x0))do
for _rJSZm,FIXCM in ipairs(workspace.Farm:GetChildren())do
if FIXCM.Name==(wq[8][36])and FIXCM:IsA((wq[8][37]))then
local IHl=FIXCM:FindFirstChild((wq[8][38]))
if IHl then
local qHTAn=IHl:FindFirstChild((wq[8][39]))
if qHTAn then
local rq449=qHTAn:FindFirstChild((wq[8][40]))
if rq449 and rq449:IsA((wq[8][41]))and rq449.Value==tostring(pjY.Name)then
local wD4Jp=IHl:FindFirstChild((wq[8][42]))
if wD4Jp then
local function _JLyQ(Urfg)
Urfg.HoldDuration=(0x2e2-0x2e2)
Urfg.RequiresLineOfSight=((2<1))
Urfg.MaxActivationDistance=(0xb*0x2+0x8)
fireproximityprompt(Urfg)
end
for _dpRc,XuAy in ipairs(wD4Jp:GetDescendants())do
if XuAy:IsA((wq[8][43]))then
local Qsum=XuAy.Parent
if Qsum:IsA((wq[8][44]))or Qsum:IsA((wq[8][45]))then
local er7pm=Qsum:IsA((wq[8][46]))and(Qsum.PrimaryPart or Qsum:FindFirstChildWhichIsA((wq[8][47]))).Position or Qsum.Position
if er7pm and(er7pm-_F5Ba.Position).Magnitude<=(0xc*0x2+0x6)then
_JLyQ(XuAy)
end
end
end
end
wD4Jp.DescendantAdded:Connect(function(_GcF)
if _GcF:IsA((wq[8][48]))and cgce then
local _D2l=_GcF.Parent
if _D2l:IsA((wq[8][49]))or _D2l:IsA((wq[8][50]))then
local VIl=_D2l:IsA((wq[8][51]))and(_D2l.PrimaryPart or _D2l:FindFirstChildWhichIsA((wq[8][52]))).Position or _D2l.Position
if VIl and(VIl-_F5Ba.Position).Magnitude<=((30+0x320)-0x320)then
_JLyQ(_GcF)
end
end
end
end)
end
end
end
end
end
end
end
end)
end
end
})
local JjCX6=((not(0x0==0x0)))
_vRua:Toggle({
Title=(wq[8][53]),
Desc="",
Value=((0x0==0x1)),
Callback=function(nZL)
JjCX6=nZL
if nZL then
task.spawn(function()
while JjCX6 and task.wait()do
if not JjCX6 then break end
local k0rQS=workspace.NPCS:FindFirstChild((wq[8][54]))
if _F5Ba and k0rQS and k0rQS.PrimaryPart then
local yGZV=(_F5Ba.Position-k0rQS.PrimaryPart.Position).Magnitude
if yGZV<=(0x84-0x70)then
_qUiZ.GameEvents.Sell_Inventory:FireServer(((not(0x1==0x0))))
end
end
end
end)
end
end
})
local m5HY=(((0x1-0x1)==0x2))
if(((2116*2547+1)%29)==0x1a)then end
_vRua:Toggle({
Title=(wq[8][55]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_NwV)
m5HY=_NwV
if _NwV then
task.spawn(function()
while m5HY and task.wait(((5+0x18d)-0x18d))do
if not m5HY then break end
local LcAil=_F5Ba.CFrame
if LcAil then
_F5Ba.CFrame=workspace.NPCS[(wq[8][56])].PrimaryPart.CFrame
task.wait((0.5+0x1-0x1))
_F5Ba.CFrame=LcAil
end
end
end)
end
end
})
