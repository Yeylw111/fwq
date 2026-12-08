--[[ This file is protected by ylw ]]
local bW={}
bW[1],bW[2],bW[3]=string.byte,string.char,table.concat
bW[4]=(function()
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
bW[6]=function(s)
local h=0
for i=1,#s do h=(h*131+bW[1](s,i))%0x100000000 end
return h%0x100000000
end
bW[5]={}
do local t="qGWAzbtRfesVXYDc" for i=1,#t do bW[5][bW[1](t,i)]=i-1 end end
bW[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=bW[2](bW[4](bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=bW[2]((bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=bW[4](bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)],(k*j)%256) o[j]=bW[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=bW[2]((bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=bW[2](bW[4](bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=bW[5][bW[1](s,i*2-1)]*16+bW[5][bW[1](s,i*2)] o[j]=bW[2]((255-((e-(k+j*9)%256))%256)) end
end
return bW[3](o)
end
bW[8]={((bW[7]("cXGYYtXVXDcssVsfsfeqfYfAfttDRWbVbqbsADzWWYWcWfbfqtGAceAAWsGtYzXDXGVfVV",(0x1b),6)) .. (bW[7]("YfXVXtqAVsVtVbsqYbfYfeffRAsfbVtGbVzDzWRWWbWeWGqVzbADAAWfGcGtXRXeVAVD",(0x1b),6))),((bW[7]("tqRzRAtVWqbzbV",(0xe7),4))),((bW[7]("YcXVYWXY",(0x51),2))),((bW[7]("qVqYcRzRDbcA",(0x4d),6))),((bW[7]("GtqAXAqWcDcAYA",(0x80),2))),((bW[7]("qfGeqDcRDReVfGezscVXetfRfetVAfzqbcbqtbqDqGqfGWcXseezfAeqstVqfReXWcRcRVbqGVAAWVAYGVbsDs",(0x53),1)) .. (bW[7]("qbqXGDczVVXXXcYWstcsfVfWeYtDRARXbzbWAYAeqfGDGcDcXRezfbftcsDeYAXsAfAeWcGzqtRftqWVqtGW",(0x53),1))),((bW[7]("sbsbfYte",(0x1e),2))),((bW[7]("qVcXDcDAYfcqcGYX",(0x29),6))),((bW[7]("VeeWRztGbzRDRcRcRfRA",(0x7c),5))),((bW[7]("cbqVRDcbYfXcAAAVGDeq",(0xc5),3))),((bW[7]("RzRGRGtztqbszqtWAVWWWWzA",(0x7d),6))),((bW[7]("GWGbzbctDsDbcb",(0x39),6))),((bW[7]("cYVXcXqDsA",(0x81),6)) .. (bW[7]("XfcYcRsYDR",(0x81),6)) .. (bW[7]("cbDXVbYXYV",(0x81),6)) .. (bW[7]("cWqzsW",(0x81),6))),((bW[7]("RDtztXbWbszqbs",(0x75),6))),((bW[7]("XDfbXbszcGcceYqGGGRAGcWzWszcbe",(0x19),1))),((bW[7]("stVGYVsfVYfWXG",(0xf3),3))),((bW[7]("ceXXeYDsfeffYXffsWYqReeGGWcA",(0xe7),4))),((bW[7]("WRbtAGqXbVtDRbAe",(0xf5),1))),((bW[7]("tGRRtVWsAAXtYW",(0x35),1))),((bW[7]("cqeWfzctsWee",(0x89),5))),((bW[7]("bqbRbWzbAR",(0xc8),2))),((bW[7]("eAzfbDftAVGbRbGbWbteccAz",(0x4d),4))),((bW[7]("RRtbVGbqzAeDbtAGfbzAGeRA",(0x84),2))),((bW[7]("DDDsDRYbVV",(0x62),2)) .. (bW[7]("DeDADVYGXX",(0x62),2)) .. (bW[7]("DtcqDtDzVX",(0x62),2)) .. (bW[7]("YbYq",(0x62),2))),((bW[7]("qzDfqDWWfeVXbq",(0x75),3))),((bW[7]("AfeWXVebAXtRtYGfzGYVcAsXfzXX",(0xe9),3))),((bW[7]("qbcDqzcG",(0x84),2))),((bW[7]("XtVffssYcsDYetXzWX",(0x16),1))),((bW[7]("szebfeRXRDff",(0xd2),6)) .. (bW[7]("eAsVeGfRtcRe",(0xd2),6)) .. (bW[7]("eefDfVRGtV",(0xd2),6))),((bW[7]("qeAVqXqVGAqcGD",(0x2c),5))),((bW[7]("XGXGVWVAVReWezRXez",(0xdf),6))),((bW[7]("qGYzVAcRfefbDzetsbYRtYec",(0xde),4))),((bW[7]("WVGWDqcYDWcfcD",(0x3c),5))),((bW[7]("AAWcWbGRqDqzWDceDXDqYfYDDf",(0x32),6))),((bW[7]("eRfWRGeb",(0xd5),6)) .. (bW[7]("ezftRRtc",(0xd5),6)) .. (bW[7]("fzfqRRfV",(0xd5),6)) .. (bW[7]("fzRYfbfY",(0xd5),6))),((bW[7]("sVYeYAXDXzVD",(0x92),4))),((bW[7]("WscRftzcDsVWWqfXzDGtsAcs",(0xb4),3))),((bW[7]("AGbAtAqzbVtVqXtzbc",(0xea),5))),((bW[7]("RR",(0x2),1))),((bW[7]("fXzXzRRszeqXtXqRAq",(0x56),4))),((bW[7]("cXGesqtGbAfVzetRGWDWfDsY",(0xd3),3))),((bW[7]("bWGYRtGtAYtqWGGszD",(0x60),2))),((bW[7]("fRRcDGeGstXReRbXVAfqzWsq",(0xb2),2))),((bW[7]("XsfsfbVffRbAsszbtD",(0x18),4))),((bW[7]("qAeeXVcWfcVDDWVbezYftstt",(0xdf),4))),((bW[7]("fezfAqRbeAYtWXfDYX",(0xa2),3))),((bW[7]("AtWDeqzqbbRtztqVtWWccGzc",(0x61),2))),((bW[7]("bGtcRXAebqtADGezsY",(0xa9),1))),((bW[7]("GcVbDRqDsVYscDYGVqczftfW",(0xc3),4))),((bW[7]("bYGYGfzXDRqsAYYfqG",(0x85),4))),((bW[7]("bqAfqzWbzzRYWYRqtcAVbbbe",(0xda),5))),((bW[7]("RWqDqAbfRGbbqtRbzD",(0x88),1))),((bW[7]("ezfXDDeDVAYzszteXqfYzcsY",(0xbf),2))),((bW[7]("WWtztRWVbzRcAWbctD",(0x61),5))),((bW[7]("VtYtDDVcYsYVfRYsXefbDccA",(0xa7),5))),((bW[7]("WDtqtAAttXzbADbVbW",(0xe3),5))),((bW[7]("XWsseWXVVtfcYAfteYseXAXR",(0x11),5))),((bW[7]("GAYDARXXYGWWDWYVqc",(0x21),2))),((bW[7]("ffcqXXeYcXXbtbAfWRtAqYGG",(0x36),5))),((bW[7]("eRYGWtRWWeAqbsRAbfqqRRzX",(0x63),1))),((bW[7]("eGfeGRbRAWqGWGzXDbqfAtXf",(0xa7),6))),((bW[7]("tsAXAcRAGzGYRVGfWezYWDGY",(0xc5),5))),((bW[7]("cXYeWqsGbAXVXeWRGWsWqDtY",(0x13),3))),((bW[7]("fXXWYYeGcscVeeAfqstAqXAc",(0x34),5))),((bW[7]("AfXDqqWRXzcAGRDsXeqYeceV",(0xaa),4))),((bW[7]("eAbDVRttbcsWARAXfYzYztRs",(0x8c),2))),((bW[7]("YDVDftsRXWcAsccWcGVYYRYV",(0x1b),5))),((bW[7]("VWYeDReVqVWc",(0x48),1))),((bW[7]("tWGqWtzeADRYARbXzYGAfReb",(0x78),1)))}
bW[9]=function(ve,mg3,...)
local HC8={}
local _ZFO=0
local _O3={...}
local qwK=1
while qwK<=#ve do
local AdQ=ve[qwK]
if AdQ==11 then qwK=qwK+1 _ZFO=_ZFO+1 HC8[_ZFO]=mg3[ve[qwK]]
elseif AdQ==13 then qwK=qwK+1 _ZFO=_ZFO+1 HC8[_ZFO]=_O3[ve[qwK]]
elseif AdQ==18 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]+HC8[_ZFO+1]
elseif AdQ==10 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]-HC8[_ZFO+1]
elseif AdQ==17 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]*HC8[_ZFO+1]
elseif AdQ==15 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]/HC8[_ZFO+1]
elseif AdQ==19 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]%HC8[_ZFO+1]
elseif AdQ==1 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]//HC8[_ZFO+1]
elseif AdQ==3 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]^HC8[_ZFO+1]
elseif AdQ==6 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]..HC8[_ZFO+1]
elseif AdQ==16 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]==HC8[_ZFO+1]
elseif AdQ==8 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]~=HC8[_ZFO+1]
elseif AdQ==4 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]<HC8[_ZFO+1]
elseif AdQ==12 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]<=HC8[_ZFO+1]
elseif AdQ==9 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]>HC8[_ZFO+1]
elseif AdQ==14 then _ZFO=_ZFO-1 HC8[_ZFO]=HC8[_ZFO]>=HC8[_ZFO+1]
elseif AdQ==7 then HC8[_ZFO]=-HC8[_ZFO]
elseif AdQ==5 then HC8[_ZFO]=not HC8[_ZFO]
elseif AdQ==2 then HC8[_ZFO]=#HC8[_ZFO]
end
qwK=qwK+1
end
return HC8[_ZFO]
end
do
local ok3,b=pcall(function() return bW[1]("A",1)==65 and bW[2](66)=="B" and bW[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x92a4) end
end
bW[10]={"2f6860753de833b453f","6375e85fce77394a980e7f24b","7b67ea095d83a1f02c2704b42b4","160a4d07fe03fba2d3f38e2cc5"}
if bW[6](bW[10][1])~=1019025064 or bW[6](bW[10][2])~=594554085 or bW[6](bW[10][3])~=3795549711 or bW[6](bW[10][4])~=1412417532 then error(0xd40f) end
bW[11]=loadstring or load
local _qSg=(bW[11])(game:HttpGet((bW[8][1])))()
local dRuJ=_qSg:CreateWindow({
Title=(bW[8][2]),
Icon=(bW[8][3]),
Author=(bW[8][4]),
Folder=(bW[8][5]),
Background=(bW[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x24d)-0x24d),(0x3ee4-0x3d18)),
Transparency=(0.0+0x1-0x1),
Theme=(bW[8][7]),
SideBarWidth=(0xd*0xf+0x5),
ScrollBarEnabled=(((2-1)==0x1)),
})
local ruLJS=dRuJ.UIElements.Main
if ruLJS then
local _C0LlH=Instance.new((bW[8][8]))
_C0LlH.Name=(bW[8][9])
if(((1513*3111+4)%87)==0x4)then end
_C0LlH.Thickness=(1.5*1.0)
_C0LlH.Color=Color3.fromRGB((0x2*0x2+0x38),(0x12*0x8+0x6),(0x9f6-0x8f7))
_C0LlH.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local T5GQX=Instance.new((bW[8][10]))
T5GQX.Name=(bW[8][11])
if bW[6](bW[10][1])~=1019025064 then error(0x5e81) end
T5GQX.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ac-0x1ac),Color3.fromRGB(((200+0x1c6)-0x1c6),(0x19*0x9+0xa),(0x356-0x257))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xac8-0xa50),(0x3*0x3f+0x1),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x11*0x2+0x6),(0xd34-0xcb2),(0x103-0x4))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x30c-0x2f8),(0x23*0x2+0x0),(0x58*0x2+0x18))),
ColorSequenceKeypoint.new((0x4-0x3),Color3.fromRGB(((8+0x145)-0x145),(0x244-0x230),(0x1e0-0x1a4)))
})
if(((518*1313+6)%48)==0xf)then end
T5GQX.Enabled=(((2-1)==0x1))
T5GQX.Offset=Vector2.new((0x1c4-0x1c4),(0x52-0x52))
_C0LlH.Parent=ruLJS
T5GQX.Parent=_C0LlH
task.spawn(function()
local n26R=(0x5f0-0x5c8)
while ruLJS and ruLJS.Parent do
task.wait((0.01+0x0))
T5GQX.Rotation=(T5GQX.Rotation+n26R*(0.1+0x0))%(0x3138-0x2fd0)
end
end)
end
if bW[6](bW[10][2])~=594554085 then error(0x6191) end
dRuJ:EditOpenButton({
Title=(bW[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x19b)-0x19b),(0xd*0x1+0x3)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x37f)-0x37f),(0x19*0x9+0xa),((255+0xdf)-0xdf))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x306)-0x306),(0x349-0x29f),(0x289-0x18a))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0xe9)-0xe9),(0x14a-0xdc),(0x3f*0x2+0x81))),
ColorSequenceKeypoint.new(((1+0x12a)-0x12a),Color3.fromRGB(((10+0x288)-0x288),(0x15*0x1+0x9),(0xd*0x2+0x36)))
}),
Draggable=((not(0x1==0x0))),
})
dRuJ:Tag({
Title=(bW[8][13]),
Color=Color3.fromHex((bW[8][14]))
})
if(((1642*2613+4)%39)==0x1f)then end
dRuJ:Tag({
Title=(bW[8][15]),
Color=Color3.fromHex((bW[8][16]))
})
if(((3202*1756+3)%79)>=0x4f)then end
dRuJ:Tag({
Title=(bW[8][17])..os.date((bW[8][18])),
Color=Color3.fromHex((bW[8][19]))
})
if(((853*3288+4)%13)>=0xd)then end
local FpMV=dRuJ:Tab({
Title=(bW[8][20]),
Icon=(bW[8][21]),
})
local n8h2=FpMV:Section({Title=(bW[8][22]),Opened=(((0x1+0x0)==0x1))})
local _HfTdT=((2<1))
local _lqMh=(0.0*1.0)
if(((4035*1414+6)%24)>=0x18)then end
local hte=(((0x1-0x1)==0x2))
if bW[6](bW[10][3])~=3795549711 then error(0x8ffc) end
local _Of9e3=(0.5*1.0)
n8h2:Toggle({
Title=(bW[8][23]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(X0xTg)
hte=X0xTg
if X0xTg then
task.spawn(function()
local WPo=game:GetService((bW[8][24])):WaitForChild((bW[8][25]))
local bFfn=WPo:WaitForChild((bW[8][26]))
local m0bB={
(bW[8][27])
}
while hte do
pcall(function()
bFfn:FireServer(unpack(m0bB))
end)
task.wait(_Of9e3)
end
end)
end
end,
})
if(((3694*3595+6)%26)>=0x1a)then end
n8h2:Toggle({
Title=(bW[8][28]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_Ea2W0)
_HfTdT=_Ea2W0
if _Ea2W0 then
task.spawn(function()
local _f72=game:GetService((bW[8][29])):WaitForChild((bW[8][30]))
local aEsj=_f72:WaitForChild((bW[8][31]))
local WTL={
999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999,
((0x0==0x1))
}
while _HfTdT do
pcall(function()
aEsj:FireServer(unpack(WTL))
end)
task.wait(_lqMh)
end
end)
end
end,
})
if bW[6](bW[10][4])~=1412417532 then error(0xd7ad) end
local BL7n=FpMV:Section({Title=(bW[8][32]),Opened=((0x0==0x0))})
local _Vdbl=game:GetService((bW[8][33]))
local A8ww=_Vdbl.LocalPlayer
if(((1543*624+2)%81)==0x26)then end
local _Fij=workspace:WaitForChild((bW[8][34]))
local function EI4KE(vOO)
local _Q9H=A8ww.Character or A8ww.CharacterAdded:Wait()
if(((3184*1619+5)%62)>=0x3e)then end
local nlZC=_Q9H:FindFirstChild((bW[8][35]))
if not nlZC then return end
local lIW7F=_Fij:FindFirstChild((bW[8][36])..vOO)
if lIW7F then
nlZC.CFrame=CFrame.new(lIW7F.Position+Vector3.new((0x35b-0x35b),(0x26e-0x26b),(0x134-0x134)))
else
if(((1311*442+1)%48)==0x25)then end
_qSg:Notify({
Title=(bW[8][37]),
Content=(bW[9])({11,1,13,1,6},{(bW[8][38])},vOO),
Icon=(bW[8][39]),
Duration=((3+0xbd)-0xbd),
})
end
end
if bW[6](bW[10][1])~=1019025064 then error(0x3600) end
BL7n:Button({
Title=(bW[8][40]),
Desc=(bW[8][41]),
Callback=function()
EI4KE((0x6f-0x6e))
end,
})
BL7n:Button({
Title=(bW[8][42]),
Desc=(bW[8][43]),
Callback=function()
EI4KE(((2+0x7c)-0x7c))
end,
})
BL7n:Button({
Title=(bW[8][44]),
Desc=(bW[8][45]),
Callback=function()
EI4KE(((3+0x2f3)-0x2f3))
end,
})
if bW[6](bW[10][2])~=594554085 then error(0x2c80) end
BL7n:Button({
Title=(bW[8][46]),
Desc=(bW[8][47]),
Callback=function()
EI4KE(((4+0xb)-0xb))
end,
})
BL7n:Button({
Title=(bW[8][48]),
Desc=(bW[8][49]),
Callback=function()
EI4KE((0x2*0x2+0x1))
end,
})
if(((2165*1875+5)%22)>=0x16)then end
BL7n:Button({
Title=(bW[8][50]),
Desc=(bW[8][51]),
Callback=function()
EI4KE((0x3*0x2+0x0))
end,
})
BL7n:Button({
Title=(bW[8][52]),
Desc=(bW[8][53]),
Callback=function()
EI4KE(((7+0x172)-0x172))
end,
})
if bW[6](bW[10][3])~=3795549711 then error(0x3e1c) end
BL7n:Button({
Title=(bW[8][54]),
Desc=(bW[8][55]),
Callback=function()
EI4KE((0x60-0x58))
end,
})
BL7n:Button({
Title=(bW[8][56]),
Desc=(bW[8][57]),
Callback=function()
EI4KE((0x200-0x1f7))
end,
})
BL7n:Button({
Title=(bW[8][58]),
Desc=(bW[8][59]),
Callback=function()
EI4KE((0x2*0x5+0x0))
end,
})
if(((3687*2313+4)%87)==0xe)then end
BL7n:Button({
Title=(bW[8][60]),
Desc=(bW[8][61]),
Callback=function()
EI4KE(((11+0x20c)-0x20c))
end,
})
BL7n:Button({
Title=(bW[8][62]),
Desc=(bW[8][63]),
Callback=function()
EI4KE((0x6*0x2+0x0))
end,
})
if bW[6](bW[10][4])~=1412417532 then error(0x28b3) end
BL7n:Button({
Title=(bW[8][64]),
Desc=(bW[8][65]),
Callback=function()
EI4KE((0x2*0x2+0x9))
end,
})
if bW[6](bW[10][1])~=1019025064 then error(0xe184) end
BL7n:Button({
Title=(bW[8][66]),
Desc=(bW[8][67]),
Callback=function()
EI4KE((0x142-0x134))
end,
})
if(((1537*754+1)%66)==0x21)then end
BL7n:Button({
Title=(bW[8][68]),
Desc=(bW[8][69]),
Callback=function()
EI4KE((0xc*0x1+0x3))
end,
})
