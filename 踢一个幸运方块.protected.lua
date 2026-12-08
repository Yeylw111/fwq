--[[ This file is protected by ylw ]]
local _Sn={}
_Sn[1],_Sn[2],_Sn[3]=string.byte,string.char,table.concat
_Sn[4]=(function()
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
_Sn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Sn[1](s,i))%0x100000000 end
return h%0x100000000
end
_Sn[5]={}
do local t="DVsbRzfqWtYAeXGc" for i=1,#t do _Sn[5][_Sn[1](t,i)]=i-1 end end
_Sn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Sn[2](_Sn[4](_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Sn[2]((_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Sn[4](_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)],(k*j)%256) o[j]=_Sn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Sn[2]((_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Sn[2](_Sn[4](_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Sn[5][_Sn[1](s,i*2-1)]*16+_Sn[5][_Sn[1](s,i*2)] o[j]=_Sn[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Sn[3](o)
end
_Sn[8]={((_Sn[7]("ARtWteWqWtWsAsfDfXzbWXWRqDsGsWVAVsVz",(0x75),6)) .. (_Sn[7]("AVARXzWGWbWfAsfbfDfDRWRzbAbGsfsYVbDW",(0x75),6)) .. (_Sn[7]("AsYetctbebqfqYqszetfWcWRqtqDfqVWVYDR",(0x75),6)) .. (_Sn[7]("WqqYqzAsftfzfRRcWRbebWbqsszqDY",(0x75),6))),((_Sn[7]("fVqzqRfesVzzze",(0xe6),4))),((_Sn[7]("WfqsqtqR",(0xf8),2))),((_Sn[7]("RGRDffsYDeVY",(0x1f),1))),((_Sn[7]("qeftstfWfRztbt",(0xe6),2))),((_Sn[7]("qetfzRGYAzqGRtAsReYstRXcYzYccttbfe",(0xea),3)) .. (_Sn[7]("YXzsRDXYqRzGcebqstRbVVAYDzcGsAsfbe",(0xea),3)) .. (_Sn[7]("VeAffDbGXzAGVWqsAeYszVVYeRWcReYbce",(0xea),3)) .. (_Sn[7]("qcGfYDbYsRVGqtXsqeYzbDDYWRqGsWsfDe",(0xea),3)) .. (_Sn[7]("ceRfAVsGqVXAbXqqqtXbczsctVeAsXYqct",(0xea),3))),((_Sn[7]("GqeqXAeq",(0x50),5))),((_Sn[7]("ftzYRXRVbfRGRcbY",(0x87),6))),((_Sn[7]("YcXRXWebYeeWeVAtADYz",(0x8e),4))),((_Sn[7]("fDRcRWfGzWzfzfRXzVzs",(0xf0),4))),((_Sn[7]("qcqeqefcfAfzRAfXRfsXsXRG",(0x88),6))),((_Sn[7]("eWcRcqeXtWteAq",(0x77),1))),((_Sn[7]("fbVfDDRRDtfRbfRRRY",(0x78),1)) .. (_Sn[7]("fDbestRYDVqGbRfGRR",(0x78),1))),((_Sn[7]("AYYDYWWGtfqetf",(0xb1),6))),((_Sn[7]("eszWtsecfzqt",(0xf7),3)) .. (_Sn[7]("RVRWWsRcfzAt",(0xf7),3)) .. (_Sn[7]("zVAYAsGeVzqt",(0xf7),3)) .. (_Sn[7]("tebqYt",(0xf7),3))),((_Sn[7]("tfcGcXcWWqcRcq",(0x59),5))),((_Sn[7]("DqVYWXftARqYzRtebebVWfsXzDqV",(0x85),2))),((_Sn[7]("VfARYGeRcYGeRVbW",(0x6a),3))),((_Sn[7]("DADXqzDeVtsebR",(0x1b),1))),((_Sn[7]("VcVqDbVDcVczXs",(0x7b),2))),((_Sn[7]("YVAcAbtbYDYWYqtzWYWq",(0xac),4))),((_Sn[7]("XReAAAYV",(0x44),2)) .. (_Sn[7]("YtezAbeD",(0x44),2)) .. (_Sn[7]("XReGesAt",(0x44),2)) .. (_Sn[7]("eVeqAbtW",(0x44),2)) .. (_Sn[7]("eAAqAs",(0x44),2))),((_Sn[7]("bqbbbDVGDR",(0xab),2)) .. (_Sn[7]("bssebRVYVz",(0xab),2)) .. (_Sn[7]("scbtscsXDz",(0xab),2)) .. (_Sn[7]("VGVt",(0xab),2))),((_Sn[7]("cscfcbcDXYXtXteVYf",(0x52),2)) .. (_Sn[7]("cfGXGecsGqXbAYezAe",(0x52),2))),((_Sn[7]("XYtXzeWGscqVqbWbXsczAzYR",(0xe1),3))),((_Sn[7]("YzYqtWtDWfWsfs",(0x6),2))),((_Sn[7]("zGRsbqVYWGbV",(0x4),3))),((_Sn[7]("zGfbzWzzRsRVbYRs",(0x8a),6))),((_Sn[7]("VfsWbsbDsbsVVz",(0x33),4))),((_Sn[7]("szWcWtDzVVcAWqqDXG",(0xdb),3))),((_Sn[7]("AReXesezYYeDAsAWYsYDteYz",(0x92),4))),((_Sn[7]("AtAXYAttAW",(0xff),6))),((_Sn[7]("ceGcXcGtAVXDeVeDtAYWAWYDYf",(0x2d),2))),((_Sn[7]("qfqbfDffffzXbq",(0xdc),2))),((_Sn[7]("eXAcAqAAts",(0x3e),2))),((_Sn[7]("cbVDDDcecG",(0x55),4))),((_Sn[7]("eAccXbXD",(0x4c),5))),((_Sn[7]("bWzqRfRqRDVWRfRDbAbVsA",(0xc),4))),((_Sn[7]("GYVsDeDGDq",(0x53),4))),((_Sn[7]("bbfRcfbfRsXG",(0xbb),6))),((_Sn[7]("GDGcVWXVYeDDAGtRGG",(0xff),2))),((_Sn[7]("cYcAGDGDcV",(0x43),5))),((_Sn[7]("DRRVYRcfYqtfXceXeAWtGXef",(0xdf),1))),((_Sn[7]("AcGsccWzGRXXWeGfcDtYcfez",(0xaa),5))),((_Sn[7]("YVWYWRqbfG",(0xd9),6))),((_Sn[7]("XAcVeceqYz",(0x7f),1))),((_Sn[7]("XWqbtVetftqzAXWWfXYARWqq",(0x8),4))),((_Sn[7]("VXDAVX",(0x32),5))),((_Sn[7]("YfXeestDDWsqqRVVVRsfzqff",(0x41),1))),((_Sn[7]("DzqYbVfYDq",(0x89),3)) .. (_Sn[7]("sbzGDbqeDb",(0x89),3)) .. (_Sn[7]("WqYcVzXYtb",(0x89),3)) .. (_Sn[7]("sDfYXq",(0x89),3))),((_Sn[7]("qcVtbqfXDXsffsVf",(0x64),4)) .. (_Sn[7]("VXqqVeVGfeDzDfzX",(0x64),4)) .. (_Sn[7]("VGsVqssXVtfbDbsz",(0x64),4))),((_Sn[7]("YbbXzAtVbVRY",(0x40),4)) .. (_Sn[7]("YRzWbqtVbfbW",(0x40),4)) .. (_Sn[7]("YRbXbGtzsGbV",(0x40),4)) .. (_Sn[7]("YDzARqtVbVzb",(0x40),4))),((_Sn[7]("eettWzAGWWqW",(0x14),4))),((_Sn[7]("zqXfeqXftq",(0xe0),3))),((_Sn[7]("YfcVGVYYcYcW",(0xa0),5))),((_Sn[7]("ceetAzGGAWYWGsqRqsXVWAtA",(0xe4),4))),((_Sn[7]("DDGzczXcGW",(0x72),4))),((_Sn[7]("YttVtbWAtb",(0xe2),6))),((_Sn[7]("fYVWzDDfGszfqGVese",(0x42),3)) .. (_Sn[7]("cWRAYDDfbVzfqXGGbe",(0x42),3))),((_Sn[7]("GGcVXXXX",(0x6e),2))),((_Sn[7]("DWssVcVbDVDWcc",(0x47),4))),((_Sn[7]("GtWbYXGcWq",(0x7f),5)) .. (_Sn[7]("YtGXWqWtGY",(0x7f),5)) .. (_Sn[7]("YqAcGsAXYz",(0x7f),5)) .. (_Sn[7]("GqAVYX",(0x7f),5))),((_Sn[7]("stebGVVqAqXD",(0xba),4)) .. (_Sn[7]("sYAeAYVtXbGb",(0xba),4)) .. (_Sn[7]("sfcbXcVWGsXs",(0xba),4))),((_Sn[7]("YReVcVYGcfefAfXeefARXeXc",(0x1f),5))),((_Sn[7]("RtRebebWsRVAsVDY",(0x75),6))),((_Sn[7]("WcczeWRftDGcAVAtWsAXXqGt",(0x87),3))),((_Sn[7]("qzVDbefzbqDXzqcqDqRAGVVf",(0x6b),4))),((_Sn[7]("bcsebfbVsVsVVzVe",(0x2f),4))),((_Sn[7]("fVfAAqtDqG",(0xb),3))),((_Sn[7]("XXActVXAeAGeYccqGVAqeqet",(0x19),5))),((_Sn[7]("bAzVqbbtzz",(0xe8),5)) .. (_Sn[7]("qAbDzDqAbq",(0xe8),5)) .. (_Sn[7]("qszYbVfVqb",(0xe8),5)) .. (_Sn[7]("bRRsRf",(0xe8),5))),((_Sn[7]("cfGRcDXResXDeWeYeG",(0x77),4)) .. (_Sn[7]("cWGqeeXYGVGDeAXRXD",(0x77),4))),((_Sn[7]("YYcqGWAbXbcRAYGWezWVGAcV",(0xa5),5))),((_Sn[7]("efeYzeYeYDRV",(0x1e),6)) .. (_Sn[7]("YAeDzeqXWWbc",(0x1e),6)) .. (_Sn[7]("YXtDzettYcbX",(0x1e),6))),((_Sn[7]("zGcectRG",(0x83),4)) .. (_Sn[7]("DsVAzqDA",(0x83),4)) .. (_Sn[7]("cGzWcXcc",(0x83),4)) .. (_Sn[7]("fVcYccRG",(0x83),4)) .. (_Sn[7]("bDcR",(0x83),4))),((_Sn[7]("YeYWYRtztW",(0xf3),6))),((_Sn[7]("fVssttWeYXzYYtqYWc",(0x1),3)) .. (_Sn[7]("VVWbztVcqXtYfYcYzc",(0x1),3))),((_Sn[7]("qzsqDtRb",(0x4d),5)) .. (_Sn[7]("VqDWRYDR",(0x4d),5)) .. (_Sn[7]("VARzsebD",(0x4d),5)) .. (_Sn[7]("qRsqbsRb",(0x4d),5)) .. (_Sn[7]("szsV",(0x4d),5)))}
do
local ok3,b=pcall(function() return _Sn[1]("A",1)==65 and _Sn[2](66)=="B" and _Sn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x7adf) end
end
_Sn[10]={"221dde30a5f5dfb3559c","cee2225e0d2b6fa3a9f","2eb9715ba34a6e","3680f376500272"}
if _Sn[6](_Sn[10][1])~=1630602573 or _Sn[6](_Sn[10][2])~=2545175457 or _Sn[6](_Sn[10][3])~=653994515 or _Sn[6](_Sn[10][4])~=960100295 then error(0x44db) end
_Sn[11]=loadstring or load
local qvaQ0=(_Sn[11])(game:HttpGet((_Sn[8][1])))()
local SYel=qvaQ0:CreateWindow({
Title=(_Sn[8][2]),
Icon=(_Sn[8][3]),
Author=(_Sn[8][4]),
Folder=(_Sn[8][5]),
Background=(_Sn[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x164)-0x164),(0x509-0x33d)),
Transparency=(0.0*1.0),
Theme=(_Sn[8][7]),
SideBarWidth=(0x17*0x8+0x10),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if _Sn[6](_Sn[10][1])~=1630602573 then error(0xf7e1) end
local _LJO=SYel.UIElements.Main
if _LJO then
local Cfr=Instance.new((_Sn[8][8]))
if(((1688*2369+4)%27)>=0x1b)then end
Cfr.Name=(_Sn[8][9])
Cfr.Thickness=(1.5*1.0)
if(((2499*1857+1)%14)==0xd)then end
Cfr.Color=Color3.fromRGB(((60+0x319)-0x319),((150+0x31a)-0x31a),((255+0x68)-0x68))
Cfr.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local W3g=Instance.new((_Sn[8][10]))
if(((841*1894+4)%51)>=0x33)then end
W3g.Name=(_Sn[8][11])
W3g.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d4-0x1d4),Color3.fromRGB(((200+0x239)-0x239),(0x39*0x2+0x79),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x2eb-0x273),(0x1112-0x1054),(0x53*0x2+0x59))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x18e)-0x18e),(0x26*0x2+0x36),(0x2ed-0x1ee))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xd*0x1+0x7),(0xc*0x2+0x2e),(0x40*0x2+0x48))),
ColorSequenceKeypoint.new((0x1a-0x19),Color3.fromRGB((0x144-0x13c),(0xa*0x2+0x0),(0x1a*0x2+0x8)))
})
W3g.Enabled=(((2-1)==0x1))
W3g.Offset=Vector2.new((0x1eb-0x1eb),((0+0x277)-0x277))
Cfr.Parent=_LJO
W3g.Parent=Cfr
task.spawn(function()
local nFhR=(0xe4-0xbc)
while _LJO and _LJO.Parent do
task.wait((0.01+0x1-0x1))
W3g.Rotation=(W3g.Rotation+nFhR*(0.1*1.0))%((360+0x2d0)-0x2d0)
end
end)
end
if(((1932*1316+4)%17)==0xb)then end
SYel:EditOpenButton({
Title=(_Sn[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x18a)-0x18a),(0x10*0x1+0x0)),
StrokeThickness=(0x32a-0x328),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x17*0x8+0x10),(0x23*0x6+0x19),(0xef1-0xdf2))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x200-0x1a6),((170+0x296)-0x296),((255+0x102)-0x102))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xf*0x2+0x0),(0x2b3-0x245),(0x7d*0x2+0x5))),
ColorSequenceKeypoint.new((0x30a-0x309),Color3.fromRGB(((10+0x1e5)-0x1e5),(0x1b*0x1+0x3),(0xd*0x2+0x36)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
SYel:Tag({
Title=(_Sn[8][13]),
Color=Color3.fromHex((_Sn[8][14]))
})
SYel:Tag({
Title=(_Sn[8][15]),
Color=Color3.fromHex((_Sn[8][16]))
})
SYel:Tag({
Title=(_Sn[8][17])..os.date((_Sn[8][18])),
Color=Color3.fromHex((_Sn[8][19]))
})
if(((1433*2185+5)%48)==0x18)then end
local _z9aS=cloneref or function(UUH)return UUH end
local _HwzI5=_z9aS(game:GetService((_Sn[8][20])));local Blpv=_HwzI5.LocalPlayer
local qn4Tv=_z9aS(game:GetService((_Sn[8][21])))
if(((3720*1836+6)%77)==0x2b)then end
local ACne=_z9aS(game:GetService((_Sn[8][22])))
local k9uRU=_z9aS(game:GetService((_Sn[8][23])))
local _LlUH=_z9aS(game:GetService((_Sn[8][24])))
if(((3386*2937+2)%53)==0x1a)then end
local XZEq=_z9aS(game:GetService((_Sn[8][25])))
local _yqe={Status=(_Sn[8][26]),InGame=((2<1)),StatusChanged={Connect=function()end}}
local UwFd={}
if(((1672*3477+5)%46)==0x6)then end
local _ApYtR=nil
local FVD=nil
local VQ7uB=nil
if(((2509*1338+5)%62)==0x34)then end
local Gy7=nil
pcall(function()_yqe=require(k9uRU.Modules.HandlerLoader.GameHandler)end)
pcall(function()UwFd=k9uRU[(_Sn[8][27])][(_Sn[8][28])][(_Sn[8][29])]end)
pcall(function()_ApYtR=workspace.Areas.KickReady end)
pcall(function()FVD=workspace.Waves end)
if _Sn[6](_Sn[10][2])~=2545175457 then error(0xd95d) end
pcall(function()
local cpg7=Blpv:WaitForChild((_Sn[8][30]))
VQ7uB=cpg7:WaitForChild((_Sn[8][31]))
end)
if(((4040*3398+6)%54)==0x1)then end
pcall(function()
for txFC,_hUD in ipairs(workspace.Plots:GetChildren())do
if _hUD:GetAttribute((_Sn[8][32]))==Blpv.Name then
Gy7=_hUD;break
end
end
end)
local function _CIla(puw)
if(((3199*1013+1)%35)==0x1c)then end
pcall(function()UwFd[(_Sn[8][33])]:FireServer(puw or(0x30d-0x30c))end)
end
local TpF
if(((1989*3453+1)%74)>=0x4a)then end
local function QBT()
if(((1623*400+6)%75)>=0x4b)then end
if TpF then pcall(function()TpF:Disconnect()end)end
local _sXj=Blpv.Character and Blpv.Character.HumanoidRootPart
if(((3133*2807+1)%35)>=0x23)then end
if not _sXj then return end
if _Sn[6](_Sn[10][3])~=653994515 then error(0xc15c) end
TpF=qn4Tv.RenderStepped:Connect(function()
pcall(function()
if _yqe.Status~=(_Sn[8][34])then
TpF:Disconnect();TpF=nil
return
end
local Oj5K=FVD and FVD:FindFirstChildWhichIsA((_Sn[8][35]))and FVD:FindFirstChildWhichIsA((_Sn[8][36])):FindFirstChildWhichIsA((_Sn[8][37]))
if not Oj5K then return end
_sXj.CFrame=CFrame.new(Oj5K.Position+Vector3.new((0x1cc-0x17c),(0x2ee-0x2ee),(0x17c-0x17c)),Oj5K.Position)
end)
end)
end
if _Sn[6](_Sn[10][4])~=960100295 then error(0x37a8) end
local function _RUQ()
if _Sn[6](_Sn[10][1])~=1630602573 then error(0x32ea) end
if not VQ7uB then return end
pcall(function()
for X0W,iGeV in ipairs(VQ7uB:GetChildren())do
if iGeV:IsA((_Sn[8][38]))and iGeV.Name==(_Sn[8][39])and iGeV.Visible then
local _VXK=iGeV.AbsolutePosition+(iGeV.AbsoluteSize/(0x1c4-0x1c2))
ACne:SendMouseButtonEvent(_VXK.X,_VXK.Y,(0xf-0xf),(((2-1)==0x1)),game,(0x63-0x63))
ACne:SendMouseButtonEvent(_VXK.X,_VXK.Y,(0x0-0x0),((not(0x0==0x0))),game,(0x2ac-0x2ac))
break
end
end
end)
end
if(((1242*1619+2)%45)>=0x2d)then end
local function _VSu()
if not Gy7 then return end
if(((45*584+2)%97)==0x54)then end
pcall(function()
local bPAPu=Blpv.Character and Blpv.Character.HumanoidRootPart
if not bPAPu then return end
for b3q50,MlQDc in ipairs(Gy7.Buttons:GetChildren())do
firetouchinterest(bPAPu,MlQDc,((0x0==0x0)))
firetouchinterest(bPAPu,MlQDc,(((0x1-0x1)==0x2)))
end
end)
end
if(((2208*1102+3)%23)>=0x17)then end
local NDn=SYel:Section({Title=(_Sn[8][40]),Opened=((1<2))})
if(((3006*1069+4)%81)>=0x51)then end
local Q676=NDn:Tab({Title=(_Sn[8][41]),Icon=(_Sn[8][42])})
if(((188*3852+3)%35)==0x21)then end
Q676:Paragraph({
Title=(_Sn[8][43]),
Desc=(_Sn[8][44]),
Image=(_Sn[8][45]),
ImageSize=((20+0x1de)-0x1de),
Color=(_Sn[8][46])
})
if _Sn[6](_Sn[10][2])~=2545175457 then error(0xa91f) end
Q676:Divider()
if _Sn[6](_Sn[10][3])~=653994515 then error(0x64c0) end
Q676:Button({
Title=(_Sn[8][47]),
Icon=(_Sn[8][48]),
Callback=function()_CIla()end
})
local BcBpJ=((2<1))
if _Sn[6](_Sn[10][4])~=960100295 then error(0xc0fe) end
Q676:Toggle({
Title=(_Sn[8][49]),
Desc=(_Sn[8][50]),
Value=(((1+1)==0x1)),
Callback=function(sJUf)
BcBpJ=sJUf
if not sJUf then return end
task.spawn(function()
while task.wait((0.4*1.0))and BcBpJ do
pcall(function()
if _yqe.InGame then return end
local _BCLR=Blpv.Character and Blpv.Character.HumanoidRootPart
if _BCLR and _ApYtR then _BCLR.CFrame=_ApYtR.CFrame end
_CIla((0x2f8-0x2f7))
end)
end
end)
end
})
Q676:Divider()
local _Ewlw=nil
if(((3497*1119+3)%12)>=0xc)then end
Q676:Toggle({
Title=(_Sn[8][51]),
Desc=(_Sn[8][52]),
Value=((not(0x0==0x0))),
Callback=function(_SWNu)
if _SWNu then
if not _Ewlw and VQ7uB then
_Ewlw=VQ7uB.DescendantAdded:Connect(_RUQ)
end
_RUQ()
else
if _Ewlw then pcall(function()_Ewlw:Disconnect()end);WeightBonus=nil end
end
end
})
local I1rsP=NDn:Tab({Title=(_Sn[8][53]),Icon=(_Sn[8][54])})
if _Sn[6](_Sn[10][1])~=1630602573 then error(0xfbdc) end
I1rsP:Paragraph({
Title=(_Sn[8][55]),
Desc=(_Sn[8][56]),
Image=(_Sn[8][57]),
ImageSize=(0xc*0x1+0x8),
Color=(_Sn[8][58])
})
if _Sn[6](_Sn[10][2])~=2545175457 then error(0x9725) end
I1rsP:Divider()
if(((2815*525+5)%48)>=0x30)then end
I1rsP:Button({
Title=(_Sn[8][59]),
Icon=(_Sn[8][60]),
Callback=function()QBT()end
})
local BZ4eZ=((2<1))
pcall(function()
_yqe.StatusChanged:Connect(function()
if _yqe.Status==(_Sn[8][61])and BZ4eZ then QBT()end
end)
end)
if(((4084*3824+2)%68)==0x16)then end
I1rsP:Toggle({
Title=(_Sn[8][62]),
Desc=(_Sn[8][63]),
Value=((2<1)),
Callback=function(V7Vl)
BZ4eZ=V7Vl
if not V7Vl and TpF then pcall(function()TpF:Disconnect()end);following=nil end
end
})
local Rlx1=NDn:Tab({Title=(_Sn[8][64]),Icon=(_Sn[8][65])})
if(((1275*1164+4)%69)>=0x45)then end
Rlx1:Paragraph({
Title=(_Sn[8][66]),
Desc=(_Sn[8][67]),
Image=(_Sn[8][68]),
ImageSize=((20+0x76)-0x76),
Color=(_Sn[8][69])
})
Rlx1:Divider()
if _Sn[6](_Sn[10][3])~=653994515 then error(0xffa8) end
Rlx1:Toggle({
Title=(_Sn[8][70]),
Desc=(_Sn[8][71]),
Value=(((1+1)==0x1)),
Callback=function(n4bcs)
task.spawn(function()
while task.wait((0x2*0x2+0x2))do
if not n4bcs then break end
pcall(function()UwFd[(_Sn[8][72])]:FireServer()end)
end
end)
end
})
if(((711*761+6)%90)>=0x5a)then end
Rlx1:Toggle({
Title=(_Sn[8][73]),
Desc=(_Sn[8][74]),
Value=((not(0x0==0x0))),
Callback=function(Q6QR)
pcall(function()
local WpHE=Blpv.Character and Blpv.Character.Humanoid
if WpHE then
local R3z=(0xa0-0x90)
WpHE.WalkSpeed=Q6QR and(R3z*(0x2bf-0x2bd))or R3z
end
end)
end
})
Rlx1:Divider()
if _Sn[6](_Sn[10][4])~=960100295 then error(0x802f) end
Rlx1:Button({
Title=(_Sn[8][75]),
Icon=(_Sn[8][76]),
Callback=_VSu
})
if _Sn[6](_Sn[10][1])~=1630602573 then error(0xc36e) end
Rlx1:Toggle({
Title=(_Sn[8][77]),
Desc=(_Sn[8][78]),
Value=((0x0==0x1)),
Callback=function(_lF5S)
task.spawn(function()
while task.wait((0x3*0x2+0x0))do
if not _lF5S then break end
_VSu()
end
end)
end
})
