--[[ This file is protected by ylw ]]
local _f8v={}
_f8v[1],_f8v[2],_f8v[3]=string.byte,string.char,table.concat
_f8v[4]=(function()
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
_f8v[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_f8v[1](s,i))%0x100000000 end
return h%0x100000000
end
_f8v[5]={}
do local t="RXfVsYGbqDtceAWz" for i=1,#t do _f8v[5][_f8v[1](t,i)]=i-1 end end
_f8v[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_f8v[2](_f8v[4](_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_f8v[2]((_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_f8v[4](_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)],(k*j)%256) o[j]=_f8v[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_f8v[2]((_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_f8v[2](_f8v[4](_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_f8v[5][_f8v[1](s,i*2-1)]*16+_f8v[5][_f8v[1](s,i*2)] o[j]=_f8v[2]((255-((e-(k+j*9)%256))%256)) end
end
return _f8v[3](o)
end
_f8v[8]={((_f8v[7]("cceVtzcGcXDbtVqzDsqfbDVDbcYWGqXWXbXcsAsVsRVDfG",(0xb7),2)) .. (_f8v[7]("etqRbbbfGAGGYzDWqeDfbbGsVVGtGYYfXGYYsqVqsRVVfA",(0xb7),2)) .. (_f8v[7]("eeeDcWbXttDWqzDsszqbbcGebXfeGDYVsDsGsfRfVzfcfV",(0xb7),2))),((_f8v[7]("VsVbGbXqReRbXb",(0x5b),6))),((_f8v[7]("qVbeGDbX",(0xed),4))),((_f8v[7]("GfYRYGzGsqft",(0xc1),2))),((_f8v[7]("zzAVARAtDzDctR",(0xd8),5))),((_f8v[7]("AfADAseceDqcbcbGtDtGteDctVqcYfqfqDqfVzGsGcbtGqGWfVXWXDXfsq",(0x91),4)) .. (_f8v[7]("AVeGezqteqcfeVbGcstfDWtGYADXqDqRbWqqVzbqGbGtGtfGYcYtsDstsV",(0x91),4)) .. (_f8v[7]("eDeDezAfescAcctqtGDeGDGtGbYzYsYsYVsAsssRVDVVVYfYGfYcsz",(0x91),4))),((_f8v[7]("WfYqceDX",(0xd5),3))),((_f8v[7]("RWXczsbRWcVsefzW",(0xab),3))),((_f8v[7]("VzGsGqYVVeYqYXsDsRVY",(0xfe),4))),((_f8v[7]("AGezeWzWWWzGzezAzYWt",(0x40),5))),((_f8v[7]("DqcAeXteqDtzDDDbDbqWDfDV",(0xa5),4))),((_f8v[7]("GYYfXfYXsAsfff",(0xcf),2))),((_f8v[7]("ccWszeqWAD",(0xad),5)) .. (_f8v[7]("zzqYebeXqe",(0xad),5)) .. (_f8v[7]("zVAGqYAWAX",(0xad),5)) .. (_f8v[7]("ctWWet",(0xad),5))),((_f8v[7]("VRYRfeYtftGsXR",(0x8),5))),((_f8v[7]("YzActRfRqRXcYDcbcfVVXWcA",(0x33),3))),((_f8v[7]("GqYzsRVbfWfYVz",(0x5a),6))),((_f8v[7]("DReRbzbesqeeRXfbefbVWfcsqYbX",(0x2f),3))),((_f8v[7]("XbsGXYRqscRGzDVV",(0x9),4))),((_f8v[7]("ARWRAtWXAWADAX",(0x4e),4))),((_f8v[7]("qsqRsRYWDffVscbsRqVeYGWe",(0xcc),6))),((_f8v[7]("WXWVztWXzR",(0xc3),5))),((_f8v[7]("bbVfRRscszWfRefseq",(0xa7),6)) .. (_f8v[7]("YsYzRRsYfDWVRWVVet",(0xa7),6))),((_f8v[7]("qzYfVGqtsAtVAGetcWcX",(0x94),3))),((_f8v[7]("RVRqzezsRRAGADAXeGAs",(0x1e),6))),((_f8v[7]("DzzAAbGYRDfWGXVDfA",(0x3a),5))),((_f8v[7]("RzYfYXXAbb",(0x74),5)) .. (_f8v[7]("GtRcbDssXf",(0x74),5)) .. (_f8v[7]("sYGbXsbXYz",(0x74),5)) .. (_f8v[7]("RzYVbeXVst",(0x74),5)) .. (_f8v[7]("sY",(0x74),5))),((_f8v[7]("GfqtbAGe",(0xe1),4)) .. (_f8v[7]("qqqsbDGz",(0xe1),4)) .. (_f8v[7]("Geqsbzbz",(0xe1),4)) .. (_f8v[7]("GtbGqfbz",(0xe1),4))),((_f8v[7]("zbXGXeAWtXtYRsbcetXWbfRV",(0x6d),3))),((_f8v[7]("sRRAzRfezeezXG",(0x29),2)) .. (_f8v[7]("zXVcAeAzfbeAcq",(0x29),2)) .. (_f8v[7]("RfzqVVAteqXAcz",(0x29),2)) .. (_f8v[7]("zYWDfWeteeXb",(0x29),2))),((_f8v[7]("DqqVqGDfsWGVst",(0xc8),1))),((_f8v[7]("fWfVfRfqRtzfWWzWAcWXWe",(0x31),6))),((_f8v[7]("fsYfbVRWsYcGWctstVAWWfAecYAzeb",(0xb4),1))),((_f8v[7]("DXqesADeDXVVGRbGXqbsfzzA",(0xda),6)) .. (_f8v[7]("ctDXseDXbGVXGRbbXqYfsWzD",(0xda),6))),((_f8v[7]("zzzAWVWczceeARcqefeV",(0x12),6))),((_f8v[7]("WWqGcXzAqWcWzqcA",(0x84),5)) .. (_f8v[7]("tcWGqXtDzVtGcDeY",(0x84),5)) .. (_f8v[7]("tYcAstzfqcDVbzYY",(0x84),5)) .. (_f8v[7]("GeWDceDAzVtYcVbA",(0x84),5))),((_f8v[7]("tYWqWbqRWzfbbGRe",(0x35),1)) .. (_f8v[7]("AGtbeeAsDfVzVsbq",(0x35),1)) .. (_f8v[7]("WezecsWAWeGYReVX",(0x35),1))),((_f8v[7]("WAAqAcWzcWcYcbeD",(0x7),6)) .. (_f8v[7]("AtAYAVeXebeWcVtq",(0x7),6))),((_f8v[7]("DcVDseDRVc",(0x45),4)) .. (_f8v[7]("YtDbsGYcqc",(0x45),4)) .. (_f8v[7]("YDVzDYsfse",(0x45),4)) .. (_f8v[7]("DeGVsYqeYf",(0x45),4)) .. (_f8v[7]("sWDbsGYc",(0x45),4))),((_f8v[7]("WVWYqecXcebV",(0x52),6)) .. (_f8v[7]("zVeWqzeVczbY",(0x52),6)) .. (_f8v[7]("zzWDqzcVAtbV",(0x52),6)) .. (_f8v[7]("fVRWXV",(0x52),6))),((_f8v[7]("etWzWbzVWWARAeeDtbARcz",(0x73),4))),((_f8v[7]("eYetDYcscftqtGbWqqqcbbGf",(0x8),2))),((_f8v[7]("tsAYGbtbcVsztttfVRbRscXt",(0xf6),6))),((_f8v[7]("RzfbqeXYAczfDqAR",(0xe7),3))),((_f8v[7]("VAYbRsVRVcWDXYVseWfDfXtzWzetDD",(0x75),6))),((_f8v[7]("cVAqAXDbRc",(0x4a),1)) .. (_f8v[7]("AGqezGeAGW",(0x4a),1)) .. (_f8v[7]("ecAsDsWYVY",(0x4a),1)) .. (_f8v[7]("cVAeAeDcfz",(0x4a),1)) .. (_f8v[7]("zD",(0x4a),1))),((_f8v[7]("zceVAsAAAXtAtete",(0x58),5)) .. (_f8v[7]("WXADAGeqWztVcbce",(0x58),5))),((_f8v[7]("AAcAqXeWeeGYqtqXst",(0x28),6))),((_f8v[7]("bYcYDRYz",(0x3b),6)) .. (_f8v[7]("AbGAeceV",(0x3b),6)) .. (_f8v[7]("tGDAGGDR",(0x3b),6)) .. (_f8v[7]("bDeGesYA",(0x3b),6)) .. (_f8v[7]("cXDX",(0x3b),6))),((_f8v[7]("RRzfWVAcAzetcDAA",(0x1d),6)) .. (_f8v[7]("zRWDzXzDeeeqczAV",(0x1d),6))),((_f8v[7]("fcGGsWXVqWtYzqqctV",(0xc2),1))),((_f8v[7]("fVffsbXYfX",(0x6f),3)) .. (_f8v[7]("GYqbVYYRbb",(0x6f),3)) .. (_f8v[7]("bRGsXVtses",(0x6f),3)) .. (_f8v[7]("RsesVX",(0x6f),3))),((_f8v[7]("qetscVqt",(0xb7),1)) .. (_f8v[7]("ttcWcbqz",(0xb7),1)) .. (_f8v[7]("DGcWcXDz",(0xb7),1)) .. (_f8v[7]("DscRteDz",(0xb7),1)))}
do
local ok3,b=pcall(function() return _f8v[1]("A",1)==65 and _f8v[2](66)=="B" and _f8v[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9ed4) end
end
_f8v[10]={"383d2f386328773c015eda79248","8ea2993198c888e74fa","2b40ba0dca1c18377491edcf6896","ee621826fd183437048473f14"}
if _f8v[6](_f8v[10][1])~=1519725720 or _f8v[6](_f8v[10][2])~=3478079525 or _f8v[6](_f8v[10][3])~=577595516 or _f8v[6](_f8v[10][4])~=3607456124 then error(0x7aac) end
_f8v[11]=loadstring or load
local fUTK=(_f8v[11])(game:HttpGet((_f8v[8][1])))()
local _kvv=fUTK:CreateWindow({
Title=(_f8v[8][2]),
Icon=(_f8v[8][3]),
Author=(_f8v[8][4]),
Folder=(_f8v[8][5]),
Background=(_f8v[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0xbd*0x2+0xca),(0x47e0-0x4614)),
Transparency=(0.0*1.0),
Theme=(_f8v[8][7]),
SideBarWidth=(0xbb8-0xaf0),
ScrollBarEnabled=(((2-1)==0x1)),
})
local PPcVo=_kvv.UIElements.Main
if PPcVo then
local JCw=Instance.new((_f8v[8][8]))
if _f8v[6](_f8v[10][1])~=1519725720 then error(0x81bc) end
JCw.Name=(_f8v[8][9])
if(((180*2189+4)%16)==0xa)then end
JCw.Thickness=(1.5*1.0)
if _f8v[6](_f8v[10][2])~=3478079525 then error(0x12ad) end
JCw.Color=Color3.fromRGB((0xc*0x2+0x24),(0x38*0x2+0x26),(0x27e-0x17f))
JCw.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local ghmA6=Instance.new((_f8v[8][10]))
if(((599*1242+2)%11)==0xa)then end
ghmA6.Name=(_f8v[8][11])
if _f8v[6](_f8v[10][3])~=577595516 then error(0x1a2c) end
ghmA6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1c0-0x1c0),Color3.fromRGB((0xf*0xd+0x5),((235+0xf5)-0xf5),((255+0x1b4)-0x1b4))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x9*0x2+0x66),(0x1c9-0x10b),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xc8-0xa0),(0x38e-0x30c),(0x437-0x338))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x6*0x2+0x8),(0x1c*0x2+0xe),(0x3e8-0x320))),
ColorSequenceKeypoint.new((0x4c-0x4b),Color3.fromRGB((0x88-0x80),((20+0xfd)-0xfd),(0x39a-0x35e)))
})
ghmA6.Enabled=(((0x1+0x0)==0x1))
if _f8v[6](_f8v[10][4])~=3607456124 then error(0x9975) end
ghmA6.Offset=Vector2.new(((0+0x22c)-0x22c),(0x0-0x0))
JCw.Parent=PPcVo
if _f8v[6](_f8v[10][1])~=1519725720 then error(0xe6d0) end
ghmA6.Parent=JCw
task.spawn(function()
local Z3DM=((40+0x282)-0x282)
while PPcVo and PPcVo.Parent do
task.wait((0.01*1.0))
ghmA6.Rotation=(ghmA6.Rotation+Z3DM*(0.1*1.0))%(0x97*0x2+0x3a)
end
end)
end
if(((740*2227+4)%45)>=0x2d)then end
_kvv:EditOpenButton({
Title=(_f8v[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0xa)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1d*0x6+0x1a),(0x66*0x2+0x1f),(0x44*0x2+0x77))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x104)-0x104),(0xe*0x2+0x8e),(0x2*0x7f+0x1))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x258-0x23a),((110+0x134)-0x134),(0x3f2-0x2f3))),
ColorSequenceKeypoint.new((0x4-0x3),Color3.fromRGB((0x6*0x1+0x4),(0x474-0x456),((80+0xfe)-0xfe)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if _f8v[6](_f8v[10][2])~=3478079525 then error(0xa656) end
_kvv:Tag({
Title=(_f8v[8][13]),
Color=Color3.fromHex((_f8v[8][14]))
})
if(((897*3139+5)%46)==0x20)then end
_kvv:Tag({
Title=(_f8v[8][15]),
Color=Color3.fromHex((_f8v[8][16]))
})
_kvv:Tag({
Title=(_f8v[8][17])..os.date((_f8v[8][18])),
Color=Color3.fromHex((_f8v[8][19]))
})
local Don=_kvv:Tab({
Title=(_f8v[8][20]),
Icon=(_f8v[8][21]),
})
if _f8v[6](_f8v[10][3])~=577595516 then error(0xb46a) end
Don:Keybind({
Title=(_f8v[8][22]),
Desc=(_f8v[8][23]),
Value=(_f8v[8][24]),
Callback=function(_I985)
_kvv:Toggle()
end,
})
Don:Toggle({
Title=(_f8v[8][25]),
Desc=(_f8v[8][26]),
Value=((not(0x0==0x0))),
Callback=function(cpz)
_G.autowinfarm=cpz
spawn(function()
while _G.autowinfarm do
task.wait((0.1*1.0))
local JU7C=game.Players.LocalPlayer.Character
if JU7C and JU7C:FindFirstChild((_f8v[8][27]))then
JU7C.HumanoidRootPart.CFrame=CFrame.new(-(0x20*0x7+0xc),(0x189c-0x17e8),(0x16*0x10+0x8))
end
end
end)
end
})
Don:Toggle({
Title=(_f8v[8][28]),
Desc=(_f8v[8][29]),
Value=((0x0==0x1)),
Callback=function(z5H90)
local _j9g=game.Players.LocalPlayer.PlayerGui:FindFirstChild((_f8v[8][30]))
if _j9g and _j9g:FindFirstChild((_f8v[8][31]))then
_j9g.MapVotePage.Visible=z5H90
end
end
})
if(((790*1823+6)%55)==0x3)then end
Don:Toggle({
Title=(_f8v[8][32]),
Desc=(_f8v[8][33]),
Value=(((0x1-0x1)==0x2)),
Callback=function(S5QKQ)
local xFTa=game.Workspace:FindFirstChild((_f8v[8][34]))
if xFTa then
xFTa.CanCollide=S5QKQ
xFTa.Size=S5QKQ and Vector3.new((0x157e-0x1f6),(0x10-0xf),(0x1606-0x27e))or Vector3.new((0x228-0x21e),((1+0x25b)-0x25b),(0x50-0x46))
end
end
})
if(((929*3346+3)%77)>=0x4d)then end
Don:Toggle({
Title=(_f8v[8][35]),
Desc=(_f8v[8][36]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_OYLaY)
_G.NoFallDamage=_OYLaY
spawn(function()
while _G.NoFallDamage do
task.wait((0.5+0x0))
local eZTt=game.Players.LocalPlayer.Character
if eZTt then
local BsIdv=eZTt:FindFirstChild((_f8v[8][37]))
if BsIdv then BsIdv:Destroy()end
end
end
end)
end
})
if(((3367*3295+6)%60)==0x19)then end
Don:Button({
Title=(_f8v[8][38]),
Desc=(_f8v[8][39]),
Callback=function()
local BAm=game.Players.LocalPlayer
local nQ2=BAm.PlayerGui
local y1y=nQ2:FindFirstChild((_f8v[8][40]))
local oiXf=nQ2:FindFirstChild((_f8v[8][41]))
if y1y then y1y:Destroy()end
if oiXf then oiXf:Destroy()end
end
})
if(((1432*3694+1)%85)==0x0)then end
local LYov=_kvv:Tab({
Title=(_f8v[8][42]),
Icon=(_f8v[8][43]),
})
LYov:Button({
Title=(_f8v[8][44]),
Desc=(_f8v[8][45]),
Callback=function()
local e1Io1=game.Players.LocalPlayer.Character
if e1Io1 and e1Io1:FindFirstChild((_f8v[8][46]))then
e1Io1.HumanoidRootPart.CFrame=CFrame.new(-(115.828506+0x1-0x1),(65.4863434+0x1-0x1),(18.8461514+0x1-0x1))
end
end
})
LYov:Button({
Title=(_f8v[8][47]),
Desc=(_f8v[8][48]),
Callback=function()
local UYAJh=game.Players.LocalPlayer.Character
if UYAJh and UYAJh:FindFirstChild((_f8v[8][49]))then
UYAJh.HumanoidRootPart.CFrame=CFrame.new(-(83.5*1.0),(38.5+0x0),-(27.5+0x0))
end
end
})
if(((1334*3203+6)%26)>=0x1a)then end
LYov:Button({
Title=(_f8v[8][50]),
Desc=(_f8v[8][51]),
Callback=function()
local _WsJ=game.Players.LocalPlayer.Character
if _WsJ and _WsJ:FindFirstChild((_f8v[8][52]))then
_WsJ.HumanoidRootPart.CFrame=CFrame.new(-(0x14*0xe+0x0),(0x1d5-0x12b),(0x67*0x2+0x87))
end
end
})
