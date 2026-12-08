--[[ This file is protected by ylw ]]
local R7={}
R7[1],R7[2],R7[3]=string.byte,string.char,table.concat
R7[4]=(function()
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
R7[6]=function(s)
local h=0
for i=1,#s do h=(h*131+R7[1](s,i))%0x100000000 end
return h%0x100000000
end
R7[5]={}
do local t="GbWRecfXtDVAYzsq" for i=1,#t do R7[5][R7[1](t,i)]=i-1 end end
R7[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=R7[2](R7[4](R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=R7[2]((R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=R7[4](R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)],(k*j)%256) o[j]=R7[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=R7[2]((R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=R7[2](R7[4](R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=R7[5][R7[1](s,i*2-1)]*16+R7[5][R7[1](s,i*2)] o[j]=R7[2]((255-((e-(k+j*9)%256))%256)) end
end
return R7[3](o)
end
R7[9]=function(dV,q9,...)
local a5j={}
local _Wui=0
local xly={...}
local MuF=1
while MuF<=#dV do
local w0=dV[MuF]
if w0==7 then MuF=MuF+1 _Wui=_Wui+1 a5j[_Wui]=q9[dV[MuF]]
elseif w0==12 then MuF=MuF+1 _Wui=_Wui+1 a5j[_Wui]=xly[dV[MuF]]
elseif w0==2 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]+a5j[_Wui+1]
elseif w0==14 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]-a5j[_Wui+1]
elseif w0==11 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]*a5j[_Wui+1]
elseif w0==15 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]/a5j[_Wui+1]
elseif w0==17 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]%a5j[_Wui+1]
elseif w0==19 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]//a5j[_Wui+1]
elseif w0==16 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]^a5j[_Wui+1]
elseif w0==18 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]..a5j[_Wui+1]
elseif w0==13 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]==a5j[_Wui+1]
elseif w0==6 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]~=a5j[_Wui+1]
elseif w0==10 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]<a5j[_Wui+1]
elseif w0==5 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]<=a5j[_Wui+1]
elseif w0==9 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]>a5j[_Wui+1]
elseif w0==3 then _Wui=_Wui-1 a5j[_Wui]=a5j[_Wui]>=a5j[_Wui+1]
elseif w0==1 then a5j[_Wui]=-a5j[_Wui]
elseif w0==8 then a5j[_Wui]=not a5j[_Wui]
elseif w0==4 then a5j[_Wui]=#a5j[_Wui]
end
MuF=MuF+1
end
return a5j[_Wui]
end
do
local ok3,b=pcall(function() return R7[1]("A",1)==65 and R7[2](66)=="B" and R7[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xacf6) end
end
R7[10]={"832320eff578b50f4","a1835e515576d","11c91e161b3e3f4ec150fe","719153996b4c421d00de04c1d3b4"}
if R7[6](R7[10][1])~=947528408 or R7[6](R7[10][2])~=394227450 or R7[6](R7[10][3])~=2472131154 or R7[6](R7[10][4])~=53440464 then error(0x7302) end
R7[11]=loadstring or load
local _pRv=(R7[11])(game:HttpGet(((R7[7]("tfVXfGccctteRcRWRWbVbXGzbGqtqYsczVseYtYYAXADAWsWDGDztRAzAeVGcscteAeWec",(0xa5),6)) .. (R7[7]("fWcccGtzeeeGRqWVcqbXbRbWqzRWscsAscztYYqYVqARVADcYqYtAzAWVDVGcbcRRzet",(0xa5),6)))))()
local nlOun=_pRv:CreateWindow({
Title=((R7[7]("zAqqqeYftRqqYY",(0x4a),5))),
Icon=((R7[7]("YsYXAeAY",(0xa2),4))),
Author=((R7[7]("cceReDsDRAbz",(0xb4),2))),
Folder=((R7[7]("tbARXXVWtcReXc",(0xb1),3))),
Background=((R7[7]("DXVWVcYfXqXeXXVRffeVesRDRARefRcVefGeqsqbstsA",(0x4b),6)) .. (R7[7]("VADqYqtWtfXsftVWcbcseeXsRcRVWDbqcbefRzRescsX",(0x4b),6)) .. (R7[7]("VqDtDWtXXcXeXfXWfRctcceGRAfYWeWGbqGVRqqWqtqW",(0x4b),6)) .. (R7[7]("tsXsXRVYDtDftYtbXDfYfWczcDeVRsRXReqzsq",(0x4b),6))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x406-0x1c2),(0x374-0x1a8)),
Transparency=(0.0+0x0),
Theme=((R7[7]("AqAqVXtR",(0x38),2))),
SideBarWidth=(0x264-0x19c),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((2976*337+4)%52)==0x24)then end
local J52si=nlOun.UIElements.Main
if(((2218*3521+3)%28)>=0x1c)then end
if J52si then
local _FzqX=Instance.new(((R7[7]("YYAAYGzYzcYzYeAD",(0x84),4))))
if(((1618*4059+4)%36)==0xe)then end
_FzqX.Name=((R7[7]("ceXDXzftcbfzffcscceV",(0xe9),4)))
_FzqX.Thickness=(1.5+0x0)
if(((3881*3496+6)%21)==0x9)then end
_FzqX.Color=Color3.fromRGB((0x9*0x2+0x2a),((150+0x30c)-0x30c),(0x2d5-0x1d6))
_FzqX.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if R7[6](R7[10][1])~=947528408 then error(0x59bd) end
local G1Eb7=Instance.new(((R7[7]("XXffXARARXGXbDbtsesR",(0x15),1))))
if R7[6](R7[10][2])~=394227450 then error(0x47bc) end
G1Eb7.Name=((R7[7]("tstbXbfsfWctfWRGeXcGeGGq",(0xc6),2)))
G1Eb7.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f6-0x2f6),Color3.fromRGB((0xbb8-0xaf0),(0x19b4-0x18c9),(0x354-0x255))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x8e8-0x870),(0x82a-0x76c),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x212)-0x212),(0xd*0x2+0x68),(0x16a-0x6b))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x4*0x2+0xc),(0x8*0x2+0x36),(0x3e8-0x320))),
ColorSequenceKeypoint.new((0x1bd-0x1bc),Color3.fromRGB((0x7*0x1+0x1),(0x258-0x244),(0x16*0x2+0x10)))
})
if(((541*418+5)%95)==0x4f)then end
G1Eb7.Enabled=((1<2))
G1Eb7.Offset=Vector2.new(((0+0x4f)-0x4f),(0x25b-0x25b))
_FzqX.Parent=J52si
if(((742*2222+4)%32)==0x12)then end
G1Eb7.Parent=_FzqX
if R7[6](R7[10][3])~=2472131154 then error(0x82e8) end
task.spawn(function()
local _IKdd=(0x26*0x1+0x2)
while J52si and J52si.Parent do
task.wait((0.01+0x1-0x1))
G1Eb7.Rotation=(G1Eb7.Rotation+_IKdd*(0.1*1.0))%(0xa*0x24+0x0)
end
end)
end
if R7[6](R7[10][4])~=53440464 then error(0x14f8) end
nlOun:EditOpenButton({
Title=((R7[7]("bGWeWRbAzGGeGA",(0x37),4))),
Icon="",
CornerRadius=UDim.new((0x71-0x71),(0x9*0x1+0x7)),
StrokeThickness=((2+0x245)-0x245),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x218-0x218),Color3.fromRGB(((200+0x326)-0x326),((235+0x173)-0x173),(0x13*0xd+0x8))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x10*0x5+0xa),((170+0xf4)-0xf4),(0x2*0x2+0xfb))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x3*0xa+0x0),(0x10c2-0x1054),((255+0x206)-0x206))),
ColorSequenceKeypoint.new(((1+0x23a)-0x23a),Color3.fromRGB((0x6*0x1+0x4),((30+0x27b)-0x27b),(0x3cd-0x37d)))
}),
Draggable=((not(0x1==0x0))),
})
nlOun:Tag({
Title=((R7[7]("zXAGVtzWtzsWVfsWss",(0x17),5)) .. (R7[7]("zeDVtbzYtcqtVeYtsG",(0x17),5))),
Color=Color3.fromHex(((R7[7]("eADeDAYeWARebV",(0x28),3))))
})
nlOun:Tag({
Title=((R7[7]("ReGbReXReRzDqsAzeVGAbDVq",(0xf1),3))),
Color=Color3.fromHex(((R7[7]("zqzfAXVsVcDYAf",(0xd1),6))))
})
if R7[6](R7[10][1])~=947528408 then error(0xb7e7) end
nlOun:Tag({
Title=((R7[7]("ttcAWYXDbtbXfAbXRbcqGtWGVbtW",(0x58),4)))..os.date(((R7[7]("AGsfzctYYAAVtcAG",(0xcd),6)))),
Color=Color3.fromHex(((R7[7]("XVfeftWbWGWzWD",(0xab),5))))
})
Interstellar=Interstellar or{}
if R7[6](R7[10][2])~=394227450 then error(0x53bf) end
Interstellar.swing=((0x0==0x1))
if R7[6](R7[10][3])~=2472131154 then error(0xab46) end
Interstellar.sell=(((1+1)==0x1))
if R7[6](R7[10][4])~=53440464 then error(0x8d2f) end
Interstellar.hoops=(((0x1-0x1)==0x2))
Interstellar.collectChi=((not(0x0==0x0)))
Interstellar.collectCoins=((not(0x0==0x0)))
if(((137*3704+5)%81)>=0x51)then end
Interstellar.buy=(((0x1-0x1)==0x2))
if(((3113*1965+3)%96)==0x7)then end
Interstellar.shuriken=((0x0==0x1))
if(((1243*2765+6)%25)==0x4)then end
Interstellar.pullPlayers=((2<1))
Interstellar.collectChest=((0x0==0x1))
if R7[6](R7[10][1])~=947528408 then error(0x1b58) end
getgenv().configs=getgenv().configs or{}
getgenv().configs.connections=getgenv().configs.connections or{}
if R7[6](R7[10][2])~=394227450 then error(0xb00a) end
Run=(((0x1-0x1)==0x2))
local REh3x=((0x0==0x1))
if(((1298*306+6)%90)==0x26)then end
local Ogyuw=nil
if(((3617*3484+3)%59)==0x26)then end
local Zx08=((0x0==0x1))
local _Yvlz=nil
if R7[6](R7[10][3])~=2472131154 then error(0x7545) end
local vlbw=(((1+1)==0x1))
if(((3653*2492+2)%97)==0x1)then end
local Kxs=nil
local Agv=nlOun:Tab({
Title=((R7[7]("YRDtfbAXeVeVVeXXcf",(0x1d),4)) .. (R7[7]("YRXscAARtWtGVtfbRX",(0x1d),4))),
Icon=((R7[7]("VRVVVcDttV",(0x1b),2))),
})
if R7[6](R7[10][4])~=53440464 then error(0x9ba4) end
Agv:Button({
Title=((R7[7]("cXfcffWbcqeq",(0x5e),5)) .. (R7[7]("cDeAecWscXeX",(0x5e),5)) .. (R7[7]("cVXGcsWzXVXb",(0x5e),5))),
Desc=((R7[7]("zzYDtfYfDYfz",(0x49),6)) .. (R7[7]("qzqctRYRDsfz",(0x49),6)) .. (R7[7]("qssYtfAGzRfD",(0x49),6)) .. (R7[7]("sRYRtXzVAsfA",(0x49),6)) .. (R7[7]("VeVDfY",(0x49),6))),
Callback=function()
local _TGQPj={
{Name=((R7[7]("GRVsDeqeARDcsbVDtz",(0xe1),4))),CFrame=CFrame.new((51.17238235473633+0x0),(766.1807861328125*1.0),-(138.44842529296875+0x0))},
{Name=((R7[7]("bcYWYeGXAGVWqfAsVW",(0xcc),4))),CFrame=CFrame.new((207.2932891845703*1.0),(2013.88037109375+0x0),(237.36672973632812+0x1-0x1))},
{Name=((R7[7]("WbXfXsGVczDqqbDRAc",(0xb9),1))),CFrame=CFrame.new((171.97178649902344*1.0),(4047.380859375+0x0),(42.0699577331543*1.0))},
{Name=((R7[7]("WtfRVbbzqXcVXbztbX",(0x49),3))),CFrame=CFrame.new((148.83824157714844+0x0),(5657.18505859375*1.0),(73.5014877319336*1.0))},
{Name=((R7[7]("XRqAttWcWAAfccDYVe",(0xfa),3))),CFrame=CFrame.new((139.28330993652344+0x1-0x1),(9285.18359375+0x0),(77.36406707763672+0x1-0x1))},
{Name=((R7[7]("bGqGAeqsGfDtAzAYXz",(0x5b),6))),CFrame=CFrame.new((149.34817504882812+0x0),(13680.037109375+0x0),(73.3861312866211*1.0))},
{Name=((R7[7]("DDfGeWtVRDesXVeWWf",(0x48),4))),CFrame=CFrame.new((133.37144470214844+0x0),(17686.328125+0x1-0x1),(72.00334167480469*1.0))},
{Name=((R7[7]("VRARzqVXtfYADcXWAD",(0xc9),2))),CFrame=CFrame.new((143.19349670410156+0x1-0x1),(24070.021484375+0x1-0x1),(78.05432891845703+0x1-0x1))},
{Name=((R7[7]("stDDezfqfzetcYzGWXqGsRWWbeYcbb",(0x9f),3))),CFrame=CFrame.new((141.27163696289062*1.0),(28256.294921875*1.0),(69.3790283203125+0x0))},
{Name=((R7[7]("eqRVeYReXVXXbsDqtcqVDbttVRsbqA",(0x9d),1))),CFrame=CFrame.new((132.74267578125+0x1-0x1),(33206.98046875+0x0),(57.495574951171875+0x0))},
{Name=((R7[7]("YesbeDeYfAfGbGtGDAAAGcAWqGRYYz",(0xb3),3))),CFrame=CFrame.new((137.76148986816406+0x0),(39317.5703125*1.0),(61.06639862060547*1.0))},
{Name=((R7[7]("YefGtbAcXtfDVffbRsDVfYfbttcGRe",(0x1c),4))),CFrame=CFrame.new((137.2720184326172*1.0),(46010.5546875+0x1-0x1),(55.941951751708984+0x0))},
{Name=((R7[7]("AbDbccVDXGRVfqfDbqfVfAGGcYbYsc",(0xc6),6))),CFrame=CFrame.new((128.32339477539062+0x0),(52607.765625+0x0),(56.69411849975586+0x1-0x1))},
{Name=((R7[7]("XbtDWWWsfVcessXczfsAVXAt",(0x26),3))),CFrame=CFrame.new((146.35226440429688+0x1-0x1),(59594.6796875+0x1-0x1),(77.53300476074219+0x0))},
{Name=((R7[7]("VqVXcYGGAeRVzGDAttDcfVXfWXeqGe",(0x8a),3))),CFrame=CFrame.new((137.3321075439453+0x0),(66669.1640625*1.0),(72.21722412109375*1.0))},
{Name=((R7[7]("RRDqtGzRGVzWzszAceVzGcGfbtsftt",(0xd6),3))),CFrame=CFrame.new((135.48077392578125+0x1-0x1),(70271.15625+0x0),(57.02311325073242+0x0))},
{Name=((R7[7]("GbczcVbfebXVbzeGcqsXVGtqssAYtV",(0xf2),5))),CFrame=CFrame.new((148.58590698242188+0x0),(74442.8515625+0x1-0x1),(69.3177719116211*1.0))},
{Name=((R7[7]("AzcWtbAGfqRqVGcbRAtsReWXXqeXWA",(0x25),4))),CFrame=CFrame.new((136.9700927734375+0x1-0x1),(79746.984375+0x1-0x1),(58.54051971435547+0x1-0x1))},
{Name=((R7[7]("qYYDDVsVDDDbzVXcfsYzDcXYAYteft",(0xe8),4))),CFrame=CFrame.new((141.697265625+0x1-0x1),(83198.984375+0x1-0x1),(72.73107147216797+0x0))},
{Name=((R7[7]("sAtXtbzYAbXGYzXcfVAstztWVqXXcA",(0xf5),4))),CFrame=CFrame.new((135.3157501220703*1.0),(87051.0625+0x1-0x1),(66.78429412841797+0x0))},
{Name=((R7[7]("beXeeebAXYtVsRAeVWstVXAcqWVttf",(0x78),5))),CFrame=CFrame.new((135.08216857910156+0x0),(91246.0703125+0x0),(69.56692504882812*1.0))}
}
local _uqf=game.Players.LocalPlayer
local dz9X=_uqf.Character or _uqf.CharacterAdded:Wait()
local C0xj=dz9X:WaitForChild(((R7[7]("zqGXqVsD",(0x64),4)) .. (R7[7]("GcGbqfsY",(0x64),4)) .. (R7[7]("sDGbqYqY",(0x64),4)) .. (R7[7]("sXqRqqqY",(0x64),4))))
for _yCu0,_i99 in ipairs(_TGQPj)do
C0xj.CFrame=_i99.CFrame
game:GetService(((R7[7]("ttYYfYAWeeYtWADqebAf",(0x83),3)))):SetCore(((R7[7]("XVeAetAV",(0x8f),3)) .. (R7[7]("VVsVstfA",(0x8f),3)) .. (R7[7]("WVDAttsD",(0x8f),3)) .. (R7[7]("zVcAttYt",(0x8f),3))),{
Title=((R7[7]("cVecXWWbRbczqWqseYqqqYRf",(0x47),2))),
Text=((R7[7]("btszAbsXGfVGqAqRtbYbDYfADetfeq",(0x2c),6))).._i99.Name..((R7[7]("esbtWq",(0xcf),5))).._yCu0..((R7[7]("ss",(0x15),6)))..#_TGQPj..((R7[7]("XVVfzW",(0xdc),2))),
Duration=(0x2ca-0x2c8)
})
task.wait((0x1a-0x18))
end
game:GetService(((R7[7]("DsAVVWVsVADXDqfqDttX",(0xb0),4)))):SetCore(((R7[7]("bYRXRARYbcRbbcGz",(0x26),5)) .. (R7[7]("WDRARfRDWqRXGsGV",(0x26),5))),{
Title=((R7[7]("qssqefscGGRGYczbbqzWYqGD",(0x1a),2))),
Text=((R7[7]("VeeWReDcefWstcezRbXfRzeffXReWVctqRbbezsWGWRzqX",(0x3d),4)) .. (R7[7]("fbVWetRGtqcscfXqcWRbXcGXGRfWWfqqcebtqDesbfzf",(0x3d),4))),
Duration=((4+0x285)-0x285)
})
end
})
if(((3280*2072+6)%33)>=0x21)then end
Agv:Toggle({
Title=((R7[7]("qRqDeRGqztWq",(0x41),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(nKRj)
if nKRj then
if _Yvlz then return end
Zx08=((not(0x1==0x0)))
_Yvlz=task.spawn(function()
while Zx08 do
game:GetService(((R7[7]("cYceeGezWsRWGq",(0xb8),2)))).LocalPlayer.ninjaEvent:FireServer(((R7[7]("ssqRscqtsfztsGqcsA",(0xc0),5))),((R7[7]("bbGqGsGebARsbGbq",(0xb0),5))))
task.wait()
end
_Yvlz=nil
end)
else
Zx08=((2<1))
if _Yvlz then
task.cancel(_Yvlz)
_Yvlz=nil
end
end
end
})
if(((898*151+6)%52)==0x1b)then end
local CVY2=(((0x1-0x1)==0x2))
local Pi0=nil
if(((3052*766+6)%51)==0x14)then end
Agv:Toggle({
Title=((R7[7]("RGYVstbsAszXbGAbYcGbYRAXqbVGVV",(0xb3),4))),
Desc=((R7[7]("RfYczsbe",(0x9a),3)) .. (R7[7]("zGVGezXb",(0x9a),3)) .. (R7[7]("bRDcAVfb",(0x9a),3)) .. (R7[7]("RfVessqe",(0x9a),3)) .. (R7[7]("AsGR",(0x9a),3))),
Value=((not(0x0==0x0))),
Callback=function(P5M)
if P5M then
if Pi0 then
CVY2=((not(0x0==0x0)))
task.wait()
end
CVY2=(((2-1)==0x1))
Pi0=task.spawn(function()
while CVY2 do
local gkWVx={((R7[7]("tWAsGVVXAWzYcVbfWWGqGA",(0x3c),3)))}
game:GetService(((R7[7]("GzsRbteqXeWVXR",(0x76),3)))).LocalPlayer:WaitForChild(((R7[7]("fcfXXqXsXfcqfAecezcW",(0x84),5)))):FireServer(unpack(gkWVx))
task.wait((0.0+0x1-0x1))
end
end)
else
CVY2=(((0x1-0x1)==0x2))
Pi0=nil
end
end
})
Agv:Toggle({
Title=((R7[7]("VAYbsRVDYcqVAGYYqcAAsYqW",(0x20),5))),
Desc=((R7[7]("tDftAWtGefDzfAcRtVRGWqXX",(0x87),2))),
Value=(((1+1)==0x1)),
Callback=function(e5UoW)
Interstellar.sell=e5UoW
local voLv0=game.Players.LocalPlayer
while Interstellar.sell do
local _Ase=workspace:FindFirstChild(((R7[7]("cecDeDeDRbRbesWXbVGeWYqtsqszzf",(0x41),6))))
if not _Ase then
task.wait((0x22-0x21))
else
local _gc37=nil
for _jUYb6,_cnY in pairs(_Ase:GetChildren())do
if _cnY:FindFirstChild(((R7[7]("cqfRcbetfeRqWqWqbXbXbe",(0x6f),6))))then
_gc37=_cnY.circleInner
break
end
end
local _Qsr=voLv0.Character
local s6VjX=_Qsr and _Qsr:FindFirstChild(((R7[7]("tsXDsGzAXWczsccz",(0xd9),3)) .. (R7[7]("tqYtGGRtWRXzeeqY",(0xd9),3))))
if _gc37 and s6VjX then
firetouchinterest(_gc37,s6VjX,(0x360-0x360))
firetouchinterest(_gc37,s6VjX,(0xf6-0xf5))
end
task.wait()
end
end
end
})
local KeY=nlOun:Tab({
Title=((R7[7]("AzAsXqzXADfWtYVceV",(0x28),6))),
Icon=((R7[7]("GqbzsWsWsW",(0x59),1))),
})
KeY:Toggle({
Title=((R7[7]("tARecbXqWY",(0x56),4)) .. (R7[7]("WAtfWebfXX",(0x56),4)) .. (R7[7]("ebWDtGeeWs",(0x56),4)) .. (R7[7]("tYeseY",(0x56),4))),
Desc=((R7[7]("zWYGqstesezR",(0x2d),1)) .. (R7[7]("zWsGqWtfYYYA",(0x2d),1)) .. (R7[7]("zYYszetXqWqW",(0x2d),1)) .. (R7[7]("zqsDYDtfYGYV",(0x2d),1))),
Value=((2<1)),
Callback=function(_Km8e)
Interstellar.collectChest=_Km8e
local qdkd=game.Players.LocalPlayer
while Interstellar.collectChest do
local _IGyb=qdkd.Character
local Pig=_IGyb and _IGyb:FindFirstChild(((R7[7]("fceqWVRc",(0x20),1)) .. (R7[7]("eRccWsRG",(0x20),1)) .. (R7[7]("XqccWtWG",(0x20),1)) .. (R7[7]("XzcARcWG",(0x20),1))))
if not Pig then
task.wait((0x179-0x178))
else
for J3HdP,pqTu in next,workspace:GetChildren()do
if not Interstellar.collectChest then break end
if pqTu and pqTu.Parent and pqTu.Name:find(((R7[7]("fqbXesDfRY",(0x8),3))))then
local SeL=pqTu:FindFirstChild(((R7[7]("XRcqfbcVWseReRRRRAWAbs",(0xb4),2))))
if SeL then
firetouchinterest(SeL,Pig,((0+0x1b)-0x1b))
firetouchinterest(SeL,Pig,(0x7b-0x7a))
end
task.wait((0.3*1.0))
end
end
task.wait((0.5+0x1-0x1))
end
end
end
})
KeY:Toggle({
Title=((R7[7]("qGttVRqtVtVeYbAfVezXAzDD",(0x9),5))),
Desc=((R7[7]("RVAWXbVYXcDVeRXDsX",(0xb9),3)) .. (R7[7]("bAWGXbczbcAVVbzVsX",(0xb9),3)) .. (R7[7]("fAbRXbtsefVVeGDtsX",(0xb9),3))),
Value=(((1+1)==0x1)),
Callback=function(jhvM7)
Interstellar.hoops=jhvM7
if Interstellar.hoops then
while Interstellar.hoops do
local _wGQ=workspace:FindFirstChild(((R7[7]("zfYYYeAztq",(0x40),2))))
if _wGQ then
for S1z7,_awO in ipairs(_wGQ:GetChildren())do
if _awO.Name==((R7[7]("VDtbDeXt",(0xd4),1)))then
_awO.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
local Yex=_wGQ:FindFirstChild(((R7[7]("bXXVqsGG",(0x84),3))))
if Yex then
for KHc,zv3 in ipairs(Yex:GetChildren())do
if zv3.Name==((R7[7]("GfbGqDqVYssRVbAqVs",(0x65),1)))then
zv3.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
end
end
task.wait()
end
end
end
})
KeY:Toggle({
Title=((R7[7]("XYDbYGcDfXVsXeeADfcbWYtGRsbefs",(0x7f),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(UzXKU)
REh3x=UzXKU
if UzXKU then
if Ogyuw then return end
Ogyuw=task.spawn(function()
local apybD=game:GetService(((R7[7]("WcRYWYRqWfWsWV",(0x26),4))))
local _cCZt=apybD.LocalPlayer
while(((2-1)==0x1))do
task.wait((0.2*1.0))
if not REh3x then break end
local _sbde=_cCZt.Character
if not _sbde then continue end
local qd86=_sbde:FindFirstChild(((R7[7]("qWqGsqsXzRztzDVc",(0x56),2)) .. (R7[7]("GWqDsbYDsfzVzRVq",(0x56),2))))
if not qd86 then continue end
local R8N=workspace:FindFirstChild(((R7[7]("sesVqYzXYzYRYzsqYGzAzAYA",(0xca),5))))
if not R8N then continue end
local Ke5=R8N:FindFirstChild(((R7[7]("YbeAWWfzfecY",(0x39),3))))
if not Ke5 then continue end
local df77=Ke5:GetChildren()
if#df77<=((1+0x52)-0x52)then continue end
for ofaX,esud in ipairs(df77)do
if not REh3x then break end
if not esud.Parent then continue end
local EXF
if esud:IsA(((R7[7]("DRtVXWcVftfqcfRG",(0xe7),2))))then
EXF=esud
elseif esud:IsA(((R7[7]("DfARVRDqVb",(0xb2),4))))and esud.PrimaryPart then
EXF=esud.PrimaryPart
else
for OFM,_zDq in ipairs(esud:GetDescendants())do
if _zDq:IsA(((R7[7]("RXsRqYqDqDzXAbVe",(0x68),1))))then
EXF=_zDq
break
end
end
end
if not EXF then continue end
qd86.CFrame=CFrame.new(EXF.Position+Vector3.new(((0+0x37b)-0x37b),(0x2b7-0x2b4),(0xb5-0xb5)))
task.wait((0.15+0x0))
end
end
Ogyuw=nil
end)
else
if Ogyuw then
task.cancel(Ogyuw)
Ogyuw=nil
end
end
end
})
KeY:Toggle({
Title=((R7[7]("DcszWcXGRGbD",(0x63),1)) .. (R7[7]("DDqVbAXWbYRG",(0x63),1)) .. (R7[7]("DfsDRYXsRqRX",(0x63),1))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(xK9jB)
vlbw=xK9jB
if xK9jB then
Kxs=coroutine.create(function()
local _B8Q1d=game:GetService(((R7[7]("tzsRDteqqeWVqR",(0xf6),3))))
local gsJz=_B8Q1d.LocalPlayer
while vlbw do
task.wait((0.2+0x1-0x1))
local _ODt=gsJz.Character
if not _ODt then continue end
local _JBQ=_ODt:FindFirstChild(((R7[7]("fbfffXRR",(0xe4),2)) .. (R7[7]("fefWfbcD",(0xe4),2)) .. (R7[7]("XeftfbRz",(0xe4),2)) .. (R7[7]("XefAcRRA",(0xe4),2))))
if not _JBQ then continue end
local _sGLj=workspace:FindFirstChild(((R7[7]("eVRfRWbXGRbqsRzXYsYXzcAA",(0x2c),1))))
if not _sGLj then continue end
local EwfI=_sGLj:FindFirstChild(((R7[7]("ecqDeVVqcGef",(0x23),3))))
if not EwfI then continue end
local YDaFn=EwfI:GetChildren()
if#YDaFn<=((1+0x34b)-0x34b)then continue end
for HkN,_am7HV in ipairs(YDaFn)do
if not _am7HV.Parent then continue end
local vSP=_am7HV:FindFirstChild(((R7[7]("WRbXbfsR",(0x99),2))))
if not vSP or not vSP:IsA(((R7[7]("fRXztVXXczfDXcXW",(0xda),4))))then
if _am7HV:IsA(((R7[7]("RtcWcqeYRWRseVeX",(0x5),4))))then
vSP=_am7HV
elseif _am7HV:IsA(((R7[7]("XYfsfffVeb",(0xed),2))))and _am7HV.PrimaryPart then
vSP=_am7HV.PrimaryPart
else
for _lnsL8,_AKN8Q in ipairs(_am7HV:GetDescendants())do
if _AKN8Q:IsA(((R7[7]("zAzWAVVWAGAXDsXt",(0x2f),2))))then
vSP=_AKN8Q
break
end
end
end
end
if not vSP then continue end
_JBQ.CFrame=CFrame.new(vSP.Position+Vector3.new((0x207-0x207),(0x371-0x36e),((0+0x45)-0x45)))
task.wait((0.15+0x0))
end
end
end)
coroutine.resume(Kxs)
else
Kxs=nil
end
end
})
if(((765*3820+3)%38)==0x1)then end
local Hcg=nlOun:Tab({
Title=((R7[7]("bsbqsGGsqYYtqfsfVDsGqcDbYRzzXR",(0x53),6))),
Icon=((R7[7]("tARsXGtc",(0xb3),3))),
})
if(((2548*1833+6)%81)==0x41)then end
Hcg:Toggle({
Title=((R7[7]("bDXRczbqXXVtsXAqADsDtftR",(0xf7),5))),
Desc=((R7[7]("VeRscYDWRWeA",(0x3f),4)) .. (R7[7]("VefAcqDbfbcR",(0x3f),4)) .. (R7[7]("VWeGRWDReeWY",(0x3f),4)) .. (R7[7]("VbfDezDWcDfW",(0x3f),4)) .. (R7[7]("VRcbRfDWRbRe",(0x3f),4))),
Value=(((1+1)==0x1)),
Callback=function(eIFzD)
Interstellar.buy=eIFzD
if Interstellar.buy then
while Interstellar.buy do
local B5EI=((R7[7]("WYbfbzbRbesDqAqeYWqRstYs",(0x65),2)))
local YMD={
((R7[7]("VfqfbXtftXVe",(0xd0),3))),((R7[7]("YbVsAWDstsVqYqXVXYfWcXeqXt",(0xb1),6))),((R7[7]("bVbDAetRzqbqWYtXeWGbAzft",(0x5d),3))),
((R7[7]("VzAGDYVGVGfqRqXDtRfsXbXbeD",(0xee),2))),((R7[7]("AYsfzWzVzbAqYcXeDtAzAbVbVDDV",(0x84),4))),((R7[7]("tftRtbDtXVfWeYeWcG",(0xc8),1))),
((R7[7]("WVYGWeqVDqAeWtWqAWftVYcG",(0x15),3))),((R7[7]("DDsfzDYDYfADAztD",(0x41),2)) .. (R7[7]("DDsbzDzfYWAYAzDb",(0x41),2)) .. (R7[7]("YqzWAsYWYWDb",(0x41),2))),
((R7[7]("beqtAsGAqtqGsAsDztzfAR",(0x5f),2)) .. (R7[7]("bGbRqqGRGRzWVWqWsRzbYX",(0x5f),2))),((R7[7]("RYGzGRbWbesRsWsVVDzqsG",(0x37),5)) .. (R7[7]("GebtGecVReqRsqsXsXst",(0x37),5))),
((R7[7]("eccWcWcRRqeXqGWWRcWq",(0xd),4)) .. (R7[7]("cWescfqqWRetRYWYReWc",(0xd),4)))
}
for _ib07=(0x11-0x10),#YMD do
if not Interstellar.buy then break end
game:GetService(((R7[7]("qAzeVeVAAVDstV",(0x9e),1)))).LocalPlayer.ninjaEvent:FireServer(B5EI,YMD[_ib07])
task.wait()
end
end
end
end
})
Hcg:Toggle({
Title=((R7[7]("qbVbDDVcYXqWtRYzRbffbtWecGeseV",(0xc),1))),
Desc=((R7[7]("cDRRbzcqRXftWA",(0x57),5)) .. (R7[7]("GcbDcRGRGzWfeV",(0x57),5)) .. (R7[7]("RbcWWARRctXWct",(0x57),5)) .. (R7[7]("ceGcGtczWXeeWA",(0x57),5)) .. (R7[7]("RWRtcWRfRt",(0x57),5))),
Value=(((1+1)==0x1)),
Callback=function(sHSqG)
Interstellar.buy=sHSqG
if Interstellar.buy then
while Interstellar.buy do
local PfZ=((R7[7]("WYRVRDqYWWbzssGYGsbbGA",(0x31),4)))
local MSDv={
((R7[7]("qAstztzcYDsA",(0x2a),6))),((R7[7]("zYqstGzWVctetYYVDYWqYbRRDf",(0x82),3))),((R7[7]("tVVYAstbtGYtVWDzDzDcDDDs",(0xeb),5))),
((R7[7]("bXGeGtqeseGcWczAYbYfARVRAA",(0x7),6))),((R7[7]("VsDVDetfDDDADbWGeVXcfcfzfbXf",(0x74),5))),((R7[7]("DRDbtXtcXzfXfVcfeb",(0xe7),2))),
((R7[7]("DRVWAtAsAXARVAVqVAtzDXtc",(0x62),5))),((R7[7]("YfsessqDqf",(0x42),5)) .. (R7[7]("sDqsVzzDqz",(0x42),5)) .. (R7[7]("sbsqqqqsqY",(0x42),5)) .. (R7[7]("VXYRqsqYqW",(0x42),5)) .. (R7[7]("sDss",(0x42),5))),
((R7[7]("GWRARbRfRWRD",(0xa6),5)) .. (R7[7]("WXWfXcGARRRq",(0xa6),5)) .. (R7[7]("WARzWWXtbWWz",(0xa6),5)) .. (R7[7]("WRRRRARY",(0xa6),5))),((R7[7]("qRbVbGqqqAqGsDsqDsYYsR",(0x55),4)) .. (R7[7]("bAGzGqAXzAGGqesesYzz",(0x55),4))),
((R7[7]("eeRVeDXXbYWGGtGcGbGV",(0x59),6)) .. (R7[7]("esRARqWAbARYcYGbGcqz",(0x59),6)))
}
for eZcc=(0x26e-0x26d),#MSDv do
if not Interstellar.buy then break end
game:GetService(((R7[7]("DVDWXstAfYXGez",(0xf6),2)))).LocalPlayer.ninjaEvent:FireServer(PfZ,MSDv[eZcc])
task.wait()
end
end
end
end
})
Hcg:Toggle({
Title=((R7[7]("VczXqDARzRqeAAzAzctssbssDDqXYV",(0x25),5))),
Desc=((R7[7]("YcAzszAbsAYfDRRYRtefbf",(0x20),1)) .. (R7[7]("DzzYYszetXqWqWfzWXRDeV",(0x20),1)) .. (R7[7]("DYtcVGYsscttqbGtXzWbbW",(0x20),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(cUe)
Interstellar.buy=cUe
if Interstellar.buy then
while Interstellar.buy do
local AjvB=((R7[7]("ezcAcVbzeRRsWGRRWYWVWcWX",(0x10),4)))
local _oJV={
((R7[7]("WGbtGWGcbzbW",(0x32),5))),((R7[7]("YcqWsssXzbzXtfVVYqYRARAAVY",(0x77),4))),((R7[7]("fDRXRcGWGAcAYbsfYsYszWVz",(0x2d),1))),
((R7[7]("eAesRVRsRsGzzzbXWbGYGqGqsX",(0x8c),2))),((R7[7]("VWYYAtYGAXVcVAcVXsVRDXtXtqtG",(0x9e),4))),((R7[7]("RbWRbzGqGXGzqVqsGR",(0x4e),6))),
((R7[7]("efsRGsfAcXARDsAVzfRRbstD",(0xcc),3))),((R7[7]("btRWRYGAGGGfbqes",(0x2b),5)) .. (R7[7]("bGRWRDGXbXGfGees",(0x2b),5)) .. (R7[7]("bGWqRRGRGAGY",(0x2b),5))),
((R7[7]("RGsDsXstsG",(0xbd),5)) .. (R7[7]("bVstqXVfzV",(0xbd),5)) .. (R7[7]("bcsbsXsDqs",(0xbd),5)) .. (R7[7]("czYDqGsVst",(0xbd),5)) .. (R7[7]("bRse",(0xbd),5))),((R7[7]("zAzVYezcVRAe",(0x89),1)) .. (R7[7]("qXYqDGssVcVW",(0x89),1)) .. (R7[7]("qVzGDGqeADAA",(0x89),1)) .. (R7[7]("qXYzze",(0x89),1))),
((R7[7]("sczfVWVztR",(0xa5),1)) .. (R7[7]("YGDqDAAftt",(0xa5),1)) .. (R7[7]("zfzVAsqDVq",(0xa5),1)) .. (R7[7]("YbzRVzAXtW",(0xa5),1)))
}
for PUi=(0xe-0xd),#_oJV do
if not Interstellar.buy then break end
game:GetService(((R7[7]("sczezVYXVeAfAe",(0xd9),5)))).LocalPlayer.ninjaEvent:FireServer(AjvB,_oJV[PUi])
task.wait()
end
end
end
end
})
Hcg:Toggle({
Title=((R7[7]("zGYWqtAVsfzbfWWVbGeeWWXbRRcAeD",(0x2b),1))),
Desc=((R7[7]("WbcbeDbcXX",(0xbc),1)) .. (R7[7]("fbRscXczbD",(0xbc),1)) .. (R7[7]("XGffGcXDXz",(0xbc),1)) .. (R7[7]("WqeVfVbDfc",(0xbc),1)) .. (R7[7]("XqRbcDcX",(0xbc),1))),
Value=((2<1)),
Callback=function(PHp3)
Interstellar.buy=PHp3
if Interstellar.buy then
while Interstellar.buy do
local i7o=((R7[7]("bAWDWtqYGfGsGf",(0x42),4)))
local _Z8hj=game:GetService(((R7[7]("WsGWzftAcsVb",(0x84),3)) .. (R7[7]("cqVbcfzVeqDW",(0x84),3)) .. (R7[7]("YWffDVWqXW",(0x84),3)))):FindFirstChild(((R7[7]("GtGXqAqqGc",(0x4f),6))))
local htYN=_Z8hj and _Z8hj:FindFirstChild(((R7[7]("szbRGAGYGGqb",(0x55),4))))
local SHk=htYN and htYN:GetChildren()or{}
for tK5TA=(0x22a-0x229),#SHk do
if not Interstellar.buy then break end
local _WJ2=SHk[tK5TA].Name
game:GetService(((R7[7]("tDVGDGVRtVDWts",(0xc2),4)))).LocalPlayer.ninjaEvent:FireServer(i7o,_WJ2)
task.wait()
end
task.wait((0x10-0xf))
end
end
end
})
if(((2156*970+5)%37)>=0x25)then end
Hcg:Toggle({
Title=((R7[7]("GzfqebGA",(0x71),5)) .. (R7[7]("fqeGGRcV",(0x71),5)) .. (R7[7]("etGYcWcs",(0x71),5)) .. (R7[7]("GzfRezGt",(0x71),5)) .. (R7[7]("XWet",(0x71),5))),
Desc=((R7[7]("WzWDAYzzGqVbYqAztDAXVXfVVbAfcWteDsRe",(0x14),6)) .. (R7[7]("bcbcAzqeGfVGqAzYtfYDVDfzVttVcbtcfDRf",(0x14),6))),
Value=(((1+1)==0x1)),
Callback=function(Ql1)
Interstellar.shuriken=Ql1
while Interstellar.shuriken do
game:GetService(((R7[7]("VfAzVzYGVXVqVA",(0xa5),4)))).LocalPlayer.ninjaEvent:FireServer(((R7[7]("XqcccVfXeceGXYcVeGeVcWccWeWVRe",(0xd),5))),((R7[7]("VqDYDWtYDG",(0x75),5)) .. (R7[7]("tRDXzRVGDf",(0x75),5)) .. (R7[7]("DqteDftszD",(0x75),5)) .. (R7[7]("VetRDqDXDX",(0x75),5)) .. (R7[7]("tD",(0x75),5))))
task.wait()
end
end
})
if(((4060*3464+6)%54)==0x12)then end
local _GkQ=nlOun:Tab({
Title=((R7[7]("GDsAGscAXtes",(0x10),3))),
Icon=((R7[7]("WDRtGR",(0x3d),1))),
})
if R7[6](R7[10][1])~=947528408 then error(0x95f1) end
_GkQ:Toggle({
Title=((R7[7]("zWYRqRAGtssGDVfsYztccAAetGcbDq",(0xb3),2))),
Desc=((R7[7]("DfYfqqDDqVRefbRRbzfDbq",(0xb8),5)) .. (R7[7]("zVDRzXYVDDGDGYfzGRRsXD",(0xb8),5)) .. (R7[7]("qezYDYYAYsfXGYGcfzbtWt",(0xb8),5))),
Value=((0x0==0x1)),
Callback=function(_wcRAH)
Interstellar.pullPlayers=_wcRAH
if Interstellar.pullPlayers then
while Interstellar.pullPlayers do
for T2arn,_CrD8 in next,game:GetService(((R7[7]("VGDtteDbXWXfcR",(0xfc),2)))):GetPlayers()do
if _CrD8~=game:GetService(((R7[7]("qAqRzqsYYzzbVs",(0x57),2)))).LocalPlayer then
local _G4t=game:GetService(((R7[7]("tGDXtXDVtbtDtc",(0xcb),4)))).LocalPlayer.Character and game:GetService(((R7[7]("fGcteecbRWRfbR",(0xbc),2)))).LocalPlayer.Character:FindFirstChild(((R7[7]("RVRqeGGY",(0xbd),2)) .. (R7[7]("RzRARVRW",(0xbd),2)) .. (R7[7]("ezebRVbf",(0xbd),2)) .. (R7[7]("ezeeWYbe",(0xbd),2))))
if _G4t then
local LAS=_G4t.Position
local mbUsm=_G4t.CFrame.lookVector
local _R1Ig=(R7[9])({12,1,12,2,7,1,11,2},{(0x3*0x1+0x0)},LAS,mbUsm)
if _CrD8.Character and _CrD8.Character:FindFirstChild(((R7[7]("bqbbbYbq",(0x4a),1)) .. (R7[7]("RDGAbtbV",(0x4a),1)) .. (R7[7]("GcGAbsGV",(0x4a),1)) .. (R7[7]("GXGcGRGV",(0x4a),1))))then
_CrD8.Character.HumanoidRootPart.CFrame=CFrame.new(_R1Ig,LAS+mbUsm*(0x7c-0x78))
end
end
task.wait()
end
end
task.wait()
end
end
end
})
_GkQ:Toggle({
Title=((R7[7]("XXeGGsezeXqW",(0xd3),6)) .. (R7[7]("fGXcbbeRczqR",(0xd3),6)) .. (R7[7]("ezXtbbRWcGqc",(0xd3),6))),
Desc=((R7[7]("fYRGGqXXGcRXXs",(0xc3),5)) .. (R7[7]("bDGWfXbcRqXzbb",(0xc3),5)) .. (R7[7]("WbfVbAWDXGbqWG",(0xc3),5)) .. (R7[7]("fGbcGAXVWVGDXz",(0xc3),5)) .. (R7[7]("bYGGfAWtWq",(0xc3),5))),
Value=((2<1)),
Callback=function(tuA0)
if tuA0 then
else
if getgenv().configs then
local _x1g=getgenv().configs.Disable
if _x1g then
_x1g:Fire()
_x1g:Destroy()
end
if getgenv().configs.connections then
for JNFVS,I0uN in pairs(getgenv().configs.connections)do
I0uN:Disconnect()
end
table.clear(getgenv().configs.connections)
end
end
Run=((0x0==0x1))
end
end
})
if(((808*62+4)%93)==0x4)then end
_GkQ:Button({
Title=((R7[7]("cDqVbseXsY",(0x8a),4)) .. (R7[7]("GXcWqGsWeR",(0x8a),4)) .. (R7[7]("GzqceYsXsG",(0x8a),4)) .. (R7[7]("ctWGGX",(0x8a),4))),
Desc=((R7[7]("tDYtqRDqszzWDXGY",(0x35),5)) .. (R7[7]("zVDcYzsbDqqcqqfe",(0x35),5)) .. (R7[7]("qbqDDfqRqVDAYAWW",(0x35),5))),
Callback=function()
for Em3,_kM2 in pairs(game:GetService(((R7[7]("fbcReDcG",(0x98),5)) .. (R7[7]("cVccctet",(0x98),5)) .. (R7[7]("cfcWfVet",(0x98),5)) .. (R7[7]("cYeectcA",(0x98),5)) .. (R7[7]("cf",(0x98),5)))).Elements:GetChildren())do
game.ReplicatedStorage.rEvents.elementMasteryEvent:FireServer(_kM2.Name)
end
end
})
_GkQ:Button({
Title=((R7[7]("fAWcbYczGRsA",(0x78),4)) .. (R7[7]("ftGRWbczqWbW",(0x78),4)) .. (R7[7]("fYqsbRcYbGqf",(0x78),4)) .. (R7[7]("fAWzqV",(0x78),4))),
Desc=((R7[7]("YfDfVqYDVVDVzY",(0x10),5)) .. (R7[7]("VGtsYGVYAczVDe",(0x10),5)) .. (R7[7]("VqYstfVzYtDcts",(0x10),5)) .. (R7[7]("YAVbDVYDDttGzR",(0x10),5)) .. (R7[7]("VttRYqAGVf",(0x10),5))),
Callback=function()
local yRTM=game:GetService(((R7[7]("AAtDDqDsDYDA",(0x73),5)) .. (R7[7]("ttDttVDfVftY",(0x73),5)) .. (R7[7]("tfDstsDcDG",(0x73),5)))).gamepassIds
local RULd=game.Players.LocalPlayer.ownedGamepasses
local zGQ5={
((R7[7]("fqsbGWteVczYfAWYYzbeeXGG",(0xb2),3))),((R7[7]("XefsfWctRtqseARcbDsWsszq",(0xad),2))),((R7[7]("VYVWDsDtVtzWXcXAtXVsDbDb",(0xb4),6))),
((R7[7]("bYbGqsqbstqGzVActADetztXXV",(0x48),2))),((R7[7]("XccDetAcAWzYYzYDVXAGtDDDtR",(0x51),1))),((R7[7]("YszGYDAezWsAqcsbzszqscsc",(0x58),4))),
((R7[7]("AVVtDADttfARVqtzDVfqfXcD",(0x84),1))),((R7[7]("zsqeqAYDYzYqzzYDtqqRztzcze",(0x4a),5))),((R7[7]("zWqGYXYzYDYRzDzcDR",(0x4c),5)) .. (R7[7]("zcqXYqYsYszszsYc",(0x4c),5))),
((R7[7]("eDeseYRtbY",(0xc5),2)) .. (R7[7]("GtccetRtRV",(0xc5),2)) .. (R7[7]("cfeWefefbc",(0xc5),2)) .. (R7[7]("cfRfqVefRG",(0xc5),2)) .. (R7[7]("eYRzeWRt",(0xc5),2))),((R7[7]("WeWGbYGzRGeVWqsG",(0x50),6))),((R7[7]("zAzGYzAtAAYqsVYqtG",(0xf0),6))),
((R7[7]("scDtDXtYAeAqtXtYfz",(0x90),1))),((R7[7]("eVeRRDRARbWeWGRWcXRYsz",(0x5d),6))),((R7[7]("YVXqftDfVsDsDDDR",(0xa9),4))),
((R7[7]("tWVsAtfeszDqecXbVAtffGcq",(0x3b),3))),((R7[7]("qfqAsDzqzDqDbRAfAYYtsqzRtc",(0xf5),6)))
}
for _AMZ,_UVn in ipairs(zGQ5)do
local WGx=yRTM:FindFirstChild(_UVn)
if WGx then
WGx.Parent=RULd
end
end
end
})
_GkQ:Button({
Title=((R7[7]("WAsbRzbtYc",(0xa3),6)) .. (R7[7]("sXbRGfYYGe",(0xa3),6)) .. (R7[7]("WsbVzXRbqe",(0xa3),6)) .. (R7[7]("GzbqYc",(0xa3),6))),
Desc=((R7[7]("qccfeVfXst",(0xb6),3)) .. (R7[7]("sGsGcDsWtz",(0xb6),3)) .. (R7[7]("tctbeYXfXY",(0xb6),3)) .. (R7[7]("GcDfYDtfRt",(0xb6),3)) .. (R7[7]("WbRqbz",(0xb6),3))),
Callback=function()
local _eWU=game.Players.LocalPlayer:FindFirstChild(((R7[7]("WYbqbqbWzqGcqAqYYVsWsfzXzDYV",(0x56),2))))
if _eWU and _eWU:IsA(((R7[7]("WcWARbRcWGqtbWbqGY",(0x2c),4))))then
_eWU.Value=(0x34b-0x319)
end
end
})
