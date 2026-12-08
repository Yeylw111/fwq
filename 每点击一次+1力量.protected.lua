--[[ This file is protected by ylw ]]
local J40={}
J40[1],J40[2],J40[3]=string.byte,string.char,table.concat
J40[4]=(function()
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
J40[6]=function(s)
local h=0
for i=1,#s do h=(h*131+J40[1](s,i))%0x100000000 end
return h%0x100000000
end
J40[5]={}
do local t="VXbeqDzcGYtAsRfW" for i=1,#t do J40[5][J40[1](t,i)]=i-1 end end
J40[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=J40[2](J40[4](J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=J40[2]((J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=J40[4](J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)],(k*j)%256) o[j]=J40[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=J40[2]((J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=J40[2](J40[4](J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=J40[5][J40[1](s,i*2-1)]*16+J40[5][J40[1](s,i*2)] o[j]=J40[2]((255-((e-(k+j*9)%256))%256)) end
end
return J40[3](o)
end
J40[8]={((J40[7]("bYetbWXGVzAGtVAeRARcAqWfAtGeGezszqcsDfqAbVbVesVeXcWbWzsfRYYqtqAAGssXtb",(0x34),1)) .. (J40[7]("bqececXWqqAeAfAeGqYYAXADAAYYRGzscqcWqWqAzteWefVDXctYWfsXsqRqfYtVYYYt",(0x34),1))),((J40[7]("teqctRftWWXVfc",(0x23),3))),((J40[7]("qWqGeDeR",(0x21),4))),((J40[7]("qcqAXWeDeDXX",(0x18),1))),((J40[7]("tsYYDYYGYqGYzY",(0x16),2))),((J40[7]("GcAfzqAXRfGWfDRYbWeXeRbsRezzYYGVGzctzVsqVADtbXDRXfDeeGfRDe",(0xd5),3)) .. (J40[7]("ccetzXcqDAVtsDRGzWcbeRsRzeqzbRbVbesAqXVqDtDttqfGVftzGYAsqe",(0xd5),3)) .. (J40[7]("VXqqstXtAVzRqtWcGscYAzVecGsDqbGWeqtceAAfbDeGsWbeGYfsbV",(0xd5),3))),((J40[7]("WeRAsWtA",(0xda),5))),((J40[7]("sAAstWteYGAVAXYs",(0xe9),6))),((J40[7]("qezGcbzWDfzqzXcYcbcY",(0xff),5))),((J40[7]("WDVAcfWDRGsWeeeAXfYV",(0xc5),3))),((J40[7]("GetGtsYccqYtGqGbGbcYcRcf",(0xba),4))),((J40[7]("AAXcXDstRcGVtW",(0x6b),3))),((J40[7]("cGzXbVzVcbVc",(0xe5),6)) .. (J40[7]("zqzebeDGDbVG",(0xe5),6)) .. (J40[7]("cXGebXqcefVc",(0xe5),6))),((J40[7]("VAWXWYRWfcsRfc",(0x2),6))),((J40[7]("GbRYtzzGszzcGVAV",(0xc3),2)) .. (J40[7]("bzYDYYssDWYVADGD",(0xc3),2)) .. (J40[7]("GecqsWctzbAzWA",(0xc3),2))),((J40[7]("tzAXRAtGARGbsX",(0xf3),3))),((J40[7]("RsGXtstcsssDtRRYfcARsVffzcqV",(0x9b),5))),((J40[7]("zsXDzbcceGcDcfet",(0x23),5))),((J40[7]("AAYRGDWsGYYstq",(0x8b),1))),((J40[7]("fsGsYGfXctcR",(0xf4),4))),((J40[7]("WbfWfbszscAb",(0x73),1)) .. (J40[7]("fDWYWeseGfff",(0x73),1)) .. (J40[7]("tWAAttYqGDWX",(0x73),1)) .. (J40[7]("AYAWtsYVGR",(0x73),1))),((J40[7]("fcfzfbRWsRAe",(0x5a),2)) .. (J40[7]("WGRVRtRqRssb",(0x5a),2)) .. (J40[7]("fbRRRVRtRV",(0x5a),2))),((J40[7]("GfbscsVtzAbGXt",(0x3f),3))),((J40[7]("sGfssbRtADAR",(0x80),1))),((J40[7]("VsXGXsWzscsXszRWtYYXYcGAYDcs",(0x52),1))),((J40[7]("bbeVezbRbDXt",(0x2b),4)) .. (J40[7]("eXeWbAbDVWbA",(0x2b),4)) .. (J40[7]("eWeRbcbGbX",(0x2b),4))),((J40[7]("zsXGVzsbWXqsbG",(0xd),3))),((J40[7]("tbYGYDYDcAte",(0xe0),6))),((J40[7]("XVXGVsVeWqRtfsRRRsRGtG",(0x5e),2))),((J40[7]("tAGYYXDXzVctcRzccbcX",(0xfb),5))),((J40[7]("eeDRDtXtGqAGseAeGctfRWRf",(0xc9),1))),((J40[7]("RRWYRbAtWsRzzeVebf",(0x2b),1)) .. (J40[7]("RVsbWGAtfzRXzXXXXY",(0x2b),1)) .. (J40[7]("RRsbfYAtsffczeXYVV",(0x2b),1)) .. (J40[7]("RRsWsYAzfAWz",(0x2b),1))),((J40[7]("fcRtRsfz",(0x30),6)) .. (J40[7]("RWfYRfsW",(0x30),6)) .. (J40[7]("RWWcRRRe",(0x30),6)) .. (J40[7]("fsfYsWsY",(0x30),6)) .. (J40[7]("Re",(0x30),6))),((J40[7]("seRfDAqzYbGfqY",(0x6c),3))),((J40[7]("XqqVbtbfbWbY",(0x2c),4))),((J40[7]("sGAWsXsbtAtVYRGGGAYW",(0xdb),6))),((J40[7]("sffsfVsVsRRDRqsbAcAq",(0x7f),4))),((J40[7]("RXsXWYGDfcRbzVeqXDqAXGqY",(0x2c),1))),((J40[7]("scRRcWRAYzzq",(0x41),6)) .. (J40[7]("ssfzcssRsbzq",(0x41),6)) .. (J40[7]("sbsRcRAesGzq",(0x41),6)) .. (J40[7]("RRsAcWssADzq",(0x41),6)) .. (J40[7]("RttWzq",(0x41),6))),((J40[7]("VVzbXbbcqG",(0x5d),2)) .. (J40[7]("AebYWtDVfD",(0x5d),2)) .. (J40[7]("VeVzDcYAYY",(0x5d),2)) .. (J40[7]("VezXXeXcqt",(0x5d),2)) .. (J40[7]("bbWtDVVV",(0x5d),2))),((J40[7]("WGYfGYsXtcGe",(0xd),5)) .. (J40[7]("WYYsGesWtYtR",(0xd),5)) .. (J40[7]("WGtGYesVtDtA",(0xd),5)) .. (J40[7]("WGGfAYseAqAs",(0xd),5)) .. (J40[7]("WAGVtq",(0xd),5))),((J40[7]("XfbebqWV",(0xa1),2)) .. (J40[7]("bXXWXfXz",(0xa1),2)) .. (J40[7]("eXbDXfWt",(0xa1),2)) .. (J40[7]("eXbGXVWG",(0xa1),2))),((J40[7]("cWDDqeDtDVDWDfezbV",(0x15),5)) .. (J40[7]("qYzeqcDYqADRDGbc",(0x15),5))),((J40[7]("VYeAVsVAXeVWXf",(0xac),5))),((J40[7]("VWVYWsfsWzAf",(0x72),2))),((J40[7]("AWsRsDscsAsGAcYstttRttttYz",(0x8e),4))),((J40[7]("YXAetcYWtttVteAXAGAA",(0x60),5))),((J40[7]("DXXecbzzVGAsDfbfzzqVfqsV",(0x4e),3))),((J40[7]("bYWAAtXtsVRtVAAXtt",(0xb7),4)) .. (J40[7]("bsszfqXtAtReVfsGsb",(0xb7),4)) .. (J40[7]("bYsfsAXfAcAGVRADAA",(0xb7),4))),((J40[7]("XzcAzsXtDetefsGWGzfYGDGA",(0x78),5))),((J40[7]("tGqzqeYGeGDXGsqzqVctXWXs",(0x39),4)) .. (J40[7]("tzcDeGYYDtqtGRbzbccsbqbt",(0x39),4))),((J40[7]("YfAVGGfz",(0x78),3)) .. (J40[7]("YYWzVYeX",(0x78),3)) .. (J40[7]("tYsXzfee",(0x78),3)) .. (J40[7]("sYXbGfWt",(0x78),3)) .. (J40[7]("ft",(0x78),3))),((J40[7]("bccszAeWzzcVVYzeqRVWzcDGXtcX",(0xe6),5)) .. (J40[7]("qbeDqXqcesqqzDVRcVDfVqztzc",(0xe6),5)))}
do
local ok3,b=pcall(function() return J40[1]("A",1)==65 and J40[2](66)=="B" and J40[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xe305) end
end
J40[10]={"e49f3b4d34ecd1949c48663da33","2db89b69e45972","252abec2f7e4e78f35e88","66a3b049d49dbe7e"}
if J40[6](J40[10][1])~=4098159728 or J40[6](J40[10][2])~=2046767098 or J40[6](J40[10][3])~=1122490231 or J40[6](J40[10][4])~=1544493141 then error(0xe684) end
J40[11]=loadstring or load
local S99xc=(J40[11])(game:HttpGet((J40[8][1])))()
if J40[6](J40[10][1])~=4098159728 then error(0xf643) end
local wArml=S99xc:CreateWindow({
Title=(J40[8][2]),
Icon=(J40[8][3]),
Author=(J40[8][4]),
Folder=(J40[8][5]),
Background=(J40[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x1c*0x14+0x14),(0x1f*0xe+0x1a)),
Transparency=(0.0+0x0),
Theme=(J40[8][7]),
SideBarWidth=(0x3e*0x2+0x4c),
ScrollBarEnabled=((1<2)),
})
local _Enhk=wArml.UIElements.Main
if J40[6](J40[10][2])~=2046767098 then error(0x49fe) end
if _Enhk then
local TEvcJ=Instance.new((J40[8][8]))
if J40[6](J40[10][3])~=1122490231 then error(0x2e3c) end
TEvcJ.Name=(J40[8][9])
TEvcJ.Thickness=(1.5+0x0)
TEvcJ.Color=Color3.fromRGB((0x4b0-0x474),(0xb2-0x1c),(0x3c2-0x2c3))
if J40[6](J40[10][4])~=1544493141 then error(0x480b) end
TEvcJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if J40[6](J40[10][1])~=4098159728 then error(0x8911) end
local DXOE=Instance.new((J40[8][10]))
if J40[6](J40[10][2])~=2046767098 then error(0x57e0) end
DXOE.Name=(J40[8][11])
if J40[6](J40[10][3])~=1122490231 then error(0x82ed) end
DXOE.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x112-0x112),Color3.fromRGB((0x46*0x2+0x3c),(0x210c-0x2021),(0x15ea-0x14eb))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1158-0x10e0),(0x31*0x2+0x5c),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x25*0x1+0x3),(0x7*0x2+0x74),(0x1fe-0xff))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x34a-0x336),(0x3ad-0x367),(0x388-0x2c0))),
ColorSequenceKeypoint.new((0x21-0x20),Color3.fromRGB((0x24b-0x243),(0x4*0x2+0xc),(0x708-0x6cc)))
})
DXOE.Enabled=(((0x1+0x0)==0x1))
if J40[6](J40[10][4])~=1544493141 then error(0x56fe) end
DXOE.Offset=Vector2.new((0x365-0x365),(0x1fc-0x1fc))
TEvcJ.Parent=_Enhk
DXOE.Parent=TEvcJ
if(((491*1851+6)%47)==0x10)then end
task.spawn(function()
local _S5D=(0x5*0x8+0x0)
while _Enhk and _Enhk.Parent do
task.wait((0.01*1.0))
DXOE.Rotation=(DXOE.Rotation+_S5D*(0.1*1.0))%(0x1c20-0x1ab8)
end
end)
end
wArml:EditOpenButton({
Title=(J40[8][12]),
Icon="",
CornerRadius=UDim.new((0x5e-0x5e),(0xa*0x1+0x6)),
StrokeThickness=(0x36-0x34),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x640-0x578),((235+0x82)-0x82),(0x1d5-0xd6))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x546-0x4ec),(0x328-0x27e),((255+0x355)-0x355))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x18*0x1+0x6),(0x1a*0x2+0x3a),(0x18e7-0x17e8))),
ColorSequenceKeypoint.new((0x101-0x100),Color3.fromRGB((0x5*0x2+0x0),(0x260-0x242),(0x8*0x2+0x40)))
}),
Draggable=((not(0x1==0x0))),
})
if J40[6](J40[10][1])~=4098159728 then error(0x3ed7) end
wArml:Tag({
Title=(J40[8][13]),
Color=Color3.fromHex((J40[8][14]))
})
wArml:Tag({
Title=(J40[8][15]),
Color=Color3.fromHex((J40[8][16]))
})
if J40[6](J40[10][2])~=2046767098 then error(0xcfaa) end
wArml:Tag({
Title=(J40[8][17])..os.date((J40[8][18])),
Color=Color3.fromHex((J40[8][19]))
})
local _siWd=wArml:Tab({
Title=(J40[8][20]),
Icon=(J40[8][21])
})
local vBne=game:GetService((J40[8][22]))
local _BMe4R=vBne:WaitForChild((J40[8][23])):WaitForChild((J40[8][24]))
local aiDM=_BMe4R:WaitForChild((J40[8][25]))
local _UY5U=(((0x1-0x1)==0x2))
local hDgYv=nil
local pqs=(0.1+0x1-0x1)
if J40[6](J40[10][3])~=1122490231 then error(0x8ac9) end
local function otN()
if J40[6](J40[10][4])~=1544493141 then error(0x8251) end
game:GetService((J40[8][26])):WaitForChild((J40[8][27])):WaitForChild((J40[8][28])):WaitForChild((J40[8][29])):FireServer()
end
if J40[6](J40[10][1])~=4098159728 then error(0xce70) end
local function _CuyQ()
if(((2623*337+4)%89)==0x4b)then end
if hDgYv then
hDgYv:Disconnect()
hDgYv=nil
end
if(((2245*3205+3)%84)==0x4d)then end
hDgYv=game:GetService((J40[8][30])).Heartbeat:Connect(function()
wait(pqs)
otN()
end)
end
if(((3167*2860+4)%22)==0x7)then end
_siWd:Toggle({
Title=(J40[8][31]),
Description=(J40[8][32]),
Callback=function(YboO)
_UY5U=YboO
if _UY5U then
_CuyQ()
else
if hDgYv then
hDgYv:Disconnect()
hDgYv=nil
end
end
end
})
if J40[6](J40[10][2])~=2046767098 then error(0x2338) end
local lmOmC=((not(0x0==0x0)))
if J40[6](J40[10][3])~=1122490231 then error(0xe7f1) end
local _x1B=nil
if(((1723*1000+6)%41)==0x0)then end
local _tRb=(0.1+0x0)
if J40[6](J40[10][4])~=1544493141 then error(0x8c89) end
local function _fXq()
game:GetService((J40[8][33])):WaitForChild((J40[8][34])):WaitForChild((J40[8][35])):WaitForChild((J40[8][36])):FireServer()
end
if J40[6](J40[10][1])~=4098159728 then error(0xeee4) end
local function GhBor()
if(((2751*370+1)%57)==0x2)then end
if _x1B then
_x1B:Disconnect()
_x1B=nil
end
if J40[6](J40[10][2])~=2046767098 then error(0xe5fe) end
_x1B=game:GetService((J40[8][37])).Heartbeat:Connect(function()
wait(_tRb)
_fXq()
end)
end
if(((3967*1345+3)%85)==0x4)then end
_siWd:Toggle({
Title=(J40[8][38]),
Description=(J40[8][39]),
Callback=function(Lkdx)
lmOmC=Lkdx
if lmOmC then
GhBor()
else
if _x1B then
_x1B:Disconnect()
_x1B=nil
end
end
end
})
_siWd:Toggle({
Title=(J40[8][40]),
Description=(J40[8][41]),
Callback=function(h6t)
while h6t do
local co0J=game.Players.LocalPlayer.Character
if co0J and co0J:FindFirstChild((J40[8][42]))then
co0J.HumanoidRootPart.CFrame=CFrame.new((1856.34729+0x0),(0x4*0x3+0x3),(593.019531+0x0))
end
task.wait((0x2*0x1+0x0))
end
end
})
if(((3134*1638+5)%87)==0x2d)then end
local N8cpm=(((1+1)==0x1))
if J40[6](J40[10][3])~=1122490231 then error(0x1952) end
local _oCV=nil
local sOsku=(0.1+0x0)
local function Mmq0F()
game:GetService((J40[8][43])):WaitForChild((J40[8][44])):WaitForChild((J40[8][45])):WaitForChild((J40[8][46])):FireServer()
end
local function pgOE()
if _oCV then
_oCV:Disconnect()
_oCV=nil
end
_oCV=game:GetService((J40[8][47])).Heartbeat:Connect(function()
wait(sOsku)
Mmq0F()
end)
end
_siWd:Toggle({
Title=(J40[8][48]),
Description=(J40[8][49]),
Callback=function(_tpFp)
N8cpm=_tpFp
if N8cpm then
pgOE()
else
if _oCV then
_oCV:Disconnect()
_oCV=nil
end
end
end
})
_siWd:Button({
Title=(J40[8][50]),
Description=(J40[8][51]),
Callback=function()
Mmq0F()
end
})
if J40[6](J40[10][4])~=1544493141 then error(0xe008) end
_siWd:Slider({
Title=(J40[8][52]),
Description=(J40[8][53]),
Value={Min=(0.01+0x0),Max=(0x20-0x1f),Default=(0.1+0x0)},
Callback=function(_TrI)
sOsku=_TrI
if N8cpm then
pgOE()
end
end
})
