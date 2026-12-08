--[[ This file is protected by ylw ]]
local WL={}
WL[1],WL[2],WL[3]=string.byte,string.char,table.concat
WL[4]=(function()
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
WL[6]=function(s)
local h=0
for i=1,#s do h=(h*131+WL[1](s,i))%0x100000000 end
return h%0x100000000
end
WL[5]={}
do local t="GfXzcVeAqbDtRWYs" for i=1,#t do WL[5][WL[1](t,i)]=i-1 end end
WL[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=WL[2](WL[4](WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=WL[2]((WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=WL[4](WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)],(k*j)%256) o[j]=WL[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=WL[2]((WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=WL[2](WL[4](WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=WL[5][WL[1](s,i*2-1)]*16+WL[5][WL[1](s,i*2)] o[j]=WL[2]((255-((e-(k+j*9)%256))%256)) end
end
return WL[3](o)
end
WL[8]={((WL[7]("DRtzDYDVDzeVVVVGqYAqqbzteseRAXefebVf",(0xb7),4)) .. (WL[7]("tbtXbsDAbzbDbcbVqfqVqeztetAXetXqcWVc",(0xb7),4)) .. (WL[7]("tWDttfeeefVRVVcYctqbAAAzAtzXeeVYVVVz",(0xb7),4)) .. (WL[7]("tAeYDAbebbbbVVqYAWqGqGztARAtAX",(0xb7),4))),((WL[7]("ztYfsqsqqtYfDG",(0x6a),1))),((WL[7]("zeXsfRXc",(0x3a),4))),((WL[7]("YWeWXtRscbRb",(0xef),3))),((WL[7]("YbWebeWVWfReDe",(0x53),2))),((WL[7]("qeqWqqAsAWzsXsXDVWVDeGcsVAzsGezezWzeszfqfsXYfRXXWAWXRWResR",(0xdd),4)) .. (WL[7]("qAADqzzYAReeAAXDeqVeVXVDffcVzWzczXzRszXRftfYfYWDGsGYsWsYsA",(0xdd),4)) .. (WL[7]("AWAWqzqeAqAfesVRVDVGfWfYftfzGqGqGAGfsqscYWYAYbWbfeGsGz",(0xdd),4))),((WL[7]("zWYAYfRt",(0x6c),1))),((WL[7]("WGRfWqsDYzstsRss",(0xc1),5))),((WL[7]("cebYteAszAtWseYsfeRR",(0xe8),3))),((WL[7]("DGctcqeYcqVXXDzVzzfY",(0xe8),1))),((WL[7]("AfbebDqVeXqqAXAGAGeAeteR",(0xcc),4))),((WL[7]("tAbteqeXXAVzeq",(0xfc),5))),((WL[7]("RzXYqffqce",(0x28),3)) .. (WL[7]("beWDzXGYGX",(0x28),3)) .. (WL[7]("czXtfeztRX",(0x28),3)) .. (WL[7]("YXtqVe",(0x28),3))),((WL[7]("DYWeDeWGDRWDDD",(0xc5),5))),((WL[7]("ttVfVADAezeDqsWR",(0x9d),2)) .. (WL[7]("qWVzDRcsAcbbctVV",(0x9d),2))),((WL[7]("WetYtWtqcAzczA",(0x79),5))),((WL[7]("RADcXfzVWDGcfDRXfXGWDqsftYqW",(0x6a),6))),((WL[7]("zAeezVXqetXefbVz",(0xe9),4))),((WL[7]("zezXXtXXGsGbYW",(0xc3),2))),((WL[7]("sRRtRbsfDDqGWsAsqsWzebbY",(0xe3),4))),((WL[7]("bRDcqqqG",(0xeb),6))),((WL[7]("ccfAeszecsVcfR",(0x9f),1)) .. (WL[7]("XVzXXfcsetGbcX",(0x9f),1)) .. (WL[7]("XfVfefVXGAAWAb",(0x9f),1))),((WL[7]("GtzAXfXVXesV",(0x35),4)) .. (WL[7]("XAXsXGXzfAfs",(0x35),4)) .. (WL[7]("GbXWXVfRXGXf",(0x35),4))),((WL[7]("sGYXWtRbDztsRADWDbDYqR",(0x30),2))),((WL[7]("eRqeqRqA",(0xd1),4))),((WL[7]("YAtqDYWRqzDqRtbbbb",(0xf9),4))),((WL[7]("GWfVfffeGDfz",(0x42),4))),((WL[7]("cDcDVDXbzAeY",(0x11),1))),((WL[7]("qXDYDYbWbVqf",(0x26),2))),((WL[7]("WqsqRcWsDVsY",(0x7f),1))),((WL[7]("XWfqfGGYfzWY",(0x90),2))),((WL[7]("qYstebXVfztYGWAqfetfsGYRtb",(0x3d),3))),((WL[7]("GRfqXcXf",(0x3f),4))),((WL[7]("qVqeAzAWcDcG",(0xf6),2)))}
WL[9]=function(NU,_VJI,...)
local F5={}
local _em=0
local _or={...}
local kSV=1
while kSV<=#NU do
local KsN=NU[kSV]
if KsN==11 then kSV=kSV+1 _em=_em+1 F5[_em]=_VJI[NU[kSV]]
elseif KsN==15 then kSV=kSV+1 _em=_em+1 F5[_em]=_or[NU[kSV]]
elseif KsN==14 then _em=_em-1 F5[_em]=F5[_em]+F5[_em+1]
elseif KsN==12 then _em=_em-1 F5[_em]=F5[_em]-F5[_em+1]
elseif KsN==7 then _em=_em-1 F5[_em]=F5[_em]*F5[_em+1]
elseif KsN==16 then _em=_em-1 F5[_em]=F5[_em]/F5[_em+1]
elseif KsN==2 then _em=_em-1 F5[_em]=F5[_em]%F5[_em+1]
elseif KsN==18 then _em=_em-1 F5[_em]=F5[_em]//F5[_em+1]
elseif KsN==1 then _em=_em-1 F5[_em]=F5[_em]^F5[_em+1]
elseif KsN==6 then _em=_em-1 F5[_em]=F5[_em]..F5[_em+1]
elseif KsN==8 then _em=_em-1 F5[_em]=F5[_em]==F5[_em+1]
elseif KsN==9 then _em=_em-1 F5[_em]=F5[_em]~=F5[_em+1]
elseif KsN==5 then _em=_em-1 F5[_em]=F5[_em]<F5[_em+1]
elseif KsN==13 then _em=_em-1 F5[_em]=F5[_em]<=F5[_em+1]
elseif KsN==3 then _em=_em-1 F5[_em]=F5[_em]>F5[_em+1]
elseif KsN==10 then _em=_em-1 F5[_em]=F5[_em]>=F5[_em+1]
elseif KsN==17 then F5[_em]=-F5[_em]
elseif KsN==19 then F5[_em]=not F5[_em]
elseif KsN==4 then F5[_em]=#F5[_em]
end
kSV=kSV+1
end
return F5[_em]
end
do
local ok3,b=pcall(function() return WL[1]("A",1)==65 and WL[2](66)=="B" and WL[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x87be) end
end
WL[10]={"ac7a6e0f3ec54b390449d1","590eec8a88adb7747809c942d21","2b60ba99cd439cfe71f4d1214d","aa80e962b99d141ba2a95c"}
if WL[6](WL[10][1])~=3883098355 or WL[6](WL[10][2])~=4124131380 or WL[6](WL[10][3])~=1880000238 or WL[6](WL[10][4])~=2094064197 then error(0xb33d) end
WL[11]=loadstring or load
local _PuP=(WL[11])(game:HttpGet((WL[8][1])))()
if(((3647*2073+5)%66)==0x16)then end
local _Qxx=_PuP:CreateWindow({
Title=(WL[8][2]),
Icon=(WL[8][3]),
Author=(WL[8][4]),
Folder=(WL[8][5]),
Background=(WL[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x1a*0x16+0x8),(0x39*0x2+0x15a)),
Transparency=(0.0+0x0),
Theme=(WL[8][7]),
SideBarWidth=(0x2a0-0x1d8),
ScrollBarEnabled=((not(0x1==0x0))),
})
local kuah=_Qxx.UIElements.Main
if(((2555*898+4)%49)==0x17)then end
if kuah then
local Rp3=Instance.new((WL[8][8]))
Rp3.Name=(WL[8][9])
Rp3.Thickness=(1.5+0x1-0x1)
Rp3.Color=Color3.fromRGB((0x78-0x3c),(0x11*0x2+0x74),(0x23*0x7+0xa))
Rp3.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((4039*3715+4)%28)==0x14)then end
local lbaHj=Instance.new((WL[8][10]))
lbaHj.Name=(WL[8][11])
if(((855*3979+4)%61)>=0x3d)then end
lbaHj.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x156-0x156),Color3.fromRGB((0x1dc-0x114),(0x313-0x228),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x36*0x2+0xc),((190+0x384)-0x384),(0x2da-0x1db))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x266-0x23e),(0x3c9-0x347),(0x22*0x7+0x11))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x23c)-0x23c),(0x130-0xea),((200+0x137)-0x137))),
ColorSequenceKeypoint.new(((1+0x184)-0x184),Color3.fromRGB((0x102-0xfa),(0x9*0x2+0x2),(0x6*0x2+0x30)))
})
if WL[6](WL[10][1])~=3883098355 then error(0xfbfd) end
lbaHj.Enabled=(((2-1)==0x1))
if(((1641*1292+4)%37)>=0x25)then end
lbaHj.Offset=Vector2.new((0x1ab-0x1ab),(0x21c-0x21c))
if WL[6](WL[10][2])~=4124131380 then error(0xde57) end
Rp3.Parent=kuah
if(((1949*1186+6)%52)==0x20)then end
lbaHj.Parent=Rp3
if(((3958*2869+6)%46)>=0x2e)then end
task.spawn(function()
local vBf=((40+0x2bc)-0x2bc)
while kuah and kuah.Parent do
task.wait((0.01+0x1-0x1))
lbaHj.Rotation=(lbaHj.Rotation+vBf*(0.1+0x1-0x1))%(0x35a-0x1f2)
end
end)
end
if(((3847*1468+4)%36)>=0x24)then end
_Qxx:EditOpenButton({
Title=(WL[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x12e)-0x12e),(0x7*0x2+0x2)),
StrokeThickness=(0xcf-0xcd),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x15c-0x15c),Color3.fromRGB((0x23*0x5+0x19),((235+0x21d)-0x21d),(0x28*0x6+0xf))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x10*0x5+0xa),((170+0x140)-0x140),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x18d-0x16f),((110+0x4f)-0x4f),(0x1a*0x9+0x15))),
ColorSequenceKeypoint.new((0x337-0x336),Color3.fromRGB((0x214-0x20a),(0xf*0x2+0x0),(0x25*0x2+0x6)))
}),
Draggable=((0x0==0x0)),
})
if WL[6](WL[10][3])~=1880000238 then error(0xaa3b) end
_Qxx:Tag({
Title=(WL[8][13]),
Color=Color3.fromHex((WL[8][14]))
})
_Qxx:Tag({
Title=(WL[8][15]),
Color=Color3.fromHex((WL[8][16]))
})
if WL[6](WL[10][4])~=2094064197 then error(0x4fe1) end
_Qxx:Tag({
Title=(WL[8][17])..os.date((WL[8][18])),
Color=Color3.fromHex((WL[8][19]))
})
local cJZ=_Qxx:Tab({Title=(WL[8][20]),Icon=(WL[8][21])})
cJZ:Toggle({
Title=(WL[8][22]),
Default=(((0x1-0x1)==0x2)),
Callback=function(_hAChr)
getgenv().HI=_hAChr
local t3aM
for cjr,dG9u in pairs(getnilinstances())do
if dG9u.Name==(WL[8][23])then
t3aM=dG9u
break
end
end
if getgenv().HI and t3aM then
getgenv()._InvisibleBallsConn=coroutine.create(function()
while getgenv().HI do
wait((0.2+0x0))
for _JrVd=(0x8c-0x8b),(0x2*0x7+0x1)do
pcall(function()
require(t3aM):FireRemoteEvent((WL[8][24]),{[_JrVd..(WL[8][25])]=CFrame.new((0x27-0x26),(0x20f-0x20e),((1+0x154)-0x154))})
end)
end
end
end)
coroutine.resume(getgenv()._InvisibleBallsConn)
elseif _hAChr and not t3aM then
end
end
})
local QrRvy
if(((1471*1480+1)%65)>=0x41)then end
local ZWfp={}
if WL[6](WL[10][1])~=3883098355 then error(0xbadd) end
cJZ:Toggle({
Title=(WL[8][26]),
Default=(((0x1-0x1)==0x2)),
Callback=function(rz4)
local MGe=workspace:FindFirstChild((WL[8][27]))and(workspace.Tables:FindFirstChild((WL[8][28]))or workspace.Tables:FindFirstChild((WL[8][29]))or workspace.Tables:FindFirstChild((WL[8][30])))
if not MGe then
return
end
local QXb=MGe:FindFirstChild((WL[8][31]))
local dY48b=QXb and QXb:FindFirstChild((WL[8][32]))
if not dY48b then
return
end
local fDu=(0x3*0x1+0x2)
local _hyX=(0x22b-0x221)
local function _ocE3G()
for sbsl,_cur1E in pairs(ZWfp)do
if _cur1E and _cur1E.Parent then
_cur1E:Destroy()
end
end
ZWfp={}
end
if QrRvy then
QrRvy:Disconnect()
QrRvy=nil
end
_ocE3G()
if rz4 then
local function pbg7()
_ocE3G()
local sFD=dY48b.Position
local uTBD=dY48b.CFrame.LookVector.Unit
local K5Kd9=sFD
for LzP=(0x2a3-0x2a2),fDu do
local _PlCR=(WL[9])({15,1,15,2,15,3,7,14},{},K5Kd9,uTBD,_hyX)
local SBy=Instance.new((WL[8][33]))
SBy.Size=Vector3.new((0.2+0x1-0x1),(0.2+0x1-0x1),_hyX)
SBy.CFrame=CFrame.lookAt(K5Kd9,_PlCR)*CFrame.new((0x1ca-0x1ca),(0x0-0x0),-_hyX/(0xce-0xcc))
SBy.BrickColor=BrickColor.Green()
SBy.Anchored=((not(0x1==0x0)))
SBy.CanCollide=((2<1))
SBy.Material=Enum.Material.Neon
SBy.Parent=workspace
table.insert(ZWfp,SBy)
K5Kd9=_PlCR
end
end
QrRvy=dY48b:GetPropertyChangedSignal((WL[8][34])):Connect(pbg7)
pbg7()
if not getgenv()._ExtendedLines then getgenv()._ExtendedLines={}end
getgenv()._ExtendedLines.Clear=_ocE3G
else
if getgenv()._ExtendedLines and getgenv()._ExtendedLines.Clear then
getgenv()._ExtendedLines.Clear()
end
end
end
})
