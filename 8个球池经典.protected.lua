--[[ This file is protected by ylw ]]
local _b4={}
_b4[1],_b4[2],_b4[3]=string.byte,string.char,table.concat
_b4[4]=(function()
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
_b4[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_b4[1](s,i))%0x100000000 end
return h%0x100000000
end
_b4[5]={}
do local t="DWbeVstzcGXRqfYA" for i=1,#t do _b4[5][_b4[1](t,i)]=i-1 end end
_b4[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_b4[2](_b4[4](_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_b4[2]((_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_b4[4](_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)],(k*j)%256) o[j]=_b4[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_b4[2]((_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_b4[2](_b4[4](_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_b4[5][_b4[1](s,i*2-1)]*16+_b4[5][_b4[1](s,i*2)] o[j]=_b4[2]((255-((e-(k+j*9)%256))%256)) end
end
return _b4[3](o)
end
_b4[8]={((_b4[7]("DqWeDYDsDeqsRsRDYYfcYGGRqAqqfbqWqGRW",(0x57),4)) .. (_b4[7]("WGWbAADzAeAXAVAsYWYsYtGRqRfbqRccXfRV",(0x57),4)) .. (_b4[7]("WfDRWWqtqWRqRsXYXRYGfzfefRGbqtRYRsRe",(0x57),4)) .. (_b4[7]("WzqYDzAtAGAGRsYYffYDYDGRfqfRfb",(0x57),4))),((_b4[7]("WeDzDqDYVRezWV",(0xae),5))),((_b4[7]("tAzesqsW",(0xbe),6))),((_b4[7]("ReDcVAYDzRfD",(0xf6),3))),((_b4[7]("fsAGAtqVcsAWqY",(0x4b),5))),((_b4[7]("sVsAtbceeqeWeVtDbeDzDRAtAcAWbDWzDeqWRRXYXsXc",(0x8),6)) .. (_b4[7]("tcsqcqeAVeeRbssADYWRDWeRAbAzYtfqDYDeAXAWXbXV",(0x8),6)) .. (_b4[7]("tqssVAVVebeWeebAbDWsWbAfAcbGYWfffqqzAqXARsXA",(0x8),6)) .. (_b4[7]("VReReDtGssseVGeYetbGWAWXWtDzARAVAWRXXq",(0x8),6))),((_b4[7]("GbcbcbGt",(0xc9),1))),((_b4[7]("qYRecVAcDRcqRbqt",(0x93),3))),((_b4[7]("WWeteXbsDYbXbeWRWbDz",(0x2c),4))),((_b4[7]("tqzszceDbVbqbbbReAbD",(0x9b),5))),((_b4[7]("ARRWXVWRtYfszGcfqbzcDqVW",(0x65),3))),((_b4[7]("qtfXfGfWctRXqW",(0x81),4))),((_b4[7]("XYVzsfXWtVsW",(0x33),4)) .. (_b4[7]("XftztsGYtbts",(0x33),4)) .. (_b4[7]("XYzRztXDVbsc",(0x33),4))),((_b4[7]("tscetfzGtetAsG",(0xb9),4))),((_b4[7]("DRWbezcV",(0x45),2)) .. (_b4[7]("VzffYeee",(0x45),2)) .. (_b4[7]("WqVWAeAf",(0x45),2)) .. (_b4[7]("WGfAecfR",(0x45),2))),((_b4[7]("WczcDzDbDWzXzf",(0x1c),5))),((_b4[7]("DXYztVzcWfVzsfDssssDYReVDWfD",(0xad),6))),((_b4[7]("XVffXXXAYDRfRtAb",(0xbf),5))),((_b4[7]("sbVqVDeGecqsqW",(0x37),5))),((_b4[7]("bctWsfWRXtcqAAXfXRXGqfYt",(0xbf),1))),((_b4[7]("bVDqWcWD",(0x96),2))),((_b4[7]("bfVesWWGzXGX",(0xbd),1)) .. (_b4[7]("bAtRtVWVzRRc",(0xbd),1)) .. (_b4[7]("bfzfzeWVzWXc",(0xbd),1))),((_b4[7]("GtXcXWGfXVzYcYcXcbcR",(0xb7),4))),((_b4[7]("VYVDsWbRbVDYDbWYYbYs",(0xf),1))),((_b4[7]("WDfWqzAYqeqcAD",(0xd3),4)) .. (_b4[7]("RWXYDsRsGAAeqb",(0xd3),4)) .. (_b4[7]("RsDRqsGXARGAcf",(0xd3),4))),((_b4[7]("sYcXzVzczG",(0xe2),4)) .. (_b4[7]("tWzszftYzW",(0xe2),4)) .. (_b4[7]("zYctsbzttY",(0xe2),4)) .. (_b4[7]("zYcbce",(0xe2),4))),((_b4[7]("zRtfttsVbYVXsbeceVeGWz",(0xbb),2))),((_b4[7]("btWfWAes",(0x6f),6))),((_b4[7]("GqqzqGtRWDeztqeVbY",(0x3b),5))),((_b4[7]("VGeAGbWGeqsD",(0x15),3))),((_b4[7]("XDtDtqzzVfDV",(0xe7),1))),((_b4[7]("WRfAqAfDqcqq",(0x18),6))),((_b4[7]("VGtfeXGRtczX",(0x3f),3))),((_b4[7]("VtzWtYtYtcte",(0xff),5))),((_b4[7]("VGeReWbAWzWbWDDDDXYsAYYqqV",(0x75),2))),((_b4[7]("XtRbRYRR",(0xa5),4))),((_b4[7]("RRXXXfGeRtRD",(0xeb),6)))}
_b4[9]=function(_Ycx,HgU,...)
local D7b={}
local _ZW=0
local Lt={...}
local zw=1
while zw<=#_Ycx do
local _QTC=_Ycx[zw]
if _QTC==2 then zw=zw+1 _ZW=_ZW+1 D7b[_ZW]=HgU[_Ycx[zw]]
elseif _QTC==3 then zw=zw+1 _ZW=_ZW+1 D7b[_ZW]=Lt[_Ycx[zw]]
elseif _QTC==14 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]+D7b[_ZW+1]
elseif _QTC==10 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]-D7b[_ZW+1]
elseif _QTC==5 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]*D7b[_ZW+1]
elseif _QTC==8 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]/D7b[_ZW+1]
elseif _QTC==4 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]%D7b[_ZW+1]
elseif _QTC==11 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]//D7b[_ZW+1]
elseif _QTC==18 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]^D7b[_ZW+1]
elseif _QTC==19 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]..D7b[_ZW+1]
elseif _QTC==13 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]==D7b[_ZW+1]
elseif _QTC==9 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]~=D7b[_ZW+1]
elseif _QTC==12 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]<D7b[_ZW+1]
elseif _QTC==7 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]<=D7b[_ZW+1]
elseif _QTC==17 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]>D7b[_ZW+1]
elseif _QTC==6 then _ZW=_ZW-1 D7b[_ZW]=D7b[_ZW]>=D7b[_ZW+1]
elseif _QTC==16 then D7b[_ZW]=-D7b[_ZW]
elseif _QTC==1 then D7b[_ZW]=not D7b[_ZW]
elseif _QTC==15 then D7b[_ZW]=#D7b[_ZW]
end
zw=zw+1
end
return D7b[_ZW]
end
do
local ok3,b=pcall(function() return _b4[1]("A",1)==65 and _b4[2](66)=="B" and _b4[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x527b) end
end
_b4[10]={"be2d9d13c9fd3b7f0622e","f9db3ede6e618cccc","f3d9e5d5d40b0d8e48ec","c7083b975a80d3be87fad7f"}
if _b4[6](_b4[10][1])~=2714459327 or _b4[6](_b4[10][2])~=2390821926 or _b4[6](_b4[10][3])~=3330821776 or _b4[6](_b4[10][4])~=2027610394 then error(0x4f1f) end
_b4[11]=loadstring or load
local SdQzd=(_b4[11])(game:HttpGet((_b4[8][1])))()
local _WvI=SdQzd:CreateWindow({
Title=(_b4[8][2]),
Icon=(_b4[8][3]),
Author=(_b4[8][4]),
Folder=(_b4[8][5]),
Background=(_b4[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x40a-0x1c6),(0x2cec-0x2b20)),
Transparency=(0.0*1.0),
Theme=(_b4[8][7]),
SideBarWidth=(0x26*0x2+0x7c),
ScrollBarEnabled=((not(0x1==0x0))),
})
if _b4[6](_b4[10][1])~=2714459327 then error(0x5ea4) end
local _G68=_WvI.UIElements.Main
if _b4[6](_b4[10][2])~=2390821926 then error(0x2b95) end
if _G68 then
local YiBR=Instance.new((_b4[8][8]))
if _b4[6](_b4[10][3])~=3330821776 then error(0x4d38) end
YiBR.Name=(_b4[8][9])
YiBR.Thickness=(1.5*1.0)
if(((236*3525+3)%57)>=0x39)then end
YiBR.Color=Color3.fromRGB((0x1d7-0x19b),(0x20*0x4+0x16),(0x4a*0x2+0x6b))
YiBR.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _b4[6](_b4[10][4])~=2027610394 then error(0xa56d) end
local rvu=Instance.new((_b4[8][10]))
rvu.Name=(_b4[8][11])
rvu.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x346-0x346),Color3.fromRGB((0x1f*0x6+0xe),(0xcda-0xbef),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xd2-0x5a),((190+0x32d)-0x32d),((255+0x37)-0x37))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x26*0x1+0x2),(0x159-0xd7),(0x256-0x157))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xc8-0xb4),(0x1d*0x2+0xc),((200+0x318)-0x318))),
ColorSequenceKeypoint.new(((1+0xd9)-0xd9),Color3.fromRGB((0x24e-0x246),((20+0x242)-0x242),(0x1e0-0x1a4)))
})
if _b4[6](_b4[10][1])~=2714459327 then error(0xf9da) end
rvu.Enabled=((1<2))
rvu.Offset=Vector2.new((0x2b2-0x2b2),(0x210-0x210))
YiBR.Parent=_G68
if _b4[6](_b4[10][2])~=2390821926 then error(0x1090) end
rvu.Parent=YiBR
if(((2004*3930+3)%93)>=0x5d)then end
task.spawn(function()
local e1KWA=((40+0xf0)-0xf0)
while _G68 and _G68.Parent do
task.wait((0.01+0x1-0x1))
rvu.Rotation=(rvu.Rotation+e1KWA*(0.1*1.0))%(0x4*0x5a+0x0)
end
end)
end
if _b4[6](_b4[10][3])~=3330821776 then error(0x8a08) end
_WvI:EditOpenButton({
Title=(_b4[8][12]),
Icon="",
CornerRadius=UDim.new((0x187-0x187),(0x3*0x2+0xa)),
StrokeThickness=((2+0x124)-0x124),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x141)-0x141),Color3.fromRGB((0x1770-0x16a8),((235+0x2fb)-0x2fb),(0x1ee1-0x1de2))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x321)-0x321),(0x3*0x38+0x2),(0xc*0x15+0x3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xc*0x2+0x6),(0x9*0xc+0x2),(0x2aa-0x1ab))),
ColorSequenceKeypoint.new((0x176-0x175),Color3.fromRGB((0x95-0x8b),(0xb*0x2+0x8),(0x16f-0x11f)))
}),
Draggable=((0x0==0x0)),
})
_WvI:Tag({
Title=(_b4[8][13]),
Color=Color3.fromHex((_b4[8][14]))
})
if _b4[6](_b4[10][4])~=2027610394 then error(0x5020) end
_WvI:Tag({
Title=(_b4[8][15]),
Color=Color3.fromHex((_b4[8][16]))
})
_WvI:Tag({
Title=(_b4[8][17])..os.date((_b4[8][18])),
Color=Color3.fromHex((_b4[8][19]))
})
if(((323*1667+3)%37)>=0x25)then end
local pfUyw=_WvI:Tab({Title=(_b4[8][20]),Icon=(_b4[8][21])})
pfUyw:Keybind({
Title=(_b4[8][22]),
Desc=(_b4[8][23]),
Value=(_b4[8][24]),
Callback=function(PK4bC)
_WvI:Toggle()
end,
})
pfUyw:Toggle({
Title=(_b4[8][25]),
Default=(((0x1-0x1)==0x2)),
Callback=function(HNhH9)
getgenv().HI=HNhH9
local TxHP
for zaRFl,_cP3 in pairs(getnilinstances())do
if _cP3.Name==(_b4[8][26])then
TxHP=_cP3
break
end
end
if getgenv().HI and TxHP then
getgenv()._InvisibleBallsConn=coroutine.create(function()
while getgenv().HI do
wait((0.2+0x1-0x1))
for kTp=(0x15e-0x15d),(0xe1-0xd2)do
pcall(function()
require(TxHP):FireRemoteEvent((_b4[8][27]),{[kTp..(_b4[8][28])]=CFrame.new((0x31f-0x31e),((1+0xf6)-0xf6),(0x20f-0x20e))})
end)
end
end
end)
coroutine.resume(getgenv()._InvisibleBallsConn)
elseif HNhH9 and not TxHP then
end
end
})
if _b4[6](_b4[10][1])~=2714459327 then error(0x67e7) end
local _NlZt
if(((3745*2356+3)%83)==0x25)then end
local Rc6={}
pfUyw:Toggle({
Title=(_b4[8][29]),
Default=(((0x1-0x1)==0x2)),
Callback=function(_R6EfS)
local SlD=workspace:FindFirstChild((_b4[8][30]))and(workspace.Tables:FindFirstChild((_b4[8][31]))or workspace.Tables:FindFirstChild((_b4[8][32]))or workspace.Tables:FindFirstChild((_b4[8][33])))
if not SlD then
return
end
local RTT=SlD:FindFirstChild((_b4[8][34]))
local Hb0=RTT and RTT:FindFirstChild((_b4[8][35]))
if not Hb0 then
return
end
local FZTaZ=(0x370-0x36b)
local mc1=((10+0x20b)-0x20b)
local function yWE()
for _CXK,mZctd in pairs(Rc6)do
if mZctd and mZctd.Parent then
mZctd:Destroy()
end
end
Rc6={}
end
if _NlZt then
_NlZt:Disconnect()
_NlZt=nil
end
yWE()
if _R6EfS then
local function W6Vy()
yWE()
local pAO=Hb0.Position
local _WffaX=Hb0.CFrame.LookVector.Unit
local _N80t=pAO
for _v1nEP=((1+0xde)-0xde),FZTaZ do
local _S0t=(_b4[9])({3,1,3,2,3,3,5,14},{},_N80t,_WffaX,mc1)
local _wL2WV=Instance.new((_b4[8][36]))
_wL2WV.Size=Vector3.new((0.2+0x0),(0.2+0x0),mc1)
_wL2WV.CFrame=CFrame.lookAt(_N80t,_S0t)*CFrame.new((0x0-0x0),(0x13d-0x13d),-mc1/(0x2e-0x2c))
_wL2WV.BrickColor=BrickColor.Green()
_wL2WV.Anchored=((not(0x1==0x0)))
_wL2WV.CanCollide=((0x0==0x1))
_wL2WV.Material=Enum.Material.Neon
_wL2WV.Parent=workspace
table.insert(Rc6,_wL2WV)
_N80t=_S0t
end
end
_NlZt=Hb0:GetPropertyChangedSignal((_b4[8][37])):Connect(W6Vy)
W6Vy()
if not getgenv()._ExtendedLines then getgenv()._ExtendedLines={}end
getgenv()._ExtendedLines.Clear=yWE
else
if getgenv()._ExtendedLines and getgenv()._ExtendedLines.Clear then
getgenv()._ExtendedLines.Clear()
end
end
end
})
