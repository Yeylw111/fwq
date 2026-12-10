--[[ This file is protected by ylw ]]
local OwO={}
OwO[1],OwO[2],OwO[3]=string.byte,string.char,table.concat
OwO[4]=(function()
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
OwO[6]=function(s)
local h=0
for i=1,#s do h=(h*131+OwO[1](s,i))%0x100000000 end
return h%0x100000000
end
OwO[5]={}
do local t="qDsAceRGYVzbtWfX" for i=1,#t do OwO[5][OwO[1](t,i)]=i-1 end end
OwO[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=OwO[2](OwO[4](OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=OwO[2]((OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=OwO[4](OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)],(k*j)%256) o[j]=OwO[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=OwO[2]((OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=OwO[2](OwO[4](OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=OwO[5][OwO[1](s,i*2-1)]*16+OwO[5][OwO[1](s,i*2)] o[j]=OwO[2]((255-((e-(k+j*9)%256))%256)) end
end
return OwO[3](o)
end
OwO[9]=function(YQc,_Cz,...)
local dA={}
local Jt=0
local _Z1W={...}
local rsA=1
while rsA<=#YQc do
local q2=YQc[rsA]
if q2==6 then rsA=rsA+1 Jt=Jt+1 dA[Jt]=_Cz[YQc[rsA]]
elseif q2==16 then rsA=rsA+1 Jt=Jt+1 dA[Jt]=_Z1W[YQc[rsA]]
elseif q2==19 then Jt=Jt-1 dA[Jt]=dA[Jt]+dA[Jt+1]
elseif q2==11 then Jt=Jt-1 dA[Jt]=dA[Jt]-dA[Jt+1]
elseif q2==13 then Jt=Jt-1 dA[Jt]=dA[Jt]*dA[Jt+1]
elseif q2==2 then Jt=Jt-1 dA[Jt]=dA[Jt]/dA[Jt+1]
elseif q2==7 then Jt=Jt-1 dA[Jt]=dA[Jt]%dA[Jt+1]
elseif q2==8 then Jt=Jt-1 dA[Jt]=dA[Jt]//dA[Jt+1]
elseif q2==15 then Jt=Jt-1 dA[Jt]=dA[Jt]^dA[Jt+1]
elseif q2==1 then Jt=Jt-1 dA[Jt]=dA[Jt]..dA[Jt+1]
elseif q2==14 then Jt=Jt-1 dA[Jt]=dA[Jt]==dA[Jt+1]
elseif q2==18 then Jt=Jt-1 dA[Jt]=dA[Jt]~=dA[Jt+1]
elseif q2==9 then Jt=Jt-1 dA[Jt]=dA[Jt]<dA[Jt+1]
elseif q2==17 then Jt=Jt-1 dA[Jt]=dA[Jt]<=dA[Jt+1]
elseif q2==5 then Jt=Jt-1 dA[Jt]=dA[Jt]>dA[Jt+1]
elseif q2==12 then Jt=Jt-1 dA[Jt]=dA[Jt]>=dA[Jt+1]
elseif q2==3 then dA[Jt]=-dA[Jt]
elseif q2==4 then dA[Jt]=not dA[Jt]
elseif q2==10 then dA[Jt]=#dA[Jt]
end
rsA=rsA+1
end
return dA[Jt]
end
do
local ok3,b=pcall(function() return OwO[1]("A",1)==65 and OwO[2](66)=="B" and OwO[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x43f5) end
end
OwO[10]={"8c36e3203e8d","92a8d0647422195c77cdae49d2b","8b5aa9fb3289761cf0","64e9234fd385539283e153"}
if OwO[6](OwO[10][1])~=2307926948 or OwO[6](OwO[10][2])~=4189519857 or OwO[6](OwO[10][3])~=1397065489 or OwO[6](OwO[10][4])~=1392458129 then error(0x57b0) end
OwO[11]=loadstring or load
local VPju=(OwO[11])(game:HttpGet(((OwO[7]("RDRseGcqcfGqGYcbqADXXtbRtsWbtbzcztYcYRGARYRYcc",(0xfc),1)) .. (OwO[7]("RRGYeGeeeAAfGVqGDfDAzctDtqtbWAbbfYWGtssXsqAeee",(0xfc),1)) .. (OwO[7]("RtGqeqDXeesXARqqqseDfRXVttWtVqzDbYYXVWsfGVRseA",(0xfc),1)))))()
if OwO[6](OwO[10][1])~=2307926948 then error(0x6175) end
local meC=VPju:CreateWindow({
Title=((OwO[7]("AYAbRbDtDqqbDb",(0x5f),6))),
Icon=((OwO[7]("qtXeXRWs",(0x6c),1))),
Author=((OwO[7]("eXAAGGDWDWqV",(0x30),1))),
Folder=((OwO[7]("XGqbqzqsbGfbXs",(0x50),4))),
Background=((OwO[7]("cscVccAbAVXbfbfRDVDRDtqbDAXbtsXsXV",(0x21),4)) .. (OwO[7]("cGqcsVAqAXsWAAfYfAWfWGqWqGXzqAbfXt",(0x21),4)) .. (OwO[7]("AbctXXAWsbsGsXfRDzDsqVqGDDtYqDXqXA",(0x21),4)) .. (OwO[7]("cYqcAVAYsGsYsDDRDRDtDXDDqzqYXeXAfV",(0x21),4)) .. (OwO[7]("qbqtqVqDXRXRXefXfRfsWbWeWGtGqcXWXD",(0x21),4))),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x9*0x40+0x4),(0x2f*0x2+0x16e)),
Transparency=(0.0+0x0),
Theme=((OwO[7]("tetezWYV",(0x3e),2))),
SideBarWidth=(0xb*0x2+0xb2),
ScrollBarEnabled=((1<2)),
})
if(((1475*2529+4)%64)==0x25)then end
local b8A=meC.UIElements.Main
if(((3643*3225+5)%33)==0x17)then end
if b8A then
local OU49U=Instance.new(((OwO[7]("ftXeftbRbGzGzqzb",(0xdb),5))))
if(((1716*211+1)%19)==0x3)then end
OU49U.Name=((OwO[7]("zsGcRRGVRbtXVftDzsDR",(0x32),3)))
if(((1959*3913+3)%33)>=0x21)then end
OU49U.Thickness=(1.5+0x0)
OU49U.Color=Color3.fromRGB((0x78-0x3c),(0x17*0x6+0xc),(0x67*0x2+0x31))
if OwO[6](OwO[10][2])~=4189519857 then error(0xeff6) end
OU49U.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((1179*2875+4)%23)==0x0)then end
local _IBwax=Instance.new(((OwO[7]("eGcRebebeGsGAVAYqcqA",(0xf5),1))))
_IBwax.Name=((OwO[7]("zAAGfYAWWfVAeesbDzRffqAG",(0x13),3)))
if OwO[6](OwO[10][3])~=1397065489 then error(0x175a) end
_IBwax.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x6-0x6),Color3.fromRGB(((200+0x188)-0x188),((235+0x271)-0x271),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x16*0x5+0xa),(0x51*0x2+0x1c),(0x22*0x2+0xbb))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x1d2-0x1aa),(0x40*0x2+0x2),(0x291-0x192))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x45-0x31),(0x10*0x2+0x26),(0x1ce8-0x1c20))),
ColorSequenceKeypoint.new((0xf-0xe),Color3.fromRGB(((8+0x5c)-0x5c),((20+0x10c)-0x10c),((60+0x301)-0x301)))
})
_IBwax.Enabled=((not(0x1==0x0)))
if OwO[6](OwO[10][4])~=1392458129 then error(0xef4e) end
_IBwax.Offset=Vector2.new((0x176-0x176),((0+0x176)-0x176))
OU49U.Parent=b8A
_IBwax.Parent=OU49U
task.spawn(function()
local _DGm=(0x1e0-0x1b8)
while b8A and b8A.Parent do
task.wait((0.01+0x0))
_IBwax.Rotation=(_IBwax.Rotation+_DGm*(0.1+0x1-0x1))%((360+0x1dd)-0x1dd)
end
end)
end
meC:EditOpenButton({
Title=((OwO[7]("tttXXXbqzcVXzX",(0xf3),6))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0xd*0x1+0x3)),
StrokeThickness=(0x4c-0x4a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x83-0x83),Color3.fromRGB((0xed8-0xe10),(0x17de-0x16f3),(0x5fa-0x4fb))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x10e-0xb4),(0xf2-0x48),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xb4-0x96),(0x3dc-0x36e),((255+0x37d)-0x37d))),
ColorSequenceKeypoint.new((0x1ca-0x1c9),Color3.fromRGB((0x3*0x3+0x1),(0xdd-0xbf),(0x320-0x2d0)))
}),
Draggable=(((2-1)==0x1)),
})
meC:Tag({
Title=((OwO[7]("RzzzbteD",(0x2f),6)) .. (OwO[7]("zfRcVfYG",(0x2f),6)) .. (OwO[7]("VtVbebVq",(0x2f),6)) .. (OwO[7]("RbVDYYeD",(0x2f),6)) .. (OwO[7]("VGzV",(0x2f),6))),
Color=Color3.fromHex(((OwO[7]("fAfWWeWXtGWDzG",(0x7d),2))))
})
meC:Tag({
Title=((OwO[7]("bDRtRsRsqGGsAAAbAsDt",(0xe6),1))),
Color=Color3.fromHex(((OwO[7]("fqVRVbztbDAcsD",(0xb6),1))))
})
meC:Tag({
Title=((OwO[7]("WtYDztzGtttezWWVfGbWtqffRGcq",(0x9b),5)))..os.date(((OwO[7]("bfcbfYYWsfcXsbYW",(0xdf),3)))),
Color=Color3.fromHex(((OwO[7]("VcVqYVYqRWRGcb",(0x21),2))))
})
if setfpscap then
setfpscap((0x30*0x2+0x4))
else
end
if(((352*1000+5)%30)>=0x1e)then end
local _UWQCJ={
MainDivider=meC:Divider(),
MainTab=meC:Tab({
Title=((OwO[7]("DqGqctDVbbzAfDYRYXXRYXzt",(0x79),5))),
}),
OthersTab=meC:Tab({
Title=((OwO[7]("RDXtsYeDsAXV",(0x7f),4))),
}),
ItemsTab=meC:Tab({
Title=((OwO[7]("bAeqRbzscbAc",(0x2f),4))),
}),
SettingsTab=meC:Tab({
Title=((OwO[7]("DVezcVDWcqzf",(0x77),5))),
}),
PlayerDivider=meC:Divider(),
LocalPlayerTab=meC:Tab({
Title=((OwO[7]("zezcRcVGzVcG",(0x26),6))),
}),
StatsTab=meC:Tab({
Title=((OwO[7]("RRAXDYRssAAD",(0x3f),5))),
}),
SeaDivider=meC:Divider(),
SeaEventTab=meC:Tab({
Title=((OwO[7]("RAqVDsbfDbDcztseDRGVXGAY",(0x56),3))),
}),
SeaStackTab=meC:Tab({
Title=((OwO[7]("eecqRWDtsteYXRDWcsqfqesX",(0x42),2))),
}),
SeaSettingsTab=meC:Tab({
Title=((OwO[7]("YfGRcARARzsGcXcYqfAcezXc",(0xd1),6))),
}),
AutoDivider=meC:Divider(),
DragonDojoTab=meC:Tab({
Title=((OwO[7]("teVteqVWzRAeGtcfDz",(0xfb),6))),
}),
RaceTab=meC:Tab({
Title=((OwO[7]("VRWDfAfcstttWXDY",(0x2a),2))),
}),
CombatDivider=meC:Divider(),
CombatTab=meC:Tab({
Title=((OwO[7]("DXbttGDqbbbG",(0xc2),4))),
}),
RaidTab=meC:Tab({
Title=((OwO[7]("XVscbWftffVX",(0x7f),6))),
}),
EspTab=meC:Tab({
Title=((OwO[7]("GYtsffXqbYtR",(0x58),3))),
}),
TeleportTab=meC:Tab({
Title=((OwO[7]("DXDGzefetqYX",(0x6b),6))),
}),
ShopTab=meC:Tab({
Title=((OwO[7]("qGWbzGXWfeYt",(0x69),6))),
}),
FruitTab=meC:Tab({
Title=((OwO[7]("eAsRsGebRXez",(0xd9),5))),
}),
MiscDivider=meC:Divider(),
MiscTab=meC:Tab({
Title=((OwO[7]("AVfbtbsWfqXA",(0xa8),4))),
}),
ServerTab=meC:Tab({
Title=((OwO[7]("XbbtzftAzAYWtzzbVW",(0xd),5))),
})
};
SettingsTab:Keybind({
Title=((OwO[7]("GWsecDRXqR",(0x65),4)) .. (OwO[7]("sGGRcYqGRG",(0x65),4)) .. (OwO[7]("DbccGAADDV",(0x65),4)) .. (OwO[7]("GbsqsX",(0x65),4))),
Desc=((OwO[7]("zGeRDReRDeAGcRRRXRVe",(0xb0),3))),
Value=((OwO[7]("ffqqXVXeXtWRfRfsWzfA",(0x5f),4))),
Callback=function(_S6NB)
meC:Toggle()
end,
})
meC:SelectTab((0x325-0x324));
if OwO[6](OwO[10][1])~=2307926948 then error(0xd6ef) end
_G.Settings={
Main={
[((OwO[7]("XAfVWXfeWYWWqbzfbRzbVbVVzs",(0xed),6)))]=((OwO[7]("bqYVcWGGVRAs",(0x10),6))),
[((OwO[7]("XscGtzWtVRtRzbDffq",(0x84),3)) .. (OwO[7]("RRRzVfWAcReYqzcs",(0x84),3)))]=((OwO[7]("XDVcbYtcVYVWttzRYf",(0x8a),5))),
[((OwO[7]("fVDXsGcfsDfzeseVDA",(0x7),3)))]=((not(0x0==0x0))),
[((OwO[7]("RzRYeqsfqDcfcRsWqbWfsRscDffA",(0x9b),2)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("XzzezszzYfYzGtAsescVcWsfAtqc",(0xaa),1)))]=((OwO[7]("cGsVGWctceRGsDqAec",(0x67),2))),
[((OwO[7]("YRbXbVbXXAVq",(0xe2),5)) .. (OwO[7]("zRbYzqXqVezc",(0xe2),5)) .. (OwO[7]("bszAbVXqVfbG",(0xe2),5)) .. (OwO[7]("bcbfzYzszz",(0xe2),5)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("zsfzfYfszG",(0x5f),2)) .. (OwO[7]("zsfYfRtfzt",(0x5f),2)) .. (OwO[7]("tXVbfsfszW",(0x5f),2)) .. (OwO[7]("XcfqfYfqtG",(0x5f),2)) .. (OwO[7]("WX",(0x5f),2)))]=((0x0==0x1)),
[((OwO[7]("XffAzXftfRffWRWDWDtAzz",(0x50),2)) .. (OwO[7]("qDqYXfXXWcVzftWftzWstz",(0x50),2)))]=nil,
[((OwO[7]("cDfVWbWDXt",(0x35),6)) .. (OwO[7]("cDfbWWfeXG",(0x35),6)) .. (OwO[7]("XWfRfqtXfz",(0x35),6)) .. (OwO[7]("fWfeffXVDW",(0x35),6)) .. (OwO[7]("WRWcWY",(0x35),6)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("RGcRAcssGzAcqDftfAXctR",(0x19),1)) .. (OwO[7]("qRRGAVAXAbqVqqzDtDXWYY",(0x19),1)) .. (OwO[7]("GsebseRWqVqtDWfcXW",(0x19),1)))]=(((1+1)==0x1)),
[((OwO[7]("WYfVfbtWYefAtstsWWVc",(0xcb),5)) .. (OwO[7]("tWfefWtAtbWtYbfDWGVc",(0xcb),5)) .. (OwO[7]("tWXcXzYsXRtAtstbts",(0xcb),5)))]=(((1+1)==0x1)),
[((OwO[7]("XResfttfsRzstXszfRYsYfeV",(0x6c),3)))]=nil,
[((OwO[7]("fttetGWVVVXzWfbqzYfYYRzDbX",(0xd5),5)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("XstbWGzWbRVRYzVYsVecctcAcf",(0x94),1)))]=nil,
[((OwO[7]("tGtqbeYDeYVfVtYcRsAeGWGbGeAz",(0xf2),2)))]=((0x0==0x1)),
[((OwO[7]("sRDXDVDXeAAqDYqfDs",(0xb2),5)) .. (OwO[7]("cGsbqDDteAAcDRqXqt",(0xb2),5)))]=((0x0==0x1))
},
Event={},
Farm={
[((OwO[7]("bsYRtftttRYb",(0x43),2)) .. (OwO[7]("beYRtcttbzbR",(0x43),2)) .. (OwO[7]("WYtcttbXbX",(0x43),2)))]=((not(0x0==0x0))),
[((OwO[7]("zRWetXteGDVD",(0x96),4)) .. (OwO[7]("WDtVtXbbGDVc",(0x96),4)) .. (OwO[7]("WztftXbbtARt",(0x96),4)) .. (OwO[7]("zWtXtb",(0x96),4)))]=((0x0==0x1)),
[((OwO[7]("YfYeYXYAYzVYYz",(0xed),5)) .. (OwO[7]("bVtqzDYVYGYVtX",(0xed),5)) .. (OwO[7]("VbYDVDYbtVzDYz",(0xed),5)) .. (OwO[7]("zVYYYtYs",(0xed),5)))]=((OwO[7]("bYtRRsYAGzcYGfYtsb",(0x9),6))),
[((OwO[7]("fRzfDRetDsGfRGtfDcqzeRGXYGGt",(0x68),3)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("AAWbtWtAff",(0x27),6)) .. (OwO[7]("fcfRWAWGWW",(0x27),6)) .. (OwO[7]("fDWeffDYts",(0x27),6)) .. (OwO[7]("ffWGWYtRbX",(0x27),6)))]=((not(0x0==0x0))),
[((OwO[7]("GXVbtGGeWzzRtDeX",(0x4b),3)) .. (OwO[7]("DfVbWcessfbGWDeW",(0x4b),3)))]=((0x0==0x1)),
[((OwO[7]("YtzezGbVXVVzbf",(0xe5),5)) .. (OwO[7]("bXbWXAVebDbVzt",(0xe5),5)) .. (OwO[7]("bVXqYGzDbtbVbD",(0xe5),5)))]=((0x0==0x1)),
[((OwO[7]("btWYXsVtYfVRzYteRWeXeeYq",(0xb9),6)) .. (OwO[7]("zGzczYYtYcYqVtbteXeGet",(0xb9),6)))]=((0x0==0x1)),
[((OwO[7]("RscecVseGGsGDVDbXYftYeXzWqbt",(0x16),1)))]=((2<1)),
[((OwO[7]("YRzDVeYDWbcfGceqcsDtqz",(0xba),1)) .. (OwO[7]("zXbDVsVzWbceGteqcfebst",(0xba),1)))]=((2<1)),
[((OwO[7]("sGscsAqbsWcWXcftWfXRsqtYbzbqWb",(0x14),6)))]=((not(0x0==0x0))),
[((OwO[7]("btbzzsYqeAVbVVVAeY",(0x10),2)) .. (OwO[7]("bYbzbRzeVczqYRRVAG",(0x10),2)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("VtVXYARbAD",(0xd0),1)) .. (OwO[7]("YfVzVRGAGX",(0xd0),1)) .. (OwO[7]("XWzVVRRXGc",(0xd0),1)) .. (OwO[7]("XWbzYeRWGX",(0xd0),1)) .. (OwO[7]("bfYX",(0xd0),1)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("AAeeXWfXfeDq",(0x49),6)) .. (OwO[7]("DWAsctXGfffY",(0x49),6)) .. (OwO[7]("DeqADtcAXefR",(0x49),6)) .. (OwO[7]("XfXGfA",(0x49),6)))]=((0x0==0x1)),
[((OwO[7]("AeGzGARVccDsezeYesDG",(0xcf),2)) .. (OwO[7]("GtGtGqcbDVezeseVctDz",(0xcf),2)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("stsGsGDVqq",(0xa6),2)) .. (OwO[7]("DRfsDXDVsD",(0xa6),2)) .. (OwO[7]("AsAcsqsYqf",(0xa6),2)) .. (OwO[7]("sqqf",(0xa6),2)))]=nil,
[((OwO[7]("YzzWVDVW",(0xbe),1)) .. (OwO[7]("fbVfYcYq",(0xbe),1)) .. (OwO[7]("zRXYzYVA",(0xbe),1)) .. (OwO[7]("bXbWVGVb",(0xbe),1)) .. (OwO[7]("zzbc",(0xbe),1)))]=(((0x1-0x1)==0x2))
},
Setting={
[((OwO[7]("fzsRqsDXYzWGesRWsfDRssGXqV",(0x3c),3)))]=(((1+1)==0x1)),
[((OwO[7]("WtWetDtezVzDzsbfWVYAGeGWYX",(0xcd),6)))]=(0x4*0x2+0x1b),
[((OwO[7]("DqXtqVfzfftb",(0x74),2)) .. (OwO[7]("qtXtXeqqWRVb",(0x74),2)) .. (OwO[7]("qsXtXeXVWeVb",(0x74),2)))]=(0x1cb6-0x1b58),
[((OwO[7]("YARWYRzzezczcRAceb",(0x95),6)))]=((not(0x1==0x0))),
[((OwO[7]("YDbczqzszYXsVYbGbVXfztYbYAYX",(0xe0),5)))]=((OwO[7]("feWfqcbbbfXq",(0x3),2))),
[((OwO[7]("VbYDVqVstVzWVbYRVcVbVq",(0xed),5)))]=((not(0x1==0x0))),
[((OwO[7]("RXcWetcRDeGV",(0x13),5)) .. (OwO[7]("eWeYcfeDefDY",(0x13),5)) .. (OwO[7]("RccAcbeG",(0x13),5)))]=((OwO[7]("XGVVXRqcqfqc",(0x6a),3))),
[((OwO[7]("qqqzqRtbzAfGWYtXWbWcVz",(0x52),2)))]=((not(0x1==0x0))),
[((OwO[7]("qVsffqWYtzfs",(0x22),6)) .. (OwO[7]("XcfeWXWAbXbb",(0x22),6)) .. (OwO[7]("fqWRWAbXtV",(0x22),6)))]=((0x0==0x1)),
[((OwO[7]("cYYYeftqVsqR",(0x82),3)) .. (OwO[7]("qfWtGfVqWsVc",(0x82),3)) .. (OwO[7]("cXqDestG",(0x82),3)))]=(((2-1)==0x1)),
[((OwO[7]("sYsYDXqVqXDRcqftfbfcWqXD",(0x2b),6)))]=((2<1)),
[((OwO[7]("stfqXtWRtzVtVzbeVDVeVYRc",(0x6e),1)))]=(((1+1)==0x1)),
[((OwO[7]("tGXbXDXWbbWAtftzWcWftYts",(0xc6),5)))]=((2<1)),
[((OwO[7]("ecGWRteRcqezesqfGVeDeReRcVsY",(0xb),5)))]=((25+0x31b)-0x31b),
[((OwO[7]("GzcRVAYDYRGtcV",(0xfc),2)) .. (OwO[7]("cWVXVDGWYeGWRc",(0xfc),2)) .. (OwO[7]("YGcRYbYcGzGeeR",(0xfc),2)))]=(((0x1+0x0)==0x1)),
[((OwO[7]("fbtstRWXtW",(0x55),5)) .. (OwO[7]("YWXWWstetW",(0x55),5)) .. (OwO[7]("tYtstzVRfz",(0x55),5)) .. (OwO[7]("tRWVWXWzVV",(0x55),5)) .. (OwO[7]("Xe",(0x55),5)))]=(((2-1)==0x1)),
[((OwO[7]("GGReRzRqsW",(0xe0),2)) .. (OwO[7]("GGRXeRAbqG",(0xe0),2)) .. (OwO[7]("eRDtRfRqct",(0xe0),2)) .. (OwO[7]("sARYRDeGes",(0xe0),2)) .. (OwO[7]("sz",(0xe0),2)))]=(((0x1+0x0)==0x1)),
[((OwO[7]("GAWDAqRfAWeYYtzzXzAVfb",(0x8f),3)) .. (OwO[7]("XAqebfsXttGWqVzXYVzY",(0x8f),3)))]=((0x0==0x1)),
[((OwO[7]("GDARscAGDX",(0x2a),1)) .. (OwO[7]("DGqVAqsWDX",(0x2a),1)) .. (OwO[7]("esARsYGfAY",(0x2a),1)) .. (OwO[7]("etsWAWAscb",(0x2a),1)) .. (OwO[7]("GD",(0x2a),1)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("DzcAAGfcqt",(0x28),4)) .. (OwO[7]("AccDAWsVAD",(0x28),4)) .. (OwO[7]("ctffDtsXsY",(0x28),4)) .. (OwO[7]("AXAzfVDf",(0x28),4)))]=((not(0x1==0x0))),
[((OwO[7]("tRfXfAVqbYtGWc",(0x7c),4)) .. (OwO[7]("XAWXfGfVYbbVtt",(0x7c),4)) .. (OwO[7]("fYfRfDVqtA",(0x7c),4)))]=((0x0==0x0)),
[((OwO[7]("qXbGzVVXtz",(0x3),6)) .. (OwO[7]("WtqRzVzXbY",(0x3),6)) .. (OwO[7]("qXbYzRbAVb",(0x3),6)) .. (OwO[7]("bbbYbczebb",(0x3),6)))]=(((2-1)==0x1)),
[((OwO[7]("RYVGVDYGAAeW",(0xd4),4)) .. (OwO[7]("YVVeYsYzYVRX",(0xd4),4)) .. (OwO[7]("VbYbYtYR",(0xd4),4)))]=((2<1)),
[((OwO[7]("zqVDVAYetWbYVsVWVq",(0x6f),5)))]=((0x0==0x0)),
[((OwO[7]("qWAtARstWYqeDADADAqYqY",(0x2f),4)))]=(((0x1+0x0)==0x1))
},
Stats={
[((OwO[7]("XbRsRYVWGD",(0x65),3)) .. (OwO[7]("sWVRRVYtGD",(0x65),3)) .. (OwO[7]("XbtsGVqtAA",(0x65),3)) .. (OwO[7]("tfWAAVYWeq",(0x65),3)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("ccGARWRAqXsb",(0xf8),4)) .. (OwO[7]("RGRsDVAYeceq",(0xf8),4)) .. (OwO[7]("RYRtRteVqXAW",(0xf8),4)) .. (OwO[7]("GGeXRWRG",(0xf8),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("eARWYesWDXDecq",(0x79),6)) .. (OwO[7]("cbcesXAGcXRzDW",(0x79),6)) .. (OwO[7]("VGAzAtsGsDccRD",(0x79),6)) .. (OwO[7]("AssYAsDRsf",(0x79),6)))]=(((1+1)==0x1)),
[((OwO[7]("sADzqYfRbRfsWc",(0x55),1)) .. (OwO[7]("qRcXsXXfXVWDWc",(0x55),1)) .. (OwO[7]("csAtqYfYfsWq",(0x55),1)))]=(((1+1)==0x1)),
[((OwO[7]("GqVXVVYX",(0xcc),4)) .. (OwO[7]("cXRbYVYc",(0xcc),4)) .. (OwO[7]("cXGDVzYf",(0xcc),4)) .. (OwO[7]("cXGWVVYD",(0xcc),4)) .. (OwO[7]("zAVW",(0xcc),4)))]=((2<1)),
[((OwO[7]("XtWRzXbWVctWzVGAGeeeeW",(0x9f),1)))]=((1+0x2c6)-0x2c6)
},
Items={
[((OwO[7]("RfcGcDeGDbRWscsGsYscsVGqqqAAAY",(0x16),5)))]=(((1+1)==0x1)),
[((OwO[7]("bczGbqWzYWGRGRRfGVzcctAfAceX",(0x98),6)))]=((2<1)),
[((OwO[7]("YDbYzfYYWccG",(0xb3),1)) .. (OwO[7]("zDbXbGtGbsRq",(0xb3),1)) .. (OwO[7]("zAbVbeVeYW",(0xb3),1)))]=(((1+1)==0x1)),
[((OwO[7]("fYWzWqXb",(0x34),6)) .. (OwO[7]("fGWVXsDt",(0x34),6)) .. (OwO[7]("qXsfWAWG",(0x34),6)) .. (OwO[7]("fVfWWYtG",(0x34),6)))]=((2<1)),
[((OwO[7]("eVcGcXsGfWsfAADVDRfftAqbqVqAtY",(0x80),2)))]=(((1+1)==0x1)),
[((OwO[7]("GeGARWAs",(0xea),2)) .. (OwO[7]("GVRYAfDD",(0xea),2)) .. (OwO[7]("GcRqReeV",(0xea),2)) .. (OwO[7]("GYRqcADD",(0xea),2)) .. (OwO[7]("RcRtes",(0xea),2)))]=((2<1)),
[((OwO[7]("efeVcWsVGA",(0x12),1)) .. (OwO[7]("ezcqetsesG",(0x12),1)) .. (OwO[7]("RWceezRRDq",(0x12),1)) .. (OwO[7]("GAcWcf",(0x12),1)))]=((2<1)),
[((OwO[7]("RYezeqGb",(0xb4),6)) .. (OwO[7]("GRetYDVt",(0xb4),6)) .. (OwO[7]("bGRqeRee",(0xb4),6)) .. (OwO[7]("RYRsRcRY",(0xb4),6)) .. (OwO[7]("cf",(0xb4),6)))]=(((1+1)==0x1)),
[((OwO[7]("DXsAqfXWsDcqXAWXXfDttcbRztWG",(0x10),6)))]=(((1+1)==0x1)),
[((OwO[7]("qbAzAcszWRqcqWqVqGqX",(0x31),4)))]=((not(0x0==0x0))),
[((OwO[7]("sRDXDVDX",(0xb2),5)) .. (OwO[7]("cGsYDYDc",(0xb2),5)) .. (OwO[7]("qADAcWsA",(0xb2),5)) .. (OwO[7]("DqqeDXDc",(0xb2),5)))]=((0x0==0x1)),
[((OwO[7]("sWqtXsXt",(0x5f),1)) .. (OwO[7]("ctszfVfR",(0x5f),1)) .. (OwO[7]("qqeVtDfR",(0x5f),1)) .. (OwO[7]("qeqWfGfD",(0x5f),1)))]=(((1+1)==0x1)),
[((OwO[7]("WcfWfXXDYDXRtstctzWXWYtA",(0x49),5)))]=((2<1)),
[((OwO[7]("tqXDXAfezWWYXsXzXe",(0xbf),5)) .. (OwO[7]("ffXAzGWVfffVfGXfXt",(0xbf),5)))]=((0x0==0x1)),
[((OwO[7]("WRWDteWDfbYXYcYqVb",(0x8a),1)) .. (OwO[7]("XstzVDfWbtbGVGVR",(0x8a),1)))]=((not(0x0==0x0))),
[((OwO[7]("GAbqzzbDzVzeRtcsYzYYYscG",(0xff),2)) .. (OwO[7]("zWbAVXzbVDGccsYGGeYscz",(0xff),2)))]=((not(0x0==0x0))),
[((OwO[7]("GtAeAGsVRVDesfAXAc",(0x1d),5)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("cbGzGcRzDRceRDezczcRctAc",(0xf1),4)))]=(((1+1)==0x1)),
[((OwO[7]("XqtbbXbGtebDVfRsRXcGeWscsYsY",(0xa4),1)))]=(((1+1)==0x1)),
[((OwO[7]("GzGVGRetYDVtccARsteG",(0x90),6)) .. (OwO[7]("RtRVRVRDeAcDeRYDsz",(0x90),6)))]=((not(0x0==0x0))),
[((OwO[7]("YRbXbVbXXAYRbRbqbz",(0xe2),5)))]=(((1+1)==0x1)),
[((OwO[7]("XescDfDctqffXfXsqAXszsWqWVfz",(0x47),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("qcsGsbqAeVtDfDteWcWYzsbeVAYz",(0x38),1)))]=((not(0x0==0x0))),
[((OwO[7]("cRRDeecDDbDb",(0xfa),1)) .. (OwO[7]("GqGecXqfGtsc",(0xfa),1)) .. (OwO[7]("RRRGescbcY",(0xfa),1)))]=((2<1)),
[((OwO[7]("VVtYtsbYRc",(0xa3),4)) .. (OwO[7]("VVtebAbGze",(0xa3),4)) .. (OwO[7]("GYzGtqzzzW",(0xa3),4)) .. (OwO[7]("tRbYtq",(0xa3),4)))]=((2<1)),
[((OwO[7]("feqqzYVzVqbb",(0xf4),6)) .. (OwO[7]("tYWtXGzAVAVb",(0xf4),6)) .. (OwO[7]("zezVVfVe",(0xf4),6)))]=((0x0==0x1)),
[((OwO[7]("bsYAYWVAWXesGGRWGYGWAD",(0xf8),5)) .. (OwO[7]("bbVGVsVeWXcqGqGtGXRDGX",(0xf8),5)))]=((0x0==0x1)),
[((OwO[7]("AqqDqADeeW",(0x37),5)) .. (OwO[7]("sADeDfDcDX",(0x37),5)) .. (OwO[7]("DfqAeGAsDt",(0x37),5)) .. (OwO[7]("DzDW",(0x37),5)))]=((0x0==0x1)),
[((OwO[7]("XcbGbbbAtVbfRtGtRcqzRAsbsAAWqA",(0xa8),1)))]=(((1+1)==0x1)),
[((OwO[7]("ztYXGAGb",(0xe0),1)) .. (OwO[7]("tWbYRRRR",(0xe0),1)) .. (OwO[7]("VVVARbGb",(0xe0),1)) .. (OwO[7]("tWzbGsGD",(0xe0),1)) .. (OwO[7]("VfYf",(0xe0),1)))]=((0x0==0x1))
},
Esp={
[((OwO[7]("sfAsDescDqsAczDDqeqz",(0x47),6)))]=((0x0==0x1)),
[((OwO[7]("YXYGGsRfcsDYcDAWsY",(0xdc),2)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("zGcRVGVGtceRDRDGARDccsAeDecc",(0x10),3)))]=((0x0==0x1)),
[((OwO[7]("tRbcbVzXGtVbYVYRRtAAeteYcA",(0xf7),2)))]=((not(0x0==0x0))),
[((OwO[7]("ReGfRzRGDsqWqDqtfWfG",(0x13),1)))]=((2<1)),
[((OwO[7]("DqDAXXqAqAWszstbtGbs",(0x66),2)))]=((2<1)),
[((OwO[7]("fXWVXsDGWfWsWG",(0x14),6)))]=((0x0==0x1)),
[((OwO[7]("tbfGqsqfbYfsAsAfVVXsADcWfY",(0xbc),3)))]=(((1+1)==0x1)),
[((OwO[7]("cqcDcXqtGcsVAWDADVDXXe",(0xf8),1)))]=(((1+1)==0x1)),
[((OwO[7]("eXeceDAGAGczRfAesVsf",(0x6b),6)))]=((0x0==0x1)),
[((OwO[7]("WbXYfYfeVVbRVYYzGAGWce",(0x91),1)))]=(((1+1)==0x1)),
[((OwO[7]("WXfYfqzbttXAfbXDWGWb",(0x61),4)))]=((0x0==0x1)),
[((OwO[7]("VGYtbtWVcGGGeRctecscADqecf",(0xc5),1)) .. (OwO[7]("VczWVVVqGsAARccYebsbADDA",(0xc5),1)))]=((0x0==0x1)),
[((OwO[7]("czcDceAYezRbeAce",(0x6),5)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("GtRXRXRsqssWszAt",(0x9b),5)))]=(((1+1)==0x1))
},
DragonDojo={
[((OwO[7]("WDfYWfWYfcVG",(0x83),1)) .. (OwO[7]("XDfXtGVGYRbW",(0x83),1)) .. (OwO[7]("XDfGtXVGYDbt",(0x83),1)) .. (OwO[7]("XsXYWY",(0x83),1)))]=(((1+1)==0x1)),
[((OwO[7]("WcqAXWXAVX",(0x68),4)) .. (OwO[7]("WRXWXeXqfc",(0x68),4)) .. (OwO[7]("XRqszVtRfb",(0x68),4)) .. (OwO[7]("XcqYffzctc",(0x68),4)) .. (OwO[7]("qqXqffXR",(0x68),4)))]=((0x0==0x1))
},
SeaEvent={
[((OwO[7]("XYqeqGXbXcqqftfRVWbzfstXWW",(0x56),4)))]=((OwO[7]("VVVfVVGGGRGRcWeG",(0xd1),1))),
[((OwO[7]("eARYGRcseGAesbAXcYsXfWfDXV",(0xf3),1)))]=((OwO[7]("Rs",(0xaa),5))),
[((OwO[7]("AGeXctezqDAq",(0x6),4)) .. (OwO[7]("RteeeqecqDsX",(0x6),4)) .. (OwO[7]("Reeeeqcz",(0x6),4)))]=(0x1af4-0x19c8),
[((OwO[7]("WeXstVtDVzYebbYqVz",(0x79),1)))]=((not(0x0==0x0))),
[((OwO[7]("bqWXWVtXGbVtbsbfbcRsVqzqVczqVc",(0x8c),4)))]=(((0x1+0x0)==0x1)),
[((OwO[7]("zWWtWRttGYVVzXbbbD",(0x8f),4)) .. (OwO[7]("YtbGtbtXbVtDbRzz",(0x8f),4)))]=((1<2)),
[((OwO[7]("ecRRYAsbDWDAAf",(0x77),6)) .. (OwO[7]("cWAVAzecGDDbqW",(0x77),6)) .. (OwO[7]("RYYtstAeDXceeX",(0x77),6)) .. (OwO[7]("ADAesXDbDz",(0x77),6)))]=((1<2)),
[((OwO[7]("eWYtYRGtsYcVeX",(0xdf),4)) .. (OwO[7]("YfYcAsecGqGsGD",(0xdf),4)) .. (OwO[7]("VqAGReGeGDGA",(0xdf),4)))]=((0x0==0x0)),
[((OwO[7]("GbRAcDDcetezecDV",(0xd1),2)) .. (OwO[7]("RfGRetRReRARXXce",(0xd1),2)) .. (OwO[7]("RfRRetebeReYsDXY",(0xd1),2)))]=((not(0x1==0x0))),
[((OwO[7]("cbtfYAfRAVqzqsYGGzetqRsRWbAXsq",(0x34),3)) .. (OwO[7]("ezVfbsqRzzsXXqzsszWfDsXGfYRzRs",(0x34),3)))]=((1<2)),
[((OwO[7]("tsVqcbYXzeWztbssVYbWfD",(0xf5),3)) .. (OwO[7]("scbzbfAeYVffssXYtWzA",(0xf5),3)))]=((0x0==0x0)),
[((OwO[7]("DtDeDGqVcVszqf",(0x2d),5)) .. (OwO[7]("sXqWcAAeqtqWqW",(0x2d),5)) .. (OwO[7]("AYqDDqDsDz",(0x2d),5)))]=((1<2)),
[((OwO[7]("tefbfAfWfY",(0xbf),5)) .. (OwO[7]("zDWGfsfbfX",(0xbf),5)) .. (OwO[7]("fcfeXcXfXf",(0xbf),5)) .. (OwO[7]("zDteXAXfft",(0xbf),5)) .. (OwO[7]("fsfX",(0xbf),5)))]=((not(0x1==0x0))),
[((OwO[7]("VDtXtztqtcVs",(0x47),2)) .. (OwO[7]("fAWVWetfbzzs",(0x47),2)) .. (OwO[7]("VDWeWebWbWtD",(0x47),2)) .. (OwO[7]("WttWtcWqtVYX",(0x47),2)))]=((not(0x1==0x0)))
},
SettingSea={
Lightning=((0x0==0x1)),
[((OwO[7]("WGXGfGXDWX",(0x6d),4)) .. (OwO[7]("fXXtfVVXbt",(0x6d),4)) .. (OwO[7]("XWfzXYVXtW",(0x6d),4)) .. (OwO[7]("XffffVfA",(0x6d),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("bXVbWGbVVDRVGAsRebRARtGV",(0x77),5)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("btzcGteDYXVRGD",(0x15),2)) .. (OwO[7]("zXbczzGGczYXYe",(0x15),2)) .. (OwO[7]("bszbzDVtGWcAVq",(0x15),2)))]=((1<2)),
[((OwO[7]("tDbYbszGbRfqVsYVGVGGYRzzetceez",(0xa7),6)))]=(((2-1)==0x1)),
[((OwO[7]("DAAtYVXsetYtXeXXqbeeGsRftGYDYf",(0xdb),3)))]=((not(0x1==0x0))),
[((OwO[7]("XztDWqVYXttbzXfcVczDzcbtbX",(0x56),5)))]=((0x0==0x0)),
[((OwO[7]("VbGsqtzcAW",(0x79),3)) .. (OwO[7]("tbbActVRGb",(0x79),3)) .. (OwO[7]("RYfRtfXqAf",(0x79),3)) .. (OwO[7]("sszWRctX",(0x79),3)))]=((not(0x1==0x0))),
[((OwO[7]("RteqAcsRAqcVAq",(0x1b),1)) .. (OwO[7]("ezcqsbAbGtADeR",(0x1b),1)) .. (OwO[7]("GbefsbsAAq",(0x1b),1)))]=((1<2)),
[((OwO[7]("bztqzYYq",(0x35),2)) .. (OwO[7]("tAVqRAzY",(0x35),2)) .. (OwO[7]("GDbfztbD",(0x35),2)) .. (OwO[7]("btVWRAGX",(0x35),2)) .. (OwO[7]("bRzXze",(0x35),2)))]=(((0x1+0x0)==0x1)),
[((OwO[7]("RfYbARAqDzssAz",(0x76),6)) .. (OwO[7]("VceeYssesGDsqt",(0x76),6)) .. (OwO[7]("ARsWsGDtsb",(0x76),6)))]=((not(0x0==0x0))),
[((OwO[7]("sbDVXXXXtX",(0x62),1)) .. (OwO[7]("cXAzXbfAtz",(0x62),1)) .. (OwO[7]("DbettXbRXq",(0x62),1)) .. (OwO[7]("qcDefeXz",(0x62),1)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("VYYXYVGfYWbGGczeeGcfAfAtcb",(0x90),6)))]=((0x0==0x0)),
[((OwO[7]("XGXqfRfDtsYYbVGzbYbDbDzAYc",(0x30),2)))]=(((2-1)==0x1)),
[((OwO[7]("zGVsRYGcGbqbGbReqDAcqeDefz",(0xdd),1)))]=((0x0==0x0)),
[((OwO[7]("zDfsGGsYRfDzbqVqDVezqXWqVG",(0x43),3)))]=((not(0x1==0x0)))
},
SeaStack={
[((OwO[7]("cDfVXbsRtXtXtRzbte",(0x11),6)) .. (OwO[7]("XYDcsXWYWYbzbtbqWA",(0x11),6)) .. (OwO[7]("fDWGWctDbWbWzt",(0x11),6)))]=((not(0x0==0x0))),
[((OwO[7]("VebszezqVWVGccReYtYcYzGq",(0xb9),4)) .. (OwO[7]("bqeWGtVtVbYfVsVsYAYcGf",(0xb9),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("XssfXRsfsGRW",(0x28),3)) .. (OwO[7]("bGefDcGzzRRW",(0x28),3)) .. (OwO[7]("RctzXRVfqGDX",(0x28),3)) .. (OwO[7]("YfcRRfVRDX",(0x28),3)))]=(((1+1)==0x1)),
[((OwO[7]("DXYceDAzfGsDYf",(0xbb),3)) .. (OwO[7]("cbYcXqWbGRfqqX",(0xbb),3)) .. (OwO[7]("ebYcbDszqRfsbV",(0xbb),3)))]=((not(0x0==0x0))),
[((OwO[7]("qqsXsVDXtb",(0x3c),4)) .. (OwO[7]("qssVsDDtDq",(0x3c),4)) .. (OwO[7]("sssfWeXDse",(0x3c),4)) .. (OwO[7]("AcstDzWqXq",(0x3c),4)) .. (OwO[7]("stDtDzss",(0x3c),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("zszXbVRqGtbqzRVfYtcsRsYeGeGAGb",(0xac),4)))]=(0x9*0x2+0x2),
[((OwO[7]("GeAcAzAccYsDXqff",(0x27),1)) .. (OwO[7]("eqscRfDzDsqqXqfz",(0x27),1)) .. (OwO[7]("DcqcsAAVqWqG",(0x27),1)))]=(((1+1)==0x1)),
[((OwO[7]("qcfAeseeGecc",(0x1),3)) .. (OwO[7]("sDVAWqqDXccc",(0x1),3)) .. (OwO[7]("ADVDqReeGcDG",(0x1),3)) .. (OwO[7]("csfeDctG",(0x1),3)))]=((2<1)),
[((OwO[7]("zqXqYsesceectc",(0x81),3)) .. (OwO[7]("tDDsYGXstRqqtR",(0x81),3)) .. (OwO[7]("YecqWAAsReDcfR",(0x81),3)) .. (OwO[7]("tAqctsVsWcsefe",(0x81),3)) .. (OwO[7]("zsesceDcWG",(0x81),3)))]=((0x0==0x1)),
[((OwO[7]("VsRzbsbqzzRX",(0x27),2)) .. (OwO[7]("GDbezRVWzVzs",(0x27),2)) .. (OwO[7]("bszXzeVWVzYD",(0x27),2)) .. (OwO[7]("zXzVzD",(0x27),2)))]=((2<1)),
[((OwO[7]("cVeseVstsD",(0xd),1)) .. (OwO[7]("GcqGRcAAsb",(0xd),1)) .. (OwO[7]("GscfcGAesD",(0xd),1)) .. (OwO[7]("RYcfeGRDqG",(0xd),1)) .. (OwO[7]("RVcbeesXsz",(0xd),1)))]=((0x0==0x1)),
[((OwO[7]("WAeftcbfXYqAGX",(0x3a),3)) .. (OwO[7]("qqWzGctXzbGRtt",(0x3a),3)) .. (OwO[7]("VcRzbctXeYAAqW",(0x3a),3)) .. (OwO[7]("DztcXfRYcAzf",(0x3a),3)))]=((not(0x0==0x0))),
[((OwO[7]("VGVRYcVs",(0xc9),1)) .. (OwO[7]("XRzYVVVD",(0xc9),1)) .. (OwO[7]("bztAbtVt",(0xc9),1)) .. (OwO[7]("zqYsWqbz",(0xc9),1)) .. (OwO[7]("bVYXVeVq",(0xc9),1)))]=(((0x1-0x1)==0x2))
},
Race={
[((OwO[7]("fGbzfGVVVsYbVDbzRsecczGe",(0xae),6)))]=((2<1)),
[((OwO[7]("WXWfttzzXsYWYWVzRAAAGRDf",(0x91),1)))]=(((1+1)==0x1)),
[((OwO[7]("fczeRsVAAADebfYXXWzWszVbRYsz",(0x1f),3)))]=nil,
[((OwO[7]("WXfbfWfDfGfD",(0x70),4)) .. (OwO[7]("XWXzzDWqfRVs",(0x70),4)) .. (OwO[7]("WbXsfsWXWt",(0x70),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("tYXGXDfGVAbqWfWWGXzDbzbDbW",(0x74),4)))]=((2<1)),
[((OwO[7]("cGRDGtGVGDqsGDcG",(0x88),5)) .. (OwO[7]("AAefGqGbGGcGeRet",(0x88),5)) .. (OwO[7]("AAebGqRfGfcecq",(0x88),5)))]=((2<1)),
[((OwO[7]("VXbebDYRtezzYGVbVcWcbqVXVtGs",(0x6b),5)))]=((0x0==0x1)),
[((OwO[7]("YRfWAzWXAqzG",(0x63),3)) .. (OwO[7]("GcXbYftXAqVe",(0x63),3)) .. (OwO[7]("GYtbbXqqXe",(0x63),3)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("eXYfYYGfszeVGseteXeX",(0xdd),4)))]=((not(0x0==0x0))),
[((OwO[7]("qVsqDRqqettsXXtXWtVW",(0x3b),1)) .. (OwO[7]("DYAVqADRDVXbbRfsWRtV",(0x3b),1)) .. (OwO[7]("sWsGcsAbqffqXGtX",(0x3b),1)))]=((not(0x0==0x0))),
[((OwO[7]("VVtYtsbYRcVAztVfVDVG",(0xa3),4)))]=((2<1))
},
Combat={
[((OwO[7]("RWVtVRYtAYef",(0xcf),4)) .. (OwO[7]("VeVAYfAWRYGX",(0xcf),4)) .. (OwO[7]("YWzqYGYXAYRc",(0xcf),4)) .. (OwO[7]("zDYtVeVD",(0xcf),4)))]=((2<1)),
[((OwO[7]("qGszsVDVsDsDtYfzDAqG",(0x35),4)))]=(((1+1)==0x1)),
[((OwO[7]("YVYWYseA",(0xb),2)) .. (OwO[7]("GzcqYWYD",(0xb),2)) .. (OwO[7]("VAYtYsGW",(0xb),2)) .. (OwO[7]("YYYeRGAs",(0xb),2)) .. (OwO[7]("VAGfYc",(0xb),2)))]=((0x0==0x1)),
[((OwO[7]("btRAGzcRefczRbqbqfDbDAfq",(0xf0),1)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("YAecGDVYczAzAbAADWAW",(0x7a),6)))]=(((0x1-0x1)==0x2))
},
Raid={
[((OwO[7]("XVfbfAbGYWtztcttbczXzXzDYY",(0x2e),2)))]=nil,
[((OwO[7]("fttetGWVVVffWfzbzD",(0x55),5)))]=((2<1)),
[((OwO[7]("VRzXzVYXtAzGVfYWYcVGVb",(0xea),5)))]=((not(0x0==0x0))),
[((OwO[7]("zGYYVcRA",(0x7a),5)) .. (OwO[7]("VsWzbVRe",(0x7a),5)) .. (OwO[7]("YDVAVDsq",(0x7a),5)) .. (OwO[7]("bDYYYYRV",(0x7a),5)) .. (OwO[7]("YA",(0x7a),5)))]=((1000000+0x1b)-0x1b),
[((OwO[7]("fsWzWRfR",(0x33),6)) .. (OwO[7]("ARfYWstt",(0x33),6)) .. (OwO[7]("fWWGWXXG",(0x33),6)) .. (OwO[7]("fcqGsctX",(0x33),6)) .. (OwO[7]("WVWbtR",(0x33),6)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("YeGGGRGtzeceesef",(0xa2),6)))]=((not(0x0==0x0)))
},
Shop={
[((OwO[7]("GDcYAfAYccAAqbXs",(0x23),1)) .. (OwO[7]("DqGDsXAqqDDXDzfz",(0x23),1)) .. (OwO[7]("csccRzqcDADfqtfX",(0x23),1)))]=((not(0x0==0x0))),
[((OwO[7]("AeRcefecqqDWcb",(0x7),4)) .. (OwO[7]("RWqXAscRcbccXR",(0x7),4)) .. (OwO[7]("AGefeReces",(0x7),4)))]=(((0x1-0x1)==0x2))
},
LocalPlayer={
[((OwO[7]("tWXXXYtsWRztzRbzttbtRYGResczcA",(0x77),1)))]=(((1+1)==0x1)),
[((OwO[7]("AzRGbqAX",(0xab),3)) .. (OwO[7]("XzcRtqcW",(0xab),3)) .. (OwO[7]("AzsGcszV",(0xab),3)) .. (OwO[7]("AbcRtqRW",(0xab),3)))]=((1<2)),
[((OwO[7]("GYGsRbeVAcqRccctAzAYstsssAXG",(0xa7),2)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("eecGeqszAfAcDfDszctsXDWVtW",(0xf),1)))]=(((1+1)==0x1)),
[((OwO[7]("sYcfAfAt",(0x17),4)) .. (OwO[7]("cVXXsYcc",(0x17),4)) .. (OwO[7]("qcsscVcc",(0x17),4)) .. (OwO[7]("eqcAcVct",(0x17),4)) .. (OwO[7]("es",(0x17),4)))]=(((1+1)==0x1)),
[((OwO[7]("VVbRtsbsbzzcezYGVDYfYbcDGscz",(0xa3),4)))]=(((1+1)==0x1)),
[((OwO[7]("YGzsRezAVzVDGbcsYqYzGRGzRsAV",(0xf1),2)))]=((1<2)),
[((OwO[7]("XbfGfXWetcYRtWzGGDbezXVWYt",(0x2e),2)))]=(((2-1)==0x1)),
[((OwO[7]("zszqVcbctfGRYf",(0xd4),6)))]=(((1+1)==0x1))
},
Fruit={
[((OwO[7]("XtbebGzVfVYf",(0x5d),5)) .. (OwO[7]("tYbVfAVczYzs",(0x5d),5)) .. (OwO[7]("WVzXzffRYXbf",(0x5d),5)) .. (OwO[7]("tYzVbG",(0x5d),5)))]=((not(0x0==0x0))),
[((OwO[7]("AsDtDRqYsq",(0x6b),6)) .. (OwO[7]("sfDtscszeA",(0x6b),6)) .. (OwO[7]("secYReqAXX",(0x6b),6)) .. (OwO[7]("DDDAXf",(0x6b),6)))]=((OwO[7]("bqVVVcVDVq",(0x78),5)) .. (OwO[7]("VWWRWcWtbs",(0x78),5)) .. (OwO[7]("YzYsVDVeVt",(0x78),5)) .. (OwO[7]("VsVz",(0x78),5))),
[((OwO[7]("qRAesXseWDXX",(0x36),4)) .. (OwO[7]("AVsXsWDbWDXs",(0x36),4)) .. (OwO[7]("AGAescsz",(0x36),4)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("YcsGsVDcqfAD",(0x6f),6)) .. (OwO[7]("AbAesVDeDDsV",(0x6f),6)) .. (OwO[7]("ARstsVDeDXDc",(0x6f),6)))]=((2<1)),
[((OwO[7]("eAeAcesW",(0xd2),2)) .. (OwO[7]("RseVcXcV",(0xd2),2)) .. (OwO[7]("qfeRAcXV",(0xd2),2)) .. (OwO[7]("eGetesDX",(0xd2),2)) .. (OwO[7]("cW",(0xd2),2)))]=(((1+1)==0x1)),
[((OwO[7]("DsqqqeXbtYVbfAtDYRtWbWbRtDVG",(0x3c),2)))]=((0x0==0x1))
},
Misc={
[((OwO[7]("cteRcRRsGtsfsRDYAq",(0x70),6)))]=(((0x1-0x1)==0x2)),
[((OwO[7]("RXRGReAW",(0xee),2)) .. (OwO[7]("RbRYcYDe",(0xee),2)) .. (OwO[7]("RtGeRDeV",(0xee),2)) .. (OwO[7]("RfGeeWRc",(0xee),2)))]=((2<1)),
[((OwO[7]("fGWXtbfcqYzbzfzRVbYXYzYsGGYX",(0xcf),6)))]=((not(0x0==0x0)))
}
};
(getgenv()).Load=function()
if OwO[6](OwO[10][2])~=4189519857 then error(0x8ccc) end
if readfile and writefile and isfile and isfolder then
if not isfolder(((OwO[7]("WGfqffDAtYztWqfXYtVDYXVV",(0xe3),6))))then
makefolder(((OwO[7]("fbXVXbqczetYXqWYVDbzttWV",(0x62),4))));
end
if(((2205*2270+6)%46)==0x24)then end
if not isfolder(((OwO[7]("ssWGbbWXXfVbzqVfzY",(0xf2),6)) .. (OwO[7]("sstDtDbbWtfRVeVfzt",(0xf2),6)) .. (OwO[7]("qDbczzztVGVDbc",(0xf2),6))))then
makefolder(((OwO[7]("YezVtYReRzRYGs",(0xbc),6)) .. (OwO[7]("bYtsGDGzYYzWRs",(0xbc),6)) .. (OwO[7]("YeGXzsbXefefeY",(0xbc),6)) .. (OwO[7]("bqRAeVeb",(0xbc),6))));
end
if(((2672*2998+3)%16)>=0x10)then end
if not isfile((((OwO[7]("bGtetGWqGDVcbtzceW",(0x96),4)) .. (OwO[7]("bAteWsYeVAbYbRbzeW",(0x96),4)) .. (OwO[7]("zbWsWqbXtebXGR",(0x96),4)))..game.Players.LocalPlayer.Name..((OwO[7]("YRGtRXRXzs",(0xc8),6)))))then
writefile(((OwO[7]("WDfAfeXRzXWzfq",(0xc0),5)) .. (OwO[7]("fDzRtGfVXYbWWG",(0xc0),5)) .. (OwO[7]("fXfVXDzttVfqfq",(0xc0),5)) .. (OwO[7]("fzXsXzzA",(0xc0),5)))..game.Players.LocalPlayer.Name..((OwO[7]("zGfRXtXWXb",(0xc3),5))),
(game:GetService(((OwO[7]("GGAYsWDRsqfeXXfttfWGzc",(0x32),1))))):JSONEncode(_G.Settings));
else
if(((3649*683+4)%43)>=0x2b)then end
local LLm=(game:GetService(((OwO[7]("qDXzfbWeWqWcWWbGzzzDtc",(0x4),6))))):JSONDecode(readfile(
((OwO[7]("AteRXeeqqcVXzttzfb",(0xce),3)) .. (OwO[7]("AtXGecDssstzDWtzsz",(0xce),3)) .. (OwO[7]("eqfAcDzfAWbbzz",(0xce),3)))..game.Players.LocalPlayer.Name..((OwO[7]("AVGqGcRbRe",(0xf0),4)))));
for _AuAw,_EjiA in pairs(LLm)do
_G.Settings[_AuAw]=_EjiA;
end
end
print(((OwO[7]("fRqcXDfXfbfeVW",(0x61),4))));
else
return warn(((OwO[7]("WtfRXcftfffWYD",(0xc6),5)) .. (OwO[7]("bebstqXRXXXbWe",(0xc6),5)) .. (OwO[7]("fzXDfDXWXXbffc",(0xc6),5)) .. (OwO[7]("XGXGXRfWfXXDWA",(0xc6),5))));
end
end;
(getgenv()).SaveSetting=function()
if readfile and writefile and isfile and isfolder then
if not isfile((((OwO[7]("fzAWsYDzqq",(0xa7),2)) .. (OwO[7]("DYfADfszXR",(0xa7),2)) .. (OwO[7]("ARqefbstDA",(0xa7),2)) .. (OwO[7]("AtqVWtsWDW",(0xa7),2)) .. (OwO[7]("XVARAqDfsA",(0xa7),2)))..game.Players.LocalPlayer.Name..((OwO[7]("fAbzzqbVbG",(0xe5),5)))))then
(getgenv()).Load();
else
if(((3845*2969+1)%82)==0x46)then end
local _K0KvJ=(game:GetService(((OwO[7]("YtzezzVbzbRqRqRVceezsA",(0xb7),1))))):JSONDecode(readfile(
((OwO[7]("DbsVsAsYGeDqsf",(0x23),5)) .. (OwO[7]("sbRtqDAGssGGDV",(0x23),5)) .. (OwO[7]("sesAAGGsDAszsf",(0x23),5)) .. (OwO[7]("sqAYAtGW",(0x23),5)))..game.Players.LocalPlayer.Name..((OwO[7]("WbVsYYVDRX",(0x79),5)))));
local qJq={};
for _SfUx,r1tj in pairs(_G.Settings)do
qJq[_SfUx]=r1tj;
end
writefile(((OwO[7]("tzRRfXbczzYGefcRzW",(0x88),3)) .. (OwO[7]("tztGcfXRYtWsfXcRRt",(0x88),3)) .. (OwO[7]("czqGfXbRtXAGft",(0x88),3)))..game.Players.LocalPlayer.Name..((OwO[7]("bsfVfWfcWf",(0x77),4))),
(game:GetService(((OwO[7]("czGffstGfbzfDDeGAbfXeq",(0xd4),3))))):JSONEncode(qJq));
end
else
return warn(((OwO[7]("tDRVzfWAAVYWeq",(0x65),3)) .. (OwO[7]("YcqYbXGsGztYtR",(0x65),3)) .. (OwO[7]("VGetbXtsRYXtAA",(0x65),3)) .. (OwO[7]("fczYbftADVVtfs",(0x65),3))));
end
end;
(getgenv()).Load();
if game.PlaceId==(0x2*0x2+0xa4256a99)then
World1=((1<2));
elseif game.PlaceId==(0x14*0xd3d2f49+0x3)then
World2=((not(0x1==0x0)));
elseif game.PlaceId==(0x1bc05313a-0x227)then
World3=(((0x1+0x0)==0x1));
end
function CheckQuest()
if OwO[6](OwO[10][3])~=1397065489 then error(0xd6f4) end
MyLevel=(game:GetService(((OwO[7]("qDXVfeXsWAWGbc",(0x5d),2))))).LocalPlayer.Data.Level.Value;
if(((3324*150+2)%61)>=0x3d)then end
if World1 then
if MyLevel==((1+0x2ee)-0x2ee)or MyLevel<=(0x332-0x329)then
Mon=((OwO[7]("zbYtqfVqbsXR",(0xd2),3)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x81d1) end
LevelQuest=(0xe-0xd);
NameQuest=((OwO[7]("WXAtDWYXWXsszDqAqsDebcGe",(0x51),3)));
NameMon=((OwO[7]("zftYWqtDtDtG",(0x8f),4)));
CFrameQuest=CFrame.new((1059.37195+0x0),(15.4495068+0x0),(1550.4231*1.0),(0.939700544+0x1-0x1),-(0x11e-0x11e),-(0.341998369+0x0),(0x5-0x5),((1+0xd6)-0xd6),-(0x22d-0x22d),
(0.341998369*1.0),(0xeb-0xeb),(0.939700544*1.0));
CFrameMon=CFrame.new((1045.962646484375*1.0),(27.00250816345215*1.0),(1560.8203125+0x0));
elseif MyLevel==(0x8*0x1+0x2)or MyLevel<=(0x5*0x2+0x4)then
Mon=((OwO[7]("XszWzbzAzfbG",(0xde),5)));
LevelQuest=(0x14a-0x149);
NameQuest=((OwO[7]("qVsXsADGDGqbXsDDXtqeqD",(0x3c),4)));
NameMon=((OwO[7]("tWbsbDzWzGGf",(0x2a),2)));
CFrameQuest=CFrame.new(-(1598.08911+0x0),(35.5501175+0x1-0x1),(153.377838+0x1-0x1),(0x220-0x220),(0x2fd-0x2fd),(0xda-0xd9),(0x5f-0x5f),(0x1a-0x19),-(0x0-0x0),-(0x35d-0x35c),(0xc-0xc),(0x18e-0x18e));
CFrameMon=CFrame.new(-(1448.51806640625*1.0),(67.85301208496094+0x0),(11.46579647064209+0x0));
elseif MyLevel==(0x10e-0xff)or MyLevel<=(0xd*0x2+0x3)then
Mon=((OwO[7]("WsXeXAfefAWftf",(0x70),4)));
LevelQuest=(0x72-0x70);
if(((3014*1058+2)%39)==0x1b)then end
NameQuest=((OwO[7]("bYWfWstRtRbzzDtqzbbcbq",(0x8d),4)));
NameMon=((OwO[7]("stqsYYcfceDzqs",(0x76),3)));
CFrameQuest=CFrame.new(-(1598.08911+0x1-0x1),(35.5501175+0x1-0x1),(153.377838+0x0),(0x376-0x376),(0x268-0x268),((1+0x38)-0x38),(0x308-0x308),(0x10d-0x10c),-(0xf8-0xf8),-(0x21-0x20),(0x2f9-0x2f9),(0x298-0x298));
if OwO[6](OwO[10][1])~=2307926948 then error(0x68b1) end
CFrameMon=CFrame.new(-(1129.8836669921875+0x1-0x1),(40.46354675292969+0x0),-(525.4237060546875*1.0));
elseif MyLevel==((30+0x21a)-0x21a)or MyLevel<=(0x10*0x2+0x7)then
Mon=((OwO[7]("GAYGYbGeYARX",(0xd8),4)));
LevelQuest=((1+0x1a5)-0x1a5);
if(((2305*941+4)%44)==0x9)then end
NameQuest=((OwO[7]("VstqzWzYbeYYzGVsVbVGcX",(0xab),4)));
NameMon=((OwO[7]("tzteGfRVzsDX",(0x1a),3)));
CFrameQuest=CFrame.new(-(1141.07483+0x0),(4.10001802+0x1-0x1),(3831.5498*1.0),(0.965929627+0x1-0x1),-(0x141-0x141),-(0.258804798*1.0),(0x314-0x314),(0xd7-0xd6),-((0+0x15)-0x15),
(0.258804798+0x0),(0x0-0x0),(0.965929627+0x0));
CFrameMon=CFrame.new(-(1103.513427734375+0x1-0x1),(13.752052307128906*1.0),(3896.091064453125*1.0));
elseif MyLevel==(0x27*0x1+0x1)or MyLevel<=(0x27*0x1+0x14)then
Mon=((OwO[7]("GWzYzRzqYt",(0xc0),4)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x59d6) end
LevelQuest=(0x26-0x24);
NameQuest=((OwO[7]("DDXbcDRRbWbDtVRfzcWbRs",(0x46),3)));
NameMon=((OwO[7]("VGVXVVYXeY",(0xf),2)));
CFrameQuest=CFrame.new(-(1141.07483+0x1-0x1),(4.10001802+0x1-0x1),(3831.5498+0x1-0x1),(0.965929627+0x0),-(0x61-0x61),-(0.258804798+0x1-0x1),((0+0x258)-0x258),(0x251-0x250),-(0x0-0x0),
(0.258804798+0x1-0x1),(0x2cb-0x2cb),(0.965929627+0x0));
if(((2635*1257+1)%24)==0x17)then end
CFrameMon=CFrame.new(-(1140.083740234375+0x0),(14.809885025024414+0x1-0x1),(4322.92138671875*1.0));
elseif MyLevel==((60+0xa7)-0xa7)or MyLevel<=(0x25*0x2+0x0)then
Mon=((OwO[7]("bRbYbczDzebbWcGGGqGceWRsGz",(0xb6),6)));
if OwO[6](OwO[10][3])~=1397065489 then error(0xf34f) end
LevelQuest=((1+0x21f)-0x21f);
if(((562*1278+5)%75)>=0x4b)then end
NameQuest=((OwO[7]("RsezeXcRRDAesfAsDbsqAY",(0x74),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0xf8a1) end
NameMon=((OwO[7]("fAWDtetYbcYfRebszVVeVtYGeX",(0x14),2)));
if(((863*3781+3)%89)==0x4b)then end
CFrameQuest=CFrame.new((894.488647+0x1-0x1),(5.14000702*1.0),(4392.43359*1.0),(0.819155693+0x0),-(0x0-0x0),-(0.573571265+0x1-0x1),((0+0x190)-0x190),(0x25-0x24),-(0x0-0x0),
(0.573571265+0x1-0x1),((0+0x202)-0x202),(0.819155693+0x1-0x1));
CFrameMon=CFrame.new((924.7998046875+0x1-0x1),(6.44867467880249+0x0),(4481.5859375+0x1-0x1));
elseif MyLevel==(0x14e-0x103)or MyLevel<=(0x2c*0x2+0x1)then
Mon=((OwO[7]("AWDVqtfGXGXtzbtDXGXsXfXVXYWs",(0xbb),5)));
LevelQuest=(0x16-0x14);
if OwO[6](OwO[10][1])~=2307926948 then error(0xac72) end
NameQuest=((OwO[7]("feWWtYWDzRtsbVzeztVGRX",(0x24),2)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x7237) end
NameMon=((OwO[7]("bXRWRRcGeWcYRVDVqeDRDcfVXsWR",(0xee),1)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x68b6) end
CFrameQuest=CFrame.new((894.488647+0x1-0x1),(5.14000702+0x1-0x1),(4392.43359*1.0),(0.819155693+0x0),-(0x378-0x378),-(0.573571265+0x0),((0+0x1a)-0x1a),(0x165-0x164),-((0+0x36b)-0x36b),
(0.573571265+0x0),(0xdf-0xdf),(0.819155693*1.0));
if OwO[6](OwO[10][4])~=1392458129 then error(0x2280) end
CFrameMon=CFrame.new((1608.2822265625*1.0),(8.614224433898926*1.0),(4371.00732421875+0x0));
elseif MyLevel==((90+0x40)-0x40)or MyLevel<=(0x21*0x3+0x0)then
Mon=((OwO[7]("GtetezcXDbGtsqszsAsAAV",(0x16),5)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x22ea) end
LevelQuest=(0x29c-0x29b);
NameQuest=((OwO[7]("GRcRcceVRqcDescVcV",(0x91),5)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xafcd) end
NameMon=((OwO[7]("AVDVfbfRbffVWVzbbRbRVY",(0x5d),1)));
if(((836*1154+2)%24)==0x4)then end
CFrameQuest=CFrame.new((1389.74451*1.0),(88.1519318+0x1-0x1),-(1298.90796*1.0),-(0.342042685+0x0),(0x1ca-0x1ca),(0.939684391*1.0),(0x345-0x345),(0x15-0x14),(0x0-0x0),
-(0.939684391+0x1-0x1),(0x2ba-0x2ba),-(0.342042685*1.0));
CFrameMon=CFrame.new((1354.347900390625+0x1-0x1),(87.27277374267578+0x0),-(1393.946533203125+0x1-0x1));
elseif MyLevel==(0x395-0x331)or MyLevel<=(0xd7b-0xd04)then
Mon=((OwO[7]("sADAfefqtVWqWq",(0x63),1)));
LevelQuest=(0x2*0x1+0x0);
NameQuest=((OwO[7]("DsqzXeXfWAXsfAWbbV",(0x5f),2)));
NameMon=((OwO[7]("fWqAXXqsXAfsfz",(0x61),4)));
if(((1199*1922+6)%46)==0x12)then end
CFrameQuest=CFrame.new((1389.74451+0x0),(88.1519318+0x1-0x1),-(1298.90796+0x0),-(0.342042685*1.0),((0+0x146)-0x146),(0.939684391+0x1-0x1),(0x8-0x8),(0x10-0xf),(0xdb-0xdb),
-(0.939684391+0x0),((0+0x1d3)-0x1d3),-(0.342042685+0x1-0x1));
if OwO[6](OwO[10][3])~=1397065489 then error(0x607e) end
CFrameMon=CFrame.new((1201.6412353515625+0x0),(144.57958984375*1.0),-(1550.0670166015625*1.0));
elseif MyLevel==(0x1a*0x4+0x10)or MyLevel<=(0xdf8-0xd63)then
Mon=((OwO[7]("escVcXebYsAAsbDfDRAs",(0x6d),6)) .. (OwO[7]("cbcXcYAVAAszAYefXt",(0x6d),6)));
LevelQuest=(0x17f-0x17e);
if(((370*3712+1)%68)==0x1b)then end
NameQuest=((OwO[7]("VctXtGbsbbVqVWVXVAVeGWRs",(0xe),2)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x138b) end
NameMon=((OwO[7]("sAcAAXARAs",(0x1b),4)) .. (OwO[7]("qqsbAbcecq",(0x1b),4)) .. (OwO[7]("eVXbseAGAs",(0x1b),4)) .. (OwO[7]("cVAfAbcA",(0x1b),4)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x401a) end
CFrameQuest=CFrame.new(-(5039.58643+0x1-0x1),(27.3500385*1.0),(4324.68018+0x0),(0xe5-0xe5),(0x0-0x0),-(0x11-0x10),((0+0x141)-0x141),(0x4-0x3),(0x0-0x0),(0x44-0x43),(0x0-0x0),(0x1ba-0x1ba));
CFrameMon=CFrame.new(-(4881.23095703125*1.0),(22.65204429626465*1.0),(4273.75244140625+0x0));
elseif MyLevel==(0xde-0x48)or MyLevel<=((174+0x275)-0x275)then
Mon=((OwO[7]("bzYGVRWsbGVVVeVzRYGq",(0x73),5)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xa875) end
LevelQuest=(0x82-0x81);
if(((1483*2855+3)%30)==0x1)then end
NameQuest=((OwO[7]("RceDccDDARsAAzAY",(0x9a),5)));
NameMon=((OwO[7]("zGVeYVYtGYessVGbRRcG",(0xed),2)));
CFrameQuest=CFrame.new(-(4839.53027*1.0),(716.368591*1.0),-(2619.44165+0x0),(0.866007268+0x1-0x1),(0x0-0x0),(0.500031412+0x1-0x1),(0x0-0x0),((1+0x1d3)-0x1d3),(0x0-0x0),
-(0.500031412+0x1-0x1),(0x2fb-0x2fb),(0.866007268+0x0));
if OwO[6](OwO[10][3])~=1397065489 then error(0xf962) end
CFrameMon=CFrame.new(-(4953.20703125+0x0),(295.74420166015625+0x1-0x1),-(2899.22900390625+0x0));
elseif MyLevel==((175+0x375)-0x375)or MyLevel<=((189+0x286)-0x286)then
Mon=((OwO[7]("DDXWqeXWfctVVeWVWVtDVW",(0x52),2)));
LevelQuest=(0x3c-0x3a);
NameQuest=((OwO[7]("fGXzqAWRXefqfVfe",(0x67),4)));
if(((2824*251+3)%88)==0x17)then end
NameMon=((OwO[7]("ttWqbYbqbVtcfYVcYcYtzq",(0xdc),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0xe697) end
CFrameQuest=CFrame.new(-(4839.53027*1.0),(716.368591+0x1-0x1),-(2619.44165+0x1-0x1),(0.866007268+0x1-0x1),((0+0x8f)-0x8f),(0.500031412+0x1-0x1),((0+0x2a4)-0x2a4),(0x141-0x140),(0x34d-0x34d),
-(0.500031412*1.0),(0xf3-0xf3),(0.866007268+0x0));
CFrameMon=CFrame.new(-(5259.8447265625+0x1-0x1),(391.3976745605469*1.0),-(2229.035400390625+0x1-0x1));
elseif MyLevel==(0x19*0x7+0xf)or MyLevel<=(0x152-0x81)then
Mon=((OwO[7]("XGDcqRqbqsXtffXR",(0x54),4)));
if(((3422*686+3)%80)==0x4e)then end
LevelQuest=(0x24a-0x249);
if(((2027*1811+2)%44)==0xa)then end
NameQuest=((OwO[7]("bVVfYRYDVzVRVfYteqGDRsGVGV",(0x73),5)));
NameMon=((OwO[7]("YbztYYVGYYYcYYYs",(0x6c),5)));
CFrameQuest=CFrame.new((5308.93115+0x1-0x1),(1.65517521+0x1-0x1),(475.120514+0x1-0x1),-(0.0894274712+0x0),-(5.00292918e-9*1.0),
-(0.995993316+0x0),(1.60817859e-9*1.0),(0x21b-0x21a),-(5.16744869e-9+0x1-0x1),(0.995993316*1.0),-(2.06384709e-9+0x1-0x1),
-(0.0894274712*1.0));
if(((631*825+3)%18)==0xb)then end
CFrameMon=CFrame.new((5098.9736328125*1.0),-(0.3204058110713959+0x1-0x1),(474.2373352050781+0x0));
elseif MyLevel==(0x24*0x5+0x1e)or MyLevel<=(0x304-0x20b)then
Mon=((OwO[7]("csAWAWsVqe",(0xba),2)) .. (OwO[7]("XWcVccAGAA",(0xba),2)) .. (OwO[7]("ctcVAYAzDD",(0xba),2)) .. (OwO[7]("cDsWsX",(0xba),2)));
if(((3741*2671+2)%59)==0xa)then end
LevelQuest=(0x25a-0x258);
NameQuest=((OwO[7]("tfWVWDbRbWbDYVYbeGRRceefcf",(0x91),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x9d51) end
NameMon=((OwO[7]("YbbAbbbXbf",(0xe6),5)) .. (OwO[7]("bWbWzqzbXb",(0xe6),5)) .. (OwO[7]("VXzqbtzbbc",(0xe6),5)) .. (OwO[7]("zDbGzG",(0xe6),5)));
CFrameQuest=CFrame.new((5308.93115+0x1-0x1),(1.65517521+0x1-0x1),(475.120514+0x0),-(0.0894274712+0x1-0x1),-(5.00292918e-9*1.0),
-(0.995993316*1.0),(1.60817859e-9*1.0),((1+0x8c)-0x8c),-(5.16744869e-9+0x1-0x1),(0.995993316+0x0),-(2.06384709e-9+0x1-0x1),
-(0.0894274712*1.0));
CFrameMon=CFrame.new((5654.5634765625*1.0),(15.633401870727539+0x1-0x1),(866.2991943359375*1.0));
elseif MyLevel==((250+0x178)-0x178)or MyLevel<=(0x17*0xb+0x15)then
Mon=((OwO[7]("fXqeXYfWzGWVWffzfeWGWYWR",(0x60),4)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x465e) end
LevelQuest=(0x117-0x116);
if(((348*3772+6)%14)>=0xe)then end
NameQuest=((OwO[7]("qzsAsAAWsRsbAfsbqtAeDsqXDfqc",(0xa3),5)));
NameMon=((OwO[7]("RseYcbcWcRsfDWWXDVDYDVXG",(0x9c),2)));
if(((2398*384+6)%12)==0x9)then end
CFrameQuest=CFrame.new(-(1580.04663+0x1-0x1),(6.35000277+0x0),-(2986.47534*1.0),-(0.515037298+0x1-0x1),(0x2e9-0x2e9),-(0.857167721+0x1-0x1),(0x1ad-0x1ad),(0x2f5-0x2f4),(0x1b8-0x1b8),
(0.857167721*1.0),(0x318-0x318),-(0.515037298*1.0));
if OwO[6](OwO[10][3])~=1397065489 then error(0xf774) end
CFrameMon=CFrame.new(-(1820.21484375+0x1-0x1),(51.68385696411133+0x0),-(2740.6650390625+0x0));
elseif MyLevel==(0x290-0x17d)or MyLevel<=(0x2d8d-0x2c62)then
Mon=((OwO[7]("YqzqVqYfYfYDYXYeYA",(0xc2),4)));
if(((1875*1247+4)%44)>=0x2c)then end
LevelQuest=(0x2c-0x2a);
NameQuest=((OwO[7]("GtGceXRYAWeseAAtcAAtADsGsAXq",(0xa6),2)));
NameMon=((OwO[7]("zzzqVfYcYeGVRXGAcG",(0xf9),2)));
if(((3716*1092+2)%97)>=0x61)then end
CFrameQuest=CFrame.new(-(1580.04663*1.0),(6.35000277+0x0),-(2986.47534+0x0),-(0.515037298+0x0),((0+0x166)-0x166),-(0.857167721+0x0),(0x0-0x0),((1+0x2e9)-0x2e9),(0x150-0x150),
(0.857167721+0x1-0x1),(0xf9-0xf9),-(0.515037298*1.0));
if OwO[6](OwO[10][4])~=1392458129 then error(0xc5bd) end
CFrameMon=CFrame.new(-(1292.838134765625*1.0),(56.380882263183594*1.0),-(3339.031494140625+0x1-0x1));
elseif MyLevel==((300+0x2bc)-0x2bc)or MyLevel<=(0x213-0xcf)then
Mon=((OwO[7]("XcWeWAzb",(0xdb),5)) .. (OwO[7]("tWWWtWbb",(0xdb),5)) .. (OwO[7]("VVfXWqzf",(0xdb),5)) .. (OwO[7]("WWWeWzbq",(0xdb),5)));
LevelQuest=(0x1b0-0x1af);
NameQuest=((OwO[7]("XbtDRRAWbDtYtfscVzDs",(0xc6),3)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x38d4) end
NameMon=((OwO[7]("WqfGfeWWfAtb",(0x78),4)) .. (OwO[7]("XeXGVVtGWfWR",(0x78),4)) .. (OwO[7]("fGfGWffR",(0x78),4)));
if(((1520*2197+5)%32)==0x9)then end
CFrameQuest=CFrame.new(-(5313.37012*1.0),(10.9500084+0x0),(8515.29395*1.0),-(0.499959469+0x0),(0x0-0x0),(0.866048813+0x0),(0x0-0x0),(0x290-0x28f),(0x10a-0x10a),
-(0.866048813*1.0),(0x0-0x0),-(0.499959469+0x1-0x1));
if(((2351*672+5)%57)>=0x39)then end
CFrameMon=CFrame.new(-(5411.16455078125*1.0),(11.081554412841797+0x1-0x1),(8454.29296875+0x1-0x1));
elseif MyLevel==(0xdf7-0xcb2)or MyLevel<=(0x3a2-0x22c)then
Mon=((OwO[7]("XfDeDAqbDDXVqeqGzVWGfXXA",(0x4a),4)));
LevelQuest=(0x2a-0x28);
NameQuest=((OwO[7]("fttetqtGttfDtRWAtztY",(0x4f),5)));
if(((1324*3061+2)%69)>=0x45)then end
NameMon=((OwO[7]("fAesqADeRXXfztWtfzVbzYtb",(0x1f),3)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x1117) end
CFrameQuest=CFrame.new(-(5313.37012*1.0),(10.9500084+0x1-0x1),(8515.29395+0x0),-(0.499959469+0x0),(0x0-0x0),(0.866048813+0x0),(0x27f-0x27f),((1+0x49)-0x49),(0x15-0x15),
-(0.866048813+0x1-0x1),(0x105-0x105),-(0.499959469+0x0));
CFrameMon=CFrame.new(-(5802.8681640625*1.0),(86.26241302490234*1.0),(8828.859375+0x0));
elseif MyLevel==(0x7b*0x2+0x81)or MyLevel<=(0x27f-0xf0)then
Mon=((OwO[7]("cXcVcRAcsbAAAcRsqbqXXzXRfsfAXW",(0x3b),6)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x2191) end
LevelQuest=((1+0x13f)-0x13f);
NameQuest=((OwO[7]("GfGRGbRsGWeGebcRcssfsXcV",(0x87),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x393d) end
NameMon=((OwO[7]("WeXsYqqXDWezsbGsRcYsGqAfXWczYz",(0xee),3)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x985c) end
CFrameQuest=CFrame.new((61122.65234375+0x0),(18.497442245483+0x0),(1569.3997802734*1.0));
if(((1111*2678+1)%97)==0x52)then end
CFrameMon=CFrame.new((60878.30078125+0x0),(18.482830047607422*1.0),(1543.7574462890625+0x0));
if(((3343*2707+6)%25)>=0x19)then end
if _G.Settings.Main[((OwO[7]("qYAGADsGWAXcqzDRqt",(0x34),4)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x10*0x271+0x0)then
(game:GetService(((OwO[7]("bqYzYtReGXcqeDcVsX",(0xd5),1)) .. (OwO[7]("YRbtYYRRRccseGeY",(0xd5),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("eAczcfAzccAXAsqsszssqWDRqbXYXf",(0x85),2))),Vector3.new(
(61163.8515625*1.0),(11.6796875+0x0),(1819.7841796875+0x0)));
end
elseif MyLevel==(0x8*0x32+0x0)or MyLevel<=(0x2*0xe0+0x1)then
Mon=((OwO[7]("sqDzXAfe",(0x59),1)) .. (OwO[7]("qbDsffzW",(0x59),1)) .. (OwO[7]("seDtfWfq",(0x59),1)) .. (OwO[7]("qGDWfcfs",(0x59),1)));
LevelQuest=(0x136-0x134);
NameQuest=((OwO[7]("sqDYqAqtfDXGfAfYWtfqtXze",(0x58),2)));
NameMon=((OwO[7]("qVAeDzDfffXDXAYz",(0x42),1)) .. (OwO[7]("qtAAqcDbfsXfXVte",(0x42),1)));
CFrameQuest=CFrame.new((61122.65234375+0x1-0x1),(18.497442245483+0x0),(1569.3997802734*1.0));
if(((727*2742+4)%54)>=0x36)then end
CFrameMon=CFrame.new((61922.6328125+0x0),(18.482830047607422+0x1-0x1),(1493.934326171875+0x0));
if _G.Settings.Main[((OwO[7]("ssDADWqAcXAcDcqzDR",(0xb0),5)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x34)-0x34)then
(game:GetService(((OwO[7]("fbWVtXzfztzb",(0x5b),5)) .. (OwO[7]("WYtYWzzRVRbt",(0x5b),5)) .. (OwO[7]("WRtfWfzezq",(0x5b),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("GRRWGDeWRGRseesecWceAqAVsfDbsD",(0xa8),2))),Vector3.new(
(61163.8515625*1.0),(11.6796875+0x0),(1819.7841796875*1.0)));
end
elseif MyLevel==(0xc9*0x2+0x30)or MyLevel<=(0x1e*0xf+0x18)then
Mon=((OwO[7]("esGGGXAVesqcRqeXctcseG",(0x89),5)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xafdf) end
LevelQuest=((1+0x14d)-0x14d);
NameQuest=((OwO[7]("VtbGVqbAGbRqstGbcssDsssz",(0xc2),1)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x27b0) end
NameMon=((OwO[7]("eVGtRtszGDDVAbRccbeGcc",(0xe9),4)));
if(((62*134+6)%27)>=0x1b)then end
CFrameQuest=CFrame.new(-(4721.88867*1.0),(843.874695*1.0),-(1949.96643+0x1-0x1),(0.996191859+0x0),-((0+0xaf)-0xaf),-(0.0871884301*1.0),((0+0x7b)-0x7b),(0x262-0x261),-(0x1f1-0x1f1),
(0.0871884301*1.0),(0x102-0x102),(0.996191859+0x0));
if OwO[6](OwO[10][4])~=1392458129 then error(0x9470) end
CFrameMon=CFrame.new(-(4710.04296875*1.0),(845.2769775390625*1.0),-(1927.3079833984375+0x0));
if(((3661*179+3)%84)==0x47)then end
if _G.Settings.Main[((OwO[7]("fetctzzcXYzAVAYWRD",(0x97),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xb3*0x2+0x25aa)then
(game:GetService(((OwO[7]("stsqDADeDX",(0x69),6)) .. (OwO[7]("ADsGqXDVqf",(0x69),6)) .. (OwO[7]("AcDzDcqRDf",(0x69),6)) .. (OwO[7]("Deqz",(0x69),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("DfDGqAqGfWfsWXXXtGbXtczbzRzVVA",(0xfd),6))),Vector3.new(
-(4607.82275+0x0),(872.54248*1.0),-(1667.55688+0x1-0x1)));
end
elseif MyLevel==(0x36b-0x190)or MyLevel<=(0x126c-0x1060)then
Mon=((OwO[7]("RbGbRXGGRYRq",(0xe3),4)));
LevelQuest=(0x28d-0x28b);
if(((1832*2667+4)%57)>=0x39)then end
NameQuest=((OwO[7]("RXsssXsRqYqWbbtRWDWctWbX",(0x2f),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0xacda) end
NameMon=((OwO[7]("zcVsVtRfRGRG",(0xfa),5)));
CFrameQuest=CFrame.new(-(7859.09814+0x0),(5544.19043*1.0),-(381.476196+0x1-0x1),-(0.422592998+0x0),(0x0-0x0),(0.906319618*1.0),(0x0-0x0),(0xb8-0xb7),((0+0x322)-0x322),
-(0.906319618+0x0),(0x0-0x0),-(0.422592998+0x0));
CFrameMon=CFrame.new(-(7678.48974609375+0x1-0x1),(5566.40380859375+0x0),-(497.2156066894531+0x0));
if(((4021*3471+5)%56)==0x9)then end
if _G.Settings.Main[((OwO[7]("sYeGXcAqtctffWcbVz",(0x8e),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x2a7f-0x36f)then
(game:GetService(((OwO[7]("VYzRztzAVbVq",(0xb5),4)) .. (OwO[7]("zGbezDVbYezD",(0xb5),4)) .. (OwO[7]("bebAVWVfVG",(0xb5),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("tsefWzqRtAXXRzAcGAAXYzfGVAqfqb",(0x2c),3))),Vector3.new(
-(7894.6176757813+0x1-0x1),(5547.1416015625+0x1-0x1),-(380.29119873047*1.0)));
end
elseif MyLevel==(0x4dee-0x4be1)or MyLevel<=(0x45*0x2+0x19b)then
Mon=((OwO[7]("eARDRscVeVRsDtsWDtDGfG",(0xf4),1)));
LevelQuest=((1+0x22f)-0x22f);
NameQuest=((OwO[7]("RfsDsfsDqVqfbVtVWqWGttbY",(0x30),1)));
NameMon=((OwO[7]("fRzfbGbzYcWeeDGfRVcYes",(0xa7),1)));
CFrameQuest=CFrame.new(-(7906.81592+0x1-0x1),(5634.6626*1.0),-(1411.99194+0x0),(0x0-0x0),(0xa2-0xa2),-((1+0x2c0)-0x2c0),((0+0x28d)-0x28d),(0x346-0x345),((0+0x34a)-0x34a),(0x15a-0x159),(0x0-0x0),(0x0-0x0));
if(((396*909+4)%46)==0x0)then end
CFrameMon=CFrame.new(-(7624.25244140625*1.0),(5658.13330078125*1.0),-(1467.354248046875+0x0));
elseif MyLevel==((550+0x34a)-0x34a)or MyLevel<=(0x1fb0-0x1d40)then
Mon=((OwO[7]("cGeXRccGcWXtszcDAVststsAsb",(0x6),4)));
LevelQuest=(0x286-0x284);
if OwO[6](OwO[10][2])~=4189519857 then error(0x1bcb) end
NameQuest=((OwO[7]("tAWRWXzRWctGYcVfbWzYbDzW",(0x8b),4)));
NameMon=((OwO[7]("GAeXeteqeDcWszXqAesAAcsAXX",(0xa6),2)));
if OwO[6](OwO[10][3])~=1397065489 then error(0xe23a) end
CFrameQuest=CFrame.new(-(7906.81592*1.0),(5634.6626+0x0),-(1411.99194+0x0),((0+0x210)-0x210),(0x0-0x0),-(0x28-0x27),(0x39-0x39),(0x95-0x94),(0x51-0x51),(0x2a6-0x2a5),(0x1d-0x1d),(0x1e7-0x1e7));
CFrameMon=CFrame.new(-(7836.75341796875*1.0),(5645.6640625+0x0),-(1790.6236572265625+0x1-0x1));
elseif MyLevel==((625+0x17b)-0x17b)or MyLevel<=(0x237e-0x20f5)then
Mon=((OwO[7]("AXfcXfXAtVtqfRYAYVVXVbGAGD",(0x6b),1)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x5af3) end
LevelQuest=((1+0x275)-0x275);
NameQuest=((OwO[7]("RVeAAtAYDGDDDcfctRWDWctWbX",(0x22),1)));
NameMon=((OwO[7]("bAtYtftVbWttRfVVzWbDVbzVVe",(0x8f),4)));
CFrameQuest=CFrame.new((5259.81982+0x0),(37.3500175*1.0),(4050.0293*1.0),(0.087131381*1.0),(0x0-0x0),(0.996196866*1.0),(0x34-0x34),(0x12-0x11),(0x2c3-0x2c3),
-(0.996196866+0x1-0x1),((0+0x33d)-0x33d),(0.087131381*1.0));
if OwO[6](OwO[10][1])~=2307926948 then error(0x9448) end
CFrameMon=CFrame.new((5551.02197265625*1.0),(78.90135192871094*1.0),(3930.412841796875+0x0));
elseif MyLevel>=((650+0x2b1)-0x2b1)then
Mon=((OwO[7]("YVGWRfGzRXeVAcqzetcDcDAzsYqG",(0xb9),2)));
if(((395*1944+6)%41)==0xa)then end
LevelQuest=((2+0x29e)-0x29e);
if(((1131*1574+2)%59)>=0x3b)then end
NameQuest=((OwO[7]("tYtqtezttGzDVWVtYqGWRWRzYz",(0xc8),6)));
NameMon=((OwO[7]("DAqGXYqcXVfAbfVcfRtbtbtcbsVD",(0x43),2)));
CFrameQuest=CFrame.new((5259.81982+0x1-0x1),(37.3500175+0x1-0x1),(4050.0293+0x1-0x1),(0.087131381*1.0),(0x0-0x0),(0.996196866*1.0),(0x106-0x106),((1+0x352)-0x352),(0x208-0x208),
-(0.996196866*1.0),((0+0x213)-0x213),(0.087131381*1.0));
CFrameMon=CFrame.new((5441.95166015625*1.0),(42.50205993652344+0x0),(4950.09375+0x0));
end
elseif World2 then
if MyLevel==(0x10*0x2b+0xc)or MyLevel<=(0x450-0x17c)then
Mon=((OwO[7]("cGqRqRzRARAe",(0x10),3)));
if(((438*3053+6)%43)==0x1d)then end
LevelQuest=(0x13e-0x13d);
NameQuest=((OwO[7]("zYYcRRGDstGbcssDsssz",(0xdc),1)));
NameMon=((OwO[7]("YqYcGtRfRWGA",(0xbd),6)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xed09) end
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966*1.0),(1836.18188*1.0),-(0.22495985+0x1-0x1),((0+0x257)-0x257),-(0.974368095*1.0),(0x0-0x0),(0xa2-0xa1),(0x0-0x0),
(0.974368095+0x1-0x1),(0x209-0x209),-(0.22495985+0x1-0x1));
if(((1019*3056+5)%76)>=0x4c)then end
CFrameMon=CFrame.new(-(728.3267211914062+0x1-0x1),(52.779319763183594*1.0),(2345.7705078125*1.0));
elseif MyLevel==(0x43*0x2+0x24f)or MyLevel<=(0x8f*0x2+0x1e8)then
Mon=((OwO[7]("stqbqVfbXqtttftfbq",(0x54),1)));
LevelQuest=(0x12-0x10);
NameQuest=((OwO[7]("tsffWtWAVfbVWYtAtttY",(0x7a),4)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x8761) end
NameMon=((OwO[7]("escVcbseARqfqtqYXf",(0x12),1)));
CFrameQuest=CFrame.new(-(429.543518+0x0),(71.7699966*1.0),(1836.18188*1.0),-(0.22495985+0x1-0x1),(0x5b-0x5b),-(0.974368095+0x1-0x1),(0x292-0x292),(0x1c0-0x1bf),((0+0x17e)-0x17e),
(0.974368095*1.0),(0x267-0x267),-(0.22495985+0x1-0x1));
CFrameMon=CFrame.new(-(1004.3244018554688+0x0),(80.15886688232422*1.0),(1424.619384765625+0x1-0x1));
elseif MyLevel==(0x1531-0x122a)or MyLevel<=(0xab*0x2+0x1c9)then
Mon=((OwO[7]("AeDWsGqWqWDWccfWXDWsfW",(0x38),6)));
LevelQuest=(0x239-0x238);
if OwO[6](OwO[10][4])~=1392458129 then error(0x6abd) end
NameQuest=((OwO[7]("AfXqfqfVbVWXfcXDfcff",(0xbe),5)));
if(((1958*634+2)%29)>=0x1d)then end
NameMon=((OwO[7]("scqWDtffzAWRfqXffffRXq",(0xba),5)));
CFrameQuest=CFrame.new((638.43811*1.0),(71.769989+0x0),(918.282898*1.0),(0.139203906+0x1-0x1),((0+0x272)-0x272),(0.99026376*1.0),((0+0x89)-0x89),(0x2d3-0x2d2),((0+0x1d0)-0x1d0),-(0.99026376+0x0),
((0+0x85)-0x85),(0.139203906+0x0));
CFrameMon=CFrame.new((1068.664306640625+0x1-0x1),(137.61428833007812+0x1-0x1),(1322.1060791015625+0x0));
elseif MyLevel==((800+0x11a)-0x11a)or MyLevel<=((874+0x340)-0x340)then
Mon=((OwO[7]("fDtbtftcWttctqVtftbRzczfzW",(0x52),5)));
NameQuest=((OwO[7]("DRsYAYqDeDAGDtqVDtqR",(0xaa),5)));
LevelQuest=((2+0x2d3)-0x2d3);
if(((2623*52+1)%11)>=0xb)then end
NameMon=((OwO[7]("eAcActcYsRscDzeqsfXfXRtsWG",(0x8),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x6cb4) end
CFrameQuest=CFrame.new((632.698608*1.0),(73.1055908*1.0),(918.666321*1.0),-(0.0319722369*1.0),(8.96074881e-10+0x1-0x1),
-(0.999488771+0x0),(1.36326533e-10+0x1-0x1),(0x346-0x345),(8.92172336e-10*1.0),(0.999488771*1.0),-(1.07732087e-10+0x1-0x1),
-(0.0319722369+0x1-0x1));
CFrameMon=CFrame.new((73.07867431640625*1.0),(81.86344146728516+0x0),-(27.470672607421875*1.0));
elseif MyLevel==(0x854d-0x81e2)or MyLevel<=(0x17*0x27+0x2)then
Mon=((OwO[7]("cRRXRAGWGVGXAWRtcz",(0x4),5)) .. (OwO[7]("RfGbReGDGVGbGAec",(0x4),5)));
if(((3075*281+1)%15)>=0xf)then end
LevelQuest=(0x2b-0x2a);
if OwO[6](OwO[10][2])~=4189519857 then error(0x1b00) end
NameQuest=((OwO[7]("AbAefbDqfGqXWsqYtffeAzcs",(0x96),3)));
NameMon=((OwO[7]("eDcWAbcAcf",(0x93),6)) .. (OwO[7]("ezcWRDYcAR",(0x93),6)) .. (OwO[7]("efcYcYAqsR",(0x93),6)) .. (OwO[7]("AqsW",(0x93),6)));
if(((2749*3114+4)%12)==0xb)then end
CFrameQuest=CFrame.new(-(2440.79639*1.0),(71.7140732+0x1-0x1),-(3216.06812+0x1-0x1),(0.866007268+0x1-0x1),((0+0x217)-0x217),(0.500031412*1.0),(0x308-0x308),((1+0x33)-0x33),(0x1b2-0x1b2),
-(0.500031412+0x1-0x1),(0x2cf-0x2cf),(0.866007268+0x1-0x1));
if(((2225*1239+6)%47)==0x16)then end
CFrameMon=CFrame.new(-(2821.372314453125*1.0),(75.89727783203125+0x0),-(3070.089111328125+0x0));
elseif MyLevel==(0x471-0xed)or MyLevel<=(0x17c*0x2+0xbd)then
Mon=((OwO[7]("YXYAGcYqGeeXAzDqcfeqcccRsfDA",(0xbf),2)));
LevelQuest=(0x2*0x1+0x0);
if(((1761*222+5)%35)==0x10)then end
NameQuest=((OwO[7]("GbADsVsfDeAqDAqDXWfbXAXf",(0x43),6)));
NameMon=((OwO[7]("qYsVAVsGAXADGGDVAtDqDGqGqqqs",(0xa1),5)));
CFrameQuest=CFrame.new(-(2440.79639+0x0),(71.7140732+0x0),-(3216.06812*1.0),(0.866007268+0x1-0x1),(0x0-0x0),(0.500031412+0x1-0x1),(0x2c0-0x2c0),(0x38-0x37),(0x2f8-0x2f8),
-(0.500031412+0x1-0x1),(0x1bd-0x1bd),(0.866007268+0x0));
CFrameMon=CFrame.new(-(1861.2310791015625*1.0),(80.17658233642578*1.0),-(3254.697509765625+0x1-0x1));
elseif MyLevel==(0x16a*0x2+0xe2)or MyLevel<=(0x191*0x2+0xac)then
Mon=((OwO[7]("esRsebcbcWcc",(0x3),4)));
LevelQuest=((1+0x302)-0x302);
NameQuest=((OwO[7]("WVfVfcfffRXGtcfWXffWWe",(0xc0),5)));
NameMon=((OwO[7]("qRqAXeXVXcWY",(0x77),2)));
CFrameQuest=CFrame.new(-(5497.06152+0x0),(47.5923004+0x1-0x1),-(795.237061+0x1-0x1),-(0.29242146+0x0),(0x4d-0x4d),-(0.95628953+0x1-0x1),(0x53-0x53),(0xd3-0xd2),(0x60-0x60),
(0.95628953+0x1-0x1),(0x1a8-0x1a8),-(0.29242146+0x0));
if(((2920*535+2)%76)>=0x4c)then end
CFrameMon=CFrame.new(-(5657.77685546875+0x0),(78.96973419189453*1.0),-(928.68701171875+0x1-0x1));
elseif MyLevel==((975+0x2b9)-0x2b9)or MyLevel<=(0x161*0x2+0x125)then
Mon=((OwO[7]("qXAWAsDsqtDzqf",(0x2b),5)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x5028) end
LevelQuest=(0x1a1-0x19f);
NameQuest=((OwO[7]("XbtbtztYtcWefstAWttXtb",(0x4f),5)));
NameMon=((OwO[7]("RDtDqAcAsebcAc",(0x51),3)));
CFrameQuest=CFrame.new(-(5497.06152*1.0),(47.5923004+0x0),-(795.237061*1.0),-(0.29242146*1.0),((0+0x9f)-0x9f),-(0.95628953+0x0),(0x0-0x0),(0x2-0x1),(0x17c-0x17c),
(0.95628953+0x1-0x1),(0x31a-0x31a),-(0.29242146*1.0));
CFrameMon=CFrame.new(-(6037.66796875+0x0),(32.18463897705078*1.0),-(1340.6597900390625+0x1-0x1));
elseif MyLevel==(0x5a4-0x1bc)or MyLevel<=(0x5fa-0x1e1)then
Mon=((OwO[7]("tAtGAVDWRfRsbGVWAbqXcqRR",(0x53),3)));
LevelQuest=(0xe-0xd);
if OwO[6](OwO[10][4])~=1392458129 then error(0xf987) end
NameQuest=((OwO[7]("VYVGYXzD",(0xec),6)) .. (OwO[7]("zDVDYfzG",(0xec),6)) .. (OwO[7]("zDVWVtYq",(0xec),6)) .. (OwO[7]("VtzDYYzA",(0xec),6)) .. (OwO[7]("Yq",(0xec),6)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x93a1) end
NameMon=((OwO[7]("qtqtqzDXcbAzqADbDYqzDYXs",(0x2e),5)));
if(((3709*997+5)%87)==0x20)then end
CFrameQuest=CFrame.new((609.858826*1.0),(400.119904*1.0),-(5372.25928+0x0),-(0.374604106+0x1-0x1),(0xa5-0xa5),(0.92718488+0x0),(0x48-0x48),(0x1da-0x1d9),(0x0-0x0),
-(0.92718488+0x0),(0x0-0x0),-(0.374604106*1.0));
if(((2526*2359+4)%34)>=0x22)then end
CFrameMon=CFrame.new((549.1473388671875*1.0),(427.3870544433594+0x1-0x1),-(5563.69873046875+0x1-0x1));
elseif MyLevel==(0x613-0x1f9)or MyLevel<=(0x4e6-0x9b)then
Mon=((OwO[7]("YfYYYeGARzGsGAzDcRczAssXsbAc",(0x83),6)));
LevelQuest=(0x16-0x14);
NameQuest=((OwO[7]("tRXRXcfV",(0xc9),5)) .. (OwO[7]("WYXGffXq",(0xc9),5)) .. (OwO[7]("fDXVXsXq",(0xc9),5)) .. (OwO[7]("tcfWXffW",(0xc9),5)) .. (OwO[7]("fD",(0xc9),5)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x535d) end
NameMon=((OwO[7]("qXDtDtDWqVDDbzftXDXWXYfzfbfV",(0x43),4)));
CFrameQuest=CFrame.new((609.858826*1.0),(400.119904*1.0),-(5372.25928+0x1-0x1),-(0.374604106*1.0),(0xd1-0xd1),(0.92718488*1.0),((0+0x1e7)-0x1e7),(0x1b7-0x1b6),(0x0-0x0),
-(0.92718488+0x1-0x1),(0x1a5-0x1a5),-(0.374604106+0x1-0x1));
if OwO[6](OwO[10][3])~=1397065489 then error(0x1f31) end
CFrameMon=CFrame.new((1142.7451171875+0x1-0x1),(475.6398010253906+0x0),-(5199.41650390625+0x1-0x1));
elseif MyLevel==(0x6f6-0x2aa)or MyLevel<=(0x9*0x2+0x452)then
Mon=((OwO[7]("RVcVcVqfRscDeeeecXscszsYsYAYsz",(0x91),5)));
LevelQuest=((1+0x2e9)-0x2e9);
if OwO[6](OwO[10][4])~=1392458129 then error(0x907f) end
NameQuest=((OwO[7]("AtAcAVsqAbDfDRqYDeXzXAqc",(0x45),6)));
if(((2333*3484+4)%84)==0x43)then end
NameMon=((OwO[7]("zbYbYXWqzqYAVbVAYWRRRtRRRzGzGc",(0xf2),5)));
CFrameQuest=CFrame.new(-(6064.06885+0x0),(15.2422857+0x1-0x1),-(4902.97852*1.0),(0.453972578+0x0),-(0x2b2-0x2b2),-(0.891015649+0x1-0x1),(0xb7-0xb7),((1+0x135)-0x135),-(0x15-0x15),
(0.891015649+0x1-0x1),(0x288-0x288),(0.453972578+0x1-0x1));
CFrameMon=CFrame.new(-(5707.4716796875*1.0),(15.951709747314453*1.0),-(4513.39208984375*1.0));
elseif MyLevel==(0x1a4*0x2+0x11d)or MyLevel<=(0xef*0x2+0x2b8)then
Mon=((OwO[7]("VGYWYqYsGbRAesDceDcbcWczcqDs",(0xc3),2)));
LevelQuest=(0x303-0x301);
NameQuest=((OwO[7]("DeqWXYqDWRfAWbWVbttGbfVW",(0x4d),2)));
NameMon=((OwO[7]("eAGeGARzeteRqWAXcceqcbAWAfAt",(0xf0),4)));
if(((1904*3176+3)%42)>=0x2a)then end
CFrameQuest=CFrame.new(-(6064.06885*1.0),(15.2422857+0x0),-(4902.97852*1.0),(0.453972578+0x1-0x1),-(0x219-0x219),-(0.891015649+0x1-0x1),(0x40-0x40),(0x24-0x23),-(0x35b-0x35b),
(0.891015649+0x0),(0x0-0x0),(0.453972578*1.0));
if OwO[6](OwO[10][1])~=2307926948 then error(0xa50a) end
CFrameMon=CFrame.new(-(6341.36669921875+0x0),(15.951770782470703+0x0),-(5723.162109375+0x0));
elseif MyLevel==((1175+0x253)-0x253)or MyLevel<=(0x12bc-0xe0d)then
Mon=((OwO[7]("bGzeVYVczRtbYDRtRVRRGD",(0xb6),6)));
LevelQuest=(0x2ab-0x2aa);
if(((1950*1528+3)%66)==0x34)then end
NameQuest=((OwO[7]("WVtetbzAYqYVYVVXeRRDcceWcX",(0x92),1)));
if(((2393*3175+2)%62)==0x30)then end
NameMon=((OwO[7]("XfqWqfqXXfbYfDXGXGfffq",(0x4a),4)));
if(((134*2527+4)%27)==0x8)then end
CFrameQuest=CFrame.new(-(5428.03174*1.0),(15.0622921+0x1-0x1),-(5299.43457*1.0),-(0.882952213+0x0),(0x356-0x356),(0.469463557+0x0),((0+0x21a)-0x21a),(0x20-0x1f),(0x60-0x60),
-(0.469463557*1.0),(0x0-0x0),-(0.882952213+0x1-0x1));
if OwO[6](OwO[10][2])~=4189519857 then error(0xbc68) end
CFrameMon=CFrame.new(-(5449.6728515625+0x1-0x1),(76.65874481201172*1.0),-(5808.20068359375+0x0));
elseif MyLevel==(0x3840-0x3390)or MyLevel<=(0x6675-0x6194)then
Mon=((OwO[7]("YGXVbWbXDAGGeWezefAqWG",(0x13),3)));
if(((2433*1474+1)%28)>=0x1c)then end
LevelQuest=(0x24a-0x248);
if OwO[6](OwO[10][3])~=1397065489 then error(0x6a48) end
NameQuest=((OwO[7]("XbzAzeYDzsVGRXGWGccGezAXsW",(0xb0),1)));
if(((3808*1461+4)%96)>=0x60)then end
NameMon=((OwO[7]("ARcReRAtXRsDAeAVsAADDW",(0x11),4)));
if(((2741*256+1)%63)>=0x3f)then end
CFrameQuest=CFrame.new(-(5428.03174+0x1-0x1),(15.0622921*1.0),-(5299.43457+0x0),-(0.882952213+0x1-0x1),((0+0x271)-0x271),(0.469463557*1.0),(0x0-0x0),(0x338-0x337),(0x19f-0x19f),
-(0.469463557+0x1-0x1),(0x297-0x297),-(0.882952213+0x1-0x1));
CFrameMon=CFrame.new(-(5213.33154296875+0x1-0x1),(49.73788070678711+0x1-0x1),-(4701.451171875*1.0));
elseif MyLevel==(0x7ef4-0x7a12)or MyLevel<=(0x64b-0x151)then
Mon=((OwO[7]("WGfGfAfeVqzXtbtctGbXbAbbzt",(0x77),4)));
LevelQuest=(0x123-0x122);
NameQuest=((OwO[7]("XWAVADDtseXzDsqcXtfq",(0x86),2)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x3917) end
NameMon=((OwO[7]("tftYtzWRYVfYtzWDWfWqWzWqze",(0xcd),5)));
if OwO[6](OwO[10][1])~=2307926948 then error(0xa051) end
CFrameQuest=CFrame.new((1037.80127*1.0),(125.092171+0x0),(32911.6016*1.0));
if OwO[6](OwO[10][2])~=4189519857 then error(0x798d) end
CFrameMon=CFrame.new((1212.0111083984375+0x0),(150.79205322265625+0x0),(33059.24609375+0x0));
if(((1103*728+3)%28)==0x15)then end
if _G.Settings.Main[((OwO[7]("WYWRbfVtRXbGbezXGc",(0x2c),2)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xe6*0x2+0x2544)then
(game:GetService(((OwO[7]("fXzXzGYYVYVWRzRtcq",(0xb0),1)) .. (OwO[7]("WVVVzAYbYAVXRtGW",(0xb0),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("GWRbGsGDetReRDsWeDescbAeAWsWsz",(0xf0),4))),Vector3.new(
(923.21252441406*1.0),(126.9760055542*1.0),(32852.83203125+0x0)));
end
elseif MyLevel==(0xae51-0xa956)or MyLevel<=((1299+0xc4)-0xc4)then
Mon=((OwO[7]("YzGRRXGDReetetstqqcVAbAADG",(0xbd),2)));
LevelQuest=(0x2*0x1+0x0);
if(((3016*3806+2)%29)==0x1c)then end
NameQuest=((OwO[7]("AbDWfbXXtWWtWAbqzcft",(0x5b),1)));
if(((3081*1297+3)%70)==0x2)then end
NameMon=((OwO[7]("ARzzbDAcsbWfGeszRbeAzVztsq",(0x15),3)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x3106) end
CFrameQuest=CFrame.new((1037.80127+0x0),(125.092171+0x1-0x1),(32911.6016+0x0));
if(((1311*1844+2)%44)==0x1e)then end
CFrameMon=CFrame.new((919.4786376953125*1.0),(43.54401397705078+0x0),(32779.96875+0x0));
if _G.Settings.Main[((OwO[7]("RVebRAGeVsAzstsscW",(0x86),6)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x2747-0x37)then
(game:GetService(((OwO[7]("qVqWqefffRXXtYtszR",(0x4e),1)) .. (OwO[7]("AXAbqDfWXWXWtfWA",(0x4e),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("GcGReDeYeXAcsqscqqqXXzXcttttWV",(0xf9),1))),Vector3.new(
(923.21252441406*1.0),(126.9760055542+0x0),(32852.83203125*1.0)));
end
elseif MyLevel==((1300+0x140)-0x140)or MyLevel<=(0x26f*0x2+0x4e)then
Mon=((OwO[7]("fqXqftffVVtGfAtXWttDtWbz",(0x6e),4)));
LevelQuest=(0x11-0x10);
NameQuest=((OwO[7]("VYzYzczRYszDYtVeVDcz",(0xb6),4)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x44e2) end
NameMon=((OwO[7]("XtWzWttYVbfWbezDbqzbbXbc",(0xd6),5)));
if(((1583*1293+2)%96)>=0x60)then end
CFrameQuest=CFrame.new((968.80957+0x0),(125.092171+0x1-0x1),(33244.125+0x0));
if(((379*2242+2)%66)==0x3f)then end
CFrameMon=CFrame.new((919.4385375976562+0x0),(129.55599975585938+0x0),(33436.03515625*1.0));
if OwO[6](OwO[10][1])~=2307926948 then error(0x9dca) end
if _G.Settings.Main[((OwO[7]("XfbVzWYVWAcRRtRYcz",(0xb2),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x1123*0x2+0x4ca)then
(game:GetService(((OwO[7]("sDDAqVDqDRfDfcXtff",(0x38),5)) .. (OwO[7]("DGseqWDAqWfAfsfW",(0x38),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("fXteWsWAttWXWbXGWbtttVWXzXzGzs",(0xcd),5))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542*1.0),(32852.83203125+0x1-0x1)));
end
elseif MyLevel==((1325+0x26b)-0x26b)or MyLevel<=(0x12b*0x2+0x2ef)then
Mon=((OwO[7]("cXeXebeWqYAsccAXAWAssXAG",(0xff),4)));
LevelQuest=(0x22-0x20);
if(((2614*460+4)%91)>=0x5b)then end
NameQuest=((OwO[7]("XWqWqVqbfGqRXDXzXRzX",(0x51),4)));
if(((2504*2624+1)%23)==0x0)then end
NameMon=((OwO[7]("bttqbVzzzcVbzVtXGRGcRtGY",(0xc3),6)));
CFrameQuest=CFrame.new((968.80957+0x1-0x1),(125.092171+0x0),(33244.125+0x0));
CFrameMon=CFrame.new((1036.0179443359375+0x0),(181.4390411376953*1.0),(33315.7265625+0x0));
if _G.Settings.Main[((OwO[7]("WcfWfXXDYDfstRWYtq",(0x49),5)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x5a550-0x57e40)then
(game:GetService(((OwO[7]("zAzbVDYtYbYGYcGseY",(0xff),2)) .. (OwO[7]("VtVGYzVcYzYYRqRz",(0xff),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("AbsVAqsXDzsADXfbqXDqqVXAXbfbfY",(0x32),4))),Vector3.new(
(923.21252441406*1.0),(126.9760055542*1.0),(32852.83203125*1.0)));
end
elseif MyLevel==((1350+0x322)-0x322)or MyLevel<=(0x61d-0xbf)then
Mon=((OwO[7]("XYtfWtbRztzbfbVVbqzRzebAbsVs",(0xdb),5)));
if(((1415*536+6)%57)==0x17)then end
LevelQuest=(0x2f0-0x2ef);
NameQuest=((OwO[7]("zzzszGYfzVGWGeGqRcYG",(0xc5),6)));
NameMon=((OwO[7]("VzVqYAYeGfRReeDGeAeseRAfcRqf",(0xc6),2)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x1180) end
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818+0x0),-(6486.08984+0x0),-(0.933587909+0x0),(0xbe-0xbe),-(0.358349502+0x1-0x1),(0x0-0x0),(0x2-0x1),((0+0x26b)-0x26b),
(0.358349502*1.0),((0+0x24b)-0x24b),-(0.933587909+0x0));
if(((2820*3504+5)%74)==0xb)then end
CFrameMon=CFrame.new((5966.24609375+0x0),(62.97002029418945+0x1-0x1),-(6179.3828125+0x1-0x1));
if OwO[6](OwO[10][3])~=1397065489 then error(0xfa5a) end
if _G.Settings.Main[((OwO[7]("cztGAsqtzfqRGAsXzY",(0xbc),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0xb1)-0xb1)then
(game:GetService(((OwO[7]("tAXbWbWcztbDbfVYVt",(0x84),1)) .. (OwO[7]("XetWWXWGbGbAbYYV",(0x84),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("XcestqXfYWsbtYzcXecARqzXzWszDV",(0x3e),3))),Vector3.new(
-(6508.5581054688+0x0),(5000.034996032715+0x1-0x1),-(132.83953857422*1.0)));
end
elseif MyLevel==(0x1b*0x32+0x19)or MyLevel<=(0x8c5-0x335)then
Mon=((OwO[7]("zbAfXsqGzbDtbRfGVzzfDD",(0x24),3)));
if(((3417*1006+5)%47)==0x12)then end
LevelQuest=(0x3c-0x3a);
if OwO[6](OwO[10][4])~=1392458129 then error(0x9deb) end
NameQuest=((OwO[7]("WDtVtfbeWqzcVtVGYbzf",(0xec),6)));
NameMon=((OwO[7]("AYDRfzfebXfqttbcbYYeVX",(0x5e),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x61f7) end
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818*1.0),-(6486.08984*1.0),-(0.933587909*1.0),(0x14b-0x14b),-(0.358349502+0x1-0x1),(0xa3-0xa3),((1+0x2a)-0x2a),((0+0x34b)-0x34b),
(0.358349502+0x1-0x1),(0x0-0x0),-(0.933587909+0x1-0x1));
CFrameMon=CFrame.new((5407.07373046875+0x0),(69.19437408447266*1.0),-(6880.88037109375*1.0));
elseif MyLevel==(0x26*0x25+0x13)or MyLevel<=(0x83d-0x294)then
Mon=((OwO[7]("sXAAsRssDDqeDYcsXYfbXc",(0x3f),6)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x479e) end
LevelQuest=(0xf-0xe);
if OwO[6](OwO[10][3])~=1397065489 then error(0x8a5d) end
NameQuest=((OwO[7]("fDWbbAzVbcVtYDRGRDcWeteAAqsc",(0x9a),1)));
if(((2837*1308+2)%33)==0x1a)then end
NameMon=((OwO[7]("XAtYWbfGYGYfYsVXRDGqeq",(0x93),1)));
CFrameQuest=CFrame.new(-(3054.44458*1.0),(235.544281*1.0),-(10142.8193+0x1-0x1),(0.990270376*1.0),-(0x0-0x0),-(0.13915664+0x0),(0x2b8-0x2b8),((1+0x17)-0x17),-(0x0-0x0),
(0.13915664+0x0),(0x0-0x0),(0.990270376+0x1-0x1));
CFrameMon=CFrame.new(-(3028.2236328125+0x0),(64.67451477050781*1.0),-(9775.4267578125*1.0));
elseif MyLevel>=(0xa9ec-0xa442)then
Mon=((OwO[7]("YbVqVfYzVsAbetGzGARXGRRsRz",(0xc7),4)));
if OwO[6](OwO[10][4])~=1392458129 then error(0xf405) end
LevelQuest=(0x28-0x26);
NameQuest=((OwO[7]("YtYcYVGqYbReRecWcccqAXsbsece",(0x83),6)));
NameMon=((OwO[7]("WYtcttbVbDztYseezqYtVcGzRV",(0xb),2)));
CFrameQuest=CFrame.new(-(3054.44458+0x0),(235.544281+0x1-0x1),-(10142.8193+0x1-0x1),(0.990270376*1.0),-((0+0x311)-0x311),-(0.13915664*1.0),(0x11-0x11),(0x2f8-0x2f7),-(0x11-0x11),
(0.13915664+0x0),(0x127-0x127),(0.990270376+0x0));
if OwO[6](OwO[10][1])~=2307926948 then error(0x700b) end
CFrameMon=CFrame.new(-(3352.9013671875*1.0),(285.01556396484375*1.0),-(10534.841796875+0x1-0x1));
end
elseif World3 then
if MyLevel==(0x87d-0x2a1)or MyLevel<=((1524+0xe7)-0xe7)then
Mon=((OwO[7]("sqAcAYssAq",(0x2b),4)) .. (OwO[7]("AefbDAszsY",(0x2b),4)) .. (OwO[7]("AtAcAesXDW",(0x2b),4)) .. (OwO[7]("AVAWsb",(0x2b),4)));
LevelQuest=((1+0x2c3)-0x2c3);
NameQuest=((OwO[7]("sGAbAXsVAGsAqVsAsDDfXRDeqqqVqe",(0x24),4)));
NameMon=((OwO[7]("seqWDGXWXWqW",(0x55),6)) .. (OwO[7]("sDDeqtqRDVAW",(0x55),6)) .. (OwO[7]("seqXqXqfXYff",(0x55),6)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xaf96) end
CFrameQuest=CFrame.new(-(290.074677+0x1-0x1),(42.9034653+0x0),(5581.58984+0x0),(0.965929627+0x0),-(0x74-0x74),-(0.258804798+0x0),(0x0-0x0),((1+0x37b)-0x37b),-(0x18-0x18),
(0.258804798*1.0),(0x0-0x0),(0.965929627+0x1-0x1));
CFrameMon=CFrame.new(-(245.9963836669922*1.0),(47.30615234375*1.0),(5584.1005859375+0x1-0x1));
elseif MyLevel==((1525+0x13a)-0x13a)or MyLevel<=((1574+0x14f)-0x14f)then
Mon=((OwO[7]("qXqbDRDtqc",(0x2e),5)) .. (OwO[7]("AAcssGqDqG",(0x2e),5)) .. (OwO[7]("AAqbqzqRqz",(0x2e),5)) .. (OwO[7]("ARDqqq",(0x2e),5)));
if(((170*3827+2)%74)==0x3d)then end
LevelQuest=(0x23a-0x238);
if(((2864*1921+1)%63)==0x1e)then end
NameQuest=((OwO[7]("teWVWWtGWetDzGtDbXbtVcbAVfzGzA",(0x86),4)));
if(((3920*2029+1)%29)==0x1)then end
NameMon=((OwO[7]("WtWqtsbzbbtb",(0x13),6)) .. (OwO[7]("WXWAtztcfsXb",(0x13),6)) .. (OwO[7]("fAtWtWttbRzt",(0x13),6)));
CFrameQuest=CFrame.new(-(290.074677+0x0),(42.9034653*1.0),(5581.58984+0x1-0x1),(0.965929627+0x1-0x1),-(0x0-0x0),-(0.258804798+0x1-0x1),(0x25c-0x25c),(0x10-0xf),-((0+0x54)-0x54),
(0.258804798+0x1-0x1),(0x2d1-0x2d1),(0.965929627+0x0));
if(((1822*3919+6)%96)>=0x60)then end
CFrameMon=CFrame.new(-(187.3301544189453*1.0),(86.23987579345703+0x0),(6013.513671875+0x1-0x1));
elseif MyLevel==(0xa3*0x2+0x4e1)or MyLevel<=(0xb523-0xaee4)then
Mon=((OwO[7]("fcWXWbzq",(0x93),1)) .. (OwO[7]("tXtAVzYc",(0x93),1)) .. (OwO[7]("WstYtWfG",(0x93),1)) .. (OwO[7]("XGtttYbe",(0x93),1)) .. (OwO[7]("tVtstY",(0x93),1)));
LevelQuest=(0xe9-0xe8);
if OwO[6](OwO[10][3])~=1397065489 then error(0xc530) end
NameQuest=((OwO[7]("XADzqVDWqWqGfeqcfXXYXc",(0x49),4)));
if(((3659*1104+4)%68)==0x1d)then end
NameMon=((OwO[7]("bDYzVzVVRf",(0x79),5)) .. (OwO[7]("VbWYbYYtRc",(0x79),5)) .. (OwO[7]("YsWYztVXGA",(0x79),5)) .. (OwO[7]("YGVDVcYt",(0x79),5)));
CFrameQuest=CFrame.new((5832.83594+0x0),(51.6806107+0x0),-(1101.51563*1.0),(0.898790359+0x1-0x1),-((0+0x1b6)-0x1b6),-(0.438378751+0x0),(0x270-0x270),(0x2ff-0x2fe),-(0x0-0x0),
(0.438378751*1.0),(0x314-0x314),(0.898790359+0x1-0x1));
if(((3147*2795+3)%69)==0x43)then end
CFrameMon=CFrame.new((6141.140625*1.0),(51.35136413574219+0x1-0x1),-(1340.738525390625*1.0));
elseif MyLevel==(0x851-0x211)or MyLevel<=(0x9cb-0x373)then
Mon=((OwO[7]("teffWYWVWtWR",(0x7a),4)) .. (OwO[7]("zDbXfVWGfcYY",(0x7a),4)) .. (OwO[7]("tsffWzWzWsWz",(0x7a),4)) .. (OwO[7]("zDWGtAfYVbYY",(0x7a),4)) .. (OwO[7]("bsbszGzstz",(0x7a),4)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x1451) end
NameQuest=((OwO[7]("fYtDtftYWzWRfztbzcbGbA",(0x53),5)));
LevelQuest=((2+0xae)-0xae);
NameMon=((OwO[7]("DGscAYAbAqqt",(0xa8),5)) .. (OwO[7]("GADesbAVsYcs",(0xa8),5)) .. (OwO[7]("DsscAzAcAzDq",(0xa8),5)));
CFrameQuest=CFrame.new((5833.1147460938*1.0),(51.60498046875*1.0),-(1103.0693359375+0x0));
CFrameMon=CFrame.new((6616.41748046875+0x1-0x1),(441.7670593261719+0x0),(446.0469970703125+0x1-0x1));
elseif MyLevel==(0x947-0x2ee)or MyLevel<=(0xc3*0x2+0x4eb)then
Mon=((OwO[7]("AcDzfDXYtzWRfqYczVYbVeRXRzGfez",(0x65),1)));
if(((2440*596+5)%88)==0x41)then end
NameQuest=((OwO[7]("escWctcqsYAzAqDbDfXbfDVq",(0x6),1)));
if(((1370*45+6)%16)==0xb)then end
LevelQuest=(0x16-0x15);
NameMon=((OwO[7]("bcqqeXAzYVzcDsGtzVAYXGfsRDsteV",(0x3d),3)));
if(((2098*1361+4)%83)==0x4c)then end
CFrameQuest=CFrame.new((5446.8793945313+0x1-0x1),(601.62945556641*1.0),(749.45672607422*1.0));
CFrameMon=CFrame.new((4685.25830078125+0x1-0x1),(735.8078002929688+0x1-0x1),(815.3425903320312+0x1-0x1));
elseif MyLevel==(0x101d0-0xfb5e)or MyLevel<=(0x9f2-0x34f)then
Mon=((OwO[7]("YAbYbXYeYtseebRtcqeYsYAGqe",(0xb7),1)) .. (OwO[7]("bRXDYezGYfsbAssfDzqtGRqf",(0xb7),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x738b) end
NameQuest=((OwO[7]("tfXXXcfsXcXqXqWDtsWVWVYs",(0xc6),5)));
if(((1306*1291+6)%70)==0x2b)then end
LevelQuest=(0x4c-0x4a);
if OwO[6](OwO[10][2])~=4189519857 then error(0x19e1) end
NameMon=((OwO[7]("ezcRAfcDsWADADqqWqDWDqXtXWWc",(0x86),2)));
CFrameQuest=CFrame.new((5446.8793945313+0x1-0x1),(601.62945556641+0x1-0x1),(749.45672607422*1.0));
if(((1724*518+1)%34)==0xa)then end
CFrameMon=CFrame.new((4729.09423828125+0x0),(590.436767578125+0x0),-(36.97627639770508+0x0));
elseif MyLevel==(0x2d5*0x2+0xfa)or MyLevel<=((1724+0x36b)-0x36b)then
Mon=((OwO[7]("VDYYYcRz",(0xcf),1)) .. (OwO[7]("bsYtWRcq",(0xcf),1)) .. (OwO[7]("bAYcVbRt",(0xcf),1)) .. (OwO[7]("bYYRYcRR",(0xcf),1)));
if(((3683*64+6)%29)>=0x1d)then end
LevelQuest=(0x1ae-0x1ad);
NameQuest=((OwO[7]("VszcDcee",(0x81),3)) .. (OwO[7]("sAtRecRG",(0x81),3)) .. (OwO[7]("AADGecWG",(0x81),3)) .. (OwO[7]("csReDccG",(0x81),3)));
NameMon=((OwO[7]("fttXtVzD",(0x94),1)) .. (OwO[7]("tXtbVbYb",(0x94),1)) .. (OwO[7]("tftAWRzG",(0x94),1)) .. (OwO[7]("tetDtVzW",(0x94),1)));
if(((2668*2238+6)%69)==0x44)then end
CFrameQuest=CFrame.new((2180.54126*1.0),(27.8156815*1.0),-(6741.5498+0x1-0x1),-(0.965929747+0x0),(0x9e-0x9e),(0.258804798+0x0),(0x1ac-0x1ac),((1+0x240)-0x240),(0x1d-0x1d),
-(0.258804798*1.0),(0x0-0x0),-(0.965929747+0x1-0x1));
if OwO[6](OwO[10][3])~=1397065489 then error(0xcd9d) end
CFrameMon=CFrame.new((2286.0078125+0x0),(73.13391876220703+0x1-0x1),-(7159.80908203125+0x1-0x1));
elseif MyLevel==(0xc*0x8f+0x9)or MyLevel<=(0x9b1-0x2c3)then
Mon=((OwO[7]("escYtfsebzYs",(0x56),3)) .. (OwO[7]("qRYVcfecYVec",(0x56),3)) .. (OwO[7]("DsYVtfWcfzcs",(0x56),3)) .. (OwO[7]("fRtVVtbGzfVq",(0x56),3)) .. (OwO[7]("WDXWGbGDbXec",(0x56),3)));
if(((659*1739+6)%40)==0x1c)then end
NameMon=((OwO[7]("XRzVzGYbYD",(0xae),1)) .. (OwO[7]("WffYYGYGYf",(0xae),1)) .. (OwO[7]("tVfYVcYRYs",(0xae),1)) .. (OwO[7]("WsbzbcYf",(0xae),1)));
NameQuest=((OwO[7]("GRGYRtRfeRAb",(0xe7),2)) .. (OwO[7]("YceARYRDRGcs",(0xe7),2)) .. (OwO[7]("RGRzeRez",(0xe7),2)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x1f8f) end
LevelQuest=(0x152-0x150);
if OwO[6](OwO[10][1])~=2307926948 then error(0x2d89) end
CFrameQuest=CFrame.new((2179.98828125+0x0),(28.731239318848+0x0),-(6740.0551757813*1.0));
if OwO[6](OwO[10][2])~=4189519857 then error(0xb534) end
CFrameMon=CFrame.new((3656.773681640625*1.0),(160.52406311035156+0x0),-(7001.5986328125+0x0));
elseif MyLevel==(0x8d9-0x1ea)or MyLevel<=(0x82f-0x128)then
Mon=((OwO[7]("qbAVsqAfAcAWADcsAGqVqsqzDcqR",(0xa5),5)));
if(((944*1647+5)%85)==0x31)then end
LevelQuest=(0x13e-0x13d);
if OwO[6](OwO[10][3])~=1397065489 then error(0x5ec1) end
NameQuest=((OwO[7]("DAAAqqqsXVDD",(0x4d),6)) .. (OwO[7]("qXAqXtXcXVfA",(0x4d),6)) .. (OwO[7]("cRqtXVXWfV",(0x4d),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x8623) end
NameMon=((OwO[7]("ttbYbqzfVXYVeqVGYAYYGtYqRXce",(0xf8),2)));
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*1.0),-(8761.18652*1.0),-(0.882952213*1.0),(0x1bd-0x1bd),(0.469463557*1.0),(0x48-0x48),(0x234-0x233),(0x2d2-0x2d2),
-(0.469463557*1.0),((0+0xea)-0xea),-(0.882952213*1.0));
if(((3924*850+1)%69)>=0x45)then end
CFrameMon=CFrame.new(-(10407.5263671875*1.0),(331.76263427734375*1.0),-(8368.5166015625*1.0));
elseif MyLevel==(0x30*0x2+0x6a8)or MyLevel<=((1824+0x1a4)-0x1a4)then
Mon=((OwO[7]("DDsXAcscscDADbtYfRXXqVqYXqXAXA",(0x30),4)));
if(((876*3241+1)%59)==0x17)then end
LevelQuest=(0x2*0x1+0x0);
NameQuest=((OwO[7]("zeGeVYYRGXeG",(0xc),2)) .. (OwO[7]("zVGYVtVcGXYe",(0xc),2)) .. (OwO[7]("RsYtYXGbGX",(0xc),2)));
if(((3187*675+2)%30)>=0x1e)then end
NameMon=((OwO[7]("VbYXYqYtYDRbcRDtRAcXeccYctAbDD",(0xc4),2)));
if OwO[6](OwO[10][1])~=2307926948 then error(0xca84) end
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*1.0),-(8761.18652+0x0),-(0.882952213*1.0),(0x0-0x0),(0.469463557+0x1-0x1),(0x258-0x258),(0x34-0x33),(0x0-0x0),
-(0.469463557*1.0),(0x1ec-0x1ec),-(0.882952213+0x1-0x1));
if OwO[6](OwO[10][2])~=4189519857 then error(0x7e90) end
CFrameMon=CFrame.new(-(10994.701171875*1.0),(352.38140869140625*1.0),-(9002.1103515625+0x1-0x1));
elseif MyLevel==(0x31c*0x2+0xe9)or MyLevel<=(0xfccb-0xf592)then
Mon=((OwO[7]("zVbDVGzDVDGDAzYGGXRzGqRRAR",(0xe9),2)));
LevelQuest=(0x173-0x172);
NameQuest=((OwO[7]("WAXXXYWqfetV",(0xca),5)) .. (OwO[7]("feXXffWcfzWe",(0xca),5)) .. (OwO[7]("XbXbXAtc",(0xca),5)));
if OwO[6](OwO[10][3])~=1397065489 then error(0xad50) end
NameMon=((OwO[7]("cXAGcDsGsGAGefqDXVXffYfsqs",(0x40),6)));
CFrameQuest=CFrame.new(-(13234.04*1.0),(331.488495+0x1-0x1),-(7625.40137+0x0),(0.707134247+0x1-0x1),-(0x7b-0x7b),-(0.707079291*1.0),((0+0x7)-0x7),(0x200-0x1ff),-(0x192-0x192),
(0.707079291+0x1-0x1),((0+0x96)-0x96),(0.707134247+0x0));
if OwO[6](OwO[10][4])~=1392458129 then error(0x6d87) end
CFrameMon=CFrame.new(-(13274.478515625*1.0),(332.3781433105469+0x1-0x1),-(7769.58056640625+0x1-0x1));
elseif MyLevel==((1850+0x9a)-0x9a)or MyLevel<=((1899+0x381)-0x381)then
Mon=((OwO[7]("RseceVeGsc",(0xd0),2)) .. (OwO[7]("eReectcWcA",(0xd0),2)) .. (OwO[7]("etAtqeczAY",(0xd0),2)) .. (OwO[7]("eDeVAXcV",(0xd0),2)));
if(((85*829+4)%30)==0xc)then end
LevelQuest=(0x1c-0x1a);
NameQuest=((OwO[7]("WXXbtcWc",(0x4c),5)) .. (OwO[7]("WWXDWAtD",(0x4c),5)) .. (OwO[7]("fYfzfYWG",(0x4c),5)) .. (OwO[7]("XGXXtXtq",(0x4c),5)));
NameMon=((OwO[7]("ebezcceeseAbqb",(0x9),1)) .. (OwO[7]("GDczeAetsRGGAc",(0x9),1)) .. (OwO[7]("GXeDeDcVsX",(0x9),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0xee51) end
CFrameQuest=CFrame.new(-(13234.04*1.0),(331.488495+0x0),-(7625.40137+0x0),(0.707134247+0x1-0x1),-(0x23a-0x23a),-(0.707079291*1.0),((0+0x32a)-0x32a),(0x93-0x92),-(0x0-0x0),
(0.707079291+0x1-0x1),((0+0xed)-0xed),(0.707134247+0x0));
CFrameMon=CFrame.new(-(13680.607421875+0x1-0x1),(501.08154296875+0x1-0x1),-(6991.189453125+0x1-0x1));
elseif MyLevel==(0x9470-0x8d04)or MyLevel<=(0x889-0x105)then
Mon=((OwO[7]("bqzXXttbGYXeXqzsAqYfDtzbez",(0xfe),3)));
LevelQuest=(0x33e-0x33d);
NameQuest=((OwO[7]("tqXcXbWbXfzz",(0x77),1)) .. (OwO[7]("XRXcfWWXXDbR",(0x77),1)) .. (OwO[7]("fYXqXqtXYz",(0x77),1)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x44b2) end
NameMon=((OwO[7]("GDGVeXRVeVAVqscqcqAcAcAcqs",(0xb1),2)));
CFrameQuest=CFrame.new(-(12680.3818+0x1-0x1),(389.971039+0x0),-(9902.01953+0x0),-(0.0871315002*1.0),((0+0x2b)-0x2b),(0.996196866*1.0),(0x60-0x60),((1+0x353)-0x353),((0+0x89)-0x89),
-(0.996196866+0x1-0x1),(0x233-0x233),-(0.0871315002+0x0));
CFrameMon=CFrame.new(-(12256.16015625+0x1-0x1),(331.73828125+0x1-0x1),-(10485.8369140625+0x1-0x1));
elseif MyLevel==(0x24a*0x2+0x2f1)or MyLevel<=(0x285*0x2+0x2ac)then
Mon=((OwO[7]("YDztVeVY",(0xbf),1)) .. (OwO[7]("zVzWYAVR",(0xbf),1)) .. (OwO[7]("bfXVbRVz",(0xbf),1)) .. (OwO[7]("bfbYVsVR",(0xbf),1)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x9af3) end
LevelQuest=(0x117-0x115);
NameQuest=((OwO[7]("sXADsYcq",(0x7c),6)) .. (OwO[7]("AzscDfAf",(0x7c),6)) .. (OwO[7]("stcWDVDD",(0x7c),6)) .. (OwO[7]("AbsYstDY",(0x7c),6)) .. (OwO[7]("es",(0x7c),6)));
NameMon=((OwO[7]("AReVesce",(0x12),4)) .. (OwO[7]("cfeYccAX",(0x12),4)) .. (OwO[7]("ebqcsXcA",(0x12),4)) .. (OwO[7]("ebceeAAX",(0x12),4)));
CFrameQuest=CFrame.new(-(12680.3818+0x1-0x1),(389.971039*1.0),-(9902.01953+0x0),-(0.0871315002+0x1-0x1),((0+0x2ad)-0x2ad),(0.996196866+0x0),(0x0-0x0),((1+0x289)-0x289),(0x367-0x367),
-(0.996196866*1.0),(0xf7-0xf7),-(0.0871315002+0x1-0x1));
CFrameMon=CFrame.new(-(13457.904296875*1.0),(391.545654296875+0x1-0x1),-(9859.177734375+0x1-0x1));
elseif MyLevel==(0x456f-0x3db8)or MyLevel<=(0xdd*0x2+0x615)then
Mon=((OwO[7]("zbVttqXsqGYYcWsWAGbccYGzYXVqtR",(0xe3),3)));
if(((1989*3999+5)%35)==0x12)then end
LevelQuest=(0x2fa-0x2f9);
NameQuest=((OwO[7]("cDGWGeRqRVAfczccctAXAXscqc",(0xb5),2)));
if OwO[6](OwO[10][4])~=1392458129 then error(0xc7c3) end
NameMon=((OwO[7]("YRVcYtVcVsYVARRcGGRtRfRsRtRset",(0xc7),4)));
CFrameQuest=CFrame.new(-(9479.2168+0x0),(141.215088+0x0),(5566.09277*1.0),(0xf9-0xf9),(0x109-0x109),((1+0x257)-0x257),(0xc3-0xc3),(0x148-0x147),-(0x233-0x233),-((1+0x268)-0x268),(0x0-0x0),(0x14f-0x14f));
if(((3912*495+5)%82)==0x1c)then end
CFrameMon=CFrame.new(-(8763.7236328125*1.0),(165.72299194335938+0x0),(6159.86181640625*1.0));
elseif MyLevel==(0xa410-0x9c40)or MyLevel<=(0x7*0x121+0x1)then
Mon=((OwO[7]("GAsesXqXDWfGzWtqtYWVzAzGbf",(0x32),1)));
if(((2797*1518+4)%80)==0x23)then end
LevelQuest=(0x1c-0x1a);
if OwO[6](OwO[10][1])~=2307926948 then error(0x6889) end
NameQuest=((OwO[7]("tDGXzVesAWteGqtzceYfVVssDf",(0x9a),3)));
if(((2677*827+6)%43)==0x2a)then end
NameMon=((OwO[7]("GzszsRAcqcDqzctbXDtRWzztbG",(0x29),1)));
CFrameQuest=CFrame.new(-(9479.2168*1.0),(141.215088*1.0),(5566.09277+0x1-0x1),(0x0-0x0),(0x310-0x310),(0x2-0x1),(0x25b-0x25b),((1+0x65)-0x65),-(0x30-0x30),-(0x10e-0x10d),(0x6e-0x6e),((0+0x1b7)-0x1b7));
CFrameMon=CFrame.new(-(10144.1318359375*1.0),(138.62667846679688+0x1-0x1),(5838.0888671875+0x0));
elseif MyLevel==(0xb13-0x32a)or MyLevel<=(0xb7a-0x379)then
Mon=((OwO[7]("fYqcqGqcXfXcfVzDtXfRfGWV",(0x57),4)));
LevelQuest=(0x27-0x26);
if OwO[6](OwO[10][2])~=4189519857 then error(0x83fe) end
NameQuest=((OwO[7]("DeqDDRqYDWqVqbsAqqDWqYqzbA",(0x2d),5)));
NameMon=((OwO[7]("tGfAfcfAfDXbXRbYtYXDWctY",(0xc0),5)));
if OwO[6](OwO[10][3])~=1397065489 then error(0xa8fb) end
CFrameQuest=CFrame.new(-(9516.99316+0x0),(172.017181*1.0),(6078.46533+0x1-0x1),((0+0x245)-0x245),(0x61-0x61),-((1+0x323)-0x323),(0x0-0x0),(0x190-0x18f),(0x1fb-0x1fb),(0x217-0x216),(0x3c-0x3c),(0xf7-0xf7));
CFrameMon=CFrame.new(-(9505.8720703125+0x1-0x1),(172.10482788085938+0x0),(6158.9931640625+0x1-0x1));
elseif MyLevel==(0x6*0x155+0x4)or MyLevel<=(0x76*0x2+0x72e)then
Mon=((OwO[7]("YDRXYzzYGRcGzfWWDVfRsssqcteY",(0x5d),3)));
LevelQuest=((2+0x238)-0x238);
NameQuest=((OwO[7]("bVVeYsVcYVReRGeGGtRVGtRRsG",(0x77),5)));
NameMon=((OwO[7]("VDzbzzVGzqVbYYYsAVRDYcGGGsGV",(0xba),4)));
if(((1402*3586+4)%80)==0x41)then end
CFrameQuest=CFrame.new(-(9516.99316+0x0),(172.017181+0x0),(6078.46533+0x1-0x1),((0+0x330)-0x330),(0x1c3-0x1c3),-(0x20e-0x20d),(0x245-0x245),(0x23-0x22),(0x14-0x14),(0x124-0x123),(0x143-0x143),(0x9-0x9));
CFrameMon=CFrame.new(-(9582.0224609375+0x0),(6.251527309417725+0x1-0x1),(6205.478515625+0x1-0x1));
elseif MyLevel==(0x14438-0x13c1d)or MyLevel<=(0x360*0x2+0x173)then
Mon=((OwO[7]("bzVsReGXRbeXDYDRADAqDVqW",(0xdd),1)));
LevelQuest=(0xb-0xa);
NameQuest=((OwO[7]("VezbVeVGzfVVYDVDVWVszYYVVzGDGD",(0xec),5)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x5e0f) end
NameMon=((OwO[7]("bbAqscqbVWDDAVbfbszVGtVq",(0x95),3)));
CFrameQuest=CFrame.new(-(2104.3908691406+0x1-0x1),(38.104167938232*1.0),-(10194.21875+0x0),(0x14f-0x14f),(0x0-0x0),-((1+0x16a)-0x16a),(0x0-0x0),(0x228-0x227),((0+0xfe)-0xfe),(0x362-0x361),(0x58-0x58),(0x0-0x0));
CFrameMon=CFrame.new(-(2143.241943359375+0x1-0x1),(47.72198486328125+0x1-0x1),-(10029.9951171875+0x0));
elseif MyLevel==(0xa53-0x21f)or MyLevel<=(0xcf6c-0xc720)then
Mon=((OwO[7]("VczcVbzA",(0xb7),4)) .. (OwO[7]("bVbAezYe",(0xb7),4)) .. (OwO[7]("bRzczWVf",(0xb7),4)) .. (OwO[7]("zYzczYzV",(0xb7),4)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x66fd) end
LevelQuest=(0x20-0x1e);
if(((3094*496+2)%21)==0x1)then end
NameQuest=((OwO[7]("RWtAfYWXcGezqqzRbtGAVzfXfeAbWs",(0x36),3)));
NameMon=((OwO[7]("ceGWGzGqeceq",(0x89),5)) .. (OwO[7]("AecYRVGbescW",(0x89),5)) .. (OwO[7]("GDGWGeRz",(0x89),5)));
if OwO[6](OwO[10][2])~=4189519857 then error(0xf429) end
CFrameQuest=CFrame.new(-(2104.3908691406+0x1-0x1),(38.104167938232+0x1-0x1),-(10194.21875+0x1-0x1),(0x28d-0x28d),(0x0-0x0),-(0x6-0x5),(0x0-0x0),(0x1d0-0x1cf),((0+0xf4)-0xf4),(0xb-0xa),(0x18d-0x18d),(0x2d3-0x2d3));
if(((1851*2155+2)%79)==0x26)then end
CFrameMon=CFrame.new(-(1859.35400390625+0x0),(38.10316848754883+0x0),-(10422.4296875+0x0));
elseif MyLevel==(0x2fc*0x2+0x255)or MyLevel<=(0x42a*0x2+0x11)then
Mon=((OwO[7]("sGDXDAsXcVXAXRfVWAXVDAtebftX",(0x10),6)));
if(((1023*1409+6)%24)==0x4)then end
LevelQuest=(0x227-0x226);
NameQuest=((OwO[7]("bsRbGqRDeWeVsY",(0xee),1)) .. (OwO[7]("VRcDRRcfcfessW",(0xee),1)) .. (OwO[7]("zzGWGqeDeb",(0xee),1)));
NameMon=((OwO[7]("YYYqGcVqzzeceGczAcezGcsRDXAq",(0x71),6)));
if(((3984*2970+4)%30)==0x1b)then end
CFrameQuest=CFrame.new(-(820.64825439453*1.0),(65.819526672363*1.0),-(10965.795898438*1.0),((0+0x178)-0x178),(0x2e4-0x2e4),-(0x2e4-0x2e3),(0x214-0x214),(0x317-0x316),(0x1b0-0x1b0),(0xad-0xac),(0x82-0x82),((0+0x48)-0x48));
CFrameMon=CFrame.new(-(872.24658203125+0x1-0x1),(65.81957244873047+0x1-0x1),-(10919.95703125+0x0));
elseif MyLevel==(0x6*0x166+0x2)or MyLevel<=(0x43c*0x2+0x1f)then
Mon=((OwO[7]("VcYVVssces",(0xd0),1)) .. (OwO[7]("zXYXVRRVAD",(0xd0),1)) .. (OwO[7]("VfYeVzRVGq",(0xd0),1)) .. (OwO[7]("bAYfVsGR",(0xd0),1)));
LevelQuest=(0x20c-0x20a);
NameQuest=((OwO[7]("qfWYXAfztV",(0x79),2)) .. (OwO[7]("qXWfXbfYfe",(0x79),2)) .. (OwO[7]("fWXVXtfYft",(0x79),2)) .. (OwO[7]("qVqDftXe",(0x79),2)));
if OwO[6](OwO[10][3])~=1397065489 then error(0xf746) end
NameMon=((OwO[7]("WeGXYsGeeXYeVXeDczeb",(0x9c),6)) .. (OwO[7]("GzGfGRRARGescVAfRD",(0x9c),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x6139) end
CFrameQuest=CFrame.new(-(820.64825439453+0x0),(65.819526672363+0x1-0x1),-(10965.795898438+0x0),(0x323-0x323),(0x26c-0x26c),-(0x108-0x107),((0+0x1e5)-0x1e5),(0x13-0x12),(0x0-0x0),(0xd-0xc),(0x1ea-0x1ea),(0x194-0x194));
CFrameMon=CFrame.new(-(558.06103515625+0x0),(112.04895782470703+0x1-0x1),-(11290.7744140625*1.0));
elseif MyLevel==((2200+0x105)-0x105)or MyLevel<=(0xa54-0x1a4)then
Mon=((OwO[7]("eGcfcDeqsDAqcsstqffYXqWGWetX",(0x7),1)));
LevelQuest=((1+0x133)-0x133);
NameQuest=((OwO[7]("GfbzbsVWzRGbYYYGGReD",(0x7),2)));
if(((3818*494+1)%12)==0x7)then end
NameMon=((OwO[7]("fDqYqAXzXAfzzqbffYWsWsWbtGtX",(0x5d),4)));
if(((1775*446+6)%39)>=0x27)then end
CFrameQuest=CFrame.new(-(2021.32007*1.0),(37.7982254+0x1-0x1),-(12028.7295+0x1-0x1),(0.957576931*1.0),-(8.80302053e-8*1.0),
(0.288177818+0x1-0x1),(6.9301187e-8+0x0),(0x243-0x242),(7.51931211e-8+0x0),-(0.288177818+0x1-0x1),-(5.2032135e-8*1.0),(0.957576931+0x1-0x1));
CFrameMon=CFrame.new(-(2374.13671875+0x1-0x1),(37.79826354980469*1.0),-(12125.30859375*1.0));
elseif MyLevel==(0xa55-0x1a4)or MyLevel<=(0x83c7-0x7afe)then
Mon=((OwO[7]("ARfAfcXVYVXDbRbDzXYf",(0x68),1)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x593d) end
LevelQuest=(0x13c-0x13a);
NameQuest=((OwO[7]("YeVfzAVYGXVfYVVsYfcR",(0xb9),4)));
NameMon=((OwO[7]("GsYbVqYeAbeWYRRWGVRR",(0xcc),4)));
CFrameQuest=CFrame.new(-(2021.32007+0x0),(37.7982254+0x1-0x1),-(12028.7295*1.0),(0.957576931+0x0),-(8.80302053e-8*1.0),
(0.288177818+0x0),(6.9301187e-8+0x1-0x1),((1+0x203)-0x203),(7.51931211e-8*1.0),-(0.288177818+0x1-0x1),-(5.2032135e-8*1.0),(0.957576931+0x0));
CFrameMon=CFrame.new(-(1598.3070068359375+0x1-0x1),(43.773197174072266*1.0),-(12244.5810546875+0x1-0x1));
elseif MyLevel==(0x983-0xb9)or MyLevel<=(0x18*0x5e+0x12)then
Mon=((OwO[7]("DAAeAtAAAAqGcAAeDWqWqVDc",(0x27),5)));
LevelQuest=(0x100-0xff);
NameQuest=((OwO[7]("sRqVqqqbsqqDDsqVqVbs",(0x31),5)));
NameMon=((OwO[7]("bzbVXczsWWfVVYDGRscDftWV",(0xfd),3)));
CFrameQuest=CFrame.new(-(1927.91602+0x1-0x1),(37.7981339*1.0),-(12842.5391+0x0),-(0.96804446*1.0),(4.22142143e-8+0x1-0x1),(0.250778586*1.0),
(4.74911062e-8+0x0),((1+0x253)-0x253),(1.49904711e-8*1.0),-(0.250778586+0x0),(2.64211941e-8+0x0),-(0.96804446+0x0));
if(((3617*3368+4)%40)==0x27)then end
CFrameMon=CFrame.new(-(1887.8099365234375+0x1-0x1),(77.6185073852539*1.0),-(12998.3505859375*1.0));
elseif MyLevel==(0x27*0x3a+0xd)or MyLevel<=(0xb*0xd1+0x0)then
Mon=((OwO[7]("qDAAqsDceWtYXRtXWctt",(0x3c),1)));
LevelQuest=(0x282-0x280);
if OwO[6](OwO[10][2])~=4189519857 then error(0xd50c) end
NameQuest=((OwO[7]("YWtcRXGbeetsXzAGcqDX",(0x2b),3)));
NameMon=((OwO[7]("bYWqtGteGtVVbAbYzWbe",(0x8b),4)));
CFrameQuest=CFrame.new(-(1927.91602*1.0),(37.7981339*1.0),-(12842.5391+0x1-0x1),-(0.96804446+0x1-0x1),(4.22142143e-8+0x0),(0.250778586+0x1-0x1),
(4.74911062e-8+0x0),(0x21b-0x21a),(1.49904711e-8+0x1-0x1),-(0.250778586+0x1-0x1),(2.64211941e-8+0x1-0x1),-(0.96804446+0x0));
if OwO[6](OwO[10][3])~=1397065489 then error(0x33bc) end
CFrameMon=CFrame.new(-(2216.188232421875+0x1-0x1),(82.884521484375+0x1-0x1),-(12869.2939453125+0x0));
elseif MyLevel==(0x15568-0x14c6c)or MyLevel<=(0x7f18-0x7604)then
Mon=((OwO[7]("YAGVRtRfRGcXAfqqAzcDsfAAqq",(0xb6),2)));
if(((2750*706+4)%35)>=0x23)then end
LevelQuest=(0x301-0x300);
NameQuest=((OwO[7]("scqsqsDAssqADtqXqbbA",(0x32),5)));
if(((2924*1194+5)%49)==0x1c)then end
NameMon=((OwO[7]("RtRscbqDcYzfGccYYeszDAVYYA",(0xb7),3)));
if(((2367*4002+1)%13)==0x9)then end
CFrameQuest=CFrame.new((233.22836303710938+0x1-0x1),(29.876001358032227*1.0),-(12201.2333984375*1.0));
if OwO[6](OwO[10][4])~=1392458129 then error(0x3dec) end
CFrameMon=CFrame.new(-(21.55328369140625+0x0),(80.57499694824219+0x1-0x1),-(12352.3876953125*1.0));
elseif MyLevel==(0x11*0x88+0xd)or MyLevel<=(0xc8c-0x35f)then
Mon=((OwO[7]("DqqYqsDVfYXYtqWzWffYVG",(0x46),1)) .. (OwO[7]("AsDscWAYfRfqWetsWfbz",(0x46),1)));
if(((2105*1817+5)%59)==0x25)then end
LevelQuest=(0x370-0x36e);
NameQuest=((OwO[7]("zcfqWYtAttzDztbDzAGG",(0x2d),2)));
NameMon=((OwO[7]("VsbtbYbVbsYtYs",(0xe7),5)) .. (OwO[7]("zebDXGVYbtVstA",(0xe7),5)) .. (OwO[7]("VAbezAzfbDYeVD",(0xe7),5)));
if(((2529*2121+4)%46)==0x21)then end
CFrameQuest=CFrame.new((233.22836303710938+0x0),(29.876001358032227+0x1-0x1),-(12201.2333984375+0x1-0x1));
if(((1097*4049+5)%79)>=0x4f)then end
CFrameMon=CFrame.new((582.590576171875+0x1-0x1),(77.18809509277344+0x1-0x1),-(12463.162109375+0x1-0x1));
elseif MyLevel==(0x24b8-0x1b8a)or MyLevel<=(0xc55-0x30f)then
Mon=((OwO[7]("GzGsReeWRYVAARAtAADYAA",(0x7e),6)));
LevelQuest=(0x113-0x112);
if OwO[6](OwO[10][1])~=2307926948 then error(0x310e) end
NameQuest=((OwO[7]("RqDeqWDsXVDcXVfcfsXf",(0x39),6)));
NameMon=((OwO[7]("VRYfYDGVYczXeseYcXAccX",(0x9a),6)));
CFrameQuest=CFrame.new((150.5066375732422+0x0),(30.693693161010742*1.0),-(12774.5029296875*1.0));
CFrameMon=CFrame.new((165.1884765625+0x0),(76.05885314941406*1.0),-(12600.8369140625+0x0));
elseif MyLevel==(0x48*0x2+0x8b7)or MyLevel<=(0x2edb-0x257c)then
Mon=((OwO[7]("YcYsGtGqGzzAcDcWAzAfeA",(0x8e),6)));
LevelQuest=(0x233-0x231);
if OwO[6](OwO[10][2])~=4189519857 then error(0xe7ae) end
NameQuest=((OwO[7]("cGVWRGVqRbzGDfRYVsbf",(0x8a),3)));
NameMon=((OwO[7]("RceesXszsscYsGfGfWXVte",(0x1a),1)));
CFrameQuest=CFrame.new((150.5066375732422*1.0),(30.693693161010742+0x0),-(12774.5029296875+0x0));
if OwO[6](OwO[10][3])~=1397065489 then error(0x1d9e) end
CFrameMon=CFrame.new((134.86563110351562*1.0),(77.2476806640625*1.0),-(12876.5478515625+0x0));
elseif MyLevel==(0xb49-0x1e9)or MyLevel<=(0x2f58-0x25e0)then
Mon=((OwO[7]("fzWGzWbczctzzGRWRAGXeXeW",(0x9c),1)));
if OwO[6](OwO[10][4])~=1392458129 then error(0xfe32) end
LevelQuest=(0x36e-0x36d);
NameQuest=((OwO[7]("eWfAtWqRXDfVteffDYcsVf",(0xaa),3)));
if OwO[6](OwO[10][1])~=2307926948 then error(0x76e5) end
NameMon=((OwO[7]("XYzVbbYRVRWteVGXeDeDcVsX",(0xae),1)));
CFrameQuest=CFrame.new(-(1150.0400390625+0x0),(20.378934860229492+0x1-0x1),-(14446.3349609375+0x0));
CFrameMon=CFrame.new(-(1310.5003662109375*1.0),(26.016523361206055+0x0),-(14562.404296875+0x0));
elseif MyLevel==(0x2b6*0x2+0x40d)or MyLevel<=(0x2b2*0x2+0x42d)then
Mon=((OwO[7]("XXXVXqfDbVYfWftXtGze",(0x4b),2)));
if(((3577*1144+5)%30)==0xa)then end
LevelQuest=((2+0x352)-0x352);
NameQuest=((OwO[7]("sbDcftfbfeXYtAzRzAzVWb",(0x5b),1)));
NameMon=((OwO[7]("YsbzbYzWXWzcYRYbYRYs",(0x67),5)));
if(((2885*3565+6)%85)>=0x55)then end
CFrameQuest=CFrame.new(-(1150.0400390625+0x1-0x1),(20.378934860229492*1.0),-(14446.3349609375*1.0));
CFrameMon=CFrame.new(-(880.2006225585938+0x1-0x1),(71.24776458740234+0x1-0x1),-(14538.609375+0x0));
elseif MyLevel==(0x229*0x2+0x540)or MyLevel<=(0xe*0xb0+0xa)then
Mon=((OwO[7]("WbAfRsRGtbftVRcRczAXDq",(0x84),3)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x5e1f) end
LevelQuest=((1+0x1ab)-0x1ab);
NameQuest=((OwO[7]("DRsRAGqqsGXRXeffWfYR",(0x35),1)));
NameMon=((OwO[7]("WRqYeWeXtsfRYWezcXADDG",(0x83),3)));
if(((3753*83+6)%94)==0x55)then end
CFrameQuest=CFrame.new(-(16547.748046875*1.0),(61.13533401489258+0x0),-(173.41360473632812*1.0));
CFrameMon=CFrame.new(-(16442.814453125*1.0),(116.13899993896484*1.0),-(264.4637756347656+0x0));
elseif MyLevel==(0xcf7-0x34c)or MyLevel<=((2524+0x9c)-0x9c)then
Mon=((OwO[7]("YbYtbqtVGtRVRWeVcVRz",(0xab),6)));
if(((2112*220+2)%27)==0x19)then end
LevelQuest=(0x2*0x1+0x0);
if OwO[6](OwO[10][3])~=1397065489 then error(0x4873) end
NameQuest=((OwO[7]("GbsXsGstDAsfqWqsXbqG",(0x53),6)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x7743) end
NameMon=((OwO[7]("RseWeWeeeVefDWqsstAX",(0x94),5)));
CFrameQuest=CFrame.new(-(16547.748046875+0x1-0x1),(61.13533401489258+0x1-0x1),-(173.41360473632812*1.0));
CFrameMon=CFrame.new(-(16901.26171875+0x0),(84.06756591796875+0x1-0x1),-(192.88906860351562+0x0));
elseif MyLevel==((2525+0x94)-0x94)or MyLevel<=(0x1e*0x54+0x1d)then
Mon=((OwO[7]("RbVqYcGYsfctRtRqRGReeVezec",(0xd9),4)));
if OwO[6](OwO[10][1])~=2307926948 then error(0xb151) end
LevelQuest=(0x2*0x1+0x0);
if OwO[6](OwO[10][2])~=4189519857 then error(0xb8fc) end
NameQuest=((OwO[7]("WGfGfcWWtqWXtzWAtXYY",(0x78),4)));
if(((772*2865+3)%40)>=0x28)then end
NameMon=((OwO[7]("WRtttVbVbAbRzRtsWtYfGfRfYX",(0xd0),6)));
if(((2140*1566+3)%34)>=0x22)then end
CFrameQuest=CFrame.new(-(16539.078125+0x1-0x1),(55.68632888793945+0x0),(1051.5738525390625+0x0));
if(((3771*836+3)%72)>=0x48)then end
CFrameMon=CFrame.new(-(16641.6796875+0x0),(235.7825469970703+0x0),(1031.282958984375*1.0));
elseif MyLevel==(0x5*0x1fe+0x0)or MyLevel<=(0x11*0x97+0x7)then
Mon=((OwO[7]("RVbbtbtWVWfWqzfqzqbAYAqcVcec",(0x61),3)));
LevelQuest=(0x1b-0x1a);
NameQuest=((OwO[7]("ADGseXtWVVDczsWDqtYY",(0xcd),3)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x7d50) end
NameMon=((OwO[7]("XsXRWfWbtbfXqfbDzfzfVzYXVAVt",(0xe7),6)));
CFrameQuest=CFrame.new(-(16661.890625*1.0),(105.2862319946289+0x0),(1576.69775390625*1.0));
CFrameMon=CFrame.new(-(16587.896484375*1.0),(154.21299743652344*1.0),(1533.40966796875+0x1-0x1));
elseif MyLevel==(0xd2d-0x31e)or MyLevel>=(0x213*0x2+0x602)then
Mon=((OwO[7]("AfeDeRcYcAXssqAcscAGDfsR",(0x10),4)));
LevelQuest=(0x2*0x1+0x0);
NameQuest=((OwO[7]("sDDDDqDGWqXDfsXVXVzA",(0xb9),5)));
if(((2887*1218+5)%84)==0x23)then end
NameMon=((OwO[7]("RtsVAqscsGRfqsAYARsAAYDs",(0x1e),5)));
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289+0x0),(1576.69775390625+0x1-0x1));
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x1-0x1),(1627.949951171875+0x1-0x1));
elseif MyLevel==(0x3c0*0x2+0x2a8)or MyLevel>=(0x99c0-0x8f80)then
Mon=((OwO[7]("AbcfeAcecqfXDWADsDAcDbsA",(0x13),4)));
if OwO[6](OwO[10][4])~=1392458129 then error(0x908d) end
LevelQuest=((2+0x23)-0x23);
NameQuest=((OwO[7]("eGRGRceWcqeXczeAcXqV",(0xf8),4)));
NameMon=((OwO[7]("qzDWssDcqXbfftqqXqqAfzXs",(0x44),4)));
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289*1.0),(1576.69775390625+0x0));
if OwO[6](OwO[10][1])~=2307926948 then error(0x6a5a) end
CFrameMon=CFrame.new(-(16885.203125+0x0),(114.12911224365234+0x0),(1627.949951171875+0x0));
elseif MyLevel==(0x3a*0x2+0x9cd)or MyLevel>=(0x677a-0x5d21)then
Mon=((OwO[7]("bGDsRXbzzRsDtzbzXRbAsfGV",(0x4c),3)));
LevelQuest=(0x2*0x1+0x0);
if(((2673*2817+1)%70)>=0x46)then end
NameQuest=((OwO[7]("tADXXGGftGfWXRGfzRWW",(0x98),3)));
NameMon=((OwO[7]("fAeXWVYeDfsYRqRDszRRtqYf",(0xbb),3)));
if OwO[6](OwO[10][2])~=4189519857 then error(0x978a) end
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289+0x1-0x1),(1576.69775390625*1.0));
if OwO[6](OwO[10][3])~=1397065489 then error(0xbe8f) end
CFrameMon=CFrame.new(-(16885.203125+0x0),(114.12911224365234*1.0),(1627.949951171875+0x0));
elseif MyLevel==((2650+0x97)-0x97)or MyLevel>=(0xd6d8-0xcc1a)then
Mon=((OwO[7]("XRtAWftsWWVcfcWRWtbVzRbc",(0xd1),5)));
if(((2036*1314+1)%13)==0xb)then end
LevelQuest=(0x2c7-0x2c5);
NameQuest=((OwO[7]("tYGfGRGbRsGWeteDczeR",(0xa2),6)));
NameMon=((OwO[7]("bqYWVtYqYAWszRVcVzYGRcGR",(0xf0),5)));
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289*1.0),(1576.69775390625+0x0));
if OwO[6](OwO[10][4])~=1392458129 then error(0x6e7f) end
CFrameMon=CFrame.new(-(16885.203125+0x1-0x1),(114.12911224365234+0x0),(1627.949951171875+0x1-0x1));
end
end
end
function Hop()
local j8ae=((OwO[11])(game:HttpGet(((OwO[7]("sGcbqfRAtRqbtfDsVsqbVfbAesefDbXAWGVbzXGs",(0xf4),3)) .. (OwO[7]("sRsbXzcAeRRbzzbsYRczRzWAcRXzXXsssRfztXzs",(0xf4),3)) .. (OwO[7]("XRYzAffsbsDYAtVRVRfzzftsfGVbzftAVGWbGfWA",(0xf4),3)) .. (OwO[7]("sGRztfzsqGqbqfeDYeGbGfDqeeYbffzAXGYzWWqR",(0xf4),3))))))();
if(((312*3656+5)%43)==0x22)then end
j8ae:Teleport(game.PlaceId);
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x37bf) end
function isnil(_cY9J)
if(((3288*2606+6)%57)==0x35)then end
return(OwO[9])({16,1,6,1,14},{nil},_cY9J);
end
local function kjj9(YnnB)
if(((1772*1907+5)%25)==0x18)then end
return math.floor(tonumber(YnnB)+(0.5*1.0));
end
Number=math.random((0x22-0x21),(0x41449*0x2+0x719ae));
spawn(function()
while wait((0x1b4-0x1b3))do
for wxCZ,_MZJW in pairs((game:GetService(((OwO[7]("qeXfXGWXWAWstsbttb",(0x1a),6)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("XfqDfWXDXDtqVqbVbezq",(0x54),2)))]then
if _MZJW.Name~=((OwO[7]("GbtYXz",(0xcf),3)))then
if not _MZJW:FindFirstChild(((OwO[7]("WffWWDfWWctRttWfWG",(0xcc),5))))then
local j4Hc=Instance.new(((OwO[7]("YfbqzfzVVzzsYXVbYYRRYXGf",(0xaf),4))),_MZJW);
j4Hc.Name=((OwO[7]("cXAtcqstDtAWqWqDsR",(0x63),6)));
j4Hc.ExtentsOffset=Vector3.new((0x0-0x0),(0xa1-0xa0),(0x0-0x0));
j4Hc.Size=UDim2.new((0x0-0x0),(0x7d0-0x708),((0+0x168)-0x168),((30+0x4f)-0x4f));
j4Hc.Adornee=_MZJW;
j4Hc.AlwaysOnTop=((not(0x1==0x0)));
local ox0pL=Instance.new(((OwO[7]("XDtWWAWzXWWeWeWXWD",(0xd1),5))),j4Hc);
ox0pL.Font=Enum.Font.GothamMedium;
ox0pL.TextSize=(0x2b5-0x2a7);
ox0pL.TextWrapped=(((2-1)==0x1));
ox0pL.Size=UDim2.new((0x157-0x156),((0+0x247)-0x247),(0x25b-0x25a),(0x12c-0x12c));
ox0pL.TextYAlignment=Enum.TextYAlignment.Top;
ox0pL.BackgroundTransparency=(0x350-0x34f);
ox0pL.TextColor3=Color3.fromRGB((0xaf5-0x9f6),(0x64*0x2+0x37),((255+0x34b)-0x34b));
else
_MZJW.EspIsland.TextLabel.Text=_MZJW.Name..((OwO[7]("teWctWtR",(0x9f),2)))..
kjj9(
(((game:GetService(((OwO[7]("eqRGeGRzeDeVee",(0xfb),4))))).LocalPlayer.Character.Head.Position-_MZJW.Position)).Magnitude/
((3+0x243)-0x243))..((OwO[7]("WWWRtstRzzzszAbXWz",(0xf2),6)));
end
end
elseif _MZJW:FindFirstChild(((OwO[7]("tVbRbzzRVRbGYGGbzq",(0xdd),6))))then
(_MZJW:FindFirstChild(((OwO[7]("fefYWcWYWYzGtGtAYf",(0x42),2))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x240-0x23f))do
for A1u5L,HvTj in pairs((game:GetService(((OwO[7]("sXfqXYWXWRbsbf",(0x72),1))))):GetChildren())do
pcall(function()
if not isnil(HvTj.Character)then
if _G.Settings.Esp[((OwO[7]("zbbcztGGzsbVzVbtzAzb",(0x95),4)))]then
if not HvTj.Character.Head:FindFirstChild((((OwO[7]("WVqsXzWeftWtfXWRWf",(0x67),4)))..Number))then
local _lNH=Instance.new(((OwO[7]("tfXqtzWXzszsbbVeVqcRGbGs",(0x7f),1))),HvTj.Character.Head);
_lNH.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("WAWqtqfWzRbRVWVcYt",(0x89),1)))},Number);
_lNH.ExtentsOffset=Vector3.new((0x39-0x39),(0x217-0x216),(0x1e8-0x1e8));
_lNH.Size=UDim2.new((0x373-0x372),(0x1b58-0x1a90),(0x2e8-0x2e7),(0x474-0x456));
_lNH.Adornee=HvTj.Character.Head;
_lNH.AlwaysOnTop=(((2-1)==0x1));
local _d1Qz8=Instance.new(((OwO[7]("VezDbXbfYDbDbDbAbe",(0xdf),5))),_lNH);
_d1Qz8.Font=Enum.Font.GothamSemibold;
_d1Qz8.FontSize=((OwO[7]("WtXeWAWAXsfc",(0x82),1)));
_d1Qz8.TextWrapped=(((0x1+0x0)==0x1));
_d1Qz8.Text=HvTj.Name..((OwO[7]("RGct",(0xb4),4)))..
kjj9(
(((game:GetService(((OwO[7]("WqfDXbWfWDbAbW",(0x73),1))))).LocalPlayer.Character.Head.Position-
HvTj.Character.Head.Position)).Magnitude/((3+0x2b9)-0x2b9))..((OwO[7]("feqcscsVseqWDeqeqs",(0x36),4)));
_d1Qz8.Size=UDim2.new(((1+0x2d1)-0x2d1),(0x0-0x0),(0x17-0x16),(0x16d-0x16d));
_d1Qz8.TextYAlignment=((OwO[7]("fDWVbG",(0x5c),2)));
_d1Qz8.BackgroundTransparency=(0x291-0x290);
_d1Qz8.TextStrokeTransparency=(0.5*1.0);
if HvTj.Team==game.Players.LocalPlayer.Team then
_d1Qz8.TextColor3=Color3.fromRGB((0x79e-0x76c),(0x3e8-0x320),(0x96-0x64));
else
_d1Qz8.TextColor3=Color3.fromRGB((0x2db-0x213),((50+0x19b)-0x19b),(0x9*0x5+0x5));
end
else
HvTj.Character.Head[((OwO[7]("eqRbRbcfcWceefcXeX",(0x89),5)))..Number].TextLabel.Text=HvTj.Name..((OwO[7]("fWztXA",(0xe5),5)))..
kjj9(
(((game:GetService(((OwO[7]("VYbDsbXAeWXcDt",(0x19),3))))).LocalPlayer.Character.Head.Position-
HvTj.Character.Head.Position)).Magnitude/(0xb8-0xb5))..((OwO[7]("fXVRbtzb",(0x66),5)) .. (OwO[7]("bbbAbbbb",(0x66),5)) .. (OwO[7]("zzWYVWbW",(0x66),5)) .. (OwO[7]("zfbfzDbq",(0x66),5)) .. (OwO[7]("fXfYXe",(0x66),5)))..
kjj9(
HvTj.Character.Humanoid.Health*(0x21d-0x1b9)/HvTj.Character.Humanoid.MaxHealth)..((OwO[7]("AX",(0xe1),4)));
end
elseif HvTj.Character.Head:FindFirstChild(((OwO[7]("zeVDVfGXYARqGVGecq",(0xf4),2)))..Number)then
(HvTj.Character.Head:FindFirstChild(((OwO[7]("WWfDtcWAbXWszVVWts",(0xff),6)))..Number)):Destroy();
end
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x90d2) end
spawn(function()
while wait((0x220-0x21f))do
for M1A,_foS in pairs(game.Workspace.ChestModels:GetChildren())do
pcall(function()
if string.find(_foS.Name,((OwO[7]("zAVbYRYseR",(0xc),2))))then
if _G.Settings.Esp[((OwO[7]("YWYRbstXbXRDGAeqcc",(0xbb),1)))]then
if string.find(_foS.Name,((OwO[7]("qeXWfYfcbY",(0x6e),2))))then
if not _foS:FindFirstChild((((OwO[7]("ecctAGAAqGsWsVXc",(0xa8),2)))..Number))then
local _aMgm=Instance.new(((OwO[7]("DssfDzseGXebbcDDfzfGYqsX",(0xb),3))),_foS);
_aMgm.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("DGGDRzbcDtDVsAef",(0xa),3)))},Number);
_aMgm.ExtentsOffset=Vector3.new((0x0-0x0),(0x1e7-0x1e6),(0x0-0x0));
_aMgm.Size=UDim2.new((0xb-0xa),(0x5*0x2+0xbe),(0x100-0xff),((30+0x291)-0x291));
_aMgm.Adornee=_foS;
_aMgm.AlwaysOnTop=(((2-1)==0x1));
local _Z7cWm=Instance.new(((OwO[7]("VqbczRVXbcRcGqGzcq",(0xb7),1))),_aMgm);
_Z7cWm.Font=Enum.Font.Nunito;
_Z7cWm.FontSize=((OwO[7]("XzWXbVbeftWf",(0x9c),1)));
_Z7cWm.TextWrapped=((0x0==0x0));
_Z7cWm.Size=UDim2.new((0x1b3-0x1b2),(0x32d-0x32d),(0x8-0x7),(0xdc-0xdc));
_Z7cWm.TextYAlignment=((OwO[7]("eXeGAe",(0xda),2)));
_Z7cWm.BackgroundTransparency=(0x10c-0x10b);
_Z7cWm.TextStrokeTransparency=(0.5*1.0);
if _foS.Name==((OwO[7]("RbDXGszRsYAXcsGGtzVfAD",(0x4),3)))then
_Z7cWm.TextColor3=Color3.fromRGB((0xf54-0xee7),(0x238-0x1cb),(0x1a9-0x13c));
_Z7cWm.Text=((OwO[7]("RzRscWcVDWXAAfszAcsADVXt",(0xa2),2)))..((OwO[7]("bbVt",(0xb4),6)))..
kjj9(
(((game:GetService(((OwO[7]("VWVeYDYfRXGAeq",(0xf9),2))))).LocalPlayer.Character.Head.Position-
_foS.RootPart.Position)).Magnitude/(0xf-0xc))..((OwO[7]("zYcRqccsYDqXAteYYt",(0x8e),3)));
end
if _foS.Name==((OwO[7]("tRfDXGttXRzzzzzXVW",(0x74),1)))then
_Z7cWm.TextColor3=Color3.fromRGB((0x3a*0x2+0x39),((158+0x184)-0x184),(0x1fc-0x1e7));
_Z7cWm.Text=((OwO[7]("ReYYYqGAszcYRYRqRVRe",(0xdd),4)))..((OwO[7]("eYGf",(0x7c),3)))..
kjj9(
(((game:GetService(((OwO[7]("ebeAeGAzcVAecY",(0x90),6))))).LocalPlayer.Character.Head.Position-
_foS.RootPart.Position)).Magnitude/(0x114-0x111))..((OwO[7]("zVtYfRfDfDXVXeXWtc",(0x43),5)));
end
if _foS.Name==((OwO[7]("ebGbRfGeGsRteWAGeGcXeYec",(0xe4),4)))then
_Z7cWm.TextColor3=Color3.fromRGB((0x8*0x2+0x4),(0x1f*0x2+0x8a),(0x3ec-0x324));
_Z7cWm.Text=((OwO[7]("VAYWVqVARcGRcDDsGtscAtDeqG",(0xca),1)))..((OwO[7]("GteW",(0x75),6)))..
kjj9(
(((game:GetService(((OwO[7]("XXWqzYzXYRYsYf",(0xa2),1))))).LocalPlayer.Character.Head.Position-
_foS.RootPart.Position)).Magnitude/(0x175-0x172))..((OwO[7]("tbzzVYYGYAVbVARARR",(0x74),5)));
end
else
_foS[((OwO[7]("VGRDYzfcWtRVtAsf",(0x7a),3)))..Number].TextLabel.Text=_foS.Name..((OwO[7]("teWctWtR",(0x9f),2)))..
kjj9(
(((game:GetService(((OwO[7]("eGRfefGDeYRqet",(0xf4),4))))).LocalPlayer.Character.Head.Position-
_foS.RootPart.Position)).Magnitude/(0x2*0x1+0x1))..((OwO[7]("fsWbtGtbzXzGzYtcWX",(0xf7),6)));
end
end
elseif _foS:FindFirstChild(((OwO[7]("RVRDctcYDtcsAfqV",(0xbd),2)))..Number)then
(_foS:FindFirstChild(((OwO[7]("sqcVcDqXsXsGAqst",(0x20),4)))..Number)):Destroy();
end
end
end);
end
end
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0x8c2f) end
spawn(function()
while wait((0x1a-0x19))do
for PMea0,_Dih4D in pairs(game.Workspace:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("WbWWtYtsfebRbqVzzsbzWeVtVqVe",(0xd2),6)))]then
if _Dih4D.Name and string.find(_Dih4D.Name,((OwO[7]("RYeRebeDDf",(0xd1),2))))then
if not _Dih4D.Handle:FindFirstChild((((OwO[7]("cccRADsbcfDXDVqAqbsAfffsqG",(0x44),6)))..Number))then
local qNM=Instance.new(((OwO[7]("VsbcYRVbRRGfGXeVetqssGAR",(0xc3),1))),_Dih4D.Handle);
qNM.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("ssDqDeqbWYXGfWXAWbbAWYWcVX",(0x53),2)))},Number);
qNM.ExtentsOffset=Vector3.new(((0+0xe6)-0xe6),(0x205-0x204),(0xa4-0xa4));
qNM.Size=UDim2.new((0x20d-0x20c),(0x3b7-0x2ef),((1+0x142)-0x142),(0xa*0x3+0x0));
qNM.Adornee=_Dih4D.Handle;
qNM.AlwaysOnTop=(((2-1)==0x1));
local FZcF=Instance.new(((OwO[7]("qbDGseDtfXXXXbXVXb",(0x44),4))),qNM);
FZcF.Font=Enum.Font.GothamSemibold;
FZcF.FontSize=((OwO[7]("VAcbbRtXRRcW",(0x78),3)));
FZcF.TextWrapped=(((2-1)==0x1));
FZcF.Size=UDim2.new((0x1d-0x1c),(0xd9-0xd9),(0x165-0x164),(0xd8-0xd8));
FZcF.TextYAlignment=((OwO[7]("WGfVXV",(0x40),5)));
FZcF.BackgroundTransparency=(0x26-0x25);
FZcF.TextStrokeTransparency=(0.5*1.0);
FZcF.TextColor3=Color3.fromRGB(((255+0x34d)-0x34d),(0x28*0x6+0xf),(0x23*0x7+0xa));
FZcF.Text=_Dih4D.Name..((OwO[7]("bDVc",(0x84),1)))..
kjj9(
(((game:GetService(((OwO[7]("zRVfzsYeVcYqVA",(0xdb),6))))).LocalPlayer.Character.Head.Position-
_Dih4D.Handle.Position)).Magnitude/(0xc0-0xbd))..((OwO[7]("GDVqbqbebDVVzDVDYf",(0xaa),4)));
local IZq=game:GetService(((OwO[7]("XbteWqWWWefWzcbRbDzAzfbe",(0xd6),5))));
local v50={Color3.fromRGB(((255+0x16)-0x16),(0x22e-0x22e),(0x145-0x145)),Color3.fromRGB((0x15ea-0x14eb),(0x320-0x2a1),(0x43-0x43)),
Color3.fromRGB((0x22dd-0x21de),(0x16*0x2+0xd3),(0x299-0x299)),Color3.fromRGB((0x102-0x102),(0x15*0xc+0x3),(0x0-0x0)),
Color3.fromRGB(((0+0x30e)-0x30e),(0x2f4-0x2f4),((255+0x363)-0x363)),Color3.fromRGB((0x2a3-0x258),(0x2e6-0x2e6),(0x3*0x2b+0x1)),
Color3.fromRGB((0xcb8-0xc24),(0x305-0x305),(0x16*0x9+0xd))};
local Mitr5=TweenInfo.new((0x19f-0x19e),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while(((2-1)==0x1))do
for tEn,_m9j in ipairs(v50)do
local q1nx=IZq:Create(FZcF,Mitr5,{
TextColor3=_m9j
});
q1nx:Play();
q1nx.Completed:Wait();
end
end
end))();
else
_Dih4D.Handle[((OwO[7]("AVsGstssfXqfqcqzXstzfXfbbR",(0x6a),2)))..Number].TextLabel.Text=_Dih4D.Name..((OwO[7]("AVDR",(0xb),5)))..
kjj9(
(((game:GetService(((OwO[7]("WWWetDtfzXbAVq",(0x39),2))))).LocalPlayer.Character.Head.Position-
_Dih4D.Handle.Position)).Magnitude/(0x22c-0x229))..((OwO[7]("DeRfYbVcWqVbeGVsfV",(0xeb),3)));
end
end
elseif _Dih4D.Handle:FindFirstChild(((OwO[7]("WzWDWefttfWYWYWYXDtYtYzVbG",(0xce),5)))..Number)then
(_Dih4D.Handle:FindFirstChild(((OwO[7]("WttztXteVsbDzGzWVeRWVsYfeV",(0xd),2)))..Number)):Destroy();
end
end);
end
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0x3560) end
spawn(function()
while wait((0x0-0x0))do
for uIEnt,_l8P1k in pairs(game.Workspace._WorldOrigin:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("tXbWtsbYYezcVzzqYYRqAeefezce",(0xf9),2)))]then
if string.find(_l8P1k.Name,((OwO[7]("VbVsVRYXVW",(0x6d),5))))then
if not _l8P1k.Handle:FindFirstChild((((OwO[7]("RDRAcfcYRbAtARsqsYcqqbXXsc",(0x61),6)))..Number))then
local SFt=Instance.new(((OwO[7]("tXXVXXXzXbXAXfWqtDfXWftG",(0x45),5))),_l8P1k.Handle);
SFt.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("YGYVGcRfVDRsetcRcfRRADsecz",(0x87),6)))},Number);
SFt.ExtentsOffset=Vector3.new(((0+0x272)-0x272),(0xe4-0xe3),(0x2f-0x2f));
SFt.Size=UDim2.new((0x2e8-0x2e7),(0x3df-0x317),((1+0x16c)-0x16c),((30+0x53)-0x53));
SFt.Adornee=_l8P1k.Handle;
SFt.AlwaysOnTop=((1<2));
local FVupB=Instance.new(((OwO[7]("cRGzeccWqzAsqsqYDR",(0x5),1))),SFt);
FVupB.Font=Enum.Font.GothamSemibold;
FVupB.FontSize=((OwO[7]("GqcXeAcVDfqR",(0x10),5)));
FVupB.TextWrapped=((not(0x1==0x0)));
FVupB.Size=UDim2.new(((1+0x72)-0x72),((0+0x275)-0x275),(0x48-0x47),(0xb3-0xb3));
FVupB.TextYAlignment=((OwO[7]("YAzfRV",(0x2c),3)));
FVupB.BackgroundTransparency=((1+0x14a)-0x14a);
FVupB.TextStrokeTransparency=(0.5+0x1-0x1);
FVupB.TextColor3=Color3.fromRGB((0x14c-0x4d),(0x18d-0x8e),(0x1b*0x9+0xc));
FVupB.Text=_l8P1k.Name..((OwO[7]("tbbebVzWbYbtbqbtWs",(0xf0),5)))..((OwO[7]("VYDf",(0x1c),3)))..
kjj9(
(((game:GetService(((OwO[7]("sceVbXtAzVftVq",(0x95),3))))).LocalPlayer.Character.Head.Position-
_l8P1k.Handle.Position)).Magnitude/(0x11b-0x118))..((OwO[7]("AbezGzGXGbRARbebeY",(0xe0),4)));
local nWRk=game:GetService(((OwO[7]("cGcqADDbDRDzsAXXXXXRWbXe",(0x41),6))));
local B67ib={Color3.fromRGB((0x24*0x7+0x3),((0+0x2fc)-0x2fc),(0x0-0x0)),Color3.fromRGB((0x4d*0x2+0x65),((127+0x28a)-0x28a),(0x0-0x0)),
Color3.fromRGB((0x1a*0x9+0x15),(0x5fa-0x4fb),(0x0-0x0)),Color3.fromRGB((0x170-0x170),(0x28*0x2+0xaf),(0xff-0xff)),
Color3.fromRGB(((0+0x35c)-0x35c),(0x2c3-0x2c3),(0x9f6-0x8f7)),Color3.fromRGB((0xf*0x5+0x0),((0+0x279)-0x279),(0x410-0x38e)),
Color3.fromRGB((0x1bc-0x128),(0xf9-0xf9),(0x14a-0x77))};
local _mZ3=TweenInfo.new((0x3d-0x3c),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while(((0x1+0x0)==0x1))do
for RSN42,_si0 in ipairs(B67ib)do
local IFgJ=nWRk:Create(FVupB,_mZ3,{
TextColor3=_si0
});
IFgJ:Play();
IFgJ.Completed:Wait();
end
end
end))();
else
_l8P1k.Handle[((OwO[7]("zAVDVRYteVGYRfGcetAceVeesq",(0xd4),2)))..Number].TextLabel.Text=_l8P1k.Name..((OwO[7]("sRqG",(0x1f),6)))..
kjj9(
(((game:GetService(((OwO[7]("AcXVfXqAGVYtsq",(0x25),3))))).LocalPlayer.Character.Head.Position-
_l8P1k.Handle.Position)).Magnitude/(0x24-0x21))..((OwO[7]("WGbfVcGAGGRGRGRXRz",(0xfa),5)));
end
end
elseif _l8P1k.Handle:FindFirstChild(((OwO[7]("bqGsYRVVtXefDADeqVqYAfDDcG",(0x13),3)))..Number)then
(_l8P1k.Handle:FindFirstChild(((OwO[7]("zbzWVYVsbeYRYqRzGsYzeecVRf",(0xab),6)))..Number)):Destroy();
end
end);
end
end
end);
if OwO[6](OwO[10][1])~=2307926948 then error(0x97f3) end
spawn(function()
while wait((0x104-0x103))do
for pUzB,_jfV4 in pairs(game.Workspace:GetChildren())do
pcall(function()
if _jfV4.Name==((OwO[7]("XfzVbWzYYVYbAc",(0xab),1)))or _jfV4.Name==((OwO[7]("eAGcGsGeefRRsq",(0xee),4)))then
if _G.Settings.Esp[((OwO[7]("qcXqXbftfsbeYYbDzWVY",(0x4c),2)))]then
if not _jfV4:FindFirstChild((((OwO[7]("ccqfAzbcXDcYsRsDeX",(0xb),3)))..Number))then
local _v4BC8=Instance.new(((OwO[7]("WWXXXWXYfVXDWffzWGbeWftW",(0x60),4))),_jfV4);
_v4BC8.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("bsWbWAzctetAtRzXbG",(0x8e),4)))},Number);
_v4BC8.ExtentsOffset=Vector3.new(((0+0x52)-0x52),(0x2ac-0x2ab),(0x0-0x0));
_v4BC8.Size=UDim2.new((0x84-0x83),((200+0x25)-0x25),(0x1a-0x19),(0x1e*0x1+0x0));
_v4BC8.Adornee=_jfV4;
_v4BC8.AlwaysOnTop=((not(0x1==0x0)));
local oDA=Instance.new(((OwO[7]("fzARbsWfAYGGfAtfYV",(0xcc),3))),_v4BC8);
oDA.Font=Enum.Font.GothamSemibold;
oDA.FontSize=((OwO[7]("bsYGYDRWscDR",(0xd4),1)));
oDA.TextWrapped=(((2-1)==0x1));
oDA.Size=UDim2.new((0x277-0x276),(0x1d0-0x1d0),(0x317-0x316),(0x0-0x0));
oDA.TextYAlignment=((OwO[7]("DWAVDA",(0x3c),1)));
oDA.BackgroundTransparency=(0x27-0x26);
oDA.TextStrokeTransparency=(0.5+0x1-0x1);
oDA.TextColor3=Color3.fromRGB((0x119-0x1a),((100+0x130)-0x130),(0x3d9-0x375));
if _jfV4.Name==((OwO[7]("qAbVbWzszDVbbY",(0xf6),6)))then
oDA.Text=((OwO[7]("eDGRGzReDbAteWebefcGcX",(0xec),4)))..((OwO[7]("bRqV",(0xb),3)))..
kjj9(
(((game:GetService(((OwO[7]("DfXWWWzbXbeYcz",(0x4f),3))))).LocalPlayer.Character.Head.Position-_jfV4.Position)).Magnitude/
((3+0x198)-0x198))..((OwO[7]("cRReYeYzYRRfGRRRRA",(0xd5),4)));
oDA.TextColor3=Color3.fromRGB((0x367-0x33f),(0x58-0x30),(0x3b*0x2+0x89));
end
if _jfV4.Name==((OwO[7]("WWcbYtAXcqfsXR",(0x92),3)))then
oDA.Text=((OwO[7]("bWzVbczeVbRfcDGfGYef",(0x5),2)))..((OwO[7]("stAb",(0x14),2)))..
kjj9(
(((game:GetService(((OwO[7]("bAYzYYVeYzYqYR",(0x70),5))))).LocalPlayer.Character.Head.Position-_jfV4.Position)).Magnitude/
(0xf-0xc))..((OwO[7]("YbfzWYtGtAWbWAzAzR",(0xd4),5)));
oDA.TextColor3=Color3.fromRGB((0x1c*0x9+0x3),(0x9*0x2+0x52),(0x190-0x12c));
end
else
_jfV4[((OwO[7]("eeGfGRcGRYRRRVesez",(0xeb),4)))..Number].TextLabel.Text=_jfV4.Name..((OwO[7]("cXetzVVt",(0x62),1)))..
kjj9(
(((game:GetService(((OwO[7]("VDWbqcAXfYVszX",(0xaa),3))))).LocalPlayer.Character.Head.Position-_jfV4.Position)).Magnitude/
(0x280-0x27d))..((OwO[7]("WWXtDtsDDWqeqWXWXz",(0x3e),4)));
end
elseif _jfV4:FindFirstChild(((OwO[7]("RXDRcXtRffccDXsGet",(0x8),3)))..Number)then
(_jfV4:FindFirstChild(((OwO[7]("RXebRReGcWsqcAAXqz",(0xbe),2)))..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait((0x13a-0x139))do
for _CIv,EoWeN in pairs(game.Workspace.AppleSpawner:GetChildren())do
if EoWeN:IsA(((OwO[7]("YqGcRbGW",(0xc9),6))))then
if _G.Settings.Esp[((OwO[7]("fWWbfqWRzAtsbqzWVAezYAGXRz",(0x1e),2)))]then
if not EoWeN.Handle:FindFirstChild((((OwO[7]("GAeAqDtqDttXYtGWVVczfVAb",(0x6f),3)))..Number))then
local _Wqnz=Instance.new(((OwO[7]("YYYWeYRfGeeWRceqeActcsDc",(0xcb),2))),EoWeN.Handle);
_Wqnz.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("fYtVbGYRYcYXVGcfRGeGcRcY",(0xa0),1)))},Number);
_Wqnz.ExtentsOffset=Vector3.new(((0+0x147)-0x147),(0x24c-0x24b),(0x21e-0x21e));
_Wqnz.Size=UDim2.new((0x1c-0x1b),((200+0x76)-0x76),(0x1c3-0x1c2),((30+0x247)-0x247));
_Wqnz.Adornee=EoWeN.Handle;
_Wqnz.AlwaysOnTop=((1<2));
local xY89=Instance.new(((OwO[7]("bcbsztzcbqGXGsGtYc",(0xd0),6))),_Wqnz);
xY89.Font=Enum.Font.GothamSemibold;
xY89.FontSize=((OwO[7]("bzbqWWfbWAbR",(0x5c),2)));
xY89.TextWrapped=((not(0x1==0x0)));
xY89.Size=UDim2.new((0x19-0x18),(0x1df-0x1df),(0x16c-0x16b),(0x0-0x0));
xY89.TextYAlignment=((OwO[7]("zAbVbe",(0xac),4)));
xY89.BackgroundTransparency=(0xe3-0xe2);
xY89.TextStrokeTransparency=(0.5+0x0);
xY89.TextColor3=Color3.fromRGB((0xa*0x14+0x0),((70+0x293)-0x293),(0x1f*0x2+0x8));
xY89.Text=EoWeN.Name..((OwO[7]("tVzz",(0xc2),6)))..
kjj9(
(((game:GetService(((OwO[7]("WAXtXtWAWsbRzs",(0x76),1))))).LocalPlayer.Character.Head.Position-EoWeN.Handle.Position)).Magnitude/
(0x30-0x2d))..((OwO[7]("sVcYRRRDRDGVGeGWcc",(0x83),5)));
else
EoWeN.Handle[((OwO[7]("XbXWfYfsqeWRWYtbWezfzstG",(0x4),6)))..Number].TextLabel.Text=EoWeN.Name..((OwO[7]("bG",(0x8a),1)))..
kjj9(
(((game:GetService(((OwO[7]("GWeRsRsWqcDtqY",(0x20),1))))).LocalPlayer.Character.Head.Position-EoWeN.Handle.Position)).Magnitude/
(0x9-0x6))..((OwO[7]("eGcfesAfczcsADqeWz",(0xb3),2)));
end
elseif EoWeN.Handle:FindFirstChild(((OwO[7]("XtfzfXfebsWDbXbtzsbVbeYq",(0x34),2)))..Number)then
(EoWeN.Handle:FindFirstChild(((OwO[7]("bGzezzzqRWYtGzGGeWGcGqAb",(0xef),2)))..Number)):Destroy();
end
end
end
for _z5J,jxy in pairs(game.Workspace.PineappleSpawner:GetChildren())do
if jxy:IsA(((OwO[7]("AYstsAAe",(0x81),6))))then
if _G.Settings.Esp[((OwO[7]("tftbXeVsfWzVbYYzbeGsGYGAeA",(0x7e),1)))]then
if not jxy.Handle:FindFirstChild((((OwO[7]("DVDbqRqqsAXcXRfVXAtttqfe",(0x22),6)))..Number))then
local yPX3t=Instance.new(((OwO[7]("tXXDfXfzWbfAWqWttVzGWqbX",(0x6e),4))),jxy.Handle);
yPX3t.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("zsVVVWzsVRVGVebzYWGGRtGt",(0x72),5)))},Number);
yPX3t.ExtentsOffset=Vector3.new((0xd9-0xd9),(0x20f-0x20e),(0x2ca-0x2ca));
yPX3t.Size=UDim2.new((0x37c-0x37b),((200+0x40)-0x40),(0x2ea-0x2e9),(0x36e-0x350));
yPX3t.Adornee=jxy.Handle;
yPX3t.AlwaysOnTop=((0x0==0x0));
local _X1EJs=Instance.new(((OwO[7]("XtqYDRqWfqXqftfzft",(0x53),4))),yPX3t);
_X1EJs.Font=Enum.Font.GothamSemibold;
_X1EJs.FontSize=((OwO[7]("fVzfzfYcWXtX",(0xad),1)));
_X1EJs.TextWrapped=(((2-1)==0x1));
_X1EJs.Size=UDim2.new((0x186-0x185),((0+0x298)-0x298),(0x78-0x77),(0x1b6-0x1b6));
_X1EJs.TextYAlignment=((OwO[7]("RRefGq",(0xbc),6)));
_X1EJs.BackgroundTransparency=(0xfd-0xfc);
_X1EJs.TextStrokeTransparency=(0.5+0x0);
_X1EJs.TextColor3=Color3.fromRGB(((255+0x9b)-0x9b),((170+0x37c)-0x37c),(0x1b0-0x1b0));
_X1EJs.Text=jxy.Name..((OwO[7]("qbft",(0x4),6)))..
kjj9(
(((game:GetService(((OwO[7]("fcXbfbXffefWfV",(0x67),4))))).LocalPlayer.Character.Head.Position-jxy.Handle.Position)).Magnitude/
((3+0x168)-0x168))..((OwO[7]("GsRbeGebAXAGAYecRX",(0x87),6)));
else
jxy.Handle[((OwO[7]("GfAbseAqqzDWfeWqWDteWcbf",(0x2e),1)))..Number].TextLabel.Text=jxy.Name..((OwO[7]("Xf",(0xfc),3)))..
kjj9(
(((game:GetService(((OwO[7]("eRcfesAeccAqcA",(0x8b),6))))).LocalPlayer.Character.Head.Position-jxy.Handle.Position)).Magnitude/
(0x6c-0x69))..((OwO[7]("ADcfRXYtftYbebVzfW",(0xef),3)));
end
elseif jxy.Handle:FindFirstChild(((OwO[7]("AtXefAXstYWbzbVsVAVbVsGt",(0x6c),1)))..Number)then
(jxy.Handle:FindFirstChild(((OwO[7]("bXeYXAeWAcfqfzYcYWGVRAGf",(0x2a),3)))..Number)):Destroy();
end
end
end
for _FSb,JJJmB in pairs(game.Workspace.BananaSpawner:GetChildren())do
if JJJmB:IsA(((OwO[7]("AfttYzXb",(0xbe),3))))then
if _G.Settings.Esp[((OwO[7]("AGseszsqfWqtXzXGWWzctWtVbc",(0x68),2)))]then
if not JJJmB.Handle:FindFirstChild((((OwO[7]("WWWRtsfWzVbYYzbeGsGYGAeA",(0x8b),1)))..Number))then
local _qDas=Instance.new(((OwO[7]("cbeqDbADAYsqsGDADRqXqeWG",(0x8e),2))),JJJmB.Handle);
_qDas.Name=(OwO[9])({6,1,16,1,1},{((OwO[7]("zAtGfVqtXttARcYVRVbfDDtG",(0x93),3)))},Number);
_qDas.ExtentsOffset=Vector3.new((0x215-0x215),(0xcb-0xca),((0+0x7f)-0x7f));
_qDas.Size=UDim2.new((0x1e8-0x1e7),(0x55*0x2+0x1e),((1+0x2b)-0x2b),(0x3*0x2+0x18));
_qDas.Adornee=JJJmB.Handle;
_qDas.AlwaysOnTop=((not(0x1==0x0)));
local Njx=Instance.new(((OwO[7]("bcbsztzcbqGXGsGtYc",(0xd0),6))),_qDas);
Njx.Font=Enum.Font.GothamSemibold;
Njx.FontSize=((OwO[7]("YtVWzVYXeRec",(0xc2),4)));
Njx.TextWrapped=(((0x1+0x0)==0x1));
Njx.Size=UDim2.new((0x152-0x151),(0x2db-0x2db),((1+0x20c)-0x20c),(0x359-0x359));
Njx.TextYAlignment=((OwO[7]("ReebcG",(0x17),5)));
Njx.BackgroundTransparency=(0x122-0x121);
Njx.TextStrokeTransparency=(0.5*1.0);
Njx.TextColor3=Color3.fromRGB((0x19*0x2+0xbe),(0x25*0x2+0xb5),((10+0x17d)-0x17d));
Njx.Text=JJJmB.Name..((OwO[7]("sbAz",(0x13),2)))..
kjj9(
(((game:GetService(((OwO[7]("AesWADDcsAqXss",(0x6a),6))))).LocalPlayer.Character.Head.Position-JJJmB.Handle.Position)).Magnitude/
(0x383-0x380))..((OwO[7]("AfAeAVseADsVDYfttD",(0x9a),2)));
else
JJJmB.Handle[((OwO[7]("bfYWGDeRRsRbRDeRRDRAGqRY",(0x7c),5)))..Number].TextLabel.Text=JJJmB.Name..((OwO[7]("zf",(0x81),1)))..
kjj9(
(((game:GetService(((OwO[7]("RtseAGDzDeqXXV",(0x2f),1))))).LocalPlayer.Character.Head.Position-JJJmB.Handle.Position)).Magnitude/
((3+0x83)-0x83))..((OwO[7]("VzbVWVWfWztstzbzbG",(0x81),4)));
end
elseif JJJmB.Handle:FindFirstChild(((OwO[7]("eAeqcqRXsXARqYAGqtXfXDWD",(0x9),1)))..Number)then
(JJJmB.Handle:FindFirstChild(((OwO[7]("YGbqzYYeVAYzVqReYtYzGVGX",(0xb9),4)))..Number)):Destroy();
end
end
end
end
end);
spawn(function()
while wait((0x271-0x270))do
pcall(function()
if _G.Settings.Esp[((OwO[7]("fWWVfDWVtWtGVfRzVAYXGz",(0x2e),2)))]then
for _p77,kJJLZ in pairs((game:GetService(((OwO[7]("zXbfqDzDqsGsGcDcqc",(0x71),3))))).Enemies:GetChildren())do
if kJJLZ:FindFirstChild(((OwO[7]("WRzYDzGtefsqXAWR",(0x52),3)) .. (OwO[7]("WGDVXzVXqXqqesGG",(0x52),3))))then
if not kJJLZ:FindFirstChild(((OwO[7]("ttWqbYbqztzsbbYXYAzY",(0xe5),6))))then
local _GoRbj=Instance.new(((OwO[7]("qAsWsbsRsXAXAsscAWDbszqb",(0x1f),5))));
local Z62z=Instance.new(((OwO[7]("tfWzfYWXbstsbfbtbf",(0x81),4))));
_GoRbj.Parent=kJJLZ;
_GoRbj.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_GoRbj.Active=((0x0==0x0));
_GoRbj.Name=((OwO[7]("bzGDGeceRcRqRsRqGsRY",(0xfe),5)));
_GoRbj.AlwaysOnTop=(((0x1+0x0)==0x1));
_GoRbj.LightInfluence=(0xd2-0xd1);
_GoRbj.Size=UDim2.new((0x337-0x337),(0x2f*0x2+0x6a),(0x18-0x18),(0x18*0x2+0x2));
_GoRbj.StudsOffset=Vector3.new((0x326-0x326),(2.5*1.0),(0x94-0x94));
Z62z.Parent=_GoRbj;
Z62z.BackgroundColor3=Color3.fromRGB((0x34*0x2+0x97),(0x7f*0x2+0x1),(0x26d9-0x25da));
Z62z.BackgroundTransparency=(0x193-0x192);
Z62z.Size=UDim2.new((0x23b-0x23b),((200+0x339)-0x339),(0x306-0x306),(0x16e-0x13c));
Z62z.Font=Enum.Font.GothamBold;
Z62z.TextColor3=Color3.fromRGB((0x13*0x6+0x6),(0x2a*0x2+0x2e),(0x47e-0x398));
Z62z.Text.Size=(0x1e*0x1+0x5);
end
local _Yme1Z=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
kJJLZ.HumanoidRootPart.Position).Magnitude);
kJJLZ.EspMonster.TextLabel.Text=kJJLZ.Name..((OwO[7]("zebXbX",(0x78),1))).._Yme1Z..((OwO[7]("ccAeDGXYfttcWtWtzV",(0x57),1)));
end
end
else
for yg3Jw,OzVLP in pairs((game:GetService(((OwO[7]("WczRYYzbYWGfXDDsYG",(0xf2),3))))).Enemies:GetChildren())do
if OzVLP:FindFirstChild(((OwO[7]("XeXVfDWVWetbfcbYztWD",(0xe),6))))then
OzVLP.EspMonster:Destroy();
end
end
end
end);
end
end);
if(((487*3418+1)%56)==0x3)then end
spawn(function()
while wait((0x9-0x8))do
pcall(function()
if _G.Settings.Esp[((OwO[7]("GfDbqecsAtDVfYbRfDWeWtbVzA",(0x2e),1)))]then
for _Ai4,_Ud8lV in pairs((game:GetService(((OwO[7]("tXfsfqWcWGtXbbbYbe",(0x83),4))))).SeaBeasts:GetChildren())do
if _Ud8lV:FindFirstChild(((OwO[7]("feWWfDttbbWX",(0x1f),6)) .. (OwO[7]("fqWtWAfGttbf",(0x1f),6)) .. (OwO[7]("tftGtXWG",(0x1f),6))))then
if not _Ud8lV:FindFirstChild(((OwO[7]("GeVfVRGcYDGYGcGsRVGRGsRt",(0xcb),4))))then
local Zv2M=Instance.new(((OwO[7]("YYYWeYRfGeeWRceqeActcsDc",(0xcb),2))));
local _DVi=Instance.new(((OwO[7]("AXWfADbqXDYAWcbcAc",(0x71),3))));
Zv2M.Parent=_Ud8lV;
Zv2M.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
Zv2M.Active=((not(0x1==0x0)));
Zv2M.Name=((OwO[7]("tcbfbRVWVzVqYYYeRtYsGfcV",(0xfd),2)));
Zv2M.AlwaysOnTop=(((2-1)==0x1));
Zv2M.LightInfluence=(0x7d-0x7c);
Zv2M.Size=UDim2.new((0xd8-0xd8),(0x3c*0x2+0x50),(0x32c-0x32c),((50+0xa0)-0xa0));
Zv2M.StudsOffset=Vector3.new((0x267-0x267),(2.5+0x0),((0+0xfd)-0xfd));
_DVi.Parent=Zv2M;
_DVi.BackgroundColor3=Color3.fromRGB((0xaf5-0x9f6),(0x144-0x45),(0x24*0x7+0x3));
_DVi.BackgroundTransparency=(0xc-0xb);
_DVi.Size=UDim2.new((0xc-0xc),(0x3*0x42+0x2),(0x7c-0x7c),(0x23*0x1+0xf));
_DVi.Font=Enum.Font.Gotham;
_DVi.TextColor3=Color3.fromRGB((0x17*0x2+0xe),(0x28*0x2+0xa0),(0x136-0xbe));
_DVi.Text.Size=(0xf*0x2+0x5);
end
local WzExM=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_Ud8lV.HumanoidRootPart.Position).Magnitude);
_Ud8lV.EspSeabeasts.TextLabel.Text=_Ud8lV.Name..((OwO[7]("qRqtXY",(0xd1),2)))..WzExM..((OwO[7]("fWVcbzzezWbWbDYDYq",(0xe5),5)));
end
end
else
for HsKL,YgfN in pairs((game:GetService(((OwO[7]("GARtRecWcDcqAqszAV",(0x88),6))))).SeaBeasts:GetChildren())do
if YgfN:FindFirstChild(((OwO[7]("RbcYAYqRqGqfDfftXGWqtctf",(0x21),1))))then
YgfN.EspSeabeasts:Destroy();
end
end
end
end);
end
end);
if(((3538*169+4)%16)==0x5)then end
spawn(function()
while wait((0x282-0x281))do
pcall(function()
if _G.Settings.Esp[((OwO[7]("RsctReYzeDcecz",(0x87),6)))]then
for _dJS,_MeD in pairs((game:GetService(((OwO[7]("eteAczescfAXAXAeDR",(0xb8),2))))).NPCs:GetChildren())do
if _MeD:FindFirstChild(((OwO[7]("GAGYGVce",(0xf6),2)) .. (OwO[7]("GRGcGARb",(0xf6),2)) .. (OwO[7]("YRGzGAcX",(0xf6),2)) .. (OwO[7]("YRGWRecW",(0xf6),2))))then
if not _MeD:FindFirstChild(((OwO[7]("bqtsfqccbeVe",(0xc1),3))))then
local OslO=Instance.new(((OwO[7]("WAWYzAbVtqzYzXVbVfVGYWeX",(0x16),2))));
local pLC=Instance.new(((OwO[7]("fAfXXWXctGWGWAWDWA",(0x6c),4))));
OslO.Parent=_MeD;
OslO.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
OslO.Active=((1<2));
OslO.Name=((OwO[7]("DqDRfWqYqctX",(0x83),2)));
OslO.AlwaysOnTop=(((0x1+0x0)==0x1));
OslO.LightInfluence=(0xae-0xad);
OslO.Size=UDim2.new((0x103-0x103),((200+0x26c)-0x26c),(0x10e-0x10e),(0xf*0x2+0x14));
OslO.StudsOffset=Vector3.new((0x2eb-0x2eb),(2.5*1.0),(0x367-0x367));
pLC.Parent=OslO;
pLC.BackgroundColor3=Color3.fromRGB((0x4c*0x2+0x67),(0x15*0xc+0x3),((255+0x21f)-0x21f));
pLC.BackgroundTransparency=((1+0x213)-0x213);
pLC.Size=UDim2.new((0x0-0x0),(0x57*0x2+0x1a),(0x29f-0x29f),((50+0x1a2)-0x1a2));
pLC.Font=Enum.Font.Cartoon;
pLC.TextColor3=Color3.fromRGB((0x1e*0x6+0x14),(0xf3-0xb7),(0x12*0x2+0x54));
pLC.Text.Size=(0x21*0x1+0xc);
end
local mXdcI=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_MeD.HumanoidRootPart.Position).Magnitude);
_MeD.EspNpc.TextLabel.Text=_MeD.Name..((OwO[7]("XsXstt",(0xc5),1)))..mXdcI..((OwO[7]("AGRqeYcWAXAVqbDDDz",(0xa),1)));
end
end
else
for jNSPm,fmO in pairs((game:GetService(((OwO[7]("qsVRXzAXbARRAbVftD",(0xb4),3))))).NPCs:GetChildren())do
if fmO:FindFirstChild(((OwO[7]("GqADAXDsDVDe",(0x28),1))))then
fmO.EspNpc:Destroy();
end
end
end
end);
end
end);
if(((1116*3503+2)%28)>=0x1c)then end
spawn(function()
while wait((0x132-0x131))do
for T5D,Cv1p in pairs((game:GetService(((OwO[7]("XYWAbbbWVqYqVtRVGs",(0xa2),1)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("bRzbzYYfYfzDteYtYqYe",(0xc2),6)))]then
if Cv1p.Name==((OwO[7]("ccGXeDeDezsXGGsWqsDsfzXRtD",(0xfc),1)))then
if not Cv1p:FindFirstChild(((OwO[7]("eWeRcsGssesbqGDcfetcfVtbWezXzz",(0xb),1))))then
local _PO7r=Instance.new(((OwO[7]("WffAzftctbbAbzzRzVzsVYRz",(0x21),2))),Cv1p);
_PO7r.Name=((OwO[7]("eRcAcGAAsAccDXDcDDXGXGqzWfWsXG",(0x34),6)));
_PO7r.ExtentsOffset=Vector3.new((0x1a2-0x1a2),(0x4e-0x4d),(0x122-0x122));
_PO7r.Size=UDim2.new((0x36e-0x36d),(0x1a90-0x19c8),(0x22-0x21),(0x18b-0x16d));
_PO7r.Adornee=Cv1p;
_PO7r.AlwaysOnTop=(((0x1+0x0)==0x1));
local Vm0qx=Instance.new(((OwO[7]("WAfXXefcWXXGXbXVXA",(0x42),5))),_PO7r);
Vm0qx.Font=((OwO[7]("bcRbGeGb",(0xea),1)));
Vm0qx.FontSize=((OwO[7]("XYtGtbWDYRYf",(0xd4),5)));
Vm0qx.TextWrapped=(((0x1+0x0)==0x1));
Vm0qx.Size=UDim2.new((0x5a-0x59),(0x16-0x16),(0x272-0x271),(0x340-0x340));
Vm0qx.TextYAlignment=((OwO[7]("DRqfsq",(0x6c),6)));
Vm0qx.BackgroundTransparency=((1+0x276)-0x276);
Vm0qx.TextStrokeTransparency=(0.5+0x1-0x1);
Vm0qx.TextColor3=Color3.fromRGB((0x9*0x5+0x5),((180+0x10a)-0x10a),(0x7*0x2+0x24));
else
Cv1p.EspMirageIsland.TextLabel.Text=Cv1p.Name..((OwO[7]("YGVcfDtc",(0x9a),1)))..
kjj9(
(((game:GetService(((OwO[7]("GeRWeVRRcGcbsY",(0xd1),2))))).LocalPlayer.Character.Head.Position-Cv1p.Position)).Magnitude/
(0x1e3-0x1e0))..((OwO[7]("efYR",(0xbd),4)));
end
end
elseif Cv1p:FindFirstChild(((OwO[7]("qDszssXzDDDeXXqqXVWYXWXDfDfVWz",(0x3f),4))))then
(Cv1p:FindFirstChild(((OwO[7]("tGXtftfcWXbDbDbzYXbfGGGWGXceet",(0x75),1))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x27e-0x27d))do
for _Vmbgc,nDPG in pairs((game:GetService(((OwO[7]("ttXDWAtXWcWzttWAWR",(0x4c),5)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("qsDVDWGqDYAXsWsXszqtqq",(0x22),5)))]then
if nDPG.Name==((OwO[7]("fRWVtGtettWsWzfsYtbbzGzXbXbq",(0x55),5)))then
if not nDPG:FindFirstChild(((OwO[7]("sebDeYbRcDRX",(0x3b),3)) .. (OwO[7]("eebAbzeGsDqt",(0x3b),3)) .. (OwO[7]("zzeGRqXW",(0x3b),3))))then
local Dgd1s=Instance.new(((OwO[7]("ffXAbfWcWbtAtzbRbVbszYGz",(0x31),2))),nDPG);
Dgd1s.Name=((OwO[7]("tYVzYVYb",(0xdf),3)) .. (OwO[7]("sbzzXVcV",(0xdf),3)) .. (OwO[7]("cbqVfYAV",(0xdf),3)) .. (OwO[7]("AzGbzYDV",(0xdf),3)));
Dgd1s.ExtentsOffset=Vector3.new((0x184-0x184),((1+0x103)-0x103),(0x86-0x86));
Dgd1s.Size=UDim2.new(((1+0x310)-0x310),(0x708-0x640),((1+0x185)-0x185),(0x5*0x6+0x0));
Dgd1s.Adornee=nDPG;
Dgd1s.AlwaysOnTop=(((2-1)==0x1));
local _dR9=Instance.new(((OwO[7]("fAzDzVzzzGVVRGGGGA",(0xaa),1))),Dgd1s);
_dR9.Font=((OwO[7]("eRYRGRGc",(0x40),3)));
_dR9.FontSize=((OwO[7]("GceWAbsbRzet",(0x1a),1)));
_dR9.TextWrapped=(((2-1)==0x1));
_dR9.Size=UDim2.new((0x120-0x11f),(0x276-0x276),(0xa4-0xa3),(0x0-0x0));
_dR9.TextYAlignment=((OwO[7]("DGqXsD",(0x6d),6)));
_dR9.BackgroundTransparency=(0x156-0x155);
_dR9.TextStrokeTransparency=(0.5+0x1-0x1);
_dR9.TextColor3=Color3.fromRGB(((40+0x1e3)-0x1e3),(0x12a-0x102),(0x19*0x2+0x82));
else
nDPG.EspKitsuneIsland.TextLabel.Text=nDPG.Name..((OwO[7]("qXDsDeAs",(0x96),5)))..
kjj9(
(((game:GetService(((OwO[7]("AbAADXstqWDDff",(0x97),2))))).LocalPlayer.Character.Head.Position-nDPG.Position)).Magnitude/
(0x2b7-0x2b4))..((OwO[7]("Vqbc",(0xcc),6)));
end
end
elseif nDPG:FindFirstChild(((OwO[7]("tzfXWVXWzzzc",(0x82),1)) .. (OwO[7]("XtfVtGWAYzzA",(0x82),1)) .. (OwO[7]("fAXWtGWs",(0x82),1))))then
(nDPG:FindFirstChild(((OwO[7]("zAYqGqcRGAeA",(0xd9),1)) .. (OwO[7]("VeYRRfRYeAec",(0xd9),1)) .. (OwO[7]("YzVsRfRV",(0xd9),1))))):Destroy();
end
end);
end
end
end);
if(((2509*3017+6)%82)==0x23)then end
spawn(function()
while wait((0x258-0x257))do
for dDOE2,tkZ2S in pairs((game:GetService(((OwO[7]("WfXVWDWbtfbzbRYGVc",(0x7c),1)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("tVtVzbzWzDtcfDzYVtzD",(0xde),6)))]then
if tkZ2S.Name==((OwO[7]("DDDRDfqcffXR",(0x4a),1)) .. (OwO[7]("GGsqDYDAffXR",(0x4a),1)) .. (OwO[7]("scqWDfDq",(0x4a),1)))then
if not tkZ2S:FindFirstChild(((OwO[7]("DfqfDtqzqRWAXRXsbW",(0x71),2))))then
local pCw=Instance.new(((OwO[7]("tsfcXRtbWRzfzXzVYtbsGGRR",(0x73),1))),tkZ2S);
pCw.Name=((OwO[7]("fqqVqDWsXVXDXGWWfD",(0x60),4)));
pCw.ExtentsOffset=Vector3.new(((0+0x207)-0x207),(0x204-0x203),(0x0-0x0));
pCw.Size=UDim2.new((0x150-0x14f),((200+0x2cf)-0x2cf),(0x253-0x252),(0x1a*0x1+0x4));
pCw.Adornee=tkZ2S;
pCw.AlwaysOnTop=(((2-1)==0x1));
local hFe=Instance.new(((OwO[7]("cGceAXAGcADsqeqXDG",(0x63),6))),pCw);
hFe.Font=((OwO[7]("XsDVqVqe",(0x4c),4)));
hFe.FontSize=((OwO[7]("VcYfeDAAAbcY",(0x93),6)));
hFe.TextWrapped=((0x0==0x0));
hFe.Size=UDim2.new((0x327-0x326),(0xa1-0xa1),(0x22-0x21),(0x51-0x51));
hFe.TextYAlignment=((OwO[7]("cYefez",(0x7),4)));
hFe.BackgroundTransparency=(0x1be-0x1bd);
hFe.TextStrokeTransparency=(0.5+0x1-0x1);
hFe.TextColor3=Color3.fromRGB((0x110-0xde),(0x870-0x7bc),((255+0xa)-0xa));
else
tkZ2S.EspFrozen.TextLabel.Text=tkZ2S.Name..((OwO[7]("cAeqeWYq",(0x56),1)))..
kjj9(
(((game:GetService(((OwO[7]("eWeecDcfsXAADq",(0xb9),2))))).LocalPlayer.Character.Head.Position-tkZ2S.Position)).Magnitude/
(0xf0-0xed))..((OwO[7]("XRts",(0x9b),2)));
end
end
elseif tkZ2S:FindFirstChild(((OwO[7]("qGAqsYXVsqDYDfqcqY",(0x39),4))))then
(tkZ2S:FindFirstChild(((OwO[7]("XAbqzqVbVYVYGfGcGq",(0xa9),1))))):Destroy();
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x8084) end
spawn(function()
while wait((0xf3-0xf2))do
for _pgDXI,_OkI in pairs((game:GetService(((OwO[7]("qqAesXqbDqDRqYqXqz",(0xaa),5)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("qAqtqctXXzDGqeqAXXqcqqXRXcfRWb",(0x3d),4)))]then
if _OkI.Name==((OwO[7]("fetzWfWR",(0xd9),5)) .. (OwO[7]("WttbtXWD",(0xd9),5)) .. (OwO[7]("tGWDWYVf",(0xd9),5)) .. (OwO[7]("XttbWGWX",(0xd9),5)) .. (OwO[7]("WbWt",(0xd9),5)))then
if not _OkI:FindFirstChild(((OwO[7]("ADXsXftbWzWqzzzRzXVWVVGDGVGf",(0x67),1))))then
local lwwN=Instance.new(((OwO[7]("fGtDtGtsWAWbWRtYWVYGbRzX",(0xd1),5))),_OkI);
lwwN.Name=((OwO[7]("AzXDXeWYXVfbXVXWfcffXsWstzte",(0xbe),5)));
lwwN.ExtentsOffset=Vector3.new((0x30-0x30),(0x117-0x116),(0x0-0x0));
lwwN.Size=UDim2.new((0x34a-0x349),(0xa28-0x960),(0x1d3-0x1d2),(0x3a2-0x384));
lwwN.Adornee=_OkI;
lwwN.AlwaysOnTop=((not(0x1==0x0)));
local vDdM=Instance.new(((OwO[7]("qfDzsYDXXsqsXfXtXf",(0x41),4))),lwwN);
vDdM.Font=((OwO[7]("RcetcYRb",(0xa6),6)));
vDdM.FontSize=((OwO[7]("cGcYecefGVRD",(0x7),1)));
vDdM.TextWrapped=((not(0x1==0x0)));
vDdM.Size=UDim2.new(((1+0x134)-0x134),(0x19f-0x19f),(0x24a-0x249),(0x165-0x165));
vDdM.TextYAlignment=((OwO[7]("ADqGDb",(0x31),5)));
vDdM.BackgroundTransparency=(0xd0-0xcf);
vDdM.TextStrokeTransparency=(0.5+0x0);
vDdM.TextColor3=Color3.fromRGB((0x1c*0x7+0x4),(0x4c-0x1a),(0x24d-0x225));
else
_OkI.EspPrehistoric.TextLabel.Text=_OkI.Name..((OwO[7]("ceeseXYR",(0x58),1)))..
kjj9(
(((game:GetService(((OwO[7]("sYAXsXcssVADsW",(0x23),4))))).LocalPlayer.Character.Head.Position-_OkI.Position)).Magnitude/
((3+0x258)-0x258))..((OwO[7]("Ytsf",(0x2c),3)));
end
end
elseif _OkI:FindFirstChild(((OwO[7]("GfcWADDcAesXseAVsqssARsfARqD",(0x9c),5))))then
(_OkI:FindFirstChild(((OwO[7]("DDqsXqfzWtWcWetWtGbDtzzDVebz",(0xf7),6))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x1d0)-0x1d0))do
for Jvb,_t7cb in pairs((game:GetService(((OwO[7]("zXRzRqGceXcVsGAqqe",(0xeb),1))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("WcXYWWWRWzWXzD",(0xf5),3)) .. (OwO[7]("WGbtYXYsfVqtfA",(0xf5),3)) .. (OwO[7]("feXztbVAcVbWWs",(0xf5),3)) .. (OwO[7]("XAYVstfA",(0xf5),3)))]then
if _t7cb.Name==((OwO[7]("seDeqYfzXRtRWGWbftVXVc",(0x57),1)) .. (OwO[7]("DDDYqzzbWttqWAWAzVzb",(0x57),1)))then
if not _t7cb:FindFirstChild(((OwO[7]("AWYWsYzzsVWb",(0x8f),3)) .. (OwO[7]("GWzXRzVbXYVV",(0x8f),3)) .. (OwO[7]("ctVWGYfzYYWY",(0x8f),3)) .. (OwO[7]("YzcYcV",(0x8f),3))))then
local b16SQ=Instance.new(((OwO[7]("tAfWfbfRfXXXXsfcXWWbfztb",(0x3f),5))),_t7cb);
b16SQ.Name=((OwO[7]("cbGcRtAYeRRA",(0xf5),4)) .. (OwO[7]("RGRXeXetAYeX",(0xf5),4)) .. (OwO[7]("GbRzGqAbeGcf",(0xf5),4)) .. (OwO[7]("GsRRRf",(0xf5),4)));
b16SQ.ExtentsOffset=Vector3.new(((0+0x3e)-0x3e),(0x2c7-0x2c6),(0x0-0x0));
b16SQ.Size=UDim2.new((0x205-0x204),(0x1a*0x2+0x94),(0x240-0x23f),(0x17*0x1+0x7));
b16SQ.Adornee=_t7cb;
b16SQ.AlwaysOnTop=((0x0==0x0));
local dxOvr=Instance.new(((OwO[7]("sVfXfXWqXWWXzVbWYV",(0x70),1))),b16SQ);
dxOvr.Font=((OwO[7]("csAzsRcV",(0x84),6)));
dxOvr.FontSize=((OwO[7]("XWXGbzVtzcbD",(0xfc),6)));
dxOvr.TextWrapped=((0x0==0x0));
dxOvr.Size=UDim2.new(((1+0x149)-0x149),(0x3f-0x3f),(0xf-0xe),(0xe7-0xe7));
dxOvr.TextYAlignment=((OwO[7]("qsDYDc",(0x4d),4)));
dxOvr.BackgroundTransparency=(0x13-0x12);
dxOvr.TextStrokeTransparency=(0.5+0x0);
dxOvr.TextColor3=Color3.fromRGB(((250+0x166)-0x166),(0x1ca-0x198),(0x216-0x1e4));
else
_t7cb.EspAdvanceFruitDealer.TextLabel.Text=_t7cb.Name..((OwO[7]("fsWWWYbW",(0x39),4)))..
kjj9(
(((game:GetService(((OwO[7]("GYeVsAARAVDbqe",(0x1b),1))))).LocalPlayer.Character.Head.Position-_t7cb.Position)).Magnitude/
((3+0x129)-0x129))..((OwO[7]("Xbze",(0xce),1)));
end
end
elseif _t7cb:FindFirstChild(((OwO[7]("GWsWzYqzRVXb",(0xaf),3)) .. (OwO[7]("AWqXfzAbbYbV",(0xaf),3)) .. (OwO[7]("qtAWXYcztYXY",(0xaf),3)) .. (OwO[7]("szqYRV",(0xaf),3))))then
(_t7cb:FindFirstChild(((OwO[7]("XcqsfVbXfGfAzf",(0x62),2)) .. (OwO[7]("XtqDXGtcWtWAWG",(0x62),2)) .. (OwO[7]("qeXDXDWXWtbcWW",(0x62),2))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x193-0x192))do
for jB9E,gQh8W in pairs((game:GetService(((OwO[7]("qfqGqqfYWtWbtbteWc",(0x23),6))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("zebfzzsGeeecetez",(0xd3),1)))]then
if gQh8W.Name==((OwO[7]("eVRYGeGDeWReqfeYczXXDX",(0xef),4)) .. (OwO[7]("GzRXRARbebeYebcfeseA",(0xef),4)))then
if not gQh8W:FindFirstChild(((OwO[7]("stDsqRADXVfWDs",(0x4f),6))))then
local w87=Instance.new(((OwO[7]("fVtGWWWYWeWeWtbszGYDbtze",(0xd4),5))),gQh8W);
w87.Name=((OwO[7]("AqXDXXWWWttczs",(0x68),1)));
w87.ExtentsOffset=Vector3.new((0x2e5-0x2e5),(0x42-0x41),(0x0-0x0));
w87.Size=UDim2.new((0x3-0x2),(0xfa0-0xed8),(0x37a-0x379),(0x1a4-0x186));
w87.Adornee=gQh8W;
w87.AlwaysOnTop=((1<2));
local _rYU8i=Instance.new(((OwO[7]("WbWVWAtbWGzRVVzAzb",(0xf7),6))),w87);
_rYU8i.Font=((OwO[7]("YVbYYqVc",(0xbd),1)));
_rYU8i.FontSize=((OwO[7]("qzqctGzVbDbf",(0x9),6)));
_rYU8i.TextWrapped=((not(0x1==0x0)));
_rYU8i.Size=UDim2.new((0xd0-0xcf),(0x0-0x0),(0x384-0x383),(0x49-0x49));
_rYU8i.TextYAlignment=((OwO[7]("tebWVb",(0x40),2)));
_rYU8i.BackgroundTransparency=((1+0x22e)-0x22e);
_rYU8i.TextStrokeTransparency=(0.5+0x0);
_rYU8i.TextColor3=Color3.fromRGB((0x12c0-0x11f8),((55+0x2d4)-0x2d4),(0x12c-0x2d));
else
gQh8W.EspAura.TextLabel.Text=gQh8W.Name..((OwO[7]("bqzbzRYb",(0x6b),4)))..
kjj9(
(((game:GetService(((OwO[7]("VAzzzYbezzzqzR",(0x60),5))))).LocalPlayer.Character.Head.Position-gQh8W.Position)).Magnitude/
((3+0x204)-0x204))..((OwO[7]("fWVW",(0xe5),5)));
end
end
elseif gQh8W:FindFirstChild(((OwO[7]("RRcGqGecAGDGcc",(0x10),3))))then
(gQh8W:FindFirstChild(((OwO[7]("DDsDesDqqcAeee",(0x1),3))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x29f)-0x29f))do
if(game:GetService(((OwO[7]("AfDVXDXbffWzWRzGbc",(0x5c),1))))).Map:FindFirstChild(((OwO[7]("RReAeGcAAAecADssqfqRXGDz",(0x5f),6))))then
for E9M,p1mC in pairs((game:GetService(((OwO[7]("tXtztqWcbXzVYGVqRe",(0x8b),1))))).Map.MysticIsland:GetChildren())do
pcall(function()
if _G.Settings.Esp[((OwO[7]("cesWszqeWGqqXtfG",(0x9b),2)))]then
if p1mC.Name==((OwO[7]("XAqRqXXXfsffXzXG",(0x55),4)))then
if not p1mC:FindFirstChild(((OwO[7]("RsRYVWGD",(0x65),3)) .. (OwO[7]("csqYWtqD",(0x65),3)) .. (OwO[7]("AAAVqtcD",(0x65),3)) .. (OwO[7]("bsXVVfAA",(0x65),3)) .. (OwO[7]("fWAA",(0x65),3))))then
local _Bce=Instance.new(((OwO[7]("XWzbzVzczVzDbqzRbAVWzYYV",(0xde),5))),p1mC);
_Bce.Name=((OwO[7]("RfcbAeDeAzqWqb",(0x1e),1)));
_Bce.ExtentsOffset=Vector3.new((0xf-0xf),(0x20f-0x20e),((0+0x199)-0x199));
_Bce.Size=UDim2.new((0x1a-0x19),(0x42c-0x364),(0x329-0x328),(0x438-0x41a));
_Bce.Adornee=p1mC;
_Bce.AlwaysOnTop=(((0x1+0x0)==0x1));
local NBIp=Instance.new(((OwO[7]("bYVtGfRGRtcteYssAY",(0xdf),1))),_Bce);
NBIp.Font=((OwO[7]("RAYzGzGR",(0xdb),4)));
NBIp.FontSize=((OwO[7]("RDecAzARsqff",(0xdb),3)));
NBIp.TextWrapped=(((0x1+0x0)==0x1));
NBIp.Size=UDim2.new((0x251-0x250),(0x0-0x0),(0x257-0x256),(0x0-0x0));
NBIp.TextYAlignment=((OwO[7]("bVbDYX",(0x34),2)));
NBIp.BackgroundTransparency=(0x25c-0x25b);
NBIp.TextStrokeTransparency=(0.5+0x0);
NBIp.TextColor3=Color3.fromRGB((0x9*0x2+0x3e),(0x3e*0x2+0x79),(0x89d-0x7a8));
else
p1mC.EspGear.TextLabel.Text=p1mC.Name..((OwO[7]("RYWcfRXq",(0xf2),3)))..
kjj9(
(((game:GetService(((OwO[7]("ttteWGbzbezXVV",(0x8f),1))))).LocalPlayer.Character.Head.Position-p1mC.Position)).Magnitude/
(0x3*0x1+0x0))..((OwO[7]("GGVb",(0xb3),6)));
end
end
elseif p1mC:FindFirstChild(((OwO[7]("tqfDfXfbWtzGzD",(0x78),1))))then
(p1mC:FindFirstChild(((OwO[7]("RzecRDeYsRsDeX",(0xb),3))))):Destroy();
end
end);
end
end
end
end);
function Click()
(game:GetService(((OwO[7]("bGbRqGWeDRARsGYGAGXRWe",(0xb0),3))))):CaptureController();
(game:GetService(((OwO[7]("qVXeXtWGfGWefsWzWDtDzG",(0x4a),2))))):Button1Down(Vector2.new((0x24b*0x2+0x6a),((672+0x1cb)-0x1cb)));
end
function AutoHaki()
if not(game:GetService(((OwO[7]("VGRGbRDGARqRRe",(0x60),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("VtVVVcezYcRbcb",(0xfc),2))))then
(game:GetService(((OwO[7]("tAXDfGXR",(0xc7),5)) .. (OwO[7]("XYXGXRff",(0xc7),5)) .. (OwO[7]("XcXqtcff",(0xc7),5)) .. (OwO[7]("XffRXRXW",(0xc7),5)) .. (OwO[7]("Xc",(0xc7),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("XssqDVDq",(0x4b),4))));
end
end
if(((3972*738+2)%76)==0x1f)then end
function UnEquipWeapon(h94)
if game.Players.LocalPlayer.Character:FindFirstChild(h94)then
(game.Players.LocalPlayer.Character:FindFirstChild(h94)).Parent=game.Players.LocalPlayer.Backpack;
end
end
function EquipWeapon(dprpU)
if(((2692*24+4)%33)==0x13)then end
if not game.Players.LocalPlayer.Character:FindFirstChild(dprpU)then
if game.Players.LocalPlayer.Backpack:FindFirstChild(dprpU)then
Tool=game.Players.LocalPlayer.Backpack:FindFirstChild(dprpU);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool);
end
end
end
spawn(function()
for _nWG,uoaSj in pairs((game:GetService(((OwO[7]("AGXfAVVDtzWsfttcft",(0x99),3)))))._WorldOrigin:GetChildren())do
pcall(function()
if uoaSj.Name==((OwO[7]("VeYeYDYXGcRzeqcbAXRY",(0xa3),6)))or uoaSj.Name==((OwO[7]("WXVAXReVGbzXfqzR",(0x93),3)))or uoaSj.Name==((OwO[7]("eDAWcRAscssYDDqbXzDe",(0x60),6)))or uoaSj.Name==((OwO[7]("sDDAfWfztffGzDzcbR",(0x65),1)))or
uoaSj.Name==((OwO[7]("DRDtqVXVXRqV",(0x54),6)))then
uoaSj:Destroy();
end
end);
end
end);
function GetDistance(fbnGF)
if(((3080*127+2)%53)==0x29)then end
return math.floor((fbnGF.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude);
end
if(((414*2193+6)%85)>=0x55)then end
function BTP(wmdf7)
if OwO[6](OwO[10][3])~=1397065489 then error(0xa1a9) end
pcall(function()
if(wmdf7.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xa71-0x2a1)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x0-0x0)then
repeat
wait();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=wmdf7;
(game:GetService(((OwO[7]("VWXzRztYfz",(0xcf),3)) .. (OwO[7]("cWRzszYYXV",(0xcf),3)) .. (OwO[7]("DWDbVbWVXz",(0xcf),3)) .. (OwO[7]("tYbV",(0xcf),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("fbbRRsRfAVqRXAAftbceeAffRV",(0x5c),3))));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=wmdf7;
(game:GetService(((OwO[7]("zeVXYWRt",(0x7a),5)) .. (OwO[7]("VfVVVtGc",(0x7a),5)) .. (OwO[7]("VsVfzfGc",(0x7a),5)) .. (OwO[7]("VYYYVtRG",(0x7a),5)) .. (OwO[7]("Vs",(0x7a),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("qstzYeqtfcsfWYYqGzeDqtRcst",(0x19),3))));
wait();
game.Players.LocalPlayer.Character.Head:Destroy();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=wmdf7;
until(wmdf7.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xe290-0xdac0)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x0-0x0);
end
end);
end
if OwO[6](OwO[10][4])~=1392458129 then error(0x477b) end
function InstantTp(_nb8WS)
if(((1462*3906+3)%23)==0x12)then end
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_nb8WS;
end
if(((442*3526+1)%97)>=0x61)then end
function TweenBoat(_rvpaL)
local pTvv=game:GetService(((OwO[7]("WbfbttWAzWYAbYVYYDRWGsGb",(0x82),1))));
local LBhI=workspace.Boats[_G.Settings.SeaEvent[((OwO[7]("bRRzXDbRDXffReXVGXYsVVbtcq",(0x75),3)))]];
if not LBhI or(not LBhI:FindFirstChild(((OwO[7]("VRzYbsYfVGRWRbcYcWecAR",(0xb3),1)))))then
warn(((OwO[7]("sfbRbtRDebtAGYRA",(0x47),3)) .. (OwO[7]("XftGAtfeczbqYtDq",(0x47),3)) .. (OwO[7]("zfbRzYscqzYAbbDD",(0x47),3)) .. (OwO[7]("RfbRAtseDfRAVYqD",(0x47),3)) .. (OwO[7]("bYYeqzRAWVVD",(0x47),3))));
if OwO[6](OwO[10][1])~=2307926948 then error(0x2464) end
return{
Stop=function()
end
};
end
if(((2954*561+3)%31)>=0x1f)then end
local tqAD0=_rvpaL;
if(((1208*97+4)%20)==0x7)then end
if typeof(_rvpaL)==((OwO[7]("AAstDYDtqqXYXcDq",(0x51),6)))and _rvpaL:IsA(((OwO[7]("bDVGYzVVzXRAGGGt",(0x78),5))))then
tqAD0=_rvpaL.CFrame;
elseif typeof(_rvpaL)~=((OwO[7]("zcVAVRGtVXVV",(0xd4),6)))then
warn(((OwO[7]("qtAYsYADscDGDbtYtzqfqYqGbRzzfWfDfWfbfcYttVtGtXtW",(0x30),4)) .. (OwO[7]("AbsGfDXXXWscqfDeqYbfXzqYXqXXzetsWtfVWRbttYWcWDGV",(0x30),4))));
return{
Stop=function()
end
};
end
local lc39m=LBhI.VehicleSeat.Position;
if(((309*1644+3)%88)==0xd)then end
local VAQK=tqAD0.Position;
local IXp1=(lc39m-VAQK).Magnitude;
if OwO[6](OwO[10][2])~=4189519857 then error(0x95cb) end
local _v2D=nil;
if(((454*3783+3)%70)==0x39)then end
local _bvha=IXp1/(_G.Settings.SeaEvent[((OwO[7]("YDYbGcVY",(0xd2),6)) .. (OwO[7]("VqGeYXbz",(0xd2),6)) .. (OwO[7]("zsttGeGe",(0xd2),6)) .. (OwO[7]("VDYGGfRz",(0xd2),6)))]or(0x30*0x2+0x4));
if(((3877*1546+4)%34)>=0x22)then end
local ZinPN=TweenInfo.new(_bvha,Enum.EasingStyle.Linear);
_v2D=pTvv:Create(LBhI.VehicleSeat,ZinPN,{
CFrame=tqAD0
});
if(((287*420+4)%66)>=0x42)then end
if IXp1>(0xc*0x2+0x1)then
_v2D:Play();
else
warn(((OwO[7]("WRfYXcWffAVAfstf",(0x6f),4)) .. (OwO[7]("XfXAfAfVfWVAWstf",(0x6f),4)) .. (OwO[7]("XGfYXRzVVYfGfetf",(0x6f),4)) .. (OwO[7]("XDXezsfDfDWetXWW",(0x6f),4)) .. (OwO[7]("fWXAfWWffRzD",(0x6f),4))));
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x5222) end
local VAjC={};
function VAjC:Stop()
if OwO[6](OwO[10][4])~=1392458129 then error(0x2f15) end
if _v2D and _v2D.PlaybackState==Enum.PlaybackState.Playing then
_v2D:Cancel();
end
end
return VAjC;
end
if(((3773*2374+5)%78)>=0x4e)then end
function TweenPlayer(j2PJ)
task.spawn(function()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit==(((2-1)==0x1))then
game.Players.LocalPlayer.Character.Humanoid.Sit=((1<2));
end
local MgyM=(game:GetService(((OwO[7]("VXbRzRbVzqzYzc",(0xac),4))))).LocalPlayer;
local b2d=MgyM.Character;
local UJM=b2d.HumanoidRootPart;
if MgyM:DistanceFromCharacter(j2PJ.Position)<=(0x16*0x2+0x6)then
UJM.CFrame=j2PJ;
if b2d:FindFirstChild(((OwO[7]("bGtsYfVV",(0xbc),3))))then
b2d.Root:Destroy();
wait();
TweenPlayer(UJM.CFrame);
wait();
end
if b2d:FindFirstChild(((OwO[7]("bWbVbqtc",(0xe),6))))then
b2d.Root:Remove();
end
elseif not b2d:FindFirstChild(((OwO[7]("bAYbYYVf",(0xef),5))))then
local _RP3=Instance.new(((OwO[7]("YsYfVzVG",(0xc9),4))),b2d);
_RP3.Size=Vector3.new((0x31a-0x319),(0.5*1.0),((1+0xa9)-0xa9));
_RP3.Name=((OwO[7]("VGRzVfDD",(0x34),3)));
_RP3.Anchored=(((2-1)==0x1));
_RP3.Transparency=(0x15-0x14);
_RP3.CanCollide=(((1+1)==0x1));
_RP3.CFrame=UJM.CFrame;
end
local MR6H=(UJM.Position-j2PJ.Position).Magnitude;
local _tI78t=game:GetService(((OwO[7]("fVbGzRzAzGVXzzzqzAbDbYbb",(0xdd),5))));
local DCBl=TweenInfo.new(MR6H/_G.Settings.Setting[((OwO[7]("XeWeVtYbfteXtqssXG",(0xf2),3)) .. (OwO[7]("tctRtYzbYXtzAqbszc",(0xf2),3)))],
Enum.EasingStyle.Linear);
local _dRFL,_kA6R=pcall(function()
local xYz6=_tI78t:Create(b2d.Root,DCBl,{
CFrame=j2PJ
});
xYz6:Play();
end);
if _G.StopTween==(((2-1)==0x1))then
tween:Cancel();
_G.Clip=(((0x1-0x1)==0x2));
end
if not _dRFL then
return _kA6R;
end
b2d.Root.CFrame=UJM.CFrame;
if _dRFL and b2d:FindFirstChild(((OwO[7]("csAfAecV",(0x93),6))))then
pcall(function()
local uSkmp=(UJM.Position-j2PJ.Position).Magnitude;
if uSkmp>=(0x35e-0x32c)then
task.spawn(function()
pcall(function()
if(b2d.Root.Position-UJM.Position).Magnitude>(0xa28-0x960)then
b2d.Root.CFrame=UJM.CFrame;
else
UJM.CFrame=b2d.Root.CFrame;
end
end);
end);
elseif uSkmp>=(0x9*0x2+0x7)and uSkmp<(0x2a8-0x280)then
UJM.CFrame=j2PJ;
elseif uSkmp<(0x6*0x2+0xd)then
UJM.CFrame=j2PJ;
end
end);
end
local gvQ={};
function gvQ:Stop()
tween:Cancel();
end
return gvQ;
end);
end);
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x96c2) end
task.spawn(function()
while task.wait()do
pcall(function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.Root.CFrame;
if(game.Players.LocalPlayer.Character.Root.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0x18-0x17)then
game.Players.LocalPlayer.Character.Root.CFrame=
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end);
end
end);
if(((962*1051+3)%22)>=0x16)then end
spawn(function()
(game:GetService(((OwO[7]("fYfDWsbtbGbbtczqVqzz",(0xf4),6))))).RenderStepped:Connect(function()
pcall(function()
if setscriptable then
setscriptable(game.Players.LocalPlayer,((OwO[7]("WfXYsqRbGAcWYcbt",(0x89),3)) .. (OwO[7]("GXfYzqfbAsbfXcGX",(0x89),3))),((0x0==0x0)));
end
if sethiddenproperty then
sethiddenproperty(game.Players.LocalPlayer,((OwO[7]("zVVeYAYsGWYz",(0xd5),6)) .. (OwO[7]("zVzXYzYqGWRV",(0xd5),6)) .. (OwO[7]("YeGzGWGV",(0xd5),6))),math.huge);
end
end);
end);
end);
(OwO[11])(
game:HttpGet(((OwO[7]("AsAeDWsDqzXXqVfWXDWtWfWGqGbetszYfsWVteYAGWGqRGRz",(0xca),6)) .. (OwO[7]("steqRsDWDtXzsGXcXYWbXAWRtGfbXczWzszeWDYsGXGXRGRc",(0xca),6)) .. (OwO[7]("cqAAsGeGqzqfqRXqszqcWYXstztVtszRVWtGYbYAYtVfztGq",(0xca),6)) .. (OwO[7]("sfDDDDcRqqXXXYWtWAXWtDbVtsWcfsVzVRVeYqbeRYRf",(0xca),6)))))()
if(((1246*1345+1)%28)>=0x1c)then end
function EquipWeaponSword()
pcall(function()
for _g1Mkh,_RYt in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _RYt.ToolTip==((OwO[7]("fYtVzfbRzA",(0xdc),5)))and _RYt:IsA(((OwO[7]("tftsbVtb",(0x17),6))))then
local _kZG9P=game.Players.LocalPlayer.Backpack:FindFirstChild(_RYt.Name);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_kZG9P);
end
end
end);
end
if OwO[6](OwO[10][2])~=4189519857 then error(0xaebc) end
spawn(function()
local FH9Ua=(0x32b-0x32b);
while wait()do
if _G.Settings.Setting[((OwO[7]("AYAssesVDGDzqXfVbsXVfWfWtV",(0x6f),2)))]then
local n4h=(0xa*0x2+0x0);
local D8nQB=_G.Settings.Setting[((OwO[7]("zYVXzAYXVbVAYseRsbGDRXeGAe",(0xe8),2)))];
local Of8C=math.rad(FH9Ua);
local _AIm=math.cos(Of8C)*n4h;
local ybEnJ=math.sin(Of8C)*n4h;
Pos=CFrame.new(_AIm,D8nQB,ybEnJ);
FH9Ua=(OwO[9])({16,1,6,1,19,6,2,7},{(0x29f-0x281),(0x13*0x2+0x142)},FH9Ua);
else
Pos=CFrame.new(((0+0x374)-0x374),_G.Settings.Setting[((OwO[7]("ccAbAXsbAGsXDfXstGqWqbXAWD",(0x84),2)))],(0x205-0x205));
end
wait((0x366-0x366));
end
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Farm[((OwO[7]("YGtXtWtGYt",(0x44),2)) .. (OwO[7]("YGtWtbbAVD",(0x44),2)) .. (OwO[7]("tXWcbzbGVG",(0x44),2)) .. (OwO[7]("tcbq",(0x44),2)))]or _G.Settings.Farm[((OwO[7]("sXefeYcfXzDbADAWAAfD",(0xd),4)) .. (OwO[7]("AbczcbctAbXeDXAWsb",(0xd),4)))]or
_G.Settings.Farm[((OwO[7]("zWWtWRttGYVV",(0x8f),4)) .. (OwO[7]("tWWVtXGWzbbR",(0x8f),4)) .. (OwO[7]("WftYWsGWzebY",(0x8f),4)) .. (OwO[7]("fqtYtf",(0x8f),4)))]or _G.Settings.Items[((OwO[7]("YXAsqRtzzWeRfRYbWXeq",(0x44),3)))]or
_G.Settings.Items[((OwO[7]("GqVXVVYXAbRVGRRXGRGqRDDYcReAcz",(0xcc),4)))]or _G.Settings.Items[((OwO[7]("GRAYYqGfGYAW",(0xf5),2)) .. (OwO[7]("AXYRGRRfGeeW",(0xf5),2)) .. (OwO[7]("GtYAGVGzcX",(0xf5),2)))]or
_G.Settings.Items[((OwO[7]("bsfDWbWDGWVXtebAtszRzcVbzGVc",(0x8a),4)))]or _G.Settings.Items[((OwO[7]("stqeqGDVeVstDqfffq",(0xb5),5)))]or
_G.Settings.Items[((OwO[7]("sbqfXVbXqAqAfbfbtXVeWWWbWeVz",(0x52),2)))]or _G.Settings.Farm[((OwO[7]("WcWGWbWAfVVqYs",(0x88),1)) .. (OwO[7]("fGtXYXXWzGbDYR",(0x88),1)) .. (OwO[7]("XVYsXYWezGbDVq",(0x88),1)))]then
if not(game:GetService(((OwO[7]("YDbYbRzAbYVsVq",(0x67),5))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("RscsefAfDGqWqGqb",(0x13),1))))then
local qouT7=Instance.new(((OwO[7]("sDDWDXDtqGqDXXqeWVfeWDXe",(0x2f),6))));
qouT7.Name=((OwO[7]("AXzGftDGYbeAXYsA",(0x7),3)));
qouT7.Parent=(game:GetService(((OwO[7]("ReGtRtGXRRRfRz",(0xe6),4))))).LocalPlayer.Character.HumanoidRootPart;
qouT7.MaxForce=Vector3.new((0x25*0xa8e+0x1a),(0x5b4e*0x2+0xd004),((100000+0x299)-0x299));
qouT7.Velocity=Vector3.new(((0+0x361)-0x361),(0x17a-0x17a),((0+0x191)-0x191));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Items[((OwO[7]("ttfefGXVbVtXXftqtqWz",(0x45),5)))]or _G.Settings.Items[((OwO[7]("qqADAAseRWqAARAeARAsAbcsARqWqz",(0x1f),5)))]or
_G.Settings.Items[((OwO[7]("VAYeGbzR",(0xdf),6)) .. (OwO[7]("VqVYVVtG",(0xdf),6)) .. (OwO[7]("fsYbYbYA",(0xdf),6)) .. (OwO[7]("VqYzGVVc",(0xdf),6)) .. (OwO[7]("YA",(0xdf),6)))]or _G.Settings.Items[((OwO[7]("fbtsbqbfXfztYzRqRbGWcVeYAcAG",(0x9d),1)))]or
_G.Settings.Items[((OwO[7]("cDADseAbRsqzXtXsDW",(0x56),6)))]or _G.Settings.Items[((OwO[7]("GseecqqRczczAsAsDRWtscssDtfD",(0x99),2)))]then
for _ohY,wDI5 in pairs((game:GetService(((OwO[7]("fcWttYWebRbzVG",(0x40),2))))).LocalPlayer.Character:GetDescendants())do
if wDI5:IsA(((OwO[7]("VDYzVsVzGtReRfYc",(0xbe),6))))then
wDI5.CanCollide=((2<1));
end
end
end
end
end
end);
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0x8c60) end
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[((OwO[7]("tWftWsWt",(0x7f),1)) .. (OwO[7]("ztWXtGtD",(0x7f),1)) .. (OwO[7]("fDbVfqWs",(0x7f),1)) .. (OwO[7]("fXfWtVtD",(0x7f),1)) .. (OwO[7]("Xe",(0x7f),1)))]or _G.Settings.Items[((OwO[7]("bsGeGVGeqGRG",(0xe6),1)) .. (OwO[7]("YcRDRAAzRqeY",(0xe6),1)) .. (OwO[7]("VsGAGfGXec",(0xe6),1)))]or
_G.Settings.Raid[((OwO[7]("RGeVeYefYGsGAccq",(0x84),6)))]or _G.Settings.Race[((OwO[7]("YtzezGbVXVYfbfYDYqtYbWWt",(0x65),5)))]or
_G.Settings.Items[((OwO[7]("RXzYXsVtARfqbVYqVfqVRAqf",(0x1a),3)))]or _G.Settings.Items[((OwO[7]("fDsVsGsDfR",(0x9e),2)) .. (OwO[7]("szsfseqWfG",(0x9e),2)) .. (OwO[7]("ARqbWADbDD",(0x9e),2)) .. (OwO[7]("sGDXqz",(0x9e),2)))]or
_G.Settings.Items[((OwO[7]("sbDfsGeDqcfWfWfeXqDbtAbezbWR",(0xf),6)))]or _G.Settings.Items[((OwO[7]("sRGfeReXXcfzWRDXtGWt",(0xc8),3)) .. (OwO[7]("cXzRsfXRGfqGDWVssf",(0xc8),3)))]or
_G.Settings.SeaStack[((OwO[7]("qescszqceY",(0x37),1)) .. (OwO[7]("qeseszqzDb",(0x37),1)) .. (OwO[7]("sXGDqWqfDV",(0x37),1)) .. (OwO[7]("sRAcAXDYqt",(0x37),1)) .. (OwO[7]("AG",(0x37),1)))]or _G.Settings.Raid[((OwO[7]("tebGbRbtfeYWGXGezq",(0xd9),6)))]then
if not(game:GetService(((OwO[7]("VbbszsbeVtzczq",(0xb0),4))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("eAGbGARAefctczeR",(0x87),5))))then
local tdu5q=Instance.new(((OwO[7]("YWYVYbYYGARWRbGDceeDAWRD",(0x9b),6))));
tdu5q.Name=((OwO[7]("sRcfAfcfDAAGsXAD",(0x17),4)));
tdu5q.Parent=(game:GetService(((OwO[7]("GzGsefRbcteqsW",(0xd6),2))))).LocalPlayer.Character.HumanoidRootPart;
tdu5q.MaxForce=Vector3.new((0x186cd-0x2d),(0x12*0x15b3+0xa),((100000+0x14e)-0x14e));
tdu5q.Velocity=Vector3.new((0x20-0x20),(0x0-0x0),(0x0-0x0));
end
end
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xaf9f) end
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[((OwO[7]("AWRtRRetqYsV",(0xff),4)) .. (OwO[7]("eWRVeXqWsfcc",(0xff),4)) .. (OwO[7]("eXRbRDeXRD",(0xff),4)))]or _G.Settings.Items[((OwO[7]("DDcqAzAqWtqzsVqfDR",(0x2b),4)) .. (OwO[7]("XqDsAssssXszDGsq",(0x2b),4)))]or
_G.Settings.Raid[((OwO[7]("ebcecRDfDVAVqtDR",(0xa),1)))]or _G.Settings.Race[((OwO[7]("WXYsWqfbVfYeebRbzsGYGWqD",(0x15),3)))]or
_G.Settings.Items[((OwO[7]("zbWDsccbcfceebfbzsXYGWYD",(0x95),3)))]or _G.Settings.Items[((OwO[7]("WcfWfXXDYDfRtRWYWV",(0xc9),5)) .. (OwO[7]("XtXcXcbfXqWDtsWVWV",(0xc9),5)))]or
_G.Settings.Items[((OwO[7]("RzcWADAWGXAYDDfXfDtcYWfVzsbe",(0x1e),1)))]or _G.Settings.Items[((OwO[7]("cqRXRVeXqbszeAAWAfcD",(0xfc),4)) .. (OwO[7]("RWDzcVRsecczcRczcb",(0xfc),4)))]or
_G.Settings.SeaStack[((OwO[7]("zbWzWctzGR",(0x91),4)) .. (OwO[7]("zbWVWcbtbV",(0x91),4)) .. (OwO[7]("WeYebAtqbG",(0x91),4)) .. (OwO[7]("tttztDtftz",(0x91),4)) .. (OwO[7]("WW",(0x91),4)))]or _G.Settings.Raid[((OwO[7]("bGfRfqWRYszXbVbtbs",(0x85),4)))]then
for _dl9,_PKbU7 in pairs((game:GetService(((OwO[7]("WYfXWXXsWVfDWW",(0x73),4))))).LocalPlayer.Character:GetDescendants())do
if _PKbU7:IsA(((OwO[7]("DtDAXbfAXDXYWXbV",(0x70),2))))then
_PKbU7.CanCollide=((2<1));
end
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[((OwO[7]("fYWVWbWWVefY",(0x53),5)) .. (OwO[7]("tqWftftRWqVY",(0x53),5)) .. (OwO[7]("XbtWtRWR",(0x53),5)))]or _G.Settings.Race[((OwO[7]("WsqDXbXDVWtzWcWDtfYcbeYW",(0x6a),4)))]or
_G.Settings.Farm[((OwO[7]("WzDRzXzGft",(0xf8),3)) .. (OwO[7]("WzsRsfRRct",(0xf8),3)) .. (OwO[7]("WzbReffRtt",(0xf8),3)) .. (OwO[7]("ffqRGfWGXW",(0xf8),3)) .. (OwO[7]("zf",(0xf8),3)))]or _G.Settings.SeaStack[((OwO[7]("ADDXqfqbDXec",(0xb1),5)) .. (OwO[7]("ADqGcbseDYqq",(0xb1),5)) .. (OwO[7]("DRDWqeqbeDAW",(0xb1),5)) .. (OwO[7]("DRqcqzqqDe",(0xb1),5)))]or
_G.Settings.SeaStack[((OwO[7]("XGWeWDzXzGYbYAYzsbct",(0x96),1)) .. (OwO[7]("ttVqXbbYbYVfVcVqsbet",(0x96),1)) .. (OwO[7]("tzWWWYzczcYWVfVq",(0x96),1)))]or
_G.Settings.SeaStack[((OwO[7]("DbscsGseWcqA",(0x33),4)) .. (OwO[7]("AGfAqcsbsAsV",(0x33),4)) .. (OwO[7]("sWADWfXWDWDt",(0x33),4)) .. (OwO[7]("sWADADsssADW",(0x33),4)))]or _G.Settings.SeaStack[((OwO[7]("bDzbzsVbVtGA",(0x19),2)) .. (OwO[7]("zYbRzczqRWcq",(0x19),2)) .. (OwO[7]("zYzVVfGscGYf",(0x19),2)) .. (OwO[7]("zzzcVGVzYf",(0x19),2)))]or
_G.Settings.SeaStack[((OwO[7]("bzbczsGWcbVsYtYAGtGWec",(0xfa),2)) .. (OwO[7]("zczGVAVGVGRRARGcGRGR",(0xfa),2)))]or _G.Settings.SeaStack[((OwO[7]("cfXGXGffWAfW",(0x39),6)) .. (OwO[7]("XtXtqXAAWbfW",(0x39),6)) .. (OwO[7]("XbDtAtfffAfq",(0x39),6)) .. (OwO[7]("XYfefVWe",(0x39),6)))]or
_G.Settings.Race[((OwO[7]("ezcfAXcVscfVADsXsVff",(0xa6),2)))]or _G.Settings.Items[((OwO[7]("fbXAqsbqzWfV",(0xfd),3)) .. (OwO[7]("RzXAtAtqztWz",(0xfd),3)) .. (OwO[7]("bVWeXRRDctfb",(0xfd),3)) .. (OwO[7]("DsqDbWbz",(0xfd),3)))]or
_G.Settings.SeaEvent[((OwO[7]("GReAeRsqGVscDtfDXV",(0x18),1)))]or _G.Settings.Items[((OwO[7]("fqWDWAteYWXD",(0xcf),5)) .. (OwO[7]("WAtDtVtbYWfc",(0xcf),5)) .. (OwO[7]("WAtetftctYts",(0xcf),5)))]or
_G.Settings.Race[((OwO[7]("cVYfYGGWeYsRRfRtRRsb",(0xe3),2)) .. (OwO[7]("VWYYetAcGXRbGYeVeWAz",(0xe3),2)) .. (OwO[7]("YGGeGRGYeADYRAcX",(0xe3),2)))]or _G.Settings.Race[((OwO[7]("zAYDcRYWGWGRYDeG",(0xfc),2)) .. (OwO[7]("zYzqYbYGGXGzessA",(0xfc),2)) .. (OwO[7]("VsYWYqYzGzeGsA",(0xfc),2)))]or
_G.Settings.Race[((OwO[7]("sRDXDVDXeAssqbDeDfff",(0xb2),5)))]or _G.Settings.Race[((OwO[7]("VsGzGGesscRsRbebszqDAfcDAeqb",(0xbe),2)))]or
_G.Settings.Combat[((OwO[7]("fqzfXRXcffbA",(0x6b),2)) .. (OwO[7]("qDWfzGftfeWb",(0x6b),2)) .. (OwO[7]("fRzfXVfeXsWA",(0x6b),2)) .. (OwO[7]("XbXAWffG",(0x6b),2)))]or _G.Settings.Items[((OwO[7]("cfRVeWeVRA",(0x2),1)) .. (OwO[7]("ctRVebcesR",(0x2),1)) .. (OwO[7]("RbAtRWcAss",(0x2),1)) .. (OwO[7]("RAAtRseGAG",(0x2),1)) .. (OwO[7]("RfGscY",(0x2),1)))]or
_G.Settings.Farm[((OwO[7]("GRADseADcbAffcfqXsYtXbzVbWYe",(0x2a),1)))]or _G.Settings.Farm[((OwO[7]("eARzeYeR",(0x5),1)) .. (OwO[7]("Asecceee",(0x5),1)) .. (OwO[7]("GfAXRYeR",(0x5),1)) .. (OwO[7]("RGGYccDV",(0x5),1)) .. (OwO[7]("eVGRcsef",(0x5),1)))]or
_G.Settings.Items[((OwO[7]("YYbGbDzGeAYD",(0xb4),4)) .. (OwO[7]("bRbGzVeYGzzA",(0xb4),4)) .. (OwO[7]("bqbRVfzz",(0xb4),4)))]or _G.Settings.Items[((OwO[7]("bXfffYWfYzbVWetfbfbztqzY",(0x7d),4)))]or
_G.Settings.Farm[((OwO[7]("qqtctffWcbVz",(0x8e),3)) .. (OwO[7]("WqtcRffWYzcY",(0x8e),3)) .. (OwO[7]("fDRffWXzWV",(0x8e),3)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((OwO[7]("VWtttRbt",(0x9f),4)) .. (OwO[7]("GtzVbAbR",(0x9f),4)) .. (OwO[7]("tzbVtDtc",(0x9f),4)) .. (OwO[7]("GtVXbAbY",(0x9f),4)) .. (OwO[7]("te",(0x9f),4)))]or _G.Settings.Items[((OwO[7]("fGDRDqqR",(0x55),4)) .. (OwO[7]("tRfeXWqV",(0x55),4)) .. (OwO[7]("DDtDfqXY",(0x55),4)) .. (OwO[7]("qWqYqDqV",(0x55),4)))]or
_G.Settings.Farm[((OwO[7]("sfqRXAsXsY",(0x3c),3)) .. (OwO[7]("sfsRVARfeY",(0x3c),3)) .. (OwO[7]("sbqRXAcfRY",(0x3c),3)) .. (OwO[7]("sRYARfXz",(0x3c),3)))]or _G.Settings.Farm[((OwO[7]("DRqsqVXDWGzDfVfGfDzR",(0x5e),2)) .. (OwO[7]("tXftzXXRXqfAfGtWWb",(0x5e),2)))]or
_G.Settings.Farm[((OwO[7]("fbbGXXXWXGbt",(0x74),2)) .. (OwO[7]("qAqbXeXcXeXq",(0x74),2)) .. (OwO[7]("DsXYWYzVXcfq",(0x74),2)))]or _G.Settings.Items[((OwO[7]("YczGzbYAWVcfGtctecDzDAAbDAqWDA",(0xb8),1)))]or
_G.Settings.Items[((OwO[7]("VWRfbRbczfGA",(0x2b),2)) .. (OwO[7]("GetebRztzeVA",(0x2b),2)) .. (OwO[7]("bzbRbbbVVtYe",(0x2b),2)))]or _G.Settings.Farm[((OwO[7]("RszzzYzsRG",(0x1f),2)) .. (OwO[7]("RszYzRYfRt",(0x1f),2)) .. (OwO[7]("zWVtzYYfGD",(0x1f),2)) .. (OwO[7]("VWVXVb",(0x1f),2)))]or
_G.Settings.Items[((OwO[7]("GbzzzcVz",(0xc1),4)) .. (OwO[7]("ezGGzeYX",(0xc1),4)) .. (OwO[7]("VfzfeqGf",(0xc1),4)) .. (OwO[7]("bDzczsYX",(0xc1),4)))]or _G.Settings.Items[((OwO[7]("zDXGXzADfcRztfeeRzGbRsfYVWXD",(0xe5),3)))]or
_G.Settings.Raid[((OwO[7]("RsRqeDAbqsczcYcsqG",(0xbf),2)))]or _G.Settings.Main[((OwO[7]("GfYctbsbzsAYXWtD",(0xd5),3)) .. (OwO[7]("bfXcRVRteRVVetqA",(0xd5),3)) .. (OwO[7]("sfVRXtcXzqGWfWAA",(0xd5),3)) .. (OwO[7]("fczYbXfsczzYYA",(0xd5),3)))]or
_G.Settings.Main[((OwO[7]("etessWXbcAcDAbqq",(0xb8),2)) .. (OwO[7]("RceGcAcWcWsDfRsb",(0xb8),2)) .. (OwO[7]("DqcfczsXXcAADeWX",(0xb8),2)) .. (OwO[7]("cfAVARADDs",(0xb8),2)))]then
if not(game:GetService(((OwO[7]("YDbYbRzAbYVsVq",(0x67),5))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("GXGDRWAWRteqecsq",(0xd7),2))))then
local cant=Instance.new(((OwO[7]("tAfbfAXAWbXeXXXVXzXefbWb",(0x3f),5))));
cant.Name=((OwO[7]("qXAeqAqWtsfsXsWY",(0x40),1)));
cant.Parent=(game:GetService(((OwO[7]("ReGtRtGXRRRfRz",(0xe6),4))))).LocalPlayer.Character.HumanoidRootPart;
cant.MaxForce=Vector3.new((0x1d*0xd78+0x8),(0x17*0x10fb+0x13),(0xc*0x208d+0x4));
cant.Velocity=Vector3.new((0x0-0x0),(0x238-0x238),(0x6e-0x6e));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[((OwO[7]("scDWDXqDeDscDfqY",(0x31),5)) .. (OwO[7]("qcDtqfcfsADeDfDf",(0x31),5)))]or _G.Settings.Race[((OwO[7]("RRYsceYAGzGDebssRzRYRssG",(0xdf),2)))]or
_G.Settings.Farm[((OwO[7]("GeVGAXADsGes",(0x8b),6)) .. (OwO[7]("eXGcYfAVAqsz",(0x8b),6)) .. (OwO[7]("eGceefYeAGsY",(0x8b),6)) .. (OwO[7]("cqAVse",(0x8b),6)))]or _G.Settings.SeaStack[((OwO[7]("qDsXAfAbqXccAAqecWAbDzqs",(0x29),5)) .. (OwO[7]("sRsWAeAbcDsWDcqRqtDfDG",(0x29),5)))]or
_G.Settings.SeaStack[((OwO[7]("ssfRXtXYWzWYbR",(0x69),1)) .. (OwO[7]("qszAtcXsYzXDbR",(0x69),1)) .. (OwO[7]("DVXVXeXAYzXAzW",(0x69),1)) .. (OwO[7]("DbfRXffftAWYzz",(0x69),1)))]or
_G.Settings.SeaStack[((OwO[7]("csGXcsecRe",(0x4),1)) .. (OwO[7]("ceGDqbGfAG",(0x4),1)) .. (OwO[7]("GfRccfeRRe",(0x4),1)) .. (OwO[7]("eeGGcReWsb",(0x4),1)) .. (OwO[7]("RsGGcceR",(0x4),1)))]or _G.Settings.SeaStack[((OwO[7]("VbbYzbzRzA",(0xb3),4)) .. (OwO[7]("bRRAYczbzA",(0xb3),4)) .. (OwO[7]("tszYzteVGY",(0xb3),4)) .. (OwO[7]("bDbqzAzGzG",(0xb3),4)) .. (OwO[7]("bDbszt",(0xb3),4)))]or
_G.Settings.SeaStack[((OwO[7]("qGcfcYAXAYAVDq",(0xb6),2)) .. (OwO[7]("ctcfcfceAXsWqY",(0xb6),2)) .. (OwO[7]("cbcfAzAfAfqWWW",(0xb6),2)))]or _G.Settings.SeaStack[((OwO[7]("AtbYstqRXGGRWqzfftqbGb",(0x3e),3)) .. (OwO[7]("ftYzAYARYefqAczfttRzDV",(0x3e),3)))]or
_G.Settings.Race[((OwO[7]("bsscqRcVYVsYGfzDDAbR",(0xa2),3)))]or _G.Settings.Items[((OwO[7]("YfzVVWVVsAcqRXcXccAGGD",(0xc2),1)) .. (OwO[7]("YGbWYsVXsAesRYefcAsbAX",(0xc2),1)))]or
_G.Settings.SeaEvent[((OwO[7]("qzAWARqfceszqcqXqe",(0x2b),5)))]or _G.Settings.Items[((OwO[7]("tVtVbAWbXAVbYWYAzf",(0xe7),6)) .. (OwO[7]("tetVbGbAbsVYzWWYYf",(0xe7),6)))]or
_G.Settings.Race[((OwO[7]("WDVXfGfeWXzc",(0x5c),2)) .. (OwO[7]("XstXVYWWWRtt",(0x5c),2)) .. (OwO[7]("tGVXfzWRfAtc",(0x5c),2)) .. (OwO[7]("WzVXfzWRWftV",(0x5c),2)) .. (OwO[7]("fcWsWAWe",(0x5c),2)))]or _G.Settings.Race[((OwO[7]("GAeWcYeeeWDR",(0x92),5)) .. (OwO[7]("GAceqWGYezeD",(0x92),5)) .. (OwO[7]("cXcXefccDAGb",(0x92),5)) .. (OwO[7]("cfeYcteGeR",(0x92),5)))]or
_G.Settings.Race[((OwO[7]("tczAXfAtYbYAtszqtWeV",(0x4d),3)))]or _G.Settings.Race[((OwO[7]("cecWcqeeGAseqtqtsWcRXVfRfsXt",(0x3a),6)))]or
_G.Settings.Combat[((OwO[7]("fRszftXRRRRbVXGq",(0x64),3)) .. (OwO[7]("qGfztXfseRsVtzzs",(0x64),3)) .. (OwO[7]("DXtAtRGbWWRR",(0x64),3)))]or _G.Settings.Items[((OwO[7]("ssRzRYRssG",(0xdf),2)) .. (OwO[7]("RGRfRRRssV",(0xdf),2)) .. (OwO[7]("RAGqAYqWcz",(0xdf),2)) .. (OwO[7]("GRetAXqWes",(0xdf),2)) .. (OwO[7]("eeebcG",(0xdf),2)))]or
_G.Settings.Farm[((OwO[7]("eXRDebsGXfcccsszqYWbsAsDDbfq",(0x98),2)))]or _G.Settings.Farm[((OwO[7]("GfGtGRAb",(0xf3),2)) .. (OwO[7]("GbGDctDz",(0xf3),2)) .. (OwO[7]("GfctsDRR",(0xf3),2)) .. (OwO[7]("sXGqRYRX",(0xf3),2)) .. (OwO[7]("GRGRRzce",(0xf3),2)))]or
_G.Settings.Items[((OwO[7]("bRfqYYGzGqVb",(0xd4),6)) .. (OwO[7]("VcbVWGYsGqRW",(0xd4),6)) .. (OwO[7]("YeYWGDGA",(0xd4),6)))]or _G.Settings.Items[((OwO[7]("ReVcYfYcAqeXGbGcRcRqRRcf",(0xd7),4)))]or
_G.Settings.Farm[((OwO[7]("tRfAcXVY",(0x8c),3)) .. (OwO[7]("zRRsctYf",(0x8c),3)) .. (OwO[7]("bczRcftb",(0x8c),3)) .. (OwO[7]("RRfAXfWb",(0x8c),3)) .. (OwO[7]("zb",(0x8c),3)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((OwO[7]("ttsfzebbfs",(0xf6),3)) .. (OwO[7]("fYAfGcXzWA",(0xf6),3)) .. (OwO[7]("WYetfqVbqq",(0xf6),3)) .. (OwO[7]("Gzcq",(0xf6),3)))]or _G.Settings.Items[((OwO[7]("VAzzVYVRsReG",(0xc5),1)) .. (OwO[7]("bAzWYGWVcsGs",(0xc5),1)) .. (OwO[7]("bebYYVYb",(0xc5),1)))]or
_G.Settings.Farm[((OwO[7]("WsWfRGRfWcfzWRDXtGWt",(0xc8),3)) .. (OwO[7]("WfGGRfGRfXWRDXzRVt",(0xc8),3)))]or _G.Settings.Farm[((OwO[7]("tXXfXYffVz",(0x6d),4)) .. (OwO[7]("WWfbXGfcft",(0x6d),4)) .. (OwO[7]("qcfzXYfYfV",(0x6d),4)) .. (OwO[7]("XtzVWzbD",(0x6d),4)))]or
_G.Settings.Farm[((OwO[7]("AWXtfsttVqXqbXzcYX",(0x6f),1)) .. (OwO[7]("DVXWXAtRtsVWYsbRVq",(0x6f),1)))]or _G.Settings.Items[((OwO[7]("GqcDcAeeDWqYstszAqRtDbAWsGAbAA",(0x97),5)))]or
_G.Settings.Items[((OwO[7]("tsbczzWe",(0xe),6)) .. (OwO[7]("tetGWGXR",(0xe),6)) .. (OwO[7]("DDbDbqzz",(0xe),6)) .. (OwO[7]("bWzXbttA",(0xe),6)) .. (OwO[7]("bzzf",(0xe),6)))]or _G.Settings.Farm[((OwO[7]("YVetzczsVtRD",(0x19),2)) .. (OwO[7]("zcYGeeVbVVYD",(0x19),2)) .. (OwO[7]("ztzfzzVVYYVc",(0x19),2)))]or
_G.Settings.Items[((OwO[7]("XXXWXGbt",(0x74),2)) .. (OwO[7]("XcXftcVb",(0x74),2)) .. (OwO[7]("fAzVXbWX",(0x74),2)) .. (OwO[7]("XcXbXDXs",(0x74),2)))]or _G.Settings.Items[((OwO[7]("qXXbXAXRfsXqfDtWzYGftRtcbfYA",(0x3b),2)))]or
_G.Settings.Farm[((OwO[7]("tzXVXAfVVe",(0x72),4)) .. (OwO[7]("tXfeXDfGVe",(0x72),4)) .. (OwO[7]("WefVfqffWW",(0x72),4)) .. (OwO[7]("ffXR",(0x72),4)))]or _G.Settings.Raid[((OwO[7]("fttetGWVVVffWfzbzD",(0x55),5)))]or
_G.Settings.Main[((OwO[7]("tfYszGcWXzYfWDeG",(0x43),3)) .. (OwO[7]("qfXsqeqzqfsXGqVe",(0x43),3)) .. (OwO[7]("VfVqVqsVXYtbtDze",(0x43),3)) .. (OwO[7]("fstcWVbzXtYcDe",(0x43),3)))]or
_G.Settings.Main[((OwO[7]("sADzqYfRbRfYWVWDzRXG",(0x55),1)) .. (OwO[7]("ARDRqffYXYWGVqXsztXG",(0x55),1)) .. (OwO[7]("ARqGDVzVtetYWVWYbV",(0x55),1)))]then
for Wq8,isskd in pairs((game:GetService(((OwO[7]("XefWXDWcfAtXfs",(0x2a),6))))).LocalPlayer.Character:GetDescendants())do
if isskd:IsA(((OwO[7]("XVzVzRYGbXVWGbRs",(0xae),1))))then
isskd.CanCollide=(((1+1)==0x1));
end
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if _G.Settings.Main[((OwO[7]("WqXXXVfXVbbtWsWfWc",(0x6c),4)))]or _G.Settings.Farm[((OwO[7]("bcWzDRzXzGft",(0xf8),3)) .. (OwO[7]("eRftfsAfWGff",(0xf8),3)) .. (OwO[7]("zGVWfszXtGzf",(0xf8),3)) .. (OwO[7]("qfzRzf",(0xf8),3)))]or
_G.Settings.Items[((OwO[7]("qfAWAGsWWVXVDbqXqY",(0x2e),4)) .. (OwO[7]("cDAzstsDWVXGDbqbDt",(0x2e),4)))]or _G.Settings.Main[((OwO[7]("WfqWqGXWzVtz",(0x5e),4)) .. (OwO[7]("XfqzqqzftXXR",(0x5e),4)) .. (OwO[7]("DsqDqGzfWRfe",(0x5e),4)) .. (OwO[7]("DqqtXYqqqs",(0x5e),4)))]or
_G.Settings.Main[((OwO[7]("tqVsWYWRbfVtRXbGbezXGc",(0x2c),2)) .. (OwO[7]("fbWWtVWDtVbqVeRDzYzY",(0x2c),2)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((OwO[7]("eVRbYYAqssDYcA",(0x7c),6)) .. (OwO[7]("eeAfcReqGRsqDs",(0x7c),6)) .. (OwO[7]("ctcsAXsbAeDGDs",(0x7c),6)))]or _G.Settings.Fruit[((OwO[7]("YAzDYzYeYVARReGbsGcYRXRWetRs",(0xcc),4)))]or
_G.TeleportNPC or _G.Settings.Main[((OwO[7]("fYWVWbWWVeXfWzttztfcYzzezA",(0x53),5)))]or _G.Settings.Main[((OwO[7]("tWqqXsXeAtAWbXeAVRVWbzbfXDcG",(0x53),3)))]or
_G.Settings.Main[((OwO[7]("AqWfeVcADf",(0xa),3)) .. (OwO[7]("AqXfAVqsRf",(0xa),3)) .. (OwO[7]("DRszWYWsDf",(0xa),3)) .. (OwO[7]("sVsAXt",(0xa),3)))]or _G.Settings.Main[((OwO[7]("zVzqVbbXWYYsGcGtYfzbeAceAbRR",(0x9f),6)))]or
_G.Settings.Main[((OwO[7]("RbcsAqAfGfsWDVXG",(0x1d),1)) .. (OwO[7]("cGDGDGsRADDVDtze",(0x1d),1)) .. (OwO[7]("RGeRAGseAbDVqD",(0x1d),1)))]or _G.Settings.Farm[((OwO[7]("tYGqRseYYA",(0xbc),6)) .. (OwO[7]("tYGsRcRtGf",(0xbc),6)) .. (OwO[7]("GRGzRsRtGG",(0xbc),6)) .. (OwO[7]("RzRteb",(0xbc),6)))]then
if not(game:GetService(((OwO[7]("ecbVYXYAeVcttq",(0xc5),3))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("DXqAWcbbVbtXXqzG",(0x83),3))))then
local epuRC=Instance.new(((OwO[7]("eWeDAXAsAGsWDXqVseqVqWWV",(0x90),2))));
epuRC.Name=((OwO[7]("XYzYbqVYzWVGRDRe",(0xad),1)));
epuRC.Parent=(game:GetService(((OwO[7]("YYVXYXzsYVVDYW",(0xc3),4))))).LocalPlayer.Character.HumanoidRootPart;
epuRC.MaxForce=Vector3.new((0x3d0900-0x3b8260),((100000+0x273)-0x273),(0x21*0xbd6+0xa));
epuRC.Velocity=Vector3.new((0x1f0-0x1f0),(0x84-0x84),(0x5a-0x5a));
end
end
end
end);
end);
spawn(function()
pcall(function()
(game:GetService(((OwO[7]("zcGRGfcfcXceAsAYAWqf",(0xe9),1))))).Stepped:Connect(function()
if _G.Settings.Main[((OwO[7]("XGfXGVGsbXVsctfecW",(0x59),3)))]or _G.Settings.Farm[((OwO[7]("VetcbfbcRqYDVG",(0xa7),4)) .. (OwO[7]("tRbtRzYYzYzqzV",(0xa7),4)) .. (OwO[7]("tYRXVfbtzezqzc",(0xa7),4)))]or
_G.Settings.Items[((OwO[7]("tcRtefecGX",(0xb8),6)) .. (OwO[7]("GqGYRWeWGb",(0xb8),6)) .. (OwO[7]("zDbbRXRqcf",(0xb8),6)) .. (OwO[7]("ebRYec",(0xb8),6)))]or _G.Settings.Main[((OwO[7]("qXsfDtDzzstV",(0x41),1)) .. (OwO[7]("sXsVqeeetcXW",(0x41),1)) .. (OwO[7]("AbAsDteetXff",(0x41),1)) .. (OwO[7]("AWsXqWqGXb",(0x41),1)))]or
_G.Settings.Main[((OwO[7]("XXcGceAXqc",(0xbc),2)) .. (OwO[7]("XXcecAsbqV",(0xbc),2)) .. (OwO[7]("stXYAXAXqz",(0xbc),2)) .. (OwO[7]("eDAWceAWsc",(0xbc),2)) .. (OwO[7]("At",(0xbc),2)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((OwO[7]("bYWeGWRXReVq",(0xc9),6)) .. (OwO[7]("VtzRttGRRYGq",(0xc9),6)) .. (OwO[7]("YzVcGRGDGeef",(0xc9),6)) .. (OwO[7]("GeRbRY",(0xc9),6)))]or _G.Settings.Fruit[((OwO[7]("RqGfRGRsRRDAcseYqcsectczAVAX",(0xef),4)))]or
_G.TeleportNPC or _G.Settings.Main[((OwO[7]("cYAfARXftqDGetqqGtRfXeVbXs",(0xe6),3)))]or _G.Settings.Main[((OwO[7]("bqzYbDtAfqYzGtYcVRbAebcWcARf",(0xa7),6)))]or
_G.Settings.Main[((OwO[7]("ccGWGXRD",(0x81),5)) .. (OwO[7]("secfRzGt",(0x81),5)) .. (OwO[7]("RYsYczRs",(0x81),5)) .. (OwO[7]("RVsYcVRD",(0x81),5)) .. (OwO[7]("GRGb",(0x81),5)))]or _G.Settings.Main[((OwO[7]("DVqzbzGXRYzXzXYDtsbGAsVcbefe",(0xf1),3)))]or
_G.Settings.Main[((OwO[7]("WtWXtAzbXDVY",(0x90),1)) .. (OwO[7]("XtWYWzfcYszV",(0x90),1)) .. (OwO[7]("XsWYWAfcVtbX",(0x90),1)) .. (OwO[7]("ffWfWsbRzY",(0x90),1)))]or _G.Settings.Farm[((OwO[7]("qDAqszsqtt",(0x3b),4)) .. (OwO[7]("qRDtsYDftt",(0x3b),4)) .. (OwO[7]("qWDtszDRDf",(0x3b),4)) .. (OwO[7]("sVDtss",(0x3b),4)))]then
for wb5,_gzyB in pairs((game:GetService(((OwO[7]("DXAqqYqXfRfsff",(0x42),1))))).LocalPlayer.Character:GetDescendants())do
if _gzyB:IsA(((OwO[7]("VGbVzYbbbDYeVeVf",(0xe9),5))))then
_gzyB.CanCollide=((not(0x0==0x0)));
end
end
end
end);
end);
end);
function StopTween(_MK5)
if(((1012*1766+6)%61)>=0x3d)then end
if not _MK5 then
_G.StopTween=(((0x1+0x0)==0x1));
if OwO[6](OwO[10][1])~=2307926948 then error(0x54d2) end
TweenPlayer((game:GetService(((OwO[7]("YsGzRRGAeceYAe",(0xde),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
if(game:GetService(((OwO[7]("RfRReseXcqccsD",(0xca),2))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("bDzXzAtAYcVqGtzq",(0xda),6))))then
((game:GetService(((OwO[7]("YAGbRGGceeeVAR",(0xdf),2))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((OwO[7]("AGeXcXeXsccYcqcs",(0x6),4))))):Destroy();
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x6602) end
_G.StopTween=(((0x1-0x1)==0x2));
end
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x417c) end
function RemoveAnimation(JCfC3)
JCfC3.Humanoid:ChangeState((0x36a-0x35f));
if(((3051*2590+1)%26)==0x5)then end
if JCfC3.Humanoid:FindFirstChild(((OwO[7]("VqYRYcRzRXRcRssf",(0xe6),2))))then
JCfC3.Humanoid.Animator:Destroy();
end
end
if(((2505*1729+5)%25)==0x17)then end
spawn(function()
pcall(function()
while wait()do
for _XHiQ,_GUS in pairs((game:GetService(((OwO[7]("XRWXzDbcbXVeYG",(0x99),1))))).LocalPlayer.Backpack:GetChildren())do
if _GUS:IsA(((OwO[7]("bczYVXbD",(0xfd),6))))then
if _GUS:FindFirstChild(((OwO[7]("AtDffeXzWRtzXz",(0x61),1)) .. (OwO[7]("DbDefbfDtbtqWs",(0x61),1)) .. (OwO[7]("AWDAfGXzWR",(0x61),1))))then
SelectWeaponGun=_GUS.Name;
end
end
end
end
end);
end);
GameTimeParagraph=_UWQCJ.MainTab:Paragraph({
Title=((OwO[7]("DbXGcsqYfsszttbfDefqWVqq",(0x13),2))),
Desc=((OwO[7]("WX",(0x76),5))),
Image=((OwO[7]("GXRGGtGDRe",(0x84),5))),
ImageSize=((20+0x1d9)-0x1d9)
});
if(((57*754+6)%97)>=0x61)then end
spawn(function()
while task.wait()do
pcall(function()
local _N3AR=math.floor(workspace.DistributedGameTime+(0.5+0x0));
local Ii8Q=math.floor(_N3AR/((60+0x16a)-0x16a)^(0x36f-0x36d))%(0x3*0x2+0x12);
local _FNV=math.floor(_N3AR/(0x38e-0x352)^((1+0x349)-0x349))%(0x1a*0x2+0x8);
local Jb6QF=math.floor(_N3AR/(0x8ac-0x870)^(0x270-0x270))%(0x7*0x8+0x4);
GameTimeParagraph:SetDesc(Ii8Q..((OwO[7]("czAcqXfAetbqYtfb",(0xe9),3))).._FNV..((OwO[7]("fWReeDzDAGAsYYbt",(0x95),2)))..Jb6QF..((OwO[7]("AGceGfbq",(0x89),2))));
end);
end
end);
FpsParagraph=_UWQCJ.MainTab:Paragraph({
Title=((OwO[7]("sRsbsV",(0x1b),4))),
Desc=((OwO[7]("fz",(0x12),6))),
Image=((OwO[7]("sRDtDzqYqRqqXG",(0x83),2))),
ImageSize=(0x230-0x21c)
});
if(((465*674+6)%55)>=0x37)then end
spawn(function()
while task.wait()do
pcall(function()
FpsParagraph:SetDesc(workspace:GetRealPhysicsFPS());
end);
end
end);
if(((3004*1105+2)%75)==0x34)then end
PingParagraph=_UWQCJ.MainTab:Paragraph({
Title=((OwO[7]("eYGDVAezeYGbsbcARYqbAqeA",(0x65),2))),
Desc=((OwO[7]("fG",(0x44),4))),
Image=((OwO[7]("DsqWqqqcqtDt",(0x2f),5))),
ImageSize=(0x264-0x250)
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xeac4) end
spawn(function()
while task.wait()do
pcall(function()
PingParagraph:SetDesc((game:GetService(((OwO[7]("YYzzYqVqVc",(0x6c),5))))).Network.ServerStatsItem[((OwO[7]("YsVzzYVqczGeYVYVGW",(0xbd),4)))]:GetValueString());
end);
end
end);
LevelFarmSection=_UWQCJ.MainTab:Section({
Title=((OwO[7]("WzfRqtWeVXXe",(0x9),2))),
TextXAlignment=((OwO[7]("sRDsfsfe",(0x5d),1)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x2319) end
local _SHu7Z={((OwO[7]("tbfsqfWczeXV",(0xc),2))),((OwO[7]("RsqDqc",(0x7e),4))),((OwO[7]("tsGeRfbsGRRD",(0x1f),4)))};
ChooseWeaponDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("WVtAqYtstsXcbqYbWXGbRbtW",(0xdd),2))),
Values=_SHu7Z,
Value=_G.Settings.Main[((OwO[7]("YVGXGeGbRfGAzDccctcDADsXAY",(0x83),6)))],
Callback=function(_Ykw)
_G.Settings.Main[((OwO[7]("qzzRbAqfszVecRfXAzsRDsRfzV",(0x9c),3)))]=_Ykw;
(getgenv()).SaveSetting();
end
});
if(((3848*233+3)%30)==0x11)then end
task.spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Main[((OwO[7]("AfeRRXsRzfbeYzDGsfbRRfsRqW",(0x38),3)))]==((OwO[7]("zYcYRbVVRDAf",(0x39),4)))then
for _Kxrf6,_hT1 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _hT1.ToolTip==((OwO[7]("GYRXeXeWRt",(0xb1),6)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(_hT1.Name))then
_G.Settings.Main[((OwO[7]("DsDXsDDeqfDzqRqqbGfVXsfVXAfWfG",(0x3c),4)))]=_hT1.Name;
end
end
end
elseif _G.Settings.Main[((OwO[7]("sGAcARszsAsXWRqYDDqYDsqtqR",(0x27),4)))]==((OwO[7]("DGqYeW",(0x71),2)))then
for G9IW,_S7R in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _S7R.ToolTip==((OwO[7]("YDzqVAVDGf",(0xcd),4)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(_S7R.Name))then
_G.Settings.Main[((OwO[7]("tXDcVtcsebbAGWGfzGfWeeczDAWYGs",(0x47),3)))]=_S7R.Name;
end
end
end
elseif _G.Settings.Main[((OwO[7]("sVfsXYtctWtXfYYsYGYfYtRRGY",(0x6d),1)))]==((OwO[7]("sWfqfG",(0xb4),4)))then
for YAbAj,p0Ho in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if p0Ho.ToolTip==((OwO[7]("VVVVRc",(0x16),2)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(p0Ho.Name))then
_G.Settings.Main[((OwO[7]("fVXYqzDzeWGXqbcfeDcDAAesteecAc",(0x1),3)))]=p0Ho.Name;
end
end
end
elseif _G.Settings.Main[((OwO[7]("DWDAqVqXqsqGAeWYfqWetetAtt",(0x17),6)))]==((OwO[7]("WDYcGWtDYeGq",(0x10),4)))then
for EaWu,_vIuF in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _vIuF.ToolTip==((OwO[7]("DXqtqtDfcVszDWqGDtqt",(0xad),5)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(_vIuF.Name))then
_G.Settings.Main[((OwO[7]("tbtDbGbWbqbefAVRYtGcGtGDRDeXRY",(0xb3),6)))]=_vIuF.Name;
end
end
end
end
end);
end
end);
if(((1952*3706+3)%48)==0x1c)then end
local UaRC={((OwO[7]("bWfRWqRRAcsGctAtRs",(0x4e),1))),((OwO[7]("XRzbccYzXADDstRetzRAeVzG",(0xe9),3))),((OwO[7]("YWAYDfGWcXDtRWDbqq",(0x57),4)))};
LevelFarmMethodDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("cXszGfDzqzRt",(0x7c),2)) .. (OwO[7]("cWeVGXcYDsRY",(0x7c),2)) .. (OwO[7]("AbesGfczsqRV",(0x7c),2))),
Values=UaRC,
Value=_G.Settings.Main[((OwO[7]("XRWtbYbztc",(0xa3),1)) .. (OwO[7]("XtWYbtbsYY",(0xa3),1)) .. (OwO[7]("VqXqzXzAYt",(0xa3),1)) .. (OwO[7]("WXWV",(0xa3),1)))],
Callback=function(dG3)
_G.Settings.Main[((OwO[7]("fWXGWXbXYtWsWqbYVR",(0x49),2)) .. (OwO[7]("fefVWbfqtzzbGGbt",(0x49),2)))]=dG3;
(getgenv()).SaveSetting();
end
});
if(((960*495+2)%11)==0x4)then end
AutoLevelFarmToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("VXXWWGReqVsfRtqcAYGesXAX",(0x3a),5))),
Desc=((OwO[7]("qqfczfqeXRVetVWfGzzttRet",(0x3c),6))),
Value=_G.Settings.Main[((OwO[7]("qYAVAbAWGeDfAzstqt",(0x23),5)))],
Callback=function(_uHs1v)
_G.Settings.Main[((OwO[7]("qAcXfWfzsAcsqqYWGV",(0x6d),3)))]=_uHs1v;
StopTween(_G.Settings.Main[((OwO[7]("ADsXDGXetYDqqfqYtW",(0x85),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((OwO[7]("WbtDWDtbYV",(0xcd),5)) .. (OwO[7]("WDteWetAte",(0xcd),5)) .. (OwO[7]("bWfWtRWstD",(0xcd),5)) .. (OwO[7]("Xstc",(0xcd),5)))]==((OwO[7]("zbfcfcVqqWAeGVDDqtsDebGX",(0x42),1)))and _G.Settings.Main[((OwO[7]("YYbVbbbWXeVfbzztYt",(0x63),5)))]then
pcall(function()
CheckQuest();
if(game:GetService(((OwO[7]("VbbRVcVYGAGWGbcceD",(0xbf),1))))).Enemies:FindFirstChild(Mon)then
for paK3,_y3LM in pairs((game:GetService(((OwO[7]("VqYGGfYRYsGAGARVcz",(0xec),2))))).Enemies:GetChildren())do
if _y3LM:FindFirstChild(((OwO[7]("fzsbzVGb",(0xff),3)) .. (OwO[7]("bzRbqYDV",(0xff),3)) .. (OwO[7]("bbqbqYWz",(0xff),3)) .. (OwO[7]("bbWzfYXz",(0xff),3))))and _y3LM:FindFirstChild(((OwO[7]("RzezeDsYAYqtDVDV",(0x15),1))))and _y3LM.Humanoid.Health>
(0x0-0x0)then
if _y3LM.Name==Mon then
repeat
(game:GetService(((OwO[7]("bAzzzVzXzcVqGGYbYbRD",(0x8),2))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("VXbtYzVRRAGVGXcADcDRsbAzDYDzft",(0xbf),1)))]);
AutoHaki();
PosMon=_y3LM.HumanoidRootPart.CFrame;
MonFarm=_y3LM.Name;
TweenPlayer(_y3LM.HumanoidRootPart.CFrame*Pos);
_y3LM.Humanoid.WalkSpeed=(0x1e8-0x1e8);
_y3LM.HumanoidRootPart.Size=Vector3.new((0x12f-0x12e),(0x199-0x198),((1+0x152)-0x152));
Attack();
until not _G.Settings.Main[((OwO[7]("WfqWqGXWzVtzfqftfs",(0x5e),4)))]or _y3LM.Humanoid.Health<=(0x213-0x213)or(not _y3LM.Parent)or
(game:GetService(((OwO[7]("RYRqcteVAzAfDb",(0xc4),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((OwO[7]("YfYeYXYAYzVYYzVRWezXVfVXGDRbRV",(0x6d),5)))]);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((OwO[7]("qYWfsDDsRR",(0x2),3)) .. (OwO[7]("ttefRDestR",(0x2),3)) .. (OwO[7]("YtcXeqWqqq",(0x2),3)) .. (OwO[7]("csXc",(0x2),3)))]==((OwO[7]("DtRDGXDRbfVefqVqYV",(0x79),5)))and _G.Settings.Main[((OwO[7]("cfctAcDsfesWsbsefz",(0xa2),2)))]then
pcall(function()
for NXvO5,Mt9K in pairs(game.Workspace.Enemies:GetChildren())do
if Mt9K:FindFirstChild(((OwO[7]("zGtXtsbDbVbezzzq",(0x9c),4))))and Mt9K:FindFirstChild(((OwO[7]("qfqRqzXefcqY",(0x48),6)) .. (OwO[7]("qVqeXtDqXefG",(0x48),6)) .. (OwO[7]("XGXqXYqq",(0x48),6))))and Mt9K.Humanoid.Health>(0x244-0x244)then
if Mt9K.Name then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(Mt9K:FindFirstChild(((OwO[7]("fDWVtsWAWbWGWsWz",(0xd3),5)) .. (OwO[7]("XbtAtqtRfeWVtVtz",(0xd3),5))))).Position).Magnitude<=(0x13880-0x124f8)then
repeat
(game:GetService(((OwO[7]("XRsRDRVGcGYRGeeRGGbe",(0x90),3))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("fDWGtWWAtRtbXVztzsYzVsYGGGGeGf",(0xc9),6)))]);
TweenPlayer(Mt9K.HumanoidRootPart.CFrame*Pos);
Mt9K.HumanoidRootPart.Size=Vector3.new((0x363-0x362),(0x4-0x3),((1+0x13e)-0x13e));
Mt9K.HumanoidRootPart.Transparency=(0xbb-0xba);
Mt9K.Humanoid.JumpPower=(0x321-0x321);
Mt9K.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=Mt9K.HumanoidRootPart.CFrame;
MonFarm=Mt9K.Name;
until not _G.Settings.Main[((OwO[7]("WsqDXbXDVWbfWcfqWR",(0x6a),4)))]or(not Mt9K.Parent)or Mt9K.Humanoid.Health<=(0x12e-0x12e)or
(not game.Workspace.Enemies:FindFirstChild(Mt9K.Name));
end
end
end
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x145b) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("AADVqVDAzDtY",(0xb9),5)) .. (OwO[7]("DqqfDfDszDtV",(0xb9),5)) .. (OwO[7]("DqqtDADDfe",(0xb9),5)))]==((OwO[7]("YXVWAVezeDDXeeRAqs",(0xe0),6)))and _G.Settings.Main[((OwO[7]("XztbbezbfGYtztzsbf",(0x5c),5)))]then
pcall(function()
CheckQuest();
local _qNe8=(game:GetService(((OwO[7]("AbescseeAtcccq",(0x10),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(_qNe8,NameMon)then
(game:GetService(((OwO[7]("VRcGeRbReRtRcGWRfe",(0xc0),3)) .. (OwO[7]("eRARVRfGXRqGbeYR",(0xc0),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("GtGcGVRqGbeecbcWAzAfAcct",(0x85),6))));
end
if(game:GetService(((OwO[7]("RcWVXXtAfVRteq",(0x55),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))then
(game:GetService(((OwO[7]("YYGqGzRXRqeccGcVeA",(0x9d),6)) .. (OwO[7]("GXGcGDeGeDcAebcD",(0x9d),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("DGAADbsGscXtDbqRqXqb",(0x37),4))),NameQuest,
LevelQuest);
elseif(game:GetService(((OwO[7]("XAqzXzqWXcXtXY",(0x58),4))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((2-1)==0x1))then
if(game:GetService(((OwO[7]("ARsXsYDqqcqAXAfWXt",(0x4b),6))))).Enemies:FindFirstChild(Mon)then
for _TtuO5,Ein1 in pairs((game:GetService(((OwO[7]("qYcRVcVAVDqffWszVb",(0xee),3))))).Enemies:GetChildren())do
if Ein1:FindFirstChild(((OwO[7]("tDXVfsXAXbXG",(0xc3),5)) .. (OwO[7]("fqfYWWXWXzft",(0xc3),5)) .. (OwO[7]("WVfWXWfR",(0xc3),5))))and Ein1:FindFirstChild(((OwO[7]("cReRGRzRDRDRWGtc",(0x40),3))))and
Ein1.Humanoid.Health>(0x4b-0x4b)then
if Ein1.Name==Mon then
if string.find((game:GetService(((OwO[7]("zeVcVzYGRcGRGc",(0x79),5))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,NameMon)then
repeat
(game:GetService(((OwO[7]("GeVAYGRGGcGtGbRVefeb",(0xd8),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("GqGWGXGARtGYRcefDecGeqcGeDcbce",(0xde),4)))]);
AutoHaki();
PosMon=Ein1.HumanoidRootPart.CFrame;
TweenPlayer(Ein1.HumanoidRootPart.CFrame*Pos);
Ein1.Humanoid.WalkSpeed=(0x16d-0x16d);
Ein1.HumanoidRootPart.Size=Vector3.new((0x1d-0x1c),(0x9a-0x99),(0xe-0xd));
MonFarm=Ein1.Name;
Attack();
until not _G.Settings.Main[((OwO[7]("cqRXRVeXqbstcscfcc",(0xfc),4)))]or Ein1.Humanoid.Health<=(0x15b-0x15b)or
(not Ein1.Parent)or
(game:GetService(((OwO[7]("zbzAYXVtGWYDef",(0x7),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)));
end
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((OwO[7]("AesqWftzYVVGfGzfbWzVtGzsADzttY",(0xfd),3)))]);
end
end
end);
end
end
end);
AutoFastFarmToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("XszebRtVzAbVttzDzYWeYXVX",(0x8a),5))),
Desc=((OwO[7]("fbfczzqGtRVDtctGGeVcteeGYtVfAX",(0x1c),6))),
Value=_G.Settings.Main[((OwO[7]("WWWttsztXqVbYbYcGqADeYczczsY",(0x8f),1)))],
Callback=function(Khf6U)
_G.Settings.Main[((OwO[7]("DscDAbADWWXfDcsDDWtcfeXbqGXW",(0x2a),4)))]=Khf6U;
StopTween(_G.Settings.Main[((OwO[7]("XGfVXDqAsqtAbbtcWRXAVbYWYAzf",(0xe7),6)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xaf2f) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((OwO[7]("zcWAtWtARXVqzRbAzXeRGGYWVVYX",(0x98),4)))]and World1 then
if game.Players.LocalPlayer.Data.Level.Value>=(0x3*0x2+0x4)then
_G.Settings.Main[((OwO[7]("sXqfXtXzYsfVWWbbbb",(0x61),1)))]=((0x0==0x1));
_G.Settings.Main[((OwO[7]("tctszzYYebzYzqYGReAYYqGfGYAW",(0xf5),2)))]=((1<2));
end
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xbf0b) end
MasteryFarmSection=_UWQCJ.MainTab:Section({
Title=((OwO[7]("bbDYVqfGsDGRGWYtet",(0x2),3))),
TextXAlignment=((OwO[7]("VDVRYfVf",(0xe2),6)))
});
if World3 then
MasteryMethodList={((OwO[7]("cbsWYDeqcVRbseqGeY",(0x6b),2))),((OwO[7]("qtWbzbXXzsbcfftqbbfqYqVs",(0xd3),4))),((OwO[7]("RzAVYqGesDtRXfbWqt",(0x92),3))),((OwO[7]("GqYRbGeReszccbRsYXstAeGb",(0x8c),2))),((OwO[7]("DseczVfDzAbf",(0xfc),5)))};
elseif World2 or World1 then
MasteryMethodList={((OwO[7]("tfqYAsYAbXVftRYqez",(0x34),3))),((OwO[7]("XDzqVRXYzXYDtAVDVRWebVVG",(0x9),5))),((OwO[7]("YVRDbDtXsRRzzARbRG",(0xf9),3)))};
end
if(((2190*3191+3)%52)>=0x34)then end
MasteryMethodDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("DXGAqXXXRD",(0x71),2)) .. (OwO[7]("GbccqfRcsD",(0x71),2)) .. (OwO[7]("sfqWRXAWsz",(0x71),2)) .. (OwO[7]("cGGAAXDeef",(0x71),2)) .. (OwO[7]("qW",(0x71),2))),
Values=MasteryMethodList,
Value=_G.Settings.Main[((OwO[7]("YDYeGGGtRRcGDAReeGcAcbcAszqX",(0xbb),2)))],
Callback=function(KZ8ZE)
_G.Settings.Main[((OwO[7]("bRVXGsGqRsGYGcAqefGARWGcGqcR",(0xfc),5)))]=KZ8ZE;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0xbb36) end
AutoFruitMasteryToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("VAWcVfRYbfGzeezVRGAWVG",(0xa8),2)) .. (OwO[7]("YYRGtVVGYcbsRsRbVbcb",(0xa8),2))),
Value=_G.Settings.Main[((OwO[7]("zezWbXWtYcGRRtVG",(0xd0),6)) .. (OwO[7]("XGVzVtYGYDzctDRb",(0xd0),6)) .. (OwO[7]("VeVAVGGXGGYqYb",(0xd0),6)))],
Callback=function(MQ9)
_G.Settings.Main[((OwO[7]("XzzsVcYzbe",(0xee),6)) .. (OwO[7]("XzzcVRVfbq",(0xee),6)) .. (OwO[7]("zRzYVAYWbq",(0xee),6)) .. (OwO[7]("zRVfzGbsWR",(0xee),6)) .. (OwO[7]("YXYWVD",(0xee),6)))]=MQ9;
StopTween(_G.Settings.Main[((OwO[7]("eGVcXqzccfYWYbXz",(0xee),3)) .. (OwO[7]("GsteqsXDVXzfWfAY",(0xee),3)) .. (OwO[7]("DebAXqXXXWtzAz",(0xee),3)))]);
(getgenv()).SaveSetting();
end
});
AutoGunMasteryToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("qARVebDDGWesDYYYbcfqVG",(0xf4),5)) .. (OwO[7]("cDqYeAccDqcYcAfVYAVt",(0xf4),5))),
Value=_G.Settings.Main[((OwO[7]("qGYftDRzAsDVAA",(0x27),3)) .. (OwO[7]("DAqtVcfYGGVYqq",(0x27),3)) .. (OwO[7]("YRtWVeWbcseYXA",(0x27),3)))],
Callback=function(_svsX)
_G.Settings.Main[((OwO[7]("sRDXDVDXeA",(0x32),5)) .. (OwO[7]("sDqbDXDWeA",(0x32),5)) .. (OwO[7]("sqDXqAeqAf",(0x32),5)) .. (OwO[7]("qRDVDVDeqD",(0x32),5)) .. (OwO[7]("Df",(0x32),5)))]=_svsX;
StopTween(_G.Settings.Main[((OwO[7]("GqcDcAeeDWqRssAcscRtqY",(0x17),5)) .. (OwO[7]("ccezDGGGetAAAGsAAbAe",(0x17),5)))]);
(getgenv()).SaveSetting();
end
});
local iAxkP={};
local wcc=(game:GetService(((OwO[7]("qeXYXzqc",(0x4e),6)) .. (OwO[7]("XWqGXtfW",(0x4e),6)) .. (OwO[7]("XWDeXbXD",(0x4e),6)) .. (OwO[7]("qzqGfWfG",(0x4e),6)) .. (OwO[7]("XD",(0x4e),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("VtYfYcYsGeReRXRqAceYcsAW",(0xcf),2))));
if OwO[6](OwO[10][2])~=4189519857 then error(0xc71c) end
for _ubk,pGx in pairs(wcc)do
if pGx.Type==((OwO[7]("VDGzGcRAGf",(0xc9),6)))then
table.insert(iAxkP,pGx.Name);
end
end
ChooseSwordDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("cWAfVAeqsbGXDbqbRW",(0x7d),2))),
Values=iAxkP,
Value=_G.Settings.Main[((OwO[7]("YsbDbbbXbfVcYRYstVzDYf",(0xe7),5)) .. (OwO[7]("zszqbszYzctqbqVDYRVfYb",(0xe7),5)))],
Callback=function(_Rivbr)
_G.Settings.Main[((OwO[7]("GReGeAsVAzDs",(0x18),1)) .. (OwO[7]("cqeRDXqDAYDe",(0x18),1)) .. (OwO[7]("eDeGcWAeGVAe",(0x18),1)) .. (OwO[7]("eseWcWsY",(0x18),1)))]=_Rivbr;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x967a) end
function getInfoSword(W0W)
if game.Players.LocalPlayer.Character:FindFirstChild(W0W)then
return(((0x1+0x0)==0x1));
elseif game.Players.LocalPlayer.Backpack:FindFirstChild(W0W)then
return(((0x1+0x0)==0x1));
end
return((not(0x0==0x0)));
end
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Main[((OwO[7]("RbVzVcYzAReGRWGV",(0xd1),4)) .. (OwO[7]("VGceGAVsYeYAGqsG",(0xd1),4)) .. (OwO[7]("GGYRVAYXGbYAYe",(0xd1),4)))]then
if not getInfoSword(_G.Settings.Main[((OwO[7]("zAqYtfAcDzVA",(0xa6),3)) .. (OwO[7]("WAsYctXqqzXq",(0xa6),3)) .. (OwO[7]("WDAtqXWeDzfD",(0xa6),3)) .. (OwO[7]("WfWebzWD",(0xa6),3)))])then
(game:GetService(((OwO[7]("eDRAGVRqRRGD",(0x80),5)) .. (OwO[7]("RsGsRtRYetRR",(0x80),5)) .. (OwO[7]("RtGcRYRbRz",(0x80),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("VVbGzczsYszYVcVG",(0xae),4))),
_G.Settings.Main[((OwO[7]("ztVYWtARecWADqffYtYzeb",(0x6e),3)) .. (OwO[7]("XtRbsYqGAGVRbDVXDtVbeV",(0x6e),3)))]);
end
end
end);
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xfc8f) end
AutoSwordMasteryToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("eYAAYGceDbGe",(0x86),2)) .. (OwO[7]("cDAsYGesDtGs",(0x86),2)) .. (OwO[7]("czsVYbeVcRGc",(0x86),2))),
Value=_G.Settings.Main[((OwO[7]("XfbGbDzGfbYY",(0xde),5)) .. (OwO[7]("WfbqzYfYVYbV",(0xde),5)) .. (OwO[7]("WqbqzDfYYRzX",(0xde),5)) .. (OwO[7]("ttbRzqbzbs",(0xde),5)))],
Callback=function(_nt8O)
_G.Settings.Main[((OwO[7]("XbszscDztRfGXWqV",(0x41),4)) .. (OwO[7]("sGWeqAssDeDAqqbG",(0x41),4)) .. (OwO[7]("qGDRsADXqbDADe",(0x41),4)))]=_nt8O;
StopTween(_G.Settings.Main[((OwO[7]("bRGDReGDqbGfscsq",(0xea),1)) .. (OwO[7]("VzsccsRVccczsDGs",(0xea),1)) .. (OwO[7]("bzReRsRzcfczAt",(0xea),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("YXRszzzYzsRG",(0x1f),2)) .. (OwO[7]("tqVeebzDVXYG",(0x1f),2)) .. (OwO[7]("zzYXebVYVXVe",(0x1f),2)) .. (OwO[7]("bbzWVVzDVV",(0x1f),2)))]and _G.Settings.Main[((OwO[7]("DtsbAYAcsqsYszttXcqGDDqqqsXs",(0x2c),4)))]==((OwO[7]("tVbtVqWtYqYezctffR",(0x16),5)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((OwO[7]("qeXWqDfcXAWXXs",(0x3a),6))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("eeGfGfeeetAcsq",(0xf8),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
(game:GetService(((OwO[7]("eqXfzWczzb",(0x8e),3)) .. (OwO[7]("YqRffWqzbY",(0x8e),3)) .. (OwO[7]("WqDXetebbb",(0x8e),3)) .. (OwO[7]("czXY",(0x8e),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("AVfGXAXDtYWRzYYsVeYYYVGA",(0x6b),1))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((OwO[7]("fsWAzWzqYAYDGA",(0xa5),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x15-0x10)then
(game:GetService(((OwO[7]("YAbDzGbR",(0x67),5)) .. (OwO[7]("bYbGbRzf",(0x67),5)) .. (OwO[7]("bcbqYczf",(0x67),5)) .. (OwO[7]("bfzRbRbW",(0x67),5)) .. (OwO[7]("bc",(0x67),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("zzGsGseseVRbAsADDsDz",(0xec),1))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((OwO[7]("YebcbzzGYcVRVc",(0xe9),5))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("zsAeWVVbVXtqYR",(0x83),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _KPDQH,_oup in pairs((game:GetService(((OwO[7]("RbVfqeGVWffsVYWtfq",(0x95),3))))).Enemies:GetChildren())do
if _oup:FindFirstChild(((OwO[7]("eRDYXzRtDfeqeAqR",(0x82),3))))and _oup:FindFirstChild(((OwO[7]("fGtVzcbGYWVXVcRf",(0xa2),1)) .. (OwO[7]("XWWAzRzsbAVDYXGf",(0xa2),1))))then
if _oup.Name==Mon then
repeat
(game:GetService(((OwO[7]("fRYfeRzXXGYfWeqfzGWW",(0xf8),3))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("DVsRsYDtDesDqWqG",(0x35),4)) .. (OwO[7]("fRqfDWszsRDsDzDt",(0x35),4)) .. (OwO[7]("fRDcAAsRscDD",(0x35),4)))]);
Attack();
TweenPlayer(_oup.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_oup.HumanoidRootPart.Size=Vector3.new(((1+0x1be)-0x1be),(0x2b0-0x2af),(0x21c-0x21b));
_oup.HumanoidRootPart.Transparency=(0x2d7-0x2d6);
_oup.Humanoid.JumpPower=((0+0x190)-0x190);
_oup.Humanoid.WalkSpeed=((0+0x1b9)-0x1b9);
PosMon=_oup.HumanoidRootPart.CFrame;
MonFarm=_oup.Name;
until not _G.Settings.Main[((OwO[7]("cDefqRXYffDV",(0x52),6)) .. (OwO[7]("DqsbeeXXXDXV",(0x52),6)) .. (OwO[7]("sRADeeqYXDfb",(0x52),6)) .. (OwO[7]("qeqAqGfXfG",(0x52),6)))]or(not _oup.Parent)or
_oup.Humanoid.Health==(0x28a-0x28a)or
(game:GetService(((OwO[7]("GqRYRtcXefczeW",(0xa5),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))or
(not(game:GetService(((OwO[7]("eRRVRGebefeRcsAXAt",(0xfc),4))))).Enemies:FindFirstChild(_oup.Name))or
not _G.Settings.Main[((OwO[7]("YXVfzbzGVAVbVWAXRGGzYcGAGeRe",(0xb9),4)))]==((OwO[7]("AzDbDcqGqA",(0x34),5)));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((OwO[7]("btbDzDVXzY",(0xf3),6)) .. (OwO[7]("WsXRzVVXYG",(0xf3),6)) .. (OwO[7]("zWbDVVVDVz",(0xf3),6)) .. (OwO[7]("bqVXbzfcYs",(0xf3),6)) .. (OwO[7]("zqYV",(0xf3),6)))]);
end
end
end);
elseif _G.Settings.Main[((OwO[7]("VGftsqYtsfReAbzs",(0xb6),3)) .. (OwO[7]("bsbtRAGYzXDGRfRq",(0xb6),3)) .. (OwO[7]("RWRAWYVXDeGzRs",(0xb6),3)))]and _G.Settings.Main[((OwO[7]("fYWcWsbWtAWsXRVcVsVRGfGRGXYz",(0xcf),6)))]==((OwO[7]("tczRXztVtsfcVfYqWDGDVebz",(0xcf),2)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for Qy3,FHVf2 in pairs(game.Workspace.Enemies:GetChildren())do
if FHVf2.Name==Mon and FHVf2:FindFirstChild(((OwO[7]("eReceAcbAGAtAWqV",(0xba),2))))and FHVf2:FindFirstChild(((OwO[7]("RfeVcYRt",(0xac),6)) .. (OwO[7]("RbeWcfcR",(0xac),6)) .. (OwO[7]("ebeGcfRs",(0xac),6)) .. (OwO[7]("ebecetRc",(0xac),6))))then
repeat
(game:GetService(((OwO[7]("XfWsbRAbbXYssezzWXfD",(0xc4),3))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("DAqWDeXWXYXYfzWD",(0x77),2)) .. (OwO[7]("sYDzqRqfqRfWWsVf",(0x77),2)) .. (OwO[7]("qeqtqsqAWYVf",(0x77),2)))]);
Attack();
TweenPlayer(FHVf2.HumanoidRootPart.CFrame*Pos);
AutoHaki();
FHVf2.HumanoidRootPart.Size=Vector3.new((0x1d-0x1c),(0x155-0x154),((1+0x26b)-0x26b));
FHVf2.HumanoidRootPart.Transparency=(0xec-0xeb);
FHVf2.Humanoid.JumpPower=(0x0-0x0);
FHVf2.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=FHVf2.HumanoidRootPart.CFrame;
MonFarm=FHVf2.Name;
until not _G.Settings.Main[((OwO[7]("sqDDDAqecWAR",(0x2f),5)) .. (OwO[7]("qqDRqzczAfqG",(0x2f),5)) .. (OwO[7]("qfDRqAczsqDD",(0x2f),5)) .. (OwO[7]("DsDqqsDYDc",(0x2f),5)))]or(not FHVf2.Parent)or FHVf2.Humanoid.Health==
(0x313-0x313)or(not(game:GetService(((OwO[7]("fVfqWGWXWbtttttszA",(0x45),2))))).Enemies:FindFirstChild(FHVf2.Name))or
not _G.Settings.Main[((OwO[7]("fctWWttRWqtztsVfYtzDbAzszsbc",(0x53),5)))]==((OwO[7]("fffRfbWsfWDebWWe",(0x1b),6)));
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("teWsWctYtDtWbVbARzVszD",(0x89),4)) .. (OwO[7]("fefDtWWeWGGVzGtRbVbGzc",(0x89),4)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((OwO[7]("RGcXsWqqcYcRcqqe",(0xbd),2)) .. (OwO[7]("DeeseVcXeqsefbAD",(0xbd),2)) .. (OwO[7]("RGeVcecWcestDD",(0xbd),2)))]and _G.Settings.Main[((OwO[7]("tWftfVWAWDbAbGXbzeVqGRRGGAcW",(0x73),1)))]==((OwO[7]("zeXAtfVRscAV",(0x3f),1)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((OwO[7]("bsYGVVYeYsYcVRVVVY",(0x71),5))))).Enemies:FindFirstChild(((OwO[7]("XzqYqqqYqRXWzzWYfbfqfsWRfqWRWq",(0x53),4))))or
(game:GetService(((OwO[7]("tttebfzRVzVVYVYAVs",(0xe1),6))))).Enemies:FindFirstChild(((OwO[7]("RWcscbWqRVVWWADtfeqzeseYzA",(0x67),3))))or
(game:GetService(((OwO[7]("sWscDbsADXDqDqqRfG",(0x89),2))))).Enemies:FindFirstChild(((OwO[7]("VfzqVAGqARGsGDRXRVRqeDsV",(0xde),2))))or
(game:GetService(((OwO[7]("AXAYADDVqWqtXtXRqe",(0x54),6))))).Enemies:FindFirstChild(((OwO[7]("cAeYVfeeRYGcGRbtVARVcffeGzcA",(0x46),3))))then
for yETD1,tC2 in pairs((game:GetService(((OwO[7]("YXbfsDfDzsXsWcecsc",(0x51),3))))).Enemies:GetChildren())do
if tC2.Name==((OwO[7]("VAzDzezebXbfXAYebsbVbAYGVDYGYe",(0xdf),5)))or tC2.Name==((OwO[7]("teXXWeWVWAzWXGbfVfVARVGDcq",(0x7c),1)))or tC2.Name==((OwO[7]("WttqWXWqzsbqYeWAeARsRXcb",(0x8b),1)))or
tC2.Name==((OwO[7]("VDzDzYYWYRGDRzGYqVGbARAWAqDA",(0xb4),1)))then
if tC2:FindFirstChild(((OwO[7]("VDbVztVb",(0xb2),4)) .. (OwO[7]("bGbAzYVf",(0xb2),4)) .. (OwO[7]("VbbAzfzf",(0xb2),4)) .. (OwO[7]("VVzebDzf",(0xb2),4))))and tC2:FindFirstChild(((OwO[7]("bVYDVzVbVARXRzRs",(0x77),5))))and
tC2.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("DsqbXtfRfDfefftzbzWc",(0x1e),6))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("cteGGbsfscqtDcqVXVXGqq",(0x4b),6)) .. (OwO[7]("cVAsstDbARRqXfXtqqfYfq",(0x4b),6)))]);
Attack();
TweenPlayer(tC2.HumanoidRootPart.CFrame*Pos);
AutoHaki();
tC2.HumanoidRootPart.Size=Vector3.new(((1+0x54)-0x54),((1+0xd)-0xd),(0x332-0x331));
tC2.HumanoidRootPart.Transparency=((1+0x238)-0x238);
tC2.Humanoid.JumpPower=((0+0x1d7)-0x1d7);
tC2.Humanoid.WalkSpeed=(0x14b-0x14b);
PosMon=tC2.HumanoidRootPart.CFrame;
MonFarm=tC2.Name;
until not _G.Settings.Main[((OwO[7]("RtzfqeGbqs",(0x16),3)) .. (OwO[7]("RtYfReAzGs",(0x16),3)) .. (OwO[7]("sYGXbcebsA",(0x16),3)) .. (OwO[7]("sVRXecXYDc",(0x16),3)) .. (OwO[7]("Weqbcq",(0x16),3)))]or tC2.Humanoid.Health<=(0x0-0x0)or
(not tC2.Parent)or
(not(game:GetService(((OwO[7]("bAztzeYWYDYqGqRzGV",(0xc8),6))))).Enemies:FindFirstChild(tC2.Name))or
not _G.Settings.Main[((OwO[7]("GfYWVzVRYsYzYtsfeRRVGARsRcec",(0xca),4)))]==((OwO[7]("RGYXYVGbYc",(0xd6),4)));
end
elseif(game:GetService(((OwO[7]("qtDcXzXeXcXqfWWbtD",(0x68),2)) .. (OwO[7]("qeqqXAXWXAXDtVWA",(0x68),2))))):FindFirstChild(((OwO[7]("DWqbqYDbceXVfzWtWstbtzfs",(0x1e),6))))then
TweenPlayer(tC2.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("sGeReqcRXsDA",(0x15),4)) .. (OwO[7]("cGeAcVXGsecc",(0x15),4)) .. (OwO[7]("eeeAcqXGDXsf",(0x15),4)) .. (OwO[7]("eVeecDcVcb",(0x15),4)))]and _G.Settings.Main[((OwO[7]("cssfstDGDWsteqffftXqWYWqWVfc",(0x29),6)))]==((OwO[7]("YffYqbRzsVAseAcXceAfceRe",(0x59),1)))then
pcall(function()
local QIaI=CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172+0x1-0x1),-(12142.8359375+0x1-0x1));
TweenPlayer(QIaI);
if(game:GetService(((OwO[7]("WYtRccbAsDtfXWtzfb",(0x9e),3))))).Enemies:FindFirstChild(((OwO[7]("bezDzVVcYYVsetAsGqRWRYReefsb",(0xe1),2))))or
(game:GetService(((OwO[7]("zYRWGGRAGYGfGqGGGs",(0x7e),5))))).Enemies:FindFirstChild(((OwO[7]("YDzfbGYtWRccReGteYeA",(0xb5),1))))or
(game:GetService(((OwO[7]("cfceAtcccqADADsGqY",(0xaa),2))))).Enemies:FindFirstChild(((OwO[7]("sRDXDADXXGbWXWXWXDftWbbe",(0x6c),2))))or
(game:GetService(((OwO[7]("VRYWYcYtYYGVGVRXeq",(0xf2),2))))).Enemies:FindFirstChild(((OwO[7]("AesDsqqXfVtqXWXAXqtt",(0x7d),2))))then
for wqQK,R2RC in pairs((game:GetService(((OwO[7]("ADDtXsfRfVWGWezszb",(0x59),1))))).Enemies:GetChildren())do
if R2RC.Name==((OwO[7]("bzVAVqRVRtRWsbcWRAGeGDRfGYes",(0x7b),5)))or R2RC.Name==((OwO[7]("ARDVDqDbzDtAXsfbXXXc",(0x39),5)))or R2RC.Name==((OwO[7]("fsDXGYscRWcXAcWDbzVGqqsX",(0xb),3)))or R2RC.Name==
((OwO[7]("sDqVqfDReeAzDzDefcXR",(0xb3),5)))then
if R2RC:FindFirstChild(((OwO[7]("cRcccAAbsGstsWXV",(0xaa),2)) .. (OwO[7]("eRcWAeDWAzsfsGqA",(0xaa),2))))and R2RC:FindFirstChild(((OwO[7]("qDsAqfDDDAfeXftq",(0x3c),1))))and
R2RC.Humanoid.Health>(0x302-0x302)then
repeat
(game:GetService(((OwO[7]("XRfXfqtztetVWszfVfbY",(0x2),6))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("AcAXRADRqtXcXtXDfDWXfY",(0x33),6)) .. (OwO[7]("ADDzDcqADfcYfRfcfYWqtY",(0x33),6)))]);
Attack();
TweenPlayer(R2RC.HumanoidRootPart.CFrame*Pos);
AutoHaki();
R2RC.HumanoidRootPart.Size=Vector3.new((0x50-0x4f),(0x95-0x94),(0x2c6-0x2c5));
R2RC.HumanoidRootPart.Transparency=(0x1b-0x1a);
R2RC.Humanoid.JumpPower=(0x0-0x0);
R2RC.Humanoid.WalkSpeed=(0x158-0x158);
PosMon=R2RC.HumanoidRootPart.CFrame;
MonFarm=R2RC.Name;
until not _G.Settings.Main[((OwO[7]("GscAcWeADXqcscAzsRRfqssA",(0x98),5)) .. (OwO[7]("etcceWDtGssAARAtsfAtsY",(0x98),5)))]or R2RC.Humanoid.Health<=(0x355-0x355)or
(not R2RC.Parent)or
(not(game:GetService(((OwO[7]("zsVbVcGtGqRXeXeVRY",(0xb7),6))))).Enemies:FindFirstChild(R2RC.Name))or
not _G.Settings.Main[((OwO[7]("cfAzAYsAsVAYetXzXYXtfcWtfeXq",(0x35),6)))]==((OwO[7]("VbbcbVzfbcbDzAzAVAVq",(0xa3),4)));
end
elseif(game:GetService(((OwO[7]("cRcfAcsXsfszsGDeXb",(0xa2),2)) .. (OwO[7]("AXAzsWAGsWsbqAqW",(0xa2),2))))):FindFirstChild(((OwO[7]("qGqqXcqqWYVfWfWfWstWbtVR",(0x4d),2))))then
TweenPlayer(R2RC.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("WsGzRtRsYW",(0xc6),6)) .. (OwO[7]("WsGtRfGRYY",(0xc6),6)) .. (OwO[7]("YfGGGDRqGb",(0xc6),6)) .. (OwO[7]("GfGRGXYzzf",(0xc6),6)) .. (OwO[7]("RGReRV",(0xc6),6)))]and _G.Settings.Main[((OwO[7]("GRsVsRDRqzqfXqbRffWetVzsbYYq",(0x2e),1)))]==((OwO[7]("YsVDWGGzzDtAeYRRzX",(0xbf),2)))then
pcall(function()
for mi5X,_t4nx in pairs(game.Workspace.Enemies:GetChildren())do
if _t4nx.Name and _t4nx:FindFirstChild(((OwO[7]("VXVDVtVXReGGcteR",(0xca),1))))and _t4nx:FindFirstChild(((OwO[7]("bWzXzqVYVtYGGRVz",(0xda),6)) .. (OwO[7]("zWzRzfbRYVYeGtVq",(0xda),6))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(_t4nx:FindFirstChild(((OwO[7]("sWDWqRqXDXDbDfDf",(0xb1),5)) .. (OwO[7]("AGqGqcDzsDDeqeqf",(0xb1),5))))).Position).Magnitude<=(0x1f40-0x1770)then
repeat
(game:GetService(((OwO[7]("eDReGAGVesARsGAGqYDW",(0xf6),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("WGWDWVtDbtbtzfVe",(0x3b),2)) .. (OwO[7]("ftWftzWstzbDVRRs",(0x3b),2)) .. (OwO[7]("tVWqtRtGVtRs",(0x3b),2)))]);
Attack();
TweenPlayer(_t4nx.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_t4nx.HumanoidRootPart.Size=Vector3.new((0x1cd-0x1cc),(0x181-0x180),(0x268-0x267));
_t4nx.HumanoidRootPart.Transparency=(0xd3-0xd2);
_t4nx.Humanoid.JumpPower=(0x15c-0x15c);
_t4nx.Humanoid.WalkSpeed=(0x16d-0x16d);
PosMon=_t4nx.HumanoidRootPart.CFrame;
MonFarm=_t4nx.Name;
until not _G.Settings.Main[((OwO[7]("eGeXGDYfARsYDfcV",(0x82),6)) .. (OwO[7]("zVetceAXsfcVGADW",(0x82),6)) .. (OwO[7]("cGcecVADsVAsAW",(0x82),6)))]or(not _t4nx.Parent)or _t4nx.Humanoid.Health==
((0+0x1fe)-0x1fe)or not _G.Settings.Main[((OwO[7]("RqRceRebcesRXsccARssszssqVff",(0x9a),2)))]==((OwO[7]("tDXVtYtczRzAzV",(0x82),1)));
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("DqfAsbsVsAfY",(0xa0),2)) .. (OwO[7]("cDDRWtsssqqY",(0xa0),2)) .. (OwO[7]("sbDqWtDVsqDR",(0xa0),2)) .. (OwO[7]("AtsfDzssDz",(0xa0),2)))]and _G.Settings.Main[((OwO[7]("ceADsXDzsqsXeAXDfXXAWbWAWtfG",(0x2c),6)))]==((OwO[7]("XWXcfXDA",(0x4d),6)))then
if(game:GetService(((OwO[7]("zeVWYVVRGGGbeY",(0x1),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((OwO[7]("zzzsYfVbGtYqeW",(0x6),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x46-0x41)then
(game:GetService(((OwO[7]("fstzWctVbzzfzDzAzW",(0xf7),6)) .. (OwO[7]("WVtftbbDzbVWbeVb",(0xf7),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("zqVYVWYcVXGARtGceYGq",(0xbb),6))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((OwO[7]("AbqsDqqWDsqYqf",(0xb4),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
pcall(function()
CheckBossQuest();
if(game:GetService(((OwO[7]("teXqWfWsbezAYDYfVX",(0x85),1))))).Enemies:FindFirstChild(SelectBoss)then
for R7p7,vqz in pairs((game:GetService(((OwO[7]("ffzVzDYbVfYzRRGGcc",(0xac),1))))).Enemies:GetChildren())do
if vqz.Name==selectBoss and vqz:FindFirstChild(((OwO[7]("zzWstebcbtbYzWzA",(0x99),4))))and
vqz:FindFirstChild(((OwO[7]("DVsDAzAb",(0xa7),5)) .. (OwO[7]("AXAbAfAf",(0xa7),5)) .. (OwO[7]("qAAbAYsf",(0xa7),5)) .. (OwO[7]("qDAesesf",(0xa7),5))))then
repeat
(game:GetService(((OwO[7]("WAXDfVWVfYfsfeXXXzXV",(0x3f),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("fcWXWDzezqbsztzYfXVXbc",(0x5a),5)) .. (OwO[7]("tctfWYbsbzfRVzbbzqzqbD",(0x5a),5)))]);
Attack();
TweenPlayer(vqz.HumanoidRootPart.CFrame*Pos);
AutoHaki();
vqz.HumanoidRootPart.Size=Vector3.new((0x143-0x142),(0x1b-0x1a),(0x2ca-0x2c9));
vqz.HumanoidRootPart.Transparency=(0x363-0x362);
vqz.Humanoid.JumpPower=(0xe0-0xe0);
vqz.Humanoid.WalkSpeed=(0x1b8-0x1b8);
PosMon=vqz.HumanoidRootPart.CFrame;
MonFarm=vqz.Name;
until not _G.Settings.Main[((OwO[7]("tqXbfXtGVe",(0x74),1)) .. (OwO[7]("tGfXfVteVe",(0x74),1)) .. (OwO[7]("WsXVXcWzWD",(0x74),1)) .. (OwO[7]("zDtAXzWbtD",(0x74),1)) .. (OwO[7]("fcXtfs",(0x74),1)))]or
not _G.Settings.Main[((OwO[7]("fqsGGzRqqczVzzccWVGXDAcYbtqD",(0xd5),3)))]==((OwO[7]("GbcfeqXG",(0xd3),3)))or(not vqz.Parent)or
vqz.Humanoid.Health==(0x1b0-0x1b0)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)))or(not(game:GetService(((OwO[7]("sWfYfRtzWWtbzVbRYG",(0x6d),1))))).Enemies:FindFirstChild(vqz.Name));
end
end
end
end);
end
end
end
end);
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("cbDfRRRcefsA",(0xdb),2)) .. (OwO[7]("GGccDGeWebcA",(0xdb),2)) .. (OwO[7]("RRcbDGRceseG",(0xdb),2)) .. (OwO[7]("GGRVeeeWee",(0xdb),2)))]and _G.Settings.Main[((OwO[7]("ezftVfeDcstRDsVVsbetcXADDsWR",(0x2),3)))]==((OwO[7]("cGsqDfstRfeVqzGRzY",(0x94),1)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((OwO[7]("tDbVzebsVAVGGc",(0x1d),2))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("GcRteYRecRczsG",(0xd0),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
(game:GetService(((OwO[7]("VzYWYXVV",(0xe3),6)) .. (OwO[7]("VsVtVDYs",(0xe3),6)) .. (OwO[7]("VszzVqYR",(0xe3),6)) .. (OwO[7]("VXVtYsGt",(0xe3),6)) .. (OwO[7]("YR",(0xe3),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("WbbYWcssGWbWbYqGWsADAtDV",(0xd),3))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((OwO[7]("qqXYXtWXffWzfW",(0x35),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x5f-0x5a)then
(game:GetService(((OwO[7]("tAXbWbWczt",(0x84),1)) .. (OwO[7]("XsXXWXWWzD",(0x84),1)) .. (OwO[7]("tsfztctzzc",(0x84),1)) .. (OwO[7]("XRXb",(0x84),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("cWbfefWqDAtssAVecebc",(0x81),3))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((OwO[7]("VWbRYRYWRcGtRY",(0xc0),1))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("AbAAAGDzsVDesY",(0x70),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for E7i,hzO in pairs((game:GetService(((OwO[7]("RfXRefWGRXeRcXqRqW",(0x78),3))))).Enemies:GetChildren())do
if hzO:FindFirstChild(((OwO[7]("VVzbYRVVRbGWGRcY",(0xc4),1))))and hzO:FindFirstChild(((OwO[7]("XffVWYXt",(0x3c),6)) .. (OwO[7]("XbfWWfWR",(0x3c),6)) .. (OwO[7]("fbfGWfXs",(0x3c),6)) .. (OwO[7]("fbfcftXc",(0x3c),6))))then
if hzO.Name==Mon then
repeat
(game:GetService(((OwO[7]("AVAssAqWqYqtDeXDfDXb",(0x45),6))))).Heartbeat:wait();
if hzO.Humanoid.Health<=hzO.Humanoid.MaxHealth*
_G.Settings.Setting[((OwO[7]("btbYqsVXDYVGWzqzceGDzbYRRqfX",(0x3b),3)))]/(0x2e*0x2+0x8)then
EquipWeapon((game:GetService(((OwO[7]("fARXfzzGbsWfYV",(0x8c),3))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(hzO.HumanoidRootPart.CFrame*CFrame.new(((0+0x1e4)-0x1e4),((25+0x21e)-0x21e),(0x161-0x161))*
CFrame.Angles(math.rad((-(0x8ca-0x870))),(0x125-0x125),(0x0-0x0)));
Skillaimbot=((not(0x1==0x0)));
UseSkill=(((2-1)==0x1));
else
UseSkill=((2<1));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[((OwO[7]("qWqAXVXXXsXGseWYtfbRbfbAzAzDzz",(0xf5),6)))]);
NormalAttack();
TweenPlayer(hzO.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
hzO.HumanoidRootPart.Size=Vector3.new((0x2b5-0x2b4),(0x1dc-0x1db),(0x315-0x314));
hzO.HumanoidRootPart.Transparency=(0x17-0x16);
hzO.Humanoid.JumpPower=(0x0-0x0);
hzO.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=hzO.HumanoidRootPart.CFrame;
MonFarm=hzO.Name;
AimBotSkillPosition=hzO.HumanoidRootPart.Position;
Skillaimbot=(((0x1+0x0)==0x1));
until not _G.Settings.Main[((OwO[7]("DVftAcAsstXD",(0xa9),2)) .. (OwO[7]("ceDsfesbsVDD",(0xa9),2)) .. (OwO[7]("AcDVfeAssqse",(0xa9),2)) .. (OwO[7]("ceAGsAsbsA",(0xa9),2)))]or(not hzO.Parent)or
hzO.Humanoid.Health==(0x0-0x0)or
(game:GetService(((OwO[7]("cXcGcbsfAWsVAt",(0x84),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))or
(not(game:GetService(((OwO[7]("AYcbcVAWcqAYscsDDf",(0x1a),4))))).Enemies:FindFirstChild(hzO.Name))or
not _G.Settings.Main[((OwO[7]("fzfffqfetXbqGttftqztbcztVAGY",(0x24),2)))]==((OwO[7]("ecGWRfGWRe",(0x1),5)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=((0x0==0x1));
end
end
end
else
UseSkill=(((1+1)==0x1));
TweenPlayer(CFrameMon);
UnEquipWeapon(SelectWeapon);
end
end
end);
elseif _G.Settings.Main[((OwO[7]("XDtYbfbYtc",(0xa3),1)) .. (OwO[7]("XRWtbYbztc",(0xa3),1)) .. (OwO[7]("XRtXbXbfVq",(0xa3),1)) .. (OwO[7]("VqXqzbzcVq",(0xa3),1)) .. (OwO[7]("WetXbA",(0xa3),1)))]and _G.Settings.Main[((OwO[7]("sXAfcbcGAAAbAWWXqGDzscDADeqe",(0x19),4)))]==((OwO[7]("AsqDWDsetYWzDcfRfDqRzRbY",(0xad),4)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _uEM,Bo4 in pairs(game.Workspace.Enemies:GetChildren())do
if Bo4.Name==Mon and Bo4:FindFirstChild(((OwO[7]("bebAbszzVRVbVtRY",(0x19),2))))and Bo4:FindFirstChild(((OwO[7]("DcYDXzzGzDXX",(0x7b),3)) .. (OwO[7]("zeVDDzecbqfW",(0x7b),3)) .. (OwO[7]("zbeRfqGf",(0x7b),3))))then
repeat
(game:GetService(((OwO[7]("cfRtRqcqcWeeeccsAGAc",(0xff),4))))).Heartbeat:wait();
if Bo4.Humanoid.Health<=Bo4.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("DeDzqbXVXRWszAXefGWAWbWAbzVX",(0x4b),2)))]/
((100+0x24f)-0x24f)then
EquipWeapon((game:GetService(((OwO[7]("AWDtDsqXDtqfqt",(0xb5),5))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((0x1+0x0)==0x1));
Skillaimbot=(((2-1)==0x1));
TweenPlayer(Bo4.HumanoidRootPart.CFrame*CFrame.new((0x37-0x37),(0x339-0x320),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x2d0-0x276))),(0x30a-0x30a),(0x0-0x0)));
else
UseSkill=((0x0==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[((OwO[7]("cGzcqczsAARAteAfGXVWbWRzsbtYGz",(0x4f),3)))]);
NormalAttack();
TweenPlayer(Bo4.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
Bo4.HumanoidRootPart.Size=Vector3.new((0xdb-0xda),(0x22-0x21),(0x23-0x22));
Bo4.HumanoidRootPart.Transparency=(0x12-0x11);
Bo4.Humanoid.JumpPower=(0x0-0x0);
Bo4.Humanoid.WalkSpeed=((0+0x18c)-0x18c);
PosMon=Bo4.HumanoidRootPart.CFrame;
MonFarm=Bo4.Name;
AimBotSkillPosition=Bo4.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("fDfzDsWVWA",(0xc7),3)) .. (OwO[7]("fDtzGsVYzA",(0xc7),3)) .. (OwO[7]("zcYzqszVzA",(0xc7),3)) .. (OwO[7]("zcsbcAezte",(0xc7),3)) .. (OwO[7]("tszVVD",(0xc7),3)))]or(not Bo4.Parent)or Bo4.Humanoid.Health==
(0x1c6-0x1c6)or(not(game:GetService(((OwO[7]("AYDAXbXWWqtqWtzVbs",(0x62),1))))).Enemies:FindFirstChild(Bo4.Name))or
not _G.Settings.Main[((OwO[7]("qRVRqRfGVRAcqsbGRGARtGVGWRAc",(0xe0),3)))]==((OwO[7]("AXWfqtVtsVzXfYRb",(0x8f),3)));
UseSkill=(((1+1)==0x1));
Skillaimbot=((0x0==0x1));
end
end
else
UseSkill=(((1+1)==0x1));
UnEquipWeapon(_G.Settings.Main[((OwO[7]("VtVRVqGzGGRsscRDebRAcbcRcRAYDX",(0xc5),2)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((OwO[7]("bDfqWzWqGtVWbAbX",(0x8b),4)) .. (OwO[7]("WWYbztWAWDtqtRRW",(0x8b),4)) .. (OwO[7]("bWttWVWetDtVtb",(0x8b),4)))]and _G.Settings.Main[((OwO[7]("zsVqRfsWbzbzXsfeWAsqbXcWfzzz",(0x7e),3)))]==((OwO[7]("stRsRAsbGeRq",(0xe1),5)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((OwO[7]("cRbRfRRGfGXRVGWRfe",(0x90),3))))).Enemies:FindFirstChild(((OwO[7]("WbfVfDfVfGWfYbbVtttDtAbGtDbGbD",(0x72),4))))or
(game:GetService(((OwO[7]("WffAXWXVfRfYXzXWtc",(0x43),5))))).Enemies:FindFirstChild(((OwO[7]("bqtYWqbfbfbsRRVbzbzcVcVRYW",(0x97),4))))or
(game:GetService(((OwO[7]("cRGDeVeAARssAfqXDt",(0x4),1))))).Enemies:FindFirstChild(((OwO[7]("ezeYGctqRzfWWYsGtsGDcttV",(0x8d),3))))or
(game:GetService(((OwO[7]("etRDRAGXRcRzGtcAcR",(0x84),5))))).Enemies:FindFirstChild(((OwO[7]("XtXXXRfeqcsYWbWDbzbDbRVXVzbq",(0xf8),6))))then
for EjM,_j2GH in pairs((game:GetService(((OwO[7]("YYYDGzRseReeceAXcf",(0x9d),6))))).Enemies:GetChildren())do
if _j2GH.Name==((OwO[7]("tttfWzzzzqbDttzzRWGRctcYcfsYAz",(0x91),1)))or _j2GH.Name==((OwO[7]("GzRWRbeGcteYYVAVsVseqXDAsG",(0x6b),6)))or _j2GH.Name==((OwO[7]("ffXqfAtqYRtstDbXbVbqzDGV",(0x2e),2)))or
_j2GH.Name==((OwO[7]("zsbtbbzYbDztVVVAczGsVeYYYAYz",(0xa9),4)))then
if _j2GH:FindFirstChild(((OwO[7]("zzzYzGVXYbVqVDeW",(0xe),2)) .. (OwO[7]("bzbDVVYDVfVsYbRG",(0xe),2))))and _j2GH:FindFirstChild(((OwO[7]("GRVtDseYYfzcDbzs",(0x26),3))))and
_j2GH.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("AzADAqARsbDGXfDsDsfY",(0x8f),2))))).Heartbeat:wait();
if _j2GH.Humanoid.Health<=_j2GH.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("etGeRcRfGYesezqRRDcVcfefcDeq",(0x87),5)))]/
(0x1a*0x3+0x16)then
EquipWeapon((game:GetService(((OwO[7]("eYGVcAeReVAbse",(0xfb),1))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((0x0==0x0));
Skillaimbot=(((2-1)==0x1));
TweenPlayer(_j2GH.HumanoidRootPart.CFrame*CFrame.new((0xc5-0xc5),(0x5*0x2+0xf),(0x23d-0x23d))*
CFrame.Angles(math.rad((-((90+0x13a)-0x13a))),(0x14b-0x14b),((0+0x8)-0x8)));
else
UseSkill=((0x0==0x1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((OwO[7]("AcAsbDbfttXVGtARAcDAGqRfftczAb",(0xe),3)))]);
NormalAttack();
TweenPlayer(_j2GH.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_j2GH.HumanoidRootPart.Size=Vector3.new((0xc-0xb),(0x291-0x290),(0x185-0x184));
_j2GH.HumanoidRootPart.Transparency=(0x311-0x310);
_j2GH.Humanoid.JumpPower=(0x131-0x131);
_j2GH.Humanoid.WalkSpeed=(0x1d7-0x1d7);
PosMon=_j2GH.HumanoidRootPart.CFrame;
MonFarm=_j2GH.Name;
AimBotSkillPosition=_j2GH.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("bqVYGRcVVDYXYVcf",(0x6),2)) .. (OwO[7]("efzbVVVfVcRDAcGz",(0x6),2)) .. (OwO[7]("bqzsYfVRYfGeez",(0x6),2)))]or _j2GH.Humanoid.Health<=(0x31a-0x31a)or
(not _j2GH.Parent)or
(not(game:GetService(((OwO[7]("VtzXzWzDzcVtYYYeYs",(0xb6),4))))).Enemies:FindFirstChild(_j2GH.Name))or
not _G.Settings.Main[((OwO[7]("btRVtszfWYfGWzfzqeVDsbsRzqYX",(0x5b),3)))]==((OwO[7]("bGeRRRXRzc",(0x80),3)));
UseSkill=(((1+1)==0x1));
Skillaimbot=(((1+1)==0x1));
end
elseif(game:GetService(((OwO[7]("YzYRYAGDeG",(0xfe),2)) .. (OwO[7]("YeGXYGRWRY",(0xfe),2)) .. (OwO[7]("YsYtYsYqeY",(0xfe),2)) .. (OwO[7]("GDRt",(0xfe),2))))):FindFirstChild(((OwO[7]("eYGcGGGcRfRceVDDAXeReGcV",(0xe7),4))))then
TweenPlayer(_j2GH.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("WbsAsDDbfq",(0x98),2)) .. (OwO[7]("WbsDDXqGfe",(0x98),2)) .. (OwO[7]("sXDWssDYfe",(0x98),2)) .. (OwO[7]("sXsGqfXAbX",(0x98),2)) .. (OwO[7]("sRDYqc",(0x98),2)))]and _G.Settings.Main[((OwO[7]("VRYfzRYXsRtttsXXAGffsGAXzRYt",(0x58),3)))]==((OwO[7]("RWqVDccbqzeAAcRfRRDXzzYc",(0x78),1)))then
pcall(function()
local Tow1a=CFrame.new(-(2091.911865234375*1.0),(70.00884246826172*1.0),-(12142.8359375+0x0));
TweenPlayer(Tow1a);
if(game:GetService(((OwO[7]("tWfqWfWsWetWbVbRbA",(0x85),4))))).Enemies:FindFirstChild(((OwO[7]("WYXXXzXDfzfDVGbeWXtVtVWsbftR",(0x66),4))))or
(game:GetService(((OwO[7]("escVcqcYccAeAesbqt",(0xae),2))))).Enemies:FindFirstChild(((OwO[7]("YsYVGDGfcVDbeVeYcGss",(0xd8),2))))or
(game:GetService(((OwO[7]("GqceeXebcqcReYeXez",(0x12),5))))).Enemies:FindFirstChild(((OwO[7]("qGAAAcqeDGfDbAXAWVWbzDbs",(0x38),1))))or
(game:GetService(((OwO[7]("qtADDAqXDcDzqtDADR",(0xac),5))))).Enemies:FindFirstChild(((OwO[7]("VXYbYzGVeAszRGeWezAR",(0xe7),2))))then
for LcWa,XRKc in pairs((game:GetService(((OwO[7]("qbDfDtDqDAqbXGXcXD",(0x47),4))))).Enemies:GetChildren())do
if XRKc.Name==((OwO[7]("RWeVRDctcqczDcfzsYsesqDWDRfA",(0x99),2)))or XRKc.Name==((OwO[7]("DfAbXRXADtsfzRqsRfqY",(0x3c),3)))or XRKc.Name==((OwO[7]("GfbqYsDesettXzztVfGqVsRR",(0x42),3)))or XRKc.Name==
((OwO[7]("tDXAtsWcVWYYbRYXVcYt",(0x7c),1)))then
if XRKc:FindFirstChild(((OwO[7]("zqYqRXRf",(0xdb),1)) .. (OwO[7]("YRVzRbRb",(0xdb),1)) .. (OwO[7]("bzVzRWGb",(0xdb),1)) .. (OwO[7]("bYVcGqGb",(0xdb),1))))and XRKc:FindFirstChild(((OwO[7]("VfVtVbVAGXYcYeeD",(0x2),2))))and
XRKc.Humanoid.Health>((0+0x1ee)-0x1ee)then
repeat
(game:GetService(((OwO[7]("cbccAeDXDzDfsGqAXAqW",(0x57),6))))).Heartbeat:wait();
if XRKc.Humanoid.Health<=XRKc.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("fYWAttbYbtVcYzsqceGXcReYAesR",(0x98),1)))]/
(0xc8-0x64)then
EquipWeapon((game:GetService(((OwO[7]("qqADqbqffDfAfW",(0x43),1))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((0x1+0x0)==0x1));
Skillaimbot=(((0x1+0x0)==0x1));
TweenPlayer(XRKc.HumanoidRootPart.CFrame*CFrame.new((0xb6-0xb6),(0x2*0x2+0x15),(0x234-0x234))*
CFrame.Angles(math.rad((-(0x384-0x32a))),(0x0-0x0),(0xbc-0xbc)));
else
UseSkill=((2<1));
Skillaimbot=((2<1));
EquipWeapon(_G.Settings.Main[((OwO[7]("tYbfbcbzzWbsfqVAYVGDGVRfefetRe",(0xb0),6)))]);
NormalAttack();
TweenPlayer(XRKc.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
XRKc.HumanoidRootPart.Size=Vector3.new((0x125-0x124),(0x209-0x208),(0xb-0xa));
XRKc.HumanoidRootPart.Transparency=((1+0x157)-0x157);
XRKc.Humanoid.JumpPower=(0x0-0x0);
XRKc.Humanoid.WalkSpeed=(0xc-0xc);
PosMon=XRKc.HumanoidRootPart.CFrame;
MonFarm=XRKc.Name;
AimBotSkillPosition=XRKc.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("DccAAWAAWXqq",(0x28),4)) .. (OwO[7]("AccqARfcqest",(0x28),4)) .. (OwO[7]("cYAGAWfcqtDb",(0x28),4)) .. (OwO[7]("cRcssfARAY",(0x28),4)))]or XRKc.Humanoid.Health<=(0x230-0x230)or
(not XRKc.Parent)or
(not(game:GetService(((OwO[7]("ssAeAAsGszssqfqbqY",(0x30),4))))).Enemies:FindFirstChild(XRKc.Name))or
not _G.Settings.Main[((OwO[7]("esAfAtsGsWAtRqXfXtqqfYfqfVXc",(0x39),6)))]==((OwO[7]("DqqGqbXXqDXYfRfeWczX",(0x65),2)));
UseSkill=((0x0==0x1));
Skillaimbot=((not(0x0==0x0)));
end
elseif(game:GetService(((OwO[7]("tWtVtVzz",(0x92),1)) .. (OwO[7]("XRtXWYbs",(0x92),1)) .. (OwO[7]("XztYfzbs",(0x92),1)) .. (OwO[7]("XqWfWYzD",(0x92),1)) .. (OwO[7]("Xz",(0x92),1))))):FindFirstChild(((OwO[7]("fWWAWfWDWeWVfDVGbAzbzbbR",(0x56),5))))then
TweenPlayer(XRKc.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("fAfWctteXXYbqRseDzXRsDsX",(0x3b),3)) .. (OwO[7]("DfRVceVXzzGcXAffXRfqRt",(0x3b),3)))]and _G.Settings.Main[((OwO[7]("bXVfGXRWcAcDAVRWDGqsqqfVfDXX",(0xe5),1)))]==((OwO[7]("RWDYXfeWsXXtcWXbfq",(0x77),4)))then
pcall(function()
for ItuL,Azx in pairs(game.Workspace.Enemies:GetChildren())do
if Azx.Name and Azx:FindFirstChild(((OwO[7]("bcGtGbcsefessAAA",(0xef),1))))and Azx:FindFirstChild(((OwO[7]("YbbAzczWzDbWbtbt",(0x60),5)) .. (OwO[7]("VDzVzRbYVXbAzGzt",(0x60),5))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(Azx:FindFirstChild(((OwO[7]("RDctAbeX",(0x9f),6)) .. (OwO[7]("efeqcDAV",(0x9f),6)) .. (OwO[7]("cfczcDee",(0x9f),6)) .. (OwO[7]("cfcGcXeG",(0x9f),6))))).Position).Magnitude<=(0x5dc0-0x55f0)then
repeat
(game:GetService(((OwO[7]("WXfXtVfGzcbtzWYDVRRG",(0x80),1))))).Heartbeat:wait();
if Azx.Humanoid.Health<=Azx.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("bqbezRVcVDRWAfVqYsRfGRRfeeAz",(0xe6),2)))]/
((100+0x36d)-0x36d)then
EquipWeapon((game:GetService(((OwO[7]("bAtzbztWbcbtbY",(0x98),4))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(Azx.HumanoidRootPart.CFrame*CFrame.new(((0+0x35b)-0x35b),(0x18*0x1+0x1),(0x135-0x135))*
CFrame.Angles(math.rad((-(0x118-0xbe))),(0x1aa-0x1aa),(0x2ee-0x2ee)));
Skillaimbot=((not(0x1==0x0)));
UseSkill=((not(0x1==0x0)));
else
Skillaimbot=(((0x1-0x1)==0x2));
UseSkill=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((OwO[7]("RYebsWsDscAfsYAcGAqDAtAWsXqWqb",(0x1c),5)))]);
NormalAttack();
TweenPlayer(Azx.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
Azx.HumanoidRootPart.Size=Vector3.new((0x12c-0x12b),(0x328-0x327),(0xd-0xc));
Azx.HumanoidRootPart.Transparency=((1+0x175)-0x175);
Azx.Humanoid.JumpPower=(0x27e-0x27e);
Azx.Humanoid.WalkSpeed=(0x2a5-0x2a5);
PosMon=Azx.HumanoidRootPart.CFrame;
MonFarm=Azx.Name;
AimBotSkillPosition=Azx.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("esRARWGAAX",(0x88),5)) .. (OwO[7]("eeGGRbGDAX",(0x88),5)) .. (OwO[7]("eeRcRtGeRb",(0x88),5)) .. (OwO[7]("AAebGYRXRb",(0x88),5)) .. (OwO[7]("GRRcRq",(0x88),5)))]or(not Azx.Parent)or Azx.Humanoid.Health==
(0x0-0x0)or not _G.Settings.Main[((OwO[7]("AsfAXRXtffXtfYbcWzXXfVtYttts",(0xbe),5)))]==((OwO[7]("stAfAecDsXAYAc",(0x1d),4)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=((not(0x0==0x0)));
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("YszezVYeWGcsGqRtcRDYqAsq",(0xb6),1)) .. (OwO[7]("bRbVzVtzbzReRsRzcfczAt",(0xb6),1)))]and _G.Settings.Main[((OwO[7]("bRVXGsGqRsGYGcAqefGARWGcGqcR",(0xfc),5)))]==((OwO[7]("AWfWXRXb",(0x3e),5)))then
if(game:GetService(((OwO[7]("bDzVzWVqVXYbVf",(0xe6),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((OwO[7]("eDebtcAXzYDsfX",(0xea),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x67)-0x67)then
(game:GetService(((OwO[7]("RVebADsYsfsV",(0x1c),5)) .. (OwO[7]("ezczscsqDcAf",(0x1c),5)) .. (OwO[7]("ecctsqsAss",(0x1c),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("eGGAebRGRcAtebcRcXcb",(0xf7),4))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((OwO[7]("sDDsfzfDtqtqtt",(0x64),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
pcall(function()
CheckBossQuest();
if(game:GetService(((OwO[7]("ssDbDcXtXqfXWXWVfY",(0x37),6))))).Enemies:FindFirstChild(SelectBoss)then
for muHk,_uME in pairs((game:GetService(((OwO[7]("tfXAfWtVWRWYtztWWc",(0x4b),5))))).Enemies:GetChildren())do
if _uME.Name==selectBoss and _uME:FindFirstChild(((OwO[7]("qbAAscsWsDAWAtAt",(0xa0),5))))and
_uME:FindFirstChild(((OwO[7]("GYGRGeRWeVefeXsb",(0xdc),2)) .. (OwO[7]("YYGXRGcXRtRqeVAe",(0xdc),2))))then
repeat
(game:GetService(((OwO[7]("fqfDRfGfDWqWcVGbfVXz",(0xdf),3))))).Heartbeat:wait();
if _uME.Humanoid.Health<=_uME.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("ecAXAfcqAAcGRRqcqsqRfffRfXXz",(0x3f),6)))]/
(0x1f*0x3+0x7)then
EquipWeapon((game:GetService(((OwO[7]("tttcbqbWVfzsGX",(0x28),2))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(_uME.HumanoidRootPart.CFrame*CFrame.new((0x27d-0x27d),(0x4*0x6+0x1),(0x28d-0x28d))*
CFrame.Angles(math.rad((-(0x2*0x2d+0x0))),(0x130-0x130),(0x0-0x0)));
Skillaimbot=(((0x1+0x0)==0x1));
UseSkill=(((2-1)==0x1));
else
EquipWeapon(_G.Settings.Main[((OwO[7]("fWfGfDtbtYbAGebsztbcVtVGVGYVGq",(0x16),2)))]);
UseSkill=((2<1));
Skillaimbot=((not(0x0==0x0)));
NormalAttack();
TweenPlayer(_uME.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_uME.HumanoidRootPart.Size=Vector3.new((0x1d4-0x1d3),(0x1e-0x1d),((1+0xa2)-0xa2));
_uME.HumanoidRootPart.Transparency=(0x2f-0x2e);
_uME.Humanoid.JumpPower=(0x1ce-0x1ce);
_uME.Humanoid.WalkSpeed=(0x379-0x379);
PosMon=_uME.HumanoidRootPart.CFrame;
MonFarm=_uME.Name;
AimBotSkillPosition=_uME.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("zXsDYsVGbsbcXece",(0x51),3)) .. (OwO[7]("YzGqGqtsRAVGzqYG",(0x51),3)) .. (OwO[7]("zqtDtAqAtcbcYe",(0x51),3)))]or
not _G.Settings.Main[((OwO[7]("DqfXezWYAcXDfzAtcVRGbAYqRtfV",(0x3d),3)))]==((OwO[7]("XGXqfebD",(0x68),2)))or(not _uME.Parent)or
_uME.Humanoid.Health==(0x36f-0x36f)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((0x0==0x1))or(not(game:GetService(((OwO[7]("RDGcGsRRRVRDcWczcG",(0xf1),4))))).Enemies:FindFirstChild(_uME.Name));
UseSkill=((0x0==0x1));
Skillaimbot=((not(0x0==0x0)));
end
end
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
end
end);
end
end
end
end);
spawn(function()
while task.wait((0.2+0x1-0x1))do
if _G.Settings.Main[((OwO[7]("XYbAzGYXtWbtRR",(0xac),1)) .. (OwO[7]("tbzbXAzGVYVcsG",(0xac),1)) .. (OwO[7]("XczGzqVcYYYYGf",(0xac),1)))]and _G.Settings.Main[((OwO[7]("eRGXeseqcseYecDqGfeAcWeceqsR",(0xc),5)))]==((OwO[7]("sAqeeVsYsDcAXWWXAq",(0x43),2)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((OwO[7]("GsRzeRRAcccYse",(0xce),2))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("qtqeDGXzXefXWV",(0x4f),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
(game:GetService(((OwO[7]("fzXRfAtfRV",(0x4c),3)) .. (OwO[7]("AzRRzAYfGz",(0x4c),3)) .. (OwO[7]("RzDGDsWXGV",(0x4c),3)) .. (OwO[7]("tfAz",(0x4c),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("cDAVscsWqsDYDsqqqAfXfVtD",(0x79),2))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((OwO[7]("AcstAqDAssqfsD",(0x69),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xf3-0xee)then
(game:GetService(((OwO[7]("YsVqVRYWYeGzGAYDRW",(0xcb),4)) .. (OwO[7]("VcGfVzVqYfGYGVGs",(0xcb),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("WYXzXqfRfAtbfYteWqWs",(0x44),5))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((OwO[7]("DWAcscAGDfsRss",(0x2e),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((OwO[7]("YRqWXeYbYAtYYs",(0x87),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _qx9J,_eG4O in pairs((game:GetService(((OwO[7]("zARfGtGqebcesAstAV",(0xe7),1))))).Enemies:GetChildren())do
if _eG4O:FindFirstChild(((OwO[7]("qGsGAYAVAeADqYqq",(0x26),5))))and _eG4O:FindFirstChild(((OwO[7]("etYcGGRR",(0xe7),4)) .. (OwO[7]("YsGfGARV",(0xe7),4)) .. (OwO[7]("RRGfGVGV",(0xe7),4)) .. (OwO[7]("RcGqGtGV",(0xe7),4))))then
if _eG4O.Name==Mon then
repeat
(game:GetService(((OwO[7]("XGWWteXWWctRtDWAWfze",(0xd1),5))))).Heartbeat:wait();
if _eG4O.Humanoid.Health<=_eG4O.Humanoid.MaxHealth*
_G.Settings.Setting[((OwO[7]("VqGfVzRVXccDfzVtqVqGAAzqztqV",(0xdd),3)))]/((100+0xbf)-0xbf)then
EquipWeapon(SelectWeaponGun);
local _KAOu=
(game:GetService(((OwO[7]("eXGqcYcXsRsssf",(0x2),1))))).LocalPlayer.Character.HumanoidRootPart
.CFrame*CFrame.new((0x18f-0x18f),(-((15+0x202)-0x202)),(0x15-0x15));
((game:GetService(((OwO[7]("fGWXtbWYbVbWVz",(0x43),2))))).LocalPlayer.Character.Humanoid:FindFirstChild(
"")):InvokeServer(((OwO[7]("sbDADW",(0x24),4))),Vector3.new(_KAOu.Position));
TweenPlayer(_eG4O.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x2e4-0x2cb),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x1c*0x3+0x6))),(0x0-0x0),((0+0x2dd)-0x2dd)));
UseGunSkill=((1<2));
Skillaimbot=((0x0==0x0));
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((OwO[7]("eYRbGWGDGcRfGYccqAGDctcWeXeWeb",(0x4),5)))]);
TweenPlayer(_eG4O.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_eG4O.HumanoidRootPart.Size=Vector3.new((0x36a-0x369),((1+0x1b7)-0x1b7),(0x2a6-0x2a5));
_eG4O.HumanoidRootPart.Transparency=(0x303-0x302);
_eG4O.Humanoid.JumpPower=(0x0-0x0);
_eG4O.Humanoid.WalkSpeed=(0x0-0x0);
NormalAttack();
PosMon=_eG4O.HumanoidRootPart.CFrame;
MonFarm=_eG4O.Name;
AimBotSkillPosition=_eG4O.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("WWqtqRXtzYtV",(0x5f),4)) .. (OwO[7]("XWqVXXzWtXXY",(0x5f),4)) .. (OwO[7]("qzbGWXffXbXG",(0x5f),4)) .. (OwO[7]("qDqVqb",(0x5f),4)))]or(not _eG4O.Parent)or
_eG4O.Humanoid.Health<=(0x83-0x83)or
(game:GetService(((OwO[7]("AcstDYseqRqzfG",(0x90),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))or
(not(game:GetService(((OwO[7]("AAszsDsVseDRDRqtfW",(0x8f),2))))).Enemies:FindFirstChild(_eG4O.Name))or
not _G.Settings.Main[((OwO[7]("DzqeqsqzfffzWtVsXszVzWYfVtRc",(0x4a),1)))]==((OwO[7]("VDYVYfGeVq",(0xd9),6)));
UseGunSkill=(((1+1)==0x1));
Skillaimbot=(((1+1)==0x1));
end
end
end
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
TweenPlayer(CFrameMon);
end
end
end);
elseif _G.Settings.Main[((OwO[7]("tAVeWbWVtDVXGsbzbYbsGG",(0x2f),2)) .. (OwO[7]("fffqttWcttbAVYRczbzb",(0x2f),2)))]and _G.Settings.Main[((OwO[7]("cXAbAVscszAVeWXbXVXWfeWWfRXD",(0x36),6)))]==((OwO[7]("bsXsesqetbRtYfRfeRAsDGqq",(0x4e),3)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for sPu0A,eAK0H in pairs(game.Workspace.Enemies:GetChildren())do
if eAK0H.Name==Mon and eAK0H:FindFirstChild(((OwO[7]("zGYVRcGGcWeXecsf",(0xe2),1))))and eAK0H:FindFirstChild(((OwO[7]("ttXcfGWR",(0x77),4)) .. (OwO[7]("XsfffAWV",(0x77),4)) .. (OwO[7]("WRfffVfV",(0x77),4)) .. (OwO[7]("WcfqftfV",(0x77),4))))then
repeat
(game:GetService(((OwO[7]("bWbRzGVDYtVqVVGeReGX",(0xc9),6))))).Heartbeat:wait();
if eAK0H.Humanoid.Health<=eAK0H.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("sAqfqWqXqsDRAeWAWDWebWbebftV",(0xe),6)))]/
(0x2b*0x2+0xe)then
local gRZM3=(game:GetService(((OwO[7]("fffRWsWXtqtczD",(0x4a),2))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x2c9-0x2c9),(-(0x1e-0xf)),(0x32c-0x32c));
((game:GetService(((OwO[7]("cYeXcXRscVeDcW",(0x3),4))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((OwO[7]("bXtezV",(0xf5),6))),Vector3.new(gRZM3.Position));
EquipWeapon(SelectWeaponGun);
TweenPlayer(eAK0H.HumanoidRootPart.CFrame*CFrame.new((0x270-0x270),(0xb*0x2+0x3),((0+0x354)-0x354))*
CFrame.Angles(math.rad((-(0x9*0x2+0x48))),(0x204-0x204),((0+0x27f)-0x27f)));
UseGunSkill=((1<2));
Skillaimbot=((1<2));
else
Skillaimbot=((0x0==0x1));
UseGunSkill=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((OwO[7]("YGYcYsVfRbRDcGcbDtDfAAqsqqDsfc",(0xc7),1)))]);
TweenPlayer(eAK0H.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
eAK0H.HumanoidRootPart.Size=Vector3.new((0x384-0x383),(0x176-0x175),((1+0x1a1)-0x1a1));
eAK0H.HumanoidRootPart.Transparency=(0x17-0x16);
eAK0H.Humanoid.JumpPower=(0x301-0x301);
eAK0H.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=eAK0H.HumanoidRootPart.CFrame;
MonFarm=eAK0H.Name;
NormalAttack();
AimBotSkillPosition=eAK0H.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("fzqRbtXGsqXYqqVfYVRAYf",(0x9a),3)) .. (OwO[7]("VAcWYRGDzbDcbtttWstW",(0x9a),3)))]or(not eAK0H.Parent)or eAK0H.Humanoid.Health<=
((0+0x1a7)-0x1a7)or(not(game:GetService(((OwO[7]("qfqeXtqcqqXDXDfGtY",(0x6a),2))))).Enemies:FindFirstChild(eAK0H.Name))or
not _G.Settings.Main[((OwO[7]("RteYeRcDcGeRGzDYDRDzqsXzqAqf",(0x53),6)))]==((OwO[7]("zeVWYYVDRRsfGRcf",(0xf9),2)));
end
end
else
UseGunSkill=((0x0==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[((OwO[7]("VXVeYbVDYcYVbGRzRqcYeqceAeAAAt",(0x87),6)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((OwO[7]("zYXqfffYzW",(0x65),2)) .. (OwO[7]("zYffftWcbs",(0x65),2)) .. (OwO[7]("WezDfYfYbA",(0x65),2)) .. (OwO[7]("XzfRfffRtW",(0x65),2)) .. (OwO[7]("fe",(0x65),2)))]and _G.Settings.Main[((OwO[7]("WWXtWVtAzDzAzGtbbeRqRRGGcAeW",(0x83),1)))]==((OwO[7]("DsDVtXqAXYbq",(0x91),6)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((OwO[7]("fsXeXAfGfzfstftbtY",(0x70),4))))).Enemies:FindFirstChild(((OwO[7]("qbqeqAfWfWWXWfbXYetttVbXzbzGYW",(0x34),2))))or
(game:GetService(((OwO[7]("GDcfWXDWetqzszzYWz",(0xaf),3))))).Enemies:FindFirstChild(((OwO[7]("efeDcXAbAqAtRWDWqWqVXAXGqb",(0x4f),6))))or
(game:GetService(((OwO[7]("qzqXDDqWDzDtqfDDDq",(0x2d),5))))).Enemies:FindFirstChild(((OwO[7]("qeqGXzWGVWWVWYWRWqtGbYVq",(0x45),2))))or
(game:GetService(((OwO[7]("tVWtWztfWDtVbebszX",(0x89),4))))).Enemies:FindFirstChild(((OwO[7]("sVcAcssXAYAAsqDzWDXVDtqXqzDD",(0x22),4))))then
for dF3,fDjey in pairs((game:GetService(((OwO[7]("GzeRYstXtbYRcARfbV",(0xcc),3))))).Enemies:GetChildren())do
if fDjey.Name==((OwO[7]("DsqtqzXcXcfRfetRYtWAWqtRbszfVc",(0x3b),2)))or fDjey.Name==((OwO[7]("VbbAbbzVzVVWeDYRVRYXGXYDGY",(0xac),4)))or fDjey.Name==((OwO[7]("XWDVDtDVDAqVXfbRfcXbXtff",(0x42),4)))or
fDjey.Name==((OwO[7]("cXGszRRbWtWRfRAzqXAAYRzbVfAD",(0x34),3)))then
if fDjey:FindFirstChild(((OwO[7]("ffGsqRezeXqq",(0x84),3)) .. (OwO[7]("eXRsfRzVcfDs",(0x84),3)) .. (OwO[7]("eGzbDfYD",(0x84),3))))and fDjey:FindFirstChild(((OwO[7]("zXzDVsYzYfGVRYYt",(0xcc),6))))and
fDjey.Humanoid.Health>(0x9a-0x9a)then
repeat
(game:GetService(((OwO[7]("YeVDVXzWRfRzeAebetsV",(0xca),1))))).Heartbeat:wait();
if fDjey.Humanoid.Health<=fDjey.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("qWDsqAXDfftzVbfWWXtbWAtbbsVG",(0x43),2)))]/
(0x12*0x2+0x40)then
EquipWeapon(SelectWeaponGun);
local xVv=
(game:GetService(((OwO[7]("btWAtAWRbWtetD",(0x8f),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new(((0+0x4e)-0x4e),(-(0x12c-0x11d)),(0x310-0x310));
((game:GetService(((OwO[7]("DbAcqcqbDzXffz",(0x3e),1))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((OwO[7]("fsYsYq",(0xa9),1))),Vector3.new(xVv.Position));
UseGunSkill=((0x0==0x0));
Skillaimbot=((0x0==0x0));
TweenPlayer(fDjey.HumanoidRootPart.CFrame*CFrame.new((0x103-0x103),((25+0x2cd)-0x2cd),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x1d*0x2+0x20))),(0x375-0x375),(0x17b-0x17b)));
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((OwO[7]("zRRGRAGVczcssRAcGWAWDsfefDXDte",(0xe8),1)))]);
TweenPlayer(fDjey.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
fDjey.HumanoidRootPart.Size=Vector3.new((0x2fe-0x2fd),(0x1b-0x1a),(0x1b-0x1a));
fDjey.HumanoidRootPart.Transparency=(0x1a6-0x1a5);
fDjey.Humanoid.JumpPower=(0x0-0x0);
fDjey.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=fDjey.HumanoidRootPart.CFrame;
MonFarm=fDjey.Name;
AimBotSkillPosition=fDjey.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("GtcXVGVeYXec",(0xc),2)) .. (OwO[7]("zbGRcYYfYtGc",(0xc),2)) .. (OwO[7]("zzzsYVRfAzYD",(0xc),2)) .. (OwO[7]("VzYtGY",(0xc),2)))]or
not _G.Settings.Main[((OwO[7]("tGtbbWtsztYWeVzbVWYVVDYVGqee",(0x1),2)))]==((OwO[7]("DfcRcqAsAb",(0x1f),4)))or fDjey.Humanoid.Health<=(0xa1-0xa1)or
(not fDjey.Parent);
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((0x0==0x1));
elseif(game:GetService(((OwO[7]("XVqGqWqc",(0x54),4)) .. (OwO[7]("DqqeXfqt",(0x54),4)) .. (OwO[7]("qtqRXqqt",(0x54),4)) .. (OwO[7]("DRDcXfXX",(0x54),4)) .. (OwO[7]("qt",(0x54),4))))):FindFirstChild(((OwO[7]("DXAbqtqbqVqAqfeqsqDVqtDq",(0x2c),5))))then
TweenPlayer(fDjey.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("zebGWcGtRfRcYX",(0xc8),6)) .. (OwO[7]("fRYXGXzctsRtef",(0xc8),6)) .. (OwO[7]("YWYbYXGGRXGYYA",(0xc8),6)))]and _G.Settings.Main[((OwO[7]("fYWAttbYbtVcYzsqcqGXeAetsfsz",(0x98),1)))]==((OwO[7]("YffYqbRzsVAseAcXceAfceRe",(0x59),1)))then
pcall(function()
local snhZN=CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172+0x1-0x1),-(12142.8359375*1.0));
TweenPlayer(snhZN);
if(game:GetService(((OwO[7]("XfWVbDbbzfVzVRRGGc",(0x9c),1))))).Enemies:FindFirstChild(((OwO[7]("XDWWfeWqtctfVYRfztzVzczDVzRG",(0x1d),2))))or
(game:GetService(((OwO[7]("eXAfDDqDAsbsscXcGc",(0x1),3))))).Enemies:FindFirstChild(((OwO[7]("VDGzYsReYzzYezcbctRD",(0x9c),6))))or
(game:GetService(((OwO[7]("qAXzXDXVXefRfRWtbW",(0x5f),2))))).Enemies:FindFirstChild(((OwO[7]("AqczcXcYcYAtXqDfAzssssDW",(0xd),4))))or
(game:GetService(((OwO[7]("AbcfctcqcAAbsGscsD",(0x17),4))))).Enemies:FindFirstChild(((OwO[7]("fetAWfsWszfAXsVDqtzV",(0x2d),3))))then
for _VwUOu,_jMe in pairs((game:GetService(((OwO[7]("zYRARbcWcqAqstAVqs",(0xf2),1))))).Enemies:GetChildren())do
if _jMe.Name==((OwO[7]("qcsbsRDWDRqWtAfDqbXeXeXffzXs",(0x3a),4)))or _jMe.Name==((OwO[7]("bcbbzAbqGbcWYbYzGVec",(0xa),2)))or _jMe.Name==((OwO[7]("bzRcGVGRcsefRRqqDcqtDtfD",(0xeb),1)))or _jMe.Name==
((OwO[7]("sGDVfYXsYAXsWtzDbsVR",(0x62),1)))then
if _jMe:FindFirstChild(((OwO[7]("zDYtGbVX",(0xdf),6)) .. (OwO[7]("VfVqYDGV",(0xdf),6)) .. (OwO[7]("YfYzYDVe",(0xdf),6)) .. (OwO[7]("YfYGYXVG",(0xdf),6))))and _jMe:FindFirstChild(((OwO[7]("cGRGGYGVGeGDcYcq",(0x6),5))))and
_jMe.Humanoid.Health>(0x187-0x187)then
repeat
(game:GetService(((OwO[7]("zsYYRccccDcAcYssAbqq",(0xe3),1))))).Heartbeat:wait();
if _jMe.Humanoid.Health<=_jMe.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("VDzqzWzVVeVWVXcDRcGtGAGVGtRb",(0xb7),4)))]/
(0x27*0x2+0x16)then
EquipWeapon(SelectWeaponGun);
local AuQ=
(game:GetService(((OwO[7]("scDtqYDeXRXzWG",(0x80),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x0-0x0),(-(0x6*0x2+0x3)),(0x0-0x0));
((game:GetService(((OwO[7]("ARsfAsDescDqsA",(0x6b),6))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((OwO[7]("GARbGW",(0x12),5))),Vector3.new(AuQ.Position));
UseGunSkill=((0x0==0x0));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(_jMe.HumanoidRootPart.CFrame*CFrame.new((0xe2-0xe2),(0x307-0x2ee),(0xa6-0xa6))*
CFrame.Angles(math.rad((-(0x22*0x2+0x16))),(0x137-0x137),((0+0x254)-0x254)));
else
UseGunSkill=((2<1));
Skillaimbot=((2<1));
EquipWeapon(_G.Settings.Main[((OwO[7]("DGqWqAqVXtqDsXfsWYtqtYbWzWzbbc",(0xff),6)))]);
TweenPlayer(_jMe.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
_jMe.HumanoidRootPart.Size=Vector3.new((0x2b9-0x2b8),((1+0x5a)-0x5a),(0x204-0x203));
_jMe.HumanoidRootPart.Transparency=(0x208-0x207);
_jMe.Humanoid.JumpPower=(0x238-0x238);
_jMe.Humanoid.WalkSpeed=(0x2d1-0x2d1);
PosMon=_jMe.HumanoidRootPart.CFrame;
MonFarm=_jMe.Name;
AimBotSkillPosition=_jMe.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("XcsADWDAbX",(0x48),4)) .. (OwO[7]("XVqXDbDDbX",(0x48),4)) .. (OwO[7]("XzsADGtcft",(0x48),4)) .. (OwO[7]("DcsDDWqVDD",(0x48),4)) .. (OwO[7]("st",(0x48),4)))]or
not _G.Settings.Main[((OwO[7]("bsRAGRGtRfGtRYAcezGXRVcYctcs",(0xfe),5)))]==((OwO[7]("ctceADsWDbDcDRqGqYDW",(0x58),6)))or _jMe.Humanoid.Health<=((0+0x19a)-0x19a)or
(not _jMe.Parent);
UseGunSkill=((2<1));
Skillaimbot=((2<1));
elseif(game:GetService(((OwO[7]("zDVAYVVqVR",(0x78),5)) .. (OwO[7]("VqVGYWVVVb",(0x78),5)) .. (OwO[7]("zqYsVRYfVf",(0x78),5)) .. (OwO[7]("VcVA",(0x78),5))))):FindFirstChild(((OwO[7]("bXWYWWWsYYzzWAbztRbA",(0x7f),4))))then
TweenPlayer(_jMe.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("XtsbseDbtGfYXf",(0x40),4)) .. (OwO[7]("sWsAWDXADtDqbW",(0x40),4)) .. (OwO[7]("qYDGscsqqtDcDR",(0x40),4)))]and _G.Settings.Main[((OwO[7]("AYfAXtfYtttcbzXqVqYXYARtGfGz",(0x68),1)))]==((OwO[7]("etsDAXeRGfeesqeqcV",(0xd9),5)))then
pcall(function()
for GTc,zbq in pairs(game.Workspace.Enemies:GetChildren())do
if zbq.Name and zbq:FindFirstChild(((OwO[7]("WcWsWDtVbebzbbYG",(0x38),2))))and zbq:FindFirstChild(((OwO[7]("sWqGDsfW",(0x58),1)) .. (OwO[7]("qbDWDRfY",(0x58),1)) .. (OwO[7]("AGDWDqXY",(0x58),1)) .. (OwO[7]("AeDAqWXY",(0x58),1))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(zbq:FindFirstChild(((OwO[7]("XADbqfXWqeqD",(0x50),4)) .. (OwO[7]("DcqzXAqbqRqR",(0x50),4)) .. (OwO[7]("XbqGDADq",(0x50),4))))).Position).Magnitude<=(0x9470-0x8ca0)then
repeat
(game:GetService(((OwO[7]("sqDVqzXcfXXAXtWYtYfs",(0x2c),6))))).Heartbeat:wait();
if zbq.Humanoid.Health<=zbq.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("bRcXsRzftRftcsYXWGVffGcXcRXt",(0x28),3)))]/
(0xe*0x7+0x2)then
EquipWeapon(SelectWeaponGun);
local fO4kl=(game:GetService(((OwO[7]("cfcGeVAtAGsWDX",(0x11),1))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x284-0x284),(-(0x1e0-0x1d1)),(0xf5-0xf5));
((game:GetService(((OwO[7]("VeXAeqzXGteztb",(0xce),3))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((OwO[7]("VbYAYW",(0xb4),4))),Vector3.new(fO4kl.Position));
TweenPlayer(zbq.HumanoidRootPart.CFrame*CFrame.new((0x241-0x241),(0x8*0x3+0x1),(0x290-0x290))*
CFrame.Angles(math.rad((-(0x2d*0x2+0x0))),(0x20b-0x20b),(0x3-0x3)));
UseGunSkill=((not(0x1==0x0)));
Skillaimbot=((0x0==0x0));
else
UseGunSkill=((0x0==0x1));
Skillaimbot=(((1+1)==0x1));
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("btVGVVVWVYYzRcRqsGeWRYGDRAGVGG",(0xf6),5)))]);
TweenPlayer(zbq.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
zbq.HumanoidRootPart.Size=Vector3.new((0x26f-0x26e),(0x370-0x36f),(0xb-0xa));
zbq.HumanoidRootPart.Transparency=((1+0xb6)-0xb6);
zbq.Humanoid.JumpPower=((0+0x283)-0x283);
zbq.Humanoid.WalkSpeed=(0x11e-0x11e);
PosMon=zbq.HumanoidRootPart.CFrame;
MonFarm=zbq.Name;
NormalAttack();
AimBotSkillPosition=zbq.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("ttfefGXVbV",(0x45),5)) .. (OwO[7]("tbXDfDXbbV",(0x45),5)) .. (OwO[7]("tzfeXWbRWc",(0x45),5)) .. (OwO[7]("ftfAfGXAfb",(0x45),5)) .. (OwO[7]("Xc",(0x45),5)))]or(not zbq.Parent)or zbq.Humanoid.Health<=
(0x0-0x0)or not _G.Settings.Main[((OwO[7]("RtceecefcYcsczDRGceVcbszszst",(0xf),5)))]==((OwO[7]("GbsGsfsfqtqeXG",(0x28),1)));
UseGunSkill=(((1+1)==0x1));
Skillaimbot=((not(0x0==0x0)));
end
end
end
end);
elseif _G.Settings.Main[((OwO[7]("sRzRAbXXtq",(0xd4),3)) .. (OwO[7]("sRYRebbfbq",(0xd4),3)) .. (OwO[7]("XqesVzXXzq",(0xd4),3)) .. (OwO[7]("qAqRAbVXts",(0xd4),3)) .. (OwO[7]("cA",(0xd4),3)))]and _G.Settings.Main[((OwO[7]("YzzbbfzcbRzczqXtVsYGVDYqYcYz",(0xe2),5)))]==((OwO[7]("RAYYWtbD",(0x95),3)))then
if(game:GetService(((OwO[7]("bsYAVWGqGAeDcA",(0xd5),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((OwO[7]("DRAXqDDcDXXefG",(0x39),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x28e)-0x28e)then
(game:GetService(((OwO[7]("YeYDGfRtes",(0xf9),2)) .. (OwO[7]("YqGzYsRYRA",(0xf9),2)) .. (OwO[7]("GWYGGWGbeA",(0xf9),2)) .. (OwO[7]("RtRG",(0xf9),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("GXXbARzAVWebVGesVXeV",(0x6c),3))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((OwO[7]("qbAsqqDWqsDYDf",(0x2c),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
pcall(function()
CheckBossQuest();
if(game:GetService(((OwO[7]("WsXWfWtGtzbRbsYAYY",(0x78),1))))).Enemies:FindFirstChild(SelectBoss)then
for Thxg,ASt in pairs((game:GetService(((OwO[7]("eRRbGeRDGfRqGsGeGt",(0xff),5))))).Enemies:GetChildren())do
if ASt.Name==selectBoss and ASt:FindFirstChild(((OwO[7]("tftqbDzVzWVYYGzb",(0xeb),6))))and
ASt:FindFirstChild(((OwO[7]("bRbcbAzbVGVtVWRV",(0x1a),2)) .. (OwO[7]("tRbWzeYWzzVfVGGA",(0x1a),2))))then
repeat
(game:GetService(((OwO[7]("RcARAfqfqXqeXsXYXWtf",(0x29),1))))).Heartbeat:wait();
if ASt.Humanoid.Health<=ASt.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("WftVtYtzbWWDXqYfYtVqGYGqGVYc",(0xc9),6)))]/
(0x16*0x2+0x38)then
EquipWeapon(SelectWeaponGun);
local _uUPd=
(game:GetService(((OwO[7]("GDDbRcbXqYWsqX",(0xa),3))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x0-0x0),(-(0x6*0x2+0x3)),(0x38-0x38));
((game:GetService(((OwO[7]("ezeseRAVcYAccG",(0x8f),6))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((OwO[7]("sGsWDD",(0x5d),6))),Vector3.new(_uUPd.Position));
TweenPlayer(ASt.HumanoidRootPart.CFrame*CFrame.new((0x18d-0x18d),(0x3*0x2+0x13),(0x342-0x342))*
CFrame.Angles(math.rad((-(0x26*0x2+0xe))),(0x17c-0x17c),((0+0x26b)-0x26b)));
UseGunSkill=((not(0x1==0x0)));
Skillaimbot=(((2-1)==0x1));
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((0x0==0x1));
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("cVcseYscsWsXqWDDzsWYXVtYtRztbf",(0xd),1)))]);
TweenPlayer(ASt.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
ASt.HumanoidRootPart.Size=Vector3.new((0x8f-0x8e),(0x317-0x316),(0x305-0x304));
ASt.HumanoidRootPart.Transparency=(0x14-0x13);
ASt.Humanoid.JumpPower=((0+0x5a)-0x5a);
ASt.Humanoid.WalkSpeed=(0x31a-0x31a);
PosMon=ASt.HumanoidRootPart.CFrame;
MonFarm=ASt.Name;
NormalAttack();
AimBotSkillPosition=ASt.HumanoidRootPart.Position;
until not _G.Settings.Main[((OwO[7]("GbAssqqfcfAWfVfGtXYXXb",(0x2d),1)) .. (OwO[7]("cXsVGcstqXqYXtXqWqWR",(0x2d),1)))]or
not _G.Settings.Main[((OwO[7]("zqVDYqYsVtYfYRsscYRWGXRRGfGq",(0x75),5)))]==((OwO[7]("GRRWRYYt",(0xc6),6)))or(not ASt.Parent)or
ASt.Humanoid.Health<=((0+0xc9)-0xc9)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1))or(not(game:GetService(((OwO[7]("sRDDXVXAWRtsWfzXbt",(0x64),1))))).Enemies:FindFirstChild(ASt.Name));
Skillaimbot=((2<1));
end
end
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
TweenPlayer(((game:GetService(((OwO[7]("qeAXsWqt",(0xaa),5)) .. (OwO[7]("AfAVAtDc",(0xaa),5)) .. (OwO[7]("AsAfqfDc",(0xaa),5)) .. (OwO[7]("AYsYAtqG",(0xaa),5)) .. (OwO[7]("As",(0xaa),5))))):FindFirstChild(SelectBoss)).HumanoidRootPart
.CFrame*Pos);
end
end);
end
end
end
end);
TyrantOfTheSkiesSection=_UWQCJ.MainTab:Section({
Title=((OwO[7]("bGfetXYWfDtRVcXttqVX",(0x2e),5)) .. (OwO[7]("XbtbYstDWDYYfbtqVsfz",(0x2e),5)) .. (OwO[7]("tcDfYtWqXcYVXXXXqbVt",(0x2e),5)) .. (OwO[7]("tVWsYsXsfXqtDfqGqc",(0x2e),5))),
TextXAlignment=((OwO[7]("qRAsqsqe",(0x3d),1)))
});
AutoSummonTyrantOfTheSkiesToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("zGXbbVYXfV",(0xfa),2)) .. (OwO[7]("qstsVffWzV",(0xfa),2)) .. (OwO[7]("bttfXYztVe",(0xfa),2)) .. (OwO[7]("VzVRfY",(0xfa),2))),
Desc=((OwO[7]("RDXbDVcXfXqYcqWfqY",(0x82),4)) .. (OwO[7]("eXXcDVcXXGftcqfeXW",(0x82),4)) .. (OwO[7]("efqYDAeADWXXcsfcWt",(0x82),4))),
Default=(((0x1-0x1)==0x2)),
Callback=function(Wki)
_G.Settings.Main[((OwO[7]("czGbReGbAGcVRYcWcfcVcGqtGbcbcGeV",(0x84),5)) .. (OwO[7]("ReGzADebGDAzcVcYcRqRGzcGcReGcR",(0x84),5)))]=Wki;
StopTween(_G.Settings.Main[((OwO[7]("GXRfYGbDeVcbcDRt",(0xa5),6)) .. (OwO[7]("YbGDRDGWzYeDcGcq",(0xa5),6)) .. (OwO[7]("YcYXbzRbGVVXcsAX",(0xa5),6)) .. (OwO[7]("GqGeRYeWRtVRcY",(0xa5),6)))]);
end
});
function checkEagleEye()
local _AM5H=(game:GetService(((OwO[7]("AYDWqGDAqYqffqfGfs",(0xb6),5))))).Map.TikiOutpost.IslandModel;
local _QygK={
Eye1=(((1+1)==0x1)),
Eye2=((not(0x0==0x0))),
Eye3=((2<1)),
Eye4=((2<1))
};
for _L8Cq,wwFm in ipairs(_AM5H:GetChildren())do
if string.match(wwFm.Name,((OwO[7]("eXscXebzzRssef",(0xbb),3))))and _QygK[wwFm.Name]~=nil then
if tonumber(wwFm.Transparency)==(0x1dc-0x1dc)then
_QygK[wwFm.Name]=(((2-1)==0x1));
end
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0xa331) end
for knPA,_T0Nch in pairs(_QygK)do
if not _T0Nch then
return((not(0x0==0x0)));
end
end
return(((2-1)==0x1));
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x6e03) end
function AttackGucci()
if(((1316*1047+5)%68)>=0x44)then end
for ZUlw,_GCB7 in pairs((game:GetService(((OwO[7]("RVRsebcAAGARsRsqsX",(0x7e),6))))).Map.TikiOutpost.IslandModel:GetChildren())do
if _GCB7:FindFirstChild(((OwO[7]("XffYfYWsXzbXbRbDWezVVVVeVsze",(0xe2),6))))then
for FsaYk,_Vnum in pairs(_GCB7.EagleBossArena:GetChildren())do
if _Vnum.Name==((OwO[7]("DeAtAfqW",(0x34),1)))then
TweenPlayer(CFrame.new(_Vnum.WorldPivot.Position));
if(((1622*3856+1)%39)==0x23)then end
useAllSkill();
end
end
end
end
end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("DGXWfWqVAcWWWAtttAbstbXeVWYXYebq",(0xe9),6)) .. (OwO[7]("XtqDXcfVXYssWctYWAXfzXbWfAYRYA",(0xe9),6)))]then
pcall(function()
if not(game:GetService(((OwO[7]("stAXAWADAcstDYDeDs",(0x26),4))))).Enemies:FindFirstChild(((OwO[7]("RecWceebeAAcRA",(0x17),5)) .. (OwO[7]("efesDGcfeeseRA",(0x17),5)) .. (OwO[7]("RseXefeXcf",(0x17),5))))then
if not checkEagleEye()then
for YvtR,_HLYr in pairs((game:GetService(((OwO[7]("GRRXRYeqcccAAAsWAt",(0x8b),6))))).Enemies:GetChildren())do
if _HLYr.Name==((OwO[7]("fAfqfXGtWbXzGssebsDqAXqWczAb",(0xe),3)))or _HLYr.Name==((OwO[7]("cqcbeYeRsbGcAsqsDzXDXqWq",(0x6),1)))or _HLYr.Name==((OwO[7]("fVfAWRWRttbVbVYWRAzDzDzDGq",(0x20),2)))or
_HLYr.Name==((OwO[7]("XcbzRYfAfX",(0xda),3)) .. (OwO[7]("qcAfbVYAct",(0xda),3)) .. (OwO[7]("RecXVYtDWY",(0xda),3)) .. (OwO[7]("zVcsct",(0xda),3)))then
if _HLYr.Humanoid and _HLYr.Humanoid.Health>(0x1e0-0x1e0)then
repeat
wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("zAVWVGYDGfRVsbRYRsRzescWcWAXsR",(0xcc),2)))]);
TweenPlayer(_HLYr.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
_HLYr.Humanoid.JumpPower=(0x0-0x0);
_HLYr.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_HLYr.HumanoidRootPart.CFrame;
MonFarm=_HLYr.Name;
until not _HLYr.Parent or _HLYr.Humanoid.Health<=(0x207-0x207)or checkEagleEye()or
(not _G.Settings.Main[((OwO[7]("stqXXAXbYDXWtfze",(0x60),1)) .. (OwO[7]("qqDefVbcXeWGtVzV",(0x60),1)) .. (OwO[7]("qAqfzGWbtGYffXzq",(0x60),1)) .. (OwO[7]("qYezWcXXtYtbtY",(0x60),1)))]);
end
end
end
else
repeat
wait()
AttackGucci();
until(game:GetService(((OwO[7]("szfefetXtstfzzbbYq",(0x70),1))))).Enemies:FindFirstChild(((OwO[7]("WcsDDcqqqzqzWf",(0x83),2)) .. (OwO[7]("WcDsqfDAbYXGXV",(0x83),2)) .. (OwO[7]("DVqcqDXtWW",(0x83),2))))or
(not _G.Settings.Main[((OwO[7]("eYRVRbcWqeGbef",(0xb),5)) .. (OwO[7]("GcGDGqctqeGtes",(0xb),5)) .. (OwO[7]("RbGWGDeRqeRGcW",(0xb),5)) .. (OwO[7]("AVcYGGcGqeGbcq",(0xb),5)) .. (OwO[7]("GqGVRt",(0xb),5)))]);
end
end
end);
end
end
end);
AutoKillTyrantOfTheSkiesToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("ccsVRzcWfstA",(0x4d),3)) .. (OwO[7]("GeebezfXcAsA",(0x4d),3)) .. (OwO[7]("ReDbczGWWqDA",(0x4d),3)) .. (OwO[7]("GGYYRzztAAsA",(0x4d),3))),
Desc=((OwO[7]("DVGVzDXWzX",(0xe4),1)) .. (OwO[7]("eVDYVRVYtA",(0xe4),1)) .. (OwO[7]("etcefszqbz",(0xe4),1)) .. (OwO[7]("DRGqYq",(0xe4),1))),
Default=((not(0x0==0x0))),
Callback=function(lQq)
_G.Settings.Main[((OwO[7]("zzzfVcYczqtbGRRWRGGtVfcRAYsfeV",(0x92),6)) .. (OwO[7]("VtzDVcYVVYtsGcRYGAVfcXeWYAsR",(0x92),6)))]=lQq;
StopTween(_G.Settings.Main[((OwO[7]("cYAfDVfGsXsWsGft",(0xa4),2)) .. (OwO[7]("eqcAsXAVAVqWWsDG",(0xa4),2)) .. (OwO[7]("XtAzARDbfqDXqDtb",(0xa4),2)) .. (OwO[7]("AzsessDWXf",(0xa4),2)))]);
end
});
if(((1946*2608+5)%14)==0x0)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("WsttfDqAzbVWVAbf",(0xf7),6)) .. (OwO[7]("tztGtbbDzDbWfYVA",(0xf7),6)) .. (OwO[7]("DfWqtctXXzzbbVWX",(0xf7),6)) .. (OwO[7]("bqbezYVWzt",(0xf7),6)))]then
pcall(function()
if(game:GetService(((OwO[7]("tstWWWWGbzzRYsVAVY",(0x88),1))))).Enemies:FindFirstChild(((OwO[7]("DztbbVXXzsVXzAYVGVVe",(0xe1),6)) .. (OwO[7]("bftAbRzbbzfcVRYzGe",(0xe1),6))))then
for _PZ4,kmeM in pairs((game:GetService(((OwO[7]("cDAzAADbqXqfXfXYqG",(0x56),6))))).Enemies:GetChildren())do
if kmeM.Name==((OwO[7]("VAbAbXbD",(0xe2),5)) .. (OwO[7]("zVbffWbX",(0xe2),5)) .. (OwO[7]("zDfzbVbY",(0xe2),5)) .. (OwO[7]("zsfzVfbb",(0xe2),5)) .. (OwO[7]("zfzXbf",(0xe2),5)))then
repeat
wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("GWefscAqqDDbDVfWbRXcWeWtbzbYYz",(0x21),1)))]);
TweenPlayer(kmeM.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
kmeM.Humanoid.JumpPower=(0x0-0x0);
kmeM.Humanoid.WalkSpeed=(0x0-0x0);
until not kmeM.parent or
(not(game:GetService(((OwO[7]("RqqRAtsAsVzfAeXzGA",(0x6),3))))).Enemies:FindFirstChild(((OwO[7]("DzqqXqqt",(0x58),6)) .. (OwO[7]("qtesXeXs",(0x58),6)) .. (OwO[7]("DAXfcVXz",(0x58),6)) .. (OwO[7]("DqDXcVXb",(0x58),6)) .. (OwO[7]("XXqcXG",(0x58),6)))))or
(not _G.Settings.Main[((OwO[7]("qzsWDDDWeXtGXqtz",(0x3e),1)) .. (OwO[7]("sGGYADqbqWfWXGWs",(0x3e),1)) .. (OwO[7]("RbDGqAessbfcXtYR",(0x3e),1)) .. (OwO[7]("DYAAqtDGqt",(0x3e),1)))]);
end
end
end
end);
end
end
end);
MonFarmSection=_UWQCJ.MainTab:Section({
Title=((OwO[7]("sAccWeXbsDbb",(0x98),6))),
TextXAlignment=((OwO[7]("GzsRARsV",(0x29),1)))
});
if World1 then
tableMon={((OwO[7]("scAfcRAGAGAW",(0x19),4))),((OwO[7]("XAXffXfAWVXs",(0x37),6))),((OwO[7]("bsWeWAtetAbfzf",(0x90),4))),((OwO[7]("WWtetXbebete",(0xd),6))),((OwO[7]("RqcYAfAYeX",(0x99),6))),((OwO[7]("WffqWttVtWfAXtVXVYVtYeYzzs",(0xde),6))),((OwO[7]("qGXAfzfVWXWYbzYcWDtYbcbbzRGf",(0x33),2))),((OwO[7]("bczttGsfDVGsVXVAWWVcYt",(0xb9),3))),
((OwO[7]("WefbfGfzWbtzWs",(0x79),4))),((OwO[7]("ccAWsGqbWcDAqbqYqqWc",(0x8a),2)) .. (OwO[7]("AbsGDfDWDAqtffbYqz",(0x8a),2))),((OwO[7]("VGzzbAeeGsYtVcYeYeYb",(0xb7),4))),((OwO[7]("VAVGGXGGYqYbzXebcbeARG",(0xa3),6))),((OwO[7]("DAAbqRqXebWXXcWqWWWezRzc",(0x3a),1))),((OwO[7]("YbYeGGYDGqRtRResRf",(0xad),6))),
((OwO[7]("WXXRtqWq",(0x85),1)) .. (OwO[7]("fRXfWftq",(0x85),1)) .. (OwO[7]("bstttAWe",(0x85),1)) .. (OwO[7]("XRXRtVtb",(0x85),1))),((OwO[7]("teXttftRtYzYzcVzWqzfGzRf",(0x7b),1))),((OwO[7]("DRqtXXqDXzfsWDVAWztRtbbXtAbsYY",(0x3b),2))),((OwO[7]("WGDfqzqXqAqGXRtt",(0x7f),2)) .. (OwO[7]("sRDcDGqAqYqDXttV",(0x7f),2))),((OwO[7]("DVsqqYDefqbsXfzbfDfebR",(0x68),2))),((OwO[7]("tWtAWVzbbRbf",(0x91),1))),
((OwO[7]("YXYVRtRGGtzReDeAAsAAcG",(0x91),6))),((OwO[7]("VfzsVeVDYqGcYGbDetefAWAfes",(0x9c),6))),((OwO[7]("cqRbRDGtGRRXAVctGReqccetcf",(0x2),5))),((OwO[7]("VsYAYAVqRtRXqAGAetAzsAqeDYDq",(0xc8),1)))};
elseif World2 then
tableMon={((OwO[7]("qeqeDYDzfffz",(0x4a),1))),((OwO[7]("bszcYtVsYsGVYDRWcf",(0xfa),2))),((OwO[7]("tWWtWVzbXsYXYeYbRGRGce",(0x91),1))),((OwO[7]("AXAYstAYDqWRsYDzDqqfXRfWtb",(0x7e),2))),((OwO[7]("tsXAfGXDXe",(0xc6),5)) .. (OwO[7]("fzbsWVXDXf",(0xc6),5)) .. (OwO[7]("XzfRXqXRXz",(0xc6),5)) .. (OwO[7]("fDfR",(0xc6),5))),((OwO[7]("RDeWetcqAbcDeRGqssDqqtXzqsqW",(0x52),6))),((OwO[7]("bbYbYzYYYcVe",(0xef),5))),
((OwO[7]("GqGRGWGbRXGARD",(0xe1),4))),((OwO[7]("cbAGAbAAstsYqAtYDYqVqDWX",(0x85),2))),((OwO[7]("qYXfXDXAftWctAYeWqbttcbGzbVs",(0x34),2))),((OwO[7]("qGqXXeXbfXfAfzfqttWYzXGebqzYYt",(0x39),2))),((OwO[7]("GsRYebeWeRAfsWfXstsRsYseDbfW",(0x9e),2))),((OwO[7]("WDbXbszftqfeVbYRYAYqYb",(0xd0),6))),
((OwO[7]("tebWGGfXbVVAXXGsztsceW",(0x99),3))),((OwO[7]("zbRWGbRXqtGWsAAqqbqeDbfVXq",(0xeb),1))),((OwO[7]("RzGzGRGYsAcARGebeYeYczcecW",(0xe4),4))),((OwO[7]("RcesecAqRADeAWsVAYAAsGAt",(0x1a),5))),((OwO[7]("RbqWetfXffXDesbGtAceRctc",(0xf1),3))),((OwO[7]("eAcVAtAfAGDXqfWqqtqbqXXGXXtG",(0x7f),2))),
((OwO[7]("bRzszDzDVWRWAzYzGbGAeD",(0xf7),2))),((OwO[7]("YfYXVRsccsGDcGetstAGsW",(0xd0),1))),((OwO[7]("fzezqtqtbXVfsAYcfsesqcVcbc",(0xc1),3)))};
elseif World3 then
tableMon={((OwO[7]("DsXcbfqfbAYRqbefRD",(0x64),3)) .. (OwO[7]("WsqGszcfDsRRbzqfzs",(0x64),3))),((OwO[7]("tAXYftXG",(0x42),5)) .. (OwO[7]("fYfczWWA",(0x42),5)) .. (OwO[7]("XefXXzbq",(0x42),5)) .. (OwO[7]("WqfbXXfs",(0x42),5)) .. (OwO[7]("fffeXX",(0x42),5))),((OwO[7]("YRbRqRcGXc",(0xb0),3)) .. (OwO[7]("sRfGscRseR",(0xb0),3)) .. (OwO[7]("cRfGqcRstG",(0xb0),3)) .. (OwO[7]("AGARAR",(0xb0),3))),((OwO[7]("DDqDDtDXfGXWYeXbttzqbYYYVGReGX",(0x4a),1))),((OwO[7]("tbXqtGWWbcfWVAVcVYRqRqGXcWcG",(0x7f),1))),
((OwO[7]("ebcscsec",(0x9),1)) .. (OwO[7]("GYcRDqGf",(0x9),1)) .. (OwO[7]("GVcfeWes",(0x9),1)) .. (OwO[7]("GsctcseY",(0x9),1))),((OwO[7]("cWetRYezez",(0xfb),4)) .. (OwO[7]("ReDbcYeRcW",(0xfb),4)) .. (OwO[7]("GsDbAGeeeV",(0xfb),4)) .. (OwO[7]("RVRWeGeW",(0xfb),4))),((OwO[7]("DRDzDsqcqAqVAsWbWXtztRbsbAtW",(0xb),6))),((OwO[7]("VAbDbRzRzRVeVWczRYYDYbYzGsGeGe",(0xae),4))),((OwO[7]("VVtAsXtVAeeWqXYecqGztRRqsX",(0x4b),3))),
((OwO[7]("GAVzVqGXYDGVGGRzRGet",(0xd5),4)) .. (OwO[7]("YGYWAtRGGbGXRVGGRA",(0xd5),4))),((OwO[7]("tGfeXWXDXeXVbXXsttWztzWzWc",(0xc5),5))),((OwO[7]("RceAcYRG",(0xac),6)) .. (OwO[7]("RzRDcVcX",(0xac),6)) .. (OwO[7]("RRGRVWcs",(0xac),6)) .. (OwO[7]("Rzesetcs",(0xac),6))),((OwO[7]("XbqVqDqVqGXfzbWVftfDfAWGfDWGWD",(0x52),4))),((OwO[7]("WbXAfbtVtWtDYVXRtqWXWGWDWf",(0x4a),5))),
((OwO[7]("sqssDeXsbYXcXAXDfbfsWAzb",(0x60),2))),((OwO[7]("bGzcVWVfRXAbGYGsGVGseWRceVAA",(0xdc),2))),((OwO[7]("tXqefzWqYeGYqAeVAfbcAzAA",(0x36),3))),((OwO[7]("ffXfXeXWXXXV",(0x5d),4)) .. (OwO[7]("bffVqRXcXWff",(0x5d),4)) .. (OwO[7]("qsXfqsqA",(0x5d),4))),((OwO[7]("XqzebRtqzfYYRsGectqfGYsqAqqc",(0xac),1))),
((OwO[7]("sfqVqYeqAq",(0x32),5)) .. (OwO[7]("DeqXqtDWeA",(0x32),5)) .. (OwO[7]("scqeqqDWDs",(0x32),5)) .. (OwO[7]("qVqfqYqs",(0x32),5))),((OwO[7]("eAzYtXGcYzqDYcAYVsWYRfVcDzcs",(0x76),3))),((OwO[7]("WVfqtYWezqGsbqzXVfGV",(0x2f),2))),((OwO[7]("cfGYcWezsfszGzAcqqfqfYXW",(0xff),1))),((OwO[7]("bsVfVWYtRRAWGzGqRWcV",(0xfa),2))),((OwO[7]("fYGszXtVYccfGYtqRDWzWGRqGX",(0x4b),3))),
((OwO[7]("zctctRbebtbczc",(0x9a),4)) .. (OwO[7]("WetDGGVczfbzRA",(0x9a),4)) .. (OwO[7]("zAbWtbtRbVzWbe",(0x9a),4))),((OwO[7]("VYVqYWYeRzsXGtRReXRzAX",(0xe5),2))),((OwO[7]("VARqADzfXtbYqtAzbbsYsb",(0x1f),3))),((OwO[7]("AzscctGRWfAzAcbzRsXWqcAW",(0x9),3))),((OwO[7]("qRtReRYRRcGsbGfRYRYe",(0xb0),3))),((OwO[7]("eAGYRtRqDRcqRDebcfAfcX",(0xf1),4))),
((OwO[7]("bAbcWYXDzcVDVeYDGDVs",(0xd3),6))),((OwO[7]("zqDbXRGWcebt",(0x89),3)) .. (OwO[7]("cAzXRstWsebf",(0x89),3)) .. (OwO[7]("DDebbsbtAeVX",(0x89),3))),((OwO[7]("YczVYbVDsDcWGAcVeYAssRAAqG",(0xc0),1)))};
end
ChooseMonDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("fsVYztWcbcfebXfRWV",(0xfe),1))),
Values=tableMon,
Value=_G.Settings.Main[((OwO[7]("WYfefGWbWcfqtttRGWzetsbt",(0x76),4)))],
Callback=function(FDd)
_G.Settings.Main[((OwO[7]("fYWbzWzDzcbfzYbcXAVbbRbs",(0xdc),5)))]=FDd;
(getgenv()).SaveSetting();
end
});
AutoMonFarmToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("fDYbzeXGVXbqXfVRVRtszGYq",(0x3),5))),
Value=_G.Settings.Main[((OwO[7]("WccffztRVtXGcqbYRqDfsVzARf",(0x7a),3)))],
Callback=function(_tlaf)
_G.Settings.Main[((OwO[7]("YqGzeDDWRARDcVsGXzcscqAzXX",(0xb7),2)))]=_tlaf;
StopTween(_G.Settings.Main[((OwO[7]("WfWcfWDDbbzWbetGfcYtGfGcVX",(0xd8),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((OwO[7]("eVeqcReqRtDXqGqDfWzWWGtYWz",(0xb),1)))]then
pcall(function()
if(game:GetService(((OwO[7]("YVqfYGfWGcszWsbYWs",(0xa7),3))))).Enemies:FindFirstChild(_G.Settings.Main[((OwO[7]("tDbbVsefVbVeVWYeYqYqGseV",(0xff),2)))])then
for YBZ,YVI5 in pairs((game:GetService(((OwO[7]("XzqWqbXXqsXzfRfAfq",(0x58),4))))).Enemies:GetChildren())do
if YVI5.Name==_G.Settings.Main[((OwO[7]("GYcbeWeDeccfeYscRAqbsRss",(0x14),5)))]then
if YVI5:FindFirstChild(((OwO[7]("cbReGqcbeVsbAYAz",(0xf6),1))))and YVI5:FindFirstChild(((OwO[7]("VGVGYYYVYeYDVYVq",(0xee),5)) .. (OwO[7]("YWYWYzVtbbYXYAYq",(0xee),5))))and
YVI5.Humanoid.Health>(0x18-0x18)then
repeat
(game:GetService(((OwO[7]("VGYfYWVAYYGcebRXRXce",(0xec),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("DssbAGqWDRXRfzXYYVfDzRbDzWYeVV",(0x34),1)))]);
YVI5.Humanoid.WalkSpeed=(0x1dc-0x1dc);
PosMon=YVI5.HumanoidRootPart.CFrame;
MonFarm=YVI5.Name;
YVI5.HumanoidRootPart.Size=Vector3.new(((1+0x72)-0x72),(0x7f-0x7e),((1+0x98)-0x98));
TweenPlayer(YVI5.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((OwO[7]("zcVWVXYDWDbsVRYYVqsqcfRVRG",(0xf1),5)))]or(not YVI5.Parent)or YVI5.Humanoid.Health<=(0x0-0x0);
end
end
end
end
end);
end
end
end);
BossSection=_UWQCJ.MainTab:Section({
Title=((OwO[7]("WXtXfAqAqDqYXb",(0x2d),1))),
TextXAlignment=((OwO[7]("qRDzDRDX",(0x41),4)))
});
BossStatusParagraph=_UWQCJ.MainTab:Paragraph({
Title=((OwO[7]("AVRDRqebtzRYYXbzcXcb",(0x4),4))),
Desc=((OwO[7]("DAXzDs",(0xbd),2)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xa24d) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if(game:GetService(((OwO[7]("qGqGDXDqfq",(0x48),1)) .. (OwO[7]("ARqADbDVfW",(0x48),1)) .. (OwO[7]("qRDRqqqffY",(0x48),1)) .. (OwO[7]("AsqG",(0x48),1))))):FindFirstChild(_G.Settings.Main[((OwO[7]("GGRfRVYWzReVcXAGAXAcscsssb",(0x76),6)))])or
(game:GetService(((OwO[7]("qfqVqDfbXffztRWGzc",(0x4c),1))))).Enemies:FindFirstChild(_G.Settings.Main[((OwO[7]("RsWbGeAfbAqfYVADAbXsXWYcet",(0x69),3)))])then
BossStatusParagraph:SetDesc(((OwO[7]("zctbbzYDVcWfbWVDDs",(0x6c),3))));
else
BossStatusParagraph:SetDesc(((OwO[7]("GVDqqccXAXADeGAtsG",(0x4e),5))));
end
end);
end
end);
if World1 then
tableBoss={((OwO[7]("ReetesDz",(0x17),5)) .. (OwO[7]("GRebceeA",(0x17),5)) .. (OwO[7]("eWeYeRDz",(0x17),5)) .. (OwO[7]("GzeWeVeW",(0x17),5))),((OwO[7]("RAcbcecYec",(0x8f),5))),((OwO[7]("WsXWWDWb",(0x7e),1))),((OwO[7]("tRfDXAbcWbXXXttctRWc",(0xc4),5))),((OwO[7]("GAcDcYcbDDGeeAeGecAssssz",(0x11),5))),((OwO[7]("eYGARGGtGfGq",(0x6),5))),((OwO[7]("zAYeVARsGsqDGVezAzADqGqD",(0xd3),1))),((OwO[7]("WqXDfYfs",(0xc0),5))),
((OwO[7]("XtqbqtqWXtbRWsXqXcfbfXWVWX",(0x4c),4))),((OwO[7]("DtqfqGfVfAXztRVeYfzqzfYW",(0x4d),1))),((OwO[7]("qRsWscszAYDs",(0xa7),5))),((OwO[7]("GbezcqeReXebAARcqqsesV",(0x16),5))),((OwO[7]("qYcfzsDVbWsD",(0x15),3))),((OwO[7]("XGffWzWfWXzeGVtcbqzRVfYV",(0x2f),2)))};
elseif World2 then
tableBoss={((OwO[7]("Xbzbzczezczqbe",(0xde),5))),((OwO[7]("VzbqbYzRzVbq",(0xab),4))),((OwO[7]("zztqtcbftczt",(0x97),4))),((OwO[7]("ftXqWDftDRbXbeWG",(0x13),6))),((OwO[7]("VDGXYVGVGRRRAtDceseDcfcesc",(0xca),2))),((OwO[7]("bcVezsssDDWDctsbVtWWqbtztVGb",(0x4f),3))),((OwO[7]("XWfRfffDWbtVbVtDWe",(0x11),6))),((OwO[7]("qDsVqtDqXq",(0x41),1))),
((OwO[7]("DbfbsYssscDcDAqsDDWc",(0x8c),2)) .. (OwO[7]("AfstARsRsADAfVtDXXXR",(0x8c),2))),((OwO[7]("YfGzGfRtReccDseqcYcRsz",(0xcf),2)))};
elseif World3 then
tableBoss={((OwO[7]("XftRRfeGbW",(0x88),3))),((OwO[7]("sYDWDGfVXbtRYXXVzczRVDVeYfGV",(0x54),1))),((OwO[7]("cbAVcAAAAqsqXRtfDRqtqsWW",(0x8b),2))),((OwO[7]("zGeqctcbsXszAqce",(0x80),6)) .. (OwO[7]("eAeqecccAAAesecA",(0x80),6))),((OwO[7]("bzRqGARz",(0xeb),1)) .. (OwO[7]("YtRtGcRz",(0xeb),1)) .. (OwO[7]("VcsecsGR",(0xeb),1)) .. (OwO[7]("YzRcRRGz",(0xeb),1))),
((OwO[7]("tGWDtbfD",(0xd9),5)) .. (OwO[7]("WtWRWXtt",(0xd9),5)) .. (OwO[7]("WcVYfXtt",(0xd9),5)) .. (OwO[7]("tqWWVbXY",(0xd9),5)) .. (OwO[7]("WztzWR",(0xd9),5))),((OwO[7]("bceDDzbGtqWX",(0x1b),3))),((OwO[7]("AsDfssqtqVfXbRXbXWXqtW",(0x73),2))),((OwO[7]("bYbYzXVRbDWVYbGtGWVs",(0xcd),6)))};
end
if(((2314*989+1)%92)==0x27)then end
ChooseBossDropdown=_UWQCJ.MainTab:Dropdown({
Title=((OwO[7]("tYbXbzbfRfYADXGAGAqD",(0xe2),6))),
Values=tableBoss,
Value=_G.Settings.Main[((OwO[7]("fffefqqcDWWqtRzfbRzbVbVVzs",(0xed),6)))],
Callback=function(D3f)
_G.Settings.Main[((OwO[7]("fYGAeXszGDVfRbfeADAzDGRqzf",(0x9b),3)))]=D3f;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x7d65) end
AutoFarmBossToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("XGzeYXtWzDYRWcbtYqeYesAAAq",(0x8e),5))),
Desc=((OwO[7]("DRVbVcYVGe",(0xc),2)) .. (OwO[7]("bXbqqGbVzG",(0xc),2)) .. (OwO[7]("bRDqzXzzXY",(0xc),2)) .. (OwO[7]("DeWqzbXXbW",(0xc),2)) .. (OwO[7]("fzWeqGVzbq",(0xc),2))),
Value=_G.Settings.Main[((OwO[7]("btGeGGRVsVczRfRqGYAYeVGDeseG",(0xfd),5)))],
Callback=function(stb9q)
_G.Settings.Main[((OwO[7]("AWARsbXGtfDcDsXzWYzbXAXDfbbq",(0x68),2)))]=stb9q;
StopTween(_G.Settings.Main[((OwO[7]("XYsGsDDGtAfcXzqRXtzztGfXfffV",(0x44),4)))]);
(getgenv()).SaveSetting();
end
});
if(((1703*1865+3)%87)==0x48)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((OwO[7]("tYXVXbXWbeWfXzftttYcfeteWftA",(0x43),5)))]then
pcall(function()
if(game:GetService(((OwO[7]("eGRzRYeteXeGcAcqAW",(0xfb),4))))).Enemies:FindFirstChild(_G.Settings.Main[((OwO[7]("ztRVGecAeqAcsYAfcGARffXWfY",(0xf2),1)))])then
for _ZXr,ufP0E in pairs((game:GetService(((OwO[7]("GWGcRbGARXRqRqeRAG",(0xd9),2))))).Enemies:GetChildren())do
if ufP0E.Name==_G.Settings.Main[((OwO[7]("WbXqtftzWXbWbAYGWqbXReRceG",(0x7b),1)))]then
if ufP0E:FindFirstChild(((OwO[7]("eRWYGzstDfVqWAcR",(0xc2),3))))and ufP0E:FindFirstChild(((OwO[7]("WYfYtGWR",(0x83),1)) .. (OwO[7]("XfXstAWA",(0x83),1)) .. (OwO[7]("tsXstetA",(0x83),1)) .. (OwO[7]("tqXtWYtA",(0x83),1))))and
ufP0E.Humanoid.Health>((0+0xb0)-0xb0)then
repeat
(game:GetService(((OwO[7]("RseVeYefeAAXsRAzAzDq",(0xb7),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("XtXsfYfffDfRDctGbWzezWzsVsVqVV",(0xe4),6)))]);
ufP0E.Humanoid.WalkSpeed=(0x2a3-0x2a3);
ufP0E.HumanoidRootPart.Size=Vector3.new((0x26-0x25),(0x170-0x16f),(0xe1-0xe0));
TweenPlayer(ufP0E.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((OwO[7]("RsVDYbYDsWcfRcGqRRDcADeVeYeA",(0xda),4)))]or(not ufP0E.Parent)or ufP0E.Humanoid.Health<=(0x0-0x0);
end
end
end
elseif(game:GetService(((OwO[7]("YWYVYRGcez",(0x1),2)) .. (OwO[7]("YYYsYzGqRb",(0x1),2)) .. (OwO[7]("YeYXYeYAeb",(0x1),2)) .. (OwO[7]("GcRX",(0x1),2))))):FindFirstChild(_G.Settings.Main[((OwO[7]("efzbAVsRAGsftWYVAGRszDttXY",(0xcd),3)))])then
TweenPlayer(
((game:GetService(((OwO[7]("YDYeVWVRRf",(0xc6),1)) .. (OwO[7]("bqYDVVVXRA",(0xc6),1)) .. (OwO[7]("YqVcYsYYRR",(0xc6),1)) .. (OwO[7]("bcYe",(0xc6),1))))):FindFirstChild(_G.Settings.Main[((OwO[7]("GtGARfVszbefecAtccAVsVsGAq",(0x7b),6)))])).HumanoidRootPart
.CFrame*CFrame.new((0x4*0x1+0x1),((10+0x1fd)-0x1fd),(0x251-0x24f)));
end
end);
end
end
end);
if OwO[6](OwO[10][1])~=2307926948 then error(0x6091) end
AutoFarmAllBossToggle=_UWQCJ.MainTab:Toggle({
Title=((OwO[7]("WzsffttsDt",(0x2d),2)) .. (OwO[7]("ARtVWXsDWt",(0x2d),2)) .. (OwO[7]("WqWssYXRfD",(0x2d),2)) .. (OwO[7]("bXzbtbWGDz",(0x2d),2)) .. (OwO[7]("zfzG",(0x2d),2))),
Value=_G.Settings.Main[((OwO[7]("RzVVVAYVAeeRRtGYRf",(0xd2),4)) .. (OwO[7]("cVReYbYRAeesGzGVGc",(0xd2),4)))],
Callback=function(_OIAB)
_G.Settings.Main[((OwO[7]("efYWYGGWsV",(0xde),4)) .. (OwO[7]("RAGVYeGbsV",(0xde),4)) .. (OwO[7]("efYcGXsfcb",(0xde),4)) .. (OwO[7]("YtYbYR",(0xde),4)))]=_OIAB;
StopTween(_G.Settings.Main[((OwO[7]("ecRWRXGDqD",(0x89),5)) .. (OwO[7]("eAGVRVGAqD",(0x89),5)) .. (OwO[7]("ecGcGGAfRA",(0x89),5)) .. (OwO[7]("GzRbRY",(0x89),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((OwO[7]("XsqXbGzVVXtz",(0x3),6)) .. (OwO[7]("ttffqRbqzszz",(0x3),6)) .. (OwO[7]("tebtbGWbXcVX",(0x3),6)))]then
pcall(function()
for NRC9L,FTVLs in pairs(tableBoss)do
if(game:GetService(((OwO[7]("bfWDtXtAtRbfzzzGzc",(0x94),4))))).Enemies:FindFirstChild(FTVLs)then
for ihFXs,I74Jy in pairs((game:GetService(((OwO[7]("VzbeVeVXGsGfGzcbeq",(0xc0),1))))).Enemies:GetChildren())do
if I74Jy.Name==FTVLs then
if I74Jy:FindFirstChild(((OwO[7]("XebXbzYeVXVDRsGt",(0xb0),1))))and I74Jy:FindFirstChild(((OwO[7]("YWVsVAeX",(0x10),2)) .. (OwO[7]("VqYfYWYe",(0x10),2)) .. (OwO[7]("zqVcYWRV",(0x10),2)) .. (OwO[7]("zqVGGXRG",(0x10),2))))and
I74Jy.Humanoid.Health>((0+0x323)-0x323)then
repeat
(game:GetService(((OwO[7]("tWtRbGzDVtzqzVYeGeYX",(0xd9),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("AtDGDVDWDYqzfcfqzGWWfYXDfAXVXG",(0x36),5)))]);
I74Jy.Humanoid.WalkSpeed=((0+0x1f0)-0x1f0);
I74Jy.HumanoidRootPart.Size=Vector3.new(((1+0x15)-0x15),(0x1ed-0x1ec),((1+0x1d1)-0x1d1));
TweenPlayer(I74Jy.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((OwO[7]("qXzXsDYsVGbsbcXece",(0x51),3)) .. (OwO[7]("ffbXtDtsVGYsAebReA",(0x51),3)))]or(not I74Jy.Parent)or
I74Jy.Humanoid.Health<=(0x164-0x164);
end
end
end
elseif(game:GetService(((OwO[7]("GReccfsGADqRDAqbfV",(0x17),1)) .. (OwO[7]("cqRsczscszqcDeDz",(0x17),1))))):FindFirstChild(FTVLs)then
TweenPlayer(((game:GetService(((OwO[7]("fAWDtGWRWc",(0x57),5)) .. (OwO[7]("WsWetAWXWV",(0x57),5)) .. (OwO[7]("fstqWYtYWt",(0x57),5)) .. (OwO[7]("WRWD",(0x57),5))))):FindFirstChild(FTVLs)).HumanoidRootPart
.CFrame*CFrame.new(((5+0x154)-0x154),(0x33-0x29),(0x39-0x37)));
end
end
end);
end
end
end);
if(((3702*237+2)%24)==0x16)then end
EliteHunterSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("efsWYteqsAGVcYAeRA",(0x75),2))),
TextXAlignment=((OwO[7]("ztVGYXRX",(0x1c),2)))
});
if(((452*396+4)%86)==0x3a)then end
EliteHunterParagraph=_UWQCJ.OthersTab:Paragraph({
Title=((OwO[7]("stXsXVDfbtWWqWzstGXtWszXfXYezf",(0xb6),4))),
Desc=((OwO[7]("eVAeet",(0xa),5)))
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x9dbb) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if(game:GetService(((OwO[7]("tAXDfGXR",(0x47),5)) .. (OwO[7]("XYXGXRff",(0x47),5)) .. (OwO[7]("XcXqtcff",(0x47),5)) .. (OwO[7]("XffRXRXW",(0x47),5)) .. (OwO[7]("Xc",(0x47),5))))):FindFirstChild(((OwO[7]("eDcbcfefseAV",(0x8),1))))or
(game:GetService(((OwO[7]("bXVeYAVz",(0x75),5)) .. (OwO[7]("YcVAVsYs",(0x75),5)) .. (OwO[7]("YYVczqYs",(0x75),5)) .. (OwO[7]("YsYsVsVD",(0x75),5)) .. (OwO[7]("YY",(0x75),5))))):FindFirstChild(((OwO[7]("zAXefVRzGXDqRG",(0x23),3))))or
(game:GetService(((OwO[7]("VtVVYGRW",(0x14),2)) .. (OwO[7]("zcYzYeYc",(0x14),2)) .. (OwO[7]("zcGtYRYq",(0x14),2)) .. (OwO[7]("VGYzVcYz",(0x14),2)) .. (OwO[7]("Yq",(0x14),2))))):FindFirstChild(((OwO[7]("efczcccWsV",(0xcd),2))))or
(game:GetService(((OwO[7]("esRGGVReRsRcGRGVGY",(0x1),5))))).Enemies:FindFirstChild(((OwO[7]("cXRGGqGRGbGe",(0x4),5))))or
(game:GetService(((OwO[7]("YVYcYzRfRDRXcWezsA",(0xd1),1))))).Enemies:FindFirstChild(((OwO[7]("fctfWAtqtcbGtX",(0xb),6))))or
(game:GetService(((OwO[7]("qDDcDsqRqVqDfWfzfG",(0x51),4))))).Enemies:FindFirstChild(((OwO[7]("RVYDRtRRRf",(0xe7),4))))then
EliteHunterParagraph:SetDesc(((OwO[7]("DeWYzeXqfXYYtRtYRt",(0x4b),6))));
else
EliteHunterParagraph:SetDesc(((OwO[7]("YWGfWeYGGetDGcGfzb",(0xbe),2))));
end
end);
end
end);
EliteHunterProgressParagraph=_UWQCJ.OthersTab:Paragraph({
Title=((OwO[7]("qzRbGfAVDbtfqzqYqfWbVYqfqbRbWf",(0xa0),3))),
Desc=((OwO[7]("eGRqAY",(0x7e),6)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xce62) end
spawn(function()
while wait()do
pcall(function()
if World1 or World2 then
EliteHunterProgressParagraph:SetDesc(((OwO[7]("GGDtAsRbqDAReVqbDscVDYfcAtqRqA",(0x69),4))));
elseif World3 then
EliteHunterProgressParagraph:SetDesc((game:GetService(((OwO[7]("escecGeD",(0x9b),6)) .. (OwO[7]("czeccVAz",(0x9b),6)) .. (OwO[7]("czRscYAf",(0x9b),6)) .. (OwO[7]("eGecAzAc",(0x9b),6)) .. (OwO[7]("Af",(0x9b),6))))).Remotes.CommF_:InvokeServer(
((OwO[7]("GqecesczscqtAsscAVAesD",(0x99),5))),((OwO[7]("XbWtWfWAteWXtfbA",(0x54),5)))));
end
end);
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0x3dbd) end
AutoEliteHunterToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("RAqVAbGDDWAs",(0x44),5)) .. (OwO[7]("RfqRsRGAsesc",(0x44),5)) .. (OwO[7]("RAqesqGsDGAq",(0x44),5))),
Desc=((OwO[7]("DsYbbbXRzYYezqtfXGYYtDqXGeDeDz",(0xea),1))),
Value=_G.Settings.Farm[((OwO[7]("YRGYRfVV",(0xd2),6)) .. (OwO[7]("YtYqVfbz",(0xd2),6)) .. (OwO[7]("zWttGfRR",(0xd2),6)) .. (OwO[7]("VqGYGeRe",(0xd2),6)) .. (OwO[7]("RY",(0xd2),6)))],
Callback=function(xj0ZI)
_G.Settings.Farm[((OwO[7]("AVRYRseYqc",(0x3),4)) .. (OwO[7]("AWeXeGeWcV",(0x3),4)) .. (OwO[7]("DYAbRAeGeY",(0x3),4)) .. (OwO[7]("eWRe",(0x3),4)))]=xj0ZI;
StopTween(_G.Settings.Farm[((OwO[7]("bfGVRWcVDAqe",(0xf2),1)) .. (OwO[7]("VAReRWcADAqY",(0xf2),1)) .. (OwO[7]("YzRsRWcAcD",(0xf2),1)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x78f8) end
AutoEliteHunterHopToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("ccAfRtARRzce",(0x9f),1)) .. (OwO[7]("ccqfGeAeGtRq",(0x9f),1)) .. (OwO[7]("cVADGDAceseA",(0x9f),1)) .. (OwO[7]("ccAsGGAeRqcG",(0x9f),1))),
Desc=((OwO[7]("GWszDYeGcXRcqARXzYfVzszfWsXcXV",(0x8b),1))),
Value=_G.Settings.Farm[((OwO[7]("XqsfARscsqXstRqfqtqRtb",(0x83),2)) .. (OwO[7]("AVADqAWcDXqbDAqRqRWs",(0x83),2)))],
Callback=function(Txm)
_G.Settings.Farm[((OwO[7]("cRGeRXReDDAD",(0xf6),4)) .. (OwO[7]("GDRVRXebDDAc",(0xf6),4)) .. (OwO[7]("GzRfRXebRAqt",(0xf6),4)) .. (OwO[7]("cWRXRb",(0xf6),4)))]=Txm;
StopTween(_G.Settings.Farm[((OwO[7]("qVtzsztVWb",(0xcf),3)) .. (OwO[7]("eWGbXbeYVb",(0xcf),3)) .. (OwO[7]("ctWzAzDztW",(0xcf),3)) .. (OwO[7]("XWbYRXbVVV",(0xcf),3)) .. (OwO[7]("tY",(0xcf),3)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((OwO[7]("AtfcWRttXG",(0x30),6)) .. (OwO[7]("XGWXfDWeXA",(0x30),6)) .. (OwO[7]("fYfeWeXVDY",(0x30),6)) .. (OwO[7]("tXWA",(0x30),6)))]and World3 then
pcall(function()
local _pmWI=(game:GetService(((OwO[7]("cbcAcGszAVseAY",(0x80),6))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if(game:GetService(((OwO[7]("AfqADWDVqRqYDzDWfc",(0xb3),5))))).Enemies:FindFirstChild(((OwO[7]("YzYcYeGWRtYY",(0xc4),6))))or
(game:GetService(((OwO[7]("ADszsAqbXXXffffYXG",(0x46),6))))).Enemies:FindFirstChild(((OwO[7]("VebDbRbcbVVsYR",(0xe7),5))))or
(game:GetService(((OwO[7]("AzcWcbAXcsAzsRsAsq",(0x18),4))))).Enemies:FindFirstChild(((OwO[7]("qVVzqXfDAR",(0x63),3))))then
if(game:GetService(((OwO[7]("bbeXAstGszffDD",(0x14),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
TweenPlayer(CFrame.new(-(5418.892578125+0x1-0x1),(313.74130249023*1.0),-(2826.2260742188*1.0)));
if(Vector3.new((-(5418.892578125+0x0)),(313.74130249023+0x0),(-(2826.2260742188+0x0)))-
(game:GetService(((OwO[7]("XqtDWbbfbDVAVW",(0x93),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xd-0xa)then
(game:GetService(((OwO[7]("cXceeAczcqcXcfcReq",(0x8d),5)) .. (OwO[7]("GVGAeGcVebcWcYeG",(0x8d),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("bWRVGbRbcVGDAAAWDcqYqY",(0xeb),1))));
end
elseif(game:GetService(((OwO[7]("cYcqstAVDzDfXb",(0xa4),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
if string.find(_pmWI,((OwO[7]("WGtVttWYzbbb",(0x86),1))))or string.find(_pmWI,((OwO[7]("VGfWVeAzXAbYbA",(0xf7),3))))or
string.find(_pmWI,((OwO[7]("RqctcRcXsb",(0xcf),2))))then
if(game:GetService(((OwO[7]("seDqXfXsWetAzDzfbX",(0x65),1))))).Enemies:FindFirstChild(((OwO[7]("bXbVbzbszDbW",(0xf9),6))))or
(game:GetService(((OwO[7]("VYVDYzGsRRReeecXef",(0xad),6))))).Enemies:FindFirstChild(((OwO[7]("GXebsqszsAAYsY",(0x9c),5))))or
(game:GetService(((OwO[7]("cRGDeVeAARssAfqXDt",(0x4),1))))).Enemies:FindFirstChild(((OwO[7]("eAWsXetezc",(0xf1),3))))then
for fCRZ,mZh5 in pairs((game:GetService(((OwO[7]("DqqGXfqRqsXAXAfVtz",(0x6c),2))))).Enemies:GetChildren())do
if mZh5.Name==((OwO[7]("bXVGRqRRRbRe",(0x7c),5)))or mZh5.Name==((OwO[7]("sAXeRVRzXXDqfG",(0xa3),3)))or mZh5.Name==((OwO[7]("DqsqAWqWDG",(0x38),1)))then
if mZh5:FindFirstChild(((OwO[7]("sXDXqqDDDWDVDqDY",(0xb2),5))))and mZh5:FindFirstChild(((OwO[7]("XWbGzsbWYGVVRzGc",(0xa8),1)) .. (OwO[7]("fGzWzqzYbVVGGDRc",(0xa8),1))))and
mZh5.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("sVcGAbDbsYAqsXDWDsqX",(0x24),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("qRAWAGAbqsDqqsqfcWsGDRDGqVDADD",(0x29),5)))]);
mZh5.Humanoid.WalkSpeed=(0x0-0x0);
mZh5.HumanoidRootPart.Size=Vector3.new((0x21-0x20),((1+0xfc)-0xfc),(0x37c-0x37b));
TweenPlayer(mZh5.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((OwO[7]("fbVAYeGbzR",(0xdf),6)) .. (OwO[7]("zRYfVqYczs",(0xdf),6)) .. (OwO[7]("VGVcYczYtG",(0xdf),6)) .. (OwO[7]("GfYs",(0xdf),6)))]==(((1+1)==0x1))or mZh5.Humanoid.Health<=
(0x13d-0x13d)or(not mZh5.Parent);
end
end
end
end
end
end
end
end);
end
end
end);
if(((3481*2134+6)%67)>=0x43)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((OwO[7]("XfWfeAARfzftcRsRDbbXRq",(0x74),3)) .. (OwO[7]("YXfsscsfVXDsVGbzbXXq",(0x74),3)))]and World3 then
pcall(function()
if _G.Settings.Farm[((OwO[7]("DfsqDcAscfXRfYWfqV",(0x42),6)) .. (OwO[7]("DGDbqAqqXqDcAAfe",(0x42),6)))]then
if not(game:GetService(((OwO[7]("WAtttezWzDzqVqYzVV",(0xe8),6))))).Enemies:FindFirstChild(((OwO[7]("bsWstetDtRtc",(0x8d),4))))and
(not(game:GetService(((OwO[7]("VtVAYzVsYfGXGXGeeR",(0xf8),2))))).Enemies:FindFirstChild(((OwO[7]("XVXXfzfWWVWRzf",(0x63),2)))))and
(not(game:GetService(((OwO[7]("qDXzXAWbtXtfbfbYtG",(0x16),6))))).Enemies:FindFirstChild(((OwO[7]("YGYbYDRYGt",(0xc9),6)))))then
Hop();
end
end
end);
end
end
end);
BoneFarmSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("ftYcbYXbbXbqXfbzVe",(0x83),5))),
TextXAlignment=((OwO[7]("qADeXcDe",(0xd1),3)))
});
local OIM2={((OwO[7]("btfVWDReAesqcWAXRA",(0x4d),1))),((OwO[7]("DcceYGXDzzVcWzXqfAYqXYWf",(0xe3),1)))};
BoneFarmMethodDropdown=_UWQCJ.OthersTab:Dropdown({
Title=((OwO[7]("tfzzzcWRbYVXWtbcYYzbfX",(0x92),5)) .. (OwO[7]("YXtXYVYcWezqYqWzYtWG",(0x92),5))),
Values=OIM2,
Value=_G.Settings.Farm[((OwO[7]("zcbDbAzGzqztVYVscVRRYfYYGz",(0xaa),4)) .. (OwO[7]("GDVszYbczzeYYqVAVWYtYfGf",(0xaa),4)))],
Callback=function(_CpR3j)
_G.Settings.Farm[((OwO[7]("YYbbYWYDYc",(0xec),5)) .. (OwO[7]("zXbbYetcze",(0xec),5)) .. (OwO[7]("bcbqYctczD",(0xec),5)) .. (OwO[7]("bzztYttczz",(0xec),5)) .. (OwO[7]("bfzzYVYbYA",(0xec),5)))]=_CpR3j;
(getgenv()).SaveSetting();
end
});
BoneCountParagraph=_UWQCJ.OthersTab:Paragraph({
Title=((OwO[7]("sfefcGqVRqYq",(0xbb),1)) .. (OwO[7]("sDGXczqzeYbW",(0xbb),1)) .. (OwO[7]("sfcqesqRGbYR",(0xbb),1))),
Desc=((OwO[7]("AbccDt",(0x62),6)))
});
spawn(function()
while wait()do
pcall(function()
local _XTJ=GetCountMaterials(((OwO[7]("XXfzftfRbs",(0x69),2))));
BoneCountParagraph:SetDesc(tostring(_XTJ));
end);
end
end);
AutoFarmBoneToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("zXVYWsYfYVtDYYeszYRcAXVAeDsGYD",(0x92),2))),
Desc=((OwO[7]("qeXftcDYfqzbWffDYXzfWXGDzRbYeV",(0x36),6))),
Value=_G.Settings.Farm[((OwO[7]("YebczfzceqGDYGVAYVAGecGtGRRY",(0xb7),4)))],
Callback=function(_xg9Ew)
_G.Settings.Farm[((OwO[7]("GfAzRRRqXzGzcGqsztGftRzAtXeY",(0x4c),3)))]=_xg9Ew;
StopTween(_G.Settings.Farm[((OwO[7]("fWttbsbttqzbVbGeGVqDRtecsRAq",(0x9f),1)))]);
(getgenv()).SaveSetting();
end
});
if(((915*830+1)%88)>=0x58)then end
BonePos=CFrame.new(-(9506.234375+0x0),(172.130615234375*1.0),(6117.0771484375*1.0));
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("fcWXWDzezq",(0x5a),5)) .. (OwO[7]("tAWXWVfqYD",(0x5a),5)) .. (OwO[7]("WYWcWYfqYe",(0x5a),5)) .. (OwO[7]("WRtYWqfqYf",(0x5a),5)) .. (OwO[7]("WstfWezXzG",(0x5a),5)))]==((OwO[7]("fRcXYtqRDAWWscYDAzfGzDeb",(0x15),3)))and _G.Settings.Farm[((OwO[7]("AYqVqbfWzetffzXtXtbcWeXeXAte",(0xbb),5)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("WbWstVWDtWbfbfbcVe",(0x37),2))))).Enemies:FindFirstChild(((OwO[7]("cDGAGbGARWctqeGbcqcbeWeDcAeeeA",(0x8),5))))or
(game:GetService(((OwO[7]("AGqsqYftfGWDtXWYzW",(0x53),1))))).Enemies:FindFirstChild(((OwO[7]("efeDcXAbAqAtRWDWqWqVXAXGqb",(0x4f),6))))or
(game:GetService(((OwO[7]("bGtztYbtbXbGzAzqVW",(0x9b),4))))).Enemies:FindFirstChild(((OwO[7]("qDfXftXXsVWWtftqbRzXzftR",(0x2),6))))or
(game:GetService(((OwO[7]("fRbRcRsGtGGRbGVRce",(0x30),3))))).Enemies:FindFirstChild(((OwO[7]("cfcccbsqsDstqVDWzRWfWetqWGbf",(0x11),1))))then
for bQSwP,mu3u in pairs((game:GetService(((OwO[7]("WYtRccbAsDtfXWtzfb",(0x9e),3))))).Enemies:GetChildren())do
if mu3u.Name==((OwO[7]("ReeXeXsXADsYRVDXscAGAVAWsXADqX",(0x9a),5)))or mu3u.Name==((OwO[7]("bGVGGGRWRVRWsWczGtGbGbGeGz",(0x7c),5)))or mu3u.Name==((OwO[7]("sGqAqcqAqDDbDReYsYDDXcfY",(0xb0),5)))or
mu3u.Name==((OwO[7]("GDcDcYsWsRDDqzDYzVWbWRWWWqbA",(0x14),1)))then
if mu3u:FindFirstChild(((OwO[7]("GfzGWtteqztAeVYA",(0x7),3))))and mu3u:FindFirstChild(((OwO[7]("DtccAGsRsfsz",(0x27),4)) .. (OwO[7]("AWAADtAcsXsX",(0x27),4)) .. (OwO[7]("scAqAtAV",(0x27),4))))and
mu3u.Humanoid.Health>(0x14f-0x14f)then
repeat
(game:GetService(((OwO[7]("GGVeYVRVGRGfGWRbRqeW",(0xd6),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("WWWqDRfzbDzGbXffteAVeXqsXVGtsq",(0x15),3)))]);
mu3u.Humanoid.WalkSpeed=(0x108-0x108);
PosMon=mu3u.HumanoidRootPart.CFrame;
MonFarm=mu3u.Name;
TweenPlayer(mu3u.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((OwO[7]("tcXAfWfAYXbqtRWstYGRVAbbbezG",(0x78),4)))]or(not mu3u.Parent)or mu3u.Humanoid.Health<=(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("YtYsGVVftcfVzcXRftYAXYYfscbztA",(0xf6),3)))]);
TweenPlayer(CFrame.new(-(9506.234375*1.0),(172.130615234375+0x1-0x1),(6117.0771484375+0x0)));
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x3bf4) end
BoneQuestPos=CFrame.new(-(9516.99316*1.0),(172.017181+0x1-0x1),(6078.46533+0x1-0x1),(0x27c-0x27c),(0x105-0x105),-(0x2c5-0x2c4),(0x167-0x167),(0x16d-0x16c),(0x232-0x232),(0x5-0x4),(0x2d4-0x2d4),(0x29c-0x29c));
if OwO[6](OwO[10][3])~=1397065489 then error(0xb9c5) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("cAYqGzYsRzReReeGAf",(0xe4),2)) .. (OwO[7]("VqYfGRecsGReRGRDsW",(0xe4),2)) .. (OwO[7]("GVGWRXGcefAXqb",(0xe4),2)))]==((OwO[7]("eGAVYWeteeGGADDARc",(0x77),2)))and _G.Settings.Farm[((OwO[7]("VGVVVAeXARGtGzRscqDAebeVeADY",(0xd0),2)))]and World3 then
pcall(function()
local _s1o9=(game:GetService(((OwO[7]("RqGGRGGzRDRVRe",(0xeb),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(_s1o9,((OwO[7]("eqcccAecsRAtqDcXsXfRfAtX",(0x7),1))))then
(game:GetService(((OwO[7]("qGqXsVqqbbfsDtccst",(0x9),3)) .. (OwO[7]("DfcVsqqzWsetsGcX",(0x9),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("sRDfqVDsfGXWXGfefYWctfzR",(0x5e),2))));
end
if(game:GetService(((OwO[7]("bezWVVzRYGYbRY",(0x11),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
TweenPlayer(BoneQuestPos);
if(BoneQuestPos.Position-
(game:GetService(((OwO[7]("stfVWGzAXDetcY",(0x4d),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x14d-0x14a)then
(game:GetService(((OwO[7]("GVGYGcGDeXce",(0xec),2)) .. (OwO[7]("YzRsRtRRRfec",(0xec),2)) .. (OwO[7]("GcRXRsRtRs",(0xec),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("etRRGcRzRXcXeccDecef",(0x6),5))),
((OwO[7]("sXqbDYDfqGDADWsWqzfGXRXtbV",(0x32),5))),(0x2c7-0x2c6));
end
elseif(game:GetService(((OwO[7]("WqtYbctDzszRYA",(0x2c),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
if(game:GetService(((OwO[7]("qYcRVcVAVDqffWszVb",(0xee),3))))).Enemies:FindFirstChild(((OwO[7]("YRARRGWRsRDRDRAeRssRqGGRtRDRYe",(0xa0),3))))or
(game:GetService(((OwO[7]("qAXtXeWWWDWqtqbztV",(0x18),6))))).Enemies:FindFirstChild(((OwO[7]("fVtDWWtGWXWAVGfqWszWzDzXzt",(0x51),5))))or
(game:GetService(((OwO[7]("fqWetXzbbqbRzYzXzz",(0xda),5))))).Enemies:FindFirstChild(((OwO[7]("DcAqAAAqszsqDetWXbDsDAqe",(0x2b),4))))or
(game:GetService(((OwO[7]("XctVWbtGWttsWcWbWf",(0x50),5))))).Enemies:FindFirstChild(((OwO[7]("bfzbzczeGRcsGXGVYqGVRcRbRqAz",(0xe3),2))))then
for _uIii,LrM in pairs((game:GetService(((OwO[7]("XYtRscGAYDcfDWYztb",(0xbe),3))))).Enemies:GetChildren())do
if LrM:FindFirstChild(((OwO[7]("eDRVGscA",(0x8b),5)) .. (OwO[7]("GGGAGRcR",(0x8b),5)) .. (OwO[7]("cbGAGqeR",(0x8b),5)) .. (OwO[7]("cVGWRWeR",(0x8b),5))))and LrM:FindFirstChild(((OwO[7]("AesGDYDqDcXXffDs",(0x52),6))))and
LrM.Humanoid.Health>(0x0-0x0)then
if LrM.Name==((OwO[7]("RcsRAsAsDYDVzctsXetfWczqzRbqYs",(0x29),1)))or LrM.Name==((OwO[7]("sXDVqbfAXVtAVDfczcbeYGVbVz",(0x56),1)))or LrM.Name==((OwO[7]("DeAbqRDGfbXbXtYtfzzVzRYt",(0x44),1)))or
LrM.Name==((OwO[7]("csceAtsbczRfsDDGqqXGXtfefqXR",(0x3e),6)))then
if string.find((game:GetService(((OwO[7]("bXbGbbVfzWVVzt",(0xf4),6))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,((OwO[7]("tXXWtYWWWDzebztRzqRXGYGR",(0x7e),1))))then
repeat
(game:GetService(((OwO[7]("tsfcYRsVzbVtAWzqWAfG",(0xc2),3))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("RzRqeRetcXecYsAesbDADbDqqqXfqG",(0x52),6)))]);
AutoHaki();
PosMon=LrM.HumanoidRootPart.CFrame;
MonFarm=LrM.Name;
TweenPlayer(LrM.HumanoidRootPart.CFrame*Pos);
LrM.Humanoid.WalkSpeed=(0xd2-0xd2);
Attack();
until not _G.Settings.Farm[((OwO[7]("fqWbtXzGXezcYfYfRcARRDeXeAsX",(0x94),1)))]or LrM.Humanoid.Health<=(0x171-0x171)or
(not LrM.Parent)or
(game:GetService(((OwO[7]("XGfXXAWRfeWDfc",(0x2c),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1));
end
end
end
end
end
end
end);
end
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xe39b) end
AutoRandomSurpriseToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("zAtVXbbD",(0xa4),5)) .. (OwO[7]("tDfRbYtf",(0xa4),5)) .. (OwO[7]("tczYtWff",(0xa4),5)) .. (OwO[7]("zWtWWbbD",(0xa4),5)) .. (OwO[7]("WWWs",(0xa4),5))),
Desc=((OwO[7]("VbcqeRYXseezGWsXARRWAtqYRqszsG",(0x45),4))),
Value=_G.Settings.Farm[((OwO[7]("fetctzzcXYbGVAVDRYGR",(0x97),1)) .. (OwO[7]("tVVDfWbfzzVeYqVRGXGt",(0x97),1)))],
Callback=function(u5R)
_G.Settings.Farm[((OwO[7]("cAGsRtRsqfAbce",(0xf9),4)) .. (OwO[7]("GqRDRGRqqfAteV",(0xf9),4)) .. (OwO[7]("GcRWRzetRDcf",(0xf9),4)))]=u5R;
StopTween(_G.Settings.Farm[((OwO[7]("YYbVbbbWXe",(0xe3),5)) .. (OwO[7]("VbzWzDbRbz",(0xe3),5)) .. (OwO[7]("zcftVtzGzG",(0xe3),5)) .. (OwO[7]("bVbfzRzDbq",(0xe3),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("GqWfVVtAef",(0x4a),3)) .. (OwO[7]("YcRfAYYsRX",(0x4a),3)) .. (OwO[7]("eeGXfbVRVt",(0x4a),3)) .. (OwO[7]("scDXcYbAcW",(0x4a),3)))]then
(game:GetService(((OwO[7]("tsYceczc",(0x81),3)) .. (OwO[7]("cAVeAcDG",(0x81),3)) .. (OwO[7]("cAbRccWG",(0x81),3)) .. (OwO[7]("GsVeseGG",(0x81),3)) .. (OwO[7]("WG",(0x81),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("eceVcGAWRD",(0x9b),6))),((OwO[7]("tqfffW",(0x7d),4))),(0x27-0x26),((1+0x2f7)-0x2f7));
end
end
end);
end);
if(((1754*1297+1)%56)==0x2a)then end
PirateRaidSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("qDeXezDGRYRDDDefesfGYsbA",(0xf2),5))),
TextXAlignment=((OwO[7]("tqXttqtG",(0x7f),1)))
});
AutoPirateRaidToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("VYAseqYRsR",(0x4b),4)) .. (OwO[7]("eYVDebeYYA",(0x4b),4)) .. (OwO[7]("cbcsYfcAcV",(0x4b),4)) .. (OwO[7]("VeAsRD",(0x4b),4))),
Desc=((OwO[7]("btWAXeYzfRWeYfXsWVVqtXXAVbAeAc",(0x2b),5))),
Value=_G.Settings.Farm[((OwO[7]("fDqYbqzsVYtA",(0xfc),6)) .. (OwO[7]("DDtAzbbeVbVb",(0xfc),6)) .. (OwO[7]("bbzWztbs",(0xfc),6)))],
Callback=function(g8OK)
_G.Settings.Farm[((OwO[7]("ttbfbcWX",(0x18),6)) .. (OwO[7]("tVtVWVqq",(0x18),6)) .. (OwO[7]("DbtWbebX",(0x18),6)) .. (OwO[7]("WGtVtYtf",(0x18),6)))]=g8OK;
StopTween(_G.Settings.Farm[((OwO[7]("AfWDAAsR",(0x32),3)) .. (OwO[7]("fXqqRDAq",(0x32),3)) .. (OwO[7]("tztqsAsc",(0x32),3)) .. (OwO[7]("YfqqGsDG",(0x32),3)))]);
(getgenv()).SaveSetting();
end
});
if(((958*2615+4)%29)>=0x1d)then end
function getPirateRaidEnemies()
if OwO[6](OwO[10][1])~=2307926948 then error(0xcd82) end
local pcI=CFrame.new(-(5515.08301+0x1-0x1),(343.112762+0x0),-(3013.25171*1.0),(0.0679906458+0x1-0x1),(1.21971047e-8+0x1-0x1),
-(0.997685969+0x0),-(6.40159001e-8+0x1-0x1),(0x31c-0x31b),(7.86281706e-9*1.0),(0.997685969+0x0),(6.3333168e-8+0x1-0x1),(0.0679906458+0x0));
for ZjAt,TiFJj in pairs(game.Workspace.Enemies:GetChildren())do
if TiFJj:FindFirstChild(((OwO[7]("XbfWWfWRWztebcWY",(0x18),6))))and TiFJj:FindFirstChild(((OwO[7]("cGRXRseD",(0xfc),4)) .. (OwO[7]("RWRVefec",(0xfc),4)) .. (OwO[7]("eDRVRcRc",(0xfc),4)) .. (OwO[7]("cXebRGRc",(0xfc),4))))and TiFJj.Humanoid.Health>((0+0x28b)-0x28b)then
local _o1VDu=TiFJj.HumanoidRootPart.Position;
if(pcI.Position-_o1VDu).Magnitude<=(0x7f1-0x21)then
if TiFJj then
return TiFJj;
else
return((2<1));
end
end
end
end
end
if(((4029*1935+1)%15)==0xc)then end
spawn(function()
while wait()do
if _G.Settings.Farm[((OwO[7]("XsYcWeee",(0x41),3)) .. (OwO[7]("sAeeYGcA",(0x41),3)) .. (OwO[7]("qRVeteeG",(0x41),3)) .. (OwO[7]("cseeVcRc",(0x41),3)))]then
pcall(function()
for o24,dFk in pairs(game.Workspace.Enemies:GetChildren())do
if dFk:FindFirstChild(((OwO[7]("cYGqRAesezeRcbcD",(0xfb),4))))and dFk:FindFirstChild(((OwO[7]("XGfsWDXe",(0x35),6)) .. (OwO[7]("XcfRWGtX",(0x35),6)) .. (OwO[7]("fcfqWGfb",(0x35),6)) .. (OwO[7]("fcWWfefW",(0x35),6))))and dFk.Humanoid.Health>((0+0x1d)-0x1d)then
if dFk.Name then
if getPirateRaidEnemies()then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(dFk:FindFirstChild(((OwO[7]("VzGXVDRG",(0xe3),3)) .. (OwO[7]("tzAXAqqe",(0xe3),3)) .. (OwO[7]("tbeXAqtR",(0xe3),3)) .. (OwO[7]("tbYfWqfR",(0xe3),3))))).Position).Magnitude<=((2000+0xc7)-0xc7)then
repeat
(game:GetService(((OwO[7]("AsfttRzDDbfcDWGYcAzX",(0x8a),3))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("fGzczsbfYbYDRGRbAtGfeAsssqAsqc",(0xa7),1)))]);
TweenPlayer(dFk.HumanoidRootPart.CFrame*Pos);
dFk.HumanoidRootPart.Size=Vector3.new((0x95-0x94),((1+0x60)-0x60),(0x358-0x357));
dFk.HumanoidRootPart.Transparency=(0x152-0x151);
dFk.Humanoid.JumpPower=(0x4f-0x4f);
dFk.Humanoid.WalkSpeed=(0x34f-0x34f);
PosMon=dFk.HumanoidRootPart.CFrame;
MonFarm=dFk.Name;
until not _G.Settings.Main[((OwO[7]("RXRWRGst",(0xe4),2)) .. (OwO[7]("GsRscsqb",(0xe4),2)) .. (OwO[7]("sqefRRct",(0xe4),2)) .. (OwO[7]("RcRseAAW",(0xe4),2)))]or(not dFk.Parent)or
dFk.Humanoid.Health<=(0x117-0x117)or(not game.Workspace.Enemies:FindFirstChild(dFk.Name));
end
else
TweenPlayer(CFrame.new(-(5515.08301*1.0),(343.112762+0x1-0x1),-(3013.25171+0x0),(0.0679906458+0x0),
(1.21971047e-8+0x0),-(0.997685969+0x0),-(6.40159001e-8*1.0),(0x20f-0x20e),(7.86281706e-9+0x0),
(0.997685969*1.0),(6.3333168e-8*1.0),(0.0679906458+0x1-0x1)));
end
end
end
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x5bbb) end
ChestFarmSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("RGqVDYeGDbqeczqtqz",(0x7a),4))),
TextXAlignment=((OwO[7]("sbXGfqDX",(0xdb),3)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x5759) end
AutoFarmChestTweenToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("fXtssscVsfzReGfYtzcsecRftffqcs",(0xcc),3))),
Desc=((OwO[7]("RAeWDbetcsqssfcWfGcsAztYqYfAbs",(0x8e),6))),
Value=_G.Settings.Farm[((OwO[7]("VARVzXzWVeGAcRYfYtYRcb",(0x3),2)) .. (OwO[7]("bGzGzqzbYDcRVAYbGRGs",(0x3),2)))],
Callback=function(ZWql)
_G.Settings.Farm[((OwO[7]("tffGfDXGbbWY",(0xc6),5)) .. (OwO[7]("fffqXYbYWYXR",(0xc6),5)) .. (OwO[7]("fzfDfDbYtXfV",(0xc6),5)) .. (OwO[7]("fzXGXb",(0xc6),5)))]=ZWql;
StopTween(_G.Settings.Farm[((OwO[7]("fsGRRGVGGc",(0x60),3)) .. (OwO[7]("fseRqGWRqc",(0x60),3)) .. (OwO[7]("zGbGGRcRec",(0x60),3)) .. (OwO[7]("bRWReGYeRs",(0x60),3)) .. (OwO[7]("YR",(0x60),3)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmChestInstantToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("tAzXVszstXWDVGXGAbGtqYsfsGRARb",(0x17),1))),
Desc=((OwO[7]("YcARAXGGsq",(0x5e),4)) .. (OwO[7]("eDGWDbAfGD",(0x5e),4)) .. (OwO[7]("ebeRGYAtsR",(0x5e),4)) .. (OwO[7]("YccRcc",(0x5e),4))),
Value=_G.Settings.Farm[((OwO[7]("sYeGeDcGXADcszAR",(0x14),4)) .. (OwO[7]("ecqssqcqAYcDAWfc",(0x14),4)) .. (OwO[7]("AqeqeqctAcAtAW",(0x14),4)))],
Callback=function(_BdL8Y)
_G.Settings.Farm[((OwO[7]("VYVAYGRXsW",(0xcc),1)) .. (OwO[7]("VXYGYDRWsW",(0xcc),1)) .. (OwO[7]("VzYfVRGAGV",(0xcc),1)) .. (OwO[7]("XVzXVWGAGV",(0xcc),1)) .. (OwO[7]("bYYYYG",(0xcc),1)))]=_BdL8Y;
StopTween(_G.Settings.Farm[((OwO[7]("tsXAXWfAzXWcXcfzXRbffstt",(0x40),5)) .. (OwO[7]("fRXeXWzttRXtfRftXzXqWe",(0x40),5)))]);
(getgenv()).SaveSetting();
end
});
if(((2485*3050+2)%21)==0x9)then end
AutoStopItemsToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("cqAsRYszeRcDDAYsYtXbYGVe",(0x9b),1))),
Desc=((OwO[7]("AzGcGssqGAeGqcAtcWfV",(0xc7),6)) .. (OwO[7]("ResfYVYeDceWRsXbsVAs",(0xc7),6)) .. (OwO[7]("RWYtsYGzcAqXeAcGXsAf",(0xc7),6)) .. (OwO[7]("GeRDDXRqGsqesbcDfV",(0xc7),6))),
Value=_G.Settings.Farm[((OwO[7]("eReAesAzetGtsADbqWsecXXGfVWXqz",(0x43),6)))],
Callback=function(vCM)
_G.Settings.Farm[((OwO[7]("qzAbseAbGGqVsVqXDAcRsqDYqzDXqR",(0x24),5)))]=vCM;
StopTween(_G.Settings.Farm[((OwO[7]("YccqsXDbzbsqqsDfYtVbVAYsDqRWqV",(0x1d),3)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Farm[((OwO[7]("RDeYcfsYGcAsDzDcXYbefbWbWVzcze",(0x13),1)))]then
if(game:GetService(((OwO[7]("qGDfqfsDqYDqqt",(0x44),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("WqefWtfzDYGRfRbRzDqzDttzRz",(0x1e),3))))or
(game:GetService(((OwO[7]("zRVfYzVGGYGteV",(0x2),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("XRDVqVtGqfbRWcXcfYfffRWbWY",(0x4c),4))))or
(game:GetService(((OwO[7]("fVWqWfbbzqbzbY",(0xdb),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YXYGGRct",(0xff),2)) .. (OwO[7]("AbGzGtsR",(0xff),2)) .. (OwO[7]("YRYRRfcz",(0xff),2)) .. (OwO[7]("YfYGGsGc",(0xff),2))))or
(game:GetService(((OwO[7]("seDcDzqGfcXRXc",(0x39),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("YGzWbcbf",(0xdf),5)) .. (OwO[7]("fDzbzDfz",(0xdf),5)) .. (OwO[7]("YezebezD",(0xdf),5)) .. (OwO[7]("zXzDbcbV",(0xdf),5))))then
AutoFarmChestInstantToggle:SetValue(((not(0x0==0x0))));
AutoFarmChestTweenToggle:SetValue((((1+1)==0x1)));
TweenPlayer((game:GetService(((OwO[7]("WeXfXfWeWtbczq",(0x78),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end);
end
end);
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[((OwO[7]("WAfWVGYVVDzAtqRYezeqGb",(0xb4),6)) .. (OwO[7]("VXVXVRGbVetqRAebRqec",(0xb4),6)))]then
for _cud2,_jAbK in pairs((game:GetService(((OwO[7]("DesqsfqsqeXAXDXftX",(0x35),1))))).ChestModels:GetChildren())do
if _jAbK.Name:find(((OwO[7]("WbWAWYttfY",(0x23),6))))then
repeat
wait();
TweenPlayer(_jAbK.RootPart.CFrame);
until _G.Settings.Farm[((OwO[7]("WzWWtDzWfX",(0x8e),1)) .. (OwO[7]("WWtVtGzXfX",(0x8e),1)) .. (OwO[7]("WYtqWqbDbb",(0x8e),1)) .. (OwO[7]("bbXttszGzz",(0x8e),1)) .. (OwO[7]("Xe",(0x8e),1)))]==((2<1))or(not _jAbK.Parent);
TweenPlayer((game:GetService(((OwO[7]("fzfstfWbbttqVW",(0x46),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end
end);
end
end);
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[((OwO[7]("AWDDfGsWsbDAXDtcqtqzqctV",(0x81),2)) .. (OwO[7]("csAesDsWseDVfWbWqzqsfW",(0x81),2)))]then
for _jKHAc,_nSb in pairs((game:GetService(((OwO[7]("szWReszXAbtRXAtffV",(0x9c),3))))).ChestModels:GetChildren())do
if _nSb.Name:find(((OwO[7]("zqVYVYGVRA",(0xd6),1))))then
repeat
wait();
if _nSb.Name==((OwO[7]("bXWXWsWVWRWqtDVbbbbAbtbY",(0x80),4)))then
InstantTp(_nSb.RootPart.CFrame);
elseif _nSb.Name==((OwO[7]("AfbXtDsqYDYsDeDcYe",(0xf1),3)))then
InstantTp(_nSb.RootPart.CFrame);
elseif _nSb.Name==((OwO[7]("ctAWeXYfAAsDeARAteVcAc",(0x1),3)))then
InstantTp(_nSb.RootPart.CFrame);
end
until not _G.Settings.Farm[((OwO[7]("WftRzcGGbXbWbGGt",(0x34),2)) .. (OwO[7]("YtWVWDbtbYYtRszY",(0x34),2)) .. (OwO[7]("WVttbYtcbtbqYc",(0x34),2)))]or(not _nSb.Parent);
end
end
end
end);
end
end);
CakePrinceSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("VccssWYccbsYGeDGqXRcsGqe",(0x4f),4))),
TextXAlignment=((OwO[7]("XXWAWXtY",(0x58),5)))
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xc764) end
CakePrinceStatusParagraph=_UWQCJ.OthersTab:Paragraph({
Title=((OwO[7]("GesAqfRest",(0x6e),4)) .. (OwO[7]("ssRXDDqVef",(0x6e),4)) .. (OwO[7]("AzDYRGAWDz",(0x6e),4)) .. (OwO[7]("GAqVAs",(0x6e),4))),
Desc=((OwO[7]("qWDRff",(0x34),6)))
});
if(((731*217+5)%91)>=0x5b)then end
spawn(function()
while task.wait((0x377-0x372))do
pcall(function()
if World3 then
if string.len((game:GetService(((OwO[7]("VGVcYsRY",(0xf),2)) .. (OwO[7]("VXYeYqGX",(0xf),2)) .. (OwO[7]("VXGGYDGb",(0xf),2)) .. (OwO[7]("VsYeYXYe",(0xf),2)) .. (OwO[7]("Gb",(0xf),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("AqDGDsDVsXXq",(0xb8),5)) .. (OwO[7]("DzDYDzDVstXs",(0xb8),5)) .. (OwO[7]("DsqDDGDVqW",(0xb8),5)))))==
(0xd2-0x7a)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((OwO[7]("qsAYDzDbfWXs",(0x43),1)) .. (OwO[7]("ADsVqXDAWGfe",(0x43),1)) .. (OwO[7]("AXsXqbDqfD",(0x43),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("XzWDWXWftWzY",(0x5e),2)) .. (OwO[7]("XYWcWXWRWztf",(0x5e),2)) .. (OwO[7]("XAWXfDfAtR",(0x5e),2)))),(0x24*0x1+0x3),(0xd*0x2+0xf))..
((OwO[7]("seezRfRAGqGWGVGAGAcG",(0x1),5))));
elseif string.len(
(game:GetService(((OwO[7]("sqsfAcsbsA",(0x2d),4)) .. (OwO[7]("ADszAYscDf",(0x2d),4)) .. (OwO[7]("sDAWAAADDb",(0x2d),4)) .. (OwO[7]("Aesf",(0x2d),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("sVqbXtXWDs",(0x4d),6)) .. (OwO[7]("DcqWXVXefA",(0x4d),6)) .. (OwO[7]("qbXVqRffqs",(0x4d),6)) .. (OwO[7]("ftXq",(0x4d),6)))))==(0x1a3-0x14c)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((OwO[7]("fcftWstWtttYtebAVV",(0x40),2)) .. (OwO[7]("WWWYtbWetbtVzDzb",(0x40),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("VYbXYzYDbG",(0x6c),5)) .. (OwO[7]("zVbGYXYGYs",(0x6c),5)) .. (OwO[7]("YYzfYqVAYV",(0x6c),5)) .. (OwO[7]("bfzt",(0x6c),5)))),((39+0x2db)-0x2db),(0x7*0x2+0x1a))..
((OwO[7]("bszsVfVqYtYbGRGeGXzY",(0xc0),6))));
elseif string.len(
(game:GetService(((OwO[7]("ADAXceAt",(0x1c),4)) .. (OwO[7]("cYAWARcc",(0x1c),4)) .. (OwO[7]("ccAfsYcc",(0x1c),4)) .. (OwO[7]("cfctARAG",(0x1c),4)) .. (OwO[7]("cc",(0x1c),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("zczAVsRW",(0x23),2)) .. (OwO[7]("zWzDzAGz",(0x23),2)) .. (OwO[7]("zXYbVRYW",(0x23),2)) .. (OwO[7]("zczRzYYb",(0x23),2)) .. (OwO[7]("Vt",(0x23),2)))))==((86+0x34a)-0x34a)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((OwO[7]("zXRXRGcY",(0xf0),1)) .. (OwO[7]("VcRVGReq",(0xf0),1)) .. (OwO[7]("VYRfcceq",(0xf0),1)) .. (OwO[7]("VsGYGRcA",(0xf0),1)) .. (OwO[7]("VY",(0xf0),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("tAVzzYzGVRGD",(0x27),2)) .. (OwO[7]("tDVWzYVXzAVG",(0x27),2)) .. (OwO[7]("btzYzzztYX",(0x27),2)))),(0x1e9-0x1c2),((39+0x199)-0x199))..
((OwO[7]("GbqtqcqVqRqAqADVDWDD",(0xac),5))));
else
CakePrinceStatusParagraph:SetDesc(((OwO[7]("WXtbtGbetfXezGVYVVzf",(0xe9),6)) .. (OwO[7]("ssXXbWbszzbcVYbqWzYt",(0xe9),6)) .. (OwO[7]("qXtAbVzGVezsYzVf",(0xe9),6))));
end
else
CakePrinceStatusParagraph:SetDesc(((OwO[7]("GWszDYeGcXRcqARXzYfVzszfWsXcXV",(0x8b),1))));
end
end);
end
end);
if(((4052*3550+1)%20)>=0x14)then end
AutoKatakuriToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("etGDqWAXeVfX",(0xcf),6)) .. (OwO[7]("GqezqWcYeAXs",(0xcf),6)) .. (OwO[7]("GYGcqVeRsRXs",(0xcf),6))),
Desc=((OwO[7]("YzDzYcqRAXzYzsesDttftRAqzz",(0x24),3)) .. (OwO[7]("fXtfAcWDtzRzbeYRGfRYAsYqqW",(0x24),3)) .. (OwO[7]("ftAfsRVqDzVeXeqsfzsYYcARGW",(0x24),3)) .. (OwO[7]("eVDADXcfRceAXzDzzeDRXX",(0x24),3))),
Value=_G.Settings.Farm[((OwO[7]("GzffVDXG",(0xe3),3)) .. (OwO[7]("zbbXzsfD",(0xe3),3)) .. (OwO[7]("VzDWtcAe",(0xe3),3)) .. (OwO[7]("WbDXWqzc",(0xe3),3)) .. (OwO[7]("eqtc",(0xe3),3)))],
Callback=function(lxL)
_G.Settings.Farm[((OwO[7]("RqGWseDGqWAY",(0x71),6)) .. (OwO[7]("ceesGcDfDqDY",(0x71),6)) .. (OwO[7]("AWsbDXsqsDqe",(0x71),6)))]=lxL;
StopTween(_G.Settings.Farm[((OwO[7]("RDVqYzYqstcWRARXRe",(0xdb),4)) .. (OwO[7]("cqRRGGYeRWGsGGRXRD",(0xdb),4)))]);
(getgenv()).SaveSetting();
end
});
AutoSpawnCakePrinceToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("ezAeYVcGDWGG",(0x88),2)) .. (OwO[7]("eRAXYVcVseGc",(0x88),2)) .. (OwO[7]("cGefYbsYADGG",(0x88),2)) .. (OwO[7]("cseYYVsYscGR",(0x88),2))),
Desc=((OwO[7]("WzGXVetfRcVVbtRfGeztGbcGVXRVRR",(0x6),4))),
Value=_G.Settings.Farm[((OwO[7]("ReccczscGYAR",(0x17),1)) .. (OwO[7]("eceqcVseGYsR",(0x17),1)) .. (OwO[7]("ceezebRbqYDG",(0x17),1)) .. (OwO[7]("cWeXeWsf",(0x17),1)))],
Callback=function(hyvP)
_G.Settings.Farm[((OwO[7]("XfqtDbeAYsWqfWtV",(0xdd),3)) .. (OwO[7]("fzeWVYcGcqVeetzz",(0xdd),3)) .. (OwO[7]("GYRGVsqDVWWY",(0xdd),3)))]=hyvP;
StopTween(_G.Settings.Farm[((OwO[7]("RbbsbcVGVXGbcDYVYGYDcR",(0xfe),2)) .. (OwO[7]("bqzGzbVXzDGYcDGXGfRWcY",(0xfe),2)))]);
(getgenv()).SaveSetting();
end
});
if(((3295*2700+4)%47)==0x4)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("XftRsAtXWY",(0xcc),3)) .. (OwO[7]("DzcGGsVXXV",(0xcc),3)) .. (OwO[7]("zzYRGszttf",(0xcc),3)) .. (OwO[7]("DzzRcAVWtf",(0xcc),3)) .. (OwO[7]("tfXz",(0xcc),3)))]and World3 then
wait((0x21f-0x21d));
(game:GetService(((OwO[7]("GRcRsGVRce",(0x60),3)) .. (OwO[7]("zRWRRGWReR",(0x60),3)) .. (OwO[7]("XRzGWRYGee",(0x60),3)) .. (OwO[7]("VRDR",(0x60),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("XtWftXWqfe",(0x20),6)) .. (OwO[7]("fGfqtttYbR",(0x20),6)) .. (OwO[7]("WfttWVtDWe",(0x20),6)) .. (OwO[7]("bXtA",(0x20),6))),((not(0x1==0x0))));
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((OwO[7]("qAAzsYqReRteXDfXtG",(0x35),1)) .. (OwO[7]("RsqcAWDWDGfYfefXtA",(0x35),1)))]and World3 then
pcall(function()
if game.ReplicatedStorage:FindFirstChild(((OwO[7]("VtYAYfYWtbbfYAVWVVVVVY",(0x6e),5))))or
(game:GetService(((OwO[7]("XcqGqeXVXtXcfqWWWz",(0x5e),4))))).Enemies:FindFirstChild(((OwO[7]("bVWsWGttYszWtzbtbtztzV",(0x85),4))))then
if(game:GetService(((OwO[7]("szfXXDfWXzXtffXDXq",(0xbd),5))))).Enemies:FindFirstChild(((OwO[7]("DsAeAtAXGWAqDDqXqGqXqz",(0x27),5))))then
for _cWAt0,LLqQL in pairs((game:GetService(((OwO[7]("WbDfWeeVtfssqYAtDq",(0x65),3))))).Enemies:GetChildren())do
if LLqQL.Name==((OwO[7]("bsVeVtVXWWeqGDRXRGRXRz",(0x77),5)))then
if LLqQL:FindFirstChild(((OwO[7]("sDDVqsDADbDGDsDz",(0xb3),5))))and LLqQL:FindFirstChild(((OwO[7]("XfbRbWbtYcVY",(0xa9),1)) .. (OwO[7]("WXzGYsbsYeYA",(0xa9),1)) .. (OwO[7]("fRzszszV",(0xa9),1))))and
LLqQL.Humanoid.Health>((0+0xb3)-0xb3)then
repeat
(game:GetService(((OwO[7]("tczbAfWcVVVXfDAVbWWq",(0xf5),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("eYRbGWGDGcRfGYccqAGDctcWeXeWeb",(0x84),5)))]);
LLqQL.Humanoid.WalkSpeed=(0x35-0x35);
LLqQL.HumanoidRootPart.Size=Vector3.new((0x26-0x25),((1+0x30)-0x30),(0x316-0x315));
TweenPlayer(LLqQL.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(LLqQL);
Attack();
until not _G.Settings.Farm[((OwO[7]("RsecczGe",(0xae),6)) .. (OwO[7]("eXRGGVVR",(0xae),6)) .. (OwO[7]("GqGWVXcV",(0xae),6)) .. (OwO[7]("eteWefcs",(0xae),6)) .. (OwO[7]("eRcc",(0xae),6)))]or(not LLqQL.Parent)or
LLqQL.Humanoid.Health<=((0+0x131)-0x131);
end
end
end
elseif(game:GetService(((OwO[7]("szfXXDfWXzXtffXDXq",(0xbd),5))))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x12e-0x12e)and
((CFrame.new((-(1990.672607421875*1.0)),(4532.99951171875*1.0),(-(14973.6748046875*1.0)))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xcd*0x2+0x636)then
TweenPlayer(CFrame.new(-(2151.82153+0x1-0x1),(149.315704+0x1-0x1),-(12404.9053+0x0)));
end
elseif(game:GetService(((OwO[7]("qsDeDAqGqzqsfffbfY",(0x50),4))))).Enemies:FindFirstChild(((OwO[7]("qGsfsVsqDVDqtRfcqfXYXYqDfWXe",(0x37),4))))or
(game:GetService(((OwO[7]("fzXWXbfXXsfzWRWAWq",(0x68),4))))).Enemies:FindFirstChild(((OwO[7]("DGAqAeszfqqssbDsDfqb",(0x27),4))))or
(game:GetService(((OwO[7]("GseWcWsGszDRDsfAfY",(0x18),1))))).Enemies:FindFirstChild(((OwO[7]("VDYzGfYzRssYRYRYeteGcRsq",(0xd7),2))))or
(game:GetService(((OwO[7]("AssbscqtqqXXfXfVXY",(0x47),6))))).Enemies:FindFirstChild(((OwO[7]("DtAcsbsVfqXWDGDtDDDV",(0x27),4))))then
for GtZiA,ib4ln in pairs((game:GetService(((OwO[7]("VAWfDWsVRRtsbqctzY",(0xdd),3))))).Enemies:GetChildren())do
if ib4ln.Name==((OwO[7]("RDVGGbWDscYzDtzDcYqXzsGVXtbD",(0x85),3)))or ib4ln.Name==((OwO[7]("AcDWseqYsWcbXWfffXqc",(0x3f),6)))or ib4ln.Name==((OwO[7]("cRzfRReXXeRzRRefXRbfzRGt",(0x58),3)))or ib4ln.Name==
((OwO[7]("YtVqYDYsVYbDRcefeDRe",(0xa5),6)))then
if ib4ln:FindFirstChild(((OwO[7]("fRWYtVtDtebqVXtA",(0x3),6))))and ib4ln:FindFirstChild(((OwO[7]("qesXqzDefXfDXstt",(0x40),1)) .. (OwO[7]("DXAeqYqqWDfXfVWt",(0x40),1))))and
ib4ln.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("RecXeADAsRAcAXsestAG",(0x1a),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("qXVcWtcsVbAAbWGffGRWVeczeAeYbs",(0x87),3)))]);
ib4ln.Humanoid.WalkSpeed=(0x212-0x212);
ib4ln.HumanoidRootPart.Size=Vector3.new(((1+0xb1)-0xb1),(0x109-0x108),(0x352-0x351));
PosMon=ib4ln.HumanoidRootPart.CFrame;
MonFarm=ib4ln.Name;
TweenPlayer(ib4ln.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((OwO[7]("bfGVRWcVDAqRstsYqz",(0xf2),1)) .. (OwO[7]("WXcGGYesessbAYsYqf",(0xf2),1)))]or(not ib4ln.Parent)or ib4ln.Humanoid.Health<=
(0xf3-0xf3)or(game:GetService(((OwO[7]("qYXXXRXfXzfbfbfDts",(0x64),2))))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x24a-0x24a)or
(game:GetService(((OwO[7]("WzXqWstA",(0x7b),1)) .. (OwO[7]("fDXRtAWb",(0x7b),1)) .. (OwO[7]("fWXDXDWb",(0x7b),1)) .. (OwO[7]("fGfGtAtY",(0x7b),1)) .. (OwO[7]("fW",(0x7b),1))))):FindFirstChild(
((OwO[7]("AGbsqtcsDcbfYDtcfbbfRcebGbtsDVWtWD",(0xe5),3)) .. (OwO[7]("fqRGetGqYebfVDRcDbqWXRetztVGztXVtR",(0xe5),3))))or
(game:GetService(((OwO[7]("XstGWVtetstcWRWVWY",(0xd1),5))))).Enemies:FindFirstChild(
((OwO[7]("efcDcYcAqVGteWebebebefDf",(0x8d),5)) .. (OwO[7]("cRRteeqYqVDfDtqsqeReDbRe",(0x8d),5)) .. (OwO[7]("cXcDczcsqVRfcqcDcRRe",(0x8d),5))));
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("ttqsbVVfqcRVfcXRstqAAYYfRcAzqA",(0x36),3)))]);
TweenPlayer(CFrame.new(-(2091.911865234375+0x0),(70.00884246826172+0x1-0x1),-(12142.8359375*1.0)));
end
end);
end
end
end);
AutoKillCakePrinceToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("WsWttfqRbqRz",(0xe4),3)) .. (OwO[7]("fAzfXfzcDDYz",(0xe4),3)) .. (OwO[7]("qDcXffDcGDRz",(0xe4),3)) .. (OwO[7]("eDzftfDcsqVz",(0xe4),3))),
Desc=((OwO[7]("YXXYsfGVDWDReWeVGzAbecGqfqzRVG",(0x5d),1))),
Value=_G.Settings.Farm[((OwO[7]("DqAzYzzRfsAtVfcRYAYXXY",(0xec),3)) .. (OwO[7]("RfGzYRfszXVVbsVsRfXz",(0xec),3)))],
Callback=function(FKG5V)
_G.Settings.Farm[((OwO[7]("sqDDDAqecWAb",(0xaf),5)) .. (OwO[7]("qYqYqbczsfDD",(0xaf),5)) .. (OwO[7]("qzqDcGAzDXDV",(0xaf),5)) .. (OwO[7]("qXqGqs",(0xaf),5)))]=FKG5V;
StopTween(_G.Settings.Farm[((OwO[7]("AsRDebeDXWsAAtAzAefcqs",(0xa),4)) .. (OwO[7]("eseGctqssWczAtAtstsV",(0xa),4)))]);
(getgenv()).SaveSetting();
end
});
AutoKillDoughKingToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("XqssbetbqWtYzAXGbeYbfe",(0xf6),2)) .. (OwO[7]("tGtADetVbbXfbczYfWbY",(0xf6),2))),
Desc=((OwO[7]("DDsXDqDqDVWsstGVfcDXXReRcYDczY",(0xf6),3))),
Value=_G.Settings.Farm[((OwO[7]("ccGWGXRDADeXGfGRGDqq",(0x81),5)) .. (OwO[7]("cDRGGfRVGVAcetGAGAcG",(0x81),5)))],
Callback=function(_C5ex)
_G.Settings.Farm[((OwO[7]("VtVXYARbADeecs",(0xd0),1)) .. (OwO[7]("bDYRWGcqGfRbct",(0xd0),1)) .. (OwO[7]("betzbtRWGXGV",(0xd0),1)))]=_C5ex;
StopTween(_G.Settings.Farm[((OwO[7]("RqeDeAceqW",(0x8f),5)) .. (OwO[7]("RzcWcbcRqW",(0x8f),5)) .. (OwO[7]("RecbescWce",(0x8f),5)) .. (OwO[7]("qDRXcfcccz",(0x8f),5)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x82c6) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("WsXcVtYfYczX",(0xe8),6)) .. (OwO[7]("btWDfbVRYWYG",(0xe8),6)) .. (OwO[7]("bczsbbfsVcYe",(0xe8),6)) .. (OwO[7]("VWVRYs",(0xe8),6)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("bsYGVVYeYsYcVRVVVY",(0xf1),5))))).Enemies:FindFirstChild(((OwO[7]("sqRsWcYRtVtVzYWfWqesDR",(0x22),3))))then
for _i1D,Rkw in pairs((game:GetService(((OwO[7]("XWXRfXWGtbtzbzbctA",(0x12),6))))).Enemies:GetChildren())do
if Rkw.Name==((OwO[7]("tRfVfqfbbDtcfeXAXAtAtR",(0xc1),5)))then
if Rkw:FindFirstChild(((OwO[7]("WfAAcceVWzqXbDGG",(0xf3),3))))and Rkw:FindFirstChild(((OwO[7]("bzVGYDfX",(0x6b),3)) .. (OwO[7]("fzWGsqYW",(0x6b),3)) .. (OwO[7]("fbbGsqcf",(0x6b),3)) .. (OwO[7]("fbRRtqRf",(0x6b),3))))and
Rkw.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("bVbszAYWYYYtVeGDRDGb",(0xc5),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("ftXVXbfXfYXcfqWzVDtAtttAtWtGtD",(0x62),4)))]);
Rkw.Humanoid.WalkSpeed=(0x0-0x0);
Rkw.HumanoidRootPart.Size=Vector3.new(((1+0x248)-0x248),(0x2cd-0x2cc),(0x12e-0x12d));
TweenPlayer(Rkw.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(Rkw);
Attack();
if Rkw.Humanoid:FindFirstChild(((OwO[7]("WetbtVzXbczVzGGA",(0x2b),2))))then
Rkw.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((OwO[7]("GteGseRWRbResz",(0xe2),2)) .. (OwO[7]("GYGGRRcDDGetee",(0xe2),2)) .. (OwO[7]("GYRXGARGRVcqqV",(0xe2),2)))]or(not Rkw.Parent)or
Rkw.Humanoid.Health<=(0x7e-0x7e);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("VGVDYbGeGseWDXeteRefcRcDcDAADz",(0xc0),2)))]);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((OwO[7]("DssAsWAAGXsVqtqcqGcf",(0x28),5)) .. (OwO[7]("DGAVstAbAGcssfqDqeqV",(0x28),5)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("DfsAAWAVsRsYAzAWqc",(0xa3),5))))).Enemies:FindFirstChild(((OwO[7]("RYGWYfsDDqqVGzWfXqtG",(0x83),3))))then
for k4sb,r7Hg7 in pairs((game:GetService(((OwO[7]("sqDeqXfbXqXRfYfXfz",(0xba),5))))).Enemies:GetChildren())do
if r7Hg7.Name==((OwO[7]("cYRfRXeteYqbADczczAf",(0xf7),4)))then
if r7Hg7:FindFirstChild(((OwO[7]("XtscDGqRqfqzXXXe",(0x47),4))))and r7Hg7:FindFirstChild(((OwO[7]("tRtzAXAq",(0xb4),3)) .. (OwO[7]("VRYzVfes",(0xb4),3)) .. (OwO[7]("VGfzVfVD",(0xb4),3)) .. (OwO[7]("VGAbGfbD",(0xb4),3))))and
r7Hg7.Humanoid.Health>(0x1aa-0x1aa)then
repeat
(game:GetService(((OwO[7]("WqfffststXWGWRtcbVbR",(0x7d),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("esRDRbRXRfRcGRGsAVcbGzcAeecGce",(0x7f),5)))]);
r7Hg7.Humanoid.WalkSpeed=(0x1c6-0x1c6);
r7Hg7.HumanoidRootPart.Size=Vector3.new(((1+0x27c)-0x27c),(0x4f-0x4e),(0x339-0x338));
TweenPlayer(r7Hg7.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(r7Hg7);
Attack();
if r7Hg7.Humanoid:FindFirstChild(((OwO[7]("bzfsWYWGtRWctztY",(0x82),4))))then
r7Hg7.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((OwO[7]("sDeqczcqftDssb",(0x1b),4)) .. (OwO[7]("ctcGXRDeAbAtsV",(0x1b),4)) .. (OwO[7]("cYXbsDAzAzsf",(0x1b),4)))]or(not r7Hg7.Parent)or
r7Hg7.Humanoid.Health<=(0x1a6-0x1a6);
end
end
end
end
end);
end
end
end);
MaterialsSection=_UWQCJ.OthersTab:Section({
Title=((OwO[7]("esctXAcqszWY",(0xb6),6))),
TextXAlignment=((OwO[7]("DAeVGtWD",(0x15),3)))
});
if(((2443*2196+3)%18)==0x0)then end
if World1 then
MaterialList={((OwO[7]("DeXXDVAXXefqWWWzfe",(0x2a),6))),((OwO[7]("GssqYDffXtVYRWfzbbAYXb",(0xef),3))),((OwO[7]("cqstsYsWDADqXq",(0x9d),2))),((OwO[7]("GGGVeWRAGsVRAWcAsVsXAR",(0x81),6)))};
elseif World2 then
MaterialList={((OwO[7]("zYbsbqbqbDVfVbzGVGVXYV",(0xa5),4))),((OwO[7]("RzeAefccezeeDVGYcWsWAescsfAz",(0x12),5))),((OwO[7]("GRYeYRYGGRAqezGYRR",(0xd2),4))),((OwO[7]("qXsADzsYDGqXDG",(0x38),4))),((OwO[7]("AqfDXbXAWVWzzszAbq",(0x68),1))),((OwO[7]("ftGzfVzRfRGRbDffDWczYb",(0xbe),3)))};
elseif World3 then
MaterialList={((OwO[7]("VcVYYtGGYDGcYc",(0xc8),6))),((OwO[7]("DWDXqAqVDYAtfAfVtXWeWt",(0x27),6))),((OwO[7]("XzfAfRWDXcqftDbGzDVeVGYzYqzA",(0xde),6))),((OwO[7]("YqzVVAVcVGVDAfRtGGGqGRRz",(0xbf),4))),((OwO[7]("sfAsszqfqWqAXtftDD",(0x50),6))),((OwO[7]("RYYRYbGbsfeWReRYRR",(0xd9),4))),((OwO[7]("sbVXfcXbtbcsAVGtsD",(0xf5),3)))};
end
if(((1255*3742+2)%54)==0x23)then end
function getConfigMaterial(gqnI)
if gqnI==((OwO[7]("GzRqRceqeYeDAzAGAAsWAA",(0x7d),6)))and World2 then
MaterialMon={((OwO[7]("zqbRbAbXbebAbeeGYezDYVYVYc",(0xa1),4)))};
MaterialPos=CFrame.new(-(507.7895202636719*1.0),(72.99479675292969+0x0),-(126.45632934570312*1.0));
elseif gqnI==((OwO[7]("AsXbXRXtfsfWbDWqfeXefWtttRWs",(0x3e),5)))and World2 then
MaterialMon={((OwO[7]("AWsVADDfDRDDfGbzqeXDXVWXtf",(0x70),2)))};
if(((3193*1548+4)%87)==0x2b)then end
MaterialPos=CFrame.new(-(3352.9013671875+0x1-0x1),(285.01556396484375+0x0),-(10534.841796875+0x1-0x1));
elseif gqnI==((OwO[7]("tXWezbGezXbczGVzGX",(0x2b),2)))and World1 then
MaterialMon={((OwO[7]("cbWYWGfGGXttXYbRRsADRtsV",(0xfd),3)))};
MaterialPos=CFrame.new(-(5850.2802734375+0x0),(77.28675079345703+0x1-0x1),(8848.6748046875+0x1-0x1));
elseif gqnI==((OwO[7]("sRqXDRDVDRezAsXsfR",(0x34),5)))and World2 then
MaterialMon={((OwO[7]("YAVAzAYVcARfYsYRGqGfRz",(0xc4),4)))};
if(((3334*3036+1)%37)==0x7)then end
MaterialPos=CFrame.new(-(5234.60595703125+0x0),(51.953372955322266+0x1-0x1),-(4732.27880859375*1.0));
elseif gqnI==((OwO[7]("cqRzRqRXRDAqccGXGGGbRt",(0xff),5)))and World1 then
MaterialMon={((OwO[7]("XGVRsRfReRGRceRsVReRzGWRAe",(0x10),3)))};
MaterialPos=CFrame.new(-(7827.15625+0x1-0x1),(5606.912109375*1.0),-(1705.5833740234375+0x1-0x1));
elseif gqnI==((OwO[7]("VzYRVDYVRsGseR",(0xc9),1)))and World1 then
MaterialMon={((OwO[7]("szAfcsstAzsR",(0x21),4)))};
if(((1462*1178+4)%49)==0x8)then end
MaterialPos=CFrame.new(-(1211.8792724609375*1.0),(4.787090301513672+0x1-0x1),(3916.83056640625+0x0));
elseif gqnI==((OwO[7]("XeWVWfbRzWzWbV",(0x5b),5)))and World2 then
MaterialMon={((OwO[7]("bVRqGtGscReqRsqtAWDVqsfsXVXA",(0xe7),1)))};
MaterialPos=CFrame.new(-(2010.5059814453125+0x1-0x1),(73.00115966796875+0x1-0x1),-(3326.620849609375*1.0));
elseif gqnI==((OwO[7]("WAtVWYbsbbYeVX",(0x92),1)))and World3 then
MaterialMon={((OwO[7]("efeccqetscAqcsAXDeXbXGWGWe",(0x7),1)))};
if OwO[6](OwO[10][2])~=4189519857 then error(0x5135) end
MaterialPos=CFrame.new(-(11975.78515625+0x1-0x1),(331.7734069824219*1.0),-(10620.0302734375+0x0));
elseif gqnI==((OwO[7]("cWctAAAGAcstszDsfW",(0xa1),2)))and World2 then
MaterialMon={((OwO[7]("YqYYYcYzsGeqcccWeqsqAcqtqb",(0xc6),1))),((OwO[7]("zzVRYXVDYeGtGtctsqRVebeAAG",(0xdd),2))),((OwO[7]("qzqfDzXqzWtVWAWDbRzXzVYt",(0x4c),1))),((OwO[7]("XXqAXtfWfGWfftDsbVbGzXbb",(0x6),6)))};
if(((402*1143+3)%25)>=0x19)then end
MaterialPos=CFrame.new((911.35827636719*1.0),(125.95812988281*1.0),(33159.5390625+0x0));
elseif gqnI==((OwO[7]("WGXsfttztYfeVXbzVYVYRz",(0x77),1)))and World1 then
MaterialMon={((OwO[7]("fWtfbtzsYR",(0xa2),1)))};
if OwO[6](OwO[10][3])~=1397065489 then error(0x1eb3) end
MaterialPos=CFrame.new(-(1132.4202880859375+0x0),(14.844913482666016*1.0),(4293.30517578125*1.0));
elseif gqnI==((OwO[7]("eYRWRAGeRGAzeqceeGcGce",(0x4),5)))and World2 then
MaterialMon={((OwO[7]("XfzebXbVYsVzRqGtRs",(0xa6),1)))};
MaterialPos=CFrame.new(-(972.307373046875+0x1-0x1),(73.04473876953125+0x0),(1419.2901611328125*1.0));
elseif gqnI==((OwO[7]("fRWbtVWXbDfcYzzXbVbDbX",(0x59),5)))and World3 then
MaterialMon={((OwO[7]("cXAeAXsXqX",(0xb8),2)) .. (OwO[7]("cGAWDzfRsc",(0xb8),2)) .. (OwO[7]("AtcsAtsXsb",(0xb8),2)) .. (OwO[7]("AsAYsY",(0xb8),2)))};
MaterialPos=CFrame.new(-(289.6311950683594*1.0),(43.8282470703125*1.0),(5583.66357421875+0x1-0x1));
elseif gqnI==((OwO[7]("VssqDfYtXYDtARVcAAADDfftzzVz",(0xae),3)))and World3 then
MaterialMon={((OwO[7]("cYRDDAXbqeXDfefYWAWDfW",(0x28),6)) .. (OwO[7]("qXDAqAXsfVXAqVsstGtX",(0x28),6)))};
if OwO[6](OwO[10][4])~=1392458129 then error(0xe45c) end
MaterialPos=CFrame.new((744.7930908203125+0x1-0x1),(24.76934242248535+0x1-0x1),-(12637.7255859375+0x0));
elseif gqnI==((OwO[7]("sfRYXsstReYcezqcefcYbAYf",(0xca),3)))and World3 then
MaterialMon={((OwO[7]("RYcbsGAcqX",(0x1f),1)) .. (OwO[7]("csDVqesDqe",(0x1f),1)) .. (OwO[7]("ebDVDDAsDs",(0x1f),1)) .. (OwO[7]("efeqsVsD",(0x1f),1)))};
MaterialPos=CFrame.new((5824.06982421875+0x0),(51.38640213012695+0x0),-(1106.694580078125*1.0));
elseif gqnI==((OwO[7]("zeVDYVVeYRYqGGGGcs",(0xf4),2)))and World3 then
MaterialMon={((OwO[7]("tttqtebGbXbDtzbeRW",(0x8f),1)) .. (OwO[7]("XqteWXztbfbtYAYeRD",(0x8f),1)))};
MaterialPos=CFrame.new(-(379.6134338378906+0x0),(73.84449768066406+0x1-0x1),(5928.5263671875+0x0));
elseif gqnI==((OwO[7]("qWsGssAtGGqfAtqVqX",(0xa4),5)))and World3 then
MaterialMon={((OwO[7]("bqRzRAGecGeRszGDDWqzqYXDXAXRts",(0xe9),1)))};
MaterialPos=CFrame.new(-(10961.0126953125*1.0),(331.7977600097656+0x0),-(8914.29296875+0x0));
elseif gqnI==((OwO[7]("qqqGXWRDVtYfGcVzes",(0x86),3)))and World3 then
MaterialMon={((OwO[7]("GRGbRVcR",(0xf2),2)) .. (OwO[7]("GeGRRtRY",(0xf2),2)) .. (OwO[7]("GzRYRARs",(0xf2),2)) .. (OwO[7]("YqGqeqDV",(0xf2),2)) .. (OwO[7]("RtGcez",(0xf2),2)))};
MaterialPos=CFrame.new(-(13516.0458984375+0x1-0x1),(469.8182373046875+0x1-0x1),-(6899.16064453125*1.0));
end
end
MaterialDropdown=_UWQCJ.OthersTab:Dropdown({
Title=((OwO[7]("VRqtDqcqAYRVsbcGGGDsVGVG",(0x72),1))),
Values=MaterialList,
Value=_G.Settings.Farm[((OwO[7]("DssbAGqWDRXRfzXYYV",(0x34),1)) .. (OwO[7]("qtsXsXqWqGfbffXq",(0x34),1)))],
Callback=function(_jLm)
_G.Settings.Farm[((OwO[7]("qbDYDzqf",(0x43),4)) .. (OwO[7]("DbsGDAqW",(0x43),4)) .. (OwO[7]("WYqqqXDW",(0x43),4)) .. (OwO[7]("DWseDGqz",(0x43),4)) .. (OwO[7]("sc",(0x43),4)))]=_jLm;
end
});
if(((735*757+6)%63)>=0x3f)then end
AutoFarmMaterialToggle=_UWQCJ.OthersTab:Toggle({
Title=((OwO[7]("steRGcqfGszWXGVGVbWXWbtAYRXbfA",(0xb7),1))),
Value=_G.Settings.Farm[((OwO[7]("WcfWfXXDYDfstRWYtq",(0x49),5)) .. (OwO[7]("beWeXzfztcWRtftbtD",(0x49),5)))],
Callback=function(uaufF)
_G.Settings.Farm[((OwO[7]("AqqAcbcVcAqY",(0xc0),2)) .. (OwO[7]("cbAqXtcscqsY",(0xc0),2)) .. (OwO[7]("eRcccecGAAAb",(0xc0),2)))]=uaufF;
StopTween(_G.Settings.Farm[((OwO[7]("tefcfztcVY",(0x77),1)) .. (OwO[7]("tsXqfttRVY",(0x77),1)) .. (OwO[7]("tVXqfztftz",(0x77),1)) .. (OwO[7]("fWXqXs",(0x77),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((OwO[7]("YsbAbWzAfX",(0xe0),5)) .. (OwO[7]("YezGbbzDfX",(0xe0),5)) .. (OwO[7]("YfzGbWzVbW",(0xe0),5)) .. (OwO[7]("zzzGze",(0xe0),5)))]then
pcall(function()
getConfigMaterial(_G.Settings.Farm[((OwO[7]("fXztbzYRVAYVRXGAqc",(0xaf),1)) .. (OwO[7]("XDzYzsYRYsVcRbGb",(0xaf),1)))]);
for _l9BX,ljKt in pairs(MaterialMon)do
if(game:GetService(((OwO[7]("ARqbDeqDDfqqDsDeDt",(0xaf),5))))).Enemies:FindFirstChild(ljKt)then
for _yTTO2,u2l in pairs((game:GetService(((OwO[7]("bsYGVVYeYsYcVRVVVY",(0x71),5))))).Enemies:GetChildren())do
if u2l.Name==ljKt then
if u2l:FindFirstChild(((OwO[7]("ccRtcbessfssAAqA",(0xff),1))))and u2l:FindFirstChild(((OwO[7]("ffftsbAz",(0xbe),3)) .. (OwO[7]("bfztYzeY",(0xbe),3)) .. (OwO[7]("bXttYzVb",(0xbe),3)) .. (OwO[7]("bXDWRzbb",(0xbe),3))))and
u2l.Humanoid.Health>(0x6d-0x6d)then
repeat
(game:GetService(((OwO[7]("cbccAeDXDzDfsGqAXAqW",(0x57),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("WzXAtXWeWfbfbsYqWDzVRfGVeeeWeD",(0x7c),1)))]);
PosMon=u2l.HumanoidRootPart.CFrame;
MonFarm=u2l.Name;
TweenPlayer(u2l.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((OwO[7]("fRzGtRccGsAReGAGzc",(0xb0),3)) .. (OwO[7]("XRVRcRqGsRYGqRbcbs",(0xb0),3)))]or(not u2l.Parent)or
u2l.Humanoid.Health<=((0+0x303)-0x303);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("eccfcYAssXDzWtDVDADbqAXfXfXqWG",(0x7d),2)))]);
local _sdVL=(Vector3.new(MaterialPos)-
(game:GetService(((OwO[7]("cDeYcYebcsczcR",(0xa),4))))).LocalPlayer.Character.HumanoidRootPart
.Position).Magnitude;
if _sdVL>(0x278d0-0x23280)and _G.Settings.Farm[((OwO[7]("XeXqXqfstV",(0x6f),2)) .. (OwO[7]("WXzbfYfsfz",(0x6f),2)) .. (OwO[7]("XbXWfVXDWG",(0x6f),2)) .. (OwO[7]("fVWG",(0x6f),2)))]==((OwO[7]("ezeVcqcccDAVAGDXXz",(0xae),2)))then
(game:GetService(((OwO[7]("cfzDVstG",(0xe2),3)) .. (OwO[7]("tXbqXsGc",(0xe2),3)) .. (OwO[7]("tXVAYsbc",(0xe2),3)) .. (OwO[7]("XfbqfADc",(0xe2),3)) .. (OwO[7]("bc",(0xe2),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("tYszGtqfbDeAGccctVAbWteXVDesze",(0x82),3))),
Vector3.new((923.21252441406+0x1-0x1),(126.9760055542+0x0),(32852.83203125+0x0)));
end
TweenPlayer(MaterialPos);
end
end
end);
end
end
end);
if(((2104*670+6)%43)==0x1)then end
SettingsSection=_UWQCJ.SettingsTab:Section({
Title=((OwO[7]("AzYAVfYADzXR",(0x78),3))),
TextXAlignment=((OwO[7]("YGbRbRAc",(0xf0),3)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x34fe) end
SpinPositionToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("szcfRWDbbWzD",(0xbf),1))),
Desc=((OwO[7]("DcAtefDGqccR",(0x5a),2)) .. (OwO[7]("AzDcetXbqVcV",(0x5a),2)) .. (OwO[7]("AqAzefXzXXcG",(0x5a),2))),
Value=_G.Settings.Setting[((OwO[7]("RAeVeRcsccADstcsRVDsqfXfDs",(0x5d),6)))],
Callback=function(PaNkQ)
_G.Settings.Setting[((OwO[7]("DsAcsfscRWqqAtseAqsYARqWqb",(0x1f),5)))]=PaNkQ;
(getgenv()).SaveSetting();
end
});
FarmDistanceSlider=_UWQCJ.SettingsTab:Slider({
Title=((OwO[7]("AXssffAsDRtXqDfVbRWRWWVz",(0x7a),6))),
Step=((1+0x24)-0x24),
Value={
Min=(0x2*0x5+0x0),
Max=((50+0x5f)-0x5f),
Default=_G.Settings.Setting[((OwO[7]("eecDeXeGRGDqqYDWqXfVXbtDtz",(0x6),1)))]
},
Callback=function(aFIr)
_G.Settings.Setting[((OwO[7]("ceRGGbRDsXeRGtRbRXGXcXcGcs",(0x80),5)))]=aFIr;
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x6112) end
PlayerTweenSpeedSlider=_UWQCJ.SettingsTab:Slider({
Title=((OwO[7]("fRtVVeWsfYGRWetWebVbGRce",(0x21),6))),
Step=(0x1dc-0x1db),
Value={
Min=((10+0x1e0)-0x1e0),
Max=(0x8b*0x2+0x48),
Default=_G.Settings.Setting[((OwO[7]("VVbAWfYAYGRzGVReGY",(0xc0),6)) .. (OwO[7]("ztzsVVYeVVtARtRtRA",(0xc0),6)))]
},
Callback=function(Ris)
_G.Settings.Setting[((OwO[7]("ztYXVfYzVW",(0xe5),6)) .. (OwO[7]("ztVDzbWRGb",(0xe5),6)) .. (OwO[7]("zDbeWXYYYY",(0xe5),6)) .. (OwO[7]("VbVDYY",(0xe5),6)))]=Ris;
end
});
BringMobToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("WctYttYeXqWG",(0x2f),1))),
Value=(((2-1)==0x1)),
Callback=function(iZrs)
_G.Settings.Setting[((OwO[7]("fsWRzYWzcsGRGzRXYq",(0xa4),3)))]=iZrs;
(getgenv()).SaveSetting();
end
});
if(((3718*3088+4)%48)==0x8)then end
spawn(function()
while task.wait()do
if _G.Settings.Setting[((OwO[7]("AWXqftfRftzfWtXbXe",(0x3e),5)))]then
pcall(function()
for Cdl,_Bed5 in pairs(game.Workspace.Enemies:GetChildren())do
if not string.find(_Bed5.Name,((OwO[7]("GDsXAfsV",(0x26),1))))and _Bed5.Name==MonFarm and
(_Bed5.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
BringMobDistance then
_Bed5.HumanoidRootPart.CFrame=PosMon;
_Bed5.HumanoidRootPart.Size=Vector3.new(((1+0xef)-0xef),(0xcc-0xcb),(0x2c9-0x2c8));
end
end
end);
end
end
end);
local bTH={((OwO[7]("XYtfVq",(0x6d),6))),((OwO[7]("zeXWXfYXtXAt",(0x36),1))),((OwO[7]("RtsRsc",(0x74),4)))};
if OwO[6](OwO[10][3])~=1397065489 then error(0xd3d5) end
BringMobDropdown=_UWQCJ.SettingsTab:Dropdown({
Title=((OwO[7]("AXReRbDYYbbstWVtYDzbfctY",(0xca),1))),
Value=_G.Settings.Setting[((OwO[7]("fzctzfGsXRRcRRqzsfqtsfYqcAVR",(0xb2),3)))],
Values=bTH,
Callback=function(UrBx)
_G.Settings.Setting[((OwO[7]("zsVzVfGecDGtYseVseReReeVebsc",(0xdb),2)))]=UrBx;
end
});
local ImaR2={((OwO[7]("RtqRDf",(0x75),4))),((OwO[7]("fDqYtsYXDcYV",(0xe7),3))),((OwO[7]("qDWRbW",(0xdf),4))),((OwO[7]("qbeqRtqVeqeV",(0x70),5)))};
if(((1599*2144+1)%78)>=0x4e)then end
FastAttackMethodDropdown=_UWQCJ.SettingsTab:Dropdown({
Title=((OwO[7]("feqAzYfRXtYzbXzsGA",(0x50),6)) .. (OwO[7]("qbfczYttfRYWzXWzGA",(0x50),6))),
Value=_G.Settings.Setting[((OwO[7]("fAtVWYWz",(0x51),5)) .. (OwO[7]("YefVWXWz",(0x51),5)) .. (OwO[7]("tctbtqYf",(0x51),5)) .. (OwO[7]("fYtGtXtb",(0x51),5)))],
Values=ImaR2,
Callback=function(SlQu6)
_G.Settings.Setting[((OwO[7]("RtYcsGDXsYAz",(0x78),6)) .. (OwO[7]("YWAVAYADDeqt",(0x78),6)) .. (OwO[7]("ARsfDzAA",(0x78),6)))]=SlQu6;
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xa6dd) end
spawn(function()
while wait()do
if _G.Settings.Setting[((OwO[7]("tXfWXtfR",(0x43),5)) .. (OwO[7]("zVtWXbfR",(0x43),5)) .. (OwO[7]("fYfXfcbs",(0x43),5)) .. (OwO[7]("tcfAfbXG",(0x43),5)))]==((OwO[7]("WqRzYs",(0x11),4)))then
_G.Settings.Setting[((OwO[7]("YezGbzbYfX",(0xe0),5)) .. (OwO[7]("YsbsbWzWzt",(0xe0),5)) .. (OwO[7]("zYfRYWzVzA",(0xe0),5)) .. (OwO[7]("zsbX",(0xe0),5)))]=(0.32*1.0);
elseif _G.Settings.Setting[((OwO[7]("GWeXAsAqRGqb",(0x9c),5)) .. (OwO[7]("cXczsqsGstRz",(0x9c),5)) .. (OwO[7]("GReDsesD",(0x9c),5)))]==((OwO[7]("tqbVWXVRVVtb",(0xde),2)))then
_G.Settings.Setting[((OwO[7]("WDfGXcXqVGbA",(0x70),4)) .. (OwO[7]("XXXzfsWXfsVs",(0x70),4)) .. (OwO[7]("tXfbfWWWXq",(0x70),4)))]=(0.22+0x0);
elseif _G.Settings.Setting[((OwO[7]("XqfGDDsVtttctWWX",(0x1d),6)) .. (OwO[7]("XXXGfAXtsqtttbtc",(0x1d),6)))]==((OwO[7]("sXAteb",(0x6f),2)))then
_G.Settings.Setting[((OwO[7]("ccezRGRAqzsReccXAG",(0xfd),4)) .. (OwO[7]("RDRcDcAAcXeDcDec",(0xfd),4)))]=(0.17+0x0);
elseif _G.Settings.Setting[((OwO[7]("cXsqWssGtAWcecte",(0xa1),3)) .. (OwO[7]("efsDAqXDYReeGcbG",(0xa1),3)))]==((OwO[7]("RRVVbRARVXXc",(0x7a),3)))then
_G.Settings.Setting[((OwO[7]("GRRfeeAA",(0xe6),2)) .. (OwO[7]("GRRXAeqW",(0xe6),2)) .. (OwO[7]("ssRReGcf",(0xe6),2)) .. (OwO[7]("RARGeVAD",(0xe6),2)) .. (OwO[7]("RR",(0xe6),2)))]=(0.12+0x0);
end
end
end);
spawn(function()
while wait()do
if _G.Settings.Setting[((OwO[7]("qADfGXRtcGDssDeWDV",(0x3d),3)))]then
pcall(function()
if _G.Settings.Setting[((OwO[7]("AcDWzsVVccDVtffesYeeXzYAsVsA",(0x7),3)))]==((OwO[7]("AteRGt",(0xcc),1)))then
BringMobDistance=(0x3*0x2+0x90);
elseif _G.Settings.Setting[((OwO[7]("zGVzYsYqVRWcbzVeVXsqcfRVRWRV",(0x71),5)))]==((OwO[7]("VRWqsVGsDtqV",(0x63),1)))then
BringMobDistance=(0x1676-0x157c);
elseif _G.Settings.Setting[((OwO[7]("ftfcWqfVqWtszttefVVVYVYeGAVz",(0xd4),6)))]==((OwO[7]("cbceXb",(0xd8),6)))then
BringMobDistance=(0x551-0x231);
end
end);
end
end
end);
AttackAuraToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("YzzscqVeVqsGeeGsqbRYcsXq",(0xce),6))),
Desc=((OwO[7]("teefGXVWcs",(0x20),6)) .. (OwO[7]("RctAVfcbRW",(0x20),6)) .. (OwO[7]("tYzVeAzqRV",(0x20),6)) .. (OwO[7]("VseXzfVtcs",(0x20),6)) .. (OwO[7]("Rf",(0x20),6))),
Value=_G.Settings.Items[((OwO[7]("szeYeAAbAYAbfbqGARsfDY",(0x12),4)))],
Callback=function(GUk4)
_G.Settings.Items[((OwO[7]("GfARADsVsYseGDDesssYAt",(0x9e),5)))]=GUk4;
(getgenv()).SaveSetting();
end
});
spawn(function()
(game:GetService(((OwO[7]("GXcXsVqGqcDtqWfDXRtG",(0x20),1))))).RenderStepped:Connect(function()
if _G.Settings.Setting[((OwO[7]("AVcAAXqcWtsqDDqYDcqWWA",(0x8b),2)))]and(not _G.Settings.Main[((OwO[7]("AcXGXbXAYV",(0x68),1)) .. (OwO[7]("AAfAXWXDYV",(0x68),1)) .. (OwO[7]("AAXqXzXeWW",(0x68),1)) .. (OwO[7]("eetXfffXWW",(0x68),1)) .. (OwO[7]("DqXqXR",(0x68),1)))])and
(not _G.Settings.Main[((OwO[7]("fftGtDWGVb",(0xd6),5)) .. (OwO[7]("fVWAtGWeVb",(0xd6),5)) .. (OwO[7]("fYtGWbVYXR",(0xd6),5)) .. (OwO[7]("tftDtDWWtV",(0xd6),5)) .. (OwO[7]("WR",(0xd6),5)))])then
pcall(function()
Attack();
end);
end
end);
end);
if(((4082*3929+6)%67)==0x3d)then end
GraphicSettingSection=_UWQCJ.SettingsTab:Section({
Title=((OwO[7]("tXbGYczczbRYzeYDeqRfYYAe",(0x12),6))),
TextXAlignment=((OwO[7]("AcfqXcfb",(0x6b),1)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x5874) end
HideNotificationToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("VXVsWAGXeftqeXRqzzcbcfVR",(0xa6),2))),
Value=_G.Settings.Setting[((OwO[7]("DqstssDfWc",(0x33),4)) .. (OwO[7]("DRAsAsssDz",(0x33),4)) .. (OwO[7]("ADsRDXsWDW",(0x33),4)) .. (OwO[7]("AGAD",(0x33),4)))],
Callback=function(_g8L)
_G.Settings.Setting[((OwO[7]("tYbcbqtYfWVXVGYVzD",(0xe1),6)) .. (OwO[7]("bzbqzWVVzAVYYVYA",(0xe1),6)))]=_g8L;
StopTween(_G.Settings.Setting[((OwO[7]("fWDstcbtzftR",(0x6),6)) .. (OwO[7]("WYtVtAbGzAVX",(0x6),6)) .. (OwO[7]("tcbzbGzAzW",(0x6),6)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x5948) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Setting[((OwO[7]("cfcRAYeq",(0x90),6)) .. (OwO[7]("AXAbeAGY",(0x90),6)) .. (OwO[7]("eqcDAbsX",(0x90),6)) .. (OwO[7]("cccDsWAG",(0x90),6)) .. (OwO[7]("sz",(0x90),6)))]then
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((0x0==0x1));
else
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((not(0x1==0x0)));
end
end
end);
HideDamageTextToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("qRbszAXRzqVA",(0xde),4)) .. (OwO[7]("qDWcbGXAbGbG",(0xde),4)) .. (OwO[7]("qAzfVzXczebq",(0xde),4))),
Value=_G.Settings.Setting[((OwO[7]("zeVARAGDqDRz",(0xe0),1)) .. (OwO[7]("YtVGRRGAccqf",(0xe0),1)) .. (OwO[7]("bVVXGXRq",(0xe0),1)))],
Callback=function(gdpv)
_G.Settings.Setting[((OwO[7]("WetVtGtA",(0xcd),5)) .. (OwO[7]("bWfctstb",(0xcd),5)) .. (OwO[7]("XttGtRYR",(0xcd),5)) .. (OwO[7]("tVteWbWs",(0xcd),5)))]=gdpv;
StopTween(_G.Settings.Setting[((OwO[7]("VseeXcAe",(0xb1),3)) .. (OwO[7]("DsqesRbA",(0xb1),3)) .. (OwO[7]("tRceDczG",(0xb1),3)) .. (OwO[7]("YAVcAcXc",(0xb1),3)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x2e06) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((OwO[7]("qzsRAYqteRtGXDXq",(0x35),1)) .. (OwO[7]("sAsYAVcVssfRfYfV",(0x35),1)))]then
(game:GetService(((OwO[7]("AzARAAsDqG",(0xae),2)) .. (OwO[7]("AesXAGDWDY",(0xae),2)) .. (OwO[7]("AsAtAsAqqY",(0xae),2)) .. (OwO[7]("sDDt",(0xae),2))))).Assets.GUI.DamageCounter.Enabled=(((0x1-0x1)==0x2));
else
(game:GetService(((OwO[7]("efeWeVeRccsz",(0xd1),2)) .. (OwO[7]("RXcGeDcbeAAV",(0xd1),2)) .. (OwO[7]("eVeccGeDcG",(0xd1),2))))).Assets.GUI.DamageCounter.Enabled=(((2-1)==0x1));
end
end
end);
BlackScreenToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("VccDDRsXVXYt",(0x12),3))),
Value=_G.Settings.Setting[((OwO[7]("DqDqqGXDXGXfsYWcWAttbYWV",(0x13),6)))],
Callback=function(_XqQ)
_G.Settings.Setting[((OwO[7]("RXRXRReqeReWYGAAAssbDGAY",(0x72),6)))]=_XqQ;
StopTween(_G.Settings.Setting[((OwO[7]("GbeqefsDsfRYDYsWsAADAsAc",(0x9b),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((OwO[7]("WDXzXYXXXcYsXRtbWVtbWcWz",(0xc8),5)))]then
(game:GetService(((OwO[7]("AsszDRsAqcqYfe",(0x8e),2))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new((0x14*0x19+0x0),(0x265-0x265),(0xaa*0x2+0xa0),(0x3*0xa6+0x2));
else
(game:GetService(((OwO[7]("tYVDAbbAtWecct",(0x49),3))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new((0x1a4-0x1a3),(0x29b-0x29b),(0x1388-0x1194),((500+0xb5)-0xb5));
end
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0x8187) end
WhiteScreenToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("GVsRceRYsXqY",(0x69),4))),
Value=_G.Settings.Setting[((OwO[7]("WqfsfcfcXRbRtzXXfWtGtqtR",(0xc2),5)))],
Callback=function(_JbH)
_G.Settings.Setting[((OwO[7]("cVcVcqszAqAGRDDAXbXWXeXW",(0x4c),6)))]=_JbH;
StopTween(_G.Settings.Setting[((OwO[7]("ReeGsesWqAeAWAfffYtsWDzX",(0x25),1)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0xb41d) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((OwO[7]("YAYAGzRcRzGDVbcWAeAGsXAG",(0x86),6)))]then
(game:GetService(((OwO[7]("XRsRDRVGcGYRGeeRGGbe",(0x90),3))))):Set3dRenderingEnabled(((not(0x0==0x0))));
else
(game:GetService(((OwO[7]("eActAWsGsssRsXqbXbDe",(0x5f),6))))):Set3dRenderingEnabled(((0x0==0x0)));
end
end
end);
MasterySettingsSection=_UWQCJ.SettingsTab:Section({
Title=((OwO[7]("VstzteVGqDDfRXscAAGGsfAY",(0x39),5))),
TextXAlignment=((OwO[7]("DfAzqzqW",(0x45),1)))
});
MasteryHealthSlider=_UWQCJ.SettingsTab:Slider({
Title=((OwO[7]("YqGcWttWsYbYWsDsbtWVXVbGVqfe",(0xf9),2))),
Step=(0x378-0x377),
Value={
Min=(0xa-0x9),
Max=(0xbb8-0xb54),
Default=_G.Settings.Setting[((OwO[7]("DYqAqsqcXGqbsztYtRtzbszzbAbf",(0x3),6)))]
},
Callback=function(_yAbOK)
_G.Settings.Setting[((OwO[7]("DWstAVAesDsVsbtWXqqYXXqeqYXG",(0x2b),4)))]=_yAbOK;
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xdc4c) end
DevilFruitParagraph=_UWQCJ.SettingsTab:Paragraph({
Title=((OwO[7]("WcYGYqtcYYGAbReecRzVAXGc",(0xd),4)))
});
if(((1486*668+1)%55)==0x7)then end
MasteryFruitSkillZToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("qXGtYAXYVfVGDGDf",(0xdc),1))),
Value=((1<2)),
Callback=function(j3N)
_G.Settings.Setting[((OwO[7]("cqRcqGqVXcffDD",(0x4f),6)) .. (OwO[7]("RWqbqVqWXefWXR",(0x4f),6)) .. (OwO[7]("AARcqXqRqqXeqc",(0x4f),6)))]=j3N;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x43c1) end
MasteryFruitSkillXToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("qGRfRGqsRfcWWAzf",(0x6f),5))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_OOnlw)
_G.Settings.Setting[((OwO[7]("cGDARqcfeAcVDR",(0xc9),2)) .. (OwO[7]("DzRtefczesczAD",(0xc9),2)) .. (OwO[7]("esDAeYeDcGcssA",(0xc9),2)))]=_OOnlw;
(getgenv()).SaveSetting();
end
});
if(((2807*2597+3)%48)==0x23)then end
MasteryFruitSkillCToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("DfbWzfDDzGWtAzeY",(0xc3),4))),
Value=(((2-1)==0x1)),
Callback=function(_qKMCL)
_G.Settings.Setting[((OwO[7]("WzGsGteeWW",(0xb9),3)) .. (OwO[7]("WzWAAWzRbb",(0xb9),3)) .. (OwO[7]("zYfRbteefX",(0xb9),3)) .. (OwO[7]("VXssfWfcqX",(0xb9),3)) .. (OwO[7]("YW",(0xb9),3)))]=_qKMCL;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillVToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("fGzzcqXXeWffXDcR",(0x59),2))),
Value=_G.Settings.Setting[((OwO[7]("YDzRVcYGYXsY",(0xba),1)) .. (OwO[7]("YzbeVsVzVfGz",(0xba),1)) .. (OwO[7]("bfXcbsYeVsRc",(0xba),1)) .. (OwO[7]("zbXcbG",(0xba),1)))],
Callback=function(_NVez)
_G.Settings.Setting[((OwO[7]("tbfXVsVcGXGVVt",(0xda),6)) .. (OwO[7]("XYVRVcVYYqGYYD",(0xda),6)) .. (OwO[7]("tsfXVzVDYbYqYX",(0xda),6)))]=_NVez;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillFToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("eYcDeYqWGDcssteX",(0xb1),1))),
Value=_G.Settings.Setting[((OwO[7]("qRAXsXqfqqzD",(0x33),1)) .. (OwO[7]("qWstsVDADDXA",(0x33),1)) .. (OwO[7]("AVRWqVqtDWfW",(0x33),1)) .. (OwO[7]("stRWDt",(0x33),1)))],
Callback=function(VGs)
_G.Settings.Setting[((OwO[7]("VVbWRqRscWcGRz",(0xa8),6)) .. (OwO[7]("tRRcRsRRcfcRcX",(0xa8),6)) .. (OwO[7]("zqbWRYeXeVcfeW",(0xa8),6)))]=VGs;
(getgenv()).SaveSetting();
end
});
if(((3363*1057+5)%65)==0x11)then end
GunSkillParagraph=_UWQCJ.SettingsTab:Paragraph({
Title=((OwO[7]("VVDtsXRfsVAfGGDfDGGsDfDW",(0x3e),5)))
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x9617) end
MasteryGunSkillZToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("WWbctDzttcXGRWsz",(0x9c),5))),
Value=(((0x1+0x0)==0x1)),
Callback=function(PEy3s)
_G.Settings.Setting[((OwO[7]("qcfbWqVtfAfAzf",(0x60),2)) .. (OwO[7]("XtWWzAXefGWAWb",(0x60),2)) .. (OwO[7]("WWVtfDWzWq",(0x60),2)))]=PEy3s;
(getgenv()).SaveSetting();
end
});
MasteryGunSkillXToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("zbWzWAbfWzfDGXDz",(0xa5),5))),
Value=((not(0x1==0x0))),
Callback=function(_WS5)
_G.Settings.Setting[((OwO[7]("tbXcfYVebWttWVWetDtV",(0x77),4)) .. (OwO[7]("XWVXtWfqWVWGWsYDbc",(0x77),4)))]=_WS5;
(getgenv()).SaveSetting();
end
});
OthersSettingsSection=_UWQCJ.SettingsTab:Section({
Title=((OwO[7]("WsbXYbzcXYWqzDfsXDbefYXR",(0x1a),5))),
TextXAlignment=((OwO[7]("XcqYqcqW",(0x53),4)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x9d88) end
AutoSetSpawnPointToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("qbzetAXVVVbsfWzfbVWWzf",(0xd8),4)) .. (OwO[7]("WDqAzqtfXRVfzcfGGWzX",(0xd8),4))),
Value=_G.Settings.Setting[((OwO[7]("cDAAsVec",(0x8d),6)) .. (OwO[7]("AtcscbGe",(0x8d),6)) .. (OwO[7]("cXAGcbGe",(0x8d),6)) .. (OwO[7]("RqYGAqDf",(0x8d),6)) .. (OwO[7]("AtAVAesR",(0x8d),6)))],
Callback=function(ZMV)
_G.Settings.Setting[((OwO[7]("zeYtesVzVYVseG",(0xf),2)) .. (OwO[7]("zfbqVAVbGGAWYz",(0xf),2)) .. (OwO[7]("zWzqVcVARWAR",(0xf),2)))]=ZMV;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
if _G.Settings.Setting[((OwO[7]("tRXXXVXXbA",(0x42),5)) .. (OwO[7]("WcfXXVbqtq",(0x42),5)) .. (OwO[7]("XGfbXzXfbA",(0x42),5)) .. (OwO[7]("WGfefcXffG",(0x42),5)))]then
pcall(function()
(game:GetService(((OwO[7]("VtVqYAYeYX",(0xd9),6)) .. (OwO[7]("zDVGGXYVGf",(0xd9),6)) .. (OwO[7]("zcYzYcGRYf",(0xd9),6)) .. (OwO[7]("YeGz",(0xd9),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("RfGbYeeXGGRAGcRRcAeWeseseA",(0xe0),4))));
end);
end
end
end);
if(((2234*48+5)%69)==0x14)then end
AutoObservationToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("DeAetWXDqtbDDqfDVGtffAGXbDtbRD",(0x41),6))),
Value=_G.Settings.Setting[((OwO[7]("zqYYRfAYYqGfGYAW",(0xf5),2)) .. (OwO[7]("VbVeYYYtGsYqGeRD",(0xf5),2)))],
Callback=function(_C40)
_G.Settings.Setting[((OwO[7]("tDzVYXeVzDVXVVef",(0x16),2)) .. (OwO[7]("btbRzVzWVAzDVRYs",(0x16),2)))]=_C40;
(getgenv()).SaveSetting();
end
});
if(((50*3114+5)%93)>=0x5d)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((OwO[7]("AWRtRRetqYAscqct",(0xff),4)) .. (OwO[7]("RDRVRYcfetctcWcG",(0xff),4)))]then
if not(game:GetService(((OwO[7]("DWAtAssXAtsfst",(0x25),5))))).LocalPlayer.PlayerGui.ScreenGui:FindFirstChild(((OwO[7]("bXbWbGzXbbVVYfYbGRVD",(0xd2),6))))then
(game:GetService(((OwO[7]("qcARDfqWXAXsttXYtVzszR",(0x45),1))))):CaptureController();
(game:GetService(((OwO[7]("eecDcYsAAAsDsfsRDWqWXA",(0x96),2))))):SetKeyDown(((OwO[7]("RsetVGcY",(0x11),2))));
wait();
(game:GetService(((OwO[7]("DzAqbYfWsGDtRcDbzsAYbs",(0xd7),3))))):SetKeyUp(((OwO[7]("XXfsWDsY",(0x2b),3))));
end
end
end
end);
AutoHakiToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("bzzzeWstsXAYAWssXGbqGAssbGtRWD",(0x5f),3))),
Value=_G.Settings.Setting[((OwO[7]("eWYtYRGtsYcbeXRceW",(0xdf),4)))],
Callback=function(_U3i)
_G.Settings.Setting[((OwO[7]("YfGRGfVcbzVRcXfGct",(0x58),3)))]=_U3i;
(getgenv()).SaveSetting();
end
});
AutoRejoinToggle=_UWQCJ.SettingsTab:Toggle({
Title=((OwO[7]("qbzetAXVVVbsffYGYYWfbqYG",(0xd8),4))),
Value=_G.Settings.Setting[((OwO[7]("bcGGGbGAqVRcsRAzAsqADV",(0xe8),1)))],
Callback=function(_izUf)
_G.Settings.Setting[((OwO[7]("qGXbXzfffstYYXWGWetXVc",(0x4c),2)))]=_izUf;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xe484) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((OwO[7]("GWztzRVtcYGeYAYAYAGYGY",(0xbf),4)))]then
game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(_n0u)
if _n0u.Name==((OwO[7]("GVzDVtVcVsRbYYYqGVGGGR",(0xc7),4)))and _n0u:FindFirstChild(((OwO[7]("YqGWYAcbRYRAeRRDezcesR",(0xd2),2))))and
_n0u.MessageArea:FindFirstChild(((OwO[7]("qAqcXDXbtYfWfAWXWYzc",(0x58),2))))then
(game:GetService(((OwO[7]("GWcVcAeGceeGcVczDssDAeAtscAAAR",(0x13),5))))):Teleport(game.PlaceId);
end
end);
end
end
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0xdea5) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((OwO[7]("cVccAADAfcstszscfV",(0xa1),2)))]then
if not game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("DqqcqDAWXVfztV",(0x4b),1))))then
(game:GetService(((OwO[7]("bVtGtWtcbtbD",(0x94),4)) .. (OwO[7]("tYWRtsbtzRts",(0x94),4)) .. (OwO[7]("WRWcbfbXbY",(0x94),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("qsAYsVqY",(0x33),1))));
end
end
end
end);
GunSwordSection=_UWQCJ.ItemsTab:Section({
Title=((OwO[7]("GtDWsceYeVee",(0x8b),1))),
TextXAlignment=((OwO[7]("YcVYVcVW",(0xc3),4)))
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x40af) end
AutoSecondSeaToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("bbfbtfeYsbAffzXYDfVzeYVf",(0x10),3))),
Desc=((OwO[7]("DbtqWRqXzeWzXWzXbRfWbtGXfqzzzG",(0xc5),4))),
Value=_G.Settings.Items[((OwO[7]("sceAcWcAfXDWszsAszscDettXzqGXf",(0x18),4)))],
Callback=function(_YkXf)
_G.Settings.Items[((OwO[7]("VzzbVeYbtGbVYYVAVtVYVWWtztRGRc",(0xec),5)))]=_YkXf;
StopTween(_G.Settings.Items[((OwO[7]("RccGcbsAGVAeDRfAfsXctAVcVszbbz",(0x18),1)))]);
(getgenv()).SaveSetting();
end
});
if(((389*1213+4)%62)>=0x3e)then end
AutoThirdSeaToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("RbqDsARVqeAzGDsqDsGYDcDA",(0xc0),5))),
Desc=((OwO[7]("eXeYDfRXAYqeAYAbfVqYAVtbqqDsbA",(0x90),6))),
Value=_G.Settings.Items[((OwO[7]("bVztbeWXVsGbGbGAGfzVeDcAAVRc",(0x9d),6)))],
Callback=function(cz7jw)
_G.Settings.Items[((OwO[7]("AeRcefecqqsXAfAzAfsbfsDqDWDc",(0x7),4)))]=cz7jw;
StopTween(_G.Settings.Items[((OwO[7]("WVqYqsXYzcWAfsWffstXYRbctDbY",(0x63),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("ttbXtYXszeYfYfYRVDbtRceRctGG",(0xb0),6)))]then
pcall(function()
if(game:GetService(((OwO[7]("RfVWcWfbtbXYVz",(0x9f),3))))).LocalPlayer.Data.Level.Value>=(0x8ec-0x310)and World2 then
if(game:GetService(((OwO[7]("qfYGAfzRRfzRtXRRbW",(0x98),3)) .. (OwO[7]("VRefYRWXVRYXqeWf",(0x98),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("ReDWstqAqqXcWWfYtYWAbAzbzYVb",(0x32),1))),((OwO[7]("tbWceqGzqGtqAX",(0x4b),3))))==
(0x11b-0x11b)then
TweenPlayer(CFrame.new(-(1926.3221435547+0x1-0x1),(12.819851875305+0x1-0x1),(1738.3092041016+0x0)));
if((CFrame.new((-(1926.3221435547*1.0)),(12.819851875305+0x0),(1738.3092041016+0x1-0x1))).Position-
(game:GetService(((OwO[7]("qYqqqcfGXRfsXe",(0x3d),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x6e-0x64)then
wait((1.5+0x0));
(game:GetService(((OwO[7]("fsXqXRfWfeWz",(0x6b),4)) .. (OwO[7]("XDXXfbfetXfb",(0x6b),4)) .. (OwO[7]("XXXWfGfYfD",(0x6b),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("qGADDRqADzDYAXqqDzDXqVDbXsXG",(0x2d),5))),((OwO[7]("WAXDXqXAXA",(0x47),5))));
end
wait((1.8+0x0));
if(game:GetService(((OwO[7]("YRVVVGYbYfYRGsRXRt",(0xcc),4))))).Enemies:FindFirstChild(((OwO[7]("AbqXReXYYXfDqYVtss",(0x5),3))))then
for _kYrLS,F2y4a in pairs((game:GetService(((OwO[7]("cscWeWeGAzsRqsDADY",(0x8),1))))).Enemies:GetChildren())do
if F2y4a.Name==((OwO[7]("AcAfsVstsqqXDVqbqW",(0x94),2)))then
OldCFrameThird=F2y4a.HumanoidRootPart.CFrame;
repeat
(game:GetService(((OwO[7]("bXYeVWzeVtYfYVRbRRRW",(0xf5),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("stsRsqqzqGXsbcXDfbXAWbWRWRtYzX",(0x55),2)))]);
TweenPlayer(F2y4a.HumanoidRootPart.CFrame*Pos);
F2y4a.HumanoidRootPart.CFrame=OldCFrameThird;
F2y4a.HumanoidRootPart.Size=Vector3.new((0xe-0xd),(0x4-0x3),(0x21-0x20));
F2y4a.Humanoid.WalkSpeed=((0+0x111)-0x111);
Attack();
(game:GetService(((OwO[7]("tYbqbzzXzqVcYGYVVA",(0xdd),6)) .. (OwO[7]("bXbcbDVGVDYAVbYD",(0xdd),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("DXAYssAsDtDfqGDGDY",(0x30),4))));
until _G.Settings.Items[((OwO[7]("AzsWARRqDAXtXtXcXXszWstcbzfe",(0x1e),6)))]==(((0x1-0x1)==0x2))or F2y4a.Humanoid.Health<=(0x9e-0x9e)or
(not F2y4a.Parent);
end
end
elseif not(game:GetService(((OwO[7]("cfcGcqsYDtDbqbqeDc",(0x63),6))))).Enemies:FindFirstChild(((OwO[7]("fGXDWtWXWAtsttbftq",(0x47),2))))and
((CFrame.new((-(26880.93359375+0x1-0x1)),(22.848554611206+0x0),(473.18951416016+0x0))).Position-
(game:GetService(((OwO[7]("VtbAzAbRVWzezD",(0xaf),4))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xae*0x2+0x28c)then
TweenPlayer(CFrame.new(-(26880.93359375+0x1-0x1),(22.848554611206*1.0),(473.18951416016+0x0)));
end
end
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("WGWRtcWsfzYcYDVsVDReGtqeRDezsW",(0x89),1)))]and World1 then
pcall(function()
local o22Wz=(game:GetService(((OwO[7]("tDbVzebsVAVGGc",(0x1d),2))))).LocalPlayer.Data.Level.Value;
if o22Wz>=(0x14a*0x2+0x28)and World1 then
if(game:GetService(((OwO[7]("XcqGqeXVXtXcfqWWWz",(0x5e),4))))).Map.Ice.Door.CanCollide==((2<1))and
(game:GetService(((OwO[7]("ReeteAebeGcYcYAfDX",(0xc1),2))))).Map.Ice.Door.Transparency==(0x2de-0x2dd)then
local bfsL=CFrame.new((4849.29883+0x1-0x1),(5.65138149+0x0),(719.611877+0x1-0x1));
repeat
TweenPlayer(bfsL);
wait();
until(bfsL.Position-
(game:GetService(((OwO[7]("zbRcGcebczcfAz",(0xee),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3*0x1+0x0)or
_G.Settings.Items[((OwO[7]("RYebRcYfcDsfscsGDtsecXXGfVWXqz",(0x43),6)))]==((2<1));
wait((1.1+0x0));
(game:GetService(((OwO[7]("czeYefee",(0x3),4)) .. (OwO[7]("RDeRcXeW",(0x3),4)) .. (OwO[7]("eWeGcDeW",(0x3),4)) .. (OwO[7]("RGRecXeq",(0x3),4)) .. (OwO[7]("eW",(0x3),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("cYRbcAcqAAAX",(0xff),1)) .. (OwO[7]("RARzcGRsAesY",(0xff),1)) .. (OwO[7]("GXRWGRcDsXsz",(0xff),1)) .. (OwO[7]("GfGteecq",(0xff),1))),
((OwO[7]("eAcDceebsYstqtqcDz",(0xa),1))));
wait((0.5+0x1-0x1));
EquipWeapon(((OwO[7]("zcVGYt",(0x76),5))));
repeat
TweenPlayer(CFrame.new((1347.7124*1.0),(37.3751602+0x1-0x1),-(1325.6488+0x1-0x1)));
wait();
until(Vector3.new((1347.7124+0x1-0x1),(37.3751602+0x1-0x1),(-(1325.6488+0x0)))-
(game:GetService(((OwO[7]("VWqAtYYXYctzYA",(0x86),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x27d-0x27a)or
_G.Settings.Items[((OwO[7]("zAVRVXtVGtRVeXRseGRqYzAsscDzce",(0x7e),6)))]==(((1+1)==0x1));
wait((0.5+0x0));
elseif(game:GetService(((OwO[7]("sGAzAYstsXsGDADqqW",(0x2b),4))))).Map.Ice.Door.CanCollide==((2<1))and
(game:GetService(((OwO[7]("RseVeqeYecceceAbDt",(0xbe),2))))).Map.Ice.Door.Transparency==(0xbf-0xbe)then
if(game:GetService(((OwO[7]("tzWWWbtXWstzbRbAbq",(0x88),4))))).Enemies:FindFirstChild(((OwO[7]("bAbeVbVbYfYfzYtqGsRbGt",(0xbd),6))))then
for _xlTL,_ZvgO in pairs((game:GetService(((OwO[7]("sDftfsXRWVtGzebsbb",(0x69),1))))).Enemies:GetChildren())do
if _ZvgO.Name==((OwO[7]("GYeGesDzGtscsfsXAbsWsA",(0x17),5)))then
if not _ZvgO.Humanoid.Health<=(0x98-0x98)then
if _ZvgO:FindFirstChild(((OwO[7]("AXAWAtAcsqsesRXs",(0xa3),2))))and _ZvgO:FindFirstChild(((OwO[7]("XfsRDVqYDqqtqDXG",(0x45),4)) .. (OwO[7]("qYsqDbDbXsXfqzqG",(0x45),4))))and
_ZvgO.Humanoid.Health>(0x14a-0x14a)then
OldCFrameSecond=_ZvgO.HumanoidRootPart.CFrame;
repeat
(game:GetService(((OwO[7]("DAADsVDVsYssseAXAzAV",(0x9f),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("ceYqcfqzbVbGVGsfRWcVWGfscDqtDY",(0x2d),3)))]);
_ZvgO.Humanoid.WalkSpeed=(0xb0-0xb0);
_ZvgO.HumanoidRootPart.Size=Vector3.new((0x380-0x37f),(0xe8-0xe7),(0x372-0x371));
_ZvgO.HumanoidRootPart.CFrame=OldCFrameSecond;
TweenPlayer(_ZvgO.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("VYzVzbYWtebbYfYWVfVzVAWzzfReRs",(0xeb),5)))]or(not _ZvgO.Parent)or
_ZvgO.Humanoid.Health<=(0x143-0x143);
end
else
(game:GetService(((OwO[7]("VtVGtqfzGcsffVzsWX",(0xfa),3)) .. (OwO[7]("YRzqtzteDfzVtDbt",(0xfa),3))))).Remotes.CommF_:InvokeServer(
((OwO[7]("RbAqscAfsfssDesRAssVsfDsqtDeqY",(0x1e),5))));
end
end
end
elseif(game:GetService(((OwO[7]("sbDVqXff",(0x3b),5)) .. (OwO[7]("DqDXDfXR",(0x3b),5)) .. (OwO[7]("DtDYstXR",(0x3b),5)) .. (OwO[7]("DRqfDffe",(0x3b),5)) .. (OwO[7]("Dt",(0x3b),5))))):FindFirstChild(((OwO[7]("YfzVzYXqVsbsbcbezWYAYV",(0x62),5))))then
TweenPlayer(
((game:GetService(((OwO[7]("VzsGfsbfYzGRcAYfcV",(0x6c),3)) .. (OwO[7]("ARYsVfAbcRqAfWsz",(0x6c),3))))):FindFirstChild(((OwO[7]("RReDeqDYGzezstsWAesbsD",(0x16),5))))).HumanoidRootPart
.CFrame*CFrame.new(((5+0x174)-0x174),(0x9*0x1+0x1),(0xf5-0xee)));
end
end
end
end);
end
end
end);
GunSwordSection=_UWQCJ.ItemsTab:Section({
Title=((OwO[7]("AVctXWctsfWXsYsqtGqtDAzt",(0x8a),6))),
TextXAlignment=((OwO[7]("tqWcWqWV",(0x87),4)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x425a) end
AutoSuperHumanToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("bRYGWbzYzDtcefYYbARtcGVbeVsXYV",(0x9a),2))),
Value=_G.Settings.Items[((OwO[7]("AcqWqXDD",(0xb9),5)) .. (OwO[7]("eesbqfqf",(0xb9),5)) .. (OwO[7]("DqqzebAR",(0xb9),5)) .. (OwO[7]("qqDeDzDq",(0xb9),5)))],
Callback=function(_w7P)
_G.Settings.Items[((OwO[7]("RXstbbzAcsYqYWXV",(0xed),3)) .. (OwO[7]("YfRWeYXRAqteXWbb",(0xed),3)))]=_w7P;
StopTween(_G.Settings.Items[((OwO[7]("sDfccftWqbAz",(0x2e),3)) .. (OwO[7]("VqfcVXWtebGV",(0x2e),3)) .. (OwO[7]("efVtYzGV",(0x2e),3)))]);
(getgenv()).SaveSetting();
end
});
if(((1020*749+6)%26)==0xc)then end
AutoDeathStepToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("GGbcWDbcDDbAWRXWbeVqfczsGYWs",(0xe3),2))),
Value=_G.Settings.Items[((OwO[7]("ReRGcXRGVDcqsbAesYcqebqAXefbDR",(0x4f),6)))],
Callback=function(_Fqz)
_G.Settings.Items[((OwO[7]("zVWYWstYGcVAzXzRbczAeRYczqYtVs",(0x93),4)))]=_Fqz;
StopTween(_G.Settings.Items[((OwO[7]("tVtbbAtbXezcYXVVYtzcbXRGeVcXGz",(0xb3),6)))]);
(getgenv()).SaveSetting();
end
});
if(((3124*3515+1)%32)==0xb)then end
AutoSharkmanKarateToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("qtzRtcXzVzbA",(0xd7),4)) .. (OwO[7]("qWWqWRXVtzte",(0xd7),4)) .. (OwO[7]("qzzztWYbcs",(0xd7),4))),
Value=_G.Settings.Items[((OwO[7]("bfqRqcXftA",(0x7b),2)) .. (OwO[7]("qbXXqAXstY",(0x7b),2)) .. (OwO[7]("XXfsbqXGfA",(0x7b),2)) .. (OwO[7]("XtqcfzXc",(0x7b),2)))],
Callback=function(_WfZw)
_G.Settings.Items[((OwO[7]("zAVXYbYtzRtARbeWeAGf",(0xb7),6)) .. (OwO[7]("zsYzVcGzYsYXbDezef",(0xb7),6)))]=_WfZw;
StopTween(_G.Settings.Items[((OwO[7]("bYYVYbRWsecfRsGWGVGV",(0x7b),5)) .. (OwO[7]("VYVsWXcVRcGzRzGzGc",(0x7b),5)))]);
(getgenv()).SaveSetting();
end
});
if(((3016*3833+5)%50)>=0x32)then end
AutoElectricClawToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("WYGsVqtRRRGXbVRDGWzVcVRtszfD",(0xb),4))),
Value=_G.Settings.Items[((OwO[7]("fWttbsbttqzYVRRsGG",(0x9f),1)) .. (OwO[7]("WYtbzXbqtqzfVRRRRA",(0x9f),1)))],
Callback=function(DPj)
_G.Settings.Items[((OwO[7]("tDXYfftYVcYczsbfYb",(0x73),1)) .. (OwO[7]("XcXXXAtcVcYszsbzVX",(0x73),1)))]=DPj;
StopTween(_G.Settings.Items[((OwO[7]("XsVzYtYszW",(0xe6),6)) .. (OwO[7]("VfzRVbYbzV",(0xe6),6)) .. (OwO[7]("tXfVVWYfGt",(0xe6),6)) .. (OwO[7]("YVVRYs",(0xe6),6)))]);
(getgenv()).SaveSetting();
end
});
AutoDragonTalonToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("tAbGXbqYtfqVRbfffzXYDfVzeYVf",(0x10),3))),
Value=_G.Settings.Items[((OwO[7]("bGXXXWXGbt",(0x74),2)) .. (OwO[7]("qRXGfzXcbX",(0x74),2)) .. (OwO[7]("qAXDWWzsfV",(0x74),2)) .. (OwO[7]("Xqfz",(0x74),2)))],
Callback=function(vLZA)
_G.Settings.Items[((OwO[7]("fqDfzVzAff",(0xfa),3)) .. (OwO[7]("DcVfXYWAbf",(0xfa),3)) .. (OwO[7]("scXfzbXRDt",(0xfa),3)) .. (OwO[7]("Dsqt",(0xfa),3)))]=vLZA;
StopTween(_G.Settings.Items[((OwO[7]("sVsfARzftDRzAsDVAA",(0x27),3)) .. (OwO[7]("WffGstWeWVGGzYWD",(0x27),3)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xc81b) end
AutoGodHumanToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("sRtqWfDcbctWqGtqbcXetRtDfYYYzb",(0xbd),4))),
Value=_G.Settings.Items[((OwO[7]("ARRfXRVXXcDzYRVfRcbzVRcXfGct",(0x58),3)))],
Callback=function(_rlyZx)
_G.Settings.Items[((OwO[7]("DsDeDVDezGWAtftzVbYqzqYXYfVs",(0x46),1)))]=_rlyZx;
StopTween(_G.Settings.Items[((OwO[7]("RYebWzVtqfcbcfADXscGXsYcWeee",(0x41),3)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x4a68) end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("WVqYqsXYzctRfVWVVqbAWbtfbWte",(0x63),4)))]then
pcall(function()
if(game:GetService(((OwO[7]("eGRfefGDeYRqet",(0xf4),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("stGXWfXqtqtsWsscVeec",(0x61),3))))or
(game:GetService(((OwO[7]("WVfqfffbXqfzfY",(0xc3),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tVWstczcbtbAVWVYRARD",(0x8d),1))))or
(game:GetService(((OwO[7]("AbDcfcfbXzWftz",(0x5e),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ftDDqDXfqDbDWYftfV",(0x51),4))))or
(game:GetService(((OwO[7]("tAXzXYfeXzWqWR",(0xc8),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("RDeYAYqecVAzADAeqc",(0xbb),2))))or
(game:GetService(((OwO[7]("XYWVzAbRbVVbYe",(0x9b),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qWWXcXbsqcqAcAVeecte",(0x81),3))))or
(game:GetService(((OwO[7]("tVfqWqfAtzWstf",(0x82),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("sAqXqtqcDbeRszqYDzXs",(0xb2),5))))or
(game:GetService(((OwO[7]("bVbDbeVYzGVAzR",(0xee),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YcqczsqsYqbAGzqXctDWbzVzYYfb",(0x8f),3))))or
(game:GetService(((OwO[7]("GGcRctcVeRcccz",(0x92),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("AcAtssstDcXGteqtXYXWXDXefcbz",(0x6d),2))))or
(game:GetService(((OwO[7]("bAYzYYVeYzYqYR",(0xf0),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tbtWWAtWzGbcYGVWsqcRGbeeeeAesb",(0x8b),1))))or
(game:GetService(((OwO[7]("fVzzbsVVYYYYGc",(0xac),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("WqXYXtWYWtzVbqbqtbbARcRqGfeYet",(0x76),1))))or
(game:GetService(((OwO[7]("sGDXqbDYXVXWWz",(0x83),2))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AqDcDfDWXeXRfY",(0x39),5))))or
(game:GetService(((OwO[7]("cWcReRAWAcstDY",(0x10),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("efGscccGeAeYcs",(0x8c),5))))or
(game:GetService(((OwO[7]("eXGRRRGVRqRYRc",(0xec),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("WqXcXfXWWeWRtftVYWXAWXWGtf",(0x49),5))))or
(game:GetService(((OwO[7]("ssDAfWfqtAtDbA",(0x65),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("GtYVGeVezXRAeccsAGAXAcsccs",(0x7f),6))))or
(game:GetService(((OwO[7]("tRWWtWfqtGtXtb",(0x85),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bffGWDWsWetXGtVzbfzfbX",(0x81),4))))or
(game:GetService(((OwO[7]("VDWbqcAXfYVszX",(0xaa),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("WVXsWtRcYcezqcefcYbAYf",(0xca),3))))or
(game:GetService(((OwO[7]("WRXXtDWcWXbezG",(0x79),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("XzXqfzftXqDbtcbzbVbRVttD",(0xfd),6))))or
(game:GetService(((OwO[7]("fqWYtcWDbsbRVA",(0x3c),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("ADsbsDqXXbtqqGqDXsfefXbz",(0x6f),2))))or
(game:GetService(((OwO[7]("ReecezcGscARAc",(0x99),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("eRezceAcAYAADXAf",(0x7d),6))))or
(game:GetService(((OwO[7]("YfzeVezYYXVGVA",(0xbd),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("efDGVttcezRAVYtA",(0xb7),3))))then
if(game:GetService(((OwO[7]("qAADsGARAcqAqsDsqt",(0xa7),5)) .. (OwO[7]("AeqGsAAesXqDqcqA",(0xa7),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("qsqRXDfqfcWDWetDbAttVWVYts",(0xfc),6))),((1<2)))==(0x9b-0x9a)then
if(game:GetService(((OwO[7]("DXAfAcsDAfstDs",(0xa6),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("fsXXXefefWWffRWVtYWq",(0x6c),4))))and
((game:GetService(((OwO[7]("AXDfDcqDDfqtXs",(0x36),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("RVeeezebcGczARAzAYqX",(0xb5),2))))).Level.Value>=
(0x2d8-0x148)or(game:GetService(((OwO[7]("csAzsRAADcDYXe",(0x9e),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("fWXDWttbtXbttqztVfbG",(0x2),6))))and
((game:GetService(((OwO[7]("WRtfbztGzYztYV",(0x32),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("DeDVqcXAXGfcfYWctRWX",(0x2a),6))))).Level
.Value>=(0x1d6-0x46)then
(game:GetService(((OwO[7]("sDDfqtXs",(0x99),2)) .. (OwO[7]("sVqXqzqV",(0x99),2)) .. (OwO[7]("sVqDqbqe",(0x99),2)) .. (OwO[7]("DtqXDVqX",(0x99),2)) .. (OwO[7]("qe",(0x99),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("YAYeRWYeRGesetcXRGsVsccf",(0x88),6))));
end
else
VPju:Notify({
Title=((OwO[7]("GGeAcbsbsAsDsYsXseAWAYAc",(0x9b),5))),
Content=((OwO[7]("sAAXAXfRqV",(0x26),4)) .. (OwO[7]("ARcRAqfRDc",(0x26),4)) .. (OwO[7]("czcqAqAYsV",(0x26),4)) .. (OwO[7]("czAWstAc",(0x26),4))),
Icon=((OwO[7]("WGWqtsbY",(0x4f),2))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((OwO[7]("XsRqttfY",(0xcd),3)) .. (OwO[7]("GAGDzteb",(0xcd),3)) .. (OwO[7]("GAesWtVb",(0xcd),3)) .. (OwO[7]("csGDbWAb",(0xcd),3)) .. (OwO[7]("Vb",(0xcd),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("scqRXVtVXXtRtqzVVWzXYWYe",(0x59),1))),((not(0x1==0x0))))==((1+0x1ed)-0x1ed)then
if(game:GetService(((OwO[7]("eDRYeYRbesezeR",(0xfa),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bWbXzGbXfVVYYAYWYqVY",(0xd4),6))))and
((game:GetService(((OwO[7]("ecRbebRfeeeWeV",(0xf7),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YRYYGqYYbsRDcteRcVRD",(0x9d),6))))).Level.Value>=
(0x28a0-0x2710)or(game:GetService(((OwO[7]("tebWtDzcbAVXbs",(0xfa),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("tWfVfqffWWVqbfWztRtt",(0x72),4))))and
((game:GetService(((OwO[7]("fffRWsWXtqtczD",(0x4a),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("RYRzesRzVccAsfAYsbcA",(0x7f),6))))).Level
.Value>=(0x23f0-0x2260)then
(game:GetService(((OwO[7]("AYcRctcAAbAqsVAGsA",(0x15),4)) .. (OwO[7]("czAceqcRccsfsXsY",(0x15),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("qYqDXDXVfVXetRtDfb",(0x25),6)) .. (OwO[7]("qGfXXVWXfGXctYtt",(0x25),6))));
end
else
VPju:Notify({
Title=((OwO[7]("VAYXVGYXYXYeYtVAYDVDVcVq",(0x6d),5))),
Content=((OwO[7]("AtWXWbXA",(0x39),6)) .. (OwO[7]("XGWWfVXV",(0x39),6)) .. (OwO[7]("XbffqRsD",(0x39),6)) .. (OwO[7]("qVAAfstW",(0x39),6)) .. (OwO[7]("fAfetW",(0x39),6))),
Icon=((OwO[7]("DDqYqRqq",(0x5a),6))),
Duration=(0x1e1-0x1dc)
});
end
if(game:GetService(((OwO[7]("qDqqXtXVfGtW",(0x74),2)) .. (OwO[7]("DsfzXcffXRWt",(0x74),2)) .. (OwO[7]("XtXGfzXcfz",(0x74),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("qRXRqsWAtfXY",(0x32),6)) .. (OwO[7]("DtXqXcWXWYtY",(0x32),6)) .. (OwO[7]("XVfDfbWDWV",(0x32),6))),((not(0x1==0x0))))==
(0xc3-0xc2)then
if(game:GetService(((OwO[7]("VtVcYqYWRfGscX",(0xf8),2))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bftftstftsbXzfbRRAYVVzzRVqVfYz",(0x90),4))))and
((game:GetService(((OwO[7]("eRGXcDeceXAesG",(0xf9),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("WDbVtAzVbDbffqYVYWGYGDRDRVeVRe",(0xb0),6))))).Level
.Value>=(0x3520-0x3390)or
(game:GetService(((OwO[7]("WXXRfRXVfqfYfc",(0x6c),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("XDWVfAtVWDWfqqzVzWVYVDYDYVGVYe",(0xd0),6))))and
((game:GetService(((OwO[7]("ARRWtecbAAzYbs",(0xb7),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("etGccYccsYAWAtqceGtXXqfttzttzq",(0x2),1))))).Level
.Value>=((400+0x1d6)-0x1d6)then
(game:GetService(((OwO[7]("VttfqDessG",(0x2),3)) .. (OwO[7]("ctefcDDsAc",(0x2),3)) .. (OwO[7]("DtsXXqcAAG",(0x2),3)) .. (OwO[7]("esGc",(0x2),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("WVWWttYGzAbVYzYsGDGVGfRVebsesR",(0x8e),1))));
end
else
VPju:Notify({
Title=((OwO[7]("bsGbeqbYsfcGAtYeYzDsGYsA",(0xc7),3))),
Content=((OwO[7]("ztYqYYsVefcs",(0xd5),1)) .. (OwO[7]("VcYzWtezGfcs",(0xd5),1)) .. (OwO[7]("VqYcVDRYGYqA",(0xd5),1)) .. (OwO[7]("zVYfYfRYRscR",(0xd5),1))),
Icon=((OwO[7]("GYGDRAeV",(0xf0),2))),
Duration=(0xb4-0xaf)
});
end
if(game:GetService(((OwO[7]("qfVDAsDG",(0x32),3)) .. (OwO[7]("YXYqeszc",(0x32),3)) .. (OwO[7]("YXzAssRc",(0x32),3)) .. (OwO[7]("bfYqcAtc",(0x32),3)) .. (OwO[7]("Rc",(0x32),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("YGbebcGbVWVDYzVRYXYDGReDGeReGR",(0xb6),4))),(((2-1)==0x1)))==((1+0x238)-0x238)then
if(game:GetService(((OwO[7]("WefcfzXGXcfRfc",(0xc1),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("eXGReffcqzGRffVGzXDRqfeRVt",(0xc8),3))))and
((game:GetService(((OwO[7]("GWVcYcVGGfYRYs",(0xce),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ecssYARsRecfDXbWftYzVbDYbb",(0xef),3))))).Level
.Value>=(0x3520-0x3390)or
(game:GetService(((OwO[7]("RWYcGcYGRfGRGs",(0xde),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("cYsbsXXXWeDDDqDsqWXeXqXqts",(0x76),2))))and
((game:GetService(((OwO[7]("fcXbfbXffefWfV",(0x67),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("zXWDtebftztAbezzRsYqzcVcze",(0x91),4))))).Level
.Value>=(0x2a30-0x28a0)then
(game:GetService(((OwO[7]("cGeeebescz",(0x6),4)) .. (OwO[7]("eYeDeXcbce",(0x6),4)) .. (OwO[7]("cYRcezeYcs",(0x6),4)) .. (OwO[7]("etee",(0x6),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("XGfWfGfVfWtztqbXbtzstGYVYczf",(0xe8),6))));
end
else
VPju:Notify({
Title=((OwO[7]("GbGDRfezRceVczccAYscsqAY",(0x7e),6))),
Content=((OwO[7]("eVGeRVqqRbcGeXcVqXGGeV",(0x8a),5)) .. (OwO[7]("GsGVRVesczceqVRXcAeAcs",(0x8a),5))),
Icon=((OwO[7]("VDYzGtGs",(0x9),2))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((OwO[7]("zbzsYtfcXt",(0xd9),3)) .. (OwO[7]("GbAsttzcfX",(0xd9),3)) .. (OwO[7]("sbcAGWXeft",(0xd9),3)) .. (OwO[7]("fczX",(0xd9),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("zWzAVWVXzAYqGRGeGseYGWAXAzRc",(0x9e),6))),((not(0x1==0x0))))==((1+0x50)-0x50)then
if(game:GetService(((OwO[7]("XDtsWzbDbqVqVt",(0x94),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bbbDzbzWbDWtYeGbGzGGeWYs",(0xbe),6))))and
((game:GetService(((OwO[7]("XGzGDRVGWRcRce",(0x40),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("beYRVRVWVsRfsAesRYRqRqGt",(0x77),5))))).Level
.Value>=(0x4a*0x2+0xfc)or
(game:GetService(((OwO[7]("tVtzWsbVzYzYVc",(0x8c),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("seDRqRqWqsDfeAssDYDqDqft",(0x2f),5))))and
((game:GetService(((OwO[7]("VfbGYVYtRGGWRX",(0xc1),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("seDRqRqWqsDfeAssDYDqDqft",(0x2f),5))))).Level
.Value>=(0x3de-0x24e)then
if string.find((game:GetService(((OwO[7]("RfYGeffRtfsRRXzReW",(0x78),3)) .. (OwO[7]("VRAftRGXDRsXteAf",(0x78),3))))).Remotes.CommF_:InvokeServer(
((OwO[7]("XVtbbYYAzYzfzezebfbGbG",(0xdc),5))),(((0x1+0x0)==0x1))),((OwO[7]("XWbqztzRzt",(0x5e),5))))then
VPju:Notify({
Title=((OwO[7]("qesDseAWADAAAfqDDGqXqRqs",(0xa4),5))),
Content=((OwO[7]("RcYqYqsGczefRfeYqfsfescf",(0xe5),4)) .. (OwO[7]("YbGYGcsGcXefRteYRqescecb",(0xe5),4))),
Icon=((OwO[7]("qGqeqGqs",(0x56),4))),
Duration=(0x2*0x2+0x1)
});
else
(game:GetService(((OwO[7]("tcWsWYtXtGbtbetAzX",(0x89),4)) .. (OwO[7]("WRtqWtWsWqbzbbbc",(0x89),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("YtzfVDbsRWRbGcetebssAf",(0xc1),1))));
end
end
else
VPju:Notify({
Title=((OwO[7]("fYfsWeWVbXbzbVzXzbzXzAGb",(0x26),2))),
Content=((OwO[7]("qDttzDWXfVtWzWGftbbXVG",(0x42),2)) .. (OwO[7]("XRXqfRWctqYetttRbGzz",(0x42),2))),
Icon=((OwO[7]("szAqqfqA",(0x3b),1))),
Duration=(0x4*0x1+0x1)
});
end
else
(game:GetService(((OwO[7]("XVtbtDWYWfWV",(0x54),5)) .. (OwO[7]("tzWzWcWqfctf",(0x54),5)) .. (OwO[7]("tcWtWqWAWs",(0x54),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("fYefecfbGqDGAtzAYVsWteWbfs",(0xc6),3))));
end
end);
end
end
end);
if(((1974*3616+3)%29)==0x5)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("AzqXeGeecXDc",(0xcc),2)) .. (OwO[7]("DReWeGcYAbce",(0xcc),2)) .. (OwO[7]("eWeGcWAbsG",(0xcc),2)))]then
if(game:GetService(((OwO[7]("YGGXYARRGeRDGc",(0xbc),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ReGsefGfVYcDAGARAADVAf",(0x7a),6))))or
(game:GetService(((OwO[7]("beYcYzVGVcYRYc",(0x71),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("zWVqVcRcAzYDGbRteXRVAc",(0xe9),2))))or
(game:GetService(((OwO[7]("GbecscsbAzDfqz",(0x1e),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("eWecessGssAccGsqfqfsXctR",(0xc),1))))or
(game:GetService(((OwO[7]("bfVGRVRtcGeWcX",(0xe1),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("ARqWfWXftVWWfqVVbbYbVbRX",(0x65),1))))then
if(game:GetService(((OwO[7]("sVsDseqYDGqADR",(0x5e),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("eWRzeRGRVqAVsXsfsbDDAR",(0x72),6))))and
((game:GetService(((OwO[7]("DGsRstsVARscsz",(0xa2),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ttbteXbtGeYqzAAsseqeee",(0x11),3))))).Level.Value>=(0x207-0x77)then
(game:GetService(((OwO[7]("RcsRsqAD",(0x29),1)) .. (OwO[7]("eXsqADsV",(0x29),1)) .. (OwO[7]("eAsGqAsV",(0x29),1)) .. (OwO[7]("eVADADAz",(0x29),1)) .. (OwO[7]("eA",(0x29),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("RYVRVeebYcRfRXGsRtcWeeebeVeA",(0xd5),4))));
_G.Settings.Main[((OwO[7]("qXqVqAfWfzWeVGWctfWRbfbVbVzbVs",(0x38),2)))]=((OwO[7]("seDRqRqWqsDfeAssDYDqDqft",(0x2f),5)));
end
if(game:GetService(((OwO[7]("XVXDWWfztbtXzt",(0x55),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("sYXczAWtRVqYYGYsRDWWAV",(0x7d),3))))and
((game:GetService(((OwO[7]("XtYVtGfAcDXtDY",(0x1d),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("YtVVYezebXRYefeWezcqRe",(0xa1),6))))).Level.Value>=
((400+0x379)-0x379)then
(game:GetService(((OwO[7]("GDeecWsRAfqGDqqzff",(0x16),1)) .. (OwO[7]("cGRAcVseseqeDRDb",(0x16),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("XYsRsefbDcXfXXqsXtWWfefbfVfA",(0x45),4))));
_G.Settings.Main[((OwO[7]("YqGRRtGsReRzVYcbcDsVADsRDRDcDW",(0x68),6)))]=((OwO[7]("fDqzXcXeXYXsVXtfWRWtWzWc",(0x5e),4)));
end
if(game:GetService(((OwO[7]("DVRbAtDXbqqsfG",(0xe2),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("btfetXWqWAtWGzVYbtztbW",(0x83),4))))and
((game:GetService(((OwO[7]("fDWszzzDYqYqYt",(0xa4),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bRYWRWGfcVeWRqqfARqRqA",(0xe5),1))))).Level.Value<=(0x1b*0xe+0x15)then
_G.Settings.Main[((OwO[7]("XDfGWWfAWRWbqVbtbsVzzsVGYGYeYf",(0xd9),6)))]=((OwO[7]("tezYztGtesVVVAYcGGYDct",(0x1),2)));
end
else
(game:GetService(((OwO[7]("tDteWWWRzfbGYqVzVf",(0x86),1)) .. (OwO[7]("XGXAWVWebebeYRYb",(0x86),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("DAAYARAVARqs",(0x27),5)) .. (OwO[7]("AcAeseAfqXqe",(0x27),5)) .. (OwO[7]("sRAeseAf",(0x27),5))),((OwO[7]("bAVRVzRzYfYYGVRtGRcD",(0xf6),2))),((OwO[7]("tR",(0x67),4))));
end
end
end
end);
if(((1764*1916+1)%46)==0x8)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("eteXcAsbGDDYqs",(0x10),1)) .. (OwO[7]("RfcsezseAXGfsq",(0x10),1)) .. (OwO[7]("GteYeRAqAc",(0x10),1)))]then
(game:GetService(((OwO[7]("eGGGRXcqeq",(0xf8),1)) .. (OwO[7]("RRGARbcVeW",(0xf8),1)) .. (OwO[7]("eRRRGqefeY",(0xf8),1)) .. (OwO[7]("RsGG",(0xf8),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("cGGeGcAtezeXcXcX",(0xf6),4)) .. (OwO[7]("RRRfcReGRAcWebcG",(0xf6),4))));
if string.find((game:GetService(((OwO[7]("cfGsVRbbGfbD",(0x94),3)) .. (OwO[7]("AXWDDRfzRXYs",(0x94),3)) .. (OwO[7]("bssRzzqXRs",(0x94),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("etYzYVef",(0xe1),4)) .. (OwO[7]("YsGRYsGR",(0xe1),4)) .. (OwO[7]("YGGRGfeR",(0xe1),4)) .. (OwO[7]("GbYGGDGX",(0xe1),4)) .. (OwO[7]("GX",(0xe1),4)))),
((OwO[7]("VDYsYWGf",(0xe1),6))))then
if(game:GetService(((OwO[7]("GVVqYqVAGzYsGf",(0xd2),4))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("fzXeqRsYtWWDbVtAtc",(0x13),6))))or
(game:GetService(((OwO[7]("AzDbfefYXbWVtb",(0x5d),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tYtAWDtWWVYfXzWDtf",(0xce),5))))then
TweenPlayer(CFrame.new(-(2604.6958*1.0),(239.432526*1.0),-(10315.1982+0x0),(0.0425701365+0x0),(0x0-0x0),-(0.999093413+0x1-0x1),(0x0-0x0),(0x1bc-0x1bb),
(0x2f1-0x2f1),(0.999093413*1.0),(0x0-0x0),(0.0425701365+0x1-0x1)));
(game:GetService(((OwO[7]("eDcWczAYDf",(0xc5),2)) .. (OwO[7]("ctcRcfAcsX",(0xc5),2)) .. (OwO[7]("cVeAcVcGDX",(0xc5),2)) .. (OwO[7]("AYAA",(0xc5),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("qVAGARqb",(0x34),4)) .. (OwO[7]("sXsAsXsA",(0x34),4)) .. (OwO[7]("AcsAsbqA",(0x34),4)) .. (OwO[7]("sYAcDfst",(0x34),4)) .. (OwO[7]("st",(0x34),4))));
elseif(game:GetService(((OwO[7]("qzqsffXbWtfqbW",(0x66),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("RseYcWsAAeqcDteXtGXYWcWsbczY",(0x17),1))))and
((game:GetService(((OwO[7]("YsGzRRGAeceYAe",(0xde),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("RVGDeGRDcVstXzcDsWAssRszDVfX",(0xa2),2))))).Level
.Value>=(0x16*0x12+0x4)then
else
Ms=((OwO[7]("fRWsWRtcbWVtRzzYzqVfYs",(0x27),2)));
if(game:GetService(((OwO[7]("RDGcGsRRRVRDcWczcG",(0xf1),4))))).Enemies:FindFirstChild(Ms)then
for eXa,_olv in pairs((game:GetService(((OwO[7]("DeRfGbYezqDzfRsqVf",(0xeb),3))))).Enemies:GetChildren())do
if _olv.Name==Ms then
OldCFrameShark=_olv.HumanoidRootPart.CFrame;
repeat
(game:GetService(((OwO[7]("YGGfGWYAGYRccbeXeXAe",(0xdc),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("WGfcfRWzWAWXtbteGtzfbGzfbYbszt",(0x77),4)))]);
_olv.Humanoid.WalkSpeed=(0x346-0x346);
_olv.HumanoidRootPart.Size=Vector3.new((0x29b-0x29a),(0x210-0x20f),(0xb-0xa));
_olv.HumanoidRootPart.CFrame=OldCFrameShark;
TweenPlayer(_olv.HumanoidRootPart.CFrame*CFrame.new((0x2*0x1+0x0),((20+0x1ef)-0x1ef),(0x32e-0x32c)));
Attack();
until not _olv.Parent or _olv.Humanoid.Health<=(0x2be-0x2be)or
_G.Settings.Items[((OwO[7]("tqcDcXbXbfYVtzzztVeb",(0x4f),3)) .. (OwO[7]("VDAXAXXWVWYYfXGYeV",(0x4f),3)))]==((2<1))or
(game:GetService(((OwO[7]("fsWAzWzqYAYDGA",(0xa5),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("tqteteWbbVXYzfVGYR",(0x8a),1))))or
(game:GetService(((OwO[7]("fARXfzzGbsWfYV",(0x8c),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AtqXqeDDqeezARfeXz",(0x34),5))));
end
end
else
TweenPlayer(CFrame.new(-(3570.18652*1.0),(123.328949*1.0),-(11555.9072+0x0),(0.465199202*1.0),
-(1.3857326e-8+0x1-0x1),(0.885206044*1.0),(4.0332897e-9+0x0),(0x3-0x2),(1.35347511e-8+0x0),
-(0.885206044+0x1-0x1),-(2.72606271e-9+0x1-0x1),(0.465199202+0x1-0x1)));
wait((0x16e-0x16b));
end
end
else
(game:GetService(((OwO[7]("fbWVtXzfztzbzzbzbc",(0xdb),5)) .. (OwO[7]("WWfXtbzWbGzVztzb",(0xdb),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("eqetsWsYes",(0x8c),6)) .. (OwO[7]("eGcsAbsbAA",(0x8c),6)) .. (OwO[7]("eGAWceessR",(0x8c),6)) .. (OwO[7]("AYsq",(0x8c),6))));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("tVfqWRtqVt",(0x7b),1)) .. (OwO[7]("tWXVtGtttY",(0x7b),1)) .. (OwO[7]("XzXttDYXXX",(0x7b),1)) .. (OwO[7]("fcXcWe",(0x7b),1)))]then
if(game:GetService(((OwO[7]("fWztzsbXztbfbt",(0xdd),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AAsXszDsqWqWWX",(0x93),2))))or
(game:GetService(((OwO[7]("zVzDYWVzGbGXet",(0x5),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("AesVDfsRDbqbsV",(0x66),6))))or
(game:GetService(((OwO[7]("RAGzRzGWRcRtRY",(0xe8),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("DYseDDADcbXXXqWfWAWbWqtqWf",(0x1b),6))))or
(game:GetService(((OwO[7]("RzRsRRcVeYcceG",(0x9f),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("sAceAVAsAfAGsVDfWRXcDYqYDV",(0x1d),4))))then
if(game:GetService(((OwO[7]("WqtYbctDzszRYA",(0x2c),2))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("VebDYXVcGqRAGD",(0xc3),1))))and
((game:GetService(((OwO[7]("sbDsfqXWfsXYXf",(0x3c),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AVAeAqDYDADAfe",(0x99),2))))).Level.Value>=(0x15*0x13+0x1)then
(game:GetService(((OwO[7]("fRDXcRsW",(0x8),3)) .. (OwO[7]("RGqfsRVf",(0x8),3)) .. (OwO[7]("RGsWeRef",(0x8),3)) .. (OwO[7]("eRqfAGXf",(0x8),3)) .. (OwO[7]("ef",(0x8),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("VetAtsYVzbVXVYzcVWYXYceXYAGAYc",(0xa8),4))));
_G.Settings.Main[((OwO[7]("qqqWqXqAXtqYXcffzeWGfqWGfDWbWe",(0x4e),4)))]=((OwO[7]("RtezsRAAsVDYDffGbDWWtGWVbs",(0x1c),1)));
end
if(game:GetService(((OwO[7]("stfVWGzAXDetcY",(0x4d),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("DGqbqqqYXWfWqb",(0x48),6))))and
((game:GetService(((OwO[7]("AVADAeDYsGDAsR",(0x6e),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("tDtDWsGszeRcqe",(0x51),3))))).Level.Value>=
(0x25d-0xcd)then
(game:GetService(((OwO[7]("qADDDGqf",(0x4a),4)) .. (OwO[7]("DzqXqYDR",(0x4a),4)) .. (OwO[7]("DRDqXzDR",(0x4a),4)) .. (OwO[7]("sqDfqYqV",(0x4a),4)) .. (OwO[7]("DR",(0x4a),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("WDXXXftefGWbWcfqWVtbtqVbbXzXtq",(0x6c),4))));
_G.Settings.Main[((OwO[7]("WzWctfbYbezqRsVXVVzDYVYcYcGReW",(0x3),2)))]=((OwO[7]("YzbqYtVeGGRsGccVDGqGAWAXDt",(0xc2),1)));
end
if(game:GetService(((OwO[7]("XWDcqcDGXfqRqs",(0x4e),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ReeVcfeRcbAbeV",(0x96),6))))and
((game:GetService(((OwO[7]("ceWAsqRXRtAzGb",(0x7e),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("RqcccfcWcecReY",(0x91),5))))).Level.Value<=(0x2e*0x2+0x133)then
_G.Settings.Main[((OwO[7]("GRGqRzeceDAtXfAbAeAWsesqsqDsXV",(0x9f),2)))]=((OwO[7]("VRYzGXYGGtRtYz",(0xc7),6)));
end
else
(game:GetService(((OwO[7]("YsfGGzqfVsDRVbAfDD",(0x34),3)) .. (OwO[7]("XRDzsfsAsRWbeWGs",(0x34),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("ezRVbGzcRsDqstYWfbGz",(0x5e),3))));
end
end
if _G.Settings.Items[((OwO[7]("qzeseqczqX",(0xc7),2)) .. (OwO[7]("efcRcDcDDA",(0xc7),2)) .. (OwO[7]("sWqAAXAfcq",(0xc7),2)) .. (OwO[7]("eAARAz",(0xc7),2)))]then
if(game:GetService(((OwO[7]("AzAsARDVsYDcsG",(0x6f),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AcAAsDYfetVzXz",(0xae),3))))or
(game:GetService(((OwO[7]("DWAtAssXAtsfst",(0xa5),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("fWqXqAXtqYqDXV",(0x53),4))))then
if(game:GetService(((OwO[7]("zXRqGYeXeRAsAf",(0xf2),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qbXXXcXtXDfDXX",(0x3c),6))))or
(game:GetService(((OwO[7]("DXDGqADqXDXeWs",(0x7b),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("XeXDftWctXtXzD",(0x55),2))))and
((game:GetService(((OwO[7]("RWstssAXstAfAt",(0x1d),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("bWbDzRzfzAVAbD",(0xee),6))))).Level.Value>=(0x2710-0x2580)or
((game:GetService(((OwO[7]("AXDfDcqDDfqtXs",(0xb6),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("DADeAYXzcXzqfG",(0xb3),3))))).Level.Value>=
(0x9*0x2c+0x4)then
if _G.Settings.Main[((OwO[7]("zqVbYXRGAeRccfcfsc",(0xd4),1)))]==((2<1))then
repeat
(game:GetService(((OwO[7]("tbfVWWbWtzWsWDbXbcbD",(0x82),4))))).Heartbeat:wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199*1.0)));
until not _G.Settings.Items[((OwO[7]("eWYtYRGtsYcYRzefeG",(0xdf),4)) .. (OwO[7]("VqYVGbGqsYcRRzezRb",(0xdf),4)))]or
((game:GetService(((OwO[7]("YbGXzsqGAzqfRD",(0x64),3))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x2*0x2+0x6);
(game:GetService(((OwO[7]("cVYzbfGqbR",(0x93),3)) .. (OwO[7]("VVDzXfAqze",(0x93),3)) .. (OwO[7]("tVRbcXRDzR",(0x93),3)) .. (OwO[7]("Gqfe",(0x93),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("GXAXsfsDDWDbfYftWGWbWtYXbeYGYc",(0x30),1))),
((OwO[7]("zqGcRtRYeA",(0xe6),1))));
wait((0x20f-0x20d));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*1.0),(336.22631835938*1.0),-(7510.4233398438+0x1-0x1)));
until not _G.Settings.Items[((OwO[7]("fqWDWAteYWXe",(0x4f),5)) .. (OwO[7]("tWtDtcWfWXWV",(0x4f),5)) .. (OwO[7]("tsYcfctRtttG",(0x4f),5)))]or
((game:GetService(((OwO[7]("RXsfscADsfAtss",(0x1e),5))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563+0x0)),(336.22631835938+0x1-0x1),(-(7510.4233398438+0x1-0x1)))).Position).Magnitude<=
(0x5*0x2+0x0);
wait(((1+0x91)-0x91));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496*1.0),-(10131.4199+0x0)));
until not _G.Settings.Items[((OwO[7]("zqVbYXRGAeRGcAeVsz",(0xd4),1)) .. (OwO[7]("VeVtVsRbAeRDcAeWAf",(0xd4),1)))]or
((game:GetService(((OwO[7]("cAzXtzsGWsDffV",(0xec),3))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496*1.0),(-(10131.4199+0x0)))).Position).Magnitude<=((10+0xa9)-0xa9);
wait((0xaf-0xae));
(game:GetService(((OwO[7]("GqczctseAXqqDDqVfX",(0x15),1)) .. (OwO[7]("cRGtcYsRscqsDGDY",(0x15),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("RWcGctGWeGebssAqAesAsfDAAXAGsf",(0x16),5))));
elseif _G.Settings.Main[((OwO[7]("AAtXXWYzXAqsbqzWfV",(0xfd),3)))]==(((0x1+0x0)==0x1))then
_G.Settings.Main[((OwO[7]("DeDAXbWVztXcXsftbD",(0x69),2)))]=(((0x1-0x1)==0x2));
wait((0x33c-0x33b));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496*1.0),-(10131.4199+0x0)));
until not _G.Settings.Items[((OwO[7]("fRWXWVWXVAXA",(0x52),5)) .. (OwO[7]("tbtXtftctDWX",(0x52),5)) .. (OwO[7]("tcYzffWtWstD",(0x52),5)))]or
((game:GetService(((OwO[7]("WAfzWzfWWcWtWY",(0x78),4))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x0)),(330.764496+0x1-0x1),(-(10131.4199+0x0)))).Position).Magnitude<=(0x104-0xfa);
(game:GetService(((OwO[7]("GecXeWetezee",(0x12),5)) .. (OwO[7]("cRefcYecRqcs",(0x12),5)) .. (OwO[7]("cYeYcteGeR",(0x12),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("cRRcGetqqAfqVqbXqXstGWzYzzsVVb",(0xbf),3))),
((OwO[7]("czRRcfezeG",(0x4),4))));
wait(((2+0x2e0)-0x2e0));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*1.0),(336.22631835938+0x0),-(7510.4233398438*1.0)));
until not _G.Settings.Items[((OwO[7]("eRWeeztRqDAX",(0x2b),3)) .. (OwO[7]("VcXqfbbGqqfW",(0x2b),3)) .. (OwO[7]("GetDRzbeecDW",(0x2b),3)))]or
((game:GetService(((OwO[7]("DqRDAADAbeqcfc",(0xe1),3))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563+0x0)),(336.22631835938*1.0),(-(7510.4233398438+0x0)))).Position).Magnitude<=
(0xa*0x1+0x0);
wait((0x367-0x366));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x1-0x1),(330.764496+0x1-0x1),-(10131.4199*1.0)));
until not _G.Settings.Items[((OwO[7]("fGtRbczsXzzsVYRcRW",(0x99),1)) .. (OwO[7]("WstDzVzfXzzcVYRqGV",(0x99),1)))]or
((game:GetService(((OwO[7]("bfbRzszXVqVcGD",(0x1a),2))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x1-0x1)),(330.764496*1.0),(-(10131.4199*1.0)))).Position).Magnitude<=(0x105-0xfb);
wait((0x9-0x8));
(game:GetService(((OwO[7]("zeVYVzzc",(0xee),6)) .. (OwO[7]("VWzGVtYW",(0xee),6)) .. (OwO[7]("VWbeVbVD",(0xee),6)) .. (OwO[7]("zzzGYWYG",(0xee),6)) .. (OwO[7]("VD",(0xee),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("VsGeGVcVRsRDRAefcRcDcDDAcqAeXb",(0xb2),2))));
_G.Settings.Main[((OwO[7]("efqRsXGRtfzeqzqRsfXGWfGRVftRXW",(0xc8),3)))]=((OwO[7]("qqscsfsWsesRAfAVGWsAqXqGDf",(0xa1),5)));
wait((0.1+0x0));
_G.Settings.Main[((OwO[7]("ssDADWqAcXAcDcqzDR",(0xb0),5)))]=((0x0==0x0));
end
end
end
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0x6a1c) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("WqfDfAXebWfctRtGWWtcYXfDtDWWtb",(0xc7),5)))]then
if(game:GetService(((OwO[7]("DDsYDYsbDsDzDR",(0x3a),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("cXWfDAsctAXsqezcVe",(0xb1),3))))or
(game:GetService(((OwO[7]("YDGVGWRqRXebRf",(0xb6),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("tbfqffXDXfbYWGXbtR",(0xc3),5))))or
(game:GetService(((OwO[7]("ReecezcGscARAc",(0x99),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ReRGcXRGVDcqsbAesYcq",(0x7c),6))))or
(game:GetService(((OwO[7]("DAqbqXXsqDfWqq",(0x48),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("AtszAsqzWqDDDRXtXVWD",(0x86),2))))then
if(game:GetService(((OwO[7]("fARXfzzGbsWfYV",(0x8c),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("WWtfcDGqfVGzsXfqAG",(0x13),3))))and
((game:GetService(((OwO[7]("VWbRYRYWRcGtRY",(0xc0),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("fqtAWWzzbWtAbtVYRW",(0x95),1))))).Level.Value>=(0x22*0xd+0x8)then
(game:GetService(((OwO[7]("DbsVsXsRDfDA",(0x32),4)) .. (OwO[7]("szAYscDfqYsc",(0x32),4)) .. (OwO[7]("AYARsqsDDz",(0x32),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("YAbDbfYfzYbDzGbfYzzYbzVs",(0x5f),5))));
_G.Settings.Main[((OwO[7]("DfDcqzDqqAqYARfVWXtGtXtcbcbsbb",(0x6),6)))]=((OwO[7]("bsbcVtbcWfYWGYYsGeYW",(0xc9),6)));
end
if(game:GetService(((OwO[7]("fbzcbcVbYzYfGz",(0xae),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("XDfzXzDWtVtYtDzWtf",(0x8),6))))and
((game:GetService(((OwO[7]("WVfqfffbXqfzfY",(0x43),5))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("cGcqeqGADXDfDGqAsc",(0x5e),6))))).Level.Value>=(0xbf*0x2+0x44)then
(game:GetService(((OwO[7]("zYVtYXVDVb",(0xe5),6)) .. (OwO[7]("zWzAYbVeYz",(0xe5),6)) .. (OwO[7]("bqVRVqYsVz",(0xe5),6)) .. (OwO[7]("VDYR",(0xe5),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("YAsXsVeRWfqzecRDRYbRcDsX",(0xb),3))));
_G.Settings.Main[((OwO[7]("XzXcffWYWetqYsbXbVtDzVzczcVRGW",(0x23),2)))]=((OwO[7]("bzRfGVeDezDXDXsWqAqA",(0xf1),1)));
end
if(game:GetService(((OwO[7]("AXGGtfGGAfbRbW",(0xb8),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("RDeYAYqecVAzADAeqc",(0xbb),2))))and
((game:GetService(((OwO[7]("GYeVsAARAVDbqe",(0x1b),1))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("ADftftXVttVcYWzbbt",(0x66),1))))).Level.Value<=(0xfc9-0xe08)then
_G.Settings.Main[((OwO[7]("VeYbYDYGGzGXzWRqeRAfcRAbsbsVAs",(0x7d),6)))]=((OwO[7]("DReRRccseRbRARqRcc",(0x60),3)));
end
else
(game:GetService(((OwO[7]("tbXVfXtftttbtzWzWc",(0xcb),5)) .. (OwO[7]("XWtXfbtWWGtVtttb",(0xcb),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("fsWbfbtAtsbbzGtYYYYAzW",(0xe7),6))));
end
end
end
end);
if(((2361*3985+3)%67)==0x26)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("VXXsYGbWAzVfbDfG",(0xf3),3)) .. (OwO[7]("GfbARcfYcYWbtDze",(0xf3),3)))]then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YtGsRtGqRbAY",(0xee),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("AzDADsfqfcXt",(0xbb),5))))and
(game:GetService(((OwO[7]("qeXWqDfcXAWXXs",(0x3a),6))))).LocalPlayer.Data.Beli.Value>=(0x24*0x1046+0x18)then
UnEquipWeapon(((OwO[7]("sVsGWsRDYtqV",(0x3d),3))));
wait((0.1+0x0));
(game:GetService(((OwO[7]("cRccefeG",(0x7),1)) .. (OwO[7]("GWcscXcX",(0x7),1)) .. (OwO[7]("GDceGWcX",(0x7),1)) .. (OwO[7]("GbeAcXet",(0x7),1)) .. (OwO[7]("GD",(0x7),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("sDDzszqsqDXzfRqGtGtsft",(0x26),6))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("AADXscseDDDcqqqcqsWV",(0x7f),2))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("WffefAXAfbXcfztXtctR",(0xc5),5))))then
_G.Settings.Main[((OwO[7]("AAsVDXseDYDWcbXfXcWtfcWVtVtGWq",(0x1b),6)))]=((OwO[7]("AYDbqDDDqeDsqYfWfsfY",(0x34),5)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qGXfWfzbfXfqWGWbzz",(0x61),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("GqRGcGDceYcVcqccDA",(0xca),2))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("XtWqWzzDbDbzzc",(0x5b),5))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("fttqtzWDtDtzWc",(0xd3),5))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("sscqceAeAescstWVXXDqDtqRDcqq",(0x1f),4))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("YRzczVYXVVRqRqAbRAecAqsfsYqt",(0xb3),1))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YqYWGVVVbAeteseDcfAceV",(0x95),6))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("DXstqqqAqYqccWAADXDGqf",(0xac),5))))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("VqbAYWVzRWAARtcYeW",(0xc5),1))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tXXcfcfDfcVcbbtXtt",(0x6e),4))))).Level.Value<=(0x1d*0xa+0x9)then
_G.Settings.Main[((OwO[7]("qfqcXzqqXAXYsRWVtXbGbXbczczszb",(0xf6),6)))]=((OwO[7]("tsbbtbffVzVVVsGfVX",(0xd9),6)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("cYAtADAVsfDfAt",(0x79),6))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tVfbWXWYfcWWWe",(0x77),4))))).Level.Value<=(0x702-0x5d7)then
_G.Settings.Main[((OwO[7]("VczXzDbebqzsbtbYXXbeYqYVVbYDVX",(0x62),5)))]=((OwO[7]("DeDDqtXcfXfXtD",(0x75),2)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("beWAWYtYtYbGbXRtVszAzXVVzGVA",(0x8c),4))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("DbqVDqqfqcqWqDesAfDVqVDXXefD",(0xad),5))))).Level.Value<=(0x396-0x26b)then
_G.Settings.Main[((OwO[7]("XtXsfYfffDfRDctGbWzezWzsVsVqVV",(0xe4),6)))]=((OwO[7]("YYVqGRYqRYcbDVRqcteDcecVAYqf",(0xc1),2)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qqzcsbDtRDGYsXRseVzWYD",(0xc5),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("GAcYetsGstsYRVqXsAAAss",(0x1a),5))))).Level.Value<=(0x8a*0x2+0x17)then
_G.Settings.Main[((OwO[7]("WDfzXqttWebGbebVtzzqRDGqRfcceR",(0x75),1)))]=((OwO[7]("YeVsGfVfbYRDeGeReAAVef",(0x9a),6)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YtqRRsXffcVffYVsYf",(0xaa),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("VYbWzWzzzWeWYcVYVe",(0xa5),4))))).Level.Value>=(0xb*0x1b+0x3)and
(game:GetService(((OwO[7]("bbYsVqYWVsYYYf",(0xf4),5))))).LocalPlayer.Data.Beli.Value>=(0xb71b00-0xb28720)then
UnEquipWeapon(((OwO[7]("seqRqtDADYeRAeDVDY",(0x32),5))));
wait((0.1+0x0));
(game:GetService(((OwO[7]("bWVVGVGzczeA",(0xe2),1)) .. (OwO[7]("YfYYRtGsGqcc",(0xe2),1)) .. (OwO[7]("YqYfRYGDcR",(0xe2),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("tftsbGbXbczctsYeYqzz",(0xe4),6))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("bDzYYYeeVVYzYDYeec",(0xb),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("ReYzGzGGGzszeDReRs",(0xd8),4))))).Level.Value>=(0x36a-0x23e)and
(game:GetService(((OwO[7]("bVYqYfYbVqYzYY",(0x73),5))))).LocalPlayer.Data.Beli.Value>=(0x494c1-0xe1)then
UnEquipWeapon(((OwO[7]("DGAcAzAWqzccsbqXqz",(0xa9),5))));
wait((0.1+0x1-0x1));
(game:GetService(((OwO[7]("GeeDADssAsqb",(0x1a),1)) .. (OwO[7]("cRcqscszqYDt",(0x1a),1)) .. (OwO[7]("cYcRsqsVAf",(0x1a),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("XGbGbRVVYeVARqRcRXce",(0xa8),1))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YfYsGGGXGcRcYs",(0xbf),6))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("fqtctftWtetRWY",(0xd1),5))))).Level.Value>=(0x17d-0x51)and
(game:GetService(((OwO[7]("RGGfRfYDRYGqRt",(0xe4),4))))).LocalPlayer.Data.Beli.Value>=(0xeae5*0x2+0x99be6)then
UnEquipWeapon(((OwO[7]("bbReGqDzGGWqeX",(0xb),3))));
wait((0.1+0x0));
(game:GetService(((OwO[7]("RqcYescGAYstDXsDsb",(0x75),6)) .. (OwO[7]("eGctcVsXsVDbAADV",(0x75),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("ebeAczqR",(0xc),1)) .. (OwO[7]("GqeeebsW",(0xc),1)) .. (OwO[7]("GYcYGYsD",(0xc),1)) .. (OwO[7]("RbcGcGse",(0xc),1))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("cbGGcWeRARAWAA",(0x1),1))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("tGqWRcszcAtYeA",(0x7),3))))).Level.Value>=(0x92*0x2+0x8)and
(game:GetService(((OwO[7]("YqGYGteXRfezRW",(0xb5),6))))).LocalPlayer.Data.Beli.Value>=(0x393870-0x2dc6c0)then
UnEquipWeapon(((OwO[7]("cqbbteefDYXscf",(0x1a),3))));
wait((0.1+0x1-0x1));
(game:GetService(((OwO[7]("YWVbzDVYVqYe",(0xc0),4)) .. (OwO[7]("VtzzVRVqGzVR",(0xc0),4)) .. (OwO[7]("zzzYVsVAYt",(0xc0),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("szeYeGDXAWcsAsAs",(0x13),4)) .. (OwO[7]("cVeDsVAzcRAqAfsz",(0x13),4))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("GAeDcYeRstsesVRzqRADsDAGsWAV",(0x99),5))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("fRYXXRWXqRVtcsbfRRefsRYXcRYt",(0xe8),3))))).Level.Value>=(0x3*0x2+0x126)and
(game:GetService(((OwO[7]("AAqzqYDeqzqqqR",(0xb0),5))))).Localplayer.Data.Fragments.Value>=(0x1a*0x39+0x12)then
UnEquipWeapon(((OwO[7]("WXXefttztYtVteYfXzWeteWbtVze",(0x4b),5))));
wait((0.1+0x1-0x1));
(game:GetService(((OwO[7]("fffDfAfW",(0x37),6)) .. (OwO[7]("fRXqfeWR",(0x37),6)) .. (OwO[7]("fRXffcWz",(0x37),6)) .. (OwO[7]("XAXqWRWq",(0x37),6)) .. (OwO[7]("Wz",(0x37),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("efYAGAGq",(0xdf),4)) .. (OwO[7]("YGGVGGRf",(0xdf),4)) .. (OwO[7]("YfGbRcGs",(0xdf),4)) .. (OwO[7]("VAGYYcGD",(0xdf),4))),
((OwO[7]("AetAzftXRYWGtseDXWsV",(0x6d),3))),((OwO[7]("qW",(0x2f),1))));
(game:GetService(((OwO[7]("YeYsGqeR",(0xfd),2)) .. (OwO[7]("YWGARfRW",(0xfd),2)) .. (OwO[7]("YWReRXRV",(0xfd),2)) .. (OwO[7]("YqGAGWGA",(0xfd),2)) .. (OwO[7]("RV",(0xfd),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("cRAXsbct",(0x86),6)) .. (OwO[7]("cYAbAesA",(0x86),6)) .. (OwO[7]("cccfAADt",(0x86),6)) .. (OwO[7]("cesfARDG",(0x86),6))),
((OwO[7]("fVtsWsWDWRWsXtzfzcbX",(0x55),5))),((OwO[7]("bz",(0x7b),1))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("qYDqXRqqfYtbVVfqttWDtetVbYYf",(0x41),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("YXzWbszszsVDVVcRRtGWYVGAYDRW",(0xb2),4))))).Level.Value>=(0x1f0-0xc4)and
(game:GetService(((OwO[7]("sADbDXqsDDXWDq",(0x58),6))))).Localplayer.Data.Fragments.Value>=(0x1e9*0x2+0x20a)then
UnEquipWeapon(((OwO[7]("AsfDXfqWGzDzXsWcRsRqGfqWfzWz",(0xbe),3))));
wait((0.1*1.0));
(game:GetService(((OwO[7]("fceGGYXzbtcffDDsYG",(0xa2),3)) .. (OwO[7]("cRDYWzqWGfzDGDfc",(0xa2),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("DYAWsWsz",(0x25),4)) .. (OwO[7]("cDAAADsY",(0x25),4)) .. (OwO[7]("cYAeDfst",(0x25),4)) .. (OwO[7]("cWAsAfsb",(0x25),4))),
((OwO[7]("qefYftbtfqWztbbftYVA",(0x48),2))),((OwO[7]("Xt",(0xe5),5))));
(game:GetService(((OwO[7]("cRAzsWsXAV",(0x83),6)) .. (OwO[7]("cbcDsVAAsY",(0x83),6)) .. (OwO[7]("cfAcsfsqAY",(0x83),6)) .. (OwO[7]("sXsc",(0x83),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("zWVfVcVb",(0xf6),5)) .. (OwO[7]("YcVqVqVV",(0xf6),5)) .. (OwO[7]("VWVRzGVW",(0xf6),5)) .. (OwO[7]("VYVAYGVt",(0xf6),5))),
((OwO[7]("AzRAcWcfeDcbDbAXsXcq",(0x5),4))),((OwO[7]("se",(0x4f),6))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("beVYVtRtcsYVYAGcRGGDAt",(0xf1),2))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("GfzGVDVsVeYXAtezGfRfGX",(0xc1),4))))).Level.Value>=(0x1518-0x13ec)and
(game:GetService(((OwO[7]("XRffXsWefcWqfA",(0x2b),6))))).LocalPlayer.Data.Beli.Value>=(0x9e9c3*0x2+0x19f33a)then
UnEquipWeapon(((OwO[7]("bbGfGYcDetsfRWDVqbDeXR",(0xf2),1))));
wait((0.1+0x0));
(game:GetService(((OwO[7]("fYXRXtXAfbfqWVfGWA",(0x65),4)) .. (OwO[7]("XzfcqqXRXcWfWXWY",(0x65),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("GRGzReeceYcecVAesGcqDDqtAR",(0x70),6))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("VYGbGXcXseRtRReGczecDX",(0xd4),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("btVXzAGAcVVqYzGbRfGYcA",(0xf8),2))))).Level.Value>=(0x4e*0x2+0x90)and
(game:GetService(((OwO[7]("WXXfXcfDXfftWs",(0xc6),5))))).LocalPlayer.Data.Beli.Value>=(0x2*0x16e360+0x0)then
UnEquipWeapon(((OwO[7]("eWYRGqGDGcRfDbAVeWcWef",(0xe2),4))));
wait((0.1+0x0));
(game:GetService(((OwO[7]("GWeGceeceseWsqAqss",(0x96),5)) .. (OwO[7]("cbRDcDeGcVeXsRsD",(0x96),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("RzeRebetcYcbAGAbAVDqsXscfz",(0xa1),2))));
end
end
end
end
end);
end);
if(((859*1522+2)%48)==0x4)then end
GunSwordSection=_UWQCJ.ItemsTab:Section({
Title=((OwO[7]("AfAWWYsYDVbWfXXszD",(0x7f),6))),
TextXAlignment=((OwO[7]("AGGsffVY",(0x5c),3)))
});
AutoGetSaberToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("bbfGtGVXqWAtcVsqqt",(0x46),1)) .. (OwO[7]("bRWfXzsVfRXRtcWt",(0x46),1))),
Desc=((OwO[7]("sGcqGRqDGebfXeYDYsWAXtWDbYWftX",(0xb5),1))),
Value=_G.Settings.Items[((OwO[7]("qcXqfRWftVYXWGWetXVc",(0x4c),2)))],
Callback=function(_HDNWa)
_G.Settings.Items[((OwO[7]("DDDeqXqGqtARWfWqtRXD",(0x2a),6)))]=_HDNWa;
StopTween(_G.Settings.Items[((OwO[7]("DsDeDVDezGtGtqttWfbz",(0x46),1)))]);
(getgenv()).SaveSetting();
end
});
if(((1725*1105+3)%19)==0x1)then end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("GqcDcAeeDWDAssscstAf",(0x97),5)))]and World1 and game.Players.LocalPlayer.Data.Level.Value>=(0x4d*0x2+0x2e)then
pcall(function()
if(game:GetService(((OwO[7]("ADcfVXVWVtqzfzsYVz",(0xef),3))))).Map.Jungle.Final.Part.Transparency==((0+0x353)-0x353)then
if(game:GetService(((OwO[7]("GfGRcfGGbXDRVXsRVW",(0xe8),3))))).Map.Jungle.QuestPlates.Door.Transparency==(0x33d-0x33d)then
if((CFrame.new((-(1612.55884*1.0)),(36.9774132*1.0),(148.719543+0x1-0x1),(0.37091279*1.0),(3.0717151e-9+0x0),
(-(0.928667724+0x1-0x1)),(3.97099491e-8+0x0),(0xf-0xe),(1.91679348e-8+0x1-0x1),(0.928667724+0x1-0x1),
(-(4.39869794e-8*1.0)),(0.37091279+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x708-0x6a4)then
TweenPlayer((game:GetService(((OwO[7]("qsDVqVDtqAqbqG",(0x49),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
wait((0x12-0x11));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((OwO[7]("DqseAXAbsqsRAYAXAz",(0x22),5))))).Map.Jungle.QuestPlates.Plate1.Button.CFrame;
wait((0x8f-0x8e));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((OwO[7]("VDYYGXYGYAGcGcRzcb",(0xed),2))))).Map.Jungle.QuestPlates.Plate2.Button.CFrame;
wait((0x1d7-0x1d6));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((OwO[7]("tYWbWVtWWqtYbcbDzf",(0x8a),4))))).Map.Jungle.QuestPlates.Plate3.Button.CFrame;
wait((0x24f-0x24e));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((OwO[7]("szfefetXtstfzzbbYq",(0x70),1))))).Map.Jungle.QuestPlates.Plate4.Button.CFrame;
wait(((1+0x135)-0x135));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((OwO[7]("GfGeRtGcGqRDRDeGAY",(0xda),2))))).Map.Jungle.QuestPlates.Plate5.Button.CFrame;
wait((0x2-0x1));
else
TweenPlayer(CFrame.new(-(1612.55884*1.0),(36.9774132+0x1-0x1),(148.719543+0x0),(0.37091279*1.0),(3.0717151e-9+0x0),
-(0.928667724+0x1-0x1),(3.97099491e-8*1.0),(0x5-0x4),(1.91679348e-8+0x0),(0.928667724+0x1-0x1),
-(4.39869794e-8+0x0),(0.37091279+0x1-0x1)));
end
elseif(game:GetService(((OwO[7]("cGezeYctcXcGAAAqsW",(0xb),4))))).Map.Desert.Burn.Part.Transparency==(0x107-0x107)then
if(game:GetService(((OwO[7]("YWfAVYcXXcszXA",(0xf6),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YbYGRXRVGb",(0xc7),6))))or
game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("VeVDGVGAYe",(0xd1),6))))then
EquipWeapon(((OwO[7]("AYDRXcXqtY",(0x5f),1))));
TweenPlayer(CFrame.new((1114.61475+0x1-0x1),(5.04679728+0x1-0x1),(4350.22803+0x1-0x1),-(0.648466587+0x0),
-(1.28799094e-9*1.0),(0.761243105+0x1-0x1),-(5.70652914e-10*1.0),(0xeb-0xea),(1.20584542e-9+0x0),
-(0.761243105+0x1-0x1),(3.47544882e-10+0x1-0x1),-(0.648466587+0x0)));
else
TweenPlayer(CFrame.new(-(1610.00757+0x0),(11.5049858+0x1-0x1),(164.001587+0x0),(0.984807551+0x0),-(0.167722285*1.0),
-(0.0449818149*1.0),(0.17364943+0x0),(0.951244235+0x0),(0.254912198+0x0),(0.0000342372805+0x1-0x1),-(0.258850515*1.0),
(0.965917408+0x1-0x1)));
end
elseif(game:GetService(((OwO[7]("RVebADsYsfsV",(0x1c),5)) .. (OwO[7]("ezczscsqDcAf",(0x1c),5)) .. (OwO[7]("ecctsqsAss",(0x1c),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("Gecfcseb",(0xa3),6)) .. (OwO[7]("esczcXAR",(0xa3),6)) .. (OwO[7]("eXcfcseb",(0xa3),6)) .. (OwO[7]("eAczcXAV",(0xa3),6))),
((OwO[7]("AfcscWsRseDRsA",(0x6e),6))))~=((0+0xd8)-0xd8)then
(game:GetService(((OwO[7]("sRfXzRWW",(0xf8),3)) .. (OwO[7]("zGXftRRf",(0xf8),3)) .. (OwO[7]("zGWWbRzf",(0xf8),3)) .. (OwO[7]("VRXfWGqf",(0xf8),3)) .. (OwO[7]("zf",(0xf8),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("bGtezszDfWqtWbXb",(0xfe),3)) .. (OwO[7]("tGtezsWDYfqtWbXb",(0xfe),3))),((OwO[7]("efGVRbRDeqeY",(0xb),5))));
wait((0.5+0x1-0x1));
EquipWeapon(((OwO[7]("fXfDqz",(0x45),6))));
wait((0.5+0x0));
(game:GetService(((OwO[7]("qDqXDeqt",(0x4c),4)) .. (OwO[7]("DYqWqRDc",(0x4c),4)) .. (OwO[7]("DcqfXYDc",(0x4c),4)) .. (OwO[7]("DfDtqRqG",(0x4c),4)) .. (OwO[7]("Dc",(0x4c),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("tfWVWGVczGbz",(0x91),1)) .. (OwO[7]("fWWXfYbGbWbY",(0x91),1)) .. (OwO[7]("fttftbbR",(0x91),1))),
((OwO[7]("AeDXDeDqAtXGXe",(0x38),5))),(game:GetService(((OwO[7]("stfeXGWzWetXbV",(0x6f),1))))).LocalPlayer.Character.Cup);
wait((0x1f5-0x1f5));
(game:GetService(((OwO[7]("sescsqDWqbXD",(0x98),2)) .. (OwO[7]("ARqfDYDsDzqq",(0x98),2)) .. (OwO[7]("sqDbqfDYqf",(0x98),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("RbAzAzAA",(0x2e),1)) .. (OwO[7]("cfsWsRDR",(0x2e),1)) .. (OwO[7]("RbAzAzqe",(0x2e),1)) .. (OwO[7]("cVsWsRDD",(0x2e),1))),((OwO[7]("eGebRRAXAfsXAt",(0x87),6))));
elseif(game:GetService(((OwO[7]("XtXbXGXcfstY",(0x6f),2)) .. (OwO[7]("qWfefXfVXDWG",(0x6f),2)) .. (OwO[7]("XGXsfefXfe",(0x6f),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("YfzbzAYqVXYz",(0xbd),4)) .. (OwO[7]("bDzWYczDVVYt",(0xbd),4)) .. (OwO[7]("bqVfzGzs",(0xbd),4))),
((OwO[7]("bttftAtAzVtqbz",(0x91),4))))==nil then
(game:GetService(((OwO[7]("AVczRfDqqR",(0x23),3)) .. (OwO[7]("fVWzsfeqDe",(0x23),3)) .. (OwO[7]("bVzbVXqDDR",(0x23),3)) .. (OwO[7]("Dqee",(0x23),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("tDWfWRbAWsbW",(0x8a),4)) .. (OwO[7]("fcfqbGWcttbX",(0x8a),4)) .. (OwO[7]("fAWDWzWe",(0x8a),4))),((OwO[7]("RRRqAWcbAXAfsq",(0xc7),2))));
elseif(game:GetService(((OwO[7]("RqeDceAYAzcc",(0x8e),6)) .. (OwO[7]("cXRGcWcAsbAe",(0x8e),6)) .. (OwO[7]("eeczcGsWsG",(0x8e),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("WAXqfYtefctX",(0x78),4)) .. (OwO[7]("XRXstVfRWfWD",(0x78),4)) .. (OwO[7]("XefAftfG",(0x78),4))),
((OwO[7]("VczRVbVbYDVYVs",(0xb9),4))))==((0+0x278)-0x278)then
if(game:GetService(((OwO[7]("bRtVtGbbbfbRzsVXVt",(0x9c),4))))).Enemies:FindFirstChild(((OwO[7]("tffVfbzttAXGXcXtXfft",(0xc0),5))))or
(game:GetService(((OwO[7]("cbGVRXcfctcbczezec",(0xb),5)) .. (OwO[7]("GWcXRbcWeGcVctcb",(0xb),5))))):FindFirstChild(((OwO[7]("ezGeGXqqRXcAcYcYczcq",(0x8a),5))))then
TweenPlayer(CFrame.new(-(2967.59521+0x1-0x1),-(4.91089821*1.0),(5328.70703*1.0),(0.342208564+0x0),-(0.0227849055+0x0),
(0.939347804+0x0),(0.0251603816+0x0),(0.999569714+0x1-0x1),(0.0150796166+0x0),-(0.939287126+0x1-0x1),(0.0184739735*1.0),
(0.342634559*1.0)));
for rH9,bkA in pairs((game:GetService(((OwO[7]("qzqeqefXfsfftzWbzq",(0x50),1))))).Enemies:GetChildren())do
if bkA.Name==((OwO[7]("VcVYVqYzGWYWbqRecXRY",(0xad),6)))then
if(game:GetService(((OwO[7]("fcsRGYtbDWAftDbsWG",(0xa2),3))))).Enemies:FindFirstChild(
((OwO[7]("YYGWVRcVbtXD",(0x25),3)) .. (OwO[7]("RbbbbAAVqtAA",(0x25),3)) .. (OwO[7]("XWzzVRYWsWfD",(0x25),3)) .. (OwO[7]("sYVWsDRWVXsR",(0x25),3)) .. (OwO[7]("bzGWDs",(0x25),3))))then
if bkA:FindFirstChild(((OwO[7]("cscqAXAGsAsYsVXe",(0xa6),2))))and bkA:FindFirstChild(((OwO[7]("RfttfbWz",(0x5e),3)) .. (OwO[7]("AfYtczbY",(0x5e),3)) .. (OwO[7]("AXftczGb",(0x5e),3)) .. (OwO[7]("AXAWzzeb",(0x5e),3))))and
bkA.Humanoid.Health>((0+0x201)-0x201)then
repeat
(game:GetService(((OwO[7]("WGfGXDXXWtbczeYVYfVX",(0x78),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("AfDeDXDADzqYDzfRzeWXfffXfDXbXV",(0xb5),5)))]);
bkA.Humanoid.WalkSpeed=(0x6e-0x6e);
bkA.HumanoidRootPart.Size=Vector3.new((0x104-0x103),(0x1ef-0x1ee),(0x369-0x368));
TweenPlayer(bkA.HumanoidRootPart.CFrame*Pos);
Attack();
until bkA.Humanoid.Health<=(0x163-0x163)or(not _G.Settings.Items[((OwO[7]("eqeccfcRcbGeDWqXqeAq",(0x69),6)))]);
end
end
if(game:GetService(((OwO[7]("tVWGWWWctt",(0x84),4)) .. (OwO[7]("WzWAfDtWtG",(0x84),4)) .. (OwO[7]("tzfRWtWztc",(0x84),4)) .. (OwO[7]("WfWG",(0x84),4))))):FindFirstChild(((OwO[7]("XWqDXVXAfRXRDVtfbYWD",(0x16),6))))then
TweenPlayer(
((game:GetService(((OwO[7]("qeqDXfftWs",(0x79),2)) .. (OwO[7]("qqXzqsfYfA",(0x79),2)) .. (OwO[7]("XWqGXWXbWA",(0x79),2)) .. (OwO[7]("ftfG",(0x79),2))))):FindFirstChild(((OwO[7]("XtDVqGtqfGXbXsXqftXc",(0x4c),4))))).HumanoidRootPart
.CFrame*Pos);
end
end
end
end
elseif(game:GetService(((OwO[7]("qYXtfXXDXb",(0x45),6)) .. (OwO[7]("qWqAfbXefz",(0x45),6)) .. (OwO[7]("DqXRXqfsXz",(0x45),6)) .. (OwO[7]("XDfR",(0x45),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("qDDYDcfb",(0x94),2)) .. (OwO[7]("scDtqGDq",(0x94),2)) .. (OwO[7]("DGDYDcfb",(0x94),2)) .. (OwO[7]("sADtqGqW",(0x94),2))),
((OwO[7]("WVtqDYzssWYcst",(0x9),3))))==(0x19-0x18)then
(game:GetService(((OwO[7]("RzRRRAeDAG",(0xde),2)) .. (OwO[7]("ReeXRGcWcY",(0xde),2)) .. (OwO[7]("RsRtRsRqAY",(0xde),2)) .. (OwO[7]("eDct",(0xde),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("zYGGGWcfeVetAesG",(0xeb),1)) .. (OwO[7]("zYGGGWGYefetAesq",(0xeb),1))),((OwO[7]("sADGfYXqXRWWWD",(0x64),1))));
wait((0.5+0x1-0x1));
EquipWeapon(((OwO[7]("VGzWzGzGbs",(0xe1),5))));
wait((0.5*1.0));
TweenPlayer(CFrame.new(-(1404.91504+0x1-0x1),(29.9773273+0x0),(3.80598116+0x1-0x1),(0.876514494*1.0),(5.66906877e-9+0x1-0x1),
(0.481375456*1.0),(2.53851997e-8+0x1-0x1),(0x17f-0x17e),-(5.79995607e-8+0x0),-(0.481375456+0x1-0x1),(6.30572643e-8*1.0),
(0.876514494*1.0)));
end
elseif(game:GetService(((OwO[7]("VsYVYqYYYcGeGeRbct",(0xee),2))))).Enemies:FindFirstChild(((OwO[7]("tAWfAYfcWXVVcqVqGzYGqqbf",(0x8b),3))))or
(game:GetService(((OwO[7]("sXfeXAfzfqfX",(0xbd),5)) .. (OwO[7]("DtXcfRfsWzXY",(0xbd),5)) .. (OwO[7]("DsXsfsfDft",(0xbd),5))))):FindFirstChild(((OwO[7]("zcVbYGYbYtessRGDeWeAcbAR",(0xdc),2))))then
for _yK5r,_X31 in pairs((game:GetService(((OwO[7]("bzeRtscXYbYRYAffXV",(0x8c),3))))).Enemies:GetChildren())do
if _X31:FindFirstChild(((OwO[7]("bRbcbAzbVGVtVWRV",(0x1a),2))))and _X31:FindFirstChild(((OwO[7]("VsVGVYRc",(0x15),2)) .. (OwO[7]("VeVAVsYz",(0x15),2)) .. (OwO[7]("zeVVVsRf",(0x15),2)) .. (OwO[7]("zeVtYcRt",(0x15),2))))and _X31.Humanoid.Health>
(0x1dc-0x1dc)then
if _X31.Name==((OwO[7]("AqsVsWDVqYAscfXAXGXDfVff",(0x39),6)))then
repeat
(game:GetService(((OwO[7]("WffttYfqzebXztYfVGRc",(0x7f),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("RfRYRsctcVAcXRAAsWAeDWDYDYqzXD",(0x97),2)))]);
TweenPlayer(_X31.HumanoidRootPart.CFrame*Pos);
_X31.HumanoidRootPart.Size=Vector3.new((0x1e-0x1d),(0x347-0x346),(0x2a-0x29));
_X31.HumanoidRootPart.Transparency=(0x144-0x143);
_X31.Humanoid.JumpPower=(0x15d-0x15d);
_X31.Humanoid.WalkSpeed=((0+0x2d6)-0x2d6);
PosMon=_X31.HumanoidRootPart.CFrame;
MonFarm=_X31.Name;
Attack();
until _X31.Humanoid.Health<=(0x25-0x25)or(not _G.Settings.Items[((OwO[7]("DssAsWAAGXADqcqzqfDt",(0xa8),5)))]);
if _X31.Humanoid.Health<=(0x240-0x240)then
(game:GetService(((OwO[7]("YXYXYGRYGYGW",(0xd0),1)) .. (OwO[7]("btVfVsRqcsRz",(0xd0),1)) .. (OwO[7]("bsVYVRRAGc",(0xd0),1))))).Remotes.CommF_:InvokeServer(
((OwO[7]("GAeccRGWezeG",(0x10),5)) .. (OwO[7]("eqesGVefcqee",(0x10),5)) .. (OwO[7]("eDcAezeX",(0x10),5))),((OwO[7]("bRbebDzAYVVeYtYAYGRc",(0xd),2))));
end
end
end
end
end
end);
end
end
end);
AutoBuddySwordToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("AqRseYDzYRbDtfbW",(0xcb),1)) .. (OwO[7]("RXqqctRYcfRtcseG",(0xcb),1)) .. (OwO[7]("zDtezDYYRARbcs",(0xcb),1))),
Desc=((OwO[7]("WYteXWYtXstARfqcqWeRqGceAXeAcc",(0x30),1))),
Value=_G.Settings.Items[((OwO[7]("tfzqcsWGbsXcGeYe",(0x91),3)) .. (OwO[7]("tfWqVqzsGDbDbeWG",(0x91),3)))],
Callback=function(zKdSa)
_G.Settings.Items[((OwO[7]("XqqctfsWtbWz",(0xce),3)) .. (OwO[7]("fDqczXstWzVV",(0xce),3)) .. (OwO[7]("GfcWRzbV",(0xce),3)))]=zKdSa;
StopTween(_G.Settings.Items[((OwO[7]("GVeXYVzsczAtAseW",(0x96),6)) .. (OwO[7]("GVRsetcbRRVqsfAz",(0x96),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("tqbfbYGW",(0x35),2)) .. (OwO[7]("bebXYeet",(0x35),2)) .. (OwO[7]("zcRzbtzq",(0x35),2)) .. (OwO[7]("bebtbsbA",(0x35),2)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("WbDfWeeVtfssqYAtDq",(0x65),3))))).Enemies:FindFirstChild(((OwO[7]("AYeDeRcbqDsWctAGAsAR",(0x6),4))))then
for ZsO,MKy in pairs((game:GetService(((OwO[7]("VGzzzYVtVXVGYAYqGW",(0xbb),4))))).Enemies:GetChildren())do
if MKy.Name==((OwO[7]("WDXftGWtfRYsVeYYVXRV",(0x85),1)))then
if MKy:FindFirstChild(((OwO[7]("GVGGGRRfezeXRqst",(0xdd),2))))and MKy:FindFirstChild(((OwO[7]("qbAAscsWsDAWAtAt",(0xa0),5)) .. (OwO[7]("DDsVsRAYDXAAsGst",(0xa0),5))))and
MKy.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((OwO[7]("GeRtRbGDRResAVcWcWsA",(0xca),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("cqARstAsseszeYqbqDfVXDfRWRWcWW",(0x28),6)))]);
MKy.Humanoid.WalkSpeed=(0x0-0x0);
MKy.HumanoidRootPart.Size=Vector3.new((0x1ce-0x1cd),(0x1e-0x1d),(0x1d4-0x1d3));
TweenPlayer(MKy.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("GRRYefYV",(0xc2),6)) .. (OwO[7]("YDRGVDzz",(0xc2),6)) .. (OwO[7]("VsbtezRR",(0xc2),6)) .. (OwO[7]("YDRzRceA",(0xc2),6)))]or(not MKy.Parent)or MKy.Humanoid.Health<=
(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("GqcAcecVctcReqetDbRVscseAGsesA",(0x90),5)))]);
TweenPlayer(CFrame.new(-(731.2034301757812+0x0),(381.5658874511719+0x0),-(11198.4951171875+0x1-0x1)));
end
end);
end
end
end);
if(((785*4086+5)%73)>=0x49)then end
function CheckItemCount(_u54jG,N3H)
for _OZe,_Ikh in next,game.ReplicatedStorage.Remotes.CommF_:InvokeServer(((OwO[7]("bfbVzbzbYbVfYfYqYeVbYeYA",(0xeb),5))))do
if _Ikh.Name==_u54jG and _Ikh.Count>=N3H then
return((1<2));
end
end
return(((0x1-0x1)==0x2));
end
if OwO[6](OwO[10][1])~=2307926948 then error(0xc15e) end
function DetectChest()
local _RKKnx=math.huge;
if OwO[6](OwO[10][2])~=4189519857 then error(0x211e) end
local _gFXoP;
for cqBdc,OgNi9 in pairs(game.Workspace:GetChildren())do
if string.match(OgNi9.Name,((OwO[7]("XzXsXGfbqG",(0x42),6))))then
local lybnp=(OgNi9.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if OwO[6](OwO[10][3])~=1397065489 then error(0x8060) end
if lybnp<_RKKnx then
_RKKnx=lybnp;
_gFXoP=OgNi9;
end
end
end
if(((1557*3610+4)%68)==0x1a)then end
if not _gFXoP then
for _iboq6,_zJ3kK in next,(game:GetService(((OwO[7]("DVstszDfsDDVqeqsXX",(0x39),4))))).Map:GetDescendants()do
if _zJ3kK:IsA(((OwO[7]("sDDeqeqf",(0x37),5))))and string.find(_zJ3kK.Name,((OwO[7]("bDtXztGztz",(0xfe),3))))then
local F4xQ=(_zJ3kK.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if F4xQ<_RKKnx then
_RKKnx=F4xQ;
if OwO[6](OwO[10][4])~=1392458129 then error(0x1621) end
_gFXoP=_zJ3kK;
end
end
end
end
return _gFXoP;
end
if(((3524*3329+2)%20)>=0x14)then end
local PL8={};
if OwO[6](OwO[10][1])~=2307926948 then error(0xe658) end
function DetectPartSpawnMob(_p2k)
local jIhO;
if OwO[6](OwO[10][2])~=4189519857 then error(0xe252) end
if string.find(_p2k,((OwO[7]("fAtcVb",(0x56),5))))then
jIhO=_p2k:gsub(((OwO[7]("sWAeRAezRXAsAXqGcDqAqfef",(0x5),5))),"");
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x9d9b) end
for nZZX,_ZjEX4 in pairs((game:GetService(((OwO[7]("AqYRftcAbVRfqeVztA",(0xb6),3)))))._WorldOrigin.EnemySpawns:GetChildren())do
local _fTv;
if string.find(_ZjEX4.Name,((OwO[7]("WefzbD",(0x4b),5))))then
_fTv=_ZjEX4.Name:gsub(((OwO[7]("YGYXWWXtteVYVVVVWbfVfqbY",(0x52),5))),"");
end
if OwO[6](OwO[10][4])~=1392458129 then error(0x8b20) end
if _ZjEX4:IsA(((OwO[7]("zbDRRqbf",(0xbb),3))))and(_fTv and _fTv==_p2k or _p2k==_ZjEX4.Name or jIhO and _ZjEX4.Name==jIhO)then
return _ZjEX4;
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x6067) end
for jfbQw,Gry70 in pairs(getnilinstances())do
local _MMLym;
if(((3327*729+6)%92)>=0x5c)then end
if string.find(Gry70.Name,((OwO[7]("cAXsDA",(0x57),6))))then
_MMLym=Gry70.Name:gsub(((OwO[7]("qRcYAVXGsWsVDstDfsbeXGXA",(0xb),6))),"");
end
if OwO[6](OwO[10][2])~=4189519857 then error(0xc0fa) end
if Gry70:IsA(((OwO[7]("bYzXVGGX",(0x28),2))))and(_MMLym and _MMLym==_p2k or _p2k==Gry70.Name or jIhO and Gry70.Name==jIhO)then
return Gry70;
end
end
end
function TeleportSpawnMob(Wl2A9,_G8uI)
if typeof(Wl2A9)==((OwO[7]("GARbRXGtGR",(0x82),5)))then
if#PL8>=(0x29d-0x299)then
PL8={};
return;
end
local _tIEBh;
if(((343*613+5)%92)==0x3a)then end
for G2q9,_qAA in next,Wl2A9 do
if not table.find(PL8,_qAA)then
_tIEBh=DetectPartSpawnMob(_qAA);
repeat
if(((1920*3836+5)%75)==0x2c)then end
task.wait();
TweenPlayer(_tIEBh.CFrame*CFrame.new((0x1ba-0x1ba),((60+0x316)-0x316),(0x1d3-0x1d3)));
until(_tIEBh.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xed8-0xe74)or DetectMob(Wl2A9)or
(not _G8uI);
end
end
else
GetPart=DetectPartSpawnMob(Wl2A9);
if OwO[6](OwO[10][3])~=1397065489 then error(0x7e29) end
TweenPlayer(GetPart.CFrame*CFrame.new((0x2a9-0x2a9),(0xc3-0x87),((0+0x283)-0x283)));
end
end
if(((822*2330+5)%68)==0x2a)then end
function DetectMob(DUMk)
if OwO[6](OwO[10][4])~=1392458129 then error(0x173d) end
local _jliF=math.huge;
if(((472*1132+5)%67)==0xe)then end
local ZWZq;
if OwO[6](OwO[10][1])~=2307926948 then error(0x516b) end
for _WTjjO,mck22 in pairs(game.Workspace.Enemies:GetChildren())do
local WCbg2=mck22.Name:gsub(((OwO[7]("cVcVDXAfqAeRebebfezXzsXz",(0xb3),5))),"");
if(typeof(DUMk)==((OwO[7]("YDRzzGcqRt",(0x2b),3)))and(table.find(DUMk,mck22.Name)or table.find(DUMk,WCbg2))or
(mck22.Name==DUMk or DUMk==WCbg2))and mck22:IsA(((OwO[7]("AVVzWXVqfG",(0x33),3))))and mck22:FindFirstChild(((OwO[7]("zRDsWfszRRtsfXWY",(0x5c),3))))and mck22.Humanoid.Health>
(0x213-0x213)and mck22:FindFirstChild(((OwO[7]("eXRXGqcDcWcV",(0x8a),5)) .. (OwO[7]("GfGfcXcXctes",(0x8a),5)) .. (OwO[7]("cGGbRXec",(0x8a),5))))then
local TZ8=(mck22.HumanoidRootPart.Position-
(game:GetService(((OwO[7]("zXWGDfAGffVRzW",(0xa8),3))))).LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if(((3482*2598+4)%94)>=0x5e)then end
if TZ8<_jliF then
_jliF=TZ8;
ZWZq=mck22;
end
end
end
return ZWZq;
end
if(((805*487+5)%71)>=0x47)then end
function DetectRequestSoulGuitar()
if OwO[6](OwO[10][2])~=4189519857 then error(0x646b) end
local RGuo={};
if OwO[6](OwO[10][3])~=1397065489 then error(0x1068) end
local _ruskK;
local _DGbsm;
if not CheckItemCount(((OwO[7]("AeDfXfXYWcWWWXbYbe",(0x63),1))),(0xa*0x2+0xe6))then
RGuo={((OwO[7]("YbVbVGVVccRA",(0xc3),4)) .. (OwO[7]("VWVRVVVDYeYW",(0xc3),4)) .. (OwO[7]("VteAYVGeVzcW",(0xc3),4)) .. (OwO[7]("eYRcRqefecGt",(0xc3),4))),((OwO[7]("YRYfRRstGeRGeXcA",(0xe9),2)) .. (OwO[7]("VGRRRfstRVGqeYRG",(0xe9),2)) .. (OwO[7]("GGcAAtAYsXDGDf",(0xe9),2))),((OwO[7]("WDfDWWWXYzbc",(0x7d),4)) .. (OwO[7]("fcWXWWWstXWG",(0x7d),4)) .. (OwO[7]("VfWctqfeVYYe",(0x7d),4)) .. (OwO[7]("zXztzRzctG",(0x7d),4))),
((OwO[7]("cqeqctcfXV",(0xe),4)) .. (OwO[7]("AseRczcGcG",(0xe),4)) .. (OwO[7]("escWeeXfAc",(0xe),4)) .. (OwO[7]("AVefDDXfqz",(0xe),4)) .. (OwO[7]("DXDXDYAb",(0xe),4)))};
_ruskK=(0xa*0x1a7a5e92+0x3);
_DGbsm=((OwO[7]("qqDAqXqWfWXVfRWWWVbzzeVDVXYfRb",(0x47),1)));
elseif not CheckItemCount(((OwO[7]("fAqbqeXGqq",(0x5a),4))),(0x21*0xf+0x5))then
RGuo={((OwO[7]("zqzXWVYsGeRXGARGGD",(0xbb),6)) .. (OwO[7]("bXzGWVYsGYRzGqRqef",(0xbb),6)) .. (OwO[7]("zetcbVzfzWbeVfcW",(0xbb),6))),((OwO[7]("DRsRXRVRWRYc",(0xc0),3)) .. (OwO[7]("cRVGXRGeYsXR",(0xc0),3)) .. (OwO[7]("YsssRGYcAets",(0xc0),3)) .. (OwO[7]("DeeARAYAfA",(0xc0),3))),((OwO[7]("AeDtWzWtefADGsbR",(0x72),3)) .. (OwO[7]("eczbzfRtefGqAsYc",(0x72),3)) .. (OwO[7]("ceDWzXAVfbecqRDe",(0x72),3))),
((OwO[7]("ezGYeGeccW",(0xfd),1)) .. (OwO[7]("GVGscqDDGA",(0xfd),1)) .. (OwO[7]("GXGzcVcYDf",(0xfd),1)) .. (OwO[7]("eDebesDXDf",(0xfd),1)) .. (OwO[7]("AYsGDDqDRA",(0xfd),1)))};
_ruskK=(0x1bc053031-0x11e);
if(((31*736+1)%35)>=0x23)then end
_DGbsm=((OwO[7]("zVVtYqYbGWYGRbGeeq",(0xf5),2)));
end
if OwO[6](OwO[10][4])~=1392458129 then error(0x4410) end
return RGuo,_ruskK,_DGbsm;
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x8483) end
local t2kP=(game:GetService(((OwO[7]("DYDGDADqXffc",(0x8b),2)) .. (OwO[7]("sVqDqbqeqWXA",(0x8b),2)) .. (OwO[7]("DAqfqDqbqD",(0x8b),2))))).Remotes.CommF_;
function GuitarPuzzleProgress()
if(((1578*3556+4)%31)>=0x1f)then end
if not t2kP:InvokeServer(((OwO[7]("bcGeRcRf",(0xe6),1)) .. (OwO[7]("VsGseWRX",(0xe6),1)) .. (OwO[7]("YVGzRDGX",(0xe6),1)) .. (OwO[7]("zAGsRsGW",(0xe6),1)) .. (OwO[7]("YDReGfRV",(0xe6),1))),((OwO[7]("YqGXGcRYYc",(0xbf),6))))then
if game.Lighting.Sky.MoonTextureId==((OwO[7]("bzbezsRRzVVVYXGfYcYqAeGGGqRVDzDADGcRcAAtsV",(0xba),2)) .. (OwO[7]("GfGVGAGDReebetctctcGccRcRsADDzeYcscVcssVXq",(0xba),2)))and
(game.Lighting.ClockTime>(0x1d0-0x1c0)or game.Lighting.ClockTime<(0x4*0x1+0x1))then
if(game:GetService(((OwO[7]("YzYeWDXbcGXqDf",(0x1b),3))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8654.314453125+0x0),
(140.9499053955078*1.0),(6167.5283203125+0x0)))>((50+0x1d9)-0x1d9)then
TweenPlayer(CFrame.new(-(8654.314453125+0x1-0x1),(140.9499053955078*1.0),(6167.5283203125+0x1-0x1)));
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x32d8) end
t2kP:InvokeServer(((OwO[7]("qYqffYfqtRtAtVzebVYDbcYYRfGReD",(0x62),1))),(0x32-0x30));
if(((1035*2740+1)%12)>=0xc)then end
t2kP:InvokeServer(((OwO[7]("VXzeYXVXYVVsYfYcGfGqcbGGRDReRR",(0xc3),4))),((2+0x307)-0x307),((1<2)));
if(((3879*3572+1)%51)==0x1)then end
task.wait((0xa-0x9));
else
if OwO[6](OwO[10][3])~=1397065489 then error(0x65ba) end
VPju:Notify({
Title=((OwO[7]("fzbWDtYfDfGDDqzAVsqcGcse",(0xc1),3))),
Content=((OwO[7]("bAVDGDsccDGXRDGtAAebGRGAGD",(0x7c),5))),
Icon=((OwO[7]("XzzbtYfV",(0xcf),3))),
Duration=(0xb4-0xaf)
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x970a) end
Hop();
end
else
if OwO[6](OwO[10][1])~=2307926948 then error(0x6268) end
if(game:GetService(((OwO[7]("RRcWWeqbzAqYfs",(0xe7),3))))).LocalPlayer.PlayerGui.Main.Dialogue.Visible then
game.VirtualUser:Button1Down(Vector2.new((0x252-0x252),(0x212-0x212)));
game.VirtualUser:Button1Down(Vector2.new(((0+0x3c)-0x3c),(0x236-0x236)));
end
if not(t2kP:InvokeServer(((OwO[7]("zcVAYqVY",(0xf0),5)) .. (OwO[7]("YsVcbVVV",(0xf0),5)) .. (OwO[7]("VVVtYeYV",(0xf0),5)) .. (OwO[7]("bAVcYRYb",(0xf0),5)) .. (OwO[7]("VDYAVzVX",(0xf0),5))),((OwO[7]("GsGDRRezGR",(0xb1),6))))).Swamp then
if((CFrame.new((-(10171.7607421875+0x0)),(138.62667846679688+0x0),(6008.0654296875+0x1-0x1))).Position-
(game:GetService(((OwO[7]("ftRVVGzAbDWtYY",(0x8d),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((100+0x2c0)-0x2c0)then
toTarget((game:GetService(((OwO[7]("bAYzYYVeYzYqYR",(0xf0),5))))).LocalPlayer.Character.HumanoidRootPart.Position,
(CFrame.new(-(10171.7607421875+0x1-0x1),(138.62667846679688*1.0),(6008.0654296875*1.0))).Position,
CFrame.new(-(10171.7607421875+0x1-0x1),(138.62667846679688+0x1-0x1)+(0x9*0x2+0x2),(6008.0654296875+0x1-0x1)));
elseif CountZombie()==((6+0x198)-0x198)then
for _bvG,NIqZ in pairs(game.workspace.Enemies:GetChildren())do
if NIqZ.Name==((OwO[7]("RzefRceqst",(0xd9),2)) .. (OwO[7]("RVRccYqGcG",(0xd9),2)) .. (OwO[7]("eGDeeAeqcs",(0xd9),2)) .. (OwO[7]("sfDeDteWst",(0xd9),2)) .. (OwO[7]("esDfDGDq",(0xd9),2)))and NIqZ:FindFirstChild(((OwO[7]("bVYDVzVbVARXRzRs",(0x77),5)) .. (OwO[7]("zAVbVYYfzWRDGDGs",(0x77),5))))and
NIqZ:FindFirstChild(((OwO[7]("fRqfqDXqXYXcfVWX",(0x5d),4))))and NIqZ.Humanoid.Health>((0+0x104)-0x104)then
repeat
if OwO[6](OwO[10][2])~=4189519857 then error(0x2827) end
task.wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("betstcbYbDbWzVzAezYtVeYtVRVqYz",(0x99),4)))]);
AutoHaki();
NIqZ.HumanoidRootPart.Size=Vector3.new((0x17-0x16),(0x6c-0x6b),((1+0x2ed)-0x2ed));
if OwO[6](OwO[10][3])~=1397065489 then error(0x259b) end
PosMon=NIqZ.HumanoidRootPart.CFrame;
if OwO[6](OwO[10][4])~=1392458129 then error(0x2d96) end
MonFarm=NIqZ.Name;
TweenPlayer(NIqZ.HumanoidRootPart.CFrame*Pos);
if OwO[6](OwO[10][1])~=2307926948 then error(0xbb02) end
Attack();
until NIqZ.Humanoid.Health<=(0x0-0x0)or(not NIqZ.Parent);
end
end
end
return;
elseif not(t2kP:InvokeServer(((OwO[7]("zRtDzVbezAzYGA",(0x25),2)) .. (OwO[7]("tYVXzWzWbczWzD",(0x25),2)) .. (OwO[7]("tsbbzRztVzVb",(0x25),2))),((OwO[7]("VWYzDbeYeb",(0x6f),3))))).Gravestones then
if(game:GetService(((OwO[7]("XtWezGzzYeVXYV",(0x9f),1))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8761.4765625+0x0),
(142.10487365722656*1.0),(6086.07861328125+0x1-0x1)))>(0x18*0x2+0x2)then
TweenPlayer(CFrame.new(-(8761.4765625*1.0),(142.10487365722656+0x0),(6086.07861328125+0x1-0x1)));
else
if(((1792*951+3)%46)>=0x2e)then end
local MnV={game.workspace.Map[((OwO[7]("AVDeqsDcqVfefGzRtzfWXtfRXVXW",(0xb7),5)))].Placard1.Right.ClickDetector,
game.workspace.Map[((OwO[7]("czRfRVcGcssRAcGWsVDRXGfeXstf",(0xf5),1)))].Placard2.Right.ClickDetector,
game.workspace.Map[((OwO[7]("tcseGAbstqDAGzYXctstezezcYsb",(0xaf),3)))].Placard3.Left.ClickDetector,
game.workspace.Map[((OwO[7]("DGDGDYDqXGWszYfeWXfGWzWzbXVX",(0x50),2)))].Placard4.Right.ClickDetector,
game.workspace.Map[((OwO[7]("teXDfRXYfWXVXbYsfRtVWYWzWWWD",(0x45),5)))].Placard5.Left.ClickDetector,
game.workspace.Map[((OwO[7]("XqfqtXtGWqfeXXbszYVqYWGWYYVY",(0xd8),6)))].Placard6.Left.ClickDetector,
game.workspace.Map[((OwO[7]("eWcAezesAWAAqGeqAffbfcWqWWWb",(0x8),1)))].Placard7.Left.ClickDetector};
for mla,nwIR in pairs(MnV)do
fireclickdetector(nwIR);
end
end
elseif not(t2kP:InvokeServer(((OwO[7]("AGtsRXRY",(0x1c),3)) .. (OwO[7]("sGeDDXqz",(0x1c),3)) .. (OwO[7]("sRVsVXbb",(0x1c),3)) .. (OwO[7]("qRzsDXDV",(0x1c),3)) .. (OwO[7]("cGRARfAb",(0x1c),3))),((OwO[7]("bWzfzVzeGV",(0x2f),2))))).Ghost then
if(game:GetService(((OwO[7]("tebWtDzcbAVXbs",(0xfa),6))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9755.6591796875+0x1-0x1),
(271.0661315917969*1.0),(6290.61474609375*1.0)))>(0x3e8-0x3b6)then
TweenPlayer(CFrame.new(-(9755.6591796875*1.0),(271.0661315917969+0x1-0x1),(6290.61474609375+0x0)));
end
t2kP:InvokeServer(((OwO[7]("AYXGftXt",(0x3e),5)) .. (OwO[7]("DfXqWeXW",(0x3e),5)) .. (OwO[7]("qeXYfVfW",(0x3e),5)) .. (OwO[7]("sXXqfzfX",(0x3e),5)) .. (OwO[7]("qWfGXRXb",(0x3e),5))),((OwO[7]("VzVsYGGVeD",(0x3),2))));
if(((1305*2797+2)%50)==0x2e)then end
task.wait(((3+0x20f)-0x20f));
elseif not(t2kP:InvokeServer(((OwO[7]("VfzVbRVRYcVzbbVbYbYf",(0xeb),5)) .. (OwO[7]("bebVYXVqYzYXVVYbYsYG",(0xeb),5))),((OwO[7]("GtscAtqeDY",(0x32),1))))).Trophies then
if(game:GetService(((OwO[7]("RWstssAXstAfAt",(0x1d),5))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9530.0126953125*1.0),
(6.104853630065918+0x0),(6054.83349609375+0x0)))>((50+0xcb)-0xcb)then
TweenPlayer(CFrame.new(-(9530.0126953125*1.0),(6.104853630065918*1.0),(6054.83349609375*1.0)));
end
local GcgI=game.workspace.Map[((OwO[7]("cGGARqGRRXGbceqcRccbefcceXeA",(0x86),5)))].Tablet;
for km3YM,_XsnwR in pairs(BlankTablets)do
local NKu=GcgI[_XsnwR];
if NKu.Line.Position.X~=(0x0-0x0)then
repeat
task.wait();
if(((865*2780+6)%23)==0x15)then end
fireclickdetector(NKu.ClickDetector);
until NKu.Line.Position.X==((0+0x1ec)-0x1ec);
end
end
for hkOGN,EuIJT in pairs(Trophy)do
local _otJ=game.workspace.Map[((OwO[7]("DzDzDbDAXzWezbfYfsfzWWWWtszs",(0x53),2)))].Trophies.Quest[EuIJT].Handle.CFrame;
_otJ=tostring(_otJ);
if OwO[6](OwO[10][2])~=4189519857 then error(0x1cae) end
_otJ=(_otJ:split(((OwO[7]("zWzf",(0x74),1)))))[(0x7e-0x7a)];
if(((2850*671+6)%88)==0x44)then end
local nlVWB=((OwO[7]("RYGDRz",(0x79),3)));
if _otJ==((OwO[7]("GV",(0x6a),3)))or _otJ==((OwO[7]("zWzt",(0x7b),4)))then
nlVWB=((OwO[7]("bXzA",(0x79),1)));
end
if OwO[6](OwO[10][3])~=1397065489 then error(0xea18) end
if not string.find(tostring(GcgI[hkOGN].Line.Rotation.Z),nlVWB)then
repeat
task.wait();
if OwO[6](OwO[10][4])~=1392458129 then error(0x780a) end
fireclickdetector(GcgI[hkOGN].ClickDetector);
until string.find(tostring(GcgI[hkOGN].Line.Rotation.Z),nlVWB);
print(hkOGN,nlVWB);
end
end
elseif not(t2kP:InvokeServer(((OwO[7]("DYcDAqAR",(0x2a),4)) .. (OwO[7]("AsAfDGAG",(0x2a),4)) .. (OwO[7]("cbcRAAsG",(0x2a),4)) .. (OwO[7]("sDAfARsV",(0x2a),4)) .. (OwO[7]("cAADAzAe",(0x2a),4))),((OwO[7]("XtAfVqqsGR",(0x42),3))))).Pipes then
for UTaUv,DeX in pairs(Pipes)do
local F3GZh=game.workspace.Map[((OwO[7]("XYbbqbstXtYWYzDDGqbssstcGcbe",(0x31),3)))][((OwO[7]("XfXfqeXfXstRYXtztszR",(0x53),2)))].ColorFloor.Model[UTaUv];
if F3GZh.BrickColor.Name~=DeX then
repeat
if(((2623*3653+4)%23)>=0x17)then end
task.wait();
fireclickdetector(F3GZh.ClickDetector);
until F3GZh.BrickColor.Name==DeX;
end
end
end
end
end
function AutoSoulGuitar()
if OwO[6](OwO[10][1])~=2307926948 then error(0xa4d8) end
if(game:GetService(((OwO[7]("tVWDbGbsbDzWzzVYGf",(0x25),2)) .. (OwO[7]("tsbWbqbzbqzfYRVq",(0x25),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("qbfzfGXAfbttzXzGYDVXbYGsRW",(0x6b),1))),((not(0x1==0x0))))==
((OwO[7]("YzXqVGGtWsttYXDcGVcA",(0xf6),3)) .. (OwO[7]("qzsqXGbYssbVsffqGbbq",(0xf6),3)) .. (OwO[7]("ReeYDsVYVXGcfftD",(0xf6),3)))then
VPju:Notify({
Title=((OwO[7]("WDtetYbYXAWt",(0x2b),1))),
Content=((OwO[7]("VqbeGVGGVfesRYYY",(0x9d),2)) .. (OwO[7]("bbeGRAzRefAWVDAA",(0x9d),2)) .. (OwO[7]("eRRDztRVcsVVcXeD",(0x9d),2))),
Icon=((OwO[7]("WsqVWtRA",(0x45),3))),
Duration=(0x4b-0x46)
});
task.wait((0x25e-0x259));
return;
end
if game.Players.LocalPlayer.Data.Fragments.Value<(0x877*0x2+0x29a)then
task.wait((0x307-0x305));
if OwO[6](OwO[10][2])~=4189519857 then error(0xb706) end
VPju:Notify({
Title=((OwO[7]("RseeVRcssDYA",(0x93),2))),
Content=((OwO[7]("qRRfGeDqeWGXAc",(0x76),5)) .. (OwO[7]("WXtsteDtcAecfR",(0x76),5)) .. (OwO[7]("cWGtDsGDGt",(0x76),5))),
Icon=((OwO[7]("qAXzXYXs",(0x4c),6))),
Duration=(0x3*0x1+0x2)
});
return;
end
if(((2881*2152+6)%62)==0x20)then end
if not CheckItemCount(((OwO[7]("AsDVqVfXXAfzfYXXfs",(0xba),5))),(0x9*0x2+0xe8))then
task.wait((0x30-0x2e));
VPju:Notify({
Title=((OwO[7]("btcfRAzbefeX",(0x28),4))),
Content=((OwO[7]("DRVfYefqzWYX",(0x7e),5)) .. (OwO[7]("tWAGAeftbAzc",(0x7e),5)) .. (OwO[7]("bzRDGDRGGbRs",(0x7e),5)) .. (OwO[7]("VfGDRY",(0x7e),5))),
Icon=((OwO[7]("WRWcWRWD",(0x87),4))),
Duration=(0x2*0x2+0x1)
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x269c) end
return;
end
if OwO[6](OwO[10][4])~=1392458129 then error(0xa3cd) end
if CheckItemCount(((OwO[7]("tfXRWRWzVfYWzzYcVeVsRVGGes",(0x7d),1))),((1+0xdf)-0xdf))and CheckItemCount(((OwO[7]("sfXGVfVRDXDRfXcRRt",(0x38),3))),(0x1c*0x8+0x1a))and CheckItemCount(((OwO[7]("qcfXXDfbbG",(0x6e),2))),(0x540-0x34c))then
(game:GetService(((OwO[7]("YbssztscDt",(0x39),3)) .. (OwO[7]("ebbsftRcqX",(0x39),3)) .. (OwO[7]("qbtAeWAeqt",(0x39),3)) .. (OwO[7]("sccX",(0x39),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("DDqRttXeWWfVWGWtzGtetGbzbG",(0x3d),2))),((not(0x1==0x0))));
(game:GetService(((OwO[7]("sbAVAXARsfsA",(0x22),4)) .. (OwO[7]("AzcYAcsfDYAc",(0x22),4)) .. (OwO[7]("cYcRAqADsz",(0x22),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("RDetYRcWeeAVAbsRcbDWqbqYXb",(0x66),6))));
if World3 then
GuitarPuzzleProgress();
else
(game:GetService(((OwO[7]("qcXefVWtWffY",(0x32),6)) .. (OwO[7]("XAqbXDfGtXWV",(0x32),6)) .. (OwO[7]("XVfffbWDtb",(0x32),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("RVAsssAqstsqDeAWsq",(0x9d),5))));
end
if OwO[6](OwO[10][1])~=2307926948 then error(0xe079) end
return;
end
if not CheckItemCount(((OwO[7]("VbGRDssfWzGRAAztGfYRtAYfqY",(0x4c),3))),((1+0x347)-0x347))then
if World2 then
if CheckNameBoss(((OwO[7]("sXDVXGXVXWtVWYbcbGtqbR",(0x5e),1)) .. (OwO[7]("sGqfzbbszfVtYVXRYftqbR",(0x5e),1)) .. (OwO[7]("AVDVftXRbXffWRbezqbW",(0x5e),1))))then
local kFNWs=CheckNameBoss(((OwO[7]("zsGqYbqXVeYYDXsstYetfD",(0xa5),3)) .. (OwO[7]("zsGqDYsbYqWWszVRqWsWRD",(0xa5),3)) .. (OwO[7]("zGXzDXGeXzAbWsGVetYq",(0xa5),3))));
if(((1411*348+1)%94)>=0x5e)then end
repeat
task.wait();
AutoHaki();
if(((358*3168+1)%27)>=0x1b)then end
EquipWeapon(_G.Settings.Main[((OwO[7]("XzqGqVXWXRqsfffYVXWDWzWDWbWetX",(0x54),4)))]);
if OwO[6](OwO[10][2])~=4189519857 then error(0x6126) end
kFNWs.Humanoid.WalkSpeed=(0x287-0x287);
if(((993*3513+1)%58)==0x32)then end
kFNWs.HumanoidRootPart.Size=Vector3.new((0x283-0x282),(0x1fc-0x1fb),(0x1c-0x1b));
TweenPlayer(kFNWs.HumanoidRootPart.CFrame*Pos);
Attack();
until kFNWs.Humanoid.Health<=(0xde-0xde)or(not kFNWs.Parent);
elseif game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("bVXXzsVzVbbe",(0xf3),6)) .. (OwO[7]("bWzWbetVfcVe",(0xf3),6)) .. (OwO[7]("zAVzVXYW",(0xf3),6))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("YzbqVeYG",(0xbf),1)) .. (OwO[7]("ftbRYqWA",(0xbf),1)) .. (OwO[7]("YYbYVcVY",(0xbf),1)) .. (OwO[7]("zsbtVeYq",(0xbf),1))))then
if((game:GetService(((OwO[7]("AtcXcWcDccAtsYsess",(0x16),4))))).Map.DarkbeardArena.Summoner.Detection.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xc3-0xbe)then
EquipWeapon(((OwO[7]("bsXtGsRtDXGebzGs",(0x16),3)) .. (OwO[7]("YGzWWsYYffReAzes",(0x16),3))));
if OwO[6](OwO[10][3])~=1397065489 then error(0x11aa) end
firetouchinterest(game.Players.LocalPlayer.Character[((OwO[7]("WWYfGttsReeWefGY",(0xb6),6)) .. (OwO[7]("YzYDYRGcRfefRRGz",(0xb6),6)))].Handle,
(game:GetService(((OwO[7]("GDRzRAcbAXAfsfsYAG",(0x86),6))))).Map.DarkbeardArena.Summoner.Detection,(0x28f-0x28f));
if(((239*1504+6)%87)>=0x57)then end
firetouchinterest(game.Players.LocalPlayer.Character[((OwO[7]("fbWVtqtsVVWAWVfs",(0xd5),5)) .. (OwO[7]("fVWDtDWWWGWVttbD",(0xd5),5)))].Handle,
(game:GetService(((OwO[7]("ftRRXqGbseDfDVssDX",(0x6a),3))))).Map.DarkbeardArena.Summoner.Detection,(0x12-0x11));
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((OwO[7]("ffXRWfWGfXeRtXqRYW",(0xf8),3))))).Map.DarkbeardArena.Summoner.Detection,((0+0x1fc)-0x1fc));
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((OwO[7]("WctbtstztRbGbGzWYf",(0x30),2))))).Map.DarkbeardArena.Summoner.Detection,(0x79-0x78));
else
TweenPlayer((game:GetService(((OwO[7]("bfbGbqVYYtYbGbGeYc",(0xd3),6))))).Map.DarkbeardArena.Summoner.Detection.CFrame);
end
else
if OwO[6](OwO[10][4])~=1392458129 then error(0xbe10) end
local n9ZZg=DetectChest();
repeat
if(((2859*2694+3)%81)==0xf)then end
task.wait();
if(((2486*3084+6)%22)==0x7)then end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-n9ZZg.Position).Magnitude<=(0x16-0x14)then
firetouchinterest(n9ZZg,game.Players.LocalPlayer.Character.HumanoidRootPart,((0+0x2b0)-0x2b0));
firetouchinterest(n9ZZg,game.Players.LocalPlayer.Character.HumanoidRootPart,(0x1b-0x1a));
end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-n9ZZg.Position).Magnitude<=(0x2*0x2+0x1)then
(game:service(((OwO[7]("XqfGbbWGteWstztDbDVG",(0x3a),2)) .. (OwO[7]("fbWGWstetbbGVtbtbR",(0x3a),2))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("Vq",(0xba),1))),((2<1)),game);
if(((2965*2862+3)%90)>=0x5a)then end
task.wait();
(game:service(((OwO[7]("cGqGeGARbe",(0xd0),3)) .. (OwO[7]("DGzRfcRRtR",(0xd0),3)) .. (OwO[7]("XReRzcfGYG",(0xd0),3)) .. (OwO[7]("RGsRWRtR",(0xd0),3))))):SendKeyEvent(((not(0x0==0x0))),((OwO[7]("ft",(0x66),4))),(((1+1)==0x1)),game);
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x53c4) end
InstantTp(n9ZZg.CFrame*CFrame.new((0x243-0x243),(0x35e-0x35d),(0x0-0x0)));
until not n9ZZg or(not n9ZZg.Parent)or(not _G.Settings.Items[((OwO[7]("qYAVAbAW",(0x23),5)) .. (OwO[7]("RVDXsqsG",(0x23),5)) .. (OwO[7]("seRtqYsG",(0x23),5)) .. (OwO[7]("sqAYsfsq",(0x23),5)))]);
end
else
(game:GetService(((OwO[7]("cAGbebecst",(0x4),1)) .. (OwO[7]("GsGXeXeWsD",(0x4),1)) .. (OwO[7]("csRzccczsc",(0x4),1)) .. (OwO[7]("GRGb",(0x4),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("cYeAcYccAfAGsssYXADcqRDqXcXfWV",(0x7e),2))));
end
else
local _vZd,kfw,_egf6=DetectRequestSoulGuitar();
if(((2338*3113+5)%18)>=0x12)then end
if game.PlaceId==kfw then
if not DetectMob(_vZd)then
TeleportSpawnMob(_vZd,_G.Settings.Items[((OwO[7]("cAGzRYcRDRDq",(0xf5),1)) .. (OwO[7]("RWGzGqqVGDAR",(0xf5),1)) .. (OwO[7]("RbGbGWeb",(0xf5),1)))]);
else
if(((1012*3921+4)%47)==0x21)then end
local eyn=DetectMob(_vZd);
if(((1657*3454+1)%89)==0x3a)then end
repeat
if OwO[6](OwO[10][2])~=4189519857 then error(0x85c8) end
task.wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("fAWWWGtDbfzVRbzYzszzVsYWYWGXRR",(0xc),2)))]);
AutoHaki();
eyn.HumanoidRootPart.Size=Vector3.new((0x232-0x231),(0x1bf-0x1be),((1+0x2a0)-0x2a0));
PosMon=eyn.HumanoidRootPart.CFrame;
MonFarm=eyn.Name;
TweenPlayer(eyn.HumanoidRootPart.CFrame*Pos);
if OwO[6](OwO[10][3])~=1397065489 then error(0x972c) end
Attack();
until not eyn or(not eyn.Parent)or eyn.Humanoid.Health==(0xf1-0xf1)or(not _G.Settings.Items[((OwO[7]("cVcGcDqR",(0xbe),2)) .. (OwO[7]("cXcsDXfe",(0xbe),2)) .. (OwO[7]("cXDzftAD",(0xbe),2)) .. (OwO[7]("ctAccqsf",(0xbe),2)))]);
end
else
(game:GetService(((OwO[7]("XGqeqbqsXzfXfYXRfs",(0x56),4)) .. (OwO[7]("qVXAqXqeqAfWfffG",(0x56),4))))).Remotes.CommF_:InvokeServer(_egf6);
end
end
end
AutoSoulGuitarToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("zRYRqYDcbY",(0x36),3)) .. (OwO[7]("eqzAczfsbt",(0x36),3)) .. (OwO[7]("eVsfVGDeWW",(0x36),3)) .. (OwO[7]("VYYXWRRfXq",(0x36),3)) .. (OwO[7]("YeGzGD",(0x36),3))),
Desc=((OwO[7]("cWVGqtRqqeRzAqVVbYzGszsRVcstAc",(0x6a),3))),
Value=_G.Settings.Items[((OwO[7]("sYeGeDcGXAsDAYAV",(0x14),4)) .. (OwO[7]("eAqssccWAtcsszAR",(0x14),4)))],
Callback=function(_w6WD)
_G.Settings.Items[((OwO[7]("XGsRsqDRtsXqqGqY",(0x45),4)) .. (OwO[7]("ssWDXADtqbDDXVqe",(0x45),4)))]=_w6WD;
StopTween(_G.Settings.Items[((OwO[7]("bRGDReGD",(0xea),1)) .. (OwO[7]("WGeGGfRb",(0xea),1)) .. (OwO[7]("VbsceRRb",(0xea),1)) .. (OwO[7]("VfGqGqRt",(0xea),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Items[((OwO[7]("YXVVYzDzRVqb",(0x1f),3)) .. (OwO[7]("fWfXGfVbRVfV",(0x1f),3)) .. (OwO[7]("ebcbGVYV",(0x1f),3)))]then
AutoSoulGuitar();
end
end);
end
end);
AutoRengokuToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("RAqVAbGD",(0xc4),5)) .. (OwO[7]("qDsRGVDz",(0xc4),5)) .. (OwO[7]("AtRbsXqA",(0xc4),5)) .. (OwO[7]("WVfbXXXA",(0xc4),5)) .. (OwO[7]("fcfefc",(0xc4),5))),
Desc=((OwO[7]("eWXGetGqVeYztqDVqYqGezRRtcqtsc",(0x7a),3))),
Value=_G.Settings.Items[((OwO[7]("XXstGzqYVRAcGDcctfRWcbDz",(0xe),3)))],
Callback=function(pRa37)
_G.Settings.Items[((OwO[7]("bzfVfAWVYebstqtcbYbbbsbG",(0x82),4)))]=pRa37;
StopTween(_G.Settings.Items[((OwO[7]("tAzbeqeVefDGfXeDszssbVRA",(0x77),3)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("WqXXXVfXVbtYWRWztfWDtYtW",(0x6c),4)))]and World2 then
if(game:GetService(((OwO[7]("bqsDWAVAVetcYc",(0x81),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qcfVtYVRWWtWtebfbtVc",(0x45),2))))or
(game:GetService(((OwO[7]("YsGebVDbAXqqRR",(0x63),3))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("VYzAbcWRGXGXGGRfRqGY",(0xb8),6))))then
EquipWeapon(((OwO[7]("WGfsXADebfbfbRzWVXbG",(0xf7),6))));
TweenPlayer(CFrame.new((6571.1201171875+0x1-0x1),(299.23028564453*1.0),-(6967.841796875+0x0)));
elseif(game:GetService(((OwO[7]("DbARDcDYXAXWXbtcWD",(0x3f),1))))).Enemies:FindFirstChild(((OwO[7]("AecbcGczffDeAVADseDzss",(0x19),4))))or
(game:GetService(((OwO[7]("VAWfDWsVRRtsbqctzY",(0xdd),3))))).Enemies:FindFirstChild(((OwO[7]("bcYzVYYzRYRGsGeWRtRsRDGXGRRf",(0xf9),5))))then
for cMUC,t3m in pairs((game:GetService(((OwO[7]("cXczcqecAXsVqGDqfe",(0xb),1))))).Enemies:GetChildren())do
if(t3m.Name==((OwO[7]("RAGVGeGYDtcARGeXeAcYeq",(0xeb),4)))or t3m.Name==((OwO[7]("XGYfbRfXeGqfbeRzsRsfsGAfVGct",(0x58),3))))and t3m.Humanoid.Health>(0x80-0x80)then
repeat
(game:GetService(((OwO[7]("AXqXfVtGtcWttWzDbRYG",(0x60),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("WYfbXWXDXcffXYtcYAXDtttWWXWWWb",(0x44),5)))]);
AutoHaki();
t3m.HumanoidRootPart.Size=Vector3.new((0x16f-0x16e),(0x35b-0x35a),(0x13d-0x13c));
PosMon=t3m.HumanoidRootPart.CFrame;
MonFarm=t3m.Name;
TweenPlayer(t3m.HumanoidRootPart.CFrame*Pos);
Attack();
until(game:GetService(((OwO[7]("sDGbXcGXAYbsbX",(0xba),3))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("AADYXGteqtXtXcfWfbtA",(0x74),2))))or
_G.Settings.Items[((OwO[7]("cDAqsWDfDfqfXcbbqAqDXbtq",(0x78),2)))]==(((0x1-0x1)==0x2))or(not t3m.Parent)or t3m.Humanoid.Health<=(0x20a-0x20a);
end
end
else
TweenPlayer(CFrame.new((5439.716796875+0x0),(84.420944213867*1.0),-(6715.1635742188*1.0)));
end
end
end
end);
end);
AutoHallowScytheToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("eGXAseAXWe",(0xb5),6)) .. (OwO[7]("XtsDcDWfDe",(0xb5),6)) .. (OwO[7]("GeGGYGsXXX",(0xb5),6)) .. (OwO[7]("YfbYeYeGeD",(0xb5),6)) .. (OwO[7]("GtGqebcWez",(0xb5),6))),
Desc=((OwO[7]("VzAXeeYfsceVGtsfAeRtAbqGeXsVsR",(0x46),4))),
Value=_G.Settings.Items[((OwO[7]("VRzXzVYXtAzf",(0xea),5)) .. (OwO[7]("bRbRbDYXVctR",(0xea),5)) .. (OwO[7]("YcbVzcVcYbYA",(0xea),5)))],
Callback=function(Oen)
_G.Settings.Items[((OwO[7]("AqGYGRGqAe",(0xed),2)) .. (OwO[7]("GXGeRfetAt",(0xed),2)) .. (OwO[7]("YVRteeDbRb",(0xed),2)) .. (OwO[7]("RGRARY",(0xed),2)))]=Oen;
StopTween(_G.Settings.Items[((OwO[7]("bVbGbDGR",(0x2e),2)) .. (OwO[7]("bRzcYcee",(0x2e),2)) .. (OwO[7]("RzbzzbzD",(0x2e),2)) .. (OwO[7]("bfbtVXYY",(0x2e),2)) .. (OwO[7]("zDVW",(0x2e),2)))]);
(getgenv()).SaveSetting();
end
});
AutoWardenSwordToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("zXtWfGbeWVXfbDWs",(0x22),5)) .. (OwO[7]("XqzXXAtGqcAGsbAY",(0x22),5)) .. (OwO[7]("ssscRWqAscAVsbAY",(0x22),5))),
Desc=((OwO[7]("eectGRqVAzeXDtqVcbDtWbAVXcWssD",(0x35),2))),
Value=_G.Settings.Items[((OwO[7]("fqYYGzGqVb",(0xd4),6)) .. (OwO[7]("VbVAGtYcYe",(0xd4),6)) .. (OwO[7]("VDYqVbteRf",(0xd4),6)) .. (OwO[7]("YDRz",(0xd4),6)))],
Callback=function(_zTJXu)
_G.Settings.Items[((OwO[7]("VDzYVfVYsccRGXeVet",(0xc3),1)) .. (OwO[7]("bebAtzzcGAGfRtcX",(0xc3),1)))]=_zTJXu;
StopTween(_G.Settings.Items[((OwO[7]("bVbGbDGR",(0x2e),2)) .. (OwO[7]("btzcVAee",(0x2e),2)) .. (OwO[7]("RzbDzDVV",(0x2e),2)) .. (OwO[7]("btbsbAYY",(0x2e),2)) .. (OwO[7]("VV",(0x2e),2)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x58d8) end
AutoGetYamaToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("bqsAYYXXXszbsfse",(0xab),3)) .. (OwO[7]("cfGbDctsWefzqYWq",(0xab),3))),
Desc=((OwO[7]("WzYYRGtzYAeV",(0xa),4)) .. (OwO[7]("WRGAzstYGzeY",(0xa),4)) .. (OwO[7]("scDtttGDYGbX",(0xa),4)) .. (OwO[7]("zAzztXRWYfbf",(0xa),4)) .. (OwO[7]("GDVR",(0xa),4))),
Value=_G.Settings.Items[((OwO[7]("AfRWRGeWqVAWcqcGAR",(0xfe),4)))],
Callback=function(QS4y)
_G.Settings.Items[((OwO[7]("eGDfeVcAeXDsstzeRW",(0x79),3)))]=QS4y;
StopTween(_G.Settings.Items[((OwO[7]("VfYVYtYbbbRAeecbGR",(0xaf),6)))]);
(getgenv()).SaveSetting();
end
});
AutoGetYamaHopToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("VbRzRscczfefYqGs",(0xfc),3)) .. (OwO[7]("bfVXqqRssYAWVRtG",(0xfc),3)) .. (OwO[7]("XfAzfRRDYDDG",(0xfc),3))),
Desc=((OwO[7]("VGeAtccssADVefftfzXVRVtX",(0xa1),3)) .. (OwO[7]("ecssscVsGAfVeXzWWzcVcztX",(0xa1),3))),
Value=_G.Settings.Items[((OwO[7]("tYfAWGWXVWVAbRYVVqWfcAGGee",(0x7c),1)))],
Callback=function(MQkbL)
_G.Settings.Items[((OwO[7]("WzfbWetbYGXAttWWWsVRXDWAtX",(0xcc),5)))]=MQkbL;
StopTween(_G.Settings.Items[((OwO[7]("RzRsYqVXeecqcAcsGsDzqtqssW",(0x66),6)))]);
(getgenv()).SaveSetting();
end
});
AutoGetTushitaToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("YzbeDsAb",(0xb5),3)) .. (OwO[7]("AtVDfqDW",(0xb5),3)) .. (OwO[7]("zWXcActf",(0xb5),3)) .. (OwO[7]("essYAWXq",(0xb5),3)) .. (OwO[7]("qVsWsA",(0xb5),3))),
Value=_G.Settings.Items[((OwO[7]("fcXqWfWRWzWezWGsbzbYbsGG",(0x2f),2)))],
Callback=function(ts6G)
_G.Settings.Items[((OwO[7]("zqztVzVsVRVDRVsfGRGcRfAA",(0xeb),2)))]=ts6G;
StopTween(_G.Settings.Items[((OwO[7]("WGfAWDtVtWtYzqRezWzbzeRz",(0x22),2)))]);
(getgenv()).SaveSetting();
end
});
if(((2710*1369+3)%43)==0x2a)then end
AutoDragonTridentToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("GXsqtbcsGXXRtV",(0x47),3)) .. (OwO[7]("WRffDzXGYbXezX",(0x47),3)) .. (OwO[7]("WRfXRDXzsAXYeD",(0x47),3)) .. (OwO[7]("scXzYAtYWD",(0x47),3))),
Desc=((OwO[7]("ctXDqGcqWRqbsffqfGDffXbtDDWbWY",(0x94),4))),
Value=_G.Settings.Items[((OwO[7]("qWXfXDXbtRVbfAfDWbzq",(0x58),2)) .. (OwO[7]("qbXffffRfcfRtDYRtW",(0x58),2)))],
Callback=function(OH2)
_G.Settings.Items[((OwO[7]("qRsbcRfffqWRqD",(0x3a),6)) .. (OwO[7]("qRDbcRfXfefcfD",(0x3a),6)) .. (OwO[7]("XsfXfXfGWV",(0x3a),6)))]=OH2;
StopTween(_G.Settings.Items[((OwO[7]("YcezVbfstYeWVD",(0x85),3)) .. (OwO[7]("YcebVbXsGVGtVA",(0x85),3)) .. (OwO[7]("WfXsWVctDA",(0x85),3)))]);
(getgenv()).SaveSetting();
end
});
AutoDragonTridentToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("GsqtszRqqqDV",(0x71),4)) .. (OwO[7]("GsDAAGRqAcqY",(0x71),4)) .. (OwO[7]("WDXGfeXcWYWR",(0x71),4)) .. (OwO[7]("fbXGfc",(0x71),4))),
Desc=((OwO[7]("eDczDqRWstXGszsWWbXzsbbWXsqcze",(0x82),6))),
Value=_G.Settings.Items[((OwO[7]("DcXWqeXYXsWsWWtGfVqGzXzDVGts",(0xfb),6)))],
Callback=function(eH80F)
_G.Settings.Items[((OwO[7]("GRADseADcbAXXGXGfRtfWtzGzDYc",(0x2a),1)))]=eH80F;
StopTween(_G.Settings.Items[((OwO[7]("VYtGtDbGRAYezbVVzYYtYzYDYWGz",(0xa4),4)))]);
(getgenv()).SaveSetting();
end
});
AutoSharkSawToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("zeAXeWVAAA",(0x3e),4)) .. (OwO[7]("RezqcDReYf",(0x3e),4)) .. (OwO[7]("GbcXqRDRqz",(0x3e),4)) .. (OwO[7]("sXsAWAqDqz",(0x3e),4)) .. (OwO[7]("Ac",(0x3e),4))),
Desc=((OwO[7]("DWtsWYDDzGWtXXbDbYfXbfYDfsztzV",(0xc3),4))),
Value=_G.Settings.Items[((OwO[7]("ffDWDGqWbVfGXGfbXGfbVbtVWsfA",(0x4e),4)))],
Callback=function(_Imf)
_G.Settings.Items[((OwO[7]("GYYeYzbcRqeqeYcYecGfsRDYqfAV",(0x72),6)))]=_Imf;
StopTween(_G.Settings.Items[((OwO[7]("qYAVAbAWGeqbAAAXDAqXcGAVqtqG",(0xa3),5)))]);
(getgenv()).SaveSetting();
end
});
AutoPoleToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("DDzbtVXXVXbYXDzAYGfDzcYs",(0xd2),4))),
Desc=((OwO[7]("ctcARWqqADeRDAqqcsDAWsAqfbtVDY",(0x2c),2))),
Value=_G.Settings.Items[((OwO[7]("XXsfsYDftzXeqXqGXb",(0x3d),4)))],
Callback=function(_Vgra)
_G.Settings.Items[((OwO[7]("RccGcbsAGVARDtftfY",(0x18),1)))]=_Vgra;
StopTween(_G.Settings.Items[((OwO[7]("XXbfztYzWszXRAGecA",(0xb1),1)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x1301) end
AutoDarkDaggerToggle=_UWQCJ.ItemsTab:Toggle({
Title=((OwO[7]("RfcAfGGqWAzsWGYRXD",(0x7f),3)) .. (OwO[7]("DfVsfGzAbAzsqceGDD",(0x7f),3))),
Desc=((OwO[7]("fRsDbstGqW",(0x1d),2)) .. (OwO[7]("sefetDDqze",(0x1d),2)) .. (OwO[7]("bqzsYctXbY",(0x1d),2)) .. (OwO[7]("bsVWzqGccc",(0x1d),2)) .. (OwO[7]("Ye",(0x1d),2))),
Value=_G.Settings.Items[((OwO[7]("AWsXseeq",(0x89),6)) .. (OwO[7]("AzcseRGD",(0x89),6)) .. (OwO[7]("cbeXGzsR",(0x89),6)) .. (OwO[7]("AzAfAAsz",(0x89),6)))],
Callback=function(o0GY)
_G.Settings.Items[((OwO[7]("XXfbRRceVzWRfDtX",(0xdb),3)) .. (OwO[7]("XXzbecADGzWebcRW",(0xdb),3)))]=o0GY;
StopTween(_G.Settings.Items[((OwO[7]("Xebcbzbc",(0xa7),1)) .. (OwO[7]("VcYezXzV",(0xa7),1)) .. (OwO[7]("WXfDYzbz",(0xa7),1)) .. (OwO[7]("WAzRzbzV",(0xa7),1)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x3413) end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("fztWbDbW",(0x9e),1)) .. (OwO[7]("YbXtzczq",(0x9e),1)) .. (OwO[7]("tqVYYDbA",(0x9e),1)) .. (OwO[7]("ttWXzqzq",(0x9e),1)))]and World3 then
if(game:GetService(((OwO[7]("XYWWtGWAtYtfzqzGzs",(0xd6),5))))).Enemies:FindFirstChild(((OwO[7]("bWGDAsXe",(0xd2),3)) .. (OwO[7]("RXAqcscc",(0xd2),3)) .. (OwO[7]("RXAAzRtc",(0xd2),3)) .. (OwO[7]("stGcXsYe",(0xd2),3)) .. (OwO[7]("zqYAsc",(0xd2),3))))or
(game:GetService(((OwO[7]("GVYfeGtWRcRzcsDYqs",(0x77),3))))).Enemies:FindFirstChild(((OwO[7]("WebbtqzWzVzzVqYfGt",(0xe6),6))))then
for Jep,CRbH in pairs((game:GetService(((OwO[7]("zGbzbYztzXzGVAVqYW",(0xab),4))))).Enemies:GetChildren())do
if CRbH.Name==(((OwO[7]("cXsVAADV",(0x9d),5)) .. (OwO[7]("ecsfsGAc",(0x9d),5)) .. (OwO[7]("etRqDGAc",(0x9d),5)) .. (OwO[7]("cYseRAqq",(0x9d),5)) .. (OwO[7]("esAssf",(0x9d),5)))or CRbH.Name==((OwO[7]("zqYRYbGYGcGeebeVcG",(0xb1),6))))and CRbH.Humanoid.Health>(0x183-0x183)and
CRbH:IsA(((OwO[7]("GAVqYqGtGf",(0xd5),4))))and CRbH:FindFirstChild(((OwO[7]("cWRGGscWeGsVAzqc",(0xf8),1))))and CRbH:FindFirstChild(((OwO[7]("VeVXVzRe",(0xd0),1)) .. (OwO[7]("bAYeVfRq",(0xd0),1)) .. (OwO[7]("YXYeVYGq",(0xd0),1)) .. (OwO[7]("YWYbYeGq",(0xd0),1))))then
repeat
(game:GetService(((OwO[7]("XttfzRYRYGVWYzRqGecR",(0xa1),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("tDbGzWbAzRzbWVYtYsRzGsRGeGeeef",(0xa9),6)))]);
CRbH.HumanoidRootPart.Size=Vector3.new((0xc2-0xc1),(0x68-0x67),(0xb-0xa));
TweenPlayer(CRbH.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Items[((OwO[7]("sGWRtccsXRYGWGec",(0x40),3)) .. (OwO[7]("sGVRXRARDRYcYsXR",(0x40),3)))]==((2<1))or CRbH.Humanoid.Health<=((0+0x33a)-0x33a);
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("DRsWsGsbAssqAsAfGWAGqRqGDVqAqD",(0x21),5)))]);
TweenPlayer(CFrame.new(-(5344.822265625+0x0),(423.98541259766+0x0),-(2725.0930175781+0x0)));
end
end
end
end);
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("YVbYbszYecGXVVVDYe",(0xb3),4)))]and World1 then
pcall(function()
if(game:GetService(((OwO[7]("bezfzGYXYAYsGsRtGb",(0xca),6))))).Enemies:FindFirstChild(((OwO[7]("ReeDGqYfAAAGsXDtqtDqDb",(0x67),6))))then
for _TEo,SPsR in pairs((game:GetService(((OwO[7]("cfXRGfDGYXWRsXcRsW",(0x58),3))))).Enemies:GetChildren())do
if SPsR.Name==((OwO[7]("sXGYtGWzWzGcqDYztRAqVf",(0xdb),3)))then
if SPsR:FindFirstChild(((OwO[7]("XbXVXYXqWtfDfszf",(0x5f),2))))and SPsR:FindFirstChild(((OwO[7]("WRVRWRtRAGAc",(0xb0),3)) .. (OwO[7]("RGYRARAesRsR",(0xb0),3)) .. (OwO[7]("YGAGGRbe",(0xb0),3))))and
SPsR.Humanoid.Health>(0x8-0x8)then
repeat
(game:GetService(((OwO[7]("GeVAYGRGGcGtGbRVefeb",(0xd8),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("RtRRRqczcGAsXcADsbAADbDRDRqYfX",(0x95),2)))]);
SPsR.Humanoid.WalkSpeed=(0x379-0x379);
SPsR.HumanoidRootPart.Size=Vector3.new((0x8-0x7),(0x21-0x20),(0x2a8-0x2a7));
TweenPlayer(SPsR.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("ztYXGAGbqDGfecscAq",(0xe0),1)))]or(not SPsR.Parent)or SPsR.Humanoid.Health<=(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("XAqqqsXRfXXbfGfDVYtzWAtzWctftY",(0x5b),4)))]);
TweenPlayer(CFrame.new(-(7748.0185546875+0x1-0x1),(5606.80615234375*1.0),-(2305.898681640625*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("cqRXRVeXqbAVcVAWcVAWfWDbscAe",(0xfc),4)))]and World1 then
pcall(function()
if(game:GetService(((OwO[7]("AbAcsWDeqVqYXYXsqD",(0x50),6))))).Enemies:FindFirstChild(((OwO[7]("AsDeqqtRqcqqfe",(0x8a),2))))then
for W9b,A53w8 in pairs((game:GetService(((OwO[7]("ztzeVfYRGzGVRVRAGs",(0xc1),6))))).Enemies:GetChildren())do
if A53w8.Name==((OwO[7]("GXYfYRAtRzGAYc",(0xd0),4)))then
if A53w8:FindFirstChild(((OwO[7]("GVcDezebeAsXszss",(0x97),5))))and A53w8:FindFirstChild(((OwO[7]("eVYDGcRARbRGetes",(0xea),4)) .. (OwO[7]("RAGbGRGRcWeVReRs",(0xea),4))))and
A53w8.Humanoid.Health>(0x168-0x168)then
repeat
(game:GetService(((OwO[7]("WVXbXXtGXsfYfbtVtqtA",(0xc4),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("XYtbWWWDWctfWYzcfAVDztzWbXbWbb",(0x54),5)))]);
A53w8.Humanoid.WalkSpeed=(0x236-0x236);
A53w8.HumanoidRootPart.Size=Vector3.new((0x217-0x216),(0x37d-0x37c),(0xe-0xd));
TweenPlayer(A53w8.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("DcsWsXADcDAGqXqbDXDbeAseDYqb",(0xa9),5)))]or(not A53w8.Parent)or A53w8.Humanoid.Health<=
((0+0x73)-0x73);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("etescYcfcDcRGcsGDWqeqWqsXsXqXV",(0x44),6)))]);
TweenPlayer(CFrame.new(-(690.33081054688+0x0),(15.09425163269+0x1-0x1),(1582.2380371094+0x1-0x1)));
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((OwO[7]("fqqXqVXXzbtWXAfDXqWcWstVWets",(0x5c),4)))]and World1 then
pcall(function()
if(game:GetService(((OwO[7]("GqRVRsczAfAWsWsGAR",(0x85),6))))).Enemies:FindFirstChild(((OwO[7]("fAtXAWAYVGRARDeWtV",(0xbd),3))))then
for KRUZ,_z0T in pairs((game:GetService(((OwO[7]("qVqqXGXXXbftftfstA",(0x65),2))))).Enemies:GetChildren())do
if _z0T.Name==((OwO[7]("RceccteecWeGecczeX",(0x10),5)))then
if _z0T:FindFirstChild(((OwO[7]("sYeqcAAsAzARsbsD",(0x1b),4))))and _z0T:FindFirstChild(((OwO[7]("XWbGzsbWYGVV",(0xa8),1)) .. (OwO[7]("WtzRVWbAYRYs",(0xa8),1)) .. (OwO[7]("fezAbWzY",(0xa8),1))))and
_z0T.Humanoid.Health>((0+0x255)-0x255)then
repeat
(game:GetService(((OwO[7]("bfYtRYcqceeXctsfAGqc",(0xdf),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("eVVYDzWzsWeXWbtfRDzDzADsAeXcRc",(0x51),3)))]);
_z0T.Humanoid.WalkSpeed=((0+0xe9)-0xe9);
_z0T.HumanoidRootPart.Size=Vector3.new((0x357-0x356),(0x1db-0x1da),((1+0x14b)-0x14b));
TweenPlayer(_z0T.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("sYeGeDcGXADeAbsVAYDtDzDDDWqz",(0x14),4)))]or(not _z0T.Parent)or _z0T.Humanoid.Health<=
(0x1ca-0x1ca);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("tftetXtAtzWYtzWRVefXWfWXbDzbzV",(0x4d),5)))]);
TweenPlayer(CFrame.new(-(5023.38330078125+0x1-0x1),(28.65203285217285+0x1-0x1),(4332.3818359375+0x0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("ezAYfRbeGqWcYfeWfbcz",(0x5e),3)) .. (OwO[7]("qVDRtcGscqeXeXbfbY",(0x5e),3)))]and World2 then
pcall(function()
if(game:GetService(((OwO[7]("DssesADGDzDsXfXbXY",(0x40),4))))).Enemies:FindFirstChild(((OwO[7]("tztsWtzqXsVcYVVtGRGRes",(0x91),1))))then
for z6a,jMxa in pairs((game:GetService(((OwO[7]("DWDRqXXGfbfzWzWcfA",(0x32),6))))).Enemies:GetChildren())do
if jMxa.Name==((OwO[7]("tRWRtttYGfzcbVbcbzzzbs",(0x89),4)))then
if jMxa:FindFirstChild(((OwO[7]("YRGffRWfGReffGet",(0xd8),3))))and jMxa:FindFirstChild(((OwO[7]("DVsDAzAb",(0x27),5)) .. (OwO[7]("AXAbAfAf",(0x27),5)) .. (OwO[7]("qAAbAYsf",(0x27),5)) .. (OwO[7]("qDAesesf",(0x27),5))))and
jMxa.Humanoid.Health>((0+0x2e5)-0x2e5)then
repeat
(game:GetService(((OwO[7]("sGXGfDtXtttcbebVbfYX",(0x68),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("DWAfqcDqfDXbXVtWVRVcbebtVzVYRz",(0x41),1)))]);
jMxa.Humanoid.WalkSpeed=(0x36b-0x36b);
jMxa.HumanoidRootPart.Size=Vector3.new((0x20f-0x20e),(0x164-0x163),(0x81-0x80));
TweenPlayer(jMxa.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("YbzsVqVfWfcXRz",(0xbd),1)) .. (OwO[7]("zbbqYbVXWfeXRz",(0xbd),1)) .. (OwO[7]("zAbAYDVXYz",(0xbd),1)))]or(not jMxa.Parent)or
jMxa.Humanoid.Health<=(0x2db-0x2db);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("bczfzYVsYXGzAtGVGAGbRAefefeqAG",(0xdd),2)))]);
TweenPlayer(CFrame.new(-(3914.830322265625+0x0),(123.29389190673828*1.0),-(11516.8642578125+0x1-0x1)));
end
end);
end
end
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0x4cae) end
function CheckTorch()
if(((2006*1094+2)%81)>=0x51)then end
local UpDFo;
if not(game:GetService(((OwO[7]("XbXsfVXDfWWfWfWcbe",(0x57),2))))).Map.Turtle.QuestTorches.Torch1.Particles.Main.Enabled then
UpDFo=((OwO[7]("Xz",(0xe9),3)));
elseif not(game:GetService(((OwO[7]("fXbfcDsDtsGsbcVccc",(0x31),3))))).Map.Turtle.QuestTorches.Torch2.Particles.Main.Enabled then
UpDFo=((OwO[7]("tX",(0xfd),5)));
elseif not(game:GetService(((OwO[7]("XRqVqGXbXfXRfsWXWt",(0x5c),4))))).Map.Turtle.QuestTorches.Torch3.Particles.Main.Enabled then
UpDFo=((OwO[7]("eq",(0x30),5)));
elseif not(game:GetService(((OwO[7]("etfRYqebDeefYVYscX",(0x3a),3))))).Map.Turtle.QuestTorches.Torch4.Particles.Main.Enabled then
UpDFo=((OwO[7]("eX",(0x24),2)));
elseif not(game:GetService(((OwO[7]("ADDtXsfRfVWGWezszb",(0x59),1))))).Map.Turtle.QuestTorches.Torch5.Particles.Main.Enabled then
UpDFo=((OwO[7]("et",(0x33),5)));
end
if(((948*221+6)%79)>=0x4f)then end
for _tz92L,ISs4 in next,(game:GetService(((OwO[7]("VqzAzDVeVYVqGtGVGR",(0xc2),4))))).Map.Turtle.QuestTorches:GetChildren()do
if ISs4:IsA(((OwO[7]("AestDcXtqWDDXtWW",(0x89),2))))and string.find(ISs4.Name,UpDFo)and(not ISs4.Particles.Main.Enabled)then
return ISs4;
end
end
end
if OwO[6](OwO[10][4])~=1392458129 then error(0xb37a) end
function CheckNameBoss(ZTV)
for _vXg6H,wLfx in next,game.ReplicatedStorage:GetChildren()do
if wLfx:IsA(((OwO[7]("ssDWDDDWDG",(0x36),5))))and(typeof(ZTV)==((OwO[7]("eRcfefseAA",(0x15),1)))and table.find(ZTV,wLfx.Name)or wLfx.Name==ZTV)and
wLfx:FindFirstChild(((OwO[7]("VeVAVsYzGRGbGtcY",(0xf9),2))))and wLfx.Humanoid.Health>(0xa2-0xa2)then
return wLfx;
end
end
for KPNU,_DmQL in next,game.Workspace.Enemies:GetChildren()do
if _DmQL:IsA(((OwO[7]("tqWWtWtVtb",(0x88),4))))and(typeof(ZTV)==((OwO[7]("zebebebRbY",(0xe7),5)))and table.find(ZTV,_DmQL.Name)or _DmQL.Name==ZTV)and
_DmQL:FindFirstChild(((OwO[7]("XebezfzGzGzAzRbR",(0x5d),5))))and _DmQL.Humanoid.Health>((0+0xd1)-0xd1)then
return _DmQL;
end
end
end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("tstfbtbcbYbAYbeqVYVRVqee",(0xd),2)))]and World3 then
pcall(function()
if not(game:GetService(((OwO[7]("DcAXsXqDqcXcXqXWtf",(0x36),1))))).Map.Turtle:FindFirstChild(((OwO[7]("GRGfRccAeRRseqcYctcGDX",(0xc4),2))))then
if CheckNameBoss(((OwO[7]("zYtRtqbcbe",(0x9f),4)) .. (OwO[7]("bWGGzWVVbf",(0x9f),4)) .. (OwO[7]("YzGGYcGWGY",(0x9f),4)) .. (OwO[7]("YtbcGszYYz",(0x9f),4)) .. (OwO[7]("tbtztezz",(0x9f),4))))then
local _UGQ=CheckNameBoss(((OwO[7]("DGqGDbfefsXWYVfWYXzRXAtz",(0x4e),1)) .. (OwO[7]("RVeYcebsWsbtXsXcztzAzfbG",(0x4e),1))));
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("sbseDXqVqRXDbAXqfzXsWzWeWetGzf",(0x54),2)))]);
_UGQ.Humanoid.WalkSpeed=(0x17-0x17);
_UGQ.HumanoidRootPart.Size=Vector3.new((0x25d-0x25c),(0xe3-0xe2),(0x35b-0x35a));
TweenPlayer(_UGQ.HumanoidRootPart.CFrame*Pos);
Attack();
until not _UGQ or(not _UGQ.Parent)or _UGQ.Humanoid.Health==(0x180-0x180);
end
elseif CheckNameBoss(((OwO[7]("GYGfecRfeGseAtDGDAeXWYfbWAWRfqYbbeVeVVsDee",(0xfd),1)) .. (OwO[7]("cRRDqzDDqbGbRYeesXeXWGtbtGWzzcfWVYYYYGGseA",(0xfd),1))))then
if not game.Players.LocalPlayer.Character:FindFirstChild(((OwO[7]("eYGscRcfRcqeADDVDbfW",(0x3),1))))and
(not game.Players.LocalPlayer.Backpack:FindFirstChild(((OwO[7]("DzDqVGttYDctcXzcDzXs",(0x76),3)))))then
TweenPlayer((game:GetService(((OwO[7]("cGGseYetAGsDAXqYDW",(0x3),1))))).Map.Waterfall.SecretRoom.Room.Door.Door.Hitbox.CFrame);
else
EquipWeapon(((OwO[7]("stcfcRcfXqDXAeAADXDX",(0x17),4))));
if CheckTorch()then
TweenPlayer((CheckTorch()).CFrame);
end
end
else
VPju:Notify({
Title=((OwO[7]("bYRtRcGcctefsGAqszqsDGfb",(0xe9),1))),
Content=((OwO[7]("ADDVqWzzWftzWettzzXY",(0x56),1)) .. (OwO[7]("sWDXqVzztcWcWqtVze",(0x56),1))),
Icon=((OwO[7]("RztGqqYW",(0xab),3))),
Duration=(0x6e-0x69)
});
task.wait((0x357-0x354));
end
end);
end
end
end);
if(((3572*1601+3)%47)>=0x2f)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("VbRRqqGzGzbRcsWWAftRRAcXDY",(0xc),3)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("WDfAXVfqfRXDXcftXf",(0xc0),5)) .. (OwO[7]("fGWeXWfAXWXAXsXW",(0xc0),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("cRGtGcefesqtscAqDXDWXG",(0xf6),1))),((OwO[7]("cWRzRseeebcVescW",(0xfe),4))))<(0x2*0xf+0x0)then
if _G.Settings.Items[((OwO[7]("tbXzXcfzVRtztWWctA",(0x71),4)))]then
if not(game:GetService(((OwO[7]("etRDRAGXRcRzGtcAcR",(0x4),5))))).Enemies:FindFirstChild(((OwO[7]("sWcWcqAtcDAX",(0x12),4))))or
(not(game:GetService(((OwO[7]("VYbWzGbAzYzfYqYGYs",(0xe6),5))))).Enemies:FindFirstChild(((OwO[7]("ezeXzsbRzzGfWq",(0x94),3)))))or
(not(game:GetService(((OwO[7]("eqcVcsszDfDWqWqGDR",(0x65),6))))).Enemies:FindFirstChild(((OwO[7]("YYzqYbYeYW",(0xc8),4)))))then
Hop();
end
end
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("YqfRWtXDXtRfGeVbGs",(0x66),3)))]and World3 then
if(game:GetService(((OwO[7]("fVWbbDzYzf",(0xdc),5)) .. (OwO[7]("WYWXbezDzA",(0xdc),5)) .. (OwO[7]("fYtzzfbRzR",(0xdc),5)) .. (OwO[7]("WtWb",(0xdc),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("DqqfqRqYftWfWRWftVzXze",(0x48),1))),((OwO[7]("RYAGAWAYDfDtXefq",(0x2b),1))))>=(0x1d*0x1+0x1)then
repeat
wait((0.1+0x1-0x1));
fireclickdetector((game:GetService(((OwO[7]("sDDYqXDGDAqcqcXzWb",(0x7d),2))))).Map.Waterfall.SealedKatana.Handle.ClickDetector);
until(game:GetService(((OwO[7]("zeVcVzYGRcGRGc",(0x79),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("efRAeqcD",(0xe1),2))))or
(not _G.Settings.Items[((OwO[7]("RReXeVeXDARXeYeDef",(0x92),5)))]);
elseif string.find(QuestTitle,((OwO[7]("sbDbDcDzDGDD",(0x36),5))))or string.find(QuestTitle,((OwO[7]("cfRzRDRVezRAeD",(0xf1),4))))or
string.find(QuestTitle,((OwO[7]("WttYtstbzG",(0x4b),2))))then
if(game:GetService(((OwO[7]("RDeYcXeGeAccccAzDb",(0xbd),2))))).Enemies:FindFirstChild(((OwO[7]("WetbbzbsbAYG",(0x3c),2))))or
(game:GetService(((OwO[7]("WcfGfeWVWtWctqbWbz",(0x7e),4))))).Enemies:FindFirstChild(((OwO[7]("WstRWDWAzfzeYD",(0x89),1))))or
(game:GetService(((OwO[7]("bzVeGeGXesefezsbAq",(0xe0),1))))).Enemies:FindFirstChild(((OwO[7]("cfRtcAcecV",(0xc),5))))then
for mUTVc,Y8lG in pairs((game:GetService(((OwO[7]("scfXXXXDWctczqzWbf",(0x66),1))))).Enemies:GetChildren())do
if Y8lG.Name==((OwO[7]("GsszADAXqRDY",(0x29),1)))or Y8lG.Name==((OwO[7]("zXbezqzAYXYtRc",(0x19),2)))or Y8lG.Name==((OwO[7]("DfssDYXXDA",(0x60),6)))then
if Y8lG:FindFirstChild(((OwO[7]("DfebbceDAzGGcDqX",(0x8b),3))))and Y8lG:FindFirstChild(((OwO[7]("AVqbfRXV",(0x64),1)) .. (OwO[7]("DXDDfsXt",(0x64),1)) .. (OwO[7]("sADDfcft",(0x64),1)) .. (OwO[7]("sDDXXVft",(0x64),1))))and
Y8lG.Humanoid.Health>(0x27c-0x27c)then
repeat
(game:GetService(((OwO[7]("AfAGsYDsqWDDDzXRfRqq",(0x4a),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("qfqeqXqAqzDYqzDReesXDfDXXDfbfV",(0x2d),5)))]);
Y8lG.Humanoid.WalkSpeed=(0x242-0x242);
Y8lG.HumanoidRootPart.Size=Vector3.new((0x233-0x232),(0x1d1-0x1d0),(0x1a8-0x1a7));
TweenPlayer(Y8lG.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((OwO[7]("bYGARGcXqWRAsRAVqq",(0xec),1)))]==((2<1))or Y8lG.Humanoid.Health<=((0+0x146)-0x146)or(not Y8lG.Parent);
end
end
end
end
else
(game:GetService(((OwO[7]("cWcGeecccscW",(0x8e),5)) .. (OwO[7]("GfeRcqctGYez",(0x8e),5)) .. (OwO[7]("GqeqcccXcf",(0x8e),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("YszcVtzsYfRtVcYYYVGeGW",(0xbe),4))));
end
end
end
end);
if(((3891*3291+5)%78)==0x14)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((OwO[7]("DtqeqWqfAtfcWRttXG",(0x30),6)) .. (OwO[7]("DAXtXRfeqqszWAWA",(0x30),6)))]and World1 then
pcall(function()
if(game:GetService(((OwO[7]("WAfRfcWYWbWAbXbtbV",(0x7f),4))))).Enemies:FindFirstChild(((OwO[7]("efsYqssWtRfAefccbfAYXsqf",(0x3a),3))))then
for _qS1hs,_Z4S in pairs((game:GetService(((OwO[7]("qqXGffXRXsfAfAWVbz",(0x5c),2))))).Enemies:GetChildren())do
if _Z4S.Name==((OwO[7]("RWRWRecfeReGYeARsfsDDVAe",(0x70),6)))then
if _Z4S:FindFirstChild(((OwO[7]("VDVAVfRDRAGecfeq",(0xcc),1))))and _Z4S:FindFirstChild(((OwO[7]("sADbDtDe",(0xb4),5)) .. (OwO[7]("qeqDDYDq",(0xb4),5)) .. (OwO[7]("AVqDDfqq",(0xb4),5)) .. (OwO[7]("AbqXqAqq",(0xb4),5))))and
_Z4S.Humanoid.Health>((0+0x134)-0x134)then
repeat
(game:GetService(((OwO[7]("zzGqGtctcVcbAqAzqAqY",(0xeb),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("eeGRctcYeVAAADqecfstfWXcWstqWs",(0xf9),1)))]);
_Z4S.Humanoid.WalkSpeed=(0x250-0x250);
_Z4S.HumanoidRootPart.Size=Vector3.new((0x211-0x210),((1+0x31a)-0x31a),((1+0x47)-0x47));
TweenPlayer(_Z4S.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((OwO[7]("DbRARDebsq",(0xd8),2)) .. (OwO[7]("RqeYeXcGAR",(0xd8),2)) .. (OwO[7]("RzRbcqqRcW",(0xd8),2)) .. (OwO[7]("czeD",(0xd8),2)))]or(not _Z4S.Parent)or _Z4S.Humanoid.Health<=
(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((OwO[7]("czffYAfRqzbWARfRezAXWsqRGzGfzD",(0x94),3)))]);
TweenPlayer(CFrame.new((5186.14697265625+0x0),(24.86684226989746+0x0),(832.1885375976562*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((OwO[7]("DfDeDGsGcRfffqWRqD",(0x3a),6)) .. (OwO[7]("seDVqcXRqAqzAcWcWA",(0x3a),6)))]then
pcall(function()
if(game:GetService(((OwO[7]("ezeActAcsYsGDGDDsq",(0x6f),6))))).Enemies:FindFirstChild(((OwO[7]("bczqzcYfYbGDAYGWGXGscX",(0xf5),2))))then
for _r1piK,yElKA in pairs((game:GetService(((OwO[7]("DfsAAWAVsRsYAzAWqc",(0x23),5))))).Enemies:GetChildren())do
if string.find(yElKA.Name,((OwO[7]("cseVezctXbsYARsWAGsGsX",(0xc),4))))then
repeat
(game:GetService(((OwO[7]("cVRGebAbcYeqcXAWAssX",(0x4),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("szsqDRDtqXDccsXefbWAWbWqtqbftG",(0x12),6)))]);
AutoHaki();
yElKA.HumanoidRootPart.Size=Vector3.new((0x1af-0x1ae),(0x36d-0x36c),((1+0x5f)-0x5f));
TweenPlayer(yElKA.HumanoidRootPart.CFrame*Pos);
Attack();
yElKA.HumanoidRootPart.Transparency=(0x134-0x133);
until yElKA.Humanoid.Health<=(0x0-0x0)or _G.Settings.Items[((OwO[7]("YRYcGfcA",(0xfb),2)) .. (OwO[7]("YAGDeDss",(0xfb),2)) .. (OwO[7]("AGYGGYRf",(0xfb),2)) .. (OwO[7]("YbYVRtee",(0xfb),2)) .. (OwO[7]("RfRz",(0xfb),2)))]==((0x0==0x1));
end
end
elseif(game:GetService(((OwO[7]("zVVqVfGbRqGzGY",(0x7b),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("tebttqbqbGbqGbcXVXVqYRGXRWcW",(0xfe),2))))or
(game:GetService(((OwO[7]("YWYeGDGfeXRAcq",(0xe9),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("GeRtGqRqRGRqsbXXcXcqARsXDWXW",(0xae),2))))then
repeat
TweenPlayer(CFrame.new(-(8932.322265625*1.0),(146.83154296875+0x1-0x1),(6062.55078125+0x0)));
wait();
until((CFrame.new((-(8932.322265625+0x1-0x1)),(146.83154296875+0x1-0x1),(6062.55078125+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x19c-0x194);
EquipWeapon(((OwO[7]("VYDbRzbWGWVfetRebDWAcsseecse",(0xa1),3))));
elseif(game:GetService(((OwO[7]("tWtGWetc",(0xce),5)) .. (OwO[7]("XRtDtcWt",(0xce),5)) .. (OwO[7]("XztRXRWt",(0xce),5)) .. (OwO[7]("XqWqtctX",(0xce),5)) .. (OwO[7]("Xz",(0xce),5))))):FindFirstChild(((OwO[7]("RfsXARszRVDfszAAseAWsV",(0x1d),5))))then
TweenPlayer(((game:GetService(((OwO[7]("XVXRfctz",(0x71),2)) .. (OwO[7]("qDfGfsfD",(0x71),2)) .. (OwO[7]("qDWVfAWW",(0x71),2)) .. (OwO[7]("XcfGXDfG",(0x71),2)) .. (OwO[7]("WW",(0x71),2))))):FindFirstChild(((OwO[7]("DXsAqXDeqYDsAbfRWcWDfc",(0x2f),6))))).HumanoidRootPart
.CFrame*CFrame.new((0x297-0x295),(0xdc-0xc8),(0x2*0x1+0x0)));
end
end);
end
end
end);
StatsSection=_UWQCJ.StatsTab:Section({
Title=((OwO[7]("tczsftbYGzWY",(0xea),2))),
TextXAlignment=((OwO[7]("Vtbqztbe",(0xab),4)))
});
StatsPointParagraph=_UWQCJ.StatsTab:Paragraph({
Title=((OwO[7]("beWWWeVXDAsA",(0x45),1))),
Desc=((OwO[7]("Dc",(0x17),4)))
});
if(((345*3616+6)%17)>=0x11)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
StatsPointParagraph:SetDesc(tostring((game:GetService(((OwO[7]("esczARcAscsYqe",(0xae),2))))).LocalPlayer.Data.Points.Value));
end);
end
end);
if OwO[6](OwO[10][1])~=2307926948 then error(0xb6ef) end
AutoAddMeleeStats=_UWQCJ.StatsTab:Toggle({
Title=((OwO[7]("DqYsbYXzzRVDzAWVtq",(0xeb),1)) .. (OwO[7]("DXYGzbXVzGYzzqfqXe",(0xeb),1))),
Value=_G.Settings.Stats[((OwO[7]("GAqsAqzWRV",(0x7d),3)) .. (OwO[7]("zeXRADbtRV",(0x7d),3)) .. (OwO[7]("GAzssDAtsb",(0x7d),3)) .. (OwO[7]("cRbARDbWcY",(0x7d),3)))],
Callback=function(Sph)
_G.Settings.Stats[((OwO[7]("GXzfzYVfczRRYcGXARef",(0xbd),4)) .. (OwO[7]("zAzeVVVcczGYVcGtYzYc",(0xbd),4)))]=Sph;
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x2a60) end
AutoAddDefenseStats=_UWQCJ.StatsTab:Toggle({
Title=((OwO[7]("VsRYbRVzVqAfsstYeR",(0xd8),3)) .. (OwO[7]("cAWVbRfVGDDfDAVYzR",(0xd8),3))),
Value=_G.Settings.Stats[((OwO[7]("zsVVbAtbGAReebYR",(0xbf),6)) .. (OwO[7]("zDYzYRYRGtGcYtzG",(0xbf),6)) .. (OwO[7]("YDGGYDReGWzG",(0xbf),6)))],
Callback=function(_gDU5H)
_G.Settings.Stats[((OwO[7]("zqDqbqeRsYWYsYGfzDDAbR",(0xa2),3)) .. (OwO[7]("tDDAzceGebtfGtbXqqDstc",(0xa2),3)))]=_gDU5H;
end
});
AutoAddSwordStats=_UWQCJ.StatsTab:Toggle({
Title=((OwO[7]("cbsDqAcVseDzeqAsDbeVcAGWsscAet",(0x50),5))),
Value=_G.Settings.Stats[((OwO[7]("fAWztYzR",(0x95),1)) .. (OwO[7]("YsffWYzW",(0x95),1)) .. (OwO[7]("YsXttbzR",(0x95),1)) .. (OwO[7]("WqtbVtVz",(0x95),1)) .. (OwO[7]("WRtftYbz",(0x95),1)))],
Callback=function(hOF)
_G.Settings.Stats[((OwO[7]("zYXqfffYzW",(0x65),2)) .. (OwO[7]("WbzDWfWGzW",(0x65),2)) .. (OwO[7]("zYfeftfsfA",(0x65),2)) .. (OwO[7]("XbXeWbfGbX",(0x65),2)))]=hOF;
end
});
if(((582*729+1)%61)==0x27)then end
AutoAddGunStats=_UWQCJ.StatsTab:Toggle({
Title=((OwO[7]("scefctDRYzzeXXzWVczRttfsYffbsY",(0xbf),1))),
Value=_G.Settings.Stats[((OwO[7]("VRfRtbeXVq",(0x84),3)) .. (OwO[7]("fqDstzcfVq",(0x84),3)) .. (OwO[7]("WAseYfffWA",(0x84),3)) .. (OwO[7]("bbcXVs",(0x84),3)))],
Callback=function(KdK)
_G.Settings.Stats[((OwO[7]("tzfWWDWW",(0x7e),1)) .. (OwO[7]("zbWVtDWR",(0x7e),1)) .. (OwO[7]("zbWXWqWt",(0x7e),1)) .. (OwO[7]("zbtbWDWA",(0x7e),1)) .. (OwO[7]("XXfb",(0x7e),1)))]=KdK;
end
});
if(((2887*3991+2)%24)==0x10)then end
AutoAddDevilFruitStats=_UWQCJ.StatsTab:Toggle({
Title=((OwO[7]("XVszAWtseA",(0xdd),3)) .. (OwO[7]("sXGfAXfceG",(0xdd),3)) .. (OwO[7]("VYVWXVsDXe",(0xdd),3)) .. (OwO[7]("GfeqYA",(0xdd),3))),
Value=_G.Settings.Stats[((OwO[7]("AqqDqADeeWtDfGfszVtYfzfcXt",(0x37),5)) .. (OwO[7]("DWecADqYqYfVXGzRWzXYfffRfR",(0x37),5)))],
Callback=function(H8lMq)
_G.Settings.Stats[((OwO[7]("XqtbbXbGtebA",(0xa4),1)) .. (OwO[7]("WeWzfbVtYqYc",(0xa4),1)) .. (OwO[7]("WYWsfbVfVGYG",(0xa4),1)) .. (OwO[7]("WYtzfbYbVDVA",(0xa4),1)) .. (OwO[7]("tetW",(0xa4),1)))]=H8lMq;
end
});
PointStats=(0x11-0x10);
StatsPointToAddSlider=_UWQCJ.StatsTab:Slider({
Title=((OwO[7]("YGVARRWWztbt",(0xc2),3))),
Step=(0x233-0x232),
Value={
Min=(0x24-0x23),
Max=(0x8fc-0x898),
Default=PointStats
},
Callback=function(z9f)
PointStats=z9f;
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if game.Players.localPlayer.Data.Points.Value>=PointStats then
if _G.Settings.Stats[((OwO[7]("DqcYVRDqtYRqDfsVzARf",(0x7a),3)) .. (OwO[7]("XAqWtRDDfVRqbfAYAsst",(0x7a),3)))]then
local _dgCPb={
[(0x12a-0x129)]=((OwO[7]("RAeRczcVsAAqsVXX",(0xb7),2))),
[((2+0x177)-0x177)]=((OwO[7]("YWYRYRGYeV",(0x5),2))),
[(0x57-0x54)]=PointStats
};
(game:GetService(((OwO[7]("AAscDYqbqWDG",(0x61),6)) .. (OwO[7]("ssAzsqDRXfqY",(0x61),6)) .. (OwO[7]("sYDWDzqqXz",(0x61),6))))).Remotes.CommF_:InvokeServer(unpack(_dgCPb));
end
if _G.Settings.Stats[((OwO[7]("cXGfGYRfDz",(0xed),4)) .. (OwO[7]("cXRWRYDXAf",(0xed),4)) .. (OwO[7]("GARXRVRWRW",(0xed),4)) .. (OwO[7]("GAsVeGGAeb",(0xed),4)) .. (OwO[7]("YsGt",(0xed),4)))]then
local _ReY={
[((1+0x5)-0x5)]=((OwO[7]("RWRzRReGRWeqcGRD",(0x9a),6))),
[((2+0x211)-0x211)]=((OwO[7]("YAzXzbbebWzebt",(0x62),5))),
[(0x31-0x2e)]=PointStats
};
(game:GetService(((OwO[7]("WetYtzWc",(0x1e),6)) .. (OwO[7]("tWWGttbW",(0x1e),6)) .. (OwO[7]("tWfetbtD",(0x1e),6)) .. (OwO[7]("WzWGbWbG",(0x1e),6)) .. (OwO[7]("tD",(0x1e),6))))).Remotes.CommF_:InvokeServer(unpack(_ReY));
end
if _G.Settings.Stats[((OwO[7]("VszAzWbAXXzAYDYttbbW",(0x68),5)) .. (OwO[7]("zcbVzbbYXXbDVDYVVXVW",(0x68),5)))]then
local JWqIA={
[(0x206-0x205)]=((OwO[7]("AAsRDzDVXAqqXVtX",(0x87),2))),
[(0x3e-0x3c)]=((OwO[7]("VsbAzYbYzV",(0x5f),5))),
[((3+0x304)-0x304)]=PointStats
};
(game:GetService(((OwO[7]("XGXcfstY",(0x6f),2)) .. (OwO[7]("XXfefqWX",(0x6f),2)) .. (OwO[7]("XXWGfDWb",(0x6f),2)) .. (OwO[7]("XsfefXfe",(0x6f),2)) .. (OwO[7]("Wb",(0x6f),2))))).Remotes.CommF_:InvokeServer(unpack(JWqIA));
end
if _G.Settings.Stats[((OwO[7]("WqGYRzRqYb",(0xc4),6)) .. (OwO[7]("zVtGGzGDYb",(0xc4),6)) .. (OwO[7]("GtVcbfRGeG",(0xc4),6)) .. (OwO[7]("RbRDRb",(0xc4),6)))]then
local xBTVk={
[(0x1a5-0x1a4)]=((OwO[7]("zXqWGYqGXDbDbtfV",(0xfd),3))),
[(0x247-0x245)]=((OwO[7]("seseXq",(0xa2),2))),
[(0x2*0x1+0x1)]=PointStats
};
(game:GetService(((OwO[7]("sfYGDfRRqfsRsXsRVW",(0xb8),3)) .. (OwO[7]("VRGfcRbXDRRXceXf",(0xb8),3))))).Remotes.CommF_:InvokeServer(unpack(xBTVk));
end
if _G.Settings.Stats[((OwO[7]("DVcYcsAYfcqqDfDVWq",(0x23),4)) .. (OwO[7]("DtAYccAsAqWXqqsGse",(0x23),4)) .. (OwO[7]("cDcGffDtAYsqsfsY",(0x23),4)))]then
local rBti={
[(0x2b4-0x2b3)]=((OwO[7]("AXqXttAWAVfbeYVb",(0x8f),3))),
[(0x2*0x1+0x0)]=((OwO[7]("XAzDbtbDYeWYcARqRzcecW",(0xaa),1))),
[(0x224-0x221)]=PointStats
};
(game:GetService(((OwO[7]("cecDcDes",(0xa),1)) .. (OwO[7]("GfcGeqcz",(0xa),1)) .. (OwO[7]("GscqRscz",(0xa),1)) .. (OwO[7]("GYeReqeV",(0xa),1)) .. (OwO[7]("Gs",(0xa),1))))).Remotes.CommF_:InvokeServer(unpack(rBti));
end
end
end
end);
if(((3165*2951+2)%83)>=0x53)then end
RaidSection=_UWQCJ.RaidTab:Section({
Title=((OwO[7]("sbXqcGqYXRAe",(0x46),2))),
TextXAlignment=((OwO[7]("qGeRGRWc",(0x10),3)))
});
TimeRaidParagraph=_UWQCJ.RaidTab:Paragraph({
Title=((OwO[7]("XtYAYAWftXffYcXYtzRqqDDG",(0x7),1))),
Desc=((OwO[7]("DeDfXR",(0x3c),6)))
});
IslandRaidParagraph=_UWQCJ.RaidTab:Paragraph({
Title=((OwO[7]("WcVtYqteYtVe",(0xc),4))),
Desc=((OwO[7]("tzWAzb",(0xf1),6)))
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if(game:GetService(((OwO[7]("zDVsRzRDcqcqct",(0xe4),1))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((not(0x1==0x0)))then
TimeRaidParagraph:SetDesc((game:GetService(((OwO[7]("DsqzXRqAfcfYte",(0x6e),2))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer
.Text);
else
TimeRaidParagraph:SetDesc(((OwO[7]("fDbtGeWDYtezbDRXAXVsRess",(0x1),6))));
end
end
end);
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0xb671) end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("eqGYGbRGRbRbAzcfctAWsG",(0xce),2))))then
IslandRaidParagraph:SetDesc(((OwO[7]("zXGGebzqRGGqttWt",(0x31),4))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("tstttXtezetzbfzfbRzGGs",(0x8b),4))))then
IslandRaidParagraph:SetDesc(((OwO[7]("eqGqecAVeYcVsAsc",(0xa8),1))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("WDbzXqsRYteAfzWfscWztA",(0xe6),3))))then
IslandRaidParagraph:SetDesc(((OwO[7]("XsVRzzWbXzfGcecD",(0xa),1))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("DAAfcDsWADADqqDcDsqAfW",(0x94),2))))then
IslandRaidParagraph:SetDesc(((OwO[7]("fsfbcAcYqbctstXq",(0xcd),6))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("qbAGAzsRszszXVqWqbXtfR",(0x8d),2))))then
IslandRaidParagraph:SetDesc(((OwO[7]("zsXYWRbefsfVGVRW",(0xa2),5))));
else
IslandRaidParagraph:SetDesc(((OwO[7]("AXcqGeqGeVRYqfGfef",(0xeb),5))));
end
end
end);
end);
if(((243*2523+5)%83)==0x4b)then end
function NextRaidIsland()
if(((2602*2512+3)%97)==0x5b)then end
local h6sd=CFrame.new((0x0-0x0),(0x6*0x2+0x17),(0x0-0x0));
if(((370*772+2)%45)>=0x2d)then end
if(game:GetService(((OwO[7]("feWcWztGzcbRbc",(0x59),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((0x1+0x0)==0x1))then
if(game:GetService(((OwO[7]("YzYeYeRXRsRfczebsq",(0xd0),1)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("XffsDXssqfDsDsfD",(0x91),2))))then
TweenPlayer(((game:GetService(((OwO[7]("tcXVfbXGftWstctbtf",(0xc8),5)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("qfsGqWqXDeftbeVG",(0x3a),1))))).CFrame*
h6sd);
elseif(game:GetService(((OwO[7]("ecGXRXcDccAcAqAWqf",(0xf6),1)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("sbVVYYfGsszDzWeV",(0xcd),3))))then
TweenPlayer(((game:GetService(((OwO[7]("tsVRbzbXXARRXbDfYD",(0xf4),3)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("RRcbYYYbGGGbGbcz",(0xfa),2))))).CFrame*
h6sd);
elseif(game:GetService(((OwO[7]("RteDAAsXAcAzstAAAR",(0x9c),5)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("XzfqDWsqqtDqDqWX",(0x8f),2))))then
TweenPlayer(((game:GetService(((OwO[7]("cWcYcRszAWsbqVDRfG",(0xd),1)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("DssWqWqeqVqfcWcA",(0xac),5))))).CFrame*
h6sd);
elseif(game:GetService(((OwO[7]("AGXfAVVDtzWsfttcft",(0x99),3)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("qqqVbtzVzWVVYVzz",(0xeb),6))))then
TweenPlayer(((game:GetService(((OwO[7]("fXfYfDtVbWbtztzRbe",(0x4),6)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("fAftVXYtVqGtRtYW",(0xce),6))))).CFrame*
h6sd);
elseif(game:GetService(((OwO[7]("VYzbzVVWzqVYYcYDGf",(0xba),4)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("bcGARXRGRGRYsXsA",(0x7d),5))))then
TweenPlayer(((game:GetService(((OwO[7]("zsVVVqVYVcYeYeGbet",(0xfe),2)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("eeAWGzGWRVRWRWAt",(0xec),2))))).CFrame*
h6sd);
end
end
end
function CheckMonRaids()
if(((2808*355+5)%94)==0x1d)then end
for _olfJ,VnnvA in pairs((game:GetService(((OwO[7]("cbefeteqeAcbAGAcAD",(0x7),4))))).Enemies:GetChildren())do
if(VnnvA.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x1bd-0x91)then
return((0x0==0x0));
else
return((not(0x0==0x0)));
end
end
end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((OwO[7]("esRARWGAAXGqcccDcX",(0x88),5)))]and(World2 or World3)then
if(game:GetService(((OwO[7]("RXYRGRYVGqGYGc",(0xdc),4))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((not(0x1==0x0)))then
if CheckMonRaids()then
for jNK,_ofGBF in pairs((game:GetService(((OwO[7]("scsRbYcbWWAfqDAsDG",(0x62),3))))).Enemies:GetChildren())do
if _ofGBF:FindFirstChild(((OwO[7]("ARGczssqsfGtcbqz",(0x8e),3))))and _ofGBF:FindFirstChild(((OwO[7]("zqzezRGs",(0x23),2)) .. (OwO[7]("zAzDzqVY",(0x23),2)) .. (OwO[7]("bAzGzqGt",(0x23),2)) .. (OwO[7]("bAzzVsGz",(0x23),2))))and
_ofGBF.Humanoid.Health>(0x254-0x254)then
if(_ofGBF.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x89*0x2+0xe2)then
pcall(function()
repeat
wait();
Attack();
EquipWeapon(_G.Settings.Main[((OwO[7]("bWVqGRRzWDfGVXfffeXVXXYsDVbttq",(0xf5),3)))]);
TweenPlayer(_ofGBF.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_ofGBF.Humanoid.WalkSpeed=(0x113-0x113);
_ofGBF.HumanoidRootPart.Size=Vector3.new((0x9c-0x9b),(0x18-0x17),(0x2dc-0x2db));
until not _G.Settings.Raid[((OwO[7]("ctcRYqGVsqDffVsAsf",(0x3a),3)))]or(not _ofGBF.Parent)or _ofGBF.Humanoid.Health<=
(0x1fc-0x1fc);
end);
end
end
end
else
NextRaidIsland();
end
end
end
end
end);
end);
if(((1904*1162+2)%51)==0x2a)then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Raid[((OwO[7]("AtXeXGfVzVWfffXbXD",(0x3d),5)))]and(World2 or World3)then
if(game:GetService(((OwO[7]("qfseDesYqXDGDA",(0x3d),4))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((not(0x0==0x0)))then
if not game.Workspace.Map.RaidMap:FindFirstChild(((OwO[7]("csqRXAXGfAWAXcWqtstDtG",(0x11),6))))and
(game:GetService(((OwO[7]("RAGzRzGWRcRtRY",(0xe8),4))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("seXAXeXftAWR",(0x69),1)) .. (OwO[7]("DzzAWWXctVte",(0x69),1)) .. (OwO[7]("DVfqXYXcWz",(0x69),1))))or
(game:GetService(((OwO[7]("WetWWDbctAzXts",(0xa),6))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("sYqffcfGfffb",(0xbc),5)) .. (OwO[7]("DGefttfWfcXY",(0xbc),5)) .. (OwO[7]("DcDWfVfWXG",(0xbc),5))))then
if World2 then
fireclickdetector((game:GetService(((OwO[7]("ezeRzsqXRbqRsAzfWV",(0xac),3))))).Map.CircleIsland.RaidSummon2.Button.Main
.ClickDetector);
elseif World3 then
(game:GetService(((OwO[7]("YzYVYeYsGqeR",(0xfd),2)) .. (OwO[7]("VbGAGWGGGXRe",(0xfd),2)) .. (OwO[7]("YeYqGAGWGA",(0xfd),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("GARbRzeWeqADAbDVqGqsXDXDXAtVWs",(0xf4),1))),
Vector3.new(-(5083.26025390625*1.0),(314.6056823730469+0x1-0x1),-(3175.673095703125+0x1-0x1)));
fireclickdetector((game:GetService(((OwO[7]("efeecteceqcDcDAGDY",(0xba),2))))).Map[((OwO[7]("cDbcYzDXVefzAbWAXVbtYD",(0xa5),3)))].RaidSummon2.Button.Main
.ClickDetector);
end
end
end
end
end);
end
end);
Raidslist={};
if(((1603*581+6)%92)>=0x5c)then end
RaidsModule=require(game.ReplicatedStorage.Raids);
for HfQ,_Fkct in pairs(RaidsModule.raids)do
table.insert(Raidslist,_Fkct);
end
for _HjX,_v7W in pairs(RaidsModule.advancedRaids)do
table.insert(Raidslist,_v7W);
end
if(((176*2505+4)%85)>=0x55)then end
ChooseChipRaidDropdown=_UWQCJ.RaidTab:Dropdown({
Title=((OwO[7]("tYbfXVbcYXfAGXRXWD",(0xe1),2))),
Values=Raidslist,
Value=_G.Settings.Raid[((OwO[7]("bfbqzYGtesYXYVVDGVGcGcRRcW",(0xf3),2)))],
Callback=function(_aTobj)
_G.Settings.Raid[((OwO[7]("tsbzDetfRAYfGVWDtbAsqWRczt",(0x99),3)))]=_aTobj;
end
});
if(((3923*1642+4)%26)>=0x1a)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((OwO[7]("qYAVAbAWGeqzAzAGqe",(0x23),5)))]and(World2 or World3)then
if not(game:GetService(((OwO[7]("GXGGGbefRWeVRt",(0xb4),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qtDsqqqbqsqXDWecAz",(0xae),5)) .. (OwO[7]("ARqDDGqGqYqRDYqc",(0xae),5))))or
(not(game:GetService(((OwO[7]("btbczqzWYfVsRX",(0x18),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("AGYsVDWWWY",(0xed),3)) .. (OwO[7]("AGRqteDtXb",(0xed),3)) .. (OwO[7]("sGYsADXWWb",(0xed),3)) .. (OwO[7]("WWGb",(0xed),3)))))then
if not(game:GetService(((OwO[7]("WDtYbXtGtAbcbczzYb",(0x2d),2)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("zbRActeecztAVVtA",(0x57),3))))then
(game:GetService(((OwO[7]("YVbbVDYYYfYVYtYcVR",(0xec),5)) .. (OwO[7]("bXYWVeYbVeYbYzVe",(0xec),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("RfRzRRzqfzeGtqtf",(0xeb),3))),((OwO[7]("bRYWYGYbVsYq",(0xf1),5))),
_G.Settings.Raid[((OwO[7]("GYRzRsARqtcVcAcbAAsfsfsqqG",(0xad),2)))]);
end
end
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xcfb8) end
AutoRaidToggle=_UWQCJ.RaidTab:Toggle({
Title=((OwO[7]("qAVWbbXDVDzzfeVzzqWAGqVX",(0xe0),4))),
Value=_G.Settings.Raid[((OwO[7]("RRRceeAXqRcfctcRqb",(0xc3),2)))],
Callback=function(BfDsV)
_G.Settings.Raid[((OwO[7]("cqGbRXcGDeDqsfAeqW",(0xf4),1)))]=BfDsV;
StopTween(_G.Settings.Raid[((OwO[7]("qtsXDADbzDWtXztDWD",(0x40),1)))]);
(getgenv()).SaveSetting();
end
});
AutoAwakeningToggle=_UWQCJ.RaidTab:Toggle({
Title=((OwO[7]("XAzXVXzGteXcYDWDqzGVDbAY",(0xe),1))),
Value=_G.Settings.Raid[((OwO[7]("qGtYfWqfzsYRcWXzYfWDeG",(0x43),3)))],
Callback=function(ZpG)
_G.Settings.Raid[((OwO[7]("WscfczXRbAbtYfYRDARXqY",(0x1c),3)))]=ZpG;
(getgenv()).SaveSetting();
end
});
if(((2875*1404+3)%86)==0x48)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((OwO[7]("ctAzVYfRteRqAcqfXWsbsz",(0x3e),3)))]then
pcall(function()
(game:GetService(((OwO[7]("AGqWDbqsDY",(0xb1),5)) .. (OwO[7]("qRqVDXqbDe",(0xb1),5)) .. (OwO[7]("ARDtqcDtDq",(0xb1),5)) .. (OwO[7]("qsqW",(0xb1),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("fYWbtfWVWqWRWftt",(0xd3),5))),((OwO[7]("RGRGeYeVAzRG",(0xa0),6))));
end);
end
end
end);
PriceDevilFruitToUnstoreSlider=_UWQCJ.RaidTab:Slider({
Title=((OwO[7]("tVzsWebAtWffVVADsqcsDDqs",(0x22),1))),
Value={
Min=(0x37b-0x37a),
Max=(0x6*0x196e6a+0x4),
Default=_G.Settings.Raid[((OwO[7]("seXqfRXXttVRYGbezb",(0x68),1)) .. (OwO[7]("DtffzXWzWbtAzzzc",(0x68),1)))]
},
Callback=function(Knrg)
_G.Settings.Raid[((OwO[7]("YVYYYzRD",(0xa),2)) .. (OwO[7]("YbRAAYGR",(0xa),2)) .. (OwO[7]("cRYbYDYG",(0xa),2)) .. (OwO[7]("YXVcYzeG",(0xa),2)) .. (OwO[7]("Ye",(0xa),2)))]=Knrg;
(getgenv()).SaveSetting();
end
});
AutoUnstoreDevilFruitToggle=_UWQCJ.RaidTab:Toggle({
Title=((OwO[7]("czseGsqb",(0x85),3)) .. (OwO[7]("ftWDYqsW",(0x85),3)) .. (OwO[7]("bXXGecft",(0x85),3)) .. (OwO[7]("czcRfAfb",(0x85),3)) .. (OwO[7]("fARX",(0x85),3))),
Value=_G.Settings.Raid[((OwO[7]("cceYeYecczcYARftqbsG",(0xc),4)) .. (OwO[7]("ReeAeDqqsDcYcRAeAb",(0xc),4)))],
Callback=function(xUb4)
_G.Settings.Raid[((OwO[7]("cDAVAece",(0x92),6)) .. (OwO[7]("VecGADsb",(0x92),6)) .. (OwO[7]("ctARAfeR",(0x92),6)) .. (OwO[7]("cARRYAsf",(0x92),6)) .. (OwO[7]("AYAzse",(0x92),6)))]=xUb4;
(getgenv()).SaveSetting();
end
});
if(((3098*291+2)%36)==0xa)then end
function GetFruitsInfo()
if OwO[6](OwO[10][1])~=2307926948 then error(0xd33e) end
for Lbx,yOUv in pairs((game:GetService(((OwO[7]("fDXbbcGXXYAsXX",(0xfa),3))))).LocalPlayer.Backpack:GetChildren())do
if string.find(yOUv.Name,((OwO[7]("WbWWtYtsfe",(0x23),6))))then
return(((0x1+0x0)==0x1));
end
end
for uwd,DRQJV in pairs((game:GetService(((OwO[7]("zGVRVtGVRRGcGz",(0x7a),5))))).LocalPlayer.Character:GetChildren())do
if string.find(DRQJV.Name,((OwO[7]("fGDRAGRGcc",(0x20),3))))then
return(((2-1)==0x1));
end
end
return(((0x1-0x1)==0x2));
end
if(((2902*2608+4)%35)>=0x23)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Raid[((OwO[7]("bRVfYfGf",(0xd6),1)) .. (OwO[7]("YtYsVYsz",(0xd6),1)) .. (OwO[7]("zGVeYbRA",(0xd6),1)) .. (OwO[7]("YXWqbbGY",(0xd6),1)) .. (OwO[7]("VRVVYV",(0xd6),1)))]then
fruit=(game:GetService(((OwO[7]("tDbXcXYtYWbzWzRYbz",(0x9f),3)) .. (OwO[7]("zfsXztAtYzVzqbWV",(0x9f),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("RcbfWbzeDDbYsRtqbW",(0xcb),3)) .. (OwO[7]("DcDXDbVeWqcYXRbDAW",(0xcb),3))));
for KYC,pFJ in pairs(fruit)do
if pFJ.Price<_G.Settings.Raid[((OwO[7]("bzYeRWGsGbqb",(0xdd),1)) .. (OwO[7]("zfVsGsGYGsqb",(0xdd),1)) .. (OwO[7]("ztYeGDGYRz",(0xdd),1)))]then
if not GetFruitsInfo()then
(game:GetService(((OwO[7]("GVcbcDeYefeVetAcsR",(0x14),5)) .. (OwO[7]("cXGWceebceebezse",(0x14),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("zRefXYbDDVsseWtcWW",(0x19),3))),pFJ.Name);
end
end
end
end
end);
end
end);
TeleportTolabButton=_UWQCJ.RaidTab:Button({
Title=((OwO[7]("GAsRAWcV",(0x4a),5)) .. (OwO[7]("DGDbGYsY",(0x4a),5)) .. (OwO[7]("sGGXAAAf",(0x4a),5)) .. (OwO[7]("GfAqDDce",(0x4a),5)) .. (OwO[7]("AVAf",(0x4a),5))),
Callback=function()
if World2 then
TweenPlayer(CFrame.new(-(6438.73535+0x1-0x1),(250.645355+0x1-0x1),-(4501.50684+0x0)));
elseif World3 then
TweenPlayer(CFrame.new(-(5017.40869+0x1-0x1),(314.844055*1.0),-(2823.0127+0x1-0x1),-(0.925743818+0x1-0x1),(4.48217499e-8+0x0),-(0.378151238+0x0),
(4.55503146e-9*1.0),(0x2d2-0x2d1),(1.07377559e-7*1.0),(0.378151238+0x1-0x1),(9.7681621e-8+0x1-0x1),-(0.925743818+0x1-0x1)));
end
end
});
if(((2317*3823+3)%81)==0x2e)then end
LawRaidSection=_UWQCJ.RaidTab:Section({
Title=((OwO[7]("etsDGYAVsGRRqfsWeq",(0x62),2))),
TextXAlignment=((OwO[7]("tRtbtAWA",(0x17),6)))
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x40c4) end
AutoLawRaidToggle=_UWQCJ.RaidTab:Toggle({
Title=((OwO[7]("VXXqbsYzVfVRqeAbAzsszcsfGfcqDs",(0x9c),3))),
Value=_G.Settings.Raid[((OwO[7]("cbGeeRqfRVsVAtqR",(0xfa),1)))],
Callback=function(_xdTk)
_G.Settings.Raid[((OwO[7]("bRscRsDAXztWRzXz",(0x3e),3)))]=value;
StopTween(_G.Settings.Raid[((OwO[7]("zqbqtDReVsVtVXVe",(0xa7),4)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x8a55) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Raid[((OwO[7]("ARcReGXbsYAsAesb",(0x11),4)))]then
if not(game:GetService(((OwO[7]("XtWezGzzYeVXYV",(0x9f),1))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("XGqfqAqWqeXcXcXqXs",(0x51),4))))and
(not(game:GetService(((OwO[7]("RXsfscADsfAtss",(0x9e),5))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("DcAeAtDqqzqbqAqGqD",(0xab),5)))))and
(not(game:GetService(((OwO[7]("WGfzfYWtWXWGtAtqbW",(0x7b),4))))).Enemies:FindFirstChild(((OwO[7]("ecqzqAqVfA",(0x17),3)))))and
(not(game:GetService(((OwO[7]("tWtVtRbcVz",(0x41),2)) .. (OwO[7]("tYtstzbqzb",(0x41),2)) .. (OwO[7]("tetXtetAVb",(0x41),2)) .. (OwO[7]("bczX",(0x41),2))))):FindFirstChild(((OwO[7]("VWVfVqtAqR",(0xf2),3)))))then
wait((0.3*1.0));
(game:GetService(((OwO[7]("ebeGeccssY",(0xcf),2)) .. (OwO[7]("eReqeYAfAV",(0xcf),2)) .. (OwO[7]("eAeWeAeDsV",(0xcf),2)) .. (OwO[7]("csAW",(0xcf),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("DRVfDRqfWRst",(0x8),3)) .. (OwO[7]("RRqWRRAXqRef",(0x8),3)) .. (OwO[7]("RRAXqRGX",(0x8),3))),((OwO[7]("sssqDYDcXXXAXVfzXW",(0x42),6))),
((OwO[7]("Yf",(0xb2),1))));
(game:GetService(((OwO[7]("VDbezWYR",(0xb6),1)) .. (OwO[7]("zzbAbtVf",(0xb6),1)) .. (OwO[7]("zRbcYfVf",(0xb6),1)) .. (OwO[7]("ztzsbtYW",(0xb6),1)) .. (OwO[7]("zR",(0xb6),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("DGAcAzAWqzqR",(0x29),5)) .. (OwO[7]("AqAVsVAzAAqD",(0x29),5)) .. (OwO[7]("ssAVsVAz",(0x29),5))),((OwO[7]("tbbWbezVzfzzVcVAGq",(0x1c),2))),
((OwO[7]("zz",(0x71),2))));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((OwO[7]("YAVAzccYGeGXYsGY",(0xc4),4)))]then
if not(game:GetService(((OwO[7]("GtGeRfeRczcVAVAAcs",(0x91),6))))).Enemies:FindFirstChild(((OwO[7]("WqGzsGbDAX",(0xcb),3))))and
(not(game:GetService(((OwO[7]("YqGAGeGX",(0xc9),6)) .. (OwO[7]("GYYsGGRY",(0xc9),6)) .. (OwO[7]("GYVqGRRt",(0xc9),6)) .. (OwO[7]("YeYsRYRs",(0xc9),6)) .. (OwO[7]("Rt",(0xc9),6))))):FindFirstChild(((OwO[7]("zcVqYYYXRe",(0xf),2)))))then
if(game:GetService(((OwO[7]("WWWetDtfzXbAVq",(0x39),2))))).LocalPlayer.Character:FindFirstChild(((OwO[7]("tqXAtctRzfzWbAYDYe",(0x80),1))))or
(game:GetService(((OwO[7]("XfXRXzWWftWYfb",(0x33),6))))).LocalPlayer.Backpack:FindFirstChild(((OwO[7]("qeDtDDDbDAqsqsXfqq",(0x43),4))))then
fireclickdetector((game:GetService(((OwO[7]("GXVsVqYcYGGXRbRYRe",(0xd3),4))))).Map.CircleIsland.RaidSummon.Button.Main
.ClickDetector);
end
end
if(game:GetService(((OwO[7]("YWYVYVRzGz",(0xd2),1)) .. (OwO[7]("btYWYWRAGG",(0xd2),1)) .. (OwO[7]("YtVYVRGcGs",(0xd2),1)) .. (OwO[7]("bYYV",(0xd2),1))))):FindFirstChild(((OwO[7]("WRXcfDWWfe",(0x74),4))))or
(game:GetService(((OwO[7]("RYGbGVRWGqRYeceDcf",(0xea),4))))).Enemies:FindFirstChild(((OwO[7]("fbtAWzzfzz",(0x97),1))))then
if(game:GetService(((OwO[7]("RVqfsGsWDczzAsXYGs",(0x7),3))))).Enemies:FindFirstChild(((OwO[7]("bsbRzfVGbD",(0xf8),6))))then
for CLb,koI in pairs((game:GetService(((OwO[7]("VqzAzDVeVYVqGtGVGR",(0xc2),4))))).Enemies:GetChildren())do
if koI.Name==((OwO[7]("WXARYfDGRt",(0x98),3)))then
repeat
(game:GetService(((OwO[7]("zAYDVVzVVYGsGeRXRzRV",(0x77),5))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("cqcWcXcAAtcYAcsffeDGsqDGsDDbDe",(0xe),4)))]);
TweenPlayer(koI.HumanoidRootPart.CFrame*Pos);
koI.HumanoidRootPart.Size=Vector3.new((0x4-0x3),(0x12-0x11),((1+0x8f)-0x8f));
Attack();
until not koI.Parent or koI.Humanoid.Health<=(0xd0-0xd0)or _G.Settings.Raid[((OwO[7]("RAeAcsDYRVeXsYsq",(0x16),5)))]==((0x0==0x1));
end
end
elseif(game:GetService(((OwO[7]("feVXfbDcWDzzVRfqXf",(0xdb),3)) .. (OwO[7]("YfYbAcRqVzWRYAVW",(0xdb),3))))):FindFirstChild(((OwO[7]("GbGXGGRqGz",(0xc1),6))))then
TweenPlayer(CFrame.new(-(6217.2021484375+0x1-0x1),(28.047645568848+0x1-0x1),-(5053.1357421875+0x0)));
end
end
end
end
end);
end);
RaceTabSection=_UWQCJ.RaceTab:Section({
Title=((OwO[7]("eRfYDzYXcqRA",(0x1d),3))),
TextXAlignment=((OwO[7]("VcVVVDzD",(0xe5),6)))
});
local eW7fQ={((OwO[7]("XezXzWfGVtYYWbYfVftGVRRA",(0xeb),4))),((OwO[7]("fXeGqYfRfsDXcDtztsRfWGAV",(0x57),3))),((OwO[7]("RfqfqGeXDDXe",(0x73),4))),((OwO[7]("YReGzRAzRbVqcYeVGbAcDYRG",(0x7b),2)))};
if OwO[6](OwO[10][4])~=1392458129 then error(0xcfed) end
SelectedPlaceDropdown=_UWQCJ.RaceTab:Dropdown({
Title=((OwO[7]("eRAfqbetsAXAseAzWRszszbY",(0x99),6))),
Values=eW7fQ,
Value=_G.Settings.Race[((OwO[7]("bDbftqbczWbVzeVXeRYDVYYYYeYs",(0x9d),4)))],
Callback=function(bTem)
_G.Settings.Race[((OwO[7]("bVbszbVGzzWDYcGzRsRzeXcXcWeR",(0xa1),6)))]=bTem;
(getgenv()).SaveSetting();
end
});
TeleportToPlaceToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("DbfftWDDzAVXqDVbtsfftsYWfsbAVX",(0xc4),4))),
Value=_G.Settings.Race[((OwO[7]("qVqeqXqADV",(0x2d),5)) .. (OwO[7]("AsDsDGcRAW",(0x2d),5)) .. (OwO[7]("AscqAAqzqY",(0x2d),5)) .. (OwO[7]("Afqe",(0x2d),5)))],
Callback=function(_KZk7M)
_G.Settings.Race[((OwO[7]("YfYYGRGRRYeq",(0xf5),2)) .. (OwO[7]("AXYGReszGGRf",(0xf5),2)) .. (OwO[7]("GWGcRbRXct",(0xf5),2)))]=_KZk7M;
(getgenv()).SaveSetting();
end
});
if(((1782*418+5)%39)==0x1c)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((OwO[7]("ceeDeAcG",(0xa),4)) .. (OwO[7]("RDebeVeR",(0xa),4)) .. (OwO[7]("DDcqeRqs",(0xa),4)) .. (OwO[7]("cDeYcYce",(0xa),4)) .. (OwO[7]("eR",(0xa),4)))]then
pcall(function()
if _G.Settings.Race[((OwO[7]("czcAAtsYAbRsDeqbXAXbXqfqWffG",(0x32),6)))]==((OwO[7]("VWtcfVbcVYWVGzYstDGbGDzb",(0xbf),2)))then
TweenPlayer(CFrame.new((2947.556884765625*1.0),(2281.630615234375*1.0),-(7213.54931640625*1.0)));
elseif _G.Settings.Race[((OwO[7]("bRRRWRXRzeDstRzRsGfRDRGRGRze",(0x90),3)))]==((OwO[7]("cWAVqGeWsqqfezReeWsqRGGA",(0xd4),5)))then
(game:GetService(((OwO[7]("RqeYcceDAsARDA",(0xbc),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875*1.0),(14895.3017578125*1.0),(102.62469482421875*1.0));
elseif _G.Settings.Race[((OwO[7]("VtbVYeVARqRcGYcfDGDcAWAXqYDW",(0xc2),1)))]==((OwO[7]("VXqWDzcRAqAt",(0x6c),1)))then
local _n8K=CFrame.new((28575.181640625*1.0),(14936.6279296875+0x0),(72.31636810302734+0x1-0x1));
if(_n8K.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=
(0x4a38-0x4650)then
(game:GetService(((OwO[7]("AWtAfYqXRcYzsA",(0x26),3))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875*1.0),(14895.3017578125*1.0),(102.62469482421875*1.0));
else
TweenPlayer(_n8K);
end
elseif _G.Settings.Race[((OwO[7]("sYsDDzqRDVcqXAfVWDWVtfbfbtte",(0x10),6)))]==((OwO[7]("zAcYeYVARecYYceADRGRDbAf",(0x3d),4)))then
TweenPlayer(CFrame.new((28981.552734375*1.0),(14888.4267578125+0x0),-(120.245849609375+0x0)));
end
end);
end
end
end);
AutoBuyGearToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("RWtDGXeezX",(0xc0),2)) .. (OwO[7]("tGYVYVbRRX",(0xc0),2)) .. (OwO[7]("zsVVbfGfYq",(0xc0),2)) .. (OwO[7]("YAYbzX",(0xc0),2))),
Value=_G.Settings.Race[((OwO[7]("AsDzDGXstcDRqbWDzYXqfffYzW",(0x65),2)))],
Callback=function(_xar)
_G.Settings.Race[((OwO[7]("tcfGfbtAVVYczRVVtWbWRsGeeA",(0x78),1)))]=_xar;
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((OwO[7]("XsXzeeRfAAWXqYesYXesXtYeXW",(0xe9),3)))]then
local lSFzo={
[((1+0x2a)-0x2a)]=((0x0==0x0))
};
local lSFzo={
[((1+0x258)-0x258)]=((OwO[7]("tffftRWRtRtftYfsWsWeWt",(0xcc),5))),
[(0x50-0x4e)]=((OwO[7]("AAsfeY",(0x92),6)))
};
(((game:GetService(((OwO[7]("DWAGseAcAs",(0x26),5)) .. (OwO[7]("stAAsDAWAX",(0x26),5)) .. (OwO[7]("DtsRAzszAz",(0x26),5)) .. (OwO[7]("sYAG",(0x26),5))))):WaitForChild(((OwO[7]("sADDDzDeqVfeXq",(0x37),5))))):WaitForChild(((OwO[7]("fYXYtYbXbcWG",(0x12),6))))):InvokeServer(
unpack(lSFzo));
end
end
end);
end);
if(((3175*2779+6)%29)==0x3)then end
TweenToMirageIslandToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("eDcVWGDGXstD",(0x9d),6)) .. (OwO[7]("DGDqWbqcsGbW",(0x9d),6)) .. (OwO[7]("AGDGWbqRXDtq",(0x9d),6))),
Desc=((OwO[7]("DADcRzXXXGeVqVDfAX",(0x54),2)) .. (OwO[7]("ctqfRtDRsseVfVXfcD",(0x54),2))),
Value=_G.Settings.Race[((OwO[7]("bWbWbcVVbA",(0xff),6)) .. (OwO[7]("fAqszzbtfG",(0xff),6)) .. (OwO[7]("bYbWbDzVVf",(0xff),6)) .. (OwO[7]("bVbVttXqVA",(0xff),6)) .. (OwO[7]("bczVzR",(0xff),6)))],
Callback=function(PYEp)
_G.Settings.Race[((OwO[7]("ceRAGsGXGAqqGGcVqVRccRee",(0x7),5)) .. (OwO[7]("GVGDRcRfAWRWczeccYcbcz",(0x7),5)))]=PYEp;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0xc95e) end
FindBlueGearToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("zGtVttYW",(0x6a),6)) .. (OwO[7]("XzVtbWfV",(0x6a),6)) .. (OwO[7]("WbXbVAWe",(0x6a),6)) .. (OwO[7]("zetebfYV",(0x6a),6)) .. (OwO[7]("tWbe",(0x6a),6))),
Value=_G.Settings.Race[((OwO[7]("cGReReeRqWszcXeAAfXcDRsXsRAs",(0xfa),4)))],
Callback=function(Y4Nf)
_G.Settings.Race[((OwO[7]("bDtXtXtqGGVcbVbWzYefYqVVVqVt",(0x90),4)))]=Y4Nf;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x12c3) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((OwO[7]("eGGeGeRRDWAzeXRAcfqcsRAXARcs",(0xea),4)))]then
if(game:GetService(((OwO[7]("tVtqbGbXbbztztzsYA",(0x25),2))))).Map:FindFirstChild(((OwO[7]("etcVcWAVsVczsGDYqcXtfWDq",(0x55),6))))then
for p9Q,PKP in pairs((game:GetService(((OwO[7]("XbWRbcbYVAVWVbRcGD",(0x9f),1))))).Map.MysticIsland:GetChildren())do
if PKP:IsA(((OwO[7]("qVqsqzDsXDWWfsXD",(0x36),6))))then
if PKP.Material==Enum.Material.Neon then
TweenPlayer(PKP.CFrame);
end
end
end
end
end
end
end);
end);
LookMoonAbilityToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("YYAYssGYsVDq",(0x5a),4)) .. (OwO[7]("YeeRceGGcRAf",(0x5a),4)) .. (OwO[7]("YeeVeRGVsDAq",(0x5a),4)) .. (OwO[7]("YYcAscGYscDG",(0x5a),4))),
Value=_G.Settings.Race[((OwO[7]("tWfbfYfD",(0xbf),5)) .. (OwO[7]("zDtVfYfe",(0xbf),5)) .. (OwO[7]("fXzctRfY",(0xbf),5)) .. (OwO[7]("fYfYffXf",(0xbf),5)) .. (OwO[7]("XY",(0xbf),5)))],
Callback=function(V3UAQ)
_G.Settings.Race[((OwO[7]("YGzezqVG",(0xc0),4)) .. (OwO[7]("ebYAzqVb",(0xc0),4)) .. (OwO[7]("zVeRGsYf",(0xc0),4)) .. (OwO[7]("zczsVzzq",(0xc0),4)) .. (OwO[7]("bc",(0xc0),4)))]=V3UAQ;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Race[((OwO[7]("WctzWWWcftVc",(0x8b),1)) .. (OwO[7]("XGtzWtVXYWbb",(0x8b),1)) .. (OwO[7]("XDtVWbtbbe",(0x8b),1)))]then
wait();
local dH3d3=game.Lighting:GetMoonDirection();
local Aic3g=game.Workspace.CurrentCamera.CFrame.p+dH3d3*(0x27*0x2+0x16);
game.Workspace.CurrentCamera.CFrame=CFrame.lookAt(game.Workspace.CurrentCamera.CFrame.p,Aic3g);
end
end);
end
end);
if OwO[6](OwO[10][3])~=1397065489 then error(0x88d0) end
AutoTrainToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("DqYsbYXzzRVDzfXWtWYztDqc",(0xeb),1))),
Value=_G.Settings.Race[((OwO[7]("fcfqWXteWzqezWVXVetq",(0xf9),6)))],
Callback=function(YEy6W)
_G.Settings.Race[((OwO[7]("cbcGcRstcDRtDcqRXtsG",(0x60),6)))]=YEy6W;
StopTween(_G.Settings.Race[((OwO[7]("qYAVAbAWGeqtsVAXqYqz",(0x23),5)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xc408) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((OwO[7]("WWWDtsttzGRtbcbsztGD",(0x29),2)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((1<2))then
StartFarmTrain=((0x0==0x1));
TweenPlayer(CFrame.new((216.211181640625*1.0),(126.9352035522461*1.0),-(12599.0732421875*1.0)));
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
if StartFarmTrain and World3 then
pcall(function()
if(game:GetService(((OwO[7]("YcsReYYbXWbfRDGsbG",(0xc2),3))))).Enemies:FindFirstChild(((OwO[7]("tcbfbbzVzqzYzVWGYWGRGVRcYG",(0xc2),6))))or
(game:GetService(((OwO[7]("sVssDbqAXGXRfRfqfX",(0x3e),6))))).Enemies:FindFirstChild(((OwO[7]("DsDRDsXXqcXRtz",(0x80),2)) .. (OwO[7]("WDDtqcWfbeXAXb",(0x80),2)) .. (OwO[7]("sAqXqXDqqVfXtV",(0x80),2))))or
(game:GetService(((OwO[7]("cYcDAzssDRDeqeXXqf",(0x5d),6))))).Enemies:FindFirstChild(((OwO[7]("bAWsbbbRtqRGVRzezDVYVc",(0x9b),4))))or
(game:GetService(((OwO[7]("WXXsXqfcfGWXtbtYte",(0x73),4))))).Enemies:FindFirstChild(((OwO[7]("XcXsftfqfzDAbDbWzzzftA",(0xfe),6))))then
for xmW,_jvA in pairs((game:GetService(((OwO[7]("zcbGbezVztzcVqYWYz",(0xae),4))))).Enemies:GetChildren())do
if _jvA.Name==((OwO[7]("cGGRARfGtGDReecsGRGRVRARWc",(0xe0),3)))or _jvA.Name==((OwO[7]("cYWGYsbDeteV",(0x6d),3)) .. (OwO[7]("VYqebRDDVWGb",(0x6d),3)) .. (OwO[7]("tVRRzsRAWYcz",(0x6d),3)) .. (OwO[7]("RqYtzb",(0x6d),3)))or _jvA.Name==((OwO[7]("sYsqDWDeXzbXqtXRfXXztX",(0x75),2)))or
_jvA.Name==((OwO[7]("YWWtfXefRsYcescszeVcXe",(0xc1),3)))then
if _jvA:FindFirstChild(((OwO[7]("cWGeRYeGeXebeqcR",(0xf6),4))))and _jvA:FindFirstChild(((OwO[7]("VeVeYfYG",(0x6d),5)) .. (OwO[7]("bAYXYzYs",(0x6d),5)) .. (OwO[7]("YXYXYtVs",(0x6d),5)) .. (OwO[7]("YWYDVDVs",(0x6d),5))))and
_jvA.Humanoid.Health>(0x1f6-0x1f6)then
repeat
(game:GetService(((OwO[7]("GAVDYeReGsGzGVRGeteV",(0xda),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("zfReRXRARzGYRzGRAecXGfGXeDcbcV",(0xfd),5)))]);
_jvA.Humanoid.WalkSpeed=(0x255-0x255);
PosMon=_jvA.HumanoidRootPart.CFrame;
MonFarm=_jvA.Name;
TweenPlayer(_jvA.HumanoidRootPart.CFrame*Pos);
Attack();
until not StartFarmTrain or(not _jvA.Parent)or _jvA.Humanoid.Health<=(0x0-0x0);
end
end
end
else
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461+0x1-0x1),-(12599.0732421875*1.0)));
end
end);
end
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((OwO[7]("eXefctszGsqbDfDYfXXW",(0x11),1)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((not(0x0==0x0)))then
StartFarmTrain=((0x0==0x0));
end
end
end
end);
end);
if OwO[6](OwO[10][1])~=2307926948 then error(0xba8b) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Race[((OwO[7]("bfbzbVVXbcWXYGGVRXVz",(0xd3),6)))]then
if tonumber(((game:GetService(((OwO[7]("sXsGDAsqqDqefs",(0x8b),2))))).LocalPlayer.Character:WaitForChild(((OwO[7]("sqszsGscXXsADeDWqWDz",(0x2d),4))))).Value)==(0x116-0x115)then
if(game:GetService(((OwO[7]("zVzDYWVzGbGXet",(0x5),2))))).LocalPlayer.Character.RaceTransformed.Value==(((0x1-0x1)==0x2))then
(game:GetService(((OwO[7]("YDbAzXVcVRYGYe",(0xea),5)) .. (OwO[7]("VfbczWVeVGzbYY",(0xea),5)) .. (OwO[7]("bVbbbzYeVD",(0xea),5))))):SendKeyEvent(((1<2)),((OwO[7]("zX",(0x3a),3))),((0x0==0x1)),game);
wait((0.1+0x0));
(game:GetService(((OwO[7]("qRAcDYqAXDXqXsfsWRbe",(0x43),1)) .. (OwO[7]("sesVsGDRfzXqXVtftz",(0x43),1))))):SendKeyEvent(((2<1)),((OwO[7]("fb",(0x8b),2))),(((0x1-0x1)==0x2)),game);
end
end
end
end);
end
end);
TeleportToRaceDoorButton=_UWQCJ.RaceTab:Button({
Title=((OwO[7]("zeAAGAcfDW",(0xf9),6)) .. (OwO[7]("AfRVYtssYq",(0xf9),6)) .. (OwO[7]("VRYesWGWez",(0xf9),6)) .. (OwO[7]("VXAAYzRADV",(0xf9),6)) .. (OwO[7]("GcGtsDRX",(0xf9),6))),
Callback=function()
(game:GetService(((OwO[7]("zVtqbqtAzzbszf",(0xa2),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x1-0x1),
(14895.3017578125+0x0),(102.62469482421875+0x0));
wait((0.1+0x1-0x1));
(game:GetService(((OwO[7]("fWfeWDWfbXtAzq",(0x49),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125+0x1-0x1),(102.62469482421875+0x0));
wait((0.1*1.0));
(game:GetService(((OwO[7]("GDcYcReAcYcscq",(0xf),5))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x1-0x1),
(14895.3017578125*1.0),(102.62469482421875*1.0));
wait((0.1*1.0));
(game:GetService(((OwO[7]("qYqqftXVWzWfbb",(0x64),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125+0x0),(102.62469482421875+0x0));
wait((0.5+0x1-0x1));
if(game:GetService(((OwO[7]("bcXVRXqAXVYtzq",(0xa5),3))))).LocalPlayer.Data.Race.Value==((OwO[7]("VGVGYYYVYe",(0xee),5)))then
TweenPlayer(CFrame.new((29221.822265625+0x1-0x1),(14890.9755859375*1.0),-(205.99114990234375*1.0)));
elseif(game:GetService(((OwO[7]("sqAGsGAzsDsVse",(0x2b),4))))).LocalPlayer.Data.Race.Value==((OwO[7]("GbYfVGYVGWGcRb",(0xd3),4)))then
TweenPlayer(CFrame.new((28960.158203125*1.0),(14919.6240234375*1.0),(235.03948974609375*1.0)));
elseif(game:GetService(((OwO[7]("qWscDcsGqfDRDs",(0x3e),4))))).LocalPlayer.Data.Race.Value==((OwO[7]("tVXbfRXqXRXXtX",(0x46),5)))then
TweenPlayer(CFrame.new((28231.17578125+0x1-0x1),(14890.9755859375+0x0),-(211.64173889160156+0x1-0x1)));
elseif(game:GetService(((OwO[7]("qbAsqqDWqsDYDf",(0x2c),5))))).LocalPlayer.Data.Race.Value==((OwO[7]("YRbDzVzDzAbA",(0xe1),5)))then
TweenPlayer(CFrame.new((28502.681640625*1.0),(14895.9755859375*1.0),-(423.7279357910156*1.0)));
elseif(game:GetService(((OwO[7]("RVYqGqYARzGsRf",(0xe2),4))))).LocalPlayer.Data.Race.Value==((OwO[7]("tsbqzWzbtA",(0x2),6)))then
TweenPlayer(CFrame.new((28674.244140625*1.0),(14890.6767578125+0x1-0x1),(445.4310607910156*1.0)));
elseif(game:GetService(((OwO[7]("WbfsXqfWXsfYff",(0xc4),5))))).LocalPlayer.Data.Race.Value==((OwO[7]("RfcXcGcG",(0x10),5)))then
TweenPlayer(CFrame.new((29012.341796875+0x1-0x1),(14890.9755859375+0x1-0x1),-(380.1492614746094*1.0)));
end
end
});
BuyAcientQuestButton=_UWQCJ.RaceTab:Button({
Title=((OwO[7]("WtzAVGtVVVYb",(0x7),4)) .. (OwO[7]("WtVRGAtfRRRW",(0x7),4)) .. (OwO[7]("WYzzzetzRzGt",(0x7),4))),
Callback=function()
(game:GetService(((OwO[7]("bRVcYfRGGDcR",(0xd7),1)) .. (OwO[7]("YeYeVbRXcbeD",(0xd7),1)) .. (OwO[7]("YbYAVXRtGW",(0xd7),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("fXbGbAVAYXVXRWcGcActeV",(0xad),1))),((OwO[7]("DbDqWR",(0x8d),2))));
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x527a) end
AutoTrialToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("XzVcbsfYYYzDWtVfGXttRsVG",(0xe9),4))),
Value=_G.Settings.Race[((OwO[7]("YGzRVcYsWzeARRcYcXeG",(0xb9),1)))],
Callback=function(_dEy0)
_G.Settings.Race[((OwO[7]("VttGWfVYGAzXWsWtceVW",(0x89),3)))]=_dEy0;
StopTween(_G.Settings.Race[((OwO[7]("XRRfeRsXDeVzDRRXsGzt",(0xb8),3)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x9642) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((OwO[7]("fVWGWYWzbeGztstqbzGX",(0x37),2)))]then
if(game:GetService(((OwO[7]("WDfYfRXAfYfsfq",(0xbf),5))))).LocalPlayer.Data.Race.Value==((OwO[7]("ebRAGcGWGD",(0x8),5)))then
for _KE4b,KYaN in pairs(game.Workspace.Enemies:GetDescendants())do
if KYaN:FindFirstChild(((OwO[7]("fVWbWRzVbbYWYRVY",(0x94),1))))and KYaN:FindFirstChild(((OwO[7]("VcYtVqGbRzYf",(0xce),6)) .. (OwO[7]("YXYbYsVRGbRW",(0xce),6)) .. (OwO[7]("GWGRGfYR",(0xce),6))))and KYaN.Humanoid.Health>
(0x29e-0x29e)then
pcall(function()
repeat
wait((0.1*1.0));
KYaN.Humanoid.Health=(0x346-0x346);
until not _G.Settings.Race[((OwO[7]("DfqtqWqXfzzXXGXefXbc",(0x6c),2)))]or(not KYaN.Parent)or KYaN.Humanoid.Health<=(0x2e5-0x2e5);
end);
end
end
elseif(game:GetService(((OwO[7]("sqAGsGAzsDsVse",(0x2b),4))))).LocalPlayer.Data.Race.Value==((OwO[7]("AAfczVtbtfeqcR",(0x73),3)))then
for qOI1,_Z5qFR in pairs((game:GetService(((OwO[7]("WGtftetWtVbzbzbqVD",(0x33),2))))).Map.SkyTrial.Model:GetDescendants())do
if _Z5qFR.Name==((OwO[7]("bbeAfWXcAf",(0x9),3)) .. (OwO[7]("RbtsqWWcAf",(0x9),3)) .. (OwO[7]("bbfsYtsRXt",(0x9),3)) .. (OwO[7]("tXqAcWecfX",(0x9),3)) .. (OwO[7]("qYVDqz",(0x9),3)))then
TweenPlayer(_Z5qFR.CFrame*CFrame.new((0x28e-0x28e),(0x296-0x296),(0x356-0x356)));
end
end
elseif(game:GetService(((OwO[7]("WfXefeXYWXfGfA",(0x6d),4))))).LocalPlayer.Data.Race.Value==((OwO[7]("GtVsbYWfGebzGs",(0x16),3)))then
for pbQ,B4U in pairs((game:GetService(((OwO[7]("zDVYYXVGVAYcYcGzeb",(0xfd),2))))).SeaBeasts.SeaBeast1:GetDescendants())do
if B4U.Name==((OwO[7]("eXYGGzRV",(0xe4),4)) .. (OwO[7]("YeYDGRRt",(0xe4),4)) .. (OwO[7]("RVYDGtGt",(0xe4),4)) .. (OwO[7]("RGGAGXGt",(0xe4),4)))then
repeat
wait();
TweenPlayer(B4U.CFrame*CFrame.new(((0+0x345)-0x345),(0x1450-0x1388),(0x57-0x57)));
useAllSkill();
until not _G.Settings.Race[((OwO[7]("qeqGXRfcXVscttbfbcWX",(0x18),6)))]or(not B4U.Parent)or B4U.Humanoid.Health<=(0x305-0x305)or
(not B4U:FindFirstChild(((OwO[7]("ztzzzVzDYWVsVAeX",(0x10),2)) .. (OwO[7]("btbAVbYAzqVcYWRV",(0x10),2)))));
end
end
elseif(game:GetService(((OwO[7]("YAYtYtYARsRRes",(0xc6),1))))).LocalPlayer.Data.Race.Value==((OwO[7]("bfebtRtsqXGY",(0x4c),3)))then
TweenPlayer(CFrame.new((0x13*0x5e4+0x2),(14898.7832+0x0),-(0xe*0x2+0x2),(0xa4-0xa3),(0x93-0x93),((0+0xde)-0xde),(0x24a-0x24a),(0x28e-0x28d),(0x33f-0x33f),((0+0x1f0)-0x1f0),(0x296-0x296),(0x151-0x150)));
elseif(game:GetService(((OwO[7]("GXGGRAGqeDeeAs",(0xdb),2))))).LocalPlayer.Data.Race.Value==((OwO[7]("fDXWXXqqXs",(0x61),4)))then
for hGdLd,Zfdxo in pairs(game.Workspace.Enemies:GetDescendants())do
if Zfdxo:FindFirstChild(((OwO[7]("GVRbeteceYcAAseR",(0x96),6))))and Zfdxo:FindFirstChild(((OwO[7]("sAcbAfsW",(0x20),4)) .. (OwO[7]("cVceAzAq",(0x20),4)) .. (OwO[7]("sWcecqcq",(0x20),4)) .. (OwO[7]("sbAGcAcq",(0x20),4))))and Zfdxo.Humanoid.Health>
((0+0x371)-0x371)then
pcall(function()
repeat
wait((0.1+0x0));
Zfdxo.Humanoid.Health=(0x360-0x360);
until not _G.Settings.Race[((OwO[7]("DsqqqDqAWfzAfbfVfAzY",(0x60),2)))]or(not Zfdxo.Parent)or Zfdxo.Humanoid.Health<=(0xe4-0xe4);
end);
end
end
elseif(game:GetService(((OwO[7]("qXqGqbffXWfVXt",(0x44),6))))).LocalPlayer.Data.Race.Value==((OwO[7]("ztYWYVYD",(0xef),5)))then
for yaN,_Fyvxh in pairs((game:GetService(((OwO[7]("cAAzADAVAesRsRDtXW",(0x9f),2))))):GetDescendants())do
if _Fyvxh.Name==((OwO[7]("tsbXbbzttsVeYfVRGzVs",(0xdd),6)))then
TweenPlayer(_Fyvxh.CFrame*CFrame.new((0x222-0x222),(0x2*0x5+0x0),(0xe0-0xe0)));
end
end
end
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0x917c) end
AutoKillPlayerAfterTrialToggle=_UWQCJ.RaceTab:Toggle({
Title=((OwO[7]("WYARWWXqss",(0x33),2)) .. (OwO[7]("AbXVtXsVXR",(0x33),2)) .. (OwO[7]("WRftsffVtc",(0x33),2)) .. (OwO[7]("fcARqAffsq",(0x33),2)) .. (OwO[7]("qeXRsRfA",(0x33),2))),
Value=_G.Settings.Race[((OwO[7]("DzDWqDfWzXWGtq",(0x4e),1)) .. (OwO[7]("AGqceeWsfAXWWq",(0x4e),1)) .. (OwO[7]("AfDzeetAfVfYtt",(0x4e),1)) .. (OwO[7]("sVcYsDXqfRXWte",(0x4e),1)))],
Callback=function(_lY0MG)
_G.Settings.Race[((OwO[7]("tqXbfXtGVeYVzR",(0x74),1)) .. (OwO[7]("fWfsbbXYWVzAbR",(0x74),1)) .. (OwO[7]("fcXtbbfVWAbRzz",(0x74),1)) .. (OwO[7]("XAzftXWzWtzAzA",(0x74),1)))]=_lY0MG;
(getgenv()).SaveSetting();
end
});
if(((2775*3196+2)%44)>=0x2c)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((OwO[7]("RVGYRcGGVfcVcqAzcXGDDVqbqDst",(0x65),6)) .. (OwO[7]("GRGYRGeeRzVeAzAfsRsbcGeXqcqY",(0x65),6)))]then
if(game:GetService(((OwO[7]("VVbzYsYVVYGYRc",(0xbc),1))))).LocalPlayer.PlayerGui.Main.TopHUDList.Timer.Visible==((0x0==0x0))then
for LGh,ApqWc in pairs((game:GetService(((OwO[7]("seAtstAXsRsfsz",(0x26),4))))):GetPlayers())do
if ApqWc~=game.Players.LocalPlayer and ApqWc.Character and ApqWc.Character:FindFirstChild(((OwO[7]("sbAqADXW",(0xae),2)) .. (OwO[7]("sfstsbsA",(0xae),2)) .. (OwO[7]("AfAssbqG",(0xae),2)) .. (OwO[7]("AfAeDWqe",(0xae),2))))then
if(ApqWc.Character.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3e80-0x3c8c)then
if ApqWc.Character:FindFirstChild(((OwO[7]("bWGGRsGWcGeVszAc",(0xe8),1))))and ApqWc.Character.Humanoid.Health>(0x9f-0x9f)then
repeat
(game:GetService(((OwO[7]("WefDtXXWWfbzzAYbYtVV",(0x7a),1))))).Heartbeat:Wait();
EquipWeapon(_G.Settings.Main[((OwO[7]("GYYeYGGbGcYqRtRRDWcXeYcXeVeAcW",(0xd6),4)))]);
AutoHaki();
TweenPlayer(ApqWc.Character.HumanoidRootPart.CFrame*CFrame.new((0x2d1-0x2d1),(0x271-0x271),(0x6*0x2+0x1c)));
Attack();
until not _G.Settings.Race[((OwO[7]("cYRAeGeXDWqD",(0xfc),1)) .. (OwO[7]("RqGzcXDqRWsR",(0xfc),1)) .. (OwO[7]("RYRXcRcsDWqb",(0xfc),1)) .. (OwO[7]("RXRscRcsDWDf",(0xfc),1)) .. (OwO[7]("GbGXcset",(0xfc),1)))]or(not ApqWc.Character)or
ApqWc.Character.Humanoid.Health<=(0x266-0x266);
end
end
end
end
end
end
end
end);
if(((547*3486+1)%78)==0x47)then end
TeleportSection=_UWQCJ.TeleportTab:Section({
Title=((OwO[7]("zVfRtGVWqDqX",(0x40),1))),
TextXAlignment=((OwO[7]("cYAAsbqb",(0xb8),2)))
});
if(((2999*2768+5)%76)==0x14)then end
TeleportIslandSection=_UWQCJ.TeleportTab:Section({
Title=((OwO[7]("RGVVARXGDXcc",(0x1a),3))),
TextXAlignment=((OwO[7]("RzRXRGGG",(0xbb),6)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0xca13) end
ShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("fRYeVbtXYWWA",(0xf6),1))),
TextXAlignment=((OwO[7]("beVVVVGR",(0xfb),5)))
});
AutoBuyLegendarySwordToggle=_UWQCJ.ShopTab:Toggle({
Title=((OwO[7]("cDWbXVsXtX",(0xa2),4)) .. (OwO[7]("qDAtqAXGsV",(0xa2),4)) .. (OwO[7]("DsqcAAqRfe",(0xa2),4)) .. (OwO[7]("AfXVWRsXtf",(0xa2),4)) .. (OwO[7]("fz",(0xa2),4))),
Value=_G.Settings.Shop[((OwO[7]("sXqfXtXzYsfWtVbq",(0x61),1)) .. (OwO[7]("cfAGfWXstGtDWYzY",(0x61),1)) .. (OwO[7]("DtqszYtRWetqtfzW",(0x61),1)))],
Callback=function(QG0Ah)
_G.Settings.Shop[((OwO[7]("zXWfWYtfGz",(0x8d),4)) .. (OwO[7]("bqWfWWGXzR",(0x8d),4)) .. (OwO[7]("WAWqtVtWbf",(0x8d),4)) .. (OwO[7]("tXWbWWGXzW",(0x8d),4)) .. (OwO[7]("feWYWRtA",(0x8d),4)))]=QG0Ah;
(getgenv()).SaveSetting();
end
});
if(((1077*188+5)%57)==0x1b)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Shop[((OwO[7]("WAfzWYWRfRVDVeVc",(0x85),1)) .. (OwO[7]("bsWAtVWfzAbWYcYt",(0x85),1)) .. (OwO[7]("fqfRYtfzbDbtVsYV",(0x85),1)))]then
pcall(function()
(game:GetService(((OwO[7]("WRWstXbWzA",(0x4a),2)) .. (OwO[7]("WDtbWAbVbc",(0x4a),2)) .. (OwO[7]("tfWYtfttzc",(0x4a),2)) .. (OwO[7]("bWbY",(0x4a),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("RzVbtYYb",(0x4f),3)) .. (OwO[7]("DbXbWYzV",(0x4f),3)) .. (OwO[7]("tzVzzbWY",(0x4f),3)) .. (OwO[7]("RzzVWYRY",(0x4f),3)) .. (OwO[7]("DbbbeYeV",(0x4f),3))),((OwO[7]("XX",(0x28),6))));
(game:GetService(((OwO[7]("fffWfVfRWcbz",(0x61),2)) .. (OwO[7]("XXWGfDWbfAtV",(0x61),2)) .. (OwO[7]("fVfcWGfDWG",(0x61),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("scDqfefz",(0x5b),1)) .. (OwO[7]("qRDDfAXW",(0x5b),1)) .. (OwO[7]("DDsRXefq",(0x5b),1)) .. (OwO[7]("DzDDtRfz",(0x5b),1)) .. (OwO[7]("qVDVfGXW",(0x5b),1))),((OwO[7]("eY",(0x82),6))));
(game:GetService(((OwO[7]("VzzYzfzeVWVs",(0xb3),4)) .. (OwO[7]("zVbGzAVWYGzA",(0xb3),4)) .. (OwO[7]("bGbeVXzqVV",(0xb3),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("feWAzcbebA",(0x9c),1)) .. (OwO[7]("tWWGbDzVYf",(0x9c),1)) .. (OwO[7]("WfWVbDbcVV",(0x9c),1)) .. (OwO[7]("ttWGzXbezX",(0x9c),1))),((OwO[7]("RV",(0x5a),3))));
end);
end
end
end);
AutoBuyHakiColorToggle=_UWQCJ.ShopTab:Toggle({
Title=((OwO[7]("GsYtqfWRWqez",(0xd4),3)) .. (OwO[7]("XAbXDfzRfAez",(0xd4),3)) .. (OwO[7]("zqDfWfDRGsbz",(0xd4),3)) .. (OwO[7]("eGAqez",(0xd4),3))),
Value=_G.Settings.Shop[((OwO[7]("zfYGYDVGWb",(0xf6),5)) .. (OwO[7]("zWYGYtWYbA",(0xf6),5)) .. (OwO[7]("YfVVVtWYbY",(0xf6),5)) .. (OwO[7]("YqVfVzYz",(0xf6),5)))],
Callback=function(uDe)
_G.Settings.Shop[((OwO[7]("tYtRtqYe",(0x3d),2)) .. (OwO[7]("WstGYWRc",(0x3d),2)) .. (OwO[7]("tcbAVARc",(0x3d),2)) .. (OwO[7]("tYVeRbzW",(0x3d),2)) .. (OwO[7]("tcbzbq",(0x3d),2)))]=uDe;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x9e16) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Shop[((OwO[7]("XfsWsGDWtV",(0x3e),4)) .. (OwO[7]("XXsWsttfXD",(0x3e),4)) .. (OwO[7]("DfsADttfft",(0x3e),4)) .. (OwO[7]("stscsssq",(0x3e),4)))]then
(game:GetService(((OwO[7]("zsYtfcXt",(0xd9),3)) .. (OwO[7]("sAVWYccX",(0xd9),3)) .. (OwO[7]("sAbfXcYX",(0xd9),3)) .. (OwO[7]("DsVWVesX",(0xd9),3)) .. (OwO[7]("YX",(0xd9),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("zAYXYXGWGzesGzGsRYefezsG",(0xdd),2))),((OwO[7]("Dq",(0xd7),2))));
end
end
end);
AbilitiesShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("bWzeXVtzYVfG",(0xf8),2))),
TextXAlignment=((OwO[7]("GDseseAs",(0x9d),5)))
});
if(((2208*2719+5)%47)==0x13)then end
BuyGeppoButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("bARVDstXcbbctXWeVRbYzGXY",(0x76),3))),
Desc=((OwO[7]("qXqRXWXYfbfDfe",(0x1),6))),
Callback=function()
(game:GetService(((OwO[7]("RYReeAAV",(0xe0),2)) .. (OwO[7]("GqeReDeq",(0xe0),2)) .. (OwO[7]("GqcYesct",(0xe0),2)) .. (OwO[7]("RAeRRqeR",(0xe0),2)) .. (OwO[7]("ct",(0xe0),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("AtXffDfWWAWcze",(0x71),1))),((OwO[7]("VzVcYWGbeR",(0x8),2))));
end
});
BuyBusoHaki=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("VfAGAWGVDAqGssGtGYqAebYqXzVRVf",(0x69),1))),
Desc=((OwO[7]("GVGqRGRseqczcX",(0x6b),6))),
Callback=function()
(game:GetService(((OwO[7]("ezeReAcDsG",(0xce),2)) .. (OwO[7]("eecXeGAWAY",(0xce),2)) .. (OwO[7]("eseteseqsY",(0xce),2)) .. (OwO[7]("cDAt",(0xce),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("cVccAADAAWAsXY",(0xaf),2))),((OwO[7]("ssDXDzfq",(0x97),2))));
end
});
BuySoruButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("qXefcqDcczcRDqRbeefGYqYDfWzAbc",(0xf2),5))),
Desc=((OwO[7]("zRbWzVYeYRXAfq",(0x75),1))),
Callback=function()
(game:GetService(((OwO[7]("tfWtfsWV",(0x7f),4)) .. (OwO[7]("feWzWAfD",(0x7f),4)) .. (OwO[7]("fDWbtefD",(0x7f),4)) .. (OwO[7]("fbfVWAWc",(0x7f),4)) .. (OwO[7]("fD",(0x7f),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("fttfbDVWYAYcVe",(0xa1),1))),((OwO[7]("XcfffYXb",(0x46),6))));
end
});
BuyObservationHakiButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("AWRtGRAzeYecqXcWRtDVRccWDDGecW",(0x69),5))),
Desc=((OwO[7]("qAzAcAssYAGAbAss",(0x60),3))),
Callback=function()
(game:GetService(((OwO[7]("cGcGeXeqsqAe",(0x8),1)) .. (OwO[7]("GceRczeYDzss",(0x8),1)) .. (OwO[7]("Gzeqcfebst",(0x8),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("qGqDfXWbffWfbW",(0x6b),2))),((OwO[7]("VDeAsR",(0x2),3))));
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xf507) end
FightingStyleShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("WGfeztGWeszeGGYYWzqfWscA",(0x2d),3))),
TextXAlignment=((OwO[7]("sXsYRsWf",(0x1a),3)))
});
BuyBlackLegButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("zYWVRWbbYYeDYDRXAbRVeVDt",(0xfc),6))),
Desc=((OwO[7]("XXWVtqAssAstDVqR",(0xce),1))),
Callback=function()
(game:GetService(((OwO[7]("DbAADADtDcfVXRWqWc",(0x3c),1)) .. (OwO[7]("sWqeDGDXqXfbXqtD",(0x3c),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("XXbebzYczezWztbVVVbWbt",(0xdd),5))));
end
});
BuyElectroButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("zefftzVqAYAfGtAtqqscccRX",(0x40),1))),
Desc=((OwO[7]("cscRbebWbRVGYcXD",(0x59),1))),
Callback=function()
(game:GetService(((OwO[7]("ccstARsbDtDqqAqeqX",(0x59),6)) .. (OwO[7]("AbAqsWDAqWXXDGXW",(0x59),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("AbsXscstsDDDsXXsfWDG",(0x51),6))));
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xba39) end
BuyFishmanKarateButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("WcXAYXbszVGRVeVGeRYRGccqRfefsD",(0x1),6))),
Desc=((OwO[7]("eXcVbcbczbbzbWzq",(0xbc),5))),
Callback=function()
(game:GetService(((OwO[7]("AfAWszVb",(0xbe),3)) .. (OwO[7]("bXstczsY",(0xbe),3)) .. (OwO[7]("bXqXAzfY",(0xbe),3)) .. (OwO[7]("YfstebcY",(0xbe),3)) .. (OwO[7]("fY",(0xbe),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("eVDWDYcs",(0x7c),6)) .. (OwO[7]("AssfDzDb",(0x7c),6)) .. (OwO[7]("AfcbDXsA",(0x7c),6)) .. (OwO[7]("AzssstDs",(0x7c),6))));
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x42ed) end
BuyDragonClawButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("sbetWRDeYbzzqAcGXfefDAzs",(0x2c),3))),
Desc=((OwO[7]("sstbAtWczfXWqAVtAW",(0x59),3))),
Callback=function()
(game:GetService(((OwO[7]("bYtqzRzDzqVtVVYGRW",(0x14),2)) .. (OwO[7]("bDztVXzVVXVWGeGX",(0x14),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("tRfsAfWY",(0xfc),3)) .. (OwO[7]("fRzsWfcz",(0xfc),3)) .. (OwO[7]("zRWDbfWb",(0xfc),3)) .. (OwO[7]("bRWAffYb",(0xfc),3))),((OwO[7]("GXYtGYVYRcezeVeRAtRD",(0x9d),6))),((OwO[7]("Yf",(0xb7),6))));
(game:GetService(((OwO[7]("RfRseeeGRD",(0xab),6)) .. (OwO[7]("GARVeDebeq",(0xab),6)) .. (OwO[7]("GReteRcYRq",(0xab),6)) .. (OwO[7]("eGct",(0xab),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("RWefeceb",(0x96),5)) .. (OwO[7]("cceqeqeV",(0x96),5)) .. (OwO[7]("eWeRRGeW",(0x96),5)) .. (OwO[7]("eYeAcGet",(0x96),5))),((OwO[7]("fAXqWtXttYbfbWbzzqte",(0x1),6))),((OwO[7]("Xe",(0xbc),2))));
end
});
BuySuperhumanButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("WAYzftzqXfXzzefRWRbsfAfRbVfVWR",(0x1c),5))),
Desc=((OwO[7]("tbWetVtYtAbfbebczXzz",(0x54),4))),
Callback=function()
(game:GetService(((OwO[7]("XDXXqeXt",(0x5c),4)) .. (OwO[7]("qYXWXRqc",(0x5c),4)) .. (OwO[7]("qcXffYqc",(0x5c),4)) .. (OwO[7]("qfqtXRXG",(0x5c),4)) .. (OwO[7]("qc",(0x5c),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("bVYbGYeGGsGzRYRsGbRAGcGWGD",(0x7c),5))));
end
});
BuyDeathStepButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("DVDYAXeDtqYzRAYARVAtzsfbAWAe",(0xbb),3))),
Desc=((OwO[7]("YbGsRVRqebcVWtftYDDc",(0x52),6)) .. (OwO[7]("GbGsRVRceGcfcecqsfAR",(0x52),6))),
Callback=function()
(game:GetService(((OwO[7]("eteYeecAsV",(0xd0),2)) .. (OwO[7]("eGeDeVAXAz",(0xd0),2)) .. (OwO[7]("ecefecessz",(0xd0),2)) .. (OwO[7]("cAAf",(0xd0),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("VYVsYWceRbGzeteWDDAbAVDV",(0xcd),1))));
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x3750) end
BuySharkmanKarateButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("qWXbstftffDsWcWcqD",(0x12),2)) .. (OwO[7]("GtbVfXtqDcfDWzXW",(0x12),2))),
Desc=((OwO[7]("zRqXGzVfsD",(0xd3),1)) .. (OwO[7]("ttWWtzAGAc",(0xd3),1)) .. (OwO[7]("tcWXWRAssc",(0xd3),1)) .. (OwO[7]("WqtDtzAGsc",(0xd3),1))),
Callback=function()
(game:GetService(((OwO[7]("eYRRRtRAebeq",(0xf5),4)) .. (OwO[7]("RGGeRDebceRD",(0xf5),4)) .. (OwO[7]("GeGAeWefeG",(0xf5),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("AfRtRbcqeqcceqcccD",(0xff),4)) .. (OwO[7]("eWReAWcfezccesAf",(0xff),4))),((1<2)));
(game:GetService(((OwO[7]("bXVXGGGYcY",(0xe0),1)) .. (OwO[7]("YfVbGAGDce",(0xe0),1)) .. (OwO[7]("bfYfRYRRcq",(0xe0),1)) .. (OwO[7]("YzVX",(0xe0),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("tVRzzVWb",(0xff),3)) .. (OwO[7]("czWzfYGV",(0xff),3)) .. (OwO[7]("cYDbfYsV",(0xff),3)) .. (OwO[7]("bbfbWVfV",(0xff),3)) .. (OwO[7]("zV",(0xff),3))));
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xc150) end
BuyElectricClawButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("zfVDeqDYDDDAYVqtfsDbVWRe",(0xeb),3))),
Desc=((OwO[7]("GGWcbcqXRt",(0x1f),2)) .. (OwO[7]("RsRbRceWes",(0x1f),2)) .. (OwO[7]("GsRbRqRqcz",(0x1f),2)) .. (OwO[7]("GsRbRceVeR",(0x1f),2))),
Callback=function()
(game:GetService(((OwO[7]("bRbfzcVXVfVzVGYeRb",(0x12),2)) .. (OwO[7]("zXzzVWzGVWVbGAGW",(0x12),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("qYDeqDsDXYfVWGttWctVbVWGVzVebX",(0xf9),6))));
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x870f) end
BuyDragonTalonButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("tAqqARqGebqGsecVqVqbsXXDXDDf",(0x2f),2))),
Desc=((OwO[7]("qefDVsVsbz",(0xde),3)) .. (OwO[7]("ecGbVVbXDt",(0xde),3)) .. (OwO[7]("eeGbeYYXVt",(0xde),3)) .. (OwO[7]("eeGbVVGfWW",(0xde),3))),
Callback=function()
(game:GetService(((OwO[7]("GYYRYtYAGb",(0xd5),4)) .. (OwO[7]("YVYsVqGtGR",(0xd5),4)) .. (OwO[7]("GVVeYbYVGA",(0xd5),4)) .. (OwO[7]("YWYR",(0xd5),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("DcDRqVAVXYXRtAWfWqVXbVYVVWVD",(0x49),1))));
end
});
BuyGodHumanButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("AXeqetDzbszY",(0xca),1)) .. (OwO[7]("AqcDRXDzbDzs",(0xca),1)) .. (OwO[7]("ADRXcsDYbYYW",(0xca),1))),
Desc=((OwO[7]("teetXeqVzq",(0x7c),4)) .. (OwO[7]("zbzzzezqYb",(0x7c),4)) .. (OwO[7]("zAzXzDzqVb",(0x7c),4)) .. (OwO[7]("zXzRzezqVb",(0x7c),4))),
Callback=function()
(game:GetService(((OwO[7]("RRGXqRqW",(0x28),3)) .. (OwO[7]("fGRfRRbf",(0x28),3)) .. (OwO[7]("fGcWDRGf",(0x28),3)) .. (OwO[7]("WRRfGGWf",(0x28),3)) .. (OwO[7]("Gf",(0x28),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("RffRYfVGzfWRqfDceXRGbt",(0x98),3))));
end
});
if(((261*2939+3)%82)==0x25)then end
BuySanguineArtButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("WbtqGfzqezeRGbVAfffsVbfR",(0x68),3))),
Desc=((OwO[7]("sbDsqVqqXbfVGtYtsDbc",(0xf2),6)) .. (OwO[7]("DbDsqVqcXGfffefqtfWR",(0xf2),6))),
Callback=function()
(game:GetService(((OwO[7]("GXcXXDXqAAcsRcDcqc",(0x21),3)) .. (OwO[7]("efVDWqYsGsscGGRG",(0x21),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("DfDGAXDsqqXtfGftWtfqfebRbDWb",(0x15),6))),((1<2)));
(game:GetService(((OwO[7]("VqVfzcVbVA",(0xbd),4)) .. (OwO[7]("zDVzzYVcYf",(0xbd),4)) .. (OwO[7]("VDzWzAzDYb",(0xbd),4)) .. (OwO[7]("zeVf",(0xbd),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("GARtVcRGeeeDAtcDADAeAzqbqRAq",(0x6a),6))));
end
});
SwordShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("GqsbAf",(0x88),1))),
TextXAlignment=((OwO[7]("tYtWteWe",(0x19),6)))
});
BuyCutlassButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("qWetcRqzcYccbcYXYVRtRsGeGz",(0xf1),5))),
Desc=((OwO[7]("qGsWebcqbXVc",(0xd6),3))),
Callback=function()
(game:GetService(((OwO[7]("sfAtcsAV",(0x1f),4)) .. (OwO[7]("ceAzAAcD",(0x1f),4)) .. (OwO[7]("cDAbsecD",(0x1f),4)) .. (OwO[7]("cbcVAAAc",(0x1f),4)) .. (OwO[7]("cD",(0x1f),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("RfRWeeGGAfAVRA",(0x9d),6))),((OwO[7]("XDDfDYqbXbqYqA",(0x4d),4))));
end
});
BuyKatanaButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("GRGftRcXeRttbbGARfYsWbcR",(0xc8),3))),
Desc=((OwO[7]("sAseqWDfqbGY",(0xfa),1))),
Callback=function()
(game:GetService(((OwO[7]("RceGeVRA",(0xad),6)) .. (OwO[7]("etRRebct",(0xad),6)) .. (OwO[7]("etGcezeq",(0xad),6)) .. (OwO[7]("RVRRctcR",(0xad),6)) .. (OwO[7]("eq",(0xad),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("XAtbbsVDVDVGVs",(0xa4),1))),((OwO[7]("qYsGAWsWsDAA",(0x20),5))));
end
});
if(((826*1372+6)%56)>=0x38)then end
BuyIronMaceButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("AXRfGqqcezeRzqVfYqVtWebeVzVWRc",(0x6a),5))),
Desc=((OwO[7]("cceXcXzbzcVDVf",(0x53),1))),
Callback=function()
(game:GetService(((OwO[7]("qDXsfRWVWbfe",(0x2f),6)) .. (OwO[7]("XqqYfffcttWR",(0x2f),6)) .. (OwO[7]("XRfbfYtftY",(0x2f),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("DesXscsVDGqAqc",(0x2a),5))),((OwO[7]("fsWtWfWzVGXGWtzAzR",(0xd4),5))));
end
});
BuyDualKatanaButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("qstVbWfXbXbDcqRteA",(0xe1),4)) .. (OwO[7]("YRAeebRtGzRsRzeY",(0xe1),4))),
Desc=((OwO[7]("eDczcAAYAGsXDb",(0xf0),2))),
Callback=function()
(game:GetService(((OwO[7]("cAGDRGGRGccA",(0x87),5)) .. (OwO[7]("GqRqGsGfcfec",(0x87),5)) .. (OwO[7]("GfRRGRGWGY",(0x87),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("YqbzzezqYsRRGW",(0xb5),1))),((OwO[7]("WYcsRtDGAqcYWqRfRYqARf",(0x2a),3))));
end
});
if(((2053*3267+6)%77)==0x26)then end
BuyTripleKatanaButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("bsGVRWVX",(0x31),4)) .. (OwO[7]("YAGeDcsW",(0x31),4)) .. (OwO[7]("AAAestsq",(0x31),4)) .. (OwO[7]("fzDqsDsX",(0x31),4)) .. (OwO[7]("sbAAsD",(0x31),4))),
Desc=((OwO[7]("YftDXcffRsXeYV",(0xcb),3))),
Callback=function()
(game:GetService(((OwO[7]("fGWYttbXtDtb",(0x15),6)) .. (OwO[7]("WRffWctzbsbt",(0x15),6)) .. (OwO[7]("WtWDtfbczf",(0x15),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("RWcVAqDXDGDeDq",(0x22),1))),((OwO[7]("zRVqVcGYYsYXbDRAeAcRccAscG",(0x93),6))));
end
});
if(((764*1087+3)%56)>=0x38)then end
BuyPipeButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("XVfefAXAYzGYccGsRsse",(0x5),6))),
Desc=((OwO[7]("GbfzeVqVAXzfqWtW",(0x8f),3))),
Callback=function()
(game:GetService(((OwO[7]("VDbezWYR",(0xb6),1)) .. (OwO[7]("zzbAbtVf",(0xb6),1)) .. (OwO[7]("zRbcYfVf",(0xb6),1)) .. (OwO[7]("ztzsbtYW",(0xb6),1)) .. (OwO[7]("zR",(0xb6),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("csGYRARfcqscsA",(0xf3),1))),((OwO[7]("YWYVVAYA",(0x6d),5))));
end
});
BuyDualHeadedBladeButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("GVsqAzGfscDqfGWA",(0x47),5)) .. (OwO[7]("XqXYbGWsXYtDtGtA",(0x47),5)) .. (OwO[7]("XebcWeXRXttctR",(0x47),5))),
Desc=((OwO[7]("RXGzGDRtRARseWeY",(0xb0),4))),
Callback=function()
(game:GetService(((OwO[7]("fAXDXGfffRWb",(0x6a),4)) .. (OwO[7]("XsqqftfRWqft",(0x6a),4)) .. (OwO[7]("qqXffYfVfs",(0x6a),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("fffWWeXGbfbVfA",(0x1d),6))),((OwO[7]("bGVetWbbtYVq",(0x45),2)) .. (OwO[7]("YXtttRbfbcbD",(0x45),2)) .. (OwO[7]("tWtebbbXYf",(0x45),2))));
end
});
BuyBisentoButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("eDGsGfqcecczceGWescbeeAtAz",(0xac),1))),
Desc=((OwO[7]("bWbRzXzczDVzVeYYYRGs",(0x47),2))),
Callback=function()
(game:GetService(((OwO[7]("GDcAeVcqcR",(0x10),5)) .. (OwO[7]("cqcGeWcVcb",(0x10),5)) .. (OwO[7]("GqescRefcf",(0x10),5)) .. (OwO[7]("cccA",(0x10),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("XVtqbzXqetRebW",(0x99),3))),((OwO[7]("sADeDsDsXbXtDz",(0x54),6))));
end
});
BuySoulCaneButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("bDbAVXGzeqVeVGYzRGbWbXfAzezeWs",(0xe3),2))),
Desc=((OwO[7]("DeDWDADsqWqY",(0xa),4))),
Callback=function()
(game:GetService(((OwO[7]("WbfVXXXf",(0xc3),5)) .. (OwO[7]("fqfXfffR",(0xc3),5)) .. (OwO[7]("ftfYWtfR",(0xc3),5)) .. (OwO[7]("fRXfffXe",(0xc3),5)) .. (OwO[7]("ft",(0xc3),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("cDReRcRAcAsDAt",(0xf6),1))),((OwO[7]("cfcXeRczqVRXcfeteq",(0xd),5))));
end
});
GunShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("sVDReG",(0x6a),2))),
TextXAlignment=((OwO[7]("zVzfzRbR",(0xfa),6)))
});
BuySlingshotButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("fWbczYWzzzVtAzcfcRcRAzcDADAAAA",(0xf6),4))),
Desc=((OwO[7]("zeVtVAYfGtYc",(0xa0),6))),
Callback=function()
(game:GetService(((OwO[7]("YeDzzsAYDs",(0x37),3)) .. (OwO[7]("eeYzfsGYqD",(0x37),3)) .. (OwO[7]("qeXbeAsVqs",(0x37),3)) .. (OwO[7]("AYcD",(0x37),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("WtbsXVqtfeDbqs",(0x26),3))),((OwO[7]("tYXstYtztqWVteWXtG",(0x4c),5))));
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x3061) end
BuyMusketButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("XWtcbYfzbzztccRGRqeAcYes",(0xe6),4))),
Desc=((OwO[7]("GbfGeAGfzbWR",(0x94),3))),
Callback=function()
(game:GetService(((OwO[7]("fVWbbDzYzf",(0xdc),5)) .. (OwO[7]("WYWXbezDzA",(0xdc),5)) .. (OwO[7]("fYtzzfbRzR",(0xdc),5)) .. (OwO[7]("WtWb",(0xdc),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("qbXtqcWsXbXqbR",(0x6d),2))),((OwO[7]("cXqzqRAAqXGY",(0xac),3))));
end
});
BuyFintlockButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("qVXzXXXeXRfVWWWVztqXDDAeXGXGsc",(0x35),2))),
Desc=((OwO[7]("cecWcGAfcsAYAA",(0xda),4))),
Callback=function()
(game:GetService(((OwO[7]("DRAcsfqG",(0x37),1)) .. (OwO[7]("sWAsAXDX",(0x37),1)) .. (OwO[7]("sDAeqWDX",(0x37),1)) .. (OwO[7]("sbsAAXqt",(0x37),1)) .. (OwO[7]("sD",(0x37),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("YfGXYGeeGfGAAV",(0xf0),2))),((OwO[7]("YzYVGcRfeWezeRczRG",(0xa5),6))));
end
});
if(((2192*1588+1)%68)==0xf)then end
BuyRefinedFintlockButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("YzeDceGGcGAVWRfc",(0x59),4)) .. (OwO[7]("qYqRqRXYXszVtzfY",(0x59),4)) .. (OwO[7]("DqDDqcqsXDXc",(0x59),4))),
Desc=((OwO[7]("sbscDWDsqXqfXe",(0xca),2))),
Callback=function()
(game:GetService(((OwO[7]("RseqXfzWczzb",(0x8e),3)) .. (OwO[7]("DAXAGfXtebVY",(0x8e),3)) .. (OwO[7]("VqcfbtAbGY",(0x8e),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("WbttWczstbtqYR",(0x3d),2))),((OwO[7]("fzVcbfbYtsRX",(0x4a),3)) .. (OwO[7]("XbVcbfbzVRqt",(0x4a),3)) .. (OwO[7]("VffYRsYt",(0x4a),3))));
end
});
BuyCanonButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("eVqqDzefqcGqYqzGzGzszqbt",(0x57),5))),
Desc=((OwO[7]("zfbRbqzbzszDVtVG",(0x71),4))),
Callback=function()
(game:GetService(((OwO[7]("VfbtVRVXRV",(0xbf),1)) .. (OwO[7]("zXbYVsVRRc",(0xbf),1)) .. (OwO[7]("VXzWYVYDRD",(0xbf),1)) .. (OwO[7]("zbbt",(0xbf),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("sDsqqYszXDftDR",(0x50),6))),((OwO[7]("RXeYsYAWqXqA",(0x1f),1))));
end
});
BuyKabuchaButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("VRYRYsRGGDRVGRqYXRtsXqfqzA",(0x83),6))),
Desc=((OwO[7]("RbWsbAzXqYDqqzGsGe",(0x15),5))),
Callback=function()
(game:GetService(((OwO[7]("tXteWAtz",(0xcd),5)) .. (OwO[7]("XctAtsWs",(0xcd),5)) .. (OwO[7]("XYtcXqWs",(0xcd),5)) .. (OwO[7]("XsWststD",(0xcd),5)) .. (OwO[7]("XY",(0xcd),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("fRscWstqtfRtAzez",(0x7e),3)) .. (OwO[7]("bReefsqDzfeXbzeV",(0x7e),3))),((OwO[7]("VYbcYtVtVYGXGDcVcG",(0xbe),1))),((OwO[7]("cq",(0x37),5))));
(game:GetService(((OwO[7]("DAtsYceczc",(0x81),3)) .. (OwO[7]("tAestcDcbG",(0x81),3)) .. (OwO[7]("VAsAGecebc",(0x81),3)) .. (OwO[7]("ecXG",(0x81),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("eeGRGtcA",(0xa),5)) .. (OwO[7]("GtGYGYcD",(0xa),5)) .. (OwO[7]("ReGfcXce",(0xa),5)) .. (OwO[7]("RqGbRXcc",(0xa),5))),((OwO[7]("RWYDGVGVRWGcRcRRRR",(0xe1),4))),((OwO[7]("WR",(0xf5),3))));
end
});
StatsShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("zWeGRWVfcqet",(0x34),4))),
TextXAlignment=((OwO[7]("qqDcDqDV",(0x47),4)))
});
ResetStatsShopButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("YDeXzVGeAGVeeeeWYqDXDsRW",(0x7d),2))),
Desc=((OwO[7]("DWbccWRDXefzfffcWX",(0x24),4))),
Callback=function()
(game:GetService(((OwO[7]("bRzGVbYfVqVz",(0xe4),6)) .. (OwO[7]("zebWzAVVYDYb",(0xe4),6)) .. (OwO[7]("zbzqVWYAGW",(0xe4),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("GfRqRsXR",(0xd2),3)) .. (OwO[7]("efsqYsRc",(0xd2),3)) .. (OwO[7]("DfeAfsXe",(0xd2),3)) .. (OwO[7]("qfeDbsze",(0xd2),3))),((OwO[7]("GWeVsXsAqWDc",(0x22),1))),((OwO[7]("Wq",(0xef),5))));
(game:GetService(((OwO[7]("Xqtzttze",(0x95),1)) .. (OwO[7]("tbttWWbW",(0x95),1)) .. (OwO[7]("tGtbfXbW",(0x95),1)) .. (OwO[7]("tWWWWWzf",(0x95),1)) .. (OwO[7]("tG",(0x95),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("bDbAzcVbVXRf",(0x25),2)) .. (OwO[7]("bcVzzeztVcVD",(0x25),2)) .. (OwO[7]("zeztVczA",(0x25),2))),((OwO[7]("qWqGqADWqeqz",(0x2e),5))),((OwO[7]("GA",(0xba),4))));
end
});
RandomRaceShopButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("tsbcbfWszbYqWzfGtfzqWftA",(0x94),5))),
Desc=((OwO[7]("zGAfWGfbYqGcGARfRV",(0x9a),4))),
Callback=function()
(game:GetService(((OwO[7]("zsVAYGGzGtYR",(0xd0),6)) .. (OwO[7]("VDzVYXYeRWGG",(0xd0),6)) .. (OwO[7]("VGYtYVRXRV",(0xd0),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("zbYqYfVD",(0x73),5)) .. (OwO[7]("YsYfYzVA",(0x73),5)) .. (OwO[7]("VbYYbWVG",(0x73),5)) .. (OwO[7]("VfYWVWVR",(0x73),5))),((OwO[7]("ctezRsezescW",(0x1),4))),((OwO[7]("Xq",(0x5f),5))));
(game:GetService(((OwO[7]("sqDcqGqVDA",(0x5d),6)) .. (OwO[7]("seDbqAqWqs",(0x5d),6)) .. (OwO[7]("sYqfqYXzDs",(0x5d),6)) .. (OwO[7]("qVXf",(0x5d),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("qVssAqAGAtAY",(0x24),5)) .. (OwO[7]("sfsXsAAqqeAX",(0x24),5)) .. (OwO[7]("AtsXsAAq",(0x24),5))),((OwO[7]("cYRGcsfqYttY",(0xed),3))),((OwO[7]("qY",(0x32),6))));
end
});
AccessoriesShopSection=_UWQCJ.ShopTab:Section({
Title=((OwO[7]("YRVDWtzqYftb",(0xdb),2))),
TextXAlignment=((OwO[7]("WYtAbbVb",(0x48),2)))
});
BuyBlackCapeButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("XGbVbVfR",(0xf7),2)) .. (OwO[7]("GXcfbebG",(0xf7),2)) .. (OwO[7]("AAGGRYeX",(0xf7),2)) .. (OwO[7]("GYGtRRcD",(0xf7),2))),
Desc=((OwO[7]("qVfGbWezGDDXRc",(0x26),3))),
Callback=function()
(game:GetService(((OwO[7]("efescecGeD",(0x9b),6)) .. (OwO[7]("RAeVcDcbcq",(0x9b),6)) .. (OwO[7]("RRctcRAYeq",(0x9b),6)) .. (OwO[7]("cGAt",(0x9b),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("YbzAVzbVYVRXGz",(0xbc),1))),((OwO[7]("RVeeebGqYzARAesfDzAb",(0x75),6))));
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x78cf) end
BuySwordsmanHatButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("XXzfbqtcVzVRGzebcqcq",(0xa),5)) .. (OwO[7]("GARVGqcDcWqRRDcWeb",(0xa),5))),
Desc=((OwO[7]("sDsVsYDfDeDcqXqz",(0xfe),4))),
Callback=function()
(game:GetService(((OwO[7]("fsWYbzbbYWVs",(0xa3),1)) .. (OwO[7]("WDtVzXbAbGYe",(0xa3),1)) .. (OwO[7]("WXtXzbbqYD",(0xa3),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("DYWzqWVteDWARR",(0x42),3))),((OwO[7]("eYGVGfRRGARVGqcDcWqRRDcWeb",(0x84),5))));
end
});
BuyTomoeRingButton=_UWQCJ.ShopTab:Button({
Title=((OwO[7]("YtteWARX",(0x57),1)) .. (OwO[7]("WWtDszfc",(0x57),1)) .. (OwO[7]("qVDfDbzb",(0x57),1)) .. (OwO[7]("ARDYDqft",(0x57),1))),
Desc=((OwO[7]("XqWcWftbscseDsDX",(0xc7),1))),
Callback=function()
(game:GetService(((OwO[7]("zfzWzVzRVcGz",(0x21),2)) .. (OwO[7]("bXVGzDVbzAYV",(0x21),2)) .. (OwO[7]("zVzcVGzDVG",(0x21),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("bfGtRXRzcceYsG",(0xef),1))),((OwO[7]("AtstsYAReXDDXfXGftXf",(0x4a),6))));
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xac8d) end
CombatTabSection=_UWQCJ.CombatTab:Section({
Title=((OwO[7]("RcetzeeqAVVq",(0xa3),2))),
TextXAlignment=((OwO[7]("ARczcRcX",(0x11),4)))
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xd7c0) end
PlayerInServerTotalParagraph=_UWQCJ.CombatTab:Paragraph({
Title=((OwO[7]("bDVffqzzVbtbYYRRbY",(0xca),2)) .. (OwO[7]("bDVbfqVeGGtbRtGcbG",(0xca),2))),
Desc=((OwO[7]("YA",(0xa8),4)))
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
for AwPk,nTL in pairs((game:GetService(((OwO[7]("WVWDWebYtGbAtR",(0xe),6))))):GetPlayers())do
if AwPk==((12+0x1e9)-0x1e9)then
PlayerInServerTotalParagraph:SetDesc(AwPk..((OwO[7]("XVqAfX",(0x22),4)))..((OwO[7]("qsXz",(0x23),6)))..((OwO[7]("RezbGGcscV",(0xcb),3))));
elseif AwPk==(0x186-0x185)then
PlayerInServerTotalParagraph:SetDesc(AwPk..((OwO[7]("YbGAGV",(0x91),6)))..((OwO[7]("zzzs",(0xcb),6))));
else
PlayerInServerTotalParagraph:SetDesc(AwPk..((OwO[7]("GWYeRX",(0x48),2)))..((OwO[7]("XDGz",(0x69),3))));
end
end
end);
end
end);
local uDtgP={};
if OwO[6](OwO[10][1])~=2307926948 then error(0xe37b) end
for qiQQc,wos in pairs((game:GetService(((OwO[7]("DVsqsfsbAqszsY",(0xa3),5))))):GetChildren())do
table.insert(uDtgP,wos.Name);
end
SelectedPlayerDropdown=_UWQCJ.CombatTab:Dropdown({
Title=((OwO[7]("XzfbDbWYbRqYtAVfXsYfGffq",(0xf0),2))),
Values=uDtgP,
Value=tostring(uDtgP[(0x14f-0x14e)]),
Callback=function(AZl)
_G.SelectedPlayer=AZl;
end
});
RefreshPlayerButton=_UWQCJ.CombatTab:Button({
Title=((OwO[7]("eRcYGzAtGDcc",(0xa6),1)) .. (OwO[7]("eccfRcAXcVcs",(0xa6),1)) .. (OwO[7]("eRcYezAscRet",(0xa6),1))),
Callback=function()
uDtgP={};
for _Temx,JIOXq in pairs((game:GetService(((OwO[7]("RWsRARDWDcqtXY",(0x30),1))))):GetChildren())do
table.insert(uDtgP,JIOXq.Name);
end
SelectedPlayerDropdown:Refresh(uDtgP);
end
});
if(((3218*926+6)%84)==0x24)then end
SpectatePlayerToggle=_UWQCJ.CombatTab:Toggle({
Title=((OwO[7]("eWcfGfAbDVRbDtseecfzqYcs",(0x53),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_GGjd)
SpectatePlys=_GGjd;
repeat
wait((0.1+0x0));
(game:GetService(((OwO[7]("bYzXzRzfzzVbVbVDGs",(0x14),2))))).Camera.CameraSubject=
((game:GetService(((OwO[7]("tYtVWAtRzVzbVe",(0x8b),1))))):FindFirstChild(_G.SelectedPlayer)).Character.Humanoid;
until SpectatePlys==((not(0x0==0x0)))or(not(game:GetService(((OwO[7]("tVtDtezYbGzAbR",(0xfe),6))))):FindFirstChild(_G.SelectedPlayer));
(game:GetService(((OwO[7]("ezGXRDGWRzRtGfcDcq",(0x5),5))))).Camera.CameraSubject=
(game:GetService(((OwO[7]("zRtWDeqbfAYYzs",(0xa7),3))))).LocalPlayer.Character.Humanoid;
end
});
TeleportToPlayerToggle=_UWQCJ.CombatTab:Toggle({
Title=((OwO[7]("ReAYsGRAqWDDGbDDszGbDDqbcqqRDW",(0xbf),5))),
Value=((2<1)),
Callback=function(Q2h)
_G.TeleportToPlayer=value;
pcall(function()
if _G.TeleportToPlayer then
repeat
TweenPlayer((game:GetService(((OwO[7]("tWtttsWXttWfWt",(0x4d),5)))))[_G.SelectedPlayer].Character.HumanoidRootPart.CFrame);
wait();
until _G.TeleportToPlayer==(((1+1)==0x1))or
(not(game:GetService(((OwO[7]("tXtftcWDtfWtts",(0x4e),5))))):FindFirstChild(_G.SelectedPlayer));
end
StopTween(_G.TeleportToPlayer);
end);
end
});
local iG1={};
if OwO[6](OwO[10][2])~=4189519857 then error(0xdeef) end
if World1 then
iG1={((OwO[7]("sfqWAYceAsbDztRY",(0x1d),3))),((OwO[7]("GssAAGsDsesb",(0x1e),5))),((OwO[7]("tRfGXeXqXbXXbWXcttWDtG",(0xc4),5))),((OwO[7]("WqqAGszeWeRe",(0xc1),3))),((OwO[7]("ADqGqVfVfDtGYXfzzqbzYXVDVzRX",(0x54),1))),((OwO[7]("XeDDDzqGqXqt",(0x4a),4))),((OwO[7]("tzYfesfRtbctbRfGVzzfDD",(0x24),3))),
((OwO[7]("AcAbADqDDVDbqXDDXVWf",(0x8a),2))),((OwO[7]("cqcDszADszDXDeDDWf",(0x94),2))),((OwO[7]("RReAcsDfqYAGsbsbsAAcGARG",(0x19),5))),((OwO[7]("AGczeAXeDVAfAsssszDbWsWX",(0x17),4))),((OwO[7]("YYVsceAsARssDsAAeAXDXRqe",(0x50),6))),((OwO[7]("fAtcWqtXWqzt",(0x58),5))),((OwO[7]("cAVzWeetbGWfGzXcWbGsqWccXW",(0x29),3))),
((OwO[7]("bzVtVDVW",(0x76),5)) .. (OwO[7]("VWWszsVV",(0x76),5)) .. (OwO[7]("VbVGYGWY",(0x76),5)) .. (OwO[7]("zRYDVVVV",(0x76),5)) .. (OwO[7]("YDVR",(0x76),5))),((OwO[7]("qVAADtDYXGXDXctcVGYGbYzzVs",(0x42),1))),((OwO[7]("AbDWfAfDXGYVfcztbXbq",(0x5b),1))),((OwO[7]("WsWetDteteVcRcVXzeGt",(0x28),2)))};
elseif World2 then
iG1={((OwO[7]("RqRXRGDWAbececcf",(0xef),4))),((OwO[7]("bWYtRYGGGAszefRqGtRs",(0x7c),5))),((OwO[7]("WWWzfqzYYqtctcztYY",(0x3d),2))),((OwO[7]("GfqDYqtAVssefcGe",(0x11),3)) .. (OwO[7]("RfYDXqRszsseXRDA",(0x11),3))),((OwO[7]("RcYeGeGtGAGARGRzDRcAebeRcX",(0xdd),4))),((OwO[7]("DtcsAqsbsXWtDDsDDbqW",(0x26),4))),((OwO[7]("bstYteWDtGtetG",(0x8f),4))),
((OwO[7]("zzzeVqYVYqGbGeRVYt",(0xc7),6))),((OwO[7]("AAqAqsDqDtDWebAGXsfYfRfcfV",(0x33),5))),((OwO[7]("bRWctGGAzDbGbAbRez",(0x99),4)) .. (OwO[7]("zXtttWtDtszzzWzW",(0x99),4))),((OwO[7]("zVfeYAtXsWYzfAqsRDqWsY",(0x2d),3))),((OwO[7]("WbefAsVeYfAfAsRGDbGXsq",(0x14),3))),((OwO[7]("bXWcWDYGzebftbtGbzzf",(0x85),4))),
((OwO[7]("GResAYAq",(0x23),1)) .. (OwO[7]("eXcVAfAs",(0x23),1)) .. (OwO[7]("efDWqAsc",(0x23),1)) .. (OwO[7]("etetscAA",(0x23),1))),((OwO[7]("RDGzGeRtRYDAAGeteqcqcYAV",(0xef),4))),((OwO[7]("VzYGYbGGRGYYzYcRcbezYcAsscsqAA",(0x78),6)))};
elseif World3 then
iG1={((OwO[7]("ceecetetcWcfcY",(0x3),4))),((OwO[7]("YDbbzezfXWbcYtVDYG",(0x67),5))),((OwO[7]("AzXsfRfGXWztWbfqXqXW",(0xbd),5))),((OwO[7]("WtXsDYtzbzzVzDzzbX",(0xfa),6)) .. (OwO[7]("fqWAWtqRbYztbGfs",(0xfa),6))),((OwO[7]("AeRsAAzfYtqzDz",(0xce),3))),((OwO[7]("bRbzWfXsVGVYGzXsGGXzbXDq",(0x94),3))),
((OwO[7]("AGAGAYsXsbqAtYqYqYXtqqfRfWfAbR",(0x69),2))),((OwO[7]("AscReecVczARAqfGqeDfsbsGDzqf",(0x11),4))),((OwO[7]("tYtetbVeRbzVzqGX",(0x2f),2)) .. (OwO[7]("tbtfbzbfbfYWeWzA",(0x2f),2))),((OwO[7]("GcefsYqsGWccecVbAeqfGYzsGX",(0x7a),3))),((OwO[7]("XfDGDtDDtGfbDqqcXcXtfW",(0x40),4))),
((OwO[7]("VRVVYeYVYVeYsYRsRVeRebsY",(0xde),2))),((OwO[7]("cRzRVRqRAGWcYseGcRzRVRXc",(0xc0),3))),((OwO[7]("XfqfqbqcbRfqqDXbXsftfbfG",(0x51),4))),((OwO[7]("bRYWRWGfcVeWRqqVAeqWDb",(0xe5),1)))};
end
if(((2320*2688+5)%25)==0x1)then end
SelectedTeleportIslandDropdown=_UWQCJ.TeleportTab:Dropdown({
Title=((OwO[7]("XXzAbVWbtDXfYDtAfeRfsVDz",(0x9),1))),
Values=iG1,
Value=iG1[(0x316-0x315)],
Callback=function(_Tjnn)
_G.SelectIsland=_Tjnn;
end
});
if(((3300*886+5)%29)==0x4)then end
AutoTeleportToIslandToggle=_UWQCJ.TeleportTab:Toggle({
Title=((OwO[7]("eYeWsqRDcDqesfeDfGceAWtbqbfRbe",(0x91),6))),
Value=((not(0x0==0x0))),
Callback=function(_jYy)
_G.TeleportIsland=_jYy;
if _G.TeleportIsland then
repeat
wait();
if _G.SelectIsland==((OwO[7]("WDtYtsWebezsVfzG",(0xf6),6)))then
TweenPlayer(CFrame.new((979.79895019531*1.0),(16.516613006592+0x1-0x1),(1429.0466308594+0x0)));
elseif _G.SelectIsland==((OwO[7]("eARsRfRqRqes",(0xf5),4)))then
TweenPlayer(CFrame.new(-(2566.4296875+0x0),(6.8556680679321+0x0),(2045.2561035156*1.0)));
elseif _G.SelectIsland==((OwO[7]("qstXGzseARefDzXRtstfXY",(0x2c),3)))then
TweenPlayer(CFrame.new(-(690.33081054688+0x0),(15.09425163269+0x0),(1582.2380371094+0x0)));
elseif _G.SelectIsland==((OwO[7]("scDcDqqqXqDs",(0x54),6)))then
TweenPlayer(CFrame.new(-(1612.7957763672*1.0),(36.852081298828*1.0),(149.12843322754*1.0)));
elseif _G.SelectIsland==((OwO[7]("tDbRbAVXVRVqVztGGVRDRbeDeDRD",(0xa9),6)))then
TweenPlayer(CFrame.new(-(1181.3093261719+0x0),(4.7514905929565*1.0),(3803.5456542969+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("zeYDVcYXVXYc",(0xef),5)))then
TweenPlayer(CFrame.new((944.15789794922+0x1-0x1),(20.919729232788+0x0),(4373.3002929688+0x0)));
elseif _G.SelectIsland==((OwO[7]("fGzXzDzttYbtGDRAGWcGes",(0xa7),1)))then
TweenPlayer(CFrame.new((1347.8067626953+0x1-0x1),(104.66806030273+0x0),-(1319.7370605469+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("RzsVqRbRfsGqffGWsztz",(0x1e),3)))then
TweenPlayer(CFrame.new(-(4914.8212890625*1.0),(50.963626861572*1.0),(4281.0278320313+0x0)));
elseif _G.SelectIsland==((OwO[7]("VYbDYWYbVcVVYYYeVf",(0xec),5)))then
TweenPlayer(CFrame.new(-(1427.6203613281+0x0),(7.2881078720093+0x1-0x1),-(2792.7722167969*1.0)));
elseif _G.SelectIsland==((OwO[7]("VAGbbYbbzGzbzbGzczVtYGRY",(0xe),2)))then
TweenPlayer(CFrame.new(-(4869.1025390625+0x0),(733.46051025391+0x0),-(2667.0180664063+0x0)));
elseif _G.SelectIsland==((OwO[7]("fbRqbzGqsRqteARzVzzeGzeA",(0x66),3)))then
(game:GetService(((OwO[7]("RAebAbAcqt",(0x24),1)) .. (OwO[7]("eseXAXAWqD",(0x24),1)) .. (OwO[7]("Rsczscszqc",(0x24),1)) .. (OwO[7]("eReb",(0x24),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("fqXzqcffsVRAWtqcsDcbtcXXzVYstW",(0xea),3))),Vector3.new(
-(4607.82275+0x0),(872.54248+0x1-0x1),-(1667.55688+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("WRfVXsVcbYWWWDtDtVbzGDGX",(0x78),4)))then
(game:GetService(((OwO[7]("bzzfzDzAzW",(0xf7),6)) .. (OwO[7]("bXbeVWzGVt",(0xf7),6)) .. (OwO[7]("tszYzsVczt",(0xf7),6)) .. (OwO[7]("zAVY",(0xf7),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("GeRXGtReGRReRWeVGDeReGcVcecWec",(0x2),5))),Vector3.new(
-(7894.6176757813+0x1-0x1),(5547.1416015625*1.0),-(380.29119873047+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("bDVRYfVVYsVf",(0x6f),5)))then
TweenPlayer(CFrame.new((4875.330078125*1.0),(5.6519818305969+0x0),(734.85021972656*1.0)));
elseif _G.SelectIsland==((OwO[7]("YtYDGfRzRDebReVscYAAAqsWAY",(0x7d),6)))then
TweenPlayer(CFrame.new(-(5247.7163085938*1.0),(12.883934020996+0x0),(8504.96875+0x0)));
elseif _G.SelectIsland==((OwO[7]("VsWXARYfWRtW",(0x98),3)) .. (OwO[7]("VsWXARYXsRfW",(0x98),3)) .. (OwO[7]("WRDfGRqfqGqt",(0x98),3)))then
(game:GetService(((OwO[7]("ftXcWzWeWcWqtWbbzD",(0x48),2)) .. (OwO[7]("fefqWAWWWAWDzVbA",(0x48),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("DAqDqYqGXsXbXGtAfGfYfDtbWAtAtq",(0x5a),4))),Vector3.new(
(61163.8515625+0x0),(11.6796875+0x0),(1819.7841796875+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("eceqesRXYVAssfsWDDqfXfXbDb",(0x59),6)))then
TweenPlayer(CFrame.new((5127.1284179688+0x1-0x1),(59.501365661621+0x1-0x1),(4105.4458007813+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("qGXtXAqGAqWtWqWctcWq",(0x1b),6)))then
TweenPlayer(CFrame.new(-(1442.16553*1.0),(29.8788261+0x1-0x1),-(28.3547478*1.0)));
elseif _G.SelectIsland==((OwO[7]("AtAXsbsXsXXftfqVqXfR",(0x92),2)))then
TweenPlayer(CFrame.new(-(2850.20068+0x1-0x1),(7.39224768+0x0),(5354.99268+0x0)));
elseif _G.SelectIsland==((OwO[7]("VVbYbRXRVzbWbVYG",(0xe5),5)))then
TweenPlayer(CFrame.new(-(380.47927856445*1.0),(77.220390319824+0x1-0x1),(255.82550048828*1.0)));
elseif _G.SelectIsland==((OwO[7]("fWfXYXtsRcVsGAseqeXe",(0x91),3)))then
TweenPlayer(CFrame.new(-(11.311455726624+0x0),(29.276733398438*1.0),(2771.5224609375*1.0)));
elseif _G.SelectIsland==((OwO[7]("qWqzDqWYbqXcXcWtbY",(0x6d),2)))then
TweenPlayer(CFrame.new((3780.0302734375+0x1-0x1),(22.652164459229+0x1-0x1),-(3498.5859375*1.0)));
elseif _G.SelectIsland==((OwO[7]("bDzWzqzAYXzt",(0xea),6)) .. (OwO[7]("bDbetqfcYtYb",(0xea),6)) .. (OwO[7]("VXVeVsGX",(0xea),6)))then
TweenPlayer(CFrame.new(-(483.73370361328+0x0),(332.0383605957+0x0),(595.32708740234+0x0)));
elseif _G.SelectIsland==((OwO[7]("qGsYsRsGscAfAcAVGVqfAqqWqY",(0x1f),5)))then
TweenPlayer(CFrame.new((2284.4140625+0x1-0x1),(15.152037620544*1.0),(875.72534179688+0x0)));
elseif _G.SelectIsland==((OwO[7]("AzRqcfcVcWXzsXAXAVsb",(0x8),4)))then
TweenPlayer(CFrame.new(-(2448.5300292969+0x0),(73.016105651855*1.0),-(3210.6306152344+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("WYfffbXGfWfbfW",(0x69),4)))then
TweenPlayer(CFrame.new((424.12698364258+0x1-0x1),(211.16171264648+0x0),-(427.54049682617+0x0)));
elseif _G.SelectIsland==((OwO[7]("WzXAXAtWWRWbWftGWt",(0xcb),5)))then
TweenPlayer(CFrame.new(-(1503.6224365234+0x1-0x1),(219.7956237793*1.0),(1369.3101806641*1.0)));
elseif _G.SelectIsland==((OwO[7]("WRXRtbWDzVzYXzzfYGRWRXGect",(0x7f),1)))then
TweenPlayer(CFrame.new(-(5622.033203125*1.0),(492.19604492188+0x1-0x1),-(781.78552246094+0x0)));
elseif _G.SelectIsland==((OwO[7]("VbfbWtWcbsGYtqtDVG",(0x3c),2)) .. (OwO[7]("fsWRtGWAtRtRbVVq",(0x3c),2)))then
TweenPlayer(CFrame.new((753.14288330078+0x1-0x1),(408.23559570313+0x0),-(5274.6147460938+0x0)));
elseif _G.SelectIsland==((OwO[7]("tRWRWfWRfzVXYeYbVXGVGt",(0x89),1)))then
TweenPlayer(CFrame.new(-(6127.654296875*1.0),(15.951762199402+0x0),-(5040.2861328125+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("tzWqAVqWbARtXesbbseVbA",(0x87),3)))then
TweenPlayer(CFrame.new((923.40197753906*1.0),(125.05712890625*1.0),(32885.875+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("sstcWGsVbzqftzqqWsfR",(0x72),3)))then
TweenPlayer(CFrame.new((6148.4116210938+0x0),(294.38687133789*1.0),-(6741.1166992188+0x0)));
elseif _G.SelectIsland==((OwO[7]("RfXRRWeeRzbsXYfA",(0x87),3)) .. (OwO[7]("GfeGAtResbqDqtRD",(0x87),3)))then
TweenPlayer(CFrame.new(-(3032.7641601563*1.0),(317.89672851563+0x1-0x1),-(10075.373046875*1.0)));
elseif _G.SelectIsland==((OwO[7]("tzbGbbzGVGbYWYGXGGRzRDGR",(0xc3),6)))then
TweenPlayer(CFrame.new((4816.8618164063+0x0),(8.4599885940552+0x1-0x1),(2863.8195800781+0x0)));
elseif _G.SelectIsland==((OwO[7]("XGXzfRfzfzbVYVWbtRzGRWzXzWzDGf",(0x2a),2)))then
TweenPlayer(CFrame.new(-(288.74060058594+0x0),(49326.31640625*1.0),-(35248.59375*1.0)));
elseif _G.SelectIsland==((OwO[7]("bszbbDYteDVfYcYDYGee",(0x7),2)))then
TweenPlayer(CFrame.new((2681.2736816406*1.0),(1682.8092041016+0x1-0x1),-(7190.9853515625+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("VWVWVfVRGWeY",(0xe),2)) .. (OwO[7]("zqYeczVDRbAe",(0xe),2)) .. (OwO[7]("VsYXGRAtGz",(0xe),2)))then
(game:GetService(((OwO[7]("VzYbGXGsGcGf",(0xc8),6)) .. (OwO[7]("YVzDYGGWReRX",(0xc8),6)) .. (OwO[7]("YXYcYDRGRD",(0xc8),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("zRWRARWRVGfGGRWcAGeGqRDGsGGRAG",(0x10),3))),Vector3.new(
-(5083.26025390625+0x0),(314.6056823730469+0x1-0x1),-(3175.673095703125+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("DRsWsWsAqYDbsc",(0x32),4)))then
TweenPlayer(CFrame.new(-(260.65557861328*1.0),(49325.8046875+0x1-0x1),-(35253.5703125*1.0)));
elseif _G.SelectIsland==((OwO[7]("WVcXtGRXsDebAsXYqs",(0x7),3)))then
TweenPlayer(CFrame.new(-(290.7376708984375*1.0),(6.729952812194824+0x0),(5343.5537109375*1.0)));
elseif _G.SelectIsland==((OwO[7]("VDGfYsRfefGXVXeeAbcqsscz",(0x8a),6)))then
TweenPlayer(CFrame.new((5291.24951*1.0),(1005.4433+0x1-0x1),(393.762421+0x0),(0.994222522+0x1-0x1),(9.45717726e-9*1.0),
-(0.10733854+0x0),-(7.08227299e-9*1.0),(0x25-0x24),(2.25065655e-8+0x1-0x1),(0.10733854*1.0),-(2.16163336e-8*1.0),
(0.994222522+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("bGVYVYVbYVRVRWRDsVeYGzRqRDGcGf",(0xf7),5)))then
TweenPlayer(CFrame.new(-(13274.528320313+0x0),(531.82073974609*1.0),-(7579.22265625*1.0)));
elseif _G.SelectIsland==((OwO[7]("escYceAssfAsAW",(0x82),6)))then
(game:GetService(((OwO[7]("VzYbGXGsGcGf",(0xc8),6)) .. (OwO[7]("YVzDYGGWReRX",(0xc8),6)) .. (OwO[7]("YXYcYDRGRD",(0xc8),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("zzzDzeVDVbVRYVeVYDGVRcRWRscXee",(0xdc),2))),Vector3.new(
-(12471.169921875+0x1-0x1),(374.94024658203+0x0),-(7551.677734375+0x0)));
elseif _G.SelectIsland==((OwO[7]("eWcWAtAcAWesRtDXDeXWXzfzXeqe",(0x45),6)))then
TweenPlayer(CFrame.new(-(9515.3720703125*1.0),(164.00624084473+0x1-0x1),(5786.0610351562+0x0)));
elseif _G.SelectIsland==((OwO[7]("fRscDbXz",(0xaa),2)) .. (OwO[7]("sGscszXc",(0xaa),2)) .. (OwO[7]("AVqYWYDf",(0xaa),2)) .. (OwO[7]("szsWDVDW",(0xaa),2)))then
TweenPlayer(CFrame.new(-(902.56817626953+0x0),(79.93204498291+0x1-0x1),-(10988.84765625+0x0)));
elseif _G.SelectIsland==((OwO[7]("zYVeVVYeGeVRbReVcXcWeDcceq",(0x98),6)))then
TweenPlayer(CFrame.new(-(2062.7475585938*1.0),(50.473892211914*1.0),-(10232.568359375+0x0)));
elseif _G.SelectIsland==((OwO[7]("XRzAzcbVtVbXGqGtGtcceA",(0xa8),1)))then
TweenPlayer(CFrame.new(-(1884.7747802734375+0x1-0x1),(19.327526092529297+0x1-0x1),-(11666.8974609375+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("fctetfWXWsVRXqtXWAzAzbzt",(0xd2),5)))then
TweenPlayer(CFrame.new((87.94276428222656*1.0),(73.55451202392578+0x1-0x1),-(12319.46484375+0x0)));
elseif _G.SelectIsland==((OwO[7]("fctbtAWctzVRXqtXWAzAzbzt",(0x52),5)))then
TweenPlayer(CFrame.new(-(1014.4241943359375+0x0),(149.11068725585938+0x0),-(14555.962890625+0x1-0x1)));
elseif _G.SelectIsland==((OwO[7]("bctctDbzRtVRbGbDzYzszDVW",(0x9b),4)))then
TweenPlayer(CFrame.new(-(16218.6826+0x1-0x1),(9.08636189+0x1-0x1),(445.618408+0x0),-(0.0610186495+0x0),(1.10512588e-9+0x1-0x1),
-(0.99813664+0x1-0x1),-(1.83458475e-8+0x0),(0x37e-0x37d),(2.22871765e-9+0x1-0x1),(0.99813664+0x0),(1.84476558e-8+0x0),
-(0.0610186495*1.0)));
elseif _G.SelectIsland==((OwO[7]("bAzXzDtAWfYGGWGtGVeXYc",(0xc0),6)))then
TweenPlayer(CFrame.new((5743.31934*1.0),(1206.90991*1.0),(936.011047*1.0),(0.475779682*1.0),-(3.66404773e-9+0x0),
-(0.879564524*1.0),(2.54969592e-8+0x0),(0x19-0x18),(9.62622693e-9+0x0),(0.879564524+0x1-0x1),-(2.7006184e-8+0x0),
(0.475779682+0x0)));
end
until not _G.TeleportIsland;
end
StopTween(_G.TeleportIsland);
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x5504) end
TeleportNpcSection=_UWQCJ.TeleportTab:Section({
Title=((OwO[7]("bqbRYW",(0x38),2))),
TextXAlignment=((OwO[7]("RXYAGXYY",(0xd8),4)))
});
if(((1914*66+1)%24)>=0x18)then end
local KEO={};
if(((566*2267+4)%97)==0x31)then end
if World1 then
KEO={((OwO[7]("qcqsDfDVfeXzYcXeWb",(0x49),1)) .. (OwO[7]("sqqzDteWttfeWDWYtz",(0x49),1))),((OwO[7]("fXWXbqtsbGcAsescWe",(0xf1),3)) .. (OwO[7]("efWfeDbqfAYqWDWebR",(0xf1),3))),((OwO[7]("DAqzXbfD",(0x88),2)) .. (OwO[7]("fYbWXbqe",(0x88),2)) .. (OwO[7]("DqqRqtXc",(0x88),2)) .. (OwO[7]("DVqXWtzX",(0x88),2)) .. (OwO[7]("qzXY",(0x88),2))),((OwO[7]("tXqRAfDRVfzRDWtsbXWGRfzRefDRYt",(0x98),3))),((OwO[7]("YqVYzcVYcYGRVsGfYc",(0xbf),4))),
((OwO[7]("cWGVcGctcYAbAV",(0xfb),1))),((OwO[7]("VAbDzYbRYtYeYVtzzRVDYDVGYWVV",(0x69),5)))};
elseif World2 then
KEO={((OwO[7]("AsGGbzqXXsqcVfXfRsRRzbDftq",(0x84),3))),((OwO[7]("RzVcztRteAqWzRWqDbRcRXsVeAWf",(0xa),3))),((OwO[7]("YVzYzWVX",(0xb7),1)) .. (OwO[7]("zDzAbGYc",(0xb7),1)) .. (OwO[7]("bDzsXfbY",(0xb7),1)) .. (OwO[7]("zGbYbbYe",(0xb7),1)) .. (OwO[7]("bqbYzWVX",(0xb7),1))),((OwO[7]("WqtctsbsbDzqzXGs",(0x2a),2)) .. (OwO[7]("WRtWbVbWbfYceYVY",(0x2a),2))),((OwO[7]("qAqzXRWY",(0x83),2))),((OwO[7]("zXVbGeAcRtcXeesVAsqGDW",(0xe0),1))),
((OwO[7]("fYWbzbzVXfzW",(0x9d),1)) .. (OwO[7]("WYtszWzezWtb",(0x9d),1)) .. (OwO[7]("ffWszebWbbVV",(0x9d),1))),((OwO[7]("bzbczcztVRzb",(0xf7),6))),((OwO[7]("XzXbftfAfGWAWAWszs",(0x56),2)) .. (OwO[7]("qGXWXbfVWWbGYbWYtb",(0x56),2))),((OwO[7]("RDeWceebcVseRADc",(0x17),5)) .. (OwO[7]("eceGcecXecAcsRAc",(0x17),5))),((OwO[7]("seDcXqfR",(0x5b),1)) .. (OwO[7]("qRDqXDzX",(0x5b),1)) .. (OwO[7]("AzDqfDXW",(0x5b),1)) .. (OwO[7]("DWDtXRfz",(0x5b),1)) .. (OwO[7]("Dz",(0x5b),1))),((OwO[7]("GRRfeWezcbcGDb",(0xd1),2))),
((OwO[7]("WffsWYtcWcVG",(0x4d),2))),((OwO[7]("fYDtqfsDWqRVWbVXtqeG",(0x23),3))),((OwO[7]("eqRXGteAcbcXctcD",(0xa),5))),((OwO[7]("WfYGAtYeYYGGYYGA",(0x27),3))),((OwO[7]("WqYVGfGGqtfeXVzGzYRA",(0x37),3))),((OwO[7]("WsWststWzs",(0x86),1)))};
elseif World3 then
KEO={((OwO[7]("GcGXYtAzez",(0x7e),3)) .. (OwO[7]("ADRfsWWbDz",(0x7e),3)) .. (OwO[7]("RqzfAfXfcV",(0x7e),3)) .. (OwO[7]("eWzzbY",(0x7e),3))),((OwO[7]("bftttXtttfbY",(0x8f),4)) .. (OwO[7]("YtzbtGWAtDbX",(0x8f),4)) .. (OwO[7]("YtzWWcWstDtG",(0x8f),4))),((OwO[7]("tetVWcXYzbzDYXYsGtVz",(0xda),6))),((OwO[7]("VeVVzctYRRGDRReRcRRz",(0xaa),6))),((OwO[7]("DDAtAfDfDtfWXzfXYVXfzRzsbs",(0x34),1))),((OwO[7]("RAcXcXeqczDq",(0xc7),2))),
((OwO[7]("RDcXsVAbDGqbDe",(0x20),1))),((OwO[7]("YtYRGRGfRYGW",(0xc9),6))),((OwO[7]("ebGWGeGbRGDWcqRYeteWcVeD",(0xe5),4))),((OwO[7]("YAVzYzVWYcYtAeeYYqGcGeRDRV",(0xc8),4))),((OwO[7]("bbWbtbtbbz",(0x95),4)))};
end
SelectedNpcTeleport=_UWQCJ.TeleportTab:Dropdown({
Title=((OwO[7]("XXzAbVWbtDXfszsDAW",(0x9),1))),
Values=KEO,
Value=KEO[(0x22-0x21)],
Callback=function(_Ngq)
_G.SelectNPC=_Ngq;
end
});
TeleportToNpcToggle=_UWQCJ.TeleportTab:Toggle({
Title=((OwO[7]("DYeRVfVzbqRDqfAeXzYDGVVG",(0xd9),3))),
Value=((0x0==0x1)),
Callback=function(_Kewea)
_G.TeleportNPC=_Kewea;
if _G.TeleportNPC then
repeat
wait();
if _G.SelectNPC==((OwO[7]("WGtDWXWWzYbztDztVfGzGceRcG",(0x86),1)))then
TweenPlayer(CFrame.new((703.372986*1.0),(186.985519+0x1-0x1),(654.522034*1.0),(0x2f7-0x2f6),(0x12-0x12),(0x0-0x0),(0x0-0x0),(0x26b-0x26a),((0+0x311)-0x311),(0x360-0x360),(0x3c-0x3c),(0x19-0x18)));
elseif _G.SelectNPC==((OwO[7]("VcYqReADGWGYRbefRqctecctcRDY",(0xc4),2)))then
TweenPlayer(CFrame.new(-(2574.43335*1.0),(1627.92371+0x0),-(3739.35767+0x1-0x1),(0.378697902+0x0),-(9.06400288e-9*1.0),
(0.92552036*1.0),-(8.95582009e-9*1.0),(0x2f5-0x2f4),(1.34578926e-8*1.0),-(0.92552036+0x0),-(1.33852689e-8+0x0),
(0.378697902+0x0)));
elseif _G.SelectNPC==((OwO[7]("GDAqseDGDeqXfAXYWDts",(0x2f),1)) .. (OwO[7]("DtDzAeqzDeDAXfXfWGte",(0x2f),1)))then
TweenPlayer(CFrame.new(-(6437.87793+0x1-0x1),(250.645355+0x0),-(4498.92773*1.0),(0.502376854*1.0),-(1.01223634e-8+0x1-0x1),
-(0.864648759+0x0),(2.34106086e-8*1.0),(0x28b-0x28a),(1.89508653e-9+0x0),(0.864648759*1.0),-(2.11940012e-8+0x1-0x1),
(0.502376854+0x0)));
elseif _G.SelectNPC==((OwO[7]("XfcszRDzGXDq",(0x4),3)) .. (OwO[7]("VXcqDsGzffVs",(0x4),3)) .. (OwO[7]("eGsbefqA",(0x4),3)))then
TweenPlayer(CFrame.new(-(408.098846*1.0),(16.0459061+0x1-0x1),(247.432846+0x1-0x1),(0.028394036+0x0),(6.17599138e-10+0x1-0x1),
(0.999596894*1.0),-(5.57905944e-9+0x0),(0x12-0x11),-(4.59372484e-10+0x1-0x1),-(0.999596894+0x0),-(5.56376767e-9*1.0),
(0.028394036+0x1-0x1)));
elseif _G.SelectNPC==((OwO[7]("qAAesDAs",(0xa5),5)))then
TweenPlayer(CFrame.new(-(401.783722+0x1-0x1),(73.0859299+0x1-0x1),(262.306702+0x0),(0x1b-0x1a),(0x0-0x0),((0+0x26e)-0x26e),(0x193-0x193),(0x4-0x3),((0+0x2f3)-0x2f3),(0xc6-0xc6),(0x54-0x54),(0x1b2-0x1b1)));
elseif _G.SelectNPC==((OwO[7]("DXqbqezcWtXXteWVzsbGzW",(0x50),1)))then
TweenPlayer(CFrame.new(-(385.84726+0x0),(73.0458984+0x1-0x1),(316.088806+0x1-0x1),((1+0xb8)-0xb8),(0x242-0x242),(0x1ba-0x1ba),(0x1d7-0x1d7),((1+0x109)-0x109),(0x0-0x0),(0x0-0x0),(0x0-0x0),(0x22-0x21)));
elseif _G.SelectNPC==((OwO[7]("GcGXYtAzez",(0x7e),3)) .. (OwO[7]("ADRfsWWbDz",(0x7e),3)) .. (OwO[7]("RqzfAfXfcV",(0x7e),3)) .. (OwO[7]("eWzzbY",(0x7e),3)))then
TweenPlayer(CFrame.new(-(450.725464*1.0),(73.0458984*1.0),(355.636902+0x1-0x1),-(0.780352175+0x1-0x1),-(2.7266168e-8*1.0),
(0.625340283*1.0),(9.78516468e-9+0x1-0x1),(0x9-0x8),(5.58128797e-8*1.0),-(0.625340283+0x0),(4.96727601e-8+0x1-0x1),
-(0.780352175+0x1-0x1)));
elseif _G.SelectNPC==((OwO[7]("fAWWtWWebXWc",(0x20),6)))then
TweenPlayer(CFrame.new(-(341.498322*1.0),(331.886444+0x0),(643.024963+0x0),(0x159-0x158),((0+0xcd)-0xcd),(0x8c-0x8c),(0x0-0x0),(0x2d3-0x2d2),(0xd5-0xd5),(0x3c-0x3c),(0x36b-0x36b),((1+0x359)-0x359)));
elseif _G.SelectNPC==((OwO[7]("AXRADeeYAzeXqqfR",(0xe3),3)))then
TweenPlayer(CFrame.new(-(1885.16016+0x1-0x1),(88.3838196+0x0),-(1912.28723+0x0),-(0.513468027+0x1-0x1),((0+0x8e)-0x8e),(0.858108759+0x0),((0+0x2ad)-0x2ad),(0x27c-0x27b),(0x2d3-0x2d3),
-(0.858108759*1.0),((0+0x25e)-0x25e),-(0.513468027*1.0)));
elseif _G.SelectNPC==((OwO[7]("qRsYsDsWsDADAqAeAf",(0x20),5)) .. (OwO[7]("sWAsRVqVsbAbsDAGsV",(0x20),5)))then
TweenPlayer(CFrame.new(-(346.820221+0x0),(72.9856339*1.0),(1194.36218+0x1-0x1),((1+0xf1)-0xf1),((0+0x37f)-0x37f),(0x0-0x0),(0xd0-0xd0),(0x178-0x177),(0x2b7-0x2b7),(0x219-0x219),(0x374-0x374),(0x14b-0x14a)));
elseif _G.SelectNPC==((OwO[7]("tYWstszs",(0x4b),2)) .. (OwO[7]("bVYqbftR",(0x4b),2)) .. (OwO[7]("WtWsbtbG",(0x4b),2)) .. (OwO[7]("WVtetWbb",(0x4b),2)))then
TweenPlayer(CFrame.new(-(428.072998+0x1-0x1),(72.9495239+0x1-0x1),(1445.32422+0x1-0x1),(0x30b-0x30a),((0+0x7d)-0x7d),(0x0-0x0),(0x1a5-0x1a5),((1+0x3)-0x3),((0+0x8d)-0x8d),(0x27b-0x27b),(0x26c-0x26c),(0x27-0x26)));
elseif _G.SelectNPC==((OwO[7]("zsYqqteV",(0x8d),3)) .. (OwO[7]("ARVqctRb",(0x8d),3)) .. (OwO[7]("DAVDctzY",(0x8d),3)) .. (OwO[7]("RsfqYtWz",(0x8d),3)) .. (OwO[7]("zz",(0x8d),3)))then
TweenPlayer(CFrame.new(-(1349.77295+0x0),(72.9853363+0x1-0x1),-(1045.12964+0x0),(0.866493046+0x1-0x1),(0xa7-0xa7),-(0.499189168+0x0),((0+0x379)-0x379),(0x6-0x5),(0x68-0x68),
(0.499189168+0x0),((0+0x95)-0x95),(0.866493046+0x0)));
elseif _G.SelectNPC==((OwO[7]("AesWsfsDsqDcAq",(0x6b),6)))then
TweenPlayer(CFrame.new(-(2777.45288+0x1-0x1),(72.9919434*1.0),-(3572.25732+0x1-0x1),(0x376-0x375),(0x248-0x248),((0+0x22b)-0x22b),((0+0x368)-0x368),(0x284-0x283),(0x0-0x0),(0x1bd-0x1bd),(0x27-0x27),(0x26-0x25)));
elseif _G.SelectNPC==((OwO[7]("qssqscAbAWGcDzAbsXqb",(0x21),5)))then
TweenPlayer(CFrame.new((635.172546*1.0),(125.976357+0x1-0x1),(33219.832*1.0),(0x246-0x245),(0x265-0x265),(0x0-0x0),(0x206-0x206),(0x37b-0x37a),(0x0-0x0),((0+0x2af)-0x2af),(0x0-0x0),(0x2f6-0x2f5)));
elseif _G.SelectNPC==((OwO[7]("YGYbYDRWGWcq",(0xf6),2)))then
TweenPlayer(CFrame.new((629.146851+0x1-0x1),(312.307373*1.0),-(531.624146*1.0),(0x9-0x8),(0x36a-0x36a),(0x80-0x80),(0xc1-0xc1),(0x185-0x184),(0x125-0x125),(0x2bf-0x2bf),(0x26e-0x26e),(0x2c8-0x2c7)));
elseif _G.SelectNPC==((OwO[7]("ARqDDRqVDefVfRfb",(0xb7),5)))then
TweenPlayer(CFrame.new((937.953003+0x0),(181.083359+0x1-0x1),(33277.9297*1.0),(0x15-0x14),-(8.60126406e-8*1.0),
(3.81773896e-17+0x0),(8.60126406e-8*1.0),(0x26-0x25),-(1.89969598e-16*1.0),
-(3.8177373e-17*1.0),(1.89969598e-16*1.0),(0x22d-0x22c)));
elseif _G.SelectNPC==((OwO[7]("XVfWfzWzbqYYtWVX",(0x53),2)))then
TweenPlayer(CFrame.new((1322.80835+0x1-0x1),(126.345039+0x1-0x1),(33135.8789+0x1-0x1),(0.988783717+0x0),-(8.69797603e-8+0x1-0x1),
-(0.149354503*1.0),(8.62223786e-8*1.0),(0x1cf-0x1ce),-(1.15461916e-8+0x0),(0.149354503+0x1-0x1),-(1.46101409e-9+0x0),
(0.988783717+0x1-0x1)));
elseif _G.SelectNPC==((OwO[7]("DfDfqXqAqeXDqesfWVXG",(0x34),6)))then
TweenPlayer(CFrame.new((941.228699+0x1-0x1),(40.4686775+0x0),(32778.9922+0x1-0x1),-(0.818029106*1.0),-(1.19524382e-8+0x1-0x1),
(0.575176775+0x0),-(1.28741648e-8+0x0),(0x56-0x55),(2.47053866e-9+0x0),-(0.575176775*1.0),-(5.38394795e-9+0x1-0x1),
-(0.818029106*1.0)));
elseif _G.SelectNPC==((OwO[7]("zqYXqtWbfz",(0xfe),3)))then
TweenPlayer(CFrame.new(-(1994.51038*1.0),(125.519142*1.0),-(72.2622986+0x1-0x1),-(0.16715166*1.0),-(6.55417338e-8*1.0),
-(0.985931218*1.0),-(7.13315558e-8*1.0),(0x2c6-0x2c5),-(5.43836585e-8+0x0),(0.985931218+0x1-0x1),(6.12376851e-8*1.0),
-(0.16715166*1.0)));
elseif _G.SelectNPC==((OwO[7]("qVqVDbfRfq",(0x4e),1)) .. (OwO[7]("ARcYADfGXV",(0x4e),1)) .. (OwO[7]("AsqceetcXW",(0x4e),1)) .. (OwO[7]("sfqDqD",(0x4e),1)))then
TweenPlayer(CFrame.new(-(1436.19727+0x0),(61.8777695+0x1-0x1),(4.75247526+0x1-0x1),-(0.557794094*1.0),(2.74216543e-8+0x1-0x1),
(0.829979479+0x1-0x1),(5.83273234e-8+0x0),((1+0x2b1)-0x2b1),(6.16037932e-9+0x1-0x1),-(0.829979479+0x0),(5.18467118e-8+0x1-0x1),
-(0.557794094*1.0)));
elseif _G.SelectNPC==((OwO[7]("VAbsYcYqseecRWeVeq",(0xc4),1)) .. (OwO[7]("zezWtbbtRqGAGAcVcb",(0xc4),1)))then
TweenPlayer(CFrame.new(-(923.255066+0x1-0x1),(7.67800522+0x1-0x1),(1608.61011+0x0),(0x2dc-0x2db),(0x320-0x320),(0x72-0x72),(0x24e-0x24e),((1+0x2dc)-0x2dc),(0x0-0x0),(0x27c-0x27c),(0x343-0x343),(0x71-0x70)));
elseif _G.SelectNPC==((OwO[7]("tWtVWczV",(0x92),1)) .. (OwO[7]("fVtVVVYs",(0x92),1)) .. (OwO[7]("XzWzWqzz",(0x92),1)) .. (OwO[7]("bXfztbbA",(0x92),1)) .. (OwO[7]("XRWY",(0x92),1)))then
TweenPlayer(CFrame.new((5664.80469+0x0),(64.677681+0x0),(867.85907+0x1-0x1),(0xc8-0xc7),(0x21d-0x21d),(0x8-0x8),(0x1df-0x1df),(0xa9-0xa8),(0x124-0x124),(0x271-0x271),((0+0x35b)-0x35b),(0x107-0x106)));
elseif _G.SelectNPC==((OwO[7]("eceYctcYcDAcAtRGqeqDqAXGXDfXqG",(0x40),6)))then
TweenPlayer(CFrame.new(-(1057.67822+0x0),(9.65220833+0x0),(1799.49146+0x1-0x1),-(0.865874112*1.0),-(9.26330159e-8*1.0),
(0.500262439+0x1-0x1),-(7.33759435e-8+0x0),((1+0x91)-0x91),(5.816689e-8+0x1-0x1),-(0.500262439+0x0),(1.36579752e-8*1.0),
-(0.865874112+0x1-0x1)));
elseif _G.SelectNPC==((OwO[7]("cVRDRWRDDDAXebcGcW",(0xf6),4)))then
TweenPlayer(CFrame.new(-(987.873047+0x0),(13.7778397+0x0),(3989.4978*1.0),(0x1e-0x1d),(0x144-0x144),(0x2d6-0x2d6),(0x113-0x113),((1+0xf)-0xf),(0x0-0x0),(0xf7-0xf7),(0xfa-0xfa),(0xf-0xe)));
elseif _G.SelectNPC==((OwO[7]("RzefeAebeqcqef",(0x9b),6)))then
TweenPlayer(CFrame.new(-(5389.49561+0x0),(13.283*1.0),-(2149.80151+0x0),((1+0x149)-0x149),(0x18c-0x18c),(0xfd-0xfd),(0x0-0x0),(0x1c5-0x1c4),(0x0-0x0),(0x2b9-0x2b9),(0x304-0x304),(0xe-0xd)));
elseif _G.SelectNPC==((OwO[7]("GzYsRYGsezAWqbesAfcAAGAbszqq",(0xb3),2)))then
TweenPlayer(CFrame.new((61581.8047+0x1-0x1),(18.8965912*1.0),(987.832703*1.0),(0x1c7-0x1c6),(0x106-0x106),((0+0x141)-0x141),(0x11d-0x11d),(0x136-0x135),(0x2c6-0x2c6),((0+0x9f)-0x9f),(0x158-0x158),((1+0x1cc)-0x1cc)));
elseif _G.SelectNPC==((OwO[7]("XWXsXcfDfefb",(0x35),6)) .. (OwO[7]("XfXYfsfzqsDW",(0x35),6)) .. (OwO[7]("XRXYfAWWqqDW",(0x35),6)))then
TweenPlayer(CFrame.new(-(0xe98*0x2+0x139b),(0x24dc-0x238b),-(0x3be*0x2+0x159d)));
elseif _G.SelectNPC==((OwO[7]("fAqYqRqzzW",(0x5a),4)) .. (OwO[7]("fGqfqtXbqD",(0x5a),4)) .. (OwO[7]("DcbtWbXGff",(0x5a),4)) .. (OwO[7]("qWqDqV",(0x5a),4)))then
TweenPlayer(CFrame.new(-((12511+0x9d)-0x9d),(0x4d*0x2+0xb7),-((7448+0x1c)-0x1c)));
elseif _G.SelectNPC==((OwO[7]("feWGtfbXze",(0x4c),2)) .. (OwO[7]("fetWzeGzbY",(0x4c),2)) .. (OwO[7]("fDzfYDtRbt",(0x4c),2)) .. (OwO[7]("WetAtY",(0x4c),2)))then
TweenPlayer(CFrame.new(-(0x235ce-0x2200b),(0xa5e7-0xa1a6),-((2661+0x152)-0x152)));
elseif _G.SelectNPC==((OwO[7]("YtGYeWsVRRRqRseXeesG",(0xd8),2)))then
TweenPlayer(CFrame.new(-(0xf74*0x2+0xf8a),(0x7460-0x70bd),-((8760+0xce)-0xce)));
elseif _G.SelectNPC==((OwO[7]("XRAfVcezfGWfWRefYGRt",(0xe8),3)))then
TweenPlayer(CFrame.new(-(0x2cfd-0x256),((624+0x70)-0x70),-(0x4db64-0x4b348)));
elseif _G.SelectNPC==((OwO[7]("fWbYbsVsVYVDGfRbqeGzezAfAR",(0xb0),1)))then
TweenPlayer(CFrame.new(-(0x14400-0x11b80),(0x254-0x108),-(0x29f6-0x266)));
elseif _G.SelectNPC==((OwO[7]("YbRtqfDDbAeR",(0x72),3)))then
TweenPlayer(CFrame.new(-(0x14fb-0xf6),(0x11*0x12+0xa),-(0x6*0x209+0x4)));
elseif _G.SelectNPC==((OwO[7]("DbDbqDXXXGfGqG",(0x4b),6)))then
TweenPlayer(CFrame.new(-(0xd*0x189+0x8),((316+0x343)-0x343),-(0x1d2*0x2+0x871)));
elseif _G.SelectNPC==((OwO[7]("VfbsYYVqYstzzeYeVWYsVtYf",(0x6c),5)))then
TweenPlayer(CFrame.new(-((5420+0x17e)-0x17e),(0x22*0x9+0x8),-(0x1b*0x68+0x14)));
elseif _G.SelectNPC==((OwO[7]("bAVXzGVzVzRRAGYsRfGbetRqAW",(0xe6),2)))then
TweenPlayer(CFrame.new(-((5559+0x231)-0x231),(0x1e*0xa+0xe),-(0xe45-0x32d)));
elseif _G.SelectNPC==((OwO[7]("WzXzfzfzWV",(0x76),4)))then
TweenPlayer(CFrame.new(-(0x4a0e7-0x47aae),((852+0x157)-0x157),((6667+0x97)-0x97)));
end
until not _G.TeleportNPC;
end
StopTween(_G.TeleportNPC);
end
});
if(((3107*2615+2)%79)>=0x4f)then end
EspSection=_UWQCJ.EspTab:Section({
Title=((OwO[7]("VtbRXqVqGzWt",(0xec),2))),
TextXAlignment=((OwO[7]("cWesczez",(0x9e),6)))
});
EspPlayerToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("stDWcWqzfYAzWsftsRtRbqDs",(0x22),2))),
Value=_G.Settings.Esp[((OwO[7]("qYXcqDfsfRtAYtbebDVt",(0x50),2)))],
Callback=function(_hJ93R)
_G.Settings.Esp[((OwO[7]("sVsecXsbRcqsRfWcqAtX",(0x9b),3)))]=_hJ93R;
end
});
EspChestToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("eecVeVqbeGGbfXbVbVWRVqXz",(0xaf),1))),
Value=_G.Settings.Esp[((OwO[7]("WsXGfDVfYYbqYqYDYb",(0x8a),1)))],
Callback=function(_g0G)
_G.Settings.Esp[((OwO[7]("XDXzXsbWWbXbXAXtXY",(0x4f),4)))]=_g0G;
end
});
EspDevilFruitToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("RRRXVXcXczYbscAfGYDYqsRc",(0x74),2))),
Value=_G.Settings.Esp[((OwO[7]("XXRsRGcbttssbRAbtfVqDscVbWVq",(0xc4),3)))],
Callback=function(jHqvV)
_G.Settings.Esp[((OwO[7]("AVsGstssfXqfqcqzXstzVXtYtczX",(0x63),2)))]=jHqvV;
end
});
if(((2767*1213+1)%33)>=0x21)then end
EspRealFruitToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("AqDGWGDGqtbbDsfYVfffXcYs",(0x63),6))),
Value=_G.Settings.Esp[((OwO[7]("VcVWVeRqYWVbVsVYRWVcVsYDYG",(0xac),4)))],
Callback=function(_wzy)
_G.Settings.Esp[((OwO[7]("WqXsRRWVzXefGARcWztfVteARG",(0x33),3)))]=_wzy;
end
});
EspFlowerToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("XszYbzzzfYWzYDXtAs",(0xe),1))),
Value=_G.Settings.Esp[((OwO[7]("RAcXezcbcDDcfGDqqtXG",(0xab),2)))],
Callback=function(J9L8)
_G.Settings.Esp[((OwO[7]("qbqYAYeetcfAXAWfWAbD",(0x41),1)))]=J9L8;
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x5d49) end
EspIslandToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("VYYAbqeXRXVbAecXYVsVDAGe",(0x85),2))),
Value=_G.Settings.Esp[((OwO[7]("cRcVAeAVAVqYWYqDXWfY",(0x9c),2)))],
Callback=function(_CYNN)
_G.Settings.Esp[((OwO[7]("GfDbqecssRqXfeXGtWWc",(0x2e),1)))]=_CYNN;
end
});
if(((1857*3488+5)%82)==0x2e)then end
EspNpcToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("sYfecqqqeRGfctGqzs",(0x3c),3))),
Value=_G.Settings.Esp[((OwO[7]("eXcVRsYGcfcscG",(0x84),6)))],
Callback=function(wqz)
_G.Settings.Esp[((OwO[7]("RfGccbDRAXAbsR",(0xda),2)))]=wqz;
end
});
if(((1806*1973+6)%56)>=0x38)then end
EspSeaBeastToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("bXeDebzXRVcAVfRYReYfsVet",(0x25),4))),
Value=_G.Settings.Esp[((OwO[7]("fGXqfYbAfDfffeVXbtWzWDWfWz",(0x59),4)))],
Callback=function(fgj)
_G.Settings.Esp[((OwO[7]("DbscDtfGDessDVWAXqqfqeDsqf",(0x25),4)))]=fgj;
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x746c) end
EspMonsterToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("qzetYRYRRYXzzqYRbfVtVqes",(0xcc),3))),
Value=_G.Settings.Esp[((OwO[7]("XAYfVbWGqsDfAYXsXDtWzY",(0xfc),3)))],
Callback=function(MkaUY)
_G.Settings.Esp[((OwO[7]("tYWDtVVcbtWVWAWAtXbbtA",(0x78),4)))]=MkaUY;
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xa203) end
EspMirageIslandToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("zWWDWDYAWXqAGGsRDGetGbRsqeeXRD",(0x37),1))),
Value=_G.Settings.Esp[((OwO[7]("AVcsAzqesWcccYAsAAst",(0x7),4)))],
Callback=function(_le91C)
_G.Settings.Esp[((OwO[7]("ztbezWGYzqbGbbzezRVX",(0x94),4)))]=_le91C;
end
});
if(((1300*461+2)%41)>=0x29)then end
EspKitsuneIslandToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("tWqAYsDbXtYRzeWYRzzqqRbfDtVqWs",(0x4c),3))),
Value=_G.Settings.Esp[((OwO[7]("RARtRcsXeeRfGcRfRbeXeD",(0xdd),4)))],
Callback=function(_Se4d)
_G.Settings.Esp[((OwO[7]("sqAbAbcfAzDWqAqVqYfffR",(0x31),5)))]=_Se4d;
end
});
EspFrozenDimensionToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("AzttWRszfcbfDYbcWVqVWDbe",(0xaa),4))),
Value=_G.Settings.Esp[((OwO[7]("VsWcAGRYYbWftzWAWDzR",(0xf2),3)))],
Callback=function(WVJy)
_G.Settings.Esp[((OwO[7]("DGsqDYfAqcsbsAsVqXDA",(0x29),4)))]=WVJy;
end
});
EspPrehistoricIslandToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("DGzVbAqGtDVbXGYtbDfRzWzY",(0xcd),4))),
Value=_G.Settings.Esp[((OwO[7]("AezqcfRzYYAezAfftWfVqcARRszXVV",(0xcd),3)))],
Callback=function(gbQ)
_G.Settings.Esp[((OwO[7]("fsfbfAzfWVXRfcfsWffAWXWeWAtebz",(0x5e),4)))]=gbQ;
end
});
EspGearToggle=_UWQCJ.EspTab:Toggle({
Title=((OwO[7]("RsYVVsDWRbfcstGceRezRczY",(0x36),3))),
Value=_G.Settings.Esp[((OwO[7]("cscGGDqfGtsWAcDq",(0xfa),1)))],
Callback=function(fHW)
_G.Settings.Esp[((OwO[7]("DsAGsDefttXWtctq",(0x4a),1)))]=fHW;
end
});
DragonDojoSection=_UWQCJ.DragonDojoTab:Section({
Title=((OwO[7]("DcYzWzVDDcffcWWAqs",(0x9c),3))),
TextXAlignment=((OwO[7]("VXbAbXzY",(0xe8),5)))
});
AutoFarmBlazeEmberToggle=_UWQCJ.DragonDojoTab:Toggle({
Title=((OwO[7]("VDqDAVcesGDssseteRqVGYYqXszRVX",(0x6c),1))),
Desc=((OwO[7]("AqAfWWDssGtAXeqXze",(0x85),6)) .. (OwO[7]("cVAzWfDVsGtAfcWbzV",(0x85),6)) .. (OwO[7]("DXAYWWDssGtAXeqXze",(0x85),6)) .. (OwO[7]("secYWtAssftDDVXbzc",(0x85),6))),
Value=_G.Settings.DragonDojo[((OwO[7]("AqqDqADeeWtRfsXcfczttW",(0xb7),5)) .. (OwO[7]("DWDeqWDXeWtefffcftXf",(0xb7),5)))],
Callback=function(Lizdo)
_G.Settings.DragonDojo[((OwO[7]("qzAVAAsVWeXRqtDYqfbtWV",(0x32),4)) .. (OwO[7]("AeseAVDXWeXeDYqYqRqf",(0x32),4)))]=Lizdo;
StopTween(_G.Settings.DragonDojo[((OwO[7]("AsqAqWDAeX",(0xb8),5)) .. (OwO[7]("AeDGqbDDeX",(0xb8),5)) .. (OwO[7]("ADDzDYqRDz",(0xb8),5)) .. (OwO[7]("eAAADcDfDz",(0xb8),5)) .. (OwO[7]("qD",(0xb8),5)))]);
(getgenv()).SaveSetting();
end
});
function getBlazeEmberQuest()
local n7A=
((((game:GetService(((OwO[7]("XAXbfDWtWbWGWctszY",(0x4f),2)) .. (OwO[7]("ftfGWzfcWzWYbqbz",(0x4f),2))))):WaitForChild(((OwO[7]("scsYsXqAXVWtcD",(0x95),3))))):WaitForChild(((OwO[7]("RRGYYs",(0xe3),4))))):WaitForChild(
((OwO[7]("DXqfXsqssbDeDRDVDAfYDqqcqeXDXV",(0x2e),4))))):InvokeServer({
Context=((OwO[7]("DcWfGYXsYf",(0xba),3)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xd591) end
if n7A then
for Npl,_l31SY in pairs(n7A)do
if Npl==((OwO[7]("tftbbDVV",(0x3e),2)))then
return _l31SY;
end
end
end
end
function getRequestQuest()
local _H21=((((game:GetService(((OwO[7]("eRfbDfYD",(0xa4),3)) .. (OwO[7]("WGXzGfAs",(0xa4),3)) .. (OwO[7]("WGWVqfXs",(0xa4),3)) .. (OwO[7]("fRXzRXes",(0xa4),3)) .. (OwO[7]("Xs",(0xa4),3))))):WaitForChild(((OwO[7]("GXRzRzRteceYsX",(0xdb),2))))):WaitForChild(((OwO[7]("ttbRVY",(0x43),2))))):WaitForChild(
((OwO[7]("YqfYVsqzecVfWGbfsVRqzzfqcVbRtt",(0xe9),3))))):InvokeServer({
Context=((OwO[7]("WWXVWYtAzRzAzVbbYsRDRsRz",(0x82),1)))
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x51c8) end
return _H21;
end
function getIsOnQuest()
local r87xQ=
((((game:GetService(((OwO[7]("bDYAVVYqYR",(0x70),5)) .. (OwO[7]("YqYGVWYVYb",(0x70),5)) .. (OwO[7]("bqVsYRVfYf",(0x70),5)) .. (OwO[7]("YcYA",(0x70),5))))):WaitForChild(((OwO[7]("qtXGXGXVfDfebt",(0x68),2))))):WaitForChild(((OwO[7]("sXqDDA",(0xaf),5))))):WaitForChild(
((OwO[7]("qXsRctssDbqWqYDWDbAqqfDqXefDXe",(0xad),5))))):InvokeServer({
Context=((OwO[7]("qfAsqsDGfz",(0x40),1)))
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x920b) end
if r87xQ then
for S6h,_PKvOP in pairs(r87xQ)do
if S6h==((OwO[7]("YDGfRcct",(0xf1),2)))then
if string.find(_PKvOP,((OwO[7]("VbVqYYYYYf",(0xdc),6)) .. (OwO[7]("tGWXYAGYGe",(0xdc),6)) .. (OwO[7]("VtVRVeGzGD",(0xdc),6)) .. (OwO[7]("YsGXYA",(0xdc),6))))or string.find(_PKvOP,((OwO[7]("sYDcqbDAqVXVXztzVfWYfstWWbzA",(0x54),2))))or
string.find(_PKvOP,((OwO[7]("zRVfYVRD",(0x16),2)) .. (OwO[7]("eszcVAYX",(0x16),2)) .. (OwO[7]("zRcbeccf",(0x16),2)) .. (OwO[7]("zeVqYVYX",(0x16),2))))then
return(((2-1)==0x1));
end
end
end
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x3bea) end
return(((1+1)==0x1));
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x5d71) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.DragonDojo[((OwO[7]("tzfWWDWWVXYzbY",(0x7e),1)) .. (OwO[7]("XVXeYeXqWAzWzA",(0x7e),1)) .. (OwO[7]("ffbYfqWXWWzVzb",(0x7e),1)))]then
pcall(function()
if not _G.OnBlzeQuest and(not getIsOnQuest())then
local XPvL4=CFrame.new((5864.86377+0x0),(1209.55066*1.0),(812.775024+0x0),(0.879059196*1.0),
(3.81980803e-9+0x1-0x1),(0.476712614+0x1-0x1),-(1.31110456e-8+0x0),(0x1d5-0x1d4),(1.61639893e-8+0x1-0x1),-(0.476712614*1.0),
-(2.04593036e-8+0x0),(0.879059196*1.0));
TweenPlayer(XPvL4);
((((game:GetService(((OwO[7]("bXbtzzVq",(0x37),2)) .. (OwO[7]("tGzWzYzG",(0x37),2)) .. (OwO[7]("tGVXzVzA",(0x37),2)) .. (OwO[7]("bzzWbGzW",(0x37),2)) .. (OwO[7]("zA",(0x37),2))))):WaitForChild(((OwO[7]("RGGRARVGWRVRfc",(0x30),3))))):WaitForChild(((OwO[7]("Acfsfq",(0x6d),1))))):WaitForChild(
((OwO[7]("zYcDAbReetezsXAzqtsGqVfGfstRts",(0xed),1))))):InvokeServer({
Context=((OwO[7]("tttczXbYYWzVzDYtVeYzGGeW",(0x4),2)))
});
end
SaveBlazeEmberQuest();
_G.OnBlzeQuest=((not(0x1==0x0)));
end);
end
end
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xe480) end
function SaveBlazeEmberQuest()
if string.find(getBlazeEmberQuest(),((OwO[7]("zbbebVbe",(0xa6),4)) .. (OwO[7]("tsbXtqbV",(0xa6),4)) .. (OwO[7]("GeVDbfbV",(0xa6),4)) .. (OwO[7]("bRbVbGzG",(0xa6),4)) .. (OwO[7]("tAtc",(0xa6),4))))then
_G.BlazeEmberQuest=((OwO[7]("GcczessRAbqt",(0x15),1)) .. (OwO[7]("eGetDtqYseDq",(0x15),1)) .. (OwO[7]("cAcReqsYAYDG",(0x15),1)));
elseif string.find(getBlazeEmberQuest(),((OwO[7]("RVeWcAeYctDqGReYeXeAcWsDsqAz",(0xf),5))))then
_G.BlazeEmberQuest=((OwO[7]("cfGzRqRVeAqWsWeDcccYcRAssXAG",(0xf5),4)));
elseif string.find(getBlazeEmberQuest(),((OwO[7]("WfWRtDVV",(0x4e),2)) .. (OwO[7]("YzWttbtG",(0x4e),2)) .. (OwO[7]("WfYAYtYR",(0x4e),2)) .. (OwO[7]("WWtYtDtG",(0x4e),2))))then
_G.BlazeEmberQuest=((OwO[7]("fWtVWttRtGWG",(0xd3),5)) .. (OwO[7]("WqYtVfYsVett",(0xd3),5)) .. (OwO[7]("WbtVtztD",(0xd3),5)));
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x6638) end
_G.OnBlzeQuest=(((1+1)==0x1));
spawn(function()
while wait((0.2+0x0))do
if isQuestCompleated()then
_G.OnBlzeQuest=((not(0x0==0x0)));
end
end
end);
if(((1484*3622+2)%95)==0x57)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.DragonDojo[((OwO[7]("WqGYRzRqYb",(0xc4),6)) .. (OwO[7]("WqGzRtGcYR",(0xc4),6)) .. (OwO[7]("YbRWGWRVYz",(0xc4),6)) .. (OwO[7]("YbYeGDVqzt",(0xc4),6)) .. (OwO[7]("ez",(0xc4),6)))]then
pcall(function()
if _G.BlazeEmberQuest==((OwO[7]("VWbWYbVWVsRARteeDA",(0xbe),1)) .. (OwO[7]("YzzbVRVAVRRqGYcYcG",(0xbe),1)))and _G.OnBlzeQuest then
autoKillVenemousAssailant();
elseif _G.BlazeEmberQuest==((OwO[7]("YVzbGzbtDteXRfYAscRAfAeeXeAe",(0xb1),3)))and _G.OnBlzeQuest then
autoKillHydraEnforcer();
elseif _G.BlazeEmberQuest==((OwO[7]("qAYcGcWe",(0x91),3)) .. (OwO[7]("cRscWcbR",(0x91),3)) .. (OwO[7]("qAbDsDYs",(0x91),3)) .. (OwO[7]("GAfeGcbR",(0x91),3)))and _G.OnBlzeQuest then
autoDestroyHydraTrees();
end
end);
end
end
end);
function isQuestCompleated()
for HAII8,_GOy in pairs((game:GetService(((OwO[7]("AAsbsXDssDqWsq",(0x68),6))))).LocalPlayer.PlayerGui.Notifications:GetChildren())do
for _eUq5,_KO8PG in pairs(_GOy:GetChildren())do
if string.find(_KO8PG.Text,((OwO[7]("YeAVsXDGDWqWqqXzfXXsstWYtGWqWc",(0x20),6))))or string.find(_KO8PG.Text,((OwO[7]("cYbAbssDstAV",(0xbd),3)) .. (OwO[7]("VYXRXRYDctzb",(0xbd),3)) .. (OwO[7]("szbAzsbDAWbX",(0xbd),3)) .. (OwO[7]("tDWtcb",(0xbd),3))))then
return((not(0x1==0x0)));
end
end
end
if(((3929*4040+4)%76)>=0x4c)then end
return(((1+1)==0x1));
end
function CollectBlazeEmber()
InstantTp((((game:GetService(((OwO[7]("stfGfGtVWtttzYbeYR",(0x6e),1))))):WaitForChild(((OwO[7]("XDRAbGWYVttftAeGzYezzXWqWG",(0x83),3))))):FindFirstChild(((OwO[7]("VAbYGtAq",(0x35),3))))).CFrame);
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x86c0) end
function autoKillVenemousAssailant()
if not(game:GetService(((OwO[7]("efRAGWGVRRRYGzGWcc",(0x3),5))))).Enemies:FindFirstChild(((OwO[7]("YRbYYcVYRVGf",(0xc3),1)) .. (OwO[7]("zezftzbRGGRs",(0xc3),1)) .. (OwO[7]("bDbcYRVRRzRe",(0xc3),1))))then
TweenPlayer(CFrame.new((4789.29639+0x0),(1078.59082+0x0),(962.764099*1.0),-(0.381989956+0x0),(1.98627319e-8*1.0),(0.924166501*1.0),
(1.26859874e-8*1.0),(0x2fa-0x2f9),-(1.62490341e-8*1.0),-(0.924166501*1.0),(5.51699708e-9+0x0),-(0.381989956*1.0)));
else
if OwO[6](OwO[10][3])~=1397065489 then error(0x16b0) end
for _ZLF,DEu7 in pairs((game:GetService(((OwO[7]("WRARVRqGbGbRzGXRXe",(0x80),3))))).Enemies:GetChildren())do
if DEu7.Name==((OwO[7]("qWqWDbfW",(0x4e),1)) .. (OwO[7]("ARqGqqXD",(0x4e),1)) .. (OwO[7]("GbsVqRXD",(0x4e),1)) .. (OwO[7]("AzqDDVfA",(0x4e),1)) .. (OwO[7]("AeDt",(0x4e),1)))then
if DEu7:FindFirstChild(((OwO[7]("eXRXGqcDcWcVcqcY",(0x8a),5))))and DEu7:FindFirstChild(((OwO[7]("qbXWfffRfzWetcfY",(0x28),6)) .. (OwO[7]("XbXcXtqcWGWAtzWf",(0x28),6))))and DEu7.Humanoid.Health>(0x2f1-0x2f1)then
repeat
(game:GetService(((OwO[7]("bDzzVbYeYqYcYWRVeVGA",(0xbd),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("VtbGbVbWbYzzYcYqtGbWYYVDYAVVVG",(0x66),5)))]);
DEu7.Humanoid.WalkSpeed=(0xba-0xba);
DEu7.HumanoidRootPart.Size=Vector3.new((0x1d-0x1c),(0x23c-0x23b),((1+0x26c)-0x26c));
PosMon=DEu7.HumanoidRootPart.CFrame;
if(((814*1737+3)%32)==0x19)then end
MonFarm=DEu7.Name;
TweenPlayer(DEu7.HumanoidRootPart.CFrame*Pos);
Attack();
until not DEu7.Parent or DEu7.Humanoid.Health<=((0+0x331)-0x331)or
(not _G.Settings.DragonDojo[((OwO[7]("RXYYAsscstAfebqAXefbDR",(0x4f),6)) .. (OwO[7]("ARAzAcsqAXebqWfXXXfb",(0x4f),6)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((1091*2966+4)%38)>=0x26)then end
function autoKillHydraEnforcer()
if not(game:GetService(((OwO[7]("tWtRbXzGVbVzYzYcVA",(0xe2),6))))).Enemies:FindFirstChild(((OwO[7]("RYVcGzYARWsGcGRbefRsRqctcVeD",(0xdb),4))))then
TweenPlayer(CFrame.new((4789.29639+0x1-0x1),(1078.59082*1.0),(962.764099+0x0),-(0.381989956+0x1-0x1),(1.98627319e-8*1.0),(0.924166501+0x0),
(1.26859874e-8+0x0),(0x6f-0x6e),-(1.62490341e-8+0x1-0x1),-(0.924166501+0x0),(5.51699708e-9+0x1-0x1),-(0.381989956+0x1-0x1)));
else
if(((1259*1526+4)%40)==0x15)then end
for kgeu,w2VL in pairs((game:GetService(((OwO[7]("bRYbVeYDVfYqVsVeVt",(0xef),5))))).Enemies:GetChildren())do
if w2VL.Name==((OwO[7]("bttqbVzDVbVbYzzztRGtRsRGcVGD",(0xb1),6)))then
if w2VL:FindFirstChild(((OwO[7]("DXDDDtDXfeXGttWR",(0x4a),1))))and w2VL:FindFirstChild(((OwO[7]("sVsfsXXb",(0xac),2)) .. (OwO[7]("stszsVsD",(0xac),2)) .. (OwO[7]("AtAqsVqe",(0xac),2)) .. (OwO[7]("AtAADbqA",(0xac),2))))and w2VL.Humanoid.Health>(0x2f0-0x2f0)then
repeat
(game:GetService(((OwO[7]("WeXXfAtAXRfcfXXeXttG",(0x42),5))))).Heartbeat:wait();
if OwO[6](OwO[10][4])~=1392458129 then error(0xbee9) end
AutoHaki();
if(((1254*2233+4)%39)==0x2)then end
EquipWeapon(_G.Settings.Main[((OwO[7]("cqcecDeXscsqqcqzebWXXqtAWXWAzG",(0x6),1)))]);
if(((3012*3176+6)%68)==0x16)then end
w2VL.Humanoid.WalkSpeed=(0x119-0x119);
if(((2596*2352+2)%42)==0x29)then end
w2VL.HumanoidRootPart.Size=Vector3.new((0x28d-0x28c),(0x2d8-0x2d7),(0xdc-0xdb));
if(((1033*3161+6)%16)>=0x10)then end
PosMon=w2VL.HumanoidRootPart.CFrame;
MonFarm=w2VL.Name;
TweenPlayer(w2VL.HumanoidRootPart.CFrame*Pos);
Attack();
until not w2VL.Parent or w2VL.Humanoid.Health<=((0+0xc8)-0xc8)or
(not _G.Settings.DragonDojo[((OwO[7]("RqYXYVGXsbctRs",(0xdc),4)) .. (OwO[7]("VDYGAeesGGRGGb",(0xdc),4)) .. (OwO[7]("YcAzezGWRWRbGA",(0xdc),4)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((291*1768+5)%52)==0x9)then end
function autoDestroyHydraTrees()
local _b5eT=CFrame.new((5260.28223+0x0),(1004.24329+0x0),(347.062622+0x0),(0.923247099*1.0),-(3.70291953e-9+0x0),(0.384206682*1.0),
-(6.71108058e-10+0x1-0x1),((1+0x2d6)-0x2d6),(1.12505019e-8+0x1-0x1),-(0.384206682+0x0),-(1.06448379e-8+0x0),(0.923247099+0x1-0x1));
local _Ua4=CFrame.new((5237.94775*1.0),(1004.24329+0x0),(429.596344*1.0),(0.371416599+0x0),(2.07420636e-9+0x1-0x1),(0.92846632*1.0),
(4.76562345e-9+0x1-0x1),(0x5-0x4),-(4.14041734e-9+0x0),-(0.92846632*1.0),(5.96254068e-9*1.0),(0.371416599+0x1-0x1));
if(((3566*1159+5)%36)==0xe)then end
local _nCDN=CFrame.new((5320.87793+0x1-0x1),(1004.24329*1.0),(439.152954*1.0),(0.136340275+0x1-0x1),-(9.95428806e-8*1.0),-(0.990662038+0x0),
(6.10136723e-8*1.0),(0x323-0x322),-(9.20841288e-8*1.0),(0.990662038+0x0),-(4.78891593e-8*1.0),(0.136340275+0x0));
if OwO[6](OwO[10][1])~=2307926948 then error(0xd481) end
local _yT3T=CFrame.new((5346.70752+0x0),(1004.24329+0x1-0x1),(359.389008*1.0),(0.296962529+0x1-0x1),(6.42768185e-8+0x0),-(0.954889119*1.0),
-(7.37323518e-8+0x0),(0xcc-0xcb),(4.43832349e-8+0x1-0x1),(0.954889119*1.0),(5.72260639e-8+0x1-0x1),(0.296962529+0x1-0x1));
if(((441*406+4)%12)==0x9)then end
local _zjx0w=(game:GetService(((OwO[7]("sRDfssqeDcqqDA",(0x5b),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame;
if(((514*2859+5)%23)>=0x17)then end
if(_zjx0w.Position-_b5eT.Position).Magnitude<=(0x6c-0x69)then
useAllSkill();
else
if OwO[6](OwO[10][2])~=4189519857 then error(0xc9da) end
TweenPlayer(_b5eT);
end
if(((530*805+6)%53)==0x14)then end
if(_zjx0w.Position-_Ua4.Position).Magnitude<=(0x9b-0x98)then
useAllSkill();
else
if(((3145*3147+3)%13)==0x5)then end
TweenPlayer(_Ua4);
end
if OwO[6](OwO[10][3])~=1397065489 then error(0xeb12) end
if(_zjx0w.Position-_nCDN.Position).Magnitude<=(0x1b-0x18)then
useAllSkill();
else
if(((3985*3202+2)%58)==0x20)then end
TweenPlayer(_nCDN);
end
if OwO[6](OwO[10][4])~=1392458129 then error(0xb20c) end
if(_zjx0w.Position-_yT3T.Position).Magnitude<=(0x60-0x5d)then
useAllSkill();
else
if(((499*3155+4)%63)>=0x3f)then end
TweenPlayer(_yT3T);
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0xb4cf) end
DoneSkillGun=((0x0==0x1));
if(((4074*1266+5)%38)==0xa)then end
DoneSkillSword=((not(0x0==0x0)));
DoneSkillFruit=((0x0==0x1));
if(((513*1180+5)%26)>=0x1a)then end
DoneSkillMelee=((not(0x0==0x0)));
function useAllSkill()
if DoneSkillFruit==((2<1))then
for szlc,_Lp5d in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _Lp5d:IsA(((OwO[7]("DXAeAqsY",(0x30),4))))then
if _Lp5d.ToolTip==((OwO[7]("bGbVzcVftDWfGWGWGGVY",(0xd2),6)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Lp5d);
end
end
end
(game:service(((OwO[7]("qDAAsXDcDRqGqeseqDqs",(0xaa),5)) .. (OwO[7]("sssfDqqDqWqGqfqVDW",(0xaa),5))))):SendKeyEvent(((0x0==0x0)),((OwO[7]("RY",(0x7),2))),((0x0==0x1)),game);
if OwO[6](OwO[10][2])~=4189519857 then error(0x3d83) end
wait((0x2a5-0x2a5));
(game:service(((OwO[7]("XGtGtVbtzq",(0x94),1)) .. (OwO[7]("tqtsXszRze",(0x94),1)) .. (OwO[7]("WcWzXRzVbb",(0x94),1)) .. (OwO[7]("tqtVWfbz",(0x94),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("Vq",(0xc5),4))),(((1+1)==0x1)),game);
(game:service(((OwO[7]("ssDzDADADW",(0x6b),6)) .. (OwO[7]("sGsqAtDqDs",(0x6b),6)) .. (OwO[7]("sVsWAYqYXf",(0x6b),6)) .. (OwO[7]("DtsqDeDs",(0x6b),6))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("AV",(0xaf),5))),((not(0x0==0x0))),game);
wait((0x190-0x190));
(game:service(((OwO[7]("sqssqeXWXRXRqq",(0x4e),6)) .. (OwO[7]("sbARqRXtXYXDqW",(0x4e),6)) .. (OwO[7]("qYqtqDXffY",(0x4e),6))))):SendKeyEvent(((not(0x0==0x0))),((OwO[7]("sf",(0x7e),6))),(((0x1-0x1)==0x2)),game);
(game:service(((OwO[7]("DXDRqRft",(0x8f),2)) .. (OwO[7]("XcDqXfqb",(0x8f),2)) .. (OwO[7]("DXDVqWqc",(0x8f),2)) .. (OwO[7]("qtDsXffA",(0x8f),2)) .. (OwO[7]("DRqsXW",(0x8f),2))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("bq",(0x84),3))),((2<1)),game);
if(((503*1446+1)%55)==0x24)then end
wait((0x316-0x316));
(game:service(((OwO[7]("bAzDzfzRVWYWGA",(0x16),2)) .. (OwO[7]("zYYWzWzGVbVsRR",(0x16),2)) .. (OwO[7]("zbVGVsYeYb",(0x16),2))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("zX",(0xea),6))),((not(0x0==0x0))),game);
(game:service(((OwO[7]("VtDsXVDXseAzAA",(0x56),3)) .. (OwO[7]("ctWqfVqXqeczts",(0x56),3)) .. (OwO[7]("YVqfGcbzbq",(0x56),3))))):SendKeyEvent(((1<2)),((OwO[7]("Ys",(0xcf),4))),((2<1)),game);
if OwO[6](OwO[10][3])~=1397065489 then error(0x65f9) end
wait((0x0-0x0));
(game:service(((OwO[7]("sYARAzAG",(0x29),4)) .. (OwO[7]("cGsfAcqt",(0x29),4)) .. (OwO[7]("cqAWAWAG",(0x29),4)) .. (OwO[7]("DXsfARsc",(0x29),4)) .. (OwO[7]("AVAsAz",(0x29),4))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("cf",(0xb),1))),((2<1)),game);
(game:service(((OwO[7]("XbfVXRfffeWebb",(0x5e),2)) .. (OwO[7]("XqWeXefXfAWzzf",(0x5e),2)) .. (OwO[7]("XAWXWztWWA",(0x5e),2))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("qR",(0xb9),2))),(((1+1)==0x1)),game);
if(((1977*1885+3)%17)==0xb)then end
wait((0x70-0x70));
(game:service(((OwO[7]("cXGeRWeReqcVcGRGeXcc",(0x8b),5)) .. (OwO[7]("RtRYescAcbcVctcbcA",(0x8b),5))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("Xe",(0x33),6))),((0x0==0x1)),game);
DoneSkillFruit=(((0x1+0x0)==0x1));
end
if DoneSkillMelee==((0x0==0x1))then
for mZdY,iignK in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if iignK:IsA(((OwO[7]("VRqzefDD",(0x54),3))))then
if iignK.ToolTip==((OwO[7]("tsXVteWAzR",(0x82),1)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(iignK);
end
end
end
(game:service(((OwO[7]("WefXXbXYXz",(0x40),5)) .. (OwO[7]("fsfztqfsXX",(0x40),5)) .. (OwO[7]("XRXstcfWfD",(0x40),5)) .. (OwO[7]("fsfDftXf",(0x40),5))))):SendKeyEvent(((0x0==0x0)),((OwO[7]("Ac",(0x86),6))),((2<1)),game);
if OwO[6](OwO[10][4])~=1392458129 then error(0x346e) end
wait((0x264-0x264));
(game:service(((OwO[7]("AAbqstbY",(0xdd),3)) .. (OwO[7]("fqeDztYz",(0xdd),3)) .. (OwO[7]("AAtqbWAb",(0xdd),3)) .. (OwO[7]("RsGDztqV",(0xdd),3)) .. (OwO[7]("bqftzb",(0xdd),3))))):SendKeyEvent(((2<1)),((OwO[7]("Ge",(0x16),5))),(((1+1)==0x1)),game);
(game:service(((OwO[7]("fbWVfRWfWetezb",(0x4e),2)) .. (OwO[7]("fqtefeWXWAtzVf",(0x4e),2)) .. (OwO[7]("fAtXtzbWtA",(0x4e),2))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("Gq",(0x11),2))),((0x0==0x1)),game);
wait(((0+0x2e)-0x2e));
(game:service(((OwO[7]("sDqXDtDcqbXbfD",(0x84),2)) .. (OwO[7]("DRXbDbDeqVqqWc",(0x84),2)) .. (OwO[7]("DVqeqqXAXV",(0x84),2))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("Ds",(0x97),3))),((2<1)),game);
(game:service(((OwO[7]("VfYtVVVDYYGYef",(0x1),2)) .. (OwO[7]("VAGYVYVsYRGWeD",(0x1),2)) .. (OwO[7]("VRYsGWGqGR",(0x1),2))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("VD",(0xad),4))),((2<1)),game);
wait((0x1d8-0x1d8));
(game:service(((OwO[7]("bctstRtAbX",(0x9d),4)) .. (OwO[7]("bXteVWbWbz",(0x9d),4)) .. (OwO[7]("WAtWzDbqbY",(0x9d),4)) .. (OwO[7]("bXtqbVtD",(0x9d),4))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("tA",(0xfe),6))),(((1+1)==0x1)),game);
(game:service(((OwO[7]("cGGGeVctAqAAAA",(0x4),1)) .. (OwO[7]("eYGqebcWADDXAf",(0x4),1)) .. (OwO[7]("GXGXcteWAG",(0x4),1))))):SendKeyEvent(((0x0==0x0)),((OwO[7]("RA",(0x6),3))),((2<1)),game);
if(((1317*660+2)%60)==0x24)then end
wait((0x1dc-0x1dc));
(game:service(((OwO[7]("tebAtqbYzXVXYe",(0x28),2)) .. (OwO[7]("bzVXbXbVzWzcGY",(0x28),2)) .. (OwO[7]("bWzVzcVGVW",(0x28),2))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("Vt",(0xb5),4))),((2<1)),game);
if(((2101*1108+1)%47)==0x1c)then end
DoneSkillMelee=((1<2));
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x3a78) end
if DoneSkillSword==(((0x1-0x1)==0x2))then
for aet,_dGmIQ in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _dGmIQ:IsA(((OwO[7]("DssYsADb",(0x3d),4))))then
if _dGmIQ.ToolTip==((OwO[7]("zVVsYtGbVR",(0xe1),6)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_dGmIQ);
end
end
end
(game:service(((OwO[7]("bDbXtAtq",(0xa0),4)) .. (OwO[7]("WqbGbWVe",(0xa0),4)) .. (OwO[7]("tVtRtRtq",(0xa0),4)) .. (OwO[7]("zYbGbXzW",(0xa0),4)) .. (OwO[7]("tsbbtA",(0xa0),4))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("Aq",(0x82),6))),((not(0x0==0x0))),game);
wait((0x21d-0x21d));
(game:service(((OwO[7]("tWtcbcVz",(0x3d),2)) .. (OwO[7]("zsbfztbV",(0x3d),2)) .. (OwO[7]("tWtGbbbs",(0x3d),2)) .. (OwO[7]("bztqztVD",(0x3d),2)) .. (OwO[7]("tcbqzb",(0x3d),2))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("Ve",(0x30),3))),((not(0x0==0x0))),game);
(game:service(((OwO[7]("tYWRWzWGWAbztqVYbYbe",(0x89),4)) .. (OwO[7]("fGfDbetcttbzbbbcbt",(0x89),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("YY",(0xcb),4))),((2<1)),game);
if(((606*343+2)%90)==0x44)then end
wait(((0+0x322)-0x322));
(game:service(((OwO[7]("tqtztstVbX",(0x89),1)) .. (OwO[7]("XGtXXVWAbz",(0x89),1)) .. (OwO[7]("fAWGXWWtzc",(0x89),1)) .. (OwO[7]("XGtcWetX",(0x89),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("fc",(0x34),6))),(((0x1-0x1)==0x2)),game);
DoneSkillSword=(((0x1+0x0)==0x1));
end
if DoneSkillGun==((2<1))then
for m7F,mbCJ1 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if mbCJ1:IsA(((OwO[7]("eGeActsz",(0xcf),2))))then
if mbCJ1.ToolTip==((OwO[7]("DzcAAG",(0x28),4)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(mbCJ1);
end
end
end
(game:service(((OwO[7]("RRGcGYGeGDeYef",(0xeb),4)) .. (OwO[7]("eVGVGRGRGqcceA",(0xeb),4)) .. (OwO[7]("GfRtRWRRRf",(0xeb),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("sX",(0xb9),5))),((not(0x0==0x0))),game);
if(((539*1530+2)%13)==0x8)then end
wait((0.1+0x0));
(game:service(((OwO[7]("WsfqfcfDWWtctzzstsbX",(0x7f),4)) .. (OwO[7]("XDfbbXtfWRtctebftR",(0x7f),4))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("AX",(0x16),4))),((0x0==0x1)),game);
(game:service(((OwO[7]("bezWzRzRbq",(0xfe),6)) .. (OwO[7]("bzbAtXzAze",(0xfe),6)) .. (OwO[7]("bttqtbVbVD",(0xfe),6)) .. (OwO[7]("zXbAzYze",(0xfe),6))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("Ds",(0x41),4))),(((1+1)==0x1)),game);
wait((0.1+0x1-0x1));
(game:service(((OwO[7]("zAttRcVt",(0xf9),3)) .. (OwO[7]("GqsWfczf",(0xf9),3)) .. (OwO[7]("zAbtXeDX",(0xf9),3)) .. (OwO[7]("XsqWfcsW",(0xf9),3)) .. (OwO[7]("ttzcYX",(0xf9),3))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("eD",(0xfc),1))),((0x0==0x1)),game);
DoneSkillGun=(((2-1)==0x1));
end
DoneSkillGun=(((1+1)==0x1));
DoneSkillSword=((2<1));
DoneSkillFruit=((0x0==0x1));
if(((4032*1661+6)%87)==0x1c)then end
DoneSkillMelee=((not(0x0==0x0)));
end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.DragonDojo[((OwO[7]("ebqAXefbDR",(0x4f),6)) .. (OwO[7]("ebqeXGXXDD",(0x4f),6)) .. (OwO[7]("DRXYqYXcDe",(0x4f),6)) .. (OwO[7]("DRDqXtDbAG",(0x4f),6)) .. (OwO[7]("fe",(0x4f),6)))]then
pcall(function()
if((game:GetService(((OwO[7]("szsDDYsqDtqWqWqAfc",(0x86),2))))):WaitForChild(((OwO[7]("RRcfeYccAGADAqAYDDDeqXXbDz",(0x57),6))))):FindFirstChild(((OwO[7]("ceGVRVRz",(0x9),5))))then
CollectBlazeEmber();
end
end);
end
end
end);
if(((539*4075+5)%96)>=0x60)then end
CraftVolcanicMagnetButton=_UWQCJ.DragonDojoTab:Button({
Title=((OwO[7]("VfGcccRVYfsY",(0x5),6)) .. (OwO[7]("YVYqcAGcVesR",(0x5),6)) .. (OwO[7]("bVVfAXVfGAsR",(0x5),6))),
Callback=function()
(((game:GetService(((OwO[7]("tDXAfVXqXRtDtcWttf",(0xc8),5)) .. (OwO[7]("XGtefWXAfWtAtstW",(0xc8),5))))):WaitForChild(((OwO[7]("zXbWtqbWbWzVbs",(0x9e),4))))):WaitForChild(((OwO[7]("tfXXXfXbWXtA",(0xc5),5))))):InvokeServer(
((OwO[7]("fftYzRbsVezGYXRWGY",(0xa0),1))),((OwO[7]("AcAzeAqVsA",(0x17),3))),((OwO[7]("RqfYbAVzVetfbAGfcVVqDbVsXWscqt",(0x69),3))));
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x721b) end
local KYuR=_UWQCJ.SeaEventTab:Section({
Title=((OwO[7]("qececzffzXzfWeYctqbtWftc",(0xd6),1))),
TextXAlignment=((OwO[7]("cbRXRbRc",(0x2),5)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xc965) end
local _KI9xt={((OwO[7]("VqVDVqYtRXGDccet",(0xca),1))),((OwO[7]("ebGVGfeDeDqYRAebeXcqescY",(0xb),5))),((OwO[7]("VGbWVAYXYX",(0xba),1)) .. (OwO[7]("zsVAVAYXVe",(0xba),1)) .. (OwO[7]("zAVRVAYGVt",(0xba),1)) .. (OwO[7]("zRbqYc",(0xba),1))),((OwO[7]("GfRtGcGX",(0xc4),6)) .. (OwO[7]("GeVGGqef",(0xc4),6)) .. (OwO[7]("zeGzRGRb",(0xc4),6)) .. (OwO[7]("YRGGRtez",(0xc4),6)) .. (OwO[7]("GqRY",(0xc4),6))),((OwO[7]("qteftqfstcAGfzWzqWDffDDscG",(0x42),3))),
((OwO[7]("VcYGYDRVRAGXRecRsYsVAzqtDq",(0xcc),1))),((OwO[7]("cGebeXcVeGcAstcqAfAVAe",(0x4),4))),((OwO[7]("zGARDRtRDeDRYRDRYGWRAc",(0xe0),3)))};
if OwO[6](OwO[10][4])~=1392458129 then error(0xa2db) end
local X6a2={((OwO[7]("Vq",(0x58),2))),((OwO[7]("bA",(0x7a),4))),((OwO[7]("qz",(0xd0),2))),((OwO[7]("zb",(0x92),1))),((OwO[7]("Gt",(0xa3),5))),((OwO[7]("cX",(0x2c),3))),((OwO[7]("AecDGVAecRGs",(0xe8),5)))};
ChooseBoatDropdown=_UWQCJ.SeaEventTab:Dropdown({
Title=((OwO[7]("ReGGDYAbRAXzAqcefDAeAetA",(0xa4),6))),
Values=_KI9xt,
Value=_G.Settings.SeaEvent[((OwO[7]("ADDGDffztDXfXYqqfYfAfAWebt",(0x62),2)))],
Callback=function(_ocP)
_G.Settings.SeaEvent[((OwO[7]("sWtfbqVqsqWRzYsbftDfGqGszG",(0x92),3)))]=_ocP;
(getgenv()).SaveSetting();
end
});
ChooseZoneDropdown=_UWQCJ.SeaEventTab:Dropdown({
Title=((OwO[7]("GsRVDzAXAYXfAscGfAAGAGte",(0xa6),6))),
Values=X6a2,
Value=_G.Settings.SeaEvent[((OwO[7]("RAeYsRAsqGqeDbfXbYXXWWWDzV",(0x23),1)))],
Callback=function(_hbL)
_G.Settings.SeaEvent[((OwO[7]("qfqeqXqAqzDYqzDReessDcDqfc",(0x2d),5)))]=_hbL;
(getgenv()).SaveSetting();
end
});
if(((3183*2248+5)%32)>=0x20)then end
BoatTweenSpeedSlider=_UWQCJ.SeaEventTab:Slider({
Title=((OwO[7]("csWWqVActRfq",(0xa1),4))),
Step=(0x21-0x20),
Value={
Min=(0x22f-0x22e),
Max=((350+0x82)-0x82),
Default=_G.Settings.SeaEvent[((OwO[7]("WGXXftXzzDWq",(0x66),4)) .. (OwO[7]("qtXeXqXczDtX",(0x66),4)) .. (OwO[7]("qeXeXqfz",(0x66),4)))]
},
Callback=function(_XGcgg)
_G.Settings.SeaEvent[((OwO[7]("AXscAfRVqtDRXXsA",(0x5d),6)) .. (OwO[7]("cqARsWDVsWeGqqqq",(0x5d),6)))]=_XGcgg;
end
});
AutoSailBoatToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("YfcVeVGXAzcsRXqzAR",(0x56),4))),
Desc=((OwO[7]("cbqRWcqYDWbVfbqeVb",(0x7b),6)) .. (OwO[7]("cAqtWAXzffbVWtqcVb",(0x7b),6)) .. (OwO[7]("DDqYWescDsbYfYqbVt",(0x7b),6))),
Value=_G.Settings.SeaEvent[((OwO[7]("RfecebsGXfcAAVszDe",(0xbb),2)))],
Callback=function(c7a)
_G.Settings.SeaEvent[((OwO[7]("tRztbAGXeRVbVDYsRW",(0x13),2)))]=c7a;
StopTween(_G.Settings.SeaEvent[((OwO[7]("tAXttAWbfcVAbDYzYt",(0x83),1)))]);
(getgenv()).SaveSetting();
if not _G.Settings.SeaEvent[((OwO[7]("DVARqWDWeftVXGtctR",(0x3d),1)))]then
_G.SeaSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
end
end
});
if(((2909*1926+6)%64)>=0x40)then end
local mRX;
if OwO[6](OwO[10][1])~=2307926948 then error(0xe0f6) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.SeaEvent[((OwO[7]("VWVXVVGWAtGVGAGbRAefefeqAG",(0xdd),2)))]==((OwO[7]("GG",(0x64),3)))then
mRX=CFrame.new(-(21998.375*1.0),(30.0006084*1.0),-(682.309143+0x0),(0.120013528*1.0),(0.00690158736+0x0),
(0.99274826*1.0),-(0.0574118942+0x1-0x1),(0.998350561*1.0),-(2.36509201e-10+0x1-0x1),-(0.991110802+0x1-0x1),-(0.0569955558+0x1-0x1),
(0.120211802*1.0));
elseif _G.Settings.SeaEvent[((OwO[7]("DWDXDVXWbtXVXAXbfAWfWfWqbG",(0x5d),2)))]==((OwO[7]("AA",(0xfa),4)))then
mRX=CFrame.new(-(26779.5215+0x0),(30.0005474+0x0),-(822.858032+0x1-0x1),(0.307457417+0x1-0x1),(0.019647358*1.0),
(0.951358974+0x1-0x1),-(0.0637726262+0x0),(0.997964442+0x1-0x1),-(4.15334017e-10*1.0),-(0.949422479+0x0),-(0.0606706589+0x1-0x1),
(0.308084518+0x0));
elseif _G.Settings.SeaEvent[((OwO[7]("GVRGeWRVVzcWcAsbAAsYDYDRDX",(0x6a),6)))]==((OwO[7]("ff",(0x6d),5)))then
mRX=CFrame.new(-(31171.957+0x1-0x1),(30.0001011+0x1-0x1),-(2256.93774+0x0),(0.37637493*1.0),(0.0150483791+0x0),
(0.926345229+0x0),-(0.0399504974*1.0),(0.999201655*1.0),(2.70896673e-11*1.0),-(0.925605655*1.0),-(0.0370079502+0x0),
(0.376675636+0x0));
elseif _G.Settings.SeaEvent[((OwO[7]("bbbWbGVbezVGVDVVYDGtGtRfee",(0xfb),2)))]==((OwO[7]("sR",(0xeb),2)))then
mRX=CFrame.new(-(34054.6875*1.0),(30.2187767+0x1-0x1),-(2560.12012+0x0),(0.0935864747*1.0),-(0.00122954219*1.0),
(0.995610416+0x0),(0.0624034069*1.0),(0.998040259+0x1-0x1),-(0.00463332096+0x0),-(0.993653536+0x0),(0.062563099*1.0),(0.0934797972*1.0));
elseif _G.Settings.SeaEvent[((OwO[7]("qzDGDVqWqRDsXfXYzXfcXcfffq",(0x44),4)))]==((OwO[7]("fR",(0xaa),2)))then
mRX=CFrame.new(-(38887.5547+0x0),(30.0004578+0x0),-(2162.99023+0x0),-(0.188895494+0x0),-(0.00704088295*1.0),
(0.981971979+0x0),-(0.0372481011*1.0),(0.999306023*1.0),-(1.39882339e-9+0x0),-(0.981290519*1.0),-(0.0365765914*1.0),
-(0.189026669+0x0));
elseif _G.Settings.SeaEvent[((OwO[7]("VcVfWYcDVYDReqXbccGfDYtsGX",(0x4a),3)))]==((OwO[7]("fA",(0x69),5)))then
mRX=CFrame.new(-(44541.7617*1.0),(30.0003204+0x1-0x1),-(1244.8584+0x1-0x1),-(0.0844199061+0x0),-(0.00553312758+0x1-0x1),
(0.9964149+0x0),-(0.0654025897+0x1-0x1),(0.997858942+0x0),(2.02319411e-10+0x1-0x1),-(0.99428153+0x1-0x1),-(0.0651681125+0x1-0x1),
-(0.0846010372*1.0));
elseif _G.Settings.SeaEvent[((OwO[7]("ssWRDzqWRRRRYzWXRscRqzWfGD",(0x44),3)))]==((OwO[7]("ADVWcfVRDDez",(0x34),3)))then
mRX=CFrame.new(-(148073.359+0x0),(8.99999523+0x0),(7721.05078+0x0),-(0.0825930536*1.0),-(0.00000154416148+0x0),
(0.996583343+0x0),-(0.000018696026+0x1-0x1),(0x2bb-0x2ba),-(3.91858095e-13+0x0),-(0.996583343+0x0),-(0.0000186321486+0x1-0x1),
-(0.0825930536+0x0));
end
end
end);
end);
if(((2901*2402+5)%14)>=0xe)then end
function CheckBoat()
if OwO[6](OwO[10][2])~=4189519857 then error(0x42b5) end
for zMO,_TpF in pairs((game:GetService(((OwO[7]("YAeffWYVDRqsRqstDY",(0x6d),3))))).Boats:GetChildren())do
if _TpF.Name==_G.Settings.SeaEvent[((OwO[7]("ceRfDYcqWYDRVqGbYcGfeYcsbX",(0x8a),3)))]then
for _FUIx,_gAMXW in pairs(_TpF:GetChildren())do
if _gAMXW.Name==((OwO[7]("qzADXeDWqzDYfcqWqe",(0x3e),4)))then
return _TpF;
end
end
end
end
if(((322*1489+5)%74)==0x40)then end
return((not(0x0==0x0)));
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x9111) end
function CheckEnemiesBoat()
if(game:GetService(((OwO[7]("AqDbXAfefYWYWczDzz",(0x5a),1))))).Enemies:FindFirstChild(((OwO[7]("sGYsAfWYbReAqfzY",(0xcc),3))))or
(game:GetService(((OwO[7]("czWRbsRXDbcRVAYfcV",(0x3c),3))))).Enemies:FindFirstChild(((OwO[7]("WVWDtbbtbDVXtRVzYsYtGsGsYs",(0xca),6))))or
(game:GetService(((OwO[7]("sDDYqXDGDAqcqcXzWb",(0x7d),2))))).Enemies:FindFirstChild(((OwO[7]("XGqbqXXVqG",(0x54),4)) .. (OwO[7]("qtfVqXXVqD",(0x54),4)) .. (OwO[7]("qbfcqXqDXz",(0x54),4)) .. (OwO[7]("qYqRqs",(0x54),4))))then
return((not(0x1==0x0)));
end
return(((0x1-0x1)==0x2));
end
if OwO[6](OwO[10][4])~=1392458129 then error(0xe8ff) end
function CheckShark()
if(((3324*392+2)%45)==0x1e)then end
for _cKbQ,_bVh in pairs((game:GetService(((OwO[7]("zfVAYWRVGRGYRzRWGc",(0xfb),5))))).Enemies:GetChildren())do
if _bVh.Name==((OwO[7]("AtstAcscAq",(0x7b),6)))and _bVh:FindFirstChild(((OwO[7]("DADDDqqYXcXVXztR",(0x77),2))))and _bVh:FindFirstChild(((OwO[7]("WWfWXRXX",(0xc9),5)) .. (OwO[7]("XbXGXsXz",(0xc9),5)) .. (OwO[7]("tGXGXcfz",(0xc9),5)) .. (OwO[7]("teXVfVfz",(0xc9),5))))and
_bVh.Humanoid.Health>(0x0-0x0)then
if(game:GetService(((OwO[7]("WfWGWqbYztzbVbVezc",(0xf3),6))))).Enemies:FindFirstChild(((OwO[7]("ftftWcWcbY",(0x5e),2))))then
if(_bVh.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((200+0x222)-0x222)then
return(((2-1)==0x1));
end
end
end
end
return((2<1));
end
function CheckPiranha()
for Nsl,E8zM in pairs((game:GetService(((OwO[7]("YYYAYbRWRqeqcteVss",(0xd2),1))))).Enemies:GetChildren())do
if E8zM.Name==((OwO[7]("YXYbVGYVYeYRVq",(0x6e),5)))and E8zM:FindFirstChild(((OwO[7]("DVsbqRDVfbXWXRtY",(0x44),1))))and E8zM:FindFirstChild(((OwO[7]("eRDYXzRtDfeqeAqR",(0x82),3)) .. (OwO[7]("eGzVDzYXcXGqXszG",(0x82),3))))and
E8zM.Humanoid.Health>(0x0-0x0)then
if(game:GetService(((OwO[7]("tctXWXWDbczcYqYWVf",(0x86),1))))).Enemies:FindFirstChild(((OwO[7]("qAVcfVDzsfVqqR",(0x3),3))))then
if(E8zM.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x1068-0xfa0)then
return(((2-1)==0x1));
end
end
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x15d1) end
return((0x0==0x1));
end
if OwO[6](OwO[10][2])~=4189519857 then error(0x6124) end
function AddEsp(oGIx,_VPBc)
local _vfCd=Instance.new(((OwO[7]("VAbebAzfVXzGVczqYWRbVcYA",(0xaa),4))));
if OwO[6](OwO[10][3])~=1397065489 then error(0x24cb) end
local _qU91S=Instance.new(((OwO[7]("XtqYDRqWfqXqftfzft",(0x53),4))));
_vfCd.Parent=_VPBc;
if(((640*4086+6)%93)==0x55)then end
_vfCd.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_vfCd.Active=(((2-1)==0x1));
if OwO[6](OwO[10][4])~=1392458129 then error(0x9858) end
_vfCd.Name=oGIx;
if OwO[6](OwO[10][1])~=2307926948 then error(0xc9be) end
_vfCd.AlwaysOnTop=((1<2));
if(((302*1915+5)%35)==0x2)then end
_vfCd.LightInfluence=(0x289-0x288);
_vfCd.Size=UDim2.new((0x104-0x104),(0x7*0x1c+0x4),(0x1da-0x1da),(0xc*0x4+0x2));
_vfCd.StudsOffset=Vector3.new((0x0-0x0),(2.5+0x1-0x1),(0x357-0x357));
_qU91S.Parent=_vfCd;
if OwO[6](OwO[10][2])~=4189519857 then error(0xf3ac) end
_qU91S.BackgroundColor3=Color3.fromRGB((0x76*0x2+0x13),((255+0x1d9)-0x1d9),((255+0x316)-0x316));
if OwO[6](OwO[10][3])~=1397065489 then error(0xaf0b) end
_qU91S.BackgroundTransparency=(0xd-0xc);
if OwO[6](OwO[10][4])~=1392458129 then error(0x6746) end
_qU91S.Size=UDim2.new(((1+0x2a9)-0x2a9),((0+0x95)-0x95),((1+0x149)-0x149),(0x0-0x0));
_qU91S.Font=Enum.Font.GothamBold;
_qU91S.TextColor3=Color3.fromRGB((0x1fe-0xff),((255+0x147)-0x147),(0x27d8-0x26d9));
_qU91S.TextSize=(0x96-0x87);
if(((443*2217+3)%48)==0x0)then end
_qU91S.Text="";
end
if(((116*2098+5)%27)>=0x1b)then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.SeaEvent[((OwO[7]("bcVzzDRWccYVGXGqeb",(0x1),2)))]then
if not CheckBoat()then
local mcOd=CFrame.new(-(16927.451171875*1.0),(9.0863618850708+0x1-0x1),(433.8642883300781+0x1-0x1));
if(mcOd.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0xa03-0x233)then
BTP(mcOd);
else
BuyBoat=TweenPlayer(mcOd);
end
if((CFrame.new((-(16927.451171875+0x1-0x1)),(9.0863618850708+0x0),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x5*0x2+0x0)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((OwO[7]("zsttRcbt",(0x99),3)) .. (OwO[7]("sAWWqcqX",(0x99),3)) .. (OwO[7]("sAXfGctX",(0x99),3)) .. (OwO[7]("DsWWDeRX",(0x99),3)) .. (OwO[7]("tX",(0x99),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("fGeRDRzcbGVGcc",(0x60),3))),_G.Settings
.SeaEvent[((OwO[7]("YeVsVcYYYDYWGVGAszcGRXetRz",(0xc9),4)))]);
for uR2L,_mei in pairs((game:GetService(((OwO[7]("XsqeqAXGXzXsWfWbWY",(0x60),4))))).Boats:GetChildren())do
if _mei.Name==_G.Settings.SeaEvent[((OwO[7]("ceeseccYcDcWAVAAfzqGsXDtsz",(0x9),4)))]then
if(_mei.VehicleSeat.CFrame.Position-
(game:GetService(((OwO[7]("ceGcGzRGcceRec",(0x9),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xc8-0x64)then
AddEsp(((OwO[7]("sbDXccqtDRXXsAfAqR",(0x4b),6))),_mei);
end
end
end
wait((0x12a-0x129));
end
elseif CheckBoat()then
for hs4gU,HjXN in pairs((game:GetService(((OwO[7]("cteXeWeDecctAYAeAs",(0x6),4))))).Boats:GetChildren())do
if HjXN.Name==_G.Settings.SeaEvent[((OwO[7]("DDXGXftzzDWfWYfqtYtAtAbeVt",(0x42),2)))]then
if HjXN:FindFirstChild(((OwO[7]("AcAqXbsAqVDqWtqtWV",(0x85),2))))then
if(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("RGcGeYeVeeeDsYsq",(0x16),5))))).Sit==((not(0x0==0x0)))then
if CheckShark()and _G.Settings.SeaEvent[((OwO[7]("VYVYYqYqRcszGqRfeRAcqGcXcWcGqt",(0xc4),2)))]or
(game:GetService(((OwO[7]("RDezeAAbsXsfDfDYsG",(0x76),6))))).Enemies:FindFirstChild(((OwO[7]("sYDYsqDqXtXcfffsWVWWfe",(0x31),6))))and
_G.Settings.SeaEvent[((OwO[7]("fWttbsbttqzb",(0x9f),1)) .. (OwO[7]("tWtbzbXAbcYY",(0x9f),1)) .. (OwO[7]("WftbzVzDVAYe",(0x9f),1)) .. (OwO[7]("tWtbzW",(0x9f),1)))]or CheckPiranha()and
_G.Settings.SeaEvent[((OwO[7]("GcRRRfYqVWceAGsWeY",(0x91),6)) .. (OwO[7]("GGRGeYetcscsesGV",(0x91),6)))]or
(game:GetService(((OwO[7]("WqfeXXXbfqfRXYXXXz",(0xc2),5))))).Enemies:FindFirstChild(((OwO[7]("tVbebRWq",(0xe),6)) .. (OwO[7]("ttbRWtXR",(0xe),6)) .. (OwO[7]("ttWbXXVX",(0xe),6)) .. (OwO[7]("bXtAbWzV",(0xe),6))))and
_G.Settings.SeaEvent[((OwO[7]("eDYqGzGqDtAWeAeXeeqAsccscG",(0xeb),4)) .. (OwO[7]("GYsbcVGARDRfDsAzcWeqcqAfcR",(0xeb),4)))]or
(game:GetService(((OwO[7]("sYfWXGfAXYXfXqXGXs",(0xbe),5))))).Enemies:FindFirstChild(((OwO[7]("YzVcGWzDGsefeXGV",(0xb7),6))))and
_G.Settings.SeaEvent[((OwO[7]("csXRsGXRzczsGRsGDGAc",(0x20),3)) .. (OwO[7]("cGbRYRWetsfGbGVRtRec",(0x20),3)))]or
(game:GetService(((OwO[7]("zVbtbzzfbDzVVeVsYX",(0xa9),4))))).Enemies:FindFirstChild(((OwO[7]("WAfXXbfWXbXGWGfzXsXVtqtqts",(0xc0),5))))and
_G.Settings.SeaEvent[((OwO[7]("ReccczscGYsADAqW",(0x17),1)) .. (OwO[7]("cVDDRfssszqcqRDz",(0x17),1)) .. (OwO[7]("qcGActssAXqcDRDz",(0x17),1)))]or
(game:GetService(((OwO[7]("zzReRecXcscfszAbqq",(0xf0),1))))).Enemies:FindFirstChild(((OwO[7]("qqDcDYqsDqXtWVXXfV",(0x4b),4)) .. (OwO[7]("DfqXfYDAqeXfXAXDfW",(0x4b),4))))and
_G.Settings.SeaEvent[((OwO[7]("sRcAfbWWWAXf",(0x37),6)) .. (OwO[7]("qADAAzfcWRWf",(0x37),6)) .. (OwO[7]("secAXeWWfGtW",(0x37),6)) .. (OwO[7]("szcAXRfAfGtW",(0x37),6)) .. (OwO[7]("qGXXXVfzWXtW",(0x37),6)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((OwO[7]("ReccczscGYsADA",(0x17),1)) .. (OwO[7]("eRetDfDYAWqcDq",(0x17),1)) .. (OwO[7]("cDeqcWAXsb",(0x17),1)))]then
if stoppos then
stoppos:Stop();
end
else
stoppos=TweenPlayer(HjXN.VehicleSeat.CFrame*CFrame.new((0x3d-0x3d),(0xcf-0xce),(0x2ec-0x2ec)));
end
else
repeat
wait();
StopTweenBoat=TweenBoat(mRX);
until CheckShark()and _G.Settings.SeaEvent[((OwO[7]("WcWGWbWAfVVqYsYsVqszcccteqctsq",(0x88),1)))]or
(game:GetService(((OwO[7]("XsWWtWzGzzVRVsRARY",(0x98),1))))).Enemies:FindFirstChild(((OwO[7]("qRXRXfffWzWstttqbGbbtA",(0xf),6))))and
_G.Settings.SeaEvent[((OwO[7]("bXGfRtczDsGVsWsbqbeAWc",(0xf1),1)) .. (OwO[7]("VbGVRzczcqctscAYDcDY",(0xf1),1)))]or CheckPiranha()and
_G.Settings.SeaEvent[((OwO[7]("bcbGzYYYDYbfADXAtR",(0xd2),3)) .. (OwO[7]("YRAYqzqtRXfqzDWq",(0xd2),3)))]or
(game:GetService(((OwO[7]("GVYfeGtWRcRzcsDYqs",(0x77),3))))).Enemies:FindFirstChild(((OwO[7]("eAeVsAXVAzAfsWqA",(0xb6),2)) .. (OwO[7]("RqctcscRAGDYfcAc",(0xb6),2))))and
_G.Settings.SeaEvent[((OwO[7]("VVtYtsbYRcYe",(0xa3),4)) .. (OwO[7]("bVtebbRVYzzY",(0xa3),4)) .. (OwO[7]("tbbbRfYtbRzc",(0xa3),4)) .. (OwO[7]("tXGAVbzfbDzD",(0xa3),4)) .. (OwO[7]("bWte",(0xa3),4)))]or
(game:GetService(((OwO[7]("RReDAVAADRqsDffXXt",(0x24),1))))).Enemies:FindFirstChild(((OwO[7]("zttztXbXVcbtzVbG",(0x95),4))))and
_G.Settings.SeaEvent[((OwO[7]("RssYDWAD",(0x25),3)) .. (OwO[7]("bAGVsfsG",(0x25),3)) .. (OwO[7]("DsDbcYXA",(0x25),3)) .. (OwO[7]("VRsYGWWA",(0x25),3)) .. (OwO[7]("VAXVttDq",(0x25),3)))]or
(game:GetService(((OwO[7]("bAztzeYWYDYqGqRzGV",(0xc8),6))))).Enemies:FindFirstChild(((OwO[7]("eeGbRWcWcWsADDDsqcDWfRXqtc",(0xf8),1))))and
_G.Settings.SeaEvent[((OwO[7]("qRAesXseWDXsqYDcqzbYfAXG",(0x36),4)) .. (OwO[7]("AGsDsXDbWDffDVqbqcXVXGXA",(0x36),4)))]or
(game:GetService(((OwO[7]("sADzDDDVDeqRqRXtWW",(0x7f),2))))).Enemies:FindFirstChild(((OwO[7]("qWXeXXfefeXe",(0x3d),6)) .. (OwO[7]("AqqeXsXRWtXf",(0x3d),6)) .. (OwO[7]("qWqeXXXqfeWA",(0x3d),6))))and
_G.Settings.SeaEvent[((OwO[7]("XXWsDzDYDsWG",(0x8f),2)) .. (OwO[7]("ssqstbDDqXXG",(0x8f),2)) .. (OwO[7]("qqWsDqDYXfqY",(0x8f),2)) .. (OwO[7]("XbWsqXDsXfqY",(0x8f),2)) .. (OwO[7]("DfDRqtqbqRqY",(0x8f),2)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((OwO[7]("YtRzAWYeYAGWcs",(0xfa),2)) .. (OwO[7]("YWYeYsRVsXGeGA",(0xfa),2)) .. (OwO[7]("VqYzYsRVRR",(0xfa),2)))]or
(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("qcqsqDXVfefzfbbG",(0x68),2))))).Sit==(((1+1)==0x1))or
_G.Settings.SeaEvent[((OwO[7]("YtYAYtYctbztVfVeYA",(0x6e),5)))]==(((1+1)==0x1));
if StopTweenBoat then
StopTweenBoat:Stop();
end
(game:GetService(((OwO[7]("DfRReXfGDXcRqW",(0x68),3)) .. (OwO[7]("tfzccXXGAXARXt",(0x68),3)) .. (OwO[7]("sXXRcftRYf",(0x68),3))))):SendKeyEvent((((0x1+0x0)==0x1)),(0x260-0x240),(((1+1)==0x1)),game);
wait((0.1*1.0));
(game:GetService(((OwO[7]("WXfGVXcRYW",(0xe8),3)) .. (OwO[7]("YXcRstDRXf",(0xe8),3)) .. (OwO[7]("RfbRRtVGbX",(0xe8),3)) .. (OwO[7]("YGffzRXf",(0xe8),3))))):SendKeyEvent((((1+1)==0x1)),(0x13*0x1+0xd),(((1+1)==0x1)),game);
end
end
end
end
end
end
end);
end
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.SeaEvent[((OwO[7]("tWWRWVWGYRzAtbbYtR",(0x81),4)))]then
if CheckShark()and _G.Settings.SeaEvent[((OwO[7]("RWctAsAtcqsbDbXeXVYDXWWAzVzGYV",(0x1f),1)))]or
(game:GetService(((OwO[7]("VbzfztzqzAVbYGYcYD",(0xb7),4))))).Enemies:FindFirstChild(((OwO[7]("qAAXsXDsqtDcDzqcqfqqDf",(0x2a),5))))and
_G.Settings.SeaEvent[((OwO[7]("DbzRGeWzzRtDeX",(0x4b),3)) .. (OwO[7]("szfesDRVfAcqRt",(0x4b),3)) .. (OwO[7]("bbfeRDzzWRbDbW",(0x4b),3)))]or CheckPiranha()and
_G.Settings.SeaEvent[((OwO[7]("czcYcsqG",(0xbf),2)) .. (OwO[7]("cWAeDAfR",(0xbf),2)) .. (OwO[7]("ccscfWAA",(0xbf),2)) .. (OwO[7]("cAcssfAY",(0xbf),2)) .. (OwO[7]("sG",(0xbf),2)))]or
(game:GetService(((OwO[7]("cReVeGcbcfcRAssXst",(0xc),4))))).Enemies:FindFirstChild(((OwO[7]("GqszsAAeczAc",(0x29),1)) .. (OwO[7]("ccsRsGGWsGDs",(0x29),1)) .. (OwO[7]("ebsDAesX",(0x29),1))))and
_G.Settings.SeaEvent[((OwO[7]("DGqVDDsAcqfYWzWqXb",(0x34),6)) .. (OwO[7]("DXqVsXcVXYfcfeXXDt",(0x34),6)) .. (OwO[7]("qVqWqGXAXsqDsete",(0x34),6)))]or
(game:GetService(((OwO[7]("sADzDDDVDeqRqRXtWW",(0x7f),2))))).Enemies:FindFirstChild(((OwO[7]("ftXRWXqAWctqtDWb",(0x19),6))))and
_G.Settings.SeaEvent[((OwO[7]("qzsWDDDWeXtzXYWcWffq",(0x3e),1)) .. (OwO[7]("qtAqqzqDqbzttztfWzbq",(0x3e),1)))]or
(game:GetService(((OwO[7]("fYzWbGzAbYbfbqbGbs",(0xde),5))))).Enemies:FindFirstChild(((OwO[7]("DcqtqRXGftWzqDWebWtGzWzWbW",(0x5),6))))and
_G.Settings.SeaEvent[((OwO[7]("qtsesGAVGV",(0x25),5)) .. (OwO[7]("qbADsDAbGV",(0x25),5)) .. (OwO[7]("DWAVsDAGsW",(0x25),5)) .. (OwO[7]("sYGqDDscAq",(0x25),5)) .. (OwO[7]("szADAGAA",(0x25),5)))]or
(game:GetService(((OwO[7]("DesqsfqsqeXAXDXftX",(0x35),1))))).Enemies:FindFirstChild(((OwO[7]("XGqbqXXVqGXAWqXRfq",(0x54),4)) .. (OwO[7]("DeqRWXqzXtXefzfYfc",(0x54),4))))and
_G.Settings.SeaEvent[((OwO[7]("YfzGzDbGXbVY",(0x66),5)) .. (OwO[7]("zfzqbYXYYbbG",(0x66),5)) .. (OwO[7]("bWbAzDbWXbVV",(0x66),5)) .. (OwO[7]("bWbAbbbtXbVt",(0x66),5)) .. (OwO[7]("bWbbbsbVbXbb",(0x66),5)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((OwO[7]("fGtfRDfzVsWVeA",(0x47),3)) .. (OwO[7]("WGbtAesVWGeYRq",(0x47),3)) .. (OwO[7]("ecebfsVYDD",(0x47),3)))]then
if game.Players.LocalPlayer.Character.Humanoid.Sit==((not(0x1==0x0)))then
(game:GetService(((OwO[7]("tttcbWbWtG",(0x15),6)) .. (OwO[7]("WDtzfRbzbt",(0x15),6)) .. (OwO[7]("WAWGfsbszY",(0x15),6)) .. (OwO[7]("tRtzbXbt",(0x15),6))))):SendKeyEvent((((2-1)==0x1)),(0x280-0x260),((0x0==0x1)),game);
wait((0.1+0x1-0x1));
(game:GetService(((OwO[7]("qYqqXGfGtW",(0x70),2)) .. (OwO[7]("qAXztffzWY",(0x70),2)) .. (OwO[7]("qDfWWsXsft",(0x70),2)) .. (OwO[7]("XffzfeWY",(0x70),2))))):SendKeyEvent(((not(0x0==0x0))),(0x3e0-0x3c0),((2<1)),game);
end
end
end
end
end);
end);
if OwO[6](OwO[10][1])~=2307926948 then error(0xfbbd) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaEvent[((OwO[7]("bDsRVtYqWtWftcVzXA",(0xc6),3)))]then
pcall(function()
if _G.Settings.SeaEvent[((OwO[7]("RfGYRDYeVfcVcAcscG",(0x92),6)))]and
(game:GetService(((OwO[7]("AestsAsbsGDYDYqffX",(0x91),2))))).Enemies:FindFirstChild(((OwO[7]("AfcsADqG",(0xba),2)) .. (OwO[7]("AbcDqbfD",(0xba),2)) .. (OwO[7]("AbDtfYAY",(0xba),2)) .. (OwO[7]("cYAcszsf",(0xba),2))))and
_G.Settings.SeaEvent[((OwO[7]("cRAeqbWfscssqzfYbbqAqDXbtq",(0x78),2)) .. (OwO[7]("ceADsGsbDtXWtVDVqqqRWqzRfG",(0x78),2)))]then
for _GGaG9,um3a in pairs((game:GetService(((OwO[7]("eActcesWsDsqDqqzDV",(0x68),6))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("fqqRbtsAzVzfbeXzXA",(0x86),3))))).Enemies:FindFirstChild(((OwO[7]("XfecqzqbeszYXteD",(0x35),3)) .. (OwO[7]("YXseDYWXYscbRYcs",(0x35),3))))then
if um3a.Name==((OwO[7]("YsAcVcRe",(0x1),3)) .. (OwO[7]("esscARqA",(0x1),3)) .. (OwO[7]("esWGqqGR",(0x1),3)) .. (OwO[7]("sAeescWG",(0x1),3)))then
if um3a:FindFirstChild(((OwO[7]("eAeWeYsAsDAAqqDs",(0xe),1))))and um3a:FindFirstChild(((OwO[7]("ReceefeG",(0x95),5)) .. (OwO[7]("cAeXezes",(0x95),5)) .. (OwO[7]("GXeXetcs",(0x95),5)) .. (OwO[7]("GWeDcDcs",(0x95),5))))and
um3a.Humanoid.Health>(0x106-0x106)then
repeat
(game:GetService(((OwO[7]("bqVzVsezGAeDcRecsVAs",(0xd5),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("GtGsRYRfRDRRVccGAWsesWssDsDqDV",(0x64),6)))]);
TweenPlayer(um3a.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((not(0x0==0x0)));
until not _G.Settings.SeaEvent[((OwO[7]("zsVDRGAzYqGfRRccDGeXeWeGDt",(0xd4),2)) .. (OwO[7]("zDYWYAYGGYeVseGeetRsstqscA",(0xd4),2)))]or(not um3a.Parent)or
um3a.Humanoid.Health<=(0x1ac-0x1ac);
end
end
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("YGDRbRzctstRWRVRXe",(0xc0),3)))]and
(game:GetService(((OwO[7]("GAefctsqsbDeDADtfV",(0x17),1))))).Enemies:FindFirstChild(((OwO[7]("RXeXAqAYDXqeDRXq",(0x1c),1))))and
_G.Settings.SeaEvent[((OwO[7]("XGbRzcbstzbDReRAGAqb",(0xa9),1)) .. (OwO[7]("XDzbbXzfVfWGeGGVGGeb",(0xa9),1)))]then
for _Bn6,_OpINI in pairs((game:GetService(((OwO[7]("DssGAVsessscARAVAY",(0x21),5))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("DGqfqeqWqVXzXzXqWD",(0x73),2))))).Enemies:FindFirstChild(((OwO[7]("sGzsXfGYARAAtftY",(0xac),3))))then
repeat
(game:GetService(((OwO[7]("YqzzYszzRARDeRcceVss",(0xc5),1))))).Heartbeat:wait();
local BoatCFrame=_OpINI.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x12*0x2+0xe)then
_G.SeaSkill=((not(0x1==0x0)));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
TweenPlayer(BoatCFrame);
AutoHaki();
Skillaimbot=((not(0x1==0x0)));
AimSkill=_OpINI.Engine.CFrame*CFrame.new((0xd9-0xd9),(-(0x14a-0x13b)),(0x0-0x0));
AimBotSkillPosition=AimSkill.Position;
until not _OpINI.Parent or _OpINI.Health<(0x95-0x95)or
(not(game:GetService(((OwO[7]("tqWAWDtetYtqztzVzR",(0x92),4))))).Enemies:FindFirstChild(((OwO[7]("YAbbztYcbbRVGsec",(0xb8),1)))))or
(not _OpINI:FindFirstChild(((OwO[7]("eDGeRVRRRReY",(0xef),4)))))or(not _G.Settings.SeaEvent[((OwO[7]("qqzYVzVqbb",(0xf4),6)) .. (OwO[7]("qqzzVtzcbR",(0xf4),6)) .. (OwO[7]("ztzcVXVWbe",(0xf4),6)) .. (OwO[7]("bqzfzRbsWt",(0xf4),6)))]);
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=((not(0x0==0x0)));
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("cRGVGsGsqDRRcYcbeV",(0x9),5)))]and
(game:GetService(((OwO[7]("ftfAWzfsWftXtXtezR",(0x48),2))))).Enemies:FindFirstChild(((OwO[7]("RYcftsbYXtAq",(0x35),3)) .. (OwO[7]("DzcXAsYVcWcD",(0x35),3)) .. (OwO[7]("RYcXtsfVXtDs",(0x35),3))))and
_G.Settings.SeaEvent[((OwO[7]("RzbqzfVRGccGYXYWYGct",(0x4),2)) .. (OwO[7]("zbbeYAeeVAVbYDYbGbeb",(0x4),2)) .. (OwO[7]("zXzGVWVtVGVVRsAVGRGV",(0x4),2)))]then
for Yk7,aNG in pairs((game:GetService(((OwO[7]("YzYeYeRXRsRfczebsq",(0xd0),1))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("cRGDeVeAARssAfqXDt",(0x4),1))))).Enemies:FindFirstChild(((OwO[7]("tVXefWtAWD",(0x4b),5)) .. (OwO[7]("XtWbfWtAtb",(0x4b),5)) .. (OwO[7]("XWWffWtbts",(0x4b),5)) .. (OwO[7]("XYXYXz",(0x4b),5))))then
repeat
(game:GetService(((OwO[7]("AVAssAqWqYqtDeXDfDXb",(0x45),6))))).Heartbeat:wait();
local BoatCFrame=aNG.Engine.CFrame;
AutoHaki();
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((50+0x132)-0x132)then
_G.SeaSkill=(((2-1)==0x1));
else
_G.SeaSkill=((0x0==0x1));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((0x0==0x0));
AimSkill=aNG.Engine.CFrame*CFrame.new(((0+0x2c1)-0x2c1),(-(0x2*0x2+0xb)),(0x1fb-0x1fb));
AimBotSkillPosition=AimSkill.Position;
until not aNG.Parent or aNG.Health.Value<(0x2ed-0x2ed)or
(not(game:GetService(((OwO[7]("RAsfAtAqDbqefAftXV",(0x27),1))))).Enemies:FindFirstChild(((OwO[7]("GAcXebcWebeG",(0x90),5)) .. (OwO[7]("RceccYcscbGq",(0x90),5)) .. (OwO[7]("eDcXcfcWcbeG",(0x90),5)))))or
(not aNG:FindFirstChild(((OwO[7]("DsARszsGsGDV",(0x2e),4)))))or
(not _G.Settings.SeaEvent[((OwO[7]("WDbVVGRzbsbqzzRX",(0x27),2)) .. (OwO[7]("tcttbsbtztYteeVb",(0x27),2)) .. (OwO[7]("zDGYbebYzczfGtcf",(0x27),2)) .. (OwO[7]("bRzfzczAVfzq",(0x27),2)))]);
Skillaimbot=((2<1));
_G.SeaSkill=((2<1));
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("XbqcqGqebcWDXVfRXc",(0x53),4)))]and
(game:GetService(((OwO[7]("bctGtebVbtbczqVWVz",(0x9e),4))))).Enemies:FindFirstChild(((OwO[7]("WWWetXtqbezAtzVfYRVqGRGRYR",(0xce),6))))and
_G.Settings.SeaEvent[((OwO[7]("YfeAVRqcAGeYfYtYXfqDWAWR",(0xc2),3)) .. (OwO[7]("cfDqYszcYRRVzYtYefqDVsfe",(0xc2),3)))]then
for _Iiy,_WqDf in pairs((game:GetService(((OwO[7]("AfGRqfXGXXDReXzReW",(0x28),3))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("qcDGDeqVqtqcXqfWfz",(0x4e),4))))).Enemies:FindFirstChild(((OwO[7]("sefbXWXWWWWAYDzsbcYWVRRqGc",(0x68),1))))then
repeat
(game:GetService(((OwO[7]("XqqfqsfsfXXGXRfcWVWR",(0x5d),4))))).Heartbeat:wait();
local BoatCFrame=_WqDf.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x9*0x2+0x20)then
_G.SeaSkill=((1<2));
else
_G.SeaSkill=((not(0x0==0x0)));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((0x0==0x0));
AutoHaki();
AimSkill=_WqDf.Engine.CFrame*CFrame.new((0x92-0x92),(-(0x6*0x2+0x3)),(0xcf-0xcf));
AimBotSkillPosition=AimSkill.Position;
until not _WqDf.Parent or _WqDf.Health.Value<(0x0-0x0)or
(not(game:GetService(((OwO[7]("fffGfqtYbtbbzbzebc",(0x3),6))))).Enemies:FindFirstChild(((OwO[7]("AAcGcbAecAsXqGAsscDWDsDqqt",(0x18),4)))))or
(not _WqDf:FindFirstChild(((OwO[7]("DbDWDDqYqYWY",(0x8c),2)))))or
(not _G.Settings.SeaEvent[((OwO[7]("eqGXGVRXDbAt",(0xec),4)) .. (OwO[7]("GqGtGssqcbeX",(0xec),4)) .. (OwO[7]("YDRbGVReDbAY",(0xec),4)) .. (OwO[7]("YDGARtRDeXeb",(0xec),4)))]);
Skillaimbot=(((1+1)==0x1));
_G.SeaSkill=(((0x1-0x1)==0x2));
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("fqfVftfzVVbRWftbWV",(0x6e),4)))]and CheckSeaBeast()and
_G.Settings.SeaEvent[((OwO[7]("YWVXbtRceRctGG",(0xb0),6)) .. (OwO[7]("YtYcGGYqzzeccR",(0xb0),6)) .. (OwO[7]("RVeXeGRqeA",(0xb0),6)))]then
if(game:GetService(((OwO[7]("tbtsbVtDbWzfzfzcYe",(0x27),2))))):FindFirstChild(((OwO[7]("sqfeftWYtsWebsbzzY",(0x66),1))))then
for Boyy,C2XCF in pairs((game:GetService(((OwO[7]("YRbRsRfGzGXRWGeRse",(0x50),3))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((OwO[7]("fDWztbbebqbcbWVVYVzA",(0xed),6))))).Heartbeat:wait();
CFrameSeaBeast=C2XCF.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),((400+0x1ec)-0x1ec),(0x8a-0x8a));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0xbb*0x2+0x1a)then
_G.SeaSkill=((1<2));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
AutoHaki();
Skillaimbot=(((0x1+0x0)==0x1));
AimBotSkillPosition=C2XCF.HumanoidRootPart.CFrame.Position;
if DodgeSeabeasts()then
TweenPlayer(C2XCF.HumanoidRootPart.CFrame*
CFrame.new(math.random((-((200+0x87)-0x87)),(0x175-0x49)),(0x23*0xb+0xf),
math.random((-(0x28*0x5+0x0)),(0x188-0x5c))));
else
TweenPlayer(C2XCF.HumanoidRootPart.CFrame*CFrame.new(((0+0x32f)-0x32f),(0x3d8-0x248),(0x164-0x164)));
end
until not _G.Settings.SeaEvent[((OwO[7]("qAzbVWVAbf",(0xf7),6)) .. (OwO[7]("qAzWVXzGbV",(0xf7),6)) .. (OwO[7]("bfbYbqzAzt",(0xf7),6)) .. (OwO[7]("zGVWVeVf",(0xf7),6)))]or CheckSeaBeast()==(((1+1)==0x1))or
(not C2XCF:FindFirstChild(((OwO[7]("ttbfzXzGzbVRYezV",(0xe9),6)))))or(not C2XCF:FindFirstChild(((OwO[7]("zRDsWfszRRtsfXWY",(0x5c),3)) .. (OwO[7]("zGzAAftVAGfscfGV",(0x5c),3)))))or
C2XCF.Humanoid.Health<=(0x373-0x373)or(not C2XCF.Parent);
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=(((0x1-0x1)==0x2));
else
Skillaimbot=((0x0==0x1));
_G.SeaSkill=((0x0==0x1));
end
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("AbcccGceXcDDAVsRAc",(0x13),4)))]and
(game:GetService(((OwO[7]("DDcfbXWWAtYzczRYbz",(0xcf),3))))).Enemies:FindFirstChild(((OwO[7]("GWYVVDYtYcYsGfRfRsRfRs",(0xd2),4))))and
_G.Settings.SeaEvent[((OwO[7]("DbczccAzfRqGDWsVDXtWXt",(0x21),4)) .. (OwO[7]("AXcGcsAzAYAcscDYscDY",(0x21),4)))]then
for hr7d,_iXLY9 in pairs((game:GetService(((OwO[7]("sbVfteXVDffseYetzq",(0xd5),3))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("YYVbVVYWVqYYGcGDRf",(0xca),4))))).Enemies:FindFirstChild(((OwO[7]("tebebWzWVVVDYbGXGRGzYs",(0xce),6))))then
if _iXLY9.Name==((OwO[7]("AGsGsXDXqbqAXWXDfYftXc",(0x40),6)))then
if _iXLY9:FindFirstChild(((OwO[7]("zzVtYWYeYVGcRAYG",(0xc7),6))))and _iXLY9:FindFirstChild(((OwO[7]("efYRGVRYGqRt",(0xe5),4)) .. (OwO[7]("GXGeefGRGDGD",(0xe5),4)) .. (OwO[7]("RRGsGfGb",(0xe5),4))))and
_iXLY9.Humanoid.Health>((0+0x2f7)-0x2f7)then
repeat
(game:GetService(((OwO[7]("VzVDVqVRYbGGefGsGscY",(0xef),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("zYbebGzbzcbqVtVRcWGXYYGXYVYAGW",(0xa6),4)))]);
Attack();
_G.SeaSkill=(((1+1)==0x1));
TweenPlayer(_iXLY9.HumanoidRootPart.CFrame*CFrame.new((0x345-0x345),((50+0x2c)-0x2c),(0x229-0x229)));
until not _G.Settings.SeaEvent[((OwO[7]("eseeeVeeRG",(0x6),1)) .. (OwO[7]("eecDeXeGRG",(0x6),1)) .. (OwO[7]("cGceeXcYsY",(0x6),1)) .. (OwO[7]("RDeAceebAe",(0x6),1)) .. (OwO[7]("GY",(0x6),1)))]or(not _iXLY9.Parent)or
_iXLY9.Humanoid.Health<=(0x22-0x22);
end
end
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("fVfRtceqbcAfztRzYb",(0xbe),3)))]and CheckPiranha()and
_G.Settings.SeaEvent[((OwO[7]("zztsXVtA",(0xd7),3)) .. (OwO[7]("GbVAtzWe",(0xd7),3)) .. (OwO[7]("tzYqztqD",(0xd7),3)) .. (OwO[7]("WzRAbYXq",(0xd7),3)) .. (OwO[7]("tD",(0xd7),3)))]then
for _bck,uJ80 in pairs((game:GetService(((OwO[7]("scsRbYcbWWAfqDAsDG",(0x62),3))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("ReeteAebeGcYcYAfDX",(0xc1),2))))).Enemies:FindFirstChild(((OwO[7]("qsDRDzqcqtqDXe",(0x49),4))))then
if uJ80.Name==((OwO[7]("seAYzXtsGYGtGq",(0x75),3)))then
if uJ80:FindFirstChild(((OwO[7]("AAqbftfefVfefcXc",(0xbc),5))))and uJ80:FindFirstChild(((OwO[7]("bezWbDVtYbzX",(0xef),6)) .. (OwO[7]("bqztzAbGVtYf",(0xef),6)) .. (OwO[7]("VfVGVXzG",(0xef),6))))and
uJ80.Humanoid.Health>(0x46-0x46)then
repeat
(game:GetService(((OwO[7]("tfqzGRfAqXVzceXsfXGV",(0x5c),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("etGGGVGWGYRzcccqqGGWcYeDcAeVeG",(0x6),5)))]);
TweenPlayer(uJ80.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=(((0x1-0x1)==0x2));
until not _G.Settings.SeaEvent[((OwO[7]("VcbGtYcYGYAfeDAAzR",(0xb2),3)) .. (OwO[7]("YReYtzRtfXYqRDbq",(0xb2),3)))]or(not uJ80.Parent)or
uJ80.Humanoid.Health<=(0x10b-0x10b);
end
end
end
end
elseif _G.Settings.SeaEvent[((OwO[7]("sVfRXWtWYfXVzGbcVR",(0x6d),1)))]and CheckShark()and _G.Settings.SeaEvent[((OwO[7]("feDcqfqcbqWDfGXAfVVGteWetVWetV",(0x57),4)))]then
for _QEAY,lnYl0 in pairs((game:GetService(((OwO[7]("zWsfsAeeeYAzYfAqVR",(0xe3),3))))).Enemies:GetChildren())do
if(game:GetService(((OwO[7]("zDbcbszRzVzDYWYzYG",(0xb1),4))))).Enemies:FindFirstChild(((OwO[7]("AYqRDqqRDt",(0x34),5))))then
if lnYl0.Name==((OwO[7]("XDtGWWbbbW",(0x95),1)))then
if lnYl0:FindFirstChild(((OwO[7]("sVDbqtqcqYXAfsqR",(0x46),6))))and lnYl0:FindFirstChild(((OwO[7]("cqAssADbDXqzXVDW",(0x5d),6)) .. (OwO[7]("AqsVADAVqtqYXXDA",(0x5d),6))))and
lnYl0.Humanoid.Health>((0+0xfc)-0xfc)then
repeat
(game:GetService(((OwO[7]("WAXDfVWVfYfsfeXXXzXV",(0x3f),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((OwO[7]("cceDeAcGcqctAYAsfVDbscDbseDXDV",(0xa),4)))]);
TweenPlayer(lnYl0.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=(((0x1-0x1)==0x2));
until not _G.Settings.SeaEvent[((OwO[7]("VsVeVVVesGescqeteRRYqRqzqfqffs",(0xc6),1)))]or(not lnYl0.Parent)or
lnYl0.Humanoid.Health<=(0x0-0x0);
end
end
end
end
else
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[((OwO[7]("DcsXsDAeAqssAtAYGXAeqqqVDbqDDX",(0xa2),5)))]);
end
end);
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0xc3a6) end
function DodgeSeabeasts()
if OwO[6](OwO[10][3])~=1397065489 then error(0xfbd4) end
local LKV3=(game:GetService(((OwO[7]("fWqqXfXsXefWWVWRWA",(0x65),4))))).SeaBeasts;
for _Rkq,_mp7Dz in pairs(LKV3:GetChildren())do
if _mp7Dz:FindFirstChild(((OwO[7]("YezXYzVeRXRDGsct",(0xc0),1))))and _mp7Dz:FindFirstChild(((OwO[7]("sYDbDqqfWz",(0x92),2))))then
local R4hnn=_mp7Dz.Humanoid;
local c8soQ=R4hnn:FindFirstChildOfClass(((OwO[7]("WzWqtfbcbVzfztGY",(0x30),2))))or R4hnn;
if(((1472*1124+5)%48)==0x5)then end
for _W5S,oxDc in pairs(_mp7Dz.Anims:GetChildren())do
if oxDc:IsA(((OwO[7]("GXseADqYDAqbfeXRtY",(0x31),1))))then
if oxDc.AnimationId==((OwO[7]("qXfsXbfGXzXXfzfR",(0x3d),5)) .. (OwO[7]("DcfcbVzVzRbcbYzs",(0x3d),5)) .. (OwO[7]("cebsbDbGbfbebW",(0x3d),5)))or oxDc.AnimationId==((OwO[7]("DRDXXXqtXA",(0x5d),6)) .. (OwO[7]("seDGqAqVXs",(0x5d),6)) .. (OwO[7]("escYcYAXsb",(0x5d),6)) .. (OwO[7]("eGcfceARAe",(0x5d),6)) .. (OwO[7]("cDAVAq",(0x5d),6)))or
oxDc.AnimationId==((OwO[7]("qbqcfbXbWffG",(0x6e),2)) .. (OwO[7]("tGtbffftXqWz",(0x6e),2)) .. (OwO[7]("tztVbzbzbczc",(0x6e),2)) .. (OwO[7]("tzbbbVzXzG",(0x6e),2)))or oxDc.AnimationId==((OwO[7]("bszVbsVsVXYR",(0xf0),6)) .. (OwO[7]("XRfszXzDYWVA",(0xf0),6)) .. (OwO[7]("XAfcfAWAtVtV",(0xf0),6)) .. (OwO[7]("fcWWWctttR",(0xf0),6)))then
for _kLjNj,MWBK in pairs(c8soQ:GetPlayingAnimationTracks())do
if MWBK.Animation.AnimationId==oxDc.AnimationId then
if MWBK.IsPlaying then
return(((0x1+0x0)==0x1));
else
if OwO[6](OwO[10][4])~=1392458129 then error(0x8805) end
return((2<1));
end
end
end
end
end
end
end
end
end
SeaEventEnemiesSection=_UWQCJ.SeaEventTab:Section({
Title=((OwO[7]("fqWVXtVWVXfV",(0xfc),2))),
TextXAlignment=((OwO[7]("YWzDVWzR",(0xba),4)))
});
AutoFarmSharkToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("bzVccsGGYtsYezGcqz",(0xea),6)) .. (OwO[7]("GfYqAXGGRcsccVcfqt",(0xea),6))),
Value=_G.Settings.SeaEvent[((OwO[7]("WcWGWbWAfVVqYsYsVqszcccteqctsq",(0x88),1)))],
Callback=function(_m1CVK)
_G.Settings.SeaEvent[((OwO[7]("fYWVWbWWVeXfWzttztfcVczsztzsbY",(0xd3),5)))]=_m1CVK;
StopTween(_G.Settings.SeaEvent[((OwO[7]("WssXbzWRtDVzfztGVscttfYReAfXcY",(0x5c),3)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPiranhaToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("zXcVRGVWAWeRYX",(0x34),4)) .. (OwO[7]("RccszAReRfVGct",(0x34),4)) .. (OwO[7]("RRzRGGGsVteXRe",(0x34),4)) .. (OwO[7]("XRzVeDRWVteXRe",(0x34),4))),
Value=_G.Settings.SeaEvent[((OwO[7]("RzcWADAWGXsz",(0x1e),1)) .. (OwO[7]("czczsYGsqXqe",(0x1e),1)) .. (OwO[7]("eVeVsbAzAf",(0x1e),1)))],
Callback=function(bebs)
_G.Settings.SeaEvent[((OwO[7]("YRbezXze",(0xb6),4)) .. (OwO[7]("ReYRVtzY",(0xb6),4)) .. (OwO[7]("bsRqYbVX",(0xb6),4)) .. (OwO[7]("bGzDzVVf",(0xb6),4)) .. (OwO[7]("zR",(0xb6),4)))]=bebs;
StopTween(_G.Settings.SeaEvent[((OwO[7]("tXffWtWzfsYVbWVbVb",(0x81),1)) .. (OwO[7]("zftbtDtGzAzDbcYY",(0x81),1)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmFishCrewMemberToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("tDVbcVGfVAsXRDGbDD",(0xf1),6)) .. (OwO[7]("YRYGcYRzRtsbeqeeDA",(0xf1),6)) .. (OwO[7]("YRYGcYRWVestGeGzDA",(0xf1),6))),
Value=_G.Settings.SeaEvent[((OwO[7]("VXtftYbfRzYbzDzWzAeDGsVqVe",(0x9d),4)) .. (OwO[7]("tRGVVGtDzXbtRqYYVbVfYfYtVc",(0x9d),4)))],
Callback=function(AAeE)
_G.Settings.SeaEvent[((OwO[7]("cGqfYDRzXsVVXA",(0xe7),3)) .. (OwO[7]("WGeWDeXYbGDYtq",(0xe7),3)) .. (OwO[7]("YeRYXctzVsXzfe",(0xe7),3)) .. (OwO[7]("zctzVADYbD",(0xe7),3)))]=AAeE;
StopTween(_G.Settings.SeaEvent[((OwO[7]("GtAeAGsVRVqzsf",(0x9d),5)) .. (OwO[7]("cXsWRAqqsqAXsG",(0x9d),5)) .. (OwO[7]("DWqAADsAAfRtqs",(0x9d),5)) .. (OwO[7]("eYsWsDsAAb",(0x9d),5)))]);
(getgenv()).SaveSetting();
end
});
if(((1852*3957+4)%81)==0x4e)then end
SeaEventBoatSection=_UWQCJ.SeaEventTab:Section({
Title=((OwO[7]("XbtADt",(0x2d),2))),
TextXAlignment=((OwO[7]("GAsGsAAt",(0x9e),5)))
});
AutoFarmGhostShipToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("DXeDfcXzAtXGWssRfcbzDc",(0x25),2)) .. (OwO[7]("scftceqbWqsXXfXADYfG",(0x25),2))),
Value=_G.Settings.SeaEvent[((OwO[7]("AzWfADsG",(0x33),3)) .. (OwO[7]("fbYXqsAD",(0x33),3)) .. (OwO[7]("czfWRcfe",(0x33),3)) .. (OwO[7]("tfWfeDte",(0x33),3)) .. (OwO[7]("tbqXfqqR",(0x33),3)))],
Callback=function(TKO)
_G.Settings.SeaEvent[((OwO[7]("etAzqWeeeAcWDs",(0xca),2)) .. (OwO[7]("RfRAeesWXXcecA",(0xca),2)) .. (OwO[7]("RceRcfAsXYce",(0xca),2)))]=TKO;
StopTween(_G.Settings.SeaEvent[((OwO[7]("WsWeWVWefGVsYqVtVRsY",(0x86),1)) .. (OwO[7]("WctYtstVbAXcbsYRVsGY",(0x86),1)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPirateBrigadeToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("eAcXGXqGRe",(0xae),1)) .. (OwO[7]("DAsfcYRsqV",(0xae),1)) .. (OwO[7]("DRGAAAeGeY",(0xae),1)) .. (OwO[7]("eteAcsqzRG",(0xae),1)) .. (OwO[7]("qssDcWGW",(0xae),1))),
Value=_G.Settings.SeaEvent[((OwO[7]("ccRGRbcADVqqAsDsqqezWGXW",(0xf8),1)) .. (OwO[7]("GGGARbcVDVqcsDqVqzDbfAXD",(0xf8),1)))],
Callback=function(wzjpp)
_G.Settings.SeaEvent[((OwO[7]("DGDRqcDszzWDtetA",(0x49),1)) .. (OwO[7]("AbcAsqDcXYXRWqWc",(0x49),1)) .. (OwO[7]("GRsDqsDcfWXRtqWc",(0x49),1)))]=wzjpp;
StopTween(_G.Settings.SeaEvent[((OwO[7]("beWsGzRtRsYW",(0xc6),6)) .. (OwO[7]("VszstVGAReRW",(0xc6),6)) .. (OwO[7]("bVWsYcRtGRet",(0xc6),6)) .. (OwO[7]("VRYfYYGVRfet",(0xc6),6)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x9b93) end
AutoFarmPirateGrandBrigadeToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("YtXVWsWsettfYRbqfz",(0x64),3)) .. (OwO[7]("ttYVtsssbftfVGDsqz",(0x64),3)) .. (OwO[7]("DXzYAssDcWffeGVAqz",(0x64),3))),
Value=_G.Settings.SeaEvent[((OwO[7]("YRGtXGfqGYcqVftVfAtf",(0xda),3)) .. (OwO[7]("VsYWzcXcczqeGfzVssWX",(0xda),3)) .. (OwO[7]("WsfttRYqYzRectYtXsAt",(0xda),3)))],
Callback=function(MEgC7)
_G.Settings.SeaEvent[((OwO[7]("GbsfDAzRsVszXsqGqzGtDRfRcbeXDq",(0x4),3)) .. (OwO[7]("RzGfsscRbzqXqqssezXfqsAGGYqzes",(0x4),3)))]=MEgC7;
StopTween(_G.Settings.SeaEvent[((OwO[7]("AtXXfAtbVDXY",(0x70),1)) .. (OwO[7]("DtXYXzYcfDWG",(0x70),1)) .. (OwO[7]("qXfbfAtDVDXV",(0x70),1)) .. (OwO[7]("qXfbXVtqVDXt",(0x70),1)) .. (OwO[7]("qXfAXqteWeWb",(0x70),1)))]);
(getgenv()).SaveSetting();
end
});
SeaEventBossSection=_UWQCJ.SeaEventTab:Section({
Title=((OwO[7]("YsGVGcVY",(0xd2),6))),
TextXAlignment=((OwO[7]("fXtAtXWY",(0xd0),5)))
});
AutoFarmTerrorsharkToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("WqtsXYbzfR",(0x2b),1)) .. (OwO[7]("VqzAtXWXYz",(0x2b),1)) .. (OwO[7]("VeXfbcWfXt",(0x2b),1)) .. (OwO[7]("WftetcbRWf",(0x2b),1)) .. (OwO[7]("VqztfAfA",(0x2b),1))),
Value=_G.Settings.SeaEvent[((OwO[7]("zYVVVbVWWe",(0xf3),5)) .. (OwO[7]("zXYWVWVXWe",(0xf3),5)) .. (OwO[7]("bWYVVWYqVz",(0xf3),5)) .. (OwO[7]("VbVXYGVAYG",(0xf3),5)) .. (OwO[7]("Ys",(0xf3),5)))],
Callback=function(_jL6V4)
_G.Settings.SeaEvent[((OwO[7]("GRzeVXVecDRsGY",(0xc6),4)) .. (OwO[7]("zGVWcbGzYRYfYV",(0xc6),4)) .. (OwO[7]("zczsVfYfYsYfYs",(0xc6),4)))]=_jL6V4;
StopTween(_G.Settings.SeaEvent[((OwO[7]("bzGWRDcWqXGzsY",(0xee),1)) .. (OwO[7]("YVReAeGRczcfAb",(0xee),1)) .. (OwO[7]("VcGzRRczcfcfss",(0xee),1)))]);
(getgenv()).SaveSetting();
end
});
if(((795*1350+6)%67)>=0x43)then end
AutoFarmSeabeastsToggle=_UWQCJ.SeaEventTab:Toggle({
Title=((OwO[7]("GAtDWbWYcGWsYAbffW",(0x63),3)) .. (OwO[7]("zqcqfbsVbcfsVsDtqW",(0x63),3))),
Value=_G.Settings.SeaEvent[((OwO[7]("VRYYGfzV",(0xe2),6)) .. (OwO[7]("VAVbzWtz",(0xe2),6)) .. (OwO[7]("zqzVWAGW",(0xe2),6)) .. (OwO[7]("zcVGVDYV",(0xe2),6)) .. (OwO[7]("YVGXGG",(0xe2),6)))],
Callback=function(_ejH)
_G.Settings.SeaEvent[((OwO[7]("ARqXqVfXzA",(0xba),5)) .. (OwO[7]("ADDbqXfWzA",(0xba),5)) .. (OwO[7]("scDXDtfsfR",(0xba),5)) .. (OwO[7]("DRqVqVXA",(0xba),5)))]=_ejH;
StopTween(_G.Settings.SeaEvent[((OwO[7]("YRGYRfVV",(0xd2),6)) .. (OwO[7]("YAYbVWbz",(0xd2),6)) .. (OwO[7]("VqVVtARW",(0xd2),6)) .. (OwO[7]("VcYGYDGV",(0xd2),6)) .. (OwO[7]("GVRXRG",(0xd2),6)))]);
(getgenv()).SaveSetting();
end
});
SeaStackSection=_UWQCJ.SeaStackTab:Section({
Title=((OwO[7]("GRGbAfGXeXsAGeAfqVsWsRft",(0xca),6))),
TextXAlignment=((OwO[7]("bDVtVcGc",(0x21),2)))
});
if(((511*2474+3)%35)==0x22)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("qbAzDsqtDWfsbcfYWWWGzVbbYR",(0x39),1))))then
MirageStatusSeaStackParagraph:SetDesc(((OwO[7]("GXYDqfXWzGRtszcRWWsc",(0xa),3)) .. (OwO[7]("eAWYsYteGbeRzGAXec",(0xa),3))));
else
MirageStatusSeaStackParagraph:SetDesc(((OwO[7]("RcDzqcVAeAssDXcc",(0x79),4)) .. (OwO[7]("AXsfeWseqVcXqqqV",(0x79),4)) .. (OwO[7]("RVDDDGeVXRXV",(0x79),4))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("VqYDYDGDGzGsctDRqzsAADqbDVfq",(0xce),1))))then
KitsuneStatusSeaStackParagraph:SetDesc(((OwO[7]("ADGtRYWz",(0xc6),1)) .. (OwO[7]("AcRbGWDW",(0xc6),1)) .. (OwO[7]("eYeYqYcY",(0xc6),1)) .. (OwO[7]("cYqGGVRe",(0xc6),1)) .. (OwO[7]("AeRYGW",(0xc6),1))));
else
KitsuneStatusSeaStackParagraph:SetDesc(((OwO[7]("AXqbWGsttftsDGcVzfbYXR",(0xd),2)) .. (OwO[7]("fzWbAsfcWsDfWzteqYbRtR",(0xd),2))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("AYXVXGWXWGWDftVW",(0x71),1)) .. (OwO[7]("DGfRXWtbtDWRzAbG",(0x71),1))))then
FrozenStatusSeaStackParagraph:SetDesc(((OwO[7]("cqXeWVRXsXtb",(0x9d),4)) .. (OwO[7]("qfAfqRfzADWV",(0x9d),4)) .. (OwO[7]("XWAXWtWX",(0x9d),4))));
else
FrozenStatusSeaStackParagraph:SetDesc(((OwO[7]("cbqDfbGzAz",(0x92),4)) .. (OwO[7]("fXDcccqtXq",(0x92),4)) .. (OwO[7]("cXqqqVcDfV",(0x92),4)) .. (OwO[7]("qYczfGfz",(0x92),4))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("XsYDDWVY",(0x9d),3)) .. (OwO[7]("YsVqqWqb",(0x9d),3)) .. (OwO[7]("GRfDztbz",(0x9d),3)) .. (OwO[7]("RsDDqWqV",(0x9d),3)) .. (OwO[7]("GtGb",(0x9d),3))))then
PrehistoricStatusSeaStackParagraph:SetDesc(((OwO[7]("sWbXVXeq",(0x2a),6)) .. (OwO[7]("RYVVbzcb",(0x2a),6)) .. (OwO[7]("bVeWYzYD",(0x2a),6)) .. (OwO[7]("bWbteeVA",(0x2a),6))));
else
PrehistoricStatusSeaStackParagraph:SetDesc(((OwO[7]("DWzYYfcq",(0x1a),6)) .. (OwO[7]("eYYVzzAb",(0x1a),6)) .. (OwO[7]("zDcfGzGD",(0x1a),6)) .. (OwO[7]("VfzqccGY",(0x1a),6)) .. (OwO[7]("zczAAt",(0x1a),6))));
end
end
end);
end);
PrehistoricStatusSeaStackParagraph=_UWQCJ.SeaStackTab:Paragraph({
Title=((OwO[7]("XqRsYsqeeYqtfXRWzRtqfcqq",(0x7e),3))),
Desc=((OwO[7]("bcVbbA",(0x5e),2)))
});
if OwO[6](OwO[10][2])~=4189519857 then error(0x370d) end
AutoSummonPrehistoricIslandToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("XqfVDRWezcqAbVzsftztYYWG",(0xeb),2))),
Desc=((OwO[7]("RYDsDbcqDAcAsYGXRYDXVqVD",(0x74),1))),
Value=_G.Settings.SeaStack[((OwO[7]("efGbRfRVRRRqqWAYeecAcDAWcs",(0xf0),4)) .. (OwO[7]("GXGeGAReezDsARebcXAXcGAY",(0xf0),4)))],
Callback=function(_Ijh)
_G.Settings.SeaStack[((OwO[7]("VcbDzcVXVtVRcA",(0xba),4)) .. (OwO[7]("VDzfVtVzVRVbVG",(0xba),4)) .. (OwO[7]("bqzfzqVecWGDVR",(0xba),4)) .. (OwO[7]("zWVWzeVR",(0xba),4)))]=_Ijh;
StopTween(_G.Settings.SeaStack[((OwO[7]("tsfDXzXGXstfYAXRWb",(0xc7),5)) .. (OwO[7]("XcXtXffVfVtXWDtXtz",(0xc7),5)) .. (OwO[7]("bDWWfcXRXttftG",(0xc7),5)))]);
(getgenv()).SaveSetting();
end
});
if(((55*1558+3)%21)==0x10)then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.SeaStack[((OwO[7]("WAXYXGtzWbzXff",(0x73),1)) .. (OwO[7]("WqXXXXtXWWbsbz",(0x73),1)) .. (OwO[7]("fXXXXAtcVcYYbW",(0x73),1)) .. (OwO[7]("ftftXctA",(0x73),1)))]and World3 then
if not(game:GetService(((OwO[7]("AssVsqsYscDeDeqbft",(0x8e),2))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("szVzeWfffbcfGDqDeAWsReVcWc",(0xe1),3)))])then
local vYqT=CFrame.new(-(16927.451171875+0x0),(9.0863618850708+0x1-0x1),(433.8642883300781+0x0));
if(vYqT.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x27*0x33+0xb)then
BTP(vYqT);
else
BuyBoat=TweenPlayer(vYqT);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708*1.0),(433.8642883300781+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xf0-0xe6)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((OwO[7]("YsbYVzVbRWGsGXeXeW",(0xc3),1)) .. (OwO[7]("bcYfVfVYGRGqGVcf",(0xc3),1))))).Remotes.CommF_:InvokeServer(((OwO[7]("eGAWccDqcqAeXb",(0xb2),2))),_G.Settings
.SeaEvent[((OwO[7]("XcfstAesbebfRXAWYWzzXbsYYz",(0xbf),3)))]);
wait(((1+0xea)-0xea));
end
elseif(game:GetService(((OwO[7]("qDDcDsqRqVqDfWfzfG",(0x51),4))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("WsWXfDWetfWztRtqGGVcbtzVbG",(0x7c),4)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("bfzXYteWfzfbsVAb",(0xbf),3))))).Sit==(((0x1-0x1)==0x2))then
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
local CvvUk=TweenPlayer(((game:GetService(((OwO[7]("DWAqsfssseDWqVqRqA",(0x35),4))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((OwO[7]("GXYVGsVRzXRseYcqcYAWsWsbAc",(0x7f),6)))])).VehicleSeat
.CFrame*CFrame.new(((0+0x289)-0x289),(0xd8-0xd7),(0x0-0x0)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("DDsVAsqAqbqGqsqz",(0x2b),5))))).Sit==((not(0x1==0x0)))then
TweenBoatPrehistoric=TweenBoat(
CFrame.new(-(148073.359+0x0),(8.99999523+0x1-0x1),(7721.05078+0x0),-(0.0825930536*1.0),-(0.00000154416148+0x1-0x1),
(0.996583343*1.0),-(0.000018696026*1.0),(0xe-0xd),-(3.91858095e-13+0x1-0x1),-(0.996583343+0x0),
-(0.0000186321486*1.0),-(0.0825930536*1.0)));
end
until not _G.Settings.SeaStack[((OwO[7]("RYcbstsVsYscRWqqsD",(0x9c),5)) .. (OwO[7]("efeRsYAGAAseAXAVAq",(0x9c),5)) .. (OwO[7]("DbGGAssYsRscsV",(0x9c),5)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("sXsesbqs",(0xab),2)) .. (OwO[7]("ARAcstDb",(0xab),2)) .. (OwO[7]("fGsAsssc",(0xab),2)) .. (OwO[7]("sYststXb",(0xab),2)) .. (OwO[7]("DWsq",(0xab),2))));
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
end
end
end);
end
end);
if(((1532*960+4)%49)==0x14)then end
TweenToPrehistoricIslandToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("AGAqeWDtfbczqXWtARtYtqssWsfGqY",(0x1d),2))),
Desc=((OwO[7]("bYtYWGbsXbfDYcXsXRYzfGfs",(0xa7),5))),
Value=_G.Settings.SeaStack[((OwO[7]("cqeRcbefsRGeARqqetWVfctRWYWc",(0x7),1)) .. (OwO[7]("RGeecDcVsDARcssRqXfeXGtWWc",(0x7),1)))],
Callback=function(_hp0iA)
_G.Settings.SeaStack[((OwO[7]("cXRVcccDcVqzGVeXDARRcbeVeGsb",(0x8c),5)) .. (OwO[7]("RYRzcfeRcfcVqWGVcqezeYeseb",(0x8c),5)))]=_hp0iA;
StopTween(_G.Settings.SeaStack[((OwO[7]("ceRAGsGXGAqqGG",(0x7),5)) .. (OwO[7]("GfAccGRYGYcYcz",(0x7),5)) .. (OwO[7]("RsRqGYRYGccAqA",(0x7),5)) .. (OwO[7]("eYRGGbGbGAcc",(0x7),5)))]);
(getgenv()).SaveSetting();
end
});
if(((3057*2896+3)%89)>=0x59)then end
spawn(function()
while wait()do
if _G.Settings.SeaStack[((OwO[7]("tfGGGGRfeARW",(0xb9),6)) .. (OwO[7]("YVGAYtbAebRW",(0xb9),6)) .. (OwO[7]("GtGRRYRqRDeV",(0xb9),6)) .. (OwO[7]("YsGsVAbARGeY",(0xb9),6)) .. (OwO[7]("RXetRq",(0xb9),6)))]then
pcall(function()
if(game:GetService(((OwO[7]("DesYsRDzDWDeqDXfXb",(0x3d),4)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("DbAtAcAtAf",(0x24),5)) .. (OwO[7]("AYAzAfsRAf",(0x24),5)) .. (OwO[7]("sYRfDYsGAb",(0x24),5)) .. (OwO[7]("szsqAe",(0x24),5))))then
TweenPlayer(((game:GetService(((OwO[7]("YYGXGRGfGzRbRbRDcs",(0xe4),2)))))._WorldOrigin.Locations:FindFirstChild(
((OwO[7]("sGXRXcXRts",(0x6a),1)) .. (OwO[7]("qcXqXfftts",(0x6a),1)) .. (OwO[7]("DczcWYfWtG",(0x6a),1)) .. (OwO[7]("DRfzXe",(0x6a),1))))).CFrame);
end
end);
end
end
end);
AutoKillLavaGolemToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("cfsVGWAbDDRb",(0x7c),2)) .. (OwO[7]("RDctGfDDsGRV",(0x7c),2)) .. (OwO[7]("eGeqGWAtqbRz",(0x7c),2)) .. (OwO[7]("cXsYGXAbqzRV",(0x7c),2))),
Value=_G.Settings.SeaStack[((OwO[7]("DfDVqWfV",(0x52),1)) .. (OwO[7]("GXsGDqfz",(0x52),1)) .. (OwO[7]("AActAefG",(0x52),1)) .. (OwO[7]("sVqWeVtD",(0x52),1)) .. (OwO[7]("AqqqDtfb",(0x52),1)))],
Callback=function(_iIK)
_G.Settings.SeaStack[((OwO[7]("eYeAcGsXRWDDqf",(0xc),1)) .. (OwO[7]("GeczDAqtststqR",(0xc),1)) .. (OwO[7]("AVRDetstsYAG",(0xc),1)))]=_iIK;
StopTween(_G.Settings.SeaStack[((OwO[7]("tDXqfzfqYtbstb",(0x7b),4)) .. (OwO[7]("ftfGVRbWtWWWtA",(0x7b),4)) .. (OwO[7]("zqtsfeWWWDWc",(0x7b),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.DragonDojo[((OwO[7]("fAsbsVsAfY",(0xa0),2)) .. (OwO[7]("fAsYsDDGXs",(0xa0),2)) .. (OwO[7]("fADWsbqXXA",(0xa0),2)) .. (OwO[7]("AqsDsDDWff",(0xa0),2)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("YtYeGfRRezeVcVcAes",(0xa1),6))))).Enemies:FindFirstChild(((OwO[7]("qYqGXGfbqzsYWftqttWY",(0x1c),6))))then
for WYk,Xl7sg in pairs((game:GetService(((OwO[7]("DcqbqsqzqRXGXGfWtf",(0x70),2))))).Enemies:GetChildren())do
if Xl7sg.Name==((OwO[7]("sfAfcfAcffDqAAsbDXss",(0x19),4)))then
if Xl7sg:FindFirstChild(((OwO[7]("qRcfYRffbRffYGft",(0x68),3))))and Xl7sg:FindFirstChild(((OwO[7]("fftRzWzt",(0x99),1)) .. (OwO[7]("tYWtzVzV",(0x99),1)) .. (OwO[7]("XcWtzXbV",(0x99),1)) .. (OwO[7]("XRWsbsbV",(0x99),1))))and
Xl7sg.Humanoid.Health>(0xcd-0xcd)then
repeat
(game:GetService(((OwO[7]("cXeecWGectefeVebeReW",(0xd),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.SeaStack[((OwO[7]("VeYXYVGAGqebDWezecetccAXAXADDY",(0xbe),2)))]);
Xl7sg.Humanoid.WalkSpeed=((0+0x339)-0x339);
Xl7sg.HumanoidRootPart.Size=Vector3.new(((1+0x55)-0x55),(0x1e-0x1d),(0x1fd-0x1fc));
PosMon=Xl7sg.HumanoidRootPart.CFrame;
MonFarm=Xl7sg.Name;
TweenPlayer(Xl7sg.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.DragonDojo[((OwO[7]("XtcDAzAqqbWVsDDXDVWf",(0x96),2)) .. (OwO[7]("cVAzAzARqGWVDAsDqefV",(0x96),2)))]or(not Xl7sg.Parent)or
Xl7sg.Humanoid.Health<=(0x26d-0x26d);
end
end
end
end
end);
end
end
end);
if(((652*2208+5)%76)>=0x4c)then end
FrozenStatusSeaStackParagraph=_UWQCJ.SeaStackTab:Paragraph({
Title=((OwO[7]("cGRtXfAzDAfeseqetVXeDRzf",(0x8b),6))),
Desc=((OwO[7]("fettfc",(0x8f),2)))
});
AutoSummonFrozenDimensionToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("VcXbWbVXfVscRRqqAVRVAWqV",(0x37),5))),
Value=_G.Settings.SeaStack[((OwO[7]("RcADAtAAqcDRzeWcfWtAtAzA",(0x2a),1)) .. (OwO[7]("eVRcDeAGqRDWfbfDXRtAWG",(0x2a),1)))],
Callback=function(lG6)
_G.Settings.SeaStack[((OwO[7]("DRbfGRsfqGVW",(0xa8),3)) .. (OwO[7]("zRfXeRWXAczz",(0xa8),3)) .. (OwO[7]("zRVfARbtescf",(0xa8),3)) .. (OwO[7]("zfeRRfRGcf",(0xa8),3)))]=lG6;
StopTween(_G.Settings.SeaStack[((OwO[7]("sXctAXAzAGADWfXX",(0x1f),4)) .. (OwO[7]("cfcRctAsARfAqsss",(0x1f),4)) .. (OwO[7]("cVAtcqcqADAsst",(0x1f),4)))]);
(getgenv()).SaveSetting();
end
});
if(((758*837+1)%66)>=0x42)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[((OwO[7]("qqsAAcADAq",(0x28),5)) .. (OwO[7]("AWGRDXsfAq",(0x28),5)) .. (OwO[7]("sVAAAGGtDb",(0x28),5)) .. (OwO[7]("AzAbAtAsst",(0x28),5)) .. (OwO[7]("AzAVAG",(0x28),5)))]and World3 then
if not(game:GetService(((OwO[7]("ADszsAqbXXXffffYXG",(0x46),6))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("XYtbWWWDWctfWYzcfAYczRzWbb",(0xd4),5)))])then
local _dJd=CFrame.new(-(16927.451171875+0x1-0x1),(9.0863618850708+0x0),(433.8642883300781+0x0));
if(_dJd.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x1f*0x2+0x792)then
BTP(_dJd);
else
BuyBoat=TweenPlayer(_dJd);
end
if((CFrame.new((-(16927.451171875+0x1-0x1)),(9.0863618850708+0x1-0x1),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x176-0x16c)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((OwO[7]("DfDzDGqefb",(0x92),2)) .. (OwO[7]("DVDADbqDXt",(0x92),2)) .. (OwO[7]("DRsqDRDcft",(0x92),2)) .. (OwO[7]("qeqq",(0x92),2))))).Remotes.CommF_:InvokeServer(((OwO[7]("beVbzsRfVfVAeV",(0x10),2))),_G.Settings
.SeaEvent[((OwO[7]("AzccsWeDRzDWDAXbqAXYfYfRfX",(0x3a),6)))]);
wait((0x24b-0x24a));
end
elseif(game:GetService(((OwO[7]("fsWGtVWebsbczRzVzY",(0xd9),5))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("cfqzWVRReGsfsWtVVGfsqDYtWY",(0xed),3)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("eDcAAcstAqDbqzsf",(0x6e),6))))).Sit==((0x0==0x1))then
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
local vZo=TweenPlayer(((game:GetService(((OwO[7]("feWqbfbsVeYARDRfGX",(0xa5),1))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((OwO[7]("bRtAtebVbsbfzzzcebGYzqYWVb",(0x98),4)))])).VehicleSeat
.CFrame*CFrame.new(((0+0x224)-0x224),(0x250-0x24f),(0x16c-0x16c)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("fDqVXtfbXAfXfcWz",(0x62),4))))).Sit==((1<2))then
TweenBoatFrozen=TweenBoat(CFrame.new(-(148073.359+0x1-0x1),(8.99999523+0x1-0x1),(7721.05078*1.0),-(0.0825930536+0x1-0x1),
-(0.00000154416148*1.0),(0.996583343+0x1-0x1),-(0.000018696026*1.0),(0x25e-0x25d),-(3.91858095e-13+0x0),
-(0.996583343*1.0),-(0.0000186321486*1.0),-(0.0825930536*1.0)));
end
until not _G.Settings.SeaStack[((OwO[7]("cXcYAXsfcG",(0x92),6)) .. (OwO[7]("cXcARRYAst",(0x92),6)) .. (OwO[7]("GzVeAfAfsq",(0x92),6)) .. (OwO[7]("cbcGcGARAD",(0x92),6)) .. (OwO[7]("AfAcAD",(0x92),6)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("WcfWtAtA",(0x85),1)) .. (OwO[7]("XGXDYtXW",(0x85),1)) .. (OwO[7]("XbXstVWG",(0x85),1)) .. (OwO[7]("fDXRtAWG",(0x85),1))));
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
end
end
end);
end
end);
TweenToFrozenDimensionToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("YXWsWDVWXGXbVeqGAqRAqXAtRzsqqf",(0xb4),5))),
Value=_G.Settings.SeaStack[((OwO[7]("zGcXRDYtAeAestDDsb",(0x77),6)) .. (OwO[7]("efGzVeAfAfsqssDRAV",(0x77),6)) .. (OwO[7]("cGAWAzsGsAsADs",(0x77),6)))],
Callback=function(Kyo)
_G.Settings.SeaStack[((OwO[7]("bGbGzfVAzW",(0xf9),6)) .. (OwO[7]("WXXtzcbRfD",(0xf9),6)) .. (OwO[7]("bGbGVVVbYX",(0xf9),6)) .. (OwO[7]("tqzXzztRfD",(0xf9),6)) .. (OwO[7]("bGzWzzVGVA",(0xf9),6)))]=Kyo;
StopTween(_G.Settings.SeaStack[((OwO[7]("qADADcDbfebYXDWWVX",(0x4a),1)) .. (OwO[7]("DDDRDfqcffXRYeXRWR",(0x4a),1)) .. (OwO[7]("AzqDDXqWfsXGtb",(0x4a),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaStack[((OwO[7]("tDfXXfXbtXYcXAteYWXRtDWVtA",(0xc9),5)) .. (OwO[7]("XqXRbbWztYtVtstcWfWVWtWY",(0xc9),5)))]then
pcall(function()
repeat
wait();
TweenPlayer(
((game:GetService(((OwO[7]("WGtftetWtVbzbzbqVD",(0x33),2)))))._WorldOrigin.Locations:FindFirstChild(((OwO[7]("VtVeVbGbRbGe",(0xcd),1)) .. (OwO[7]("XzzAVWRtRbGe",(0xcd),1)) .. (OwO[7]("zVYfVbRX",(0xcd),1))))).CFrame);
until not _G.Settings.SeaStack[((OwO[7]("GYtqVfRAzzVzVAVfGc",(0x19),2)) .. (OwO[7]("tDVeRzbDzDzXVWVVRR",(0x19),2)) .. (OwO[7]("bYbszezYVtYtYW",(0x19),2)))];
end);
end
end
end);
BribeLeviathanStatusParagraph=_UWQCJ.SeaStackTab:Paragraph({
Title=((OwO[7]("ssetcYqVcqbtXqbXYVWYXRXGYeXDWs",(0xba),1))),
Desc=((OwO[7]("VY",(0x9b),1)))
});
BribeLeviathanButton=_UWQCJ.SeaStackTab:Button({
Title=((OwO[7]("eYqVGeAXeDGADbYAbDtsYVYbzVtctq",(0xa3),1))),
Callback=function()
local L97uh=(game:GetService(((OwO[7]("tqtfWctbtA",(0x8d),4)) .. (OwO[7]("WDtzWYtcbf",(0x8d),4)) .. (OwO[7]("tDWWWAWDbb",(0x8d),4)) .. (OwO[7]("Wetf",(0x8d),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("WWXWXqXcttfqftWztWWbtzbftR",(0x67),4))),((OwO[7]("bD",(0xdb),6))));
BribeLeviathanStatusParagraph:SetDesc(L97uh);
end
});
if(((2206*817+3)%82)==0x3b)then end
KitsuneStatusSeaStackParagraph=_UWQCJ.SeaStackTab:Paragraph({
Title=((OwO[7]("escVeXAbRscffRzsYRttzsXcbGWAte",(0xa8),1))),
Desc=((OwO[7]("fAbXtt",(0x66),4)))
});
AutoSummonKitsuneIslandToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("eARAYXebsGGtDfDsRGDWqReqDqftAb",(0x4f),2))),
Value=_G.Settings.SeaStack[((OwO[7]("DXtYbfbGzfVWbR",(0x1),6)) .. (OwO[7]("WztYbYbDzGzVbf",(0x1),6)) .. (OwO[7]("WbtYttbYzYtVfV",(0x1),6)))],
Callback=function(MaK)
_G.Settings.SeaStack[((OwO[7]("YtVGYYYeYc",(0xee),5)) .. (OwO[7]("bDtszfYDVX",(0xee),5)) .. (OwO[7]("ztVGYbYWtb",(0xee),5)) .. (OwO[7]("VRVDYVYVYe",(0xee),5)) .. (OwO[7]("bb",(0xee),5)))]=MaK;
StopTween(_G.Settings.SeaStack[((OwO[7]("eWRfceeYsW",(0x1),1)) .. (OwO[7]("RqAbRAetAR",(0x1),1)) .. (OwO[7]("GWRfcReqRs",(0x1),1)) .. (OwO[7]("cGRYccecst",(0x1),1)) .. (OwO[7]("Rz",(0x1),1)))]);
(getgenv()).SaveSetting();
end
});
TweenToKitsuneIslandToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("YfXqzqbeWR",(0xeb),2)) .. (OwO[7]("XebzYGfDGA",(0xeb),2)) .. (OwO[7]("tRVsfGYVGW",(0xeb),2)) .. (OwO[7]("VbzbWG",(0xeb),2))),
Value=_G.Settings.SeaStack[((OwO[7]("cfYctYAeYzbAVVbs",(0xf7),3)) .. (OwO[7]("ffsGVWfcVbGAezXe",(0xf7),3)) .. (OwO[7]("YGstteDzWsGzXe",(0xf7),3)))],
Callback=function(tS7)
_G.Settings.SeaStack[((OwO[7]("WttzzeGAbbVVefzeVeYfVVRX",(0x14),2)) .. (OwO[7]("tetYbcbYbYYGeGVeVGVGYf",(0x14),2)))]=tS7;
StopTween(_G.Settings.SeaStack[((OwO[7]("ezVstRXzbXzD",(0xe4),3)) .. (OwO[7]("DXfssczfAfzD",(0xe4),3)) .. (OwO[7]("ttGRtRczVXWA",(0xe4),3)) .. (OwO[7]("AsGRbzqfWA",(0xe4),3)))]);
(getgenv()).SaveSetting();
end
});
if(((366*3229+4)%37)>=0x25)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[((OwO[7]("fzbtbWYqVtWXeYGRqRGYsVAV",(0xb1),1)) .. (OwO[7]("tWbfbRYqWsbRGXGecGeWsc",(0xb1),1)))]and World3 then
if(game:GetService(((OwO[7]("eqYRctqAVVffseezsA",(0x56),3))))).Map:FindFirstChild(((OwO[7]("eecscRAssscADfqtXtXefbfWqs",(0x45),6))))then
TweenPlayer(game.Workspace.Map.KitsuneIsland.ShrineActive.NeonShrinePart.CFrame*CFrame.new((0xde-0xde),(0x0-0x0),(0xdd-0xd3)));
end
end
end
end);
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.SeaStack[((OwO[7]("qcDDDtDAfc",(0x4a),1)) .. (OwO[7]("AVccAzDGXX",(0x4a),1)) .. (OwO[7]("scDDDXDbzb",(0x4a),1)) .. (OwO[7]("DfDGDWDXfe",(0x4a),1)) .. (OwO[7]("AA",(0x4a),1)))]and World3 then
if not(game:GetService(((OwO[7]("qYqWDGqADYDfDqDGDs",(0xae),5))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("zWVAVzRRAWGzGcGtRceXeXeDAY",(0xde),2)))])then
local cYvT=CFrame.new(-(16927.451171875*1.0),(9.0863618850708*1.0),(433.8642883300781+0x0));
if(cYvT.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x149*0x2+0x53e)then
BTP(cYvT);
else
BuyBoatKitsune=TweenPlayer(cYvT);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708+0x0),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x8*0x1+0x2)then
if BuyBoatKitsune then
BuyBoatKitsune:Stop();
end
(game:GetService(((OwO[7]("fGWWtbWszY",(0x59),5)) .. (OwO[7]("WRWVtXWbze",(0x59),5)) .. (OwO[7]("fRttWcttzq",(0x59),5)) .. (OwO[7]("WsWW",(0x59),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("DzscqWADXDftDR",(0x50),6))),_G.Settings
.SeaEvent[((OwO[7]("YzGqGGcADzeGeDeVcDAtAtsfDe",(0xbb),2)))]);
wait((0x9b-0x9a));
end
elseif(game:GetService(((OwO[7]("qWqYqRfzXWfbtVWRzG",(0x4d),1))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((OwO[7]("RqRzeAGGVqcAAVsDsVDfqfqtDe",(0x60),6)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("fRWzqfcscRszXXWq",(0x54),3))))).Sit==((0x0==0x1))then
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
local _oJk=TweenPlayer(((game:GetService(((OwO[7]("cbcsAVcDAWsfsfscqe",(0xa7),2))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((OwO[7]("DRAGAAqVDzXsXRtcYWXYzYbeVe",(0x38),1)))])).VehicleSeat
.CFrame*CFrame.new((0x0-0x0),(0x1a7-0x1a6),(0x0-0x0)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((OwO[7]("ReRARsezcRcbctDY",(0xc9),2))))).Sit==((1<2))then
TweenBoatKitsune=TweenBoat(CFrame.new(-(44541.7617*1.0),(30.0003204+0x0),-(1244.8584+0x0),-(0.0844199061+0x1-0x1),
-(0.00553312758+0x1-0x1),(0.9964149+0x1-0x1),-(0.0654025897*1.0),(0.997858942+0x0),(2.02319411e-10+0x1-0x1),
-(0.99428153+0x1-0x1),-(0.0651681125*1.0),-(0.0846010372+0x0)));
end
until not _G.Settings.SeaStack[((OwO[7]("RYWGRsVDYWeY",(0x6d),3)) .. (OwO[7]("WVDRXAWDRfRX",(0x6d),3)) .. (OwO[7]("cYDRsqceYtYb",(0x6d),3)) .. (OwO[7]("qDAtGb",(0x6d),3)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("RteVeWcVAVezGzstDzqzqAXVXbDq",(0x53),6))));
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
end
end
end);
end
end);
AutoCollectAzureEmberToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("zqWstYYzXR",(0x3b),1)) .. (OwO[7]("fqbAXRWVVe",(0x3b),1)) .. (OwO[7]("WAWAYeffWG",(0x3b),1)) .. (OwO[7]("zXWDWs",(0x3b),1))),
Value=_G.Settings.SeaStack[((OwO[7]("RseAeWcAqXGD",(0x10),5)) .. (OwO[7]("ctczcecVctcR",(0x10),5)) .. (OwO[7]("qARGeAeVeWeG",(0x10),5)) .. (OwO[7]("qARAcccfczcq",(0x10),5)))],
Callback=function(ma53B)
_G.Settings.SeaStack[((OwO[7]("XYtVtbzWfeYbzczsbWbDbczf",(0x5b),5)) .. (OwO[7]("VVXWtebGbGzWfbYbbtbRbszY",(0x5b),5)))]=ma53B;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x5d85) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaStack[((OwO[7]("DWDtqsftbq",(0x4f),1)) .. (OwO[7]("DXqRDzfXXe",(0x4f),1)) .. (OwO[7]("AXDWeRtsfz",(0x4f),1)) .. (OwO[7]("sVDbDAzAWe",(0x4f),1)) .. (OwO[7]("ADqbDAXD",(0x4f),1)))]and World3 then
pcall(function()
if(game:GetService(((OwO[7]("WzfWfbWXfsWztRtAtq",(0x78),4))))):FindFirstChild(((OwO[7]("cVGGGsez",(0xf3),4)) .. (OwO[7]("RbRbRAeW",(0xf3),4)) .. (OwO[7]("cVGWGARb",(0xf3),4)) .. (OwO[7]("RWcYRbeb",(0xf3),4)) .. (OwO[7]("RWGe",(0xf3),4))))then
TweenPlayer(
(((game:GetService(((OwO[7]("qtqeXffRWzWVtVtAWs",(0x21),6))))):WaitForChild(((OwO[7]("beVWzGVAYRYqGXYGRqRcefczRV",(0xa6),6))))):FindFirstChild(((OwO[7]("qRXXqGqX",(0x57),6))))).CFrame);
end
end);
end
end
end);
SetAzureEmberSlider=_UWQCJ.SeaStackTab:Slider({
Title=((OwO[7]("tYYAYczqfV",(0x13),1)) .. (OwO[7]("YftzbbftbA",(0x13),1)) .. (OwO[7]("zcVWWtWsfc",(0x13),1)) .. (OwO[7]("tVzzbe",(0x13),1))),
Step=(0x5-0x4),
Value={
Min=(0x1e6-0x1e5),
Max=(0xe*0x1+0xb),
Default=_G.Settings.SeaStack[((OwO[7]("sRccqefsDDecADeXWfAWbXbfYzYYWz",(0xef),3)))]
},
Callback=function(_P0HGM)
_G.Settings.SeaStack[((OwO[7]("qAWftzYRfqDzsztGDAqXDYGsVARfzV",(0x9c),3)))]=_P0HGM;
(getgenv()).SaveSetting();
end
});
AutoTradeAzureEmberToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("cRXYXccY",(0xc6),3)) .. (OwO[7]("bADtqRRf",(0xc6),3)) .. (OwO[7]("sDWbfsYt",(0xc6),3)) .. (OwO[7]("RRfYVcbY",(0xc6),3)) .. (OwO[7]("YGYf",(0xc6),3))),
Value=_G.Settings.SeaStack[((OwO[7]("zRRbbAbDzbGq",(0x28),2)) .. (OwO[7]("VARbzVzDVGzD",(0x28),2)) .. (OwO[7]("VGRbzVzXzbzV",(0x28),2)) .. (OwO[7]("bRzsVYVt",(0x28),2)))],
Callback=function(qXAl)
_G.Settings.SeaStack[((OwO[7]("RzebceebDGRfcXsD",(0x14),5)) .. (OwO[7]("cXcbDDGecWcXcXse",(0x14),5)) .. (OwO[7]("qbRbeteRescY",(0x14),5)))]=qXAl;
(getgenv()).SaveSetting();
end
});
function GetCountMaterials(_Gag)
local Rz6sw=(game:GetService(((OwO[7]("ecceAVstsfAY",(0x82),6)) .. (OwO[7]("cAebcDAGDXsV",(0x82),6)) .. (OwO[7]("cVAfAbsDDb",(0x82),6))))).Remotes.CommF_:InvokeServer(((OwO[7]("WAcfGYXcAfzbcezDXYWRfqzW",(0xdb),3))));
for hBG,_A4z in pairs(Rz6sw)do
if _A4z.Name==_Gag then
return _A4z.Count;
end
end
end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaStack[((OwO[7]("AcqWqXDDzDWq",(0x39),5)) .. (OwO[7]("qGDVDXDbzDte",(0x39),5)) .. (OwO[7]("qXqWqVDbzDtD",(0x39),5)) .. (OwO[7]("DYDzDfqt",(0x39),5)))]and World3 then
pcall(function()
local IPD=GetCountMaterials(((OwO[7]("XbfGWWfDbsYRtctztRtcYc",(0x3c),2))));
if IPD>=_G.Settings.SeaStack[((OwO[7]("DcsDsbWsffssDYDqXfbcWcXGfGfefW",(0x3a),4)))]then
((game:GetService(((OwO[7]("qeDADVDqqYXW",(0x48),4)) .. (OwO[7]("DcssqfqYXsqf",(0x48),4)) .. (OwO[7]("sssqqzqbqc",(0x48),4))))).Modules.Net:FindFirstChild(((OwO[7]("qbsqAADAXf",(0x48),6)) .. (OwO[7]("qXXWfWfRWt",(0x48),6)) .. (OwO[7]("XXXGqDfeXW",(0x48),6)) .. (OwO[7]("XbqzXqqVfb",(0x48),6))))):InvokeServer();
(game:GetService(((OwO[7]("zeVXYWRtRzReRYGYRz",(0xfa),5)) .. (OwO[7]("VAzVYVRXGDRGRfRV",(0xfa),5))))).Remotes.CommF_:InvokeServer(((OwO[7]("qWseqzXYfYfDWGWVff",(0x31),6)) .. (OwO[7]("XXqfXcqWfXWRtfWY",(0x31),6))));
end
end);
end
end
end);
MirageStatusSeaStackParagraph=_UWQCJ.SeaStackTab:Paragraph({
Title=((OwO[7]("sbXzXGDtfXWfqWWebVXWWAbqXqYRzX",(0xb5),4))),
Desc=((OwO[7]("YAXezR",(0xc0),1)))
});
if(((2009*2933+4)%40)>=0x28)then end
TweenToMirageIslandToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("befYXGbAWW",(0xa7),5)) .. (OwO[7]("WqbtWqfVbY",(0xa7),5)) .. (OwO[7]("fYfXbsfGft",(0xa7),5)) .. (OwO[7]("bcfRtt",(0xa7),5))),
Value=_G.Settings.SeaStack[((OwO[7]("bVWGtqbbbXRtVbbDeWYeVt",(0x96),4)) .. (OwO[7]("WGtDtsbbGDVebzzfVfzRVG",(0x96),4)))],
Callback=function(kEv)
_G.Settings.SeaStack[((OwO[7]("bcVzVXRsGzqD",(0xd3),1)) .. (OwO[7]("bcYsWzczGWeA",(0xd3),1)) .. (OwO[7]("YDYzVXsGeWes",(0xd3),1)) .. (OwO[7]("YtYtVcRA",(0xd3),1)))]=kEv;
StopTween(_G.Settings.SeaStack[((OwO[7]("RbAesqsWseRfqeAbGGDGAc",(0x1e),5)) .. (OwO[7]("cWsAsssWRbqGssAYARAcAV",(0x1e),5)))]);
(getgenv()).SaveSetting();
end
});
function GetHighestPoint()
for NEYJ,_Wn1 in pairs((game:GetService(((OwO[7]("cbefeteqeAcbAGAcAD",(0x7),4))))).Map.MysticIsland:GetDescendants())do
if _Wn1:IsA(((OwO[7]("DGcDRzVGsfYVYsAf",(0xea),3))))then
if _Wn1.MeshId==((OwO[7]("DcXXDqXcqD",(0x59),4)) .. (OwO[7]("DeqsqtXtXs",(0x59),4)) .. (OwO[7]("WttttGtVte",(0x59),4)) .. (OwO[7]("WRWstYtRte",(0x59),4)) .. (OwO[7]("WVWRtf",(0x59),4)))then
return _Wn1;
end
end
end
end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((OwO[7]("zetAztzGzbeY",(0xaa),4)) .. (OwO[7]("zebbRGYzzRVX",(0xaa),4)) .. (OwO[7]("bVbDbzbReWYe",(0xaa),4)) .. (OwO[7]("bzbfzYzVzs",(0xaa),4)))]then
if(game:GetService(((OwO[7]("efGVeDebcfAzARqGDc",(0xfc),1))))).Map:FindFirstChild(((OwO[7]("RsceAzssqzDAAcXVXbteWXWz",(0x22),1))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x2d-0x2d),(211.88+0x0),(0x0-0x0)));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((OwO[7]("GVcWssADqXcfsXfGbefXtR",(0x20),1)) .. (OwO[7]("eXebsqADcDsGqYfcXctttb",(0x20),1)))]then
if(game:GetService(((OwO[7]("fbXfXtXqXAfbWGWcWD",(0x67),4))))).Map:FindFirstChild(((OwO[7]("RsceAzssqzDAAcXVXbteWXWz",(0x22),1))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x2c-0x2c),(211.88+0x1-0x1),(0x0-0x0)));
end
end
end
end);
end);
SeaBeastSeaStackSection=_UWQCJ.SeaStackTab:Section({
Title=((OwO[7]("YfcXzYGARzVc",(0xa7),2))),
TextXAlignment=((OwO[7]("YezVzVzR",(0xe3),5)))
});
if(((3750*970+3)%90)>=0x5a)then end
AutoAttackSeaBeastsToggle=_UWQCJ.SeaStackTab:Toggle({
Title=((OwO[7]("cWWzYVbzfX",(0x61),3)) .. (OwO[7]("bbAXRzztfb",(0x61),3)) .. (OwO[7]("VfWXcWGVDV",(0x61),3)) .. (OwO[7]("XYVzAX",(0x61),3))),
Value=_G.Settings.SeaStack[((OwO[7]("YYtsWXDsztzefW",(0xf9),3)) .. (OwO[7]("VVfAWXesWWfcbf",(0xf9),3)) .. (OwO[7]("XYVDfzXsbWWcfX",(0xf9),3)))],
Callback=function(jQa)
_G.Settings.SeaStack[((OwO[7]("ssDADWqAcXAAqD",(0x30),5)) .. (OwO[7]("DGqGqzqGcXsDDq",(0x30),5)) .. (OwO[7]("qsqcqtqWDtqRqR",(0x30),5)))]=jQa;
StopTween(_G.Settings.SeaStack[((OwO[7]("zftRRfRqeRYD",(0xba),6)) .. (OwO[7]("tXGbGzGAeGcf",(0xba),6)) .. (OwO[7]("YfYDGbGARRRX",(0xba),6)) .. (OwO[7]("RDeGcX",(0xba),6)))]);
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x249f) end
spawn(function()
pcall(function()
while wait()do
if _G.Settings.SeaStack[((OwO[7]("cXXGfVWXqz",(0x43),6)) .. (OwO[7]("qtqefVfqqz",(0x43),6)) .. (OwO[7]("qfqDqzAcfq",(0x43),6)) .. (OwO[7]("XbXAXtfXfV",(0x43),6)) .. (OwO[7]("WY",(0x43),6)))]and(World2 or World3)then
if(game:GetService(((OwO[7]("RfsVsDqbDfqzfRXGtc",(0x2c),1))))):FindFirstChild(((OwO[7]("XsfYfqfVWtXRtftDtz",(0x15),6))))then
for Eo5,_Dexjm in pairs((game:GetService(((OwO[7]("zVzsVbYAGGGRRRRqRX",(0xbe),6))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((OwO[7]("GsYttRYDebccVWWYYAcX",(0x6a),3))))).Heartbeat:wait();
CFrameSeaBeast=_Dexjm.HumanoidRootPart.CFrame*CFrame.new((0x340-0x340),(0x16*0x9+0x2),(0x0-0x0));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x4f6-0x366)then
_G.SeaSkill=((0x0==0x0));
else
_G.SeaSkill=((2<1));
end
AutoHaki();
Skillaimbot=((0x0==0x0));
AimBotSkillPosition=_Dexjm.HumanoidRootPart.CFrame.Position;
if SBAttacking then
TweenPlayer(CFrameSeaBeast*
CFrame.new(math.random((0xbb8-0xb54),((300+0x118)-0x118)),(0x13*0x5+0x5),math.random((0xe10-0xdac),((300+0x14f)-0x14f))));
else
TweenPlayer(CFrameSeaBeast*CFrame.new((0x6b-0x6b),(0x193-0x12f),((0+0x350)-0x350)));
end
until not _G.Settings.SeaEvent[((OwO[7]("VYVAYGRXsWeb",(0xcc),1)) .. (OwO[7]("zWVsVsRARRAz",(0xcc),1)) .. (OwO[7]("YzYAVsRsRYGb",(0xcc),1)) .. (OwO[7]("zzVsYq",(0xcc),1)))]or CheckSeaBeast()==(((1+1)==0x1))or
(not _Dexjm:FindFirstChild(((OwO[7]("ctAfsXsGsbDRqesV",(0x69),6)))))or(not _Dexjm:FindFirstChild(((OwO[7]("ezeseRcDAqec",(0x94),6)) .. (OwO[7]("eeeDcYetcDAA",(0x94),6)) .. (OwO[7]("cAAtccct",(0x94),6)))))or
_Dexjm.Humanoid.Health<(0x2b5-0x2b5)or(not _Dexjm.Parent);
Skillaimbot=((2<1));
_G.SeaSkill=((0x0==0x1));
else
Skillaimbot=((2<1));
_G.SeaSkill=((2<1));
end
end
end
end
end
end);
end);
SettingSeaSection=_UWQCJ.SeaSettingsTab:Section({
Title=((OwO[7]("esfebzzDAzWYGcfVzRDezXDc",(0x7a),3))),
TextXAlignment=((OwO[7]("XbzDbGzz",(0xaa),1)))
});
LightningToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("sseVGbAAcARX",(0x64),5))),
Value=_G.Settings.SettingSea.Lightning,
Callback=function(VTWWh)
_G.Settings.SettingSea.Lightning=VTWWh;
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x30fe) end
local E2sEF=game:GetService(((OwO[7]("VbzAYWzAVYGYRDcWeseb",(0xbc),1))));
if OwO[6](OwO[10][2])~=4189519857 then error(0x7038) end
E2sEF.Heartbeat:Connect(function()
local QpuoM=game:GetService(((OwO[7]("eDcAeqstseAGqeDX",(0x10),1))));
if _G.Settings.SettingSea.Lightning then
QpuoM.ClockTime=(0x6*0x2+0x0);
end
end);
IncreaseSpeedBoatToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("ADqbRWARXfeGqYfbAXXDffsz",(0x3e),2))),
Value=_G.Settings.SettingSea[((OwO[7]("GteReYctscseAcsXRWqA",(0x19),5)) .. (OwO[7]("ceeWefezRDqRsYsbAV",(0x19),5)))],
Callback=function(faGlg)
_G.Settings.SettingSea[((OwO[7]("DeDbqeqVWW",(0x8d),2)) .. (OwO[7]("qAtVqGqfXe",(0x8d),2)) .. (OwO[7]("WqqWqGqqqc",(0x8d),2)) .. (OwO[7]("DWqAqzWR",(0x8d),2)))]=faGlg;
end
});
if(((971*3780+3)%19)==0x8)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
local bYA06={};
for WfZE,IQUx in pairs(game.Workspace.Boats:GetDescendants())do
if IQUx:IsA(((OwO[7]("ADqXqeDVDqDzDtsXDzfAXD",(0xb2),5))))then
table.insert(bYA06,IQUx);
end
end
if _G.Settings.SettingSea[((OwO[7]("eReXesAtcssfcz",(0x8b),6)) .. (OwO[7]("zVcteRAXRAGtsf",(0x8b),6)) .. (OwO[7]("eAcVcqstcq",(0x8b),6)))]then
for _pBMn,xB1 in pairs(bYA06)do
xB1.MaxSpeed=((350+0xeb)-0xeb);
end
else
for ZlOIs,fLd in pairs(bYA06)do
fLd.MaxSpeed=(0x216-0x180);
end
end
end);
end
end);
NoClipRockToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("tAzVRtVeVtesGbYRAe",(0x14),6)) .. (OwO[7]("tRtVRtVVVfeqzeYVAR",(0x14),6))),
Value=_G.Settings.SettingSea[((OwO[7]("sfqseztcXYtYWfVbVzbzYDYc",(0x53),1)))],
Callback=function(_QIDAq)
_G.Settings.SettingSea[((OwO[7]("qzfDqcsYszcctYbXzqzWAtqD",(0xe5),3)))]=_QIDAq;
end
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
for cfW,xHcWO in pairs((game:GetService(((OwO[7]("DfDGDqXYftfbWbWefc",(0x33),6))))).Boats:GetChildren())do
for _e45Kd,_SY4 in pairs((game:GetService(((OwO[7]("WstbtcztzqVXYXYVVY",(0xe7),6))))).Boats[xHcWO.Name]:GetDescendants())do
if _SY4:IsA(((OwO[7]("tXVqXqDqDsccbcXe",(0xd1),3))))then
if _G.Settings.SettingSea[((OwO[7]("bsRRARRqetecAzGGARDfDWfq",(0xef),1)))]or _G.Settings.SeaEvent[((OwO[7]("WzfctWXDqzbezXzfbA",(0xfe),6)))]then
_SY4.CanCollide=((2<1));
else
_SY4.CanCollide=((not(0x1==0x0)));
end
end
end
end
end);
end
end);
if(((4065*500+4)%87)==0x8)then end
SettingSeaSection=_UWQCJ.SeaSettingsTab:Section({
Title=((OwO[7]("RqczYXcVcVGb",(0x8e),2))),
TextXAlignment=((OwO[7]("VAAVbtbD",(0x75),3)))
});
UseDevilFruitSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("cbcRYGcssGGAccAbeb",(0x70),2)) .. (OwO[7]("RtsbYVDzDWGssAstet",(0x70),2))),
Value=((1<2)),
Callback=function(_gxQQ)
_G.Settings.SettingSea[((OwO[7]("sqXDfzbtfW",(0x68),1)) .. (OwO[7]("DqXcfRXqYV",(0x68),1)) .. (OwO[7]("AAXqXzXeWW",(0x68),1)) .. (OwO[7]("eeWDfcXete",(0x68),1)) .. (OwO[7]("DV",(0x68),1)))]=_gxQQ;
(getgenv()).SaveSetting();
end
});
if(((3405*945+1)%97)==0x14)then end
UseMeleeSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("bbzqftbWbcWc",(0xe9),2)) .. (OwO[7]("zYbXfbbDYsWR",(0xe9),2)) .. (OwO[7]("WqYXfWGfYDWR",(0xe9),2))),
Value=(((2-1)==0x1)),
Callback=function(pf9b9)
_G.Settings.SettingSea[((OwO[7]("VXVRVqYeVcbfGqRGeGeeRcYYAzsAAY",(0x85),6)))]=pf9b9;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x3474) end
UseSwordSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("XbGYffYYqYzfXVVYGftzsVXfebDbzf",(0xe0),3))),
Value=((1<2)),
Callback=function(IEuc)
_G.Settings.SettingSea[((OwO[7]("eAczccAVcYGsseqfqYXGDsAtffWGft",(0x39),6)))]=IEuc;
(getgenv()).SaveSetting();
end
});
if(((882*1719+5)%31)==0x8)then end
UseGunSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("DYAGAqqq",(0xdc),6)) .. (OwO[7]("RDDqceeq",(0xdc),6)) .. (OwO[7]("cXecqGAz",(0xdc),6)) .. (OwO[7]("DGGRRAXf",(0xdc),6)) .. (OwO[7]("AqRD",(0xdc),6))),
Value=(((2-1)==0x1)),
Callback=function(Qar)
_G.Settings.SettingSea[((OwO[7]("GRRXReRqcDqGcfcfDVfbsVAqqb",(0xaf),2)))]=Qar;
(getgenv()).SaveSetting();
end
});
if(((1761*1167+3)%77)==0x21)then end
DevilFruitSkillSection=_UWQCJ.SeaSettingsTab:Section({
Title=((OwO[7]("sXeseAAGGbcRAWecRDqtRceG",(0x63),5))),
TextXAlignment=((OwO[7]("WAcVVtzD",(0x65),3)))
});
if(((2882*719+1)%82)==0x27)then end
DevilFruitZSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("RGDzDbRXsAqfGeDtDVGcDtDXXX",(0x3f),5))),
Value=(((2-1)==0x1)),
Callback=function(KOR6)
_G.Settings.SettingSea[((OwO[7]("qYAtDqDzftzWWtWetDzY",(0x3f),1)) .. (OwO[7]("AYGVAteAWAfRXAtbWY",(0x3f),1)))]=KOR6;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x17f2) end
DevilFruitXSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("bbDVWYARtGtzDXWqWVqVbVbcXe",(0x8),2))),
Value=(((2-1)==0x1)),
Callback=function(_KuQJ)
_G.Settings.SettingSea[((OwO[7]("XcWffRXf",(0x3a),6)) .. (OwO[7]("fbqfsbWR",(0x3a),6)) .. (OwO[7]("AWfqfstW",(0x3a),6)) .. (OwO[7]("XsqDsbfz",(0x3a),6)) .. (OwO[7]("fYWXWV",(0x3a),6)))]=_KuQJ;
(getgenv()).SaveSetting();
end
});
DevilFruitCSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("zGWzWbzXfAtfbeWtWVbcWtWXsR",(0x1f),5))),
Value=(((2-1)==0x1)),
Callback=function(UuK)
_G.Settings.SettingSea[((OwO[7]("qAtcfADsYcDcfe",(0xa1),3)) .. (OwO[7]("ReXssGtAGeDeYR",(0xa1),3)) .. (OwO[7]("fAcsGeXcVc",(0xa1),3)))]=UuK;
(getgenv()).SaveSetting();
end
});
DevilFruitVSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("eefeDRzYqGXcYXtfbeGebezzeV",(0x37),6))),
Value=_G.Settings.SettingSea[((OwO[7]("sqqqWXXWAYDWfzGzfYDb",(0x5f),3)) .. (OwO[7]("VDAfqXYtffGfGYbtDY",(0x5f),3)))],
Callback=function(_fJ9CU)
_G.Settings.SettingSea[((OwO[7]("WRXsXfftfzVVbz",(0x69),4)) .. (OwO[7]("qcqsXDXGVftXVc",(0x69),4)) .. (OwO[7]("feXYXDfXfz",(0x69),4)))]=_fJ9CU;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x201f) end
DevilFruitFSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("VADtDAGVqGsYseezeWqsGcbVeG",(0x68),1))),
Value=_G.Settings.SettingSea[((OwO[7]("WVzqcDXzARRqeX",(0x1b),3)) .. (OwO[7]("bXtRYesbtGRDAt",(0x1b),3)) .. (OwO[7]("cDzztGYqsf",(0x1b),3)))],
Callback=function(_gveg)
_G.Settings.SettingSea[((OwO[7]("sRDqDYAq",(0x6c),6)) .. (OwO[7]("DWcqeWqY",(0x6c),6)) .. (OwO[7]("RXDsDcXX",(0x6c),6)) .. (OwO[7]("scAAeWsf",(0x6c),6)) .. (OwO[7]("DzDDqb",(0x6c),6)))]=_gveg;
(getgenv()).SaveSetting();
end
});
if(((3765*3363+3)%61)==0x2d)then end
MeleeSkillSection=_UWQCJ.SeaSettingsTab:Section({
Title=((OwO[7]("ztWtWGVGtWDfGfsXAseGcXRc",(0x3d),1))),
TextXAlignment=((OwO[7]("YcYVYDVD",(0xd5),6)))
});
MeleeZSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("zXYAVfGzczAYbqGecDzRsWWtWt",(0xb2),3))),
Value=((0x0==0x0)),
Callback=function(ow4Dj)
_G.Settings.SettingSea[((OwO[7]("YtzDzbzXzYXqYVXRYzbGbRYfYV",(0xdf),5)))]=ow4Dj;
(getgenv()).SaveSetting();
end
});
MeleeXSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("sAtAfRDcWtbVqezcVeXYYftAeV",(0xbe),4))),
Value=((1<2)),
Callback=function(_ZAD2)
_G.Settings.SettingSea[((OwO[7]("VfRRGfYRcWtsYWestfbRffsRRt",(0xb8),3)))]=_ZAD2;
(getgenv()).SaveSetting();
end
});
if(((4083*3592+4)%74)==0x40)then end
MeleeCSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("cqbWffYqWXttRGzXYYctGRVeAD",(0xf),6))),
Value=((0x0==0x0)),
Callback=function(pml7y)
_G.Settings.SettingSea[((OwO[7]("cfsRzfsRWWcsztXsDfXRAfqRGt",(0xa8),3)))]=pml7y;
(getgenv()).SaveSetting();
end
});
MeleeVSkillToggle=_UWQCJ.SeaSettingsTab:Toggle({
Title=((OwO[7]("DbYDzctsYszbzWWsfeVzXtADtX",(0xf0),1))),
Value=(((2-1)==0x1)),
Callback=function(_vvCu)
_G.Settings.SettingSea[((OwO[7]("cWccAfAAcsRtsWezqtqAXAXDqq",(0x45),6)))]=_vvCu;
(getgenv()).SaveSetting();
end
});
if(((3730*770+6)%26)==0x19)then end
DoneSkillGun=((2<1));
if(((2595*3911+4)%63)==0x14)then end
DoneSkillSword=(((1+1)==0x1));
if(((2642*2144+5)%76)>=0x4c)then end
DoneSkillFruit=((not(0x0==0x0)));
DoneSkillMelee=(((1+1)==0x1));
if OwO[6](OwO[10][2])~=4189519857 then error(0x89db) end
spawn(function()
while wait()do
pcall(function()
if _G.SeaSkill then
if _G.Settings.SettingSea[((OwO[7]("zVtszXReYczqzt",(0xa7),4)) .. (OwO[7]("bWbbRzYbbsbqVX",(0xa7),4)) .. (OwO[7]("tYRXVWbqzVzGzs",(0xa7),4)))]and DoneSkillFruit==((0x0==0x1))then
for Raat,_SCJjt in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _SCJjt:IsA(((OwO[7]("YbYWYzYc",(0xee),5))))then
if _SCJjt.ToolTip==((OwO[7]("XeWRWsbYfAYqbbbVzRzR",(0xda),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_SCJjt);
end
end
end
if _G.Settings.SettingSea[((OwO[7]("ebGsctscXW",(0xb9),3)) .. (OwO[7]("qbbAqtDRbb",(0xb9),3)) .. (OwO[7]("zYfRYfGqXf",(0xb9),3)) .. (OwO[7]("ssfWfcqX",(0xb9),3)))]then
(game:service(((OwO[7]("sGAeAVARAs",(0x2a),4)) .. (OwO[7]("AsAYDqAqsW",(0x2a),4)) .. (OwO[7]("cRcqDcsAsb",(0x2a),4)) .. (OwO[7]("AsAAstAc",(0x2a),4))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("sD",(0x3c),5))),((0x0==0x1)),game);
wait();
(game:service(((OwO[7]("efGteqebcVsYAzszDfqW",(0xfb),1)) .. (OwO[7]("GWRDRXcfessYADqRqs",(0xfb),1))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("YD",(0xd4),4))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((OwO[7]("VDbWzWbGYW",(0xe9),5)) .. (OwO[7]("XeVfzVzbYY",(0xe9),5)) .. (OwO[7]("zDXYYAXfbs",(0xe9),5)) .. (OwO[7]("bfbDbGbs",(0xe9),5)))]then
(game:service(((OwO[7]("zYbRbzbGbAVzzq",(0xa9),4)) .. (OwO[7]("VbbbbYbYbsYRVe",(0xa9),4)) .. (OwO[7]("tqzfzXzYbq",(0xa9),4))))):SendKeyEvent(((0x0==0x0)),((OwO[7]("Re",(0x30),1))),((0x0==0x1)),game);
wait();
(game:service(((OwO[7]("bWYGYAYqYs",(0x74),5)) .. (OwO[7]("YzYsbYVzYG",(0x74),5)) .. (OwO[7]("VfVzbtVeVV",(0x74),5)) .. (OwO[7]("YzYVVcYR",(0x74),5))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("XV",(0x49),6))),((2<1)),game);
end
if _G.Settings.SettingSea[((OwO[7]("GbYqGRcADRebeDeGAXDG",(0xcc),2)) .. (OwO[7]("GGGqRRRDcsqYscXzcG",(0xcc),2)))]then
(game:service(((OwO[7]("tAXDfVfzWc",(0x49),5)) .. (OwO[7]("XcXcWsXqWD",(0x49),5)) .. (OwO[7]("fqftWRXXtX",(0x49),5)) .. (OwO[7]("XcXXXfft",(0x49),5))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("bz",(0x70),2))),(((1+1)==0x1)),game);
wait();
(game:service(((OwO[7]("tbtsbsVY",(0x3b),2)) .. (OwO[7]("zqbtzzbG",(0x3b),2)) .. (OwO[7]("tbtebVbq",(0x3b),2)) .. (OwO[7]("bYbfzzYX",(0x3b),2)) .. (OwO[7]("tszfzV",(0x3b),2))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("cG",(0x82),6))),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[((OwO[7]("bbRGGARDRGsfeGRRRsGA",(0x7e),5)) .. (OwO[7]("YbsseAsYeYReGYGYGb",(0x7e),5)))]then
(game:service(((OwO[7]("feXAXGXc",(0x6c),4)) .. (OwO[7]("qcfbXDtV",(0x6c),4)) .. (OwO[7]("XWXzXzXc",(0x6c),4)) .. (OwO[7]("WtfbXAfD",(0x6c),4)) .. (OwO[7]("XRfXXG",(0x6c),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("GG",(0x8f),5))),(((0x1-0x1)==0x2)),game);
wait();
(game:service(((OwO[7]("qGXfWsffWtfVfDWYtYzf",(0x51),2)) .. (OwO[7]("qsfffVWtfstfbAWAtW",(0x51),2))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("Rc",(0x7),2))),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[((OwO[7]("qtDsGfXRRXfRDt",(0x58),3)) .. (OwO[7]("RzGcbzsGVffGGX",(0x58),3)) .. (OwO[7]("GfzRVfqRRW",(0x58),3)))]then
(game:service(((OwO[7]("fWXbXXXtXY",(0x64),4)) .. (OwO[7]("XYXfWRXRXA",(0x64),4)) .. (OwO[7]("qtqRWzfVXD",(0x64),4)) .. (OwO[7]("XYXVXsXz",(0x64),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("es",(0x7),1))),((0x0==0x1)),game);
wait();
(game:service(((OwO[7]("WGfGfVWt",(0x74),1)) .. (OwO[7]("XcfXXGfD",(0x74),1)) .. (OwO[7]("fXXfffWt",(0x74),1)) .. (OwO[7]("ttfXXetV",(0x74),1)) .. (OwO[7]("fRfbfV",(0x74),1))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("qs",(0x66),3))),(((1+1)==0x1)),game);
end
DoneSkillFruit=((1<2));
end
if _G.Settings.SettingSea[((OwO[7]("AtqefRbqWqtXWbzDbcXfbYVARtGfGA",(0x5c),1)))]and DoneSkillMelee==((not(0x0==0x0)))then
for dSR,fN3w in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if fN3w:IsA(((OwO[7]("VbbAYRVz",(0xc2),1))))then
if fN3w.ToolTip==((OwO[7]("WbffXqfcWX",(0x6d),4)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(fN3w);
end
end
end
if _G.Settings.SettingSea[((OwO[7]("AVAqszDXsfeYDecRXYfXWXWWft",(0x31),6)))]then
(game:service(((OwO[7]("bDzVzqVqGR",(0x19),2)) .. (OwO[7]("ztzAGGVAYD",(0x19),2)) .. (OwO[7]("zzVRGbVbVe",(0x19),2)) .. (OwO[7]("zGVAYfYD",(0x19),2))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("Xf",(0x50),6))),((2<1)),game);
wait((0x0-0x0));
(game:service(((OwO[7]("XGtWWeWfWY",(0xcf),5)) .. (OwO[7]("tqtYfftcWW",(0xcf),5)) .. (OwO[7]("WcWqfztbtA",(0xcf),5)) .. (OwO[7]("tqtAtsWY",(0xcf),5))))):SendKeyEvent(((2<1)),((OwO[7]("qV",(0x28),5))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((OwO[7]("YsGVGARYGGzDRqYXcDAYsYsRAe",(0x7a),6)))]then
(game:service(((OwO[7]("WAfDfefsWftetb",(0x7e),4)) .. (OwO[7]("tRfRfAfAWWbDtq",(0x7e),4)) .. (OwO[7]("fbWVWzWAWb",(0x7e),4))))):SendKeyEvent(((1<2)),((OwO[7]("AA",(0xb4),5))),(((0x1-0x1)==0x2)),game);
wait((0x0-0x0));
(game:service(((OwO[7]("GtGeVDReRGczcsAbAbce",(0x93),6)) .. (OwO[7]("GDGeRzRGeDeeRqAqsR",(0x93),6))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("WG",(0x27),6))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((OwO[7]("fctVtAWGWqVYXYVfVszXzfzRzD",(0xd3),5)))]then
(game:service(((OwO[7]("tXYDesYG",(0xe2),3)) .. (OwO[7]("DtRqWsbe",(0xe2),3)) .. (OwO[7]("tXXDtAqc",(0xe2),3)) .. (OwO[7]("VfcqWsAR",(0xe2),3)) .. (OwO[7]("YDVsVc",(0xe2),3))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("tb",(0x6),6))),((0x0==0x1)),game);
wait((0x328-0x328));
(game:service(((OwO[7]("bXeWRzDb",(0x7e),3)) .. (OwO[7]("RtbtfzsV",(0x7e),3)) .. (OwO[7]("bXsWXbVY",(0x7e),3)) .. (OwO[7]("ffVtfzzz",(0x7e),3)) .. (OwO[7]("eWzzqY",(0x7e),3))))):SendKeyEvent(((2<1)),((OwO[7]("zW",(0x91),4))),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[((OwO[7]("AtDDDbDXDYzqWezRWzfGfRXfXV",(0x37),5)))]then
(game:service(((OwO[7]("tAWDWeWs",(0x8e),4)) .. (OwO[7]("fstVtXzG",(0x8e),4)) .. (OwO[7]("WbWYWYWs",(0x8e),4)) .. (OwO[7]("bztVWDbX",(0x8e),4)) .. (OwO[7]("WctWWe",(0x8e),4))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("Yb",(0xd0),1))),((0x0==0x1)),game);
wait(((0+0x383)-0x383));
(game:service(((OwO[7]("zzzDGeVDGXYtYcGbRbeD",(0xf4),2)) .. (OwO[7]("zeVDYtGXYeGDeRGRGq",(0xf4),2))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("VX",(0xfa),3))),((0x0==0x1)),game);
end
DoneSkillMelee=(((2-1)==0x1));
end
if _G.Settings.SettingSea[((OwO[7]("YVYqGzRXGfzYebccAfsWcYGsscqWss",(0x6f),6)))]and DoneSkillSword==((2<1))then
for OtWW,v8qG in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if v8qG:IsA(((OwO[7]("scDsfeXb",(0x63),1))))then
if v8qG.ToolTip==((OwO[7]("WRXXfcXtXe",(0x41),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(v8qG);
end
end
end
(game:service(((OwO[7]("RAeDcVcz",(0x99),5)) .. (OwO[7]("cqeVeGGG",(0x99),5)) .. (OwO[7]("ebcYcfcz",(0x99),5)) .. (OwO[7]("GYeVeeeX",(0x99),5)) .. (OwO[7]("eseWcV",(0x99),5))))):SendKeyEvent(((1<2)),((OwO[7]("Gz",(0xdf),3))),((not(0x0==0x0))),game);
wait(((0+0x254)-0x254));
(game:service(((OwO[7]("eAVGbbXfeD",(0x34),3)) .. (OwO[7]("qAARqYzfss",(0x34),3)) .. (OwO[7]("fstRcYsXRA",(0x34),3)) .. (OwO[7]("XGtzDfss",(0x34),3))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("Dz",(0x3b),4))),(((0x1-0x1)==0x2)),game);
(game:service(((OwO[7]("qVqbDGDt",(0x2e),5)) .. (OwO[7]("szqAqVsD",(0x2e),5)) .. (OwO[7]("ADDsDqDt",(0x2e),5)) .. (OwO[7]("DsqAqbqV",(0x2e),5)) .. (OwO[7]("AYqGDG",(0x2e),5))))):SendKeyEvent((((0x1+0x0)==0x1)),((OwO[7]("De",(0x3e),4))),(((1+1)==0x1)),game);
wait((0x0-0x0));
(game:service(((OwO[7]("bXbYWczYzzYWYeGfGfYY",(0xd6),6)) .. (OwO[7]("bcbYzWzzVcVYzAGARV",(0xd6),6))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("sA",(0x6e),1))),((2<1)),game);
DoneSkillSword=((1<2));
end
if _G.Settings.SettingSea[((OwO[7]("XftbzqXsVYVVVGsRcqcbcceRsb",(0x9e),1)))]and DoneSkillGun==((0x0==0x1))then
for u69o,_c1J in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _c1J:IsA(((OwO[7]("bsfDctDY",(0x5d),3))))then
if _c1J.ToolTip==((OwO[7]("ssDWqe",(0xb1),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_c1J);
end
end
end
(game:service(((OwO[7]("GeYAYGYcYqRGRW",(0xdc),4)) .. (OwO[7]("RYYYYeYeGXeARs",(0xdc),4)) .. (OwO[7]("YWGbGtGeGW",(0xdc),4))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("Ds",(0x43),4))),(((1+1)==0x1)),game);
wait((0.1*1.0));
(game:service(((OwO[7]("AesWsRsRAq",(0x7e),6)) .. (OwO[7]("AzAAcXsAse",(0x7e),6)) .. (OwO[7]("AtcqcbDbDD",(0x7e),6)) .. (OwO[7]("sXAAsYse",(0x7e),6))))):SendKeyEvent(((not(0x0==0x0))),((OwO[7]("ct",(0x9e),6))),((0x0==0x1)),game);
(game:service(((OwO[7]("WstztDbDVG",(0x3a),2)) .. (OwO[7]("tWtcVYbczs",(0x3a),2)) .. (OwO[7]("tbbGVtbtbR",(0x3a),2)) .. (OwO[7]("tYbczXzs",(0x3a),2))))):SendKeyEvent(((1<2)),((OwO[7]("RG",(0xb7),6))),(((0x1-0x1)==0x2)),game);
wait((0.1*1.0));
(game:service(((OwO[7]("beqbbtzeYYYfeARYDtzq",(0xc5),3)) .. (OwO[7]("tzGfDeYYAXqsVbtWVs",(0xc5),3))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("ff",(0x65),4))),((0x0==0x1)),game);
DoneSkillGun=(((0x1+0x0)==0x1));
end
DoneSkillGun=(((1+1)==0x1));
DoneSkillSword=((2<1));
DoneSkillFruit=((0x0==0x1));
DoneSkillMelee=((2<1));
end
end);
end
end);
function CheckSeaBeast()
if(game:GetService(((OwO[7]("AGAqsVDDqeqcXcffXW",(0x4c),6))))):FindFirstChild(((OwO[7]("sADWDeXtXVtXfGfctb",(0x71),2))))then
for BVpC,XNS8o in pairs((game:GetService(((OwO[7]("VzzWzbVXzsVzYRYAYq",(0xb8),4))))).SeaBeasts:GetChildren())do
if XNS8o:FindFirstChild(((OwO[7]("DVqbXtXcXYfAWsXR",(0x36),6))))or XNS8o:FindFirstChild(((OwO[7]("GWRXRqeYetcGARez",(0x9a),6)) .. (OwO[7]("RWRRRfGRcVceAteq",(0x9a),6))))or XNS8o.Humanoid.Health<(0x0-0x0)then
return((not(0x1==0x0)));
end
end
end
return(((0x1-0x1)==0x2));
end
if(((1626*1150+3)%12)>=0xc)then end
local _d9i=getrawmetatable(game);
local fAWL=_d9i.__namecall;
setreadonly(_d9i,(((0x1-0x1)==0x2)));
if(((840*432+2)%88)==0x4e)then end
_d9i.__namecall=newcclosure(function(...)
local _YHr=getnamecallmethod();
local OrauU={...};
if tostring(_YHr)==((OwO[7]("RDcAeXeeRqeAcbczezAq",(0x92),5)))then
if tostring(OrauU[(0x228-0x227)])==((OwO[7]("zzRqGXGqeYetqAseqeqAqf",(0xeb),1)))then
if tostring(OrauU[((2+0x2ad)-0x2ad)])~=((OwO[7]("tettbfbW",(0xa4),1)))and tostring(OrauU[((2+0x32)-0x32)])~=((OwO[7]("YGcAWDztAb",(0x5d),3)))then
if Skillaimbot then
OrauU[(0x38-0x36)]=AimBotSkillPosition;
return fAWL(unpack(OrauU));
end
end
end
end
return fAWL(...);
end);
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if UseSkill then
for qbe1m,_gGOR7 in pairs((game:GetService(((OwO[7]("bGtztYbtbXbGzAzqVW",(0x9b),4))))).Enemies:GetChildren())do
if _gGOR7.Name==MonFarm and _gGOR7:FindFirstChild(((OwO[7]("bAYbRtReRVReRcGc",(0x7c),5))))and _gGOR7:FindFirstChild(((OwO[7]("RWGsGAAX",(0xf0),2)) .. (OwO[7]("GqRfRWRe",(0xf0),2)) .. (OwO[7]("YqGcRWcV",(0xf0),2)) .. (OwO[7]("YqGGeXcG",(0xf0),2))))and
_gGOR7.Humanoid.Health<=_gGOR7.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("bWzYzGzVVtbqtXRWRbRXeGcXeYRA",(0xa8),6)))]/(0xb*0x2+0x4e)then
if _G.Settings.Setting[((OwO[7]("ezAAqRXbfXYq",(0xe4),3)) .. (OwO[7]("GXssWGVbWfAq",(0xe4),3)) .. (OwO[7]("VffssRVVtzGA",(0xe4),3)) .. (OwO[7]("qVtzss",(0xe4),3)))]then
(game:service(((OwO[7]("YVYbVGVtVf",(0xee),5)) .. (OwO[7]("bfYfztYRVb",(0xee),5)) .. (OwO[7]("zzVRzYYVYe",(0xee),5)) .. (OwO[7]("bfYeYqVz",(0xee),5))))):SendKeyEvent(((1<2)),((OwO[7]("DY",(0x35),1))),((0x0==0x1)),game);
(game:service(((OwO[7]("GbeAAesqDcqXDGtDXbWs",(0x20),1)) .. (OwO[7]("eYcfqzAeqXqXDtfWfG",(0x20),1))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("bR",(0xdf),1))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.Setting[((OwO[7]("fcbqXWfbXqfRbA",(0x66),2)) .. (OwO[7]("bGqVXbfGfXfGtf",(0x66),2)) .. (OwO[7]("fXbqXefffcWXtq",(0x66),2)))]then
(game:service(((OwO[7]("ecctcAAADV",(0xbc),2)) .. (OwO[7]("cXcRDzARsc",(0xbc),2)) .. (OwO[7]("cWAVDfAfAY",(0xbc),2)) .. (OwO[7]("czARADsc",(0xbc),2))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("Rb",(0xee),3))),((0x0==0x1)),game);
(game:service(((OwO[7]("zGVWYeYfYY",(0x77),5)) .. (OwO[7]("VqVYbfVcYW",(0x77),5)) .. (OwO[7]("YcYqbzVbVA",(0x77),5)) .. (OwO[7]("VqVAVsYY",(0x77),5))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("Xb",(0x9c),2))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.Setting[((OwO[7]("GqefRAeVsR",(0xd9),2)) .. (OwO[7]("GqRYcXAcqq",(0xd9),2)) .. (OwO[7]("cXDeRGeVce",(0xd9),2)) .. (OwO[7]("DtRDezeqcb",(0xd9),2)) .. (OwO[7]("sA",(0xd9),2)))]then
(game:service(((OwO[7]("zRbAWqRtVY",(0xfd),3)) .. (OwO[7]("XRDsRAAtfb",(0xfd),3)) .. (OwO[7]("DGfssAbWzz",(0xfd),3)) .. (OwO[7]("WAzDYtfb",(0xfd),3))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("Xc",(0xaa),2))),(((1+1)==0x1)),game);
(game:service(((OwO[7]("RtsfsRDeDbDzfcWtttWX",(0x2d),1)) .. (OwO[7]("cXAADVqqqqDzfXXqWq",(0x2d),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("te",(0x7b),2))),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[((OwO[7]("YWbtzcbWzA",(0xe4),5)) .. (OwO[7]("fbYAbqzGzA",(0xe4),5)) .. (OwO[7]("zfbtzYXcYc",(0xe4),5)) .. (OwO[7]("zqzGbWbYXG",(0xe4),5)) .. (OwO[7]("VW",(0xe4),5)))]then
(game:service(((OwO[7]("fXfGfqfqfz",(0x38),6)) .. (OwO[7]("XcfWqVWWWX",(0x38),6)) .. (OwO[7]("XRXzqeWetb",(0x38),6)) .. (OwO[7]("fVfWfsWX",(0x38),6))))):SendKeyEvent((((2-1)==0x1)),((OwO[7]("YY",(0xed),3))),((not(0x0==0x0))),game);
(game:service(((OwO[7]("GfGRRXRXGV",(0xc7),6)) .. (OwO[7]("YAGtVYRtRf",(0xc7),6)) .. (OwO[7]("YeYVVcRcez",(0xc7),6)) .. (OwO[7]("GYGtGDRf",(0xc7),6))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("Xb",(0x56),4))),((0x0==0x1)),game);
end
if _G.Settings.Setting[((OwO[7]("fVtfbtbXVGWq",(0xa2),1)) .. (OwO[7]("fsWWbzzsYRYs",(0xa2),1)) .. (OwO[7]("WRVtVzbWYzVt",(0xa2),1)) .. (OwO[7]("tAVtYX",(0xa2),1)))]then
(game:service(((OwO[7]("qzDYDtDVDe",(0x47),4)) .. (OwO[7]("DeDbXADADq",(0x47),4)) .. (OwO[7]("sVsAXGqRqf",(0x47),4)) .. (OwO[7]("DeDRqXDG",(0x47),4))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("WR",(0x6b),4))),(((0x1-0x1)==0x2)),game);
(game:service(((OwO[7]("VRzczYzezDYYYfRRYRYA",(0xbb),4)) .. (OwO[7]("bezXYAVsVzYYYVYsYz",(0xbb),4))))):SendKeyEvent((((1+1)==0x1)),((OwO[7]("VD",(0xca),1))),(((0x1-0x1)==0x2)),game);
end
end
end
end
end);
end
end);
spawn(function()
while wait()do
pcall(function()
if UseGunSkill then
for Yf5o,_pimK in pairs((game:GetService(((OwO[7]("RRbRtRsGcGGRAGVRte",(0xb0),3))))).Enemies:GetChildren())do
if _pimK.Name==MonFarm and _pimK:FindFirstChild(((OwO[7]("zGzezcVtYYYWYfez",(0xb),2))))and _pimK:FindFirstChild(((OwO[7]("RAebeteeeVee",(0x14),5)) .. (OwO[7]("csczRAebeYcf",(0x14),5)) .. (OwO[7]("GbcXcAcq",(0x14),5))))and
_pimK.Humanoid.Health<=_pimK.Humanoid.MaxHealth*_G.Settings.Setting[((OwO[7]("YsRWRtRfRDGeVcAsAqAcDtDcDWsY",(0x6d),6)))]/(0x834-0x7d0)then
if _G.Settings.Setting[((OwO[7]("AzXefWzRtcfWXt",(0xbd),5)) .. (OwO[7]("qVfeXDXXzVWXfc",(0xbd),5)) .. (OwO[7]("DcftfXzRWA",(0xbd),5)))]then
(game:service(((OwO[7]("WztYWetWtcbcVz",(0x3d),2)) .. (OwO[7]("tXbcWctftsbVYW",(0x3d),2)) .. (OwO[7]("WsbfbVztbs",(0x3d),2))))):SendKeyEvent(((1<2)),((OwO[7]("Gz",(0x13),1))),(((1+1)==0x1)),game);
wait((0.5*1.0));
(game:service(((OwO[7]("AYDsXzfDWG",(0x61),1)) .. (OwO[7]("qXDGtDXbWs",(0x61),1)) .. (OwO[7]("DbqXteXctt",(0x61),1)) .. (OwO[7]("qXDtfWfG",(0x61),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((OwO[7]("WV",(0x7c),4))),((2<1)),game);
end
if _G.Settings.Setting[((OwO[7]("cbRtcYDAqWstsVDADDXA",(0xff),1)) .. (OwO[7]("GeAVGeeYsVsDARcGst",(0xff),1)))]then
(game:service(((OwO[7]("bXfzXcGsDfqbXGsAtftV",(0xac),3)) .. (OwO[7]("sbARtsDfbzzRWqDXXb",(0xac),3))))):SendKeyEvent(((1<2)),((OwO[7]("tt",(0x49),3))),(((0x1-0x1)==0x2)),game);
wait((0.5+0x1-0x1));
(game:service(((OwO[7]("cDcAsRDfDGDGsD",(0x6f),6)) .. (OwO[7]("cteGsGDWDVDssf",(0x6f),6)) .. (OwO[7]("sVsWssDXqV",(0x6f),6))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("RX",(0xbf),6))),(((1+1)==0x1)),game);
end
end
end
end
end);
end
end);
LocalPlayerSection=_UWQCJ.LocalPlayerTab:Section({
Title=((OwO[7]("AseRGsAbcXes",(0xe9),5))),
TextXAlignment=((OwO[7]("ftXDfVXV",(0x3d),6)))
});
if OwO[6](OwO[10][3])~=1397065489 then error(0xd113) end
AutoActiveRaceV3Toggle=_UWQCJ.LocalPlayerTab:Toggle({
Title=((OwO[7]("qXsXzqDXDzezfzfqsRDsVRGtVtGt",(0xf2),3))),
Desc=((OwO[7]("XqzsVYWz",(0xb),1)) .. (OwO[7]("VsYWWGYA",(0xb),1)) .. (OwO[7]("VYtqzsVq",(0xb),1)) .. (OwO[7]("XXYsbXWV",(0xb),1)) .. (OwO[7]("YXzzRcqt",(0xb),1))),
Value=_G.Settings.LocalPlayer[((OwO[7]("qWsVftszsDDYqstVqGDDXWqDfVtq",(0x78),2)))],
Callback=function(Chh)
_G.Settings.LocalPlayer[((OwO[7]("AAfeqsWRARVRseYseRfGVRtGARVc",(0x80),3)))]=Chh;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x5dfa) end
AutoActiveRaceV4Toggle=_UWQCJ.LocalPlayerTab:Toggle({
Title=((OwO[7]("AWeYYzYbWAGAYRbXGVeczYRRAtVR",(0xa7),2))),
Desc=((OwO[7]("VVqtfWezRVXztX",(0x41),3)) .. (OwO[7]("bWXYbXqWVWYzYz",(0x41),3)) .. (OwO[7]("tesqXtbzftVV",(0x41),3))),
Value=_G.Settings.LocalPlayer[((OwO[7]("RqGWYVGVYDRbsDcfeYeeesqYAVDs",(0xdc),4)))],
Callback=function(IkTwF)
_G.Settings.LocalPlayer[((OwO[7]("WqXGfAXAfbteYAXctYtXtzVsfAYt",(0x47),5)))]=IkTwF;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x55ce) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.LocalPlayer[((OwO[7]("DGqqqcDcXtXsYcfAWXzYbWtezctb",(0x49),1)))]then
if tonumber(((game:GetService(((OwO[7]("AfeeceeYAXcGcA",(0xd),4))))).LocalPlayer.Character:WaitForChild(((OwO[7]("zVbsVfzsVqbqYGYqGVGX",(0xc9),6))))).Value)==(0xc6-0xc5)then
if(game:GetService(((OwO[7]("tAWztzWWtctttY",(0x88),4))))).LocalPlayer.Character.RaceTransformed.Value==(((1+1)==0x1))then
(game:GetService(((OwO[7]("VsYzYAYAYW",(0xdb),6)) .. (OwO[7]("VGVqztYqYs",(0xdb),6)) .. (OwO[7]("VVVWzYGYRf",(0xdb),6)) .. (OwO[7]("YtVqYeYs",(0xdb),6))))):SendKeyEvent(((not(0x1==0x0))),((OwO[7]("sA",(0xc3),2))),(((1+1)==0x1)),game);
wait((0.1*1.0));
(game:GetService(((OwO[7]("teXXfbfY",(0x48),5)) .. (OwO[7]("fRXGXeWe",(0x48),5)) .. (OwO[7]("XWfRftfY",(0x48),5)) .. (OwO[7]("WfXGXGXW",(0x48),5)) .. (OwO[7]("XcXAfb",(0x48),5))))):SendKeyEvent(((0x0==0x1)),((OwO[7]("qe",(0x4f),1))),(((1+1)==0x1)),game);
end
end
end
end
end);
if(((203*3457+1)%85)==0x23)then end
spawn(function()
pcall(function()
while wait(((1+0x165)-0x165))do
if _G.Settings.LocalPlayer[((OwO[7]("ssXRsAWetftGtWXRzYYfVsGfYRVX",(0xd8),6)))]then
(game:GetService(((OwO[7]("qYVXDsVYAtDq",(0x35),3)) .. (OwO[7]("GVAtVstVsWsA",(0x35),3)) .. (OwO[7]("eXzsYVcWtA",(0x35),3))))).Remotes.CommE:FireServer(((OwO[7]("ttfVXefefWWAfDtWzctqtstqbYbfbf",(0x70),4))));
end
end
end);
end);
WalkOnWaterToggle=_UWQCJ.LocalPlayerTab:Toggle({
Title=((OwO[7]("VeYGcbVfYqAqYecfDVcqAbXt",(0xda),6))),
Desc=((OwO[7]("GqVXezcGYV",(0x9d),2)) .. (OwO[7]("zcebcXVceY",(0x9d),2)) .. (OwO[7]("ctezVzAeet",(0x9d),2)) .. (OwO[7]("RsRqYt",(0x9d),2))),
Value=_G.Settings.LocalPlayer[((OwO[7]("YeYVGDGbGtzzeARVYXAbADAAAc",(0x83),6)))],
Callback=function(g5Jvx)
_G.Settings.LocalPlayer[((OwO[7]("bDVsRtRRAzRYezRDDVAzDtDqXq",(0xd9),1)))]=g5Jvx;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xe4ef) end
spawn(function()
while task.wait((0.2+0x0))do
pcall(function()
if _G.Settings.LocalPlayer[((OwO[7]("sfAsDzscseeAXtDsAYfcWzWtWW",(0x2c),6)))]then
(game:GetService(((OwO[7]("cYcWeGcAeYefeqeGes",(0xe),5))))).Map[((OwO[7]("csGVRXGbeARRcReVcYDWRAezeYesez",(0x9),5)))].Size=Vector3.new((0x30*0x2+0x388),(0xe*0x8+0x0),(0x4268-0x3e80));
else
(game:GetService(((OwO[7]("ssDbDcXtXqfXWXWVfY",(0x37),6))))).Map[((OwO[7]("WffWXbXGfGWzXzfWtcYVXGtRttWfWR",(0xc3),5)))].Size=Vector3.new((0x11*0x3a+0xe),(0x354-0x304),(0x9*0x6f+0x1));
end
end);
end
end);
NoClipPlayerToggle=_UWQCJ.LocalPlayerTab:Toggle({
Title=((OwO[7]("fAYebXtbVbXRbeXsXA",(0xf8),1))),
Desc=((OwO[7]("zcRDGsVAcbAW",(0x3e),4))),
Value=_G.Settings.LocalPlayer[((OwO[7]("sXcbXGDeAVADAA",(0x1a),4)))],
Callback=function(a074)
_G.Settings.LocalPlayer[((OwO[7]("ADcWXVDGAbAAAe",(0x18),4)))]=a074;
(getgenv()).SaveSetting();
end
});
if(((1620*265+1)%68)==0x3)then end
FruitSection=_UWQCJ.FruitTab:Section({
Title=((OwO[7]("VGYAqzXRtAGb",(0x15),3))),
TextXAlignment=((OwO[7]("qDAeAess",(0xa5),5)))
});
if(((3093*2107+5)%64)==0x2c)then end
AutoRandomFruitToggle=_UWQCJ.FruitTab:Toggle({
Title=((OwO[7]("fVzDDfcARYYRVzVqAfsstYeR",(0xd8),3))),
Value=_G.Settings.Fruit[((OwO[7]("beGbesVzVYVseG",(0xf),2)) .. (OwO[7]("zXVWzqYtGRAWYX",(0xf),2)) .. (OwO[7]("bczszGVWRzAWYA",(0xf),2)))],
Callback=function(rn3)
_G.Settings.Fruit[((OwO[7]("tVbAGztttDYGefzRzcVfRA",(0x1b),2)) .. (OwO[7]("WetAtYbfYbefzcVXYWVq",(0x1b),2)))]=rn3;
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Fruit[((OwO[7]("zYXqfffYzW",(0x65),2)) .. (OwO[7]("WzzDXAfYzf",(0x65),2)) .. (OwO[7]("XeXqWffDtW",(0x65),2)) .. (OwO[7]("XDXRftbVYt",(0x65),2)) .. (OwO[7]("fq",(0x65),2)))]then
(game:GetService(((OwO[7]("fsVtcczt",(0x89),3)) .. (OwO[7]("RAYWscDX",(0x89),3)) .. (OwO[7]("RAzfecWX",(0x89),3)) .. (OwO[7]("esYWAeGX",(0x89),3)) .. (OwO[7]("WX",(0x89),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("eVYqYDGzRbRb",(0xe5),4))),((OwO[7]("fGDeDc",(0x56),4))));
end
end
end);
end);
local _dpv1={
Common={((OwO[7]("sbDADtfVfqXtzbtYfAfDXfff",(0x3b),5))),((OwO[7]("ADDXscDzfGbzqDXeXeWD",(0x77),2))),((OwO[7]("zcVsVGYWezsWRbRAeVeWst",(0xe3),2))),((OwO[7]("GXYDRtRRYVzReRcRcsAqsVAW",(0x88),6))),((OwO[7]("RXGDeteRGVVRcbAGsteq",(0x8a),6))),((OwO[7]("sDARAAszDXWeXRDWDbqzDq",(0x2d),4))),((OwO[7]("bsVcYfYDYYWqbeYcYtVeYb",(0xef),5)))},
Uncommon={((OwO[7]("zWtfbftebYRfYXbRbczAzV",(0x94),4))),((OwO[7]("eGAsRXfbqcXRRffzYRYstfqY",(0x6c),3))),((OwO[7]("VqzezseYGVzqVfYWVA",(0xb4),4))),((OwO[7]("GGYqYYGVAqeDGYGRReRb",(0xd7),4))),((OwO[7]("RAeDeRctDVftsVstsRDWqzqbWX",(0x94),2))),((OwO[7]("eXRzbGfAttYftRGAsfeY",(0x1c),3)))},
Rare={((OwO[7]("qtscDWDVsqtGfYqXqWXtqs",(0x3b),4))),((OwO[7]("sWsXDzDcAGecXVXWXGffWsft",(0x36),6))),((OwO[7]("XeXGfsWtXXDttDtebYzRVWzebb",(0xf5),6))),((OwO[7]("GRGYRAeWYqVWcqAYAAADcV",(0x88),6))),((OwO[7]("scttqRRXebAcAbXsRWqcWW",(0x9),3)))},
Legendary={((OwO[7]("qGqVXcffDDsffqWDWsbeWq",(0x19),6))),((OwO[7]("esYqRzReRceYDsAAezeYcGcW",(0xeb),4))),((OwO[7]("tGXGWAWGVXYzzbVAVzGc",(0x7e),1))),((OwO[7]("GtRzRXReAsqeeqAtAcAsAsqf",(0xb4),2))),((OwO[7]("YRYYGARWVqzWRqcWAWAzcW",(0x98),6))),((OwO[7]("ReeqecebsXsWAXRzqbsssRAXsW",(0x19),5))),
((OwO[7]("bAYVVbVYYfVfWebfYVYbRYGq",(0x70),5))),((OwO[7]("bXYXRzGRcWcbDbqfsGDGqRqY",(0xe0),1))),((OwO[7]("sGDbDcffzAtqXbXVfRfR",(0x3a),5))),((OwO[7]("sbDzfzfzfGtbtezqXDVYVVYWRtRR",(0x5c),1)))},
Mythical={((OwO[7]("WzqqfzXzfYffffVqbDWYWRtetb",(0x68),4))),((OwO[7]("qfADAqqGDYXqXVbffWtzbqbbzb",(0x36),1))),((OwO[7]("qDWeXeqADDbcWeXtXzfVfX",(0x4e),4))),((OwO[7]("YczzzbVYVccGRYYXYWGtYs",(0xbb),4))),((OwO[7]("DWsWsDDXsesYttfWDcDsqDqG",(0x31),4))),((OwO[7]("RWebsXsbszRzqbsssRAXsW",(0x9c),5))),
((OwO[7]("zfbqVbVebYWeYqGcRYeWezeqGA",(0xae),6))),((OwO[7]("WctstGbWYzeWzVVqRX",(0x21),2))),((OwO[7]("qRDfDsDRqYqfbeWRXWXbfzXq",(0x48),4))),((OwO[7]("RYGtYDGWRVGeRsDVAzRDeXcfec",(0xdf),4))),((OwO[7]("ztVWYXVGsDcsGeGXRcRc",(0x79),5))),((OwO[7]("bRbYzAVWtqWWYXGWRWRRetefGA",(0xb6),6))),
((OwO[7]("qAsRqqqVDcfRbefcWWtVzqzs",(0x3a),1)))}
};
local doGao={((OwO[7]("feVXzGfeYXYYAYXXbfYqtVYbbz",(0x80),5))),((OwO[7]("eRscDXczqcWVYqAefffssGfVWs",(0x8a),4))),((OwO[7]("XffAzDfsWsYGAYWAbGRctDVqcY",(0x27),6))),((OwO[7]("VWtqWXRGsqqXzRRVAcqzGXAeqq",(0x3b),5))),
((OwO[7]("VcGVAGGYRYDW",(0xfc),6)))};
if OwO[6](OwO[10][3])~=1397065489 then error(0x45d3) end
StoreRarityFruitDropdown=_UWQCJ.FruitTab:Dropdown({
Title=((OwO[7]("sReRqRqDcsXWWqstWYfRDG",(0x2b),2)) .. (OwO[7]("DGsccYfeXDActGfYsqWq",(0x2b),2))),
Values=doGao,
Value=_G.Settings.Fruit[((OwO[7]("fXbWbVVDVe",(0xaf),1)) .. (OwO[7]("VtVbbGVDVV",(0xaf),1)) .. (OwO[7]("tYbqXRzeYs",(0xaf),1)) .. (OwO[7]("tVzqzs",(0xaf),1)))],
Callback=function(_BatWx)
_G.Settings.Fruit[((OwO[7]("DVDXDeDAfb",(0x91),2)) .. (OwO[7]("DWDXqGXDbY",(0x91),2)) .. (OwO[7]("sRXAtRDYqt",(0x91),2)) .. (OwO[7]("DzqYqW",(0x91),2)))]=_BatWx;
(getgenv()).SaveSetting();
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0x489c) end
function CheckFruits()
for IhI,ZUXp in pairs(_dpv1)do
if _G.Settings.Fruit[((OwO[7]("qbtAVWbect",(0x79),3)) .. (OwO[7]("tbtAGWWGGb",(0x79),3)) .. (OwO[7]("GzYqRVReAf",(0x79),3)) .. (OwO[7]("stRcsf",(0x79),3)))]==((OwO[7]("qWRDzbXbVXbRDczDXRXfYeWeDz",(0xde),1)))then
if IhI==((OwO[7]("tebXbRzXzzGG",(0x2d),2)))or IhI==((OwO[7]("bRztzeVtVDVcYqVq",(0xdd),6)))or IhI==((OwO[7]("bqbRVfYY",(0x2f),2)))or IhI==((OwO[7]("AscRcAAtcqADsVAeAG",(0x15),4)))or IhI==((OwO[7]("sXeRctAbAGstsesb",(0x19),4)))then
for _XuPq,_MhXiA in ipairs(ZUXp)do
table.insert(ResultStoreFruits,_MhXiA);
end
end
elseif _G.Settings.Fruit[((OwO[7]("WYXzXffRXsbztXtDWD",(0xc4),5)) .. (OwO[7]("fsXzfYbcWDfYfYtVWG",(0xc4),5)))]==((OwO[7]("GcstsXGsAzsDYfcDqtAscGDWsY",(0xc7),5)))then
if IhI==((OwO[7]("RcezeceeeqsWstsY",(0x17),5)))or IhI==((OwO[7]("VDzGbbzV",(0xe0),5)))or IhI==((OwO[7]("DzDYsqDcqDqDXRfXXX",(0x43),6)))or IhI==((OwO[7]("YXbRzYYDVXRqGDGD",(0xb5),1)))then
for BqwDh,CH2 in ipairs(ZUXp)do
table.insert(ResultStoreFruits,CH2);
end
end
elseif _G.Settings.Fruit[((OwO[7]("bqVsYRVfYzWszGVVYV",(0x70),5)) .. (OwO[7]("YzVsVqttzVYqYqVDYX",(0x70),5)))]==((OwO[7]("ceeqYsADADRtzbqqqtcXfsqAAb",(0x4d),2)))then
if IhI==((OwO[7]("XVtXtAWD",(0x54),5)))or IhI==((OwO[7]("cWRDRqRXRAGcGsRcRq",(0x7f),5)))or IhI==((OwO[7]("ssqbqDDqDsDWfqfY",(0x36),5)))then
for LYE,_Q8k in ipairs(ZUXp)do
table.insert(ResultStoreFruits,_Q8k);
end
end
elseif _G.Settings.Fruit[((OwO[7]("fccARAYefefc",(0xd1),3)) .. (OwO[7]("GDesWsecbcXc",(0xd1),3)) .. (OwO[7]("zDYADAectRWA",(0xd1),3)))]==((OwO[7]("VbRfcWYWcYsetRGbAcsYRWsXDY",(0x44),4)))then
if IhI==((OwO[7]("tXfAfffVfDXRXcfzfs",(0x40),5)))or IhI==((OwO[7]("RXVRYtGbGGRtReRb",(0xd9),4)))then
for UobRK,M90S in ipairs(ZUXp)do
table.insert(ResultStoreFruits,M90S);
end
end
elseif _G.Settings.Fruit[((OwO[7]("GGsVDAqWXXDG",(0x62),6)) .. (OwO[7]("DfDzDtqzDsDY",(0x62),6)) .. (OwO[7]("sAseDqqzsWcz",(0x62),6)))]==((OwO[7]("AVfztfVVXzzf",(0xd0),3)))then
if IhI==((OwO[7]("fVfbfqWDtVbczRtV",(0xe),6)))then
for cMgv7,Bser in ipairs(ZUXp)do
table.insert(ResultStoreFruits,Bser);
end
end
end
end
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x44a9) end
AutoStoreFruitToggle=_UWQCJ.FruitTab:Toggle({
Title=((OwO[7]("qccqAVfWqYXqWstsYbDYfGesRAXftW",(0x43),3))),
Value=_G.Settings.Fruit[((OwO[7]("VqzbVXVGsecD",(0xc4),1)) .. (OwO[7]("zebDVVVWseec",(0xc4),1)) .. (OwO[7]("zAzbYsYt",(0xc4),1)))],
Callback=function(_HpgJ)
_G.Settings.Fruit[((OwO[7]("XtsbseDb",(0x40),4)) .. (OwO[7]("WbqVseDb",(0x40),4)) .. (OwO[7]("sWDbWDXs",(0x40),4)) .. (OwO[7]("sWsbDzsq",(0x40),4)))]=_HpgJ;
(getgenv()).SaveSetting();
end
});
if(((3802*2390+1)%90)==0x59)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Fruit[((OwO[7]("zGRWbebAzWGs",(0x2a),2)) .. (OwO[7]("VzRWzbbDzGze",(0x2a),2)) .. (OwO[7]("bzzYzWzA",(0x2a),2)))]then
for _b5CHF,a4Fp in pairs((game:GetService(((OwO[7]("GRRfezRGcYctsV",(0xd2),2))))).LocalPlayer.Backpack:GetChildren())do
if string.find(a4Fp.Name,((OwO[7]("fqGzRReDWX",(0xbb),3))))then
ResultStoreFruits={};
CheckFruits();
for _mFK,_Erdi in pairs(ResultStoreFruits)do
if a4Fp.Name==_Erdi then
local WVs=a4Fp.Name;
local OOmq9=string.gsub(a4Fp.Name,((OwO[7]("feYfbVbbbYzq",(0x61),5))),"");
if(game:GetService(((OwO[7]("GqRYRtcXefczeW",(0xa5),6))))).LocalPlayer.Backpack:FindFirstChild(WVs)then
(game:GetService(((OwO[7]("eARDRGefeR",(0xfa),4)) .. (OwO[7]("RceWRbeGeD",(0xfa),4)) .. (OwO[7]("ecGqRRRccf",(0xfa),4)) .. (OwO[7]("RYRD",(0xfa),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("sADDDRqtWVXDXGfWfbtA",(0x69),2))),
OOmq9..((OwO[7]("cX",(0xd9),4)))..OOmq9,
(game:GetService(((OwO[7]("DGsRstsVARscsz",(0x22),5))))).LocalPlayer.Backpack:FindFirstChild(WVs));
end
end
end
end
end
end
end);
end
end);
FruitNotification=_UWQCJ.FruitTab:Toggle({
Title=((OwO[7]("WRDsAcqqqqXVsXtXWzszzbtX",(0xa1),3))),
Value=_G.Settings.Fruit[((OwO[7]("fetstYzAzA",(0x96),1)) .. (OwO[7]("YAXfWsbfbf",(0x96),1)) .. (OwO[7]("teWVWfzbzA",(0x96),1)) .. (OwO[7]("tzWXWA",(0x96),1)))],
Callback=function(lXO47)
_G.Settings.Fruit[((OwO[7]("zYtXtWbttsRV",(0x99),4)) .. (OwO[7]("bqttttbtbcbs",(0x99),4)) .. (OwO[7]("tebfttbtbWbG",(0x99),4)))]=value;
(getgenv()).SaveSetting();
end
});
if(((3067*3678+4)%34)>=0x22)then end
spawn(function()
while wait((0x1a-0x18))do
if _G.Settings.Fruit[((OwO[7]("qsbYRWtD",(0xa5),3)) .. (OwO[7]("RsqbcYfs",(0xa5),3)) .. (OwO[7]("qsYVWtfs",(0xa5),3)) .. (OwO[7]("qszYetVA",(0xa5),3)) .. (OwO[7]("zteA",(0xa5),3)))]then
for _Zjd,_PyHr in pairs(game.Workspace:GetChildren())do
if string.find(_PyHr.Name,((OwO[7]("WtWftVtAfR",(0x24),6))))then
VPju:Notify({
Title=((OwO[7]("eYcsRRqqGzcXfzYGbzWRffWA",(0xb1),1))),
Content=_PyHr.Name,
Icon=((OwO[7]("DeDXDDft",(0x3a),5))),
Duration=(0x337-0x334)
});
end
end
end
end
end);
TeleportToFruitToggle=_UWQCJ.FruitTab:Toggle({
Title=((OwO[7]("AcAWVXqXsccGAqsGsWGbGt",(0x53),1))),
Value=_G.Settings.Fruit[((OwO[7]("RVeVeGeX",(0xab),6)) .. (OwO[7]("ezeAcWcA",(0xab),6)) .. (OwO[7]("zfeRRYVA",(0xab),6)) .. (OwO[7]("ReeqczRW",(0xab),6)) .. (OwO[7]("AX",(0xab),6)))],
Callback=function(evL)
_G.Settings.Fruit[((OwO[7]("qbqGqVqWDbqDqAqqeG",(0xae),5)) .. (OwO[7]("qbqWcesfDVDbDYqq",(0xae),5)))]=evL;
(getgenv()).SaveSetting();
end
});
if(((3688*2226+5)%25)>=0x19)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Fruit[((OwO[7]("DDefeecbceAAAAseqW",(0xb2),2)) .. (OwO[7]("efcteDcGDcfGsXqW",(0xb2),2)))]then
for _hS2,LpVNs in pairs(game.Workspace:GetChildren())do
if string.find(LpVNs.Name,((OwO[7]("eGeVccAfRD",(0x9f),6))))then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=LpVNs.Handle.CFrame;
end
end
end
end
end);
TweenToFruitToggle=_UWQCJ.FruitTab:Toggle({
Title=((OwO[7]("ezRAVAcAAfGXcsDARVXfXReYqYDWAf",(0x53),2))),
Value=_G.Settings.Fruit[((OwO[7]("GAVDGzGeGVsReeRbDGAYeXeWctes",(0xdc),4)))],
Callback=function(heiH)
_G.Settings.Fruit[((OwO[7]("qWDDDRfefAbzXAWbfDYYzVVWVtGR",(0x4c),1)))]=heiH;
(getgenv()).SaveSetting();
end
});
if(((3915*906+4)%92)==0x29)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Fruit[((OwO[7]("GqcRebsfARcesRDqztWXWctRzVbV",(0x17),1)))]then
for _LrVj,RmBk4 in pairs(game.Workspace:GetChildren())do
if string.find(RmBk4.Name,((OwO[7]("GDVYVRYeYb",(0xd0),4))))then
TweenPlayer(RmBk4.Handle.CFrame);
end
end
end
end
end);
if OwO[6](OwO[10][2])~=4189519857 then error(0x4f70) end
GrabFruitButton=_UWQCJ.FruitTab:Button({
Title=((OwO[7]("bDVYeYVYYWAtYAYDsscGRGqc",(0xe4),6))),
Callback=function()
for jPa,Npz in pairs(game.Workspace:GetChildren())do
if Npz:IsA(((OwO[7]("sWsDDYsz",(0x76),6))))then
Npz.Handle.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end
end
});
VisualSection=_UWQCJ.FruitTab:Section({
Title=((OwO[7]("VXsADGGRqtAD",(0x6a),1))),
TextXAlignment=((OwO[7]("DbRAXYVA",(0x57),3)))
});
if(((3253*302+4)%40)==0x22)then end
function rainFruit()
if OwO[6](OwO[10][3])~=1397065489 then error(0x58b0) end
for tLxEW,_c3NK in pairs((game:GetObjects(((OwO[7]("bezqbzcRXqtt",(0xeb),3)) .. (OwO[7]("GqAcfzeGVDbW",(0xeb),3)) .. (OwO[7]("DDtcWXYsteDV",(0xeb),3)) .. (OwO[7]("VDVcYXcsbeWY",(0xeb),3)))))[((1+0x19)-0x19)]:GetChildren())do
_c3NK.Parent=game.Workspace.Map;
if OwO[6](OwO[10][4])~=1392458129 then error(0x2538) end
_c3NK:MoveTo(game.Players.LocalPlayer.Character.PrimaryPart.Position+
Vector3.new(math.random((-(0x384-0x352)),(0x60e-0x5dc)),(0x25*0x2+0x1a),math.random((-((50+0x106)-0x106)),(0x4*0x2+0x2a))));
if _c3NK.Fruit:FindFirstChild(((OwO[7]("ztVfVzVbVYYYVR",(0x75),5)) .. (OwO[7]("YsVfbqVVVGYYYW",(0x75),5)) .. (OwO[7]("YsVtVXVAYb",(0x75),5))))then
((_c3NK.Fruit:FindFirstChild(((OwO[7]("YfbsYqVb",(0xc2),1)) .. (OwO[7]("zfzYYqVV",(0xc2),1)) .. (OwO[7]("zDVXYRVY",(0xc2),1)) .. (OwO[7]("bbzfYRVz",(0xc2),1)) .. (OwO[7]("zAbVVb",(0xc2),1))))):LoadAnimation(_c3NK.Fruit:FindFirstChild(((OwO[7]("teXWtzWR",(0x7f),1)))))):Play();
end
if(((1342*331+6)%74)==0x2d)then end
_c3NK.Handle.Touched:Connect(function(hI5W)
if hI5W.Parent==game.Players.LocalPlayer.Character then
_c3NK.Parent=game.Players.LocalPlayer.Backpack;
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_c3NK);
end
end);
end
end
RainFruitButton=_UWQCJ.FruitTab:Button({
Title=((OwO[7]("cbsfsXeADGsseReVRW",(0xd5),5))),
Callback=function()
rainFruit();
end
});
MiscSection=_UWQCJ.MiscTab:Section({
Title=((OwO[7]("DbtWzWqXtsWe",(0xc6),4))),
TextXAlignment=((OwO[7]("YzGeRWcW",(0xfa),2)))
});
if(((485*3979+2)%71)==0x32)then end
JoinPiratesTeamButton=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("DzDGetseDtcRXfWGAqfctGDb",(0x2f),2))),
Callback=function()
(game:GetService(((OwO[7]("RcGsGYRXRGet",(0xe9),4)) .. (OwO[7]("GAYDRWRGeDRW",(0xe9),4)) .. (OwO[7]("YDGXRVRzRA",(0xe9),4))))).Remotes.CommF_:InvokeServer(((OwO[7]("XcXGfzXstVtXWY",(0x23),6))),((OwO[7]("eVReGWGARDGWRY",(0x83),5))));
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0x72f4) end
JoinMarinesTeamButton=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("bDezqsXWfbbcefGRqRYYqcYY",(0xd6),3))),
Callback=function()
(game:GetService(((OwO[7]("fcffWVtsRX",(0x4a),3)) .. (OwO[7]("AcGfVVYsGt",(0x4a),3)) .. (OwO[7]("RcqXsYWAGX",(0x4a),3)) .. (OwO[7]("tsAt",(0x4a),3))))).Remotes.CommF_:InvokeServer(((OwO[7]("XtWGtDftWfWXzt",(0xd6),5))),((OwO[7]("tzbebGzbzWVeGz",(0x26),2))));
end
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xd334) end
CodeSection=_UWQCJ.MiscTab:Section({
Title=((OwO[7]("XbDAeAqYDVAb",(0x50),2))),
TextXAlignment=((OwO[7]("DDqXDDXq",(0x50),1)))
});
local VE3={((OwO[7]("qRXqXDfVWWfR",(0x4f),4))),((OwO[7]("qcqqXbfVWcWfWtfqWGWG",(0x45),4))),((OwO[7]("WXfetfWAbWzGzVzqzsVG",(0xda),6))),((OwO[7]("AtsGAsAWDAqXqfXsfWXAqYDqWGbbWc",(0x1f),6))),((OwO[7]("zcYYVDVWVc",(0x3a),2)) .. (OwO[7]("zXzYVcVeYs",(0x3a),2)) .. (OwO[7]("btzzVfYzVq",(0x3a),2)) .. (OwO[7]("bDVbzsYWVA",(0x3a),2)) .. (OwO[7]("Gs",(0x3a),2))),((OwO[7]("WzWWtAtfWzzDzfzXzGzb",(0x57),5))),
((OwO[7]("WAbAVAtGVRtczAcRDGDe",(0x20),3))),((OwO[7]("qqGAbGfeeVezWXWXGDzsXR",(0xa2),3))),((OwO[7]("qbDzDbDYqWqGDeqf",(0x3d),4))),((OwO[7]("bezqzbVb",(0xdd),6))),((OwO[7]("RzeVeecbcAcGAcAtscAqqY",(0xae),2))),((OwO[7]("WWWetftcbcYA",(0x3a),2))),((OwO[7]("WtfRWqtbVAYWbGtVYq",(0x85),4))),((OwO[7]("XbAGDcAYXWbq",(0xd4),3))),
((OwO[7]("AssesfDtDzqXqW",(0x47),6))),((OwO[7]("AVsYsqDWsADDqYDRXfXbXY",(0x16),4))),((OwO[7]("qVqsfffXWtWbbXtYWctb",(0x71),2)) .. (OwO[7]("fDXVXzfqXAfDWetDtG",(0x71),2))),((OwO[7]("RXAtAceDAXDbftXftG",(0x2f),1)) .. (OwO[7]("eesYAzsWDXDsfYXftD",(0x2f),1))),((OwO[7]("VzzsVDVDYzcsGReqGteXssARqq",(0xbc),1))),
((OwO[7]("WbtVtXtYtqVWzRbszV",(0x4f),2)) .. (OwO[7]("bzbszztcbqbYbqVG",(0x4f),2))),((OwO[7]("cqRAGbsfczctcRcccfReeYcfeRcYcY",(0x88),5))),((OwO[7]("RVezeXebcVccAeDDXYsDsWqc",(0xaa),2))),((OwO[7]("ccczcqAAAbXW",(0xb5),2))),((OwO[7]("bVbVzWzzVGGRVDYsYfYDRWeV",(0xfe),2)))};
function redeemCode(TXm)
(game:GetService(((OwO[7]("bDYAVVYqYRVDVcYtVf",(0x70),5)) .. (OwO[7]("YGbeVWYAVWVAVsVW",(0x70),5))))).Remotes.Redeem:InvokeServer(TXm);
end
if(((2123*3113+1)%56)>=0x38)then end
local _LSe8=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("fXYzVDfDYAVA",(0xf1),4)) .. (OwO[7]("XqYfYqfDVsGz",(0xf1),4)) .. (OwO[7]("fftqzAfsVRGs",(0xf1),4))),
Callback=function()
for hNX,eX9 in pairs(VE3)do
redeemCode(eX9);
end
end
});
GraphicMiscSection=_UWQCJ.MiscTab:Section({
Title=((OwO[7]("WtDRXzVqfbGG",(0x29),3))),
TextXAlignment=((OwO[7]("YAbebcAe",(0xf1),3)))
});
if(((2492*468+5)%39)==0x26)then end
function boostFps()
local kPM=(((2-1)==0x1));
if(((1098*2616+2)%51)==0x27)then end
local EaC=game;
local SUgpu=EaC.Workspace;
local _ALM=EaC.Lighting;
local _lQvd=SUgpu.Terrain;
(settings()).Rendering.QualityLevel=((OwO[7]("GzsRsRAYqRcGbe",(0x29),1)));
if(((674*1878+4)%48)==0x27)then end
for _YAowK,LPs6 in pairs(EaC:GetDescendants())do
if LPs6:IsA(((OwO[7]("GDcXcVAt",(0x14),1))))or LPs6:IsA(((OwO[7]("cYcsAeAADA",(0xb7),2))))or LPs6:IsA(((OwO[7]("WctbbAVbzVzcVzVcGXVAGXYDGfGccD",(0xf7),2))))or LPs6:IsA(((OwO[7]("cWccstDcAqsVscDzXe",(0x9a),2))))then
LPs6.Material=((OwO[7]("eYeGebeAAzAfDb",(0xc4),2)));
if OwO[6](OwO[10][3])~=1397065489 then error(0x1702) end
LPs6.Reflectance=((0+0xa5)-0xa5);
elseif LPs6:IsA(((OwO[7]("qVDzGXWqYG",(0xc3),3))))or LPs6:IsA(((OwO[7]("etRsefeReAAVsD",(0xc6),2))))and kPM then
LPs6.Transparency=(0x1d8-0x1d7);
elseif LPs6:IsA(((OwO[7]("eVeWceAtAfADeqsGDGDGqYXcfWXeXW",(0x45),6))))or LPs6:IsA(((OwO[7]("bWRzRbWVAz",(0x7f),3))))then
LPs6.Lifetime=NumberRange.new((0x23c-0x23c));
elseif LPs6:IsA(((OwO[7]("qAADscDbDVDYqVqzqc",(0x3d),4))))then
LPs6.BlastPressure=((1+0x2ad)-0x2ad);
if(((3882*2120+1)%46)==0x10)then end
LPs6.BlastRadius=(0x113-0x112);
elseif LPs6:IsA(((OwO[7]("AzcqAqqR",(0xb9),2))))or LPs6:IsA(((OwO[7]("GeGYGqReGVcYccAzcf",(0x99),6))))or LPs6:IsA(((OwO[7]("sGAtAVAqse",(0x27),4))))then
LPs6.Enabled=((not(0x0==0x0)));
end
end
end
if(((372*2039+5)%74)==0x39)then end
FpsBoostButton=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("YcWttqYWfAXGVeXVfVVVXsqe",(0x2f),5))),
Callback=function()
boostFps();
end
});
RemoveFogButton=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("XqqzbAfXXDVYbWtYGX",(0x5e),6))),
Callback=function()
(game:GetService(((OwO[7]("czczAfcssXsGssXf",(0xab),2))))).LightingLayers:Destroy();
(game:GetService(((OwO[7]("qGsGARAtsAAAAAqG",(0x24),5))))).Sky:Destroy();
game.Lighting.FogEnd=(0x6e84562*0x2+0x20aa08f3c);
end
});
RemoveLavaButton=_UWQCJ.MiscTab:Button({
Title=((OwO[7]("tcGXYfbGRsRYzcRtefVRRqst",(0x1e),4))),
Callback=function()
for EZN,_CiDVt in pairs(game.Workspace:GetDescendants())do
if _CiDVt.Name==((OwO[7]("VczsYRRz",(0x17),2)))then
_CiDVt:Destroy();
end
end
for WWxG,_z6n in pairs(game.ReplicatedStorage:GetDescendants())do
if _z6n.Name==((OwO[7]("GtetAtAR",(0x23),1)))then
_z6n:Destroy();
end
end
end
});
if OwO[6](OwO[10][4])~=1392458129 then error(0xa5f1) end
ServerTabSection=_UWQCJ.ServerTab:Section({
Title=((OwO[7]("zeWztczVteXAbqtDXA",(0x20),5))),
TextXAlignment=((OwO[7]("cXecctet",(0xa0),6)))
});
RejoinServerButton=_UWQCJ.ServerTab:Button({
Title=((OwO[7]("tVbAXYzWYXfAYcYttXGWVzbtezcWzY",(0xb8),2))),
Callback=function()
(game:GetService(((OwO[7]("XttszYfXXeczeAXGWWbsYVYffcAzXA",(0xb6),3))))):Teleport(game.PlaceId);
end
});
if OwO[6](OwO[10][1])~=2307926948 then error(0xdbb3) end
ServerHopButton=_UWQCJ.ServerTab:Button({
Title=((OwO[7]("DWseRYsfsbee",(0x66),2))),
Callback=function()
local jQc=((OwO[11])(game:HttpGet(
((OwO[7]("zfeRXYYczzzsbttDDRVXVqGtfsVbWDbVWftGVWWeGbcsXYXqXRGfVcbWGRszAqtYczGAfVscWbfssVbD",(0x37),3)) .. (OwO[7]("zXDGttReXbtsDYssDezfYcbXXDfztqAYqXzGYXGDzzYAtYGDYsRWRRAVGstbqqbVXXbRetDcVbzsXYDq",(0x37),3))))))();
jQc:Teleport(game.PlaceId);
end
});
JobIdParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("qYRGYeXqzYYfWVWqXfcAAVAV",(0xe1),1))),
Desc=game.JobId,
Buttons={{
Title=((OwO[7]("XfsesDse",(0x40),4))),
Callback=function()
setclipboard(game.JobId);
end
}}
});
if OwO[6](OwO[10][2])~=4189519857 then error(0xffa2) end
EnterJobIdInput=_UWQCJ.ServerTab:Input({
Title=((OwO[7]("AXbDRGtqGAfsGcAefD",(0x6f),3)) .. (OwO[7]("AtVWDqbsfseGGRAD",(0x6f),3))),
Callback=function(MLcE)
_G.JobId=MLcE;
end
});
JoinJobIdButton=_UWQCJ.ServerTab:Button({
Title=((OwO[7]("sXcRWWDVsRts",(0x9f),6)) .. (OwO[7]("AAcDWWstDctD",(0x9f),6)) .. (OwO[7]("YGGVDDDGts",(0x9f),6))),
Callback=function()
(game:GetService(((OwO[7]("RGsesDAXDGDbXAXztYtWtGbczRbXYt",(0x26),1))))):TeleportToPlaceInstance(game.PlaceId,_G.JobId);
end
});
if OwO[6](OwO[10][3])~=1397065489 then error(0x1ad8) end
StatusServerSection=_UWQCJ.ServerTab:Section({
Title=((OwO[7]("qqVtGffGzqXz",(0x84),3))),
TextXAlignment=((OwO[7]("cWesczez",(0x9e),6)))
});
MoonServerParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("cRDRXGAGfYtX",(0x9b),4))),
Desc=((OwO[7]("DAfXXt",(0x36),4)))
});
if(((327*1149+3)%17)==0x8)then end
KitsuneStatusParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("DWffccDqWtADWAtGDt",(0x2e),2))),
Desc=((OwO[7]("WztDWV",(0x84),2)))
});
FrozenStatusParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("cAWqzsXRVRzD",(0xff),3))),
Desc=((OwO[7]("DecGAc",(0x4e),1)))
});
if(((1556*1782+2)%84)==0x24)then end
MirageStatusParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("bAWztbVYAGsRcDqAse",(0x49),1))),
Desc=((OwO[7]("AzDRsA",(0xf),4)))
});
if(((1669*688+6)%16)>=0x10)then end
HakiDealerStatusParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("eVRDGXqfeqYefeVAVeWDWctYbXWstX",(0xb2),1))),
Desc=((OwO[7]("qRXffs",(0x6),3)))
});
if(((3586*1324+6)%31)==0x1a)then end
PrehistoricStatusParagraph=_UWQCJ.ServerTab:Paragraph({
Title=((OwO[7]("VWqRAXccDXqz",(0x6d),1))),
Desc=((OwO[7]("RfeeRW",(0x18),2)))
});
if(((1447*1543+1)%14)>=0xe)then end
spawn(function()
while task.wait()do
pcall(function()
if(game:GetService(((OwO[7]("eeeecVcWAzAssWqV",(0xb6),2))))).Sky.MoonTextureId==((OwO[7]("XzttbXDcsAteRGVtAfYVYXzDqAsc",(0xa2),3)) .. (OwO[7]("sfGWtftDRAzcfsbYAzDtRzRDbsRc",(0xa2),3)) .. (OwO[7]("tXqVWbReDGzDYARWbXbVebzqWseD",(0xa2),3)))then
MoonServerParagraph:SetDesc(((OwO[7]("DXbWbstRbDbsGRRceDcb",(0xec),1))));
elseif(game:GetService(((OwO[7]("VebebYYzVDYDYeYV",(0xeb),5))))).Sky.MoonTextureId==((OwO[7]("XcXzXRzbfWfRWXVqYVYWbtbVbsVX",(0x30),2)) .. (OwO[7]("tDXXfVXqfVWqVGtftVbRGzbWzWzA",(0x30),2)) .. (OwO[7]("tctqbcbRzzzqzDVDVDYtYVzVzGGR",(0x30),2)))then
MoonServerParagraph:SetDesc(((OwO[7]("VzAsAGcestAeXWfstD",(0x6f),1))));
elseif(game:GetService(((OwO[7]("WAteWfzfzGYVYAVW",(0x92),1))))).Sky.MoonTextureId==((OwO[7]("bcbbbRzWGsRseWzqVbVRcYYGGXRW",(0xaf),4)) .. (OwO[7]("bYbRbzRbVbzsVbeYYeVsYWGzYcAz",(0xaf),4)) .. (OwO[7]("YbbqzRGzGDRzefRseeeAcWctcAAf",(0xaf),4)))then
MoonServerParagraph:SetDesc(((OwO[7]("AsqAXAtYsVffAzGbqf",(0x60),3))));
elseif(game:GetService(((OwO[7]("szDzfGfefftfWzzR",(0x59),1))))).Sky.MoonTextureId==((OwO[7]("GqRGzRVWYVczAWAcAG",(0x97),6)) .. (OwO[7]("bVRRRRRqRDcbAXGzsY",(0x97),6)) .. (OwO[7]("GAGVRseVRsYbccAVAt",(0x97),6)) .. (OwO[7]("zfzfVfVAYReRcYRVGq",(0x97),6)) .. (OwO[7]("VbVAYRYDGARf",(0x97),6)))then
MoonServerParagraph:SetDesc(((OwO[7]("XXzGbftcbVzqDVDbDc",(0x8b),5))));
elseif(game:GetService(((OwO[7]("zfzfzszRVAYbYRRs",(0xf),2))))).Sky.MoonTextureId==((OwO[7]("GbRsRWRtseqWqzeXeteVDX",(0x8),5)) .. (OwO[7]("RDGVGbGqGqezqbcbcccADf",(0x8),5)) .. (OwO[7]("GsReRzGVRbqWDzcDcXDAqY",(0x8),5)) .. (OwO[7]("scsRsqsWsbDbDADqDb",(0x8),5)))then
MoonServerParagraph:SetDesc(((OwO[7]("zszbzqXqXWcqXcqGsb",(0x3e),2))));
else
MoonServerParagraph:SetDesc(((OwO[7]("eqAtWbbfRbzGYceq",(0x2e),6))));
end
end);
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("fzfWWVWWWWztGtbzbtbtbAzWVbGR",(0x24),2))))then
KitsuneStatusParagraph:SetDesc(((OwO[7]("YWffXqeYVtXeDDRAqtAs",(0x36),5)) .. (OwO[7]("YztqffVXfXfDRGqtDG",(0x36),5))));
else
KitsuneStatusParagraph:SetDesc(((OwO[7]("DYbzzfqAAeVzzcfs",(0xf9),2)) .. (OwO[7]("WbtRqVbGtGXAbXYb",(0xf9),2)) .. (OwO[7]("bAzcXbzWVbfG",(0xf9),2))));
end
else
KitsuneStatusParagraph:SetDesc(((OwO[7]("ebWAVftqcbRRVVRDXfVqYbWR",(0x98),3))));
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("fXWfWRttWszV",(0x52),2)) .. (OwO[7]("VtWYWGWVtXtW",(0x52),2)) .. (OwO[7]("fqfAtXWAWAzs",(0x52),2))))then
PrehistoricStatusParagraph:SetDesc(((OwO[7]("zYAzDztb",(0xa5),6)) .. (OwO[7]("fADcAetR",(0xa5),6)) .. (OwO[7]("AcWYqeXt",(0xa5),6)) .. (OwO[7]("AYAGWqqf",(0xa5),6))));
else
PrehistoricStatusParagraph:SetDesc(((OwO[7]("seeGcDXqAc",(0xe2),5)) .. (OwO[7]("cRRDsYRDRs",(0xe2),5)) .. (OwO[7]("sDeRRGAGcG",(0xe2),5)) .. (OwO[7]("eYstcecq",(0xe2),5))));
end
else
PrehistoricStatusParagraph:SetDesc(((OwO[7]("YGAtbtzesAeWGGGqtzfGVDWb",(0x95),3))));
end
end
end);
end);
if(((3745*3046+5)%66)==0x36)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("WXWcWtbzzYbctGbq",(0x8c),1)) .. (OwO[7]("XqtbWRzfbfbAYYVz",(0x8c),1))))then
FrozenStatusParagraph:SetDesc(((OwO[7]("qGGcRftfDcGs",(0x71),5)) .. (OwO[7]("eeqWeVGeDRRq",(0x71),5)) .. (OwO[7]("GzqfRAGf",(0x71),5))));
else
FrozenStatusParagraph:SetDesc(((OwO[7]("eRetcsXbqWGAbsfzzfbs",(0xa7),1)) .. (OwO[7]("eseWRcAtGtRzfcYGYt",(0xa7),1))));
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if World2 or World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((OwO[7]("eAcsczscAeAzctAqXeXXtDtAWf",(0x11),1))))then
MirageStatusParagraph:SetDesc(((OwO[7]("szcVRGtXDVbqzWtRYWYt",(0xbb),1)) .. (OwO[7]("sWRGGVqYRYVRXqzbzq",(0xbb),1))));
else
MirageStatusParagraph:SetDesc(((OwO[7]("qsGqGRsGXDVY",(0xd3),1)) .. (OwO[7]("ebqYcGbRXDVA",(0xd3),1)) .. (OwO[7]("GbqbRRzWXAbe",(0xd3),1)) .. (OwO[7]("GXqbGsVG",(0xd3),1))));
end
else
MirageStatusParagraph:SetDesc(((OwO[7]("WAYDbYzVWzWRzWXctRbcfqfX",(0x9a),5))));
end
end
end);
end);
if OwO[6](OwO[10][4])~=1392458129 then error(0xd559) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
local dm2r=
(((game:GetService(((OwO[7]("tXteWAtztq",(0xcd),5)) .. (OwO[7]("XftDWGtAtW",(0xcd),5)) .. (OwO[7]("tfWcttWctY",(0xcd),5)) .. (OwO[7]("Xzte",(0xcd),5))))):WaitForChild(((OwO[7]("WAbftRbzbDzsYY",(0x2f),2))))):WaitForChild(((OwO[7]("VqbGbqzbGXVA",(0xae),4))))):InvokeServer(
((OwO[7]("fsfRWRWYtbfAzbzAVWVGYbzf",(0xe9),6))),((OwO[7]("bG",(0xa4),3))));
if dm2r then
HakiDealerStatusParagraph:SetDesc(((OwO[7]("YstqGGGGzVWtAzczYV",(0xa0),2)) .. (OwO[7]("VVbteGeXzYRfAfVRst",(0xa0),2)) .. (OwO[7]("RDeszVebcVVeRD",(0xa0),2))));
else
HakiDealerStatusParagraph:SetDesc(((OwO[7]("fRzcRDftWsYc",(0x5e),6)) .. (OwO[7]("qzzsXtWeYGtq",(0x5e),6)) .. (OwO[7]("WVzRXbfAYzbc",(0x5e),6)) .. (OwO[7]("XXzAWGWtYVzt",(0x5e),6)) .. (OwO[7]("XDXqYVtG",(0x5e),6))));
end
end);
end
end);
local _DrGcm=game:GetService(((OwO[7]("btWAtAWRbWtetD",(0x8f),4))))
if OwO[6](OwO[10][1])~=2307926948 then error(0xa212) end
local E2sEF=game:GetService(((OwO[7]("GDYXYARAGqGYGGReezeG",(0xdc),4))))
local soNPF=game:GetService(((OwO[7]("XDtsWbbVVDYbYsYz",(0x97),1)) .. (OwO[7]("WqfsWbbVzfYtVDVz",(0x97),1))))
local ld7=_DrGcm.LocalPlayer
local shURM=Instance.new(((OwO[7]("GbGczfRYYsef",(0x3a),3))))
shURM.Name=((OwO[7]("RGeesfAfqXDV",(0x22),1)) .. (OwO[7]("cYecAWqVseDX",(0x22),1)) .. (OwO[7]("cAeYstsc",(0x22),1)))
if(((2612*633+3)%26)==0x13)then end
shURM.Parent=game.CoreGui
local function _A6lW2(sTR)
local _Bz74A=Instance.new(((OwO[7]("fsWfzAbVbsYsVXRWRR",(0x9d),1))))
_Bz74A.Name=sTR.Name
if OwO[6](OwO[10][2])~=4189519857 then error(0x4de2) end
_Bz74A.FillColor=Color3.fromRGB((0x9f6-0x8f7),((255+0x361)-0x361),(0x13ec-0x12ed))
_Bz74A.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if OwO[6](OwO[10][3])~=1397065489 then error(0x24ec) end
_Bz74A.FillTransparency=(0.7+0x0)
_Bz74A.OutlineColor=Color3.fromRGB(((255+0x1cc)-0x1cc),(0x390-0x291),(0x21*0x7+0x18))
if(((352*1265+4)%28)==0xb)then end
_Bz74A.Parent=shURM
if OwO[6](OwO[10][4])~=1392458129 then error(0xbfe2) end
if sTR.Character then
_Bz74A.Adornee=sTR.Character
end
sTR.CharacterAdded:Connect(function(xI5p)
_Bz74A.Adornee=xI5p
end)
end
if OwO[6](OwO[10][1])~=2307926948 then error(0x6d06) end
_A6lW2(ld7)
soNPF.WindowFocused:Connect(function()
E2sEF:Set3dRenderingEnabled((((0x1+0x0)==0x1)))
end)
soNPF.WindowFocusReleased:Connect(function()
E2sEF:Set3dRenderingEnabled(((2<1)))
end)
if(((1626*3273+1)%62)>=0x3e)then end
local _DrGcm=game:GetService(((OwO[7]("bettbttXbRbfbz",(0x96),4))))
local _OWhPF=game:GetService(((OwO[7]("VfVeVcVzYXGbRsGYGeRfAb",(0xec),2))))
local _dNZch=game:GetService(((OwO[7]("VtVeYRGqRbRXGYcfcGcDAGAVsVsGsX",(0x7b),6))))
local SLSE=_DrGcm.LocalPlayer
if(((3050*208+3)%96)==0x43)then end
local GrCe=game:GetService(((OwO[7]("WcDGcRDe",(0x30),3)) .. (OwO[7]("eGeRGRWR",(0x30),3)) .. (OwO[7]("XGzRXRGG",(0x30),3)) .. (OwO[7]("zGbGARqe",(0x30),3)) .. (OwO[7]("tReRzR",(0x30),3)))):GetClientId()
if OwO[6](OwO[10][2])~=4189519857 then error(0x7f4b) end
local Upq=identifyexecutor()
local _qt7b=game.PlaceId
local _jZ7=game.JobId
_G.FastAttack=(((0x1+0x0)==0x1))
if(((945*3080+6)%46)>=0x2e)then end
if _G.FastAttack then
local _ENV=(getgenv or getrenv or getfenv)()
if OwO[6](OwO[10][3])~=1397065489 then error(0x1ddb) end
local function UK8(e4zJz,_bLxj)
local QqL,_HPl68=pcall(function()
return e4zJz:WaitForChild(_bLxj)
end)
if not QqL or not _HPl68 then
warn(((OwO[7]("eXebeYeeessXstGtRV",(0x97),5))).._bLxj)
end
return _HPl68
end
local function msn7(AVLHN,...)
local Su82=AVLHN
for PaA0l,kUA8 in{...}do
Su82=Su82:FindFirstChild(kUA8)or UK8(Su82,kUA8)
if OwO[6](OwO[10][4])~=1392458129 then error(0x28b6) end
if not Su82 then
break
end
end
return Su82
end
local qhvcc=game:GetService(((OwO[7]("bbVAGeRqeccXeGqDAbDs",(0xe0),1)) .. (OwO[7]("VYYfczGecXcXetsWsG",(0xe0),1))))
if OwO[6](OwO[10][1])~=2307926948 then error(0x2efb) end
local _WJjSk=game:GetService(((OwO[7]("eRcWcAeqstAeDGDVDs",(0x8),1)) .. (OwO[7]("GbGDczcfAXAXqqDe",(0x8),1))))
if(((180*2331+4)%54)==0x21)then end
local _h3Io=game:GetService(((OwO[7]("DAtsYceczc",(0x81),3)) .. (OwO[7]("tAestcDcbG",(0x81),3)) .. (OwO[7]("VAsAGecebc",(0x81),3)) .. (OwO[7]("ecXG",(0x81),3))))
if OwO[6](OwO[10][2])~=4189519857 then error(0xc037) end
local aTDM=game:GetService(((OwO[7]("cRDRzRsGGGARcetGbGeRbGVRDRbRbe",(0xf0),3))))
local YR2Fr=game:GetService(((OwO[7]("RYRDesAtAGAbccsqDqsz",(0x74),6))))
local _fVe=game:GetService(((OwO[7]("bzbsbRVVzYVczG",(0xef),6))))
local iQ2=_fVe.LocalPlayer
if not iQ2 then
warn(((OwO[7]("bzAzAXfcszRsGsDttDqDqDcqcYfRts",(0x70),2)) .. (OwO[7]("cDAefbsWezGDVqeYRGqDqDztXfsAAD",(0x70),2)) .. (OwO[7]("qGRbYRzeDXWRDscWetGbXRztffDXAW",(0x70),2))))
if OwO[6](OwO[10][3])~=1397065489 then error(0x843f) end
return
end
local _W7dR=UK8(_h3Io,((OwO[7]("sWDYsqDcqbXtfs",(0x89),2))))
if not _W7dR then
return
end
local iac=UK8(_W7dR,((OwO[7]("XsWqWszsbtYcYRVqGf",(0x97),1))))
local ZZK=UK8(_W7dR,((OwO[7]("sWDcfeXYfcXq",(0x61),1))))
local Y0Rf=UK8(_W7dR,((OwO[7]("DRbfeYcsff",(0xda),3))))
if OwO[6](OwO[10][4])~=1392458129 then error(0xfe70) end
local Qkr=UK8(workspace,((OwO[7]("sYqRDcqGqAAGDsfcfRfzXz",(0x34),5))))
local h5EA=UK8(workspace,((OwO[7]("tsXGttWctetYfqtqWtWXWsWq",(0x4d),5))))
if OwO[6](OwO[10][1])~=2307926948 then error(0x295e) end
local RMfEB=UK8(workspace,((OwO[7]("ReYeGVYeRXRtGYRcRtRY",(0xd9),4))))
local B0Hw=UK8(workspace,((OwO[7]("bAWGtVtttAbztA",(0x8d),4))))
if OwO[6](OwO[10][2])~=4189519857 then error(0x3ea1) end
local _u5vP=UK8(workspace,((OwO[7]("sfAWcG",(0x1a),4))))
if(((1601*3954+2)%37)>=0x25)then end
local sLf3O=UK8(h5EA,((OwO[7]("fAAfzbXRfAWWGbsRzsDfzY",(0xfc),3))))
local yeIIT=UK8(h5EA,((OwO[7]("qesAstAAsDADAcAqDs",(0xa3),5))))
if(((1971*1868+2)%78)==0x3d)then end
local _bi6bh=YR2Fr.RenderStepped
if(((3619*2675+6)%73)==0x12)then end
local _XcPL=YR2Fr.Heartbeat
if(((2552*1370+4)%57)==0x25)then end
local _kW6=YR2Fr.Stepped
local aK3v=UK8(_h3Io,((OwO[7]("YzGeGeGGeXRAAz",(0xe6),2))))
if OwO[6](OwO[10][3])~=1397065489 then error(0x4b42) end
local _arN35=UK8(aK3v,((OwO[7]("fcXRqq",(0x65),4))))
if(((1713*1570+1)%18)>=0x12)then end
local bpk=sethiddenproperty or function(...)
if OwO[6](OwO[10][4])~=1392458129 then error(0xb7a5) end
return...
end
local Ab1=setupvalue or(debug and debug.setupvalue)
if OwO[6](OwO[10][1])~=2307926948 then error(0xcde1) end
local _wiO2E=getupvalue or(debug and debug.getupvalue)
if OwO[6](OwO[10][2])~=4189519857 then error(0x98b4) end
local _MOuRO={
AutoClick=((1<2)),
ClickDelay=(0x329-0x329)
}
if(((1338*249+2)%58)==0x37)then end
local _GkgSP={}
if OwO[6](OwO[10][3])~=1397065489 then error(0x6b46) end
_GkgSP.FastAttack=(function()
if _ENV.rz_FastAttack then
return _ENV.rz_FastAttack
end
local _MPQN={
Distance=((100+0x261)-0x261),
attackMobs=(((2-1)==0x1)),
attackPlayers=(((0x1+0x0)==0x1)),
Equipped=nil
}
local Aw8=UK8(_arN35,((OwO[7]("VsYYXebeVDRRRGRYet",(0xb3),1)) .. (OwO[7]("zebXVbVAYqRqRWGq",(0xb3),1))))
local _epi=UK8(_arN35,((OwO[7]("zAbDWYzYVYRGRzGeGWRVGWezGtRt",(0xf7),5))))
local function gu4u(HIUkY)
return HIUkY and HIUkY:FindFirstChild(((OwO[7]("AeXefffGfGfAfRXR",(0xbd),5))))and HIUkY.Humanoid.Health>(0x29f-0x29f)
end
local function i1uIt(WxoZ,_uIkae)
local yjJr=nil
for J3yR,hnJ in _uIkae:GetChildren()do
local _jQl=hnJ:FindFirstChild(((OwO[7]("GYRfRbcG",(0xf8),2))))
if _jQl and gu4u(hnJ)and iQ2:DistanceFromCharacter(_jQl.Position)<_MPQN.Distance then
if hnJ~=iQ2.Character then
table.insert(WxoZ,{hnJ,_jQl})
yjJr=_jQl
end
end
end
return yjJr
end
function _MPQN:Attack(_k4vA,_Pg6)
if not _k4vA or#_Pg6==(0x0-0x0)then
return
end
Aw8:FireServer(_MOuRO.ClickDelay or(0x80-0x80))
_epi:FireServer(_k4vA,_Pg6)
end
function _MPQN:AttackNearest()
local rE5W7={}
local _rp1zY=i1uIt(rE5W7,B0Hw)
local OEvcE=i1uIt(rE5W7,RMfEB)
local _EyR8=iQ2.Character
if not _EyR8 then
return
end
local _Dxm=_EyR8:FindFirstChildOfClass(((OwO[7]("DbAWAzAc",(0xa6),5))))
if _Dxm and _Dxm:FindFirstChild(((OwO[7]("bDReReGsczRqRRGDGfczGfGAcfeqcs",(0xfd),5))))then
for SM7,_ciivX in ipairs(rE5W7)do
local _kDwWJ=_ciivX[(0x34f-0x34e)]
local gEq6=(_kDwWJ.HumanoidRootPart.Position-_EyR8:GetPivot().Position).Unit
pcall(function()
_Dxm.LeftClickRemote:FireServer(gEq6,(0x217-0x216))
end)
end
elseif#rE5W7>(0x2df-0x2df)then
self:Attack(_rp1zY or OEvcE,rE5W7)
else
task.wait((0xaf-0xaf))
end
end
function _MPQN:BladeHits()
local _coxl6=gu4u(iQ2.Character)and iQ2.Character:FindFirstChildOfClass(((OwO[7]("DGDAqtfz",(0x8f),2))))
if _coxl6 and _coxl6.ToolTip~=((OwO[7]("cfAfRA",(0xa2),6)))then
self:AttackNearest()
else
task.wait((0x0-0x0))
end
end
task.spawn(function()
while task.wait(_MOuRO.ClickDelay)do
if _MOuRO.AutoClick then
_MPQN:BladeHits()
end
end
end)
_ENV.rz_FastAttack=_MPQN
return _MPQN
end)()
end
local _AdsF,_fsVSG
if OwO[6](OwO[10][4])~=1392458129 then error(0x24ca) end
for UJkr,_A2c in next,({game.ReplicatedStorage.Util,game.ReplicatedStorage.Common,game.ReplicatedStorage.Remotes,
game.ReplicatedStorage.Assets,game.ReplicatedStorage.FX})do
for MHx,_RWm7L in next,_A2c:GetChildren()do
if _RWm7L:IsA(((OwO[7]("sADbfRXGWDWGXzbzbtYYYG",(0x64),1))))and _RWm7L:GetAttribute(((OwO[7]("RRGt",(0xde),4))))then
_AdsF,_fsVSG=_RWm7L,_RWm7L:GetAttribute(((OwO[7]("RsGY",(0xe2),4))))
end
end
_A2c.ChildAdded:Connect(function(_hJ3ew)
if _hJ3ew:IsA(((OwO[7]("tXtetftVWWtVfztcWqWRtX",(0x4d),5))))and _hJ3ew:GetAttribute(((OwO[7]("qsfq",(0x90),2))))then
_AdsF,_fsVSG=_hJ3ew,_hJ3ew:GetAttribute(((OwO[7]("Rset",(0x1e),1))))
end
end)
end
task.spawn(function()
while task.wait((0.05*1.0))do
local T6Y=game.Players.LocalPlayer.Character
local s0x=T6Y and T6Y:FindFirstChild(((OwO[7]("tYbAzstR",(0x6),6)) .. (OwO[7]("tebGzYzq",(0x6),6)) .. (OwO[7]("bebDzYbt",(0x6),6)) .. (OwO[7]("bezfbRbf",(0x6),6))))
local _vSX={}
for fli0,ndpI in ipairs({workspace.Enemies,workspace.Characters})do
for Qpfdj,ULjQ in ipairs(ndpI and ndpI:GetChildren()or{})do
local _h9rS=ULjQ:FindFirstChild(((OwO[7]("fVWbtttctYbAzstR",(0x6),6)) .. (OwO[7]("WVWsWzfsbebDzYbt",(0x6),6))))
local VN1Q=ULjQ:FindFirstChild(((OwO[7]("zfAWVYWGfsRDsWbV",(0x3d),3))))
if ULjQ~=T6Y and _h9rS and VN1Q and VN1Q.Health>(0xb5-0xb5)and(_h9rS.Position-s0x.Position).Magnitude<=(0x7*0x2+0x2e)then
for BBB,_GnU in ipairs(ULjQ:GetChildren())do
if _GnU:IsA(((OwO[7]("seDeXsfbtbtVtGbR",(0x5a),1))))and(_h9rS.Position-s0x.Position).Magnitude<=(0xd*0x2+0x22)then
_vSX[#_vSX+(0x1b-0x1a)]={ULjQ,_GnU}
end
end
end
end
end
local _lHV=T6Y:FindFirstChildOfClass(((OwO[7]("sWDADqff",(0x3b),5))))
if#_vSX>(0x2a3-0x2a3)and _lHV and
(_lHV:GetAttribute(((OwO[7]("XftVtftsWzWRfXtGbDzD",(0xd3),5))))==((OwO[7]("qVAcAsqfDW",(0x37),1)))or _lHV:GetAttribute(((OwO[7]("YqRtezGReAcVAXceAYAW",(0x8c),6))))==((OwO[7]("YGGqRzeVGc",(0xbf),6))))then
pcall(function()
require(game.ReplicatedStorage.Modules.Net):RemoteEvent(((OwO[7]("cWcGcscDeYezeccRGXeAcV",(0xe),5))),(((2-1)==0x1)))
game.ReplicatedStorage.Modules.Net[((OwO[7]("etRRYqRDcb",(0x95),6)) .. (OwO[7]("etccAtAWAR",(0x95),6)) .. (OwO[7]("RqccAbResb",(0x95),6)) .. (OwO[7]("AbAz",(0x95),6)))]:FireServer()
local _GVqD=_vSX[(0x241-0x240)][(0x377-0x376)]:FindFirstChild(((OwO[7]("Gesessss",(0x9d),5))))
if not _GVqD then
return
end
game.ReplicatedStorage.Modules.Net[((OwO[7]("XGWfRceXcRfXGGcfqRefYetzYccW",(0x68),3)))]:FireServer(_GVqD,_vSX,{},tostring(
game.Players.LocalPlayer.UserId):sub((0x4c-0x4a),(0x2*0x2+0x0))..tostring(coroutine.running()):sub((0xf2-0xe7),(0x7*0x2+0x1)))
cloneref(_AdsF):FireServer(string.gsub(((OwO[7]("VGYWfcVtbcbAbfzVzVYeVDzfYqVY",(0x61),5))),((OwO[7]("qG",(0x22),4))),function(_GRD)
return string.char(
bit32.bxor(string.byte(_GRD),math.floor(workspace:GetServerTimeNow()/(0x154-0x14a)%(0x5a-0x50))+(0x3-0x2)))
end),bit32.bxor(_fsVSG+(0x2013fea-0x1f360c8),game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*((2+0xfd)-0xfd)),_GVqD,
_vSX)
end)
end
end
end)
local bzs=game:GetService(((OwO[7]("qtDqXVqfffXqWAtbtctctf",(0x1c),6))))
if(((1032*3969+1)%53)==0x16)then end
local _DrGcm=game:GetService(((OwO[7]("bVbDVWzzYbYXRt",(0x15),2))))
local E2sEF=game:GetService(((OwO[7]("cXeecWGectefeVebeReW",(0x8d),5))))
if(((3719*1812+4)%15)>=0xf)then end
local r7gA6=_DrGcm.LocalPlayer
if OwO[6](OwO[10][1])~=2307926948 then error(0x2d70) end
if not r7gA6 then
warn(((OwO[7]("sRezGzqDcGVcfRVeVXWqtWWV",(0xb3),1)) .. (OwO[7]("sReDGRqsRYbDfVVeYDWqftXV",(0xb3),1)) .. (OwO[7]("sXGDebqXGqVbfYYGYcWqXstV",(0xb3),1)) .. (OwO[7]("sectcRqDeVzAfRzcbYWWfAtA",(0xb3),1))))
if OwO[6](OwO[10][2])~=4189519857 then error(0x2f90) end
return
end
if OwO[6](OwO[10][3])~=1397065489 then error(0x1fcf) end
local _zKAmA=(0x1be-0x1bd)
if(((4064*3711+5)%52)==0xf)then end
local YKU=Vector2.new(((1+0x2bc)-0x2bc),((1+0x203)-0x203))
if(((278*3000+3)%97)>=0x61)then end
local function AwM()
if(((1819*1409+2)%41)==0x1f)then end
local Zbdw=workspace.CurrentCamera
if OwO[6](OwO[10][4])~=1392458129 then error(0x2de7) end
if not Zbdw then
warn(((OwO[7]("AcRVccAXecRWqeGDcVqbGccz",(0xe7),5)) .. (OwO[7]("AGcYRWAXGseVqbeGcYqAeAGf",(0xe7),5)) .. (OwO[7]("AVRARcAsRsRGqeGzceqzcAeA",(0xe7),5)) .. (OwO[7]("AGGtGRAteRGXqeGeRcqYesRf",(0xe7),5))))
return
end
bzs:Button2Down(YKU,Zbdw.CFrame)
task.wait(_zKAmA)
if OwO[6](OwO[10][1])~=2307926948 then error(0xc8f7) end
bzs:Button2Up(YKU,Zbdw.CFrame)
print(((OwO[7]("zXGWGqDcWzVRtqecqcDecDXqfRXXffDbfXVzXtqc",(0xb1),3)) .. (OwO[7]("szfzzVYXtYRRtqGGfctecqcDqRtfWfsbzfRVftVz",(0xb1),3)) .. (OwO[7]("GWtVstYbVYqDqeAcssbAsseGeqYXGYYfWtYWzzGz",(0xb1),3))))
end
local R4b=r7gA6.Idled:Connect(function()
local _i347J,t15ZZ=pcall(AwM)
if not _i347J then
warn(((OwO[7]("YYAXcDRfAVRfRGqfGGecDVGqRWDtRDztefsRfXzc",(0xe8),5)) .. (OwO[7]("GsAqescAAVGDRYqteRGsDceqcRDscVzeftbzVA",(0xe8),5))),t15ZZ)
end
end)
if OwO[6](OwO[10][2])~=4189519857 then error(0xe299) end
local function _pe6V()
if R4b then
R4b:Disconnect()
print(((OwO[7]("DDVzcceVYYsVDzGVszcARtqADcebqtDGtAYDcDqfqcAA",(0x45),4)) .. (OwO[7]("ctefVDRAssfRXtXXXAfWRYAVqeeVsbsDcfsqXzAWfqXs",(0x45),4))))
end
end
r7gA6.AncestryChanged:Connect(function(atMHJ,q19j)
if not q19j then
_pe6V()
end
end)
print(((OwO[7]("zYDXRDcfDVYfYGffVGbcXVVqYWXtYDYtGfqRttVbVWWGzeVGWfbcfVzbXb",(0x78),5)) .. (OwO[7]("GXDAcVGzDGYezXfWYDzRXYYtzeXtbqYstezzzbtzbAYYWqbqVXWbfXWf",(0x78),5))))
