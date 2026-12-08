--[[ This file is protected by ylw ]]
local pc={}
pc[1],pc[2],pc[3]=string.byte,string.char,table.concat
pc[4]=(function()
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
pc[6]=function(s)
local h=0
for i=1,#s do h=(h*131+pc[1](s,i))%0x100000000 end
return h%0x100000000
end
pc[5]={}
do local t="GzecbRtqsVAXYWDf" for i=1,#t do pc[5][pc[1](t,i)]=i-1 end end
pc[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=pc[2](pc[4](pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=pc[2]((pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=pc[4](pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)],(k*j)%256) o[j]=pc[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=pc[2]((pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=pc[2](pc[4](pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=pc[5][pc[1](s,i*2-1)]*16+pc[5][pc[1](s,i*2)] o[j]=pc[2]((255-((e-(k+j*9)%256))%256)) end
end
return pc[3](o)
end
pc[9]=function(RB,Sfa,...)
local NTt={}
local Kq=0
local CTu={...}
local Yq8=1
while Yq8<=#RB do
local v8=RB[Yq8]
if v8==11 then Yq8=Yq8+1 Kq=Kq+1 NTt[Kq]=Sfa[RB[Yq8]]
elseif v8==19 then Yq8=Yq8+1 Kq=Kq+1 NTt[Kq]=CTu[RB[Yq8]]
elseif v8==7 then Kq=Kq-1 NTt[Kq]=NTt[Kq]+NTt[Kq+1]
elseif v8==9 then Kq=Kq-1 NTt[Kq]=NTt[Kq]-NTt[Kq+1]
elseif v8==6 then Kq=Kq-1 NTt[Kq]=NTt[Kq]*NTt[Kq+1]
elseif v8==1 then Kq=Kq-1 NTt[Kq]=NTt[Kq]/NTt[Kq+1]
elseif v8==8 then Kq=Kq-1 NTt[Kq]=NTt[Kq]%NTt[Kq+1]
elseif v8==4 then Kq=Kq-1 NTt[Kq]=NTt[Kq]//NTt[Kq+1]
elseif v8==14 then Kq=Kq-1 NTt[Kq]=NTt[Kq]^NTt[Kq+1]
elseif v8==3 then Kq=Kq-1 NTt[Kq]=NTt[Kq]..NTt[Kq+1]
elseif v8==5 then Kq=Kq-1 NTt[Kq]=NTt[Kq]==NTt[Kq+1]
elseif v8==13 then Kq=Kq-1 NTt[Kq]=NTt[Kq]~=NTt[Kq+1]
elseif v8==17 then Kq=Kq-1 NTt[Kq]=NTt[Kq]<NTt[Kq+1]
elseif v8==15 then Kq=Kq-1 NTt[Kq]=NTt[Kq]<=NTt[Kq+1]
elseif v8==2 then Kq=Kq-1 NTt[Kq]=NTt[Kq]>NTt[Kq+1]
elseif v8==10 then Kq=Kq-1 NTt[Kq]=NTt[Kq]>=NTt[Kq+1]
elseif v8==12 then NTt[Kq]=-NTt[Kq]
elseif v8==16 then NTt[Kq]=not NTt[Kq]
elseif v8==18 then NTt[Kq]=#NTt[Kq]
end
Yq8=Yq8+1
end
return NTt[Kq]
end
do
local ok3,b=pcall(function() return pc[1]("A",1)==65 and pc[2](66)=="B" and pc[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xbdce) end
end
pc[10]={"66885fe3803e45f18e49e682f","b273aed725b7110e7f","fde354123b24de","38cb3aa38cc6","7cacebd3d50dd22f","43041ebb18160ccd8cc976"}
if pc[6](pc[10][1])~=4179007748 or pc[6](pc[10][2])~=3012904191 or pc[6](pc[10][3])~=1578964654 or pc[6](pc[10][4])~=3120359110 or pc[6](pc[10][5])~=1322768285 or pc[6](pc[10][6])~=1401387087 then error(0x1525) end
pc[11]=loadstring or load
local wBaw=(pc[11])(game:HttpGet(((pc[7]("cXzfecGDzGGVcVDqfbWAzbGXfqXRAfAeVVVY",(0xfc),6)) .. (pc[7]("cscXRYzRGAGWcVDADqDqYfYYYeYRAWXzVAsf",(0xfc),6)) .. (pc[7]("cVccetzAbAfWGzfVDczWztGXGGfqDDVfAzsX",(0xfc),6)) .. (pc[7]("GDGzfYcVfGDYDXWtGXYcXfXDAVWDVz",(0xfc),6)))))()
if pc[6](pc[10][1])~=4179007748 then error(0x8252) end
local uBm0=wBaw:CreateWindow({
Title=((pc[7]("VcsGbGqfqXqGRG",(0xfd),2))),
Icon=((pc[7]("tcbfRtRz",(0xd5),2))),
Author=((pc[7]("eqRDqqeADqVD",(0xb8),3))),
Folder=((pc[7]("eRzcDAftXWfcWe",(0x5c),1))),
Background=((pc[7]("sqsDsVsGqDbGcGeXRDRXtzRGRsbGGqcqcDcqfbzVeGefzWecWsWcYDYqYGXWfXDRftAVDqWRWzWVVGYbXY",(0xdc),4)) .. (pc[7]("sGqDsscfqstqtAtAetRXRAbVbAbccscscDbzcceYeAzqzRGXWsWVWtYDYcYcYeXYXcAfAsAeAbVbWzYAXD",(0xdc),4))),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x23*0x10+0x14),(0x49d-0x2d1)),
Transparency=(0.0+0x1-0x1),
Theme=((pc[7]("zzcVeVcR",(0xa9),5))),
SideBarWidth=(0x202-0x13a),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if pc[6](pc[10][2])~=3012904191 then error(0xd4f5) end
local sZ6Mu=uBm0.UIElements.Main
if pc[6](pc[10][3])~=1578964654 then error(0x31e7) end
if sZ6Mu then
local _AaYB=Instance.new(((pc[7]("DRWbWVfRDDDtWWWe",(0x6b),4))))
if pc[6](pc[10][4])~=3120359110 then error(0x9599) end
_AaYB.Name=((pc[7]("DDWfWeYtXXWcXsVfVfYG",(0xfa),6)))
if pc[6](pc[10][5])~=1322768285 then error(0x1656) end
_AaYB.Thickness=(1.5+0x0)
_AaYB.Color=Color3.fromRGB((0x2a8-0x26c),(0x6*0x2+0x8a),(0xd*0x13+0x8))
_AaYB.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local w4lq=Instance.new(((pc[7]("XGAzAYVYVGVGVDVfVcqb",(0xf1),5))))
if pc[6](pc[10][6])~=1401387087 then error(0x314f) end
w4lq.Name=((pc[7]("RAbWcWcAeDebeDfYzczYGYWX",(0x92),2)))
if(((3225*2587+5)%47)==0x1)then end
w4lq.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x131-0x131),Color3.fromRGB((0x137-0x6f),(0x16f3-0x1608),((255+0x4c)-0x4c))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xa*0xc+0x0),(0x45*0x2+0x34),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xce-0xa6),(0x2e*0x2+0x26),((255+0x326)-0x326))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x366)-0x366),(0x1f5-0x1af),(0x1a90-0x19c8))),
ColorSequenceKeypoint.new((0x24-0x23),Color3.fromRGB(((8+0x184)-0x184),(0x33e-0x32a),(0x7f8-0x7bc)))
})
w4lq.Enabled=((not(0x1==0x0)))
w4lq.Offset=Vector2.new(((0+0x322)-0x322),(0x296-0x296))
if(((1277*3355+4)%33)>=0x21)then end
_AaYB.Parent=sZ6Mu
w4lq.Parent=_AaYB
task.spawn(function()
local _YRkaq=((40+0x33e)-0x33e)
while sZ6Mu and sZ6Mu.Parent do
task.wait((0.01*1.0))
w4lq.Rotation=(w4lq.Rotation+_YRkaq*(0.1+0x0))%(0x258-0xf0)
end
end)
end
uBm0:EditOpenButton({
Title=((pc[7]("bqbAqAeXzfzAeA",(0x6e),6))),
Icon="",
CornerRadius=UDim.new((0x6f-0x6f),(0x280-0x270)),
StrokeThickness=(0x1fe-0x1fc),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x196)-0x196),Color3.fromRGB((0xb*0x12+0x2),(0x12b-0x40),(0x49*0x2+0x6d))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x384-0x32a),(0x15ea-0x1540),(0x18e7-0x17e8))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x12a-0x10c),(0x17*0x4+0x12),(0x1e*0x2+0xc3))),
ColorSequenceKeypoint.new((0x1b0-0x1af),Color3.fromRGB((0x4*0x2+0x2),(0x23f-0x221),(0x2d0-0x280)))
}),
Draggable=(((2-1)==0x1)),
})
if pc[6](pc[10][1])~=4179007748 then error(0x2924) end
uBm0:Tag({
Title=((pc[7]("sGqAcGtARczeRetbfV",(0xd7),6)) .. (pc[7]("qDVGeDRbbXzbcXcAfA",(0xd7),6))),
Color=Color3.fromHex(((pc[7]("ssVeqAsbtYqtbY",(0x22),2))))
})
uBm0:Tag({
Title=((pc[7]("cActYXGtfWXbDWDXVV",(0x76),6))),
Color=Color3.fromHex(((pc[7]("GDqtqRqGqfGYGf",(0x15),5))))
})
uBm0:Tag({
Title=((pc[7]("DeXfcYRGfRzfcRWWeWesYcGYWVAs",(0x85),6)))..os.date(((pc[7]("fAeVfsDXeDDVWYzt",(0x26),4)))),
Color=Color3.fromHex(((pc[7]("DAWDWRYDWzYqWc",(0xee),6))))
})
local function mNrWa(Aa7,_kE1,_n7G)
if pc[6](pc[10][2])~=3012904191 then error(0x3385) end
local function _ldpSk(PK22,_ZYS)
if(((1481*1527+5)%55)>=0x37)then end
if not _kE1.TeleportEnabled then return end
local _Z8C=_n7G.Character
local ZrF=_Z8C and _Z8C:FindFirstChild(((pc[7]("VRsGtfVc",(0xd3),6)) .. (pc[7]("VesbqRtW",(0xd3),6)) .. (pc[7]("seqDqRsV",(0xd3),6)) .. (pc[7]("seqXscsX",(0xd3),6))))
if ZrF then ZrF.CFrame=CFrame.new(PK22)end
end
local _ppa3f={
{n=((pc[7]("czzVYGzYffAzfeXWssDGVftYARsRRz",(0x31),6))),p=Vector3.new((3719.9501953125*1.0),(3.018573522567749+0x1-0x1),-(333.3118591308594+0x0))},
{n=((pc[7]("fYcRccDz",(0xbe),6)) .. (pc[7]("RADfeAez",(0xbe),6)) .. (pc[7]("RbcYDVcA",(0xbe),6)) .. (pc[7]("fYRceYWD",(0xbe),6)) .. (pc[7]("csGY",(0xbe),6))),p=Vector3.new((3617.91259765625+0x1-0x1),(3.1072206497192383+0x1-0x1),-(452.8206481933594+0x0))},
{n=((pc[7]("VWbtzYtGAbVAWeeszsDtAsqttbRWVb",(0xca),3))),p=Vector3.new((4527.65625*1.0),-(23.968238830566406+0x1-0x1),-(280.59356689453125+0x0))},
{n=((pc[7]("qzcWGWRDtWqGGXtsqG",(0x87),1)) .. (pc[7]("qWGRcDRetWqXGqRRtX",(0x87),1))),p=Vector3.new((3182.416748046875*1.0),(3.01859188079834*1.0),(426.5179138183594+0x1-0x1))},
{n=((pc[7]("XssYRssXAecXqVteee",(0xff),6))),p=Vector3.new((3678.237305+0x1-0x1),(3.01792+0x0),(693.114624*1.0))},
{n=((pc[7]("zbVXtAVWWcWc",(0x8d),3)) .. (pc[7]("cbsXtAtftezc",(0x8d),3)) .. (pc[7]("GRsXtAXfzGfc",(0x8d),3))),p=Vector3.new((2736.307617+0x0),(2.630299+0x0),-(1120.333008+0x1-0x1))},
{n=((pc[7]("DcVfAAYDVssfXVRsbYAqRYRRsDbRcqqV",(0x8d),2)) .. (pc[7]("etAfqzYfsGqeXVRbqXAbWfcXtzstbGcR",(0x8d),2))),p=Vector3.new((3964.504395+0x1-0x1),-(25.068211+0x1-0x1),-(854.057251+0x1-0x1))},
{n=((pc[7]("bszbzbRGeGzcRqqbbGeWqcbY",(0x55),5))),p=Vector3.new((3936.582764+0x0),(3.038293+0x1-0x1),(1136.326416*1.0))},
{n=((pc[7]("sAWtWeVDDeWztseGzqtcescDqteYGD",(0xb6),5))),p=Vector3.new((4476.997559+0x1-0x1),(3.037825+0x1-0x1),(906.802979*1.0))},
{n=((pc[7]("WsVeVGYAqssVXARWtzADqDteVYtYbb",(0x8),4))),p=Vector3.new((3434.377441+0x0),(42.931786*1.0),(2687.99707*1.0))},
{n=((pc[7]("GWttRAGstqRXzGbzbVDRXc",(0x71),5)) .. (pc[7]("qzGzbfqDzsRzRVzfbqVq",(0x71),5))),p=Vector3.new((753.757812+0x1-0x1),(3.039824+0x1-0x1),(998.132996+0x1-0x1))},
{n=((pc[7]("bYqXsXceRDqszR",(0xf5),6)) .. (pc[7]("VqbbsWtseARebe",(0xf5),6)) .. (pc[7]("VYqGcYVctYzDqG",(0xf5),6))),p=Vector3.new((820.745117+0x0),(2.766988+0x1-0x1),(1047.445679+0x0))},
{n=((pc[7]("bDfRezcXWs",(0xb8),6)) .. (pc[7]("ffeqzqDezz",(0xb8),6)) .. (pc[7]("cARbDAcRzG",(0xb8),6)) .. (pc[7]("eXftezcRWV",(0xb8),6)) .. (pc[7]("ezctDbGz",(0xb8),6))),p=Vector3.new((926.523376+0x1-0x1),(2.630995+0x0),(865.764771+0x0))},
{n=((pc[7]("WVXGfAXDfcWW",(0x24),1)) .. (pc[7]("WtsRffXWWRDt",(0x24),1)) .. (pc[7]("WtVDYAXWYzYt",(0x24),1)) .. (pc[7]("zVWsfcDGsWfX",(0x24),1)) .. (pc[7]("Xtzq",(0x24),1))),p=Vector3.new((947.84021+0x1-0x1),-(22.529087+0x0),(1216.085693+0x0))},
{n=((pc[7]("GbWfeGYbWVGqYDYRfb",(0x6),2)) .. (pc[7]("ffYAzYYzWVGsAGYRfe",(0x6),2))),p=Vector3.new(-(528.565552+0x0),(2.630996+0x0),(1331.981689*1.0))},
{n=((pc[7]("ctGAWtGsGXXAzGfVVYfzDDsRXXVDts",(0x47),6))),p=Vector3.new(-(323.869293+0x0),(3.037825+0x0),(37.14967+0x1-0x1))},
{n=((pc[7]("cAGsDfeVYbYR",(0xa8),4)) .. (pc[7]("cYDcWGeWYtYq",(0xa8),4)) .. (pc[7]("cADeDseXYzfc",(0xa8),4))),p=Vector3.new(-(219.560318+0x1-0x1),(3.039824+0x1-0x1),-(85.725433+0x0))},
{n=((pc[7]("qRbqVtcVRYqWzszftYGqfARcGWzAbG",(0x52),2))),p=Vector3.new(-(168.513733*1.0),(3.039+0x1-0x1),-(106.926529+0x0))},
{n=((pc[7]("VtYDWzVffsGXtAzcGD",(0xb7),5)) .. (pc[7]("VbfVWYVYDRzftXcXef",(0xb7),5))),p=Vector3.new(-(302.093567*1.0),(3.037825*1.0),-(167.621017+0x1-0x1))},
{n=((pc[7]("fAVAsRYcAY",(0x8d),5)) .. (pc[7]("VtYVXtAzYW",(0x8d),5)) .. (pc[7]("ARsWYtVVAA",(0x8d),5)) .. (pc[7]("fAAeVA",(0x8d),5))),p=Vector3.new(-(275.995209+0x1-0x1),(2.630996+0x0),-(139.985352+0x1-0x1))},
{n=((pc[7]("czfeXYGqWbVW",(0x7e),6))),p=Vector3.new((1038.969849+0x1-0x1),-(22.73295*1.0),(895.430237*1.0))},
{n=((pc[7]("YGsWtbXGtAtYAcRqccVebYRq",(0x21),4))),p=Vector3.new(-(50.147552*1.0),-(24.555279+0x1-0x1),(1462.145996+0x1-0x1))},
{n=((pc[7]("VcAsRtVtAccX",(0x18),6))),p=Vector3.new(-(1268.339233+0x0),(2.572412+0x0),(2560.060303*1.0))},
{n=((pc[7]("XbtcRbARbbtRVsbzbWsReAcV",(0x2e),4))),p=Vector3.new(-(1697.931885+0x0),(2.630666*1.0),(1284.567383+0x0))},
{n=((pc[7]("VDzWGebqetGXeetWRDGXtqXe",(0x6c),1))),p=Vector3.new(-(1600.602417+0x0),(2.631028+0x0),(1268.060059*1.0))},
{n=((pc[7]("tsRfeetAbRGqbGzfDW",(0xc9),6))),p=Vector3.new((847.062988+0x1-0x1),(194.115753+0x0),-(326.212708*1.0))},
{n=((pc[7]("bbqeVscWeRsR",(0x97),2)) .. (pc[7]("qRtcVAbARVsb",(0x97),2)) .. (pc[7]("RVAGcXtesXYt",(0x97),2)) .. (pc[7]("DctYeDsYcW",(0x97),2))),p=Vector3.new((3040.956055+0x1-0x1),(109.688538+0x0),(2711.069336+0x0))},
{n=((pc[7]("eYtstscbqbqW",(0x63),5))),p=Vector3.new((949.014954*1.0),(25.215754+0x1-0x1),(2897.654785+0x1-0x1))},
{n=((pc[7]("GeqtRWzRtsbs",(0x72),5)) .. (pc[7]("GetRRDzbbXqW",(0x72),5)) .. (pc[7]("YfGYRXqszRtD",(0x72),5)) .. (pc[7]("qsGWtfbVWA",(0x72),5))),p=Vector3.new(-(1651.38501+0x0),(2.414712+0x0),(3225.27832*1.0))},
{n=((pc[7]("VbtzRYsReeebqRzVGX",(0x4d),4))),p=Vector3.new((2934.893799+0x1-0x1),(2.956458+0x1-0x1),(1693.660034*1.0))},
{n=((pc[7]("XRqeRAAetsbqVcbWbf",(0x2f),4))),p=Vector3.new((2280.76709*1.0),(3.037836*1.0),(1982.3573*1.0))},
}
if(((1831*1314+5)%75)==0x19)then end
local _hpLSK={}
if(((1614*3437+2)%64)>=0x40)then end
for CruO,_TcB in ipairs(_ppa3f)do table.insert(_hpLSK,_TcB.n)end
local DMh=_hpLSK[(0x2a6-0x2a5)]or""
Aa7:Paragraph({Title=((pc[7]("tRcszqRXDWDV",(0x7a),4))),})
Aa7:Dropdown({Title=((pc[7]("bfeeGzbRWqWc",(0x90),4))),Values=_hpLSK,Value=_hpLSK[(0x22-0x21)],Callback=function(a3cox)DMh=a3cox end})
if(((2196*193+4)%21)==0xd)then end
Aa7:Button({Title=((pc[7]("YfsYRteGAWetszbAzRAzfX",(0xb5),3)) .. (pc[7]("sVqRWtfsfqWqqWfRcbeW",(0xb5),3))),Callback=function()
for _OEIBl,uo5xr in ipairs(_ppa3f)do if uo5xr.n==DMh then _ldpSk(uo5xr.p,uo5xr.n);return end end
end})
if(((3026*3150+5)%90)==0x36)then end
local cG9E={{n=((pc[7]("YDVXVtXf",(0x13),4)) .. (pc[7]("qGqeYctq",(0x13),4)) .. (pc[7]("tWYsqesq",(0x13),4)) .. (pc[7]("WGVqsRXf",(0x13),4)) .. (pc[7]("sbVW",(0x13),4))),p=Vector3.new((2905.1+0x0),-(337.11+0x0),(1733.39+0x0))},{n=((pc[7]("qqfAWzGstq",(0xe9),3)) .. (pc[7]("WcAYAGsYzG",(0xe9),3)) .. (pc[7]("fqDfcRcsAG",(0xe9),3)) .. (pc[7]("zGzXsq",(0xe9),3))),p=Vector3.new((3372.79*1.0),-(337.46+0x1-0x1),-(476.88+0x1-0x1))},{n=((pc[7]("fAqXqWGDVDXsqWXzGqVGseDettftYz",(0x9f),3))),p=Vector3.new((3943.85+0x1-0x1),-(337.12*1.0),-(201.67+0x0))},{n=((pc[7]("zWXsszftXfscAcYqYDsRYDeGqecWzb",(0xeb),1))),p=Vector3.new(-(208.57+0x1-0x1),-(337.05+0x1-0x1),-(97.18+0x1-0x1))}}
local EGX1={}
if(((322*2929+3)%79)==0x30)then end
for _rqn7,cGp in ipairs(cG9E)do table.insert(EGX1,cGp.n)end
if(((1494*668+6)%30)>=0x1e)then end
local oOLwD=EGX1[((1+0x176)-0x176)]or""
Aa7:Paragraph({Title=((pc[7]("RAAYVsteGzteeRcVcYYDRWftcGqRYG",(0x9e),3))),})
Aa7:Dropdown({Title=((pc[7]("tcGqGDbRGDtGceqWRbzfXbXRYXAfXW",(0x79),1))),Values=EGX1,Value=EGX1[(0xe5-0xe4)],Callback=function(lMM)oOLwD=lMM end})
if(((1263*1724+4)%58)==0x15)then end
Aa7:Button({Title=((pc[7]("tVRVXXqXbYAecqefVzbzRtqq",(0x8c),2)) .. (pc[7]("VAqRXsqeqsARtbbcsWcXbsqs",(0x8c),2))),Callback=function()for _P7qQ,C3g in ipairs(cG9E)do if C3g.n==oOLwD then _ldpSk(C3g.p,C3g.n);return end end end})
if pc[6](pc[10][3])~=1578964654 then error(0x98a6) end
local _RGu85={{n=((pc[7]("RYGYcGeXRtqDectfRW",(0xdb),5))),p=Vector3.new(-(678.77*1.0),-(337.12*1.0),-(104.65+0x1-0x1))},{n=((pc[7]("YqszqfXYtzqfAYtGbt",(0x19),4))),p=Vector3.new((3134.9+0x1-0x1),-(321.84+0x0),-(270.04+0x0))}}
local YM0={}
if(((2374*2380+2)%53)==0x17)then end
for JOyBq,l4h in ipairs(_RGu85)do table.insert(YM0,l4h.n)end
if pc[6](pc[10][4])~=3120359110 then error(0x599e) end
local cNwh=YM0[(0x2b-0x2a)]or""
Aa7:Paragraph({Title=((pc[7]("tszqczteeYzYqqeAcVqRzfec",(0x3f),5))),})
if(((34*3793+5)%40)==0x18)then end
Aa7:Dropdown({Title=((pc[7]("WDAVsXAsDeYAAWfGDfXXWRWV",(0x9a),5))),Values=YM0,Value=YM0[((1+0x4)-0x4)],Callback=function(rIF4)cNwh=rIF4 end})
if(((2846*3048+4)%70)==0x44)then end
Aa7:Button({Title=((pc[7]("sbzYetYtsstqVs",(0xd6),3)) .. (pc[7]("cGRAXtRGzYAqRD",(0xd6),3)) .. (pc[7]("zezDAGccXXceqf",(0xd6),3))),Callback=function()for _JTBQI,uRsbN in ipairs(_RGu85)do if uRsbN.n==cNwh then _ldpSk(uRsbN.p,uRsbN.n);return end end end})
if pc[6](pc[10][5])~=1322768285 then error(0xdda4) end
local oMN={{n=((pc[7]("AVWcXzDfYqcADztsRq",(0xd9),3))),p=Vector3.new((3315.72+0x0),(3.02+0x0),-(481.83+0x1-0x1))},{n=((pc[7]("sAfDYDVzDeWY",(0x36),5))),p=Vector3.new((3895.47+0x1-0x1),(3.02+0x0),-(179.65+0x1-0x1))},{n=((pc[7]("VfcbRVVGesbf",(0x43),4))),p=Vector3.new((3579.31*1.0),(8.41*1.0),(579.73+0x0))},{n=((pc[7]("cXGXfReYfDYA",(0xa8),4))),p=Vector3.new((4150.27*1.0),(2.63*1.0),(942.63*1.0))},{n=((pc[7]("eAXYXszADzYf",(0xba),4))),p=Vector3.new((4401.01+0x1-0x1),(3.04+0x1-0x1),(1607.59+0x1-0x1))},{n=((pc[7]("fWVGVWDWXqAAWYsWqVYYtYqD",(0xe7),4))),p=Vector3.new((4274.56+0x0),(2.63*1.0),(1200.6+0x0))},{n=((pc[7]("DqVVVXWsVc",(0xf9),4)) .. (pc[7]("AqDtqfqfWc",(0xf9),4)) .. (pc[7]("XXXGWDAcqf",(0xf9),4)) .. (pc[7]("DXsbsRWAse",(0xf9),4)) .. (pc[7]("AzDbqAAY",(0xf9),4))),p=Vector3.new((3744.05+0x1-0x1),(2.63+0x0),-(403.97*1.0))},{n=((pc[7]("DzVffeYXsebfYRYV",(0xb7),3)) .. (pc[7]("etzsbzfWDqXDcGYf",(0xb7),3)) .. (pc[7]("eceVcbtAVRRXXtYf",(0xb7),3))),p=Vector3.new(-(250.24+0x0),(2.63*1.0),-(82.67+0x0))}}
if(((2575*3653+2)%45)==0x17)then end
local q6m={}
if(((123*1737+1)%15)==0xc)then end
for n15O,rbc in ipairs(oMN)do table.insert(q6m,rbc.n)end
local aVo=q6m[(0x187-0x186)]or""
if(((2510*3584+4)%43)>=0x2b)then end
Aa7:Paragraph({Title=((pc[7]("qbtYfAcAzRDbcefAYVGRGcAV",(0x8a),6))),})
if(((2149*1862+5)%46)>=0x2e)then end
Aa7:Dropdown({Title=((pc[7]("AYAbceqebWzYtAceGzcWcXDz",(0xc2),6))),Values=q6m,Value=q6m[((1+0x321)-0x321)],Callback=function(_Mw7h)aVo=_Mw7h end})
if(((868*2123+3)%90)>=0x5a)then end
Aa7:Button({Title=((pc[7]("ftAcsYWGYtWesRDRYAtDzbes",(0x5),1)) .. (pc[7]("fqXzXtWGWDYYsbWzfqtGztzs",(0x5),1))),Callback=function()for iI7,mhN7 in ipairs(oMN)do if mhN7.n==aVo then _ldpSk(mhN7.p,mhN7.n);return end end end})
local _FD8Tl={{n=((pc[7]("RcbVqGcXRsbDDcXAsqzA",(0xa9),1))),p=Vector3.new((4517.21+0x0),-(24.83+0x1-0x1),(111.44+0x1-0x1))},{n=((pc[7]("DzGYWebRVRYAWAsWfeqc",(0x2d),3))),p=Vector3.new(-(918.75+0x1-0x1),(2.63*1.0),(1110.16+0x0))},{n=((pc[7]("DebzbYszbYcDtXzDGzRR",(0x69),2))),p=Vector3.new((2252.2+0x0),(2.63+0x1-0x1),(92.21+0x1-0x1))},{n=((pc[7]("DYstAffbAqAzfYXRXszG",(0x3),5))),p=Vector3.new((1150.41+0x0),(2.63+0x0),-(841.89+0x0))},{n=((pc[7]("esRGbqzeXcXqfYscAYqq",(0xc0),1))),p=Vector3.new(-(1620.28+0x1-0x1),(2.63+0x0),(1795.99+0x0))}}
if pc[6](pc[10][6])~=1401387087 then error(0x6b4a) end
local go58={}
for hCli,O7O5N in ipairs(_FD8Tl)do table.insert(go58,O7O5N.n)end
local _tyNF=go58[((1+0x313)-0x313)]or""
Aa7:Paragraph({Title=((pc[7]("RqbfWWzWfsYqGVDDAVYDYYsfYYWVqR",(0x52),6))),})
if(((3735*1771+2)%51)==0x31)then end
Aa7:Dropdown({Title=((pc[7]("XXXczRYRWAfXAVXbDVXbAtWcsttVXW",(0xd1),2))),Values=go58,Value=go58[(0x20f-0x20e)],Callback=function(_JLRa)_tyNF=_JLRa end})
Aa7:Button({Title=((pc[7]("eGftWAszRsbsbbAAqtebXffb",(0xba),3)) .. (pc[7]("ezbbcAzzfXqsRtGAXtsqVDDb",(0xba),3))),Callback=function()for b9P,Jeo in ipairs(_FD8Tl)do if Jeo.n==_tyNF then _ldpSk(Jeo.p,Jeo.n);return end end end})
local Qhvms={{n=((pc[7]("etGRAcAttGAbqeccAVRDDWbAssDAcf",(0xb1),3))),p=Vector3.new((4091.92*1.0),-(17.28+0x0),(2861.75+0x0))},{n=((pc[7]("VDRGResfbAbRsb",(0x42),4)) .. (pc[7]("bGbGVqtqbXssRV",(0x42),4)) .. (pc[7]("cfVXtARDsVRfbV",(0x42),4))),p=Vector3.new((2783.67+0x0),(2.63+0x0),-(413.05+0x0))},{n=((pc[7]("qteDczqfzseX",(0xc7),5)) .. (pc[7]("qsGzzGqeeGGt",(0xc7),5)) .. (pc[7]("qVeAzzqWetzb",(0xc7),5)) .. (pc[7]("qReXcV",(0xc7),5))),p=Vector3.new(-(399.23+0x0),(2.63*1.0),-(8.15*1.0))}}
local E0Cn8={}
if pc[6](pc[10][1])~=4179007748 then error(0x218f) end
for RRBh,_sXbsW in ipairs(Qhvms)do table.insert(E0Cn8,_sXbsW.n)end
local cmE=E0Cn8[(0x30-0x2f)]or""
if(((1951*1495+2)%22)==0x3)then end
Aa7:Paragraph({Title=((pc[7]("GRbWbDzcqYbXzs",(0x75),5)) .. (pc[7]("RtbbzqbVRqzXbD",(0x75),5)) .. (pc[7]("RtzbbfRtzGqYqD",(0x75),5))),})
if(((1138*1568+5)%21)==0x3)then end
Aa7:Dropdown({Title=((pc[7]("tRbzbAWbWzsX",(0x5),3)) .. (pc[7]("fbDeRAbbXzqX",(0x5),3)) .. (pc[7]("zbWeRAXbzzqX",(0x5),3)) .. (pc[7]("zqGeVX",(0x5),3))),Values=E0Cn8,Value=E0Cn8[((1+0x1e5)-0x1e5)],Callback=function(vJG)cmE=vJG end})
Aa7:Button({Title=((pc[7]("ztDVeAsWVztc",(0x2d),3)) .. (pc[7]("VtDVeAsYWeqc",(0x2d),3)) .. (pc[7]("bRRAYAeDXGqc",(0x2d),3)) .. (pc[7]("VRYVYAtWAztc",(0x2d),3))),Callback=function()for HXHou,ZOyB in ipairs(Qhvms)do if ZOyB.n==cmE then _ldpSk(ZOyB.p,ZOyB.n);return end end end})
local _Sktd={{n=((pc[7]("fsVfDqzqttzYVWYzsRDbfAcAefteGc",(0x6d),3))),p=Vector3.new((3440.26+0x1-0x1),(43.3*1.0),(2680.51*1.0))}}
if(((3500*611+3)%55)==0x1d)then end
local _KB8s={}
if pc[6](pc[10][2])~=3012904191 then error(0x1bb8) end
for PnEK,qBYxb in ipairs(_Sktd)do table.insert(_KB8s,qBYxb.n)end
if pc[6](pc[10][3])~=1578964654 then error(0xe345) end
local fUgMb=_KB8s[(0xf4-0xf3)]or""
Aa7:Paragraph({Title=((pc[7]("qGXzRYftAAtGGARq",(0x9),3)) .. (pc[7]("ctcbXDqcADRetYWe",(0x9),3)) .. (pc[7]("RGcqAseqDfRRRAAG",(0x9),3)) .. (pc[7]("AWGRRAzGWXRq",(0x9),3))),})
if(((2390*2650+1)%28)==0x3)then end
Aa7:Dropdown({Title=((pc[7]("etczGtRWWYcY",(0x62),3)) .. (pc[7]("YtAcftfWfYDY",(0x62),3)) .. (pc[7]("GbbcfteWbYcY",(0x62),3)) .. (pc[7]("RbDezteYGfeY",(0x62),3)) .. (pc[7]("WqYefteWGWcY",(0x62),3))),Values=_KB8s,Value=_KB8s[((1+0x172)-0x172)],Callback=function(ZFnp)fUgMb=ZFnp end})
Aa7:Button({Title=((pc[7]("WWcfDfGbeR",(0x3a),2)) .. (pc[7]("btGtWqeWYe",(0x3a),2)) .. (pc[7]("fqGbcbWzYz",(0x3a),2)) .. (pc[7]("WfcWffDbet",(0x3a),2)) .. (pc[7]("fA",(0x3a),2))),Callback=function()for y38yO,d8VN in ipairs(_Sktd)do if d8VN.n==fUgMb then _ldpSk(d8VN.p,d8VN.n);return end end end})
local TpH={{n=((pc[7]("zcVfXcfs",(0xe9),1)) .. (pc[7]("RcAtfVVA",(0xe9),1)) .. (pc[7]("qADtVfsX",(0xe9),1)) .. (pc[7]("zfAqsGfA",(0xe9),1)) .. (pc[7]("qbXA",(0xe9),1))),p=Vector3.new((3072.51+0x1-0x1),(3.02+0x1-0x1),(450.72+0x1-0x1))},{n=((pc[7]("RVzczzbXfVGAcXDGDecGDtYWzfXRDq",(0x87),4))),p=Vector3.new((4537.18+0x1-0x1),(2.57+0x0),(912.38*1.0))},{n=((pc[7]("sqfYYbVDDWWztt",(0xb6),5)) .. (pc[7]("WbYtVGYsDfVXGD",(0xb6),5)) .. (pc[7]("fVVXWzDsVYfYcs",(0xb6),5))),p=Vector3.new((755.83+0x1-0x1),(3.04*1.0),(1005.67+0x1-0x1))}}
if pc[6](pc[10][4])~=3120359110 then error(0x46f9) end
local _E4q={}
for iJeS4,_L3NO in ipairs(TpH)do table.insert(_E4q,_L3NO.n)end
local _dSL=_E4q[(0x283-0x282)]or""
if pc[6](pc[10][5])~=1322768285 then error(0x7672) end
Aa7:Paragraph({Title=((pc[7]("WWftbecbsG",(0x1e),3)) .. (pc[7]("DsActeXetb",(0x1e),3)) .. (pc[7]("VWfGGbXtRq",(0x1e),3)) .. (pc[7]("RWctzeVRtG",(0x1e),3)) .. (pc[7]("tGReAezb",(0x1e),3))),})
Aa7:Dropdown({Title=((pc[7]("ftssYGAAtWYXYcRz",(0x32),6)) .. (pc[7]("VeYGWfqVAWXsRYqW",(0x32),6)) .. (pc[7]("fsfGqDXDVVtsXfAG",(0x32),6))),Values=_E4q,Value=_E4q[(0x119-0x118)],Callback=function(DCby)_dSL=DCby end})
Aa7:Button({Title=((pc[7]("qfeeGzbWeqeXbs",(0xcc),5)) .. (pc[7]("zceDbsebeDbfGc",(0xcc),5)) .. (pc[7]("GzqXcWzbbGeszb",(0xcc),5))),Callback=function()for yW623,Ofv in ipairs(TpH)do if Ofv.n==_dSL then _ldpSk(Ofv.p,Ofv.n);return end end end})
end
local function t36y(_NBK,_Cy9,_cpUxx)
local dKp,KUd,Qec,tUaI4,j9jz,zUTF,iqcEJ,_Npy2=((0x0==0x1)),((0x0==0x0)),((0x0==0x0)),((1<2)),(((0x1+0x0)==0x1)),((not(0x1==0x0))),{},(0x222-0x222)
local function ifhh1(_DULep)
if _DULep.Team then
local _fFQ5=_DULep.Team.Name
if pc[6](pc[10][6])~=1401387087 then error(0xc7f1) end
local M4l={[((pc[7]("bXbbcReVzWcc",(0x7b),6)))]=((pc[7]("DzAzVRYfVbqf",(0x2),4))),[((pc[7]("ztzYGYDe",(0x95),2)))]=((pc[7]("zzAtYXGeVAYz",(0xd1),4))),[((pc[7]("cAzfzVDVDGDqDR",(0xba),5)))]=((pc[7]("AWDfbtRzRbzG",(0x4e),3))),[((pc[7]("AAtqGGRD",(0x7b),3)))]=((pc[7]("GGtWqYzAbeRq",(0xf3),5))),[((pc[7]("tDRVbRRfRRRRRDeY",(0x95),5)))]=((pc[7]("tDezztRbGfRW",(0x7e),1))),[((pc[7]("fzWtXsXGVYVttD",(0xa5),1)))]=((pc[7]("qbeqzsRDqRbc",(0x84),1))),[((pc[7]("YzDXWWWYWcWcYzYq",(0x7d),4)))]=((pc[7]("AYYGDRXqDXYA",(0xa3),5))),[((pc[7]("GcGcDfYD",(0x80),2)))]=((pc[7]("sWVGXtRXqDAR",(0xb5),2))),[((pc[7]("bVcXecefzWzVGfDY",(0x98),2)))]=((pc[7]("VYVctGAGAYbb",(0x21),6))),[((pc[7]("tfbXRWRWbzRfbfcV",(0x94),5)))]=((pc[7]("stfefbVGYfWV",(0xb6),5))),[((pc[7]("AYYeYDYbXqXf",(0x95),4)))]=((pc[7]("fcYsfeXYetqV",(0x27),3))),[((pc[7]("WVfcfXfcDsfG",(0x64),4)))]=((pc[7]("YsXVDVsVVqWqVDqbYc",(0xd3),2))),[((pc[7]("WcYWXAYVWb",(0x19),6)))]=((pc[7]("VctzetssefRb",(0x4d),4))),[((pc[7]("XcVcsAqGtXtVtqtqtetG",(0x7b),5)))]=((pc[7]("VssYDWADARWs",(0xe9),2))),[((pc[7]("eGGYzVzGfcWq",(0x84),2)))]=((pc[7]("GsbDqszcbzqb",(0x75),5))),[((pc[7]("efXzeGRcXcfRtReb",(0x21),3)))]=((pc[7]("WDctttcXXRWs",(0x86),3))),[((pc[7]("AXWbXXYqXb",(0x97),4)))]=((pc[7]("eRbbtWGzRXAR",(0xb5),1))),[((pc[7]("ADsRtWtqqXRV",(0xdd),1)))]=((pc[7]("teGqeXRbGRzD",(0x7e),4))),[((pc[7]("eAeezDfe",(0xa8),2)))]=((pc[7]("DAsDAcWXAVqb",(0xf6),4))),[((pc[7]("DRbeeGqDVYGXsA",(0xae),3)))]=((pc[7]("WDYcsYWqXetfVcsVRt",(0x33),6))),[((pc[7]("XcXqARAzXb",(0xf9),6)))]=((pc[7]("DXftzWfGYVGA",(0x1c),2))),[((pc[7]("VDsYszVqtVtXbXReeD",(0xcb),1)))]=((pc[7]("eAesWDetfVYe",(0xa0),6))),[((pc[7]("bfDzzGscceebRbWR",(0x1),3)))]=((pc[7]("DqYzYtYDVWXY",(0xe2),3))),[((pc[7]("WefGfeDDDsfDDq",(0x3f),5)))]=((pc[7]("cXXDReGXbYVR",(0xcb),3))),[((pc[7]("RftcRqRcbYcfbq",(0x93),6)))]=((pc[7]("sGAVYftbRYXW",(0xce),2))),[((pc[7]("DqWDGtfDqtWDVttY",(0x38),3)))]=((pc[7]("teRXDsebGsztzbbfbb",(0x1a),3))),[((pc[7]("qWqRtbtsRXbXbscXeb",(0xca),2)))]=((pc[7]("cGqWbYGRbDbGGYbeRV",(0xea),5))),[((pc[7]("VXXzsVVWsX",(0xbe),1)))]=((pc[7]("eWqebGGcRVsVfqsDXb",(0xb7),1))),[((pc[7]("VcXAXXXcARVYAb",(0xab),4)))]=((pc[7]("RzbffecYbRWcGsDXXY",(0x99),6))),[((pc[7]("tebDRsbbbtzzcVcbfA",(0xb1),2)))]=((pc[7]("VYcqRVsYRWbeszRzcRtfzbcstzzeeX",(0x44),4)))}
if pc[6](pc[10][1])~=4179007748 then error(0x3b8b) end
return M4l[_fFQ5]or _fFQ5
end
return((pc[7]("zRDWADWsYVVb",(0x71),6)))
end
local function pMb(_hYG)if _hYG.Team then return _hYG.Team.TeamColor.Color end;return Color3.fromRGB((0xd2-0xa),((200+0x243)-0x243),(0x9*0x2+0xb6))end
if(((239*696+6)%83)>=0x53)then end
local function _WTSv(_xDm)local _YH2=_xDm.Character;if not _YH2 then return(0x5-0x5)end;local _Q3SW=_YH2:FindFirstChildOfClass(((pc[7]("RfRzRYRfeRcqGYzt",(0xa),1))));if not _Q3SW then return(0x21b-0x21b)end;return math.floor(_Q3SW.Health)end
local function _sbB(ahLa)local u5W=_Cy9.Character;if not u5W then return(0x1ac-0x1ac)end;local WWzcZ=u5W:FindFirstChild(((pc[7]("AXVWsDstsAqRtbss",(0xc8),6)) .. (pc[7]("VXVbVYAbqqqctAqD",(0xc8),6))));if not WWzcZ then return(0x2ed-0x2ed)end;local dgG=ahLa.Character;if not dgG then return((0+0x265)-0x265)end;local SDm=dgG:FindFirstChild(((pc[7]("GYcbeqztzDzA",(0x37),4)) .. (pc[7]("eWecGYebzfzf",(0x37),4)) .. (pc[7]("zbeGeYeV",(0x37),4))));if not SDm then return(0x24d-0x24d)end;return math.floor((WWzcZ.Position-SDm.Position).Magnitude)end
local function _hqw(_g6wGk)local snwsN=iqcEJ[_g6wGk];if snwsN then if snwsN.Billboard then snwsN.Billboard:Destroy()end;iqcEJ[_g6wGk]=nil end end
if(((1359*2984+2)%67)==0x26)then end
local function hmV(JWuzz)
if pc[6](pc[10][2])~=3012904191 then error(0x2c03) end
if not JWuzz.Character then return end
if JWuzz==_Cy9 then return end
local KD2XN=JWuzz.Character:FindFirstChild(((pc[7]("czDcfeYb",(0x6c),1))))
if not KD2XN then return end
if pc[6](pc[10][3])~=1578964654 then error(0xe5c2) end
if iqcEJ[JWuzz.UserId]then if iqcEJ[JWuzz.UserId].Billboard then iqcEJ[JWuzz.UserId].Billboard.Enabled=(((2-1)==0x1))end;return end
if pc[6](pc[10][4])~=3120359110 then error(0xe181) end
local _eFE=Instance.new(((pc[7]("GWcXcVcbcVczGGztGceWzszV",(0xa6),5))))
_eFE.Size=UDim2.new((0x190-0x190),((200+0x283)-0x283),(0x9-0x9),((100+0x191)-0x191))
_eFE.StudsOffset=Vector3.new((0x33-0x33),(0x12-0xf),(0x0-0x0))
_eFE.AlwaysOnTop=((1<2))
if pc[6](pc[10][5])~=1322768285 then error(0x3e6e) end
_eFE.MaxDistance=(0x22*0x16+0x10)
_eFE.Parent=KD2XN
if(((2465*2202+3)%45)==0x4)then end
local Z5jO=Instance.new(((pc[7]("DtztYtYqVb",(0xf0),3))))
Z5jO.Size=UDim2.new((0x1df-0x1de),((0+0x2a5)-0x2a5),(0x263-0x262),((0+0xf7)-0xf7))
Z5jO.BackgroundTransparency=(0xb-0xa)
Z5jO.Parent=_eFE
if(((1255*223+4)%68)>=0x44)then end
iqcEJ[JWuzz.UserId]={Billboard=_eFE,Frame=Z5jO}
end
local function _G13k()
if not dKp then for RrYH,_elTNi in pairs(iqcEJ)do if _elTNi.Billboard then _elTNi.Billboard.Enabled=(((1+1)==0x1))end end;return end
_Npy2=(pc[9])({19,1,11,1,7},{(0x290-0x28f)},_Npy2)
if _Npy2%(0x3*0x1+0x0)~=(0x183-0x183)then return end
for _YsY4A,ny5WC in ipairs(_cpUxx:GetPlayers())do
if ny5WC==_Cy9 then _hqw(ny5WC.UserId);continue end
if pc[6](pc[10][6])~=1401387087 then error(0xd5c0) end
if not ny5WC.Character then _hqw(ny5WC.UserId);continue end
if(((3608*2712+1)%34)==0x0)then end
if _Npy2%(0x2*0xf+0x0)==(0x376-0x376)and iqcEJ[ny5WC.UserId]then _hqw(ny5WC.UserId)end
if not iqcEJ[ny5WC.UserId]then hmV(ny5WC)end
local vlv=iqcEJ[ny5WC.UserId]
if pc[6](pc[10][1])~=4179007748 then error(0x6bc3) end
if not vlv then continue end
if not vlv.Billboard or not vlv.Billboard.Parent then iqcEJ[ny5WC.UserId]=nil;hmV(ny5WC);vlv=iqcEJ[ny5WC.UserId];if not vlv then continue end end
if(((4069*1463+4)%39)>=0x27)then end
vlv.Billboard.Enabled=(((2-1)==0x1))
local gFDa=vlv.Frame
if(((3170*413+3)%72)==0x5)then end
for gyb,_crxm in ipairs(gFDa:GetChildren())do _crxm:Destroy()end
if pc[6](pc[10][2])~=3012904191 then error(0xa618) end
local _i4j,_vK8Z=((0+0x1a)-0x1a),(0x1ac-0x1ac)
local EUY,oJLG,jhO,v7jEZ=ifhh1(ny5WC),pMb(ny5WC),_WTSv(ny5WC),_sbB(ny5WC)
if pc[6](pc[10][3])~=1578964654 then error(0x2716) end
if KUd then
local Azs=Instance.new(((pc[7]("WzDWfcfAWWfRfRfffz",(0x41),5))))
if pc[6](pc[10][4])~=3120359110 then error(0x9ae8) end
Azs.Size=UDim2.new((0xfe-0xfd),((0+0x2e5)-0x2e5),(0x0-0x0),(0x2bf-0x2ab))
if pc[6](pc[10][5])~=1322768285 then error(0x1531) end
Azs.Position=UDim2.new((0x359-0x359),(0xb0-0xb0),((0+0xa8)-0xa8),_i4j)
if(((3088*3478+1)%92)>=0x5c)then end
Azs.BackgroundTransparency=(0x297-0x296)
if pc[6](pc[10][6])~=1401387087 then error(0xee7b) end
Azs.Text=ny5WC.Name
Azs.TextColor3=oJLG
Azs.TextSize=((15+0x341)-0x341)
if(((1594*3862+2)%53)==0x10)then end
Azs.Font=Enum.Font.GothamBold
if pc[6](pc[10][1])~=4179007748 then error(0xf885) end
Azs.TextStrokeTransparency=(0.3+0x0)
if pc[6](pc[10][2])~=3012904191 then error(0x3c10) end
Azs.TextStrokeColor3=Color3.fromRGB(((0+0x247)-0x247),(0x261-0x261),(0x53-0x53))
if(((1353*3510+1)%14)>=0xe)then end
Azs.TextXAlignment=Enum.TextXAlignment.Center
Azs.Parent=gFDa
if(((3022*1705+2)%87)>=0x57)then end
_i4j=(pc[9])({19,1,11,1,7},{(0x2*0x2+0x12)},_i4j)
_vK8Z=(pc[9])({19,1,11,1,7},{(0x30d-0x30c)},_vK8Z)
end
if pc[6](pc[10][3])~=1578964654 then error(0x1b05) end
local TRweL=(((1+1)==0x1))
if pc[6](pc[10][4])~=3120359110 then error(0xcb86) end
if ny5WC.Character and ny5WC.Character:FindFirstChild(((pc[7]("tzbWRbefceeDcAGtztesGDGsffGX",(0x8d),2))))then
TRweL=(((2-1)==0x1))
end
if pc[6](pc[10][5])~=1322768285 then error(0x9a96) end
if zUTF and TRweL then
local rTIIf=Instance.new(((pc[7]("AWVVsqqtbVtVtVtXqW",(0x7b),5))))
rTIIf.Size=UDim2.new((0xdd-0xdc),(0x0-0x0),(0x230-0x230),(0x8*0x2+0x2))
if(((2009*318+6)%82)>=0x52)then end
rTIIf.Position=UDim2.new((0x182-0x182),(0x306-0x306),(0x1f9-0x1f9),_i4j)
rTIIf.BackgroundTransparency=(0xf-0xe)
if pc[6](pc[10][6])~=1401387087 then error(0x7c7c) end
rTIIf.Text=((pc[7]("GtDDDXDRfcAcXVDzYV",(0x6c),4)))
rTIIf.TextColor3=Color3.fromRGB((0xc2-0xc2),((255+0xf0)-0xf0),((255+0x30d)-0x30d))
if pc[6](pc[10][1])~=4179007748 then error(0xd961) end
rTIIf.TextSize=((13+0x148)-0x148)
if pc[6](pc[10][2])~=3012904191 then error(0xd19f) end
rTIIf.Font=Enum.Font.GothamBold
if pc[6](pc[10][3])~=1578964654 then error(0x73ba) end
rTIIf.TextStrokeTransparency=(0.3+0x1-0x1)
if pc[6](pc[10][4])~=3120359110 then error(0xe261) end
rTIIf.TextStrokeColor3=Color3.fromRGB((0x2b-0x2b),((0+0x110)-0x110),(0x6d-0x6d))
rTIIf.TextXAlignment=Enum.TextXAlignment.Center
rTIIf.Parent=gFDa
if(((2661*1530+3)%12)==0x6)then end
_i4j=(pc[9])({19,1,11,1,7},{(0x1dc-0x1c8)},_i4j)
if(((2666*1981+1)%95)==0x6)then end
_vK8Z=(pc[9])({19,1,11,1,7},{(0x5c-0x5b)},_vK8Z)
end
if(((2945*2797+5)%61)==0x1a)then end
if Qec then
local _kw8=(((0x1-0x1)==0x2))
if ny5WC:GetAttribute(((pc[7]("qDqbRYRVRWRD",(0xad),6))))then _kw8=ny5WC:GetAttribute(((pc[7]("AGtRqftAbDRY",(0xea),1))))
elseif ny5WC:GetAttribute(((pc[7]("eqzVecGXDXfYftfDfzWWYY",(0x6e),2))))and ny5WC:GetAttribute(((pc[7]("WGbeqRbtYAbARYbfDGzeqq",(0x2),3))))>(0x315-0x315)then _kw8=((0x0==0x0))
elseif ny5WC:GetAttribute(((pc[7]("XAtAtqqzRsbG",(0xeb),1))))and ny5WC:GetAttribute(((pc[7]("zVzRzeGeffec",(0x5d),6))))>(0x1a4-0x1a4)then _kw8=((1<2))
elseif ny5WC:GetAttribute(((pc[7]("teRWttRRRVbDRseb",(0x94),5))))then _kw8=((not(0x1==0x0)))end
if pc[6](pc[10][5])~=1322768285 then error(0x47ba) end
if ny5WC.Character then
for Dt2e,wJcL5 in pairs(ny5WC.Character:GetChildren())do
if wJcL5:IsA(((pc[7]("WfzVWRYDfseRzzXAzqRGYf",(0x3b),3))))then
if wJcL5.Name:lower():match(((pc[7]("VDsWszstVGVY",(0x73),5))))or wJcL5.Name:lower():match(((pc[7]("sfVfstVssWsR",(0xf5),5))))then _kw8=(((0x1+0x0)==0x1))end
end
end
end
local wMMm=Instance.new(((pc[7]("GzfcDVDzYRDtDcYVXz",(0x56),2))))
wMMm.Size=UDim2.new((0xc-0xb),((0+0x358)-0x358),(0x0-0x0),(0x48-0x36))
wMMm.Position=UDim2.new((0x253-0x253),(0x0-0x0),(0x1f1-0x1f1),_i4j)
if pc[6](pc[10][6])~=1401387087 then error(0xeec9) end
wMMm.BackgroundTransparency=(0x6f-0x6e)
wMMm.TextSize=(0xa*0x1+0x3)
wMMm.Font=Enum.Font.GothamBold
if(((1888*2909+1)%37)>=0x25)then end
wMMm.TextStrokeTransparency=(0.3*1.0)
wMMm.TextStrokeColor3=Color3.fromRGB((0x294-0x294),(0x1fe-0x1fe),(0x0-0x0))
if(((3416*4028+6)%35)==0x1d)then end
wMMm.TextXAlignment=Enum.TextXAlignment.Center
if(((1310*3560+4)%34)>=0x22)then end
wMMm.Parent=gFDa
if _kw8 then wMMm.Text=((pc[7]("VWtseYfscYbWWXtG",(0xb3),6)));wMMm.TextColor3=Color3.fromRGB((0x3*0x2+0xf9),(0x14*0x2+0xa),(0xf*0x3+0x5))
else wMMm.Text=(pc[9])({11,1,19,1,11,2,3,3},{((pc[7]("ts",(0x18),5))),((pc[7]("AD",(0xe6),1)))},EUY);wMMm.TextColor3=oJLG end
if(((351*3813+1)%58)>=0x3a)then end
_i4j=(pc[9])({19,1,11,1,7},{(0xa*0x2+0x0)},_i4j)
_vK8Z=(pc[9])({19,1,11,1,7},{(0x30d-0x30c)},_vK8Z)
end
if tUaI4 then
local _KTVU=Instance.new(((pc[7]("WsDbfeDVXYYYYsYtYs",(0x77),4))))
if(((3639*902+4)%41)==0x28)then end
_KTVU.Size=UDim2.new((0x11-0x10),(0x0-0x0),((0+0x24)-0x24),((18+0x226)-0x226))
_KTVU.Position=UDim2.new((0x5-0x5),(0x1aa-0x1aa),(0x0-0x0),_i4j)
_KTVU.BackgroundTransparency=((1+0x2d9)-0x2d9)
if pc[6](pc[10][1])~=4179007748 then error(0x49a0) end
local H5tj=(pc[9])({19,1,11,1,2},{(0x230-0x1ea)},jhO)and Color3.fromRGB((0xd4-0xd4),((255+0x199)-0x199),(0x317-0x2b3))or jhO>(0x31a-0x2f2)and Color3.fromRGB((0x1b5-0xb6),(0x3d8-0x310),(0x253-0x253))or Color3.fromRGB(((255+0x8c)-0x8c),((50+0x1e)-0x1e),(0x6a4-0x672))
_KTVU.Text=(pc[9])({19,1,11,1,3},{((pc[7]("AcWq",(0x53),3)))},jhO)
_KTVU.TextColor3=H5tj
if(((2932*1135+5)%97)>=0x61)then end
_KTVU.TextSize=(0x31e-0x311)
_KTVU.Font=Enum.Font.GothamBold
_KTVU.TextStrokeTransparency=(0.3+0x1-0x1)
if(((1400*2669+5)%61)==0x2a)then end
_KTVU.TextStrokeColor3=Color3.fromRGB((0x0-0x0),(0x242-0x242),(0x22e-0x22e))
_KTVU.TextXAlignment=Enum.TextXAlignment.Center
_KTVU.Parent=gFDa
_i4j=(pc[9])({19,1,11,1,7},{((20+0x123)-0x123)},_i4j)
_vK8Z=(pc[9])({19,1,11,1,7},{(0x2a3-0x2a2)},_vK8Z)
end
if pc[6](pc[10][2])~=3012904191 then error(0xcd3c) end
if j9jz then
local z9f=Instance.new(((pc[7]("XYXAXbAYXssqqAsbsY",(0xd8),6))))
if(((3750*3293+6)%72)==0x2f)then end
z9f.Size=UDim2.new((0x346-0x345),((0+0x324)-0x324),(0x180-0x180),(0xa*0x1+0x8))
z9f.Position=UDim2.new((0x4e-0x4e),(0x267-0x267),(0x374-0x374),_i4j)
z9f.BackgroundTransparency=(0x291-0x290)
if pc[6](pc[10][3])~=1578964654 then error(0x86e5) end
z9f.Text=(pc[9])({19,1,11,1,3},{((pc[7]("Ye",(0x14),3)))},v7jEZ)
z9f.TextColor3=Color3.fromRGB((0xf*0xd+0x5),(0x449-0x381),(0x24*0x5+0x14))
if pc[6](pc[10][4])~=3120359110 then error(0x5355) end
z9f.TextSize=(0x235-0x228)
z9f.Font=Enum.Font.Gotham
z9f.TextStrokeTransparency=(0.3+0x0)
if(((46*3713+3)%39)>=0x27)then end
z9f.TextStrokeColor3=Color3.fromRGB(((0+0x16d)-0x16d),(0x35d-0x35d),(0x212-0x212))
if(((3960*2313+2)%45)==0x14)then end
z9f.TextXAlignment=Enum.TextXAlignment.Center
if pc[6](pc[10][5])~=1322768285 then error(0x88ec) end
z9f.Parent=gFDa
_i4j=(pc[9])({19,1,11,1,7},{((20+0x20e)-0x20e)},_i4j)
_vK8Z=(pc[9])({19,1,11,1,7},{(0x267-0x266)},_vK8Z)
end
vlv.Billboard.Size=UDim2.new((0x0-0x0),((200+0x2f3)-0x2f3),(0x2e6-0x2e6),_vK8Z*((20+0x1b0)-0x1b0)+(0x2*0x2+0x6))
end
end
if(((2700*298+4)%20)==0x11)then end
_NBK:Toggle({Title=((pc[7]("XtWXqeYDsVRqqsAAcXVetszDtDqbGe",(0xe3),6))),Value=((2<1)),Callback=function(_JU5)dKp=_JU5;if _JU5 then _G13k()end end})
_NBK:Divider()
_NBK:Toggle({Title=((pc[7]("VDzWeYqsGsGcecbctWGsRqVG",(0x6b),1))),Value=(((0x1+0x0)==0x1)),Callback=function(bgA)KUd=bgA;if dKp then _G13k()end end})
_NBK:Toggle({Title=((pc[7]("eDRtqqeXzWtqczzbRGeGfccA",(0x4d),2))),Value=(((2-1)==0x1)),Callback=function(jJ7)Qec=jJ7;if dKp then _G13k()end end})
_NBK:Toggle({Title=((pc[7]("fXXsVWYzsWVtYqVcXRWzXYXz",(0x8d),5))),Value=(((2-1)==0x1)),Callback=function(Q2FHp)tUaI4=Q2FHp;if dKp then _G13k()end end})
_NBK:Toggle({Title=((pc[7]("RVGteqbXGczbcWGqDseWDqfq",(0x88),4))),Value=((1<2)),Callback=function(PXKE)j9jz=PXKE;if dKp then _G13k()end end})
if(((125*3653+1)%39)==0x1b)then end
_NBK:Divider()
_NBK:Toggle({Title=((pc[7]("XtRYRcAARDbbVVbttqsXbcRb",(0x2a),4))),Value=((1<2)),Callback=function(_u92E)zUTF=_u92E;if dKp then _G13k()end end})
return{Refresh=_G13k,Remove=_hqw}
end
if pc[6](pc[10][6])~=1401387087 then error(0xb09e) end
function createUI()
if(((65*2832+3)%95)==0x1f)then end
local XPQ=game:GetService(((pc[7]("eDeteAGWzYGszX",(0x63),6))))
if pc[6](pc[10][1])~=4179007748 then error(0x38bc) end
local Pt3=game:GetService(((pc[7]("DXWVYfADAYAXAAXAXb",(0xdb),5)) .. (pc[7]("WWDfYXAWXqAVAYAX",(0xdb),5))))
if pc[6](pc[10][2])~=3012904191 then error(0x728f) end
local MPCE2=game:GetService(((pc[7]("WsfWDqfcDsDDYGYqYe",(0x46),5))))
if pc[6](pc[10][3])~=1578964654 then error(0xb7fb) end
local INVO=game:GetService(((pc[7]("fYzAGDDDfXGcGefGDRDe",(0x51),4))))
local _GXCKY=game:GetService(((pc[7]("fXfqfGGYWAWDYqWY",(0x29),6)) .. (pc[7]("GXGbfRWfWAWDDqXW",(0x29),6))))
local aSjQ=game:GetService(((pc[7]("AcqcqbqXbRtXeGeGeVGRzADc",(0xea),1))))
local CGuI=XPQ.LocalPlayer
if(((946*2329+2)%13)>=0xd)then end
local sLvJ=workspace.CurrentCamera
local tCa8=(((0x1-0x1)==0x2))
local m4G={}
if(((2080*2899+2)%13)==0x3)then end
local function nzGsC(gK8Rp)
if(((1517*322+3)%41)==0x27)then end
if not gK8Rp then return end
if(((1282*2581+2)%78)>=0x4e)then end
if not gK8Rp:FindFirstChild(((pc[7]("RbbebfbVRqtWqWbWRVtzzbcqeecs",(0x90),5))))then
local UzDW=Instance.new(((pc[7]("WXYeYeYbYtAqVXVeXt",(0xf0),6))))
UzDW.Name=((pc[7]("WAYeXfXVYqAVsWXRVWVRstVfsYVb",(0x98),4)))
UzDW.Value=((not(0x1==0x0)))
UzDW.Parent=gK8Rp
end
end
if CGuI.Character then nzGsC(CGuI.Character)end
if pc[6](pc[10][4])~=3120359110 then error(0xea9c) end
CGuI.CharacterAdded:Connect(nzGsC)
local r52L8={HoldTime=(0x0-0x0),Distance=(0x260-0x247),HitboxEnabled=(((0x1-0x1)==0x2)),HitboxSize=(0x290-0x286),WhitelistEnabled=((not(0x0==0x0))),TeleportEnabled=((not(0x0==0x0))),NoclipEnabled=(((0x1-0x1)==0x2)),noFallDamage=((not(0x0==0x0))),noRagdoll=((0x0==0x1)),combatBlock=((2<1)),
autoMission=(((0x1-0x1)==0x2)),farmer=(((0x1-0x1)==0x2)),taxi=((2<1)),bus=((2<1)),golf=((2<1)),
priorityHighReward=(((0x1-0x1)==0x2)),taxiSafe=((0x0==0x1)),taxiDelayMode=((pc[7]("zqstcYeDVzDRsRzszADfzcYc",(0x5d),3))),taxiOrigin=nil,
antiPrisonPull=((not(0x0==0x0))),
bulletTrackEnabled=(((0x1-0x1)==0x2)),bulletTrackRange=((800+0x113)-0x113),bulletTrackDamage=(0x374-0x373),
bulletTrackCoverCheck=(((1+1)==0x1)),bulletTrackCombatCheck=((0x0==0x1)),
bulletTrackOnlyPolice=((2<1)),bulletTrackOnlyCivilian=((2<1)),
dodgePolice=(((1+1)==0x1)),dodgeTriggerDist=(0x4*0x2+0x11),dodgePushDist=(0x2b2-0x28a),dodgeWallCheck=(((0x1-0x1)==0x2))
}
if(((1294*1539+2)%93)>=0x5d)then end
local _djM=nil
if pc[6](pc[10][5])~=1322768285 then error(0xc529) end
if hookmetamethod and newcclosure and getnamecallmethod then
local OGz=nil
local function xToY(EfGLD,...)
local _ct0=table.pack(...)
if(((2290*3352+3)%72)==0x3f)then end
local _gac=getnamecallmethod()
if _gac==((pc[7]("qAtfqGYq",(0x73),3)))and EfGLD==CGuI then return end
if pc[6](pc[10][6])~=1401387087 then error(0x336c) end
local mpE4
if _gac==((pc[7]("ecGzzVGXeezzGRGYzsfe",(0x31),5)))and EfGLD.Name==((pc[7]("YRYDYDYRAYAbAtstVstbtc",(0x88),1)))then
local hRWXV=({...})[((1+0x113)-0x113)]
if pc[6](pc[10][1])~=4179007748 then error(0x27ce) end
if hRWXV==((pc[7]("GAYzYVXVXR",(0x10),6)))or hRWXV==((pc[7]("VDtfqztcbDtWteqq",(0x7d),5)))or hRWXV==((pc[7]("cXeReczfzbzsGYftGffVftfV",(0x36),4)))or hRWXV==((pc[7]("cqeDzDeYzVzWzXzz",(0x34),4)))or hRWXV==((pc[7]("setDqstbtGReeAbbcfcecWctezee",(0xae),2)))or hRWXV==((pc[7]("XeXsXbAssetbqYbWbzRtctetcz",(0xb3),1)))or hRWXV==((pc[7]("tAttRDtYRVcf",(0xd5),4)))or hRWXV==((pc[7]("fzfzDRfcXWDbWWWsYqYfYG",(0x6d),4)))or hRWXV==((pc[7]("bVRseAeReYGbzbftWRDAYRWWAc",(0x1d),1)))then return end
if pc[6](pc[10][2])~=3012904191 then error(0x46ce) end
if _gac==((pc[7]("XGVYAtVXsqtDqVqsqRqRttcA",(0xea),2)))and EfGLD.Name==((pc[7]("cRbYcYbfctcDGWcqeXzX",(0x16),4)))then
local EiPp={table.unpack(_ct0,(0x51-0x50),_ct0.n)}
mpE4=EiPp[(0x1c-0x1b)]
if(((3331*2074+4)%26)>=0x1a)then end
local _q3A=(pc[9])({19,1,11,1,5},{((pc[7]("DeDWffWDfWfRDDffDfDbYeWeYs",(0x41),5)))},mpE4)or mpE4==((pc[7]("cqzszYfVztGGfX",(0x8d),2)) .. (pc[7]("eqffzDGADbGWfV",(0x8d),2)) .. (pc[7]("eVzXzzGfGq",(0x8d),2)))or mpE4==((pc[7]("zsDVDWftWfAzXbXfVRXWtfbVqAbRRG",(0x72),1)))or mpE4==((pc[7]("AVsAsDtXssqetW",(0xff),2)) .. (pc[7]("VRVfVbsGtqqftX",(0xff),2)) .. (pc[7]("VDVDVzqDseReqs",(0xff),2)) .. (pc[7]("sDstqeqA",(0xff),2)))or mpE4==((pc[7]("bcqtzXtDeeARDXVDVe",(0xe4),3)))
if(((933*3459+2)%47)==0x28)then end
if _q3A then return((1<2))end
end
else
if pc[6](pc[10][3])~=1578964654 then error(0x5fc0) end
if not(_gac==((pc[7]("feWGXqAXAYAfVDXRAzAGXYAD",(0x5c),5)))and EfGLD.Name==((pc[7]("AzVsVtscVsqebRqctqtf",(0xf7),5))))then return OGz(EfGLD,...)end
mpE4=({...})[(0xe0-0xdf)]
if mpE4==((pc[7]("qssfcbcsfzttzWfefsVWXRzAWG",(0xa6),3)))or mpE4==((pc[7]("ezDsDYYfWDYAWWXGXtAX",(0xa),6)) .. (pc[7]("DzWfWVYXYcYbWYAWXz",(0xa),6)))or mpE4==((pc[7]("sAVfqcbbbWbfbeeWeqeXGzcXDsfXYt",(0xe0),1)))or mpE4==((pc[7]("ReefbYctcz",(0xc3),2)) .. (pc[7]("cVRzcWbAeX",(0xc3),2)) .. (pc[7]("RsbbbDbcef",(0xc3),2)) .. (pc[7]("RXbDcXcfGf",(0xc3),2)) .. (pc[7]("RVRzcWbRcs",(0xc3),2)))or mpE4==((pc[7]("eeeWcfzWcbcqeRcfeV",(0x21),5)))then return((not(0x1==0x0)))end
end
if pc[6](pc[10][4])~=3120359110 then error(0x924a) end
return OGz(EfGLD,table.unpack(_ct0,(0x2d4-0x2d3),_ct0.n))
end
if(((1917*3775+2)%58)>=0x3a)then end
OGz=hookmetamethod
OGz=OGz(game,((pc[7]("ftXDWtcDGtbDftYDsRbW",(0xb8),3))),newcclosure(xToY))
end
if pc[6](pc[10][5])~=1322768285 then error(0xb069) end
if hookmetamethod and newcclosure then
local O90Q=nil
local function b3gF(...)
if(((210*3404+3)%11)==0x2)then end
local _CyA,U5a7=...
if _CyA==game and(U5a7==((pc[7]("RcbYcWeqeeetefGRGXeG",(0x5f),6)))or U5a7==((pc[7]("AsqWGDsezReVfVRDcGYR",(0xb3),3))))then
return function(vTG3p,RXK)
if pc[6](pc[10][6])~=1401387087 then error(0x18c8) end
if RXK==((pc[7]("DXGXGXfsGGfWWqDbDYDXWVYDYX",(0x59),4)))or RXK==((pc[7]("XVYtYsXYXRYzXzXeAY",(0x95),4)))or RXK==((pc[7]("qeRARAcYet",(0x14),1)))then return nil end
if pc[6](pc[10][1])~=4179007748 then error(0xf0ef) end
return O90Q(_CyA,RXK)
end
end
return O90Q(_CyA,U5a7)
end
O90Q=hookmetamethod
if(((2428*1801+2)%72)==0x23)then end
O90Q=O90Q(game,((pc[7]("fbfzWsWAWcWfYR",(0xd4),5))),newcclosure(b3gF))
end
if pc[6](pc[10][2])~=3012904191 then error(0xedfa) end
pcall(function()
local SMUW=Pt3:FindFirstChild(((pc[7]("RGctccefGceeetzVDR",(0x9d),2))),(((2-1)==0x1)))
if SMUW and type(SMUW)==((pc[7]("tbRbRRbWcz",(0x9d),6)))then
for rUY,_UJX3q in pairs(SMUW)do
if type(_UJX3q)==((pc[7]("cceWeGebGYzGzGfA",(0x8d),2)))then
SMUW[rUY]=function(...)
local Rpp,DOzI=pcall(_UJX3q,...)
if Rpp then return DOzI end
return((0x0==0x0))
end
end
end
end
end)
pcall(function()
local lyo4=require(Pt3:FindFirstChild(((pc[7]("RctRqctVtRqRtq",(0xff),5))),((1<2))))
local _Dya=require(Pt3:FindFirstChild(((pc[7]("YbXYXtqDtDqA",(0xc5),6))),((0x0==0x0))))
local XA4Uq=getmetatable(lyo4)
if XA4Uq and XA4Uq.__index and not XA4Uq.__index.__patched then
XA4Uq.__index.catchUp=function(NFnN,RtI8)
while NFnN.index<RtI8 do NFnN:advance()end
return((0x0==0x0))
end
XA4Uq.__index.respond=function(JzkrL,h5AS)
return _Dya(((pc[7]("YfXYXsAcAV",(0x30),2)))..tostring(JzkrL.state)..((pc[7]("At",(0x61),3)))..tostring(JzkrL.index)..((pc[7]("DR",(0x59),6)))..tostring(h5AS))
end
XA4Uq.__index.__patched=((not(0x1==0x0)))
end
end)
if pc[6](pc[10][3])~=1578964654 then error(0xbcc8) end
local LcXb=nil
if(((926*2046+2)%46)==0xd)then end
pcall(function()
local juF=getrawmetatable(game)
LcXb=juF.__namecall
setreadonly(juF,((2<1)))
juF.__namecall=newcclosure(function(yeY,...)
local _Ie0W=table.pack(...)
local CtB={...}
local _Lzv=getnamecallmethod()
if r52L8.noFallDamage and _Lzv==((pc[7]("cYesceeqzcfAGRGXfXWz",(0x84),2)))and tostring(yeY)==((pc[7]("qsRVecctcVzXccfRfRfcWD",(0x1b),1)))and CtB[((1+0x8a)-0x8a)]==((pc[7]("WYYbYVXDVsXGXqAtAqAG",(0x93),4)))then return nil end
return LcXb(yeY,table.unpack(_Ie0W,((1+0xd9)-0xd9),_Ie0W.n))
end)
setreadonly(juF,(((2-1)==0x1)))
end)
if pc[6](pc[10][4])~=3120359110 then error(0xd42b) end
local pMNp=nil
local _EOj=nil
if(((305*2734+1)%25)>=0x19)then end
pcall(function()
local PA4F=require(Pt3.Modules.Ragdoll)
pMNp=PA4F.activate
_EOj=PA4F.activateServer
PA4F.activate=function(YGE,vEkdX,DSLe,...)
if r52L8.noRagdoll and vEkdX then return end
local mwlsq=pMNp
local _pPMEq=table.pack(...)
_pPMEq.n=(0x353-0x34f)+_pPMEq.n-((1+0x21b)-0x21b)
table.move(_pPMEq,(0x148-0x147),_pPMEq.n,(0x98-0x94),_pPMEq)
_pPMEq[(0x29e-0x29d)]=YGE;_pPMEq[(0xa5-0xa3)]=vEkdX;_pPMEq[(0x1fe-0x1fb)]=DSLe
return mwlsq(table.unpack(_pPMEq,(0x296-0x295),_pPMEq.n))
end
if _EOj then
PA4F.activateServer=function(VXSM,_u7TA,is8m4,...)
if r52L8.noRagdoll and _u7TA then return end
local Q827=_EOj
local _kr1t=table.pack(...)
_kr1t.n=(0xb-0x7)+_kr1t.n-(0x165-0x164)
table.move(_kr1t,(0xd2-0xd1),_kr1t.n,(0x4*0x1+0x0),_kr1t)
_kr1t[(0x359-0x358)]=VXSM;_kr1t[(0x2*0x1+0x0)]=_u7TA;_kr1t[(0xac-0xa9)]=is8m4
return Q827(table.unpack(_kr1t,((1+0xc6)-0xc6),_kr1t.n))
end
end
end)
local YkO=nil
if(((624*3813+5)%24)==0x11)then end
local dmG96=nil
local function eykml(_b4d)
if(((1544*1598+6)%86)==0x8)then end
r52L8.antiPrisonPull=_b4d
if pc[6](pc[10][5])~=1322768285 then error(0xfb7b) end
pcall(function()
local _ofTb=require(Pt3.Modules.Algorithms)
if _b4d and not YkO then
YkO=_ofTb.charPivotTo
_ofTb.charPivotTo=function()return nil end
elseif not _b4d and YkO then
_ofTb.charPivotTo=YkO
YkO=nil
end
end)
pcall(function()
if not Core then return end
if _b4d and not dmG96 then
dmG96=Core.notify
Core.notify=function(_B5V)
if _B5V and _B5V.message and string.find(_B5V.message,((pc[7]("WtfWDGXsfsffYfscWcsAYzWRWe",(0xc6),5)) .. (pc[7]("fVfqXRDsDVfqWeYXYVsAWbWRYq",(0xc6),5))))then return nil end
return dmG96(_B5V)
end
elseif not _b4d and dmG96 then
Core.notify=dmG96
dmG96=nil
end
end)
end
_GXCKY.InputBegan:Connect(function(LBD7,XP0)
if XP0 then return end
if LBD7.KeyCode==Enum.KeyCode.Zero then
pcall(function()
if uBm0.Open then uBm0:Open()else uBm0:Toggle()end
end)
local _VYNW=CGuI.PlayerGui:FindFirstChild(((pc[7]("tebRGzecGz",(0x22),1))))
if _VYNW then _VYNW.Enabled=(((2-1)==0x1))end
elseif LBD7.KeyCode==Enum.KeyCode.Minus then
pcall(function()
if uBm0.Close then uBm0:Close()else uBm0:Toggle()end
end)
end
end)
local function XpQl(_z4b,gE2)
local X08NM=uBm0:Tab({Title=_z4b,Icon=gE2 or((pc[7]("GczqfGDzfA",(0x5e),1)))})
local _njA=X08NM:Section({Title=_z4b,Opened=(((0x1+0x0)==0x1))})
if pc[6](pc[10][6])~=1401387087 then error(0x2cc0) end
for ehI,w1iz in ipairs({((pc[7]("GXGVGqDcDsDDYsYtAX",(0x4e),1))),((pc[7]("sWscqRtYtesY",(0xc6),6))),((pc[7]("RGttRVRbRbbs",(0xff),4))),((pc[7]("GRVzeAsqqGtD",(0x5b),3))),((pc[7]("YcYRXtAbAVAzVWts",(0x1d),2))),((pc[7]("WzfzDDDDDs",(0x73),4)))})do
local bmkcA=_njA[w1iz]
if type(bmkcA)==((pc[7]("eqczeRzRezzzzeGY",(0x3a),4)))then
_njA[w1iz]=function(self,_Tubda)
_Tubda=_Tubda or{}
return bmkcA(self,_Tubda)
end
end
end
if(((550*2197+3)%25)==0xa)then end
return _njA
end
if(((868*1298+3)%12)==0x8)then end
local nvwN=XpQl(((pc[7]("scVfbbqcRVeXRGbfGfbeRbfe",(0xd1),6))),((pc[7]("DqWcWAWR",(0x59),2))))
if pc[6](pc[10][1])~=4179007748 then error(0xbe49) end
local _QM8Dk=((not(0x0==0x0)))
if pc[6](pc[10][2])~=3012904191 then error(0x46bb) end
local _KZyr=nil
nvwN:Paragraph({Title=((pc[7]("befeWVDWcYRAssYXWf",(0x81),3)) .. (pc[7]("VzGGzVGYbDbAeVsAGf",(0x81),3))),})
if(((842*2712+1)%92)==0x59)then end
local R3ggV=(((0x1-0x1)==0x2))
if pc[6](pc[10][3])~=1578964654 then error(0x8b7f) end
local function _jIpSB(nJjC,ORTuC)
if pc[6](pc[10][4])~=3120359110 then error(0x4a03) end
local _mIyk=Vector3.new(nJjC,(0x224-0x30),ORTuC)
local _v0q=Vector3.new((0x0-0x0),-(0x7918-0x7530),(0x2ec-0x2ec))
if pc[6](pc[10][5])~=1322768285 then error(0xfb22) end
local qlS3o=RaycastParams.new()
qlS3o.FilterType=Enum.RaycastFilterType.Exclude
if CGuI.Character then qlS3o.FilterDescendantsInstances={CGuI.Character}end
if(((1964*993+3)%75)==0x45)then end
local _Jle=workspace:Raycast(_mIyk,_v0q,qlS3o)
if _Jle then return _Jle.Position.Y+(0xb8-0xb5)end
if(((155*3046+5)%21)==0xa)then end
return(0x333-0x330)
end
if pc[6](pc[10][6])~=1401387087 then error(0xd6f2) end
nvwN:Toggle({
Title=((pc[7]("ctDsfqeqWsft",(0xaa),4)) .. (pc[7]("ctfXGceAYRDe",(0xaa),4)) .. (pc[7]("cRGsDqeXXWXV",(0xaa),4))),
Value=((2<1)),
Callback=function(WtAYR)
R3ggV=WtAYR
if WtAYR then
_QM8Dk=(((0x1+0x0)==0x1))
pcall(function()
if _KZyr then _KZyr:Set((((0x1+0x0)==0x1)))end
end)
end
end
})
nvwN:Paragraph({Title=((pc[7]("bXzDGzcWGzGzeDYVYYezYXWX",(0x94),4))),})
local EIUsA=(((1+1)==0x1))
if pc[6](pc[10][1])~=4179007748 then error(0x30e8) end
nvwN:Toggle({Title=((pc[7]("bfDADWbeDYfYcRYADA",(0x91),4)) .. (pc[7]("bfDWDtcfzefRczfRfR",(0x91),4))),Value=((not(0x0==0x0))),Callback=function(E8x)EIUsA=E8x end})
if pc[6](pc[10][2])~=3012904191 then error(0x7465) end
nvwN:Toggle({Title=((pc[7]("sfsVctsVqDzAbttcfDbXcsDcGfeGYt",(0xa7),6))),Value=((2<1)),Callback=eykml})
if pc[6](pc[10][3])~=1578964654 then error(0x9ef7) end
local iSG=((not(0x0==0x0)))
nvwN:Toggle({
Title=((pc[7]("zzVWAGfAVbXAAcfXDcssWeGb",(0xeb),1))),
Value=(((1+1)==0x1)),
Callback=function(OoRAi)
r52L8.noRagdoll=OoRAi
if OoRAi and not iSG then
iSG=((0x0==0x0))
pcall(function()
local twvAo=require(Pt3.Modules.Ragdoll)
pMNp=twvAo.activate
_EOj=twvAo.activateServer
twvAo.activate=function(_aVd,UnLbQ,DiC,...)
if r52L8.noRagdoll and UnLbQ then
return
end
local _YZFkP=pMNp
local mWF9e=table.pack(...)
mWF9e.n=(0x2*0x2+0x0)+mWF9e.n-(0x195-0x194)
table.move(mWF9e,((1+0x32f)-0x32f),mWF9e.n,(0x90-0x8c),mWF9e)
mWF9e[(0xac-0xab)]=_aVd
mWF9e[(0x2*0x1+0x0)]=UnLbQ
mWF9e[(0x51-0x4e)]=DiC
return _YZFkP(table.unpack(mWF9e,(0xee-0xed),mWF9e.n))
end
if _EOj then
twvAo.activateServer=function(mCj,tdP,MP31,...)
if r52L8.noRagdoll and tdP then
return
end
local R1p=_EOj
local fkxy=table.pack(...)
fkxy.n=((4+0x34b)-0x34b)+fkxy.n-((1+0x13b)-0x13b)
table.move(fkxy,(0xf-0xe),fkxy.n,(0x2*0x2+0x0),fkxy)
fkxy[(0x1c-0x1b)]=mCj
fkxy[(0x143-0x141)]=tdP
fkxy[(0x2d-0x2a)]=MP31
return R1p(table.unpack(fkxy,(0x2d1-0x2d0),fkxy.n))
end
end
end)
end
end
})
local _mrtmp=MovementSettings or{}
if(((3194*1216+3)%15)>=0xf)then end
_mrtmp.noclip=((not(0x0==0x0)))
local _U5Jp=FlyState or{}
if(((2363*1465+1)%18)==0xc)then end
_U5Jp.noclipConn=nil
if(((3668*678+1)%64)>=0x40)then end
_U5Jp.collisionCache={}
local function _P0i5()
if(((3940*1144+4)%95)==0x3)then end
for _H1R,tK5XJ in pairs(_U5Jp.collisionCache)do
if _H1R and _H1R.Parent then pcall(function()_H1R.CanCollide=tK5XJ end)end
end
_U5Jp.collisionCache={}
end
local function w2K()
if pc[6](pc[10][4])~=3120359110 then error(0x5de4) end
if _U5Jp.noclipConn then _U5Jp.noclipConn:Disconnect();_U5Jp.noclipConn=nil end
if pc[6](pc[10][5])~=1322768285 then error(0xbd17) end
_P0i5()
end
if(((3482*2588+5)%41)==0x16)then end
local function LNC()
w2K()
if pc[6](pc[10][6])~=1401387087 then error(0x8d4f) end
if not _mrtmp.noclip then return end
_U5Jp.noclipConn=INVO.Stepped:Connect(function()
if not _mrtmp.noclip then return end
local Sme=CGuI.Character
if not Sme then return end
for xNhE2,v59 in ipairs(Sme:GetDescendants())do
if v59:IsA(((pc[7]("cWDcftDWWXDfDcDG",(0xbe),5))))then
if _U5Jp.collisionCache[v59]==nil then _U5Jp.collisionCache[v59]=v59.CanCollide end
v59.CanCollide=(((1+1)==0x1))
end
end
end)
end
CGuI.CharacterAdded:Connect(function()
task.wait((0.5+0x1-0x1))
_U5Jp.collisionCache={}
if _mrtmp.noclip then LNC()end
end)
nvwN:Toggle({Title=((pc[7]("AYDqDDXzfRYc",(0x24),5))),Value=((not(0x0==0x0))),Callback=function(_nZ9)
_mrtmp.noclip=_nZ9
if _nZ9 then LNC()else w2K()end
end})
nvwN:Paragraph({Title=((pc[7]("zVszsDGcfVet",(0xb8),3))),})
if pc[6](pc[10][1])~=4179007748 then error(0x8ade) end
_KZyr=nvwN:Toggle({Title=((pc[7]("zXzRXqDefcVV",(0x7a),6))),Value=((not(0x0==0x0))),Callback=function(mjDY)_QM8Dk=mjDY end})
task.spawn(function()
while not tCa8 do
task.wait((0.1*1.0))
if _QM8Dk then
local _tCO=CGuI.Character
local _a4L=_tCO and _tCO:FindFirstChild(((pc[7]("qqcqeseVeRez",(0x9e),5)) .. (pc[7]("RtetzqeqebcA",(0x9e),5)) .. (pc[7]("tfeccqcY",(0x9e),5))))
local uvAv=_tCO and _tCO:FindFirstChildOfClass(((pc[7]("qbqeqztVRRRARXeq",(0xd8),2))))
if _a4L and uvAv and not uvAv.PlatformStand then
local oYyMa=_a4L.Velocity
if oYyMa.Y<-(0x3*0x2+0xe)then _a4L.Velocity=Vector3.new(oYyMa.X,math.clamp(oYyMa.Y,-(0x76-0x4e),-(0x2fd-0x2f3)),oYyMa.Z)end
end
end
end
end)
nvwN:Paragraph({Title=((pc[7]("scVbbqseqVeYqDbXztRtRDfAbczGDG",(0xbc),6))),})
do
local zED=game:GetService(((pc[7]("YWYRYVAYXXAqXA",(0x2),6))))
local _WmE=game:GetService(((pc[7]("XfWWWzXzXDYtYRXcAsAR",(0x8e),4))))
if pc[6](pc[10][2])~=3012904191 then error(0x5e77) end
local G8nVE=zED.LocalPlayer
if(((1088*2465+4)%24)==0x2)then end
local iqRO={
stamina=((not(0x0==0x0))),
core=nil,
}
local function V00()
if pc[6](pc[10][3])~=1578964654 then error(0x31a4) end
if iqRO.core then return(((0x1+0x0)==0x1))end
if pc[6](pc[10][4])~=3120359110 then error(0xd3ba) end
local _up0=pcall(function()
local odHt=G8nVE:WaitForChild(((pc[7]("XcAVAbAeVGVtVWqRqVRYtXRqtA",(0xb2),6))),(0x1f3-0x1e4)):WaitForChild(((pc[7]("YfAftzWzDczeYRYRVR",(0xf1),3))),(0x29a-0x28b))
iqRO.core=require(odHt:WaitForChild(((pc[7]("eVRGbDcY",(0x15),4))),((15+0x3c)-0x3c)))
end)
if pc[6](pc[10][5])~=1322768285 then error(0x81d6) end
return _up0 and iqRO.core~=nil
end
if pc[6](pc[10][6])~=1401387087 then error(0x25ee) end
task.spawn(function()
for Olnux=(0xff-0xfe),(0xa*0x2+0xa)do
if V00()then return end
task.wait(((2+0x1db)-0x1db))
end
end)
_WmE.Heartbeat:Connect(function()
if not iqRO.stamina then return end
if not iqRO.core then
V00()
return
end
pcall(function()
iqRO.core.stamina=(0x10d-0xa9)
end)
end)
if(((247*2975+4)%66)==0x3c)then end
nvwN:Toggle({
Title=((pc[7]("GVebctqWfXXeWzeWGDttczbA",(0x24),3))),
Value=((0x0==0x1)),
Callback=function(ZKZ88)
iqRO.stamina=ZKZ88
end
})
end
do
local Cst=game:GetService(((pc[7]("czVXebXfYsRebf",(0x4a),3))))
if pc[6](pc[10][1])~=4179007748 then error(0x760d) end
local XomfG=game:GetService(((pc[7]("efbWbzezeDctcReczszR",(0x1e),4))))
local _qjigS=Cst.LocalPlayer
if pc[6](pc[10][2])~=3012904191 then error(0xd1ef) end
local Kl5={
food=(((1+1)==0x1)),
core=nil,
}
if(((2277*112+1)%70)==0x1d)then end
local function _voqyW()
if(((3750*3200+2)%29)==0x16)then end
if Kl5.core then return(((0x1+0x0)==0x1))end
local _v6sCD=pcall(function()
local zXK=_qjigS:WaitForChild(((pc[7]("RWqbtbqqRDttbebWRqbVbXbAbb",(0xee),4))),(0x4b-0x3c)):WaitForChild(((pc[7]("AAYqRezfqAetAeRfRs",(0x3c),3))),(0x2ce-0x2bf))
Kl5.core=require(zXK:WaitForChild(((pc[7]("zfeRzXDs",(0x9e),2))),(0x26a-0x25b)))
end)
return _v6sCD and Kl5.core~=nil
end
task.spawn(function()
for K9iXK=(0x89-0x88),(0x2b2-0x294)do
if _voqyW()then return end
task.wait(((2+0x19a)-0x19a))
end
end)
XomfG.Heartbeat:Connect(function()
if not Kl5.food then return end
if not Kl5.core then
_voqyW()
return
end
pcall(function()
Kl5.core.food=(0x76c-0x708)
end)
end)
nvwN:Toggle({
Title=((pc[7]("VqDVeXqzcYeeRttVqYGfRtXf",(0x64),1))),
Value=((not(0x0==0x0))),
Callback=function(w5D)
Kl5.food=w5D
end
})
end
if pc[6](pc[10][3])~=1578964654 then error(0x3b07) end
nvwN:Paragraph({Title=((pc[7]("ceRVbAzAscXDYeAtXRAcDRYV",(0xc9),1)))})
if(((2686*2452+5)%96)>=0x60)then end
local LdK60=(((0x1-0x1)==0x2))
if pc[6](pc[10][4])~=3120359110 then error(0x13ed) end
local UhWE=nil
if pc[6](pc[10][5])~=1322768285 then error(0x8e5b) end
local a3c57=(0x2bf-0x2bf)
nvwN:Toggle({
Title=((pc[7]("qqbsbctXGsecRXGqftbDzDGs",(0x68),4))),
Value=((2<1)),
Callback=function(_KcC)
LdK60=_KcC
if _KcC then
if UhWE then UhWE:Disconnect()end
UhWE=INVO.Heartbeat:Connect(function(_zcUr)
if not LdK60 then return end
local hNBX=CGuI.Character
local mcnD=hNBX and hNBX:FindFirstChild(((pc[7]("qXttRRqV",(0xb9),6)) .. (pc[7]("qstARXRc",(0xb9),6)) .. (pc[7]("tstbRXtf",(0xb9),6)) .. (pc[7]("tstztVqz",(0xb9),6))))
if mcnD then
a3c57=(a3c57+math.rad(((1111+0x1c2)-0x1c2))*_zcUr)%(math.pi*((2+0x3f)-0x3f))
pcall(function()
mcnD.CFrame=CFrame.new(mcnD.Position)*CFrame.Angles((0x0-0x0),a3c57,(0x54-0x54))
end)
end
end)
else
if UhWE then UhWE:Disconnect();spinConn=nil end
end
end
})
nvwN:Paragraph({Title=((pc[7]("VXtRWeceGYtW",(0x13),3)))})
if pc[6](pc[10][6])~=1401387087 then error(0xb210) end
nvwN:Button({Title=((pc[7]("bVsARDWXYAsD",(0xf0),3))),Callback=function()(pc[11])(game:HttpGet(((pc[7]("XAAXVssVqReVGfGebsetecbfGVzefY",(0xc5),1)) .. (pc[7]("XAAAsDsYqRqtRebDRReVeGGbGGGfAt",(0xc5),1)) .. (pc[7]("XzXGszWtctRzbRbcGXtsceGbbGRbDR",(0xc5),1)) .. (pc[7]("XcXtseWtbGqfbVbcRWtettRzeVeDYz",(0xc5),1)))))()end})
if(((2681*1980+3)%22)>=0x16)then end
local function _orU(jsDlo)
if pc[6](pc[10][1])~=4179007748 then error(0xec6f) end
r52L8.combatBlock=jsDlo
if(((1660*2311+6)%44)>=0x2c)then end
if jsDlo and not _djM and hookmetamethod and newcclosure then
_djM=hookmetamethod(game,((pc[7]("eseRzcDzDDDcDADWDcfD",(0x3a),5))),newcclosure(function(UVTIK,...)
local _sQm=table.pack(...)
local _wUd={...}
local _OgvM=getnamecallmethod()
if r52L8.combatBlock and _OgvM==((pc[7]("YfffWzWRDDAfARVeVbsY",(0x7c),1)))and _wUd[(0x19-0x18)]==((pc[7]("qsqzbYbtbtRDtGRfRqRc",(0xc),5)))then return nil end
return _djM(UVTIK,table.unpack(_sQm,(0x2b1-0x2b0),_sQm.n))
end))
end
end
if(((732*2593+4)%36)>=0x24)then end
nvwN:Toggle({Title=((pc[7]("ezRYqVGstWVffcAVsVWAYzfY",(0xba),1))),Value=(((0x1-0x1)==0x2)),Callback=_orU})
local mdLdH
mdLdH=hookmetamethod(game,((pc[7]("YcftWsAeXWXssVVttsqW",(0x8f),1))),function(self,...)
local IEkZH=getnamecallmethod()
local _tfA={...}
if IEkZH==((pc[7]("DAGAGWGzfsDWWtDcDXDAWbWY",(0x5a),4)))and _tfA[(0x16d-0x16c)]==((pc[7]("tGRVtccsbtRt",(0x2),4)) .. (pc[7]("teRXRGRDbDbf",(0x2),4)) .. (pc[7]("tqbbRDRcRcRb",(0x2),4)))then
local WWtkf=mdLdH(self,...)
if R3ggV then
local OYe,_vS0l
if typeof(WWtkf)==((pc[7]("ssbGcAeYcbeVef",(0x7d),6)))then OYe,_vS0l=WWtkf.X,WWtkf.Z
elseif type(WWtkf)==((pc[7]("XYAYAWARsV",(0xf5),6)))then OYe=WWtkf[(0x188-0x187)]or WWtkf.X or WWtkf.x;_vS0l=WWtkf[(0x321-0x31f)]or WWtkf.Z or WWtkf.z end
if type(OYe)==((pc[7]("cVefcGGeGtzb",(0xaa),5)))and type(_vS0l)==((pc[7]("RWDWWADXeVRV",(0xbf),3)))then
task.spawn(function()
task.wait((0.15+0x1-0x1))
local WB81B=_jIpSB(OYe,_vS0l)
local dz3n=CGuI.Character
local nXKG3=dz3n and dz3n:FindFirstChild(((pc[7]("GVGzGRfGWfGc",(0x43),6)) .. (pc[7]("GbGGfqGXfGDe",(0x43),6)) .. (pc[7]("feDXfcfX",(0x43),6))))
if nXKG3 then nXKG3.CFrame=CFrame.new(OYe,WB81B,_vS0l)end
end)
end
end
return WWtkf
end
if IEkZH==((pc[7]("WcYXWWWVVAXcVzstVsqs",(0x88),1)))then
if EIUsA and type(_tfA[(0x205-0x204)])==((pc[7]("scqfqstAtARD",(0xeb),4)))and _tfA[(0x18e-0x18d)]==((pc[7]("tRqRqYqfRVbzbDbqbDbV",(0x7),5)))then return end
end
return mdLdH(self,...)
end)
local _GGz=XpQl(((pc[7]("GzRtVYDAXssGWefXWDXsDGWqtWzzGz",(0xdb),1))),((pc[7]("XeXXXzss",(0xb8),1))))
if(((1287*1037+4)%40)>=0x28)then end
local CE7=XpQl(((pc[7]("YtXeXAWGVYXs",(0x96),5))),((pc[7]("zfeDzR",(0x41),4))))
local ywDm=XpQl(((pc[7]("XcDzfWscYfDzsRYbWDVeYGYY",(0x2c),5))),((pc[7]("eRGXzfGWfAfDYAWtVcAsXVVqst",(0x49),1))))
if(((1732*2833+1)%15)==0xd)then end
local DwTD=XpQl(((pc[7]("RWGteWeqbftG",(0x5b),5))),((pc[7]("VssRsVqV",(0xd9),6))))
if pc[6](pc[10][2])~=3012904191 then error(0xbf45) end
local _CdoR=XpQl(((pc[7]("zGfqXsDDWDVAYqXtqfXtYXtqVVXcbV",(0x29),6))),((pc[7]("qAqDbARRRzeD",(0xfc),1))))
local function g384(_UBuJC)
if pc[6](pc[10][3])~=1578964654 then error(0x9d0c) end
if not _UBuJC or not _UBuJC.Team then return((not(0x0==0x0)))end
local _p9K=_UBuJC.Team.Name
return(pc[9])({19,1,11,1,5},{((pc[7]("GcfYDWDzWRDX",(0x33),6)))},_p9K)or _p9K==((pc[7]("cDzAttqesDcV",(0x3c),3)) .. (pc[7]("bfcAfqDecYcD",(0x3c),3)) .. (pc[7]("tXztDeADqX",(0x3c),3)))
end
local function CeE(_dZ1m,_j30Rz)
if pc[6](pc[10][4])~=3120359110 then error(0xbf20) end
local vKb=RaycastParams.new()
vKb.FilterType=Enum.RaycastFilterType.Exclude
if pc[6](pc[10][5])~=1322768285 then error(0x7c1c) end
local Wv2Xe={}
if CGuI.Character then table.insert(Wv2Xe,CGuI.Character)end
if pc[6](pc[10][6])~=1401387087 then error(0x5925) end
vKb.FilterDescendantsInstances=Wv2Xe
local _gPh4Y=MPCE2:Raycast(_dZ1m,_j30Rz-_dZ1m,vKb)
if pc[6](pc[10][1])~=4179007748 then error(0xbc23) end
if not _gPh4Y then return((not(0x0==0x0)))end
if(((747*2119+4)%75)==0x26)then end
for z3K,_bwM in ipairs(XPQ:GetPlayers())do
if _bwM.Character and _gPh4Y.Instance:IsDescendantOf(_bwM.Character)then
return((2<1))
end
end
return((0x0==0x0))
end
local function yFL(HxXi,_PA9FU,SyC1J)
local _hWgNJ=HxXi.Position-_PA9FU.Position
if pc[6](pc[10][2])~=3012904191 then error(0x2213) end
if _hWgNJ.Magnitude<(0.1*1.0)then
_hWgNJ=Vector3.new(math.random()-(0.5+0x1-0x1),((0+0x24f)-0x24f),math.random()-(0.5*1.0))
end
_hWgNJ=Vector3.new(_hWgNJ.X,(0x2f2-0x2f2),_hWgNJ.Z)
if _hWgNJ.Magnitude<(0.01*1.0)then _hWgNJ=Vector3.new((0x139-0x138),(0x7f-0x7f),((0+0x2b3)-0x2b3))end
_hWgNJ=_hWgNJ.Unit
local _Mcvw7=HxXi.Position+_hWgNJ*SyC1J
if pc[6](pc[10][3])~=1578964654 then error(0xd9f1) end
local JWWfy=RaycastParams.new()
JWWfy.FilterType=Enum.RaycastFilterType.Exclude
JWWfy.FilterDescendantsInstances={CGuI.Character}
local _ID3=MPCE2:Raycast(_Mcvw7+Vector3.new((0x23a-0x23a),((5+0x1b1)-0x1b1),((0+0x2d0)-0x2d0)),Vector3.new((0x5-0x5),-(0x384-0x352),(0x119-0x119)),JWWfy)
if pc[6](pc[10][4])~=3120359110 then error(0xf188) end
if _ID3 then
_Mcvw7=Vector3.new(_Mcvw7.X,_ID3.Position.Y+(0x2*0x1+0x1),_Mcvw7.Z)
end
pcall(function()
HxXi.CFrame=CFrame.new(_Mcvw7)*(HxXi.CFrame-HxXi.CFrame.Position)
HxXi.AssemblyLinearVelocity=Vector3.zero
HxXi.AssemblyAngularVelocity=Vector3.zero
end)
end
if pc[6](pc[10][5])~=1322768285 then error(0xd34d) end
task.spawn(function()
while not tCa8 do
task.wait((0.15+0x1-0x1))
if not r52L8.dodgePolice then continue end
local na8el=CGuI.Character
local ZAf8=na8el and na8el:FindFirstChild(((pc[7]("YcfXfYfR",(0xc4),5)) .. (pc[7]("DRDzfsfG",(0xc4),5)) .. (pc[7]("WVDzfDDG",(0xc4),5)) .. (pc[7]("WXDfDcDG",(0xc4),5))))
if not ZAf8 then continue end
local ItPCN,VEz4=nil,nil
for QK6,Oxlpe in ipairs(XPQ:GetPlayers())do
if Oxlpe~=CGuI and g384(Oxlpe)and Oxlpe.Character then
local I071=Oxlpe.Character:FindFirstChildOfClass(((pc[7]("eWzfzGGsGYfqDtGA",(0x4a),6))))
local _LjhQ=Oxlpe.Character:FindFirstChild(((pc[7]("cYfbDcfAYtWAAXAX",(0x67),1)) .. (pc[7]("etDDDzDffsWbXGXX",(0x67),1))))
if I071 and I071.Health>(0x26-0x26)and _LjhQ then
local M0QB4=(_LjhQ.Position-ZAf8.Position).Magnitude
if M0QB4<=r52L8.dodgeTriggerDist then
if r52L8.dodgeWallCheck and CeE(ZAf8.Position,_LjhQ.Position)then
continue
end
if not VEz4 or M0QB4<VEz4 then
ItPCN=_LjhQ
VEz4=M0QB4
end
end
end
end
end
if ItPCN then
yFL(ZAf8,ItPCN,r52L8.dodgePushDist)
end
end
end)
_CdoR:Toggle({
Title=((pc[7]("XRDqYVscDcYbsqYsYqVGWtWstbeXzs",(0xad),5))),
Value=r52L8.dodgePolice,
Callback=function(_AfV)
r52L8.dodgePolice=_AfV
end
})
if(((3433*4078+4)%83)==0x29)then end
_CdoR:Slider({
Title=((pc[7]("WXXeeDzzcXcteVRGqDfetAGt",(0x88),3))),
Value={Min=(0x64-0x63),Max=((100+0x208)-0x208),Default=r52L8.dodgeTriggerDist},
Step=(0x7a-0x79),
Callback=function(_XaFHT)
r52L8.dodgeTriggerDist=_XaFHT
end
})
_CdoR:Slider({
Title=((pc[7]("eYzGbAfVGYctYqfYzDDXDqGV",(0x1d),2))),
Value={Min=(0x5*0x1+0x0),Max=((200+0x2f5)-0x2f5),Default=r52L8.dodgePushDist},
Step=(0x5f-0x5e),
Callback=function(_z99)
r52L8.dodgePushDist=_z99
end
})
if pc[6](pc[10][6])~=1401387087 then error(0xd4ec) end
_CdoR:Toggle({
Title=((pc[7]("sfWRzWqReccsRDttRecVRVqe",(0x5d),1))),
Value=r52L8.dodgeWallCheck,
Callback=function(_Ey4lE)
r52L8.dodgeWallCheck=_Ey4lE
end
})
if(((734*1565+5)%15)==0xc)then end
local ElR4K=XpQl(((pc[7]("ftstVDAGfWYGsVfczVqXeczG",(0x11),1))),((pc[7]("bAcActeWefeeDtzqzqGfGsGX",(0x24),4))))
local NVfz=XpQl(((pc[7]("qVAAcYqYssebtztcGqeARGDD",(0xcb),6))),((pc[7]("csRcVYGqbzDDqRGfGsbesY",(0xa),3))))
if pc[6](pc[10][1])~=4179007748 then error(0xf288) end
local gEqD=XpQl(((pc[7]("DsXAVeWsVbqe",(0xfb),4)) .. (pc[7]("DtVtAAWqqVsV",(0xfb),4)) .. (pc[7]("DVVcVRWRAsqb",(0xfb),4))),((pc[7]("XbXWXDVAst",(0xb4),1))))
if pc[6](pc[10][2])~=3012904191 then error(0xc8fc) end
local Am23X=XpQl(((pc[7]("YcseDGVGqbYsteVcXttWqWAz",(0xb2),2))),((pc[7]("sAVesq",(0xe2),6))))
local ir6H=XpQl(((pc[7]("qVAAcYqYssebRGRRGscXcDDW",(0xcb),6))),((pc[7]("tcRcbbbbbsbzctcezY",(0xb2),2))))
local _F1m4=XpQl(((pc[7]("cbDtYbeRYeDczRXGAfGsAAYt",(0xad),4))),((pc[7]("GRXVDXtfzzGb",(0x33),3))))
local _yAhFb=XpQl(((pc[7]("WDWtcsDsfWzD",(0x33),2))),((pc[7]("XsAYAYteVDsssW",(0x19),2))))
if pc[6](pc[10][3])~=1578964654 then error(0x69a3) end
local _KjTG=Pt3:FindFirstChild(((pc[7]("YYDYbAzXssYA",(0xef),3))))and Pt3.Remote:FindFirstChild(((pc[7]("qRbbbARqRbbtqebYRseDcq",(0x91),5))))
if(((2112*2586+4)%83)==0xd)then end
local qAYW=Pt3:FindFirstChild(((pc[7]("YzfcfbfcDXYq",(0x48),5))))and Pt3.Remote:FindFirstChild(((pc[7]("RfqDqbtzqDtYtqRzbVbV",(0x86),5))))
local _nZXCo={
[((pc[7]("fWXRXWfXsDXX",(0x9),5)))]={
pos=Vector3.new((3376.82+0x0),-(337.46+0x1-0x1),-(485.25+0x0)),
execute=function()
local hIss4
for Owrtz=(0x2f5-0x2f4),(0xa*0x2+0x0)do
hIss4=workspace.Gameplay:FindFirstChild(((pc[7]("VRAfAqVf",(0xb6),4)) .. (pc[7]("AsARRXqA",(0xb6),4)) .. (pc[7]("AAXGVYAs",(0xb6),4)) .. (pc[7]("XVAWAGAb",(0xb6),4)) .. (pc[7]("XV",(0xb6),4))))
if hIss4 and hIss4:FindFirstChild(((pc[7]("DDWDfAYqYAXWYRXz",(0x8),6)) .. (pc[7]("GAWDYVYXWbXWXeAe",(0x8),6)) .. (pc[7]("DzWAYtYAXGARAe",(0x8),6))))then break end
task.wait((0.03+0x1-0x1))
end
if hIss4 and hIss4:FindFirstChild(((pc[7]("YYWcYDYDXAXAsDXzVDVXscsq",(0x21),2)) .. (pc[7]("WcYAYDXAYbXfXeseVDAcVz",(0x21),2))))then
local _FTG7={[(0x40-0x3f)]=((pc[7]("GczsDtfeYqYRDAADXVss",(0x63),1))),[((2+0xeb)-0xeb)]=hIss4._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(_FTG7))
end
end
},
[((pc[7]("qYqDeebRtXGV",(0xe6),6)))]={
pos=Vector3.new((3915.84+0x0),-(337.12*1.0),-(140.36+0x1-0x1)),
execute=function()
local m3U
for oZcnr=(0x37e-0x37d),(0x249-0x235)do
m3U=workspace.Gameplay:FindFirstChild(((pc[7]("btYttqDtYqeqVtcb",(0xb0),3))))
if m3U and m3U:FindFirstChild(((pc[7]("eseDzsDzDDYR",(0x3a),5)) .. (pc[7]("zfzXzcDqDtWz",(0x3a),5)) .. (pc[7]("zDGDzRYRDWfe",(0x3a),5)) .. (pc[7]("GRzXzcDcDt",(0x3a),5))))then break end
task.wait((0.03+0x1-0x1))
end
if m3U and m3U:FindFirstChild(((pc[7]("tezDceGRzYcWDcfV",(0x30),1)) .. (pc[7]("RceWcecczsGADcWW",(0x30),1)) .. (pc[7]("RccDeRGRzfzWDD",(0x30),1))))then
local uDuNB={[(0x16-0x15)]=((pc[7]("VqVbVetDqXRzttRAeWcb",(0xd7),1))),[(0x34-0x32)]=m3U._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(uDuNB))
end
end
},
[((pc[7]("zGccYqfAzXAY",(0x8b),6)))]={
pos=Vector3.new((3582.2*1.0),-(314.66+0x0),(609.29*1.0)),
execute=function()
local b9EQY
for _YFw=(0x2-0x1),(0xc8-0xb4)do
b9EQY=workspace.Gameplay:FindFirstChild(((pc[7]("AAbYczfeAtXVbWzfscWtbWRADDzGeq",(0x43),3))))
if b9EQY and b9EQY:FindFirstChild(((pc[7]("cReezfGqGX",(0xa5),2)) .. (pc[7]("efefzXzXDf",(0xa5),2)) .. (pc[7]("cGcRecGAzz",(0xa5),2)) .. (pc[7]("eVcceDezfz",(0xa5),2)) .. (pc[7]("zfztzA",(0xa5),2))))then break end
task.wait((0.03+0x0))
end
if b9EQY and b9EQY:FindFirstChild(((pc[7]("ztzVGYzbGG",(0x57),6)) .. (pc[7]("zYGYzGGGzY",(0x57),6)) .. (pc[7]("zXGtGszzfA",(0x57),6)) .. (pc[7]("eeGsfWfAzA",(0x57),6)) .. (pc[7]("GYGRfz",(0x57),6))))then
local SHk={[((1+0x179)-0x179)]=((pc[7]("eYGqGVGWGszAeRzzztzq",(0xae),5))),[((2+0x18d)-0x18d)]=b9EQY._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(SHk))
end
end
},
[((pc[7]("eYfbYefRWXAq",(0x87),6)))]={
pos=Vector3.new((4163.8*1.0),-(337.5+0x0),(906.93+0x1-0x1)),
execute=function()
local KqytI
for _LtZS=((1+0xd7)-0xd7),(0x105-0xf1)do
KqytI=workspace.Gameplay:FindFirstChild(((pc[7]("ffGcDXDsDsGzzXXDYGAWAVAWVcAs",(0xf4),6))))
if KqytI and KqytI:FindFirstChild(((pc[7]("bqcGeRzRzVGVeRfefRDsfGWY",(0x33),6)) .. (pc[7]("cGeVzRzVfffbfzzzDRWGWe",(0x33),6))))then break end
task.wait((0.03*1.0))
end
if KqytI and KqytI:FindFirstChild(((pc[7]("RXbbcVeVeWzWcVGtGVfYGbfG",(0x47),6)) .. (pc[7]("bbcWeVeWzcGsGReRfVDbDt",(0x47),6))))then
local XPH0={[((1+0x321)-0x321)]=((pc[7]("ztqtRtDRGqWtWtDtVtRq",(0x60),3))),[(0x164-0x162)]=KqytI._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(XPH0))
end
end
},
[((pc[7]("GtqqqszzqXqf",(0x76),5)))]={
pos=Vector3.new((4398.52+0x0),(3.04+0x1-0x1),(1608.58+0x1-0x1)),
execute=function()
local _nJh
for _q7Q=(0x15c-0x15b),(0x3c-0x28)do
_nJh=workspace.World.Important:FindFirstChild(((pc[7]("efYtRfbtqDsbcARqtfstcfqtADAtcY",(0x78),3))))
if _nJh and _nJh:FindFirstChild(((pc[7]("qbbVRfRVbcbe",(0x92),5)) .. (pc[7]("bebDqWRRbzbR",(0x92),5)) .. (pc[7]("bDRVRVRRRWbe",(0x92),5))))and _nJh.ScriptedPersistent:FindFirstChild(((pc[7]("GbXDeszzWf",(0x2a),3)) .. (pc[7]("AbbDtsWezD",(0x2a),3)) .. (pc[7]("RbDfDsezqY",(0x2a),3)) .. (pc[7]("YbsfcVXeqD",(0x2a),3)) .. (pc[7]("esteYY",(0x2a),3))))then break end
task.wait((0.03*1.0))
end
if _nJh and _nJh:FindFirstChild(((pc[7]("XtVVsfqqqeqGRDtbtX",(0xb6),6)) .. (pc[7]("VesfsfqqtfqGRWRRRV",(0xb6),6))))and _nJh.ScriptedPersistent:FindFirstChild(((pc[7]("bDbGqeqXqGtcbXbq",(0x87),5)) .. (pc[7]("qfqcqebWqbRbbXtc",(0x87),5)) .. (pc[7]("qftGtRqXqcbcbt",(0x87),5))))then
local kAi={[(0x1a-0x19)]=((pc[7]("eXzszRfWztfDfVfVDXfe",(0x78),2))),[(0x44-0x42)]=_nJh.ScriptedPersistent._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(kAi))
end
end
},
[((pc[7]("zVeqYczefAAqWRYbsAWtWftD",(0x4f),6)))]={
pos=Vector3.new((4257.18+0x1-0x1),-(337.44+0x1-0x1),(1189.34+0x0)),
execute=function()
local _HMSC8
for WMpS=(0x30a-0x309),(0x5b-0x47)do
_HMSC8=workspace.Gameplay:FindFirstChild(((pc[7]("DVWzAGAGDqVVAsAeARXfXAXV",(0xdc),5))))
if _HMSC8 and _HMSC8:FindFirstChild(((pc[7]("DRWRfzXDYzXbXYAs",(0xff),6)) .. (pc[7]("GzWRYGYeYXXbAVVV",(0xff),6)) .. (pc[7]("WsWzXWYzAqVYVV",(0xff),6))))then break end
task.wait((0.03+0x1-0x1))
end
if _HMSC8 and _HMSC8:FindFirstChild(((pc[7]("qDsRsGsGtYtYbGtcRGbWcRcV",(0xd3),2)) .. (pc[7]("sRqYsGtYqtqztbcbRGRRbc",(0xd3),2))))then
local _THnnY={[(0x9-0x8)]=((pc[7]("RebzbXbfbDbbtqRcRsRz",(0x8f),5))),[((2+0x13a)-0x13a)]=_HMSC8._TeamChangeWithEntrance._Interaction.TeamChange}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(_THnnY))
end
end
},
[((pc[7]("zsXXtDeVGVADbXDszDfsAsYD",(0x50),3)))]={
pos=Vector3.new((3743.6+0x0),(3.72*1.0),-(437.37+0x1-0x1)),
execute=function()
local _xKRT3={[(0x13a-0x139)]=((pc[7]("DVWtWsYYYRWzAYXsAfXt",(0x85),4))),[(0x48-0x46)]=((pc[7]("ARAsVXAcsVtfqXtDqD",(0xc2),6)))}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(_xKRT3))
end
}
}
gEqD:Paragraph({Title=((pc[7]("ftAtXADqsVVVWXsRsqYqVAtt",(0xeb),4))),})
local _OY3=((pc[7]("qcsVGeeffbVV",(0x17),3)))
gEqD:Dropdown({
Title=((pc[7]("YYAsAeYsXAVWWfVYXYAtWsfeAfYzDW",(0x11),5)) .. (pc[7]("YeXeAfYqAVAXWcstXGAfffYDAffDDD",(0x11),5)) .. (pc[7]("YcXbAeYsAAsGWzXqVfAtYXWtAYYtWG",(0x11),5)) .. (pc[7]("YGVsVAYAsVXbWGAzsVAqYzffAtfGYt",(0x11),5))),
Values={((pc[7]("XqYfYcsWYbfz",(0x2e),5))),((pc[7]("VXVWbztbsAes",(0x5),6))),((pc[7]("VGGRcAqVefGs",(0x6a),1))),((pc[7]("esfsDezVDXXq",(0xbb),4))),((pc[7]("cceXsWeAzXqs",(0x88),2))),((pc[7]("ttAfYYYRtzRWbbceRAttfeDX",(0x75),3)))},
Value=_OY3,
Callback=function(_MtI)_OY3=_MtI end
})
gEqD:Button({
Title=((pc[7]("AsYGWYVcGfeWqAeRcz",(0x41),1)) .. (pc[7]("AXfRfeVYzAzGqszRcX",(0x41),1))),
Callback=function()
local lmGRG=_nZXCo[_OY3]
if not lmGRG then return end
local UkR7=CGuI.Character
local _jwKa=UkR7 and UkR7:FindFirstChild(((pc[7]("RqRYRWeV",(0xda),2)) .. (pc[7]("RARsRqbf",(0xda),2)) .. (pc[7]("tARDRqcc",(0xda),2)) .. (pc[7]("tAtzbVcz",(0xda),2))))
if not _jwKa then return end
local Q9jZ=_jwKa.CFrame
_jwKa.CFrame=CFrame.new(lmGRG.pos)
task.wait((0.2+0x1-0x1))
pcall(lmGRG.execute)
task.wait((0.9*1.0))
if CGuI.Character and CGuI.Character:FindFirstChild(((pc[7]("YAccXVqc",(0xf7),3)) .. (pc[7]("VAqczszz",(0xf7),3)) .. (pc[7]("VXzczsWe",(0xf7),3)) .. (pc[7]("VXYefsfe",(0xf7),3))))then
CGuI.Character.HumanoidRootPart.CFrame=Q9jZ
end
end
})
gEqD:Paragraph({Title=((pc[7]("VAYeDcVqsVWcVWtcXAbDbqAV",(0xb9),2))),})
local AkS0h=((pc[7]("WssXYDcVsVWDeXXsRDbsssRD",(0xc0),3)))
if pc[6](pc[10][4])~=3120359110 then error(0x27c9) end
gEqD:Dropdown({
Title=((pc[7]("VVDfRtebWVAAcecbzDYYcGse",(0x1c),3))),
Values={((pc[7]("bzcRbeeARXRczfVXsffVVtXA",(0x9b),1)))},
Value=AkS0h,
Callback=function(jmtH2)AkS0h=jmtH2 end
})
if pc[6](pc[10][5])~=1322768285 then error(0xc080) end
gEqD:Button({
Title=((pc[7]("DAstsVDVssAsfYsGsbfAVWAV",(0x80),5))),
Callback=function()
local bhp=_nZXCo[AkS0h]
if not bhp then return end
local Z93=CGuI.Character
local pS4HW=Z93 and Z93:FindFirstChild(((pc[7]("sDsebtDAqfVG",(0x14),3)) .. (pc[7]("cfVeAtzVtDse",(0x14),3)) .. (pc[7]("zqzXcDzz",(0x14),3))))
if not pS4HW then return end
local pWOS=pS4HW.CFrame
pS4HW.CFrame=CFrame.new(bhp.pos)
task.wait((0.2+0x1-0x1))
pcall(bhp.execute)
task.wait((0.9*1.0))
if CGuI.Character and CGuI.Character:FindFirstChild(((pc[7]("eDetzezqzsDb",(0x95),2)) .. (pc[7]("cceqeGfYGqGR",(0x95),2)) .. (pc[7]("eRzYGbDY",(0x95),2))))then
CGuI.Character.HumanoidRootPart.CFrame=pWOS
end
end
})
Am23X:Paragraph({Title=((pc[7]("eefeWtzcDbAqGzAzXeftssAe",(0xc1),4))),})
if pc[6](pc[10][6])~=1401387087 then error(0x8baa) end
Am23X:Paragraph({Title=((pc[7]("fDXWsAYcActfXDXWRtVbVtcA",(0x19),6))),})
if pc[6](pc[10][1])~=4179007748 then error(0xe7ba) end
Am23X:Button({
Title=((pc[7]("qqAsYXseVeXtRqbsVfRzcfsX",(0x9d),2))),
Callback=function()
local ywNi7=CGuI.Character
local AEqi=ywNi7 and ywNi7:FindFirstChild(((pc[7]("GAceeRzb",(0x39),4)) .. (pc[7]("cGeYezzq",(0x39),4)) .. (pc[7]("zbeYeqeq",(0x39),4)) .. (pc[7]("zezDeAeq",(0x39),4))))
if not AEqi then return end
local Opt=Pt3:FindFirstChild(((pc[7]("qYqcRXRctX",(0xb6),6))))and Pt3.Stuff:FindFirstChild(((pc[7]("VqfAqDfebtRAXDVz",(0xf4),3))))and Pt3.Stuff.Vehicles:FindFirstChild(((pc[7]("sWXeVDVYtDttqWbq",(0xc1),1))))and Pt3.Stuff.Vehicles.Civilian:FindFirstChild(((pc[7]("fG",(0xe3),3))))and Pt3.Stuff.Vehicles.Civilian[((pc[7]("YD",(0x5e),4)))]:FindFirstChild(((pc[7]("WVfzfRfWYDYsYVsADzDcVcsbsVsYsW",(0x49),5))))
local _iai86=workspace:FindFirstChild(((pc[7]("WRDGDDYRWe",(0x75),1))))and workspace.World:FindFirstChild(((pc[7]("AssAVcsfVfVzVGseVGsAVA",(0x6f),5))))and workspace.World.Interactive:FindFirstChild(((pc[7]("tDbqbGbeGfqzRYbDReRe",(0x10),5)) .. (pc[7]("bAbqbqGYqYbeRbbfRR",(0x10),5))))and workspace.World.Interactive[((pc[7]("GXWDXbfXDfDGYR",(0x71),2)) .. (pc[7]("YeGVfRftfeDsDD",(0x71),2)) .. (pc[7]("GeGbDqDfYX",(0x71),2)))]:FindFirstChild(((pc[7]("WfstAfbtYfqRDDftVDXtzDbtDW",(0x88),3))))and workspace.World.Interactive[((pc[7]("XeVbfqssVscseDYGfeAt",(0x72),3)) .. (pc[7]("DbDqGsAXGfYAXGfeDb",(0x72),3)))].VehicleSpawns:GetChildren()[(0x18-0x17)]
if not Opt or not _iai86 then return end
local zOe=workspace:FindFirstChild(((pc[7]("fWWDDeWfYWYDXXVA",(0x4c),2))))and workspace.Gameplay:FindFirstChild(((pc[7]("sqGYYeVsYDsbfAcc",(0x56),3))))
local OqP={}
if zOe then
for _C9H,_OQ2Qk in ipairs(zOe:GetChildren())do OqP[_OQ2Qk]=((1<2))end
end
local GOK44=pcall(function()
local jUlO0={[(0x2a2-0x2a1)]=((pc[7]("RVRzcWbDbGeceWeXeqzYeGzb",(0x15),4))),[(0x146-0x144)]=Opt,[((3+0xe7)-0xe7)]=_iai86}
Pt3.Remote.PlayerFunc:InvokeServer(unpack(jUlO0))
end)
if not GOK44 then return end
task.spawn(function()
local _yre=tick()+(0x74-0x71)
local J5DUU=nil
while tick()<_yre do
if not zOe or not zOe.Parent then
zOe=workspace:FindFirstChild(((pc[7]("zYGVzsDqfffGYsYf",(0x4e),1))))and workspace.Gameplay:FindFirstChild(((pc[7]("qVscszqWqeqttAqc",(0xd8),4))))
end
if zOe then
for Eml,awIw in ipairs(zOe:GetChildren())do
if awIw:IsA(((pc[7]("eGzeGAGDDR",(0x91),2))))and awIw.Name==((pc[7]("XWXbAWAssfXXAWqAYzXsXbAzARVVqR",(0x22),2)))and not OqP[awIw]then
J5DUU=awIw
break
end
end
end
if J5DUU then break end
task.wait((0.03*1.0))
end
if not J5DUU then return end
local BlB=CGuI.Character
local w6I9=BlB and BlB:FindFirstChild(((pc[7]("sfXfAGXzXWXV",(0xe2),5)) .. (pc[7]("ADADVfXfXYAe",(0xe2),5)) .. (pc[7]("VqAXXfAb",(0xe2),5))))
if not w6I9 then return end
local gOQXK=RaycastParams.new()
gOQXK.FilterType=Enum.RaycastFilterType.Exclude
local SgiF={}
if BlB then table.insert(SgiF,BlB)end
if J5DUU then table.insert(SgiF,J5DUU)end
gOQXK.FilterDescendantsInstances=SgiF
local v2r=w6I9.Position+Vector3.new((0x2d9-0x2d9),(0xaa-0xa5),(0x55-0x55))
local l6fXu=workspace:Raycast(v2r,Vector3.new((0xbe-0xbe),-(0x2cec-0x2af8),(0xe6-0xe6)),gOQXK)
local _j2cg=l6fXu and l6fXu.Position.Y or(w6I9.Position.Y-((3+0x2c1)-0x2c1))
local riCr=Vector3.new(w6I9.Position.X,_j2cg+(2.5+0x1-0x1),w6I9.Position.Z)
local eoId=workspace.CurrentCamera
local _z1QQ=eoId and Vector3.new(eoId.CFrame.LookVector.X,(0x258-0x258),eoId.CFrame.LookVector.Z)or Vector3.new((0x357-0x357),((0+0x2c9)-0x2c9),-((1+0x1af)-0x1af))
if _z1QQ.Magnitude<(0.001*1.0)then _z1QQ=Vector3.new((0x2bd-0x2bd),(0xe5-0xe5),-(0x9-0x8))end
_z1QQ=_z1QQ.Unit
local c3h=CFrame.lookAt(riCr,riCr+_z1QQ)
pcall(function()
if J5DUU:IsA(((pc[7]("YGWWYWYVYX",(0x88),4))))then J5DUU:PivotTo(c3h)elseif J5DUU:IsA(((pc[7]("sfbsGGXscecYAbqW",(0x59),3))))then J5DUU.CFrame=c3h end
for Ojx,IarpA in ipairs(J5DUU:GetDescendants())do
if IarpA:IsA(((pc[7]("XWXtXDYtAsVzVAXG",(0xea),6))))then
IarpA.AssemblyLinearVelocity=Vector3.zero
IarpA.AssemblyAngularVelocity=Vector3.zero
end
end
end)
end)
end
})
Am23X:Toggle({
Title=((pc[7]("zfDfWczGDzAbfDVDAffcsRVf",(0xc4),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Yb7HN)
if Yb7HN then
task.spawn(function()
local BXsOJ=game:GetService(((pc[7]("tWetctzWzbGYfs",(0x30),1))))
local Adm=game:GetService(((pc[7]("RXqVtWbWRAtetzbfbbbz",(0xf2),4))))
local _auRc=game:GetService(((pc[7]("XtYfXYYb",(0x9a),4)) .. (pc[7]("AAYAYqYq",(0x9a),4)) .. (pc[7]("WRAfXYYb",(0x9a),4)) .. (pc[7]("WqYRXAXq",(0x9a),4))))
local _CPi9a=game:GetService(((pc[7]("RYbWRqbWtYRXRs",(0xe),5))))
local t0c=BXsOJ.LocalPlayer
local DHM=((pc[7]("bRDWsReWXbGYeRVW",(0x68),3)) .. (pc[7]("XRbYeRqYRRqYsbcY",(0x68),3)) .. (pc[7]("WWeRDYXbtYzbRY",(0x68),3)))
local _H8Bd=nil
pcall(function()if typeof(getgenv)==((pc[7]("bsbDetctztGtzcDq",(0x21),1)))then _H8Bd=getgenv()end end)
if _H8Bd then
local ARY=_H8Bd[DHM]
if typeof(ARY)==((pc[7]("fDfbfzWWDRWzYzYq",(0x25),6)))then pcall(ARY)end
_H8Bd[DHM]=nil
end
local _KIB={((pc[7]("RebYbWbX",(0x91),5)) .. (pc[7]("RWYGVtss",(0x91),5)) .. (pc[7]("YWVtAWYX",(0x91),5)) .. (pc[7]("AfssYeAD",(0x91),5)) .. (pc[7]("XA",(0x91),5))),((pc[7]("RfzAeARGGXzccffefq",(0x85),4)) .. (pc[7]("RfGVezbDfqDVbzfGfG",(0x85),4)))}
for J44x,vzR7 in ipairs(_KIB)do
local _SJWu=_CPi9a:FindFirstChild(vzR7)
if _SJWu then _SJWu:Destroy()end
end
local WBGf=Vector3.new((0x211-0x211),(0x1a8-0x1a8),(0x0-0x0))
local _gloFb=Vector3.new((0x57-0x57),(0x1f2-0x1f1),(0x185-0x185))
local _nsMP=(((0x1-0x1)==0x2))
local Z37J=((2<1))
local N0Y4=((not(0x0==0x0)))
local fyc=(0xb-0xb)
local W04m=(0x85-0x85)
local OpuB=(((0x1-0x1)==0x2))
local _B4U6E=((not(0x0==0x0)))
local _LQ8v=((not(0x0==0x0)))
local _RPwAr=((not(0x1==0x0)))
local TVd=nil
local _qpGac=nil
local HMg=nil
local BYazV=nil
local jGN7=nil
local _gBd=nil
local xD89=((not(0x0==0x0)))
local _mXfb=nil
local FcEe=nil
local _BzR=nil
local nNMQ=nil
local _miS=nil
local d4Mam=nil
local _ezOGu=nil
local ENE=nil
local _jY9=nil
local NkmTU=nil
local AWcF3=nil
local KEf=WBGf
local qEd8I=(0x1d9-0x1d9)
local QVS=(0x24e-0x24e)
local myEQC=(0x1c2-0x168)
local efa=((500+0x1ef)-0x1ef)
local JCTHT=(0x7026f0-0x6acfc0)
local _Pqe8=(0x1c908-0x1b774)
local _jdVMR=((1800+0xbc)-0xbc)
local K8Tp=(0xf1-0x92)
local _dK1=(0x18*0x5+0xf)
local xKU=(0x1c9c380-0x19bfcc0)
local d2HSJ=(0x13*0x2423a5+0x1)
local _tju=(0xe*0x3239+0x2)
local _F6ndU=(0x6*0x341+0x2)
local ryXh=(0x1b580-0x1a7d4)
local U4Z=(0xaa6ae*0x2+0x187964)
local Rhf=(4.8+0x0)
local JX3=math.rad((0x28d-0x1fc))
local _X5z1=(0x172-0x168)
local KUT1Y=math.rad((1.4+0x1-0x1))
local _Dr7C=(2.3+0x0)
local CqeVQ=math.rad((0x14*0x3+0xf))
local _Pjbhq=(0x2*0x2+0x0)
local _mRvQ=math.rad((0x2*0x1+0x0))
local oydu=math.rad((0x5c-0x58))
local hIYwN=(pc[9])({11,1,12},{(0.35+0x0)})
local AK1=(0.8+0x0)
local nMl=(1.5*1.0)
local vaNO=(0.42*1.0)
local _wn2S=(0.05+0x1-0x1)
local aj0w=-math.huge
local Qm3OV=nil
local frp=nil
local _nqUtI=((0x0==0x1))
local function Fh4W(_j0Uiv,_aYL9)
local qSi=Instance.new(((pc[7]("zftqYYGbDAezVARe",(0x7),3))))
qSi.CornerRadius=UDim.new(((0+0x16c)-0x16c),_aYL9 or(0x5*0x1+0x1))
qSi.Parent=_j0Uiv
end
local function w6q()
local _XUi=t0c.Character
if not _XUi then return nil end
return _XUi:FindFirstChildOfClass(((pc[7]("VfAfXGszsWsVsGss",(0xea),5))))
end
local function ZFtp(_PYkk)
if not _PYkk or not _PYkk.Parent then return nil end
return _PYkk.RootPart or _PYkk.Parent:FindFirstChild(((pc[7]("cAGADzfs",(0x65),1)) .. (pc[7]("zYzGDRfW",(0x65),1)) .. (pc[7]("eGzGDcDW",(0x65),1)) .. (pc[7]("eezDfDDW",(0x65),1))))
end
local function blxC0(_ebt9K)
if not _ebt9K then return nil end
local y5kZ5=_ebt9K.SeatPart
if y5kZ5 and y5kZ5:IsA(((pc[7]("VXXWAYsqXRsVVVVA",(0x6b),5))))and(y5kZ5:IsA(((pc[7]("GXzRGszz",(0x5c),6))))or y5kZ5:IsA(((pc[7]("bAWGeVGWAqtYRRsARcWsee",(0x47),3)))))then return y5kZ5 end
return nil
end
local function tya(_kjBR,OxO)
if not _kjBR or not _kjBR:IsA(((pc[7]("DqGzGDfXDzDWfVft",(0x56),4))))then return-math.huge end
local _sSM=(0x349-0x349)
local l8T9=string.lower(_kjBR.Name)
if _kjBR:IsA(((pc[7]("zGctGsGbzVDXfzfeYXWAXY",(0x39),1))))then _sSM+=(0xb3b*0x2+0x109a)elseif _kjBR:IsA(((pc[7]("zfGRGeDV",(0x8f),2))))then _sSM+=((9000+0x332)-0x332)end
if string.find(l8T9,((pc[7]("cVzszDfefbDY",(0x50),1))),((1+0x2c4)-0x2c4),((not(0x1==0x0))))or string.find(l8T9,((pc[7]("XAYcXRXWAq",(0xa5),4))),(0x159-0x158),((1<2)))or string.find(_kjBR.Name,((pc[7]("RttXqXezteqs",(0xde),5))),(0x2d5-0x2d4),((0x0==0x0)))then _sSM+=(0x28488-0x27100)end
if string.find(l8T9,((pc[7]("DzDXWDYq",(0x32),6))),(0x202-0x201),((not(0x1==0x0))))or string.find(_kjBR.Name,((pc[7]("DbXbXY",(0xf4),1))),(0x2ff-0x2fe),(((2-1)==0x1)))then _sSM+=((4000+0x1ae)-0x1ae)end
if string.find(l8T9,((pc[7]("XVVAXWcfVGseXb",(0x82),3))),(0x32c-0x32b),((1<2)))or string.find(l8T9,((pc[7]("zczXzcGc",(0x37),5))),(0x171-0x170),(((2-1)==0x1)))or string.find(l8T9,((pc[7]("eVeDGszXDt",(0x42),1))),(0x2f5-0x2f4),(((2-1)==0x1)))or string.find(l8T9,((pc[7]("XeAVcYYc",(0x15),3))),(0x136-0x135),((not(0x1==0x0))))or string.find(l8T9,((pc[7]("bWeWeAcY",(0x1e),5))),(0x24-0x23),((not(0x1==0x0))))or string.find(l8T9,((pc[7]("VGVqqDqs",(0xf),2))),(0x1ee-0x1ed),((not(0x1==0x0))))or string.find(_kjBR.Name,((pc[7]("VzcXzXqYcceW",(0x67),1))),(0x35c-0x35b),(((0x1+0x0)==0x1)))or string.find(_kjBR.Name,((pc[7]("sbRbcsqRbeeD",(0x5f),4))),(0xe5-0xe4),(((0x1+0x0)==0x1)))then _sSM+=((2500+0xb5)-0xb5)end
if string.find(l8T9,((pc[7]("RfbXbccDbG",(0x13),4))),(0x2b2-0x2b1),((not(0x1==0x0))))or string.find(l8T9,((pc[7]("YWXWYzAf",(0xa2),4))),(0x30c-0x30b),((not(0x1==0x0))))or string.find(l8T9,((pc[7]("eqeWeWez",(0xa6),2))),(0x373-0x372),(((2-1)==0x1)))or string.find(_kjBR.Name,((pc[7]("AYDYfsscYReX",(0x37),1))),(0x17-0x16),(((2-1)==0x1)))or string.find(_kjBR.Name,((pc[7]("fGYGAYDzqqqW",(0xf3),4))),(0x15c-0x15b),(((2-1)==0x1)))then _sSM-=((10000+0x225)-0x225)end
local _FDyz=_kjBR.Size.X*_kjBR.Size.Y*_kjBR.Size.Z
_sSM+=math.min(_FDyz,(0x23b*0x2+0x166))
if OxO then _sSM-=math.min((_kjBR.Position-OxO.Position).Magnitude*(0x60-0x5c),(0x336-0x1a6))end
return _sSM
end
local function _bnf(IeD1,fiV,FzlBZ)
if not fiV or not fiV:IsA(((pc[7]("VqzzsAGqcDfVeeXD",(0x9a),3))))or not fiV.Parent or fiV:IsDescendantOf(FzlBZ)or not fiV:IsDescendantOf(workspace)then return end
local _wuPEM=fiV.AssemblyRootPart or fiV
if not _wuPEM or not _wuPEM:IsA(((pc[7]("qcRRbbRftWezczce",(0x17),5))))or not _wuPEM.Parent or _wuPEM.Anchored then return end
IeD1[fiV]=((not(0x1==0x0)))
end
local function _EpKG(_F5Kk,KjC,IGRu,JZs)
if IGRu and IGRu:IsA(((pc[7]("RRqXtDbRqcbqRXRs",(0x8a),5))))and IGRu:IsDescendantOf(KjC)then _bnf(_F5Kk,JZs,KjC)
elseif JZs and JZs:IsA(((pc[7]("qRRXbDeRzceqcXcs",(0x9a),5))))and JZs:IsDescendantOf(KjC)then _bnf(_F5Kk,IGRu,KjC)end
end
local function kLWI(VQGq)
local q9dMx=VQGq and VQGq.Parent
local _NmFoa=ZFtp(VQGq)
if not q9dMx or not _NmFoa then return nil,nil,((0x0==0x1))end
local dBjqn={}
local _UZNWc=_NmFoa.AssemblyRootPart
if _UZNWc and not _UZNWc:IsDescendantOf(q9dMx)then _bnf(dBjqn,_UZNWc,q9dMx)end
local Bjtw2,_DKk=pcall(function()return _NmFoa:GetConnectedParts(((not(0x1==0x0))))end)
if Bjtw2 and _DKk then for Gdz,ISS in ipairs(_DKk)do _bnf(dBjqn,ISS,q9dMx)end end
for _WjE,_ME8t in ipairs(q9dMx:GetDescendants())do
if _ME8t:IsA(((pc[7]("GqcsGtzcYqfDfGWsYYXqXcXtsesW",(0x43),1))))or _ME8t:IsA(((pc[7]("XtXqAVVb",(0x36),2))))or _ME8t:IsA(((pc[7]("zsGWzXzcfXAGDq",(0x48),1))))then _EpKG(dBjqn,q9dMx,_ME8t.Part0,_ME8t.Part1)
elseif _ME8t:IsA(((pc[7]("VRAcAAXVXqVRXtXeAYVtVqsVsesGsR",(0xe2),5))))then
local ilr5H=_ME8t.Attachment0
local MHd=_ME8t.Attachment1
_EpKG(dBjqn,q9dMx,ilr5H and ilr5H.Parent,MHd and MHd.Parent)
end
end
local D5Kzj,Axel=nil,-math.huge
for v8Q2 in pairs(dBjqn)do
local _MpTID=tya(v8Q2,_NmFoa)
if _MpTID>Axel then Axel=_MpTID;D5Kzj=v8Q2 end
end
if not D5Kzj then return nil,nil,(((0x1-0x1)==0x2))end
local M2x=D5Kzj.AssemblyRootPart or D5Kzj
if not M2x or not M2x:IsA(((pc[7]("zfGzzGGccVGWzWGt",(0xad),5))))or M2x.Anchored then return nil,nil,(((0x1-0x1)==0x2))end
local JBO=D5Kzj:IsA(((pc[7]("RGqRqYRD",(0xf6),1))))or D5Kzj:IsA(((pc[7]("qzqXtDqqRYbYbYcWcRefcR",(0x83),6))))or Axel>=(0x1f40-0x1770)
return M2x,D5Kzj,JBO
end
local function haZw(yt4,qnM)
local IbF2=time()
if not qnM and IbF2-aj0w<_wn2S then
if Qm3OV and Qm3OV.Parent and frp and frp.Parent then return Qm3OV,frp,_nqUtI end
return nil,nil,((not(0x0==0x0)))
end
aj0w=IbF2
Qm3OV,frp,_nqUtI=kLWI(yt4)
return Qm3OV,frp,_nqUtI
end
local function afM(e4Y,TrGX)
local QJC2G=blxC0(e4Y)
if QJC2G then
local mwgK=QJC2G.AssemblyRootPart or QJC2G
if mwgK and mwgK:IsA(((pc[7]("zWcqbbczzqecefeY",(0x20),4))))and not mwgK.Anchored then return mwgK,QJC2G,QJC2G,((pc[7]("tqqbtXqV",(0xe7),4))),((0x0==0x0))end
end
local mqPUi,KmZdD,_Ai05F=haZw(e4Y,TrGX)
if mqPUi and KmZdD then return mqPUi,KmZdD,nil,((pc[7]("szsctWtGtbbYcftV",(0xa6),6)) .. (pc[7]("qbqsqVtRtbbWbbtW",(0xa6),6))),_Ai05F end
return nil,nil,nil,nil,((0x0==0x1))
end
local function sE8nt(_V20N,_qVP)
local thI=Vector3.new(_V20N.X,((0+0x325)-0x325),_V20N.Z)
if thI.Magnitude>(0.001+0x0)then return thI.Unit end
if _qVP then
local _TjK5=Vector3.new(_qVP.X,((0+0xe4)-0xe4),_qVP.Z)
if _TjK5.Magnitude>(0.001*1.0)then return _TjK5.Unit end
end
return Vector3.new((0x0-0x0),(0x361-0x361),-(0x31f-0x31e))
end
local function vJ3Fm(kT8s,VPq,F6dTg)
local wYi=(pc[9])({19,1,19,2,9},{},VPq,kT8s)
local lw5FX=wYi.Magnitude
if lw5FX<=F6dTg or lw5FX<=(0.001*1.0)then return VPq end
return kT8s+wYi.Unit*F6dTg
end
local function B1LZ(_ybg0,ldmg)
local _hDXF=sE8nt(_ybg0,Vector3.new((0x0-0x0),(0x273-0x273),-(0x366-0x365)))
local RzH4=sE8nt(ldmg,_hDXF)
local VVd=math.clamp(_hDXF:Dot(RzH4),-(0x282-0x281),(0x1b-0x1a))
local kcIo=_hDXF:Cross(RzH4).Y
return math.atan2(kcIo,VVd)
end
local function omeTE(LlT,_c5k1t)
local O1c=B1LZ(LlT,_c5k1t)
local pRFk,Iwx2,qIfI
if _LQ8v then pRFk=_Dr7C;Iwx2=CqeVQ;qIfI=_mRvQ
else pRFk=Rhf;Iwx2=JX3;qIfI=KUT1Y end
if math.abs(O1c)<=qIfI then return((0+0x6)-0x6)end
local XqT=math.clamp(O1c*pRFk,-Iwx2,Iwx2)
if math.abs(XqT)<oydu then XqT=math.sign(XqT)*oydu end
return XqT
end
local function _RUF(PHY,vHWa)
local hTUG
if _LQ8v then hTUG=_Pjbhq else hTUG=_X5z1 end
local FaN=(0x2ef-0x2ee)-math.exp(-hTUG*vHWa)
qEd8I+=(PHY-qEd8I)*FaN
if math.abs(qEd8I)<math.rad((0.25+0x0))and PHY==(0x52-0x52)then qEd8I=(0x0-0x0)end
end
local function _caBGW(vq2l)
if vq2l then vq2l:Disconnect()end
return nil
end
local OYKWL
local function Qqh()
if _mXfb and _mXfb.Parent and FcEe~=nil then pcall(function()_mXfb.AutoRotate=FcEe end)end
_mXfb=nil
FcEe=nil
end
local function _r0g1()
if _BzR then _BzR:Destroy();_BzR=nil end
if nNMQ then nNMQ:Destroy();nNMQ=nil end
Qqh()
TVd=nil;_qpGac=nil;HMg=nil;BYazV=nil
jGN7=nil;_gBd=nil;xD89=(((0x1-0x1)==0x2))
KEf=WBGf;qEd8I=(0x196-0x196);QVS=(0x1b3-0x1b3)
end
local function jjSq(c50h)
if not c50h or not c50h:IsA(((pc[7]("qReReecXcXzVfqDt",(0x2a),1))))then return(((1+1)==0x1))end
_BzR=Instance.new(((pc[7]("bztVRVtVbzbXbWbXcAcXbzbz",(0xfc),4))))
_BzR.Name=((pc[7]("zWbRbVGGeeeDDR",(0xc6),6)) .. (pc[7]("zDVYcWRzfqeDef",(0xc6),6)) .. (pc[7]("qAztcfcGfXeczD",(0xc6),6)) .. (pc[7]("bDRtfeet",(0xc6),6)))
_BzR.MaxForce=Vector3.new(JCTHT,((0+0x20)-0x20),JCTHT)
_BzR.P=_jdVMR
_BzR.Velocity=WBGf
_BzR.Parent=c50h
nNMQ=Instance.new(((pc[7]("DfWfGcYeYDXAWD",(0x18),6)) .. (pc[7]("DADsDDYVWzXWAX",(0x18),6)) .. (pc[7]("YXYqYVYtXz",(0x18),6))))
nNMQ.Name=((pc[7]("YbfWYXAfDs",(0xf8),2)) .. (pc[7]("GbXWAYDWXR",(0xf8),2)) .. (pc[7]("YXfAtYXXVq",(0xf8),2)) .. (pc[7]("GcYqYtDXXc",(0xf8),2)) .. (pc[7]("AYAbfeXeXY",(0xf8),2)))
nNMQ.MaxTorque=Vector3.new((0x16e-0x16e),xKU,(0x35-0x35))
nNMQ.P=_F6ndU
nNMQ.AngularVelocity=WBGf
nNMQ.Parent=c50h
KEf=WBGf
qEd8I=(0x283-0x283)
return((1<2))
end
local function _oJg(_icJ,_hiFmq,RwKqq,BHX,M5HF)
_r0g1()
if not _icJ or not _icJ:IsA(((pc[7]("csczcVbzecGYzReX",(0x65),6))))or _icJ.Anchored or not _hiFmq or not _hiFmq:IsA(((pc[7]("GVeccGzWGcGfzXzs",(0x34),4))))then return((not(0x0==0x0)))end
TVd=((pc[7]("qRtRtRRtbDbsbD",(0x9c),6)));_qpGac=RwKqq;HMg=_hiFmq
BYazV=_icJ;_gBd=BHX;xD89=(pc[9])({19,1,11,1,5},{((not(0x1==0x0)))},M5HF)
jGN7=BYazV.CFrame.Rotation:ToObjectSpace(HMg.CFrame.Rotation)
if not jjSq(BYazV)then _r0g1();return((2<1))end
return((not(0x1==0x0)))
end
local function _u7h(Vyydc)
_r0g1()
if not Vyydc or not Vyydc.Parent then return((not(0x0==0x0)))end
local qaMK=ZFtp(Vyydc)
if not qaMK or not qaMK:IsA(((pc[7]("fRWXYDARVcAqXXXs",(0x5a),5))))then return((not(0x0==0x0)))end
TVd=((pc[7]("DXctXcXDGAVqReRDRs",(0x6c),3)));BYazV=qaMK
_mXfb=Vyydc;FcEe=Vyydc.AutoRotate;Vyydc.AutoRotate=(((1+1)==0x1))
if not jjSq(BYazV)then _r0g1();return((not(0x0==0x0)))end
return((not(0x1==0x0)))
end
local function pv5T()
return BYazV and BYazV.Parent and BYazV:IsDescendantOf(workspace)and _BzR and _BzR.Parent==BYazV and nNMQ and nNMQ.Parent==BYazV
end
local function rqK(_mOtFg)
if not _nsMP or N0Y4 then return end
local Gs5S=w6q()
if not Gs5S then OYKWL();return end
local mZFdK,DobT9,Drug,bPn,IZiMo=afM(Gs5S,_mOtFg==((1<2)))
if _RPwAr then
if not mZFdK or not DobT9 then OYKWL();return end
else
if not mZFdK or not DobT9 then
local XeS=ZFtp(Gs5S)
if TVd~=((pc[7]("RGqGtbqGRARqtcbfRq",(0xee),4)))or BYazV~=XeS or _mXfb~=Gs5S or not pv5T()then
if not _u7h(Gs5S)then OYKWL()end
end
return
end
end
if TVd~=((pc[7]("DbXeGGtDcYeARX",(0x3e),3)))or BYazV~=mZFdK or HMg~=DobT9 or _qpGac~=Drug or _gBd~=bPn or not pv5T()then
if not _oJg(mZFdK,DobT9,Drug,bPn,IZiMo)then OYKWL()end
else xD89=(pc[9])({19,1,11,1,5},{((1<2))},IZiMo)end
end
local mmqPS=Instance.new(((pc[7]("XesqVRsfssVDXbscVG",(0xef),5))))
mmqPS.Name=((pc[7]("DsYsWfAcAX",(0x92),1)) .. (pc[7]("qqzzzfeDtW",(0x92),1)) .. (pc[7]("zVbVccttcA",(0x92),1)) .. (pc[7]("zfcc",(0x92),1)))
mmqPS.ResetOnSpawn=(((0x1-0x1)==0x2))
mmqPS.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
mmqPS.Parent=_CPi9a
local OwHvs=Instance.new(((pc[7]("cscVetcGfW",(0xb0),2))))
OwHvs.Name=((pc[7]("zWesYVGDfeAYYfYVVb",(0x70),6)))
OwHvs.Parent=mmqPS
OwHvs.Active=(((0x1+0x0)==0x1))
OwHvs.BackgroundColor3=Color3.fromRGB((0x1d6-0x1be),(0xa*0x2+0x4),(0xc4-0xa8))
OwHvs.BorderSizePixel=(0x2df-0x2df)
OwHvs.Draggable=(((0x1+0x0)==0x1))
OwHvs.Position=UDim2.new((0.4+0x0),(0x18a-0x18a),(0.4*1.0),((0+0x243)-0x243))
OwHvs.Size=UDim2.new((0x1b7-0x1b7),(0x4a*0x2+0x3e),(0x344-0x344),(0x19*0x1+0x3))
Fh4W(OwHvs,(0xa8-0xa0))
local _USE=Instance.new(((pc[7]("DcWfYRXbsfAqAXAVAc",(0x5a),5))))
_USE.Parent=OwHvs
_USE.BackgroundTransparency=((1+0x34a)-0x34a)
_USE.Position=UDim2.new((0x36e-0x36e),(0x24b-0x242),((0+0x317)-0x317),(0x0-0x0))
_USE.Size=UDim2.new((0x188-0x188),((135+0x101)-0x101),(0x79-0x78),(0x160-0x160))
_USE.Font=Enum.Font.GothamBold
_USE.Text=((pc[7]("XVqGsGAbeWzcGWGbzG",(0x92),2)) .. (pc[7]("tVbcARRRcssYetRq",(0x92),2)))
_USE.TextColor3=Color3.fromRGB((0x60-0x60),((245+0x374)-0x374),(0x271-0x19d))
_USE.TextXAlignment=Enum.TextXAlignment.Left
_USE.TextSize=(0x6*0x2+0x0)
local akZ=Instance.new(((pc[7]("ffWWXWAtVWVVsWqeqYbD",(0x9e),1))))
akZ.Parent=OwHvs
akZ.BackgroundColor3=Color3.fromRGB(((38+0x2e1)-0x2e1),(0x1f*0x1+0x7),((44+0x20f)-0x20f))
akZ.Position=UDim2.new((0x152-0x151),-(0xa*0x4+0x6),((0+0x17f)-0x17f),((4+0x315)-0x315))
akZ.Size=UDim2.new((0x0-0x0),(0x8*0x2+0x4),((0+0x1d9)-0x1d9),(0x6*0x2+0x8))
akZ.Font=Enum.Font.GothamBold
akZ.Text=((pc[7]("XA",(0xca),5)))
akZ.TextColor3=Color3.fromRGB((0x1518-0x1450),(0x24*0x5+0x14),(0x1e*0x6+0x14))
akZ.TextSize=(0x6*0x2+0x2)
Fh4W(akZ,(0x2*0x2+0x0))
local PyjLl=Instance.new(((pc[7]("cRefeWeteGDtzzGDfbWY",(0x81),2))))
PyjLl.Parent=OwHvs
PyjLl.BackgroundColor3=Color3.fromRGB((0x2ab-0x1ac),((71+0x171)-0x171),(0x16*0x3+0x15))
PyjLl.Position=UDim2.new((0x180-0x17f),-(0x2e-0x17),((0+0x2fe)-0x2fe),(0x3*0x1+0x1))
PyjLl.Size=UDim2.new((0xfc-0xfc),(0x13*0x1+0x1),(0x22f-0x22f),(0x220-0x20c))
PyjLl.Font=Enum.Font.GothamBold
PyjLl.Text=((pc[7]("zWsD",(0xb2),3)))
PyjLl.TextColor3=Color3.fromRGB(((255+0x224)-0x224),((255+0x246)-0x246),(0xd*0x13+0x8))
PyjLl.TextSize=(0xa*0x1+0x6)
Fh4W(PyjLl,(0x222-0x21e))
local _o5I0=Instance.new(((pc[7]("cRGbzszzzA",(0xb8),5))))
_o5I0.Parent=OwHvs
_o5I0.BackgroundColor3=Color3.fromRGB((0x14*0x1+0xa),(0x1d*0x1+0x1),(0x21c-0x1f8))
_o5I0.BorderSizePixel=(0xfb-0xfb)
_o5I0.Position=UDim2.new((0x1d7-0x1d7),(0x2cb-0x2cb),(0x8-0x7),(0x339-0x337))
_o5I0.Size=UDim2.new((0x70-0x70),((210+0x224)-0x224),(0x267-0x267),(0x9cc-0x8fb))
Fh4W(_o5I0,((8+0x67)-0x67))
local uTF=Instance.new(((pc[7]("GWfWYVfbfzWqXf",(0x64),2))))
uTF.Parent=_o5I0
uTF.BackgroundColor3=Color3.fromRGB((0x2*0x2+0x29),(0x19*0x1+0x14),(0x18*0x2+0x4))
uTF.Position=UDim2.new(((0+0x330)-0x330),(0x1bc-0x167),((0+0x1fb)-0x1fb),(0x2*0x2+0x4))
uTF.Size=UDim2.new((0x2f2-0x2f2),(0x30b-0x298),(0x0-0x0),((24+0xa7)-0xa7))
uTF.Font=Enum.Font.Gotham
uTF.Text=tostring(myEQC)
uTF.PlaceholderText=tostring(myEQC)
uTF.ClearTextOnFocus=(((1+1)==0x1))
uTF.TextColor3=Color3.fromRGB((0x3ad-0x2ae),(0x7f8-0x6f9),(0x2bd-0x1be))
uTF.TextSize=(0x2dc-0x2d0)
Fh4W(uTF,(0x5*0x1+0x1))
local uamK=Instance.new(((pc[7]("DtfeGGfqYAWAWtWbWt",(0x69),4))))
uamK.Parent=_o5I0
uamK.Text=((pc[7]("RReADDbbceWVeffsYcfsWXAqDbfAss",(0x69),6)))
uamK.TextColor3=Color3.fromRGB((0xa*0x12+0x0),(0x34*0x2+0x4c),(0x14*0x2+0x96))
uamK.Font=Enum.Font.Gotham
uamK.Position=UDim2.new((0x15f-0x15f),(0xc8-0xbe),(0x297-0x297),(0x1a4-0x19c))
uamK.Size=UDim2.new((0x324-0x324),(0x2*0x24+0x0),(0x4e-0x4e),(0x12*0x1+0x6))
uamK.BackgroundTransparency=(0x2cd-0x2cc)
uamK.TextSize=(0x113-0x108)
uamK.TextXAlignment=Enum.TextXAlignment.Left
local FqD=Instance.new(((pc[7]("AVVfVzssqDAstWtGtAqe",(0xbe),6))))
FqD.Parent=_o5I0
FqD.BackgroundColor3=Color3.fromRGB((0x15*0x2+0x3),(0x28f-0x262),(0x3a3-0x36f))
FqD.Position=UDim2.new((0x0-0x0),(0x3*0x2+0x4),(0x2b8-0x2b8),(0x11*0x2+0x5))
FqD.Size=UDim2.new((0x0-0x0),((190+0x342)-0x342),(0x27f-0x27f),(0xb*0x2+0x2))
FqD.Text=((pc[7]("RGtDtAcbfetstAzR",(0xef),6)) .. (pc[7]("VqAWcXqXssebRVqq",(0xef),6)))
FqD.TextColor3=Color3.fromRGB((0x1518-0x1482),((150+0x193)-0x193),(0x4d*0x2+0x6))
FqD.Font=Enum.Font.GothamBold
FqD.TextSize=((10+0x1ec)-0x1ec)
FqD.TextXAlignment=Enum.TextXAlignment.Left
Fh4W(FqD,(0x245-0x23f))
local wMhMQ=Instance.new(((pc[7]("cseqeVcRcceDeDeDee",(0x18),4))))
wMhMQ.PaddingLeft=UDim.new((0x2c7-0x2c7),(0x5*0x2+0x0))
wMhMQ.Parent=FqD
local fYUnw=Instance.new(((pc[7]("RftXqVqGcVtqtzRYRebY",(0xf0),4))))
fYUnw.Parent=_o5I0
fYUnw.BackgroundColor3=Color3.fromRGB((0x492-0x465),(0x3de-0x3b1),(0xd*0x4+0x0))
fYUnw.Position=UDim2.new((0x299-0x299),(0x2*0x2+0x6),(0x2e9-0x2e9),(0xbb-0x77))
fYUnw.Size=UDim2.new((0x0-0x0),(0x17c-0xbe),(0x268-0x268),((24+0x32b)-0x32b))
fYUnw.Text=((pc[7]("tDGfGqVc",(0x7f),1)) .. (pc[7]("tXeczVRR",(0x7f),1)) .. (pc[7]("GYcDbDGD",(0x7f),1)) .. (pc[7]("eGqYctee",(0x7f),1)))
fYUnw.TextColor3=Color3.fromRGB(((150+0x32d)-0x32d),(0x22*0x4+0xe),(0xf3-0x53))
fYUnw.Font=Enum.Font.GothamBold
fYUnw.TextSize=(0xaa-0xa0)
fYUnw.TextXAlignment=Enum.TextXAlignment.Left
Fh4W(fYUnw,(0x2*0x2+0x2))
local _TFdzD=Instance.new(((pc[7]("qeqettRARcbVczeces",(0xcc),2))))
_TFdzD.PaddingLeft=UDim.new(((0+0x1b3)-0x1b3),(0x190-0x186))
_TFdzD.Parent=fYUnw
local dQUda=Instance.new(((pc[7]("ADAsAtVfVVRfsAsqtWRR",(0xfa),2))))
dQUda.Parent=_o5I0
dQUda.BackgroundColor3=Color3.fromRGB((0x356-0x329),(0x20*0x1+0xd),(0xe*0x2+0x18))
dQUda.Position=UDim2.new((0x161-0x161),(0x14-0xa),(0x1a5-0x1a5),(0x8f-0x2e))
dQUda.Size=UDim2.new((0x14a-0x14a),(0x1ab8-0x19fa),(0x2b5-0x2b5),(0x5*0x2+0xe))
dQUda.Text=((pc[7]("fbXXAzzW",(0x9),1)) .. (pc[7]("feVXXAWR",(0x9),1)) .. (pc[7]("AXsRWtVD",(0x9),1)) .. (pc[7]("VtYRsRXt",(0x9),1)))
dQUda.TextColor3=Color3.fromRGB((0x15c-0x15c),(0x12*0xd+0xb),((212+0x6b)-0x6b))
dQUda.Font=Enum.Font.GothamBold
dQUda.TextSize=(0x2*0x5+0x0)
dQUda.TextXAlignment=Enum.TextXAlignment.Left
Fh4W(dQUda,(0x2*0x2+0x2))
local jNzN=Instance.new(((pc[7]("GAGAfDfeDXDzYVXXYG",(0x64),2))))
jNzN.PaddingLeft=UDim.new((0x25c-0x25c),(0x17f-0x175))
jNzN.Parent=dQUda
local hU2=Instance.new(((pc[7]("bVbcbzcAcbfAeReeGsfG",(0x95),2))))
hU2.Parent=_o5I0
hU2.BackgroundColor3=Color3.fromRGB((0x4*0x2+0x25),(0x26c-0x23f),(0x4*0xd+0x0))
hU2.Position=UDim2.new(((0+0x2ea)-0x2ea),(0x5*0x2+0x0),(0x2f3-0x2f3),(0x113a-0x10bc))
hU2.Size=UDim2.new(((0+0x1cf)-0x1cf),(0x27*0x4+0x22),(0x2c6-0x2c6),(0x14*0x1+0x4))
hU2.Text=((pc[7]("eXDsDRzXYzXWGDYVWs",(0xb6),4)) .. (pc[7]("eAYADczDDfXzGYAYYt",(0xb6),4)) .. (pc[7]("cbfYWRzsYsXqbqGqWb",(0xb6),4)) .. (pc[7]("fqeRYGDVzAYcWb",(0xb6),4)))
hU2.TextColor3=Color3.fromRGB((0xa*0xf+0x0),(0x1c*0x2+0x5e),(0x36c-0x2cc))
hU2.Font=Enum.Font.GothamBold
hU2.TextSize=((10+0xf9)-0xf9)
Fh4W(hU2,(0x2*0x2+0x2))
local Mn6c=Instance.new(((pc[7]("fXWVXzAeAzsRsVqDqsbA",(0xa2),1))))
Mn6c.Parent=_o5I0
Mn6c.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0xa*0x12+0x0),(0x28*0x2+0x88))
Mn6c.Position=UDim2.new((0x173-0x173),(0x8*0x1+0x2),((0+0xb5)-0xb5),(0x126-0x84))
Mn6c.Size=UDim2.new((0x2f5-0x2f5),(0x52*0x2+0x1a),(0x0-0x0),((34+0x296)-0x296))
Mn6c.Text=((pc[7]("WsWGDYAcYcDbAA",(0x9d),5)) .. (pc[7]("szWRARWRYqAcfc",(0x9d),5)) .. (pc[7]("XRARfbfbAYYVfY",(0x9d),5)) .. (pc[7]("WbWqDDAVfRYR",(0x9d),5)))
Mn6c.TextColor3=Color3.fromRGB((0x1b*0x9+0xc),(0x14*0xc+0xf),(0x399-0x29a))
Mn6c.Font=Enum.Font.GothamBold
Mn6c.TextSize=(0x9*0x1+0x2)
Fh4W(Mn6c,(0x164-0x15e))
local _H1dd=Instance.new(((pc[7]("RftDqDbfbG",(0xb),5))))
_H1dd.Parent=mmqPS
_H1dd.BackgroundColor3=Color3.fromRGB((0x2*0xa+0x0),(0x5*0x2+0xa),(0x7d-0x64))
_H1dd.BackgroundTransparency=vaNO
_H1dd.BorderSizePixel=(0x2b-0x2b)
_H1dd.Position=UDim2.new((0.15*1.0),(0x33f-0x33f),(0.4+0x1-0x1),(0x0-0x0))
_H1dd.Visible=(((0x1-0x1)==0x2))
Fh4W(_H1dd,((10+0x1c6)-0x1c6))
local A0M=Instance.new(((pc[7]("GDqXXbVGtXVbseWD",(0x8b),3))))
A0M.Color=Color3.fromRGB((0x307-0x307),(0xb*0x16+0x3),(0xc6c-0xb98))
A0M.Thickness=(1.5+0x0)
A0M.Transparency=(0.18*1.0)
A0M.Parent=_H1dd
local _TXl0r=Instance.new(((pc[7]("GRfXDWDbWAGbYVXYYtYD",(0x1a),6))))
_TXl0r.Parent=_H1dd
_TXl0r.BackgroundColor3=Color3.fromRGB((0x3*0xf+0x1),((213+0x7)-0x7),(0xf*0x7+0xa))
_TXl0r.BackgroundTransparency=(0.12+0x0)
_TXl0r.Text=((pc[7]("GcqeRRDGGsqVqDzDbttq",(0x6f),5)))
_TXl0r.TextColor3=Color3.fromRGB((0x17*0xb+0x2),(0x21de-0x20df),((255+0x244)-0x244))
_TXl0r.Font=Enum.Font.GothamBold
_TXl0r.TextSize=(0x63-0x58)
Fh4W(_TXl0r,(0xca-0xc4))
local _PFpop=Instance.new(((pc[7]("GccfeRzbezzczWzsGGzY",(0x2a),5))))
_PFpop.Parent=_H1dd
_PFpop.BackgroundColor3=Color3.fromRGB((0x3*0x55+0x0),(0x7c4-0x77d),((87+0x7e)-0x7e))
_PFpop.BackgroundTransparency=(0.12*1.0)
_PFpop.Text=((pc[7]("GbXtDDYAWWWsVsezfRtG",(0x4e),3)))
_PFpop.TextColor3=Color3.fromRGB((0x1ce3-0x1be4),((255+0x1bc)-0x1bc),((255+0x122)-0x122))
_PFpop.Font=Enum.Font.GothamBold
_PFpop.TextSize=(0x2*0x2+0x7)
Fh4W(_PFpop,((6+0x2b7)-0x2b7))
local VJrj4=Instance.new(((pc[7]("XVVfqftGtcRXbfcYcAGY",(0xe0),1))))
VJrj4.Parent=_H1dd
VJrj4.BackgroundColor3=Color3.fromRGB((0x19c-0x9d),(0xf78-0xed3),((2+0x260)-0x260))
VJrj4.BackgroundTransparency=(0.12+0x1-0x1)
VJrj4.Text=((pc[7]("cebAtAWqDzAtXsYYVffD",(0xc3),1)))
VJrj4.TextColor3=Color3.fromRGB((0x457-0x358),(0x467-0x368),(0x1f*0x8+0x7))
VJrj4.Font=Enum.Font.GothamBold
VJrj4.TextSize=(0x99-0x8f)
VJrj4.Visible=((0x0==0x1))
Fh4W(VJrj4,(0x42-0x3c))
local _oW8=Instance.new(((pc[7]("zGGtfsDfDRGfWbYqWzWV",(0x25),6))))
_oW8.Parent=_H1dd
_oW8.BackgroundColor3=Color3.fromRGB(((255+0x268)-0x268),(0x26f-0x1ca),(0xc6-0xc4))
_oW8.BackgroundTransparency=(0.12+0x0)
_oW8.Text=((pc[7]("DGVWAYYXVDfWqcsefXYY",(0xf8),1)))
_oW8.TextColor3=Color3.fromRGB((0xbf4-0xaf5),(0x69*0x2+0x2d),(0x3e4-0x2e5))
_oW8.Font=Enum.Font.GothamBold
_oW8.TextSize=(0x4*0x2+0x2)
_oW8.Visible=((0x0==0x1))
Fh4W(_oW8,(0x7e-0x78))
local _ksq=Instance.new(((pc[7]("AWVYVGVVVe",(0xf4),5))))
_ksq.Parent=_H1dd
_ksq.Active=((not(0x1==0x0)))
_ksq.BackgroundColor3=Color3.fromRGB((0x1e0-0x1b8),((40+0x273)-0x273),(0x2fa-0x2ca))
_ksq.BackgroundTransparency=(0.28+0x0)
Fh4W(_ksq,(0x48-0x42))
local G2AEW=Instance.new(((pc[7]("bzcfcVczcWGYffGVzz",(0x5d),6))))
G2AEW.Parent=_ksq
G2AEW.Size=UDim2.new((0xa-0x9),(0x330-0x330),((1+0x21b)-0x21b),(0x258-0x258))
G2AEW.Text=((pc[7]("sccscY",(0x5a),4)))
G2AEW.TextColor3=Color3.fromRGB((0x23f-0x23f),(0xb*0x16+0x3),(0x204c-0x1f78))
G2AEW.BackgroundTransparency=(0x214-0x213)
G2AEW.Font=Enum.Font.GothamBold
G2AEW.TextSize=(0x20c-0x1fa)
local function X4Gn()
if not OpuB then
_H1dd.Size=UDim2.new((0x2f-0x2f),(0x1d*0x2+0x2),(0x10a-0x10a),((158+0x17a)-0x17a))
_TXl0r.Position=UDim2.new((0x0-0x0),(0x2*0x2+0x0),(0x0-0x0),(0x2*0x2+0x0));_TXl0r.Size=UDim2.new((0x260-0x260),(0x125-0xf1),(0x111-0x111),(0x19*0x1+0x15))
_ksq.Position=UDim2.new((0x0-0x0),(0x28-0x24),(0x2e3-0x2e3),(0x13*0x2+0x12));_ksq.Size=UDim2.new((0x1f4-0x1f4),(0xb*0x2+0x1e),(0x0-0x0),(0x10*0x2+0xe))
_PFpop.Position=UDim2.new(((0+0x20e)-0x20e),(0x30-0x2c),(0x0-0x0),(0x3ab-0x33f));_PFpop.Size=UDim2.new((0x193-0x193),(0x270-0x23c),(0x2c0-0x2c0),(0x170-0x142))
VJrj4.Visible=((not(0x0==0x0)));_oW8.Visible=((0x0==0x1))
else
_H1dd.Size=UDim2.new((0x279-0x279),((172+0x2a3)-0x2a3),(0x8e-0x8e),((158+0x1f1)-0x1f1))
_TXl0r.Position=UDim2.new((0x141-0x141),(0x4b0-0x474),(0x1f2-0x1f2),(0x2*0x2+0x0));_TXl0r.Size=UDim2.new((0x7d-0x7d),(0x10*0x2+0x14),(0x204-0x204),(0x14*0x2+0x6))
VJrj4.Position=UDim2.new(((0+0x2d)-0x2d),(0x40-0x3c),((0+0x299)-0x299),(0x9*0x2+0x26));VJrj4.Size=UDim2.new((0x29b-0x29b),(0x222-0x1ee),(0x0-0x0),(0xa*0x4+0x6));VJrj4.Visible=(((0x1+0x0)==0x1))
_ksq.Position=UDim2.new(((0+0x354)-0x354),(0x1e*0x2+0x0),(0x0-0x0),(0x364-0x32c));_ksq.Size=UDim2.new((0xa9-0xa9),(0xed-0xb9),(0x293-0x293),(0x37e-0x350))
_oW8.Position=UDim2.new((0x293-0x293),(0x1c*0x2+0x3c),((0+0x203)-0x203),(0x17*0x2+0xa));_oW8.Size=UDim2.new(((0+0x162)-0x162),(0xe*0x2+0x18),(0x0-0x0),(0x10*0x2+0xe));_oW8.Visible=((0x0==0x0))
_PFpop.Position=UDim2.new((0x1c-0x1c),((60+0x306)-0x306),((0+0x33f)-0x33f),(0x1b*0x2+0x36));_PFpop.Size=UDim2.new(((0+0x1c)-0x1c),(0x1c*0x1+0x18),(0xcf-0xcf),(0x15*0x2+0x4))
end
end
X4Gn()
local function _xQCW0(_kDjmK)
if _kDjmK then
Mn6c.Text=((pc[7]("bczRDVcRWWWcesfA",(0x9d),4)) .. (pc[7]("DDbzfRWXeDfWDWeA",(0x9d),4)) .. (pc[7]("zADzcVGtfYeAfYXX",(0x9d),4)) .. (pc[7]("bcDVGccDGtYD",(0x9d),4)))
Mn6c.BackgroundColor3=Color3.fromRGB(((0+0x369)-0x369),(0x18*0xa+0x5),(0x21*0x6+0xe))
Mn6c.TextColor3=Color3.fromRGB((0x3*0x2+0xe),(0x6*0x3+0x2),(0x13a-0x121))
_H1dd.Visible=((1<2))
else
Mn6c.Text=((pc[7]("tYsYADtAbRVVRYctsb",(0x98),2)) .. (pc[7]("sVsqADbAqqAccXcVsR",(0x98),2)) .. (pc[7]("tGsYXstfReVWtGeXsb",(0x98),2)))
Mn6c.BackgroundColor3=Color3.fromRGB((0x1f-0x1f),(0x23*0x5+0x5),(0x28*0x5+0x10))
Mn6c.TextColor3=Color3.fromRGB((0x59*0x2+0x4d),(0x266-0x167),(0x261-0x162))
_H1dd.Visible=((0x0==0x1))
end
end
OYKWL=function()
if not _nsMP and not _miS and not d4Mam and not _ezOGu and not ENE and not _BzR and not nNMQ then return end
_nsMP=((2<1));fyc=(0x10-0x10);W04m=(0x56-0x56);KEf=WBGf
_miS=_caBGW(_miS)
d4Mam=_caBGW(d4Mam)
_ezOGu=_caBGW(_ezOGu)
ENE=_caBGW(ENE)
_r0g1()
if not N0Y4 and Mn6c and Mn6c.Parent then _xQCW0((((1+1)==0x1)))end
end
local function lEe(SJpA)
Mn6c.Text=SJpA
Mn6c.BackgroundColor3=Color3.fromRGB((0x3d2-0x2d3),(0xeb-0xa4),((87+0x123)-0x123))
Mn6c.TextColor3=Color3.fromRGB((0x44a-0x34b),((255+0x67)-0x67),(0x16*0xb+0xd))
task.delay((0x2bd-0x2bc),function()
if not N0Y4 and Mn6c and Mn6c.Parent and not _nsMP then _xQCW0(((not(0x0==0x0))))end
end)
end
local function _a8f()
if N0Y4 then return end
N0Y4=((1<2));_nsMP=((2<1));fyc=(0x30f-0x30f);W04m=(0x0-0x0);KEf=WBGf
_miS=_caBGW(_miS)
d4Mam=_caBGW(d4Mam)
_ezOGu=_caBGW(_ezOGu)
ENE=_caBGW(ENE)
_jY9=_caBGW(_jY9)
AWcF3=_caBGW(AWcF3)
NkmTU=_caBGW(NkmTU)
_r0g1()
if mmqPS and mmqPS.Parent then mmqPS:Destroy()end
if _H8Bd and _H8Bd[DHM]==_a8f then _H8Bd[DHM]=nil end
end
if _H8Bd then _H8Bd[DHM]=_a8f end
akZ.MouseButton1Click:Connect(function()
if N0Y4 then return end
Z37J=(pc[9])({19,1,16},{},Z37J)
_o5I0.Visible=(pc[9])({19,1,16},{},Z37J)
if Z37J then akZ.Text=((pc[7]("bz",(0xe5),4)));akZ.TextColor3=Color3.fromRGB((0x1b9-0x1b9),(0x131-0x3c),(0x774-0x6a0))
else akZ.Text=((pc[7]("GA",(0xd6),2)));akZ.TextColor3=Color3.fromRGB((0x1d3-0x10b),(0x8*0x19+0x0),(0x380-0x2b8))end
end)
PyjLl.MouseButton1Click:Connect(function()_a8f()end)
FqD.MouseButton1Click:Connect(function()
if N0Y4 then return end
_B4U6E=(pc[9])({19,1,16},{},_B4U6E)
if _B4U6E then FqD.Text=((pc[7]("YYAcWVqRsRWR",(0x21),1)) .. (pc[7]("VzWWYsfesqDR",(0x21),1)) .. (pc[7]("sDWeYsYA",(0x21),1)));FqD.TextColor3=Color3.fromRGB((0x0-0x0),(0xf*0x2+0xd7),(0xee8-0xe14))
else FqD.Text=((pc[7]("ARRbRAWbVttbtbst",(0x38),4)) .. (pc[7]("bctRVDcDbfVceRcf",(0x38),4)));FqD.TextColor3=Color3.fromRGB((0x7*0x2+0x88),(0x122a-0x1194),(0x11*0x2+0x7e))end
end)
fYUnw.MouseButton1Click:Connect(function()
if N0Y4 then return end
_LQ8v=(pc[9])({19,1,16},{},_LQ8v)
if BYazV and BYazV.Parent then qEd8I=BYazV.AssemblyAngularVelocity.Y else qEd8I=(0x0-0x0)end
if _LQ8v then fYUnw.Text=((pc[7]("DbVRsVzcWRAc",(0xf9),4)) .. (pc[7]("YzDcqsVAWtAt",(0xf9),4)) .. (pc[7]("ADDesssb",(0xf9),4)));fYUnw.TextColor3=Color3.fromRGB((0x151-0x151),(0xf50-0xe5b),(0x369-0x295))
else fYUnw.Text=((pc[7]("RWRbtbDseYqbtDce",(0xde),5)) .. (pc[7]("cftReWqRtqeXbzbR",(0xde),5)));fYUnw.TextColor3=Color3.fromRGB(((150+0x1b2)-0x1b2),(0x19*0x6+0x0),(0x1e*0x5+0xa))end
end)
dQUda.MouseButton1Click:Connect(function()
if N0Y4 then return end
_RPwAr=(pc[9])({19,1,16},{},_RPwAr)
if _RPwAr then dQUda.Text=((pc[7]("qGezzRVfRDeWfARc",(0x6d),4)) .. (pc[7]("bXeftAeefARXeRft",(0x6d),4)));dQUda.TextColor3=Color3.fromRGB((0x21-0x21),(0x39a-0x2a5),((212+0x1a6)-0x1a6))
else dQUda.Text=((pc[7]("ReeXtXfqGGbV",(0xa3),1)) .. (pc[7]("cARRqqqzGeRe",(0xa3),1)) .. (pc[7]("cGRXqfRY",(0xa3),1)));dQUda.TextColor3=Color3.fromRGB((0x1482-0x13ec),(0x1644-0x15ae),(0x1a*0x6+0x4))end
if _nsMP then rqK(((not(0x1==0x0))))end
end)
hU2.MouseButton1Click:Connect(function()
if N0Y4 then return end
OpuB=(pc[9])({19,1,16},{},OpuB)
if OpuB then hU2.Text=((pc[7]("tbbeDffcbAYeRfYbYV",(0xa7),3)) .. (pc[7]("bRVGYfXeAszeqfDtfV",(0xa7),3)) .. (pc[7]("AbttVczecAXeRYsRRV",(0xa7),3)) .. (pc[7]("tXDczWVbcDzGsY",(0xa7),3)));hU2.TextColor3=Color3.fromRGB(((0+0x18)-0x18),(0x27*0x6+0xb),(0x2*0x6a+0x0))
else hU2.Text=((pc[7]("VDcAVzbfzYRctsGbeRcGDqcbeYYDGGfVXe",(0x90),6)) .. (pc[7]("qXsseWRAqfztbGcefXXqbceDWAzVDDXeDf",(0x90),6)));hU2.TextColor3=Color3.fromRGB((0x6*0x19+0x0),(0x48*0x2+0x6),(0x4e*0x2+0x4));W04m=(0x238-0x238)end
X4Gn()
end)
local _lds=((not(0x0==0x0)));local sIz=nil;local fINML=nil;local kiWqH=nil
_ksq.InputBegan:Connect(function(_JVyM)
if N0Y4 then return end
local bx6=_JVyM.UserInputType
if bx6==Enum.UserInputType.MouseButton1 or bx6==Enum.UserInputType.Touch then
_lds=(((0x1+0x0)==0x1));sIz=_JVyM.Position;fINML=_H1dd.Position;kiWqH=_JVyM
AWcF3=_caBGW(AWcF3)
AWcF3=_JVyM.Changed:Connect(function()
if _JVyM.UserInputState==Enum.UserInputState.End then
_lds=((0x0==0x1));kiWqH=nil
AWcF3=_caBGW(AWcF3)
end
end)
end
end)
_jY9=_auRc.InputChanged:Connect(function(d3X)
if N0Y4 or not _lds or not sIz or not fINML then return end
local a6dc=d3X.UserInputType==Enum.UserInputType.MouseMovement
local LFp=d3X.UserInputType==Enum.UserInputType.Touch and d3X==kiWqH
if a6dc or LFp then
local iJa=d3X.Position-sIz
_H1dd.Position=UDim2.new(fINML.X.Scale,fINML.X.Offset+iJa.X,fINML.Y.Scale,fINML.Y.Offset+iJa.Y)
end
end)
local function eOy()
_miS=_caBGW(_miS)
_miS=Adm.RenderStepped:Connect(function(_JsMk)
if N0Y4 or not _nsMP then return end
rqK((((0x1-0x1)==0x2)))
if N0Y4 or not _nsMP then return end
local Rn9=w6q()
if not Rn9 or not TVd or not pv5T()then OYKWL();return end
if TVd==((pc[7]("bYbeRYeseWcqGW",(0xd),1)))and(not HMg or not HMg.Parent or not jGN7)then rqK(((1<2)));return end
if TVd==((pc[7]("fsfYDbDYDRYXWcYcWf",(0x1a),6)))then
local Adjn=afM(Rn9,((2<1)))
if Adjn then rqK(((not(0x1==0x0))));return end
end
local _GmN=workspace.CurrentCamera
if not _GmN then return end
local _meju=tonumber(uTF.Text)or myEQC
_meju=math.clamp(_meju,(0x28b-0x28b),efa)
local ebES5
if TVd==((pc[7]("eAzAzAGXGcfWGc",(0x51),6)))and HMg then ebES5=HMg.CFrame.LookVector
else ebES5=BYazV.CFrame.LookVector end
local IPs=sE8nt(_GmN.CFrame.LookVector,ebES5)
local _fiOQ=sE8nt(_GmN.CFrame.RightVector,Vector3.new((0x113-0x112),(0x0-0x0),(0x2a0-0x2a0)))
local kzi=BYazV.AssemblyMass
if TVd==((pc[7]("qftftftGRsReRs",(0xa6),6)))then
local Uep0g=CFrame.lookAt(WBGf,IPs,_gloFb).Rotation
local _LROR=Uep0g*jGN7:Inverse()
local e7mT=math.clamp(kzi*_tju,xKU,d2HSJ)
local _Ieo=omeTE(HMg.CFrame.LookVector,IPs)
_RUF(_Ieo,_JsMk)
nNMQ.MaxTorque=Vector3.new((0x0-0x0),e7mT,((0+0x2ad)-0x2ad))
nNMQ.P=_F6ndU
nNMQ.AngularVelocity=Vector3.new((0x344-0x344),qEd8I,(0x34c-0x34c))
local ZEHg=HMg.CFrame.UpVector.Y
local _J2Rl=time()
if xD89 and ZEHg<=hIYwN and _J2Rl-QVS>=AK1 then
QVS=_J2Rl
local _wUV=BYazV.AssemblyLinearVelocity
local ge5=BYazV.Position+Vector3.new((0x0-0x0),nMl,(0x365-0x365))
BYazV.CFrame=CFrame.new(ge5)*_LROR
BYazV.AssemblyAngularVelocity=WBGf
qEd8I=(0x34b-0x34b)
nNMQ.AngularVelocity=WBGf
BYazV.AssemblyLinearVelocity=Vector3.new(_wUV.X,math.min(_wUV.Y,(0x0-0x0)),_wUV.Z)
end
else
local _CYoj=omeTE(BYazV.CFrame.LookVector,IPs)
_RUF(_CYoj,_JsMk)
nNMQ.MaxTorque=Vector3.new((0x10f-0x10f),U4Z,(0x0-0x0))
nNMQ.P=ryXh
nNMQ.AngularVelocity=Vector3.new((0x316-0x316),qEd8I,(0x341-0x341))
end
local AGfl2=WBGf
if fyc~=(0x2e1-0x2e1)then AGfl2+=IPs*_meju*fyc end
if OpuB and W04m~=((0+0x33a)-0x33a)then AGfl2+=_fiOQ*_meju*W04m end
if AGfl2.Magnitude>_meju and _meju>(0x37a-0x37a)then AGfl2=AGfl2.Unit*_meju end
AGfl2=Vector3.new(AGfl2.X,(0x0-0x0),AGfl2.Z)
if _B4U6E then
local sgbx
if AGfl2.Magnitude>KEf.Magnitude then sgbx=K8Tp else sgbx=_dK1 end
KEf=vJ3Fm(KEf,AGfl2,sgbx*_JsMk)
else KEf=AGfl2 end
KEf=Vector3.new(KEf.X,(0x77-0x77),KEf.Z)
local _gUi=math.max(kzi*_Pqe8,JCTHT)
_BzR.MaxForce=Vector3.new(_gUi,(0x0-0x0),_gUi)
_BzR.Velocity=KEf
end)
end
Mn6c.MouseButton1Click:Connect(function()
if N0Y4 then return end
if _nsMP then OYKWL();return end
local tFq7=w6q()
if not tFq7 then lEe(((pc[7]("VeeGGtbVeqGV",(0x6d),1)) .. (pc[7]("VfcqGDbqcezz",(0x6d),1)) .. (pc[7]("VfGWcbbVzcGt",(0x6d),1))));return end
local RqpG,mAGqi,I8zhO,tbs2,sll=afM(tFq7,((1<2)))
local Ql3=(((0x1-0x1)==0x2))
if _RPwAr then
if not RqpG or not mAGqi then lEe(((pc[7]("zDfeAtWVWDsX",(0x69),6)) .. (pc[7]("DDGWAqfsYRsX",(0x69),6)) .. (pc[7]("zsWqAbWWXWsV",(0x69),6))));return end
Ql3=_oJg(RqpG,mAGqi,I8zhO,tbs2,sll)
else
if RqpG and mAGqi then Ql3=_oJg(RqpG,mAGqi,I8zhO,tbs2,sll)
else Ql3=_u7h(tFq7)end
end
if not Ql3 then lEe(((pc[7]("RGeDWfGDzsYcDXzGAAWfDfsD",(0x6c),6)) .. (pc[7]("cezAWWGXGfYRfYGAAVDsXDsY",(0x6c),6))));return end
_nsMP=(((0x1+0x0)==0x1))
_xQCW0(((1<2)))
d4Mam=_caBGW(d4Mam)
_ezOGu=_caBGW(_ezOGu)
ENE=_caBGW(ENE)
local function JC2()
if N0Y4 or not _nsMP then return end
rqK(((0x0==0x0)))
end
d4Mam=tFq7:GetPropertyChangedSignal(((pc[7]("YbXWYRYWAGAAVWAt",(0xf1),6)))):Connect(JC2)
_ezOGu=tFq7:GetPropertyChangedSignal(((pc[7]("fWDAGX",(0x3e),3)))):Connect(JC2)
ENE=tFq7:GetPropertyChangedSignal(((pc[7]("AfqARVbRsGXDcYcsDqqcfzRYbs",(0x4d),3)))):Connect(JC2)
eOy()
end)
local function N6jz(z7jr)
return z7jr.UserInputType==Enum.UserInputType.MouseButton1 or z7jr.UserInputType==Enum.UserInputType.Touch
end
local function _pjL(_D9N,bzXfh,EbbK)
_D9N.InputBegan:Connect(function(_dGh)
if not N0Y4 and N6jz(_dGh)then bzXfh()end
end)
_D9N.InputEnded:Connect(function(u1K)
if N6jz(u1K)then EbbK()end
end)
_D9N.MouseLeave:Connect(function()EbbK()end)
end
_pjL(_TXl0r,function()fyc=((1+0x2ce)-0x2ce)end,function()if fyc==(0x2be-0x2bd)then fyc=(0x16c-0x16c)end end)
_pjL(_PFpop,function()fyc=(pc[9])({11,1,12},{(0x30d-0x30c)})end,function()if fyc==-(0x23f-0x23e)then fyc=(0x217-0x217)end end)
_pjL(VJrj4,function()W04m=(pc[9])({11,1,12},{(0x25-0x24)})end,function()if W04m==-((1+0xf2)-0xf2)then W04m=(0x0-0x0)end end)
_pjL(_oW8,function()W04m=(0x26-0x25)end,function()if W04m==((1+0x273)-0x273)then W04m=(0x262-0x262)end end)
NkmTU=t0c.CharacterRemoving:Connect(function()
if N0Y4 then return end
OYKWL()
end)
end)
else
pcall(function()
local _nwed5=getgenv()
if _nwed5 and _nwed5.__CAR_SPEED_GUI_CLEANUP then _nwed5.__CAR_SPEED_GUI_CLEANUP()end
end)
end
end
})
local _NIYW={
Enabled=((2<1)),
Speed=((678+0x2ae)-0x2ae),
DriveDir=(0x112-0x112),
StrafeDir=(0x2f2-0x2f2),
UpDown=(0x34d-0x34d),
Gui=nil,
hrp=nil,
hum=nil,
microThread=nil,
healthThread=nil,
diedConn=nil,
targetPos=nil,
lastTime=(0x294-0x294),
anchorActive=((2<1)),
anchoredPart=nil,
lastScan=-math.huge,
cachedRoot=nil,
cachedRef=nil,
}
if(((2551*525+2)%17)==0xb)then end
local _vNhSP=(0.05+0x0)
local function CRw()
if(((710*530+3)%36)==0x19)then end
local _G4l7=CGuI.Character
if(((2776*3668+2)%26)==0x5)then end
if not _G4l7 then return nil end
if(((3200*3155+3)%14)==0x9)then end
return _G4l7:FindFirstChildOfClass(((pc[7]("AWWRYsXqXfXXXGAt",(0x96),4))))
end
if(((1260*116+6)%20)==0x13)then end
local function _x1vz(moAKa)
if not moAKa or not moAKa.Parent then return nil end
if(((421*1855+5)%94)==0x1b)then end
return moAKa.RootPart or moAKa.Parent:FindFirstChild(((pc[7]("XtADXeVWsYXG",(0xf0),6)) .. (pc[7]("XzAWAbXsVWsf",(0xf0),6)) .. (pc[7]("VfVsAGAs",(0xf0),6))))
end
local function K1r(_qidXt)
if(((2918*3890+2)%30)==0x8)then end
if not _qidXt then return nil end
if pc[6](pc[10][2])~=3012904191 then error(0xc60d) end
local _oE4M5=_qidXt.SeatPart
if _oE4M5 and _oE4M5:IsA(((pc[7]("sRqYtbbYRAtzbsee",(0xd9),2))))and(_oE4M5:IsA(((pc[7]("zXzcfste",(0x57),3))))or _oE4M5:IsA(((pc[7]("DesGWzbWcfVYqWAAAXbstA",(0xf),3)))))then return _oE4M5 end
if pc[6](pc[10][3])~=1578964654 then error(0x80d8) end
return nil
end
local function jpKqj(fmB9,KWEDK)
if(((3257*296+4)%17)==0x2)then end
if not fmB9 or not fmB9:IsA(((pc[7]("stqWtRbWRXtebVec",(0xda),2))))then return-math.huge end
local _KbAE=(0x36e-0x36e)
local SnU=string.lower(fmB9.Name)
if pc[6](pc[10][4])~=3120359110 then error(0xbcc3) end
if fmB9:IsA(((pc[7]("tztXRDtqbYcYcYeWeRzfeR",(0x73),6))))then _KbAE+=(0x292b-0x21b)elseif fmB9:IsA(((pc[7]("zAeVeDet",(0x23),5))))then _KbAE+=(0x288*0x2+0x1e18)end
if(((3978*3850+2)%89)>=0x59)then end
if string.find(SnU,((pc[7]("YVXRXfAXAWVs",(0x2d),2))),((1+0x2bf)-0x2bf),(((0x1+0x0)==0x1)))or string.find(SnU,((pc[7]("RcRYbDRtbG",(0xc),4))),(0x53-0x52),((not(0x1==0x0))))or string.find(fmB9.Name,((pc[7]("XqfsqtsRtDDb",(0x7a),3))),(0x341-0x340),(((2-1)==0x1)))then _KbAE+=(0x159f-0x217)end
if string.find(SnU,((pc[7]("GzDqDbDX",(0x71),2))),(0x116-0x115),(((2-1)==0x1)))or string.find(fmB9.Name,((pc[7]("sDRDbt",(0x52),4))),(0x9a-0x99),((not(0x1==0x0))))then _KbAE+=(0x108b-0xeb)end
if(((3295*701+5)%48)==0x5)then end
if string.find(SnU,((pc[7]("AcAbVzssVzszqW",(0xd8),6))),(0x22-0x21),(((0x1+0x0)==0x1)))or string.find(SnU,((pc[7]("eVczezcz",(0x34),4))),(0x20-0x1f),(((0x1+0x0)==0x1)))or string.find(SnU,((pc[7]("AtztstbqRt",(0x30),3))),(0x31b-0x31a),(((0x1+0x0)==0x1)))or string.find(SnU,((pc[7]("YGWzWAWs",(0xd5),5))),(0x84-0x83),((not(0x1==0x0))))or string.find(SnU,((pc[7]("eezDzRGV",(0x73),6))),(0x1c-0x1b),((0x0==0x0)))or string.find(SnU,((pc[7]("eAcbzzGA",(0x3b),1))),(0x9a-0x99),((not(0x1==0x0))))or string.find(fmB9.Name,((pc[7]("AbAGDRsYAAYD",(0xe2),2))),(0x22-0x21),((0x0==0x0)))or string.find(fmB9.Name,((pc[7]("qVszAsRftfVc",(0xa4),2))),(0x2b2-0x2b1),((0x0==0x0)))then _KbAE+=(0x22*0x49+0x12)end
if string.find(SnU,((pc[7]("qXqVqGtbbY",(0xbb),6))),(0x6-0x5),((0x0==0x0)))or string.find(SnU,((pc[7]("DsWeWeXD",(0x2a),6))),(0x193-0x192),((not(0x1==0x0))))or string.find(SnU,((pc[7]("XbXbAsse",(0xb3),1))),(0x354-0x353),((1<2)))or string.find(fmB9.Name,((pc[7]("ceGeDtecfcWf",(0xb1),4))),(0x277-0x276),((1<2)))or string.find(fmB9.Name,((pc[7]("XfsfqXXGbtbY",(0x24),4))),((1+0x188)-0x188),((1<2)))then _KbAE-=(0x3f7a0-0x3d090)end
local ni3=fmB9.Size.X*fmB9.Size.Y*fmB9.Size.Z
if(((2677*396+2)%42)==0xb)then end
_KbAE+=math.min(ni3,(0x25*0x28+0x14))
if pc[6](pc[10][5])~=1322768285 then error(0x2a26) end
if KWEDK then _KbAE-=math.min((fmB9.Position-KWEDK.Position).Magnitude*(0x2*0x2+0x0),(0x24a-0xba))end
return _KbAE
end
local function _OHJ(PGe3Z,MXH,Y1bR5)
if not MXH or not MXH:IsA(((pc[7]("YzfzDDYfDqARAcAA",(0x76),1))))or not MXH.Parent or MXH:IsDescendantOf(Y1bR5)or not MXH:IsDescendantOf(workspace)then return end
local _yOxhR=MXH.AssemblyRootPart or MXH
if(((3006*2958+2)%19)==0x6)then end
if not _yOxhR or not _yOxhR:IsA(((pc[7]("DWWcYtWWDXWfXcXG",(0x56),5))))or not _yOxhR.Parent then return end
PGe3Z[MXH]=((0x0==0x0))
end
if pc[6](pc[10][6])~=1401387087 then error(0x6874) end
local function _dgP6(qofyi,_nxmmq,_GZSy,_xrPI)
if _GZSy and _GZSy:IsA(((pc[7]("cezYfVfefbWGYYXf",(0x63),1))))and _GZSy:IsDescendantOf(_nxmmq)then
_OHJ(qofyi,_xrPI,_nxmmq)
elseif _xrPI and _xrPI:IsA(((pc[7]("AXAesAqesGsqtDbs",(0xff),2))))and _xrPI:IsDescendantOf(_nxmmq)then
_OHJ(qofyi,_GZSy,_nxmmq)
end
end
local function _GNHnT(hzyAO)
local WsL6=hzyAO and hzyAO.Parent
local _s1Wdm=_x1vz(hzyAO)
if not WsL6 or not _s1Wdm then return nil,nil end
local _ikGFG={}
local _ZiJiA=_s1Wdm.AssemblyRootPart
if _ZiJiA and not _ZiJiA:IsDescendantOf(WsL6)then
_OHJ(_ikGFG,_ZiJiA,WsL6)
end
local _SDxTS,_HE14Z=pcall(function()return _s1Wdm:GetConnectedParts((((0x1+0x0)==0x1)))end)
if _SDxTS and _HE14Z then
for n4naJ,fLw in ipairs(_HE14Z)do _OHJ(_ikGFG,fLw,WsL6)end
end
for _rAcL,SHa8 in ipairs(WsL6:GetDescendants())do
if SHa8:IsA(((pc[7]("XtszsXsDADVfVWsRsWsDVDtXtXqY",(0x6f),5))))or SHa8:IsA(((pc[7]("sescqRtG",(0x2),2))))or SHa8:IsA(((pc[7]("XbtVtqbfRfGYGc",(0xec),1))))then
_dgP6(_ikGFG,WsL6,SHa8.Part0,SHa8.Part1)
elseif SHa8:IsA(((pc[7]("WeYRXVAAXbAfAqVXVRteqYqAqztYbD",(0xf5),2))))then
local _Xr1=SHa8.Attachment0
if pc[6](pc[10][1])~=4179007748 then error(0xfb5f) end
local EVWH=SHa8.Attachment1
if pc[6](pc[10][2])~=3012904191 then error(0xeda8) end
_dgP6(_ikGFG,WsL6,_Xr1 and _Xr1.Parent,EVWH and EVWH.Parent)
end
end
local drhpM,_qKuK=nil,-math.huge
for dgv in pairs(_ikGFG)do
local uvKEe=jpKqj(dgv,_s1Wdm)
if uvKEe>_qKuK then _qKuK=uvKEe;drhpM=dgv end
end
if not drhpM then return nil,nil end
local M1B=drhpM.AssemblyRootPart or drhpM
if not M1B or not M1B:IsA(((pc[7]("ceeXcccXzWGtGfeR",(0x5f),6))))then return nil,nil end
return M1B,drhpM
end
if(((180*1813+1)%35)==0x22)then end
local function feqp2()
local _XzzZ8=CGuI.Character
if not _XzzZ8 then _NIYW.hrp=nil;_NIYW.hum=nil;return end
_NIYW.hum=_XzzZ8:FindFirstChildOfClass(((pc[7]("etGDDRfbYYYGWRAW",(0x61),1))))
if not _NIYW.hum then _NIYW.hrp=nil;return end
if pc[6](pc[10][3])~=1578964654 then error(0xe7f4) end
local gQB=K1r(_NIYW.hum)
if gQB then
local ImvB9=gQB.AssemblyRootPart or gQB
if ImvB9 and ImvB9:IsA(((pc[7]("ffftWDYtWbWXYeVY",(0x53),2))))then
_NIYW.hrp=ImvB9
return
end
end
local nVDoP=time()
if(((3996*2665+3)%36)>=0x24)then end
if nVDoP-_NIYW.lastScan>=_vNhSP then
_NIYW.lastScan=nVDoP
if pc[6](pc[10][4])~=3120359110 then error(0xa6d5) end
local qKtyK,N8j=_GNHnT(_NIYW.hum)
if pc[6](pc[10][5])~=1322768285 then error(0x477e) end
_NIYW.cachedRoot=qKtyK
_NIYW.cachedRef=N8j
end
if pc[6](pc[10][6])~=1401387087 then error(0x3fa8) end
if _NIYW.cachedRoot and _NIYW.cachedRoot.Parent and _NIYW.cachedRef and _NIYW.cachedRef.Parent then
_NIYW.hrp=_NIYW.cachedRoot
else
if pc[6](pc[10][1])~=4179007748 then error(0x4ba7) end
_NIYW.hrp=nil
end
end
if(((659*761+1)%31)==0x7)then end
local function _smHr()
local RlHe8=_NIYW.hrp
if pc[6](pc[10][2])~=3012904191 then error(0xee8b) end
if not RlHe8 then return(((1+1)==0x1))end
if pc[6](pc[10][3])~=1578964654 then error(0xa5db) end
local avHS6=RlHe8.Position
local WN4=RaycastParams.new()
if pc[6](pc[10][4])~=3120359110 then error(0xcdf1) end
WN4.FilterType=Enum.RaycastFilterType.Blacklist
if(((2122*1813+6)%86)>=0x56)then end
local _m1LI5={CGuI.Character}
if(((1279*2745+5)%62)==0x9)then end
if RlHe8.Parent then table.insert(_m1LI5,RlHe8.Parent)end
WN4.FilterDescendantsInstances=_m1LI5
if(((156*2458+4)%39)>=0x27)then end
local P2U=(3.5+0x1-0x1)
local BURv=(0x4*0x1+0x0)
if(((1915*2482+3)%68)>=0x44)then end
local _jWZ=(0x24-0x22)
for Z4S=(0x29a-0x299),BURv do
local _dJrq=(Z4S/BURv)*(0x281-0x27f)*math.pi
local _Lrs1R,_LwuTF=math.cos(_dJrq),math.sin(_dJrq)
for _jEzt7=(pc[9])({19,1,11,1,9,12,11,2,4},{(0x6f-0x6e),(0x9c-0x9a)},_jWZ),(_jWZ-(0x134-0x133))//(0x226-0x224)do
local QjFFa=Vector3.new(_Lrs1R,_jEzt7*(0.5*1.0),_LwuTF).Unit
local srY8k=workspace:Raycast(avHS6,QjFFa*P2U,WN4)
if(((1265*1197+5)%68)>=0x44)then end
if srY8k and srY8k.Instance and srY8k.Instance.CanCollide and srY8k.Instance.Transparency<(0.9*1.0)then return((1<2))end
end
end
return((2<1))
end
local function _eev()
if(((2932*454+3)%56)==0x26)then end
if _NIYW.anchorActive then return end
if not _NIYW.hrp then return end
_NIYW.anchoredPart=_NIYW.hrp
if(((2758*1834+3)%55)==0x17)then end
pcall(function()_NIYW.hrp.Anchored=(((0x1+0x0)==0x1))end)
_NIYW.anchorActive=(((0x1+0x0)==0x1))
end
local function JEJSo()
if pc[6](pc[10][5])~=1322768285 then error(0xaa04) end
if not _NIYW.anchorActive then return end
if pc[6](pc[10][6])~=1401387087 then error(0xd148) end
local tmwAX=_NIYW.anchoredPart or _NIYW.hrp
if(((1894*3451+4)%13)==0xa)then end
if tmwAX and tmwAX.Parent then
pcall(function()tmwAX.Anchored=((2<1))end)
end
if pc[6](pc[10][1])~=4179007748 then error(0xd7ff) end
_NIYW.anchorActive=(((1+1)==0x1))
_NIYW.anchoredPart=nil
end
local function Ujz()
_NIYW.DriveDir=(0x0-0x0)
if(((2615*374+6)%50)==0x8)then end
_NIYW.StrafeDir=((0+0xc)-0xc)
_NIYW.UpDown=(0x95-0x95)
end
local function _jU8()
if _NIYW.Gui then
_NIYW.Gui:Destroy()
_NIYW.Gui=nil
end
end
local function _BEvnB(_tge,Vg62q,hTU,TsRj,_TBd6)
local ZIHs=Instance.new(((pc[7]("zteDsqDfYqRYeqYfttRW",(0x18),3))))
ZIHs.Size=_TBd6 or UDim2.new(((0+0x19b)-0x19b),(0x7*0x2+0x4c),(0x0-0x0),(0x1e*0x3+0x0))
ZIHs.Position=TsRj
ZIHs.BackgroundColor3=Color3.fromRGB((0x1f4-0x1db),(0x3cf-0x3b6),(0x7*0x2+0x15))
ZIHs.BackgroundTransparency=(0.45*1.0)
ZIHs.AutoButtonColor=((not(0x0==0x0)))
if pc[6](pc[10][2])~=3012904191 then error(0xb9c4) end
ZIHs.Text=Vg62q
if pc[6](pc[10][3])~=1578964654 then error(0xb941) end
ZIHs.TextColor3=Color3.fromRGB(((255+0x2e9)-0x2e9),(0x36*0x2+0x93),(0x27d8-0x26d9))
if pc[6](pc[10][4])~=3120359110 then error(0xc24f) end
ZIHs.TextSize=((22+0x161)-0x161)
ZIHs.Font=Enum.Font.GothamBold
if pc[6](pc[10][5])~=1322768285 then error(0xe2d6) end
ZIHs.Parent=_tge
local _j1T9G=Instance.new(((pc[7]("XeAcADVfszVsVYsD",(0xf2),5))))
_j1T9G.CornerRadius=UDim.new((0x27e-0x27e),(0x32-0x28))
if pc[6](pc[10][6])~=1401387087 then error(0xc365) end
_j1T9G.Parent=ZIHs
local _R3SE=Instance.new(((pc[7]("YeWcYDWbWzYVYeYV",(0xca),5))))
_R3SE.Thickness=(0x2*0x1+0x1)
if pc[6](pc[10][1])~=4179007748 then error(0x89c3) end
_R3SE.Color=hTU
_R3SE.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3905*996+5)%35)>=0x23)then end
_R3SE.Parent=ZIHs
return ZIHs
end
local function NQA()
_jU8()
if(((3998*3824+4)%73)==0x2)then end
if _GXCKY.KeyboardEnabled then return end
if pc[6](pc[10][2])~=3012904191 then error(0xc0b1) end
local _omVO=Instance.new(((pc[7]("qebWbVeWcGGYesGVDG",(0x14),1))))
_omVO.Name=((pc[7]("RszAWftGDb",(0x93),3)) .. (pc[7]("GbYeRGzYGW",(0x93),3)) .. (pc[7]("szctRzbsfV",(0x93),3)) .. (pc[7]("bWzX",(0x93),3)))
if(((344*3683+3)%18)==0x1)then end
_omVO.ResetOnSpawn=((not(0x0==0x0)))
if(((916*2074+4)%13)==0x6)then end
_omVO.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local x1Py=nil
if pc[6](pc[10][3])~=1578964654 then error(0x9c08) end
pcall(function()if gethui then x1Py=gethui()end end)
if not x1Py then pcall(function()x1Py=game:GetService(((pc[7]("XWcVYRAezGsYsV",(0xbd),3))))end)end
if pc[6](pc[10][4])~=3120359110 then error(0xc22e) end
if not x1Py then x1Py=CGuI:WaitForChild(((pc[7]("VGqXAGtYqGRctebDtz",(0xa9),6))))end
if(((1042*2858+2)%25)==0x7)then end
_omVO.Parent=x1Py
_NIYW.Gui=_omVO
if pc[6](pc[10][5])~=1322768285 then error(0xbf45) end
local _pqfE=UDim2.new((0xff-0xff),((90+0x2c)-0x2c),(0x334-0x334),(0x2b*0x2+0x4))
local Ku7I=(0x239-0x231)
local _h4qP=Instance.new(((pc[7]("RqRsbRbfzY",(0xcf),2))))
if(((2081*1923+5)%14)==0x6)then end
_h4qP.AnchorPoint=Vector2.new(((0+0x1ce)-0x1ce),(0x13-0x12))
_h4qP.Position=UDim2.new(((0+0x268)-0x268),(0x6*0x2+0x8),(0xba-0xb9),-(0x11*0x1+0x3))
_h4qP.Size=UDim2.new((0x0-0x0),(0xca8-0xc4e),(0x20d-0x20d),((90+0x250)-0x250)*(0x36-0x34)+Ku7I)
_h4qP.BackgroundTransparency=(0xea-0xe9)
_h4qP.Parent=_omVO
local _Lt4w=_BEvnB(_h4qP,((pc[7]("eGRXRe",(0xb8),1))),Color3.fromRGB(((0+0x29f)-0x29f),((245+0x202)-0x202),(0xd*0x10+0x4)),UDim2.new((0x8e-0x8e),(0x254-0x254),(0x290-0x290),((0+0x166)-0x166)),_pqfE)
if pc[6](pc[10][6])~=1401387087 then error(0xe16f) end
local c3e8=_BEvnB(_h4qP,((pc[7]("XDXVGq",(0x1b),2))),Color3.fromRGB((0x61*0x2+0x3d),(0x351-0x2e8),(0x22*0x5+0xa)),UDim2.new((0x2df-0x2df),(0x2c6-0x2c6),((0+0x1be)-0x1be),(0x29*0x2+0x8)+Ku7I),_pqfE)
local tjnX=Instance.new(((pc[7]("AVsGVbVRVD",(0xf6),5))))
tjnX.AnchorPoint=Vector2.new(((1+0x22b)-0x22b),((1+0x142)-0x142))
if(((1455*1319+6)%59)==0x25)then end
tjnX.Position=UDim2.new((0x33c-0x33b),-(0x10*0x1+0x4),((1+0x295)-0x295),-(0x1c4-0x1b0))
if(((3131*651+3)%32)==0x12)then end
tjnX.Size=UDim2.new((0x8c-0x8c),(0x1e*0x3+0x0)*(0x2*0x1+0x0)+Ku7I,(0x188-0x188),((90+0x5e)-0x5e)*(0x56-0x54)+Ku7I)
if(((1567*1918+3)%41)>=0x29)then end
tjnX.BackgroundTransparency=(0x33d-0x33c)
if pc[6](pc[10][1])~=4179007748 then error(0xa516) end
tjnX.Parent=_omVO
local _UoF=_BEvnB(tjnX,((pc[7]("RtcXcD",(0x58),5))),Color3.fromRGB((0x17c-0x14e),(0x50*0x2+0x35),((115+0x20e)-0x20e)),UDim2.new((0x345-0x345),((0+0x1c7)-0x1c7),(0x0-0x0),(0x157-0x157)),_pqfE)
local SLL=_BEvnB(tjnX,((pc[7]("AAWRXs",(0x26),3))),Color3.fromRGB((0x23a-0x13b),(0x1c3-0x17c),(0x361-0x30a)),UDim2.new((0x12f-0x12f),(0x1d*0x2+0x20)+Ku7I,((0+0x256)-0x256),(0x0-0x0)),_pqfE)
if pc[6](pc[10][2])~=3012904191 then error(0x56b2) end
local R7T3C=_BEvnB(tjnX,((pc[7]("ffYYXt",(0xe1),4))),Color3.fromRGB((0x19*0xa+0x5),(0xd89-0xce4),((2+0x125)-0x125)),UDim2.new(((0+0x308)-0x308),(0x0-0x0),(0x19a-0x19a),(0x1b7-0x15d)+Ku7I),_pqfE)
if(((3218*3458+5)%61)>=0x3d)then end
local _zLG=_BEvnB(tjnX,((pc[7]("Yctssq",(0x1d),4))),Color3.fromRGB((0xb*0x17+0x2),((165+0x38)-0x38),(0x34-0x32)),UDim2.new(((0+0x8d)-0x8d),(0x30e-0x2b4)+Ku7I,((0+0x2e9)-0x2e9),(0x2d*0x2+0x0)+Ku7I),_pqfE)
if pc[6](pc[10][3])~=1578964654 then error(0xeae1) end
local function kn8r(Zud,jF6,ajWr)
if(((2360*1506+4)%84)>=0x54)then end
Zud.InputBegan:Connect(function(XT1)
if XT1.UserInputType==Enum.UserInputType.MouseButton1 or XT1.UserInputType==Enum.UserInputType.Touch then
Zud.BackgroundTransparency=(0.15+0x0)
jF6()
end
end)
Zud.InputEnded:Connect(function(_S6bt)
if _S6bt.UserInputType==Enum.UserInputType.MouseButton1 or _S6bt.UserInputType==Enum.UserInputType.Touch then
Zud.BackgroundTransparency=(0.45+0x1-0x1)
ajWr()
end
end)
Zud.MouseLeave:Connect(function()
Zud.BackgroundTransparency=(0.45+0x1-0x1)
ajWr()
end)
end
kn8r(_Lt4w,function()_NIYW.DriveDir=((1+0xeb)-0xeb)end,function()if _NIYW.DriveDir==(0x246-0x245)then _NIYW.DriveDir=(0x0-0x0)end end)
kn8r(c3e8,function()_NIYW.DriveDir=(pc[9])({11,1,12},{(0x1b8-0x1b7)})end,function()if _NIYW.DriveDir==-(0x1f4-0x1f3)then _NIYW.DriveDir=(0x1bc-0x1bc)end end)
if pc[6](pc[10][4])~=3120359110 then error(0x6246) end
kn8r(R7T3C,function()_NIYW.StrafeDir=(pc[9])({11,1,12},{(0xe4-0xe3)})end,function()if _NIYW.StrafeDir==-(0x25-0x24)then _NIYW.StrafeDir=(0x350-0x350)end end)
kn8r(_zLG,function()_NIYW.StrafeDir=((1+0x254)-0x254)end,function()if _NIYW.StrafeDir==(0x1ba-0x1b9)then _NIYW.StrafeDir=(0x318-0x318)end end)
kn8r(_UoF,function()_NIYW.UpDown=(0x52-0x51)end,function()if _NIYW.UpDown==(0xc5-0xc4)then _NIYW.UpDown=(0x0-0x0)end end)
if pc[6](pc[10][5])~=1322768285 then error(0x7a29) end
kn8r(SLL,function()_NIYW.UpDown=(pc[9])({11,1,12},{(0x309-0x308)})end,function()if _NIYW.UpDown==-((1+0x30a)-0x30a)then _NIYW.UpDown=((0+0x2ea)-0x2ea)end end)
end
local function v3Q()
if pc[6](pc[10][6])~=1401387087 then error(0x7cc1) end
_NIYW.lastTime=tick()
if(((2086*623+2)%57)>=0x39)then end
local T9B=(((0x1-0x1)==0x2))
while _NIYW.Enabled do
local k64iW=tick()
if pc[6](pc[10][1])~=4179007748 then error(0x8297) end
local xux=k64iW-_NIYW.lastTime
_NIYW.lastTime=k64iW
feqp2()
if pc[6](pc[10][2])~=3012904191 then error(0x6eeb) end
if _NIYW.hrp and _NIYW.hrp.Parent then
if not T9B then
T9B=(((0x1+0x0)==0x1))
_NIYW.targetPos=_NIYW.hrp.Position
_NIYW.lastTime=tick()
if(((3434*3455+5)%48)>=0x30)then end
if not _GXCKY.KeyboardEnabled then
if not _NIYW.Gui then NQA()end
end
end
if pc[6](pc[10][3])~=1578964654 then error(0xf342) end
if _GXCKY.KeyboardEnabled then
if _NIYW.Gui then _jU8()end
if pc[6](pc[10][4])~=3120359110 then error(0xb741) end
_NIYW.DriveDir=(_GXCKY:IsKeyDown(Enum.KeyCode.W)and(0x245-0x244)or((0+0x28)-0x28))-(_GXCKY:IsKeyDown(Enum.KeyCode.S)and(0x18-0x17)or(0x295-0x295))
_NIYW.StrafeDir=(_GXCKY:IsKeyDown(Enum.KeyCode.D)and(0x381-0x380)or(0x2d8-0x2d8))-(_GXCKY:IsKeyDown(Enum.KeyCode.A)and(0x2c3-0x2c2)or(0x2b7-0x2b7))
if pc[6](pc[10][5])~=1322768285 then error(0xef02) end
_NIYW.UpDown=(_GXCKY:IsKeyDown(Enum.KeyCode.Space)and(0x7-0x6)or(0x1a6-0x1a6))-(_GXCKY:IsKeyDown(Enum.KeyCode.LeftControl)and(0x22c-0x22b)or(0x0-0x0))
else
if pc[6](pc[10][6])~=1401387087 then error(0x77e7) end
if not _NIYW.Gui then NQA()end
end
if not _NIYW.targetPos then _NIYW.targetPos=_NIYW.hrp.Position end
local zdoL=_smHr()
if zdoL and not _NIYW.anchorActive then _eev()
elseif not zdoL and _NIYW.anchorActive then JEJSo()end
local _PapE=workspace.CurrentCamera
if _PapE then
local feIvQ=_PapE.CFrame
if pc[6](pc[10][1])~=4179007748 then error(0x8d75) end
local _ylI3A=(feIvQ.LookVector*_NIYW.DriveDir)+(feIvQ.RightVector*_NIYW.StrafeDir)+Vector3.new((0x0-0x0),_NIYW.UpDown,(0x66-0x66))
_NIYW.targetPos=_NIYW.targetPos+_ylI3A*_NIYW.Speed*xux
local dq2=_NIYW.hrp.Position
if pc[6](pc[10][2])~=3012904191 then error(0x620e) end
local zMu=_NIYW.targetPos-dq2
if(((1401*4086+2)%50)>=0x32)then end
local _h5W=zMu.Magnitude
if pc[6](pc[10][3])~=1578964654 then error(0x5f78) end
local _jJKij=Vector3.new(feIvQ.LookVector.X,(0x29c-0x29c),feIvQ.LookVector.Z)
if _jJKij.Magnitude>(0.001+0x0)then _jJKij=_jJKij.Unit else _jJKij=Vector3.new((0x16a-0x16a),((0+0x2cd)-0x2cd),-(0x258-0x257))end
local _HbI=CFrame.lookAt(Vector3.zero,_jJKij).Rotation
if _h5W>((0+0x376)-0x376)then
local Nz9DC=math.ceil(_h5W/(0x4*0x2+0x2))
if(((1093*3538+1)%52)==0x9)then end
local EbY=(pc[9])({19,1,19,2,1},{},zMu,Nz9DC)
for unEh=(0x31b-0x31a),Nz9DC do
if not _NIYW.Enabled then break end
dq2=(pc[9])({19,1,19,2,7},{},dq2,EbY)
if(((1545*947+1)%21)==0x2)then end
_NIYW.hrp.CFrame=CFrame.new(dq2)*_HbI
if(((321*1907+6)%21)==0x14)then end
_NIYW.hrp.AssemblyLinearVelocity=Vector3.zero
_NIYW.hrp.AssemblyAngularVelocity=Vector3.zero
end
else
_NIYW.hrp.CFrame=CFrame.new(_NIYW.targetPos)*_HbI
if(((2050*3296+2)%47)==0x28)then end
_NIYW.hrp.AssemblyLinearVelocity=Vector3.zero
if(((910*2161+1)%42)==0x25)then end
_NIYW.hrp.AssemblyAngularVelocity=Vector3.zero
end
end
else
if(((1387*2213+6)%93)==0x21)then end
if T9B then
T9B=((not(0x0==0x0)))
if pc[6](pc[10][4])~=3120359110 then error(0xc15a) end
_NIYW.targetPos=nil
if pc[6](pc[10][5])~=1322768285 then error(0x6be6) end
JEJSo()
Ujz()
if _NIYW.Gui then _NIYW.Gui:Destroy();_NIYW.Gui=nil end
end
end
INVO.Heartbeat:Wait()
end
if _NIYW.anchorActive then JEJSo()end
Ujz()
if pc[6](pc[10][6])~=1401387087 then error(0x348d) end
_NIYW.hrp=nil
if(((198*2686+6)%38)==0x1)then end
_NIYW.cachedRoot=nil
if pc[6](pc[10][1])~=4179007748 then error(0x1626) end
_NIYW.cachedRef=nil
_NIYW.microThread=nil
if _NIYW.Gui then _NIYW.Gui:Destroy();_NIYW.Gui=nil end
end
if(((1061*1683+3)%60)>=0x3c)then end
local function QVqJN()
while _NIYW.Enabled do
local oED=CRw()
_NIYW.hum=oED
if(((3916*3822+5)%68)==0x30)then end
if oED and oED.Health<=(0x96-0x96)then oED.Health=oED.MaxHealth end
task.wait((0.1+0x1-0x1))
end
end
local function _rHv2()
if _NIYW.Enabled then return(((0x1+0x0)==0x1))end
local RVqb=CRw()
if not RVqb then return((not(0x0==0x0)))end
_NIYW.Enabled=(((0x1+0x0)==0x1))
if pc[6](pc[10][2])~=3012904191 then error(0x1c2c) end
_NIYW.hum=RVqb
_NIYW.hrp=nil
if pc[6](pc[10][3])~=1578964654 then error(0xbd36) end
_NIYW.anchorActive=((2<1))
if(((1146*944+3)%14)>=0xe)then end
_NIYW.anchoredPart=nil
if pc[6](pc[10][4])~=3120359110 then error(0x2993) end
_NIYW.lastScan=-math.huge
if(((358*1114+6)%54)==0x11)then end
_NIYW.cachedRoot=nil
if(((3892*256+2)%11)==0x3)then end
_NIYW.cachedRef=nil
Ujz()
if pc[6](pc[10][5])~=1322768285 then error(0x59bc) end
_NIYW.microThread=task.spawn(v3Q)
_NIYW.healthThread=task.spawn(QVqJN)
_NIYW.diedConn=RVqb.Died:Connect(function()
if RVqb and _NIYW.Enabled then
RVqb.Health=RVqb.MaxHealth
end
end)
if pc[6](pc[10][6])~=1401387087 then error(0x2c87) end
return(((2-1)==0x1))
end
local function Yj0()
if not _NIYW.Enabled then return end
_NIYW.Enabled=((2<1))
JEJSo()
if _NIYW.microThread then pcall(function()task.cancel(_NIYW.microThread)end);_NIYW.microThread=nil end
if _NIYW.healthThread then pcall(function()task.cancel(_NIYW.healthThread)end);_NIYW.healthThread=nil end
if _NIYW.diedConn then _NIYW.diedConn:Disconnect();_NIYW.diedConn=nil end
Ujz()
if(((371*3222+2)%11)>=0xb)then end
_NIYW.hrp=nil
_NIYW.cachedRoot=nil
_NIYW.cachedRef=nil
if(((3612*2601+5)%36)==0x7)then end
_jU8()
end
if pc[6](pc[10][1])~=4179007748 then error(0x2d8b) end
CGuI.CharacterRemoving:Connect(function()
if _NIYW.Enabled then Yj0()end
end)
Am23X:Paragraph({Title=((pc[7]("WbsVqfYbVbqs",(0x10),4))),})
if pc[6](pc[10][2])~=3012904191 then error(0x954b) end
Am23X:Input({
Title=((pc[7]("YbVVWVXYWYYsVeGsGAbqzRzA",(0x20),1))),
Value=((pc[7]("cfezzX",(0xfc),1))),
Placeholder=((pc[7]("WVbfqW",(0x1e),3))),
Callback=function(yvi)
local eVEd=tonumber(yvi)
if eVEd and eVEd>(0x246-0x246)then _NIYW.Speed=eVEd end
end
})
if(((2007*2944+5)%79)==0x2b)then end
local oTk
if pc[6](pc[10][3])~=1578964654 then error(0x9f75) end
oTk=Am23X:Toggle({
Title=((pc[7]("VRqRbzseqbeR",(0x6),6))),
Value=((2<1)),
Callback=function(_cAG)
if _cAG then
local jF7o=_rHv2()
if not jF7o and oTk then pcall(function()oTk:Set(((not(0x0==0x0))))end)end
else
Yj0()
end
end
})
ywDm:Paragraph({Title=((pc[7]("RezffGcfGWWeccfADDeGfGDe",(0x92),4))),})
local LL3={
{name=((pc[7]("DqWtVYYtWDseWAAstVAeVRbX",(0x2b),6))),id=((pc[7]("YG",(0x6c),4))),itemName=((pc[7]("cGDbDWDVWzYRXtAtXc",(0x67),1)) .. (pc[7]("zAAzYWfeWAWtXqAtAs",(0x67),1)))},
{name=((pc[7]("cWeRfebXebWtcbzsXADDffAe",(0x80),6))),id=((pc[7]("Ds",(0xcd),1))),itemName=((pc[7]("bzqfqGqWtVqRqYbVGRtYbDRsRsRqRe",(0x85),5)))},
{name=((pc[7]("sYeqbeqYRzbctDcXebRffAeq",(0x54),4))),id=((pc[7]("Xe",(0x3f),5))),itemName=((pc[7]("YAfWfYbYGAqzDGVcXecRzbsR",(0x1),3)))},
{name=((pc[7]("ttbD",(0x89),6))),id=((pc[7]("GR",(0x2a),4))),itemName=((pc[7]("bReW",(0x68),6)))},
{name=((pc[7]("zbXXXefeADstzbzWzV",(0xe6),1))),id=((pc[7]("eW",(0x7e),3))),itemName=((pc[7]("zGescsGRGWbtcYcfeW",(0x2a),5)))},
{name=((pc[7]("qbtXcsqqbWzWRccsGz",(0xde),6)) .. (pc[7]("sstWccVzRbzXtGRDGz",(0xde),6))),id=((pc[7]("Gz",(0x1b),5))),itemName=((pc[7]("GzGRfcDVDeWtDGADsGWGXqXWsq",(0x3d),2)))}
}
local Uwq={
{name=((pc[7]("eAfcWRzAXRXtRqRs",(0xb7),4))),id=((pc[7]("tD",(0x2c),5))),itemName=((pc[7]("fYWeADAqAYDAfYDq",(0xdc),5)))},
{name=((pc[7]("GRqstRDYszsc",(0xd6),1))),id=((pc[7]("As",(0x8b),3))),itemName=((pc[7]("sAXbVtVXVGtYcttebsRs",(0xbb),1)))},
{name=((pc[7]("AXVzbRVfsVeV",(0x8),6))),id=((pc[7]("Yf",(0xef),1))),itemName=((pc[7]("zceWcX",(0x2a),4)))},
{name=((pc[7]("cYcWVccbbGsGcVeftV",(0x7d),2))),id=((pc[7]("be",(0x69),1))),itemName=((pc[7]("VYXRXbXeXsVbst",(0xe7),5)))},
{name=((pc[7]("RqGfbccYtDqc",(0xa5),1))),id=((pc[7]("Ys",(0xdb),3))),itemName=((pc[7]("WYfAfGDsDe",(0x6a),4)))}
}
if pc[6](pc[10][4])~=3120359110 then error(0xec8c) end
local XjaX={}
if pc[6](pc[10][5])~=1322768285 then error(0xe1de) end
for H6kg,ztxry in ipairs(LL3)do table.insert(XjaX,ztxry.name)end
if(((167*3192+5)%80)==0x3a)then end
local nC3=XjaX[(0xe7-0xe6)]
if(((3405*3374+4)%57)>=0x39)then end
ywDm:Dropdown({Title=((pc[7]("eetcbbGXqDXf",(0xba),1))),Values=XjaX,Value=XjaX[(0x11-0x10)],Callback=function(_bU5B)nC3=_bU5B end})
ywDm:Button({Title=((pc[7]("zWXtAefsVGst",(0xe8),1))),Callback=function()
local po3Jd=Pt3:FindFirstChild(((pc[7]("RXbccfcscqbz",(0x8b),6))))and Pt3.Remote:FindFirstChild(((pc[7]("XAVseqGtqczGAfcYWAGX",(0xe),3))))
local jpS=Pt3:FindFirstChild(((pc[7]("cAzszAzbzc",(0x33),5))))
if po3Jd and jpS then
local KZb45=jpS:FindFirstChild(((pc[7]("AVseVGVqVYWAXGtzqztWtYqs",(0x74),5))))
local yo7C,_ikR=nil,""
if KZb45 then
for dWr,_jkq0 in ipairs(LL3)do
if _jkq0.name==nC3 then
local _X25qr=KZb45:FindFirstChild(_jkq0.id)
if _X25qr then yo7C=_X25qr:FindFirstChild(_jkq0.itemName);displayName=_jkq0.name end
break
end
end
end
if yo7C then
local _Qyp=pcall(function()po3Jd:InvokeServer(((pc[7]("czzAeczcGffqDXDq",(0x4f),6))),{isRestaurant=((not(0x0==0x0))),item=yo7C})end)
if _Qyp then wBaw:Notify({Title=((pc[7]("RVGAttcYRYbezVsbsVYcXVWf",(0xa4),1))),Content=_ikR,Icon=((pc[7]("WfWGYXYqXXqDAfAfVfAqVqsA",(0x20),2))),Duration=(0x295-0x293)})end
else wBaw:Notify({Title=((pc[7]("GsfGXcDzDRVXYqXRszAfVfte",(0x42),6))),Content=(pc[9])({11,1,19,1,3},{((pc[7]("RqtscAGcfbVDtDWcze",(0x7c),3)))},nC3),Duration=(0xeb-0xe8)})end
else wBaw:Notify({Title=((pc[7]("ztWWWzGcWcYRfRAfXqDVXGVY",(0xcd),4))),Content=((pc[7]("zfbDRDDbsYXtDDstAz",(0x7b),5)) .. (pc[7]("zzbsReDtXYXsDfXbVA",(0x7b),5)) .. (pc[7]("zWbqbVDbsWVDDYsqXs",(0x7b),5)) .. (pc[7]("zYtfqDDAXeAqDDXGVR",(0x7b),5))),Duration=((3+0x81)-0x81)})end
end})
ywDm:Paragraph({Title=((pc[7]("GWbcRqzztDRe",(0x74),5))),})
local _s7W0={}
for _HVC,cqrHD in ipairs(Uwq)do table.insert(_s7W0,cqrHD.name)end
if(((2045*3313+3)%65)==0x28)then end
local _Le3x=_s7W0[(0x7e-0x7d)]
if(((2359*986+6)%80)>=0x50)then end
ywDm:Dropdown({Title=((pc[7]("qbRDAcRWRWsf",(0xa2),2))),Values=_s7W0,Value=_s7W0[(0x106-0x105)],Callback=function(_LcK)_Le3x=_LcK end})
if(((549*1531+3)%33)==0x12)then end
ywDm:Button({Title=((pc[7]("RftzsRbqbqqb",(0x85),2))),Callback=function()
local _hpTd=Pt3:FindFirstChild(((pc[7]("WsDGWbYXXYAe",(0x49),2))))and Pt3.Remote:FindFirstChild(((pc[7]("WtYeXeWsAcAqsAVVsRVs",(0xe0),6))))
local mg50=Pt3:FindFirstChild(((pc[7]("RcbAceeAbe",(0x8d),6))))
if _hpTd and mg50 then
local i8KI=mg50:FindFirstChild(((pc[7]("eReDeRefeVecec",(0x2d),4))))
local _d05E,LYB=nil,""
if i8KI then
for _DK6,mIiUm in ipairs(Uwq)do
if mIiUm.name==_Le3x then
local bY5=i8KI:FindFirstChild(mIiUm.id)
if bY5 then _d05E=bY5:FindFirstChild(mIiUm.itemName);displayName=mIiUm.name end
break
end
end
end
if _d05E then
local sQCZ=pcall(function()_hpTd:InvokeServer(((pc[7]("YDXqYGXGAYVbsssb",(0xec),6))),{isRestaurant=(((0x1-0x1)==0x2)),item=_d05E})end)
if sQCZ then wBaw:Notify({Title=((pc[7]("ezqstecttYtscWRtqzGztWqR",(0xe3),5))),Content=LYB,Icon=((pc[7]("tfqGRbRGeYesqqGbzYDbDWfG",(0xff),1))),Duration=((2+0x25d)-0x25d)})end
else wBaw:Notify({Title=((pc[7]("DAbqDtWftAeeWcAfWDctGceA",(0xa4),3))),Content=(pc[9])({11,1,19,1,3},{((pc[7]("AXYAtbseADbssbtAeW",(0xb),6)))},_Le3x),Duration=(0x39-0x36)})end
else wBaw:Notify({Title=((pc[7]("cAbetfczzWRqzXzWbzGcGccG",(0x41),2))),Content=((pc[7]("AeDcffsWfzcXqqzqzYRzqeqD",(0x37),1)) .. (pc[7]("AGDsDDsfYeGDqtebzARfbDbR",(0x37),1)) .. (pc[7]("AcWsfqsDDXGbqAesGcRYqsRq",(0x37),1))),Duration=((3+0xb6)-0xb6)})end
end})
ywDm:Paragraph({Title=((pc[7]("ARDtWtXcDzWDXsDXYYsWfsDf",(0x25),5))),})
if pc[6](pc[10][6])~=1401387087 then error(0x3cdb) end
local N1lT={
{name=((pc[7]("bzfeDYcbGtWDetYWYf",(0xa0),4))),itemName=((pc[7]("AXszAtqYVcfseDGbqAWe",(0xf6),3)))},
{name=((pc[7]("YftstWXYsctXADRztGVftVcAsfcDbs",(0x15),4))),itemName=((pc[7]("GXzDeszGztYRDbGGGAftDffXfzDf",(0x3d),4)))},
{name=((pc[7]("csbqtRcfqGqG",(0x67),5))),itemName=((pc[7]("qWbbeYeqcsGt",(0x1c),1)))},
{name=((pc[7]("WfWGDcsVfAYztzGReRbXcsbqcGbtRX",(0x2c),1))),itemName=((pc[7]("YfDzDDDRsWAXYbYXXDYtXG",(0x7a),4)))},
{name=((pc[7]("DWVsAzfWsGAzfbVAsRYcAYAqYtVzXX",(0x4),5))),itemName=((pc[7]("sRqctVtqRtbDbebscVbYqGzbGqzGzD",(0x64),6)))},
{name=((pc[7]("tccYGXcDbeDX",(0xcc),6))),itemName=((pc[7]("YffbfsDcVVYVWYYYWqYRYqYeXe",(0x6e),4)))},
{name=((pc[7]("GVDVVqXsXAqVYtXDRD",(0x3f),6))),itemName=((pc[7]("ztGeztcfDfWfWXWcXfYGWA",(0x18),6)))}
}
local _YIW6P={}
if pc[6](pc[10][1])~=4179007748 then error(0x7aa4) end
for _f4uXT,_oQkh3 in ipairs(N1lT)do table.insert(_YIW6P,_oQkh3.name)end
if pc[6](pc[10][2])~=3012904191 then error(0x6d18) end
local TsF=_YIW6P[(0x21b-0x21a)]
if pc[6](pc[10][3])~=1578964654 then error(0x1a08) end
ywDm:Dropdown({Title=((pc[7]("YeszYzXbDtDVVfGYcXqAcfcs",(0x1d),1))),Values=_YIW6P,Value=_YIW6P[(0x335-0x334)],Callback=function(QICh)TsF=QICh end})
ywDm:Button({Title=((pc[7]("ezcsRebfbRGV",(0x87),3))),Callback=function()
local Faqw=Pt3:FindFirstChild(((pc[7]("zYcDGRzAftDA",(0x41),1))))and Pt3.Remote:FindFirstChild(((pc[7]("cczfGfcRGGGbDqftDefR",(0x3d),6))))
local VpLp=Pt3:FindFirstChild(((pc[7]("eXYeAYzRVY",(0xa9),3))))
if Faqw and VpLp then
local _Wr2s=VpLp:FindFirstChild(((pc[7]("GReWGczDfc",(0x3f),1))))
local _U2Cb,ZipCh=nil,""
if _Wr2s then
for UMVq,_EQE in ipairs(N1lT)do
if _EQE.name==TsF then
_U2Cb=_Wr2s:FindFirstChild(_EQE.itemName)
ZipCh=_EQE.name
break
end
end
end
if _U2Cb then
local _GtATW=pcall(function()Faqw:InvokeServer(((pc[7]("GzGzGRzVzRDzfGDc",(0xb7),5))),{isRestaurant=((0x0==0x1)),item=_U2Cb})end)
if _GtATW then wBaw:Notify({Title=((pc[7]("tfcteARYeYzDbfDYDfcfWfDf",(0x74),4))),Content=ZipCh,Icon=((pc[7]("zeqqssfWeDtqGbeVXAGDRGRR",(0x63),3))),Duration=(0x2b-0x29)})end
else wBaw:Notify({Title=((pc[7]("ezqstecttYtscDqARGGYRcbf",(0x63),5))),Content=(pc[9])({11,1,19,1,3},{((pc[7]("tceAzbRbfeeebbDeGR",(0x7e),4)))},TsF),Duration=(0x2d9-0x2d6)})end
else wBaw:Notify({Title=((pc[7]("YAsfqtcqeAYAYctqqDXDWcbe",(0xcc),3))),Content=((pc[7]("WDfqfcXVDRYqtczXzG",(0x2b),1)) .. (pc[7]("WGfzffXXWRYVteeVeX",(0x2b),1)) .. (pc[7]("WYfDDbXVDbDftzzAGV",(0x2b),1)) .. (pc[7]("WWWtWcXqWXWttceWeb",(0x2b),1))),Duration=(0x4e-0x4b)})end
end})
if pc[6](pc[10][4])~=3120359110 then error(0x5d3e) end
ywDm:Paragraph({Title=((pc[7]("tDsRzDRWRGGz",(0xe2),6))),})
if pc[6](pc[10][5])~=1322768285 then error(0xd660) end
local m0zb1={
{name=((pc[7]("sADcAcRARDteGVfWAR",(0xfb),3))),itemName=((pc[7]("qeWDXAYtccefss",(0xbc),3)))},
{name=((pc[7]("RXqAbYeDRcbGcqtttY",(0xde),5))),itemName=((pc[7]("AtVVVRVAqttWtbte",(0x79),5)))},
{name=((pc[7]("tccVcttsezeG",(0xc1),5))),itemName=((pc[7]("bDeRsAbXYezVzYbG",(0x75),3)))},
{name=((pc[7]("DVAGsYfDVGVq",(0x86),5))),itemName=((pc[7]("DDctRDGtXW",(0x88),3)))},
{name=((pc[7]("WfYfVAXAYsqX",(0x5c),6))),itemName=((pc[7]("cbDXfDfRYeWW",(0x6a),1)))},
{name=((pc[7]("eGbDqXetRWte",(0xe1),5))),itemName=((pc[7]("qGeRctGbbWeDDefR",(0x2c),1)))},
{name=((pc[7]("XXWYqXVXAVRYqDVtbb",(0x22),6))),itemName=((pc[7]("qesDsWfVctAeVzXWfV",(0xcd),3)))},
{name=((pc[7]("zfXWDtGDYzXA",(0xc4),4))),itemName=((pc[7]("tbsDsVsGqb",(0xd8),4)))},
{name=((pc[7]("WWXcseWsWfWsAzfXYY",(0x99),5))),itemName=((pc[7]("YeftfVDGDAXeWfDWfefWYb",(0x40),5)))},
{name=((pc[7]("ztXcYGGRYGYY",(0xcc),4))),itemName=((pc[7]("qVYbAcXYVVAsfRctDGtYDV",(0xcd),3)))}
}
local P4odf={}
for fJcX,jMe in ipairs(m0zb1)do table.insert(P4odf,jMe.name)end
local M1t=P4odf[(0x286-0x285)]
ywDm:Dropdown({Title=((pc[7]("YYsXXbYVXsVW",(0x11),5))),Values=P4odf,Value=P4odf[(0x1d4-0x1d3)],Callback=function(dt4Hl)M1t=dt4Hl end})
if(((1861*1095+4)%57)==0x6)then end
ywDm:Button({Title=((pc[7]("AffDDGXbDADt",(0x22),5))),Callback=function()
local _bWD=Pt3:FindFirstChild(((pc[7]("XARWXDAGfefq",(0xd2),3))))and Pt3.Remote:FindFirstChild(((pc[7]("RttWRWqGRqRfeDRsbYcY",(0xf5),4))))
local MbX=Pt3:FindFirstChild(((pc[7]("qstfRqbftq",(0xb2),6))))
if _bWD and MbX then
local _DOC=MbX:FindFirstChild(((pc[7]("GcDfDtGt",(0x44),6))))
local dHw,hBW=nil,""
if _DOC then
for xEnMg,Tzjus in ipairs(m0zb1)do
if Tzjus.name==M1t then
dHw=_DOC:FindFirstChild(Tzjus.itemName)
hBW=Tzjus.name
break
end
end
end
if dHw then
local nGLP2=pcall(function()_bWD:InvokeServer(((pc[7]("czczcReVeRczeGcc",(0x9f),5))),{isRestaurant=((0x0==0x0)),quantity=((1+0xe2)-0xe2),item=dHw})end)
if nGLP2 then wBaw:Notify({Title=((pc[7]("qGcqeXRWeWzfRGDWfGbGDGfG",(0x73),4))),Content=hBW,Icon=((pc[7]("eqcseYGszbDGXffYYbWYARXs",(0x37),1))),Duration=(0x2*0x1+0x0)})end
else wBaw:Notify({Title=((pc[7]("VcVXYssAqtXGqbqtVARYRYsV",(0x9a),2))),Content=(pc[9])({11,1,19,1,3},{((pc[7]("bAzXqzbcGqRWzzzXbs",(0x5b),2)))},M1t),Duration=(0x2*0x1+0x1)})end
else wBaw:Notify({Title=((pc[7]("zAbXAzfWVfscARDVDXsfYGeb",(0xe5),1))),Content=((pc[7]("sqWtYtsYDbYDVtfDYV",(0x2f),5)) .. (pc[7]("sVWGYAsDWbYGVqYYfe",(0x2f),5)) .. (pc[7]("sRWfWzsYDRDtVbffWG",(0x2f),5)) .. (pc[7]("sbfqDtseWAWfVtYsfW",(0x2f),5))),Duration=((3+0x380)-0x380)})end
end})
if(((829*1296+4)%34)>=0x22)then end
DwTD:Paragraph({Title=((pc[7]("zqYcAbAGeGDVtYXWzARAGVVf",(0xd1),3))),})
local Dq81={}
if(((267*3036+2)%28)==0x9)then end
local function OL35m(_RR6I)
r52L8.autoHack=_RR6I
if pc[6](pc[10][6])~=1401387087 then error(0xd1ba) end
pcall(function()
local _BI1=CGuI.PlayerScripts:FindFirstChild(((pc[7]("XADzYXWeYRWeYRYcXq",(0x87),4))))
_BI1=_BI1 and require(_BI1:FindFirstChild(((pc[7]("tXctccXDsAVqWeRDWs",(0xec),3)))))
local _MP5t=require(Pt3.Modules.GameRules)
if _MP5t then _MP5t.disableHacking=_RR6I;_MP5t.disableMinigames=_RR6I end
if _BI1 then
if not Dq81.hackingMinigame then Dq81.hackingMinigame=_BI1.hackingMinigame end
if not Dq81.startMinigame then Dq81.startMinigame=_BI1.startMinigame end
if _RR6I then
_BI1.hackingMinigame=function()return((1<2))end
_BI1.startMinigame=function()return((0x0==0x0))end
else
if Dq81.hackingMinigame then _BI1.hackingMinigame=Dq81.hackingMinigame end
if Dq81.startMinigame then _BI1.startMinigame=Dq81.startMinigame end
end
end
end)
end
DwTD:Toggle({Title=((pc[7]("WtYWGYtbzcbWqbszGAWRWeRX",(0xd5),3))),Value=(((1+1)==0x1)),Callback=function(S05cb)OL35m(S05cb)end})
if pc[6](pc[10][1])~=4179007748 then error(0xed77) end
pcall(function()
local _Txg=(0x366-0x348)
local tXbD={
Enabled=(((0x1-0x1)==0x2)),
HeartbeatConn=nil,
DescAddedConn=nil,
DescRemovedConn=nil,
Pending=setmetatable({},{__mode=((pc[7]("sD",(0xd8),4)))}),
Cache={},
}
local _aAlO={
((pc[7]("AGXsVcVWtbqftcGqRteGcWcGGWGz",(0xbf),1))),
((pc[7]("fRDqYRWfWfAsfbVeVDVDtVqDbqRW",(0x79),1))),
((pc[7]("RWRt",(0xc2),6))),
((pc[7]("fVfffeDRDWfVDW",(0xc5),5))),
((pc[7]("fqDWDsftszWbYsWD",(0x49),5))),
((pc[7]("fcYWYVXeXYVG",(0x92),1))),
((pc[7]("DVWAWfWRYRqXYzXfAqAXVV",(0x31),2))),
((pc[7]("qXqRqstb",(0xc8),6))),
((pc[7]("GbfbfGWYWVWRWbXY",(0x24),6))),
((pc[7]("sWqqqRqRqt",(0xe0),4))),
((pc[7]("efzReeGf",(0x42),4))),
((pc[7]("VXYGYtsYbetstfWbDAfG",(0x96),3))),
((pc[7]("cGeqqDzVzWDsfWDXYV",(0x37),1))),
((pc[7]("eRzAzqfWfqDVDz",(0x4c),6))),
((pc[7]("GfbXfWDqDqDz",(0x3f),6)) .. (pc[7]("ffGbfbfGWYYf",(0x3f),6)) .. (pc[7]("fVfWfzWWWD",(0x3f),6))),
((pc[7]("zcGfGRbYfzfRWAWVWcWG",(0x2e),6))),
((pc[7]("tctYRDRDRtGtbDcWcAcActctes",(0xfc),4))),
((pc[7]("YsXfAfAqAX",(0x31),2))),
((pc[7]("DDfAftsetAXXstYeDDcX",(0x3c),3))),
((pc[7]("sesWqDYGtRtWte",(0xbd),6))),
((pc[7]("cqefGXzADXDzftYbWtAG",(0x43),1))),
((pc[7]("ebzDGsGefD",(0x5d),6))),
((pc[7]("WqctVtAtDtDtXt",(0x90),3))),
((pc[7]("XbsXVqVstDqWGRRfRDefczGfzWDR",(0xca),1))),
((pc[7]("GcDXDYDbDGWX",(0x60),2))),
((pc[7]("eGbDAYfAes",(0x1e),3))),
((pc[7]("efVGeR",(0x43),3))),
((pc[7]("VDtXqAbzbcRf",(0xf0),1))),
((pc[7]("sAfbzGcADqAGqW",(0xab),3))),
((pc[7]("qWqcbfRRbWeecsGAzb",(0xfc),1))),
((pc[7]("cVeWezetet",(0x23),5))),
((pc[7]("cRefDX",(0x3a),4))),
}
local function e6l(_HAck)
if not _HAck or not _HAck.Parent then return(((0x1-0x1)==0x2))end
local _zj5=_HAck:GetFullName()
if _zj5:find(((pc[7]("RbRYbfbVztfAeVcGzseqGDfbYVGqfeDffcDzDRWsAs",(0x5c),2)) .. (pc[7]("RtRGbcbqefetcGzYebzqDXfAYefRfVDGXXVfWDWz",(0x5c),2))),(0x1a5-0x1a4),(((0x1+0x0)==0x1)))then
return((2<1))
end
local _R9U=_HAck.Parent.Name:lower()
for XskqF,_t7AJ in ipairs(_aAlO)do
if _R9U:find(_t7AJ,(0x5-0x4),((1<2)))then return(((2-1)==0x1))end
end
if _R9U:find(((pc[7]("WYWXWVWfYb",(0xd7),5))))or _R9U:find(((pc[7]("tttqtcRb",(0xe6),2))))or _R9U:find(((pc[7]("zDYRRAVG",(0xa6),3))))or _R9U:find(((pc[7]("VbqWsRtttfRV",(0xc3),6))))
or _R9U:find(((pc[7]("eGccRR",(0x2),3))))or _R9U:find(((pc[7]("GbDWDADW",(0x6a),4))))or _R9U:find(((pc[7]("XYAsAGVAVsqDqWqW",(0xda),6))))or _R9U:find(((pc[7]("zcGYftfcfG",(0x5c),4))))then
return((1<2))
end
return((not(0x0==0x0)))
end
local function _S6FR(_aOQq)
local oOQm=_aOQq
for _wgxK=(0x1f-0x1e),(0x14f-0x149)do
if not oOQm then break end
if oOQm:IsA(((pc[7]("YWfWWAWcVcXzAfVD",(0x82),1))))then return oOQm.Position end
if oOQm:IsA(((pc[7]("cWefeqeXGe",(0xae),2))))then
local _dUznl,_ZOuv=pcall(function()return oOQm:GetPivot().Position end)
if _dUznl and _ZOuv then return _ZOuv end
local vjL4=oOQm.PrimaryPart or oOQm:FindFirstChildWhichIsA(((pc[7]("DfDsfGfsWAYcYYDe",(0x1c),6))))
if vjL4 then return vjL4.Position end
end
if oOQm:IsA(((pc[7]("ztzGGRzfDsfGYsWqWzXs",(0x4a),1))))and oOQm.Parent and oOQm.Parent:IsA(((pc[7]("eqGVzsGXezzRGRGD",(0x31),5))))then
return oOQm.Parent.Position
end
if oOQm:IsA(((pc[7]("zReGcGzbzGDXfAWbWbDAXRXXsYVDsf",(0x38),1))))and oOQm.Parent and oOQm.Parent:IsA(((pc[7]("eszfGqDffWGbDXYR",(0x7c),2))))then
return oOQm.Parent.Position
end
oOQm=oOQm.Parent
end
return nil
end
local function VH3DW(MPnQD,_iSuP)
if not _iSuP or not _iSuP.Parent then return end
if tXbD.Pending[_iSuP]then return end
tXbD.Pending[_iSuP]=(((2-1)==0x1))
task.spawn(function()
local _Eld8=Pt3:FindFirstChild(((pc[7]("cXzcDDffDVYf",(0x5c),1))))
local E7on=_Eld8 and _Eld8:FindFirstChild(((pc[7]("qWRYRebfRYbDqVcqeXeX",(0x95),5))))
local DpmlJ=_Eld8 and _Eld8:FindFirstChild(((pc[7]("tYRfbfRVezbqccbGezeRGe",(0xab),2))))
if E7on then
pcall(function()
if MPnQD==((pc[7]("DWfAWXWWstXWXcVV",(0x81),1)))then
E7on:InvokeServer(((pc[7]("qVbtbqeVGAeVGqGR",(0xd),1))),_iSuP)
elseif MPnQD==((pc[7]("YXAcAVAcVfAzVYXWAbAVXbsfsW",(0x5e),5)))then
if DpmlJ then DpmlJ:FireServer(((pc[7]("fXfRfWDRWYDtWeWAYWYz",(0x51),2))))end
E7on:InvokeServer(((pc[7]("eGztzcGGfqfsGXDGfeWeYsYAAD",(0x1a),6))),_iSuP)
end
end)
end
tXbD.Pending[_iSuP]=nil
end)
end
local function HtJ(aFO5i)
if not tXbD.Enabled then return end
if not aFO5i or not aFO5i.Parent then
tXbD.Cache[aFO5i]=nil
return
end
if not e6l(aFO5i)then return end
local Qtnr=CGuI.Character
local w908=Qtnr and Qtnr:FindFirstChild(((pc[7]("fYRRbAWcfVWc",(0x57),3)) .. (pc[7]("bWbRAAeGDsYz",(0x57),3)) .. (pc[7]("zXeeXsRe",(0x57),3))))
if not w908 then return end
local aopl=_S6FR(aFO5i)
if not aopl then return end
if(aopl-w908.Position).Magnitude>_Txg then return end
VH3DW(((pc[7]("WqWzYbYqYGAfsYAqsRVRsfqWsV",(0xe),2))),aFO5i)
end
local function nrGG(CLI)
if CLI.Name~=((pc[7]("zYGfeqcseAeGcbcXefcqGDGA",(0x20),5)))then return end
tXbD.Cache[CLI]=((1<2))
if tXbD.Enabled then
HtJ(CLI)
end
end
local function _uJI8(v51)
if v51.Name==((pc[7]("WDWsYXYfXqADXsAbAYVfqcse",(0x1c),2)))then
tXbD.Cache[v51]=nil
end
end
local function B4aN()
tXbD.Cache={}
local duo=workspace:FindFirstChild(((pc[7]("qqceADAXAtDetDYs",(0xbc),3))))
if not duo then return end
for _QyhtM,lkWf in ipairs(duo:GetDescendants())do
if lkWf.Name==((pc[7]("WDeszetWDttGcXVbefDseGAf",(0x5a),3)))then
tXbD.Cache[lkWf]=(((0x1+0x0)==0x1))
end
end
end
DwTD:Toggle({
Title=((pc[7]("RfbcqXcXtzRGDcVfXDYRAXfq",(0xaa),1))),
Value=((2<1)),
Callback=function(QSc)
tXbD.Enabled=QSc
if QSc then
if tXbD.HeartbeatConn then tXbD.HeartbeatConn:Disconnect()end
if tXbD.DescAddedConn then tXbD.DescAddedConn:Disconnect()end
if tXbD.DescRemovedConn then tXbD.DescRemovedConn:Disconnect()end
B4aN()
tXbD.DescAddedConn=workspace.DescendantAdded:Connect(nrGG)
tXbD.DescRemovedConn=workspace.DescendantRemoving:Connect(_uJI8)
tXbD.HeartbeatConn=INVO.Heartbeat:Connect(function()
if not tXbD.Enabled then return end
local Xzja=CGuI.Character
local M2P=Xzja and Xzja:FindFirstChild(((pc[7]("WWYfYGXsXYAqVtXA",(0xfa),6)) .. (pc[7]("YWYtYDWtAVARVYXG",(0xfa),6))))
if not M2P then return end
local _I8v=M2P.Position
for XBG9 in pairs(tXbD.Cache)do
if not XBG9.Parent then
tXbD.Cache[XBG9]=nil
else
local s164d=_S6FR(XBG9)
if s164d and(s164d-_I8v).Magnitude<=_Txg then
HtJ(XBG9)
end
end
end
local Gu0=workspace:FindFirstChild(((pc[7]("VfzzYGGeReWRzbqR",(0x1),3))))
local Kbsi=Gu0 and Gu0:FindFirstChild(((pc[7]("zVzDzzfWffDXDsGs",(0x45),6))))
if Kbsi then
for BEb,ys6 in ipairs(Kbsi:GetChildren())do
if ys6.Name==((pc[7]("zezccYcfcq",(0xa5),5)))or ys6.Name==((pc[7]("ezGGzVetzt",(0x39),4)))then
local AQh7v=ys6:FindFirstChild(((pc[7]("WqtGqXtttDVVteGD",(0x3a),3))),((0x0==0x0)))
if AQh7v then
local _P7a=ys6.PrimaryPart or ys6:FindFirstChildWhichIsA(((pc[7]("YWYtYDWtXsAzAAYG",(0xfa),6))))
if _P7a then
if(_P7a.Position-_I8v).Magnitude<=_Txg then
VH3DW(((pc[7]("WAWWYYAAszXAAbXD",(0xdb),5))),AQh7v)
end
else
VH3DW(((pc[7]("eVeeefzfftzfzqzc",(0x35),4))),AQh7v)
end
end
end
end
end
end)
else
if tXbD.HeartbeatConn then
tXbD.HeartbeatConn:Disconnect()
tXbD.HeartbeatConn=nil
end
if tXbD.DescAddedConn then
tXbD.DescAddedConn:Disconnect()
tXbD.DescAddedConn=nil
end
if tXbD.DescRemovedConn then
tXbD.DescRemovedConn:Disconnect()
tXbD.DescRemovedConn=nil
end
tXbD.Pending=setmetatable({},{__mode=((pc[7]("tf",(0xd9),3)))})
tXbD.Cache={}
end
end
})
end)
do
local _jIF=tbl2 or{}
if pc[6](pc[10][2])~=3012904191 then error(0x761e) end
_jIF.HoldTime=((0+0xad)-0xad)
if pc[6](pc[10][3])~=1578964654 then error(0x7f98) end
_jIF.Enabled=(((1+1)==0x1))
_jIF.Conn=nil
local function MCnG()
if(((823*2840+1)%39)>=0x27)then end
for _el3a,_ghRlh in ipairs(workspace:GetDescendants())do
if _ghRlh:IsA(((pc[7]("VfAGXAAGXeXcssVGVDXAVfVfVDstsW",(0xe6),5))))then
_ghRlh.HoldDuration=_jIF.HoldTime
end
end
end
DwTD:Toggle({
Title=((pc[7]("YDAVfWAcYbDqVXqRWqVeVfXD",(0xd2),2))),
Value=((0x0==0x1)),
Callback=function(Hovz0)
_jIF.Enabled=Hovz0
if Hovz0 then
_jIF.HoldTime=(0x39-0x39)
MCnG()
if _jIF.Conn then _jIF.Conn:Disconnect()end
_jIF.Conn=workspace.DescendantAdded:Connect(function(JlAIH)
if JlAIH:IsA(((pc[7]("WGYRXXXtXesVAXVfsWsAqfsqqqqcbA",(0xf3),2))))then
JlAIH.HoldDuration=_jIF.HoldTime
end
end)
else
if _jIF.Conn then _jIF.Conn:Disconnect();_jIF.Conn=nil end
end
end
})
end
DwTD:Paragraph({Title=((pc[7]("RRcAeezsYq",(0x99),3)) .. (pc[7]("AcbWtGqYVc",(0x99),3)) .. (pc[7]("ebzfbRXscz",(0x99),3)) .. (pc[7]("qGRsDq",(0x99),3))),})
if pc[6](pc[10][4])~=3120359110 then error(0xf7ed) end
local UXqU=(((1+1)==0x1))
local n5XX=(0xd*0x2+0x4)
local function umh2a(_bx1AZ)
n5XX=_bx1AZ
if(((1426*3009+5)%31)==0x13)then end
for eAF,_Jor in ipairs(workspace:GetDescendants())do
if _Jor:IsA(((pc[7]("qzYXXbGDAVezeWzqqGAAsbefYsfctf",(0x6a),3))))then _Jor.MaxActivationDistance=n5XX end
end
end
workspace.DescendantAdded:Connect(function(crTV)
task.wait((0.1+0x1-0x1))
if crTV:IsA(((pc[7]("fDYVAqAWsXseVRqWtfqcbeReeqeqzG",(0xa1),1))))and UXqU then crTV.MaxActivationDistance=n5XX end
end)
if pc[6](pc[10][5])~=1322768285 then error(0xe9d4) end
DwTD:Toggle({Title=((pc[7]("DeXtXfYXXzDsXzWsfW",(0xfa),1)) .. (pc[7]("DeVDsVYtsYWRXeYbWb",(0xfa),1))),Value=(((0x1-0x1)==0x2)),Callback=function(WrN)
UXqU=WrN
if WrN then umh2a(((30+0x272)-0x272))end
end})
ElR4K:Paragraph({Title=((pc[7]("tVeVzWRqzYGqbsDsfscYWeGq",(0x7a),4))),})
ElR4K:Paragraph({Title=((pc[7]("WDWeqcYsYzRXVGARbzqcsWec",(0x3),6))),})
ElR4K:Paragraph({Title=((pc[7]("YRXqVVWcXcVbWsYGfYADYzDAXsWbWt",(0x95),5))),})
if pc[6](pc[10][6])~=1401387087 then error(0x8d0f) end
local eKu=((0x0==0x1))
if(((2250*1287+1)%20)==0x0)then end
local jGAq=(((1+1)==0x1))
ElR4K:Toggle({Title=((pc[7]("XcWVYXszDWYesXfVfsVfDADY",(0xac),5))),Value=((0x0==0x1)),Callback=function(s8bRF)jGAq=s8bRF end})
if pc[6](pc[10][1])~=4179007748 then error(0x2507) end
ElR4K:Toggle({Title=((pc[7]("DzVzsVWRXqDeXGDtYsVsGzcYbYcecD",(0xfc),1))),Value=(((0x1-0x1)==0x2)),Callback=function(_Vv8OR)eKu=_Vv8OR end})
ElR4K:Button({
Title=((pc[7]("RRVARfeYstzszGqeeecqRs",(0x6d),2)) .. (pc[7]("RXefsDeczWqRcAGWteGR",(0x6d),2))),
Callback=function()
local cL6w=CGuI.Character
local tF7S=cL6w and cL6w:FindFirstChild(((pc[7]("GYfqDtGA",(0x4a),6)) .. (pc[7]("GVfXDYDb",(0x4a),6)) .. (pc[7]("fVfRDYGG",(0x4a),6)) .. (pc[7]("fVfefAGe",(0x4a),6))))
if tF7S then
tF7S.CFrame=CFrame.new(-(1570.57+0x0),-(337.08+0x1-0x1),(1268.78*1.0))
wBaw:Notify({Title=((pc[7]("qctXfVcVzbDc",(0xbf),6))),Content=((pc[7]("ebfzDqzbDqYtGAVYVsfAVbXX",(0xbc),4)) .. (pc[7]("etWRYtzqXtWqGtAeVYfXVGXG",(0xbc),4))),Duration=(0x15c-0x15a)})
end
end
})
if pc[6](pc[10][2])~=3012904191 then error(0x97b1) end
local wReCR={range=(0x565-0x17d),delay=(0.05+0x1-0x1),teleport=(((1+1)==0x1))}
_G.PoliceSettings=wReCR
if pc[6](pc[10][3])~=1578964654 then error(0xbfaa) end
task.spawn(function()
while((0x0==0x0))do
if wReCR.teleport then
local wRO=CGuI.Character
local wQl=wRO and wRO:FindFirstChild(((pc[7]("fqXqAsAV",(0xde),5)) .. (pc[7]("WzAWAYAY",(0xde),5)) .. (pc[7]("DWAWAAXY",(0xde),5)) .. (pc[7]("DfAcXqXY",(0xde),5))))
if wQl then
local iQUq,r4je=nil,nil
for NoQxG,MAt0 in ipairs(XPQ:GetPlayers())do
if MAt0~=CGuI and MAt0.Character then
local YS7=((0x0==0x1))
if(MAt0:GetAttribute(((pc[7]("ftDsfeWAXAYXYRYWYGAYVX",(0x3d),2))))or(0x123-0x123))>(0xeb-0xeb)then YS7=(((0x1+0x0)==0x1))end
if YS7 then
local _zUXn=MAt0.Character:FindFirstChild(((pc[7]("GccXcYcR",(0x24),5)) .. (pc[7]("eRezcscG",(0x24),5)) .. (pc[7]("zVezcDeG",(0x24),5)) .. (pc[7]("zXefeceG",(0x24),5))))
if _zUXn then
local FIFd2=(_zUXn.Position-wQl.Position).Magnitude
if FIFd2<=wReCR.range and(not r4je or FIFd2<r4je)then
iQUq=_zUXn
r4je=FIFd2
end
end
end
end
end
if iQUq then wQl.CFrame=iQUq.CFrame+Vector3.new((0x2a3-0x2a3),(0x15-0x12),(0x27d-0x27d))end
end
end
task.wait(wReCR.delay)
end
end)
if pc[6](pc[10][4])~=3120359110 then error(0xdbe1) end
ElR4K:Toggle({Title=((pc[7]("AbcDRYVecebXseRR",(0x3f),4)) .. (pc[7]("RYAGceeDVzeccssG",(0x3f),4)) .. (pc[7]("qsbGVVcXRzssbYbf",(0x3f),4))),Value=((2<1)),Callback=function(shk)wReCR.teleport=shk end})
if(((3985*3531+5)%16)==0x5)then end
ElR4K:Toggle({Title=((pc[7]("DYsVVbWWsssbYDstRDXfsVRA",(0xf5),4))),Value=((not(0x0==0x0))),Callback=function(fH2)wReCR.combatCheck=fH2 end})
if pc[6](pc[10][5])~=1322768285 then error(0xda5e) end
ElR4K:Slider({Title=((pc[7]("cDWWYfeYWWfz",(0xa5),4))),Value={Min=(0x10e-0x104),Max=(0x43f-0x57),Default=((1000+0x270)-0x270)},Step=(0x96-0x91),Callback=function(wsl)wReCR.range=wsl end})
ElR4K:Slider({Title=((pc[7]("fffGVsYbWsqW",(0x5e),6))),Value={Min=(0.01*1.0),Max=(0x2*0x1+0x1),Default=(0.05*1.0)},Step=(0.01+0x1-0x1),Callback=function(X1Ign)wReCR.delay=X1Ign end})
if(((3538*3885+6)%71)==0x39)then end
local VK7jk=((not(0x0==0x0)))
if pc[6](pc[10][6])~=1401387087 then error(0xb560) end
local vxV=(0x144-0x126)
if(((2409*4050+6)%44)==0x9)then end
local HUmM=(0.1*1.0)
if pc[6](pc[10][1])~=4179007748 then error(0x37c7) end
NVfz:Paragraph({Title=((pc[7]("tqRfAVqtttVcbDeVqWcXzztX",(0x7c),2))),})
if(((622*434+6)%57)==0x2b)then end
NVfz:Toggle({Title=((pc[7]("qVzccWqfzqGsbRzbzebXcVeR",(0x47),5))),Value=(((0x1-0x1)==0x2)),Callback=function(OI3TR)VK7jk=OI3TR end})
if(((924*1741+6)%73)==0x1b)then end
NVfz:Paragraph({Title=((pc[7]("qYzAzYRAtsRbGzqAAVDssVAt",(0x8b),1))),})
NVfz:Button({
Title=((pc[7]("ecqRtccRqqRXVbsscV",(0xe2),5)) .. (pc[7]("bqtfeXbRbeccRRRV",(0xe2),5))),
Callback=function()
local _I0CHs=Pt3:FindFirstChild(((pc[7]("VAXGsfsGsstY",(0xbb),1))))and Pt3.Remote:FindFirstChild(((pc[7]("RXqbbbbXRAcDzfzczWDc",(0xfe),1))))
if _I0CHs then
local _Ev7=pcall(function()_I0CHs:InvokeServer(((pc[7]("VAVVszsctW",(0xd7),6)) .. (pc[7]("VqsAsYVttW",(0xd7),6)) .. (pc[7]("VXsqssqAqA",(0xd7),6)) .. (pc[7]("sWsYqbVt",(0xd7),6))),((pc[7]("fsfGDsDsGezfDeDG",(0x25),6)) .. (pc[7]("fsfAGfczDbWtfRGW",(0x25),6))))end)
if _Ev7 then wBaw:Notify({Title=((pc[7]("zRXqDzGsXGXtfqVqAqDXszXt",(0xcb),4))),Content=((pc[7]("XcWXWfVXefzRbccAefeVRcqV",(0x4a),1))),Duration=(0x3*0x1+0x0)})
else wBaw:Notify({Title=((pc[7]("tseqsRcRzVtWeGGDRAeqfzbc",(0x57),2))),Content=((pc[7]("fVVfsWYcsWAzYAVtsbWGsfVX",(0xd),5)) .. (pc[7]("fRsfVbYGsAAYYVAWVGWWstAW",(0xd),5)) .. (pc[7]("fsAVADYzXcAsYtAAAAWYsqXc",(0xd),5))),Duration=(0x2d-0x2a)})end
else wBaw:Notify({Title=((pc[7]("beRfVDzqbeRA",(0x4),3))),Content=((pc[7]("YVsfVWWcVWXzWADt",(0x95),5)) .. (pc[7]("VYWssqVcWzVcssAb",(0x95),5)) .. (pc[7]("sDXGWRAVVYWAAcYf",(0x95),5)) .. (pc[7]("YsXAVeWcAGVb",(0x95),5))),Duration=(0x5a-0x57)})end
end
})
if(((1088*1428+3)%21)==0x13)then end
NVfz:Paragraph({Title=((pc[7]("bbzbtDttfbcbGfWDGAeeYGfbWqAq",(0x84),6)) .. (pc[7]("bebzGzcbbtDbccceYqeqfWAWfD",(0x84),6))),})
local _ApD=(((0x1-0x1)==0x2))
if pc[6](pc[10][2])~=3012904191 then error(0xd852) end
local XQ82M=(((0x1-0x1)==0x2))
local dcZ7=((0x0==0x1))
if pc[6](pc[10][3])~=1578964654 then error(0x806c) end
local bCP=(((1+1)==0x1))
if pc[6](pc[10][4])~=3120359110 then error(0xf85d) end
local PmI=((not(0x0==0x0)))
if pc[6](pc[10][5])~=1322768285 then error(0x3b60) end
local _N3F=(0x2bc-0x2a3)
NVfz:Toggle({
Title=((pc[7]("YAseDcXzDWWfVVctcqbWczcfec",(0x22),1)) .. (pc[7]("sDXYAGWzDYVbYRcGAtVbszRAqG",(0x22),1)) .. (pc[7]("sAWsfzWWsbDAfVtWzVGWRbzGqW",(0x22),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_WlF)
_ApD=_WlF
if _WlF then
task.spawn(function()
while _ApD and not tCa8 do
local _AmOk7=CGuI.Character and CGuI.Character:FindFirstChild(((pc[7]("qDYqVYtRsAtcVVtc",(0xe7),3)) .. (pc[7]("qfqtqYstWXbccsYe",(0xe7),3))))
if _AmOk7 then
for vGD,WV4Uz in ipairs(XPQ:GetPlayers())do
if WV4Uz~=CGuI and WV4Uz.Character then
local RIy=WV4Uz.Character:FindFirstChildOfClass(((pc[7]("bDbYbXbcefcbcRGz",(0xb2),2))))
local _kc40I=WV4Uz.Character:FindFirstChild(((pc[7]("AXWcYtXRXWXV",(0x98),4)) .. (pc[7]("YYYeAXYcXDXD",(0x98),4)) .. (pc[7]("XcXfYXYs",(0x98),4))))
if RIy and RIy.Health<(0x190-0x12c)and _kc40I then _AmOk7.CFrame=_kc40I.CFrame+Vector3.new((0x118-0x118),(0x85-0x82),(0x130-0x130));break end
end
end
end
task.wait((0.1*1.0))
end
end)
end
end
})
NVfz:Toggle({
Title=((pc[7]("XVDRfWVXYfXese",(0x5f),6)) .. (pc[7]("fYAYGAGeVGWGAX",(0x5f),6)) .. (pc[7]("DcWYAqfcfesqDq",(0x5f),6)) .. (pc[7]("fbGtAbfDWfsVcq",(0x5f),6)) .. (pc[7]("YcYese",(0x5f),6))),
Value=((not(0x0==0x0))),
Callback=function(lla)
XQ82M=lla
if lla then
task.spawn(function()
while XQ82M and not tCa8 do
local zGKDY=CGuI.Character and CGuI.Character:FindFirstChild(((pc[7]("RstsbqRteAcDcqGf",(0x3),1)) .. (pc[7]("beqebRbczbcGeYzf",(0x3),1))))
if zGKDY then
for uBk,gVG in ipairs(XPQ:GetPlayers())do
if gVG~=CGuI and gVG.Character then
local f5sM=gVG.Character:FindFirstChildOfClass(((pc[7]("YtDDYRWbAYAGXRsW",(0x81),1))))
local sNRjY=gVG.Character:FindFirstChild(((pc[7]("RftfqGbzbWbVbGbs",(0x8a),5)) .. (pc[7]("bRqRqeRbqcbqRXRs",(0x8a),5))))
if f5sM and f5sM.Health<=(0x0-0x0)and sNRjY then zGKDY.CFrame=sNRjY.CFrame+Vector3.new(((0+0x1c1)-0x1c1),((3+0x350)-0x350),(0x307-0x307));break end
end
end
end
task.wait((0.1*1.0))
end
end)
end
end
})
if(((3476*3262+1)%57)>=0x39)then end
NVfz:Toggle({Title=((pc[7]("tsAAGezqfDRYWcte",(0x2c),3)) .. (pc[7]("fDYWfeseWARDWtcb",(0x2c),3)) .. (pc[7]("esVWqtGbqXYAAzAR",(0x2c),3)) .. (pc[7]("tcctDDzDXGRe",(0x2c),3))),Value=(((0x1-0x1)==0x2)),Callback=function(JwLj)dcZ7=JwLj end})
NVfz:Toggle({Title=((pc[7]("AsDzDXVqcYeWqceqcReb",(0x3f),1)) .. (pc[7]("fRDAsGYczztbGecsRGqW",(0x3f),1)) .. (pc[7]("YzXDfYfqtqGcccbezAqq",(0x3f),1))),Value=((2<1)),Callback=function(_e3aQO)bCP=_e3aQO end})
NVfz:Toggle({Title=((pc[7]("AYYcDRXtDVfsXeWDDGsWfDDD",(0x23),5)) .. (pc[7]("AzfcWDXRYfWYXYWGYsszYVWY",(0x23),5))),Value=((0x0==0x1)),Callback=function(GN2U7)PmI=GN2U7 end})
if pc[6](pc[10][6])~=1401387087 then error(0xd386) end
task.spawn(function()
while not tCa8 do
task.wait(HUmM)
if VK7jk then
local Rq87x=CGuI.Character
local _xIuH=Rq87x and Rq87x:FindFirstChild(((pc[7]("YYWzWeVD",(0x4f),2)) .. (pc[7]("YfYWYYYb",(0x4f),2)) .. (pc[7]("WfWcYYAs",(0x4f),2)) .. (pc[7]("WfWtXDAt",(0x4f),2))))
local Eqh=Rq87x and Rq87x:FindFirstChild(((pc[7]("zWcAfWfX",(0x40),6)) .. (pc[7]("DfDqWfWf",(0x40),6)) .. (pc[7]("fffzzGes",(0x40),6)) .. (pc[7]("DffzGtes",(0x40),6))))
if _xIuH and Eqh then
for AbHxY,rsa in ipairs(XPQ:GetPlayers())do
if rsa~=CGuI and rsa.Character then
local _ixkcI=rsa.Character:FindFirstChildOfClass(((pc[7]("YVfzDADXDcfffAfe",(0xbf),5))))
local qyb=rsa.Character:FindFirstChild(((pc[7]("DbGYffDDftfeDqWW",(0x5f),4)) .. (pc[7]("DDGtGzGzWsDbfGDW",(0x5f),4))))
if _ixkcI and _ixkcI.Health<_ixkcI.MaxHealth and qyb then
local _jcAW9=(qyb.Position-_xIuH.Position).Magnitude
if _jcAW9<=vxV then
for _S9k,_lloE in ipairs(rsa.Character:GetDescendants())do
if _lloE:IsA(((pc[7]("XRsGVGqbqGbXRAcbcbGAzRzXDYfDDf",(0xd8),1))))then
_lloE.HoldDuration=(0x0-0x0)
pcall(function()fireproximityprompt(_lloE)end)
end
end
for VS2qA,UxE in ipairs(Rq87x:GetDescendants())do
if UxE:IsA(((pc[7]("AXVfVeGtXXbWtcDqWAeDceWqGAsfRz",(0x54),3))))then
UxE.HoldDuration=(0x32e-0x32e)
pcall(function()fireproximityprompt(UxE)end)
end
end
end
end
end
end
end
end
end
end)
task.spawn(function()
while not tCa8 do
if jGAq then
local JA6cS=CGuI.Character
local zbo=JA6cS and JA6cS:FindFirstChild(((pc[7]("XYDbWqYtYDYA",(0x87),4)) .. (pc[7]("WWWcXYWbYfYf",(0x87),4)) .. (pc[7]("YbWGWYWV",(0x87),4))))
if zbo then
for _O5X,Myl in ipairs(XPQ:GetPlayers())do
if Myl~=CGuI and Myl.Character then
local rj8N=Myl.Character:FindFirstChildOfClass(((pc[7]("XeAbVRsWVzqYtXsf",(0xcf),6))))
local _jbi=Myl.Character:FindFirstChild(((pc[7]("qcRXeGeG",(0x9c),5))))
if rj8N and _jbi and(_jbi.Position-zbo.Position).Magnitude<(0x1fe-0x1ef)then
for seUAd,l1E1R in ipairs(Myl.Character:GetDescendants())do
if l1E1R:IsA(((pc[7]("bXbGctczeWGbetzAGsGRfAGefeDDYR",(0x6e),2))))then
l1E1R.HoldDuration=(0x1ac-0x1ac)
pcall(function()fireproximityprompt(l1E1R)end)
end
end
local LKs=Pt3:FindFirstChild(((pc[7]("eYzbzGGVGsze",(0x5c),6))))and Pt3.Remote:FindFirstChild(((pc[7]("RRtbtAqqqbttRztfqcbc",(0x1),5))))
if LKs then
task.spawn(function()pcall(function()LKs:InvokeServer(((pc[7]("YtXAYeXcAWXAAtAz",(0x9d),4))),Myl,(((1+1)==0x1)))end)end)
task.wait((0.1*1.0))
end
end
end
end
end
end
task.wait((0.05+0x1-0x1))
end
end)
if pc[6](pc[10][1])~=4179007748 then error(0xf1b6) end
task.spawn(function()
while((not(0x1==0x0)))do
task.wait((0.1+0x1-0x1))
if eKu then
local oaEjF=CGuI.Character
local usF4P=oaEjF and oaEjF:FindFirstChild(((pc[7]("qAYqDzWf",(0x5b),3)) .. (pc[7]("eAsqbGXW",(0x5b),3)) .. (pc[7]("eXDqbGqD",(0x5b),3)) .. (pc[7]("eXctAGRD",(0x5b),3))))
if usF4P then
for _u4z7,M6OQk in ipairs(XPQ:GetPlayers())do
if M6OQk~=CGuI and M6OQk.Character then
local OHmr6=M6OQk.Character:FindFirstChildOfClass(((pc[7]("YGXeAcVXVfsAqVVW",(0xdd),6))))
local F5p=M6OQk.Character:FindFirstChild(((pc[7]("AbVDVzAR",(0xe5),6))))
if OHmr6 and OHmr6.Health>(0x305-0x305)and F5p and(F5p.Position-usF4P.Position).Magnitude<(0x2*0x2+0xb)then
local _Gz1c=Pt3:FindFirstChild(((pc[7]("sttDtAtctetY",(0xb6),6))))and Pt3.Remote:FindFirstChild(((pc[7]("fVWAAeAVXsVsXzqzqfqW",(0x9c),1))))
if _Gz1c then
task.spawn(function()pcall(function()_Gz1c:InvokeServer(((pc[7]("sbVqsbsRVfsbAcVAVssRVAqG",(0xef),5))),((pc[7]("fsXbAzsRVDsDteqG",(0xac),1))),M6OQk)end)end)
task.wait((0.1+0x0))
end
end
end
end
end
end
end
end)
local eDWS=(0x15e-0x13b)
if(((1274*211+1)%72)==0x45)then end
local _GRe={enabled=((0x0==0x1)),hrp=nil,hum=nil,microThread=nil,healthThread=nil,diedConn=nil,targetPos=nil,lastTime=(0x2e9-0x2e9)}
local _I73B={active=(((0x1-0x1)==0x2)),head=nil,hrp=nil,hum=nil,rayLength=(3.5+0x1-0x1),rayCount=(0x2b0-0x2ac),verticalLayers=(0xb4-0xb2)}
if(((2565*3139+1)%42)==0xb)then end
local acs3Z
task.spawn(function()pcall(function()local _IAOnl=CGuI.PlayerScripts:FindFirstChild(((pc[7]("YeXeAGAsVbAWqfscttqRtzqb",(0xbc),6))));if _IAOnl then acs3Z=require(_IAOnl):GetControls()end end)end)
local function _VQxL()
local _fIYW=CGuI.Character
if not _fIYW then _GRe.hrp=nil;_GRe.hum=nil;_I73B.hrp=nil;_I73B.head=nil;_I73B.hum=nil;return end
_GRe.hrp=_fIYW:FindFirstChild(((pc[7]("AVVzsAsX",(0xef),5)) .. (pc[7]("sfsXsDsD",(0xef),5)) .. (pc[7]("XcsXssVD",(0xef),5)) .. (pc[7]("XzsRVRVD",(0xef),5))))
_GRe.hum=_fIYW:FindFirstChildOfClass(((pc[7]("WRWRYDYqYqYcYtWt",(0x4d),5))))
if(((3381*3926+4)%44)>=0x2c)then end
_I73B.hrp=_GRe.hrp
_I73B.head=_fIYW:FindFirstChild(((pc[7]("YDDtWWWX",(0x75),4))))
if(((3529*2769+4)%81)>=0x51)then end
_I73B.hum=_GRe.hum
end
local function vfG()
if pc[6](pc[10][2])~=3012904191 then error(0xcac8) end
local _J5bU=_I73B.hrp
if not _J5bU then return((2<1))end
if pc[6](pc[10][3])~=1578964654 then error(0xab1d) end
local y4r=_J5bU.Position
local BrHx0=RaycastParams.new()
if pc[6](pc[10][4])~=3120359110 then error(0x5933) end
BrHx0.FilterType=Enum.RaycastFilterType.Blacklist
BrHx0.FilterDescendantsInstances={CGuI.Character}
for RsdE=((1+0x10d)-0x10d),_I73B.rayCount do
local Z5s=(RsdE/_I73B.rayCount)*(0x57-0x55)*math.pi
local _gfu,reTx=math.cos(Z5s),math.sin(Z5s)
if(((1503*103+5)%79)==0x3e)then end
for Wq6=-(_I73B.verticalLayers-(0xf2-0xf1))//((2+0x1d0)-0x1d0),(_I73B.verticalLayers-(0x17a-0x179))//(0x377-0x375)do
local bZOOm=Vector3.new(_gfu,Wq6*(0.5*1.0),reTx).Unit
if pc[6](pc[10][5])~=1322768285 then error(0x2116) end
local txF=workspace:Raycast(y4r,bZOOm*_I73B.rayLength,BrHx0)
if(((3661*2877+4)%47)==0x1b)then end
if txF and txF.Instance and txF.Instance.CanCollide and txF.Instance.Transparency<(0.9+0x0)then return(((0x1+0x0)==0x1))end
end
end
return((2<1))
end
if pc[6](pc[10][6])~=1401387087 then error(0xf999) end
local function _Sb9m()
if _I73B.active then return end
if not _I73B.head or not _I73B.hrp or not _I73B.hum then return end
_I73B.head.Anchored=((0x0==0x0));_I73B.hum.PlatformStand=((0x0==0x0));_I73B.active=((0x0==0x0))
end
if pc[6](pc[10][1])~=4179007748 then error(0x1f91) end
local function TQQ()
if not _I73B.active then return end
if _I73B.head and _I73B.hum then _I73B.head.Anchored=(((1+1)==0x1));_I73B.hum.PlatformStand=((0x0==0x1))end
_I73B.active=((not(0x0==0x0)))
end
local function tdbRO()
if(((2629*1736+6)%52)==0x16)then end
_GRe.targetPos=_GRe.hrp.Position
_GRe.lastTime=tick()
if pc[6](pc[10][2])~=3012904191 then error(0x7869) end
while _GRe.enabled do
local XFq4=tick()
if(((671*2855+5)%91)>=0x5b)then end
local sOveO=XFq4-_GRe.lastTime
if(((407*3311+6)%24)==0x2)then end
_GRe.lastTime=XFq4
if(((1028*96+4)%72)>=0x48)then end
if not _GRe.hrp or not _GRe.hrp.Parent then break end
if pc[6](pc[10][3])~=1578964654 then error(0xe175) end
local _yaOc=vfG()
if pc[6](pc[10][4])~=3120359110 then error(0x28d9) end
if _yaOc and not _I73B.active then _Sb9m()elseif not _yaOc and _I73B.active then TQQ()end
local oP8K
if(((1339*521+5)%91)==0x1d)then end
if acs3Z then
local N5sFH=acs3Z:GetMoveVector()
if pc[6](pc[10][5])~=1322768285 then error(0xb151) end
local _vUNKu=workspace.CurrentCamera.CFrame
oP8K=(_vUNKu.LookVector*-N5sFH.Z)+(_vUNKu.RightVector*N5sFH.X)
else oP8K=(_GRe.hum and _GRe.hum.MoveDirection)or Vector3.zero end
if(((4071*146+1)%63)>=0x3f)then end
local PcsT=(0x308-0x308)
if(((3140*2839+5)%52)==0x2d)then end
if _GXCKY:IsKeyDown(Enum.KeyCode.Space)then PcsT=(0x252-0x251)
elseif _GXCKY:IsKeyDown(Enum.KeyCode.LeftControl)then PcsT=(pc[9])({11,1,12},{(0x37b-0x37a)})end
_GRe.targetPos=_GRe.targetPos+(oP8K+Vector3.new((0x291-0x291),PcsT,(0x0-0x0)))*eDWS*sOveO
local _d0oPu=_GRe.hrp.Position
local _Gel=_GRe.targetPos-_d0oPu
if(((3298*2078+3)%57)==0x1c)then end
local _G2Ft=_Gel.Magnitude
if pc[6](pc[10][6])~=1401387087 then error(0x683c) end
if _G2Ft>(0x121-0x121)then
local u5K=math.ceil(_G2Ft/(0x5*0x2+0x0))
if(((999*2025+6)%14)==0x2)then end
local Ojwce=(pc[9])({19,1,19,2,1},{},_Gel,u5K)
for YN1=(0x2a3-0x2a2),u5K do
if not _GRe.enabled then break end
if pc[6](pc[10][1])~=4179007748 then error(0xb266) end
_d0oPu=(pc[9])({19,1,19,2,7},{},_d0oPu,Ojwce)
_GRe.hrp.CFrame=CFrame.new(_d0oPu)*_GRe.hrp.CFrame.Rotation
if(((3115*776+2)%22)==0x3)then end
_GRe.hrp.Velocity=Vector3.zero
end
else
_GRe.hrp.CFrame=CFrame.new(_GRe.targetPos)*_GRe.hrp.CFrame.Rotation
_GRe.hrp.Velocity=Vector3.zero
end
if _GRe.hum then _GRe.hum:ChangeState(Enum.HumanoidStateType.Climbing)end
INVO.Heartbeat:Wait()
end
end
if pc[6](pc[10][2])~=3012904191 then error(0x3b70) end
local function _CQT()
while _GRe.enabled do
if _GRe.hum and _GRe.hum.Health<=(0x0-0x0)then _GRe.hum.Health=_GRe.hum.MaxHealth end
task.wait((0.1+0x1-0x1))
end
end
local function VaL()
if pc[6](pc[10][3])~=1578964654 then error(0xb988) end
if _GRe.enabled then return end
if pc[6](pc[10][4])~=3120359110 then error(0x7712) end
_VQxL()
if not _GRe.hrp or not _GRe.hum then return end
if pc[6](pc[10][5])~=1322768285 then error(0xeb1d) end
_GRe.enabled=((1<2))
_GRe.hum:ChangeState(Enum.HumanoidStateType.Climbing)
if(((3024*1911+6)%53)==0x21)then end
_GRe.microThread=task.spawn(tdbRO)
_GRe.healthThread=task.spawn(_CQT)
if(((1587*1082+6)%87)==0x43)then end
_GRe.diedConn=_GRe.hum.Died:Connect(function()if _GRe.hum and _GRe.enabled then _GRe.hum.Health=_GRe.hum.MaxHealth;_GRe.hum:ChangeState(Enum.HumanoidStateType.Running)end end)
end
local function _qNi()
_GRe.enabled=((0x0==0x1))
TQQ()
if(((1297*3829+3)%13)==0x6)then end
if _GRe.microThread then task.cancel(_GRe.microThread);_GRe.microThread=nil end
if(((655*1094+1)%55)==0x22)then end
if _GRe.healthThread then task.cancel(_GRe.healthThread);_GRe.healthThread=nil end
if pc[6](pc[10][6])~=1401387087 then error(0x7601) end
if _GRe.diedConn then _GRe.diedConn:Disconnect();_GRe.diedConn=nil end
if(((1017*1908+2)%26)>=0x1a)then end
if _GRe.hum then _GRe.hum:ChangeState(Enum.HumanoidStateType.Running)end
end
CGuI.CharacterAdded:Connect(function()if _GRe.enabled then _qNi();task.wait((0.2+0x0));VaL()end end)
_GGz:Paragraph({Title=((pc[7]("VVAqDqVtVbWc",(0xe3),2))),})
_GGz:Toggle({Title=((pc[7]("bbsbccczqG",(0x80),2)) .. (pc[7]("sAebRzqWzc",(0x80),2)) .. (pc[7]("eARXqWecbe",(0x80),2)) .. (pc[7]("zDbAqt",(0x80),2))),Value=((0x0==0x1)),Callback=function(Sfro)if Sfro then VaL()else _qNi()end end})
if pc[6](pc[10][1])~=4179007748 then error(0x7640) end
_GGz:Slider({Title=((pc[7]("qfcbeAtfecGVtzfcGWbDzDGR",(0x65),4))),Step=((1+0x44)-0x44),Value={Min=(0xf0-0xe6),Max=(0x3ef8-0x3c8c),Default=(0x35-0x12)},Callback=function(NEJ7)eDWS=NEJ7 end})
_GGz:Paragraph({Title=((pc[7]("RcGDzWbtWsfe",(0x8f),4))),})
local tPTkg,KJ5v8=(((1+1)==0x1)),(0x36a-0x356)
_GGz:Toggle({Title=((pc[7]("eRcXYVDDfVXGWRfzVtYRAXqW",(0x59),6)) .. (pc[7]("cXffYceeDzAffVYAVRDXADqe",(0x59),6))),Value=((2<1)),Callback=function(_nFJ8z)tPTkg=_nFJ8z end})
if(((1553*3186+6)%35)>=0x23)then end
_GGz:Slider({Title=((pc[7]("WYfesGARXGtq",(0x46),6))),Step=(0x358-0x357),Value={Min=((5+0x2b2)-0x2b2),Max=(0x15ae-0x1518),Default=(0x14*0x1+0x0)},Callback=function(V6Mz)KJ5v8=V6Mz end})
if(((2741*491+2)%95)==0x32)then end
INVO.Heartbeat:Connect(function(AIE)
if not tPTkg then return end
local JtEN=CGuI.Character
local _qM7Kv=JtEN and JtEN:FindFirstChildOfClass(((pc[7]("VzscqbtYqGRXbAtD",(0xae),6))))
local _UXBL=JtEN and JtEN:FindFirstChild(((pc[7]("zRzfzADRfffz",(0x50),1)) .. (pc[7]("cbGDeRDXfDDA",(0x50),1)) .. (pc[7]("GWGXGRfG",(0x50),1))))
if _qM7Kv and _UXBL and _qM7Kv.MoveDirection.Magnitude>(0x1d-0x1d)then _UXBL.CFrame=_UXBL.CFrame+_qM7Kv.MoveDirection*KJ5v8*AIE end
end)
if pc[6](pc[10][2])~=3012904191 then error(0x91dc) end
ir6H:Paragraph({Title=((pc[7]("VGbcbAszcsbzqzzzeztRfXcG",(0x51),4))),})
if(((1727*3789+2)%57)==0x30)then end
ir6H:Toggle({Title=((pc[7]("sYYqfXtDeqGDRqGfbscGtttY",(0x57),1))),Value=((not(0x0==0x0))),Callback=function(KpKu)
if not KpKu then return end
local function ItWY()
for xndC,_Tzh6h in pairs(getgc(((0x0==0x0))))do
if type(_Tzh6h)==((pc[7]("XzXzAGVsAb",(0x29),2)))then
if rawget(_Tzh6h,((pc[7]("YqDVDzfbVYsAAfAGXsbY",(0x87),1))))then rawset(_Tzh6h,((pc[7]("bbReRetfqqqVtbtctXqq",(0x8a),5))),(0x41-0x3f))end
if rawget(_Tzh6h,((pc[7]("XRAVVD",(0xe8),6))))then rawset(_Tzh6h,((pc[7]("ARVDVt",(0xa8),4))),math.huge)end
if rawget(_Tzh6h,((pc[7]("GcGXGGzzzbzc",(0x22),5))))then rawset(_Tzh6h,((pc[7]("zYzbzXGAGXGb",(0x23),4))),math.huge)end
end
end
end
ItWY()
local vDQg=CGuI.Character
if vDQg then local _la3=vDQg:FindFirstChildOfClass(((pc[7]("czfcfDYzYcWRADXG",(0x6c),1))));if _la3 then _la3.Died:Connect(ItWY)end end
wBaw:Notify({Title=((pc[7]("WfVDfYAYVGDbAGsAYfsVsVXX",(0xce),2))),Content=((pc[7]("bYzRWfcAGffteX",(0x97),4)) .. (pc[7]("zbDcbcWRDfcGfW",(0x97),4)) .. (pc[7]("ztbtDDfbctDGYD",(0x97),4))),Duration=(0x1a1-0x19e)})
end})
local _C2cj=((not(0x0==0x0)))
ir6H:Toggle({Title=((pc[7]("GfztqsttteRfbcGAbeefzqWV",(0xb7),3))),Value=((0x0==0x1)),Callback=function(_LF0l)_C2cj=_LF0l end})
if(((1821*2171+6)%66)==0x1d)then end
task.spawn(function()
while not tCa8 do
if _C2cj then
local OAs=MPCE2:FindFirstChild(((pc[7]("stAtVAAtVGsWVVsRsWsV",(0xb8),4))))and MPCE2.Characters:FindFirstChild(CGuI.Name)
if OAs then
for _CZo,_m4EN in ipairs(OAs:GetChildren())do
local _sFd=_m4EN:FindFirstChild(((pc[7]("YYYzXXAAAGYc",(0xfe),6))))
if _sFd then
local _GhW=_sFd:FindFirstChild(((pc[7]("AtAAqDYG",(0xd4),3))))
local _brgFM=_sFd:FindFirstChild(((pc[7]("YGWtWtXDYbVbXXXtXc",(0x8f),4))))
if _GhW then _GhW.Value=math.huge end
if _brgFM then _brgFM.Value=math.huge end
end
end
end
end
INVO.Heartbeat:Wait()
end
end)
ir6H:Paragraph({Title=((pc[7]("zRAfYWGRXqVs",(0xce),4))),})
local ETZy,rlDW,viQS,acJIH,dLR9m,_X1H=((2<1)),((150+0x93)-0x93),((0x0==0x0)),((0x0==0x0)),nil,nil
local function BsP()
if(((2887*1505+1)%96)==0x43)then end
if dLR9m then return end
dLR9m=Instance.new(((pc[7]("XDVcszVcVYVeXsqqtY",(0xf5),5))))
if(((1089*2654+6)%96)==0x23)then end
dLR9m.Name=((pc[7]("eXYbYWWDYRWbsGVYXt",(0x6b),1)))
dLR9m.ResetOnSpawn=((0x0==0x1))
dLR9m.IgnoreGuiInset=((1<2))
dLR9m.Parent=CGuI:WaitForChild(((pc[7]("YDWcVDYeADXXVYAGqW",(0x26),2))))
if pc[6](pc[10][3])~=1578964654 then error(0x2735) end
_X1H=Instance.new(((pc[7]("GsfqfADGGc",(0x41),6))))
if(((1343*67+2)%64)>=0x40)then end
_X1H.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x1-0x1))
_X1H.Position=UDim2.fromScale((0.5+0x0),(0.5+0x0))
_X1H.BackgroundTransparency=(0x146-0x145)
if(((251*2611+6)%24)==0x6)then end
_X1H.Parent=dLR9m
local _Iaj=Instance.new(((pc[7]("zXzAzqzcGDDtWRWA",(0x7e),2))))
if pc[6](pc[10][4])~=3120359110 then error(0xa3e3) end
_Iaj.Thickness=(1.5+0x0)
_Iaj.Color=Color3.fromRGB((0x17*0x2+0xd1),(0x5f*0x2+0x41),(0x2d1-0x1d2))
if(((354*2451+5)%34)>=0x22)then end
_Iaj.Transparency=(0.4+0x1-0x1)
if pc[6](pc[10][5])~=1322768285 then error(0x7b12) end
_Iaj.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2220*2820+5)%59)==0x2e)then end
_Iaj.Parent=_X1H
if(((194*1531+4)%84)==0x2b)then end
local uOfe0=Instance.new(((pc[7]("tfbVzGDARebfYtqY",(0x29),3))))
if(((2032*1743+6)%97)>=0x61)then end
uOfe0.CornerRadius=UDim.new((0xef-0xee),(0x264-0x264))
uOfe0.Parent=_X1H
end
if(((85*3892+2)%86)==0x52)then end
INVO.RenderStepped:Connect(function()
if not ETZy then if dLR9m then dLR9m.Enabled=(((0x1-0x1)==0x2))end;return end
BsP()
dLR9m.Enabled=(((0x1+0x0)==0x1))
_X1H.Size=UDim2.fromOffset(rlDW*(0x32-0x30),rlDW*(0x8-0x6))
local Ifs=workspace.CurrentCamera
if not Ifs then return end
local _DIsfO=Vector2.new(Ifs.ViewportSize.X/(0x277-0x275),Ifs.ViewportSize.Y/(0x305-0x303))
local _onR,_o7ye0=nil,rlDW
for OUz3,oYHm in ipairs(XPQ:GetPlayers())do
if oYHm~=CGuI and oYHm.Character then
local ziXPT=oYHm.Character:FindFirstChildOfClass(((pc[7]("ztzGbAzbcDssYcbD",(0xca),3))))
local kiK=oYHm.Character:FindFirstChild(((pc[7]("sDGGcect",(0xb2),3))))
if ziXPT and ziXPT.Health>(0xac-0xac)and kiK and not(viQS and oYHm.Team and CGuI.Team and oYHm.Team==CGuI.Team)then
local _VoR,u9eV=Ifs:WorldToViewportPoint(kiK.Position)
if u9eV then
local _Gy4=(Vector2.new(_VoR.X,_VoR.Y)-_DIsfO).Magnitude
if _Gy4<_o7ye0 then
local _gpRjy=((1<2))
if acJIH then
local hlD=RaycastParams.new()
hlD.FilterType=Enum.RaycastFilterType.Exclude
hlD.FilterDescendantsInstances={CGuI.Character}
local BjHZo=MPCE2:Raycast(Ifs.CFrame.Position,(kiK.Position-Ifs.CFrame.Position).Unit*(0x4074-0x3e80),hlD)
_gpRjy=(pc[9])({19,1,16},{},BjHZo)or BjHZo.Instance:IsDescendantOf(oYHm.Character)
end
if _gpRjy then _o7ye0=_Gy4;_onR=kiK end
end
end
end
end
end
if _onR then Ifs.CFrame=CFrame.lookAt(Ifs.CFrame.Position,_onR.Position)end
end)
ir6H:Toggle({Title=((pc[7]("bGzWYXffzVAf",(0x8f),6))),Value=((2<1)),Callback=function(uQz)ETZy=uQz end})
if pc[6](pc[10][6])~=1401387087 then error(0x66cb) end
ir6H:Slider({Title=((pc[7]("GbDYsYYqDeYWftAGGARAWDqz",(0x15),3))),Step=((1+0x182)-0x182),Value={Min=((30+0x11d)-0x11d),Max=(0x30f-0x17f),Default=(0x102-0x6c)},Callback=function(ddkr)rlDW=ddkr end})
if(((275*735+4)%59)==0x1a)then end
ir6H:Toggle({Title=((pc[7]("qRtsGVbtbbDAbbcAWceXGsXtGqWcVD",(0x7a),6))),Value=((not(0x1==0x0))),Callback=function(_lI5J)viQS=_lI5J end})
ir6H:Toggle({Title=((pc[7]("XWYqDXVAefzsbGzGbGeXtftY",(0x4b),1))),Value=(((0x1+0x0)==0x1)),Callback=function(W1RtC)acJIH=W1RtC end})
if pc[6](pc[10][1])~=4179007748 then error(0x12d2) end
local _ip0VU=XpQl(((pc[7]("bGzfefeVtRRfzXXfXGfeVfVD",(0x98),1))),((pc[7]("eRqzVAVttGqY",(0x3b),3))))
local function LTz6G(Ci6x)
if pc[6](pc[10][2])~=3012904191 then error(0xb9de) end
if not r52L8.bulletTrackCombatCheck then return(((2-1)==0x1))end
if(((3464*1672+4)%92)>=0x5c)then end
return Ci6x:GetAttribute(((pc[7]("VWVRVVqGVGqtqGqbtfcY",(0xf2),2))))==((1<2))or Ci6x:GetAttribute(((pc[7]("GfefeqeceGGfzR",(0x3c),4))))==((not(0x1==0x0)))
end
if pc[6](pc[10][3])~=1578964654 then error(0x9623) end
local function _odh(_OPO)
if not _OPO or _OPO==CGuI then return(((0x1-0x1)==0x2))end
if pc[6](pc[10][4])~=3120359110 then error(0x4ff6) end
if r52L8.bulletTrackOnlyPolice then
return _OPO.Team and _OPO.Team.Name==((pc[7]("sbVVzAAfXGet",(0x23),3)))
end
if r52L8.bulletTrackOnlyCivilian then
return _OPO.Team and(_OPO.Team.Name==((pc[7]("YDWeYzXRAfVVVWXA",(0xf5),6)))or _OPO.Team.Name==((pc[7]("tfRftWRRRVbqzA",(0xd0),2))))
end
return((0x0==0x0))
end
if(((3719*1737+3)%67)==0x26)then end
local function _bjM(FXe4)
if not r52L8.bulletTrackCoverCheck then return(((0x1+0x0)==0x1))end
if pc[6](pc[10][5])~=1322768285 then error(0xd061) end
if not FXe4 then return((0x0==0x1))end
if(((382*1929+3)%19)==0xb)then end
local gEAk=sLvJ.CFrame.Position
local xbdiJ=RaycastParams.new()
xbdiJ.FilterType=Enum.RaycastFilterType.Exclude
if pc[6](pc[10][6])~=1401387087 then error(0xb2a1) end
xbdiJ.FilterDescendantsInstances={CGuI.Character,sLvJ}
local FwGZn=MPCE2:Raycast(gEAk,(FXe4.Position-gEAk),xbdiJ)
if not FwGZn then return(((2-1)==0x1))end
if pc[6](pc[10][1])~=4179007748 then error(0x44de) end
return FwGZn.Instance:IsDescendantOf(FXe4.Parent)
end
if(((2711*3453+4)%52)==0x8)then end
local function KLw9C()
if not r52L8.bulletTrackEnabled then
return nil
end
local Ixz=sLvJ.CFrame.Position
local R3MA=sLvJ.CFrame.LookVector
if(((1718*1431+3)%24)==0xc)then end
local _YMXj=r52L8.bulletTrackRange
if(((2399*3368+3)%43)>=0x2b)then end
local rwM,K5lER=nil,(0.2*1.0)
if(((2176*1727+2)%71)==0x22)then end
for WJa,_zJTz in ipairs(XPQ:GetPlayers())do
if _odh(_zJTz)and _zJTz.Character and LTz6G(_zJTz)then
local e9XxA=_zJTz.Character:FindFirstChild(((pc[7]("XGAtAcqf",(0x30),2))))
if pc[6](pc[10][2])~=3012904191 then error(0x6df8) end
if e9XxA and _bjM(e9XxA)then
local m4qaB=e9XxA.Position-Ixz
if(((22*964+1)%12)==0x7)then end
local _EtYd=m4qaB.Magnitude
if(((977*2825+1)%74)>=0x4a)then end
if _EtYd>(0xa7-0xa7)and _EtYd<=_YMXj then
local YdW=R3MA:Dot(m4qaB.Unit)
if YdW>K5lER then
K5lER=YdW
rwM=e9XxA
end
end
end
end
end
if rwM then
return rwM
end
local lv6p,Lcb=nil,math.huge
for pQl,Gy7x in ipairs(XPQ:GetPlayers())do
if _odh(Gy7x)and Gy7x.Character and LTz6G(Gy7x)then
local CERU=Gy7x.Character:FindFirstChild(((pc[7]("VAfcXsqc",(0xf7),3))))
if CERU and _bjM(CERU)then
local aje=(CERU.Position-Ixz).Magnitude
if pc[6](pc[10][3])~=1578964654 then error(0x8057) end
if aje<Lcb and aje<=_YMXj then
Lcb=aje
if(((3371*2165+5)%56)>=0x38)then end
lv6p=CERU
end
end
end
end
if(((2448*1106+1)%75)>=0x4b)then end
return lv6p
end
if pc[6](pc[10][4])~=3120359110 then error(0x29ed) end
task.spawn(function()
task.wait((0.5+0x0))
local _bObQP,_yBH=pcall(function()
return require(Pt3:WaitForChild(((pc[7]("eDzfzVfffXYzYe",(0x56),1)))):WaitForChild(((pc[7]("GAfWfzftDbDtWYYWYXVV",(0x51),2)))))
end)
if _bObQP and _yBH and type(_yBH.bulletSpread)==((pc[7]("bzbXcfefcXeXeYet",(0x20),4)))then
local c4R=_yBH.bulletSpread
_yBH.bulletSpread=function(DZBDu,_EJ7V)
if r52L8.bulletTrackEnabled then
local Rm74t=KLw9C()
if Rm74t then
DZBDu=(Rm74t.Position-sLvJ.CFrame.Position).Unit
end
end
return c4R(DZBDu,_EJ7V)
end
pcall(function()
local _WXM=getmetatable(_yBH)or{}
setmetatable(_yBH,{__index=_WXM.__index,__newindex=_WXM.__newindex})
end)
end
end)
if pc[6](pc[10][5])~=1322768285 then error(0x3cf7) end
pcall(function()
local V5fb
V5fb=hookmetamethod(game,((pc[7]("XsAfXzAtVXsAsWqqqWqb",(0xcb),6))),function(self,...)
local BVBab=getnamecallmethod()
if BVBab==((pc[7]("zqADAqAfGteWXtsfDtRY",(0x38),3)))and r52L8.bulletTrackEnabled and r52L8.bulletTrackDamage~=(0xd-0xc)then
local vsk,_FIuD=pcall(function()return self.Name end)
if vsk and _FIuD==((pc[7]("ebcXeXcDeReWfXeqzzzRzt",(0x27),4)))then
local MGx={...}
if MGx[(0x26f-0x26e)]==((pc[7]("XcAXXeAzAeVX",(0xac),4)))and type(MGx[(0x8-0x6)])==((pc[7]("RtbDRDeRcc",(0x15),1)))then
MGx[(0x12-0x10)].damageFactor=(MGx[((2+0x223)-0x223)].damageFactor or(0x28c-0x28b))*r52L8.bulletTrackDamage
return V5fb(self,table.unpack(MGx))
end
end
end
return V5fb(self,...)
end)
end)
_ip0VU:Toggle({
Title=((pc[7]("qYsbWAszRXqq",(0x29),3)) .. (pc[7]("tWGtfAqessqq",(0x29),3)) .. (pc[7]("RYbteAAGAVAq",(0x29),3))),
Value=r52L8.bulletTrackEnabled,
Callback=function(uBHB)
r52L8.bulletTrackEnabled=uBHB
if uBHB then
wBaw:Notify({Title=((pc[7]("WYVzAfAqfVfzAcfzDYXYDffG",(0x1b),5))),Content=((pc[7]("VttcRVsqRVzsqszDcs",(0x4a),4))),Duration=(0x12-0x10)})
end
end
})
_ip0VU:Slider({
Title=((pc[7]("GcGfYRGtDcAVGGDAVGDbYsqR",(0x53),6))),
Value={Min=(0x1d8-0x1d7),Max=(0x46*0x2+0x294),Default=((800+0x83)-0x83)},
Step=(0x280-0x27f),
Callback=function(_mIHA)
r52L8.bulletTrackRange=_mIHA
end
})
_ip0VU:Slider({
Title=((pc[7]("bqzAfWcVfWfWeAYGYs",(0x98),4)) .. (pc[7]("bADYDGqYcRfYDtetWG",(0x98),4)) .. (pc[7]("DXbbfqfGccGbYXtV",(0x98),4))),
Value={Min=(0x374-0x373),Max=((200+0x3)-0x3),Default=(0x10c-0x10b)},
Step=(0x1a2-0x1a1),
Callback=function(YhtxS)
r52L8.bulletTrackDamage=YhtxS
end
})
if pc[6](pc[10][6])~=1401387087 then error(0xc9d0) end
_ip0VU:Toggle({
Title=((pc[7]("YDVbsssRcGffXcAszeWfYtqV",(0x17),3))),
Value=r52L8.bulletTrackCoverCheck,
Callback=function(yq6FE)
r52L8.bulletTrackCoverCheck=yq6FE
end
})
_ip0VU:Toggle({
Title=((pc[7]("steceDqqeezDtseGfsRVecfb",(0x5b),4))),
Value=r52L8.bulletTrackCombatCheck,
Callback=function(C8dB1)
r52L8.bulletTrackCombatCheck=C8dB1
end
})
_ip0VU:Toggle({
Title=((pc[7]("ebbzqzGDtzXVDAVXVeWDDDftXsYRDs",(0xb4),1))),
Value=r52L8.bulletTrackOnlyPolice,
Callback=function(_MKNG)
r52L8.bulletTrackOnlyPolice=_MKNG
if _MKNG then
r52L8.bulletTrackOnlyCivilian=((0x0==0x1))
end
end
})
_ip0VU:Toggle({
Title=((pc[7]("VRtWeDRsbVzbcRtGfVzAcsWWzGeeYc",(0xa0),6))),
Value=r52L8.bulletTrackOnlyCivilian,
Callback=function(umCT)
r52L8.bulletTrackOnlyCivilian=umCT
if umCT then
r52L8.bulletTrackOnlyPolice=((2<1))
end
end
})
if(((2298*3038+6)%78)>=0x4e)then end
local XKuM={targetPart=((pc[7]("XRtfqtbG",(0xf0),1)))}
local _e2Qb={}
if(((1413*1496+1)%14)==0x4)then end
local Qi2Zf={Head={((pc[7]("tAbARWeW",(0x15),1))),((pc[7]("RtRtWtGtXqqb",(0xf0),3)) .. (pc[7]("DqbtctfRAttt",(0xf0),3)) .. (pc[7]("sqfqftfR",(0xf0),3)))}}
if(((630*3979+4)%16)>=0x10)then end
local Nkn={
auraEnabled=((0x0==0x1)),auraRange=((50+0xd6)-0xd6),auraDamage=(0x2*0x2+0x1),auraInterval=(0.05+0x0),
auraOnlyPolice=(((1+1)==0x1)),auraOnlyCivilian=((0x0==0x1)),auraCombatCheck=(((0x1-0x1)==0x2)),
affectNPC=((not(0x0==0x0))),bulletEnabled=((not(0x0==0x0))),bulletFov=((360+0x2b)-0x2b),bulletDistance=(0x8*0x25+0x4),
bulletPart=((pc[7]("AAAqeGXf",(0x3b),3))),bulletShowFov=((not(0x1==0x0))),bulletColor=((pc[7]("GsesYGfWWYAt",(0x85),6))),
bulletCombatCheck=(((1+1)==0x1)),bulletOnlyPolice=(((0x1-0x1)==0x2)),bulletOnlyCivilian=((not(0x0==0x0))),
auraBeam=((2<1)),
}
local OB8jO=(((0x1+0x0)==0x1))
local vkGD=nil
if pc[6](pc[10][1])~=4179007748 then error(0xf202) end
local zYHm=nil
local DS6F=nil
local pyxRm={
[((pc[7]("YsYzXeAtVAXG",(0xf8),6)))]=((pc[7]("qGcGebRDecGD",(0x73),4))),[((pc[7]("YRDffXDV",(0xc0),5)))]=((pc[7]("tqfYezRsfGzq",(0x7b),4))),[((pc[7]("RRtsRfYeqVqYYz",(0x15),3)))]=((pc[7]("bWDfzVbGDADt",(0x93),4))),[((pc[7]("sbqAszRW",(0x4),2)))]=((pc[7]("VtGczttGcYez",(0x3e),5))),
[((pc[7]("GRfzfeDDDbDAWtAV",(0x5f),2)))]=((pc[7]("cYRfbGDtXWsX",(0xcc),1))),[((pc[7]("AGsfVWsRVRVqVX",(0xf0),5)))]=((pc[7]("ffWqVsYeXcqD",(0x5b),6))),[((pc[7]("bYqttstqRDRDbYRe",(0xf2),4)))]=((pc[7]("tGzDcRbVGqRb",(0x78),1))),[((pc[7]("zbzbGGWf",(0x91),2)))]=((pc[7]("XssRRtARqctb",(0x2c),4))),
[((pc[7]("GDcVczGcGcDRDcDq",(0x36),1)))]=((pc[7]("RqbDzXRXtqff",(0xdc),6))),[((pc[7]("zWGczfDVfXffWRYW",(0x4c),1)))]=((pc[7]("DRVVAqWXfbDA",(0xff),1))),[((pc[7]("DeYDYfYWXRVc",(0x46),2)))]=((pc[7]("VbAYWXsAtWYR",(0xd9),2))),[((pc[7]("tftAstYeGDes",(0xc),3)))]=((pc[7]("tzReseeecGqGcqGWRY",(0x6c),2))),
[((pc[7]("WVYfWeXcVs",(0x44),2)))]=((pc[7]("YbVcDGqeAzYq",(0xdb),2))),[((pc[7]("ARVWsGsAVRVftWtWqbqD",(0x76),5)))]=((pc[7]("bzGezfRAcRcW",(0x53),5))),[((pc[7]("YGYbAqAGAWXV",(0xfd),6)))]=((pc[7]("bezbetRRGXcD",(0x52),5))),[((pc[7]("qDtAtYtttcReRbeX",(0xd4),2)))]=((pc[7]("zXYYYtGDAYYY",(0xc5),4))),
[((pc[7]("ttsfqtsetf",(0xdc),4)))]=((pc[7]("DsbWeeWAtDVR",(0xeb),3))),[((pc[7]("zYGszefDGGYX",(0x80),2)))]=((pc[7]("sYDcWqVbDVYe",(0x33),5))),[((pc[7]("zAbXcstX",(0x5f),3)))]=((pc[7]("RcqYAeRDcWsW",(0xa1),2))),[((pc[7]("bstebWRWRAeDeA",(0xfd),1)))]=((pc[7]("VGVXYetqqYAfqXqRVs",(0xac),2))),
[((pc[7]("VtAeWzDYtV",(0xbd),3)))]=((pc[7]("VYRDWAzsXXWf",(0xa1),3))),[((pc[7]("ccRzRtbtcDbtcYeXcc",(0xe),4)))]=((pc[7]("DzWfVRWWXGqV",(0x57),6))),[((pc[7]("XqAAVtVtsAVeqDRf",(0xb),2)))]=((pc[7]("bXXXGDzsfVsD",(0xd0),3))),[((pc[7]("DRXqARXVsfVVqG",(0xa9),1)))]=((pc[7]("AbDcfWsfDzzW",(0x34),1))),
[((pc[7]("qeqttAttRfReRA",(0xa6),6)))]=((pc[7]("YDtDWAcXYADf",(0x61),3))),[((pc[7]("RXbqbGbecteWeWfW",(0xb1),2)))]=((pc[7]("YqccqfceqVeeVfRRYV",(0x97),3))),[((pc[7]("GqzezcGAGDGfffGbGG",(0x47),4)))]=((pc[7]("tDRfsfbVbVqAzfeDtq",(0x79),2))),[((pc[7]("fqDXDzWqXq",(0x60),2)))]=((pc[7]("YbXtGcAcXzfzAGVDWW",(0xed),2))),
[((pc[7]("GeezeDzAzYDqfW",(0x34),1)))]=((pc[7]("AGqRRYVReqcbseeVeX",(0x40),4))),[((pc[7]("WqDWDsWAWcYWWzYfWf",(0x49),5)))]=((pc[7]("WtGcqVDfbVAGezbctXqsWbseWccDDW",(0xb3),3)))
}
if(((2765*2459+4)%22)==0xd)then end
local function hiT(SKM9)
if pc[6](pc[10][2])~=3012904191 then error(0x2cab) end
if SKM9 and SKM9.Team then return pyxRm[SKM9.Team.Name]or SKM9.Team.Name end
return((pc[7]("bzfffDzqRccA",(0x64),3)))
end
local function LzONu(_nW1Q)
if _nW1Q and _nW1Q.Team then
if _nW1Q.Team.Name==((pc[7]("YRXYXXXqXcsW",(0x36),2)))then return Color3.fromRGB((0x94-0x94),(0x48*0x2+0x6),(0x1c2-0xc3))end
end
return Color3.fromRGB((0x2c9-0x1ca),(0x11*0xf+0x0),(0x233-0x134))
end
local function _sa2mE()
if zYHm then return end
if pc[6](pc[10][3])~=1578964654 then error(0x31ac) end
zYHm=Instance.new(((pc[7]("VGARXXAVAAXYVeAWXe",(0xe0),5))))
if pc[6](pc[10][4])~=3120359110 then error(0xacf1) end
zYHm.Name=((pc[7]("ccDYfDfcDWYYXb",(0x6b),1)) .. (pc[7]("zVWzfcDWYXWYXe",(0x6b),1)) .. (pc[7]("cYDYDzDfYGWsXf",(0x6b),1)))
if pc[6](pc[10][5])~=1322768285 then error(0x9d8a) end
zYHm.ResetOnSpawn=((2<1))
if(((2017*1679+6)%41)==0xd)then end
zYHm.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
zYHm.Parent=CGuI:WaitForChild(((pc[7]("YWYtWtXWXbAYAYsWtY",(0x90),1))))
if pc[6](pc[10][6])~=1401387087 then error(0x882a) end
DS6F=Instance.new(((pc[7]("sGsYVAVztbqbqGtDqG",(0xcf),4))))
DS6F.Size=UDim2.new((0x0-0x0),((260+0x106)-0x106),(0xa7-0xa7),(0x11*0x1+0xd))
DS6F.Position=UDim2.new((0xa-0x9),-(0xf*0x12+0x0),(0x2f-0x2e),-((50+0x371)-0x371))
DS6F.BackgroundTransparency=(0x225-0x224)
if(((2516*3579+3)%63)==0x7)then end
DS6F.Text=((pc[7]("eqReqzGDRtse",(0xb4),1)) .. (pc[7]("eqqXRGGWqWXe",(0xb4),1)) .. (pc[7]("etRRqRGDRRsR",(0xb4),1)))
DS6F.TextColor3=Color3.fromRGB((0x6e*0x2+0x23),(0xf*0x11+0x0),(0x4d*0x2+0x65))
if(((767*499+1)%18)==0xe)then end
DS6F.TextSize=(0xc*0x1+0x6)
if(((3146*301+6)%34)>=0x22)then end
DS6F.Font=Enum.Font.GothamBold
if pc[6](pc[10][1])~=4179007748 then error(0xb3cc) end
DS6F.TextStrokeTransparency=(0.2*1.0)
DS6F.TextStrokeColor3=Color3.fromRGB((0x18b-0x18b),((0+0x4f)-0x4f),((0+0x320)-0x320))
if(((1672*770+6)%40)==0x25)then end
DS6F.TextXAlignment=Enum.TextXAlignment.Right
if(((2525*3572+6)%14)==0x8)then end
DS6F.Parent=zYHm
end
if(((2439*1456+3)%35)==0x1d)then end
local function Z3guW()
if(((367*237+1)%62)>=0x3e)then end
if zYHm then zYHm:Destroy();zYHm=nil;DS6F=nil end
end
if(((2612*2110+5)%39)==0x12)then end
local function GE1u()
if pc[6](pc[10][2])~=3012904191 then error(0x6479) end
if not OB8jO or not Nkn.auraEnabled then
if zYHm then zYHm.Enabled=(((1+1)==0x1))end
if pc[6](pc[10][3])~=1578964654 then error(0xc61e) end
return
end
if not zYHm then _sa2mE()end
zYHm.Enabled=(((0x1+0x0)==0x1))
if vkGD then
DS6F.Text=vkGD.Name..((pc[7]("zbbesV",(0x7c),5)))..hiT(vkGD)..((pc[7]("feRqcG",(0xce),3)))
if(((4073*2390+5)%22)>=0x16)then end
DS6F.TextColor3=LzONu(vkGD)
else
DS6F.Text=((pc[7]("GcbczXWAzRDebcsfYW",(0xa3),3)) .. (pc[7]("YczezXcsVtfeDeYDfW",(0xa3),3)))
if(((409*2558+1)%69)>=0x45)then end
DS6F.TextColor3=Color3.fromRGB((0x5*0x33+0x0),(0x1130-0x1068),(0x51*0x2+0x26))
end
end
fn40=function(CrI)
if(((3718*1708+1)%36)==0x14)then end
CrI=CrI or CGuI
local X4hb={}
if(((1396*1818+5)%56)>=0x38)then end
local fEKf={}
local function JySQj(_YUK)
if _YUK and typeof(_YUK)==((pc[7]("eczVfqDRffYRWXAG",(0x5d),1)))and _YUK:IsA(((pc[7]("qttstGtbcX",(0xe7),2))))and not X4hb[_YUK]then X4hb[_YUK]=((0x0==0x0));table.insert(fEKf,_YUK)end
end
pcall(function()JySQj(CrI.Character)end)
if(((342*2454+4)%44)==0x1)then end
pcall(function()
local Izy0=MPCE2:FindFirstChild(((pc[7]("sXRzttAWVebscfYbGAqe",(0x46),3))))
if Izy0 then JySQj(Izy0:FindFirstChild(CrI.Name))end
end)
if pc[6](pc[10][4])~=3120359110 then error(0x5793) end
for _zL3,EgM7B in ipairs(fEKf)do
local _fef0=EgM7B:FindFirstChildOfClass(((pc[7]("YDezzGfcReARfRRR",(0xd1),3))))or EgM7B:FindFirstChild(((pc[7]("bbbebzcVeReAeXfq",(0xa8),2))),(((2-1)==0x1)))
local Ixo=EgM7B:FindFirstChild(((pc[7]("DWWWYtYf",(0xd1),5)) .. (pc[7]("YXYqYeYA",(0xd1),5)) .. (pc[7]("fqYqYbWA",(0xd1),5)) .. (pc[7]("fRYVWVWA",(0xd1),5))))or EgM7B:FindFirstChild(((pc[7]("scfccbVbfb",(0xb1),3))))or EgM7B:FindFirstChild(((pc[7]("etfGfWffWRDGADXYAssq",(0x66),1))))or(_fef0 and _fef0.RootPart)
if(((1718*2503+5)%82)>=0x52)then end
if not Ixo then Ixo=EgM7B.PrimaryPart or EgM7B:FindFirstChildWhichIsA(((pc[7]("fGGAzqGbDAftGeff",(0x4d),4))))end
if pc[6](pc[10][5])~=1322768285 then error(0xd3e7) end
if Ixo then return EgM7B,_fef0,Ixo end
end
end
fn62=function(uBR)local jeWr,ExI1x=fn40(uBR);return(pc[9])({19,1,11,1,13},{nil},ExI1x)and ExI1x.Health>(0x121-0x121)end
fn84=function(_rsIn,_gIj,P5Kr)
if not _rsIn or _rsIn==CGuI then return((not(0x0==0x0)))end
if _gIj then return _rsIn.Team and _rsIn.Team.Name==((pc[7]("cXceczeWeVGc",(0xac),2)))end
if pc[6](pc[10][6])~=1401387087 then error(0xd091) end
if P5Kr then return _rsIn.Team and _rsIn.Team.Name==((pc[7]("XfAXAYAsVDAbVGtc",(0x19),2)))end
return(((0x1+0x0)==0x1))
end
if pc[6](pc[10][1])~=4179007748 then error(0x68db) end
fn85=function(_M2FXr,msax)
if not msax then return((not(0x1==0x0)))end
if pc[6](pc[10][2])~=3012904191 then error(0x8b06) end
return _M2FXr:GetAttribute(((pc[7]("XVXzVWXtstVGstqetqsA",(0xc5),6))))==((not(0x1==0x0)))or _M2FXr:GetAttribute(((pc[7]("WYYAYfYtXDXAsD",(0x37),2))))==(((0x1+0x0)==0x1))
end
if(((733*46+3)%35)>=0x23)then end
fn87=function(Wm2)
if pc[6](pc[10][3])~=1578964654 then error(0xd3a5) end
local _Ma7b=Qi2Zf[XKuM.targetPart]or{((pc[7]("DcfXfefG",(0x60),4)))}
if pc[6](pc[10][4])~=3120359110 then error(0x8392) end
for anI,_iA8 in ipairs(_Ma7b)do
local PcD7=Wm2:FindFirstChild(_iA8)
if PcD7 then return PcD7 end
end
return Wm2:FindFirstChild(((pc[7]("DDAYAXfA",(0x7e),3)) .. (pc[7]("XDDYGAVs",(0x7e),3)) .. (pc[7]("XfsYGARX",(0x7e),3)) .. (pc[7]("XfRWDAqX",(0x7e),3))))
end
n10=(0xa-0xa)
local _hFtlM=(0x190-0x190)
if pc[6](pc[10][5])~=1322768285 then error(0xe43d) end
INVO.Heartbeat:Connect(function()
if not Nkn.auraEnabled or not _KjTG then
vkGD=nil
GE1u()
return
end
local _beDA=tick()
local HVm,GyXFm,_AJ33=fn40(CGuI)
if not _AJ33 then vkGD=nil;GE1u();return end
local o25c=nil;local WoTH=nil
for Azz,ZYoK in ipairs(XPQ:GetPlayers())do
if fn84(ZYoK,Nkn.auraOnlyPolice,Nkn.auraOnlyCivilian)and fn62(ZYoK)and fn85(ZYoK,Nkn.auraCombatCheck)then
local u9dU=ZYoK.Character
local esh=u9dU and fn87(u9dU)
if esh then
local _hFwg=(esh.Position-_AJ33.Position).Magnitude
if _hFwg<=Nkn.auraRange and(not WoTH or _hFwg<WoTH)then o25c=ZYoK;WoTH=_hFwg end
end
end
end
vkGD=o25c
GE1u()
if _beDA-n10<Nkn.auraInterval then return end
if o25c then
local eetik=o25c.Character
local GpFos=eetik and fn87(eetik)
local LNQ=_AJ33.Position
if GpFos then
pcall(function()
_KjTG:FireServer(((pc[7]("bGcRcezWeGzb",(0x70),6))),{
bodyParts={{((pc[7]("cXcRescY",(0x7c),6))),(0x28-0x27)}},
shotCode={LNQ,(GpFos.Position-LNQ).Unit},
pos=GpFos.Position,
target=o25c,
damageFactor=Nkn.auraDamage,
bulletProofTool=((0x0==0x1)),
})
if Nkn.auraBeam and fn90 then fn90(LNQ,GpFos.Position)end
end)
n10=_beDA
end
end
end)
if(((3074*3202+5)%95)==0xe)then end
_F1m4:Toggle({Title=((pc[7]("fqsVVqfYVRsDYtAcAGYXAzVW",(0x7),5))),Value=((0x0==0x1)),Callback=function(_s17)
Nkn.auraEnabled=_s17
if not _s17 then vkGD=nil;if zYHm then zYHm.Enabled=(((0x1-0x1)==0x2))end
else if OB8jO then _sa2mE();GE1u()end end
end})
if(((1069*2586+6)%27)==0x4)then end
_F1m4:Toggle({Title=((pc[7]("sYczbqqDeqbVtDGXcAteeeztRGzRGG",(0x54),4))),Value=((2<1)),Callback=function(wWW)Nkn.auraOnlyPolice=wWW;if wWW then Nkn.auraOnlyCivilian=(((1+1)==0x1))end end})
if(((3178*26+3)%89)==0x3d)then end
_F1m4:Toggle({Title=((pc[7]("teGReqqtGqeWqYzXebbqzYzXbWzDeG",(0xc2),5))),Value=(((0x1-0x1)==0x2)),Callback=function(p3NWo)Nkn.auraOnlyCivilian=p3NWo;if p3NWo then Nkn.auraOnlyPolice=((0x0==0x1))end end})
if pc[6](pc[10][6])~=1401387087 then error(0xdd64) end
_F1m4:Toggle({Title=((pc[7]("ceWfGGebWYDWzbXWWf",(0xaf),4)) .. (pc[7]("czYDfWebWcDzzbYVAX",(0xaf),4))),Value=((1<2)),Callback=function(i5X)
OB8jO=i5X
if i5X then if Nkn.auraEnabled then _sa2mE();GE1u()end
else Z3guW()end
end})
if pc[6](pc[10][1])~=4179007748 then error(0x334e) end
_F1m4:Toggle({Title=((pc[7]("GRRzbcDDVRXeYsAcftXeYtWR",(0xd3),1))),Value=((0x0==0x1)),Callback=function(MBheE)Nkn.auraBeam=MBheE end})
if(((3699*1518+6)%57)==0x1b)then end
_F1m4:Toggle({Title=((pc[7]("bWcGRWcbbVqXzfARVcYtVsXz",(0x9e),1))),Value=(((0x1-0x1)==0x2)),Callback=function(_NHDnr)Nkn.auraCombatCheck=_NHDnr end})
if pc[6](pc[10][2])~=3012904191 then error(0x6d3c) end
_F1m4:Slider({Title=((pc[7]("scWXAeADfsbbWfstYtsVsRGs",(0x66),3))),Value={Min=(0x96-0x8c),Max=(0x18*0x21+0x8),Default=(0x13f-0x10d)},Callback=function(pjL)Nkn.auraRange=pjL end})
if(((138*3848+2)%17)>=0x11)then end
_F1m4:Slider({Title=((pc[7]("btctWbeReVXXDbDGAGWsXqst",(0x62),6))),Value={Min=(0x158-0x157),Max=(0x30*0x2+0x4),Default=(0x2*0x2+0x1)},Callback=function(nUiGq)Nkn.auraDamage=nUiGq end})
do
local oiDt=game:GetService(((pc[7]("VXAVXfXDXYXX",(0x63),5)) .. (pc[7]("AsXsAAXtstAY",(0x63),5)) .. (pc[7]("AtXDADXRXG",(0x63),5))))
local _oJjkV=CGuI
if(((3899*103+4)%78)==0xa)then end
FL_TIRE=FL_TIRE or{}
if(((1342*1195+5)%51)==0xb)then end
FL_TIRE.Enabled=((0x0==0x1))
if(((3494*3224+1)%12)==0x3)then end
FL_TIRE.Range=(0x5*0x50+0x0)
FL_TIRE.Interval=(0.15+0x0)
if pc[6](pc[10][3])~=1578964654 then error(0xbcb4) end
FL_TIRE.RayMode=((pc[7]("RbRYbfcW",(0xa3),6)))
FL_TIRE.ShotInterval=(0.06+0x1-0x1)
FL_TIRE.SendBullet=((not(0x1==0x0)))
FL_TIRE.Queue={}
if(((2444*1345+5)%20)>=0x14)then end
FL_TIRE.Count=(0xfa-0xfa)
if(((1460*3335+5)%94)==0x39)then end
FL_TIRE.LastHit=nil
if(((2571*4072+3)%56)>=0x38)then end
FL_TIRE.LastErr=nil
FL_TIRE.Conn=nil
FL_TIRE.LastFire=(0x188-0x188)
if pc[6](pc[10][4])~=3120359110 then error(0xc786) end
local function _LepXT()
local Fz3=oiDt:FindFirstChild(((pc[7]("XWVqVsVqsfVX",(0xf6),5))))
local T8EO=Fz3 and Fz3:FindFirstChild(((pc[7]("cRcAzGWqbDAcXsYfWbDAVc",(0x96),3))))
if T8EO and T8EO:IsA(((pc[7]("cYbAbWbAbActzzcWeqeXeY",(0x11),4))))then return T8EO end
if pc[6](pc[10][5])~=1322768285 then error(0x5e03) end
return nil
end
FL_TIRE.Event=_LepXT
local function evk(_Q1o)
local _VLj3=_Q1o:FindFirstChild(((pc[7]("YYfcDWDGWDWq",(0x72),4))))
local O8my=_VLj3 and _VLj3:FindFirstChild(((pc[7]("fDzDzGGG",(0x51),4))))
local jTc=O8my and O8my.Value
if jTc==((pc[7]("etfeDAffYGWqAf",(0x68),1)))then jTc=((pc[7]("zWGVGAGtfYGeDDYz",(0x77),2)))end
return jTc
end
FL_TIRE.VehicleTeam=evk
if(((1274*3833+6)%43)==0x9)then end
local function _Zo4(_KRp2)
if pc[6](pc[10][6])~=1401387087 then error(0xe213) end
local r6inA=_KRp2:FindFirstChild(((pc[7]("GVGbfAfXfRYe",(0x78),2))))
if pc[6](pc[10][1])~=4179007748 then error(0xc728) end
local RaGt=r6inA and r6inA:FindFirstChild(((pc[7]("AXsXVDsbXqsbVtsAVA",(0x72),5))))
local F9d=RaGt and RaGt.Value
if typeof(F9d)==((pc[7]("VDXVXGGXAcVYVbAW",(0x39),3)))and F9d:IsA(((pc[7]("YYDcWcDtYWWR",(0x7f),4))))then return F9d end
return nil
end
FL_TIRE.VehicleDriver=_Zo4
local function Cg8(u0p)
if pc[6](pc[10][2])~=3012904191 then error(0xb174) end
if evk(u0p)==((pc[7]("fYfRDtWAYDDb",(0x2c),6)))then return((1<2))end
if pc[6](pc[10][3])~=1578964654 then error(0x6ef3) end
local u8CC=_Zo4(u0p)
if(((21*3300+5)%92)==0x7)then end
if u8CC then
if u8CC.Team and u8CC.Team.Name==((pc[7]("RRqWqcbRRAec",(0xf8),1)))then return(((0x1+0x0)==0x1))end
if(((2813*1061+2)%18)==0xc)then end
if u8CC:GetAttribute(((pc[7]("DcGAGcfcDWfXYfDYWYWs",(0x5b),4))))==((1<2))then return((0x0==0x0))end
end
return((not(0x0==0x0)))
end
if pc[6](pc[10][4])~=3120359110 then error(0xd070) end
FL_TIRE.IsTarget=Cg8
if pc[6](pc[10][5])~=1322768285 then error(0xe0a5) end
local function LHaq(_QjW)
if pc[6](pc[10][6])~=1401387087 then error(0x5bd8) end
local Jim={}
if(((506*867+1)%97)==0x4b)then end
local bYj=_QjW:FindFirstChild(((pc[7]("RzbVcRcWcRcGetzRfA",(0x9f),2))))
if(((2719*1455+4)%25)>=0x19)then end
if not bYj then return Jim end
if(((1420*2462+2)%40)==0x1)then end
for _lK3tb,Be5b7 in ipairs(bYj:GetChildren())do
local v63ez=Be5b7:FindFirstChild(((pc[7]("bYqtbbbzbX",(0xc),5))))
local SaQ=v63ez and v63ez:FindFirstChild(((pc[7]("GcDWDWfV",(0x45),6))))
local _JgpBH=SaQ and SaQ:FindFirstChild(((pc[7]("YGfefsYRYfDRYtYGYcWXYtWzWbWG",(0x4a),5))))
if(((2921*616+6)%97)>=0x61)then end
if _JgpBH and _JgpBH:IsA(((pc[7]("XXXbXYYbAtsfVsAD",(0xe8),6))))and _JgpBH.Parent then
if not _JgpBH:GetAttribute(((pc[7]("VeeDzVWbDDfXcRAeAXWqsGff",(0xbb),3))))then
local luVv=_JgpBH:GetAttribute(((pc[7]("AXsVqXqqbzRVRzececzW",(0xe2),1))))
if luVv==nil or luVv~=(0x22e-0x22e)then table.insert(Jim,_JgpBH)end
end
end
end
if pc[6](pc[10][1])~=4179007748 then error(0x6690) end
return Jim
end
if(((2995*3509+4)%85)>=0x55)then end
FL_TIRE.CollectTires=LHaq
if(((2799*1549+3)%79)==0x9)then end
local function C1Gi()
local lLN=workspace.CurrentCamera
if lLN then return lLN.CFrame.Position end
local _FRgV1=_oJjkV.Character
local Rkw=_FRgV1 and(_FRgV1:FindFirstChild(((pc[7]("WWDWftffYfYXYDYD",(0x49),5)) .. (pc[7]("YqfqfbDAfzYRWRWD",(0x49),5))))or _FRgV1.PrimaryPart)
if(((666*3285+4)%34)==0x20)then end
return Rkw and Rkw.Position or nil
end
if(((2894*2536+2)%86)==0x12)then end
local function MB3()
local _n51vi=_oJjkV.Character
local NkH=_n51vi and(_n51vi:FindFirstChild(((pc[7]("VecRzReR",(0xa1),3)) .. (pc[7]("YeqRXbbq",(0xa1),3)) .. (pc[7]("YczRXbsb",(0xa1),3)) .. (pc[7]("YcYbRbAb",(0xa1),3))))or _n51vi.PrimaryPart)
return NkH and NkH.Position or nil
end
function FL_TIRE.Puncture(Uh1I)
local xJpO=_LepXT()
if not xJpO then FL_TIRE.LastErr=((pc[7]("sRYeWYtYGX",(0x56),1)) .. (pc[7]("DARGeWDtft",(0x56),1)) .. (pc[7]("zAzRGfYfDz",(0x56),1)) .. (pc[7]("GtzDGV",(0x56),1)))return((2<1))end
if pc[6](pc[10][2])~=3012904191 then error(0xbf5e) end
if not Uh1I or not Uh1I.Parent then return(((1+1)==0x1))end
local YmG=Uh1I.Position
if(((2766*2578+1)%29)==0xb)then end
local TqY=C1Gi()
local smvF2
if(((780*2836+4)%25)==0x0)then end
if TqY then
local _QRG=(pc[9])({19,1,19,2,9},{},YmG,TqY)
if pc[6](pc[10][3])~=1578964654 then error(0x1b0c) end
if _QRG.Magnitude>(0.01+0x1-0x1)then smvF2=_QRG.Unit end
end
if not smvF2 then smvF2=Vector3.new((0x34f-0x34f),(0x169-0x169),-(0x1e-0x1d))end
local _XkijI
if(((2285*981+3)%93)>=0x5d)then end
if FL_TIRE.RayMode==((pc[7]("VAXXAsbs",(0x7f),3)))and TqY then _XkijI=TqY
else _XkijI=(pc[9])({19,1,19,2,11,1,6,9},{(1.5+0x1-0x1)},YmG,smvF2)end
local iBG0m=pcall(function()
if FL_TIRE.SendBullet and FL_TIRE._wname then
xJpO:FireServer(((pc[7]("DbDtYYYzWfXc",(0x79),1))),{pos=YmG,posDestroyX=YmG.X,weaponName=FL_TIRE._wname})
end
xJpO:FireServer(((pc[7]("cWGqzDDzDAff",(0x4c),1))),{shotCode={_XkijI,smvF2},pos=YmG,targetTire=Uh1I})
end)
if not iBG0m then FL_TIRE.LastErr=((pc[7]("YVWbWAYAAG",(0x53),2)) .. (pc[7]("DsWbWDWcXf",(0x53),2)) .. (pc[7]("RDeGGYbtqA",(0x53),2)) .. (pc[7]("GtGD",(0x53),2)))return((2<1))end
if(((3163*3636+1)%19)==0x0)then end
FL_TIRE.Count=FL_TIRE.Count+(0x1aa-0x1a9)
if(((2722*1771+3)%52)>=0x34)then end
FL_TIRE.LastErr=nil
return((not(0x1==0x0)))
end
function FL_TIRE.Sweep()
if pc[6](pc[10][4])~=3120359110 then error(0x119b) end
local npjRx=MB3()
if not npjRx then return(0x253-0x253)end
if(((2918*1020+3)%96)==0x1e)then end
local _vfH=workspace:FindFirstChild(((pc[7]("tYbWRzbDcYcWeAGV",(0xbb),2))))
local _NGX=_vfH and _vfH:FindFirstChild(((pc[7]("YDWsWtWeYqYXXfYs",(0x83),4))))
if(((2125*977+6)%47)==0x21)then end
if not _NGX then FL_TIRE.LastErr=((pc[7]("RbActfcARqsczW",(0xfb),6)) .. (pc[7]("WbYcYtWqfRRYqX",(0xfb),6)) .. (pc[7]("WbWAfVARXbAGVc",(0xfb),6)) .. (pc[7]("XWYeXeXeAcVX",(0xfb),6)))return((0+0x32e)-0x32e)end
local McryJ={}
if pc[6](pc[10][5])~=1322768285 then error(0xce50) end
for _LSVcV,_Z8Uc in ipairs(_NGX:GetChildren())do
if _Z8Uc:IsA(((pc[7]("YDftqDetXY",(0x68),3))))and Cg8(_Z8Uc)then
local ycGO=_Z8Uc.PrimaryPart or _Z8Uc:FindFirstChildWhichIsA(((pc[7]("tARbczeAGYGsGbfq",(0x1b),1))))
if pc[6](pc[10][6])~=1401387087 then error(0xe34f) end
local lhMIS=ycGO and(ycGO.Position-npjRx).Magnitude or((0+0x243)-0x243)
if(((3664*1059+1)%29)==0x18)then end
if(not ycGO)or lhMIS<=FL_TIRE.Range then
local _qdP=(evk(_Z8Uc)==((pc[7]("esWfYeqVWYVG",(0x95),3))))
if pc[6](pc[10][1])~=4179007748 then error(0xff84) end
local J5K=_Zo4(_Z8Uc)
if J5K and J5K.Team and J5K.Team.Name==((pc[7]("eXzzDWDWDbDf",(0x3c),5)))then _qdP=(((2-1)==0x1))end
table.insert(McryJ,{veh=_Z8Uc,police=_qdP,dist=lhMIS})
end
end
end
if pc[6](pc[10][2])~=3012904191 then error(0x5bd9) end
table.sort(McryJ,function(_ndps,_R8F)
if _ndps.police~=_R8F.police then return _ndps.police end
return _ndps.dist<_R8F.dist
end)
if pc[6](pc[10][3])~=1578964654 then error(0xb77a) end
local JX1={}
if(((2563*3045+4)%60)==0x10)then end
for _eaFi,p7Ir in ipairs(McryJ)do
for _t5Ad,_iU4 in ipairs(LHaq(p7Ir.veh))do JX1[#JX1+((1+0x18c)-0x18c)]=_iU4 end
end
if(((3272*3419+1)%33)==0x4)then end
FL_TIRE.Queue=JX1
if(((2258*3970+6)%91)==0x2d)then end
return(pc[9])({19,1,18},{},JX1)
end
if pc[6](pc[10][4])~=3120359110 then error(0xaf4d) end
function FL_TIRE.Step()
if(((3960*547+6)%69)>=0x45)then end
local Jyp=FL_TIRE.Queue
if(((1401*3274+2)%26)==0x7)then end
if not Jyp or#Jyp==(0x59-0x59)then return end
local OcuZl=table.remove(Jyp,(0x350-0x34f))
if OcuZl and OcuZl.Parent and(OcuZl:GetAttribute(((pc[7]("DXzqGffVfRfqfRDWfcfc",(0x54),4))))or(0x49-0x48))~=(0x162-0x162)then
if FL_TIRE.Puncture(OcuZl)then FL_TIRE.LastHit=(FL_TIRE.LastHit or((0+0x119)-0x119))+(0x256-0x255)end
end
end
function FL_TIRE.Set(_vkE9)
FL_TIRE.Enabled=_vkE9 and(((2-1)==0x1))or((2<1))
if(((2306*807+3)%70)>=0x46)then end
if FL_TIRE.Conn then FL_TIRE.Conn:Disconnect();FL_TIRE.Conn=nil end
if FL_TIRE.SweepThread then FL_TIRE.SweepThread=nil end
if not FL_TIRE.Enabled then FL_TIRE.Queue={};return end
if pc[6](pc[10][5])~=1322768285 then error(0x779a) end
local jFrQI=game:GetService(((pc[7]("GRfYfXGzftDeYVWWWWXc",(0x5a),2))))
if pc[6](pc[10][6])~=1401387087 then error(0x5ec7) end
FL_TIRE._wname=nil
pcall(function()
local _QeP7w=FL_DMG and FL_DMG.Equipped and FL_DMG.Equipped()
FL_TIRE._wname=_QeP7w and _QeP7w.Name
end)
FL_TIRE.SweepThread=task.spawn(function()
while FL_TIRE.Enabled do
pcall(FL_TIRE.Sweep)
task.wait(FL_TIRE.Interval)
end
end)
if(((3152*2625+2)%83)==0x39)then end
local SZyHk=(0xf9-0xf9)
FL_TIRE.Conn=jFrQI.Heartbeat:Connect(function(M06m)
if not FL_TIRE.Enabled then return end
SZyHk=(pc[9])({19,1,19,2,7},{},SZyHk,M06m)
if SZyHk<FL_TIRE.ShotInterval then return end
SZyHk=(0x0-0x0)
pcall(FL_TIRE.Step)
end)
end
if pc[6](pc[10][1])~=4179007748 then error(0xfcdf) end
function FL_TIRE.Status()
if pc[6](pc[10][2])~=3012904191 then error(0x2208) end
return{
Enabled=FL_TIRE.Enabled,
Count=FL_TIRE.Count,
Range=FL_TIRE.Range,
Interval=FL_TIRE.Interval,
RayMode=FL_TIRE.RayMode,
LastHit=FL_TIRE.LastHit,
LastErr=FL_TIRE.LastErr,
}
end
end
if(((3700*339+3)%11)==0xa)then end
_F1m4:Paragraph({Title=((pc[7]("stfYeeqGesGqRVbbtDGXbWRXDeVbAA",(0x61),1))),})
if(((2962*3903+5)%87)>=0x57)then end
_F1m4:Toggle({
Title=((pc[7]("VqczbfsReRcDqtzVcftAcAzDRXfzfq",(0x4c),4))),
Value=(((1+1)==0x1)),
Callback=function(_CIX0)
if FL_TIRE and FL_TIRE.Set then FL_TIRE.Set(_CIX0)end
end
})
_F1m4:Slider({
Title=((pc[7]("fVGVXtGffWVsDVDXqWAbYttR",(0x42),6))),
Value={Min=((50+0x2ef)-0x2ef),Max=(0xb0*0x2+0x1c0),Default=(0xb*0x24+0x4)},
Step=((10+0x189)-0x189),
Callback=function(_yfJ3C)if FL_TIRE then FL_TIRE.Range=_yfJ3C end end
})
if(((1659*3958+2)%38)==0x14)then end
_F1m4:Slider({
Title=((pc[7]("cVWRztWfWVcefGYfsDYRzGAA",(0xf4),3))),
Value={Min=(0.02*1.0),Max=(0.5+0x1-0x1),Default=(0.06+0x0)},
Step=(0.01*1.0),
Callback=function(Np3r)if FL_TIRE then FL_TIRE.ShotInterval=Np3r end end
})
fn90=function(_pIM6k,_gyECL)
if pc[6](pc[10][3])~=1578964654 then error(0x4c74) end
local _ZYZ=Instance.new(((pc[7]("tReccWes",(0x28),1))))
local LKM=Instance.new(((pc[7]("fsWbXGXX",(0x9b),1))))
if(((534*278+1)%48)>=0x30)then end
for _easI3,aILov in ipairs({_ZYZ,LKM})do
aILov.Anchored=((0x0==0x0))
if pc[6](pc[10][4])~=3120359110 then error(0xa183) end
aILov.CanCollide=(((0x1-0x1)==0x2))
aILov.Transparency=(0x8f-0x8e)
aILov.Size=Vector3.new((0.1+0x1-0x1),(0.1+0x1-0x1),(0.1+0x1-0x1))
if(((485*2181+3)%90)==0x28)then end
aILov.Parent=MPCE2
end
_ZYZ.Position=_pIM6k
if(((1532*2775+5)%77)>=0x4d)then end
LKM.Position=_gyECL
local coUkQ=Instance.new(((pc[7]("VXeGDtbYGeRsbDGRtXGe",(0x16),3))),_ZYZ)
if(((939*237+1)%52)==0x4)then end
local xzuXV=Instance.new(((pc[7]("XXqctGbGbWRceRcGGYzX",(0xed),1))),LKM)
if(((3469*2109+5)%54)==0xf)then end
local T1N=Instance.new(((pc[7]("eVeYzfcV",(0x73),6))),_ZYZ)
T1N.Attachment0=coUkQ
T1N.Attachment1=xzuXV
T1N.Width0=(0.15*1.0)
T1N.Width1=(0.15+0x0)
T1N.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1ae5-0x19e6),(0x2ea-0x2ea),(0x15c-0x15c))),
ColorSequenceKeypoint.new((0.17*1.0),Color3.fromRGB(((255+0x250)-0x250),(0x12*0x2+0x81),(0xb-0xb))),
ColorSequenceKeypoint.new((0.34*1.0),Color3.fromRGB((0x1d*0x8+0x17),(0xe*0x12+0x3),(0x0-0x0))),
ColorSequenceKeypoint.new((0.5+0x1-0x1),Color3.fromRGB(((0+0x31e)-0x31e),(0x3d*0x2+0x85),(0x20c-0x20c))),
ColorSequenceKeypoint.new((0.67+0x1-0x1),Color3.fromRGB((0x0-0x0),(0x190-0xc8),(0xef1-0xdf2))),
ColorSequenceKeypoint.new((0.84*1.0),Color3.fromRGB((0x2e6-0x2e6),(0x1cf-0x1cf),(0x2c2-0x1c3))),
ColorSequenceKeypoint.new(((1+0x2e2)-0x2e2),Color3.fromRGB(((148+0x345)-0x345),(0xfb-0xfb),(0x3ec-0x319)))
})
local Tr3s=Instance.new(((pc[7]("XcAGVGsWAG",(0xeb),6))))
if pc[6](pc[10][5])~=1322768285 then error(0xbe04) end
Tr3s.SoundId=((pc[7]("fRDsfRfzDGDRfYDs",(0x42),5)) .. (pc[7]("DDDDXqXfXYAGAYAf",(0x42),5)) .. (pc[7]("XcXcXVAsAcAfAX",(0x42),5)))
Tr3s.Volume=(0.5+0x0)
Tr3s.Parent=_ZYZ
if pc[6](pc[10][6])~=1401387087 then error(0xd500) end
local aZ1
aZ1=Tr3s.Ended:Connect(function()
if _ZYZ and _ZYZ.Parent then Tr3s:Play()end
end)
if(((492*2211+1)%13)>=0xd)then end
Tr3s:Play()
if(((397*1625+4)%92)==0x56)then end
task.delay((0.8*1.0),function()
pcall(function()
if aZ1 then aZ1:Disconnect()end
if Tr3s then Tr3s:Stop()end
_ZYZ:Destroy()
LKM:Destroy()
end)
end)
end
if(((2958*185+3)%33)==0xd)then end
_yAhFb:Toggle({Title=((pc[7]("cGqeRezbXXsYVDefYtfGRRfG",(0xae),3))),Value=(((1+1)==0x1)),Callback=function(_YfRC)r52L8.TeleportEnabled=_YfRC end})
if pc[6](pc[10][1])~=4179007748 then error(0x2049) end
local x9z=t36y(CE7,CGuI,XPQ)
if pc[6](pc[10][2])~=3012904191 then error(0x5279) end
mNrWa(_yAhFb,r52L8,CGuI)
task.spawn(function()while not tCa8 do task.wait((0.3*1.0));x9z.Refresh()end end)
XPQ.PlayerAdded:Connect(function(_aT2)_aT2.CharacterAdded:Connect(function()task.wait((0.3+0x0));x9z.Refresh()end)end)
if pc[6](pc[10][3])~=1578964654 then error(0x64ce) end
XPQ.PlayerRemoving:Connect(function(frDy)x9z.Remove(frDy.UserId)end)
end
createUI()
