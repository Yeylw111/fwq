--[[ This file is protected by ylw ]]
local aa={}
aa[1],aa[2],aa[3]=string.byte,string.char,table.concat
aa[4]=(function()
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
aa[6]=function(s)
local h=0
for i=1,#s do h=(h*131+aa[1](s,i))%0x100000000 end
return h%0x100000000
end
aa[5]={}
do local t="YVceqRDXzbWGfAst" for i=1,#t do aa[5][aa[1](t,i)]=i-1 end end
aa[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=aa[2](aa[4](aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=aa[2]((aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=aa[4](aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)],(k*j)%256) o[j]=aa[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=aa[2]((aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=aa[2](aa[4](aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=aa[5][aa[1](s,i*2-1)]*16+aa[5][aa[1](s,i*2)] o[j]=aa[2]((255-((e-(k+j*9)%256))%256)) end
end
return aa[3](o)
end
aa[8]={((aa[7]("zstcVccGAsVeRctsAGAeRXtGDtVc",(0x94),3)) .. (aa[7]("tsAcGXGWesYczXRWqtGeXDsGWsAe",(0x94),3)) .. (aa[7]("YGbXsecGYsWetDbbzWecWDzWfWAe",(0x94),3)) .. (aa[7]("sWGeGDqWbsGcRceGVsGcXXqstWDD",(0x94),3)) .. (aa[7]("feXXVGcWAceDVWWsVDGDcWesqc",(0x94),3))),((aa[7]("WbzAzczzAVWAbc",(0x71),5))),((aa[7]("qzeecDeq",(0x1d),5))),((aa[7]("RGqbqtstqVce",(0xba),2))),((aa[7]("WzbRRRbqbYzRDR",(0x12),2))),((aa[7]("ezcbVsYXtXWGGVzqAtWfWDGXbbbGczXYqtqYVRVseVVz",(0x43),1)) .. (aa[7]("efcWRGqDGRGstqfcAbWWtAWAzAzscbDVqRqGqbDzefYq",(0x43),1)) .. (aa[7]("eVebVbRzsbtYtXfRbXWfGtGszGbfRbXXqtRWRqcGeGYY",(0x43),1)) .. (aa[7]("eqYcRGqYGAWXWsbszVtAsDsWAtfGeteARYqeRA",(0x43),1))),((aa[7]("VXVXttAG",(0x90),2))),((aa[7]("VtVsVGVXVcsWAbAs",(0x82),2))),((aa[7]("XYRbqsWDYAcDzWtcWzVe",(0x37),3))),((aa[7]("fRGzWzWRbbztbbDXDcDX",(0xb),2))),((aa[7]("teYeqYAVesGttAXtDWeWRzsG",(0xcf),3))),((aa[7]("XzAbDzsseYbccD",(0xe2),3))),((aa[7]("YtGtbAtz",(0xb),2)) .. (aa[7]("fGYRGGfc",(0xb),2)) .. (aa[7]("AAfstsGb",(0xb),2)) .. (aa[7]("YsAzAVtz",(0xb),2)) .. (aa[7]("fcWY",(0xb),2))),((aa[7]("YcDzYsYsDYcqRW",(0x14),1))),((aa[7]("fqccfeAfYf",(0x1f),2)) .. (aa[7]("cDtDGGVcAt",(0x1f),2)) .. (aa[7]("sesXVWWAAs",(0x1f),2)) .. (aa[7]("AAfRVbRsRV",(0x1f),2)) .. (aa[7]("feGqYt",(0x1f),2))),((aa[7]("VzYttYsXAsARst",(0xa),6))),((aa[7]("YcARWDtebcbVsRbVWGAbzcbWVGtf",(0xde),4))),((aa[7]("VcDeVYDRcsDGDfcz",(0x1a),5))),((aa[7]("qXfWzAcYefYbtX",(0xc5),3))),((aa[7]("YDDfXcYRDzXA",(0xf0),5))),((aa[7]("bGbqXGXVDs",(0xdc),1)) .. (aa[7]("bWbeXXXbXb",(0xdc),1)) .. (aa[7]("AeAbcfcDcA",(0xdc),1)) .. (aa[7]("AWfXeecbct",(0xdc),1)) .. (aa[7]("AtfVeW",(0xdc),1))),((aa[7]("eWDtbVeDccXtqRVADb",(0x7b),2)) .. (aa[7]("RAqcbVefqzXsqeYsDX",(0x7b),2))),((aa[7]("etVbVqVsYActVXsGsetf",(0xb5),5))),((aa[7]("sDAVfAfRWbfeGYWzWezR",(0x2c),2))),((aa[7]("zXGAWGGc",(0xe9),5)) .. (aa[7]("GfGGGWWW",(0xe9),5)) .. (aa[7]("GYGfzzWW",(0xe9),5)) .. (aa[7]("GWWWGWGb",(0xe9),5)) .. (aa[7]("GY",(0xe9),5))),((aa[7]("cfVXVtVeYWtGsV",(0x88),2))),((aa[7]("qcXfDzXsDXDR",(0x2),5))),((aa[7]("eGezezVsqDVqVqYRYDYWsRsXftsX",(0x32),6))),((aa[7]("sqffADfGGfGYWeWRWt",(0xf9),6)) .. (aa[7]("AGAYfAGeWAbtGXbA",(0xf9),6))),((aa[7]("fDfGGeWtWzWXGV",(0xfb),6))),((aa[7]("RGRRqzezqcYW",(0xbe),2))),((aa[7]("VfYqYYtbtzYcsYAtAYfqsq",(0x1f),6))),((aa[7]("VAcXeGYGescfVXYAYqYt",(0xa6),5))),((aa[7]("AtYbcYVYGYAGqzRXGcXeYAWA",(0xf3),3))),((aa[7]("ezRfDeYeXbqeYWDcXGVYXfRqsqzsWtsAzt",(0x6d),5)) .. (aa[7]("DqYRDqRAYfqsXVVXXtRzVsXqbWsAzYzR",(0x6d),5))),((aa[7]("zbGGbVzzzszbzfzqbD",(0xec),5)) .. (aa[7]("GtzAbRzGbRzGzWbR",(0xec),5))),((aa[7]("VtcqYfYzYVYYYW",(0x54),6))),((aa[7]("RGVAWsDYqeqD",(0x12),3))),((aa[7]("AAADfqGeGWGRWzWAbWXD",(0x2b),2))),((aa[7]("ttfRAAsRAffsfbWGWDWA",(0xd5),5))),((aa[7]("WqsAWfqDcceAAqAVfWYRGcDG",(0xe5),3))),((aa[7]("ztDVcYzYcDqY",(0x51),4)) .. (aa[7]("zteRcszeVAeG",(0x51),4)) .. (aa[7]("ztctqzzceDqR",(0x51),4)) .. (aa[7]("ztqcctzYezcW",(0x51),4)) .. (aa[7]("ztqzcV",(0x51),4))),((aa[7]("zYVbbsfAbWqbqbzt",(0xc1),3)) .. (aa[7]("DDXtRsbGYXVYGVfW",(0xc1),3)) .. (aa[7]("bcftAzYfeffAbzYG",(0xc1),3))),((aa[7]("ztceYRRqtbYWXAAVfe",(0x9d),3)) .. (aa[7]("tAcYcRWRbbcWftecYe",(0x9d),3)) .. (aa[7]("tAsccRWXfzcWXsAYfe",(0x9d),3))),((aa[7]("zcebVAcV",(0xa5),3)) .. (aa[7]("AcXbGfqe",(0xa5),3)) .. (aa[7]("AeVbGfzY",(0xa5),3)) .. (aa[7]("AefzRfWY",(0xa5),3))),((aa[7]("RRRVqsefcc",(0xc9),2)) .. (aa[7]("RYqWRcezee",(0xc9),2)) .. (aa[7]("qARXqAqGce",(0xc9),2)) .. (aa[7]("efeX",(0xc9),2))),((aa[7]("sssfAfzWzGDzeW",(0x1f),3))),((aa[7]("tGcXVVVRVDVY",(0x45),4))),((aa[7]("GcfYGzGWGsGGWWztbAWYbAbAzb",(0x9b),4))),((aa[7]("etYRVAcRVfYsYbsGsDsA",(0xb5),5))),((aa[7]("GYGcRDWXWqebXVzDccRqDsYq",(0xe4),6))),((aa[7]("eVfAttVbWtYYtRbXfqAWXfAzbeDV",(0x3e),6)) .. (aa[7]("VeVRGbYWYXbfsGsqzRGGGVDXbs",(0x3e),6))),((aa[7]("eeADAbcRsDADVbGcGeYzGYGD",(0xad),4))),((aa[7]("XRGWReDWbX",(0xf9),3)) .. (aa[7]("zezsbVXfXe",(0xf9),3)) .. (aa[7]("ARDtWRsGYV",(0xf9),3)) .. (aa[7]("WRXWtVezbX",(0xf9),3)) .. (aa[7]("VAWczfcV",(0xf9),3))),((aa[7]("qfctcDqbcRcGRscAYb",(0xd1),5)) .. (aa[7]("qfecetzDRDVecRbe",(0xd1),5))),((aa[7]("zAqsRbXAqseW",(0x56),4)) .. (aa[7]("zAcXqRXGVGeq",(0x56),4)) .. (aa[7]("zscXczXAcRcG",(0x56),4)) .. (aa[7]("zfeWVtXtczqY",(0x56),4)) .. (aa[7]("zseWct",(0x56),4)))}
do
local ok3,b=pcall(function() return aa[1]("A",1)==65 and aa[2](66)=="B" and aa[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xfcc6) end
end
aa[10]={"112cb0eb7c1df3915","b1f54a8e98fc4d29b09ee3bf7b","abdd2cfc2abcc5421c718","735ecda9277305326e59","173468be8ab5c61c9025719199","2f2bc055c5afca0"}
if aa[6](aa[10][1])~=3786697673 or aa[6](aa[10][2])~=2669638362 or aa[6](aa[10][3])~=2233365441 or aa[6](aa[10][4])~=1817716185 or aa[6](aa[10][5])~=2900485617 or aa[6](aa[10][6])~=2832845022 then error(0xcc3b) end
aa[11]=loadstring or load
local _r8V=(aa[11])(game:HttpGet((aa[8][1])))()
local xfS=_r8V:CreateWindow({
Title=(aa[8][2]),
Icon=(aa[8][3]),
Author=(aa[8][4]),
Folder=(aa[8][5]),
Background=(aa[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xd4*0x2+0x9c),(0xc1*0x2+0x4a)),
Transparency=(0.0+0x0),
Theme=(aa[8][7]),
SideBarWidth=(0x1388-0x12c0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((293*130+1)%40)>=0x28)then end
local RQbQh=xfS.UIElements.Main
if(((1891*3523+5)%87)==0x2e)then end
if RQbQh then
local a0jIv=Instance.new((aa[8][8]))
a0jIv.Name=(aa[8][9])
if aa[6](aa[10][1])~=3786697673 then error(0x3032) end
a0jIv.Thickness=(1.5+0x1-0x1)
if(((2081*2630+3)%48)>=0x30)then end
a0jIv.Color=Color3.fromRGB((0x24b-0x20f),(0x960-0x8ca),((255+0x1e7)-0x1e7))
if aa[6](aa[10][2])~=2669638362 then error(0x2326) end
a0jIv.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local yjrO=Instance.new((aa[8][10]))
yjrO.Name=(aa[8][11])
if aa[6](aa[10][3])~=2233365441 then error(0x9d74) end
yjrO.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2e5)-0x2e5),Color3.fromRGB((0x3c7-0x2ff),(0x1f36-0x1e4b),((255+0x1e2)-0x1e2))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x30d)-0x30d),(0x2fb-0x23d),(0x205-0x106))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x550-0x528),(0x2e*0x2+0x26),((255+0x1d5)-0x1d5))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x345-0x331),(0x3d4-0x38e),(0x39f-0x2d7))),
ColorSequenceKeypoint.new((0x1b4-0x1b3),Color3.fromRGB(((8+0x2e7)-0x2e7),(0x1cc-0x1b8),(0xa8-0x6c)))
})
if aa[6](aa[10][4])~=1817716185 then error(0x49b5) end
yjrO.Enabled=(((0x1+0x0)==0x1))
yjrO.Offset=Vector2.new((0xe0-0xe0),(0x0-0x0))
a0jIv.Parent=RQbQh
if(((2374*2014+4)%33)==0x3)then end
yjrO.Parent=a0jIv
if aa[6](aa[10][5])~=2900485617 then error(0x96f5) end
task.spawn(function()
local _yQdZ3=(0x17f-0x157)
while RQbQh and RQbQh.Parent do
task.wait((0.01+0x1-0x1))
yjrO.Rotation=(yjrO.Rotation+_yQdZ3*(0.1+0x1-0x1))%((360+0x2ca)-0x2ca)
end
end)
end
xfS:EditOpenButton({
Title=(aa[8][12]),
Icon="",
CornerRadius=UDim.new((0x13f-0x13f),(0x143-0x133)),
StrokeThickness=((2+0x15a)-0x15a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x18-0x18),Color3.fromRGB(((200+0x1ce)-0x1ce),(0x3b0-0x2c5),(0xa*0x2+0xeb))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xc*0x2+0x42),(0x94c-0x8a2),(0x2e0-0x1e1))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x6*0x5+0x0),(0x2bc-0x24e),(0x67*0x2+0x31))),
ColorSequenceKeypoint.new(((1+0x32b)-0x32b),Color3.fromRGB((0x6*0x1+0x4),(0x8*0x2+0xe),(0x320-0x2d0)))
}),
Draggable=((0x0==0x0)),
})
if(((3306*2154+3)%20)==0xf)then end
xfS:Tag({
Title=(aa[8][13]),
Color=Color3.fromHex((aa[8][14]))
})
if aa[6](aa[10][6])~=2832845022 then error(0x9fe8) end
xfS:Tag({
Title=(aa[8][15]),
Color=Color3.fromHex((aa[8][16]))
})
if(((2967*1923+6)%66)==0x31)then end
xfS:Tag({
Title=(aa[8][17])..os.date((aa[8][18])),
Color=Color3.fromHex((aa[8][19]))
})
local grHY=xfS:Tab({
Title=(aa[8][20]),
Icon=(aa[8][21])
})
grHY:Keybind({
Title=(aa[8][22]),
Desc=(aa[8][23]),
Value=(aa[8][24]),
Callback=function(_TSWHv)
xfS:Toggle()
end,
})
if aa[6](aa[10][1])~=3786697673 then error(0xfb2a) end
local QoYbp=game:GetService((aa[8][25]))
if(((1888*3493+3)%61)==0x27)then end
local XqJ9=QoYbp:WaitForChild((aa[8][26])):WaitForChild((aa[8][27]))
if aa[6](aa[10][2])~=2669638362 then error(0x35aa) end
local K4p6=XqJ9:WaitForChild((aa[8][28]))
local _iq9s=((0x0==0x1))
if(((3994*3626+4)%31)==0x1b)then end
local PY8PS=nil
local _xHLW=(0.1*1.0)
local function _xN4x()
game:GetService((aa[8][29])):WaitForChild((aa[8][30])):WaitForChild((aa[8][31])):WaitForChild((aa[8][32])):FireServer()
end
local function B462()
if PY8PS then
PY8PS:Disconnect()
if aa[6](aa[10][3])~=2233365441 then error(0xf6e1) end
PY8PS=nil
end
PY8PS=game:GetService((aa[8][33])).Heartbeat:Connect(function()
wait(_xHLW)
_xN4x()
end)
end
if(((1016*3330+1)%12)>=0xc)then end
grHY:Toggle({
Title=(aa[8][34]),
Description=(aa[8][35]),
Callback=function(_oKIZL)
_iq9s=_oKIZL
if _iq9s then
B462()
else
if PY8PS then
PY8PS:Disconnect()
PY8PS=nil
end
end
end
})
local N22=(((0x1-0x1)==0x2))
if aa[6](aa[10][4])~=1817716185 then error(0x43a6) end
local DNL=nil
if(((3242*2303+3)%94)==0x12)then end
local s9ok=(0.1*1.0)
local function whFi()
game:GetService((aa[8][36])):WaitForChild((aa[8][37])):WaitForChild((aa[8][38])):WaitForChild((aa[8][39])):FireServer()
end
if(((1216*1551+3)%29)==0xe)then end
local function IX8()
if aa[6](aa[10][5])~=2900485617 then error(0x95ae) end
if DNL then
DNL:Disconnect()
DNL=nil
end
if(((2813*2998+5)%19)==0xa)then end
DNL=game:GetService((aa[8][40])).Heartbeat:Connect(function()
wait(s9ok)
whFi()
end)
end
if aa[6](aa[10][6])~=2832845022 then error(0xa5ab) end
grHY:Toggle({
Title=(aa[8][41]),
Description=(aa[8][42]),
Callback=function(CDx)
N22=CDx
if N22 then
IX8()
else
if DNL then
DNL:Disconnect()
DNL=nil
end
end
end
})
if(((2550*618+2)%11)>=0xb)then end
grHY:Toggle({
Title=(aa[8][43]),
Description=(aa[8][44]),
Callback=function(_o0aMA)
while _o0aMA do
local _gF7=game.Players.LocalPlayer.Character
if _gF7 and _gF7:FindFirstChild((aa[8][45]))then
_gF7.HumanoidRootPart.CFrame=CFrame.new((1856.34729+0x1-0x1),(0x78-0x69),(593.019531+0x0))
end
task.wait((0x2*0x1+0x0))
end
end
})
if(((877*549+4)%94)==0x59)then end
local _qJ6=((not(0x0==0x0)))
if(((2122*3951+6)%59)==0x17)then end
local YTbp5=nil
if(((2476*678+4)%26)==0x4)then end
local rpEpn=(0.1+0x1-0x1)
local function Vbrz()
if aa[6](aa[10][1])~=3786697673 then error(0xed1b) end
game:GetService((aa[8][46])):WaitForChild((aa[8][47])):WaitForChild((aa[8][48])):WaitForChild((aa[8][49])):FireServer()
end
if aa[6](aa[10][2])~=2669638362 then error(0x44cf) end
local function _sbYPE()
if YTbp5 then
YTbp5:Disconnect()
YTbp5=nil
end
YTbp5=game:GetService((aa[8][50])).Heartbeat:Connect(function()
wait(rpEpn)
Vbrz()
end)
end
grHY:Toggle({
Title=(aa[8][51]),
Description=(aa[8][52]),
Callback=function(_mOu)
_qJ6=_mOu
if _qJ6 then
_sbYPE()
else
if YTbp5 then
YTbp5:Disconnect()
YTbp5=nil
end
end
end
})
if(((111*3048+1)%13)>=0xd)then end
grHY:Button({
Title=(aa[8][53]),
Description=(aa[8][54]),
Callback=function()
Vbrz()
end
})
if(((1465*2314+1)%44)==0x5)then end
grHY:Slider({
Title=(aa[8][55]),
Description=(aa[8][56]),
Value={Min=(0.01*1.0),Max=((1+0x234)-0x234),Default=(0.1*1.0)},
Callback=function(_YcaeY)
rpEpn=_YcaeY
if _qJ6 then
_sbYPE()
end
end
})
