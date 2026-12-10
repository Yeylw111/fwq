--[[ This file is protected by ylw ]]
local _eo={}
_eo[1],_eo[2],_eo[3]=string.byte,string.char,table.concat
_eo[4]=(function()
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
_eo[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_eo[1](s,i))%0x100000000 end
return h%0x100000000
end
_eo[5]={}
do local t="RsfzeqbVActGDYXW" for i=1,#t do _eo[5][_eo[1](t,i)]=i-1 end end
_eo[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_eo[2](_eo[4](_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_eo[2]((_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_eo[4](_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)],(k*j)%256) o[j]=_eo[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_eo[2]((_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_eo[2](_eo[4](_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_eo[5][_eo[1](s,i*2-1)]*16+_eo[5][_eo[1](s,i*2)] o[j]=_eo[2]((255-((e-(k+j*9)%256))%256)) end
end
return _eo[3](o)
end
_eo[8]={((_eo[7]("czAtVqVeVezRffzWbsVVbXzfVAeGqseRqXeD",(0x7c),5)) .. (_eo[7]("AXAYbeVbbebqbzbeVbVAbYzfVDeYeARVVfeG",(0x7c),5)) .. (_eo[7]("AfcfVbzqzbzGffzYzDbeVDVtbDRYeYeYetet",(0x7c),5)) .. (_eo[7]("AAYsbDbqbXbeffVYVfVWVVzfbGqtqs",(0x7c),5))),((_eo[7]("sGRADARVRzWAYA",(0x85),2))),((_eo[7]("eeeYfXft",(0x24),1))),((_eo[7]("WsXWGcXqWzYq",(0x48),5))),((_eo[7]("GYcscXcDYYqcbb",(0x77),5))),((_eo[7]("GfGcGetGtcbGqGqbAcAbADVGAzbGzfbfbcbfsWeeeGqteAeXRzWXWcWffA",(0xb1),4)) .. (_eo[7]("GztbtWbttAcftzqbceAfVXAbzYVsbcbRqXbAsWqAeVetetRbzGztfcftfz",(0xb1),4)) .. (_eo[7]("tctctWGftecYcGAAAbVDeceteVzWzezezzfYfefRscszsqRqefzGfW",(0xb1),4))),((_eo[7]("XzYqGztq",(0x9a),1))),((_eo[7]("ctAcAXtttzcGcfAV",(0xb6),4))),((_eo[7]("feeceYzAfszYzbfXfqst",(0x19),4))),((_eo[7]("RWWXWVsYRVRqRqWDRRRs",(0x41),4))),((_eo[7]("YqWtWXXcDbXDYbYeYeDGDWYR",(0x68),4))),((_eo[7]("bVeGqAqfsVbzqA",(0x14),5))),((_eo[7]("qXqARXeAzsWRzRefYV",(0xb5),6)) .. (_eo[7]("qDbXRDzffcWfscsAYA",(0xb5),6))),((_eo[7]("RAVXVRsebtfteD",(0x1e),1))),((_eo[7]("WssXtYAeADzzRbRtAA",(0x2a),3)) .. (_eo[7]("zzfXADAeqDbRfVftez",(0x2a),3)) .. (_eo[7]("qWsqGDssWqstzs",(0x2a),3))),((_eo[7]("cbGetWtttqAtAq",(0x88),4))),((_eo[7]("tRWqYAtGYAYcGsDYXGAcWeYfqzeD",(0x21),5))),((_eo[7]("zDVWsXbqfRVVefsR",(0xc),1))),((_eo[7]("AeADWbAYcXtYGV",(0x9a),1))),((_eo[7]("DtGGWRGzXeDA",(0x22),1)) .. (_eo[7]("DGAeYWGsWbWD",(0x22),1)) .. (_eo[7]("DVGGXzGsWVDs",(0x22),1)) .. (_eo[7]("DccWXVGRWYXV",(0x22),1))),((_eo[7]("GXDbGXDs",(0x9f),4))),((_eo[7]("bVDeAtbftX",(0xc0),2)) .. (_eo[7]("DAqDcsGzqA",(0xc0),2)) .. (_eo[7]("VtAbGDAseD",(0xc0),2)) .. (_eo[7]("VAqYtD",(0xc0),2))),((_eo[7]("ffzefYfczRRtstsbRXsV",(0x2b),4))),((_eo[7]("fcAqDXeGVVWRttYVARtX",(0x8b),3))),((_eo[7]("bYzARAqG",(0x6c),2)) .. (_eo[7]("ssbVsRRf",(0x6c),2)) .. (_eo[7]("sssYbRWz",(0x6c),2)) .. (_eo[7]("bXRbsYqG",(0x6c),2)) .. (_eo[7]("fAWD",(0x6c),2))),((_eo[7]("GWeWzsVRWzefteceDe",(0xe1),3)) .. (_eo[7]("qXqsqRefVfXeWVtV",(0xe1),3))),((_eo[7]("WeDzYstsGYAbAb",(0x97),1))),((_eo[7]("RzzsztzqfcRqfbsRRDRfsG",(0x27),5))),((_eo[7]("zszbeqsYssRqWtWVXYsR",(0x4b),6)) .. (_eo[7]("fVfefeRtzfRcWXWGXR",(0x4b),6))),((_eo[7]("YsGGqGcqtAefcYVffebYbGRDzsqsXX",(0xce),6))),((_eo[7]("fsfRsDscRVXY",(0x94),2)) .. (_eo[7]("zfRtseRXsbWD",(0x94),2)) .. (_eo[7]("sDsVRtseRt",(0x94),2))),((_eo[7]("bVeWeteAebefsc",(0xc2),2))),((_eo[7]("VAbGqGbqfYebeXefzcftsR",(0xb7),2))),((_eo[7]("tDtVctcebs",(0x17),2)) .. (_eo[7]("tYcAVccsAY",(0x17),2)) .. (_eo[7]("VWcAczAbcs",(0x17),2)) .. (_eo[7]("tVctAtce",(0x17),2)))}
do
local ok3,b=pcall(function() return _eo[1]("A",1)==65 and _eo[2](66)=="B" and _eo[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4595) end
end
_eo[10]={"5ed246df5f68e0abe667338cdf7","9333f62192de0652b0ac615f3","59b19e12a85a2c032da666e127","f8e6f2872c7d1316b","c4d71a8d3ee45ad0d37df36a2f7","f50a614d9eb3a712cafe7e8"}
if _eo[6](_eo[10][1])~=2327341199 or _eo[6](_eo[10][2])~=2219161081 or _eo[6](_eo[10][3])~=1364043395 or _eo[6](_eo[10][4])~=2406880307 or _eo[6](_eo[10][5])~=1869789218 or _eo[6](_eo[10][6])~=2856339682 then error(0x47a8) end
_eo[11]=loadstring or load
local ZnJoZ=(_eo[11])(game:HttpGet((_eo[8][1])))()
if(((3457*2041+1)%95)==0x18)then end
local q8Q=ZnJoZ:CreateWindow({
Title=(_eo[8][2]),
Icon=(_eo[8][3]),
Author=(_eo[8][4]),
Folder=(_eo[8][5]),
Background=(_eo[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xc3*0x2+0xbe),(0xb7*0x2+0x5e)),
Transparency=(0.0+0x0),
Theme=(_eo[8][7]),
SideBarWidth=(0x27*0x2+0x7a),
ScrollBarEnabled=(((2-1)==0x1)),
})
local n0bX=q8Q.UIElements.Main
if n0bX then
local nBIoi=Instance.new((_eo[8][8]))
nBIoi.Name=(_eo[8][9])
if(((3499*2921+6)%80)==0x9)then end
nBIoi.Thickness=(1.5+0x1-0x1)
if(((2145*3090+1)%91)>=0x5b)then end
nBIoi.Color=Color3.fromRGB(((60+0x1b6)-0x1b6),(0x2e0-0x24a),(0x49*0x2+0x6d))
if(((1571*564+2)%59)==0x3a)then end
nBIoi.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _ov1l=Instance.new((_eo[8][10]))
_ov1l.Name=(_eo[8][11])
if _eo[6](_eo[10][1])~=2327341199 then error(0xe72e) end
_ov1l.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x310-0x310),Color3.fromRGB((0x12c0-0x11f8),(0x13*0x2+0xc5),(0x26*0x6+0x1b))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x27*0x3+0x3),(0x17c0-0x1702),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x35)-0x35),(0x34*0x2+0x1a),(0x16*0xb+0xd))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xdc-0xc8),(0x118-0xd2),(0x24*0x2+0x80))),
ColorSequenceKeypoint.new(((1+0xd2)-0xd2),Color3.fromRGB((0x4*0x2+0x0),(0x230-0x21c),(0xfc-0xc0)))
})
_ov1l.Enabled=(((0x1+0x0)==0x1))
if _eo[6](_eo[10][2])~=2219161081 then error(0x94a2) end
_ov1l.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
nBIoi.Parent=n0bX
_ov1l.Parent=nBIoi
task.spawn(function()
local CqKNF=((40+0x84)-0x84)
while n0bX and n0bX.Parent do
task.wait((0.01*1.0))
_ov1l.Rotation=(_ov1l.Rotation+CqKNF*(0.1+0x1-0x1))%(0x378-0x210)
end
end)
end
if(((165*1862+6)%69)==0x6)then end
q8Q:EditOpenButton({
Title=(_eo[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x2fc-0x2ec)),
StrokeThickness=(0x30b-0x309),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x278-0x278),Color3.fromRGB(((200+0x234)-0x234),(0x9*0x1a+0x1),((255+0x7d)-0x7d))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x16*0x2+0x2e),(0x1d*0x2+0x70),(0x16e9-0x15ea))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0xd*0x2+0x4),(0x22*0x2+0x2a),(0x1e*0x2+0xc3))),
ColorSequenceKeypoint.new((0xf4-0xf3),Color3.fromRGB((0xa*0x1+0x0),(0x327-0x309),(0x355-0x305)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if _eo[6](_eo[10][3])~=1364043395 then error(0x8b1d) end
q8Q:Tag({
Title=(_eo[8][13]),
Color=Color3.fromHex((_eo[8][14]))
})
if(((3657*3119+3)%93)==0xd)then end
q8Q:Tag({
Title=(_eo[8][15]),
Color=Color3.fromHex((_eo[8][16]))
})
q8Q:Tag({
Title=(_eo[8][17])..os.date((_eo[8][18])),
Color=Color3.fromHex((_eo[8][19]))
})
if _eo[6](_eo[10][4])~=2406880307 then error(0xf532) end
local fo08=q8Q:Tab({
Title=(_eo[8][20]),
Icon=(_eo[8][21])
})
if(((1773*3470+4)%63)>=0x3f)then end
fo08:Keybind({
Title=(_eo[8][22]),
Desc=(_eo[8][23]),
Value=(_eo[8][24]),
Callback=function(bNoL1)
q8Q:Toggle()
end,
})
local jO5=nil
jO5=fo08:Toggle({
Title=(_eo[8][25]),
Desc="",
Default=((2<1)),
Callback=function(bDV0)
if bDV0 then
local tdH=game:GetService((_eo[8][26])):WaitForChild((_eo[8][27]),(0x2*0x2+0x1))
if not tdH then return end
tdH=tdH:WaitForChild((_eo[8][28]),(0x2*0x2+0x1))
if not tdH then return end
tdH=tdH:WaitForChild((_eo[8][29]),(0x50-0x4b))
if not tdH then return end
for NC9=((1+0x285)-0x285),((4+0x2fe)-0x2fe)do
local TTlO={(0x2*0x1+0x0),{(0x18e-0x18c),NC9}}
pcall(function()tdH:FireServer(unpack(TTlO))end)
end
if jO5 then
jO5:SetValue((((0x1-0x1)==0x2)))
end
end
end
})
if _eo[6](_eo[10][5])~=1869789218 then error(0x2078) end
local bam=nil
if(((3782*3238+2)%39)>=0x27)then end
fo08:Toggle({
Title=(_eo[8][30]),
Desc="",
Default=((0x0==0x1)),
Callback=function(loDd6)
if bam then
task.cancel(bam)
bam=nil
end
if loDd6 then
bam=task.spawn(function()
local DzuH=game:GetService((_eo[8][31])):WaitForChild((_eo[8][32]),(0x2*0x2+0x1))
if not DzuH then return end
DzuH=DzuH:WaitForChild((_eo[8][33]),(0x2*0x2+0x1))
if not DzuH then return end
DzuH=DzuH:WaitForChild((_eo[8][34]),(0x248-0x243))
if not DzuH then return end
local _ZsT={(0x2*0x1+0x0),{(0x23e-0x23d),(0xd-0xc),(0xe*0x1+0x1)}}
while loDd6 do
pcall(function()DzuH:FireServer(unpack(_ZsT))end)
task.wait((0.1+0x0))
end
end)
end
end
})
