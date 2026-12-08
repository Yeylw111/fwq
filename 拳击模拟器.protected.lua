--[[ This file is protected by ylw ]]
local srW={}
srW[1],srW[2],srW[3]=string.byte,string.char,table.concat
srW[4]=(function()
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
srW[6]=function(s)
local h=0
for i=1,#s do h=(h*131+srW[1](s,i))%0x100000000 end
return h%0x100000000
end
srW[5]={}
do local t="qVDseYWRAbcGtzfX" for i=1,#t do srW[5][srW[1](t,i)]=i-1 end end
srW[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=srW[2](srW[4](srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=srW[2]((srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=srW[4](srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)],(k*j)%256) o[j]=srW[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=srW[2]((srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=srW[2](srW[4](srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=srW[5][srW[1](s,i*2-1)]*16+srW[5][srW[1](s,i*2)] o[j]=srW[2]((255-((e-(k+j*9)%256))%256)) end
end
return srW[3](o)
end
srW[8]={((srW[7]("cYctcRbfbtYfefebARRVADseWAWYWGYcWDecYAYVsfeWsDsbssseDqDeDYzcqcVVqctRft",(0xbe),4)) .. (srW[7]("cDGVbXcYYcYYYqebeDsXRzWGWRWXDWYcYDebeRYVqAeVsqssssfXDAVRVcVczYVWVYqt",(0xbe),4))),((srW[7]("GsWRWtWfDGYRRe",(0xfe),5))),((srW[7]("zGDGtbDA",(0x7f),3))),((srW[7]("eWeAVfsDseVD",(0x17),1))),((srW[7]("bsARAtAftGGRbe",(0xee),5))),((srW[7]("cYcfbsAeRDseseqRYDDGsGseVtVeczXsXDtRbAbzGecRARAXseDsDfqsYs",(0xc0),1)) .. (srW[7]("ceGGAAzGRsWXWtqReRDRDbDXeWVffWXVXbzbbAcbGqGRAYzRWtRXRfeGYt",(0xc0),1)) .. (srW[7]("bDGfAAAsWXWDReebYVVzRfWGYqeqGscYcebDAsXVfDftzDzWRYRtRA",(0xc0),1))),((srW[7]("RAbqbtbq",(0xc7),4))),((srW[7]("WqRVWAecssDGDtDX",(0x19),5))),((srW[7]("cXcqbsARRtbeRbWqWqAV",(0xbb),6))),((srW[7]("XAXbXetezAzAzWcRcGGt",(0xd5),5))),((srW[7]("fsfqfqzstXtbcXzVccbVbVGD",(0xec),6))),((srW[7]("VVDYDeVtzVqYqt",(0x36),4))),((srW[7]("qfcRGzqVteGV",(0xd3),4)) .. (srW[7]("qztRtYXftDtY",(0xd3),4)) .. (srW[7]("qfzGzWqqcDGA",(0xd3),4))),((srW[7]("beGDbtcAbDbfAA",(0x8a),4))),((srW[7]("eYDzVcebDAqbYsVqVcYAecYGDDYsWY",(0xd0),5))),((srW[7]("YcscsbtetsGAGG",(0xbb),5))),((srW[7]("WWDzqfeXsfebsRebYzVVbDcWDYqt",(0x76),1))),((srW[7]("GftRAtAVtcARAAze",(0x4c),5))),((srW[7]("AGbGbYbtbbbeAt",(0x93),4))),((srW[7]("AGRYGcWzYDcWYcYcbVYXDeRGeDVsWR",(0x7a),2))),((srW[7]("tbtctYGR",(0x48),2))),((srW[7]("tWXVAcGszDWfcsGAYeAWcqsW",(0x16),6))),((srW[7]("VY",(0x58),1))),((srW[7]("fDzAGcGGAzbD",(0xa3),1)) .. (srW[7]("zVtbcXGsGRAY",(0xa3),1)) .. (srW[7]("zXtXcGGqAV",(0xa3),1))),((srW[7]("WqeeYcDDDzVY",(0x18),1))),((srW[7]("tDeWzAcfzDeWDcGfVq",(0x54),3)) .. (srW[7]("sDbeccqtXDWRfcXfRs",(0x54),3)) .. (srW[7]("fRcccftsqeecbftD",(0x54),3))),((srW[7]("GDfqzfWeqess",(0x4d),1)) .. (srW[7]("GstYXDWeqVqz",(0x4d),1)) .. (srW[7]("GztstAWWqRsD",(0x4d),1))),((srW[7]("bA",(0xee),3))),((srW[7]("AYGXczAt",(0x6a),5)) .. (srW[7]("GfGbGtbe",(0x6a),5)) .. (srW[7]("GDGfAfbe",(0x6a),5)) .. (srW[7]("GAcAGtAR",(0x6a),5)) .. (srW[7]("GD",(0x6a),5))),((srW[7]("eteDsXsXDYez",(0x8a),6))),((srW[7]("bGcDGqczcsGsGqAYGV",(0xe4),5)) .. (srW[7]("cfGbGqcWGsAXczAeAD",(0xe4),5)) .. (srW[7]("GXcGbecDGDGecb",(0xe4),5))),((srW[7]("WfqfWqqD",(0x8c),3)) .. (srW[7]("VcscbDDe",(0x8c),3)) .. (srW[7]("YbYteWfe",(0x8c),3)) .. (srW[7]("WfVXcstD",(0x8c),3)) .. (srW[7]("qDDe",(0x8c),3))),((srW[7]("sqsVVADe",(0xa9),2))),((srW[7]("sYqXVzVtVcVYVAqAVc",(0x32),5)) .. (srW[7]("qssbVbVXqVVRVfVb",(0x32),5))),((srW[7]("RbAWzDXVRzzb",(0x8d),3))),((srW[7]("cVtqcGGeGqRtcAbDbWbR",(0xab),4))),((srW[7]("scDXDqDeXe",(0xaa),2))),((srW[7]("zbGsbzzXGRfAcRXftscbtDzY",(0x17),5))),((srW[7]("RtAbRe",(0xe0),4))),((srW[7]("fYXsXbXqfAzz",(0x68),4)) .. (srW[7]("XeqDfffAzDff",(0x68),4)) .. (srW[7]("qDqqfcfGfe",(0x68),4))),((srW[7]("GzGsGqGqbWGf",(0xfb),6))),((srW[7]("VXetsRsesADbqYsVVGVXDq",(0x1d),4))),((srW[7]("YYeRWbDsesWeDbYAWAszRfeA",(0x5d),5))),((srW[7]("WDWfeDYW",(0x4),1))),((srW[7]("DfDcDRVYXG",(0xa2),2)) .. (srW[7]("DbDsDGVVqt",(0xa2),2)) .. (srW[7]("DWsqDWDeXt",(0xa2),2)) .. (srW[7]("VYVq",(0xa2),2))),((srW[7]("RfsfsqqtVGqX",(0x2e),1))),((srW[7]("YVeesesfqWDWVAVVqzXYqYXbXbzY",(0x7b),2))),((srW[7]("efeDeDVf",(0xc4),2))),((srW[7]("zWzDtXGzcs",(0x4a),2)) .. (srW[7]("zVtGzsGbGe",(0x4a),2)) .. (srW[7]("tfzAtfttce",(0x4a),2)) .. (srW[7]("GzGA",(0x4a),2))),((srW[7]("VbVXVsfzfeff",(0x4f),1))),((srW[7]("VeDeqAqqDtfqXqtRtsXbGXGsAzAe",(0x3a),1))),((srW[7]("bectcqcqRqbRbqAfAYRbAsWX",(0xba),4))),((srW[7]("zzYztAfXYDXRzqfsWDARWWAV",(0xf),3)) .. (srW[7]("RzbzVAXtbqfRtVqqGDXYeWYV",(0xf),3))),((srW[7]("qYqVXzfWfXfWzqzs",(0x31),6))),((srW[7]("qefbqcVfsqbW",(0xb3),3)) .. (srW[7]("RYecAceXDVcY",(0xb3),3)) .. (srW[7]("DbGcqXeVeY",(0xb3),3))),((srW[7]("tDGtcXbXcbRV",(0x25),2))),((srW[7]("YcYDeeDAeWsWDtVGDVXzqbqDqAzY",(0x88),2)))}
do
local ok3,b=pcall(function() return srW[1]("A",1)==65 and srW[2](66)=="B" and srW[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5fe6) end
end
srW[10]={"7d483414f57b","50f7e0360e16a95bae5496faea7","aceff3b38df42c5c7973dabd9a2","3240758238dfdcdc3fbc0"}
if srW[6](srW[10][1])~=199484327 or srW[6](srW[10][2])~=1792382887 or srW[6](srW[10][3])~=3426519311 or srW[6](srW[10][4])~=3380878156 then error(0x4c5d) end
srW[11]=loadstring or load
local e5ryY=(srW[11])(game:HttpGet((srW[8][1])))()
local _Z1PlZ=e5ryY:CreateWindow({
Title=(srW[8][2]),
Icon=(srW[8][3]),
Author=(srW[8][4]),
Folder=(srW[8][5]),
Background=(srW[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x1220-0xfdc),((460+0x328)-0x328)),
Transparency=(0.0+0x0),
Theme=(srW[8][7]),
SideBarWidth=((200+0x84)-0x84),
ScrollBarEnabled=(((2-1)==0x1)),
})
local NIX=_Z1PlZ.UIElements.Main
if(((4060*2583+1)%70)>=0x46)then end
if NIX then
local KU9=Instance.new((srW[8][8]))
if srW[6](srW[10][1])~=199484327 then error(0xdd87) end
KU9.Name=(srW[8][9])
KU9.Thickness=(1.5*1.0)
KU9.Color=Color3.fromRGB(((60+0x2dd)-0x2dd),(0x7*0x15+0x3),(0x338-0x239))
if srW[6](srW[10][2])~=1792382887 then error(0xb292) end
KU9.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local ry7pb=Instance.new((srW[8][10]))
ry7pb.Name=(srW[8][11])
ry7pb.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x357)-0x357),Color3.fromRGB((0x9*0x2+0xb6),(0x353-0x268),(0x158-0x59))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x2cd)-0x2cd),(0x11d0-0x1112),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x10*0x2+0x8),(0x21e-0x19c),(0x143-0x44))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x294-0x280),(0x126-0xe0),((200+0x27b)-0x27b))),
ColorSequenceKeypoint.new((0x6a-0x69),Color3.fromRGB((0x2*0x2+0x4),(0x6*0x2+0x8),(0x1a4-0x168)))
})
ry7pb.Enabled=((0x0==0x0))
ry7pb.Offset=Vector2.new((0x22c-0x22c),(0x16f-0x16f))
KU9.Parent=NIX
if srW[6](srW[10][3])~=3426519311 then error(0x9c15) end
ry7pb.Parent=KU9
task.spawn(function()
local _Wp0=(0x50-0x28)
while NIX and NIX.Parent do
task.wait((0.01*1.0))
ry7pb.Rotation=(ry7pb.Rotation+_Wp0*(0.1*1.0))%(0x1ab8-0x1950)
end
end)
end
if(((3018*2607+3)%78)==0x10)then end
_Z1PlZ:EditOpenButton({
Title=(srW[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x59)-0x59),(0x4*0x2+0x8)),
StrokeThickness=(0x28-0x26),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x266-0x266),Color3.fromRGB(((200+0x43)-0x43),((235+0x4e)-0x4e),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x5*0x2+0x50),(0xff0-0xf46),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x172-0x154),(0x18*0x4+0xe),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0x24-0x23),Color3.fromRGB((0x2*0x5+0x0),(0x252-0x234),(0x690-0x640)))
}),
Draggable=((1<2)),
})
if(((969*1379+6)%64)==0x33)then end
_Z1PlZ:Tag({
Title=(srW[8][13]),
Color=Color3.fromHex((srW[8][14]))
})
if srW[6](srW[10][4])~=3380878156 then error(0xeb40) end
_Z1PlZ:Tag({
Title=(srW[8][15]),
Color=Color3.fromHex((srW[8][16]))
})
if(((3013*331+3)%27)==0x11)then end
_Z1PlZ:Tag({
Title=(srW[8][17])..os.date((srW[8][18])),
Color=Color3.fromHex((srW[8][19]))
})
local _Eu08=_Z1PlZ:Tab({
Title=(srW[8][20]),
Icon=(srW[8][21]),
})
local function CX3(kdzF1,nGVo)
task.spawn(function()
while _G[kdzF1]do
nGVo()
task.wait()
end
end)
end
if(((3682*2950+3)%81)==0x46)then end
_Eu08:Toggle({
Title=(srW[8][22]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_t4Y)
_G.p=_t4Y
if _t4Y then
CX3((srW[8][23]),function()
game:GetService((srW[8][24]))[(srW[8][25])][(srW[8][26])]:FireServer()
end)
end
end
})
_Eu08:Toggle({
Title=(srW[8][27]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_O3MS)
_G.g=_O3MS
if _O3MS then
CX3((srW[8][28]),function()
for _vkjM=(0xc-0xb),(0xc*0x1+0x0)do
game:GetService((srW[8][29]))[(srW[8][30])][(srW[8][31])]:FireServer(_vkjM)
end
end)
end
end
})
if(((3184*3762+1)%77)>=0x4d)then end
_Eu08:Toggle({
Title=(srW[8][32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(diy3w)
_G.task=diy3w
if diy3w then
CX3((srW[8][33]),function()
game:GetService((srW[8][34]))[(srW[8][35])][(srW[8][36])]:InvokeServer((srW[8][37]))
end)
end
end
})
_Eu08:Toggle({
Title=(srW[8][38]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(mpLhu)
_G.asc=mpLhu
if mpLhu then
CX3((srW[8][39]),function()
game:GetService((srW[8][40]))[(srW[8][41])][(srW[8][42])]:FireServer((((0x1+0x0)==0x1)))
end)
end
end
})
_Eu08:Toggle({
Title=(srW[8][43]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(Qp7qk)
_G.spin=Qp7qk
if Qp7qk then
CX3((srW[8][44]),function()
game:GetService((srW[8][45]))[(srW[8][46])][(srW[8][47])]:FireServer((srW[8][48]))
game:GetService((srW[8][49]))[(srW[8][50])][(srW[8][51])]:FireServer((srW[8][52]))
end)
end
end
})
_Eu08:Toggle({
Title=(srW[8][53]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(eyK)
_G.freewins=eyK
if eyK then
CX3((srW[8][54]),function()
game:GetService((srW[8][55]))[(srW[8][56])][(srW[8][57])]:FireServer()
end)
end
end
})
