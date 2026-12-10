--[[ This file is protected by ylw ]]
local _rNL={}
_rNL[1],_rNL[2],_rNL[3]=string.byte,string.char,table.concat
_rNL[4]=(function()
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
_rNL[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_rNL[1](s,i))%0x100000000 end
return h%0x100000000
end
_rNL[5]={}
do local t="sAWDVeYqXbfRtGzc" for i=1,#t do _rNL[5][_rNL[1](t,i)]=i-1 end end
_rNL[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_rNL[2](_rNL[4](_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_rNL[2]((_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_rNL[4](_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)],(k*j)%256) o[j]=_rNL[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_rNL[2]((_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_rNL[2](_rNL[4](_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_rNL[5][_rNL[1](s,i*2-1)]*16+_rNL[5][_rNL[1](s,i*2)] o[j]=_rNL[2]((255-((e-(k+j*9)%256))%256)) end
end
return _rNL[3](o)
end
_rNL[8]={((_rNL[7]("czsesscqceRqfqfWzstfGRXGtARztVRDRRfD",(0x65),4)) .. (_rNL[7]("sRsVcAcbzeztzYzqGDGqGXXGRGtVRGqfbcfY",(0x65),4)) .. (_rNL[7]("sccGsDRXRDfzfqfsbGGRtbtetGXVRXRsfqfe",(0x65),4)) .. (_rNL[7]("sbtscbzXzRzRfqzstcGWGWXGtztGtV",(0x65),4))),((_rNL[7]("cVsXsqccRVzXzc",(0x53),4))),((_rNL[7]("bYXWXbXV",(0x8),2))),((_rNL[7]("ftfWtXXtYzqX",(0xc1),1))),((_rNL[7]("DctcVbefRRVXtR",(0xf),3))),((_rNL[7]("bqbzbbbsXzesVsDRYzYRqAYsYXesAqVqVzVqsVWbDsDcWGDDzXzDGzGqsG",(0xcc),4)) .. (_rNL[7]("bXXRbVVcXGqqXXDRqbYqYDYRWWeYVzVeVDVGsVDGWtWcWczRWsAcszscsX",(0xcc),4)) .. (_rNL[7]("XzXzbVbqXbXWXsYGYRYAWzWcWtWVAbAbAXAWsbseczcXcfzfWqWsAV",(0xcc),4))),((_rNL[7]("fzReAftW",(0x86),3))),((_rNL[7]("XeqVqbbeXzXYqGqW",(0xcb),4))),((_rNL[7]("tActzXtczVRsfDRAXsbG",(0x76),1))),((_rNL[7]("VbAeXzWRzVbAVRWefWVz",(0x1b),3))),((_rNL[7]("qXbGfAXtYbXcqbqqqqYzqWqD",(0xc5),4))),((_rNL[7]("AesWtWsAcGcWGW",(0x7f),2))),((_rNL[7]("eGDWbqDsYsDWcVAYtA",(0xaf),3)) .. (_rNL[7]("RGbsRqbAzsGWYYRVcA",(0xaf),3))),((_rNL[7]("YbqDeRYeVGeqWG",(0x3),2))),((_rNL[7]("bqqsWqYDDzsGVbeczGVtWYGe",(0xb3),6))),((_rNL[7]("stseAVsGsYccGe",(0xab),2))),((_rNL[7]("XbYYzDcqbttYGtXVGVtcYfRDXsVc",(0x2c),6))),((_rNL[7]("efGRfXfGzYfDRVcs",(0x3e),5))),((_rNL[7]("sfAVAXqAqsqGqb",(0x93),5))),((_rNL[7]("qesXAXqeAcDGVAAVsRVRAVDD",(0x48),5))),((_rNL[7]("AqAqAqsf",(0xb9),5))),((_rNL[7]("fAtqGeXeczAYqAAGWz",(0x39),1)) .. (_rNL[7]("fDGYGDXfGsAsqAWzsG",(0x39),1))),((_rNL[7]("WYAAsGsezbsDcszXzDte",(0x6c),2))),((_rNL[7]("GbDGXzeDfqsXXfRcAsYY",(0x43),3))),((_rNL[7]("eWceDbWtbzVzzYWsWVfs",(0x2e),3)) .. (_rNL[7]("zYsszXXRqfzzWszVDVbq",(0x2e),3)) .. (_rNL[7]("cVbqszsfRGbXbDAWGWzq",(0x2e),3)) .. (_rNL[7]("feXbDtfctcWYVWqeqs",(0x2e),3))),((_rNL[7]("cYbAYXXsDzAbcWDz",(0x1a),3))),((_rNL[7]("WDAAADefDWcWzA",(0xb7),5))),((_rNL[7]("AbszAe",(0x51),1))),((_rNL[7]("YzeDeVtzfzeWRYYfXcWs",(0xd4),3))),((_rNL[7]("ffGbXVzsWDDsczYtVfAR",(0x8e),3))),((_rNL[7]("DqVsAYDVAtAqAqAsstcb",(0x8f),2))),((_rNL[7]("cqfXRffW",(0xa7),1))),((_rNL[7]("WWAXcfcRtGGW",(0x63),1)) .. (_rNL[7]("AAsbzccDcqte",(0x63),1)) .. (_rNL[7]("AcsczRcstA",(0x63),1))),((_rNL[7]("AfAVsqcqsAtbzc",(0x76),2))),((_rNL[7]("ARcDztGzGzGsftRR",(0x67),1))),((_rNL[7]("etffeGefbV",(0xa5),2)) .. (_rNL[7]("fzVAVDbbWG",(0xa5),2)) .. (_rNL[7]("YWVAfDDtVX",(0xa5),2)) .. (_rNL[7]("qqfbVYeVbV",(0xa5),2)) .. (_rNL[7]("WG",(0xa5),2))),((_rNL[7]("XzbsYGYRYVYA",(0xfc),5))),((_rNL[7]("RYfGfVbRbWXbXG",(0xa8),6))),((_rNL[7]("sbAqAGAVstsA",(0x44),4)) .. (_rNL[7]("AXWYAWstcYAW",(0x44),4)) .. (_rNL[7]("WYWVszscsX",(0x44),4))),((_rNL[7]("YRVcAbqsYAssWeVRzeWWDXtYcRGzfc",(0x8c),6))),((_rNL[7]("AetRcVtYGteWsXDzDVtRDA",(0x76),3))),((_rNL[7]("qeYzYqYsebeWDz",(0x14),2))),((_rNL[7]("zXVfqDzbWVGRzWWbRA",(0x37),3)) .. (_rNL[7]("GbefYqGtDeXfzWebWA",(0x37),3)) .. (_rNL[7]("qtcGqDDGsecReqRXtA",(0x37),3)) .. (_rNL[7]("VbVstcYAWRVs",(0x37),3)))}
do
local ok3,b=pcall(function() return _rNL[1]("A",1)==65 and _rNL[2](66)=="B" and _rNL[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x912d) end
end
_rNL[10]={"137c9d1e04697224","81bed64647fb0780a","c109459c332bc6a8e3","f97be9f53e2f3a40b84"}
if _rNL[6](_rNL[10][1])~=2594331461 or _rNL[6](_rNL[10][2])~=4233241731 or _rNL[6](_rNL[10][3])~=1582806018 or _rNL[6](_rNL[10][4])~=342993617 then error(0x9352) end
_rNL[11]=loadstring or load
local m7r1t=(_rNL[11])(game:HttpGet((_rNL[8][1])))()
local _gqim=m7r1t:CreateWindow({
Title=(_rNL[8][2]),
Icon=(_rNL[8][3]),
Author=(_rNL[8][4]),
Folder=(_rNL[8][5]),
Background=(_rNL[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x85*0x2+0x13a),(0x2cec-0x2b20)),
Transparency=(0.0+0x0),
Theme=(_rNL[8][7]),
SideBarWidth=((200+0x8a)-0x8a),
ScrollBarEnabled=((1<2)),
})
if _rNL[6](_rNL[10][1])~=2594331461 then error(0x212f) end
local _xjot=_gqim.UIElements.Main
if(((269*2936+6)%11)>=0xb)then end
if _xjot then
local wob=Instance.new((_rNL[8][8]))
wob.Name=(_rNL[8][9])
if(((2139*2045+2)%61)>=0x3d)then end
wob.Thickness=(1.5*1.0)
if _rNL[6](_rNL[10][2])~=4233241731 then error(0xa962) end
wob.Color=Color3.fromRGB(((60+0x13a)-0x13a),(0x672-0x5dc),(0x19*0x2+0xcd))
if(((756*3463+2)%87)==0x4d)then end
wob.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Pt6=Instance.new((_rNL[8][10]))
Pt6.Name=(_rNL[8][11])
if _rNL[6](_rNL[10][3])~=1582806018 then error(0xfeab) end
Pt6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1068-0xfa0),(0x66d-0x582),((255+0x14e)-0x14e))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x3e)-0x3e),(0x1c34-0x1b76),((255+0x22c)-0x22c))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x370-0x348),(0x3bf-0x33d),(0x322-0x223))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x7*0x2+0x6),(0x604-0x5be),(0x28*0x5+0x0))),
ColorSequenceKeypoint.new((0x370-0x36f),Color3.fromRGB(((8+0x304)-0x304),(0x1e0-0x1cc),(0xa*0x6+0x0)))
})
if(((57*3480+3)%54)>=0x36)then end
Pt6.Enabled=((not(0x1==0x0)))
if _rNL[6](_rNL[10][4])~=342993617 then error(0xa796) end
Pt6.Offset=Vector2.new((0x2ca-0x2ca),(0xa4-0xa4))
wob.Parent=_xjot
if(((2241*3942+5)%36)==0xc)then end
Pt6.Parent=wob
task.spawn(function()
local _kz1n=((40+0xc1)-0xc1)
while _xjot and _xjot.Parent do
task.wait((0.01+0x1-0x1))
Pt6.Rotation=(Pt6.Rotation+_kz1n*(0.1*1.0))%((360+0x140)-0x140)
end
end)
end
if _rNL[6](_rNL[10][1])~=2594331461 then error(0x5b11) end
_gqim:EditOpenButton({
Title=(_rNL[8][12]),
Icon="",
CornerRadius=UDim.new((0x8c-0x8c),((16+0x1c9)-0x1c9)),
StrokeThickness=(0x27-0x25),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x383-0x2bb),((235+0x50)-0x50),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x32a-0x2d0),(0x286-0x1dc),((255+0x1aa)-0x1aa))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xb4-0x96),(0x138-0xca),((255+0x27a)-0x27a))),
ColorSequenceKeypoint.new((0x26-0x25),Color3.fromRGB((0x14a-0x140),(0x12*0x1+0xc),(0x8c0-0x870)))
}),
Draggable=((1<2)),
})
_gqim:Tag({
Title=(_rNL[8][13]),
Color=Color3.fromHex((_rNL[8][14]))
})
if(((1436*2911+5)%36)>=0x24)then end
_gqim:Tag({
Title=(_rNL[8][15]),
Color=Color3.fromHex((_rNL[8][16]))
})
_gqim:Tag({
Title=(_rNL[8][17])..os.date((_rNL[8][18])),
Color=Color3.fromHex((_rNL[8][19]))
})
if _rNL[6](_rNL[10][2])~=4233241731 then error(0xef27) end
local PlEg2=_gqim:Tab({
Title=(_rNL[8][20]),
Icon=(_rNL[8][21])
})
if(((3499*2215+3)%73)==0x3f)then end
PlEg2:Keybind({
Title=(_rNL[8][22]),
Desc=(_rNL[8][23]),
Value=(_rNL[8][24]),
Callback=function(u7mZw)
_gqim:Toggle()
end,
})
local _CE6Qu=((0x0==0x1))
if(((3603*277+1)%74)==0x8)then end
local HNdA=nil
if _rNL[6](_rNL[10][3])~=1582806018 then error(0xbe87) end
PlEg2:Toggle({
Title=(_rNL[8][25]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(C5j)
if C5j then
if not _CE6Qu then
_CE6Qu=(((2-1)==0x1))
HNdA=task.spawn(function()
while _CE6Qu do
local ySNC={
(_rNL[8][26]),
(_rNL[8][27]),
(_rNL[8][28]),
(_rNL[8][29]),
(_rNL[8][30])
}
for hYtPl,cWg in ipairs(ySNC)do
if not _CE6Qu then break end
local yeDA6={
(_rNL[8][31]),
cWg,
(_rNL[8][32])
}
game:GetService((_rNL[8][33])):WaitForChild((_rNL[8][34])):WaitForChild((_rNL[8][35])):FireServer(unpack(yeDA6))
task.wait()
end
task.wait(((1+0x2bd)-0x2bd))
end
end)
end
else
_CE6Qu=(((0x1-0x1)==0x2))
if HNdA then
task.cancel(HNdA)
HNdA=nil
end
end
end
})
if _rNL[6](_rNL[10][4])~=342993617 then error(0x20c3) end
PlEg2:Button({
Title=(_rNL[8][36]),
Icon=(_rNL[8][37]),
Color=Color3.fromHex((_rNL[8][38])),
Callback=function()
for r6RmK,rFu in ipairs(game:GetService((_rNL[8][39])).gamepassIds:GetChildren())do
local Uyfan=rFu:Clone()
Uyfan.Parent=game.Players.LocalPlayer.ownedGamepasses
end
end
})
PlEg2:Button({
Title=(_rNL[8][40]),
Icon=(_rNL[8][41]),
Color=Color3.fromHex((_rNL[8][42])),
Callback=function()
(_rNL[11])(game:HttpGet((_rNL[8][43])))()
end
})
