--[[ This file is protected by ylw ]]
local _HZx={}
_HZx[1],_HZx[2],_HZx[3]=string.byte,string.char,table.concat
_HZx[4]=(function()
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
_HZx[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_HZx[1](s,i))%0x100000000 end
return h%0x100000000
end
_HZx[5]={}
do local t="cWGXYbsfqVzADetR" for i=1,#t do _HZx[5][_HZx[1](t,i)]=i-1 end end
_HZx[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_HZx[2](_HZx[4](_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_HZx[2]((_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_HZx[4](_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)],(k*j)%256) o[j]=_HZx[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_HZx[2]((_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_HZx[2](_HZx[4](_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_HZx[5][_HZx[1](s,i*2-1)]*16+_HZx[5][_HZx[1](s,i*2)] o[j]=_HZx[2]((255-((e-(k+j*9)%256))%256)) end
end
return _HZx[3](o)
end
_HZx[9]=function(_dHU,ez8,...)
local _Pdz={}
local _O2=0
local _fpN={...}
local qF=1
while qF<=#_dHU do
local xb=_dHU[qF]
if xb==1 then qF=qF+1 _O2=_O2+1 _Pdz[_O2]=ez8[_dHU[qF]]
elseif xb==6 then qF=qF+1 _O2=_O2+1 _Pdz[_O2]=_fpN[_dHU[qF]]
elseif xb==10 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]+_Pdz[_O2+1]
elseif xb==18 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]-_Pdz[_O2+1]
elseif xb==11 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]*_Pdz[_O2+1]
elseif xb==12 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]/_Pdz[_O2+1]
elseif xb==3 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]%_Pdz[_O2+1]
elseif xb==7 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]//_Pdz[_O2+1]
elseif xb==4 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]^_Pdz[_O2+1]
elseif xb==15 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2].._Pdz[_O2+1]
elseif xb==16 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]==_Pdz[_O2+1]
elseif xb==19 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]~=_Pdz[_O2+1]
elseif xb==9 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]<_Pdz[_O2+1]
elseif xb==8 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]<=_Pdz[_O2+1]
elseif xb==17 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]>_Pdz[_O2+1]
elseif xb==14 then _O2=_O2-1 _Pdz[_O2]=_Pdz[_O2]>=_Pdz[_O2+1]
elseif xb==5 then _Pdz[_O2]=-_Pdz[_O2]
elseif xb==13 then _Pdz[_O2]=not _Pdz[_O2]
elseif xb==2 then _Pdz[_O2]=#_Pdz[_O2]
end
qF=qF+1
end
return _Pdz[_O2]
end
do
local ok3,b=pcall(function() return _HZx[1]("A",1)==65 and _HZx[2](66)=="B" and _HZx[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x64e9) end
end
_HZx[10]={"e0ad4a84dd0dc410d6170d0","8dc4f42c8755bbfcb65","712402137e1b92109c978","548aca2a47b9efafcc45737ab016","b00069a22f04f10bbd288b8a32d","4c12edce248fc042a"}
if _HZx[6](_HZx[10][1])~=4184195385 or _HZx[6](_HZx[10][2])~=1485699625 or _HZx[6](_HZx[10][3])~=1244351797 or _HZx[6](_HZx[10][4])~=2824333487 or _HZx[6](_HZx[10][5])~=2661046663 or _HZx[6](_HZx[10][6])~=267460645 then error(0x1344) end
_HZx[11]=loadstring or load
local _j6k=(_HZx[11])(game:HttpGet(((_HZx[7]("sAsYsVbzYYftftfWWVWVRGADRqDbDeztzsqGVqqVsGssYG",(0xf6),1)) .. (_HZx[7]("sDftsVYRbVXcfRXecYWbzzDARzebebAWtGeWeDebGzXAbX",(0xf6),1)) .. (_HZx[7]("ssfsstcbbRGWXcXzWqbftqRXRsDGVszAAGqVqXeYfXsDbb",(0xf6),1)))))()
local HI3fa=_j6k:CreateWindow({
Title=((_HZx[7]("eRRXRcRzARRADc",(0xc8),5))),
Icon=((_HZx[7]("cRRAcGRe",(0x81),2))),
Author=((_HZx[7]("tfRWzARfRetX",(0x41),5))),
Folder=((_HZx[7]("fAftztbRbXYtbt",(0xa2),6))),
Background=((_HZx[7]("GzXWGDGXGWtXeXDtcWRtcYRXRAtXzzeztWezVfADDXeG",(0x39),4)) .. (_HZx[7]("GtXYtVtYeReqctcqRAcYARRetfRqzAtVefeXeAVGDsAt",(0x39),4)) .. (_HZx[7]("GXGWGAtGWAczceceDVRtRetDtetseAeAtWtYesDRDeAz",(0x39),4)) .. (_HZx[7]("GsWDtVtztfeReYeYeXDeDYDcAVAXAbzbtGeADR",(0x39),4))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x341c-0x31d8),(0x209-0x3d)),
Transparency=(0.0+0x0),
Theme=((_HZx[7]("WGbDYYse",(0x29),3))),
SideBarWidth=(0x1b6-0xee),
ScrollBarEnabled=((not(0x1==0x0))),
})
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x4c99) end
local _rNQ=HI3fa.UIElements.Main
if _rNQ then
local _X8UP=Instance.new(((_HZx[7]("ftVbtqXtbXXzVtbc",(0x5),3))))
_X8UP.Name=((_HZx[7]("GAccWzWfGscDcVWWtztW",(0x33),5)))
_X8UP.Thickness=(1.5+0x1-0x1)
if(((3106*1052+4)%75)==0x34)then end
_X8UP.Color=Color3.fromRGB((0x30c-0x2d0),(0x22c-0x196),(0x2f*0x2+0xa1))
_X8UP.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _HZx[6](_HZx[10][2])~=1485699625 then error(0xc1b2) end
local aYka9=Instance.new(((_HZx[7]("qsfVsVssbzbcbzGqGXGq",(0xcc),2))))
if _HZx[6](_HZx[10][3])~=1244351797 then error(0xcdf5) end
aYka9.Name=((_HZx[7]("bqfeqWsDYVsRbVbfbfYtbGbX",(0xe5),4)))
aYka9.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xae)-0xae),Color3.fromRGB((0x24*0x5+0x14),((235+0x263)-0x263),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x3c0-0x348),(0x1bf-0x101),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x13*0x2+0x2),(0x2b7-0x235),(0x170-0x71))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x140-0x12c),((70+0x144)-0x144),(0x1450-0x1388))),
ColorSequenceKeypoint.new((0x199-0x198),Color3.fromRGB((0x5*0x1+0x3),((20+0x30b)-0x30b),(0x8e8-0x8ac)))
})
if(((214*2822+1)%33)==0x8)then end
aYka9.Enabled=((0x0==0x0))
aYka9.Offset=Vector2.new(((0+0x349)-0x349),(0x352-0x352))
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x737f) end
_X8UP.Parent=_rNQ
aYka9.Parent=_X8UP
task.spawn(function()
local AaRvg=(0x230-0x208)
while _rNQ and _rNQ.Parent do
task.wait((0.01*1.0))
aYka9.Rotation=(aYka9.Rotation+AaRvg*(0.1+0x0))%(0x37*0x2+0xfa)
end
end)
end
if _HZx[6](_HZx[10][5])~=2661046663 then error(0xc8ab) end
HI3fa:EditOpenButton({
Title=((_HZx[7]("qGqbAbssbzbbsb",(0xa9),6))),
Icon="",
CornerRadius=UDim.new((0xd7-0xd7),(0x130-0x120)),
StrokeThickness=(0x4a-0x48),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f-0x2f),Color3.fromRGB((0x1c*0x7+0x4),(0x15*0xb+0x4),(0x16*0x2+0xd3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x29*0x2+0x8),(0x1298-0x11ee),((255+0x29b)-0x29b))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x291-0x273),(0xfd-0x8f),((255+0xd7)-0xd7))),
ColorSequenceKeypoint.new(((1+0x1f6)-0x1f6),Color3.fromRGB(((10+0x287)-0x287),(0x2ec-0x2ce),(0x25*0x2+0x6)))
}),
Draggable=(((2-1)==0x1)),
})
HI3fa:Tag({
Title=((_HZx[7]("sfccWqsG",(0xbf),5)) .. (_HZx[7]("XWGssGGt",(0xbf),5)) .. (_HZx[7]("GssWGVXD",(0xbf),5)) .. (_HZx[7]("sfXDXRse",(0xbf),5)) .. (_HZx[7]("cRGe",(0xbf),5))),
Color=Color3.fromHex(((_HZx[7]("qYtDVqRsqsRcqD",(0x52),5))))
})
if _HZx[6](_HZx[10][6])~=267460645 then error(0x1b20) end
HI3fa:Tag({
Title=((_HZx[7]("AARseRsXXD",(0x50),1)) .. (_HZx[7]("eGbAYfAbfY",(0x50),1)) .. (_HZx[7]("RVDXVcWcct",(0x50),1)) .. (_HZx[7]("AqDftR",(0x50),1))),
Color=Color3.fromHex(((_HZx[7]("tYqDqAVsVbtstV",(0x62),5))))
})
HI3fa:Tag({
Title=((_HZx[7]("GVRDDeWzAVAqcDAqeGcczVDWYGGX",(0xb7),4)))..os.date(((_HZx[7]("DGAXDcebVteAeDVq",(0xf2),5)))),
Color=Color3.fromHex(((_HZx[7]("ccWtWtsRszffff",(0x90),5))))
})
if(((694*1228+4)%41)>=0x29)then end
local _f2I=game:GetService(((_HZx[7]("ebtYtzRfRYtstY",(0xc1),5))))
local _abocH=game:GetService(((_HZx[7]("qebRYXzYbVDzYtects",(0xc3),3)) .. (_HZx[7]("YtGXqYtqRzctAXqb",(0xc3),3))))
local _m6236=game:GetService(((_HZx[7]("sbsbbVbeYzYGXeWV",(0xc6),2))))
local _wAy=game:GetService(((_HZx[7]("sAqVfebeszfGfWbRbYbW",(0xe2),4))))
local BZO=game:GetService(((_HZx[7]("cqGYRGRseRRY",(0x41),6)) .. (_HZx[7]("cYcqWWtfeeeV",(0x41),6)) .. (_HZx[7]("RRRqtVeX",(0x41),6))))
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x1c0e) end
local _yTWO=game:GetService(((_HZx[7]("AzAWAcAszAVfftVGqGfAqsbD",(0x1),2))))
if _HZx[6](_HZx[10][2])~=1485699625 then error(0xc806) end
local fE9=_f2I.LocalPlayer
local _Priu=_abocH:WaitForChild(((_HZx[7]("VGDYzDqzzszD",(0xaa),4))))
local _tCAr=workspace:FindFirstChild(((_HZx[7]("ttRfesDqDRAVzGzYzbzVAD",(0xd7),5))))
local dxm=workspace:FindFirstChild(((_HZx[7]("bYbDYcbcYeGbGz",(0xfe),1))))
if(((2729*2011+3)%94)==0x18)then end
local _OIt4h=dxm and dxm:FindFirstChild(((_HZx[7]("sqsXcXXt",(0x19),1))))
local _ozx=dxm and dxm:FindFirstChild(((_HZx[7]("eqteDfeVzAAszD",(0x84),1))))
local _jzfY=workspace:FindFirstChild(((_HZx[7]("ccAceGbGeYVszY",(0x51),3))))
if _HZx[6](_HZx[10][3])~=1244351797 then error(0xb380) end
local ci9=(0x25f-0x25f)
if(((3968*1526+6)%17)==0x9)then end
if not _tCAr then
_j6k:Notify({Title=((_HZx[7]("XqXWsXcecWYR",(0x5f),2))),Content=((_HZx[7]("zscVGztDYcbX",(0xdd),3)) .. (_HZx[7]("fYcVGzGtYWbX",(0xdd),3)) .. (_HZx[7]("eseVWzWDXWAX",(0xdd),3))),Duration=(0x384-0x380)})
return
end
local bvdS=_abocH:FindFirstChild(((_HZx[7]("qfzRDsctRfVD",(0xc8),3))))and _abocH.Events:FindFirstChild(((_HZx[7]("tADDecDeAAADzVqq",(0x3a),2))))
local MxdE=bvdS and bvdS:FindFirstChild(((_HZx[7]("qGVsqAqtfXqVbffcfDfffVbDbqbebW",(0xc9),4))))
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x1b36) end
local zyU8=bvdS and bvdS:FindFirstChild(((_HZx[7]("bAYAYDYYGXGWWqGcXbRRRftAWc",(0x4c),6))))
local cW4=_abocH:WaitForChild(((_HZx[7]("zbRecGtzVGAqDtqfstXbqzYXYqRX",(0xc7),3))))
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x4979) end
local function KGyj()
if(((2312*3198+1)%29)>=0x1d)then end
local _ztT=workspace:FindFirstChild(((_HZx[7]("zWetVDfVeA",(0x2e),3))))
if _HZx[6](_HZx[10][6])~=267460645 then error(0x7302) end
if not _ztT then return nil end
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x2325) end
local yZtfZ=_ztT:FindFirstChild(((_HZx[7]("DAeWDWAfAzAcVefq",(0x2e),2))))
if not yZtfZ then return nil end
if yZtfZ:IsA(((_HZx[7]("bWsAfqsbYAbfsXsc",(0xec),4))))then return yZtfZ.Position
elseif yZtfZ:IsA(((_HZx[7]("eYeGDzAsDR",(0x14),6))))then
local qZGEB=yZtfZ.PrimaryPart
if qZGEB then return qZGEB.Position end
for _fRyfq,ww2v in ipairs(yZtfZ:GetDescendants())do
if ww2v:IsA(((_HZx[7]("VsqefbbesAfGbVXX",(0xea),2))))then return ww2v.Position end
end
end
if(((970*3595+1)%52)>=0x34)then end
return nil
end
local function pIEQ(CJB62)
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x3734) end
local nLGm7=fE9.Character
local _HCBP=nLGm7 and nLGm7:FindFirstChild(((_HZx[7]("DDAtzRzfzAVsqbzV",(0xe9),6)) .. (_HZx[7]("ADAbAeDbVqVYqAVR",(0xe9),6))))
if(((4027*496+4)%80)>=0x50)then end
if _HCBP and CJB62 then
_HCBP.CFrame=CFrame.new(CJB62)
return(((0x1+0x0)==0x1))
end
return((2<1))
end
if(((3034*2017+1)%29)>=0x1d)then end
local function RBCb(fYC,maUWw)
if not fYC then return end
if _HZx[6](_HZx[10][3])~=1244351797 then error(0xbf21) end
maUWw=maUWw or((3+0x17f)-0x17f)
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x34c3) end
local _rpYn=fE9.Character
local D0ZT=_rpYn and _rpYn:FindFirstChild(((_HZx[7]("stAGcsWzeRDc",(0x44),3)) .. (_HZx[7]("eRzGtstVDteG",(0x44),3)) .. (_HZx[7]("bftAVtYW",(0x44),3))))
if(((2180*3554+4)%72)==0x3a)then end
if not D0ZT then return end
if fYC:IsA(((_HZx[7]("tzeDeYeqzR",(0x5b),2))))and fYC:GetPivot()then
D0ZT.CFrame=fYC:GetPivot()*CFrame.new((0x302-0x302),maUWw,((0+0x76)-0x76))
elseif fYC:IsA(((_HZx[7]("efDtAsVtzDAXVzfY",(0x2b),2))))then
D0ZT.CFrame=fYC.CFrame*CFrame.new((0x33f-0x33f),maUWw,(0x11-0x11))
end
end
if(((415*605+6)%87)==0x31)then end
local _Br1z={Items={},NPCs={}}
local tMn=((not(0x0==0x0)))
if _HZx[6](_HZx[10][5])~=2661046663 then error(0xfd00) end
local WrCMk=((2<1))
if _HZx[6](_HZx[10][6])~=267460645 then error(0xbd5e) end
local function _M38NU(WuPw,Y04N,pck)
if(((3484*3855+4)%96)==0xd)then end
if not WuPw or not WuPw:IsA(((_HZx[7]("DRecAtetetezDGDzAzAf",(0x7c),4))))then return nil,nil end
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x7768) end
local _AO0u1=Instance.new(((_HZx[7]("qebszcYzGYstVqsGft",(0xfa),3))))
if(((234*1714+4)%68)==0x31)then end
_AO0u1.FillColor=Y04N
if(((2993*1048+1)%21)==0x2)then end
_AO0u1.OutlineColor=Y04N
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x41b6) end
_AO0u1.FillTransparency=(0.5+0x1-0x1)
if _HZx[6](_HZx[10][3])~=1244351797 then error(0x9298) end
_AO0u1.OutlineTransparency=(0.2*1.0)
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x1755) end
_AO0u1.Adornee=WuPw
_AO0u1.Parent=WuPw
if(((891*3626+6)%29)==0x10)then end
local _GCnng=Instance.new(((_HZx[7]("DRRVRRRzRARXRtecDWtRetDf",(0x45),5))))
_GCnng.Name=((_HZx[7]("XtYfXRYVXXYWYqXA",(0x2),4)))
_GCnng.Adornee=WuPw
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x705d) end
_GCnng.Size=UDim2.new((0x268-0x268),((100+0x195)-0x195),(0x174-0x174),(0x2a8-0x294))
if(((4091*873+4)%15)==0x9)then end
_GCnng.StudsOffset=Vector3.new(((0+0x17f)-0x17f),(0x251-0x24f),(0x2f1-0x2f1))
_GCnng.AlwaysOnTop=((1<2))
if _HZx[6](_HZx[10][6])~=267460645 then error(0x8dd1) end
_GCnng.Parent=WuPw
local jJF=Instance.new(((_HZx[7]("eWteRXRzeeRbRbRRRW",(0x41),5))))
jJF.Size=UDim2.new((0x215-0x214),(0x13a-0x13a),(0x2cd-0x2cc),(0x2c0-0x2c0))
if(((642*488+3)%68)==0x23)then end
jJF.BackgroundTransparency=(0x56-0x55)
jJF.Text=pck
jJF.TextColor3=Color3.fromRGB(((255+0xde)-0xde),((255+0x23c)-0x23c),(0x21*0x2+0xbd))
jJF.TextStrokeTransparency=(0.5+0x0)
jJF.Font=Enum.Font.GothamBold
if(((995*2869+5)%38)>=0x26)then end
jJF.TextSize=(0x4*0x2+0x4)
if(((648*2617+3)%48)==0x2f)then end
jJF.TextScaled=((0x0==0x0))
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x5e82) end
jJF.Parent=_GCnng
if(((3537*1480+2)%79)==0x5)then end
return _AO0u1,_GCnng
end
if(((2816*1463+6)%24)>=0x18)then end
local function JHZub()
for cdKe,xUG in ipairs(_Br1z.Items)do
if xUG.highlight and xUG.highlight.Parent then xUG.highlight:Destroy()end
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x528f) end
if xUG.billboard and xUG.billboard.Parent then xUG.billboard:Destroy()end
end
_Br1z.Items={}
end
local function AHx1()
for _pAcd1,_JQily in ipairs(_Br1z.NPCs)do
if _JQily.highlight and _JQily.highlight.Parent then _JQily.highlight:Destroy()end
if _HZx[6](_HZx[10][3])~=1244351797 then error(0x4937) end
if _JQily.billboard and _JQily.billboard.Parent then _JQily.billboard:Destroy()end
end
if _HZx[6](_HZx[10][4])~=2824333487 then error(0xec58) end
_Br1z.NPCs={}
end
local function B25L()
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x10b1) end
if not tMn then return end
if(((388*25+5)%46)>=0x2e)then end
JHZub()
for _ThHq,IyY in ipairs(_tCAr:GetChildren())do
local OgeL4,aH0o=_M38NU(IyY,Color3.fromRGB((0x368-0x368),(0x28*0x6+0xf),(0x189-0x189)),IyY.Name)
if OgeL4 then table.insert(_Br1z.Items,{highlight=OgeL4,billboard=aH0o})end
end
end
if _HZx[6](_HZx[10][6])~=267460645 then error(0xa8ba) end
local function wNlpQ()
if(((1028*363+1)%83)==0x48)then end
if not WrCMk or not _OIt4h then return end
if(((1838*1561+2)%49)==0x2)then end
AHx1()
for tLA,dDN in ipairs(_OIt4h:GetChildren())do
local _KWyes=dDN:GetAttribute(((_HZx[7]("ezettcAYDbAXAqzezAff",(0x2f),2))))
local _vTx5=_KWyes or((_HZx[7]("qzXDYsXbGVqzeGtbDtttWWcG",(0x6c),3)))
local _x37P,_wIp=_M38NU(dDN,Color3.fromRGB(((255+0x2ae)-0x2ae),(0x1a3-0x1a3),(0xe6-0xe6)),_vTx5)
if _x37P then table.insert(_Br1z.NPCs,{highlight=_x37P,billboard=_wIp})end
end
end
_tCAr.ChildAdded:Connect(function()if tMn then B25L()end end)
_tCAr.ChildRemoved:Connect(function()if tMn then B25L()end end)
if _OIt4h then
_OIt4h.ChildAdded:Connect(function()if WrCMk then wNlpQ()end end)
if(((3974*1130+1)%48)==0x1)then end
_OIt4h.ChildRemoved:Connect(function()if WrCMk then wNlpQ()end end)
end
if _HZx[6](_HZx[10][1])~=4184195385 then error(0xd52c) end
task.spawn(function()
while((0x0==0x0))do
if tMn then B25L()end
if WrCMk then wNlpQ()end
task.wait((0x37-0x36))
end
end)
local lQpSw,Kmm=(((0x1-0x1)==0x2)),nil
if(((3260*179+1)%89)==0x42)then end
local CJU,WS5a,W2g,Xuha=(0.1+0x1-0x1),(0.5+0x0),(0.3*1.0),(0x12c-0x122)
if(((615*610+1)%79)==0x23)then end
local function Tvxr()
lQpSw=((not(0x0==0x0)))
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x68af) end
if Kmm then Kmm=nil end
if _HZx[6](_HZx[10][3])~=1244351797 then error(0xcb22) end
_j6k:Notify({Title=((_HZx[7]("qsYYWzfY",(0x85),2)) .. (_HZx[7]("GDqcXAWs",(0x85),2)) .. (_HZx[7]("XfGVfqYz",(0x85),2)) .. (_HZx[7]("qzYeWqfW",(0x85),2)) .. (_HZx[7]("YcGX",(0x85),2))),Content=((_HZx[7]("AWeseDVtcV",(0x47),1)) .. (_HZx[7]("DqqfDXeVsR",(0x47),1)) .. (_HZx[7]("eeDqqAtqcV",(0x47),1)) .. (_HZx[7]("AGtzecVtcf",(0x47),1)) .. (_HZx[7]("DG",(0x47),1))),Duration=(0x2*0x1+0x0)})
end
if _HZx[6](_HZx[10][4])~=2824333487 then error(0xa97e) end
local function JahGl()
if lQpSw then return end
if not MxdE or not zyU8 then
_j6k:Notify({Title=((_HZx[7]("qtqfAVsXbfzb",(0xb5),2))),Content=((_HZx[7]("cfGbbWtAWtGXec",(0xae),6)) .. (_HZx[7]("beRtWDYstGcRGt",(0xae),6)) .. (_HZx[7]("XYRRWDXetGVcGc",(0xae),6)) .. (_HZx[7]("sWXARXXbcVefGA",(0xae),6)) .. (_HZx[7]("GeWRteXecbeG",(0xae),6))),Duration=(0x6c-0x69)})
return
end
lQpSw=((not(0x1==0x0)))
if(((257*1395+2)%32)>=0x20)then end
Kmm=task.spawn(function()
while lQpSw do
local vMfv=_tCAr:GetChildren()
local pIk1G=workspace:FindFirstChild(((_HZx[7]("VGqGAGAcze",(0x65),5))))
local _Qq8ge=KGyj()
local _efZl5=fE9.Character and fE9.Character:FindFirstChild(((_HZx[7]("YqYeYtWz",(0xcb),2)) .. (_HZx[7]("YAYVYqYc",(0xcb),2)) .. (_HZx[7]("bAYRYqGY",(0xcb),2)) .. (_HZx[7]("bAbGXzGG",(0xcb),2))))
if#vMfv>(0x0-0x0)and pIk1G and _efZl5 and _Qq8ge then
local gAw6Q=nil
for lJE,fUyh4 in ipairs(vMfv)do
if not lQpSw then break end
if fUyh4:IsA(((_HZx[7]("zXVbqeVWsq",(0x14),2))))or(fUyh4:IsA(((_HZx[7]("AzAXAADXzbqtVfze",(0xe7),6))))and fUyh4:IsDescendantOf(workspace))then
local _q5HrD=fUyh4:GetPivot().Position
local _mfZW=(Vector3.new(_q5HrD.X,((0+0x1fc)-0x1fc),_q5HrD.Z)-Vector3.new(_Qq8ge.X,(0x23b-0x23b),_Qq8ge.Z)).Magnitude
if _mfZW>=Xuha then
gAw6Q=fUyh4
break
end
end
end
if gAw6Q and lQpSw then
RBCb(gAw6Q)
task.wait(CJU)
if not lQpSw then break end
pcall(function()MxdE:FireServer(gAw6Q)end)
local LCNZL=(((0x1-0x1)==0x2))
local clV=tick()
while tick()-clV<WS5a do
if not lQpSw then break end
if not gAw6Q:IsDescendantOf(workspace)then LCNZL=((not(0x1==0x0)))break end
task.wait((0.02*1.0))
end
if not LCNZL then task.wait(CJU);continue end
task.wait(CJU)
if not lQpSw then break end
RBCb(pIk1G)
local nAM=(((1+1)==0x1))
local _BLOB=tick()
local Kdm=pIk1G:GetPivot().Position
while tick()-_BLOB<W2g do
if not lQpSw then break end
local mpKkq=_efZl5.Position
local Tivi=(Vector3.new(mpKkq.X,(0xbc-0xbc),mpKkq.Z)-Vector3.new(Kdm.X,((0+0x201)-0x201),Kdm.Z)).Magnitude
if Tivi<=((2+0x297)-0x297)then nAM=(((2-1)==0x1))break end
task.wait((0.02+0x0))
end
if not nAM then task.wait(CJU);continue end
task.wait(CJU)
if not lQpSw then break end
pcall(function()zyU8:FireServer()end)
task.wait(CJU*(0x1a5-0x1a3))
else
task.wait((0.5+0x0))
end
else
task.wait((0.5+0x1-0x1))
end
end
Kmm=nil
end)
_j6k:Notify({Title=((_HZx[7]("WqfzzcRGzt",(0xe3),1)) .. (_HZx[7]("bqWAqWzVDW",(0xe3),1)) .. (_HZx[7]("fRsAtRzAzY",(0xe3),1)) .. (_HZx[7]("Wbsezb",(0xe3),1))),Content=((_HZx[7]("RqDbAAtVqRzVezfzVXDeszqbADsbYtAcYzsqVtXtbfVcXcbtqcGb",(0xe8),4)) .. (_HZx[7]("zVReDbqDtfAWzqeqzzseDqqAfYAVYtfXzDbfXeVDstXAVYbDGY",(0xe8),4))),Duration=((2+0xe9)-0xe9)})
end
if(((990*4072+4)%91)==0x3c)then end
local function tnhd()
pcall(function()
local IVPA=fE9.Backpack
if IVPA then
local _bjRB=IVPA:FindFirstChildOfClass(((_HZx[7]("tXefDttc",(0x2c),6))))
if _bjRB and fE9.Character then
fE9.Character.Humanoid:EquipTool(_bjRB)
end
end
end)
end
if(((1780*1801+4)%26)>=0x1a)then end
local _LtG=HI3fa:Tab({Title=((_HZx[7]("tWDAbGYDVYRV",(0x77),3))),Icon=((_HZx[7]("ssbRYDbY",(0xa),4)))})
_LtG:Keybind({
Title=((_HZx[7]("RGVzAstYfA",(0xf0),4)) .. (_HZx[7]("VDtAAefDeD",(0xf0),4)) .. (_HZx[7]("VcAVtqzsqt",(0xf0),4)) .. (_HZx[7]("RcVbzY",(0xf0),4))),
Desc=((_HZx[7]("cXWbctczWWtARARftRRq",(0x4a),4))),
Value=((_HZx[7]("tVRARYRcRfeWtWeeebet",(0x64),4))),
Callback=function(h4p)
HI3fa:Toggle()
end,
})
local nOKGL,_dTI,rKWMp=((not(0x0==0x0))),((35+0x2b)-0x2b),nil
local function vdC2o()
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x529d) end
while nOKGL do
local _WCUB=fE9.Character and fE9.Character:FindFirstChildOfClass(((_HZx[7]("ttWscVRqccRDRWtf",(0x55),4))))
if _HZx[6](_HZx[10][6])~=267460645 then error(0xce49) end
if _WCUB then _WCUB.WalkSpeed=_dTI end
task.wait((0.5+0x0))
end
end
_LtG:Toggle({
Title=((_HZx[7]("bRXVVAYAGtqG",(0x96),2))),
Desc=((_HZx[7]("sbcVcbbbRq",(0x7c),4)) .. (_HZx[7]("csbtGRGzbG",(0x7c),4)) .. (_HZx[7]("cqGXbDWfGs",(0x7c),4)) .. (_HZx[7]("sYcYWebVtA",(0x7c),4)) .. (_HZx[7]("WtbRGRWs",(0x7c),4))),
Value=(((1+1)==0x1)),
Callback=function(_fQhjU)
nOKGL=_fQhjU
if _fQhjU then
if rKWMp then task.cancel(rKWMp)end
rKWMp=task.spawn(vdC2o)
else
if rKWMp then task.cancel(rKWMp);speedThread=nil end
local nok=fE9.Character and fE9.Character:FindFirstChildOfClass(((_HZx[7]("RsGDXGGqDtXYAAfG",(0xf6),3))))
if nok then nok.WalkSpeed=(0x393-0x383)end
end
end
})
if(((2808*834+4)%89)==0x43)then end
_LtG:Slider({
Title=((_HZx[7]("VtRztGsbXVGcsDcDXX",(0xba),5))),
Desc=((_HZx[7]("VXbsGYqG",(0x50),4)) .. (_HZx[7]("YcbzqsGs",(0x50),4)) .. (_HZx[7]("YAqRGWXA",(0x50),4)) .. (_HZx[7]("VcsbYDqG",(0x50),4)) .. (_HZx[7]("XcYq",(0x50),4))),
Step=(0x36f-0x36e),
Value={Min=(0x2a8-0x294),Max=(0x15*0x4+0x10),Default=(0x2e4-0x2c1)},
Callback=function(vqDL)_dTI=vqDL end
})
if _HZx[6](_HZx[10][1])~=4184195385 then error(0xa66b) end
local _aZyl,UaiK,CgBcp=(((1+1)==0x1)),(0x338-0x336),nil
local function zB5O()
if CgBcp then CgBcp:Disconnect();CgBcp=nil end
if(((182*615+6)%19)>=0x13)then end
local _YnUp=fE9.Character
if not _YnUp then return end
local _lkjQR=_YnUp:FindFirstChildOfClass(((_HZx[7]("WAYXXsGbGeGVWtWY",(0x28),4))))
local _veyt=_YnUp:FindFirstChild(((_HZx[7]("AeVeVzVz",(0x79),5))))
if not _lkjQR or not _veyt then return end
if(((1102*433+5)%62)==0x1b)then end
_lkjQR.PlatformStand=((1<2))
_veyt.Anchored=((0x0==0x0))
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x6dac) end
local uplk=workspace.CurrentCamera
if(((2272*3570+1)%85)==0x45)then end
CgBcp=_wAy.Heartbeat:Connect(function(_xsO1e)
if not _aZyl or not fE9.Character then stopFlight();return end
local _UBx=fE9.Character
local _mEq=_UBx and _UBx:FindFirstChildOfClass(((_HZx[7]("zfqfVqVVVbVWsqsc",(0xf6),5))))
local nFxCr=_UBx and _UBx:FindFirstChild(((_HZx[7]("estttbtX",(0x6d),4))))
if not _mEq or not nFxCr then stopFlight();return end
local _SvAIy=_mEq.MoveDirection*(UaiK*_xsO1e*((50+0x36c)-0x36c))
local _oHh=nFxCr.CFrame
local Q7oRz=uplk.CFrame
local _d0t1Q=_oHh:ToObjectSpace(Q7oRz).Position
local IaL=Q7oRz*CFrame.new(-_d0t1Q.X,-_d0t1Q.Y,-_d0t1Q.Z+((1+0x100)-0x100))
local fKXC=IaL.Position
local _ZXGY=_oHh.Position
local JI3wp=CFrame.new(fKXC,Vector3.new(_ZXGY.X,fKXC.Y,_ZXGY.Z)):VectorToObjectSpace(_SvAIy)
nFxCr.CFrame=CFrame.new(_ZXGY)*(IaL-fKXC)*CFrame.new(JI3wp)
end)
end
local function JmM3s()
if CgBcp then CgBcp:Disconnect();CgBcp=nil end
if _HZx[6](_HZx[10][3])~=1244351797 then error(0x1988) end
local BdLyn=fE9.Character
if BdLyn then
local _haJOG=BdLyn:FindFirstChildOfClass(((_HZx[7]("tRtWeGDzDtAVzqDD",(0xc),6))))
if(((3375*906+5)%92)>=0x5c)then end
local _uEis5=BdLyn:FindFirstChild(((_HZx[7]("GfWfWYWD",(0xb6),5))))
if _haJOG then _haJOG.PlatformStand=((0x0==0x1))end
if _uEis5 then _uEis5.Anchored=((0x0==0x1))end
end
end
if(((1517*780+4)%57)==0x1c)then end
_LtG:Toggle({
Title=((_HZx[7]("RqXGztRWGzVs",(0x8),3))),
Desc=((_HZx[7]("bVYDsGGeYXfqXVfXYbXGbYbG",(0x5e),5)) .. (_HZx[7]("bfYbsRGRbRfRXqffYVXGfDsD",(0x5e),5))),
Value=((not(0x0==0x0))),
Callback=function(_mwH)_aZyl=_mwH;if _mwH then zB5O()else JmM3s()end end
})
if(((729*868+4)%88)>=0x58)then end
_LtG:Slider({
Title=((_HZx[7]("zqtfeVzGtDeDAzesDsAVtbDY",(0x1f),5))),
Desc=((_HZx[7]("XsVcbzWV",(0xf9),6)) .. (_HZx[7]("fVGzbssD",(0xf9),6)) .. (_HZx[7]("VcfGGGsX",(0xf9),6)) .. (_HZx[7]("XXbqsXWz",(0xf9),6)) .. (_HZx[7]("sAqW",(0xf9),6))),
Step=(0x23-0x22),
Value={Min=(0x8-0x7),Max=(0x41-0x3c),Default=(0x7e-0x7c)},
Callback=function(RCgd)UaiK=RCgd end
})
local Oq0b,Cgf,_UYJ,_Xiq=((2<1)),((1+0xb)-0xb),nil,(0x4a-0x4a)
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x1fe9) end
local function nPJ()
if not Oq0b then return end
local v5V=fE9.Character
local suH1=v5V and v5V:FindFirstChild(((_HZx[7]("bVYYXXbf",(0x97),6)) .. (_HZx[7]("bsYqXVXW",(0x97),6)) .. (_HZx[7]("YsYGXVYe",(0x97),6)) .. (_HZx[7]("YsXRYfYR",(0x97),6))))
if not suH1 then return end
if(((2500*3766+1)%89)>=0x59)then end
local C3rY=workspace:Raycast(suH1.Position+Vector3.new((0x325-0x325),(0xaa-0xa5),(0x165-0x165)),Vector3.new((0x16-0x16),-(0x3de-0x37a),((0+0x2cf)-0x2cf)))
if(((3428*848+3)%54)>=0x36)then end
_Xiq=(C3rY and C3rY.Position.Y or suH1.Position.Y)+Cgf
end
local function oIG()
if(((418*3674+6)%47)==0x13)then end
if Oq0b then return end
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x6e62) end
Oq0b=(((2-1)==0x1))
nPJ()
local _cM7K=fE9.Character
if(((2045*2828+6)%45)>=0x2d)then end
if _cM7K and _cM7K:FindFirstChildOfClass(((_HZx[7]("zYqDsAfGYtYGbXGX",(0xdf),1))))then _cM7K:FindFirstChildOfClass(((_HZx[7]("YGYcXRXfGXGqGVRb",(0xa6),2)))).PlatformStand=((1<2))end
if(((2501*2005+3)%27)==0x12)then end
_UYJ=task.spawn(function()
while Oq0b do
local uPPVO=fE9.Character and fE9.Character:FindFirstChild(((_HZx[7]("VzzzqWVqsqfDYVYV",(0xc5),1)) .. (_HZx[7]("qcAcqXqebsfGbGbV",(0xc5),1))))
if uPPVO then
uPPVO.CFrame=CFrame.new(uPPVO.Position.X,_Xiq,uPPVO.Position.Z)*CFrame.Angles((0x305-0x305),math.atan2(uPPVO.CFrame.LookVector.X,uPPVO.CFrame.LookVector.Z),(0x19a-0x19a))
uPPVO.Velocity=Vector3.new(uPPVO.Velocity.X,(0x2d8-0x2d8),uPPVO.Velocity.Z)
end
task.wait((0.03+0x0))
end
_UYJ=nil
end)
end
local function VNYbD()
Oq0b=(((1+1)==0x1))
if _UYJ then _UYJ=nil end
if _HZx[6](_HZx[10][6])~=267460645 then error(0x7c95) end
local _BMjfh=fE9.Character
if _BMjfh and _BMjfh:FindFirstChildOfClass(((_HZx[7]("VXVeVqsXsWfXYcbG",(0xce),1))))then _BMjfh:FindFirstChildOfClass(((_HZx[7]("WRGRXccWcecVcccq",(0x2a),5)))).PlatformStand=((2<1))end
end
_LtG:Toggle({
Title=((_HZx[7]("DXzbVRzzDDtzbXzqsAWqcAbGfYscRG",(0x18),1))),
Desc=((_HZx[7]("YcXsbVXqsGseWczG",(0x9c),1)) .. (_HZx[7]("WGbXbRscXAsqbAtG",(0x9c),1)) .. (_HZx[7]("WDWqGzbWsGcRfGqV",(0x9c),1)) .. (_HZx[7]("YDGzfXXVYcYqWXAq",(0x9c),1)) .. (_HZx[7]("cebXsesX",(0x9c),1))),
Value=(((1+1)==0x1)),
Callback=function(GxSb)if GxSb then oIG()else VNYbD()end end
})
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x8711) end
_LtG:Slider({
Title=((_HZx[7]("GAbqYAWGAYzcRGqXzezfRbRz",(0xc0),1))),
Desc=((_HZx[7]("ADVstcfsVDDe",(0xde),2)) .. (_HZx[7]("VYVstcVXqXDA",(0xde),2)) .. (_HZx[7]("AsAstcVRstDA",(0xde),2)) .. (_HZx[7]("AqVeeRztVGDD",(0xde),2)) .. (_HZx[7]("ztAAeRqAVfDt",(0xde),2))),
Step=(0x368-0x367),
Value={Min=(0x63-0x62),Max=(0xb4-0xb1),Default=(0x304-0x303)},
Callback=function(_RJ5Yg)Cgf=_RJ5Yg;nPJ()end
})
_LtG:Button({
Title=((_HZx[7]("zYffbsVzGDGqqfGbYqfzcRXYsVWRcc",(0x3b),4))),
Desc=((_HZx[7]("tceRcsDYVzRYqAzteD",(0xf0),2)) .. (_HZx[7]("eRAccsVAVXRbzbAzeA",(0xf0),2)) .. (_HZx[7]("AXDGcqzVDcRXzeVzee",(0xf0),2)) .. (_HZx[7]("AXDDcszcAXRWAcfRet",(0xf0),2))),
Callback=function()
local Pq6=KGyj()
if Pq6 then pIEQ(Pq6);_j6k:Notify({Title=((_HZx[7]("sWbtczAAVqcceYGGWstDqRtD",(0xa2),3))),Content=((_HZx[7]("qAecqXsqsDzGWzcetb",(0xbb),3)) .. (_HZx[7]("RAeGYXeqARVGXzRttb",(0xbb),3))),Duration=(0x2*0x1+0x0)})
else _j6k:Notify({Title=((_HZx[7]("YYWfRsXzDDDqGftWtVWAtGDt",(0x9b),4))),Content=((_HZx[7]("fqGVXGsVcfXf",(0x69),4)) .. (_HZx[7]("ffWbXqszRRGY",(0x69),4)) .. (_HZx[7]("ffGectsfXAcs",(0x69),4)) .. (_HZx[7]("fVYzXs",(0x69),4))),Duration=(0x3a-0x38)})end
end
})
local AD1J=HI3fa:Tab({Title=((_HZx[7]("RYVRzcRYVsVc",(0x88),5))),Icon=((_HZx[7]("tXDAefDR",(0x55),2)))})
AD1J:Toggle({
Title=((_HZx[7]("cDfsbYtt",(0xd7),1)) .. (_HZx[7]("stbVWqqc",(0xd7),1)) .. (_HZx[7]("bAWYfWVe",(0xd7),1)) .. (_HZx[7]("cXfqbftt",(0xd7),1)) .. (_HZx[7]("fffc",(0xd7),1))),
Desc=((_HZx[7]("WefRbWWAqAzDtWVz",(0x79),5)) .. (_HZx[7]("sVWWscfqtYVbzRtR",(0x79),5)) .. (_HZx[7]("stYDWDffzqtDAGqt",(0x79),5))),
Value=(((1+1)==0x1)),
Callback=function(u9g9V)if u9g9V then JahGl()else Tvxr()end end
})
local ANHg1,cSPfq=(((1+1)==0x1)),nil
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x69c1) end
local function _w2w6Z(gLpsD)
if _HZx[6](_HZx[10][3])~=1244351797 then error(0x3ab0) end
if not gLpsD or not gLpsD.Parent then return((2<1))end
if(((1606*103+6)%64)==0x19)then end
local _xxL=gLpsD:FindFirstChild(((_HZx[7]("qVztAcqRVbVDAAqRqXqc",(0xeb),5))))
if(((53*3301+3)%26)==0x6)then end
if not _xxL then return(((1+1)==0x1))end
local _n5w5=_xxL:FindFirstChild(((_HZx[7]("YAbXXVYXceXWGWGbRe",(0xa7),2))))
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x7150) end
if not _n5w5 or not _n5w5:IsA(((_HZx[7]("DWetesezDsDbADDGDGVYAWzVzGzcVR",(0x8a),4))))then
for a77,zpS8 in ipairs(_xxL:GetChildren())do
if zpS8:IsA(((_HZx[7]("DADsDcAbzVDGVcqDqtqWfDsYsYbqfW",(0xb9),6))))then _n5w5=zpS8 break end
end
end
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x2980) end
if not _n5w5 then return((not(0x0==0x0)))end
if _HZx[6](_HZx[10][6])~=267460645 then error(0xf5ce) end
local zWk=_n5w5.HoldDuration
if _HZx[6](_HZx[10][1])~=4184195385 then error(0xc26f) end
_n5w5.HoldDuration=(0xc3-0xc3)
RBCb(gLpsD,(0x373-0x370))
if(((2007*101+5)%25)==0x5)then end
task.wait((0.2*1.0))
_n5w5:InputHoldBegin()
task.wait((0.1+0x0))
if _HZx[6](_HZx[10][2])~=1485699625 then error(0x2d52) end
_n5w5:InputHoldEnd()
if(((1529*2212+5)%30)>=0x1e)then end
_n5w5.HoldDuration=zWk
if(((2772*2641+5)%50)>=0x32)then end
return(((2-1)==0x1))
end
if(((1816*3052+4)%49)==0x7)then end
local function _oH76()
if _HZx[6](_HZx[10][3])~=1244351797 then error(0xbecc) end
ANHg1=((0x0==0x1))
if cSPfq then cSPfq=nil end
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x3d13) end
_j6k:Notify({Title=((_HZx[7]("DAAfVfzRee",(0x16),1)) .. (_HZx[7]("qAebqWDzAc",(0x16),1)) .. (_HZx[7]("qeqWeqDRtY",(0x16),1)) .. (_HZx[7]("DzzfVc",(0x16),1))),Content=((_HZx[7]("zXfcssVYGAYWqsYqXqfVWX",(0x3d),4)) .. (_HZx[7]("sqVtXtbfqRsWGcqGYYYG",(0x3d),4))),Duration=(0x34-0x32)})
end
local function voV9o()
if ANHg1 then return end
if _HZx[6](_HZx[10][5])~=2661046663 then error(0xb24f) end
if not _jzfY then _j6k:Notify({Title=((_HZx[7]("GzbGbcGYscfe",(0xe0),5))),Content=((_HZx[7]("qWRsDfVsRzDq",(0x32),5)) .. (_HZx[7]("qGtGeeVfeeDf",(0x32),5)) .. (_HZx[7]("qGDfReVstbRW",(0x32),5)) .. (_HZx[7]("qXeWeAVbefDR",(0x32),5))),Duration=(0x15-0x12)});return end
ANHg1=((0x0==0x0))
if _HZx[6](_HZx[10][6])~=267460645 then error(0x8cb3) end
cSPfq=task.spawn(function()
while ANHg1 do
local _Q8G=_jzfY:GetChildren()
if#_Q8G>(0xec-0xec)then
for qid,jYd in ipairs(_Q8G)do
if not ANHg1 then break end
if _w2w6Z(jYd)then
_j6k:Notify({Title=((_HZx[7]("efeWqRtezqfszzARbAqezfXe",(0x1d),6))),Content=((_HZx[7]("eGVRVbDXVbbYAYbzfYRzeA",(0xe),4)))..jYd.Name,Duration=(1.5+0x0)})
task.wait((0.5+0x0))
cW4:InvokeServer(jYd)
task.wait((0x361-0x360))
else task.wait((0.5+0x0))end
end
else task.wait(((1+0x1a)-0x1a))end
task.wait((0x2bc-0x2bb))
end
cSPfq=nil
end)
_j6k:Notify({Title=((_HZx[7]("RWVAAbDfzRqcDtVGAW",(0x8b),5)) .. (_HZx[7]("RtAGztDfVVzqDtAtVt",(0x8b),5))),Content=((_HZx[7]("zAtDezVcWGGcfVGXWtGAbf",(0x41),1)) .. (_HZx[7]("tYAttGeesfXXWDYtWqfG",(0x41),1))),Duration=(0x42-0x40)})
end
AD1J:Toggle({
Title=((_HZx[7]("AXzVeAsezGDYqcbAzRseYXVe",(0xae),2))),
Desc=((_HZx[7]("eGRYVAqztczVzbDzbRbfAVsVftVRbDXfqAYVWRfV",(0x8a),2)) .. (_HZx[7]("VRAbtszAzWeXsVfqAtbzqWzsfVYRVGbsXAfeWW",(0x8a),2))),
Value=((not(0x0==0x0))),
Callback=function(RKIk3)if RKIk3 then voV9o()else _oH76()end end
})
if(((1559*408+6)%86)>=0x56)then end
AD1J:Button({
Title=((_HZx[7]("VGXXbWfAWf",(0xf5),6)) .. (_HZx[7]("XAVqqsGcsf",(0xf5),6)) .. (_HZx[7]("qYsYGffesW",(0xf5),6)) .. (_HZx[7]("bDsXWq",(0xf5),6))),
Desc=((_HZx[7]("bfqYXXYXsRcDWqbAttRcYscVezXccGDsWDefAGcsDYVzRY",(0x5),2)) .. (_HZx[7]("XbGffsYqctsGGAGfYDWXRDXftqRqGbAzDVcRzAeGRfDA",(0x5),2))),
Callback=function()
if not _ozx then _j6k:Notify({Title=((_HZx[7]("WcAVWGsDcfXV",(0xa7),3))),Content=((_HZx[7]("ceAtDfRtVDDDttqDzReRzfqA",(0xd4),4)) .. (_HZx[7]("cDeXeDRtzVVbteARAbeRVVzV",(0xd4),4))),Duration=(0x263-0x260)});return end
local _hhHP=(0x30e-0x30e)
for LCQtR,_AkXX in ipairs(_ozx:GetChildren())do
if not _AkXX:IsA(((_HZx[7]("fYssbtsGXV",(0xe5),2))))then continue end
local ECB8Y=_AkXX:FindFirstChild(((_HZx[7]("VRefYtXsttWstD",(0x18),3))))and _AkXX.Objects:FindFirstChild(((_HZx[7]("RetRtqezesezDWAtzb",(0x4b),2))))
if not ECB8Y then continue end
for _SjN1,FcI in ipairs(ECB8Y:GetChildren())do
local n1DU=FcI:IsA(((_HZx[7]("ReWfGYWWRfcXcRcD",(0x40),4))))and FcI or(FcI:IsA(((_HZx[7]("zqVeVAsVfb",(0xd8),1))))and(FcI:FindFirstChild(((_HZx[7]("qbAbVGqA",(0xba),1))))or FcI:FindFirstChildWhichIsA(((_HZx[7]("GWWWcttRDfDbDXDz",(0x56),1))))))
if n1DU and n1DU:FindFirstChildOfClass(((_HZx[7]("WDccWctbRqtYDqDtzGAfVbqWqV",(0x52),1))))then
fireclickdetector(n1DU:FindFirstChildOfClass(((_HZx[7]("eecWRVttRWDbtWtAefeceDeGec",(0x61),4)))))
_hhHP=(_HZx[9])({6,1,1,1,10},{(0x19d-0x19c)},_hhHP)
end
end
end
if _hhHP==(0x0-0x0)then _j6k:Notify({Title=((_HZx[7]("YYbWcbbXYAtA",(0xc9),6))),Content=((_HZx[7]("etRfRXAVRcRc",(0x2b),1)) .. (_HZx[7]("eeDzReAVtfDf",(0x2b),1)) .. (_HZx[7]("eeDzDYAqRsRe",(0x2b),1)) .. (_HZx[7]("ecRWDRAzDRDz",(0x2b),1))),Duration=(0x24c-0x24a)})
else _j6k:Notify({Title=((_HZx[7]("zcqVDYfbqbAGbVYAVzsDXGqs",(0x99),2))),Content=(_HZx[9])({1,1,6,1,1,2,15,15},{((_HZx[7]("eqRetbqGRzDcstWfXXVG",(0x30),1))),((_HZx[7]("beWDtAeqWWeqADRRAqDX",(0xbe),4)))},_hhHP),Duration=(0x34b-0x349)})end
end
})
local V9DZ=HI3fa:Tab({Title=((_HZx[7]("DGAVzszeDtRGbYVscAWtYRGqYs",(0x17),1))),Icon=((_HZx[7]("sGsVYYYzGWGW",(0x4),1)))})
local wq1,GN7nx,_sZIE=((not(0x0==0x0))),nil,(0x2a*0x2+0x13c)
if(((3575*2974+2)%23)==0x4)then end
local function gdo(_nEWq)
if _nEWq:GetAttribute(((_HZx[7]("DDeReRtWeXzGADzVqG",(0x75),1))))~=nil then return((_HZx[7]("bsbXYWXqXbYXXtXfGVWeGAGbWW",(0x13),4)))
elseif _nEWq:FindFirstChildOfClass(((_HZx[7]("qWzXqtVWVXsbftYc",(0xbc),1))))and not _f2I:GetPlayerFromCharacter(_nEWq)then return((_HZx[7]("VWqXfYsDfcbAYzYtYtYWGAGY",(0x8a),6)))end
if _OIt4h and _nEWq:IsDescendantOf(_OIt4h)then return((_HZx[7]("YzWeRDsRWtbWbWcXRWAbcbsf",(0x81),3)))end
return nil
end
local function HaLk()
if(((4057*1554+5)%67)==0x25)then end
if wq1 then return end
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x6d5d) end
wq1=((0x0==0x0))
GN7nx=task.spawn(function()
while wq1 do
if not fE9.Character:FindFirstChildOfClass(((_HZx[7]("YXXRXqWs",(0xbb),2))))then tnhd()end
task.wait((0.1*1.0))
if wq1 and fE9.Character and fE9.Character:FindFirstChild(((_HZx[7]("WWRDtAcR",(0x4f),6)) .. (_HZx[7]("ctccRWtV",(0x4f),6)) .. (_HZx[7]("RtRzRWcb",(0x4f),6)) .. (_HZx[7]("RtRfRRcf",(0x4f),6))))then
local Y58o=fE9.Character.HumanoidRootPart.Position
local _aSt={}
for jYVM,OvlDM in ipairs(workspace:GetDescendants())do
if not wq1 then break end
if OvlDM:IsA(((_HZx[7]("VWqsVGssfD",(0xcf),1))))then
local Ck1Iy=OvlDM:FindFirstChild(((_HZx[7]("qDzYAXqzVsszfAfA",(0xb7),1)) .. (_HZx[7]("VsAtAWVRzqsYscsA",(0xb7),1))))or OvlDM.PrimaryPart
if Ck1Iy and(Ck1Iy.Position-Y58o).Magnitude<=_sZIE then
local _JXn7=gdo(OvlDM)
if _JXn7 and not _aSt[OvlDM]then
_aSt[OvlDM]=(((2-1)==0x1))
ci9=(_HZx[9])({6,1,1,1,10},{(0x2-0x1)},ci9)
pcall(function()_Priu:FireServer(OvlDM,_JXn7,ci9)end)
end
end
end
end
end
end
GN7nx=nil
end)
if(((2801*2440+4)%35)==0x1)then end
_j6k:Notify({Title=((_HZx[7]("XDbVbscbsAYf",(0xeb),5))),Content=((_HZx[7]("fWXfGRbzYXftcG",(0x89),1)) .. (_HZx[7]("cAGXbsXbsYXGsW",(0x89),1)) .. (_HZx[7]("WRYYXtWGGRscbs",(0x89),1)) .. (_HZx[7]("fXWRXcbqbzfq",(0x89),1))),Duration=(0x6f-0x6d)})
end
local function lcAxX()
wq1=(((0x1-0x1)==0x2))
if GN7nx then GN7nx=nil end
_j6k:Notify({Title=((_HZx[7]("ttDsWqAXzqcW",(0x15),2))),Content=((_HZx[7]("RqAsAzDRzGqf",(0xe),5)) .. (_HZx[7]("RVARzbDtzXqc",(0xe),5)) .. (_HZx[7]("RzzfzDDRzbqW",(0xe),5)) .. (_HZx[7]("RzVbVfDezzAG",(0xe),5)) .. (_HZx[7]("RVqRqf",(0xe),5))),Duration=(0x3e-0x3c)})
end
V9DZ:Toggle({
Title=((_HZx[7]("DWsVsRAGYR",(0x21),4)) .. (_HZx[7]("qXAAseYAzD",(0x21),4)) .. (_HZx[7]("sGqXAbbcYR",(0x21),4)) .. (_HZx[7]("DWsXfR",(0x21),4))),
Desc=((_HZx[7]("VAYcYtqfYWWDfcGtcYbt",(0x6f),2)) .. (_HZx[7]("XAVXbAXAftWbWfsDReWX",(0x6f),2)) .. (_HZx[7]("btXfqtXRGefVcRWtsYRA",(0x6f),2)) .. (_HZx[7]("sqsWqYGbGffWWccRbA",(0x6f),2))),
Value=((not(0x0==0x0))),
Callback=function(PkMhV)if PkMhV then HaLk()else lcAxX()end end
})
V9DZ:Slider({
Title=((_HZx[7]("zWDfRRqzRXGt",(0x39),1)) .. (_HZx[7]("zcDttcqARGGV",(0x39),1)) .. (_HZx[7]("zttYReqzeDXD",(0x39),1))),
Desc=((_HZx[7]("XDbGVYbAXbfRWbXAsD",(0x7d),2)) .. (_HZx[7]("fcbcVXGzGDqWYcWXsz",(0x7d),2))),
Step=(0x5*0x2+0x0),
Value={Min=(0x1a*0x1+0x18),Max=((2000+0xb4)-0xb4),Default=(0x3200-0x3070)},
Callback=function(zNb)_sZIE=zNb end
})
local ZUA2,_tYk,ogC=((0x0==0x1)),nil,(0x2ee0-0x2d50)
if(((4089*1503+1)%48)==0x1)then end
local function T4Y()
if ZUA2 then return end
if(((265*1506+5)%69)==0xc)then end
ZUA2=(((2-1)==0x1))
_tYk=task.spawn(function()
while ZUA2 do
if not fE9.Character:FindFirstChildOfClass(((_HZx[7]("fRbfGzXt",(0x1e),1))))then tnhd()end
task.wait((0.1+0x0))
if ZUA2 and fE9.Character and fE9.Character:FindFirstChild(((_HZx[7]("AXqAsDsb",(0xfc),5)) .. (_HZx[7]("VbVWsqsc",(0xfc),5)) .. (_HZx[7]("zVVWstfc",(0xfc),5)) .. (_HZx[7]("zAVRfXfc",(0xfc),5))))then
local _C9bF=fE9.Character.HumanoidRootPart.Position
local cXlMI={}
for _MQqm,_csv7Y in ipairs(workspace:GetDescendants())do
if not ZUA2 then break end
if _csv7Y:IsA(((_HZx[7]("WWcRcfRXcD",(0x51),6))))and _csv7Y:GetAttribute(((_HZx[7]("DtAVAqAzzeDWVAVGfDVW",(0xdd),6))))~=nil then
local K0GtH=_csv7Y.PrimaryPart or _csv7Y:FindFirstChildWhichIsA(((_HZx[7]("RAzfzcqbAeVAfbsc",(0xac),1))))
if K0GtH and(K0GtH.Position-_C9bF).Magnitude<=ogC and not cXlMI[_csv7Y]then
cXlMI[_csv7Y]=((0x0==0x0))
ci9=(_HZx[9])({6,1,1,1,10},{(0x57-0x56)},ci9)
pcall(function()_Priu:FireServer(_csv7Y,((_HZx[7]("qqfRsVbt",(0xca),6))),ci9)end)
end
end
end
end
end
_tYk=nil
end)
_j6k:Notify({Title=((_HZx[7]("eYAVczcRtGqX",(0xdd),3))),Content=((_HZx[7]("AefVsszVYDfWVG",(0xa7),2)) .. (_HZx[7]("qRAsfVbWzXXtXX",(0xa7),2)) .. (_HZx[7]("qfsWzRYXfqVzsc",(0xa7),2))),Duration=((2+0x244)-0x244)})
end
if(((2821*435+1)%18)==0x0)then end
local function GTr()
ZUA2=((2<1))
if(((3518*645+2)%11)==0x3)then end
if _tYk then _tYk=nil end
_j6k:Notify({Title=((_HZx[7]("WcfefGWVqRzA",(0x79),5))),Content=((_HZx[7]("fcGDWVbDRRGYYb",(0x5a),2)) .. (_HZx[7]("YGsVGDcYbsRWts",(0x5a),2)) .. (_HZx[7]("GeXWsXWGRcYeWX",(0x5a),2))),Duration=((2+0x188)-0x188)})
end
V9DZ:Toggle({
Title=((_HZx[7]("XtzWAcDAqccXsqztqGfqXeXb",(0x7b),3))),
Desc=((_HZx[7]("zReXDAqARWGcfGcGGGbqfbYscAfDft",(0x3a),1)) .. (_HZx[7]("zGDRebqARecefGXqGAbzsVYfcbsDbb",(0x3a),1))),
Value=(((1+1)==0x1)),
Callback=function(IRdS)if IRdS then T4Y()else GTr()end end
})
if _HZx[6](_HZx[10][2])~=1485699625 then error(0xb805) end
V9DZ:Slider({
Title=((_HZx[7]("RfAWWYGcRXVVGDRDzzbzGVXR",(0x71),3))),
Desc=((_HZx[7]("XcRXDWWRDVtXcttWAc",(0xb3),4)) .. (_HZx[7]("GteRtsGWDcAGcRDceY",(0xb3),4))),
Step=(0x4*0x2+0x2),
Value={Min=(0x26*0x1+0xc),Max=(0x36b0-0x2ee0),Default=(0x11*0x17+0x9)},
Callback=function(T0nS)ogC=T0nS end
})
local Q1yDm=HI3fa:Tab({Title=((_HZx[7]("WqGWWVzeXRYVVebfXW",(0x28),4))),Icon=((_HZx[7]("bVVebX",(0x5),3)))})
if _HZx[6](_HZx[10][3])~=1244351797 then error(0x2974) end
Q1yDm:Toggle({
Title=((_HZx[7]("zcbqRGGtXqWYRDcfDssqeYeq",(0xa6),3))),
Desc=((_HZx[7]("ctAAeDccAqDVtR",(0xd3),4)) .. (_HZx[7]("DYeXcXAYeGRXDG",(0xd3),4)) .. (_HZx[7]("AGczAqVeRzVeVX",(0xd3),4)) .. (_HZx[7]("WcAXeAccVeAq",(0xd3),4))),
Value=((2<1)),
Callback=function(o4P0)
tMn=o4P0
if o4P0 then B25L()else JHZub()end
end
})
if _HZx[6](_HZx[10][4])~=2824333487 then error(0x8f16) end
Q1yDm:Toggle({
Title=((_HZx[7]("GDeXqcqAeczXXqVRWGGqfRtb",(0x9b),3))),
Desc=((_HZx[7]("sRWDXesWWVGzbcRccV",(0x72),4)) .. (_HZx[7]("fcceGqbRcfRDbWtscA",(0x72),4)) .. (_HZx[7]("fcceGqbtXGRebGGXcR",(0x72),4))),
Value=((2<1)),
Callback=function(_YVr)
WrCMk=_YVr
if _YVr then wNlpQ()else AHx1()end
end
})
local xVE=HI3fa:Tab({Title=((_HZx[7]("qYtqDsqVDeRWVWDcRbVVXGXRscXWWG",(0xb0),5))),Icon=((_HZx[7]("stfWsWbeYVYcYsGR",(0x9a),6)))})
if(((870*562+1)%18)==0xb)then end
xVE:Button({
Title=((_HZx[7]("YtGesbGfYcbs",(0x9a),1))),
Desc=((_HZx[7]("WRADsbfsGfftezstYbAWAVseszRczWbGcAeqbsVGRGRDAe",(0xc3),3)) .. (_HZx[7]("GzqfzGWWDDfeAVefXYtteDcRbsWctsWDVVzWtfRcWqsq",(0xc3),3))),
Callback=function()
if _m6236:FindFirstChild(((_HZx[7]("XeReRADDDXDezGAGVsVY",(0x6f),1))))then _m6236:FindFirstChild(((_HZx[7]("zsqcsDsWsqbqbeGfXeXV",(0xda),1)))):Destroy()end
if _m6236:FindFirstChild(((_HZx[7]("bXsssX",(0xf3),1))))then _m6236:FindFirstChild(((_HZx[7]("Vqzbzq",(0xe4),5)))):Destroy()end
_j6k:Notify({Title=((_HZx[7]("zAsbXRVDbsXX",(0x38),4))),Content=((_HZx[7]("WcWAeGRtRcAV",(0x96),6)) .. (_HZx[7]("GYWteYcDctAb",(0x96),6)) .. (_HZx[7]("XRXceYWDRfAq",(0x96),6)) .. (_HZx[7]("WWWVeGcfcXAV",(0x96),6)) .. (_HZx[7]("GRGYeXGqWGAq",(0x96),6))),Duration=(0x2fe-0x2fc)})
end
})
local XHL1j,nQc86,Kc8,K52Zr,QqQO=_m6236.Brightness,_m6236.Ambient,_m6236.OutdoorAmbient,_m6236.FogEnd,nil
if(((567*656+5)%91)==0x3)then end
local _udpwk=_m6236:FindFirstChild(((_HZx[7]("YYYzXsXGXXGRGYWAWAtW",(0x99),2))))
if _udpwk then QqQO=_udpwk.Density end
if _HZx[6](_HZx[10][5])~=2661046663 then error(0x6b03) end
xVE:Toggle({
Title=((_HZx[7]("tzecVtRXDVfRDGAWsf",(0x44),6))),
Desc=((_HZx[7]("DtVWADeszVzWet",(0x92),5)) .. (_HZx[7]("zVqbDqVGAceGqW",(0x92),5)) .. (_HZx[7]("zDDeAWAAebqtAD",(0x92),5)) .. (_HZx[7]("DGAAqbebzqqG",(0x92),5))),
Value=((0x0==0x1)),
Callback=function(JhJ)
if JhJ then
XHL1j,nQc86,Kc8,origFogEnd=_m6236.Brightness,_m6236.Ambient,_m6236.OutdoorAmbient,_m6236.FogEnd
if _m6236:FindFirstChild(((_HZx[7]("stVDVcqeqDqYffsRffsb",(0xce),4))))then QqQO=_m6236:FindFirstChild(((_HZx[7]("RDtstzetDeDWADAbzbDR",(0x8),6)))).Density end
_m6236.Brightness=(0x111-0x10e)
_m6236.Ambient=Color3.new(((1+0x19c)-0x19c),(0x56-0x55),(0x3c-0x3b))
_m6236.OutdoorAmbient=Color3.new((0x19-0x18),((1+0x3f)-0x3f),(0x1ef-0x1ee))
_m6236.FogEnd=(0x2dc6c0-0x2c4020)
if _m6236:FindFirstChild(((_HZx[7]("RsAfesRssfsfAstssfcY",(0x10),3))))then _m6236:FindFirstChild(((_HZx[7]("cXXWGbGGGWWVcDcYcDRz",(0x39),4)))).Density=(0x67-0x67)end
else
_m6236.Brightness,_m6236.Ambient,_m6236.OutdoorAmbient,_m6236.FogEnd=XHL1j,nQc86,Kc8,K52Zr
if _m6236:FindFirstChild(((_HZx[7]("WcWqstAfGeWYtzDXYVWX",(0x7),3))))and QqQO then _m6236:FindFirstChild(((_HZx[7]("czzWtsbDcXWVztbYtADG",(0xd6),3)))).Density=QqQO end
end
end
})
if _HZx[6](_HZx[10][6])~=267460645 then error(0xd0c4) end
xVE:Button({
Title=((_HZx[7]("fcYXWzsGcYcVAYAVAf",(0x6f),4))),
Desc=((_HZx[7]("YbGcYAXfbesXWeVXzR",(0x9f),1)) .. (_HZx[7]("YYcestXfbAYqWRzXAX",(0x9f),1)) .. (_HZx[7]("YVccYXXbsRfeWRqzVX",(0x9f),1)) .. (_HZx[7]("YVcWsWXbfbbe",(0x9f),1))),
Callback=function()
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
_m6236.FogEnd=(9000000000.0+0x0)
for pH1,_c2tad in ipairs(workspace:GetDescendants())do
if _c2tad:IsA(((_HZx[7]("Vsqefbbe",(0x6),2))))or _c2tad:IsA(((_HZx[7]("RRcsVDRsezRGfqYX",(0x97),3))))then
_c2tad.Material=Enum.Material.SmoothPlastic
_c2tad.Reflectance=(0x226-0x226)
elseif _c2tad:IsA(((_HZx[7]("WYXqcVWstq",(0x43),1))))or _c2tad:IsA(((_HZx[7]("cecXcARYRqtqDG",(0x4c),1))))then _c2tad.Transparency=((1+0x268)-0x268)
elseif _c2tad:IsA(((_HZx[7]("DtAzDGAAzVzsffVcVcqcfRqXfzsGYz",(0xf3),2))))or _c2tad:IsA(((_HZx[7]("AAAWzGzDqf",(0x2c),2))))then _c2tad.Enabled=((0x0==0x1))end
end
_j6k:Notify({Title=((_HZx[7]("RtRRVetWAYqX",(0x5f),6))),Content=((_HZx[7]("XVbtYYtszzqVDe",(0xcf),1)) .. (_HZx[7]("YqYWWcVRVcRVVf",(0xcf),1)) .. (_HZx[7]("bGcDseAeRbzcqq",(0xcf),1)) .. (_HZx[7]("XYYfYqtYzeAX",(0xcf),1))),Duration=(0x16-0x14)})
end
})
local dGfGj,_B8Q,Cwjwm=(((0x1-0x1)==0x2)),nil,nil
xVE:Toggle({
Title=((_HZx[7]("sqGGcqfXGqGXfqXVXYYtWtGb",(0x45),5))),
Desc=((_HZx[7]("qWbYGbfXWtXXsX",(0x5f),4)) .. (_HZx[7]("YtXGffXtYfsqcs",(0x5f),4)) .. (_HZx[7]("bXfeGqXestWzXY",(0x5f),4)) .. (_HZx[7]("qWGsGXfGcRXesY",(0x5f),4)) .. (_HZx[7]("GAGffAWXWz",(0x5f),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(sNYcb)
dGfGj=sNYcb
if sNYcb then
if not _ozx then _j6k:Notify({Title=((_HZx[7]("XcfGsztqzGAb",(0xcc),1))),Content=((_HZx[7]("DbAzqXDzzs",(0x10),5)) .. (_HZx[7]("VeDXzWVDDz",(0x10),5)) .. (_HZx[7]("VWAeDDVeVc",(0x10),5)) .. (_HZx[7]("DbAcztDqVY",(0x10),5)) .. (_HZx[7]("VbDXqeVb",(0x10),5))),Duration=(0xd5-0xd2)});return end
Cwjwm=_ozx.ChildAdded:Connect(function(_rAsY)
_B8Q=_rAsY
_j6k:Notify({Title=((_HZx[7]("DDffqDADqYsqzefYfeVtXDssVcXAbc",(0x15),4))),Content=((_HZx[7]("cGbYRfttXe",(0x51),2)) .. (_HZx[7]("bVWeRDYbcq",(0x51),2)) .. (_HZx[7]("XXWtYARzcz",(0x51),2)) .. (_HZx[7]("fRVG",(0x51),2))).._rAsY.Name,Duration=(0x2*0x1+0x1)})
end)
_j6k:Notify({Title=((_HZx[7]("XqXAGtXVAVVtXAAAeteVsAft",(0x20),3))),Content=((_HZx[7]("eXeeDRzbstqDqfqcWezYfcDzqYAWAA",(0xe5),3))),Duration=((2+0x34a)-0x34a)})
else
if Cwjwm then Cwjwm:Disconnect();islandMonitorConnection=nil end
_j6k:Notify({Title=((_HZx[7]("RDztqYDfVYVfDDAbzceGqGAW",(0xb),5))),Content=((_HZx[7]("eYqVYDqRDtGsfWYfYc",(0x1e),3))),Duration=((2+0x10e)-0x10e)})
end
end
})
if _HZx[6](_HZx[10][1])~=4184195385 then error(0x3b93) end
xVE:Button({
Title=((_HZx[7]("qADcGVfRGX",(0x62),1)) .. (_HZx[7]("ttVVcWGsYb",(0x62),1)) .. (_HZx[7]("RXRDsRccWX",(0x62),1)) .. (_HZx[7]("qzDtWGfXWG",(0x62),1)) .. (_HZx[7]("ec",(0x62),1))),
Desc=((_HZx[7]("XAbDetWRtsVGXfVc",(0xde),3)) .. (_HZx[7]("ztWVADcqscVGGGeY",(0xde),3)) .. (_HZx[7]("qAVzszRRRcDYWbbs",(0xde),3)) .. (_HZx[7]("bVsDVRGtGsVWebAc",(0xde),3)) .. (_HZx[7]("tVGRcqDWAWtGVs",(0xde),3))),
Callback=function()
if not dGfGj then _j6k:Notify({Title=((_HZx[7]("VXfAXtsDfcGsqWfVcfYfGGRW",(0xcd),6))),Content=((_HZx[7]("qzbtXDfRbWGbstXb",(0x55),4)) .. (_HZx[7]("YfqfXqGcffYVcqsq",(0x55),4)) .. (_HZx[7]("XsbcqWYVGefGXVYG",(0x55),4)) .. (_HZx[7]("qeXDGefeYfWq",(0x55),4))),Duration=(0x1dc-0x1da)});return end
if not _B8Q or not _B8Q.Parent then _j6k:Notify({Title=((_HZx[7]("zetzDXVVRecAfGccccbsfRfe",(0x3c),1))),Content=((_HZx[7]("zcctqWXqAsAzRWctGWAAqs",(0xd8),3)) .. (_HZx[7]("qAqXVtbWXAsssAtWeteX",(0xd8),3))),Duration=(0x2*0x1+0x0)});return end
RBCb(_B8Q,(0x18f-0x18a))
_j6k:Notify({Title=((_HZx[7]("XRWGRWXbDfDXGXDcDXWXAXDX",(0xa0),4))),Content=((_HZx[7]("zztbtfADtfRtqqtYtsqRtbDcbX",(0x26),5))).._B8Q.Name,Duration=(0x1ec-0x1ea)})
end
})
