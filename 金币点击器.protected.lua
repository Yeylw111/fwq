--[[ This file is protected by ylw ]]
local acP={}
acP[1],acP[2],acP[3]=string.byte,string.char,table.concat
acP[4]=(function()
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
acP[6]=function(s)
local h=0
for i=1,#s do h=(h*131+acP[1](s,i))%0x100000000 end
return h%0x100000000
end
acP[5]={}
do local t="cRVDYtAfseXGqbzW" for i=1,#t do acP[5][acP[1](t,i)]=i-1 end end
acP[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=acP[2](acP[4](acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=acP[2]((acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=acP[4](acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)],(k*j)%256) o[j]=acP[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=acP[2]((acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=acP[2](acP[4](acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=acP[5][acP[1](s,i*2-1)]*16+acP[5][acP[1](s,i*2)] o[j]=acP[2]((255-((e-(k+j*9)%256))%256)) end
end
return acP[3](o)
end
acP[8]={((acP[7]("eWfcAtAztscVAXfbVbcbczXsWYqebebVGVGAeYebezfXfAYbYRYsVqDsRftzRzztWXsGzs",(0xea),1)) .. (acP[7]("eVfbfbAeRXcefYfbfVYDcGzDWtbDsVbVXVGtstebbYAtfYYGYRRDVYDfcXRztDWzzWbc",(0xea),1))),((acP[7]("seXbXVXsWRsbGV",(0x61),5))),((acP[7]("YqtcDeVz",(0x9b),6))),((acP[7]("RRWWctXtWfbe",(0x70),2))),((acP[7]("GVqAqtGbfVXAXb",(0x95),4))),((acP[7]("qfszWtRXXAczGAzXGAYWVAAWVAYzDVGXfDAWzfVWGfWz",(0x78),3)) .. (acP[7]("cAtzeVbWRAXzXfWXzfczsfbXYAVztAzzVVYGWDfGsfGz",(0x78),3)) .. (acP[7]("YAVzXAczcfczqAWbqAAzGAWzVAqXVAbzqAszRVtWGAAz",(0x78),3)) .. (acP[7]("ezeAWWAVeGGDVGWDAGDDXGeDYGGDqGeDfGctDz",(0x78),3))),((acP[7]("AetRYRtb",(0x15),5))),((acP[7]("XYetssfqfRsesXft",(0xc2),6))),((acP[7]("ceWXzbzRbAzzbDGXGXbG",(0x15),6))),((acP[7]("sVeDeXeVsVsVscsesRsA",(0xea),5))),((acP[7]("bfzVVzfXVAqVAWqsAAWDbzXs",(0x8c),3))),((acP[7]("DeRbRVRsXRbbzV",(0xb9),5))),((acP[7]("RYYtWtbDVz",(0x41),2)) .. (acP[7]("YecYWXDYzX",(0x41),2)) .. (acP[7]("RqRtDqctWA",(0x41),2)) .. (acP[7]("WWbbVW",(0x41),2))),((acP[7]("zVsszzXzqcYYDX",(0xb4),1))),((acP[7]("ftfGVAYffVcGVztqzzYGcGbtVcVRGA",(0x97),6))),((acP[7]("zGzYWDzqztbzGY",(0x8a),2))),((acP[7]("cqzeAAfXRWYetWcftftVzbDAcDbV",(0xaf),6))),((acP[7]("zsRfzAbeRqbfqXcY",(0x38),4))),((acP[7]("YGDWDAVWDVVsDY",(0x4f),6))),((acP[7]("tzYVYXcXAqYR",(0xae),1))),((acP[7]("XfXbeAecfWfX",(0xe5),6))),((acP[7]("YsWccqDXbRbeVsWXGe",(0x9a),4)) .. (acP[7]("YAzRcXDeWfbWVsqbbq",(0x9a),4))),((acP[7]("beDbsztDXfcssXGWRcAA",(0x43),3))),((acP[7]("zRbWbzbYqGeRXbXRXbGX",(0xd8),5))),((acP[7]("zcDzfbXXtG",(0x7e),3)) .. (acP[7]("DcXzDbzXYs",(0x7e),3)) .. (acP[7]("AcbWsqGGYG",(0x7e),3)) .. (acP[7]("XXcs",(0x7e),3))),((acP[7]("tcfqAAAXAGAt",(0xf0),4))),((acP[7]("VXDtVDReDVcGcXWGzWcW",(0x4a),6))),((acP[7]("WXqVbVqXbXbXXY",(0x56),5))),((acP[7]("VzeWqqsqcGWGDesX",(0x8f),3))),((acP[7]("VbftYARfYfGYWzXYsXXtqXzR",(0xbe),1))),((acP[7]("tetGAGVRYGtYDstYYsDWAfYAqD",(0x5e),5)) .. (acP[7]("efVYAXYfVzfAfAztDRfAfqqe",(0x5e),5))),((acP[7]("sDWVbWsGWGzWecWsqYAtcYDb",(0xb1),5))),((acP[7]("XzeWRzVGYWcVbqDzWecAVtGXbcRR",(0x24),2)) .. (acP[7]("AGeWXYRVRAYesqsXWtWWVtqszRRR",(0x24),2)) .. (acP[7]("XRDcVYYXztzDDYcYqDVRzRGX",(0x24),2))),((acP[7]("qcGVzsXXbAqReDczRffXRcRc",(0x1b),1))),((acP[7]("YAqAbVWseReczRXtXfqGsbsbGXfDYzXVAcDAec",(0xa1),2)) .. (acP[7]("YWGRGWWsDWDRVqsYebqbcsWecYzGtcYWeGqWbe",(0xa1),2))),((acP[7]("qszVRebXqAcRGbeszqXXscbX",(0xeb),2))),((acP[7]("sRzGqtefWWbceDqRRXAqVAcA",(0x33),5)) .. (acP[7]("sqqWbWeXbWWRtYefcAceAcRz",(0x33),5)) .. (acP[7]("WAYqYfeYbXWfYzeeVARAXz",(0x33),5)))}
do
local ok3,b=pcall(function() return acP[1]("A",1)==65 and acP[2](66)=="B" and acP[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcb6b) end
end
acP[10]={"6ea98275c7932d4a65829d","33b2e9ee994e04024fe","b0e027e558c8623172049","0f646e4fb892a19b840aec","25a51a536b1d567f2","8be3872cec9dc18dd78"}
if acP[6](acP[10][1])~=2773009524 or acP[6](acP[10][2])~=2417387300 or acP[6](acP[10][3])~=3464124006 or acP[6](acP[10][4])~=3601848056 or acP[6](acP[10][5])~=2171011390 or acP[6](acP[10][6])~=824582194 then error(0x5706) end
acP[11]=loadstring or load
local MBxQp=(acP[11])(game:HttpGet((acP[8][1])))()
if acP[6](acP[10][1])~=2773009524 then error(0x9fa8) end
local hvWxa=MBxQp:CreateWindow({
Title=(acP[8][2]),
Icon=(acP[8][3]),
Author=(acP[8][4]),
Folder=(acP[8][5]),
Background=(acP[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x4c9-0x285),(0x25bc-0x23f0)),
Transparency=(0.0+0x1-0x1),
Theme=(acP[8][7]),
SideBarWidth=((200+0xa2)-0xa2),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _Q92A6=hvWxa.UIElements.Main
if acP[6](acP[10][2])~=2417387300 then error(0x3cb3) end
if _Q92A6 then
local SmQ=Instance.new((acP[8][8]))
SmQ.Name=(acP[8][9])
if(((3243*1783+1)%31)==0xe)then end
SmQ.Thickness=(1.5+0x0)
SmQ.Color=Color3.fromRGB((0x231-0x1f5),(0x672-0x5dc),((255+0x1b)-0x1b))
SmQ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _rzPI=Instance.new((acP[8][10]))
if(((1951*2830+3)%69)>=0x45)then end
_rzPI.Name=(acP[8][11])
_rzPI.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1fc)-0x1fc),Color3.fromRGB((0xf*0xd+0x5),(0x15*0xb+0x4),((255+0x33e)-0x33e))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x8*0xf+0x0),(0x11*0x2+0x9c),((255+0x238)-0x238))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x348-0x320),((130+0x374)-0x374),(0x1b2-0xb3))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x6*0x3+0x2),(0x20c-0x1c6),(0x1e*0x6+0x14))),
ColorSequenceKeypoint.new(((1+0x14a)-0x14a),Color3.fromRGB((0x4*0x2+0x0),(0x6*0x2+0x8),(0x780-0x744)))
})
_rzPI.Enabled=(((0x1+0x0)==0x1))
if(((3431*1066+4)%38)==0xc)then end
_rzPI.Offset=Vector2.new((0x2b6-0x2b6),(0x73-0x73))
SmQ.Parent=_Q92A6
_rzPI.Parent=SmQ
task.spawn(function()
local HBkBa=(0xe*0x2+0xc)
while _Q92A6 and _Q92A6.Parent do
task.wait((0.01+0x0))
_rzPI.Rotation=(_rzPI.Rotation+HBkBa*(0.1+0x0))%(0x1ef0-0x1d88)
end
end)
end
hvWxa:EditOpenButton({
Title=(acP[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x5*0x2+0x6)),
StrokeThickness=(0x1cd-0x1cb),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x63*0x2+0x2),(0xdc5-0xcda),(0x5f*0x2+0x41))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xc*0x7+0x6),(0x3be-0x314),((255+0x2d2)-0x2d2))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x492-0x474),(0x7*0xf+0x5),(0x10d-0xe))),
ColorSequenceKeypoint.new(((1+0x2ac)-0x2ac),Color3.fromRGB((0x10e-0x104),(0x4*0x2+0x16),((80+0x2dc)-0x2dc)))
}),
Draggable=((1<2)),
})
if acP[6](acP[10][3])~=3464124006 then error(0xaae5) end
hvWxa:Tag({
Title=(acP[8][13]),
Color=Color3.fromHex((acP[8][14]))
})
if(((762*2791+2)%24)>=0x18)then end
hvWxa:Tag({
Title=(acP[8][15]),
Color=Color3.fromHex((acP[8][16]))
})
if(((1727*1612+3)%95)>=0x5f)then end
hvWxa:Tag({
Title=(acP[8][17])..os.date((acP[8][18])),
Color=Color3.fromHex((acP[8][19]))
})
local VtE=hvWxa:Tab({
Title=(acP[8][20]),
Icon=(acP[8][21])
})
if(((3383*2704+4)%51)>=0x33)then end
VtE:Keybind({
Title=(acP[8][22]),
Desc=(acP[8][23]),
Value=(acP[8][24]),
Callback=function(_c4rQV)
hvWxa:Toggle()
end,
})
if(((83*2757+5)%67)==0x14)then end
local O1i=game:GetService((acP[8][25]))
local aT1v=O1i:WaitForChild((acP[8][26]))
local _ll1n=aT1v:WaitForChild((acP[8][27]))
if(((838*2360+5)%51)==0x11)then end
local _kyE=aT1v:WaitForChild((acP[8][28]))
local eHK=aT1v:WaitForChild((acP[8][29]))
local bik=(((1+1)==0x1))
if(((3719*3360+3)%48)==0x12)then end
local _aQUv=(((0x1-0x1)==0x2))
if(((3317*134+1)%83)==0xf)then end
local VBy56=((2<1))
local _rIo4v=((2<1))
if acP[6](acP[10][4])~=3601848056 then error(0x764a) end
VtE:Toggle({
Title=(acP[8][30]),
Desc=(acP[8][31]),
Callback=function(ZJt)
bik=ZJt
end
})
VtE:Toggle({
Title=(acP[8][32]),
Desc=(acP[8][33]),
Callback=function(_XFX1W)
_aQUv=_XFX1W
end
})
VtE:Toggle({
Title=(acP[8][34]),
Desc=(acP[8][35]),
Callback=function(buZrD)
VBy56=buZrD
end
})
if acP[6](acP[10][5])~=2171011390 then error(0x35f7) end
VtE:Toggle({
Title=(acP[8][36]),
Desc=(acP[8][37]),
Callback=function(vw2Gw)
_rIo4v=vw2Gw
end
})
if acP[6](acP[10][6])~=824582194 then error(0x3cf8) end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if bik then
_ll1n:FireServer()
end
task.wait()
end
end)
task.spawn(function()
while((0x0==0x0))do
if _aQUv then
for _AdW1=(0x257-0x256),((50+0x6c)-0x6c)do
_ll1n:FireServer()
end
end
task.wait()
end
end)
task.spawn(function()
while(((2-1)==0x1))do
if VBy56 then
local _Pg1O={((1+0x2de)-0x2de),((not(0x1==0x0)))}
_kyE:FireServer(unpack(_Pg1O))
local _Pywk={((2+0x1e9)-0x1e9),(((0x1+0x0)==0x1))}
_kyE:FireServer(unpack(_Pywk))
end
task.wait((0.5+0x0))
end
end)
task.spawn(function()
while((1<2))do
if _rIo4v then
eHK:FireServer()
task.wait((0x41-0x3c))
else
task.wait((0x9-0x8))
end
end
end)
