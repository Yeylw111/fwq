--[[ This file is protected by ylw ]]
local Vg={}
Vg[1],Vg[2],Vg[3]=string.byte,string.char,table.concat
Vg[4]=(function()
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
Vg[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Vg[1](s,i))%0x100000000 end
return h%0x100000000
end
Vg[5]={}
do local t="tXWVecbqDsYzARfG" for i=1,#t do Vg[5][Vg[1](t,i)]=i-1 end end
Vg[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Vg[2](Vg[4](Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Vg[2]((Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Vg[4](Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)],(k*j)%256) o[j]=Vg[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Vg[2]((Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Vg[2](Vg[4](Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Vg[5][Vg[1](s,i*2-1)]*16+Vg[5][Vg[1](s,i*2)] o[j]=Vg[2]((255-((e-(k+j*9)%256))%256)) end
end
return Vg[3](o)
end
Vg[8]={((Vg[7]("XWtzVzfsGbRAXbtRGszqzXYeszsf",(0xfe),6)) .. (Vg[7]("tRtRGcGWfDfzRVRqAtzczGYVYqsW",(0xfe),6)) .. (Vg[7]("eYeXVDfsfzRcftfVtezRzWzcfXsW",(0xfe),6)) .. (Vg[7]("eAGGtcGGGWfbXbAsARAcYGfsfWRq",(0xfe),6)) .. (Vg[7]("GfGXfAWsftRARzAbGzzVYGYfss",(0xfe),6))),((Vg[7]("tbVWtRXqcfRWGR",(0x3d),1))),((Vg[7]("zDYVzbYe",(0xe5),5))),((Vg[7]("YYzAcfzWYtYb",(0xb3),4))),((Vg[7]("GeeXtecfGAAYtY",(0xce),3))),((Vg[7]("qGXffAtXVbeGDRAsWqXXbcqAezfbtXRtcfsYbDReWVsYDsWRsbzVDtsRbz",(0xed),3)) .. (Vg[7]("DGsYfsAezVAYYRADbqcWbcsRGzAbzcqtGzWzesXeqWsYtAsDDbebVXAAqz",(0xed),3)) .. (Vg[7]("DsGeWWRYRDqReWRqReWsWfDVftscsYbGVAzqXVqfDReDeqAVVXsAXD",(0xed),3))),((Vg[7]("WzXRGzGR",(0x62),1))),((Vg[7]("zeYVYDAezRzcYAYX",(0x9c),4))),((Vg[7]("sWGAWbqXszcqzfVsVWcf",(0x7a),3))),((Vg[7]("VWWVWYtWXWXWXtXsXXGb",(0xb2),5))),((Vg[7]("bqffYbefDbzfzqtAVbXGGbVA",(0x18),3))),((Vg[7]("zctzczqWcsRADX",(0x45),3))),((Vg[7]("fqDYDeAtDcft",(0xf4),1)) .. (Vg[7]("feYYzAARszGe",(0xf4),1)) .. (Vg[7]("fqzbYVAGzzfz",(0xf4),1))),((Vg[7]("YDADYeRWYWRAYD",(0x44),5))),((Vg[7]("teqWeYYeDVXz",(0x85),3))),((Vg[7]("AczAsRseDzDWsA",(0xb7),6))),((Vg[7]("fAAsebcYGGWsVGfqVqVWARXbfVzW",(0x8f),6))),((Vg[7]("sbtetfzezYzAbXWD",(0x7a),3))),((Vg[7]("DfqtAYWAfXDGze",(0x86),3))),((Vg[7]("qeDzqzDfqcqRqs",(0xd7),4))),((Vg[7]("fGfDRsAVzfAWAzYqsqzX",(0xfb),6))),((Vg[7]("tGtcXVtYtttG",(0xad),5)) .. (Vg[7]("VAXetbtWVYXD",(0xad),5)) .. (Vg[7]("VWXWtWtXtA",(0xad),5))),((Vg[7]("VbtbGWGRGbAWGbYRzzzf",(0x59),1))),((Vg[7]("qzbzbzcVcVqt",(0xab),6))),((Vg[7]("VqXGXGttXGXVVzXttYfq",(0xb2),5))),((Vg[7]("AGAfzb",(0x4b),2))),((Vg[7]("RAVscDXctztbtz",(0xf2),1))),((Vg[7]("AqRWRtRsAXRXAA",(0x57),4))),((Vg[7]("VzWRWbVAVqVqWA",(0x23),5))),((Vg[7]("VVWGVW",(0xaa),5))),((Vg[7]("YGssbbsGqfezYWbWVteYeDXc",(0xed),6))),((Vg[7]("tWGDGcGcRztV",(0x40),6))),((Vg[7]("DbqbqzbcbXcGbzscbYcG",(0x9b),6))),((Vg[7]("zeYYRfXetDWGbXGRDfXX",(0x55),3))),((Vg[7]("VftffWGcARRYRVfDDcDzsADDbbqY",(0x60),1))),((Vg[7]("VzVeWA",(0x15),4))),((Vg[7]("GDzVYqDGARYYbfbqcceXcq",(0xac),1))),((Vg[7]("YbsWDzqtqq",(0xa9),4))),((Vg[7]("ffAqAfAWRYRGscfDRWARzcYzYz",(0xd0),5))),((Vg[7]("RRGsGtGXGXfc",(0x62),4))),((Vg[7]("cfDAqcqD",(0xdf),4)) .. (Vg[7]("DGqGDXDX",(0xdf),4)) .. (Vg[7]("VAbYqYqA",(0xdf),4)) .. (Vg[7]("stqfDqqz",(0xdf),4))),((Vg[7]("AfYqYYfG",(0x76),1))),((Vg[7]("bXbtcGWcbbbzcAeYeqeGWq",(0xcd),2))),((Vg[7]("XDWWXzWqXRXz",(0x39),4))),((Vg[7]("sfWqXfWqYfRbqReWqGtbVfWqAffbVA",(0x8),3))),((Vg[7]("fcReRczbzz",(0x63),4))),((Vg[7]("AbDDVVzWqRcWXDAfWcfzbV",(0x56),3))),((Vg[7]("GVGVXWRcVeYc",(0xf0),3))),((Vg[7]("tXVVWcWtVGWqWcqDtDXVWb",(0x20),5))),((Vg[7]("VAzsXt",(0x15),3))),((Vg[7]("AbGqfRGqAeRtDqGDAeRbRGRV",(0x49),5))),((Vg[7]("czbVAYYeXA",(0x8),3))),((Vg[7]("XGVGVfVeWz",(0xa8),5)) .. (Vg[7]("WeVVVtVzVq",(0xa8),5)) .. (Vg[7]("WqqbtYVWVb",(0xa8),5)) .. (Vg[7]("WVVVWz",(0xa8),5))),((Vg[7]("fYsfsR",(0xd2),5))),((Vg[7]("DbDbqsqccqXfcGbecceVeteDWt",(0xc6),2))),((Vg[7]("eGcXbRAV",(0x17),3))),((Vg[7]("qtqzDWqfbfbDXGeAcfcbcqez",(0xde),4))),((Vg[7]("ezeWbV",(0xfd),1))),((Vg[7]("bGcXWtVDWWeDWbfAfbfAAAAe",(0x1a),1))),((Vg[7]("YqAXARADzbAtzz",(0x96),4))),((Vg[7]("eXVqVeXt",(0xc1),2))),((Vg[7]("WGXzftfs",(0x3c),5))),((Vg[7]("sXqfqzbV",(0x8),2))),((Vg[7]("RWscceAe",(0x81),3))),((Vg[7]("GqAVADAX",(0xd0),5))),((Vg[7]("sYzzDcDDszqscteAcccqWtVttXXzGe",(0xbd),1))),((Vg[7]("XAVDVXWRWAWeXRXsWt",(0x27),4))),((Vg[7]("bDbzbVcDeAeqVGVeeAXsXRtttGGztf",(0x56),6))),((Vg[7]("VRescccW",(0xe),4))),((Vg[7]("eVtADbbtXYzeqftsqVtf",(0x1a),3))),((Vg[7]("cqeYVYVzWGWVXYWbXGfc",(0x9d),2))),((Vg[7]("WYeDVGeb",(0x13),4))),((Vg[7]("fVGbfGGzffRVAbRWAtADscsR",(0x47),5)) .. (Vg[7]("zfYWYqYAYRscsqsesssfsf",(0x47),5))),((Vg[7]("DtDADVDY",(0xcf),4))),((Vg[7]("sfDzDDqt",(0x15),2))),((Vg[7]("bzWsVDtz",(0x32),1))),((Vg[7]("GRttGVGz",(0x47),6))),((Vg[7]("GbtAqWDDefseqzsW",(0x16),3))),((Vg[7]("bqqRXsqtWfGzzYYzYDVzXDAbGYXeYY",(0x8a),6))),((Vg[7]("tVsRzzGVYcDbfcYbzXRcYbsW",(0xe0),4))),((Vg[7]("zzAczRzAzqYqszsfYW",(0xa3),4))),((Vg[7]("zesbqtbXqV",(0xd9),1)) .. (Vg[7]("DcsWqebDqf",(0xd9),1)) .. (Vg[7]("zcDqbGqGqz",(0xd9),1)) .. (Vg[7]("DXsb",(0xd9),1))),((Vg[7]("tGtqGVttfXfcAW",(0x6b),2))),((Vg[7]("ffYsYXDzsfDYbbqqee",(0xac),1))),((Vg[7]("VXWeXeXffbGGtqGzGWfVAs",(0x70),2))),((Vg[7]("fcRbAV",(0x89),1))),((Vg[7]("ARfDXDfsfWtbzqsYffYVYRRY",(0xed),2))),((Vg[7]("bVsGRYGt",(0x84),3))),((Vg[7]("zYscssbcbG",(0x7a),5))),((Vg[7]("GGzXzAzGDcsqbAqb",(0xaa),1))),((Vg[7]("qGXDVzeeWcVYeRVWtzcXWfXWcsqYqs",(0xcb),5))),((Vg[7]("cbXYcfDt",(0x4),3))),((Vg[7]("DfYbsRsz",(0xb5),4))),((Vg[7]("seXWtDettRVVWRqzbcXeeYDq",(0x70),1))),((Vg[7]("YtbVeXsXbVczDcccVzqbeDVR",(0x40),4))),((Vg[7]("GsYszGGWYWss",(0x7),5)) .. (Vg[7]("GqsDsbGRYbDR",(0x7),5)) .. (Vg[7]("GqDVYXGVDYse",(0x7),5))),((Vg[7]("VWfXfGWWRqzsXbYzAztWRbYX",(0xb0),4))),((Vg[7]("GttDGGGR",(0x53),4))),((Vg[7]("XRYqDzGYDGzDYtGtftDzAGtA",(0xeb),1))),((Vg[7]("VVebDDeeXYqe",(0x85),2))),((Vg[7]("XYWzAfzstzYffzqzYf",(0xf0),3))),((Vg[7]("WGWXXXqfbXsRbRetDq",(0x9a),2))),((Vg[7]("DfsYzetYqXDVGVsRze",(0xbb),1))),((Vg[7]("cGcVcD",(0x95),6))),((Vg[7]("VzeeVA",(0x5),4))),((Vg[7]("bbesce",(0xb1),6))),((Vg[7]("GqfAsA",(0xa5),1)))}
Vg[9]=function(GD,To,...)
local vWw={}
local K0=0
local _bTC={...}
local vzJ=1
while vzJ<=#GD do
local aJ=GD[vzJ]
if aJ==1 then vzJ=vzJ+1 K0=K0+1 vWw[K0]=To[GD[vzJ]]
elseif aJ==4 then vzJ=vzJ+1 K0=K0+1 vWw[K0]=_bTC[GD[vzJ]]
elseif aJ==10 then K0=K0-1 vWw[K0]=vWw[K0]+vWw[K0+1]
elseif aJ==2 then K0=K0-1 vWw[K0]=vWw[K0]-vWw[K0+1]
elseif aJ==15 then K0=K0-1 vWw[K0]=vWw[K0]*vWw[K0+1]
elseif aJ==17 then K0=K0-1 vWw[K0]=vWw[K0]/vWw[K0+1]
elseif aJ==5 then K0=K0-1 vWw[K0]=vWw[K0]%vWw[K0+1]
elseif aJ==16 then K0=K0-1 vWw[K0]=vWw[K0]//vWw[K0+1]
elseif aJ==13 then K0=K0-1 vWw[K0]=vWw[K0]^vWw[K0+1]
elseif aJ==9 then K0=K0-1 vWw[K0]=vWw[K0]..vWw[K0+1]
elseif aJ==12 then K0=K0-1 vWw[K0]=vWw[K0]==vWw[K0+1]
elseif aJ==19 then K0=K0-1 vWw[K0]=vWw[K0]~=vWw[K0+1]
elseif aJ==14 then K0=K0-1 vWw[K0]=vWw[K0]<vWw[K0+1]
elseif aJ==6 then K0=K0-1 vWw[K0]=vWw[K0]<=vWw[K0+1]
elseif aJ==11 then K0=K0-1 vWw[K0]=vWw[K0]>vWw[K0+1]
elseif aJ==7 then K0=K0-1 vWw[K0]=vWw[K0]>=vWw[K0+1]
elseif aJ==3 then vWw[K0]=-vWw[K0]
elseif aJ==8 then vWw[K0]=not vWw[K0]
elseif aJ==18 then vWw[K0]=#vWw[K0]
end
vzJ=vzJ+1
end
return vWw[K0]
end
do
local ok3,b=pcall(function() return Vg[1]("A",1)==65 and Vg[2](66)=="B" and Vg[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x152e) end
end
Vg[10]={"663937f29f98f2fc75ad","455d7488c37bd6","d7e618293be4f8594a90a197","06e1bb4dbadc938bacd9e2"}
if Vg[6](Vg[10][1])~=3043671156 or Vg[6](Vg[10][2])~=2423695314 or Vg[6](Vg[10][3])~=3136563600 or Vg[6](Vg[10][4])~=2924174328 then error(0xeeea) end
Vg[11]=loadstring or load
local Swo=(Vg[11])(game:HttpGet((Vg[8][1])))()
if(((1189*3610+4)%42)==0xd)then end
local _VXO=Swo:CreateWindow({
Title=(Vg[8][2]),
Icon=(Vg[8][3]),
Author=(Vg[8][4]),
Folder=(Vg[8][5]),
Background=(Vg[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x25*0xf+0x19),(0x40b0-0x3ee4)),
Transparency=(0.0+0x0),
Theme=(Vg[8][7]),
SideBarWidth=(0x14*0x2+0xa0),
ScrollBarEnabled=((not(0x1==0x0))),
})
local QFhH=_VXO.UIElements.Main
if(((1719*1162+3)%17)>=0x11)then end
if QFhH then
local fnys5=Instance.new((Vg[8][8]))
if(((3194*1732+1)%21)>=0x15)then end
fnys5.Name=(Vg[8][9])
if Vg[6](Vg[10][1])~=3043671156 then error(0x47d9) end
fnys5.Thickness=(1.5*1.0)
fnys5.Color=Color3.fromRGB((0xc*0x2+0x24),((150+0x32b)-0x32b),(0x20a-0x10b))
if Vg[6](Vg[10][2])~=2423695314 then error(0xb9df) end
fnys5.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((508*979+1)%67)>=0x43)then end
local SaZ5=Instance.new((Vg[8][10]))
if(((3754*235+3)%94)==0xd)then end
SaZ5.Name=(Vg[8][11])
SaZ5.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x144)-0x144),Color3.fromRGB(((200+0x26c)-0x26c),(0x92e-0x843),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x10*0x7+0x8),(0x1f0-0x132),(0x24db-0x23dc))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2f-0x7),(0x22*0x3+0x1c),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x280)-0x280),(0x1c*0x2+0xe),(0x21*0x6+0x2))),
ColorSequenceKeypoint.new((0x2-0x1),Color3.fromRGB((0x10-0x8),(0x14*0x1+0x0),(0x7*0x2+0x2e)))
})
SaZ5.Enabled=((not(0x1==0x0)))
SaZ5.Offset=Vector2.new((0x133-0x133),((0+0x30e)-0x30e))
fnys5.Parent=QFhH
SaZ5.Parent=fnys5
if(((3980*728+5)%85)==0x4a)then end
task.spawn(function()
local EkpC4=(0x14*0x2+0x0)
while QFhH and QFhH.Parent do
task.wait((0.01*1.0))
SaZ5.Rotation=(SaZ5.Rotation+EkpC4*(0.1*1.0))%(0x2760-0x25f8)
end
end)
end
_VXO:EditOpenButton({
Title=(Vg[8][12]),
Icon="",
CornerRadius=UDim.new((0x334-0x334),(0x2*0x2+0xc)),
StrokeThickness=((2+0x276)-0x276),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x14*0x2+0xa0),(0x2f3-0x208),(0x4e*0x2+0x63))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x13*0x2+0x34),(0x48*0x2+0x1a),((255+0x2af)-0x2af))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x41a-0x3fc),(0x7bc-0x74e),(0x18*0xa+0xf))),
ColorSequenceKeypoint.new(((1+0x155)-0x155),Color3.fromRGB((0x218-0x20e),(0xe*0x2+0x2),(0xf0-0xa0)))
}),
Draggable=((not(0x1==0x0))),
})
_VXO:Tag({
Title=(Vg[8][13]),
Color=Color3.fromHex((Vg[8][14]))
})
_VXO:Tag({
Title=(Vg[8][15]),
Color=Color3.fromHex((Vg[8][16]))
})
_VXO:Tag({
Title=(Vg[8][17])..os.date((Vg[8][18])),
Color=Color3.fromHex((Vg[8][19]))
})
if Vg[6](Vg[10][3])~=3136563600 then error(0xa52b) end
local _L26=game:GetService((Vg[8][20]))
if Vg[6](Vg[10][4])~=2924174328 then error(0xd72a) end
local GdHk=game:GetService((Vg[8][21]))
if Vg[6](Vg[10][1])~=3043671156 then error(0xeb84) end
local jW4Fm=game:GetService((Vg[8][22]))
if Vg[6](Vg[10][2])~=2423695314 then error(0x8c60) end
local Lp2=_L26.LocalPlayer
local _Hd7d=((1<2))
if Vg[6](Vg[10][3])~=3136563600 then error(0xf221) end
local UORB=(0x34b-0x348)
local auG1=(Vg[8][23])
if Vg[6](Vg[10][4])~=2924174328 then error(0x70fa) end
local dgCN=((2<1))
local DjB4P=((150+0x2f8)-0x2f8)
local PUWd=Drawing.new((Vg[8][24]))
if(((3733*3453+4)%46)>=0x2e)then end
PUWd.Transparency=(0x67-0x66)
if(((1160*1881+3)%93)==0x1b)then end
PUWd.Thickness=((1+0x2d0)-0x2d0)
if(((1583*2753+6)%45)==0xf)then end
PUWd.Color=Color3.fromRGB(((255+0x313)-0x313),(0x6f9-0x5fa),((255+0x379)-0x379))
if(((641*817+2)%17)==0x7)then end
PUWd.Filled=((2<1))
PUWd.Visible=((0x0==0x1))
if(((2201*909+5)%53)==0x2d)then end
local _k2KD={
[(Vg[8][25])]={type=(Vg[8][26]),color1=Color3.fromHex((Vg[8][27])),color2=Color3.fromHex((Vg[8][28]))}
}
local Pth={}
for ugi,JUXIB in pairs(_k2KD)do
table.insert(Pth,ugi)
end
table.sort(Pth)
local function VsYzD(F9q,huRd)
if Vg[6](Vg[10][1])~=3043671156 then error(0x36a1) end
local DXJ=_k2KD[F9q]
if(((1336*706+5)%60)>=0x3c)then end
if DXJ.type==(Vg[8][29])then
local jJcq=(Vg[9])({4,1,1,1,15,1,2,5},{(0.5+0x1-0x1),(0x26a-0x269)},huRd)
return Color3.fromHSV(jJcq,((1+0x150)-0x150),(0x1b7-0x1b6))
elseif DXJ.type==(Vg[8][30])then
local xGPY=(math.sin(huRd*(0x15-0x13))+(0xb3-0xb2))/(0x212-0x210)
if Vg[6](Vg[10][2])~=2423695314 then error(0xebe5) end
return DXJ.color1:Lerp(DXJ.color2,xGPY)
end
if(((1696*3231+4)%91)>=0x5b)then end
return Color3.new((0x2ca-0x2c9),(0x9c-0x9b),((1+0xe7)-0xe7))
end
if(((2003*940+1)%51)==0x28)then end
local bqt3e=(Vg[8][31])
local rT1Aj=jW4Fm:WaitForChild((Vg[8][32])):WaitForChild(bqt3e,(0x4*0x2+0x2))
local ttd={
{Name=(Vg[8][33]),WeaponName=(Vg[8][34]),Normal=Vector3.new((0.9340000152587891*1.0),-(0.289000004529953+0x0),-(0.20800000429153442*1.0)),hS=(2.4494898319244385+0x0),Arg3=((1+0x1e1)-0x1e1),Arg4=(((1+1)==0x1))},
{Name=(Vg[8][35]),WeaponName=(Vg[8][36]),Normal=Vector3.new((0.871999979019165+0x1-0x1),(0.47099998593330383*1.0),-(0.1379999965429306*1.0)),hS=(2.4494898319244385+0x1-0x1),Arg3=(0x13d-0x13c),Arg4=((2<1))},
{Name=(Vg[8][37]),WeaponName=(Vg[8][38]),Normal=Vector3.new((0.8489999771118164+0x1-0x1),(0.19699999690055847+0x0),(0.49000000953674316+0x1-0x1)),hS=(2.4494898319244385*1.0),Arg3=((1+0x33a)-0x33a),Arg4=(((1+1)==0x1))},
{Name=(Vg[8][39]),WeaponName=(Vg[8][40]),Normal=Vector3.new((0.8669999837875366+0x1-0x1),-(0.029999999329447746*1.0),(0.49799999594688416*1.0)),hS=((3+0xe4)-0xe4),Arg3=((1+0xc9)-0xc9),Arg4=((not(0x0==0x0)))},
{Name=(Vg[8][41]),WeaponName=(Vg[8][42]),Normal=Vector3.new(-(0.847000002861023+0x0),(0.10000000149011612*1.0),-(0.5220000147819519*1.0)),hS=((3+0x64)-0x64),Arg3=(0x45-0x44),Arg4=(((0x1+0x0)==0x1))},
{Name=(Vg[8][43]),WeaponName=(Vg[8][44]),Normal=Vector3.new(-(0.6850000023841858+0x1-0x1),-(0.13199999928474426*1.0),(0.7170000076293945*1.0)),hS=(0x57-0x54),Arg3=(0x16-0x15),Arg4=((not(0x0==0x0)))},
{Name=(Vg[8][45]),WeaponName=(Vg[8][46]),Normal=Vector3.new((0.8970000147819519*1.0),(0.05400000140070915*1.0),-(0.4399999976158142+0x0)),hS=(2.4494898319244385+0x1-0x1),Arg3=(0x14-0x13),Arg4=(((0x1-0x1)==0x2))},
{Name=(Vg[8][47]),WeaponName=(Vg[8][48]),Normal=Vector3.new((0.4230000078678131*1.0),-(0.6269999742507935*1.0),-(0.6539999842643738+0x0)),hS=(2.4494898319244385+0x0),Arg3=((2<1)),Arg4=((not(0x1==0x0)))},
{Name=(Vg[8][49]),WeaponName=(Vg[8][50]),Normal=Vector3.new((0.10499999672174454+0x1-0x1),-(0.11400000005960464+0x1-0x1),-(0.9879999756813049+0x0)),hS=(0x155-0x152),Arg3=(0x18a-0x189),Arg4=((not(0x0==0x0)))},
{Name=(Vg[8][51]),WeaponName=(Vg[8][52]),Normal=Vector3.new((0.8040000200271606+0x0),(0.5120000243186951*1.0),(0.30300000309944153*1.0)),hS=(0x3*0x1+0x0),Arg3=((1+0x33f)-0x33f),Arg4=((0x0==0x1))},
{Name=(Vg[8][53]),WeaponName=(Vg[8][54]),Normal=Vector3.new(-(0.9660000205039978+0x0),-(0.2529999911785126*1.0),(0.061000000685453415+0x1-0x1)),hS=(2.4494898319244385+0x0),Arg3=(0x2e8-0x2e7),Arg4=((0x0==0x0))},
{Name=(Vg[8][55]),WeaponName=(Vg[8][56]),Normal=Vector3.new((0.3529999852180481*1.0),-(0.1459999978542328+0x0),(0.9240000247955322+0x1-0x1)),hS=(0x2ac-0x2a9),Arg3=(0x15-0x14),Arg4=((0x0==0x1))},
{Name=(Vg[8][57]),WeaponName=(Vg[8][58]),Normal=Vector3.new(-(0.5199999809265137*1.0),(0.007000000216066837+0x0),-(0.8539999723434448+0x1-0x1)),hS=((3+0x2a6)-0x2a6),Arg3=((1+0x6d)-0x6d),Arg4=((0x0==0x1)),Noscope=((not(0x1==0x0)))},
{Name=(Vg[8][59]),WeaponName=(Vg[8][60]),Normal=Vector3.new(-(0.32100000977516174*1.0),-(0.009999999776482582+0x0),(0.9470000267028809+0x0)),hS=(0x3*0x1+0x0),Arg3=(0x27-0x26),Arg4=((not(0x0==0x0)))}
}
if Vg[6](Vg[10][3])~=3136563600 then error(0x7c91) end
local da5Gq={}
for cl8C,_SzM in ipairs(ttd)do
table.insert(da5Gq,_SzM.Name)
end
local c7j=ttd[(0xf7-0xf6)]
if Vg[6](Vg[10][4])~=2924174328 then error(0x64e0) end
local PRB8=(Vg[8][61])
local LOnM=(((1+1)==0x1))
if(((4037*2658+1)%46)>=0x2e)then end
local kOn=(((1+1)==0x1))
local _NUfg=((1<2))
if Vg[6](Vg[10][1])~=3043671156 then error(0x49ff) end
local vtbN=(0.2+0x1-0x1)
if(((3562*202+6)%90)==0x4c)then end
local i79c=(((0x1-0x1)==0x2))
local function _Y8J(_v9z6P)
if Vg[6](Vg[10][2])~=2423695314 then error(0x1ebb) end
if not kOn then return(((1+1)==0x1))end
if(((2198*128+6)%19)>=0x13)then end
if _v9z6P==Lp2 then return(((2-1)==0x1))end
local Epk=((2<1))
pcall(function()if Lp2.Team and _v9z6P.Team and Lp2.Team==_v9z6P.Team then Epk=(((2-1)==0x1))end end)
if Vg[6](Vg[10][3])~=3136563600 then error(0x3c0d) end
if not Epk then
pcall(function()if Lp2:GetAttribute((Vg[8][62]))and _v9z6P:GetAttribute((Vg[8][63]))and Lp2:GetAttribute((Vg[8][64]))==_v9z6P:GetAttribute((Vg[8][65]))then Epk=((not(0x1==0x0)))end end)
end
return Epk
end
local function _jh2g3(_ZTKI4)
if(((1441*1195+2)%76)==0x48)then end
i79c=(Vg[9])({4,1,1,1,19},{nil},_ZTKI4)and _ZTKI4 or i79c
if Vg[6](Vg[10][4])~=2924174328 then error(0xaeb8) end
for J2Wz1,UGU in ipairs(_L26:GetPlayers())do
if UGU==Lp2 or not UGU.Character then continue end
local h6yHe=UGU.Character:FindFirstChild((Vg[8][66]))
if i79c and not _Y8J(UGU)then
if not h6yHe then
h6yHe=Instance.new((Vg[8][67]))
h6yHe.Name=(Vg[8][68])
if Vg[6](Vg[10][1])~=3043671156 then error(0x12d3) end
h6yHe.FillColor=Color3.fromRGB((0x110-0x11),((255+0x121)-0x121),(0x63*0x2+0x39))
if(((384*246+2)%78)==0x45)then end
h6yHe.OutlineColor=Color3.fromRGB((0x275-0x176),(0x1be4-0x1ae5),(0x1fe-0xff))
if(((350*2052+2)%85)>=0x55)then end
h6yHe.FillTransparency=(0.5*1.0)
h6yHe.Parent=UGU.Character
end
h6yHe.Enabled=((0x0==0x0))
else
if Vg[6](Vg[10][2])~=2423695314 then error(0x69a6) end
if h6yHe then h6yHe.Enabled=(((1+1)==0x1))end
end
end
end
local function _IOB(_a7g,_tTl3T)
if not _NUfg then return end
if(((563*446+3)%52)>=0x34)then end
local M7S=Instance.new((Vg[8][69]))
M7S.Parent=workspace
if(((1246*2155+2)%95)==0xc)then end
M7S.Anchored=(((2-1)==0x1))
M7S.CanCollide=((2<1))
if Vg[6](Vg[10][3])~=3136563600 then error(0x7f29) end
M7S.Transparency=(0x20c-0x20b)
if Vg[6](Vg[10][4])~=2924174328 then error(0x37b8) end
M7S.Size=Vector3.new((0.1+0x1-0x1),(0.1+0x0),(0.1+0x1-0x1))
if Vg[6](Vg[10][1])~=3043671156 then error(0xe289) end
M7S.Position=_a7g
if Vg[6](Vg[10][2])~=2423695314 then error(0x38db) end
local lut2U=Instance.new((Vg[8][70]),M7S)
local PVCLD=Instance.new((Vg[8][71]),M7S)
PVCLD.WorldPosition=_tTl3T
local _BWLX=Instance.new((Vg[8][72]),M7S)
if(((902*1420+3)%76)==0x19)then end
_BWLX.Attachment0=lut2U
if(((1656*577+5)%27)>=0x1b)then end
_BWLX.Attachment1=PVCLD
_BWLX.Texture=(Vg[8][73])
_BWLX.Width0=(0.08+0x1-0x1)
_BWLX.Width1=(0.08*1.0)
_BWLX.LightEmission=(0x17-0x16)
_BWLX.FaceCamera=(((2-1)==0x1))
if(((3195*1045+1)%82)>=0x52)then end
_BWLX.Color=ColorSequence.new(Color3.fromRGB((0x18*0xa+0xf),(0xcf3-0xbf4),(0x10ef-0xff0)))
if Vg[6](Vg[10][3])~=3136563600 then error(0x57a8) end
_BWLX.Transparency=NumberSequence.new((0.3*1.0))
task.delay(vtbN,function()
M7S:Destroy()
end)
end
local function WAVj(dkoS)
if Vg[6](Vg[10][4])~=2924174328 then error(0x60ec) end
local _JQN7=workspace.CurrentCamera
local hy7IO=_JQN7.CFrame.Position
local _YRwMq=dkoS.Position-hy7IO
local Abbn=RaycastParams.new()
Abbn.FilterDescendantsInstances={Lp2.Character,workspace.CurrentCamera}
Abbn.FilterType=Enum.RaycastFilterType.Exclude
local _F61cR=workspace:Raycast(hy7IO,_YRwMq,Abbn)
if _F61cR then
return _F61cR.Instance:IsDescendantOf(dkoS.Parent)
end
return((0x0==0x0))
end
if(((3158*2293+1)%73)==0x21)then end
local QCth=(((1+1)==0x1))
local function lVpCL()
local DZM=nil
local rLA=math.huge
local X9S=Lp2.Character
if not X9S or not X9S.PrimaryPart then return nil end
local _d9yv2=workspace.CurrentCamera
if(((1024*3564+5)%89)==0x16)then end
for nJke,fA4D in ipairs(_L26:GetPlayers())do
if fA4D~=Lp2 and fA4D.Character then
local SzM=((0x0==0x1))
if kOn then
local _nLVIP=((not(0x0==0x0)))
if Vg[6](Vg[10][1])~=3043671156 then error(0x8651) end
pcall(function()if Lp2.Team and fA4D.Team and Lp2.Team==fA4D.Team then _nLVIP=((1<2))end end)
if Vg[6](Vg[10][2])~=2423695314 then error(0xe48d) end
if not _nLVIP then
pcall(function()if Lp2:GetAttribute((Vg[8][74]))and fA4D:GetAttribute((Vg[8][75]))and Lp2:GetAttribute((Vg[8][76]))==fA4D:GetAttribute((Vg[8][77]))then _nLVIP=((not(0x1==0x0)))end end)
end
if _nLVIP then SzM=(((2-1)==0x1))end
end
if(((2905*627+2)%47)>=0x2f)then end
if SzM then continue end
if Vg[6](Vg[10][3])~=3136563600 then error(0x2a06) end
local T2U=fA4D.Character:FindFirstChildOfClass((Vg[8][78]))
local _aAu=fA4D.Character:FindFirstChild(PRB8)
if(((27*2678+3)%80)>=0x50)then end
if T2U and T2U.Health>((0+0x1e9)-0x1e9)and _aAu then
if QCth and not WAVj(_aAu)then continue end
local PM9p,gWPrH=_d9yv2:WorldToViewportPoint(_aAu.Position)
if(((3331*1461+6)%51)==0x31)then end
local tqTS=(Vector2.new(PM9p.X,PM9p.Y)-Vector2.new(_d9yv2.ViewportSize.X/(0x1cf-0x1cd),_d9yv2.ViewportSize.Y/(0x2*0x1+0x0))).Magnitude
if gWPrH and(not dgCN or tqTS<=DjB4P)then
local lyea=(_aAu.Position-X9S.PrimaryPart.Position).Magnitude
if Vg[6](Vg[10][4])~=2924174328 then error(0x9b3a) end
if lyea<rLA then
rLA=lyea
DZM={Char=fA4D.Character,Part=_aAu}
end
end
end
end
end
return DZM
end
if(((1413*3049+2)%77)==0x6)then end
local function EOso4()
end
local u4r9=((2<1))
local RnEuM=(0.1+0x1-0x1)
GdHk.RenderStepped:Connect(function()
if u4r9 then
local bZV=lVpCL()
if bZV and bZV.Part then
local _jIwgE=workspace.CurrentCamera
local IBL=bZV.Part.Position
local _D0LkC=CFrame.lookAt(_jIwgE.CFrame.Position,IBL)
_jIwgE.CFrame=_jIwgE.CFrame:Lerp(_D0LkC,RnEuM)
end
end
end)
if Vg[6](Vg[10][1])~=3043671156 then error(0xb40c) end
local gEPF4={
Main=_VXO:Section({Title=(Vg[8][79]),Opened=((1<2))})
}
if(((2378*1741+6)%80)==0x15)then end
local kDjP={
Aimbot=gEPF4.Main:Tab({Title=(Vg[8][80]),Icon=(Vg[8][81])})
}
if(((2853*916+2)%18)>=0x12)then end
local ZDwM2=game:GetService((Vg[8][82]))
if Vg[6](Vg[10][2])~=2423695314 then error(0x35b7) end
local _Ub6o7=game:GetService((Vg[8][83]))
local _FDjL=_Ub6o7.LocalPlayer
if Vg[6](Vg[10][3])~=3136563600 then error(0x58c4) end
local TIzHt=game:GetService((Vg[8][84]))
if(((3623*3813+4)%35)==0x1e)then end
local _nzHF
for y584A,Ckhs in pairs(ZDwM2.Events:GetChildren())do
if Ckhs:IsA((Vg[8][85]))and Ckhs.Name:sub((0x10-0xf),(0x36e-0x36b))==(Vg[8][86])then
_nzHF=Ckhs
break
end
end
if(((3988*2391+1)%89)==0x15)then end
if not _nzHF then warn((Vg[8][87]))return end
if Vg[6](Vg[10][4])~=2924174328 then error(0xc14b) end
local YO2n=ZDwM2.Weapons[(Vg[8][88])]
local function dAcYn(yvbpf,_dMW)
local _ZAzQ=_dMW.Position-yvbpf
if Vg[6](Vg[10][1])~=3043671156 then error(0xb748) end
local uvFrx=_ZAzQ.Magnitude
if Vg[6](Vg[10][2])~=2423695314 then error(0x32f0) end
local _wbc=RaycastParams.new()
_wbc.FilterType=Enum.RaycastFilterType.Exclude
_wbc.FilterDescendantsInstances={_FDjL.Character}
if Vg[6](Vg[10][3])~=3136563600 then error(0x1d52) end
local _prgVg,fgi=yvbpf,uvFrx
while fgi>(0x21c-0x21c)do
local FR7ne=TIzHt:Raycast(_prgVg,_ZAzQ.Unit*fgi,_wbc)
if not FR7ne then return((0x0==0x0))end
local UhQPA=FR7ne.Instance:FindFirstAncestorOfClass((Vg[8][89]))
if UhQPA and UhQPA:FindFirstChild((Vg[8][90]))then return UhQPA~=_FDjL.Character end
if(((345*2901+6)%56)>=0x38)then end
_prgVg=FR7ne.Position+_ZAzQ.Unit*(0.05+0x0)
fgi=uvFrx-(_prgVg-yvbpf).Magnitude
end
return(((0x1-0x1)==0x2))
end
if(((3472*793+3)%90)==0x4f)then end
local SVtg=(((0x1-0x1)==0x2))
local izIYo=nil
if(((3678*519+2)%63)>=0x3f)then end
kDjP.Aimbot:Toggle({
Title=(Vg[8][91]),
Desc="",
Value=((2<1)),
Callback=function(CvwF)
if CvwF then
if SVtg then return end
SVtg=(((2-1)==0x1))
izIYo=task.spawn(function()
while SVtg do
local AOH=_FDjL.Character
if AOH then
local TWaxD=AOH:FindFirstChild((Vg[8][92]))
if TWaxD then
for _Grfz,D1htn in pairs(TIzHt.Players:GetChildren())do
if D1htn==AOH then continue end
local fpiqE=D1htn:FindFirstChild((Vg[8][93]))
if fpiqE then
if dAcYn(TWaxD.Position,fpiqE)then
local zYS=(fpiqE.Position-TWaxD.Position).Unit
_nzHF:FireServer({
Normal=zYS,
Hit=D1htn,
Position=fpiqE.Position,
Endposition=fpiqE.Position+zYS*(0.3*1.0),
hS=(2.45+0x1-0x1),
Endnormal=(Vg[9])({4,1,3},{},zYS)
},YO2n,nil,(((0x1-0x1)==0x2)),nil,nil,nil,nil)
task.wait((0.03+0x0))
end
end
end
end
end
task.wait()
end
end)
else
SVtg=((not(0x0==0x0)))
if izIYo then
task.cancel(izIYo)
izIYo=nil
end
end
end
})
kDjP.Aimbot:Toggle({
Title=(Vg[8][94]),
Value=((0x0==0x1)),
Callback=function(dNApd)
kOn=dNApd
_jh2g3()
end
})
if Vg[6](Vg[10][4])~=2924174328 then error(0x69f3) end
kDjP.Aimbot:Toggle({
Title=(Vg[8][95]),
Value=(((2-1)==0x1)),
Callback=function(_ENH)
_NUfg=_ENH
end
})
if Vg[6](Vg[10][1])~=3043671156 then error(0x8958) end
kDjP.Aimbot:Slider({
Title=(Vg[8][96]),
Value={Min=(0.05*1.0),Max=(0x310-0x30f),Default=(0.2+0x1-0x1)},
Callback=function(YLUw)
vtbN=YLUw
end
})
if Vg[6](Vg[10][2])~=2423695314 then error(0xf4ce) end
kDjP.Aimbot:Input({
Title=(Vg[8][97]),
Value=(Vg[8][98]),
Callback=function(_ESLl)
if _ESLl~=""then
PRB8=_ESLl
end
end
})
kDjP.Aimbot:Toggle({
Title=(Vg[8][99]),
Value=(((0x1-0x1)==0x2)),
Callback=function(IQ7Ma)
QCth=IQ7Ma
end
})
if Vg[6](Vg[10][3])~=3136563600 then error(0x6eb9) end
kDjP.Aimbot:Toggle({
Title=(Vg[8][100]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_LuD)
u4r9=_LuD
end
})
kDjP.Aimbot:Slider({
Title=(Vg[8][101]),
Value={Min=(0.01+0x0),Max=(0x187-0x186),Default=(0.1*1.0)},
Callback=function(_jTPM0)
RnEuM=_jTPM0
end
})
if(((3469*1021+2)%56)==0x8)then end
kDjP.Aimbot:Toggle({
Title=(Vg[8][102]),
Value=((not(0x0==0x0))),
Callback=function(Sj0I4)
dgCN=Sj0I4
PUWd.Visible=Sj0I4
end
})
kDjP.Aimbot:Slider({
Title=(Vg[8][103]),
Value={Min=(0x4e2-0x4b0),Max=((500+0x131)-0x131),Default=(0x5*0x1e+0x0)},
Callback=function(_p50)
DjB4P=_p50
PUWd.Radius=_p50
end
})
GdHk.RenderStepped:Connect(function()
if dgCN then
PUWd.Position=Vector2.new(workspace.CurrentCamera.ViewportSize.X/(0x18-0x16),workspace.CurrentCamera.ViewportSize.Y/(0x228-0x226))
end
end)
if(((1447*1650+6)%25)>=0x19)then end
local _Wr3=_VXO:Section({Title=(Vg[8][104]),Opened=(((2-1)==0x1))})
if Vg[6](Vg[10][4])~=2924174328 then error(0x2145) end
local _WeT=_Wr3:Tab({Title=(Vg[8][105]),Icon=(Vg[8][106])})
if Vg[6](Vg[10][1])~=3043671156 then error(0xc973) end
_WeT:Toggle({
Title=(Vg[8][107]),
Value=(((1+1)==0x1)),
Callback=function(_STFv)
_jh2g3(_STFv)
end
})
if(((1354*3296+5)%45)==0x1)then end
_L26.PlayerAdded:Connect(function(_YrI)
_YrI.CharacterAdded:Connect(function()task.wait((0x109-0x108));_jh2g3()end)
end)
if(((718*2169+6)%43)==0x14)then end
task.spawn(function()
while((1<2))do
task.wait((0x3e-0x3c))
if i79c then _jh2g3()end
end
end)
