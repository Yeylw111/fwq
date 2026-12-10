--[[ This file is protected by ylw ]]
local _Qw={}
_Qw[1],_Qw[2],_Qw[3]=string.byte,string.char,table.concat
_Qw[4]=(function()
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
_Qw[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Qw[1](s,i))%0x100000000 end
return h%0x100000000
end
_Qw[5]={}
do local t="btzWsfVcGARqDXeY" for i=1,#t do _Qw[5][_Qw[1](t,i)]=i-1 end end
_Qw[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Qw[2](_Qw[4](_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Qw[2]((_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Qw[4](_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)],(k*j)%256) o[j]=_Qw[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Qw[2]((_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Qw[2](_Qw[4](_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Qw[5][_Qw[1](s,i*2-1)]*16+_Qw[5][_Qw[1](s,i*2)] o[j]=_Qw[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Qw[3](o)
end
_Qw[8]={((_Qw[7]("AARfAtAVGscqWqcXVbVRzbtAtXsYsfszWqzG",(0xb9),2)) .. (_Qw[7]("ADGAfGGYGRccWqcRVXfXVffGfzWYscWWWRWf",(0xb9),2)) .. (_Qw[7]("AqAtGeGRsRGccWVqctzctetAtsbXbVsfWWWA",(0xb9),2)) .. (_Qw[7]("AVAWGGWqcsVGfAfetAftsfWVWqYVWW",(0xb9),2))),((_Qw[7]("DRqcccqVqzRcGc",(0x34),2))),((_Qw[7]("zWXfWfXV",(0x81),3))),((_Qw[7]("cXYfDqGcWAYt",(0xd7),3))),((_Qw[7]("zAtVXVtfttbVeV",(0x93),2))),((_Qw[7]("WztYeWtbtDbGbXYqYzqWRDqbezXGXfDeqq",(0x4c),2)) .. (_Qw[7]("WfeqzsbYtbbRDGDWqDqfYsezeGDXqRGADb",(0x4c),2)) .. (_Qw[7]("zDtXzzXXtRbsYRYcYWqWYbXDXsXRAbXtqs",(0x4c),2)) .. (_Qw[7]("zzzbtVtXtWbetbbteYeWezXXXbXfDRGADt",(0x4c),2)) .. (_Qw[7]("zRzRzfXDebXzDDDcqYqDqVRqAYAeARAtGs",(0x4c),2))),((_Qw[7]("efXfXXYt",(0x2d),6))),((_Qw[7]("XeRtfbtzGWVVcVzs",(0x71),3))),((_Qw[7]("RbGWGAVDsffcszfzztWz",(0xd5),1))),((_Qw[7]("WYzezcsXWcWfWfzDWbWt",(0x11),4))),((_Qw[7]("sWYYcGXftecqRfeWYRAVtbDY",(0xeb),3))),((_Qw[7]("GfczWzctVXVzsz",(0xef),2))),((_Qw[7]("eAtRDRRGbW",(0x16),2)) .. (_Qw[7]("teXADYbAqY",(0x16),2)) .. (_Qw[7]("YteRttXRDq",(0x16),2)) .. (_Qw[7]("Xsqzbs",(0x16),2))),((_Qw[7]("zXfXtXcWccbAVA",(0x1),1))),((_Qw[7]("DfGfADReAzefAfeAWRbXfzWW",(0xad),3))),((_Qw[7]("YbbebAbsYYesXY",(0x2e),4))),((_Qw[7]("VWcVeADftbXVqbYGAGGXezGARDDX",(0xe1),2))),((_Qw[7]("RYefXsGqDRqAGsRY",(0xcc),6))),((_Qw[7]("YRcGzeYDVfecGb",(0xb2),3))),((_Qw[7]("DtqfezRcXsXbAWzDzqcGbszR",(0x1b),1))),((_Qw[7]("XXefXXeb",(0x80),4))),((_Qw[7]("ffYXtAscXeeV",(0x8d),4)) .. (_Qw[7]("fWzfesssXYbG",(0x8d),4)) .. (_Qw[7]("fftWYqsseAYG",(0x8d),4))),((_Qw[7]("tYbRbVYeezYDeAetXDqe",(0x65),2))),((_Qw[7]("VfcccbVDcWsXfXfAftfR",(0xe8),4))),((_Qw[7]("eVADGzXbDGecqAetDtVRtcbDsYbYsf",(0x1),1))),((_Qw[7]("qcqzbefR",(0x7c),3))),((_Qw[7]("qbqGqWReRARsAY",(0x6e),4))),((_Qw[7]("DWYRYGefYRXbXV",(0xc8),5))),((_Qw[7]("bGWbzWtztRtV",(0x3b),4)) .. (_Qw[7]("zAtYbGzbtqtq",(0x3b),4)) .. (_Qw[7]("tbtDzGzf",(0x3b),4))),((_Qw[7]("sGfYsYVzsAftsX",(0x3),4))),((_Qw[7]("fAGARYfssWAeVfzYGfsttDcbzebsfe",(0x6f),2))),((_Qw[7]("cetcssfzYqWYtbXe",(0xbe),6)) .. (_Qw[7]("ztVGsWbsfttAectA",(0xbe),6)) .. (_Qw[7]("fVVXbefVVteYzzbe",(0xbe),6)) .. (_Qw[7]("sqtGWGWXYqtqsDXe",(0xbe),6)) .. (_Qw[7]("VRfbWAXYzf",(0xbe),6))),((_Qw[7]("esVAtRfYftbc",(0x83),3)) .. (_Qw[7]("ffcAYRRDsbtf",(0x83),3)) .. (_Qw[7]("sqRetbGV",(0x83),3))),((_Qw[7]("fbGbYzcsGsst",(0xdf),3))),((_Qw[7]("zAWtzAzD",(0x34),4))),((_Qw[7]("WRzDzYtztftGtq",(0x8b),5))),((_Qw[7]("YAWzzVtGtstDtsYqbWqqqsqGeRebXXXVDW",(0x54),2)) .. (_Qw[7]("WtYYzttfXGYfDXDAqqYDXYeAAYXVXtqe",(0x54),2))),((_Qw[7]("zefzbtYYWe",(0x4e),2)) .. (_Qw[7]("fVeRtYstYq",(0x4e),2)) .. (_Qw[7]("btYzsAbqef",(0x4e),2)) .. (_Qw[7]("bXsDbzeVWR",(0x4e),2)) .. (_Qw[7]("XR",(0x4e),2))),((_Qw[7]("fettYYsetXeRsWtWbeWtDDYAzfqqYbtWqA",(0x82),4)) .. (_Qw[7]("bffDzDzcsReftzWRbADDzYYcYsztXVDD",(0x82),4))),((_Qw[7]("AqVWAGtt",(0x37),3))),((_Qw[7]("tRszVWtcbAfWesXDWeeebWzs",(0x39),2))),((_Qw[7]("DqXARYRs",(0x9c),1))),((_Qw[7]("YDXWWtqetzXbWGzbzWtRfYWzbqAXef",(0xab),3))),((_Qw[7]("eAYteAeD",(0x74),4))),((_Qw[7]("cGfGsfqzqYRDAA",(0x4e),1))),((_Qw[7]("qeqbYRGeqeefRGcfDYVtfAqqVqGbRt",(0xb6),2))),((_Qw[7]("zqtDtGbs",(0x9b),2))),((_Qw[7]("qGbXVzqcbsfAAY",(0xad),3))),((_Qw[7]("VbzXWeszWGssWRfGfYttAfGeDAqfRf",(0x77),1))),((_Qw[7]("zGtAtfbt",(0x98),2))),((_Qw[7]("GDGDYAeVXWDbDX",(0xa2),1))),((_Qw[7]("XWcXzbcWeAVzXXDGYsfDbVsVRGRccG",(0x36),3))),((_Qw[7]("VcXeeVze",(0x8),3))),((_Qw[7]("fRqVRWAbAXGRYc",(0x6c),1))),((_Qw[7]("qtesYqqcetefGYeXXeAcDAXsAbeseb",(0x29),5))),((_Qw[7]("zczczcWR",(0xa1),5))),((_Qw[7]("YDqfVezcXGAtcq",(0x49),3))),((_Qw[7]("YeXtqbYsGVGzesceRfXVRWcsDcctcW",(0xe1),4))),((_Qw[7]("WqAqDGWA",(0x1f),3))),((_Qw[7]("WfzDzWtRttbGbD",(0x27),6))),((_Qw[7]("VeVDtzWffbYAzsscXXWqWWDtbtXDRq",(0x87),6))),((_Qw[7]("WsWWzczq",(0x85),6))),((_Qw[7]("qbqXDRXcXDeADc",(0xf5),3)))}
do
local ok3,b=pcall(function() return _Qw[1]("A",1)==65 and _Qw[2](66)=="B" and _Qw[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1440) end
end
_Qw[10]={"e6ba47d47088","20f1e59eaeb8b42192ac2e0","bb8898e55e6d49","39f8bddefc18a6785783d27"}
if _Qw[6](_Qw[10][1])~=3634106156 or _Qw[6](_Qw[10][2])~=541257126 or _Qw[6](_Qw[10][3])~=3820016190 or _Qw[6](_Qw[10][4])~=4004537355 then error(0x8625) end
_Qw[11]=loadstring or load
local _e39Ge=(_Qw[11])(game:HttpGet((_Qw[8][1])))()
if _Qw[6](_Qw[10][1])~=3634106156 then error(0xd2ad) end
local _O3H=_e39Ge:CreateWindow({
Title=(_Qw[8][2]),
Icon=(_Qw[8][3]),
Author=(_Qw[8][4]),
Folder=(_Qw[8][5]),
Background=(_Qw[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x225)-0x225),(0x1b*0x11+0x1)),
Transparency=(0.0+0x0),
Theme=(_Qw[8][7]),
SideBarWidth=(0x1c*0x2+0x90),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local tTQUZ=_O3H.UIElements.Main
if tTQUZ then
local _n4BUS=Instance.new((_Qw[8][8]))
_n4BUS.Name=(_Qw[8][9])
if(((3042*2784+5)%88)==0x4a)then end
_n4BUS.Thickness=(1.5+0x1-0x1)
_n4BUS.Color=Color3.fromRGB(((60+0x2d2)-0x2d2),(0x1d*0x5+0x5),(0x39e-0x29f))
if _Qw[6](_Qw[10][2])~=541257126 then error(0xf9b1) end
_n4BUS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((1121*2991+1)%37)>=0x25)then end
local ToZ=Instance.new((_Qw[8][10]))
if(((2262*3068+4)%64)==0x21)then end
ToZ.Name=(_Qw[8][11])
if _Qw[6](_Qw[10][3])~=3820016190 then error(0x353a) end
ToZ.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x195)-0x195),Color3.fromRGB((0x21*0x6+0x2),(0x1ae-0xc3),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xa2-0x2a),(0x3b6-0x2f8),(0x1c1-0xc2))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x21*0x1+0x7),(0xe38-0xdb6),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xa*0x2+0x0),(0x3d4-0x38e),(0x12c0-0x11f8))),
ColorSequenceKeypoint.new((0x1c-0x1b),Color3.fromRGB((0x3*0x2+0x2),(0xe*0x1+0x6),(0x7*0x2+0x2e)))
})
ToZ.Enabled=((1<2))
if(((2323*2517+5)%95)==0x27)then end
ToZ.Offset=Vector2.new((0x0-0x0),(0x1de-0x1de))
if _Qw[6](_Qw[10][4])~=4004537355 then error(0xc940) end
_n4BUS.Parent=tTQUZ
ToZ.Parent=_n4BUS
task.spawn(function()
local PJz=((40+0x1fa)-0x1fa)
while tTQUZ and tTQUZ.Parent do
task.wait((0.01+0x0))
ToZ.Rotation=(ToZ.Rotation+PJz*(0.1*1.0))%(0x1b3-0x4b)
end
end)
end
if _Qw[6](_Qw[10][1])~=3634106156 then error(0xd625) end
_O3H:EditOpenButton({
Title=(_Qw[8][12]),
Icon="",
CornerRadius=UDim.new((0x1fd-0x1fd),(0x144-0x134)),
StrokeThickness=(0x37c-0x37a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x233-0x233),Color3.fromRGB((0x5b*0x2+0x12),(0x1b8a-0x1a9f),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xfa-0xa0),(0x27*0x4+0xe),(0x6*0x2a+0x3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x2bf-0x2a1),(0x399-0x32b),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0x23-0x22),Color3.fromRGB(((10+0x1b0)-0x1b0),(0x16*0x1+0x8),(0xaa0-0xa50)))
}),
Draggable=(((2-1)==0x1)),
})
_O3H:Tag({
Title=(_Qw[8][13]),
Color=Color3.fromHex((_Qw[8][14]))
})
_O3H:Tag({
Title=(_Qw[8][15]),
Color=Color3.fromHex((_Qw[8][16]))
})
if _Qw[6](_Qw[10][2])~=541257126 then error(0xa524) end
_O3H:Tag({
Title=(_Qw[8][17])..os.date((_Qw[8][18])),
Color=Color3.fromHex((_Qw[8][19]))
})
if(((3908*789+2)%66)==0x9)then end
local _QpQq=_O3H:Tab({
Title=(_Qw[8][20]),
Icon=(_Qw[8][21])
})
_QpQq:Keybind({
Title=(_Qw[8][22]),
Desc=(_Qw[8][23]),
Value=(_Qw[8][24]),
Callback=function(jhRX)
_O3H:Toggle()
end,
})
_QpQq:Button({
Title=(_Qw[8][25]),
Icon=(_Qw[8][26]),
Color=Color3.fromHex((_Qw[8][27])),
Callback=function()
local _MCw6=game:GetService((_Qw[8][28]))
local dtVx=_MCw6.LocalPlayer
local _WHC=dtVx.Character or dtVx.CharacterAdded:Wait()
local Lmj=_WHC:WaitForChild((_Qw[8][29]))
local eojU={
Vector3.new(-(59.2+0x0),(0.57+0x0),(1182.52+0x0)),
Vector3.new(-(54.12+0x1-0x1),(8.71*1.0),(1689.17+0x1-0x1)),
Vector3.new(-(41.68+0x1-0x1),(3.59*1.0),(2519.15+0x1-0x1)),
Vector3.new(-(53.87*1.0),(32.09+0x1-0x1),(3179.87+0x0)),
Vector3.new(-(60.09+0x1-0x1),(14.87+0x1-0x1),(4018.43+0x0)),
Vector3.new(-(75.24*1.0),(20.15+0x0),(4773.91+0x0)),
Vector3.new(-(61.26+0x1-0x1),(16.5+0x0),(5534.33+0x1-0x1)),
Vector3.new(-(58.33*1.0),(14.65+0x1-0x1),(6296.06+0x0)),
Vector3.new(-(52.9+0x1-0x1),(13.0+0x1-0x1),(7157.79*1.0)),
Vector3.new(-(48.33*1.0),(26.1+0x1-0x1),(7850.43*1.0)),
Vector3.new(-(64.59*1.0),(23.17+0x0),(8472.87*1.0)),
Vector3.new(-(47.24*1.0),-(333.2+0x1-0x1),(8726.69+0x0)),
Vector3.new(-(57.57+0x0),-(353.98+0x0),(9359.17*1.0)),
Vector3.new(-(58.0+0x1-0x1),-(354.7+0x0),(9490.83+0x1-0x1))
}
for _RTx4,_edqi in ipairs(eojU)do
local scOp=tick()
while tick()-scOp<(1.5+0x0)do
Lmj.CFrame=CFrame.new(_edqi)
task.wait()
end
task.wait((0.1+0x0))
end
end
})
local _Bn3uo=game:GetService((_Qw[8][30]))
local w89n=_Bn3uo.LocalPlayer
local _vb3j={
Vector3.new(-(59.2+0x1-0x1),(0.57*1.0),(1182.52+0x0)),
Vector3.new(-(54.12*1.0),(8.71+0x1-0x1),(1689.17+0x1-0x1)),
Vector3.new(-(41.68+0x1-0x1),(3.59+0x0),(2519.15+0x0)),
Vector3.new(-(53.87+0x0),(32.09+0x1-0x1),(3179.87*1.0)),
Vector3.new(-(60.09+0x0),(14.87*1.0),(4018.43+0x0)),
Vector3.new(-(75.24+0x1-0x1),(20.15*1.0),(4773.91+0x1-0x1)),
Vector3.new(-(61.26+0x1-0x1),(16.5*1.0),(5534.33*1.0)),
Vector3.new(-(58.33+0x1-0x1),(14.65+0x1-0x1),(6296.06*1.0)),
Vector3.new(-(52.9+0x1-0x1),(13.0*1.0),(7157.79+0x1-0x1)),
Vector3.new(-(48.33+0x1-0x1),(26.1*1.0),(7850.43+0x1-0x1)),
Vector3.new(-(64.59*1.0),(23.17+0x0),(8472.87+0x1-0x1)),
Vector3.new(-(47.24+0x1-0x1),-(333.2+0x1-0x1),(8726.69+0x0)),
Vector3.new(-(57.57+0x1-0x1),-(353.98*1.0),(9359.17+0x0)),
Vector3.new(-(58.0+0x1-0x1),-(354.7+0x0),(9490.83+0x0))
}
if(((1793*3858+3)%96)>=0x60)then end
local Kzu=(((1+1)==0x1))
_QpQq:Toggle({
Title=(_Qw[8][31]),
Desc=(_Qw[8][32]),
Value=(((0x1-0x1)==0x2)),
Callback=function(nHBvx)
Kzu=nHBvx
if nHBvx then
task.spawn(function()
while Kzu do
local ZSHG=w89n.Character or w89n.CharacterAdded:Wait()
local _n670=ZSHG:WaitForChild((_Qw[8][33]))
for TsZ,_lxAGw in ipairs(_vb3j)do
if not Kzu then break end
local WlJh=tick()
while tick()-WlJh<(1.5+0x1-0x1)and Kzu do
_n670.CFrame=CFrame.new(_lxAGw)
task.wait()
end
if not Kzu then break end
task.wait((0.1+0x0))
end
if Kzu then
end
end
end)
end
end
})
if(((711*733+6)%62)>=0x3e)then end
_QpQq:Button({
Title=(_Qw[8][34]),
Icon=(_Qw[8][35]),
Color=Color3.fromHex((_Qw[8][36])),
Callback=function()
(_Qw[11])(game:HttpGet((_Qw[8][37])))()
_e39Ge:Notify({
Title=(_Qw[8][38]),
Content=(_Qw[8][39]),
Icon=(_Qw[8][40])
})
end
})
local uNg=_O3H:Tab({
Title=(_Qw[8][41]),
Icon=(_Qw[8][42])
})
if(((570*245+4)%44)>=0x2c)then end
uNg:Button({
Title=(_Qw[8][43]),
Icon=(_Qw[8][44]),
Color=Color3.fromHex((_Qw[8][45])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((377.18*1.0),-(9.17*1.0),(647.2*1.0))
end
})
uNg:Button({
Title=(_Qw[8][46]),
Icon=(_Qw[8][47]),
Color=Color3.fromHex((_Qw[8][48])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.94+0x0),-(9.17*1.0),(639.88+0x0))
end
})
if(((3928*2626+1)%88)==0x11)then end
uNg:Button({
Title=(_Qw[8][49]),
Icon=(_Qw[8][50]),
Color=Color3.fromHex((_Qw[8][51])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.78+0x1-0x1),-(9.17+0x1-0x1),(301.21+0x1-0x1))
end
})
uNg:Button({
Title=(_Qw[8][52]),
Icon=(_Qw[8][53]),
Color=Color3.fromHex((_Qw[8][54])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.14+0x0),-(9.17+0x1-0x1),(293.13*1.0))
end
})
uNg:Button({
Title=(_Qw[8][55]),
Icon=(_Qw[8][56]),
Color=Color3.fromHex((_Qw[8][57])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((375.27*1.0),-(9.17*1.0),-(64.94+0x0))
end
})
uNg:Button({
Title=(_Qw[8][58]),
Icon=(_Qw[8][59]),
Color=Color3.fromHex((_Qw[8][60])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(483.38+0x1-0x1),-(9.17+0x0),-(69.95*1.0))
end
})
if(((1141*548+6)%97)==0x2b)then end
uNg:Button({
Title=(_Qw[8][61]),
Icon=(_Qw[8][62]),
Color=Color3.fromHex((_Qw[8][63])),
Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(49.86*1.0),-(9.17*1.0),-(497.9+0x0))
end
})
