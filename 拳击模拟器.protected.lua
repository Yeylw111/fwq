--[[ This file is protected by ylw ]]
local Gn={}
Gn[1],Gn[2],Gn[3]=string.byte,string.char,table.concat
Gn[4]=(function()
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
Gn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Gn[1](s,i))%0x100000000 end
return h%0x100000000
end
Gn[5]={}
do local t="zGecAWfYsqXDVRbt" for i=1,#t do Gn[5][Gn[1](t,i)]=i-1 end end
Gn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Gn[2](Gn[4](Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Gn[2]((Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Gn[4](Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)],(k*j)%256) o[j]=Gn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Gn[2]((Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Gn[2](Gn[4](Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Gn[5][Gn[1](s,i*2-1)]*16+Gn[5][Gn[1](s,i*2)] o[j]=Gn[2]((255-((e-(k+j*9)%256))%256)) end
end
return Gn[3](o)
end
Gn[8]={((Gn[7]("ARWVWtWbAezbGsGWAteGcAfsebeWcDcXezcX",(0x11),5)) .. (Gn[7]("WzWDAbWVWeWDWqAbWsebcYfseXeceeYRzVcR",(0x11),5)) .. (Gn[7]("WVAAWVGtzzzWGsGYGeceefezcXfceYcYcAcV",(0x11),5)) .. (Gn[7]("WfzYAfAtWsWXGsWYWVeqeRfscRcAcD",(0x11),5))),((Gn[7]("qGXWXAqVWGsWsV",(0xb6),4))),((Gn[7]("VRDfDYXR",(0xab),1))),((Gn[7]("tetARbebVVRX",(0x34),6))),((Gn[7]("qssWAWsAszYWWW",(0x2),2))),((Gn[7]("AGfczGzGsAAYefsRbsYXzXXVRVRttXqWfWGescXAzWeY",(0xa1),3)) .. (Gn[7]("szDcffVAcAbYcYqRDqcDXDGqDVDtqbVGcAcfqYtzcWfY",(0xa1),3)) .. (Gn[7]("VzVcWeGWeWAYWfqXqsWDqXcRRVWDbbtGRztcYfRAzADY",(0xa1),3)) .. (Gn[7]("sWDADftetVbRGbRtXsVqcXWDfAXWDftYtzDYbY",(0xa1),3))),((Gn[7]("fsfsWzeV",(0xe1),2))),((Gn[7]("eVVtVzRARtRWXVDG",(0x6c),1))),((Gn[7]("seAAbfzqzDWtRbtGzeVf",(0xe2),3))),((Gn[7]("AzcRcRczeVefzVebeczb",(0x5b),6))),((Gn[7]("cAbtbWtsbRVWXWDWDYsbqfYG",(0x69),1))),((Gn[7]("tRRDXeDbVWXDqX",(0xa4),1))),((Gn[7]("XYVzRsXetR",(0x1f),5)) .. (Gn[7]("bcXGbcbRXs",(0x1f),5)) .. (Gn[7]("btteXGtetW",(0x1f),5)) .. (Gn[7]("XfVXbb",(0x1f),5))),((Gn[7]("ceGsezzfzbtAzb",(0x29),6))),((Gn[7]("GWDYbcDWfczAbczeYqGRARqXfsWXGt",(0x71),3))),((Gn[7]("eRADAfAGcVeGGV",(0xf1),4))),((Gn[7]("ccAfDqqWbzXfszVsfsWRDeWqYVqR",(0xb1),2))),((Gn[7]("WqstYbcWYAfcebWq",(0x76),6))),((Gn[7]("fYfqfqescRVzRz",(0x37),1))),((Gn[7]("fcfqGAWGWVtscAeARRtteXVcbVzDXY",(0x85),6))),((Gn[7]("RVRbRYVX",(0x87),4))),((Gn[7]("RqzcGDDt",(0x9e),6)) .. (Gn[7]("zWRcGbee",(0x9e),6)) .. (Gn[7]("zbccVXef",(0x9e),6)) .. (Gn[7]("RVeGzWDt",(0x9e),6)) .. (Gn[7]("zVGY",(0x9e),6))),((Gn[7]("RWRXVbVfReXsXDXcqsXf",(0xf0),6))),((Gn[7]("bqRYXfXVDcqqXWDqDWXe",(0xdc),5))),((Gn[7]("DeAVfXXzAzWqqeceWWseGtAb",(0x31),4))),((Gn[7]("Ys",(0x7f),3))),((Gn[7]("fGeWcRcfzbGYbztXtb",(0x26),1)) .. (Gn[7]("WYGccqcWGWGWbfbD",(0x26),1))),((Gn[7]("qcsRszYzYXAe",(0xf6),2))),((Gn[7]("bRzWzVtDtVtWRAtAbA",(0x52),4)) .. (Gn[7]("GDzqzzzRtXRttqVqbR",(0x52),4)) .. (Gn[7]("GezYzXRtzDtWtqtX",(0x52),4))),((Gn[7]("bqsqDGVRDtbX",(0xf4),1)) .. (Gn[7]("bsXVqRVRDXRA",(0xf4),1)) .. (Gn[7]("bfXXXYVtDVbD",(0xf4),1))),((Gn[7]("sf",(0xf0),3))),((Gn[7]("etcRAccX",(0x1e),4)) .. (Gn[7]("AfcDcAAe",(0x1e),4)) .. (Gn[7]("AecVefAe",(0x1e),4)) .. (Gn[7]("AVAXcAcW",(0x1e),4)) .. (Gn[7]("Ae",(0x1e),4))),((Gn[7]("RfRfVsRADcXY",(0x86),1))),((Gn[7]("qesRYqfDYXffYq",(0xc1),6)) .. (Gn[7]("qDsAsVfRYfszfA",(0xc1),6)) .. (Gn[7]("DXqGYqscYYfeYA",(0xc1),6)) .. (Gn[7]("YzfRfRWc",(0xc1),6))),((Gn[7]("befYXffG",(0xef),3)) .. (Gn[7]("qfWcWAAY",(0xef),3)) .. (Gn[7]("RWcWszsY",(0xef),3)) .. (Gn[7]("beYffWXG",(0xef),3)) .. (Gn[7]("VAAY",(0xef),3))),((Gn[7]("RsVzVRVz",(0x97),4))),((Gn[7]("VDRqRtRfVbVcDVVXDf",(0x82),4)) .. (Gn[7]("RRVYbcRqRYVGVeDD",(0x82),4))),((Gn[7]("VebbRsRVRRRY",(0x7e),4))),((Gn[7]("XcqfsfqzWsszYsfcfVAG",(0xe9),2))),((Gn[7]("eGAWcWcscY",(0x1d),4))),((Gn[7]("VXXsqfXVRVVDqAVWzzYeeqcf",(0x15),1))),((Gn[7]("ADWAcD",(0xd3),2))),((Gn[7]("WzfXfVAWWtezcGeqzt",(0xf5),1)) .. (Gn[7]("ffWVfsAfAAeecYcs",(0xf5),1))),((Gn[7]("RGRYVDRWDVXf",(0x87),1))),((Gn[7]("YRXXqWqeqfsYfcstYqYRYb",(0xbf),4))),((Gn[7]("sWtReRYGeDzfWRAefszYAXfX",(0x60),1))),((Gn[7]("stsDYDft",(0xda),6))),((Gn[7]("AYWWWDWeAXct",(0x6),4)) .. (Gn[7]("WffAWzAXcAWz",(0x6),4)) .. (Gn[7]("fAfeAVARAf",(0x6),4))),((Gn[7]("sqscYfffYzcs",(0xec),2))),((Gn[7]("tDbVzbVGXzsAVfssXXztebszfcsY",(0xb2),3))),((Gn[7]("RbtfbXbX",(0x70),4))),((Gn[7]("cDzqGtGb",(0x33),5)) .. (Gn[7]("zzztzbzf",(0x33),5)) .. (Gn[7]("zVzscVzf",(0x33),5)) .. (Gn[7]("zfGbzbGW",(0x33),5)) .. (Gn[7]("zV",(0x33),5))),((Gn[7]("DsYffffsYRYt",(0x7d),5))),((Gn[7]("WfYsfefzAfYVYeYtYGfWWWAcAYWs",(0x1),5))),((Gn[7]("VGXqXtqtqesVsGXAYzfVWVYz",(0xbb),6))),((Gn[7]("tYXWstVRXGsf",(0xe),5)) .. (Gn[7]("tfszXcVRXADs",(0xe),5)) .. (Gn[7]("tXXYXsVzqtqY",(0xe),5)) .. (Gn[7]("tYXVqeVzXsDe",(0xe),5))),((Gn[7]("zztVtsbGbXbGVDVb",(0x2c),6))),((Gn[7]("zfVYXfRfsfsfYYtftW",(0xd0),3)) .. (Gn[7]("RfVftfcYDfcYqWqf",(0xd0),3))),((Gn[7]("bbRsRARXVcVq",(0x54),5))),((Gn[7]("DYXtXGsWXcqcsqYsYbWXffWtfWce",(0xe5),2)))}
do
local ok3,b=pcall(function() return Gn[1]("A",1)==65 and Gn[2](66)=="B" and Gn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1e87) end
end
Gn[10]={"6a47612041dc","9998dd2d05c1bca6e94e9cdc05","263186223133dd451d8189c801c","e978db67c42e8b0c","7c666ba866dad59"}
if Gn[6](Gn[10][1])~=373229811 or Gn[6](Gn[10][2])~=249552429 or Gn[6](Gn[10][3])~=3644212717 or Gn[6](Gn[10][4])~=3564611449 or Gn[6](Gn[10][5])~=804805400 then error(0x608d) end
Gn[11]=loadstring or load
local kAtUF=(Gn[11])(game:HttpGet((Gn[8][1])))()
local SQs=kAtUF:CreateWindow({
Title=(Gn[8][2]),
Icon=(Gn[8][3]),
Author=(Gn[8][4]),
Folder=(Gn[8][5]),
Background=(Gn[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x378)-0x378),(0x425-0x259)),
Transparency=(0.0+0x1-0x1),
Theme=(Gn[8][7]),
SideBarWidth=((200+0x89)-0x89),
ScrollBarEnabled=((0x0==0x0)),
})
local WTmUu=SQs.UIElements.Main
if WTmUu then
local eeZ=Instance.new((Gn[8][8]))
if Gn[6](Gn[10][1])~=373229811 then error(0x65e4) end
eeZ.Name=(Gn[8][9])
eeZ.Thickness=(1.5+0x1-0x1)
if Gn[6](Gn[10][2])~=249552429 then error(0xdfac) end
eeZ.Color=Color3.fromRGB(((60+0x247)-0x247),(0x47*0x2+0x8),(0x240-0x141))
eeZ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3991*2597+5)%20)==0x6)then end
local _l0wN=Instance.new((Gn[8][10]))
_l0wN.Name=(Gn[8][11])
_l0wN.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xee-0xee),Color3.fromRGB(((200+0x20b)-0x20b),(0x1e*0x7+0x19),((255+0x36a)-0x36a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xc30-0xbb8),(0x8*0x17+0x6),(0x2d*0x2+0xa5))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xc8-0xa0),(0x23*0x3+0x19),(0x3*0x55+0x0))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb*0x1+0x9),(0x15*0x3+0x7),(0x5a*0x2+0x14))),
ColorSequenceKeypoint.new((0x11-0x10),Color3.fromRGB((0x3*0x2+0x2),(0x4*0x2+0xc),(0x26*0x1+0x16)))
})
_l0wN.Enabled=(((0x1+0x0)==0x1))
_l0wN.Offset=Vector2.new((0x29d-0x29d),(0x1ff-0x1ff))
if Gn[6](Gn[10][3])~=3644212717 then error(0x5970) end
eeZ.Parent=WTmUu
_l0wN.Parent=eeZ
task.spawn(function()
local cNFTu=(0x20*0x1+0x8)
while WTmUu and WTmUu.Parent do
task.wait((0.01*1.0))
_l0wN.Rotation=(_l0wN.Rotation+cNFTu*(0.1+0x1-0x1))%((360+0x52)-0x52)
end
end)
end
if Gn[6](Gn[10][4])~=3564611449 then error(0x7269) end
SQs:EditOpenButton({
Title=(Gn[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0xf*0x1+0x1)),
StrokeThickness=(0xbf-0xbd),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x38-0x38),Color3.fromRGB((0x1068-0xfa0),((235+0x2f7)-0x2f7),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x24*0x2+0x12),(0x1b*0x6+0x8),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x1d)-0x1d),(0x1e*0x3+0x14),(0xb*0x17+0x2))),
ColorSequenceKeypoint.new((0x22b-0x22a),Color3.fromRGB((0x3*0x3+0x1),(0xd*0x2+0x4),(0x16*0x2+0x24)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
SQs:Tag({
Title=(Gn[8][13]),
Color=Color3.fromHex((Gn[8][14]))
})
SQs:Tag({
Title=(Gn[8][15]),
Color=Color3.fromHex((Gn[8][16]))
})
SQs:Tag({
Title=(Gn[8][17])..os.date((Gn[8][18])),
Color=Color3.fromHex((Gn[8][19]))
})
local _Asub=SQs:Tab({
Title=(Gn[8][20]),
Icon=(Gn[8][21]),
})
_Asub:Keybind({
Title=(Gn[8][22]),
Desc=(Gn[8][23]),
Value=(Gn[8][24]),
Callback=function(OXP)
SQs:Toggle()
end,
})
if Gn[6](Gn[10][5])~=804805400 then error(0x4fa9) end
local function nuz(_uCe1g,CjL)
task.spawn(function()
while _G[_uCe1g]do
CjL()
task.wait()
end
end)
end
_Asub:Toggle({
Title=(Gn[8][25]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_pbB8y)
_G.p=_pbB8y
if _pbB8y then
nuz((Gn[8][26]),function()
game:GetService((Gn[8][27]))[(Gn[8][28])][(Gn[8][29])]:FireServer()
end)
end
end
})
if Gn[6](Gn[10][1])~=373229811 then error(0xeb94) end
_Asub:Toggle({
Title=(Gn[8][30]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_F5C8)
_G.g=_F5C8
if _F5C8 then
nuz((Gn[8][31]),function()
for _JQVy0=((1+0x27a)-0x27a),(0x180-0x174)do
game:GetService((Gn[8][32]))[(Gn[8][33])][(Gn[8][34])]:FireServer(_JQVy0)
end
end)
end
end
})
if Gn[6](Gn[10][2])~=249552429 then error(0x8313) end
_Asub:Toggle({
Title=(Gn[8][35]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(QTxzk)
_G.task=QTxzk
if QTxzk then
nuz((Gn[8][36]),function()
game:GetService((Gn[8][37]))[(Gn[8][38])][(Gn[8][39])]:InvokeServer((Gn[8][40]))
end)
end
end
})
_Asub:Toggle({
Title=(Gn[8][41]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_oBE)
_G.asc=_oBE
if _oBE then
nuz((Gn[8][42]),function()
game:GetService((Gn[8][43]))[(Gn[8][44])][(Gn[8][45])]:FireServer(((1<2)))
end)
end
end
})
if(((2447*606+3)%80)==0x35)then end
_Asub:Toggle({
Title=(Gn[8][46]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_qO4)
_G.spin=_qO4
if _qO4 then
nuz((Gn[8][47]),function()
game:GetService((Gn[8][48]))[(Gn[8][49])][(Gn[8][50])]:FireServer((Gn[8][51]))
game:GetService((Gn[8][52]))[(Gn[8][53])][(Gn[8][54])]:FireServer((Gn[8][55]))
end)
end
end
})
if(((1885*3132+4)%87)>=0x57)then end
_Asub:Toggle({
Title=(Gn[8][56]),
Desc="",
Value=((0x0==0x1)),
Callback=function(kJv)
_G.freewins=kJv
if kJv then
nuz((Gn[8][57]),function()
game:GetService((Gn[8][58]))[(Gn[8][59])][(Gn[8][60])]:FireServer()
end)
end
end
})
