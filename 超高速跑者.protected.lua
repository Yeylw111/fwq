--[[ This file is protected by ylw ]]
local aTz={}
aTz[1],aTz[2],aTz[3]=string.byte,string.char,table.concat
aTz[4]=(function()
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
aTz[6]=function(s)
local h=0
for i=1,#s do h=(h*131+aTz[1](s,i))%0x100000000 end
return h%0x100000000
end
aTz[5]={}
do local t="cAzWDGbRtXqfsVYe" for i=1,#t do aTz[5][aTz[1](t,i)]=i-1 end end
aTz[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=aTz[2](aTz[4](aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=aTz[2]((aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=aTz[4](aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)],(k*j)%256) o[j]=aTz[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=aTz[2]((aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=aTz[2](aTz[4](aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=aTz[5][aTz[1](s,i*2-1)]*16+aTz[5][aTz[1](s,i*2)] o[j]=aTz[2]((255-((e-(k+j*9)%256))%256)) end
end
return aTz[3](o)
end
aTz[8]={((aTz[7]("AfzzAVADAzVDsDfeeVYRetqqVYVfYAVcVtscsYsRfDfsqtqeqXqqXbXqXfGctctRtcWVbz",(0x48),4)) .. (aTz[7]("AtzRAGAfVcsfsbfeftfGeWYAVVYGXsVcstfefVsRRYfRqbqXqXbGXYtVXcXcDftstftz",(0x48),4))),((aTz[7]("RGtXtttcWGbXRc",(0xd2),4))),((aTz[7]("fDqVXqqz",(0xbc),4))),((aTz[7]("XVRfzGRAbRRX",(0x7e),5))),((aTz[7]("fqqRbRqbqzXRRR",(0x24),2))),((aTz[7]("zsXbtDcqqGWYWXVzRszzbDeeAGYeYXWWfs",(0x3a),3)) .. (aTz[7]("eVGzXcWqbDAYtsGRAXsWYAXqfGfYWftbYs",(0x3a),3)) .. (aTz[7]("DsfbfcVYsGeYbtAztszzqAWqRDseGscWzs",(0x3a),3)) .. (aTz[7]("zeYbRcVqWDGYcXfzDszGsczqWDWYWttbVs",(0x3a),3)) .. (aTz[7]("qsDbbAsYbAXfDVARDXGWcGcezAtfWVcRzX",(0x3a),3))),((aTz[7]("tAfWqVtR",(0xb8),1))),((aTz[7]("cYzAzbebeVeWszVW",(0x4e),1))),((aTz[7]("tzqRqfXbReXfXDtstWRt",(0xbb),4))),((aTz[7]("GcDADsRsRcRcRYReRWGD",(0x81),5))),((aTz[7]("cseeYeYsYcVbYcqYsGsYfYtV",(0x44),2))),((aTz[7]("RebszsbfbRGsWs",(0xe9),2))),((aTz[7]("eDefzsVsfqAG",(0x28),2)) .. (aTz[7]("cteXzXYDVqAD",(0x28),2)) .. (aTz[7]("efVXzfeGYYAG",(0x28),2))),((aTz[7]("XcWqqqecRsqYGR",(0x65),3))),((aTz[7]("WDGeRWYqfftGsWfRVffXYXeqXccGAR",(0xcf),1))),((aTz[7]("qqsqsXVDVWqtqf",(0x43),5))),((aTz[7]("ccDebsYXXcqfVGVReffWecscffqY",(0xd8),1))),((aTz[7]("tseGtzXRVtXGXYVq",(0xd3),5))),((aTz[7]("eeeWYqYWYbVsYt",(0x3),6))),((aTz[7]("bqzXtRWRAfbe",(0x83),2))),((aTz[7]("GDGeXXszAs",(0x9a),3))),((aTz[7]("sDfzXssDqf",(0x90),5)) .. (aTz[7]("fzsWXGqssq",(0x90),5)) .. (aTz[7]("qbXGsYtbft",(0x90),5)) .. (aTz[7]("sbqXtq",(0x90),5))),((aTz[7]("eWsRVsqcqAfAtRXGbebz",(0x94),1))),((aTz[7]("RcDbGfzAzzWcAtADYsYW",(0x15),1))),((aTz[7]("bRqeesfDtcGVVbqWYqsDfWRf",(0x25),3))),((aTz[7]("YtVbzzsAfDcesRqzebfDtqYD",(0xf5),2))),((aTz[7]("fGXVqRXstVtARDRbtc",(0xca),6)) .. (aTz[7]("qsqAXYtDRYRcttbY",(0xca),6))),((aTz[7]("sGsqfzqYqRqbfc",(0xfa),6))),((aTz[7]("cfcWczeGYtYXVWYbqDqsfzXqtAbq",(0x4c),1))),((aTz[7]("cccAYGYt",(0x59),1))),((aTz[7]("bcccWsbXWsAVRczcWq",(0xc1),5))),((aTz[7]("DeDGGWDqDc",(0xd),5)) .. (aTz[7]("RYDAGRDWDV",(0xd),5)) .. (aTz[7]("DYGDDsGDDt",(0xd),5)) .. (aTz[7]("RqDG",(0xd),5))),((aTz[7]("zRWGWtWGWGzAzq",(0x26),4))),((aTz[7]("YfVfVqsXfGsqftscXt",(0x3e),2))),((aTz[7]("sfAsbbeRzXXqfctDYYGYeWGz",(0x1c),3))),((aTz[7]("bRGbGsWXzbWDWq",(0x1a),5))),((aTz[7]("qGVYztsWbVtRGzeqYGWeDXYzRe",(0x5a),3))),((aTz[7]("DYDcWAzXzVAtcRzf",(0x6b),6)) .. (aTz[7]("WYWRWeDRAqAbcVzA",(0x6b),6))),((aTz[7]("bbbcGYGRGAAR",(0xce),2))),((aTz[7]("VseXezfbYsetbWWRAADGcYbz",(0x2b),1))),((aTz[7]("fVYAsfbbWRAADsWYRW",(0x4e),1))),((aTz[7]("AV",(0x8d),6))),((aTz[7]("efzcfRAWVzXVsssWRe",(0x5e),6))),((aTz[7]("fbDsRYqGDzRAXGbtDRtfAVAX",(0x2c),4))),((aTz[7]("AeRtDzVcfeGYsbszRq",(0x4),3))),((aTz[7]("VWsfGXXXRDDWbWtYzRDqRtcq",(0xe9),6))),((aTz[7]("ceetGzYcbeAYRbYzYq",(0x94),3))),((aTz[7]("zRfVYeAbfWYzcbVXftestYtq",(0xbb),4))),((aTz[7]("bzzVtbWGzYRAWAzqGY",(0x70),2))),((aTz[7]("fbqYAcscVGebsbtfYzqeRAse",(0xe1),2))),((aTz[7]("RXWXWDbRWtcVGXeDAV",(0x69),4))),((aTz[7]("bWeXzfGzYeAYDzAGeDWtsqsb",(0x7f),4))),((aTz[7]("btztzWGRezAGDtYWcs",(0x7a),4))),((aTz[7]("DqWtRYWAbbGGAefDfGsfqefV",(0xa0),1))),((aTz[7]("qteYeXfsYWVVtDYAVD",(0xa6),5))),((aTz[7]("XGeVWGRszActzDRARqcYRDtc",(0x65),1))),((aTz[7]("sRtRtzfbGARzqRDzbf",(0x1b),4))),((aTz[7]("sGfVAeseYDcGVGXqeAfYtcVY",(0xf0),2))),((aTz[7]("fsezsVtcVYeRtteGsc",(0xac),5))),((aTz[7]("WVWGsWcWVYqVsVetXAfDYzRD",(0x53),6))),((aTz[7]("WWeWYYzzsGfDAWqYVR",(0xaf),4))),((aTz[7]("WAsReXzcfVYsAcYWszcbXtXD",(0xb1),4))),((aTz[7]("XYVcVWbRctcXbeWbAARAAzzX",(0x3b),5))),((aTz[7]("fzVqYzffYbVetWVbsVXXeWeR",(0xa9),5))),((aTz[7]("qYVWbqfqtWGcqqXGWDbDGfAR",(0xf6),6))),((aTz[7]("GcYbAtWeVscfzeczYAzGfRfW",(0x92),4))),((aTz[7]("DRbscWGbAYYXDWzYsVeVeDfc",(0x8f),6))),((aTz[7]("tcRYsqWtVfqcRRVzVbeVbsGs",(0x22),3))),((aTz[7]("VscAXtVXVcRVVtsWbzXztXDG",(0x24),6))),((aTz[7]("YztqfzYfXbqeeWqbfVsXqWqR",(0x81),5))),((aTz[7]("AtfXtVYetXfR",(0xfe),5))),((aTz[7]("zcXbXqbcAfRtzRRqWbGGAsYD",(0x9a),3)))}
aTz[9]=function(LhA,tr0,...)
local f0={}
local uPd=0
local _Gk={...}
local zJ=1
while zJ<=#LhA do
local UZQ=LhA[zJ]
if UZQ==13 then zJ=zJ+1 uPd=uPd+1 f0[uPd]=tr0[LhA[zJ]]
elseif UZQ==6 then zJ=zJ+1 uPd=uPd+1 f0[uPd]=_Gk[LhA[zJ]]
elseif UZQ==2 then uPd=uPd-1 f0[uPd]=f0[uPd]+f0[uPd+1]
elseif UZQ==15 then uPd=uPd-1 f0[uPd]=f0[uPd]-f0[uPd+1]
elseif UZQ==19 then uPd=uPd-1 f0[uPd]=f0[uPd]*f0[uPd+1]
elseif UZQ==11 then uPd=uPd-1 f0[uPd]=f0[uPd]/f0[uPd+1]
elseif UZQ==17 then uPd=uPd-1 f0[uPd]=f0[uPd]%f0[uPd+1]
elseif UZQ==7 then uPd=uPd-1 f0[uPd]=f0[uPd]//f0[uPd+1]
elseif UZQ==4 then uPd=uPd-1 f0[uPd]=f0[uPd]^f0[uPd+1]
elseif UZQ==14 then uPd=uPd-1 f0[uPd]=f0[uPd]..f0[uPd+1]
elseif UZQ==18 then uPd=uPd-1 f0[uPd]=f0[uPd]==f0[uPd+1]
elseif UZQ==9 then uPd=uPd-1 f0[uPd]=f0[uPd]~=f0[uPd+1]
elseif UZQ==1 then uPd=uPd-1 f0[uPd]=f0[uPd]<f0[uPd+1]
elseif UZQ==5 then uPd=uPd-1 f0[uPd]=f0[uPd]<=f0[uPd+1]
elseif UZQ==3 then uPd=uPd-1 f0[uPd]=f0[uPd]>f0[uPd+1]
elseif UZQ==16 then uPd=uPd-1 f0[uPd]=f0[uPd]>=f0[uPd+1]
elseif UZQ==8 then f0[uPd]=-f0[uPd]
elseif UZQ==10 then f0[uPd]=not f0[uPd]
elseif UZQ==12 then f0[uPd]=#f0[uPd]
end
zJ=zJ+1
end
return f0[uPd]
end
do
local ok3,b=pcall(function() return aTz[1]("A",1)==65 and aTz[2](66)=="B" and aTz[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa1ed) end
end
aTz[10]={"21db4f170f62e05e4fb888","e0bee34fd4feb60825","a30ed5f38c1b92ca05e772","8cb87ece15f15"}
if aTz[6](aTz[10][1])~=2032439086 or aTz[6](aTz[10][2])~=1286244532 or aTz[6](aTz[10][3])~=1530058178 or aTz[6](aTz[10][4])~=1029012561 then error(0x6c2d) end
aTz[11]=loadstring or load
local KsXt=(aTz[11])(game:HttpGet((aTz[8][1])))()
if(((3509*417+6)%60)==0xd)then end
local dJkr=KsXt:CreateWindow({
Title=(aTz[8][2]),
Icon=(aTz[8][3]),
Author=(aTz[8][4]),
Folder=(aTz[8][5]),
Background=(aTz[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x20*0x12+0x4),(0x730-0x564)),
Transparency=(0.0*1.0),
Theme=(aTz[8][7]),
SideBarWidth=((200+0x35a)-0x35a),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _xSh=dJkr.UIElements.Main
if aTz[6](aTz[10][1])~=2032439086 then error(0xd26e) end
if _xSh then
local yhwUT=Instance.new((aTz[8][8]))
yhwUT.Name=(aTz[8][9])
if aTz[6](aTz[10][2])~=1286244532 then error(0xfe9d) end
yhwUT.Thickness=(1.5+0x0)
if aTz[6](aTz[10][3])~=1530058178 then error(0x8ad8) end
yhwUT.Color=Color3.fromRGB((0x2ea-0x2ae),((150+0x354)-0x354),((255+0x1e1)-0x1e1))
yhwUT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _EYJg=Instance.new((aTz[8][10]))
_EYJg.Name=(aTz[8][11])
_EYJg.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x384)-0x384),Color3.fromRGB(((200+0x21b)-0x21b),((235+0x6e)-0x6e),(0x10*0xf+0xf))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x2d0-0x258),(0x1054-0xf96),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x13*0x2+0x2),(0x39*0x2+0x10),(0x11b-0x1c))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x381)-0x381),(0x3b8-0x372),(0x1f8-0x130))),
ColorSequenceKeypoint.new((0x67-0x66),Color3.fromRGB((0x296-0x28e),(0x22a-0x216),(0x28*0x1+0x14)))
})
_EYJg.Enabled=(((0x1+0x0)==0x1))
_EYJg.Offset=Vector2.new(((0+0xad)-0xad),(0x1c2-0x1c2))
yhwUT.Parent=_xSh
if(((3140*3060+1)%84)==0xd)then end
_EYJg.Parent=yhwUT
task.spawn(function()
local kwF=(0x23*0x1+0x5)
while _xSh and _xSh.Parent do
task.wait((0.01*1.0))
_EYJg.Rotation=(_EYJg.Rotation+kwF*(0.1+0x1-0x1))%(0x43e-0x2d6)
end
end)
end
dJkr:EditOpenButton({
Title=(aTz[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x255)-0x255),(0x4*0x2+0x8)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x3c-0x3c),Color3.fromRGB((0xef-0x27),(0x18*0x9+0x13),((255+0x1b3)-0x1b3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x21*0x2+0x18),(0x19e6-0x193c),(0x49*0x2+0x6d))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x4*0x2+0x16),(0x34*0x2+0x6),(0x46a-0x36b))),
ColorSequenceKeypoint.new((0x329-0x328),Color3.fromRGB(((10+0x2a3)-0x2a3),(0x3*0xa+0x0),((80+0x30e)-0x30e)))
}),
Draggable=((1<2)),
})
if aTz[6](aTz[10][4])~=1029012561 then error(0x7521) end
dJkr:Tag({
Title=(aTz[8][13]),
Color=Color3.fromHex((aTz[8][14]))
})
if aTz[6](aTz[10][1])~=2032439086 then error(0xdd99) end
dJkr:Tag({
Title=(aTz[8][15]),
Color=Color3.fromHex((aTz[8][16]))
})
dJkr:Tag({
Title=(aTz[8][17])..os.date((aTz[8][18])),
Color=Color3.fromHex((aTz[8][19]))
})
local Fhc01=dJkr:Tab({
Title=(aTz[8][20]),
Icon=(aTz[8][21]),
})
local Fhc01:Keybind({
Title=(aTz[8][22]),
Desc=(aTz[8][23]),
Value=(aTz[8][24]),
Callback=function(Mj3)
dJkr:Toggle()
end,
})
local _XZx=Fhc01:Section({Title=(aTz[8][25]),Opened=((0x0==0x0))})
if(((3609*3320+3)%62)>=0x3e)then end
local JGMj=((not(0x0==0x0)))
local xgPJ=(0.0+0x0)
local CpGdh=((2<1))
if aTz[6](aTz[10][2])~=1286244532 then error(0x24e2) end
local _Q9hz=(0.5+0x1-0x1)
_XZx:Toggle({
Title=(aTz[8][26]),
Desc="",
Value=((2<1)),
Callback=function(qOs6)
CpGdh=qOs6
if qOs6 then
task.spawn(function()
local tTh3L=game:GetService((aTz[8][27])):WaitForChild((aTz[8][28]))
local EUdtN=tTh3L:WaitForChild((aTz[8][29]))
local pLbVT={
(aTz[8][30])
}
while CpGdh do
pcall(function()
EUdtN:FireServer(unpack(pLbVT))
end)
task.wait(_Q9hz)
end
end)
end
end,
})
if aTz[6](aTz[10][3])~=1530058178 then error(0x55b2) end
_XZx:Toggle({
Title=(aTz[8][31]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_Gupg)
JGMj=_Gupg
if _Gupg then
task.spawn(function()
local kVqB=game:GetService((aTz[8][32])):WaitForChild((aTz[8][33]))
local _RPOi=kVqB:WaitForChild((aTz[8][34]))
local _ZQa7={
999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999,
(((0x1-0x1)==0x2))
}
while JGMj do
pcall(function()
_RPOi:FireServer(unpack(_ZQa7))
end)
task.wait(xgPJ)
end
end)
end
end,
})
local Eyr7N=Fhc01:Section({Title=(aTz[8][35]),Opened=(((2-1)==0x1))})
if(((3163*2156+3)%59)==0x2b)then end
local qMSW=game:GetService((aTz[8][36]))
local AVP9=qMSW.LocalPlayer
local zq8rG=workspace:WaitForChild((aTz[8][37]))
local function kp3(fr7g9)
if(((506*817+5)%57)==0x28)then end
local GyJN=AVP9.Character or AVP9.CharacterAdded:Wait()
local Ko2ox=GyJN:FindFirstChild((aTz[8][38]))
if not Ko2ox then return end
if(((3165*1688+1)%61)==0x36)then end
local _pKasb=zq8rG:FindFirstChild((aTz[8][39])..fr7g9)
if _pKasb then
Ko2ox.CFrame=CFrame.new(_pKasb.Position+Vector3.new((0x0-0x0),(0x1f2-0x1ef),(0x0-0x0)))
else
KsXt:Notify({
Title=(aTz[8][40]),
Content=(aTz[9])({13,1,6,1,14},{(aTz[8][41])},fr7g9),
Icon=(aTz[8][42]),
Duration=(0x1e9-0x1e6),
})
end
end
Eyr7N:Button({
Title=(aTz[8][43]),
Desc=(aTz[8][44]),
Callback=function()
kp3((0x16-0x15))
end,
})
Eyr7N:Button({
Title=(aTz[8][45]),
Desc=(aTz[8][46]),
Callback=function()
kp3((0x2f-0x2d))
end,
})
Eyr7N:Button({
Title=(aTz[8][47]),
Desc=(aTz[8][48]),
Callback=function()
kp3((0x317-0x314))
end,
})
Eyr7N:Button({
Title=(aTz[8][49]),
Desc=(aTz[8][50]),
Callback=function()
kp3(((4+0x2c)-0x2c))
end,
})
Eyr7N:Button({
Title=(aTz[8][51]),
Desc=(aTz[8][52]),
Callback=function()
kp3((0x1aa-0x1a5))
end,
})
if(((3215*25+6)%70)==0x41)then end
Eyr7N:Button({
Title=(aTz[8][53]),
Desc=(aTz[8][54]),
Callback=function()
kp3((0x90-0x8a))
end,
})
Eyr7N:Button({
Title=(aTz[8][55]),
Desc=(aTz[8][56]),
Callback=function()
kp3((0x4*0x1+0x3))
end,
})
Eyr7N:Button({
Title=(aTz[8][57]),
Desc=(aTz[8][58]),
Callback=function()
kp3((0x368-0x360))
end,
})
Eyr7N:Button({
Title=(aTz[8][59]),
Desc=(aTz[8][60]),
Callback=function()
kp3((0x6c-0x63))
end,
})
if aTz[6](aTz[10][4])~=1029012561 then error(0xf0fd) end
Eyr7N:Button({
Title=(aTz[8][61]),
Desc=(aTz[8][62]),
Callback=function()
kp3((0x1f0-0x1e6))
end,
})
Eyr7N:Button({
Title=(aTz[8][63]),
Desc=(aTz[8][64]),
Callback=function()
kp3(((11+0x2a7)-0x2a7))
end,
})
Eyr7N:Button({
Title=(aTz[8][65]),
Desc=(aTz[8][66]),
Callback=function()
kp3((0x5*0x2+0x2))
end,
})
if(((1818*128+3)%85)>=0x55)then end
Eyr7N:Button({
Title=(aTz[8][67]),
Desc=(aTz[8][68]),
Callback=function()
kp3(((13+0x193)-0x193))
end,
})
if(((1174*2404+4)%70)==0x1d)then end
Eyr7N:Button({
Title=(aTz[8][69]),
Desc=(aTz[8][70]),
Callback=function()
kp3((0x6*0x2+0x2))
end,
})
if(((2375*2664+1)%48)>=0x30)then end
Eyr7N:Button({
Title=(aTz[8][71]),
Desc=(aTz[8][72]),
Callback=function()
kp3((0x114-0x105))
end,
})
