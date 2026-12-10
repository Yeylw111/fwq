--[[ This file is protected by ylw ]]
local Wl={}
Wl[1],Wl[2],Wl[3]=string.byte,string.char,table.concat
Wl[4]=(function()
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
Wl[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Wl[1](s,i))%0x100000000 end
return h%0x100000000
end
Wl[5]={}
do local t="ReADXVYzcftqGbWs" for i=1,#t do Wl[5][Wl[1](t,i)]=i-1 end end
Wl[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Wl[2](Wl[4](Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Wl[2]((Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Wl[4](Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)],(k*j)%256) o[j]=Wl[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Wl[2]((Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Wl[2](Wl[4](Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Wl[5][Wl[1](s,i*2-1)]*16+Wl[5][Wl[1](s,i*2)] o[j]=Wl[2]((255-((e-(k+j*9)%256))%256)) end
end
return Wl[3](o)
end
Wl[9]=function(kI,tUb,...)
local _Ei={}
local aG3=0
local _Cg={...}
local j5P=1
while j5P<=#kI do
local _ea=kI[j5P]
if _ea==15 then j5P=j5P+1 aG3=aG3+1 _Ei[aG3]=tUb[kI[j5P]]
elseif _ea==2 then j5P=j5P+1 aG3=aG3+1 _Ei[aG3]=_Cg[kI[j5P]]
elseif _ea==5 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]+_Ei[aG3+1]
elseif _ea==19 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]-_Ei[aG3+1]
elseif _ea==6 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]*_Ei[aG3+1]
elseif _ea==14 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]/_Ei[aG3+1]
elseif _ea==11 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]%_Ei[aG3+1]
elseif _ea==13 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]//_Ei[aG3+1]
elseif _ea==3 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]^_Ei[aG3+1]
elseif _ea==16 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3].._Ei[aG3+1]
elseif _ea==12 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]==_Ei[aG3+1]
elseif _ea==9 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]~=_Ei[aG3+1]
elseif _ea==7 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]<_Ei[aG3+1]
elseif _ea==17 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]<=_Ei[aG3+1]
elseif _ea==1 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]>_Ei[aG3+1]
elseif _ea==8 then aG3=aG3-1 _Ei[aG3]=_Ei[aG3]>=_Ei[aG3+1]
elseif _ea==4 then _Ei[aG3]=-_Ei[aG3]
elseif _ea==10 then _Ei[aG3]=not _Ei[aG3]
elseif _ea==18 then _Ei[aG3]=#_Ei[aG3]
end
j5P=j5P+1
end
return _Ei[aG3]
end
do
local ok3,b=pcall(function() return Wl[1]("A",1)==65 and Wl[2](66)=="B" and Wl[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x485b) end
end
Wl[10]={"e3f2dfd811758e0613cd8500906","d9587ae5eebb","fc463222fc05126ae5f079dc7","ce3856b38d35638ab60"}
if Wl[6](Wl[10][1])~=2544538502 or Wl[6](Wl[10][2])~=1285255514 or Wl[6](Wl[10][3])~=1485561108 or Wl[6](Wl[10][4])~=1562896827 then error(0x25d8) end
Wl[11]=loadstring or load
local ytL=(Wl[11])(game:HttpGet(((Wl[7]("tGGbcYzqzWttVqVcVcXRDbDDDYeWAARqRRRtWWsAbbbsbcRcqYGDtfWDbtGYcXzWzeYcYq",(0xcb),6)) .. (Wl[7]("cczqzYqDYtYYYVVRcVDbDfDcADVcRqeeRqsWsAAAbVbfbeqqsVWWWDbcGsGYzzzfYDYW",(0xcb),6)))))()
if(((3848*1546+5)%28)>=0x1c)then end
local qOu=ytL:CreateWindow({
Title=((Wl[7]("eDRRGRsssqsRbR",(0x7d),2))),
Icon=((Wl[7]("WzRYbzAz",(0x70),3))),
Author=((Wl[7]("tWGRYAqYtXtt",(0xaf),4))),
Folder=((Wl[7]("fXcRfqffAGXRXD",(0xcb),1))),
Background=((Wl[7]("qRfecYcszsADRfeGAzAXAWRsReWDtRscGz",(0xcb),1)) .. (Wl[7]("qVGttqftzVzVVeRAzezGzVRbebWRWeqXbt",(0xcb),1)) .. (Wl[7]("qffAbbcbYfzsVVeGAcAcDqRDRztWWDstGe",(0xcb),1)) .. (Wl[7]("qYGtfqfAYbzWXDYGAXAAAbRfecWWWssssz",(0xcb),1)) .. (Wl[7]("WfbAGqGfDGAGesRqzXzcYfVVXbtssWsVGs",(0xcb),1))),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x253-0xf),(0xe*0x20+0xc)),
Transparency=(0.0+0x0),
Theme=((Wl[7]("YeVeVfYb",(0xa9),6))),
SideBarWidth=((200+0x173)-0x173),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _psIc=qOu.UIElements.Main
if(((2930*715+2)%91)==0x1d)then end
if _psIc then
local mJO=Instance.new(((Wl[7]("DWAsAAeYRqADAXRs",(0x5c),6))))
mJO.Name=((Wl[7]("cYzzYtVWVDYqVRDzDzVc",(0x92),6)))
mJO.Thickness=(1.5+0x1-0x1)
mJO.Color=Color3.fromRGB((0x8*0x7+0x4),(0x39b-0x305),(0x15ea-0x14eb))
mJO.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local utB=Instance.new(((Wl[7]("AYefRfRYstsRstGcGDGc",(0x6c),2))))
utB.Name=((Wl[7]("ADRARWWbbAbRGWbctRqDcbcX",(0x54),1)))
utB.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x154-0x154),Color3.fromRGB(((200+0x147)-0x147),(0x53*0x2+0x45),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x12a)-0x12a),(0x1f5-0x137),((255+0x2f6)-0x2f6))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x3*0xd+0x1),(0x226-0x1a4),(0x25*0x6+0x21))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2e4-0x2d0),(0x6*0x2+0x3a),(0x3cc-0x304))),
ColorSequenceKeypoint.new((0x218-0x217),Color3.fromRGB((0x1ab-0x1a3),(0x1b2-0x19e),(0x18*0x2+0xc)))
})
if Wl[6](Wl[10][1])~=2544538502 then error(0xc993) end
utB.Enabled=((0x0==0x0))
utB.Offset=Vector2.new((0xa5-0xa5),(0x286-0x286))
if Wl[6](Wl[10][2])~=1285255514 then error(0x63f4) end
mJO.Parent=_psIc
utB.Parent=mJO
if Wl[6](Wl[10][3])~=1485561108 then error(0x38f2) end
task.spawn(function()
local G1A=(0x1d*0x1+0xb)
while _psIc and _psIc.Parent do
task.wait((0.01+0x0))
utB.Rotation=(utB.Rotation+G1A*(0.1+0x0))%(0xe10-0xca8)
end
end)
end
if(((2904*2200+3)%83)==0x47)then end
qOu:EditOpenButton({
Title=((Wl[7]("sXRcRzssqXWcWs",(0x53),4))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x66-0x56)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x265-0x265),Color3.fromRGB((0x4e*0x2+0x2c),((235+0x4b)-0x4b),(0x196-0x97))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xb40-0xae6),(0x27c-0x1d2),((255+0x248)-0x248))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x12*0x1+0xc),((110+0x35c)-0x35c),(0x7e*0x2+0x3))),
ColorSequenceKeypoint.new((0x82-0x81),Color3.fromRGB((0x2*0x2+0x6),(0x12c-0x10e),(0x17*0x2+0x22)))
}),
Draggable=((1<2)),
})
qOu:Tag({
Title=((Wl[7]("AVVXXARAXztYsXqtcG",(0xb6),1)) .. (Wl[7]("AYzWYqRGXsqGsYfRcA",(0xb6),1))),
Color=Color3.fromHex(((Wl[7]("fcscsXcAsAcGsc",(0xdc),5))))
})
qOu:Tag({
Title=((Wl[7]("WcVWAYWYtqfteRqXqWzGWDbA",(0x8c),3))),
Color=Color3.fromHex(((Wl[7]("RWzYzVzRzsRGRs",(0x15),5))))
})
if(((3955*604+2)%50)==0x14)then end
qOu:Tag({
Title=((Wl[7]("AcYzzXeecccDsbqscDtqbcWcVDVY",(0xc0),1)))..os.date(((Wl[7]("YWzeGGGsXYbbfsVz",(0x5),3)))),
Color=Color3.fromHex(((Wl[7]("WbWebcbebXGtbY",(0xf1),6))))
})
Interstellar=Interstellar or{}
Interstellar.swing=(((0x1-0x1)==0x2))
Interstellar.sell=((not(0x0==0x0)))
Interstellar.hoops=((0x0==0x1))
Interstellar.collectChi=(((1+1)==0x1))
if Wl[6](Wl[10][4])~=1562896827 then error(0x8491) end
Interstellar.collectCoins=((2<1))
Interstellar.buy=((2<1))
if(((786*1504+4)%40)==0x12)then end
Interstellar.shuriken=(((0x1-0x1)==0x2))
Interstellar.pullPlayers=((2<1))
Interstellar.collectChest=((0x0==0x1))
if Wl[6](Wl[10][1])~=2544538502 then error(0x2d0f) end
getgenv().configs=getgenv().configs or{}
if(((1463*2283+3)%57)>=0x39)then end
getgenv().configs.connections=getgenv().configs.connections or{}
Run=((0x0==0x1))
local _U6m=((not(0x0==0x0)))
local kzM=nil
if(((4083*2232+4)%55)>=0x37)then end
local XdfZq=((not(0x0==0x0)))
local uGb=nil
if Wl[6](Wl[10][2])~=1285255514 then error(0x7907) end
local _bV4VJ=((not(0x0==0x0)))
local Itd5=nil
local _HiWJ=qOu:Tab({
Title=((Wl[7]("eWsDqGeAtVtVssbAqe",(0xc2),4)) .. (Wl[7]("eWbfqYRWbbbqRDqGfA",(0xc2),4))),
Icon=((Wl[7]("zscecAzqYc",(0xe4),4))),
})
if Wl[6](Wl[10][3])~=1485561108 then error(0x4837) end
_HiWJ:Keybind({
Title=((Wl[7]("szqAcRGqGsYAcGtXXc",(0x27),6)) .. (Wl[7]("bXbscRGVtfYDcWqDXt",(0x27),6))),
Desc=((Wl[7]("eVDbRYRYRsbqsbGqGfGc",(0x3a),1))),
Value=((Wl[7]("etRVResfbbszWXbGbzqf",(0x60),2))),
Callback=function(_zAG)
qOu:Toggle()
end,
})
_HiWJ:Button({
Title=((Wl[7]("VezWfARtqY",(0x38),3)) .. (Wl[7]("zYWcDReWAR",(0x38),3)) .. (Wl[7]("teGqsYWcse",(0x38),3)) .. (Wl[7]("VDYqYY",(0x38),3))),
Desc=((Wl[7]("sYGqtVWfttftbctqct",(0xe9),4)) .. (Wl[7]("sqcbcfWqcVtGbtzcYt",(0xe9),4)) .. (Wl[7]("sctffeWcqRfXbftRtf",(0xe9),4))),
Callback=function()
local romW={
{Name=((Wl[7]("zbRqAAfeWWRWtXbeDt",(0xa4),3))),CFrame=CFrame.new((51.17238235473633+0x1-0x1),(766.1807861328125+0x0),-(138.44842529296875+0x0))},
{Name=((Wl[7]("eYAYVAsAsXDssRWAAf",(0x3c),2))),CFrame=CFrame.new((207.2932891845703+0x1-0x1),(2013.88037109375+0x0),(237.36672973632812*1.0))},
{Name=((Wl[7]("zsRRAGVcYqXeRDXefq",(0x8b),1))),CFrame=CFrame.new((171.97178649902344*1.0),(4047.380859375+0x0),(42.0699577331543+0x1-0x1))},
{Name=((Wl[7]("AGYcYVDVzGYADWYGzt",(0x63),5))),CFrame=CFrame.new((148.83824157714844+0x1-0x1),(5657.18505859375+0x1-0x1),(73.5014877319336*1.0))},
{Name=((Wl[7]("tAqAbWfeczGffcVGqX",(0xc8),2))),CFrame=CFrame.new((139.28330993652344+0x0),(9285.18359375+0x1-0x1),(77.36406707763672+0x1-0x1))},
{Name=((Wl[7]("zscsqqYeXftzzAYDfA",(0xa5),2))),CFrame=CFrame.new((149.34817504882812+0x0),(13680.037109375*1.0),(73.3861312866211+0x0))},
{Name=((Wl[7]("XYAYWteAADGWeAsRqD",(0x91),6))),CFrame=CFrame.new((133.37144470214844+0x1-0x1),(17686.328125*1.0),(72.00334167480469+0x1-0x1))},
{Name=((Wl[7]("bAqDfqqfqYAARAesXb",(0xd3),3))),CFrame=CFrame.new((143.19349670410156+0x1-0x1),(24070.021484375+0x1-0x1),(78.05432891845703+0x1-0x1))},
{Name=((Wl[7]("cRAffVcsWVVcAXfRssRRWqcAYGfVqf",(0x37),3))),CFrame=CFrame.new((141.27163696289062+0x1-0x1),(28256.294921875+0x1-0x1),(69.3790283203125+0x0))},
{Name=((Wl[7]("eYcbcVsscDtctzbXGGcbGcDDYtAWDA",(0xe6),1))),CFrame=CFrame.new((132.74267578125+0x0),(33206.98046875+0x1-0x1),(57.495574951171875*1.0))},
{Name=((Wl[7]("zeRYAWVtYbXsRDzRXqWAqVtzbzcbbz",(0x89),1))),CFrame=CFrame.new((137.76148986816406+0x1-0x1),(39317.5703125+0x0),(61.06639862060547+0x0))},
{Name=((Wl[7]("csYsDDVYXzeVYbXYsbDYADWAeAAsGz",(0xa4),6))),CFrame=CFrame.new((137.2720184326172+0x0),(46010.5546875+0x1-0x1),(55.941951751708984*1.0))},
{Name=((Wl[7]("sqtXtcbRGeGAcVGfbbYAAGAfXqRfVD",(0x5),1))),CFrame=CFrame.new((128.32339477539062+0x1-0x1),(52607.765625+0x0),(56.69411849975586*1.0))},
{Name=((Wl[7]("ctGWWXYWAqRXVXeqXGDbVzYf",(0x56),1))),CFrame=CFrame.new((146.35226440429688+0x1-0x1),(59594.6796875+0x1-0x1),(77.53300476074219+0x1-0x1))},
{Name=((Wl[7]("zDDqeGYeRXRGVeAXRDXDsWbqDXsGWR",(0x70),4))),CFrame=CFrame.new((137.3321075439453+0x1-0x1),(66669.1640625*1.0),(72.21722412109375+0x1-0x1))},
{Name=((Wl[7]("cARbXsAzbsVGWVGDebbzXARttVYRXq",(0x15),3))),CFrame=CFrame.new((135.48077392578125+0x1-0x1),(70271.15625+0x0),(57.02311325073242+0x1-0x1))},
{Name=((Wl[7]("WzGzcqWRqfzRtGczVYtVzYDfVsVYeW",(0xfc),6))),CFrame=CFrame.new((148.58590698242188+0x1-0x1),(74442.8515625+0x1-0x1),(69.3177719116211+0x1-0x1))},
{Name=((Wl[7]("sGbGtRsXWDcVbXqtYzGXfRXqzYteDA",(0x11),6))),CFrame=CFrame.new((136.9700927734375+0x1-0x1),(79746.984375+0x1-0x1),(58.54051971435547+0x0))},
{Name=((Wl[7]("XfGqcWGtsqbWtcbcAWefsfAWAffqcW",(0x10),3))),CFrame=CFrame.new((141.697265625+0x1-0x1),(83198.984375+0x1-0x1),(72.73107147216797+0x0))},
{Name=((Wl[7]("GWtcqXbeccqfbcbAGstDsRssttWRGW",(0x94),5))),CFrame=CFrame.new((135.3157501220703*1.0),(87051.0625+0x0),(66.78429412841797+0x1-0x1))},
{Name=((Wl[7]("tzDzXXRAzbztccbqYRcXDAzYbbAGzG",(0x2),3))),CFrame=CFrame.new((135.08216857910156+0x0),(91246.0703125*1.0),(69.56692504882812+0x0))}
}
local NkX=game.Players.LocalPlayer
local _KuO=NkX.Character or NkX.CharacterAdded:Wait()
local _JqTg=_KuO:WaitForChild(((Wl[7]("AqebRWRYRtsVWXRc",(0x48),6)) .. (Wl[7]("eqeXeGAXszsDWtsW",(0x48),6))))
for _FX4xe,jJ8Xl in ipairs(romW)do
_JqTg.CFrame=jJ8Xl.CFrame
game:GetService(((Wl[7]("fXtRcRfGcsYbYzYVVtVV",(0xba),1)))):SetCore(((Wl[7]("fDfzcqYDzAzVYVXG",(0xf2),2)) .. (Wl[7]("fcfAcVcfYsYtYfVs",(0xf2),2))),{
Title=((Wl[7]("RAVRtzscctttbbszGfqtbbGY",(0xdd),1))),
Text=((Wl[7]("zcezeeXAeVRGXYDADXVbDDRWAWzcVb",(0xcd),5)))..jJ8Xl.Name..((Wl[7]("qtWzeD",(0x1d),2))).._FX4xe..((Wl[7]("VW",(0xb7),5)))..#romW..((Wl[7]("qVbqsb",(0x4d),1))),
Duration=((2+0x8f)-0x8f)
})
task.wait((0x2*0x1+0x0))
end
game:GetService(((Wl[7]("DGAzXGeceGRXsbRVWfRe",(0x4c),6)))):SetCore(((Wl[7]("RbststRD",(0x4e),6)) .. (Wl[7]("RcsXsRRc",(0x4e),6)) .. (Wl[7]("eRRVsYsR",(0x4e),6)) .. (Wl[7]("RDsfsYWA",(0x4e),6))),{
Title=((Wl[7]("VYYGzqRGYYzWWfqzttbVGcbb",(0xb1),1))),
Text=((Wl[7]("tfbVWffResefzcecAGAeYRYe",(0x42),1)) .. (Wl[7]("ttWqbqfDRYDczXAfesAGzYzb",(0x42),1)) .. (Wl[7]("tYGcWcfDDtAYzfeYezAbVeVs",(0x42),1)) .. (Wl[7]("ttsAWVfRAGRVzAeYDY",(0x42),1))),
Duration=(0x2*0x2+0x0)
})
end
})
if Wl[6](Wl[10][4])~=1562896827 then error(0xa9c7) end
_HiWJ:Toggle({
Title=((Wl[7]("AtVWRAXttWWV",(0x9b),3))),
Desc="",
Value=((2<1)),
Callback=function(lxC8g)
if lxC8g then
if uGb then return end
XdfZq=((1<2))
uGb=task.spawn(function()
while XdfZq do
game:GetService(((Wl[7]("eWDzRfRGWzsbWs",(0x41),1)))).LocalPlayer.ninjaEvent:FireServer(((Wl[7]("fezGztVzVfzzDsDteX",(0xef),1))),((Wl[7]("XWXzVzAYAfAeeYRX",(0x6e),6))))
task.wait()
end
uGb=nil
end)
else
XdfZq=((2<1))
if uGb then
task.cancel(uGb)
uGb=nil
end
end
end
})
local _Jwt=(((0x1-0x1)==0x2))
if Wl[6](Wl[10][1])~=2544538502 then error(0x18c6) end
local _hKiL=nil
if Wl[6](Wl[10][2])~=1285255514 then error(0xbfb3) end
_HiWJ:Toggle({
Title=((Wl[7]("eqzeVDefzVttWDcXtWWcqGqAsAcDqV",(0x78),5))),
Desc=((Wl[7]("AzzGYVDbYVXfRzYsVc",(0x66),5)) .. (Wl[7]("AzYzYADWzYzcRXzbXs",(0x66),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(TW1B)
if TW1B then
if _hKiL then
_Jwt=(((0x1-0x1)==0x2))
task.wait()
end
_Jwt=(((2-1)==0x1))
_hKiL=task.spawn(function()
while _Jwt do
local bEq4l={((Wl[7]("tGfVcGcYcGtVfRcRfYfXfG",(0x6e),5)))}
game:GetService(((Wl[7]("eVDWDWeVeGsXWR",(0x38),1)))).LocalPlayer:WaitForChild(((Wl[7]("GDGRGRtYGWtffzctcYzc",(0xde),6)))):FireServer(unpack(bEq4l))
task.wait((0.0+0x1-0x1))
end
end)
else
_Jwt=((not(0x0==0x0)))
_hKiL=nil
end
end
})
_HiWJ:Toggle({
Title=((Wl[7]("eXtWGGRAtAqqsDfbqAWXczcq",(0xcf),4))),
Desc=((Wl[7]("GqzzYGqtzzcDtfXYzXftXXVf",(0x19),4))),
Value=((not(0x0==0x0))),
Callback=function(_ja84)
Interstellar.sell=_ja84
local nlt5=game.Players.LocalPlayer
while Interstellar.sell do
local WcO=workspace:FindFirstChild(((Wl[7]("YqAWVAcYWqzWDRDYYtzsYRVYYtfWbD",(0xe4),3))))
if not WcO then
task.wait((0x1a-0x19))
else
local _T6y=nil
for RZV,_rZBu in pairs(WcO:GetChildren())do
if _rZBu:FindFirstChild(((Wl[7]("eDeXecRXRcsGbqsqsYWcsR",(0x4b),4))))then
_T6y=_rZBu.circleInner
break
end
end
local _yh5n=nlt5.Character
local mAYoX=_yh5n and _yh5n:FindFirstChild(((Wl[7]("VXVGVqAADWDARDeD",(0xf),1)) .. (Wl[7]("XWXYVfDzRRDGecRD",(0xf),1))))
if _T6y and mAYoX then
firetouchinterest(_T6y,mAYoX,(0xfb-0xfb))
firetouchinterest(_T6y,mAYoX,(0x1c8-0x1c7))
end
task.wait()
end
end
end
})
if Wl[6](Wl[10][3])~=1485561108 then error(0xfcdd) end
local _A2C5=qOu:Tab({
Title=((Wl[7]("zYzzDcfRzAeqXVVWRD",(0xe1),6))),
Icon=((Wl[7]("qYcGczczfD",(0x6e),5))),
})
if Wl[6](Wl[10][4])~=1562896827 then error(0xa2a9) end
_A2C5:Toggle({
Title=((Wl[7]("XcAszWDG",(0xa1),1)) .. (Wl[7]("DVDbAWVG",(0xa1),1)) .. (Wl[7]("AWVbVXVG",(0xa1),1)) .. (Wl[7]("XqeVVVDA",(0xa1),1)) .. (Wl[7]("RRRt",(0xa1),1))),
Desc=((Wl[7]("feAqXfzsesDc",(0x52),4)) .. (Wl[7]("feXqXVceDzXR",(0x52),4)) .. (Wl[7]("csAbescRDeef",(0x52),4)) .. (Wl[7]("cWVADGceXDXe",(0x52),4))),
Value=(((1+1)==0x1)),
Callback=function(_xpt7R)
Interstellar.collectChest=_xpt7R
local NU4Jz=game.Players.LocalPlayer
while Interstellar.collectChest do
local _JjeC=NU4Jz.Character
local t6z=_JjeC and _JjeC:FindFirstChild(((Wl[7]("GbsbWYWssssq",(0x41),5)) .. (Wl[7]("WGWGbfWesWWR",(0x41),5)) .. (Wl[7]("bVWfsfst",(0x41),5))))
if not t6z then
task.wait(((1+0x2e)-0x2e))
else
for mtOo0,_vs6zN in next,workspace:GetChildren()do
if not Interstellar.collectChest then break end
if _vs6zN and _vs6zN.Parent and _vs6zN.Name:find(((Wl[7]("GRqctDfszD",(0x29),2))))then
local aOy=_vs6zN:FindFirstChild(((Wl[7]("XcXGDtDeXbAcececRRRRsb",(0x58),6))))
if aOy then
firetouchinterest(aOy,t6z,(0xf-0xf))
firetouchinterest(aOy,t6z,(0x1f-0x1e))
end
task.wait((0.3+0x1-0x1))
end
end
task.wait((0.5+0x1-0x1))
end
end
end
})
_A2C5:Toggle({
Title=((Wl[7]("XXDXesXGAXDRVVAtDRVqDeYb",(0x4f),5))),
Desc=((Wl[7]("DWYWYzRDYfXV",(0x6c),5)) .. (Wl[7]("DGzfVtReYbXA",(0x6c),5)) .. (Wl[7]("DWVYVeRDYfXD",(0x6c),5)) .. (Wl[7]("DWzRVzRRVtYz",(0x6c),5)) .. (Wl[7]("DGYDXs",(0x6c),5))),
Value=((0x0==0x1)),
Callback=function(_hubl)
Interstellar.hoops=_hubl
if Interstellar.hoops then
while Interstellar.hoops do
local _TWc=workspace:FindFirstChild(((Wl[7]("zbVzVXXWDA",(0x19),5))))
if _TWc then
for _Ges,HLmA in ipairs(_TWc:GetChildren())do
if HLmA.Name==((Wl[7]("sqsDWtRc",(0x48),6)))then
HLmA.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
local fa1W=_TWc:FindFirstChild(((Wl[7]("VWVYXbYq",(0xab),6))))
if fa1W then
for _zIvN2,BTn5 in ipairs(fa1W:GetChildren())do
if BTn5.Name==((Wl[7]("RRsYszWRWRGDGsbqbc",(0x6f),4)))then
BTn5.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
end
end
task.wait()
end
end
end
})
_A2C5:Toggle({
Title=((Wl[7]("GbqVfVtfbDGWfVeXDqzDDGDAAzzWXs",(0x18),1))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_HFyw)
_U6m=_HFyw
if _HFyw then
if kzM then return end
kzM=task.spawn(function()
local _qKJ9=game:GetService(((Wl[7]("czzsYqzcVfVbDt",(0xe3),2))))
local _FjE=_qKJ9.LocalPlayer
while((0x0==0x0))do
task.wait((0.2*1.0))
if not _U6m then break end
local _lWbjA=_FjE.Character
if not _lWbjA then continue end
local A2Fbv=_lWbjA:FindFirstChild(((Wl[7]("AqeYRVAf",(0x69),6)) .. (Wl[7]("AcetRqRD",(0x69),6)) .. (Wl[7]("eceXRqes",(0x69),6)) .. (Wl[7]("eceeefAe",(0x69),6))))
if not A2Fbv then continue end
local VXB5=workspace:FindFirstChild(((Wl[7]("VfXzAVAYDRRWeGGYsbsYGAGt",(0x1d),1))))
if not VXB5 then continue end
local dRk=VXB5:FindFirstChild(((Wl[7]("ezAsDzRXeRsq",(0x34),1))))
if not dRk then continue end
local h8c=dRk:GetChildren()
if#h8c<=(0x375-0x374)then continue end
for _aOP6G,_b2BG9 in ipairs(h8c)do
if not _U6m then break end
if not _b2BG9.Parent then continue end
local _d2D
if _b2BG9:IsA(((Wl[7]("qzbebWGqqeqbGfGY",(0x86),4))))then
_d2D=_b2BG9
elseif _b2BG9:IsA(((Wl[7]("YGXqXDXsXe",(0x8f),5))))and _b2BG9.PrimaryPart then
_d2D=_b2BG9.PrimaryPart
else
for vSs3,i91 in ipairs(_b2BG9:GetDescendants())do
if i91:IsA(((Wl[7]("XszeYRzDXfzbYbVY",(0x5),5))))then
_d2D=i91
break
end
end
end
if not _d2D then continue end
A2Fbv.CFrame=CFrame.new(_d2D.Position+Vector3.new((0x20-0x20),(0xa9-0xa6),(0x97-0x97)))
task.wait((0.15+0x0))
end
end
kzM=nil
end)
else
if kzM then
task.cancel(kzM)
kzM=nil
end
end
end
})
if Wl[6](Wl[10][1])~=2544538502 then error(0x20eb) end
_A2C5:Toggle({
Title=((Wl[7]("eGYGVRWV",(0x7b),5)) .. (Wl[7]("YbVXeYcV",(0x7b),5)) .. (Wl[7]("YcefXzcD",(0x7b),5)) .. (Wl[7]("esYcXfWq",(0x7b),5)) .. (Wl[7]("YAzt",(0x7b),5))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(qTgDS)
_bV4VJ=qTgDS
if qTgDS then
Itd5=coroutine.create(function()
local l6gl=game:GetService(((Wl[7]("fGqDtDqYfbtVte",(0xaf),4))))
local _C2kd5=l6gl.LocalPlayer
while _bV4VJ do
task.wait((0.2+0x1-0x1))
local _j86=_C2kd5.Character
if not _j86 then continue end
local LSoO=_j86:FindFirstChild(((Wl[7]("stYzAeqs",(0x3b),3)) .. (Wl[7]("ttAzcRbb",(0x3b),3)) .. (Wl[7]("tqXzcReW",(0x3b),3)) .. (Wl[7]("tqfYYRDW",(0x3b),3))))
if not LSoO then continue end
local j81U=workspace:FindFirstChild(((Wl[7]("qRtXfcfzYXzWzcztzGVsYzYD",(0xe9),2))))
if not j81U then continue end
local Q2y65=j81U:FindFirstChild(((Wl[7]("YqRXYWDcXAGs",(0xaa),3))))
if not Q2y65 then continue end
local _yzm=Q2y65:GetChildren()
if#_yzm<=(0x357-0x356)then continue end
for _SRh,_APsG in ipairs(_yzm)do
if not _APsG.Parent then continue end
local A6Xz8=_APsG:FindFirstChild(((Wl[7]("cGqDcRfc",(0xc2),1))))
if not A6Xz8 or not A6Xz8:IsA(((Wl[7]("cYqRtbcWtcYXYRYq",(0xb7),1))))then
if _APsG:IsA(((Wl[7]("GRqzfsczfVfGcDVb",(0x14),2))))then
A6Xz8=_APsG
elseif _APsG:IsA(((Wl[7]("WYGebVbebq",(0xd4),5))))and _APsG.PrimaryPart then
A6Xz8=_APsG.PrimaryPart
else
for qg26,Tsq in ipairs(_APsG:GetDescendants())do
if Tsq:IsA(((Wl[7]("DRXtVzXXAtDYXADs",(0xd),4))))then
A6Xz8=Tsq
break
end
end
end
end
if not A6Xz8 then continue end
LSoO.CFrame=CFrame.new(A6Xz8.Position+Vector3.new((0x12e-0x12e),(0x48-0x45),(0x31d-0x31d)))
task.wait((0.15+0x1-0x1))
end
end
end)
coroutine.resume(Itd5)
else
Itd5=nil
end
end
})
local tNkjm=qOu:Tab({
Title=((Wl[7]("ReYqXVezzsVReDXttGWRqWqtWttetc",(0x73),5))),
Icon=((Wl[7]("tttDtqtR",(0xfb),6))),
})
if Wl[6](Wl[10][2])~=1285255514 then error(0x6fd7) end
tNkjm:Toggle({
Title=((Wl[7]("DbAWcDXzXfYbAtRVVfezWbXz",(0x58),2))),
Desc=((Wl[7]("qbVzzVtqXqYXfsYYVtcGVGXWzsebRs",(0x26),4)) .. (Wl[7]("qqYGVXtqzDVzfGYDYGcsDbAAzWebAR",(0x26),4))),
Value=((not(0x0==0x0))),
Callback=function(_i6g)
Interstellar.buy=_i6g
if Interstellar.buy then
while Interstellar.buy do
local kNw=((Wl[7]("VWYXXbXzDYVeAsAYXcRzRARG",(0x66),6)))
local DXuf={
((Wl[7]("XtDzAzAXecDt",(0x79),6))),((Wl[7]("bWRqRzRRWtsRfsGDWcbGGGbXGV",(0x5e),4))),((Wl[7]("AfXeAbAtAzbbReAYetRteARD",(0x25),4))),
((Wl[7]("DsqtAfWXDAzGGfqcqYDAqeYbVc",(0x1d),3))),((Wl[7]("DYYRXGVXXqDfDsWWeADzAqeqADeX",(0xa),4))),((Wl[7]("WRWfseWAWGWcbWbGbA",(0x6e),4))),
((Wl[7]("ADeARcWWWzWDsqsssqsbWzsV",(0x3a),5))),((Wl[7]("YRXRVcAeDRRGeqVGGRscGV",(0x14),1)) .. (Wl[7]("XXVGVVAzzVAqeGeRWcscGz",(0x14),1))),
((Wl[7]("sAqYztqWGR",(0x14),3)) .. (Wl[7]("VeVAzqtWYA",(0x14),3)) .. (Wl[7]("eDtYztDWfA",(0x14),3)) .. (Wl[7]("zAfYRqqGeY",(0x14),3)) .. (Wl[7]("YWsA",(0x14),3))),((Wl[7]("AXeVeqeteGeq",(0x33),5)) .. (Wl[7]("RcRRXsAeetRb",(0x33),5)) .. (Wl[7]("RVesXsDqRYeX",(0x33),5)) .. (Wl[7]("RcRARq",(0x33),5))),
((Wl[7]("zVYcVGXD",(0xe5),2)) .. (Wl[7]("VcetYVVe",(0xe5),2)) .. (Wl[7]("YYVWYeVq",(0xe5),2)) .. (Wl[7]("zXXDeDVW",(0xe5),2)) .. (Wl[7]("YVYcVXVc",(0xe5),2)))
}
for _KLEK=(0x7-0x6),#DXuf do
if not Interstellar.buy then break end
game:GetService(((Wl[7]("bVWXWtszsXWYWX",(0xc1),5)))).LocalPlayer.ninjaEvent:FireServer(kNw,DXuf[_KLEK])
task.wait()
end
end
end
end
})
if Wl[6](Wl[10][3])~=1485561108 then error(0x1b6f) end
tNkjm:Toggle({
Title=((Wl[7]("YGYGqWVWXWtGYbYsfDVRAqzsDbeDYb",(0x7e),2))),
Desc=((Wl[7]("VAssVGXtWXeessGqsfWftGWDscfXGYWRzY",(0x56),6)) .. (Wl[7]("YRVRWWDWDWbRAqRGqYbVbtfbbWqWcAbV",(0x56),6))),
Value=((2<1)),
Callback=function(zj1)
Interstellar.buy=zj1
if Interstellar.buy then
while Interstellar.buy do
local F0gmy=((Wl[7]("RbRzscWtGRWDbGttbqbRqY",(0x4d),2)))
local _sFa={
((Wl[7]("AcbztDXeVbXf",(0x3d),3))),((Wl[7]("WDWYbAbYbYtVzVqttcqAtbtVYG",(0x24),2))),((Wl[7]("qWtcqADGYzDAsWRXfWWcVDfs",(0xaa),3))),
((Wl[7]("YAzWzAYDYGVYeRDXVfXbDbXVDY",(0xed),4))),((Wl[7]("cecXzRzXzXXDeDVcXYXGXfDVDbRz",(0xbb),2))),((Wl[7]("qqtbtzfffefzcXcccb",(0xd8),6))),
((Wl[7]("zAYYAcDGAsfARXtfYtzWXRAY",(0x63),3))),((Wl[7]("RDsDsRWDWzqD",(0x6b),2)) .. (Wl[7]("stsXsVGfffWY",(0x6b),2)) .. (Wl[7]("RcbztzWsWzWX",(0x6b),2)) .. (Wl[7]("WqWWbtbW",(0x6b),2))),
((Wl[7]("DeRztsYsAVYcRssAGffGVe",(0x85),3)) .. (Wl[7]("sebXqqWWfXctfqYDzfXGfD",(0x85),3))),((Wl[7]("WsWtWfWeWYWXqe",(0x5d),2)) .. (Wl[7]("ResDsVWcGVcqbR",(0x5d),2)) .. (Wl[7]("sAsVWeWVWVqXcX",(0x5d),2))),
((Wl[7]("WzeVAfcqsssRGY",(0xb3),3)) .. (Wl[7]("WzeVAfctssfRGY",(0xb3),3)) .. (Wl[7]("zXffbtbsVeAz",(0xb3),3)))
}
for _l3N=(0x241-0x240),#_sFa do
if not Interstellar.buy then break end
game:GetService(((Wl[7]("bssYWYsfWRWcWX",(0x6c),4)))).LocalPlayer.ninjaEvent:FireServer(F0gmy,_sFa[_l3N])
task.wait()
end
end
end
end
})
tNkjm:Toggle({
Title=((Wl[7]("ecXfbqDtAzGAWsbbtfbGsecbqsbfYs",(0x4f),6))),
Desc=((Wl[7]("YeRqAVzzesDRzDAtRGXReW",(0xc3),5)) .. (Wl[7]("DfYtRYeAzDRXeAzqeDDsXA",(0xc3),5)) .. (Wl[7]("DcDDYcRceezWeeeWXfAzet",(0xc3),5))),
Value=((0x0==0x1)),
Callback=function(tRx)
Interstellar.buy=tRx
if Interstellar.buy then
while Interstellar.buy do
local ClG=((Wl[7]("VsDVDtRzAVAReGDfDGDXDzAb",(0x1d),5)))
local TegxX={
((Wl[7]("WGbfGfGYqtbG",(0x1b),6))),((Wl[7]("tcfVffcVzVfYqYYeYDXfDWDYVs",(0x98),6))),((Wl[7]("fXtXcRcbfWAcVGVeXDVbAzDA",(0xba),1))),
((Wl[7]("feqbtVtttDqVszfDtWcGcAcccb",(0xe1),5))),((Wl[7]("cRWzAtqecVzfAttVccDsDDefGbfe",(0xc5),3))),((Wl[7]("RYRDReecstWAGGGAbR",(0x48),1))),
((Wl[7]("qYqsAYXszzVsWYtWGYRseYcb",(0xc8),3))),((Wl[7]("eXRGRGeVWG",(0x48),1)) .. (Wl[7]("DqeYXsDVWz",(0x48),1)) .. (Wl[7]("DDRzebeAWY",(0x48),1)) .. (Wl[7]("zVAqeGeRWc",(0x48),1)) .. (Wl[7]("DqRY",(0x48),1))),
((Wl[7]("WzWtWAbzGfGtqGGs",(0x14),6)) .. (Wl[7]("DqbqbtbGbYGYbAsG",(0x14),6)) .. (Wl[7]("WVbAbYGAqAbD",(0x14),6))),((Wl[7]("cqqAtcfzfD",(0xbd),4)) .. (Wl[7]("tefttRXszb",(0xbd),4)) .. (Wl[7]("tbtWtRtAXt",(0xbd),4)) .. (Wl[7]("cztGtRfRfc",(0xbd),4)) .. (Wl[7]("tA",(0xbd),4))),
((Wl[7]("bRWDWDWXsYWXqf",(0xc2),5)) .. (Wl[7]("bRWVWDsXsYWXqf",(0xc2),5)) .. (Wl[7]("GWsfWesesbsA",(0xc2),5)))
}
for r6SLi=(0x385-0x384),#TegxX do
if not Interstellar.buy then break end
game:GetService(((Wl[7]("DqDDesAGRbeeWW",(0x97),2)))).LocalPlayer.ninjaEvent:FireServer(ClG,TegxX[r6SLi])
task.wait()
end
end
end
end
})
tNkjm:Toggle({
Title=((Wl[7]("tsXfYzfbDbVYcbVbXscDAbXYzAXRAc",(0x34),4))),
Desc=((Wl[7]("bfqDfbbsqzWctqsAWXtcsYWA",(0x17),5)) .. (Wl[7]("bzqbqzbGteGfttbWsstqsVsV",(0x17),5))),
Value=((not(0x0==0x0))),
Callback=function(_hml)
Interstellar.buy=_hml
if Interstellar.buy then
while Interstellar.buy do
local jdfrk=((Wl[7]("beGVGfGsfsfttX",(0xfe),6)))
local bxy=game:GetService(((Wl[7]("VfYqYezczWzfzGVXXY",(0x84),5)) .. (Wl[7]("YsVbYVzqYVzqztXV",(0x84),5)))):FindFirstChild(((Wl[7]("fbtztstztt",(0xb0),4))))
local LQU=bxy and bxy:FindFirstChild(((Wl[7]("YGVfXfXYDtVG",(0x9b),6))))
local v7rjG=LQU and LQU:GetChildren()or{}
for _vPbgh=((1+0x237)-0x237),#v7rjG do
if not Interstellar.buy then break end
local _kSLQa=v7rjG[_vPbgh].Name
game:GetService(((Wl[7]("AYGbfVRqYDccAA",(0x27),3)))).LocalPlayer.ninjaEvent:FireServer(jdfrk,_kSLQa)
task.wait()
end
task.wait((0x1dc-0x1db))
end
end
end
})
if Wl[6](Wl[10][4])~=1562896827 then error(0xc2e8) end
tNkjm:Toggle({
Title=((Wl[7]("tfbqsVcq",(0x6b),6)) .. (Wl[7]("btfbbXWf",(0x6b),6)) .. (Wl[7]("bWGGfcGY",(0x6b),6)) .. (Wl[7]("tcbssecq",(0x6b),6)) .. (Wl[7]("bGbG",(0x6b),6))),
Desc=((Wl[7]("WcbYtAbRGRcDqtGsYqfbqzXb",(0x2d),6)) .. (Wl[7]("szbftRbXqccVbtbYYfctqGXW",(0x2d),6)) .. (Wl[7]("scsctRbzWfcDbWqsYftGcGVR",(0x2d),6))),
Value=((not(0x0==0x0))),
Callback=function(_QgbLR)
Interstellar.shuriken=_QgbLR
while Interstellar.shuriken do
game:GetService(((Wl[7]("ebDGDAAsDGAWAG",(0x25),5)))).LocalPlayer.ninjaEvent:FireServer(((Wl[7]("scbAGbcRtAqzqqfbzzzbzVXAVDAbAD",(0x8d),1))),((Wl[7]("tVcYcGctftfcfWbGtfYbzz",(0xf2),5)) .. (Wl[7]("fDcsfVbRqtcVfVfbfeYY",(0xf2),5))))
task.wait()
end
end
})
if(((3981*2158+5)%61)==0x39)then end
local _djPI=qOu:Tab({
Title=((Wl[7]("XsYbcsVtAAzq",(0x8f),2))),
Icon=((Wl[7]("YXYVYt",(0x82),5))),
})
_djPI:Toggle({
Title=((Wl[7]("DcDzszAtDGbteRAGqbsVRstYGtWfcq",(0x68),6))),
Desc=((Wl[7]("WXqXceWscctYsztbcssqfecqGRcYfbGcqt",(0xff),5)) .. (Wl[7]("ccWecsqtWVfzqfsDtWtbsttqtcGWqbfz",(0xff),5))),
Value=(((1+1)==0x1)),
Callback=function(KyYy)
Interstellar.pullPlayers=KyYy
if Interstellar.pullPlayers then
while Interstellar.pullPlayers do
for jVZk,ZKC8 in next,game:GetService(((Wl[7]("ffqRtRqDfttAfW",(0xb2),4)))):GetPlayers()do
if ZKC8~=game:GetService(((Wl[7]("bGbXGRGbtWqAcs",(0x38),2)))).LocalPlayer then
local lhlXe=game:GetService(((Wl[7]("DWqbzbAqVqecYt",(0x6f),3)))).LocalPlayer.Character and game:GetService(((Wl[7]("eqAADRAbDAAcAW",(0x24),5)))).LocalPlayer.Character:FindFirstChild(((Wl[7]("ztYGVbVVVfXXDDVz",(0x97),6)) .. (Wl[7]("YtYDYqzDXYXADfXb",(0x97),6))))
if lhlXe then
local yOLr=lhlXe.Position
local yzb=lhlXe.CFrame.lookVector
local JRz=(Wl[9])({2,1,2,2,15,1,6,5},{((3+0x49)-0x49)},yOLr,yzb)
if ZKC8.Character and ZKC8.Character:FindFirstChild(((Wl[7]("qWqRtefffbcczzfq",(0xdb),6)) .. (Wl[7]("tWtztsqzctcYzbfe",(0xdb),6))))then
ZKC8.Character.HumanoidRootPart.CFrame=CFrame.new(JRz,yOLr+yzb*(0x2*0x2+0x0))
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
_djPI:Toggle({
Title=((Wl[7]("bAtDWetGscbqtVbzsf",(0x9c),5)) .. (Wl[7]("bWqXWftAbDsetcbzWc",(0x9c),5))),
Desc=((Wl[7]("AXzcXzAsVbzsDY",(0xdf),5)) .. (Wl[7]("VeXtAsXbYzDVVf",(0xdf),5)) .. (Wl[7]("YfAAVDzeAcVzYc",(0xdf),5)) .. (Wl[7]("AcVbXDAAzAXeDV",(0xdf),5)) .. (Wl[7]("VXXcADzRzz",(0xdf),5))),
Value=((2<1)),
Callback=function(_wKVCS)
if _wKVCS then
else
if getgenv().configs then
local _zi60B=getgenv().configs.Disable
if _zi60B then
_zi60B:Fire()
_zi60B:Destroy()
end
if getgenv().configs.connections then
for e2m9,_JWeR0 in pairs(getgenv().configs.connections)do
_JWeR0:Disconnect()
end
table.clear(getgenv().configs.connections)
end
end
Run=((not(0x0==0x0)))
end
end
})
_djPI:Button({
Title=((Wl[7]("YYVctzzAXAfV",(0xa6),2)) .. (Wl[7]("VfYVtcDqDbfD",(0xa6),2)) .. (Wl[7]("zRzbtfDWDffA",(0xa6),2))),
Desc=((Wl[7]("WzqWcfWVfq",(0x80),5)) .. (Wl[7]("tbWWczqqWt",(0x80),5)) .. (Wl[7]("qbfeWscVcs",(0x80),5)) .. (Wl[7]("WVftcRWfct",(0x80),5)) .. (Wl[7]("cRWeqbtG",(0x80),5))),
Callback=function()
for _g1a,KuY in pairs(game:GetService(((Wl[7]("VWVAXVXzVe",(0x9b),6)) .. (Wl[7]("YDVfXeXqXR",(0x9b),6)) .. (Wl[7]("YYXGXYDcVR",(0x9b),6)) .. (Wl[7]("XzDG",(0x9b),6)))).Elements:GetChildren())do
game.ReplicatedStorage.rEvents.elementMasteryEvent:FireServer(KuY.Name)
end
end
})
_djPI:Button({
Title=((Wl[7]("XfRDstDqWe",(0x9a),4)) .. (Wl[7]("WAXebGstDY",(0x9a),4)) .. (Wl[7]("WXRXXRbAWz",(0x9a),4)) .. (Wl[7]("XfsbWDDtsG",(0x9a),4)) .. (Wl[7]("WA",(0x9a),4))),
Desc=((Wl[7]("qteGbXtcRzqsfVWWcctqbf",(0xed),2)) .. (Wl[7]("AAWWbDRGfsGYscfVtDWDcW",(0xed),2)) .. (Wl[7]("GDGseAGttfsbGAGRWztWzq",(0xed),2))),
Callback=function()
local MTo=game:GetService(((Wl[7]("tbqqGeqcqR",(0xa0),4)) .. (Wl[7]("qWqzGVqetq",(0xa0),4)) .. (Wl[7]("tWGtGRqWtc",(0xa0),4)) .. (Wl[7]("GAqq",(0xa0),4)))).gamepassIds
local OgG=game.Players.LocalPlayer.ownedGamepasses
local _sVanz={
((Wl[7]("VXXtXYXRVRztebADAsVYDqDf",(0x5c),6))),((Wl[7]("tftGfXqsGsbfcRtWGAGRGRqt",(0x7d),4))),((Wl[7]("RceARfzGXtXYeVYqVzVeDVDz",(0x10),5))),
((Wl[7]("beAseGftbcszRXRRVXzqfftsYG",(0xde),3))),((Wl[7]("sDDzWtqWcAtzqtcGGYbDbsGqXY",(0xf4),3))),((Wl[7]("AXAWefeYRRDeAbRqeXWbWVWz",(0x2),1))),
((Wl[7]("cVcbscsVtecWcGYczVXtXXXX",(0xa1),1))),((Wl[7]("bqseGtbRtcqtfXccbtXYzfXGXe",(0x85),1))),((Wl[7]("AWetWzWzsVGeGetzWs",(0x5a),1)) .. (Wl[7]("AfebWsWXsAbGGYqz",(0x5a),1))),
((Wl[7]("tWGsWsfAcscszbceYGVWYAYW",(0xb6),6)) .. (Wl[7]("qYqVtRftcsfsGqYszVYAYYVA",(0xb6),6))),((Wl[7]("teVYDsVbcXzfzfzf",(0xd2),4))),((Wl[7]("bbfAzqftqAqftctftA",(0x96),4))),
((Wl[7]("RqGRtfGGWXbqWeWXbD",(0x68),4))),((Wl[7]("RYsssVszWbWRbGWWeDsctf",(0x19),6))),((Wl[7]("fVGAbDtVcfffftYY",(0xf5),5))),
((Wl[7]("sWRVsqsGbefzWAGWbYGWqVfD",(0x46),2))),((Wl[7]("ADWYtteWXAeXqWestAfVAWsqWD",(0x64),3)))
}
for eRM,f88 in ipairs(_sVanz)do
local x95=MTo:FindFirstChild(f88)
if x95 then
x95.Parent=OgG
end
end
end
})
if Wl[6](Wl[10][1])~=2544538502 then error(0xa369) end
_djPI:Button({
Title=((Wl[7]("bGzRcVGc",(0xdb),2)) .. (Wl[7]("tWbcfRcY",(0xdb),2)) .. (Wl[7]("zttzbefV",(0xdb),2)) .. (Wl[7]("bbfefVGc",(0xdb),2)) .. (Wl[7]("ffzz",(0xdb),2))),
Desc=((Wl[7]("bbWeeXttbzReGVGAWGcDtYbX",(0xe8),2)) .. (Wl[7]("YVYDWebcsbbRqfWGtbcqbV",(0xe8),2))),
Callback=function()
local c5Y=game.Players.LocalPlayer:FindFirstChild(((Wl[7]("YeYXVYVfXfAVXqDWDGRtDeDAAYAz",(0x7),4))))
if c5Y and c5Y:IsA(((Wl[7]("RGsVsWeXWcGsGsbebD",(0x21),6))))then
c5Y.Value=(0x13*0x2+0xc)
end
end
})
