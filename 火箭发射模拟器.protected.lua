--[[ This file is protected by ylw ]]
local kzi={}
kzi[1],kzi[2],kzi[3]=string.byte,string.char,table.concat
kzi[4]=(function()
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
kzi[6]=function(s)
local h=0
for i=1,#s do h=(h*131+kzi[1](s,i))%0x100000000 end
return h%0x100000000
end
kzi[5]={}
do local t="YsfbRzqVeDWtXGcA" for i=1,#t do kzi[5][kzi[1](t,i)]=i-1 end end
kzi[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=kzi[2](kzi[4](kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=kzi[2]((kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=kzi[4](kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)],(k*j)%256) o[j]=kzi[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=kzi[2]((kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=kzi[2](kzi[4](kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=kzi[5][kzi[1](s,i*2-1)]*16+kzi[5][kzi[1](s,i*2)] o[j]=kzi[2]((255-((e-(k+j*9)%256))%256)) end
end
return kzi[3](o)
end
kzi[8]={((kzi[7]("etVbVVqYzzzARbRVbfbRfGzGYtseAcbefAstGDGbXqtGXY",(0x20),6)) .. (kzi[7]("VXtqWAWRDDDYeVbebWfRfAbfzbYXYsYRbYcsGcGcXqXbtD",(0x20),6)) .. (kzi[7]("VWqGqeWzzXzezVRfVVfAftfWszRWAGYbAGAYcRsRXVXtXb",(0x20),6))),((kzi[7]("RzbfAfbsfGffYf",(0xaf),2))),((kzi[7]("VAGRDtes",(0xd6),3))),((kzi[7]("YYsqzXAYAWGR",(0x55),1))),((kzi[7]("GsXzXWXYeDAzXW",(0xcd),5))),((kzi[7]("scAVcRcGGDeGctActDefeXqGqVVGYfzWfDbcRAbRsAAcAeGqDAeWADAWeeeqDGqqbDzszsRWqzfzYssVYGWRAY",(0x69),1)) .. (kzi[7]("sbcfARccezGWWztetYXRDsqeVbVeRDqqffbXsVYbsqceAzXzAseWAAcXGRGAXDbYfcsVYzYcVeqcRWYssYcX",(0x69),1))),((kzi[7]("RzqzVzqs",(0x7f),5))),((kzi[7]("WYeADRtYWDWsDeeG",(0xb0),4))),((kzi[7]("XsXYtGtDtReXDVWYDYzA",(0x16),2))),((kzi[7]("bRbsbsfRfYsWYYffsVYf",(0x4f),6))),((kzi[7]("XWXVXVtWtqtYDqteDsVeVeDD",(0xd3),6))),((kzi[7]("zWRVYVRqRfbVsV",(0xc4),2))),((kzi[7]("ectAqARGWe",(0xbb),2)) .. (kzi[7]("XbVcVRWcqR",(0xbb),2)) .. (kzi[7]("DqeAtqVAVY",(0xbb),2)) .. (kzi[7]("VDzVWD",(0xbb),2))),((kzi[7]("sYAqAccRcXGfcX",(0x7),6))),((kzi[7]("szRbceGAfccAcDstGeWVYq",(0x18),2)) .. (kzi[7]("YqAYbzceXGfsGzGzYXWb",(0x18),2))),((kzi[7]("zXVzcDXYGAtqGt",(0xe9),3))),((kzi[7]("qqezWbGbAfRzeDGXWXWcWqebWVqY",(0x3e),3))),((kzi[7]("zXsqsVzYYsYffVcX",(0xc0),2))),((kzi[7]("eRDRecDzDfeGez",(0x9a),4))),((kzi[7]("qtfRsfzcqzzsbeqYqecXDfWb",(0x82),1))),((kzi[7]("YDYWYzAV",(0x88),2))),((kzi[7]("qfbesqVzfffDVGfYbARtfzfD",(0x42),5))),((kzi[7]("WYttDV",(0xc0),1))),((kzi[7]("ztVAzsbGRAVAcRDtDGXGeAGz",(0xa6),1))),((kzi[7]("YDYYcecbWqGDGDXGXGXqtctYtR",(0x3a),2))),((kzi[7]("tDWDAcAeteAc",(0x60),3))),((kzi[7]("qqsYbfqfYDYs",(0x3f),5)) .. (kzi[7]("qRbeYVqAYefb",(0x3f),5)) .. (kzi[7]("qqfcsYqAYfbb",(0x3f),5))),((kzi[7]("DAtbeYDXVzzGVbRszbbq",(0xc0),1))),((kzi[7]("ADGsWftWWttADsqAVzzR",(0x9e),1))),((kzi[7]("DtbRsDRAfVqcfRzGqWsbDzDs",(0x72),1))),((kzi[7]("eGcAXsetAtGXDAXcGYqRbWbqqXYzYfWY",(0xb1),5)) .. (kzi[7]("zzeXGbXRDeAbAWDGcDsAqRftYYqtbzbz",(0xb1),5))),((kzi[7]("XRtzWDDXDcWe",(0xf2),6)) .. (kzi[7]("tbXttsWVeADD",(0xf2),6)) .. (kzi[7]("tDWcWtDset",(0xf2),6))),((kzi[7]("AYDeeGGAtbeGGsDzqcXbqYqb",(0xf1),4))),((kzi[7]("qAfYsqzRYczqbYRWqV",(0x7d),1)) .. (kzi[7]("qbsYfDzqfWzRbAReVt",(0x7d),1)) .. (kzi[7]("qGfGYbDseAcqcWGz",(0x7d),1))),((kzi[7]("XDWbeGXAWVDe",(0xf),5)) .. (kzi[7]("XVtYDsXbtqtq",(0xf),5)) .. (kzi[7]("XqWbWRXXttWD",(0xf),5))),((kzi[7]("etfzRbVDsDbf",(0x58),4)) .. (kzi[7]("eVztzeVtfbbf",(0x58),4)) .. (kzi[7]("eDfVfRVeRVbV",(0x58),4)) .. (kzi[7]("eWbesGVtsqYG",(0x58),4)) .. (kzi[7]("eDbRbfVGffbX",(0x58),4))),((kzi[7]("WeDXDbWz",(0xf1),6))),((kzi[7]("ebWGDeDWVXeVeceDez",(0xbe),4))),((kzi[7]("DRDbzbeqDebq",(0x15),6))),((kzi[7]("qYzWeXRDseVVsbbWzAfAYqRG",(0x5f),2))),((kzi[7]("GbcsAVcqcRAbAfcfAX",(0x3f),5)) .. (kzi[7]("czGVAbczAAAsARAb",(0x3f),5))),((kzi[7]("GGXVXqtVtXDeWbWWDfDDqz",(0x1c),2))),((kzi[7]("bfqtqGsRbDRRAt",(0xda),6)) .. (kzi[7]("DefVVGqsYcqtzD",(0xda),6)) .. (kzi[7]("etzfffzqbWYqzG",(0xda),6)) .. (kzi[7]("zDzeseRtzGAt",(0xda),6))),((kzi[7]("sYYAYtYeAqGX",(0x83),2)) .. (kzi[7]("fsADYbAGYzct",(0x83),2)) .. (kzi[7]("YtYqADYbAD",(0x83),2))),((kzi[7]("WqDfDAeYeRqsqAVDqtqfzbbD",(0xe0),2))),((kzi[7]("tYcAXAtRXcWXGVssqGcRzsbWfVffYt",(0x95),3))),((kzi[7]("WqXDGeWDAAGqtYGVctttGbAA",(0x20),5))),((kzi[7]("secbtsYADqfWzYftWV",(0xd9),3))),((kzi[7]("GRDcDfXzDqzVtzVGqs",(0xd),4))),((kzi[7]("cYXYeRXstAqeDWWARc",(0x2b),6))),((kzi[7]("bsRYRbYWVDqWYbzsRqsszDzssetfDe",(0xeb),5))),((kzi[7]("zXYGARRcAfcYbXYGYefAGDGYfYXRcR",(0x85),4))),((kzi[7]("qDsesYztAesbRGsRYbbtYbcV",(0x78),4))),((kzi[7]("WsAzAReXGsbAVVfGYzzczDqYYzzAqs",(0x37),1))),((kzi[7]("WDYtqctDGDYcXWDeccGtReDcttzDqc",(0xf0),3))),((kzi[7]("sVGWssDetV",(0xe9),3)) .. (kzi[7]("cbcAtYtXRf",(0xe9),3)) .. (kzi[7]("VzWAcztDVY",(0xe9),3)) .. (kzi[7]("YRXWVbXeqV",(0xe9),3)) .. (kzi[7]("sGDYeXsY",(0xe9),3))),((kzi[7]("fGGcXzsAXbtsYAGDWzYYtbWXAYteDX",(0xb4),4))),((kzi[7]("cVXVettRtAqcDGeXzfVVDzbq",(0x17),6))),((kzi[7]("RAsDfczRfGfVzcYXzW",(0xd3),5))),((kzi[7]("VRsDsYVGfVYVRqsRbf",(0x47),5))),((kzi[7]("sfVDzYsDWAWD",(0xf9),5))),((kzi[7]("WzDebzqYVGsV",(0xf7),6))),((kzi[7]("tYceXADWYsYqRtbtYXfAzXqb",(0x48),1))),((kzi[7]("VsYqftqYAcAR",(0x71),4))),((kzi[7]("AfcRVcWAGYqsWAWcRVeRDsfG",(0xa),6))),((kzi[7]("WeeeGsqGqetXeezsWeVDRtDz",(0xa5),2))),((kzi[7]("GftfAttXXqcRWXWbGfVtDWtGVGqsWV",(0xba),2))),((kzi[7]("qRYtYtqbYW",(0xbf),5)) .. (kzi[7]("YXqGsAbzqW",(0xbf),5)) .. (kzi[7]("YebGqsYsYR",(0xbf),5)) .. (kzi[7]("qVsffe",(0xbf),5))),((kzi[7]("AeeADeXYtstbXVtftY",(0xd),5))),((kzi[7]("YWzqzXsAzfRRcetWDc",(0xf6),5))),((kzi[7]("RXsYszzVbDfczcsWqefbqcVYfRqcRW",(0xd3),5))),((kzi[7]("bcRWVqebYcYD",(0x2c),3)) .. (kzi[7]("RAcDAqGfsAbW",(0x2c),3)) .. (kzi[7]("eWXqDfVAGW",(0x2c),3))),((kzi[7]("tDDVqqVDVWze",(0xde),1))),((kzi[7]("XcqRqetXzczf",(0x15),4))),((kzi[7]("cqcbVeXXXYqs",(0x3e),6))),((kzi[7]("WYqWbVqXzYsXqAqbYb",(0xe0),6))),((kzi[7]("sqAzRbGqDYsRXsqYXDWAqADWfWYWWA",(0xf1),3))),((kzi[7]("qtbzYfbVstcVbWfcXcsAYbtbcecfDe",(0x75),6))),((kzi[7]("qfsXsWzbYV",(0x7e),4)) .. (kzi[7]("YezGYsYGRc",(0x7e),4)) .. (kzi[7]("fWYezeAXAR",(0x7e),4)) .. (kzi[7]("qRbRsXzzfq",(0x7e),4)) .. (kzi[7]("YG",(0x7e),4))),((kzi[7]("WGDbRVetezfXeqVDsY",(0xef),6))),((kzi[7]("bWqtzXcbtAtbXbttXDtVGbcD",(0xd0),1))),((kzi[7]("VesGszqGYqYVzXAssq",(0x68),4)) .. (kzi[7]("VWbXbqqXYfYqzWAXAY",(0x68),4))),((kzi[7]("cDeVDscfeceqARDVtf",(0x7f),5)) .. (kzi[7]("cqWWWWcfecDXAqDWDX",(0x7f),5))),((kzi[7]("tsYXWeWRAb",(0x7),2)) .. (kzi[7]("sftDDAAGDt",(0x7),2)) .. (kzi[7]("GzWRYbWtDs",(0x7),2)) .. (kzi[7]("WGYtXDXbAz",(0x7),2)) .. (kzi[7]("WeWeAWDW",(0x7),2))),((kzi[7]("RsssYqft",(0x3d),2)) .. (kzi[7]("YDbeAGXG",(0x3d),2)) .. (kzi[7]("YActbsAe",(0x3d),2)) .. (kzi[7]("bcGcXcfX",(0x3d),2)) .. (kzi[7]("GYGY",(0x3d),2))),((kzi[7]("VqVsbfzGVGszzfbsAt",(0xda),6)) .. (kzi[7]("WzDzbbebebszbczfAX",(0xda),6))),((kzi[7]("YbVGqXsX",(0x74),5)) .. (kzi[7]("qfzXsVRR",(0x74),5)) .. (kzi[7]("zAYeqeRf",(0x74),5)) .. (kzi[7]("YbqGVGss",(0x74),5)) .. (kzi[7]("qVqt",(0x74),5))),((kzi[7]("qYqeRcRDReRRRsfAsz",(0xbc),2)) .. (kzi[7]("zDzRRVzsRVRzsGfV",(0xbc),2))),((kzi[7]("RqYRqftsRcYXqWDW",(0xbe),3))),((kzi[7]("zYqqYVqsRbcXRzbXGssesftDsbYqDG",(0x7c),6))),((kzi[7]("zWtsRXzcDG",(0xb0),2)) .. (kzi[7]("tDRARXWzbG",(0xb0),2)) .. (kzi[7]("zWzbWczVRG",(0xb0),2)) .. (kzi[7]("qqtzRtzDWY",(0xb0),2)) .. (kzi[7]("qD",(0xb0),2))),((kzi[7]("WsGXAGtVGRGz",(0x22),5)) .. (kzi[7]("WsGXGRtDGRGs",(0x22),5)) .. (kzi[7]("WcGsXttDXYcR",(0x22),5))),((kzi[7]("zRffYXzDbz",(0x58),5)) .. (kzi[7]("stzsbcbAzD",(0x58),5)) .. (kzi[7]("fzfAzYbtbe",(0x58),5)) .. (kzi[7]("zWfGbAzzfX",(0x58),5)) .. (kzi[7]("Ys",(0x58),5))),((kzi[7]("fWRXzqsqWGDWAG",(0xbf),1)) .. (kzi[7]("RtzWYYqzDDcRDG",(0xbf),1)) .. (kzi[7]("RtbYVGVzcDDcWe",(0xbf),1))),((kzi[7]("DVqeqbeDzqbAVtfDRz",(0x48),4)) .. (kzi[7]("DtbsqqetfqsGVtfqfR",(0x48),4)) .. (kzi[7]("DXbzbYeGbWfYVWfDbb",(0x48),4))),((kzi[7]("AbceRsGzYGfGAAGesDtfWtYq",(0x16),2))),((kzi[7]("ztfDYXRWYcAe",(0x87),4)) .. (kzi[7]("ztYcsGRccVcf",(0x87),4)) .. (kzi[7]("ztYcfDRtsAGt",(0x87),4)) .. (kzi[7]("zDARAb",(0x87),4))),((kzi[7]("fcfztWcsAeWYcXGWeR",(0x65),6)) .. (kzi[7]("fXfVtcsWGfWfXYGVeq",(0x65),6))),((kzi[7]("zbWWVzWYWt",(0xf5),3)) .. (kzi[7]("WVDAGReRzc",(0xf5),3)) .. (kzi[7]("tsWXRsesqX",(0xf5),3)) .. (kzi[7]("bftWfRsbet",(0xf5),3)) .. (kzi[7]("RXeVtRAG",(0xf5),3))),((kzi[7]("WtRbqbzcfD",(0x8),6)) .. (kzi[7]("RcVVVfbbzc",(0x8),6)) .. (kzi[7]("tRqXbXqbVV",(0x8),6)) .. (kzi[7]("DDDRft",(0x8),6))),((kzi[7]("WWWzqqDstsRDeqqzfA",(0xe),6)) .. (kzi[7]("GzGYqVXbVtRtVfeqbY",(0xe),6))),((kzi[7]("zDzRszRYqYAebWbtGG",(0xbd),6)) .. (kzi[7]("eRVAsqVffWAWfsbzGA",(0xbd),6))),((kzi[7]("fcftsDAA",(0xa6),2)) .. (kzi[7]("bqsXsVsq",(0xa6),2)) .. (kzi[7]("bqYcsesf",(0xa6),2)) .. (kzi[7]("fDsXfqsX",(0xa6),2)) .. (kzi[7]("sf",(0xa6),2))),((kzi[7]("GXccWbWRAWXWsAGsWV",(0xc3),3)))}
do
local ok3,b=pcall(function() return kzi[1]("A",1)==65 and kzi[2](66)=="B" and kzi[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5eb6) end
end
kzi[10]={"4f5248b0220eb","396096e2062f2b5268abbd4ee","be447efecf9a132740d4e","59052f4fc09af6d8902","e9c2f9d36126398e243782e1c35"}
if kzi[6](kzi[10][1])~=245572832 or kzi[6](kzi[10][2])~=3035771198 or kzi[6](kzi[10][3])~=4292531959 or kzi[6](kzi[10][4])~=3604975743 or kzi[6](kzi[10][5])~=69245614 then error(0xe401) end
kzi[11]=loadstring or load
local yzaG8=(kzi[11])(game:HttpGet((kzi[8][1])))()
local wWl=yzaG8:CreateWindow({
Title=(kzi[8][2]),
Icon=(kzi[8][3]),
Author=(kzi[8][4]),
Folder=(kzi[8][5]),
Background=(kzi[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xf*0x26+0xa),(0xdc*0x2+0x14)),
Transparency=(0.0+0x1-0x1),
Theme=(kzi[8][7]),
SideBarWidth=((200+0x154)-0x154),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if kzi[6](kzi[10][1])~=245572832 then error(0x2a1c) end
local YKU=wWl.UIElements.Main
if YKU then
local _sYF=Instance.new((kzi[8][8]))
if kzi[6](kzi[10][2])~=3035771198 then error(0xb03c) end
_sYF.Name=(kzi[8][9])
if kzi[6](kzi[10][3])~=4292531959 then error(0x4429) end
_sYF.Thickness=(1.5*1.0)
_sYF.Color=Color3.fromRGB((0x32b-0x2ef),(0x18*0x6+0x6),(0x7*0x24+0x3))
_sYF.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local XPSE=Instance.new((kzi[8][10]))
XPSE.Name=(kzi[8][11])
XPSE.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x370-0x370),Color3.fromRGB((0x1838-0x1770),((235+0x159)-0x159),((255+0x2c5)-0x2c5))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x34c-0x2d4),(0x164-0xa6),(0x2f6-0x1f7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x10f-0xe7),((130+0x11)-0x11),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x26c-0x258),(0x38e-0x348),(0xd*0xf+0x5))),
ColorSequenceKeypoint.new((0xc5-0xc4),Color3.fromRGB((0x5*0x1+0x3),((20+0xe2)-0xe2),(0xc*0x2+0x24)))
})
if(((1609*1613+3)%38)>=0x26)then end
XPSE.Enabled=((1<2))
XPSE.Offset=Vector2.new((0x2ec-0x2ec),(0x78-0x78))
if(((45*2713+2)%92)>=0x5c)then end
_sYF.Parent=YKU
if(((3394*1196+2)%75)==0x18)then end
XPSE.Parent=_sYF
task.spawn(function()
local QgOq=(0x5f0-0x5c8)
while YKU and YKU.Parent do
task.wait((0.01+0x0))
XPSE.Rotation=(XPSE.Rotation+QgOq*(0.1+0x0))%(0x83*0x2+0x62)
end
end)
end
if kzi[6](kzi[10][4])~=3604975743 then error(0xa1ed) end
wWl:EditOpenButton({
Title=(kzi[8][12]),
Icon="",
CornerRadius=UDim.new((0x1fb-0x1fb),((16+0x2df)-0x2df)),
StrokeThickness=(0x2a-0x28),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x38-0x38),Color3.fromRGB((0xb*0x12+0x2),(0x4*0x3a+0x3),(0x60*0x2+0x3f))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x147)-0x147),((170+0x272)-0x272),((255+0x13c)-0x13c))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0xf2-0xd4),(0xa50-0x9e2),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0x2a4-0x2a3),Color3.fromRGB((0x3*0x2+0x4),(0xa*0x3+0x0),(0x20*0x2+0x10)))
}),
Draggable=(((2-1)==0x1)),
})
wWl:Tag({
Title=(kzi[8][13]),
Color=Color3.fromHex((kzi[8][14]))
})
wWl:Tag({
Title=(kzi[8][15]),
Color=Color3.fromHex((kzi[8][16]))
})
wWl:Tag({
Title=(kzi[8][17])..os.date((kzi[8][18])),
Color=Color3.fromHex((kzi[8][19]))
})
local _jMLbJ=wWl:Tab({Title=(kzi[8][20]),Icon=(kzi[8][21])})
local gEKg=wWl:Tab({Title=(kzi[8][22]),Icon=(kzi[8][23])})
if kzi[6](kzi[10][5])~=69245614 then error(0x1b85) end
local _AoyFl=wWl:Tab({Title=(kzi[8][24]),Icon=(kzi[8][25])})
wWl:SelectTab(((1+0x22d)-0x22d))
local TQu=_jMLbJ:Section({Title=(kzi[8][26]),Collapsible=(((0x1-0x1)==0x2))})
if kzi[6](kzi[10][1])~=245572832 then error(0x4d14) end
_jMLbJ:Keybind({
Title=(kzi[8][27]),
Desc=(kzi[8][28]),
Value=(kzi[8][29]),
Callback=function(sMg)
wWl:Toggle()
end,
})
TQu:Button({
Title=(kzi[8][30]),
Desc=(kzi[8][31]),
Callback=function()
for RIMzQ=(0x1c-0x1b),(0xb4-0xa0)do
local _hOVJI={[(0x244-0x243)]=RIMzQ}
game:GetService((kzi[8][32])).Promote:FireServer(unpack(_hOVJI))
end
yzaG8:Notify({Title=(kzi[8][33]),Content=(kzi[8][34]),Duration=((3+0x336)-0x336)})
end
})
if(((667*167+6)%38)>=0x26)then end
getgenv().AutoScoop=((not(0x0==0x0)))
if kzi[6](kzi[10][2])~=3035771198 then error(0x1bb3) end
TQu:Toggle({
Title=(kzi[8][35]),
Desc=(kzi[8][36]),
Callback=function(_hO7)
getgenv().AutoScoop=_hO7
if _hO7 then
task.spawn(function()
while getgenv().AutoScoop do
local As4=game.Players.LocalPlayer.Character
if As4 then
for N9UM9,_M8Uuq in pairs(As4:GetChildren())do
if _M8Uuq:IsA((kzi[8][37]))and _M8Uuq.Name==(kzi[8][38])then
_M8Uuq:Activate()
end
end
end
task.wait()
end
end)
end
end
})
local qeoBq=_jMLbJ:Section({Title=(kzi[8][39]),Collapsible=(((1+1)==0x1))})
if kzi[6](kzi[10][3])~=4292531959 then error(0x839b) end
qeoBq:Button({
Title=(kzi[8][40]),
Callback=function()
game:GetService((kzi[8][41])):WaitForChild((kzi[8][42])):FireServer()
end
})
if kzi[6](kzi[10][4])~=3604975743 then error(0x6b37) end
qeoBq:Button({
Title=(kzi[8][43]),
Callback=function()
game:GetService((kzi[8][44])):WaitForChild((kzi[8][45])):FireServer()
end
})
if(((604*3804+4)%18)==0x0)then end
local _SBvk=gEKg:Section({Title=(kzi[8][46]),Collapsible=(((1+1)==0x1))})
_SBvk:Button({Title=(kzi[8][47]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(123.15931701660156+0x1-0x1),(2.7371432781219482+0x0),(3.491959810256958+0x0))
end})
if kzi[6](kzi[10][5])~=69245614 then error(0xb048) end
_SBvk:Button({Title=(kzi[8][48]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(76.13252258300781*1.0),(170.55825805664062*1.0),-(60.4516716003418+0x0))
end})
if(((2482*304+5)%35)>=0x23)then end
_SBvk:Button({Title=(kzi[8][49]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(66.51714324951172+0x0),(720.4866333007812+0x1-0x1),-(5.391753196716309*1.0))
end})
if(((3171*3799+1)%22)>=0x16)then end
_SBvk:Button({Title=(kzi[8][50]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(34.2462043762207+0x0),(1429.4990234375+0x1-0x1),(1.3739361763000488*1.0))
end})
_SBvk:Button({Title=(kzi[8][51]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((6.5361199378967285+0x0),(3131.249267578125+0x0),-(29.759048461914062+0x0))
end})
if kzi[6](kzi[10][1])~=245572832 then error(0xaefc) end
_SBvk:Button({Title=(kzi[8][52]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(7.212917804718018+0x0),(5016.341796875*1.0),-(19.815933227539062+0x1-0x1))
end})
_SBvk:Button({Title=(kzi[8][53]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((68.43186950683594+0x1-0x1),(6851.94091796875*1.0),(7.890637397766113+0x1-0x1))
end})
_SBvk:Button({Title=(kzi[8][54]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((49.92888641357422+0x1-0x1),(8942.955078125+0x0),(8.674375534057617*1.0))
end})
_SBvk:Button({Title=(kzi[8][55]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((54.44503402709961+0x0),(11270.0927734375*1.0),-(1.273137092590332*1.0))
end})
if(((2923*3810+1)%82)==0x1f)then end
_SBvk:Button({Title=(kzi[8][56]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(11.579089164733887+0x0),(15295.6318359375*1.0),-(27.54974365234375+0x1-0x1))
end})
_SBvk:Button({Title=(kzi[8][57]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(14.601255416870117+0x1-0x1),(18410.9609375*1.0),(0.9418511986732483*1.0))
end})
_SBvk:Button({Title=(kzi[8][58]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(3.272758960723877*1.0),(22539.494140625*1.0),(63.283935546875+0x1-0x1))
end})
if(((2077*357+5)%40)==0x0)then end
_SBvk:Button({Title=(kzi[8][59]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(45.515689849853516+0x0),(27961.560546875*1.0),-(7.358333110809326+0x0))
end})
if kzi[6](kzi[10][2])~=3035771198 then error(0xcc86) end
_SBvk:Button({Title=(kzi[8][60]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(2.7595248222351074+0x1-0x1),(33959.98828125*1.0),(53.93095397949219+0x1-0x1))
end})
local p2mT=_AoyFl:Section({Title=(kzi[8][61]),Collapsible=((not(0x1==0x0)))})
local _iXQ8={
{name=(kzi[8][62]),id=(0x1c1-0x1c0)},
{name=(kzi[8][63]),id=(0x35e-0x35c)},
{name=(kzi[8][64]),id=(0x1af-0x1ac)},
{name=(kzi[8][65]),id=(0x2f6-0x2f2)},
{name=(kzi[8][66]),id=(0x1e6-0x1e1)},
{name=(kzi[8][67]),id=(0x5*0x1+0x1)},
{name=(kzi[8][68]),id=(0x7*0x1+0x0)},
{name=(kzi[8][69]),id=(0x6*0x1+0x2)},
{name=(kzi[8][70]),id=(0x6c-0x63)},
{name=(kzi[8][71]),id=(0x9*0x1+0x1)},
}
if kzi[6](kzi[10][3])~=4292531959 then error(0x86e4) end
for _hsKru,_hPH5 in ipairs(_iXQ8)do
p2mT:Button({
Title=_hPH5.name,
Callback=function()
game:GetService((kzi[8][72])).BuyRocket:InvokeServer((kzi[8][73]),_hPH5.id)
end
})
end
if(((1999*2945+5)%13)==0xc)then end
local Y0Wte=_AoyFl:Section({Title=(kzi[8][74]),Collapsible=(((2-1)==0x1))})
if(((3710*847+2)%60)==0x0)then end
local Kjl={
{name=(kzi[8][75]),id=(0x6f-0x6e)},
{name=(kzi[8][76]),id=(0x235-0x233)},
{name=(kzi[8][77]),id=((3+0x284)-0x284)},
{name=(kzi[8][78]),id=(0x3*0x1+0x0)},
{name=(kzi[8][79]),id=(0x2*0x2+0x0)},
{name=(kzi[8][80]),id=(0x9b-0x96)},
{name=(kzi[8][81]),id=(0x5*0x1+0x1)},
{name=(kzi[8][82]),id=((7+0xac)-0xac)},
{name=(kzi[8][83]),id=(0x3*0x2+0x2)},
{name=(kzi[8][84]),id=((9+0xe5)-0xe5)},
{name=(kzi[8][85]),id=(0x2*0x5+0x0)},
{name=(kzi[8][86]),id=(0xa*0x1+0x1)},
{name=(kzi[8][87]),id=(0x114-0x108)},
}
for _cl7m,_uYaAh in ipairs(Kjl)do
Y0Wte:Button({
Title=_uYaAh.name,
Callback=function()
game:GetService((kzi[8][88])).BuyItem:InvokeServer((kzi[8][89]),_uYaAh.id)
end
})
end
if kzi[6](kzi[10][4])~=3604975743 then error(0xe8ec) end
local NUzZk=_AoyFl:Section({Title=(kzi[8][90]),Collapsible=((not(0x1==0x0)))})
if kzi[6](kzi[10][5])~=69245614 then error(0xb076) end
local _Tp0D={
{name=(kzi[8][91]),id=(0x13e-0x13d)},
{name=(kzi[8][92]),id=(0x2*0x1+0x0)},
{name=(kzi[8][93]),id=(0x2*0x1+0x1)},
{name=(kzi[8][94]),id=(0x2*0x2+0x0)},
{name=(kzi[8][95]),id=((5+0x2e7)-0x2e7)},
{name=(kzi[8][96]),id=(0xbd-0xb7)},
{name=(kzi[8][97]),id=(0x4*0x1+0x3)},
{name=(kzi[8][98]),id=(0x78-0x70)},
{name=(kzi[8][99]),id=(0x4*0x2+0x1)},
{name=(kzi[8][100]),id=(0x50-0x46)},
{name=(kzi[8][101]),id=(0x72-0x67)},
{name=(kzi[8][102]),id=(0x6b-0x5f)},
}
for qxJBh,K0K5T in ipairs(_Tp0D)do
NUzZk:Button({
Title=K0K5T.name,
Callback=function()
game:GetService((kzi[8][103])).BuyFuelScoop:InvokeServer((kzi[8][104]),K0K5T.id)
end
})
end
