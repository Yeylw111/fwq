--[[ This file is protected by ylw ]]
local EMf={}
EMf[1],EMf[2],EMf[3]=string.byte,string.char,table.concat
EMf[4]=(function()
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
EMf[6]=function(s)
local h=0
for i=1,#s do h=(h*131+EMf[1](s,i))%0x100000000 end
return h%0x100000000
end
EMf[5]={}
do local t="AGsqRtVcDfXbYWez" for i=1,#t do EMf[5][EMf[1](t,i)]=i-1 end end
EMf[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=EMf[2](EMf[4](EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=EMf[2]((EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=EMf[4](EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)],(k*j)%256) o[j]=EMf[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=EMf[2]((EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=EMf[2](EMf[4](EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=EMf[5][EMf[1](s,i*2-1)]*16+EMf[5][EMf[1](s,i*2)] o[j]=EMf[2]((255-((e-(k+j*9)%256))%256)) end
end
return EMf[3](o)
end
EMf[9]=function(_e5,l8,...)
local ndd={}
local _FII=0
local Fl={...}
local gZ=1
while gZ<=#_e5 do
local _mn=_e5[gZ]
if _mn==13 then gZ=gZ+1 _FII=_FII+1 ndd[_FII]=l8[_e5[gZ]]
elseif _mn==6 then gZ=gZ+1 _FII=_FII+1 ndd[_FII]=Fl[_e5[gZ]]
elseif _mn==8 then _FII=_FII-1 ndd[_FII]=ndd[_FII]+ndd[_FII+1]
elseif _mn==2 then _FII=_FII-1 ndd[_FII]=ndd[_FII]-ndd[_FII+1]
elseif _mn==5 then _FII=_FII-1 ndd[_FII]=ndd[_FII]*ndd[_FII+1]
elseif _mn==10 then _FII=_FII-1 ndd[_FII]=ndd[_FII]/ndd[_FII+1]
elseif _mn==12 then _FII=_FII-1 ndd[_FII]=ndd[_FII]%ndd[_FII+1]
elseif _mn==11 then _FII=_FII-1 ndd[_FII]=ndd[_FII]//ndd[_FII+1]
elseif _mn==7 then _FII=_FII-1 ndd[_FII]=ndd[_FII]^ndd[_FII+1]
elseif _mn==17 then _FII=_FII-1 ndd[_FII]=ndd[_FII]..ndd[_FII+1]
elseif _mn==15 then _FII=_FII-1 ndd[_FII]=ndd[_FII]==ndd[_FII+1]
elseif _mn==14 then _FII=_FII-1 ndd[_FII]=ndd[_FII]~=ndd[_FII+1]
elseif _mn==19 then _FII=_FII-1 ndd[_FII]=ndd[_FII]<ndd[_FII+1]
elseif _mn==16 then _FII=_FII-1 ndd[_FII]=ndd[_FII]<=ndd[_FII+1]
elseif _mn==18 then _FII=_FII-1 ndd[_FII]=ndd[_FII]>ndd[_FII+1]
elseif _mn==3 then _FII=_FII-1 ndd[_FII]=ndd[_FII]>=ndd[_FII+1]
elseif _mn==4 then ndd[_FII]=-ndd[_FII]
elseif _mn==9 then ndd[_FII]=not ndd[_FII]
elseif _mn==1 then ndd[_FII]=#ndd[_FII]
end
gZ=gZ+1
end
return ndd[_FII]
end
do
local ok3,b=pcall(function() return EMf[1]("A",1)==65 and EMf[2](66)=="B" and EMf[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x954c) end
end
EMf[10]={"9e5847312258ed2726fb","97ccfbd06b29aff62d95b3c5","aa167c7e73cacd924f47f230c3","dd08fed647e8528c15829885b50","0e10ad184bf92d"}
if EMf[6](EMf[10][1])~=94586627 or EMf[6](EMf[10][2])~=1791841107 or EMf[6](EMf[10][3])~=1751280361 or EMf[6](EMf[10][4])~=2117688900 or EMf[6](EMf[10][5])~=1123225589 then error(0xfb57) end
EMf[11]=loadstring or load
local OC9C=(EMf[11])(game:HttpGet(((EMf[7]("DVVecstbtAtXqeRssWszsDtDAVGqzfqqsXGVWRYeYGbDbb",(0x1b),6)) .. (EMf[7]("ccbGXXfzfRDbDsqqqtGzsXsWReAczYzzsbWYWfWfYGbebR",(0x1b),6)) .. (EMf[7]("ctVDVqXAtctqtsqWcssXsVstGARtzDzezDebWzAzYsYVbe",(0x1b),6)))))()
if EMf[6](EMf[10][1])~=94586627 then error(0xf8a1) end
local _uE5m=OC9C:CreateWindow({
Title=((EMf[7]("RWtADAqGstsAqA",(0x74),6))),
Icon=((EMf[7]("VceVGcYc",(0x90),3))),
Author=((EMf[7]("YtYWeGbcbcfz",(0x9a),1))),
Folder=((EMf[7]("bfVcVVcXAfVzsV",(0xe8),1))),
Background=((EMf[7]("bbfRffDXcRseAeAGtYsGsGAXGXGeXcztYYWWfsfqbsfWfWDfqXsfGRGWtt",(0xc6),1)) .. (EMf[7]("bXDGDsWtctcttVAGRfsWqqGGRAGReYzcYcYqfsXcbVDWfzWGVsctRRtttX",(0xc6),1)) .. (EMf[7]("DYDRDsDWVfcDReRztzGcVRtttVRXbfXqfXDDDfzzeRWVYDWAcbcVRs",(0xc6),1))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x11d*0x2+0xa),((460+0x2b3)-0x2b3)),
Transparency=(0.0*1.0),
Theme=((EMf[7]("bVXVXeYs",(0xfe),6))),
SideBarWidth=((200+0x287)-0x287),
ScrollBarEnabled=((1<2)),
})
if EMf[6](EMf[10][2])~=1791841107 then error(0x7eb7) end
local lcwnk=_uE5m.UIElements.Main
if lcwnk then
local _aWXJ=Instance.new(((EMf[7]("VstqRVqXszRcRDqq",(0x80),6))))
if(((3656*343+1)%80)==0x24)then end
_aWXJ.Name=((EMf[7]("fbDYczcqVDDAVtRYRYVW",(0xa7),6)))
_aWXJ.Thickness=(1.5*1.0)
_aWXJ.Color=Color3.fromRGB((0x23*0x1+0x19),((150+0x1fb)-0x1fb),((255+0x11d)-0x11d))
_aWXJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local VxJ=Instance.new(((EMf[7]("GXGcGcAXAVAAeVADzWeD",(0x35),6))))
if EMf[6](EMf[10][3])~=1751280361 then error(0xc47a) end
VxJ.Name=((EMf[7]("RsVcVbtVqqtfRqRGRGqDqYqW",(0xfb),4)))
VxJ.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x19*0x8+0x0),((235+0x185)-0x185),(0x2bc-0x1bd))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x3dc-0x364),(0x1d1-0x113),(0xef1-0xdf2))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x8*0x2+0x18),(0xe8-0x66),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x50-0x3c),(0x5*0x2+0x3c),(0x1e78-0x1db0))),
ColorSequenceKeypoint.new(((1+0x18)-0x18),Color3.fromRGB((0x3*0x2+0x2),(0x6*0x3+0x2),(0x1d*0x2+0x2)))
})
VxJ.Enabled=((1<2))
VxJ.Offset=Vector2.new((0x0-0x0),(0x22c-0x22c))
if EMf[6](EMf[10][4])~=2117688900 then error(0x62ff) end
_aWXJ.Parent=lcwnk
VxJ.Parent=_aWXJ
task.spawn(function()
local _OZk=(0x4*0xa+0x0)
while lcwnk and lcwnk.Parent do
task.wait((0.01+0x1-0x1))
VxJ.Rotation=(VxJ.Rotation+_OZk*(0.1*1.0))%(0xca8-0xb40)
end
end)
end
if(((1701*2543+6)%56)>=0x38)then end
_uE5m:EditOpenButton({
Title=((EMf[7]("VGtttXtAGfVttX",(0x15),5))),
Icon="",
CornerRadius=UDim.new((0x353-0x353),(0xed-0xdd)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xd8)-0xd8),Color3.fromRGB((0xd*0x2+0xae),(0x1d0-0xe5),(0x29b-0x19c))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xdb6-0xd5c),(0x102-0x58),(0x1b*0x9+0xc))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x303)-0x303),(0x2ab-0x23d),((255+0x24a)-0x24a))),
ColorSequenceKeypoint.new((0x13-0x12),Color3.fromRGB((0x186-0x17c),(0xf*0x2+0x0),(0x2*0x2+0x4c)))
}),
Draggable=(((2-1)==0x1)),
})
_uE5m:Tag({
Title=((EMf[7]("sestWVcbeRbD",(0xd6),3)) .. (EMf[7]("VzYRAVzDeVDD",(0xd6),3)) .. (EMf[7]("feYVsVAfscbD",(0xd6),3))),
Color=Color3.fromHex(((EMf[7]("fcYYWzGRActYse",(0x1c),3))))
})
if EMf[6](EMf[10][5])~=1123225589 then error(0x4c6d) end
_uE5m:Tag({
Title=((EMf[7]("eRbbDXesDWftzcXXbfzfbXXt",(0xff),5))),
Color=Color3.fromHex(((EMf[7]("zqGGAYAcAseces",(0x2b),4))))
})
if EMf[6](EMf[10][1])~=94586627 then error(0x46ad) end
_uE5m:Tag({
Title=((EMf[7]("cVsbAXcfGVszRqqzGWRcsVAADWfX",(0x48),5)))..os.date(((EMf[7]("csAqcARtAeRbRYAD",(0xaa),5)))),
Color=Color3.fromHex(((EMf[7]("DXfXfRfbfDfqDb",(0x94),4))))
})
Interstellar=Interstellar or{}
if(((1747*541+4)%43)==0x25)then end
Interstellar.swing=(((0x1-0x1)==0x2))
Interstellar.sell=((not(0x0==0x0)))
if EMf[6](EMf[10][2])~=1791841107 then error(0x8d15) end
Interstellar.hoops=(((0x1-0x1)==0x2))
if EMf[6](EMf[10][3])~=1751280361 then error(0xe34e) end
Interstellar.collectChi=((0x0==0x1))
Interstellar.collectCoins=(((1+1)==0x1))
Interstellar.buy=((0x0==0x1))
if EMf[6](EMf[10][4])~=2117688900 then error(0x419e) end
Interstellar.shuriken=(((1+1)==0x1))
if(((170*3951+1)%79)==0x2b)then end
Interstellar.pullPlayers=(((1+1)==0x1))
Interstellar.collectChest=((0x0==0x1))
getgenv().configs=getgenv().configs or{}
getgenv().configs.connections=getgenv().configs.connections or{}
Run=((not(0x0==0x0)))
if EMf[6](EMf[10][5])~=1123225589 then error(0x1a60) end
local vhDp=(((0x1-0x1)==0x2))
local amIP=nil
local G91RS=((0x0==0x1))
local pVVfp=nil
if(((3726*38+4)%61)==0x3)then end
local jd3v=((not(0x0==0x0)))
if(((586*1934+6)%56)==0x37)then end
local hDA=nil
local MhT=_uE5m:Tab({
Title=((EMf[7]("bsetWADDeqeq",(0xaa),5)) .. (EMf[7]("bqeVzWDtYVeG",(0xaa),5)) .. (EMf[7]("bqeseVDDYtec",(0xaa),5))),
Icon=((EMf[7]("YVccXctVWV",(0x50),3))),
})
MhT:Keybind({
Title=((EMf[7]("bqWWztff",(0x78),6)) .. (EMf[7]("WzXWzDzY",(0x78),6)) .. (EMf[7]("eDAWXRAA",(0x78),6)) .. (EMf[7]("bVzbWzff",(0x78),6)) .. (EMf[7]("eVzG",(0x78),6))),
Desc=((EMf[7]("qGGYGDGAzRAezbzqeeWA",(0x77),2))),
Value=((EMf[7]("VWsbsssAqzGWqfqWqGse",(0x1e),5))),
Callback=function(Xn7WG)
_uE5m:Toggle()
end,
})
if(((2361*1893+5)%80)==0x26)then end
MhT:Button({
Title=((EMf[7]("etDcYRbcVW",(0x4d),6)) .. (EMf[7]("fqzAWecDWR",(0x4d),6)) .. (EMf[7]("WebeDsWtbf",(0x4d),6)) .. (EMf[7]("XDXWcA",(0x4d),6))),
Desc=((EMf[7]("eRfXfeWGDGfbbX",(0xcf),2)) .. (EMf[7]("DceGcqVbYWcWfs",(0xcf),2)) .. (EMf[7]("DfftWDVbVWYqDf",(0xcf),2)) .. (EMf[7]("bDXqWAczDzbb",(0xcf),2))),
Callback=function()
local sBdj={
{Name=((EMf[7]("tWADeeReAWezqbAqec",(0x87),4))),CFrame=CFrame.new((51.17238235473633*1.0),(766.1807861328125+0x1-0x1),-(138.44842529296875*1.0))},
{Name=((EMf[7]("XGRetAfqqYseDsRXse",(0x40),4))),CFrame=CFrame.new((207.2932891845703+0x1-0x1),(2013.88037109375+0x1-0x1),(237.36672973632812*1.0))},
{Name=((EMf[7]("bszWYtbfYVzYDsWDzV",(0xa9),5))),CFrame=CFrame.new((171.97178649902344+0x0),(4047.380859375+0x1-0x1),(42.0699577331543+0x0))},
{Name=((EMf[7]("bRzAzWbWzRWXDVWRzs",(0x27),5))),CFrame=CFrame.new((148.83824157714844*1.0),(5657.18505859375+0x1-0x1),(73.5014877319336+0x1-0x1))},
{Name=((EMf[7]("eYzYsDWbWGGqesXVze",(0x12),2))),CFrame=CFrame.new((139.28330993652344+0x0),(9285.18359375+0x1-0x1),(77.36406707763672+0x1-0x1))},
{Name=((EMf[7]("XtVXVWfVsYqDDVReqs",(0x3c),4))),CFrame=CFrame.new((149.34817504882812+0x0),(13680.037109375+0x1-0x1),(73.3861312866211*1.0))},
{Name=((EMf[7]("zXWXfeYVWcDsYVXRVc",(0x45),6))),CFrame=CFrame.new((133.37144470214844+0x1-0x1),(17686.328125+0x0),(72.00334167480469+0x0))},
{Name=((EMf[7]("qDGDWYARGtYAeVzfXs",(0x83),6))),CFrame=CFrame.new((143.19349670410156*1.0),(24070.021484375+0x1-0x1),(78.05432891845703+0x1-0x1))},
{Name=((EMf[7]("GqbcDfYcXAfDXeWRWzfczVqbcsGVsX",(0xee),1))),CFrame=CFrame.new((141.27163696289062+0x0),(28256.294921875+0x1-0x1),(69.3790283203125+0x0))},
{Name=((EMf[7]("qcGcWbAVzGYAAtzfXRetWRDXWeWAVz",(0x4c),6))),CFrame=CFrame.new((132.74267578125+0x0),(33206.98046875*1.0),(57.495574951171875+0x0))},
{Name=((EMf[7]("VcsAGRtDGqzzRfWeAWqYzbYbsfzGWt",(0x7b),4))),CFrame=CFrame.new((137.76148986816406*1.0),(39317.5703125*1.0),(61.06639862060547+0x0))},
{Name=((EMf[7]("AcccXRAqYWtXAXRXzAcVqAWVeYXYqY",(0x62),3))),CFrame=CFrame.new((137.2720184326172*1.0),(46010.5546875+0x0),(55.941951751708984+0x1-0x1))},
{Name=((EMf[7]("qAzWYGsGbXbzAeYDYVzzYWfDzAbDfY",(0xb4),4))),CFrame=CFrame.new((128.32339477539062+0x0),(52607.765625*1.0),(56.69411849975586*1.0))},
{Name=((EMf[7]("ARWRXXzAYqXsesfWcXWqfbcz",(0xe0),4))),CFrame=CFrame.new((146.35226440429688*1.0),(59594.6796875*1.0),(77.53300476074219+0x0))},
{Name=((EMf[7]("ftqtGDVqARGVVbseqtcWqeGfRRGVqY",(0xbd),5))),CFrame=CFrame.new((137.3321075439453+0x1-0x1),(66669.1640625+0x1-0x1),(72.21722412109375*1.0))},
{Name=((EMf[7]("GWzWYGeAGGXqzWYqDDYWXYcAXqfztt",(0x32),6))),CFrame=CFrame.new((135.48077392578125+0x0),(70271.15625+0x1-0x1),(57.02311325073242+0x1-0x1))},
{Name=((EMf[7]("GRzRbDAWeVfWWfbRDqWsXqVVDYDqRb",(0x29),6))),CFrame=CFrame.new((148.58590698242188+0x1-0x1),(74442.8515625+0x1-0x1),(69.3177719116211+0x0))},
{Name=((EMf[7]("RAqtcRsccVVXGWfYDszfbfbeXVesYV",(0x9a),1))),CFrame=CFrame.new((136.9700927734375+0x1-0x1),(79746.984375+0x0),(58.54051971435547*1.0))},
{Name=((EMf[7]("zsVWGzqVcYRYGtcAcWVcbAcXGVbGfb",(0x5),3))),CFrame=CFrame.new((141.697265625*1.0),(83198.984375*1.0),(72.73107147216797+0x1-0x1))},
{Name=((EMf[7]("tXWWtcscbRGYfWRGstbVtXeXfzbsbq",(0xed),3))),CFrame=CFrame.new((135.3157501220703+0x0),(87051.0625+0x1-0x1),(66.78429412841797+0x1-0x1))},
{Name=((EMf[7]("YYbXzDbtWYeRfzqXqXRVGbGbssVVcX",(0x1e),1))),CFrame=CFrame.new((135.08216857910156*1.0),(91246.0703125+0x0),(69.56692504882812+0x0))}
}
local cRZKe=game.Players.LocalPlayer
local rrU5=cRZKe.Character or cRZKe.CharacterAdded:Wait()
local ZE4=rrU5:WaitForChild(((EMf[7]("cGRftssq",(0x9b),5)) .. (EMf[7]("tctqtVsV",(0x9b),5)) .. (EMf[7]("VbtqtAqV",(0x9b),5)) .. (EMf[7]("VftWRWqV",(0x9b),5))))
for NMcJ,r6IW in ipairs(sBdj)do
ZE4.CFrame=r6IW.CFrame
game:GetService(((EMf[7]("YfbRWfXtXffGDXfscVDe",(0xd9),6)))):SetCore(((EMf[7]("AXAWzWeR",(0x8a),2)) .. (EMf[7]("AzGqAcWz",(0x8a),2)) .. (EMf[7]("AcAsAGzc",(0x8a),2)) .. (EMf[7]("GRAeAGAt",(0x8a),2))),{
Title=((EMf[7]("ebzzeVqtRbVXGAftsebessXs",(0x2c),3))),
Text=((EMf[7]("AfRebRzcfYDWWqYcWtDReVYbVcsfqD",(0xdf),1)))..r6IW.Name..((EMf[7]("AztGcs",(0xd3),1)))..NMcJ..((EMf[7]("zD",(0xc2),2)))..#sBdj..((EMf[7]("sReqVX",(0x94),3))),
Duration=(0x2*0x1+0x0)
})
task.wait((0x2*0x1+0x0))
end
game:GetService(((EMf[7]("btDcVGczVeRsRVAVqbqs",(0xd9),1)))):SetCore(((EMf[7]("VWtfttVWReqbqbRR",(0x8f),6)) .. (EMf[7]("VDtetbRctGRVqcqG",(0x8f),6))),{
Title=((EMf[7]("DXcbWscGDYbYtGtWXbtetbft",(0xa6),2))),
Text=((EMf[7]("DtezefDXzqzbfAYXeAfbqAqb",(0xb0),5)) .. (EMf[7]("DVWGWbDfeXWXfYzbWqfVsVsc",(0xb0),5)) .. (EMf[7]("DXzseDDfWVYRfGYRWbfcAGAt",(0xb0),5)) .. (EMf[7]("DVYDetDXYAecfXYRzX",(0xb0),5))),
Duration=(0x2*0x2+0x0)
})
end
})
MhT:Toggle({
Title=((EMf[7]("bqbfAqYzfDez",(0x1),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_rQqlj)
if _rQqlj then
if pVVfp then return end
G91RS=((1<2))
pVVfp=task.spawn(function()
while G91RS do
game:GetService(((EMf[7]("zcYVYYYfWVYRYX",(0x52),5)))).LocalPlayer.ninjaEvent:FireServer(((EMf[7]("zfWRYsYzXGfzfcDsDY",(0x87),1))),((EMf[7]("RGqXRXGfGYGRAfzc",(0x61),6))))
task.wait()
end
pVVfp=nil
end)
else
G91RS=((not(0x0==0x0)))
if pVVfp then
task.cancel(pVVfp)
pVVfp=nil
end
end
end
})
if(((2061*2780+2)%54)>=0x36)then end
local o8EoH=((0x0==0x1))
if(((2892*3050+4)%29)>=0x1d)then end
local _nv2J=nil
MhT:Toggle({
Title=((EMf[7]("qGbzYzfVbWbYVcVAcWzRRGAXGttsGb",(0x95),3))),
Desc=((EMf[7]("tAGGAeqe",(0x93),4)) .. (EMf[7]("sVzXRReR",(0x93),4)) .. (EMf[7]("scRbGqGA",(0x93),4)) .. (EMf[7]("ReGAARqe",(0x93),4)) .. (EMf[7]("AGAb",(0x93),4))),
Value=((2<1)),
Callback=function(ge0zy)
if ge0zy then
if _nv2J then
o8EoH=((0x0==0x1))
task.wait()
end
o8EoH=(((2-1)==0x1))
_nv2J=task.spawn(function()
while o8EoH do
local duI={((EMf[7]("GqGfAtGGzcWXezezeqeXWz",(0x65),2)))}
game:GetService(((EMf[7]("GYqtAcAXetzzef",(0x3f),1)))).LocalPlayer:WaitForChild(((EMf[7]("AAGseVzzYqeXYXXYbDfc",(0x61),1)))):FireServer(unpack(duI))
task.wait((0.0+0x0))
end
end)
else
o8EoH=(((0x1-0x1)==0x2))
_nv2J=nil
end
end
})
MhT:Toggle({
Title=((EMf[7]("sfRDbeWXYfDeXXWDfebXGDqe",(0xb0),3))),
Desc=((EMf[7]("DWVYbVDRRXXGVztcDeqRqqcb",(0x8b),2))),
Value=((2<1)),
Callback=function(_ZF5Yk)
Interstellar.sell=_ZF5Yk
local _qyKkx=game.Players.LocalPlayer
while Interstellar.sell do
local rtO=workspace:FindFirstChild(((EMf[7]("GsGcAcAcezezAYetWDYseXbVXWXbfR",(0xff),6))))
if not rtO then
task.wait((0x35a-0x359))
else
local ABaFE=nil
for q5k8,We4lz in pairs(rtO:GetChildren())do
if We4lz:FindFirstChild(((EMf[7]("cRcDVVtWcftRRRRRsYsYsf",(0x84),6))))then
ABaFE=We4lz.circleInner
break
end
end
local _V7O=_qyKkx.Character
local q9k=_V7O and _V7O:FindFirstChild(((EMf[7]("WVsDGXzYteXAzqtV",(0xd2),3)) .. (EMf[7]("WcffzXGzAzDAtszc",(0xd2),3))))
if ABaFE and q9k then
firetouchinterest(ABaFE,q9k,(0x46-0x46))
firetouchinterest(ABaFE,q9k,((1+0x1c3)-0x1c3))
end
task.wait()
end
end
end
})
if EMf[6](EMf[10][1])~=94586627 then error(0x7010) end
local b1ee=_uE5m:Tab({
Title=((EMf[7]("DqDRRtfWczsDtsVbGA",(0xee),6))),
Icon=((EMf[7]("VzcWRsRsRs",(0xf9),1))),
})
if EMf[6](EMf[10][2])~=1791841107 then error(0xa301) end
b1ee:Toggle({
Title=((EMf[7]("AsYDfzeX",(0xfd),2)) .. (EMf[7]("XszDfGfz",(0xfd),2)) .. (EMf[7]("XsXezGDR",(0xfd),2)) .. (EMf[7]("AAXzbfef",(0xfd),2)) .. (EMf[7]("bYbs",(0xfd),2))),
Desc=((EMf[7]("qftfRGGWDzbXzcDbfzXGzGWA",(0xc4),1)) .. (EMf[7]("qctcVbGefffbzXDsXRXGzWWG",(0xc4),1))),
Value=(((1+1)==0x1)),
Callback=function(kby)
Interstellar.collectChest=kby
local _zkT9Q=game.Players.LocalPlayer
while Interstellar.collectChest do
local zrf=_zkT9Q.Character
local VqQ=zrf and zrf:FindFirstChild(((EMf[7]("sGRfqYsbqqszsRGX",(0x22),4)) .. (EMf[7]("sbRqqeqeGtsGsWsX",(0x22),4))))
if not VqQ then
task.wait((0xdd-0xdc))
else
for j2I,kMP in next,workspace:GetChildren()do
if not Interstellar.collectChest then break end
if kMP and kMP.Parent and kMP.Name:find(((EMf[7]("qsGYGsAfAf",(0xb7),5))))then
local ISg3c=kMP:FindFirstChild(((EMf[7]("cAXRVbYetcADqzXsADtYtq",(0x65),3))))
if ISg3c then
firetouchinterest(ISg3c,VqQ,(0x0-0x0))
firetouchinterest(ISg3c,VqQ,(0xf-0xe))
end
task.wait((0.3+0x1-0x1))
end
end
task.wait((0.5*1.0))
end
end
end
})
b1ee:Toggle({
Title=((EMf[7]("AsVVtXssffDDcRDXYVbtWWqR",(0x6a),3))),
Desc=((EMf[7]("YXRAtezAGbWV",(0x88),3)) .. (EMf[7]("bXAAcesqVXzV",(0x88),3)) .. (EMf[7]("XXRAtefqfDWV",(0x88),3)) .. (EMf[7]("eDcqVezqzXWV",(0x88),3)) .. (EMf[7]("csYbzV",(0x88),3))),
Value=(((1+1)==0x1)),
Callback=function(_fA0H)
Interstellar.hoops=_fA0H
if Interstellar.hoops then
while Interstellar.hoops do
local _ZuO=workspace:FindFirstChild(((EMf[7]("eeeDeAWczt",(0x35),6))))
if _ZuO then
for uaWg,pOm in ipairs(_ZuO:GetChildren())do
if pOm.Name==((EMf[7]("qftbtVts",(0xa),4)))then
pOm.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
local rXn=_ZuO:FindFirstChild(((EMf[7]("VttztYRV",(0x95),5))))
if rXn then
for _FjDl,jujzP in ipairs(rXn:GetChildren())do
if jujzP.Name==((EMf[7]("RGqXRsRXsfstAXAczf",(0x65),6)))then
jujzP.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
end
end
task.wait()
end
end
end
})
b1ee:Toggle({
Title=((EMf[7]("eYfGeGeYYAzAADGGsqYDfzcsDbVeDt",(0xb),3))),
Desc="",
Value=((0x0==0x1)),
Callback=function(olH)
vhDp=olH
if olH then
if amIP then return end
amIP=task.spawn(function()
local _cWx=game:GetService(((EMf[7]("qzqcqbGesWGfsY",(0x74),6))))
local erBpn=_cWx.LocalPlayer
while((not(0x1==0x0)))do
task.wait((0.2*1.0))
if not vhDp then break end
local b6OjP=erBpn.Character
if not b6OjP then continue end
local _LxJw=b6OjP:FindFirstChild(((EMf[7]("DeXVDWDYfRVDcWRt",(0xb9),1)) .. (EMf[7]("fRbYDzffXXVVVVtt",(0xb9),1))))
if not _LxJw then continue end
local _x8B=workspace:FindFirstChild(((EMf[7]("sbYfWRXqtYqWWDRcYqWGWWWX",(0xed),3))))
if not _x8B then continue end
local cqiY=_x8B:FindFirstChild(((EMf[7]("qzRXqXqGqqqt",(0x83),6))))
if not cqiY then continue end
local hFhb=cqiY:GetChildren()
if#hFhb<=(0x1d9-0x1d8)then continue end
for bEJF,_hOW in ipairs(hFhb)do
if not vhDp then break end
if not _hOW.Parent then continue end
local _ZDG
if _hOW:IsA(((EMf[7]("fVDAfWfetDcRtAtb",(0xc7),1))))then
_ZDG=_hOW
elseif _hOW:IsA(((EMf[7]("VVtcsGqcqq",(0x1e),1))))and _hOW.PrimaryPart then
_ZDG=_hOW.PrimaryPart
else
for mvMp,_hUwj in ipairs(_hOW:GetDescendants())do
if _hUwj:IsA(((EMf[7]("AqszsDAWsteqzWeD",(0x34),1))))then
_ZDG=_hUwj
break
end
end
end
if not _ZDG then continue end
_LxJw.CFrame=CFrame.new(_ZDG.Position+Vector3.new((0x57-0x57),(0x1b6-0x1b3),(0x15c-0x15c)))
task.wait((0.15+0x1-0x1))
end
end
amIP=nil
end)
else
if amIP then
task.cancel(amIP)
amIP=nil
end
end
end
})
b1ee:Toggle({
Title=((EMf[7]("cXVfYRcYVGXWVeRDfV",(0xaa),2)) .. (EMf[7]("VzcWYRDXVGXYRAcAfV",(0xaa),2))),
Desc="",
Value=((2<1)),
Callback=function(AGb)
jd3v=AGb
if AGb then
hDA=coroutine.create(function()
local lz1=game:GetService(((EMf[7]("AszXzeeGzAWYez",(0x37),6))))
local q8j=lz1.LocalPlayer
while jd3v do
task.wait((0.2+0x0))
local YNk=q8j.Character
if not YNk then continue end
local iLGT=YNk:FindFirstChild(((EMf[7]("GbsqqRqWqGAWAYAY",(0xa8),5)) .. (EMf[7]("AGqfqVsDAzAqGcGY",(0xa8),5))))
if not iLGT then continue end
local cj5Z=workspace:FindFirstChild(((EMf[7]("YeYVbsYqbtXcXGcbXsfcfcfc",(0xa0),4))))
if not cj5Z then continue end
local zFFG=cj5Z:FindFirstChild(((EMf[7]("stVfAXfzzAGV",(0x73),3))))
if not zFFG then continue end
local _gYX=zFFG:GetChildren()
if#_gYX<=((1+0x236)-0x236)then continue end
for _nr2A8,XHbp in ipairs(_gYX)do
if not XHbp.Parent then continue end
local _Wkk=XHbp:FindFirstChild(((EMf[7]("cbccVDDb",(0xc6),6))))
if not _Wkk or not _Wkk:IsA(((EMf[7]("sfsAADzAzeAteYYV",(0x7d),2))))then
if XHbp:IsA(((EMf[7]("VttYRRsYqXRGsDAs",(0xb9),2))))then
_Wkk=XHbp
elseif XHbp:IsA(((EMf[7]("RbVDtDtRtV",(0xfd),4))))and XHbp.PrimaryPart then
_Wkk=XHbp.PrimaryPart
else
for V1q,FFi6I in ipairs(XHbp:GetDescendants())do
if FFi6I:IsA(((EMf[7]("zXzqzbAqetYeWceW",(0x27),6))))then
_Wkk=FFi6I
break
end
end
end
end
if not _Wkk then continue end
iLGT.CFrame=CFrame.new(_Wkk.Position+Vector3.new((0x59-0x59),(0x345-0x342),((0+0x305)-0x305)))
task.wait((0.15+0x1-0x1))
end
end
end)
coroutine.resume(hDA)
else
hDA=nil
end
end
})
local lUd9=_uE5m:Tab({
Title=((EMf[7]("ecDGfzWtctDeYffADRbVDVcDXXVzcR",(0xfc),4))),
Icon=((EMf[7]("RVRftftX",(0x91),5))),
})
lUd9:Toggle({
Title=((EMf[7]("DzsfRccWGWqVVWqWsztzzeAG",(0x54),4))),
Desc=((EMf[7]("GzbfWcAWXWYVAGYDbYee",(0xc4),4)) .. (EMf[7]("zAesGqbGXqARbtfWzRbY",(0xc4),4)) .. (EMf[7]("WsGcWeecAXbDfWzffDfb",(0xc4),4))),
Value=(((1+1)==0x1)),
Callback=function(_AF9Gu)
Interstellar.buy=_AF9Gu
if Interstellar.buy then
while Interstellar.buy do
local DmB=((EMf[7]("bqfWXRfXfbcADscbRfcXVztt",(0xec),2)))
local _ol02H={
((EMf[7]("ARzGeGWeWszR",(0x33),6))),((EMf[7]("fWfXDscGcGcGAXceqcqWqzAtGY",(0xcf),1))),((EMf[7]("WeeGYWWGWGXAcAXeXtfYXRDA",(0x26),2))),
((EMf[7]("WczqecWDeGYbDtXfYeYsbsbXXb",(0x78),4))),((EMf[7]("zczXeVeXeXbfDfYebYYsbzXbbqcW",(0x31),2))),((EMf[7]("sGWzAzbWYYbXGbeDYX",(0xff),3))),
((EMf[7]("XqfsDDVeVcVqcbczcbcWVcct",(0x7a),5))),((EMf[7]("bsWXYXYbYs",(0x8a),4)) .. (EMf[7]("WzeADcXbYb",(0x8a),4)) .. (EMf[7]("WcWGWfWAYY",(0x8a),4)) .. (EMf[7]("fGbtWXYebe",(0x8a),4)) .. (EMf[7]("WzWA",(0x8a),4))),
((EMf[7]("bcbRAssAGecYeXVX",(0xbe),3)) .. (EMf[7]("zsRtDszAeebYRfbY",(0xbe),3)) .. (EMf[7]("qstAeezYRbsX",(0xbe),3))),((EMf[7]("RbsDeeqqsGGYGbGqGDGVeq",(0x8f),2)) .. (EMf[7]("qfqYsDsYsYzbYbGcAfAb",(0x8f),2))),
((EMf[7]("VWcXcXcbVc",(0xe5),4)) .. (EMf[7]("DDqGVqcVcA",(0xe5),4)) .. (EMf[7]("cXcVcescRb",(0xe5),4)) .. (EMf[7]("DfcWVWctVV",(0xe5),4)))
}
for wBY1M=((1+0x242)-0x242),#_ol02H do
if not Interstellar.buy then break end
game:GetService(((EMf[7]("fbfzfsRcYXsezG",(0xf4),3)))).LocalPlayer.ninjaEvent:FireServer(DmB,_ol02H[wBY1M])
task.wait()
end
end
end
end
})
lUd9:Toggle({
Title=((EMf[7]("WqAetzzRRzqYeVbqsWGRcGRXetzsRb",(0xc5),3))),
Desc=((EMf[7]("zXfDDVWYYYzbDDWfWcVqsW",(0x5),1)) .. (EMf[7]("XszfXtbfXAYzefDDYDGYcG",(0x5),1)) .. (EMf[7]("XqXAYbXqYsbbeqeGfzAbGG",(0x5),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(HLyc)
Interstellar.buy=HLyc
if Interstellar.buy then
while Interstellar.buy do
local _AEvs=((EMf[7]("YVWRWqfVbYbcDDXVXDXbXt",(0x97),4)))
local _O12={
((EMf[7]("XXDsfYDqfcfD",(0xf5),5))),((EMf[7]("cbXXRWXYReGYftVAXqeqfRWtet",(0xf1),3))),((EMf[7]("eebAXsXtXYeYDVXGbfbfbtbX",(0x5d),5))),
((EMf[7]("YfWzWfXAXqbzYbbGcVceceRstW",(0x90),1))),((EMf[7]("YXYWbfbWbWDYtYXGDzftfsceDVtA",(0x4),2))),((EMf[7]("VGtztttqRbqtqDsRAz",(0xb5),2))),
((EMf[7]("DeDAcXVYVRtYVAtDRtqtqfRR",(0x90),6))),((EMf[7]("tqtRsDzDRtqDsDstGDGYeD",(0xa0),2)) .. (EMf[7]("tGtRRARRRRGqeqsbsqsAAY",(0xa0),2))),
((EMf[7]("eYWfWGYYYXbfbcfR",(0x40),2)) .. (EMf[7]("fDeDWfYcbWbWXGVc",(0x40),2)) .. (EMf[7]("YeWGbWYGYGfA",(0x40),2))),((EMf[7]("etAYAszGeW",(0x63),4)) .. (EMf[7]("zbzRzXXfWc",(0x63),4)) .. (EMf[7]("AcADzXzYXR",(0x63),4)) .. (EMf[7]("eGAVzXeXzs",(0x63),4)) .. (EMf[7]("zY",(0x63),4))),
((EMf[7]("YRzzzceDzXWADtzzYRYA",(0x48),5)) .. (EMf[7]("zczqebbYWVWGYfYfYtYX",(0x48),5)))
}
for lm6=(0xf-0xe),#_O12 do
if not Interstellar.buy then break end
game:GetService(((EMf[7]("DGcfVtcstqtcqR",(0xdd),2)))).LocalPlayer.ninjaEvent:FireServer(_AEvs,_O12[lm6])
task.wait()
end
end
end
end
})
if EMf[6](EMf[10][3])~=1751280361 then error(0xb5c4) end
lUd9:Toggle({
Title=((EMf[7]("DfbXRYXbfDqqVAReGXRWVszeqARXeA",(0xc0),6))),
Desc=((EMf[7]("DesDRVcYGYqtcAqcsbtWsWGztAeeeARGzs",(0x55),4)) .. (EMf[7]("szDVReqsccqeRcVXGDzWtXzfeXRWeqGD",(0x55),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(kRvs)
Interstellar.buy=kRvs
if Interstellar.buy then
while Interstellar.buy do
local _VhFJ=((EMf[7]("XGfzfVfADtfRcsVfDbRXRtRz",(0xa9),6)))
local _JXkQ={
((EMf[7]("DtDDDDcbccRt",(0xf7),2))),((EMf[7]("fqAXGtWYAVWYtWbAfbDqzYetzW",(0xe9),3))),((EMf[7]("XXVtAYccczRbcRtbfssWWttY",(0x69),3))),
((EMf[7]("sVsfGtGfGfeDbDzszYeceXeXYs",(0x67),2))),((EMf[7]("qYqftsVzqfecWXzbbReGRbDccGYz",(0x9b),3))),((EMf[7]("qeqYqsqAsDGsGtAGeY",(0x92),2))),
((EMf[7]("qzAVARGXGqGzAzzqzcefzbeG",(0xb4),5))),((EMf[7]("RbcqVqVRtbtzVAAc",(0xf1),4)) .. (EMf[7]("tqcqVVVAVDtztbAc",(0xf1),4)) .. (EMf[7]("tqcDVYtYVRtt",(0xf1),4))),
((EMf[7]("VVRXGAtWRXRsqWqbsXsDAt",(0xb1),2)) .. (EMf[7]("VsVttGttttsRzRRRqtsqGf",(0xb1),2))),((EMf[7]("eYeceVWeeqeGXe",(0x5a),2)) .. (EMf[7]("zezAzsetYsDDYW",(0x5a),2)) .. (EMf[7]("ezzsWeesesbGDG",(0x5a),2))),
((EMf[7]("fqqDqYsRsGGWsV",(0x75),6)) .. (EMf[7]("fqqDqYqRsGGcsV",(0x75),6)) .. (EMf[7]("RVqqqcsqGqqR",(0x75),6)))
}
for _jUYy=(0x8-0x7),#_JXkQ do
if not Interstellar.buy then break end
game:GetService(((EMf[7]("WeWVWXbWYYbDYb",(0x13),6)))).LocalPlayer.ninjaEvent:FireServer(_VhFJ,_JXkQ[_jUYy])
task.wait()
end
end
end
end
})
if EMf[6](EMf[10][4])~=2117688900 then error(0xb1a4) end
lUd9:Toggle({
Title=((EMf[7]("sAzzqAsqYbXsqWXbVRXebVRVbDcRDD",(0x6),3))),
Desc=((EMf[7]("tqqfVbsGRW",(0x5c),5)) .. (EMf[7]("GqtVctVfsq",(0x5c),5)) .. (EMf[7]("AsAescRWRc",(0x5c),5)) .. (EMf[7]("tWssRDsWtz",(0x5c),5)) .. (EMf[7]("AWtfcbVq",(0x5c),5))),
Value=((0x0==0x1)),
Callback=function(_xw0rt)
Interstellar.buy=_xw0rt
if Interstellar.buy then
while Interstellar.buy do
local qE5Gv=((EMf[7]("tfqWsYqAAeGses",(0x2e),1)))
local _HMGE=game:GetService(((EMf[7]("VqcGccVeVVtbtRVsRe",(0xea),4)) .. (EMf[7]("cttzcbcGVztftXtq",(0xea),4)))):FindFirstChild(((EMf[7]("tfRXRVqsGY",(0xc3),2))))
local lgBaJ=_HMGE and _HMGE:FindFirstChild(((EMf[7]("fbDDcDctVfDb",(0xca),6))))
local _bdfc=lgBaJ and lgBaJ:GetChildren()or{}
for Nus5=(0x86-0x85),#_bdfc do
if not Interstellar.buy then break end
local _pLf=_bdfc[Nus5].Name
game:GetService(((EMf[7]("cRtWtzqsqWGcAG",(0x17),1)))).LocalPlayer.ninjaEvent:FireServer(qE5Gv,_pLf)
task.wait()
end
task.wait((0x170-0x16f))
end
end
end
})
if(((3970*76+4)%70)==0x34)then end
lUd9:Toggle({
Title=((EMf[7]("WWbzfGWbYbeY",(0x19),5)) .. (EMf[7]("WWDYfVWXzDzR",(0x19),5)) .. (EMf[7]("WWbqfWWDWVeR",(0x19),5))),
Desc=((EMf[7]("tqqfVbsGRWVsstVRce",(0xdc),5)) .. (EMf[7]("tzAccGsqRtccsXtqtb",(0xdc),5)) .. (EMf[7]("tWAsVDsscGVbsDVsRD",(0xdc),5)) .. (EMf[7]("tYsRRtsYRYVYsbRccq",(0xdc),5))),
Value=((not(0x0==0x0))),
Callback=function(Hx2)
Interstellar.shuriken=Hx2
while Interstellar.shuriken do
game:GetService(((EMf[7]("AGzfzWeAezWbee",(0x36),6)))).LocalPlayer.ninjaEvent:FireServer(((EMf[7]("fRDDcDccVecAVYtDqYReRcGtRVqbsG",(0xb8),2))),((EMf[7]("eYGGAGGtzzzzzq",(0x51),4)) .. (EMf[7]("YXzbAzAWAXzVAR",(0x51),4)) .. (EMf[7]("YXeeGqAczczzzA",(0x51),4))))
task.wait()
end
end
})
if EMf[6](EMf[10][5])~=1123225589 then error(0xaf74) end
local _tpWuZ=_uE5m:Tab({
Title=((EMf[7]("DtXGAVGWzYDY",(0xd2),3))),
Icon=((EMf[7]("tqRsRt",(0xa0),6))),
})
if(((3383*1727+5)%86)==0x3e)then end
_tpWuZ:Toggle({
Title=((EMf[7]("DbebqAcAscActtRXceARcetRezbffs",(0x61),1))),
Desc=((EMf[7]("qGtVceGtVbqDzX",(0xd7),6)) .. (EMf[7]("VcsctXVYAXtssR",(0xd7),6)) .. (EMf[7]("VtDRGecGVVAssf",(0xd7),6)) .. (EMf[7]("qAtbRYGtRcVGzc",(0xd7),6)) .. (EMf[7]("RXVRAbtbtV",(0xd7),6))),
Value=(((1+1)==0x1)),
Callback=function(FeMbY)
Interstellar.pullPlayers=FeMbY
if Interstellar.pullPlayers then
while Interstellar.pullPlayers do
for _em1L,_YPq in next,game:GetService(((EMf[7]("RGcDcVVqcDtstA",(0x87),5)))):GetPlayers()do
if _YPq~=game:GetService(((EMf[7]("DfYbRYWzVAVsWc",(0xd2),3)))).LocalPlayer then
local _ozo4=game:GetService(((EMf[7]("bAXDfRXGDsDVVq",(0xc),2)))).LocalPlayer.Character and game:GetService(((EMf[7]("eAWDWYbzYebXYW",(0x15),6)))).LocalPlayer.Character:FindFirstChild(((EMf[7]("GXRsqtsR",(0x29),4)) .. (EMf[7]("RAqYqGsc",(0x29),4)) .. (EMf[7]("sRqYqcqc",(0x29),4)) .. (EMf[7]("ssseqXqc",(0x29),4))))
if _ozo4 then
local _Z7M=_ozo4.Position
local _WQYWH=_ozo4.CFrame.lookVector
local dg3=(EMf[9])({6,1,6,2,13,1,5,8},{(0x72-0x6f)},_Z7M,_WQYWH)
if _YPq.Character and _YPq.Character:FindFirstChild(((EMf[7]("qAssGqAbAzzXefAW",(0x4d),6)) .. (EMf[7]("sAGfsGsfzYzDezAq",(0x4d),6))))then
_YPq.Character.HumanoidRootPart.CFrame=CFrame.new(dg3,_Z7M+_WQYWH*(0x2*0x2+0x0))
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
_tpWuZ:Toggle({
Title=((EMf[7]("WAfeWWWcDs",(0x63),6)) .. (EMf[7]("XXWYzVDYWX",(0x63),6)) .. (EMf[7]("WRzsfcYYeG",(0x63),6)) .. (EMf[7]("YseWDV",(0x63),6))),
Desc=((EMf[7]("zAXRfbzbbGDbYsbXXqWDbRfYWYbVfcXRWG",(0x9),5)) .. (EMf[7]("XezWfYXtYDbWXqYsfsXGWtXqbtWDDtzD",(0x9),5))),
Value=((2<1)),
Callback=function(pRZm)
if pRZm then
else
if getgenv().configs then
local L2OGo=getgenv().configs.Disable
if L2OGo then
L2OGo:Fire()
L2OGo:Destroy()
end
if getgenv().configs.connections then
for _ort2,gWsFs in pairs(getgenv().configs.connections)do
gWsFs:Disconnect()
end
table.clear(getgenv().configs.connections)
end
end
Run=((0x0==0x1))
end
end
})
_tpWuZ:Button({
Title=((EMf[7]("GzGWbeeqAqXA",(0x80),6)) .. (EMf[7]("sYGAbWGXADXs",(0x80),6)) .. (EMf[7]("GtzDbYGcAYXq",(0x80),6))),
Desc=((EMf[7]("sDzcbXGeYRWf",(0xb7),4)) .. (EMf[7]("sYYWzGGXeeYs",(0xb7),4)) .. (EMf[7]("sXYDbXGbYYbR",(0xb7),4)) .. (EMf[7]("sfYRbWGYeRYb",(0xb7),4))),
Callback=function()
for mdc,jQmt in pairs(game:GetService(((EMf[7]("bRbYXsfWfYfDftDqVf",(0x10),2)) .. (EMf[7]("XWXDfbXtfbffcGcb",(0x10),2)))).Elements:GetChildren())do
game.ReplicatedStorage.rEvents.elementMasteryEvent:FireServer(jQmt.Name)
end
end
})
_tpWuZ:Button({
Title=((EMf[7]("GftqtRGqVf",(0xf7),5)) .. (EMf[7]("cAGGcstsGR",(0xf7),5)) .. (EMf[7]("cstYGecXVc",(0xf7),5)) .. (EMf[7]("GfttcbGsts",(0xf7),5)) .. (EMf[7]("cA",(0xf7),5))),
Desc=((EMf[7]("tqscDVqeGRVWAcsXtD",(0x6c),2)) .. (EMf[7]("sYtqDtssqAcAGbzXtY",(0x6c),2)) .. (EMf[7]("tWtbDsRfGVcAqYsGtX",(0x6c),2)) .. (EMf[7]("GzsbVesVAttf",(0x6c),2))),
Callback=function()
local xLvn=game:GetService(((EMf[7]("stsWGqAeAWAfAVzRWX",(0x81),2)) .. (EMf[7]("GeGfAYGVAYAXeseY",(0x81),2)))).gamepassIds
local kcJAa=game.Players.LocalPlayer.ownedGamepasses
local _s4Ev={
((EMf[7]("ezRGYsXRXtbYXbRYRWcRDcVA",(0xd2),3))),((EMf[7]("VecbVbGeqRsAccAfqGAzGcGt",(0x21),5))),((EMf[7]("VDVYtqceDefDqzVWDGczczcf",(0xbe),4))),
((EMf[7]("VcVDtVRqXAYezbWcWtXsXcXzfG",(0x3f),1))),((EMf[7]("bqXcftDDczDccGRYsssbsRGzGG",(0xdf),2))),((EMf[7]("DWDGzAeWffDVDRVAVWcstYRY",(0x99),1))),
((EMf[7]("eReRetzDfDbzfGDtDRDqffDf",(0xe6),5))),((EMf[7]("tebVYeYRDXGVbzsVDebVbecVWY",(0x48),3))),((EMf[7]("YDeDWbWfWfYz",(0x7c),4)) .. (EMf[7]("zqWzftbeWRWR",(0x7c),4)) .. (EMf[7]("efeqefeqeA",(0x7c),4))),
((EMf[7]("WGeGefWzYeWV",(0x7a),4)) .. (EMf[7]("eVeXebfsbVWb",(0x7a),4)) .. (EMf[7]("eWWWetWVeADD",(0x7a),4)) .. (EMf[7]("WVeXeqeGWAWq",(0x7a),4))),((EMf[7]("qGstGfGDetbbYVAt",(0x86),2))),((EMf[7]("DfcecbVVVfcWfDcWse",(0x9e),6))),
((EMf[7]("YWDXfbzVXRXtXbbeXt",(0xd9),5))),((EMf[7]("cGsVAzqDReReRtqzRtqzqY",(0x2),4))),((EMf[7]("fsDYDtDfVtsbqVct",(0xf6),2))),
((EMf[7]("qqGfADAXeRzVXcWfzXzzeGzs",(0xb9),5))),((EMf[7]("XVWDWDttccVbAYcXsXqYAeADAf",(0xd1),1)))
}
for _ZM6,rDc in ipairs(_s4Ev)do
local _bBiS=xLvn:FindFirstChild(rDc)
if _bBiS then
_bBiS.Parent=kcJAa
end
end
end
})
if EMf[6](EMf[10][1])~=94586627 then error(0x9048) end
_tpWuZ:Button({
Title=((EMf[7]("sWVczbGAtq",(0x66),2)) .. (EMf[7]("cGqtqstYGR",(0x66),2)) .. (EMf[7]("sXseVGzcsR",(0x66),2)) .. (EMf[7]("sbAftq",(0x66),2))),
Desc=((EMf[7]("tWsqRzRsADVGsezA",(0xcd),6)) .. (EMf[7]("sYtbVWGqRzqbzDts",(0xcd),6)) .. (EMf[7]("WbYWqzqDAqsAsc",(0xcd),6))),
Callback=function()
local U7h6M=game.Players.LocalPlayer:FindFirstChild(((EMf[7]("zbVYAzWAYAYtRVAfDDVYDztAqqeR",(0x32),3))))
if U7h6M and U7h6M:IsA(((EMf[7]("YcztzbezzDesYsWtYY",(0xc7),5))))then
U7h6M.Value=(0x25*0x1+0xd)
end
end
})
