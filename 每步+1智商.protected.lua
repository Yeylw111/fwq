--[[ This file is protected by ylw ]]
local nG0={}
nG0[1],nG0[2],nG0[3]=string.byte,string.char,table.concat
nG0[4]=(function()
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
nG0[6]=function(s)
local h=0
for i=1,#s do h=(h*131+nG0[1](s,i))%0x100000000 end
return h%0x100000000
end
nG0[5]={}
do local t="AbDeYftczsRGqVXW" for i=1,#t do nG0[5][nG0[1](t,i)]=i-1 end end
nG0[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=nG0[2](nG0[4](nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=nG0[2]((nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=nG0[4](nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)],(k*j)%256) o[j]=nG0[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=nG0[2]((nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=nG0[2](nG0[4](nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=nG0[5][nG0[1](s,i*2-1)]*16+nG0[5][nG0[1](s,i*2)] o[j]=nG0[2]((255-((e-(k+j*9)%256))%256)) end
end
return nG0[3](o)
end
nG0[8]={((nG0[7]("bcbXbsbAAXVAqAGGWsXeWYRtVRVc",(0x4c),4)) .. (nG0[7]("DebDbRADbAAsWtWXXRWbXGXqVzVq",(0x4c),4)) .. (nG0[7]("DeVzAzAWAzqfXRWbAAXXWYRsRYsW",(0x4c),4)) .. (nG0[7]("VXVcVYbDAAWqAYGGXWXcVXVqXtsV",(0x4c),4)) .. (nG0[7]("bqAGAXAXqRAeWDWfWfGAWbWAXc",(0x4c),4))),((nG0[7]("XsVtstVfVbqtRt",(0x53),2))),((nG0[7]("DfbXAGbe",(0x4b),4))),((nG0[7]("zGsVeWsezbzc",(0xd2),4))),((nG0[7]("XeqcXVXRGWsARc",(0x63),3))),((nG0[7]("DcDXDsDAbXXAVAqGWXWGAbWAWzXARcVcVXVcsYGsqAqWGVqeczcetXtcsVsczRseYXzqctzceRcztttDtRDbff",(0x3c),4)) .. (nG0[7]("DYbGbsDeVRbeADAfAfqbWtWfXYXfVXVeVeVsVqqXqcqfGDGARtcecYcbtsfXfXfVfcYXYRYeeVeWDWtqtffs",(0x3c),4))),((nG0[7]("cbfsYsff",(0x99),5))),((nG0[7]("DtGYtDAbWWcWYzeG",(0x6e),3))),((nG0[7]("sbGRRqGszqstsczczAzG",(0xe8),5))),((nG0[7]("zscqtqtsfVfefVDGDtDG",(0xcf),2))),((nG0[7]("bbAXAXAbWVWcVVWWVzGWGWXA",(0x1a),6))),((nG0[7]("DYtbcYsXXqRRGR",(0x7e),3))),((nG0[7]("GqXeXGts",(0x4d),1)) .. (nG0[7]("XRqfsbDf",(0x4d),1)) .. (nG0[7]("WVzDVRec",(0x4d),1)) .. (nG0[7]("GqVWqqtt",(0x4d),1)) .. (nG0[7]("VYqX",(0x4d),1))),((nG0[7]("DeAsbbWcWWXfWW",(0x1a),6))),((nG0[7]("fGteRqcRfDszVqqWYDYecfbceAtA",(0x73),2))),((nG0[7]("AsADbbARAeWqVD",(0xa8),2))),((nG0[7]("RsztAebcGqXtWqRYWYXWzRVeRAtW",(0x4c),6))),((nG0[7]("qeRRDVDzccARbbDf",(0xd9),1))),((nG0[7]("bcXRbVXADqtsYc",(0x75),3))),((nG0[7]("czDADzDqfDte",(0x90),1))),((nG0[7]("fsccVeYbAVAR",(0x3d),3))),((nG0[7]("qWGeccqeqeGDGtVceb",(0x4f),3)) .. (nG0[7]("WVzAccReDbYDVtqtbb",(0x4f),3))),((nG0[7]("GVsGsDsAzWRVtstVtbcX",(0xf6),5))),((nG0[7]("fVtWtztYtGYffffbYsfD",(0xf0),4))),((nG0[7]("tffVYsfteceGbz",(0xc1),2))),((nG0[7]("ccfcYWDAeAAfbDWYXz",(0x18),1)) .. (nG0[7]("YbtbYGDeDGAcbYXf",(0x18),1))),((nG0[7]("DzXDWsqXVRVXzVRezczbzzcR",(0x6d),1))),((nG0[7]("bDbDAeAYAzXeXfqVXf",(0x30),6))),((nG0[7]("XtqAXXRqGYzRzDzstD",(0x95),1))),((nG0[7]("tscARsRDsVtfVV",(0x99),3))),((nG0[7]("DYDsDRWt",(0xa7),2)) .. (nG0[7]("DcDfDYbq",(0xa7),2)) .. (nG0[7]("ecDGDYAA",(0xa7),2)) .. (nG0[7]("ecDXbtWX",(0xa7),2))),((nG0[7]("bzGDVAAtRtGWWcsfGWXRGszzVVssct",(0xcb),4))),((nG0[7]("VRRXsfqVtWzGGqtb",(0x6),4)) .. (nG0[7]("ztVstGtcAbDWYGec",(0x6),4)) .. (nG0[7]("tfYYYqfbYtYRWcGt",(0x6),4)) .. (nG0[7]("RWcGqWRbsc",(0x6),4))),((nG0[7]("YtYzXqeVeRqWAcbqGzXRAYsR",(0x7a),6))),((nG0[7]("qbRGzfVcGWsAVVGcXt",(0x93),5)) .. (nG0[7]("qbzVReVGGDGfVqRRVX",(0x93),5))),((nG0[7]("qDAzVbsGWbRVzzVqsRcAqR",(0xdb),2)) .. (nG0[7]("bARbGtWqsYqbXVscctqXts",(0xdb),2)) .. (nG0[7]("GbGVAAsesfXGcWzGVszqzs",(0xdb),2)) .. (nG0[7]("ReqWWGRtzGVqRetXqc",(0xdb),2))),((nG0[7]("ceqVfWcVGzYsfXRY",(0xb4),2)) .. (nG0[7]("VbsfseGWzbzARctf",(0xb4),2)) .. (nG0[7]("sYtWqezczfGbtRYf",(0xb4),2))),((nG0[7]("VVXfXqGfWV",(0x28),1)) .. (nG0[7]("GYRYqtVqzW",(0x28),1)) .. (nG0[7]("RsqGRRVsVR",(0x28),1)) .. (nG0[7]("VAqWXX",(0x28),1)))}
do
local ok3,b=pcall(function() return nG0[1]("A",1)==65 and nG0[2](66)=="B" and nG0[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1994) end
end
nG0[10]={"d90d1e7214ca6a9a8e01329ade21","b385000f2371887d","d910b03ec99f460ad","a8fea8b3deb0817373e198","96950580ea2c27474683e56"}
if nG0[6](nG0[10][1])~=1843681557 or nG0[6](nG0[10][2])~=1178722964 or nG0[6](nG0[10][3])~=2951879986 or nG0[6](nG0[10][4])~=4237923897 or nG0[6](nG0[10][5])~=2281100102 then error(0x7fb1) end
nG0[11]=loadstring or load
local wD31=(nG0[11])(game:HttpGet((nG0[8][1])))()
local g721A=wD31:CreateWindow({
Title=(nG0[8][2]),
Icon=(nG0[8][3]),
Author=(nG0[8][4]),
Folder=(nG0[8][5]),
Background=(nG0[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0xc5*0x2+0xba),(0x4ea-0x31e)),
Transparency=(0.0*1.0),
Theme=(nG0[8][7]),
SideBarWidth=(0x1f8-0x130),
ScrollBarEnabled=(((2-1)==0x1)),
})
if nG0[6](nG0[10][1])~=1843681557 then error(0x85af) end
local vZ6h=g721A.UIElements.Main
if nG0[6](nG0[10][2])~=1178722964 then error(0xb49a) end
if vZ6h then
local _RtQRc=Instance.new((nG0[8][8]))
if nG0[6](nG0[10][3])~=2951879986 then error(0x710c) end
_RtQRc.Name=(nG0[8][9])
_RtQRc.Thickness=(1.5*1.0)
if nG0[6](nG0[10][4])~=4237923897 then error(0xfe22) end
_RtQRc.Color=Color3.fromRGB((0x15*0x2+0x12),(0xb*0xd+0x7),(0x24*0x2+0xb7))
if(((626*2779+2)%41)>=0x29)then end
_RtQRc.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local W6N=Instance.new((nG0[8][10]))
if(((1290*3195+3)%19)==0xf)then end
W6N.Name=(nG0[8][11])
W6N.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x120-0x120),Color3.fromRGB((0x15e0-0x1518),(0x4*0x3a+0x3),(0x7b*0x2+0x9))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x8*0x2+0x68),(0x10*0xb+0xe),(0x325-0x226))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x15f-0x137),(0x33e-0x2bc),(0x2a1-0x1a2))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x12c-0x118),(0x110-0xca),((200+0x110)-0x110))),
ColorSequenceKeypoint.new((0x10-0xf),Color3.fromRGB((0x3*0x2+0x2),((20+0x35e)-0x35e),(0x4a-0xe)))
})
W6N.Enabled=((0x0==0x0))
W6N.Offset=Vector2.new((0x0-0x0),((0+0xd)-0xd))
if nG0[6](nG0[10][5])~=2281100102 then error(0x733b) end
_RtQRc.Parent=vZ6h
W6N.Parent=_RtQRc
task.spawn(function()
local _dHl=(0x8*0x2+0x18)
while vZ6h and vZ6h.Parent do
task.wait((0.01+0x0))
W6N.Rotation=(W6N.Rotation+_dHl*(0.1+0x1-0x1))%((360+0x21b)-0x21b)
end
end)
end
if(((406*870+1)%44)==0x17)then end
g721A:EditOpenButton({
Title=(nG0[8][12]),
Icon="",
CornerRadius=UDim.new((0x30e-0x30e),(0x328-0x318)),
StrokeThickness=((2+0x277)-0x277),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x12b-0x12b),Color3.fromRGB((0x11*0x2+0xa6),(0x1c75-0x1b8a),(0x397-0x298))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x12*0x2+0x36),(0x17c-0xd2),(0x7*0x24+0x3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x8*0x3+0x6),(0x528-0x4ba),(0x5a*0x2+0x4b))),
ColorSequenceKeypoint.new((0x28-0x27),Color3.fromRGB((0x5*0x2+0x0),(0x9*0x3+0x3),((80+0x374)-0x374)))
}),
Draggable=((1<2)),
})
g721A:Tag({
Title=(nG0[8][13]),
Color=Color3.fromHex((nG0[8][14]))
})
g721A:Tag({
Title=(nG0[8][15]),
Color=Color3.fromHex((nG0[8][16]))
})
if nG0[6](nG0[10][1])~=1843681557 then error(0x4065) end
g721A:Tag({
Title=(nG0[8][17])..os.date((nG0[8][18])),
Color=Color3.fromHex((nG0[8][19]))
})
local YZqS=g721A:Tab({
Title=(nG0[8][20]),
Icon=(nG0[8][21]),
})
YZqS:Keybind({
Title=(nG0[8][22]),
Desc=(nG0[8][23]),
Value=(nG0[8][24]),
Callback=function(SyPvz)
g721A:Toggle()
end,
})
if nG0[6](nG0[10][2])~=1178722964 then error(0xdab2) end
local q6PYO=game:GetService((nG0[8][25]))
if(((3516*3873+2)%68)==0xd)then end
local JFyvV=game:GetService((nG0[8][26]))
if(((1291*767+6)%27)==0x16)then end
local xJ8I=JFyvV:WaitForChild((nG0[8][27]))
local TNxfs=xJ8I:WaitForChild((nG0[8][28]))
if nG0[6](nG0[10][3])~=2951879986 then error(0x8353) end
local SIkZk=xJ8I:WaitForChild((nG0[8][29]))
local _eXj=xJ8I:WaitForChild((nG0[8][30]))
local _lkH4e=((0x0==0x1))
if(((1332*1895+2)%33)==0x1)then end
local _lM6=(((1+1)==0x1))
if nG0[6](nG0[10][4])~=4237923897 then error(0x73d0) end
local LMjNd=(((0x1-0x1)==0x2))
if nG0[6](nG0[10][5])~=2281100102 then error(0x6a81) end
local QHPlq=(((1+1)==0x1))
task.spawn(function()
while((1<2))do
if _lkH4e then
for _J0zs=(0xa-0x9),(0x4*0x2+0x2)do TNxfs:FireServer()end
end
task.wait((0.1*1.0))
end
end)
task.spawn(function()
while((0x0==0x0))do
if _lM6 then SIkZk:FireServer()end
task.wait((0.5+0x0))
end
end)
task.spawn(function()
local _iaVa=Vector3.new(-(2.45+0x0),(7.72+0x1-0x1),(788.82+0x1-0x1))
while(((2-1)==0x1))do
if LMjNd then
local GhrWL=q6PYO.LocalPlayer
if GhrWL.Character and GhrWL.Character:FindFirstChild((nG0[8][31]))then
GhrWL.Character.HumanoidRootPart.CFrame=CFrame.new(_iaVa)
end
end
task.wait((0x285-0x283))
end
end)
YZqS:Toggle({
Title=(nG0[8][32]),
Desc=(nG0[8][33]),
Value=((0x0==0x1)),
Callback=function(_e6LaN)
_lkH4e=_e6LaN
end
})
if(((68*809+6)%61)==0x1e)then end
YZqS:Toggle({
Title=(nG0[8][34]),
Desc=(nG0[8][35]),
Value=((not(0x0==0x0))),
Callback=function(_m82)
_lM6=_m82
end
})
YZqS:Toggle({
Title=(nG0[8][36]),
Desc=(nG0[8][37]),
Value=(((1+1)==0x1)),
Callback=function(W4r)
LMjNd=W4r
end
})
if(((382*1339+5)%81)==0x11)then end
YZqS:Button({
Title=(nG0[8][38]),
Desc="",
Callback=function()
if QHPlq then return end
QHPlq=(((0x1+0x0)==0x1))
task.spawn(function()
for uv1=(0xa-0x9),(0x1de-0x1c0)do
_eXj:FireServer((((0x1+0x0)==0x1)),uv1)
task.wait((0x1ce-0x1cd))
end
QHPlq=((0x0==0x1))
end)
end
})
