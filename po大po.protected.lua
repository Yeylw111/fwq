--[[ This file is protected by ylw ]]
local aQ={}
aQ[1],aQ[2],aQ[3]=string.byte,string.char,table.concat
aQ[4]=(function()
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
aQ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+aQ[1](s,i))%0x100000000 end
return h%0x100000000
end
aQ[5]={}
do local t="tcsfXYqGzDAbVRWe" for i=1,#t do aQ[5][aQ[1](t,i)]=i-1 end end
aQ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=aQ[2](aQ[4](aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=aQ[2]((aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=aQ[4](aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)],(k*j)%256) o[j]=aQ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=aQ[2]((aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=aQ[2](aQ[4](aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=aQ[5][aQ[1](s,i*2-1)]*16+aQ[5][aQ[1](s,i*2)] o[j]=aQ[2]((255-((e-(k+j*9)%256))%256)) end
end
return aQ[3](o)
end
aQ[8]={((aQ[7]("YGfqfcfzfzGXGWGbsYfbsAXWtXtecRtXcAct",(0x1e),5)) .. (aQ[7]("XAfcstfAszscfestfsfXsDXWtttDtXXffqcG",(0x1e),5)) .. (aQ[7]("XqsWfsGDGAGeGWGDGzszfztqctXDtctDtWcq",(0x1e),5)) .. (aQ[7]("XVqRszsDssstGWfDfqffffXWcGcWcR",(0x1e),5))),((aQ[7]("fbszWzsGsfczez",(0xa5),2))),((aQ[7]("WWesRbRt",(0x3d),6))),((aQ[7]("ReecDfWGRYRb",(0x7e),4))),((aQ[7]("bYVDVzVtGYADbt",(0x92),4))),((aQ[7]("WXWRRsVfbfeGeYVzDfqzGAGfYRYGqVsVfftXYDRAeYWX",(0x7f),1)) .. (aQ[7]("WtWWDGzsecWsbtzWDYqWscqDXDXsqRfRfDtetYAVezez",(0x7f),1)) .. (aQ[7]("WReRRYDVARAVbfzDRbqzqfGAXeYtcRsbffcWczWeeeeV",(0x7f),1)) .. (aQ[7]("WzVqDGzXeDebWARsVRfDfAsWcbtGGbqcsVtGcc",(0x7f),1))),((aQ[7]("zsVtzVtD",(0x4d),3))),((aQ[7]("ffsssGXffVfXsbst",(0x1d),4))),((aQ[7]("WGVXRWVbWsVtVYRYRqAY",(0xd1),5))),((aQ[7]("fGeWDqeWYqAWXGGVsXtR",(0x58),3))),((aQ[7]("stcftftteXWAeXVsRDWsRsAc",(0x58),2))),((aQ[7]("GfsDftttYfRDWz",(0x32),1))),((aQ[7]("cDsqVGDVtX",(0x6a),3)) .. (aQ[7]("XVRsGXzAXt",(0x6a),3)) .. (aQ[7]("DDsfYtbezt",(0x6a),3)) .. (aQ[7]("AXfVcX",(0x6a),3))),((aQ[7]("bqYqsVAzXAtszc",(0xb3),3))),((aQ[7]("YfXDtDtfbDsqcV",(0x84),6))),((aQ[7]("tfsccVcGcseGes",(0x1b),4))),((aQ[7]("RWbczsVeqWqRVcqRzGbYYWGqeGRz",(0x2),4))),((aQ[7]("tffstceXfGesWYce",(0x1d),4))),((aQ[7]("eXtXeWtYtseReY",(0x2a),4))),((aQ[7]("fRfYzsRtsqeWeX",(0x40),1))),((aQ[7]("eRtbsbcDAD",(0x9f),3))),((aQ[7]("tctecYtVtXeD",(0x4c),4)) .. (aQ[7]("ctcWtAtXWWtA",(0x4c),4)) .. (aQ[7]("cWcVtqtGtt",(0x4c),4))),((aQ[7]("ctctAeRRWWDXVzRRGDAbVYYb",(0x3b),6))),((aQ[7]("RzGsDtVqqqGebGYAYWAbXYqqDVfqYG",(0xb),4))),((aQ[7]("DcDcDYzfzsGGqbzG",(0xc2),6))),((aQ[7]("eqXb",(0x7b),3))),((aQ[7]("XGseRVczsfVs",(0x9f),6))),((aQ[7]("qfDYbsXzzRGAftzXXYcYqzYReD",(0xd7),6)) .. (aQ[7]("qqzbAAXbGRqqfczVXbcqVDfbYz",(0xd7),6)) .. (aQ[7]("DeYVbDGzXfGqzcsYXqGGtDfWYt",(0xd7),6)) .. (aQ[7]("ctAezcfGDXYVcWqtfYtXfW",(0xd7),6))),((aQ[7]("RYVYbcbfAXDeDbqe",(0x25),2))),((aQ[7]("GezszYzz",(0x3e),5))),((aQ[7]("fzVezqXXYzzAqsXXAWYWztGs",(0xfc),3))),((aQ[7]("ztstcDGftRsWqXeWce",(0x61),4))),((aQ[7]("VzbzAXAqDGDszWqs",(0x18),2))),((aQ[7]("YsXbXXfR",(0x36),2)))}
do
local ok3,b=pcall(function() return aQ[1]("A",1)==65 and aQ[2](66)=="B" and aQ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3105) end
end
aQ[10]={"e7043ba76116ac79","85b337b83ed59c468aa553dd66c","117435634cb230bd","7634cde7f4b91f15406","d894511fb200"}
if aQ[6](aQ[10][1])~=2245355535 or aQ[6](aQ[10][2])~=1823530957 or aQ[6](aQ[10][3])~=2227028602 or aQ[6](aQ[10][4])~=1130384717 or aQ[6](aQ[10][5])~=1163904692 then error(0x30a8) end
aQ[11]=loadstring or load
local dIDkH=(aQ[11])(game:HttpGet((aQ[8][1])))()
if(((1161*2815+1)%77)==0x22)then end
local PG0Z=dIDkH:CreateWindow({
Title=(aQ[8][2]),
Icon=(aQ[8][3]),
Author=(aQ[8][4]),
Folder=(aQ[8][5]),
Background=(aQ[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x27*0xe+0x22),(0x219-0x4d)),
Transparency=(0.0*1.0),
Theme=(aQ[8][7]),
SideBarWidth=(0x1a*0x7+0x12),
ScrollBarEnabled=((1<2)),
})
local j8rH=PG0Z.UIElements.Main
if j8rH then
local _w0W=Instance.new((aQ[8][8]))
if(((2292*4075+6)%22)==0x10)then end
_w0W.Name=(aQ[8][9])
if aQ[6](aQ[10][1])~=2245355535 then error(0x5d2c) end
_w0W.Thickness=(1.5+0x0)
if(((653*2826+6)%17)>=0x11)then end
_w0W.Color=Color3.fromRGB(((60+0x68)-0x68),((150+0x21e)-0x21e),(0x5d*0x2+0x45))
_w0W.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local iAH=Instance.new((aQ[8][10]))
iAH.Name=(aQ[8][11])
if aQ[6](aQ[10][2])~=1823530957 then error(0x3953) end
iAH.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d6-0x1d6),Color3.fromRGB((0x19*0x2+0x96),(0x2c1-0x1d6),(0x47*0x2+0x71))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xf8-0x80),(0x193c-0x187e),(0x5b*0x2+0x49))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x224-0x1fc),(0x23*0x2+0x3c),(0x31*0x2+0x9d))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x13*0x1+0x1),(0x14*0x3+0xa),(0x14*0xa+0x0))),
ColorSequenceKeypoint.new((0x19-0x18),Color3.fromRGB((0xbc-0xb4),(0x258-0x244),(0xa*0x6+0x0)))
})
if(((3611*4073+6)%84)==0x16)then end
iAH.Enabled=(((0x1+0x0)==0x1))
if aQ[6](aQ[10][3])~=2227028602 then error(0x3b50) end
iAH.Offset=Vector2.new((0x2b4-0x2b4),(0x0-0x0))
_w0W.Parent=j8rH
if aQ[6](aQ[10][4])~=1130384717 then error(0x70e6) end
iAH.Parent=_w0W
task.spawn(function()
local wKCC=(0x10b-0xe3)
while j8rH and j8rH.Parent do
task.wait((0.01+0x0))
iAH.Rotation=(iAH.Rotation+wKCC*(0.1*1.0))%(0x6f*0x2+0x8a)
end
end)
end
PG0Z:EditOpenButton({
Title=(aQ[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0xc3)-0xc3),(0xe0-0xd0)),
StrokeThickness=(0xa6-0xa4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x296)-0x296),Color3.fromRGB(((200+0x74)-0x74),(0x2c7-0x1dc),(0x7f*0x2+0x1))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x5fa-0x5a0),(0xbf4-0xb4a),((255+0x312)-0x312))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x4*0x2+0x16),(0x20*0x2+0x2e),((255+0x278)-0x278))),
ColorSequenceKeypoint.new((0x21-0x20),Color3.fromRGB((0x5*0x2+0x0),(0x1f8-0x1da),((80+0x15)-0x15)))
}),
Draggable=((1<2)),
})
PG0Z:Tag({
Title=(aQ[8][13]),
Color=Color3.fromHex((aQ[8][14]))
})
PG0Z:Tag({
Title=(aQ[8][15]),
Color=Color3.fromHex((aQ[8][16]))
})
if(((2819*1277+6)%82)>=0x52)then end
PG0Z:Tag({
Title=(aQ[8][17])..os.date((aQ[8][18])),
Color=Color3.fromHex((aQ[8][19]))
})
if aQ[6](aQ[10][5])~=1163904692 then error(0xc57b) end
local VS5KE=PG0Z:Tab({
Title=(aQ[8][20]),
Icon=(aQ[8][21]),
})
if aQ[6](aQ[10][1])~=2245355535 then error(0x2c89) end
local zBiZ=game:GetService((aQ[8][22]))
if(((2425*2892+5)%77)>=0x4d)then end
local fbZ=zBiZ.Packets.Packet.RemoteEvent
if(((1515*3999+6)%96)==0x50)then end
local EInqv=((not(0x0==0x0)))
if(((2920*3886+6)%41)>=0x29)then end
VS5KE:Toggle({
Title=(aQ[8][23]),
Desc=(aQ[8][24]),
Type=(aQ[8][25]),
Default=((not(0x0==0x0))),
Callback=function(bMKNq)
EInqv=bMKNq
if bMKNq then
task.spawn(function()
while EInqv do
fbZ:FireServer(buffer.fromstring((aQ[8][26])))
task.wait((0.0001+0x1-0x1))
end
end)
end
end
})
if(((1780*4041+4)%94)==0x52)then end
local KhNG=(((0x1-0x1)==0x2))
if(((3568*2232+5)%84)==0xf)then end
VS5KE:Toggle({
Title=(aQ[8][27]),
Desc=(aQ[8][28]),
Type=(aQ[8][29]),
Default=((2<1)),
Callback=function(oNtCZ)
KhNG=oNtCZ
if oNtCZ then
task.spawn(function()
while KhNG do
fbZ:FireServer(buffer.fromstring((aQ[8][30])))
task.wait((1e-15*1.0))
end
end)
end
end
})
local _npi=((not(0x0==0x0)))
if aQ[6](aQ[10][2])~=1823530957 then error(0x7e3a) end
VS5KE:Toggle({
Title=(aQ[8][31]),
Desc=(aQ[8][32]),
Type=(aQ[8][33]),
Default=(((0x1-0x1)==0x2)),
Callback=function(_eEe)
_npi=_eEe
if _eEe then
task.spawn(function()
while _npi do
fbZ:FireServer(buffer.fromstring((aQ[8][34])))
task.wait((0.5+0x0))
end
end)
end
end
})
