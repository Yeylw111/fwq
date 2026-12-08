--[[ This file is protected by ylw ]]
local _Er={}
_Er[1],_Er[2],_Er[3]=string.byte,string.char,table.concat
_Er[4]=(function()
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
_Er[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Er[1](s,i))%0x100000000 end
return h%0x100000000
end
_Er[5]={}
do local t="GtXWYzqscDVARefb" for i=1,#t do _Er[5][_Er[1](t,i)]=i-1 end end
_Er[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Er[2](_Er[4](_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Er[2]((_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Er[4](_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)],(k*j)%256) o[j]=_Er[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Er[2]((_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Er[2](_Er[4](_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Er[5][_Er[1](s,i*2-1)]*16+_Er[5][_Er[1](s,i*2)] o[j]=_Er[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Er[3](o)
end
_Er[8]={((_Er[7]("DcDbDVDtcbztYtWRsVqYszXszAzczfYezzWeYAYYWtWDXz",(0xcb),4)) .. (_Er[7]("DbDDDVcqcVcAYGsGsssGXezXzDqczqzRttGRGsGGbDbqWY",(0xcb),4)) .. (_Er[7]("DzDtDDzGcYsRsWstsAWXqAzVzezetDzXYtYYYYbbYGWbWq",(0xcb),4))),((_Er[7]("sqcVcDctWqqVst",(0xd1),4))),((_Er[7]("WAWbXcte",(0x8a),6))),((_Er[7]("XWcGVbXccAXc",(0xe),3))),((_Er[7]("szcDcccGWzqDsG",(0xd2),4))),((_Er[7]("YYcfGtDqbRYWfRVbcYqAbYWqqRVXYczVstGbRzfscRDWfcfeRGWVzGzqbcbXeDRfYzXVGGRXtcGsqDtbDzRARG",(0x46),3)) .. (_Er[7]("GVeGbsYcbsWefARtGbczzWXDWsceWAttGbXWeqzRbXscDfYztVfGDzYRVXDcDfDYYfDGVqbRsXVRXbDYDVtG",(0x46),3))),((_Er[7]("DfWDGXYf",(0xa),3))),((_Er[7]("fRfAfcfYebAsVqVA",(0x4f),2))),((_Er[7]("DbcRDqcWAVDcDeDeDfDe",(0x6d),5))),((_Er[7]("RDzzcfqAqYztYAfzXXcf",(0xdb),3))),((_Er[7]("fbfXeXRbRWADRWDtVcAtVtsG",(0x27),2))),((_Er[7]("DbcRYRcAcssRzR",(0x9),2))),((_Er[7]("RWsWztVR",(0xbf),2)) .. (_Er[7]("sbADqbsq",(0xbf),2)) .. (_Er[7]("DtcXAXqe",(0xbf),2)) .. (_Er[7]("RXcRczVR",(0xbf),2)) .. (_Er[7]("sqzY",(0xbf),2))),((_Er[7]("GcXqtGtRGqtXbR",(0x16),4))),((_Er[7]("bqVRYDsqDeWVqqcezRWzctXVtR",(0x2f),4)) .. (_Er[7]("AYYfqRVYYRqYDXqtWbczWcXR",(0x2f),4))),((_Er[7]("XRXWGYbAbXfDGW",(0x1e),6))),((_Er[7]("bVReDffAcVcDeecDVWetsVDXtWbY",(0xe6),4))),((_Er[7]("tReqestGRtRXfsVR",(0x80),2))),((_Er[7]("bVfYfcVtVGVeVD",(0x6b),5))),((_Er[7]("tWtzqGGcXWYctzeeWYGtRctb",(0x33),2)) .. (_Er[7]("tftfzbXGGfYVGffVWqbXRcXX",(0x33),2))),((_Er[7]("VtVDVzAc",(0x60),5))),((_Er[7]("eYbDtDAq",(0x96),6)) .. (_Er[7]("WGRVttGb",(0x96),6)) .. (_Er[7]("WGtYRttf",(0x96),6)) .. (_Er[7]("eWXAGYAq",(0x96),6)) .. (_Er[7]("bDtz",(0x96),6))),((_Er[7]("RGbVeRezVbAGctDDDb",(0x85),1)) .. (_Er[7]("bqRReceqAYAXcscc",(0x85),1))),((_Er[7]("bYeResezeWRbVq",(0x4f),2))),((_Er[7]("AYRXRzRXRXVfcDAzDbVWVY",(0x99),4))),((_Er[7]("qDDGcVcA",(0xd5),4)) .. (_Er[7]("DcDGccqY",(0xd5),4)) .. (_Er[7]("cADYcbsc",(0xd5),4)) .. (_Er[7]("cecqqtce",(0xd5),4)) .. (_Er[7]("cAcbDG",(0xd5),4))),((_Er[7]("bYefsfAcRAqzRGDzYsDGcfXbzYsYtt",(0xf1),6))),((_Er[7]("RcWbDXbcbRsG",(0x55),3)) .. (_Er[7]("ADDRtXVDfeYW",(0x55),3)) .. (_Er[7]("bbXXfDceVW",(0x55),3))),((_Er[7]("GVtztAfAfAbceR",(0x4d),1))),((_Er[7]("eqeWeWADftAcVGDRDzDYDf",(0xe8),6))),((_Er[7]("GfGDbRbqRW",(0x79),2)) .. (_Er[7]("GbbVeAbWfb",(0x79),2)) .. (_Er[7]("ftbVbzfcbW",(0x79),2)) .. (_Er[7]("GDbRfRbq",(0x79),2)))}
do
local ok3,b=pcall(function() return _Er[1]("A",1)==65 and _Er[2](66)=="B" and _Er[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x188a) end
end
_Er[10]={"849f359fcbe5ac2d8a6d706158cc","59c229d7cb4900b9679601f63d0","d507f8bec0a992cc831d688","b544dad0765ec77","f676296458455f"}
if _Er[6](_Er[10][1])~=3421499717 or _Er[6](_Er[10][2])~=3891494228 or _Er[6](_Er[10][3])~=3525088805 or _Er[6](_Er[10][4])~=1773824144 or _Er[6](_Er[10][5])~=1128480245 then error(0x78b0) end
_Er[11]=loadstring or load
local ePp=(_Er[11])(game:HttpGet((_Er[8][1])))()
if _Er[6](_Er[10][1])~=3421499717 then error(0xf424) end
local _FW68=ePp:CreateWindow({
Title=(_Er[8][2]),
Icon=(_Er[8][3]),
Author=(_Er[8][4]),
Folder=(_Er[8][5]),
Background=(_Er[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x8e*0x2+0x128),((460+0x317)-0x317)),
Transparency=(0.0+0x0),
Theme=(_Er[8][7]),
SideBarWidth=(0x51*0x2+0x26),
ScrollBarEnabled=(((2-1)==0x1)),
})
local hOFc=_FW68.UIElements.Main
if hOFc then
local r91X=Instance.new((_Er[8][8]))
if _Er[6](_Er[10][2])~=3891494228 then error(0xbbc9) end
r91X.Name=(_Er[8][9])
r91X.Thickness=(1.5+0x0)
r91X.Color=Color3.fromRGB((0x21c-0x1e0),(0x1644-0x15ae),(0x287-0x188))
if(((1066*347+2)%33)>=0x21)then end
r91X.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _M7MRg=Instance.new((_Er[8][10]))
_M7MRg.Name=(_Er[8][11])
_M7MRg.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2e5-0x2e5),Color3.fromRGB((0x9*0x16+0x2),(0x1f3-0x108),((255+0x1c1)-0x1c1))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x618-0x5a0),(0xf*0xc+0xa),(0x3c9-0x2ca))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x528-0x500),(0x3*0x2b+0x1),(0x3b9-0x2ba))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2*0xa+0x0),(0x8*0x8+0x6),(0x1b58-0x1a90))),
ColorSequenceKeypoint.new(((1+0x2cd)-0x2cd),Color3.fromRGB((0x138-0x130),((20+0x1fa)-0x1fa),(0x13*0x3+0x3)))
})
_M7MRg.Enabled=((not(0x1==0x0)))
if _Er[6](_Er[10][3])~=3525088805 then error(0xe554) end
_M7MRg.Offset=Vector2.new(((0+0xcd)-0xcd),((0+0x159)-0x159))
r91X.Parent=hOFc
_M7MRg.Parent=r91X
if _Er[6](_Er[10][4])~=1773824144 then error(0x9618) end
task.spawn(function()
local KSiG=(0x56-0x2e)
while hOFc and hOFc.Parent do
task.wait((0.01+0x0))
_M7MRg.Rotation=(_M7MRg.Rotation+KSiG*(0.1+0x0))%(0x6*0x3c+0x0)
end
end)
end
if _Er[6](_Er[10][5])~=1128480245 then error(0x93bb) end
_FW68:EditOpenButton({
Title=(_Er[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x2eb)-0x2eb),(0xb*0x1+0x5)),
StrokeThickness=((2+0x2c9)-0x2c9),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x190-0x190),Color3.fromRGB((0x44*0x2+0x40),((235+0x19e)-0x19e),((255+0x356)-0x356))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x32a-0x2d0),(0x352-0x2a8),((255+0x6)-0x6))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1fe-0x1e0),(0x294-0x226),((255+0x308)-0x308))),
ColorSequenceKeypoint.new(((1+0x9d)-0x9d),Color3.fromRGB(((10+0x1fe)-0x1fe),((30+0x23b)-0x23b),((80+0x19d)-0x19d)))
}),
Draggable=((1<2)),
})
_FW68:Tag({
Title=(_Er[8][13]),
Color=Color3.fromHex((_Er[8][14]))
})
if(((3122*381+6)%67)>=0x43)then end
_FW68:Tag({
Title=(_Er[8][15]),
Color=Color3.fromHex((_Er[8][16]))
})
if _Er[6](_Er[10][1])~=3421499717 then error(0x5990) end
_FW68:Tag({
Title=(_Er[8][17])..os.date((_Er[8][18])),
Color=Color3.fromHex((_Er[8][19]))
})
local hjR5=_FW68:Tab({
Title=(_Er[8][20]),
Icon=(_Er[8][21])
})
if(((337*4008+3)%50)==0x9)then end
local ncYrH=nil
ncYrH=hjR5:Toggle({
Title=(_Er[8][22]),
Desc="",
Default=((2<1)),
Callback=function(Cs0az)
if Cs0az then
local rEaI=game:GetService((_Er[8][23])):WaitForChild((_Er[8][24]),(0x2*0x2+0x1))
if not rEaI then return end
rEaI=rEaI:WaitForChild((_Er[8][25]),(0x2*0x2+0x1))
if not rEaI then return end
rEaI=rEaI:WaitForChild((_Er[8][26]),(0x5*0x1+0x0))
if not rEaI then return end
for mniwB=(0xe-0xd),(0x14-0x10)do
local klt9v={(0xe5-0xe3),{(0x61-0x5f),mniwB}}
pcall(function()rEaI:FireServer(unpack(klt9v))end)
end
if ncYrH then
ncYrH:SetValue((((1+1)==0x1)))
end
end
end
})
if _Er[6](_Er[10][2])~=3891494228 then error(0xdea3) end
local xRj=nil
if(((957*1332+3)%45)>=0x2d)then end
hjR5:Toggle({
Title=(_Er[8][27]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_jQAQb)
if xRj then
task.cancel(xRj)
xRj=nil
end
if _jQAQb then
xRj=task.spawn(function()
local ZzK=game:GetService((_Er[8][28])):WaitForChild((_Er[8][29]),(0x2*0x2+0x1))
if not ZzK then return end
ZzK=ZzK:WaitForChild((_Er[8][30]),(0x1b1-0x1ac))
if not ZzK then return end
ZzK=ZzK:WaitForChild((_Er[8][31]),(0x351-0x34c))
if not ZzK then return end
local mFRc={(0x2*0x1+0x0),{(0x1b6-0x1b5),(0x1f3-0x1f2),(0x7*0x2+0x1)}}
while _jQAQb do
pcall(function()ZzK:FireServer(unpack(mFRc))end)
task.wait((0.1*1.0))
end
end)
end
end
})
