--[[ This file is protected by ylw ]]
local IT={}
IT[1],IT[2],IT[3]=string.byte,string.char,table.concat
IT[4]=(function()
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
IT[6]=function(s)
local h=0
for i=1,#s do h=(h*131+IT[1](s,i))%0x100000000 end
return h%0x100000000
end
IT[5]={}
do local t="ebtVYGRDAcqXzsfW" for i=1,#t do IT[5][IT[1](t,i)]=i-1 end end
IT[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=IT[2](IT[4](IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=IT[2]((IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=IT[4](IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)],(k*j)%256) o[j]=IT[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=IT[2]((IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=IT[2](IT[4](IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=IT[5][IT[1](s,i*2-1)]*16+IT[5][IT[1](s,i*2)] o[j]=IT[2]((255-((e-(k+j*9)%256))%256)) end
end
return IT[3](o)
end
IT[8]={((IT[7]("WbstzDXeXffezAsXDVRWRzeRGttXVXVYbzbYWRfVWAsAsY",(0x8c),1)) .. (IT[7]("WRzAzDqGqVqfzccDRfRVVYDbGeVXtVtXGAYDXtXWXeAGzG",(0x8c),1)) .. (IT[7]("WzzezefWqGXWARceDttbDRYcGztzReVbeAbWfsXffcstzV",(0x8c),1))),((IT[7]("XVXRfRcDAXARcR",(0xda),6))),((IT[7]("ceAbcqDf",(0xd8),1))),((IT[7]("zszXcGzbsDzc",(0x56),5))),((IT[7]("DXRAtARDRVGAVA",(0xe5),2))),((IT[7]("eqbbezeVebzVXVqffbsffYsVsXzVAqXqzbXqDDczqVXt",(0x59),4)) .. (IT[7]("efbYzczYXWXAfffAsXfYcWsszDsAAXzcXDXVXXDtqRcf",(0x59),4)) .. (IT[7]("eVebeXztWXfqfsfsqcsfsszzzszRXXXXzbzYXRqWqscq",(0x59),4)) .. (IT[7]("eRWzzczqzDXWXYXYXVqsqYqecccVcGAGztXXqW",(0x59),4))),((IT[7]("DctbVbts",(0x9d),5))),((IT[7]("VfAsWAzRWVXtzfDA",(0x2d),3))),((IT[7]("WzWXWAWYfWzDstsXzXcq",(0x51),2))),((IT[7]("sezbzzWzWeWeWfWWWVsY",(0xc1),5))),((IT[7]("qVqeqecVAWAcRWcbRqGbGbDt",(0xac),6))),((IT[7]("VAGctAffDebtRR",(0xa2),3))),((IT[7]("tWGtDzbAYsqAWtAecR",(0xbc),1)) .. (IT[7]("tzDAGGbRYGXtWeqqcA",(0xbc),1))),((IT[7]("AtAzDYDfRRDeYR",(0x1c),2))),((IT[7]("fbWWttWRzWbe",(0x22),2))),((IT[7]("zGXGYRYXGzbDeY",(0xd9),1))),((IT[7]("GADsGetVYeYbtcYGRVVbYzRqsXzY",(0x5d),5))),((IT[7]("efDDbzbbGqbDbAtY",(0x14),5))),((IT[7]("stYAbRGzWsVDfA",(0xda),3))),((IT[7]("fsVsVRqbzGRe",(0x1e),3))),((IT[7]("AqAVAVcG",(0x72),5))),((IT[7]("GRteetGtVcGb",(0x57),5)) .. (IT[7]("GYeAVDGWVADV",(0x57),5)) .. (IT[7]("GRbfteGWVtRV",(0x57),5))),((IT[7]("zbqzqAqeAYcfAXAVDfRe",(0x7),2))),((IT[7]("bRebWsWGscWVfesAsVXG",(0x5c),2))),((IT[7]("DAcAsfbcqAVfXqRqsffAAczf",(0xa0),3))),((IT[7]("GtbbRRYfWGYctssqbRWzXW",(0x9d),6)) .. (IT[7]("bXRqVbWGtbtfftVetAzAef",(0x9d),6)) .. (IT[7]("DDRbeDGXVWfzbqtAsbtAfA",(0x9d),6))),((IT[7]("qccXDbRARfRcRzRYDR",(0x7c),5)) .. (IT[7]("cWqsDGRXDGRXRqDG",(0x7c),5))),((IT[7]("eRfXeWqtYRXfXfWtDDfqtfRV",(0x54),3)) .. (IT[7]("XDzqqzAtYRsqbfVtAYefbfDV",(0x54),3)) .. (IT[7]("tYGqGfstGRAqAzqefRsXGftV",(0x54),3)) .. (IT[7]("qXeWbtWRtXqzstXRRqYfzt",(0x54),3))),((IT[7]("VfRqDRttcfqqtRetRsXc",(0x4c),3))),((IT[7]("tWeGbsbDtRbseceAfYWR",(0xb3),5))),((IT[7]("AAqbYRDXcetzGfDAef",(0xee),6)) .. (IT[7]("cGqzYGRYDXtqAtRYes",(0xee),6))),((IT[7]("ffXVfXetccsqqsDX",(0x5b),6)) .. (IT[7]("XqeXeeqtzqzzAGzG",(0x5b),6)) .. (IT[7]("fYefqqsWWYceztsz",(0x5b),6)) .. (IT[7]("eRXVbeWfcAsWssDf",(0x5b),6)) .. (IT[7]("WeeDqeXWsRAGsq",(0x5b),6))),((IT[7]("VcYqRfbeeR",(0x23),3)) .. (IT[7]("fcsqtfGebG",(0x23),3)) .. (IT[7]("XcqXcWebbR",(0x23),3)) .. (IT[7]("beGG",(0x23),3))),((IT[7]("VGtGbctGbVessVesWWeceDWqWAfzqXzYsXsXsbsbzGqDXczV",(0x39),4)) .. (IT[7]("VctztqbfffWebeefWzWRWzsAfWfWfGfGscXtsfzAzzzszD",(0x39),4))),((IT[7]("AWWVtXRXbbeeGeGRRbVcRYRe",(0x5a),1))),((IT[7]("tfzAWzbbqszfsccezRsXDDqczVGc",(0x39),6)) .. (IT[7]("sbWVbsXReffGcXXsXYAbsRXfRGcb",(0x39),6)) .. (IT[7]("estYXsszWVqtWXfXAcscscRXczqs",(0x39),6))),((IT[7]("YzVfVRVqbb",(0xbd),2))),((IT[7]("qActRsRA",(0xd9),1))),((IT[7]("YRYbbWfYtWbXbVecbVff",(0x93),2))),((IT[7]("qVAsRADVDbYVGett",(0xde),1)) .. (IT[7]("XccDRqRRYWYsYXVt",(0xde),1))),((IT[7]("ARXqbWqe",(0x24),3)) .. (IT[7]("sRWqXfzt",(0x24),3)) .. (IT[7]("sDcqXfeb",(0x24),3)) .. (IT[7]("sDYXGftb",(0x24),3))),((IT[7]("GsDDRGDY",(0x6),5)) .. (IT[7]("RRDbDYRz",(0x6),5)) .. (IT[7]("RqDRYRRz",(0x6),5)) .. (IT[7]("ReReDYDW",(0x6),5)) .. (IT[7]("Rq",(0x6),5)))}
do
local ok3,b=pcall(function() return IT[1]("A",1)==65 and IT[2](66)=="B" and IT[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6096) end
end
IT[10]={"7b4a37d8f355b1c04f07a","4dd79a6e695e7589","c5d33c64bd22b078e6a26ac56","cf45234923eeaf27","c2e19110819df78d5876e7d8"}
if IT[6](IT[10][1])~=3012658103 or IT[6](IT[10][2])~=847341432 or IT[6](IT[10][3])~=651677699 or IT[6](IT[10][4])~=3933778257 or IT[6](IT[10][5])~=594980755 then error(0xe345) end
IT[11]=loadstring or load
local CoZc=(IT[11])(game:HttpGet((IT[8][1])))()
local _D8EM=CoZc:CreateWindow({
Title=(IT[8][2]),
Icon=(IT[8][3]),
Author=(IT[8][4]),
Folder=(IT[8][5]),
Background=(IT[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset(((580+0xbd)-0xbd),(0x280-0xb4)),
Transparency=(0.0+0x0),
Theme=(IT[8][7]),
SideBarWidth=(0x31*0x2+0x66),
ScrollBarEnabled=((not(0x1==0x0))),
})
if IT[6](IT[10][1])~=3012658103 then error(0xff22) end
local kBH=_D8EM.UIElements.Main
if kBH then
local pEC=Instance.new((IT[8][8]))
if IT[6](IT[10][2])~=847341432 then error(0x8920) end
pEC.Name=(IT[8][9])
pEC.Thickness=(1.5+0x0)
pEC.Color=Color3.fromRGB((0x380-0x344),(0x41*0x2+0x14),(0x9f6-0x8f7))
if IT[6](IT[10][3])~=651677699 then error(0x839e) end
pEC.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((790*2455+2)%15)==0x9)then end
local ByK=Instance.new((IT[8][10]))
ByK.Name=(IT[8][11])
ByK.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x308-0x308),Color3.fromRGB((0x640-0x578),((235+0x384)-0x384),(0x31*0x2+0x9d))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x9*0x2+0x66),(0x8*0x17+0x6),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x3*0x2+0x22),(0xa*0xd+0x0),((255+0x28)-0x28))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0xda)-0xda),(0x15*0x2+0x1c),(0x5*0x28+0x0))),
ColorSequenceKeypoint.new((0x1ff-0x1fe),Color3.fromRGB((0x2*0x4+0x0),(0x2b7-0x2a3),(0x924-0x8e8)))
})
if(((2706*2124+6)%74)==0x1f)then end
ByK.Enabled=((not(0x1==0x0)))
if IT[6](IT[10][4])~=3933778257 then error(0xaf32) end
ByK.Offset=Vector2.new((0x1b4-0x1b4),(0x0-0x0))
if(((1307*1326+4)%65)==0x24)then end
pEC.Parent=kBH
if(((2054*1279+4)%31)==0x1)then end
ByK.Parent=pEC
if(((745*1298+2)%66)==0x1)then end
task.spawn(function()
local n2Qmh=(0x3*0x2+0x22)
while kBH and kBH.Parent do
task.wait((0.01+0x1-0x1))
ByK.Rotation=(ByK.Rotation+n2Qmh*(0.1*1.0))%(0xad*0x2+0xe)
end
end)
end
_D8EM:EditOpenButton({
Title=(IT[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x189-0x179)),
StrokeThickness=((2+0x103)-0x103),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x30c-0x30c),Color3.fromRGB((0x1ce8-0x1c20),((235+0xe6)-0xe6),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x924-0x8ca),(0x37d-0x2d3),(0x223-0x124))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1a*0x1+0x4),(0xd*0x2+0x54),(0x7c*0x2+0x7))),
ColorSequenceKeypoint.new((0xb-0xa),Color3.fromRGB((0xc8-0xbe),(0x1e*0x1+0x0),(0x910-0x8c0)))
}),
Draggable=((not(0x1==0x0))),
})
if IT[6](IT[10][5])~=594980755 then error(0x15bd) end
_D8EM:Tag({
Title=(IT[8][13]),
Color=Color3.fromHex((IT[8][14]))
})
_D8EM:Tag({
Title=(IT[8][15]),
Color=Color3.fromHex((IT[8][16]))
})
if IT[6](IT[10][1])~=3012658103 then error(0x3e37) end
_D8EM:Tag({
Title=(IT[8][17])..os.date((IT[8][18])),
Color=Color3.fromHex((IT[8][19]))
})
if(((697*418+1)%23)>=0x17)then end
local Zak=_D8EM:Tab({
Title=(IT[8][20]),
Icon=(IT[8][21]),
})
Zak:Keybind({
Title=(IT[8][22]),
Desc=(IT[8][23]),
Value=(IT[8][24]),
Callback=function(_bXwKr)
_D8EM:Toggle()
end,
})
if IT[6](IT[10][2])~=847341432 then error(0x58eb) end
Zak:Button({
Title=(IT[8][25]),
Desc=(IT[8][26]),
Callback=function()
local VJv
VJv=hookmetamethod(game:GetService((IT[8][27]))[(IT[8][28])].Mine,(IT[8][29]),function(self,...)
local _ABr97={...}
if getnamecallmethod()==(IT[8][30])then
_ABr97[((2+0x31b)-0x31b)]=(0x26-0x25)
end
return VJv(self,unpack(_ABr97))
end)
end
})
if IT[6](IT[10][3])~=651677699 then error(0x4e69) end
local _jjWf=((2<1))
Zak:Toggle({
Title=(IT[8][31]),
Desc=(IT[8][32]),
Value=(((1+1)==0x1)),
Callback=function(Rnogp)
_jjWf=Rnogp
while _jjWf and task.wait()do
for _tvPjA,BkxF6 in pairs(workspace.Items:GetChildren())do
if BkxF6 then
local YedsC={BkxF6.Name}
game:GetService((IT[8][33])):FindFirstChild((IT[8][34])).CollectItem:FireServer(unpack(YedsC))
end
end
end
end
})
if(((3962*1025+2)%29)>=0x1d)then end
local Awz7=((not(0x0==0x0)))
if IT[6](IT[10][4])~=3933778257 then error(0x5efa) end
Zak:Toggle({
Title=(IT[8][35]),
Desc=(IT[8][36]),
Value=(((1+1)==0x1)),
Callback=function(_r0v)
Awz7=_r0v
while Awz7 and task.wait()do
for Dtb8o,PgzL in pairs(workspace:GetChildren())do
if PgzL:IsA((IT[8][37]))and PgzL:GetAttribute((IT[8][38]))==(IT[8][39])then
game.Players.LocalPlayer.Character:FindFirstChild((IT[8][40])).CFrame=PgzL:FindFirstChild((IT[8][41])).CFrame
game:GetService((IT[8][42])).Ml.SellInventory:FireServer()
break
end
end
end
end
})
