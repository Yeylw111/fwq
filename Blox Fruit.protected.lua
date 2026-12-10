--[[ This file is protected by ylw ]]
local Le={}
Le[1],Le[2],Le[3]=string.byte,string.char,table.concat
Le[4]=(function()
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
Le[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Le[1](s,i))%0x100000000 end
return h%0x100000000
end
Le[5]={}
do local t="zstfWYRDbAeVXcGq" for i=1,#t do Le[5][Le[1](t,i)]=i-1 end end
Le[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Le[2](Le[4](Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Le[2]((Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Le[4](Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)],(k*j)%256) o[j]=Le[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Le[2]((Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Le[2](Le[4](Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Le[5][Le[1](s,i*2-1)]*16+Le[5][Le[1](s,i*2)] o[j]=Le[2]((255-((e-(k+j*9)%256))%256)) end
end
return Le[3](o)
end
Le[9]=function(_jk,dG,...)
local DYH={}
local var=0
local _IT={...}
local _uf=1
while _uf<=#_jk do
local Jl=_jk[_uf]
if Jl==12 then _uf=_uf+1 var=var+1 DYH[var]=dG[_jk[_uf]]
elseif Jl==4 then _uf=_uf+1 var=var+1 DYH[var]=_IT[_jk[_uf]]
elseif Jl==6 then var=var-1 DYH[var]=DYH[var]+DYH[var+1]
elseif Jl==2 then var=var-1 DYH[var]=DYH[var]-DYH[var+1]
elseif Jl==10 then var=var-1 DYH[var]=DYH[var]*DYH[var+1]
elseif Jl==9 then var=var-1 DYH[var]=DYH[var]/DYH[var+1]
elseif Jl==3 then var=var-1 DYH[var]=DYH[var]%DYH[var+1]
elseif Jl==5 then var=var-1 DYH[var]=DYH[var]//DYH[var+1]
elseif Jl==11 then var=var-1 DYH[var]=DYH[var]^DYH[var+1]
elseif Jl==1 then var=var-1 DYH[var]=DYH[var]..DYH[var+1]
elseif Jl==19 then var=var-1 DYH[var]=DYH[var]==DYH[var+1]
elseif Jl==7 then var=var-1 DYH[var]=DYH[var]~=DYH[var+1]
elseif Jl==15 then var=var-1 DYH[var]=DYH[var]<DYH[var+1]
elseif Jl==16 then var=var-1 DYH[var]=DYH[var]<=DYH[var+1]
elseif Jl==18 then var=var-1 DYH[var]=DYH[var]>DYH[var+1]
elseif Jl==8 then var=var-1 DYH[var]=DYH[var]>=DYH[var+1]
elseif Jl==13 then DYH[var]=-DYH[var]
elseif Jl==14 then DYH[var]=not DYH[var]
elseif Jl==17 then DYH[var]=#DYH[var]
end
_uf=_uf+1
end
return DYH[var]
end
do
local ok3,b=pcall(function() return Le[1]("A",1)==65 and Le[2](66)=="B" and Le[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcf60) end
end
Le[10]={"15ef0de815bd","307ccd25849536d9e889ea0","9c3edb1d48090","bb7a196dfe6feea6b173c3150b7d"}
if Le[6](Le[10][1])~=1352694202 or Le[6](Le[10][2])~=2028994907 or Le[6](Le[10][3])~=3391097834 or Le[6](Le[10][4])~=1624958794 then error(0x4c68) end
Le[11]=loadstring or load
local SiK=(Le[11])(game:HttpGet(((Le[7]("XseAecARbVAYDADcRbReRfAfWsWGfWRGRYYszqzAqXqfqR",(0x56),6)) .. (Le[7]("VtGXGYceXqXRVcRGDzYeRYRbbAWtfDfeRRsDsWsWqXqAGq",(0x56),6)) .. (Le[7]("VzefAGcVAtbGbcDbecRYRsRzWVbzfffAfftRseWeqczsqA",(0x56),6)))))()
if Le[6](Le[10][1])~=1352694202 then error(0x689e) end
local mDe=SiK:CreateWindow({
Title=((Le[7]("XDVWDWVfeqeWbW",(0x31),2))),
Icon=((Le[7]("sVzbGcGD",(0x61),1))),
Author=((Le[7]("scsqzAYAqDzY",(0x5f),6))),
Folder=((Le[7]("ADYqcsVeDfVbff",(0xf7),3))),
Background=((Le[7]("WGbttqeRfGfDWesDsGADeeqRVGXRYGYtYVGfbVfDtGzDRGDYDeGRtGVRXeqRtqeRbqGRRGftAeVfbqRDWqqDcG",(0x58),3)) .. (Le[7]("zRqGXDbebfAVYfYVqfcVAfqVYfAVfffVGfRczRqGRRqGzRqqXRAGDYDGeRRGqRYGbtqGYRDGXRWeYDWGeRzG",(0x58),3))),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x193)-0x193),(0x730-0x564)),
Transparency=(0.0*1.0),
Theme=((Le[7]("XDcqGVcq",(0x78),4))),
SideBarWidth=((200+0x277)-0x277),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((1885*539+4)%18)>=0x12)then end
local YmV=mDe.UIElements.Main
if Le[6](Le[10][2])~=2028994907 then error(0xb4e1) end
if YmV then
local _y3aA=Instance.new(((Le[7]("eVAXbqbfDbAzAsDX",(0xc9),6))))
if(((4049*2858+2)%66)==0x41)then end
_y3aA.Name=((Le[7]("VfeWADbVbzAbDcRWRWbY",(0xbf),6)))
if(((3518*90+3)%60)==0x2e)then end
_y3aA.Thickness=(1.5+0x0)
_y3aA.Color=Color3.fromRGB(((60+0x1a0)-0x1a0),(0x21*0x2+0x54),((255+0x5a)-0x5a))
if(((648*3337+6)%95)>=0x5f)then end
_y3aA.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local HNRdk=Instance.new(((Le[7]("XsVzeAXqVAVDVDeGVtVf",(0x8f),4))))
HNRdk.Name=((Le[7]("YfDbRtDqYeYtWtWtWzWAWsWR",(0x87),5)))
if Le[6](Le[10][3])~=3391097834 then error(0xe95d) end
HNRdk.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x216-0x216),Color3.fromRGB((0x301-0x239),(0x2*0x75+0x1),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x2a*0x2+0x24),(0x4e*0x2+0x22),((255+0x201)-0x201))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xe*0x2+0xc),((130+0x328)-0x328),(0x22*0x2+0xbb))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x26c-0x258),(0x15e-0x118),(0x5d*0x2+0xe))),
ColorSequenceKeypoint.new((0x21f-0x21e),Color3.fromRGB((0x6*0x1+0x2),(0x9*0x2+0x2),(0x26*0x1+0x16)))
})
HNRdk.Enabled=(((2-1)==0x1))
HNRdk.Offset=Vector2.new((0x1f5-0x1f5),(0x17a-0x17a))
_y3aA.Parent=YmV
if Le[6](Le[10][4])~=1624958794 then error(0xa073) end
HNRdk.Parent=_y3aA
if(((1446*3373+3)%36)==0x1c)then end
task.spawn(function()
local U100=(0xa*0x2+0x14)
while YmV and YmV.Parent do
task.wait((0.01*1.0))
HNRdk.Rotation=(HNRdk.Rotation+U100*(0.1+0x1-0x1))%(0x3a2-0x23a)
end
end)
end
if(((2823*4056+4)%61)==0x1c)then end
mDe:EditOpenButton({
Title=((Le[7]("VGAeRYDqzRRetY",(0xe5),1))),
Icon="",
CornerRadius=UDim.new((0xf2-0xf2),(0x89-0x79)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x16*0x2+0x9c),((235+0x6e)-0x6e),((255+0x351)-0x351))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x9*0x2+0x48),((170+0x32)-0x32),((255+0x44)-0x44))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xb*0x2+0x8),(0x294-0x226),(0x5f*0x2+0x41))),
ColorSequenceKeypoint.new((0xd-0xc),Color3.fromRGB((0x3*0x2+0x4),(0x7*0x4+0x2),(0x21*0x2+0xe)))
}),
Draggable=((not(0x1==0x0))),
})
mDe:Tag({
Title=((Le[7]("DVsWteRGfssG",(0x66),4)) .. (Le[7]("DefWftRVtqft",(0x66),4)) .. (Le[7]("DVWbWfRczqtY",(0x66),4))),
Color=Color3.fromHex(((Le[7]("eeXeVecWezcGeG",(0xc3),5))))
})
mDe:Tag({
Title=((Le[7]("zAtGtXfzcfqWsVsAzbzG",(0x34),4))),
Color=Color3.fromHex(((Le[7]("XfbftWRWeWGWDt",(0x40),3))))
})
if(((329*2231+1)%82)==0x4d)then end
mDe:Tag({
Title=((Le[7]("WAsXGcfecAcbtXcbqttzXAGsRtWf",(0x97),4)))..os.date(((Le[7]("teRzWqzRWYfWqqte",(0x47),6)))),
Color=Color3.fromHex(((Le[7]("WXWWGXYWDVffRe",(0x58),3))))
})
if Le[6](Le[10][1])~=1352694202 then error(0xa674) end
if setfpscap then
setfpscap((0x385-0x321))
else
end
local orTAr={
MainDivider=mDe:Divider(),
MainTab=mDe:Tab({
Title=((Le[7]("DVAzfcAbbYttYbfXzRtcYfGc",(0xca),6))),
}),
OthersTab=mDe:Tab({
Title=((Le[7]("qXADXfGXVGAW",(0xe4),4))),
}),
ItemsTab=mDe:Tab({
Title=((Le[7]("zeDfeGqsVteq",(0xe0),1))),
}),
SettingsTab=mDe:Tab({
Title=((Le[7]("qDbXAVXqARbz",(0x8e),5))),
}),
PlayerDivider=mDe:Divider(),
LocalPlayerTab=mDe:Tab({
Title=((Le[7]("bfqqcDRGfRsf",(0x57),1))),
}),
StatsTab=mDe:Tab({
Title=((Le[7]("XtYGsGAYqfYe",(0x24),3))),
}),
SeaDivider=mDe:Divider(),
SeaEventTab=mDe:Tab({
Title=((Le[7]("VAeVDAXAAsYGeqDbWfRDRztR",(0x4),6))),
}),
SeaStackTab=mDe:Tab({
Title=((Le[7]("AqRetzftVfqVsefWbtetVcAc",(0xf3),3))),
}),
SeaSettingsTab=mDe:Tab({
Title=((Le[7]("RezbftYXtRtfWqszsVfqszqX",(0x76),4))),
}),
AutoDivider=mDe:Divider(),
DragonDojoTab=mDe:Tab({
Title=((Le[7]("AqfczADWtVtWtcDDYb",(0x69),1))),
}),
RaceTab=mDe:Tab({
Title=((Le[7]("GbVVeWczcWcqtVYG",(0x2),1))),
}),
CombatDivider=mDe:Divider(),
CombatTab=mDe:Tab({
Title=((Le[7]("YYWcqWfAWzcA",(0xb7),6))),
}),
RaidTab=mDe:Tab({
Title=((Le[7]("XfAXzGRRztse",(0x94),3))),
}),
EspTab=mDe:Tab({
Title=((Le[7]("RbzWzbRttesR",(0xbf),5))),
}),
TeleportTab=mDe:Tab({
Title=((Le[7]("DeWctXDzztqG",(0x65),4))),
}),
ShopTab=mDe:Tab({
Title=((Le[7]("tcRcRRXtWYcz",(0x8e),3))),
}),
FruitTab=mDe:Tab({
Title=((Le[7]("bYbGVGRGRAee",(0xbd),2))),
}),
MiscDivider=mDe:Divider(),
MiscTab=mDe:Tab({
Title=((Le[7]("AbWetebXfqYt",(0x49),4))),
}),
ServerTab=mDe:Tab({
Title=((Le[7]("bYqeGWbAGYcfAzGscf",(0xb0),5))),
})
};
if(((2954*3324+1)%43)>=0x2b)then end
SettingsTab:Keybind({
Title=((Le[7]("VVsbcGVRzt",(0x14),2)) .. (Le[7]("sXVzGYzDeX",(0x14),2)) .. (Le[7]("XGceszcYez",(0x14),2)) .. (Le[7]("XXVszz",(0x14),2))),
Desc=((Le[7]("YAWWWzfbsXfRtfsVsRqb",(0x9f),2))),
Value=((Le[7]("eReVAqADefDADXDWRADD",(0xc1),6))),
Callback=function(YFN)
mDe:Toggle()
end,
})
if(((544*401+1)%77)>=0x4d)then end
mDe:SelectTab((0x8-0x7));
if(((2988*1633+4)%78)==0x3d)then end
_G.Settings={
Main={
[((Le[7]("ebAVRcRsRWDGtcWDDRDDRADfDs",(0x7c),5)))]=((Le[7]("VsGqXtAbfbzc",(0x4a),1))),
[((Le[7]("tVsszssV",(0x35),5)) .. (Le[7]("WcfXsRzz",(0x35),5)) .. (Le[7]("zbsXYffV",(0x35),5)) .. (Le[7]("zbzWsVsA",(0x35),5)) .. (Le[7]("zA",(0x35),5)))]=((Le[7]("RbVbqzqDYsXRDXtXzX",(0x62),3))),
[((Le[7]("WDRRYWWtsezsfYsfzf",(0xf9),1)))]=(((1+1)==0x1)),
[((Le[7]("qGVDVseDGVbbVzeDefqeAVbsAsbV",(0x5e),5)))]=((not(0x0==0x0))),
[((Le[7]("sssYzDzXqRcDefqYGDcfcVcfVeAq",(0x4b),2)))]=((Le[7]("cVXGGRetqtqDeecbqW",(0x9d),5))),
[((Le[7]("WRRsYYWssVzGfWsz",(0xfa),1)) .. (Le[7]("RefWRDYXWGtstsWt",(0xfa),1)) .. (Le[7]("WeDYYtYeYGfetX",(0xfa),1)))]=(((0x1-0x1)==0x2)),
[((Le[7]("XbszzGzbXc",(0x85),2)) .. (Le[7]("XbzGzXqWct",(0x85),2)) .. (Le[7]("qYXszbzbcf",(0x85),2)) .. (Le[7]("sezRzGzRGc",(0x85),2)) .. (Le[7]("zY",(0x85),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("eeezbbAzbYDYDfDX",(0xc7),6)) .. (Le[7]("AYAfADDqDDbzbVeq",(0xc7),6)) .. (Le[7]("AbbsDVRebYeq",(0xc7),6)))]=nil,
[((Le[7]("eVReGzVfXqDcbeDfztfzecRA",(0x7d),3)) .. (Le[7]("XbXYffeqYXqbeYqRfsccbV",(0x7d),3)))]=(((1+1)==0x1)),
[((Le[7]("ebbfDDDqfcDAWttA",(0xdc),1)) .. (Le[7]("bWAARcfzWAYfWYtY",(0xdc),1)) .. (Le[7]("bDbttfYqDVzeRftX",(0xdc),1)) .. (Le[7]("bXcRYzDVDWWqWW",(0xdc),1)))]=((not(0x0==0x0))),
[((Le[7]("RtYqsttXeYRc",(0x79),3)) .. (Le[7]("WssbGRecfWGq",(0x79),3)) .. (Le[7]("ttYqefbcGWYG",(0x79),3)) .. (Le[7]("cWzVRttGqzsq",(0x79),3)) .. (Le[7]("ReVtqcWWWX",(0x79),3)))]=((2<1)),
[((Le[7]("cqqXXecRefVAVqbfcWWXRsDY",(0x7f),1)))]=nil,
[((Le[7]("VXDqRfWVssDbtetezbYtftGfqD",(0xf0),1)))]=((0x0==0x1)),
[((Le[7]("YRbVGsYRXqRGcYAAzqXttAsXAz",(0xa5),3)))]=nil,
[((Le[7]("tRscsbfXYYqqqsqAzVtbczXtVbGf",(0x1c),6)))]=((not(0x0==0x0))),
[((Le[7]("AeeVAYbVXDeXbXbtAG",(0xec),5)) .. (Le[7]("qVAqbcbbXDebbtbfbz",(0xec),5)))]=((not(0x0==0x0)))
},
Event={},
Farm={
[((Le[7]("WtqRbDcDYW",(0x40),3)) .. (Le[7]("sRWDYRWRsW",(0x40),3)) .. (Le[7]("zDGRADzWWt",(0x40),3)) .. (Le[7]("eDsR",(0x40),3)))]=(((0x1-0x1)==0x2)),
[((Le[7]("ftRsYVYsqcscfq",(0xa),4)) .. (Le[7]("YeRzWXzttYWcWs",(0xa),4)) .. (Le[7]("RYYsYAzttYWDWf",(0xa),4)))]=((2<1)),
[((Le[7]("sbsfsfzYGX",(0x92),2)) .. (Le[7]("qDXGzVzYzc",(0x92),2)) .. (Le[7]("qVXGzXzGzb",(0x92),2)) .. (Le[7]("ztXGsWstqe",(0x92),2)) .. (Le[7]("sAsczqsWqG",(0x92),2)))]=((Le[7]("AczRfzWRsWzDtXYXWt",(0x6e),1))),
[((Le[7]("fWVcetRAWWGAsqtDWGtsGeYtYAsf",(0x7),3)))]=((2<1)),
[((Le[7]("zGqXqqGVcYAXGWGtcXes",(0x59),2)) .. (Le[7]("zWzVqeqXqfGGGeXsbDXc",(0x59),2)))]=((2<1)),
[((Le[7]("YqYsWDDt",(0xab),6)) .. (Le[7]("YXYXRXAf",(0xab),6)) .. (Le[7]("eGRzWbYt",(0xab),6)) .. (Le[7]("ReYXYVRs",(0xab),6)))]=((not(0x0==0x0))),
[((Le[7]("zzDXRGqYAVqt",(0xe6),3)) .. (Le[7]("GtWeAeRWGVqz",(0xe6),3)) .. (Le[7]("sffVAeqYqVVz",(0xe6),3)) .. (Le[7]("YWAeVz",(0xe6),3)))]=((0x0==0x1)),
[((Le[7]("zzfsfftYRcsR",(0x9f),5)) .. (Le[7]("tzfRteRezGfb",(0x9f),5)) .. (Le[7]("tWfDffRezWfG",(0x9f),5)) .. (Le[7]("ftfztRtWfA",(0x9f),5)))]=((2<1)),
[((Le[7]("GzcVXqeDqYesbDAADeRtzfDbYtfe",(0x94),1)))]=((not(0x0==0x0))),
[((Le[7]("VWbcbqAstsWtRRDb",(0x79),5)) .. (Le[7]("AbcbVbARRWDDDfte",(0x79),5)) .. (Le[7]("VbAsbAAqRRRs",(0x79),5)))]=(((1+1)==0x1)),
[((Le[7]("ftzfzcsfYqcsqsGDqVeGcbGzqtqDGG",(0xb8),5)))]=((2<1)),
[((Le[7]("zGzXqWcteYGcGVGYee",(0x62),2)) .. (Le[7]("zezXzbqDGRqtcbVVbA",(0x62),2)))]=((2<1)),
[((Le[7]("cDsGtzzfzVGDecqYqfGcVt",(0x6a),2)) .. (Le[7]("sXsfsDzVzcGWecGVGecAVW",(0x6a),2)))]=((2<1)),
[((Le[7]("AbVGVsqfWR",(0x52),3)) .. (Le[7]("AbbGfzftGR",(0x52),3)) .. (Le[7]("AbsGWzVtRR",(0x52),3)) .. (Le[7]("eXeGRzbfYD",(0x52),3)) .. (Le[7]("zW",(0x52),3)))]=(((1+1)==0x1)),
[((Le[7]("AcVtcWDXRGRWbq",(0xc8),6)) .. (Le[7]("AqbbbYeDXtRcRW",(0xc8),6)) .. (Le[7]("ARbRbtADVARb",(0xc8),6)))]=((0x0==0x1)),
[((Le[7]("DqftbRYefGzs",(0x34),3)) .. (Le[7]("DqstzWAGtGRt",(0x34),3)) .. (Le[7]("XtXRzeWqRt",(0x34),3)))]=nil,
[((Le[7]("feRARfYA",(0x2),4)) .. (Le[7]("sAfeYzYX",(0x2),4)) .. (Le[7]("RRsWfXWV",(0x2),4)) .. (Le[7]("RcYARsYf",(0x2),4)) .. (Le[7]("YeRz",(0x2),4)))]=((2<1))
},
Setting={
[((Le[7]("qWXWebezqVVbAeDsRRRbWzYAtc",(0x9a),1)))]=((0x0==0x1)),
[((Le[7]("GccAVDVqqqebAzDYRDWsWfYAtt",(0x9e),1)))]=(0x6*0x2+0x17),
[((Le[7]("RsYttetszzzz",(0x24),1)) .. (Le[7]("ssRefXfczzsX",(0x24),1)) .. (Le[7]("ssRcfVfczzsR",(0x24),1)))]=(0x3d6-0x278),
[((Le[7]("tczzsXsRsXYGXXGVGY",(0x36),5)))]=(((2-1)==0x1)),
[((Le[7]("AeXYVDVDeVYqbDeWAtWVDfAzbzDX",(0xa3),4)))]=((Le[7]("zAYqYRscWfWR",(0xf6),5))),
[((Le[7]("ecAADRRRfqRcWcftftzfzR",(0xde),1)))]=(((0x1+0x0)==0x1)),
[((Le[7]("YcYRsXqWWsfAtzqG",(0xb1),2)) .. (Le[7]("WGWRWetsGcfsttsA",(0xb1),2)))]=((Le[7]("YYWGDWtVtGRz",(0x73),2))),
[((Le[7]("WGfWtbYfRVsDsRzqqfGesW",(0x4d),6)))]=(((2-1)==0x1)),
[((Le[7]("ARAebGRRfsRqRDRYfc",(0xee),2)) .. (Le[7]("AWbGbsbYRVRRRYYV",(0xee),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("sszAzDcq",(0x90),2)) .. (Le[7]("sAzRGtVD",(0x90),2)) .. (Le[7]("XXzezYqb",(0x90),2)) .. (Le[7]("tzsczfGV",(0x90),2)))]=((0x0==0x0)),
[((Le[7]("bDeWeeecVeqWbWVAeqbYbRbb",(0x61),5)))]=(((0x1-0x1)==0x2)),
[((Le[7]("GGcWcRVRezGbAbecefVsVtVW",(0xdb),5)))]=((not(0x0==0x0))),
[((Le[7]("qzcXGWcXczXeesRceVefesDA",(0x2a),2)))]=((0x0==0x1)),
[((Le[7]("RqWGWqfcffsszAYcXtqtXYccXeef",(0x15),1)))]=(0xc8-0xaf),
[((Le[7]("eYeceYbXDsfcbeDbDcDfWz",(0xf3),2)) .. (Le[7]("AfYtADAzbRbsRttbDeRX",(0xf3),2)))]=(((0x1+0x0)==0x1)),
[((Le[7]("tszAzszesYfAcXcGXAXfGR",(0x24),6)) .. (Le[7]("tYYWqqqRqzGYqWsGVXVe",(0x24),6)))]=((1<2)),
[((Le[7]("XfqeqGGDGYVWceqVGGcWXR",(0x41),5)) .. (Le[7]("qDqseVccqeqcqVqRVcGf",(0x41),5)))]=((not(0x1==0x0))),
[((Le[7]("RttGDVRARGRWfs",(0xe4),2)) .. (Le[7]("fYbDDARYRcRYWX",(0xe4),2)) .. (Le[7]("RVtGDfRXRtYcfG",(0xe4),2)))]=(((1+1)==0x1)),
[((Le[7]("DDWXfGfsss",(0x24),1)) .. (Le[7]("ssDftetVss",(0x24),1)) .. (Le[7]("YWWXftDbfR",(0x24),1)) .. (Le[7]("YeYDtDfWWY",(0x24),1)) .. (Le[7]("DD",(0x24),1)))]=(((0x1-0x1)==0x2)),
[((Le[7]("RcDRbseYWGfGRf",(0xa2),6)) .. (Le[7]("DYbWeGWXWeWGfR",(0xa2),6)) .. (Le[7]("DWeYYzWDWs",(0xa2),6)))]=(((0x1+0x0)==0x1)),
[((Le[7]("zbfstYct",(0x3a),4)) .. (Le[7]("zGsctetR",(0x3a),4)) .. (Le[7]("tRtGfzct",(0x3a),4)) .. (Le[7]("sWtDtzsG",(0x3a),4)) .. (Le[7]("tccXzq",(0x3a),4)))]=((not(0x1==0x0))),
[((Le[7]("bYVWeGeWYz",(0xb7),4)) .. (Le[7]("ADeWeGYYbf",(0xb7),4)) .. (Le[7]("VWezVsefYz",(0xb7),4)) .. (Le[7]("AWeGefefeW",(0xb7),4)))]=((1<2)),
[((Le[7]("ztfstVtsXcqD",(0x3a),4)) .. (Le[7]("tftqsXtWtfzA",(0x3a),4)) .. (Le[7]("fYtYtRtz",(0x3a),4)))]=(((1+1)==0x1)),
[((Le[7]("AzeVAqADtYYeDGWDYz",(0xc4),1)))]=((1<2)),
[((Le[7]("WYRWReWWsbsDfDfYzfszGb",(0xf7),1)))]=(((0x1+0x0)==0x1))
},
Stats={
[((Le[7]("zbfAfVfcDYsAfq",(0xa3),5)) .. (Le[7]("tcRXztfDfAfcfG",(0xa3),5)) .. (Le[7]("RAsqfVfftstV",(0xa3),5)))]=((0x0==0x1)),
[((Le[7]("AfXtVXVtYGDeAbAfWeRAbY",(0xa9),4)) .. (Le[7]("VbVtVRVRefYAbDefbVAAAf",(0xa9),4)))]=((not(0x0==0x0))),
[((Le[7]("esAbbGRbfWRzWeYqRb",(0xd3),1)) .. (Le[7]("eWbbbXRGDbzsRbWAfc",(0xd3),1)) .. (Le[7]("bAAAceYWRzWzYeWb",(0xd3),1)))]=(((0x1-0x1)==0x2)),
[((Le[7]("AGADAsbDXVeqAY",(0xee),5)) .. (Le[7]("VVXtVRAqbWAXAY",(0xee),5)) .. (Le[7]("qqVsAsbAAqAc",(0xee),5)))]=(((1+1)==0x1)),
[((Le[7]("RfWtWzzcVA",(0xad),3)) .. (Le[7]("sYVRWssXVA",(0xad),3)) .. (Le[7]("tRbszYVXqe",(0xad),3)) .. (Le[7]("fzscVV",(0xad),3)))]=(((0x1-0x1)==0x2)),
[((Le[7]("fXsRGqqccWbcGAVfVYAYAc",(0x5f),1)))]=(0x1f0-0x1ef)
},
Items={
[((Le[7]("VRsRcYbtRRtRARfRqRDYGtDRRDADDW",(0x60),3)))]=((not(0x0==0x0))),
[((Le[7]("bsDGRYtVRbRqYqYDfXzsWAWDWszR",(0xbe),2)))]=((2<1)),
[((Le[7]("qWVDVVVf",(0xa8),1)) .. (Le[7]("AYbWeGeG",(0xa8),1)) .. (Le[7]("cbGtbAVc",(0xa8),1)) .. (Le[7]("cRVRezeG",(0xa8),1)) .. (Le[7]("XX",(0xa8),1)))]=((not(0x0==0x0))),
[((Le[7]("eeebDqWYbcbVbYWe",(0x2),2)) .. (Le[7]("ebAWAAAeRRfDbtRG",(0x2),2)))]=((2<1)),
[((Le[7]("tqzGqXqebtGVcAebetbVczeGDGDtYW",(0x61),1)))]=(((1+1)==0x1)),
[((Le[7]("zVVfeYAVXR",(0xff),6)) .. (Le[7]("VGVeeReDXs",(0xff),6)) .. (Le[7]("XecDqAeteR",(0xff),6)) .. (Le[7]("VceYeqAY",(0xff),6)))]=((0x0==0x1)),
[((Le[7]("sXsqzfGVVscV",(0x50),1)) .. (Le[7]("fszqsWqzGfqD",(0x50),1)) .. (Le[7]("fGWefWGbqzGA",(0x50),1)))]=((2<1)),
[((Le[7]("GzcscfXYbc",(0x4f),5)) .. (Le[7]("GYcRXRXcXt",(0x4f),5)) .. (Le[7]("XqbWqfXVXs",(0x4f),5)) .. (Le[7]("XGXe",(0x4f),5)))]=((0x0==0x1)),
[((Le[7]("ttzYzAGYVDGfcGceGVAzAzAqAGRt",(0x56),1)))]=((0x0==0x1)),
[((Le[7]("AXbbDGDRRstDRqRcRDtX",(0xe4),2)))]=((2<1)),
[((Le[7]("GteDDttWsYfY",(0x21),3)) .. (Le[7]("qfeDsftYzWDR",(0x21),3)) .. (Le[7]("XtWWVWYR",(0x21),3)))]=((0x0==0x1)),
[((Le[7]("YsWqWAzG",(0xc6),2)) .. (Le[7]("YDWetDGc",(0xc6),2)) .. (Le[7]("YDttqWfA",(0xc6),2)) .. (Le[7]("YWfXWbfR",(0xc6),2)))]=(((1+1)==0x1)),
[((Le[7]("YbYAWXWVfVfVWYRGsRzbqGtA",(0x62),6)))]=((2<1)),
[((Le[7]("qRXqXAeqGfbGebezef",(0xda),5)) .. (Le[7]("cbXcAcAfezVqVceWee",(0xda),5)))]=((not(0x0==0x0))),
[((Le[7]("WAfzcGYAWfsG",(0xa),3)) .. (Le[7]("fGcWDGYbffsX",(0xa),3)) .. (Le[7]("DWzqGbRffq",(0xa),3)))]=(((1+1)==0x1)),
[((Le[7]("WqRGYXYeRtzXtAsVzYGRqWVc",(0x1),1)) .. (Le[7]("WeRGWAYARtzWfcscsDGcqs",(0x1),1)))]=((0x0==0x1)),
[((Le[7]("bVetAzAGcGYtDAWbYf",(0xbd),1)))]=((not(0x0==0x0))),
[((Le[7]("tszYzDqqGVGzqbtfXVVcVfcG",(0x17),6)))]=(((0x1-0x1)==0x2)),
[((Le[7]("tfzqzDzeqRzWqYGsVXAtcecbctAD",(0x4f),2)))]=(((1+1)==0x1)),
[((Le[7]("zttYtAzY",(0x36),1)) .. (Le[7]("RfsWtqzV",(0x36),1)) .. (Le[7]("tWfqffWe",(0x36),1)) .. (Le[7]("sDttfWzG",(0x36),1)) .. (Le[7]("tRfGtA",(0x36),1)))]=((0x0==0x1)),
[((Le[7]("fWYRWbGAsbVGfsqfXR",(0xd2),3)))]=(((0x1-0x1)==0x2)),
[((Le[7]("zRtssYzsYVcVqcXfcbcDGAbYbtbD",(0x3a),1)))]=(((0x1-0x1)==0x2)),
[((Le[7]("VbbAbVRctYWqDARVRbDRDtDVRqWW",(0x7b),5)))]=((2<1)),
[((Le[7]("DceXeRAXWbDRAYDebt",(0xbf),4)) .. (Le[7]("YXDGAGbGAVARbfbX",(0xbf),4)))]=((not(0x0==0x0))),
[((Le[7]("setVsYzV",(0x2c),5)) .. (Le[7]("DVsqsfzs",(0x2c),5)) .. (Le[7]("fYfqWsfz",(0x2c),5)) .. (Le[7]("tAfqzbze",(0x2c),5)) .. (Le[7]("fGtX",(0x2c),5)))]=(((1+1)==0x1)),
[((Le[7]("qbXcsYsfzcct",(0x8a),2)) .. (Le[7]("sYqsXRzezeqt",(0x8a),2)) .. (Le[7]("sbzWqqqb",(0x8a),2)))]=((0x0==0x1)),
[((Le[7]("zAzqGReqqDqYGqVW",(0x6c),2)) .. (Le[7]("XWzRzsqzczesGcGR",(0x6c),2)) .. (Le[7]("zWqGqXqYGqVY",(0x6c),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("GtcfccXfbqGzcWcscY",(0x50),5)) .. (Le[7]("XsXAcGbXGDcfcGcs",(0x50),5)))]=((0x0==0x1)),
[((Le[7]("WYRWReWWsbzcfcffsYYActqXctXGct",(0xf7),1)))]=(((1+1)==0x1)),
[((Le[7]("DcDRDGAWecYYWDfcRb",(0xa1),6)) .. (Le[7]("DcDYDeRsDXeWWXWRWz",(0xa1),6)))]=((not(0x0==0x0)))
},
Esp={
[((Le[7]("bzRXDAYeYGfVzWtctAsW",(0xc8),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("GfcVGzcWqzzecsXYXe",(0x7),6)))]=((2<1)),
[((Le[7]("cscectAcVXcbGWctczeYXXXeVAVq",(0x6f),4)))]=((not(0x0==0x0))),
[((Le[7]("tRfYfAWXfcsDsWsWfczXqWGcqf",(0x30),5)))]=(((0x1-0x1)==0x2)),
[((Le[7]("fYbVcqbYqbRccRAeYqRs",(0x35),3)))]=(((1+1)==0x1)),
[((Le[7]("GYGGGRVscYqeGGcGGRcD",(0x5b),4)))]=((2<1)),
[((Le[7]("XDVsXeGqVReeeq",(0xec),6)))]=((2<1)),
[((Le[7]("GYGGGRVscqGXGfAcVecbXqcXcb",(0x5b),4)))]=((0x0==0x1)),
[((Le[7]("VRYfYcfeReYVtqfctqzczD",(0xe6),1)))]=((not(0x0==0x0))),
[((Le[7]("sRzYzADXstzVsDzAzXzV",(0x28),5)))]=((0x0==0x1)),
[((Le[7]("fzAtcYeDcAfezGXecfcseR",(0xf2),3)))]=((not(0x0==0x0))),
[((Le[7]("WcfcWVfAfYztcYqGqeGY",(0x99),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("sGtDWsYAtzsWsA",(0x56),6)) .. (Le[7]("WGRVsGsWzcqAqc",(0x56),6)) .. (Le[7]("tqWDRtzYzDqtGX",(0x56),6)) .. (Le[7]("zDzVqVqc",(0x56),6)))]=((not(0x0==0x0))),
[((Le[7]("VXetARXscAezAWAA",(0xd6),6)))]=((2<1)),
[((Le[7]("fbWzffWbRRtctstR",(0x63),6)))]=(((0x1-0x1)==0x2))
},
DragonDojo={
[((Le[7]("fVReRWYezRtDfc",(0x1),4)) .. (Le[7]("RXRtsztcYtWtYR",(0x1),4)) .. (Le[7]("YqsYfYYbWbWRWG",(0x1),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("RbYzWVWVWWWzzcGftVtAtfGb",(0xa0),2)) .. (Le[7]("RRYtWbWXscqstqfcsctsqzXD",(0xa0),2)))]=((0x0==0x1))
},
SeaEvent={
[((Le[7]("zYstsWzbzszcqAqfeeXDGqcXGe",(0x49),4)))]=((Le[7]("tXzcGWGzqVXYcbeb",(0x5e),1))),
[((Le[7]("DsDGbzDWRcDARYYqsRWVYVYYWD",(0xdd),4)))]=((Le[7]("VG",(0xed),3))),
[((Le[7]("GffDbfWYsWYY",(0x71),3)) .. (Le[7]("AffDttzYVWzR",(0x71),3)) .. (Le[7]("btzYVWDR",(0x71),3)))]=(0xf*0x2+0x10e),
[((Le[7]("sstGfYzYYRXsqqqXcG",(0x35),1)))]=(((1+1)==0x1)),
[((Le[7]("AfeeAbARtRYYWsYqYDRDzDzAzqzAGf",(0xc5),1)))]=((1<2)),
[((Le[7]("bbVAVVVcqY",(0x63),5)) .. (Le[7]("bqecVcVqqY",(0x63),5)) .. (Le[7]("AAeYVcVfVV",(0x63),5)) .. (Le[7]("esec",(0x63),5)))]=(((2-1)==0x1)),
[((Le[7]("VcDXRtWXszDVtVtYzAYsfbGtGV",(0xef),1)) .. (Le[7]("AWtAYYYsYYWeResezssXsXGGGe",(0xef),1)))]=((0x0==0x0)),
[((Le[7]("qVRtRbAcDs",(0x65),3)) .. (Le[7]("qVWtzbcXzs",(0x65),3)) .. (Le[7]("VGefcAWXss",(0x65),3)) .. (Le[7]("qGzteAqqRD",(0x65),3)))]=((not(0x1==0x0))),
[((Le[7]("YVbebWDetRWDYcRAYqzcfbWX",(0xe1),4)) .. (Le[7]("bXDRbWDztRWfRGRzYAWGWXWb",(0xe1),4)))]=(((0x1+0x0)==0x1)),
[((Le[7]("ReDtbWesWAfVfsYX",(0x95),6)) .. (Le[7]("DDYqRAWqWqYqbRfz",(0x95),6)) .. (Le[7]("AeVfRRYfYDfcYqDc",(0x95),6)) .. (Le[7]("RYYcYDWbfctV",(0x95),6)))]=(((0x1+0x0)==0x1)),
[((Le[7]("AeAcbsRctqYeWb",(0xce),1)) .. (Le[7]("eAbYcYYRReRGYV",(0xce),1)) .. (Le[7]("VWAebRReRGRGWt",(0xce),1)))]=((0x0==0x0)),
[((Le[7]("tWzDzVGf",(0x58),1)) .. (Le[7]("WYfWsGqG",(0x58),1)) .. (Le[7]("zbYttXGA",(0x58),1)) .. (Le[7]("zWszseGc",(0x58),1)) .. (Le[7]("sRzRzX",(0x58),1)))]=(((0x1+0x0)==0x1)),
[((Le[7]("GWzeqeqbqs",(0x5b),4)) .. (Le[7]("XzGGqVqtGG",(0x5b),4)) .. (Le[7]("zYqXzAzYqq",(0x5b),4)) .. (Le[7]("XzcXzezYGc",(0x5b),4)) .. (Le[7]("zfzR",(0x5b),4)))]=((1<2)),
[((Le[7]("AfbGbWbbYR",(0xb),2)) .. (Le[7]("ezAAbYRcft",(0xb),2)) .. (Le[7]("bqbqAfbVbs",(0xb),2)) .. (Le[7]("etRbWzbWbW",(0xb),2)) .. (Le[7]("AtbfDebR",(0xb),2)))]=((1<2))
},
SettingSea={
Lightning=(((1+1)==0x1)),
[((Le[7]("szsRzzzWcb",(0x88),2)) .. (Le[7]("GcXWztzAqz",(0x88),2)) .. (Le[7]("qGXWssqDqG",(0x88),2)) .. (Le[7]("zbztqVqq",(0x88),2)))]=((2<1)),
[((Le[7]("teWRqtszfWtXtGcAzRsGzcsz",(0x1f),4)))]=((2<1)),
[((Le[7]("GzYzXszRcYfYcW",(0x81),3)) .. (Le[7]("ssYsetRzbsXWsD",(0x81),3)) .. (Le[7]("WsXzsfVtVRzzXR",(0x81),3)))]=(((0x1+0x0)==0x1)),
[((Le[7]("qWcccGGbAbbDbfAARXfRDzYVYWtRfV",(0x94),1)))]=((not(0x1==0x0))),
[((Le[7]("RGRYYqYWRfbcWztAtfsttcYDzAqtzD",(0x54),6)))]=((not(0x1==0x0))),
[((Le[7]("VVcWXsDDAAXtVRRfAseWAcAVAR",(0x95),4)))]=(((2-1)==0x1)),
[((Le[7]("ecVtebDYWbbcbfbADsWA",(0xfe),2)) .. (Le[7]("eAetAbAfDWfeRctXDA",(0xfe),2)))]=((0x0==0x0)),
[((Le[7]("XVGDqfGscqbGeqcRcWXf",(0x74),4)) .. (Le[7]("qVetcYAbXRcActczXV",(0x74),4)))]=(((2-1)==0x1)),
[((Le[7]("eVXbDfRcYDYqDD",(0xb3),6)) .. (Le[7]("cseYVqRtRWWqWA",(0xb3),6)) .. (Le[7]("DfReRWYARb",(0xb3),6)))]=(((2-1)==0x1)),
[((Le[7]("DDAfAqbcbVfeYV",(0xc8),4)) .. (Le[7]("eYefAtAbfqDzfY",(0xc8),4)) .. (Le[7]("bRAAAtAzbV",(0xc8),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("sDGetqtYtVsfGV",(0xa0),2)) .. (Le[7]("qsszGffzsGtfsA",(0xa0),2)) .. (Le[7]("tqtbsGsAqe",(0xa0),2)))]=((0x0==0x1)),
[((Le[7]("AfbXbtDcYGtWYDsRYWWcWcfqtz",(0xcc),2)))]=(((0x1+0x0)==0x1)),
[((Le[7]("cbXqXAVGXcqDVRGYADbGDGDXbV",(0xd0),6)))]=((1<2)),
[((Le[7]("sVsWzezYGReXXbAGcXcYcYXDeb",(0x54),2)))]=((not(0x1==0x0))),
[((Le[7]("bXbYDVDRYDscWXzqWcWRWRfbsA",(0xc5),2)))]=((not(0x1==0x0)))
},
SeaStack={
[((Le[7]("bbtRYfYGWWVGDbzfqq",(0xba),3)) .. (Le[7]("sXAWsWVeqWWqcbYfcG",(0xba),3)) .. (Le[7]("qzeefWcqXbttRX",(0xba),3)))]=(((0x1-0x1)==0x2)),
[((Le[7]("zDtWXcXfVXVfetVV",(0x6),6)) .. (Le[7]("GWzzsVXWXWeRebAX",(0x6),6)) .. (Le[7]("cRXXXAVRVtVtes",(0x6),6)))]=((0x0==0x1)),
[((Le[7]("DDtztzsDqXsR",(0x62),6)) .. (Le[7]("tftYfeYXzWsR",(0x62),6)) .. (Le[7]("WGRGtzzGqGqD",(0x62),6)) .. (Le[7]("tesDsVzDqD",(0x62),6)))]=(((1+1)==0x1)),
[((Le[7]("WzbDbsDbDsDtWA",(0xef),2)) .. (Le[7]("bYbDbDDGDbRRWs",(0xef),2)) .. (Le[7]("bWbDDfDDDDWRsR",(0xef),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("DqeGebAGWeRbbqbDbtDRRqDV",(0xbd),4)) .. (Le[7]("YGDeeGeWAXbeWzRzbfDfDsDA",(0xbd),4)))]=((not(0x0==0x0))),
[((Le[7]("GccAXqcfeWDbVRVXVbVRDRWGAVbYRX",(0x12),2)))]=(0x208-0x1f4),
[((Le[7]("YcsRGRWVYqsz",(0x4),3)) .. (Le[7]("zXsRWRWesGtf",(0x4),3)) .. (Le[7]("WXsRWRtVYqef",(0x4),3)) .. (Le[7]("fDYetGct",(0x4),3)))]=(((0x1-0x1)==0x2)),
[((Le[7]("cRcAseDtWRceDqXs",(0x84),3)) .. (Le[7]("ttXeRGbtfDsecXbR",(0x84),3)) .. (Le[7]("YGDtzRWefqsz",(0x84),3)))]=(((1+1)==0x1)),
[((Le[7]("GDeYesVqADAVDfDefV",(0xa6),1)) .. (Le[7]("GDeqGcAVbfbtRzRzDb",(0xa6),1)) .. (Le[7]("cReWGcAXAYbsRbDefV",(0xa6),1)) .. (Le[7]("qDeYeXVRbtbR",(0xa6),1)))]=(((1+1)==0x1)),
[((Le[7]("AXXVXYVVRDbfVs",(0xa0),4)) .. (Le[7]("XqVDVWVDRDAYet",(0xa0),4)) .. (Le[7]("VXVbVRecVeVRVz",(0xa0),4)))]=((not(0x0==0x0))),
[((Le[7]("YVDbRVRRRfYcze",(0xf3),4)) .. (Le[7]("YbDYRfRsYcRtYG",(0xf3),4)) .. (Le[7]("DDDYRDYXsWfbYc",(0xf3),4)) .. (Le[7]("DWRWRXYc",(0xf3),4)))]=((0x0==0x1)),
[((Le[7]("sVWRGqGqGRXVGY",(0x31),6)) .. (Le[7]("zRqGqbGtqVttXe",(0x31),6)) .. (Le[7]("WqzfqWGtcXXGXR",(0x31),6)) .. (Le[7]("ztGqqfcqXqqz",(0x31),6)))]=((0x0==0x1)),
[((Le[7]("bGcfXXXtAcRVVfVseVDz",(0x28),2)) .. (Le[7]("cVXXXXXbAARVeYVfADDV",(0x28),2)))]=(((0x1-0x1)==0x2))
},
Race={
[((Le[7]("WXRYRDDAfAWGDGWsWzzbDcsX",(0x5),5)))]=((0x0==0x1)),
[((Le[7]("DzWsWfYYscsttttYtXRXsARs",(0x17),5)))]=((2<1)),
[((Le[7]("qbcceAVDVXAbAXRtffDzWsYVtWfs",(0x9e),1)))]=nil,
[((Le[7]("qYXsXVXqcc",(0x4f),5)) .. (Le[7]("XGcRcfbeqA",(0x4f),5)) .. (Le[7]("XGbWqDXRXX",(0x4f),5)) .. (Le[7]("XtXs",(0x4f),5)))]=((2<1)),
[((Le[7]("bAezARbzcXWVRfYeszDetqfRsR",(0xbb),1)))]=((0x0==0x1)),
[((Le[7]("ctqzcAcWcbbYVWXe",(0x7d),4)) .. (Le[7]("AGXscccRctXecfXq",(0x7d),4)) .. (Le[7]("AGXRccGsXVXXXY",(0x7d),4)))]=((2<1)),
[((Le[7]("bYeqeDebGqAzVAecVGqGeRbsbRAb",(0x60),5)))]=(((0x1-0x1)==0x2)),
[((Le[7]("sWfttctWcWqXsAsWzG",(0x33),4)) .. (Le[7]("GbzWtztttzsbsGsG",(0x33),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("XYGWGeXWAbAsezVGbYAD",(0x77),1)))]=((not(0x0==0x0))),
[((Le[7]("zccVtftssVGz",(0x98),2)) .. (Le[7]("tGzVcWsAstzb",(0x98),2)) .. (Le[7]("zfcVtRstsqzz",(0x98),2)) .. (Le[7]("sRcVtRstsezY",(0x98),2)) .. (Le[7]("tzzGzqss",(0x98),2)))]=(((0x1-0x1)==0x2)),
[((Le[7]("qzXVVqVDXYeRbcRYDbWe",(0xa4),1)))]=((not(0x0==0x0)))
},
Combat={
[((Le[7]("VWGfcccfDqeYVGVX",(0x88),4)) .. (Le[7]("cqbGVAczXzcfVeXt",(0x88),4)) .. (Le[7]("AfVqcGXActXG",(0x88),4)))]=((2<1)),
[((Le[7]("VAeAXGGXbqbVbqDVDRAY",(0xce),6)))]=((0x0==0x1)),
[((Le[7]("RzWDYRte",(0x14),1)) .. (Le[7]("WGYesVsV",(0x14),1)) .. (Le[7]("WeWDYDtW",(0x14),1)) .. (Le[7]("zsRzYGtA",(0x14),1)) .. (Le[7]("YfWVWb",(0x14),1)))]=(((1+1)==0x1)),
[((Le[7]("RVbGbcDcbYbYtXYeRcRRRWYq",(0xd1),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("fzsRsesXGcGseDceqVXz",(0x39),5)))]=(((1+1)==0x1))
},
Raid={
[((Le[7]("VAAtRbDWDcYqYctsDtsXzWszqR",(0xdd),1)))]=nil,
[((Le[7]("YWYDYVYfRAzWztsAsA",(0x8),1)))]=(((1+1)==0x1)),
[((Le[7]("zGRRXGcRDqWWAesRRqtDeX",(0xb8),3)))]=((2<1)),
[((Le[7]("eeeAeVbt",(0x2b),2)) .. (Le[7]("eXbWYAAD",(0x2b),2)) .. (Le[7]("RDeXeteb",(0x2b),2)) .. (Le[7]("VzVYeVDb",(0x2b),2)) .. (Le[7]("eR",(0x2b),2)))]=(0xf431a-0xda),
[((Le[7]("ztsRsRst",(0x4e),4)) .. (Le[7]("sXsezbVG",(0x4e),4)) .. (Le[7]("qszcsAzD",(0x4e),4)) .. (Le[7]("sAXbGAsz",(0x4e),4)) .. (Le[7]("ttsssD",(0x4e),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("WqRDDGtXYcDfDXDX",(0x80),5)))]=((not(0x0==0x0)))
},
Shop={
[((Le[7]("XbqAqVqcVYceGGGDbsGbXtXc",(0xc3),5)) .. (Le[7]("GXGtGVqfGDGsVVXccRXVcYXG",(0xc3),5)))]=(((1+1)==0x1)),
[((Le[7]("zteeAXAtVc",(0xf6),6)) .. (Le[7]("ceqAADAtVX",(0xf6),6)) .. (Le[7]("cqqAeDAXAc",(0xf6),6)) .. (Le[7]("eDesAVbq",(0xf6),6)))]=((0x0==0x1))
},
LocalPlayer={
[((Le[7]("YRfcWstctqqqcfsssAzDzYqAGqqzXW",(0x74),2)))]=(((1+1)==0x1)),
[((Le[7]("bRcsXeXWDGXbAteG",(0x3a),3)) .. (Le[7]("WDcsXeGWDGbbRzfb",(0x3a),3)))]=((0x0==0x0)),
[((Le[7]("YbDeDsDfDfWAYDWfzARVWeWtWYYD",(0x7),5)))]=((not(0x0==0x0))),
[((Le[7]("qWeWVsbcAqADDqDczYRsYzfGtX",(0xb0),1)))]=(((0x1-0x1)==0x2)),
[((Le[7]("VtsYsWfY",(0x71),3)) .. (Le[7]("ftVDGztD",(0x71),3)) .. (Le[7]("fteYcRDf",(0x71),3)) .. (Le[7]("VfeYeWVD",(0x71),3)) .. (Le[7]("AD",(0x71),3)))]=((2<1)),
[((Le[7]("tWzVsqzDzDssYDtbsXGfGReRcqVq",(0xb1),5)))]=(((1+1)==0x1)),
[((Le[7]("cXVscGAzbAbtbbVsRfWAWcfAWsYe",(0x93),6)))]=((not(0x1==0x0))),
[((Le[7]("qbstGGsbzRcecVYRzYcesDtzGG",(0x9b),3)))]=(((2-1)==0x1)),
[((Le[7]("zbzRqesefWcXqW",(0x3a),6)))]=((0x0==0x1))
},
Fruit={
[((Le[7]("DVYtAeAbAtYD",(0xf),2)) .. (Le[7]("eDAfDcWWARbV",(0xf),2)) .. (Le[7]("eVDbWVAsbXDe",(0xf),2)) .. (Le[7]("AbbRbV",(0xf),2)))]=((not(0x0==0x0))),
[((Le[7]("RcfqfDsDsD",(0x31),1)) .. (Le[7]("sGsAfAsDsV",(0x31),1)) .. (Le[7]("WeftDbtfzz",(0x31),1)) .. (Le[7]("WVtttX",(0x31),1)))]=((Le[7]("YzDADWDs",(0x8),5)) .. (Le[7]("DXDbfAfs",(0x8),5)) .. (Le[7]("ffYVRzRb",(0x8),5)) .. (Le[7]("DVDqDeDc",(0x8),5)) .. (Le[7]("Dq",(0x8),5))),
[((Le[7]("ReYXYtDc",(0xb6),6)) .. (Le[7]("ReYXDWAG",(0xb6),6)) .. (Le[7]("AfVzRtWX",(0xb6),6)) .. (Le[7]("RYRDYtWX",(0xb6),6)))]=((0x0==0x1)),
[((Le[7]("AsebebbAADXR",(0x6a),5)) .. (Le[7]("AAVYeAbAbYbq",(0x6a),5)) .. (Le[7]("VWVVeAbAbXbb",(0x6a),5)))]=((2<1)),
[((Le[7]("YRRtRWYbYGYbYRYfqe",(0xf9),4)) .. (Le[7]("YRRXsbfARzYGWcYf",(0xf9),4)))]=(((0x1-0x1)==0x2)),
[((Le[7]("YYDfRtRqRffzWDDAfAYeRcYDWXYX",(0x7f),5)))]=(((0x1-0x1)==0x2))
},
Misc={
[((Le[7]("GtXbXbAXDtVzebeRDG",(0x2f),2)))]=((0x0==0x1)),
[((Le[7]("eDAVAsAccVVtRWRY",(0xf6),5)) .. (Le[7]("bVADbDAeAWAqDfRz",(0xf6),5)))]=(((0x1-0x1)==0x2)),
[((Le[7]("GYzsqeqRqYGcGRGtGAAzVbcYXYXs",(0x5e),4)))]=(((0x1-0x1)==0x2))
}
};
(getgenv()).Load=function()
if readfile and writefile and isfile and isfolder then
if not isfolder(((Le[7]("bfefstqYcGeGDGqAYVfVebce",(0xff),3))))then
makefolder(((Le[7]("VXXYcfqbecAsVYcWDsDRDWDG",(0xc8),6))));
end
if not isfolder(((Le[7]("DqbcbqAbfAYXbWRXtY",(0xce),4)) .. (Le[7]("DVbcAeWcYVbzDGbttY",(0xce),4)) .. (Le[7]("DfAeAbbDbcbDfG",(0xce),4))))then
makefolder(((Le[7]("tGDGDAYVVVebYe",(0x7f),3)) .. (Le[7]("YczbzXeeAAqXYA",(0x7f),3)) .. (Le[7]("tGccsqqGqezbVA",(0x7f),3)) .. (Le[7]("zGWeVAGA",(0x7f),3))));
end
if Le[6](Le[10][2])~=2028994907 then error(0x575e) end
if not isfile((((Le[7]("WzAfDGDzYR",(0xfd),2)) .. (Le[7]("RGfADWbzWX",(0xfd),2)) .. (Le[7]("bXYVWsbtRA",(0xfd),2)) .. (Le[7]("AtYqftbfDf",(0xfd),2)) .. (Le[7]("WqbXbRDWDA",(0xfd),2)))..game.Players.LocalPlayer.Name..((Le[7]("cqAGbWAYAf",(0x77),5)))))then
writefile(((Le[7]("VfbVADDtfY",(0xd4),1)) .. (Le[7]("eAAVAAtbYV",(0xd4),1)) .. (Le[7]("bWAAcWWeDA",(0xd4),1)) .. (Le[7]("bGARcVWGRD",(0xd4),1)) .. (Le[7]("AWbDbqDVfe",(0xd4),1)))..game.Players.LocalPlayer.Name..((Le[7]("XsqbqXqfGc",(0x68),4))),
(game:GetService(((Le[7]("VsbbbVDtYRRcDADbDbDDDt",(0xfb),5))))):JSONEncode(_G.Settings));
else
if Le[6](Le[10][3])~=3391097834 then error(0x6c23) end
local oqFrk=(game:GetService(((Le[7]("bzeDetAADDbWbXbVDARGRV",(0xc3),4))))):JSONDecode(readfile(
((Le[7]("RVYAYffbRYzzfGtXDssefttcDt",(0x1b),5)) .. (Le[7]("DVYzYzfeRYzGfAfVfbtztWDY",(0x1b),5)))..game.Players.LocalPlayer.Name..((Le[7]("XfDtcWGWWf",(0xa1),3)))));
if Le[6](Le[10][4])~=1624958794 then error(0x2d29) end
for Veb2,C19 in pairs(oqFrk)do
_G.Settings[Veb2]=C19;
end
end
print(((Le[7]("YcAAAfbVbsbbYG",(0xb),2))));
else
if Le[6](Le[10][1])~=1352694202 then error(0xde07) end
return warn(((Le[7]("DcAAbsbqbVbWtXWsttYt",(0xd1),4)) .. (Le[7]("AbbAbYbqDVDWbzRXRRsc",(0xd1),4)) .. (Le[7]("RqAcbYDGbVbYDVDA",(0xd1),4))));
end
end;
(getgenv()).SaveSetting=function()
if readfile and writefile and isfile and isfolder then
if not isfile((((Le[7]("VGqAzYcsetqYGzctVb",(0x5f),2)) .. (Le[7]("VGzqqqqYXWeeGVctVW",(0x5f),2)) .. (Le[7]("VqqXqRGWGAcqeX",(0x5f),2)))..game.Players.LocalPlayer.Name..((Le[7]("GsVRAeAARc",(0xc2),1)))))then
(getgenv()).Load();
else
local Rd5b=(game:GetService(((Le[7]("YGYDWWWcsAftsRzDsDGbqc",(0x9),1))))):JSONDecode(readfile(
((Le[7]("cbqtXbXVAGbfecbDctVsRARGzA",(0x7d),1)) .. (Le[7]("XbqVXVXAAGbceeAzAVbVDqfR",(0x7d),1)))..game.Players.LocalPlayer.Name..((Le[7]("bbeGDYbeqW",(0x16),3)))));
local _h73={};
for _JF6N,nAQ3 in pairs(_G.Settings)do
_h73[_JF6N]=nAQ3;
end
writefile(((Le[7]("bDXtXGAeRVVGeAAVbs",(0x28),2)) .. (Le[7]("bDcbXbVGbcDfVWAVDc",(0x28),2)) .. (Le[7]("bbXYVqecVtebDY",(0x28),2)))..game.Players.LocalPlayer.Name..((Le[7]("WbfGfsfsRW",(0x8a),6))),
(game:GetService(((Le[7]("sqqbXYVqDeVWYtGVfRVsqq",(0x7b),3))))):JSONEncode(_h73));
end
else
return warn(((Le[7]("RtbGRVDXtzsYzcsDqVsf",(0x5e),6)) .. (Le[7]("ADWeWztbfztYzcsfzVqb",(0x5e),6)) .. (Le[7]("fftcsqsYsGsfqDts",(0x5e),6))));
end
end;
(getgenv()).Load();
if game.PlaceId==(0x133c627e66-0x12983d13c9)then
World1=(((0x1+0x0)==0x1));
elseif game.PlaceId==(0x1b11d03*0x2+0x1056577b1)then
World2=(((0x1+0x0)==0x1));
elseif game.PlaceId==(0x2*0x2+0x1bc052f0f)then
World3=((not(0x1==0x0)));
end
if Le[6](Le[10][2])~=2028994907 then error(0x8c1d) end
function CheckQuest()
if Le[6](Le[10][3])~=3391097834 then error(0x4418) end
MyLevel=(game:GetService(((Le[7]("XVqtXzccXtcbcG",(0xcc),5))))).LocalPlayer.Data.Level.Value;
if Le[6](Le[10][4])~=1624958794 then error(0xa558) end
if World1 then
if MyLevel==(0x1a-0x19)or MyLevel<=(0x2d-0x24)then
Mon=((Le[7]("zssVtfsWsWse",(0x3c),4)));
if Le[6](Le[10][1])~=1352694202 then error(0x81c3) end
LevelQuest=(0xe1-0xe0);
if Le[6](Le[10][2])~=2028994907 then error(0xd353) end
NameQuest=((Le[7]("DVXcAVAbeDzDDfXzfGDXeeqe",(0xde),3)));
if Le[6](Le[10][3])~=3391097834 then error(0x877d) end
NameMon=((Le[7]("fWfRftsqtffA",(0x73),6)));
CFrameQuest=CFrame.new((1059.37195*1.0),(15.4495068+0x0),(1550.4231+0x0),(0.939700544+0x0),-(0xaf-0xaf),-(0.341998369+0x1-0x1),(0x4a-0x4a),(0x316-0x315),-(0x1f8-0x1f8),
(0.341998369+0x0),(0x161-0x161),(0.939700544+0x1-0x1));
CFrameMon=CFrame.new((1045.962646484375*1.0),(27.00250816345215+0x1-0x1),(1560.8203125+0x1-0x1));
elseif MyLevel==(0x2*0x2+0x6)or MyLevel<=(0x1ce-0x1c0)then
Mon=((Le[7]("GzcYeAVqbWAD",(0xa0),1)));
if Le[6](Le[10][4])~=1624958794 then error(0xccbd) end
LevelQuest=((1+0x35f)-0x35f);
NameQuest=((Le[7]("RARsWXYYtefDfDtVtVtVqA",(0xa8),2)));
NameMon=((Le[7]("DAYGYcYAYfte",(0xd6),2)));
if Le[6](Le[10][1])~=1352694202 then error(0xc639) end
CFrameQuest=CFrame.new(-(1598.08911*1.0),(35.5501175+0x1-0x1),(153.377838*1.0),(0x1ef-0x1ef),(0x1c1-0x1c1),((1+0x63)-0x63),(0x288-0x288),(0x196-0x195),-(0x36f-0x36f),-(0xce-0xcd),(0x1d-0x1d),((0+0x35)-0x35));
if Le[6](Le[10][2])~=2028994907 then error(0x968f) end
CFrameMon=CFrame.new(-(1448.51806640625+0x0),(67.85301208496094*1.0),(11.46579647064209+0x0));
elseif MyLevel==(0x4*0x3+0x3)or MyLevel<=(0xc*0x2+0x5)then
Mon=((Le[7]("ARbtDADfRsYVDe",(0xb9),6)));
if Le[6](Le[10][3])~=3391097834 then error(0x2db3) end
LevelQuest=((2+0x20e)-0x20e);
if(((424*1242+6)%68)==0xe)then end
NameQuest=((Le[7]("eWXeVGVtVteRbceXADezAX",(0xa1),4)));
NameMon=((Le[7]("WfRRRWYRYWWqfq",(0xff),4)));
CFrameQuest=CFrame.new(-(1598.08911*1.0),(35.5501175+0x1-0x1),(153.377838*1.0),(0x0-0x0),(0xec-0xec),(0x2ec-0x2eb),(0x24e-0x24e),(0x29c-0x29b),-(0x25-0x25),-(0x1e-0x1d),((0+0x378)-0x378),(0x72-0x72));
CFrameMon=CFrame.new(-(1129.8836669921875+0x1-0x1),(40.46354675292969+0x0),-(525.4237060546875*1.0));
elseif MyLevel==(0x13f-0x121)or MyLevel<=((39+0x11d)-0x11d)then
Mon=((Le[7]("tAfcWstVfAtY",(0x22),4)));
LevelQuest=(0x35d-0x35c);
if Le[6](Le[10][4])~=1624958794 then error(0xb260) end
NameQuest=((Le[7]("VDbcAXAADbYYDtRqDGRWtt",(0x79),5)));
NameMon=((Le[7]("fbqRGtszGXVb",(0xbd),3)));
if(((1853*1231+5)%12)==0x8)then end
CFrameQuest=CFrame.new(-(1141.07483+0x1-0x1),(4.10001802*1.0),(3831.5498*1.0),(0.965929627+0x1-0x1),-((0+0x21a)-0x21a),-(0.258804798*1.0),(0x2f4-0x2f4),(0xe-0xd),-(0x141-0x141),
(0.258804798*1.0),(0x368-0x368),(0.965929627+0x0));
CFrameMon=CFrame.new(-(1103.513427734375+0x0),(13.752052307128906+0x0),(3896.091064453125+0x1-0x1));
elseif MyLevel==(0x2d0-0x2a8)or MyLevel<=(0x23*0x1+0x18)then
Mon=((Le[7]("eeVteXetRV",(0x22),2)));
if(((2173*3357+6)%12)==0x2)then end
LevelQuest=(0x17f-0x17d);
if Le[6](Le[10][1])~=1352694202 then error(0xe4bc) end
NameQuest=((Le[7]("tAcccYceXscXeVVWeVAWVG",(0xf8),6)));
NameMon=((Le[7]("GWXXXtVXGf",(0x1d),6)));
CFrameQuest=CFrame.new(-(1141.07483+0x0),(4.10001802*1.0),(3831.5498*1.0),(0.965929627+0x1-0x1),-(0x323-0x323),-(0.258804798+0x0),(0x139-0x139),(0xd-0xc),-(0x64-0x64),
(0.258804798+0x0),(0x16c-0x16c),(0.965929627+0x0));
CFrameMon=CFrame.new(-(1140.083740234375+0x1-0x1),(14.809885025024414+0x1-0x1),(4322.92138671875*1.0));
elseif MyLevel==(0x12c-0xf0)or MyLevel<=(0x1b6-0x16c)then
Mon=((Le[7]("RebRbqDXbWbstbWYYqRDYbYbYG",(0xd5),4)));
LevelQuest=(0x30e-0x30d);
NameQuest=((Le[7]("bqeVVWeseAeRDGAcbbAsbc",(0xb0),4)));
NameMon=((Le[7]("VfeRteWGqtzWYGcqqfWRDVcGbz",(0xc4),3)));
if(((1755*3625+6)%13)==0x3)then end
CFrameQuest=CFrame.new((894.488647+0x1-0x1),(5.14000702+0x1-0x1),(4392.43359+0x0),(0.819155693+0x0),-((0+0x34e)-0x34e),-(0.573571265*1.0),(0x184-0x184),(0x361-0x360),-(0x281-0x281),
(0.573571265+0x1-0x1),(0x0-0x0),(0.819155693+0x0));
CFrameMon=CFrame.new((924.7998046875+0x1-0x1),(6.44867467880249+0x0),(4481.5859375*1.0));
elseif MyLevel==(0x2db-0x290)or MyLevel<=(0xc84-0xc2b)then
Mon=((Le[7]("XzeXefetAbAsDffcbebsRcDWYqfD",(0xec),2)));
if(((1283*1512+3)%44)==0x17)then end
LevelQuest=(0x2*0x1+0x0);
if Le[6](Le[10][2])~=2028994907 then error(0x7882) end
NameQuest=((Le[7]("zetRtqsXtWtsqAsbzfzXzb",(0x35),4)));
NameMon=((Le[7]("qWqbqsGtcXcfGszDeeefeDAzAYec",(0xe9),6)));
if(((580*1836+3)%69)==0x18)then end
CFrameQuest=CFrame.new((894.488647+0x0),(5.14000702+0x0),(4392.43359+0x0),(0.819155693+0x0),-(0x34-0x34),-(0.573571265+0x1-0x1),(0x322-0x322),(0x16-0x15),-(0x0-0x0),
(0.573571265+0x0),(0xff-0xff),(0.819155693*1.0));
if Le[6](Le[10][3])~=3391097834 then error(0x21b0) end
CFrameMon=CFrame.new((1608.2822265625+0x0),(8.614224433898926+0x0),(4371.00732421875*1.0));
elseif MyLevel==(0x8*0xb+0x2)or MyLevel<=(0x1a7-0x144)then
Mon=((Le[7]("DYYctqfeDetYsYGqGeqtcX",(0x19),1)));
if(((3382*273+4)%13)>=0xd)then end
LevelQuest=(0x22a-0x229);
NameQuest=((Le[7]("zYzcsqzecVGtXsXtXe",(0x49),1)));
if Le[6](Le[10][4])~=1624958794 then error(0x5f28) end
NameMon=((Le[7]("VtbebbAcXcVtAtAbAcAYbV",(0x6f),5)));
if Le[6](Le[10][1])~=1352694202 then error(0x12eb) end
CFrameQuest=CFrame.new((1389.74451*1.0),(88.1519318+0x1-0x1),-(1298.90796+0x0),-(0.342042685+0x0),(0x206-0x206),(0.939684391+0x0),(0x312-0x312),(0x23d-0x23c),(0x4e-0x4e),
-(0.939684391*1.0),(0x25d-0x25d),-(0.342042685*1.0));
CFrameMon=CFrame.new((1354.347900390625+0x0),(87.27277374267578+0x0),-(1393.946533203125+0x0));
elseif MyLevel==((100+0x30d)-0x30d)or MyLevel<=(0x26*0x3+0x5)then
Mon=((Le[7]("sRtRtWfAfXfYfA",(0xa1),5)));
if Le[6](Le[10][2])~=2028994907 then error(0xaed9) end
LevelQuest=(0x13f-0x13d);
NameQuest=((Le[7]("RGbWbzbfYbDDRtRVRD",(0xe0),4)));
if Le[6](Le[10][3])~=3391097834 then error(0x2ad3) end
NameMon=((Le[7]("cbqRXeXYctecVD",(0x7e),1)));
if(((942*319+4)%68)==0x40)then end
CFrameQuest=CFrame.new((1389.74451*1.0),(88.1519318+0x0),-(1298.90796+0x1-0x1),-(0.342042685*1.0),(0xae-0xae),(0.939684391+0x1-0x1),(0x186-0x186),(0x104-0x103),(0x2f6-0x2f6),
-(0.939684391+0x0),(0x27-0x27),-(0.342042685+0x1-0x1));
CFrameMon=CFrame.new((1201.6412353515625+0x1-0x1),(144.57958984375*1.0),-(1550.0670166015625*1.0));
elseif MyLevel==((120+0x1f)-0x1f)or MyLevel<=(0x6*0x18+0x5)then
Mon=((Le[7]("WXRXRbYq",(0xf2),4)) .. (Le[7]("RqtWWqYq",(0xf2),4)) .. (Le[7]("DcDbDbse",(0xf2),4)) .. (Le[7]("YbReRYRf",(0xf2),4)) .. (Le[7]("RXRADs",(0xf2),4)));
LevelQuest=(0x1dc-0x1db);
NameQuest=((Le[7]("XXGqGAXscVeDAGeAbXbYDDtt",(0x74),1)));
NameMon=((Le[7]("RYbYbsDb",(0xd9),4)) .. (Le[7]("bbfcRbDb",(0xd9),4)) .. (Le[7]("ARAsAsff",(0xd9),4)) .. (Le[7]("DsbfDGDX",(0xd9),4)) .. (Le[7]("bYbtbe",(0xd9),4)));
CFrameQuest=CFrame.new(-(5039.58643+0x0),(27.3500385+0x0),(4324.68018+0x1-0x1),((0+0x2ce)-0x2ce),(0xad-0xad),-(0x183-0x182),(0x29d-0x29d),(0x363-0x362),(0x4d-0x4d),(0x361-0x360),(0x0-0x0),(0x20e-0x20e));
CFrameMon=CFrame.new(-(4881.23095703125*1.0),(22.65204429626465*1.0),(4273.75244140625*1.0));
elseif MyLevel==((150+0x81)-0x81)or MyLevel<=(0x146-0x98)then
Mon=((Le[7]("VXeeAGesbcRDfGAzDVYX",(0x2),2)));
if Le[6](Le[10][4])~=1624958794 then error(0xa25c) end
LevelQuest=(0x1cc-0x1cb);
if Le[6](Le[10][1])~=1352694202 then error(0x488b) end
NameQuest=((Le[7]("XDzDVRXDYYRDsRRY",(0x50),3)));
if Le[6](Le[10][2])~=2028994907 then error(0x78ec) end
NameMon=((Le[7]("fRfbfWtstYfVYWqtqDzR",(0x51),6)));
if Le[6](Le[10][3])~=3391097834 then error(0xc120) end
CFrameQuest=CFrame.new(-(4839.53027+0x0),(716.368591+0x1-0x1),-(2619.44165*1.0),(0.866007268+0x1-0x1),(0x1ad-0x1ad),(0.500031412+0x0),(0x1d5-0x1d5),(0x21e-0x21d),(0x1a2-0x1a2),
-(0.500031412+0x1-0x1),(0x0-0x0),(0.866007268+0x1-0x1));
if(((78*3223+4)%27)==0x8)then end
CFrameMon=CFrame.new(-(4953.20703125*1.0),(295.74420166015625+0x0),-(2899.22900390625*1.0));
elseif MyLevel==(0x1482-0x13d3)or MyLevel<=(0x1f7-0x13a)then
Mon=((Le[7]("sDzssqsseDcAXzccXqeceD",(0x46),1)));
if Le[6](Le[10][4])~=1624958794 then error(0x9866) end
LevelQuest=(0x51-0x4f);
NameQuest=((Le[7]("XtVeVqeRXsAzAYeW",(0xef),6)));
if(((2810*1211+2)%78)==0x2b)then end
NameMon=((Le[7]("qGsRttsRXRGGqczezRqtqe",(0x41),4)));
if(((3883*1821+3)%80)==0x2f)then end
CFrameQuest=CFrame.new(-(4839.53027+0x1-0x1),(716.368591+0x0),-(2619.44165+0x1-0x1),(0.866007268+0x1-0x1),(0x25-0x25),(0.500031412+0x1-0x1),(0x16d-0x16d),(0x34f-0x34e),(0x2a4-0x2a4),
-(0.500031412+0x0),(0x249-0x249),(0.866007268+0x0));
CFrameMon=CFrame.new(-(5259.8447265625+0x1-0x1),(391.3976745605469*1.0),-(2229.035400390625+0x1-0x1));
elseif MyLevel==((190+0x152)-0x152)or MyLevel<=(0x17ad-0x16dc)then
Mon=((Le[7]("tetGsXstzYzRqWzc",(0x55),6)));
LevelQuest=((1+0x1ee)-0x1ee);
if(((921*3180+1)%89)>=0x59)then end
NameQuest=((Le[7]("XzGqXfXWeVVqVVAAeADzDDRXYb",(0x83),1)));
if(((2738*663+3)%79)==0x36)then end
NameMon=((Le[7]("bDYeAGstRDtezqAs",(0x94),3)));
if Le[6](Le[10][1])~=1352694202 then error(0xaed8) end
CFrameQuest=CFrame.new((5308.93115+0x1-0x1),(1.65517521+0x1-0x1),(475.120514*1.0),-(0.0894274712+0x1-0x1),-(5.00292918e-9+0x1-0x1),
-(0.995993316+0x1-0x1),(1.60817859e-9*1.0),(0x19-0x18),-(5.16744869e-9*1.0),(0.995993316+0x0),-(2.06384709e-9+0x0),
-(0.0894274712+0x0));
CFrameMon=CFrame.new((5098.9736328125+0x0),-(0.3204058110713959+0x0),(474.2373352050781*1.0));
elseif MyLevel==(0x222-0x150)or MyLevel<=(0x72*0x2+0x15)then
Mon=((Le[7]("RYWDfbeVsXDGtzAtzR",(0x42),3)) .. (Le[7]("DYWRtbDeDcAGGsbsWz",(0x42),3)));
LevelQuest=(0x48-0x46);
NameQuest=((Le[7]("GWcXGsXbGfVAVceVesAWAYbfAX",(0xe4),6)));
NameMon=((Le[7]("RGYRtefRfV",(0x1d),1)) .. (Le[7]("YbYbfsttDG",(0x1d),1)) .. (Le[7]("DeWYtcttfs",(0x1d),1)) .. (Le[7]("WWYtfR",(0x1d),1)));
if Le[6](Le[10][2])~=2028994907 then error(0x6322) end
CFrameQuest=CFrame.new((5308.93115+0x1-0x1),(1.65517521+0x0),(475.120514+0x0),-(0.0894274712+0x1-0x1),-(5.00292918e-9*1.0),
-(0.995993316*1.0),(1.60817859e-9*1.0),(0x23-0x22),-(5.16744869e-9+0x1-0x1),(0.995993316+0x0),-(2.06384709e-9*1.0),
-(0.0894274712+0x0));
if Le[6](Le[10][3])~=3391097834 then error(0x29e8) end
CFrameMon=CFrame.new((5654.5634765625*1.0),(15.633401870727539*1.0),(866.2991943359375*1.0));
elseif MyLevel==(0x12b-0x31)or MyLevel<=(0x4a*0x2+0x7e)then
Mon=((Le[7]("DGDWRDRARtWefAqVfYfWfYsf",(0xb8),2)));
LevelQuest=(0x2f6-0x2f5);
if(((2584*857+4)%26)==0x9)then end
NameQuest=((Le[7]("WRRDRDRsRtRDDtRqDzDsYRWfYeYb",(0x81),5)));
if(((1638*2902+5)%87)>=0x57)then end
NameMon=((Le[7]("ADDeqGRfzDGeecVRbRseVGRs",(0x24),3)));
CFrameQuest=CFrame.new(-(1580.04663+0x1-0x1),(6.35000277+0x1-0x1),-(2986.47534*1.0),-(0.515037298*1.0),((0+0x24c)-0x24c),-(0.857167721+0x1-0x1),(0x320-0x320),((1+0x258)-0x258),(0x169-0x169),
(0.857167721+0x1-0x1),(0x0-0x0),-(0.515037298*1.0));
CFrameMon=CFrame.new(-(1820.21484375*1.0),(51.68385696411133+0x0),-(2740.6650390625*1.0));
elseif MyLevel==((275+0x24d)-0x24d)or MyLevel<=(0x28*0x7+0x13)then
Mon=((Le[7]("ReRWYRRzWqWVWYfsWc",(0x8c),6)));
if Le[6](Le[10][4])~=1624958794 then error(0xc64b) end
LevelQuest=(0x2b0-0x2ae);
if Le[6](Le[10][1])~=1352694202 then error(0x505c) end
NameQuest=((Le[7]("fGGYqVXVXtXceGecbbefbeRAReYt",(0x70),1)));
if(((2968*48+5)%66)==0x1a)then end
NameMon=((Le[7]("DtRbRRWXWcWsfDfVzq",(0xc1),2)));
CFrameQuest=CFrame.new(-(1580.04663+0x0),(6.35000277+0x0),-(2986.47534+0x0),-(0.515037298*1.0),(0xdb-0xdb),-(0.857167721*1.0),(0x228-0x228),(0x24-0x23),(0x1c8-0x1c8),
(0.857167721*1.0),((0+0x54)-0x54),-(0.515037298+0x1-0x1));
if Le[6](Le[10][2])~=2028994907 then error(0xf1a4) end
CFrameMon=CFrame.new(-(1292.838134765625+0x1-0x1),(56.380882263183594+0x0),-(3339.031494140625*1.0));
elseif MyLevel==(0x28*0x7+0x14)or MyLevel<=(0x378-0x234)then
Mon=((Le[7]("qcGsGfcDcsGW",(0x29),6)) .. (Le[7]("qtGRqAtfXsVq",(0x29),6)) .. (Le[7]("cecGcsXc",(0x29),6)));
LevelQuest=(0x29a-0x299);
if(((1163*3498+2)%52)==0x1d)then end
NameQuest=((Le[7]("fftVsRsqqWqcztqYGbXc",(0x79),2)));
if(((2479*3342+4)%58)==0x21)then end
NameMon=((Le[7]("zGtqtYtYfVfftDts",(0xa0),5)) .. (Le[7]("RfsYtRtztVfVfzte",(0xa0),5)));
CFrameQuest=CFrame.new(-(5313.37012+0x0),(10.9500084+0x0),(8515.29395+0x0),-(0.499959469+0x1-0x1),(0x37f-0x37f),(0.866048813*1.0),(0x163-0x163),(0x1e1-0x1e0),(0x0-0x0),
-(0.866048813*1.0),(0x53-0x53),-(0.499959469+0x1-0x1));
CFrameMon=CFrame.new(-(5411.16455078125*1.0),(11.081554412841797*1.0),(8454.29296875+0x1-0x1));
elseif MyLevel==(0x63*0x2+0x7f)or MyLevel<=(0x25fc-0x2486)then
Mon=((Le[7]("zVfezXzWzGGRGRcbbGGbVbeX",(0x39),1)));
LevelQuest=(0x22-0x20);
NameQuest=((Le[7]("btVfVtVYVebqAWbsAWAG",(0xe6),5)));
if Le[6](Le[10][3])~=3391097834 then error(0x6ca7) end
NameMon=((Le[7]("zGzGttWXGeGbqzcWcRXeXWcD",(0x1c),6)));
CFrameQuest=CFrame.new(-(5313.37012*1.0),(10.9500084*1.0),(8515.29395+0x1-0x1),-(0.499959469+0x1-0x1),(0x2b2-0x2b2),(0.866048813+0x0),(0x244-0x244),(0xbe-0xbd),(0x272-0x272),
-(0.866048813+0x0),((0+0x2a9)-0x2a9),-(0.499959469*1.0));
if(((850*1049+4)%97)>=0x61)then end
CFrameMon=CFrame.new(-(5802.8681640625*1.0),(86.26241302490234+0x0),(8828.859375+0x1-0x1));
elseif MyLevel==((375+0x153)-0x153)or MyLevel<=(0x405-0x276)then
Mon=((Le[7]("ReAXssbfGRXbbGsecfWWVAzeAGYzbD",(0xe3),3)));
LevelQuest=(0x20-0x1f);
NameQuest=((Le[7]("cccYceXscXVRVeeYesbcbGeb",(0xe6),6)));
NameMon=((Le[7]("ceqbqcGcGccXGWAsXfXbcWXqXsXtXz",(0x67),4)));
CFrameQuest=CFrame.new((61122.65234375+0x1-0x1),(18.497442245483+0x1-0x1),(1569.3997802734+0x1-0x1));
CFrameMon=CFrame.new((60878.30078125+0x0),(18.482830047607422+0x1-0x1),(1543.7574462890625*1.0));
if _G.Settings.Main[((Le[7]("scsXztGXVzcVXVXYeA",(0x4f),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x28ad-0x19d)then
(game:GetService(((Le[7]("ztYWVWYW",(0x71),3)) .. (Le[7]("bfWYcWGD",(0x71),3)) .. (Le[7]("bfRReWtD",(0x71),3)) .. (Le[7]("VtWYXYbD",(0x71),3)) .. (Le[7]("tD",(0x71),3))))).Remotes.CommF_:InvokeServer(((Le[7]("GAYbqVceYXRcfqcXDzcsXfsfGWqWDR",(0x51),3))),Vector3.new(
(61163.8515625+0x1-0x1),(11.6796875+0x1-0x1),(1819.7841796875*1.0)));
end
elseif MyLevel==((400+0x1cc)-0x1cc)or MyLevel<=(0xa5*0x2+0x77)then
Mon=((Le[7]("GfcVXXeWVWbDActz",(0x98),1)) .. (Le[7]("GRccctesVbbbADRq",(0x98),1)));
if(((2083*1191+1)%87)==0x6)then end
LevelQuest=((2+0xbb)-0xbb);
NameQuest=((Le[7]("sqsDztzVGzqRGtGDcVcqXGeW",(0x57),2)));
NameMon=((Le[7]("VcADDtRX",(0x7c),5)) .. (Le[7]("ARAqRqtW",(0x7c),5)) .. (Le[7]("VbAsRXRA",(0x7c),5)) .. (Le[7]("AeAzRYRV",(0x7c),5)));
if Le[6](Le[10][4])~=1624958794 then error(0xaa4e) end
CFrameQuest=CFrame.new((61122.65234375+0x0),(18.497442245483+0x0),(1569.3997802734+0x1-0x1));
if(((928*2400+6)%47)>=0x2f)then end
CFrameMon=CFrame.new((61922.6328125+0x1-0x1),(18.482830047607422+0x1-0x1),(1493.934326171875+0x1-0x1));
if _G.Settings.Main[((Le[7]("fcfVtfzscWsXsesWcA",(0x91),2)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x31e)-0x31e)then
(game:GetService(((Le[7]("DtbzbRDc",(0xdb),4)) .. (Le[7]("bADGDDbY",(0xdb),4)) .. (Le[7]("bYDqRAbY",(0xdb),4)) .. (Le[7]("bqbcDDDb",(0xdb),4)) .. (Le[7]("bY",(0xdb),4))))).Remotes.CommF_:InvokeServer(((Le[7]("efVseReqVbAfADefbDAbAcAfAVAVAG",(0xe7),5))),Vector3.new(
(61163.8515625*1.0),(11.6796875+0x1-0x1),(1819.7841796875*1.0)));
end
elseif MyLevel==((450+0xe2)-0xe2)or MyLevel<=(0x33f-0x165)then
Mon=((Le[7]("qYcGGRXAGGzXVzqfecAAVb",(0xf7),6)));
if Le[6](Le[10][1])~=1352694202 then error(0x83eb) end
LevelQuest=(0x1f0-0x1ef);
if Le[6](Le[10][2])~=2028994907 then error(0x619c) end
NameQuest=((Le[7]("WXWWtqfbzcGRsGsqGYstqccG",(0x84),2)));
NameMon=((Le[7]("XGqAXDADXGGeAzAsAzbXRq",(0x7c),1)));
CFrameQuest=CFrame.new(-(4721.88867+0x1-0x1),(843.874695+0x0),-(1949.96643*1.0),(0.996191859+0x1-0x1),-((0+0x246)-0x246),-(0.0871884301*1.0),(0x33-0x33),((1+0x12d)-0x12d),-(0x30-0x30),
(0.0871884301+0x1-0x1),(0x0-0x0),(0.996191859+0x0));
CFrameMon=CFrame.new(-(4710.04296875*1.0),(845.2769775390625+0x0),-(1927.3079833984375*1.0));
if _G.Settings.Main[((Le[7]("czqqqAGqAVVXctcGcW",(0x6c),4)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xe7*0x2+0x2542)then
(game:GetService(((Le[7]("VeXbXGXYVcVt",(0x93),4)) .. (Le[7]("XAcDXfVceDXf",(0x93),4)) .. (Le[7]("cDcYVqXzVA",(0x93),4))))).Remotes.CommF_:InvokeServer(((Le[7]("WfYsWRWqYbfffDzftDfbfcfffVfVfG",(0x97),5))),Vector3.new(
-(4607.82275+0x0),(872.54248*1.0),-(1667.55688+0x0)));
end
elseif MyLevel==(0xf*0x2+0x1bd)or MyLevel<=(0x11*0x1e+0xe)then
Mon=((Le[7]("sGstqqzfqfqq",(0x4a),6)));
LevelQuest=(0x18-0x16);
if Le[6](Le[10][3])~=3391097834 then error(0xc7c7) end
NameQuest=((Le[7]("cGcRcVXtccqWeXAVXYbbbcAX",(0xe7),6)));
if Le[6](Le[10][4])~=1624958794 then error(0xc7d4) end
NameMon=((Le[7]("AfefADAqAzbb",(0xbb),4)));
CFrameQuest=CFrame.new(-(7859.09814*1.0),(5544.19043*1.0),-(381.476196*1.0),-(0.422592998+0x1-0x1),(0x0-0x0),(0.906319618*1.0),(0x149-0x149),(0x54-0x53),(0x0-0x0),
-(0.906319618+0x0),(0x0-0x0),-(0.422592998*1.0));
if Le[6](Le[10][1])~=1352694202 then error(0x2a29) end
CFrameMon=CFrame.new(-(7678.48974609375+0x0),(5566.40380859375+0x0),-(497.2156066894531+0x1-0x1));
if _G.Settings.Main[((Le[7]("YqtqAsRtbDqtXWYYAY",(0x81),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x6de*0x2+0x1954)then
(game:GetService(((Le[7]("DGGRYqXRGc",(0xc8),3)) .. (Le[7]("eGDRsqbRqG",(0xc8),3)) .. (Le[7]("qGzDeGcDqc",(0xc8),3)) .. (Le[7]("XRVG",(0xc8),3))))).Remotes.CommF_:InvokeServer(((Le[7]("zeWGDteRGVeqGtDWDVRqttXDVVAGXf",(0xe4),3))),Vector3.new(
-(7894.6176757813+0x0),(5547.1416015625*1.0),-(380.29119873047+0x0)));
end
elseif MyLevel==(0x485-0x278)or MyLevel<=(0xf*0x24+0x9)then
Mon=((Le[7]("qXsWsAqXztVscqqbqDcGcX",(0x51),4)));
if(((881*3383+5)%94)==0x4d)then end
LevelQuest=(0x1dc-0x1db);
if Le[6](Le[10][2])~=2028994907 then error(0x4889) end
NameQuest=((Le[7]("XcXYVzVAbGRbAqezRRAfDGYq",(0x5),2)));
if(((2845*3412+1)%51)==0xa)then end
NameMon=((Le[7]("AcVceXVAVDqGVtAYAtbVbA",(0x66),5)));
if(((940*402+4)%80)==0x15)then end
CFrameQuest=CFrame.new(-(7906.81592+0x0),(5634.6626*1.0),-(1411.99194+0x0),(0x189-0x189),(0x27e-0x27e),-(0x150-0x14f),(0x0-0x0),(0x64-0x63),(0x0-0x0),(0x16-0x15),(0x363-0x363),(0x0-0x0));
if Le[6](Le[10][3])~=3391097834 then error(0x2c1a) end
CFrameMon=CFrame.new(-(7624.25244140625+0x1-0x1),(5658.13330078125*1.0),-(1467.354248046875+0x0));
elseif MyLevel==(0xf9*0x2+0x34)or MyLevel<=(0x4c7-0x257)then
Mon=((Le[7]("WXWWWstWfGDqfqsRGeqDXAXbXb",(0x11),1)));
if Le[6](Le[10][4])~=1624958794 then error(0x302d) end
LevelQuest=(0x2a0-0x29e);
if Le[6](Le[10][1])~=1352694202 then error(0x1822) end
NameQuest=((Le[7]("WDqDcRsDsYGfbDXDYWYDfRDY",(0x40),3)));
NameMon=((Le[7]("DzftGDfbWcRGAzVzDAceWGszcR",(0xf3),3)));
if Le[6](Le[10][2])~=2028994907 then error(0xfd97) end
CFrameQuest=CFrame.new(-(7906.81592*1.0),(5634.6626+0x0),-(1411.99194+0x0),((0+0x25d)-0x25d),(0x30a-0x30a),-(0x16-0x15),(0x9-0x9),(0xf-0xe),((0+0x296)-0x296),(0x3-0x2),((0+0x2cc)-0x2cc),(0x0-0x0));
if Le[6](Le[10][3])~=3391097834 then error(0x1465) end
CFrameMon=CFrame.new(-(7836.75341796875+0x1-0x1),(5645.6640625+0x0),-(1790.6236572265625+0x1-0x1));
elseif MyLevel==(0x3c*0x2+0x1f9)or MyLevel<=(0x41ea-0x3f61)then
Mon=((Le[7]("RRWqYDtWfzsVWqtXGzGWXtXWcb",(0x14),1)));
LevelQuest=((1+0x123)-0x123);
NameQuest=((Le[7]("GYXAcXXtcVcfcXcRGeXVeWVDVf",(0x50),5)));
NameMon=((Le[7]("sAzesWGAqDGRbXGAeqesbsAAAq",(0x51),1)));
if Le[6](Le[10][4])~=1624958794 then error(0xa7e2) end
CFrameQuest=CFrame.new((5259.81982+0x1-0x1),(37.3500175+0x0),(4050.0293*1.0),(0.087131381*1.0),(0x1ae-0x1ae),(0.996196866+0x1-0x1),(0x1ce-0x1ce),(0x1c-0x1b),(0x0-0x0),
-(0.996196866*1.0),(0x15a-0x15a),(0.087131381+0x0));
CFrameMon=CFrame.new((5551.02197265625+0x1-0x1),(78.90135192871094+0x0),(3930.412841796875*1.0));
elseif MyLevel>=(0x292-0x8)then
Mon=((Le[7]("eAVGXWVqVfXtRWbtAVeYeWbXbqbq",(0x99),4)));
LevelQuest=(0x101-0xff);
NameQuest=((Le[7]("sqsDztzVGzqRGecVGDceceXcAc",(0x50),2)));
NameMon=((Le[7]("qtGGGccsXXctGDzsAqeeAeAsAfeW",(0xe3),6)));
CFrameQuest=CFrame.new((5259.81982+0x1-0x1),(37.3500175+0x0),(4050.0293+0x0),(0.087131381+0x0),((0+0x330)-0x330),(0.996196866+0x0),(0x25-0x25),(0x111-0x110),(0x2b-0x2b),
-(0.996196866+0x1-0x1),(0x145-0x145),(0.087131381*1.0));
CFrameMon=CFrame.new((5441.95166015625*1.0),(42.50205993652344+0x0),(4950.09375*1.0));
end
elseif World2 then
if MyLevel==((700+0xb1)-0xb1)or MyLevel<=(0x645-0x371)then
Mon=((Le[7]("qGGeGtGzcsVV",(0x62),2)));
LevelQuest=(0x16c-0x16b);
NameQuest=((Le[7]("sWszzescVbXDcRcYXGVG",(0x48),1)));
if Le[6](Le[10][1])~=1352694202 then error(0x89d3) end
NameMon=((Le[7]("zDzfzRsbGXGW",(0x48),1)));
CFrameQuest=CFrame.new(-(429.543518+0x1-0x1),(71.7699966*1.0),(1836.18188*1.0),-(0.22495985*1.0),(0x0-0x0),-(0.974368095+0x0),(0x317-0x317),(0xd1-0xd0),(0x364-0x364),
(0.974368095*1.0),(0x208-0x208),-(0.22495985+0x1-0x1));
if Le[6](Le[10][2])~=2028994907 then error(0xabea) end
CFrameMon=CFrame.new(-(728.3267211914062+0x1-0x1),(52.779319763183594*1.0),(2345.7705078125+0x1-0x1));
elseif MyLevel==(0x2d8-0x3)or MyLevel<=((774+0x1f5)-0x1f5)then
Mon=((Le[7]("XWGAqcqsqzqRqeGXcb",(0x43),5)));
if(((1079*2634+1)%75)==0x37)then end
LevelQuest=((2+0x14f)-0x14f);
if Le[6](Le[10][3])~=3391097834 then error(0x3323) end
NameQuest=((Le[7]("YXYtWRWDsbDcYeYDWRWX",(0x8d),5)));
if Le[6](Le[10][4])~=1624958794 then error(0x6a22) end
NameMon=((Le[7]("VXAVDADVWzYXYGfGtz",(0xe4),1)));
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966+0x1-0x1),(1836.18188+0x1-0x1),-(0.22495985*1.0),(0x0-0x0),-(0.974368095+0x0),(0x110-0x110),(0x23-0x22),(0x0-0x0),
(0.974368095*1.0),(0x0-0x0),-(0.22495985+0x1-0x1));
CFrameMon=CFrame.new(-(1004.3244018554688*1.0),(80.15886688232422+0x1-0x1),(1424.619384765625+0x1-0x1));
elseif MyLevel==(0x45a1-0x429a)or MyLevel<=(0x15*0x26+0x1)then
Mon=((Le[7]("GGcDDGRDbGqYXeWRRGtDsc",(0x28),3)));
if(((2613*1872+4)%27)==0x0)then end
LevelQuest=(0x149-0x148);
NameQuest=((Le[7]("AtAtbbAVfYWYYWWVWbfX",(0xc6),1)));
if(((2616*1586+3)%38)==0x8)then end
NameMon=((Le[7]("csqbqcXDARAfVAeqbVbfRs",(0x75),1)));
CFrameQuest=CFrame.new((638.43811+0x0),(71.769989*1.0),(918.282898+0x1-0x1),(0.139203906*1.0),(0x26b-0x26b),(0.99026376+0x0),(0xfd-0xfd),(0x12-0x11),(0x1ad-0x1ad),-(0.99026376+0x0),
(0x3e-0x3e),(0.139203906*1.0));
CFrameMon=CFrame.new((1068.664306640625+0x0),(137.61428833007812+0x1-0x1),(1322.1060791015625*1.0));
elseif MyLevel==(0xd2*0x2+0x17c)or MyLevel<=(0x18b*0x2+0x54)then
Mon=((Le[7]("zYqXqbcXqWsGVXVeVWeReGeDVA",(0xf7),6)));
if(((2031*1323+2)%84)==0x2e)then end
NameQuest=((Le[7]("VfcqXcXWAzeeXAVWVcVA",(0x89),4)));
if Le[6](Le[10][1])~=1352694202 then error(0x448e) end
LevelQuest=((2+0x25d)-0x25d);
if(((492*2144+2)%47)==0x26)then end
NameMon=((Le[7]("ebVGVVXDVcVVVcYqbceAAsAsbX",(0x99),4)));
CFrameQuest=CFrame.new((632.698608+0x0),(73.1055908+0x0),(918.666321+0x1-0x1),-(0.0319722369*1.0),(8.96074881e-10+0x1-0x1),
-(0.999488771*1.0),(1.36326533e-10+0x1-0x1),(0x306-0x305),(8.92172336e-10+0x1-0x1),(0.999488771+0x0),-(1.07732087e-10*1.0),
-(0.0319722369*1.0));
CFrameMon=CFrame.new((73.07867431640625*1.0),(81.86344146728516+0x0),-(27.470672607421875+0x0));
elseif MyLevel==(0xa2*0x2+0x227)or MyLevel<=(0x4ac-0x129)then
Mon=((Le[7]("GeXVcqcA",(0x52),5)) .. (Le[7]("XAXqbcqX",(0x52),5)) .. (Le[7]("XGXqcbXW",(0x52),5)) .. (Le[7]("XtXWXXcG",(0x52),5)) .. (Le[7]("cf",(0x52),5)));
LevelQuest=(0x58-0x57);
NameQuest=((Le[7]("zqVzbYfVDqqRXbVqbtGbAXAs",(0x45),3)));
if(((2599*1608+3)%51)>=0x33)then end
NameMon=((Le[7]("zbtAfAtDfqfsDDsRfW",(0xa1),5)) .. (Le[7]("tzfcfqtVfqfYfAtG",(0xa1),5)));
CFrameQuest=CFrame.new(-(2440.79639*1.0),(71.7140732*1.0),-(3216.06812*1.0),(0.866007268+0x0),(0x0-0x0),(0.500031412+0x0),((0+0x340)-0x340),((1+0x286)-0x286),(0x182-0x182),
-(0.500031412*1.0),(0x2d4-0x2d4),(0.866007268+0x0));
if Le[6](Le[10][2])~=2028994907 then error(0xf354) end
CFrameMon=CFrame.new(-(2821.372314453125+0x1-0x1),(75.89727783203125+0x0),-(3070.089111328125+0x0));
elseif MyLevel==(0x3cd-0x49)or MyLevel<=(0x16*0x2b+0x3)then
Mon=((Le[7]("qczXsbzezeqXVtczGAqfqtcecccc",(0x4b),4)));
if(((75*781+2)%48)==0x2)then end
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Le[7]("WbqGqRqVGtqcGzXGXeVbXzXV",(0x10),6)));
if(((1259*2418+1)%95)==0x13)then end
NameMon=((Le[7]("fbAffesWDcVDqXGcWzcVqteXeWzc",(0xd9),3)));
if Le[6](Le[10][3])~=3391097834 then error(0x779b) end
CFrameQuest=CFrame.new(-(2440.79639+0x0),(71.7140732+0x1-0x1),-(3216.06812+0x0),(0.866007268+0x0),(0x18a-0x18a),(0.500031412+0x1-0x1),(0x33a-0x33a),(0xbd-0xbc),(0x0-0x0),
-(0.500031412+0x1-0x1),(0x224-0x224),(0.866007268*1.0));
CFrameMon=CFrame.new(-(1861.2310791015625+0x1-0x1),(80.17658233642578*1.0),-(3254.697509765625+0x1-0x1));
elseif MyLevel==((950+0x278)-0x278)or MyLevel<=(0x3ce0-0x3912)then
Mon=((Le[7]("GGeGefVAbsAz",(0xa7),1)));
if(((3276*3918+6)%39)==0x14)then end
LevelQuest=(0x17b-0x17a);
NameQuest=((Le[7]("RYYcRtWARWWDfefbtWsAtY",(0x77),6)));
NameMon=((Le[7]("tbsVsAzYqezR",(0x58),6)));
if Le[6](Le[10][4])~=1624958794 then error(0x6f0b) end
CFrameQuest=CFrame.new(-(5497.06152*1.0),(47.5923004+0x0),-(795.237061+0x0),-(0.29242146*1.0),(0x0-0x0),-(0.95628953*1.0),((0+0xba)-0xba),(0x328-0x327),(0x2dd-0x2dd),
(0.95628953*1.0),(0x1c2-0x1c2),-(0.29242146*1.0));
if(((1684*2516+6)%72)>=0x48)then end
CFrameMon=CFrame.new(-(5657.77685546875+0x0),(78.96973419189453+0x0),-(928.68701171875+0x0));
elseif MyLevel==(0x704-0x335)or MyLevel<=(0x18*0x29+0xf)then
Mon=((Le[7]("WVWsWGYRWzYGWe",(0x8d),5)));
LevelQuest=(0x184-0x182);
NameQuest=((Le[7]("AqVcVtbGAzRfWtYYWbWAff",(0xb8),1)));
if Le[6](Le[10][1])~=1352694202 then error(0xdd0a) end
NameMon=((Le[7]("fqtAtAsAsfsRsb",(0x66),6)));
CFrameQuest=CFrame.new(-(5497.06152+0x1-0x1),(47.5923004+0x0),-(795.237061+0x0),-(0.29242146+0x0),(0x141-0x141),-(0.95628953+0x0),(0x288-0x288),(0x4-0x3),((0+0x327)-0x327),
(0.95628953+0x1-0x1),(0x81-0x81),-(0.29242146*1.0));
if Le[6](Le[10][2])~=2028994907 then error(0x8c6d) end
CFrameMon=CFrame.new(-(6037.66796875*1.0),(32.18463897705078+0x1-0x1),-(1340.6597900390625+0x1-0x1));
elseif MyLevel==(0xc*0x2+0x3d0)or MyLevel<=((1049+0x18f)-0x18f)then
Mon=((Le[7]("VfWVescAWGRRbqYseVAfzbWt",(0x77),3)));
LevelQuest=(0x261-0x260);
if Le[6](Le[10][3])~=3391097834 then error(0x9e19) end
NameQuest=((Le[7]("bVbbDbDYbGYVYeYtRW",(0xaf),6)) .. (Le[7]("btDeDqRRbsYVYDYR",(0xaf),6)));
NameMon=((Le[7]("AcVfeqVtYRbYAGARAsbcDcbY",(0xb1),4)));
if(((557*3038+5)%79)>=0x4f)then end
CFrameQuest=CFrame.new((609.858826+0x1-0x1),(400.119904+0x0),-(5372.25928+0x1-0x1),-(0.374604106*1.0),(0x1e4-0x1e4),(0.92718488+0x0),(0x1ed-0x1ed),(0x1a-0x19),(0x2d1-0x2d1),
-(0.92718488+0x0),(0x0-0x0),-(0.374604106*1.0));
if Le[6](Le[10][4])~=1624958794 then error(0xc22e) end
CFrameMon=CFrame.new((549.1473388671875*1.0),(427.3870544433594+0x1-0x1),-(5563.69873046875+0x1-0x1));
elseif MyLevel==((1050+0x21)-0x21)or MyLevel<=((1099+0x20c)-0x20c)then
Mon=((Le[7]("bbbtDqRcRWRXRcAVWzWWtXtAtYtG",(0x7d),6)));
LevelQuest=(0x334-0x332);
if(((2475*3148+2)%53)>=0x35)then end
NameQuest=((Le[7]("fesbGXGD",(0x5c),1)) .. (Le[7]("tWsAqRqG",(0x5c),1)) .. (Le[7]("scsDGeqG",(0x5c),1)) .. (Le[7]("fbzfGRGf",(0x5c),1)) .. (Le[7]("sc",(0x5c),1)));
if(((2926*1730+2)%93)==0x31)then end
NameMon=((Le[7]("AXARAfbsDbbzbseqYWYbWzfcfAWt",(0x91),6)));
if(((361*272+5)%89)==0x51)then end
CFrameQuest=CFrame.new((609.858826+0x0),(400.119904+0x0),-(5372.25928*1.0),-(0.374604106+0x0),((0+0x31e)-0x31e),(0.92718488+0x0),(0x2b3-0x2b3),(0xd-0xc),(0x0-0x0),
-(0.92718488*1.0),(0x1c3-0x1c3),-(0.374604106*1.0));
if Le[6](Le[10][1])~=1352694202 then error(0xeab0) end
CFrameMon=CFrame.new((1142.7451171875+0x1-0x1),(475.6398010253906+0x0),-(5199.41650390625+0x0));
elseif MyLevel==(0x62d4-0x5e88)or MyLevel<=(0x3d78-0x3914)then
Mon=((Le[7]("bYececqtbRecVAVsAfbzbGbWbXbWAR",(0xe3),5)));
LevelQuest=(0x335-0x334);
if(((1710*1916+4)%48)==0x1d)then end
NameQuest=((Le[7]("eGADRWYcDtWXYzsffefAsezt",(0xda),1)));
NameMon=((Le[7]("qYfsYqqeDAbWVtAGscYAcWVResWXGA",(0x2d),3)));
if Le[6](Le[10][2])~=2028994907 then error(0x9ea9) end
CFrameQuest=CFrame.new(-(6064.06885+0x1-0x1),(15.2422857+0x1-0x1),-(4902.97852+0x0),(0.453972578+0x0),-(0x367-0x367),-(0.891015649+0x0),((0+0x67)-0x67),(0x28c-0x28b),-(0x49-0x49),
(0.891015649+0x0),((0+0x231)-0x231),(0.453972578*1.0));
if Le[6](Le[10][3])~=3391097834 then error(0x7a04) end
CFrameMon=CFrame.new(-(5707.4716796875*1.0),(15.951709747314453+0x0),-(4513.39208984375+0x0));
elseif MyLevel==(0xab63-0xa6fe)or MyLevel<=(0x24*0x20+0x16)then
Mon=((Le[7]("stzXzAqDGGqRqDtYcbXGVXeqeAXD",(0x7),6)));
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Le[7]("XeXtecVRbVAbAzbGDsDXDfYt",(0x2),2)));
NameMon=((Le[7]("AeVXVeVsefAcYWbRbVADAtbWbYbf",(0xa9),4)));
if Le[6](Le[10][4])~=1624958794 then error(0xd6eb) end
CFrameQuest=CFrame.new(-(6064.06885+0x0),(15.2422857*1.0),-(4902.97852*1.0),(0.453972578+0x1-0x1),-(0x273-0x273),-(0.891015649*1.0),(0x329-0x329),((1+0x294)-0x294),-(0x1df-0x1df),
(0.891015649+0x1-0x1),(0x198-0x198),(0.453972578*1.0));
if Le[6](Le[10][1])~=1352694202 then error(0x82bd) end
CFrameMon=CFrame.new(-(6341.36669921875*1.0),(15.951770782470703+0x1-0x1),-(5723.162109375+0x0));
elseif MyLevel==(0x190*0x2+0x177)or MyLevel<=(0x234*0x2+0x47)then
Mon=((Le[7]("zDqYGbGWqRsVcsVXVAVRXs",(0x6),6)));
LevelQuest=(0x323-0x322);
NameQuest=((Le[7]("zqtcfssqzbsAzqzVqtssqXzYzs",(0x32),4)));
NameMon=((Le[7]("zDAbbczGtsqzzAAezqVzzD",(0xd3),3)));
if Le[6](Le[10][2])~=2028994907 then error(0x70ef) end
CFrameQuest=CFrame.new(-(5428.03174+0x1-0x1),(15.0622921+0x1-0x1),-(5299.43457+0x1-0x1),-(0.882952213*1.0),(0x336-0x336),(0.469463557+0x0),(0x1c8-0x1c8),((1+0x248)-0x248),((0+0x37)-0x37),
-(0.469463557+0x1-0x1),(0x31c-0x31c),-(0.882952213*1.0));
CFrameMon=CFrame.new(-(5449.6728515625*1.0),(76.65874481201172+0x1-0x1),-(5808.20068359375*1.0));
elseif MyLevel==(0x21*0x24+0xc)or MyLevel<=(0x3f6d-0x3a8c)then
Mon=((Le[7]("RsRAWqYAWAtAqttXfesGzt",(0xaf),2)));
if(((1321*1343+4)%19)==0xc)then end
LevelQuest=(0x38-0x36);
if(((3707*1165+3)%30)>=0x1e)then end
NameQuest=((Le[7]("RDWcYYWqDGYAYDYfRbWAYefsfs",(0xf),5)));
NameMon=((Le[7]("VVWszAsqXDRqbsbectcbtf",(0xe7),3)));
CFrameQuest=CFrame.new(-(5428.03174*1.0),(15.0622921+0x0),-(5299.43457+0x0),-(0.882952213*1.0),(0x211-0x211),(0.469463557*1.0),(0x130-0x130),((1+0x6e)-0x6e),(0x0-0x0),
-(0.469463557*1.0),(0x0-0x0),-(0.882952213+0x1-0x1));
CFrameMon=CFrame.new(-(5213.33154296875+0x0),(49.73788070678711*1.0),-(4701.451171875+0x1-0x1));
elseif MyLevel==(0x1d*0x2b+0x3)or MyLevel<=(0x7*0xb6+0x0)then
Mon=((Le[7]("zAqRqeGecGccctGezYeXeeeteG",(0xf9),6)));
LevelQuest=(0x278-0x277);
NameQuest=((Le[7]("XVcVcDcAVYcWVqXbXWDX",(0x83),4)));
NameMon=((Le[7]("DeWWWRWtsYDXYGYctetXtRtWtA",(0x13),5)));
if(((125*3471+3)%83)==0x2)then end
CFrameQuest=CFrame.new((1037.80127*1.0),(125.092171+0x1-0x1),(32911.6016*1.0));
CFrameMon=CFrame.new((1212.0111083984375*1.0),(150.79205322265625+0x0),(33059.24609375+0x1-0x1));
if Le[6](Le[10][3])~=3391097834 then error(0xf909) end
if _G.Settings.Main[((Le[7]("sVzcsYtDWWGXcGcWqq",(0x38),6)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xc350-0x9c40)then
(game:GetService(((Le[7]("btDGDVRAWq",(0xf6),2)) .. (Le[7]("DcDDDqRYRz",(0xf6),2)) .. (Le[7]("DebWDeDbYz",(0xf6),2)) .. (Le[7]("RARW",(0xf6),2))))).Remotes.CommF_:InvokeServer(((Le[7]("zbzsGcqscDXXXAGAVseAeGAYAzAfDc",(0xe7),6))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542+0x1-0x1),(32852.83203125*1.0)));
end
elseif MyLevel==(0x580-0x85)or MyLevel<=(0x79c8-0x74b5)then
Mon=((Le[7]("sRtzttfGDsssfAfcfWzGzRzfsV",(0xa1),5)));
LevelQuest=(0x2a0-0x29e);
NameQuest=((Le[7]("tbRWYXWDYztYfctqtDzV",(0xb1),2)));
NameMon=((Le[7]("fDARtRXRWRqRcRVWAtWDRRtRRY",(0x50),3)));
if Le[6](Le[10][4])~=1624958794 then error(0x1ad2) end
CFrameQuest=CFrame.new((1037.80127+0x0),(125.092171+0x1-0x1),(32911.6016+0x0));
CFrameMon=CFrame.new((919.4786376953125*1.0),(43.54401397705078+0x0),(32779.96875*1.0));
if(((3486*1269+6)%68)>=0x44)then end
if _G.Settings.Main[((Le[7]("WAsqXDzGzsReDtAADf",(0x67),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x11170-0xea60)then
(game:GetService(((Le[7]("VAAcDYDGDRWqYbftfR",(0xde),1)) .. (Le[7]("bqeVDsDcRcWcYGtf",(0xde),1))))).Remotes.CommF_:InvokeServer(((Le[7]("AGAXDDRRWYYGWGztfesYsXseGRqRXD",(0xdf),1))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542*1.0),(32852.83203125*1.0)));
end
elseif MyLevel==(0x758-0x244)or MyLevel<=(0x5c2-0x96)then
Mon=((Le[7]("WtYtWGYzqVtAWYfsfGtftqsX",(0xc),4)));
LevelQuest=(0x10-0xf);
if Le[6](Le[10][1])~=1352694202 then error(0x8431) end
NameQuest=((Le[7]("qXcecXXbGeXVeWVDVfqb",(0x56),5)));
if(((2957*1618+5)%46)==0x1)then end
NameMon=((Le[7]("ctVeVzcbGGbRqqcscVDfRbXt",(0xf7),3)));
if Le[6](Le[10][2])~=2028994907 then error(0x60c0) end
CFrameQuest=CFrame.new((968.80957+0x1-0x1),(125.092171+0x1-0x1),(33244.125*1.0));
CFrameMon=CFrame.new((919.4385375976562+0x0),(129.55599975585938+0x0),(33436.03515625+0x1-0x1));
if Le[6](Le[10][3])~=3391097834 then error(0xa467) end
if _G.Settings.Main[((Le[7]("qeqbGzVGAscAcDcsAR",(0x4e),2)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x23*0x11d+0x19)then
(game:GetService(((Le[7]("befGDzfR",(0x13),3)) .. (Le[7]("zVtqszbY",(0x13),3)) .. (Le[7]("zVzXRzWY",(0x13),3)) .. (Le[7]("fetqzsGY",(0x13),3)) .. (Le[7]("WY",(0x13),3))))).Remotes.CommF_:InvokeServer(((Le[7]("DYRfReRAYWYcYAtYWAWeWftcfYtYtt",(0xf8),4))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542+0x0),(32852.83203125*1.0)));
end
elseif MyLevel==(0xa5a0-0xa073)or MyLevel<=(0x34b2-0x2f6d)then
Mon=((Le[7]("YWRWRzRtzcfDWAWWWtfDfWfX",(0xfa),4)));
if(((1963*1768+3)%69)==0x28)then end
LevelQuest=((2+0x31f)-0x31f);
if Le[6](Le[10][4])~=1624958794 then error(0x76ba) end
NameQuest=((Le[7]("tscRXGcfVecYeceVefeq",(0xfa),6)));
NameMon=((Le[7]("ctGRqtcbAYbceAVebzAYRRRt",(0x74),1)));
CFrameQuest=CFrame.new((968.80957+0x1-0x1),(125.092171+0x0),(33244.125+0x0));
if(((802*386+6)%47)>=0x2f)then end
CFrameMon=CFrame.new((1036.0179443359375+0x1-0x1),(181.4390411376953+0x1-0x1),(33315.7265625+0x1-0x1));
if _G.Settings.Main[((Le[7]("VeGAGfcAbYeRVXXbVG",(0x82),4)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x2ca*0x2+0x217c)then
(game:GetService(((Le[7]("XsVGeXAt",(0x39),2)) .. (Le[7]("XAeqeeeA",(0x39),2)) .. (Le[7]("XAeseVeY",(0x39),2)) .. (Le[7]("VXeqVAeq",(0x39),2)) .. (Le[7]("eY",(0x39),2))))).Remotes.CommF_:InvokeServer(((Le[7]("GAXcXWVDeeeqAcVfRcRWRqWVYAtDfW",(0x8e),1))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542*1.0),(32852.83203125*1.0)));
end
elseif MyLevel==((1350+0x267)-0x267)or MyLevel<=(0x5082-0x4b24)then
Mon=((Le[7]("ftYGWeYRWRfVqftYtefRfstftWtt",(0xa),4)));
LevelQuest=(0x20e-0x20d);
if(((2057*3762+6)%59)>=0x3b)then end
NameQuest=((Le[7]("AeXsVAVbVWbXeVARAqAV",(0xa7),4)));
if(((1233*3143+5)%92)>=0x5c)then end
NameMon=((Le[7]("qXVtezVtezeqGqbYVWeeeAVDbGAR",(0x5d),5)));
if Le[6](Le[10][1])~=1352694202 then error(0x4fdf) end
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818+0x0),-(6486.08984+0x0),-(0.933587909+0x0),((0+0xc1)-0xc1),-(0.358349502+0x1-0x1),((0+0x10a)-0x10a),(0xe-0xd),((0+0x7a)-0x7a),
(0.358349502*1.0),(0x0-0x0),-(0.933587909+0x0));
if Le[6](Le[10][2])~=2028994907 then error(0xf131) end
CFrameMon=CFrame.new((5966.24609375+0x0),(62.97002029418945*1.0),-(6179.3828125*1.0));
if Le[6](Le[10][3])~=3391097834 then error(0x9166) end
if _G.Settings.Main[((Le[7]("bYeWeebWcbWfDfRcWs",(0xb7),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x169)-0x169)then
(game:GetService(((Le[7]("AfbqbXDeRz",(0x7),2)) .. (Le[7]("bGbbAzDRDs",(0x7),2)) .. (Le[7]("bVAYbVbARs",(0x7),2)) .. (Le[7]("DeDY",(0x7),2))))).Remotes.CommF_:InvokeServer(((Le[7]("VsebeXAbetAcAzRzbbbzRVDWRAYRYX",(0xe3),2))),Vector3.new(
-(6508.5581054688+0x1-0x1),(5000.034996032715+0x0),-(132.83953857422*1.0)));
end
elseif MyLevel==(0xc*0x72+0x7)or MyLevel<=(0x76d-0x1dd)then
Mon=((Le[7]("YbRzDGRffDYRRbYtWbWfYV",(0x4),5)));
if Le[6](Le[10][4])~=1624958794 then error(0x4a72) end
LevelQuest=(0x18-0x16);
if(((2499*2888+3)%44)>=0x2c)then end
NameQuest=((Le[7]("zVGAtRYYbsRsbqVXqVze",(0x6e),3)));
if(((1680*1523+3)%63)==0xd)then end
NameMon=((Le[7]("fcceWbYDVYAzXWWqYXqeVV",(0x8e),3)));
if Le[6](Le[10][1])~=1352694202 then error(0x4750) end
CFrameQuest=CFrame.new((5667.6582*1.0),(26.7997818+0x0),-(6486.08984*1.0),-(0.933587909+0x0),((0+0x4b)-0x4b),-(0.358349502+0x0),((0+0x353)-0x353),(0x36f-0x36e),(0x2c4-0x2c4),
(0.358349502*1.0),(0x21b-0x21b),-(0.933587909+0x1-0x1));
CFrameMon=CFrame.new((5407.07373046875*1.0),(69.19437408447266+0x0),-(6880.88037109375*1.0));
elseif MyLevel==(0x5d6-0x45)or MyLevel<=(0x66a-0xc1)then
Mon=((Le[7]("fGsqGRVWqtXscDeXVXbDAc",(0x60),1)));
LevelQuest=(0x11e-0x11d);
if(((2568*3109+5)%84)==0x45)then end
NameQuest=((Le[7]("VReGAAetDDbcDcbYDGDtRfRDYctc",(0xe0),2)));
NameMon=((Le[7]("bWDzRcRsRtYGfVzsfVfbsq",(0xc5),2)));
CFrameQuest=CFrame.new(-(3054.44458+0x1-0x1),(235.544281*1.0),-(10142.8193*1.0),(0.990270376*1.0),-((0+0xfa)-0xfa),-(0.13915664+0x1-0x1),(0x276-0x276),(0x47-0x46),-(0x27f-0x27f),
(0.13915664+0x1-0x1),(0x1db-0x1db),(0.990270376+0x1-0x1));
CFrameMon=CFrame.new(-(3028.2236328125*1.0),(64.67451477050781*1.0),-(9775.4267578125+0x1-0x1));
elseif MyLevel>=((1450+0x8a)-0x8a)then
Mon=((Le[7]("fWfbtztfsVszteWDGXqzcbGtGf",(0x32),6)));
LevelQuest=(0x296-0x294);
NameQuest=((Le[7]("bfVcecbVARDtRDWYWfRVftfsstse",(0xb8),1)));
NameMon=((Le[7]("DcRADsYGYRYstDqeWYfsfAsqzG",(0xb0),2)));
if Le[6](Le[10][2])~=2028994907 then error(0x61b1) end
CFrameQuest=CFrame.new(-(3054.44458+0x0),(235.544281+0x0),-(10142.8193*1.0),(0.990270376*1.0),-(0xb-0xb),-(0.13915664+0x0),(0x0-0x0),(0x10-0xf),-(0x0-0x0),
(0.13915664*1.0),(0x1d0-0x1d0),(0.990270376+0x0));
CFrameMon=CFrame.new(-(3352.9013671875+0x0),(285.01556396484375+0x1-0x1),-(10534.841796875*1.0));
end
elseif World3 then
if MyLevel==(0x7c7-0x1eb)or MyLevel<=(0x1c0*0x2+0x274)then
Mon=((Le[7]("DYDqRYRYDY",(0xbd),6)) .. (Le[7]("DcDDbeeGRz",(0xbd),6)) .. (Le[7]("bbDtRbRYYA",(0xbd),6)) .. (Le[7]("DtYXYX",(0xbd),6)));
if Le[6](Le[10][3])~=3391097834 then error(0x2af9) end
LevelQuest=((1+0x69)-0x69);
NameQuest=((Le[7]("fRtGffsefYzAztqXstqWcXGRXXXXcX",(0x24),6)));
NameMon=((Le[7]("AeqtXXRWqX",(0xf9),3)) .. (Le[7]("sVDtfqqzeq",(0xf9),3)) .. (Le[7]("XVztscRWfq",(0xf9),3)) .. (Le[7]("VccYRq",(0xf9),3)));
if(((2509*1201+3)%32)==0xb)then end
CFrameQuest=CFrame.new(-(290.074677+0x0),(42.9034653+0x1-0x1),(5581.58984+0x1-0x1),(0.965929627+0x0),-((0+0x270)-0x270),-(0.258804798+0x0),(0x5b-0x5b),(0x23-0x22),-(0x108-0x108),
(0.258804798+0x1-0x1),(0x0-0x0),(0.965929627+0x0));
if Le[6](Le[10][4])~=1624958794 then error(0x6832) end
CFrameMon=CFrame.new(-(245.9963836669922+0x1-0x1),(47.30615234375+0x0),(5584.1005859375+0x1-0x1));
elseif MyLevel==(0x88a-0x295)or MyLevel<=(0x880-0x25a)then
Mon=((Le[7]("DcAsARAtbb",(0xce),4)) .. (Le[7]("AAWbRYbDbY",(0xce),4)) .. (Le[7]("AAAsAtbXDe",(0xce),4)) .. (Le[7]("ARAebb",(0xce),4)));
LevelQuest=(0x1ff-0x1fd);
NameQuest=((Le[7]("WWYbYXWRYWWztRWzfGfVsfftsctRtt",(0x7),4)));
NameMon=((Le[7]("zsqYGDcqGzqz",(0x38),6)) .. (Le[7]("zWqbGqGAzDtz",(0x38),6)) .. (Le[7]("zbqtqtqscVcs",(0x38),6)));
if Le[6](Le[10][1])~=1352694202 then error(0x88ea) end
CFrameQuest=CFrame.new(-(290.074677+0x0),(42.9034653*1.0),(5581.58984+0x0),(0.965929627+0x0),-((0+0xf8)-0xf8),-(0.258804798+0x0),((0+0x129)-0x129),((1+0x313)-0x313),-(0x12b-0x12b),
(0.258804798*1.0),(0x0-0x0),(0.965929627+0x1-0x1));
if(((1786*3132+1)%89)>=0x59)then end
CFrameMon=CFrame.new(-(187.3301544189453*1.0),(86.23987579345703+0x0),(6013.513671875+0x0));
elseif MyLevel==(0x2c8*0x2+0x97)or MyLevel<=(0x7a3-0x164)then
Mon=((Le[7]("qcXGcGeY",(0x5b),5)) .. (Le[7]("cRctAqbs",(0x5b),5)) .. (Le[7]("XVcAXbGt",(0x5b),5)) .. (Le[7]("GGccXcVz",(0x5b),5)) .. (Le[7]("czcfXc",(0x5b),5)));
LevelQuest=(0x40-0x3f);
if(((2319*2820+4)%58)==0x9)then end
NameQuest=((Le[7]("eeAYRWRbDzWtRbfffRsfsA",(0xde),1)));
if Le[6](Le[10][2])~=2028994907 then error(0xf051) end
NameMon=((Le[7]("eGAqAtAXRD",(0x1c),2)) .. (Le[7]("eWeeDWWeAs",(0x1c),2)) .. (Le[7]("VsAAbbWeAe",(0x1c),2)) .. (Le[7]("eeezAfAY",(0x1c),2)));
CFrameQuest=CFrame.new((5832.83594+0x1-0x1),(51.6806107*1.0),-(1101.51563*1.0),(0.898790359+0x0),-((0+0x2e5)-0x2e5),-(0.438378751+0x0),((0+0x335)-0x335),(0x2d8-0x2d7),-(0x23a-0x23a),
(0.438378751+0x1-0x1),(0xe2-0xe2),(0.898790359+0x0));
if Le[6](Le[10][3])~=3391097834 then error(0x57ba) end
CFrameMon=CFrame.new((6141.140625+0x1-0x1),(51.35136413574219+0x0),-(1340.738525390625+0x0));
elseif MyLevel==(0x23*0x2d+0x19)or MyLevel<=((1624+0x2b6)-0x2b6)then
Mon=((Le[7]("eRDXXfVceGeseVDR",(0x2b),2)) .. (Le[7]("XVVqXDbqRDVDAGeW",(0x2b),2)) .. (Le[7]("bfbeXVAeetRzeVAD",(0x2b),2)) .. (Le[7]("eVDDDzRqRf",(0x2b),2)));
NameQuest=((Le[7]("sYzXzqzsGDqVqfcecAVeet",(0x47),1)));
LevelQuest=(0x1fb-0x1f9);
NameMon=((Le[7]("WfRRWzWAYWtR",(0xfa),1)) .. (Le[7]("tDYDYfWVWXRb",(0xfa),1)) .. (Le[7]("WRRRWtWRYGfe",(0xfa),1)));
CFrameQuest=CFrame.new((5833.1147460938+0x0),(51.60498046875+0x0),-(1103.0693359375*1.0));
CFrameMon=CFrame.new((6616.41748046875*1.0),(441.7670593261719+0x0),(446.0469970703125*1.0));
elseif MyLevel==(0x65*0x2+0x58f)or MyLevel<=((1649+0x165)-0x165)then
Mon=((Le[7]("eAeetXfGYzDtsYzWqXfesXYGRzDtqR",(0x92),3)));
NameQuest=((Le[7]("zGfqfWttfWfzfzssztsAsAWt",(0x26),5)));
LevelQuest=(0x22-0x21);
NameMon=((Le[7]("tWtbtzzcssqcGczGtGGzczctVcVXct",(0x10),6)));
CFrameQuest=CFrame.new((5446.8793945313*1.0),(601.62945556641+0x0),(749.45672607422+0x1-0x1));
CFrameMon=CFrame.new((4685.25830078125+0x1-0x1),(735.8078002929688+0x0),(815.3425903320312*1.0));
elseif MyLevel==(0x128*0x2+0x422)or MyLevel<=(0x183*0x2+0x39d)then
Mon=((Le[7]("RGRRGGGRsGqDfXAtfqbRYGeRRX",(0x18),3)) .. (Le[7]("qYzVefVVcfeeDtsqeWqcftfq",(0x18),3)));
if Le[6](Le[10][4])~=1624958794 then error(0x2e9b) end
NameQuest=((Le[7]("RqYXccGqcqWtXzzfRfbYVWtY",(0x31),3)));
if Le[6](Le[10][1])~=1352694202 then error(0x7a25) end
LevelQuest=(0xa2-0xa0);
NameMon=((Le[7]("eXbDAzAebfceVWDfRqRDRDRbReRz",(0xf4),5)));
CFrameQuest=CFrame.new((5446.8793945313+0x0),(601.62945556641*1.0),(749.45672607422+0x0));
if(((2840*858+5)%38)==0x1d)then end
CFrameMon=CFrame.new((4729.09423828125+0x1-0x1),(590.436767578125+0x0),-(36.97627639770508+0x0));
elseif MyLevel==(0x3*0x236+0x2)or MyLevel<=(0x23*0x31+0x9)then
Mon=((Le[7]("fWGtARWRsRWDYRqW",(0x20),3)) .. (Le[7]("YRXDfRGRDRVRARcR",(0x20),3)));
LevelQuest=(0x2-0x1);
NameQuest=((Le[7]("zbGfGcGqGfGYXcVt",(0x5e),2)) .. (Le[7]("qeqcGAGcGcVXcsXe",(0x5e),2)));
if Le[6](Le[10][2])~=2028994907 then error(0x2374) end
NameMon=((Le[7]("GWsWzeWWDGzARtRG",(0xba),3)) .. (Le[7]("bRfseeGWsGqbetWX",(0xba),3)));
if(((1121*354+3)%94)>=0x5e)then end
CFrameQuest=CFrame.new((2180.54126+0x1-0x1),(27.8156815+0x1-0x1),-(6741.5498*1.0),-(0.965929747+0x1-0x1),(0x1eb-0x1eb),(0.258804798*1.0),((0+0x34d)-0x34d),(0x325-0x324),(0x0-0x0),
-(0.258804798+0x0),(0x348-0x348),-(0.965929747+0x1-0x1));
CFrameMon=CFrame.new((2286.0078125+0x1-0x1),(73.13391876220703+0x1-0x1),-(7159.80908203125*1.0));
elseif MyLevel==(0x9*0xbf+0x6)or MyLevel<=(0xf28a-0xeb9c)then
Mon=((Le[7]("eRbqbfAcAAAqccYtRRRD",(0x74),5)) .. (Le[7]("AAXGVzAzAeAfbqRsRqtR",(0x74),5)) .. (Le[7]("VzetbDcecDXVXeftfRYV",(0x74),5)));
if(((639*1912+4)%72)==0x0)then end
NameMon=((Le[7]("ftGfqDGsGYGVVs",(0xbe),5)) .. (Le[7]("tcGDGWqeeVXqqY",(0xbe),5)) .. (Le[7]("stGVqDGAGD",(0xbe),5)));
if Le[6](Le[10][3])~=3391097834 then error(0x8d23) end
NameQuest=((Le[7]("DbYAWAYDtqtssffb",(0x19),5)) .. (Le[7]("YzYcDtWctctYtAtG",(0x19),5)));
if(((1136*2491+2)%43)==0x15)then end
LevelQuest=((2+0x70)-0x70);
CFrameQuest=CFrame.new((2179.98828125+0x0),(28.731239318848*1.0),-(6740.0551757813+0x0));
if Le[6](Le[10][4])~=1624958794 then error(0xb741) end
CFrameMon=CFrame.new((3656.773681640625+0x0),(160.52406311035156*1.0),-(7001.5986328125+0x0));
elseif MyLevel==(0x5334-0x4c45)or MyLevel<=(0x7070-0x6969)then
Mon=((Le[7]("tbsWzXzeqVGYeXqfcqGWcbcXXVes",(0x54),2)));
if Le[6](Le[10][1])~=1352694202 then error(0x936c) end
LevelQuest=(0x272-0x271);
if Le[6](Le[10][2])~=2028994907 then error(0xd66d) end
NameQuest=((Le[7]("eAAYARbRVqAfbcRDDR",(0xf5),5)) .. (Le[7]("AAVAbzAeAbAtAVfs",(0xf5),5)));
if(((3507*736+6)%83)==0x22)then end
NameMon=((Le[7]("XDzRbReRVRfYbtsRDRzRXRbDVRqW",(0x90),3)));
CFrameQuest=CFrame.new(-(10581.6563+0x1-0x1),(330.872955+0x0),-(8761.18652+0x0),-(0.882952213+0x1-0x1),(0x0-0x0),(0.469463557+0x0),(0x0-0x0),(0x71-0x70),(0x2c3-0x2c3),
-(0.469463557+0x0),(0x1cc-0x1cc),-(0.882952213*1.0));
if(((634*1522+4)%54)==0x1c)then end
CFrameMon=CFrame.new(-(10407.5263671875+0x0),(331.76263427734375+0x0),-(8368.5166015625+0x1-0x1));
elseif MyLevel==(0x254*0x2+0x260)or MyLevel<=((1824+0x20e)-0x20e)then
Mon=((Le[7]("cRqWcAcqeAVzVzXVVVRWRtRVWcYztb",(0x83),1)));
LevelQuest=(0x287-0x285);
if(((2762*1869+4)%27)==0x3)then end
NameQuest=((Le[7]("teWRWsWDsbfXfetbfs",(0x15),4)) .. (Le[7]("YeteWqWffffVtXqR",(0x15),4)));
NameMon=((Le[7]("WbRRRVYVYVWeYtqqscfRWzfqtDtete",(0xf9),4)));
if Le[6](Le[10][3])~=3391097834 then error(0xa3b3) end
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*1.0),-(8761.18652+0x1-0x1),-(0.882952213+0x0),(0x1d-0x1d),(0.469463557+0x1-0x1),(0x10a-0x10a),(0x18e-0x18d),(0xf9-0xf9),
-(0.469463557+0x0),(0x262-0x262),-(0.882952213+0x0));
if Le[6](Le[10][4])~=1624958794 then error(0xa856) end
CFrameMon=CFrame.new(-(10994.701171875+0x1-0x1),(352.38140869140625*1.0),-(9002.1103515625+0x1-0x1));
elseif MyLevel==(0x1d3*0x2+0x37b)or MyLevel<=(0x28*0x2e+0x9)then
Mon=((Le[7]("GYcqXqeqeWAzcseGRtReWWWRYe",(0x96),1)));
if(((1430*1679+3)%60)>=0x3c)then end
LevelQuest=(0x174-0x173);
if(((3660*2868+2)%75)>=0x4b)then end
NameQuest=((Le[7]("XAqqXtXWbDes",(0x80),1)) .. (Le[7]("qqqqcWXzbbVc",(0x80),1)) .. (Le[7]("GsqVXAcz",(0x80),1)));
if(((1946*1830+5)%63)==0xb)then end
NameMon=((Le[7]("tRtGsWsGzGGGVDzWqXGDGcGfVf",(0x66),2)));
CFrameQuest=CFrame.new(-(13234.04+0x1-0x1),(331.488495+0x0),-(7625.40137*1.0),(0.707134247+0x0),-(0x18a-0x18a),-(0.707079291+0x1-0x1),((0+0xc0)-0xc0),(0x379-0x378),-(0x0-0x0),
(0.707079291+0x0),(0x0-0x0),(0.707134247+0x1-0x1));
if Le[6](Le[10][1])~=1352694202 then error(0x33ca) end
CFrameMon=CFrame.new(-(13274.478515625*1.0),(332.3781433105469+0x0),-(7769.58056640625+0x0));
elseif MyLevel==((1850+0x111)-0x111)or MyLevel<=((1899+0x28)-0x28)then
Mon=((Le[7]("YtYVYsWz",(0x8e),5)) .. (Le[7]("DzWGWeWq",(0x8e),5)) .. (Le[7]("DRWsWWWW",(0x8e),5)) .. (Le[7]("fqDtWXYe",(0x8e),5)) .. (Le[7]("DGYRWz",(0x8e),5)));
LevelQuest=((2+0x360)-0x360);
NameQuest=((Le[7]("DRDVRGVzsDsecGbz",(0xc4),3)) .. (Le[7]("RRVebGsttDcbXqqf",(0xc4),3)));
if Le[6](Le[10][2])~=2028994907 then error(0x729f) end
NameMon=((Le[7]("qWXYXVee",(0x5b),5)) .. (Le[7]("cRczczeY",(0x5b),5)) .. (Le[7]("czcqcGeG",(0x5b),5)) .. (Le[7]("AAGXcRVz",(0x5b),5)) .. (Le[7]("cbXbce",(0x5b),5)));
CFrameQuest=CFrame.new(-(13234.04+0x0),(331.488495+0x1-0x1),-(7625.40137+0x0),(0.707134247*1.0),-(0x2a3-0x2a3),-(0.707079291+0x0),(0x17a-0x17a),((1+0x203)-0x203),-(0x2b5-0x2b5),
(0.707079291*1.0),(0x0-0x0),(0.707134247+0x1-0x1));
if Le[6](Le[10][3])~=3391097834 then error(0x99f5) end
CFrameMon=CFrame.new(-(13680.607421875+0x0),(501.08154296875+0x0),-(6991.189453125*1.0));
elseif MyLevel==((1900+0x2b5)-0x2b5)or MyLevel<=(0x7bb-0x37)then
Mon=((Le[7]("efeVAsAVbVRVfWDtDtRRRRRRfW",(0xe3),2)));
if(((2281*180+3)%11)==0x7)then end
LevelQuest=(0x2-0x1);
NameQuest=((Le[7]("YVDDDtDbWARc",(0xe4),4)) .. (Le[7]("bADDbzDXWXDs",(0xe4),4)) .. (Le[7]("bfDfDVRXfY",(0xe4),4)));
NameMon=((Le[7]("YXsqVzcfcWAYcXDeVXVGqzffsR",(0xb2),3)));
if Le[6](Le[10][4])~=1624958794 then error(0xf5c0) end
CFrameQuest=CFrame.new(-(12680.3818+0x0),(389.971039+0x0),-(9902.01953+0x0),-(0.0871315002*1.0),(0x1ce-0x1ce),(0.996196866+0x1-0x1),(0x2af-0x2af),(0x17d-0x17c),((0+0x2ea)-0x2ea),
-(0.996196866*1.0),(0xec-0xec),-(0.0871315002*1.0));
if Le[6](Le[10][1])~=1352694202 then error(0xcd44) end
CFrameMon=CFrame.new(-(12256.16015625+0x0),(331.73828125+0x1-0x1),-(10485.8369140625+0x1-0x1));
elseif MyLevel==((1925+0x25e)-0x25e)or MyLevel<=((1974+0x167)-0x167)then
Mon=((Le[7]("ttzAqeqc",(0x62),1)) .. (Le[7]("zezbGXqf",(0x62),1)) .. (Le[7]("scYXcAqq",(0x62),1)) .. (Le[7]("scscqcqf",(0x62),1)));
if Le[6](Le[10][2])~=2028994907 then error(0x35d9) end
LevelQuest=((2+0x321)-0x321);
if Le[6](Le[10][3])~=3391097834 then error(0x18f2) end
NameQuest=((Le[7]("zctAtWteqVsqsczVsW",(0x32),4)) .. (Le[7]("fczcfttRsRsGzqcb",(0x32),4)));
if Le[6](Le[10][4])~=1624958794 then error(0x8217) end
NameMon=((Le[7]("RXYVWbtffzsR",(0x14),1)) .. (Le[7]("WWWVWARbzYzV",(0x14),1)) .. (Le[7]("YfWqWqtc",(0x14),1)));
CFrameQuest=CFrame.new(-(12680.3818*1.0),(389.971039+0x1-0x1),-(9902.01953+0x0),-(0.0871315002+0x1-0x1),(0x0-0x0),(0.996196866+0x0),(0x14d-0x14d),(0x303-0x302),(0x2f2-0x2f2),
-(0.996196866+0x1-0x1),(0x0-0x0),-(0.0871315002+0x0));
if Le[6](Le[10][1])~=1352694202 then error(0x96b7) end
CFrameMon=CFrame.new(-(13457.904296875+0x1-0x1),(391.545654296875+0x0),-(9859.177734375*1.0));
elseif MyLevel==(0xdfbb-0xd804)or MyLevel<=(0x316*0x2+0x1a3)then
Mon=((Le[7]("GcGfcYcVXVXAVeXAqfAXbqbAbcbsbV",(0xd5),6)));
if(((4053*3505+2)%51)==0x15)then end
LevelQuest=(0x13-0x12);
NameQuest=((Le[7]("DRtetczVzRseGbXbcfcRVfVAGV",(0x31),1)));
if(((849*3599+2)%35)==0x4)then end
NameMon=((Le[7]("DfWVYAtDtDzXWqtqGtqfXqcYXAeYVA",(0x14),1)));
if Le[6](Le[10][2])~=2028994907 then error(0x911a) end
CFrameQuest=CFrame.new(-(9479.2168+0x0),(141.215088+0x0),(5566.09277+0x1-0x1),(0x0-0x0),(0x0-0x0),(0x226-0x225),(0xd4-0xd4),(0x209-0x208),-(0x348-0x348),-(0x23c-0x23b),(0x9a-0x9a),((0+0x15d)-0x15d));
CFrameMon=CFrame.new(-(8763.7236328125+0x1-0x1),(165.72299194335938+0x0),(6159.86181640625*1.0));
elseif MyLevel==(0x18*0x53+0x8)or MyLevel<=(0xf*0x86+0xe)then
Mon=((Le[7]("AcAzbGDeRqDVeXYXWXWbftfRWe",(0x8e),6)));
if Le[6](Le[10][3])~=3391097834 then error(0xdf38) end
LevelQuest=(0x336-0x334);
NameQuest=((Le[7]("YzWWWDYsfbfXztttqYGbGAcfbY",(0xb),1)));
NameMon=((Le[7]("bqWeqAfWsfWcGAAbsDRtAzRXfA",(0xfd),3)));
if(((19*2393+2)%89)==0x55)then end
CFrameQuest=CFrame.new(-(9479.2168*1.0),(141.215088+0x0),(5566.09277+0x1-0x1),(0x0-0x0),(0x26d-0x26d),(0x3-0x2),(0x73-0x73),(0x59-0x58),-(0x210-0x210),-(0x22a-0x229),(0x138-0x138),((0+0x29c)-0x29c));
CFrameMon=CFrame.new(-(10144.1318359375*1.0),(138.62667846679688+0x0),(5838.0888671875+0x1-0x1));
elseif MyLevel==(0x98f-0x1a6)or MyLevel<=((2049+0x72)-0x72)then
Mon=((Le[7]("AeGbcWVzGeDcfbqDbtzsRXcA",(0x9d),3)));
LevelQuest=(0x25-0x24);
NameQuest=((Le[7]("eGXtcsXYXRVteXAWVfAGeDefYX",(0x95),4)));
if(((3235*3299+5)%92)>=0x5c)then end
NameMon=((Le[7]("WeDGWYYetXtRfqWAtYGXGYqs",(0x1),1)));
CFrameQuest=CFrame.new(-(9516.99316*1.0),(172.017181+0x0),(6078.46533+0x0),(0x1bc-0x1bc),(0x35d-0x35d),-(0x1d-0x1c),(0x0-0x0),(0x13-0x12),(0xba-0xba),(0x44-0x43),(0x81-0x81),((0+0x1dc)-0x1dc));
CFrameMon=CFrame.new(-(9505.8720703125*1.0),(172.10482788085938+0x0),(6158.9931640625+0x1-0x1));
elseif MyLevel==(0xe83a-0xe038)or MyLevel<=(0x23*0x2+0x7d4)then
Mon=((Le[7]("qfXAceXAcXXsczcXAVqfVWeAeeVf",(0x50),5)));
LevelQuest=(0x292-0x290);
NameQuest=((Le[7]("ebbXbqRARzWWWeRefcfzsssVWG",(0xd3),1)));
if Le[6](Le[10][4])~=1624958794 then error(0x95ae) end
NameMon=((Le[7]("sDzWqcqGXqAVcbctcActVcXWVAAf",(0x3c),2)));
if(((3660*2715+6)%11)==0x0)then end
CFrameQuest=CFrame.new(-(9516.99316*1.0),(172.017181+0x0),(6078.46533*1.0),(0x0-0x0),(0x174-0x174),-(0x23a-0x239),(0x2a0-0x2a0),(0x1e7-0x1e6),(0x21d-0x21d),((1+0x33b)-0x33b),((0+0x79)-0x79),(0x0-0x0));
CFrameMon=CFrame.new(-(9582.0224609375*1.0),(6.251527309417725+0x0),(6205.478515625*1.0));
elseif MyLevel==(0x13*0x6d+0x4)or MyLevel<=(0xf5fa-0xedc7)then
Mon=((Le[7]("ftzescGDGfcDAzGGeAVbAsbY",(0x55),1)));
if(((673*2966+1)%69)==0x42)then end
LevelQuest=(0x8d-0x8c);
if(((1743*3092+4)%36)==0xb)then end
NameQuest=((Le[7]("qRWYRYefezfzcsGGDqWceqXVqetAcV",(0x3f),3)));
if(((699*480+1)%46)>=0x2e)then end
NameMon=((Le[7]("WzYzWDWqYsWVqttztVftfftc",(0xb),4)));
if Le[6](Le[10][1])~=1352694202 then error(0xd098) end
CFrameQuest=CFrame.new(-(2104.3908691406+0x0),(38.104167938232*1.0),-(10194.21875+0x1-0x1),(0x9d-0x9d),(0x192-0x192),-(0x5-0x4),(0x25-0x25),((1+0x9d)-0x9d),((0+0x19e)-0x19e),(0x2d2-0x2d1),(0x0-0x0),((0+0x225)-0x225));
CFrameMon=CFrame.new(-(2143.241943359375+0x1-0x1),(47.72198486328125+0x0),-(10029.9951171875+0x0));
elseif MyLevel==(0x189c-0x1068)or MyLevel<=((2124+0x301)-0x301)then
Mon=((Le[7]("tqsVsbqX",(0xa5),2)) .. (Le[7]("sscetDts",(0xa5),2)) .. (Le[7]("tetcsbsG",(0xa5),2)) .. (Le[7]("fYtbsbsz",(0xa5),2)));
LevelQuest=(0x46-0x44);
if Le[6](Le[10][2])~=2028994907 then error(0xc4b2) end
NameQuest=((Le[7]("GRcGGfXeGYXAVRVeeRARVDbWDeDzbG",(0xd4),6)));
NameMon=((Le[7]("cVcYXDVfVzAW",(0x3d),2)) .. (Le[7]("czcfVGXWAVRW",(0x3d),2)) .. (Le[7]("XcXzVzeb",(0x3d),2)));
if(((4048*2538+3)%21)==0x7)then end
CFrameQuest=CFrame.new(-(2104.3908691406+0x1-0x1),(38.104167938232+0x0),-(10194.21875+0x1-0x1),(0x7-0x7),(0x1a2-0x1a2),-((1+0xb1)-0xb1),((0+0xb8)-0xb8),((1+0x164)-0x164),((0+0x1e9)-0x1e9),(0x2d1-0x2d0),(0xcd-0xcd),(0x0-0x0));
CFrameMon=CFrame.new(-(1859.35400390625+0x1-0x1),(38.10316848754883+0x0),-(10422.4296875+0x0));
elseif MyLevel==(0xa2d-0x1e0)or MyLevel<=((2149+0x71)-0x71)then
Mon=((Le[7]("XeXtVGAtRbeGAVAbAGRbfGDXDfYt",(0x2),2)));
if Le[6](Le[10][3])~=3391097834 then error(0x5f5f) end
LevelQuest=(0xc-0xb);
if Le[6](Le[10][4])~=1624958794 then error(0x2863) end
NameQuest=((Le[7]("XYcXVbXtRG",(0xfa),3)) .. (Le[7]("cYDXfbGteX",(0xfa),3)) .. (Le[7]("qDeGzbGtfX",(0xfa),3)) .. (Le[7]("eqcAetec",(0xfa),3)));
NameMon=((Le[7]("sRzszzWbtbsXsWsYseYefGGbGRGz",(0xae),5)));
if Le[6](Le[10][1])~=1352694202 then error(0x6123) end
CFrameQuest=CFrame.new(-(820.64825439453*1.0),(65.819526672363+0x0),-(10965.795898438*1.0),(0x0-0x0),(0x18a-0x18a),-(0x3-0x2),((0+0x297)-0x297),((1+0x76)-0x76),(0xc6-0xc6),(0x17-0x16),((0+0x29)-0x29),(0x368-0x368));
CFrameMon=CFrame.new(-(872.24658203125+0x1-0x1),(65.81957244873047*1.0),-(10919.95703125+0x1-0x1));
elseif MyLevel==((2150+0x33a)-0x33a)or MyLevel<=(0x4*0x225+0x3)then
Mon=((Le[7]("eRVVVbRG",(0x9e),4)) .. (Le[7]("ezXeVbeq",(0x9e),4)) .. (Le[7]("XeDbARVc",(0x9e),4)) .. (Le[7]("XeXYVWVX",(0x9e),4)) .. (Le[7]("XsVcXY",(0x9e),4)));
LevelQuest=(0x174-0x172);
NameQuest=((Le[7]("bWAtGGDb",(0xec),3)) .. (Le[7]("RRctbGXV",(0xec),3)) .. (Le[7]("eRztGqDb",(0xec),3)) .. (Le[7]("GDcsAGze",(0xec),3)) .. (Le[7]("bfGqVe",(0xec),3)));
NameMon=((Le[7]("sXzszeYXXe",(0x48),1)) .. (Le[7]("tDzDzGsseA",(0x48),1)) .. (Le[7]("sRzcztssGb",(0x48),1)) .. (Le[7]("fVzRzezG",(0x48),1)));
if Le[6](Le[10][2])~=2028994907 then error(0x9653) end
CFrameQuest=CFrame.new(-(820.64825439453+0x1-0x1),(65.819526672363*1.0),-(10965.795898438+0x1-0x1),(0x1f8-0x1f8),((0+0x275)-0x275),-(0x6a-0x69),(0x0-0x0),(0x18f-0x18e),(0x0-0x0),(0x2-0x1),(0x12c-0x12c),(0x0-0x0));
CFrameMon=CFrame.new(-(558.06103515625+0x1-0x1),(112.04895782470703+0x1-0x1),-(11290.7744140625*1.0));
elseif MyLevel==((2200+0xb)-0xb)or MyLevel<=(0xbaf-0x2ff)then
Mon=((Le[7]("fARzYVYtWVWtqbsRWzteteffsqtD",(0x5),4)));
LevelQuest=(0x26-0x25);
NameQuest=((Le[7]("fqYbYcYtfAYbWfWXWbzz",(0xff),4)));
NameMon=((Le[7]("ttWAWWfVfWtVGsqqtAsfsfsXzbsz",(0x1c),4)));
CFrameQuest=CFrame.new(-(2021.32007+0x1-0x1),(37.7982254*1.0),-(12028.7295+0x1-0x1),(0.957576931+0x0),-(8.80302053e-8*1.0),
(0.288177818*1.0),(6.9301187e-8+0x0),(0x25-0x24),(7.51931211e-8+0x0),-(0.288177818*1.0),-(5.2032135e-8*1.0),(0.957576931*1.0));
if(((3358*1960+2)%75)==0x0)then end
CFrameMon=CFrame.new(-(2374.13671875+0x0),(37.79826354980469+0x0),-(12125.30859375*1.0));
elseif MyLevel==(0x1d*0x4c+0x15)or MyLevel<=(0x48*0x2+0x839)then
Mon=((Le[7]("YGRYWcYetYqDfYfWtfqG",(0xb4),2)));
if Le[6](Le[10][3])~=3391097834 then error(0xe9dc) end
LevelQuest=(0x304-0x302);
NameQuest=((Le[7]("DzYDYtYARGfDtzfVfqDq",(0x98),5)));
NameMon=((Le[7]("ztGVqfcRqVsAXVVXVcct",(0xd),6)));
if(((610*1876+2)%48)==0x2e)then end
CFrameQuest=CFrame.new(-(2021.32007*1.0),(37.7982254*1.0),-(12028.7295+0x1-0x1),(0.957576931+0x0),-(8.80302053e-8+0x1-0x1),
(0.288177818*1.0),(6.9301187e-8+0x1-0x1),(0x15f-0x15e),(7.51931211e-8+0x0),-(0.288177818+0x0),-(5.2032135e-8*1.0),(0.957576931+0x0));
if(((529*1790+1)%79)==0x41)then end
CFrameMon=CFrame.new(-(1598.3070068359375+0x1-0x1),(43.773197174072266+0x0),-(12244.5810546875*1.0));
elseif MyLevel==(0xfee2-0xf618)or MyLevel<=(0x325*0x2+0x298)then
Mon=((Le[7]("XfGqqzXscVeYGqbqAcADRYDR",(0x74),1)));
if(((3023*895+5)%20)>=0x14)then end
LevelQuest=(0x355-0x354);
if Le[6](Le[10][4])~=1624958794 then error(0x5abf) end
NameQuest=((Le[7]("XRcqGWcAXzcqXecfXqbb",(0x78),4)));
if Le[6](Le[10][1])~=1352694202 then error(0x4a1f) end
NameMon=((Le[7]("YGYDWVYDtqqYfYfYtAtWsfGc",(0xa4),2)));
CFrameQuest=CFrame.new(-(1927.91602+0x0),(37.7981339*1.0),-(12842.5391+0x0),-(0.96804446+0x1-0x1),(4.22142143e-8+0x0),(0.250778586+0x1-0x1),
(4.74911062e-8+0x1-0x1),(0x26-0x25),(1.49904711e-8+0x0),-(0.250778586+0x0),(2.64211941e-8*1.0),-(0.96804446+0x1-0x1));
CFrameMon=CFrame.new(-(1887.8099365234375+0x0),(77.6185073852539+0x0),-(12998.3505859375+0x1-0x1));
elseif MyLevel==(0x2de*0x2+0x327)or MyLevel<=(0x3ab*0x2+0x1a5)then
Mon=((Le[7]("VVqzzReXGzXXAGqWVeDt",(0xf6),3)));
LevelQuest=(0x37d-0x37b);
NameQuest=((Le[7]("AtWDfqWWtVWRtAsesVfz",(0x6b),6)));
NameMon=((Le[7]("YcDDDGDAftVqttscGWcc",(0x59),3)));
if(((3287*1643+2)%71)==0x3a)then end
CFrameQuest=CFrame.new(-(1927.91602*1.0),(37.7981339+0x0),-(12842.5391+0x0),-(0.96804446+0x1-0x1),(4.22142143e-8+0x1-0x1),(0.250778586+0x0),
(4.74911062e-8*1.0),(0x342-0x341),(1.49904711e-8*1.0),-(0.250778586+0x1-0x1),(2.64211941e-8+0x0),-(0.96804446+0x1-0x1));
if Le[6](Le[10][2])~=2028994907 then error(0xcbd0) end
CFrameMon=CFrame.new(-(2216.188232421875+0x1-0x1),(82.884521484375*1.0),-(12869.2939453125*1.0));
elseif MyLevel==(0xb*0xd1+0x1)or MyLevel<=(0xc84-0x370)then
Mon=((Le[7]("zVzYztqzGDGqqzsGcWVcXzeVXG",(0x9),6)));
LevelQuest=(0xe9-0xe8);
NameQuest=((Le[7]("DfeqeDAtAVDzDVbzDtWR",(0xfc),2)));
if Le[6](Le[10][3])~=3391097834 then error(0xa01d) end
NameMon=((Le[7]("tVseGsGzqcbAGseteteqbfAbDR",(0x5b),1)));
if(((855*160+3)%36)>=0x24)then end
CFrameQuest=CFrame.new((233.22836303710938+0x0),(29.876001358032227*1.0),-(12201.2333984375+0x0));
if Le[6](Le[10][4])~=1624958794 then error(0xee95) end
CFrameMon=CFrame.new(-(21.55328369140625+0x1-0x1),(80.57499694824219*1.0),-(12352.3876953125+0x1-0x1));
elseif MyLevel==(0x82*0x2+0x811)or MyLevel<=(0x6e1c-0x64ef)then
Mon=((Le[7]("WRscYVRfWAWcWAfRfVtczs",(0xb7),2)) .. (Le[7]("RqYVYVYXYYfVsYGXfDsq",(0xb7),2)));
if(((628*2224+5)%45)>=0x2d)then end
LevelQuest=(0x1a4-0x1a2);
NameQuest=((Le[7]("AfbDfDsRcDcYfRVRzRqW",(0xc0),3)));
if(((688*3671+6)%36)>=0x24)then end
NameMon=((Le[7]("cYAbzqetcAWXYs",(0x65),3)) .. (Le[7]("XsDAGqVztcAXtt",(0x65),3)) .. (Le[7]("GWzbfqcfRbcXWs",(0x65),3)));
if Le[6](Le[10][1])~=1352694202 then error(0x861b) end
CFrameQuest=CFrame.new((233.22836303710938+0x1-0x1),(29.876001358032227+0x1-0x1),-(12201.2333984375+0x0));
if Le[6](Le[10][2])~=2028994907 then error(0x75f1) end
CFrameMon=CFrame.new((582.590576171875*1.0),(77.18809509277344+0x1-0x1),-(12463.162109375+0x1-0x1));
elseif MyLevel==(0xbcb-0x29d)or MyLevel<=((2374+0x102)-0x102)then
Mon=((Le[7]("qRVReRzRAYttfDARWRsDbY",(0xb0),3)));
if(((56*677+1)%22)==0x14)then end
LevelQuest=(0x9e-0x9d);
if Le[6](Le[10][3])~=3391097834 then error(0x1b00) end
NameQuest=((Le[7]("qAeGeReVAtecAtDcDVAD",(0xd2),6)));
NameMon=((Le[7]("beeVVebDAsXbVqbRAbAsAs",(0x6b),5)));
if Le[6](Le[10][4])~=1624958794 then error(0xfd0e) end
CFrameQuest=CFrame.new((150.5066375732422*1.0),(30.693693161010742*1.0),-(12774.5029296875*1.0));
CFrameMon=CFrame.new((165.1884765625+0x0),(76.05885314941406+0x1-0x1),-(12600.8369140625+0x0));
elseif MyLevel==(0x290*0x2+0x427)or MyLevel<=((2399+0x25e)-0x25e)then
Mon=((Le[7]("zWztqXqzqetfXsXcVeVGcf",(0xe),6)));
LevelQuest=(0x2eb-0x2e9);
NameQuest=((Le[7]("qqzsbDWXcfqVRGfWeeet",(0x96),3)));
if Le[6](Le[10][1])~=1352694202 then error(0xfcab) end
NameMon=((Le[7]("sttVfftWfWcRzfsszAzDzA",(0x2c),4)));
if(((593*735+2)%67)==0x0)then end
CFrameQuest=CFrame.new((150.5066375732422+0x0),(30.693693161010742+0x1-0x1),-(12774.5029296875+0x1-0x1));
if Le[6](Le[10][2])~=2028994907 then error(0x449c) end
CFrameMon=CFrame.new((134.86563110351562*1.0),(77.2476806640625+0x0),-(12876.5478515625*1.0));
elseif MyLevel==(0x2f5*0x2+0x376)or MyLevel<=(0x4248-0x38d0)then
Mon=((Le[7]("YtcGfbGWXGGbbzbzGeeDXzYq",(0x6b),3)));
LevelQuest=(0xe0-0xdf);
NameQuest=((Le[7]("ztsVtfsWtWqDsRzszezRVG",(0x3c),4)));
if Le[6](Le[10][3])~=3391097834 then error(0x4f3f) end
NameMon=((Le[7]("XzebVtAbAbebXqRcDARRReDq",(0xba),6)));
if Le[6](Le[10][4])~=1624958794 then error(0xd07e) end
CFrameQuest=CFrame.new(-(1150.0400390625*1.0),(20.378934860229492+0x0),-(14446.3349609375+0x1-0x1));
CFrameMon=CFrame.new(-(1310.5003662109375*1.0),(26.016523361206055+0x1-0x1),-(14562.404296875+0x1-0x1));
elseif MyLevel==(0x10*0x97+0x9)or MyLevel<=((2449+0x203)-0x203)then
Mon=((Le[7]("tzsessztceeqqqqzGbXR",(0x6c),2)));
LevelQuest=((2+0x19e)-0x19e);
NameQuest=((Le[7]("GbRcRGcGGzqfbtztAYVWGY",(0xd1),3)));
NameMon=((Le[7]("GtcXcfXWAXDsXsVteebb",(0x2e),2)));
if(((3267*423+4)%14)==0x4)then end
CFrameQuest=CFrame.new(-(1150.0400390625*1.0),(20.378934860229492+0x1-0x1),-(14446.3349609375+0x1-0x1));
if Le[6](Le[10][1])~=1352694202 then error(0x2ef8) end
CFrameMon=CFrame.new(-(880.2006225585938*1.0),(71.24776458740234+0x0),-(14538.609375*1.0));
elseif MyLevel==((2450+0x1c9)-0x1c9)or MyLevel<=((2474+0x9d)-0x9d)then
Mon=((Le[7]("fVRzYWWbqGtbWAWffRtRfD",(0x9),4)));
LevelQuest=(0x5-0x4);
NameQuest=((Le[7]("RtAGARbsbeYqDzRVRtWR",(0xeb),2)));
NameMon=((Le[7]("AzAYAqRYtcYYYtWztctqtX",(0xcc),1)));
if Le[6](Le[10][2])~=2028994907 then error(0xdcf1) end
CFrameQuest=CFrame.new(-(16547.748046875+0x0),(61.13533401489258+0x0),-(173.41360473632812*1.0));
if Le[6](Le[10][3])~=3391097834 then error(0xcce6) end
CFrameMon=CFrame.new(-(16442.814453125+0x1-0x1),(116.13899993896484+0x0),-(264.4637756347656*1.0));
elseif MyLevel==(0x165b7-0x15c0c)or MyLevel<=(0x11*0x94+0x8)then
Mon=((Le[7]("bsbteRVqDtYqRfWqfqRz",(0xa1),6)));
LevelQuest=(0xd3-0xd1);
if Le[6](Le[10][4])~=1624958794 then error(0xf7b7) end
NameQuest=((Le[7]("zcXsVAVGeYXzAqAWbcAA",(0xe5),6)));
NameMon=((Le[7]("YXRVDDDqWqWzzDRbWtWA",(0x89),5)));
if(((3465*2611+4)%25)>=0x19)then end
CFrameQuest=CFrame.new(-(16547.748046875+0x0),(61.13533401489258+0x0),-(173.41360473632812+0x1-0x1));
CFrameMon=CFrame.new(-(16901.26171875+0x1-0x1),(84.06756591796875+0x0),-(192.88906860351562+0x1-0x1));
elseif MyLevel==(0x14f5a-0x1457d)or MyLevel<=(0x308*0x2+0x3e5)then
Mon=((Le[7]("DRfstAtcRVzcfAfYfetefWzqzc",(0x1e),5)));
LevelQuest=(0x385-0x383);
if(((3269*1380+1)%72)>=0x48)then end
NameQuest=((Le[7]("tDsqstsYtGqDGzqVqqVX",(0xb8),5)));
if Le[6](Le[10][1])~=1352694202 then error(0x7433) end
NameMon=((Le[7]("zbfDtVtqRcsffVfDfWtXfRzczV",(0x9f),5)));
CFrameQuest=CFrame.new(-(16539.078125+0x0),(55.68632888793945+0x1-0x1),(1051.5738525390625*1.0));
CFrameMon=CFrame.new(-(16641.6796875+0x0),(235.7825469970703+0x0),(1031.282958984375+0x1-0x1));
elseif MyLevel==(0x1de2-0x13ec)or MyLevel<=((2574+0x1bb)-0x1bb)then
Mon=((Le[7]("DfDDYqYXWXDzbqfttqtqsVszsWsc",(0x68),6)));
if(((3539*2245+5)%25)>=0x19)then end
LevelQuest=((1+0x2cf)-0x2cf);
if Le[6](Le[10][2])~=2028994907 then error(0xd2e2) end
NameQuest=((Le[7]("qzzzqcqRcAqbGfGXGbet",(0x5f),4)));
if(((349*3790+4)%72)==0x46)then end
NameMon=((Le[7]("DcYGfetYzDzszbeAcGcRcGXAeqeY",(0x21),1)));
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289*1.0),(1576.69775390625+0x0));
CFrameMon=CFrame.new(-(16587.896484375*1.0),(154.21299743652344*1.0),(1533.40966796875*1.0));
elseif MyLevel==((2575+0x66)-0x66)or MyLevel>=(0xcb20-0xc0f8)then
Mon=((Le[7]("RqbtbDDADWtfYsRYYYRbWqYD",(0xdf),4)));
LevelQuest=(0x91-0x8f);
if Le[6](Le[10][3])~=3391097834 then error(0xf15b) end
NameQuest=((Le[7]("cfbAbsbRRcbbRDYXYYRs",(0xad),6)));
if Le[6](Le[10][4])~=1624958794 then error(0xb7e8) end
NameMon=((Le[7]("XzeXVAAeAGDGWWbAbtbWDfYW",(0xfa),2)));
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289+0x1-0x1),(1576.69775390625+0x1-0x1));
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x0),(1627.949951171875+0x1-0x1));
elseif MyLevel==(0xb6d0-0xaca8)or MyLevel>=(0x10a80-0x10040)then
Mon=((Le[7]("WDWeYVYDtWDYfszfscqzqfcs",(0x7),1)));
if(((3448*989+2)%74)>=0x4a)then end
LevelQuest=(0x39-0x37);
NameQuest=((Le[7]("fYGVGfGbXqGeXAVGVDXf",(0xf),6)));
NameMon=((Le[7]("WtWRtAfbtWfWYGzAzzGGGqqG",(0x49),6)));
if(((1695*269+2)%75)>=0x4b)then end
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289*1.0),(1576.69775390625+0x0));
if(((3364*2312+3)%58)==0x7)then end
CFrameMon=CFrame.new(-(16885.203125+0x0),(114.12911224365234+0x1-0x1),(1627.949951171875+0x0));
elseif MyLevel==(0x4bf*0x2+0xc3)or MyLevel>=(0xaa6-0x4d)then
Mon=((Le[7]("WWWbtVfetRfRRzzVztqzqszz",(0x4b),6)));
if(((637*1952+5)%59)>=0x3b)then end
LevelQuest=(0x3a-0x38);
NameQuest=((Le[7]("XsWesqsYzARXztsAYXez",(0xe5),3)));
NameMon=((Le[7]("XVcGGfcYczDqecXsVsXWeVVf",(0x83),4)));
CFrameQuest=CFrame.new(-(16661.890625+0x1-0x1),(105.2862319946289+0x0),(1576.69775390625+0x1-0x1));
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x1-0x1),(1627.949951171875*1.0));
elseif MyLevel==(0xbf1-0x197)or MyLevel>=(0x12e*0x2+0x862)then
Mon=((Le[7]("VRbfAGbtAccWeWARAXDARRDW",(0x71),5)));
LevelQuest=((2+0x272)-0x272);
NameQuest=((Le[7]("qbfttesYsGqfzWqqqRce",(0x7f),2)));
NameMon=((Le[7]("XVXqVtXsecVcGDAtbADDDbbD",(0xd2),6)));
if Le[6](Le[10][1])~=1352694202 then error(0x42ca) end
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289+0x0),(1576.69775390625+0x1-0x1));
if Le[6](Le[10][2])~=2028994907 then error(0xf9bd) end
CFrameMon=CFrame.new(-(16885.203125+0x1-0x1),(114.12911224365234+0x0),(1627.949951171875*1.0));
end
end
end
function Hop()
if Le[6](Le[10][3])~=3391097834 then error(0xd93f) end
local bQ3=((Le[11])(game:HttpGet(((Le[7]("zqcYGeWsGRGcRtWbReeYzeWsWtzbGDVAcqRYtVfz",(0xb6),3)) .. (Le[7]("zGVYsGRsDRbczRGbDGGWqGtsYReXzfRbtGsWWVGz",(0xb6),3)) .. (Le[7]("cGsWceXzAtqGAzXXRGWWfefzqDXcYtbAAqtYqeAs",(0xb6),3)) .. (Le[7]("zqqWtebztDGcetzVDccYGeGtWYccstGAqqDWYAWW",(0xb6),3))))))();
if Le[6](Le[10][4])~=1624958794 then error(0x58b9) end
bQ3:Teleport(game.PlaceId);
end
function isnil(K605e)
if Le[6](Le[10][1])~=1352694202 then error(0xddd9) end
return(Le[9])({4,1,12,1,19},{nil},K605e);
end
local function kRu(_rRP)
return math.floor(tonumber(_rRP)+(0.5*1.0));
end
if(((3366*298+2)%51)>=0x33)then end
Number=math.random((0x245-0x244),((1000000+0xe4)-0xe4));
if Le[6](Le[10][2])~=2028994907 then error(0x2fa6) end
spawn(function()
while wait(((1+0x286)-0x286))do
for Lhsq,_klq in pairs((game:GetService(((Le[7]("RWYVYtYeYRWDWDfcsG",(0xc0),2)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("AtbAbcXzeeAYbYbcbsAR",(0xea),5)))]then
if _klq.Name~=((Le[7]("WqWXff",(0xd9),2)))then
if not _klq:FindFirstChild(((Le[7]("YsfGWttGsGfqzqzftb",(0x65),6))))then
local qWyOV=Instance.new(((Le[7]("VVcccVcRXDXqVXXbVYAfVXeV",(0x82),4))),_klq);
qWyOV.Name=((Le[7]("AWeDeDAfeGbXbtbbbc",(0x67),5)));
qWyOV.ExtentsOffset=Vector3.new((0x0-0x0),((1+0xdc)-0xdc),(0xca-0xca));
qWyOV.Size=UDim2.new((0x0-0x0),(0x260-0x198),((0+0x12e)-0x12e),(0x2b0-0x292));
qWyOV.Adornee=_klq;
qWyOV.AlwaysOnTop=(((0x1+0x0)==0x1));
local be2ag=Instance.new(((Le[7]("cVqGsYebbcAfcbVXfz",(0x75),3))),qWyOV);
be2ag.Font=Enum.Font.GothamMedium;
be2ag.TextSize=(0x81-0x73);
be2ag.TextWrapped=((1<2));
be2ag.Size=UDim2.new((0x355-0x354),(0x0-0x0),((1+0x64)-0x64),(0x30a-0x30a));
be2ag.TextYAlignment=Enum.TextYAlignment.Top;
be2ag.BackgroundTransparency=(0x53-0x52);
be2ag.TextColor3=Color3.fromRGB((0x32e-0x22f),(0x7*0x24+0x3),((255+0x5d)-0x5d));
else
_klq.EspIsland.TextLabel.Text=_klq.Name..((Le[7]("qXzVzWqc",(0xd6),2)))..
kRu(
(((game:GetService(((Le[7]("WsfVAWqqsbDtYq",(0x5a),3))))).LocalPlayer.Character.Head.Position-_klq.Position)).Magnitude/
(0x1d6-0x1d3))..((Le[7]("tqtbsWsbqXqWqYsstX",(0x44),6)));
end
end
elseif _klq:FindFirstChild(((Le[7]("sDeGtAqzseVzsXtYYc",(0x9),3))))then
(_klq:FindFirstChild(((Le[7]("AXVRczqebYVXAAtfcG",(0x8a),3))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x2d6-0x2d5))do
for _Uj1S,_mQbjc in pairs((game:GetService(((Le[7]("VRAqRsDWDqYYWD",(0xd9),1))))):GetChildren())do
pcall(function()
if not isnil(_mQbjc.Character)then
if _G.Settings.Esp[((Le[7]("cWXzXceGVtbqYbbsDcRb",(0x1c),2)))]then
if not _mQbjc.Character.Head:FindFirstChild((((Le[7]("bWeceYbzADbDAebsbA",(0xbc),4)))..Number))then
local _CcrC=Instance.new(((Le[7]("RAWDYcYbYYYYYXfttDzsfXtY",(0x94),5))),_mQbjc.Character.Head);
_CcrC.Name=(Le[9])({12,1,4,1,1},{((Le[7]("YtRARcDzWqWDYzWAYc",(0x8a),5)))},Number);
_CcrC.ExtentsOffset=Vector3.new((0x312-0x312),(0x1ce-0x1cd),(0x8a-0x8a));
_CcrC.Size=UDim2.new((0x1c-0x1b),(0x3*0x42+0x2),(0xe-0xd),(0x14a-0x12c));
_CcrC.Adornee=_mQbjc.Character.Head;
_CcrC.AlwaysOnTop=((0x0==0x0));
local _FYVz=Instance.new(((Le[7]("qGqXqRGGqeXAVXXRXG",(0x1a),6))),_CcrC);
_FYVz.Font=Enum.Font.GothamSemibold;
_FYVz.FontSize=((Le[7]("sRszcfVYVcXe",(0x15),6)));
_FYVz.TextWrapped=((1<2));
_FYVz.Text=_mQbjc.Name..((Le[7]("zqfR",(0x22),1)))..
kRu(
(((game:GetService(((Le[7]("cYGWGeqDqWGRGW",(0x41),5))))).LocalPlayer.Character.Head.Position-
_mQbjc.Character.Head.Position)).Magnitude/(0x292-0x28f))..((Le[7]("efXtGtGDGfXVcfXfXz",(0x78),4)));
_FYVz.Size=UDim2.new(((1+0x7c)-0x7c),(0x20-0x20),(0x2bb-0x2ba),(0x9c-0x9c));
_FYVz.TextYAlignment=((Le[7]("fYWVWD",(0x1a),4)));
_FYVz.BackgroundTransparency=(0x87-0x86);
_FYVz.TextStrokeTransparency=(0.5+0x0);
if _mQbjc.Team==game.Players.LocalPlayer.Team then
_FYVz.TextColor3=Color3.fromRGB(((50+0x113)-0x113),(0x1e78-0x1db0),(0xd*0x2+0x18));
else
_FYVz.TextColor3=Color3.fromRGB((0x2ac-0x1e4),(0x3e8-0x3b6),(0x3*0x10+0x2));
end
else
_mQbjc.Character.Head[((Le[7]("XRXeecVXebVVAtbReV",(0xe8),6)))..Number].TextLabel.Text=_mQbjc.Name..((Le[7]("AfVXGc",(0xa6),1)))..
kRu(
(((game:GetService(((Le[7]("YXDYWDWetYfqtA",(0xff),1))))).LocalPlayer.Character.Head.Position-
_mQbjc.Character.Head.Position)).Magnitude/(0x3*0x1+0x0))..((Le[7]("DYDAYcYYYRDtbc",(0xa5),6)) .. (Le[7]("DDDARXbzVYYsWe",(0xa5),6)) .. (Le[7]("VsbGAqWGfA",(0xa5),6)))..
kRu(
_mQbjc.Character.Humanoid.Health*(0xe*0x2+0x48)/_mQbjc.Character.Humanoid.MaxHealth)..((Le[7]("WR",(0x56),1)));
end
elseif _mQbjc.Character.Head:FindFirstChild(((Le[7]("XtVGDXqbfDqsqzXceA",(0xfd),3)))..Number)then
(_mQbjc.Character.Head:FindFirstChild(((Le[7]("bRVYVAAXefVfeXVceA",(0x60),5)))..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait((0x16b-0x16a))do
for _BLbf,KEtV in pairs(game.Workspace.ChestModels:GetChildren())do
pcall(function()
if string.find(KEtV.Name,((Le[7]("RGRftAtXGs",(0xd5),3))))then
if _G.Settings.Esp[((Le[7]("eXeYYffzYGWtYtfDtY",(0xdc),1)))]then
if string.find(KEtV.Name,((Le[7]("bGeGeReqeV",(0xb0),4))))then
if not KEtV:FindFirstChild((((Le[7]("sWtDtDsAfYzYszst",(0x27),5)))..Number))then
local bGB=Instance.new(((Le[7]("GszfzsqXGcqYGtGGcVVAGtcs",(0x5c),4))),KEtV);
bGB.Name=(Le[9])({12,1,4,1,1},{((Le[7]("XqRzDzDfqzAWYYRY",(0x31),3)))},Number);
bGB.ExtentsOffset=Vector3.new((0x198-0x198),(0x25f-0x25e),(0x0-0x0));
bGB.Size=UDim2.new((0x211-0x210),(0x217-0x14f),((1+0x225)-0x225),(0x1e0-0x1c2));
bGB.Adornee=KEtV;
bGB.AlwaysOnTop=((1<2));
local sLW=Instance.new(((Le[7]("DRRbYGYRfeYVYbfGtR",(0xcb),2))),bGB);
sLW.Font=Enum.Font.Nunito;
sLW.FontSize=((Le[7]("DVDsAGeXAWDD",(0x1d),2)));
sLW.TextWrapped=(((0x1+0x0)==0x1));
sLW.Size=UDim2.new((0x39-0x38),(0x0-0x0),((1+0x57)-0x57),(0x324-0x324));
sLW.TextYAlignment=((Le[7]("fqsDqY",(0x5e),1)));
sLW.BackgroundTransparency=(0x197-0x196);
sLW.TextStrokeTransparency=(0.5+0x0);
if KEtV.Name==((Le[7]("GGeAeqVzeXVGbXVeVzeVeq",(0x5d),5)))then
sLW.TextColor3=Color3.fromRGB((0x95e-0x8f1),(0x12*0x6+0x1),(0xbe-0x51));
sLW.Text=((Le[7]("qqczeeeYbYAqceWWDXWWYcWq",(0x9f),1)))..((Le[7]("zecD",(0xd5),3)))..
kRu(
(((game:GetService(((Le[7]("zDXDXRcDGRRRYY",(0x50),3))))).LocalPlayer.Character.Head.Position-
KEtV.RootPart.Position)).Magnitude/(0x2d-0x2a))..((Le[7]("eRAqbVbqDfRVRXbbef",(0xbb),6)));
end
if KEtV.Name==((Le[7]("DVAGARbARfbfDVbWbz",(0xc7),4)))then
sLW.TextColor3=Color3.fromRGB(((173+0x80)-0x80),(0x4f0-0x452),(0x3f-0x2a));
sLW.Text=((Le[7]("bsWbRGDDAGRsYesfDbff",(0x47),3)))..((Le[7]("qqGW",(0x1c),4)))..
kRu(
(((game:GetService(((Le[7]("ffzezbsYzezzzR",(0xb0),5))))).LocalPlayer.Character.Head.Position-
KEtV.RootPart.Position)).Magnitude/(0x3*0x1+0x0))..((Le[7]("AsVzczcYcsVAXsVseG",(0x8a),4)));
end
if KEtV.Name==((Le[7]("GRzRqAzzqcqDGbXtGtceGfcq",(0x59),4)))then
sLW.TextColor3=Color3.fromRGB((0x2a8-0x294),((200+0x2d4)-0x2d4),(0x12c0-0x11f8));
sLW.Text=((Le[7]("sGsRsVzqtVWYqbGYcVcWcDXRGt",(0x1e),6)))..((Le[7]("YsRz",(0x39),2)))..
kRu(
(((game:GetService(((Le[7]("qAqsqYcbGDcfGR",(0x2e),6))))).LocalPlayer.Character.Head.Position-
KEtV.RootPart.Position)).Magnitude/(0x2*0x1+0x1))..((Le[7]("XbXsecVsAYbcbGeeXY",(0xdd),6)));
end
else
KEtV[((Le[7]("szzbzczsscGDcVzz",(0x3d),6)))..Number].TextLabel.Text=KEtV.Name..((Le[7]("zzzqzbzs",(0xda),2)))..
kRu(
(((game:GetService(((Le[7]("AbeqAqVtAAesAc",(0xb3),4))))).LocalPlayer.Character.Head.Position-
KEtV.RootPart.Position)).Magnitude/((3+0x37f)-0x37f))..((Le[7]("bqqbezeYADAsAfRADt",(0xa2),1)));
end
end
elseif KEtV:FindFirstChild(((Le[7]("eDDfqGbeWWcfzqXb",(0x9c),3)))..Number)then
(KEtV:FindFirstChild(((Le[7]("GbXAVDADbAbVbbDX",(0xa0),1)))..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait(((1+0x2f7)-0x2f7))do
for _slp,_yQIk1 in pairs(game.Workspace:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("GbGfGfARqccAXAeVeAbGVAVVVbez",(0xd5),5)))]then
if _yQIk1.Name and string.find(_yQIk1.Name,((Le[7]("sAszszzssq",(0xae),5))))then
if not _yQIk1.Handle:FindFirstChild((((Le[7]("zGbeVbGYqseGecRAVDqzbzRcDA",(0x2d),3)))..Number))then
local _M0N=Instance.new(((Le[7]("cWXecXcsebVbbYbfAeWXRcWX",(0x89),1))),_yQIk1.Handle);
_M0N.Name=(Le[9])({12,1,4,1,1},{((Le[7]("tctqsesWfDzbztGXqWzXcDXVqz",(0x2d),6)))},Number);
_M0N.ExtentsOffset=Vector3.new((0x0-0x0),(0x198-0x197),(0x358-0x358));
_M0N.Size=UDim2.new(((1+0xb2)-0xb2),(0x22*0x5+0x1e),(0x304-0x303),(0x1f8-0x1da));
_M0N.Adornee=_yQIk1.Handle;
_M0N.AlwaysOnTop=(((0x1+0x0)==0x1));
local _qXVxf=Instance.new(((Le[7]("sVfDtctXsDfqzfzszV",(0x26),5))),_M0N);
_qXVxf.Font=Enum.Font.GothamSemibold;
_qXVxf.FontSize=((Le[7]("zRqXtAfDsqzt",(0xa8),2)));
_qXVxf.TextWrapped=(((2-1)==0x1));
_qXVxf.Size=UDim2.new((0x11-0x10),((0+0xea)-0xea),(0x36a-0x369),(0x0-0x0));
_qXVxf.TextYAlignment=((Le[7]("VfeVVc",(0x9),6)));
_qXVxf.BackgroundTransparency=(0x113-0x112);
_qXVxf.TextStrokeTransparency=(0.5+0x1-0x1);
_qXVxf.TextColor3=Color3.fromRGB((0x1cf-0xd0),((255+0x80)-0x80),(0x12*0xe+0x3));
_qXVxf.Text=_yQIk1.Name..((Le[7]("VzAs",(0xa9),6)))..
kRu(
(((game:GetService(((Le[7]("WcWRYRfcfWtXsb",(0x10),1))))).LocalPlayer.Character.Head.Position-
_yQIk1.Handle.Position)).Magnitude/(0x3*0x1+0x0))..((Le[7]("XecRXtDGGVXDetfXVG",(0xbc),3)));
local uiY=game:GetService(((Le[7]("YbYsWttXtDtVfWszszzDGXzR",(0x52),6))));
local _N7MXU={Color3.fromRGB((0x44*0x2+0x77),(0x2bc-0x2bc),(0x380-0x380)),Color3.fromRGB((0x18*0x2+0xcf),(0xa6b-0x9ec),(0x78-0x78)),
Color3.fromRGB(((255+0x88)-0x88),(0x3da-0x2db),(0xbe-0xbe)),Color3.fromRGB(((0+0x226)-0x226),(0x9*0x2+0xed),(0x11-0x11)),
Color3.fromRGB(((0+0xd)-0xd),(0x0-0x0),(0x56*0x2+0x53)),Color3.fromRGB((0x1f*0x2+0xd),(0x348-0x348),(0x1144-0x10c2)),
Color3.fromRGB((0x1030-0xf9c),(0x138-0x138),(0x3c2-0x2ef))};
local _QmjW=TweenInfo.new((0x16-0x15),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while((0x0==0x0))do
for _iRa,PRl6 in ipairs(_N7MXU)do
local SIW2i=uiY:Create(_qXVxf,_QmjW,{
TextColor3=PRl6
});
SIW2i:Play();
SIW2i.Completed:Wait();
end
end
end))();
else
_yQIk1.Handle[((Le[7]("GesefXRcWcXGDsesqfXzRWDYDY",(0x21),3)))..Number].TextLabel.Text=_yQIk1.Name..((Le[7]("YtRs",(0x3a),2)))..
kRu(
(((game:GetService(((Le[7]("fRtGsetDzbzXGA",(0x92),2))))).LocalPlayer.Character.Head.Position-
_yQIk1.Handle.Position)).Magnitude/(0x1d9-0x1d6))..((Le[7]("fzWqRqDWDzYbRzYzWc",(0xeb),4)));
end
end
elseif _yQIk1.Handle:FindFirstChild(((Le[7]("bsRqDWRefDYRWXYtfestfDffqG",(0xb2),2)))..Number)then
(_yQIk1.Handle:FindFirstChild(((Le[7]("RqWWfWsYfVscssGAcWGccAczVt",(0x1d),1)))..Number)):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x0-0x0))do
for IlD,Ks8 in pairs(game.Workspace._WorldOrigin:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("zsYDRVAzYRRVVGXWWbccsRbefqcs",(0x85),3)))]then
if string.find(Ks8.Name,((Le[7]("sDsAzWqGts",(0x5f),6))))then
if not Ks8.Handle:FindFirstChild((((Le[7]("VczGRsqfsRcRfbtVVXXXtsqffR",(0x62),3)))..Number))then
local FFK=Instance.new(((Le[7]("zecbqRffWqWcVbRDqtGsbXtA",(0xd),3))),Ks8.Handle);
FFK.Name=(Le[9])({12,1,4,1,1},{((Le[7]("zGfctsszfttXfWzXtYsWsXzYsV",(0x24),5)))},Number);
FFK.ExtentsOffset=Vector3.new((0x0-0x0),((1+0x299)-0x299),((0+0x193)-0x193));
FFK.Size=UDim2.new(((1+0x2e8)-0x2e8),((200+0x15d)-0x15d),(0x5-0x4),(0xd*0x2+0x4));
FFK.Adornee=Ks8.Handle;
FFK.AlwaysOnTop=((not(0x1==0x0)));
local A5r=Instance.new(((Le[7]("tttGfXffzRsRstszst",(0x2d),4))),FFK);
A5r.Font=Enum.Font.GothamSemibold;
A5r.FontSize=((Le[7]("AeeYVYVDGWGX",(0xe3),5)));
A5r.TextWrapped=((1<2));
A5r.Size=UDim2.new((0x1ee-0x1ed),((0+0x18c)-0x18c),(0x20-0x1f),(0x69-0x69));
A5r.TextYAlignment=((Le[7]("GqeDeY",(0xae),1)));
A5r.BackgroundTransparency=(0x5b-0x5a);
A5r.TextStrokeTransparency=(0.5+0x0);
A5r.TextColor3=Color3.fromRGB((0x3fc-0x2fd),(0x7c*0x2+0x7),(0x5d*0x2+0x45));
A5r.Text=Ks8.Name..((Le[7]("GWDWVGWztVzXcDVAXW",(0x46),3)))..((Le[7]("YsRz",(0x39),2)))..
kRu(
(((game:GetService(((Le[7]("sszAzcqzqqGVqG",(0x46),6))))).LocalPlayer.Character.Head.Position-
Ks8.Handle.Position)).Magnitude/(0xb-0x8))..((Le[7]("RbYqRfWqYVYfWtsRGV",(0xc4),2)));
local acVt=game:GetService(((Le[7]("AtDqYbfWqqzVcDbsVetDbsfG",(0x7b),3))));
local _qf1={Color3.fromRGB((0x20*0x2+0xbf),(0x127-0x127),(0x2e4-0x2e4)),Color3.fromRGB((0x15*0xc+0x3),(0x5*0x19+0x2),(0xe3-0xe3)),
Color3.fromRGB((0x14eb-0x13ec),((255+0x2f)-0x2f),((0+0x180)-0x180)),Color3.fromRGB(((0+0x24d)-0x24d),(0x306-0x207),(0x39-0x39)),
Color3.fromRGB(((0+0x63)-0x63),((0+0x2c8)-0x2c8),(0x3c7-0x2c8)),Color3.fromRGB((0x11*0x4+0x7),((0+0x96)-0x96),(0x19*0x2+0x50)),
Color3.fromRGB((0x39c-0x308),(0x1d3-0x1d3),(0x1dac-0x1cd9))};
local _eZfbm=TweenInfo.new((0xe-0xd),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while((1<2))do
for _lgLxC,oWFjK in ipairs(_qf1)do
local o9P=acVt:Create(A5r,_eZfbm,{
TextColor3=oWFjK
});
o9P:Play();
o9P.Completed:Wait();
end
end
end))();
else
Ks8.Handle[((Le[7]("sDWzfbzDtftqscsVqzsDsYzWze",(0x29),4)))..Number].TextLabel.Text=Ks8.Name..((Le[7]("fsWz",(0x19),2)))..
kRu(
(((game:GetService(((Le[7]("ccqXqtGqqXGGGX",(0xc5),5))))).LocalPlayer.Character.Head.Position-
Ks8.Handle.Position)).Magnitude/(0x3*0x1+0x0))..((Le[7]("DVAeVeVqVVefeVAVAb",(0xa0),4)));
end
end
elseif Ks8.Handle:FindFirstChild(((Le[7]("fczGGsqfARcRVbtVfXXXesqfVR",(0xe2),3)))..Number)then
(Ks8.Handle:FindFirstChild(((Le[7]("sXWYfczXtbfWtttzqYsXsezAzq",(0x24),4)))..Number)):Destroy();
end
end);
end
end
end);
if(((3376*2098+4)%73)>=0x49)then end
spawn(function()
while wait((0xca-0xc9))do
for _HDSap,_m3jTH in pairs(game.Workspace:GetChildren())do
pcall(function()
if _m3jTH.Name==((Le[7]("eXGYcscXXcXfAR",(0x49),2)))or _m3jTH.Name==((Le[7]("YAAfDqbeDVDsWW",(0xf7),2)))then
if _G.Settings.Esp[((Le[7]("VDfGfDGGfReXetDcRYDX",(0x28),3)))]then
if not _m3jTH:FindFirstChild((((Le[7]("zGfctsstfVfYtezYss",(0xa4),5)))..Number))then
local STaR=Instance.new(((Le[7]("WeWbsRGfXqfcAbADftqsGXAA",(0xbd),3))),_m3jTH);
STaR.Name=(Le[9])({12,1,4,1,1},{((Le[7]("DWWDWDDXYstqfWtffV",(0x97),5)))},Number);
STaR.ExtentsOffset=Vector3.new(((0+0xfb)-0xfb),(0xd-0xc),((0+0x211)-0x211));
STaR.Size=UDim2.new((0x9-0x8),(0x448-0x380),(0x143-0x142),(0xb*0x2+0x8));
STaR.Adornee=_m3jTH;
STaR.AlwaysOnTop=(((0x1+0x0)==0x1));
local ZWx=Instance.new(((Le[7]("AeVGAzbsWGRGDGWXYe",(0xc1),1))),STaR);
ZWx.Font=Enum.Font.GothamSemibold;
ZWx.FontSize=((Le[7]("sctGfetzGDGY",(0x31),4)));
ZWx.TextWrapped=((0x0==0x0));
ZWx.Size=UDim2.new(((1+0x23d)-0x23d),(0x2a5-0x2a5),(0x19-0x18),(0x130-0x130));
ZWx.TextYAlignment=((Le[7]("fRWXWb",(0x19),4)));
ZWx.BackgroundTransparency=(0x215-0x214);
ZWx.TextStrokeTransparency=(0.5+0x0);
ZWx.TextColor3=Color3.fromRGB((0x24*0x7+0x3),(0x3d0-0x36c),(0x227-0x1c3));
if _m3jTH.Name==((Le[7]("tqRAYYRzYsWDse",(0xcd),2)))then
ZWx.Text=((Le[7]("cYqeqGGAAqXzGscqGtXVcf",(0x68),4)))..((Le[7]("qAcG",(0x22),4)))..
kRu(
(((game:GetService(((Le[7]("bYYfRzRqeXVefV",(0x3e),3))))).LocalPlayer.Character.Head.Position-_m3jTH.Position)).Magnitude/
(0x4e-0x4b))..((Le[7]("qYsWfWfAfYsctYsYst",(0x26),4)));
ZWx.TextColor3=Color3.fromRGB((0xfa-0xd2),(0x22*0x1+0x6),(0xe*0x2+0xe3));
end
if _m3jTH.Name==((Le[7]("WbbsRcDbRAYqft",(0xe5),2)))then
ZWx.Text=((Le[7]("GqcVGRcDXcezDfVzeeAz",(0x37),2)))..((Le[7]("AADe",(0x92),6)))..
kRu(
(((game:GetService(((Le[7]("esAbARbfAbDtDz",(0xf7),5))))).LocalPlayer.Character.Head.Position-_m3jTH.Position)).Magnitude/
(0x280-0x27d))..((Le[7]("bfetXtXDXfeVVfefez",(0x98),4)));
ZWx.TextColor3=Color3.fromRGB(((255+0x224)-0x224),(0x1d*0x2+0x2a),(0x4b0-0x44c));
end
else
_m3jTH[((Le[7]("AqARVqtRsGbWGqXDeX",(0xf8),3)))..Number].TextLabel.Text=_m3jTH.Name..((Le[7]("VfbzbcVz",(0x86),1)))..
kRu(
(((game:GetService(((Le[7]("GVeWVWAVbebGDe",(0xae),1))))).LocalPlayer.Character.Head.Position-_m3jTH.Position)).Magnitude/
(0x72-0x6f))..((Le[7]("eVXeGeGqGVcfcVXVXb",(0x70),4)));
end
elseif _m3jTH:FindFirstChild(((Le[7]("zYzAGGGcGDzWcsXYGe",(0x27),6)))..Number)then
(_m3jTH:FindFirstChild(((Le[7]("AVAqbWbfDcAeRDYVbz",(0xbd),6)))..Number)):Destroy();
end
end
end);
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0x568b) end
spawn(function()
while wait((0x77-0x76))do
for dWwkA,FpS in pairs(game.Workspace.AppleSpawner:GetChildren())do
if FpS:IsA(((Le[7]("VqVfeeVX",(0x8),6))))then
if _G.Settings.Esp[((Le[7]("etVAVcczesAfAbAzVADzDzRsDq",(0x72),5)))]then
if not FpS.Handle:FindFirstChild((((Le[7]("WVRbYbRDtDtGfztqzWqRqAGA",(0x1),1)))..Number))then
local ilKsI=Instance.new(((Le[7]("XDGsGDGtqfqVqRGbqAGDcRXq",(0xc1),5))),FpS.Handle);
ilKsI.Name=(Le[9])({12,1,4,1,1},{((Le[7]("tWWcWYttfztDtczttAtDsRsX",(0x1c),4)))},Number);
ilKsI.ExtentsOffset=Vector3.new((0xfa-0xfa),((1+0x321)-0x321),(0x0-0x0));
ilKsI.Size=UDim2.new(((1+0x24a)-0x24a),(0x1388-0x12c0),(0x20-0x1f),((30+0x1e2)-0x1e2));
ilKsI.Adornee=FpS.Handle;
ilKsI.AlwaysOnTop=(((0x1+0x0)==0x1));
local _EOjJ=Instance.new(((Le[7]("bqVVAAAzeVbVbqAYAq",(0xec),5))),ilKsI);
_EOjJ.Font=Enum.Font.GothamSemibold;
_EOjJ.FontSize=((Le[7]("ztfDssscVWeR",(0x44),1)));
_EOjJ.TextWrapped=((0x0==0x0));
_EOjJ.Size=UDim2.new((0x361-0x360),(0x311-0x311),((1+0x2f2)-0x2f2),(0x0-0x0));
_EOjJ.TextYAlignment=((Le[7]("eRGzXG",(0x8b),3)));
_EOjJ.BackgroundTransparency=((1+0x48)-0x48);
_EOjJ.TextStrokeTransparency=(0.5+0x0);
_EOjJ.TextColor3=Color3.fromRGB((0x578-0x4b0),((70+0x1b4)-0x1b4),(0x1d*0x2+0xc));
_EOjJ.Text=FpS.Name..((Le[7]("VzAD",(0x83),1)))..
kRu(
(((game:GetService(((Le[7]("WtqYDAsVqqbzeR",(0xa3),3))))).LocalPlayer.Character.Head.Position-FpS.Handle.Position)).Magnitude/
(0x14a-0x147))..((Le[7]("DfRXYbYXWzfbfAYYDz",(0x88),6)));
else
FpS.Handle[((Le[7]("cDcAXWVGGsVtVWeDVsbeDGef",(0xe0),6)))..Number].TextLabel.Text=FpS.Name..((Le[7]("es",(0xa3),3)))..
kRu(
(((game:GetService(((Le[7]("zqzzsbqqqRctcG",(0x52),1))))).LocalPlayer.Character.Head.Position-FpS.Handle.Position)).Magnitude/
((3+0x248)-0x248))..((Le[7]("zWqcGAGccsXAXeGRzs",(0x19),6)));
end
elseif FpS.Handle:FindFirstChild(((Le[7]("sssfqGqbsVGXGGGsGVXWVbcc",(0x1a),6)))..Number)then
(FpS.Handle:FindFirstChild(((Le[7]("XRqYqAcGGeqfqAcGGAGVXbcz",(0x40),5)))..Number)):Destroy();
end
end
end
for rpYsW,_Uyb in pairs(game.Workspace.PineappleSpawner:GetChildren())do
if _Uyb:IsA(((Le[7]("VqbsAGAb",(0xf4),5))))then
if _G.Settings.Esp[((Le[7]("zsGqqWGeVDcRXWXseDRGADAfDG",(0x32),2)))]then
if not _Uyb.Handle:FindFirstChild((((Le[7]("tVVYbcVRtXfAezfVzscXeYsc",(0x49),3)))..Number))then
local pje=Instance.new(((Le[7]("RqYAYqYeYVYfYGfztszqfGtD",(0x15),5))),_Uyb.Handle);
pje.Name=(Le[9])({12,1,4,1,1},{((Le[7]("cqGsXXXRGAVeVXeqVAAtbReV",(0xe8),6)))},Number);
pje.ExtentsOffset=Vector3.new((0x7c-0x7c),(0x19f-0x19e),(0x2a9-0x2a9));
pje.Size=UDim2.new((0x17-0x16),((200+0x2aa)-0x2aa),(0x17f-0x17e),(0x32a-0x30c));
pje.Adornee=_Uyb.Handle;
pje.AlwaysOnTop=(((0x1+0x0)==0x1));
local eSIh=Instance.new(((Le[7]("ebeRYWGtVtVqqceefV",(0x7e),3))),pje);
eSIh.Font=Enum.Font.GothamSemibold;
eSIh.FontSize=((Le[7]("qsGDsWttzeGc",(0x93),2)));
eSIh.TextWrapped=((1<2));
eSIh.Size=UDim2.new((0x21-0x20),(0x228-0x228),(0x35-0x34),(0x244-0x244));
eSIh.TextYAlignment=((Le[7]("AYeseV",(0xb4),1)));
eSIh.BackgroundTransparency=(0x1cb-0x1ca);
eSIh.TextStrokeTransparency=(0.5*1.0);
eSIh.TextColor3=Color3.fromRGB(((255+0x2e)-0x2e),(0x19*0x6+0x14),(0x170-0x170));
eSIh.Text=_Uyb.Name..((Le[7]("WfRX",(0xb0),5)))..
kRu(
(((game:GetService(((Le[7]("bfbXbXbfRtRRYt",(0xc6),1))))).LocalPlayer.Character.Head.Position-_Uyb.Handle.Position)).Magnitude/
(0xcc-0xc9))..((Le[7]("XAGbzbzczAqsqAGAGR",(0x52),4)));
else
_Uyb.Handle[((Le[7]("cfczXzGqeqVRbbVDbXDGDsYs",(0x89),1)))..Number].TextLabel.Text=_Uyb.Name..((Le[7]("zs",(0x3),3)))..
kRu(
(((game:GetService(((Le[7]("AWbXDbbYRRReWD",(0xf0),2))))).LocalPlayer.Character.Head.Position-_Uyb.Handle.Position)).Magnitude/
((3+0x1a3)-0x1a3))..((Le[7]("RDzGtWtftDfDfDfqfe",(0x22),5)));
end
elseif _Uyb.Handle:FindFirstChild(((Le[7]("eqDXVVXAAWfWGtezccqcXVee",(0xfe),3)))..Number)then
(_Uyb.Handle:FindFirstChild(((Le[7]("bseteGVAAcRWDGYAYGWXtqtD",(0xb7),1)))..Number)):Destroy();
end
end
end
for GfOZN,_Ly0cG in pairs(game.Workspace.BananaSpawner:GetChildren())do
if _Ly0cG:IsA(((Le[7]("bbDXDfbY",(0xd1),6))))then
if _G.Settings.Esp[((Le[7]("tRtftceeXYXsczctbceeAzAVbV",(0x56),1)))]then
if not _Ly0cG.Handle:FindFirstChild((((Le[7]("cfWVDsWbcXXDYXXYqAttYAGf",(0xb7),3)))..Number))then
local _Mt4rT=Instance.new(((Le[7]("bfbbYfRADzYbYqWVWGWDfczq",(0xc6),2))),_Ly0cG.Handle);
_Mt4rT.Name=(Le[9])({12,1,4,1,1},{((Le[7]("XVGbcbGDeDeGVzeqbWDRDARA",(0x81),1)))},Number);
_Mt4rT.ExtentsOffset=Vector3.new((0x2c6-0x2c6),(0x1e-0x1d),((0+0x2d6)-0x2d6));
_Mt4rT.Size=UDim2.new((0x25f-0x25e),(0x1e*0x6+0x14),((1+0xd8)-0xd8),(0x5*0x2+0x14));
_Mt4rT.Adornee=_Ly0cG.Handle;
_Mt4rT.AlwaysOnTop=(((2-1)==0x1));
local TvGo=Instance.new(((Le[7]("XcXGzfeWqVbVcGVzfR",(0x73),3))),_Mt4rT);
TvGo.Font=Enum.Font.GothamSemibold;
TvGo.FontSize=((Le[7]("zbfDsVzsYRYG",(0x2c),5)));
TvGo.TextWrapped=((not(0x1==0x0)));
TvGo.Size=UDim2.new(((1+0x203)-0x203),(0x214-0x214),(0x34-0x33),((0+0x281)-0x281));
TvGo.TextYAlignment=((Le[7]("DWbebR",(0xdb),4)));
TvGo.BackgroundTransparency=(0x2-0x1);
TvGo.TextStrokeTransparency=(0.5+0x1-0x1);
TvGo.TextColor3=Color3.fromRGB((0x16*0xa+0x14),((255+0x360)-0x360),(0x5*0x2+0x0));
TvGo.Text=_Ly0cG.Name..((Le[7]("sDqb",(0x10),6)))..
kRu(
(((game:GetService(((Le[7]("qGsYzYsbqqzDzf",(0x4d),4))))).LocalPlayer.Character.Head.Position-_Ly0cG.Handle.Position)).Magnitude/
((3+0x289)-0x289))..((Le[7]("scfXYXRsYcWYWcfcfe",(0xfe),4)));
else
_Ly0cG.Handle[((Le[7]("DWWDWDRbYbtstqzzfVfAtRtR",(0x97),5)))..Number].TextLabel.Text=_Ly0cG.Name..((Le[7]("Xb",(0xca),3)))..
kRu(
(((game:GetService(((Le[7]("sttffcszsfqsGf",(0x35),1))))).LocalPlayer.Character.Head.Position-_Ly0cG.Handle.Position)).Magnitude/
(0x180-0x17d))..((Le[7]("AtbVDDDVYqYDYbDWbq",(0xa7),6)));
end
elseif _Ly0cG.Handle:FindFirstChild(((Le[7]("qqGcqtGbVYcWXtVqeYVXVbbf",(0x37),2)))..Number)then
(_Ly0cG.Handle:FindFirstChild(((Le[7]("tRWqWDtWfttAtqzWtVtAsbsG",(0x1a),4)))..Number)):Destroy();
end
end
end
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0x1840) end
spawn(function()
while wait((0x13b-0x13a))do
pcall(function()
if _G.Settings.Esp[((Le[7]("cRtbWXeqXfWWGVXGYXcftD",(0x73),3)))]then
for _r5pT,ySnO in pairs((game:GetService(((Le[7]("bfARAWbbbVbfRqRXRA",(0xcf),4))))).Enemies:GetChildren())do
if ySnO:FindFirstChild(((Le[7]("GcccXRXqcqcVcGcG",(0xd1),5)) .. (Le[7]("qDXDXWceGscYXYXG",(0xd1),5))))then
if not ySnO:FindFirstChild(((Le[7]("GYXftqzXGbsDRzbzRcDA",(0x2d),3))))then
local gKXg=Instance.new(((Le[7]("WXfDYXfRsqtDszsWzsqbqtsz",(0x4a),6))));
local _OSB7V=Instance.new(((Le[7]("zVzDscsXtDzqsfsssV",(0xae),5))));
gKXg.Parent=ySnO;
gKXg.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
gKXg.Active=(((0x1+0x0)==0x1));
gKXg.Name=((Le[7]("cfqXqWXXGAGfGfcqXVcf",(0x6d),4)));
gKXg.AlwaysOnTop=(((2-1)==0x1));
gKXg.LightInfluence=(0x20-0x1f);
gKXg.Size=UDim2.new((0x19d-0x19d),(0x27*0x5+0x5),(0x230-0x230),((50+0xe9)-0xe9));
gKXg.StudsOffset=Vector3.new((0x313-0x313),(2.5*1.0),(0x26b-0x26b));
_OSB7V.Parent=gKXg;
_OSB7V.BackgroundColor3=Color3.fromRGB(((255+0x196)-0x196),((255+0x1f)-0x1f),(0x31*0x2+0x9d));
_OSB7V.BackgroundTransparency=((1+0x303)-0x303);
_OSB7V.Size=UDim2.new((0x0-0x0),(0x3f7-0x32f),(0x6c-0x6c),((50+0x1df)-0x1df));
_OSB7V.Font=Enum.Font.GothamBold;
_OSB7V.TextColor3=Color3.fromRGB((0xc*0x2+0x60),(0x110-0x8e),(0x1bd-0xd7));
_OSB7V.Text.Size=(0xf*0x2+0x5);
end
local _u4E=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
ySnO.HumanoidRootPart.Position).Magnitude);
ySnO.EspMonster.TextLabel.Text=ySnO.Name..((Le[7]("YGWbWX",(0x64),6))).._u4E..((Le[7]("AAqbcRVsVseAeYecVW",(0xdb),5)));
end
end
else
for ZBJVB,_J2EM8 in pairs((game:GetService(((Le[7]("ezAAAtDeRGRcYcYDRR",(0xb5),6))))).Enemies:GetChildren())do
if _J2EM8:FindFirstChild(((Le[7]("DXRbDzRbYXYRtcWAWYsz",(0xc4),2))))then
_J2EM8.EspMonster:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x23d-0x23c))do
pcall(function()
if _G.Settings.Esp[((Le[7]("WbWzWAfXYRRqtYsbtsWVstzRzV",(0x48),6)))]then
for _X35Nr,GXkd in pairs((game:GetService(((Le[7]("sAstzVqfGDGRcRczcq",(0x2e),6))))).SeaBeasts:GetChildren())do
if GXkd:FindFirstChild(((Le[7]("XVqfGRcY",(0x78),4)) .. (Le[7]("qsGcGtcb",(0x78),4)) .. (Le[7]("cYGcGbGb",(0x78),4)) .. (Le[7]("cfcqGVGb",(0x78),4))))then
if not GXkd:FindFirstChild(((Le[7]("tWsczVcVqzXfXccAebeYADbf",(0x54),1))))then
local _c2e=Instance.new(((Le[7]("qWqAXWceGsXAczVXVqVbeGbz",(0x37),2))));
local j7kb2=Instance.new(((Le[7]("btDRceXGDzcDGVsGRs",(0x24),3))));
_c2e.Parent=GXkd;
_c2e.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_c2e.Active=(((0x1+0x0)==0x1));
_c2e.Name=((Le[7]("qDqsGAczXcXfVVVbAqVYVsDX",(0x30),2)));
_c2e.AlwaysOnTop=((0x0==0x0));
_c2e.LightInfluence=(0x24-0x23);
_c2e.Size=UDim2.new((0x14d-0x14d),(0x345-0x27d),((0+0x54)-0x54),(0x12a-0xf8));
_c2e.StudsOffset=Vector3.new((0x0-0x0),(2.5*1.0),(0x11f-0x11f));
j7kb2.Parent=_c2e;
j7kb2.BackgroundColor3=Color3.fromRGB(((255+0x224)-0x224),(0x19*0xa+0x5),((255+0x68)-0x68));
j7kb2.BackgroundTransparency=(0x19-0x18);
j7kb2.Size=UDim2.new((0xe6-0xe6),(0x24*0x5+0x14),(0x190-0x190),(0x1f4-0x1c2));
j7kb2.Font=Enum.Font.Gotham;
j7kb2.TextColor3=Color3.fromRGB((0x1a*0x2+0x8),((240+0x2d4)-0x2d4),(0x23*0x2+0x32));
j7kb2.Text.Size=(0x5*0x7+0x0);
end
local vlO=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
GXkd.HumanoidRootPart.Position).Magnitude);
GXkd.EspSeabeasts.TextLabel.Text=GXkd.Name..((Le[7]("GXtRqb",(0xfa),3)))..vlO..((Le[7]("zWqVqqGVqDGqcGVtbD",(0x60),2)));
end
end
else
for _QBFn,sagS in pairs((game:GetService(((Le[7]("AYezeGbtbYDfDsDGWq",(0xb5),1))))).SeaBeasts:GetChildren())do
if sagS:FindFirstChild(((Le[7]("tVzbqbXRXDXGcGeXVDAzbWbG",(0x61),1))))then
sagS.EspSeabeasts:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0xf-0xe))do
pcall(function()
if _G.Settings.Esp[((Le[7]("WWYDYDteWfRzDz",(0x7f),5)))]then
for o7f,_qwd in pairs((game:GetService(((Le[7]("GcebeRbeAcbVRADRWD",(0xad),1))))).NPCs:GetChildren())do
if _qwd:FindFirstChild(((Le[7]("AWWsqeGDtsfq",(0xbb),3)) .. (Le[7]("tYYssesWfztc",(0xbb),3)) .. (Le[7]("eVsRRzVG",(0xbb),3))))then
if not _qwd:FindFirstChild(((Le[7]("qczfceqYqsVX",(0x70),2))))then
local _CDV=Instance.new(((Le[7]("DWDAWWYeRsWAYzfXfqfbtGzz",(0xb7),2))));
local adu=Instance.new(((Le[7]("tAsVsszAGczGzVqscA",(0x7e),2))));
_CDV.Parent=_qwd;
_CDV.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_CDV.Active=((1<2));
_CDV.Name=((Le[7]("fzbtGzbWfYcY",(0x81),3)));
_CDV.AlwaysOnTop=((0x0==0x0));
_CDV.LightInfluence=(0x8-0x7);
_CDV.Size=UDim2.new((0x364-0x364),(0x52*0x2+0x24),(0x0-0x0),(0x19*0x2+0x0));
_CDV.StudsOffset=Vector3.new((0x0-0x0),(2.5+0x0),((0+0x194)-0x194));
adu.Parent=_CDV;
adu.BackgroundColor3=Color3.fromRGB((0x6a*0x2+0x2b),(0x51*0x2+0x5d),(0x76*0x2+0x13));
adu.BackgroundTransparency=(0x1ae-0x1ad);
adu.Size=UDim2.new((0xa4-0xa4),(0x7*0x2+0xba),((0+0x2a)-0x2a),(0xc8-0x96));
adu.Font=Enum.Font.Cartoon;
adu.TextColor3=Color3.fromRGB((0x3fe-0x336),(0x294-0x258),((120+0x22d)-0x22d));
adu.Text.Size=((45+0x323)-0x323);
end
local _zUq6e=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_qwd.HumanoidRootPart.Position).Magnitude);
_qwd.EspNpc.TextLabel.Text=_qwd.Name..((Le[7]("fDsXRY",(0x67),3))).._zUq6e..((Le[7]("GsbeVtAVbsRfRsDqWX",(0xb4),1)));
end
end
else
for AJc6D,zP45 in pairs((game:GetService(((Le[7]("fGzfscsAzRzbsescGW",(0xb3),5))))).NPCs:GetChildren())do
if zP45:FindFirstChild(((Le[7]("VqXYAXVDVfDG",(0x32),2))))then
zP45.EspNpc:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x118-0x117))do
for VNpr,zEBF in pairs((game:GetService(((Le[7]("qeqfGXcWXbXDVDVsXz",(0xf),6)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("VzeYetbbbbAVVqbRDeDq",(0xbc),6)))]then
if zEBF.Name==((Le[7]("XeXcVAVcVcbXYXAeAYbbAtbtYq",(0xb),2)))then
if not zEBF:FindFirstChild(((Le[7]("XRXAVYVAVAbbAcAbbVAYbYRtDGDeWY",(0xf9),2))))then
local U8f=Instance.new(((Le[7]("sczbtczDqzqbGsGYctXAXfGs",(0x1b),6))),zEBF);
U8f.Name=((Le[7]("YtYDWsDftttezWsYseXYGeXecteGeA",(0xa),1)));
U8f.ExtentsOffset=Vector3.new((0x2c3-0x2c3),(0x156-0x155),(0x1f8-0x1f8));
U8f.Size=UDim2.new((0x148-0x147),(0x224-0x15c),(0xe1-0xe0),(0xe*0x2+0x2));
U8f.Adornee=zEBF;
U8f.AlwaysOnTop=(((2-1)==0x1));
local heMR=Instance.new(((Le[7]("DseGsqRXDqVVVetbqe",(0xbf),3))),U8f);
heMR.Font=((Le[7]("fRWGWRRX",(0x58),3)));
heMR.FontSize=((Le[7]("RYYVbbARDGRs",(0x7),2)));
heMR.TextWrapped=(((0x1+0x0)==0x1));
heMR.Size=UDim2.new((0x237-0x236),(0xe0-0xe0),((1+0x30e)-0x30e),(0x21c-0x21c));
heMR.TextYAlignment=((Le[7]("GbVXGz",(0xa5),3)));
heMR.BackgroundTransparency=((1+0x2f3)-0x2f3);
heMR.TextStrokeTransparency=(0.5*1.0);
heMR.TextColor3=Color3.fromRGB((0xc8-0x96),(0x30*0x2+0x54),(0xb*0x4+0x6));
else
zEBF.EspMirageIsland.TextLabel.Text=zEBF.Name..((Le[7]("qAqWGqcW",(0x22),4)))..
kRu(
(((game:GetService(((Le[7]("AsbADYbtRfRDWW",(0xed),2))))).LocalPlayer.Character.Head.Position-zEBF.Position)).Magnitude/
(0x20-0x1d))..((Le[7]("qDXf",(0x9c),2)));
end
end
elseif zEBF:FindFirstChild(((Le[7]("bRVYVAbseRezVWVqVGADAtbbbRbWbA",(0xe0),5))))then
(zEBF:FindFirstChild(((Le[7]("bbeAADVARbDXDeWqYzzVfXfzzbsbGD",(0xc0),1))))):Destroy();
end
end);
end
end
end);
if(((495*2661+6)%70)==0x2e)then end
spawn(function()
while wait((0x3b-0x3a))do
for p9zQ,gnf in pairs((game:GetService(((Le[7]("tYsXsfsVsDzbzbqGcq",(0x81),2)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("tfsszsqeqzqtzDtAqzGWGA",(0x26),6)))]then
if gnf.Name==((Le[7]("fWWcYfWcWefGfzGRzetqtfsfsVzX",(0x12),4)))then
if not gnf:FindFirstChild(((Le[7]("WYDGReRX",(0xf3),1)) .. (Le[7]("RADARAYt",(0xf3),1)) .. (Le[7]("RGRbYfYW",(0xf3),1)) .. (Le[7]("RXRXDWWf",(0xf3),1))))then
local j7SDC=Instance.new(((Le[7]("GqcAcqcecVcfcGVzesbqVGeD",(0x55),5))),gnf);
j7SDC.Name=((Le[7]("cRXWAqVcVAbW",(0x38),2)) .. (Le[7]("cYeWVAVVVVVt",(0x38),2)) .. (Le[7]("VbVVeDeV",(0x38),2)));
j7SDC.ExtentsOffset=Vector3.new((0x0-0x0),(0x1c8-0x1c7),(0x35e-0x35e));
j7SDC.Size=UDim2.new((0x2cb-0x2ca),((200+0x122)-0x122),(0xef-0xee),(0x5*0x2+0x14));
j7SDC.Adornee=gnf;
j7SDC.AlwaysOnTop=((not(0x1==0x0)));
local _Iq0S=Instance.new(((Le[7]("RzRXDeDsWWYWYzWGYz",(0xef),4))),j7SDC);
_Iq0S.Font=((Le[7]("VteeARVA",(0xf4),6)));
_Iq0S.FontSize=((Le[7]("fqfYRtDzYbfV",(0xe1),2)));
_Iq0S.TextWrapped=(((2-1)==0x1));
_Iq0S.Size=UDim2.new((0x14e-0x14d),(0x359-0x359),(0x2c8-0x2c7),(0x88-0x88));
_Iq0S.TextYAlignment=((Le[7]("GAztVq",(0xfa),3)));
_Iq0S.BackgroundTransparency=(0x2d5-0x2d4);
_Iq0S.TextStrokeTransparency=(0.5+0x0);
_Iq0S.TextColor3=Color3.fromRGB((0x204-0x1dc),((40+0x96)-0x96),(0x267-0x1b3));
else
gnf.EspKitsuneIsland.TextLabel.Text=gnf.Name..((Le[7]("YqeteYbt",(0x3e),5)))..
kRu(
(((game:GetService(((Le[7]("zYsXzXsqzRzGze",(0x46),4))))).LocalPlayer.Character.Head.Position-gnf.Position)).Magnitude/
((3+0x318)-0x318))..((Le[7]("ctAG",(0x77),2)));
end
end
elseif gnf:FindFirstChild(((Le[7]("WeRqYADc",(0x2),1)) .. (Le[7]("RRRbYeWf",(0x2),1)) .. (Le[7]("RsDARzWY",(0x2),1)) .. (Le[7]("RfDcWDYt",(0x2),1))))then
(gnf:FindFirstChild(((Le[7]("YVYWcXzAbfzG",(0x5a),3)) .. (Le[7]("tVYRfGGbGfRc",(0x5a),3)) .. (Le[7]("tGGbetAX",(0x5a),3))))):Destroy();
end
end);
end
end
end);
if(((65*3073+6)%66)>=0x42)then end
spawn(function()
while wait((0x36e-0x36d))do
for _u4w,xTaSG in pairs((game:GetService(((Le[7]("ebVVVAecVzebAWAsbG",(0xaa),4)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("DXtDGqGAcseAeRDGRDDc",(0x29),3)))]then
if xTaSG.Name==((Le[7]("DYWWYRWR",(0x18),5)) .. (Le[7]("YRYbsADb",(0x18),5)) .. (Le[7]("YeYVYXYt",(0x18),5)) .. (Le[7]("WzYqYRYt",(0x18),5)))then
if not xTaSG:FindFirstChild(((Le[7]("GbcbGRcWczAcXzVXbD",(0x3b),2))))then
local JVU=Instance.new(((Le[7]("czVVGzVeefeVAWAbbYDXDRAW",(0xce),6))),xTaSG);
JVU.Name=((Le[7]("XqVqXcVVVDbWeDefRG",(0x22),2)));
JVU.ExtentsOffset=Vector3.new((0x33a-0x33a),(0x6a-0x69),(0x96-0x96));
JVU.Size=UDim2.new(((1+0x170)-0x170),(0x440-0x378),(0xa-0x9),(0xe*0x2+0x2));
JVU.Adornee=xTaSG;
JVU.AlwaysOnTop=((not(0x1==0x0)));
local j43lE=Instance.new(((Le[7]("GVcccfXVeqczXcVfAV",(0x40),2))),JVU);
j43lE.Font=((Le[7]("WRWeqGfz",(0x4),3)));
j43lE.FontSize=((Le[7]("RXtVfqtcDeDe",(0x9e),5)));
j43lE.TextWrapped=((not(0x1==0x0)));
j43lE.Size=UDim2.new((0x1d-0x1c),(0x2fe-0x2fe),(0x21-0x20),(0x33e-0x33e));
j43lE.TextYAlignment=((Le[7]("GfRGzA",(0x4c),3)));
j43lE.BackgroundTransparency=((1+0x335)-0x335);
j43lE.TextStrokeTransparency=(0.5+0x1-0x1);
j43lE.TextColor3=Color3.fromRGB((0x25*0x1+0xd),((180+0x2ee)-0x2ee),(0x26*0x6+0x1b));
else
xTaSG.EspFrozen.TextLabel.Text=xTaSG.Name..((Le[7]("tffttVtW",(0xfd),2)))..
kRu(
(((game:GetService(((Le[7]("qXsfzfsRqczYzs",(0x4f),4))))).LocalPlayer.Character.Head.Position-xTaSG.Position)).Magnitude/
(0x3*0x1+0x0))..((Le[7]("eVcY",(0x7e),1)));
end
end
elseif xTaSG:FindFirstChild(((Le[7]("tbzfzffzzVsfzYGDGV",(0xb5),5))))then
(xTaSG:FindFirstChild(((Le[7]("AcWGsteWXbGbtGqsfD",(0x63),3))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x124)-0x124))do
for _Jnm,_oedj3 in pairs((game:GetService(((Le[7]("RecRAttqqVXRffWGtA",(0x5c),3)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("etesefAAADbqDGDRRXDtWAstfVfDtt",(0xd6),2)))]then
if _oedj3.Name==((Le[7]("fcfGfRfzseff",(0x7b),6)) .. (Le[7]("AzWWfYtfsczq",(0x7b),6)) .. (Le[7]("WXfAfctAsAfe",(0x7b),6)))then
if not _oedj3:FindFirstChild(((Le[7]("AGecAsVWAYbqbYAAbzbtARbGARRs",(0xec),5))))then
local i2nU=Instance.new(((Le[7]("zRcfzXteWDWtVGseqRGtbGtb",(0xc),3))),_oedj3);
i2nU.Name=((Le[7]("cbcfcfqRcVXAXDcVXRXXcWXXebeD",(0xcd),5)));
i2nU.ExtentsOffset=Vector3.new((0x246-0x246),(0x2fd-0x2fc),((0+0xdb)-0xdb));
i2nU.Size=UDim2.new((0x68-0x67),(0x42*0x2+0x44),((1+0x24f)-0x24f),(0x31-0x13));
i2nU.Adornee=_oedj3;
i2nU.AlwaysOnTop=((1<2));
local bKGib=Instance.new(((Le[7]("eYVsVqVRbAAAAYAfAY",(0xaa),4))),i2nU);
bKGib.Font=((Le[7]("efXeVeVR",(0x9b),4)));
bKGib.FontSize=((Le[7]("qzXqcfXAAGbR",(0xd0),5)));
bKGib.TextWrapped=(((2-1)==0x1));
bKGib.Size=UDim2.new((0xcc-0xcb),(0x0-0x0),(0x317-0x316),(0x0-0x0));
bKGib.TextYAlignment=((Le[7]("XfqYGc",(0x4a),5)));
bKGib.BackgroundTransparency=((1+0xf2)-0xf2);
bKGib.TextStrokeTransparency=(0.5+0x1-0x1);
bKGib.TextColor3=Color3.fromRGB((0x449-0x381),(0x1e8-0x1b6),(0x13*0x2+0x2));
else
_oedj3.EspPrehistoric.TextLabel.Text=_oedj3.Name..((Le[7]("AGGVqbGq",(0xb1),1)))..
kRu(
(((game:GetService(((Le[7]("ffzezbsYzezzzR",(0xb0),5))))).LocalPlayer.Character.Head.Position-_oedj3.Position)).Magnitude/
(0xa-0x7))..((Le[7]("GGVe",(0x93),2)));
end
end
elseif _oedj3:FindFirstChild(((Le[7]("cebWsqebXfAcWRDzWeRYRcbAbfbG",(0xda),3))))then
(_oedj3:FindFirstChild(((Le[7]("RXYqYqRtWDYcYfYDftfztbfbtWff",(0x13),5))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x16e-0x16d))do
for RsT,mq06J in pairs((game:GetService(((Le[7]("tXfqfcfsfWtXsbsYst",(0x26),4))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("tRqGtDtfzG",(0xc2),2)) .. (Le[7]("WbWXfbWRtc",(0xc2),2)) .. (Le[7]("YDtWqDfWtG",(0xc2),2)) .. (Le[7]("tAqGWVfAfG",(0xc2),2)) .. (Le[7]("YDWfWffstG",(0xc2),2)))]then
if mq06J.Name==((Le[7]("VtbbWGtYRezt",(0x16),3)) .. (Le[7]("cfWAfXWzReWz",(0x16),3)) .. (Le[7]("AtfbsXWzRVbz",(0x16),3)) .. (Le[7]("RYDecz",(0x16),3)))then
if not mq06J:FindFirstChild(((Le[7]("bqeWAWVzAeDcDA",(0xbd),1)) .. (Le[7]("eWVWbsVDbXDGDs",(0xbd),1)) .. (Le[7]("VGAfbsAzAtRGRe",(0xbd),1))))then
local bn4CF=Instance.new(((Le[7]("VDAsADAtRfRVRRDbRAYDRRDq",(0x79),5))),mq06J);
bn4CF.Name=((Le[7]("qYXVqfGqVe",(0x6e),2)) .. (Le[7]("qRGcqsccGV",(0x6e),2)) .. (Le[7]("zYqfqbGGVV",(0x6e),2)) .. (Le[7]("qRqRGWGsVA",(0x6e),2)) .. (Le[7]("GD",(0x6e),2)));
bn4CF.ExtentsOffset=Vector3.new((0x1d4-0x1d4),((1+0x268)-0x268),(0xe6-0xe6));
bn4CF.Size=UDim2.new(((1+0x239)-0x239),((200+0x23d)-0x23d),(0x7-0x6),((30+0x54)-0x54));
bn4CF.Adornee=mq06J;
bn4CF.AlwaysOnTop=((not(0x1==0x0)));
local mcI=Instance.new(((Le[7]("GGqezbqqctGtcGcXcG",(0x61),4))),bn4CF);
mcI.Font=((Le[7]("XRGDGqGV",(0x41),5)));
mcI.FontSize=((Le[7]("qsGVeGAzAbeY",(0xf0),6)));
mcI.TextWrapped=(((0x1+0x0)==0x1));
mcI.Size=UDim2.new((0x199-0x198),(0x186-0x186),(0x1d-0x1c),(0xca-0xca));
mcI.TextYAlignment=((Le[7]("fWtXze",(0xaf),2)));
mcI.BackgroundTransparency=(0x2ae-0x2ad);
mcI.TextStrokeTransparency=(0.5+0x1-0x1);
mcI.TextColor3=Color3.fromRGB(((250+0x2c6)-0x2c6),(0x226-0x1f4),(0x5*0xa+0x0));
else
mq06J.EspAdvanceFruitDealer.TextLabel.Text=mq06J.Name..((Le[7]("RsWtfAfz",(0x48),6)))..
kRu(
(((game:GetService(((Le[7]("zczYzAGXqVGDqe",(0x42),6))))).LocalPlayer.Character.Head.Position-mq06J.Position)).Magnitude/
((3+0x259)-0x259))..((Le[7]("YzDW",(0x8c),6)));
end
end
elseif mq06J:FindFirstChild(((Le[7]("esbtbGWeDX",(0xd7),1)) .. (Le[7]("AtAzAzRbDc",(0xd7),1)) .. (Le[7]("etbfbVRtRX",(0xd7),1)) .. (Le[7]("ezAWAqRDDc",(0xd7),1)) .. (Le[7]("AR",(0xd7),1))))then
(mq06J:FindFirstChild(((Le[7]("RfRbWXbYAVbt",(0xd6),3)) .. (Le[7]("tfWezGVWWeXz",(0xd6),3)) .. (Le[7]("stDbsXXYfebs",(0xd6),3)) .. (Le[7]("eYqesz",(0xd6),3))))):Destroy();
end
end);
end
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0xad27) end
spawn(function()
while wait((0x11c-0x11b))do
for ZjH,_VYyTc in pairs((game:GetService(((Le[7]("tWfDfYtAtXtWszzcze",(0x2e),4))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("fRfqfDztsGWcWYtq",(0xa),4)))]then
if _VYyTc.Name==((Le[7]("ceGtceXseR",(0x52),2)) .. (Le[7]("AYcWcRbzXV",(0x52),2)) .. (Le[7]("GfXqXqXGAG",(0x52),2)) .. (Le[7]("GfcfcWXYVX",(0x52),2)) .. (Le[7]("Xc",(0x52),2)))then
if not _VYyTc:FindFirstChild(((Le[7]("sbqGqtscGYcAqG",(0x3b),6))))then
local pchLx=Instance.new(((Le[7]("fGbcDbDbYDVWtttzqGeXzeGe",(0xce),3))),_VYyTc);
pchLx.Name=((Le[7]("VRRDVDAWtDqDfW",(0x60),3)));
pchLx.ExtentsOffset=Vector3.new((0x206-0x206),((1+0x230)-0x230),(0x0-0x0));
pchLx.Size=UDim2.new(((1+0x19e)-0x19e),(0xfa0-0xed8),(0x20-0x1f),(0x25d-0x23f));
pchLx.Adornee=_VYyTc;
pchLx.AlwaysOnTop=((1<2));
local _O59=Instance.new(((Le[7]("DXzRXzRecRGqVAbttq",(0x6a),3))),pchLx);
_O59.Font=((Le[7]("bXVcVsVc",(0x66),5)));
_O59.FontSize=((Le[7]("cGqfcccsqzqe",(0x80),1)));
_O59.TextWrapped=((1<2));
_O59.Size=UDim2.new((0x6-0x5),((0+0x5a)-0x5a),(0xb2-0xb1),(0xae-0xae));
_O59.TextYAlignment=((Le[7]("bYVsAV",(0xc4),1)));
_O59.BackgroundTransparency=(0x2be-0x2bd);
_O59.TextStrokeTransparency=(0.5+0x1-0x1);
_O59.TextColor3=Color3.fromRGB((0x1db0-0x1ce8),(0x2*0x2+0x33),(0x1b4-0xb5));
else
_VYyTc.EspAura.TextLabel.Text=_VYyTc.Name..((Le[7]("RcDzDfYX",(0xa5),5)))..
kRu(
(((game:GetService(((Le[7]("qbcAefVRVAAVbY",(0x9b),1))))).LocalPlayer.Character.Head.Position-_VYyTc.Position)).Magnitude/
((3+0x14b)-0x14b))..((Le[7]("ezRX",(0x45),2)));
end
end
elseif _VYyTc:FindFirstChild(((Le[7]("cRVXVzcVefADVX",(0xf9),6))))then
(_VYyTc:FindFirstChild(((Le[7]("zGsbsWcAzsqcXb",(0x7c),2))))):Destroy();
end
end);
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0xb231) end
spawn(function()
while wait((0xe7-0xe6))do
if(game:GetService(((Le[7]("qXGRGzsVDYcGeAWteq",(0xda),3))))).Map:FindFirstChild(((Le[7]("XRVfVDefAfVWAsbtRGRRYDDe",(0xbf),6))))then
for _gLlB0,bv254 in pairs((game:GetService(((Le[7]("WzzRYXRfWAtGAYfeAf",(0xe6),3))))).Map.MysticIsland:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Le[7]("zDWeXGezstWAVcAz",(0xc4),3)))]then
if bv254.Name==((Le[7]("fRGcGRXeqqccVVet",(0x6e),1)))then
if not bv254:FindFirstChild(((Le[7]("YeYbYtsD",(0xcf),2)) .. (Le[7]("YbYRfGsX",(0xcf),2)) .. (Le[7]("RYWYWAsb",(0xcf),2)) .. (Le[7]("WcYsttfV",(0xcf),2)) .. (Le[7]("WqfV",(0xcf),2))))then
local _DjQ=Instance.new(((Le[7]("DGDcsbGbcDtWbtAzfGqXGeAe",(0xbe),3))),bv254);
_DjQ.Name=((Le[7]("cXGWcDGXVeeGcf",(0x10),6)));
_DjQ.ExtentsOffset=Vector3.new((0x2f8-0x2f8),(0x1f0-0x1ef),(0x32a-0x32a));
_DjQ.Size=UDim2.new(((1+0x99)-0x99),(0x25*0x5+0xf),(0x6a-0x69),(0xc*0x2+0x6));
_DjQ.Adornee=bv254;
_DjQ.AlwaysOnTop=(((2-1)==0x1));
local _wHp=Instance.new(((Le[7]("tYsVqfGXGAcfcceAVY",(0x64),1))),_DjQ);
_wHp.Font=((Le[7]("RRRtGGfb",(0xc),3)));
_wHp.FontSize=((Le[7]("AWbeVDXYecAz",(0x36),2)));
_wHp.TextWrapped=(((0x1+0x0)==0x1));
_wHp.Size=UDim2.new((0x1f7-0x1f6),((0+0x36f)-0x36f),(0x16-0x15),(0x0-0x0));
_wHp.TextYAlignment=((Le[7]("sVsfqs",(0x96),2)));
_wHp.BackgroundTransparency=(0xd5-0xd4);
_wHp.TextStrokeTransparency=(0.5+0x0);
_wHp.TextColor3=Color3.fromRGB(((80+0x2d6)-0x2d6),(0x1dab-0x1cb6),(0x32f-0x23a));
else
bv254.EspGear.TextLabel.Text=bv254.Name..((Le[7]("VVVGbseG",(0xcc),5)))..
kRu(
(((game:GetService(((Le[7]("RAYzYGfVtzfefb",(0x1b),5))))).LocalPlayer.Character.Head.Position-bv254.Position)).Magnitude/
(0x4b-0x48))..((Le[7]("bRtV",(0x29),3)));
end
end
elseif bv254:FindFirstChild(((Le[7]("sAzsqGcAqVqDXt",(0x76),2))))then
(bv254:FindFirstChild(((Le[7]("YXAbqDXzXzGcVA",(0xed),3))))):Destroy();
end
end);
end
end
end
end);
function Click()
(game:GetService(((Le[7]("sssqtftzsXzfzAGczRqfqV",(0x40),4))))):CaptureController();
(game:GetService(((Le[7]("ztzbsXzqqcqWXGqeXqeXeW",(0x47),1))))):Button1Down(Vector2.new((0x7800-0x7300),(0x2ca0-0x2a00)));
end
function AutoHaki()
if Le[6](Le[10][3])~=3391097834 then error(0x1f4b) end
if not(game:GetService(((Le[7]("YzRsDVYGYsfffc",(0xf3),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("WzfcfbqGtbzqGq",(0xa0),2))))then
(game:GetService(((Le[7]("zVfAtqzGzX",(0xab),5)) .. (Le[7]("fefctVzDzs",(0xab),5)) .. (Le[7]("zetbfzszzW",(0xab),5)) .. (Le[7]("fGfA",(0xab),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fqqYqzGA",(0x3d),5))));
end
end
if Le[6](Le[10][4])~=1624958794 then error(0x6b32) end
function UnEquipWeapon(_JFVVb)
if(((2086*495+6)%56)==0x1b)then end
if game.Players.LocalPlayer.Character:FindFirstChild(_JFVVb)then
(game.Players.LocalPlayer.Character:FindFirstChild(_JFVVb)).Parent=game.Players.LocalPlayer.Backpack;
end
end
if Le[6](Le[10][1])~=1352694202 then error(0x6fbb) end
function EquipWeapon(kGG)
if Le[6](Le[10][2])~=2028994907 then error(0xba59) end
if not game.Players.LocalPlayer.Character:FindFirstChild(kGG)then
if game.Players.LocalPlayer.Backpack:FindFirstChild(kGG)then
Tool=game.Players.LocalPlayer.Backpack:FindFirstChild(kGG);
if(((2432*2887+5)%61)>=0x3d)then end
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool);
end
end
end
spawn(function()
for x5xS2,_HNqD in pairs((game:GetService(((Le[7]("XXXfVeXtVGeqeqeYbR",(0x28),2)))))._WorldOrigin:GetChildren())do
pcall(function()
if _HNqD.Name==((Le[7]("VWeWezeGAfbARqReYGbD",(0xc2),6)))or _HNqD.Name==((Le[7]("DzYXYXfAfqtXsbze",(0x16),1)))or _HNqD.Name==((Le[7]("bWefARAWbsRVDqRqDXRX",(0xca),4)))or _HNqD.Name==((Le[7]("bcbDbRbeRcYARtWGYG",(0xa9),6)))or
_HNqD.Name==((Le[7]("zbfssWzezfsA",(0xac),5)))then
_HNqD:Destroy();
end
end);
end
end);
function GetDistance(gUfh)
return math.floor((gUfh.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude);
end
function BTP(hWqp)
if Le[6](Le[10][3])~=3391097834 then error(0x62b3) end
pcall(function()
if(hWqp.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xcb20-0xc350)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x375-0x375)then
repeat
wait();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=hWqp;
(game:GetService(((Le[7]("WffqfXtesz",(0xb7),2)) .. (Le[7]("fGfbWztRts",(0xb7),2)) .. (Le[7]("fVWYfVfAss",(0xb7),2)) .. (Le[7]("tetY",(0xb7),2))))).Remotes.CommF_:InvokeServer(((Le[7]("sttVtqfVzYGfqbqtqAcAeeVGeA",(0x34),1))));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=hWqp;
(game:GetService(((Le[7]("qYXqcccX",(0x52),5)) .. (Le[7]("XGXAXXXW",(0x52),5)) .. (Le[7]("XtXGqGXW",(0x52),5)) .. (Le[7]("XbcbXXcD",(0x52),5)) .. (Le[7]("Xt",(0x52),5))))).Remotes.CommF_:InvokeServer(((Le[7]("tszGqXseRVsRzYGtDsXcfceeWV",(0x7e),3))));
wait();
game.Players.LocalPlayer.Character.Head:Destroy();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=hWqp;
until(hWqp.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((2000+0xd3)-0xd3)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x25f-0x25f);
end
end);
end
if Le[6](Le[10][4])~=1624958794 then error(0x992b) end
function InstantTp(qEETs)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=qEETs;
end
if Le[6](Le[10][1])~=1352694202 then error(0x6460) end
function TweenBoat(uPbwj)
local JHV=game:GetService(((Le[7]("zAsDzRzfzDfqzezzzfsssbsV",(0xad),5))));
if(((3679*199+2)%15)==0xe)then end
local I3Ki=workspace.Boats[_G.Settings.SeaEvent[((Le[7]("RGtYtqtftefbtefRDYsefWfqsY",(0x9d),5)))]];
if not I3Ki or(not I3Ki:FindFirstChild(((Le[7]("WGYbWVYWfAtAtAsestzXst",(0x60),6)))))then
warn(((Le[7]("zXfWtstqcRsttzzbsDVc",(0x31),4)) .. (Le[7]("tztetbtWsAscssqezDqG",(0x31),4)) .. (Le[7]("fGGYfWtWsestsDXDzRzR",(0x31),4)) .. (Le[7]("fGtetcfztsstseXb",(0x31),4))));
return{
Stop=function()
end
};
end
local aMByP=uPbwj;
if typeof(uPbwj)==((Le[7]("DVDWRzRWWbWzfXYb",(0x99),6)))and uPbwj:IsA(((Le[7]("YqAtWWGecesGczWD",(0x63),3))))then
aMByP=uPbwj.CFrame;
elseif typeof(uPbwj)~=((Le[7]("cRARsRGDGWDW",(0x40),3)))then
warn(((Le[7]("WYRfDAYGYYtzfXDqWVzA",(0xf7),1)) .. (Le[7]("RVRtfAzVYztWtztesqYA",(0xf7),1)) .. (Le[7]("RRDWRXYGWbtWDtsXtezV",(0xf7),1)) .. (Le[7]("RYDXDVzVYAfsffteWXfV",(0xf7),1)) .. (Le[7]("RYRtDVDVYAfDtRDG",(0xf7),1))));
if Le[6](Le[10][2])~=2028994907 then error(0x3833) end
return{
Stop=function()
end
};
end
local Qb7=I3Ki.VehicleSeat.Position;
local Pw5r=aMByP.Position;
local oCyk9=(Qb7-Pw5r).Magnitude;
local Qac=nil;
if(((3033*454+6)%82)==0x4a)then end
local oMY8=oCyk9/(_G.Settings.SeaEvent[((Le[7]("XDGDGeqe",(0x41),5)) .. (Le[7]("eYcXqXGV",(0x41),5)) .. (Le[7]("GzGReVcc",(0x41),5)) .. (Le[7]("qYGcGGGe",(0x41),5)))]or((100+0x23b)-0x23b));
if Le[6](Le[10][3])~=3391097834 then error(0x3919) end
local _vhY2d=TweenInfo.new(oMY8,Enum.EasingStyle.Linear);
if(((3558*166+6)%76)>=0x4c)then end
Qac=JHV:Create(I3Ki.VehicleSeat,_vhY2d,{
CFrame=aMByP
});
if oCyk9>(0xb*0x2+0x3)then
Qac:Play();
else
warn(((Le[7]("AsefeqAAAGWGAcbA",(0xb4),4)) .. (Le[7]("VAeGAGeWebWGbcbA",(0xb4),4)) .. (Le[7]("VtefVsRWYfetezbA",(0xb4),4)) .. (Le[7]("eXVzYcAXAXAzbeAb",(0xb4),4)) .. (Le[7]("ebeGebAAesYX",(0xb4),4))));
end
local _bE6WG={};
function _bE6WG:Stop()
if Qac and Qac.PlaybackState==Enum.PlaybackState.Playing then
Qac:Cancel();
end
end
if Le[6](Le[10][4])~=1624958794 then error(0xd885) end
return _bE6WG;
end
function TweenPlayer(_G8BH)
task.spawn(function()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit==((not(0x1==0x0)))then
game.Players.LocalPlayer.Character.Humanoid.Sit=(((2-1)==0x1));
end
local _VYtM=(game:GetService(((Le[7]("sbszsWqDzRqtzY",(0x4d),6))))).LocalPlayer;
local _CIZk=_VYtM.Character;
local yVRyL=_CIZk.HumanoidRootPart;
if _VYtM:DistanceFromCharacter(_G8BH.Position)<=(0x131-0xff)then
yVRyL.CFrame=_G8BH;
if _CIZk:FindFirstChild(((Le[7]("GqXbttWq",(0x6a),3))))then
_CIZk.Root:Destroy();
wait();
TweenPlayer(yVRyL.CFrame);
wait();
end
if _CIZk:FindFirstChild(((Le[7]("VVWVbbse",(0x3f),3))))then
_CIZk.Root:Remove();
end
elseif not _CIZk:FindFirstChild(((Le[7]("DYWYWtWW",(0x92),5))))then
local ngON=Instance.new(((Le[7]("zesRttsq",(0x41),4))),_CIZk);
ngON.Size=Vector3.new((0x2c-0x2b),(0.5*1.0),(0x1a-0x19));
ngON.Name=((Le[7]("tYGVqGGe",(0x6a),1)));
ngON.Anchored=((0x0==0x0));
ngON.Transparency=((1+0x14f)-0x14f);
ngON.CanCollide=(((0x1-0x1)==0x2));
ngON.CFrame=yVRyL.CFrame;
end
local _vO3=(yVRyL.Position-_G8BH.Position).Magnitude;
local m4Nms=game:GetService(((Le[7]("ztVVYzAbsqtDAqzYWezfqAbt",(0xc7),3))));
local W3UU=TweenInfo.new(_vO3/_G.Settings.Setting[((Le[7]("fDtGsRRc",(0x68),3)) .. (Le[7]("GYfeqDfG",(0x68),3)) .. (Le[7]("WRRGbRsq",(0x68),3)) .. (Le[7]("qRfqGYRe",(0x68),3)) .. (Le[7]("ARfG",(0x68),3)))],
Enum.EasingStyle.Linear);
local EnodU,mMtyv=pcall(function()
local bRlJ=m4Nms:Create(_CIZk.Root,W3UU,{
CFrame=_G8BH
});
bRlJ:Play();
end);
if _G.StopTween==((1<2))then
tween:Cancel();
_G.Clip=(((1+1)==0x1));
end
if not EnodU then
return mMtyv;
end
_CIZk.Root.CFrame=yVRyL.CFrame;
if EnodU and _CIZk:FindFirstChild(((Le[7]("tfsqsRte",(0x74),6))))then
pcall(function()
local kiuL=(yVRyL.Position-_G8BH.Position).Magnitude;
if kiuL>=(0x60e-0x5dc)then
task.spawn(function()
pcall(function()
if(_CIZk.Root.Position-yVRyL.Position).Magnitude>(0x3*0x42+0x2)then
_CIZk.Root.CFrame=yVRyL.CFrame;
else
yVRyL.CFrame=_CIZk.Root.CFrame;
end
end);
end);
elseif kiuL>=(0x5*0x2+0xf)and kiuL<(0x76-0x4e)then
yVRyL.CFrame=_G8BH;
elseif kiuL<((25+0x260)-0x260)then
yVRyL.CFrame=_G8BH;
end
end);
end
local zglC={};
function zglC:Stop()
tween:Cancel();
end
return zglC;
end);
end);
end
task.spawn(function()
while task.wait()do
pcall(function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.Root.CFrame;
if(game.Players.LocalPlayer.Character.Root.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xd9-0xd8)then
game.Players.LocalPlayer.Character.Root.CFrame=
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end);
end
end);
spawn(function()
(game:GetService(((Le[7]("eDXYVAAAeReGecAVAzbc",(0xa6),4))))).RenderStepped:Connect(function()
pcall(function()
if setscriptable then
setscriptable(game.Players.LocalPlayer,((Le[7]("GRbGqDtGXRAc",(0xa8),3)) .. (Le[7]("GRRcWRzGXRGq",(0xa8),3)) .. (Le[7]("ADeqXRGG",(0xa8),3))),(((0x1+0x0)==0x1)));
end
if sethiddenproperty then
sethiddenproperty(game.Players.LocalPlayer,((Le[7]("RqbzDqbtDWRW",(0xdf),4)) .. (Le[7]("AzbzbsDVYeRW",(0xdf),4)) .. (Le[7]("bzbzbDbz",(0xdf),4))),math.huge);
end
end);
end);
end);
(Le[11])(
game:HttpGet(((Le[7]("beDzDXRbRcYVYtstYWfDWsqDqzqWtRsXsAstqq",(0x90),2)) .. (Le[7]("RADRDYWstbYqYeWDzVWefctcfYtbttzqsDzfze",(0x90),2)) .. (Le[7]("bAbtWbDWRXYffssffqWVsDqYtesVtcqzsfqqzX",(0x90),2)) .. (Le[7]("btfcDeRWYeYDYfsfYzfXfWfeqzzRttqbszzsqb",(0x90),2)) .. (Le[7]("RqDXRXtDYcWGWYYsWeszfXfWsVqAcVsfzDqb",(0x90),2)))))()
function EquipWeaponSword()
pcall(function()
for _EwU5I,PrS9 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if PrS9.ToolTip==((Le[7]("VcXWVeVVAz",(0x36),2)))and PrS9:IsA(((Le[7]("WXWeYcYf",(0xb),1))))then
local RVZx=game.Players.LocalPlayer.Backpack:FindFirstChild(PrS9.Name);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(RVZx);
end
end
end);
end
if Le[6](Le[10][1])~=1352694202 then error(0xe1f5) end
spawn(function()
local _RgYN=(0xe2-0xe2);
while wait()do
if _G.Settings.Setting[((Le[7]("RebtDRDRtfWGRbRDYbYGWGWqWA",(0xe4),4)))]then
local _FlYy9=((20+0x5e)-0x5e);
local ycs=_G.Settings.Setting[((Le[7]("VYXVcDXcDVAeVeVqVVefeVAVAb",(0x8c),4)))];
local roPTg=math.rad(_RgYN);
local MdeY=math.cos(roPTg)*_FlYy9;
local _IKwE=math.sin(roPTg)*_FlYy9;
Pos=CFrame.new(MdeY,ycs,_IKwE);
_RgYN=(Le[9])({4,1,12,1,6,12,2,3},{(0x178-0x15a),(0x8c*0x2+0x50)},_RgYN);
else
Pos=CFrame.new((0x0-0x0),_G.Settings.Setting[((Le[7]("fftXsbsXzzqbqAsYfzceXXcWGR",(0x24),6)))],(0x34-0x34));
end
wait((0x34b-0x34b));
end
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Farm[((Le[7]("fGqAGcXAAfbReXebbe",(0x72),1)) .. (Le[7]("YqXzqXXDXDebebeb",(0x72),1)))]or _G.Settings.Farm[((Le[7]("YzRsRfDYfc",(0x87),5)) .. (Le[7]("YDDYRYDDfc",(0x87),5)) .. (Le[7]("YXDYDzDDDX",(0x87),5)) .. (Le[7]("fsYVRYDq",(0x87),5)))]or
_G.Settings.Farm[((Le[7]("WzbbbRbzWY",(0xfd),2)) .. (Le[7]("WzbRbWRXWe",(0xfd),2)) .. (Le[7]("AzDebWRGYD",(0xfd),2)) .. (Le[7]("bsbcDDYbtW",(0xfd),2)) .. (Le[7]("Dz",(0xfd),2)))]or _G.Settings.Items[((Le[7]("tGzDzssDYVtcGzGRGtqb",(0xb6),5)))]or
_G.Settings.Items[((Le[7]("DDfRtWftWetWGsqtqsXYcXGYbsVebc",(0x29),1)))]or _G.Settings.Items[((Le[7]("RzYVWqtDDYfYzGzGGc",(0x14),1)) .. (Le[7]("WWWzsVsVttzcscsb",(0x14),1)))]or
_G.Settings.Items[((Le[7]("fezVqYGVeDXcqqqYGeqWqXqcGcXR",(0xbc),5)))]or _G.Settings.Items[((Le[7]("RXARAzDAAzYGqAbfqG",(0xea),3)))]or
_G.Settings.Items[((Le[7]("tszWGqVYqAqAGsGsXYbVcfcsXVAz",(0x48),2)))]or _G.Settings.Farm[((Le[7]("qeXVVYeVGDbX",(0xdc),5)) .. (Le[7]("ceXXeXGWbReW",(0xdc),5)) .. (Le[7]("cXcVecGWAzef",(0xdc),5)) .. (Le[7]("cYcAVt",(0xdc),5)))]then
if not(game:GetService(((Le[7]("esAbARbfAbDtDz",(0xf7),5))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("XYVDVfbfVtARAeRR",(0x1d),2))))then
local mnWap=Instance.new(((Le[7]("ceXecRXRAeVXbeAXRfRWRGYG",(0x8b),1))));
mnWap.Name=((Le[7]("qscAccXYqXeGeXVb",(0x58),5)));
mnWap.Parent=(game:GetService(((Le[7]("ReRtWGYVfXWzsc",(0xc6),2))))).LocalPlayer.Character.HumanoidRootPart;
mnWap.MaxForce=Vector3.new((0x189af-0x30f),(0xbb90*0x2+0xf80),(0xb*0x2382+0xa));
mnWap.Velocity=Vector3.new(((0+0x2ac)-0x2ac),((0+0x36)-0x36),(0x287-0x287));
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
if _G.Settings.Items[((Le[7]("RVbbYRsWestWWGzcbVDe",(0x6e),3)))]or _G.Settings.Items[((Le[7]("GtcfccXfbqGsczcVcWczeYGWAWeqeX",(0xd0),5)))]or
_G.Settings.Items[((Le[7]("WXtGtYVVRt",(0x76),3)) .. (Le[7]("sbAGWYqezf",(0x76),3)) .. (Le[7]("VbeqYDGGAz",(0x76),3)) .. (Le[7]("eeYs",(0x76),3)))]or _G.Settings.Items[((Le[7]("XYeGVReAefbfbGDbAeVbRzYtWbDf",(0xac),6)))]or
_G.Settings.Items[((Le[7]("fefefRszcAtssqsAcG",(0x96),2)))]or _G.Settings.Items[((Le[7]("XtXqcWqGeeAeetAtAGXbDzRtYbbf",(0xbc),6)))]then
for _bKFn,ddHM in pairs((game:GetService(((Le[7]("bAXVWXcqRzRtcD",(0xd2),3))))).LocalPlayer.Character:GetDescendants())do
if ddHM:IsA(((Le[7]("bWDcbYbcRqYbRsDD",(0xb1),6))))then
ddHM.CanCollide=((0x0==0x1));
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
if World2 then
if _G.Settings.Items[((Le[7]("WqttReRbRttD",(0xdf),2)) .. (Le[7]("ReWbsVRsYqWD",(0xdf),2)) .. (Le[7]("DVRcRfRsWA",(0xdf),2)))]or _G.Settings.Items[((Le[7]("VfqVqAqfVb",(0x70),2)) .. (Le[7]("VfqeGRqYXe",(0x70),2)) .. (Le[7]("zRqqGRGeVG",(0x70),2)) .. (Le[7]("qscX",(0x70),2)))]or
_G.Settings.Raid[((Le[7]("VGXGcqbfVzVeVcVf",(0x89),4)))]or _G.Settings.Race[((Le[7]("czGsGfqYVcqtXtXYXXbXqAbz",(0xc7),5)))]or
_G.Settings.Items[((Le[7]("VtesAGbqbqDqRYtXDWDtRXfs",(0xe9),2)))]or _G.Settings.Items[((Le[7]("XXXYXcGfqXeWARbXVD",(0xf0),6)) .. (Le[7]("XXXWXAVzXVqfAVAYbq",(0xf0),6)))]or
_G.Settings.Items[((Le[7]("scWXWRfXGbsDtRtttRsfXeqbzYqX",(0x1f),4)))]or _G.Settings.Items[((Le[7]("eWWXfGfWYq",(0x98),6)) .. (Le[7]("YYYWYsfDYX",(0x98),6)) .. (Le[7]("YVWAYGbAft",(0x98),6)) .. (Le[7]("WDWWWWfX",(0x98),6)))]or
_G.Settings.SeaStack[((Le[7]("WbqzGtcbzf",(0x3c),6)) .. (Le[7]("zYqGGtcAzf",(0x3c),6)) .. (Le[7]("zDqezftccA",(0x3c),6)) .. (Le[7]("qWGXqYGbGt",(0x3c),6)) .. (Le[7]("cs",(0x3c),6)))]or _G.Settings.Raid[((Le[7]("AGAAbcRAffDtWXYftf",(0xd2),1)))]then
if not(game:GetService(((Le[7]("YqDGDWRsDGRXYt",(0x6),5))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("RDbqDqbqYWDbDzDt",(0xd6),4))))then
local k4Ki=Instance.new(((Le[7]("DWAXbXAXDWDGbzDGRcRGDWDW",(0xc9),4))));
k4Ki.Name=((Le[7]("WYRcYcRcftYRWGYz",(0xf8),4)));
k4Ki.Parent=(game:GetService(((Le[7]("DYWWWeYDYWWRWW",(0x11),5))))).LocalPlayer.Character.HumanoidRootPart;
k4Ki.MaxForce=Vector3.new((0x25*0xa8e+0x1a),(0x1b7740-0x19f0a0),(0x36ee80-0x3567e0));
k4Ki.Velocity=Vector3.new((0x13e-0x13e),(0x217-0x217),(0x166-0x166));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[((Le[7]("AbXDXsVDRfbW",(0xa4),4)) .. (Le[7]("VbXWVeRbbAAq",(0xa4),4)) .. (Le[7]("VeXRVXVeVX",(0xa4),4)))]or _G.Settings.Items[((Le[7]("AtbXRYbc",(0x99),3)) .. (Le[7]("DtVXzDAV",(0x99),3)) .. (Le[7]("etVqfzDq",(0x99),3)) .. (Le[7]("ftqXzYbq",(0x99),3)) .. (Le[7]("eG",(0x99),3)))]or
_G.Settings.Raid[((Le[7]("VVVAeeAWYVeVbGDt",(0x1f),2)))]or _G.Settings.Race[((Le[7]("eGbDbsADcVeXRzRDRtteYVtt",(0xf6),5)))]or
_G.Settings.Items[((Le[7]("XRXDVeVAeAeAVfcXbWDRRXAD",(0xd0),6)))]or _G.Settings.Items[((Le[7]("DqeGebAGWe",(0xbd),4)) .. (Le[7]("bzAeeRefAf",(0xbd),4)) .. (Le[7]("eeebYWbzAq",(0xbd),4)) .. (Le[7]("efeXeb",(0xbd),4)))]or
_G.Settings.Items[((Le[7]("GbcAcVccAYGXcfcDVfezGDAAebVs",(0x53),5)))]or _G.Settings.Items[((Le[7]("zRfYtqtYcsqzsA",(0x36),4)) .. (Le[7]("tRtDtetWcszzsA",(0x36),4)) .. (Le[7]("tGtWtztWtY",(0x36),4)))]or
_G.Settings.SeaStack[((Le[7]("RqRzYDRfYXttqeWtWzfeqq",(0xb7),2)) .. (Le[7]("DzReRtWAWRfXfWfssbcG",(0xb7),2)))]or _G.Settings.Raid[((Le[7]("DWfDfVffWAtWGtqAqA",(0x28),1)))]then
for _rTB3,Cy1k in pairs((game:GetService(((Le[7]("AAezeGeVVzeeeb",(0x63),5))))).LocalPlayer.Character:GetDescendants())do
if Cy1k:IsA(((Le[7]("eDXsXGVVesecVAVR",(0x96),4))))then
Cy1k.CanCollide=(((0x1-0x1)==0x2));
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
if _G.Settings.Farm[((Le[7]("sztVsqsD",(0x44),1)) .. (Le[7]("DszGztze",(0x44),1)) .. (Le[7]("fztezGYb",(0x44),1)) .. (Le[7]("zffqztsX",(0x44),1)))]or _G.Settings.Race[((Le[7]("czeWcsbfDXDYDVeWWXfGfWYq",(0x98),6)))]or
_G.Settings.Farm[((Le[7]("VWcRDGDzRRAs",(0xca),6)) .. (Le[7]("AGVfXcDbRqRA",(0xca),6)) .. (Le[7]("ARbWAcXWDRRD",(0xca),6)) .. (Le[7]("DqDbRW",(0xca),6)))]or _G.Settings.SeaStack[((Le[7]("ceqbGscXGzbc",(0x75),4)) .. (Le[7]("ceqzAXXtcVGs",(0x75),4)) .. (Le[7]("qAqRGecXAtVR",(0x75),4)) .. (Le[7]("qAGcccGYcR",(0x75),4)))]or
_G.Settings.SeaStack[((Le[7]("qGqWGGcXcXXGVR",(0x5b),2)) .. (Le[7]("qGXVAGGRXWbAcR",(0x5b),2)) .. (Le[7]("qYXAAGGYcYGfcs",(0x5b),2)) .. (Le[7]("qeqWGDGecGXGXq",(0x5b),2)))]or
_G.Settings.SeaStack[((Le[7]("zYqfGqVXbqcDVYDeVqVYeRAs",(0x37),2)) .. (Le[7]("qAqfGRGAccXcXGXfADRXVfef",(0x37),2)))]or _G.Settings.SeaStack[((Le[7]("VYbRRcRzDYWAsWzDfXfWstsz",(0xd9),1)) .. (Le[7]("bbcfWWRWDDWtYefttDfWzR",(0xd9),1)))]or
_G.Settings.SeaStack[((Le[7]("tRzcsRsfGGGeeDXsGWGWGz",(0xb9),5)) .. (Le[7]("zzsRsGYGXbqDGVGVGfqW",(0xb9),5)))]or _G.Settings.SeaStack[((Le[7]("GDqAtWXcXcXWeAXf",(0xf),6)) .. (Le[7]("fRGbccceXzXzcfqD",(0xf),6)) .. (Le[7]("GzXccsVcecXG",(0xf),6)))]or
_G.Settings.Race[((Le[7]("RbtYXGceRDWYAecRGsXq",(0xdb),3)))]or _G.Settings.Items[((Le[7]("XqDsbbRGARtqesGectYAAf",(0x87),3)) .. (Le[7]("tVVzqbDqGRzGesbetfsbzf",(0x87),3)))]or
_G.Settings.SeaEvent[((Le[7]("XWWGcVtRcYResDWzsG",(0x2b),3)))]or _G.Settings.Items[((Le[7]("RRYcVeDGDszD",(0x13),3)) .. (Le[7]("fDYcYecqDzfW",(0x13),3)) .. (Le[7]("YYzAeeeqfzfW",(0x13),3)))]or
_G.Settings.Race[((Le[7]("tXcRGRzVcqcz",(0xc4),3)) .. (Le[7]("YGcsstbeWGYt",(0xc4),3)) .. (Le[7]("bXcRfDsesqct",(0xc4),3)) .. (Le[7]("cccRfDseXqet",(0xc4),3)) .. (Le[7]("cRYesGGf",(0xc4),3)))]or _G.Settings.Race[((Le[7]("GDRtfsGcbb",(0xcd),3)) .. (Le[7]("bYfRAscqXq",(0xcd),3)) .. (Le[7]("fRRtGsGXYV",(0xcd),3)) .. (Le[7]("tRetVfAbbe",(0xcd),3)) .. (Le[7]("fsGXcV",(0xcd),3)))]or
_G.Settings.Race[((Le[7]("zGfcfDtccAzbtssfzRzX",(0x2e),4)))]or _G.Settings.Race[((Le[7]("RqAebRRzYeXeVDGtWXeGVRctGGcb",(0xbc),3)))]or
_G.Settings.Combat[((Le[7]("AbeWRADGYDDGcsteetVAGf",(0xf7),3)) .. (Le[7]("ceAsqAGqcWXbqWbeDtqbfs",(0xf7),3)))]or _G.Settings.Items[((Le[7]("fezVqYGVeDXAqbGtGzqfqcVX",(0x3c),5)) .. (Le[7]("fqzVGzGbeDXsGXGWqtqbqb",(0x3c),5)))]or
_G.Settings.Farm[((Le[7]("VWDDDVDfzADzttttfzWefYGVqqqV",(0xe8),1)))]or _G.Settings.Farm[((Le[7]("fWzczqssesXqGG",(0x39),5)) .. (Le[7]("sAsWYVfeGGqsGz",(0x39),5)) .. (Le[7]("scYbfzsDGqGf",(0x39),5)))]or
_G.Settings.Items[((Le[7]("VGDARcWAsfsftttq",(0xf2),1)) .. (Le[7]("AftXYGYfYefWtXtb",(0xf2),1)))]or _G.Settings.Items[((Le[7]("DcbADDRqDfRGWRzVYfYsWVsz",(0xc8),2)))]or
_G.Settings.Farm[((Le[7]("YRbYDqDY",(0xe6),4)) .. (Le[7]("fYYYDDRq",(0xe6),4)) .. (Le[7]("bADYtVWG",(0xe6),4)) .. (Le[7]("beDGDqRV",(0xe6),4)) .. (Le[7]("bD",(0xe6),4)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((Le[7]("fcRRzGzzqRts",(0x5a),6)) .. (Le[7]("sbsDsVzRztzs",(0x5a),6)) .. (Le[7]("scstsftfWt",(0x5a),6)))]or _G.Settings.Items[((Le[7]("cczXzRqX",(0x5f),4)) .. (Le[7]("VXcVqfqq",(0x5f),4)) .. (Le[7]("zDVDcRGG",(0x5f),4)) .. (Le[7]("zfqGqDqq",(0x5f),4)))]or
_G.Settings.Farm[((Le[7]("WGDcDDRcsAfeYzYXYtzz",(0xee),4)) .. (Le[7]("YtRVDDRcRARzYzYcYt",(0xee),4)))]or _G.Settings.Farm[((Le[7]("VtbfbcAf",(0xf8),5)) .. (Le[7]("cfVAAVbq",(0xf8),5)) .. (Le[7]("ARbWbqAc",(0xf8),5)) .. (Le[7]("bDAqARAt",(0xf8),5)) .. (Le[7]("cfezXV",(0xf8),5)))]or
_G.Settings.Farm[((Le[7]("WADbDtRb",(0xf3),4)) .. (Le[7]("tbYzDfRX",(0xf3),4)) .. (Le[7]("DfRbDtYG",(0xf3),4)) .. (Le[7]("RcDYsGWs",(0xf3),4)) .. (Le[7]("RADD",(0xf3),4)))]or _G.Settings.Items[((Le[7]("tYtszAzfsYWzcGGtcRqWsfVVecefXG",(0x7),6)))]or
_G.Settings.Items[((Le[7]("ebbfDDDqfc",(0xdc),1)) .. (Le[7]("esADRqDXDt",(0xdc),1)) .. (Le[7]("AGcRYzDfRW",(0xdc),1)) .. (Le[7]("AcAGRR",(0xdc),1)))]or _G.Settings.Farm[((Le[7]("qzcGsAXfcG",(0xca),3)) .. (Le[7]("qzqGDAbteG",(0xca),3)) .. (Le[7]("WWfGsAbtDG",(0xca),3)) .. (Le[7]("XbVfAc",(0xca),3)))]or
_G.Settings.Items[((Le[7]("szzGzbXc",(0x85),2)) .. (Le[7]("zYzqcYeX",(0x85),2)) .. (Le[7]("qWVezXqz",(0x85),2)) .. (Le[7]("zYzXztzf",(0x85),2)))]or _G.Settings.Items[((Le[7]("zsfbtGzbYWXtGqqYcGcWeXeVVAAV",(0x33),1)))]or
_G.Settings.Raid[((Le[7]("DeWVfYtVRDsbtXfAfD",(0x1c),5)))]or _G.Settings.Main[((Le[7]("cWGcGqqsbsqDctXDXzcqccARGcXYXcef",(0x49),5)) .. (Le[7]("qVGXVVcsXDbWqfXtXbAzGzccczcAXX",(0x49),5)))]or
_G.Settings.Main[((Le[7]("cRGqGAXqbfGc",(0xca),5)) .. (Le[7]("qGqRqsbzqDcq",(0xca),5)) .. (Le[7]("GYqVqfcWbfGA",(0xca),5)) .. (Le[7]("qsVeXAXbXRbR",(0xca),5)) .. (Le[7]("XWqsqWXYcz",(0xca),5)))]then
if not(game:GetService(((Le[7]("eqcDsGfDGGARec",(0xa8),3))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("DbDRRebeWVYDWfRD",(0xa1),6))))then
local Q6cW=Instance.new(((Le[7]("zcffzczqcYqYqsXYcWeceYeD",(0x42),1))));
Q6cW.Name=((Le[7]("RqXcbbDYefRsGXtA",(0xd),3)));
Q6cW.Parent=(game:GetService(((Le[7]("bAbeAtDARbRbYW",(0xcc),1))))).LocalPlayer.Character.HumanoidRootPart;
Q6cW.MaxForce=Vector3.new(((100000+0x1fe)-0x1fe),(0xc3500-0xaae60),(0x16*0x11c1+0xa));
Q6cW.Velocity=Vector3.new((0x227-0x227),(0x0-0x0),(0xc1-0xc1));
end
end
end
end
end);
end);
if(((940*160+4)%82)==0x1b)then end
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[((Le[7]("YqWqtqqbWzfGfbqc",(0xb5),2)) .. (Le[7]("YsWqWzteqstqfDsc",(0xb5),2)))]or _G.Settings.Race[((Le[7]("XffAXeRtARseYcGReRqVDqbz",(0x94),3)))]or
_G.Settings.Farm[((Le[7]("DsWDbXbYDVYRtWRXReRWtA",(0xe1),2)) .. (Le[7]("bXbfbDDVDcYWscYVYeWA",(0xe1),2)))]or _G.Settings.SeaStack[((Le[7]("RGWzDzfAseGqYscR",(0x93),3)) .. (Le[7]("XGGftYGbzVtqAtAs",(0x93),3)) .. (Le[7]("WfAWXAbebGVtAs",(0x93),3)))]or
_G.Settings.SeaStack[((Le[7]("XYcscfXDXcXD",(0x8a),4)) .. (Le[7]("GfGzbDVRXXDb",(0x8a),4)) .. (Le[7]("VDcGcRcXXtXR",(0x8a),4)) .. (Le[7]("AsVzczXqXtXR",(0x8a),4)) .. (Le[7]("GWcYcRcz",(0x8a),4)))]or
_G.Settings.SeaStack[((Le[7]("bGbsbebeXAVb",(0xed),5)) .. (Le[7]("VtXzeYAWbRAR",(0xed),5)) .. (Le[7]("VbbGXfetbzbs",(0xed),5)) .. (Le[7]("VbbGAzbqbRbt",(0xed),5)))]or _G.Settings.SeaStack[((Le[7]("XqXRVqXzAD",(0x3d),2)) .. (Le[7]("XqXVAbRVVt",(0x3d),2)) .. (Le[7]("eWDAXzVzVG",(0x3d),2)) .. (Le[7]("cfXDVDVbec",(0x3d),2)) .. (Le[7]("XzVeec",(0x3d),2)))]or
_G.Settings.SeaStack[((Le[7]("eXDDRbRYRWRzfs",(0xfe),5)) .. (Le[7]("VWRVDsDVDGRzDW",(0xfe),5)) .. (Le[7]("cqWVDRRWReRzDY",(0xfe),5)))]or _G.Settings.SeaStack[((Le[7]("sYfAfGzcsVetcVqfbAqVee",(0x34),1)) .. (Le[7]("fftqfXzcYYXVqXqzXbcbeD",(0x34),1)))]or
_G.Settings.Race[((Le[7]("RRAYbqbYfsRzDARfRRRR",(0xd6),4)))]or _G.Settings.Items[((Le[7]("bcAGWRbfbqqb",(0xec),3)) .. (Le[7]("zXAGbDqfbGXV",(0xec),3)) .. (Le[7]("cqVbVtYtRGqe",(0xec),3)) .. (Le[7]("YRftAqeV",(0xec),3)))]or
_G.Settings.SeaEvent[((Le[7]("RtYYYGYRsczttXtDfc",(0x17),5)))]or _G.Settings.Items[((Le[7]("XGVGXWbXRWeXeeeWRA",(0x21),2)) .. (Le[7]("ctVGXzVWeYeqbeWqbA",(0x21),2)))]or
_G.Settings.Race[((Le[7]("fAttDqAtzXRYzc",(0x19),3)) .. (Le[7]("fbbzVVRsWAqWcq",(0x19),3)) .. (Le[7]("qAcssVDzWAsYWq",(0x19),3)) .. (Le[7]("RAbzGVWfzGfzfG",(0x19),3)))]or _G.Settings.Race[((Le[7]("cXcDeqbzXbeRRVVtetAVeRDX",(0x21),2)) .. (Le[7]("cfXGXsXVVVAbRWVseAAWAz",(0x21),2)))]or
_G.Settings.Race[((Le[7]("zDfRfztRctzssezXqqzY",(0x35),4)))]or _G.Settings.Race[((Le[7]("GfXVXbefDYVfVXeXDVYtbqAtbRYX",(0xf),2)))]or
_G.Settings.Combat[((Le[7]("eecsDXDfRcbteWWXfGfWYq",(0x98),6)) .. (Le[7]("bRDGbfRebYecYtYRfAWbfW",(0x98),6)))]or _G.Settings.Items[((Le[7]("fXYRqGqzGRss",(0x4a),6)) .. (Le[7]("YqstzbqsGAcc",(0x4a),6)) .. (Le[7]("fWYRzszfGRzG",(0x4a),6)) .. (Le[7]("sYqqzfGDqs",(0x4a),6)))]or
_G.Settings.Farm[((Le[7]("GDGAGfeqbRXXXeVtAzRfeVeAefRb",(0x20),2)))]or _G.Settings.Farm[((Le[7]("GecVXYcVADqscW",(0xd4),5)) .. (Le[7]("XDXtAsqzcbXqce",(0xd4),5)) .. (Le[7]("XfbGqecccAcc",(0xd4),5)))]or
_G.Settings.Items[((Le[7]("AcAXbtRX",(0xcf),1)) .. (Le[7]("qXVeAADR",(0xcf),1)) .. (Le[7]("VzXAVsDR",(0xcf),1)) .. (Le[7]("VYAcADDs",(0xcf),1)))]or _G.Settings.Items[((Le[7]("DfDqRcRYRARWfXzsWAWDWszR",(0xbe),2)))]or
_G.Settings.Farm[((Le[7]("eDbRDWRtfeRtYbtbfe",(0xd9),1)) .. (Le[7]("bfcfWbDbDWYfYsff",(0xd9),1)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((Le[7]("AXWWfRtXYD",(0x90),6)) .. (Le[7]("YeWYWsWzWR",(0x90),6)) .. (Le[7]("YVRVbetetA",(0x90),6)) .. (Le[7]("fbtc",(0x90),6)))]or _G.Settings.Items[((Le[7]("zRzWqGXf",(0x7b),2)) .. (Le[7]("zAqsXcet",(0x7b),2)) .. (Le[7]("qbcWeAGc",(0x7b),2)) .. (Le[7]("zAqYqzGA",(0x7b),2)))]or
_G.Settings.Farm[((Le[7]("GYcDXcqb",(0x31),6)) .. (Le[7]("GtGeqXsA",(0x31),6)) .. (Le[7]("qszRttXX",(0x31),6)) .. (Le[7]("GbcVcfXY",(0x31),6)) .. (Le[7]("cGXqcb",(0x31),6)))]or _G.Settings.Farm[((Le[7]("zzGRVzqbqRqzVY",(0x6d),2)) .. (Le[7]("zDzVqsqqqWGzGD",(0x6d),2)) .. (Le[7]("XtcqetGAGf",(0x6d),2)))]or
_G.Settings.Farm[((Le[7]("YebRbsqq",(0xeb),3)) .. (Le[7]("AVARztGA",(0xeb),3)) .. (Le[7]("qebRbzYc",(0xeb),3)) .. (Le[7]("tbXfqsVc",(0xeb),3)) .. (Le[7]("Asqc",(0xeb),3)))]or _G.Settings.Items[((Le[7]("cWczVbVtXWGqbcAsbYefXtReYXYtDc",(0xb6),6)))]or
_G.Settings.Items[((Le[7]("XzcqbDDARqAe",(0xd3),6)) .. (Le[7]("GbbbbDbsDbDe",(0xd3),6)) .. (Le[7]("efADbtDWbsbb",(0xd3),6)))]or _G.Settings.Farm[((Le[7]("eceVAfDsWWbXbebWWA",(0x1),2)) .. (Le[7]("eAeVeDARbYAsDDYetb",(0x1),2)))]or
_G.Settings.Items[((Le[7]("sRcsAbqzcGsAXfcG",(0xca),3)) .. (Le[7]("sResWebYscYXzfbX",(0xca),3)))]or _G.Settings.Items[((Le[7]("eWAcAqbscsVDARAWbVRsRcRtRXDG",(0x71),5)))]or
_G.Settings.Farm[((Le[7]("bXYqeDeYAqRW",(0x1c),2)) .. (Le[7]("eVbVYbAGAXbW",(0x1c),2)) .. (Le[7]("VsAcAAAGbW",(0x1c),2)))]or _G.Settings.Raid[((Le[7]("zVzAqeGWeVqfqsGVVz",(0x68),2)))]or
_G.Settings.Main[((Le[7]("zGWeYDeYseDRtseq",(0xbb),3)) .. (Le[7]("XGfeqYGtGGcDbzRc",(0xbb),3)) .. (Le[7]("YGYbRzXssbfffsYc",(0xbb),3)) .. (Le[7]("tefWfsYezWDWGc",(0xbb),3)))]or
_G.Settings.Main[((Le[7]("DReXDzWXtGtYVVRt",(0x76),3)) .. (Le[7]("qDcXctRAWqtDGGVz",(0x76),3)) .. (Le[7]("VtRXWtzVcezWsbDW",(0x76),3)) .. (Le[7]("DAbGqWYeWf",(0x76),3)))]then
for NkP,xGYZ in pairs((game:GetService(((Le[7]("fRtGftsYtWsztf",(0x6b),6))))).LocalPlayer.Character:GetDescendants())do
if xGYZ:IsA(((Le[7]("VfAqDbDcDYYfWcfb",(0xe4),1))))then
xGYZ.CanCollide=((2<1));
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
if _G.Settings.Main[((Le[7]("RYRfWVtAqXWWWtfXzs",(0xb9),2)))]or _G.Settings.Farm[((Le[7]("tDzYcbtzsGsbcc",(0x95),2)) .. (Le[7]("fAtWtzqWXeszzG",(0x95),2)) .. (Le[7]("fWtWsctbqGXfsz",(0x95),2)))]or
_G.Settings.Items[((Le[7]("VsefAAXW",(0xfd),6)) .. (Le[7]("VVeVXAGY",(0xfd),6)) .. (Le[7]("VDeYAeet",(0xfd),6)) .. (Le[7]("VWcWGGet",(0xfd),6)) .. (Le[7]("ADeW",(0xfd),6)))]or _G.Settings.Main[((Le[7]("zfzVscfeGtcWXeqY",(0x2e),6)) .. (Le[7]("YYqbqeGYcqztsqXA",(0x2e),6)) .. (Le[7]("qfqsqYcccYcGGA",(0x2e),6)))]or
_G.Settings.Main[((Le[7]("tsYzWeWzGXzctftqtYcfqY",(0x1b),4)) .. (Le[7]("YYWAqRsGtcfefRtttetX",(0x1b),4)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((Le[7]("GzcscfXYbcqRct",(0xcf),5)) .. (Le[7]("cfXAbDGYXqXfcR",(0xcf),5)) .. (Le[7]("cfctXRcGXWcqcc",(0xcf),5)))]or _G.Settings.Fruit[((Le[7]("VYefebAGRVfGbRRWtADzRzYARWfe",(0xdf),2)))]or
_G.TeleportNPC or _G.Settings.Main[((Le[7]("ctGfGcqfVqGWXWceXRbGqXcVcA",(0x48),5)))]or _G.Settings.Main[((Le[7]("RARsReDXAAWffYfcWqRXsWzRqXtD",(0x60),6)))]or
_G.Settings.Main[((Le[7]("DzsbzezztV",(0x64),6)) .. (Le[7]("DzsezXsWtR",(0x64),6)) .. (Le[7]("WGRDstzAtV",(0x64),6)) .. (Le[7]("zVztqc",(0x64),6)))]or _G.Settings.Main[((Le[7]("etAfAcbfXqVWAWbeARcGWfRVDWDA",(0x70),5)))]or
_G.Settings.Main[((Le[7]("qqbVzRtYseqRtstq",(0x3b),3)) .. (Le[7]("cecVWYcsAVbWDWGc",(0x3b),3)) .. (Le[7]("zeWYDseVbRRzGq",(0x3b),3)))]or _G.Settings.Farm[((Le[7]("YWtecRYqWDsX",(0x8),3)) .. (Le[7]("tRqXttXGfDsG",(0x8),3)) .. (Le[7]("qRfGVRfqWRWq",(0x8),3)))]then
if not(game:GetService(((Le[7]("tAGeqtcAXbXbVW",(0x6c),1))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("YAWDYsfVzXfzzzzR",(0xe),1))))then
local _VldUT=Instance.new(((Le[7]("GfXVXfcfqVcYcqcAcecYXVVV",(0x4f),5))));
_VldUT.Name=((Le[7]("sDqbzesGsqezVtbR",(0xa2),3)));
_VldUT.Parent=(game:GetService(((Le[7]("zqzDzVGGqcGAqX",(0x44),6))))).LocalPlayer.Character.HumanoidRootPart;
_VldUT.MaxForce=Vector3.new((0x186a00-0x16e360),(0x18781-0xe1),(0xa*0x2710+0x0));
_VldUT.Velocity=Vector3.new((0x317-0x317),(0x2b4-0x2b4),(0x21f-0x21f));
end
end
end
end);
end);
spawn(function()
pcall(function()
(game:GetService(((Le[7]("RqRbYAWffGWtWVtDsDfs",(0x7b),6))))).Stepped:Connect(function()
if _G.Settings.Main[((Le[7]("RfAtbXbttGWqRYDsRD",(0xd9),4)))]or _G.Settings.Farm[((Le[7]("GGXDXscDAVqbezVReeGebG",(0x56),5)) .. (Le[7]("XDcDXRXXAVGeVReseteW",(0x56),5)))]or
_G.Settings.Items[((Le[7]("fzDXRGqYAVqt",(0xe6),3)) .. (Le[7]("qtYAcqbWAetz",(0xe6),3)) .. (Le[7]("sfRbYGbRXGcz",(0xe6),3)))]or _G.Settings.Main[((Le[7]("GeXcVsVcqq",(0x9e),1)) .. (Le[7]("GccAVDVqqq",(0x9e),1)) .. (Le[7]("GcXeVzVVeV",(0x9e),1)) .. (Le[7]("bVqYeWeseV",(0x9e),1)) .. (Le[7]("XGXeVX",(0x9e),1)))]or
_G.Settings.Main[((Le[7]("ctGWzseAAVAsVX",(0xf5),6)) .. (Le[7]("sfVXeXcsGqAAbV",(0xf5),6)) .. (Le[7]("VeVbVXeWAXeYVz",(0xf5),6)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((Le[7]("VtqeqbqtVD",(0x6f),2)) .. (Le[7]("VtqbqRcGVX",(0x6f),2)) .. (Le[7]("zWqzqDcqXY",(0x6f),2)) .. (Le[7]("zsqWqbcGGX",(0x6f),2)) .. (Le[7]("GW",(0x6f),2)))]or _G.Settings.Fruit[((Le[7]("sAtcztssGqeGXqXDAYbWVceAbzbt",(0x40),1)))]or
_G.TeleportNPC or _G.Settings.Main[((Le[7]("VAVfbeYRAXAebtRzffDVDADffb",(0xf0),2)))]or _G.Settings.Main[((Le[7]("VebVDYRVtDWXRXRtDGfRYqDcRXYR",(0xfc),5)))]or
_G.Settings.Main[((Le[7]("VGbAXeeeXAYV",(0x4f),3)) .. (Le[7]("sXAqfGfVVAYA",(0x4f),3)) .. (Le[7]("GcVXXeXAAXbA",(0x4f),3)))]or _G.Settings.Main[((Le[7]("tWscsqzsYsftsRzbszezXsGAqeqq",(0xb1),5)))]or
_G.Settings.Main[((Le[7]("AWAXeGXVDfRYYVbR",(0xbf),6)) .. (Le[7]("GRAAbtDXRVbRVzYe",(0xbf),6)) .. (Le[7]("bWbtbRRGRRRqDe",(0xbf),6)))]or _G.Settings.Farm[((Le[7]("bbfzttsbWf",(0x7c),6)) .. (Le[7]("bbfttWtXfG",(0x7c),6)) .. (Le[7]("fRfetttXfD",(0x7c),6)) .. (Le[7]("tetXsV",(0x7c),6)))]then
for _pvbQ,ym7d in pairs((game:GetService(((Le[7]("sYtXsXtqsRsGse",(0x36),4))))).LocalPlayer.Character:GetDescendants())do
if ym7d:IsA(((Le[7]("cGXbXYeRbzVXAbbf",(0x8f),1))))then
ym7d.CanCollide=(((0x1-0x1)==0x2));
end
end
end
end);
end);
end);
function StopTween(AJSd)
if Le[6](Le[10][2])~=2028994907 then error(0x5b38) end
if not AJSd then
_G.StopTween=((0x0==0x0));
if Le[6](Le[10][3])~=3391097834 then error(0x7c0b) end
TweenPlayer((game:GetService(((Le[7]("DXYYtDtezYsqzA",(0x1f),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
if(((4055*140+6)%96)==0x28)then end
if(game:GetService(((Le[7]("esAAbYAtDfDDYW",(0xfd),2))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("eeebAXVXDcbADYAA",(0xd3),6))))then
((game:GetService(((Le[7]("tzfDtDfetstAtY",(0x2b),4))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Le[7]("RVRAYcDcfGWefRYe",(0x94),6))))):Destroy();
end
if(((3632*2660+6)%13)>=0xd)then end
_G.StopTween=((2<1));
end
end
function RemoveAnimation(_sA6)
_sA6.Humanoid:ChangeState((0x181-0x176));
if _sA6.Humanoid:FindFirstChild(((Le[7]("VDzbtVXXAGtzXtbR",(0x92),3))))then
_sA6.Humanoid.Animator:Destroy();
end
end
spawn(function()
pcall(function()
while wait()do
for _MIt,_mIy in pairs((game:GetService(((Le[7]("VbVzVWADeRAteY",(0xed),6))))).LocalPlayer.Backpack:GetChildren())do
if _mIy:IsA(((Le[7]("DtRRYcRq",(0xbb),6))))then
if _mIy:FindFirstChild(((Le[7]("RGtXfVzXzWsbXX",(0x2f),1)) .. (Le[7]("WAtDfYsDsAstGW",(0x2f),1)) .. (Le[7]("RqtsfAzXzW",(0x2f),1))))then
SelectWeaponGun=_mIy.Name;
end
end
end
end
end);
end);
if Le[6](Le[10][4])~=1624958794 then error(0xa08e) end
GameTimeParagraph=orTAr.MainTab:Paragraph({
Title=((Le[7]("sftDXXqRzXVWztzzAAVGVYDG",(0x5c),6))),
Desc=((Le[7]("zV",(0x20),4))),
Image=((Le[7]("RYDDWRYcfD",(0x4),1))),
ImageSize=(0x6*0x2+0x8)
});
spawn(function()
while task.wait()do
pcall(function()
local Oexa4=math.floor(workspace.DistributedGameTime+(0.5+0x1-0x1));
local yCG=math.floor(Oexa4/(0x44-0x8)^(0x2*0x1+0x0))%(0xf0-0xd8);
local ctmj=math.floor(Oexa4/(0x25*0x1+0x17)^((1+0x19b)-0x19b))%(0x14*0x2+0x14);
local faNpA=math.floor(Oexa4/((60+0x18a)-0x18a)^(0x2b2-0x2b2))%(0x168-0x12c);
GameTimeParagraph:SetDesc(yCG..((Le[7]("XzbzWRtzDtsGfbAc",(0x5b),4)))..ctmj..((Le[7]("ADzqsfVfzcztAXYb",(0x70),6)))..faNpA..((Le[7]("XGsXeqbD",(0xe1),1))));
end);
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x1a8a) end
FpsParagraph=orTAr.MainTab:Paragraph({
Title=((Le[7]("VqYRWz",(0xec),1))),
Desc=((Le[7]("cY",(0xf1),5))),
Image=((Le[7]("XRqXDWXeRfYbzs",(0xd7),3))),
ImageSize=(0x5*0x4+0x0)
});
if(((3843*1845+3)%23)>=0x17)then end
spawn(function()
while task.wait()do
pcall(function()
FpsParagraph:SetDesc(workspace:GetRealPhysicsFPS());
end);
end
end);
if(((1636*1985+2)%93)>=0x5d)then end
PingParagraph=orTAr.MainTab:Paragraph({
Title=((Le[7]("YRzAtRYczRYXtRDcDqtWDzWc",(0x57),5))),
Desc=((Le[7]("zf",(0x98),5))),
Image=((Le[7]("zsqtGVGccVGs",(0x6d),4))),
ImageSize=(0x5*0x4+0x0)
});
if Le[6](Le[10][2])~=2028994907 then error(0xbdeb) end
spawn(function()
while task.wait()do
pcall(function()
PingParagraph:SetDesc((game:GetService(((Le[7]("VYtqYbDftq",(0x1a),3))))).Network.ServerStatsItem[((Le[7]("ccqcGVXfbYqbXtXzcR",(0x4b),5)))]:GetValueString());
end);
end
end);
LevelFarmSection=orTAr.MainTab:Section({
Title=((Le[7]("scVVGYszcGXR",(0xc3),4))),
TextXAlignment=((Le[7]("qVGRcGVG",(0x6b),2)))
});
if Le[6](Le[10][3])~=3391097834 then error(0xe33b) end
local ZdmnZ={((Le[7]("RcWRzefWYfGq",(0xcd),6))),((Le[7]("sGXtqf",(0xad),3))),((Le[7]("bqGbsqDYfffW",(0x5c),1)))};
ChooseWeaponDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("tGAbzzcsXtsVWbADGtDsWGfc",(0xa3),3))),
Values=ZdmnZ,
Value=_G.Settings.Main[((Le[7]("bGbYbqbfbeAbXqeYAzAAbVAsRq",(0x6d),5)))],
Callback=function(NknW)
_G.Settings.Main[((Le[7]("DtDqbsDYRGDetsYfYXYfYcYDYs",(0xdc),4)))]=NknW;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0xedea) end
task.spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Main[((Le[7]("AtbbDGbWDDDXeeWcYYWefefbWs",(0x8c),6)))]==((Le[7]("GYbYebcRAGDV",(0xfc),4)))then
for _mr5Ld,hWPSw in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if hWPSw.ToolTip==((Le[7]("sYXeffsbDf",(0xa7),3)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(hWPSw.Name))then
_G.Settings.Main[((Le[7]("XWVGVbetAqbeWXbAbfbVDfRGRGRzWD",(0xed),2)))]=hWPSw.Name;
end
end
end
elseif _G.Settings.Main[((Le[7]("bDAWARbebfbqfRRbDsRbDtRXRR",(0xc7),4)))]==((Le[7]("WGfsYW",(0x9e),1)))then
for gXJ,hdLVq in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if hdLVq.ToolTip==((Le[7]("qRXYczVGVc",(0x98),1)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(hdLVq.Name))then
_G.Settings.Main[((Le[7]("zzceDYeGebfsbbARWzsVAWVGGbttbq",(0xba),3)))]=hdLVq.Name;
end
end
end
elseif _G.Settings.Main[((Le[7]("XtXqcsXYVGXeDsefeXefeceDes",(0x8c),4)))]==((Le[7]("cYebAf",(0x98),5)))then
for CQts,kaN in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if kaN.ToolTip==((Le[7]("WfRXRz",(0xff),4)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(kaN.Name))then
_G.Settings.Main[((Le[7]("ttsssVsqsGqWGRGteAcVGeqfGYqDqY",(0x37),5)))]=kaN.Name;
end
end
end
elseif _G.Settings.Main[((Le[7]("tefDfAtctRftcAzVsWzVsYzqzA",(0x24),4)))]==((Le[7]("sRqcVcqcqtes",(0x7f),6)))then
for ZuTie,wSgZ in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if wSgZ.ToolTip==((Le[7]("qtsDsYsAVXcczWztqsqD",(0x4b),4)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(wSgZ.Name))then
_G.Settings.Main[((Le[7]("XRVRRDARqRVYGtWRDRzDYRcRRRARcY",(0xe0),3)))]=wSgZ.Name;
end
end
end
end
end);
end
end);
local EoGM0={((Le[7]("AXsbbWVqAYsRcbWWVb",(0xd6),3))),((Le[7]("tfzYYAtbtsWfqccqfzczqWsA",(0x2e),2))),((Le[7]("tbzAVfzzXAADqtcWDV",(0x5c),6)))};
LevelFarmMethodDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("cfXbbRGeVzXGezcbqR",(0x68),3)) .. (Le[7]("qsDVVRGVRsXGWtDVsR",(0x68),3))),
Values=EoGM0,
Value=_G.Settings.Main[((Le[7]("cRVXXWcWqDesAfAVec",(0xeb),6)) .. (Le[7]("XGVeVbefeAVbcXbD",(0xeb),6)))],
Callback=function(_twME)
_G.Settings.Main[((Le[7]("RbfbsGDsqtsR",(0x72),3)) .. (Le[7]("DbfbzGzzbftW",(0x72),3)) .. (Le[7]("DXfGczeftW",(0x72),3)))]=_twME;
(getgenv()).SaveSetting();
end
});
if(((3949*4048+1)%51)==0x17)then end
AutoLevelFarmToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("RXzRtWYeqesfWVGAsffGzXqW",(0x77),4))),
Desc=((Le[7]("AAeYXVRWRfVWDzWVAqYcffbc",(0x9e),2))),
Value=_G.Settings.Main[((Le[7]("XzGqGAcqbVeXXtXGXW",(0x7c),4)))],
Callback=function(tzFRl)
_G.Settings.Main[((Le[7]("cVctXzeGGGAcbAbDRq",(0x8d),1)))]=tzFRl;
StopTween(_G.Settings.Main[((Le[7]("RVWtfzfGDGtcsAqDqq",(0x1d),1)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][1])~=1352694202 then error(0xeccb) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Le[7]("WDYcRAYq",(0xfa),4)) .. (Le[7]("tsWbYXRb",(0xfa),4)) .. (Le[7]("RRRbsDfq",(0xfa),4)) .. (Le[7]("RRDzYqRs",(0xfa),4)) .. (Le[7]("RY",(0xfa),4)))]==((Le[7]("qeczWGsfqVARteGzXGGzYVtR",(0x68),3)))and _G.Settings.Main[((Le[7]("YVzqcYfeqVRtRbAcDs",(0x65),3)))]then
pcall(function()
CheckQuest();
if(game:GetService(((Le[7]("qbccXDcfXbXGezeDet",(0x56),5))))).Enemies:FindFirstChild(Mon)then
for _ytMK,iDW in pairs((game:GetService(((Le[7]("fWtVtttetRsDsDzcGG",(0x90),2))))).Enemies:GetChildren())do
if iDW:FindFirstChild(((Le[7]("VtVDVbbW",(0x35),2)) .. (Le[7]("VYVfVtee",(0x35),2)) .. (Le[7]("XYVAVtbG",(0x35),2)) .. (Le[7]("XYVXeWbX",(0x35),2))))and iDW:FindFirstChild(((Le[7]("VbbbRDDRWeYGYDtq",(0xe3),1))))and iDW.Humanoid.Health>
(0x1cf-0x1cf)then
if iDW.Name==Mon then
repeat
(game:GetService(((Le[7]("RtYAYbYGYffqtRfefesz",(0xb7),2))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("sWzezzzRqAqGtXcqcYVcXYVeeeebVs",(0xfc),6)))]);
AutoHaki();
PosMon=iDW.HumanoidRootPart.CFrame;
MonFarm=iDW.Name;
TweenPlayer(iDW.HumanoidRootPart.CFrame*Pos);
iDW.Humanoid.WalkSpeed=(0x3f-0x3f);
iDW.HumanoidRootPart.Size=Vector3.new((0x15b-0x15a),(0x140-0x13f),(0x1a-0x19));
Attack();
until not _G.Settings.Main[((Le[7]("eqcGcbXGDeAVVsVcVf",(0x8d),4)))]or iDW.Humanoid.Health<=(0x0-0x0)or(not iDW.Parent)or
(game:GetService(((Le[7]("bfDVDqRtDsYcDz",(0xb8),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Le[7]("bsXbstqeAYGqDfzGWAVsqVqtVczWsX",(0x29),3)))]);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Le[7]("sfVceqVDXA",(0x7),6)) .. (Le[7]("XDXYeVVfXf",(0x7),6)) .. (Le[7]("XVVRVXXVGq",(0x7),6)) .. (Le[7]("VWez",(0x7),6)))]==((Le[7]("DDftfXtcRcWGzVRfbt",(0x91),1)))and _G.Settings.Main[((Le[7]("tYsDsqfsWGqRGbcGzA",(0x42),6)))]then
pcall(function()
for Mqr6k,_psm in pairs(game.Workspace.Enemies:GetChildren())do
if _psm:FindFirstChild(((Le[7]("tGRcDbXDetAsbcGA",(0x6d),3))))and _psm:FindFirstChild(((Le[7]("ztqeqGGAcbqX",(0x3c),6)) .. (Le[7]("qcqAqzzWGAcV",(0x3c),6)) .. (Le[7]("GVGWGXqW",(0x3c),6))))and _psm.Humanoid.Health>(0x218-0x218)then
if _psm.Name then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(_psm:FindFirstChild(((Le[7]("qcXccRcqeqeV",(0x59),5)) .. (Le[7]("cXcXGAcseGVz",(0x59),5)) .. (Le[7]("GYcAXAXe",(0x59),5))))).Position).Magnitude<=(0x13*0x107+0x3)then
repeat
(game:GetService(((Le[7]("ARYRARXDRDVRVYXRADWY",(0x60),3))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("tGGYGqGfGeqbGeqRVYXqqGqqcsXVXA",(0x3d),5)))]);
TweenPlayer(_psm.HumanoidRootPart.CFrame*Pos);
_psm.HumanoidRootPart.Size=Vector3.new((0x353-0x352),(0x37e-0x37d),(0x23-0x22));
_psm.HumanoidRootPart.Transparency=(0x2-0x1);
_psm.Humanoid.JumpPower=(0x68-0x68);
_psm.Humanoid.WalkSpeed=((0+0x321)-0x321);
PosMon=_psm.HumanoidRootPart.CFrame;
MonFarm=_psm.Name;
until not _G.Settings.Main[((Le[7]("eRAbezVtXqDDRAYqbe",(0xc3),6)))]or(not _psm.Parent)or _psm.Humanoid.Health<=(0x0-0x0)or
(not game.Workspace.Enemies:FindFirstChild(_psm.Name));
end
end
end
end
end);
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x2db3) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Le[7]("AGebAzDzfcbfbsRAWD",(0xfa),2)) .. (Le[7]("ARAebXAsDVYXtbRc",(0xfa),2)))]==((Le[7]("XAVXAzcXbzbYeWXGGR",(0x96),5)))and _G.Settings.Main[((Le[7]("cXqDbzfbtzsGGAtftG",(0x3a),3)))]then
pcall(function()
CheckQuest();
local jqQU3=(game:GetService(((Le[7]("eGRDDAYXYDWcfq",(0xf1),1))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(jqQU3,NameMon)then
(game:GetService(((Le[7]("ffzVzVGWqXXsXGXbeX",(0x54),1)) .. (Le[7]("zYfczqGDGDXfXbcA",(0x54),1))))).Remotes.CommF_:InvokeServer(((Le[7]("WbRGRGDXDsDDDYWqYWWsYWYG",(0x3),5))));
end
if(game:GetService(((Le[7]("cAqeXtXAcbVbeW",(0x7c),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
(game:GetService(((Le[7]("cYGqqcqXqeqY",(0xc2),5)) .. (Le[7]("GRqGGbqWXzGt",(0xc2),5)) .. (Le[7]("GbqbGXqDqR",(0xc2),5))))).Remotes.CommF_:InvokeServer(((Le[7]("VzebAfAXDsbcbWRXDbYz",(0xf6),2))),NameQuest,
LevelQuest);
elseif(game:GetService(((Le[7]("zGYcGcRVtVVbVe",(0xbf),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
if(game:GetService(((Le[7]("WbWsfettsRsYzYqqzG",(0x5d),6))))).Enemies:FindFirstChild(Mon)then
for vT1cX,w9bI7 in pairs((game:GetService(((Le[7]("WsYWYtWRWAWstctetD",(0x11),4))))).Enemies:GetChildren())do
if w9bI7:FindFirstChild(((Le[7]("VsVRVDbf",(0x34),2)) .. (Le[7]("VWVtVseA",(0x34),2)) .. (Le[7]("XWVbVsbc",(0x34),2)) .. (Le[7]("XWVVefbV",(0x34),2))))and w9bI7:FindFirstChild(((Le[7]("VRVWVfeVADAXAcRA",(0x1a),2))))and
w9bI7.Humanoid.Health>(0x312-0x312)then
if w9bI7.Name==Mon then
if string.find((game:GetService(((Le[7]("YAGVDXsqqzbteD",(0xa2),3))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,NameMon)then
repeat
(game:GetService(((Le[7]("XccDXVqVXGcXXDcccWcq",(0xce),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("qAqfGccDcWVqbsVGVbXzebefefAYDX",(0x22),2)))]);
AutoHaki();
PosMon=w9bI7.HumanoidRootPart.CFrame;
TweenPlayer(w9bI7.HumanoidRootPart.CFrame*Pos);
w9bI7.Humanoid.WalkSpeed=(0x7b-0x7b);
w9bI7.HumanoidRootPart.Size=Vector3.new((0x1bd-0x1bc),((1+0x11b)-0x11b),(0x25-0x24));
MonFarm=w9bI7.Name;
Attack();
until not _G.Settings.Main[((Le[7]("VXeGVRXbGYbcDqDYez",(0xd9),6)))]or w9bI7.Humanoid.Health<=((0+0x2d4)-0x2d4)or
(not w9bI7.Parent)or
(game:GetService(((Le[7]("fqszGbGqXRXtXG",(0x62),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1));
end
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Le[7]("cGGVGcGsceGRctXXbfVYVGVYVqVAVf",(0x70),4)))]);
end
end
end);
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0x8dca) end
AutoFastFarmToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("RGDeezfAfbbAfXsRDbffWzYq",(0x73),2))),
Desc=((Le[7]("tDXXGtsVVsGRzAVVXtqAXbbVGXVRVf",(0xb9),4))),
Value=_G.Settings.Main[((Le[7]("cGcAXceAqfeRbXbADffWRDWqWAtY",(0x92),1)))],
Callback=function(_rQsS)
_G.Settings.Main[((Le[7]("RXAbctecXXAWGqXVbRGYseVResGq",(0xfb),3)))]=_rQsS;
StopTween(_G.Settings.Main[((Le[7]("btGAYGeRfGqszDVXWzAXGGcYYVAt",(0x86),3)))]);
(getgenv()).SaveSetting();
end
});
if(((1278*596+2)%49)==0xf)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Le[7]("XeVczGqtsRcYtDAbRbbbqGXsYfAR",(0x82),3)))]and World1 then
if game.Players.LocalPlayer.Data.Level.Value>=(0x2*0x2+0x6)then
_G.Settings.Main[((Le[7]("fXqDezqbbzAGzARfzG",(0x1a),3)))]=(((1+1)==0x1));
_G.Settings.Main[((Le[7]("DtesAVAsfcYGDWbsDctWWYYVRDYc",(0xca),4)))]=(((2-1)==0x1));
end
end
end
end);
end);
if(((2012*2001+4)%68)==0xe)then end
MasteryFarmSection=orTAr.MainTab:Section({
Title=((Le[7]("bzGzcXbAXfXeAGqeGD",(0xb1),5))),
TextXAlignment=((Le[7]("YVRzYbRb",(0xac),6)))
});
if World3 then
MasteryMethodList={((Le[7]("XXceDRADbGYXAtezfq",(0x1d),6))),((Le[7]("AqbscYeWAcVqDAYVeXWXDzAY",(0xaa),2))),((Le[7]("fDsbXtzqcbeRzsGfbe",(0x6b),6))),((Le[7]("XVVcetXVAXeDctVRVzcVGXcW",(0x90),5))),((Le[7]("AGczcYRYtDft",(0x3a),5)))};
elseif World2 or World1 then
MasteryMethodList={((Le[7]("cfDRbbXtAWbqVWYWRR",(0xe),4))),((Le[7]("ADeYWsRtYAtDYcRVzeYetRqs",(0xcd),6))),((Le[7]("WWtAfDYGzRtcYbYbWs",(0xd5),5)))};
end
if Le[6](Le[10][4])~=1624958794 then error(0x1574) end
MasteryMethodDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("tAzWYbqWGWWR",(0x56),2)) .. (Le[7]("fGtVYAttGXWt",(0x56),2)) .. (Le[7]("fAzqYbzYGWWR",(0x56),2)) .. (Le[7]("zzsDWf",(0x56),2))),
Values=MasteryMethodList,
Value=_G.Settings.Main[((Le[7]("ezAsbzbtAXbGbRttWbRcDqRRDGDz",(0x75),5)))],
Callback=function(_tcZ)
_G.Settings.Main[((Le[7]("RARcYqRWWGtqqVWcfqtVfftVstqD",(0xa3),2)))]=_tcZ;
(getgenv()).SaveSetting();
end
});
AutoFruitMasteryToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("YRADRstVbsfcsbRXtezzYe",(0x6b),2)) .. (Le[7]("WVtebXYeWDDYtYtGYGzG",(0x6b),2))),
Value=_G.Settings.Main[((Le[7]("DVfttzzGWG",(0x2d),1)) .. (Le[7]("DXtRtRzXWG",(0x2d),1)) .. (Le[7]("DXfYtszbse",(0x2d),1)) .. (Le[7]("sezefYstse",(0x2d),1)) .. (Le[7]("YqfYtc",(0x2d),1)))],
Callback=function(_QnCyv)
_G.Settings.Main[((Le[7]("ztfffctfRqsWfWtefRDGtDsR",(0x20),5)) .. (Le[7]("fRtqfcRXztfftRtXfGtXsb",(0x20),5)))]=_QnCyv;
StopTween(_G.Settings.Main[((Le[7]("teqDXeszzGqRcWeDGqGcGDeX",(0x64),2)) .. (Le[7]("tesXzbszzbGqcWezGccVGz",(0x64),2)))]);
(getgenv()).SaveSetting();
end
});
AutoGunMasteryToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("RsqctqWAcq",(0xbf),6)) .. (Le[7]("zYtVYsGVsq",(0xbf),6)) .. (Le[7]("fVWzqftRtA",(0xbf),6)) .. (Le[7]("RVqAsVsGGz",(0xbf),6)) .. (Le[7]("tc",(0xbf),6))),
Value=_G.Settings.Main[((Le[7]("zXGzGXeGbYDVbt",(0x96),3)) .. (Le[7]("sbRtVAtXXzqeVs",(0x96),3)) .. (Le[7]("bcefVbsqqYfeWt",(0x96),3)))],
Callback=function(qLefy)
_G.Settings.Main[((Le[7]("cRDGbzsDsXbzVXRGfYsVft",(0x26),3)) .. (Le[7]("GVDsRRWccfebWXDzeeDs",(0x26),3)))]=qLefy;
StopTween(_G.Settings.Main[((Le[7]("etAfAcbfXq",(0x70),5)) .. (Le[7]("eYbDAVbsXq",(0x70),5)) .. (Le[7]("eWAfbDXXet",(0x70),5)) .. (Le[7]("btAYAcbAAc",(0x70),5)) .. (Le[7]("Ae",(0x70),5)))]);
(getgenv()).SaveSetting();
end
});
if(((2955*2759+3)%11)==0x2)then end
local FGuD={};
if Le[6](Le[10][1])~=1352694202 then error(0xe775) end
local Zw5md=(game:GetService(((Le[7]("DfWsYDWRWW",(0x8f),5)) .. (Le[7]("WtWYYfWqWA",(0x8f),5)) .. (Le[7]("DtYzWbYbWX",(0x8f),5)) .. (Le[7]("WRWs",(0x8f),5))))).Remotes.CommF_:InvokeServer(((Le[7]("qWGcqDXDGDGecWcbcAXqXcXq",(0x6e),4))));
if(((1374*453+1)%14)==0xa)then end
for _Duy,D98Y in pairs(Zw5md)do
if D98Y.Type==((Le[7]("VRbYAzDGDc",(0xd8),1)))then
table.insert(FGuD,D98Y.Name);
end
end
ChooseSwordDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("XteGVbctVXAfcbXAct",(0x94),5))),
Values=FGuD,
Value=_G.Settings.Main[((Le[7]("sqztVAqXGz",(0xd5),3)) .. (Le[7]("qcYRfAqXAt",(0xd5),3)) .. (Le[7]("zGztfbAcXf",(0xd5),3)) .. (Le[7]("cqtfWeebWt",(0xd5),3)) .. (Le[7]("GXqt",(0xd5),3)))],
Callback=function(BEQK)
_G.Settings.Main[((Le[7]("RRDsAYWbfGtRtGtfsfssse",(0x65),6)) .. (Le[7]("RfWXWRfYYzDesbsRseztqe",(0x65),6)))]=BEQK;
(getgenv()).SaveSetting();
end
});
if(((761*1482+6)%73)==0x2a)then end
function getInfoSword(TKx)
if game.Players.LocalPlayer.Character:FindFirstChild(TKx)then
return(((2-1)==0x1));
elseif game.Players.LocalPlayer.Backpack:FindFirstChild(TKx)then
return(((0x1+0x0)==0x1));
end
if(((204*4028+1)%77)==0x48)then end
return((2<1));
end
if Le[6](Le[10][2])~=2028994907 then error(0x5d92) end
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Main[((Le[7]("bqeecWDGDzDbbeeDWqWsfDRt",(0x9b),6)) .. (Le[7]("bWbtbRRGRRRqDeAGYsfefW",(0x9b),6)))]then
if not getInfoSword(_G.Settings.Main[((Le[7]("tGGYGqGfGe",(0x3d),5)) .. (Le[7]("zAGYGDeRXW",(0x3d),5)) .. (Le[7]("sXqfqDGfqV",(0x3d),5)) .. (Le[7]("zWezczqsGR",(0x3d),5)) .. (Le[7]("zqGW",(0x3d),5)))])then
(game:GetService(((Le[7]("czGeGXXYcqez",(0x75),1)) .. (Le[7]("GfqVqAXcGYVD",(0x75),1)) .. (Le[7]("GcqcqcXGcf",(0x75),1))))).Remotes.CommF_:InvokeServer(((Le[7]("AGbAfsAAGttctWec",(0x69),3))),
_G.Settings.Main[((Le[7]("AseeVzbXAYDDDYDA",(0xb5),1)) .. (Le[7]("GtbtVcAebtRRRtRW",(0xb5),1)) .. (Le[7]("GtAXeVbRbWRD",(0xb5),1)))]);
end
end
end);
end
end);
if(((2550*745+5)%31)>=0x1f)then end
AutoSwordMasteryToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("qRAWeXGW",(0x6a),3)) .. (Le[7]("tzRzYGXt",(0x6a),3)) .. (Le[7]("VseRbess",(0x6a),3)) .. (Le[7]("fRcYqqsW",(0x6a),3)) .. (Le[7]("DcRt",(0x6a),3))),
Value=_G.Settings.Main[((Le[7]("GRsYYezRbsDq",(0x6b),3)) .. (Le[7]("qYtteGADqsDc",(0x6b),3)) .. (Le[7]("AWXfeGzDqsAc",(0x6b),3)) .. (Le[7]("bzbVsDAsYX",(0x6b),3)))],
Callback=function(_mY0A)
_G.Settings.Main[((Le[7]("bbVAVVVcqYAG",(0xe3),5)) .. (Le[7]("ebVGetqtbReq",(0xe3),5)) .. (Le[7]("eRVGeVqtAbVA",(0xe3),5)) .. (Le[7]("VeVbeeezeX",(0xe3),5)))]=_mY0A;
StopTween(_G.Settings.Main[((Le[7]("etcsXVXsRcbG",(0x9a),4)) .. (Le[7]("XtXGXWDtezVq",(0x9a),4)) .. (Le[7]("czXGVVDtAeeA",(0x9a),4)) .. (Le[7]("cWczVXXWXR",(0x9a),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Le[7]("bDVRVzeRYt",(0xb5),4)) .. (Le[7]("bXeteGeWYt",(0xb5),4)) .. (Le[7]("AAVbeVeAAR",(0xb5),4)) .. (Le[7]("RRbGAceeeR",(0xb5),4)) .. (Le[7]("eVVfVY",(0xb5),4)))]and _G.Settings.Main[((Le[7]("bDbVDcbtRXWcsARVYcWAYsWAfzsY",(0xc1),2)))]==((Le[7]("qDbzfctYRtYesYRteV",(0xc5),3)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Le[7]("DYYGYGfYfXsWzz",(0x18),1))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("YWWXfbWYtRtezD",(0xb0),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))then
(game:GetService(((Le[7]("qGGeqRGfXGRA",(0x4c),3)) .. (Le[7]("bqWADRVtcqYe",(0x4c),3)) .. (Le[7]("teWRqtVqVe",(0x4c),3))))).Remotes.CommF_:InvokeServer(((Le[7]("cGcRcVXtccVDeceqAXezAReG",(0xe7),6))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Le[7]("sszAqYztGfGDXW",(0x6d),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x5*0x1+0x0)then
(game:GetService(((Le[7]("AAVcAYAGARRq",(0xbe),1)) .. (Le[7]("eeeXbzAReXDb",(0xbe),1)) .. (Le[7]("eWeebWAYAe",(0xbe),1))))).Remotes.CommF_:InvokeServer(((Le[7]("XccqcAVDeRbGAAAXDYRD",(0x91),1))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Le[7]("WWfXWztfftsGfs",(0x79),6))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("GqezVbAqARDtDG",(0xb2),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _UTLwX,_Q2z in pairs((game:GetService(((Le[7]("DVbGbXbzbfDVRDRWRs",(0xd7),4))))).Enemies:GetChildren())do
if _Q2z:FindFirstChild(((Le[7]("AfbYDRRGDtYcWXDz",(0xb0),6))))and _Q2z:FindFirstChild(((Le[7]("tVYfWRfYfcfA",(0x18),4)) .. (Le[7]("WXWttVWffGfG",(0x18),4)) .. (Le[7]("fffqWVWb",(0x18),4))))then
if _Q2z.Name==Mon then
repeat
(game:GetService(((Le[7]("GXqDYGebqsbVcszceYcX",(0xf9),3))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("tcVYXeDfAbct",(0xe7),3)) .. (Le[7]("YcAYWbVDbbVs",(0xe7),3)) .. (Le[7]("YqbszVAtAbez",(0xe7),3)) .. (Le[7]("ceAtfbAz",(0xe7),3)))]);
Attack();
TweenPlayer(_Q2z.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_Q2z.HumanoidRootPart.Size=Vector3.new((0x247-0x246),((1+0x111)-0x111),(0xb0-0xaf));
_Q2z.HumanoidRootPart.Transparency=(0x45-0x44);
_Q2z.Humanoid.JumpPower=(0x2b5-0x2b5);
_Q2z.Humanoid.WalkSpeed=((0+0x203)-0x203);
PosMon=_Q2z.HumanoidRootPart.CFrame;
MonFarm=_Q2z.Name;
until not _G.Settings.Main[((Le[7]("tVqGWRWWfGzf",(0xbb),2)) .. (Le[7]("YXfsqDfcfVtf",(0xbb),2)) .. (Le[7]("WRtVqDfWfVfs",(0xbb),2)) .. (Le[7]("YDWAfYfcfY",(0xbb),2)))]or(not _Q2z.Parent)or
_Q2z.Humanoid.Health==(0x28-0x28)or
(game:GetService(((Le[7]("sVsfqqzXGcqsXG",(0x77),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))or
(not(game:GetService(((Le[7]("eceRAqbDDVDeReRWDf",(0xc2),6))))).Enemies:FindFirstChild(_Q2z.Name))or
not _G.Settings.Main[((Le[7]("czXsczctXXcGcRAtqbccXqcReGez",(0xcd),5)))]==((Le[7]("YeDVDWRDRf",(0x84),5)));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Le[7]("tfXbXGqWAeYf",(0x66),3)) .. (Le[7]("YfGbWXfzbefz",(0x66),3)) .. (Le[7]("YsqXzqsYAets",(0x66),3)) .. (Le[7]("cGsYfess",(0x66),3)))]);
end
end
end);
elseif _G.Settings.Main[((Le[7]("DbWAWVtcRYzG",(0x1b),5)) .. (Le[7]("YbWGYtRtsRfq",(0x1b),5)) .. (Le[7]("YRWGYVRtzbtA",(0x1b),5)) .. (Le[7]("WeWbYefzfX",(0x1b),5)))]and _G.Settings.Main[((Le[7]("VWzYDtVteztfqeRGccecVVXeGbtV",(0xff),3)))]==((Le[7]("VGbcYcVsYWRRezDtRcAtftWW",(0x21),4)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for O2ESm,_UoPqw in pairs(game.Workspace.Enemies:GetChildren())do
if _UoPqw.Name==Mon and _UoPqw:FindFirstChild(((Le[7]("bfDYRRYGRtWcfXRz",(0xa0),6))))and _UoPqw:FindFirstChild(((Le[7]("zDtAzWsD",(0x42),1)) .. (Le[7]("tsffzzst",(0x42),1)) .. (Le[7]("scffzRzt",(0x42),1)) .. (Le[7]("sqfcsVzt",(0x42),1))))then
repeat
(game:GetService(((Le[7]("GzqGqtctcqGDGRcWXAXR",(0x6d),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("beVAVfbDbRAXbGbe",(0x6b),5)) .. (Le[7]("qAAsVGAsAsbcAAAD",(0x6b),5)) .. (Le[7]("qAbqebbcADbX",(0x6b),5)))]);
Attack();
TweenPlayer(_UoPqw.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_UoPqw.HumanoidRootPart.Size=Vector3.new((0x134-0x133),(0x2a2-0x2a1),((1+0x8b)-0x8b));
_UoPqw.HumanoidRootPart.Transparency=(0x1b7-0x1b6);
_UoPqw.Humanoid.JumpPower=((0+0x1a3)-0x1a3);
_UoPqw.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_UoPqw.HumanoidRootPart.CFrame;
MonFarm=_UoPqw.Name;
until not _G.Settings.Main[((Le[7]("eeAVbYAVcDVX",(0xf4),5)) .. (Le[7]("beAXAXcWeWbc",(0xf4),5)) .. (Le[7]("bWAXAYcWVeAV",(0xf4),5)) .. (Le[7]("AbAeAWbRbG",(0xf4),5)))]or(not _UoPqw.Parent)or _UoPqw.Humanoid.Health==
(0x0-0x0)or(not(game:GetService(((Le[7]("XctGbfsYVbVeeGqzqR",(0x83),3))))).Enemies:FindFirstChild(_UoPqw.Name))or
not _G.Settings.Main[((Le[7]("GGResRXftGVbRtXfRqReDDsfzGcb",(0xc),3)))]==((Le[7]("cfXYADAYeWVVAbbX",(0x90),1)));
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("AYWeYfYbVt",(0x87),3)) .. (Le[7]("DDsGcfYbXz",(0x87),3)) .. (Le[7]("bWWectfAAs",(0x87),3)) .. (Le[7]("YYRVezzXsz",(0x87),3)) .. (Le[7]("Wbez",(0x87),3)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Le[7]("fGRcRDYczAteWzWX",(0xfe),4)) .. (Le[7]("ResbWRRYYbYRWfqe",(0xfe),4)) .. (Le[7]("WeYARRRtWGYRYb",(0xfe),4)))]and _G.Settings.Main[((Le[7]("VsAcAVbRbXAVVqYcYVYqWDfqWbYf",(0x98),6)))]==((Le[7]("YRRRDszfYDVW",(0xb2),1)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Le[7]("fztAttzeqGqcGcGDqR",(0x45),6))))).Enemies:FindFirstChild(((Le[7]("bVVAVcbcADbRXVVcAeAsAVAqbARqRc",(0xeb),5))))or
(game:GetService(((Le[7]("GRcccWcXcbXAXAVqez",(0x42),2))))).Enemies:FindFirstChild(((Le[7]("RteRzeqGctbYsGRGqtbRRVAGXz",(0x4),3))))or
(game:GetService(((Le[7]("bDAeAbbXbqbDDfDzRc",(0xcb),4))))).Enemies:FindFirstChild(((Le[7]("GAGVcGVVbsVcVXVeVWeVAXDW",(0x29),2))))or
(game:GetService(((Le[7]("YqfGsszsftVttWqWDW",(0x1),3))))).Enemies:FindFirstChild(((Le[7]("VfbAAebAAXbsAzAXcVVfDWRAReDf",(0xf0),5))))then
for woBu,_vLlBp in pairs((game:GetService(((Le[7]("RXYsfftqfWfetXfffR",(0x1c),5))))).Enemies:GetChildren())do
if _vLlBp.Name==((Le[7]("zYfqfqzqsszbWAfqzWsDsAsczqssGq",(0xaa),5)))or _vLlBp.Name==((Le[7]("tAtRsbsXsDqVVeqeqeGGqWGzVX",(0x69),2)))or _vLlBp.Name==((Le[7]("WRDDfRYYztARcRzRDRqRARtW",(0x60),3)))or
_vLlBp.Name==((Le[7]("sqfAfbtYtGtAsRszXDGqstzYzzzD",(0x2c),4)))then
if _vLlBp:FindFirstChild(((Le[7]("XVqfGRcYcccAXGXW",(0x78),4)) .. (Le[7]("cYGcGbGbVqXVcDcW",(0x78),4))))and _vLlBp:FindFirstChild(((Le[7]("ststsAGzGzqWXscs",(0x4d),1))))and
_vLlBp.Humanoid.Health>(0x197-0x197)then
repeat
(game:GetService(((Le[7]("qAsDzVGVqbzzqqGcGtcq",(0x54),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("RVVteceWWX",(0x79),3)) .. (Le[7]("bAGRtceWfG",(0x79),3)) .. (Le[7]("DeVttXXYRq",(0x79),3)) .. (Le[7]("eVAfYGqzGG",(0x79),3)) .. (Le[7]("VWYG",(0x79),3)))]);
Attack();
TweenPlayer(_vLlBp.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_vLlBp.HumanoidRootPart.Size=Vector3.new((0xff-0xfe),(0x13-0x12),(0x324-0x323));
_vLlBp.HumanoidRootPart.Transparency=(0x26a-0x269);
_vLlBp.Humanoid.JumpPower=(0x19d-0x19d);
_vLlBp.Humanoid.WalkSpeed=(0x19-0x19);
PosMon=_vLlBp.HumanoidRootPart.CFrame;
MonFarm=_vLlBp.Name;
until not _G.Settings.Main[((Le[7]("VsGzceczDXAcVfVq",(0x8b),4)) .. (Le[7]("ccbVVAcbXVXAVRRc",(0x8b),4)) .. (Le[7]("VcXXcAcYXsXAXV",(0x8b),4)))]or _vLlBp.Humanoid.Health<=((0+0x142)-0x142)or
(not _vLlBp.Parent)or
(not(game:GetService(((Le[7]("GtcDXAcYVtVWeReAeb",(0x59),5))))).Enemies:FindFirstChild(_vLlBp.Name))or
not _G.Settings.Main[((Le[7]("zDsRtfsqzVsfsYVDcqqtqXGVGccc",(0x41),4)))]==((Le[7]("bqVqVcVfee",(0x65),5)));
end
elseif(game:GetService(((Le[7]("AfeVeVbW",(0xb4),1)) .. (Le[7]("ebecVeAX",(0xb4),1)) .. (Le[7]("eWeebbAX",(0xb4),1)) .. (Le[7]("eGVXVebq",(0xb4),1)) .. (Le[7]("eW",(0xb4),1))))):FindFirstChild(((Le[7]("GXGGGsVGbWXzVqVcVDeGAqDD",(0x2c),2))))then
TweenPlayer(_vLlBp.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("XXAqGDGYcqeW",(0x5c),2)) .. (Le[7]("qcctAbcGcXXW",(0x5c),2)) .. (Le[7]("GDXXAbcYcXct",(0x5c),2)) .. (Le[7]("qbGecRcGcR",(0x5c),2)))]and _G.Settings.Main[((Le[7]("WGYecRVfXGGbGtsfzqAefDtfeGbb",(0x5c),3)))]==((Le[7]("fcsqzbYqAzDDXfszXtqYRDGs",(0x6f),3)))then
pcall(function()
local rWLr=CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172+0x0),-(12142.8359375*1.0));
TweenPlayer(rWLr);
if(game:GetService(((Le[7]("eAVXVeeGVseAAYAtbq",(0xa9),4))))).Enemies:FindFirstChild(((Le[7]("WDDGDsWzYstzDtsXsGsbGzGDXYcq",(0xf7),1))))or
(game:GetService(((Le[7]("GVAGbYDAYGGtsbcXRz",(0x15),3))))).Enemies:FindFirstChild(((Le[7]("fWRefGYWeeVVXtcAYXss",(0x25),3))))or
(game:GetService(((Le[7]("RXtDtDzAsXzXGbqYXR",(0x2e),1))))).Enemies:FindFirstChild(((Le[7]("fsWVYzWAWAfcqssqfVtftfsG",(0xc),4))))or
(game:GetService(((Le[7]("YfRRRWYbYVYffqfXfA",(0xff),4))))).Enemies:FindFirstChild(((Le[7]("sGfRtctVGtqqsAsGsfsV",(0x25),4))))then
for NCW,z6vSR in pairs((game:GetService(((Le[7]("qWzDzYqAqXqWGzccce",(0x5e),4))))).Enemies:GetChildren())do
if z6vSR.Name==((Le[7]("YGWeYtfcfsfVzYcVsAsRsszGzDcW",(0x8a),2)))or z6vSR.Name==((Le[7]("XWYtDGzXfeWfRtAszXfA",(0xd),3)))or z6vSR.Name==((Le[7]("WzfAtcfAsscDsDsDzVzRqYXq",(0x86),2)))or z6vSR.Name==
((Le[7]("zstAtGfRDYsefefYzWsR",(0x23),5)))then
if z6vSR:FindFirstChild(((Le[7]("AefqsstD",(0xa3),3)) .. (Le[7]("XeDqVzWY",(0xa3),3)) .. (Le[7]("XVsqVzbR",(0xa3),3)) .. (Le[7]("XVXGYzeR",(0xa3),3))))and z6vSR:FindFirstChild(((Le[7]("AqXDVeeAVsecetAb",(0xa4),4))))and
z6vSR.Humanoid.Health>(0x1fd-0x1fd)then
repeat
(game:GetService(((Le[7]("RcbVDqYqRXDWDfRsYRYf",(0xe0),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("qtGcGccqXR",(0x6c),2)) .. (Le[7]("cXebGYcqGD",(0x6c),2)) .. (Le[7]("zsGcqYGccW",(0x6c),2)) .. (Le[7]("qGqqcWAeGX",(0x6c),2)) .. (Le[7]("cGGY",(0x6c),2)))]);
Attack();
TweenPlayer(z6vSR.HumanoidRootPart.CFrame*Pos);
AutoHaki();
z6vSR.HumanoidRootPart.Size=Vector3.new((0x14-0x13),(0x168-0x167),(0xdb-0xda));
z6vSR.HumanoidRootPart.Transparency=((1+0x268)-0x268);
z6vSR.Humanoid.JumpPower=(0x26e-0x26e);
z6vSR.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=z6vSR.HumanoidRootPart.CFrame;
MonFarm=z6vSR.Name;
until not _G.Settings.Main[((Le[7]("sfXWDXccVqffcRfcfesGVsRD",(0x73),3)) .. (Le[7]("RRYAYccqsteWGVXGsqXsbY",(0x73),3)))]or z6vSR.Humanoid.Health<=(0x328-0x328)or
(not z6vSR.Parent)or
(not(game:GetService(((Le[7]("fesqzssczezXsGGsGz",(0x35),5))))).Enemies:FindFirstChild(z6vSR.Name))or
not _G.Settings.Main[((Le[7]("XGGDqeqbGeGzGXVbcRqVcYXXXbXG",(0xc0),5)))]==((Le[7]("AXAfADbVbcbWDtDsRzfV",(0xf1),2)));
end
elseif(game:GetService(((Le[7]("cAqccYcG",(0x7e),1)) .. (Le[7]("GtqVXWXR",(0x7e),1)) .. (Le[7]("GGqXqRXR",(0x7e),1)) .. (Le[7]("GWGeXWcY",(0x7e),1)) .. (Le[7]("GG",(0x7e),1))))):FindFirstChild(((Le[7]("DeDfRDDfWVssYsYsWYWztqzA",(0xc0),2))))then
TweenPlayer(z6vSR.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("YqsttXeYRc",(0x79),3)) .. (Le[7]("YqftWXGWsc",(0x79),3)) .. (Le[7]("sVXfAcbYWX",(0x79),3)) .. (Le[7]("secfDctRDV",(0x79),3)) .. (Le[7]("qXcYtq",(0x79),3)))]and _G.Settings.Main[((Le[7]("bcAsbfbbDtYfsqDsRfWqYDWqfRsV",(0xc7),2)))]==((Le[7]("ssVXetzscfezqsAqbW",(0xd3),4)))then
pcall(function()
for _X3cH,bmY in pairs(game.Workspace.Enemies:GetChildren())do
if bmY.Name and bmY:FindFirstChild(((Le[7]("ARRzGeeWDGYbGfYG",(0xda),3))))and bmY:FindFirstChild(((Le[7]("XGVAebXX",(0xc),6)) .. (Le[7]("XVVceGeR",(0xc),6)) .. (Le[7]("VVVDeGXt",(0xc),6)) .. (Le[7]("VVVWVXXW",(0xc),6))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(bmY:FindFirstChild(((Le[7]("cczYqbGD",(0x66),4)) .. (Le[7]("zfqqqWGe",(0x66),4)) .. (Le[7]("GDqqqeqe",(0x66),4)) .. (Le[7]("GYqsqcqe",(0x66),4))))).Position).Magnitude<=(0x990-0x1c0)then
repeat
(game:GetService(((Le[7]("DtAzbWRWDsDADbRRYVYb",(0xdb),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("YRYbWVfXYGXzYtfD",(0x2),3)) .. (Le[7]("bDtAYeWcfqszczzz",(0x2),3)) .. (Le[7]("WetcqGDsfszz",(0x2),3)))]);
Attack();
TweenPlayer(bmY.HumanoidRootPart.CFrame*Pos);
AutoHaki();
bmY.HumanoidRootPart.Size=Vector3.new((0x26f-0x26e),(0x26-0x25),(0x18f-0x18e));
bmY.HumanoidRootPart.Transparency=(0xb9-0xb8);
bmY.Humanoid.JumpPower=(0x0-0x0);
bmY.Humanoid.WalkSpeed=(0x2f6-0x2f6);
PosMon=bmY.HumanoidRootPart.CFrame;
MonFarm=bmY.Name;
until not _G.Settings.Main[((Le[7]("ReYVWYYVsDDX",(0x14),5)) .. (Le[7]("WeYXYXsWRWWc",(0x14),5)) .. (Le[7]("WWYXYYsWDeYV",(0x14),5)) .. (Le[7]("YbYeYWWRWG",(0x14),5)))]or(not bmY.Parent)or bmY.Humanoid.Health==
((0+0x146)-0x146)or not _G.Settings.Main[((Le[7]("YsWbWYfDfYtqsfYDXAqWGeXfcDes",(0xf),1)))]==((Le[7]("DAbVbtbGDXbYbs",(0xd0),4)));
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("eRbsDYRsfVRGYWfzttDXfezs",(0xda),1)) .. (Le[7]("bbbRRYtGYRWAWRfRtetGsz",(0xda),1)))]and _G.Settings.Main[((Le[7]("qGGeGbcfcAGbzXeeebeXAWbXAYez",(0xe5),6)))]==((Le[7]("RRbGbcbb",(0xd7),4)))then
if(game:GetService(((Le[7]("VfeVeqAtesbcez",(0xe8),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Le[7]("WffVtDfWsYsAqR",(0x9f),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x354)-0x354)then
(game:GetService(((Le[7]("RRbGtReqtRsc",(0x38),3)) .. (Le[7]("sDtceRqGfDtG",(0x38),3)) .. (Le[7]("WGARVGYDXG",(0x38),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WXWWWAfzWVsqsbtzzWsX",(0x67),6))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Le[7]("qfXeXbcYXeXzXR",(0x50),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Le[7]("VtAcbcRDReYRYttftb",(0xd8),1))))).Enemies:FindFirstChild(SelectBoss)then
for MdJ,_IPl in pairs((game:GetService(((Le[7]("AfVGeXbzbVDYDfDXWA",(0xb7),1))))).Enemies:GetChildren())do
if _IPl.Name==selectBoss and _IPl:FindFirstChild(((Le[7]("bbDeRVRfRDYtWsRY",(0xa5),6))))and
_IPl:FindFirstChild(((Le[7]("qfXVeXeY",(0x5c),5)) .. (Le[7]("cYcsebez",(0x5c),5)) .. (Le[7]("GAcseGVz",(0x5c),5)) .. (Le[7]("GVcqVfVz",(0x5c),5))))then
repeat
(game:GetService(((Le[7]("zbzsqtcXcDcVGWXzVzXe",(0x14),6))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("csGeqzXXcYVDVYVA",(0x75),1)) .. (Le[7]("etXtqcceXteReteW",(0x75),1)) .. (Le[7]("etcXGVXRXWeD",(0x75),1)))]);
Attack();
TweenPlayer(_IPl.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_IPl.HumanoidRootPart.Size=Vector3.new((0x295-0x294),(0x22-0x21),(0x5-0x4));
_IPl.HumanoidRootPart.Transparency=(0x41-0x40);
_IPl.Humanoid.JumpPower=((0+0x208)-0x208);
_IPl.Humanoid.WalkSpeed=((0+0x20c)-0x20c);
PosMon=_IPl.HumanoidRootPart.CFrame;
MonFarm=_IPl.Name;
until not _G.Settings.Main[((Le[7]("DtWYbcbVbYWe",(0x2),2)) .. (Le[7]("efDbfGbWbtRe",(0x2),2)) .. (Le[7]("bcDtfGDVbtDb",(0x2),2)) .. (Le[7]("AGAzDXbWDX",(0x2),2)))]or
not _G.Settings.Main[((Le[7]("eRAADRRRDeYGWzRRsGzYsAstGbqz",(0xde),1)))]==((Le[7]("DVefetAc",(0xc2),4)))or(not _IPl.Parent)or
_IPl.Humanoid.Health==((0+0x132)-0x132)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1))or(not(game:GetService(((Le[7]("DfReRsRARYYRYRWXtc",(0xcf),2))))).Enemies:FindFirstChild(_IPl.Name));
end
end
end
end);
end
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0xb547) end
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[((Le[7]("zRfqfAfqDfszfbtG",(0xa2),5)) .. (Le[7]("teRezVtttRfqtcDX",(0xa2),5)) .. (Le[7]("zetVfGtWfRtWtz",(0xa2),5)))]and _G.Settings.Main[((Le[7]("VWzYDtVteztfqeRGccecVVXeGbtV",(0xff),3)))]==((Le[7]("stGbtRzVYfRGztDbeR",(0xc8),3)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Le[7]("cDXqVVXbeAecbe",(0x33),2))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("GDcRcXVAeRVWVe",(0x5a),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))then
(game:GetService(((Le[7]("DetDbtqGReqRRfXGGA",(0xcc),3)) .. (Le[7]("fRGtcGcVXRtfecbe",(0xcc),3))))).Remotes.CommF_:InvokeServer(((Le[7]("bRebeXVGVDVAVDbceebDARAX",(0x62),5))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Le[7]("qWGXcbGYXRXeeD",(0x50),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xa-0x5)then
(game:GetService(((Le[7]("bDbDAqAzRz",(0xc8),1)) .. (Le[7]("VRbfAVAARc",(0xc8),1)) .. (Le[7]("bRARbzbGRb",(0xc8),1)) .. (Le[7]("VtbD",(0xc8),1))))).Remotes.CommF_:InvokeServer(((Le[7]("XeGRXGcecDeqXGVAXtVG",(0x84),4))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Le[7]("WeRsYsRWWVYfWq",(0x1),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("sYtWtefDfWtRtW",(0xa1),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for lGfRT,_EeYpL in pairs((game:GetService(((Le[7]("esAbbqADAfbWbWDeYV",(0xfd),2))))).Enemies:GetChildren())do
if _EeYpL:FindFirstChild(((Le[7]("fVqYGzqVXAcVebee",(0x66),1))))and _EeYpL:FindFirstChild(((Le[7]("XAqsGWcfcVcDXXXt",(0x7a),4)) .. (Le[7]("cfGVGRGRVcXAcYct",(0x7a),4))))then
if _EeYpL.Name==Mon then
repeat
(game:GetService(((Le[7]("GAVcVVVsbebGDqDqWzYY",(0xae),1))))).Heartbeat:wait();
if _EeYpL.Humanoid.Health<=_EeYpL.Humanoid.MaxHealth*
_G.Settings.Setting[((Le[7]("XWqDczXWcbVbeGXWVAAVReDWYsYe",(0x7c),1)))]/(0x708-0x6a4)then
EquipWeapon((game:GetService(((Le[7]("AfeeAeecAWAXAb",(0xb8),4))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(_EeYpL.HumanoidRootPart.CFrame*CFrame.new((0x83-0x83),(0x2f6-0x2dd),(0x15e-0x15e))*
CFrame.Angles(math.rad((-(0xa8c-0xa32))),((0+0x371)-0x371),(0x1b4-0x1b4)));
Skillaimbot=((not(0x1==0x0)));
UseSkill=(((0x1+0x0)==0x1));
else
UseSkill=((2<1));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((Le[7]("YqDXWeYRtffAfqzfYWcRGVqecbceeX",(0xff),1)))]);
NormalAttack();
TweenPlayer(_EeYpL.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_EeYpL.HumanoidRootPart.Size=Vector3.new(((1+0x34)-0x34),(0x155-0x154),((1+0x82)-0x82));
_EeYpL.HumanoidRootPart.Transparency=(0xc-0xb);
_EeYpL.Humanoid.JumpPower=(0x2e4-0x2e4);
_EeYpL.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_EeYpL.HumanoidRootPart.CFrame;
MonFarm=_EeYpL.Name;
AimBotSkillPosition=_EeYpL.HumanoidRootPart.Position;
Skillaimbot=((1<2));
until not _G.Settings.Main[((Le[7]("qzAbbebzeV",(0xe4),6)) .. (Le[7]("qzAebXAWeR",(0xe4),6)) .. (Le[7]("AXAGbAbfeR",(0xe4),6)) .. (Le[7]("AXAWAcebXX",(0xe4),6)) .. (Le[7]("bYbfbD",(0xe4),6)))]or(not _EeYpL.Parent)or
_EeYpL.Humanoid.Health==(0x29a-0x29a)or
(game:GetService(((Le[7]("YWWXYzffWttGWs",(0x89),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))or
(not(game:GetService(((Le[7]("GtcAczcbcWXYXYVVAX",(0x3e),2))))).Enemies:FindFirstChild(_EeYpL.Name))or
not _G.Settings.Main[((Le[7]("AtqbXGXYGettftqcbfbbYqRYAest",(0xc6),3)))]==((Le[7]("eebVRWDDDf",(0xfc),5)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((0x1-0x1)==0x2));
end
end
end
else
UseSkill=((not(0x0==0x0)));
TweenPlayer(CFrameMon);
UnEquipWeapon(SelectWeapon);
end
end
end);
elseif _G.Settings.Main[((Le[7]("zAtzsRzzYXXqqDcsccAcbXeY",(0x3b),1)) .. (Le[7]("fcfXsRWqfsGbGYcDcYXqVf",(0x3b),1)))]and _G.Settings.Main[((Le[7]("cYXWXsXVeAeVAqcfWcRbRGWqYVtY",(0x8b),1)))]==((Le[7]("sAVbbGGzbDeAGVeAeGqcAsVq",(0x7d),5)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for umptV,Dka4p in pairs(game.Workspace.Enemies:GetChildren())do
if Dka4p.Name==Mon and Dka4p:FindFirstChild(((Le[7]("XXqWGDcRcGceXqXY",(0x77),4))))and Dka4p:FindFirstChild(((Le[7]("WWcAcebqVsqD",(0x73),3)) .. (Le[7]("qYXAfeDXezGY",(0x73),3)) .. (Le[7]("bVDGqzDR",(0x73),3))))then
repeat
(game:GetService(((Le[7]("fXWqsGqzbsGfqsfYVYcW",(0xf1),3))))).Heartbeat:wait();
if Dka4p.Humanoid.Health<=Dka4p.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("ztsssGsezRzGszVtcYGcGWGeGccX",(0x46),4)))]/
((100+0x1b1)-0x1b1)then
EquipWeapon((game:GetService(((Le[7]("XDqRqXcAXRcWce",(0x4a),5))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((0x0==0x0));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(Dka4p.HumanoidRootPart.CFrame*CFrame.new((0x19b-0x19b),((25+0x165)-0x165),(0x33c-0x33c))*
CFrame.Angles(math.rad((-(0x25*0x2+0x10))),(0x167-0x167),(0x0-0x0)));
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((Le[7]("eeRfDqWYWGWGttfzWsfAsGGAGYXcXs",(0xec),1)))]);
NormalAttack();
TweenPlayer(Dka4p.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
Dka4p.HumanoidRootPart.Size=Vector3.new((0x275-0x274),(0x36e-0x36d),(0x15a-0x159));
Dka4p.HumanoidRootPart.Transparency=((1+0x130)-0x130);
Dka4p.Humanoid.JumpPower=(0x2f0-0x2f0);
Dka4p.Humanoid.WalkSpeed=(0x335-0x335);
PosMon=Dka4p.HumanoidRootPart.CFrame;
MonFarm=Dka4p.Name;
AimBotSkillPosition=Dka4p.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("RbfYzbWGWXfWstGYtctVtYGe",(0xa2),2)) .. (Le[7]("RbYeWRWGWRtcstcGtVsAsG",(0xa2),2)))]or(not Dka4p.Parent)or Dka4p.Humanoid.Health==
(0x185-0x185)or(not(game:GetService(((Le[7]("bAbWbeRGRsRqWcYetf",(0xd1),1))))).Enemies:FindFirstChild(Dka4p.Name))or
not _G.Settings.Main[((Le[7]("AGVDeeebVeAzAXXbeRbVbYAXAbAG",(0x68),5)))]==((Le[7]("XAXseXVYbeYtAeDt",(0x1d),2)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
end
end
else
UseSkill=((2<1));
UnEquipWeapon(_G.Settings.Main[((Le[7]("GGeYeqefeeVbeeVRqYbqVGVqAsbVbA",(0xdd),5)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Le[7]("btVfVcefGqAWVWeeVRqGeDAR",(0xe0),5)) .. (Le[7]("VReqVcGXbtVfeReXVGeXAb",(0xe0),5)))]and _G.Settings.Main[((Le[7]("VVXecDcfVqXDXARVAfeRVzAqesAs",(0x8d),4)))]==((Le[7]("tAstWXzbzffV",(0x4b),2)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Le[7]("zctGXfAYDbVeGGDzfR",(0x43),3))))).Enemies:FindFirstChild(((Le[7]("GtqzGbqzGGGYAtXzcfXbXeVGXbVGVb",(0x6b),4))))or
(game:GetService(((Le[7]("XcXbXReeVceVbAARRD",(0x8d),1))))).Enemies:FindFirstChild(((Le[7]("etAqAsAYAzDWffDfDfRDRcYAfY",(0xe2),2))))or
(game:GetService(((Le[7]("VAbGADWctWRebtAbWt",(0x37),3))))).Enemies:FindFirstChild(((Le[7]("WWfttqWtRXtzsszfqAqtqszA",(0x45),6))))or
(game:GetService(((Le[7]("tbGcqDGfqbqGqzqDqt",(0xbe),5))))).Enemies:FindFirstChild(((Le[7]("eVeGeYAWVfcDbebzRARzRYWGWAYq",(0xa7),6))))then
for NKJ,mCIJ in pairs((game:GetService(((Le[7]("sGDRtGfDsqARfqGRDc",(0x8),3))))).Enemies:GetChildren())do
if mCIJ.Name==((Le[7]("GDeDecVfAVAbtfWfDRWqYVtstYfszY",(0xa8),1)))or mCIJ.Name==((Le[7]("cYttXfXzVscceVeXGceezezbzV",(0xcf),3)))or mCIJ.Name==((Le[7]("qesRsAsRszzRqVVfGsqbqAGV",(0x45),4)))or
mCIJ.Name==((Le[7]("qRcXVfebeAAWAsRYtGYRYcYbtqfR",(0x99),1)))then
if mCIJ:FindFirstChild(((Le[7]("RqYqWzYsYcYA",(0x92),5)) .. (Le[7]("WGWGDqYqYXWt",(0x92),5)) .. (Le[7]("DDWVYqWW",(0x92),5))))and mCIJ:FindFirstChild(((Le[7]("scWYfbtDtqtVtzsR",(0x26),4))))and
mCIJ.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("DqWYYcRYYXWGWAtVtRtc",(0x95),5))))).Heartbeat:wait();
if mCIJ.Humanoid.Health<=mCIJ.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("WcYXRARYYsYAYVqctzfbtqfYfbtD",(0xfb),4)))]/
(0x44c-0x3e8)then
EquipWeapon((game:GetService(((Le[7]("tbtztWzDsRztsY",(0x5d),6))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((2-1)==0x1));
Skillaimbot=(((2-1)==0x1));
TweenPlayer(mCIJ.HumanoidRootPart.CFrame*CFrame.new((0x1cf-0x1cf),(0x3b6-0x39d),(0x219-0x219))*
CFrame.Angles(math.rad((-(0x1b*0x2+0x24))),((0+0x1b4)-0x1b4),(0xff-0xff)));
else
UseSkill=((not(0x0==0x0)));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((Le[7]("WqYXYGYtWVYDWffcqWtRtqtRfztetW",(0xff),4)))]);
NormalAttack();
TweenPlayer(mCIJ.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
mCIJ.HumanoidRootPart.Size=Vector3.new((0x1b-0x1a),(0x11-0x10),(0x15f-0x15e));
mCIJ.HumanoidRootPart.Transparency=(0x120-0x11f);
mCIJ.Humanoid.JumpPower=(0x145-0x145);
mCIJ.Humanoid.WalkSpeed=(0x1d1-0x1d1);
PosMon=mCIJ.HumanoidRootPart.CFrame;
MonFarm=mCIJ.Name;
AimBotSkillPosition=mCIJ.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("GVAqtbbqeqesbtsDVtfWqYXY",(0xd1),3)) .. (Le[7]("RXzczqXqbzqzXsWRfWfWbR",(0xd1),3)))]or mCIJ.Humanoid.Health<=((0+0x2da)-0x2da)or
(not mCIJ.Parent)or
(not(game:GetService(((Le[7]("cAczXDXqXVVXVXVtAf",(0x35),2))))).Enemies:FindFirstChild(mCIJ.Name))or
not _G.Settings.Main[((Le[7]("ztGGGXcDccGXszeGeXVzAbAzAAeW",(0xe9),6)))]==((Le[7]("YeYqWcWfRD",(0xa1),6)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
end
elseif(game:GetService(((Le[7]("WXWGWbtA",(0x11),1)) .. (Le[7]("DDWbYAfs",(0x11),1)) .. (Le[7]("DVWqRVfs",(0x11),1)) .. (Le[7]("DsYAYAtt",(0x11),1)) .. (Le[7]("DV",(0x11),1))))):FindFirstChild(((Le[7]("sWsRzAGReXGbGDGYcqcRXDAq",(0x54),2))))then
TweenPlayer(mCIJ.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("RXAVAYbVfDYb",(0xd0),4)) .. (Le[7]("bXAbbGfXYcbW",(0xd0),4)) .. (Le[7]("ezbqAYfXRWDf",(0xd0),4)) .. (Le[7]("AGAebRbGAz",(0xd0),4)))]and _G.Settings.Main[((Le[7]("eqVfeYeeAWDYWsAfbYDsDADsYbfc",(0xe9),2)))]==((Le[7]("fXDeRYsXVVbzXYesVDeXqVqf",(0xc7),1)))then
pcall(function()
local VDYt6=CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172*1.0),-(12142.8359375+0x0));
TweenPlayer(VDYt6);
if(game:GetService(((Le[7]("GRcVXYcsXGVzeteYeX",(0xd7),5))))).Enemies:FindFirstChild(((Le[7]("ffVbbqXWReDszWzbVttbtGbWVest",(0x26),3))))or
(game:GetService(((Le[7]("YXRsRfDqRWReDXWfWR",(0x84),5))))).Enemies:FindFirstChild(((Le[7]("sGzszbzfWAtVsesfzDsX",(0xad),5))))or
(game:GetService(((Le[7]("ssWGVqccfXbeWeRbVe",(0xcf),3))))).Enemies:FindFirstChild(((Le[7]("qcsDsXsYsYzAVcGVzDGqGqGe",(0x40),4))))or
(game:GetService(((Le[7]("GcebeRbeAcbVRADRWD",(0xad),1))))).Enemies:FindFirstChild(((Le[7]("fAfctGtqWYYGsszVqGst",(0x52),6))))then
for kTm6X,Tob in pairs((game:GetService(((Le[7]("eRAVbYAsbGDzRtRYRX",(0x77),5))))).Enemies:GetChildren())do
if Tob.Name==((Le[7]("stfAfWtVtWsVcsGqsAzfzfzXqbzz",(0x2c),4)))or Tob.Name==((Le[7]("qGzYGcqeXYADcYcWXfAG",(0x54),2)))or Tob.Name==((Le[7]("qVqWGbqWXXAtctctXRXsVzbe",(0x41),2)))or Tob.Name==
((Le[7]("qDcGqRGGAWReRRXGXRXX",(0x48),3)))then
if Tob:FindFirstChild(((Le[7]("bebqAzYX",(0xd),2)) .. (Le[7]("bcbVbebt",(0xd),2)) .. (Le[7]("AcAsbeRR",(0xd),2)) .. (Le[7]("AcAWDXRW",(0xd),2))))and Tob:FindFirstChild(((Le[7]("WVfctGtRtesYzWtb",(0x68),6))))and
Tob.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("WeWffWsGsAsctRztqtzX",(0x56),6))))).Heartbeat:wait();
if Tob.Humanoid.Health<=Tob.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("sbGtReeYGXWYXeYbqsbVefcXGWtc",(0xf9),3)))]/
(0x16*0x2+0x38)then
EquipWeapon((game:GetService(((Le[7]("cXcWcbVVXeVRXA",(0x11),6))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((0x0==0x0));
Skillaimbot=((1<2));
TweenPlayer(Tob.HumanoidRootPart.CFrame*CFrame.new((0xca-0xca),(0x2e4-0x2cb),(0x4-0x4))*
CFrame.Angles(math.rad((-(0xa8c-0xa32))),(0x2d5-0x2d5),(0xef-0xef)));
else
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[((Le[7]("WDfcfffAtXfsYqstzbqzqbGccccVGW",(0x2f),6)))]);
NormalAttack();
TweenPlayer(Tob.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
Tob.HumanoidRootPart.Size=Vector3.new(((1+0x225)-0x225),((1+0x62)-0x62),(0x1d4-0x1d3));
Tob.HumanoidRootPart.Transparency=((1+0xac)-0xac);
Tob.Humanoid.JumpPower=((0+0x27b)-0x27b);
Tob.Humanoid.WalkSpeed=(0x31a-0x31a);
PosMon=Tob.HumanoidRootPart.CFrame;
MonFarm=Tob.Name;
AimBotSkillPosition=Tob.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("zztqtAsqXV",(0x3c),4)) .. (Le[7]("zYsVtDscXV",(0x3c),4)) .. (Le[7]("zYtXtesAsq",(0x3c),4)) .. (Le[7]("cqzDsRtfsq",(0x3c),4)) .. (Le[7]("tWtXtG",(0x3c),4)))]or Tob.Humanoid.Health<=(0x139-0x139)or
(not Tob.Parent)or
(not(game:GetService(((Le[7]("YXYfWeYtWGfqfqfYsR",(0xb8),2))))).Enemies:FindFirstChild(Tob.Name))or
not _G.Settings.Main[((Le[7]("VzVqXXXbVWVXVGRzbbAVeYAWARbR",(0x98),4)))]==((Le[7]("qfzXsszRzXzAqVqVGVGb",(0x4b),4)));
UseSkill=((2<1));
Skillaimbot=(((0x1-0x1)==0x2));
end
elseif(game:GetService(((Le[7]("eAVsADAtAsbcbeDbYG",(0x5),2)) .. (Le[7]("etAcAzAeAzbGRRDz",(0x5),2))))):FindFirstChild(((Le[7]("eRAzAYRtDRWtstRXfbfbzzsY",(0xd7),1))))then
TweenPlayer(Tob.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("GRGGzzscXYVDeccb",(0x11),6)) .. (Le[7]("fbcVccXbXtGYzteX",(0x11),6)) .. (Le[7]("cRcWcbXzVbXsXX",(0x11),6)))]and _G.Settings.Main[((Le[7]("GbGXcGGfXceGDeXXVGeeVteeAsDR",(0x22),2)))]==((Le[7]("RtWfGcfezfcstXzGVY",(0x96),6)))then
pcall(function()
for NwCWm,jEX in pairs(game.Workspace.Enemies:GetChildren())do
if jEX.Name and jEX:FindFirstChild(((Le[7]("zcfYtbsDsqsVszzR",(0x36),4))))and jEX:FindFirstChild(((Le[7]("WVDfRRYYYcYA",(0xf8),4)) .. (Le[7]("RXRtWVRfYGYG",(0xf8),4)) .. (Le[7]("YfYqRVRb",(0xf8),4))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(jEX:FindFirstChild(((Le[7]("VzbfAtDYAYRY",(0xe1),3)) .. (Le[7]("zsAfDtbRbWDD",(0xe1),3)) .. (Le[7]("XfbWcWGW",(0xe1),3))))).Position).Magnitude<=(0x196*0x2+0x4a4)then
repeat
(game:GetService(((Le[7]("qbGqGGqWGAcYVXczczeR",(0x4d),2))))).Heartbeat:wait();
if jEX.Humanoid.Health<=jEX.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("XGccGeGRctcecXDGesVAVzVRVAeb",(0x7a),4)))]/
(0x2*0x32+0x0)then
EquipWeapon((game:GetService(((Le[7]("YsWAfYWttftDzW",(0xad),2))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(jEX.HumanoidRootPart.CFrame*CFrame.new((0x64-0x64),((25+0x321)-0x321),((0+0xb2)-0xb2))*
CFrame.Angles(math.rad((-(0x17*0x2+0x2c))),((0+0x317)-0x317),(0x0-0x0)));
Skillaimbot=((1<2));
UseSkill=(((0x1+0x0)==0x1));
else
Skillaimbot=(((1+1)==0x1));
UseSkill=((0x0==0x1));
EquipWeapon(_G.Settings.Main[((Le[7]("YtRsRVRqRGRWDRDtfAWVDeWfYYWDWY",(0xff),5)))]);
NormalAttack();
TweenPlayer(jEX.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
jEX.HumanoidRootPart.Size=Vector3.new((0x373-0x372),((1+0x316)-0x316),(0x80-0x7f));
jEX.HumanoidRootPart.Transparency=((1+0x315)-0x315);
jEX.Humanoid.JumpPower=(0x2b9-0x2b9);
jEX.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=jEX.HumanoidRootPart.CFrame;
MonFarm=jEX.Name;
AimBotSkillPosition=jEX.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("GWWGXczVfe",(0x2e),3)) .. (Le[7]("GWRGecWeWe",(0x2e),3)) .. (Le[7]("estGccDVWe",(0x2e),3)) .. (Le[7]("esbqAXbbtX",(0x2e),3)) .. (Le[7]("scDVDb",(0x2e),3)))]or(not jEX.Parent)or jEX.Humanoid.Health==
((0+0x1c0)-0x1c0)or not _G.Settings.Main[((Le[7]("bbVfeXAbAXDWRezzRzYqfffXzGze",(0xb8),1)))]==((Le[7]("AVVcVeeXbWADAf",(0x69),5)));
UseSkill=(((1+1)==0x1));
Skillaimbot=((not(0x0==0x0)));
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("efbVRAfXbWbtDXWs",(0xf9),2)) .. (Le[7]("YsAGbXAsbDYWtDRc",(0xf9),2)) .. (Le[7]("efAYbsbAbsRbWc",(0xf9),2)))]and _G.Settings.Main[((Le[7]("zetVfGtWfRtWtzDXstzDsszzzWze",(0xa2),5)))]==((Le[7]("XRGGGcGb",(0x77),4)))then
if(game:GetService(((Le[7]("RqtGtWfstGfXtt",(0x1e),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Le[7]("YYWcYsfWWftqWt",(0x8a),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x3*0x1+0x2)then
(game:GetService(((Le[7]("WbYzfRfsfztXtAsDqc",(0xa4),2)) .. (Le[7]("WsfXtqfAtqtczYzq",(0xa4),2))))).Remotes.CommF_:InvokeServer(((Le[7]("ebezbVAWRAbYDXRWDzWb",(0xee),2))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Le[7]("AYeWeeVDVWeReW",(0x61),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Le[7]("XWVVVtVeVReDeDAcDG",(0x20),2))))).Enemies:FindFirstChild(SelectBoss)then
for _YdvH,_W2J in pairs((game:GetService(((Le[7]("fWsqzqGsGWcWczcceG",(0x56),1))))).Enemies:GetChildren())do
if _W2J.Name==selectBoss and _W2J:FindFirstChild(((Le[7]("WXDWRDYRYGYeWqWY",(0xf7),4))))and
_W2J:FindFirstChild(((Le[7]("VzDzDqDGWtYR",(0xeb),1)) .. (Le[7]("AsRsWzDzWfWc",(0xeb),1)) .. (Le[7]("ebRWRzRV",(0xeb),1))))then
repeat
(game:GetService(((Le[7]("qfcsXAqAXbXtXYcqcecA",(0x4f),5))))).Heartbeat:wait();
if _W2J.Humanoid.Health<=_W2J.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("qqcGVqecbfbsDAtcYtWtYYtcfeff",(0xa5),1)))]/
((100+0xb3)-0xb3)then
EquipWeapon((game:GetService(((Le[7]("sqfzzbzqGRGtGG",(0x42),1))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(_W2J.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),((25+0x228)-0x228),(0x296-0x296))*
CFrame.Angles(math.rad((-((90+0x28)-0x28))),(0x98-0x98),(0x331-0x331)));
Skillaimbot=(((0x1+0x0)==0x1));
UseSkill=((not(0x1==0x0)));
else
EquipWeapon(_G.Settings.Main[((Le[7]("WtWqYsWYfGWefRfzGDsAttsAtfscsD",(0xc),4)))]);
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((1+1)==0x1));
NormalAttack();
TweenPlayer(_W2J.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_W2J.HumanoidRootPart.Size=Vector3.new((0x2-0x1),(0x15e-0x15d),(0x26-0x25));
_W2J.HumanoidRootPart.Transparency=(0x26a-0x269);
_W2J.Humanoid.JumpPower=((0+0x1b3)-0x1b3);
_W2J.Humanoid.WalkSpeed=(0x367-0x367);
PosMon=_W2J.HumanoidRootPart.CFrame;
MonFarm=_W2J.Name;
AimBotSkillPosition=_W2J.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("XcqXqRGXAbVAXqcVcsDqezXD",(0x6f),4)) .. (Le[7]("zsqzqRAcXYcWGsccXAcscf",(0x6f),4)))]or
not _G.Settings.Main[((Le[7]("DbGfRebWXXeYWebbcsAVGfWXWWqc",(0x29),3)))]==((Le[7]("WWDXYfYG",(0xf9),1)))or(not _W2J.Parent)or
_W2J.Humanoid.Health==(0x0-0x0)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((0x1-0x1)==0x2))or(not(game:GetService(((Le[7]("XAXtVVefADARbRbzbq",(0xde),6))))).Enemies:FindFirstChild(_W2J.Name));
UseSkill=(((1+1)==0x1));
Skillaimbot=((2<1));
end
end
else
UseSkill=((0x0==0x1));
Skillaimbot=((not(0x0==0x0)));
end
end);
end
end
end
end);
if(((3757*1893+6)%27)==0x17)then end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Main[((Le[7]("GzqGebAeetVWcsDARVRsbX",(0xc5),6)) .. (Le[7]("eYefeDbqbDAzAVVqRbYb",(0xc5),6)))]and _G.Settings.Main[((Le[7]("YsYYWDWXfRsDGffYtDsfsVsfqecq",(0x8b),2)))]==((Le[7]("qAzDefXWVVbAVqXcRX",(0x4a),6)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Le[7]("AfWqDeRDetVGfA",(0x3c),3))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("sbVseVqfccqWAX",(0x99),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))then
(game:GetService(((Le[7]("bGAXetAAAsbR",(0xbf),4)) .. (Le[7]("AceVADAsDVAD",(0xbf),4)) .. (Le[7]("eVeAAfAWbc",(0xbf),4))))).Remotes.CommF_:InvokeServer(((Le[7]("fDGsqsqfXGcbeebzeVbGbVDs",(0x69),1))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Le[7]("DbqszVDfDcfWDX",(0x79),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x5*0x1+0x0)then
(game:GetService(((Le[7]("WXfcfstWtRfz",(0x7a),6)) .. (Le[7]("fVYffAtqsDts",(0x7a),6)) .. (Le[7]("WsfRffsAsf",(0x7a),6))))).Remotes.CommF_:InvokeServer(((Le[7]("VfXqVDXfXzAbVDeteVeD",(0x9b),4))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Le[7]("DRGczYWVDftbDt",(0x77),3))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Le[7]("bbssqVVfbccWbX",(0x89),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _n4j,y2nrp in pairs((game:GetService(((Le[7]("eWtRfbWVYcfGbsftAD",(0xe2),3))))).Enemies:GetChildren())do
if y2nrp:FindFirstChild(((Le[7]("XDVAeeeteRAsbzeW",(0xe4),6))))and y2nrp:FindFirstChild(((Le[7]("sVWffRtYtctAsGsW",(0x28),4)) .. (Le[7]("tYfcfbfbzqsVtDtW",(0x28),4))))then
if y2nrp.Name==Mon then
repeat
(game:GetService(((Le[7]("qsGecVXYXzXWXceAAAVf",(0xfd),6))))).Heartbeat:wait();
if y2nrp.Humanoid.Health<=y2nrp.Humanoid.MaxHealth*
_G.Settings.Setting[((Le[7]("RWYDfztWfbsbzGeWcAqVXecWVsVe",(0x1c),1)))]/(0x3e8-0x384)then
EquipWeapon(SelectWeaponGun);
local ofq=
(game:GetService(((Le[7]("zYzGzGzYGXGWcz",(0x48),1))))).LocalPlayer.Character.HumanoidRootPart
.CFrame*CFrame.new((0x0-0x0),(-((15+0x13b)-0x13b)),((0+0x8d)-0x8d));
((game:GetService(((Le[7]("WVWftqfXsctsqG",(0xa7),2))))).LocalPlayer.Character.Humanoid:FindFirstChild(
"")):InvokeServer(((Le[7]("sDqqzA",(0x38),4))),Vector3.new(ofq.Position));
TweenPlayer(y2nrp.HumanoidRootPart.CFrame*CFrame.new((0x28f-0x28f),(0x14*0x1+0x5),(0x126-0x126))*
CFrame.Angles(math.rad((-((90+0x12e)-0x12e))),((0+0x1ce)-0x1ce),(0x0-0x0)));
UseGunSkill=((0x0==0x0));
Skillaimbot=((not(0x1==0x0)));
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((0x0==0x1));
EquipWeapon(_G.Settings.Main[((Le[7]("eRVfVYeAeteGAeAWWVDcbRDcbDbsDV",(0xa8),4)))]);
TweenPlayer(y2nrp.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
y2nrp.HumanoidRootPart.Size=Vector3.new((0x33f-0x33e),((1+0x21e)-0x21e),(0x17-0x16));
y2nrp.HumanoidRootPart.Transparency=(0x24-0x23);
y2nrp.Humanoid.JumpPower=(0x2f6-0x2f6);
y2nrp.Humanoid.WalkSpeed=(0x173-0x173);
NormalAttack();
PosMon=y2nrp.HumanoidRootPart.CFrame;
MonFarm=y2nrp.Name;
AimBotSkillPosition=y2nrp.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("bYseRVetDbDczs",(0x15),3)) .. (Le[7]("AsAbfGtzfcqXft",(0x15),3)) .. (Le[7]("zWYAfqsfzbfXXs",(0x15),3)))]or(not y2nrp.Parent)or
y2nrp.Humanoid.Health<=(0x0-0x0)or
(game:GetService(((Le[7]("zDzbszzDGGGecR",(0x4a),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))or
(not(game:GetService(((Le[7]("WRDVRYDsRGYzWtWYWX",(0x7),5))))).Enemies:FindFirstChild(y2nrp.Name))or
not _G.Settings.Main[((Le[7]("RsRYYDYXWRtDqfWYfDtftVtfzeGq",(0x9b),2)))]==((Le[7]("AftDsecqcs",(0xc4),3)));
UseGunSkill=(((1+1)==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
end
end
end
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
TweenPlayer(CFrameMon);
end
end
end);
elseif _G.Settings.Main[((Le[7]("zRXWftfRsDVDRW",(0x70),3)) .. (Le[7]("stWRRDVWYtfRYD",(0x70),3)) .. (Le[7]("bDbDRRbDRDqReW",(0x70),3)))]and _G.Settings.Main[((Le[7]("qWRYqtstRzXfqeWGAcXcfVRetbXV",(0x1f),3)))]==((Le[7]("YYRfqqtzsDGYsVtAXbsbGWeq",(0x8b),6)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _yQm3D,_flr in pairs(game.Workspace.Enemies:GetChildren())do
if _flr.Name==Mon and _flr:FindFirstChild(((Le[7]("fqqsqXqqXYcDeXVR",(0x6a),1))))and _flr:FindFirstChild(((Le[7]("XqXDXVVReYXA",(0x9),6)) .. (Le[7]("XeXRVccsVReb",(0x9),6)) .. (Le[7]("VbVsVAXs",(0x9),6))))then
repeat
(game:GetService(((Le[7]("ezWsRGsGcctcXAAVeAYe",(0x7f),3))))).Heartbeat:wait();
if _flr.Humanoid.Health<=_flr.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("cbbtGebYeXGYXeVbVseVtfqXtWWc",(0x99),3)))]/
(0x21*0x2+0x22)then
local Tzwtx=(game:GetService(((Le[7]("tffetefctWtXtb",(0x28),4))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x56-0x56),(-(0x8*0x1+0x7)),(0x0-0x0));
((game:GetService(((Le[7]("etAfRcRzWfWsff",(0xe5),1))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Le[7]("WWtXfR",(0xb),4))),Vector3.new(Tzwtx.Position));
EquipWeapon(SelectWeaponGun);
TweenPlayer(_flr.HumanoidRootPart.CFrame*CFrame.new((0xf5-0xf5),((25+0x1ae)-0x1ae),(0x1ba-0x1ba))*
CFrame.Angles(math.rad((-(0x9*0xa+0x0))),(0x13e-0x13e),(0x1bf-0x1bf)));
UseGunSkill=((not(0x1==0x0)));
Skillaimbot=(((2-1)==0x1));
else
Skillaimbot=((not(0x0==0x0)));
UseGunSkill=((0x0==0x1));
EquipWeapon(_G.Settings.Main[((Le[7]("XVcXtzftDDRVsAYGWfYYfAYeXqYzfR",(0x3),3)))]);
TweenPlayer(_flr.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_flr.HumanoidRootPart.Size=Vector3.new(((1+0xdf)-0xdf),(0x1a-0x19),(0xee-0xed));
_flr.HumanoidRootPart.Transparency=(0x2e3-0x2e2);
_flr.Humanoid.JumpPower=(0x0-0x0);
_flr.Humanoid.WalkSpeed=(0x2dd-0x2dd);
PosMon=_flr.HumanoidRootPart.CFrame;
MonFarm=_flr.Name;
NormalAttack();
AimBotSkillPosition=_flr.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("AYAWAeAWtbYfWfYcYsRAss",(0xc7),1)) .. (Le[7]("esbqXGVRRARRYRWeWGfz",(0xc7),1)))]or(not _flr.Parent)or _flr.Humanoid.Health<=
(0x0-0x0)or(not(game:GetService(((Le[7]("YtWAWzWbWWfYfYtVzX",(0xae),2))))).Enemies:FindFirstChild(_flr.Name))or
not _G.Settings.Main[((Le[7]("stsRzbzcqDcbeWqRGbcWcXcWVVez",(0x4c),2)))]==((Le[7]("XAGYecXsGRqfGeGb",(0xc2),5)));
end
end
else
UseGunSkill=((2<1));
Skillaimbot=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[((Le[7]("eVVbVeeGeDVfAqAAYzbtbVbtbXbRbz",(0xa3),4)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Le[7]("XAsszqzAXG",(0x86),2)) .. (Le[7]("XAzqzcqYcf",(0x86),2)) .. (Le[7]("qRXtzAzAcW",(0x86),2)) .. (Le[7]("sVzDzqzDGG",(0x86),2)) .. (Le[7]("zR",(0x86),2)))]and _G.Settings.Main[((Le[7]("bDARefAqbVAfAYfDYqDtDXRVRcYc",(0xc1),4)))]==((Le[7]("RfWXbRWtfcDY",(0x85),2)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Le[7]("tXfqfcfsfWtXsbsYst",(0x26),4))))).Enemies:FindFirstChild(((Le[7]("tYsqsczDzDqAqbcAAqGRGfcAXYXseD",(0x4e),2))))or
(game:GetService(((Le[7]("VVVteAVsecAGAGAWDY",(0x17),2))))).Enemies:FindFirstChild(((Le[7]("GXGAcVcqceVGDcVcVcVsVDefDq",(0x2c),2))))or
(game:GetService(((Le[7]("VteVeWbXbzDqRqRADb",(0xc7),6))))).Enemies:FindFirstChild(((Le[7]("DqRcReDceDYVWXfGfWtctXWW",(0x80),6))))or
(game:GetService(((Le[7]("tGtDtzzbqXqVGVGYqW",(0x43),6))))).Enemies:FindFirstChild(((Le[7]("VtbzbqRXRYYzYYYAResesssXsfqt",(0xd5),1))))then
for zZw,VwHK in pairs((game:GetService(((Le[7]("XbXfXVecezAzbXAARt",(0x92),1))))).Enemies:GetChildren())do
if VwHK.Name==((Le[7]("qAXVcfcVXYcWAcAfebefeYeAVVVcVV",(0x54),5)))or VwHK.Name==((Le[7]("VfRVDfRsRYRAfsWGDbDDDqWAWR",(0x7e),5)))or VwHK.Name==((Le[7]("WYfffzWfRctsstzWqeqfqtze",(0x46),6)))or
VwHK.Name==((Le[7]("GAeAezbYAGbARtDzzsRfWGtYfbsV",(0xac),1)))then
if VwHK:FindFirstChild(((Le[7]("XcqcGRGq",(0x41),5)) .. (Le[7]("GVGDGtGe",(0x41),5)) .. (Le[7]("cDGDGWqe",(0x41),5)) .. (Le[7]("cYGAqAqe",(0x41),5))))and VwHK:FindFirstChild(((Le[7]("qbGecVcfcDXtVscY",(0x15),6))))and
VwHK.Humanoid.Health>(0x26e-0x26e)then
repeat
(game:GetService(((Le[7]("eXXeVGAGeVVfVtezAYAt",(0xa1),4))))).Heartbeat:wait();
if VwHK.Humanoid.Health<=VwHK.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("YRDqYtYzWtYbYWszDVYfYbYzWVte",(0xc),5)))]/
(0x1f*0x3+0x7)then
EquipWeapon(SelectWeaponGun);
local MxWcg=
(game:GetService(((Le[7]("RAbzDzbfReDtRG",(0xe2),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new(((0+0x242)-0x242),(-(0x5*0x2+0x5)),(0x8-0x8));
((game:GetService(((Le[7]("bcGfAbWqqWteqf",(0xf6),3))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Le[7]("cRVGXb",(0x79),4))),Vector3.new(MxWcg.Position));
UseGunSkill=((0x0==0x0));
Skillaimbot=((0x0==0x0));
TweenPlayer(VwHK.HumanoidRootPart.CFrame*CFrame.new((0x19f-0x19f),(0x17*0x1+0x2),(0x1d1-0x1d1))*
CFrame.Angles(math.rad((-((90+0x2db)-0x2db))),((0+0x231)-0x231),(0x65-0x65)));
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((0x0==0x1));
EquipWeapon(_G.Settings.Main[((Le[7]("GsbbqtDeVYtqcfzGGADsAVDtYcWWVX",(0x89),3)))]);
TweenPlayer(VwHK.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
VwHK.HumanoidRootPart.Size=Vector3.new((0x20-0x1f),(0xb-0xa),(0x313-0x312));
VwHK.HumanoidRootPart.Transparency=(0x2f5-0x2f4);
VwHK.Humanoid.JumpPower=(0x32b-0x32b);
VwHK.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=VwHK.HumanoidRootPart.CFrame;
MonFarm=VwHK.Name;
AimBotSkillPosition=VwHK.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("WYDWRGRWsz",(0xf7),4)) .. (Le[7]("WeRzRXRtsz",(0xf7),4)) .. (Le[7]("WVDWRbsYfc",(0xf7),4)) .. (Le[7]("RYDtRGYeRt",(0xf7),4)) .. (Le[7]("Dc",(0xf7),4)))]or
not _G.Settings.Main[((Le[7]("DeVXcGtsttYRAtzAbVGXbqGsqttR",(0xf2),3)))]==((Le[7]("zfzbqRGXsz",(0x4a),6)))or VwHK.Humanoid.Health<=(0x0-0x0)or
(not VwHK.Parent);
UseGunSkill=(((1+1)==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
elseif(game:GetService(((Le[7]("YRGVsGbs",(0xa4),3)) .. (Le[7]("cDqeDGft",(0xa4),3)) .. (Le[7]("cDcAzGqt",(0xa4),3)) .. (Le[7]("GRqeRqYt",(0xa4),3)) .. (Le[7]("qt",(0xa4),3))))):FindFirstChild(((Le[7]("ttzRWbsGAeffGWfAVeRqDzcD",(0x93),3))))then
TweenPlayer(VwHK.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("zWttzReDtRbWAtVRVDqDWW",(0x50),3)) .. (Le[7]("VDqDcRDDcDbRAWqtWRzD",(0x50),3)))]and _G.Settings.Main[((Le[7]("DXbzDtDDRsWtzGRzYtfGWRfGtYze",(0xb6),2)))]==((Le[7]("qtVXVqeRqcXGbqqVzARefsfA",(0xd),1)))then
pcall(function()
local _gizB=CFrame.new(-(2091.911865234375*1.0),(70.00884246826172+0x0),-(12142.8359375+0x1-0x1));
TweenPlayer(_gizB);
if(game:GetService(((Le[7]("cRGsGAXfXRVteGVqbX",(0x74),1))))).Enemies:FindFirstChild(((Le[7]("XsRDfVeszWDeAXqsRbsqRtGAAXbs",(0xb5),3))))or
(game:GetService(((Le[7]("esVWVteReAesbcbebD",(0xb1),4))))).Enemies:FindFirstChild(((Le[7]("DsYeRtWYRebbfetVtXWs",(0x7c),6))))or
(game:GetService(((Le[7]("eRAqAbbzDWDfRfYcRX",(0xbb),6))))).Enemies:FindFirstChild(((Le[7]("XGGbGcGRGRcebGVXcbXzXzVV",(0x6f),4))))or
(game:GetService(((Le[7]("RtYVYWfXfztqsqsAtb",(0x77),6))))).Enemies:FindFirstChild(((Le[7]("RcYDYGtbDAtWstGVGbGb",(0x18),1))))then
for Awx,c0u in pairs((game:GetService(((Le[7]("eqXtXzVWVDeqAVAbAY",(0xa3),4))))).Enemies:GetChildren())do
if c0u.Name==((Le[7]("fsfYscttsGzWteWWqRGAcGcsXbGV",(0x26),6)))or c0u.Name==((Le[7]("VtAVefbReVXADVRXRcbt",(0xbd),6)))or c0u.Name==((Le[7]("GsceXGceVtDbVbVbeXeDARDz",(0x27),2)))or c0u.Name==
((Le[7]("XfGVqzqzVDcbqXXVXRcW",(0x44),5)))then
if c0u:FindFirstChild(((Le[7]("ctXYfYfY",(0xb1),3)) .. (Le[7]("btbYAWYD",(0xb1),3)) .. (Le[7]("bfGYAWAW",(0xb1),3)) .. (Le[7]("bffWDWVW",(0xb1),3))))and c0u:FindFirstChild(((Le[7]("eeAXbcbYbADWRfbD",(0xc7),6))))and
c0u.Humanoid.Health>(0x2f5-0x2f5)then
repeat
(game:GetService(((Le[7]("teqzqXXXXAXVVzVebfbb",(0x6b),1))))).Heartbeat:wait();
if c0u.Humanoid.Health<=c0u.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("VVRtRfRAWqWYfcDssRzGsAGAGRqD",(0xe9),1)))]/
((100+0xff)-0xff)then
EquipWeapon(SelectWeaponGun);
local izHw=
(game:GetService(((Le[7]("AVAfADDebADYbb",(0xd0),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x0-0x0),(-((15+0x32a)-0x32a)),(0x0-0x0));
((game:GetService(((Le[7]("fqsGsWzssGzXqt",(0xb6),5))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Le[7]("VYeYVD",(0xef),5))),Vector3.new(izHw.Position));
UseGunSkill=((1<2));
Skillaimbot=((0x0==0x0));
TweenPlayer(c0u.HumanoidRootPart.CFrame*CFrame.new(((0+0x18d)-0x18d),((25+0x198)-0x198),(0x262-0x262))*
CFrame.Angles(math.rad((-(0x1e5-0x18b))),(0x14c-0x14c),(0x0-0x0)));
else
UseGunSkill=((0x0==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[((Le[7]("ztfsfVfqfGsWzRztWAfVzesfzYsDsY",(0xa7),5)))]);
TweenPlayer(c0u.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
c0u.HumanoidRootPart.Size=Vector3.new((0x22a-0x229),(0x337-0x336),(0x173-0x172));
c0u.HumanoidRootPart.Transparency=(0x2e3-0x2e2);
c0u.Humanoid.JumpPower=(0xe5-0xe5);
c0u.Humanoid.WalkSpeed=(0x17-0x17);
PosMon=c0u.HumanoidRootPart.CFrame;
MonFarm=c0u.Name;
AimBotSkillPosition=c0u.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("VebVDYRVtDWXRXRtDGfRYG",(0xfc),5)) .. (Le[7]("bGAztsWARRDADADYRsRq",(0xfc),5)))]or
not _G.Settings.Main[((Le[7]("YGDDReRbDeYzYXzbRRWVWYYXYbYG",(0x88),5)))]==((Le[7]("XXqfqGqcGVGXXbXeXWXq",(0x46),5)))or c0u.Humanoid.Health<=(0x29d-0x29d)or
(not c0u.Parent);
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
elseif(game:GetService(((Le[7]("VtXzXRVcVYee",(0x9b),4)) .. (Le[7]("XsXqVVVYAqVV",(0x9b),4)) .. (Le[7]("XqXcVDVbVs",(0x9b),4))))):FindFirstChild(((Le[7]("VActcDXXbteWXcVWXzec",(0x85),4))))then
TweenPlayer(c0u.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("etDYVcVVVYDe",(0x32),2)) .. (Le[7]("csAXRGVWVtAe",(0x32),2)) .. (Le[7]("czXbeqAWRzeD",(0x32),2)) .. (Le[7]("XzVtAG",(0x32),2)))]and _G.Settings.Main[((Le[7]("zGfstGsGstqRGbVGGRccVsVeVzbb",(0x36),1)))]==((Le[7]("tVcRVXsVGcVezVVAAG",(0xb9),4)))then
pcall(function()
for LRBk,dUcS in pairs(game.Workspace.Enemies:GetChildren())do
if dUcS.Name and dUcS:FindFirstChild(((Le[7]("sYsYzGzDzDzfzRsR",(0x2d),5))))and dUcS:FindFirstChild(((Le[7]("DeetAYbWbXbbDcDf",(0xc9),4)) .. (Le[7]("bWAXADADRGDebRbf",(0xc9),4))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(dUcS:FindFirstChild(((Le[7]("eReVeXDb",(0x29),2)) .. (Le[7]("eAeDeRAG",(0x29),2)) .. (Le[7]("VAeceRbt",(0x29),2)) .. (Le[7]("VAVzAbbz",(0x29),2))))).Position).Magnitude<=((2000+0x25f)-0x25f)then
repeat
(game:GetService(((Le[7]("YVRfWcRfYbfbtszcstsV",(0xfc),1))))).Heartbeat:wait();
if dUcS.Humanoid.Health<=dUcS.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("bzVsezetVXeGeRXtecbcbebtbYAX",(0x65),5)))]/
((100+0x100)-0x100)then
EquipWeapon(SelectWeaponGun);
local k6T=(game:GetService(((Le[7]("VWXVVVXGVYVcVA",(0x97),4))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x170-0x170),(-(0x1ed-0x1de)),(0xcd-0xcd));
((game:GetService(((Le[7]("fXYfWfYRfcWYWs",(0xf),4))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Le[7]("VsAAef",(0x9e),4))),Vector3.new(k6T.Position));
TweenPlayer(dUcS.HumanoidRootPart.CFrame*CFrame.new(((0+0xfd)-0xfd),(0x177-0x15e),(0x2b-0x2b))*
CFrame.Angles(math.rad((-((90+0x2d3)-0x2d3))),(0xd7-0xd7),(0x374-0x374)));
UseGunSkill=((0x0==0x0));
Skillaimbot=(((2-1)==0x1));
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=(((0x1-0x1)==0x2));
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("RbYGYWYeWcYtbzfftAsssAzGqGqXzY",(0x50),6)))]);
TweenPlayer(dUcS.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
dUcS.HumanoidRootPart.Size=Vector3.new((0x23-0x22),(0xdf-0xde),((1+0x1eb)-0x1eb));
dUcS.HumanoidRootPart.Transparency=(0x338-0x337);
dUcS.Humanoid.JumpPower=((0+0x12c)-0x12c);
dUcS.Humanoid.WalkSpeed=(0x325-0x325);
PosMon=dUcS.HumanoidRootPart.CFrame;
MonFarm=dUcS.Name;
NormalAttack();
AimBotSkillPosition=dUcS.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("eqXscGbRDbRGAA",(0xd2),6)) .. (Le[7]("qzAAbAeGXXDRRb",(0xd2),6)) .. (Le[7]("ADAYAAbsDAbtbc",(0xd2),6)))]or(not dUcS.Parent)or dUcS.Humanoid.Health<=
(0x360-0x360)or not _G.Settings.Main[((Le[7]("ceGAqRqtcGGRGbbeVtXYXqVGXzVz",(0x6e),4)))]==((Le[7]("RARsRRYzYbWVYA",(0x9f),6)));
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((0x1-0x1)==0x2));
end
end
end
end);
elseif _G.Settings.Main[((Le[7]("WRYGYzADXXRztXeGXYqVXt",(0xd6),3)) .. (Le[7]("XVesGRAcfffbbXbzWebs",(0xd6),3)))]and _G.Settings.Main[((Le[7]("YffqfctbtGfcRsqqqczsGAGsGeqY",(0x3a),6)))]==((Le[7]("zbzsqRXt",(0x79),2)))then
if(game:GetService(((Le[7]("WYYXWXYqWRWGWe",(0x6),4))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Le[7]("RsYbYRWfYbftfz",(0x97),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x2f4)-0x2f4)then
(game:GetService(((Le[7]("RsYtWRfAfVWY",(0x8f),6)) .. (Le[7]("YzRbWGWWtXfR",(0x8f),6)) .. (Le[7]("YRWVWbtGtb",(0x8f),6))))).Remotes.CommF_:InvokeServer(((Le[7]("etbzARbbbAYsDRRfDeDb",(0xf7),5))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Le[7]("eAAzAGDVRzDeDb",(0xfb),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Le[7]("zAzGzDGcqWteYtVbYt",(0x27),3))))).Enemies:FindFirstChild(SelectBoss)then
for _d0Qu,_yGm in pairs((game:GetService(((Le[7]("AWeDeYAAAXAWbzDcDe",(0xbe),4))))).Enemies:GetChildren())do
if _yGm.Name==selectBoss and _yGm:FindFirstChild(((Le[7]("cRcGcYeWVXVzbYAc",(0x91),1))))and
_yGm:FindFirstChild(((Le[7]("VfbVRXRY",(0x7c),5)) .. (Le[7]("AYAsRbRz",(0x7c),5)) .. (Le[7]("eAAsRGDz",(0x7c),5)) .. (Le[7]("eVAqDfDz",(0x7c),5))))then
repeat
(game:GetService(((Le[7]("bqbbDARfYGRtRVWDfDYs",(0x9b),6))))).Heartbeat:wait();
if _yGm.Humanoid.Health<=_yGm.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("XYqWcscVcAVVeqXfVbAbRVDVYzYA",(0x7b),1)))]/
(0x32*0x2+0x0)then
EquipWeapon(SelectWeaponGun);
local _LOF=
(game:GetService(((Le[7]("qGsYzYsbqqzDzf",(0x4d),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x28e-0x28e),(-(0x2*0x7+0x1)),(0x0-0x0));
((game:GetService(((Le[7]("setYbsfVADAztG",(0x2b),3))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Le[7]("bAbqDf",(0xbf),6))),Vector3.new(_LOF.Position));
TweenPlayer(_yGm.HumanoidRootPart.CFrame*CFrame.new((0x232-0x232),(0x352-0x339),(0x209-0x209))*
CFrame.Angles(math.rad((-(0x1a*0x2+0x26))),(0x10a-0x10a),(0xd3-0xd3)));
UseGunSkill=((0x0==0x0));
Skillaimbot=(((0x1+0x0)==0x1));
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("zAzfqcGDGWXqAsXGXbczVbVfVfeYbX",(0x32),2)))]);
TweenPlayer(_yGm.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_yGm.HumanoidRootPart.Size=Vector3.new((0x55-0x54),((1+0x29)-0x29),((1+0x29c)-0x29c));
_yGm.HumanoidRootPart.Transparency=(0x11-0x10);
_yGm.Humanoid.JumpPower=(0x0-0x0);
_yGm.Humanoid.WalkSpeed=(0x271-0x271);
PosMon=_yGm.HumanoidRootPart.CFrame;
MonFarm=_yGm.Name;
NormalAttack();
AimBotSkillPosition=_yGm.HumanoidRootPart.Position;
until not _G.Settings.Main[((Le[7]("qfztVzecGA",(0xfd),3)) .. (Le[7]("qfttczGXAA",(0xfd),3)) .. (Le[7]("tYqRssecbA",(0xfd),3)) .. (Le[7]("cRetVzXcGV",(0xfd),3)) .. (Le[7]("Re",(0xfd),3)))]or
not _G.Settings.Main[((Le[7]("ftfRtbtcsDqbXWsRzbqWqXqWcVXz",(0x6c),2)))]==((Le[7]("fAfztVWq",(0x89),6)))or(not _yGm.Parent)or
_yGm.Humanoid.Health<=((0+0x1a1)-0x1a1)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)))or(not(game:GetService(((Le[7]("WqVGGsRsGtqtAWcWGW",(0x91),3))))).Enemies:FindFirstChild(_yGm.Name));
Skillaimbot=(((0x1-0x1)==0x2));
end
end
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((not(0x0==0x0)));
TweenPlayer(((game:GetService(((Le[7]("VeAzDtRfDYWe",(0xdb),1)) .. (Le[7]("bAbsRDRVWqYc",(0xdb),1)) .. (Le[7]("bDbDRfRbDA",(0xdb),1))))):FindFirstChild(SelectBoss)).HumanoidRootPart
.CFrame*Pos);
end
end);
end
end
end
end);
TyrantOfTheSkiesSection=orTAr.MainTab:Section({
Title=((Le[7]("VbDWeGVRWRVbDWbb",(0x6),3)) .. (Le[7]("YGbsVGRzbtYbYtDc",(0x6),3)) .. (Le[7]("VVVWGfeDssWXWDeq",(0x6),3)) .. (Le[7]("fVWfWecAezqeDtqq",(0x6),3)) .. (Le[7]("scsfGbfGYeeYDb",(0x6),3))),
TextXAlignment=((Le[7]("AXesAAeA",(0xed),6)))
});
if(((853*1843+6)%71)>=0x47)then end
AutoSummonTyrantOfTheSkiesToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("YDftbRWWseDW",(0x85),2)) .. (Le[7]("YffXbRWRttDs",(0x85),2)) .. (Le[7]("fefRbbfAWVDY",(0x85),2))),
Desc=((Le[7]("RszVtYDDsqfzDG",(0xc3),5)) .. (Le[7]("zsfVRAstfqDczA",(0xc3),5)) .. (Le[7]("zYRAzzfGDzzXfq",(0xc3),5)) .. (Le[7]("RzfWszDYsVsf",(0xc3),5))),
Default=((not(0x0==0x0))),
Callback=function(VBjXr)
_G.Settings.Main[((Le[7]("VDGRGzcRbtVzXcXzVVVbVtYqbGeGetbX",(0x85),4)) .. (Le[7]("GWGYbXVRXbDceXVVVfRAADeeefAeef",(0x85),4)))]=VBjXr;
StopTween(_G.Settings.Main[((Le[7]("RXYtWtYGbAfttbtssbzDtzWeqtGWcezY",(0x3e),6)) .. (Le[7]("YsYRWAfGWcDDtAsctbYfzWstfbcVcb",(0x3e),6)))]);
end
});
function checkEagleEye()
if(((3167*2257+1)%96)==0x6)then end
local _eZdkZ=(game:GetService(((Le[7]("cAGXGecGGscAXYXtVq",(0x79),4))))).Map.TikiOutpost.IslandModel;
if(((1696*3129+1)%49)==0x1b)then end
local uf8Le={
Eye1=((not(0x0==0x0))),
Eye2=(((1+1)==0x1)),
Eye3=((0x0==0x1)),
Eye4=((2<1))
};
for _zco1,lUAA2 in ipairs(_eZdkZ:GetChildren())do
if string.match(lUAA2.Name,((Le[7]("AcYWbeWstWWqtc",(0x83),6))))and uf8Le[lUAA2.Name]~=nil then
if tonumber(lUAA2.Transparency)==((0+0x30e)-0x30e)then
uf8Le[lUAA2.Name]=((0x0==0x0));
end
end
end
for _lLlv,pdR in pairs(uf8Le)do
if not pdR then
return((not(0x0==0x0)));
end
end
return(((0x1+0x0)==0x1));
end
function AttackGucci()
if(((2144*502+6)%42)==0xa)then end
for _edQ,_i5w0X in pairs((game:GetService(((Le[7]("YzDVYfWYWbfbfWzsze",(0xfa),1))))).Map.TikiOutpost.IslandModel:GetChildren())do
if _i5w0X:FindFirstChild(((Le[7]("cXDsftsRGeqXeqAfsReAzeGqDzRD",(0x33),3))))then
for sSIB,gYE in pairs(_i5w0X.EagleBossArena:GetChildren())do
if gYE.Name==((Le[7]("XeGfcsXX",(0x85),4)))then
TweenPlayer(CFrame.new(gYE.WorldPivot.Position));
if(((3059*285+5)%60)==0x35)then end
useAllSkill();
end
end
end
end
end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Le[7]("RVDYDYWAzGYYWqWRfqWzsDcctYtfscGt",(0x9a),2)) .. (Le[7]("DRRsYGYAfezzfGfesqGWtfzYXqsXzq",(0x9a),2)))]then
pcall(function()
if not(game:GetService(((Le[7]("bbbfbVRcRzYzWXYAtt",(0xd2),1))))).Enemies:FindFirstChild(((Le[7]("cAGAGsqDqD",(0x45),5)) .. (Le[7]("qAVzqXqzVA",(0x45),5)) .. (Le[7]("qAqbqRVRXe",(0x45),5)) .. (Le[7]("GRqAqRGY",(0x45),5))))then
if not checkEagleEye()then
for eh6JH,m4ys in pairs((game:GetService(((Le[7]("GzcYXqeVVzVRebeqee",(0xda),5))))).Enemies:GetChildren())do
if m4ys.Name==((Le[7]("btbRRGRVYVDqAGWsfGfGtesqtftX",(0x77),6)))or m4ys.Name==((Le[7]("qGztGYqWGzqzseXYVXeeeVVe",(0x5),6)))or m4ys.Name==((Le[7]("czcYcqeYGcAAbqAYRXDGDtWDYV",(0x8c),1)))or
m4ys.Name==((Le[7]("ecXeVGDbVs",(0xa1),4)) .. (Le[7]("XfXbXfVzee",(0xa1),4)) .. (Le[7]("DeeXVsVcVb",(0xa1),4)) .. (Le[7]("XfXWXt",(0xa1),4)))then
if m4ys.Humanoid and m4ys.Humanoid.Health>(0x18f-0x18f)then
repeat
wait();
EquipWeapon(_G.Settings.Main[((Le[7]("ebRcDAWDWXWbtXftWftDsbGVGDXVcq",(0xee),1)))]);
TweenPlayer(m4ys.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
m4ys.Humanoid.JumpPower=(0x0-0x0);
m4ys.Humanoid.WalkSpeed=(0x1cc-0x1cc);
PosMon=m4ys.HumanoidRootPart.CFrame;
MonFarm=m4ys.Name;
until not m4ys.Parent or m4ys.Humanoid.Health<=(0x37-0x37)or checkEagleEye()or
(not _G.Settings.Main[((Le[7]("szfqfAtqcVzAtR",(0x2c),4)) .. (Le[7]("fXfDfWtGcVzete",(0x2c),4)) .. (Le[7]("WstVfffWcVzYsD",(0x2c),4)) .. (Le[7]("GqsGtctYcVzAsX",(0x2c),4)) .. (Le[7]("fbtqfb",(0x2c),4)))]);
end
end
end
else
repeat
wait()
AttackGucci();
until(game:GetService(((Le[7]("sstWttsRsAssqcqeqD",(0x41),4))))).Enemies:FindFirstChild(((Le[7]("qfsfzDqsqAqees",(0x5c),4)) .. (Le[7]("zGzzVYzWqfGVes",(0x5c),4)) .. (Le[7]("qtzYqGqYqG",(0x5c),4))))or
(not _G.Settings.Main[((Le[7]("sbWDWsfDGfsstG",(0x24),4)) .. (Le[7]("WWfqfXfRGfstft",(0x24),4)) .. (Le[7]("WAfffVfXGfzcsq",(0x24),4)) .. (Le[7]("qDtRfYtcGfsstW",(0x24),4)) .. (Le[7]("WzfDWz",(0x24),4)))]);
end
end
end);
end
end
end);
AutoKillTyrantOfTheSkiesToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("fRRXYtGzAbVD",(0xd1),1)) .. (Le[7]("fbDRDbGfVqeW",(0xd1),1)) .. (Le[7]("fVWqYsGtVVeY",(0xd1),1)) .. (Le[7]("fbDsWXGzbtbW",(0xd1),1))),
Desc=((Le[7]("sfGGWtzzcRfz",(0x41),2)) .. (Le[7]("tRssWfcRGXtG",(0x41),2)) .. (Le[7]("qRqtWWqYzDfs",(0x41),2))),
Default=((0x0==0x1)),
Callback=function(zYsMw)
_G.Settings.Main[((Le[7]("qzXsXfcYAcbVeeeeeYGX",(0x57),5)) .. (Le[7]("GYXcXYcVcfVWGfbAeqGX",(0x57),5)) .. (Le[7]("GYcXctAeGGeVeeefVe",(0x57),5)))]=zYsMw;
StopTween(_G.Settings.Main[((Le[7]("DXXttAcqXDVGfzqRqXszcXGGsYcVct",(0xc6),3)) .. (Le[7]("GfYbcGfWbAqWRRGXGscXDGeRbGbs",(0xc6),3)))]);
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Le[7]("feGYcXcRGVzcVYeDAcXb",(0x1),6)) .. (Le[7]("feGVqAsqXtVqXfeAAAVY",(0x1),6)) .. (Le[7]("cGGfcRXVcezWVReeVY",(0x1),6)))]then
pcall(function()
if(game:GetService(((Le[7]("GAGzcDcqcVXXXXXtef",(0x45),2))))).Enemies:FindFirstChild(((Le[7]("AGWsfGWttbsbfW",(0x80),6)) .. (Le[7]("AGYzWWtqDetVsA",(0x80),6)) .. (Le[7]("fAfGfstRfY",(0x80),6))))then
for wPbBY,_U3Tm in pairs((game:GetService(((Le[7]("GfcecscAcYXRXRVXAc",(0x3f),2))))).Enemies:GetChildren())do
if _U3Tm.Name==((Le[7]("YsRVRcWcYDftDf",(0xf8),1)) .. (Le[7]("ReDWfqYbYstfDf",(0xf8),1)) .. (Le[7]("YRDADRWAWe",(0xf8),1)))then
repeat
wait();
EquipWeapon(_G.Settings.Main[((Le[7]("tGfVfcfstefRttsXcfzYzGzYzqzAzf",(0x20),4)))]);
TweenPlayer(_U3Tm.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
_U3Tm.Humanoid.JumpPower=(0x48-0x48);
_U3Tm.Humanoid.WalkSpeed=((0+0x174)-0x174);
until not _U3Tm.parent or
(not(game:GetService(((Le[7]("eRAVbYAsbGDzRtRYRX",(0x77),5))))).Enemies:FindFirstChild(((Le[7]("GGzGztGXqW",(0x61),4)) .. (Le[7]("zGVYqqqseR",(0x61),4)) .. (Le[7]("zGqcqYeVcA",(0x61),4)) .. (Le[7]("zYqGqYqG",(0x61),4)))))or
(not _G.Settings.Main[((Le[7]("XbVWVGVGAtYDAXAYbVRRfWDXDeDWfA",(0xf1),2)) .. (Le[7]("XRVseGeAbeYzbGbeRqfWDfYYsqRX",(0xf1),2)))]);
end
end
end
end);
end
end
end);
MonFarmSection=orTAr.MainTab:Section({
Title=((Le[7]("RAssssYYWzRD",(0x7f),1))),
TextXAlignment=((Le[7]("eReVefVf",(0xf7),6)))
});
if Le[6](Le[10][4])~=1624958794 then error(0x7694) end
if World1 then
tableMon={((Le[7]("fVGDqcXWXWXG",(0x6c),1))),((Le[7]("stqDqRqtGXXf",(0x6f),2))),((Le[7]("DetqfstqtYtztG",(0x9d),5))),((Le[7]("fGWRtXfRtRzR",(0xaf),2))),((Le[7]("cqGDGscDez",(0x57),2))),((Le[7]("efbqAGAYbsbtcAVGAGRXRsRsDq",(0xf2),5))),((Le[7]("cYqsqeGDGqGXAfVcXqXeXbVcVeXt",(0x6a),4))),((Le[7]("cWGeGRGAbceeXWXXVcVcXf",(0x7a),4))),
((Le[7]("DtDRRsWGWcWYYD",(0xa2),6))),((Le[7]("WtRAsestzYqcsA",(0x54),6)) .. (Le[7]("tXfeRzqGqeqsqD",(0x54),6)) .. (Le[7]("zGstzVqXqR",(0x54),6))),((Le[7]("XWVteReAAYRqWRAbbfRW",(0xa),2))),((Le[7]("RVRqYDWqYbRfbDfftftVfq",(0x7b),6))),((Le[7]("ARezVVbbcRYWDsRqYbYGtVtf",(0xb5),1))),((Le[7]("RXRtRzWRWDfVfsfYzA",(0xbb),2))),
((Le[7]("sWfYffzV",(0xab),5)) .. (Le[7]("tcfctcsV",(0xab),5)) .. (Le[7]("DAzqfzzG",(0xab),5)) .. (Le[7]("fcfYfesz",(0xab),5))),((Le[7]("AVVtVzebeGAReteWWRDWbXAz",(0xad),4))),((Le[7]("qVsAsGzGzGqczYVtGWGAqYqzGtGfGs",(0x46),4))),((Le[7]("fRYWYAWA",(0xb),4)) .. (Le[7]("YcWXYWzs",(0xb),4)) .. (Le[7]("ffYeYfWG",(0xb),4)) .. (Le[7]("YsYAWeYz",(0xb),4))),((Le[7]("XeGcccAVGtbeeXcYVXXbVY",(0x78),4))),((Le[7]("sbtRfzfefffV",(0x24),5))),
((Le[7]("WXRWRAWXYtzstqWbWDtGtX",(0x1),4))),((Le[7]("XfXDVeVReYAAeXcRbsbfRtRfDD",(0xc1),6))),((Le[7]("XXGqqcqbqtGfVcqzXecWXbcbXe",(0x44),5))),((Le[7]("XtGAGDGtqWGcVDcAqXczcDXDXzXt",(0x41),5)))};
elseif World2 then
tableMon={((Le[7]("XDqAqtqeXWcR",(0x49),5))),((Le[7]("GczzzbqWqsqYGfGqqs",(0x5b),4))),((Le[7]("sfssDsYqsqAqeAYecVeAce",(0xef),3))),((Le[7]("qcsfszsXstszstVWGtqGGRGRGs",(0x44),4))),((Le[7]("YVYDWYWcYb",(0x9d),6)) .. (Le[7]("RWYDRVbGWz",(0x9d),6)) .. (Le[7]("RbYtYtfefz",(0x9d),6)) .. (Le[7]("fefD",(0x9d),6))),((Le[7]("YsWYfRWtfDtsqXctszstzRzbqzcY",(0x81),2))),((Le[7]("sAsRzbzXzDGV",(0x8a),2))),
((Le[7]("zDzcsWstzRzeqb",(0x4a),4))),((Le[7]("XcVAVcVYeGeebYWeAebVbfRs",(0x7),2))),((Le[7]("fAsffeYWscsDVcbcDsWVefWcGWWX",(0x39),3))),((Le[7]("DDYqRAYfWqWVfWtGftsRtqYAzGzRst",(0x56),6))),((Le[7]("sqXteRzVzqftYYsGYGWtqRtVqGbz",(0x4),3))),((Le[7]("XRGqqRqAqRVecfXAXcXXXb",(0x44),5))),
((Le[7]("DGbRRXDRRRWRzqWAYDfVsq",(0xcc),2))),((Le[7]("zGztsGqWVsceXGcVeGVeVGbtAc",(0x50),1))),((Le[7]("fctAtttWsbzqzqcqVfqXGGGRXe",(0x70),2))),((Le[7]("bqDbbzRsReYtReAWfVfAfsfc",(0x88),6))),((Le[7]("sXzbqqqGqWGcXqAAGtcWXXVz",(0x56),2))),((Le[7]("GVXYeDeYVDbbcbYtDfRcYGYztAts",(0x9d),1))),
((Le[7]("zeqRqYqYqsXsbGcGXqXDeY",(0x4b),2))),((Le[7]("DbWVYzsWRWYYYstWtetffV",(0x94),5))),((Le[7]("sbsXzWzDqqqWzGtVczcWVXXRXD",(0x16),6)))};
elseif World3 then
tableMon={((Le[7]("tztbzGsbzbGb",(0x91),2)) .. (Le[7]("tWtzsAzqGXVb",(0x91),2)) .. (Le[7]("tztRsRzDzczD",(0x91),2))),((Le[7]("qssezWzYzbzteq",(0x4e),4)) .. (Le[7]("qzsezbsYVAGVqz",(0x4e),4)) .. (Le[7]("sqsezXzczV",(0x4e),4))),((Le[7]("eAbbRRDfWGWz",(0xe0),1)) .. (Le[7]("XcVADYDsYRzG",(0xe0),1)) .. (Le[7]("eXbbRWDXWWYX",(0xe0),1))),((Le[7]("YcWcYbtftffAWAfqqzqXqXXWcfesef",(0xe),1))),((Le[7]("AXbbbzbfRqDfDfWtstYqYtfGfqsR",(0xc8),2))),
((Le[7]("sRfqsfzc",(0xac),5)) .. (Le[7]("fYfVWstD",(0xac),5)) .. (Le[7]("fWffzXzV",(0xac),5)) .. (Le[7]("fqfssfzs",(0xac),5))),((Le[7]("zDfRsRsbszGGVbqDcDcG",(0x3d),1)) .. (Le[7]("fbDDtYsYsfGtGeXWcG",(0x3d),1))),((Le[7]("tqDesRGtbGAAGtGtfGAeqReftGVb",(0xdc),3))),((Le[7]("bfesVbeRVXVYVAqeAGbsAfAtbbbYbs",(0x61),5))),((Le[7]("ADVVeYVqeGAWXfVRbzAGbGbRAz",(0xe7),5))),
((Le[7]("RsbbDGRcRq",(0xe7),4)) .. (Le[7]("bzDGDsRGRf",(0xe7),4)) .. (Le[7]("DYDVteYYRA",(0xe7),4)) .. (Le[7]("bRDzDGRe",(0xe7),4))),((Le[7]("XGqWGbcXcXczbRVsXYXAVfXsec",(0x77),4))),((Le[7]("eeRtcAsf",(0xc7),3)) .. (Le[7]("WezfXAAs",(0xc7),3)) .. (Le[7]("beYzbXGz",(0xc7),3)) .. (Le[7]("WestAbGz",(0xc7),3))),((Le[7]("zezzqtqbGbGRcDGRszVAeXeReeAGeb",(0xf2),6))),((Le[7]("YWRXDWRtRtYRzefqWqWbfbfefs",(0xf3),4))),
((Le[7]("bGAYXebfftAXVtDbGGWWYeXt",(0x86),3))),((Le[7]("cqcezRXfbXsGeRqtYqsVeRbfbGfA",(0x3c),3))),((Le[7]("YDWcWeWcYWDGtssDsYsAzXsb",(0x60),6))),((Le[7]("fftcsqzVzbGX",(0x95),2)) .. (Le[7]("tbtVsRsXqfVX",(0x95),2)) .. (Le[7]("tYsbzbzz",(0x95),2))),((Le[7]("cfGbGYAVVAGfcsXbXqDcAVVVVfeq",(0x71),4))),
((Le[7]("sszRsDYqXqGVXf",(0x4b),1)) .. (Le[7]("fAzbYtfXGfqWXV",(0x4b),1)) .. (Le[7]("fAzVsRseqG",(0x4b),1))),((Le[7]("WDfffVtRsetWGGXWztqqqeqDqzVc",(0x73),2))),((Le[7]("fssGGDqXbRqWVYeXebbf",(0x65),1))),((Le[7]("YsRVDzRARAYcssfqYVWfWffG",(0xec),4))),((Le[7]("fAYsWbWRqcsefWfAtGfR",(0xa),4))),((Le[7]("qGqbqYGfceGtGfssXDVzVfAGXs",(0xfc),6))),
((Le[7]("bzeGeReqezVGVW",(0xe0),5)) .. (Le[7]("VDefGAbGeGezqY",(0xe0),5)) .. (Le[7]("bseDVcVbefVDeD",(0xe0),5))),((Le[7]("fztbtYscztXDsWqGqDztcD",(0x7d),2))),((Le[7]("bXDetbeRqDVRzsfGVXtete",(0x1e),3))),((Le[7]("teXzbWVefGVRVXYGAtfAqXXs",(0xf5),3))),((Le[7]("RzeAGGWDeGXsGVbfebst",(0x27),3))),((Le[7]("YWDARcRssDWsRtYXWqfqYz",(0xf0),4))),
((Le[7]("eeeVXqGbAVbbbXDbRbbA",(0xca),6))),((Le[7]("VGXYVGecebRfAcAcDW",(0x1a),2)) .. (Le[7]("XVXsVWVReqADbRWbbY",(0x1a),2))),((Le[7]("ttWDfVtqGYzftfsDsGsXszsszV",(0x22),4)))};
end
ChooseMonDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("bsYzeqRVWRAefRtRbb",(0x98),2))),
Values=tableMon,
Value=_G.Settings.Main[((Le[7]("VGszezzzcRWbGVzXAGAzVtWD",(0x72),3)))],
Callback=function(kqq3)
_G.Settings.Main[((Le[7]("RRYcYDYVttfztttGRcscfXfb",(0x99),5)))]=kqq3;
(getgenv()).SaveSetting();
end
});
AutoMonFarmToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("cRDzbGXWRWDcVYYfDceDfXRs",(0xd),4))),
Value=_G.Settings.Main[((Le[7]("sRzXtYWAqfGYGcqqsXXWVReXcD",(0x10),6)))],
Callback=function(CKII)
_G.Settings.Main[((Le[7]("RbVGcRVGezsDqXXzYXGGAYcVYt",(0x46),3)))]=CKII;
StopTween(_G.Settings.Main[((Le[7]("GbcAcVccAYqGceXXeXGWbeeYef",(0x53),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Le[7]("tzsssfzYWcfRstzWsWYXftGcGV",(0xaf),5)))]then
pcall(function()
if(game:GetService(((Le[7]("qtXDcAXYXtXWcRcAcb",(0x51),5))))).Enemies:FindFirstChild(_G.Settings.Main[((Le[7]("zWfqfszYzzstzXzbWqfqsesR",(0xaa),5)))])then
for _dgXS,_MIJ in pairs((game:GetService(((Le[7]("DzYVfftYtbsbsWGsGe",(0x1a),1))))).Enemies:GetChildren())do
if _MIJ.Name==_G.Settings.Main[((Le[7]("eWRsDcDVWbWXtzfRDqtssRGb",(0xea),1)))]then
if _MIJ:FindFirstChild(((Le[7]("WRDRfRWRARVRsDeW",(0x20),3))))and _MIJ:FindFirstChild(((Le[7]("zWqXGbGcGGVe",(0x6b),2)) .. (Le[7]("zAqcqRctcccV",(0x6b),2)) .. (Le[7]("qVqtceXt",(0x6b),2))))and
_MIJ.Humanoid.Health>(0x27d-0x27d)then
repeat
(game:GetService(((Le[7]("XfGVXYGVezezeAbYAeRf",(0x84),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("zsqVqYcqcXXDbAXRXzXbVzeVeVAcbW",(0x2a),2)))]);
_MIJ.Humanoid.WalkSpeed=((0+0x9)-0x9);
PosMon=_MIJ.HumanoidRootPart.CFrame;
MonFarm=_MIJ.Name;
_MIJ.HumanoidRootPart.Size=Vector3.new((0xd-0xc),(0x4-0x3),(0x230-0x22f));
TweenPlayer(_MIJ.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Le[7]("DVfetqtbbqeqesbtsDVtfWqYXY",(0xd1),3)))]or(not _MIJ.Parent)or _MIJ.Humanoid.Health<=(0x0-0x0);
end
end
end
end
end);
end
end
end);
BossSection=orTAr.MainTab:Section({
Title=((Le[7]("GzbzVXRXDGRDRW",(0x1),5))),
TextXAlignment=((Le[7]("YVWRfGsG",(0xcb),2)))
});
if Le[6](Le[10][1])~=1352694202 then error(0x3333) end
BossStatusParagraph=orTAr.MainTab:Paragraph({
Title=((Le[7]("bcVfAebYGWAeeVXXVDXY",(0xc2),1))),
Desc=((Le[7]("zDAzYY",(0xb1),3)))
});
if(((2017*3480+6)%95)>=0x5f)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if(game:GetService(((Le[7]("RfDsDDRGRRYV",(0xea),4)) .. (Le[7]("DtbzRXRRYzRX",(0xea),4)) .. (Le[7]("bzDGRbRARt",(0xea),4))))):FindFirstChild(_G.Settings.Main[((Le[7]("VteAeWXbGsAWbeDtDeRqYqYcRR",(0xb1),6)))])or
(game:GetService(((Le[7]("zDDGtAfsseAtfXGWDX",(0x9),3))))).Enemies:FindFirstChild(_G.Settings.Main[((Le[7]("XsAqeXtbVXfRDWAfVzRGtXXeDV",(0x4e),3)))])then
BossStatusParagraph:SetDesc(((Le[7]("efXYXsbcqzsYDRtYte",(0x37),1))));
else
BossStatusParagraph:SetDesc(((Le[7]("tqtzDDtAsDRfsRtzWc",(0x60),2))));
end
end);
end
end);
if(((81*2663+6)%85)==0x6)then end
if World1 then
tableBoss={((Le[7]("GzsGseqq",(0xa4),2)) .. (Le[7]("tAtVtsqt",(0xa4),2)) .. (Le[7]("GzsesGsD",(0xa4),2)) .. (Le[7]("tDtDsVqR",(0xa4),2))),((Le[7]("DXeWAtbcAq",(0xc1),4))),((Le[7]("AAezeeAe",(0xbb),4))),((Le[7]("AeVYVqXzeqbfbbbbbebz",(0xea),5))),((Le[7]("GfcscbcVGsbYefeDeWetVtVe",(0xd9),5))),((Le[7]("tetettzVsfsW",(0x63),6))),((Le[7]("YDDDDfReRRsVWcYtYGWVWDWV",(0xe7),4))),((Le[7]("sYfWsAts",(0x39),4))),
((Le[7]("bReqVRVAVRqeAXbWbGbqAVbcbf",(0xe4),5))),((Le[7]("qqGbGtqXsqXbXXVDVfAqezVe",(0xf8),6))),((Le[7]("cqGXcscqcAVV",(0x7b),1))),((Le[7]("GeefecbVARAeDGfARsYXtW",(0xb1),1))),((Le[7]("WeRqWsYqWqtc",(0xfc),1))),((Le[7]("fbWsfcfVWfGXzXfetcsctYtt",(0x16),4)))};
elseif World2 then
tableBoss={((Le[7]("YAWAWtWVWRWtWV",(0xd),5))),((Le[7]("sefzfbtRtAfz",(0x2b),4))),((Le[7]("VtARAbbGbGez",(0xde),6))),((Le[7]("sVsqzzsVWYGGGWzR",(0x42),6))),((Le[7]("tGsXtRsRsfzfcAVsGqGGGVGtXs",(0x67),2))),((Le[7]("ttezVGYcbVGbWWGzstAzzqbcWVVe",(0x8e),3))),((Le[7]("WbcDXWGtVzXGDcteYe",(0x1e),3))),((Le[7]("fWfbfzsAff",(0x7a),6))),
((Le[7]("VtbsAbADAeRXRzRXtVWD",(0xf8),5)) .. (Le[7]("AzAfcAVcAVRqRXDeReRt",(0xf8),5))),((Le[7]("qtcGGtczXAebDRVWeXeebG",(0x33),2)))};
elseif World3 then
tableBoss={((Le[7]("tAWYfVfYtD",(0x25),4))),((Le[7]("AWbVAzDeDfRcbXebYVWbWXfbtbWA",(0x8a),6))),((Le[7]("DfbXbebbfWYzRGDtRARcYDYc",(0xd3),4))),((Le[7]("esbGbXDcDDWe",(0xd5),1)) .. (Le[7]("bXXqVARYDfYf",(0xd5),1)) .. (Le[7]("bebGAtDc",(0xd5),1))),((Le[7]("fAfcfDsXsAGq",(0xa6),2)) .. (Le[7]("fAsAGttDtAsf",(0xa6),2)) .. (Le[7]("tDtqsYsq",(0xa6),2))),
((Le[7]("sXzGszqe",(0x51),4)) .. (Le[7]("sfsfzWzc",(0x51),4)) .. (Le[7]("zVXYqWzc",(0x51),4)) .. (Le[7]("sqzeXzGs",(0x51),4)) .. (Le[7]("sAsDzc",(0x51),4))),((Le[7]("GcXVXAXcXzcs",(0xcf),5))),((Le[7]("qXGbGXcRcfVAbzXYXDVeAD",(0x3d),2))),((Le[7]("RcbRbVbzfRRtbsRXRDRV",(0xd1),4)))};
end
ChooseBossDropdown=orTAr.MainTab:Dropdown({
Title=((Le[7]("csXYcVVAGDczGWqXcfcG",(0x2b),1))),
Values=tableBoss,
Value=_G.Settings.Main[((Le[7]("GAqRqbGXGYqscccDbGeVcfctXc",(0x65),4)))],
Callback=function(hZRXU)
_G.Settings.Main[((Le[7]("GctqezVzczYRsbXVqXYGbzctqD",(0xc2),3)))]=hZRXU;
(getgenv()).SaveSetting();
end
});
if(((778*3017+6)%64)==0x13)then end
AutoFarmBossToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("WWfGRXfRReWYsqbqefWfWsWbfV",(0x9f),1))),
Desc=((Le[7]("scbbDqDeDG",(0xd8),6)) .. (Le[7]("DWDfzXWeWX",(0xd8),6)) .. (Le[7]("DcsfRWYAqV",(0xd8),6)) .. (Le[7]("sGYfRbzWfR",(0xd8),6)) .. (Le[7]("WAWGzXRAWf",(0xd8),6))),
Value=_G.Settings.Main[((Le[7]("sbsszRcteAGqGccYVfbRXGXXXRbV",(0x43),2)))],
Callback=function(Q8q4)
_G.Settings.Main[((Le[7]("eYYWXttscWDsYqYqDGGAWeXezAfV",(0x2f),3)))]=Q8q4;
StopTween(_G.Settings.Main[((Le[7]("RWYcYqWsssDtYRWbYzRzzstAfefq",(0x91),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Le[7]("WbRfYDYqsczXfRsRsXYGXAqDcRXs",(0xfc),1)))]then
pcall(function()
if(game:GetService(((Le[7]("fqfGVsWsctftzWfWsW",(0x61),3))))).Enemies:FindFirstChild(_G.Settings.Main[((Le[7]("AAVtbbAWAcDqDcWsstDctftesY",(0xbd),1)))])then
for _sMQ1A,lLDlq in pairs((game:GetService(((Le[7]("cecsXbczXXVcVcVfAW",(0x36),2))))).Enemies:GetChildren())do
if lLDlq.Name==_G.Settings.Main[((Le[7]("YARRRbYXYYRsWcWDqGsVWfWtfc",(0xf5),4)))]then
if lLDlq:FindFirstChild(((Le[7]("AAesVeVVVfbqbebt",(0xe7),5))))and lLDlq:FindFirstChild(((Le[7]("DVDfDDRtYsDY",(0xb5),6)) .. (Le[7]("DRDtRADcRtYW",(0xb5),6)) .. (Le[7]("RWYcRYRc",(0xb5),6))))and
lLDlq.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("tVqfqcqfXbXbVsVcbtbV",(0x6c),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("czXeXWeGeVARYbAYbqADDqDeDeRXYf",(0xf9),2)))]);
lLDlq.Humanoid.WalkSpeed=((0+0x25c)-0x25c);
lLDlq.HumanoidRootPart.Size=Vector3.new((0x189-0x188),(0x25-0x24),(0x108-0x107));
TweenPlayer(lLDlq.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Le[7]("sDzGzAtcWRqzGtGeqXsAXsVfeAcW",(0xd),6)))]or(not lLDlq.Parent)or lLDlq.Humanoid.Health<=(0x0-0x0);
end
end
end
elseif(game:GetService(((Le[7]("YXYzWfWYWq",(0x99),6)) .. (Le[7]("RsYDfqWAfG",(0x99),6)) .. (Le[7]("RWWeWWfRWG",(0x99),6)) .. (Le[7]("WYfe",(0x99),6))))):FindFirstChild(_G.Settings.Main[((Le[7]("VteAeWXbGsAWbeDtDeRqYqYcRR",(0xb1),6)))])then
TweenPlayer(
((game:GetService(((Le[7]("VYsqcVDWtsGeeRWzeG",(0x8b),3)) .. (Le[7]("zGVVYWAzceGRtfXc",(0x8b),3))))):FindFirstChild(_G.Settings.Main[((Le[7]("GGGVtAXRGDeGVceAXDetfseXXb",(0xfd),3)))])).HumanoidRootPart
.CFrame*CFrame.new((0x82-0x7d),(0x3c-0x32),(0x2d7-0x2d5)));
end
end);
end
end
end);
AutoFarmAllBossToggle=orTAr.MainTab:Toggle({
Title=((Le[7]("sYbcVcXsVVARecXYGYAWct",(0xf0),1)) .. (Le[7]("WRGXAGeWcDetXtfezezszX",(0xf0),1))),
Value=_G.Settings.Main[((Le[7]("eDcRczXRDt",(0x95),4)) .. (Le[7]("eXXtXGXWDt",(0x95),4)) .. (Le[7]("eDXcXbDDAW",(0x95),4)) .. (Le[7]("cYcWXq",(0x95),4)))],
Callback=function(I2RQ)
_G.Settings.Main[((Le[7]("VWqXqeqWVA",(0x71),2)) .. (Le[7]("VWqeqbGzVG",(0x71),2)) .. (Le[7]("cRecqtGVVA",(0x71),2)) .. (Le[7]("qAqtGD",(0x71),2)))]=I2RQ;
StopTween(_G.Settings.Main[((Le[7]("ztfffctfRqsWfWtefR",(0xa0),5)) .. (Le[7]("RfzDtYtzRqszfetVtb",(0xa0),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((Le[7]("XtezXcYA",(0x4d),3)) .. (Le[7]("sfqsqGWq",(0x4d),3)) .. (Le[7]("qtqfAbAV",(0x4d),3)) .. (Le[7]("XtXfAbbV",(0x4d),3)) .. (Le[7]("ecDe",(0x4d),3)))]then
pcall(function()
for x93B,_tPwA in pairs(tableBoss)do
if(game:GetService(((Le[7]("AWeAVVeDVXetVWVVVG",(0xe0),5))))).Enemies:FindFirstChild(_tPwA)then
for Ws3Y,S0k in pairs((game:GetService(((Le[7]("AqARbcAYAsbtbtDbYA",(0xfb),2))))).Enemies:GetChildren())do
if S0k.Name==_tPwA then
if S0k:FindFirstChild(((Le[7]("AfVVeGAceYesARbX",(0xb0),4))))and S0k:FindFirstChild(((Le[7]("GetVeADV",(0xff),3)) .. (Le[7]("VeRVzbsA",(0xff),3)) .. (Le[7]("VVzVzbce",(0xff),3)) .. (Le[7]("VVceGbqe",(0xff),3))))and
S0k.Humanoid.Health>(0x351-0x351)then
repeat
(game:GetService(((Le[7]("qzsAtGtRGczYGAbfVAYt",(0x77),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("sYzqzAqfqzcVAccecWcXXWVqVqVsAb",(0x3e),2)))]);
S0k.Humanoid.WalkSpeed=(0x0-0x0);
S0k.HumanoidRootPart.Size=Vector3.new((0x11-0x10),(0x13-0x12),(0x66-0x65));
TweenPlayer(S0k.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Le[7]("RbYAYVYcsYDGYeWXtX",(0x13),5)) .. (Le[7]("zARcWfYGsYDeYWWcft",(0x13),5)))]or(not S0k.Parent)or
S0k.Humanoid.Health<=(0x0-0x0);
end
end
end
elseif(game:GetService(((Le[7]("VYbqAcAXAeAY",(0xf2),5)) .. (Le[7]("bRAGbbAWezbt",(0xf2),5)) .. (Le[7]("bbAbbXADAR",(0xf2),5))))):FindFirstChild(_tPwA)then
TweenPlayer(((game:GetService(((Le[7]("YGfefRfftGAA",(0xbc),3)) .. (Le[7]("tqAAVRRtfqee",(0xbc),3)) .. (Le[7]("qebRttYqWe",(0xbc),3))))):FindFirstChild(_tPwA)).HumanoidRootPart
.CFrame*CFrame.new((0x2*0x2+0x1),((10+0xde)-0xde),(0x30-0x2e)));
end
end
end);
end
end
end);
EliteHunterSection=orTAr.OthersTab:Section({
Title=((Le[7]("DVWeeARcWzARRYYtbz",(0x92),2))),
TextXAlignment=((Le[7]("GDXVcDXz",(0x54),5)))
});
EliteHunterParagraph=orTAr.OthersTab:Paragraph({
Title=((Le[7]("fezzzDtXXeGVsVVzcYzeGzVcqcAfVX",(0xa8),4))),
Desc=((Le[7]("YXRYfc",(0x83),6)))
});
if Le[6](Le[10][2])~=2028994907 then error(0x3f74) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if(game:GetService(((Le[7]("YWeGzAGtDq",(0x5a),3)) .. (Le[7]("bWfGWAetRX",(0x5a),3)) .. (Le[7]("cWWqqbqfRq",(0x5a),3)) .. (Le[7]("GttX",(0x5a),3))))):FindFirstChild(((Le[7]("DRbRtRcRsRzW",(0x40),3))))or
(game:GetService(((Le[7]("VRcfRGVA",(0x9c),3)) .. (Le[7]("fDXtzGze",(0x9c),3)) .. (Le[7]("fDGsDGXe",(0x9c),3)) .. (Le[7]("zRXtsqRe",(0x9c),3)) .. (Le[7]("Xe",(0x9c),3))))):FindFirstChild(((Le[7]("VXRzDfDsWbWVtf",(0xeb),1))))or
(game:GetService(((Le[7]("tGtVsAqq",(0xa6),2)) .. (Le[7]("fRsXsDsR",(0xa6),2)) .. (Le[7]("fRzGsbst",(0xa6),2)) .. (Le[7]("tAsXtRsX",(0xa6),2)) .. (Le[7]("st",(0xa6),2))))):FindFirstChild(((Le[7]("ebDtRsRDRD",(0xfd),5))))or
(game:GetService(((Le[7]("WDWzfAtssYsWzWqGzc",(0x5c),6))))).Enemies:FindFirstChild(((Le[7]("eAAAAtAWAYAf",(0x75),5))))or
(game:GetService(((Le[7]("tzsDzGsRstzfzfqAce",(0x7c),2))))).Enemies:FindFirstChild(((Le[7]("zWzeqYqbGWGsVA",(0x6e),2))))or
(game:GetService(((Le[7]("DADzRDRqRVYXYXYtff",(0xd5),2))))).Enemies:FindFirstChild(((Le[7]("GfGDccXWcb",(0x25),6))))then
EliteHunterParagraph:SetDesc(((Le[7]("zXfAYXzsqtWAqVGAfY",(0x47),2))));
else
EliteHunterParagraph:SetDesc(((Le[7]("scVeVWXYVVefeqcGqf",(0xee),1))));
end
end);
end
end);
if(((1853*3143+5)%67)>=0x43)then end
EliteHunterProgressParagraph=orTAr.OthersTab:Paragraph({
Title=((Le[7]("AsAGXtDsbGVzRVfeAAYcfzbRYYWtDz",(0x82),2))),
Desc=((Le[7]("DcRqzX",(0x26),1)))
});
spawn(function()
while wait()do
pcall(function()
if World1 or World2 then
EliteHunterProgressParagraph:SetDesc(((Le[7]("tqYbWGsADcVRqcVAAecVqWczbzXRfD",(0xbd),1))));
elseif World3 then
EliteHunterProgressParagraph:SetDesc((game:GetService(((Le[7]("szsGtWsVsfzbzszqqV",(0x3d),4)) .. (Le[7]("ttzXtbsGsXzRzDzz",(0x3d),4))))).Remotes.CommF_:InvokeServer(
((Le[7]("qWtXRRtGfbAtGVtfAcDWzc",(0x59),3))),((Le[7]("sAszsYqqzsqzGWqc",(0x45),6)))));
end
end);
end
end);
AutoEliteHunterToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("YAtfDAfYszRWttqbYt",(0x63),2)) .. (Le[7]("WXsVDefGssRDfRtfYs",(0x63),2))),
Desc=((Le[7]("VAVzceDRAGXfbzRceqbzfqAcYbfRbY",(0x99),2))),
Value=_G.Settings.Farm[((Le[7]("cYzWqGqW",(0x67),4)) .. (Le[7]("VWcWqRGG",(0x67),4)) .. (Le[7]("zbqWeeXc",(0x67),4)) .. (Le[7]("zAqcqGGe",(0x67),4)) .. (Le[7]("zR",(0x67),4)))],
Callback=function(_Scw)
_G.Settings.Farm[((Le[7]("AeXAXfVARYbYeDAqeY",(0xa2),4)) .. (Le[7]("VGDWADVqVfVWezeb",(0xa2),4)))]=_Scw;
StopTween(_G.Settings.Farm[((Le[7]("ebYzWtfbRf",(0x9c),6)) .. (Le[7]("RfWVWcWsYq",(0x9c),6)) .. (Le[7]("YWYsWsRYbW",(0x9c),6)) .. (Le[7]("fVfq",(0x9c),6)))]);
(getgenv()).SaveSetting();
end
});
AutoEliteHunterHopToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("eWfGYXAtftWV",(0x3f),4)) .. (Le[7]("eWRGRYAfWWfz",(0x3f),4)) .. (Le[7]("esfqRAAWYeRs",(0x3f),4)) .. (Le[7]("eWWtRfAftbWc",(0x3f),4))),
Desc=((Le[7]("WfeVXRqbAfAGztbAeRRVYzeGDtRbsR",(0x48),3))),
Value=_G.Settings.Farm[((Le[7]("WDRfzVqcqfsG",(0x57),6)) .. (Le[7]("WWRfsYqcqqqf",(0x57),6)) .. (Le[7]("RXsssYqcqeGe",(0x57),6)) .. (Le[7]("zsqAsD",(0x57),6)))],
Callback=function(_rMVIh)
_G.Settings.Farm[((Le[7]("DsezAeAzfX",(0xcb),4)) .. (Le[7]("DYADbqAYbs",(0xcb),4)) .. (Le[7]("YzDfAVbqAz",(0xcb),4)) .. (Le[7]("AYAcWRRAbV",(0xcb),4)) .. (Le[7]("ez",(0xcb),4)))]=_rMVIh;
StopTween(_G.Settings.Farm[((Le[7]("fWzczqssesXs",(0x39),5)) .. (Le[7]("sAsszqsVesXX",(0x39),5)) .. (Le[7]("zzsRzqsVqfeW",(0x39),5)) .. (Le[7]("fcsDzV",(0x39),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((Le[7]("VzbVDqDDzYDDYftYtc",(0xe4),1)) .. (Le[7]("AWcGWfRcWVWRYefG",(0xe4),1)))]and World3 then
pcall(function()
local _WnUp=(game:GetService(((Le[7]("zqsDDGVDzGcRzc",(0x8),3))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if(game:GetService(((Le[7]("fceGcfqYtbqeYGYzeR",(0xd3),3))))).Enemies:FindFirstChild(((Le[7]("stfttYtstRtW",(0x2d),4))))or
(game:GetService(((Le[7]("cDqGsAYseeYtzXbWXX",(0xb9),3))))).Enemies:FindFirstChild(((Le[7]("GVcDcWcRcqXXeW",(0xd6),5))))or
(game:GetService(((Le[7]("cYXXXfXVXDVbVbeGbq",(0x31),2))))).Enemies:FindFirstChild(((Le[7]("DcbsDDYGDt",(0xbf),6))))then
if(game:GetService(((Le[7]("GDzDtRYDzReRVY",(0xb0),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
TweenPlayer(CFrame.new(-(5418.892578125*1.0),(313.74130249023*1.0),-(2826.2260742188+0x0)));
if(Vector3.new((-(5418.892578125+0x0)),(313.74130249023+0x0),(-(2826.2260742188+0x0)))-
(game:GetService(((Le[7]("eVfqXtbDAeXGbs",(0x84),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2*0x1+0x1)then
(game:GetService(((Le[7]("ssqAzfqbGAccczctcX",(0x26),6)) .. (Le[7]("zbqcqeGzceXXGWXe",(0x26),6))))).Remotes.CommF_:InvokeServer(((Le[7]("zWttftsXszXeqeqtcccfVs",(0x34),1))));
end
elseif(game:GetService(((Le[7]("tWYAVqXfeAGXAz",(0x95),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
if string.find(_WnUp,((Le[7]("eDbqbbbGbfAc",(0x70),5))))or string.find(_WnUp,((Le[7]("RWWbYVtAfzsfzV",(0x13),1))))or
string.find(_WnUp,((Le[7]("sDtqsesWsX",(0x39),4))))then
if(game:GetService(((Le[7]("XXXDXDeAVXeXbbAYRR",(0x8e),1))))).Enemies:FindFirstChild(((Le[7]("YsWVWGYGtYfA",(0x8),1))))or
(game:GetService(((Le[7]("cRXcXWXXXbVAVAeqAz",(0x32),2))))).Enemies:FindFirstChild(((Le[7]("eeAGRADVWRYcYA",(0xe1),1))))or
(game:GetService(((Le[7]("tRVRbReDbDDRqDsRbY",(0xf0),3))))).Enemies:FindFirstChild(((Le[7]("WcYDYzYGtt",(0xb),1))))then
for _oph,RBj in pairs((game:GetService(((Le[7]("cVGGGXGzGfcVXDXWXs",(0x77),4))))).Enemies:GetChildren())do
if RBj.Name==((Le[7]("ttXzsGDXzebe",(0xce),3)))or RBj.Name==((Le[7]("bDefAeetAfAXbe",(0xb8),4)))or RBj.Name==((Le[7]("zttbfqzszc",(0xaa),5)))then
if RBj:FindFirstChild(((Le[7]("fWtRsDzqsfqGGcss",(0x51),6))))and RBj:FindFirstChild(((Le[7]("bAVseWAfAVAD",(0xba),4)) .. (Le[7]("eeezbAesAXAX",(0xba),4)) .. (Le[7]("AsAceAeR",(0xba),4))))and
RBj.Humanoid.Health>(0x11f-0x11f)then
repeat
(game:GetService(((Le[7]("XXGecGVGXVcfctXzVYVt",(0x81),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("VsGbGtVetYWqzfbGcAsstVVtRctWzX",(0x39),3)))]);
RBj.Humanoid.WalkSpeed=(0x2db-0x2db);
RBj.HumanoidRootPart.Size=Vector3.new((0x10-0xf),((1+0x1a9)-0x1a9),(0x1a6-0x1a5));
TweenPlayer(RBj.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((Le[7]("AeRGVRVWeGDf",(0x2b),2)) .. (Le[7]("AcRGeXVWetAG",(0x2b),2)) .. (Le[7]("XzeXVWeDeD",(0x2b),2)))]==(((0x1-0x1)==0x2))or RBj.Humanoid.Health<=
((0+0x265)-0x265)or(not RBj.Parent);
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
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("XDGfbVDcDfAG",(0xd7),6)) .. (Le[7]("XWGfAYDcDqDf",(0xd7),6)) .. (Le[7]("GXAsAYDcDeRe",(0xd7),6)) .. (Le[7]("bsDAAD",(0xd7),6)))]and World3 then
pcall(function()
if _G.Settings.Farm[((Le[7]("AbAfbDRqtcYqWVYcfY",(0xcc),1)) .. (Le[7]("VXXRVVDYRfRGWtWR",(0xcc),1)))]then
if not(game:GetService(((Le[7]("DWWAYVWDYXWtYWYVYG",(0x10),5))))).Enemies:FindFirstChild(((Le[7]("zctYtGfzfAfD",(0xa3),5))))and
(not(game:GetService(((Le[7]("bGVfecbAARAbbebcAW",(0x6b),5))))).Enemies:FindFirstChild(((Le[7]("ffsqsXGGGDqWGX",(0x3a),5)))))and
(not(game:GetService(((Le[7]("bWVAeVVDeXAtbWbVbG",(0x68),5))))).Enemies:FindFirstChild(((Le[7]("bqAYARRzRz",(0xcd),1)))))then
Hop();
end
end
end);
end
end
end);
if(((2454*2356+4)%95)>=0x5f)then end
BoneFarmSection=orTAr.OthersTab:Section({
Title=((Le[7]("qRAGeGqYVYbeXzbXAq",(0x88),5))),
TextXAlignment=((Le[7]("YXDzRXDY",(0xeb),4)))
});
if(((20*3843+6)%20)>=0x14)then end
local _aDbV={((Le[7]("GbqRAtVfeeDbeGVXYV",(0x39),6))),((Le[7]("zAWtbeqteqbVcqqfGGbDGYcc",(0xe0),1)))};
if(((3351*4045+4)%24)>=0x18)then end
BoneFarmMethodDropdown=orTAr.OthersTab:Dropdown({
Title=((Le[7]("sXDbDtsbbeec",(0xf9),5)) .. (Le[7]("szDzWXsDeVeX",(0xf9),5)) .. (Le[7]("szYXWqsbADVc",(0xf9),5)) .. (Le[7]("sfWVRG",(0xf9),5))),
Values=_aDbV,
Value=_G.Settings.Farm[((Le[7]("RtRqDsRYYG",(0xec),4)) .. (Le[7]("bfRqRAtzfc",(0xec),4)) .. (Le[7]("DGDbRetzWs",(0xec),4)) .. (Le[7]("DzDXDttzWb",(0xec),4)) .. (Le[7]("DWDGRcRqYq",(0xec),4)))],
Callback=function(xiCOU)
_G.Settings.Farm[((Le[7]("sbzRqXtzfAGXGtXectXDVDVYVG",(0x9),6)) .. (Le[7]("szqXqeGYGVqesGXbVeXtcWqs",(0x9),6)))]=xiCOU;
(getgenv()).SaveSetting();
end
});
BoneCountParagraph=orTAr.OthersTab:Paragraph({
Title=((Le[7]("sDstWeGfGqftGeXAsc",(0x30),2)) .. (Le[7]("qGGqWezeGbftqAGtsX",(0x30),2))),
Desc=((Le[7]("fbWssA",(0x5f),6)))
});
spawn(function()
while wait()do
pcall(function()
local ai5=GetCountMaterials(((Le[7]("DVefAcbqAb",(0xc2),4))));
BoneCountParagraph:SetDesc(tostring(ai5));
end);
end
end);
if(((302*1539+4)%73)==0x1f)then end
AutoFarmBoneToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("zsDGWzbtYbWtVcfbXWzGXRzRGbYWAb",(0x16),3))),
Desc=((Le[7]("GqGbeGztXeAYXbXVDAAbXAYVAzetWf",(0x20),6))),
Value=_G.Settings.Farm[((Le[7]("ReYVWYYVsDDXYXfttGRRzVtftsfD",(0x14),5)))],
Callback=function(_Ilb0)
_G.Settings.Farm[((Le[7]("AXAqbfRVfsYbWeWetbDtsczfsDGf",(0xd0),1)))]=_Ilb0;
StopTween(_G.Settings.Farm[((Le[7]("zXtYtDfADAsefGszzbWbtAzssqss",(0x25),5)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xc023) end
BonePos=CFrame.new(-(9506.234375+0x0),(172.130615234375+0x0),(6117.0771484375+0x0));
if Le[6](Le[10][4])~=1624958794 then error(0xfd68) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("cfXetYYGtfbGfAYsbVftXcGWRX",(0x59),3)) .. (Le[7]("RetYqXRRAGVVsWRVWfsccRYV",(0x59),3)))]==((Le[7]("ecVVYDDbRqfcDfbstzDzfXzD",(0xe3),6)))and _G.Settings.Farm[((Le[7]("WAfDtcYsResWzRzGtzfcGYcDXcqb",(0x31),6)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("ctGDqAGYGtGWqRqAqb",(0x41),5))))).Enemies:FindFirstChild(((Le[7]("RXtGfezezzsseXXeXccReXebeGbbAe",(0x31),1))))or
(game:GetService(((Le[7]("AWbcbRRGRtRsYsWVYe",(0xa9),6))))).Enemies:FindFirstChild(((Le[7]("VbVYeDeVeRbeWAbAbADcbfRqWV",(0xf8),2))))or
(game:GetService(((Le[7]("szbRzXbfcAGGGYceGf",(0x96),3))))).Enemies:FindFirstChild(((Le[7]("VGDAsteqYtfzteAWcGzbXtzG",(0x4a),3))))or
(game:GetService(((Le[7]("tVtWsczYqAqbGbGtqs",(0x40),6))))).Enemies:FindFirstChild(((Le[7]("eDXsXzecVRVsAGAbWqDDAebcbbbq",(0xa4),4))))then
for _vlN,_wEa in pairs((game:GetService(((Le[7]("DfReRsRARYYRYRWXtc",(0xcf),2))))).Enemies:GetChildren())do
if _wEa.Name==((Le[7]("DsRDYAYqWqWcfGWcDDtzsfzcsszYzq",(0x59),6)))or _wEa.Name==((Le[7]("AqbeWAsWGfXcVADbbDttRzXXRA",(0xad),3)))or _wEa.Name==((Le[7]("feDzeWWbeeGYRbXqeteAqXAs",(0xd5),3)))or
_wEa.Name==((Le[7]("cqGtcAXbGDzVVGVWAcAWAAbtDcAf",(0xdb),6)))then
if _wEa:FindFirstChild(((Le[7]("DDfDtbtAtYtsfbfz",(0x9e),5))))and _wEa:FindFirstChild(((Le[7]("DqbWbYYs",(0x2),2)) .. (Le[7]("btbzDqDD",(0x2),2)) .. (Le[7]("AtbRDqYV",(0x2),2)) .. (Le[7]("AtbADsYA",(0x2),2))))and
_wEa.Humanoid.Health>((0+0x4d)-0x4d)then
repeat
(game:GetService(((Le[7]("qscfXDqqXeXzXfcscbcV",(0x50),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("qXcDcAcccbXeeWezGDAcebVsefVAVD",(0xd6),5)))]);
_wEa.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_wEa.HumanoidRootPart.CFrame;
MonFarm=_wEa.Name;
TweenPlayer(_wEa.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Le[7]("RRAYbqbYfsYtRbDWResbfYYcYDWA",(0xd6),4)))]or(not _wEa.Parent)or _wEa.Humanoid.Health<=(0x1ec-0x1ec);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("bqbYDVbsDWDAeDYeYzfbWzfYtYtftX",(0x77),6)))]);
TweenPlayer(CFrame.new(-(9506.234375*1.0),(172.130615234375+0x1-0x1),(6117.0771484375+0x1-0x1)));
end
end);
end
end
end);
BoneQuestPos=CFrame.new(-(9516.99316+0x1-0x1),(172.017181*1.0),(6078.46533+0x0),(0x0-0x0),(0x2fb-0x2fb),-(0x17-0x16),(0x63-0x63),(0x37a-0x379),(0x0-0x0),(0x37c-0x37b),(0x62-0x62),(0x2d3-0x2d3));
if Le[6](Le[10][1])~=1352694202 then error(0x51a3) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((Le[7]("etADbDbYbG",(0xd9),6)) .. (Le[7]("XfcXbqbYRc",(0xd9),6)) .. (Le[7]("VqcXbGDXDt",(0xd9),6)) .. (Le[7]("VbcXbRDbbz",(0xd9),6)) .. (Le[7]("esbcbVDRDX",(0xd9),6)))]==((Le[7]("eRWbYeAfqDfGXGYzVt",(0xdc),3)))and _G.Settings.Farm[((Le[7]("ttszzRteWfGccqGDqAsRVGVzeRcs",(0xa),6)))]and World3 then
pcall(function()
local XUUGx=(game:GetService(((Le[7]("cYGXcXGqcRcGce",(0x76),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(XUUGx,((Le[7]("VcAAAtRcRVRsRbtGWtDVRtDR",(0xfb),5))))then
(game:GetService(((Le[7]("VAVbVWVsAqbY",(0x2c),2)) .. (Le[7]("XeeteXeReGAW",(0x2c),2)) .. (Le[7]("VWeqeteXet",(0x2c),2))))).Remotes.CommF_:InvokeServer(((Le[7]("ebbGbGAXAsADAYeqDWRsDWDG",(0xf3),5))));
end
if(game:GetService(((Le[7]("WAWstcfesVsqqX",(0xa5),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
TweenPlayer(BoneQuestPos);
if(BoneQuestPos.Position-
(game:GetService(((Le[7]("GczWqWzDGGqRqt",(0x5e),4))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((3+0x2f6)-0x2f6)then
(game:GetService(((Le[7]("eWYDfbDeqXWGesAtXD",(0xe2),3)) .. (Le[7]("WRYbYeWcDGGsqseW",(0xe2),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WVzAtRqYXsWssqDXcVqV",(0xce),3))),
((Le[7]("RtDRbYDADeRRRzWbRDYtYVYDsz",(0xe1),4))),((1+0x1d2)-0x1d2));
end
elseif(game:GetService(((Le[7]("feYsWsYWfVWffq",(0x11),4))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if(game:GetService(((Le[7]("YsWeWftVsqsGzGzbsD",(0x66),6))))).Enemies:FindFirstChild(((Le[7]("btAzbbAzbGbYftRzDfRbReYGRbYGYb",(0xcb),4))))or
(game:GetService(((Le[7]("XXqscfXqcWceXXcfcR",(0x4c),5))))).Enemies:FindFirstChild(((Le[7]("tfsVzfsssYsAescGGbGDGqqAqR",(0x36),5))))or
(game:GetService(((Le[7]("RWDDDYRARXRWYzWcWe",(0xee),4))))).Enemies:FindFirstChild(((Le[7]("zcffzGsqsfGfqWbWGtcsVGVW",(0x3c),1))))or
(game:GetService(((Le[7]("AbAsbeDtRRRYYYWqYG",(0xad),6))))).Enemies:FindFirstChild(((Le[7]("RDYYWGtYfzfYtXtbRqsqtzfYfRtD",(0x1a),5))))then
for WUFd,g2r3I in pairs((game:GetService(((Le[7]("cfcGYceAtRXtqzXXGb",(0x9d),3))))).Enemies:GetChildren())do
if g2r3I:FindFirstChild(((Le[7]("fGtAsbfX",(0x7c),6)) .. (Le[7]("fVtcsGsR",(0x7c),6)) .. (Le[7]("tVtDsGft",(0x7c),6)) .. (Le[7]("tVtWtXfW",(0x7c),6))))and g2r3I:FindFirstChild(((Le[7]("VsDfDGWsWfYYtGfz",(0xec),1))))and
g2r3I.Humanoid.Health>(0x7d-0x7d)then
if g2r3I.Name==((Le[7]("qXqRqWcGcGczXqVzDRVcVeVzAXAbDG",(0x25),2)))or g2r3I.Name==((Le[7]("YADsRcDDWqWfzDDzWtYcYsYqYX",(0x9),5)))or g2r3I.Name==((Le[7]("GtGWcDVWDeVRVYVfeceWAYRc",(0x22),2)))or
g2r3I.Name==((Le[7]("YsRVReYDRzYVWbWtqAtsWWfDftfA",(0xfa),4)))then
if string.find((game:GetService(((Le[7]("GAeeVtAAbbbbDW",(0xac),1))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,((Le[7]("fbGXqVXXcGcWeAqDVDAGbVRD",(0x6f),1))))then
repeat
(game:GetService(((Le[7]("RVWAYssstzfefctDftfs",(0x1b),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("WWAttsqGqXsAtXVRGWffzzeGDXtezV",(0x3e),3)))]);
AutoHaki();
PosMon=g2r3I.HumanoidRootPart.CFrame;
MonFarm=g2r3I.Name;
TweenPlayer(g2r3I.HumanoidRootPart.CFrame*Pos);
g2r3I.Humanoid.WalkSpeed=((0+0x1ee)-0x1ee);
Attack();
until not _G.Settings.Farm[((Le[7]("RYAWbGbWfzYsRDDfRAsDfWYXYRWb",(0xd7),4)))]or g2r3I.Humanoid.Health<=(0x345-0x345)or
(not g2r3I.Parent)or
(game:GetService(((Le[7]("sVttfztcfttbtG",(0xa4),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)));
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
if Le[6](Le[10][2])~=2028994907 then error(0x77ce) end
AutoRandomSurpriseToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("cfVAGVesXcGteWXecX",(0x1c),5)) .. (Le[7]("ccetqVetXWXzebXRXq",(0x1c),5))),
Desc=((Le[7]("DzRAtqbfWVsRWAWXqesAWecXsstfXW",(0xa1),6))),
Value=_G.Settings.Farm[((Le[7]("sttftcff",(0xa8),5)) .. (Le[7]("DfzWfbft",(0xa8),5)) .. (Le[7]("fDfAfWDX",(0xa8),5)) .. (Le[7]("zztftVtX",(0xa8),5)) .. (Le[7]("tsfqtefA",(0xa8),5)))],
Callback=function(_nR9z)
_G.Settings.Farm[((Le[7]("bWVfecefWqDXbRbGDqbY",(0xb8),4)) .. (Le[7]("VzYGbXeAesAeADbAbGDV",(0xb8),4)))]=_nR9z;
StopTween(_G.Settings.Farm[((Le[7]("qbGRGAcYVqbRXGXXXRbV",(0x43),2)) .. (Le[7]("GGqYGWGRcccbcWeVDsVD",(0x43),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("zWtDtVzfYA",(0x38),1)) .. (Le[7]("sDfffszbsR",(0x38),1)) .. (Le[7]("tbDtzXsAzV",(0x38),1)) .. (Le[7]("fYtzfRsqsX",(0x38),1)))]then
(game:GetService(((Le[7]("sGfXsRsq",(0x3f),1)) .. (Le[7]("tYfezDzD",(0x3f),1)) .. (Le[7]("tAfcfYzD",(0x3f),1)) .. (Le[7]("tftVzDsW",(0x3f),1)) .. (Le[7]("tA",(0x3f),1))))).Remotes.CommF_:InvokeServer(((Le[7]("qtcccqcAeY",(0x5c),2))),((Le[7]("fftGYb",(0x92),6))),(0x67-0x66),((1+0xe4)-0xe4));
end
end
end);
end);
PirateRaidSection=orTAr.OthersTab:Section({
Title=((Le[7]("YGtbtYYzqqqRWtqDqcfzXcqX",(0x83),4))),
TextXAlignment=((Le[7]("cqXeXtet",(0x4f),2)))
});
AutoPirateRaidToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("RDsYfqDcss",(0x46),5)) .. (Le[7]("tDDWtztqDX",(0x46),5)) .. (Le[7]("sWzYDcfefR",(0x46),5)) .. (Le[7]("ResYtG",(0x46),5))),
Desc=((Le[7]("czVDAscRXtqAetcRGYVWGVcqVqGAGb",(0x19),5))),
Value=_G.Settings.Farm[((Le[7]("eXbqDfDV",(0xe0),1)) .. (Le[7]("XceeRGRR",(0xe0),1)) .. (Le[7]("bXbGRtfW",(0xe0),1)) .. (Le[7]("VqAVRGDz",(0xe0),1)))],
Callback=function(_fX9d)
_G.Settings.Farm[((Le[7]("DYAXWWfRtXYD",(0x90),6)) .. (Le[7]("eYYDfqWAtqtq",(0x90),6)) .. (Le[7]("WqWsWzWR",(0x90),6)))]=_fX9d;
StopTween(_G.Settings.Farm[((Le[7]("GessVAeVesXX",(0x5),6)) .. (Le[7]("seXXVWVGeWeW",(0x5),6)) .. (Le[7]("XWVRVYVV",(0x5),6)))]);
(getgenv()).SaveSetting();
end
});
function getPirateRaidEnemies()
local qGuj=CFrame.new(-(5515.08301+0x0),(343.112762+0x0),-(3013.25171+0x0),(0.0679906458+0x1-0x1),(1.21971047e-8+0x0),
-(0.997685969*1.0),-(6.40159001e-8+0x0),(0x345-0x344),(7.86281706e-9+0x1-0x1),(0.997685969*1.0),(6.3333168e-8*1.0),(0.0679906458+0x0));
for Sqm,_okE in pairs(game.Workspace.Enemies:GetChildren())do
if _okE:FindFirstChild(((Le[7]("ecAcbRbqAqAVAGAG",(0xf1),5))))and _okE:FindFirstChild(((Le[7]("beVteYAWAXAbbcbf",(0xb9),4)) .. (Le[7]("AWeXeDeDDGbeARAf",(0xb9),4))))and _okE.Humanoid.Health>(0x353-0x353)then
local EKPK=_okE.HumanoidRootPart.Position;
if Le[6](Le[10][3])~=3391097834 then error(0xa695) end
if(qGuj.Position-EKPK).Magnitude<=(0x18*0x53+0x8)then
if _okE then
return _okE;
else
return(((1+1)==0x1));
end
end
end
end
end
spawn(function()
while wait()do
if _G.Settings.Farm[((Le[7]("RtYWWeDY",(0xae),6)) .. (Le[7]("YqYqRqAR",(0xae),6)) .. (Le[7]("VsRfWVYY",(0xae),6)) .. (Le[7]("RcYqYGRW",(0xae),6)))]then
pcall(function()
for gcwNu,g06dV in pairs(game.Workspace.Enemies:GetChildren())do
if g06dV:FindFirstChild(((Le[7]("DVDADbDzYXRsRttG",(0xdf),2))))and g06dV:FindFirstChild(((Le[7]("bfVVVXVYVAVYVWbW",(0x64),5)) .. (Le[7]("AAesVGezbDVVeqAW",(0x64),5))))and g06dV.Humanoid.Health>((0+0x2fc)-0x2fc)then
if g06dV.Name then
if getPirateRaidEnemies()then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(g06dV:FindFirstChild(((Le[7]("zVfftWtc",(0x20),5)) .. (Le[7]("tctAtztb",(0x20),5)) .. (Le[7]("sstAtRfb",(0x20),5)) .. (Le[7]("sftDfVfb",(0x20),5))))).Position).Magnitude<=(0x909-0x139)then
repeat
(game:GetService(((Le[7]("fezzGXcXqAcVXzeeVfVb",(0x5b),1))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("ccqGXWczesVVVAbccRYWDYDXYeYbte",(0x81),1)))]);
TweenPlayer(g06dV.HumanoidRootPart.CFrame*Pos);
g06dV.HumanoidRootPart.Size=Vector3.new((0x2f5-0x2f4),((1+0x137)-0x137),(0x2ba-0x2b9));
g06dV.HumanoidRootPart.Transparency=(0x9-0x8);
g06dV.Humanoid.JumpPower=(0x254-0x254);
g06dV.Humanoid.WalkSpeed=(0x138-0x138);
PosMon=g06dV.HumanoidRootPart.CFrame;
MonFarm=g06dV.Name;
until not _G.Settings.Main[((Le[7]("AeAcbsRc",(0xce),1)) .. (Le[7]("qVVbAXDz",(0xce),1)) .. (Le[7]("VeAXAztt",(0xce),1)) .. (Le[7]("bAbAAXRR",(0xce),1)))]or(not g06dV.Parent)or
g06dV.Humanoid.Health<=(0x108-0x108)or(not game.Workspace.Enemies:FindFirstChild(g06dV.Name));
end
else
TweenPlayer(CFrame.new(-(5515.08301*1.0),(343.112762+0x0),-(3013.25171*1.0),(0.0679906458+0x0),
(1.21971047e-8+0x1-0x1),-(0.997685969*1.0),-(6.40159001e-8+0x1-0x1),(0xc-0xb),(7.86281706e-9+0x0),
(0.997685969+0x1-0x1),(6.3333168e-8+0x0),(0.0679906458+0x1-0x1)));
end
end
end
end
end);
end
end
end);
ChestFarmSection=orTAr.OthersTab:Section({
Title=((Le[7]("AfbAVVReDWeWYAfGAz",(0xa3),2))),
TextXAlignment=((Le[7]("RXDsRADA",(0xbd),6)))
});
if(((3623*4034+4)%17)>=0x11)then end
AutoFarmChestTweenToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("WbWtzzWstDGDzXftXXzzsYVsGfqcAf",(0x73),6))),
Desc=((Le[7]("WAtGWbDsqzctqYqbVXWXXGeRezcDXz",(0x8e),3))),
Value=_G.Settings.Farm[((Le[7]("tRWfGVcccfqG",(0x37),6)) .. (Le[7]("zWtzfeGWcRcG",(0x37),6)) .. (Le[7]("qYzqfecccYce",(0x37),6)) .. (Le[7]("GfGfce",(0x37),6)))],
Callback=function(Bqc)
_G.Settings.Farm[((Le[7]("YGbcbDDctA",(0xde),4)) .. (Le[7]("RfDAbYDVtA",(0xde),4)) .. (Le[7]("RzbzDbbsDc",(0xde),4)) .. (Le[7]("fcRXbeDfRG",(0xde),4)) .. (Le[7]("bV",(0xde),4)))]=Bqc;
StopTween(_G.Settings.Farm[((Le[7]("DWbtsRtDYRGWXtqRzDcDcW",(0xc0),3)) .. (Le[7]("RRARYRfDXYXtWDDDcRWR",(0xc0),3)))]);
(getgenv()).SaveSetting();
end
});
if(((1525*946+3)%84)==0x12)then end
AutoFarmChestInstantToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("DWtRtqRDsztbYWqtsXWYzAqffbqeqb",(0x6e),4))),
Desc=((Le[7]("eAXYXWAXsYfV",(0x41),1)) .. (Le[7]("eVcfcbAcfXfs",(0x41),1)) .. (Le[7]("eVqYqYAttXfG",(0x41),1))),
Value=_G.Settings.Farm[((Le[7]("tbzfqDqqVcGX",(0x5c),1)) .. (Le[7]("zbzWGGVzcGXt",(0x5c),1)) .. (Le[7]("zXzYqDVzcWXW",(0x5c),1)) .. (Le[7]("seztGtqGGA",(0x5c),1)))],
Callback=function(XmD)
_G.Settings.Farm[((Le[7]("sWGDtqtctDGX",(0xa4),2)) .. (Le[7]("fRzeGztRtWzX",(0xa4),2)) .. (Le[7]("fXszGztctYsz",(0xa4),2)) .. (Le[7]("fVtGsetRsG",(0xa4),2)))]=XmD;
StopTween(_G.Settings.Farm[((Le[7]("DDVzAbYzYGVAzfVG",(0xaa),3)) .. (Le[7]("YtGsXVzWtGXeYRDX",(0xaa),3)) .. (Le[7]("GsseWWGqXAVtfG",(0xaa),3)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0xe10d) end
AutoStopItemsToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("qGztfWGfXssGceVYzAXDAcqD",(0x8),2))),
Desc=((Le[7]("GzbGGsXYDteeVVYD",(0x35),6)) .. (Le[7]("AWccGtDVeAVtRzAe",(0x35),6)) .. (Le[7]("GYcAbWczAcRRXsVc",(0x35),6)) .. (Le[7]("GYbcVDcRDtXWbcYA",(0x35),6)) .. (Le[7]("csVcDVVXXGRsbD",(0x35),6))),
Value=_G.Settings.Farm[((Le[7]("sGsDsszDWVfczYsVzDYefWqWGRGVqe",(0xae),5)))],
Callback=function(zEb)
_G.Settings.Farm[((Le[7]("sttftcffDqfssszDsVWGfbzzstsDzG",(0x28),5)))]=zEb;
StopTween(_G.Settings.Farm[((Le[7]("sVWeWWfeGRsWfztRttXcqssDzfzRzD",(0x21),4)))]);
(getgenv()).SaveSetting();
end
});
if(((1642*2759+1)%40)==0x14)then end
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Farm[((Le[7]("cYXbVAXsbqYqebezAGDRfXbWbtDXWs",(0xf9),2)))]then
if(game:GetService(((Le[7]("VcXfRbzqGWbeef",(0xa6),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("XzVAeeAGezAzeXXRReecRDYfDt",(0xb1),6))))or
(game:GetService(((Le[7]("tssbsRzfsbqtqz",(0xb7),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("AfbGbecXDVfYRsWDYctYfqzzsY",(0xc7),1))))or
(game:GetService(((Le[7]("qAqsccGeXVXqeX",(0x55),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("qfsssRstVAzfqYee",(0x4e),4)) .. (Le[7]("qszAsYzAzDqAztqc",(0x4e),4))))or
(game:GetService(((Le[7]("XGXRVtVqezeWbs",(0x2a),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("GsqqzWzz",(0x60),4)) .. (Le[7]("VVzYqDeX",(0x60),4)) .. (Le[7]("cqqDzfqD",(0x60),4)) .. (Le[7]("zAqVzWqq",(0x60),4))))then
AutoFarmChestInstantToggle:SetValue(((0x0==0x1)));
AutoFarmChestTweenToggle:SetValue(((0x0==0x1)));
TweenPlayer((game:GetService(((Le[7]("sYzcssqWzfGqzt",(0x4a),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end);
end
end);
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Farm[((Le[7]("XYGtbeDXDtAc",(0xd6),6)) .. (Le[7]("efVqcAbfDYDc",(0xd6),6)) .. (Le[7]("AWeGcADXDWDA",(0xd6),6)) .. (Le[7]("btbtDA",(0xd6),6)))]then
for Z0Ewt,Ywc in pairs((game:GetService(((Le[7]("sqftfztWtDsqzVzbzY",(0x33),4))))).ChestModels:GetChildren())do
if Ywc.Name:find(((Le[7]("sRWfXsfXGA",(0xdd),3))))then
repeat
wait();
TweenPlayer(Ywc.RootPart.CFrame);
until _G.Settings.Farm[((Le[7]("ctGfGcqfVq",(0x48),5)) .. (Le[7]("cYqDGVqsVq",(0x48),5)) .. (Le[7]("czqGqXGqGV",(0x48),5)) .. (Le[7]("VfXtGGqAqe",(0x48),5)) .. (Le[7]("qc",(0x48),5)))]==(((0x1-0x1)==0x2))or(not Ywc.Parent);
TweenPlayer((game:GetService(((Le[7]("GfqeGeqcGWGXGb",(0x68),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end
end);
end
end);
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[((Le[7]("XRqYGqGYAsVtXbcWXeDbARVR",(0x76),4)) .. (Le[7]("GeqfGqARVecececRVGXRXD",(0x76),4)))]then
for _N074i,ziy0 in pairs((game:GetService(((Le[7]("zYsbsRzezczYqsGGGV",(0x4d),4))))).ChestModels:GetChildren())do
if ziy0.Name:find(((Le[7]("zqADeGcRAX",(0xa8),3))))then
repeat
wait();
if ziy0.Name==((Le[7]("sXzXsfstGfqDXtqzebebeAAf",(0x4b),1)))then
InstantTp(ziy0.RootPart.CFrame);
elseif ziy0.Name==((Le[7]("GGGRcsXcesVVVXVbbA",(0x3b),2)))then
InstantTp(ziy0.RootPart.CFrame);
elseif ziy0.Name==((Le[7]("fXfWsqsVGqsDzfzcqXqtcY",(0x7b),2)))then
InstantTp(ziy0.RootPart.CFrame);
end
until not _G.Settings.Farm[((Le[7]("AGADAsbDXVeb",(0xee),5)) .. (Le[7]("VGAzbbXbebbR",(0xee),5)) .. (Le[7]("VeAsAsXbetbz",(0xee),5)) .. (Le[7]("eXARbWbRAq",(0xee),5)))]or(not ziy0.Parent);
end
end
end
end);
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x62d3) end
CakePrinceSection=orTAr.OthersTab:Section({
Title=((Le[7]("szVGeAzzXDeWqsAfbVGzefbs",(0xd3),4))),
TextXAlignment=((Le[7]("cGqtGGqD",(0x69),4)))
});
CakePrinceStatusParagraph=orTAr.OthersTab:Paragraph({
Title=((Le[7]("bztGsADzfD",(0x63),4)) .. (Le[7]("tcDesXsWRA",(0x63),4)) .. (Le[7]("WYtfDtWbtY",(0x63),4)) .. (Le[7]("DGsWfc",(0x63),4))),
Desc=((Le[7]("DVRczG",(0x28),1)))
});
if(((2883*293+3)%14)==0x0)then end
spawn(function()
while task.wait((0x73-0x6e))do
pcall(function()
if World3 then
if string.len((game:GetService(((Le[7]("zGqqqfGRGbqt",(0x3c),6)) .. (Le[7]("qcsYqVqscAGf",(0x3c),6)) .. (Le[7]("zfqbqYcVcY",(0x3c),6))))).Remotes.CommF_:InvokeServer(((Le[7]("bsRfYWYYRe",(0xa5),6)) .. (Le[7]("RXRYYsWcfV",(0xa5),6)) .. (Le[7]("RfYsYGWRYe",(0xa5),6)) .. (Le[7]("WWWb",(0xa5),6)))))==
(0xa*0x2+0x44)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Le[7]("AzeeeXbYAq",(0xb5),1)) .. (Le[7]("eseGebbXAt",(0xb5),1)) .. (Le[7]("AsVVVfAVAD",(0xb5),1)) .. (Le[7]("eYee",(0xb5),1))))).Remotes.CommF_:InvokeServer(((Le[7]("YGWqYzRY",(0xa0),6)) .. (Le[7]("YYYsfqYb",(0xa0),6)) .. (Le[7]("YfRDWXWY",(0xa0),6)) .. (Le[7]("YGWXfeWD",(0xa0),6)) .. (Le[7]("fR",(0xa0),6)))),(0x8*0x2+0x17),((41+0x162)-0x162))..
((Le[7]("YtWtfGfztXtVsRsYsqWb",(0x60),6))));
elseif string.len(
(game:GetService(((Le[7]("cecAcYctXzeR",(0x4d),2)) .. (Le[7]("GVXfXcXDXqVY",(0x4d),2)) .. (Le[7]("cYczXfXcXf",(0x4d),2))))).Remotes.CommF_:InvokeServer(((Le[7]("ttzYzXzqfc",(0x2f),5)) .. (Le[7]("sfzczAzAzb",(0x2f),5)) .. (Le[7]("ftsWzRsczf",(0x2f),5)) .. (Le[7]("zWsR",(0x2f),5)))))==(0xae-0x57)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Le[7]("XsqfGAqz",(0x48),5)) .. (Le[7]("qeqYqbGb",(0x48),5)) .. (Le[7]("qRqtXeGb",(0x48),5)) .. (Le[7]("qXGWqbqV",(0x48),5)) .. (Le[7]("qR",(0x48),5))))).Remotes.CommF_:InvokeServer(((Le[7]("WRqeAGqz",(0xc4),3)) .. (Le[7]("qRceeqXs",(0xc4),3)) .. (Le[7]("sDDAcGqt",(0xc4),3)) .. (Le[7]("WReeqqct",(0xc4),3)) .. (Le[7]("Gf",(0xc4),3)))),(0xc3-0x9c),((40+0x2a0)-0x2a0))..
((Le[7]("qYVzbeAsRbDqWcYAYftc",(0xc8),1))));
elseif string.len(
(game:GetService(((Le[7]("XXXVXDXWVtAb",(0x3f),2)) .. (Le[7]("ccVYVqVAXseD",(0x3f),2)) .. (Le[7]("XDXtVYVqVY",(0x3f),2))))).Remotes.CommF_:InvokeServer(((Le[7]("qVccXGXqGW",(0x1f),6)) .. (Le[7]("GRcqXVXDVY",(0x1f),6)) .. (Le[7]("ccXVcbXzcW",(0x1f),6)) .. (Le[7]("VGXt",(0x1f),6)))))==((86+0x232)-0x232)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Le[7]("XDXDcqczez",(0x88),1)) .. (Le[7]("qRXfcVcAec",(0x88),1)) .. (Le[7]("XRcRXzXGeb",(0x88),1)) .. (Le[7]("qtXD",(0x88),1))))).Remotes.CommF_:InvokeServer(((Le[7]("sbfqzezs",(0xac),5)) .. (Le[7]("zVtXzbze",(0xac),5)) .. (Le[7]("fbfVftsW",(0xac),5)) .. (Le[7]("fetAzqzs",(0xac),5)) .. (Le[7]("tA",(0xac),5)))),(0x2*0x13+0x1),(0x297-0x270))..
((Le[7]("DzDzRWRtYRWDWXfctfGe",(0xc3),2))));
else
CakePrinceStatusParagraph:SetDesc(((Le[7]("DeYcYWtDRYsb",(0x9b),5)) .. (Le[7]("WVYYYststzRb",(0x9b),5)) .. (Le[7]("ReWbYGfRfzfV",(0x9b),5)) .. (Le[7]("zfsXRXfttWfq",(0x9b),5)) .. (Le[7]("YDYAYVRf",(0x9b),5))));
end
else
CakePrinceStatusParagraph:SetDesc(((Le[7]("YfWeDWszfbYcsezDWAsecAfDqtczsq",(0x33),2))));
end
end);
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x58fc) end
AutoKatakuriToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("WXGbsefWXe",(0xaa),6)) .. (Le[7]("qstXfDcRze",(0xaa),6)) .. (Le[7]("WfsfcqtDss",(0xaa),6)) .. (Le[7]("fbfWXA",(0xaa),6))),
Desc=((Le[7]("sfDAeVGsbcetGbAbeWqzAAVRqeVzeAXceW",(0xfc),5)) .. (Le[7]("YDsVAYezGqAsbRqDezbfqGAtAWXDbbVbDz",(0xfc),5)) .. (Le[7]("sGDseVGXbWVDGbbXVVqtesAYqAADAtDY",(0xfc),5))),
Value=_G.Settings.Farm[((Le[7]("XqXsVDGt",(0x1b),6)) .. (Le[7]("XXcWGRzf",(0x1b),6)) .. (Le[7]("ccGezXVR",(0x1b),6)) .. (Le[7]("XAXeXVeq",(0x1b),6)) .. (Le[7]("XfVs",(0x1b),6)))],
Callback=function(oRYj)
_G.Settings.Farm[((Le[7]("bfVteXetWG",(0xb9),4)) .. (Le[7]("bbAGeeezWG",(0xb9),4)) .. (Le[7]("bcAGeXAWAA",(0xb9),4)) .. (Le[7]("VDeqes",(0xb9),4)))]=oRYj;
StopTween(_G.Settings.Farm[((Le[7]("RzYsYfWYzcDR",(0x8f),5)) .. (Le[7]("WzYRWezeRRYs",(0x8f),5)) .. (Le[7]("YYWYWXYqYqYA",(0x8f),5)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x8da9) end
AutoSpawnCakePrinceToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("fVbeWRtsDYffzARf",(0x74),2)) .. (Le[7]("AffzfADqfWscRDtD",(0x74),2)) .. (Le[7]("fXYtbfttsGDzsDtG",(0x74),2))),
Desc=((Le[7]("AqzbfGWAtczRtcWAWezVWWbzqzARbD",(0x6d),1))),
Value=_G.Settings.Farm[((Le[7]("szfqfAtqcVzAtszcsGszVc",(0x2c),4)) .. (Le[7]("sttVfztYcVzRtfsYsYzYzt",(0x2c),4)))],
Callback=function(yyt)
_G.Settings.Farm[((Le[7]("WXqYGfqzcbGXsRVGVzeRcs",(0xa),6)) .. (Le[7]("zDzzGXGbcRGqsRXbVAVeXq",(0xa),6)))]=yyt;
StopTween(_G.Settings.Farm[((Le[7]("zcYWYRfAWsscGftVtAtfGb",(0xa0),2)) .. (Le[7]("YtWAWcWsWfseGftstzzqGe",(0xa0),2)))]);
(getgenv()).SaveSetting();
end
});
if(((514*1592+5)%12)>=0xc)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((Le[7]("DsezAeAzfXRebtRG",(0xcb),4)) .. (Le[7]("eDAAWRRWDcbtDDtc",(0xcb),4)) .. (Le[7]("bzAcbqbqDqDX",(0xcb),4)))]and World3 then
wait((0x299-0x297));
(game:GetService(((Le[7]("AXDYceYtcbGt",(0xc7),3)) .. (Le[7]("GccRYezfXAcs",(0xc7),3)) .. (Le[7]("VYReWfeAfs",(0xc7),3))))).Remotes.CommF_:InvokeServer(((Le[7]("qzzAzGzfGA",(0x4e),4)) .. (Le[7]("sqsssszsqG",(0x4e),4)) .. (Le[7]("zzsbzWsYzD",(0x4e),4)) .. (Le[7]("stse",(0x4e),4))),((not(0x1==0x0))));
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("ffRtYXYtqG",(0x9),4)) .. (Le[7]("fbWGYeYzqG",(0x9),4)) .. (Le[7]("fcWGYXWWWA",(0x9),4)) .. (Le[7]("RDYqYs",(0x9),4)))]and World3 then
pcall(function()
if game.ReplicatedStorage:FindFirstChild(((Le[7]("DXtftGtcRVsGtffcfAfAfb",(0x1e),5))))or
(game:GetService(((Le[7]("XsXGWqVctXXeqeXbGe",(0x9f),3))))).Enemies:FindFirstChild(((Le[7]("ARbfbWAAtAWRYsYAYftAft",(0xc8),1))))then
if(game:GetService(((Le[7]("YVsGYYYAWGttbbfXAz",(0xe5),3))))).Enemies:FindFirstChild(((Le[7]("GtqVzzqYeVcRqfGYGYcYct",(0x5c),4))))then
for NwbXt,P0k in pairs((game:GetService(((Le[7]("VzbRRXWffARGbYAeWf",(0x36),3))))).Enemies:GetChildren())do
if P0k.Name==((Le[7]("YWDVDRWYzfDRYVWYWsYsYz",(0x8a),5)))then
if P0k:FindFirstChild(((Le[7]("GcccXRXqcqcVcGcG",(0xd1),5))))and P0k:FindFirstChild(((Le[7]("cbXfVtcR",(0x16),6)) .. (Le[7]("cYXDVbVz",(0x16),6)) .. (Le[7]("XYXsVbXX",(0x16),6)) .. (Le[7]("XYVGXRXG",(0x16),6))))and
P0k.Humanoid.Health>(0x16-0x16)then
repeat
(game:GetService(((Le[7]("tDzcsYtcGWqRqsGfGGqY",(0x39),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("XVXsVDVcVzVYGfARbXDWDXDsRsYqRb",(0xb3),6)))]);
P0k.Humanoid.WalkSpeed=(0x66-0x66);
P0k.HumanoidRootPart.Size=Vector3.new((0x2e6-0x2e5),((1+0x27b)-0x27b),(0x35-0x34));
TweenPlayer(P0k.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(P0k);
Attack();
until not _G.Settings.Farm[((Le[7]("cAcDVqAcDzVbVRVzDY",(0x2d),2)) .. (Le[7]("cYcDcfXtVsVcefbRYW",(0x2d),2)))]or(not P0k.Parent)or
P0k.Humanoid.Health<=(0x267-0x267);
end
end
end
elseif(game:GetService(((Le[7]("tRsVzYsszGqzGtGYGX",(0xb7),5))))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x29c-0x29c)and
((CFrame.new((-(1990.672607421875*1.0)),(4532.99951171875*1.0),(-(14973.6748046875+0x0)))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xa45-0x275)then
TweenPlayer(CFrame.new(-(2151.82153*1.0),(149.315704+0x0),-(12404.9053+0x0)));
end
elseif(game:GetService(((Le[7]("VcVWeVVfeqezezARDD",(0x19),2))))).Enemies:FindFirstChild(((Le[7]("stqGzRqsGYGqVAbqXcXeXYXtVVbb",(0x3e),2))))or
(game:GetService(((Le[7]("GqGRccGYGsctctXbeA",(0x4b),2))))).Enemies:FindFirstChild(((Le[7]("AAbRAqRWtGYXYcYWfztV",(0xcd),1))))or
(game:GetService(((Le[7]("WRYAYDWVWGWRfttqtX",(0xc),4))))).Enemies:FindFirstChild(((Le[7]("RGsWXezsbYsbqtzbXGDWfeVt",(0x96),3))))or
(game:GetService(((Le[7]("sstWttsRsAssqcqeqD",(0x41),4))))).Enemies:FindFirstChild(((Le[7]("cVXzbRcXWzqXcGtWAeGt",(0x66),3))))then
for IOY,DH4Z in pairs((game:GetService(((Le[7]("AAVWAeAGDsDqDcWeYf",(0xc1),1))))).Enemies:GetChildren())do
if DH4Z.Name==((Le[7]("DcRADsYXYzYetWqefbfYfztctRqf",(0xa9),2)))or DH4Z.Name==((Le[7]("ARVAVzVVXsefAtbVAqAW",(0xe9),5)))or DH4Z.Name==((Le[7]("cqXVcXecVqVAXVeVDsDfDAWe",(0x90),1)))or DH4Z.Name==
((Le[7]("eDVqVRVWRVbbeteDAXeW",(0x9c),4)))then
if DH4Z:FindFirstChild(((Le[7]("cRtbseqXYGezqfYR",(0xd2),3))))and DH4Z:FindFirstChild(((Le[7]("GXcDXRGe",(0x2a),6)) .. (Le[7]("GAcVXXXW",(0x2a),6)) .. (Le[7]("cAcYXXGz",(0x2a),6)) .. (Le[7]("cActceGt",(0x2a),6))))and
DH4Z.Humanoid.Health>(0x354-0x354)then
repeat
(game:GetService(((Le[7]("XtRWbReAeVsXfctzcfRD",(0x42),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("sWzGzbqtGqceAXcAcfcVXfVGVGVzAD",(0x3d),2)))]);
DH4Z.Humanoid.WalkSpeed=(0x199-0x199);
DH4Z.HumanoidRootPart.Size=Vector3.new((0x25f-0x25e),(0x310-0x30f),(0x9c-0x9b));
PosMon=DH4Z.HumanoidRootPart.CFrame;
MonFarm=DH4Z.Name;
TweenPlayer(DH4Z.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Le[7]("sAfRcGczXRqs",(0x2a),6)) .. (Le[7]("qGzVtccDXAcs",(0x2a),6)) .. (Le[7]("qRGWcbcAceVG",(0x2a),6)))]or(not DH4Z.Parent)or DH4Z.Humanoid.Health<=
(0x1d8-0x1d8)or(game:GetService(((Le[7]("tzzRqXefRAeGqYDeff",(0x46),3))))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x0-0x0)or
(game:GetService(((Le[7]("cDGcqVGtqb",(0xc1),5)) .. (Le[7]("GRGAqqGVqY",(0xc1),5)) .. (Le[7]("cRqXGWqXqz",(0xc1),5)) .. (Le[7]("GtGc",(0xc1),5))))):FindFirstChild(
((Le[7]("fDYzDDtAsesVfz",(0x6b),6)) .. (Le[7]("YcWYDDtAttzGze",(0x6b),6)) .. (Le[7]("DADzRWYXRYWGqc",(0x6b),6)) .. (Le[7]("WYfDfRfXteYXsR",(0x6b),6)) .. (Le[7]("WftWsVsRfeYf",(0x6b),6))))or
(game:GetService(((Le[7]("beAcAVbqAtbeDRDfDz",(0xc8),4))))).Enemies:FindFirstChild(
((Le[7]("YeVzWtGWzRfAeAfbAGGzqtWR",(0x72),3)) .. (Le[7]("GcGWeszsAftcbqfbtefstzXD",(0x72),3)) .. (Le[7]("esfYeDGbbbfbbGXzqtYD",(0x72),3))));
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("fzfcfqfftXfbtWsGcYzDszzDsszVzY",(0x1e),4)))]);
TweenPlayer(CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172*1.0),-(12142.8359375+0x1-0x1)));
end
end);
end
end
end);
AutoKillCakePrinceToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("AAAGYXVAAfWsDRbVtDYADfzA",(0xe9),6)) .. (Le[7]("XWAGYceGetWzbARttYDbYqzA",(0xe9),6))),
Desc=((Le[7]("WYzDsWzzfcAeDbcADzADYtzRzXfXVX",(0xe2),3))),
Value=_G.Settings.Farm[((Le[7]("cqVYqeqfGAXWAtcecbctAD",(0x4f),2)) .. (Le[7]("qeqsqYGAGVXtbVXAXbVD",(0x4f),2)))],
Callback=function(_imk8)
_G.Settings.Farm[((Le[7]("AWqtfRcDfDtW",(0x30),3)) .. (Le[7]("fRXWXtYReReR",(0x30),3)) .. (Le[7]("VRcDXYAtfRbR",(0x30),3)) .. (Le[7]("XRYRcR",(0x30),3)))]=_imk8;
StopTween(_G.Settings.Farm[((Le[7]("cczXzRqXebXG",(0x5f),4)) .. (Le[7]("zYzfqGecXVGW",(0x5f),4)) .. (Le[7]("zDqXVtccqeGX",(0x5f),4)) .. (Le[7]("zeqeqD",(0x5f),4)))]);
(getgenv()).SaveSetting();
end
});
AutoKillDoughKingToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("qbWXzeGzfe",(0x4b),2)) .. (Le[7]("YWGDqcfqqe",(0x4b),2)) .. (Le[7]("szzWWAsWqq",(0x4b),2)) .. (Le[7]("qXWGztqWfD",(0x4b),2)) .. (Le[7]("cc",(0x4b),2))),
Desc=((Le[7]("WWfVRYzstAWGzVqbfezVXetbGfXssz",(0x24),2))),
Value=_G.Settings.Farm[((Le[7]("XfqtGXGtbG",(0x79),4)) .. (Le[7]("XcGRGWcqbG",(0x79),4)) .. (Le[7]("XRGXGccecR",(0x79),4)) .. (Le[7]("etXbGsGscY",(0x79),4)))],
Callback=function(_DoGZ)
_G.Settings.Farm[((Le[7]("AeeVAYbVXD",(0x6c),5)) .. (Le[7]("AzVDbcbbXD",(0x6c),5)) .. (Le[7]("AqVsAWbfbq",(0x6c),5)) .. (Le[7]("qVAYbbbebz",(0x6c),5)))]=_DoGZ;
StopTween(_G.Settings.Farm[((Le[7]("eDDttWsYfY",(0x21),3)) .. (Le[7]("eDWteYcWAY",(0x21),3)) .. (Le[7]("tfqtfWVWRY",(0x21),3)) .. (Le[7]("cfRtqYqRtf",(0x21),3)))]);
(getgenv()).SaveSetting();
end
});
if(((3566*2695+2)%23)==0x15)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("WWDcDqRsfsYqDGDRDszzRz",(0x81),5)) .. (Le[7]("RWRfRGtGWsRRDGDWDGWY",(0x81),5)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("AGefVcVAeRebVeVcbW",(0x63),5))))).Enemies:FindFirstChild(((Le[7]("VqVbcYWGYetDXYfeeDezRq",(0x5b),3))))then
for h2h4,gia in pairs((game:GetService(((Le[7]("qVcRVWVbAfAcAVRWDs",(0x9f),1))))).Enemies:GetChildren())do
if gia.Name==((Le[7]("zttYtXtqRczztsfqfDfqfe",(0x9f),5)))then
if gia:FindFirstChild(((Le[7]("tfsVsXsYsAsYsWGW",(0x34),5))))and gia:FindFirstChild(((Le[7]("WXqcRezVRAsV",(0x9f),3)) .. (Le[7]("qcGcbeqbDbzA",(0x9f),3)) .. (Le[7]("fVqetbAe",(0x9f),3))))and
gia.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("GcVAVDVYARDtDVDfWWYs",(0xb2),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("btqGeVWRetGcfGeRctRqqetRctGGRA",(0x5c),3)))]);
gia.Humanoid.WalkSpeed=(0x182-0x182);
gia.HumanoidRootPart.Size=Vector3.new((0x260-0x25f),(0x5b-0x5a),(0xe4-0xe3));
TweenPlayer(gia.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(gia);
Attack();
if gia.Humanoid:FindFirstChild(((Le[7]("AXbGbebVbbAbbzbz",(0x6d),5))))then
gia.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((Le[7]("RWYcYqWsssDq",(0x91),5)) .. (Le[7]("WXWWWDzGDtYY",(0x91),5)) .. (Le[7]("WGWczVDGWfYc",(0x91),5)) .. (Le[7]("WVWVWG",(0x91),5)))]or(not gia.Parent)or
gia.Humanoid.Health<=((0+0x292)-0x292);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("RYDtDWRbRsRcYAYfzefXWYfXWRWzfe",(0xe9),4)))]);
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Le[7]("WAtWqtfefbftqD",(0xaf),2)) .. (Le[7]("WDWGWszqGWtAtt",(0xaf),2)) .. (Le[7]("WzWzfWzqccsG",(0xaf),2)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("fAsWqeqGcscqcceeVf",(0x61),1))))).Enemies:FindFirstChild(((Le[7]("eVAVADeXXGDcDYYGYVDc",(0xb9),6))))then
for SbjL,_O605l in pairs((game:GetService(((Le[7]("tDDGzAqsqestYXeWYX",(0x29),3))))).Enemies:GetChildren())do
if _O605l.Name==((Le[7]("YYWYWsYRDbtDsqzbzYtD",(0x63),6)))then
if _O605l:FindFirstChild(((Le[7]("tssfzWqXzzGVceqG",(0x3e),6))))and _O605l:FindFirstChild(((Le[7]("cRzbYeYXcGzzVfDR",(0xf2),3)) .. (Le[7]("cDVAVeVqbqtzstcD",(0xf2),3))))and
_O605l.Humanoid.Health>(0x2ce-0x2ce)then
repeat
(game:GetService(((Le[7]("GqGbcAXfVGXtXVeDADVs",(0xfb),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("YWDtYsfGeXVAAXfRsWYfczGGWXzesV",(0x2e),3)))]);
_O605l.Humanoid.WalkSpeed=((0+0x33b)-0x33b);
_O605l.HumanoidRootPart.Size=Vector3.new((0x22-0x21),(0xa-0x9),(0x11-0x10));
TweenPlayer(_O605l.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(_O605l);
Attack();
if _O605l.Humanoid:FindFirstChild(((Le[7]("sYzqzDsRGAGsXccc",(0x47),1))))then
_O605l.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((Le[7]("sGsDsszDWVtYsbsbsVYe",(0x2e),5)) .. (Le[7]("sVzcszzqzfWGfescsAsc",(0x2e),5)))]or(not _O605l.Parent)or
_O605l.Humanoid.Health<=(0x364-0x364);
end
end
end
end
end);
end
end
end);
if(((2277*1153+3)%45)==0xe)then end
MaterialsSection=orTAr.OthersTab:Section({
Title=((Le[7]("tqGsXqtzXVXA",(0xb2),4))),
TextXAlignment=((Le[7]("WVeqczbD",(0x43),3)))
});
if World1 then
MaterialList={((Le[7]("fesVseGcGteRXRqGGe",(0xba),5))),((Le[7]("eYebAbAWAcXVDRDWRAYADc",(0xb6),6))),((Le[7]("fXtbtWtAzqzXGX",(0x99),2))),((Le[7]("qtqczDqsqVeRXGGsGVcfcA",(0x5c),4)))};
elseif World2 then
MaterialList={((Le[7]("zWGeGGceGtcVXWXsVcVDVc",(0x7),6))),((Le[7]("tsWbfcfAtAsGcRqYsGsRstzAqczD",(0x27),4))),((Le[7]("GVqsXDAsXVczXfVRAV",(0x47),2))),((Le[7]("AqbYbXbGRqDsYf",(0xc6),1))),((Le[7]("YcYXWfWDWWfXfettqc",(0xb1),2))),((Le[7]("AWbtbGDbYAtYRGYbRtWXfY",(0xdb),2)))};
elseif World3 then
MaterialList={((Le[7]("DstYttfttstAfc",(0x1d),5))),((Le[7]("sWzetsGRtGWRbAXGzYYebf",(0xb6),3))),((Le[7]("zbAfAezYzGbfbGYADsXeWtXcbWbc",(0xb9),3))),((Le[7]("tfsbzXsDsXsbYAtqsXGfGAGc",(0x32),5))),((Le[7]("bzRXRWDzRsYVYtYtsc",(0xcf),2))),((Le[7]("eDYGfAcfqqGtqXeWqc",(0x99),3))),((Le[7]("VtRVRVRstVYeRWRDDX",(0xfe),5)))};
end
function getConfigMaterial(_Udq)
if Le[6](Le[10][4])~=1624958794 then error(0x877f) end
if _Udq==((Le[7]("qRzzqGqGqqGXGAqYGYGccD",(0x57),4)))and World2 then
MaterialMon={((Le[7]("qAefeRVXeWVXebqWbWeGVXbRbY",(0x5e),5)))};
if Le[6](Le[10][1])~=1352694202 then error(0xab78) end
MaterialPos=CFrame.new(-(507.7895202636719*1.0),(72.99479675292969+0x0),-(126.45632934570312+0x0));
elseif _Udq==((Le[7]("AWAebeDcDYRAbGeAYcWGfefttfWR",(0x8b),6)))and World2 then
MaterialMon={((Le[7]("WeWVWftstfDGtcssGtqeGVXAXV",(0x10),1)))};
MaterialPos=CFrame.new(-(3352.9013671875+0x1-0x1),(285.01556396484375+0x0),-(10534.841796875+0x0));
elseif _Udq==((Le[7]("WbYDfRsRDzRGDXWeDe",(0xae),3)))and World1 then
MaterialMon={((Le[7]("eYAXRGRRRbWbWWfeDzzGsezG",(0xdb),1)))};
if(((517*1058+3)%39)==0x1b)then end
MaterialPos=CFrame.new(-(5850.2802734375*1.0),(77.28675079345703+0x0),(8848.6748046875+0x1-0x1));
elseif _Udq==((Le[7]("AqVGbVAWRDffRqYqYq",(0xc5),1)))and World2 then
MaterialMon={((Le[7]("GDXqXDcYADGecWVtetVteX",(0xd4),5)))};
MaterialPos=CFrame.new(-(5234.60595703125+0x1-0x1),(51.953372955322266+0x1-0x1),-(4732.27880859375+0x1-0x1));
elseif _Udq==((Le[7]("DfAVbqbbbefARVDbDbRXDf",(0xc9),4)))and World1 then
MaterialMon={((Le[7]("tcWYWetcffGtsztDsqststzAss",(0x20),4)))};
if(((3684*3371+5)%53)==0x27)then end
MaterialPos=CFrame.new(-(7827.15625+0x1-0x1),(5606.912109375+0x1-0x1),-(1705.5833740234375+0x0));
elseif _Udq==((Le[7]("eAecesbXARbAAA",(0xdd),6)))and World1 then
MaterialMon={((Le[7]("ezebbGAbbbRb",(0x11),2)))};
if Le[6](Le[10][2])~=2028994907 then error(0x6990) end
MaterialPos=CFrame.new(-(1211.8792724609375+0x1-0x1),(4.787090301513672*1.0),(3916.83056640625+0x1-0x1));
elseif _Udq==((Le[7]("VzVWebAfAcAzez",(0xe4),6)))and World2 then
MaterialMon={((Le[7]("WqRGRGWzYbtRDzsGzVzDqzqzqDXY",(0xf5),1)))};
MaterialPos=CFrame.new(-(2010.5059814453125+0x1-0x1),(73.00115966796875+0x1-0x1),-(3326.620849609375+0x0));
elseif _Udq==((Le[7]("YYDADGYRWcWcYA",(0xb),5)))and World3 then
MaterialMon={((Le[7]("esbAAfDADAbAVzRtYtWGfGtGYz",(0x92),6)))};
MaterialPos=CFrame.new(-(11975.78515625*1.0),(331.7734069824219*1.0),-(10620.0302734375+0x1-0x1));
elseif _Udq==((Le[7]("zYzWGVGqGXGWGtXeeY",(0x59),2)))and World2 then
MaterialMon={((Le[7]("sAetfqbbWYGGGVGRbYRVXDVztG",(0x1b),3))),((Le[7]("bYDsReRXRzYDYDtDqVWWfRtGst",(0xb8),2))),((Le[7]("ctVeVzcbGGbRqqcscVDfRbXt",(0xf7),3))),((Le[7]("GfcYefeDXWVGAbRcDsWRYDWc",(0xa3),1)))};
if(((772*2326+1)%67)==0x1f)then end
MaterialPos=CFrame.new((911.35827636719+0x0),(125.95812988281+0x1-0x1),(33159.5390625+0x0));
elseif _Udq==((Le[7]("bWbqAAbfbcfbRzDfDcRYRV",(0xca),4)))and World1 then
MaterialMon={((Le[7]("qRcGcWXGqY",(0x2f),6)))};
if(((1553*3351+3)%45)>=0x2d)then end
MaterialPos=CFrame.new(-(1132.4202880859375+0x0),(14.844913482666016+0x1-0x1),(4293.30517578125*1.0));
elseif _Udq==((Le[7]("WXWGftfbWDRVstsbqGzWzV",(0x56),6)))and World2 then
MaterialMon={((Le[7]("YVRGDRRtYqRfYsYcYq",(0xed),4)))};
if(((904*1364+5)%74)==0x35)then end
MaterialPos=CFrame.new(-(972.307373046875*1.0),(73.04473876953125+0x0),(1419.2901611328125*1.0));
elseif _Udq==((Le[7]("RfYGfbfRsWYsffGGGXXWcG",(0x23),1)))and World3 then
MaterialMon={((Le[7]("fWsetWsWqW",(0x9d),2)) .. (Le[7]("tXttqqXVzA",(0x9d),2)) .. (Le[7]("tstDtssWsz",(0x9d),2)) .. (Le[7]("sDsczc",(0x9d),2)))};
if Le[6](Le[10][3])~=3391097834 then error(0xbd47) end
MaterialPos=CFrame.new(-(289.6311950683594*1.0),(43.8282470703125+0x1-0x1),(5583.66357421875+0x1-0x1));
elseif _Udq==((Le[7]("GWXYXfceXRXWcXcbAqbseeeVeWeq",(0xd2),5)))and World3 then
MaterialMon={((Le[7]("VcXsVceeeqesDY",(0x2b),2)) .. (Le[7]("DXXDeqbARzAGeR",(0x2b),2)) .. (Le[7]("XGVeVeVVVWAeDW",(0x2b),2)))};
if Le[6](Le[10][4])~=1624958794 then error(0x21f0) end
MaterialPos=CFrame.new((744.7930908203125+0x1-0x1),(24.76934242248535+0x1-0x1),-(12637.7255859375+0x0));
elseif _Udq==((Le[7]("czcfXqcXeDVVXtVXAqRbDeWR",(0x87),1)))and World3 then
MaterialMon={((Le[7]("bWtctfttsqzYte",(0x66),6)) .. (Le[7]("WfWWDtstsVzYtV",(0x66),6)) .. (Le[7]("tzsesDzYqX",(0x66),6)))};
if Le[6](Le[10][1])~=1352694202 then error(0xabf9) end
MaterialPos=CFrame.new((5824.06982421875*1.0),(51.38640213012695+0x1-0x1),-(1106.694580078125*1.0));
elseif _Udq==((Le[7]("RcARbebDbsbWRXRbDz",(0xd5),4)))and World3 then
MaterialMon={((Le[7]("ezefzfzWVWsW",(0x11),3)) .. (Le[7]("qzAfbteYzRsf",(0x11),3)) .. (Le[7]("fzDtcttYXWGD",(0x11),3)))};
MaterialPos=CFrame.new(-(379.6134338378906+0x0),(73.84449768066406+0x0),(5928.5263671875+0x1-0x1));
elseif _Udq==((Le[7]("eRAXbcDAfGDqbfDtWb",(0xfb),2)))and World3 then
MaterialMon={((Le[7]("GGGtcfcqcWVGAARqVReteDAVAqbGRW",(0x17),2)))};
MaterialPos=CFrame.new(-(10961.0126953125*1.0),(331.7977600097656*1.0),-(8914.29296875+0x0));
elseif _Udq==((Le[7]("fqsRGtqzbRGDVYVGVs",(0x65),1)))and World3 then
MaterialMon={((Le[7]("XVqecWXYcY",(0x79),1)) .. (Le[7]("GeqXXDXWcA",(0x79),1)) .. (Le[7]("GDqqbzqccf",(0x79),1)) .. (Le[7]("qWqtcWXb",(0x79),1)))};
if Le[6](Le[10][2])~=2028994907 then error(0xfb42) end
MaterialPos=CFrame.new(-(13516.0458984375+0x1-0x1),(469.8182373046875*1.0),-(6899.16064453125*1.0));
end
end
if Le[6](Le[10][3])~=3391097834 then error(0xc24e) end
MaterialDropdown=orTAr.OthersTab:Dropdown({
Title=((Le[7]("YzWRbqftfbDefRssRYzsqsYf",(0x63),2))),
Values=MaterialList,
Value=_G.Settings.Farm[((Le[7]("VAeGAGAXeY",(0xf0),6)) .. (Le[7]("XqqfeRAXbW",(0xf0),6)) .. (Le[7]("VfeseYbcAD",(0xf0),6)) .. (Le[7]("AYAD",(0xf0),6)))],
Callback=function(Nu1DN)
_G.Settings.Farm[((Le[7]("WtWefqtqtcfR",(0x81),6)) .. (Le[7]("WtWXYDDVtGtW",(0x81),6)) .. (Le[7]("WsWffttztW",(0x81),6)))]=Nu1DN;
end
});
if Le[6](Le[10][4])~=1624958794 then error(0xf0bf) end
AutoFarmMaterialToggle=orTAr.OthersTab:Toggle({
Title=((Le[7]("qfGcAWGsXVDAAqXYYqAfebWWDRAztR",(0x6),6))),
Value=_G.Settings.Farm[((Le[7]("sVstzzGG",(0x4d),1)) .. (Le[7]("DetssYqf",(0x4d),1)) .. (Le[7]("fDWDfAGz",(0x4d),1)) .. (Le[7]("tGztzRGb",(0x4d),1)) .. (Le[7]("fVzV",(0x4d),1)))],
Callback=function(_xrFk8)
_G.Settings.Farm[((Le[7]("qbqRcGVXbqcDcYXqAW",(0x4c),2)) .. (Le[7]("qDGYGRGbcWcXXteDDf",(0x4c),2)))]=_xrFk8;
StopTween(_G.Settings.Farm[((Le[7]("sXRWRtYXts",(0xd9),2)) .. (Le[7]("sXRtRzWbtR",(0xd9),2)) .. (Le[7]("RGYeRtWbtc",(0xd9),2)) .. (Le[7]("YeWbWA",(0xd9),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((Le[7]("VXGVGYcVbDebVGXeXz",(0x80),4)) .. (Le[7]("AVXfctGzXXcWXRVAVq",(0x80),4)))]then
pcall(function()
getConfigMaterial(_G.Settings.Farm[((Le[7]("sztftYtAtXtR",(0x20),5)) .. (Le[7]("tRttRAzstGtR",(0x20),5)) .. (Le[7]("tRfWtztctf",(0x20),5)))]);
for Pag,yLlrn in pairs(MaterialMon)do
if(game:GetService(((Le[7]("qRGcGWGXGbcAcAXqVz",(0x52),2))))).Enemies:FindFirstChild(yLlrn)then
for ZDyT,_X0Xr in pairs((game:GetService(((Le[7]("YqYbYsfAtctXsXsRtY",(0x74),6))))).Enemies:GetChildren())do
if _X0Xr.Name==yLlrn then
if _X0Xr:FindFirstChild(((Le[7]("tRztfGsetRVtXqWb",(0xcc),3))))and _X0Xr:FindFirstChild(((Le[7]("zVfftWtc",(0x20),5)) .. (Le[7]("tctAtztb",(0x20),5)) .. (Le[7]("sstAtRfb",(0x20),5)) .. (Le[7]("sftDfVfb",(0x20),5))))and
_X0Xr.Humanoid.Health>(0x14a-0x14a)then
repeat
(game:GetService(((Le[7]("AsVfeDAqeeezefVsVbVV",(0xe0),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("fRWfWYfAftfGtetWcVzcsRzcsDsszV",(0x18),4)))]);
PosMon=_X0Xr.HumanoidRootPart.CFrame;
MonFarm=_X0Xr.Name;
TweenPlayer(_X0Xr.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Le[7]("RcYqYYbz",(0xb9),6)) .. (Le[7]("ReDtbWes",(0xb9),6)) .. (Le[7]("DVbReeYW",(0xb9),6)) .. (Le[7]("DfRsRYWc",(0xb9),6)) .. (Le[7]("YGRz",(0xb9),6)))]or(not _X0Xr.Parent)or
_X0Xr.Humanoid.Health<=(0x7e-0x7e);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("sXstzbzGzszRfWGDccXYXcXtVtVzVA",(0x4),6)))]);
local _ebFu=(Vector3.new(MaterialPos)-
(game:GetService(((Le[7]("YqDRRRDARzRbRW",(0xec),4))))).LocalPlayer.Character.HumanoidRootPart
.Position).Magnitude;
if _ebFu>(0x4844-0x1f4)and _G.Settings.Farm[((Le[7]("GcqGcDzctYbeRffbzt",(0x37),3)) .. (Le[7]("DGADcXfWbeGtDbGf",(0x37),3)))]==((Le[7]("zRVDtRtRADVRVDARzW",(0x50),3)))then
(game:GetService(((Le[7]("VAAcDYDGDR",(0xde),1)) .. (Le[7]("bbAADsDDDV",(0xde),1)) .. (Le[7]("VbbXReRzDG",(0xde),1)) .. (Le[7]("bXAc",(0xde),1))))).Remotes.CommF_:InvokeServer(((Le[7]("sbzqsfqqzAzWqDXDGqGDctcVczVcXf",(0x4a),2))),
Vector3.new((923.21252441406+0x0),(126.9760055542+0x0),(32852.83203125+0x1-0x1)));
end
TweenPlayer(MaterialPos);
end
end
end);
end
end
end);
SettingsSection=orTAr.SettingsTab:Section({
Title=((Le[7]("YReAYRfYDGXW",(0x4a),3))),
TextXAlignment=((Le[7]("YDGeYGWz",(0x84),3)))
});
SpinPositionToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("XXcGbeVVDVRq",(0x1),3))),
Desc=((Le[7]("bWqtcfRzte",(0x54),1)) .. (Le[7]("qsbRcezWDf",(0x54),1)) .. (Le[7]("qRcbAcsqsG",(0x54),1)) .. (Le[7]("bAcfcD",(0x54),1))),
Value=_G.Settings.Setting[((Le[7]("XbXtVYVAeDeeAqDAWtbADcDcYA",(0xff),2)))],
Callback=function(nppz)
_G.Settings.Setting[((Le[7]("fYbtbfqsXsXqRqfqcAAebVVARe",(0x5f),3)))]=nppz;
(getgenv()).SaveSetting();
end
});
if(((1020*1537+6)%47)==0x8)then end
FarmDistanceSlider=orTAr.SettingsTab:Slider({
Title=((Le[7]("cVAbbDcVbtGXeXGfcfeVGVqt",(0x98),5))),
Step=(0x2d9-0x2d8),
Value={
Min=(0x9*0x1+0x1),
Max=(0x8*0x2+0x22),
Default=_G.Settings.Setting[((Le[7]("qtGAGccAGYccXXezDYVVVAesDq",(0x32),2)))]
},
Callback=function(LG2gG)
_G.Settings.Setting[((Le[7]("WcWRftfRsestsftqWeqWGRGGzz",(0x3e),6)))]=LG2gG;
end
});
PlayerTweenSpeedSlider=orTAr.SettingsTab:Slider({
Title=((Le[7]("AeRcWXAzttsGbssftcRGfGtY",(0x45),4))),
Step=((1+0x1cb)-0x1cb),
Value={
Min=(0x82-0x78),
Max=(0x30*0x2+0xfe),
Default=_G.Settings.Setting[((Le[7]("RVDbYAYcfe",(0xe3),2)) .. (Le[7]("RVDRWXssYX",(0xe3),2)) .. (Le[7]("DRYtsbYqWq",(0xe3),2)) .. (Le[7]("YXYRWq",(0xe3),2)))]
},
Callback=function(_ak4KN)
_G.Settings.Setting[((Le[7]("AsqYDbRfYbWqVWeeff",(0x36),3)) .. (Le[7]("ezGRtXWffVceWWfeRz",(0x36),3)))]=_ak4KN;
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x5dee) end
BringMobToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("cfRDDVXtYDDX",(0x10),4))),
Value=((0x0==0x0)),
Callback=function(pLypH)
_G.Settings.Setting[((Le[7]("AAAqDRWtbtbtDRDbWs",(0xf8),2)))]=pLypH;
(getgenv()).SaveSetting();
end
});
if(((480*3331+2)%74)==0x2c)then end
spawn(function()
while task.wait()do
if _G.Settings.Setting[((Le[7]("bbeYbcAqAAtVYYWeYz",(0xbd),1)))]then
pcall(function()
for jEuh,WQ5f in pairs(game.Workspace.Enemies:GetChildren())do
if not string.find(WQ5f.Name,((Le[7]("fGfYfzYW",(0x8e),6))))and WQ5f.Name==MonFarm and
(WQ5f.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
BringMobDistance then
WQ5f.HumanoidRootPart.CFrame=PosMon;
WQ5f.HumanoidRootPart.Size=Vector3.new((0x15-0x14),(0x356-0x355),(0x306-0x305));
end
end
end);
end
end
end);
local qbtt={((Le[7]("qqXYAq",(0xe1),4))),((Le[7]("XcXRGXefeRcb",(0xeb),2))),((Le[7]("RGfXzt",(0x7e),1)))};
BringMobDropdown=orTAr.SettingsTab:Dropdown({
Title=((Le[7]("DstDtAtRWcDzzqYeVqGAeRbR",(0x8c),1))),
Value=_G.Settings.Setting[((Le[7]("eAAXAbAeAzceVzRqRstRWWRfRVDD",(0xf4),5)))],
Values=qbtt,
Callback=function(XN6)
_G.Settings.Setting[((Le[7]("GbsfzYzYqAeccYqtGzAAXscGXGXe",(0x55),4)))]=XN6;
end
});
if Le[6](Le[10][2])~=2028994907 then error(0xf257) end
local uqc={((Le[7]("tRXzcb",(0xbb),4))),((Le[7]("RqVYXRXbARXb",(0xa6),3))),((Le[7]("zqWbeq",(0xdd),1))),((Le[7]("eDbeYVVtDbfc",(0x1d),6)))};
if Le[6](Le[10][3])~=3391097834 then error(0x307d) end
FastAttackMethodDropdown=orTAr.SettingsTab:Dropdown({
Title=((Le[7]("qAcffYqzqcsX",(0x30),2)) .. (Le[7]("sYcefszzctsc",(0x30),2)) .. (Le[7]("GqzRftqGcWsc",(0x30),2))),
Value=_G.Settings.Setting[((Le[7]("XDYDVWftbDRDqRsW",(0x70),3)) .. (Le[7]("cRYRYRGWXtGRcRRR",(0x70),3)))],
Values=uqc,
Callback=function(OBDV)
_G.Settings.Setting[((Le[7]("fcfRqXcWtssAzzcG",(0x91),2)) .. (Le[7]("tGtRtezsXcssztqA",(0x91),2)))]=OBDV;
end
});
spawn(function()
while wait()do
if _G.Settings.Setting[((Le[7]("eWAcRffVbbbzRDWY",(0xf8),2)) .. (Le[7]("AYbcAsRbfWDbRARz",(0xf8),2)))]==((Le[7]("RXcXeX",(0xc2),3)))then
_G.Settings.Setting[((Le[7]("DctAtRsR",(0x2e),1)) .. (Le[7]("sVzAtssR",(0x2e),1)) .. (Le[7]("YetVfGWt",(0x2e),1)) .. (Le[7]("DqtcfAzf",(0x2e),1)) .. (Le[7]("Wt",(0x2e),1)))]=(0.32+0x0);
elseif _G.Settings.Setting[((Le[7]("VARfDRDXtVWq",(0x7e),5)) .. (Le[7]("bVDRRWRVRztG",(0x7e),5)) .. (Le[7]("VtRcRsRc",(0x7e),5)))]==((Le[7]("VWeVDYeGAVYA",(0x37),6)))then
_G.Settings.Setting[((Le[7]("DsYYWXDRbGfstAftWW",(0x82),6)) .. (Le[7]("YzYqWVWARsDXtbtD",(0x82),6)))]=(0.22+0x1-0x1);
elseif _G.Settings.Setting[((Le[7]("tXWtWqWVqtzG",(0x15),4)) .. (Le[7]("YeYYfcfefcGc",(0x15),4)) .. (Le[7]("ffYzWzfX",(0x15),4)))]==((Le[7]("AWbqGW",(0xba),3)))then
_G.Settings.Setting[((Le[7]("DWbeADAf",(0xcd),4)) .. (Le[7]("WGReAbAf",(0xcd),4)) .. (Le[7]("bqbXbqfq",(0xcd),4)) .. (Le[7]("DtbGAzbz",(0xcd),4)) .. (Le[7]("eD",(0xcd),4)))]=(0.17+0x1-0x1);
elseif _G.Settings.Setting[((Le[7]("ADVYeWeG",(0x67),5)) .. (Le[7]("qsAYefeG",(0x67),5)) .. (Le[7]("VzVDVXqe",(0x67),5)) .. (Le[7]("AXVVVfVq",(0x67),5)))]==((Le[7]("WGYVDesffcRb",(0x79),2)))then
_G.Settings.Setting[((Le[7]("DfbAARAt",(0xce),4)) .. (Le[7]("WcRAADAt",(0xce),4)) .. (Le[7]("bGbVbGfG",(0xce),4)) .. (Le[7]("DsbcbqDq",(0xce),4)) .. (Le[7]("eR",(0xce),4)))]=(0.12+0x1-0x1);
end
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0xff1e) end
spawn(function()
while wait()do
if _G.Settings.Setting[((Le[7]("XbVtXVGqAqbqbVDAez",(0xda),6)))]then
pcall(function()
if _G.Settings.Setting[((Le[7]("GscWXzXtXbAtqbcDcAAGbXeVefeq",(0xd0),5)))]==((Le[7]("fqYAbD",(0x9b),2)))then
BringMobDistance=(0x8*0x12+0x6);
elseif _G.Settings.Setting[((Le[7]("DVWGYRtXttRbzRtsffDWsefYfAzY",(0x9b),5)))]==((Le[7]("zYXDVbqYXfVG",(0xdc),4)))then
BringMobDistance=(0x20a-0x110);
elseif _G.Settings.Setting[((Le[7]("tzzqGefVXzVfAGGqzXADYtssDczA",(0x2d),3)))]==((Le[7]("VtqGqe",(0x2a),5)))then
BringMobDistance=(0x79e0-0x76c0);
end
end);
end
end
end);
AttackAuraToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("YeXzXGezAbsRfeczbGRztAsR",(0x78),3))),
Desc=((Le[7]("sfGseRqcXXAGGA",(0xfc),2)) .. (Le[7]("XDzcVzcDqAbeAq",(0xfc),2)) .. (Le[7]("GDGzzfeWeRqzbD",(0xfc),2))),
Value=_G.Settings.Items[((Le[7]("setWtzGYVczsqtGAqYGGVW",(0x6c),2)))],
Callback=function(eq207)
_G.Settings.Items[((Le[7]("AfqsDzRXXVeXYceeWesAVV",(0xaf),3)))]=eq207;
(getgenv()).SaveSetting();
end
});
spawn(function()
(game:GetService(((Le[7]("DfYsWADAWbWtWYYqYeYA",(0x8f),5))))).RenderStepped:Connect(function()
if _G.Settings.Setting[((Le[7]("ssqDGVsRtGcecActVReccD",(0x10),6)))]and(not _G.Settings.Main[((Le[7]("bYVWeGeWYzDs",(0xb7),4)) .. (Le[7]("eYVseDYYDRAc",(0xb7),4)) .. (Le[7]("VAebeGYYDcbX",(0xb7),4)) .. (Le[7]("VDVfAqeDeA",(0xb7),4)))])and
(not _G.Settings.Main[((Le[7]("ttWzGecXGWqRsfVVecefXG",(0x7),6)) .. (Le[7]("GDGYGAcsXActcczseeAe",(0x7),6)))])then
pcall(function()
Attack();
end);
end
end);
end);
if(((3694*1356+6)%64)==0x34)then end
GraphicSettingSection=orTAr.SettingsTab:Section({
Title=((Le[7]("czVbbYeYeXRAeRbtYsRqbAfR",(0x13),6))),
TextXAlignment=((Le[7]("zWzAzsss",(0x55),6)))
});
if(((1545*509+5)%88)==0x27)then end
HideNotificationToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("ztAqzetVAbzzYWXfWRcqWcRX",(0xf2),3))),
Value=_G.Settings.Setting[((Le[7]("DYAeWXWWfRWG",(0x8e),6)) .. (Le[7]("RzYsWVfqtVtD",(0x8e),6)) .. (Le[7]("WXWtfqtVfY",(0x8e),6)))],
Callback=function(_J5t)
_G.Settings.Setting[((Le[7]("WstctAWsRRsbszztse",(0x5a),6)) .. (Le[7]("fftAtRstsXssztqX",(0x5a),6)))]=_J5t;
StopTween(_G.Settings.Setting[((Le[7]("zWVReGezVb",(0xf8),6)) .. (Le[7]("VGVtAGAeVt",(0xf8),6)) .. (Le[7]("VVeDVseRAD",(0xf8),6)) .. (Le[7]("AVAs",(0xf8),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Le[7]("WXYzWWsXGDtYscsVqf",(0xa4),2)) .. (Le[7]("WeWWfDfVtssXsVss",(0xa4),2)))]then
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((2<1));
else
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=(((2-1)==0x1));
end
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x66c3) end
HideDamageTextToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("RAVbeYWc",(0x2e),6)) .. (Le[7]("AYRWVzAq",(0x2e),6)) .. (Le[7]("AGAeYeAt",(0x2e),6)) .. (Le[7]("RVXseAYz",(0x2e),6)) .. (Le[7]("AfAe",(0x2e),6))),
Value=_G.Settings.Setting[((Le[7]("qGVYYeAVWtXAAXzs",(0x85),3)) .. (Le[7]("RqtWWbcXsRcADXAf",(0x85),3)))],
Callback=function(_fs9z)
_G.Settings.Setting[((Le[7]("fRYtWbWWqesAfsfb",(0xd),4)) .. (Le[7]("WqYzWAqqtGfeWbfq",(0xd),4)))]=_fs9z;
StopTween(_G.Settings.Setting[((Le[7]("sDzYscGf",(0x52),1)) .. (Le[7]("DqtbsbGV",(0x52),1)) .. (Le[7]("fGzVsXeR",(0x52),1)) .. (Le[7]("zVzAzsqt",(0x52),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Setting[((Le[7]("RtGsbXzA",(0x8d),3)) .. (Le[7]("GtVsYGbq",(0x8d),3)) .. (Le[7]("fRqsRXAV",(0x8d),3)) .. (Le[7]("DftzWXXb",(0x8d),3)))]then
(game:GetService(((Le[7]("DAReYGYsYfYc",(0xa7),6)) .. (Le[7]("RbbzRRYXWWWG",(0xa7),6)) .. (Le[7]("RGRfRzWRWz",(0xa7),6))))).Assets.GUI.DamageCounter.Enabled=((0x0==0x1));
else
(game:GetService(((Le[7]("bVbDbWDtYb",(0xff),2)) .. (Le[7]("bRbzbbRGRA",(0xff),2)) .. (Le[7]("bfbcbfbsYA",(0xff),2)) .. (Le[7]("DtRc",(0xff),2))))).Assets.GUI.DamageCounter.Enabled=((1<2));
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x69bd) end
BlackScreenToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("fWzAXXsDGWec",(0x8e),6))),
Value=_G.Settings.Setting[((Le[7]("sDfWfefczeWWfWzAsqsYsRsb",(0x29),5)))],
Callback=function(ibC1)
_G.Settings.Setting[((Le[7]("AWbqAsAGRsfDDDYtWXtGfczV",(0xc9),1)))]=ibC1;
StopTween(_G.Settings.Setting[((Le[7]("DDYWYeYcteRWsWtAfqfYfRfb",(0x19),5)))]);
(getgenv()).SaveSetting();
end
});
if(((3199*2913+4)%46)==0x2d)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Le[7]("qbsczczezcVcGVqRzzGGGAGc",(0x45),4)))]then
(game:GetService(((Le[7]("fVYtWtYYfXWWWz",(0x10),4))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new((0x8*0x2+0x1e4),(0x30e-0x30e),(0xc*0x29+0x8),(0x4*0x7d+0x0));
else
(game:GetService(((Le[7]("qbqzqWcDGRctGY",(0x2d),6))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new((0x76-0x75),(0x2e-0x2e),(0x25*0xd+0x13),(0x523-0x32f));
end
end
end);
if(((3298*1352+2)%70)==0xa)then end
WhiteScreenToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("DtsqfGRstbzs",(0x70),4))),
Value=_G.Settings.Setting[((Le[7]("RctqfcsYzVYVcVqRczXecAeD",(0x2d),1)))],
Callback=function(nsz)
_G.Settings.Setting[((Le[7]("GtbqqbeWRGsbzzbsGVsDczYG",(0x2b),3)))]=nsz;
StopTween(_G.Settings.Setting[((Le[7]("btDtRVDsYVWWzeWbYzfGfRsG",(0xc0),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Le[7]("GsGscbXtXbXqqAeVAfAYbcAY",(0xe4),6)))]then
(game:GetService(((Le[7]("fDfztszVzRzesfGqcqqA",(0x43),6))))):Set3dRenderingEnabled((((0x1-0x1)==0x2)));
else
(game:GetService(((Le[7]("RARtYffcfbfXWYtssstV",(0x75),6))))):Set3dRenderingEnabled(((1<2)));
end
end
end);
MasterySettingsSection=orTAr.SettingsTab:Section({
Title=((Le[7]("DRYGtVWVYtzqYWRYqfsYsbce",(0xb9),6))),
TextXAlignment=((Le[7]("cqsWseGt",(0x26),3)))
});
if(((179*1566+3)%16)>=0x10)then end
MasteryHealthSlider=orTAr.SettingsTab:Slider({
Title=((Le[7]("fefRVGVcYtVtbbfbDGYstsYfRezY",(0xe2),6))),
Step=(0x33f-0x33e),
Value={
Min=((1+0x23d)-0x23d),
Max=(0x216-0x1b2),
Default=_G.Settings.Setting[((Le[7]("RGWDYeYbWeWzWXsbDfYVtztbfftt",(0x90),5)))]
},
Callback=function(vGmC)
_G.Settings.Setting[((Le[7]("VbYttecYXXqYWebbcsAVGfWXWWqc",(0x29),3)))]=vGmC;
end
});
if(((1367*3670+5)%50)==0x22)then end
DevilFruitParagraph=orTAr.SettingsTab:Paragraph({
Title=((Le[7]("eWcYRDXRVfWGbcDWfWDWRAsb",(0xf6),6)))
});
MasteryFruitSkillZToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("ccRVbsDfVttYVRRs",(0xf),3))),
Value=((0x0==0x0)),
Callback=function(TG9h)
_G.Settings.Setting[((Le[7]("qqGcqtGbVY",(0x68),2)) .. (Le[7]("qqqDcGXfbq",(0x68),2)) .. (Le[7]("cGeWqRGbcW",(0x68),2)) .. (Le[7]("eVqzGAcqce",(0x68),2)) .. (Le[7]("XA",(0x68),2)))]=TG9h;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x7f58) end
MasteryFruitSkillXToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("RWzfqWYDGcttbzVf",(0x7d),4))),
Value=((0x0==0x0)),
Callback=function(Abbo)
_G.Settings.Setting[((Le[7]("fAqGGXXqXD",(0x72),1)) .. (Le[7]("YqXsqbcYXD",(0x72),1)) .. (Le[7]("seqGGzbRGz",(0x72),1)) .. (Le[7]("sWGYqYXeAf",(0x72),1)) .. (Le[7]("tD",(0x72),1)))]=Abbo;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillCToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("AAzbzYRzzbffVscD",(0xbe),5))),
Value=(((0x1+0x0)==0x1)),
Callback=function(iid7g)
_G.Settings.Setting[((Le[7]("befttXDYWc",(0x29),3)) .. (Le[7]("beAfRcbRtV",(0x29),3)) .. (Le[7]("qbeRGXDYDq",(0x29),3)) .. (Le[7]("XqRtVcXWAq",(0x29),3)) .. (Le[7]("sc",(0x29),3)))]=iid7g;
(getgenv()).SaveSetting();
end
});
if(((514*3211+4)%54)==0x6)then end
MasteryFruitSkillVToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("GtbsDtcYRVezqGtq",(0xff),4))),
Value=_G.Settings.Setting[((Le[7]("YscYteVGGDVXzGWtzbXcss",(0x75),3)) .. (Le[7]("qDsqRGqYtbqqGsYcDcYt",(0x75),3)))],
Callback=function(_ENiox)
_G.Settings.Setting[((Le[7]("sWtcsAszqtVfGc",(0x45),1)) .. (Le[7]("fftXsbsXqWGebz",(0x45),1)) .. (Le[7]("zsfWzYsYGeVfqR",(0x45),1)))]=_ENiox;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillFToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("qqARAqXeeRAYzVRb",(0xb),5))),
Value=_G.Settings.Setting[((Le[7]("fbqAGcXXXRAq",(0x71),1)) .. (Le[7]("ffGeGVcscDXc",(0x71),1)) .. (Le[7]("zDeVXVXGcVcf",(0x71),1)) .. (Le[7]("steVcG",(0x71),1)))],
Callback=function(_Zp95N)
_G.Settings.Setting[((Le[7]("WYDWDXRYDV",(0x80),5)) .. (Le[7]("tfWVRbDqDV",(0x80),5)) .. (Le[7]("RRDWDztXYX",(0x80),5)) .. (Le[7]("RbRqRYRztq",(0x80),5)) .. (Le[7]("WY",(0x80),5)))]=_Zp95N;
(getgenv()).SaveSetting();
end
});
if(((1934*1006+2)%49)==0x5)then end
GunSkillParagraph=orTAr.SettingsTab:Paragraph({
Title=((Le[7]("sYWRcbfDtWVqGXqseWcDcebA",(0x67),6)))
});
MasteryGunSkillZToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("tDctqVWbWGsbXbcG",(0xb0),3))),
Value=((1<2)),
Callback=function(muGn4)
_G.Settings.Setting[((Le[7]("AWfctcYt",(0x91),6)) .. (Le[7]("WzfbWsWX",(0x91),6)) .. (Le[7]("AWftfzfW",(0x91),6)) .. (Le[7]("WbWtfDWR",(0x91),6)) .. (Le[7]("Ysbttc",(0x91),6)))]=muGn4;
(getgenv()).SaveSetting();
end
});
MasteryGunSkillXToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("zDDtVVRbXGfbbbDG",(0x10),3))),
Value=(((2-1)==0x1)),
Callback=function(ZrW1)
_G.Settings.Setting[((Le[7]("AsVeeGYVbfAtAqAVbDbq",(0xb1),4)) .. (Le[7]("XfRYAfeRAqAcAbWDDe",(0xb1),4)))]=ZrW1;
(getgenv()).SaveSetting();
end
});
if(((2115*3779+3)%18)==0x2)then end
OthersSettingsSection=orTAr.SettingsTab:Section({
Title=((Le[7]("eeWYDsAeRXWtbqYzYVDqYzfX",(0x36),4))),
TextXAlignment=((Le[7]("bfVYVWfY",(0xf1),3)))
});
if Le[6](Le[10][4])~=1624958794 then error(0xa0fb) end
AutoSetSpawnPointToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("qAXRGRGceeGsqRAtXWcGDW",(0x54),6)) .. (Le[7]("qWttVWqfqYAAVcGDbzeG",(0x54),6))),
Value=_G.Settings.Setting[((Le[7]("tzsssfzYWctfsR",(0x2f),5)) .. (Le[7]("sYWWfWsezXzDsc",(0x2f),5)) .. (Le[7]("WsfWzbzfzfzW",(0x2f),5)))],
Callback=function(Q29)
_G.Settings.Setting[((Le[7]("ttYsWVWs",(0x1a),4)) .. (Le[7]("zstqfXWR",(0x1a),4)) .. (Le[7]("zstqWDff",(0x1a),4)) .. (Le[7]("YbWeqDtt",(0x1a),4)) .. (Le[7]("YzWYWYWR",(0x1a),4)))]=Q29;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x3cae) end
spawn(function()
while wait()do
if _G.Settings.Setting[((Le[7]("fGRbzVssseWWGXcGcWqq",(0x38),6)) .. (Le[7]("scsesRzDscWWGccVGbcz",(0x38),6)))]then
pcall(function()
(game:GetService(((Le[7]("sAzXzGsb",(0x62),6)) .. (Le[7]("sssVszzs",(0x62),6)) .. (Le[7]("sstAzqzY",(0x62),6)) .. (Le[7]("sGsVzsqV",(0x62),6)) .. (Le[7]("zY",(0x62),6))))).Remotes.CommF_:InvokeServer(((Le[7]("cAXXXzVqAAVzVtAYAcDAAfDcRW",(0xa),2))));
end);
end
end
end);
AutoObservationToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("ztctteqRXVsReDXRzzVAAWGbeRDXcR",(0xe7),2))),
Value=_G.Settings.Setting[((Le[7]("YbbDbsDD",(0xe4),4)) .. (Le[7]("fDRsRqDV",(0xe4),4)) .. (Le[7]("DXbWbfRA",(0xe4),4)) .. (Le[7]("bVDVDXDR",(0xe4),4)))],
Callback=function(OGy)
_G.Settings.Setting[((Le[7]("GGXAVcVA",(0xa2),1)) .. (Le[7]("bqqfeVeY",(0xa2),1)) .. (Le[7]("XeXGVqVD",(0xa2),1)) .. (Le[7]("cVcYeRVb",(0xa2),1)))]=OGy;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Le[7]("eeDWVXVeVWDA",(0x31),2)) .. (Le[7]("VXXeVqeVVtAe",(0x31),2)) .. (Le[7]("VVVYebeX",(0x31),2)))]then
if not(game:GetService(((Le[7]("teWYqsDVtDVzVG",(0xbb),3))))).LocalPlayer.PlayerGui.ScreenGui:FindFirstChild(((Le[7]("WbRARRRcRbYXDtDWDXDz",(0xff),5))))then
(game:GetService(((Le[7]("GzWWReqcfYtbcGAffbqXcz",(0xb5),3))))):CaptureController();
(game:GetService(((Le[7]("DfYqRRWsYsfqWXWWfVtVss",(0xb4),2))))):SetKeyDown(((Le[7]("GRtAGtcX",(0x45),4))));
wait();
(game:GetService(((Le[7]("YzGWceDceYbbbGYfRbsXez",(0xc5),3))))):SetKeyUp(((Le[7]("tGtWcAsb",(0x40),6))));
end
end
end
end);
if(((1816*3632+1)%72)==0xf)then end
AutoHakiToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("DDsstqRYzYsGYDsAzcWezzccfVcDqV",(0x6c),4))),
Value=_G.Settings.Setting[((Le[7]("XbqAqVqcVYczqeqYXb",(0x43),5)))],
Callback=function(YPE)
_G.Settings.Setting[((Le[7]("VcGXGRcXbbeVVqXWVc",(0x7f),4)))]=YPE;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0xc9cb) end
AutoRejoinToggle=orTAr.SettingsTab:Toggle({
Title=((Le[7]("YbtVqAWVWbccsYteXRqbsteb",(0x88),6))),
Value=_G.Settings.Setting[((Le[7]("zsfbtGzbYWcfGVqsXDcXeX",(0x33),1)))],
Callback=function(_Zhebi)
_G.Settings.Setting[((Le[7]("RWYcYqWsssRRYtYzYttAtc",(0x11),5)))]=_Zhebi;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xc9bd) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Le[7]("XRXtVfeqeVVYcGbRDbRGAA",(0xd2),6)))]then
game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(w76G)
if w76G.Name==((Le[7]("sszRqXqDqfXeGYcVcDczAX",(0x50),2)))and w76G:FindFirstChild(((Le[7]("qtzYzGzAqtqfGXXfGqcccW",(0x56),4))))and
w76G.MessageArea:FindFirstChild(((Le[7]("cWGXcAcDVDAWecbcAWRf",(0x84),1))))then
(game:GetService(((Le[7]("AeeRebAXetAXAeADDsDGbRbYDfRbRY",(0xb5),4))))):Teleport(game.PlaceId);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Le[7]("XWqfGcGfbqVtXRXVXW",(0x78),4)))]then
if not game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("XqqYctGXXGVVVe",(0x7a),1))))then
(game:GetService(((Le[7]("czXWVDVAXf",(0xd),6)) .. (Le[7]("cYXVVfVcVt",(0xd),6)) .. (Le[7]("cbVGVbeeXt",(0xd),6)) .. (Le[7]("VAeG",(0xd),6))))).Remotes.CommF_:InvokeServer(((Le[7]("GtDbccGs",(0xc5),3))));
end
end
end
end);
GunSwordSection=orTAr.ItemsTab:Section({
Title=((Le[7]("GXGGfAGsqXts",(0x36),2))),
TextXAlignment=((Le[7]("YWWzYWWV",(0xb),1)))
});
AutoSecondSeaToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("tVtWGefVzWcszWsAVYGDzsAD",(0x77),6))),
Desc=((Le[7]("sVstfXXqzztYGtXqssGtesqqVeAbGD",(0xfb),2))),
Value=_G.Settings.Items[((Le[7]("GeGGWsfteeWGAtsRbeecYRGRbVcqYz",(0x44),3)))],
Callback=function(gO3N)
_G.Settings.Items[((Le[7]("sXWVWYfVGDsYttsVttsXzcXWqtqqqR",(0x20),4)))]=gO3N;
StopTween(_G.Settings.Items[((Le[7]("XcXeVsDDVWVDVsAGAAbzWRbGbXbRWV",(0x3),2)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x6f86) end
AutoThirdSeaToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("DDAzGWcsbfbAzXGcYeRAqeXq",(0x41),3))),
Desc=((Le[7]("fYYtWzsqbDeXqVVDAzesGbcfbeXXfs",(0xc3),1))),
Value=_G.Settings.Items[((Le[7]("AYbbAsVVRGYDYDWqYebYtcsqsYWz",(0x79),6)))],
Callback=function(_FiPXO)
_G.Settings.Items[((Le[7]("DcfXttzXYztAGtqGcRcYAGAbVcbW",(0x2f),1)))]=_FiPXO;
StopTween(_G.Settings.Items[((Le[7]("szVDbAAYfWReVGbYAVVVRttbscfs",(0x25),3)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("sGsDsszDWVfesAsczYsGYccfGRGD",(0xae),5)))]then
pcall(function()
if(game:GetService(((Le[7]("XqXGXWcsXGcXXt",(0x4e),5))))).LocalPlayer.Data.Level.Value>=(0x8b4-0x2d8)and World2 then
if(game:GetService(((Le[7]("ccqeteWbte",(0xf),3)) .. (Le[7]("zcReRezbfA",(0xf),3)) .. (Le[7]("YcsVcVYAfe",(0xf),3)) .. (Le[7]("WbDA",(0xf),3))))).Remotes.CommF_:InvokeServer(((Le[7]("esWGzesbYWqfXqXGGAeRttzztqVb",(0x1d),3))),((Le[7]("fftstVsDsAzAGW",(0x96),2))))==
(0xc7-0xc7)then
TweenPlayer(CFrame.new(-(1926.3221435547+0x1-0x1),(12.819851875305+0x0),(1738.3092041016+0x1-0x1)));
if((CFrame.new((-(1926.3221435547+0x0)),(12.819851875305*1.0),(1738.3092041016+0x1-0x1))).Position-
(game:GetService(((Le[7]("sXfYzDzeGYqqGA",(0x3f),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x6*0x1+0x4)then
wait((1.5+0x1-0x1));
(game:GetService(((Le[7]("RsVqeqWXecfeVetbse",(0x3f),3)) .. (Le[7]("eGXqRXsXzeqeWVDA",(0x3f),3))))).Remotes.CommF_:InvokeServer(((Le[7]("tVtttDsssfztqRzqGtcecqXRGsXq",(0x21),6))),((Le[7]("DXtGfqzXsX",(0x31),1))));
end
wait((1.8+0x1-0x1));
if(game:GetService(((Le[7]("zGzDzzGbcXcVXVXYcW",(0x23),6))))).Enemies:FindFirstChild(((Le[7]("eAbqAWbsDcDGRWRtYz",(0xba),6))))then
for _FtO,_Z1d in pairs((game:GetService(((Le[7]("zGfftczAsRsbzezcsW",(0x2b),5))))).Enemies:GetChildren())do
if _Z1d.Name==((Le[7]("fcfYsAtAGeqGqAcbcR",(0x42),1)))then
OldCFrameThird=_Z1d.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Le[7]("sGXtfRtVcqqtRYseqqDs",(0x54),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("YqYAYffcfetYGDtWsGtRzGzAzAqVGt",(0x88),2)))]);
TweenPlayer(_Z1d.HumanoidRootPart.CFrame*Pos);
_Z1d.HumanoidRootPart.CFrame=OldCFrameThird;
_Z1d.HumanoidRootPart.Size=Vector3.new((0x85-0x84),((1+0x2c8)-0x2c8),(0xca-0xc9));
_Z1d.Humanoid.WalkSpeed=(0x0-0x0);
Attack();
(game:GetService(((Le[7]("bqbqbDRbDbDcWeWXtz",(0xd0),1)) .. (Le[7]("VAVAbfRVRfDqWXYc",(0xd0),1))))).Remotes.CommF_:InvokeServer(((Le[7]("XeXDcfVbVRAXebbGef",(0xef),6))));
until _G.Settings.Items[((Le[7]("bztqRAfcRWttDGWcGVAfbtszRczA",(0x1d),3)))]==((not(0x0==0x0)))or _Z1d.Humanoid.Health<=(0x14c-0x14c)or
(not _Z1d.Parent);
end
end
elseif not(game:GetService(((Le[7]("cXGRzzYVAYYGzAbtXq",(0xba),3))))).Enemies:FindFirstChild(((Le[7]("sGzWzAqRqtqfcAcDXY",(0x2f),6))))and
((CFrame.new((-(26880.93359375+0x1-0x1)),(22.848554611206*1.0),(473.18951416016*1.0))).Position-
(game:GetService(((Le[7]("VbAARfDRDAYVWY",(0xdb),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x453-0x6b)then
TweenPlayer(CFrame.new(-(26880.93359375+0x1-0x1),(22.848554611206*1.0),(473.18951416016+0x1-0x1)));
end
end
end
end);
end
end
end);
if(((1190*3272+5)%12)==0xb)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("RtYYYGbbfVtbsGtssRsqWAqsGfcAzW",(0x3d),6)))]and World1 then
pcall(function()
local U7N7i=(game:GetService(((Le[7]("zqzGzWsszGsXzt",(0x2e),5))))).LocalPlayer.Data.Level.Value;
if U7N7i>=(0x396c-0x36b0)and World1 then
if(game:GetService(((Le[7]("GqztzzqWqDGqcVcbcY",(0x63),4))))).Map.Ice.Door.CanCollide==(((0x1-0x1)==0x2))and
(game:GetService(((Le[7]("eXAsDfRqDWDeRXDfDR",(0xfc),5))))).Map.Ice.Door.Transparency==(0x1c8-0x1c7)then
local eayX=CFrame.new((4849.29883+0x0),(5.65138149+0x0),(719.611877+0x1-0x1));
repeat
TweenPlayer(eayX);
wait();
until(eayX.Position-
(game:GetService(((Le[7]("bAVzVGAVbzAeAb",(0xeb),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((3+0x95)-0x95)or
_G.Settings.Items[((Le[7]("VWeDVzcebcDeDzDfRbDsAVWffYtVYR",(0x8f),6)))]==((not(0x0==0x0)));
wait((1.1+0x0));
(game:GetService(((Le[7]("eqYtGbsXbz",(0xa5),3)) .. (Le[7]("DqXtebYXAf",(0xa5),3)) .. (Le[7]("tqVfsAzcAz",(0xa5),3)) .. (Le[7]("sXcf",(0xa5),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WeDfRsReRYYq",(0xf5),4)) .. (Le[7]("DYDWYcWbRDYt",(0xf5),4)) .. (Le[7]("DADYWXRARsYW",(0xf5),4)) .. (Le[7]("DbRRRqRe",(0xf5),4))),
((Le[7]("XfXcVAVceYezebAtRe",(0x1f),2))));
wait((0.5*1.0));
EquipWeapon(((Le[7]("sYtefA",(0x31),4))));
repeat
TweenPlayer(CFrame.new((1347.7124*1.0),(37.3751602*1.0),-(1325.6488+0x0)));
wait();
until(Vector3.new((1347.7124*1.0),(37.3751602*1.0),(-(1325.6488*1.0)))-
(game:GetService(((Le[7]("WYfctAfRsDsVqb",(0xa1),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xcf-0xcc)or
_G.Settings.Items[((Le[7]("RAAbAtbbfWRtRqRbRqRAYessfqWXWf",(0xd3),4)))]==((0x0==0x1));
wait((0.5+0x1-0x1));
elseif(game:GetService(((Le[7]("XXcqcccscWXXVbVYVt",(0x86),4))))).Map.Ice.Door.CanCollide==((not(0x0==0x0)))and
(game:GetService(((Le[7]("zfYGRcbAARztGztXAb",(0xed),3))))).Map.Ice.Door.Transparency==((1+0x2b4)-0x2b4)then
if(game:GetService(((Le[7]("RXYsfftqfWfetXfffR",(0x1c),5))))).Enemies:FindFirstChild(((Le[7]("XYzXsRcGbAfzAAeRGcGWDc",(0xe9),3))))then
for p41Ah,QzU in pairs((game:GetService(((Le[7]("VqctczXWXDVqeVebeY",(0x93),4))))).Enemies:GetChildren())do
if QzU.Name==((Le[7]("qcVXfGsGtstzXsWRGYsWzY",(0x91),3)))then
if not QzU.Humanoid.Health<=(0x140-0x140)then
if QzU:FindFirstChild(((Le[7]("eGAccbVDRtWsGcYA",(0xdd),3))))and QzU:FindFirstChild(((Le[7]("RGAYtbYqbtVAsces",(0x25),3)) .. (Le[7]("RqtWXbVXcfAAVXzz",(0x25),3))))and
QzU.Humanoid.Health>(0x82-0x82)then
OldCFrameSecond=QzU.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Le[7]("VVVtVsVDeXAbDqAfAfRA",(0x10),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("XAXfVceDeWbqYsbGbbAzDbDfDfRYWX",(0xf2),2)))]);
QzU.Humanoid.WalkSpeed=(0x2f4-0x2f4);
QzU.HumanoidRootPart.Size=Vector3.new((0x219-0x218),(0x1b1-0x1b0),(0xfc-0xfb));
QzU.HumanoidRootPart.CFrame=OldCFrameSecond;
TweenPlayer(QzU.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("RbWffDfqDcfAstGDqGqzXqAbARVDVG",(0x1c),1)))]or(not QzU.Parent)or
QzU.Humanoid.Health<=((0+0x316)-0x316);
end
else
(game:GetService(((Le[7]("cDbqsARzzVtttXtWAX",(0xb9),3)) .. (Le[7]("AGDAWzVestRXWDqq",(0xb9),3))))).Remotes.CommF_:InvokeServer(
((Le[7]("GezfGcqcGDGAVXGYcfcXcDcsXAXbVs",(0x65),4))));
end
end
end
elseif(game:GetService(((Le[7]("bzVGccReVV",(0x9e),3)) .. (Le[7]("YztGActeeb",(0x9e),3)) .. (Le[7]("zzYqtXDVeV",(0x9e),3)) .. (Le[7]("ReGb",(0x9e),3))))):FindFirstChild(((Le[7]("tVzXsAeAcDXDcccWVbVRbb",(0x55),1))))then
TweenPlayer(
((game:GetService(((Le[7]("RebRzzzG",(0x2b),3)) .. (Le[7]("GVADRzVc",(0x2b),3)) .. (Le[7]("GVVWszDc",(0x2b),3)) .. (Le[7]("ceADDscc",(0x2b),3)) .. (Le[7]("Dc",(0x2b),3))))):FindFirstChild(((Le[7]("eDAYAqbqbXDXYtteRbYqfG",(0xee),2))))).HumanoidRootPart
.CFrame*CFrame.new((0x3*0x1+0x2),(0x104-0xfa),((7+0x223)-0x223)));
end
end
end
end);
end
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x4737) end
GunSwordSection=orTAr.ItemsTab:Section({
Title=((Le[7]("RYWtbsttfzRqsRzGYDztGVWt",(0x55),2))),
TextXAlignment=((Le[7]("RARGRRDR",(0xba),6)))
});
AutoSuperHumanToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("bRqXttDztbzDYWDqYfzDWeWDGXAXAD",(0x61),1))),
Value=_G.Settings.Items[((Le[7]("esAqDRfXbWbtDXWs",(0xf9),2)) .. (Le[7]("AqbVAzAsYctGDARY",(0xf9),2)))],
Callback=function(jlR)
_G.Settings.Items[((Le[7]("RcAXARbXfbRRbfDA",(0xcf),4)) .. (Le[7]("AsAAWtRYbcbzRqDD",(0xcf),4)))]=jlR;
StopTween(_G.Settings.Items[((Le[7]("szztqbtf",(0x5c),6)) .. (Le[7]("zqzsseWW",(0x5c),6)) .. (Le[7]("fDYRqVqq",(0x5c),6)) .. (Le[7]("sssYzzGq",(0x5c),6)))]);
(getgenv()).SaveSetting();
end
});
AutoDeathStepToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("VtWXReezWzYAAYRtffbYsXtczWVV",(0x31),4))),
Value=_G.Settings.Items[((Le[7]("GWGRXGGRszVqeeVWeDVqcebtDWReAY",(0xce),6)))],
Callback=function(_WGB4I)
_G.Settings.Items[((Le[7]("fqtcfYzccfsWsAqqqXcWeAqsGqGAeG",(0x66),2)))]=_WGB4I;
StopTween(_G.Settings.Items[((Le[7]("GzRbctcAWssXVRYGXAVtWqYtVXzYVc",(0xa9),3)))]);
(getgenv()).SaveSetting();
end
});
AutoSharkmanKarateToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("ezctXbbeqR",(0x3b),1)) .. (Le[7]("GzVXcfcfAb",(0x3b),1)) .. (Le[7]("qtGqbWGWXq",(0x3b),1)) .. (Le[7]("fGRD",(0x3b),1))),
Value=_G.Settings.Items[((Le[7]("AXbGbWeq",(0xe8),6)) .. (Le[7]("AbAAVfcz",(0xe8),6)) .. (Le[7]("AcesbXbb",(0xe8),6)) .. (Le[7]("AAeseGcz",(0xe8),6)) .. (Le[7]("AcbYbq",(0xe8),6)))],
Callback=function(hxp5)
_G.Settings.Items[((Le[7]("VcGXGRcXbbeAXDXXVXVX",(0x7f),4)) .. (Le[7]("ccGYAtVbXAcYVqXcVA",(0x7f),4)))]=hxp5;
StopTween(_G.Settings.Items[((Le[7]("XqcGsAbeAeRAbV",(0x9f),3)) .. (Le[7]("GcVbqcRezVVbeb",(0x9f),3)) .. (Le[7]("WcfVXVsAbA",(0x9f),3)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x66f3) end
AutoElectricClawToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("btqztGDWsWzfYqYsRDfARDWeDzts",(0x5d),1))),
Value=_G.Settings.Items[((Le[7]("WWDcDqRs",(0x1),5)) .. (Le[7]("tYWcRDRV",(0x1),5)) .. (Le[7]("RRDXDARD",(0x1),5)) .. (Le[7]("RRtbWbRt",(0x1),5)) .. (Le[7]("RWDq",(0x1),5)))],
Callback=function(_xoYo)
_G.Settings.Items[((Le[7]("qtqzGeeq",(0x67),2)) .. (Le[7]("GbGbVebG",(0x67),2)) .. (Le[7]("GXGGGAcs",(0x67),2)) .. (Le[7]("GqVqAYcs",(0x67),2)) .. (Le[7]("GXXq",(0x67),2)))]=_xoYo;
StopTween(_G.Settings.Items[((Le[7]("RGbefttWseWY",(0x7e),6)) .. (Le[7]("WefbtcfYtese",(0x7e),6)) .. (Le[7]("fXWAfYYYRqtf",(0x7e),6)))]);
(getgenv()).SaveSetting();
end
});
AutoDragonTalonToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("YGWWDefbRzYqGceqbDXcVfqRtWRc",(0xa9),1))),
Value=_G.Settings.Items[((Le[7]("cczXzRqXebXD",(0x5f),4)) .. (Le[7]("zGqbqAqXqRef",(0x5f),4)) .. (Le[7]("qzqbqGqXqR",(0x5f),4)))],
Callback=function(FbUs)
_G.Settings.Items[((Le[7]("ceGVcYXV",(0xcc),5)) .. (Le[7]("VVcecfXY",(0xcc),5)) .. (Le[7]("qXqsXqbW",(0xcc),5)) .. (Le[7]("XqqqXcXV",(0xcc),5)) .. (Le[7]("qY",(0xcc),5)))]=FbUs;
StopTween(_G.Settings.Items[((Le[7]("XVXAXfbb",(0x40),2)) .. (Le[7]("VcXDAtRD",(0x40),2)) .. (Le[7]("DXXfVceG",(0x40),2)) .. (Le[7]("XVXseqAV",(0x40),2)) .. (Le[7]("VY",(0x40),2)))]);
(getgenv()).SaveSetting();
end
});
AutoGodHumanToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("WetbsRtXYXWVsDYbAWqfAGbVcbXzGV",(0x95),1))),
Value=_G.Settings.Items[((Le[7]("fezVqYGVeDXcGtqWVfcGGXqsqGXX",(0xbc),5)))],
Callback=function(Rdoi)
_G.Settings.Items[((Le[7]("ezXqXAVqRVbcVzezYDDeetAYbWbX",(0x9c),4)))]=Rdoi;
StopTween(_G.Settings.Items[((Le[7]("YtRfRcDffqRYWeWXzVRRWWYAYRYW",(0x88),5)))]);
(getgenv()).SaveSetting();
end
});
if(((1686*2157+4)%66)==0x26)then end
spawn(function()
while task.wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("GccAcGcqeVDXVAVcbGRzebeRezRY",(0x1d),2)))]then
pcall(function()
if(game:GetService(((Le[7]("ADeReXeAVReWee",(0xe2),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("bqeXetAtAebVAfbRDYDc",(0xbf),4))))or
(game:GetService(((Le[7]("tbcsAVffRcAWtX",(0x29),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("sWfstDsDsqszsbzVqezt",(0x3a),4))))or
(game:GetService(((Le[7]("GXeYVDAeAYbqDA",(0xaf),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("qcqRzRtAcYcWXcVAce",(0x14),6))))or
(game:GetService(((Le[7]("AzbbbXRqDGReDc",(0xc5),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("bYbGDAezfsYeWDqzfq",(0x1b),3))))or
(game:GetService(((Le[7]("YsRtDeYsYzfzfX",(0xf4),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("qYcVRqqRYXDqcffAAXts",(0x65),3))))or
(game:GetService(((Le[7]("sbfAzfsRsAqVGY",(0x3b),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("VADccqfzDzYAzVeqDzcD",(0x93),3))))or
(game:GetService(((Le[7]("DVDfYqRXWcYstG",(0xd7),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("eAAVbRAzARAqRqtWWXRVDqDsRDDf",(0x76),5))))or
(game:GetService(((Le[7]("fbDsXVDffcVWVX",(0xb9),3))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eYbqAebWbtAfAVcbVzAqDfRYDfRq",(0x70),5))))or
(game:GetService(((Le[7]("btDYVAsVfqzzRR",(0x63),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("cbGbcXGbcXcAXbczDcefVWXzeeVbeW",(0x76),4))))or
(game:GetService(((Le[7]("cfXVXqVtXsecXz",(0x8),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("GDXqcAVqXDcWqRAqefbGbDDDDqRqDV",(0xc6),6))))or
(game:GetService(((Le[7]("efAVbDAWDYDAYR",(0xff),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("bGetVWVDefebVt",(0x64),5))))or
(game:GetService(((Le[7]("qzXscVVGVsAfAc",(0x93),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("zsWsAtDtGYGWXY",(0x91),3))))or
(game:GetService(((Le[7]("GtqAGAqXGfGVGD",(0x69),4))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("VzVtWDRefAtGRfqYGbVefqbzDD",(0x23),3))))or
(game:GetService(((Le[7]("YcDXDtRqDXRGRX",(0x85),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("DbAtfqYeGsRGYVRYqzseqDczcq",(0x8b),3))))or
(game:GetService(((Le[7]("VseAecAzAqbVAG",(0xe6),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("eVbGRbDsWXYGsczAfVzYzR",(0xe2),1))))or
(game:GetService(((Le[7]("qAXzXGXVczXeXb",(0x53),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("fszesesAGGGeeDXAGsqsGW",(0x39),5))))or
(game:GetService(((Le[7]("cWXXVbXYeReebD",(0x30),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WYRGYbYAYXYRzfftfeWzfGfb",(0xfa),4))))or
(game:GetService(((Le[7]("GWcADqXfRARXcz",(0xd5),3))))).LocalPlayer.Character:FindFirstChild(((Le[7]("scsDzcqVGDeXqfGccGcscVeR",(0x5b),2))))or
(game:GetService(((Le[7]("GYqXGXqqGRGGGe",(0x66),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("RtbYDYDWDXRqYGRR",(0xe0),4))))or
(game:GetService(((Le[7]("VAbzbGbVAzbebb",(0x73),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WRqeGGcfYRYeAGXz",(0xb4),3))))then
if(game:GetService(((Le[7]("AbeReXef",(0xb5),4)) .. (Le[7]("eqeWAceV",(0xb5),4)) .. (Le[7]("eVeYbqeV",(0xb5),4)) .. (Le[7]("VYVfAcAG",(0xb5),4)) .. (Le[7]("eV",(0xb5),4))))).Remotes.CommF_:InvokeServer(((Le[7]("RcAVAeRqbXbtDtDeRVDfRRYYYc",(0xd0),4))),((0x0==0x0)))==(0x23b-0x23a)then
if(game:GetService(((Le[7]("AWbXAzDfbtRGbs",(0xc9),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("fAztqWqWGXXfXcebVfVs",(0x5d),1))))and
((game:GetService(((Le[7]("ADRDVRsDfRzRRY",(0x60),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("YeRzGRVcttDAWGcYcVDf",(0x46),3))))).Level.Value>=
(0x26b-0xdb)or(game:GetService(((Le[7]("tDGbqzGDXGXeVR",(0x6a),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("qGXYXfcfXVcWXeeqeWeR",(0xd5),5))))and
((game:GetService(((Le[7]("sbtqsqftsAtssc",(0x33),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("czGYGcXqXYeXeWVfbeAR",(0x76),1))))).Level
.Value>=((400+0x269)-0x269)then
(game:GetService(((Le[7]("bYbsbsAtRt",(0xca),1)) .. (Le[7]("VWbYbYAVRq",(0xca),1)) .. (Le[7]("bWAzAGbXRe",(0xca),1)) .. (Le[7]("Vzbs",(0xca),1))))).Remotes.CommF_:InvokeServer(((Le[7]("qscqGDVqXcctVbVYbcVVVzDR",(0x2d),2))));
end
else
SiK:Notify({
Title=((Le[7]("scsDzezGqWGqGGGWGzGWcbVz",(0x5b),2))),
Content=((Le[7]("YVtsYqRAWctcqGWVfqsD",(0xc2),2)) .. (Le[7]("RqYVRzRsWcYzfXWzfG",(0xc2),2))),
Icon=((Le[7]("tetfsYzV",(0xa2),2))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((Le[7]("fzzezXGYqq",(0x55),1)) .. (Le[7]("zszGzbGXqt",(0x55),1)) .. (Le[7]("fssVsfqVqD",(0x55),1)) .. (Le[7]("zYze",(0x55),1))))).Remotes.CommF_:InvokeServer(((Le[7]("bbDRDGYRRWRAWqWXtWYtWDzc",(0xc4),2))),(((0x1+0x0)==0x1)))==(0xeb-0xea)then
if(game:GetService(((Le[7]("WeWttGfVsXtzqc",(0xa6),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("RAYDYqfDqcfGWftAtRqG",(0xb3),2))))and
((game:GetService(((Le[7]("qsXbXRcfXbXtXz",(0xcf),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("VVRDRWDXRftGWtRzDtRe",(0x7e),5))))).Level.Value>=
(0x38f-0x1ff)or(game:GetService(((Le[7]("DsWbWRYfWbWtWz",(0xf),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("qDsfzesbzDVeGbzWqzqR",(0x48),4))))and
((game:GetService(((Le[7]("scsYzszGGqqfcz",(0x79),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("fsXsVqRXVbAcfVXVRbcV",(0x9f),3))))).Level
.Value>=(0x2580-0x23f0)then
(game:GetService(((Le[7]("YeRbRGRY",(0xf3),4)) .. (Le[7]("DsRRYqRc",(0xf3),4)) .. (Le[7]("RcRDYsRc",(0xf3),4)) .. (Le[7]("DDDYYqRz",(0xf3),4)) .. (Le[7]("Rc",(0xf3),4))))).Remotes.CommF_:InvokeServer(((Le[7]("eAAVbbeD",(0xf4),5)) .. (Le[7]("bfbqbfAq",(0xf4),5)) .. (Le[7]("bRbqAqVq",(0xf4),5)) .. (Le[7]("beAXAzbz",(0xf4),5)) .. (Le[7]("bG",(0xf4),5))));
end
else
SiK:Notify({
Title=((Le[7]("fefztcsAtfsbzAzfqDGfcqqD",(0x3d),6))),
Content=((Le[7]("zAtYtYXXGqzfsf",(0x40),4)) .. (Le[7]("tzcRqYsszbsRzY",(0x40),4)) .. (Le[7]("cVzAtYsssD",(0x40),4))),
Icon=((Le[7]("XscYcseR",(0x96),1))),
Duration=(0xf-0xa)
});
end
if(game:GetService(((Le[7]("YGRXDtRARs",(0xef),4)) .. (Le[7]("RqRbDRRtYX",(0xef),4)) .. (Le[7]("YqDVDsRqYA",(0xef),4)) .. (Le[7]("DfRX",(0xef),4))))).Remotes.CommF_:InvokeServer(((Le[7]("tWWffbqG",(0xb5),2)) .. (Le[7]("fXfXtWtW",(0xb5),2)) .. (Le[7]("sXfbtWtA",(0xb5),2)) .. (Le[7]("WYtVfYsc",(0xb5),2)) .. (Le[7]("ts",(0xb5),2))),(((0x1+0x0)==0x1)))==
(0xe9-0xe8)then
if(game:GetService(((Le[7]("YRDqWsYWYqfYtD",(0xf9),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("zGzbztsWztzszGsXYYffsezXGzqzGt",(0xad),5))))and
((game:GetService(((Le[7]("WzWszfcftYGWsW",(0x11),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("VVXVVqXVVqVXeVVfRzbRADefbcAVbD",(0x93),4))))).Level
.Value>=(0x20d0-0x1f40)or
(game:GetService(((Le[7]("tGtRstsqzzzWGs",(0x8a),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eGfDqGWDXGGWXeeReGGRsGzDbGARVc",(0x88),3))))and
((game:GetService(((Le[7]("fbWqfqYtfAWsfc",(0x13),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("zsGAqfcAGsGGszVAVcebesAsAAbAAY",(0xe0),6))))).Level
.Value>=(0x1d*0xd+0x17)then
(game:GetService(((Le[7]("sXtefztD",(0x31),4)) .. (Le[7]("fftbtstq",(0x31),4)) .. (Le[7]("tqtAsftq",(0x31),4)) .. (Le[7]("fAfDtstt",(0x31),4)) .. (Le[7]("tq",(0x31),4))))).Remotes.CommF_:InvokeServer(((Le[7]("sGtVsDfDzGqqGcGtGecqXqGcVzeVcY",(0xf),6))));
end
else
SiK:Notify({
Title=((Le[7]("GAXYcAcAcYcqceccXVeVeeeR",(0xd2),5))),
Content=((Le[7]("RzYWfXDYte",(0x21),1)) .. (Le[7]("WqWctcDYfs",(0x21),1)) .. (Le[7]("WRYefefGzq",(0x21),1)) .. (Le[7]("WqYYRbsGzf",(0x21),1)) .. (Le[7]("YXYefXfz",(0x21),1))),
Icon=((Le[7]("eqVYVqVe",(0x65),5))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((Le[7]("AVVfAfAXAWRA",(0xbc),1)) .. (Le[7]("ebetbRAWeGDG",(0xbc),1)) .. (Le[7]("eReWbtADAb",(0xbc),1))))).Remotes.CommF_:InvokeServer(((Le[7]("YYfbfXzXtYtWtRtszAzWzWcRzfqbVG",(0x75),2))),(((2-1)==0x1)))==(0x29e-0x29d)then
if(game:GetService(((Le[7]("RDtbfztDzGzeqR",(0x2a),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("bbVXVRVYeceGVRbsXYeVbDbqbR",(0x65),5))))and
((game:GetService(((Le[7]("tqcDAGfDRGARtc",(0x28),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("YGbeXAVRqDYGWcRAbRztqscXcA",(0x8d),3))))).Level
.Value>=(0xbe*0x2+0x14)or
(game:GetService(((Le[7]("XXXYcDVeVYeqAA",(0x8f),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eDbebGYGfWDzRqDsRXYWWqWqts",(0xd5),2))))and
((game:GetService(((Le[7]("cGcRceVcXXVbXV",(0x13),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("sVWRqttXqGcRYtbqXVWRztqGWb",(0x1c),3))))).Level
.Value>=(0x12c0-0x1130)then
(game:GetService(((Le[7]("tDsczVstGbGDGRqGGb",(0xb9),5)) .. (Le[7]("sstVzqssqfGYGzGq",(0xb9),5))))).Remotes.CommF_:InvokeServer(((Le[7]("tfsssGtGsqsssWsAsDtbsGGGGeGR",(0x2f),5))));
end
else
SiK:Notify({
Title=((Le[7]("eWAeADbfbcbtDfRcRsWcWARs",(0xa7),6))),
Content=((Le[7]("zDcbtYsAqs",(0x9c),2)) .. (Le[7]("zWcbsRtzzW",(0x9c),2)) .. (Le[7]("fstXsWzqzq",(0x9c),2)) .. (Le[7]("tVqVcszczX",(0x9c),2)) .. (Le[7]("tszW",(0x9c),2))),
Icon=((Le[7]("AGXWqeDz",(0x56),3))),
Duration=((5+0x205)-0x205)
});
end
if(game:GetService(((Le[7]("bAbcbYRGRR",(0xce),1)) .. (Le[7]("VbbAbsRDRV",(0xce),1)) .. (Le[7]("bbAXAeDzRG",(0xce),1)) .. (Le[7]("VXbc",(0xce),1))))).Remotes.CommF_:InvokeServer(((Le[7]("XzqeGYGcXWetVDVtbWefRYDcDsWY",(0x75),1))),((not(0x1==0x0))))==(0x36d-0x36c)then
if(game:GetService(((Le[7]("ARbGAtDYbWDzbf",(0xcb),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WGGXWeGbfYGzVtfzWGVXfVXe",(0x8e),3))))and
((game:GetService(((Le[7]("fqsGsWzssGzXqt",(0xb6),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("sReezGttGYzGAGsttReezqcz",(0x94),3))))).Level
.Value>=(0x40f-0x27f)or
(game:GetService(((Le[7]("GVctezVcetVbVG",(0x5c),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("bfDADfDYDAeWWcWfWtfqtYWe",(0x86),6))))and
((game:GetService(((Le[7]("sszAqYztGfGDXW",(0x6d),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("feGAeWVfectAbbWDbttsYcqA",(0xbd),3))))).Level
.Value>=((400+0x83)-0x83)then
if string.find((game:GetService(((Le[7]("tDftfztXAb",(0xbd),3)) .. (Le[7]("qDetDzRXbV",(0xbd),3)) .. (Le[7]("eDcfXsfcbb",(0xbd),3)) .. (Le[7]("tXXV",(0xbd),3))))).Remotes.CommF_:InvokeServer(
((Le[7]("ADecetAAbGbzbqAqbzAsAc",(0xe9),5))),(((0x1+0x0)==0x1))),((Le[7]("GVcVcDXYGX",(0x26),6))))then
SiK:Notify({
Title=((Le[7]("cAqYGAXAXYXqXeXccVcVcecR",(0xca),5))),
Content=((Le[7]("WzDWYXsYze",(0x1),1)) .. (Le[7]("RqRcWcsYzD",(0x1),1)) .. (Le[7]("RzDWYcYtte",(0x1),1)) .. (Le[7]("tGYRWAWstD",(0x1),1)) .. (Le[7]("DXDtWAYA",(0x1),1))),
Icon=((Le[7]("YfYVtDfW",(0x24),1))),
Duration=(0x15a-0x155)
});
else
(game:GetService(((Le[7]("bqAcefAeAtbDbzbGDe",(0xbe),4)) .. (Le[7]("esbVeDAcAVbYbRDq",(0xbe),4))))).Remotes.CommF_:InvokeServer(((Le[7]("sDsDsRfVGRqtXVXYczeVVA",(0x48),1))));
end
end
else
SiK:Notify({
Title=((Le[7]("DVDYRbRXYtWcWXWtfGWtfRzG",(0xb9),2))),
Content=((Le[7]("AXVzAbcAWGDtYRWbsezftR",(0xc5),1)) .. (Le[7]("VfVbbfADtRWDWsWsYYtA",(0xc5),1))),
Icon=((Le[7]("RqRbYeYz",(0xe7),2))),
Duration=(0x2*0x2+0x1)
});
end
else
(game:GetService(((Le[7]("VfbVbVRW",(0xd4),1)) .. (Le[7]("bbbcAeDX",(0xd4),1)) .. (Le[7]("bWbeebDX",(0xd4),1)) .. (Le[7]("bGAXAeRq",(0xd4),1)) .. (Le[7]("bW",(0xd4),1))))).Remotes.CommF_:InvokeServer(((Le[7]("WVDADbWcReRzYzYbWAYsWWfffV",(0xf2),4))));
end
end);
end
end
end);
if(((2729*3522+4)%36)==0x23)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("RVWtfzfGDGtqzeGWqY",(0x1d),1)) .. (Le[7]("WYYARWzYfqzDsDGV",(0x1d),1)))]then
if(game:GetService(((Le[7]("WsfAfctztqsVtG",(0x76),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("DcbeDRARVzYAWqWGWVfsYR",(0x92),6))))or
(game:GetService(((Le[7]("zGYcGcRVtVVbVe",(0xbf),3))))).LocalPlayer.Character:FindFirstChild(((Le[7]("XYctVGcGqbesADARAfDAAG",(0xda),6))))or
(game:GetService(((Le[7]("AzeDADeeAsAAAY",(0xbb),4))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("bqVXVzVfVbVWqcVWbtbebRbt",(0xe4),5))))or
(game:GetService(((Le[7]("eDAqbVAbDADcYe",(0x3),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("DDezbebVbGbbfYRWRXDtDzRe",(0xc8),4))))then
if(game:GetService(((Le[7]("tfGXGXGfXtXRVt",(0x66),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("cVczXWXqXWXzAsqDcVcVXe",(0xce),5))))and
((game:GetService(((Le[7]("zAXVXXcqGzRtYD",(0x52),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("RsRGYeDeAWfcfffttqsYfe",(0x76),6))))).Level.Value>=(0x2a6-0x116)then
(game:GetService(((Le[7]("YVRADqDGDXDVDeReWW",(0x3),5)) .. (Le[7]("RcYqDVDcRDDADXDV",(0x3),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fDzcztfeqfGYGzGYGfXWqtqeqRqt",(0x39),5))));
_G.Settings.Main[((Le[7]("GGqVqcqsGeqRGtcXAfXYXGXYXqXAXf",(0x60),4)))]=((Le[7]("zVzYqVGAcYAeGscVXXVqXAAW",(0x49),2)));
end
if(game:GetService(((Le[7]("AYeWeeVDVWeReW",(0xe1),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("DGeDAsAtAYbqfXYeDGRGDq",(0xc1),4))))and
((game:GetService(((Le[7]("cDqbXzcDcGVeeR",(0x7a),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eYAXAeRqDeWXzqDqtYfDsW",(0xd4),1))))).Level.Value>=
(0x7d0-0x640)then
(game:GetService(((Le[7]("DcYDWYYWYtYctzfztt",(0x96),5)) .. (Le[7]("WVRsWsYDWAYqtRts",(0x96),5))))).Remotes.CommF_:InvokeServer(((Le[7]("DVWAWRzRfDtAtXtsfqzzfRfRftzG",(0x1b),5))));
_G.Settings.Main[((Le[7]("RYYqYAWfWztVGctetWtXsWzqzqzsGb",(0x8e),2)))]=((Le[7]("GYcVcYcDcVzReqeYeWesbDeX",(0xe8),6)));
end
if(game:GetService(((Le[7]("YzWbfWWstttRzf",(0xac),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("zstesWsYsbstVqcczsqszt",(0x3e),4))))and
((game:GetService(((Le[7]("qeqtcGGVXXczec",(0x56),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("sAqXzzczeRGcGDcbXVcYez",(0x55),2))))).Level.Value<=(0x3fb-0x26c)then
_G.Settings.Main[((Le[7]("tWfsfftDtztXsbstXAqVzWqVzYqqqA",(0x2a),4)))]=((Le[7]("WVsGstAWRGcGqteRbeWqDz",(0x34),3)));
end
else
(game:GetService(((Le[7]("fVzAsqsGsX",(0x33),5)) .. (Le[7]("zezcsVsDss",(0x33),5)) .. (Le[7]("fesbzzzzsW",(0x33),5)) .. (Le[7]("zGzA",(0x33),5))))).Remotes.CommF_:InvokeServer(((Le[7]("DsDfRWYVYqtG",(0xe5),2)) .. (Le[7]("DWYeRYRXYWYs",(0xe5),2)) .. (Le[7]("RYRXYWRf",(0xe5),2))),((Le[7]("fAzYsGeAbWcsAeeDYsDq",(0x3b),3))),((Le[7]("GG",(0xcd),3))));
end
end
end
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("GbXfVDVqqceXAGDDDADf",(0x9c),1)) .. (Le[7]("XbcbGfAVVXAbARDzDW",(0x9c),1)))]then
(game:GetService(((Le[7]("GtszqGGcXeRV",(0x4e),3)) .. (Le[7]("AfVfDGVXcVYb",(0x4e),3)) .. (Le[7]("czWGqXVVVb",(0x4e),3))))).Remotes.CommF_:InvokeServer(((Le[7]("eVAAARVWAXbVAfAf",(0x73),5)) .. (Le[7]("bbbteWAfbDAAbqAV",(0x73),5))));
if string.find((game:GetService(((Le[7]("VVbAAqAG",(0xf3),5)) .. (Le[7]("bzbqbGbR",(0xf3),5)) .. (Le[7]("bXbbVXbR",(0xf3),5)) .. (Le[7]("bRAGbGAY",(0xf3),5)) .. (Le[7]("bX",(0xf3),5))))).Remotes.CommF_:InvokeServer(((Le[7]("VfYGWXqbqDXsGzecYA",(0x7d),3)) .. (Le[7]("VGtXqbYRGtXfsXRV",(0x7d),3)))),
((Le[7]("XVXeeqeG",(0x3c),2))))then
if(game:GetService(((Le[7]("RVRfRDWeYAWYYb",(0xa0),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("XzXVcXqGefeDbqAAAe",(0xe9),6))))or
(game:GetService(((Le[7]("tVstGzqcGtqbqG",(0xbc),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("eXAqDYRsDYteWRDYRe",(0x7c),5))))then
TweenPlayer(CFrame.new(-(2604.6958*1.0),(239.432526*1.0),-(10315.1982+0x0),(0.0425701365+0x1-0x1),(0x0-0x0),-(0.999093413+0x0),((0+0xd)-0xd),(0x2a4-0x2a3),
(0xd6-0xd6),(0.999093413+0x1-0x1),(0x343-0x343),(0.0425701365*1.0)));
(game:GetService(((Le[7]("qVcfVfVX",(0x9c),1)) .. (Le[7]("XzcYeteW",(0x9c),1)) .. (Le[7]("XXctAzeW",(0x9c),1)) .. (Le[7]("XRXWetVD",(0x9c),1)) .. (Le[7]("XX",(0x9c),1))))).Remotes.CommF_:InvokeServer(((Le[7]("ceczXVGX",(0x8b),1)) .. (Le[7]("qzXWXzcW",(0x8b),1)) .. (Le[7]("qYXWcXqW",(0x8b),1)) .. (Le[7]("qAcDcfXV",(0x8b),1)) .. (Le[7]("qc",(0x8b),1))));
elseif(game:GetService(((Le[7]("AYVGVGAYAXDWRz",(0xb8),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("YRDWYAYqtAfzfzWVffGWGzqGcbcX",(0x3),1))))and
((game:GetService(((Le[7]("cYDfAzeqVXcebV",(0x8e),3))))).LocalPlayer.Character:FindFirstChild(((Le[7]("VbezeeAzAbeYXDDzDWYqYVWDWbRt",(0xa0),6))))).Level
.Value>=((400+0x7)-0x7)then
else
Ms=((Le[7]("bbbXDbDeDsbteWYRWGWzWX",(0x98),6)));
if(game:GetService(((Le[7]("ccqbcRceXcVVVAbRAD",(0x7d),1))))).Enemies:FindFirstChild(Ms)then
for _WXPR,_XDjLa in pairs((game:GetService(((Le[7]("cWGAqVGDqXGtqWqVqG",(0x40),5))))).Enemies:GetChildren())do
if _XDjLa.Name==Ms then
OldCFrameShark=_XDjLa.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Le[7]("VcVWVfVAeGAebsAYAYRV",(0x12),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("ebAVRcRsRWDGRbDWffWsDXDcRqWcWV",(0x7c),5)))]);
_XDjLa.Humanoid.WalkSpeed=(0x278-0x278);
_XDjLa.HumanoidRootPart.Size=Vector3.new((0x177-0x176),(0x34f-0x34e),((1+0x362)-0x362));
_XDjLa.HumanoidRootPart.CFrame=OldCFrameShark;
TweenPlayer(_XDjLa.HumanoidRootPart.CFrame*CFrame.new(((2+0x2d)-0x2d),(0x2e4-0x2d0),(0x252-0x250)));
Attack();
until not _XDjLa.Parent or _XDjLa.Humanoid.Health<=(0x24-0x24)or
_G.Settings.Items[((Le[7]("qVVtezbG",(0xad),1)) .. (Le[7]("AebsVcAt",(0xad),1)) .. (Le[7]("cteeVYbq",(0xad),1)) .. (Le[7]("AebXVYAf",(0xad),1)) .. (Le[7]("cVVfVs",(0xad),1)))]==((not(0x0==0x0)))or
(game:GetService(((Le[7]("DfRVYDRWWYWAtR",(0xcf),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("fXWsWqfVWfGXsttDfR",(0x16),4))))or
(game:GetService(((Le[7]("GDcqGfXRcYXscW",(0x1c),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("VYAeDAWDAtDGbRRXYV",(0xfd),2))));
end
end
else
TweenPlayer(CFrame.new(-(3570.18652*1.0),(123.328949+0x0),-(11555.9072+0x0),(0.465199202+0x1-0x1),
-(1.3857326e-8+0x1-0x1),(0.885206044+0x0),(4.0332897e-9+0x1-0x1),(0x12-0x11),(1.35347511e-8+0x1-0x1),
-(0.885206044+0x0),-(2.72606271e-9+0x1-0x1),(0.465199202*1.0)));
wait((0x356-0x353));
end
end
else
(game:GetService(((Le[7]("tzfGfcteAV",(0xbe),3)) .. (Le[7]("qzeGDcRebb",(0xbe),3)) .. (Le[7]("ezcqXXfVbV",(0xbe),3)) .. (Le[7]("teXb",(0xbe),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WYDfDtWDYD",(0xf8),4)) .. (Le[7]("RWDzRWRsYz",(0xf8),4)) .. (Le[7]("DsWAYeRRYz",(0xf8),4)) .. (Le[7]("DDRf",(0xf8),4))));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("eWcfXcXfRqbqVseYAG",(0x98),4)) .. (Le[7]("cDczXtVDRqbcVsesVt",(0x98),4)))]then
if(game:GetService(((Le[7]("tWGcGqGtXcXDVs",(0x67),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("tzqVeYcGVbfteG",(0xfa),3))))or
(game:GetService(((Le[7]("AcVRbRbcRWDXRb",(0xc0),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("GqsszYqGzezfqV",(0x51),4))))or
(game:GetService(((Le[7]("zVzfzDGeqAGYqb",(0x40),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("DbtXtRtYfcfGtRfsDYsVfDfqsR",(0x9d),5))))or
(game:GetService(((Le[7]("fWtXfzsfttzGts",(0x69),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eXWtzVDtVczGtDzcGWteXfXbcf",(0x87),3))))then
if(game:GetService(((Le[7]("qXbAXDGfWsqXsb",(0x1d),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("fzsWsGscqYqRGb",(0xb9),5))))and
((game:GetService(((Le[7]("WezYAsqVzDDzYG",(0x5b),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("DWRbYcRYYeWeRb",(0xa5),6))))).Level.Value>=((400+0x211)-0x211)then
(game:GetService(((Le[7]("WbYRYXYfWVWzfAWDff",(0x5),4)) .. (Le[7]("YeWWRzYRYWfGfqfb",(0x5),4))))).Remotes.CommF_:InvokeServer(((Le[7]("zVGGqtXtcVcecXcDVqVeVebXVAeGDW",(0x2b),2))));
_G.Settings.Main[((Le[7]("tWGsqcqVXbXXezVRqqVVAXRDRfWqWf",(0x6a),1)))]=((Le[7]("WXXteVftAczGWDWcWWeeRfzbff",(0x67),3)));
end
if(game:GetService(((Le[7]("cVqWXWXVceVGee",(0x7e),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("YYDsWqYWfztffs",(0x3),1))))and
((game:GetService(((Le[7]("GbGzXXcAVeVGAV",(0x44),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("DXAGAtbVADAzbb",(0xc4),4))))).Level.Value>=
(0x2bc0-0x2a30)then
(game:GetService(((Le[7]("bVVAeqbGbXbVbeAeAW",(0x6b),5)) .. (Le[7]("VcbqeVbcADbAbXbV",(0x6b),5))))).Remotes.CommF_:InvokeServer(((Le[7]("WzWcfAYAfztszqzWzXzsqszqctXcqD",(0x31),6))));
_G.Settings.Main[((Le[7]("eDVWVReeefeqAVAYWXDGbDDGbbbtDX",(0xa7),4)))]=((Le[7]("fVYcYsWeYRWqWsfRGGzXfztzfs",(0x5),4)));
end
if(game:GetService(((Le[7]("RfYeYbWYYefzfR",(0x98),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("bteRebVfeDeWVR",(0x62),5))))and
((game:GetService(((Le[7]("fqsGsWzssGzXqt",(0xb6),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("YXYbYffVfRfRzb",(0xbc),2))))).Level.Value<=(0x4d6-0x347)then
_G.Settings.Main[((Le[7]("eeezARAXbqAWXtDYRVYfYVYzWzfGWD",(0x92),6)))]=((Le[7]("bteWAbAsAcARbG",(0xbe),4)));
end
else
(game:GetService(((Le[7]("sbftsWsc",(0x3d),1)) .. (Le[7]("tffWzYzY",(0x3d),1)) .. (Le[7]("tqfffDzY",(0x3d),1)) .. (Le[7]("tYtYzYsR",(0x3d),1)) .. (Le[7]("tq",(0x3d),1))))).Remotes.CommF_:InvokeServer(((Le[7]("AYAsbXDWRqRqWsRGRftA",(0xe0),2))));
end
end
if _G.Settings.Items[((Le[7]("VczYzfqcXt",(0x7a),2)) .. (Le[7]("ssqAqWqWXR",(0x7a),2)) .. (Le[7]("GzVRqtqsqf",(0x7a),2)) .. (Le[7]("zRGAGc",(0x7a),2)))]then
if(game:GetService(((Le[7]("bAbsbYRbDDRfDR",(0xbe),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("VYVseXAWbqbqRs",(0x15),2))))or
(game:GetService(((Le[7]("WYDWDeRDWWYRYW",(0x89),5))))).LocalPlayer.Character:FindFirstChild(((Le[7]("qfGqGectXcXcAq",(0x53),2))))then
if(game:GetService(((Le[7]("GfcVXDcWVYVAAR",(0x3f),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("bRebAXAYesAeAt",(0xba),4))))or
(game:GetService(((Le[7]("fVfffDsetAsYtb",(0x70),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("zAtVsqsbtWscsY",(0x37),4))))and
((game:GetService(((Le[7]("YeeYXsfVcDszGG",(0xeb),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("eqAcYXWebVqbXV",(0x9f),3))))).Level.Value>=(0xc80-0xaf0)or
((game:GetService(((Le[7]("ebVqeqXteAVsec",(0xa3),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("WfDqWYWGWGfYfV",(0xf9),1))))).Level.Value>=
((400+0x2ca)-0x2ca)then
if _G.Settings.Main[((Le[7]("WXWeftszGftVtAtfGb",(0xa0),2)))]==((2<1))then
repeat
(game:GetService(((Le[7]("DVDtDsDDRXYbfqYfYftA",(0xd0),2))))).Heartbeat:wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496+0x0),-(10131.4199*1.0)));
until not _G.Settings.Items[((Le[7]("ReYqWqRcbAfstfsAWW",(0x7d),6)) .. (Le[7]("YRRfWqRqbAfctGsXss",(0x7d),6)))]or
((game:GetService(((Le[7]("DfbeDebcDWDXDb",(0xd8),4))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496+0x1-0x1),(-(10131.4199+0x0)))).Position).Magnitude<=(0x118-0x10e);
(game:GetService(((Le[7]("tssfzAszsRGs",(0xb8),5)) .. (Le[7]("stztsXsbtXqR",(0xb8),5)) .. (Le[7]("sXzWsbsVse",(0xb8),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fszfzzfAsfGDGRqXqAGDqtcDqVqVGe",(0xb8),5))),
((Le[7]("qtceceVees",(0x94),1))));
wait((0x2*0x1+0x0));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563+0x0),(336.22631835938+0x1-0x1),-(7510.4233398438+0x0)));
until not _G.Settings.Items[((Le[7]("zRcetttzsecq",(0x97),2)) .. (Le[7]("tetXtDzqzeze",(0x97),2)) .. (Le[7]("fbsVsqGqXYzs",(0x97),2)))]or
((game:GetService(((Le[7]("bYDcRADRYDYVfb",(0xe1),2))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563*1.0)),(336.22631835938*1.0),(-(7510.4233398438+0x1-0x1)))).Position).Magnitude<=
((10+0x1cc)-0x1cc);
wait((0x3f-0x3e));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199+0x0)));
until not _G.Settings.Items[((Le[7]("qVDGWYbefVRtebscVs",(0xa5),3)) .. (Le[7]("VefGWYGefVetDARcGt",(0xa5),3)))]or
((game:GetService(((Le[7]("sWzXqbzYGRGeXD",(0x70),2))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x64-0x5a);
wait((0x1f8-0x1f7));
(game:GetService(((Le[7]("XDqcGVqt",(0x49),5)) .. (Le[7]("qXqVqeGe",(0x49),5)) .. (Le[7]("qzqXXbGe",(0x49),5)) .. (Le[7]("qeGeqeqA",(0x49),5)) .. (Le[7]("qz",(0x49),5))))).Remotes.CommF_:InvokeServer(((Le[7]("bGAVbDeDDGRqYcYtYeWqfqYctzsVWY",(0x7f),6))));
elseif _G.Settings.Main[((Le[7]("qAqDcqVcAzcbcRczAY",(0x4d),2)))]==((1<2))then
_G.Settings.Main[((Le[7]("DcfXttzXYzfVGVGYXA",(0x2f),1)))]=(((0x1-0x1)==0x2));
wait((0xa1-0xa0));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496*1.0),-(10131.4199+0x1-0x1)));
until not _G.Settings.Items[((Le[7]("YqbGbbDGteWe",(0xdd),4)) .. (Le[7]("beDGDDbfDXRG",(0xdd),4)) .. (Le[7]("bsfAYDDVRVDX",(0xdd),4)))]or
((game:GetService(((Le[7]("DeDtYGRVWXYztc",(0xd6),2))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x1-0x1)),(330.764496+0x0),(-(10131.4199*1.0)))).Position).Magnitude<=(0xfa-0xf0);
(game:GetService(((Le[7]("fVzAsqsGsXsV",(0xb3),5)) .. (Le[7]("zbsbzesRtRzX",(0xb3),5)) .. (Le[7]("zRsGzGsYsz",(0xb3),5))))).Remotes.CommF_:InvokeServer(((Le[7]("bffGAeeWqtRGzVtDetAGfeRWqfXqGb",(0xcc),3))),
((Le[7]("sGffcAXcDz",(0x45),3))));
wait(((2+0x23c)-0x23c));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*1.0),(336.22631835938+0x1-0x1),-(7510.4233398438+0x0)));
until not _G.Settings.Items[((Le[7]("sWtctqfsWs",(0x29),5)) .. (Le[7]("szfWfGfcsY",(0x29),5)) .. (Le[7]("tDfsfbDGtt",(0x29),5)) .. (Le[7]("fAfAtX",(0x29),5)))]or
((game:GetService(((Le[7]("tDsRsXqAGRqWqe",(0xba),5))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563+0x1-0x1)),(336.22631835938*1.0),(-(7510.4233398438*1.0)))).Position).Magnitude<=
(0x5*0x2+0x0);
wait((0x11-0x10));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199*1.0)));
until not _G.Settings.Items[((Le[7]("sstbsGsb",(0x43),1)) .. (Le[7]("DzsbzRst",(0x43),1)) .. (Le[7]("fftAsbsG",(0x43),1)) .. (Le[7]("ffDctAsV",(0x43),1)) .. (Le[7]("fste",(0x43),1)))]or
((game:GetService(((Le[7]("AqVGVWesVGeXAt",(0x66),5))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x1-0x1)),(330.764496+0x0),(-(10131.4199*1.0)))).Position).Magnitude<=(0x2*0x2+0x6);
wait(((1+0x2e7)-0x2e7));
(game:GetService(((Le[7]("sbsWssqqGY",(0x8c),2)) .. (Le[7]("sfzcsYqVqR",(0x8c),2)) .. (Le[7]("szseszzGGR",(0x8c),2)) .. (Le[7]("qqqe",(0x8c),2))))).Remotes.CommF_:InvokeServer(((Le[7]("WYDqDWYYDqDfDeRbRcWVWRRVWDWqWR",(0x2),5))));
_G.Settings.Main[((Le[7]("eVesADAcAzAYXfDRRXYWYXYsWsfqWb",(0x93),6)))]=((Le[7]("fXGeqRXfcAXbeGVDXsecADRARt",(0x6c),1)));
wait((0.1+0x1-0x1));
_G.Settings.Main[((Le[7]("WAWDtqzcGztbtRtzGY",(0x9d),2)))]=(((2-1)==0x1));
end
end
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("zcqVzfcVesGtGDXcXeetDDVqVcVDDX",(0x34),2)))]then
if(game:GetService(((Le[7]("VDtDcRADARXRbY",(0x80),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("YRWctcqefGtqtRteqA",(0xb0),2))))or
(game:GetService(((Le[7]("fzWDfDWefsfAfY",(0x1b),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("VVAzAGRsRGtbWDRVDR",(0xfb),5))))or
(game:GetService(((Le[7]("sqsDzfszqsqYct",(0x7b),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("qVWzDDDqRRqbcqeWAeet",(0xe6),3))))or
(game:GetService(((Le[7]("sstbsbtVstsesR",(0x3a),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("eGVzAbVzcebADWDGDsbA",(0xc5),6))))then
if(game:GetService(((Le[7]("sfzVqDzWGYGAXR",(0x6f),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WcDGDWDVDzfGRcWsWz",(0x6),5))))and
((game:GetService(((Le[7]("esDVDWDqVbVtfq",(0x3a),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("XARGDYtbsYtebfXbef",(0x87),3))))).Level.Value>=(0x1d*0xf+0xf)then
(game:GetService(((Le[7]("tYtWtzsczVqs",(0x98),2)) .. (Le[7]("fRzGsbstsezz",(0x98),2)) .. (Le[7]("tzsVzGsbzG",(0x98),2))))).Remotes.CommF_:InvokeServer(((Le[7]("DfWsWGDGYbtsfDtGsefbtett",(0x97),5))));
_G.Settings.Main[((Le[7]("AAsbYeceRccqsVXGestsGfstDYDWeW",(0x91),3)))]=((Le[7]("YtYWfXYWDGtcsbttsYtc",(0x69),6)));
end
if(game:GetService(((Le[7]("fDsbGzqDqGceXR",(0x5a),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("fDfzWzRfzqzGzDqfsW",(0x4e),6))))and
((game:GetService(((Le[7]("AbeqAqVtAAesAc",(0xb3),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("cRXqcqzteGeceRAtVf",(0xed),6))))).Level.Value>=(0x1f*0xe+0x10)then
(game:GetService(((Le[7]("bWbzDcRVYs",(0xf8),2)) .. (Le[7]("DqDAbsRDRt",(0xf8),2)) .. (Le[7]("DXbRDXDeYt",(0xf8),2)) .. (Le[7]("RVRR",(0xf8),2))))).Remotes.CommF_:InvokeServer(((Le[7]("WqRYReYtDXDcRVWeDRYXWGYG",(0x85),5))));
_G.Settings.Main[((Le[7]("DzDcDqDfRXDbRWYGsYWDYzWDYsWVWY",(0xde),4)))]=((Le[7]("YDAGzDbcfttGRDbGWRXX",(0x88),3)));
end
if(game:GetService(((Le[7]("WDDRDXYAWRYWYe",(0xa),5))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WsDXDXWAYXRWscfVzX",(0xf6),1))))and
((game:GetService(((Le[7]("bAezAzefbeAtbG",(0xc2),4))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("GRcccqebVfXYVGAeRV",(0x97),1))))).Level.Value<=(0x1f92-0x1dd1)then
_G.Settings.Main[((Le[7]("tefDfAtctRftsGsbXqzszezszVzYqq",(0x24),4)))]=((Le[7]("fttAzAcRsezVztzRcY",(0x8c),2)));
end
else
(game:GetService(((Le[7]("YsYqRYYX",(0xfc),4)) .. (Le[7]("RbYcYRRW",(0xfc),4)) .. (Le[7]("RWYGWbRW",(0xfc),4)) .. (Le[7]("RGRXYRYD",(0xfc),4)) .. (Le[7]("RW",(0xfc),4))))).Remotes.CommF_:InvokeServer(((Le[7]("tAtzzzsbzAzzzWcfzfqbVG",(0x75),2))));
end
end
end
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("AtXXGYXc",(0xd9),3)) .. (Le[7]("RfcXbDcV",(0xd9),3)) .. (Le[7]("GzbAAYbq",(0xd9),3)) .. (Le[7]("btAcRWbG",(0xd9),3)))]then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("bteAetAtbXAe",(0xbc),4))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("GYXVXYXAXWAs",(0x47),2))))and
(game:GetService(((Le[7]("VcXfRbzqGWbeef",(0xa6),3))))).LocalPlayer.Data.Beli.Value>=(0x2dc6c0-0x2b7cd0)then
UnEquipWeapon(((Le[7]("XYeVeYeAeWDs",(0x27),2))));
wait((0.1*1.0));
(game:GetService(((Le[7]("VYVseGAXbt",(0x29),2)) .. (Le[7]("VzeeVtAbAf",(0x29),2)) .. (Le[7]("ecVDeceVbf",(0x29),2)) .. (Le[7]("AXAD",(0x29),2))))).Remotes.CommF_:InvokeServer(((Le[7]("tzsezYXVqeXtcfcRbRVtbf",(0x55),1))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("feczRRXcztWAzGWYDVtf",(0x16),3))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("GGWtDRVVVGefbRsVfqbs",(0xb4),3))))then
_G.Settings.Main[((Le[7]("qczezXzzqAzYqsGVetcWcccWcGcbct",(0x51),4)))]=((Le[7]("bADYDeDVRDReYRYeYbtq",(0xd5),2)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("cfXeeeDDVVeXefeDDR",(0x2d),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("sGsRcXqtDGARRGARzX",(0x28),3))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("WXRzReDsRsReDW",(0x83),5))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("tqsVGsqtGecAcD",(0x5d),1))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("GGqRcXGRXGVsDqXRVtVDeVeqAGDW",(0x27),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("qAGsGVcscAGRzbVsVYezAXbbbAef",(0xe1),6))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("tzGWWVsXXsVbzqGtfAGcts",(0x65),3))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("bGAVbDeDXsReRzYqYXWtRD",(0xa3),6))))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("ReRfDfARWtWsfetRWD",(0x81),6))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("YVbzDzRcDztzWDYVYb",(0xe2),4))))).Level.Value<=(0x363-0x238)then
_G.Settings.Main[((Le[7]("cAGRGbcXcYGsXcXDDGVzVAVzVeVWeG",(0x75),4)))]=((Le[7]("VGVDXDGeARAYbGDeAV",(0xd5),6)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("XXqeXRcfXAVbVb",(0x7c),1))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("cRqeqXqqGVczXe",(0x48),5))))).Level.Value<=(0x2c62-0x2b37)then
_G.Settings.Main[((Le[7]("AbbGbWbeDcbtVzRfYAWsWAfGtGtXfY",(0x80),6)))]=((Le[7]("bReeeXeqVVezVe",(0xe0),5)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("RYWqYeWWWtYfYVsbDzYqfftYfftq",(0x10),5))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("YVDADGRGRGYcRYstfbWAYYfqWcfA",(0xe6),4))))).Level.Value<=((299+0x1a7)-0x1a7)then
_G.Settings.Main[((Le[7]("VRADAfRADeYtYRtWRczcztsYqsGsqY",(0xd8),1)))]=((Le[7]("zeVcbGssXtXRstWbYefXzGssYtzR",(0x62),3)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("WVsGstAWRGcGqteRbeWqDz",(0x34),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("efAbbXADAXAbcAVqAfRfDt",(0xf2),5))))).Level.Value<=((299+0x2ae)-0x2ae)then
_G.Settings.Main[((Le[7]("VYXtXWVbVsVceAefYebXAYbXARAzbe",(0x99),4)))]=((Le[7]("RtezAsXXAVcXtczezVAAsV",(0x5f),3)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("XtVVXVGGAeAAAtDGAq",(0xd9),6))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("ebtRXRARAzbGYXseWe",(0x6e),3))))).Level.Value>=(0x8e*0x2+0x10)and
(game:GetService(((Le[7]("sGsRseqczXqbzV",(0x53),6))))).LocalPlayer.Data.Beli.Value>=(0x10f0c*0x2+0x275c8)then
UnEquipWeapon(((Le[7]("zqzbsbfVGDGRcqXVGX",(0x26),6))));
wait((0.1+0x0));
(game:GetService(((Le[7]("qAXVXscbcGcAcXVWeR",(0x54),5)) .. (Le[7]("XqqcXYcVXYcVceeY",(0x54),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fbfWtqsDststGWsszRXX",(0x83),2))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("zqzRGRVfqDGbcqGfVt",(0x69),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("AAVtbzbDbXXeesAYAW",(0xec),5))))).Level.Value>=(0x384-0x258)and
(game:GetService(((Le[7]("eVRWDWYVWeWGfe",(0xee),1))))).LocalPlayer.Data.Beli.Value>=((300000+0x22f)-0x22f)then
UnEquipWeapon(((Le[7]("RYbeDeDDDeteYsRYRt",(0xd8),4))));
wait((0.1+0x0));
(game:GetService(((Le[7]("YADcYYYGYR",(0xfe),1)) .. (Le[7]("RbDAYsYDYV",(0xfe),1)) .. (Le[7]("YbRXWeWzYG",(0xfe),1)) .. (Le[7]("RXDc",(0xfe),1))))).Remotes.CommF_:InvokeServer(((Le[7]("AtqcsDqzReDWDXzAWfeG",(0x8a),3))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("bWebeteAVAetVX",(0x5f),5))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("cRXXXbcAVfeRbG",(0x86),1))))).Level.Value>=(0x2c88-0x2b5c)and
(game:GetService(((Le[7]("bsVtbebsRzRzRX",(0xc4),1))))).LocalPlayer.Data.Beli.Value>=(0xc*0xf424+0x0)then
UnEquipWeapon(((Le[7]("eszsVtqtXYeWRY",(0x31),3))));
wait((0.1+0x0));
(game:GetService(((Le[7]("VXVzefeYeq",(0xf9),6)) .. (Le[7]("XsVDAqeAAG",(0xf9),6)) .. (Le[7]("XWeeeWAReG",(0xf9),6)) .. (Le[7]("eYAe",(0xf9),6))))).Remotes.CommF_:InvokeServer(((Le[7]("sYWfWtze",(0x28),4)) .. (Le[7]("fXWsfsfs",(0x28),4)) .. (Le[7]("fWfXsWtY",(0x28),4)) .. (Le[7]("WYtqfctA",(0x28),4))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("zfqDGXqWGAcAqD",(0x34),6))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("XAqYXfczVWVqVY",(0x7f),1))))).Level.Value>=(0x3d*0x2+0xb2)and
(game:GetService(((Le[7]("WeWttGfVsXtzqc",(0xa6),2))))).LocalPlayer.Data.Beli.Value>=(0x1406f40-0x134fd90)then
UnEquipWeapon(((Le[7]("qfGqGectXcXcAq",(0x53),2))));
wait((0.1*1.0));
(game:GetService(((Le[7]("fefAfYfttzzR",(0xad),2)) .. (Le[7]("WVtftctDtqsY",(0xad),2)) .. (Le[7]("fYfztftctf",(0xad),2))))).Remotes.CommF_:InvokeServer(((Le[7]("bWDbDXRVWsRcRttb",(0xdf),2)) .. (Le[7]("DXbWReDWYXfqYVWD",(0xdf),2))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("DWYRfqfszVstGGeccsXRXRezVeVG",(0x25),1))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("RWbtbDDDDDRRRGsVWsYtYGWbYRWt",(0xdd),4))))).Level.Value>=(0x301-0x1d5)and
(game:GetService(((Le[7]("teWYqsDVtDVzVG",(0xbb),3))))).Localplayer.Data.Fragments.Value>=((1500+0x30f)-0x30f)then
UnEquipWeapon(((Le[7]("tztbzGsbzzGfVsqbGWGAccGsczeR",(0x59),2))));
wait((0.1+0x0));
(game:GetService(((Le[7]("RbRWRsWqfY",(0xdc),2)) .. (Le[7]("RfYcRYWVWR",(0xdc),2)) .. (Le[7]("RzReRzYGfR",(0xdc),2)) .. (Le[7]("WqWe",(0xdc),2))))).Remotes.CommF_:InvokeServer(((Le[7]("tzsDsVGe",(0xa1),2)) .. (Le[7]("sGsVsssf",(0xa1),2)) .. (Le[7]("ttzbsfse",(0xa1),2)) .. (Le[7]("tstbszsq",(0xa1),2))),
((Le[7]("bcVGeGVYVeVRAbVtbzAf",(0x63),5))),((Le[7]("YW",(0x7d),6))));
(game:GetService(((Le[7]("eVeeeRefAsDD",(0x1e),2)) .. (Le[7]("VXAWAGAbezbR",(0x1e),2)) .. (Le[7]("eResAWAGAW",(0x1e),2))))).Remotes.CommF_:InvokeServer(((Le[7]("DRAVbVbbbVDcDVDt",(0xc7),4)) .. (Le[7]("eRAfDXbeADDXbbDY",(0xc7),4))),
((Le[7]("csfADGDYtXeYeeDfXAff",(0x77),3))),((Le[7]("qc",(0xde),3))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("ftGbqcqfXYcWeXGqADbbbWRtRWDb",(0x67),1))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("XbGRGVcVcVXectDqeYVRXteXVeeR",(0x79),4))))).Level.Value>=(0x2454-0x2328)and
(game:GetService(((Le[7]("zAfzfGsVzzsesb",(0x2b),5))))).Localplayer.Data.Fragments.Value>=((1500+0x67)-0x67)then
UnEquipWeapon(((Le[7]("XcVYVqeYecVecXbYbADWDzYXYcDD",(0xb5),6))));
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("GtcGcVXAeq",(0x56),2)) .. (Le[7]("cccDcqXYXz",(0x56),2)) .. (Le[7]("ceGWcecbVz",(0x56),2)) .. (Le[7]("XAXW",(0x56),2))))).Remotes.CommF_:InvokeServer(((Le[7]("fXtqtAsDsRzqqVsX",(0x56),6)) .. (Le[7]("fAtttezVsWsGzfGX",(0x56),6))),
((Le[7]("RsbeDWDYDbDtWtRRYRRD",(0xde),4))),((Le[7]("cs",(0xfa),6))));
(game:GetService(((Le[7]("fXtWtGtfsWzbqVqczD",(0x51),6)) .. (Le[7]("fftbtYzVzYqDzqqY",(0x51),6))))).Remotes.CommF_:InvokeServer(((Le[7]("sRAGsRzGcRtX",(0x8),3)) .. (Le[7]("RRzcRRfqzRYG",(0x8),3)) .. (Le[7]("RRfqzRDq",(0x8),3))),
((Le[7]("XqqbGtGfGRGzVzcWXWcY",(0x70),4))),((Le[7]("zt",(0x21),3))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("XqGeXWcYczetqAeYAqRsDe",(0x7e),1))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("bXfXAqVXVYzzGfftRYbYAY",(0xd1),3))))).Level.Value>=(0x33a-0x20e)and
(game:GetService(((Le[7]("WtqYDAsVqqbzeR",(0xa3),3))))).LocalPlayer.Data.Beli.Value>=(0x116a54*0x2+0xaf218)then
UnEquipWeapon(((Le[7]("sbcWcfYXVAGbADXtssDcGA",(0xad),3))));
wait((0.1+0x0));
(game:GetService(((Le[7]("sbtRtXtf",(0x35),4)) .. (Le[7]("tqtWsctV",(0x35),4)) .. (Le[7]("tVtYzqtV",(0x35),4)) .. (Le[7]("fYffscsG",(0x35),4)) .. (Le[7]("tV",(0x35),4))))).Remotes.CommF_:InvokeServer(((Le[7]("sGsXzqczGYGcXqXYeXeWVfbeAR",(0x4f),1))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("RWDsYcDcADWzfRfYftsbfc",(0x79),6))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("qqGRAGqWteDRzGsRcGsDcX",(0x98),3))))).Level.Value>=(0x25*0x2+0xe2)and
(game:GetService(((Le[7]("YYWcYsfWWftqWt",(0x8a),6))))).LocalPlayer.Data.Beli.Value>=((3000000+0x113)-0x113)then
UnEquipWeapon(((Le[7]("RfYbWXYDYXYbsADqYftfft",(0x92),5))));
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("bzbGAWbVbf",(0xcd),4)) .. (Le[7]("AsbeAbbWDG",(0xcd),4)) .. (Le[7]("bsAcAfAsDV",(0xcd),4)) .. (Le[7]("AYbG",(0xcd),4))))).Remotes.CommF_:InvokeServer(((Le[7]("VbeWeAeeARAAbYbAbDYGDcDtfb",(0xef),2))));
end
end
end
end
end);
end);
GunSwordSection=orTAr.ItemsTab:Section({
Title=((Le[7]("cXDzYYGRDbtefcYfVf",(0xdd),3))),
TextXAlignment=((Le[7]("GfGbGzqz",(0x34),6)))
});
AutoGetSaberToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("GXsGfbXG",(0xae),6)) .. (Le[7]("WfGzsDtX",(0xae),6)) .. (Le[7]("fezeceqq",(0xae),6)) .. (Le[7]("RXRRYGRf",(0xae),6)) .. (Le[7]("WW",(0xae),6))),
Desc=((Le[7]("bXbYWVebRDftRYRbsRfYRRqbtcfqGz",(0xbd),6))),
Value=_G.Settings.Items[((Le[7]("zDzVzYqczttXcWXRVXGD",(0x20),6)))],
Callback=function(hbMc)
_G.Settings.Items[((Le[7]("ecVseVefebctDeRXRtbc",(0xc6),6)))]=hbMc;
StopTween(_G.Settings.Items[((Le[7]("RGWDWsYDsVRctztRttfb",(0x96),5)))]);
(getgenv()).SaveSetting();
end
});
if(((1813*623+4)%75)==0x22)then end
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("qqVGeXbecteXRcDVWfWs",(0xb1),1)))]and World1 and game.Players.LocalPlayer.Data.Level.Value>=(0x1518-0x1450)then
pcall(function()
if(game:GetService(((Le[7]("WRDVRYDsRGYzWtWYWX",(0x87),5))))).Map.Jungle.Final.Part.Transparency==(0x0-0x0)then
if(game:GetService(((Le[7]("cVctXAcsXcVGVGVWAY",(0x37),2))))).Map.Jungle.QuestPlates.Door.Transparency==((0+0x135)-0x135)then
if((CFrame.new((-(1612.55884*1.0)),(36.9774132*1.0),(148.719543+0x0),(0.37091279+0x0),(3.0717151e-9*1.0),
(-(0.928667724*1.0)),(3.97099491e-8+0x1-0x1),(0x2bc-0x2bb),(1.91679348e-8+0x1-0x1),(0.928667724*1.0),
(-(4.39869794e-8+0x0)),(0.37091279*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x12*0x2+0x40)then
TweenPlayer((game:GetService(((Le[7]("ztqeqGGsqzcXGq",(0x37),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
wait((0x24-0x23));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Le[7]("fXsDqDqAGXcXcbeYVR",(0x5e),1))))).Map.Jungle.QuestPlates.Plate1.Button.CFrame;
wait((0xf4-0xf3));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Le[7]("zYqXqfqVqDGbGbcGVq",(0x61),2))))).Map.Jungle.QuestPlates.Plate2.Button.CFrame;
wait((0x212-0x211));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Le[7]("VeXcXVVqXtVeeRefez",(0x98),4))))).Map.Jungle.QuestPlates.Plate3.Button.CFrame;
wait((0x21b-0x21a));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Le[7]("YXYfWeYtWGfqfqfYsR",(0xb8),2))))).Map.Jungle.QuestPlates.Plate4.Button.CFrame;
wait((0x1dc-0x1db));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Le[7]("GWqDqYGAGXGWczXcXe",(0x6e),4))))).Map.Jungle.QuestPlates.Plate5.Button.CFrame;
wait(((1+0x80)-0x80));
else
TweenPlayer(CFrame.new(-(1612.55884+0x1-0x1),(36.9774132+0x0),(148.719543+0x0),(0.37091279+0x0),(3.0717151e-9*1.0),
-(0.928667724*1.0),(3.97099491e-8+0x0),(0x2ce-0x2cd),(1.91679348e-8+0x0),(0.928667724+0x0),
-(4.39869794e-8+0x0),(0.37091279*1.0)));
end
elseif(game:GetService(((Le[7]("cYGzGGXtXYVfVsVGbq",(0x75),1))))).Map.Desert.Burn.Part.Transparency==(0x2c9-0x2c9)then
if(game:GetService(((Le[7]("btDeDGRsDzYXRq",(0xb7),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("XsqDGAqcXA",(0x49),5))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("fztXsWzGtz",(0x6c),6))))then
EquipWeapon(((Le[7]("bRDebtDbYR",(0xfb),2))));
TweenPlayer(CFrame.new((1114.61475+0x1-0x1),(5.04679728+0x0),(4350.22803+0x1-0x1),-(0.648466587*1.0),
-(1.28799094e-9+0x0),(0.761243105+0x1-0x1),-(5.70652914e-10*1.0),(0x12-0x11),(1.20584542e-9*1.0),
-(0.761243105+0x0),(3.47544882e-10+0x0),-(0.648466587+0x1-0x1)));
else
TweenPlayer(CFrame.new(-(1610.00757*1.0),(11.5049858+0x0),(164.001587*1.0),(0.984807551+0x0),-(0.167722285+0x1-0x1),
-(0.0449818149+0x0),(0.17364943+0x0),(0.951244235*1.0),(0.254912198*1.0),(0.0000342372805+0x1-0x1),-(0.258850515*1.0),
(0.965917408+0x1-0x1)));
end
elseif(game:GetService(((Le[7]("WXbGVsDtVD",(0x92),3)) .. (Le[7]("AXsGqsfteW",(0x92),3)) .. (Le[7]("XXRqWzRfeD",(0x92),3)) .. (Le[7]("DtGW",(0x92),3))))).Remotes.CommF_:InvokeServer(((Le[7]("XGzfzYfeeqWs",(0x44),3)) .. (Le[7]("GGetfDXAXqDf",(0x44),3)) .. (Le[7]("tDqVcGRf",(0x44),3))),
((Le[7]("etAcAWAsVzRsRc",(0xf7),5))))~=(0x0-0x0)then
(game:GetService(((Le[7]("fstefRtzAG",(0xbb),3)) .. (Le[7]("GsVeDRRzbc",(0xbb),3)) .. (Le[7]("VsXVXDfsbG",(0xbb),3)) .. (Le[7]("tzXc",(0xbb),3))))).Remotes.CommF_:InvokeServer(((Le[7]("fzsqsYcRGsXW",(0x53),1)) .. (Le[7]("sfsAteqYqVXR",(0x53),1)) .. (Le[7]("stzbzAqW",(0x53),1))),((Le[7]("YsWqsRWztezY",(0xb7),2))));
wait((0.5+0x1-0x1));
EquipWeapon(((Le[7]("GqXXVR",(0x9f),1))));
wait((0.5+0x0));
(game:GetService(((Le[7]("sqzDsszRqDGVcGGzGe",(0x34),6)) .. (Le[7]("sRzVzbGGGbceqtcb",(0x34),6))))).Remotes.CommF_:InvokeServer(((Le[7]("WctRseff",(0x7b),6)) .. (Le[7]("tetttDzG",(0x7b),6)) .. (Le[7]("fDtRseff",(0x7b),6)) .. (Le[7]("tVtttDss",(0x7b),6))),
((Le[7]("AWtAYcAtqAVXDs",(0x15),3))),(game:GetService(((Le[7]("WRYcWcRzWDWqWV",(0x5),4))))).LocalPlayer.Character.Cup);
wait((0x0-0x0));
(game:GetService(((Le[7]("WtezfGVctesV",(0x3e),3)) .. (Le[7]("ffzfVGGXfVtb",(0x3e),3)) .. (Le[7]("RzbGeXYVXb",(0x3e),3))))).Remotes.CommF_:InvokeServer(((Le[7]("qqsRstGA",(0x92),2)) .. (Le[7]("ttsezYzG",(0x92),2)) .. (Le[7]("sYsRstGA",(0x92),2)) .. (Le[7]("tssezYzV",(0x92),2))),((Le[7]("zsfRzqstXVqtXG",(0x45),1))));
elseif(game:GetService(((Le[7]("WXWAfDsc",(0xc4),2)) .. (Le[7]("YWfefYfW",(0xc4),2)) .. (Le[7]("YWtXfRfz",(0xc4),2)) .. (Le[7]("WDfeWWfe",(0xc4),2)) .. (Le[7]("fz",(0xc4),2))))).Remotes.CommF_:InvokeServer(((Le[7]("efbWARecbeRDDRDX",(0x78),5)) .. (Le[7]("efbWARAVbcRDDRDV",(0x78),5))),
((Le[7]("RWtefffYfAsbGe",(0x29),1))))==nil then
(game:GetService(((Le[7]("zDGqqAGGcqcfXRXbct",(0x1c),6)) .. (Le[7]("qGqfqzcRczXtceXz",(0x1c),6))))).Remotes.CommF_:InvokeServer(((Le[7]("zczYzeqszXGYcAqt",(0x3a),6)) .. (Le[7]("zGzYzeqWqRGYcAqt",(0x3a),6))),((Le[7]("GRqbGcGccfGeGW",(0x67),4))));
elseif(game:GetService(((Le[7]("WtfGfVtAzq",(0xb6),2)) .. (Le[7]("fcfDfqtYtz",(0xb6),2)) .. (Le[7]("feWWfefbsz",(0xb6),2)) .. (Le[7]("tAtW",(0xb6),2))))).Remotes.CommF_:InvokeServer(((Le[7]("bcbYbeDsbXRYYADt",(0xba),6)) .. (Le[7]("bGbYbeDWDRRYYADt",(0xba),6))),
((Le[7]("esRARGDtDWYVtq",(0xe6),1))))==(0x0-0x0)then
if(game:GetService(((Le[7]("eWAAbVADbXDtRWRVRG",(0x78),5))))).Enemies:FindFirstChild(((Le[7]("XAqGqXbVqWezVfVVbAbV",(0x77),1))))or
(game:GetService(((Le[7]("DARsRVRzYsWYfbfeWW",(0x8e),6)) .. (Le[7]("DzRYRtWbWtfWWXft",(0x8e),6))))):FindFirstChild(((Le[7]("qsqYGcGDceGezcXteXXY",(0xa),6))))then
TweenPlayer(CFrame.new(-(2967.59521*1.0),-(4.91089821+0x1-0x1),(5328.70703*1.0),(0.342208564+0x1-0x1),-(0.0227849055*1.0),
(0.939347804+0x1-0x1),(0.0251603816+0x0),(0.999569714*1.0),(0.0150796166+0x0),-(0.939287126+0x1-0x1),(0.0184739735+0x1-0x1),
(0.342634559*1.0)));
for _dKXLC,vWq in pairs((game:GetService(((Le[7]("qXGRGzsVDYcGeAWteq",(0xda),3))))).Enemies:GetChildren())do
if vWq.Name==((Le[7]("YbWWfXfttqzqcXsDscqW",(0xa0),2)))then
if(game:GetService(((Le[7]("DDRGRYRcRAYeYeYzfs",(0xd3),2))))).Enemies:FindFirstChild(
((Le[7]("AWVfVcXteAbc",(0x6b),5)) .. (Le[7]("VbVbVeAzXYVf",(0x6b),5)) .. (Le[7]("AYeeqsXtcWce",(0x6b),5)) .. (Le[7]("GAbsqqVAeDbD",(0x6b),5)) .. (Le[7]("eeeqbt",(0x6b),5))))then
if vWq:FindFirstChild(((Le[7]("VqbqAzRsRcRARzRb",(0x7a),5))))and vWq:FindFirstChild(((Le[7]("qRVGVYbW",(0xb1),1)) .. (Le[7]("czeWVsbs",(0xb1),1)) .. (Le[7]("GXeWVDAs",(0xb1),1)) .. (Le[7]("GGeeeeAs",(0xb1),1))))and
vWq.Humanoid.Health>(0x5f-0x5f)then
repeat
(game:GetService(((Le[7]("tWWtfRsRtftVtesbzcze",(0x29),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("WAWffctDtWzqcszGzbszqbqfqfGYXX",(0x72),2)))]);
vWq.Humanoid.WalkSpeed=(0x2c7-0x2c7);
vWq.HumanoidRootPart.Size=Vector3.new((0x10c-0x10b),(0xc-0xb),(0xd0-0xcf));
TweenPlayer(vWq.HumanoidRootPart.CFrame*Pos);
Attack();
until vWq.Humanoid.Health<=((0+0x161)-0x161)or(not _G.Settings.Items[((Le[7]("tWzDzVGfVAqYctetebeb",(0x58),1)))]);
end
end
if(game:GetService(((Le[7]("qqqGqeqDGYXV",(0x72),2)) .. (Le[7]("szGbqtGXqWce",(0x72),2)) .. (Le[7]("qeqYGbqtGb",(0x72),2))))):FindFirstChild(((Le[7]("WfbXsRczReDRteVbGtYG",(0x8a),3))))then
TweenPlayer(
((game:GetService(((Le[7]("bzVeAXAYRq",(0xc5),1)) .. (Le[7]("VsVGAbAXRt",(0xc5),1)) .. (Le[7]("bseVbfbVRD",(0xc5),1)) .. (Le[7]("VYVe",(0xc5),1))))):FindFirstChild(((Le[7]("XzqqqsVRcYqAqGXRXzce",(0xc5),5))))).HumanoidRootPart
.CFrame*Pos);
end
end
end
end
elseif(game:GetService(((Le[7]("VYbqAcAXAeAYAbbbAe",(0x72),5)) .. (Le[7]("bfVAAAAqbsADAGAA",(0x72),5))))).Remotes.CommF_:InvokeServer(((Le[7]("zcGRceqf",(0x3b),6)) .. (Le[7]("GeGtGDXG",(0x3b),6)) .. (Le[7]("qDGRceqf",(0x3b),6)) .. (Le[7]("GVGtGDcs",(0x3b),6))),
((Le[7]("zczVzRzzfbzssq",(0xae),5))))==(0x26f-0x26e)then
(game:GetService(((Le[7]("cYGqqcqXqeqY",(0xc2),5)) .. (Le[7]("GRqGGbqWXzGt",(0xc2),5)) .. (Le[7]("GbqbGXqDqR",(0xc2),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fXcWbAWfGAGt",(0xe7),3)) .. (Le[7]("sXDYVVVzbAcz",(0xe7),3)) .. (Le[7]("eVbtAbXz",(0xe7),3))),((Le[7]("DebXbsbsRDDGDb",(0xd3),4))));
wait((0.5+0x0));
EquipWeapon(((Le[7]("fGfcfAtVss",(0xb8),2))));
wait((0.5+0x1-0x1));
TweenPlayer(CFrame.new(-(1404.91504*1.0),(29.9773273*1.0),(3.80598116*1.0),(0.876514494*1.0),(5.66906877e-9*1.0),
(0.481375456+0x0),(2.53851997e-8*1.0),(0x2e2-0x2e1),-(5.79995607e-8+0x1-0x1),-(0.481375456+0x1-0x1),(6.30572643e-8*1.0),
(0.876514494+0x0)));
end
elseif(game:GetService(((Le[7]("AeVYAYAqDtDGDeWVYz",(0xc0),1))))).Enemies:FindFirstChild(((Le[7]("XVXteGVtVfDAWcAbbWDeDtYc",(0x3),2))))or
(game:GetService(((Le[7]("sftsfDtRtW",(0x1f),5)) .. (Le[7]("tttYfftqtA",(0x1f),5)) .. (Le[7]("stfztbfbtX",(0x1f),5)) .. (Le[7]("tRts",(0x1f),5))))):FindFirstChild(((Le[7]("bVbtRGDtDffAzcYbWWfeftsc",(0xc3),2))))then
for DHv,_POr in pairs((game:GetService(((Le[7]("sYtztGztzYqfqsqGXq",(0x35),1))))).Enemies:GetChildren())do
if _POr:FindFirstChild(((Le[7]("WsfftWsXtzzVqesG",(0x5e),6))))and _POr:FindFirstChild(((Le[7]("cDcDXbXAXYXscbcz",(0x4e),5)) .. (Le[7]("XcXcXecXqVXqXfXz",(0x4e),5))))and _POr.Humanoid.Health>
(0xd8-0xd8)then
if _POr.Name==((Le[7]("RzYDYVYAWcRtzzfzfVtVtftz",(0x98),5)))then
repeat
(game:GetService(((Le[7]("sVtfzctfsbqbGsXcctcV",(0x3c),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("zDzWztsGGVGsXDXVAXAGVfbtbzAtRW",(0x47),1)))]);
TweenPlayer(_POr.HumanoidRootPart.CFrame*Pos);
_POr.HumanoidRootPart.Size=Vector3.new((0x16-0x15),((1+0x3a)-0x3a),(0x6d-0x6c));
_POr.HumanoidRootPart.Transparency=(0x1a-0x19);
_POr.Humanoid.JumpPower=(0x0-0x0);
_POr.Humanoid.WalkSpeed=(0x33b-0x33b);
PosMon=_POr.HumanoidRootPart.CFrame;
MonFarm=_POr.Name;
Attack();
until _POr.Humanoid.Health<=(0x103-0x103)or(not _G.Settings.Items[((Le[7]("GbGXGRcGGfzcVYeDAcXb",(0x1),6)))]);
if _POr.Humanoid.Health<=(0x2ac-0x2ac)then
(game:GetService(((Le[7]("tYsqzcGXGeGYGbqbGe",(0x3a),5)) .. (Le[7]("sftAzAGqqsGDGGGA",(0x3a),5))))).Remotes.CommF_:InvokeServer(
((Le[7]("etAebYbGRfDeDRWc",(0xf6),2)) .. (Le[7]("esAebYbVDADeDRWc",(0xf6),2))),((Le[7]("qezbVRsWfsVzbGAXAetV",(0x2e),3))));
end
end
end
end
end
end);
end
end
end);
AutoBuddySwordToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("XARfbsVDYDDzeVWXDzAARcWs",(0x1a),4)) .. (Le[7]("tfYsfVfRWRGbsRfYtbtRsf",(0x1a),4))),
Desc=((Le[7]("XtYAtYzXYRRbGYDsYqAseVYtbqARGA",(0xb7),3))),
Value=_G.Settings.Items[((Le[7]("sXsqzfGV",(0x50),1)) .. (Le[7]("DctbztGz",(0x50),1)) .. (Le[7]("fAsfYDcD",(0x50),1)) .. (Le[7]("tezYzYGz",(0x50),1)))],
Callback=function(_Axt)
_G.Settings.Items[((Le[7]("qXVYVDeA",(0x5d),5)) .. (Le[7]("AcbtVRet",(0x5d),5)) .. (Le[7]("cAVAGfAY",(0x5d),5)) .. (Le[7]("XeeqVset",(0x5d),5)))]=_Axt;
StopTween(_G.Settings.Items[((Le[7]("YXYYYDWAzARG",(0xd),5)) .. (Le[7]("RbWWWDYqzADq",(0xd),5)) .. (Le[7]("ReWqYsWt",(0xd),5)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xbf6f) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("RRYqYAYqsfDW",(0x92),5)) .. (Le[7]("YtWGWAWAsfRY",(0x92),5)) .. (Le[7]("YzWYYqYW",(0x92),5)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("RDYGYYYcYAWeWeWzts",(0xc3),2))))).Enemies:FindFirstChild(((Le[7]("zzqzGAqtXDbqXcXXVVAR",(0x4c),2))))then
for PW14,Kh0w9 in pairs((game:GetService(((Le[7]("ttsVsWqXqzGqcqcAGb",(0x37),6))))).Enemies:GetChildren())do
if Kh0w9.Name==((Le[7]("fzfztDzGtAYszfqWqYze",(0x45),6)))then
if Kh0w9:FindFirstChild(((Le[7]("VAbsAeAVAfRqReRt",(0x77),5))))and Kh0w9:FindFirstChild(((Le[7]("qqXqczes",(0xda),5)) .. (Le[7]("cAcYcWeW",(0xda),5)) .. (Le[7]("GYcYctVW",(0xda),5)) .. (Le[7]("GDcVXqVW",(0xda),5))))and
Kh0w9.Humanoid.Health>(0xf7-0xf7)then
repeat
(game:GetService(((Le[7]("GGVeqRYftqbebYRtzqzA",(0x2c),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("WtfbtGfWtDtXYezczfGVqfGbcbcRcq",(0x2a),6)))]);
Kh0w9.Humanoid.WalkSpeed=(0x28a-0x28a);
Kh0w9.HumanoidRootPart.Size=Vector3.new((0x116-0x115),(0x2d-0x2c),(0x1d-0x1c));
TweenPlayer(Kh0w9.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("tGsWfGYDqqqsGDst",(0x4b),6)) .. (Le[7]("tGsDsszzsVWYGfGq",(0x4b),6)))]or(not Kh0w9.Parent)or Kh0w9.Humanoid.Health<=
(0xac-0xac);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("DDDsRVYYYtfcqqfXfRfGtRtstssfqe",(0xa0),2)))]);
TweenPlayer(CFrame.new(-(731.2034301757812*1.0),(381.5658874511719*1.0),-(11198.4951171875+0x0)));
end
end);
end
end
end);
if(((426*4058+5)%61)==0x29)then end
function CheckItemCount(IoKWU,zcy)
if(((1028*3211+3)%15)>=0xf)then end
for _Oqsbd,L2z in next,game.ReplicatedStorage.Remotes.CommF_:InvokeServer(((Le[7]("tYsGtbqbsbsVzYzAzezzqGzz",(0x3d),4))))do
if L2z.Name==IoKWU and L2z.Count>=zcy then
return((not(0x1==0x0)));
end
end
if(((2213*3579+4)%96)>=0x60)then end
return(((0x1-0x1)==0x2));
end
function DetectChest()
local kxc7I=math.huge;
if Le[6](Le[10][4])~=1624958794 then error(0xbba6) end
local Rrc;
for _j7MD9,mZqw in pairs(game.Workspace:GetChildren())do
if string.match(mZqw.Name,((Le[7]("tDsAsVqbGX",(0x57),1))))then
local _mufD=(mZqw.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if Le[6](Le[10][1])~=1352694202 then error(0xe1ce) end
if _mufD<kxc7I then
kxc7I=_mufD;
if Le[6](Le[10][2])~=2028994907 then error(0x6e04) end
Rrc=mZqw;
end
end
end
if(((2409*355+5)%97)==0x35)then end
if not Rrc then
for NJ74,_NVnSX in next,(game:GetService(((Le[7]("AGefVcVAeRebVeVcbW",(0x63),5))))).Map:GetDescendants()do
if _NVnSX:IsA(((Le[7]("AfAqeVeb",(0xb8),4))))and string.find(_NVnSX.Name,((Le[7]("bWetebefeD",(0xe2),5))))then
local auoD=(_NVnSX.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if auoD<kxc7I then
kxc7I=auoD;
Rrc=_NVnSX;
end
end
end
end
if(((586*1924+1)%72)==0x1f)then end
return Rrc;
end
local _pdDD={};
function DetectPartSpawnMob(pXd)
local D3Z;
if string.find(pXd,((Le[7]("btfsYt",(0x96),6))))then
D3Z=pXd:gsub(((Le[7]("tctcDfWeRqttzqzqWAzVzzWR",(0xee),4))),"");
end
if Le[6](Le[10][3])~=3391097834 then error(0x70d4) end
for L6A4,rzq in pairs((game:GetService(((Le[7]("sesszbszzXqcqcqfcW",(0x76),2)))))._WorldOrigin.EnemySpawns:GetChildren())do
local _M0o1R;
if(((1764*3210+5)%43)==0x29)then end
if string.find(rzq.Name,((Le[7]("Yfzttf",(0x67),6))))then
_M0o1R=rzq.Name:gsub(((Le[7]("eGeGqWXVqzefAzAzXebXbsXD",(0x6d),4))),"");
end
if rzq:IsA(((Le[7]("tAtzzbqz",(0x99),2))))and(_M0o1R and _M0o1R==pXd or pXd==rzq.Name or D3Z and rzq.Name==D3Z)then
return rzq;
end
end
for _Yma,vLbp in pairs(getnilinstances())do
local I3jY;
if(((1610*3770+5)%20)>=0x14)then end
if string.find(vLbp.Name,((Le[7]("cGWqcz",(0x14),3))))then
I3jY=vLbp.Name:gsub(((Le[7]("bAbAcqqGXfARAVAVeYGqGtVe",(0xd3),5))),"");
end
if vLbp:IsA(((Le[7]("VcVWAXbW",(0x2d),2))))and(I3jY and I3jY==pXd or pXd==vLbp.Name or D3Z and vLbp.Name==D3Z)then
return vLbp;
end
end
end
function TeleportSpawnMob(f5o,_Rea)
if typeof(f5o)==((Le[7]("tAsszcstzR",(0x46),4)))then
if#_pdDD>=(0x2*0x2+0x0)then
_pdDD={};
return;
end
if(((342*1971+6)%79)>=0x4f)then end
local ywme;
for AtpT1,K2f in next,f5o do
if not table.find(_pdDD,K2f)then
ywme=DetectPartSpawnMob(K2f);
repeat
task.wait();
TweenPlayer(ywme.CFrame*CFrame.new(((0+0x115)-0x115),(0x4ec-0x4b0),(0xab-0xab)));
until(ywme.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0x18*0x2+0x34)or DetectMob(f5o)or
(not _Rea);
end
end
else
GetPart=DetectPartSpawnMob(f5o);
TweenPlayer(GetPart.CFrame*CFrame.new((0x0-0x0),(0x870-0x834),(0x2ef-0x2ef)));
end
end
function DetectMob(MDV)
local VSHNM=math.huge;
local T05UP;
if Le[6](Le[10][4])~=1624958794 then error(0x19e4) end
for uCv,_AgswL in pairs(game.Workspace.Enemies:GetChildren())do
local MdrM4=_AgswL.Name:gsub(((Le[7]("XsRqRGezYeWGYYARRYbtfztW",(0xfd),2))),"");
if(((2358*278+2)%96)==0x5f)then end
if(typeof(MDV)==((Le[7]("fRtRtDsqzf",(0x6f),6)))and(table.find(MDV,_AgswL.Name)or table.find(MDV,MdrM4))or
(_AgswL.Name==MDV or MDV==MdrM4))and _AgswL:IsA(((Le[7]("DfAzbzDXDG",(0xd5),4))))and _AgswL:FindFirstChild(((Le[7]("fAfDfRtGsesqtzGX",(0x9d),2))))and _AgswL.Humanoid.Health>
((0+0x261)-0x261)and _AgswL:FindFirstChild(((Le[7]("ccXbVDcV",(0x1b),6)) .. (Le[7]("ceXXVcVY",(0x1b),6)) .. (Le[7]("XeXRVccs",(0x1b),6)) .. (Le[7]("XeXfXVcf",(0x1b),6))))then
local _wH9g=(_AgswL.HumanoidRootPart.Position-
(game:GetService(((Le[7]("fcYWWWYDfGWRWt",(0xe),4))))).LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if(((863*3430+3)%96)==0x28)then end
if _wH9g<VSHNM then
VSHNM=_wH9g;
T05UP=_AgswL;
end
end
end
return T05UP;
end
if(((1768*422+6)%85)==0x2c)then end
function DetectRequestSoulGuitar()
local _K4c={};
local cqeA6;
local _hoh;
if not CheckItemCount(((Le[7]("tzfAWYfVfDtGsGtVtz",(0x20),4))),(0x391-0x297))then
_K4c={((Le[7]("VfebXzcVbtbzDbbW",(0xcf),6)) .. (Le[7]("XeVtGWADbWbbDbRX",(0xcf),6)) .. (Le[7]("VAccXqXAXsXAVtRs",(0xcf),6))),((Le[7]("YsRDDYYAsRsztWfb",(0xf5),1)) .. (Le[7]("DYRGRGWcsRsbsXtV",(0xf5),1)) .. (Le[7]("tXtqtcsezRDfzc",(0xf5),1))),((Le[7]("zXzezXsbWVts",(0x2e),5)) .. (Le[7]("fAzWzXzVzGsX",(0x2e),5)) .. (Le[7]("DqfAtAsGWYWG",(0x2e),5)) .. (Le[7]("RGYsYDYcfR",(0x2e),5))),
((Le[7]("XqXscqVfqzAbbWAz",(0x8f),1)) .. (Le[7]("qYXDcfeRetqcVsVV",(0x8f),1)) .. (Le[7]("GebDARqtGtGecqee",(0x8f),1)))};
cqeA6=(0x108c7b492-0x2db);
if(((2402*2903+3)%71)>=0x47)then end
_hoh=((Le[7]("WWYcWDYDWsWfsRfqtcfRfstVtfttzV",(0xb),4)));
elseif not CheckItemCount(((Le[7]("YWWeffDbRf",(0x47),3))),(0x5a*0x2+0x140))then
_K4c={((Le[7]("XfqsqYqYGqXGbfqYXtXAXfcDXs",(0x47),5)) .. (Le[7]("qGqeVDXscscRbcbRAbAYAbbDGb",(0x47),5))),((Le[7]("DzbXbqbXbRDXDstA",(0xcf),4)) .. (Le[7]("DqARADbAfbRGYeDq",(0xcf),4)) .. (Le[7]("YeWDYWWcWeWbRV",(0xcf),4))),((Le[7]("GAXsccXDcq",(0x51),5)) .. (Le[7]("XtbbqsXscX",(0x51),5)) .. (Le[7]("XDXsXGbGGe",(0x51),5)) .. (Le[7]("GAcGbYbGbf",(0x51),5)) .. (Le[7]("AYAbAVqf",(0x51),5))),
((Le[7]("tqsbzqsWqcqbzG",(0x56),6)) .. (Le[7]("sVsGsYzWtfWDqe",(0x56),6)) .. (Le[7]("RtRVYWzftWzXfG",(0x56),6)) .. (Le[7]("sXWzfttG",(0x56),6)))};
cqeA6=(0x43a4ca2be5-0x41e8c4fcd2);
if Le[6](Le[10][1])~=1352694202 then error(0xce3f) end
_hoh=((Le[7]("sDfWtbfetefGzqfDtG",(0xa0),5)));
end
return _K4c,cqeA6,_hoh;
end
if(((456*1844+6)%14)==0x4)then end
local rIYhE=(game:GetService(((Le[7]("VzYfXtWWcWGW",(0xc1),3)) .. (Le[7]("XsqzWtsYXYcD",(0xc1),3)) .. (Le[7]("AfDtYYeYfD",(0xc1),3))))).Remotes.CommF_;
function GuitarPuzzleProgress()
if(((3842*1045+3)%59)>=0x3b)then end
if not rIYhE:InvokeServer(((Le[7]("szDqqXXVVe",(0xce),3)) .. (Le[7]("esAqfcAAGA",(0xce),3)) .. (Le[7]("qzsqRqXezb",(0xce),3)) .. (Le[7]("fszqfXVVVb",(0xce),3))),((Le[7]("ssfstAtttY",(0x2d),4))))then
if game.Lighting.Sky.MoonTextureId==((Le[7]("feWsfXffqbGbGftRtssXXG",(0x29),4)) .. (Le[7]("WWfXtetqtcfsGtstsAstXq",(0x29),4)) .. (Le[7]("ffWzfVtbftGbqfsbzGGtcA",(0x29),4)) .. (Le[7]("zAqczsqWqtqtGbGtcV",(0x29),4)))and
(game.Lighting.ClockTime>(0x1f6-0x1e6)or game.Lighting.ClockTime<(0x1e-0x19))then
if(game:GetService(((Le[7]("RzDDRDDeRsRARY",(0xeb),4))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8654.314453125*1.0),
(140.9499053955078*1.0),(6167.5283203125+0x1-0x1)))>(0x133-0x101)then
TweenPlayer(CFrame.new(-(8654.314453125*1.0),(140.9499053955078*1.0),(6167.5283203125+0x1-0x1)));
end
rIYhE:InvokeServer(((Le[7]("fRtAsAtfGVzWzRzzqGqRGsGVXqcAXD",(0x59),2))),(0x2d1-0x2cf));
rIYhE:InvokeServer(((Le[7]("ssGeAWsqDeVtDXeRWsbVtWWqXbVffX",(0x4a),3))),(0x235-0x233),((1<2)));
if Le[6](Le[10][2])~=2028994907 then error(0xee3d) end
task.wait((0x1f-0x1e));
else
if Le[6](Le[10][3])~=3391097834 then error(0xb3de) end
SiK:Notify({
Title=((Le[7]("ffGYGfXccDcDebVAAsAVAzRt",(0x70),1))),
Content=((Le[7]("fAVtYqceDssGqVqYRfRGcRXzsq",(0x9b),3))),
Icon=((Le[7]("GVGAGfqG",(0x43),5))),
Duration=((5+0x25c)-0x25c)
});
Hop();
end
else
if(game:GetService(((Le[7]("WqWDWVtGfctAfX",(0x84),6))))).LocalPlayer.PlayerGui.Main.Dialogue.Visible then
game.VirtualUser:Button1Down(Vector2.new((0x197-0x197),(0x196-0x196)));
game.VirtualUser:Button1Down(Vector2.new((0x127-0x127),(0x26c-0x26c)));
end
if(((3933*2130+5)%63)>=0x3f)then end
if not(rIYhE:InvokeServer(((Le[7]("btbGDXbsWX",(0xfe),2)) .. (Le[7]("AVAWbbYXDD",(0xfe),2)) .. (Le[7]("AzbXRfDsDs",(0xfe),2)) .. (Le[7]("AWbcDbDGRX",(0xfe),2))),((Le[7]("VDztfssXqA",(0xcd),3))))).Swamp then
if((CFrame.new((-(10171.7607421875+0x0)),(138.62667846679688+0x0),(6008.0654296875+0x0))).Position-
(game:GetService(((Le[7]("cWVAzqbfcAWXWz",(0x45),3))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xa2-0x3e)then
toTarget((game:GetService(((Le[7]("tAGeqtcAXbXbVW",(0x6c),1))))).LocalPlayer.Character.HumanoidRootPart.Position,
(CFrame.new(-(10171.7607421875+0x0),(138.62667846679688+0x1-0x1),(6008.0654296875+0x0))).Position,
CFrame.new(-(10171.7607421875*1.0),(138.62667846679688+0x1-0x1)+(0x195-0x181),(6008.0654296875*1.0)));
elseif CountZombie()==(0x5*0x1+0x1)then
for vlG,G08 in pairs(game.workspace.Enemies:GetChildren())do
if G08.Name==((Le[7]("AcAfAXeYzeAtcbRf",(0xa7),3)) .. (Le[7]("qXtWGbsYzecfAbYs",(0xa7),3)) .. (Le[7]("GcAtGAWzVqqDeXXz",(0xa7),3)))and G08:FindFirstChild(((Le[7]("AVXfVReYeceAAGAW",(0xa8),4)) .. (Le[7]("eYVcVbVbbqAVeDeW",(0xa8),4))))and
G08:FindFirstChild(((Le[7]("zRGGWRzGfRbGXDWX",(0xc8),3))))and G08.Humanoid.Health>(0x0-0x0)then
repeat
task.wait();
if Le[6](Le[10][4])~=1624958794 then error(0x94a3) end
EquipWeapon(_G.Settings.Main[((Le[7]("VGVbVtAXAAbWWRbfDcbYRcRbRbYeWs",(0xe7),2)))]);
AutoHaki();
if(((3241*2484+1)%46)==0xc)then end
G08.HumanoidRootPart.Size=Vector3.new(((1+0x19f)-0x19f),(0x34e-0x34d),((1+0x20f)-0x20f));
if Le[6](Le[10][1])~=1352694202 then error(0x5092) end
PosMon=G08.HumanoidRootPart.CFrame;
if(((3264*3880+2)%13)==0x2)then end
MonFarm=G08.Name;
TweenPlayer(G08.HumanoidRootPart.CFrame*Pos);
Attack();
until G08.Humanoid.Health<=(0x13a-0x13a)or(not G08.Parent);
end
end
end
if Le[6](Le[10][2])~=2028994907 then error(0x469f) end
return;
elseif not(rIYhE:InvokeServer(((Le[7]("DqVXWVDe",(0xe),3)) .. (Le[7]("RqtqfVsb",(0xe),3)) .. (Le[7]("RGGXVVeA",(0xe),3)) .. (Le[7]("WGcXfVzV",(0xe),3)) .. (Le[7]("zqscWetA",(0xe),3))),((Le[7]("XtGRqGXVcG",(0x74),1))))).Gravestones then
if(game:GetService(((Le[7]("WsDtWeWstztztX",(0x4),1))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8761.4765625+0x0),
(142.10487365722656+0x1-0x1),(6086.07861328125+0x0)))>(0x17*0x2+0x4)then
TweenPlayer(CFrame.new(-(8761.4765625+0x0),(142.10487365722656+0x1-0x1),(6086.07861328125+0x0)));
else
local iSsJG={game.workspace.Map[((Le[7]("bWbWbYDcRWfqsYYtWXYWWDWDtXzX",(0xbd),2)))].Placard1.Right.ClickDetector,
game.workspace.Map[((Le[7]("YezWfqsAqteGYtWzGefYXGbAbtXG",(0x4a),3)))].Placard2.Right.ClickDetector,
game.workspace.Map[((Le[7]("ctctcfXVVtbcRfezAeetAYAYDeYe",(0xb),2)))].Placard3.Left.ClickDetector,
game.workspace.Map[((Le[7]("fRfRfDtqsRqsXDzWqGzRqAqAcGVG",(0x6f),2)))].Placard4.Right.ClickDetector,
game.workspace.Map[((Le[7]("WfRqRWDeRfDqDAzzRzWDYeYbWfYD",(0x84),5)))].Placard5.Left.ClickDetector,
game.workspace.Map[((Le[7]("fAsYztsWzAGYGDeRXeGcqXGRqAqc",(0x37),5)))].Placard6.Left.ClickDetector,
game.workspace.Map[((Le[7]("fAsYztsWzAGYGDeRXeGcqXGRqAqc",(0x37),5)))].Placard7.Left.ClickDetector};
for tqmZr,uCIr in pairs(iSsJG)do
fireclickdetector(uCIr);
end
end
elseif not(rIYhE:InvokeServer(((Le[7]("teVsGVtfYcRYGc",(0x99),3)) .. (Le[7]("zbAfeVetRXAYXG",(0x99),3)) .. (Le[7]("esXeftGXWWRq",(0x99),3))),((Le[7]("RVctVcDWXc",(0xf9),3))))).Ghost then
if(game:GetService(((Le[7]("ffzezbsYzezzzR",(0x30),5))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9755.6591796875+0x0),
(271.0661315917969*1.0),(6290.61474609375*1.0)))>(0xb*0x2+0x1c)then
TweenPlayer(CFrame.new(-(9755.6591796875+0x0),(271.0661315917969+0x0),(6290.61474609375+0x0)));
end
if(((2033*154+6)%29)==0x13)then end
rIYhE:InvokeServer(((Le[7]("VzeDefVqAWAXbzbtRcAt",(0xd1),6)) .. (Le[7]("VDeGVfAcAqbGbtAVDcRc",(0xd1),6))),((Le[7]("fRsXsbzAzA",(0x37),5))));
if Le[6](Le[10][3])~=3391097834 then error(0x732e) end
task.wait((0x2*0x1+0x1));
elseif not(rIYhE:InvokeServer(((Le[7]("sRtsfGtGfXstffsfsfsR",(0x27),5)) .. (Le[7]("fcfszDtbftzDsszfsesq",(0x27),5))),((Le[7]("zAqeqYqsXY",(0x7b),2))))).Trophies then
if(game:GetService(((Le[7]("sRtcscfzsDsqsV",(0x35),4))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9530.0126953125+0x0),
(6.104853630065918+0x1-0x1),(6054.83349609375+0x1-0x1)))>(0xb*0x4+0x6)then
TweenPlayer(CFrame.new(-(9530.0126953125+0x0),(6.104853630065918*1.0),(6054.83349609375+0x1-0x1)));
end
local _VVq8=game.workspace.Map[((Le[7]("zVtDfXttfVfDfsDbsbfqstszzVzq",(0xa0),5)))].Tablet;
if Le[6](Le[10][4])~=1624958794 then error(0xd823) end
for SY2Aj,OCs in pairs(BlankTablets)do
local WCz5=_VVq8[OCs];
if(((1970*3324+2)%43)==0x0)then end
if WCz5.Line.Position.X~=(0xca-0xca)then
repeat
task.wait();
if Le[6](Le[10][1])~=1352694202 then error(0xf9d4) end
fireclickdetector(WCz5.ClickDetector);
until WCz5.Line.Position.X==(0x1e2-0x1e2);
end
end
if Le[6](Le[10][2])~=2028994907 then error(0x8cbe) end
for _dsLJr,J5o6 in pairs(Trophy)do
local re7=game.workspace.Map[((Le[7]("ebebeAesbbRffADRDzDbRVRVYzfz",(0xe1),2)))].Trophies.Quest[J5o6].Handle.CFrame;
if Le[6](Le[10][3])~=3391097834 then error(0x8bcd) end
re7=tostring(re7);
if(((357*1920+6)%60)>=0x3c)then end
re7=(re7:split(((Le[7]("XDXX",(0x99),2)))))[(0x345-0x341)];
if(((2130*3250+3)%60)==0x33)then end
local f6w=((Le[7]("sezAzD",(0x30),6)));
if(((1948*738+3)%41)>=0x29)then end
if re7==((Le[7]("AA",(0xc2),6)))or re7==((Le[7]("zVzR",(0x2b),6)))then
f6w=((Le[7]("RXRb",(0x29),5)));
end
if(((1749*1984+1)%56)==0xf)then end
if not string.find(tostring(_VVq8[_dsLJr].Line.Rotation.Z),f6w)then
repeat
if Le[6](Le[10][4])~=1624958794 then error(0x20dc) end
task.wait();
if(((986*3501+3)%56)==0xc)then end
fireclickdetector(_VVq8[_dsLJr].ClickDetector);
until string.find(tostring(_VVq8[_dsLJr].Line.Rotation.Z),f6w);
print(_dsLJr,f6w);
end
end
elseif not(rIYhE:InvokeServer(((Le[7]("tYRDDRXDfRADAW",(0xe0),3)) .. (Le[7]("zDWYfRWRzDRDVD",(0xe0),3)) .. (Le[7]("DDYDcRbDVRsR",(0xe0),3))),((Le[7]("tVscGDGXqD",(0x5b),1))))).Pipes then
for hVOW,_xDa in pairs(Pipes)do
local xTw=game.workspace.Map[((Le[7]("WecXYqtszttRstWbYeWcGGYsstbR",(0x2),3)))][((Le[7]("VsRsRstRYADADYRbDADc",(0xfd),5)))].ColorFloor.Model[hVOW];
if(((2760*3463+4)%65)==0x9)then end
if xTw.BrickColor.Name~=_xDa then
repeat
task.wait();
if Le[6](Le[10][1])~=1352694202 then error(0x3d62) end
fireclickdetector(xTw.ClickDetector);
until xTw.BrickColor.Name==_xDa;
end
end
end
end
end
if(((1714*2067+5)%47)==0x26)then end
function AutoSoulGuitar()
if(game:GetService(((Le[7]("zVzfzfGX",(0x4c),1)) .. (Le[7]("fzzYstqW",(0x4c),1)) .. (Le[7]("fXzttzqW",(0x4c),1)) .. (Le[7]("fRsWstGD",(0x4c),1)) .. (Le[7]("fX",(0x4c),1))))).Remotes.CommF_:InvokeServer(((Le[7]("GYXXXYcsbcetbcbYAqDAYeYzWV",(0x89),1))),((1<2)))==
((Le[7]("tscAtDseqcqb",(0x96),2)) .. (Le[7]("fAscsfszsRzA",(0x96),2)) .. (Le[7]("fWcAtzttsfVc",(0x96),2)) .. (Le[7]("fWttctsGzczY",(0x96),2)) .. (Le[7]("zqcAsszt",(0x96),2)))then
SiK:Notify({
Title=((Le[7]("ebAVcXbbRDXA",(0xd9),2))),
Content=((Le[7]("tARcDfffRGRGfbYA",(0x65),5)) .. (Le[7]("WtfRYbDffqWzYRzW",(0x65),5)) .. (Le[7]("RzDWfWYqDzfAWXRf",(0x65),5))),
Icon=((Le[7]("qWGccqcY",(0x6c),2))),
Duration=((5+0x18d)-0x18d)
});
if Le[6](Le[10][2])~=2028994907 then error(0x2bbd) end
task.wait((0x256-0x251));
return;
end
if Le[6](Le[10][3])~=3391097834 then error(0x4796) end
if game.Players.LocalPlayer.Data.Fragments.Value<(0x5*0x3e8+0x0)then
task.wait((0x1b0-0x1ae));
if(((3391*1307+1)%27)>=0x1b)then end
SiK:Notify({
Title=((Le[7]("sXAXqezeXeDq",(0xe1),3))),
Content=((Le[7]("fYGfXttY",(0xaf),4)) .. (Le[7]("qtXbDDRc",(0xaf),4)) .. (Le[7]("DXDDtRqY",(0xaf),4)) .. (Le[7]("qRtGGWXV",(0xaf),4)) .. (Le[7]("ffczXA",(0xaf),4))),
Icon=((Le[7]("eRXGGRDG",(0x58),3))),
Duration=(0x2*0x2+0x1)
});
if Le[6](Le[10][4])~=1624958794 then error(0x2337) end
return;
end
if not CheckItemCount(((Le[7]("eWbcbqRDRYWGWGWqtW",(0xd4),1))),(0x53*0x2+0x54))then
task.wait((0x32a-0x328));
if Le[6](Le[10][1])~=1352694202 then error(0x42e3) end
SiK:Notify({
Title=((Le[7]("cWcbXeGGctqf",(0x6d),3))),
Content=((Le[7]("VGDeWcRtVAVqeY",(0x3b),3)) .. (Le[7]("eVfRbcRDqqDYRb",(0x3b),3)) .. (Le[7]("WVYYfsteVRbzDX",(0x3b),3))),
Icon=((Le[7]("AeAfbYDV",(0x12),2))),
Duration=(0x28a-0x285)
});
if Le[6](Le[10][2])~=2028994907 then error(0xea07) end
return;
end
if CheckItemCount(((Le[7]("ftWeYRWeqesVWttXtctGtstYtR",(0xd),4))),(0x102-0x101))and CheckItemCount(((Le[7]("eqezeAAYbbbzDtDebq",(0xcc),6))),((250+0x1c6)-0x1c6))and CheckItemCount(((Le[7]("zftVtAtqfG",(0x9f),5))),(0x58*0x2+0x144))then
(game:GetService(((Le[7]("qWztzbqqqD",(0x59),4)) .. (Le[7]("zYqGzXqbqt",(0x59),4)) .. (Le[7]("qYsszDzYGq",(0x59),4)) .. (Le[7]("zAzt",(0x59),4))))).Remotes.CommF_:InvokeServer(((Le[7]("RRDDRGDtRRYsWGYGWXWtDsWfWz",(0x9),5))),((0x0==0x0)));
(game:GetService(((Le[7]("fbtXsqtstV",(0x75),6)) .. (Le[7]("fcffsVtYse",(0x75),6)) .. (Le[7]("WztRtzstte",(0x75),6)) .. (Le[7]("tssR",(0x75),6))))).Remotes.CommF_:InvokeServer(((Le[7]("YtWVYtWRReWYYeWtYbWGDcfDfX",(0x8f),5))));
if World3 then
GuitarPuzzleProgress();
else
(game:GetService(((Le[7]("zDfctVftzbzD",(0xa9),5)) .. (Le[7]("fWtXfGfeftsz",(0xa9),5)) .. (Le[7]("fetefefAzW",(0xa9),5))))).Remotes.CommF_:InvokeServer(((Le[7]("zstefetbzWzbfczYsb",(0xa9),5))));
end
if Le[6](Le[10][3])~=3391097834 then error(0x2063) end
return;
end
if not CheckItemCount(((Le[7]("bAeGAWGeXztRbcWzAXeGVYseXt",(0x86),3))),(0xd-0xc))then
if World2 then
if CheckNameBoss(((Le[7]("XYXtVbVeVeetDG",(0x33),2)) .. (Le[7]("AtcfeteeRbeYeX",(0x33),2)) .. (Le[7]("bWVebRDqDbDtYe",(0x33),2)) .. (Le[7]("eRDcVeVbeAAfAY",(0x33),2)) .. (Le[7]("eXVVVWeA",(0x33),2))))then
local _O4Vn=CheckNameBoss(((Le[7]("fAXzcVctGXtWcc",(0x99),3)) .. (Le[7]("XcqsfAcsXADWVG",(0x99),3)) .. (Le[7]("tcWfqGRDXbtsAV",(0x99),3)) .. (Le[7]("zVAWVVqtccsDtX",(0x99),3)) .. (Le[7]("VsqXzYRq",(0x99),3))));
if Le[6](Le[10][4])~=1624958794 then error(0x8ffd) end
repeat
if Le[6](Le[10][1])~=1352694202 then error(0xeb56) end
task.wait();
AutoHaki();
if Le[6](Le[10][2])~=2028994907 then error(0x5e88) end
EquipWeapon(_G.Settings.Main[((Le[7]("eeeGRfRRteqcARGRqeqqqtbRseVGXs",(0xf4),3)))]);
_O4Vn.Humanoid.WalkSpeed=(0x194-0x194);
_O4Vn.HumanoidRootPart.Size=Vector3.new((0x372-0x371),(0x238-0x237),(0x2e2-0x2e1));
if Le[6](Le[10][3])~=3391097834 then error(0x54cc) end
TweenPlayer(_O4Vn.HumanoidRootPart.CFrame*Pos);
if Le[6](Le[10][4])~=1624958794 then error(0xc890) end
Attack();
until _O4Vn.Humanoid.Health<=(0x356-0x356)or(not _O4Vn.Parent);
elseif game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("qXsesqsVXtzX",(0x45),4)) .. (Le[7]("sXcsqzzbsWzb",(0x45),4)) .. (Le[7]("tWsRsqse",(0x45),4))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("cqXqXzVWGcVYbscW",(0x8c),1)) .. (Le[7]("ccXDXseVefVqAWbD",(0x8c),1))))then
if((game:GetService(((Le[7]("tqWtWzfWfDtqsVsbsY",(0x23),4))))).Map.DarkbeardArena.Summoner.Detection.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xb9-0xb4)then
EquipWeapon(((Le[7]("AfVsVRVt",(0xae),4)) .. (Le[7]("RcVDeAYG",(0xae),4)) .. (Le[7]("AseAVYeA",(0xae),4)) .. (Le[7]("VVecVRVs",(0xae),4))));
firetouchinterest(game.Players.LocalPlayer.Character[((Le[7]("tzsbsAff",(0x71),6)) .. (Le[7]("DWtYsfYA",(0x71),6)) .. (Le[7]("tAsAtsfY",(0x71),6)) .. (Le[7]("tssbsczV",(0x71),6)))].Handle,
(game:GetService(((Le[7]("ftzDsAzYztzWsRsAsb",(0xb1),5))))).Map.DarkbeardArena.Summoner.Detection,(0x18e-0x18e));
firetouchinterest(game.Players.LocalPlayer.Character[((Le[7]("VqWcRese",(0x7e),3)) .. (Le[7]("qesXzeDX",(0x7e),3)) .. (Le[7]("WGYcGefe",(0x7e),3)) .. (Le[7]("XqWceeAb",(0x7e),3)))].Handle,
(game:GetService(((Le[7]("fWzAsVzDsXztsWsVsG",(0x30),5))))).Map.DarkbeardArena.Summoner.Detection,(0x2c-0x2b));
if Le[6](Le[10][1])~=1352694202 then error(0x9e7c) end
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((Le[7]("DbYcWDYfWbWGtztDtt",(0x96),5))))).Map.DarkbeardArena.Summoner.Detection,(0x20c-0x20c));
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((Le[7]("qeqsGbqzGXcccccfVW",(0x56),2))))).Map.DarkbeardArena.Summoner.Detection,(0x25b-0x25a));
else
if(((1902*361+2)%86)==0x3e)then end
TweenPlayer((game:GetService(((Le[7]("eGeYAXeWezAsAsbDRb",(0xa),2))))).Map.DarkbeardArena.Summoner.Detection.CFrame);
end
else
local CaL6F=DetectChest();
repeat
task.wait();
if Le[6](Le[10][2])~=2028994907 then error(0xc59d) end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-CaL6F.Position).Magnitude<=(0x359-0x357)then
firetouchinterest(CaL6F,game.Players.LocalPlayer.Character.HumanoidRootPart,((0+0x218)-0x218));
if Le[6](Le[10][3])~=3391097834 then error(0x3cd2) end
firetouchinterest(CaL6F,game.Players.LocalPlayer.Character.HumanoidRootPart,(0xfe-0xfd));
end
if(((745*1919+1)%75)==0x28)then end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-CaL6F.Position).Magnitude<=(0x2*0x2+0x1)then
(game:service(((Le[7]("XsqfGqcW",(0xca),5)) .. (Le[7]("GtqVqsGA",(0xca),5)) .. (Le[7]("qAGeGbcW",(0xca),5)) .. (Le[7]("ceqVqfXs",(0xca),5)) .. (Le[7]("qzqqGq",(0xca),5))))):SendKeyEvent(((not(0x1==0x0))),((Le[7]("Ab",(0x3a),2))),(((0x1-0x1)==0x2)),game);
task.wait();
(game:service(((Le[7]("VDVAAXAWbcbcAD",(0xe5),6)) .. (Le[7]("XtXcAcAfbqbbeW",(0xe5),6)) .. (Le[7]("AqefAbAYDq",(0xe5),6))))):SendKeyEvent(((0x0==0x1)),((Le[7]("tR",(0x53),3))),(((1+1)==0x1)),game);
end
InstantTp(CaL6F.CFrame*CFrame.new(((0+0xd3)-0xd3),((1+0x149)-0x149),((0+0x1a7)-0x1a7)));
until not CaL6F or(not CaL6F.Parent)or(not _G.Settings.Items[((Le[7]("eYXqDDRAYqbe",(0xc3),6)) .. (Le[7]("bfebXRDsYqYX",(0xc3),6)) .. (Le[7]("DWDXRzRt",(0xc3),6)))]);
end
else
(game:GetService(((Le[7]("ssszzXzAqDcc",(0x84),2)) .. (Le[7]("ttqezWqGzRGX",(0x84),2)) .. (Le[7]("zXzDqezWqe",(0x84),2))))).Remotes.CommF_:InvokeServer(((Le[7]("RYWeWYfAtqtRtVsYfezAzDGcqAcqqW",(0x40),6))));
end
else
if Le[6](Le[10][4])~=1624958794 then error(0x63f4) end
local _NiT21,_VgT5,rHH=DetectRequestSoulGuitar();
if game.PlaceId==_VgT5 then
if not DetectMob(_NiT21)then
TeleportSpawnMob(_NiT21,_G.Settings.Items[((Le[7]("VVGeGWce",(0x81),4)) .. (Le[7]("AeXbcqGz",(0x81),4)) .. (Le[7]("GRAYVDGz",(0x81),4)) .. (Le[7]("GfGAcscc",(0x81),4)))]);
else
local gv7Z=DetectMob(_NiT21);
if Le[6](Le[10][1])~=1352694202 then error(0xe6e4) end
repeat
if Le[6](Le[10][2])~=2028994907 then error(0xb84f) end
task.wait();
EquipWeapon(_G.Settings.Main[((Le[7]("bWVqVsbYbzAtbXbbXqeYAzAAbVAsRq",(0xea),5)))]);
AutoHaki();
gv7Z.HumanoidRootPart.Size=Vector3.new((0x348-0x347),((1+0x21b)-0x21b),(0x11f-0x11e));
if(((3989*473+6)%31)>=0x1f)then end
PosMon=gv7Z.HumanoidRootPart.CFrame;
MonFarm=gv7Z.Name;
if Le[6](Le[10][3])~=3391097834 then error(0x69aa) end
TweenPlayer(gv7Z.HumanoidRootPart.CFrame*Pos);
Attack();
until not gv7Z or(not gv7Z.Parent)or gv7Z.Humanoid.Health==(0x19c-0x19c)or(not _G.Settings.Items[((Le[7]("bbVAVVVc",(0x63),5)) .. (Le[7]("GAAqezeD",(0x63),5)) .. (Le[7]("eYGXbbeD",(0x63),5)) .. (Le[7]("ezVbeGez",(0x63),5)))]);
end
else
(game:GetService(((Le[7]("btcRzVYGts",(0x4),3)) .. (Le[7]("YtWRWVsGft",(0x4),3)) .. (Le[7]("ztfDqeWqfs",(0x4),3)) .. (Le[7]("YGDt",(0x4),3))))).Remotes.CommF_:InvokeServer(rHH);
end
end
end
if(((510*1582+2)%30)>=0x1e)then end
AutoSoulGuitarToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("cAVfAccqVDGb",(0x97),5)) .. (Le[7]("cAVebzcqbfcD",(0x97),5)) .. (Le[7]("RtYVWtYRsczD",(0x97),5)) .. (Le[7]("WWYcWfYVWq",(0x97),5))),
Desc=((Le[7]("cWVsGsVzGRXqAeszfsWtzVWAtVRqYz",(0x24),1))),
Value=_G.Settings.Items[((Le[7]("WWDcDqRs",(0x81),5)) .. (Le[7]("tYYVRWDV",(0x81),5)) .. (Le[7]("RAtbWXDV",(0x81),5)) .. (Le[7]("RXDXReDX",(0x81),5)))],
Callback=function(i6WL2)
_G.Settings.Items[((Le[7]("fzzVqqqDbYGsczVA",(0x64),1)) .. (Le[7]("scYGXXGcXXXRcGVG",(0x64),1)))]=i6WL2;
StopTween(_G.Settings.Items[((Le[7]("VXDqRfWV",(0xf0),1)) .. (Le[7]("ccYADbYs",(0xf0),1)) .. (Le[7]("AsteYzYs",(0xf0),1)) .. (Le[7]("AWDGDRYR",(0xf0),1)))]);
(getgenv()).SaveSetting();
end
});
if(((2086*2364+5)%76)==0x49)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Items[((Le[7]("bResAYbs",(0xba),1)) .. (Le[7]("GDbDbGAV",(0xba),1)) .. (Le[7]("eVqWeRAV",(0xba),1)) .. (Le[7]("eGezbzAX",(0xba),1)))]then
AutoSoulGuitar();
end
end);
end
end);
AutoRengokuToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("YcfqssYVWVRXtqWWDefY",(0xd9),5)) .. (Le[7]("zVtqGAcVeqefebesVb",(0xd9),5))),
Desc=((Le[7]("zbqqtAXbGqstXqVXqGXqbGGXeDbYcW",(0xe8),2))),
Value=_G.Settings.Items[((Le[7]("DqbzDfDtRtRtRXAYfctqtYYz",(0x89),6)))],
Callback=function(Hoo9)
_G.Settings.Items[((Le[7]("GAcbcYXRXRVRAXRfeVeAefRb",(0x20),2)))]=Hoo9;
StopTween(_G.Settings.Items[((Le[7]("DXeVeYAVWDDWbtbRDeDcDWDA",(0xc0),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("XbGfcDcqAcAbVtbeARAsRzRc",(0x7c),1)))]and World2 then
if(game:GetService(((Le[7]("XWsAcqWfzAeXVz",(0xb5),3))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("GcDDDXRcqzGVttWctWcc",(0x59),3))))or
(game:GetService(((Le[7]("tAGeqtcAXbXbVW",(0x6c),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("sDzVzszXzGzzYsfqstzf",(0xae),5))))then
EquipWeapon(((Le[7]("YDRtDfAYfGfGfRtcsqfD",(0x77),6))));
TweenPlayer(CFrame.new((6571.1201171875+0x1-0x1),(299.23028564453*1.0),-(6967.841796875*1.0)));
elseif(game:GetService(((Le[7]("qAqtGVcfXDXRVRVzVq",(0xe),6))))).Enemies:FindFirstChild(((Le[7]("fGWtfftfsDfDYeqeqAqszf",(0x4e),6))))or
(game:GetService(((Le[7]("WRVRGRRDGDqRADcRGY",(0x90),3))))).Enemies:FindFirstChild(((Le[7]("zefXfttzfGfADcfDztsWsVzYzzzz",(0xa4),5))))then
for WmQco,_TVkLI in pairs((game:GetService(((Le[7]("tbfVfAtcfztbsWsszG",(0x2a),4))))).Enemies:GetChildren())do
if(_TVkLI.Name==((Le[7]("ttsesbzcYcXXqRqWGtGAqc",(0x37),5)))or _TVkLI.Name==((Le[7]("VWeeAcAqAbbzRqfsRcRXDzYbRztb",(0xe0),2))))and _TVkLI.Humanoid.Health>(0x30b-0x30b)then
repeat
(game:GetService(((Le[7]("eeDzDXWXWAWVfzfezfzb",(0xeb),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("XWVGVbetAqbeWXbAbfbVDfRGRGRzWD",(0xed),2)))]);
AutoHaki();
_TVkLI.HumanoidRootPart.Size=Vector3.new((0xa-0x9),((1+0x249)-0x249),((1+0x145)-0x145));
PosMon=_TVkLI.HumanoidRootPart.CFrame;
MonFarm=_TVkLI.Name;
TweenPlayer(_TVkLI.HumanoidRootPart.CFrame*Pos);
Attack();
until(game:GetService(((Le[7]("DqYztbtqzRztzG",(0x22),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("XtcGcWXqXVXqDXetVDXR",(0x81),4))))or
_G.Settings.Items[((Le[7]("ffzeqbqRbRGseYefVcbbAqDW",(0x65),1)))]==((0x0==0x1))or(not _TVkLI.Parent)or _TVkLI.Humanoid.Health<=(0x26f-0x26f);
end
end
else
TweenPlayer(CFrame.new((5439.716796875+0x0),(84.420944213867*1.0),-(6715.1635742188*1.0)));
end
end
end
end);
end);
AutoHallowScytheToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("cebtYtttWDRDzWfVYzGXsGfbXG",(0xae),6)) .. (Le[7]("VWebAfbYAtAAXfRfRtYXYfYY",(0xae),6))),
Desc=((Le[7]("VDYXDteVWsDRAAWVYtbAYbtWDXWRWf",(0x29),4))),
Value=_G.Settings.Items[((Le[7]("YAesAqAAYG",(0x16),2)) .. (Le[7]("ebAGADbYRY",(0x16),2)) .. (Le[7]("VtAYDGWWAW",(0x16),2)) .. (Le[7]("AzbXAs",(0x16),2)))],
Callback=function(_roSt)
_G.Settings.Items[((Le[7]("eWetAXRs",(0x19),2)) .. (Le[7]("esbqRqWz",(0x19),2)) .. (Le[7]("YYeYARbX",(0x19),2)) .. (Le[7]("eAeDbeDf",(0x19),2)) .. (Le[7]("bXbb",(0x19),2)))]=_roSt;
StopTween(_G.Settings.Items[((Le[7]("AbeAeVbcXYez",(0xeb),5)) .. (Le[7]("VbVzVfbcAtXb",(0xeb),5)) .. (Le[7]("beVqeRARbcbc",(0xeb),5)))]);
(getgenv()).SaveSetting();
end
});
AutoWardenSwordToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("XGtRbRbbsWfb",(0xb6),3)) .. (Le[7]("fcRYbRYAbWfb",(0xb6),3)) .. (Le[7]("etcbAGzYDeXf",(0xb6),3)) .. (Le[7]("zteAtGYYYAVW",(0xb6),3))),
Desc=((Le[7]("RescfqDzsbtfWWfbzqWGsYfzYYzfzG",(0xc6),5))),
Value=_G.Settings.Items[((Le[7]("XfqeGbXRARAWVseqbG",(0x75),1)) .. (Le[7]("GDGsVXqeXseXetVA",(0x75),1)))],
Callback=function(TB8H)
_G.Settings.Items[((Le[7]("eecAcfXADYeD",(0x92),4)) .. (Le[7]("XecRXfVqXfDz",(0x92),4)) .. (Le[7]("VXcVXGXXVA",(0x92),4)))]=TB8H;
StopTween(_G.Settings.Items[((Le[7]("DXfYfDtARAsVtGtzfs",(0x1d),5)) .. (Le[7]("YbtGRfsYfGtffcfR",(0x1d),5)))]);
(getgenv()).SaveSetting();
end
});
AutoGetYamaToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("AYzcfcWsfVsR",(0x70),1)) .. (Le[7]("AYzWtzWszqtA",(0x70),1)) .. (Le[7]("tWGVqeXY",(0x70),1))),
Desc=((Le[7]("fADqAYcDeYReXsYRDWeqWzYYAV",(0xab),2)) .. (Le[7]("VzDqcGetDYXVAebDVYDsWqAGGt",(0xab),2))),
Value=_G.Settings.Items[((Le[7]("VYezefetctDeRXRtbc",(0xc6),6)))],
Callback=function(_acOnN)
_G.Settings.Items[((Le[7]("RYzGtVfDzYAeARRsbq",(0x9b),3)))]=_acOnN;
StopTween(_G.Settings.Items[((Le[7]("eAeGAVbXWXAWAtbXYs",(0x9),2)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x8c95) end
AutoGetYamaHopToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("zAefXsqDADVzGVVY",(0xda),4)) .. (Le[7]("cWztVfAqqYARVeGf",(0xda),4)) .. (Le[7]("cqVfDzDfDeRA",(0xda),4))),
Desc=((Le[7]("GWeVAYcYbRRG",(0xfd),4)) .. (Le[7]("GYeVVtcDDYAR",(0xfd),4)) .. (Le[7]("GWDAAGcWDtDG",(0xfd),4)) .. (Le[7]("GRVzeDcYbRDt",(0xfd),4))),
Value=_G.Settings.Items[((Le[7]("bzVVeqbDcYYVRGDsWbsRzVfqtc",(0xb4),1)))],
Callback=function(_u7D)
_G.Settings.Items[((Le[7]("cVcfqsszXRVsVWVfGfbVDcDfAG",(0xd7),6)))]=_u7D;
StopTween(_G.Settings.Items[((Le[7]("RqRDbYeWYeWYWbWDDDsqsszDft",(0x6b),6)))]);
(getgenv()).SaveSetting();
end
});
AutoGetTushitaToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("ceVbGRVXGXcVRbzftcWt",(0x25),1)) .. (Le[7]("bXebsbtXsYsVGAqAqV",(0x25),1))),
Value=_G.Settings.Items[((Le[7]("ttYsWVWsGcsXfbfstssctfzV",(0x1a),4)))],
Callback=function(egD)
_G.Settings.Items[((Le[7]("ztfstVtsXcqXsbsszsqczfGV",(0x3a),4)))]=egD;
StopTween(_G.Settings.Items[((Le[7]("fXqYqDGAeAcbqeGsqcqsGqqq",(0xbd),5)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][1])~=1352694202 then error(0xfc43) end
AutoDragonTridentToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("WscVqAtqXqGbtf",(0xa2),4)) .. (Le[7]("GDzVfWzbcXbWec",(0xa2),4)) .. (Le[7]("VeVVVGVbRYAWec",(0xa2),4)) .. (Le[7]("XtVbVWVbVA",(0xa2),4))),
Desc=((Le[7]("VVVWDeXVAWRsAWADWYRWAYtDYXRGzq",(0xec),6))),
Value=_G.Settings.Items[((Le[7]("sXsqzfGVVscecAcAetVc",(0x50),1)) .. (Le[7]("ffWetfqRqbqeXGcRVs",(0x50),1)))],
Callback=function(gBus)
_G.Settings.Items[((Le[7]("AYXWVGVWRzDqeb",(0xa7),4)) .. (Le[7]("VYVRVAVfRzbqeb",(0xa7),4)) .. (Le[7]("VcVfeqVfVW",(0xa7),4)))]=gBus;
StopTween(_G.Settings.Items[((Le[7]("fAGbfbfGssVfRR",(0x72),3)) .. (Le[7]("fAGAfbtGezAtRW",(0x72),3)) .. (Le[7]("DctGzzetGW",(0x72),3)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x88d5) end
AutoDragonTridentToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("DfWGetRzfRAz",(0xa1),2)) .. (Le[7]("RtbtetRcfcAz",(0xa1),2)) .. (Le[7]("fztRfRsVtsGq",(0xa1),2)) .. (Le[7]("setszA",(0xa1),2))),
Desc=((Le[7]("esAbXtYYbReVRbYYADRbtDbYWzsGRc",(0x81),2))),
Value=_G.Settings.Items[((Le[7]("cWGcGqqsbsGfcYXqcWctcRcDXVcb",(0x49),5)))],
Callback=function(FeGBo)
_G.Settings.Items[((Le[7]("ttzsqGqXWeVAeRAYzzfWzGqctVte",(0x3e),3)))]=FeGBo;
StopTween(_G.Settings.Items[((Le[7]("GWcccqXsAsqfXYcqXWeteReDVVeb",(0xd1),5)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x6f3a) end
AutoSharkSawToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("tWVGcXstVtXVzReDXVqWXb",(0xbf),4)) .. (Le[7]("cfbeAebGAebGfGRXDYbR",(0xbf),4))),
Desc=((Le[7]("sAszfeXcqGtfGzXczqGzAqqcVbARGY",(0xf9),2))),
Value=_G.Settings.Items[((Le[7]("AqXGXbVGReAbebAXebAXWXDebfAW",(0x9d),4)))],
Callback=function(bP9)
_G.Settings.Items[((Le[7]("WYDWRGRWszfGWGWtWGWtqttztAfe",(0xf7),4)))]=bP9;
StopTween(_G.Settings.Items[((Le[7]("VWbcbqAstsYDRqRVDqDVffWYDbRV",(0x79),5)))]);
(getgenv()).SaveSetting();
end
});
AutoPoleToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("zscVAeqzczDGVfXbRWARVzWR",(0x26),6))),
Desc=((Le[7]("cWVVAcctVGqceRceGsebqDctVfGcGX",(0x97),5))),
Value=_G.Settings.Items[((Le[7]("AReqeAbqXfVRbRbzbe",(0xea),5)))],
Callback=function(TfZ)
_G.Settings.Items[((Le[7]("XqqGqbGGAeXYcqcDXV",(0x6d),4)))]=TfZ;
StopTween(_G.Settings.Items[((Le[7]("AcbcbsADVGRRYbWGDA",(0xb2),6)))]);
(getgenv()).SaveSetting();
end
});
if(((3725*2414+1)%31)>=0x1f)then end
AutoDarkDaggerToggle=orTAr.ItemsTab:Toggle({
Title=((Le[7]("YVbceDfc",(0x1d),6)) .. (Le[7]("bYWGbRAV",(0x1d),6)) .. (Le[7]("eAAcWbAW",(0x1d),6)) .. (Le[7]("YDetetWz",(0x1d),6)) .. (Le[7]("AbDq",(0x1d),6))),
Desc=((Le[7]("ReszVRfGbXAsVt",(0x2c),3)) .. (Le[7]("ettcARqAceAtcW",(0x2c),3)) .. (Le[7]("tttqAeYRszYetV",(0x2c),3))),
Value=_G.Settings.Items[((Le[7]("GcsXsRzXVbcD",(0x4f),4)) .. (Le[7]("zcsAzcVccXqW",(0x4f),4)) .. (Le[7]("sfzGzDzq",(0x4f),4)))],
Callback=function(_WDDS1)
_G.Settings.Items[((Le[7]("cYcWcecWGbAsbfAc",(0x87),1)) .. (Le[7]("qqbsGeceeqVtbDAc",(0x87),1)))]=_WDDS1;
StopTween(_G.Settings.Items[((Le[7]("ttYbfces",(0xb5),3)) .. (Le[7]("qfzAtGVD",(0xb5),3)) .. (Le[7]("XtYVRbzf",(0xb5),3)) .. (Le[7]("qfWAsXXf",(0xb5),3)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x10f0) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("DGfDfstD",(0x9e),5)) .. (Le[7]("sqzRtWfe",(0x9e),5)) .. (Le[7]("YWRtzstA",(0x9e),5)) .. (Le[7]("YbtYtzfe",(0x9e),5)))]and World3 then
if(game:GetService(((Le[7]("zczRqqGDcVceXeXWcf",(0x22),6))))).Enemies:FindFirstChild(((Le[7]("GeGVcsXqVc",(0x27),6)) .. (Le[7]("ffGAXqcWXs",(0x27),6)) .. (Le[7]("ffGYXXXRcV",(0x27),6)) .. (Le[7]("ccXqXAGA",(0x27),6))))or
(game:GetService(((Le[7]("RtARseDqcfGRAVcGGs",(0x94),3))))).Enemies:FindFirstChild(((Le[7]("YcYVWYRDYtYztYfRtR",(0x96),5))))then
for FoMEI,F4f in pairs((game:GetService(((Le[7]("VeAqbsAcbebXAGRsRz",(0x75),5))))).Enemies:GetChildren())do
if F4f.Name==(((Le[7]("VsVWVWVR",(0x91),3)) .. (Le[7]("RfqYXWzD",(0x91),3)) .. (Le[7]("RfqRtzbD",(0x91),3)) .. (Le[7]("tzVsDWXR",(0x91),3)) .. (Le[7]("RYzYRD",(0x91),3)))or F4f.Name==((Le[7]("zWGeGqcXcbcAVqVceV",(0x15),6))))and F4f.Humanoid.Health>(0x256-0x256)and
F4f:IsA(((Le[7]("GscfXVXqeR",(0x52),2))))and F4f:FindFirstChild(((Le[7]("YAYDYRWGfefqWzzX",(0xbd),2))))and F4f:FindFirstChild(((Le[7]("sAsssYzzGqsf",(0x53),6)) .. (Le[7]("sWszzDsVzzqt",(0x53),6)) .. (Le[7]("ztqVzfzV",(0x53),6))))then
repeat
(game:GetService(((Le[7]("cDqYGAXAcRcGccXVXzVc",(0x76),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("eqeAefbcbeDYfDDWRGDRYGYAYAWVft",(0xd8),2)))]);
F4f.HumanoidRootPart.Size=Vector3.new(((1+0xf9)-0xf9),(0x359-0x358),(0x1fb-0x1fa));
TweenPlayer(F4f.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Items[((Le[7]("tczXqtqX",(0x5f),1)) .. (Le[7]("WXfcGDGs",(0x5f),1)) .. (Le[7]("zDYAXtqt",(0x5f),1)) .. (Le[7]("zVsGGfGs",(0x5f),1)))]==(((0x1-0x1)==0x2))or F4f.Humanoid.Health<=(0x58-0x58);
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("WbWcYAtDtXtbzXstefXDqbXVXDeVVq",(0xe),1)))]);
TweenPlayer(CFrame.new(-(5344.822265625+0x1-0x1),(423.98541259766+0x1-0x1),-(2725.0930175781+0x1-0x1)));
end
end
end
end);
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("sXsRezcARzsGtAefRG",(0x7a),3)))]and World1 then
pcall(function()
if(game:GetService(((Le[7]("czXAXteeAGAcbcbDAR",(0xe5),6))))).Enemies:FindFirstChild(((Le[7]("DXRbbDeYWeWGWRfftftDft",(0x7e),6))))then
for RQuEy,_dpS in pairs((game:GetService(((Le[7]("fttVtWzXzzqqGqGAqb",(0x47),6))))).Enemies:GetChildren())do
if _dpS.Name==((Le[7]("GVeeVzeReqeVefqWAzVYVA",(0x5e),5)))then
if _dpS:FindFirstChild(((Le[7]("csqAGXcVGfcqcWXe",(0x72),4))))and _dpS:FindFirstChild(((Le[7]("AzbGbcbYDsDRDDWf",(0xf4),2)) .. (Le[7]("ezADDqRDbWDbDsWc",(0xf4),2))))and
_dpS.Humanoid.Health>((0+0x61)-0x61)then
repeat
(game:GetService(((Le[7]("qGqDGbctXccsceVReRXz",(0xa),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("WVWYfqtAtRsscfszzestqeqYqYGDXG",(0x74),2)))]);
_dpS.Humanoid.WalkSpeed=((0+0x153)-0x153);
_dpS.HumanoidRootPart.Size=Vector3.new(((1+0x23b)-0x23b),((1+0x11a)-0x11a),(0x30e-0x30d));
TweenPlayer(_dpS.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("sVzVqqsYfXGWcRXXqD",(0x30),6)))]or(not _dpS.Parent)or _dpS.Humanoid.Health<=((0+0x32b)-0x32b);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("VzeRAXetAYAeXbDVDsYARsYRWRWWWc",(0x98),6)))]);
TweenPlayer(CFrame.new(-(7748.0185546875*1.0),(5606.80615234375+0x0),-(2305.898681640625*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("YGYAWctADfffzYsVqYqqbsqcceVq",(0x12),1)))]and World1 then
pcall(function()
if(game:GetService(((Le[7]("sWtAfVtDfXttfWfVfG",(0xa0),5))))).Enemies:FindFirstChild(((Le[7]("XGVsAXRtezAXbs",(0x26),2))))then
for hDq,_SyfWA in pairs((game:GetService(((Le[7]("ezAAAtDeRGRcYcYDRR",(0xb5),6))))).Enemies:GetChildren())do
if _SyfWA.Name==((Le[7]("VRXfXbqteWAbef",(0xef),6)))then
if _SyfWA:FindFirstChild(((Le[7]("VzetAfbVbqDeRAbc",(0xcd),6))))and _SyfWA:FindFirstChild(((Le[7]("eeAeAsRbDbWX",(0xd5),1)) .. (Le[7]("bVbVeGRRDAYD",(0xd5),1)) .. (Le[7]("VtbGbGDc",(0xd5),1))))and
_SyfWA.Humanoid.Health>(0xd3-0xd3)then
repeat
(game:GetService(((Le[7]("RAfcfVfszezGqqqqXzcY",(0x2e),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("czGfGYGAGXGRqzqXVVXAXWXYcDXYXf",(0x40),5)))]);
_SyfWA.Humanoid.WalkSpeed=(0xfe-0xfe);
_SyfWA.HumanoidRootPart.Size=Vector3.new((0x90-0x8f),(0x23-0x22),(0x1c-0x1b));
TweenPlayer(_SyfWA.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("sWqDGtebGXGXcWcWVbDGXRXWVGbf",(0x3b),2)))]or(not _SyfWA.Parent)or _SyfWA.Humanoid.Health<=
(0x16-0x16);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("VGXRzqqRGGGYRezRWGVDqGqRVGzRsc",(0x28),3)))]);
TweenPlayer(CFrame.new(-(690.33081054688*1.0),(15.09425163269+0x1-0x1),(1582.2380371094*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("XcGXctcXGzbeebbtbcRfRVDeYeYs",(0x7f),1)))]and World1 then
pcall(function()
if(game:GetService(((Le[7]("qezczVqqztqeGRGfGz",(0x58),4))))).Enemies:FindFirstChild(((Le[7]("fbtstAsXsRqRzsGVzc",(0x4c),6))))then
for _s7Zc,_PlI in pairs((game:GetService(((Le[7]("bzVYeqbVAzARbbbqbe",(0xea),5))))).Enemies:GetChildren())do
if _PlI.Name==((Le[7]("cfqAGDqRcecbXqcVXb",(0x6f),4)))then
if _PlI:FindFirstChild(((Le[7]("YYYqYetYfqfsztsX",(0x10),1))))and _PlI:FindFirstChild(((Le[7]("VbbbRDDRWeYG",(0xe3),1)) .. (Le[7]("AAAAYbDbWVWY",(0xe3),1)) .. (Le[7]("ezAXDbRf",(0xe3),1))))and
_PlI.Humanoid.Health>(0x43-0x43)then
repeat
(game:GetService(((Le[7]("DDAYbARADRDGDcRVRzYc",(0xd6),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("XcXGcWezVseVbAActRWWWYWXWetbfe",(0x91),1)))]);
_PlI.Humanoid.WalkSpeed=(0x2ef-0x2ef);
_PlI.HumanoidRootPart.Size=Vector3.new((0x22d-0x22c),(0x2fe-0x2fd),(0x14b-0x14a));
TweenPlayer(_PlI.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("RXDfYVYbWGYGWfWAsDGAfstqtAGG",(0xa6),2)))]or(not _PlI.Parent)or _PlI.Humanoid.Health<=
(0x2f9-0x2f9);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("bGbYbqbfbeAbbeARcYeqAGAqDsRVRA",(0xed),5)))]);
TweenPlayer(CFrame.new(-(5023.38330078125+0x0),(28.65203285217285*1.0),(4332.3818359375+0x1-0x1)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("tzXbVeVzcV",(0x14),6)) .. (Le[7]("csczXcVfcb",(0x14),6)) .. (Le[7]("cDXYcezYeG",(0x14),6)) .. (Le[7]("XfXzXzVb",(0x14),6)))]and World2 then
pcall(function()
if(game:GetService(((Le[7]("YzRfRsYYYbYzfXfAfR",(0x2),4))))).Enemies:FindFirstChild(((Le[7]("fVWVWsfcqfsAtGtAtqsqtD",(0x14),4))))then
for PJqau,W9m in pairs((game:GetService(((Le[7]("qVsGVYsAeGetebqXqz",(0x85),3))))).Enemies:GetChildren())do
if W9m.Name==((Le[7]("AXezbXbGbYARVbReRtYWRz",(0xac),6)))then
if W9m:FindFirstChild(((Le[7]("XXqWGDcRcGceXqXY",(0x77),4))))and W9m:FindFirstChild(((Le[7]("VsDfDGWs",(0xec),1)) .. (Le[7]("ADRADeWW",(0xec),1)) .. (Le[7]("eVRADXYW",(0xec),1)) .. (Le[7]("eARDRsYW",(0xec),1))))and
W9m.Humanoid.Health>(0x149-0x149)then
repeat
(game:GetService(((Le[7]("DeAbbXRXDAbsbzRGRfRz",(0xd3),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("AeeAefVDVReXVGVeXsVfbtbVAcAqAc",(0x63),5)))]);
W9m.Humanoid.WalkSpeed=(0x0-0x0);
W9m.HumanoidRootPart.Size=Vector3.new((0x324-0x323),(0x33c-0x33b),((1+0x26)-0x26));
TweenPlayer(W9m.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("DYDfRcft",(0xea),2)) .. (Le[7]("RDDsfXss",(0xea),2)) .. (Le[7]("tRRcRDYb",(0xea),2)) .. (Le[7]("ReRbReWY",(0xea),2)) .. (Le[7]("DfRRYR",(0xea),2)))]or(not W9m.Parent)or
W9m.Humanoid.Health<=((0+0x24f)-0x24f);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("GbzeGcXGAzXsezcRtbtVRXsGqzDttD",(0x12),3)))]);
TweenPlayer(CFrame.new(-(3914.830322265625*1.0),(123.29389190673828+0x0),-(11516.8642578125+0x1-0x1)));
end
end);
end
end
end);
function CheckTorch()
if(((169*1177+3)%13)==0x2)then end
local _YHW;
if Le[6](Le[10][1])~=1352694202 then error(0x126b) end
if not(game:GetService(((Le[7]("bGesAqAfARbGDeDDDW",(0xc4),4))))).Map.Turtle.QuestTorches.Torch1.Particles.Main.Enabled then
_YHW=((Le[7]("ez",(0x68),2)));
elseif not(game:GetService(((Le[7]("sXtqtctstWsXzbzYzt",(0x36),4))))).Map.Turtle.QuestTorches.Torch2.Particles.Main.Enabled then
_YHW=((Le[7]("eY",(0x88),4)));
elseif not(game:GetService(((Le[7]("VXGRezAVVYcGRAXtRq",(0x1a),3))))).Map.Turtle.QuestTorches.Torch3.Particles.Main.Enabled then
_YHW=((Le[7]("zY",(0x36),3)));
elseif not(game:GetService(((Le[7]("VAXXXeVGXsVAeYetAq",(0x99),4))))).Map.Turtle.QuestTorches.Torch4.Particles.Main.Enabled then
_YHW=((Le[7]("tV",(0x12),1)));
elseif not(game:GetService(((Le[7]("VGbfAcAAbRbbAeAcRW",(0xf3),5))))).Map.Turtle.QuestTorches.Torch5.Particles.Main.Enabled then
_YHW=((Le[7]("st",(0x41),3)));
end
if(((2337*135+2)%73)==0x42)then end
for ldsDi,U98q in next,(game:GetService(((Le[7]("DbRqRRRGReYVYVYsft",(0xd4),2))))).Map.Turtle.QuestTorches:GetChildren()do
if U98q:IsA(((Le[7]("eAezbbDzbsbYDzYs",(0xfd),2))))and string.find(U98q.Name,_YHW)and(not U98q.Particles.Main.Enabled)then
return U98q;
end
end
end
if(((632*3303+1)%89)==0x1e)then end
function CheckNameBoss(Ynp)
if(((4057*1840+3)%53)>=0x35)then end
for LbA,JkQIM in next,game.ReplicatedStorage:GetChildren()do
if JkQIM:IsA(((Le[7]("btDWRXDzWD",(0xf3),2))))and(typeof(Ynp)==((Le[7]("WXtWfzffzA",(0x2b),1)))and table.find(Ynp,JkQIM.Name)or JkQIM.Name==Ynp)and
JkQIM:FindFirstChild(((Le[7]("ARezReGWDGsbRfsG",(0x9a),3))))and JkQIM.Humanoid.Health>(0x373-0x373)then
return JkQIM;
end
end
for _otO,oId4 in next,game.Workspace.Enemies:GetChildren()do
if oId4:IsA(((Le[7]("GeeRqtbGGb",(0x3c),3))))and(typeof(Ynp)==((Le[7]("YAYsYsYeYX",(0x15),5)))and table.find(Ynp,oId4.Name)or oId4.Name==Ynp)and
oId4:FindFirstChild(((Le[7]("qRzXDtbbWGAWDVAt",(0x16),3))))and oId4.Humanoid.Health>(0x1c7-0x1c7)then
return oId4;
end
end
end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("cAVcVqVDefAbVzcVbfDYRVAR",(0xcf),6)))]and World3 then
pcall(function()
if not(game:GetService(((Le[7]("RqRbRsWAfcfXtXtRfY",(0x84),6))))).Map.Turtle:FindFirstChild(((Le[7]("eGVRAXDVbGAebbbzbWDqYD",(0xfc),2))))then
if CheckNameBoss(((Le[7]("qAecesVVbWADtfWV",(0xa8),1)) .. (Le[7]("qAVWGsqXcVXRfftz",(0xa8),1)) .. (Le[7]("GbGtAWAGbRbYDzWc",(0xa8),1))))then
local _BhB=CheckNameBoss(((Le[7]("XqGcGDcVcX",(0x78),4)) .. (Le[7]("GWAGcWXzGY",(0x78),4)) .. (Le[7]("VsAGeVeWAq",(0x78),4)) .. (Le[7]("VfcVAAXqVs",(0x78),4)) .. (Le[7]("qtqsGXcs",(0x78),4))));
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("zqAWcXWtAVffVcDGGDRcAYWeYfYbVt",(0x87),3)))]);
_BhB.Humanoid.WalkSpeed=((0+0x245)-0x245);
_BhB.HumanoidRootPart.Size=Vector3.new((0x35-0x34),(0x195-0x194),(0x234-0x233));
TweenPlayer(_BhB.HumanoidRootPart.CFrame*Pos);
Attack();
until not _BhB or(not _BhB.Parent)or _BhB.Humanoid.Health==(0x0-0x0);
end
elseif CheckNameBoss(((Le[7]("YDzeqbDfbXXWXWVeWYsqsVbRVXqDVzqecWAcbAttqc",(0xda),3)) .. (Le[7]("fDfqsAetYGetbzDezWscGVbRDqcfqYsqssReRXcfsG",(0xda),3))))then
if not game.Players.LocalPlayer.Character:FindFirstChild(((Le[7]("zYtDsqtDXAqbzGzXqbqb",(0x3e),4))))and
(not game.Players.LocalPlayer.Backpack:FindFirstChild(((Le[7]("bceqeDeqYsbzARAWbzbz",(0xb6),4)))))then
TweenPlayer((game:GetService(((Le[7]("RecRAttqqVXRffWGtA",(0x5c),3))))).Map.Waterfall.SecretRoom.Room.Door.Door.Hitbox.CFrame);
else
EquipWeapon(((Le[7]("XYXseAefVYGzDGbtDRAW",(0xd4),6))));
if CheckTorch()then
TweenPlayer((CheckTorch()).CFrame);
end
end
else
SiK:Notify({
Title=((Le[7]("DqDARXDzYRYsYzWRWtWRfest",(0xbd),2))),
Content=((Le[7]("ftRXDRRsRWfbzbYsWftY",(0xcc),2)) .. (Le[7]("DADVYGRRWtzbYYWAts",(0xcc),2))),
Icon=((Le[7]("AWAtAWbq",(0xc9),4))),
Duration=(0x2*0x2+0x1)
});
task.wait((0x36-0x33));
end
end);
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x6c7f) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("VzbsbfAYccYARtRVRbtXWDDcRY",(0xf7),5)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("stsezzqVqeqRqfGsXD",(0x6e),2)) .. (Le[7]("zVzRqAzfqAqDXqcA",(0x6e),2))))).Remotes.CommF_:InvokeServer(((Le[7]("zzzWGXGAcAqccDVqXsVYcf",(0x10),6))),((Le[7]("eGeYeeAWARbYDAAt",(0xda),6))))<(0x14a-0x12c)then
if _G.Settings.Items[((Le[7]("ARXYVqVYRsAYAbAqbG",(0xa6),4)))]then
if not(game:GetService(((Le[7]("tWsAzVsDzXqtGWGVGG",(0xb8),5))))).Enemies:FindFirstChild(((Le[7]("ctXXXcXYVWcz",(0xc),6))))or
(not(game:GetService(((Le[7]("cXqDcDcAXXVXVbbYAR",(0x7e),1))))).Enemies:FindFirstChild(((Le[7]("tbtGsAsXzbzYcc",(0x92),2)))))or
(not(game:GetService(((Le[7]("WcWbWRtefctVzAsRGD",(0xd),1))))).Enemies:FindFirstChild(((Le[7]("YbDzYVYYYc",(0xf8),4)))))then
Hop();
end
end
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Le[7]("zYzeqDGbebqzGGGbec",(0x65),2)))]and World3 then
if(game:GetService(((Le[7]("tqGYqfGeGzGqGGGRqz",(0xbd),5)) .. (Le[7]("sAcfqDGAqVGcGbqD",(0xbd),5))))).Remotes.CommF_:InvokeServer(((Le[7]("VeVGeRefAfVDAsDADVRqbc",(0xca),6))),((Le[7]("cDczVVXseqVzeXbf",(0x2c),2))))>=(0x6*0x2+0x12)then
repeat
wait((0.1+0x0));
fireclickdetector((game:GetService(((Le[7]("qDXtXbeXeDAsbqAbRc",(0x93),1))))).Map.Waterfall.SealedKatana.Handle.ClickDetector);
until(game:GetService(((Le[7]("fWWVfVWGfYfcfA",(0x17),4))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("fezDzWzc",(0xb0),5))))or
(not _G.Settings.Items[((Le[7]("VVeReAebcbbzDtRbAf",(0xcc),6)))]);
elseif string.find(QuestTitle,((Le[7]("XfqcXzXXcDeD",(0x7a),1))))or string.find(QuestTitle,((Le[7]("fssVtzzcsszWsX",(0x58),6))))or
string.find(QuestTitle,((Le[7]("DeWzYDYAYY",(0x16),5))))then
if(game:GetService(((Le[7]("eDVeVbeXeqeDAfAzbc",(0xab),4))))).Enemies:FindFirstChild(((Le[7]("bqeqetAGefes",(0xb0),4))))or
(game:GetService(((Le[7]("DWeRGbRVGcqGAsctGD",(0x92),3))))).Enemies:FindFirstChild(((Le[7]("tqWVWtWefVWWft",(0x10),4))))or
(game:GetService(((Le[7]("eVRRRWWbWfWctVfWzs",(0xef),1))))).Enemies:FindFirstChild(((Le[7]("sWfXfAzAsV",(0x34),1))))then
for vIDHv,XJsW in pairs((game:GetService(((Le[7]("cbqfcVccVzezVXbAAt",(0x82),1))))).Enemies:GetChildren())do
if XJsW.Name==((Le[7]("efAcAGARbYes",(0xdd),6)))or XJsW.Name==((Le[7]("zDtftbtttVtzfz",(0x20),5)))or XJsW.Name==((Le[7]("tRtetzzDsV",(0x68),6)))then
if XJsW:FindFirstChild(((Le[7]("fRVWttRztGfXXVXe",(0x4e),3))))and XJsW:FindFirstChild(((Le[7]("DzAbbVDe",(0xd3),4)) .. (Le[7]("ARAtbDDc",(0xd3),4)) .. (Le[7]("DeAtbcbc",(0xd3),4)) .. (Le[7]("DbbWAzbc",(0xd3),4))))and
XJsW.Humanoid.Health>(0x179-0x179)then
repeat
(game:GetService(((Le[7]("tcqDGVcVGGqXGDqcqWqq",(0x3e),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("WVWsfDfcfzfYRfsRzXqWqXqsGscqGb",(0x33),6)))]);
XJsW.Humanoid.WalkSpeed=(0x5e-0x5e);
XJsW.HumanoidRootPart.Size=Vector3.new((0x1ef-0x1ee),(0x18-0x17),(0x1e9-0x1e8));
TweenPlayer(XJsW.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((Le[7]("VzcqcAXqDVeqVtVAeb",(0x8c),4)))]==((2<1))or XJsW.Humanoid.Health<=(0x3c-0x3c)or(not XJsW.Parent);
end
end
end
end
else
(game:GetService(((Le[7]("fDWYWVWtfe",(0x16),4)) .. (Le[7]("WbWsWqfVfY",(0x16),4)) .. (Le[7]("fbYWWeWbft",(0x16),4)) .. (Le[7]("WXWY",(0x16),4))))).Remotes.CommF_:InvokeServer(((Le[7]("DetGtXfXtGzRtWfetffqtq",(0x1e),5))));
end
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0x609a) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Le[7]("fWqRfGfXfRqV",(0xb3),2)) .. (Le[7]("qcWWfWtXffsV",(0xb3),2)) .. (Le[7]("feWsfDfbzc",(0xb3),2)))]and World1 then
pcall(function()
if(game:GetService(((Le[7]("eVRRRWWbWfWctVfWzs",(0xef),1))))).Enemies:FindFirstChild(((Le[7]("YAWqYctWtbDVfqsWqzGVqAXD",(0xd),1))))then
for _bym,_MGi1l in pairs((game:GetService(((Le[7]("sYzXzfzVzDqbqbGGXq",(0x71),2))))).Enemies:GetChildren())do
if _MGi1l.Name==((Le[7]("DWRWYXRfWVfeqXfVfffztbqX",(0xb2),2)))then
if _MGi1l:FindFirstChild(((Le[7]("fXRWYDWRWGWefqfY",(0x7),4))))and _MGi1l:FindFirstChild(((Le[7]("RfWctbfffszfszGt",(0x1e),1)) .. (Le[7]("DAYDtetRzqzczVqt",(0x1e),1))))and
_MGi1l.Humanoid.Health>(0x5b-0x5b)then
repeat
(game:GetService(((Le[7]("GeVzVXbXbAbVDzDeWfWb",(0xab),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("qVczeGeeVqAcAfRDfzWeWqYRfWfGfz",(0x9b),1)))]);
_MGi1l.Humanoid.WalkSpeed=(0x2b7-0x2b7);
_MGi1l.HumanoidRootPart.Size=Vector3.new((0x29d-0x29c),(0x155-0x154),((1+0x10a)-0x10a));
TweenPlayer(_MGi1l.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Le[7]("eVAWAXAcXVDfRYYVbR",(0xbf),6)) .. (Le[7]("etbVbYDWbqVARtRt",(0xbf),6)))]or(not _MGi1l.Parent)or _MGi1l.Humanoid.Health<=
(0x2da-0x2da);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Le[7]("sWzezzzRqAqGtXcqcYVcXYVeeeebVs",(0xfc),6)))]);
TweenPlayer(CFrame.new((5186.14697265625*1.0),(24.86684226989746+0x0),(832.1885375976562+0x1-0x1)));
end
end);
end
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0x13a8) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Le[7]("DbDsYqfqszYbYRYzsY",(0xcd),2)) .. (Le[7]("DsRcDtDzYffXztYtWf",(0xcd),2)))]then
pcall(function()
if(game:GetService(((Le[7]("zecRDtGqYVWRYfzGzA",(0x7c),3))))).Enemies:FindFirstChild(((Le[7]("YeRfDeDGfYWeDGDqYsWsYY",(0x3),5))))then
for wQX,_WKzf in pairs((game:GetService(((Le[7]("YsWGqqYcqXbebeGbqe",(0x8f),3))))).Enemies:GetChildren())do
if string.find(_WKzf.Name,((Le[7]("ezXWAeVGGYAVXVstbbsXXz",(0xf5),3))))then
repeat
(game:GetService(((Le[7]("fcYVWqtqfXWWWffstRtf",(0x10),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Le[7]("ccqGXWczesVVVAbccRYWDYDXYeYbte",(0x81),1)))]);
AutoHaki();
_WKzf.HumanoidRootPart.Size=Vector3.new((0x1e-0x1d),(0xbd-0xbc),(0x1c-0x1b));
TweenPlayer(_WKzf.HumanoidRootPart.CFrame*Pos);
Attack();
_WKzf.HumanoidRootPart.Transparency=(0x260-0x25f);
until _WKzf.Humanoid.Health<=(0xdf-0xdf)or _G.Settings.Items[((Le[7]("cGcDcsXDbVGR",(0x4e),5)) .. (Le[7]("qGXGXAXDcXbG",(0x4e),5)) .. (Le[7]("XXXscXcXXfXV",(0x4e),5)))]==((0x0==0x1));
end
end
elseif(game:GetService(((Le[7]("fqszGbGqXRXtXG",(0x62),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("zeWXDGGzGfXYWWtXfVAXWGRzctRR",(0xe2),3))))or
(game:GetService(((Le[7]("VVctXtcYVXXWXz",(0x90),4))))).LocalPlayer.Character:FindFirstChild(((Le[7]("fcsAsDstGGqfeDXqqGGfqRqbqeqA",(0x39),5))))then
repeat
TweenPlayer(CFrame.new(-(8932.322265625+0x0),(146.83154296875+0x0),(6062.55078125+0x0)));
wait();
until((CFrame.new((-(8932.322265625+0x0)),(146.83154296875*1.0),(6062.55078125*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3*0x2+0x2);
EquipWeapon(((Le[7]("GzcWeGefVfAGcRWRRfRGWqYAtDfW",(0x9b),1))));
elseif(game:GetService(((Le[7]("GRqWqeqsGA",(0x67),4)) .. (Le[7]("qDqzqGGeGW",(0x67),4)) .. (Le[7]("GDzfqAqDGs",(0x67),4)) .. (Le[7]("qVqW",(0x67),4))))):FindFirstChild(((Le[7]("tbssqWGbeDcbGbqsGfqfGV",(0xbc),5))))then
TweenPlayer(((game:GetService(((Le[7]("tAscszstsX",(0x66),6)) .. (Le[7]("tGtWzXsRzV",(0x66),6)) .. (Le[7]("fssDsszfsV",(0x66),6)) .. (Le[7]("stzD",(0x66),6))))):FindFirstChild(((Le[7]("eGRqDRRetAYGReDfRYDcRA",(0x7d),5))))).HumanoidRootPart
.CFrame*CFrame.new((0x31b-0x319),(0x13*0x1+0x1),(0x1bf-0x1bd)));
end
end);
end
end
end);
StatsSection=orTAr.StatsTab:Section({
Title=((Le[7]("XzYRbbVzYeDz",(0x22),4))),
TextXAlignment=((Le[7]("WtDGWGWs",(0x1),1)))
});
if(((2802*2092+1)%45)==0x7)then end
StatsPointParagraph=orTAr.StatsTab:Paragraph({
Title=((Le[7]("AGqGXRRWszfb",(0x3b),5))),
Desc=((Le[7]("zc",(0xd6),2)))
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
StatsPointParagraph:SetDesc(tostring((game:GetService(((Le[7]("DtReYRRfWWWbtY",(0xce),2))))).LocalPlayer.Data.Points.Value));
end);
end
end);
if(((3969*1199+3)%73)>=0x49)then end
AutoAddMeleeStats=orTAr.StatsTab:Toggle({
Title=((Le[7]("stRRtWqeYW",(0x65),2)) .. (Le[7]("RqtszWYbsW",(0x65),2)) .. (Le[7]("fVzXRztXGG",(0x65),2)) .. (Le[7]("zqtRYt",(0x65),2))),
Value=_G.Settings.Stats[((Le[7]("zsfbtGzb",(0x33),1)) .. (Le[7]("RzzXfGzf",(0x33),1)) .. (Le[7]("RzzzfqzV",(0x33),1)) .. (Le[7]("tYtbDefW",(0x33),1)) .. (Le[7]("fWtXtGsW",(0x33),1)))],
Callback=function(I1H07)
_G.Settings.Stats[((Le[7]("AzfbtetzWV",(0x84),6)) .. (Le[7]("RfbDfefsWV",(0x84),6)) .. (Le[7]("AzWtfAtAtD",(0x84),6)) .. (Le[7]("fcfffctsfA",(0x84),6)))]=I1H07;
end
});
if(((1229*247+2)%59)==0x1a)then end
AutoAddDefenseStats=orTAr.StatsTab:Toggle({
Title=((Le[7]("bctAYVDYzV",(0xeb),6)) .. (Le[7]("fzRGDVsDWV",(0xeb),6)) .. (Le[7]("DbDesGWfDs",(0xeb),6)) .. (Le[7]("WbRVzG",(0xeb),6))),
Value=_G.Settings.Stats[((Le[7]("GtcfccXfbqqfcscXAVqeeW",(0xd0),5)) .. (Le[7]("XYXfXDcqXeAtGRXXceXeVt",(0xd0),5)))],
Callback=function(_nECi)
_G.Settings.Stats[((Le[7]("YcDYsczqzYfz",(0x69),6)) .. (Le[7]("fbfzWbRfsRzc",(0x69),6)) .. (Le[7]("WVDYtDszzXzX",(0x69),6)) .. (Le[7]("sAzqsAqc",(0x69),6)))]=_nECi;
end
});
if(((827*2221+6)%38)>=0x26)then end
AutoAddSwordStats=orTAr.StatsTab:Toggle({
Title=((Le[7]("qVAsVfqAAYbeXzetbVXAVfbcctVfeX",(0x88),5))),
Value=_G.Settings.Stats[((Le[7]("zbfDfstDcf",(0x34),4)) .. (Le[7]("zbtRtscbzR",(0x34),4)) .. (Le[7]("fGfstqsXcf",(0x34),4)) .. (Le[7]("sefRsGtXtR",(0x34),4)))],
Callback=function(m1zX)
_G.Settings.Stats[((Le[7]("YGDAbfDG",(0x6a),3)) .. (Le[7]("GGDbXzRb",(0x6a),3)) .. (Le[7]("YGWAGsRb",(0x6a),3)) .. (Le[7]("AcfXAtWc",(0x6a),3)) .. (Le[7]("AqDAXttc",(0x6a),3)))]=m1zX;
end
});
if(((3627*472+3)%45)==0x12)then end
AutoAddGunStats=orTAr.StatsTab:Toggle({
Title=((Le[7]("AzAfWtRRAWtRRWDszcWsYRqttWfGcW",(0xb4),6))),
Value=_G.Settings.Stats[((Le[7]("AGDseeztDAzf",(0x17),3)) .. (Le[7]("RXtWtbWDRbYs",(0x17),3)) .. (Le[7]("VcfWWeztsVsY",(0x17),3)))],
Callback=function(NiMzO)
_G.Settings.Stats[((Le[7]("bcVXVReXYbDW",(0xaf),4)) .. (Le[7]("VzeVRtbWeces",(0xaf),4)) .. (Le[7]("RXAeVRAGeXeR",(0xaf),4)))]=NiMzO;
end
});
if(((3465*2908+6)%19)==0x11)then end
AutoAddDevilFruitStats=orTAr.StatsTab:Toggle({
Title=((Le[7]("GzqGYttbtR",(0xa8),3)) .. (Le[7]("fReeYzzGtt",(0xa8),3)) .. (Le[7]("bsWAARXVbz",(0xa8),3)) .. (Le[7]("ssVeqR",(0xa8),3))),
Value=_G.Settings.Stats[((Le[7]("RYWWWetWDbtW",(0x17),1)) .. (Le[7]("WzYYsGzqfcsf",(0x17),1)) .. (Le[7]("WcYcsGzctesz",(0x17),1)) .. (Le[7]("WcWYsGsbtXzW",(0x17),1)) .. (Le[7]("YzWt",(0x17),1)))],
Callback=function(wqk)
_G.Settings.Stats[((Le[7]("AqDDVqVcVDDX",(0x34),2)) .. (Le[7]("cWVXAWRAeRAq",(0x34),2)) .. (Le[7]("cfXAARRAeGeW",(0x34),2)) .. (Le[7]("VqXVefRAVReW",(0x34),2)) .. (Le[7]("VYeq",(0x34),2)))]=wqk;
end
});
if(((632*2650+5)%41)==0x5)then end
PointStats=(0x7e-0x7d);
StatsPointToAddSlider=orTAr.StatsTab:Slider({
Title=((Le[7]("qGeWbeeRcbGe",(0xc),1))),
Step=(0xe9-0xe8),
Value={
Min=(0x262-0x261),
Max=(0x187-0x123),
Default=PointStats
},
Callback=function(Uag)
PointStats=Uag;
end
});
spawn(function()
while wait((0.2*1.0))do
if game.Players.localPlayer.Data.Points.Value>=PointStats then
if _G.Settings.Stats[((Le[7]("YXYYYDWAzARcWVYRsYDY",(0xd),5)) .. (Le[7]("DbWXWRWfzADqYVYfWsWV",(0xd),5)))]then
local Cwgk8={
[(0x4-0x3)]=((Le[7]("zbftzDtzstGfqAcz",(0x3c),1))),
[(0x40-0x3e)]=((Le[7]("sGfsfftDtt",(0x2a),4))),
[(0x2*0x1+0x1)]=PointStats
};
(game:GetService(((Le[7]("zRqeGcGqqA",(0x43),6)) .. (Le[7]("zVzsGAqfGb",(0x43),6)) .. (Le[7]("zGqWGGGzqb",(0x43),6)) .. (Le[7]("GqGW",(0x43),6))))).Remotes.CommF_:InvokeServer(unpack(Cwgk8));
end
if _G.Settings.Stats[((Le[7]("zXGWtXtetWGA",(0xa1),2)) .. (Le[7]("fstAzscRsfzX",(0xa1),2)) .. (Le[7]("sGGWtttAsczc",(0xa1),2)) .. (Le[7]("fzteszsX",(0xa1),2)))]then
local ZZrtZ={
[(0x9e-0x9d)]=((Le[7]("XscqceXscVczczcs",(0x7b),4))),
[(0x12-0x10)]=((Le[7]("GGqYGAcAcfXVef",(0x58),2))),
[(0x45-0x42)]=PointStats
};
(game:GetService(((Le[7]("RRRtYqWcff",(0xda),2)) .. (Le[7]("RsYVRfWAWW",(0xda),2)) .. (Le[7]("YGRbYGYXfW",(0xda),2)) .. (Le[7]("WcWb",(0xda),2))))).Remotes.CommF_:InvokeServer(unpack(ZZrtZ));
end
if _G.Settings.Stats[((Le[7]("RXeGzYDVzt",(0x16),3)) .. (Le[7]("YVYezWRezt",(0x16),3)) .. (Le[7]("RXsGRYceRs",(0x16),3)) .. (Le[7]("YAsqYWRVtf",(0x16),3)))]then
local Wg3={
[(0x288-0x287)]=((Le[7]("AWVXVqbGbGbcbAAG",(0xe9),5))),
[(0x49-0x47)]=((Le[7]("AXVVeGeXAA",(0xb2),4))),
[(0x63-0x60)]=PointStats
};
(game:GetService(((Le[7]("zYsfsAszzb",(0x48),4)) .. (Le[7]("sRzqsczAzf",(0x48),4)) .. (Le[7]("zRttsbsRzz",(0x48),4)) .. (Le[7]("sesf",(0x48),4))))).Remotes.CommF_:InvokeServer(unpack(Wg3));
end
if _G.Settings.Stats[((Le[7]("WGRAYcYARf",(0x2),1)) .. (Le[7]("WGDbWcsRzW",(0x2),1)) .. (Le[7]("DeDtzARYfD",(0x2),1)) .. (Le[7]("RGRbYe",(0x2),1)))]then
local BEe={
[(0x1c-0x1b)]=((Le[7]("DGAXADDGAbbcbcbG",(0xbe),4))),
[((2+0x292)-0x292)]=((Le[7]("VeDYRc",(0xfd),5))),
[(0x2*0x1+0x1)]=PointStats
};
(game:GetService(((Le[7]("qRefWGeA",(0x8c),3)) .. (Le[7]("DDVttGse",(0x8c),3)) .. (Le[7]("DDAsYGce",(0x8c),3)) .. (Le[7]("WRVtfqDe",(0x8c),3)) .. (Le[7]("ce",(0x8c),3))))).Remotes.CommF_:InvokeServer(unpack(BEe));
end
if _G.Settings.Stats[((Le[7]("XVefGVGAGfeb",(0x60),2)) .. (Le[7]("zzGbXzAYctXV",(0x60),2)) .. (Le[7]("qqqYXtAYcecz",(0x60),2)) .. (Le[7]("GVqDXqAYGtcz",(0x60),2)) .. (Le[7]("GscV",(0x60),2)))]then
local _XdN1={
[((1+0x1f)-0x1f)]=((Le[7]("qbqYqsGtqbcVctGX",(0x25),6))),
[(0x2f3-0x2f1)]=((Le[7]("GqccebVcVsXXVqDWRRWAYA",(0x9e),1))),
[(0x27a-0x277)]=PointStats
};
(game:GetService(((Le[7]("YDRYRVRt",(0xf6),4)) .. (Le[7]("RGRfYXRe",(0xf6),4)) .. (Le[7]("ReRWWGRe",(0xf6),4)) .. (Le[7]("DWDtYXYc",(0xf6),4)) .. (Le[7]("Re",(0xf6),4))))).Remotes.CommF_:InvokeServer(unpack(_XdN1));
end
end
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0xd704) end
RaidSection=orTAr.RaidTab:Section({
Title=((Le[7]("YtsDRGtqscYX",(0x6d),2))),
TextXAlignment=((Le[7]("feGRqRGA",(0x69),1)))
});
if(((1843*3450+4)%57)==0x23)then end
TimeRaidParagraph=orTAr.RaidTab:Paragraph({
Title=((Le[7]("qDRGGXeRYsGcRYWsXefYRztV",(0xa5),3))),
Desc=((Le[7]("ARAqDD",(0xbd),6)))
});
if Le[6](Le[10][2])~=2028994907 then error(0x45fb) end
IslandRaidParagraph=orTAr.RaidTab:Paragraph({
Title=((Le[7]("eWeARXecbcYs",(0x2e),6))),
Desc=((Le[7]("AsAeDt",(0xb8),6)))
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if(game:GetService(((Le[7]("eAAzAGDVRzDeDb",(0xfb),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((2-1)==0x1))then
TimeRaidParagraph:SetDesc((game:GetService(((Le[7]("RfYeYbWYYefzfR",(0x18),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer
.Text);
else
TimeRaidParagraph:SetDesc(((Le[7]("cqGbcVVectqXRftqtzWbscWX",(0x2b),1))));
end
end
end);
end);
if(((773*2453+3)%60)>=0x3c)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("fsqAGRGecRXRGDXfVYVWVe",(0x4),6))))then
IslandRaidParagraph:SetDesc(((Le[7]("WXsWqbfczWzcRADA",(0x94),4))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("XAqqXbXzGGcAXscsccctbc",(0x4c),5))))then
IslandRaidParagraph:SetDesc(((Le[7]("fzfVAfAbYVAXDXWz",(0x1d),6))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("eeVWVDecbcVteRARAGbqYA",(0xa3),4))))then
IslandRaidParagraph:SetDesc(((Le[7]("cGqeXGbDcGXfeAeY",(0x2e),1))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("bfeGVsAcesesDzbWbtDfYc",(0x4),2))))then
IslandRaidParagraph:SetDesc(((Le[7]("tqfbAzAYYbAADAfc",(0x1a),6))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("AXeReAAqDqeWAbbbAzbsWA",(0xb1),4))))then
IslandRaidParagraph:SetDesc(((Le[7]("tDGqcfsbcqGbWWYz",(0xb9),4))));
else
IslandRaidParagraph:SetDesc(((Le[7]("DGfAsbYeDzYAzfRfeq",(0x8b),1))));
end
end
end);
end);
if Le[6](Le[10][3])~=3391097834 then error(0x3094) end
function NextRaidIsland()
if(((839*114+5)%86)==0x54)then end
local _T3K=CFrame.new((0x19f-0x19f),((35+0x2b9)-0x2b9),(0x281-0x281));
if(((1126*482+3)%55)>=0x37)then end
if(game:GetService(((Le[7]("AfeeebVYeeezeR",(0x60),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((0x1+0x0)==0x1))then
if(game:GetService(((Le[7]("XcGzcGctcYXcVAVRVf",(0x85),4)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("ffARbGsetReteqYb",(0xcc),3))))then
TweenPlayer(((game:GetService(((Le[7]("GDqeqbGXGqGDcfczXc",(0x6b),4)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("WGYezcqeqGGeceqV",(0x3c),6))))).CFrame*
_T3K);
elseif(game:GetService(((Le[7]("VDbtbbRXRDYsWqYbtc",(0xd3),1)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("qfVWVbbzbzAqtbts",(0xad),1))))then
TweenPlayer(((game:GetService(((Le[7]("ftzDsAzYztzWsRsAsb",(0x31),5)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("fDsXYAYXWbWXWXsV",(0xcb),2))))).CFrame*
_T3K);
elseif(game:GetService(((Le[7]("DGAsbqbfbRDGReRDRW",(0xd4),4)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("GcstzRqRqGGqeRVW",(0x57),4))))then
TweenPlayer(((game:GetService(((Le[7]("YfWeWsWAWYfRfRtXzc",(0xaf),2)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("ffYbWXfXWWfYGXqe",(0x11),4))))).CFrame*
_T3K);
elseif(game:GetService(((Le[7]("zVzRzWGbGfGcXVcWes",(0x4f),1)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("DVXqzWYsfeRDtssq",(0x8b),3))))then
TweenPlayer(((game:GetService(((Le[7]("tGWsfqfffRtGsesDsW",(0x24),4)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("GXcVXDXqcqczADbb",(0xd1),5))))).CFrame*
_T3K);
elseif(game:GetService(((Le[7]("DzRDYGRRRtYfYfWAte",(0xcc),2)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("AVbfXzXfeqVfVfbt",(0x32),2))))then
TweenPlayer(((game:GetService(((Le[7]("zRsAsDzVzGzRqtGqGX",(0x4c),4)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("RDRqttzqsfqqGqsz",(0x51),6))))).CFrame*
_T3K);
end
end
end
if(((1593*3511+1)%21)>=0x15)then end
function CheckMonRaids()
for zbEIT,_uEwZ in pairs((game:GetService(((Le[7]("sWzVztzezRqDqDGcXG",(0x70),2))))).Enemies:GetChildren())do
if(_uEwZ.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((300+0x4a)-0x4a)then
return(((2-1)==0x1));
else
if Le[6](Le[10][4])~=1624958794 then error(0x8c50) end
return((0x0==0x1));
end
end
end
if Le[6](Le[10][1])~=1352694202 then error(0x40a1) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((Le[7]("YVWcWXYtDVtfsYzVfR",(0x6f),6)))]and(World2 or World3)then
if(game:GetService(((Le[7]("DGfcVctVAVAbte",(0x2f),3))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((not(0x1==0x0)))then
if CheckMonRaids()then
for f1u,WXT in pairs((game:GetService(((Le[7]("fXfYtGsRzezAqAqfzt",(0x51),6))))).Enemies:GetChildren())do
if WXT:FindFirstChild(((Le[7]("WtWzfqfDtftbtAqY",(0xa6),2))))and WXT:FindFirstChild(((Le[7]("GscAXtcfcVcDctce",(0x53),5)) .. (Le[7]("qVXfXzXRGYcAXAXe",(0x53),5))))and
WXT.Humanoid.Health>(0x2c8-0x2c8)then
if(WXT.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((500+0x256)-0x256)then
pcall(function()
repeat
wait();
Attack();
EquipWeapon(_G.Settings.Main[((Le[7]("ReDDDARcRRDtYGYbzqWsWeWsWVWYfq",(0xe4),4)))]);
TweenPlayer(WXT.HumanoidRootPart.CFrame*Pos);
AutoHaki();
WXT.Humanoid.WalkSpeed=(0x0-0x0);
WXT.HumanoidRootPart.Size=Vector3.new((0x24-0x23),(0x25-0x24),(0x330-0x32f));
until not _G.Settings.Raid[((Le[7]("VXDqRfWVssRXtefszs",(0xf0),1)))]or(not WXT.Parent)or WXT.Humanoid.Health<=
((0+0x318)-0x318);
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
if Le[6](Le[10][2])~=2028994907 then error(0x5cc9) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Raid[((Le[7]("VRGYcqcYbseGVbVVVs",(0x86),4)))]and(World2 or World3)then
if(game:GetService(((Le[7]("YqDzWbWqtRtttG",(0x2),1))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((1+1)==0x1))then
if not game.Workspace.Map.RaidMap:FindFirstChild(((Le[7]("eWczcfVqXfXfAteReWAYDq",(0x26),2))))and
(game:GetService(((Le[7]("DzRbYWRsWtWRtf",(0xcc),2))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("RRbefYfDtRtfsbzWsb",(0x63),6)) .. (Le[7]("fefbfztXsDzVsszt",(0x63),6))))or
(game:GetService(((Le[7]("zVzWsWqVGeGGce",(0x4e),1))))).LocalPlayer.Character:FindFirstChild(((Le[7]("sztbsbssstzY",(0x3e),4)) .. (Le[7]("tAcbzzsDzXsR",(0x3e),4)) .. (Le[7]("tXsVsVsDsA",(0x3e),4))))then
if World2 then
fireclickdetector((game:GetService(((Le[7]("feYRWtWqzVbRzfGGDA",(0xc),3))))).Map.CircleIsland.RaidSummon2.Button.Main
.ClickDetector);
elseif World3 then
(game:GetService(((Le[7]("VfVzAGbW",(0x2b),2)) .. (Le[7]("VVesAXAV",(0x2b),2)) .. (Le[7]("VVAfAcAD",(0x2b),2)) .. (Le[7]("eGeseVes",(0x2b),2)) .. (Le[7]("AD",(0x2b),2))))).Remotes.CommF_:InvokeServer(((Le[7]("cAXVXzXsctXAXAbYecVtVVecesVsVz",(0xd4),5))),
Vector3.new(-(5083.26025390625*1.0),(314.6056823730469+0x0),-(3175.673095703125+0x1-0x1)));
fireclickdetector((game:GetService(((Le[7]("cGqAcscVXGVeVRbDAW",(0x7c),1))))).Map[((Le[7]("AcWXzGfqcsVtWDWfcYDWRY",(0x41),3)))].RaidSummon2.Button.Main
.ClickDetector);
end
end
end
end
end);
end
end);
Raidslist={};
RaidsModule=require(game.ReplicatedStorage.Raids);
for _jiM,TQlFr in pairs(RaidsModule.raids)do
table.insert(Raidslist,TQlFr);
end
for BH29,_vJbbv in pairs(RaidsModule.advancedRaids)do
table.insert(Raidslist,_vJbbv);
end
ChooseChipRaidDropdown=orTAr.RaidTab:Dropdown({
Title=((Le[7]("cbVWVGcXVRGAeWGfGs",(0x17),5))),
Values=Raidslist,
Value=_G.Settings.Raid[((Le[7]("XVcbceXGXDcfVqVADzbGeGeeeX",(0x83),4)))],
Callback=function(_c1Tk)
_G.Settings.Raid[((Le[7]("AeeAefVDVReXVGVeXseDbqbfAc",(0xe3),5)))]=_c1Tk;
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((Le[7]("RGAcADbcfARRDzDfRA",(0xce),4)))]and(World2 or World3)then
if not(game:GetService(((Le[7]("tVtftDzesAzYsb",(0x60),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("zDsszVsbGsqWXGbqqs",(0x47),1)) .. (Le[7]("fcztsXsWGVqcXVcq",(0x47),1))))or
(not(game:GetService(((Le[7]("ADbqDVbbRARcWe",(0xf3),2))))).LocalPlayer.Character:FindFirstChild(((Le[7]("AGGbcfcq",(0xea),3)) .. (Le[7]("eeDbXtDX",(0xea),3)) .. (Le[7]("bqbbWtfG",(0xea),3)) .. (Le[7]("fGfbGtsX",(0xea),3)) .. (Le[7]("Gc",(0xea),3)))))then
if not(game:GetService(((Le[7]("sRtVfYtsfGtzftfYfX",(0x9f),5)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("VRDsRARARYRefstY",(0x7e),5))))then
(game:GetService(((Le[7]("RYWcYDWXfcfstWtRfz",(0x7a),6)) .. (Le[7]("YXYsWGfWtGtzfbsG",(0x7a),6))))).Remotes.CommF_:InvokeServer(((Le[7]("fRtzfAzVsszfztzb",(0x52),6))),((Le[7]("AcbYbzbzDtYA",(0xff),2))),
_G.Settings.Raid[((Le[7]("RtYsYVYqYGfWtRttRAzqtDfVtY",(0x17),5)))]);
end
end
end
end
end);
end);
AutoRaidToggle=orTAr.RaidTab:Toggle({
Title=((Le[7]("qAtWVcGXGGAqcRGVbDVAcfRA",(0x49),6))),
Value=_G.Settings.Raid[((Le[7]("WVVGYYDVDVRtGbAcqs",(0xe5),3)))],
Callback=function(Szb)
_G.Settings.Raid[((Le[7]("GqXGVXVeXtVcAcRzDt",(0xa1),1)))]=Szb;
StopTween(_G.Settings.Raid[((Le[7]("cAczXRczGXbVbDAeRW",(0x8b),1)))]);
(getgenv()).SaveSetting();
end
});
AutoAwakeningToggle=orTAr.RaidTab:Toggle({
Title=((Le[7]("RcsYfYWAffRGfVWDRWsfbsbR",(0x78),1))),
Value=_G.Settings.Raid[((Le[7]("esAsAzDqbGYstADsRqRAtG",(0xe6),2)))],
Callback=function(_p2Zp)
_G.Settings.Raid[((Le[7]("WcDXDRRXsbfWRYWeWqWWWb",(0xef),4)))]=_p2Zp;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((Le[7]("XzVzeqAGecDzWbAzbGbbWc",(0x5),2)))]then
pcall(function()
(game:GetService(((Le[7]("RXtGtbzAsV",(0x31),1)) .. (Le[7]("YctetXzzsR",(0x31),1)) .. (Le[7]("RcfqfDsDsf",(0x31),1)) .. (Le[7]("YAtG",(0x31),1))))).Remotes.CommF_:InvokeServer(((Le[7]("eAecAVAVbXbcRGAV",(0xd4),6))),((Le[7]("bDDDDRRYDWfD",(0xef),2))));
end);
end
end
end);
PriceDevilFruitToUnstoreSlider=orTAr.RaidTab:Slider({
Title=((Le[7]("YbYYWWzzYXRsGbetAscYGzqs",(0xb1),1))),
Value={
Min=((1+0x33d)-0x33d),
Max=(0x1443fd00-0x13ab6680),
Default=_G.Settings.Raid[((Le[7]("bqAzbXbV",(0xee),5)) .. (Le[7]("VeXtesbc",(0xee),5)) .. (Le[7]("eAbVbAXb",(0xee),5)) .. (Le[7]("AAAzAzbs",(0xee),5)) .. (Le[7]("eV",(0xee),5)))]
},
Callback=function(_Flos)
_G.Settings.Raid[((Le[7]("qYWRXezGcXfGsztfbD",(0x82),3)) .. (Le[7]("YDsbYVecRXbWXtsW",(0x82),3)))]=_Flos;
(getgenv()).SaveSetting();
end
});
AutoUnstoreDevilFruitToggle=orTAr.RaidTab:Toggle({
Title=((Le[7]("fDstRRtWqeYW",(0x65),2)) .. (Le[7]("WAzqRRszztYs",(0x65),2)) .. (Le[7]("tcfRRRsRssYt",(0x65),2))),
Value=_G.Settings.Raid[((Le[7]("ssfqtcsqsDqDqDVqGbcX",(0x37),1)) .. (Le[7]("ftfbftWVfGqDGDqRcb",(0x37),1)))],
Callback=function(_lbuNo)
_G.Settings.Raid[((Le[7]("qecXXRXXcWXXeW",(0xd6),5)) .. (Le[7]("bqqRczXGctctGs",(0xd6),5)) .. (Le[7]("GAXzXzcsXq",(0xd6),5)))]=_lbuNo;
(getgenv()).SaveSetting();
end
});
function GetFruitsInfo()
if(((244*3540+2)%52)==0x5)then end
for O2fT5,hDkV in pairs((game:GetService(((Le[7]("AWeVAVeGAYAcAA",(0xb7),4))))).LocalPlayer.Backpack:GetChildren())do
if string.find(hDkV.Name,((Le[7]("VVeRffVqeb",(0xcc),3))))then
return(((2-1)==0x1));
end
end
for _IBq,xAeyF in pairs((game:GetService(((Le[7]("YDWqfVWbtAtcze",(0xb3),2))))).LocalPlayer.Character:GetChildren())do
if string.find(xAeyF.Name,((Le[7]("etXAXDVRVX",(0x9f),4))))then
return(((2-1)==0x1));
end
end
return((2<1));
end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Raid[((Le[7]("ecfVeeYbbe",(0xdf),3)) .. (Le[7]("zcfbAqGbqb",(0xdf),3)) .. (Le[7]("fqDGYVtbVb",(0xdf),3)) .. (Le[7]("fVzVGAqb",(0xdf),3)))]then
fruit=(game:GetService(((Le[7]("cWqRczXs",(0x79),1)) .. (Le[7]("GqqzXscA",(0x79),1)) .. (Le[7]("GfqDqfcA",(0x79),1)) .. (Le[7]("GAGsXsXe",(0x79),1)) .. (Le[7]("Gf",(0x79),1))))).Remotes.CommF_:InvokeServer(((Le[7]("zbDtAbss",(0x67),3)) .. (Le[7]("DeRfeAbs",(0x67),3)) .. (Le[7]("zVstfbtz",(0x67),3)) .. (Le[7]("zeRtGAzf",(0x67),3)) .. (Le[7]("qAtz",(0x67),3))));
for _ysss4,EHK16 in pairs(fruit)do
if EHK16.Price<_G.Settings.Raid[((Le[7]("befXfYtRsWtc",(0x75),6)) .. (Le[7]("befYtqsAtsfA",(0x75),6)) .. (Le[7]("tctqsesWfD",(0x75),6)))]then
if not GetFruitsInfo()then
(game:GetService(((Le[7]("WcWDYYWWWtWc",(0xe),5)) .. (Le[7]("DGYRWzWXDbYe",(0xe),5)) .. (Le[7]("DzYzWWWqWG",(0xe),5))))).Remotes.CommF_:InvokeServer(((Le[7]("ceqbGYGfXzGDGYcWce",(0x6d),4))),EHK16.Name);
end
end
end
end
end);
end
end);
TeleportTolabButton=orTAr.RaidTab:Button({
Title=((Le[7]("eXXVRYXzVbWRbRRsfz",(0xc),6)) .. (Le[7]("VbeYRYVYbGWRbbRqtq",(0xc),6))),
Callback=function()
if World2 then
TweenPlayer(CFrame.new(-(6438.73535+0x0),(250.645355*1.0),-(4501.50684+0x1-0x1)));
elseif World3 then
TweenPlayer(CFrame.new(-(5017.40869+0x1-0x1),(314.844055+0x1-0x1),-(2823.0127+0x0),-(0.925743818+0x0),(4.48217499e-8+0x1-0x1),-(0.378151238+0x1-0x1),
(4.55503146e-9+0x0),(0x21f-0x21e),(1.07377559e-7*1.0),(0.378151238+0x0),(9.7681621e-8+0x1-0x1),-(0.925743818+0x1-0x1)));
end
end
});
if(((2407*3748+2)%16)>=0x10)then end
LawRaidSection=orTAr.RaidTab:Section({
Title=((Le[7]("fbqcYWsYzfWtGezAtX",(0x3e),2))),
TextXAlignment=((Le[7]("VbXXXbcs",(0x8f),4)))
});
AutoLawRaidToggle=orTAr.RaidTab:Toggle({
Title=((Le[7]("ctsezYbGRDXbWRGfWqezbVWtVqDRbA",(0x7),3))),
Value=_G.Settings.Raid[((Le[7]("GtcWcfcAzteteqVV",(0xff),6)))],
Callback=function(rcO)
_G.Settings.Raid[((Le[7]("qqcDXGAXGcefeXeX",(0xd8),5)))]=value;
StopTween(_G.Settings.Raid[((Le[7]("WefXfVWsRezesDtf",(0x67),6)))]);
(getgenv()).SaveSetting();
end
});
if(((4035*2856+4)%41)==0x8)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((Le[7]("VqVceGAbYqeqAtDR",(0x23),2)))]then
if not(game:GetService(((Le[7]("fqDDXGDDfGVRVc",(0xb8),3))))).LocalPlayer.Character:FindFirstChild(((Le[7]("zRYGzARzGVXfAcGWGc",(0x39),3))))and
(not(game:GetService(((Le[7]("fbsAGfqRqAcVXY",(0x5b),1))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("WRRDDtRRDbDADYWAYf",(0x84),5)))))and
(not(game:GetService(((Le[7]("VzXfXsVYVbVzAXAAAR",(0xa2),4))))).Enemies:FindFirstChild(((Le[7]("zYqsGAqzXR",(0x70),2)))))and
(not(game:GetService(((Le[7]("YeVRsfGGDA",(0x5c),3)) .. (Le[7]("betRYfeGRe",(0x5c),3)) .. (Le[7]("ceYDGtqqRA",(0x5c),3)) .. (Le[7]("GGte",(0x5c),3))))):FindFirstChild(((Le[7]("RtWGWRWctf",(0xcd),2)))))then
wait((0.3*1.0));
(game:GetService(((Le[7]("DXDbDYRfWA",(0xf0),2)) .. (Le[7]("DDDsDAYqYe",(0xf0),2)) .. (Le[7]("DWDGDWDtWe",(0xf0),2)) .. (Le[7]("RfYG",(0xf0),2))))).Remotes.CommF_:InvokeServer(((Le[7]("qsGecRqD",(0x31),6)) .. (Le[7]("qfGRGzXG",(0x31),6)) .. (Le[7]("GqqAcGXD",(0x31),6)) .. (Le[7]("qzcAGsXt",(0x31),6))),((Le[7]("eDAAAsbYbebRDzRqWX",(0xf8),2))),
((Le[7]("YD",(0xd5),4))));
(game:GetService(((Le[7]("fcWVYsWbWzfY",(0x10),4)) .. (Le[7]("WXYeWRWzteWR",(0x10),4)) .. (Le[7]("YeYbWtWffX",(0x10),4))))).Remotes.CommF_:InvokeServer(((Le[7]("GYcbctXzVqVbeWXY",(0xff),6)) .. (Le[7]("GtXVcfVWVcXDeXAY",(0xff),6))),((Le[7]("AteAAGebezbqbqbVbc",(0xb6),4))),
((Le[7]("qX",(0x31),4))));
end
end
end
end);
end);
if(((2442*851+6)%21)==0x13)then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Raid[((Le[7]("ceXXXVcsqeAeeDVf",(0xf7),6)))]then
if not(game:GetService(((Le[7]("qecqXsccXeXXcGesez",(0xd5),5))))).Enemies:FindFirstChild(((Le[7]("DqRVRfReWz",(0xea),2))))and
(not(game:GetService(((Le[7]("XVqAGqXGXXXV",(0xcb),5)) .. (Le[7]("qbGbqeXRqRcX",(0xcb),5)) .. (Le[7]("qRGGqGXYXz",(0xcb),5))))):FindFirstChild(((Le[7]("VqXfVVeWVG",(0x5),6)))))then
if(game:GetService(((Le[7]("sfzVzqqtzsGczz",(0x48),6))))).LocalPlayer.Character:FindFirstChild(((Le[7]("DeYfYGfttXtYtstYfq",(0x9a),5))))or
(game:GetService(((Le[7]("cccYcAVXXVVDXe",(0x12),6))))).LocalPlayer.Backpack:FindFirstChild(((Le[7]("DbYsYbWXtGtDtqtffc",(0x99),5))))then
fireclickdetector((game:GetService(((Le[7]("bqbRDcbYbsDtDtRbWA",(0xeb),2))))).Map.CircleIsland.RaidSummon.Button.Main
.ClickDetector);
end
end
if(game:GetService(((Le[7]("AXeeVzeDAqAW",(0xb1),4)) .. (Le[7]("eVVAeYAqbAeY",(0xb1),4)) .. (Le[7]("VAVDesetAV",(0xb1),4))))):FindFirstChild(((Le[7]("VRttssscGA",(0x1d),3))))or
(game:GetService(((Le[7]("eceWAVefAqAzAzbRRD",(0x9),2))))).Enemies:FindFirstChild(((Le[7]("AqVceeeReG",(0xab),4))))then
if(game:GetService(((Le[7]("eXeYAGbRDeDARARfDt",(0xc1),6))))).Enemies:FindFirstChild(((Le[7]("szDeRDfsqq",(0xb),3))))then
for _hmFj,sECxd in pairs((game:GetService(((Le[7]("XWXqcqcsVWeWbzbcAG",(0x86),1))))).Enemies:GetChildren())do
if sECxd.Name==((Le[7]("XXczXbVsXV",(0x12),6)))then
repeat
(game:GetService(((Le[7]("VeVfeWbGbAbcARDtRtDX",(0xc6),6))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("XRXDXfcAeeetbRAWccYcDtWYWsYstY",(0x88),1)))]);
TweenPlayer(sECxd.HumanoidRootPart.CFrame*Pos);
sECxd.HumanoidRootPart.Size=Vector3.new((0x219-0x218),(0x71-0x70),(0xb-0xa));
Attack();
until not sECxd.Parent or sECxd.Humanoid.Health<=(0xde-0xde)or _G.Settings.Raid[((Le[7]("qGDDsXsRYGqtVbsf",(0xd7),3)))]==(((0x1-0x1)==0x2));
end
end
elseif(game:GetService(((Le[7]("qXzeszzDqqqWGcqVGD",(0x51),4)) .. (Le[7]("zGqbsWzezbqtqfGX",(0x51),4))))):FindFirstChild(((Le[7]("WfzRDezqGz",(0x14),3))))then
TweenPlayer(CFrame.new(-(6217.2021484375+0x1-0x1),(28.047645568848+0x0),-(5053.1357421875*1.0)));
end
end
end
end
end);
end);
RaceTabSection=orTAr.RaceTab:Section({
Title=((Le[7]("bRbDXqRqbtVV",(0xcd),2))),
TextXAlignment=((Le[7]("sVfqfVsW",(0xaa),5)))
});
local Jtn={((Le[7]("fXRfbbYffDDbsAtsRzseszWe",(0x5e),2))),((Le[7]("cqbVqzftWttVcAVRAtttqqec",(0xc3),3))),((Le[7]("YqfDfRtWYbWG",(0x5b),5))),((Le[7]("qYAtbGcfqqqtVecfqbRzsctb",(0x3),1)))};
if(((2632*2456+4)%88)>=0x58)then end
SelectedPlaceDropdown=orTAr.RaceTab:Dropdown({
Title=((Le[7]("eRcXGzAzzbfADAsDfetfRXDz",(0x42),1))),
Values=Jtn,
Value=_G.Settings.Race[((Le[7]("DsDGbzDWRcDARYYqsRWsYbWbWYWt",(0xdd),4)))],
Callback=function(NM4L)
_G.Settings.Race[((Le[7]("YcYWWVWqtXqYfttXfWsXsDsDzAqz",(0x96),2)))]=NM4L;
(getgenv()).SaveSetting();
end
});
if(((3361*1475+6)%84)==0x28)then end
TeleportToPlaceToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("cDqXGcVfGDqYRAzAtbWXzbWqtbRsWD",(0x26),1))),
Value=_G.Settings.Race[((Le[7]("szzRzbqbqRqG",(0x4a),6)) .. (Le[7]("YqzDsAWWGDGz",(0x4a),6)) .. (Le[7]("sszezfGqzt",(0x4a),6)))],
Callback=function(_zxR)
_G.Settings.Race[((Le[7]("cccDXYXYVDAq",(0x44),2)) .. (Le[7]("bGcRVWDAXRVc",(0x44),2)) .. (Le[7]("XXXfVeVGAV",(0x44),2)))]=_zxR;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Le[7]("YsRcRDRV",(0x1),5)) .. (Le[7]("DYRDDADe",(0x1),5)) .. (Le[7]("tYYXRWtG",(0x1),5)) .. (Le[7]("YYRWReRc",(0x1),5)) .. (Le[7]("Rz",(0x1),5)))]then
pcall(function()
if _G.Settings.Race[((Le[7]("AceeeXezAAeYAsbVWtRcbWDWDsRG",(0xb1),4)))]==((Le[7]("XXbbbbcWAYeActAqqDezqqXz",(0x13),5)))then
TweenPlayer(CFrame.new((2947.556884765625+0x0),(2281.630615234375+0x1-0x1),-(7213.54931640625+0x0)));
elseif _G.Settings.Race[((Le[7]("RGtqfVzsstzeGGqXbYGtcfecVebf",(0x30),1)))]==((Le[7]("WDfAzctsWtYRzbYAADqzbcbq",(0x94),1)))then
(game:GetService(((Le[7]("sftetbfYtetztR",(0xa0),5))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875+0x0),(14895.3017578125*1.0),(102.62469482421875*1.0));
elseif _G.Settings.Race[((Le[7]("DGYYYqYfYeWbYetRRYsbtDtqftfs",(0x95),5)))]==((Le[7]("csVsVWeRcGXz",(0x9a),5)))then
local _VUr=CFrame.new((28575.181640625+0x1-0x1),(14936.6279296875*1.0),(72.31636810302734+0x0));
if(_VUr.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=
(0x2af8-0x2710)then
(game:GetService(((Le[7]("WWYVWVYGWYWcWA",(0x7),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875*1.0),(14895.3017578125+0x0),(102.62469482421875+0x1-0x1));
else
TweenPlayer(_VUr);
end
elseif _G.Settings.Race[((Le[7]("WeWfYqtYtGtGztszescGqDXAcReD",(0xc),1)))]==((Le[7]("VRYVRVeRDbYVADRRtAbAtGYs",(0x2a),4)))then
TweenPlayer(CFrame.new((28981.552734375+0x1-0x1),(14888.4267578125+0x1-0x1),-(120.245849609375+0x1-0x1)));
end
end);
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0x60e0) end
AutoBuyGearToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("fDcsGqtYXYcG",(0xac),4)) .. (Le[7]("fDqGqttWqWGR",(0xac),4)) .. (Le[7]("fbzDzWtbqbGW",(0xac),4))),
Value=_G.Settings.Race[((Le[7]("YtbsDVDsscfeRbRDzAtVWWfVWD",(0xea),4)))],
Callback=function(Xz6Wj)
_G.Settings.Race[((Le[7]("zXfVfYtVcDqWtttsXfGYqGqYzs",(0x30),4)))]=Xz6Wj;
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Le[7]("XDXqXtcDqYAfbGVbcsDARVRsbX",(0xc5),6)))]then
local D8YUw={
[((1+0x11a)-0x11a)]=(((0x1+0x0)==0x1))
};
local I6TP={
[(0x2a8-0x2a7)]=((Le[7]("GcVYVYecbcAcRfWsWsWGYq",(0xab),1))),
[(0x81-0x7f)]=((Le[7]("XRqWqf",(0x77),4)))
};
(((game:GetService(((Le[7]("XRYGRRDqzRzc",(0x28),3)) .. (Le[7]("VDqcGRtGsDfG",(0x28),3)) .. (Le[7]("AGcRRGDDcG",(0x28),3))))):WaitForChild(((Le[7]("YsfXWWfbtqtzzR",(0xad),2))))):WaitForChild(((Le[7]("GqbqReYVebsV",(0x2f),3))))):InvokeServer(
unpack(I6TP));
end
end
end);
end);
TweenToMirageIslandToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("WVzGsYYsfVfq",(0x56),5)) .. (Le[7]("WDfYzRYcztzY",(0x56),5)) .. (Le[7]("WezqzWYczAtY",(0x56),5))),
Desc=((Le[7]("VXcRbRYbWDbb",(0xc6),3)) .. (Le[7]("eXsDDRYezWAb",(0xc6),3)) .. (Le[7]("fqqRRRcVfRYb",(0xc6),3))),
Value=_G.Settings.Race[((Le[7]("VtbGDRbGGDzc",(0x48),3)) .. (Le[7]("XRqGeWceRRzc",(0x48),3)) .. (Le[7]("RWReRDGqXRXG",(0x48),3)) .. (Le[7]("fGYRXGVDcG",(0x48),3)))],
Callback=function(nGFU)
_G.Settings.Race[((Le[7]("RebbDsRXDzscWXRt",(0xe5),4)) .. (Le[7]("fRYADYRGReRtRVRD",(0xe5),4)) .. (Le[7]("fRYGDYDARfRWYc",(0xe5),4)))]=nGFU;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x8c2d) end
FindBlueGearToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("DYftssYs",(0x83),1)) .. (Le[7]("sAtfWttW",(0x83),1)) .. (Le[7]("zcDYtfzY",(0x83),1)) .. (Le[7]("DAtzsYYq",(0x83),1)) .. (Le[7]("tcff",(0x83),1))),
Value=_G.Settings.Race[((Le[7]("AYVqVDVbqqezbAAcbGXGVRAsARbb",(0x68),5)))],
Callback=function(_OhLw)
_G.Settings.Race[((Le[7]("WADYWDYtRfstfssqsteWcRqVXeXe",(0x2),1)))]=_OhLw;
(getgenv()).SaveSetting();
end
});
if(((2041*1233+1)%47)>=0x2f)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Le[7]("WYDADfWGsDzRfctVzGYbXtqDqGcG",(0xf6),1)))]then
if(game:GetService(((Le[7]("AXGRXzcVcYYGXAztbq",(0xfa),3))))).Map:FindFirstChild(((Le[7]("qGXqXeXbcResbXVVeDeqVqVz",(0x58),5))))then
for iDl3h,dJe in pairs((game:GetService(((Le[7]("sRtAtDsVsGsRztqqqX",(0x3c),4))))).Map.MysticIsland:GetChildren())do
if dJe:IsA(((Le[7]("zbtcfbtRzsfYtYtG",(0x21),5))))then
if dJe.Material==Enum.Material.Neon then
TweenPlayer(dJe.CFrame);
end
end
end
end
end
end
end);
end);
LookMoonAbilityToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("bXfXtRDXtcsWRVfXtVYctXtW",(0x56),4)) .. (Le[7]("bAYcYeDctYfWRGtAzeYGzeqc",(0x56),4))),
Value=_G.Settings.Race[((Le[7]("sWzescsWeX",(0x4b),1)) .. (Le[7]("sYzescsseX",(0x4b),1)) .. (Le[7]("sAzDsVsfGY",(0x4b),1)) .. (Le[7]("tXsX",(0x4b),1)))],
Callback=function(_XUJ)
_G.Settings.Race[((Le[7]("GWztqcqWeW",(0x63),4)) .. (Le[7]("GYztqcqDeW",(0x63),4)) .. (Le[7]("cAqYqDqYGc",(0x63),4)) .. (Le[7]("zXzX",(0x63),4)))]=_XUJ;
(getgenv()).SaveSetting();
end
});
if(((2993*3316+2)%54)==0x1f)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Race[((Le[7]("qYtGRVVRtYYeWDbzqq",(0x3b),3)) .. (Le[7]("WqceqWGsDeADRtfA",(0x3b),3)))]then
wait();
local e2UBQ=game.Lighting:GetMoonDirection();
local psGWk=game.Workspace.CurrentCamera.CFrame.p+e2UBQ*(0x25*0x2+0x1a);
game.Workspace.CurrentCamera.CFrame=CFrame.lookAt(game.Workspace.CurrentCamera.CFrame.p,psGWk);
end
end);
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x4321) end
AutoTrainToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("cWRGbXXtRtDVVRDDDseRDYfb",(0xf),4))),
Value=_G.Settings.Race[((Le[7]("RtYGYcWfYbbftVscsffG",(0x77),6)))],
Callback=function(POfK)
_G.Settings.Race[((Le[7]("VbVWVfAAeGcAbsDfRAAW",(0xcd),6)))]=POfK;
StopTween(_G.Settings.Race[((Le[7]("DReYAqAYWsDzbADfDRDR",(0xc6),4)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x2267) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Le[7]("WYRWReWWsbsstzfGzYsD",(0xf7),1)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((1<2))then
StartFarmTrain=((not(0x0==0x0)));
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461+0x0),-(12599.0732421875+0x1-0x1)));
end
end
end
end);
end);
if(((2085*3732+4)%81)>=0x51)then end
spawn(function()
while wait((0.2*1.0))do
if StartFarmTrain and World3 then
pcall(function()
if(game:GetService(((Le[7]("etVYVfeDeeetbGbVbb",(0xb0),4))))).Enemies:FindFirstChild(((Le[7]("sDsszGqXqfqVqXteGzXAXXVDce",(0x15),6))))or
(game:GetService(((Le[7]("XbWRYWsfcszGeceeYV",(0x2e),3))))).Enemies:FindFirstChild(((Le[7]("bAfzVVAtzccWAc",(0xa9),3)) .. (Le[7]("AccsYVbzqAzWGG",(0xa9),3)) .. (Le[7]("VbezbVGfVXWWbc",(0xa9),3))))or
(game:GetService(((Le[7]("YXYYWGfRtetAsAsftt",(0x71),6))))).Enemies:FindFirstChild(((Le[7]("XeXtVYecVbGfbRbXbfRbbf",(0xce),6))))or
(game:GetService(((Le[7]("bWbqAqAsDWRWWzWcYG",(0xc6),1))))).Enemies:FindFirstChild(((Le[7]("fGGsGcGtqzeXccqDqDqcqD",(0xbd),5))))then
for _Ef9N,r8J in pairs((game:GetService(((Le[7]("DceGsfDYGbqeAGczGR",(0x93),3))))).Enemies:GetChildren())do
if r8J.Name==((Le[7]("WXGttVWstbeGsWzbeYeeffYbRf",(0x57),3)))or r8J.Name==((Le[7]("bczXtYAqtVRWqsYetDVzeq",(0x9b),3)) .. (Le[7]("tAtYsGDeGYssWbcfssbc",(0x9b),3)))or r8J.Name==((Le[7]("ARDRXRzRqYGtYDsRtRcDGY",(0xd0),3)))or
r8J.Name==((Le[7]("bbDeDzRXYtsARVWqYtfGsA",(0xcf),2)))then
if r8J:FindFirstChild(((Le[7]("fRfWfftVsDsXscGA",(0x9a),2))))and r8J:FindFirstChild(((Le[7]("GfcVcXcY",(0xd4),5)) .. (Le[7]("XYXscbcz",(0xd4),5)) .. (Le[7]("qAXscGXz",(0xd4),5)) .. (Le[7]("qVXqXfXz",(0xd4),5))))and
r8J.Humanoid.Health>(0x15c-0x15c)then
repeat
(game:GetService(((Le[7]("czGGGtXtXqcDcRXWVAVR",(0x7d),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("sAtRtbsXsYtszczDVGqzqAqzqeqWGG",(0x35),4)))]);
r8J.Humanoid.WalkSpeed=((0+0x5e)-0x5e);
PosMon=r8J.HumanoidRootPart.CFrame;
MonFarm=r8J.Name;
TweenPlayer(r8J.HumanoidRootPart.CFrame*Pos);
Attack();
until not StartFarmTrain or(not r8J.Parent)or r8J.Humanoid.Health<=(0x32c-0x32c);
end
end
end
else
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461+0x0),-(12599.0732421875*1.0)));
end
end);
end
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((Le[7]("VAGbGtcbbWVfXXVRVAVA",(0x83),4)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((0x0==0x1))then
StartFarmTrain=(((0x1+0x0)==0x1));
end
end
end
end);
end);
if(((1390*44+3)%76)==0x43)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Race[((Le[7]("AWeceqVsXsVzAYbVbWAG",(0xe9),5)))]then
if tonumber(((game:GetService(((Le[7]("ftWAfAWXfffVfD",(0x19),4))))).LocalPlayer.Character:WaitForChild(((Le[7]("qsDAAqfDGXGDzeffVbDt",(0x57),3))))).Value)==(0x381-0x380)then
if(game:GetService(((Le[7]("ttfAtAfXtftVtD",(0x29),4))))).LocalPlayer.Character.RaceTransformed.Value==((0x0==0x1))then
(game:GetService(((Le[7]("ctXVGDVVVcezAbAsAsAV",(0xe9),6)) .. (Le[7]("XDXVXzVceDeVVRbRDX",(0xe9),6))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("zA",(0x4b),4))),(((1+1)==0x1)),game);
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("sDAVVGqs",(0x94),3)) .. (Le[7]("XWDefGXf",(0x94),3)) .. (Le[7]("sDGVtqDt",(0x94),3)) .. (Le[7]("WRYefGWz",(0x94),3)) .. (Le[7]("AVDGGt",(0x94),3))))):SendKeyEvent(((0x0==0x1)),((Le[7]("Az",(0x63),5))),((2<1)),game);
end
end
end
end);
end
end);
TeleportToRaceDoorButton=orTAr.RaceTab:Button({
Title=((Le[7]("VfRtfDVYqs",(0xbf),3)) .. (Le[7]("XYXDWYqzeD",(0xbf),3)) .. (Le[7]("WfbYYfeRXY",(0xbf),3)) .. (Le[7]("cfRteYzWfs",(0xbf),3)) .. (Le[7]("DRWWGzAR",(0xbf),3))),
Callback=function()
(game:GetService(((Le[7]("XAqzqGcVXzcecb",(0xcb),5))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125*1.0),(102.62469482421875*1.0));
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("bzVsbVbGRsRfRc",(0xc3),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125+0x1-0x1),(102.62469482421875+0x1-0x1));
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("VRXcVcczVDVqVV",(0x95),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125+0x0),(102.62469482421875*1.0));
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("XDVqeVVbAAAcDe",(0x23),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125*1.0),(102.62469482421875+0x1-0x1));
wait((0.5*1.0));
if(game:GetService(((Le[7]("ADbqAfDRbYDsbW",(0xcc),6))))).LocalPlayer.Data.Race.Value==((Le[7]("XbVWVAVebR",(0x37),2)))then
TweenPlayer(CFrame.new((29221.822265625+0x1-0x1),(14890.9755859375+0x0),-(205.99114990234375*1.0)));
elseif(game:GetService(((Le[7]("bRbqAsbWRqRYYD",(0xc9),1))))).LocalPlayer.Data.Race.Value==((Le[7]("eceeeDeDeAAWDY",(0x1b),2)))then
TweenPlayer(CFrame.new((28960.158203125*1.0),(14919.6240234375+0x0),(235.03948974609375*1.0)));
elseif(game:GetService(((Le[7]("RARsWcYefVfqsX",(0xc5),2))))).LocalPlayer.Data.Race.Value==((Le[7]("sbDezXXGbsVtqR",(0x92),3)))then
TweenPlayer(CFrame.new((28231.17578125+0x1-0x1),(14890.9755859375+0x1-0x1),-(211.64173889160156+0x0)));
elseif(game:GetService(((Le[7]("AfbVbqDtbsRcbz",(0xc8),6))))).LocalPlayer.Data.Race.Value==((Le[7]("AbcRztcsRcXA",(0xfd),3)))then
TweenPlayer(CFrame.new((28502.681640625+0x1-0x1),(14895.9755859375+0x0),-(423.7279357910156+0x1-0x1)));
elseif(game:GetService(((Le[7]("bqsDqGVDbGcRbc",(0x88),3))))).LocalPlayer.Data.Race.Value==((Le[7]("RWVqcbqtXG",(0xba),3)))then
TweenPlayer(CFrame.new((28674.244140625+0x0),(14890.6767578125+0x0),(445.4310607910156*1.0)));
elseif(game:GetService(((Le[7]("GqYDYGfDtGsRRc",(0x68),3))))).LocalPlayer.Data.Race.Value==((Le[7]("DeVqDzeD",(0x73),3)))then
TweenPlayer(CFrame.new((29012.341796875*1.0),(14890.9755859375*1.0),-(380.1492614746094*1.0)));
end
end
});
if(((3523*1819+4)%51)>=0x33)then end
BuyAcientQuestButton=orTAr.RaceTab:Button({
Title=((Le[7]("YYDWRGttDzDXtDDYYX",(0x5d),5)) .. (Le[7]("YWWRYsttDtDDteYbDW",(0x5d),5))),
Callback=function()
(game:GetService(((Le[7]("WzDeYXYYtqfz",(0x5),1)) .. (Le[7]("DfRVWAYcsYtD",(0x5),1)) .. (Le[7]("DcRcWcYGtf",(0x5),1))))).Remotes.CommF_:InvokeServer(((Le[7]("WtfVfWfesGsRszqRqbGRqb",(0x45),6))),((Le[7]("efAGXb",(0x2),6))));
end
});
AutoTrialToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("tcWqRstVYVDXfqDYWbzDRsYe",(0xe1),5))),
Value=_G.Settings.Race[((Le[7]("tWscsqzsYstzzYsfsXGX",(0x31),5)))],
Callback=function(Wb7)
_G.Settings.Race[((Le[7]("RRAYbqbYfsRzDARVYGRW",(0xd6),4)))]=Wb7;
StopTween(_G.Settings.Race[((Le[7]("teDbRRYYVsDWzGfceVRe",(0x7e),3)))]);
(getgenv()).SaveSetting();
end
});
if(((570*1330+1)%22)==0x0)then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((Le[7]("tbsAsVscYYtXzAsDGzGb",(0x33),5)))]then
if(game:GetService(((Le[7]("DzbDDDbeDsDADY",(0xdb),4))))).LocalPlayer.Data.Race.Value==((Le[7]("cGzRqAGbqz",(0x65),4)))then
for phw,U95 in pairs(game.Workspace.Enemies:GetDescendants())do
if U95:FindFirstChild(((Le[7]("zfzszzqbGWGAGeVR",(0x67),2))))and U95:FindFirstChild(((Le[7]("DGcbGfcG",(0x5a),3)) .. (Le[7]("tGAbWtVX",(0x5a),3)) .. (Le[7]("tqqbWtDq",(0x5a),3)) .. (Le[7]("tqtAetYq",(0x5a),3))))and U95.Humanoid.Health>
(0x0-0x0)then
pcall(function()
repeat
wait((0.1+0x0));
U95.Humanoid.Health=(0x0-0x0);
until not _G.Settings.Race[((Le[7]("WeDVRYDVfDWGRqWAWtWe",(0x4),5)))]or(not U95.Parent)or U95.Humanoid.Health<=(0x0-0x0);
end);
end
end
elseif(game:GetService(((Le[7]("btDeDGRsDzYXRq",(0xb7),6))))).LocalPlayer.Data.Race.Value==((Le[7]("bDbeADbVRsDzWf",(0xc7),1)))then
for AAE,Kl9 in pairs((game:GetService(((Le[7]("DfbRbWDbDVDfYqYXYA",(0xdf),4))))).Map.SkyTrial.Model:GetDescendants())do
if Kl9.Name==((Le[7]("eqbeDXRARcYAWAWefffttesX",(0x87),6)) .. (Le[7]("VbebeDezYfYDWqfXfbtXsR",(0x87),6)))then
TweenPlayer(Kl9.CFrame*CFrame.new((0x21a-0x21a),((0+0x28)-0x28),(0x0-0x0)));
end
end
elseif(game:GetService(((Le[7]("zzqbqXcqGGceGc",(0x35),6))))).LocalPlayer.Data.Race.Value==((Le[7]("XbYeVXzGAsYtbR",(0xe2),3)))then
for Te85,Vch in pairs((game:GetService(((Le[7]("XWVVVtVeVReDeDAcDG",(0x20),2))))).SeaBeasts.SeaBeast1:GetDescendants())do
if Vch.Name==((Le[7]("XAXDXRVGeeeqVzDX",(0x2d),2)) .. (Le[7]("cAczVbezVcVseebR",(0x2d),2)))then
repeat
wait();
TweenPlayer(Vch.CFrame*CFrame.new((0x321-0x321),(0x7*0x1c+0x4),(0x33c-0x33c)));
useAllSkill();
until not _G.Settings.Race[((Le[7]("zffttXttXGqcsRzbqVzs",(0x39),4)))]or(not Vch.Parent)or Vch.Humanoid.Health<=((0+0x33c)-0x33c)or
(not Vch:FindFirstChild(((Le[7]("qXVWefVe",(0xa7),1)) .. (Le[7]("ceeGeDVq",(0xa7),1)) .. (Le[7]("GReGeseq",(0xa7),1)) .. (Le[7]("GWezVXeq",(0xa7),1)))));
end
end
elseif(game:GetService(((Le[7]("qDXRXXXAcRXWXe",(0x52),5))))).LocalPlayer.Data.Race.Value==((Le[7]("AzDXDRDeYebD",(0xc2),6)))then
TweenPlayer(CFrame.new((0x7365-0x377),(14898.7832+0x1-0x1),-(0x277-0x259),(0x28a-0x289),(0x14e-0x14e),(0x0-0x0),(0x19b-0x19b),((1+0x366)-0x366),((0+0x2e6)-0x2e6),(0x8b-0x8b),((0+0x2aa)-0x2aa),(0x1b8-0x1b7)));
elseif(game:GetService(((Le[7]("AcVXVteqVXeGeX",(0xe5),5))))).LocalPlayer.Data.Race.Value==((Le[7]("DDefXsqXXA",(0xbd),3)))then
for vZgO,CSQm in pairs(game.Workspace.Enemies:GetDescendants())do
if CSQm:FindFirstChild(((Le[7]("tzsGscsYzszRzDcf",(0x84),2))))and CSQm:FindFirstChild(((Le[7]("XRXefqfz",(0xb4),3)) .. (Le[7]("ARbeAGYt",(0xb4),3)) .. (Le[7]("ADGeAGAs",(0xb4),3)) .. (Le[7]("ADfVDGVs",(0xb4),3))))and CSQm.Humanoid.Health>
(0x20-0x20)then
pcall(function()
repeat
wait((0.1*1.0));
CSQm.Humanoid.Health=((0+0x14a)-0x14a);
until not _G.Settings.Race[((Le[7]("VWetefeYbzWYbcbVbYWe",(0x2),2)))]or(not CSQm.Parent)or CSQm.Humanoid.Health<=(0x0-0x0);
end);
end
end
elseif(game:GetService(((Le[7]("fszbzRsfzbztzz",(0xaf),5))))).LocalPlayer.Data.Race.Value==((Le[7]("zWfqzcsV",(0x3c),1)))then
for D5G0,qeQEz in pairs((game:GetService(((Le[7]("XXqscfXqcWceXXcfcR",(0xcc),5))))):GetDescendants())do
if qeQEz.Name==((Le[7]("YDRYDqYAWXsYfcfRztzc",(0xf7),1)))then
TweenPlayer(qeQEz.CFrame*CFrame.new(((0+0x278)-0x278),(0x7*0x1+0x3),(0x0-0x0)));
end
end
end
end
end
end);
end);
AutoKillPlayerAfterTrialToggle=orTAr.RaceTab:Toggle({
Title=((Le[7]("fsbVYbsDDYsXtqRs",(0x72),2)) .. (Le[7]("AztffADVfRssRYtf",(0x72),2)) .. (Le[7]("RzYsbsfGsXRGfVtR",(0x72),2))),
Value=_G.Settings.Race[((Le[7]("VAAWRteeebetRD",(0x1f),2)) .. (Le[7]("XAeeeGbVYWAAAt",(0x1f),2)) .. (Le[7]("VYVcebDXYWAqbV",(0x1f),2)) .. (Le[7]("VXeeeVecbbWcAb",(0x1f),2)))],
Callback=function(Zvo1T)
_G.Settings.Race[((Le[7]("GzcscfXYbcqVcececYAX",(0xcf),5)) .. (Le[7]("qsXbXRcfXbXtAfqDcqXb",(0xcf),5)) .. (Le[7]("XWcRbDqGcqcActce",(0xcf),5)))]=Zvo1T;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x5a04) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Le[7]("szYYWGWWsqGcfYfftcqt",(0xaa),2)) .. (Le[7]("RWWqtfqVWRftfqtztWzs",(0xaa),2)) .. (Le[7]("WGfXfcfqsecqtesR",(0xaa),2)))]then
if(game:GetService(((Le[7]("YVDWWWWVYefGte",(0xfe),1))))).LocalPlayer.PlayerGui.Main.TopHUDList.Timer.Visible==((not(0x1==0x0)))then
for wK1f,RHBh in pairs((game:GetService(((Le[7]("YYWcYsfWWftqWt",(0x8a),6))))):GetPlayers())do
if RHBh~=game.Players.LocalPlayer and RHBh.Character and RHBh.Character:FindFirstChild(((Le[7]("VVbfAWAcAsRc",(0xf8),5)) .. (Le[7]("AeAteVAfAzDR",(0xf8),5)) .. (Le[7]("efADbVbb",(0xf8),5))))then
if(RHBh.Character.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x19*0x2+0x1c2)then
if RHBh.Character:FindFirstChild(((Le[7]("VseqeGeRAtADAbRW",(0x15),2))))and RHBh.Character.Humanoid.Health>(0x61-0x61)then
repeat
(game:GetService(((Le[7]("cVctcscDXXVbAqVfVfbA",(0x30),2))))).Heartbeat:Wait();
EquipWeapon(_G.Settings.Main[((Le[7]("zbWebcWGDzbsXzcRzbRVXXAGYzftzD",(0x32),3)))]);
AutoHaki();
TweenPlayer(RHBh.Character.HumanoidRootPart.CFrame*CFrame.new((0x50-0x50),(0x14e-0x14e),(0x1c*0x1+0xc)));
Attack();
until not _G.Settings.Race[((Le[7]("GVfXsGbffRtWYRebYbAbVGVsqfWR",(0x52),3)) .. (Le[7]("VefXWGesDsGzVDRbeVqXYXqWbfzW",(0x52),3)))]or(not RHBh.Character)or
RHBh.Character.Humanoid.Health<=(0xf7-0xf7);
end
end
end
end
end
end
end
end);
TeleportSection=orTAr.TeleportTab:Section({
Title=((Le[7]("ftteVbqbcfet",(0x7e),6))),
TextXAlignment=((Le[7]("DVRRYGfG",(0xeb),2)))
});
TeleportIslandSection=orTAr.TeleportTab:Section({
Title=((Le[7]("XbVfGzbqAqXV",(0xdf),2))),
TextXAlignment=((Le[7]("zVsqsVtW",(0x3c),4)))
});
ShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("zsscWscVGftX",(0x40),2))),
TextXAlignment=((Le[7]("qYcAcAVR",(0x5b),5)))
});
if Le[6](Le[10][4])~=1624958794 then error(0xb620) end
AutoBuyLegendarySwordToggle=orTAr.ShopTab:Toggle({
Title=((Le[7]("XqecbDcYVA",(0x12),5)) .. (Le[7]("bqXtAAAccD",(0x12),5)) .. (Le[7]("AGAeXAbXAf",(0x12),5)) .. (Le[7]("XtbqeecYVe",(0x12),5)) .. (Le[7]("VR",(0x12),5))),
Value=_G.Settings.Shop[((Le[7]("RXWYWDYAsADGWefV",(0x15),5)) .. (Le[7]("zcDXYRYsYXYtYVtf",(0x15),5)) .. (Le[7]("YqWAsfRYWGYfWctR",(0x15),5)))],
Callback=function(_ff61)
_G.Settings.Shop[((Le[7]("VqAWDeqVRtRbAcDs",(0x65),3)) .. (Le[7]("fGbYVbeqGtDAzGRD",(0x65),3)) .. (Le[7]("RGGWebbGestcYcWt",(0x65),3)))]=_ff61;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Shop[((Le[7]("zetcssscYqXG",(0x3e),1)) .. (Le[7]("fGtsWYfGseGV",(0x3e),1)) .. (Le[7]("tGfRzssfzcqY",(0x3e),1)) .. (Le[7]("RVzVstsczcGb",(0x3e),1)))]then
pcall(function()
(game:GetService(((Le[7]("YtRbReWVYctt",(0xf3),1)) .. (Le[7]("RsDADqWfRDfY",(0xf3),1)) .. (Le[7]("RqDqDVWzYs",(0xf3),1))))).Remotes.CommF_:InvokeServer(((Le[7]("GeGecqcbGb",(0x2c),6)) .. (Le[7]("zYcRcWcXcz",(0x2c),6)) .. (Le[7]("sWGVcWXGVc",(0x2c),6)) .. (Le[7]("GRGececXXq",(0x2c),6))),((Le[7]("RR",(0xaa),5))));
(game:GetService(((Le[7]("bAVVAsbb",(0x6c),5)) .. (Le[7]("VtVcbzAz",(0x6c),5)) .. (Le[7]("VGVeVtAz",(0x6c),5)) .. (Le[7]("VWeXbzbf",(0x6c),5)) .. (Le[7]("VG",(0x6c),5))))).Remotes.CommF_:InvokeServer(((Le[7]("zDGtqszXGA",(0x2d),3)) .. (Le[7]("cWtfezWXRV",(0x2d),3)) .. (Le[7]("eYqtezeXYe",(0x2d),3)) .. (Le[7]("XRGtWsWXDV",(0x2d),3))),((Le[7]("Xf",(0x6a),4))));
(game:GetService(((Le[7]("DsDqbYDXDWRARtDzYX",(0xdc),4)) .. (Le[7]("bfRcbADqDcRDRbRs",(0xdc),4))))).Remotes.CommF_:InvokeServer(((Le[7]("WsstszsbzXqAqAGGGDqD",(0x3b),6)) .. (Le[7]("tttRsRsbzVtfqeGfccXX",(0x3b),6))),((Le[7]("bD",(0xb4),3))));
end);
end
end
end);
AutoBuyHakiColorToggle=orTAr.ShopTab:Toggle({
Title=((Le[7]("AeAzfGttXbYR",(0xd8),3)) .. (Le[7]("sVeftGYtqVYR",(0xd8),3)) .. (Le[7]("WbztGGGtReVR",(0xd8),3)) .. (Le[7]("eftbYR",(0xd8),3))),
Value=_G.Settings.Shop[((Le[7]("VVsXbRtRYVfqez",(0xb4),3)) .. (Le[7]("GGeGftXRAbRetf",(0xb4),3)) .. (Le[7]("eftRceAGbz",(0xb4),3)))],
Callback=function(e7ZR)
_G.Settings.Shop[((Le[7]("YWzecDtqAWGecRsqXDcX",(0xc8),3)) .. (Le[7]("tqVRVGWRcXttXGtRcG",(0xc8),3)))]=e7ZR;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x8b7b) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Shop[((Le[7]("AsfAtVtsWX",(0x85),6)) .. (Le[7]("RAbbtRtsWV",(0x85),6)) .. (Le[7]("RGbbfRtVtX",(0x85),6)) .. (Le[7]("fRfztesG",(0x85),6)))]then
(game:GetService(((Le[7]("YARDRcRWYX",(0xf4),4)) .. (Le[7]("ReRfDsYcYD",(0xf4),4)) .. (Le[7]("YeDRRXReYW",(0xf4),4)) .. (Le[7]("RGRD",(0xf4),4))))).Remotes.CommF_:InvokeServer(((Le[7]("RzbDDqDcDVDDWfYqYRYXYzYb",(0xde),4))),((Le[7]("tz",(0xd),4))));
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x28b8) end
AbilitiesShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("WWWXGbzDfbXe",(0xaa),6))),
TextXAlignment=((Le[7]("tGfftVfV",(0x7f),6)))
});
BuyGeppoButton=orTAr.ShopTab:Button({
Title=((Le[7]("GYGtzXVVcYqDVbVecGezezXc",(0xde),2))),
Desc=((Le[7]("VWVXVReceXeDet",(0x6b),4))),
Callback=function()
(game:GetService(((Le[7]("VqVtVWVG",(0x8),6)) .. (Le[7]("VDXsVReD",(0x8),6)) .. (Le[7]("VDXqVYeV",(0x8),6)) .. (Le[7]("XWXseDes",(0x8),6)) .. (Le[7]("eV",(0x8),6))))).Remotes.CommF_:InvokeServer(((Le[7]("sstftzsWfGzAzX",(0x28),5))),((Le[7]("tzzqsczzsX",(0x32),5))));
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x5f21) end
BuyBusoHaki=orTAr.ShopTab:Button({
Title=((Le[7]("XsGXDzcztbstWXReYWXqcYARVbeDqb",(0x76),3))),
Desc=((Le[7]("DYRXRfYGWXWRWV",(0x67),6))),
Callback=function()
(game:GetService(((Le[7]("zczDsYzWztzcszzzst",(0x2e),5)) .. (Le[7]("fVfssszDsAzqsRss",(0x2e),5))))).Remotes.CommF_:InvokeServer(((Le[7]("YXbebAYfRDRXRY",(0xe1),4))),((Le[7]("DcfDfRtD",(0x1e),5))));
end
});
if(((622*2975+3)%84)==0x1b)then end
BuySoruButton=orTAr.ShopTab:Button({
Title=((Le[7]("cGAtRtWbXXzRVRAAfeRfVDVGRGffVt",(0x3c),3))),
Desc=((Le[7]("zsqeqfGbGeGzXV",(0xa0),2))),
Callback=function()
(game:GetService(((Le[7]("bYVqecbX",(0x6a),5)) .. (Le[7]("VGVAVXAW",(0x6a),5)) .. (Le[7]("VtVGbGAW",(0x6a),5)) .. (Le[7]("VbebVXbD",(0x6a),5)) .. (Le[7]("Vt",(0x6a),5))))).Remotes.CommF_:InvokeServer(((Le[7]("GYcecVGVVseXcR",(0x10),6))),((Le[7]("eRADbAbV",(0xf9),5))));
end
});
if(((1233*3231+3)%38)==0x15)then end
BuyObservationHakiButton=orTAr.ShopTab:Button({
Title=((Le[7]("WtRtqesGfAcGfczGXWqfGseccVXVbG",(0x6e),6))),
Desc=((Le[7]("DfRcRbYzWqYRYAYX",(0xaa),5))),
Callback=function()
(game:GetService(((Le[7]("GRGtcqXcVf",(0x5a),2)) .. (Le[7]("GscVGfXAXW",(0x5a),2)) .. (Le[7]("cGGbcGcXVW",(0x5a),2)) .. (Le[7]("XcXb",(0x5a),2))))).Remotes.CommF_:InvokeServer(((Le[7]("tAfzYVGssczWsc",(0xa9),3))),((Le[7]("YzbcXA",(0xed),3))));
end
});
if(((329*448+3)%32)==0x1d)then end
FightingStyleShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("RWzszXYYzzqXWAqGGWfDGXzf",(0x7d),4))),
TextXAlignment=((Le[7]("WttctYzY",(0xb2),2)))
});
BuyBlackLegButton=orTAr.ShopTab:Button({
Title=((Le[7]("RGfYtAYVtVscYssGGqWscAzG",(0x75),4))),
Desc=((Le[7]("DAbsbzDRRcRXRDRt",(0xa6),4))),
Callback=function()
(game:GetService(((Le[7]("YVWXWzfffYfq",(0x89),6)) .. (Le[7]("WeRtWbfGtRfz",(0x89),6)) .. (Le[7]("YzWYWttbtt",(0x89),6))))).Remotes.CommF_:InvokeServer(((Le[7]("cYGqGWGtXqXDXeXDGfcDct",(0xca),5))));
end
});
if(((3494*4008+2)%31)==0x15)then end
BuyElectroButton=orTAr.ShopTab:Button({
Title=((Le[7]("GzVszYXceYqsVfVYcAAVAVXb",(0xd9),2))),
Desc=((Le[7]("zzzWzVDVDWYYWtWq",(0x17),1))),
Callback=function()
(game:GetService(((Le[7]("DbbzRRRsRzYXYAWDtc",(0xd4),2)) .. (Le[7]("DsRXYqRAYqYcfYfq",(0xd4),2))))).Remotes.CommF_:InvokeServer(((Le[7]("XqXVXReGeAeADVebAcRf",(0x1a),2))));
end
});
BuyFishmanKarateButton=orTAr.ShopTab:Button({
Title=((Le[7]("VAGzqeVGGWczbecDcYbbcYXbAfqfXb",(0xa7),5))),
Desc=((Le[7]("GfWDeVXGDfbDWVcG",(0x9c),3))),
Callback=function()
(game:GetService(((Le[7]("fDtbsXzqsssV",(0x65),6)) .. (Le[7]("tRfGtWseztzX",(0x65),6)) .. (Le[7]("tXtssGzWqG",(0x65),6))))).Remotes.CommF_:InvokeServer(((Le[7]("ezXGXcAYVfVbebeb",(0x9d),4)) .. (Le[7]("VqXDAqVzVXeRVWez",(0x9d),4))));
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x2ca1) end
BuyDragonClawButton=orTAr.ShopTab:Button({
Title=((Le[7]("DfsXsbtRDRRXzzWbAeqRARAA",(0x8e),1))),
Desc=((Le[7]("zeVVGRGeVseseqADbW",(0x3f),1))),
Callback=function()
(game:GetService(((Le[7]("cbcWcsVqeY",(0x4c),2)) .. (Le[7]("cfXccYVVVR",(0x4c),2)) .. (Le[7]("czceczXGeR",(0x4c),2)) .. (Le[7]("VqVe",(0x4c),2))))).Remotes.CommF_:InvokeServer(((Le[7]("YsWXWXYAtXfR",(0x6),1)) .. (Le[7]("DRWsYqYGsYfs",(0x6),1)) .. (Le[7]("RWWsYqYG",(0x6),1))),((Le[7]("sYfGtbtAtXtRqRsezesV",(0x2a),4))),((Le[7]("fb",(0xfc),1))));
(game:GetService(((Le[7]("YYRqDcDXDeDY",(0x2),5)) .. (Le[7]("RRDGRbDWWzRt",(0x2),5)) .. (Le[7]("RbDbRXDDDR",(0x2),5))))).Remotes.CommF_:InvokeServer(((Le[7]("eeGfbbbf",(0xa7),3)) .. (Le[7]("beefRbss",(0xa7),3)) .. (Le[7]("Xeczzbbz",(0xa7),3)) .. (Le[7]("cectYbcz",(0xa7),3))),((Le[7]("fzfctAWAsYzVzezDGcst",(0x4e),6))),((Le[7]("YY",(0x32),5))));
end
});
BuySuperhumanButton=orTAr.ShopTab:Button({
Title=((Le[7]("DtWfADRWYcbzseWWRqfzftYRsbsbWY",(0x56),2))),
Desc=((Le[7]("bAbAGVGWcscGcDfbtYst",(0xa0),1))),
Callback=function()
(game:GetService(((Le[7]("bDVceVVtbbbD",(0xe9),5)) .. (Le[7]("VWeXVGVeVtAz",(0xe9),5)) .. (Le[7]("VeeeVeVAbW",(0xe9),5))))).Remotes.CommF_:InvokeServer(((Le[7]("qfXsXGGAXbVzeRVWesVAetVfVV",(0x57),5))));
end
});
if(((2547*1072+1)%36)==0x0)then end
BuyDeathStepButton=orTAr.ShopTab:Button({
Title=((Le[7]("VXcYXfAqfstYWVsWtctsYfYXbRXq",(0x47),1))),
Desc=((Le[7]("DfsAGbRGXW",(0xa0),3)) .. (Le[7]("ttbfGfWfRt",(0xa0),3)) .. (Le[7]("tfbfttsfGt",(0xa0),3)) .. (Le[7]("tfbfGfbtef",(0xa0),3))),
Callback=function()
(game:GetService(((Le[7]("GYesesVtbt",(0xaa),1)) .. (Le[7]("cWeYeYVVbq",(0xaa),1)) .. (Le[7]("GWVzVGeXbe",(0xaa),1)) .. (Le[7]("czes",(0xaa),1))))).Remotes.CommF_:InvokeServer(((Le[7]("bbVRVYDVADbGAXbVDsbcDADq",(0xb5),4))));
end
});
if(((2399*118+6)%32)>=0x20)then end
BuySharkmanKarateButton=orTAr.ShopTab:Button({
Title=((Le[7]("sVWtYWsbWRVt",(0x78),5)) .. (Le[7]("seWDWYsbWYVb",(0x78),5)) .. (Le[7]("sYDcWebeXc",(0x78),5))),
Desc=((Le[7]("tetDtfsqceWDbAzWtRRz",(0x4),3)) .. (Le[7]("tVtDtfcGsVsDWfXGtVWR",(0x4),3))),
Callback=function()
(game:GetService(((Le[7]("XDzqGAbzqVGtcXXWRX",(0x49),3)) .. (Le[7]("sGbAezWectAXeDzq",(0x49),3))))).Remotes.CommF_:InvokeServer(((Le[7]("tftfzDtRsVGs",(0x98),2)) .. (Le[7]("zctAsYsessss",(0x98),2)) .. (Le[7]("tztbzGsbzz",(0x98),2))),(((0x1+0x0)==0x1)));
(game:GetService(((Le[7]("bYbsbsAtRt",(0xca),1)) .. (Le[7]("VWbYbYAVRq",(0xca),1)) .. (Le[7]("bWAzAGbXRe",(0xca),1)) .. (Le[7]("Vzbs",(0xca),1))))).Remotes.CommF_:InvokeServer(((Le[7]("GscfczqqXDcf",(0xd0),5)) .. (Le[7]("csXcXWXcXsqA",(0xd0),5)) .. (Le[7]("XtcWXbcbXe",(0xd0),5))));
end
});
if(((3369*3677+5)%38)>=0x26)then end
BuyElectricClawButton=orTAr.ShopTab:Button({
Title=((Le[7]("tDWzcbzssAVcGVcAeYcfXfbR",(0x66),6))),
Desc=((Le[7]("cGDYzGtt",(0x63),4)) .. (Le[7]("XcVqVGVA",(0x63),4)) .. (Le[7]("XbVfVtVX",(0x63),4)) .. (Le[7]("XWXfVGVA",(0x63),4)) .. (Le[7]("XWXfVGVA",(0x63),4))),
Callback=function()
(game:GetService(((Le[7]("AsAqeYAXAWbA",(0xbc),4)) .. (Le[7]("ezeGAeAWDGAe",(0xbc),4)) .. (Le[7]("eGeXARADAz",(0xbc),4))))).Remotes.CommF_:InvokeServer(((Le[7]("DfbzRXbXRfYWWtfDfqfWtWWtzYzzte",(0x64),6))));
end
});
if Le[6](Le[10][1])~=1352694202 then error(0xb592) end
BuyDragonTalonButton=orTAr.ShopTab:Button({
Title=((Le[7]("zVVVeVqXARfYbVbeXfGDDGfGcfXt",(0x4c),3))),
Desc=((Le[7]("tYfYXeYc",(0x9b),6)) .. (Le[7]("bGbYbzRG",(0x9b),6)) .. (Le[7]("bVAsbXDf",(0x9b),6)) .. (Le[7]("bGbYDXDD",(0x9b),6)) .. (Le[7]("bGbYDXDD",(0x9b),6))),
Callback=function()
(game:GetService(((Le[7]("GVetWXRWfX",(0x19),3)) .. (Le[7]("fVftzXtWtq",(0x19),3)) .. (Le[7]("RVWfVcDYtX",(0x19),3)) .. (Le[7]("RWRq",(0x19),3))))).Remotes.CommF_:InvokeServer(((Le[7]("RVYAYRDRWDYAYXYstqsztRtRttfG",(0x93),5))));
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x4925) end
BuyGodHumanButton=orTAr.ShopTab:Button({
Title=((Le[7]("bGYYWADV",(0x55),4)) .. (Le[7]("YqYsbffX",(0x55),4)) .. (Le[7]("WWbYYRYs",(0x55),4)) .. (Le[7]("bXtXWqDc",(0x55),4)) .. (Le[7]("YAfR",(0x55),4))),
Desc=((Le[7]("bDtRWDYfqbqXGf",(0x5f),5)) .. (Le[7]("qsqWGDGGqbqXGf",(0x5f),5)) .. (Le[7]("qsqWGVqeqcGz",(0x5f),5))),
Callback=function()
(game:GetService(((Le[7]("XsXYcccR",(0x86),1)) .. (Le[7]("qeXfXXXG",(0x86),1)) .. (Le[7]("qRXWqGXG",(0x86),1)) .. (Le[7]("qXctXXcc",(0x86),1)) .. (Le[7]("qR",(0x86),1))))).Remotes.CommF_:InvokeServer(((Le[7]("tszcstsfqqqWqbXAqWGAeq",(0x66),2))));
end
});
BuySanguineArtButton=orTAr.ShopTab:Button({
Title=((Le[7]("tfDeDXfzRGRefYWsRfzzRtYq",(0x64),5))),
Desc=((Le[7]("WXqYeWebzV",(0xfd),1)) .. (Le[7]("tRtDsWzssG",(0xfd),1)) .. (Le[7]("tGttzbzszG",(0xfd),1)) .. (Le[7]("fefVsWzszG",(0xfd),1))),
Callback=function()
(game:GetService(((Le[7]("RXRVRDRWYtfb",(0xdf),2)) .. (Le[7]("DcYYYqYARsWD",(0xdf),2)) .. (Le[7]("RDRtYYYqYY",(0xdf),2))))).Remotes.CommF_:InvokeServer(((Le[7]("GszqzGGfGXqWGbqsGzGzcteAcYct",(0x5c),4))),((1<2)));
(game:GetService(((Le[7]("DtDeRzYVYeYRYfWstD",(0xce),2)) .. (Le[7]("RVRRYARfYAYDtqfA",(0xce),2))))).Remotes.CommF_:InvokeServer(((Le[7]("YsRfRzWqDGWXWtYcWtWzYWDYWYWG",(0x8),5))));
end
});
if(((374*1821+6)%31)>=0x1f)then end
SwordShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("RWzDze",(0x74),1))),
TextXAlignment=((Le[7]("eAVcVAXt",(0x9e),4)))
});
BuyCutlassButton=orTAr.ShopTab:Button({
Title=((Le[7]("ffReWXzzYGYeeGbYbDAeAbbqbX",(0x6c),5))),
Desc=((Le[7]("bqbRDcDbReRG",(0x8a),6))),
Callback=function()
(game:GetService(((Le[7]("sYtqfcfXfefY",(0x22),5)) .. (Le[7]("tRfGtbfWzztt",(0x22),5)) .. (Le[7]("tbfbtXfDfR",(0x22),5))))).Remotes.CommF_:InvokeServer(((Le[7]("VbAeRcsXDssfbR",(0xa2),3))),((Le[7]("DeDsDeRRYYWVDW",(0xaf),6))));
end
});
BuyKatanaButton=orTAr.ShopTab:Button({
Title=((Le[7]("GDeRVbqXeteGReWYYfWVWfYs",(0x86),5))),
Desc=((Le[7]("eVefVAebeVeG",(0x46),5))),
Callback=function()
(game:GetService(((Le[7]("fqfztWsDsAtf",(0x6d),6)) .. (Le[7]("tGWRtXttzesW",(0x6d),6)) .. (Le[7]("fWtAtRzXzR",(0x6d),6))))).Remotes.CommF_:InvokeServer(((Le[7]("GXXGVsAXARbeAs",(0xa1),1))),((Le[7]("ftGDGDXsXfcV",(0x6c),1))));
end
});
if(((788*2812+1)%55)==0x1c)then end
BuyIronMaceButton=orTAr.ShopTab:Button({
Title=((Le[7]("sAWzYesGWWVzWeDWRRRttqYqDWDVDG",(0xf7),5))),
Desc=((Le[7]("GRcqcbXcXqXYVz",(0x85),2))),
Callback=function()
(game:GetService(((Le[7]("fYzqscsXsesYsbzbse",(0xb2),5)) .. (Le[7]("zffAsAsqzssDsGsA",(0xb2),5))))).Remotes.CommF_:InvokeServer(((Le[7]("VfeWeXDeefAbYG",(0x15),2))),((Le[7]("RRYcYWfAzYWXWRWtst",(0xc2),2))));
end
});
BuyDualKatanaButton=orTAr.ShopTab:Button({
Title=((Le[7]("zcWRYtGbez",(0xd8),1)) .. (Le[7]("YYVRbeRcDY",(0xd8),1)) .. (Le[7]("XYVAAGDbDb",(0xd8),1)) .. (Le[7]("bVAf",(0xd8),1))),
Desc=((Le[7]("WfWYVfeteVAbbY",(0x5a),1))),
Callback=function()
(game:GetService(((Le[7]("ctcsXcXeVbAG",(0x45),2)) .. (Le[7]("GfVVXYVqXDec",(0x45),2)) .. (Le[7]("XcXbVVXYVV",(0x45),2))))).Remotes.CommF_:InvokeServer(((Le[7]("qDtYtWGqsYzszW",(0x46),4))),((Le[7]("AWAebRAtDbYVtARGYXRAfs",(0xe6),2))));
end
});
if(((580*2485+2)%44)==0x20)then end
BuyTripleKatanaButton=orTAr.ShopTab:Button({
Title=((Le[7]("XVzbYDzDsqDcqRYzsDez",(0x2e),3)) .. (Le[7]("bbARYWYfqzzXbbzeGb",(0x2e),3))),
Desc=((Le[7]("AAqRqfGeqAqXqq",(0x5d),5))),
Callback=function()
(game:GetService(((Le[7]("qqzcsfzeztqD",(0x4e),4)) .. (Le[7]("zGsXzbztGXzb",(0x4e),4)) .. (Le[7]("sXsezWzYqG",(0x4e),4))))).Remotes.CommF_:InvokeServer(((Le[7]("bYDRDGWXDYRefz",(0xe7),2))),((Le[7]("YefRWtAqWeYWRRVGeeqDGtcqfA",(0x7c),3))));
end
});
BuyPipeButton=orTAr.ShopTab:Button({
Title=((Le[7]("eWebAeDecfcYqAVVVVGb",(0xf9),2))),
Desc=((Le[7]("YsWeWffbfYtGtbsW",(0xe9),2))),
Callback=function()
(game:GetService(((Le[7]("eXVeXzVD",(0xa1),4)) .. (Le[7]("XfVbVsVq",(0xa1),4)) .. (Le[7]("VqVAefVq",(0xa1),4)) .. (Le[7]("XAXDVsVt",(0xa1),4)) .. (Le[7]("Vq",(0xa1),4))))).Remotes.CommF_:InvokeServer(((Le[7]("WfDsDGWfDADYDG",(0x7f),5))),((Le[7]("RXtztRzR",(0x2f),1))));
end
});
BuyDualHeadedBladeButton=orTAr.ShopTab:Button({
Title=((Le[7]("AAYWWtAfXcWc",(0xc3),3)) .. (Le[7]("sRXcXeYqcsbD",(0xc3),3)) .. (Le[7]("AzbAYezqAzAY",(0xc3),3)) .. (Le[7]("AAWeYqWzGD",(0xc3),3))),
Desc=((Le[7]("AXqsGtGqXzXAfRtf",(0xab),1))),
Callback=function()
(game:GetService(((Le[7]("RVYAWqtGtXtV",(0x9b),5)) .. (Le[7]("YbWbYetRsRfX",(0x9b),5)) .. (Le[7]("YRWGYGtYtz",(0x9b),5))))).Remotes.CommF_:InvokeServer(((Le[7]("fttftVqAttsDcc",(0x94),2))),((Le[7]("bGGzqfsR",(0x52),3)) .. (Le[7]("YGeztzbz",(0x52),3)) .. (Le[7]("WeVzqtsW",(0x52),3)) .. (Le[7]("zGGzRtDR",(0x52),3)) .. (Le[7]("zW",(0x52),3))));
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x94b5) end
BuyBisentoButton=orTAr.ShopTab:Button({
Title=((Le[7]("qztqtXDeVARRDRVqbcfRzzDDsz",(0x9e),3))),
Desc=((Le[7]("YXVWVGecAXbAGeGfczcc",(0x6b),1))),
Callback=function()
(game:GetService(((Le[7]("ARbAbVAY",(0xdf),6)) .. (Le[7]("bGAbbcDG",(0xdf),6)) .. (Le[7]("bGeRbXbt",(0xdf),6)) .. (Le[7]("AVAbDGDb",(0xdf),6)) .. (Le[7]("bt",(0xdf),6))))).Remotes.CommF_:InvokeServer(((Le[7]("XVqAqbXfGAcYcb",(0x72),4))),((Le[7]("tVscsesezfzWtt",(0x5c),6))));
end
});
BuySoulCaneButton=orTAr.ShopTab:Button({
Title=((Le[7]("XqARbeVXbXDGsXfffWtRcYqfzXsWzR",(0x14),4))),
Desc=((Le[7]("fWtXzRzDDWRs",(0x3),1))),
Callback=function()
(game:GetService(((Le[7]("WcYYfVfRfYfstGsXzt",(0xa9),2)) .. (Le[7]("WRWsfWfGfWftzesW",(0xa9),2))))).Remotes.CommF_:InvokeServer(((Le[7]("DcfDfXzsfqtVfX",(0x1e),5))),((Le[7]("RYfGRVsRXYeeWRWzRG",(0x5b),3))));
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x7095) end
GunShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("RGfsbt",(0xec),3))),
TextXAlignment=((Le[7]("GXXbcXVf",(0x93),1)))
});
if(((3001*1757+4)%21)>=0x15)then end
BuySlingshotButton=orTAr.ShopTab:Button({
Title=((Le[7]("YGtYsAWVsVzceVVqVDVDeVVteteWeW",(0x85),4))),
Desc=((Le[7]("GYcGcDXXXGVR",(0x8b),2))),
Callback=function()
(game:GetService(((Le[7]("XeDRzfzGbA",(0xac),3)) .. (Le[7]("seGRWfWGAe",(0xac),3)) .. (Le[7]("WeADqtsqAA",(0xac),3)) .. (Le[7]("zGce",(0xac),3))))).Remotes.CommF_:InvokeServer(((Le[7]("zeqVzfcsqeGqVY",(0x6c),2))),((Le[7]("YRYtYzfXfqtqtVsqtq",(0x7a),6))));
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x8b31) end
BuyMusketButton=orTAr.ShopTab:Button({
Title=((Le[7]("qDARbbXXAtAGDXWsWWYsYbfW",(0xe),5))),
Desc=((Le[7]("ReRfYXYsYRfV",(0x10),2))),
Callback=function()
(game:GetService(((Le[7]("RctDfYtW",(0x9e),5)) .. (Le[7]("YRtstWfX",(0x9e),5)) .. (Le[7]("YetRsRfX",(0x9e),5)) .. (Le[7]("YzfztWtq",(0x9e),5)) .. (Le[7]("Ye",(0x9e),5))))).Remotes.CommF_:InvokeServer(((Le[7]("DWfRtAsWsGstGA",(0x29),1))),((Le[7]("RRRXYcWXWsRz",(0xa5),6))));
end
});
BuyFintlockButton=orTAr.ShopTab:Button({
Title=((Le[7]("RcYzzDVeWzDWbVRGYDVYctAebYesqV",(0x75),3))),
Desc=((Le[7]("GbqzGeGsGYcVcR",(0x37),4))),
Callback=function()
(game:GetService(((Le[7]("YqYXWefz",(0xd7),2)) .. (Le[7]("RDWcWbWD",(0xd7),2)) .. (Le[7]("RDfqWAWf",(0xd7),2)) .. (Le[7]("YeWcYDWc",(0xd7),2)) .. (Le[7]("Wf",(0xd7),2))))).Remotes.CommF_:InvokeServer(((Le[7]("tfsssGtfsAsYsG",(0xaf),5))),((Le[7]("qzbRGXWteAVGYWGeqt",(0x96),3))));
end
});
if(((1945*2679+2)%54)==0x11)then end
BuyRefinedFintlockButton=orTAr.ShopTab:Button({
Title=((Le[7]("tDGsbRXXtqfX",(0xb2),3)) .. (Le[7]("DeAXYGDzftAD",(0xb2),3)) .. (Le[7]("RVAXYGDtRRqW",(0xb2),3)) .. (Le[7]("DGtzAtDW",(0xb2),3))),
Desc=((Le[7]("sDDRDcDRYDWWVs",(0x26),1))),
Callback=function()
(game:GetService(((Le[7]("RDYeYXRR",(0xb0),6)) .. (Le[7]("YqRAYGWq",(0xb0),6)) .. (Le[7]("YqDDYcYf",(0xb0),6)) .. (Le[7]("RXRAWqWA",(0xb0),6)) .. (Le[7]("Yf",(0xb0),6))))).Remotes.CommF_:InvokeServer(((Le[7]("qWqfcVqcXWVqGA",(0x23),6))),((Le[7]("cVcsXAeq",(0x56),2)) .. (Le[7]("AtXqXAXV",(0x56),2)) .. (Le[7]("GRcAXcef",(0x56),2)) .. (Le[7]("ccXGcfXA",(0x56),2))));
end
});
if Le[6](Le[10][2])~=2028994907 then error(0xf633) end
BuyCanonButton=orTAr.ShopTab:Button({
Title=((Le[7]("cWqcqVbDXAXcXAqRXecqcseY",(0x2f),1))),
Desc=((Le[7]("ecVcVqetVAebeVeG",(0xc3),5))),
Callback=function()
(game:GetService(((Le[7]("RWqAWeeGAzXR",(0xe3),3)) .. (Le[7]("sYYeXeqqbsqY",(0xe3),3)) .. (Le[7]("fAqeVqGssY",(0xe3),3))))).Remotes.CommF_:InvokeServer(((Le[7]("ecbADzYqYDYYYz",(0xe2),1))),((Le[7]("YWDVDfWGWXWb",(0x8a),5))));
end
});
BuyKabuchaButton=orTAr.ShopTab:Button({
Title=((Le[7]("qcGcGAXGcbczccRqYctAYDWDze",(0xea),6))),
Desc=((Le[7]("WzYVfGWzbWfYXAqbbq",(0xeb),3))),
Callback=function()
(game:GetService(((Le[7]("qWqfGqGXceXz",(0x67),2)) .. (Le[7]("zYccGDGsGAXq",(0x67),2)) .. (Le[7]("GqGeccGDcc",(0x67),2))))).Remotes.CommF_:InvokeServer(((Le[7]("qXtssszG",(0x41),4)) .. (Le[7]("tYsDsYzX",(0x41),4)) .. (Le[7]("tXsAztsz",(0x41),4)) .. (Le[7]("fssRttzq",(0x41),4))),((Le[7]("VsbfAYRDDsYzYbYtfG",(0xd5),1))),((Le[7]("ec",(0xd6),6))));
(game:GetService(((Le[7]("teDRezYG",(0x7b),3)) .. (Le[7]("eVRDXzGc",(0x7b),3)) .. (Le[7]("eVWWVztc",(0x7b),3)) .. (Le[7]("AeRDcsbc",(0x7b),3)) .. (Le[7]("tc",(0x7b),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WRXtqGVb",(0x9c),3)) .. (Le[7]("RRbtsGte",(0x9c),3)) .. (Le[7]("tRqsDGVV",(0x9c),3)) .. (Le[7]("fRqftGGV",(0x9c),3))),((Le[7]("zctssAsAzcsWzWzRzR",(0x41),4))),((Le[7]("eq",(0x76),2))));
end
});
StatsShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("eAXDGYVGcRqz",(0x26),5))),
TextXAlignment=((Le[7]("RAWcWcYe",(0x91),5)))
});
ResetStatsShopButton=orTAr.ShopTab:Button({
Title=((Le[7]("ffRzDAGRVfVYXqVDqVeAXAcA",(0xcd),1))),
Desc=((Le[7]("AcARAWbWbfGfXfsGDV",(0x2e),2))),
Callback=function()
(game:GetService(((Le[7]("AWAseecRRzVG",(0x9b),3)) .. (Le[7]("GYfttebDDsbc",(0x9b),3)) .. (Le[7]("YsseXDssRc",(0x9b),3))))).Remotes.CommF_:InvokeServer(((Le[7]("qtGAGcVX",(0x73),2)) .. (Le[7]("qzGcGfGY",(0x73),2)) .. (Le[7]("qWceGYGX",(0x73),2)) .. (Le[7]("qfqeGtqs",(0x73),2))),((Le[7]("WYWbWbfttesz",(0xb7),2))),((Le[7]("cX",(0xf5),5))));
(game:GetService(((Le[7]("sbftsWscsDGbqAcscD",(0x3d),1)) .. (Le[7]("tGzWszsGzXGeqqXz",(0x3d),1))))).Remotes.CommF_:InvokeServer(((Le[7]("bfebeReA",(0xdf),5)) .. (Le[7]("eeeReteV",(0xdf),5)) .. (Le[7]("VfezAYeq",(0xdf),5)) .. (Le[7]("VReYVYeG",(0xdf),5))),((Le[7]("GVefVYAYbfAG",(0xac),1))),((Le[7]("AX",(0xbf),3))));
end
});
if(((1182*2045+2)%32)==0x2)then end
RandomRaceShopButton=orTAr.ShopTab:Button({
Title=((Le[7]("RzsRzzDWzAttDXfAtXWtfztY",(0xc3),5))),
Desc=((Le[7]("bbsqVbXXRsYYYWWqWe",(0xb9),4))),
Callback=function()
(game:GetService(((Le[7]("fYsqYVDWesGetRWztG",(0xb),3)) .. (Le[7]("zGfVYWszceRRtfWc",(0xb),3))))).Remotes.CommF_:InvokeServer(((Le[7]("GYzeqeqD",(0x58),4)) .. (Le[7]("zGzzqGqY",(0x58),4)) .. (Le[7]("sYztGVqA",(0x58),4)) .. (Le[7]("seqqzVqb",(0x58),4))),((Le[7]("qDqzGXGbcWVe",(0x61),2))),((Le[7]("zY",(0x27),1))));
(game:GetService(((Le[7]("tRsDzVqGzzze",(0x54),6)) .. (Le[7]("sYtcsfzAqsqV",(0x54),6)) .. (Le[7]("sVszzcqfGc",(0x54),6))))).Remotes.CommF_:InvokeServer(((Le[7]("eqebAWVY",(0xef),6)) .. (Le[7]("VseWAGbX",(0xef),6)) .. (Le[7]("ecVDAXbY",(0xef),6)) .. (Le[7]("eGADAqbz",(0xef),6))),((Le[7]("XtqbcbcbebVc",(0x83),1))),((Le[7]("Af",(0x5a),2))));
end
});
if(((1281*2853+1)%47)==0x7)then end
AccessoriesShopSection=orTAr.ShopTab:Section({
Title=((Le[7]("XAbbbeetXDGz",(0x13),1))),
TextXAlignment=((Le[7]("YDDVWDYz",(0xc),5)))
});
BuyBlackCapeButton=orTAr.ShopTab:Button({
Title=((Le[7]("cYqWGGetqzqX",(0x9d),5)) .. (Le[7]("DqtXtttYttRX",(0x9d),5)) .. (Le[7]("DGtsfftf",(0x9d),5))),
Desc=((Le[7]("RYDqAsReVcbDeb",(0xea),3))),
Callback=function()
(game:GetService(((Le[7]("qAGcGzGtGX",(0x36),6)) .. (Le[7]("qGqWcXGRcV",(0x36),6)) .. (Le[7]("zsGDGscfGV",(0x36),6)) .. (Le[7]("GtcD",(0x36),6))))).Remotes.CommF_:InvokeServer(((Le[7]("GqXqVGAcAYbVAR",(0xa0),1))),((Le[7]("eAAWRWDsDWzXDetDtfzY",(0xde),1))));
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x9cf6) end
BuySwordsmanHatButton=orTAr.ShopTab:Button({
Title=((Le[7]("DeczctqRVbVbGY",(0xf6),2)) .. (Le[7]("bbbcbXDRDcDfDW",(0xf6),2)) .. (Le[7]("bcDfYftWRV",(0xf6),2))),
Desc=((Le[7]("etetAYAcARqDGWcs",(0x79),1))),
Callback=function()
(game:GetService(((Le[7]("stbbcGsYYetf",(0x6),3)) .. (Le[7]("RftVYGWWWVsz",(0x6),3)) .. (Le[7]("WbRGzWtVqz",(0x6),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WcWXfWYRscsbWt",(0x7c),6))),((Le[7]("bGADbXAWbcAqbtAfAVcbVfAqDY",(0x6d),5))));
end
});
if Le[6](Le[10][4])~=1624958794 then error(0xaa49) end
BuyTomoeRingButton=orTAr.ShopTab:Button({
Title=((Le[7]("zGYXfsXzftWDqYYs",(0xdf),3)) .. (Le[7]("bGqqeXDGDGXVWbzA",(0xdf),3))),
Desc=((Le[7]("GDqfqAqXGfGtGYGb",(0x60),5))),
Callback=function()
(game:GetService(((Le[7]("fDWYWVWtfe",(0x16),4)) .. (Le[7]("WbWsWqfVfY",(0x16),4)) .. (Le[7]("fbYWWeWbft",(0x16),4)) .. (Le[7]("WXWY",(0x16),4))))).Remotes.CommF_:InvokeServer(((Le[7]("YGbXbVYRDXRbRV",(0xdf),4))),((Le[7]("YVDsReRDYbzGfVWcWcWs",(0xf4),4))));
end
});
if(((2760*1274+1)%22)==0xf)then end
CombatTabSection=orTAr.CombatTab:Section({
Title=((Le[7]("zbzzeDGXqfbX",(0x6a),6))),
TextXAlignment=((Le[7]("YqWYWVWG",(0x6),1)))
});
if Le[6](Le[10][1])~=1352694202 then error(0xdffc) end
PlayerInServerTotalParagraph=orTAr.CombatTab:Paragraph({
Title=((Le[7]("AXXqGsDq",(0x5e),6)) .. (Le[7]("GYAfVAVb",(0x5e),6)) .. (Le[7]("qWcXbAVG",(0x5e),6)) .. (Le[7]("AXcDGYbs",(0x5e),6)) .. (Le[7]("XDXc",(0x5e),6))),
Desc=((Le[7]("AD",(0x94),3)))
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
for NXgh,_f1KI in pairs((game:GetService(((Le[7]("GcGYGAXXcVXDce",(0x22),6))))):GetPlayers())do
if NXgh==(0x11f-0x113)then
PlayerInServerTotalParagraph:SetDesc(NXgh..((Le[7]("XccDXf",(0x4e),4)))..((Le[7]("Wffq",(0xe9),4)))..((Le[7]("RbzzfVsqYc",(0x33),1))));
elseif NXgh==(0x22c-0x22b)then
PlayerInServerTotalParagraph:SetDesc(NXgh..((Le[7]("GGqRGz",(0xb9),2)))..((Le[7]("cbcz",(0xf9),6))));
else
PlayerInServerTotalParagraph:SetDesc(NXgh..((Le[7]("XYecVf",(0xcb),6)))..((Le[7]("WeVe",(0x6e),1))));
end
end
end);
end
end);
if(((1423*828+3)%85)>=0x55)then end
local H3i={};
for YXfal,_pGS in pairs((game:GetService(((Le[7]("zAzszYGbqDGfqR",(0x3e),6))))):GetChildren())do
table.insert(H3i,_pGS.Name);
end
SelectedPlayerDropdown=orTAr.CombatTab:Dropdown({
Title=((Le[7]("tzWXWRfWYGDsfXYzWbzsWAYX",(0x63),5))),
Values=H3i,
Value=tostring(H3i[((1+0x2b2)-0x2b2)]),
Callback=function(_pOqVL)
_G.SelectedPlayer=_pOqVL;
end
});
RefreshPlayerButton=orTAr.CombatTab:Button({
Title=((Le[7]("VYYfDceD",(0x2b),4)) .. (Le[7]("RRDVecWq",(0x2b),4)) .. (Le[7]("DAVzDWDD",(0x2b),4)) .. (Le[7]("VYYfYceA",(0x2b),4)) .. (Le[7]("DsDf",(0x2b),4))),
Callback=function()
H3i={};
for _gd8iO,_hd4d9 in pairs((game:GetService(((Le[7]("zWqXGbqYcRceVD",(0x60),2))))):GetChildren())do
table.insert(H3i,_hd4d9.Name);
end
SelectedPlayerDropdown:Refresh(H3i);
end
});
if(((1469*1267+2)%90)==0x45)then end
SpectatePlayerToggle=orTAr.CombatTab:Toggle({
Title=((Le[7]("bGcWztRbfYfbYfWqRDfGWRWf",(0x59),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(OvC)
SpectatePlys=OvC;
repeat
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("XtVVVWAXAzbqDqDAbb",(0xd7),6))))).Camera.CameraSubject=
((game:GetService(((Le[7]("ffzezbsYzezzzR",(0xb0),5))))):FindFirstChild(_G.SelectedPlayer)).Character.Humanoid;
until SpectatePlys==((not(0x0==0x0)))or(not(game:GetService(((Le[7]("sztsfVsGssqfqc",(0x33),1))))):FindFirstChild(_G.SelectedPlayer));
(game:GetService(((Le[7]("qGsszqzfzRqGGeGDGW",(0x54),4))))).Camera.CameraSubject=
(game:GetService(((Le[7]("DqqDzGDDDGfRDc",(0x78),3))))).LocalPlayer.Character.Humanoid;
end
});
TeleportToPlayerToggle=orTAr.CombatTab:Toggle({
Title=((Le[7]("AVAeYebcAqfcRbbVtsDqDDzYWYtzGq",(0xcb),6))),
Value=((2<1)),
Callback=function(KHc)
_G.TeleportToPlayer=value;
pcall(function()
if _G.TeleportToPlayer then
repeat
TweenPlayer((game:GetService(((Le[7]("tYfXtXfqtRtGte",(0x26),4)))))[_G.SelectedPlayer].Character.HumanoidRootPart.CFrame);
wait();
until _G.TeleportToPlayer==(((1+1)==0x1))or
(not(game:GetService(((Le[7]("qAXzXGXVczXeXb",(0xd3),5))))):FindFirstChild(_G.SelectedPlayer));
end
StopTween(_G.TeleportToPlayer);
end);
end
});
if(((160*1406+3)%42)>=0x2a)then end
local RwS={};
if Le[6](Le[10][2])~=2028994907 then error(0x7508) end
if World1 then
RwS={((Le[7]("WXDDWqWzReWfWsYX",(0xc),5))),((Le[7]("DcRVRDYYYcRb",(0xad),6))),((Le[7]("fesfsAGWGqGfeAcbGzGYqV",(0xba),5))),((Le[7]("GYXDcVcqcDcV",(0xd6),5))),((Le[7]("cDGfqqqsGDqfVAXeqRXGXAXAXXXV",(0x42),5))),((Le[7]("fAYYYGWVYfYz",(0x6),4))),((Le[7]("sAsXzbzXzXcVeVqVGXGWXt",(0x68),2))),
((Le[7]("DfbtbGbzbzDtWGDtDzYc",(0xd5),4))),((Le[7]("WRRcRYRfRtYcWeYYWb",(0xf8),4))),((Le[7]("YeRtsYztzRqtGtzftfXsXRcY",(0x20),6))),((Le[7]("RWRctzzcssqcGczGtGXXcsGz",(0x2b),6))),((Le[7]("cXqAGXVbctGcXcXYXAXGbcbf",(0xc6),5))),((Le[7]("bWDGDVReRXWf",(0xec),2))),((Le[7]("AqReDAzWcfqGcGzXDDRtDsWXDA",(0xad),3))),
((Le[7]("GAGRWDDRAseGDXAeGV",(0xbe),3)) .. (Le[7]("GbsRtWVtbsRXfbYVGb",(0xbe),3))),((Le[7]("eVAqbRAbbcAcARRXtYWVRtDeRb",(0x75),5))),((Le[7]("RfYbWqRfbXfbtXfztztX",(0x77),6))),((Le[7]("zDqWqbGWcWqYsYXeVWXc",(0x12),6)))};
elseif World2 then
RwS={((Le[7]("ccGXGWAeVbcscsXV",(0x72),4))),((Le[7]("DAfGfzsYzDezcGGeXbXz",(0x32),1))),((Le[7]("GbzzzXzzVzXXqbGRcc",(0x57),4))),((Le[7]("XAVeVeeGeVAbAXRq",(0x22),2)) .. (Le[7]("XbXtVYVbeXAbDcWA",(0x22),2))),((Le[7]("tqeeWAzDbDsGfcWbbDetXsqXqA",(0x9d),3))),((Le[7]("GWctXbcWzYeGeGeYbqVs",(0xf0),6))),((Le[7]("YAWcYeftfXstsW",(0x12),1))),
((Le[7]("AGbYAVRVRtRcYGYstb",(0xd0),1))),((Le[7]("VsAGetbGDGAqVqDsRWRtWGWfWq",(0xa1),6))),((Le[7]("VDbDAtte",(0xd6),1)) .. (Le[7]("VzAGAtDc",(0xd6),1)) .. (Le[7]("XfVcAtDq",(0xd6),1)) .. (Le[7]("bcbWAXRf",(0xd6),1)) .. (Le[7]("bc",(0xd6),1))),((Le[7]("AcWcGqtqzsttfDDtVYVYDW",(0x71),3))),((Le[7]("AAAtGXGYfWceYWYqGARfeG",(0x9a),3))),((Le[7]("YXWqWqVzszVszRcYfWsY",(0x81),3))),
((Le[7]("cDVqVRVtVsAcADVD",(0xf5),6)) .. (Le[7]("cbXYXAVYeYXRGRbq",(0xf5),6))),((Le[7]("YeRsRRDDRVfGRbYDWVWVWfYW",(0x6),5))),((Le[7]("fqtXfzsXzXtcWcGVqzqqtAcDXAXYcb",(0x1d),6)))};
elseif World3 then
RwS={((Le[7]("XGGDGDqqGRqcqV",(0xc0),5))),((Le[7]("DAWfYcWRsYRXYWWAtq",(0x93),5))),((Le[7]("cbGYqqVbtzzzDeXDAseq",(0xdb),3))),((Le[7]("VReGVDXX",(0x7),6)) .. (Le[7]("cVzsVfef",(0x7),6)) .. (Le[7]("XtXcqbes",(0x7),6)) .. (Le[7]("XYXGqbee",(0x7),6)) .. (Le[7]("eG",(0x7),6))),((Le[7]("GsczebVeVfbRbf",(0x9f),1))),((Le[7]("bVVDAceRAzWeRGAfbDDDDqDz",(0xb8),4))),
((Le[7]("VXVtVAeqWYcAtWXRcXYtzAXGAWtest",(0x76),3))),((Le[7]("ftRzeqscDeAeqtDWttqssGRcRefe",(0xbe),3))),((Le[7]("DGAfAzWR",(0xc6),4)) .. (Le[7]("DbetAzbD",(0xc6),4)) .. (Le[7]("etYzDWAA",(0xc6),4)) .. (Le[7]("esAsAAbe",(0xc6),4))),((Le[7]("XqctVGXtXtAsRseGebAebRbfRD",(0x10),2))),((Le[7]("GAcRceXRVRcDqDeAAeAVVz",(0xeb),6))),
((Le[7]("beefeXVcVWqbAtecbcbYbAbG",(0x63),5))),((Le[7]("RsRWYzYWYWtfqfWYtAtXsbqf",(0xa9),2))),((Le[7]("XVAXfXGGWqDzVtRDstsYYWeW",(0xe1),3))),((Le[7]("cAcYXDGAzWecefetAqbYee",(0xe6),6)))};
end
if(((2743*3864+5)%88)==0x32)then end
SelectedTeleportIslandDropdown=orTAr.TeleportTab:Dropdown({
Title=((Le[7]("cAVcXfVsGqcbAVfAzfWzzfzz",(0x23),1))),
Values=RwS,
Value=RwS[(0x383-0x382)],
Callback=function(_brJqp)
_G.SelectIsland=_brJqp;
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xa648) end
AutoTeleportToIslandToggle=orTAr.TeleportTab:Toggle({
Title=((Le[7]("WszGsqtYYARDsVbDVGqqAYeqeWqqGW",(0x98),1))),
Value=(((1+1)==0x1)),
Callback=function(WY7)
_G.TeleportIsland=WY7;
if _G.TeleportIsland then
repeat
wait();
if _G.SelectIsland==((Le[7]("RWDsDsRtWRYcYVYR",(0xee),4)))then
TweenPlayer(CFrame.new((979.79895019531+0x1-0x1),(16.516613006592+0x0),(1429.0466308594*1.0)));
elseif _G.SelectIsland==((Le[7]("AWefeqesesAf",(0xb4),4)))then
TweenPlayer(CFrame.new(-(2566.4296875+0x1-0x1),(6.8556680679321+0x0),(2045.2561035156+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("XDcGcWXqctXRDXeVXsXWVR",(0x81),4)))then
TweenPlayer(CFrame.new(-(690.33081054688+0x0),(15.09425163269+0x1-0x1),(1582.2380371094*1.0)));
elseif _G.SelectIsland==((Le[7]("eAAfbDbVbfAD",(0xf0),5)))then
TweenPlayer(CFrame.new(-(1612.7957763672+0x0),(36.852081298828+0x1-0x1),(149.12843322754+0x0)));
elseif _G.SelectIsland==((Le[7]("GYcsXAcqVYesGDAXeWVXVqVDVGVA",(0xd9),5)))then
TweenPlayer(CFrame.new(-(1181.3093261719*1.0),(4.7514905929565*1.0),(3803.5456542969*1.0)));
elseif _G.SelectIsland==((Le[7]("tAARetzztXqA",(0xbd),3)))then
TweenPlayer(CFrame.new((944.15789794922*1.0),(20.919729232788+0x1-0x1),(4373.3002929688*1.0)));
elseif _G.SelectIsland==((Le[7]("RYRbYWYbYbtDqDWDfbfzzG",(0xb4),2)))then
TweenPlayer(CFrame.new((1347.8067626953*1.0),(104.66806030273+0x0),-(1319.7370605469+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("VsVbeGDGARAbbXbGDRYV",(0x7),2)))then
TweenPlayer(CFrame.new(-(4914.8212890625+0x1-0x1),(50.963626861572+0x0),(4281.0278320313+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("XVVeXseeesAXARbeec",(0xe8),6)))then
TweenPlayer(CFrame.new(-(1427.6203613281*1.0),(7.2881078720093+0x1-0x1),-(2792.7722167969+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("DqtsAXDDYGfAbsqAtRWXtWDX",(0x49),3)))then
TweenPlayer(CFrame.new(-(4869.1025390625+0x0),(733.46051025391*1.0),-(2667.0180664063+0x0)));
elseif _G.SelectIsland==((Le[7]("eVVGXDRAbcVteRARAGbqWRYf",(0xa3),4)))then
(game:GetService(((Le[7]("qtzzzRqcqY",(0x5b),4)) .. (Le[7]("zfqXzeqRqz",(0x5b),4)) .. (Le[7]("qfzqzYzfGc",(0x5b),4)) .. (Le[7]("zDzz",(0x5b),4))))).Remotes.CommF_:InvokeServer(((Le[7]("fzsGtYtWzqsbsWGzzWzYqGGbqzGzcc",(0x3d),4))),Vector3.new(
-(4607.82275*1.0),(872.54248+0x1-0x1),-(1667.55688*1.0)));
elseif _G.SelectIsland==((Le[7]("fszWzYeAcqczcXcXeWVfXWXt",(0x55),1)))then
(game:GetService(((Le[7]("qbGXcqGsGV",(0x35),6)) .. (Le[7]("qcqfcVGYce",(0x35),6)) .. (Le[7]("zzGRGzctGe",(0x35),6)) .. (Le[7]("GscR",(0x35),6))))).Remotes.CommF_:InvokeServer(((Le[7]("WGfXWfWttcfRftqGtttfsXzRzGqGqV",(0x1f),4))),Vector3.new(
-(7894.6176757813+0x1-0x1),(5547.1416015625+0x1-0x1),-(380.29119873047+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("qGGttDAetqzs",(0x4),3)))then
TweenPlayer(CFrame.new((4875.330078125*1.0),(5.6519818305969+0x1-0x1),(734.85021972656+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("qRcqeReAeRGeAVVAVqVeVbVVVe",(0xdc),5)))then
TweenPlayer(CFrame.new(-(5247.7163085938*1.0),(12.883934020996+0x0),(8504.96875+0x0)));
elseif _G.SelectIsland==((Le[7]("tzGXGVqAcVAR",(0x68),1)) .. (Le[7]("ttGfqVqAcVAR",(0x68),1)) .. (Le[7]("fXqsGfqcXDct",(0x68),1)))then
(game:GetService(((Le[7]("XVqAGqXGXXXV",(0xcb),5)) .. (Le[7]("qbGbqeXRqRcX",(0xcb),5)) .. (Le[7]("qRGGqGXYXz",(0xcb),5))))).Remotes.CommF_:InvokeServer(((Le[7]("tDsGttzGsbsfzRcRqGqRGsGecqXXct",(0x59),2))),Vector3.new(
(61163.8515625*1.0),(11.6796875+0x0),(1819.7841796875+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("cVcDcAqRszVAVYVWAbAYbYbtet",(0xe0),6)))then
TweenPlayer(CFrame.new((5127.1284179688+0x0),(59.501365661621+0x0),(4105.4458007813+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("zWftfXzGzbWRfVzfzzsq",(0xaa),5)))then
TweenPlayer(CFrame.new(-(1442.16553+0x1-0x1),(29.8788261*1.0),-(28.3547478*1.0)));
elseif _G.SelectIsland==((Le[7]("WXRsDAzbDXfstffczDst",(0xf4),1)))then
TweenPlayer(CFrame.new(-(2850.20068*1.0),(7.39224768+0x1-0x1),(5354.99268+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("eXRcDDfqRqYbtzfR",(0xeb),1)))then
TweenPlayer(CFrame.new(-(380.47927856445+0x1-0x1),(77.220390319824*1.0),(255.82550048828*1.0)));
elseif _G.SelectIsland==((Le[7]("ecbeRXRsRVzXRefRfXsW",(0xde),1)))then
TweenPlayer(CFrame.new(-(11.311455726624+0x0),(29.276733398438+0x1-0x1),(2771.5224609375+0x0)));
elseif _G.SelectIsland==((Le[7]("qfqzqRVGARceceXtAG",(0x53),2)))then
TweenPlayer(CFrame.new((3780.0302734375*1.0),(22.652164459229+0x1-0x1),-(3498.5859375*1.0)));
elseif _G.SelectIsland==((Le[7]("GGqXYete",(0x4e),3)) .. (Le[7]("XGAXDecb",(0x4e),3)) .. (Le[7]("cGqXWbWX",(0x4e),3)) .. (Le[7]("cGsXzeDA",(0x4e),3)))then
TweenPlayer(CFrame.new(-(483.73370361328*1.0),(332.0383605957*1.0),(595.32708740234+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("sYfefbfsfRzXztzDWVfXsGsVse",(0x28),5)))then
TweenPlayer(CFrame.new((2284.4140625+0x0),(15.152037620544+0x1-0x1),(875.72534179688*1.0)));
elseif _G.SelectIsland==((Le[7]("seVbbRtDARWzGGAXqVAe",(0xee),3)))then
TweenPlayer(CFrame.new(-(2448.5300292969+0x0),(73.016105651855*1.0),-(3210.6306152344+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("sesbstzWzXzYsD",(0x55),6)))then
TweenPlayer(CFrame.new((424.12698364258+0x0),(211.16171264648*1.0),-(427.54049682617+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("fztVsRzqzRzsqVGqst",(0x4d),6)))then
TweenPlayer(CFrame.new(-(1503.6224365234*1.0),(219.7956237793+0x1-0x1),(1369.3101806641*1.0)));
elseif _G.SelectIsland==((Le[7]("DbRGXWceYstWqbstsbqGqWAesf",(0xb6),3)))then
TweenPlayer(CFrame.new(-(5622.033203125+0x1-0x1),(492.19604492188*1.0),-(781.78552246094+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("bVRAtqDDDbWG",(0xf3),2)) .. (Le[7]("AtbYYXtbDbRA",(0xf3),2)) .. (Le[7]("bWDbRADYRb",(0xf3),2)))then
TweenPlayer(CFrame.new((753.14288330078*1.0),(408.23559570313+0x0),-(5274.6147460938*1.0)));
elseif _G.SelectIsland==((Le[7]("AYVceYeYqsAXVRezVXAtbD",(0xe1),5)))then
TweenPlayer(CFrame.new(-(6127.654296875+0x0),(15.951762199402+0x0),-(5040.2861328125+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("sYzDqqGfeAGRGzGDcqcVet",(0x58),2)))then
TweenPlayer(CFrame.new((923.40197753906+0x0),(125.05712890625*1.0),(32885.875+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("YtRDRWsefbYsYGYeWcWs",(0xf2),4)))then
TweenPlayer(CFrame.new((6148.4116210938+0x1-0x1),(294.38687133789+0x0),-(6741.1166992188+0x0)));
elseif _G.SelectIsland==((Le[7]("DtRRYDYVYsts",(0xd4),2)) .. (Le[7]("DsWzszYDWDWq",(0xd4),2)) .. (Le[7]("YWYDWfWD",(0xd4),2)))then
TweenPlayer(CFrame.new(-(3032.7641601563+0x1-0x1),(317.89672851563+0x0),-(10075.373046875+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("fVfGtetGtGqcXcsRzGzVzWcq",(0x83),2)))then
TweenPlayer(CFrame.new((4816.8618164063+0x0),(8.4599885940552*1.0),(2863.8195800781+0x0)));
elseif _G.SelectIsland==((Le[7]("YeWcYqYDRVzVzGzVYqXYGeXecteGeA",(0xa),1)))then
TweenPlayer(CFrame.new(-(288.74060058594+0x1-0x1),(49326.31640625*1.0),-(35248.59375*1.0)));
elseif _G.SelectIsland==((Le[7]("fXffscftYczzzeqcGDzA",(0x48),6)))then
TweenPlayer(CFrame.new((2681.2736816406+0x1-0x1),(1682.8092041016*1.0),-(7190.9853515625+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("RfWXWAff",(0x13),1)) .. (Le[7]("WXWbsezb",(0x13),1)) .. (Le[7]("WGzcRGtq",(0x13),1)) .. (Le[7]("WYzcRAtt",(0x13),1)) .. (Le[7]("Ws",(0x13),1)))then
(game:GetService(((Le[7]("RRDqzRzc",(0x28),3)) .. (Le[7]("GDRGRRVG",(0x28),3)) .. (Le[7]("GDWcsRDG",(0x28),3)) .. (Le[7]("cRRGDDcG",(0x28),3)) .. (Le[7]("DG",(0x28),3))))).Remotes.CommF_:InvokeServer(((Le[7]("WRfqtVtqsYzezDtDGqGDGXcfXGcsVV",(0x25),6))),Vector3.new(
-(5083.26025390625+0x0),(314.6056823730469+0x1-0x1),-(3175.673095703125*1.0)));
elseif _G.SelectIsland==((Le[7]("WAAeWqYGqzqtRR",(0xb2),3)))then
TweenPlayer(CFrame.new(-(260.65557861328*1.0),(49325.8046875*1.0),-(35253.5703125+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("qYzqzczeVsGzqRqAGV",(0x56),4)))then
TweenPlayer(CFrame.new(-(290.7376708984375+0x1-0x1),(6.729952812194824+0x0),(5343.5537109375+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("cWzzGRGqcAAfVDcXczXzXbVA",(0x6f),4)))then
TweenPlayer(CFrame.new((5291.24951+0x0),(1005.4433+0x0),(393.762421+0x1-0x1),(0.994222522+0x0),(9.45717726e-9*1.0),
-(0.10733854*1.0),-(7.08227299e-9+0x0),(0x1c-0x1b),(2.25065655e-8+0x0),(0.10733854*1.0),-(2.16163336e-8+0x0),
(0.994222522+0x0)));
elseif _G.SelectIsland==((Le[7]("bfeWeWeqeYVcVAVcqcVWARAWAcbzbe",(0x61),5)))then
TweenPlayer(CFrame.new(-(13274.528320313*1.0),(531.82073974609+0x0),-(7579.22265625+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("DzDqbDbDDbDADf",(0xd8),4)))then
(game:GetService(((Le[7]("YYYcWffGfcfAfRtWze",(0xb1),2)) .. (Le[7]("WGWAfXWRfXfestsX",(0xb1),2))))).Remotes.CommF_:InvokeServer(((Le[7]("eVbfbtDYRbRAYfDstqfetAzAsVGsGe",(0xcc),1))),Vector3.new(
-(12471.169921875+0x1-0x1),(374.94024658203+0x0),-(7551.677734375+0x0)));
elseif _G.SelectIsland==((Le[7]("RbYbWDfqWbYcDDtetzzbzYqYzzsz",(0x50),6)))then
TweenPlayer(CFrame.new(-(9515.3720703125+0x0),(164.00624084473*1.0),(5786.0610351562+0x0)));
elseif _G.SelectIsland==((Le[7]("VesXGeqe",(0x6e),3)) .. (Le[7]("eGsXqVYe",(0x6e),3)) .. (Le[7]("bqcGcGVb",(0x6e),3)) .. (Le[7]("qGeXXeeb",(0x6e),3)))then
TweenPlayer(CFrame.new(-(902.56817626953+0x1-0x1),(79.93204498291+0x1-0x1),-(10988.84765625+0x0)));
elseif _G.SelectIsland==((Le[7]("cAcXXbXXXXAVRVVbVteWAzbcDs",(0x1a),2)))then
TweenPlayer(CFrame.new(-(2062.7475585938+0x1-0x1),(50.473892211914+0x1-0x1),-(10232.568359375+0x0)));
elseif _G.SelectIsland==((Le[7]("sczesfGzVtcRcqcYeDVcbW",(0x51),1)))then
TweenPlayer(CFrame.new(-(1884.7747802734375+0x0),(19.327526092529297+0x0),-(11666.8974609375+0x0)));
elseif _G.SelectIsland==((Le[7]("bteAAbAqbXWRRebqbfDfDVRX",(0xbc),4)))then
TweenPlayer(CFrame.new((87.94276428222656+0x0),(73.55451202392578+0x0),-(12319.46484375+0x1-0x1)));
elseif _G.SelectIsland==((Le[7]("esbGAtRcRqzfDAWGtRfRzesY",(0xd5),1)))then
TweenPlayer(CFrame.new(-(1014.4241943359375*1.0),(149.11068725585938+0x0),-(14555.962890625*1.0)));
elseif _G.SelectIsland==((Le[7]("tVGVGGGseVXsGWGzGDqYGGcW",(0x3e),5)))then
TweenPlayer(CFrame.new(-(16218.6826+0x1-0x1),(9.08636189*1.0),(445.618408+0x1-0x1),-(0.0610186495+0x1-0x1),(1.10512588e-9*1.0),
-(0.99813664+0x0),-(1.83458475e-8+0x0),(0xe7-0xe6),(2.22871765e-9+0x1-0x1),(0.99813664+0x1-0x1),(1.84476558e-8*1.0),
-(0.0610186495*1.0)));
elseif _G.SelectIsland==((Le[7]("stsGDetWfRGGteXRAtDqRb",(0x2c),3)))then
TweenPlayer(CFrame.new((5743.31934+0x0),(1206.90991+0x1-0x1),(936.011047+0x0),(0.475779682+0x1-0x1),-(3.66404773e-9+0x1-0x1),
-(0.879564524*1.0),(2.54969592e-8+0x1-0x1),(0xf-0xe),(9.62622693e-9+0x0),(0.879564524+0x1-0x1),-(2.7006184e-8+0x1-0x1),
(0.475779682+0x1-0x1)));
end
until not _G.TeleportIsland;
end
StopTween(_G.TeleportIsland);
end
});
if(((2264*3475+3)%94)>=0x5e)then end
TeleportNpcSection=orTAr.TeleportTab:Section({
Title=((Le[7]("cRWDWW",(0xa0),3))),
TextXAlignment=((Le[7]("DfzsXXzA",(0xcd),3)))
});
local R74={};
if Le[6](Le[10][4])~=1624958794 then error(0xc397) end
if World1 then
R74={((Le[7]("RXYAYcRf",(0xad),6)) .. (Le[7]("bXeDYsWR",(0xad),6)) .. (Le[7]("RWYGWbYz",(0xad),6)) .. (Le[7]("YVYYDbAY",(0xad),6)) .. (Le[7]("WeWX",(0xad),6))),((Le[7]("ADVWVWeRXs",(0x69),5)) .. (Le[7]("AfeeeGVDAY",(0x69),5)) .. (Le[7]("eRqbAqVVbz",(0x69),5)) .. (Le[7]("VAVceA",(0x69),5))),((Le[7]("RcDVDGDVDc",(0xe0),4)) .. (Le[7]("bzfRYYDsDc",(0xe0),4)) .. (Le[7]("bWbtfsYtDA",(0xe0),4)) .. (Le[7]("AzDqbY",(0xe0),4))),((Le[7]("RRWbWWYXYeWtWzsXRVtDtWtVtftVtf",(0x12),5))),((Le[7]("bzAbeWAbWbDRAtDGbW",(0xbf),4))),
((Le[7]("tRzezXzqsVzzse",(0xb0),5))),((Le[7]("GDXqcAVqXDcWqRAqefbGbeDRDDAs",(0xcf),6)))};
elseif World2 then
R74={((Le[7]("fRzDXRWDeReWstWRXRVRDDqRfW",(0x70),3))),((Le[7]("zftqsVzsGDqcqYXRXfVzqzAzbVAA",(0x41),1))),((Le[7]("XRXbVWVXVWVfbz",(0x2c),2)) .. (Le[7]("XRVAetRbVWeqet",(0x2c),2)) .. (Le[7]("XeXtVsVYebAb",(0x2c),2))),((Le[7]("zbfAsGtfsbsX",(0x34),4)) .. (Le[7]("fzfztWcbqbtR",(0x34),4)) .. (Le[7]("fDtDtqtX",(0x34),4))),((Le[7]("RXDGbRDf",(0xdd),4))),((Le[7]("VYesAXbqAYbsRRftDcRYfq",(0xf6),2))),
((Le[7]("qRYDbDtWGtzDcRzRWW",(0x60),3)) .. (Le[7]("WDYRRRYRVRXWttqDtD",(0x60),3))),((Le[7]("fVfYtYtcsDtX",(0x78),6))),((Le[7]("VDsGqAezAVDtXccWWc",(0x19),3)) .. (Le[7]("XRfGGbzzfVfzWADYqq",(0x19),3))),((Le[7]("DsbYbADfbsRctfYz",(0xda),4)) .. (Le[7]("bRDqbAbDDRDXRbDz",(0xda),4))),((Le[7]("tGsXsbzRzGsA",(0x5e),6)) .. (Le[7]("tstDsXtRWqqf",(0x5e),6)) .. (Le[7]("sbsXzWzRqs",(0x5e),6))),((Le[7]("DeDtRsYGWqWVsq",(0xd5),2))),
((Le[7]("beVYecVceDVq",(0xe3),5))),((Le[7]("WeDbDXRfDYfXYtWfYDWf",(0x5),5))),((Le[7]("VcGRXcceXeXRVcXz",(0x85),4))),((Le[7]("sAzczeqeczebGcVq",(0x73),2))),((Le[7]("cWcWXYVAVVeDVVGWbqec",(0xea),6))),((Le[7]("DcRtRsYYDc",(0xb6),6)))};
elseif World3 then
R74={((Le[7]("DctGtefzRVzbtftsfG",(0x9e),5)) .. (Le[7]("WVfsRYzXtGtqfcfstY",(0x9e),5))),((Le[7]("YDWAWzfssD",(0xbe),2)) .. (Le[7]("YDfqsDGXte",(0xbe),2)) .. (Le[7]("YftzqffbtG",(0xbe),2)) .. (Le[7]("WDfYfe",(0xbe),2))),((Le[7]("tszcqtVGqVqYqDqWGeVX",(0x6d),2))),((Le[7]("DzDWDqefWsWXWsfstsWY",(0x85),6))),((Le[7]("bzbqbXbbfXWDqYttAzYqfXVVXV",(0xce),3))),((Le[7]("tfqbAGWYqVDt",(0x56),3))),
((Le[7]("efefbAbDDqRqbq",(0xd3),6))),((Le[7]("bGeDAYesAYAf",(0xc1),4))),((Le[7]("VfbVRsbAGqbYWbXYAVVfebGf",(0xb7),3))),((Le[7]("XfXXXXXfeteRXseRbGRRRsWDYc",(0x86),1))),((Le[7]("qtqDGVGqXf",(0x67),2)))};
end
if(((824*2535+4)%17)>=0x11)then end
SelectedNpcTeleport=orTAr.TeleportTab:Dropdown({
Title=((Le[7]("zGezeWqXAXVYYYYtWz",(0xd6),4))),
Values=R74,
Value=R74[(0x322-0x321)],
Callback=function(WDwB)
_G.SelectNPC=WDwB;
end
});
if Le[6](Le[10][1])~=1352694202 then error(0xeca1) end
TeleportToNpcToggle=orTAr.TeleportTab:Toggle({
Title=((Le[7]("GcqfGeWbsYRqzsqAYVzVtzWs",(0x56),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Zy9wG)
_G.TeleportNPC=Zy9wG;
if _G.TeleportNPC then
repeat
wait();
if _G.SelectNPC==((Le[7]("qscAXAcAeGeeGDbbebetVtetVs",(0x59),5)))then
TweenPlayer(CFrame.new((703.372986*1.0),(186.985519+0x1-0x1),(654.522034+0x1-0x1),(0x162-0x161),(0x0-0x0),(0xda-0xda),(0x277-0x277),(0x1a-0x19),(0x1e7-0x1e7),(0x0-0x0),(0x0-0x0),(0x279-0x278)));
elseif _G.SelectNPC==((Le[7]("GAGcqbsXXzVYVteqAcesbAbsDDAY",(0xda),6)))then
TweenPlayer(CFrame.new(-(2574.43335+0x1-0x1),(1627.92371*1.0),-(3739.35767*1.0),(0.378697902+0x1-0x1),-(9.06400288e-9+0x0),
(0.92552036+0x1-0x1),-(8.95582009e-9+0x0),(0x31b-0x31a),(1.34578926e-8+0x0),-(0.92552036+0x0),-(1.33852689e-8+0x0),
(0.378697902+0x0)));
elseif _G.SelectNPC==((Le[7]("qYqzGfcRcbXWXXXWXfAz",(0x3c),2)) .. (Le[7]("qRGGccGscWXWXsVWAcRf",(0x3c),2)))then
TweenPlayer(CFrame.new(-(6437.87793*1.0),(250.645355*1.0),-(4498.92773+0x1-0x1),(0.502376854*1.0),-(1.01223634e-8+0x1-0x1),
-(0.864648759+0x0),(2.34106086e-8+0x1-0x1),((1+0x1b5)-0x1b5),(1.89508653e-9+0x1-0x1),(0.864648759*1.0),-(2.11940012e-8+0x0),
(0.502376854+0x0)));
elseif _G.SelectNPC==((Le[7]("qAGbqDVe",(0x72),2)) .. (Le[7]("qXqzGGcG",(0x72),2)) .. (Le[7]("zRXXezGz",(0x72),2)) .. (Le[7]("ztqAGYGA",(0x72),2)))then
TweenPlayer(CFrame.new(-(408.098846*1.0),(16.0459061*1.0),(247.432846*1.0),(0.028394036+0x0),(6.17599138e-10+0x1-0x1),
(0.999596894+0x0),-(5.57905944e-9+0x1-0x1),(0x16a-0x169),-(4.59372484e-10+0x1-0x1),-(0.999596894+0x0),-(5.56376767e-9+0x1-0x1),
(0.028394036*1.0)));
elseif _G.SelectNPC==((Le[7]("AeztfbYf",(0xb7),3)))then
TweenPlayer(CFrame.new(-(401.783722*1.0),(73.0859299+0x1-0x1),(262.306702+0x0),((1+0x142)-0x142),(0x153-0x153),(0x233-0x233),(0x0-0x0),(0x288-0x287),((0+0x251)-0x251),(0x1f1-0x1f1),(0x226-0x226),(0x109-0x108)));
elseif _G.SelectNPC==((Le[7]("XAGqGfVWceqVqfXsXWXfcV",(0xc4),5)))then
TweenPlayer(CFrame.new(-(385.84726+0x0),(73.0458984*1.0),(316.088806*1.0),((1+0x264)-0x264),(0x30f-0x30f),(0x6e-0x6e),(0x136-0x136),(0x292-0x291),(0xd1-0xd1),(0x0-0x0),(0x16-0x16),(0x2bd-0x2bc)));
elseif _G.SelectNPC==((Le[7]("GscXctVtqD",(0x96),1)) .. (Le[7]("GYXtXbefef",(0x96),1)) .. (Le[7]("czAzqAeqVR",(0x96),1)) .. (Le[7]("XqcYXq",(0x96),1)))then
TweenPlayer(CFrame.new(-(450.725464+0x1-0x1),(73.0458984+0x0),(355.636902*1.0),-(0.780352175*1.0),-(2.7266168e-8*1.0),
(0.625340283*1.0),(9.78516468e-9*1.0),(0x2ce-0x2cd),(5.58128797e-8+0x1-0x1),-(0.625340283*1.0),(4.96727601e-8*1.0),
-(0.780352175+0x0)));
elseif _G.SelectNPC==((Le[7]("AYVRetVXetet",(0x5f),5)))then
TweenPlayer(CFrame.new(-(341.498322+0x0),(331.886444+0x1-0x1),(643.024963+0x1-0x1),((1+0x354)-0x354),(0x368-0x368),(0x1c2-0x1c2),((0+0x1e0)-0x1e0),((1+0x314)-0x314),(0x0-0x0),((0+0x6d)-0x6d),(0x28c-0x28c),(0xd5-0xd4)));
elseif _G.SelectNPC==((Le[7]("qYcGczeDeeAtARDt",(0x98),1)))then
TweenPlayer(CFrame.new(-(1885.16016+0x1-0x1),(88.3838196*1.0),-(1912.28723+0x0),-(0.513468027*1.0),(0x30c-0x30c),(0.858108759+0x0),(0x111-0x111),(0xe-0xd),(0x192-0x192),
-(0.858108759+0x1-0x1),((0+0x181)-0x181),-(0.513468027*1.0)));
elseif _G.SelectNPC==((Le[7]("fGfqfztDtVsDsDsRGR",(0x9a),2)) .. (Le[7]("WVWsfqtctsqVXqsXzq",(0x9a),2)))then
TweenPlayer(CFrame.new(-(346.820221+0x0),(72.9856339+0x1-0x1),(1194.36218*1.0),(0x108-0x107),(0x0-0x0),(0x12a-0x12a),(0x1d4-0x1d4),(0x2a2-0x2a1),(0x0-0x0),((0+0x359)-0x359),(0x6c-0x6c),(0x103-0x102)));
elseif _G.SelectNPC==((Le[7]("qXzRqRcR",(0x7f),2)) .. (Le[7]("GcVWqtqe",(0x7f),2)) .. (Le[7]("szzRqzGV",(0x7f),2)) .. (Le[7]("zcqAzsGq",(0x7f),2)))then
TweenPlayer(CFrame.new(-(428.072998*1.0),(72.9495239+0x1-0x1),(1445.32422*1.0),(0x10-0xf),(0xcc-0xcc),(0x35d-0x35d),(0x0-0x0),((1+0x204)-0x204),((0+0x25)-0x25),(0x22c-0x22c),(0x8e-0x8e),(0x24c-0x24b)));
elseif _G.SelectNPC==((Le[7]("zsszsXzGzG",(0x47),4)) .. (Le[7]("sAttXeqDzY",(0x47),4)) .. (Le[7]("sDtssqzGsW",(0x47),4)) .. (Le[7]("sAts",(0x47),4)))then
TweenPlayer(CFrame.new(-(1349.77295+0x1-0x1),(72.9853363+0x1-0x1),-(1045.12964+0x0),(0.866493046+0x1-0x1),(0xb2-0xb2),-(0.499189168+0x1-0x1),((0+0x372)-0x372),((1+0x67)-0x67),((0+0x1ef)-0x1ef),
(0.499189168*1.0),((0+0xa0)-0xa0),(0.866493046+0x1-0x1)));
elseif _G.SelectNPC==((Le[7]("WYefVzRGsXYeYe",(0x6e),3)))then
TweenPlayer(CFrame.new(-(2777.45288+0x1-0x1),(72.9919434+0x1-0x1),-(3572.25732+0x1-0x1),(0x22b-0x22a),(0x0-0x0),((0+0xdd)-0xdd),((0+0x215)-0x215),(0x15-0x14),(0x208-0x208),((0+0x1f4)-0x1f4),(0x94-0x94),(0x304-0x303)));
elseif _G.SelectNPC==((Le[7]("AAVYVDVbeeYAbsAzAXAz",(0xa9),4)))then
TweenPlayer(CFrame.new((635.172546+0x1-0x1),(125.976357*1.0),(33219.832+0x0),(0x1bd-0x1bc),(0x4b-0x4b),(0x170-0x170),(0x0-0x0),((1+0x11d)-0x11d),(0x0-0x0),(0xdc-0xdc),(0x103-0x103),(0xa7-0xa6)));
elseif _G.SelectNPC==((Le[7]("XGGAqsqAGVqV",(0xc5),5)))then
TweenPlayer(CFrame.new((629.146851+0x0),(312.307373+0x1-0x1),-(531.624146+0x1-0x1),(0x2-0x1),(0x7d-0x7d),(0x263-0x263),((0+0x1f0)-0x1f0),(0x37-0x36),(0x313-0x313),(0x27e-0x27e),((0+0x374)-0x374),(0x15-0x14)));
elseif _G.SelectNPC==((Le[7]("GWcYctXeXGVYXtbc",(0x3f),2)))then
TweenPlayer(CFrame.new((937.953003*1.0),(181.083359*1.0),(33277.9297*1.0),(0x77-0x76),-(8.60126406e-8+0x0),
(3.81773896e-17+0x0),(8.60126406e-8*1.0),(0x370-0x36f),-(1.89969598e-16*1.0),
-(3.8177373e-17*1.0),(1.89969598e-16*1.0),(0x2bc-0x2bb)));
elseif _G.SelectNPC==((Le[7]("ARcWXtezeXbbAeDe",(0x2e),3)))then
TweenPlayer(CFrame.new((1322.80835*1.0),(126.345039+0x1-0x1),(33135.8789+0x1-0x1),(0.988783717+0x1-0x1),-(8.69797603e-8+0x1-0x1),
-(0.149354503+0x1-0x1),(8.62223786e-8+0x0),(0x8-0x7),-(1.15461916e-8+0x0),(0.149354503+0x1-0x1),-(1.46101409e-9*1.0),
(0.988783717+0x0)));
elseif _G.SelectNPC==((Le[7]("RRWezADGWzYRYeYWYcYs",(0x10),5)))then
TweenPlayer(CFrame.new((941.228699+0x0),(40.4686775+0x0),(32778.9922+0x0),-(0.818029106+0x0),-(1.19524382e-8*1.0),
(0.575176775*1.0),-(1.28741648e-8+0x1-0x1),(0x27c-0x27b),(2.47053866e-9*1.0),-(0.575176775*1.0),-(5.38394795e-9+0x0),
-(0.818029106+0x0)));
elseif _G.SelectNPC==((Le[7]("eWbAbbDXeW",(0xdd),6)))then
TweenPlayer(CFrame.new(-(1994.51038+0x1-0x1),(125.519142*1.0),-(72.2622986*1.0),-(0.16715166+0x0),-(6.55417338e-8+0x0),
-(0.985931218+0x1-0x1),-(7.13315558e-8+0x0),(0x137-0x136),-(5.43836585e-8*1.0),(0.985931218*1.0),(6.12376851e-8+0x1-0x1),
-(0.16715166*1.0)));
elseif _G.SelectNPC==((Le[7]("GbcYcAcq",(0x29),6)) .. (Le[7]("zbtfXcXt",(0x29),6)) .. (Le[7]("GzceXWXX",(0x29),6)) .. (Le[7]("cDcsqWss",(0x29),6)) .. (Le[7]("XRXb",(0x29),6)))then
TweenPlayer(CFrame.new(-(1436.19727+0x1-0x1),(61.8777695+0x0),(4.75247526*1.0),-(0.557794094+0x1-0x1),(2.74216543e-8*1.0),
(0.829979479*1.0),(5.83273234e-8+0x0),(0x11-0x10),(6.16037932e-9*1.0),-(0.829979479*1.0),(5.18467118e-8*1.0),
-(0.557794094*1.0)));
elseif _G.SelectNPC==((Le[7]("RbbcbVbq",(0xd5),4)) .. (Le[7]("WRRDbGbX",(0xd5),4)) .. (Le[7]("bqAYbqfD",(0xd5),4)) .. (Le[7]("RebRDcbf",(0xd5),4)) .. (Le[7]("bVAf",(0xd5),4)))then
TweenPlayer(CFrame.new(-(923.255066*1.0),(7.67800522+0x0),(1608.61011+0x0),(0x154-0x153),(0x1fa-0x1fa),((0+0x18)-0x18),(0x175-0x175),(0x20-0x1f),((0+0xb5)-0xb5),(0x3c-0x3c),(0xa0-0xa0),(0x22c-0x22b)));
elseif _G.SelectNPC==((Le[7]("AfeseWesef",(0xba),4)) .. (Le[7]("eRYXDVADef",(0xba),4)) .. (Le[7]("eeebYDDbAq",(0xba),4)) .. (Le[7]("VReYeV",(0xba),4)))then
TweenPlayer(CFrame.new((5664.80469+0x1-0x1),(64.677681+0x1-0x1),(867.85907+0x1-0x1),(0x23-0x22),(0x279-0x279),((0+0x35c)-0x35c),(0x1e4-0x1e4),(0x290-0x28f),(0x3e-0x3e),(0x0-0x0),((0+0x197)-0x197),(0x1ed-0x1ec)));
elseif _G.SelectNPC==((Le[7]("cGGtcRctXVVGXRqsbqbVbcbsDVDAAs",(0xca),6)))then
TweenPlayer(CFrame.new(-(1057.67822+0x0),(9.65220833+0x1-0x1),(1799.49146*1.0),-(0.865874112+0x1-0x1),-(9.26330159e-8+0x1-0x1),
(0.500262439+0x0),-(7.33759435e-8+0x1-0x1),(0x4-0x3),(5.816689e-8*1.0),-(0.500262439+0x1-0x1),(1.36579752e-8*1.0),
-(0.865874112+0x1-0x1)));
elseif _G.SelectNPC==((Le[7]("VccYGscYbYVfXqVVXs",(0x82),4)))then
TweenPlayer(CFrame.new(-(987.873047+0x0),(13.7778397+0x1-0x1),(3989.4978+0x0),(0x2a8-0x2a7),(0x1c8-0x1c8),(0x146-0x146),(0x0-0x0),(0x5-0x4),(0x258-0x258),((0+0x362)-0x362),(0x0-0x0),(0x1a-0x19)));
elseif _G.SelectNPC==((Le[7]("sWszzVqfGGGGXz",(0x74),2)))then
TweenPlayer(CFrame.new(-(5389.49561*1.0),(13.283+0x0),-(2149.80151*1.0),(0x1b5-0x1b4),(0x7a-0x7a),(0xfc-0xfc),(0x0-0x0),((1+0xd0)-0xd0),(0x6f-0x6f),((0+0xfd)-0xfd),(0x284-0x284),(0x25-0x24)));
elseif _G.SelectNPC==((Le[7]("RYRcYfYcWYtbqRfctAtGtttRsYGV",(0x9e),2)))then
TweenPlayer(CFrame.new((61581.8047+0x1-0x1),(18.8965912+0x1-0x1),(987.832703+0x0),(0x104-0x103),(0x307-0x307),(0x18-0x18),(0x24f-0x24f),(0xf-0xe),(0x218-0x218),(0x0-0x0),(0xc1-0xc1),(0x6-0x5)));
elseif _G.SelectNPC==((Le[7]("XtGWeGRGftARfeqGcs",(0xf4),3)) .. (Le[7]("cffRqVAqezctseDGAf",(0xf4),3)))then
TweenPlayer(CFrame.new(-(0x72e*0x2+0x226f),(0x13bf-0x126e),-(0x1f3*0x2+0x1933)));
elseif _G.SelectNPC==((Le[7]("RbzDzDzstt",(0x5c),6)) .. (Le[7]("sWsRzsqVsG",(0x5c),6)) .. (Le[7]("tDseftWcqs",(0x5c),6)) .. (Le[7]("zWzbqb",(0x5c),6)))then
TweenPlayer(CFrame.new(-(0x3461-0x382),((337+0x245)-0x245),-(0x1f3f-0x227)));
elseif _G.SelectNPC==((Le[7]("DzqWfbAttAtGVWVeYf",(0x76),3)) .. (Le[7]("RstRRcGfteceeWDess",(0x76),3)))then
TweenPlayer(CFrame.new(-(0x18bc-0x2f9),((1089+0x80)-0x80),-((2661+0x4f)-0x4f)));
elseif _G.SelectNPC==((Le[7]("GAzVzAzzqtGXefXVceGt",(0x5a),4)))then
TweenPlayer(CFrame.new(-(0x306f-0x1fd),(0x163*0x2+0xdd),-(0x15630-0x133f8)));
elseif _G.SelectNPC==((Le[7]("zWDffXRADAtDbtAsecqA",(0x7d),3)))then
TweenPlayer(CFrame.new(-(0x2dd4-0x32d),(0x46b0-0x4440),-(0x28d6-0xba)));
elseif _G.SelectNPC==((Le[7]("VYVsAcDAWeARAsbWDDDcRYRVWt",(0xeb),2)))then
TweenPlayer(CFrame.new(-(0x10d8*0x2+0x6d0),((332+0x113)-0x113),-(0x25170-0x229e0)));
elseif _G.SelectNPC==((Le[7]("qVXAXVeGezVe",(0xdb),5)))then
TweenPlayer(CFrame.new(-((5125+0x22d)-0x22d),(0x2290-0x2154),-(0x1874-0xc3a)));
elseif _G.SelectNPC==((Le[7]("RVYqWfYqWYYfYD",(0x92),5)))then
TweenPlayer(CFrame.new(-(0x27fa0-0x26ba3),(0x9e0-0x8a4),-(0xb53b-0xa926)));
elseif _G.SelectNPC==((Le[7]("tesGsXzXsGYGXAqsGAqGGbGt",(0x36),5)))then
TweenPlayer(CFrame.new(-(0x2cfd8-0x2baac),(0x266-0x12c),-(0xb4d-0x41)));
elseif _G.SelectNPC==((Le[7]("GbGXcWcsXsGYzWeAecAzAqbVAG",(0xe6),6)))then
TweenPlayer(CFrame.new(-(0x145b9-0x13002),(0x1c36-0x1afc),-(0x3fa*0x2+0x324)));
elseif _G.SelectNPC==((Le[7]("GVVsVDAsAe",(0xb1),1)))then
TweenPlayer(CFrame.new(-(0x131c8-0x10b8f),((852+0x35f)-0x35f),(0x22*0xc4+0x3)));
end
until not _G.TeleportNPC;
end
StopTween(_G.TeleportNPC);
end
});
EspSection=orTAr.EspTab:Section({
Title=((Le[7]("VsWfWcesYVfY",(0x33),4))),
TextXAlignment=((Le[7]("sqfffqtb",(0xa8),5)))
});
EspPlayerToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("GzAReXcbAeXXVzGecbAVtYtG",(0xfc),1))),
Value=_G.Settings.Esp[((Le[7]("XqVVXbeAecbeYfDXDbRf",(0x17),2)))],
Callback=function(J9Q)
_G.Settings.Esp[((Le[7]("WRWetcfXtbfVRttAsctt",(0x5f),6)))]=J9Q;
end
});
EspChestToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("qDqseqqzcRARGXXtDbXbXGYX",(0x3d),6))),
Value=_G.Settings.Esp[((Le[7]("VtYqbcXbqYfRettqcA",(0x8d),3)))],
Callback=function(_kYm)
_G.Settings.Esp[((Le[7]("tRtftceecWXXcWXcVq",(0x56),1)))]=_kYm;
end
});
EspDevilFruitToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("WztDGDtDsXXVttqbeGqGzWAt",(0x73),6))),
Value=_G.Settings.Esp[((Le[7]("fqztGDGVbXXtVRYVzGfzAteAqcVz",(0xe4),3)))],
Callback=function(IWr)
_G.Settings.Esp[((Le[7]("WGYcWsfWYfDqRVWAWqRzYVYAWRWR",(0x84),5)))]=IWr;
end
});
EspRealFruitToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("fXYbYWfRWRRtzsDWDssYYcRb",(0xe9),5))),
Value=_G.Settings.Esp[((Le[7]("XcXGDscfeRYRWbDecqXeAfYsRR",(0x32),3)))],
Callback=function(_NAd4w)
_G.Settings.Esp[((Le[7]("cDXXqXAAAWVRbsbsVXDYRsWbYe",(0x85),1)))]=_NAd4w;
end
});
EspFlowerToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("DDAYtGbDYcsfRfRAqD",(0xd8),6))),
Value=_G.Settings.Esp[((Le[7]("GXqYGcVbcAqeqbqVGWGX",(0x54),4)))],
Callback=function(_toS7e)
_G.Settings.Esp[((Le[7]("zAsYtqAVWWqfeGXWGfVq",(0xeb),3)))]=_toS7e;
end
});
EspIslandToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("ReszstWtszWtfWRXDzscVWec",(0x76),1))),
Value=_G.Settings.Esp[((Le[7]("eDVXeXtAYqYzYXYXtWff",(0xd5),1)))],
Callback=function(_QR9Ys)
_G.Settings.Esp[((Le[7]("eXYqAGAsssRsXRARYDRY",(0x31),3)))]=_QR9Ys;
end
});
EspNpcToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("RYqDzsYYzqGAeXeAAD",(0x7f),4))),
Value=_G.Settings.Esp[((Le[7]("ebAteVczADbVAz",(0xcd),6)))],
Callback=function(RMelk)
_G.Settings.Esp[((Le[7]("cbGscAeWXcGecb",(0x68),4)))]=RMelk;
end
});
EspSeaBeastToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("tzGsfezYqXtRVqcAsfVfAcqq",(0xf),2))),
Value=_G.Settings.Esp[((Le[7]("YtYVYfsGWXYAYzzetDWYfXWAWY",(0xee),4)))],
Callback=function(iW5pw)
_G.Settings.Esp[((Le[7]("VeDVbcVXscbeXsDzWzXRsRYDGY",(0xb1),3)))]=iW5pw;
end
});
if(((3189*199+2)%25)>=0x19)then end
EspMonsterToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("GzDtDXczbeRWVqYWDAVsWGRA",(0x4),4))),
Value=_G.Settings.Esp[((Le[7]("zWsczVWbfbGcGsGqcccfVs",(0x34),1)))],
Callback=function(Aufdu)
_G.Settings.Esp[((Le[7]("sfsDqqqDqfGAzttRGcGsGR",(0x23),6)))]=Aufdu;
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x7769) end
EspMirageIslandToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("ccGcsAcGGfzWcfXeGqbAefccDcRDXA",(0xd9),2))),
Value=_G.Settings.Esp[((Le[7]("VeYsYYtbWRRDRfDYDzDq",(0xfe),5)))],
Callback=function(_Q2S)
_G.Settings.Esp[((Le[7]("cWXAXReXeXVqGfeeAGef",(0xe0),6)))]=_Q2S;
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xb018) end
EspKitsuneIslandToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("tezeXGqtsRVsqqqVARGGXWDeXeczYG",(0x3f),6))),
Value=_G.Settings.Esp[((Le[7]("ARAqADRtbbeseDesAGAtbW",(0xaa),4)))],
Callback=function(vNXh)
_G.Settings.Esp[((Le[7]("ccqRGtAqbDVzAtbzDYRfDq",(0x8b),1)))]=vNXh;
end
});
if Le[6](Le[10][4])~=1624958794 then error(0xfa9e) end
EspFrozenDimensionToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("VVcqGfAstssYWYtVzettRRDe",(0x45),1))),
Value=_G.Settings.Esp[((Le[7]("WfWftYtDsVfGYVttsRsV",(0x58),6)))],
Callback=function(qKGY)
_G.Settings.Esp[((Le[7]("beqbYDXWYfctqefqWAGe",(0xbe),3)))]=qKGY;
end
});
if(((836*1483+1)%61)==0xa)then end
EspPrehistoricIslandToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("GRDbbtcRAzReXRYVbzVYDXDD",(0xfe),4))),
Value=_G.Settings.Esp[((Le[7]("AGAcAqAYAfbVDeDtRbRGWYzGfDffsG",(0xd2),2)))],
Callback=function(Yh5)
_G.Settings.Esp[((Le[7]("VVDXRzYtWRRAtcAGtfqYtebGGXDfqD",(0xa3),3)))]=Yh5;
end
});
EspGearToggle=orTAr.EspTab:Toggle({
Title=((Le[7]("GcDqbAccADDsXqAGAVVqbqDV",(0xf7),4))),
Value=_G.Settings.Esp[((Le[7]("YqVqbXDqfGRbeVAV",(0xcf),3)))],
Callback=function(oVy9)
_G.Settings.Esp[((Le[7]("cDGWetbtqeqqXAee",(0xfe),3)))]=oVy9;
end
});
DragonDojoSection=orTAr.DragonDojoTab:Section({
Title=((Le[7]("GqXRDeXDczYqeRDbWW",(0x25),6))),
TextXAlignment=((Le[7]("YcWbWztz",(0xcd),2)))
});
AutoFarmBlazeEmberToggle=orTAr.DragonDojoTab:Toggle({
Title=((Le[7]("cGeVzDesAYqtVVbYcVADDtXRbWYeVW",(0xc5),2))),
Desc=((Le[7]("GcszYDqzsfetADzRfs",(0xbf),3)) .. (Le[7]("DqcsRDRzsfetbRXYqs",(0xbf),3)) .. (Le[7]("cXVsYDqzsfetADzRfs",(0xbf),3)) .. (Le[7]("VXVzWDqtbfbtYYXDts",(0xbf),3))),
Value=_G.Settings.DragonDojo[((Le[7]("bXeYWqWsWAYVDbtzstzbff",(0x6c),6)) .. (Le[7]("YfYDYsfcYXDbtezXsXzb",(0x6c),6)))],
Callback=function(Tvb2)
_G.Settings.DragonDojo[((Le[7]("eXeGWYqVWt",(0x56),3)) .. (Le[7]("eXbGtYVeft",(0x56),3)) .. (Le[7]("qbqqsWReDt",(0x56),3)) .. (Le[7]("qbDGcWqbYW",(0x56),3)) .. (Le[7]("Ds",(0x56),3)))]=Tvb2;
StopTween(_G.Settings.DragonDojo[((Le[7]("cXcqXfeVqsAb",(0x90),1)) .. (Le[7]("qXcbceGWAfVt",(0x90),1)) .. (Le[7]("qXczctGWAWVf",(0x90),1)) .. (Le[7]("qqXqXY",(0x90),1)))]);
(getgenv()).SaveSetting();
end
});
if(((3698*150+6)%17)>=0x11)then end
function getBlazeEmberQuest()
if Le[6](Le[10][1])~=1352694202 then error(0x11fc) end
local iNh=
((((game:GetService(((Le[7]("sVzXzzqfqYqq",(0x49),6)) .. (Le[7]("zettzbqGGRqz",(0x49),6)) .. (Le[7]("szzYztGbGt",(0x49),6))))):WaitForChild(((Le[7]("RzYqYDWfYYYAWX",(0x95),5))))):WaitForChild(((Le[7]("zfsYsq",(0x46),4))))):WaitForChild(
((Le[7]("RGDtYeYDWDRVfXftfstGsWfAWYtYsz",(0x5a),6))))):InvokeServer({
Context=((Le[7]("WfqtXYGWzY",(0x31),3)))
});
if(((3771*1049+1)%54)>=0x36)then end
if iNh then
for _DxQ,FYNJD in pairs(iNh)do
if _DxQ==((Le[7]("XbXXXGVD",(0x8f),1)))then
return FYNJD;
end
end
end
end
if Le[6](Le[10][2])~=2028994907 then error(0xd7dc) end
function getRequestQuest()
local hAf=((((game:GetService(((Le[7]("AccqDfzWRAzeAGfzsR",(0x33),3)) .. (Le[7]("XGsftWcbfecGYfDY",(0x33),3))))):WaitForChild(((Le[7]("beqWWsfVsDXzXq",(0x1b),3))))):WaitForChild(((Le[7]("GecWXe",(0x97),1))))):WaitForChild(
((Le[7]("qGztGeGDcDqVXXXtXsVGeWXAcYVYez",(0xea),6))))):InvokeServer({
Context=((Le[7]("DRYWWqfGfcsRzRtGqAqXcYXD",(0x17),1)))
});
return hAf;
end
function getIsOnQuest()
if Le[6](Le[10][3])~=3391097834 then error(0xa8cb) end
local _zYX=
((((game:GetService(((Le[7]("bXbGbbRADV",(0xd1),1)) .. (Le[7]("VcbebXRzDR",(0xd1),1)) .. (Le[7]("bcAqADDDDf",(0xd1),1)) .. (Le[7]("VAbG",(0xd1),1))))):WaitForChild(((Le[7]("DDAWbWAzbtDRDq",(0xd1),4))))):WaitForChild(((Le[7]("RRWzGq",(0xb),3))))):WaitForChild(
((Le[7]("qGGeqtGYGYVsczXeVVeGVbbfRDDDDX",(0x23),2))))):InvokeServer({
Context=((Le[7]("YeDWDeWsWG",(0xb),5)))
});
if Le[6](Le[10][4])~=1624958794 then error(0x9bb3) end
if _zYX then
for _ZHpt,PTa in pairs(_zYX)do
if _ZHpt==((Le[7]("WVWDYcYX",(0x8e),5)))then
if string.find(PTa,((Le[7]("VtAWAzRWDYWe",(0xd7),1)) .. (Le[7]("AsbtcGWeRVYR",(0xd7),1)) .. (Le[7]("bYAbAtReDRYs",(0xd7),1))))or string.find(PTa,((Le[7]("fcRAWqYbWtqXsXWzfffDfYtssGtR",(0x6),4))))or
string.find(PTa,((Le[7]("zYqcztse",(0x56),6)) .. (Le[7]("YAqDqbGX",(0x56),6)) .. (Le[7]("zYYzfDtc",(0x56),6)) .. (Le[7]("zRzVztGX",(0x56),6))))then
return((1<2));
end
end
end
end
return((not(0x0==0x0)));
end
if(((3114*849+3)%57)>=0x39)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.DragonDojo[((Le[7]("zGfcfDtccA",(0x2e),4)) .. (Le[7]("sftAfYtVcA",(0x2e),4)) .. (Le[7]("zqfWtWfbsG",(0x2e),4)) .. (Le[7]("GczcfztzsG",(0x2e),4)) .. (Le[7]("fq",(0x2e),4)))]then
pcall(function()
if not _G.OnBlzeQuest and(not getIsOnQuest())then
local mGl=CFrame.new((5864.86377*1.0),(1209.55066+0x1-0x1),(812.775024+0x1-0x1),(0.879059196+0x1-0x1),
(3.81980803e-9+0x1-0x1),(0.476712614+0x1-0x1),-(1.31110456e-8+0x0),(0x23-0x22),(1.61639893e-8+0x0),-(0.476712614*1.0),
-(2.04593036e-8+0x0),(0.879059196+0x1-0x1));
TweenPlayer(mGl);
((((game:GetService(((Le[7]("zDfctVftzbzDzRsGzb",(0x29),5)) .. (Le[7]("fszVtqfssfzYzzzq",(0x29),5))))):WaitForChild(((Le[7]("VeAWfsDVtDRzsq",(0xcb),3))))):WaitForChild(((Le[7]("RDWAYV",(0x13),5))))):WaitForChild(
((Le[7]("esWRttYGYYYYtRtsfYtzzzGXqVqAcV",(0xe6),1))))):InvokeServer({
Context=((Le[7]("fstAtGsYfzzWqXzsGbGfGRqz",(0x3a),6)))
});
end
SaveBlazeEmberQuest();
_G.OnBlzeQuest=(((0x1+0x0)==0x1));
end);
end
end
end);
function SaveBlazeEmberQuest()
if(((2150*3294+5)%48)==0x22)then end
if string.find(getBlazeEmberQuest(),((Le[7]("GscqcfeqeGeA",(0x5a),5)) .. (Le[7]("XtXAAcbsVzVY",(0x5a),5)) .. (Le[7]("cRcfcsesecVt",(0x5a),5))))then
_G.BlazeEmberQuest=((Le[7]("zsqeGqGDGDGc",(0x3b),6)) .. (Le[7]("qcqWscfYcAXG",(0x3b),6)) .. (Le[7]("qXqAqcGAGfGt",(0x3b),6)));
elseif string.find(getBlazeEmberQuest(),((Le[7]("YzYWWcfYtqtqsGfGYeszqRqVcczY",(0x45),6))))then
_G.BlazeEmberQuest=((Le[7]("GRXteXeDbfXqVARDDzWXWtYGtqtY",(0xa1),1)));
elseif string.find(getBlazeEmberQuest(),((Le[7]("DDAfAXAbAsbA",(0xc8),4)) .. (Le[7]("eXWGYeYWfqbG",(0xc8),4)) .. (Le[7]("eYAfbGAD",(0xc8),4))))then
_G.BlazeEmberQuest=((Le[7]("XfAWAWeY",(0xe1),3)) .. (Le[7]("bRfWfWXR",(0xe1),3)) .. (Le[7]("XfesXsqt",(0xe1),3)) .. (Le[7]("VfqYAWXR",(0xe1),3)));
end
end
_G.OnBlzeQuest=(((0x1-0x1)==0x2));
spawn(function()
while wait((0.2+0x1-0x1))do
if isQuestCompleated()then
_G.OnBlzeQuest=(((0x1-0x1)==0x2));
end
end
end);
if(((971*1569+1)%52)==0xc)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.DragonDojo[((Le[7]("YGfXzqYDYYWqsW",(0xcc),2)) .. (Le[7]("DDYDYVtezsWDWY",(0xcc),2)) .. (Le[7]("RqYVYsYYtRqefb",(0xcc),2)))]then
pcall(function()
if _G.BlazeEmberQuest==((Le[7]("VseAAAbf",(0x26),2)) .. (Le[7]("VYVzefAe",(0x26),2)) .. (Le[7]("VYeGDYWc",(0x26),2)) .. (Le[7]("efeDAcbG",(0x26),2)) .. (Le[7]("ebAV",(0x26),2)))and _G.OnBlzeQuest then
autoKillVenemousAssailant();
elseif _G.BlazeEmberQuest==((Le[7]("XcGVqVcGcbGRARbGbVAYDYDDWWYX",(0x78),1)))and _G.OnBlzeQuest then
autoKillHydraEnforcer();
elseif _G.BlazeEmberQuest==((Le[7]("WqVsYtXR",(0x82),3)) .. (Le[7]("zessqteY",(0x82),3)) .. (Le[7]("WqbWzDAs",(0x82),3)) .. (Le[7]("fqczYteY",(0x82),3)))and _G.OnBlzeQuest then
autoDestroyHydraTrees();
end
end);
end
end
end);
function isQuestCompleated()
for QXEhn,F66h in pairs((game:GetService(((Le[7]("RtDARADXRfRVRD",(0xe9),4))))).LocalPlayer.PlayerGui.Notifications:GetChildren())do
for c7Xs,kz5x in pairs(F66h:GetChildren())do
if string.find(kz5x.Text,((Le[7]("csqfGXXDAAeYVXbcAcARRtRzWWWese",(0x78),1))))or string.find(kz5x.Text,((Le[7]("YfWczWWsfDfWsz",(0xc1),2)) .. (Le[7]("RRzVYfYsqRfetV",(0xc1),2)) .. (Le[7]("RsYYYftsqRfWfz",(0xc1),2))))then
return(((2-1)==0x1));
end
end
end
return((2<1));
end
function CollectBlazeEmber()
InstantTp((((game:GetService(((Le[7]("RWYAWVYDWXfttWtVtG",(0x18),5))))):WaitForChild(((Le[7]("tWqqGbbtbczRWzsAbYVGzbetGG",(0xba),3))))):FindFirstChild(((Le[7]("YARcDcRR",(0x83),5))))).CFrame);
end
function autoKillVenemousAssailant()
if(((349*3087+1)%25)==0xa)then end
if not(game:GetService(((Le[7]("cXqDcDcAXXVXVbbYAR",(0x7e),1))))).Enemies:FindFirstChild(((Le[7]("zAzDzVzD",(0xae),5)) .. (Le[7]("ftzcszsV",(0xae),5)) .. (Le[7]("DqtfsRsV",(0xae),5)) .. (Le[7]("fGzVzAzA",(0xae),5)) .. (Le[7]("fssR",(0xae),5))))then
TweenPlayer(CFrame.new((4789.29639+0x1-0x1),(1078.59082+0x0),(962.764099+0x1-0x1),-(0.381989956+0x0),(1.98627319e-8+0x0),(0.924166501+0x0),
(1.26859874e-8+0x1-0x1),(0x23-0x22),-(1.62490341e-8+0x1-0x1),-(0.924166501*1.0),(5.51699708e-9+0x1-0x1),-(0.381989956+0x0)));
else
for _LHy,VgA in pairs((game:GetService(((Le[7]("DfRXRYWcWsWzfztefA",(0x88),6))))).Enemies:GetChildren())do
if VgA.Name==((Le[7]("GsesVqVsbR",(0xaa),1)) .. (Le[7]("cbVsetqGee",(0xaa),1)) .. (Le[7]("XWVDVzVDbD",(0xaa),1)) .. (Le[7]("cReeeY",(0xaa),1)))then
if VgA:FindFirstChild(((Le[7]("cYcYXGXDXDXfXRcR",(0x4d),5))))and VgA:FindFirstChild(((Le[7]("bWeXAqbGARAt",(0xbf),4)) .. (Le[7]("eYAVbWAXADAD",(0xbf),4)) .. (Le[7]("bXAbeWes",(0xbf),4))))and VgA.Humanoid.Health>(0x47-0x47)then
repeat
(game:GetService(((Le[7]("XXXfXtXbVceAAzeWeWDe",(0x21),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("qVqYGqcAcRXsbfXzVeXteeeYeYADDG",(0x24),2)))]);
VgA.Humanoid.WalkSpeed=((0+0x236)-0x236);
if(((1495*3022+1)%94)==0x36)then end
VgA.HumanoidRootPart.Size=Vector3.new(((1+0x269)-0x269),(0x301-0x300),(0xad-0xac));
PosMon=VgA.HumanoidRootPart.CFrame;
MonFarm=VgA.Name;
TweenPlayer(VgA.HumanoidRootPart.CFrame*Pos);
Attack();
until not VgA.Parent or VgA.Humanoid.Health<=(0x30-0x30)or
(not _G.Settings.DragonDojo[((Le[7]("YcfzDbDRDzfY",(0xed),2)) .. (Le[7]("bfYttARqRcYY",(0xed),2)) .. (Le[7]("bWYYtARDDYYY",(0xed),2)) .. (Le[7]("DWRzYR",(0xed),2)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
function autoKillHydraEnforcer()
if not(game:GetService(((Le[7]("bRDcDWDXDbRARAYqWz",(0xe2),2))))).Enemies:FindFirstChild(((Le[7]("AYAfAfDRDzfGRGYRtffctczqsXqW",(0xd0),1))))then
TweenPlayer(CFrame.new((4789.29639+0x1-0x1),(1078.59082+0x0),(962.764099+0x0),-(0.381989956+0x0),(1.98627319e-8+0x0),(0.924166501+0x0),
(1.26859874e-8*1.0),(0x7-0x6),-(1.62490341e-8+0x0),-(0.924166501+0x0),(5.51699708e-9+0x0),-(0.381989956+0x0)));
else
for _A8aGo,_sRK0d in pairs((game:GetService(((Le[7]("qecqXsccXeXXcGesez",(0x55),5))))).Enemies:GetChildren())do
if _sRK0d.Name==((Le[7]("XVXqXbVzeeeeAAVAcYbVDsDRYbbz",(0xc0),6)))then
if _sRK0d:FindFirstChild(((Le[7]("zDtAzWsDGcqqqWXG",(0x42),1))))and _sRK0d:FindFirstChild(((Le[7]("sAtsfefVffzqzezt",(0xa7),5)) .. (Le[7]("zffVfbtGzczsssst",(0xa7),5))))and _sRK0d.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("GDXccYGceWVRVsefeGVY",(0xd9),5))))).Heartbeat:wait();
if Le[6](Le[10][1])~=1352694202 then error(0x8faa) end
AutoHaki();
if(((1362*2233+1)%37)>=0x25)then end
EquipWeapon(_G.Settings.Main[((Le[7]("tRGDGfqAXeXteRVWqcVcAtRYRsDsWY",(0x68),1)))]);
if Le[6](Le[10][2])~=2028994907 then error(0x70e5) end
_sRK0d.Humanoid.WalkSpeed=(0x1e6-0x1e6);
if(((2642*1349+4)%72)>=0x48)then end
_sRK0d.HumanoidRootPart.Size=Vector3.new(((1+0x22f)-0x22f),(0x36f-0x36e),(0xd5-0xd4));
PosMon=_sRK0d.HumanoidRootPart.CFrame;
MonFarm=_sRK0d.Name;
TweenPlayer(_sRK0d.HumanoidRootPart.CFrame*Pos);
Attack();
until not _sRK0d.Parent or _sRK0d.Humanoid.Health<=(0x0-0x0)or
(not _G.Settings.DragonDojo[((Le[7]("scWXWRfXGbzA",(0x1f),4)) .. (Le[7]("fcWAfqGczetq",(0x1f),4)) .. (Le[7]("fcYsfDGczcfz",(0x1f),4)) .. (Le[7]("fGfXWW",(0x1f),4)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((3957*3632+6)%26)==0xe)then end
function autoDestroyHydraTrees()
local _TOFBI=CFrame.new((5260.28223+0x1-0x1),(1004.24329+0x0),(347.062622*1.0),(0.923247099+0x1-0x1),-(3.70291953e-9+0x0),(0.384206682+0x1-0x1),
-(6.71108058e-10+0x0),(0x183-0x182),(1.12505019e-8*1.0),-(0.384206682*1.0),-(1.06448379e-8+0x1-0x1),(0.923247099+0x0));
if(((821*1671+4)%28)==0x18)then end
local _Pfn=CFrame.new((5237.94775*1.0),(1004.24329*1.0),(429.596344+0x0),(0.371416599+0x1-0x1),(2.07420636e-9+0x0),(0.92846632+0x1-0x1),
(4.76562345e-9+0x0),(0x2-0x1),-(4.14041734e-9+0x0),-(0.92846632+0x1-0x1),(5.96254068e-9+0x1-0x1),(0.371416599+0x1-0x1));
local B8N=CFrame.new((5320.87793+0x1-0x1),(1004.24329+0x1-0x1),(439.152954+0x0),(0.136340275*1.0),-(9.95428806e-8+0x0),-(0.990662038*1.0),
(6.10136723e-8+0x1-0x1),(0x4b-0x4a),-(9.20841288e-8*1.0),(0.990662038+0x0),-(4.78891593e-8*1.0),(0.136340275*1.0));
local _Eoglc=CFrame.new((5346.70752+0x1-0x1),(1004.24329*1.0),(359.389008+0x1-0x1),(0.296962529+0x1-0x1),(6.42768185e-8*1.0),-(0.954889119+0x0),
-(7.37323518e-8+0x1-0x1),(0x1ed-0x1ec),(4.43832349e-8+0x1-0x1),(0.954889119+0x1-0x1),(5.72260639e-8+0x1-0x1),(0.296962529+0x1-0x1));
if Le[6](Le[10][3])~=3391097834 then error(0xd992) end
local qXi7V=(game:GetService(((Le[7]("GWeceqetbcbDDs",(0xa7),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame;
if(qXi7V.Position-_TOFBI.Position).Magnitude<=(0x2b5-0x2b2)then
useAllSkill();
else
TweenPlayer(_TOFBI);
end
if(((3327*3197+4)%74)>=0x4a)then end
if(qXi7V.Position-_Pfn.Position).Magnitude<=(0x69-0x66)then
useAllSkill();
else
TweenPlayer(_Pfn);
end
if Le[6](Le[10][4])~=1624958794 then error(0x29ca) end
if(qXi7V.Position-B8N.Position).Magnitude<=(0x42-0x3f)then
useAllSkill();
else
if(((50*763+5)%29)>=0x1d)then end
TweenPlayer(B8N);
end
if(qXi7V.Position-_Eoglc.Position).Magnitude<=(0x3f-0x3c)then
useAllSkill();
else
if(((1287*1562+5)%77)==0x1d)then end
TweenPlayer(_Eoglc);
end
end
if(((2927*2002+5)%75)>=0x4b)then end
DoneSkillGun=((0x0==0x1));
DoneSkillSword=((0x0==0x1));
if(((266*894+2)%97)==0x59)then end
DoneSkillFruit=((0x0==0x1));
DoneSkillMelee=(((1+1)==0x1));
function useAllSkill()
if Le[6](Le[10][1])~=1352694202 then error(0xe874) end
if DoneSkillFruit==((2<1))then
for _aBWN,_AwXBb in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _AwXBb:IsA(((Le[7]("GscDcWct",(0xd9),5))))then
if _AwXBb.ToolTip==((Le[7]("fqtcfttbqYXbsAzAqqXG",(0x85),2)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_AwXBb);
end
end
end
(game:service(((Le[7]("AfesVAVeeWVYVV",(0x61),5)) .. (Le[7]("bXeRVVVVeYAAVR",(0x61),5)) .. (Le[7]("eVeAeXeVef",(0x61),5))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("Yc",(0x2),5))),(((1+1)==0x1)),game);
wait((0x0-0x0));
(game:service(((Le[7]("esAfbqDWDRRDRY",(0x7a),5)) .. (Le[7]("VGAWbcDYDDWVRb",(0x7a),5)) .. (Le[7]("AAAVAeRYDs",(0x7a),5))))):SendKeyEvent(((0x0==0x1)),((Le[7]("ss",(0x44),4))),((0x0==0x1)),game);
(game:service(((Le[7]("DsRARzYzfR",(0xd9),2)) .. (Le[7]("RXRffDYfWs",(0xd9),2)) .. (Le[7]("ReYRfVYVYY",(0xd9),2)) .. (Le[7]("RDYfWGWs",(0xd9),2))))):SendKeyEvent(((not(0x1==0x0))),((Le[7]("XY",(0x40),3))),(((1+1)==0x1)),game);
wait((0x0-0x0));
(game:service(((Le[7]("YVYttRWtfzfcfYtXsXzt",(0xa5),2)) .. (Le[7]("YRWtfcfzfRttzDtDts",(0xa5),2))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("Vs",(0xf3),5))),((2<1)),game);
(game:service(((Le[7]("tYfffDfWfz",(0x2c),4)) .. (Le[7]("fzfRzGtGtV",(0x2c),4)) .. (Le[7]("WWfGsttstA",(0x2c),4)) .. (Le[7]("fzfsteft",(0x2c),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("fV",(0x3),4))),((not(0x0==0x0))),game);
if Le[6](Le[10][2])~=2028994907 then error(0xc8bd) end
wait((0x2ce-0x2ce));
(game:service(((Le[7]("DDzfbGRA",(0xc),3)) .. (Le[7]("eWGtzGYV",(0xc),3)) .. (Le[7]("DDDfsqGe",(0xc),3)) .. (Le[7]("tRXtzGcb",(0xc),3)) .. (Le[7]("zfWGDe",(0xc),3))))):SendKeyEvent(((2<1)),((Le[7]("be",(0xe3),5))),((2<1)),game);
(game:service(((Le[7]("eftWebbVVGqzYR",(0x33),3)) .. (Le[7]("DfGRVbAVAGbzeD",(0x33),3)) .. (Le[7]("cbAeGqDzcY",(0x33),3))))):SendKeyEvent(((1<2)),((Le[7]("Rf",(0xee),4))),(((1+1)==0x1)),game);
if Le[6](Le[10][3])~=3391097834 then error(0xd2c6) end
wait((0x192-0x192));
(game:service(((Le[7]("XVDbGWbWztVsqqecXeWV",(0x2e),3)) .. (Le[7]("VAtRfWztzzeGYGsVDA",(0x2e),3))))):SendKeyEvent(((2<1)),((Le[7]("Dq",(0x22),2))),((0x0==0x1)),game);
(game:service(((Le[7]("cAczeWXzeGVVVfeeAebz",(0x23),2)) .. (Le[7]("cWXzVVeGVWezbYeYAq",(0x23),2))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("ff",(0xe),4))),((2<1)),game);
if(((3884*4005+4)%31)>=0x1f)then end
wait((0x20d-0x20d));
(game:service(((Le[7]("WfYDtVAGRs",(0x4),3)) .. (Le[7]("sfqRAbXGst",(0x4),3)) .. (Le[7]("qtzRcbWqYf",(0x4),3)) .. (Le[7]("fDYeDGst",(0x4),3))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("cX",(0x1a),6))),((0x0==0x1)),game);
DoneSkillFruit=((0x0==0x0));
end
if(((3497*1099+6)%35)==0x1e)then end
if DoneSkillMelee==((2<1))then
for _YJ5,YKs4 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if YKs4:IsA(((Le[7]("efRVDGDt",(0xea),1))))then
if YKs4.ToolTip==((Le[7]("RWYVWVWAYb",(0x9d),6)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(YKs4);
end
end
end
(game:service(((Le[7]("AVVAeseteXVcVf",(0xe5),5)) .. (Le[7]("bWVGefefecAsVG",(0xe5),5)) .. (Le[7]("efVsVWVfeV",(0xe5),5))))):SendKeyEvent(((1<2)),((Le[7]("XA",(0x8c),4))),(((0x1-0x1)==0x2)),game);
if Le[6](Le[10][4])~=1624958794 then error(0x77ca) end
wait((0x344-0x344));
(game:service(((Le[7]("eDeAbXbWDcDcbD",(0xd5),6)) .. (Le[7]("VtVcbcbfDqDbAW",(0xd5),6)) .. (Le[7]("bqAfbbbYRq",(0xd5),6))))):SendKeyEvent(((2<1)),((Le[7]("XW",(0x63),2))),(((0x1-0x1)==0x2)),game);
(game:service(((Le[7]("VceDYXbAXzzeefWXRWsX",(0x79),3)) .. (Le[7]("RRAGfAXzVVqtVqVYtG",(0x79),3))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("zs",(0x52),4))),(((1+1)==0x1)),game);
wait((0x371-0x371));
(game:service(((Le[7]("AqAbAbet",(0xf0),6)) .. (Le[7]("XeAGezbf",(0xf0),6)) .. (Le[7]("AqAYAsbe",(0xf0),6)) .. (Le[7]("VtAXezeV",(0xf0),6)) .. (Le[7]("AbAXAs",(0xf0),6))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("cR",(0x26),6))),((0x0==0x1)),game);
(game:service(((Le[7]("zbsRsesDsfqezzcbqbqY",(0x49),4)) .. (Le[7]("tDtsqYzWzXqeqVqWqX",(0x49),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("tA",(0x1d),3))),(((1+1)==0x1)),game);
if(((3464*249+2)%21)>=0x15)then end
wait((0x319-0x319));
(game:service(((Le[7]("VsbfAqbWbRADAYVYAsDt",(0x72),5)) .. (Le[7]("AtAGezAsAcADAGAAbc",(0x72),5))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("RX",(0xd2),4))),((not(0x0==0x0))),game);
(game:service(((Le[7]("cActGGXtXWeDAqAbAbet",(0xf0),6)) .. (Le[7]("XGctXDXWeGVtVcbcbf",(0xf0),6))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("bb",(0xed),3))),(((1+1)==0x1)),game);
wait(((0+0x1ea)-0x1ea));
(game:service(((Le[7]("YfRsDADeRW",(0x1),5)) .. (Le[7]("RWRWWtRzRs",(0x1),5)) .. (Le[7]("DzDXWRRqDq",(0x1),5)) .. (Le[7]("RWRqRGDX",(0x1),5))))):SendKeyEvent((((0x1-0x1)==0x2)),((Le[7]("bY",(0xe8),5))),((0x0==0x1)),game);
if(((968*3861+6)%87)>=0x57)then end
DoneSkillMelee=((not(0x1==0x0)));
end
if DoneSkillSword==(((0x1-0x1)==0x2))then
for guX,O8rFi in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if O8rFi:IsA(((Le[7]("WfYAYWWX",(0xc),4))))then
if O8rFi.ToolTip==((Le[7]("sssbzGzqGW",(0x8a),2)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(O8rFi);
end
end
end
(game:service(((Le[7]("ttfzfWfstcsWse",(0x2f),4)) .. (Le[7]("sYfYftfttXzzzq",(0x2f),4)) .. (Le[7]("fetbtAttte",(0x2f),4))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("VW",(0x53),2))),((0x0==0x1)),game);
if Le[6](Le[10][1])~=1352694202 then error(0xb254) end
wait((0x0-0x0));
(game:service(((Le[7]("bGDXbAbsDbRbWG",(0xf1),2)) .. (Le[7]("bfRbbbbtDRRcWs",(0xf1),2)) .. (Le[7]("bRDtRcRzRR",(0xf1),2))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("be",(0x29),2))),(((1+1)==0x1)),game);
(game:service(((Le[7]("eVeWeWeG",(0xfc),6)) .. (Le[7]("cReeeXbq",(0xfc),6)) .. (Le[7]("eVesAcAR",(0xfc),6)) .. (Le[7]("VGebeXVD",(0xfc),6)) .. (Le[7]("eWebAc",(0xfc),6))))):SendKeyEvent(((0x0==0x0)),((Le[7]("sA",(0x1f),5))),((2<1)),game);
if(((3478*3766+1)%79)==0x45)then end
wait((0x301-0x301));
(game:service(((Le[7]("tbtzsDzDGc",(0x90),2)) .. (Le[7]("tfseGGzeqb",(0x90),2)) .. (Le[7]("tszcqtstzX",(0x90),2)) .. (Le[7]("sGzezYqb",(0x90),2))))):SendKeyEvent(((2<1)),((Le[7]("WD",(0xe),5))),(((1+1)==0x1)),game);
DoneSkillSword=((1<2));
end
if DoneSkillGun==(((1+1)==0x1))then
for dhm5m,_h8Vr9 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _h8Vr9:IsA(((Le[7]("fYzssWGW",(0x54),1))))then
if _h8Vr9.ToolTip==((Le[7]("YWRfDD",(0x88),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_h8Vr9);
end
end
end
(game:service(((Le[7]("RYRDWeWtfVfVWY",(0x93),6)) .. (Le[7]("DzDVWVWsfcfRYt",(0x93),6)) .. (Le[7]("WcYsWRWftc",(0x93),6))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("Xf",(0x15),6))),(((1+1)==0x1)),game);
if(((2283*1110+4)%14)==0xb)then end
wait((0.1*1.0));
(game:service(((Le[7]("YfebAXGz",(0x85),3)) .. (Le[7]("bzWAsXct",(0x85),3)) .. (Le[7]("YfcbzcRf",(0x85),3)) .. (Le[7]("ztRAsXYs",(0x85),3)) .. (Le[7]("ebYXqf",(0x85),3))))):SendKeyEvent(((2<1)),((Le[7]("VV",(0xd4),1))),((0x0==0x1)),game);
(game:service(((Le[7]("setbtXtAtYzXst",(0x37),4)) .. (Le[7]("zctctetetWqbzD",(0x37),4)) .. (Le[7]("fttztssett",(0x37),4))))):SendKeyEvent(((1<2)),((Le[7]("Ys",(0x2),4))),((not(0x0==0x0))),game);
wait((0.1+0x0));
(game:service(((Le[7]("fcfWtWze",(0xad),2)) .. (Le[7]("sttGsXtA",(0xad),2)) .. (Le[7]("fcfDtVtt",(0xad),2)) .. (Le[7]("tefzsXzs",(0xad),2)) .. (Le[7]("fWtzsV",(0xad),2))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("ts",(0xa4),3))),((not(0x0==0x0))),game);
DoneSkillGun=((not(0x1==0x0)));
end
if(((1058*265+5)%93)==0x2f)then end
DoneSkillGun=(((1+1)==0x1));
DoneSkillSword=((0x0==0x1));
if Le[6](Le[10][2])~=2028994907 then error(0x7e39) end
DoneSkillFruit=((0x0==0x1));
if(((1315*828+4)%59)==0x15)then end
DoneSkillMelee=((2<1));
end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.DragonDojo[((Le[7]("qGVDVseDGVbb",(0xde),5)) .. (Le[7]("cGVzebGbbAet",(0xde),5)) .. (Le[7]("cGVbezGbbGef",(0xde),5)) .. (Le[7]("cceDVD",(0xde),5)))]then
pcall(function()
if((game:GetService(((Le[7]("AfbXbYRcRsRzYzWeYA",(0xa8),6))))):WaitForChild(((Le[7]("VeRqRDRcDAYeDWDARDDRDXYWWR",(0x7e),5))))):FindFirstChild(((Le[7]("DWRVYffV",(0xe4),2))))then
CollectBlazeEmber();
end
end);
end
end
end);
CraftVolcanicMagnetButton=orTAr.DragonDojoTab:Button({
Title=((Le[7]("qcRzcDsfczDtzRsRAs",(0xcf),3)) .. (Le[7]("YqWsfDXtfsWtDRbYAs",(0xcf),3))),
Callback=function()
(((game:GetService(((Le[7]("fRfYfstGsXzt",(0xa9),2)) .. (Le[7]("WDsqtAtftVss",(0xa9),2)) .. (Le[7]("fstXsqtAsq",(0xa9),2))))):WaitForChild(((Le[7]("XXceccceceXRXq",(0x81),4))))):WaitForChild(((Le[7]("AAeADADzRYbb",(0xc3),6))))):InvokeServer(
((Le[7]("VsVzAbVebRbVbDRcAf",(0xce),6))),((Le[7]("RsbVDYDYDG",(0xdd),4))),((Le[7]("ezRbDfAeYYWGqfDGzAszYVAtfceWXX",(0xa9),3))));
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xa07f) end
local TSe=orTAr.SeaEventTab:Section({
Title=((Le[7]("sVzDWRGXzVetAzzqAGRDffce",(0xb4),3))),
TextXAlignment=((Le[7]("bzAWAzAA",(0xc7),4)))
});
local _bnnl={((Le[7]("ReWYYtWWYcYYYGtX",(0x15),5))),((Le[7]("WDRcReDcRYfWYqRqDfYWWRYW",(0x81),5))),((Le[7]("stqbqbzb",(0x50),6)) .. (Le[7]("zstfqXGW",(0x50),6)) .. (Le[7]("fszRqfqD",(0x50),6)) .. (Le[7]("stzfqbGR",(0x50),6)) .. (Le[7]("qXqW",(0x50),6))),((Le[7]("zAsbtWsRsRzb",(0x3f),4)) .. (Le[7]("zftAsfsVzXGY",(0x3f),4)) .. (Le[7]("tGtzsAzGzXzb",(0x3f),4))),((Le[7]("RDYqYAWefqtcYWtbszsezzzzsz",(0x58),6))),
((Le[7]("AbVAeAVDbqbseYAbbWADAtAtAX",(0x69),5))),((Le[7]("sVtDtffYtffqzGzXzXzAsA",(0x24),5))),((Le[7]("zRsYtssfsfzYGGztzzqVqD",(0x42),4)))};
if Le[6](Le[10][4])~=1624958794 then error(0x6f83) end
local rDJ2={((Le[7]("Xe",(0xf3),6))),((Le[7]("es",(0xcb),6))),((Le[7]("Yb",(0x6b),3))),((Le[7]("GA",(0x6d),5))),((Le[7]("zD",(0x25),1))),((Le[7]("zV",(0x26),4))),((Le[7]("eVAAWzbzbztb",(0x6),6)))};
if(((2072*1395+6)%13)==0xa)then end
ChooseBoatDropdown=orTAr.SeaEventTab:Dropdown({
Title=((Le[7]("eWfRfeAtftWVbYtzWXDfsbtG",(0x40),4))),
Values=_bnnl,
Value=_G.Settings.SeaEvent[((Le[7]("zbstqVsqfbGVGsXAcsXRVRVWVc",(0x8),6)))],
Callback=function(RJ3)
_G.Settings.SeaEvent[((Le[7]("GYGqcbqXsYXbVGeReGefAfAsAe",(0xe5),6)))]=RJ3;
(getgenv()).SaveSetting();
end
});
if(((735*3129+1)%29)==0x3)then end
ChooseZoneDropdown=orTAr.SeaEventTab:Dropdown({
Title=((Le[7]("eWAVWXDsRefzRWDAsYRARAqD",(0xd8),6))),
Values=rDJ2,
Value=_G.Settings.SeaEvent[((Le[7]("XseqeYVsGtAYbVDfDVDzRzYGRD",(0xb2),6)))],
Callback=function(zgBkz)
_G.Settings.SeaEvent[((Le[7]("ctGsGVGqGGGWqRqtVAXRqzXXXz",(0x3f),5)))]=zgBkz;
(getgenv()).SaveSetting();
end
});
BoatTweenSpeedSlider=orTAr.SeaEventTab:Slider({
Title=((Le[7]("WzseDXWYzcRR",(0x77),2))),
Step=(0xb6-0xb5),
Value={
Min=(0x176-0x175),
Max=(0x3*0x74+0x2),
Default=_G.Settings.SeaEvent[((Le[7]("WGXtsDGcXVfqfzWD",(0x63),3)) .. (Le[7]("YGGfzWGbVAtVtzfY",(0x63),3)))]
},
Callback=function(IuE)
_G.Settings.SeaEvent[((Le[7]("GYXYXXXW",(0x52),5)) .. (Le[7]("bDqGcecY",(0x52),5)) .. (Le[7]("XtXWbcGf",(0x52),5)) .. (Le[7]("cDXqXbcW",(0x52),5)))]=IuE;
end
});
if(((445*839+2)%25)==0xf)then end
AutoSailBoatToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("teYtGAstsRXcGqqVVt",(0x93),6))),
Desc=((Le[7]("eeRYffRDDXsbWeRWqe",(0xda),6)) .. (Le[7]("etRVftYAWcsbfVRfqe",(0xda),6)) .. (Le[7]("DzRDfWbfDssDWDReqV",(0xda),6))),
Value=_G.Settings.SeaEvent[((Le[7]("sqfbzqsqezXqqYXRXz",(0x3f),1)))],
Callback=function(uq1)
_G.Settings.SeaEvent[((Le[7]("qVcWeVefqXeVAARtRW",(0x9b),1)))]=uq1;
StopTween(_G.Settings.SeaEvent[((Le[7]("RcXRbzfbXzeGAbetRq",(0x5a),3)))]);
(getgenv()).SaveSetting();
if not _G.Settings.SeaEvent[((Le[7]("eWeGADVVcWDqDADbDc",(0xc8),6)))]then
_G.SeaSkill=((not(0x0==0x0)));
Skillaimbot=((0x0==0x1));
end
end
});
local _OwgU6;
if(((2658*303+4)%60)>=0x3c)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaEvent[((Le[7]("beDRVtYceGtRWtbqWeRRttXGDA",(0x4c),3)))]==((Le[7]("qX",(0xe5),5)))then
_OwgU6=CFrame.new(-(21998.375*1.0),(30.0006084+0x1-0x1),-(682.309143*1.0),(0.120013528+0x0),(0.00690158736*1.0),
(0.99274826+0x1-0x1),-(0.0574118942*1.0),(0.998350561+0x1-0x1),-(2.36509201e-10*1.0),-(0.991110802+0x0),-(0.0569955558+0x1-0x1),
(0.120211802+0x0));
elseif _G.Settings.SeaEvent[((Le[7]("YGDYDqDfDeRbDeWRzYDtWWWzYW",(0x5),5)))]==((Le[7]("RD",(0x2e),2)))then
_OwgU6=CFrame.new(-(26779.5215+0x1-0x1),(30.0005474*1.0),-(822.858032*1.0),(0.307457417+0x1-0x1),(0.019647358+0x1-0x1),
(0.951358974+0x0),-(0.0637726262+0x1-0x1),(0.997964442+0x0),-(4.15334017e-10+0x1-0x1),-(0.949422479+0x1-0x1),-(0.0606706589+0x1-0x1),
(0.308084518+0x1-0x1));
elseif _G.Settings.SeaEvent[((Le[7]("WzWYWsYqtWtzzWzeYVctqeXXXe",(0x6),1)))]==((Le[7]("cA",(0xdd),1)))then
_OwgU6=CFrame.new(-(31171.957+0x0),(30.0001011+0x0),-(2256.93774+0x1-0x1),(0.37637493*1.0),(0.0150483791+0x1-0x1),
(0.926345229+0x1-0x1),-(0.0399504974+0x0),(0.999201655+0x1-0x1),(2.70896673e-11*1.0),-(0.925605655*1.0),-(0.0370079502*1.0),
(0.376675636+0x1-0x1));
elseif _G.Settings.SeaEvent[((Le[7]("WzWcWqWffXWbfWtGGYsetetWsR",(0xe),4)))]==((Le[7]("sY",(0x1a),4)))then
_OwgU6=CFrame.new(-(34054.6875+0x1-0x1),(30.2187767*1.0),-(2560.12012+0x1-0x1),(0.0935864747+0x0),-(0.00122954219+0x0),
(0.995610416+0x0),(0.0624034069*1.0),(0.998040259+0x1-0x1),-(0.00463332096*1.0),-(0.993653536+0x0),(0.062563099+0x1-0x1),(0.0934797972+0x0));
elseif _G.Settings.SeaEvent[((Le[7]("XbqVXcXsXWcGXbcWAfGXcRctce",(0x4c),5)))]==((Le[7]("bz",(0xd9),5)))then
_OwgU6=CFrame.new(-(38887.5547+0x1-0x1),(30.0004578*1.0),-(2162.99023*1.0),-(0.188895494*1.0),-(0.00704088295*1.0),
(0.981971979*1.0),-(0.0372481011+0x1-0x1),(0.999306023+0x0),-(1.39882339e-9+0x1-0x1),-(0.981290519*1.0),-(0.0365765914+0x1-0x1),
-(0.189026669*1.0));
elseif _G.Settings.SeaEvent[((Le[7]("cscfXcVsDzeceDeqADAtAtbWRV",(0x11),2)))]==((Le[7]("qY",(0xe0),5)))then
_OwgU6=CFrame.new(-(44541.7617+0x0),(30.0003204+0x1-0x1),-(1244.8584+0x1-0x1),-(0.0844199061+0x1-0x1),-(0.00553312758*1.0),
(0.9964149+0x0),-(0.0654025897+0x0),(0.997858942+0x1-0x1),(2.02319411e-10+0x0),-(0.99428153*1.0),-(0.0651681125+0x0),
-(0.0846010372*1.0));
elseif _G.Settings.SeaEvent[((Le[7]("AGVqbVAsRtDeDGWXsYsbtzftzX",(0xc0),1)))]==((Le[7]("GqbsbfcAeWce",(0xfc),1)))then
_OwgU6=CFrame.new(-(148073.359+0x0),(8.99999523+0x0),(7721.05078*1.0),-(0.0825930536+0x0),-(0.00000154416148+0x0),
(0.996583343+0x1-0x1),-(0.000018696026+0x0),(0x2f8-0x2f7),-(3.91858095e-13+0x0),-(0.996583343+0x0),-(0.0000186321486+0x0),
-(0.0825930536+0x0));
end
end
end);
end);
function CheckBoat()
if Le[6](Le[10][1])~=1352694202 then error(0x189b) end
for sD7x,LM7HI in pairs((game:GetService(((Le[7]("RsYbWqYDYfWWWWfesV",(0xbd),2))))).Boats:GetChildren())do
if LM7HI.Name==_G.Settings.SeaEvent[((Le[7]("sVbRftcXtGtRXtbqXeRRetXGqA",(0xcc),3)))]then
for _yFpQ,VKNO in pairs(LM7HI:GetChildren())do
if VKNO.Name==((Le[7]("qYqsVXGWXecsAcXcAe",(0x46),2)))then
return LM7HI;
end
end
end
end
return((2<1));
end
if(((1353*1872+4)%46)==0x23)then end
function CheckEnemiesBoat()
if(((486*3128+4)%51)>=0x33)then end
if(game:GetService(((Le[7]("WYfGfDsqsfstztqXzV",(0x5a),6))))).Enemies:FindFirstChild(((Le[7]("sXzGzDGAXXqWXAXs",(0x4d),1))))or
(game:GetService(((Le[7]("czXDVGXRXtVfVfeAbe",(0x2c),2))))).Enemies:FindFirstChild(((Le[7]("GWebVXVeAXAzWzDcDYWGYDtDfY",(0xa7),1))))or
(game:GetService(((Le[7]("VDqGVAAsWectRXXWRX",(0x19),3))))).Enemies:FindFirstChild(((Le[7]("sGftfRtztG",(0x2d),4)) .. (Le[7]("ffszfRtztb",(0x2d),4)) .. (Le[7]("ftzVfRtbts",(0x2d),4)) .. (Le[7]("tqtctA",(0x2d),4))))then
return(((2-1)==0x1));
end
return((not(0x0==0x0)));
end
if Le[6](Le[10][2])~=2028994907 then error(0x3f64) end
function CheckShark()
if(((1267*632+1)%29)>=0x1d)then end
for YjyO,w6Av6 in pairs((game:GetService(((Le[7]("DzWYYqYVWzWRYbYqYe",(0x92),5))))).Enemies:GetChildren())do
if w6Av6.Name==((Le[7]("cRGzGeqXqe",(0xc1),5)))and w6Av6:FindFirstChild(((Le[7]("cqzDqeGAqsGcGtcb",(0x64),4))))and w6Av6:FindFirstChild(((Le[7]("qAXscecVcfeq",(0x57),5)) .. (Le[7]("cbczGYcYctVW",(0x57),5)) .. (Le[7]("GscYXYXG",(0x57),5))))and
w6Av6.Humanoid.Health>(0x33a-0x33a)then
if(game:GetService(((Le[7]("bXAqAcAsAWbXDbDYDt",(0xc6),4))))).Enemies:FindFirstChild(((Le[7]("zYzVsszqGs",(0x49),1))))then
if(w6Av6.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x1ce8-0x1c20)then
return(((0x1+0x0)==0x1));
end
end
end
end
if(((3062*2872+3)%26)==0xd)then end
return((not(0x0==0x0)));
end
function CheckPiranha()
if Le[6](Le[10][3])~=3391097834 then error(0x5013) end
for _sRwl,_Trx94 in pairs((game:GetService(((Le[7]("WqWeWzYWfqtAzDszGY",(0xb),1))))).Enemies:GetChildren())do
if _Trx94.Name==((Le[7]("AcVAesVDVDVWVG",(0x65),5)))and _Trx94:FindFirstChild(((Le[7]("RVYfWWWcWsYcYXYX",(0x90),5))))and _Trx94:FindFirstChild(((Le[7]("XqqDGecA",(0x74),4)) .. (Le[7]("qYqsGRcX",(0x74),4)) .. (Le[7]("cAqsGXGX",(0x74),4)) .. (Le[7]("cDGfGqGX",(0x74),4))))and
_Trx94.Humanoid.Health>((0+0x19a)-0x19a)then
if(game:GetService(((Le[7]("XtqDGAqYctcWXRXAXb",(0x49),5))))).Enemies:FindFirstChild(((Le[7]("fqfqfGtefWtWzW",(0xad),2))))then
if(_Trx94.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x1a*0x7+0x12)then
return((1<2));
end
end
end
end
return((0x0==0x1));
end
if Le[6](Le[10][4])~=1624958794 then error(0x9216) end
function AddEsp(_mHg,mhXq)
if Le[6](Le[10][1])~=1352694202 then error(0x6c18) end
local LEjIw=Instance.new(((Le[7]("ftsReefcfqefeWXAWeGqYzWD",(0x63),3))));
if Le[6](Le[10][2])~=2028994907 then error(0xbf6e) end
local GjJT=Instance.new(((Le[7]("RXYGYWWXfzYsWGfWsX",(0xc1),2))));
LEjIw.Parent=mhXq;
LEjIw.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
if(((2931*1685+2)%76)==0x2f)then end
LEjIw.Active=((not(0x1==0x0)));
if(((3354*3822+6)%28)==0x14)then end
LEjIw.Name=_mHg;
LEjIw.AlwaysOnTop=((0x0==0x0));
if(((529*2179+6)%30)==0x1b)then end
LEjIw.LightInfluence=(0x2b5-0x2b4);
if(((3069*2683+4)%12)==0x5)then end
LEjIw.Size=UDim2.new((0x277-0x277),(0x5c*0x2+0x10),(0x117-0x117),(0x3b6-0x384));
LEjIw.StudsOffset=Vector3.new((0x184-0x184),(2.5+0x0),((0+0x2ff)-0x2ff));
GjJT.Parent=LEjIw;
if(((3346*2536+2)%62)==0x3d)then end
GjJT.BackgroundColor3=Color3.fromRGB((0x25da-0x24db),(0x26*0x6+0x1b),(0xbf4-0xaf5));
if(((1434*2529+2)%31)==0x1a)then end
GjJT.BackgroundTransparency=(0xf5-0xf4);
GjJT.Size=UDim2.new((0x41-0x40),(0x32a-0x32a),((1+0x26e)-0x26e),(0x1b1-0x1b1));
GjJT.Font=Enum.Font.GothamBold;
GjJT.TextColor3=Color3.fromRGB((0x16*0xb+0xd),(0xf*0x2+0xe1),(0x1de2-0x1ce3));
GjJT.TextSize=(0x1a4-0x195);
if Le[6](Le[10][3])~=3391097834 then error(0x3a31) end
GjJT.Text="";
end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.SeaEvent[((Le[7]("AteYeGeRGcAtVXVDec",(0x5f),5)))]then
if not CheckBoat()then
local vvRM=CFrame.new(-(16927.451171875+0x0),(9.0863618850708*1.0),(433.8642883300781*1.0));
if(vvRM.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x36b0-0x2ee0)then
BTP(vvRM);
else
BuyBoat=TweenPlayer(vvRM);
end
if((CFrame.new((-(16927.451171875*1.0)),(9.0863618850708+0x1-0x1),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x46-0x3c)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Le[7]("cGXqXfVRVbXt",(0xc),6)) .. (Le[7]("XcGYXVXseAVf",(0xc),6)) .. (Le[7]("cfXbXYeVeY",(0xc),6))))).Remotes.CommF_:InvokeServer(((Le[7]("tDfssefGqGqAtf",(0x5d),6))),_G.Settings
.SeaEvent[((Le[7]("ftzszVzqzGzWsRstYAfGszGfqs",(0x2f),5)))]);
for c3wXn,wS4 in pairs((game:GetService(((Le[7]("cRXqXbVzeWefAfbcAX",(0xeb),6))))).Boats:GetChildren())do
if wS4.Name==_G.Settings.SeaEvent[((Le[7]("XbXccAeDeXebbXAttfYtDtWVWf",(0x8e),1)))]then
if(wS4.VehicleSeat.CFrame.Position-
(game:GetService(((Le[7]("DeDtDRYARbYWRD",(0xaf),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xa*0xa+0x0)then
AddEsp(((Le[7]("DeesRYbcDebbYWDcDY",(0xce),4))),wS4);
end
end
end
wait((0x5b-0x5a));
end
elseif CheckBoat()then
for wBwS,_HFB in pairs((game:GetService(((Le[7]("qXGRGzsVDYcGeAWteq",(0xda),3))))).Boats:GetChildren())do
if _HFB.Name==_G.Settings.SeaEvent[((Le[7]("fXWRtqYfRXsqsYqczYqeGeGbqs",(0x3c),6)))]then
if _HFB:FindFirstChild(((Le[7]("GRXsbDVcVGAbVXDYRf",(0x9e),1))))then
if(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("fRYGYsWzWbWWfAtq",(0xd),4))))).Sit==(((0x1-0x1)==0x2))then
if CheckShark()and _G.Settings.SeaEvent[((Le[7]("eDADAqbqAVXYRqRsRADVAbWzfttbYf",(0x8c),6)))]or
(game:GetService(((Le[7]("qbccXDcfXbXGezeDet",(0xd6),5))))).Enemies:FindFirstChild(((Le[7]("zesRsGsAsszqzVqVGqqVGq",(0x45),4))))and
_G.Settings.SeaEvent[((Le[7]("RzDctYsDzcfb",(0x71),6)) .. (Le[7]("WsWADWsGszsb",(0x71),6)) .. (Le[7]("fGtettsXszzD",(0x71),6)) .. (Le[7]("tzszsb",(0x71),6)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Le[7]("tRRGRXRRtV",(0xe3),2)) .. (Le[7]("tRRXReYtfz",(0xe3),2)) .. (Le[7]("DWRzReYefe",(0xe3),2)) .. (Le[7]("YtYt",(0xe3),2)))]or
(game:GetService(((Le[7]("YARXReYGRsYAWYWtfq",(0xf9),4))))).Enemies:FindFirstChild(((Le[7]("GWztzDqD",(0x5d),4)) .. (Le[7]("VGcXzRqW",(0x5d),4)) .. (Le[7]("sYVAGsqW",(0x5d),4)) .. (Le[7]("zVqVqAzs",(0x5d),4))))and
_G.Settings.SeaEvent[((Le[7]("qcVXetbXczVVRVRYWA",(0xaf),1)) .. (Le[7]("AXbqVqAzAbccWARYWs",(0xaf),1)) .. (Le[7]("XVGAAVbRAcAqRqRY",(0xaf),1)))]or
(game:GetService(((Le[7]("RXYsfftqfWfetXfffR",(0x1c),5))))).Enemies:FindFirstChild(((Le[7]("XYeVVtDGAcesAzRR",(0x19),2))))and
_G.Settings.SeaEvent[((Le[7]("GGXDXscDAVqbezVReeGe",(0xd6),5)) .. (Le[7]("GbceceXVXqAGAteXeGVe",(0xd6),5)))]or
(game:GetService(((Le[7]("RYDbDRReRcRYYsWGWV",(0xed),4))))).Enemies:FindFirstChild(((Le[7]("sbszzRzYzzztXVGDGqcYcqXqeq",(0x58),2))))and
_G.Settings.SeaEvent[((Le[7]("WRRsYYWssV",(0xfa),1)) .. (Le[7]("WsDYYfWfsV",(0xfa),1)) .. (Le[7]("YDDcYfWqWq",(0xfa),1)) .. (Le[7]("RtfWRfYXYt",(0xfa),1)) .. (Le[7]("RzDYWYWV",(0xfa),1)))]or
(game:GetService(((Le[7]("sGDRtGfDsqARfqGRDc",(0x8),3))))).Enemies:FindFirstChild(((Le[7]("bXbzbWRtRWDbRcWYtY",(0xcf),1)) .. (Le[7]("VtbcVWDsDADeWVYfts",(0xcf),1))))and
_G.Settings.SeaEvent[((Le[7]("eXAzzRteYtqzYVzqcYfeqVRtRbAcDs",(0x65),3)) .. (Le[7]("VcXzfDXeXscYeAtebYVbGqVfYVXbff",(0x65),3)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Le[7]("RVWRXYAeYRGsWq",(0x5b),3)) .. (Le[7]("YVfWAsYAsfRzDX",(0x5b),3)) .. (Le[7]("qztVtRezzc",(0x5b),3)))]then
if stoppos then
stoppos:Stop();
end
else
stoppos=TweenPlayer(_HFB.VehicleSeat.CFrame*CFrame.new(((0+0xfa)-0xfa),(0x13-0x12),((0+0x174)-0x174)));
end
else
repeat
wait();
StopTweenBoat=TweenBoat(_OwgU6);
until CheckShark()and _G.Settings.SeaEvent[((Le[7]("qfXeVbVRXRVYRsDqDDzDRDtAtqtAzf",(0xa5),1)))]or
(game:GetService(((Le[7]("bfbGAXAzDVRYWfWXYA",(0xc7),1))))).Enemies:FindFirstChild(((Le[7]("AceAVseXeWetAGbGbtbGbt",(0xb2),4))))and
_G.Settings.SeaEvent[((Le[7]("zXfVfYtVcDqb",(0x30),4)) .. (Le[7]("tXfbtGcXzVsD",(0x30),4)) .. (Le[7]("fcfbfztGtese",(0x30),4)) .. (Le[7]("tXfbtX",(0x30),4)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Le[7]("zetcssscYqXe",(0x3e),1)) .. (Le[7]("tetezbYttqGY",(0x3e),1)) .. (Le[7]("fAfAzVsesG",(0x3e),1)))]or
(game:GetService(((Le[7]("sYtztGztzYqfqsqGXq",(0x35),1))))).Enemies:FindFirstChild(((Le[7]("cGWsseXtcbXf",(0xa7),3)) .. (Le[7]("VXADAGbtsbbz",(0xa7),3)) .. (Le[7]("VVefRbDs",(0xa7),3))))and
_G.Settings.SeaEvent[((Le[7]("AfDsWWbXbebWWA",(0x1),2)) .. (Le[7]("AeAGbcRffRDXDe",(0x1),2)) .. (Le[7]("DqWVAVbtbbYttb",(0x1),2)) .. (Le[7]("ARbtDbDXRc",(0x1),2)))]or
(game:GetService(((Le[7]("qRzAzDqVqGqRGtcqcX",(0x5c),4))))).Enemies:FindFirstChild(((Le[7]("qszqsWzWcAzsGGqX",(0x50),4))))and
_G.Settings.SeaEvent[((Le[7]("qsfAfDfsqR",(0xae),2)) .. (Le[7]("qsfDfYscqV",(0xae),2)) .. (Le[7]("WYfcfttWqX",(0xae),2)) .. (Le[7]("WsfftVzqcY",(0xae),2)))]or
(game:GetService(((Le[7]("RbDVDARcDzRbYWYsWG",(0xea),4))))).Enemies:FindFirstChild(((Le[7]("DcYAWsYDWcYADcfztXtqtetefW",(0x95),5))))and
_G.Settings.SeaEvent[((Le[7]("WRbGbXbRWV",(0x3),2)) .. (Le[7]("WRbXbeDtYz",(0x3),2)) .. (Le[7]("AebzbeDeYe",(0x3),2)) .. (Le[7]("bqAsYefsRq",(0x3),2)) .. (Le[7]("bWDXDtDs",(0x3),2)))]or
(game:GetService(((Le[7]("AqfGYsbsqtVtRWDWVW",(0xc1),3))))).Enemies:FindFirstChild(((Le[7]("RRfftGYA",(0x5c),3)) .. (Le[7]("YDRzGGsV",(0x5c),3)) .. (Le[7]("YWYtYGWe",(0x5c),3)) .. (Le[7]("RRRttGDV",(0x5c),3)) .. (Le[7]("GGse",(0x5c),3))))and
_G.Settings.SeaEvent[((Le[7]("XtGYGAXYADbtVzeXbRcb",(0x76),1)) .. (Le[7]("cfqAGqXVXfesqsAAAAAA",(0x76),1)) .. (Le[7]("GcqWVcGbXYecVRVqbqAc",(0x76),1)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Le[7]("sqscsDcX",(0x94),2)) .. (Le[7]("ttzeGbVV",(0x94),2)) .. (Le[7]("sYqXXtzb",(0x94),2)) .. (Le[7]("sszGzWqX",(0x94),2)) .. (Le[7]("sXsRzG",(0x94),2)))]or
(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("tetbtDsqzVszsscc",(0x8e),2))))).Sit==((2<1))or
_G.Settings.SeaEvent[((Le[7]("AGAGXsXtADbtRYVWRW",(0x51),3)))]==(((0x1-0x1)==0x2));
if StopTweenBoat then
StopTweenBoat:Stop();
end
(game:GetService(((Le[7]("tWtRzAzsqeqezW",(0x52),6)) .. (Le[7]("tqfezezzqXqYss",(0x52),6)) .. (Le[7]("zXszzYztGX",(0x52),6))))):SendKeyEvent((((0x1+0x0)==0x1)),(0x2c0-0x2a0),((not(0x0==0x0))),game);
wait((0.1*1.0));
(game:GetService(((Le[7]("bqVYecARAzbAbD",(0xeb),5)) .. (Le[7]("AzVteqADAseYbe",(0xeb),5)) .. (Le[7]("VDVcVbbDAD",(0xeb),5))))):SendKeyEvent(((not(0x0==0x0))),(0x29d-0x27d),((not(0x0==0x0))),game);
end
end
end
end
end
end
end);
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0xe592) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.SeaEvent[((Le[7]("XGsGDsttbDXtsYsWVW",(0x81),3)))]then
if CheckShark()and _G.Settings.SeaEvent[((Le[7]("qcVXetbXczVVRVRYWAssRctffAsDsA",(0xaf),1)))]or
(game:GetService(((Le[7]("zRqqqbGzcWcfXfVcXX",(0x1b),6))))).Enemies:FindFirstChild(((Le[7]("YbWbYzWztXtWsGstzAzcsY",(0x61),6))))and
_G.Settings.SeaEvent[((Le[7]("GbsDsszDVfcWGeqRGXAeXA",(0x54),4)) .. (Le[7]("zXsWzqzDzYzsqsGYqsGY",(0x54),4)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Le[7]("esGAGDGseR",(0x5e),2)) .. (Le[7]("esGDGYXceV",(0x5e),2)) .. (Le[7]("GqcVGYcYVY",(0x5e),2)) .. (Le[7]("XcXc",(0x5e),2)))]or
(game:GetService(((Le[7]("cDGeGbcXcqcDXfXzVc",(0x7b),4))))).Enemies:FindFirstChild(((Le[7]("ccqDctXX",(0x4c),5)) .. (Le[7]("VVcccfXs",(0x4c),5)) .. (Le[7]("GXVGGXXs",(0x4c),5)) .. (Le[7]("qRqXXWcR",(0x4c),5))))and
_G.Settings.SeaEvent[((Le[7]("AcXXXRVXRbbAAqeVesWqDzbGAf",(0x9f),4)) .. (Le[7]("XWDDAYVqecVeYGbRAAAXbXbeAt",(0x9f),4)))]or
(game:GetService(((Le[7]("sXsYzGqRGeGAcAcfGt",(0x31),6))))).Enemies:FindFirstChild(((Le[7]("DVAAAGbGRfbVDbbR",(0xc6),4))))and
_G.Settings.SeaEvent[((Le[7]("YXWGWWRq",(0xa8),6)) .. (Le[7]("YARsDfAz",(0xa8),6)) .. (Le[7]("RfDVAAWf",(0xa8),6)) .. (Le[7]("eVWGWRWs",(0xa8),6)) .. (Le[7]("YVYAYsYc",(0xa8),6)))]or
(game:GetService(((Le[7]("YfDGRXWzWVfYfffXzA",(0xf7),1))))).Enemies:FindFirstChild(((Le[7]("bDVfeqbsADbfeVAGbRAYAWAXAG",(0x6a),5))))and
_G.Settings.SeaEvent[((Le[7]("cDcRXWctGeAs",(0x89),1)) .. (Le[7]("qDcsccAcAeVG",(0x89),1)) .. (Le[7]("GWXtXWcbGeAY",(0x89),1)) .. (Le[7]("GWXecDcXeGVt",(0x89),1)))]or
(game:GetService(((Le[7]("sXsfzestzGqqqqqYcR",(0x78),2))))).Enemies:FindFirstChild(((Le[7]("ccGDVYXXcWVeXWVWAW",(0x3d),2)) .. (Le[7]("GscAXqXGXAXVAWeqVt",(0x3d),2))))and
_G.Settings.SeaEvent[((Le[7]("tXYVYYWVqDsbtGfefzcG",(0x10),4)) .. (Le[7]("fVWqYffcWVfDGczqfYsq",(0x10),4)) .. (Le[7]("YAWezssGWAfVfWtAtDtf",(0x10),4)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Le[7]("zbfAfVfcDY",(0x23),5)) .. (Le[7]("zqtcfcfqDY",(0x23),5)) .. (Le[7]("setAtGfzfz",(0x23),5)) .. (Le[7]("tbfqfVts",(0x23),5)))]then
if game.Players.LocalPlayer.Character.Humanoid.Sit==((1<2))then
(game:GetService(((Le[7]("esAfbqDWDR",(0x7a),5)) .. (Le[7]("ARARVWRGDf",(0x7a),5)) .. (Le[7]("btbGVzRsRc",(0x7a),5)) .. (Le[7]("ARAcAbDt",(0x7a),5))))):SendKeyEvent((((2-1)==0x1)),((32+0x185)-0x185),((2<1)),game);
wait((0.1*1.0));
(game:GetService(((Le[7]("XqqYGccR",(0x4b),5)) .. (Le[7]("GXqcqfGV",(0x4b),5)) .. (Le[7]("qDGXGecR",(0x4b),5)) .. (Le[7]("cWqcqsXf",(0x4b),5)) .. (Le[7]("qGqAGc",(0x4b),5))))):SendKeyEvent(((not(0x0==0x0))),(0x18*0x1+0x8),(((1+1)==0x1)),game);
end
end
end
end
end);
end);
if Le[6](Le[10][1])~=1352694202 then error(0x50f4) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaEvent[((Le[7]("AGbWbVYDtGDfRAYeWY",(0xeb),2)))]then
pcall(function()
if _G.Settings.SeaEvent[((Le[7]("AYVtbAbsceWYDVWzYe",(0xb9),1)))]and
(game:GetService(((Le[7]("YXDDYDYAWXfXfbzYsR",(0xfe),1))))).Enemies:FindFirstChild(((Le[7]("DXRbRAbf",(0xc1),6)) .. (Le[7]("DqRAbqeA",(0xc1),6)) .. (Le[7]("DqbGVtYt",(0xc1),6)) .. (Le[7]("DtDRDzYX",(0xc1),6))))and
_G.Settings.SeaEvent[((Le[7]("tGtztbfeYDqqqsGDst",(0x4b),6)) .. (Le[7]("fRtzWRRzzqqVqXsRff",(0x4b),6)) .. (Le[7]("tztWsGzezAsbfXcX",(0x4b),6)))]then
for _tEXkp,_OxloZ in pairs((game:GetService(((Le[7]("sRzczWzXzbqAqAGqcz",(0x72),2))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("VeXcXVVqXtVeeRefez",(0x98),4))))).Enemies:FindFirstChild(((Le[7]("VRXfcXGGDRXfRGAb",(0xfc),3)) .. (Le[7]("XDVtXGfeeRtzqebV",(0xfc),3))))then
if _OxloZ.Name==((Le[7]("qGeXesVD",(0xab),1)) .. (Le[7]("AbbRezVe",(0xab),1)) .. (Le[7]("XqGYAqVe",(0xab),1)) .. (Le[7]("cYeDVDec",(0xab),1)))then
if _OxloZ:FindFirstChild(((Le[7]("sXsWzfseGRqeXVXV",(0x47),1))))and _OxloZ:FindFirstChild(((Le[7]("XsqAGtqf",(0x43),5)) .. (Le[7]("GDGfGRqR",(0x43),5)) .. (Le[7]("cVGfGzGR",(0x43),5)) .. (Le[7]("cAGcqcGR",(0x43),5))))and
_OxloZ.Humanoid.Health>(0x2c5-0x2c5)then
repeat
(game:GetService(((Le[7]("tWsczGqbqfqDzzcXXXGR",(0x30),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("setDtAscsRttzGzbVqqsqeqsqVqYGq",(0x34),4)))]);
TweenPlayer(_OxloZ.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((not(0x0==0x0)));
until not _G.Settings.SeaEvent[((Le[7]("DXfYfDtARAzetG",(0x9d),5)) .. (Le[7]("WqtcRfzztzfqtD",(0x9d),5)) .. (Le[7]("sczffstffGRXzt",(0x9d),5)) .. (Le[7]("YbtctstffV",(0x9d),5)))]or(not _OxloZ.Parent)or
_OxloZ.Humanoid.Health<=(0x0-0x0);
end
end
end
end
elseif _G.Settings.SeaEvent[((Le[7]("ftzYzGzRWcftsXsDzc",(0x2f),5)))]and
(game:GetService(((Le[7]("VYbzbGRtRYYfYsYGtq",(0xd5),1))))).Enemies:FindFirstChild(((Le[7]("GDfeWGRzYRRVDGsz",(0x74),3))))and
_G.Settings.SeaEvent[((Le[7]("DcfXttzXYzfVGV",(0x2f),1)) .. (Le[7]("WGtWDRtWsbstqA",(0x2f),1)) .. (Le[7]("WbRAzYzVsAzc",(0x2f),1)))]then
for bxI,_Lgv in pairs((game:GetService(((Le[7]("XtcYcfXDXeXteGeVeb",(0x90),4))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("VfeeeseAeYARARbXRc",(0xf),2))))).Enemies:FindFirstChild(((Le[7]("fDsWRtztfGDcWeze",(0x6e),3))))then
repeat
(game:GetService(((Le[7]("VVAAbsesAzbebcADRtRs",(0xf3),5))))).Heartbeat:wait();
local BoatCFrame=_Lgv.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x672-0x640)then
_G.SeaSkill=(((0x1+0x0)==0x1));
else
_G.SeaSkill=((0x0==0x1));
end
TweenPlayer(BoatCFrame);
AutoHaki();
Skillaimbot=((0x0==0x0));
AimSkill=_Lgv.Engine.CFrame*CFrame.new((0x31f-0x31f),(-(0x5*0x2+0x5)),(0x1a2-0x1a2));
AimBotSkillPosition=AimSkill.Position;
until not _Lgv.Parent or _Lgv.Health<(0x1f8-0x1f8)or
(not(game:GetService(((Le[7]("AYebeRAeAcAYbsDGDV",(0xbd),4))))).Enemies:FindFirstChild(((Le[7]("DXbRRqAfRWYzYsRV",(0xa9),6)))))or
(not _Lgv:FindFirstChild(((Le[7]("DftcfDfWzWst",(0x29),1)))))or(not _G.Settings.SeaEvent[((Le[7]("WqAYAfDVYAtXDWDtRXfs",(0xe9),2)) .. (Le[7]("AqAsbARcffbzDbRcYqfD",(0xe9),2)))]);
Skillaimbot=((2<1));
_G.SeaSkill=(((1+1)==0x1));
end
end
elseif _G.Settings.SeaEvent[((Le[7]("VcWRYzcbYzRGRbWtAq",(0xaa),3)))]and
(game:GetService(((Le[7]("cAczXDXqXVVXVXVtAf",(0x35),2))))).Enemies:FindFirstChild(((Le[7]("YWYGWGtG",(0xd7),2)) .. (Le[7]("RYffWeYt",(0xd7),2)) .. (Le[7]("fYYzYffq",(0xd7),2)) .. (Le[7]("YWYfWGYz",(0xd7),2)) .. (Le[7]("WeWt",(0xd7),2))))and
_G.Settings.SeaEvent[((Le[7]("XfRcYqRDDAARfGfztRYs",(0x8a),6)) .. (Le[7]("btRbbeebYeWtWXftftWt",(0x8a),6)) .. (Le[7]("DGDRDzRsYRWWRVbWfDtW",(0x8a),6)))]then
for v138,q85G in pairs((game:GetService(((Le[7]("ADqGcAcsGeYtXXzWbX",(0xf9),3))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("AXAYbGDRReRAYAYfRt",(0xb1),6))))).Enemies:FindFirstChild(((Le[7]("zDsVsqzAsDzfGzzRqz",(0x44),4)) .. (Le[7]("tYsRGqsezXzYqeqbqW",(0x44),4))))then
repeat
(game:GetService(((Le[7]("VAbcRVWsDeYGWqtqfzzY",(0xde),1))))).Heartbeat:wait();
local BoatCFrame=q85G.Engine.CFrame;
AutoHaki();
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x3*0x2+0x2c)then
_G.SeaSkill=(((0x1+0x0)==0x1));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((1<2));
AimSkill=q85G.Engine.CFrame*CFrame.new((0x2b5-0x2b5),(-(0x4*0x2+0x7)),(0xe3-0xe3));
AimBotSkillPosition=AimSkill.Position;
until not q85G.Parent or q85G.Health.Value<((0+0x1d2)-0x1d2)or
(not(game:GetService(((Le[7]("DDRGRYRcRAYeYeYzfs",(0xd3),2))))).Enemies:FindFirstChild(((Le[7]("DsWDWAtAts",(0x14),1)) .. (Le[7]("WWRAWAtAfV",(0x14),1)) .. (Le[7]("WYRXWAtsft",(0x14),1)) .. (Le[7]("WzWeYG",(0x14),1)))))or
(not q85G:FindFirstChild(((Le[7]("eeeXezADADRD",(0x1b),2)))))or
(not _G.Settings.SeaEvent[((Le[7]("eRbsDYRsfVRG",(0xda),1)) .. (Le[7]("bRbRRXtGWVWs",(0xda),1)) .. (Le[7]("AYAYDYRVfVRq",(0xda),1)) .. (Le[7]("AYAYRqRefVRe",(0xda),1)) .. (Le[7]("AYAcRRRqDqWc",(0xda),1)))]);
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=((2<1));
end
end
elseif _G.Settings.SeaEvent[((Le[7]("YtDGWcteRfDtAsWXAb",(0xad),3)))]and
(game:GetService(((Le[7]("DDbebbDXDqDDRfRzYc",(0xdb),4))))).Enemies:FindFirstChild(((Le[7]("sVsfzcqGqfGszbcXXWXGVWVWXW",(0xc),6))))and
_G.Settings.SeaEvent[((Le[7]("ssWzfefzcXqcsfsqsYXfGGzt",(0x2b),4)) .. (Le[7]("WttXfetRcXqAtWsRzqzWztqG",(0x2b),4)))]then
for _vUipa,_JtXBM in pairs((game:GetService(((Le[7]("XRcAcDXVXGXRVteqeX",(0x8c),4))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("DzRARtWefGfctctDfR",(0x85),6))))).Enemies:FindFirstChild(((Le[7]("bfDVDsDzRVRcfRYtYeWzWefese",(0xc3),2))))then
repeat
(game:GetService(((Le[7]("csGqGfXfczcbcDXYVeVD",(0x7c),4))))).Heartbeat:wait();
local BoatCFrame=_JtXBM.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((50+0x2ea)-0x2ea)then
_G.SeaSkill=((not(0x1==0x0)));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((1<2));
AutoHaki();
AimSkill=_JtXBM.Engine.CFrame*CFrame.new((0x205-0x205),(-(0x3*0x2+0x9)),((0+0xd9)-0xd9));
AimBotSkillPosition=AimSkill.Position;
until not _JtXBM.Parent or _JtXBM.Health.Value<(0x0-0x0)or
(not(game:GetService(((Le[7]("XXqscfXqcWceXXcfcR",(0xcc),5))))).Enemies:FindFirstChild(((Le[7]("bbbzDeRVRzWGDYWAfsfVtstsfs",(0x79),6)))))or
(not _JtXBM:FindFirstChild(((Le[7]("tzzRzXzDsqss",(0x31),5)))))or
(not _G.Settings.SeaEvent[((Le[7]("AWeceqVsXsetbRAb",(0xe9),5)) .. (Le[7]("VbqbbVVDAfbYAfbq",(0xe9),5)) .. (Le[7]("qYAeeAVDbRbYbfbq",(0xe9),5)))]);
Skillaimbot=(((1+1)==0x1));
_G.SeaSkill=(((0x1-0x1)==0x2));
end
end
elseif _G.Settings.SeaEvent[((Le[7]("fqtYtXqbXqsWzeqVGR",(0x8c),2)))]and CheckSeaBeast()and
_G.Settings.SeaEvent[((Le[7]("zGRbYDfWVzbWXGecXVYe",(0x4e),3)) .. (Le[7]("bAfDsYXtczsGqXXeDV",(0x4e),3)))]then
if(game:GetService(((Le[7]("XqXRVcXYXsVtVtebbA",(0x2b),2))))):FindFirstChild(((Le[7]("DtWVYezefzzfsXzbqe",(0x14),1))))then
for QOxq,S3v in pairs((game:GetService(((Le[7]("qzGAGtXeVGVceceDVR",(0x5),6))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((Le[7]("RGbXbzRzRcDYDWRtYDYW",(0xdf),4))))).Heartbeat:wait();
CFrameSeaBeast=S3v.HumanoidRootPart.CFrame*CFrame.new((0x1b8-0x1b8),(0x2d50-0x2bc0),(0x0-0x0));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0xd*0x1e+0xa)then
_G.SeaSkill=((1<2));
else
_G.SeaSkill=((0x0==0x1));
end
AutoHaki();
Skillaimbot=((1<2));
AimBotSkillPosition=S3v.HumanoidRootPart.CFrame.Position;
if DodgeSeabeasts()then
TweenPlayer(S3v.HumanoidRootPart.CFrame*
CFrame.new(math.random((-(0x26*0x5+0xa)),(0xc*0x19+0x0)),(0x3070-0x2ee0),
math.random((-(0x1a1-0xd9)),(0x3c*0x2+0xb4))));
else
TweenPlayer(S3v.HumanoidRootPart.CFrame*CFrame.new((0x2e8-0x2e8),(0x41*0x2+0x10e),(0x109-0x109)));
end
until not _G.Settings.SeaEvent[((Le[7]("setVsYzVWDtXzX",(0xac),5)) .. (Le[7]("tAffWsfDztzVzq",(0xac),5)) .. (Le[7]("fGfqstszsW",(0xac),5)))]or CheckSeaBeast()==(((0x1-0x1)==0x2))or
(not S3v:FindFirstChild(((Le[7]("bzDGDcDYRsRRRDff",(0xe4),2)))))or(not S3v:FindFirstChild(((Le[7]("VbGzcfXt",(0x8b),4)) .. (Le[7]("cGceXqXY",(0x8b),4)) .. (Le[7]("XtcecYcY",(0x8b),4)) .. (Le[7]("XzXXcbcY",(0x8b),4)))))or
S3v.Humanoid.Health<=(0x8c-0x8c)or(not S3v.Parent);
Skillaimbot=((2<1));
_G.SeaSkill=((0x0==0x1));
else
Skillaimbot=((2<1));
_G.SeaSkill=((not(0x0==0x0)));
end
end
end
elseif _G.Settings.SeaEvent[((Le[7]("ebAqRbRbtDWbRtDsRD",(0xfc),5)))]and
(game:GetService(((Le[7]("eGeYAXeWezAsAsbDRb",(0xa),2))))).Enemies:FindFirstChild(((Le[7]("RqbAAYcGsetYtsbVeRzzRG",(0x2b),3))))and
_G.Settings.SeaEvent[((Le[7]("zXfVfYtVcDqbzG",(0x30),4)) .. (Le[7]("fcffGsszsXtWsq",(0x30),4)) .. (Le[7]("fefbfWtWsbtWsb",(0x30),4)))]then
for _FmyD,_wqb in pairs((game:GetService(((Le[7]("RztVtffYsbzbGWqsqe",(0x2a),1))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("zczbzRGeqcGVXAcReD",(0x4d),1))))).Enemies:FindFirstChild(((Le[7]("GeeGeeADAcbcDqDsWDWstV",(0xb1),1))))then
if _wqb.Name==((Le[7]("GAXYDfRGYXXAbDcfYzeXfb",(0x7d),3)))then
if _wqb:FindFirstChild(((Le[7]("eYXcXzeqVDVfebAG",(0x9e),4))))and _wqb:FindFirstChild(((Le[7]("fVRfYRWYWcWAfGfW",(0x8),4)) .. (Le[7]("WYYcYbYbtqfVWDWW",(0x8),4))))and
_wqb.Humanoid.Health>(0x222-0x222)then
repeat
(game:GetService(((Le[7]("tzzeGtXeXfXsVReWVAbt",(0x65),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("VfzXAbYtVqqVfsAGtVRYqsfecDGzRG",(0x5b),3)))]);
Attack();
_G.SeaSkill=((not(0x0==0x0)));
TweenPlayer(_wqb.HumanoidRootPart.CFrame*CFrame.new((0x10d-0x10d),(0x319-0x2e7),(0x0-0x0)));
until not _G.Settings.SeaEvent[((Le[7]("ctzsqVqsAcVG",(0x6a),4)) .. (Le[7]("qtqGqWetcscc",(0x6a),4)) .. (Le[7]("zfqGqRqWqzGz",(0x6a),4)) .. (Le[7]("qtqGqt",(0x6a),4)))]or(not _wqb.Parent)or
_wqb.Humanoid.Health<=(0x8c-0x8c);
end
end
end
end
elseif _G.Settings.SeaEvent[((Le[7]("YWfeWszcGWtAsqszqV",(0xa1),2)))]and CheckPiranha()and
_G.Settings.SeaEvent[((Le[7]("RsDGtRsbzGfA",(0x72),6)) .. (Le[7]("fGWGDYsqsssA",(0x72),6)) .. (Le[7]("fctcsGttzb",(0x72),6)))]then
for oJe,vDm in pairs((game:GetService(((Le[7]("RDDGWADsVestAXtWAX",(0xe9),3))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("qRGqGbczXWXfVfecVX",(0xb),6))))).Enemies:FindFirstChild(((Le[7]("RfYqWVYcYstetW",(0x18),5))))then
if vDm.Name==((Le[7]("XcGsGYXqcDXXXz",(0x7e),4)))then
if vDm:FindFirstChild(((Le[7]("GbGRGYccXAXGXqAV",(0x4c),2))))and vDm:FindFirstChild(((Le[7]("bqDeRAbc",(0xcd),6)) .. (Le[7]("bXDGRqRD",(0xcd),6)) .. (Le[7]("DXDbRqbf",(0xcd),6)) .. (Le[7]("DXDYDcbY",(0xcd),6))))and
vDm.Humanoid.Health>(0x384-0x384)then
repeat
(game:GetService(((Le[7]("stfbfWfWssqfqbqtXVcz",(0x33),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("GDcccfcAXXcsqqVtebAzAbbcDcDVbW",(0xcf),6)))]);
TweenPlayer(vDm.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=(((1+1)==0x1));
until not _G.Settings.SeaEvent[((Le[7]("VWbcbqAs",(0xf9),5)) .. (Le[7]("cYVGAebX",(0xf9),5)) .. (Le[7]("AbcbeVAD",(0xf9),5)) .. (Le[7]("bDAAAYAR",(0xf9),5)) .. (Le[7]("AW",(0xf9),5)))]or(not vDm.Parent)or
vDm.Humanoid.Health<=(0x93-0x93);
end
end
end
end
elseif _G.Settings.SeaEvent[((Le[7]("etAYAGARccWtRXRDDc",(0xf7),5)))]and CheckShark()and _G.Settings.SeaEvent[((Le[7]("XDqRqzGRAtVfXAcYXVDAeDVDeVVDeV",(0x75),4)))]then
for CZ1t,NK3JQ in pairs((game:GetService(((Le[7]("qGcAVsVVeGAeARRDDW",(0x9c),1))))).Enemies:GetChildren())do
if(game:GetService(((Le[7]("VzeAetbeDGDcRcRDDR",(0xc5),6))))).Enemies:FindFirstChild(((Le[7]("RtYRtetezG",(0x24),1))))then
if NK3JQ.Name==((Le[7]("zccVtVqbbe",(0xbf),3)))then
if NK3JQ:FindFirstChild(((Le[7]("cqcscXcqeYVDbXAR",(0x8a),1))))and NK3JQ:FindFirstChild(((Le[7]("bDeqetAs",(0xbc),4)) .. (Le[7]("eceAAGAW",(0xbc),4)) .. (Le[7]("AseAeWeW",(0xbc),4)) .. (Le[7]("bqAVeDeW",(0xbc),4))))and
NK3JQ.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Le[7]("RtYVWXfRfsfYfGsezetW",(0x6e),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Le[7]("DGDWReDzRfRbARWAfqtDtqtWsWstsV",(0x66),6)))]);
TweenPlayer(NK3JQ.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=(((0x1-0x1)==0x2));
until not _G.Settings.SeaEvent[((Le[7]("qAeAcVbeDGbbsqtqYsGtXDqtzWcYcY",(0xc1),3)))]or(not NK3JQ.Parent)or
NK3JQ.Humanoid.Health<=(0xe4-0xe4);
end
end
end
end
else
Skillaimbot=((2<1));
_G.SeaSkill=((not(0x0==0x0)));
UnEquipWeapon(_G.Settings.Main[((Le[7]("AzbebWRGRVYRsbYYWqYDfqfefetXsf",(0xb9),2)))]);
end
end);
end
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0xe31a) end
function DodgeSeabeasts()
if Le[6](Le[10][3])~=3391097834 then error(0xb086) end
local fUZ4F=(game:GetService(((Le[7]("DtRVRWWXWzfqtqtAfb",(0x87),6))))).SeaBeasts;
if Le[6](Le[10][4])~=1624958794 then error(0xcdc3) end
for Q9KzT,N7M in pairs(fUZ4F:GetChildren())do
if N7M:FindFirstChild(((Le[7]("AqAcAXAWbzbYbRYt",(0x3),2))))and N7M:FindFirstChild(((Le[7]("XAqVXVXtXq",(0x7b),1))))then
local J8Sv=N7M.Humanoid;
local _Nfm=J8Sv:FindFirstChildOfClass(((Le[7]("GszAqqqGGcqVqsGq",(0x5b),4))))or J8Sv;
if Le[6](Le[10][1])~=1352694202 then error(0xcdda) end
for NOUzB,Fgb in pairs(N7M.Anims:GetChildren())do
if Fgb:IsA(((Le[7]("fXfRtAtcsfsbzczVcD",(0x8f),2))))then
if Fgb.AnimationId==((Le[7]("zqqezVGqqXqDGWGGcGcWeYAY",(0x5e),4)) .. (Le[7]("XXczXeVGXsVRVseVeXeAAc",(0x5e),4)))or Fgb.AnimationId==((Le[7]("tqsAtzsAzzszqfqX",(0x83),2)) .. (Le[7]("GVGVGYcYXGctqYqf",(0x83),2)) .. (Le[7]("GeGtcVcsXeXfXt",(0x83),2)))or
Fgb.AnimationId==((Le[7]("RcWzYcWAYbYc",(0x8e),5)) .. (Le[7]("DeYRWXWXsszs",(0x8e),5)) .. (Le[7]("fzsestsbsfsX",(0x8e),5)) .. (Le[7]("tcsssfsAst",(0x8e),5)))or Fgb.AnimationId==((Le[7]("zfsRzqsVzGqfGRqtGzGbVYVc",(0xb7),5)) .. (Le[7]("YGWXWzWeWYVtVsVfVqVeVD",(0xb7),5)))then
for _Fw1,znV in pairs(_Nfm:GetPlayingAnimationTracks())do
if znV.Animation.AnimationId==Fgb.AnimationId then
if znV.IsPlaying then
return((not(0x1==0x0)));
else
return(((0x1-0x1)==0x2));
end
end
end
end
end
end
end
end
end
if Le[6](Le[10][2])~=2028994907 then error(0x2acc) end
SeaEventEnemiesSection=orTAr.SeaEventTab:Section({
Title=((Le[7]("qYGGssVtVWqG",(0x11),2))),
TextXAlignment=((Le[7]("XsqYqYGt",(0x45),5)))
});
if(((1235*353+3)%91)==0x2d)then end
AutoFarmSharkToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("WRfXRtfzRbWDseAWAR",(0xa1),1)) .. (Le[7]("WbsRDffXYzWDsYVbee",(0xa1),1))),
Value=_G.Settings.SeaEvent[((Le[7]("AYbYbcDcbAVfYcWqYDRAbRtGtzsRWs",(0x7a),6)))],
Callback=function(gOU)
_G.Settings.SeaEvent[((Le[7]("sWtctqfsWsttzRsbzzYztzsGsbzGsW",(0xa9),5)))]=gOU;
StopTween(_G.Settings.SeaEvent[((Le[7]("sctsDDfettDzsVzqAYVefVRtebscVs",(0xa5),3)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPiranhaToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("bbGYVqRcetVDYfbYAqfY",(0x15),6)) .. (Le[7]("VcDXetAARRetAYWRRVDz",(0x15),6)) .. (Le[7]("ezetRsbXeWWbqDRs",(0x15),6))),
Value=_G.Settings.SeaEvent[((Le[7]("ftzfzcsf",(0x38),5)) .. (Le[7]("YffzsbzG",(0x38),5)) .. (Le[7]("sGYRtAsY",(0x38),5)) .. (Le[7]("zssDsDsW",(0x38),5)) .. (Le[7]("st",(0x38),5)))],
Callback=function(bH1)
_G.Settings.SeaEvent[((Le[7]("bDqtXWYYAY",(0x81),3)) .. (Le[7]("bDcteWsWGY",(0x81),3)) .. (Le[7]("RfsteWAWbW",(0x81),3)) .. (Le[7]("sWzD",(0x81),3)))]=bH1;
StopTween(_G.Settings.SeaEvent[((Le[7]("eGbDbsADcV",(0x76),5)) .. (Le[7]("eAAfbDAYcV",(0x76),5)) .. (Le[7]("VqAVbDAAAY",(0x76),5)) .. (Le[7]("bDAf",(0x76),5)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmFishCrewMemberToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("fGRqfetYYDGezzWtqccbtXGeXzse",(0x2b),2)) .. (Le[7]("WsfzYqteqtWVqtccfWztqstzGG",(0x2b),2))),
Value=_G.Settings.SeaEvent[((Le[7]("szsstVWbqtGWGXqGsVXfVYeVcR",(0xf),6)) .. (Le[7]("sssYzqqVqezAtcXccRXzGRzzeq",(0xf),6)))],
Callback=function(_pUK)
_G.Settings.SeaEvent[((Le[7]("tcYXYRWXqbsAtq",(0xf),4)) .. (Le[7]("YGYWzttfWsWRfR",(0xf),4)) .. (Le[7]("zXteYWWtWqqfsV",(0xf),4)) .. (Le[7]("YsYWWWWtWe",(0xf),4)))]=_pUK;
StopTween(_G.Settings.SeaEvent[((Le[7]("etAfAcbfXqVWAWbeAR",(0x70),5)) .. (Le[7]("XfezbzAqbDctVRbeAG",(0x70),5)) .. (Le[7]("AWXReWbAbtAzAzbe",(0x70),5)))]);
(getgenv()).SaveSetting();
end
});
SeaEventBoatSection=orTAr.SeaEventTab:Section({
Title=((Le[7]("zYezXX",(0xde),4))),
TextXAlignment=((Le[7]("tVVDRzYq",(0x9b),3)))
});
if(((3831*3020+5)%87)==0x3a)then end
AutoFarmGhostShipToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("RfqcsVYsqs",(0x80),4)) .. (Le[7]("tfYXzGGXWc",(0x80),4)) .. (Le[7]("tbfsYRtYtW",(0x80),4)) .. (Le[7]("RtqDtRYWGq",(0x80),4)) .. (Le[7]("fW",(0x80),4))),
Value=_G.Settings.SeaEvent[((Le[7]("WbqqtqqseteDDttWsYfY",(0x21),3)) .. (Le[7]("WcVqbGctXWGtVfAYXWYY",(0x21),3)))],
Callback=function(RN8)
_G.Settings.SeaEvent[((Le[7]("ecbXDtDXzzRVYV",(0xdf),1)) .. (Le[7]("AGAWtRYWWbWtWA",(0xdf),1)) .. (Le[7]("AbcAYYDVWAYc",(0xdf),1)))]=RN8;
StopTween(_G.Settings.SeaEvent[((Le[7]("XADfRYRcDqAXWWfRtXYD",(0x90),6)) .. (Le[7]("DADDRqDVeYWbWzfVfAYs",(0x90),6)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPirateBrigadeToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("XtDzeYVeYRbbetfb",(0x18),6)) .. (Le[7]("DbAqAbYGbzbYWfez",(0x18),6)) .. (Le[7]("XzVGRWbVVfWeAtbY",(0x18),6))),
Value=_G.Settings.SeaEvent[((Le[7]("YAYzWRYzRXsqzDzsGcecXeXG",(0xb),1)) .. (Le[7]("ReWWWRYeRXsVsWseGDGXqGXt",(0xb),1)))],
Callback=function(_Ukv)
_G.Settings.SeaEvent[((Le[7]("qXXqsDsYzqcW",(0x8c),2)) .. (Le[7]("sqqqXbzGzXqW",(0x8c),2)) .. (Le[7]("qbXqzcsYqVzY",(0x8c),2)) .. (Le[7]("sVsfzAzbzfzY",(0x8c),2)))]=_Ukv;
StopTween(_G.Settings.SeaEvent[((Le[7]("fDqbebebDGtssffR",(0x22),3)) .. (Le[7]("WReAcebcsGRfWRqW",(0x22),3)) .. (Le[7]("WRebcecXsGWsRztz",(0x22),3)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPirateGrandBrigadeToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("DVssffDAsYzeWffYtV",(0x48),5)) .. (Le[7]("DYfVttDAfVzYWtfttq",(0x48),5)) .. (Le[7]("DYtftGDVzWfYWctzst",(0x48),5))),
Value=_G.Settings.SeaEvent[((Le[7]("fYRWYGYWzztsfDWf",(0x7),4)) .. (Le[7]("RszqfeWGYtfXWefR",(0x7),4)) .. (Le[7]("sWfRYXWRWGfqqRsf",(0x7),4)) .. (Le[7]("RRYbYsWRWWWz",(0x7),4)))],
Callback=function(R1l)
_G.Settings.SeaEvent[((Le[7]("zbcVtftssVGz",(0x98),2)) .. (Le[7]("tVzVcWsesbzz",(0x98),2)) .. (Le[7]("zAcVsAtszDss",(0x98),2)) .. (Le[7]("zWcVsbsVzDss",(0x98),2)) .. (Le[7]("tDsqsYsWzqss",(0x98),2)))]=R1l;
StopTween(_G.Settings.SeaEvent[((Le[7]("ssVVecVYXDGWbXDGDWAq",(0xd8),6)) .. (Le[7]("czVRcbqRebAzAebzbzAz",(0xd8),6)) .. (Le[7]("XXXWVGeqeWAtVActbYDt",(0xd8),6)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x1a29) end
SeaEventBossSection=orTAr.SeaEventTab:Section({
Title=((Le[7]("RVDtcbff",(0x17),3))),
TextXAlignment=((Le[7]("DDWtWGXb",(0xc),3)))
});
if Le[6](Le[10][4])~=1624958794 then error(0x408b) end
AutoFarmTerrorsharkToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("VAcAXsAczq",(0x44),1)) .. (Le[7]("qAVbqRqbRf",(0x44),1)) .. (Le[7]("qXGYbcqAsY",(0x44),1)) .. (Le[7]("VDcGqcAsfD",(0x44),1)) .. (Le[7]("qAVDceXW",(0x44),1))),
Value=_G.Settings.SeaEvent[((Le[7]("XXAscDcYVcAVRGVRVWeGDf",(0x2b),2)) .. (Le[7]("cXcXXWXWXbXzVRVteVAD",(0x2b),2)))],
Callback=function(mo2O8)
_G.Settings.SeaEvent[((Le[7]("XscfqzAbbebzeV",(0xe4),6)) .. (Le[7]("VzeDeVVfcGbbDe",(0xe4),6)) .. (Le[7]("VDeDeqAqbVbfDc",(0xe4),6)))]=mo2O8;
StopTween(_G.Settings.SeaEvent[((Le[7]("XfcYqtAebXbtec",(0xe6),6)) .. (Le[7]("VteAecVYGzbeDX",(0xe6),6)) .. (Le[7]("VAeAVsesbcbYDq",(0xe6),6)))]);
(getgenv()).SaveSetting();
end
});
if(((4056*1508+5)%11)>=0xb)then end
AutoFarmSeabeastsToggle=orTAr.SeaEventTab:Toggle({
Title=((Le[7]("AzztfbDetR",(0x6b),1)) .. (Le[7]("czRfzqsqWe",(0x6b),1)) .. (Le[7]("cYfGDWtesV",(0x6b),1)) .. (Le[7]("Aczztq",(0x6b),1))),
Value=_G.Settings.SeaEvent[((Le[7]("zXqGqWsq",(0x58),6)) .. (Le[7]("zAsstfWz",(0x58),6)) .. (Le[7]("sRsqWAqf",(0x58),6)) .. (Le[7]("sezczDqq",(0x58),6)) .. (Le[7]("qqqYGc",(0x58),6)))],
Callback=function(_fG6H)
_G.Settings.SeaEvent[((Le[7]("DtfYfAfYWD",(0x26),1)) .. (Le[7]("DYtsfqfDWD",(0x26),1)) .. (Le[7]("RztYtXfbzt",(0x26),1)) .. (Le[7]("YtfffAtA",(0x26),1)))]=_fG6H;
StopTween(_G.Settings.SeaEvent[((Le[7]("DzcGAAXfYG",(0x4a),3)) .. (Le[7]("DzqGqAbttG",(0x4a),3)) .. (Le[7]("tWzGXbXtDq",(0x4a),3)) .. (Le[7]("sqAAefYX",(0x4a),3)))]);
(getgenv()).SaveSetting();
end
});
SeaStackSection=orTAr.SeaStackTab:Section({
Title=((Le[7]("GsXXqAebVbGWbteAXGAeAsVV",(0xce),2))),
TextXAlignment=((Le[7]("RqfbXtzG",(0xca),3)))
});
if(((558*332+5)%20)>=0x14)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("fDtWtbsWzWtYWYqDGXGAXqXqGt",(0x27),6))))then
MirageStatusSeaStackParagraph:SetDesc(((Le[7]("tDcXXzYRsR",(0xb6),4)) .. (Le[7]("qGqVtzqfGt",(0xb6),4)) .. (Le[7]("teqtcRscXY",(0xb6),4)) .. (Le[7]("GWtRXfXR",(0xb6),4))));
else
MirageStatusSeaStackParagraph:SetDesc(((Le[7]("RRzXstbVYc",(0x77),1)) .. (Le[7]("fcteDVsRzA",(0x77),1)) .. (Le[7]("RstfzYWctW",(0x77),1)) .. (Le[7]("tGDRzefWYG",(0x77),1)) .. (Le[7]("zXzs",(0x77),1))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("qeRXWGGzXfYRAtzbXeecqqcsqtbR",(0x32),3))))then
KitsuneStatusSeaStackParagraph:SetDesc(((Le[7]("DAcDGDtR",(0x3d),2)) .. (Le[7]("WzGtcRtV",(0x3d),2)) .. (Le[7]("zVfDzfXq",(0x3d),2)) .. (Le[7]("qbGRftcq",(0x3d),2)) .. (Le[7]("Gtcfte",(0x3d),2))));
else
KitsuneStatusSeaStackParagraph:SetDesc(((Le[7]("YYYAYcqGzXDfAYqY",(0xaa),1)) .. (Le[7]("fXDXfWRXDzsGAAVb",(0xaa),1)) .. (Le[7]("YzYzWGfbRfRb",(0xaa),1))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("bqVReGVWAeAGWVRe",(0xb2),4)) .. (Le[7]("VtVseWebebAAAeAW",(0xb2),4))))then
FrozenStatusSeaStackParagraph:SetDesc(((Le[7]("RAstsWVWDtsXtcWY",(0xc4),5)) .. (Le[7]("fAsYDRzzzbDXsYfz",(0xc4),5))));
else
FrozenStatusSeaStackParagraph:SetDesc(((Le[7]("WqtcfqARYXfezq",(0xd5),5)) .. (Le[7]("WbzttbYztYsRYb",(0xd5),5)) .. (Le[7]("fAtqYYfGtA",(0xd5),5))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("WzYcWVWAWY",(0xb),4)) .. (Le[7]("RfYqYYYfWY",(0xb),4)) .. (Le[7]("YfzVtqYWWb",(0xb),4)) .. (Le[7]("YsYAWe",(0xb),4))))then
PrehistoricStatusSeaStackParagraph:SetDesc(((Le[7]("YqsWqbbG",(0x7e),4)) .. (Le[7]("RWqAsGYf",(0x7e),4)) .. (Le[7]("tGtAYezt",(0x7e),4)) .. (Le[7]("sXYGqVqG",(0x7e),4))));
else
PrehistoricStatusSeaStackParagraph:SetDesc(((Le[7]("qVqtVYGRzDAbYRGsXDDA",(0x53),6)) .. (Le[7]("sfsteVGAGVbqXfXbDY",(0x53),6))));
end
end
end);
end);
PrehistoricStatusSeaStackParagraph=orTAr.SeaStackTab:Paragraph({
Title=((Le[7]("cDXqtGqDXWsecccRzfXtAsqz",(0x2),2))),
Desc=((Le[7]("WXRttX",(0xc8),3)))
});
AutoSummonPrehistoricIslandToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("YVYtsYWRRDqbftfAcqzqtfXW",(0xa1),6))),
Desc=((Le[7]("YGWfGWWfsbXVtbqeeqzGGAAf",(0x74),6))),
Value=_G.Settings.SeaStack[((Le[7]("qDsWzDztqqqAeR",(0x57),4)) .. (Le[7]("qWssqqqcqAqGqe",(0x57),4)) .. (Le[7]("sfsszfqbVzcWqA",(0x57),4)) .. (Le[7]("szzzzbqA",(0x57),4)))],
Callback=function(VBm)
_G.Settings.SeaStack[((Le[7]("DeYsseRsYVYtWVWXtf",(0xc9),2)) .. (Le[7]("RVReRXRtRzYbWDfqfY",(0xc9),2)) .. (Le[7]("YGRsWcYsYstzqz",(0xc9),2)))]=VBm;
StopTween(_G.Settings.SeaStack[((Le[7]("fYzXcYsXsRzczRzDcG",(0x84),2)) .. (Le[7]("tRtYtDscsVsfztqeqz",(0x84),2)) .. (Le[7]("sAsXzbzXzXcVeV",(0x84),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.SeaStack[((Le[7]("sefAttfqfe",(0xa3),5)) .. (Le[7]("tDRXsqtzfz",(0xa3),5)) .. (Le[7]("tstYfXtRfe",(0xa3),5)) .. (Le[7]("fVtYtXDtsX",(0xa3),5)) .. (Le[7]("fetztGfXfs",(0xa3),5)))]and World3 then
if not(game:GetService(((Le[7]("qbGqGRGGGecVcVcsVt",(0x54),2))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("AAVtbbAWAcDqDcWsstDctffbst",(0xbd),1)))])then
local EZt=CFrame.new(-(16927.451171875+0x0),(9.0863618850708+0x0),(433.8642883300781+0x0));
if(EZt.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x824-0x54)then
BTP(EZt);
else
BuyBoat=TweenPlayer(EZt);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708*1.0),(433.8642883300781+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x10e-0x104)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Le[7]("czGeGXXYcqez",(0x75),1)) .. (Le[7]("GfqVqAXcGYVD",(0x75),1)) .. (Le[7]("GcqcqcXGcf",(0x75),1))))).Remotes.CommF_:InvokeServer(((Le[7]("AYetRzYXXcRVfe",(0x1e),3))),_G.Settings
.SeaEvent[((Le[7]("AebzbDYfteRDRsRAYsWXWXfGtY",(0xcb),2)))]);
wait((0x1d5-0x1d4));
end
elseif(game:GetService(((Le[7]("WGDfRcWAYRYbWeWcYW",(0x8b),5))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("GsceezVXbYbDRYRAfeRYYVtzfe",(0xa5),1)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("sRDzbeqWVGGbbfGG",(0x6a),3))))).Sit==((not(0x0==0x0)))then
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
local qM7=TweenPlayer(((game:GetService(((Le[7]("RcbzDGDtDYRcYAYRYf",(0xe5),4))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Le[7]("bfGRGeRXDRGRAeVqstzRVeqGGs",(0xd4),3)))])).VehicleSeat
.CFrame*CFrame.new((0x133-0x133),(0xe1-0xe0),(0xbb-0xbb)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("YWYtYsWAfYfefVzD",(0xb8),2))))).Sit==((not(0x1==0x0)))then
TweenBoatPrehistoric=TweenBoat(
CFrame.new(-(148073.359*1.0),(8.99999523+0x0),(7721.05078*1.0),-(0.0825930536+0x1-0x1),-(0.00000154416148+0x0),
(0.996583343+0x0),-(0.000018696026*1.0),(0x2d2-0x2d1),-(3.91858095e-13*1.0),-(0.996583343*1.0),
-(0.0000186321486*1.0),-(0.0825930536+0x1-0x1)));
end
until not _G.Settings.SeaStack[((Le[7]("GGcGDtzRXefqbs",(0xb4),3)) .. (Le[7]("eVzqstYRWeWqVs",(0xb4),3)) .. (Le[7]("cVeXbRGRbeWqWt",(0xb4),3)) .. (Le[7]("ARqeDGDt",(0xb4),3)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("GAzRYYzfXzqGXXAVcV",(0xde),3)) .. (Le[7]("bbsRzWqtRsGXAbbeWb",(0xde),3))));
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
end
end
end);
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0x2154) end
TweenToPrehistoricIslandToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("tsDWRVtDYsYYfqYcRGzDRtWczXYcYG",(0x61),5))),
Desc=((Le[7]("XAqbWGtAXAWGqbqeXGqbRAXG",(0x50),3))),
Value=_G.Settings.SeaStack[((Le[7]("fbYRfqfefGGV",(0x17),4)) .. (Le[7]("fbWGqetYWtfz",(0x17),4)) .. (Le[7]("WXWbWcWAfqfc",(0x17),4)) .. (Le[7]("WcWtqesGWffD",(0x17),4)) .. (Le[7]("WYWcfG",(0x17),4)))],
Callback=function(_Hh0od)
_G.Settings.SeaStack[((Le[7]("eecYDGDGDYYeDW",(0xc0),6)) .. (Le[7]("AYbcbDDsbeVsYA",(0xc0),6)) .. (Le[7]("cGAtbfDsRVYcYY",(0xc0),6)) .. (Le[7]("AsDGbtRGYGDq",(0xc0),6)))]=_Hh0od;
StopTween(_G.Settings.SeaStack[((Le[7]("XVstztqVzRcX",(0x81),2)) .. (Le[7]("szsRGcVRqGcX",(0x81),2)) .. (Le[7]("scsfsszAqbqz",(0x81),2)) .. (Le[7]("sDsDGRVRqtqs",(0x81),2)) .. (Le[7]("qeqcGA",(0x81),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
if _G.Settings.SeaStack[((Le[7]("VczWqWGcqbXG",(0x73),2)) .. (Le[7]("ztzbcqebqzXG",(0x73),2)) .. (Le[7]("zqzYzfqVGeGt",(0x73),2)) .. (Le[7]("zAzAcbebGWGf",(0x73),2)) .. (Le[7]("GXGqcV",(0x73),2)))]then
pcall(function()
if(game:GetService(((Le[7]("YfWeWsWAWYfRfRtXzc",(0xaf),2)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("tXtWsGzbts",(0x69),6)) .. (Le[7]("tXsesWzRqG",(0x69),6)) .. (Le[7]("tAsAfeYezG",(0x69),6)) .. (Le[7]("sqzXsz",(0x69),6))))then
TweenPlayer(((game:GetService(((Le[7]("sYRGDVbYezseGRtzAG",(0xeb),3)))))._WorldOrigin.Locations:FindFirstChild(
((Le[7]("qDGRcGcWceVs",(0x5a),2)) .. (Le[7]("eWGzcqGscDcY",(0x5a),2)) .. (Le[7]("GbGVcDcVcVee",(0x5a),2))))).CFrame);
end
end);
end
end
end);
AutoKillLavaGolemToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("bYffRbDcsAWVRYqV",(0xdb),6)) .. (Le[7]("fcRGbqtzWfWbzRRf",(0xdb),6)) .. (Le[7]("DAAztAYcDGzqfVft",(0xdb),6))),
Value=_G.Settings.SeaStack[((Le[7]("cWsAstzbGfVsqAqDqsVR",(0x6e),2)) .. (Le[7]("tsststzGcqVsGVqAccXs",(0x6e),2)))],
Callback=function(JRcq)
_G.Settings.SeaStack[((Le[7]("bzVVeqbDcYWARR",(0xb4),1)) .. (Le[7]("ecetqVeWAWDWRG",(0xb4),1)) .. (Le[7]("GsbAVWbWAzRq",(0xb4),1)))]=JRcq;
StopTween(_G.Settings.SeaStack[((Le[7]("zXfYsGtVsRbYAesRRszq",(0x1b),3)) .. (Le[7]("cbeYsGWVcRbYDefRtzcq",(0x1b),3)))]);
(getgenv()).SaveSetting();
end
});
if(((3990*535+4)%40)>=0x28)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.DragonDojo[((Le[7]("YWbfDcDfsqWYYG",(0xe8),4)) .. (Le[7]("DqDetAYzRzDzYR",(0xe8),4)) .. (Le[7]("ffYYDbDzRWRD",(0xe8),4)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("cbXqXRXGXeVVVVVsAt",(0x34),2))))).Enemies:FindFirstChild(((Le[7]("WGRetRDtYXXGRRDfeGAb",(0x5c),3))))then
for _dYq2,_inke in pairs((game:GetService(((Le[7]("fVsRqWqbcfcccVeWVs",(0x5f),1))))).Enemies:GetChildren())do
if _inke.Name==((Le[7]("VfRfDfRAtVWADGDbDtDD",(0xfe),5)))then
if _inke:FindFirstChild(((Le[7]("sRczXecWfGXbWfbG",(0xa),3))))and _inke:FindFirstChild(((Le[7]("GAsszWqf",(0x5a),4)) .. (Le[7]("zqzVzzqR",(0x5a),4)) .. (Le[7]("qfzVzRzR",(0x5a),4)) .. (Le[7]("qsqczAzR",(0x5a),4))))and
_inke.Humanoid.Health>((0+0x88)-0x88)then
repeat
(game:GetService(((Le[7]("ftYzWWtWfsfAfbtRsVsb",(0x1b),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.SeaStack[((Le[7]("RtYbWGYWWDWXDetctfzVsfzbqbqRqq",(0x4a),6)))]);
_inke.Humanoid.WalkSpeed=(0x29-0x29);
_inke.HumanoidRootPart.Size=Vector3.new((0x124-0x123),(0x1c-0x1b),(0x344-0x343));
PosMon=_inke.HumanoidRootPart.CFrame;
MonFarm=_inke.Name;
TweenPlayer(_inke.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.DragonDojo[((Le[7]("seDRtseq",(0xbb),3)) .. (Le[7]("teeDXtVA",(0xbb),3)) .. (Le[7]("qeqYDWDc",(0xbb),3)) .. (Le[7]("AbffRzcX",(0xbb),3)) .. (Le[7]("feRDVzWc",(0xbb),3)))]or(not _inke.Parent)or
_inke.Humanoid.Health<=(0x0-0x0);
end
end
end
end
end);
end
end
end);
FrozenStatusSeaStackParagraph=orTAr.SeaStackTab:Paragraph({
Title=((Le[7]("RbbcsqYVfWzRWRtRGesRfDXq",(0xac),6))),
Desc=((Le[7]("qYqGcR",(0x1c),6)))
});
if(((1239*344+2)%71)==0x24)then end
AutoSummonFrozenDimensionToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("teYcDAfcWqDezWRtYDzqYqRV",(0xe6),5))),
Value=_G.Settings.SeaStack[((Le[7]("fssessGWqA",(0x55),1)) .. (Le[7]("zXWqfeqVqA",(0x55),1)) .. (Le[7]("sbzesteAct",(0x55),1)) .. (Le[7]("zVztsAGDGY",(0x55),1)) .. (Le[7]("zVzzst",(0x55),1)))],
Callback=function(_MYqWY)
_G.Settings.SeaStack[((Le[7]("fstDtzsDzRsq",(0x6a),6)) .. (Le[7]("fesXsGstfYYt",(0x6a),6)) .. (Le[7]("fetAtWWzYVzW",(0x6a),6)) .. (Le[7]("tbsGsVzbzW",(0x6a),6)))]=_MYqWY;
StopTween(_G.Settings.SeaStack[((Le[7]("eebAAtRqReRR",(0xfb),5)) .. (Le[7]("cAVebcRcDqRc",(0xfb),5)) .. (Le[7]("ADcXVVRVRbRc",(0xfb),5)) .. (Le[7]("ADbqARRcRV",(0xfb),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[((Le[7]("eXDDRbRYRWRz",(0x7e),5)) .. (Le[7]("cqWWDDRDDsRV",(0x7e),5)) .. (Le[7]("AsttWsRsRRRV",(0x7e),5)) .. (Le[7]("AsDsRXRDRY",(0x7e),5)))]and World3 then
if not(game:GetService(((Le[7]("WWfcfRsGstsszsqVze",(0x59),6))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("XGcVcccsXecRXtVXDfAzVbeYVf",(0x80),4)))])then
local p8OW=CFrame.new(-(16927.451171875*1.0),(9.0863618850708+0x0),(433.8642883300781+0x1-0x1));
if(p8OW.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x4650-0x3e80)then
BTP(p8OW);
else
BuyBoat=TweenPlayer(p8OW);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708+0x0),(433.8642883300781+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((10+0x2d5)-0x2d5)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Le[7]("YbWAfcfzftfX",(0x86),6)) .. (Le[7]("WDYqWYfVtftc",(0x86),6)) .. (Le[7]("WcWtfqtYsq",(0x86),6))))).Remotes.CommF_:InvokeServer(((Le[7]("GDXDXRbGVRbDbD",(0x98),1))),_G.Settings
.SeaEvent[((Le[7]("VeXWeccsGeAcAfDVbfDbRbRRRq",(0xba),6)))]);
wait((0x361-0x360));
end
elseif(game:GetService(((Le[7]("VReqebAzbWbfDfRcDX",(0xcb),6))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("GRcccDcVetVzeteGGcAtVXVDec",(0xd9),5)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("tGtcqbbDetcszctA",(0xad),3))))).Sit==(((1+1)==0x1))then
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
local _W1Kty=TweenPlayer(((game:GetService(((Le[7]("czbRXXzfsAGGeYYeef",(0xd6),3))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Le[7]("eYRRDXDbWAWftsfYDGtAsDGWGR",(0xe9),1)))])).VehicleSeat
.CFrame*CFrame.new((0x0-0x0),(0x1cc-0x1cb),(0x100-0x100)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("qAXscecVcfeqeeet",(0x57),5))))).Sit==((not(0x1==0x0)))then
TweenBoatFrozen=TweenBoat(CFrame.new(-(148073.359*1.0),(8.99999523*1.0),(7721.05078*1.0),-(0.0825930536+0x1-0x1),
-(0.00000154416148+0x1-0x1),(0.996583343*1.0),-(0.000018696026+0x1-0x1),(0x10-0xf),-(3.91858095e-13+0x0),
-(0.996583343*1.0),-(0.0000186321486+0x1-0x1),-(0.0825930536*1.0)));
end
until not _G.Settings.SeaStack[((Le[7]("bRecVRVfbG",(0x69),5)) .. (Le[7]("VVqbAceXbG",(0x69),5)) .. (Le[7]("eqVcVYqGeY",(0x69),5)) .. (Le[7]("VXVYVGVzAt",(0x69),5)) .. (Le[7]("VXVDVY",(0x69),5)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("YqWqYcWVWDsW",(0xc7),2)) .. (Le[7]("YqWqYzWYsAGG",(0xc7),2)) .. (Le[7]("YsWVfGWs",(0xc7),2))));
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
end
end
end);
end
end);
TweenToFrozenDimensionToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("GAVXAVcqDsRcXqRAAzVcYADGeGDRYe",(0xf6),4))),
Value=_G.Settings.SeaStack[((Le[7]("RebbDsRXDzscWX",(0xe5),4)) .. (Le[7]("bYfsYtDADsDDYc",(0xe5),4)) .. (Le[7]("bWfsYzDzRqRtRR",(0xe5),4)) .. (Le[7]("bADeDVDY",(0xe5),4)))],
Callback=function(n1c)
_G.Settings.SeaStack[((Le[7]("sYfAfGzcsVetcVqfbA",(0x34),1)) .. (Le[7]("zDfXfWstszGXeqcbXz",(0x34),1)) .. (Le[7]("tXtVfYsVsXGcGs",(0x34),1)))]=n1c;
StopTween(_G.Settings.SeaStack[((Le[7]("eqVseYXbGYbcAqXeDfDfReWqRA",(0xb5),6)) .. (Le[7]("VtebeYAtbGbGDcDbAWeqYbYb",(0xb5),6)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x1707) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[((Le[7]("WzYRWVYGtRDYfRzzYXXqGWXXXe",(0x7),1)) .. (Le[7]("DsWqzGDqtsfbzDzszqGzqAXc",(0x7),1)))]then
pcall(function()
repeat
wait();
TweenPlayer(
((game:GetService(((Le[7]("VceGYfqYebqecGYztR",(0x53),3)))))._WorldOrigin.Locations:FindFirstChild(((Le[7]("zttffsss",(0x37),1)) .. (Le[7]("tsfqDGtq",(0x37),1)) .. (Le[7]("tcfXfVzY",(0x37),1)) .. (Le[7]("fDfbfszY",(0x37),1))))).CFrame);
until not _G.Settings.SeaStack[((Le[7]("WARDYzWVWqqXtVWsGc",(0x6),4)) .. (Le[7]("fVRtYeRzWRWeqDsRfR",(0x6),4)) .. (Le[7]("RtYYYAYAWeWVWY",(0x6),4)))];
end);
end
end
end);
if Le[6](Le[10][3])~=3391097834 then error(0xbf95) end
BribeLeviathanStatusParagraph=orTAr.SeaStackTab:Paragraph({
Title=((Le[7]("YeWeRXtqDzDefWWADsfGRtWszYRDWR",(0xde),5))),
Desc=((Le[7]("eq",(0x92),1)))
});
if(((1102*1476+1)%92)>=0x5c)then end
BribeLeviathanButton=orTAr.SeaStackTab:Button({
Title=((Le[7]("eqzfVsWqetYzcAczffeeXXttfeAcRY",(0xeb),3))),
Callback=function()
local naUM=(game:GetService(((Le[7]("VDbcAVbtAbAD",(0x71),5)) .. (Le[7]("bWAXbGbeetbz",(0x71),5)) .. (Le[7]("beAebebAAW",(0x71),5))))).Remotes.CommF_:InvokeServer(((Le[7]("RAYYYYYeWzWsWDtqzqtVsVsXqz",(0xa0),2))),((Le[7]("cY",(0x58),4))));
BribeLeviathanStatusParagraph:SetDesc(naUM);
end
});
KitsuneStatusSeaStackParagraph=orTAr.SeaStackTab:Paragraph({
Title=((Le[7]("sbqzWtzYGftccVGVsDGfeqzWeRAeGq",(0x1),2))),
Desc=((Le[7]("XYVDGW",(0x7e),1)))
});
AutoSummonKitsuneIslandToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("VAYGDReeYWYqAcfXfXbGtcYYDcWYtA",(0x27),4))),
Value=_G.Settings.SeaStack[((Le[7]("ebXYVbVfVzeeYD",(0xa6),4)) .. (Le[7]("ezVAVqVAVReeAX",(0xa6),4)) .. (Le[7]("DYAAVGVteteeAV",(0xa6),4)))],
Callback=function(yP9)
_G.Settings.SeaStack[((Le[7]("WzWfstzYVYXW",(0xf1),3)) .. (Le[7]("qsbtbfWYYRqf",(0xf1),3)) .. (Le[7]("RzbtYzcsVWsD",(0xf1),3)) .. (Le[7]("AYzWGD",(0xf1),3)))]=yP9;
StopTween(_G.Settings.SeaStack[((Le[7]("tqqXqVXGcqcfGeAXbcbYbc",(0x6f),1)) .. (Le[7]("zAGDqfbfqAXGeRVRbeAY",(0x6f),1)))]);
(getgenv()).SaveSetting();
end
});
TweenToKitsuneIslandToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("zGGsXzzWAR",(0xd1),4)) .. (Le[7]("eVzceDXGqc",(0xd1),4)) .. (Le[7]("VYVYzDeRXG",(0xd1),4)) .. (Le[7]("zqcDVV",(0xd1),4))),
Value=_G.Settings.SeaStack[((Le[7]("qAXcetVsbqXGeqRDfYRAWRWb",(0xa0),1)) .. (Le[7]("cGXqeAVsXseDbbRWDWWXWV",(0xa0),1)))],
Callback=function(s5BXr)
_G.Settings.SeaStack[((Le[7]("DDRDRzRVWs",(0xe6),2)) .. (Le[7]("YWttReWbzc",(0xe6),2)) .. (Le[7]("DDDDRGRbYR",(0xe6),2)) .. (Le[7]("DYDYWWsWYt",(0xe6),2)) .. (Le[7]("YqRtWG",(0xe6),2)))]=s5BXr;
StopTween(_G.Settings.SeaStack[((Le[7]("ctDVDVDtYDDs",(0xbd),6)) .. (Le[7]("DGbzAYVDYqDs",(0xbd),6)) .. (Le[7]("eAXADVRAYAYt",(0xbd),6)) .. (Le[7]("bYDtDRRtYt",(0xbd),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaStack[((Le[7]("VDbDAbRqDAzW",(0xd6),1)) .. (Le[7]("VDAqccWsDGYz",(0xd6),1)) .. (Le[7]("AzbYAfRqfDRc",(0xd6),1)) .. (Le[7]("AzAXAXRWDf",(0xd6),1)))]and World3 then
if(game:GetService(((Le[7]("WfYRYWWbWVWftqtXtA",(0xf),4))))).Map:FindFirstChild(((Le[7]("XRGRARXRVDAWcRGRcDfDXDARfW",(0x80),3))))then
TweenPlayer(game.Workspace.Map.KitsuneIsland.ShrineActive.NeonShrinePart.CFrame*CFrame.new((0x2f2-0x2f2),(0xfe-0xfe),(0x6*0x1+0x4)));
end
end
end
end);
if(((1027*1952+5)%88)==0x17)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.SeaStack[((Le[7]("sWfqtzfcfXfbDAsDfRsRsR",(0xa2),5)) .. (Le[7]("fttWtbDzsetYfYfcfszR",(0xa2),5)))]and World3 then
if not(game:GetService(((Le[7]("sWzczRGGGtGscsXVce",(0x29),6))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("RqDXDGDtRVDDRfYcsWfsYAWRYW",(0xdf),4)))])then
local _Gwo=CFrame.new(-(16927.451171875*1.0),(9.0863618850708*1.0),(433.8642883300781+0x0));
if(_Gwo.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
((2000+0x1e1)-0x1e1)then
BTP(_Gwo);
else
BuyBoatKitsune=TweenPlayer(_Gwo);
end
if((CFrame.new((-(16927.451171875+0x1-0x1)),(9.0863618850708*1.0),(433.8642883300781+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x4*0x2+0x2)then
if BuyBoatKitsune then
BuyBoatKitsune:Stop();
end
(game:GetService(((Le[7]("YDRYRVRt",(0xf6),4)) .. (Le[7]("RGRfYXRe",(0xf6),4)) .. (Le[7]("ReRWWGRe",(0xf6),4)) .. (Le[7]("DWDtYXYc",(0xf6),4)) .. (Le[7]("Re",(0xf6),4))))).Remotes.CommF_:InvokeServer(((Le[7]("RqAcAXRzbbDYbf",(0xce),4))),_G.Settings
.SeaEvent[((Le[7]("cXqDqAqcqbGeXWXzbDGbXtcsXD",(0x46),5)))]);
wait(((1+0x1bf)-0x1bf));
end
elseif(game:GetService(((Le[7]("fDqGfAAsXectGXXWGX",(0x99),3))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Le[7]("XbqVXcXsXWcGXbcWAfqWcRccXV",(0xcc),5)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("bbVzefAtAeARbVbs",(0xbb),4))))).Sit==((0x0==0x1))then
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
local _yci=TweenPlayer(((game:GetService(((Le[7]("YRWcWWWXWbfAfAtqsz",(0xb2),2))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Le[7]("sztftYtAtXtRfzfXDVsXzGzYsf",(0xa0),5)))])).VehicleSeat
.CFrame*CFrame.new((0xcd-0xcd),(0x19-0x18),(0x263-0x263)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Le[7]("qfXVeXeYeAeYeWVW",(0x5c),5))))).Sit==((not(0x1==0x0)))then
TweenBoatKitsune=TweenBoat(CFrame.new(-(44541.7617+0x1-0x1),(30.0003204+0x1-0x1),-(1244.8584+0x0),-(0.0844199061+0x1-0x1),
-(0.00553312758*1.0),(0.9964149+0x1-0x1),-(0.0654025897+0x1-0x1),(0.997858942*1.0),(2.02319411e-10*1.0),
-(0.99428153+0x0),-(0.0651681125+0x1-0x1),-(0.0846010372*1.0)));
end
until not _G.Settings.SeaStack[((Le[7]("YGYWWcWWffWX",(0x97),6)) .. (Le[7]("YDYzWRWbYcDq",(0x97),6)) .. (Le[7]("RzYzDsAsWffs",(0x97),6)) .. (Le[7]("WcfefG",(0x97),6)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("fWfDtftDtDqRXRzWzRzRqcqDGYXz",(0x6e),2))));
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
end
end
end);
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0x44a5) end
AutoCollectAzureEmberToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("tRRsRcYWssXeXYfteV",(0x25),3)) .. (Le[7]("WRRzDcRWesGezDqfVV",(0x25),3))),
Value=_G.Settings.SeaStack[((Le[7]("sztstffYDc",(0x27),5)) .. (Le[7]("stfVfVfRfb",(0x27),5)) .. (Le[7]("fttzDDsVtD",(0x27),5)) .. (Le[7]("tWtRftDesb",(0x27),5)) .. (Le[7]("fXfRfttb",(0x27),5)))],
Callback=function(y23O)
_G.Settings.SeaStack[((Le[7]("VtXDqtzWcYcY",(0xc1),3)) .. (Le[7]("XsqfYtbYWWfD",(0xc1),3)) .. (Le[7]("czGtYfGWARXf",(0xc1),3)) .. (Le[7]("esAfttAYcRXf",(0xc1),3)))]=y23O;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[((Le[7]("bfqqAbsYsGtVcRGYseVResGq",(0xfb),3)) .. (Le[7]("GfAqGbzYbXcqVWXzVVYRGtqA",(0xfb),3)))]and World3 then
pcall(function()
if(game:GetService(((Le[7]("cRfRARzDVDVReDqRqY",(0x80),3))))):FindFirstChild(((Le[7]("ADXYXzebeYeYAcADRq",(0xa5),4)) .. (Le[7]("czXRVGeXbDeeAeAbez",(0xa5),4))))then
TweenPlayer(
(((game:GetService(((Le[7]("csWGDqYcDXbezeGbDe",(0xf),3))))):WaitForChild(((Le[7]("AzDbbtRGRsYVYeRtfVfqfAtYWW",(0x81),6))))):FindFirstChild(((Le[7]("GqYAWttq",(0x2a),3))))).CFrame);
end
end);
end
end
end);
if(((2915*4047+3)%14)>=0xe)then end
SetAzureEmberSlider=orTAr.SeaStackTab:Slider({
Title=((Le[7]("VAqeGAVc",(0xa7),5)) .. (Le[7]("GXqeVzcV",(0xa7),5)) .. (Le[7]("qeVfcfGe",(0xa7),5)) .. (Le[7]("VDXsGDVf",(0xa7),5)) .. (Le[7]("cRcV",(0xa7),5))),
Step=(0x366-0x365),
Value={
Min=(0x13-0x12),
Max=(0xd*0x1+0xc),
Default=_G.Settings.SeaStack[((Le[7]("stsqtAczGXtzsRzGqXVtctqYGYGfGV",(0x3c),4)))]
},
Callback=function(jzuC)
_G.Settings.SeaStack[((Le[7]("eeARbXAzRsfYDfDADYDfffzVYbWttA",(0xcf),2)))]=jzuC;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x3dcc) end
AutoTradeAzureEmberToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("YbeXReWzAe",(0xab),2)) .. (Le[7]("VWRVDeAcYe",(0xab),2)) .. (Le[7]("DAWbeDWXWe",(0xab),2)) .. (Le[7]("DzfcAA",(0xab),2))),
Value=_G.Settings.SeaStack[((Le[7]("qWAXbGbWeq",(0xe8),6)) .. (Le[7]("eqeDesbDAX",(0xe8),6)) .. (Le[7]("etARbbVbcz",(0xe8),6)) .. (Le[7]("VtAGVccAbV",(0xe8),6)) .. (Le[7]("bDbV",(0xe8),6)))],
Callback=function(kmMN)
_G.Settings.SeaStack[((Le[7]("YRzbzzqeGzqYtzXbVeVzcV",(0x14),6)) .. (Le[7]("zWzbztGGzctAcVXYVAeVcV",(0x14),6)))]=kmMN;
(getgenv()).SaveSetting();
end
});
function GetCountMaterials(nCsJ)
if Le[6](Le[10][2])~=2028994907 then error(0xfd9d) end
local eJf=(game:GetService(((Le[7]("eDzqbAXzcVRtqXzWbX",(0xa9),3)) .. (Le[7]("sGGAGzReYtVXRDGq",(0xa9),3))))).Remotes.CommF_:InvokeServer(((Le[7]("qbXAXcbqVcARbbAWDfDVYfYD",(0x92),1))));
for _lhbGV,_MXo in pairs(eJf)do
if _MXo.Name==nCsJ then
return _MXo.Count;
end
end
end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaStack[((Le[7]("WWDcDqRsfs",(0x1),5)) .. (Le[7]("YsDeReReDW",(0x1),5)) .. (Le[7]("tYWADsDVRf",(0x1),5)) .. (Le[7]("RztbWGRfDf",(0x1),5)) .. (Le[7]("RzDe",(0x1),5)))]and World3 then
pcall(function()
local SRH=GetCountMaterials(((Le[7]("GzcGctcbXbAzqRcVcVcAXc",(0x4f),5))));
if SRH>=_G.Settings.SeaStack[((Le[7]("RRDfDctWWzDWReRtYzzRtRWAfAfDfq",(0xe8),4)))]then
((game:GetService(((Le[7]("WGfRWzfYtRsezczqsA",(0x63),6)) .. (Le[7]("WYfefDscsDzAtszD",(0x63),6))))).Modules.Net:FindFirstChild(((Le[7]("GDqXzqGqce",(0x24),6)) .. (Le[7]("GVcAXAXtVb",(0x24),6)) .. (Le[7]("cVcfccXscA",(0x24),6)) .. (Le[7]("cDGRXXGYXD",(0x24),6))))):InvokeServer();
(game:GetService(((Le[7]("DqYYWfYeYz",(0x15),5)) .. (Le[7]("WGYsWDYfYc",(0x15),5)) .. (Le[7]("DGWWYXWWYb",(0x15),5)) .. (Le[7]("WeYY",(0x15),5))))).Remotes.CommF_:InvokeServer(((Le[7]("sWWbDVfGfzRD",(0xd3),3)) .. (Le[7]("eYYbYefGAfbY",(0xd3),3)) .. (Le[7]("bbYeYGefbY",(0xd3),3))));
end
end);
end
end
end);
MirageStatusSeaStackParagraph=orTAr.SeaStackTab:Paragraph({
Title=((Le[7]("sbfcXqzVGWVRqRcRAeXYVzDqezAARW",(0x41),6))),
Desc=((Le[7]("RDWfYz",(0xe2),4)))
});
TweenToMirageIslandToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("AcceqARAsq",(0x51),3)) .. (Le[7]("XVDqbVtXWA",(0x51),3)) .. (Le[7]("bGAqecsAXe",(0x51),3)) .. (Le[7]("WebAzq",(0x51),3))),
Value=_G.Settings.SeaStack[((Le[7]("qfccXbcYccARGccf",(0xd2),5)) .. (Le[7]("bDGDXWXtctcscXAX",(0xd2),5)) .. (Le[7]("GGcAXscsccct",(0xd2),5)))],
Callback=function(cyy)
_G.Settings.SeaStack[((Le[7]("eXDtDDDeWtsAstfX",(0xeb),1)) .. (Le[7]("cbWbDVRcWcYGtfDf",(0xeb),1)) .. (Le[7]("VsDRDGDGWtYc",(0xeb),1)))]=cyy;
StopTween(_G.Settings.SeaStack[((Le[7]("qDcWezGbXRbVctXtVVXRAX",(0x41),2)) .. (Le[7]("qtqYGsGYGYVWbWXtVcVzVe",(0x41),2)))]);
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xf062) end
function GetHighestPoint()
if Le[6](Le[10][4])~=1624958794 then error(0xc496) end
for _HFQy,QCLW in pairs((game:GetService(((Le[7]("VtXYXfVDVeVtAGAVAb",(0xa0),4))))).Map.MysticIsland:GetDescendants())do
if QCLW:IsA(((Le[7]("AGVsVeeebcAAeYet",(0xaa),4))))then
if QCLW.MeshId==((Le[7]("RVDGRDWfYRYVWGYeYbYzzcsY",(0x8b),5)) .. (Le[7]("fRtetbsRszsbsbsAzRzczs",(0x8b),5)))then
return QCLW;
end
end
end
end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Le[7]("qcqtzetAcsGfzGVDVDeGAfec",(0xf9),6)) .. (Le[7]("qRGVGbXGXGGszYebezeYAA",(0xf9),6)))]then
if(game:GetService(((Le[7]("AzVVAfbYbbDbDWWsWe",(0xba),1))))).Map:FindFirstChild(((Le[7]("DzDfYqRfRfftWYWWWbWzfqzX",(0xb8),2))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x225-0x225),(211.88*1.0),((0+0x2a3)-0x2a3)));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Le[7]("ftttsVtRqX",(0xa1),2)) .. (Le[7]("sscctYzfXb",(0xa1),2)) .. (Le[7]("tAtWsDtsss",(0xa1),2)) .. (Le[7]("tYtAtAqbXb",(0xa1),2)) .. (Le[7]("sfsR",(0xa1),2)))]then
if(game:GetService(((Le[7]("bzVYeqbVAzARbbbqbe",(0xea),5))))).Map:FindFirstChild(((Le[7]("cAXRXeVReRXDeWAYbsDARebc",(0xd2),6))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x0-0x0),(211.88+0x0),(0x2ea-0x2ea)));
end
end
end
end);
end);
if Le[6](Le[10][1])~=1352694202 then error(0x242d) end
SeaBeastSeaStackSection=orTAr.SeaStackTab:Section({
Title=((Le[7]("GcVDVWccDbeV",(0xf4),4))),
TextXAlignment=((Le[7]("eVbqbVbW",(0xf2),5)))
});
if(((3711*3368+3)%23)==0x13)then end
AutoAttackSeaBeastsToggle=orTAr.SeaStackTab:Toggle({
Title=((Le[7]("DGftRbzR",(0x88),3)) .. (Le[7]("RAqRAetz",(0x88),3)) .. (Le[7]("AVGzWGff",(0x88),3)) .. (Le[7]("DGGfWVGR",(0x88),3)) .. (Le[7]("XVcz",(0x88),3))),
Value=_G.Settings.SeaStack[((Le[7]("WbDDDsRDsftqYcYbWzfcWz",(0xf4),4)) .. (Le[7]("tDYYRtYAYYYfWeYDYfWc",(0xf4),4)))],
Callback=function(_yNY)
_G.Settings.SeaStack[((Le[7]("csWbtzsGGAtftG",(0x3a),3)) .. (Le[7]("XzRAtzYGAbRtDc",(0x3a),3)) .. (Le[7]("essVsYqGqbYttX",(0x3a),3)))]=_yNY;
StopTween(_G.Settings.SeaStack[((Le[7]("WXWVWWtbsqWARszAqVqssX",(0x55),6)) .. (Le[7]("fVfstAfttYsqsDzesffc",(0x55),6)))]);
(getgenv()).SaveSetting();
end
});
if(((3039*1930+5)%43)>=0x2b)then end
spawn(function()
pcall(function()
while wait()do
if _G.Settings.SeaStack[((Le[7]("bbefADAqcc",(0xbc),1)) .. (Le[7]("bbetADAsAG",(0xbc),1)) .. (Le[7]("etqRVzAYAX",(0xbc),1)) .. (Le[7]("eVVfbtbfbA",(0xbc),1)) .. (Le[7]("Ve",(0xbc),1)))]and(World2 or World3)then
if(game:GetService(((Le[7]("qcqWGVqfGqGzGzcRVD",(0x59),2))))):FindFirstChild(((Le[7]("YtYqYRftYzWDYWYzWe",(0xfc),4))))then
for QZTna,_hDWUi in pairs((game:GetService(((Le[7]("AteDVAeYeteWVRVAVb",(0x61),5))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((Le[7]("XRVcVXXtVDefbeAGAGDW",(0x1b),2))))).Heartbeat:wait();
CFrameSeaBeast=_hDWUi.HumanoidRootPart.CFrame*CFrame.new(((0+0x250)-0x250),(0x5c*0x2+0x10),(0x6d-0x6d));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x4c6-0x336)then
_G.SeaSkill=(((2-1)==0x1));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
AutoHaki();
Skillaimbot=(((0x1+0x0)==0x1));
AimBotSkillPosition=_hDWUi.HumanoidRootPart.CFrame.Position;
if SBAttacking then
TweenPlayer(CFrameSeaBeast*
CFrame.new(math.random((0x16*0x4+0xc),(0x206-0xda)),(0x960-0x8fc),math.random((0x640-0x5dc),(0x4a0-0x374))));
else
TweenPlayer(CFrameSeaBeast*CFrame.new((0x35d-0x35d),(0x1f*0x3+0x7),(0xb-0xb)));
end
until not _G.Settings.SeaEvent[((Le[7]("tzsGGAtftG",(0x3a),3)) .. (Le[7]("sWqGGAfftG",(0x3a),3)) .. (Le[7]("fWVGAVDRbX",(0x3a),3)) .. (Le[7]("RYcqVbttsX",(0x3a),3)) .. (Le[7]("zc",(0x3a),3)))]or CheckSeaBeast()==((not(0x0==0x0)))or
(not _hDWUi:FindFirstChild(((Le[7]("eectXYVWVXVbecef",(0x99),4)))))or(not _hDWUi:FindFirstChild(((Le[7]("RsYAWtYf",(0x13),5)) .. (Le[7]("WDWfWRYR",(0x13),5)) .. (Le[7]("DVWfWzWR",(0x13),5)) .. (Le[7]("DAWcYcWR",(0x13),5)))))or
_hDWUi.Humanoid.Health<(0x219-0x219)or(not _hDWUi.Parent);
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=((not(0x0==0x0)));
else
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=(((0x1-0x1)==0x2));
end
end
end
end
end
end);
end);
SettingSeaSection=orTAr.SeaSettingsTab:Section({
Title=((Le[7]("YRWXzXeRXtbcDRftcesWssWV",(0x25),3))),
TextXAlignment=((Le[7]("beDYRcWc",(0xfa),2)))
});
LightningToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("fGWcDDzDDDYf",(0x6a),5))),
Value=_G.Settings.SettingSea.Lightning,
Callback=function(_H3Ob)
_G.Settings.SettingSea.Lightning=_H3Ob;
end
});
local kmm=game:GetService(((Le[7]("szzAeGYRzcDYtAqfYAtt",(0x7),3))));
if Le[6](Le[10][2])~=2028994907 then error(0xd967) end
kmm.Heartbeat:Connect(function()
local vWl=game:GetService(((Le[7]("RWRWYbYXWAWsfXsb",(0xc5),2))));
if _G.Settings.SettingSea.Lightning then
vWl.ClockTime=(0x2e8-0x2dc);
end
end);
IncreaseSpeedBoatToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("DszffzYGWtDYzeRDWYGzARVX",(0x87),1))),
Value=_G.Settings.SettingSea[((Le[7]("tesGsGqbqtXYXtcVGVbV",(0x56),1)) .. (Le[7]("sfsYsbGGVDGRcGcqVq",(0x56),1)))],
Callback=function(fnWZ)
_G.Settings.SettingSea[((Le[7]("VtVVeGAbAGbeeR",(0xe7),6)) .. (Le[7]("XsVDeGAeeGcbbe",(0xe7),6)) .. (Le[7]("AqeAAtVRXq",(0xe7),6)))]=fnWZ;
end
});
if Le[6](Le[10][3])~=3391097834 then error(0x95ec) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
local u0fh={};
for _Wsbe,_mI1Y in pairs(game.Workspace.Boats:GetDescendants())do
if _mI1Y:IsA(((Le[7]("zesWzDszqYGYGYcRXGXbXG",(0x1c),6))))then
table.insert(u0fh,_mI1Y);
end
end
if _G.Settings.SettingSea[((Le[7]("teDWqsXVzDAztq",(0xbb),3)) .. (Le[7]("sqtYVssesYDWGc",(0xbb),3)) .. (Le[7]("GsVeRDDsbG",(0xbb),3)))]then
for cmVpE,pcYaz in pairs(u0fh)do
pcYaz.MaxSpeed=(0x3d*0x2+0xe4);
end
else
for _UIWcO,IE0e in pairs(u0fh)do
IE0e.MaxSpeed=(0x18*0x2+0x66);
end
end
end);
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0x3e11) end
NoClipRockToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("bcftteWqtY",(0x5b),3)) .. (Le[7]("eADRfecbsz",(0x5b),3)) .. (Le[7]("XXWRRqtGAt",(0x5b),3)) .. (Le[7]("qbAqfY",(0x5b),3))),
Value=_G.Settings.SettingSea[((Le[7]("RsYcsYDVYDYDfsRWsYtYtGfV",(0x96),5)))],
Callback=function(iuSD)
_G.Settings.SettingSea[((Le[7]("ceXVczeXDfVXeGeeDeYzAbDz",(0x1b),2)))]=iuSD;
end
});
spawn(function()
while wait((0.2+0x0))do
pcall(function()
for _V4E,_BeVn in pairs((game:GetService(((Le[7]("eDVeVbeXeqeDAfAzbc",(0xab),4))))).Boats:GetChildren())do
for gVSZ0,_bnN in pairs((game:GetService(((Le[7]("WDDGRAVsceAtDXRWVX",(0xc9),3))))).Boats[_BeVn.Name]:GetDescendants())do
if _bnN:IsA(((Le[7]("sDzfsXsAcAqDcsXW",(0x48),1))))then
if _G.Settings.SettingSea[((Le[7]("ceAYtXfWWeDbtztVszYARWtc",(0xc9),3)))]or _G.Settings.SeaEvent[((Le[7]("DGYsYeYesADGYztffs",(0x15),5)))]then
_bnN.CanCollide=((not(0x0==0x0)));
else
_bnN.CanCollide=(((0x1+0x0)==0x1));
end
end
end
end
end);
end
end);
if(((3807*3840+3)%40)>=0x28)then end
SettingSeaSection=orTAr.SeaSettingsTab:Section({
Title=((Le[7]("VsqDqVbYqeXG",(0x2a),5))),
TextXAlignment=((Le[7]("XDbRsRRW",(0xa0),3)))
});
UseDevilFruitSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("YczstzsAGA",(0xc5),6)) .. (Le[7]("zXWXWsqztY",(0xc5),6)) .. (Le[7]("DsYGqAfbsq",(0xc5),6)) .. (Le[7]("ttYfGY",(0xc5),6))),
Value=(((2-1)==0x1)),
Callback=function(BkN3)
_G.Settings.SettingSea[((Le[7]("DXYqWestDsYc",(0x93),5)) .. (Le[7]("YqWYWfstDfWe",(0x93),5)) .. (Le[7]("YXWYYVstRRYf",(0x93),5)) .. (Le[7]("WzWzWf",(0x93),5)))]=BkN3;
(getgenv()).SaveSetting();
end
});
UseMeleeSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("RzzeGtzGAYGA",(0xa7),3)) .. (Le[7]("VfDbqtXGqRXA",(0xa7),3)) .. (Le[7]("fsDVstqcGRXA",(0xa7),3))),
Value=((not(0x1==0x0))),
Callback=function(fBW7)
_G.Settings.SettingSea[((Le[7]("DbAeRXtGzfcRtWWRRbsefGbeDzqffD",(0x62),3)))]=fBW7;
(getgenv()).SaveSetting();
end
});
if(((461*2464+3)%77)==0x3a)then end
UseSwordSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("WDsVsbfVGfqtteXAXXsXVVeXzqeYce",(0x98),4))),
Value=(((0x1+0x0)==0x1)),
Callback=function(GxAdC)
_G.Settings.SettingSea[((Le[7]("XVXWVeVYARYXAAezARADRXftDzDDYt",(0xf6),2)))]=GxAdC;
(getgenv()).SaveSetting();
end
});
UseGunSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("teRRYDstAReDqeVDAX",(0xc1),1)) .. (Le[7]("tbDAYbsfbbbqqWeebV",(0xc1),1))),
Value=(((2-1)==0x1)),
Callback=function(RBGn)
_G.Settings.SettingSea[((Le[7]("tWzDstYefeqYGceRceGDGRqGqA",(0x37),5)))]=RBGn;
(getgenv()).SaveSetting();
end
});
DevilFruitSkillSection=orTAr.SeaSettingsTab:Section({
Title=((Le[7]("qAVXVAXcbYVzcDVGVDctVGqc",(0x8e),5))),
TextXAlignment=((Le[7]("ARbtAtDY",(0xcd),1)))
});
if Le[6](Le[10][1])~=1352694202 then error(0x4e5e) end
DevilFruitZSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("WtAGYcVVWXWqeWYYYGbGfGfADe",(0x8d),2))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_RQK)
_G.Settings.SettingSea[((Le[7]("zftqfVfAfqDRsq",(0xa2),5)) .. (Le[7]("fYfqtWtWDfzXDA",(0xa2),5)) .. (Le[7]("sWtstWfXfq",(0xa2),5)))]=_RQK;
(getgenv()).SaveSetting();
end
});
DevilFruitXSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("tcVqqzbtGsXGRAebbqWqbqbWff",(0x11),6))),
Value=((not(0x1==0x0))),
Callback=function(_AZ40F)
_G.Settings.SettingSea[((Le[7]("RqbVADbYbfftYfDeDbRD",(0xd0),4)) .. (Le[7]("AqWRDAfXReDcDRDWRq",(0xd0),4)))]=_AZ40F;
(getgenv()).SaveSetting();
end
});
DevilFruitCSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("DDGeeAzDAbAVqzeseecebebYXR",(0xd9),2))),
Value=((1<2)),
Callback=function(_pbT9J)
_G.Settings.SettingSea[((Le[7]("qseDVAVYbYcRWY",(0xa8),1)) .. (Le[7]("XDVDeRebXAVYtf",(0xa8),1)) .. (Le[7]("GReAeRVzbY",(0xa8),1)))]=_pbT9J;
(getgenv()).SaveSetting();
end
});
if(((3235*3481+3)%39)>=0x27)then end
DevilFruitVSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("tebeWAeDfbfVAzWsWeDetetYRR",(0x79),2))),
Value=_G.Settings.SettingSea[((Le[7]("YRDRDzRGYcteqe",(0xbe),3)) .. (Le[7]("fzssVWVqeXtVAA",(0xbe),3)) .. (Le[7]("DzfGeXXebV",(0xbe),3)))],
Callback=function(t4Q)
_G.Settings.SettingSea[((Le[7]("bWebeXbG",(0xb3),1)) .. (Le[7]("eXGcAXAY",(0xb3),1)) .. (Le[7]("VYeWeGXD",(0xb3),1)) .. (Le[7]("ARGcbAbX",(0xb3),1)) .. (Le[7]("eAesVR",(0xb3),1)))]=t4Q;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x20bb) end
DevilFruitFSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("fbebRDXYYRYAeGYqRbAbWbWfbW",(0x97),2))),
Value=_G.Settings.SettingSea[((Le[7]("VVcDGfcs",(0x84),4)) .. (Le[7]("GfAtVfce",(0x84),4)) .. (Le[7]("GXcVGsbb",(0x84),4)) .. (Le[7]("VcAtXzcf",(0x84),4)) .. (Le[7]("GzcGcA",(0x84),4)))],
Callback=function(FXwi)
_G.Settings.SettingSea[((Le[7]("YWYAWqsXGqfWtefzsbqz",(0xa5),2)) .. (Le[7]("YzWAfqfesVGszzcftz",(0xa5),2)))]=FXwi;
(getgenv()).SaveSetting();
end
});
MeleeSkillSection=orTAr.SeaSettingsTab:Section({
Title=((Le[7]("WstssGYRzztfYqfRfqteWRDY",(0x52),5))),
TextXAlignment=((Le[7]("AqbWVeft",(0xf6),3)))
});
MeleeZSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("cRftqsWqGzGffbGzqDtfGAVezG",(0x21),2))),
Value=(((0x1+0x0)==0x1)),
Callback=function(VIsn)
_G.Settings.SettingSea[((Le[7]("qcszstzRzsVDGXeccVGGGDGYGz",(0x4b),4)))]=VIsn;
(getgenv()).SaveSetting();
end
});
if(((2104*3435+1)%61)>=0x3d)then end
MeleeXSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("XqeDAXcWbRecccVWXseXXWqDsY",(0x93),5))),
Value=(((2-1)==0x1)),
Callback=function(_EYF)
_G.Settings.SettingSea[((Le[7]("qDzezXzzqVVsGWeDcYGbGscqce",(0x51),4)))]=_EYF;
(getgenv()).SaveSetting();
end
});
if(((2851*2351+5)%36)==0x5)then end
MeleeCSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("YqcXzcAqqGGVbRXGeDRVAYVWYz",(0x2e),6))),
Value=(((2-1)==0x1)),
Callback=function(_P3u)
_G.Settings.SettingSea[((Le[7]("VfXRXbVXVDRcbVRfAseWAcAVAR",(0x95),4)))]=_P3u;
(getgenv()).SaveSetting();
end
});
if(((1240*707+3)%25)==0xd)then end
MeleeVSkillToggle=orTAr.SeaSettingsTab:Toggle({
Title=((Le[7]("qcefbReWqXXAbqqXzfDbsGsDGs",(0xe),1))),
Value=((0x0==0x0)),
Callback=function(sGfw2)
_G.Settings.SettingSea[((Le[7]("WeRqRsDYDRfRWqfXWXWAWXWWWD",(0x2),5)))]=sGfw2;
(getgenv()).SaveSetting();
end
});
DoneSkillGun=((not(0x0==0x0)));
if(((2265*1813+4)%80)==0x1e)then end
DoneSkillSword=((2<1));
if Le[6](Le[10][3])~=3391097834 then error(0x3f73) end
DoneSkillFruit=((2<1));
if(((2344*142+5)%80)>=0x50)then end
DoneSkillMelee=(((1+1)==0x1));
spawn(function()
while wait()do
pcall(function()
if _G.SeaSkill then
if _G.Settings.SettingSea[((Le[7]("AzeAARWXRV",(0xc0),4)) .. (Le[7]("ezeXAeAbWD",(0xc0),4)) .. (Le[7]("bsebeRAYAV",(0xc0),4)) .. (Le[7]("YVbAAXAYAf",(0xc0),4)) .. (Le[7]("eD",(0xc0),4)))]and DoneSkillFruit==((0x0==0x1))then
for _XGkt,aoYr in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if aoYr:IsA(((Le[7]("qRXzcfeY",(0x95),1))))then
if aoYr.ToolTip==((Le[7]("ccRDsqVbAtWqtfzcAWbc",(0xa9),3)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(aoYr);
end
end
end
if _G.Settings.SettingSea[((Le[7]("csqcGcqD",(0xc9),5)) .. (Le[7]("qAVbccGX",(0xc9),5)) .. (Le[7]("GzqsGqVG",(0xc9),5)) .. (Le[7]("XqVbXbqY",(0xc9),5)) .. (Le[7]("qXqWqD",(0xc9),5)))]then
(game:service(((Le[7]("ftsbzXqqGcXWcGqReteA",(0x57),1)) .. (Le[7]("sszYffGeqRXWcYceVG",(0x57),1))))):SendKeyEvent(((not(0x1==0x0))),((Le[7]("sf",(0xb6),3))),((2<1)),game);
wait();
(game:service(((Le[7]("RzRGDtRqRV",(0xf1),4)) .. (Le[7]("RVDsWARARR",(0xf1),4)) .. (Le[7]("DqDAWcYXRW",(0xf1),4)) .. (Le[7]("RVRXRYRc",(0xf1),4))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("Gb",(0x87),2))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((Le[7]("XseXeRXAGRAsbVDYDcAY",(0xd1),6)) .. (Le[7]("VYeXeRAVeecWAfXtRY",(0xd1),6)))]then
(game:service(((Le[7]("fttztctYsXzXqt",(0x95),2)) .. (Le[7]("tDzXtXtRsessGY",(0x95),2)) .. (Le[7]("tesRsszWze",(0x95),2))))):SendKeyEvent(((1<2)),((Le[7]("DD",(0x96),5))),((0x0==0x1)),game);
wait();
(game:service(((Le[7]("tzsDGVzDqYztqeqsGsXD",(0x6a),2)) .. (Le[7]("sVzDztqYqVGDXXGXGR",(0x6a),2))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("bR",(0xcd),4))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.SettingSea[((Le[7]("YAWfWVRf",(0x9f),6)) .. (Le[7]("YzDfAzfV",(0x9f),6)) .. (Le[7]("etWYWDft",(0x9f),6)) .. (Le[7]("YDRRAzRW",(0x9f),6)) .. (Le[7]("WcWWfG",(0x9f),6)))]then
(game:service(((Le[7]("bGAXezAcAAbzbR",(0xc3),4)) .. (Le[7]("bsesAGAGAbRXDV",(0xc3),4)) .. (Le[7]("eRAWAYbGAR",(0xc3),4))))):SendKeyEvent(((not(0x1==0x0))),((Le[7]("sW",(0x4f),6))),((not(0x0==0x0))),game);
wait();
(game:service(((Le[7]("esAfbqDWDR",(0xfa),5)) .. (Le[7]("ARARVWRGDf",(0xfa),5)) .. (Le[7]("btbGVzRsRc",(0xfa),5)) .. (Le[7]("ARAcAbDt",(0xfa),5))))):SendKeyEvent(((2<1)),((Le[7]("Re",(0xd4),4))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((Le[7]("YYDsRsDf",(0x7),5)) .. (Le[7]("DcfWYsRb",(0x7),5)) .. (Le[7]("RWDcRffe",(0x7),5)) .. (Le[7]("WDfWWWDs",(0x7),5)) .. (Le[7]("DbDbDV",(0x7),5)))]then
(game:service(((Le[7]("zqzRceqRGWqsGAGzczVR",(0x59),2)) .. (Le[7]("zeqRqsGWGecRVVcVcY",(0x59),2))))):SendKeyEvent(((1<2)),((Le[7]("Gz",(0x2e),6))),((0x0==0x1)),game);
wait();
(game:service(((Le[7]("zAzYzVqt",(0x52),1)) .. (Le[7]("tezcsYXq",(0x52),1)) .. (Le[7]("fssXzXqt",(0x52),1)) .. (Le[7]("stzcsDGD",(0x52),1)) .. (Le[7]("fbzAzV",(0x52),1))))):SendKeyEvent(((0x0==0x1)),((Le[7]("sA",(0x38),4))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.SettingSea[((Le[7]("eYAqbAAseA",(0xe5),6)) .. (Le[7]("ebAfbcVzXc",(0xe5),6)) .. (Le[7]("VGGbVAcRDA",(0xe5),6)) .. (Le[7]("AXAfbcbt",(0xe5),6)))]then
(game:service(((Le[7]("fqqceeqV",(0x9e),3)) .. (Le[7]("GXsXteXA",(0x9e),3)) .. (Le[7]("fqbcfVDb",(0x9e),3)) .. (Le[7]("RGfXteWe",(0x9e),3)) .. (Le[7]("qcReGb",(0x9e),3))))):SendKeyEvent(((0x0==0x0)),((Le[7]("st",(0x50),6))),((0x0==0x1)),game);
wait();
(game:service(((Le[7]("stzVzVsY",(0x63),6)) .. (Le[7]("fcsssfqR",(0x63),6)) .. (Le[7]("stzbzWqc",(0x63),6)) .. (Le[7]("tYzqsfsG",(0x63),6)) .. (Le[7]("zVzqzW",(0x63),6))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("GY",(0x50),5))),(((0x1-0x1)==0x2)),game);
end
DoneSkillFruit=(((0x1+0x0)==0x1));
end
if _G.Settings.SettingSea[((Le[7]("YeRqWXsRzGfYfszqsteWXtqYXtcWeA",(0x2),1)))]and DoneSkillMelee==(((1+1)==0x1))then
for NXCZ,vT82 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if vT82:IsA(((Le[7]("ceqWXDcA",(0x81),1))))then
if vT82.ToolTip==((Le[7]("DbDsDsRfWW",(0xf0),2)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(vT82);
end
end
end
if _G.Settings.SettingSea[((Le[7]("qzGDGscRGYzqXXqceqeRARAWef",(0xe8),6)))]then
(game:service(((Le[7]("tfsszAzeqWGYGVXfGfGz",(0x39),5)) .. (Le[7]("zzzXfRsqGqGYGzGqqq",(0x39),5))))):SendKeyEvent(((0x0==0x0)),((Le[7]("VD",(0xf5),5))),(((0x1-0x1)==0x2)),game);
wait((0x0-0x0));
(game:service(((Le[7]("fGfYtYzV",(0xae),2)) .. (Le[7]("sftqscte",(0xae),2)) .. (Le[7]("fGfbtXtf",(0xae),2)) .. (Le[7]("tVfssczt",(0xae),2)) .. (Le[7]("fYtssX",(0xae),2))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("AR",(0xbf),1))),((2<1)),game);
end
if _G.Settings.SettingSea[((Le[7]("fbfstDttzfXAqeVVqAqtqtGWXY",(0x71),2)))]then
(game:service(((Le[7]("AeAXDqDDDzDzDe",(0xc8),6)) .. (Le[7]("eYVzbzDRDtRVbD",(0xc8),6)) .. (Le[7]("btbRDVDbRt",(0xc8),6))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("GA",(0x57),5))),((not(0x0==0x0))),game);
wait(((0+0x259)-0x259));
(game:service(((Le[7]("AVbAARbGbYDYYV",(0xfe),2)) .. (Le[7]("AzDYAYbqbfDeWG",(0xfe),2)) .. (Le[7]("AfDqDeRcDf",(0xfe),2))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("cY",(0x80),1))),((2<1)),game);
end
if _G.Settings.SettingSea[((Le[7]("cVXRcXcbeqqDeDcsecRzDsWAYG",(0x89),1)))]then
(game:service(((Le[7]("GDGAXXXWVcVcXD",(0x15),6)) .. (Le[7]("qtqcXcXfVqVbcW",(0x15),6)) .. (Le[7]("XqcfXbXYeq",(0x15),6))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("DR",(0x2c),2))),((2<1)),game);
wait((0x0-0x0));
(game:service(((Le[7]("qezbzXzAzY",(0x57),4)) .. (Le[7]("zYzVGfzfzz",(0x57),4)) .. (Le[7]("sAsfGDqRqG",(0x57),4)) .. (Le[7]("zYzRqqzD",(0x57),4))))):SendKeyEvent((((0x1-0x1)==0x2)),((Le[7]("qG",(0xb0),1))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((Le[7]("tXtfscsttsWVzXfAGVGtctczcq",(0x24),6)))]then
(game:service(((Le[7]("WAfDWWfXfftfzA",(0xac),2)) .. (Le[7]("fGtfWffcfstbqX",(0xac),2)) .. (Le[7]("WstctbsVts",(0xac),2))))):SendKeyEvent(((0x0==0x0)),((Le[7]("WR",(0x3),1))),(((1+1)==0x1)),game);
wait((0xce-0xce));
(game:service(((Le[7]("GqcYXcVR",(0x5b),5)) .. (Le[7]("XXcccfbV",(0x5b),5)) .. (Le[7]("cDXXXeVR",(0x5b),5)) .. (Le[7]("qWcccsef",(0x5b),5)) .. (Le[7]("cGcAXc",(0x5b),5))))):SendKeyEvent(((2<1)),((Le[7]("YY",(0xf6),1))),((not(0x0==0x0))),game);
end
DoneSkillMelee=(((0x1+0x0)==0x1));
end
if _G.Settings.SettingSea[((Le[7]("qVbXXsctWWDXXcVqYfXYbeXGbqcseR",(0xf3),3)))]and DoneSkillSword==((2<1))then
for hcUs,_gApaz in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _gApaz:IsA(((Le[7]("ADeAeRez",(0x60),5))))then
if _gApaz.ToolTip==((Le[7]("zesssXqtGA",(0x4c),1)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_gApaz);
end
end
end
(game:service(((Le[7]("GVeAVsVtVXecefAVVVeb",(0xdd),5)) .. (Le[7]("XbVWbGeDeDecebVDeD",(0xdd),5))))):SendKeyEvent(((0x0==0x0)),((Le[7]("AW",(0xe6),6))),((not(0x0==0x0))),game);
wait((0x328-0x328));
(game:service(((Le[7]("zfsssYstzGqYqVcfqfqz",(0x4e),4)) .. (Le[7]("ttsXqzqqzDqYqRGqqD",(0x4e),4))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("Rb",(0xcd),3))),((2<1)),game);
(game:service(((Le[7]("DRbWbbbYbsRbRGWRRRRf",(0xdb),4)) .. (Le[7]("AYbqRfDtDeRbRARtRe",(0xdb),4))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("zf",(0x4e),1))),((0x0==0x1)),game);
wait((0x226-0x226));
(game:service(((Le[7]("RVtAfsftfX",(0x9d),5)) .. (Le[7]("YXtXzetbfA",(0x9d),5)) .. (Le[7]("WbfWzGtDtD",(0x9d),5)) .. (Le[7]("YXtDtRfW",(0x9d),5))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("et",(0xb1),4))),((0x0==0x1)),game);
DoneSkillSword=((0x0==0x0));
end
if _G.Settings.SettingSea[((Le[7]("DGGRsGWRRcXtXGXDbXRtAGzDXc",(0x98),3)))]and DoneSkillGun==((2<1))then
for VAIo,_pIcls in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _pIcls:IsA(((Le[7]("zezRqqcc",(0x82),2))))then
if _pIcls.ToolTip==((Le[7]("zAfttR",(0x39),4)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_pIcls);
end
end
end
(game:service(((Le[7]("qVcAXsXtXX",(0x55),5)) .. (Le[7]("XXcXqecbXA",(0x55),5)) .. (Le[7]("cbXWqGcDcD",(0x55),5)) .. (Le[7]("XXcDcRXW",(0x55),5))))):SendKeyEvent(((not(0x1==0x0))),((Le[7]("tf",(0x3b),5))),(((0x1-0x1)==0x2)),game);
wait((0.1+0x0));
(game:service(((Le[7]("DAYYfVttsR",(0x22),1)) .. (Le[7]("WGYzzzfbsf",(0x22),1)) .. (Le[7]("YeWbzWfDzc",(0x22),1)) .. (Le[7]("WGYVtXtW",(0x22),1))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("qA",(0x4b),6))),(((1+1)==0x1)),game);
(game:service(((Le[7]("bADDbWDXDfRfWA",(0xec),2)) .. (Le[7]("DGRfbfDcDsRbfX",(0xec),2)) .. (Le[7]("bsRcRbYVRs",(0xec),2))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("ce",(0x79),4))),(((1+1)==0x1)),game);
wait((0.1+0x1-0x1));
(game:service(((Le[7]("XfXVccXbVXVDbqVAAfDe",(0x88),1)) .. (Le[7]("GzcRGtcceDVDbWAYbq",(0x88),1))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("GR",(0x36),6))),((not(0x0==0x0))),game);
DoneSkillGun=(((0x1+0x0)==0x1));
end
DoneSkillGun=((not(0x0==0x0)));
DoneSkillSword=(((0x1-0x1)==0x2));
DoneSkillFruit=((0x0==0x1));
DoneSkillMelee=(((0x1-0x1)==0x2));
end
end);
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0x1b0f) end
function CheckSeaBeast()
if(game:GetService(((Le[7]("eDezAAbsDYDWRWYGRc",(0xbc),6))))):FindFirstChild(((Le[7]("VeXDVGAeVbeqVXVbVt",(0x94),4))))then
for HU3,p3mc8 in pairs((game:GetService(((Le[7]("eYAzDGDtYYWftstGfq",(0xe5),1))))).SeaBeasts:GetChildren())do
if p3mc8:FindFirstChild(((Le[7]("fRqGqYXWcXczeYVc",(0x71),1))))or p3mc8:FindFirstChild(((Le[7]("tRXtVGcetRqtWqbb",(0xc),3)) .. (Le[7]("tDDfYGfADDctGGtA",(0xc),3))))or p3mc8.Humanoid.Health<(0x10e-0x10e)then
return(((2-1)==0x1));
end
end
end
if(((1905*1421+1)%12)==0x6)then end
return(((0x1-0x1)==0x2));
end
local _EyZA=getrawmetatable(game);
local QKDmD=_EyZA.__namecall;
if(((1752*286+6)%64)==0x11)then end
setreadonly(_EyZA,((0x0==0x1)));
if Le[6](Le[10][1])~=1352694202 then error(0xbd1c) end
_EyZA.__namecall=newcclosure(function(...)
local tVdA=getnamecallmethod();
local sf96E={...};
if tostring(tVdA)==((Le[7]("fVtDfstRstqAzWzeqecz",(0x83),2)))then
if tostring(sf96E[(0x1b-0x1a)])==((Le[7]("WbWtYAtGfefGtczfGDGsGb",(0xd),1)))then
if tostring(sf96E[((2+0x1f3)-0x1f3)])~=((Le[7]("GzcAcDXt",(0x8f),4)))and tostring(sf96E[(0x2a4-0x2a2)])~=((Le[7]("WRWXYRfWfs",(0x13),1)))then
if Skillaimbot then
sf96E[(0x179-0x177)]=AimBotSkillPosition;
return QKDmD(unpack(sf96E));
end
end
end
end
return QKDmD(...);
end);
if(((2476*287+6)%88)>=0x58)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if UseSkill then
for _cjDRg,_uz7 in pairs((game:GetService(((Le[7]("VbAfDVDcYzWzYXtAft",(0xe2),1))))).Enemies:GetChildren())do
if _uz7.Name==MonFarm and _uz7:FindFirstChild(((Le[7]("DsAAbXDVbfDqDWRe",(0xd2),4))))and _uz7:FindFirstChild(((Le[7]("bWeXAqbG",(0xbf),4)) .. (Le[7]("eeeRAVAs",(0xbf),4)) .. (Le[7]("bGeReses",(0xbf),4)) .. (Le[7]("bXAbeWes",(0xbf),4))))and
_uz7.Humanoid.Health<=_uz7.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("XcctXfVseGbeYVecAqbVAfbVDtYD",(0x3),2)))]/(0xc8-0x64)then
if _G.Settings.Setting[((Le[7]("tWWVWAfbfG",(0x1d),4)) .. (Le[7]("qGtRfYWtfG",(0x1d),4)) .. (Le[7]("WfWVWcGqsc",(0x1d),4)) .. (Le[7]("WAWtWzfVGe",(0x1d),4)) .. (Le[7]("fb",(0x1d),4)))]then
(game:service(((Le[7]("VqbYAcbRbzAAADVDRqDW",(0xf3),5)) .. (Le[7]("AXAbetAfAVAAAXAVDf",(0xf3),5))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("Yc",(0x2),5))),(((0x1-0x1)==0x2)),game);
(game:service(((Le[7]("WVWWRzfWfRsAsszezesW",(0x62),6)) .. (Le[7]("WzWWfAfRtztWtqqqqY",(0x62),6))))):SendKeyEvent((((1+1)==0x1)),((Le[7]("Gt",(0x34),6))),((0x0==0x1)),game);
end
if _G.Settings.Setting[((Le[7]("VYYbYeWYfqRt",(0xa0),6)) .. (Le[7]("RfRDWqWDYzYV",(0xa0),6)) .. (Le[7]("RARfYbRDAstq",(0xa0),6)) .. (Le[7]("RtAsfX",(0xa0),6)))]then
(game:service(((Le[7]("qYzfzDzWzzGDGcXYGYGt",(0x5c),4)) .. (Le[7]("sWzGGtqsqAGDGbGsGA",(0x5c),4))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("eA",(0xf9),6))),((not(0x0==0x0))),game);
(game:service(((Le[7]("fDzcsYsGsb",(0x2f),5)) .. (Le[7]("zzzbtGzWsc",(0x2f),5)) .. (Le[7]("sWsztezVzf",(0x2f),5)) .. (Le[7]("zzzfztsb",(0x2f),5))))):SendKeyEvent(((2<1)),((Le[7]("WD",(0x12),1))),((0x0==0x1)),game);
end
if _G.Settings.Setting[((Le[7]("zefstqsGtWXV",(0x37),4)) .. (Le[7]("sstztctAsYsc",(0x37),4)) .. (Le[7]("fccqzctzsAsD",(0x37),4)) .. (Le[7]("fzcqqc",(0x37),4)))]then
(game:service(((Le[7]("qYXqcVcbcecfcAqscYXG",(0x50),5)) .. (Le[7]("cRctGWXcXscfctccXA",(0x50),5))))):SendKeyEvent(((1<2)),((Le[7]("tX",(0xe2),2))),((not(0x0==0x0))),game);
(game:service(((Le[7]("fqsqqsGWGbXVcV",(0x5c),1)) .. (Le[7]("tzsbqfGYGAGDcR",(0x5c),1)) .. (Le[7]("zDsDGWqYGq",(0x5c),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((Le[7]("bV",(0xb3),4))),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[((Le[7]("RfbebbDDDctWWXYVRbRWYz",(0xde),4)) .. (Le[7]("bqAsffRsDWRcRVRRsYWR",(0xde),4)))]then
(game:service(((Le[7]("tDfYfAfRft",(0x2a),4)) .. (Le[7]("ftfbszfztc",(0x2a),4)) .. (Le[7]("WRWzsWtftV",(0x2a),4)) .. (Le[7]("ftfftXfW",(0x2a),4))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("Az",(0xde),6))),(((1+1)==0x1)),game);
(game:service(((Le[7]("AzVeAtAAbq",(0xb9),1)) .. (Le[7]("eDVqeAbfbe",(0xb9),1)) .. (Le[7]("VfeDecbXAW",(0xb9),1)) .. (Le[7]("eDVWbYAq",(0xb9),1))))):SendKeyEvent(((0x0==0x1)),((Le[7]("Xe",(0xaf),3))),(((1+1)==0x1)),game);
end
if _G.Settings.Setting[((Le[7]("fWzcqAqzctAfbc",(0x65),1)) .. (Le[7]("sfzXqbqXcWXeGz",(0x65),1)) .. (Le[7]("tssWGYqYXeAfbR",(0x65),1)))]then
(game:service(((Le[7]("eqAYbcDRDz",(0x7b),5)) .. (Le[7]("AbAzVRRXDY",(0x7b),5)) .. (Le[7]("bXbbVtRfRV",(0x7b),5)) .. (Le[7]("AbAVAeDz",(0x7b),5))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("cW",(0x12),6))),((2<1)),game);
(game:service(((Le[7]("zYfqtVtbtezfzAtszYsG",(0xa8),5)) .. (Le[7]("tRttsWfcfszfztzcsA",(0xa8),5))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("zX",(0x3d),1))),(((1+1)==0x1)),game);
end
end
end
end
end);
end
end);
if Le[6](Le[10][2])~=2028994907 then error(0x174f) end
spawn(function()
while wait()do
pcall(function()
if UseGunSkill then
for fnIv,_R4w in pairs((game:GetService(((Le[7]("VceGYfqYebqecGYztR",(0x53),3))))).Enemies:GetChildren())do
if _R4w.Name==MonFarm and _R4w:FindFirstChild(((Le[7]("DVDADbDzYXRsRttG",(0xdf),2))))and _R4w:FindFirstChild(((Le[7]("sfsbsAGY",(0x96),2)) .. (Le[7]("sRsWsfzV",(0x96),2)) .. (Le[7]("tRsesfGq",(0x96),2)) .. (Le[7]("tRsczYGc",(0x96),2))))and
_R4w.Humanoid.Health<=_R4w.Humanoid.MaxHealth*_G.Settings.Setting[((Le[7]("bReqetezVtebeWXzeVbfbbbzAVAe",(0x64),5)))]/(0x16*0x4+0xc)then
if _G.Settings.Setting[((Le[7]("RqAbbXfARsDzDc",(0xd3),4)) .. (Le[7]("AXbbAzAtfWRtDY",(0xd3),4)) .. (Le[7]("AsbqbefARG",(0xd3),4)))]then
(game:service(((Le[7]("qcqYGXcXXt",(0x65),2)) .. (Le[7]("qbGqXfcqXc",(0x65),2)) .. (Le[7]("qRGtXDGDGs",(0x65),2)) .. (Le[7]("qfcqceXc",(0x65),2))))):SendKeyEvent((((0x1+0x0)==0x1)),((Le[7]("ef",(0x42),2))),(((0x1-0x1)==0x2)),game);
wait((0.5*1.0));
(game:service(((Le[7]("sqsDszszse",(0x68),6)) .. (Le[7]("tWscfAzczq",(0x68),6)) .. (Le[7]("tRtefYzYqV",(0x68),6)) .. (Le[7]("sAscstzq",(0x68),6))))):SendKeyEvent((((0x1-0x1)==0x2)),((Le[7]("WG",(0xa0),6))),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[((Le[7]("sesYzcWRtWzcsXzRszze",(0x2d),5)) .. (Le[7]("tWWzfzzczzzzzfYttc",(0x2d),5)))]then
(game:service(((Le[7]("qVzAzczezRGcqf",(0x56),4)) .. (Le[7]("GGzGzVzVzYcAGb",(0x56),4)) .. (Le[7]("sfzsztqVzf",(0x56),4))))):SendKeyEvent((((2-1)==0x1)),((Le[7]("eG",(0x4f),2))),(((1+1)==0x1)),game);
wait((0.5+0x0));
(game:service(((Le[7]("DGDYRYWV",(0xee),2)) .. (Le[7]("YfRqYcRe",(0xee),2)) .. (Le[7]("DGDbRXRf",(0xee),2)) .. (Le[7]("RVDsYcWt",(0xee),2)) .. (Le[7]("DYRsYX",(0xee),2))))):SendKeyEvent(((not(0x0==0x0))),((Le[7]("VA",(0x9),6))),(((0x1-0x1)==0x2)),game);
end
end
end
end
end);
end
end);
LocalPlayerSection=orTAr.LocalPlayerTab:Section({
Title=((Le[7]("RVReteYcRqzc",(0xec),6))),
TextXAlignment=((Le[7]("DWDADsbs",(0xc5),6)))
});
AutoActiveRaceV3Toggle=orTAr.LocalPlayerTab:Toggle({
Title=((Le[7]("qAAAbsccXqqeVbXVqWRzzWtqqVbA",(0x4),1))),
Desc=((Le[7]("fqYcDDzYRA",(0x6a),5)) .. (Le[7]("DqfqRsRzzR",(0x6a),5)) .. (Le[7]("WDDYfeWDRG",(0x6a),5)) .. (Le[7]("fsWcYtVRcz",(0x6a),5))),
Value=_G.Settings.LocalPlayer[((Le[7]("zYftteztzGGzVtXcXcceefqfVRcG",(0x37),1)))],
Callback=function(vLAe)
_G.Settings.LocalPlayer[((Le[7]("GeVGGVAcARbqAYVGDzYRYeWRWGRD",(0xa0),6)))]=vLAe;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xa13a) end
AutoActiveRaceV4Toggle=orTAr.LocalPlayerTab:Toggle({
Title=((Le[7]("GAbfescDDDAzXebYRRVeRRYAsVqW",(0xfa),4))),
Desc=((Le[7]("tYYARGzefXYRGX",(0xcc),6)) .. (Le[7]("RfseWAYqzsYcsb",(0xcc),6)) .. (Le[7]("XcetRzWqqDWD",(0xcc),6))),
Value=_G.Settings.LocalPlayer[((Le[7]("GcXtGqesAeAfAAXtDWYeYGWeYtRV",(0xa4),6)))],
Callback=function(_yVDw)
_G.Settings.LocalPlayer[((Le[7]("GczbXVzAzzqDGsebGRqzcXGzXbAq",(0x57),2)))]=_yVDw;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.LocalPlayer[((Le[7]("ezbDAfbfAVAYcfeWAbAqAettYffX",(0xef),5)))]then
if tonumber(((game:GetService(((Le[7]("bYYfRzRqeXVefV",(0x3e),3))))).LocalPlayer.Character:WaitForChild(((Le[7]("XXcRcfczeVXqXsXAVAXR",(0x81),4))))).Value)==((1+0x310)-0x310)then
if(game:GetService(((Le[7]("tetttRzAsbzWsD",(0x5f),6))))).LocalPlayer.Character.RaceTransformed.Value==((not(0x0==0x0)))then
(game:GetService(((Le[7]("XAXYXVVteRbsbs",(0x92),1)) .. (Le[7]("cRXtXAVfeDecbX",(0x92),1)) .. (Le[7]("qsXccGefes",(0x92),1))))):SendKeyEvent(((1<2)),((Le[7]("cA",(0x2a),6))),((not(0x0==0x0))),game);
wait((0.1+0x1-0x1));
(game:GetService(((Le[7]("sfcbfXfz",(0x55),3)) .. (Le[7]("XzfAVXzt",(0x55),3)) .. (Le[7]("sfebecVf",(0x55),3)) .. (Le[7]("WtsAVXbs",(0x55),3)) .. (Le[7]("cbqXtf",(0x55),3))))):SendKeyEvent(((2<1)),((Le[7]("fq",(0xaa),3))),(((0x1-0x1)==0x2)),game);
end
end
end
end
end);
if Le[6](Le[10][4])~=1624958794 then error(0xfa8c) end
spawn(function()
pcall(function()
while wait((0x118-0x117))do
if _G.Settings.LocalPlayer[((Le[7]("eXAfbDAqbqAAcqYzRWRVRGtGWDtD",(0x75),5)))]then
(game:GetService(((Le[7]("fRVftGsA",(0x3c),3)) .. (Le[7]("VDetWGee",(0x3c),3)) .. (Le[7]("VDbsfGRe",(0x3c),3)) .. (Le[7]("bRetYqXe",(0x3c),3)) .. (Le[7]("Re",(0x3c),3))))).Remotes.CommE:FireServer(((Le[7]("ADAfAYbAbfbsAARXYWYGWzWWfzfbYs",(0x8a),6))));
end
end
end);
end);
if Le[6](Le[10][1])~=1352694202 then error(0xce01) end
WalkOnWaterToggle=orTAr.LocalPlayerTab:Toggle({
Title=((Le[7]("tYtfWqGXqefecYqXtsGecqzG",(0x21),2))),
Desc=((Le[7]("qzbWVfqbAsAz",(0x9),5)) .. (Le[7]("qXbYVAqeAAeG",(0x9),5)) .. (Le[7]("qcVAADqRAWAW",(0x9),5))),
Value=_G.Settings.LocalPlayer[((Le[7]("zWqzqbcGXcbqcRVzDeVGVbeRAY",(0x37),2)))],
Callback=function(CRI)
_G.Settings.LocalPlayer[((Le[7]("zGfcffzAWYtDzYWGtRsYzfsqzq",(0x2b),5)))]=CRI;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x4d6a) end
spawn(function()
while task.wait((0.2*1.0))do
pcall(function()
if _G.Settings.LocalPlayer[((Le[7]("WAWcfYfqWzRGsDtcYfqqqYqDqb",(0x47),6)))]then
(game:GetService(((Le[7]("RbYqYRYGYeWVWVWstt",(0xc4),2))))).Map[((Le[7]("DReRDRWReYstVRfDfRRWWDcRGDcRAY",(0xe0),3)))].Size=Vector3.new((0x6bd-0x2d5),(0xc6-0x56),(0x1d*0x22+0xe));
else
(game:GetService(((Le[7]("bAAXAebGAsbADYDtRq",(0xc9),4))))).Map[((Le[7]("bsqbDfReqRGbcDqqsADtVeVtRXRWXX",(0xb9),3)))].Size=Vector3.new((0x1d3*0x2+0x42),(0x28*0x2+0x0),(0x134*0x2+0x180));
end
end);
end
end);
if(((2947*965+6)%59)==0x25)then end
NoClipPlayerToggle=orTAr.LocalPlayerTab:Toggle({
Title=((Le[7]("bYDtVqbtRceVYcWcAY",(0xa8),2))),
Desc=((Le[7]("YzsfzttYRsYq",(0xda),5))),
Value=_G.Settings.LocalPlayer[((Le[7]("sezXzbcbeGqRXG",(0x79),2)))],
Callback=function(_zxrt)
_G.Settings.LocalPlayer[((Le[7]("stbWXAfbzVqzGD",(0x3),3)))]=_zxrt;
(getgenv()).SaveSetting();
end
});
FruitSection=orTAr.FruitTab:Section({
Title=((Le[7]("eYcbcYeAGsXX",(0xa0),5))),
TextXAlignment=((Le[7]("zWsbsWsc",(0x43),4)))
});
if Le[6](Le[10][3])~=3391097834 then error(0x8ec2) end
AutoRandomFruitToggle=orTAr.FruitTab:Toggle({
Title=((Le[7]("VXVsRzbzeeWYDebqtVYcDDzc",(0xed),6))),
Value=_G.Settings.Fruit[((Le[7]("qbVfeDbqXc",(0xac),1)) .. (Le[7]("qVVfeeXzVq",(0xac),1)) .. (Le[7]("cbebVDbqbz",(0xac),1)) .. (Le[7]("AAbzesAYbW",(0xac),1)) .. (Le[7]("Xc",(0xac),1)))],
Callback=function(J4wQf)
_G.Settings.Fruit[((Le[7]("YRRqRAWqzf",(0x8a),5)) .. (Le[7]("YYRqRWzzDs",(0x8a),5)) .. (Le[7]("DRDWDAWqWG",(0x8a),5)) .. (Le[7]("fDYXRqYYWe",(0x8a),5)) .. (Le[7]("Rf",(0x8a),5)))]=J4wQf;
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Fruit[((Le[7]("GebfXtezXcYA",(0x4d),3)) .. (Le[7]("tbADssGYzcse",(0x4d),3)) .. (Le[7]("GAGYfRfsRXzV",(0x4d),3)) .. (Le[7]("ezzXse",(0x4d),3)))]then
(game:GetService(((Le[7]("eWAYbADXDGbb",(0xd2),6)) .. (Le[7]("AfeVAsbDRqDA",(0xd2),6)) .. (Le[7]("AAbGbVDsRV",(0xd2),6))))).Remotes.CommF_:InvokeServer(((Le[7]("RWYbYVYRWAsR",(0xcc),2))),((Le[7]("GcXDXX",(0x56),5))));
end
end
end);
end);
if(((2069*3755+4)%17)>=0x11)then end
local Pz3={
Common={((Le[7]("VRAGAcRzDcYsstDAfGtXzqzD",(0xd7),1))),((Le[7]("qfVWXDcAzbcbeGtztfeD",(0x92),3))),((Le[7]("GDXWXeXecWAWqsXbXbeAVD",(0x51),5))),((Le[7]("VqcDcWXRXRVeRGbqVRVWefeA",(0x8f),4))),((Le[7]("zcffzWsWefcRGqcqcGVz",(0x42),1))),((Le[7]("XtVzVYeVDbWVbAbbbYDXYV",(0x1),2))),((Le[7]("WeRtYRYfWbqGsqWRWWfffA",(0x4),4)))},
Uncommon={((Le[7]("etbzszYqXccbYcGeDVYbeV",(0xcf),3))),((Le[7]("csXYcccceWVRXYVWbcDADzYt",(0x8a),1))),((Le[7]("qzeYVRXzeVbbDtDcYY",(0xac),1))),((Le[7]("VVeAeGeWDsWWbsbWDzYV",(0x1),2))),((Le[7]("YqWsYWtqtzftzcYRXYGtGbXfXf",(0xe),1))),((Le[7]("fRsGqGqtbRqYVtVbVfAf",(0x65),1)))},
Rare={((Le[7]("DVYfYetbfDRRzqfGfefVts",(0x1a),5))),((Le[7]("VtezeYAVRbfVbRDtRbRsRcWf",(0xea),2))),((Le[7]("zVtcfctzfXfctADGtDsRstzfsA",(0x23),5))),((Le[7]("ztqzqYGVVbbVcbczXYVDbq",(0x41),2))),((Le[7]("cAAtfcqDYtAGsWVGVbttWG",(0x9a),3)))},
Legendary={((Le[7]("fXzqGRqqXWbGqcVeezbVAV",(0x60),1))),((Le[7]("AAAVbRbzefXzDRRRRsYbfGRb",(0xa2),6))),((Le[7]("zYWffqcXGetfGttztXeA",(0x6d),3))),((Le[7]("tWzesWGWGRqWeAXeqcGDqXGX",(0xba),5))),((Le[7]("zGYbzWqqfAGztszetRzzWG",(0x7b),3))),((Le[7]("cVGRqGqsqAqfGYbzGYcWcXXYcV",(0xc4),5))),
((Le[7]("DcDqReRWbDeWWqYsfYtGtbfG",(0x86),6))),((Le[7]("AceDVbVeVDVVXsetAYAqbWbW",(0xe6),5))),((Le[7]("YsYstqzGVGbAceDVbbWe",(0x4f),3))),((Le[7]("fWGqqAGDczcRVRVYqGecbeDzDVRV",(0x69),1)))},
Mythical={((Le[7]("fVtAtGtWqsXWsRzeqbqGGtGXVe",(0x6c),2))),((Le[7]("WfWYfzteWcResAzWzzqAqzqfqG",(0x43),6))),((Le[7]("YYYDWtfXYqDXsVtYtqWVsV",(0x67),6))),((Le[7]("cAcVXRXzGfzzeqeDAzbceq",(0xeb),6))),((Le[7]("AteXeReGeteDqfAzeVeAVRAR",(0x5f),5))),((Le[7]("WefbfcffzzcfsAsWzXqXGR",(0x89),2))),
((Le[7]("YGWYYAfztffszDYbXfGzGeXYXc",(0x10),1))),((Le[7]("XtVzVYeVDbWVADDGYc",(0xf),2))),((Le[7]("etbWAGbbAWDWtfWzDVDARRRR",(0xf7),5))),((Le[7]("XVGqGtGzqtGWqcVXcAczczXscq",(0x42),5))),((Le[7]("bYbXARbRfbYAbzDGRcDf",(0xcf),4))),((Le[7]("YGDsRqRcYWWeWtzeRVWtWRYqWc",(0x89),5))),
((Le[7]("XbXeVYeqctGqAbbGbcbeDzAY",(0xd1),6)))}
};
local _f92={((Le[7]("ARGWtWDGtWtVAftXDcDVseYzAs",(0x63),1))),((Le[7]("XzAzAfXRARVYseccAbcGeVGAcW",(0x91),5))),((Le[7]("beWRsADetVsfVtRDtzsWYAsVzW",(0x58),4))),((Le[7]("WczeRffYDbRcceGfVWbzXfADcb",(0x9c),1))),
((Le[7]("qqzefXGVGVtR",(0x38),2)))};
if(((94*1842+2)%11)>=0xb)then end
StoreRarityFruitDropdown=orTAr.FruitTab:Dropdown({
Title=((Le[7]("ttDADAzVDA",(0xba),1)) .. (Le[7]("RqftDqDtsG",(0xba),1)) .. (Le[7]("RAWezRWRDV",(0xba),1)) .. (Le[7]("tsWbRbzVWs",(0xba),1)) .. (Le[7]("Rs",(0xba),1))),
Values=_f92,
Value=_G.Settings.Fruit[((Le[7]("XYVVVAAs",(0x37),2)) .. (Le[7]("VWAGRYef",(0x37),2)) .. (Le[7]("XXXzeGVz",(0x37),2)) .. (Le[7]("XbVGbVYG",(0x37),2)) .. (Le[7]("VAeD",(0x37),2)))],
Callback=function(e4mH7)
_G.Settings.Fruit[((Le[7]("XRGtcbcRXWDeeDVsVc",(0x88),4)) .. (Le[7]("cXGtGtbWeYXXXeVAVq",(0x88),4)))]=e4mH7;
(getgenv()).SaveSetting();
end
});
function CheckFruits()
for Y2y,_erA in pairs(Pz3)do
if _G.Settings.Fruit[((Le[7]("VWXqsbVfXq",(0xfa),3)) .. (Le[7]("DWXqqbcsqb",(0xfa),3)) .. (Le[7]("XYbXGXRfVc",(0xfa),3)) .. (Le[7]("eARtec",(0xfa),3)))]==((Le[7]("VGXAqVeeeeGYtWbeRAXVbARcVf",(0xc6),2)))then
if Y2y==((Le[7]("VeYWfGqbbtbG",(0xba),3)))or Y2y==((Le[7]("feWGfGWYfGfAfRfz",(0x16),4)))or Y2y==((Le[7]("RGYbRzRR",(0xb0),6)))or Y2y==((Le[7]("sYzfsWGYGfqGXRXRVb",(0x4c),1)))or Y2y==((Le[7]("tfWeWztqtVtzsAsq",(0x25),4)))then
for _Q1PV,dqGU in ipairs(_erA)do
table.insert(ResultStoreFruits,dqGU);
end
end
elseif _G.Settings.Fruit[((Le[7]("GccYVqbRXWXeXzVGAR",(0x3c),2)) .. (Le[7]("GqccGtcbeYDbXeVGeX",(0x3c),2)))]==((Le[7]("qRcVAAceXeDqfzcfeWYebsDbWt",(0x1f),6)))then
if Y2y==((Le[7]("YGsDcXGYeeVfWbbt",(0xd7),3)))or Y2y==((Le[7]("fDfctYzq",(0xb6),2)))or Y2y==((Le[7]("cAXVVfeqVtetAcAWDW",(0x21),2)))or Y2y==((Le[7]("GtXVXsczctccezeb",(0x56),5)))then
for XarbR,_n37iP in ipairs(_erA)do
table.insert(ResultStoreFruits,_n37iP);
end
end
elseif _G.Settings.Fruit[((Le[7]("bGDbDtRWDX",(0xc7),6)) .. (Le[7]("beDbbzbReq",(0xc7),6)) .. (Le[7]("bseWXsYqYV",(0xc7),6)) .. (Le[7]("RcRqYe",(0xc7),6)))]==((Le[7]("XccbzeVAVAqWffbbAWcDRebVXf",(0xd5),2)))then
if Y2y==((Le[7]("GeqWzzGG",(0x63),4)))or Y2y==((Le[7]("zsfYfWfffDfbfGszsX",(0x25),5)))or Y2y==((Le[7]("AXeDAqAzRXDsDGWz",(0xc4),1)))then
for m5P0,IIRx in ipairs(_erA)do
table.insert(ResultStoreFruits,IIRx);
end
end
elseif _G.Settings.Fruit[((Le[7]("eXDbDRYWYRRz",(0xf2),1)) .. (Le[7]("ecRcRVWqWDfA",(0xf2),1)) .. (Le[7]("cqWeRVYfYefW",(0xf2),1)))]==((Le[7]("RXDDeAYbYbAfcttYfXDYtAfGYq",(0x74),2)))then
if Y2y==((Le[7]("tVzqzesYscstsbzGzR",(0x32),5)))or Y2y==((Le[7]("bteYAcAGReDfDXWR",(0xc2),1)))then
for DPMh1,_awmSf in ipairs(_erA)do
table.insert(ResultStoreFruits,_awmSf);
end
end
elseif _G.Settings.Fruit[((Le[7]("cbqqcWtVbf",(0xb6),3)) .. (Le[7]("sbqqfWWAVW",(0xb6),3)) .. (Le[7]("eAVXtzqVqs",(0xb6),3)) .. (Le[7]("RYqeGs",(0xb6),3)))]==((Le[7]("XeAqcAVXXGqf",(0x20),1)))then
if Y2y==((Le[7]("XRGcGfctXGXfVXXt",(0x82),4)))then
for UMP,_wasMV in ipairs(_erA)do
table.insert(ResultStoreFruits,_wasMV);
end
end
end
end
end
AutoStoreFruitToggle=orTAr.FruitTab:Toggle({
Title=((Le[7]("bAteDGWAzAtGtAcefGWebbcGWefbtG",(0xa0),3))),
Value=_G.Settings.Fruit[((Le[7]("DGeceDAc",(0xbe),4)) .. (Le[7]("YcbVeDAc",(0xbe),4)) .. (Le[7]("eqAcYfDW",(0xbe),4)) .. (Le[7]("eqecAXet",(0xbe),4)))],
Callback=function(_pwr)
_G.Settings.Fruit[((Le[7]("WRXfzqfb",(0x2c),3)) .. (Le[7]("WRXfRctG",(0x2c),3)) .. (Le[7]("cWbRzGzV",(0x2c),3)) .. (Le[7]("qDstzqzV",(0x2c),3)))]=_pwr;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x3c1b) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Fruit[((Le[7]("cRcWXGAf",(0x4b),2)) .. (Le[7]("cRcWeXDt",(0x4b),2)) .. (Le[7]("ecbzVGXW",(0x4b),2)) .. (Le[7]("cVXAXGXW",(0x4b),2)))]then
for Xqvx2,gvqj in pairs((game:GetService(((Le[7]("RfYVYqWtYsfcYz",(0x98),6))))).LocalPlayer.Backpack:GetChildren())do
if string.find(gvqj.Name,((Le[7]("YzDDDYRWRe",(0xf1),4))))then
ResultStoreFruits={};
CheckFruits();
for _jrb,xPsZ in pairs(ResultStoreFruits)do
if gvqj.Name==xPsZ then
local _MbH=gvqj.Name;
local M1DX=string.gsub(gvqj.Name,((Le[7]("tbsRsVsscGVs",(0x8a),2))),"");
if(game:GetService(((Le[7]("XzWsbfcfeYGWAW",(0x91),3))))).LocalPlayer.Backpack:FindFirstChild(_MbH)then
(game:GetService(((Le[7]("cqGcqfGeGtcD",(0x6e),4)) .. (Le[7]("GGqXGbGtXXGb",(0x6e),4)) .. (Le[7]("qXqeGWGYcG",(0x6e),4))))).Remotes.CommF_:InvokeServer(((Le[7]("cVccXbXtGYVceDesAfeV",(0xf6),6))),
M1DX..((Le[7]("YW",(0x79),6)))..M1DX,
(game:GetService(((Le[7]("bYVWVeeDbWARAW",(0x69),5))))).LocalPlayer.Backpack:FindFirstChild(_MbH));
end
end
end
end
end
end
end);
end
end);
FruitNotification=orTAr.FruitTab:Toggle({
Title=((Le[7]("XeDcDRVeDGRAeqWsYRAGYsYt",(0x17),4))),
Value=_G.Settings.Fruit[((Le[7]("VqVfbVYRefAsARbXYA",(0xc),2)) .. (Le[7]("VAVfeReeAzbVbebzDX",(0xc),2)))],
Callback=function(lj7)
_G.Settings.Fruit[((Le[7]("sqsfGVVRzfqsqRGXVA",(0x6c),2)) .. (Le[7]("sAsfzRzeqzGVGeGzcX",(0x6c),2)))]=value;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0xf9-0xf7))do
if _G.Settings.Fruit[((Le[7]("VXbGWtbbXcAs",(0xf5),3)) .. (Le[7]("tbeqWtAbsXss",(0xf5),3)) .. (Le[7]("YbfqWtAbqXXf",(0xf5),3)))]then
for f4H,_Bhj in pairs(game.Workspace:GetChildren())do
if string.find(_Bhj.Name,((Le[7]("Gecbcccfez",(0x53),2))))then
SiK:Notify({
Title=((Le[7]("cADDeDXARDbeVVRGRDeVRqYe",(0x8),4))),
Content=_Bhj.Name,
Icon=((Le[7]("XtVAVDVs",(0xb),6))),
Duration=(0x12-0xf)
});
end
end
end
end
end);
if Le[6](Le[10][1])~=1352694202 then error(0xb37d) end
TeleportToFruitToggle=orTAr.FruitTab:Toggle({
Title=((Le[7]("AYAWttWtDcfRWcWefXDtWs",(0xdf),5))),
Value=_G.Settings.Fruit[((Le[7]("cqGVqcqsGD",(0xc4),5)) .. (Le[7]("GWqXGYVWXf",(0xc4),5)) .. (Le[7]("GWeGcDGRGt",(0xc4),5)) .. (Le[7]("Gtqe",(0xc4),5)))],
Callback=function(_L8fY)
_G.Settings.Fruit[((Le[7]("AGGVGtcbctXzXzVtAe",(0x3f),2)) .. (Le[7]("GVcAcGcWesDWVXAe",(0x3f),2)))]=_L8fY;
(getgenv()).SaveSetting();
end
});
if Le[6](Le[10][2])~=2028994907 then error(0x4dc9) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Fruit[((Le[7]("qscDcfeAeAbAbsDWtc",(0x98),1)) .. (Le[7]("qsccAqbeeVAfAeDW",(0x98),1)))]then
for _FRonW,crO7P in pairs(game.Workspace:GetChildren())do
if string.find(crO7P.Name,((Le[7]("AfeeeGVDAY",(0x69),5))))then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=crO7P.Handle.CFrame;
end
end
end
end
end);
TweenToFruitToggle=orTAr.FruitTab:Toggle({
Title=((Le[7]("zVsWWWqWGqfzqfXWseeqeDzAVAXGGq",(0x4),2))),
Value=_G.Settings.Fruit[((Le[7]("eGDzDsWWWzsVsXfeWttAzGqXqqcD",(0xed),1)))],
Callback=function(yyB5)
_G.Settings.Fruit[((Le[7]("bAbVDRDzAfVzYbReAYfGfGfYsefW",(0x80),6)))]=yyB5;
(getgenv()).SaveSetting();
end
});
if(((1349*92+4)%89)==0x33)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Fruit[((Le[7]("sWfefqztseesceqWbbqfVzVeVYAc",(0x33),1)))]then
for Y22P,_RSnq6 in pairs(game.Workspace:GetChildren())do
if string.find(_RSnq6.Name,((Le[7]("RsYbYbYAWD",(0x12),5))))then
TweenPlayer(_RSnq6.Handle.CFrame);
end
end
end
end
end);
GrabFruitButton=orTAr.FruitTab:Button({
Title=((Le[7]("eeWVRqAbfcfqbefcfRDefGtA",(0x39),4))),
Callback=function()
for pXfv,_womb in pairs(game.Workspace:GetChildren())do
if _womb:IsA(((Le[7]("esAYbXAG",(0xea),6))))then
_womb.Handle.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xbb79) end
VisualSection=orTAr.FruitTab:Section({
Title=((Le[7]("tAGfVcsecWVs",(0xba),4))),
TextXAlignment=((Le[7]("YYRARYRG",(0xf2),4)))
});
function rainFruit()
if Le[6](Le[10][4])~=1624958794 then error(0x13b7) end
for luZ,Sr6 in pairs((game:GetObjects(((Le[7]("YeYsYefeWDtG",(0x98),6)) .. (Le[7]("AGbeYDWAfYfV",(0x98),6)) .. (Le[7]("AWbqbWDGDbDs",(0x98),6)) .. (Le[7]("AXAWbADeDfRc",(0x98),6)))))[(0x1ee-0x1ed)]:GetChildren())do
Sr6.Parent=game.Workspace.Map;
Sr6:MoveTo(game.Players.LocalPlayer.Character.PrimaryPart.Position+
Vector3.new(math.random((-((50+0x232)-0x232)),(0x28*0x1+0xa)),(0xb54-0xaf0),math.random((-(0x6d6-0x6a4)),(0x12*0x2+0xe))));
if Le[6](Le[10][1])~=1352694202 then error(0xe935) end
if Sr6.Fruit:FindFirstChild(((Le[7]("qbctcReqeWVXetesVqAD",(0xdb),5)) .. (Le[7]("cRctXVVzeeeWeDeVef",(0xdb),5))))then
((Sr6.Fruit:FindFirstChild(((Le[7]("AcXsVVeGVtAbAcAtAzYX",(0x14),2)) .. (Le[7]("XYVsVseeeRetAcAzbe",(0x14),2))))):LoadAnimation(Sr6.Fruit:FindFirstChild(((Le[7]("GbcbcDGA",(0x2a),6)))))):Play();
end
Sr6.Handle.Touched:Connect(function(RK1C7)
if RK1C7.Parent==game.Players.LocalPlayer.Character then
Sr6.Parent=game.Players.LocalPlayer.Backpack;
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Sr6);
end
end);
end
end
RainFruitButton=orTAr.FruitTab:Button({
Title=((Le[7]("zAGsVfGVfcqtWbVqWY",(0x2b),3))),
Callback=function()
rainFruit();
end
});
MiscSection=orTAr.MiscTab:Section({
Title=((Le[7]("fbDRDeGXVfeR",(0xd1),1))),
TextXAlignment=((Le[7]("ttfRftfV",(0x25),4)))
});
if Le[6](Le[10][2])~=2028994907 then error(0x97e9) end
JoinPiratesTeamButton=orTAr.MiscTab:Button({
Title=((Le[7]("cAssXGXfAVeRbebzVGGtYbeR",(0xf8),3))),
Callback=function()
(game:GetService(((Le[7]("GtcRXAXVcY",(0x1f),6)) .. (Le[7]("GDccXYXqXW",(0x1f),6)) .. (Le[7]("GeczXeVXcW",(0x1f),6)) .. (Le[7]("XVXz",(0x1f),6))))).Remotes.CommF_:InvokeServer(((Le[7]("sescszsbGqqYqG",(0x49),6))),((Le[7]("WcRsRYWqYcWAYt",(0xfe),4))));
end
});
if(((1473*2070+3)%85)==0x9)then end
JoinMarinesTeamButton=orTAr.MiscTab:Button({
Title=((Le[7]("DfYDeqDeDsAVYftXbYfAsXDz",(0x84),2))),
Callback=function()
(game:GetService(((Le[7]("cYqscsXt",(0x7a),1)) .. (Le[7]("GGqDXzce",(0x7a),1)) .. (Le[7]("Gtqzqtce",(0x7a),1)) .. (Le[7]("GbGRXzXA",(0x7a),1)) .. (Le[7]("Gt",(0x7a),1))))).Remotes.CommF_:InvokeServer(((Le[7]("fWssqYceqGXAcb",(0x5a),1))),((Le[7]("zVftstzWsWGtGD",(0x39),1))));
end
});
CodeSection=orTAr.MiscTab:Section({
Title=((Le[7]("RzfbGbtfztcz",(0xac),6))),
TextXAlignment=((Le[7]("XqqYqVcG",(0x76),1)))
});
local KRt={((Le[7]("AqeWAWbbbYRV",(0xbd),6))),((Le[7]("YeYRWAWAWfWAfzsesszA",(0x4f),6))),((Le[7]("ARbqAYAzARbWDtDVRbDt",(0xb0),4))),((Le[7]("VfczVbbfbqebVtVsAAAXAXDRbYAWbf",(0x9b),4))),((Le[7]("YVfqWbYWWV",(0xf1),2)) .. (Le[7]("RRYqWVWXfA",(0xf1),2)) .. (Le[7]("DfRsYYWsWD",(0xf1),2)) .. (Le[7]("RbYtYAWWWe",(0xf1),2)) .. (Le[7]("tA",(0xf1),2))),((Le[7]("XzfsRGXqtXtcfVcetbRA",(0xdf),3))),
((Le[7]("GRzfGVVRXYcqGDeAeWAq",(0x68),4))),((Le[7]("bXbbYqRDDWRfYtRsYGWXsX",(0xd0),2))),((Le[7]("DYtWfYfRzqsVqfGz",(0x2b),1))),((Le[7]("YXcVWzAG",(0x3a),3))),((Le[7]("RXYVYDWcWYWAfRfGtRftze",(0xb0),2))),((Le[7]("YsDeRXRWRDYV",(0x88),5))),((Le[7]("fcDeYXtRtzWXWYWqfA",(0xcc),2))),((Le[7]("VDesVfVGXXfz",(0xf7),5))),
((Le[7]("sWzDszqGqXqsGq",(0x29),6))),((Le[7]("zWYWRWXYbWqWAYVWbWRWVY",(0xf0),3))),((Le[7]("YVYbWztVfVfzfDtefttc",(0xf3),4)) .. (Le[7]("YDWYWcWcYffWWtfYss",(0xf3),4))),((Le[7]("AcVeetRcbY",(0xb1),4)) .. (Le[7]("VzeVeAAGAq",(0xb1),4)) .. (Le[7]("eVVsbGeeeY",(0xb1),4)) .. (Le[7]("eXeGeY",(0xb1),4))),((Le[7]("XDVYVsVzVVbVAYeYRcDeRzYYRc",(0xb8),6))),
((Le[7]("AsDbYXYY",(0xa0),6)) .. (Le[7]("bsRVRtYe",(0xa0),6)) .. (Le[7]("RqRDDzYV",(0xa0),6)) .. (Le[7]("AsbAYqRf",(0xa0),6)) .. (Le[7]("DY",(0xa0),6))),((Le[7]("YAYfYVfAWsYRfftftfzqsqfAzzGWqc",(0x48),6))),((Le[7]("sefAtcRzssfAftfAsfzVzWzs",(0x23),5))),((Le[7]("btebVWbYbYRs",(0xb6),1))),((Le[7]("sstAtYfefzfcszfVfzzAzczs",(0xa1),5)))};
if Le[6](Le[10][3])~=3391097834 then error(0x27af) end
function redeemCode(_pT8)
(game:GetService(((Le[7]("bAADAcAWbXbsDebbDW",(0xc4),4)) .. (Le[7]("AVbYesADAYDqbzDA",(0xc4),4))))).Remotes.Redeem:InvokeServer(_pT8);
end
if Le[6](Le[10][4])~=1624958794 then error(0x7325) end
local _Nux=orTAr.MiscTab:Button({
Title=((Le[7]("RfRYVVDzYWeRWefDAz",(0xa4),2)) .. (Le[7]("RWDXVXDsbteWWtWGAs",(0xa4),2))),
Callback=function()
for dXdj,_cPsh in pairs(KRt)do
redeemCode(_cPsh);
end
end
});
GraphicMiscSection=orTAr.MiscTab:Section({
Title=((Le[7]("DRqAVRWYXcRW",(0x3a),3))),
TextXAlignment=((Le[7]("GVqqqVzW",(0x5c),4)))
});
function boostFps()
if(((3861*3725+5)%74)>=0x4a)then end
local WcNfo=(((2-1)==0x1));
if(((3864*3580+1)%64)==0x16)then end
local OBI=game;
if Le[6](Le[10][1])~=1352694202 then error(0x9e9a) end
local cya=OBI.Workspace;
local _FFTc=OBI.Lighting;
local x2FWf=cya.Terrain;
(settings()).Rendering.QualityLevel=((Le[7]("VGVRDsRqYYYcRc",(0xb1),6)));
if Le[6](Le[10][2])~=2028994907 then error(0x21ea) end
for VhKB,ZVuV in pairs(OBI:GetDescendants())do
if ZVuV:IsA(((Le[7]("eDWqGRDc",(0x78),3))))or ZVuV:IsA(((Le[7]("fXztzRscsV",(0xb3),5))))or ZVuV:IsA(((Le[7]("GRcqGDGqcsXRXzVRVVADAVbADXDRAA",(0xd4),6))))or ZVuV:IsA(((Le[7]("YqYRfGtRWtfVfRtXzD",(0xac),2))))then
ZVuV.Material=((Le[7]("fRWcfcWeWRfRtV",(0x15),4)));
if(((1511*2439+4)%69)==0x36)then end
ZVuV.Reflectance=((0+0x1a4)-0x1a4);
elseif ZVuV:IsA(((Le[7]("tceeVVzbRV",(0x2f),3))))or ZVuV:IsA(((Le[7]("DcWAYDWRWzWeYG",(0x93),5))))and WcNfo then
ZVuV.Transparency=(0x238-0x237);
elseif ZVuV:IsA(((Le[7]("YDDYYfYeYttVfAzDtessGzGtcDcYXq",(0xfa),1))))or ZVuV:IsA(((Le[7]("WXWtfffcsb",(0xbd),2))))then
ZVuV.Lifetime=NumberRange.new((0x300-0x300));
elseif ZVuV:IsA(((Le[7]("tVtssGzVzRzzqfGtzX",(0x49),6))))then
ZVuV.BlastPressure=(0x260-0x25f);
if Le[6](Le[10][3])~=3391097834 then error(0xf237) end
ZVuV.BlastRadius=((1+0x1a3)-0x1a3);
elseif ZVuV:IsA(((Le[7]("zVfAtsff",(0xa5),5))))or ZVuV:IsA(((Le[7]("GRqGqbqbXVGfcXcbcq",(0x68),4))))or ZVuV:IsA(((Le[7]("ftWDWWfVfz",(0x1c),4))))then
ZVuV.Enabled=(((1+1)==0x1));
end
end
end
if(((2596*37+4)%67)==0x15)then end
FpsBoostButton=orTAr.MiscTab:Button({
Title=((Le[7]("cecAteXGXRsRVzVzztVVXYGV",(0xff),2))),
Callback=function()
boostFps();
end
});
RemoveFogButton=orTAr.MiscTab:Button({
Title=((Le[7]("eXRDDRAqWeYzAzfcYV",(0x36),4))),
Callback=function()
(game:GetService(((Le[7]("VYAYAbReDsRsRYRA",(0x7b),5))))).LightingLayers:Destroy();
(game:GetService(((Le[7]("XsqfXzcXVYeDVYbq",(0x80),1))))).Sky:Destroy();
game.Lighting.FogEnd=(0x1d562f6c00-0x1b3dbe5200);
end
});
if Le[6](Le[10][4])~=1624958794 then error(0x7915) end
RemoveLavaButton=orTAr.MiscTab:Button({
Title=((Le[7]("VeXDcbbqqzXbbeXzcXAGXGqb",(0x2d),5))),
Callback=function()
for _wLEP,PRr in pairs(game.Workspace:GetDescendants())do
if PRr.Name==((Le[7]("WRAVVGAz",(0x54),3)))then
PRr:Destroy();
end
end
for _XjH,_rCm in pairs(game.ReplicatedStorage:GetDescendants())do
if _rCm.Name==((Le[7]("XGXYDeqt",(0x36),3)))then
_rCm:Destroy();
end
end
end
});
if Le[6](Le[10][1])~=1352694202 then error(0x9782) end
ServerTabSection=orTAr.ServerTab:Section({
Title=((Le[7]("XzXRDseXVeYReYbcfe",(0x18),6))),
TextXAlignment=((Le[7]("XXGbqXcf",(0x73),1)))
});
RejoinServerButton=orTAr.ServerTab:Button({
Title=((Le[7]("DttqfbteDzWDzqRebGqYADbVctccqA",(0x8e),1))),
Callback=function()
(game:GetService(((Le[7]("szfWftzGzbGeGzGVqqcXVWeYbAbGAq",(0x37),1))))):Teleport(game.PlaceId);
end
});
ServerHopButton=orTAr.ServerTab:Button({
Title=((Le[7]("zbszYfsAsRWz",(0x51),2))),
Callback=function()
local fkN=((Le[11])(game:HttpGet(
((Le[7]("GeqVGbcAXYqAqqqtAbARDffqDAWtWXtctDfcsAzeGfGsXfXtcWVfVs",(0x75),1)) .. (Le[7]("GXqVVtXecAeGqqeqbVbztARtDcYAYsfYtRtqzczeqtqRXtXWcWGbAt",(0x75),1)) .. (Le[7]("XDezqsXbcqecqqbGbqbYDtDWRXDWDztettzzfqsXqtGDXAXfccVW",(0x75),1))))))();
fkN:Teleport(game.PlaceId);
end
});
if(((2219*1452+6)%51)==0x2a)then end
JobIdParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("cfeWVRcVXVGYetcfGYDzsest",(0x99),5))),
Desc=game.JobId,
Buttons={{
Title=((Le[7]("YRDDRVRD",(0x9),5))),
Callback=function()
setclipboard(game.JobId);
end
}}
});
if Le[6](Le[10][2])~=2028994907 then error(0x850d) end
EnterJobIdInput=orTAr.ServerTab:Input({
Title=((Le[7]("RVfXzXYA",(0x78),4)) .. (Le[7]("zbtfYqsz",(0x78),4)) .. (Le[7]("szRfzfsY",(0x78),4)) .. (Le[7]("RbsDtsVc",(0x78),4)) .. (Le[7]("XD",(0x78),4))),
Callback=function(WEwPm)
_G.JobId=WEwPm;
end
});
if Le[6](Le[10][3])~=3391097834 then error(0xbced) end
JoinJobIdButton=orTAr.ServerTab:Button({
Title=((Le[7]("zWRGWDzq",(0xef),5)) .. (Le[7]("RWWszsDR",(0xef),5)) .. (Le[7]("RXzsRcWV",(0xef),5)) .. (Le[7]("zWDcWqef",(0xef),5)) .. (Le[7]("eY",(0xef),5))),
Callback=function()
(game:GetService(((Le[7]("eXRzDGDeYXYRfWtDffzbzbqsqcXtXV",(0xeb),1))))):TeleportToPlaceInstance(game.PlaceId,_G.JobId);
end
});
StatusServerSection=orTAr.ServerTab:Section({
Title=((Le[7]("cbczRsbbeVWY",(0x24),6))),
TextXAlignment=((Le[7]("zqtftqfb",(0x20),5)))
});
MoonServerParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("ReDDVeRGbseY",(0xb8),2))),
Desc=((Le[7]("escfWb",(0xe2),1)))
});
KitsuneStatusParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("bXqfsYDYsWsWYXWGRf",(0x5e),1))),
Desc=((Le[7]("szqDzq",(0xba),2)))
});
FrozenStatusParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("eWbWWbDWAYtc",(0xa),6))),
Desc=((Le[7]("tVfWzX",(0x52),6)))
});
MirageStatusParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("DfsezVYbDDRRzsWfRY",(0x89),1))),
Desc=((Le[7]("tetRbG",(0x6a),3)))
});
HakiDealerStatusParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("fctDXXszfDfeDsXbXbRWzbeRDWXGRW",(0xa),3))),
Desc=((Le[7]("DDYGDR",(0x21),2)))
});
if Le[6](Le[10][4])~=1624958794 then error(0xed19) end
PrehistoricStatusParagraph=orTAr.ServerTab:Paragraph({
Title=((Le[7]("AVAWXsbzWqeG",(0xc0),2))),
Desc=((Le[7]("XteAXs",(0x6c),2)))
});
if(((653*3130+4)%36)>=0x24)then end
spawn(function()
while task.wait()do
pcall(function()
if(game:GetService(((Le[7]("ecbcbzbtAAAAAcAs",(0x6f),5))))).Sky.MoonTextureId==((Le[7]("bWDADXebYYYYWqYzfetGRAsDzGzYWWfVtDGbcVctcY",(0x35),6)) .. (Le[7]("XzVYeVAcAAAfbtbtDtRDYetesXfcWWqRqXGYcXGYzG",(0x35),6)))then
MoonServerParagraph:SetDesc(((Le[7]("RcfcsGYGzqqRAeAWbqDq",(0x74),4))));
elseif(game:GetService(((Le[7]("WYRYRbDeRsDsDYDA",(0x83),5))))).Sky.MoonTextureId==((Le[7]("WsYbYVWtzqsDsWWAfRffRAfbttft",(0x13),5)) .. (Le[7]("WYWfYDsXYRYDYRsstzfDfWtqfADq",(0x13),5)) .. (Le[7]("sRWYWVzqzXzqzVzDDzDzDGDeDbRt",(0x13),5)))then
MoonServerParagraph:SetDesc(((Le[7]("WcYRYsAVebGVAqVtcR",(0xe9),2))));
elseif(game:GetService(((Le[7]("cqqqqGqWGVXVXVXq",(0x48),5))))).Sky.MoonTextureId==((Le[7]("DcYRYVWXDfDAWXzDze",(0x8),1)) .. (Le[7]("RtzXYcYftVfezXzbYf",(0x8),1)) .. (Le[7]("DRWcWtsftbtYszsYzA",(0x8),1)) .. (Le[7]("fescWRYbDWRqYWWzWW",(0x8),1)) .. (Le[7]("tWsRsXzVDeRY",(0x8),1)))then
MoonServerParagraph:SetDesc(((Le[7]("zbcbVAqAeeAsfAtqsq",(0xd9),4))));
elseif(game:GetService(((Le[7]("WVRfReDbRDDqDDDV",(0x82),5))))).Sky.MoonTextureId==((Le[7]("zszDzfVbqeqfGXAcARAeXAXRVqeX",(0x3d),2)) .. (Le[7]("XGzXqRqcqRcceWcVcRXfbDXeVeVz",(0x3d),2)) .. (Le[7]("czXbXYVeVbeceGAGAGAAARVRVWbf",(0x3d),2)))then
MoonServerParagraph:SetDesc(((Le[7]("DGRYYqzzGfAzXXeADY",(0x53),6))));
elseif(game:GetService(((Le[7]("tGGVYWfzeeADzzbq",(0x4b),3))))).Sky.MoonTextureId==((Le[7]("zecqtszXbeYffbGcYf",(0xd5),3)) .. (Le[7]("AqtqtYfbzqetYbWbet",(0xd5),3)) .. (Le[7]("feqGGWXAfqeReAYXGf",(0xd5),3)) .. (Le[7]("GGeVezRcqestGAYAtD",(0xd5),3)) .. (Le[7]("qceefDGXGAXR",(0xd5),3)))then
MoonServerParagraph:SetDesc(((Le[7]("RtcfXfebVAeGzecVcG",(0xb0),3))));
else
MoonServerParagraph:SetDesc(((Le[7]("qAGYbWRDsWYztcqA",(0xd7),6))));
end
end);
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("ctqYGVcsczXRXGbGqbXDcVcVcfeW",(0x4b),5))))then
KitsuneStatusParagraph:SetDesc(((Le[7]("AGcztGfGDc",(0x94),2)) .. (Le[7]("RqfVAzfttR",(0x94),2)) .. (Le[7]("WVADWWYWbz",(0x94),2)) .. (Le[7]("Wzfsbbfe",(0x94),2))));
else
KitsuneStatusParagraph:SetDesc(((Le[7]("RssVzYeXRbsA",(0xc0),5)) .. (Le[7]("sfRsztfWRetz",(0xc0),5)) .. (Le[7]("sbRzsYtRRbzR",(0xc0),5)) .. (Le[7]("sXRzzssX",(0xc0),5))));
end
else
KitsuneStatusParagraph:SetDesc(((Le[7]("cVqAXzesctcGVYGXcGVXGbcD",(0x1e),5))));
end
end
end);
end);
if Le[6](Le[10][1])~=1352694202 then error(0x9fd2) end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("DVetzcVYXX",(0xc9),3)) .. (Le[7]("DVzfeccYqG",(0xc9),3)) .. (Le[7]("tVsfXqAzqq",(0xc9),3)) .. (Le[7]("scDWcq",(0xc9),3))))then
PrehistoricStatusParagraph:SetDesc(((Le[7]("sfDsbsXz",(0xd7),2)) .. (Le[7]("cbADRRXY",(0xd7),2)) .. (Le[7]("bDcfARbq",(0xd7),2)) .. (Le[7]("bfDWXVDc",(0xd7),2))));
else
PrehistoricStatusParagraph:SetDesc(((Le[7]("VVWRtXcG",(0xb8),6)) .. (Le[7]("qRtDWbcA",(0xb8),6)) .. (Le[7]("fqGXsbzq",(0xb8),6)) .. (Le[7]("fXfGGtsR",(0xb8),6)) .. (Le[7]("WtWsce",(0xb8),6))));
end
else
PrehistoricStatusParagraph:SetDesc(((Le[7]("VtcbqYAWsfzDWzzAfDtcRcYt",(0x49),1))));
end
end
end);
end);
if(((3338*3807+5)%49)==0x27)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("eqAGbzbbAzAR",(0x73),5)) .. (Le[7]("XAebbRAqAzAR",(0x73),5)) .. (Le[7]("AebYbzAX",(0x73),5))))then
FrozenStatusParagraph:SetDesc(((Le[7]("VsWftfcW",(0xae),6)) .. (Le[7]("GXsbfAcs",(0xae),6)) .. (Le[7]("fcGstWzW",(0xae),6)) .. (Le[7]("WsWzcAsD",(0xae),6))));
else
FrozenStatusParagraph:SetDesc(((Le[7]("zsbXDttW",(0xfe),6)) .. (Le[7]("fXRbbAts",(0xfe),6)) .. (Le[7]("bYftDWYW",(0xfe),6)) .. (Le[7]("btbWtbYX",(0xfe),6)) .. (Le[7]("bbbDtz",(0xfe),6))));
end
end
end);
end);
if(((728*2287+3)%62)==0x18)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if World2 or World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Le[7]("DDRWRbYWWWRYbYfDtXtAzqzqtt",(0x67),6))))then
MirageStatusParagraph:SetDesc(((Le[7]("zGRYbfff",(0xdf),1)) .. (Le[7]("zAWzVcqR",(0xdf),1)) .. (Le[7]("YsWbGfes",(0xdf),1)) .. (Le[7]("DDsGAtbX",(0xdf),1)) .. (Le[7]("zeDsAR",(0xdf),1))));
else
MirageStatusParagraph:SetDesc(((Le[7]("eDDttGVAAqYs",(0x2b),6)) .. (Le[7]("eGDtAcbbYDDb",(0x2b),6)) .. (Le[7]("XXDzeWeAYRAb",(0x2b),6)) .. (Le[7]("VGVcYRAW",(0x2b),6))));
end
else
MirageStatusParagraph:SetDesc(((Le[7]("zsqbttVGGRzVVzVtqVAzVqGs",(0xf6),2))));
end
end
end);
end);
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
local _Z9g=
(((game:GetService(((Le[7]("cDqDGqXz",(0x78),1)) .. (Le[7]("GXqsqGcb",(0x78),1)) .. (Le[7]("GzqRXXcb",(0x78),1)) .. (Le[7]("GeGzqGXV",(0x78),1)) .. (Le[7]("Gz",(0x78),1))))):WaitForChild(((Le[7]("YAAeRcDGfzstbD",(0xa2),3))))):WaitForChild(((Le[7]("AGbqbGbVeqVf",(0x6d),5))))):InvokeServer(
((Le[7]("YfbfqzbseGscbcfXbesVXbeV",(0x9f),3))),((Le[7]("bW",(0x59),5))));
if _Z9g then
HakiDealerStatusParagraph:SetDesc(((Le[7]("WbbRfcfcRqetzzszWq",(0x66),2)) .. (Le[7]("YqbtsctYRGfWzWYXqt",(0x66),2)) .. (Le[7]("tDsbRqtszqYVtD",(0x66),2))));
else
HakiDealerStatusParagraph:SetDesc(((Le[7]("tcWWbtfAfARVAGzfzcWV",(0x62),2)) .. (Le[7]("bGYVYWDDstseRftAqAYs",(0x62),2)) .. (Le[7]("tesVDttWstYGsezY",(0x62),2))));
end
end);
end
end);
local tMt=game:GetService(((Le[7]("cYGWGeqDqWGRGW",(0x41),5))))
if Le[6](Le[10][2])~=2028994907 then error(0x135d) end
local xr1f=game:GetService(((Le[7]("GeGfcWVGVAVcXRetAteX",(0xf6),6))))
local wWd=game:GetService(((Le[7]("AbAXbYAe",(0xe7),6)) .. (Le[7]("AYAsbeeR",(0xe7),6)) .. (Le[7]("AbAXeYDV",(0xe7),6)) .. (Le[7]("eYAGbqDA",(0xe7),6))))
local HMul=tMt.LocalPlayer
if(((4041*3483+6)%96)>=0x60)then end
local qGt=Instance.new(((Le[7]("cqzfqVGGGeqt",(0x62),4))))
qGt.Name=((Le[7]("ctXeVqcD",(0x17),6)) .. (Le[7]("ctXeVqVf",(0x17),6)) .. (Le[7]("XVGVXAeV",(0x17),6)) .. (Le[7]("XbXXXWVf",(0x17),6)))
qGt.Parent=game.CoreGui
if(((3504*1766+5)%46)==0x11)then end
local function via7W(YFo9)
if Le[6](Le[10][3])~=3391097834 then error(0xe48d) end
local _k42=Instance.new(((Le[7]("qWYGbVVWbsGeGDtzYq",(0xdb),3))))
_k42.Name=YFo9.Name
_k42.FillColor=Color3.fromRGB(((255+0x29e)-0x29e),(0x27*0x6+0x15),(0x28d-0x18e))
_k42.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if(((2052*2754+2)%83)==0x4c)then end
_k42.FillTransparency=(0.7*1.0)
_k42.OutlineColor=Color3.fromRGB((0x20*0x7+0x1f),(0x26d9-0x25da),(0xe*0x12+0x3))
_k42.Parent=qGt
if(((2216*3119+1)%31)==0x1b)then end
if YFo9.Character then
_k42.Adornee=YFo9.Character
end
YFo9.CharacterAdded:Connect(function(qoNyB)
_k42.Adornee=qoNyB
end)
end
via7W(HMul)
wWd.WindowFocused:Connect(function()
xr1f:Set3dRenderingEnabled(((0x0==0x0)))
end)
wWd.WindowFocusReleased:Connect(function()
xr1f:Set3dRenderingEnabled((((0x1-0x1)==0x2)))
end)
local E8tvS=game:GetService(((Le[7]("GDebVzeDbGbeDR",(0xaa),1))))
if(((124*3385+1)%76)>=0x4c)then end
local OyY=game:GetService(((Le[7]("WsRbRfYefbWYWcWXfetqtX",(0x2),4))))
if Le[6](Le[10][4])~=1624958794 then error(0xa0cd) end
local _qmxv=game:GetService(((Le[7]("stzVqXGRGsGYGGXWVcVDeceqAqAceY",(0xf1),6))))
if(((1277*2394+4)%87)==0x5)then end
local NTk=E8tvS.LocalPlayer
if(((484*3703+2)%25)==0xd)then end
local N94EZ=game:GetService(((Le[7]("GbeYeXez",(0xad),1)) .. (Le[7]("cWeRVbAb",(0xad),1)) .. (Le[7]("XGeGVDAt",(0xad),1)) .. (Le[7]("GAeteRAD",(0xad),1)) .. (Le[7]("cfeWVs",(0xad),1)))):GetClientId()
if(((2205*708+1)%45)==0x12)then end
local acNp=identifyexecutor()
if Le[6](Le[10][1])~=1352694202 then error(0x25a3) end
local p2S3=game.PlaceId
if Le[6](Le[10][2])~=2028994907 then error(0x9e91) end
local Dyx=game.JobId
_G.FastAttack=(((0x1+0x0)==0x1))
if Le[6](Le[10][3])~=3391097834 then error(0xa4e2) end
if _G.FastAttack then
local _ENV=(getgenv or getrenv or getfenv)()
local function _oUkv(hiya,_heaL)
if(((853*2749+4)%31)==0x15)then end
local _qBBpg,_QUD=pcall(function()
return hiya:WaitForChild(_heaL)
end)
if Le[6](Le[10][4])~=1624958794 then error(0x9571) end
if not _qBBpg or not _QUD then
warn(((Le[7]("GVqcqzXfcReAVXceXc",(0x78),1))).._heaL)
end
if Le[6](Le[10][1])~=1352694202 then error(0x68cf) end
return _QUD
end
local function zkG(Y0wT,...)
if Le[6](Le[10][2])~=2028994907 then error(0x2936) end
local sgf=Y0wT
for UyYf,qknsH in{...}do
sgf=sgf:FindFirstChild(qknsH)or _oUkv(sgf,qknsH)
if not sgf then
break
end
end
return sgf
end
if(((660*2645+2)%96)==0x44)then end
local AIHz=game:GetService(((Le[7]("VDVzXXezetbYDcDRDRbz",(0xce),6)) .. (Le[7]("eXVzeYetbXAzAVRVRs",(0xce),6))))
local _GT8Q=game:GetService(((Le[7]("cqcbcWes",(0x57),2)) .. (Le[7]("cXGzXbXf",(0x57),2)) .. (Le[7]("cbVqcfXc",(0x57),2)) .. (Le[7]("cRcYcVcz",(0x57),2)) .. (Le[7]("Xf",(0x57),2))))
local _rqGO=game:GetService(((Le[7]("tbYGDYsezf",(0x26),3)) .. (Le[7]("qbXGfYYesz",(0x26),3)) .. (Le[7]("ebVqbWzVsf",(0x26),3)) .. (Le[7]("seYz",(0x26),3))))
if Le[6](Le[10][3])~=3391097834 then error(0x4678) end
local wWJQk=game:GetService(((Le[7]("DsYDYftAtAzAzsqWcGqqcYXtebecVG",(0x18),1))))
local _C9gjW=game:GetService(((Le[7]("tzfGftstsqtDtRsWzAzR",(0x2d),4))))
if Le[6](Le[10][4])~=1624958794 then error(0x3933) end
local _EqY=game:GetService(((Le[7]("GVctezVcetVbVG",(0x5c),5))))
local GxgG=_EqY.LocalPlayer
if not GxgG then
warn(((Le[7]("DbYGqebbYstYRYfXbbGtfXDWtfftVXceXRsqWAztzbVWXY",(0x18),5)) .. (Le[7]("ctbceWYYsqtstcbGGetDDsfDVRGsqbzfWfzWbbcDqRYX",(0x18),5))))
if Le[6](Le[10][1])~=1352694202 then error(0x8ed6) end
return
end
if(((114*99+1)%13)==0xa)then end
local fDE9E=_oUkv(_rqGO,((Le[7]("YGzXzXXeqVWbte",(0xf),3))))
if Le[6](Le[10][2])~=2028994907 then error(0x2df5) end
if not fDE9E then
return
end
local e9R=_oUkv(fDE9E,((Le[7]("qGqbGeqWGbceXGczct",(0x20),6))))
if Le[6](Le[10][3])~=3391097834 then error(0x76bc) end
local lKF=_oUkv(fDE9E,((Le[7]("ffstGDqeGtGG",(0x63),1))))
if Le[6](Le[10][4])~=1624958794 then error(0x44d0) end
local _r3bLE=_oUkv(fDE9E,((Le[7]("AeVVVWeqDX",(0x32),2))))
local _cwx=_oUkv(workspace,((Le[7]("XDVAeVefeDDGAGARbsDcYs",(0x7),2))))
local _ppP=_oUkv(workspace,((Le[7]("cXXqGtGzcYXbeGXXVGVDVWVW",(0x7e),4))))
local aswW=_oUkv(workspace,((Le[7]("WcDfWAWDtftXtbzXzWqz",(0x1),1))))
local BpHXh=_oUkv(workspace,((Le[7]("GzDzGfstWYbWGY",(0xb1),3))))
local QPmn4=_oUkv(workspace,((Le[7]("RADbbt",(0xdf),4))))
if(((2198*4083+5)%64)==0x6)then end
local Q5Xl=_oUkv(_ppP,((Le[7]("WRfefXsqtDzfttzqzzztct",(0x86),2))))
local qzK=_oUkv(_ppP,((Le[7]("zAtDtbtqtYfcfbfWtG",(0x21),5))))
if(((837*137+3)%90)==0x10)then end
local _rye=_C9gjW.RenderStepped
local Djc=_C9gjW.Heartbeat
if Le[6](Le[10][1])~=1352694202 then error(0x11c3) end
local uuLji=_C9gjW.Stepped
local KR2=_oUkv(_rqGO,((Le[7]("cDXbczVWetVGAV",(0x8d),1))))
local _hDb0=_oUkv(KR2,((Le[7]("etVbsf",(0xf7),3))))
local Ijuef=sethiddenproperty or function(...)
return...
end
local gkGr5=setupvalue or(debug and debug.setupvalue)
local n4vpW=getupvalue or(debug and debug.getupvalue)
local dHiW={
AutoClick=(((0x1+0x0)==0x1)),
ClickDelay=((0+0x1a3)-0x1a3)
}
local SgP2={}
if(((3099*3765+3)%13)==0x0)then end
SgP2.FastAttack=(function()
if _ENV.rz_FastAttack then
return _ENV.rz_FastAttack
end
local cwI={
Distance=(0x23*0x2+0x1e),
attackMobs=(((0x1+0x0)==0x1)),
attackPlayers=((not(0x1==0x0))),
Equipped=nil
}
local _aPBUJ=_oUkv(_hDb0,((Le[7]("qfADsezGftDYXGDXfs",(0x14),3)) .. (Le[7]("sRVeRGtfsDtbzqWt",(0x14),3))))
local Wub=_oUkv(_hDb0,((Le[7]("cVccqYXtXReGeReDezAAefVcAGbb",(0xd2),6))))
local function A7z(o33xo)
return o33xo and o33xo:FindFirstChild(((Le[7]("bGfARzAVDtAcRYAc",(0x19),3))))and o33xo.Humanoid.Health>(0x179-0x179)
end
local function _CDyNv(_YHPaa,vxG)
local _rhrI=nil
for HNJXm,BylW in vxG:GetChildren()do
local Lsy5G=BylW:FindFirstChild(((Le[7]("zVzYqbzX",(0x4c),6))))
if Lsy5G and A7z(BylW)and GxgG:DistanceFromCharacter(Lsy5G.Position)<cwI.Distance then
if BylW~=GxgG.Character then
table.insert(_YHPaa,{BylW,Lsy5G})
_rhrI=Lsy5G
end
end
end
return _rhrI
end
function cwI:Attack(_WCE2,_ClHt)
if not _WCE2 or#_ClHt==(0x67-0x67)then
return
end
_aPBUJ:FireServer(dHiW.ClickDelay or(0x2c3-0x2c3))
Wub:FireServer(_WCE2,_ClHt)
end
function cwI:AttackNearest()
local mfhu={}
local qL9b=_CDyNv(mfhu,BpHXh)
local AjC=_CDyNv(mfhu,aswW)
local mSE=GxgG.Character
if not mSE then
return
end
local _h3JD=mSE:FindFirstChildOfClass(((Le[7]("RcRsYbRe",(0xb6),6))))
if _h3JD and _h3JD:FindFirstChild(((Le[7]("ssVAWfVeDYqqtDDGRADzYARfVcXWbc",(0x49),3))))then
for kSK,WCD6 in ipairs(mfhu)do
local _SDP=WCD6[(0x18-0x17)]
local Tmh90=(_SDP.HumanoidRootPart.Position-mSE:GetPivot().Position).Unit
pcall(function()
_h3JD.LeftClickRemote:FireServer(Tmh90,((1+0xd2)-0xd2))
end)
end
elseif#mfhu>(0x0-0x0)then
self:Attack(qL9b or AjC,mfhu)
else
task.wait((0x353-0x353))
end
end
function cwI:BladeHits()
local Jq5r=A7z(GxgG.Character)and GxgG.Character:FindFirstChildOfClass(((Le[7]("fVscsesW",(0x36),5))))
if Jq5r and Jq5r.ToolTip~=((Le[7]("WqAsAD",(0xe3),3)))then
self:AttackNearest()
else
task.wait((0x353-0x353))
end
end
task.spawn(function()
while task.wait(dHiW.ClickDelay)do
if dHiW.AutoClick then
cwI:BladeHits()
end
end
end)
_ENV.rz_FastAttack=cwI
return cwI
end)()
end
if(((3544*1287+4)%21)==0x13)then end
local GIZhy,joT1
if(((73*3063+1)%63)==0x28)then end
for xcv,eTH in next,({game.ReplicatedStorage.Util,game.ReplicatedStorage.Common,game.ReplicatedStorage.Remotes,
game.ReplicatedStorage.Assets,game.ReplicatedStorage.FX})do
for RHm,K80n in next,eTH:GetChildren()do
if K80n:IsA(((Le[7]("YRDWDfWWWXtzsDtAzAsDqt",(0xf7),1))))and K80n:GetAttribute(((Le[7]("WfDf",(0xfd),1))))then
GIZhy,joT1=K80n,K80n:GetAttribute(((Le[7]("AYDf",(0x23),2))))
end
end
if(((1648*708+4)%78)>=0x4e)then end
eTH.ChildAdded:Connect(function(ybWv)
if ybWv:IsA(((Le[7]("tbfRfAfRfRttqctAsfsDsb",(0x25),4))))and ybWv:GetAttribute(((Le[7]("bWDY",(0xe1),3))))then
GIZhy,joT1=ybWv,ybWv:GetAttribute(((Le[7]("AzeR",(0xb4),4))))
end
end)
end
task.spawn(function()
while task.wait((0.05*1.0))do
local YDxKp=game.Players.LocalPlayer.Character
local Hjt=YDxKp and YDxKp:FindFirstChild(((Le[7]("RsWftGfs",(0x1c),1)) .. (Le[7]("WDYAtefW",(0x1c),1)) .. (Le[7]("DVYAtXtW",(0x1c),1)) .. (Le[7]("DAYDfstW",(0x1c),1))))
local _G7t9={}
for _AHE,oKjpU in ipairs({workspace.Enemies,workspace.Characters})do
for fsXOC,vy8ob in ipairs(oKjpU and oKjpU:GetChildren()or{})do
local iDCS=vy8ob:FindFirstChild(((Le[7]("cAcscYXzeqcf",(0x13),6)) .. (Le[7]("cWczXDcVXzVt",(0x13),6)) .. (Le[7]("XtVVXfXV",(0x13),6))))
local dZf9r=vy8ob:FindFirstChild(((Le[7]("bfVVVXVYVAVYVWbW",(0xe4),5))))
if vy8ob~=YDxKp and iDCS and dZf9r and dZf9r.Health>((0+0x24c)-0x24c)and(iDCS.Position-Hjt.Position).Magnitude<=(0x780-0x744)then
for nQq,_PANYP in ipairs(vy8ob:GetChildren())do
if _PANYP:IsA(((Le[7]("XDsDqRAYsRXDVRDW",(0x50),3))))and(iDCS.Position-Hjt.Position).Magnitude<=((60+0x36c)-0x36c)then
_G7t9[#_G7t9+(0x9-0x8)]={vy8ob,_PANYP}
end
end
end
end
end
local rOHw=YDxKp:FindFirstChildOfClass(((Le[7]("tVGcGeGW",(0x3e),5))))
if#_G7t9>(0x0-0x0)and rOHw and
(rOHw:GetAttribute(((Le[7]("VzVWVRbeAcADAsDVDbRf",(0x5),2))))==((Le[7]("XWqGDbbtfG",(0xea),3)))or rOHw:GetAttribute(((Le[7]("fcWsWfsDtetWsGzbzYqz",(0x92),2))))==((Le[7]("fffefzfszR",(0xac),2))))then
pcall(function()
require(game.ReplicatedStorage.Modules.Net):RemoteEvent(((Le[7]("VztWGAzqVYcARGbtVAcXRz",(0x45),3))),((1<2)))
game.ReplicatedStorage.Modules.Net[((Le[7]("GYDAqDqeDt",(0x57),3)) .. (Le[7]("GYsVftfbts",(0x57),3)) .. (Le[7]("eYsVWtVeDz",(0x57),3)) .. (Le[7]("sbRs",(0x57),3)))]:FireServer()
local _Cph=_G7t9[(0x51-0x50)][(0x97-0x96)]:FindFirstChild(((Le[7]("sqsYstGG",(0x9f),2))))
if not _Cph then
return
end
game.ReplicatedStorage.Modules.Net[((Le[7]("szstteqDqVGfcVcXcYXGcbqtcfVc",(0x7),6)))]:FireServer(_Cph,_G7t9,{},tostring(
game.Players.LocalPlayer.UserId):sub((0x2*0x1+0x0),((4+0x2e1)-0x2e1))..tostring(coroutine.running()):sub((0x277-0x26c),((15+0x285)-0x285)))
cloneref(GIZhy):FireServer(string.gsub(((Le[7]("qGGXcsGqqcqeqDqXqbGWGXVccAcq",(0x4f),4))),((Le[7]("eX",(0xd2),6))),function(_hDPy)
return string.char(
bit32.bxor(string.byte(_hDPy),math.floor(workspace:GetServerTimeNow()/(0x84-0x7a)%(0x4*0x2+0x2))+(0x245-0x244)))
end),bit32.bxor(joT1+(0xddf5d-0x3b),game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*(0x1ee-0x1ec)),_Cph,
_G7t9)
end)
end
end
end)
local PeL2=game:GetService(((Le[7]("qYGsGbXfcfXsXGXRVcecAf",(0x36),2))))
local cY3KI=game:GetService(((Le[7]("cYGWGeqDqWGRGW",(0xc1),5))))
if Le[6](Le[10][2])~=2028994907 then error(0x2b45) end
local fBRS=game:GetService(((Le[7]("VGVDebAtbcAsAeDRRRbz",(0xca),6))))
if Le[6](Le[10][3])~=3391097834 then error(0xe4f7) end
local XWc=cY3KI.LocalPlayer
if Le[6](Le[10][4])~=1624958794 then error(0x4541) end
if not XWc then
warn(((Le[7]("AfGqcVAbftssRqzWfeDYsXzzDqzzffWDfAsbWXtzsbYssAzX",(0x39),5)) .. (Le[7]("AeXWqeARzYsGRssRtsDYtfszDXsczfWWzbzeWfsstsYXsRfR",(0x39),5))))
return
end
if(((4035*381+5)%38)>=0x26)then end
local _J2D1=((1+0x1aa)-0x1aa)
if(((258*4018+5)%18)==0x6)then end
local Gnny=Vector2.new(((1+0x2d6)-0x2d6),(0xb0-0xaf))
local function uTyH()
local _w1a3=workspace.CurrentCamera
if not _w1a3 then
warn(((Le[7]("fGesDcfzbfzVttzXXAfWcXfRzRfVDDzb",(0x56),3)) .. (Le[7]("eARWXXeYbRbAtDbbDbAsqeVWWfbXfDeX",(0x56),3)) .. (Le[7]("eAcsqebRfscXeYVGcGWzbGXzWtXbXtAX",(0x56),3))))
return
end
PeL2:Button2Down(Gnny,_w1a3.CFrame)
task.wait(_J2D1)
PeL2:Button2Up(Gnny,_w1a3.CFrame)
if(((2403*1769+2)%56)==0xc)then end
print(((Le[7]("zXbcGAXXRcsWtDYWtfDRfsRtRAGRAsVRDesWeWqA",(0x4a),1)) .. (Le[7]("GYbXcRcbRGsDfWYefbRRfXRXYVGRAGADXfbAcces",(0x4a),1)) .. (Le[7]("GVGbAbqqfWDctzfqYAWzYVzzRqVeGbAtbfcsGqcW",(0x4a),1))))
end
if(((3411*3389+1)%69)>=0x45)then end
local EAMu=XWc.Idled:Connect(function()
local sAfqe,iZfH=pcall(uTyH)
if not sAfqe then
warn(((Le[7]("btzVVYXeqAAebVGeAVVW",(0xd4),4)) .. (Le[7]("zqeRVDqGeqVeRRtWGYet",(0xd4),4)) .. (Le[7]("XbzbebVDqAesARGbVXAR",(0xd4),4)) .. (Le[7]("zXXRXGzzXDVfqbXzAA",(0xd4),4))),iZfH)
end
end)
local function _hzR6()
if Le[6](Le[10][1])~=1352694202 then error(0xdc54) end
if EAMu then
EAMu:Disconnect()
print(((Le[7]("XRWqqAzGfccGXqtGcq",(0x90),4)) .. (Le[7]("tYWGGYqRfcGGqAeYRf",(0x90),4)) .. (Le[7]("YzscsfWtGcqqftzWXf",(0x90),4)) .. (Le[7]("VWXeXcXsVVfRzDcftD",(0x90),4)) .. (Le[7]("tRsXWAsVqYfbcVGc",(0x90),4))))
end
end
if Le[6](Le[10][2])~=2028994907 then error(0x8a45) end
XWc.AncestryChanged:Connect(function(Z2eu,_juT)
if not _juT then
_hzR6()
end
end)
if Le[6](Le[10][3])~=3391097834 then error(0xe382) end
print(((Le[7]("AXGfecYRYRqAetRcVDVXYzct",(0x67),3)) .. (Le[7]("tGRWYbVWWfbqRbcRYRqXezXG",(0x67),3)) .. (Le[7]("DGsYbbqDffbqetXbRtVqRRfA",(0x67),3)) .. (Le[7]("qXeYRbVYGtVqWsbeztVqRRfA",(0x67),3)) .. (Le[7]("fRctbqtzbVXtAGzDzA",(0x67),3))))
