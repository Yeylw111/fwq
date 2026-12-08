--[[ This file is protected by ylw ]]
local gQ={}
gQ[1],gQ[2],gQ[3]=string.byte,string.char,table.concat
gQ[4]=(function()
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
gQ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+gQ[1](s,i))%0x100000000 end
return h%0x100000000
end
gQ[5]={}
do local t="fWGsVeYtcDzAqXbR" for i=1,#t do gQ[5][gQ[1](t,i)]=i-1 end end
gQ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=gQ[2](gQ[4](gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=gQ[2]((gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=gQ[4](gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)],(k*j)%256) o[j]=gQ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=gQ[2]((gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=gQ[2](gQ[4](gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=gQ[5][gQ[1](s,i*2-1)]*16+gQ[5][gQ[1](s,i*2)] o[j]=gQ[2]((255-((e-(k+j*9)%256))%256)) end
end
return gQ[3](o)
end
gQ[9]=function(n8U,_GTA,...)
local YEs={}
local _HY=0
local _RCF={...}
local M3=1
while M3<=#n8U do
local uL=n8U[M3]
if uL==17 then M3=M3+1 _HY=_HY+1 YEs[_HY]=_GTA[n8U[M3]]
elseif uL==8 then M3=M3+1 _HY=_HY+1 YEs[_HY]=_RCF[n8U[M3]]
elseif uL==4 then _HY=_HY-1 YEs[_HY]=YEs[_HY]+YEs[_HY+1]
elseif uL==6 then _HY=_HY-1 YEs[_HY]=YEs[_HY]-YEs[_HY+1]
elseif uL==7 then _HY=_HY-1 YEs[_HY]=YEs[_HY]*YEs[_HY+1]
elseif uL==1 then _HY=_HY-1 YEs[_HY]=YEs[_HY]/YEs[_HY+1]
elseif uL==3 then _HY=_HY-1 YEs[_HY]=YEs[_HY]%YEs[_HY+1]
elseif uL==2 then _HY=_HY-1 YEs[_HY]=YEs[_HY]//YEs[_HY+1]
elseif uL==15 then _HY=_HY-1 YEs[_HY]=YEs[_HY]^YEs[_HY+1]
elseif uL==19 then _HY=_HY-1 YEs[_HY]=YEs[_HY]..YEs[_HY+1]
elseif uL==12 then _HY=_HY-1 YEs[_HY]=YEs[_HY]==YEs[_HY+1]
elseif uL==13 then _HY=_HY-1 YEs[_HY]=YEs[_HY]~=YEs[_HY+1]
elseif uL==9 then _HY=_HY-1 YEs[_HY]=YEs[_HY]<YEs[_HY+1]
elseif uL==11 then _HY=_HY-1 YEs[_HY]=YEs[_HY]<=YEs[_HY+1]
elseif uL==14 then _HY=_HY-1 YEs[_HY]=YEs[_HY]>YEs[_HY+1]
elseif uL==18 then _HY=_HY-1 YEs[_HY]=YEs[_HY]>=YEs[_HY+1]
elseif uL==16 then YEs[_HY]=-YEs[_HY]
elseif uL==5 then YEs[_HY]=not YEs[_HY]
elseif uL==10 then YEs[_HY]=#YEs[_HY]
end
M3=M3+1
end
return YEs[_HY]
end
do
local ok3,b=pcall(function() return gQ[1]("A",1)==65 and gQ[2](66)=="B" and gQ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x56bc) end
end
gQ[10]={"ce9eacb5b87d3961a634822e3f","edf0651b3b71d1f603c551ead5b2","3aeb1a5468911a3552e834c0c1e","0e21d22e1b8770ecd86","065f7c564eb9c3f","3c199c2c2ab8780"}
if gQ[6](gQ[10][1])~=611483613 or gQ[6](gQ[10][2])~=2373613937 or gQ[6](gQ[10][3])~=1596310667 or gQ[6](gQ[10][4])~=3455320618 or gQ[6](gQ[10][5])~=2118048074 or gQ[6](gQ[10][6])~=1042946811 then error(0xe0ef) end
gQ[11]=loadstring or load
local _nsv1=(gQ[11])(game:HttpGet(((gQ[7]("XXbVXRXYXVDYcYcWARzDAzYqzfDXzsDGDzcGDfcDtYtbYztWYAYqeceqeXWGVGVDVGRRGV",(0x86),4)) .. (gQ[7]("XzbDXtXXDGcXcccWtzttAezsDRztebDGczcWtRcDVftDYcYAYAGtYfVReGeGfXVbVXVV",(0x86),4)))))()
local Bzqm1=_nsv1:CreateWindow({
Title=((gQ[7]("DWtbsbtXtDYbVb",(0xfb),2))),
Icon=((gQ[7]("XAqczXzt",(0xa1),1))),
Author=((gQ[7]("bXXAbWcWXsAe",(0x4c),2))),
Folder=((gQ[7]("YsqtYXbzsRDfGt",(0xe3),3))),
Background=((gQ[7]("RqfsRbReRsAezezfXsXfXYqeqXAetqzqAszqYDcbDezVDGDcVXVcVssqtG",(0x67),4)) .. (gQ[7]("RXRfRDAVRGXqbXzfXbqqqcXfctAAAszzzcAGYDzGDWDVDVefcecVtstVYX",(0x67),4)) .. (gQ[7]("RsRsRDRqbbbtbeXGXfqYDsDVDWcDtbtbtXttYbYzYseXeRVRcqcetD",(0x67),4))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x910-0x6cc),(0x26*0xc+0x4)),
Transparency=(0.0+0x1-0x1),
Theme=((gQ[7]("DfzcAVzc",(0xaf),4))),
SideBarWidth=(0x1068-0xfa0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local A2F=Bzqm1.UIElements.Main
if A2F then
local KrfZz=Instance.new(((gQ[7]("GbstXGRfRebebYRe",(0x3c),5))))
KrfZz.Name=((gQ[7]("zeqzqbADzGAbAtzRzYDA",(0x98),4)))
KrfZz.Thickness=(1.5*1.0)
if(((3584*1168+1)%22)==0x9)then end
KrfZz.Color=Color3.fromRGB((0x7*0x2+0x2e),(0x12b-0x95),((255+0x339)-0x339))
KrfZz.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if gQ[6](gQ[10][1])~=611483613 then error(0xe044) end
local _dJdc=Instance.new(((gQ[7]("AVAWAWzVzfDzcfzGDtcG",(0xcf),6))))
_dJdc.Name=((gQ[7]("bzXXqXqzAbAVAbcqzszqDqYA",(0x22),2)))
_dJdc.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x21f-0x21f),Color3.fromRGB((0x5c*0x2+0x10),(0x21e-0x133),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x27*0x2+0x2a),(0x4a*0x2+0x2a),(0x5fa-0x4fb))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x23b-0x213),(0x29*0x2+0x30),(0x27*0x6+0x15))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x258-0x244),((70+0x26)-0x26),(0x7*0x1c+0x4))),
ColorSequenceKeypoint.new((0x8-0x7),Color3.fromRGB((0x4*0x2+0x0),(0x11*0x1+0x3),(0x168-0x12c)))
})
_dJdc.Enabled=((1<2))
_dJdc.Offset=Vector2.new((0x1bb-0x1bb),(0xbf-0xbf))
if(((670*811+4)%22)==0xb)then end
KrfZz.Parent=A2F
_dJdc.Parent=KrfZz
if(((785*616+3)%18)>=0x12)then end
task.spawn(function()
local mH8=(0x460-0x438)
while A2F and A2F.Parent do
task.wait((0.01*1.0))
_dJdc.Rotation=(_dJdc.Rotation+mH8*(0.1+0x1-0x1))%(0x36d8-0x3570)
end
end)
end
if gQ[6](gQ[10][2])~=2373613937 then error(0x588f) end
Bzqm1:EditOpenButton({
Title=((gQ[7]("GYWsXsWGfbfsbs",(0x90),2))),
Icon="",
CornerRadius=UDim.new((0x276-0x276),(0x19b-0x18b)),
StrokeThickness=(0x20f-0x20d),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xe0)-0xe0),Color3.fromRGB((0x12*0xb+0x2),(0x19f-0xb4),(0xb*0x2+0xe9))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x6ae-0x654),(0x2a8-0x1fe),(0x25*0x6+0x21))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x171-0x153),(0xabe-0xa50),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0xb8-0xb7),Color3.fromRGB((0x28-0x1e),(0x237-0x219),(0xb40-0xaf0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
Bzqm1:Tag({
Title=((gQ[7]("fVDXAsRtAzztbeDRDX",(0xdd),4)) .. (gQ[7]("fsqtqzReqGAXbtcDDR",(0xdd),4))),
Color=Color3.fromHex(((gQ[7]("fXtXtXWsetGDVD",(0x21),1))))
})
if(((1680*362+1)%61)==0x35)then end
Bzqm1:Tag({
Title=((gQ[7]("GGWbVGRDRY",(0x98),3)) .. (gQ[7]("zYtsqAGsYf",(0x98),3)) .. (gQ[7]("fWGDAYzzXG",(0x98),3)) .. (gQ[7]("VWbzqY",(0x98),3))),
Color=Color3.fromHex(((gQ[7]("XfAfARAzADsGse",(0xf8),5))))
})
Bzqm1:Tag({
Title=((gQ[7]("AGbtqbcebzbAcRRAXDDAbGqqVWeb",(0x2a),5)))..os.date(((gQ[7]("XYeDGfsRVzWDYVGz",(0xe6),1)))),
Color=Color3.fromHex(((gQ[7]("sXYbfRVcbbsXbX",(0xdf),3))))
})
if(((325*4088+6)%68)>=0x44)then end
local _Zn0=game:GetService(((gQ[7]("WbWYWzRXfqRcfA",(0x53),6))))
local _flsR=game:GetService(((gQ[7]("zXDeDRDVcetDYqYbtc",(0xc2),6)) .. (gQ[7]("zVDDDYtqtYYccfYY",(0xc2),6))))
if gQ[6](gQ[10][3])~=1596310667 then error(0x55f2) end
local KB4=game:GetService(((gQ[7]("qYAqDGbDXbtVszDG",(0x56),3))))
local _vKAN=game:GetService(((gQ[7]("XGRcRVRVXWAsAcAGcADf",(0x73),1))))
if gQ[6](gQ[10][4])~=3455320618 then error(0x5f25) end
local _lDiCJ=game:GetService(((gQ[7]("etVAVGWYscGVGAfY",(0xaa),2)) .. (gQ[7]("VtsbsXVsscGVfAGe",(0xaa),2))))
local zYhA3=game:GetService(((gQ[7]("RYWbGYeRbtWbbeAbAYsbctsX",(0x78),3))))
local tKF=_Zn0.LocalPlayer
if(((3700*1973+5)%56)==0x13)then end
local qxV=_flsR:WaitForChild(((gQ[7]("ebezVfYfVGez",(0x8e),5))))
if gQ[6](gQ[10][5])~=2118048074 then error(0x5123) end
local _fwh=workspace:FindFirstChild(((gQ[7]("zRcbztAszbAfDscRDVccDW",(0xab),4))))
local QxFW=workspace:FindFirstChild(((gQ[7]("DbDRcXDVcczftq",(0xd3),6))))
if(((1590*1755+1)%39)>=0x27)then end
local q43CW=QxFW and QxFW:FindFirstChild(((gQ[7]("ztAqzqcW",(0x73),5))))
if gQ[6](gQ[10][6])~=1042946811 then error(0x8326) end
local ToQv4=QxFW and QxFW:FindFirstChild(((gQ[7]("sVRsbRbtbtbcRq",(0xbd),5))))
if gQ[6](gQ[10][1])~=611483613 then error(0xbca0) end
local _TiBS=workspace:FindFirstChild(((gQ[7]("cGctYRtDeRceYf",(0xb7),6))))
local _ix9IY=((0+0x17d)-0x17d)
if gQ[6](gQ[10][2])~=2373613937 then error(0xcbc2) end
if not _fwh then
_nsv1:Notify({Title=((gQ[7]("GqeqeGGYtbtA",(0x61),5))),Content=((gQ[7]("XzDqDRqc",(0x9),4)) .. (gQ[7]("ttteXfzG",(0x9),4)) .. (gQ[7]("cXXGYXcc",(0x9),4)) .. (gQ[7]("XczezfqD",(0x9),4)) .. (gQ[7]("tztq",(0x9),4))),Duration=((4+0x220)-0x220)})
return
end
local _TpyO=_flsR:FindFirstChild(((gQ[7]("seWfVzetsWRR",(0xab),3))))and _flsR.Events:FindFirstChild(((gQ[7]("zWDGYXYcYzVAeesc",(0xd9),1))))
if gQ[6](gQ[10][3])~=1596310667 then error(0x786a) end
local OHLz=_TpyO and _TpyO:FindFirstChild(((gQ[7]("qWAWAGzzcDcttbcYDAYettecetVcec",(0xa0),6))))
if(((1820*4018+6)%89)==0x6)then end
local _XkU=_TpyO and _TpyO:FindFirstChild(((gQ[7]("VsVssGGzsAGXGYfbbDfRftfsqb",(0x83),2))))
local _TfEz4=_flsR:WaitForChild(((gQ[7]("XWqbqbAVXqzVzfDtAWctcGcWYXcX",(0xc8),6))))
if(((1029*91+5)%81)==0x2a)then end
local function Zbd7()
local XNBJ=workspace:FindFirstChild(((gQ[7]("seGfWVRbfV",(0x9e),2))))
if gQ[6](gQ[10][4])~=3455320618 then error(0xb656) end
if not XNBJ then return nil end
local _CyisW=XNBJ:FindFirstChild(((gQ[7]("YYVDVYebeteXVeeR",(0x11),5))))
if gQ[6](gQ[10][5])~=2118048074 then error(0xb3a9) end
if not _CyisW then return nil end
if _CyisW:IsA(((gQ[7]("GfszVtsVWzGYsGGR",(0x1d),4))))then return _CyisW.Position
elseif _CyisW:IsA(((gQ[7]("VfsGGzGbfe",(0xb1),2))))then
local IEW4x=_CyisW.PrimaryPart
if IEW4x then return IEW4x.Position end
for IloOO,Exm in ipairs(_CyisW:GetDescendants())do
if Exm:IsA(((gQ[7]("RYbRRtRRbWqzXsbD",(0x23),6))))then return Exm.Position end
end
end
if(((2017*1165+2)%67)==0x6)then end
return nil
end
local function _HRF(_t4XvF)
local DDq4J=tKF.Character
if gQ[6](gQ[10][6])~=1042946811 then error(0x7c03) end
local _cUPuc=DDq4J and DDq4J:FindFirstChild(((gQ[7]("cGtVYeeXYWVqsAeR",(0x9f),6)) .. (gQ[7]("tGYAtstAVbVzVWee",(0x9f),6))))
if gQ[6](gQ[10][1])~=611483613 then error(0xbf22) end
if _cUPuc and _t4XvF then
_cUPuc.CFrame=CFrame.new(_t4XvF)
return((1<2))
end
if gQ[6](gQ[10][2])~=2373613937 then error(0x4676) end
return((not(0x0==0x0)))
end
local function trrD(AMIw,g1eb6)
if(((544*3798+5)%87)>=0x57)then end
if not AMIw then return end
if(((749*3590+3)%50)==0x1c)then end
g1eb6=g1eb6 or((3+0xf8)-0xf8)
if(((527*2960+5)%46)==0x8)then end
local _yMbsq=tKF.Character
if(((812*1554+1)%20)>=0x14)then end
local Eodq=_yMbsq and _yMbsq:FindFirstChild(((gQ[7]("sYeVbGcfzbXqfAGz",(0xae),3)) .. (gQ[7]("stbefGYsRRRqzzcA",(0xae),3))))
if not Eodq then return end
if AMIw:IsA(((gQ[7]("YGeVVqefGt",(0xd3),2))))and AMIw:GetPivot()then
Eodq.CFrame=AMIw:GetPivot()*CFrame.new((0x0-0x0),g1eb6,(0x0-0x0))
elseif AMIw:IsA(((gQ[7]("RVfbWAfcbbRzfYfs",(0x49),4))))then
Eodq.CFrame=AMIw.CFrame*CFrame.new((0x2e3-0x2e3),g1eb6,(0x352-0x352))
end
end
if(((1528*2692+4)%82)==0xb)then end
local NHF={Items={},NPCs={}}
local advg=((not(0x0==0x0)))
local WY3K=((2<1))
if gQ[6](gQ[10][3])~=1596310667 then error(0x2ba1) end
local function _LzR(wfoy7,O2gF,etC)
if not wfoy7 or not wfoy7:IsA(((gQ[7]("XcqRXsARqAqsAtcADWcV",(0x2d),2))))then return nil,nil end
local lFgS=Instance.new(((gQ[7]("GAfRfbfVfsWAWGWffR",(0xb0),5))))
if gQ[6](gQ[10][4])~=3455320618 then error(0x7f14) end
lFgS.FillColor=O2gF
lFgS.OutlineColor=O2gF
lFgS.FillTransparency=(0.5*1.0)
if(((1588*1829+5)%72)>=0x48)then end
lFgS.OutlineTransparency=(0.2*1.0)
lFgS.Adornee=wfoy7
if gQ[6](gQ[10][5])~=2118048074 then error(0xbc36) end
lFgS.Parent=wfoy7
if(((3874*1274+2)%14)==0x1)then end
local K28o=Instance.new(((gQ[7]("WVfzWqWWbcRcqeqsXzcqzXcq",(0x49),1))))
if(((2337*1682+6)%76)==0x2a)then end
K28o.Name=((gQ[7]("bbRXbWbARDXAXfze",(0x54),5)))
if gQ[6](gQ[10][6])~=1042946811 then error(0xf3c2) end
K28o.Adornee=wfoy7
K28o.Size=UDim2.new((0x2bd-0x2bd),(0x27*0x2+0x16),((0+0x19f)-0x19f),(0x19-0x5))
if(((3593*345+1)%92)>=0x5c)then end
K28o.StudsOffset=Vector3.new((0x222-0x222),(0x361-0x35f),(0x106-0x106))
if(((2100*1817+2)%91)==0x3d)then end
K28o.AlwaysOnTop=((not(0x1==0x0)))
K28o.Parent=wfoy7
if(((2297*1840+6)%81)>=0x51)then end
local _saP=Instance.new(((gQ[7]("tWzbWRYqtRAAAzGcRz",(0xbf),3))))
_saP.Size=UDim2.new((0x302-0x301),(0x0-0x0),(0x26-0x25),(0x0-0x0))
_saP.BackgroundTransparency=(0x383-0x382)
_saP.Text=etC
_saP.TextColor3=Color3.fromRGB((0x28*0x6+0xf),(0x1d*0x8+0x17),(0x1fe-0xff))
if gQ[6](gQ[10][1])~=611483613 then error(0xecbb) end
_saP.TextStrokeTransparency=(0.5+0x0)
_saP.Font=Enum.Font.GothamBold
_saP.TextSize=(0x124-0x118)
if(((2346*1529+6)%84)==0x36)then end
_saP.TextScaled=(((0x1+0x0)==0x1))
if gQ[6](gQ[10][2])~=2373613937 then error(0xd067) end
_saP.Parent=K28o
return lFgS,K28o
end
if(((2175*3509+6)%89)>=0x59)then end
local function Ipc1l()
if gQ[6](gQ[10][3])~=1596310667 then error(0x8cd6) end
for ILC6O,NMDTh in ipairs(NHF.Items)do
if NMDTh.highlight and NMDTh.highlight.Parent then NMDTh.highlight:Destroy()end
if(((1098*2862+4)%28)==0xf)then end
if NMDTh.billboard and NMDTh.billboard.Parent then NMDTh.billboard:Destroy()end
end
if gQ[6](gQ[10][4])~=3455320618 then error(0x5bcf) end
NHF.Items={}
end
if(((967*261+5)%70)==0x3b)then end
local function tucO()
if(((3240*2148+6)%64)>=0x40)then end
for WJJ,EvMhZ in ipairs(NHF.NPCs)do
if EvMhZ.highlight and EvMhZ.highlight.Parent then EvMhZ.highlight:Destroy()end
if EvMhZ.billboard and EvMhZ.billboard.Parent then EvMhZ.billboard:Destroy()end
end
if(((44*3454+3)%34)>=0x22)then end
NHF.NPCs={}
end
if gQ[6](gQ[10][5])~=2118048074 then error(0x185b) end
local function _VXrvw()
if(((1608*389+5)%89)>=0x59)then end
if not advg then return end
Ipc1l()
for YzW,_VE49 in ipairs(_fwh:GetChildren())do
local UzaU,ozQ0=_LzR(_VE49,Color3.fromRGB((0x1e2-0x1e2),((255+0x1de)-0x1de),((0+0x17c)-0x17c)),_VE49.Name)
if gQ[6](gQ[10][6])~=1042946811 then error(0xf186) end
if UzaU then table.insert(NHF.Items,{highlight=UzaU,billboard=ozQ0})end
end
end
local function _M4a()
if(((379*2053+5)%26)>=0x1a)then end
if not WY3K or not q43CW then return end
if(((3043*1684+1)%22)>=0x16)then end
tucO()
for AuJ,hDbqc in ipairs(q43CW:GetChildren())do
local XEeT=hDbqc:GetAttribute(((gQ[7]("tbYzectVeseeVfsAGXeW",(0x8a),6))))
local EKEcf=XEeT or((gQ[7]("GAXqbeWXXfXWfbAYAqRRDqAt",(0xb6),4)))
local VOcxT,FAEO=_LzR(hDbqc,Color3.fromRGB((0x3e2-0x2e3),(0x0-0x0),((0+0x313)-0x313)),EKEcf)
if gQ[6](gQ[10][1])~=611483613 then error(0xaa31) end
if VOcxT then table.insert(NHF.NPCs,{highlight=VOcxT,billboard=FAEO})end
end
end
_fwh.ChildAdded:Connect(function()if advg then _VXrvw()end end)
_fwh.ChildRemoved:Connect(function()if advg then _VXrvw()end end)
if gQ[6](gQ[10][2])~=2373613937 then error(0x8116) end
if q43CW then
q43CW.ChildAdded:Connect(function()if WY3K then _M4a()end end)
q43CW.ChildRemoved:Connect(function()if WY3K then _M4a()end end)
end
if gQ[6](gQ[10][3])~=1596310667 then error(0xe842) end
task.spawn(function()
while((not(0x1==0x0)))do
if advg then _VXrvw()end
if WY3K then _M4a()end
task.wait((0x223-0x222))
end
end)
if gQ[6](gQ[10][4])~=3455320618 then error(0x2152) end
local _f6AnO,nS1B=((0x0==0x1)),nil
if(((232*445+5)%51)==0xb)then end
local hIrx,qAvp,_tK8p,PsS=(0.1+0x1-0x1),(0.5*1.0),(0.3+0x0),(0x2*0x2+0x6)
local function _mqgu()
if(((3447*2976+6)%83)==0x44)then end
_f6AnO=((0x0==0x1))
if nS1B then nS1B=nil end
if(((739*3983+6)%76)>=0x4c)then end
_nsv1:Notify({Title=((gQ[7]("zDqsbXzRqt",(0x1f),5)) .. (gQ[7]("bDzGqqRVzc",(0x1f),5)) .. (gQ[7]("qbXGzGqRRb",(0x1f),5)) .. (gQ[7]("zcXsbz",(0x1f),5))),Content=((gQ[7]("DeYGeccYWXsstcszGzYzft",(0x4b),4)) .. (gQ[7]("eDDfsDGGcGGGeftGWtWD",(0x4b),4))),Duration=(0x153-0x151)})
end
if(((1220*2277+5)%82)==0x11)then end
local function xvZUA()
if _f6AnO then return end
if gQ[6](gQ[10][5])~=2118048074 then error(0x1d12) end
if not OHLz or not _XkU then
_nsv1:Notify({Title=((gQ[7]("AVzXXRcDtXqA",(0xdb),2))),Content=((gQ[7]("qVeGRRtVXqDsXYfzeWXcWcXtzzVYAVXXYV",(0xa),3)) .. (gQ[7]("qWWAXcsVGDsYXYbbGVDDAXAGczzsefRRVs",(0xa),3))),Duration=((3+0x338)-0x338)})
if gQ[6](gQ[10][6])~=1042946811 then error(0x7706) end
return
end
_f6AnO=(((2-1)==0x1))
nS1B=task.spawn(function()
while _f6AnO do
local _tPh=_fwh:GetChildren()
local ll7=workspace:FindFirstChild(((gQ[7]("XAbfXqbGqq",(0x23),6))))
local MEt1R=Zbd7()
local yWm99=tKF.Character and tKF.Character:FindFirstChild(((gQ[7]("tXVXeYeR",(0x19),5)) .. (gQ[7]("eAeteGez",(0x19),5)) .. (gQ[7]("YteteVVz",(0x19),5)) .. (gQ[7]("YeeDVDVz",(0x19),5))))
if#_tPh>(0x1f-0x1f)and ll7 and yWm99 and MEt1R then
local H584=nil
for Stw,KJv in ipairs(_tPh)do
if not _f6AnO then break end
if KJv:IsA(((gQ[7]("YDXzGRAfRt",(0x23),3))))or(KJv:IsA(((gQ[7]("ffGbGRfqGYbGbGbD",(0x35),1))))and KJv:IsDescendantOf(workspace))then
local jTP=KJv:GetPivot().Position
local s95=(Vector3.new(jTP.X,(0x11c-0x11c),jTP.Z)-Vector3.new(MEt1R.X,(0x0-0x0),MEt1R.Z)).Magnitude
if s95>=PsS then
H584=KJv
break
end
end
end
if H584 and _f6AnO then
trrD(H584)
task.wait(hIrx)
if not _f6AnO then break end
pcall(function()OHLz:FireServer(H584)end)
local HZT=(((1+1)==0x1))
local UJbs7=tick()
while tick()-UJbs7<qAvp do
if not _f6AnO then break end
if not H584:IsDescendantOf(workspace)then HZT=((1<2))break end
task.wait((0.02+0x1-0x1))
end
if not HZT then task.wait(hIrx);continue end
task.wait(hIrx)
if not _f6AnO then break end
trrD(ll7)
local _Kcaof=(((0x1-0x1)==0x2))
local _Bwi=tick()
local mMZv4=ll7:GetPivot().Position
while tick()-_Bwi<_tK8p do
if not _f6AnO then break end
local _OZ8=yWm99.Position
local fsr=(Vector3.new(_OZ8.X,(0x0-0x0),_OZ8.Z)-Vector3.new(mMZv4.X,(0x2dc-0x2dc),mMZv4.Z)).Magnitude
if fsr<=((2+0x281)-0x281)then _Kcaof=((1<2))break end
task.wait((0.02*1.0))
end
if not _Kcaof then task.wait(hIrx);continue end
task.wait(hIrx)
if not _f6AnO then break end
pcall(function()_XkU:FireServer()end)
task.wait(hIrx*(0x2c0-0x2be))
else
task.wait((0.5+0x1-0x1))
end
else
task.wait((0.5*1.0))
end
end
nS1B=nil
end)
_nsv1:Notify({Title=((gQ[7]("sDeDVWWXcRAz",(0xc4),1)) .. (gQ[7]("steeeeWXczcV",(0xc4),1)) .. (gQ[7]("sVYGYAWXDeAX",(0xc4),1))),Content=((gQ[7]("XWtGDfAzeYcAzfsqYbccWbtqYWfYsDefbDWRsVXfRXWsAeXRXWDz",(0x77),6)) .. (gQ[7]("qbDGeYzAtVVGDXtRGYeAtqfXVbssRGVDfcXYfGReAAWGXeDDbD",(0x77),6))),Duration=((2+0x337)-0x337)})
end
if gQ[6](gQ[10][1])~=611483613 then error(0x4d60) end
local function JhJsf()
if(((1224*1856+1)%68)>=0x44)then end
pcall(function()
local _WLj=tKF.Backpack
if _WLj then
local _MK51n=_WLj:FindFirstChildOfClass(((gQ[7]("tDYXYVtY",(0xc2),6))))
if _MK51n and tKF.Character then
tKF.Character.Humanoid:EquipTool(_MK51n)
end
end
end)
end
local _LHSe=Bzqm1:Tab({Title=((gQ[7]("ARXRttqVzYeq",(0x3c),6))),Icon=((gQ[7]("ctcqYDYA",(0xe5),1)))})
if gQ[6](gQ[10][2])~=2373613937 then error(0xa99f) end
local u4SO,_FkoC,U2wJw=((0x0==0x1)),(0xd2-0xaf),nil
local function OV9()
while u4SO do
local _vOCT=tKF.Character and tKF.Character:FindFirstChildOfClass(((gQ[7]("YXDecctttRtAtfYY",(0xd6),4))))
if gQ[6](gQ[10][3])~=1596310667 then error(0x45df) end
if _vOCT then _vOCT.WalkSpeed=_FkoC end
if gQ[6](gQ[10][4])~=3455320618 then error(0xcd17) end
task.wait((0.5+0x0))
end
end
_LHSe:Toggle({
Title=((gQ[7]("efRffWVeXtRW",(0x90),4))),
Desc=((gQ[7]("cfRqWfYcWt",(0x59),1)) .. (gQ[7]("bWDtszsttX",(0x59),1)) .. (gQ[7]("bRXzYtGzGW",(0x59),1)) .. (gQ[7]("csRDGcYVWz",(0x59),1)) .. (gQ[7]("RDDYszGA",(0x59),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(wl4c8)
u4SO=wl4c8
if wl4c8 then
if U2wJw then task.cancel(U2wJw)end
U2wJw=task.spawn(OV9)
else
if U2wJw then task.cancel(U2wJw);speedThread=nil end
local zFen=tKF.Character and tKF.Character:FindFirstChildOfClass(((gQ[7]("zscXYctstWVsefGG",(0xde),1))))
if zFen then zFen.WalkSpeed=(0x210-0x200)end
end
end
})
_LHSe:Slider({
Title=((gQ[7]("cGAeVttXYfGqYDtRfX",(0xee),6))),
Desc=((gQ[7]("DWqqRqYVWf",(0xbb),5)) .. (gQ[7]("qXDDReGGYq",(0xbb),5)) .. (gQ[7]("RDbsDzsXGb",(0xbb),5)) .. (gQ[7]("DRRDXX",(0xbb),5))),
Step=((1+0x185)-0x185),
Value={Min=(0x14*0x1+0x0),Max=(0x578-0x514),Default=(0x1d9-0x1b6)},
Callback=function(_q7AQ)_FkoC=_q7AQ end
})
if gQ[6](gQ[10][5])~=2118048074 then error(0x8453) end
local _pjIz8,rNb,CQu=((0x0==0x1)),(0x36-0x34),nil
local function y3zw()
if gQ[6](gQ[10][6])~=1042946811 then error(0x1a03) end
if CQu then CQu:Disconnect();CQu=nil end
local hIuJ=tKF.Character
if(((382*2359+4)%75)==0x47)then end
if not hIuJ then return end
if gQ[6](gQ[10][1])~=611483613 then error(0xc9ef) end
local WuYu=hIuJ:FindFirstChildOfClass(((gQ[7]("eYWcRzYqWbefesfY",(0x82),3))))
if gQ[6](gQ[10][2])~=2373613937 then error(0x4b83) end
local _TBw=hIuJ:FindFirstChild(((gQ[7]("ADzRzqcc",(0x39),2))))
if not WuYu or not _TBw then return end
if(((538*1460+6)%14)>=0xe)then end
WuYu.PlatformStand=((1<2))
_TBw.Anchored=((not(0x1==0x0)))
if gQ[6](gQ[10][3])~=1596310667 then error(0x9928) end
local cvkQ=workspace.CurrentCamera
if(((1760*1204+5)%54)==0x6)then end
CQu=_vKAN.Heartbeat:Connect(function(pkS)
if not _pjIz8 or not tKF.Character then stopFlight();return end
local _JLA=tKF.Character
local _R8JB=_JLA and _JLA:FindFirstChildOfClass(((gQ[7]("ftGDfVWtbXRRRVqb",(0x42),1))))
local pO3I=_JLA and _JLA:FindFirstChild(((gQ[7]("WbDVRzeG",(0xd6),3))))
if not _R8JB or not pO3I then stopFlight();return end
local Ip4iJ=_R8JB.MoveDirection*(rNb*pkS*((50+0x231)-0x231))
local eD1C6=pO3I.CFrame
local _FXO=cvkQ.CFrame
local Aq9=eD1C6:ToObjectSpace(_FXO).Position
local RmdvB=_FXO*CFrame.new(-Aq9.X,-Aq9.Y,-Aq9.Z+(0x10-0xf))
local KOMo=RmdvB.Position
local eQpQ=eD1C6.Position
local i57=CFrame.new(KOMo,Vector3.new(eQpQ.X,KOMo.Y,eQpQ.Z)):VectorToObjectSpace(Ip4iJ)
pO3I.CFrame=CFrame.new(eQpQ)*(RmdvB-KOMo)*CFrame.new(i57)
end)
end
if(((2124*3130+6)%63)>=0x3f)then end
local function xK5P3()
if CQu then CQu:Disconnect();CQu=nil end
local PVA=tKF.Character
if PVA then
local vma=PVA:FindFirstChildOfClass(((gQ[7]("ebcsbVbDWzXReWct",(0x3),3))))
if(((1886*1209+4)%23)==0x0)then end
local BAgt=PVA:FindFirstChild(((gQ[7]("zVDbDWze",(0xe5),6))))
if vma then vma.PlatformStand=(((0x1-0x1)==0x2))end
if(((3198*3186+3)%70)==0x43)then end
if BAgt then BAgt.Anchored=(((1+1)==0x1))end
end
end
_LHSe:Toggle({
Title=((gQ[7]("qbDRczYzscWR",(0x81),3))),
Desc=((gQ[7]("YVfWsAVqsbtesctztcWRcXzs",(0x75),1)) .. (gQ[7]("YzfcsYVbGGtGsDtbtVWRzeDX",(0x75),1))),
Value=(((1+1)==0x1)),
Callback=function(_yvvxx)_pjIz8=_yvvxx;if _yvvxx then y3zw()else xK5P3()end end
})
if(((3446*1752+5)%64)>=0x40)then end
_LHSe:Slider({
Title=((gQ[7]("zAYfeYDAVRsecXWRsDtzVzsW",(0x39),4))),
Desc=((gQ[7]("GDbqAzWcqG",(0xba),4)) .. (gQ[7]("ReGeXzXfWe",(0xba),4)) .. (gQ[7]("bGqcWbXDbc",(0xba),4)) .. (gQ[7]("GzAqXY",(0xba),4))),
Step=(0x1fb-0x1fa),
Value={Min=((1+0x294)-0x294),Max=((5+0x118)-0x118),Default=(0x60-0x5e)},
Callback=function(BcCPT)rNb=BcCPT end
})
if(((1945*2237+2)%88)==0x4d)then end
local Il7,Qx32k,_ypK,QBIuo=(((1+1)==0x1)),(0x25f-0x25e),nil,(0x155-0x155)
if gQ[6](gQ[10][4])~=3455320618 then error(0xdcc1) end
local function ORPU()
if not Il7 then return end
local fRtPF=tKF.Character
local lqfAB=fRtPF and fRtPF:FindFirstChild(((gQ[7]("WAGssVsXsWfX",(0x28),5)) .. (gQ[7]("szsGfAsssfWY",(0x28),5)) .. (gQ[7]("fsstGAGc",(0x28),5))))
if not lqfAB then return end
local MlR=workspace:Raycast(lqfAB.Position+Vector3.new((0x1bf-0x1bf),(0x2*0x2+0x1),(0x1c3-0x1c3)),Vector3.new((0x0-0x0),-(0x12*0x5+0xa),(0x1e2-0x1e2)))
if(((3942*1137+4)%62)>=0x3e)then end
QBIuo=(MlR and MlR.Position.Y or lqfAB.Position.Y)+Qx32k
end
if gQ[6](gQ[10][5])~=2118048074 then error(0x7c2b) end
local function _scqc9()
if(((218*289+2)%68)>=0x44)then end
if Il7 then return end
if gQ[6](gQ[10][6])~=1042946811 then error(0xfbde) end
Il7=(((0x1+0x0)==0x1))
if gQ[6](gQ[10][1])~=611483613 then error(0x751b) end
ORPU()
local _d0N=tKF.Character
if _d0N and _d0N:FindFirstChildOfClass(((gQ[7]("AtzDDzDGDYcWtfDV",(0xd4),6))))then _d0N:FindFirstChildOfClass(((gQ[7]("RDqWXzXAXszRzzzG",(0xd7),5)))).PlatformStand=((0x0==0x0))end
if gQ[6](gQ[10][2])~=2373613937 then error(0x5040) end
_ypK=task.spawn(function()
while Il7 do
local _C8LL=tKF.Character and tKF.Character:FindFirstChild(((gQ[7]("fRsRGfsW",(0x22),5)) .. (gQ[7]("GDGeGVsV",(0x22),5)) .. (gQ[7]("WeGeGGGV",(0x22),5)) .. (gQ[7]("WtGAsRGV",(0x22),5))))
if _C8LL then
_C8LL.CFrame=CFrame.new(_C8LL.Position.X,QBIuo,_C8LL.Position.Z)*CFrame.Angles((0x20d-0x20d),math.atan2(_C8LL.CFrame.LookVector.X,_C8LL.CFrame.LookVector.Z),(0x2f9-0x2f9))
_C8LL.Velocity=Vector3.new(_C8LL.Velocity.X,(0x25a-0x25a),_C8LL.Velocity.Z)
end
task.wait((0.03*1.0))
end
_ypK=nil
end)
end
local function _GWdbE()
Il7=((0x0==0x1))
if _ypK then _ypK=nil end
local RzbUL=tKF.Character
if RzbUL and RzbUL:FindFirstChildOfClass(((gQ[7]("ebGszVfDDzRRDWbt",(0x63),3))))then RzbUL:FindFirstChildOfClass(((gQ[7]("qRRtbzXDbWXXXGqc",(0x74),4)))).PlatformStand=(((0x1-0x1)==0x2))end
end
_LHSe:Toggle({
Title=((gQ[7]("XXYVDYYGcWzGztczVeVbDqYzVDRAzR",(0xc1),3))),
Desc=((gQ[7]("cAWXsGtAVXWfYAGeseezfqWA",(0x59),4)) .. (gQ[7]("ccWRVVtDVsstYXffsDezReRc",(0x59),4)) .. (gQ[7]("ctsDVctqGAGAYcsAWbezWbWb",(0x59),4))),
Value=(((1+1)==0x1)),
Callback=function(_NCqBx)if _NCqBx then _scqc9()else _GWdbE()end end
})
_LHSe:Slider({
Title=((gQ[7]("DeRVXeDzqzGqYqGsWsYAGAsG",(0x38),5))),
Desc=((gQ[7]("XARfqbAqRGqf",(0x26),1)) .. (gQ[7]("XeXtbXAqRGRc",(0x26),1)) .. (gQ[7]("XeqGbWAqXGXz",(0x26),1)) .. (gQ[7]("XVbYRYARRAqV",(0x26),1)) .. (gQ[7]("XzbAXeARXXXG",(0x26),1))),
Step=(0x1e4-0x1e3),
Value={Min=(0x131-0x130),Max=((3+0x360)-0x360),Default=(0x361-0x360)},
Callback=function(tAYB)Qx32k=tAYB;ORPU()end
})
if(((3330*2106+3)%19)==0xf)then end
_LHSe:Button({
Title=((gQ[7]("sffXARRfWWzGXfbRcDbVXqYzzzceeV",(0x30),6))),
Desc=((gQ[7]("GXeVWGbcVGXDRqGz",(0x3e),2)) .. (gQ[7]("eARfbcVzRzfRsfRY",(0x3e),2)) .. (gQ[7]("feWqVRfDRYsDRqqX",(0x3e),2)) .. (gQ[7]("WYeVWsbGVWXtbYGq",(0x3e),2)) .. (gQ[7]("XbRtsWqA",(0x3e),2))),
Callback=function()
local _HaD=Zbd7()
if _HaD then _HRF(_HaD);_nsv1:Notify({Title=((gQ[7]("VtesbRsAszXsGRGtAeReXfDR",(0x7b),6))),Content=((gQ[7]("YVsRfbstGDRG",(0xcf),6)) .. (gQ[7]("eVtsfXYcYfbb",(0xcf),6)) .. (gQ[7]("tbeAfXsbeRRf",(0xcf),6))),Duration=(0x2*0x1+0x0)})
else _nsv1:Notify({Title=((gQ[7]("qWDVcAqtAWAeXGDbcqzcRtbs",(0x11),5))),Content=((gQ[7]("GAXqbeWqAzbzfq",(0xb6),4)) .. (gQ[7]("qXRfGGAtXqWWqt",(0xb6),4)) .. (gQ[7]("qAGVRcqsWcbDXe",(0xb6),4))),Duration=((2+0x1b8)-0x1b8)})end
end
})
if(((2899*1731+5)%26)>=0x1a)then end
local acdMR=Bzqm1:Tab({Title=((gQ[7]("XtAVRsARbXqs",(0x23),1))),Icon=((gQ[7]("WbfYWGfz",(0x90),2)))})
acdMR:Toggle({
Title=((gQ[7]("YVWbfqeYVz",(0x7f),1)) .. (gQ[7]("GVtRGXfqGe",(0x7f),1)) .. (gQ[7]("fsfRVWszYD",(0x7f),1)) .. (gQ[7]("YDfzGt",(0x7f),1))),
Desc=((gQ[7]("GYeqVGWfcczt",(0xc1),1)) .. (gQ[7]("GcVAtVWqDDcD",(0xc1),1)) .. (gQ[7]("GAVzVfWfDDAA",(0xc1),1)) .. (gQ[7]("GDeGVWWXAtcA",(0xc1),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_ohUck)if _ohUck then xvZUA()else _mqgu()end end
})
if(((3157*3065+4)%91)==0x9)then end
local daD,_Qr2dD=((2<1)),nil
if(((2816*2275+6)%75)>=0x4b)then end
local function _GkK3(xxl5w)
if gQ[6](gQ[10][3])~=1596310667 then error(0xcadc) end
if not xxl5w or not xxl5w.Parent then return(((0x1-0x1)==0x2))end
if(((190*3885+6)%86)==0x20)then end
local GvQ=xxl5w:FindFirstChild(((gQ[7]("zXWbDbXGYWtGWGbeVeAV",(0xb1),3))))
if(((3258*2287+1)%74)>=0x4a)then end
if not GvQ then return((2<1))end
if(((80*2559+3)%50)==0x2c)then end
local _dKzP=GvQ:FindFirstChild(((gQ[7]("qDbsqeqsRDAeAeDecA",(0x79),1))))
if(((477*3296+6)%22)==0x5)then end
if not _dKzP or not _dKzP:IsA(((gQ[7]("fDWVWqRcbVRtqbqfAcDbzDctDctGtA",(0x4c),1))))then
for K01i,cyZ in ipairs(GvQ:GetChildren())do
if cyZ:IsA(((gQ[7]("bVXRXDqbqGXAzDzeztDzDetXtXtWcz",(0xd2),6))))then _dKzP=cyZ break end
end
end
if not _dKzP then return((not(0x0==0x0)))end
if(((1081*1930+3)%37)>=0x25)then end
local ZGu=_dKzP.HoldDuration
if(((3103*1669+4)%31)==0x9)then end
_dKzP.HoldDuration=(0x36b-0x36b)
trrD(xxl5w,(0x12-0xf))
task.wait((0.2+0x1-0x1))
if gQ[6](gQ[10][4])~=3455320618 then error(0x15e9) end
_dKzP:InputHoldBegin()
task.wait((0.1*1.0))
_dKzP:InputHoldEnd()
if(((1765*2224+4)%70)>=0x46)then end
_dKzP.HoldDuration=ZGu
return((1<2))
end
local function pWtTF()
if gQ[6](gQ[10][5])~=2118048074 then error(0x2c49) end
daD=(((1+1)==0x1))
if _Qr2dD then _Qr2dD=nil end
_nsv1:Notify({Title=((gQ[7]("WtcezRbX",(0xfe),5)) .. (gQ[7]("tezzbfAV",(0xfe),5)) .. (gQ[7]("tRbezAAD",(0xfe),5)) .. (gQ[7]("WzctAYbW",(0xfe),5)) .. (gQ[7]("YczR",(0xfe),5))),Content=((gQ[7]("YAzqAbeWtAYXsY",(0x13),6)) .. (gQ[7]("qtYsDezRVecGYb",(0x13),6)) .. (gQ[7]("zfDzecAYtWsRts",(0x13),6))),Duration=(0x3f-0x3d)})
end
local function _XVzQW()
if daD then return end
if(((2842*104+4)%42)==0x14)then end
if not _TiBS then _nsv1:Notify({Title=((gQ[7]("WfDGczqccGDe",(0xec),1))),Content=((gQ[7]("YDfbsRtbWGGf",(0xc6),5)) .. (gQ[7]("YzWzGetRseGR",(0xc6),5)) .. (gQ[7]("YzsRfetbfXWD",(0xc6),5)) .. (gQ[7]("YAGDGstXsRGt",(0xc6),5))),Duration=(0x1fd-0x1fa)});return end
daD=((0x0==0x0))
if(((3086*3742+1)%66)>=0x42)then end
_Qr2dD=task.spawn(function()
while daD do
local M3l=_TiBS:GetChildren()
if#M3l>(0x373-0x373)then
for e0In,_jpfuz in ipairs(M3l)do
if not daD then break end
if _GkK3(_jpfuz)then
_nsv1:Notify({Title=((gQ[7]("cbRVGzYcWffReWtXVbsqVYVV",(0x59),1))),Content=((gQ[7]("fAbXYDXWVsYzYqAGWzfXbe",(0xbb),3))).._jpfuz.Name,Duration=(1.5+0x1-0x1)})
task.wait((0.5+0x0))
_TfEz4:InvokeServer(_jpfuz)
task.wait((0x194-0x193))
else task.wait((0.5+0x0))end
end
else task.wait(((1+0xbd)-0xbd))end
task.wait((0xce-0xcd))
end
_Qr2dD=nil
end)
_nsv1:Notify({Title=((gQ[7]("VRAGeAcbte",(0xfb),3)) .. (gQ[7]("DDbVszzctW",(0xfb),3)) .. (gQ[7]("bRGtzRbXWW",(0xfb),3)) .. (gQ[7]("fARRze",(0xfb),3))),Content=((gQ[7]("WcRGVffYfVGA",(0x3f),2)) .. (gQ[7]("WsbDVsRqXtGA",(0x3f),2)) .. (gQ[7]("bDWbVfRqXtGA",(0x3f),2)) .. (gQ[7]("feRAGX",(0x3f),2))),Duration=(0x355-0x353)})
end
if gQ[6](gQ[10][6])~=1042946811 then error(0x5354) end
acdMR:Toggle({
Title=((gQ[7]("WGzqqzffzfADRWqscGbVzYzV",(0xd1),4))),
Desc=((gQ[7]("AGYGttDceesfcVVGWctG",(0x83),2)) .. (gQ[7]("ceztVbsXDseqectXWGfz",(0x83),2)) .. (gQ[7]("estzDRtGVccAVRsVtYfz",(0x83),2)) .. (gQ[7]("eGYcDDebeVcYWqGAtW",(0x83),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(tgloq)if tgloq then _XVzQW()else pWtTF()end end
})
if(((231*1053+1)%34)>=0x22)then end
acdMR:Button({
Title=((gQ[7]("AebAXsDRfc",(0x46),1)) .. (gQ[7]("qecYbVRzYW",(0x46),1)) .. (gQ[7]("qRbDceqbWz",(0x46),1)) .. (gQ[7]("AYqsXb",(0x46),1))),
Desc=((gQ[7]("VfffbARcRtWGDsebDX",(0x13),3)) .. (gQ[7]("sseWbAtzqtGGsGzbVX",(0x13),3)) .. (gQ[7]("fsWsqAcDVVWGcffXVX",(0x13),3)) .. (gQ[7]("DfzGXAzAWVqGtWcRYX",(0x13),3)) .. (gQ[7]("qGYfXADDbtGGeGAXVX",(0x13),3))),
Callback=function()
if not ToQv4 then _nsv1:Notify({Title=((gQ[7]("RfbDWAqeADft",(0x17),2))),Content=((gQ[7]("cWRYqtDYRzqc",(0x32),5)) .. (gQ[7]("cGbGXXDeqWbX",(0x32),5)) .. (gQ[7]("cGXAXGDYbeRW",(0x32),5)) .. (gQ[7]("csXWXADeXtqR",(0x32),5))),Duration=(0x349-0x346)});return end
local rGCiF=(0xa3-0xa3)
for _pP5,_rJCNh in ipairs(ToQv4:GetChildren())do
if not _rJCNh:IsA(((gQ[7]("DzDcDftqDe",(0xda),6))))then continue end
local IKz2B=_rJCNh:FindFirstChild(((gQ[7]("AYYVtDVeVbVbsV",(0xec),1))))and _rJCNh.Objects:FindFirstChild(((gQ[7]("YXYAYGYfeVVfVDsqVe",(0x90),6))))
if not IKz2B then continue end
for YW1k,tZqXq in ipairs(IKz2B:GetChildren())do
local _zexKp=tZqXq:IsA(((gQ[7]("fAfVfqWVRYXRbcRb",(0x38),6))))and tZqXq or(tZqXq:IsA(((gQ[7]("RDRtbRXARV",(0x39),6))))and(tZqXq:FindFirstChild(((gQ[7]("bWXWqbzR",(0x96),1))))or tZqXq:FindFirstChildWhichIsA(((gQ[7]("AAAVAqqVzYcRDczb",(0xe8),6))))))
if _zexKp and _zexKp:FindFirstChildOfClass(((gQ[7]("RRRDbARsbcXfXYbbAbAXzbzGqG",(0xfd),6))))then
fireclickdetector(_zexKp:FindFirstChildOfClass(((gQ[7]("qzqVAYAbAsDAzWADcDcctDYXcX",(0xc8),6)))))
rGCiF=(gQ[9])({8,1,17,1,4},{(0x1a-0x19)},rGCiF)
end
end
end
if rGCiF==((0+0x97)-0x97)then _nsv1:Notify({Title=((gQ[7]("DeqszzWYDGXA",(0xb5),3))),Content=((gQ[7]("RVAAzebeDYtb",(0xed),4)) .. (gQ[7]("RsDcAsbeceAs",(0xed),4)) .. (gQ[7]("RsDcDzbYDVtD",(0xed),4)) .. (gQ[7]("RYAXzWbVDXzc",(0xed),4))),Duration=(0x1c1-0x1bf)})
else _nsv1:Notify({Title=((gQ[7]("sWeWYsfeYqtffWectGWteYVA",(0xea),5))),Content=(gQ[9])({17,1,8,1,17,2,19,19},{((gQ[7]("GqtAtXsVebYYsbeWttqV",(0xe3),5))),((gQ[7]("DAzGetDYtYsDYbetGGXX",(0xf5),6)))},rGCiF),Duration=(0x2*0x1+0x0)})end
end
})
local KLv=Bzqm1:Tab({Title=((gQ[7]("teWbfWtzfDsecsVWGqGDecGRsW",(0xc8),5))),Icon=((gQ[7]("qGqWAVAGDRzD",(0xac),4)))})
if(((3043*3303+5)%80)==0x1c)then end
local aFi13,_wFa9,ZsN=(((1+1)==0x1)),nil,(0x12c0-0x1130)
if(((3731*867+2)%18)>=0x12)then end
local function _y2O(Yra)
if(((3703*1457+5)%92)==0x43)then end
if Yra:GetAttribute(((gQ[7]("VDVVYGYYebGDsDWYft",(0xfa),1))))~=nil then return((gQ[7]("WcGfWzfffffGRXRYXqXsXfXYqX",(0x58),2)))
elseif Yra:FindFirstChildOfClass(((gQ[7]("etetVcVDVeVWecef",(0x8e),5))))and not _Zn0:GetPlayerFromCharacter(Yra)then return((gQ[7]("bYRbqYWbXYebftDbWeDbttXb",(0x38),3)))end
if q43CW and Yra:IsDescendantOf(q43CW)then return((gQ[7]("RYWzDbzGsYGzcRsGYeezVRqG",(0x24),3)))end
if(((2613*3350+1)%34)==0x0)then end
return nil
end
if gQ[6](gQ[10][1])~=611483613 then error(0x97fc) end
local function Lb1()
if aFi13 then return end
if(((1456*1148+3)%47)==0x1d)then end
aFi13=(((2-1)==0x1))
_wFa9=task.spawn(function()
while aFi13 do
if not tKF.Character:FindFirstChildOfClass(((gQ[7]("fssesGfq",(0x2a),5))))then JhJsf()end
task.wait((0.1*1.0))
if aFi13 and tKF.Character and tKF.Character:FindFirstChild(((gQ[7]("VXeGesWR",(0xd0),2)) .. (gQ[7]("efVbVXVe",(0xd0),2)) .. (gQ[7]("YfeVVXGD",(0xd0),2)) .. (gQ[7]("YfetsRGt",(0xd0),2))))then
local hktV=tKF.Character.HumanoidRootPart.Position
local bGVP9={}
for _wLJhK,xHMF in ipairs(workspace:GetDescendants())do
if not aFi13 then break end
if xHMF:IsA(((gQ[7]("WGfXfWfXft",(0x2e),5))))then
local mI43=xHMF:FindFirstChild(((gQ[7]("qbYWDfsseGYeteWe",(0x91),3)) .. (gQ[7]("qRXftfXffsVeXVAV",(0x91),3))))or xHMF.PrimaryPart
if mI43 and(mI43.Position-hktV).Magnitude<=ZsN then
local O0w=_y2O(xHMF)
if O0w and not bGVP9[xHMF]then
bGVP9[xHMF]=((1<2))
_ix9IY=(gQ[9])({8,1,17,1,4},{((1+0x329)-0x329)},_ix9IY)
pcall(function()qxV:FireServer(xHMF,O0w,_ix9IY)end)
end
end
end
end
end
end
_wFa9=nil
end)
if(((3586*94+6)%16)==0xa)then end
_nsv1:Notify({Title=((gQ[7]("zWADetzqztsb",(0x1b),6))),Content=((gQ[7]("sGtYtfWAcfARqezXAXzqXRqzDVRA",(0xc8),1)) .. (gQ[7]("eqfeYWesbqzWDWXecWqzAGRVXb",(0xc8),1))),Duration=(0x3e-0x3c)})
end
if gQ[6](gQ[10][2])~=2373613937 then error(0x26c3) end
local function mHD()
if(((1920*3211+5)%12)==0x2)then end
aFi13=((0x0==0x1))
if _wFa9 then _wFa9=nil end
if gQ[6](gQ[10][3])~=1596310667 then error(0x6104) end
_nsv1:Notify({Title=((gQ[7]("qcARqbAsbRqW",(0x20),1))),Content=((gQ[7]("fDWRYWWXRYVXRbbqsc",(0x4a),2)) .. (gQ[7]("scWfYGRXRGVAfXbfst",(0x4a),2)) .. (gQ[7]("GAGRYWWfbbVAWWfRsY",(0x4a),2))),Duration=(0x98-0x96)})
end
if(((1664*1921+2)%24)==0x14)then end
KLv:Toggle({
Title=((gQ[7]("zbfeAYzVRf",(0x2),2)) .. (gQ[7]("fADbAVRYAG",(0x2),2)) .. (gQ[7]("zbzsRqAbDW",(0x2),2)) .. (gQ[7]("qYDbRf",(0x2),2))),
Desc=((gQ[7]("eqRVWqGqXDsGGfAAWzRVzGbXqRcYAqXWYXDRADVR",(0x2f),6)) .. (gQ[7]("WRWYbssGGfqYWtfczqXRRYcRqbXftVqbzReDAG",(0x2f),6))),
Value=((not(0x0==0x0))),
Callback=function(C57)if C57 then Lb1()else mHD()end end
})
KLv:Slider({
Title=((gQ[7]("GfDDsYbzWfXbVWDDDY",(0xe8),3)) .. (gQ[7]("DsGzGYzDRsGbeGeccY",(0xe8),3))),
Desc=((gQ[7]("eAYWfbAfAAeY",(0xd8),3)) .. (gQ[7]("RzAffbcfYDAY",(0xd8),3)) .. (gQ[7]("eAcWsbAftceY",(0xd8),3))),
Step=(0x312-0x308),
Value={Min=(0x226-0x1f4),Max=(0x2*0x3e8+0x0),Default=(0x48b-0x2fb)},
Callback=function(_sxC)ZsN=_sxC end
})
if(((1572*684+4)%38)==0xe)then end
local IZ82,mY8GL,Tyij=(((1+1)==0x1)),nil,((400+0x310)-0x310)
if gQ[6](gQ[10][4])~=3455320618 then error(0x52a0) end
local function S08()
if IZ82 then return end
if gQ[6](gQ[10][5])~=2118048074 then error(0x6f00) end
IZ82=((not(0x1==0x0)))
mY8GL=task.spawn(function()
while IZ82 do
if not tKF.Character:FindFirstChildOfClass(((gQ[7]("WtGDGYGf",(0x20),5))))then JhJsf()end
task.wait((0.1+0x0))
if IZ82 and tKF.Character and tKF.Character:FindFirstChild(((gQ[7]("WGDeXeVe",(0xc1),3)) .. (gQ[7]("VGXetVGt",(0xc1),3)) .. (gQ[7]("VsAetVbV",(0xc1),3)) .. (gQ[7]("VsYVDVqV",(0xc1),3))))then
local tOJg5=tKF.Character.HumanoidRootPart.Position
local _Db5={}
for cJOf,v7gKt in ipairs(workspace:GetDescendants())do
if not IZ82 then break end
if v7gKt:IsA(((gQ[7]("WDWtfRRAWV",(0x59),6))))and v7gKt:GetAttribute(((gQ[7]("XVXDqzAcAeDWztzfzYcW",(0x26),2))))~=nil then
local _BaxyA=v7gKt.PrimaryPart or v7gKt:FindFirstChildWhichIsA(((gQ[7]("sbbcbeqYbfXqAczs",(0x6f),1))))
if _BaxyA and(_BaxyA.Position-tOJg5).Magnitude<=Tyij and not _Db5[v7gKt]then
_Db5[v7gKt]=((not(0x1==0x0)))
_ix9IY=(gQ[9])({8,1,17,1,4},{((1+0x131)-0x131)},_ix9IY)
pcall(function()qxV:FireServer(v7gKt,((gQ[7]("GYcGWRXA",(0x9c),3))),_ix9IY)end)
end
end
end
end
end
mY8GL=nil
end)
if gQ[6](gQ[10][6])~=1042946811 then error(0x3b51) end
_nsv1:Notify({Title=((gQ[7]("RtDzzeXbqcRq",(0x5),1))),Content=((gQ[7]("qbzWtfqWtGtDAW",(0x11),4)) .. (gQ[7]("YRYbqtYDceAYcs",(0x11),4)) .. (gQ[7]("DqqzDqeAAAYWtA",(0x11),4))),Duration=(0x2*0x1+0x0)})
end
if(((2148*1785+6)%12)==0x8)then end
local function Gyjo()
IZ82=((2<1))
if mY8GL then mY8GL=nil end
_nsv1:Notify({Title=((gQ[7]("AAbbRWYGWqsf",(0x51),1))),Content=((gQ[7]("tYzzzXezzttGVW",(0x1d),6)) .. (gQ[7]("zVYXDzAGefzezf",(0x1d),6)) .. (gQ[7]("ADzeYszVAYVDts",(0x1d),6))),Duration=((2+0x3c)-0x3c)})
end
if gQ[6](gQ[10][1])~=611483613 then error(0xcb1c) end
KLv:Toggle({
Title=((gQ[7]("fteztDfztsezWftXtGWDcRzA",(0x70),5))),
Desc=((gQ[7]("ttWWGRYefeWb",(0x6c),4)) .. (gQ[7]("tYGzWGYVstfY",(0x6c),4)) .. (gQ[7]("ttWYfcYeWYGz",(0x6c),4)) .. (gQ[7]("tVWffzYtWeRz",(0x6c),4)) .. (gQ[7]("teGzWYYYWtWb",(0x6c),4))),
Value=((2<1)),
Callback=function(XyTCk)if XyTCk then S08()else Gyjo()end end
})
if gQ[6](gQ[10][2])~=2373613937 then error(0x4d76) end
KLv:Slider({
Title=((gQ[7]("WsbYAefYAtAbRDqszVbDzsAs",(0xcc),4))),
Desc=((gQ[7]("eGeeDeVW",(0xcf),3)) .. (gQ[7]("RtGsXeDY",(0xcf),3)) .. (gQ[7]("AYzVRfqY",(0xcf),3)) .. (gQ[7]("YGeeeYVW",(0xcf),3)) .. (gQ[7]("XetY",(0xcf),3))),
Step=(0x2*0x2+0x6),
Value={Min=(0xc*0x4+0x2),Max=(0x21*0x3c+0x14),Default=(0x1a*0xf+0xa)},
Callback=function(_Ax2K5)Tyij=_Ax2K5 end
})
local _zKpsM=Bzqm1:Tab({Title=((gQ[7]("VcVsVsRRDDDsRtcezs",(0x85),5))),Icon=((gQ[7]("cWDftt",(0xdf),4)))})
_zKpsM:Toggle({
Title=((gQ[7]("qVVDsVADqfXWqbYVAzRWYzft",(0x79),3))),
Desc=((gQ[7]("GVetYGfbeGADRecWDz",(0xb5),1)) .. (gQ[7]("GteVYGfXVbcDRtctzb",(0xb5),1)) .. (gQ[7]("GVVWeefWYYAbRtDVcs",(0xb5),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_kvq)
advg=_kvq
if _kvq then _VXrvw()else Ipc1l()end
end
})
_zKpsM:Toggle({
Title=((gQ[7]("YzfVfqtWWfsetYGGGzVffqGc",(0xc5),5))),
Desc=((gQ[7]("RAXGDbqsRDXY",(0xb8),3)) .. (gQ[7]("qzffDbzGXcbY",(0xb8),3)) .. (gQ[7]("RzDfcbbfeDbY",(0xb8),3)) .. (gQ[7]("ccVszbAGbcqY",(0xb8),3)) .. (gQ[7]("qGzAqY",(0xb8),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_BHPU)
WY3K=_BHPU
if _BHPU then _M4a()else tucO()end
end
})
local Y9xm=Bzqm1:Tab({Title=((gQ[7]("eGAXWRftGqfqGezsqXbYWsqzWezGXA",(0xa5),3))),Icon=((gQ[7]("XfAXAXAWAezbDcDR",(0x25),2)))})
Y9xm:Button({
Title=((gQ[7]("feXAGGXYqVfX",(0x1d),2))),
Desc=((gQ[7]("ADGDcXsXWbXcGXAGqttfVGbGzYqVGW",(0x5f),3)) .. (gQ[7]("XcsDAXDRzqGcRqYGbtzfDWGGXeDtfW",(0x5f),3)) .. (gQ[7]("tDVzVXWqYRscXbVGftssGsWGXetezW",(0x5f),3))),
Callback=function()
if KB4:FindFirstChild(((gQ[7]("qfzzzbzGDWcecftDYDDs",(0xcc),6))))then KB4:FindFirstChild(((gQ[7]("DbDYccctDcDbDDDWceDR",(0x6e),5)))):Destroy()end
if KB4:FindFirstChild(((gQ[7]("cbDszG",(0xed),6))))then KB4:FindFirstChild(((gQ[7]("GVWWfV",(0x3a),5)))):Destroy()end
_nsv1:Notify({Title=((gQ[7]("DXGefDtVfbsR",(0x68),1))),Content=((gQ[7]("zetGYcDcesYGcAsY",(0x3b),4)) .. (gQ[7]("YVzfezecDGetsYcG",(0x3b),4)) .. (gQ[7]("eGVtDAeeeecbVAet",(0x3b),4)) .. (gQ[7]("zYefsbDtVzVs",(0x3b),4))),Duration=(0x111-0x10f)})
end
})
local mHP,IYhR5,hEl,hqZ,_D4D=KB4.Brightness,KB4.Ambient,KB4.OutdoorAmbient,KB4.FogEnd,nil
if gQ[6](gQ[10][3])~=1596310667 then error(0x5f17) end
local SyswB=KB4:FindFirstChild(((gQ[7]("czAzAqAAzVzzAeceDWcs",(0xe4),5))))
if gQ[6](gQ[10][4])~=3455320618 then error(0xd4d0) end
if SyswB then _D4D=SyswB.Density end
Y9xm:Toggle({
Title=((gQ[7]("VzeVtYWWGAYeWGWsVX",(0x61),2))),
Desc=((gQ[7]("bAXRczXYzsYq",(0x4d),6)) .. (gQ[7]("RRXtcAAcXfYb",(0x4d),6)) .. (gQ[7]("RtXXcDXqzYtW",(0x4d),6)) .. (gQ[7]("XzbccAbGzYYR",(0x4d),6)) .. (gQ[7]("Asqstf",(0x4d),6))),
Value=((0x0==0x1)),
Callback=function(nnd)
if nnd then
mHP,IYhR5,hEl,origFogEnd=KB4.Brightness,KB4.Ambient,KB4.OutdoorAmbient,KB4.FogEnd
if KB4:FindFirstChild(((gQ[7]("ttzeDDDYDecXcftccfYb",(0xc5),4))))then _D4D=KB4:FindFirstChild(((gQ[7]("WGVfsVsWsfGcWAWsWAfD",(0x2a),4)))).Density end
KB4.Brightness=(0x18-0x15)
KB4.Ambient=Color3.new((0x293-0x292),(0x1f-0x1e),(0x31d-0x31c))
KB4.OutdoorAmbient=Color3.new((0xc-0xb),(0x307-0x306),(0x2d2-0x2d1))
KB4.FogEnd=(0x16e360-0x155cc0)
if KB4:FindFirstChild(((gQ[7]("zfefzbRRRXVqfzzAADYA",(0x7f),3))))then KB4:FindFirstChild(((gQ[7]("bzXzXqXAqVqzXezeAWzs",(0xd4),5)))).Density=(0x13e-0x13e)end
else
KB4.Brightness,KB4.Ambient,KB4.OutdoorAmbient,KB4.FogEnd=mHP,IYhR5,hEl,hqZ
if KB4:FindFirstChild(((gQ[7]("bVWGfYfsfGRzbXbebXXA",(0x58),4))))and _D4D then KB4:FindFirstChild(((gQ[7]("AqqGzbzzzAztDqDsDseD",(0x11),2)))).Density=_D4D end
end
end
})
if gQ[6](gQ[10][5])~=2118048074 then error(0x1804) end
Y9xm:Button({
Title=((gQ[7]("YesGfsVXsDeVcDcqAz",(0x74),1))),
Desc=((gQ[7]("qeYecXzXVReVDX",(0xad),2)) .. (gQ[7]("DDAAtctXzztYVc",(0xad),2)) .. (gQ[7]("YsDfAetfYYzfeD",(0xad),2)) .. (gQ[7]("qsebeXzbeGVzDz",(0xad),2)) .. (gQ[7]("cfebzcYGYq",(0xad),2))),
Callback=function()
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
KB4.FogEnd=(9000000000.0+0x0)
for IDYdb,fpKYj in ipairs(workspace:GetDescendants())do
if fpKYj:IsA(((gQ[7]("XebDRDRz",(0xc1),5))))or fpKYj:IsA(((gQ[7]("XfqRqVzqcWARDDcq",(0x90),1))))then
fpKYj.Material=Enum.Material.SmoothPlastic
fpKYj.Reflectance=(0x382-0x382)
elseif fpKYj:IsA(((gQ[7]("DXcsDfYWYW",(0xcc),1))))or fpKYj:IsA(((gQ[7]("AbqVqfAcAeDAcs",(0x28),2))))then fpKYj.Transparency=(0x28b-0x28a)
elseif fpKYj:IsA(((gQ[7]("XRqAXsqqAzAtcczWzWDWDfDVcAtseA",(0x4),2))))or fpKYj:IsA(((gQ[7]("XRbzqVXAXs",(0x7e),1))))then fpKYj.Enabled=(((0x1-0x1)==0x2))end
end
_nsv1:Notify({Title=((gQ[7]("cWeVGAtsWeWz",(0x5e),4))),Content=((gQ[7]("XYXDXssbYsVAVY",(0x18),3)) .. (gQ[7]("tsXbtfzDGYAzeW",(0x18),3)) .. (gQ[7]("cGVAGYcARWYbRf",(0x18),3)) .. (gQ[7]("tzzsWbzsXzDY",(0x18),3))),Duration=(0x116-0x114)})
end
})
if gQ[6](gQ[10][6])~=1042946811 then error(0xd290) end
local Vr8sP,c0k,lTQ=(((0x1-0x1)==0x2)),nil,nil
Y9xm:Toggle({
Title=((gQ[7]("tGszWbYsGzsseYfeRYVYWfbW",(0x6e),4))),
Desc=((gQ[7]("qbzWtGqfYAcfAftceq",(0x12),4)) .. (gQ[7]("qbDeDbAReXctAWeqtW",(0x12),4)) .. (gQ[7]("qRtADeARYVYWAfVXtA",(0x12),4)) .. (gQ[7]("qRtsYRqseAYG",(0x12),4))),
Value=(((1+1)==0x1)),
Callback=function(_oRP)
Vr8sP=_oRP
if _oRP then
if not ToQv4 then _nsv1:Notify({Title=((gQ[7]("GeWqXzGfWqAb",(0x9f),6))),Content=((gQ[7]("seqfWVzGcfsDGXAXbzVDcAqR",(0xa1),3)) .. (gQ[7]("WtzWWVqGAsGDAbVqbzWceDRR",(0xa1),3))),Duration=(0x30e-0x30b)});return end
lTQ=ToQv4.ChildAdded:Connect(function(laCj)
c0k=laCj
_nsv1:Notify({Title=((gQ[7]("cAsYVAtAVsGtYqsssqeXRAGeVRRzfR",(0x56),4))),Content=((gQ[7]("bVcDcYXttDDY",(0xfc),4)) .. (gQ[7]("beDfzeXeDXcW",(0xfc),4)) .. (gQ[7]("bVzAAVGzfA",(0xfc),4)))..laCj.Name,Duration=(0xdf-0xdc)})
end)
_nsv1:Notify({Title=((gQ[7]("ceeGWcYVeWRqWAGfbsGVfVqc",(0xa5),6))),Content=((gQ[7]("cfVXVstWWtsWYGfGWAeefVReVefRbf",(0x60),4))),Duration=(0x2*0x1+0x0)})
else
if lTQ then lTQ:Disconnect();islandMonitorConnection=nil end
_nsv1:Notify({Title=((gQ[7]("zRtteAzfYttfDsVGsscsVXWb",(0x31),4))),Content=((gQ[7]("AqDRbzzXtcXWDtDeAq",(0xd0),2))),Duration=(0x30-0x2e)})
end
end
})
if(((1717*2043+3)%11)==0xa)then end
Y9xm:Button({
Title=((gQ[7]("VYWDRcsqqbqz",(0x99),4)) .. (gQ[7]("VtbefcsDbzqD",(0x99),4)) .. (gQ[7]("VcRsfcscffbV",(0x99),4)) .. (gQ[7]("VtfbWt",(0x99),4))),
Desc=((gQ[7]("AXXbzWcfqbebcRAV",(0xc9),2)) .. (gQ[7]("bYzztAXWYYebqftf",(0xc9),2)) .. (gQ[7]("AccGXccYYXqstWec",(0xc9),2)) .. (gQ[7]("DAbWzXtsqzcbYXAY",(0xc9),2)) .. (gQ[7]("ADzVXWcfDfAqeV",(0xc9),2))),
Callback=function()
if not Vr8sP then _nsv1:Notify({Title=((gQ[7]("GVtWtzfbtVcfbAARDDXXRYbz",(0xb3),1))),Content=((gQ[7]("RRzscWqqDcAGqAcGDGXf",(0x8c),5)) .. (gQ[7]("ctDtqVDcztqRAXDRXYcV",(0x8c),5)) .. (gQ[7]("cfRADfDAqfAWAqXYcYAX",(0x8c),5))),Duration=(0x17f-0x17d)});return end
if not c0k or not c0k.Parent then _nsv1:Notify({Title=((gQ[7]("ebYYDseeVWtAWffcYzWzGRef",(0x65),2))),Content=((gQ[7]("DseDsbcesYsRteWzWtYcfz",(0x4d),4)) .. (gQ[7]("ebcRszVRtRVtGAtfstVf",(0x4d),4))),Duration=(0xc-0xa)});return end
trrD(c0k,(0x2*0x2+0x1))
_nsv1:Notify({Title=((gQ[7]("tRGGfWVXGtGAVAscGsesssGs",(0xcc),5))),Content=((gQ[7]("GtRVbzWtbzqDfXDRDARzDcAAGY",(0xb9),4)))..c0k.Name,Duration=(0xad-0xab)})
end
})
