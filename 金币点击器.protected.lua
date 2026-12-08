--[[ This file is protected by ylw ]]
local wDw={}
wDw[1],wDw[2],wDw[3]=string.byte,string.char,table.concat
wDw[4]=(function()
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
wDw[6]=function(s)
local h=0
for i=1,#s do h=(h*131+wDw[1](s,i))%0x100000000 end
return h%0x100000000
end
wDw[5]={}
do local t="XAVezfDYRGcsbqWt" for i=1,#t do wDw[5][wDw[1](t,i)]=i-1 end end
wDw[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=wDw[2](wDw[4](wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=wDw[2]((wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=wDw[4](wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)],(k*j)%256) o[j]=wDw[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=wDw[2]((wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=wDw[2](wDw[4](wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=wDw[5][wDw[1](s,i*2-1)]*16+wDw[5][wDw[1](s,i*2)] o[j]=wDw[2]((255-((e-(k+j*9)%256))%256)) end
end
return wDw[3](o)
end
wDw[8]={((wDw[7]("GGDRGtGcRYzsRcYqDqYfDRDVztfYzezczfVseYVeVRADXqbqXttVtbsVcsctWAqYqzbqsc",(0x4b),2)) .. (wDw[7]("cqccGtfVRsYtYXYfeXDRfbzqfVXqzcezVcVYVeWeVXXbXzXcbXsYsVcqcDGtqWbbqVsY",(0x4b),2))),((wDw[7]("VGVbfbXqXAtbXb",(0x50),6))),((wDw[7]("qRqbbfsc",(0x27),6))),((wDw[7]("zbfWXXfzzVzR",(0x11),4))),((wDw[7]("ssDAYRYRXsDAVX",(0xea),1))),((wDw[7]("cYqGbWbfsbDqDtfGDzDYRRzAeDeGDfVRXbAXtstqtDVfAbXRbDbXsecccq",(0xd),6)) .. (wDw[7]("cbcAGWRGRzsfDqDGDRfeRReszAesVWVVfVXfXGXAWsVfqzWAbYXAsRsqcb",(0xd),6)) .. (wDw[7]("GRRRYqsDcVcXGDRsReYDDbDYDefzzRzAeWXYtGteqbqDbssGsRscsD",(0xd),6))),((wDw[7]("AGXGAAVf",(0x61),6))),((wDw[7]("zYeRVsAtAzVbVqAR",(0x65),6))),((wDw[7]("GRWfVWYccffVscVDeXft",(0x7b),3))),((wDw[7]("eRVsAsARXbXVXbqcqfqc",(0x7e),2))),((wDw[7]("bzWGWqqRsfqsbfbebescsWst",(0x79),4))),((wDw[7]("AtXfXzAbcYbqbz",(0x46),1))),((wDw[7]("AqbqcsXD",(0x19),2)) .. (wDw[7]("qGAebGqX",(0x19),2)) .. (wDw[7]("WsqbXbbY",(0x19),2)) .. (wDw[7]("AbWDqtXD",(0x19),2)) .. (wDw[7]("qXcW",(0x19),2))),((wDw[7]("RDDbYzfcDVzRDV",(0x7d),6))),((wDw[7]("tVGGsXbAGtcsbcsVRcqesWRYqcqsWq",(0xc),5))),((wDw[7]("DzfqDbDffWfYVq",(0x3),2))),((wDw[7]("DWYAYeWYGcXAcGfRzzGceDtYWtbz",(0x9a),3))),((wDw[7]("fXVAfDfsWbcGcVWW",(0xb9),5))),((wDw[7]("XWXVtGtVtfWstY",(0x12),6))),((wDw[7]("AYYfGetAcfRW",(0xe5),1))),((wDw[7]("AXXtXVXXWqtY",(0x5e),4))),((wDw[7]("WbWXqeqfqt",(0x29),6)) .. (wDw[7]("tAWYbtqGbW",(0x29),6)) .. (wDw[7]("tzqcqzbDqW",(0x29),6)) .. (wDw[7]("qfbc",(0x29),6))),((wDw[7]("cDGXRbRVGsRA",(0x70),5))),((wDw[7]("esftfYzbztVbzGzeefzz",(0x3),4))),((wDw[7]("teWsWfbsbqssbq",(0x1a),6))),((wDw[7]("bfscctGsGeGRRVGs",(0xe3),6))),((wDw[7]("tGsscbWGsYsVqbYVczbsDRGY",(0xe8),4))),((wDw[7]("cbbWbcGRtWAAYAVfVq",(0x3d),1)) .. (wDw[7]("ctWqbVfAfDDqeYVcfY",(0x3d),1)) .. (wDw[7]("tVtXffGYqVVcsA",(0x3d),1))),((wDw[7]("zzDtXRVsfGWsVWeDqVtcXssD",(0x94),6))),((wDw[7]("zGcsDDYeGVVYeqYW",(0x91),2)) .. (wDw[7]("YRcRWeqzfeDXRzeY",(0x91),2)) .. (wDw[7]("YfcRWsWGfzfWRzVY",(0x91),2)) .. (wDw[7]("zbccDczeGVbDbseG",(0x91),2)) .. (wDw[7]("tVRAYfGseDezRfff",(0x91),2))),((wDw[7]("cVebfcGXeXzGRAVzAGYzzVVc",(0x41),4))),((wDw[7]("sWfRYDcbzbDfcXDY",(0x25),4)) .. (wDw[7]("ResfRfYYcYzcetGc",(0x25),4)) .. (wDw[7]("GXYRWbtRWVcVzcet",(0x25),4)) .. (wDw[7]("tDXeWbWtcRDbzYWe",(0x25),4)) .. (wDw[7]("XzXDseDWfzWD",(0x25),4))),((wDw[7]("VzsWqbAVsVbsXesbbztYszRW",(0xbf),4))),((wDw[7]("tfcYRGbeceRzbY",(0x8d),5)) .. (wDw[7]("cVssbsRYcfbGRb",(0x8d),5)) .. (wDw[7]("cqbRRGctXDbfcR",(0x8d),5)) .. (wDw[7]("GXbYsYsGXGXzbG",(0x8d),5)) .. (wDw[7]("sVctADbARWsWXD",(0x8d),5)))}
do
local ok3,b=pcall(function() return wDw[1]("A",1)==65 and wDw[2](66)=="B" and wDw[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x144a) end
end
wDw[10]={"18f137acc6fa3d4","a1b349b6116eb5","e6de14a5835e1f8000f028b3c99","a10175edd6f6f6c"}
if wDw[6](wDw[10][1])~=200757357 or wDw[6](wDw[10][2])~=1079082340 or wDw[6](wDw[10][3])~=1019262585 or wDw[6](wDw[10][4])~=3725751983 then error(0x646c) end
wDw[11]=loadstring or load
local _OYZ=(wDw[11])(game:HttpGet((wDw[8][1])))()
local p2J=_OYZ:CreateWindow({
Title=(wDw[8][2]),
Icon=(wDw[8][3]),
Author=(wDw[8][4]),
Folder=(wDw[8][5]),
Background=(wDw[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x19*0x17+0x5),((460+0x2a9)-0x2a9)),
Transparency=(0.0+0x1-0x1),
Theme=(wDw[8][7]),
SideBarWidth=(0x26*0x2+0x7c),
ScrollBarEnabled=((0x0==0x0)),
})
local YXw=p2J.UIElements.Main
if YXw then
local _PzWT=Instance.new((wDw[8][8]))
if wDw[6](wDw[10][1])~=200757357 then error(0x68f4) end
_PzWT.Name=(wDw[8][9])
if(((3522*1693+3)%29)==0x8)then end
_PzWT.Thickness=(1.5*1.0)
if(((1940*3055+6)%72)>=0x48)then end
_PzWT.Color=Color3.fromRGB(((60+0x2df)-0x2df),((150+0x1a1)-0x1a1),((255+0x1c5)-0x1c5))
if(((2370*2337+5)%87)==0x4d)then end
_PzWT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((1195*3122+3)%64)==0x2e)then end
local _n3iIz=Instance.new((wDw[8][10]))
_n3iIz.Name=(wDw[8][11])
_n3iIz.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x210)-0x210),Color3.fromRGB(((200+0x28e)-0x28e),(0xcda-0xbef),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1e8-0x170),(0x54*0x2+0x16),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x2*0x2+0x24),(0x1450-0x13ce),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x33f)-0x33f),(0xa3-0x5d),(0x640-0x578))),
ColorSequenceKeypoint.new((0x381-0x380),Color3.fromRGB((0x2*0x4+0x0),(0x1f4-0x1e0),((60+0x30f)-0x30f)))
})
if wDw[6](wDw[10][2])~=1079082340 then error(0x7a44) end
_n3iIz.Enabled=(((0x1+0x0)==0x1))
if wDw[6](wDw[10][3])~=1019262585 then error(0x9974) end
_n3iIz.Offset=Vector2.new(((0+0x1e1)-0x1e1),(0x0-0x0))
if wDw[6](wDw[10][4])~=3725751983 then error(0xd1ca) end
_PzWT.Parent=YXw
if(((3353*1652+4)%71)==0x12)then end
_n3iIz.Parent=_PzWT
if(((1407*1689+1)%40)>=0x28)then end
task.spawn(function()
local cXmw=((40+0x2bb)-0x2bb)
while YXw and YXw.Parent do
task.wait((0.01+0x1-0x1))
_n3iIz.Rotation=(_n3iIz.Rotation+cXmw*(0.1+0x0))%(0x382-0x21a)
end
end)
end
if(((948*245+2)%91)>=0x5b)then end
p2J:EditOpenButton({
Title=(wDw[8][12]),
Icon="",
CornerRadius=UDim.new((0x193-0x193),(0x6*0x2+0x4)),
StrokeThickness=(0x20-0x1e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x326-0x326),Color3.fromRGB((0xe10-0xd48),((235+0x331)-0x331),(0x12*0xe+0x3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x2ef)-0x2ef),(0x47*0x2+0x1c),(0x23a-0x13b))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x134)-0x134),(0x6e0-0x672),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0x25-0x24),Color3.fromRGB(((10+0x1f)-0x1f),(0x12c-0x10e),(0x18*0x2+0x20)))
}),
Draggable=(((2-1)==0x1)),
})
if wDw[6](wDw[10][1])~=200757357 then error(0xf704) end
p2J:Tag({
Title=(wDw[8][13]),
Color=Color3.fromHex((wDw[8][14]))
})
p2J:Tag({
Title=(wDw[8][15]),
Color=Color3.fromHex((wDw[8][16]))
})
p2J:Tag({
Title=(wDw[8][17])..os.date((wDw[8][18])),
Color=Color3.fromHex((wDw[8][19]))
})
local _hksY=p2J:Tab({
Title=(wDw[8][20]),
Icon=(wDw[8][21])
})
local _AuFT=game:GetService((wDw[8][22]))
if wDw[6](wDw[10][2])~=1079082340 then error(0xe12b) end
local _khWQx=_AuFT:WaitForChild((wDw[8][23]))
if wDw[6](wDw[10][3])~=1019262585 then error(0xb2b0) end
local _vq6L6=_khWQx:WaitForChild((wDw[8][24]))
if(((2367*2020+4)%78)>=0x4e)then end
local a1M=_khWQx:WaitForChild((wDw[8][25]))
if wDw[6](wDw[10][4])~=3725751983 then error(0xb7d8) end
local exgI=_khWQx:WaitForChild((wDw[8][26]))
local aaiA=(((0x1-0x1)==0x2))
if(((594*992+1)%26)>=0x1a)then end
local _FVL=(((0x1-0x1)==0x2))
local nMH=((2<1))
local CDlun=((not(0x0==0x0)))
if wDw[6](wDw[10][1])~=200757357 then error(0xe15c) end
_hksY:Toggle({
Title=(wDw[8][27]),
Desc=(wDw[8][28]),
Callback=function(_SD3)
aaiA=_SD3
end
})
_hksY:Toggle({
Title=(wDw[8][29]),
Desc=(wDw[8][30]),
Callback=function(_xFN)
_FVL=_xFN
end
})
_hksY:Toggle({
Title=(wDw[8][31]),
Desc=(wDw[8][32]),
Callback=function(PJpm)
nMH=PJpm
end
})
if(((4001*557+6)%90)>=0x5a)then end
_hksY:Toggle({
Title=(wDw[8][33]),
Desc=(wDw[8][34]),
Callback=function(_fEMD)
CDlun=_fEMD
end
})
task.spawn(function()
while(((0x1+0x0)==0x1))do
if aaiA then
_vq6L6:FireServer()
end
task.wait()
end
end)
task.spawn(function()
while((0x0==0x0))do
if _FVL then
for _AZgkX=(0x317-0x316),(0x64-0x32)do
_vq6L6:FireServer()
end
end
task.wait()
end
end)
task.spawn(function()
while(((2-1)==0x1))do
if nMH then
local YLu={(0xd9-0xd8),(((0x1+0x0)==0x1))}
a1M:FireServer(unpack(YLu))
local dGjEf={(0x77-0x75),(((0x1+0x0)==0x1))}
a1M:FireServer(unpack(dGjEf))
end
task.wait((0.5+0x0))
end
end)
if(((2302*2636+3)%66)>=0x42)then end
task.spawn(function()
while((0x0==0x0))do
if CDlun then
exgI:FireServer()
task.wait((0x5*0x1+0x0))
else
task.wait((0x24-0x23))
end
end
end)
