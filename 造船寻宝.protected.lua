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
do local t="eDfGAqXscVRWYbtz" for i=1,#t do wq[5][wq[1](t,i)]=i-1 end end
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
wq[8]={((wq[7]("ebeAYAeXtVzGRVRfRXbcYtYWYAWD",(0x42),2)) .. (wq[7]("DfefeRzbzstAtYbcbzbRYeYYWcWb",(0x42),2)) .. (wq[7]("bqYtYseXzAzRbzYYVWbfYbWRstWb",(0x42),2)) .. (wq[7]("bGDezRzetbtVRVtXbfYRbecXsbsc",(0x42),2)) .. (wq[7]("DDeteGWXtztGbAbVVAYYYeWDWX",(0x42),2))),((wq[7]("DeDGAGzAtctGzG",(0x37),6))),((wq[7]("DsGfRzVW",(0xcc),3))),((wq[7]("fRGYbtGffefX",(0x33),4))),((wq[7]("qVXbXYXADVAbqA",(0xee),4))),((wq[7]("cGXcqqfAqWqXAGesGAAefYGDDzDXbsbebAeXzYzVzfbz",(0x70),2)) .. (wq[7]("XzXWfWXcqAAYqfecAVfYGXtYfqDeDDeWYVYAWbWXzqtG",(0x70),2)) .. (wq[7]("XWsfXcXGXqqXAAGcGsGffqfRDzbtDXeRzWeeWWzctfbc",(0x70),2)) .. (wq[7]("qYqYqsetDfeAztzVzDtttcbbbDbeYYYGWXbbbW",(0x70),2))),((wq[7]("tRffWcDG",(0x57),3))),((wq[7]("WcWsWAWeRWcGsfss",(0x1b),2))),((wq[7]("AsstXRAVXRGffDezeXDz",(0xf8),1))),((wq[7]("fGGYeXqesRRAeztRcebz",(0x8a),3))),((wq[7]("bGYXWXWGRsVbRssqcYVqcqqA",(0xb),2))),((wq[7]("bDYqYRYecVzqYR",(0x4d),5))),((wq[7]("bzYfYYccbb",(0x2c),1)) .. (wq[7]("VWRGzsYscc",(0x2c),1)) .. (wq[7]("VszeWqbcbq",(0x2c),1)) .. (wq[7]("btYczR",(0x2c),1))),((wq[7]("RAYYWcbXRXbeRY",(0x42),5))),((wq[7]("RRGYqsVRGqXDccAbqAsVGbfs",(0x3a),4))),((wq[7]("DYzqRVYeDzGXDW",(0x29),3))),((wq[7]("ReWGfXefAbDGtbGqbqYRDzYXtVeR",(0x1e),2))),((wq[7]("fDbWbYDqYXYstYWD",(0x85),2))),((wq[7]("tGbfDDGeWeeDsG",(0x41),3))),((wq[7]("eVDGAGDfzzftzWYGDYYbRXec",(0x18),2))),((wq[7]("AAAGGsGW",(0x95),6))),((wq[7]("fzAbXsGqqVstGYqAXceWXfsVetqXse",(0x62),5))),((wq[7]("tVtDzbte",(0xc4),5))),((wq[7]("bqGGfefbDRessA",(0xe9),1))),((wq[7]("sAcWsWctsqsbsV",(0xd7),4))),((wq[7]("btbXbbbY",(0x89),1)) .. (wq[7]("zcYYbVbV",(0x89),1)) .. (wq[7]("YAYYbzYV",(0x89),1)) .. (wq[7]("YXYfYfYV",(0x89),1))),((wq[7]("YVzeztbWYebRbc",(0xcb),5))),((wq[7]("YsWWtGWGtVbcVceffeAbGXfzftXeXA",(0x22),1))),((wq[7]("VzqbGecsARfYsGDzGtXe",(0x71),2)) .. (wq[7]("GsVVqXqRszfcGbXYezGs",(0x71),2)) .. (wq[7]("sfqbczqzDtsYGYDqXAeY",(0x71),2)) .. (wq[7]("fffYGGsbfsGVqY",(0x71),2))),((wq[7]("qqqzqRfq",(0x10),1)) .. (wq[7]("sGAqqtfe",(0x10),1)) .. (wq[7]("AzAqqcGe",(0x10),1)) .. (wq[7]("AbAWAqGe",(0x10),1))),((wq[7]("sfeWfWfRsfsR",(0x8e),1))),((wq[7]("WtcXVRss",(0xcf),1))),((wq[7]("bcYtGDGAGsGRGb",(0x7c),5))),((wq[7]("cDYfzqtfbYtzqbcztDcGXA",(0xe2),3)) .. (wq[7]("VDfXfAtXDcRtcYDtceVfRq",(0xe2),3)) .. (wq[7]("XezeAAsXfbeVqVtWqAWGzA",(0xe2),3))),((wq[7]("YWcYRfRDtWYqVqYDeRsfGA",(0x15),1)) .. (wq[7]("cbYVWAbVWGtVtzVzDXDf",(0x15),1))),((wq[7]("fWbtYYDWtRWsDetebWztVVYXzfccWbtecX",(0xb5),4)) .. (wq[7]("bffVzVzADsWfbzesbXVVzYYAYDttRGVV",(0xb5),4))),((wq[7]("GWqWAczV",(0xdf),3))),((wq[7]("fezGbfDXRcRAesWDWGzGYXVf",(0xbf),4))),((wq[7]("RfRfWXVG",(0xb3),1))),((wq[7]("AGGqszGRGYXcfbzRqAtXbtAezeeqfX",(0x3b),2))),((wq[7]("fVfDGbfe",(0x24),5))),((wq[7]("GYDYeVsXXGqeqb",(0x12),1))),((wq[7]("DftqYAecVRVXzcVfWVtRWssWbWcqcs",(0xcd),4))),((wq[7]("WAWYWAWs",(0xa9),4))),((wq[7]("YGbbYRGsfADDDt",(0xd3),1))),((wq[7]("sfAqfAXczRzXqczfDVAVtzzAGWtqts",(0x6d),4))),((wq[7]("eGeWeWDt",(0x2f),5))),((wq[7]("RAWRWbReRGRXRV",(0xc2),5))),((wq[7]("GfGebXzszfWbtceWRDzzzscqYqReXz",(0x4b),6))),((wq[7]("GsVfYtGR",(0x1c),3))),((wq[7]("GRAfGbGcGGftfV",(0xe4),4))),((wq[7]("WRRYzXRcWVbzRAsDYWqbqqWsXssYVb",(0xb2),2))),((wq[7]("cfsGXzqW",(0xf2),2))),((wq[7]("GeGcGGftfVfADz",(0xee),4))),((wq[7]("tVRYWGzzVVVbzsRqVXYDVeWzbcRYRc",(0x5),5))),((wq[7]("scXVXqqD",(0xe8),2))),((wq[7]("bYGfGqGcGWGtfD",(0xfe),5))),((wq[7]("eYeRWebGttVsYftqsWbVbDqzVzsRAV",(0x25),6))),((wq[7]("AcAsGWGz",(0x99),6))),((wq[7]("fteDbARzcfqqDV",(0x2b),3)))}
do
local ok3,b=pcall(function() return wq[1]("A",1)==65 and wq[2](66)=="B" and wq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7ecb) end
end
wq[10]={"d8d26aff0f9da95e20d","8e7d33840baa","cfd3d52b7d830562b","a289b48729a6220f","8e7d42ef18d06f"}
if wq[6](wq[10][1])~=3850988084 or wq[6](wq[10][2])~=12049996 or wq[6](wq[10][3])~=1718527614 or wq[6](wq[10][4])~=410752837 or wq[6](wq[10][5])~=1120785672 then error(0x23f3) end
wq[11]=loadstring or load
local _USH=(wq[11])(game:HttpGet((wq[8][1])))()
local _FTq=_USH:CreateWindow({
Title=(wq[8][2]),
Icon=(wq[8][3]),
Author=(wq[8][4]),
Folder=(wq[8][5]),
Background=(wq[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x3f70-0x3d2c),(0x15*0x15+0x13)),
Transparency=(0.0+0x1-0x1),
Theme=(wq[8][7]),
SideBarWidth=((200+0x28)-0x28),
ScrollBarEnabled=((0x0==0x0)),
})
if(((1928*1758+1)%28)==0xd)then end
local NrmIZ=_FTq.UIElements.Main
if wq[6](wq[10][1])~=3850988084 then error(0x749a) end
if NrmIZ then
local l7WS=Instance.new((wq[8][8]))
if(((3072*3070+3)%38)==0x6)then end
l7WS.Name=(wq[8][9])
if(((1897*3660+6)%81)>=0x51)then end
l7WS.Thickness=(1.5*1.0)
l7WS.Color=Color3.fromRGB(((60+0x2ba)-0x2ba),(0x6*0x19+0x0),(0x3a*0x2+0x8b))
if(((1000*1093+6)%56)==0x35)then end
l7WS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _kSyDS=Instance.new((wq[8][10]))
_kSyDS.Name=(wq[8][11])
if wq[6](wq[10][2])~=12049996 then error(0xd4e4) end
_kSyDS.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x3-0x3),Color3.fromRGB((0x1c*0x7+0x4),(0x379-0x28e),((255+0x364)-0x364))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x11c-0xa4),((190+0x241)-0x241),(0x30b-0x20c))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x11*0x2+0x6),(0x27*0x3+0xd),(0x35*0x2+0x95))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x84-0x70),(0x207-0x1c1),(0xe*0xe+0x4))),
ColorSequenceKeypoint.new(((1+0x26f)-0x26f),Color3.fromRGB((0xc8-0xc0),(0x271-0x25d),(0x20*0x1+0x1c)))
})
_kSyDS.Enabled=((1<2))
if(((316*805+4)%85)>=0x55)then end
_kSyDS.Offset=Vector2.new((0x376-0x376),(0x1bf-0x1bf))
l7WS.Parent=NrmIZ
_kSyDS.Parent=l7WS
if wq[6](wq[10][3])~=1718527614 then error(0x9e8a) end
task.spawn(function()
local _t9UhF=(0x9*0x2+0x16)
while NrmIZ and NrmIZ.Parent do
task.wait((0.01+0x0))
_kSyDS.Rotation=(_kSyDS.Rotation+_t9UhF*(0.1+0x1-0x1))%(0x7*0x2+0x15a)
end
end)
end
if wq[6](wq[10][4])~=410752837 then error(0x2ee2) end
_FTq:EditOpenButton({
Title=(wq[8][12]),
Icon="",
CornerRadius=UDim.new((0x84-0x84),(0x345-0x335)),
StrokeThickness=(0x222-0x220),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x376-0x376),Color3.fromRGB((0x2e0-0x218),(0x12*0xd+0x1),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x2ab-0x251),(0x110-0x66),((255+0x2fe)-0x2fe))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x384-0x366),(0x7*0x2+0x60),(0x1c9-0xca))),
ColorSequenceKeypoint.new((0x269-0x268),Color3.fromRGB((0x3*0x2+0x4),(0x11*0x1+0xd),((80+0x214)-0x214)))
}),
Draggable=((1<2)),
})
_FTq:Tag({
Title=(wq[8][13]),
Color=Color3.fromHex((wq[8][14]))
})
_FTq:Tag({
Title=(wq[8][15]),
Color=Color3.fromHex((wq[8][16]))
})
_FTq:Tag({
Title=(wq[8][17])..os.date((wq[8][18])),
Color=Color3.fromHex((wq[8][19]))
})
if wq[6](wq[10][5])~=1120785672 then error(0x7241) end
local QEZ=_FTq:Tab({
Title=(wq[8][20]),
Icon=(wq[8][21])
})
if(((2978*1929+3)%27)==0x9)then end
QEZ:Button({
Title=(wq[8][22]),
Icon=(wq[8][23]),
Color=Color3.fromHex((wq[8][24])),
Callback=function()
local _UAp8i=game:GetService((wq[8][25]))
local sHTN=_UAp8i.LocalPlayer
local qgE=sHTN.Character or sHTN.CharacterAdded:Wait()
local _nJ0Z=qgE:WaitForChild((wq[8][26]))
local DdJ={
Vector3.new(-(59.2+0x0),(0.57+0x1-0x1),(1182.52+0x1-0x1)),
Vector3.new(-(54.12*1.0),(8.71+0x0),(1689.17+0x0)),
Vector3.new(-(41.68+0x0),(3.59+0x0),(2519.15*1.0)),
Vector3.new(-(53.87+0x0),(32.09+0x0),(3179.87*1.0)),
Vector3.new(-(60.09+0x0),(14.87*1.0),(4018.43+0x0)),
Vector3.new(-(75.24*1.0),(20.15*1.0),(4773.91*1.0)),
Vector3.new(-(61.26*1.0),(16.5+0x0),(5534.33*1.0)),
Vector3.new(-(58.33*1.0),(14.65+0x0),(6296.06+0x0)),
Vector3.new(-(52.9+0x0),(13.0+0x0),(7157.79+0x0)),
Vector3.new(-(48.33+0x0),(26.1*1.0),(7850.43+0x0)),
Vector3.new(-(64.59+0x1-0x1),(23.17*1.0),(8472.87*1.0)),
Vector3.new(-(47.24+0x0),-(333.2+0x1-0x1),(8726.69+0x0)),
Vector3.new(-(57.57*1.0),-(353.98+0x1-0x1),(9359.17*1.0)),
Vector3.new(-(58.0+0x1-0x1),-(354.7+0x0),(9490.83+0x0))
}
for _pEiWP,t3xVx in ipairs(DdJ)do
local gvM=tick()
while tick()-gvM<(1.5+0x0)do
_nJ0Z.CFrame=CFrame.new(t3xVx)
task.wait()
end
task.wait((0.1*1.0))
end
end
})
local p3dqw=game:GetService((wq[8][27]))
if wq[6](wq[10][1])~=3850988084 then error(0x4595) end
local bb0R=p3dqw.LocalPlayer
local iunJA={
Vector3.new(-(59.2*1.0),(0.57*1.0),(1182.52*1.0)),
Vector3.new(-(54.12*1.0),(8.71*1.0),(1689.17+0x1-0x1)),
Vector3.new(-(41.68+0x0),(3.59*1.0),(2519.15+0x0)),
Vector3.new(-(53.87+0x1-0x1),(32.09+0x1-0x1),(3179.87+0x0)),
Vector3.new(-(60.09+0x1-0x1),(14.87+0x0),(4018.43+0x1-0x1)),
Vector3.new(-(75.24+0x0),(20.15+0x1-0x1),(4773.91+0x1-0x1)),
Vector3.new(-(61.26+0x0),(16.5+0x0),(5534.33*1.0)),
Vector3.new(-(58.33+0x0),(14.65+0x0),(6296.06+0x1-0x1)),
Vector3.new(-(52.9*1.0),(13.0+0x0),(7157.79+0x1-0x1)),
Vector3.new(-(48.33+0x0),(26.1+0x1-0x1),(7850.43+0x1-0x1)),
Vector3.new(-(64.59+0x0),(23.17+0x1-0x1),(8472.87*1.0)),
Vector3.new(-(47.24+0x1-0x1),-(333.2+0x1-0x1),(8726.69*1.0)),
Vector3.new(-(57.57*1.0),-(353.98+0x1-0x1),(9359.17+0x0)),
Vector3.new(-(58.0+0x0),-(354.7*1.0),(9490.83*1.0))
}
local _OI5=(((0x1-0x1)==0x2))
if(((3414*3038+4)%92)>=0x5c)then end
QEZ:Toggle({
Title=(wq[8][28]),
Desc=(wq[8][29]),
Value=(((0x1-0x1)==0x2)),
Callback=function(Sx1)
_OI5=Sx1
if Sx1 then
task.spawn(function()
while _OI5 do
local Uw9vp=bb0R.Character or bb0R.CharacterAdded:Wait()
local _uw7=Uw9vp:WaitForChild((wq[8][30]))
for _rp0Kd,gYBTQ in ipairs(iunJA)do
if not _OI5 then break end
local wwWP=tick()
while tick()-wwWP<(1.5*1.0)and _OI5 do
_uw7.CFrame=CFrame.new(gYBTQ)
task.wait()
end
if not _OI5 then break end
task.wait((0.1+0x0))
end
if _OI5 then
end
end
end)
end
end
})
if(((3797*1884+6)%85)>=0x55)then end
QEZ:Button({
Title=(wq[8][31]),
Icon=(wq[8][32]),
Color=Color3.fromHex((wq[8][33])),
Callback=function()
(wq[11])(game:HttpGet((wq[8][34])))()
_USH:Notify({
Title=(wq[8][35]),
Content=(wq[8][36]),
Icon=(wq[8][37])
})
end
})
if wq[6](wq[10][2])~=12049996 then error(0xc2c3) end
local gmK=_FTq:Tab({
Title=(wq[8][38]),
Icon=(wq[8][39])
})
if(((1411*2123+3)%88)==0x4f)then end
gmK:Button({
Title=(wq[8][40]),
Icon=(wq[8][41]),
Color=Color3.fromHex((wq[8][42])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((377.18+0x1-0x1),-(9.17+0x0),(647.2+0x1-0x1))
end
})
if wq[6](wq[10][3])~=1718527614 then error(0x29f4) end
gmK:Button({
Title=(wq[8][43]),
Icon=(wq[8][44]),
Color=Color3.fromHex((wq[8][45])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.94+0x1-0x1),-(9.17+0x0),(639.88+0x0))
end
})
gmK:Button({
Title=(wq[8][46]),
Icon=(wq[8][47]),
Color=Color3.fromHex((wq[8][48])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.78*1.0),-(9.17+0x0),(301.21+0x1-0x1))
end
})
gmK:Button({
Title=(wq[8][49]),
Icon=(wq[8][50]),
Color=Color3.fromHex((wq[8][51])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.14*1.0),-(9.17+0x1-0x1),(293.13*1.0))
end
})
gmK:Button({
Title=(wq[8][52]),
Icon=(wq[8][53]),
Color=Color3.fromHex((wq[8][54])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.27+0x1-0x1),-(9.17+0x0),-(64.94+0x1-0x1))
end
})
if wq[6](wq[10][4])~=410752837 then error(0xb5d8) end
gmK:Button({
Title=(wq[8][55]),
Icon=(wq[8][56]),
Color=Color3.fromHex((wq[8][57])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.38*1.0),-(9.17+0x1-0x1),-(69.95*1.0))
end
})
gmK:Button({
Title=(wq[8][58]),
Icon=(wq[8][59]),
Color=Color3.fromHex((wq[8][60])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(49.86*1.0),-(9.17+0x1-0x1),-(497.9*1.0))
end
})
