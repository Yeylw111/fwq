--[[ This file is protected by ylw ]]
local CIs={}
CIs[1],CIs[2],CIs[3]=string.byte,string.char,table.concat
CIs[4]=(function()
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
CIs[6]=function(s)
local h=0
for i=1,#s do h=(h*131+CIs[1](s,i))%0x100000000 end
return h%0x100000000
end
CIs[5]={}
do local t="DAVtqGRzcWeXfYbs" for i=1,#t do CIs[5][CIs[1](t,i)]=i-1 end end
CIs[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=CIs[2](CIs[4](CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=CIs[2]((CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=CIs[4](CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)],(k*j)%256) o[j]=CIs[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=CIs[2]((CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=CIs[2](CIs[4](CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=CIs[5][CIs[1](s,i*2-1)]*16+CIs[5][CIs[1](s,i*2)] o[j]=CIs[2]((255-((e-(k+j*9)%256))%256)) end
end
return CIs[3](o)
end
CIs[8]={((CIs[7]("YcfscsYAXqXbzqRYzAetWWWRcszf",(0xd),2)) .. (CIs[7]("YYfYYGfcfVesXzeteeeGcXWzctcc",(0xd),2)) .. (CIs[7]("eDWWWVYAXsfGeeWzRRWYWccGqWcc",(0xd),2)) .. (CIs[7]("WbYXfGXXXcXqzqXAWYWGWXGAqcqt",(0xd),2)) .. (CIs[7]("YfYWfbcAXeebWseqGsWzcXzfcA",(0xd),2))),((CIs[7]("RXRbWbqsqttbqb",(0x92),6))),((CIs[7]("RqRYqbqe",(0x4),1))),((CIs[7]("tzAXqsDGbGbA",(0x48),1))),((CIs[7]("VVAbbAstcVsRYW",(0x61),1))),((CIs[7]("GYqfqsqbtVzbRcRGVetWVztbVftbzADADe",(0x19),5)) .. (CIs[7]("GcAzRVGXtcVctDzXzfRAzftftDtYtDqYAz",(0x19),5)) .. (CIs[7]("GqqsAqqfVqVVtqRGVGtGtVtVVezttVDtDf",(0x19),5)) .. (CIs[7]("GXAzGVGtVDVtVVAGVWtsVqtctGtttbDRte",(0x19),5)) .. (CIs[7]("DqDsDVDczAzAzbzVzWRGRDRqRDzVVsDfDV",(0x19),5))),((CIs[7]("WAcAcWWY",(0xd9),6))),((CIs[7]("WXcfzsztRccDcARf",(0xb9),6))),((CIs[7]("RARDGYGWGqVftzqDtDss",(0xb6),2))),((CIs[7]("fcfGfGXcXqebWqXReXWR",(0xe3),6))),((CIs[7]("eqWzczcqzcRbzcqRGYRRGRVG",(0xdc),2))),((CIs[7]("WAWqfqzGRWRqzq",(0xb8),6))),((CIs[7]("VeGXDXbWqq",(0x57),2)) .. (CIs[7]("GsAeADqeDD",(0x57),2)) .. (CIs[7]("tVVXGVAXDf",(0x57),2)) .. (CIs[7]("AGstqG",(0x57),2))),((CIs[7]("GbfRXRfDXffeXe",(0xbd),5))),((CIs[7]("bbsqWsfDbXcqezYGRzfqcqqbWWWeVs",(0x10),6))),((CIs[7]("sqWfWXeReGYRYW",(0x6a),5))),((CIs[7]("tsGVfGeAbfXVcfYqzqRWXbRGcceW",(0xbd),2))),((CIs[7]("beVDDsfRDGsqXsbe",(0x7),6))),((CIs[7]("DXDzDDszbqYbfV",(0x98),2))),((CIs[7]("feXceeYDXcct",(0x16),5))),((CIs[7]("VtVDWssfVXWW",(0xae),3))),((CIs[7]("cftqGDzbAG",(0x56),4)) .. (CIs[7]("tRcGGzARzR",(0x56),4)) .. (CIs[7]("VeGtcVqDVc",(0x56),4)) .. (CIs[7]("ceVstb",(0x56),4))),((CIs[7]("XtczWfRDRAzAqzGGVsVV",(0xd4),1))),((CIs[7]("AWVXVqVDVzDAAADYDGDb",(0x34),4))),((CIs[7]("bYeWeWceWeRt",(0xb2),1)) .. (CIs[7]("YbXcXfcVeDzq",(0xb2),1)) .. (CIs[7]("YDXbXccAWR",(0xb2),1))),((CIs[7]("tWttVRARVDbc",(0x9c),2))),((CIs[7]("AfqDtcVYtDDYVeVqARVG",(0x22),4))),((CIs[7]("VVDeAesVbVbVbf",(0x3a),5))),((CIs[7]("WeeGcAcVceRVzsqD",(0xbd),1))),((CIs[7]("XcbtzfWsfYGscGzfqRzsRfVe",(0x8),6))),((CIs[7]("YzezbGXAbGbcWRDfDR",(0x24),1)) .. (CIs[7]("YqcqbYzcqYWqYDDtzf",(0x24),1)) .. (CIs[7]("cWWWzeXbfWYtGR",(0x24),1))),((CIs[7]("RDDWAqqctDGfttRtGzAbcseb",(0x79),1))),((CIs[7]("GADqbVqAARsYtRfcbVVtstYeqsGV",(0x90),4)) .. (CIs[7]("GAAGsDqADssWcVzcVWbeYeRDqsDs",(0x90),4)) .. (CIs[7]("seAGqWYsAqtcYXYAVescscGY",(0x90),4))),((CIs[7]("ARfcVqVWWDRAXfcGzeXARecz",(0x9),3))),((CIs[7]("YYXsWAYXfXbfessbbDXqbebRXf",(0x99),5)) .. (CIs[7]("XcXsYfcqbRRqzRReecfVYszRRX",(0x99),5)) .. (CIs[7]("AGADYYWAfbzqRWzseeszfAzs",(0x99),5))),((CIs[7]("XzbXYtRtAWDcqcAWzztfqXRz",(0x52),1))),((CIs[7]("RAsXAWqsbsDcqtAGbf",(0x82),4)) .. (CIs[7]("RAAGsXqsDcADqtDDYe",(0x82),4)) .. (CIs[7]("ecGYsRszqfsqsezRzW",(0x82),4)) .. (CIs[7]("GsVtsbWsqfDzbYzs",(0x82),4)))}
do
local ok3,b=pcall(function() return CIs[1]("A",1)==65 and CIs[2](66)=="B" and CIs[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x674d) end
end
CIs[10]={"549b837ed1e60f","09a9a6cf8620c","bebe3594704f","dab1eca22c6e34318517","df581d89a3b5eeea651"}
if CIs[6](CIs[10][1])~=4140038237 or CIs[6](CIs[10][2])~=1072378838 or CIs[6](CIs[10][3])~=562772314 or CIs[6](CIs[10][4])~=4079818969 or CIs[6](CIs[10][5])~=544685904 then error(0xad68) end
CIs[11]=loadstring or load
local V7ZE=(CIs[11])(game:HttpGet((CIs[8][1])))()
local wHD=V7ZE:CreateWindow({
Title=(CIs[8][2]),
Icon=(CIs[8][3]),
Author=(CIs[8][4]),
Folder=(CIs[8][5]),
Background=(CIs[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x1a*0x16+0x8),(0x1f*0xe+0x1a)),
Transparency=(0.0+0x1-0x1),
Theme=(CIs[8][7]),
SideBarWidth=((200+0x14f)-0x14f),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((1480*1696+2)%69)==0x1)then end
local _Pfinh=wHD.UIElements.Main
if(((3862*1356+6)%74)==0x2f)then end
if _Pfinh then
local U6A=Instance.new((CIs[8][8]))
U6A.Name=(CIs[8][9])
if CIs[6](CIs[10][1])~=4140038237 then error(0x7dba) end
U6A.Thickness=(1.5+0x0)
if(((1460*396+6)%93)==0x20)then end
U6A.Color=Color3.fromRGB((0x39d-0x361),((150+0x198)-0x198),((255+0x21)-0x21))
U6A.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Uf7=Instance.new((CIs[8][10]))
Uf7.Name=(CIs[8][11])
if CIs[6](CIs[10][2])~=1072378838 then error(0x55b1) end
Uf7.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2fd-0x2fd),Color3.fromRGB((0x2ee-0x226),(0x9*0x1a+0x1),(0xa*0x2+0xeb))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x171)-0x171),((190+0x79)-0x79),((255+0x12c)-0x12c))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x59-0x31),(0x18*0x5+0xa),(0x41*0x2+0x7d))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x13*0x1+0x1),((70+0xfe)-0xfe),(0x2*0x64+0x0))),
ColorSequenceKeypoint.new((0x2d8-0x2d7),Color3.fromRGB(((8+0xde)-0xde),(0x5*0x4+0x0),((60+0xe3)-0xe3)))
})
Uf7.Enabled=((1<2))
Uf7.Offset=Vector2.new(((0+0x1c3)-0x1c3),(0x195-0x195))
if CIs[6](CIs[10][3])~=562772314 then error(0x2919) end
U6A.Parent=_Pfinh
if CIs[6](CIs[10][4])~=4079818969 then error(0xc6b3) end
Uf7.Parent=U6A
if CIs[6](CIs[10][5])~=544685904 then error(0xb63b) end
task.spawn(function()
local FSHb=(0x1a*0x1+0xe)
while _Pfinh and _Pfinh.Parent do
task.wait((0.01+0x1-0x1))
Uf7.Rotation=(Uf7.Rotation+FSHb*(0.1+0x0))%((360+0x2c6)-0x2c6)
end
end)
end
if(((1025*1815+3)%87)>=0x57)then end
wHD:EditOpenButton({
Title=(CIs[8][12]),
Icon="",
CornerRadius=UDim.new((0x239-0x239),(0x1c4-0x1b4)),
StrokeThickness=(0xe-0xc),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x289-0x289),Color3.fromRGB(((200+0x316)-0x316),(0x41*0x2+0x69),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x24*0x2+0x12),(0xe*0xc+0x2),(0x43*0x2+0x79))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x12)-0x12),(0x330-0x2c2),((255+0xb9)-0xb9))),
ColorSequenceKeypoint.new((0x150-0x14f),Color3.fromRGB((0x5*0x2+0x0),((30+0xcc)-0xcc),(0x16*0x3+0xe)))
}),
Draggable=((0x0==0x0)),
})
if(((2803*3473+2)%79)==0x4a)then end
wHD:Tag({
Title=(CIs[8][13]),
Color=Color3.fromHex((CIs[8][14]))
})
if CIs[6](CIs[10][1])~=4140038237 then error(0x8daa) end
wHD:Tag({
Title=(CIs[8][15]),
Color=Color3.fromHex((CIs[8][16]))
})
if CIs[6](CIs[10][2])~=1072378838 then error(0xb8c1) end
wHD:Tag({
Title=(CIs[8][17])..os.date((CIs[8][18])),
Color=Color3.fromHex((CIs[8][19]))
})
local SAT0w=wHD:Tab({
Title=(CIs[8][20]),
Icon=(CIs[8][21])
})
if CIs[6](CIs[10][3])~=562772314 then error(0x2ed0) end
SAT0w:Keybind({
Title=(CIs[8][22]),
Desc=(CIs[8][23]),
Value=(CIs[8][24]),
Callback=function(_xwuW)
wHD:Toggle()
end,
})
local GX24=game:GetService((CIs[8][25]))
if CIs[6](CIs[10][4])~=4079818969 then error(0xc805) end
local erlW6=GX24:WaitForChild((CIs[8][26]))
local BvxqY=erlW6:WaitForChild((CIs[8][27]))
if(((733*823+2)%42)>=0x2a)then end
local _zif=erlW6:WaitForChild((CIs[8][28]))
if(((613*1881+3)%36)>=0x24)then end
local k4fHU=erlW6:WaitForChild((CIs[8][29]))
local vCz=((0x0==0x1))
local jIAE=((2<1))
if(((1559*3402+4)%62)>=0x3e)then end
local CBCs=((0x0==0x1))
if CIs[6](CIs[10][5])~=544685904 then error(0xda76) end
local wXy=(((1+1)==0x1))
SAT0w:Toggle({
Title=(CIs[8][30]),
Desc=(CIs[8][31]),
Callback=function(_q5uB)
vCz=_q5uB
end
})
SAT0w:Toggle({
Title=(CIs[8][32]),
Desc=(CIs[8][33]),
Callback=function(Sv6)
jIAE=Sv6
end
})
SAT0w:Toggle({
Title=(CIs[8][34]),
Desc=(CIs[8][35]),
Callback=function(_kxC)
CBCs=_kxC
end
})
if(((2263*1494+3)%32)>=0x20)then end
SAT0w:Toggle({
Title=(CIs[8][36]),
Desc=(CIs[8][37]),
Callback=function(Xd5P)
wXy=Xd5P
end
})
task.spawn(function()
while((0x0==0x0))do
if vCz then
BvxqY:FireServer()
end
task.wait()
end
end)
if(((3824*2033+4)%32)==0xd)then end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if jIAE then
for _R4mJg=(0xc-0xb),(0x1d*0x1+0x15)do
BvxqY:FireServer()
end
end
task.wait()
end
end)
task.spawn(function()
while(((0x1+0x0)==0x1))do
if CBCs then
local DZa2={(0xbf-0xbe),((not(0x1==0x0)))}
_zif:FireServer(unpack(DZa2))
local _jZL9={(0x1a9-0x1a7),((not(0x1==0x0)))}
_zif:FireServer(unpack(_jZL9))
end
task.wait((0.5+0x1-0x1))
end
end)
task.spawn(function()
while((0x0==0x0))do
if wXy then
k4fHU:FireServer()
task.wait((0x4*0x1+0x1))
else
task.wait(((1+0x1be)-0x1be))
end
end
end)
