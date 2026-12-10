--[[ This file is protected by ylw ]]
local j89={}
j89[1],j89[2],j89[3]=string.byte,string.char,table.concat
j89[4]=(function()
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
j89[6]=function(s)
local h=0
for i=1,#s do h=(h*131+j89[1](s,i))%0x100000000 end
return h%0x100000000
end
j89[5]={}
do local t="zRtVsDAqWbGXfecY" for i=1,#t do j89[5][j89[1](t,i)]=i-1 end end
j89[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=j89[2](j89[4](j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=j89[2]((j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=j89[4](j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)],(k*j)%256) o[j]=j89[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=j89[2]((j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=j89[2](j89[4](j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=j89[5][j89[1](s,i*2-1)]*16+j89[5][j89[1](s,i*2)] o[j]=j89[2]((255-((e-(k+j*9)%256))%256)) end
end
return j89[3](o)
end
j89[8]={((j89[7]("YWcbecfqXqcXYRfsWGAsADVRsXDzVtVXRDzYzYYsYReVfeesGAGRWqWRWWtqqDsfDeRtRV",(0x83),1)) .. (j89[7]("YDcsfAfzYDczcYfseDtGAzqGsGsGAbVXzDzfRcYsXXfffYetGAYGWYWcbDAqVWDqsWsb",(0x83),1))),((j89[7]("fzGeAeGfGWbeqe",(0x2a),2))),((j89[7]("cAcDYfcc",(0xc8),5))),((j89[7]("bbWqWeteqYAR",(0xf8),2))),((j89[7]("zftzRYRqffzzzq",(0x3b),4))),((j89[7]("GXGsGbbGWsVcVcVRsfDRVRVGtGzcDqcDYf",(0xb6),1)) .. (j89[7]("GcYYWsWYWcAWAAtYRGzbAGVWVAzeRAGbcR",(0xb6),1)) .. (j89[7]("GtGqYtbWbtAtAtVRsVDetsVAtfsVRscqYG",(0xb6),1)) .. (j89[7]("GeYYXsWqbAAVqssRsYDqVtVfVVzVRWctff",(0xb6),1)) .. (j89[7]("YtcqcseffqVRtWtARYzeqAAzAAstzbcWYs",(0xb6),1))),((j89[7]("DcqAWtqA",(0xe1),4))),((j89[7]("RAscsAsYAqcezsRe",(0x48),3))),((j89[7]("ADAsARDeDWVzVXssVszV",(0xba),2))),((j89[7]("tYttqAcGbcttXqbWefYR",(0xa4),3))),((j89[7]("XqbsWcbXsAqAAAAcAsqDqeAt",(0xf9),5))),((j89[7]("WzAeteAfAWDeVe",(0xea),2))),((j89[7]("WftDVXqYsttYAetqtD",(0x55),4)) .. (j89[7]("WXsYDtqesGsDAYRRtq",(0x55),4))),((j89[7]("RqzqqXReDeVVXq",(0x27),1))),((j89[7]("YXzVsfRGYtVWqfAYctcVRDXqezzz",(0x13),2))),((j89[7]("XbfqGGXfWAWWfs",(0xf6),3))),((j89[7]("cVXAWqesqVqtfAqtWfXGAVqXYfee",(0xfd),4))),((j89[7]("esGqtAVesWRYRGtW",(0xe4),1))),((j89[7]("WbbbbVbGbqbtWG",(0x95),4))),((j89[7]("YfbfGfYzWAXX",(0xe4),4))),((j89[7]("qVDeAsDGDXDz",(0xd6),2))),((j89[7]("AcfXbRAbXD",(0xc7),2)) .. (j89[7]("fYAVbWXGDY",(0xc7),2)) .. (j89[7]("WRWefVWWDV",(0xc7),2)) .. (j89[7]("qYAsXV",(0xc7),2))),((j89[7]("ezXXXqGYbVGebGbtWeAY",(0x16),2))),((j89[7]("tbtcttRGtAYfYYYqcfYG",(0x44),6))),((j89[7]("bDGfbfGYbAbcbG",(0xb6),4))),((j89[7]("fWeceDeGAV",(0x46),3)) .. (j89[7]("RWscbDbGqz",(0x46),3)) .. (j89[7]("sWVYtsfXqV",(0x46),3)) .. (j89[7]("eGVz",(0x46),3))),((j89[7]("fqeDeWeDeDfRbffWXtXAXqXR",(0x86),4))),((j89[7]("XAbfWcbcGDbDbfbYbV",(0x71),5))),((j89[7]("sbqYsRqVqXqDAeDAse",(0x85),5))),((j89[7]("RqtVVfVzRGzfzR",(0x28),5))),((j89[7]("RzzWYsYbYGfA",(0x77),2)) .. (j89[7]("RDzbzteccbcq",(0x77),2)) .. (j89[7]("zqYccAfc",(0x77),2))),((j89[7]("tsVteGzWtqVAWYtWRtqtzfzcDAezeG",(0x54),3))),((j89[7]("GDYVYzWzYGtcAXRsVbDf",(0x33),1)) .. (j89[7]("fzffqGVszzcsYcfYfbec",(0x33),1)) .. (j89[7]("tDtVqGWVfczGAGtzRc",(0x33),1))),((j89[7]("AsDtbcVeVzWXsVRcqtVzzAAz",(0x71),2))),((j89[7]("VWeszAtzXA",(0x96),6)) .. (j89[7]("eGRttqfRYA",(0x96),6)) .. (j89[7]("VDVtfqRXYe",(0x96),6)) .. (j89[7]("RRRVXq",(0x96),6))),((j89[7]("GtVfDGbzVzsbWRRYsbqsttzGAVYY",(0x41),4)) .. (j89[7]("DGGsAfVVWYVeRfqYVbVzqRRqYYDY",(0x41),4)) .. (j89[7]("sVVDbAsqtYWAtRsGqqRGtbqtVGzt",(0x41),4))),((j89[7]("RGAGqbRsDbWV",(0xf8),5)) .. (j89[7]("RXqRDVRbsWXV",(0xf8),5)) .. (j89[7]("RXsVsbRbqDGG",(0xf8),5)) .. (j89[7]("RXsVsbRbqDGG",(0xf8),5))),((j89[7]("XDfeesAe",(0x50),1)) .. (j89[7]("fbcXbRze",(0x50),1)) .. (j89[7]("eeWfcXze",(0x50),1)) .. (j89[7]("XWcYfsAR",(0x50),1)) .. (j89[7]("ezfX",(0x50),1)))}
do
local ok3,b=pcall(function() return j89[1]("A",1)==65 and j89[2](66)=="B" and j89[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd9c1) end
end
j89[10]={"bec74a428bfb44","d59949d24b3eb47","aa546b7d186a61c","0f1d17ce8f4c9b631","2c7e4ed2b60eea2d5","1d61bebec85a0657"}
if j89[6](j89[10][1])~=2530083492 or j89[6](j89[10][2])~=4081612433 or j89[6](j89[10][3])~=3445305978 or j89[6](j89[10][4])~=864136469 or j89[6](j89[10][5])~=429437692 or j89[6](j89[10][6])~=2073436821 then error(0x2c48) end
j89[11]=loadstring or load
local _yjz=(j89[11])(game:HttpGet((j89[8][1])))()
if(((1743*3653+3)%31)==0x18)then end
local _wZbG=_yjz:CreateWindow({
Title=(j89[8][2]),
Icon=(j89[8][3]),
Author=(j89[8][4]),
Folder=(j89[8][5]),
Background=(j89[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x27)-0x27),(0x2ef-0x123)),
Transparency=(0.0+0x0),
Theme=(j89[8][7]),
SideBarWidth=(0x5f*0x2+0xa),
ScrollBarEnabled=((not(0x1==0x0))),
})
local qQeuf=_wZbG.UIElements.Main
if j89[6](j89[10][1])~=2530083492 then error(0x448c) end
if qQeuf then
local _vfNr3=Instance.new((j89[8][8]))
_vfNr3.Name=(j89[8][9])
_vfNr3.Thickness=(1.5*1.0)
if(((4069*3291+4)%17)==0x7)then end
_vfNr3.Color=Color3.fromRGB((0x8*0x7+0x4),(0x79e-0x708),(0x21*0x7+0x18))
_vfNr3.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2153*87+1)%84)==0x33)then end
local YFW=Instance.new((j89[8][10]))
if(((1286*3307+4)%48)==0x2d)then end
YFW.Name=(j89[8][11])
YFW.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2e)-0x2e),Color3.fromRGB((0x9*0x16+0x2),(0x1f*0x7+0x12),(0x10*0xf+0xf))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x21*0x2+0x36),(0x474-0x3b6),(0x25f-0x160))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x4*0xa+0x0),((130+0xe6)-0xe6),(0x7*0x24+0x3))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x59)-0x59),(0x9*0x2+0x34),(0x60*0x2+0x8))),
ColorSequenceKeypoint.new(((1+0x207)-0x207),Color3.fromRGB((0x5*0x1+0x3),(0x3*0x2+0xe),(0xb*0x5+0x5)))
})
if j89[6](j89[10][2])~=4081612433 then error(0x25b2) end
YFW.Enabled=((0x0==0x0))
YFW.Offset=Vector2.new((0x357-0x357),(0xa-0xa))
if(((966*2970+3)%94)==0x34)then end
_vfNr3.Parent=qQeuf
if(((95*1583+4)%81)==0x15)then end
YFW.Parent=_vfNr3
if(((2702*2191+6)%70)==0xc)then end
task.spawn(function()
local qBC1Y=(0x5*0x2+0x1e)
while qQeuf and qQeuf.Parent do
task.wait((0.01+0x0))
YFW.Rotation=(YFW.Rotation+qBC1Y*(0.1+0x0))%(0x8e*0x2+0x4c)
end
end)
end
if j89[6](j89[10][3])~=3445305978 then error(0x7474) end
_wZbG:EditOpenButton({
Title=(j89[8][12]),
Icon="",
CornerRadius=UDim.new((0xd8-0xd8),(0x270-0x260)),
StrokeThickness=(0x338-0x336),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x22a-0x22a),Color3.fromRGB((0x3ec-0x324),(0x1b8a-0x1a9f),((255+0x180)-0x180))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x22*0x2+0x16),(0x1c*0x2+0x72),(0x23dc-0x22dd))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x155)-0x155),((110+0x28e)-0x28e),(0x1f*0x8+0x7))),
ColorSequenceKeypoint.new((0x2cd-0x2cc),Color3.fromRGB(((10+0x372)-0x372),((30+0x231)-0x231),(0xf*0x5+0x5)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_wZbG:Tag({
Title=(j89[8][13]),
Color=Color3.fromHex((j89[8][14]))
})
if j89[6](j89[10][4])~=864136469 then error(0xa17d) end
_wZbG:Tag({
Title=(j89[8][15]),
Color=Color3.fromHex((j89[8][16]))
})
_wZbG:Tag({
Title=(j89[8][17])..os.date((j89[8][18])),
Color=Color3.fromHex((j89[8][19]))
})
if j89[6](j89[10][5])~=429437692 then error(0xf768) end
local bQSVa=_wZbG:Tab({
Title=(j89[8][20]),
Icon=(j89[8][21]),
})
bQSVa:Keybind({
Title=(j89[8][22]),
Desc=(j89[8][23]),
Value=(j89[8][24]),
Callback=function(q7rs)
_wZbG:Toggle()
end,
})
if(((3744*3984+3)%40)==0x1c)then end
local dQxI=game:GetService((j89[8][25]))
local _LM34=game:GetService((j89[8][26]))
if j89[6](j89[10][6])~=2073436821 then error(0x7a13) end
local _eDH1F=_LM34:WaitForChild((j89[8][27]))
if(((788*1869+6)%64)==0x17)then end
local XXdTt=_eDH1F:WaitForChild((j89[8][28]))
local _YfQG=_eDH1F:WaitForChild((j89[8][29]))
if j89[6](j89[10][1])~=2530083492 then error(0x4533) end
local _k0n=_eDH1F:WaitForChild((j89[8][30]))
local xkz=(((1+1)==0x1))
local ew44=(((1+1)==0x1))
local coXk=(((0x1-0x1)==0x2))
if j89[6](j89[10][2])~=4081612433 then error(0x549d) end
local YyCj=(((0x1-0x1)==0x2))
if(((2434*149+5)%79)==0x2f)then end
task.spawn(function()
while(((2-1)==0x1))do
if xkz then
for _A7Q1n=(0xd-0xc),(0xec-0xe2)do XXdTt:FireServer()end
end
task.wait((0.1*1.0))
end
end)
if(((1405*566+3)%87)==0x20)then end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if ew44 then _YfQG:FireServer()end
task.wait((0.5+0x0))
end
end)
task.spawn(function()
local _ZZO=Vector3.new(-(2.45*1.0),(7.72*1.0),(788.82+0x1-0x1))
while((0x0==0x0))do
if coXk then
local _vrZon=dQxI.LocalPlayer
if _vrZon.Character and _vrZon.Character:FindFirstChild((j89[8][31]))then
_vrZon.Character.HumanoidRootPart.CFrame=CFrame.new(_ZZO)
end
end
task.wait((0x273-0x271))
end
end)
if j89[6](j89[10][3])~=3445305978 then error(0xf5a9) end
bQSVa:Toggle({
Title=(j89[8][32]),
Desc=(j89[8][33]),
Value=((not(0x0==0x0))),
Callback=function(EHTGj)
xkz=EHTGj
end
})
if j89[6](j89[10][4])~=864136469 then error(0xa634) end
bQSVa:Toggle({
Title=(j89[8][34]),
Desc=(j89[8][35]),
Value=((2<1)),
Callback=function(dhQD)
ew44=dhQD
end
})
bQSVa:Toggle({
Title=(j89[8][36]),
Desc=(j89[8][37]),
Value=((2<1)),
Callback=function(sj5o)
coXk=sj5o
end
})
bQSVa:Button({
Title=(j89[8][38]),
Desc="",
Callback=function()
if YyCj then return end
YyCj=(((2-1)==0x1))
task.spawn(function()
for F6U=(0x1a-0x19),(0x5b-0x3d)do
_k0n:FireServer((((2-1)==0x1)),F6U)
task.wait(((1+0x1b8)-0x1b8))
end
YyCj=((not(0x0==0x0)))
end)
end
})
