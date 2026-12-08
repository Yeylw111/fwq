--[[ This file is protected by ylw ]]
local zi={}
zi[1],zi[2],zi[3]=string.byte,string.char,table.concat
zi[4]=(function()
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
zi[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zi[1](s,i))%0x100000000 end
return h%0x100000000
end
zi[5]={}
do local t="efqDYWszGcXtbVRA" for i=1,#t do zi[5][zi[1](t,i)]=i-1 end end
zi[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zi[2](zi[4](zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zi[2]((zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zi[4](zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)],(k*j)%256) o[j]=zi[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zi[2]((zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zi[2](zi[4](zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zi[5][zi[1](s,i*2-1)]*16+zi[5][zi[1](s,i*2)] o[j]=zi[2]((255-((e-(k+j*9)%256))%256)) end
end
return zi[3](o)
end
zi[8]={((zi[7]("YVYsYtDbqXWbWbXAAAAtVecXXsXz",(0x18),1)) .. (zi[7]("WfWXYXqRqbfWfsAqRRAWbcbeXYXe",(0x18),1)) .. (zi[7]("WffbWbqDDYYcqXRWAYAsVeGWAeAA",(0x18),1)) .. (zi[7]("eXfAfeDRDbeeeeXARWAAbsVetqRf",(0x18),1)) .. (zi[7]("YGWDWsqqzsetfqRcRDtYVDbbtW",(0x18),1))),((zi[7]("VDbeGetAtttece",(0x3d),2))),((zi[7]("qefceseR",(0x50),4))),((zi[7]("RztRAzYXXzDR",(0x18),3))),((zi[7]("AtRGXGRzRDVGtG",(0x65),2))),((zi[7]("VfVGVDbXbGGXzXzWXGXWXtcXXqGXWfGfGGGfDRsDsXzcszsVqqfVfGffYzYfDYDVAGDsqeDfRYqqfeebfYbtAA",(0x92),4)) .. (zi[7]("bRbWbDbVGYtVXbXAXAstXecAGRGAGGzVzVGDGszGzfsAWbWXWefVfRftfDeGeGezefAGAYRVRzRcVcfseAeD",(0x92),4))),((zi[7]("VAbcbzXc",(0x8e),1))),((zi[7]("AeRfVYbGtVVWVsbf",(0xe),6))),((zi[7]("ARAVAXAsAfbcVYVVbVcb",(0x53),2))),((zi[7]("XecVcVceGbGssbGRGDsR",(0xbb),6))),((zi[7]("RtbeVXVzAqbXVXVXXGXfXctR",(0xd3),5))),((zi[7]("XDtztsXRsDczcR",(0xa4),4))),((zi[7]("RqVXYssqAt",(0x95),3)) .. (zi[7]("tzqRAWzYtA",(0x95),3)) .. (zi[7]("sqVAVfYfzA",(0x95),3)) .. (zi[7]("qWbqRt",(0x95),3))),((zi[7]("XRtGXeXXcqcbzq",(0x48),2))),((zi[7]("WqWcWRDtsqYzRWXDXG",(0xa8),1))),((zi[7]("eRzszWzezAebeA",(0x15),5))),((zi[7]("sqDDGtGctRDtAcVRDGGGfRYcztGR",(0xd0),3))),((zi[7]("eWtAbeAcXXXtVecW",(0x69),2))),((zi[7]("cXGYGGGfGeGVGc",(0x5b),5))),((zi[7]("szzRsRGfsGzesb",(0xe4),4))),((zi[7]("AGAeVbRcbXbRXt",(0x54),2))),((zi[7]("cYtAXAGfGYzYzezVYR",(0xb6),1))),((zi[7]("YcsfsbsssWzVzczV",(0x1),5))),((zi[7]("qWRRRRRWbbbYGYXWtY",(0x68),1))),((zi[7]("XAGXbVsqsWtG",(0xcb),2))),((zi[7]("GVbzGssAsYsfWX",(0xbf),6)) .. (zi[7]("VeGqGssRstszWG",(0xbf),6)) .. (zi[7]("GezAzesYsY",(0xbf),6))),((zi[7]("cWRXzYDGbetfAbXWAXcfXXRz",(0x69),3))),((zi[7]("YAeRsbDcetWcffRbYeARVYqR",(0x3f),2))),((zi[7]("tARbssAezYte",(0xce),3))),((zi[7]("bWbGtGtYXeczcVGs",(0xf1),6))),((zi[7]("qfWReXGtbtqebWtDfsRbDVbb",(0xa2),3))),((zi[7]("XeGcGWGDcVtfcX",(0xf0),5)) .. (zi[7]("cfcYGbGActctcX",(0xf0),5)) .. (zi[7]("GVXDGAGXGXcfGf",(0xf0),5))),((zi[7]("GYzAGfcc",(0xd5),6)) .. (zi[7]("tqGcczzW",(0xd5),6)) .. (zi[7]("cYGDGfzY",(0xd5),6)) .. (zi[7]("cDGcGecG",(0xd5),6)) .. (zi[7]("zqzX",(0xd5),6)))}
do
local ok3,b=pcall(function() return zi[1]("A",1)==65 and zi[2](66)=="B" and zi[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xdab6) end
end
zi[10]={"3590dd1d042f4d3bea5","cdf00965158c165ff61d010b6","d063467fe2178587228385ce37e","652af668357c059992a909a","0b9f52895b24902878e17f05834e","780741cea37cfec3a03"}
if zi[6](zi[10][1])~=1743659342 or zi[6](zi[10][2])~=2626900364 or zi[6](zi[10][3])~=3601325614 or zi[6](zi[10][4])~=2337246028 or zi[6](zi[10][5])~=755667250 or zi[6](zi[10][6])~=530504964 then error(0x7ebe) end
zi[11]=loadstring or load
local NJ1U4=(zi[11])(game:HttpGet((zi[8][1])))()
local E84k=NJ1U4:CreateWindow({
Title=(zi[8][2]),
Icon=(zi[8][3]),
Author=(zi[8][4]),
Folder=(zi[8][5]),
Background=(zi[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x49)-0x49),(0x351-0x185)),
Transparency=(0.0+0x1-0x1),
Theme=(zi[8][7]),
SideBarWidth=(0x1a7-0xdf),
ScrollBarEnabled=((0x0==0x0)),
})
if(((1734*897+3)%91)>=0x5b)then end
local _cpQr=E84k.UIElements.Main
if(((4011*2882+6)%82)==0x2e)then end
if _cpQr then
local _PbyE=Instance.new((zi[8][8]))
_PbyE.Name=(zi[8][9])
if(((1317*2179+1)%52)>=0x34)then end
_PbyE.Thickness=(1.5+0x0)
if(((1546*139+5)%33)==0x1a)then end
_PbyE.Color=Color3.fromRGB((0x5a0-0x564),((150+0x36)-0x36),(0x17e8-0x16e9))
_PbyE.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _jbME=Instance.new((zi[8][10]))
if zi[6](zi[10][1])~=1743659342 then error(0x9599) end
_jbME.Name=(zi[8][11])
if zi[6](zi[10][2])~=2626900364 then error(0x70dc) end
_jbME.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ca-0x1ca),Color3.fromRGB((0x1388-0x12c0),((235+0x124)-0x124),((255+0x373)-0x373))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x25*0x3+0x9),(0x23a-0x17c),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xb*0x2+0x12),(0x29e-0x21c),(0x68*0x2+0x2f))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x306)-0x306),((70+0x311)-0x311),(0x5*0x28+0x0))),
ColorSequenceKeypoint.new((0xa6-0xa5),Color3.fromRGB((0x78-0x70),((20+0x338)-0x338),((60+0x11e)-0x11e)))
})
_jbME.Enabled=((0x0==0x0))
if zi[6](zi[10][3])~=3601325614 then error(0x6b97) end
_jbME.Offset=Vector2.new((0x0-0x0),(0x151-0x151))
if zi[6](zi[10][4])~=2337246028 then error(0xe342) end
_PbyE.Parent=_cpQr
_jbME.Parent=_PbyE
task.spawn(function()
local _Af4=(0x488-0x460)
while _cpQr and _cpQr.Parent do
task.wait((0.01+0x0))
_jbME.Rotation=(_jbME.Rotation+_Af4*(0.1+0x1-0x1))%(0x5f*0x2+0xaa)
end
end)
end
E84k:EditOpenButton({
Title=(zi[8][12]),
Icon="",
CornerRadius=UDim.new((0x27f-0x27f),(0x3*0x5+0x1)),
StrokeThickness=(0xeb-0xe9),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x16d-0x16d),Color3.fromRGB((0x224-0x15c),((235+0x35e)-0x35e),((255+0x29d)-0x29d))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x2ac)-0x2ac),(0x1892-0x17e8),(0x27*0x6+0x15))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x2fd-0x2df),(0x2f*0x2+0x10),(0x15d-0x5e))),
ColorSequenceKeypoint.new((0xd8-0xd7),Color3.fromRGB((0x3*0x2+0x4),(0x155-0x137),(0x396-0x346)))
}),
Draggable=((not(0x1==0x0))),
})
if(((1607*605+6)%28)==0x3)then end
E84k:Tag({
Title=(zi[8][13]),
Color=Color3.fromHex((zi[8][14]))
})
if(((153*1506+2)%28)==0x14)then end
E84k:Tag({
Title=(zi[8][15]),
Color=Color3.fromHex((zi[8][16]))
})
E84k:Tag({
Title=(zi[8][17])..os.date((zi[8][18])),
Color=Color3.fromHex((zi[8][19]))
})
if(((1626*3926+1)%51)==0x1f)then end
repeat task.wait()until game:IsLoaded()
repeat task.wait()until game:GetService((zi[8][20])).LocalPlayer
if zi[6](zi[10][5])~=755667250 then error(0x5a20) end
local yrKQ=game:GetService((zi[8][21]))
if(((393*2532+3)%76)>=0x4c)then end
local _p0qj=game:GetService((zi[8][22]))
if(((2630*1227+6)%76)==0xa)then end
local bMb=game:GetService((zi[8][23]))
if zi[6](zi[10][6])~=530504964 then error(0xbd2b) end
local EY8y=yrKQ.LocalPlayer
local mpLg=EY8y:WaitForChild((zi[8][24]))
local sPIyJ:ImageButton=mpLg.FightUI.PrisonFight.BG.TapButton
local _uiEU=require(_p0qj.Src.WorkoutHandler)
if zi[6](zi[10][1])~=1743659342 then error(0xdfd6) end
local Kny=require(_p0qj.Src.Modules.COOPFightHandler)
local _Lpx3F=EY8y
if(((3774*3633+1)%24)==0x17)then end
getgenv().AT_Config=getgenv().AT_Config or{
TransparencyEnabled=(((1+1)==0x1)),
}
if getgenv().TransparencyEnabled==nil then
getgenv().TransparencyEnabled=getgenv().AT_Config.TransparencyEnabled
end
if(((1811*3689+5)%42)==0x23)then end
local bcjL={}
local _bJy=_uiEU.GetPlayerStamina
local DKkir=_uiEU.ReachedZeroStamina
local _izU={
Clicking={
Fight=(((0x1+0x0)==0x1)),
Workout=((0x0==0x0)),
},
InfiniteStamina=((1<2)),
}
local Zragx=E84k:Tab({Title=(zi[8][25]),Icon=(zi[8][26])})
Zragx:Toggle({
Title=(zi[8][27]),
Default=((0x0==0x0)),
Callback=function(_kJ3PW)
_izU.Clicking.Fight=_kJ3PW
end,
})
Zragx:Toggle({
Title=(zi[8][28]),
Default=(((2-1)==0x1)),
Callback=function(q4q)
_izU.Clicking.Workout=q4q
end,
})
if zi[6](zi[10][2])~=2626900364 then error(0xf30b) end
local _YVG4k=E84k:Tab({Title=(zi[8][29]),Icon=(zi[8][30])})
local function UsLQi()
if(((1814*893+1)%32)==0x0)then end
pcall(function()
hookfunction(_uiEU.ReachedZeroStamina,function(...)
return nil
end)
end)
end
if(((310*2527+4)%59)>=0x3b)then end
_YVG4k:Toggle({
Title=(zi[8][31]),
Default=(((2-1)==0x1)),
Callback=function(Lcv)
_izU.InfiniteStamina=Lcv
if Lcv then
UsLQi()
_uiEU.GetPlayerStamina=function()
return _uiEU.getMaxStamina(_Lpx3F)
end
else
pcall(function()
hookfunction(_uiEU.ReachedZeroStamina,DKkir)
end)
_uiEU.GetPlayerStamina=_bJy
end
end,
})
if _izU.InfiniteStamina then
UsLQi()
if(((418*3394+5)%11)>=0xb)then end
_uiEU.GetPlayerStamina=function()
if zi[6](zi[10][3])~=3601325614 then error(0xb998) end
return _uiEU.getMaxStamina(_Lpx3F)
end
end
task.spawn(function()
while task.wait((0.1*1.0))do
if _izU.Clicking.Workout then
if _uiEU.IsWorkingOut(_Lpx3F)then
_uiEU.UseStamina(_Lpx3F)
end
end
if _izU.Clicking.Fight then
if sPIyJ and sPIyJ.Visible then
Kny.PlayerClicked(_Lpx3F)
end
end
end
end)
if zi[6](zi[10][4])~=2337246028 then error(0x8848) end
task.spawn(function()
local function eV0T(_ylwHH)
if _ylwHH:IsA((zi[8][32]))or _ylwHH:IsA((zi[8][33]))then
task.wait()
_ylwHH.Enabled=((2<1))
end
end
for djJSM,_utk in ipairs(bMb:GetChildren())do
eV0T(_utk)
end
bMb.ChildAdded:Connect(eV0T)
end)
