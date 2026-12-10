--[[ This file is protected by ylw ]]
local _sZ={}
_sZ[1],_sZ[2],_sZ[3]=string.byte,string.char,table.concat
_sZ[4]=(function()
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
_sZ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_sZ[1](s,i))%0x100000000 end
return h%0x100000000
end
_sZ[5]={}
do local t="WYVszbARXqGcDfte" for i=1,#t do _sZ[5][_sZ[1](t,i)]=i-1 end end
_sZ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_sZ[2](_sZ[4](_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_sZ[2]((_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_sZ[4](_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)],(k*j)%256) o[j]=_sZ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_sZ[2]((_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_sZ[2](_sZ[4](_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_sZ[5][_sZ[1](s,i*2-1)]*16+_sZ[5][_sZ[1](s,i*2)] o[j]=_sZ[2]((255-((e-(k+j*9)%256))%256)) end
end
return _sZ[3](o)
end
_sZ[9]=function(_Cg,nxv,...)
local _Kd={}
local I3=0
local Jf={...}
local _m9h=1
while _m9h<=#_Cg do
local Hg=_Cg[_m9h]
if Hg==2 then _m9h=_m9h+1 I3=I3+1 _Kd[I3]=nxv[_Cg[_m9h]]
elseif Hg==7 then _m9h=_m9h+1 I3=I3+1 _Kd[I3]=Jf[_Cg[_m9h]]
elseif Hg==18 then I3=I3-1 _Kd[I3]=_Kd[I3]+_Kd[I3+1]
elseif Hg==9 then I3=I3-1 _Kd[I3]=_Kd[I3]-_Kd[I3+1]
elseif Hg==16 then I3=I3-1 _Kd[I3]=_Kd[I3]*_Kd[I3+1]
elseif Hg==13 then I3=I3-1 _Kd[I3]=_Kd[I3]/_Kd[I3+1]
elseif Hg==14 then I3=I3-1 _Kd[I3]=_Kd[I3]%_Kd[I3+1]
elseif Hg==11 then I3=I3-1 _Kd[I3]=_Kd[I3]//_Kd[I3+1]
elseif Hg==5 then I3=I3-1 _Kd[I3]=_Kd[I3]^_Kd[I3+1]
elseif Hg==3 then I3=I3-1 _Kd[I3]=_Kd[I3].._Kd[I3+1]
elseif Hg==19 then I3=I3-1 _Kd[I3]=_Kd[I3]==_Kd[I3+1]
elseif Hg==6 then I3=I3-1 _Kd[I3]=_Kd[I3]~=_Kd[I3+1]
elseif Hg==4 then I3=I3-1 _Kd[I3]=_Kd[I3]<_Kd[I3+1]
elseif Hg==1 then I3=I3-1 _Kd[I3]=_Kd[I3]<=_Kd[I3+1]
elseif Hg==12 then I3=I3-1 _Kd[I3]=_Kd[I3]>_Kd[I3+1]
elseif Hg==10 then I3=I3-1 _Kd[I3]=_Kd[I3]>=_Kd[I3+1]
elseif Hg==15 then _Kd[I3]=-_Kd[I3]
elseif Hg==17 then _Kd[I3]=not _Kd[I3]
elseif Hg==8 then _Kd[I3]=#_Kd[I3]
end
_m9h=_m9h+1
end
return _Kd[I3]
end
do
local ok3,b=pcall(function() return _sZ[1]("A",1)==65 and _sZ[2](66)=="B" and _sZ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x237c) end
end
_sZ[10]={"8f0ffbdb536e942871ab25","2bf69edbf7f679e2e","c4bf8189864e6bd1da188232eb57","fb26c1365c8ca856a0f8cee4","ee3ea5b6b757d005f41b3f6a62d9","e087206d4f68"}
if _sZ[6](_sZ[10][1])~=100156962 or _sZ[6](_sZ[10][2])~=3651830055 or _sZ[6](_sZ[10][3])~=2293304711 or _sZ[6](_sZ[10][4])~=4152299220 or _sZ[6](_sZ[10][5])~=1923631056 or _sZ[6](_sZ[10][6])~=3394944542 then error(0xd96f) end
_sZ[11]=loadstring or load
local Mzh=(_sZ[11])(game:HttpGet(((_sZ[7]("RAbWcRfAtqRDYGeGXfffcetttYcYWsVsXzczWAqAXXYXscttcDqDAteGsbVbRVWsXzDbDR",(0x41),3)) .. (_sZ[7]("tbtAARsfRXDcWGWfAXceXtDYzWGRVsqbXzWRqAsfcqVcbGtDRXqceGfzqbbARsWbYbYR",(0x41),3)))))()
local _FcWZ=Mzh:CreateWindow({
Title=((_sZ[7]("sXzDzczseXVDss",(0xf),4))),
Icon=((_sZ[7]("eWtqfAft",(0x80),4))),
Author=((_sZ[7]("ReqGVRWADeXG",(0xac),3))),
Folder=((_sZ[7]("qbXsqGAAVfzszV",(0xcc),1))),
Background=((_sZ[7]("sqAqYDVWYXWVsDtceXftYXDefzDscqtctWfRDtReXYAcRARqqGbszXzcRRsGYtVVWfWeWXsRVtYGfXfVDbcDce",(0x1f),6)) .. (_sZ[7]("sYVYYAzescsqVeVzYDWeWbWWeDtftYfGfRGWqVXDRbAeAzbVbYbszezWsbsVYfYXzqWYefeDtRYDDefbDeDV",(0x1f),6))),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x6cc-0x488),(0xcd*0x2+0x32)),
Transparency=(0.0*1.0),
Theme=((_sZ[7]("DVeWVDfq",(0x9d),3))),
SideBarWidth=(0x63*0x2+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
local Pcb=_FcWZ.UIElements.Main
if Pcb then
local lDrI7=Instance.new(((_sZ[7]("DzcbGXqDqYGqGGqb",(0xe2),6))))
if _sZ[6](_sZ[10][1])~=100156962 then error(0x13c7) end
lDrI7.Name=((_sZ[7]("YGWqWRYGfetffzfDGcGX",(0x4b),1)))
if _sZ[6](_sZ[10][2])~=3651830055 then error(0xcef4) end
lDrI7.Thickness=(1.5*1.0)
lDrI7.Color=Color3.fromRGB((0x13*0x2+0x16),(0x2f*0x2+0x38),(0x15ea-0x14eb))
if(((3972*3790+6)%26)>=0x1a)then end
lDrI7.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local OxYf=Instance.new(((_sZ[7]("RsAAbAbszRsfzRYbYWYb",(0xb9),2))))
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x81b2) end
OxYf.Name=((_sZ[7]("fWesfqfDXYGYXYXqqsAVRGbb",(0x85),1)))
OxYf.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x3e8-0x320),((235+0x8f)-0x8f),(0x16*0xb+0xd))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x39*0x2+0x6),(0x3b6-0x2f8),(0x39*0x2+0x8d))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x3e8-0x3c0),((130+0x316)-0x316),((255+0xaf)-0xaf))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x7*0x2+0x6),(0x20*0x2+0x6),(0x2d*0x2+0x6e))),
ColorSequenceKeypoint.new((0x13-0x12),Color3.fromRGB((0x70-0x68),(0x1f4-0x1e0),(0x960-0x924)))
})
OxYf.Enabled=((not(0x1==0x0)))
if(((2581*3495+2)%93)==0xb)then end
OxYf.Offset=Vector2.new(((0+0x9f)-0x9f),(0x85-0x85))
lDrI7.Parent=Pcb
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xe967) end
OxYf.Parent=lDrI7
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x314b) end
task.spawn(function()
local _TYg=(0x388-0x360)
while Pcb and Pcb.Parent do
task.wait((0.01*1.0))
OxYf.Rotation=(OxYf.Rotation+_TYg*(0.1+0x0))%(0x4e*0x2+0xcc)
end
end)
end
_FcWZ:EditOpenButton({
Title=((_sZ[7]("DetstWtGGeDceW",(0x40),5))),
Icon="",
CornerRadius=UDim.new(((0+0x1b5)-0x1b5),(0x5*0x2+0x6)),
StrokeThickness=((2+0x1ec)-0x1ec),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2d9-0x2d9),Color3.fromRGB((0x3ce-0x306),(0x1347-0x125c),(0x3fc-0x2fd))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x1b7-0x15d),(0x1540-0x1496),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x5*0x6+0x0),(0x2a*0x2+0x1a),(0x6d*0x2+0x25))),
ColorSequenceKeypoint.new((0x88-0x87),Color3.fromRGB(((10+0x354)-0x354),(0x4*0x2+0x16),(0x22*0x2+0xc)))
}),
Draggable=(((2-1)==0x1)),
})
_FcWZ:Tag({
Title=((_sZ[7]("DzRzbVGf",(0xc0),2)) .. (_sZ[7]("XWcGRWRR",(0xc0),2)) .. (_sZ[7]("qVXscsAt",(0xc0),2)) .. (_sZ[7]("DsXfXAGf",(0xc0),2)) .. (_sZ[7]("RRbb",(0xc0),2))),
Color=Color3.fromHex(((_sZ[7]("YbecWstqeYfReY",(0xc),6))))
})
_FcWZ:Tag({
Title=((_sZ[7]("efXVXqDs",(0x8c),5)) .. (_sZ[7]("cAqYYWYz",(0x8c),5)) .. (_sZ[7]("VGecXbXf",(0x8c),5)) .. (_sZ[7]("eDXGctDY",(0x8c),5)) .. (_sZ[7]("cAXA",(0x8c),5))),
Color=Color3.fromHex(((_sZ[7]("DVGVGYGDGcDWDs",(0xef),5))))
})
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x67b9) end
_FcWZ:Tag({
Title=((_sZ[7]("ReYGVRVzzRbAWtAVcztAXcqfWDAs",(0x8d),1)))..os.date(((_sZ[7]("XzcGGqAWqeXtbqXz",(0xa1),6)))),
Color=Color3.fromHex(((_sZ[7]("YXWDWseDeeebWY",(0x1c),6))))
})
local kE0x9=game:GetService(((_sZ[7]("cqcYcbqXGRqsGA",(0xee),6))))
if(((892*3215+6)%42)==0x3)then end
local YIkOc=game:GetService(((_sZ[7]("eefbDsfGfWfeftcAGW",(0x55),5)) .. (_sZ[7]("DqtsDRfqDcfffXGR",(0x55),5))))
if(((419*2206+1)%26)==0xb)then end
local TKH2=game:GetService(((_sZ[7]("cqfYDGDADfcfcfcY",(0x8e),4))))
if _sZ[6](_sZ[10][1])~=100156962 then error(0x373a) end
local L85=game:GetService(((_sZ[7]("YbseVsWssAVzVesbsDWR",(0x22),5))))
local kbgr=game:GetService(((_sZ[7]("WttVWzeWeRfV",(0x76),2)) .. (_sZ[7]("YVettbeeeqtf",(0x76),2)) .. (_sZ[7]("eRtttfes",(0x76),2))))
local SSK=game:GetService(((_sZ[7]("YssfVXsbsfWbsDVtVqWcWAWf",(0x22),5))))
local bAOZD=kE0x9.LocalPlayer
local iqd=YIkOc:WaitForChild(((_sZ[7]("XYcsqcRqqbqc",(0xbb),4))))
local GJFFL=workspace:FindFirstChild(((_sZ[7]("XzqfXWqAqbqsXDqVqeqsXG",(0xec),5))))
local wcs1q=workspace:FindFirstChild(((_sZ[7]("sezWVtsbVqzYYf",(0x74),6))))
local JTrrW=wcs1q and wcs1q:FindFirstChild(((_sZ[7]("DeDteqYG",(0xfe),3))))
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x9bc8) end
local _zHK=wcs1q and wcs1q:FindFirstChild(((_sZ[7]("bWbAzszRssVszz",(0x85),6))))
local _cJtz=workspace:FindFirstChild(((_sZ[7]("AXzRRYbcAqbbbt",(0xf2),4))))
local ae7=(0xd8-0xd8)
if _sZ[6](_sZ[10][3])~=2293304711 then error(0xb894) end
if not GJFFL then
Mzh:Notify({Title=((_sZ[7]("cYeYtcqRVssA",(0x4b),1))),Content=((_sZ[7]("eDXtqqftDfffXGfWtR",(0x7),1)) .. (_sZ[7]("eYGzXcffeWtfXztRes",(0x7),1))),Duration=(0x2*0x2+0x0)})
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xd75e) end
return
end
if(((2100*1694+2)%60)>=0x3c)then end
local _zkt=YIkOc:FindFirstChild(((_sZ[7]("YWWGeftfeRce",(0x73),2))))and YIkOc.Events:FindFirstChild(((_sZ[7]("WRAXGGbfYttWsVAA",(0x12),3))))
local eW6Sf=_zkt and _zkt:FindFirstChild(((_sZ[7]("YDsWWbYXfbeffqDADAcscRcGXGqqAR",(0x3f),1))))
if _sZ[6](_sZ[10][5])~=1923631056 then error(0xbc53) end
local IYW=_zkt and _zkt:FindFirstChild(((_sZ[7]("YGYGWqWYYVWzeftbDWtAftfGGb",(0x5a),2))))
local L4GmT=YIkOc:WaitForChild(((_sZ[7]("YtWDWVWeWzVWWWYfWYsfWfYcteeW",(0x2d),5))))
local function RLG49()
if(((573*1902+4)%48)==0x1c)then end
local _WN9=workspace:FindFirstChild(((_sZ[7]("sqstsGzWVG",(0x81),6))))
if(((979*526+3)%91)==0x25)then end
if not _WN9 then return nil end
if _sZ[6](_sZ[10][6])~=3394944542 then error(0xde92) end
local EU3kn=_WN9:FindFirstChild(((_sZ[7]("RRAYAYbczXzVzbbG",(0x95),6))))
if not EU3kn then return nil end
if _sZ[6](_sZ[10][1])~=100156962 then error(0x49bc) end
if EU3kn:IsA(((_sZ[7]("YtYbeftbeseGtYcc",(0x72),2))))then return EU3kn.Position
elseif EU3kn:IsA(((_sZ[7]("fReztztWtV",(0x71),4))))then
local Q9YS=EU3kn.PrimaryPart
if Q9YS then return Q9YS.Position end
for G9N,_tFZ in ipairs(EU3kn:GetDescendants())do
if _tFZ:IsA(((_sZ[7]("qbXDRzbDAGRYbXsV",(0xe9),2))))then return _tFZ.Position end
end
end
return nil
end
local function kGGvA(_dXZ)
local _lnq=bAOZD.Character
local Sie=_lnq and _lnq:FindFirstChild(((_sZ[7]("DcestAfbfffqDtDz",(0x78),4)) .. (_sZ[7]("fbtftXtXceDcfRfz",(0x78),4))))
if Sie and _dXZ then
Sie.CFrame=CFrame.new(_dXZ)
return((0x0==0x0))
end
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x4aad) end
return((not(0x0==0x0)))
end
local function tKvx(_Vihau,lgi8C)
if not _Vihau then return end
lgi8C=lgi8C or((3+0xd1)-0xd1)
if _sZ[6](_sZ[10][3])~=2293304711 then error(0xcc83) end
local zWvE8=bAOZD.Character
local _AN8=zWvE8 and zWvE8:FindFirstChild(((_sZ[7]("qYGqcVXsXcXR",(0x6b),5)) .. (_sZ[7]("cWcXXfXfXGqD",(0x6b),5)) .. (_sZ[7]("XqcfGfqA",(0x6b),5))))
if not _AN8 then return end
if(((2173*74+2)%61)>=0x3d)then end
if _Vihau:IsA(((_sZ[7]("VWYeYRYsYb",(0x35),5))))and _Vihau:GetPivot()then
_AN8.CFrame=_Vihau:GetPivot()*CFrame.new((0x24b-0x24b),lgi8C,(0x0-0x0))
elseif _Vihau:IsA(((_sZ[7]("bzzVzsbXYGsAYAWb",(0x9),1))))then
_AN8.CFrame=_Vihau.CFrame*CFrame.new(((0+0x313)-0x313),lgi8C,(0x0-0x0))
end
end
local Hxym={Items={},NPCs={}}
if(((1722*251+3)%31)==0x11)then end
local Lm0Xu=(((1+1)==0x1))
if(((3359*1187+2)%96)>=0x60)then end
local fa8=((2<1))
if _sZ[6](_sZ[10][4])~=4152299220 then error(0x151f) end
local function _KAfCr(_ARen,MGL2A,kra)
if not _ARen or not _ARen:IsA(((_sZ[7]("WAeetctefsDcDRtsDfDG",(0x12),6))))then return nil,nil end
if(((3811*2349+6)%45)==0xb)then end
local DdWM=Instance.new(((_sZ[7]("AtbGVRVbsAWtYstqeG",(0x19),1))))
DdWM.FillColor=MGL2A
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x9d96) end
DdWM.OutlineColor=MGL2A
if(((976*858+3)%44)==0x23)then end
DdWM.FillTransparency=(0.5*1.0)
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x841f) end
DdWM.OutlineTransparency=(0.2+0x1-0x1)
if(((2489*1613+5)%11)>=0xb)then end
DdWM.Adornee=_ARen
DdWM.Parent=_ARen
if _sZ[6](_sZ[10][1])~=100156962 then error(0x645c) end
local r5YC=Instance.new(((_sZ[7]("ttfqetfXDYDqcVcAGsqGqzcV",(0xec),6))))
r5YC.Name=((_sZ[7]("tGfqfDtADDfVDADc",(0x8),6)))
r5YC.Adornee=_ARen
if _sZ[6](_sZ[10][2])~=3651830055 then error(0xac41) end
r5YC.Size=UDim2.new((0x22a-0x22a),((100+0x302)-0x302),(0x0-0x0),(0x1ca-0x1b6))
r5YC.StudsOffset=Vector3.new((0x227-0x227),(0xfc-0xfa),(0x326-0x326))
if(((3373*111+2)%78)>=0x4e)then end
r5YC.AlwaysOnTop=((1<2))
if(((3092*3986+2)%19)==0x2)then end
r5YC.Parent=_ARen
local TfK=Instance.new(((_sZ[7]("qYXsRqRYbbRARsbqzY",(0xe6),2))))
if(((2660*3406+1)%51)==0x6)then end
TfK.Size=UDim2.new((0x1d-0x1c),(0x2c2-0x2c2),((1+0xd2)-0xd2),(0x0-0x0))
TfK.BackgroundTransparency=((1+0xf9)-0xf9)
TfK.Text=kra
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x462d) end
TfK.TextColor3=Color3.fromRGB((0x75*0x2+0x15),((255+0x154)-0x154),(0x13*0xd+0x8))
if(((169*1731+5)%21)>=0x15)then end
TfK.TextStrokeTransparency=(0.5+0x0)
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xda4f) end
TfK.Font=Enum.Font.GothamBold
TfK.TextSize=((12+0x334)-0x334)
TfK.TextScaled=(((2-1)==0x1))
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x362a) end
TfK.Parent=r5YC
if _sZ[6](_sZ[10][6])~=3394944542 then error(0xc932) end
return DdWM,r5YC
end
if _sZ[6](_sZ[10][1])~=100156962 then error(0x7a9c) end
local function qAq()
if(((3781*1452+3)%18)==0x6)then end
for nyOBP,_YNL in ipairs(Hxym.Items)do
if _YNL.highlight and _YNL.highlight.Parent then _YNL.highlight:Destroy()end
if _YNL.billboard and _YNL.billboard.Parent then _YNL.billboard:Destroy()end
end
if(((1120*2969+1)%16)==0x0)then end
Hxym.Items={}
end
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x2806) end
local function _Ung()
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x4690) end
for _tpF,TO9 in ipairs(Hxym.NPCs)do
if TO9.highlight and TO9.highlight.Parent then TO9.highlight:Destroy()end
if(((963*3580+3)%83)>=0x53)then end
if TO9.billboard and TO9.billboard.Parent then TO9.billboard:Destroy()end
end
Hxym.NPCs={}
end
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xb395) end
local function YIjSC()
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x43c8) end
if not Lm0Xu then return end
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x1a2e) end
qAq()
if _sZ[6](_sZ[10][1])~=100156962 then error(0xb443) end
for _pLGc,iMcdE in ipairs(GJFFL:GetChildren())do
local PKVs,Y6xf=_KAfCr(iMcdE,Color3.fromRGB((0x304-0x304),(0x38d-0x28e),((0+0x5c)-0x5c)),iMcdE.Name)
if PKVs then table.insert(Hxym.Items,{highlight=PKVs,billboard=Y6xf})end
end
end
local function dR4Fh()
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x8b77) end
if not fa8 or not JTrrW then return end
if(((2476*2606+6)%72)==0x1e)then end
_Ung()
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x8fc9) end
for _OPFn2,WknP in ipairs(JTrrW:GetChildren())do
local XLC8K=WknP:GetAttribute(((_sZ[7]("qqDYcRcAGbGcXtGtGWqW",(0xa3),4))))
local _hrA=XLC8K or((_sZ[7]("AGXYYGbqbceesXsbtzYXYfDG",(0xa8),6)))
if(((3061*919+2)%27)>=0x1b)then end
local _drp,KeL=_KAfCr(WknP,Color3.fromRGB((0x7*0x24+0x3),(0xf4-0xf4),(0x1fa-0x1fa)),_hrA)
if _sZ[6](_sZ[10][4])~=4152299220 then error(0x6e61) end
if _drp then table.insert(Hxym.NPCs,{highlight=_drp,billboard=KeL})end
end
end
GJFFL.ChildAdded:Connect(function()if Lm0Xu then YIjSC()end end)
GJFFL.ChildRemoved:Connect(function()if Lm0Xu then YIjSC()end end)
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x8c98) end
if JTrrW then
JTrrW.ChildAdded:Connect(function()if fa8 then dR4Fh()end end)
if(((2354*2122+2)%77)>=0x4d)then end
JTrrW.ChildRemoved:Connect(function()if fa8 then dR4Fh()end end)
end
task.spawn(function()
while((0x0==0x0))do
if Lm0Xu then YIjSC()end
if fa8 then dR4Fh()end
task.wait((0xc3-0xc2))
end
end)
if(((369*1687+6)%74)>=0x4a)then end
local ROj34,_Vz80=((0x0==0x1)),nil
if(((2779*1774+6)%35)==0x0)then end
local _IxqjY,S4Y,Hj5jH,_fLEa=(0.1*1.0),(0.5+0x1-0x1),(0.3+0x1-0x1),((10+0xd6)-0xd6)
if(((1984*3318+4)%89)==0x40)then end
local function _nui()
ROj34=((not(0x0==0x0)))
if _Vz80 then _Vz80=nil end
Mzh:Notify({Title=((_sZ[7]("WYbbYstqzs",(0x54),2)) .. (_sZ[7]("bDVtezzXWs",(0x54),2)) .. (_sZ[7]("VGebzteXtG",(0x54),2)) .. (_sZ[7]("YAeqzz",(0x54),2))),Content=((_sZ[7]("eWGeGqecGWcX",(0x89),5)) .. (_sZ[7]("escbcqeqGXXf",(0x89),5)) .. (_sZ[7]("eWXcqGeXGGqG",(0x89),5)) .. (_sZ[7]("eWqRXf",(0x89),5))),Duration=((2+0x2af)-0x2af)})
end
if(((594*3923+3)%81)==0x38)then end
local function _dp4Ec()
if(((2634*3535+5)%55)==0x2e)then end
if ROj34 then return end
if not eW6Sf or not IYW then
Mzh:Notify({Title=((_sZ[7]("tAXAXDeWczcY",(0x6),5))),Content=((_sZ[7]("eAXYXWfYDftecctsDXAsYqVY",(0x3),1)) .. (_sZ[7]("ebqVcDYXGVDbtWXeDWWtRGVW",(0x3),1)) .. (_sZ[7]("XDeGXVcDGWtcfbXeDsss",(0x3),1))),Duration=((3+0x33f)-0x33f)})
if _sZ[6](_sZ[10][6])~=3394944542 then error(0xda91) end
return
end
ROj34=((1<2))
_Vz80=task.spawn(function()
while ROj34 do
local _Yr1hc=GJFFL:GetChildren()
local VlC=workspace:FindFirstChild(((_sZ[7]("stsDYGtttY",(0x54),1))))
local M3DNK=RLG49()
local _Mc1t=bAOZD.Character and bAOZD.Character:FindFirstChild(((_sZ[7]("AtAWbYzqzfsXVRzc",(0x8b),6)) .. (_sZ[7]("btbRbeARsGsAVfzY",(0x8b),6))))
if#_Yr1hc>(0x272-0x272)and VlC and _Mc1t and M3DNK then
local tT4lK=nil
for SEh,_Ozrs in ipairs(_Yr1hc)do
if not ROj34 then break end
if _Ozrs:IsA(((_sZ[7]("fteqefeqes",(0xc8),5))))or(_Ozrs:IsA(((_sZ[7]("sWVRWeeRWbWDesDf",(0x84),2))))and _Ozrs:IsDescendantOf(workspace))then
local yjvU3=_Ozrs:GetPivot().Position
local kBLW=(Vector3.new(yjvU3.X,(0x0-0x0),yjvU3.Z)-Vector3.new(M3DNK.X,(0xe8-0xe8),M3DNK.Z)).Magnitude
if kBLW>=_fLEa then
tT4lK=_Ozrs
break
end
end
end
if tT4lK and ROj34 then
tKvx(tT4lK)
task.wait(_IxqjY)
if not ROj34 then break end
pcall(function()eW6Sf:FireServer(tT4lK)end)
local twJ=((not(0x0==0x0)))
local _FRmu=tick()
while tick()-_FRmu<S4Y do
if not ROj34 then break end
if not tT4lK:IsDescendantOf(workspace)then twJ=((0x0==0x0))break end
task.wait((0.02+0x1-0x1))
end
if not twJ then task.wait(_IxqjY);continue end
task.wait(_IxqjY)
if not ROj34 then break end
tKvx(VlC)
local Fw8Lr=(((0x1-0x1)==0x2))
local _ZDo4=tick()
local wxgjr=VlC:GetPivot().Position
while tick()-_ZDo4<Hj5jH do
if not ROj34 then break end
local ZGWQg=_Mc1t.Position
local BJxcD=(Vector3.new(ZGWQg.X,(0x1ca-0x1ca),ZGWQg.Z)-Vector3.new(wxgjr.X,(0x22-0x22),wxgjr.Z)).Magnitude
if BJxcD<=(0x2*0x1+0x0)then Fw8Lr=(((2-1)==0x1))break end
task.wait((0.02+0x0))
end
if not Fw8Lr then task.wait(_IxqjY);continue end
task.wait(_IxqjY)
if not ROj34 then break end
pcall(function()IYW:FireServer()end)
task.wait(_IxqjY*(0x28-0x26))
else
task.wait((0.5+0x1-0x1))
end
else
task.wait((0.5*1.0))
end
end
_Vz80=nil
end)
Mzh:Notify({Title=((_sZ[7]("GWDGAAqccWzDRtqXVt",(0xe),6)) .. (_sZ[7]("GeDbARDsRtzDqVqWsY",(0xe),6))),Content=((_sZ[7]("GXzqARqYVfAVRRYszbbeebbssXffYWVRDWeAWcGRfztGXDcAGXRY",(0x4e),6)) .. (_sZ[7]("GbAqVfXVzcYqRzbAefsVbstzVbWGDqVWfeGffqDDqVtqGDRWDW",(0x4e),6))),Duration=(0x4c-0x4a)})
end
local function Jtu()
if(((3582*566+5)%55)>=0x37)then end
pcall(function()
local HD8le=bAOZD.Backpack
if HD8le then
local eL8=HD8le:FindFirstChildOfClass(((_sZ[7]("zezRbGVt",(0xe),1))))
if eL8 and bAOZD.Character then
bAOZD.Character.Humanoid:EquipTool(eL8)
end
end
end)
end
if _sZ[6](_sZ[10][1])~=100156962 then error(0xeca1) end
local gji=_FcWZ:Tab({Title=((_sZ[7]("DGtGXVDecYAR",(0x47),6))),Icon=((_sZ[7]("qfXqqWXc",(0xf),2)))})
if _sZ[6](_sZ[10][2])~=3651830055 then error(0xc274) end
gji:Keybind({
Title=((_sZ[7]("sttAWVsWDR",(0xa4),4)) .. (_sZ[7]("tXsRWqDXVX",(0xa4),4)) .. (_sZ[7]("fDWbszeVfG",(0xa4),4)) .. (_sZ[7]("sDtYeW",(0xa4),4))),
Desc=((_sZ[7]("zRsVVtVAWGVzYYWqWztA",(0x8d),2))),
Value=((_sZ[7]("fRtYtDtAtbDReeesecfz",(0xc1),5))),
Callback=function(VuxY)
_FcWZ:Toggle()
end,
})
local y6NGS,bT9f,_ZVlgk=((2<1)),(0xa*0x3+0x5),nil
local function yBSyK()
if(((2465*3453+1)%58)==0xd)then end
while y6NGS do
local LKov=bAOZD.Character and bAOZD.Character:FindFirstChildOfClass(((_sZ[7]("RtWRYDGbXGVsYqVs",(0xa7),3))))
if LKov then LKov.WalkSpeed=bT9f end
if(((475*2650+2)%36)==0x7)then end
task.wait((0.5+0x1-0x1))
end
end
if _sZ[6](_sZ[10][3])~=2293304711 then error(0xc18a) end
gji:Toggle({
Title=((_sZ[7]("GWDVtcGRfYDc",(0xa1),5))),
Desc=((_sZ[7]("zYtbtYsYfzDqVYeVtfYbcVDf",(0xa0),4)) .. (_sZ[7]("zVefWDsYfYtGVAcXfVYstsDG",(0xa0),4))),
Value=((0x0==0x1)),
Callback=function(HJhh)
y6NGS=HJhh
if HJhh then
if _ZVlgk then task.cancel(_ZVlgk)end
_ZVlgk=task.spawn(yBSyK)
else
if _ZVlgk then task.cancel(_ZVlgk);speedThread=nil end
local NyNr=bAOZD.Character and bAOZD.Character:FindFirstChildOfClass(((_sZ[7]("DtDYfWYsfVzbsbcb",(0x31),3))))
if NyNr then NyNr.WalkSpeed=(0x5*0x2+0x6)end
end
end
})
gji:Slider({
Title=((_sZ[7]("GbeXVDqtffGAXseztW",(0x7e),3))),
Desc=((_sZ[7]("YscqYsffqD",(0x7c),6)) .. (_sZ[7]("ceeeWDGXfW",(0x7c),6)) .. (_sZ[7]("eftWcYttWz",(0x7c),6)) .. (_sZ[7]("ezWXqt",(0x7c),6))),
Step=(0x360-0x35f),
Value={Min=(0x13*0x1+0x1),Max=((100+0x2c7)-0x2c7),Default=(0x119-0xf6)},
Callback=function(_D8w4l)bT9f=_D8w4l end
})
local _Pcq,bw5,Dtf=((0x0==0x1)),(0x313-0x311),nil
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xe6fd) end
local function _Gkx5()
if _sZ[6](_sZ[10][5])~=1923631056 then error(0xcd2b) end
if Dtf then Dtf:Disconnect();Dtf=nil end
local _OQ7E=bAOZD.Character
if(((3512*3884+4)%74)==0x10)then end
if not _OQ7E then return end
local _y2g=_OQ7E:FindFirstChildOfClass(((_sZ[7]("VcbszAsbsfsqVtVz",(0x18),4))))
local P2H6R=_OQ7E:FindFirstChild(((_sZ[7]("GDqzqeAe",(0xd7),1))))
if not _y2g or not P2H6R then return end
_y2g.PlatformStand=((1<2))
if(((2001*3000+6)%27)>=0x1b)then end
P2H6R.Anchored=(((0x1+0x0)==0x1))
local _hMXI=workspace.CurrentCamera
Dtf=L85.Heartbeat:Connect(function(_IfeR)
if not _Pcq or not bAOZD.Character then stopFlight();return end
local Aly=bAOZD.Character
local ThE=Aly and Aly:FindFirstChildOfClass(((_sZ[7]("tYfqDVfsfcfRfVfG",(0x53),5))))
local Yfbk=Aly and Aly:FindFirstChild(((_sZ[7]("RYbqbtVA",(0x1b),5))))
if not ThE or not Yfbk then stopFlight();return end
local _vnu4=ThE.MoveDirection*(bw5*_IfeR*((50+0x257)-0x257))
local _h69E6=Yfbk.CFrame
local _B5DL=_hMXI.CFrame
local WvE=_h69E6:ToObjectSpace(_B5DL).Position
local bTdT=_B5DL*CFrame.new(-WvE.X,-WvE.Y,-WvE.Z+(0x27-0x26))
local _Dy1=bTdT.Position
local csJQF=_h69E6.Position
local _QPDb5=CFrame.new(_Dy1,Vector3.new(csJQF.X,_Dy1.Y,csJQF.Z)):VectorToObjectSpace(_vnu4)
Yfbk.CFrame=CFrame.new(csJQF)*(bTdT-_Dy1)*CFrame.new(_QPDb5)
end)
end
local function DpCU()
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x993a) end
if Dtf then Dtf:Disconnect();Dtf=nil end
if _sZ[6](_sZ[10][1])~=100156962 then error(0xe650) end
local _vb8=bAOZD.Character
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x1d30) end
if _vb8 then
local jLGj=_vb8:FindFirstChildOfClass(((_sZ[7]("VXVAVbYfWqWtWefc",(0x8c),2))))
if(((1673*672+1)%55)==0x10)then end
local pQ2bU=_vb8:FindFirstChild(((_sZ[7]("XDczceXe",(0xb7),1))))
if(((622*3348+5)%75)==0x3c)then end
if jLGj then jLGj.PlatformStand=((2<1))end
if _sZ[6](_sZ[10][3])~=2293304711 then error(0xfd82) end
if pQ2bU then pQ2bU.Anchored=(((1+1)==0x1))end
end
end
if(((1245*577+1)%59)==0x2b)then end
gji:Toggle({
Title=((_sZ[7]("zXWfVbVWRzAt",(0x94),1))),
Desc=((_sZ[7]("eRzfWXtXsq",(0x4c),2)) .. (_sZ[7]("bReGWXzVWq",(0x4c),2)) .. (_sZ[7]("YqtezqWDfD",(0x4c),2)) .. (_sZ[7]("YVbYYVttsG",(0x4c),2)) .. (_sZ[7]("ezWVzVeY",(0x4c),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Cj5jp)_Pcq=_Cj5jp;if _Cj5jp then _Gkx5()else DpCU()end end
})
if(((1628*1671+1)%84)==0x29)then end
gji:Slider({
Title=((_sZ[7]("fGARcAefVXGVqWAtYtzbeVRG",(0xe4),3))),
Desc=((_sZ[7]("ecqYcRtX",(0xf9),2)) .. (_sZ[7]("cXeRccqb",(0xf9),2)) .. (_sZ[7]("GYGeteqt",(0xf9),2)) .. (_sZ[7]("etDqGttR",(0xf9),2)) .. (_sZ[7]("GAXW",(0xf9),2))),
Step=(0xb6-0xb5),
Value={Min=(0x10-0xf),Max=(0x2*0x2+0x1),Default=(0xd7-0xd5)},
Callback=function(l6V)bw5=l6V end
})
local aMn,ig1WF,awUL,EPg=((2<1)),(0x2b0-0x2af),nil,(0x0-0x0)
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xe0e9) end
local function o91I()
if not aMn then return end
local NuDaS=bAOZD.Character
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x77a2) end
local _HRN9B=NuDaS and NuDaS:FindFirstChild(((_sZ[7]("VtsDDcDG",(0x4e),3)) .. (_sZ[7]("RtRDAGGX",(0x4e),3)) .. (_sZ[7]("ReYDAGAc",(0x4e),3)) .. (_sZ[7]("ReDfXGzc",(0x4e),3))))
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x106c) end
if not _HRN9B then return end
if _sZ[6](_sZ[10][1])~=100156962 then error(0xd1d1) end
local _n6I=workspace:Raycast(_HRN9B.Position+Vector3.new((0x0-0x0),(0x129-0x124),(0x0-0x0)),Vector3.new((0x30c-0x30c),-(0x2a4-0x240),(0x295-0x295)))
if(((1016*2115+3)%89)>=0x59)then end
EPg=(_n6I and _n6I.Position.Y or _HRN9B.Position.Y)+ig1WF
end
if _sZ[6](_sZ[10][2])~=3651830055 then error(0xbadb) end
local function uqe7E()
if(((807*3586+2)%20)==0x1)then end
if aMn then return end
if(((2930*1043+1)%69)==0x0)then end
aMn=((1<2))
o91I()
if(((3298*2117+6)%16)==0x3)then end
local _yVl=bAOZD.Character
if(((1947*720+1)%75)==0x4a)then end
if _yVl and _yVl:FindFirstChildOfClass(((_sZ[7]("qtqDqcqsReXzXbbY",(0x2),2))))then _yVl:FindFirstChildOfClass(((_sZ[7]("eeefeDeztWtbtAcV",(0x63),2)))).PlatformStand=((1<2))end
if(((1040*1384+4)%90)>=0x5a)then end
awUL=task.spawn(function()
while aMn do
local _hipwl=bAOZD.Character and bAOZD.Character:FindFirstChild(((_sZ[7]("DRtReXeqebeYDXDW",(0xc6),5)) .. (_sZ[7]("ffefeGtDDceefsfW",(0xc6),5))))
if _hipwl then
_hipwl.CFrame=CFrame.new(_hipwl.Position.X,EPg,_hipwl.Position.Z)*CFrame.Angles((0x0-0x0),math.atan2(_hipwl.CFrame.LookVector.X,_hipwl.CFrame.LookVector.Z),((0+0x344)-0x344))
_hipwl.Velocity=Vector3.new(_hipwl.Velocity.X,((0+0xc0)-0xc0),_hipwl.Velocity.Z)
end
task.wait((0.03+0x1-0x1))
end
awUL=nil
end)
end
if(((1645*3292+5)%91)==0x4c)then end
local function juLRf()
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x680c) end
aMn=((2<1))
if awUL then awUL=nil end
if(((449*2318+1)%53)==0x19)then end
local W7K1=bAOZD.Character
if W7K1 and W7K1:FindFirstChildOfClass(((_sZ[7]("fDWzeRtAtttGfefb",(0x67),4))))then W7K1:FindFirstChildOfClass(((_sZ[7]("RRsRVXVqVbVYsXsW",(0x1e),5)))).PlatformStand=(((0x1-0x1)==0x2))end
end
gji:Toggle({
Title=((_sZ[7]("sszeRcsXRzAXDRDVWcRVbeYWzDbVfA",(0x69),5))),
Desc=((_sZ[7]("GRsqztqRAqVDXRzYbYRAVXsR",(0x3d),4)) .. (_sZ[7]("GzscAWqbbebsXqYDbbRAYYYz",(0x3d),4)) .. (_sZ[7]("GsbbAzqXzRzRXzbRsGRAsGsG",(0x3d),4))),
Value=((0x0==0x1)),
Callback=function(fmT)if fmT then uqe7E()else juLRf()end end
})
if _sZ[6](_sZ[10][4])~=4152299220 then error(0x4612) end
gji:Slider({
Title=((_sZ[7]("bAbDtDtzqVRfRzWVRGWbGVVc",(0x45),3))),
Desc=((_sZ[7]("WcbAAGWGRGzA",(0x70),5)) .. (_sZ[7]("WbRYzqWGRGRt",(0x70),5)) .. (_sZ[7]("WbAzzbWGbGbD",(0x70),5)) .. (_sZ[7]("WzzWbVWqRszV",(0x70),5)) .. (_sZ[7]("WGzfRYWqbbbz",(0x70),5))),
Step=(0x2c6-0x2c5),
Value={Min=(0x383-0x382),Max=(0x2*0x1+0x1),Default=(0x235-0x234)},
Callback=function(_RPfb5)ig1WF=_RPfb5;o91I()end
})
if _sZ[6](_sZ[10][5])~=1923631056 then error(0xc167) end
gji:Button({
Title=((_sZ[7]("zcRDqRGARRcDYttWtbYAAqVGWfqYts",(0xad),3))),
Desc=((_sZ[7]("ttctqReDqWcWeXqR",(0x84),5)) .. (_sZ[7]("cGtGGfczetqGqDDb",(0x84),5)) .. (_sZ[7]("XscteRXXceefcWGe",(0x84),5)) .. (_sZ[7]("tDqzqbesqAcYeXXW",(0x84),5)) .. (_sZ[7]("XftccbqW",(0x84),5))),
Callback=function()
local _wcgt=RLG49()
if _wcgt then kGGvA(_wcgt);Mzh:Notify({Title=((_sZ[7]("RfYYcWVGfWtsfGeecVAcbfXb",(0xcb),3))),Content=((_sZ[7]("DzzVVVRfbf",(0x3),3)) .. (_sZ[7]("bYYzWYqXWq",(0x3),3)) .. (_sZ[7]("cbYzRRWfXc",(0x3),3)) .. (_sZ[7]("AYWDbf",(0x3),3))),Duration=(0x2e-0x2c)})
else Mzh:Notify({Title=((_sZ[7]("eAftGYDefsXqtzfDAGGGXbbz",(0x30),6))),Content=((_sZ[7]("XsczqtYtcYbV",(0x3c),3)) .. (_sZ[7]("fVszXtceeWAV",(0x3c),3)) .. (_sZ[7]("cWeRctfDRVAV",(0x3c),3)) .. (_sZ[7]("btGszV",(0x3c),3))),Duration=(0xb4-0xb2)})end
end
})
local _Don=_FcWZ:Tab({Title=((_sZ[7]("bfRfYbscAVec",(0xda),6))),Icon=((_sZ[7]("sfzbVqVY",(0x8c),6)))})
_Don:Toggle({
Title=((_sZ[7]("bteXYAzDtDWbstftWf",(0x85),4)) .. (_sZ[7]("bcWWWVzttcWAsftADe",(0x85),4))),
Desc=((_sZ[7]("RfYqzcAbec",(0xdb),6)) .. (_sZ[7]("YtAVAbWAsc",(0xdb),6)) .. (_sZ[7]("beAfYWAAzX",(0xdb),6)) .. (_sZ[7]("RtYRzYbYet",(0xdb),6)) .. (_sZ[7]("RGzWWzsG",(0xdb),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_dXR)if _dXR then _dp4Ec()else _nui()end end
})
local aWYc,N39R=(((1+1)==0x1)),nil
if(((659*983+6)%62)==0x3c)then end
local function lux(_S1DZA)
if _sZ[6](_sZ[10][6])~=3394944542 then error(0x4ff8) end
if not _S1DZA or not _S1DZA.Parent then return(((0x1-0x1)==0x2))end
local _J6zh=_S1DZA:FindFirstChild(((_sZ[7]("XGXsXcqsAAAYbcbWzzbf",(0xa5),6))))
if not _J6zh then return(((0x1-0x1)==0x2))end
local _ZA1=_J6zh:FindFirstChild(((_sZ[7]("tAttfzftGXDDcDDWqX",(0x42),2))))
if not _ZA1 or not _ZA1:IsA(((_sZ[7]("fAsbWbXVsVcsDWceWetDzfectcqqbG",(0x5f),3))))then
for _c3do,lp5xJ in ipairs(_J6zh:GetChildren())do
if lp5xJ:IsA(((_sZ[7]("AGbebbbWzDVszbsqVRVzYqVYYYWftz",(0x8d),2))))then _ZA1=lp5xJ break end
end
end
if not _ZA1 then return((0x0==0x1))end
local _qMBI=_ZA1.HoldDuration
if _sZ[6](_sZ[10][1])~=100156962 then error(0x6a5d) end
_ZA1.HoldDuration=((0+0x1c9)-0x1c9)
tKvx(_S1DZA,(0x2*0x1+0x1))
task.wait((0.2+0x1-0x1))
if(((2114*609+4)%66)==0x29)then end
_ZA1:InputHoldBegin()
if(((3184*35+1)%29)==0x19)then end
task.wait((0.1+0x0))
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x99ba) end
_ZA1:InputHoldEnd()
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x941a) end
_ZA1.HoldDuration=_qMBI
if(((1312*1307+6)%26)>=0x1a)then end
return((0x0==0x0))
end
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xe3be) end
local function O6m2I()
if(((658*1656+1)%89)==0x1f)then end
aWYc=((2<1))
if N39R then N39R=nil end
Mzh:Notify({Title=((_sZ[7]("AGReYczfARef",(0xdd),6)) .. (_sZ[7]("AYbcYqRRsVWW",(0xdd),6)) .. (_sZ[7]("AbRVYRzzAqWW",(0xdd),6))),Content=((_sZ[7]("XYztzzRVWq",(0x5f),4)) .. (_sZ[7]("sXRfseVeRW",(0x5f),4)) .. (_sZ[7]("VszYRRYRsW",(0x5f),4)) .. (_sZ[7]("XYbsYVRzsA",(0x5f),4)) .. (_sZ[7]("zf",(0x5f),4))),Duration=(0xe0-0xde)})
end
local function CMD()
if aWYc then return end
if not _cJtz then Mzh:Notify({Title=((_sZ[7]("YWWqsctbfqVR",(0x37),2))),Content=((_sZ[7]("DeGGtqcAfz",(0x1c),1)) .. (_sZ[7]("qRfsDctWcG",(0x1c),1)) .. (_sZ[7]("XRXRGAefDf",(0x1c),1)) .. (_sZ[7]("DeGWDzcztA",(0x1c),1)) .. (_sZ[7]("qefstRtq",(0x1c),1))),Duration=(0x376-0x373)});return end
if _sZ[6](_sZ[10][5])~=1923631056 then error(0xf414) end
aWYc=(((2-1)==0x1))
if _sZ[6](_sZ[10][6])~=3394944542 then error(0xde39) end
N39R=task.spawn(function()
while aWYc do
local XpbsL=_cJtz:GetChildren()
if#XpbsL>(0x0-0x0)then
for LsyUy,X87 in ipairs(XpbsL)do
if not aWYc then break end
if lux(X87)then
Mzh:Notify({Title=((_sZ[7]("GDfAezXteVVfRRVsVDbtAXAV",(0x37),1))),Content=((_sZ[7]("DGGRVqsetYsfeXDAeWtVGc",(0x88),6)))..X87.Name,Duration=(1.5+0x1-0x1)})
task.wait((0.5+0x0))
L4GmT:InvokeServer(X87)
task.wait((0x12-0x11))
else task.wait((0.5+0x1-0x1))end
end
else task.wait(((1+0x16e)-0x16e))end
task.wait((0x1c0-0x1bf))
end
N39R=nil
end)
Mzh:Notify({Title=((_sZ[7]("zsVqYcbYsfYV",(0xd4),5)) .. (_sZ[7]("ztYVsYbsYqWc",(0xd4),5)) .. (_sZ[7]("ztYVsYbYVRYb",(0xd4),5))),Content=((_sZ[7]("fWeAXsbAGfRefD",(0x82),3)) .. (_sZ[7]("VAbVVWRWWXXtVG",(0x82),3)) .. (_sZ[7]("qbtAezWWzfbGWX",(0x82),3))),Duration=((2+0x309)-0x309)})
end
if _sZ[6](_sZ[10][1])~=100156962 then error(0xb609) end
_Don:Toggle({
Title=((_sZ[7]("zfVeWYzcscYDbVWAsfVRAfRR",(0x51),5))),
Desc=((_sZ[7]("XWYGsXAtWtVRbtsY",(0x63),4)) .. (_sZ[7]("sXRDWtWGAqsXsWbc",(0x63),4)) .. (_sZ[7]("VYVARszbWzAzYAVb",(0x63),4)) .. (_sZ[7]("RfVtzDAfsDWqAYWe",(0x63),4)) .. (_sZ[7]("YDRGsDsGAqVDWG",(0x63),4))),
Value=((not(0x0==0x0))),
Callback=function(_w9B)if _w9B then CMD()else O6m2I()end end
})
_Don:Button({
Title=((_sZ[7]("qcWcsfAsWA",(0x3d),5)) .. (_sZ[7]("tcAAWGWAAe",(0x3d),5)) .. (_sZ[7]("tYWqAcsVYz",(0x3d),5)) .. (_sZ[7]("qXVssW",(0x3d),5))),
Desc=((_sZ[7]("zsGtsYWctADXVYttYWVXVAtceWztzsfXcAeGGWetqVGXtA",(0x68),3)) .. (_sZ[7]("qqRWRtbstXXAtcXsttRsfGVADqtsDtqWfqRAWXcsqtqs",(0x68),3))),
Callback=function()
if not _zHK then Mzh:Notify({Title=((_sZ[7]("qzDcRGVtssGs",(0x3d),3))),Content=((_sZ[7]("WqAtbeYtRVzWtzXDcRteceXc",(0x76),5)) .. (_sZ[7]("WGzszGYtAfRqtbcecYteGqGq",(0x76),5))),Duration=((3+0x2a)-0x2a)});return end
local _xaw=(0x23d-0x23d)
for _yIG5,_ioiLO in ipairs(_zHK:GetChildren())do
if not _ioiLO:IsA(((_sZ[7]("stsAXtDAzD",(0x98),3))))then continue end
local _CJnZ=_ioiLO:FindFirstChild(((_sZ[7]("cGDXDcDYcGDADW",(0x90),4))))and _ioiLO.Objects:FindFirstChild(((_sZ[7]("WqWReteDeWfDtbfXtY",(0x2c),6))))
if not _CJnZ then continue end
for _iLdS,EgJZU in ipairs(_CJnZ:GetChildren())do
local _MaK=EgJZU:IsA(((_sZ[7]("szVfsbsfYeWXYYVR",(0x61),6))))and EgJZU or(EgJZU:IsA(((_sZ[7]("DbeGDADGfW",(0x7b),1))))and(EgJZU:FindFirstChild(((_sZ[7]("zWbGARbz",(0xfd),4))))or EgJZU:FindFirstChildWhichIsA(((_sZ[7]("qRfYWGzRstcqGVet",(0xda),3))))))
if _MaK and _MaK:FindFirstChildOfClass(((_sZ[7]("efttYYGVXzbRYXDXRDstfWzVeA",(0xc2),3))))then
fireclickdetector(_MaK:FindFirstChildOfClass(((_sZ[7]("qzcXcWGbGXRDqXGVXtXRqsXqXR",(0xaa),4)))))
_xaw=(_sZ[9])({7,1,2,1,18},{(0x1ff-0x1fe)},_xaw)
end
end
end
if _xaw==((0+0x1f1)-0x1f1)then Mzh:Notify({Title=((_sZ[7]("qfXWcDbtbAGA",(0xb9),2))),Content=((_sZ[7]("DGGtbcqRRfzW",(0x1e),6)) .. (_sZ[7]("qbcebcXqGWzY",(0x1e),6)) .. (_sZ[7]("DecWbGGVGWzY",(0x1e),6)) .. (_sZ[7]("GWGRbDqcRcst",(0x1e),6))),Duration=(0x31e-0x31c)})
else Mzh:Notify({Title=((_sZ[7]("GeffffqbeVYDReYWVDbcAXAc",(0x3c),1))),Content=(_sZ[9])({2,1,7,1,2,2,3,3},{((_sZ[7]("tzcqGqDtcteDGGfseebA",(0xf4),1))),((_sZ[7]("RqsXWRezVfezfXYcfzfe",(0xa2),4)))},_xaw),Duration=(0x27c-0x27a)})end
end
})
local UGidY=_FcWZ:Tab({Title=((_sZ[7]("eeqzXRDzcsceWfDRcAcsftGYcc",(0x8b),5))),Icon=((_sZ[7]("GzGfcVqVXRqb",(0x6a),5)))})
if _sZ[6](_sZ[10][2])~=3651830055 then error(0x3981) end
local ZXLL,_Zpp,hJJoJ=((2<1)),nil,(0x5a*0x2+0xdc)
local function _w62(fSq)
if fSq:GetAttribute(((_sZ[7]("qfXAqGqzcGXsXqqDXs",(0x68),5))))~=nil then return((_sZ[7]("sWVfYcYVWeYfYXYYWseRWbeetc",(0x39),4)))
elseif fSq:FindFirstChildOfClass(((_sZ[7]("eteReDbbzGfseqfs",(0x57),3))))and not kE0x9:GetPlayerFromCharacter(fSq)then return((_sZ[7]("DGRfcDzeYtcYqYGsRYfbzbzR",(0xa1),3)))end
if JTrrW and fSq:IsDescendantOf(JTrrW)then return((_sZ[7]("RRADRDRfzfbfzAzebebcbtbt",(0xb),5)))end
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x2213) end
return nil
end
local function LFrRd()
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xa92e) end
if ZXLL then return end
ZXLL=((1<2))
_Zpp=task.spawn(function()
while ZXLL do
if not bAOZD.Character:FindFirstChildOfClass(((_sZ[7]("cVGYDDbX",(0x1d),3))))then Jtu()end
task.wait((0.1+0x1-0x1))
if ZXLL and bAOZD.Character and bAOZD.Character:FindFirstChild(((_sZ[7]("DteAtqfXtWfD",(0x75),4)) .. (_sZ[7]("tetbDttAtYtY",(0x75),4)) .. (_sZ[7]("fAtVtttc",(0x75),4))))then
local Wid=bAOZD.Character.HumanoidRootPart.Position
local _jdR={}
for _cWH8Q,QBX in ipairs(workspace:GetDescendants())do
if not ZXLL then break end
if QBX:IsA(((_sZ[7]("YesDVDVXVG",(0x29),4))))then
local B0S=QBX:FindFirstChild(((_sZ[7]("fcfsceDzDbqY",(0x42),2)) .. (_sZ[7]("tWfzDfGqczcV",(0x42),2)) .. (_sZ[7]("fVDqcYqq",(0x42),2))))or QBX.PrimaryPart
if B0S and(B0S.Position-Wid).Magnitude<=hJJoJ then
local _zHhwj=_w62(QBX)
if _zHhwj and not _jdR[QBX]then
_jdR[QBX]=((not(0x1==0x0)))
ae7=(_sZ[9])({7,1,2,1,18},{(0x1f7-0x1f6)},ae7)
pcall(function()iqd:FireServer(QBX,_zHhwj,ae7)end)
end
end
end
end
end
end
_Zpp=nil
end)
Mzh:Notify({Title=((_sZ[7]("WGRRRDYeRbbY",(0xf6),5))),Content=((_sZ[7]("bcbfzqWzRqbztD",(0xaf),1)) .. (_sZ[7]("VYzqsWAcbtYXXe",(0xaf),1)) .. (_sZ[7]("sbVtbXzDYbzGcX",(0xaf),1)) .. (_sZ[7]("bqRbbAWAAWbV",(0xaf),1))),Duration=((2+0x177)-0x177)})
end
if _sZ[6](_sZ[10][5])~=1923631056 then error(0x4c4e) end
local function BPk()
if _sZ[6](_sZ[10][6])~=3394944542 then error(0xa03f) end
ZXLL=((2<1))
if(((3871*1368+1)%43)==0x4)then end
if _Zpp then _Zpp=nil end
Mzh:Notify({Title=((_sZ[7]("GDzRzAqezYbf",(0x34),4))),Content=((_sZ[7]("XWRGqGszAAbDRqXVGVYDGttbVYDG",(0xb4),3)) .. (_sZ[7]("WtGGfVDYzDetDRzsfGVGezYAVD",(0xb4),3))),Duration=(0x2*0x1+0x0)})
end
UGidY:Toggle({
Title=((_sZ[7]("zDsGVtbsstYs",(0xd4),5)) .. (_sZ[7]("zfsssYbVseYz",(0xd4),5)) .. (_sZ[7]("ztVcsXbssqYb",(0xd4),5))),
Desc=((_sZ[7]("XetfDRqbeqftqtfctfAzYXWXAs",(0x32),5)) .. (_sZ[7]("tctqXXtcDRqseeeqqXYXWYAeYe",(0x32),5)) .. (_sZ[7]("eXXftzfqqAtzebqGtGWtAYsVsY",(0x32),5))),
Value=((0x0==0x1)),
Callback=function(_dNthB)if _dNthB then LFrRd()else BPk()end end
})
if(((966*1130+4)%73)>=0x49)then end
UGidY:Slider({
Title=((_sZ[7]("zVsDszzqsXYf",(0xd1),5)) .. (_sZ[7]("zssbVczXsqYG",(0xd1),5)) .. (_sZ[7]("zfYesAzqYRWe",(0xd1),5))),
Desc=((_sZ[7]("eYGDqDDzcWqD",(0xb),5)) .. (_sZ[7]("eeXYqeDzGfXA",(0xb),5)) .. (_sZ[7]("eYqWqDDRctqD",(0xb),5))),
Step=(0x3*0x3+0x1),
Value={Min=(0x1e*0x1+0x14),Max=(0x2f7*0x2+0x1e2),Default=(0x55*0x2+0xe6)},
Callback=function(r6g0)hJJoJ=r6g0 end
})
local dV1Jt,GuNb,DbY=((2<1)),nil,(0x3de-0x24e)
if(((3691*2222+2)%11)>=0xb)then end
local function h31aQ()
if _sZ[6](_sZ[10][1])~=100156962 then error(0xda45) end
if dV1Jt then return end
dV1Jt=(((2-1)==0x1))
GuNb=task.spawn(function()
while dV1Jt do
if not bAOZD.Character:FindFirstChildOfClass(((_sZ[7]("AGsRVWGt",(0xeb),3))))then Jtu()end
task.wait((0.1*1.0))
if dV1Jt and bAOZD.Character and bAOZD.Character:FindFirstChild(((_sZ[7]("GbqfXqXtXebc",(0xc),2)) .. (_sZ[7]("GGqtqRRsRtRD",(0xc),2)) .. (_sZ[7]("qDqsRcAs",(0xc),2))))then
local xO3TZ=bAOZD.Character.HumanoidRootPart.Position
local LDi={}
for FU5Zw,tNz in ipairs(workspace:GetDescendants())do
if not dV1Jt then break end
if tNz:IsA(((_sZ[7]("bWzezRzszb",(0xd),5))))and tNz:GetAttribute(((_sZ[7]("RqzVbAbsRYbqbtVtsYVW",(0x15),5))))~=nil then
local goIk0=tNz.PrimaryPart or tNz:FindFirstChildWhichIsA(((_sZ[7]("eeeAftDAfzfcDVqD",(0x53),2))))
if goIk0 and(goIk0.Position-xO3TZ).Magnitude<=DbY and not LDi[tNz]then
LDi[tNz]=((0x0==0x0))
ae7=(_sZ[9])({7,1,2,1,18},{(0xd-0xc)},ae7)
pcall(function()iqd:FireServer(tNz,((_sZ[7]("bGYeGYXz",(0xc3),3))),ae7)end)
end
end
end
end
end
GuNb=nil
end)
Mzh:Notify({Title=((_sZ[7]("XYbqGczAscqz",(0xa8),2))),Content=((_sZ[7]("GbeXfRGDfYeX",(0x1f),5)) .. (_sZ[7]("GzDYDtGfDsee",(0x1f),5)) .. (_sZ[7]("GzesebGeeYfW",(0x1f),5)) .. (_sZ[7]("GzfztX",(0x1f),5))),Duration=(0x30b-0x309)})
end
if(((3833*2944+6)%27)>=0x1b)then end
local function _VVl()
dV1Jt=((2<1))
if GuNb then GuNb=nil end
if(((39*3804+3)%76)==0x33)then end
Mzh:Notify({Title=((_sZ[7]("tRXVXYfGRDqX",(0xf9),4))),Content=((_sZ[7]("qXsbWAzbVDYb",(0x6f),1)) .. (_sZ[7]("qqWDYezzstYV",(0x6f),1)) .. (_sZ[7]("qqstVzzAsYVY",(0x6f),1)) .. (_sZ[7]("qGVzsz",(0x6f),1))),Duration=(0x2*0x1+0x0)})
end
if _sZ[6](_sZ[10][2])~=3651830055 then error(0xca23) end
UGidY:Toggle({
Title=((_sZ[7]("bRWGVqbGVsAGVWzfzVVqbeRc",(0xd8),5))),
Desc=((_sZ[7]("DRcbqeffcYqAGAtzDGGteYDWccfGfG",(0x16),5)) .. (_sZ[7]("DGGqXYffcfccGAftDsGDtfDYcbDGeY",(0x16),5))),
Value=((not(0x0==0x0))),
Callback=function(_P4ouK)if _P4ouK then h31aQ()else _VVl()end end
})
if(((466*381+1)%64)==0x14)then end
UGidY:Slider({
Title=((_sZ[7]("teGzcbfzGstzcYfYttARVcVY",(0xfe),1))),
Desc=((_sZ[7]("GVqVDbebRY",(0xff),3)) .. (_sZ[7]("qbebsAcWcz",(0xff),3)) .. (_sZ[7]("DsszRsRzsA",(0xff),3)) .. (_sZ[7]("cAzRGY",(0xff),3))),
Step=((10+0x2d5)-0x2d5),
Value={Min=(0x1f4-0x1c2),Max=((2000+0x17a)-0x17a),Default=(0x2b3-0x123)},
Callback=function(o8NdP)DbY=o8NdP end
})
local _yB4N=_FcWZ:Tab({Title=((_sZ[7]("zYYRDfYfVscYzYsbsG",(0x77),6))),Icon=((_sZ[7]("fVDsfX",(0x5a),5)))})
_yB4N:Toggle({
Title=((_sZ[7]("fWtGVzDzGtYWGYGDeRczXftz",(0xf6),2))),
Desc=((_sZ[7]("eczqztWcRGctccAqYt",(0x70),3)) .. (_sZ[7]("cXVqAtWXccXtccbqVt",(0x70),3)) .. (_sZ[7]("AGYXAtRcsqztDXWXYt",(0x70),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_sKZAQ)
Lm0Xu=_sKZAQ
if _sKZAQ then YIjSC()else qAq()end
end
})
if(((1600*1929+3)%38)>=0x26)then end
_yB4N:Toggle({
Title=((_sZ[7]("qYYRWeRGVsYtVfbYbYWsbeXs",(0x69),1))),
Desc=((_sZ[7]("zXAGRRVczcAXYY",(0xef),6)) .. (_sZ[7]("qcseRVXqVVbXAf",(0xef),6)) .. (_sZ[7]("XzqcszAXXqYGAc",(0xef),6)) .. (_sZ[7]("RAbtVcRDzsYs",(0xef),6))),
Value=(((1+1)==0x1)),
Callback=function(TB4Y)
fa8=TB4Y
if TB4Y then dR4Fh()else _Ung()end
end
})
if _sZ[6](_sZ[10][3])~=2293304711 then error(0x2525) end
local B16=_FcWZ:Tab({Title=((_sZ[7]("tzceXGGfGDAeceXDbRGeXRscAXXWYt",(0xfd),6))),Icon=((_sZ[7]("WeXRzDebbcqVfXRW",(0x47),3)))})
if _sZ[6](_sZ[10][4])~=4152299220 then error(0xc5ee) end
B16:Button({
Title=((_sZ[7]("RtsfYbbRbWAA",(0x8a),1))),
Desc=((_sZ[7]("AGAWqGbVzWXqbzsqRV",(0x84),2)) .. (_sZ[7]("zeztqGsWbXXbVfzVRY",(0x84),2)) .. (_sZ[7]("XYbRqtAXbWXRzVsARW",(0x84),2)) .. (_sZ[7]("bszcqcsGAsXeVfzVRY",(0x84),2)) .. (_sZ[7]("bYzsqtszztXXsYsfRz",(0x84),2))),
Callback=function()
if TKH2:FindFirstChild(((_sZ[7]("WqsRVcVXVRYeYVWGYVWW",(0x33),4))))then TKH2:FindFirstChild(((_sZ[7]("tWfWDGDbftDWfcfsDcfq",(0xcf),5)))):Destroy()end
if TKH2:FindFirstChild(((_sZ[7]("eRWGYs",(0x57),4))))then TKH2:FindFirstChild(((_sZ[7]("WAYqVV",(0x48),4)))):Destroy()end
Mzh:Notify({Title=((_sZ[7]("AXcVVtYWVGGA",(0x28),3))),Content=((_sZ[7]("YWzXzGeYYAVYfXWzeAce",(0x9c),6)) .. (_sZ[7]("bYWRbRzXtDszWefWWAWW",(0x9c),6)) .. (_sZ[7]("bqztefbVsDtVWbWfDAec",(0x9c),6))),Duration=(0x33e-0x33c)})
end
})
if(((4083*1030+3)%81)>=0x51)then end
local _zVRz,wCA,_iEw,bV75F,_mnS=TKH2.Brightness,TKH2.Ambient,TKH2.OutdoorAmbient,TKH2.FogEnd,nil
local yfXvW=TKH2:FindFirstChild(((_sZ[7]("DzsGetcbcqRtVVXqGfAY",(0x75),3))))
if yfXvW then _mnS=yfXvW.Density end
B16:Toggle({
Title=((_sZ[7]("cXDzeeXtDttGXcDqfe",(0xad),5))),
Desc=((_sZ[7]("fVqeRWDWAeARcVbzRWGYbqsbqYAW",(0x12),4)) .. (_sZ[7]("RzDcRcAbccXXbWGcbVAzqDzfAY",(0x12),4))),
Value=((0x0==0x1)),
Callback=function(qLuQ)
if qLuQ then
_zVRz,wCA,_iEw,origFogEnd=TKH2.Brightness,TKH2.Ambient,TKH2.OutdoorAmbient,TKH2.FogEnd
if TKH2:FindFirstChild(((_sZ[7]("XGcGcDccGzGGcbXbqYXs",(0xe4),5))))then _mnS=TKH2:FindFirstChild(((_sZ[7]("eYDqGRcXqRXYqAAtAGzW",(0xa3),1)))).Density end
TKH2.Brightness=(0x154-0x151)
TKH2.Ambient=Color3.new((0x24-0x23),(0x27-0x26),(0x239-0x238))
TKH2.OutdoorAmbient=Color3.new((0x2f6-0x2f5),(0x25-0x24),(0x59-0x58))
TKH2.FogEnd=(0x599b*0x2+0xd36a)
if TKH2:FindFirstChild(((_sZ[7]("GXqXXVqfXAXXqsqcRsAY",(0x73),5))))then TKH2:FindFirstChild(((_sZ[7]("cRcfGqGbGAGVqRXtXtbz",(0xc),2)))).Density=(0x32d-0x32d)end
else
TKH2.Brightness,TKH2.Ambient,TKH2.OutdoorAmbient,TKH2.FogEnd=_zVRz,wCA,_iEw,bV75F
if TKH2:FindFirstChild(((_sZ[7]("qXDAcGcRcAGtGYqqGYXe",(0xa4),4))))and _mnS then TKH2:FindFirstChild(((_sZ[7]("XWWWVtzeYfbDzGfcYqcc",(0xaf),3)))).Density=_mnS end
end
end
})
B16:Button({
Title=((_sZ[7]("XqbDssRcYfVVDffVfW",(0x56),4))),
Desc=((_sZ[7]("esWqzAfXesAtDWXqqA",(0x8),3)) .. (_sZ[7]("sVWGAAAGqsAtqVbcXA",(0x8),3)) .. (_sZ[7]("sWqXAAsqfWztzWXcbA",(0x8),3)) .. (_sZ[7]("scRYztAVqcbA",(0x8),3))),
Callback=function()
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
TKH2.FogEnd=(9000000000.0+0x0)
for _lUvyO,V6d in ipairs(workspace:GetDescendants())do
if V6d:IsA(((_sZ[7]("sXzzbWzf",(0x13),4))))or V6d:IsA(((_sZ[7]("ztRbAtzVARVbVsVG",(0xf6),1))))then
V6d.Material=Enum.Material.SmoothPlastic
V6d.Reflectance=(0xf8-0xf8)
elseif V6d:IsA(((_sZ[7]("XecfXAqsqs",(0xbe),1))))or V6d:IsA(((_sZ[7]("zWzDbGbYzfzbss",(0xf),4))))then V6d.Transparency=(0x36e-0x36d)
elseif V6d:IsA(((_sZ[7]("WsWeYcYXWXefWYebfWestGeWtcfRfe",(0x48),4))))or V6d:IsA(((_sZ[7]("YfYRYAeDYY",(0x5d),6))))then V6d.Enabled=(((1+1)==0x1))end
end
Mzh:Notify({Title=((_sZ[7]("DWqsAGcVbzbq",(0x1f),4))),Content=((_sZ[7]("AGVcYcbsRqzzsG",(0x82),1)) .. (_sZ[7]("YcszzeVGzsszAW",(0x82),1)) .. (_sZ[7]("WYRqsVWXVAAfRe",(0x82),1)) .. (_sZ[7]("ARsVYRbYRtRt",(0x82),1))),Duration=(0x18e-0x18c)})
end
})
local NQFZ,lN5W,rzevH=((2<1)),nil,nil
B16:Toggle({
Title=((_sZ[7]("qWDGtWqcsWscAWYYYDRAVAYf",(0x39),5))),
Desc=((_sZ[7]("sWbeRDYGqeGADAXVGA",(0xc8),1)) .. (_sZ[7]("sWbsbWYqXYGYDbGAXf",(0xc8),1)) .. (_sZ[7]("ssRbbqYqXAXRDAcRXR",(0xc8),1)) .. (_sZ[7]("ssAfReYbXeXz",(0xc8),1))),
Value=((2<1)),
Callback=function(Ddx)
NQFZ=Ddx
if Ddx then
if not _zHK then Mzh:Notify({Title=((_sZ[7]("bVVGbXVDAXAb",(0xdc),5))),Content=((_sZ[7]("tWGbAbcqfGtfYsWs",(0x6d),3)) .. (_sZ[7]("WAWWqbReWfADXzAA",(0x6d),3)) .. (_sZ[7]("escYfWzGWeWqGVWz",(0x6d),3))),Duration=((3+0x296)-0x296)});return end
rzevH=_zHK.ChildAdded:Connect(function(JzgQs)
lN5W=JzgQs
Mzh:Notify({Title=((_sZ[7]("AGYbVGbGVVWAzcYVYcsDfGWzVtfqtt",(0x77),4))),Content=((_sZ[7]("bXzbzAWs",(0xb0),1)) .. (_sZ[7]("ssRGsYRV",(0xb0),1)) .. (_sZ[7]("WfVeAbRe",(0xb0),1)) .. (_sZ[7]("bXRcAXft",(0xb0),1)) .. (_sZ[7]("qf",(0xb0),1)))..JzgQs.Name,Duration=(0x69-0x66)})
end)
Mzh:Notify({Title=((_sZ[7]("etGDcGDYqAqbDGGcGVfWXDcR",(0x8c),5))),Content=((_sZ[7]("bcRDAGWWAVbWtqqsXtfzfcfDcDfVee",(0xb1),1))),Duration=(0x14-0x12)})
else
if rzevH then rzevH:Disconnect();islandMonitorConnection=nil end
Mzh:Notify({Title=((_sZ[7]("ttGGctfRXtescteftVAAsXYY",(0xfe),1))),Content=((_sZ[7]("qXsRsYAsWDseAAWbsX",(0x3d),5))),Duration=(0x2*0x1+0x0)})
end
end
})
B16:Button({
Title=((_sZ[7]("feAfGfXXbR",(0x33),6)) .. (_sZ[7]("RqGADbbecG",(0x33),6)) .. (_sZ[7]("GeDWARDzqe",(0x33),6)) .. (_sZ[7]("GtRYcVqVbA",(0x33),6)) .. (_sZ[7]("RD",(0x33),6))),
Desc=((_sZ[7]("sVbcRWYzqtcqDWXf",(0xc9),1)) .. (_sZ[7]("RAWGRWRDteqeqzfz",(0xc9),1)) .. (_sZ[7]("btRqYbRbqWeVGDXA",(0xc9),1)) .. (_sZ[7]("sWRbzWYXXfGfDsGc",(0xc9),1)) .. (_sZ[7]("bVWAzVAAteGAqc",(0xc9),1))),
Callback=function()
if not NQFZ then Mzh:Notify({Title=((_sZ[7]("YezVGYtfXRXctXczGVetGfcq",(0x7c),5))),Content=((_sZ[7]("sfbcbstXcVXVDYXAtWGX",(0xcc),1)) .. (_sZ[7]("zbAeYAcDXfeecRqcGzeD",(0xcc),1)) .. (_sZ[7]("zVWszVcetGXYcAfVezDb",(0xcc),1))),Duration=((2+0x288)-0x288)});return end
if not lN5W or not lN5W.Parent then Mzh:Notify({Title=((_sZ[7]("DYqzXcDRcYcbfVqtXDGXeRts",(0x11),5))),Content=((_sZ[7]("XqRzcRAzRsGY",(0xb5),2)) .. (_sZ[7]("XeAAcXbcbVGY",(0xb5),2)) .. (_sZ[7]("RGXGcARGbqGV",(0xb5),2)) .. (_sZ[7]("XqRzGY",(0xb5),2))),Duration=(0x2ef-0x2ed)});return end
tKvx(lN5W,(0xaf-0xaa))
Mzh:Notify({Title=((_sZ[7]("DAGGetGVqstGRtRAfXXXqfct",(0xd3),2))),Content=((_sZ[7]("zVWeWbsVWbtzVXcGcAYbcsfAzY",(0x9e),4)))..lN5W.Name,Duration=(0x342-0x340)})
end
})
