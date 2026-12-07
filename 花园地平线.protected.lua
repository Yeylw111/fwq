--[[ This file is protected by ylw ]]
local k9q1,lhspp,NKl=string.byte,string.char,table.concat
local vKJY=(function()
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
local function J5J(s)
local h=0
for i=1,#s do h=(h*131+k9q1(s,i))%0x100000000 end
return h%0x100000000
end
local _G5Jf4={}
do local t="czsqbeYXRGVDtWfA" for i=1,#t do _G5Jf4[k9q1(t,i)]=i-1 end end
local hCis={}
local function _r7Ml(s,k)
local c=hCis[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=lhspp(vKJY(_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)],(k+i*13)%256)) end
c=NKl(o)
hCis[k..":"..s]=c
return c
end
local E23={}
local function iUl(s,k)
local c=E23[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=lhspp((_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)]-(k+j*7)%256)%256) end
c=NKl(o)
E23[k..":"..s]=c
return c
end
local _FyQ={}
local function _Mizj(s,k)
local c=_FyQ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=vKJY(_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)],(k*j)%256) o[j]=lhspp((t%16)*16+(t-t%16)//16) end
c=NKl(o)
_FyQ[k..":"..s]=c
return c
end
local GqF={}
local function OZzp(s,k)
local c=GqF[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=lhspp((_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)]+(k+i*5)%256)%256) end
c=NKl(o)
GqF[k..":"..s]=c
return c
end
local Gt9CP={}
local function _tUm2(s,k)
local c=Gt9CP[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=lhspp(vKJY(_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)],(k*2+i*3)%256)) end
c=NKl(o)
Gt9CP[k..":"..s]=c
return c
end
local reET={}
local function _FGKJ9(s,k)
local c=reET[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_G5Jf4[k9q1(s,i*2-1)]*16+_G5Jf4[k9q1(s,i*2)] o[j]=lhspp((255-((e-(k+j*9)%256))%256)) end
c=NKl(o)
reET[k..":"..s]=c
return c
end
local nTGi6={(OZzp("RqRVReXtXVqtstsXYebAYczsbYbqbGqRbcsRqYsAztsbzc",(0xe0)) .. OZzp("RVRbReXzXeXYsDeDYseDzRqWbbeqbzbXAtAXAsfDfbfzzA",(0xe0)) .. OZzp("RcXtRbqDYAYXefetYYzWeYbebRbRcbqWstsAsAfVsDsVsz",(0xe0))),(_r7Ml("fAWeWbVtAXDWGb",(0x96))),(_Mizj("RXVfYXAA",(0xa8))),(_Mizj("zqDRcADceDtc",(0xe6))),(_Mizj("VRAGWRsfscXseY",(0x92))),(_FGKJ9("VYWRtWtbDDYtYfeRYqYYRXbcqeqRYbsXcDcAAVAtAesbzDcXteDADsVGVt",(0xc)) .. _FGKJ9("VDVcGWRRRqDbYtYRYXesRXqVbcqVsWszezcbcRccfVsbWqfctYccDXDtVD",(0xc)) .. _FGKJ9("GXRXXtDeVzGAGeRVRsXeYDYYYseqbXbcqWcYARAsWDWetVDRDXDGDe",(0xc))),(_Mizj("cfVWbVYV",(0x2e))),(OZzp("bbqqqRebbWbeqtqz",(0xc))),(OZzp("sXbtecqDsbbcqGqzsRzW",(0x16))),(OZzp("GzRcXGGARGRXRXXfRsRq",(0xbf))),(_FGKJ9("VYVqVqGYGsRtXsGbYWebebXe",(0xaf))),(OZzp("XXRDRVRsqXYDXs",(0xd0))),(_FGKJ9("ADAeVDfetfRWtWWAXb",(0x52)) .. _FGKJ9("AGcDVGtAtYRADYDeXe",(0x52))),(iUl("bqbWqeqAsXqzcX",(0xdd))),(OZzp("VcqWeARfqAbtXAqzbcXcqAqbYqqzqz",(0x43))),(_Mizj("WffzRqRRGeGstG",(0xfb))),(iUl("qAesteVzftDsRtWbXbYGDfYeRRVG",(0xbd))),(_tUm2("XcczXYXDctbGbscf",(0x29))),(OZzp("bsesbteqecbDbq",(0xdc))),(_r7Ml("ttDqtVDXWqteGcqesV",(0x1c))),(OZzp("eteDbfbtqGbq",(0x12))),(iUl("zsfVqtWXttseWetzzqWVDzAt",(0xf))),(OZzp("szWctfzzfqDcccDGGWAsRAVV",(0xc3)) .. OZzp("scDVWRcfVftXccVGtYAqGbDR",(0xc3))),(_tUm2("ceqbqVsXcbzYzb",(0x29))),(OZzp("zqqXsAsYsVsDcszGcGzzzsct",(0x2b))),(OZzp("XYGqRDRAXDXVXzXXXXbGYYefeXeeeb",(0xd5))),(_tUm2("RzVWDWVbDcVDVARfGqRDRVGVGG",(0xe3))),(iUl("VYGDGzRtRReARzXeYqYceeeWbWbGsc",(0xc9))),(_tUm2("AYWzVeVzVD",(0x5c))),(_Mizj("fsqffVtVbRGcfeGseYsttWzt",(0x42))),(OZzp("zVtGtXcVWtVGARVsDXfGRt",(0xca)) .. OZzp("tXzztDVYceGADWAqGqVtfb",(0xca)) .. OZzp("teWVctVADqAfDzVVffDsGW",(0xca))),(_Mizj("zAXtRADVGDYRsV",(0x1f))),(_tUm2("zqszqXsYsbqqqsssqt",(0x9f)) .. _tUm2("sezXqqseqAqzqbqq",(0x9f))),(_Mizj("ADDtttcAfAfqDcesDsVeAbAb",(0xd1))),(_Mizj("VGVYzbeqXsXfbtcVzD",(0x2e))),(_r7Ml("fqtttRDeDDGetfVRYWXcbY",(0x93))),(iUl("XReqVXbqqqGe",(0xa5)) .. iUl("XtXtVGqDeGGb",(0xa5)) .. iUl("eqYsVRYVYtGc",(0xa5)) .. iUl("eceDVYYqqtGq",(0xa5))),(OZzp("bRYzYWYRYcYccXqebsqWqX",(0xf6))),(_Mizj("qbbYARXGfRYfczqseY",(0x62))),(_FGKJ9("GqRGRcRGDqetesbAbzeX",(0x9e))),(iUl("VcGVGqXVbcGsRbXWYGeAYWeceVeesW",(0xd3))),(_FGKJ9("eebDbsbDXezAzbcDAAccftfzcc",(0x45))),(_FGKJ9("YceYbWeYRcsqzAzYcVAAceAtzY",(0x50))),(iUl("DcVVVqRVecGRGYXtRzXteV",(0xff))),(OZzp("ADsesczXcDtzfAAtAXAz",(0x41))),(_r7Ml("VfYYYebYzcYfsAqscc",(0xef))),(_FGKJ9("GDGzRRGzDDefYReDbAeX",(0xa6))),(_Mizj("GfcYGfXeDVsYbfqYXfcYVt",(0x88))),(_r7Ml("RXRRRbGqsDbDbceXeD",(0xca))),(OZzp("GcVVVVGsVcGYbsXcXWXRXs",(0xbb))),(_r7Ml("AeVsDsDARDGcYzqzbWbfeWsz",(0xa9))),(OZzp("qqeqbDeqbfecAsscsWsRss",(0xb))),(iUl("XAXGXseGzAYXYcbtecqWzX",(0xce))),(_tUm2("ecbzbWbzbYctXteXecet",(0xd))),(iUl("VqGWGYXWbqGcRbRcXGYzqt",(0xf2))),(_FGKJ9("stDbtGYeDGDGbXGVGeqcXGbYze",(0xf2))),(_Mizj("tfVWsRAAscWXGzqcAszXGeYz",(0xef))),(_Mizj("WGRfqGRDbfzVDGsf",(0xb0)) .. _Mizj("WfXVeRAfDGDDqfWR",(0xb0)) .. _Mizj("RDbDYfVVRDGffVzR",(0xb0)) .. _Mizj("sGVfDVtRVfRRYRsf",(0xb0)) .. _Mizj("WGAVsfzRYVzfAR",(0xb0))),(_tUm2("zzsqqGscsYqz",(0x20)) .. _tUm2("ssqsstsRztsY",(0x20)) .. _tUm2("stqbsRsDsV",(0x20))),(_r7Ml("zcsVqzcYcsfYWefDtAWGDcVs",(0x35))),(OZzp("ADzDzqAA",(0x50)) .. OZzp("zqcXzbcz",(0x50)) .. OZzp("Afcfzcct",(0x50)) .. OZzp("AbzVcYcG",(0x50))),(_FGKJ9("bcqRqYbssRzfzezf",(0x69))),(_tUm2("DAWWAXRefGtfRtfVAqGXfGts",(0xaa))),(iUl("DzGDVsGRGGRf",(0x14))),(_r7Ml("WYttAsRcARWXYVcWzceDbAez",(0x31))),(_tUm2("ztYceXfeGzDRffGeDtAtGDGGARDDGXtqVAVG",(0xfb)) .. _tUm2("zceXYXfbGcRcfWGVVXAtGRRYAsGtVAtqGeVt",(0xfb)) .. _tUm2("ztYtecfXGeRYfWRcGRAzVADWAsGtVAtqGsGY",(0xfb)) .. _tUm2("zzesezfbRGRVfWGsVDAsRcVtAGGWGttzDWRb",(0xfb))),(_Mizj("XfRWcVcD",(0x2e)) .. _Mizj("AAGtYVDR",(0x2e)) .. _Mizj("AADAzVXR",(0x2e)) .. _Mizj("tfGtXDWR",(0x2e)) .. _Mizj("XR",(0x2e))),(_tUm2("bWbXbRbXeAbDXbbsesebbGqq",(0xe))),(_Mizj("zqeDzzGRetAYzWAeXDDszRcq",(0x87))),(_FGKJ9("AcfYfqfXWqfYDGDYDYVGGWDW",(0xf8))),(_Mizj("fVVYAsRffR",(0x3c))),(_tUm2("DsGARbGb",(0xf2))),(_Mizj("AfWtRDqD",(0x6e))),(_Mizj("WeRVfqGRfq",(0x37))),(_r7Ml("fGtGVXVsGYRXDWYXXe",(0xa1)) .. _r7Ml("tYWbDVGtRtRDGGXz",(0xa1))),(OZzp("GRDqVsGR",(0xb8))),(_Mizj("bVWAWzGY",(0xc3))),(iUl("fWfXfctXRWWVtftVtqVDRY",(0x3c))),(_tUm2("sXeGYRXeXX",(0x2))),(_FGKJ9("DAXbVVDAeDVAVAqW",(0x1e)) .. _FGKJ9("XfVtGVYYGbRbbXVe",(0x1e)) .. _FGKJ9("WeVAYfDWGVezVDRt",(0x1e))),(_tUm2("DYGGRGRtYfXcsXeGYRXeXX",(0x79))),(iUl("WGWqttDqXGtcDWDqRc",(0x36))),(_Mizj("ztRXzfRVqbbDWscWAbXW",(0x89))),(_tUm2("stAYAXfGAtftAbfYfefqDWAqtYtqtW",(0x3e))),(_FGKJ9("DsVRGAVRWsXtXzYReteWbGqfeW",(0xa2))),(_r7Ml("DAYAXsecbqezsbstbeszzVfGAW",(0xf0))),(_Mizj("zzVbWDzWtzVRDfRsAGqtsc",(0x65))),(_tUm2("zssYsGqcqVbsqYcWcfcV",(0xa8))),(_FGKJ9("zecDcscDqefXWctDWA",(0x29))),(_r7Ml("fAVWDXDfGRWGeeXYbebG",(0xab))),(OZzp("cAsGqzzAsXzetAAWcVceAA",(0x2e))),(_FGKJ9("cbAVAzAVsbtfDWDWWc",(0x18))),(_Mizj("GDXcqGRWcqDtWbtVYsGRDs",(0xb7))),(_Mizj("AsDqbcXsXVAAVtzWzVbDRRAD",(0xcf))),(_Mizj("GWqtVADWzeqzzsfqceYbbe",(0x71))),(iUl("YeeAeRqAcebWbYqsqYsqAW",(0xb4))),(OZzp("WtfDAqfXfVGYtbWztttY",(0x6c))),(_tUm2("VVRWGWRcGVRtWDVWYbYzYq",(0x73))),(OZzp("VWbXYeGDqDebRWstqA",(0x36)) .. OZzp("VWXbYRGWeRqGRtbAsW",(0x36))),(_r7Ml("fzGeVDtGDXfcDzAGAbGVsWzVbzztsfsWbbYtzVbDVDAWGVVGVXfV",(0xfb)) .. _r7Ml("GVAzGfRAWbAWADRXtGtWYesDsReXctYVqcezeezDDcRqtfDbfVVR",(0xfb)) .. _r7Ml("RsDWtYGqGtVcWYfsGeAeqVXAsqzDeDXtYGcsYRXDetXebGbX",(0xfb))),(_tUm2("sAfffbAzffAtfs",(0x3e))),(OZzp("VbDsDRVAVXGt",(0xa9)) .. OZzp("DqtzVWVXGzVW",(0xa9)) .. OZzp("tzDAVGVVVq",(0xa9))),(_r7Ml("YceVszqYzszYteADAAtGtcDs",(0x25))),(_FGKJ9("tzVGGWDG",(0x1)) .. _FGKJ9("DAVRDzVz",(0x1)) .. _FGKJ9("DbVtVVDY",(0x1)) .. _FGKJ9("DXDYGftc",(0x1))),(OZzp("GfGeGqGqbD",(0xcd))),(_Mizj("cDYXffWYcA",(0x8))),(OZzp("WtWqWzWzRD",(0x8f))),(_Mizj("WeqAVtAVzG",(0x1e))),(OZzp("qcsXsesefz",(0x3b))),(iUl("zebtbcqYqq",(0xbc))),(iUl("bRbWbfzV",(0xcb)) .. iUl("bDbGbRbc",(0xcb)) .. iUl("eDbAbRsb",(0xcb)) .. iUl("eDesqVss",(0xcb))),(OZzp("GXGqeARWRGXAYfXz",(0xb2))),(_FGKJ9("DWDeDqDAVeGDGsGD",(0xe6))),(_FGKJ9("qGqqsesWsszszczGfAfDfeAR",(0x40))),(_tUm2("WAAfAVfttAADWGWc",(0x46))),(_FGKJ9("RA",(0xa7))),(_r7Ml("YszccfebqbYqqWXzetzVRzRA",(0x7d))),(_FGKJ9("fWzAqGtAztAfDeefADWsGs",(0x70)) .. _FGKJ9("sbqeWDqYsfDtAtWXVYWGff",(0x70)) .. _FGKJ9("zAcDtRsefbVAAbAbGq",(0x70))),(_r7Ml("XcbzeDqfqzzqzW",(0x13))),(iUl("sesbsczWcDAz",(0x98)) .. iUl("qYcfzRzszVcc",(0x98)) .. iUl("sczDcfzRcf",(0x98))),(_tUm2("GeVAVcDAVXDqGtVVDVRtGzGD",(0x62))),(_tUm2("AfWeWAWVActRWVVADY",(0x55))),(OZzp("bbqDqGqGAz",(0x27))),(_r7Ml("cbfWfzfAGV",(0x67))),(_r7Ml("bXsRqfsVeR",(0x2a))),(_Mizj("RcWDRqRRsc",(0x27))),(iUl("cAbXqDqzsf",(0xb7))),(_Mizj("fGbAXctsRe",(0x82))),(OZzp("AWsezRcXcAcD",(0x46)) .. OZzp("zfzbAWzezczc",(0x46)) .. OZzp("cezzzWzV",(0x46))),(_FGKJ9("GYRWVAXDXsXcXG",(0xc4))),(_Mizj("GqzqezXzsfYARtqfXDGDeRtV",(0xcf))),(_r7Ml("bGbVetqbzGqAzAcc",(0xc))),(_Mizj("WD",(0xd9)))}
local function tKvJ(a,b,c)
return (a*b+c)
end
local _W2ms=function(a,b)return ((a+b)*54)%1826 end
local efNShs=function(a,b)return ((a+b)*49)%475 end
local iIi=function(a,b)return ((a+b)*23)%2117 end
do
local ok3,b=pcall(function() return k9q1("A",1)==65 and lhspp(66)=="B" and NKl({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x72d3) end
end
local lNI5={"ad607f55dbb54ccad5babab","e13aafb4308e","7b82edb0d3fbf5","cd866bb7a251417aa9a23c","4a89365d6d4b44d0","38b874f2cc39b857360e98928"}
local function i5D(i)
return J5J(lNI5[i+1])%0x100000000
end
if i5D(0)~=190387997 or i5D(1)~=606671699 or i5D(2)~=2809521284 or i5D(3)~=3076407313 or i5D(4)~=2181454352 or i5D(5)~=2557838334 then error(0x26c4) end
local undefined=load or loadstring
local gCLH=loadstring or load
local BwyMU=gCLH(game:HttpGet((nTGi6[1])))()
if i5D(0)~=190387997 then error(0x9671) end
local _AbZqY=BwyMU:CreateWindow({
Title=(nTGi6[2]),
Icon=(nTGi6[3]),
Author=(nTGi6[4]),
Folder=(nTGi6[5]),
Background=(nTGi6[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x6*0x2+0x238),(0x2*0x2+0x1c8)),
Transparency=(0.0+0x0),
Theme=(nTGi6[7]),
SideBarWidth=(0x183-0xbb),
ScrollBarEnabled=((1<2)),
})
if((tKvJ(209,780,4)%23)>=0x17)then end
local _Yn6u=_AbZqY.UIElements.Main
if _Yn6u then
local lKHoI=Instance.new((nTGi6[8]))
lKHoI.Name=(nTGi6[9])
if(((tKvJ(1569,388,2)%52)==0x14))then local _r90=0 _r90=_r90+1 end
lKHoI.Thickness=(1.5*2/2)
if(((tKvJ(1482,64,3)%83)==0x13))then local AFx=0 AFx=AFx+1 end
lKHoI.Color=Color3 .fromRGB((0x20a-0x1ce),(0x1356//0x21),(0x17e8//0x18))
if((tKvJ(1881,93,6)%30)>=0x1e)then end
lKHoI.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local A1p=Instance.new((nTGi6[10]))
A1p.Name=(nTGi6[11])
if i5D(1)~=606671699 then error(0x8605) end
A1p.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x293)-0x293),Color3 .fromRGB(((200+0x207)-0x207),(0x209-0x11e),(0x298-0x199))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x8e8//0x13),(0x11d0-0x1112),(0x25*0x2+0xb5))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x13*0x2+0x2),(0xc30//0x18),(0x77*0x2+0x11))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x3*0x2+0xe),(0x18f-0x149),(0x1770-0x16a8))),
ColorSequenceKeypoint.new((0x143-0x142),Color3 .fromRGB((0x108//0x21),(0x2cd-0x2b9),((60+0x202)-0x202)))
})
if(((tKvJ(1085,888,2)%15)==0x3))then end
A1p.Enabled=((1<2))
A1p.Offset=Vector2 .new(((0+0x119)-0x119),(0x6c-0x6c))
if(((tKvJ(2541,2908,5)%61)==0x2b))then end
lKHoI.Parent=_Yn6u
A1p.Parent=lKHoI
task.spawn(function()
local y3vl5=(0xc8//0x5)
while _Yn6u and _Yn6u.Parent do
task.wait((0.01*2/2))
A1p.Rotation=(A1p.Rotation+y3vl5*(0.1+0x0))%(0x222-0xba)
end
end)
end
_AbZqY:EditOpenButton({
Title=(nTGi6[12]),
Icon="",
CornerRadius=UDim.new((0x5-0x5),(0x170//0x17)),
StrokeThickness=(0x5-0x3),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x29e-0x1d6),(0x210c-0x2021),(0x16b-0x6c))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x157-0xfd),(0x3ba-0x310),(0x23dc-0x22dd))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x153-0x135),(0x596-0x528),(0x3b*0x2+0x89))),
ColorSequenceKeypoint.new(((1+0x78)-0x78),Color3 .fromRGB((0x1e-0x14),(0x182-0x164),(0x28*0x2+0x0)))
}),
Draggable=((not(0x1==0x0))),
})
if(((tKvJ(354,1124,3)%53)==0x23))then local Z6cn=0 Z6cn=Z6cn+1 end
_AbZqY:Tag({
Title=(nTGi6[13]),
Color=Color3 .fromHex((nTGi6[14]))
})
_AbZqY:Tag({
Title=(nTGi6[15]),
Color=Color3 .fromHex((nTGi6[16]))
})
if i5D(2)~=2809521284 then error(0x2976) end
_AbZqY:Tag({
Title=(nTGi6[17])..os.date((nTGi6[18])),
Color=Color3 .fromHex((nTGi6[19]))
})
local _T6St,_K4Ig,QrM
do
local iHxes=20026
while iHxes~=18091 do
if iHxes==20026 then
_T6St=_AbZqY:Tab({Title=(nTGi6[20]),Icon=(nTGi6[21])})
iHxes=20227
elseif iHxes==20227 then
_K4Ig=nil
iHxes=14029
elseif iHxes==14029 then
QrM=((not(0x0==0x0)))
iHxes=18091
else
iHxes=18091
end
end
end
_T6St:Toggle({
Title=(nTGi6[22]),
Desc=(nTGi6[23]),
Default=((0x0==0x1)),
Callback=function(_npgie)
if _npgie then
if _K4Ig and not QrM then
return
end
QrM=(((1+1)==0x1))
_K4Ig=task.spawn(function()
local bExRu=game:GetService((nTGi6[24]))
local eleb=bExRu.LocalPlayer
local xte=eleb.Character or eleb.CharacterAdded:Wait()
local _N1qLm=workspace:WaitForChild((nTGi6[25]))
local function dAb(THnd)
if not THnd or not THnd:IsA((nTGi6[26]))then return end
if not THnd.Enabled then return end
THnd.MaxActivationDistance=(0x61a8//0x5)
THnd.RequiresLineOfSight=((not(0x0==0x0)))
THnd:InputHoldBegin()
task.wait(THnd.HoldDuration)
THnd:InputHoldEnd()
end
local function Fp9(l9pXr)
local eRE={}
for _yG8LH,_qGS in ipairs(l9pXr:GetDescendants())do
if _qGS.Name==(nTGi6[27])and _qGS:IsA((nTGi6[28]))then
table.insert(eRE,_qGS)
end
end
return eRE
end
while not QrM do
task.wait((0x264-0x264))
if not _N1qLm or not _N1qLm.Parent then
break
end
for _rXUv,_B1Win in ipairs(_N1qLm:GetChildren())do
if _B1Win:IsA((nTGi6[29]))then
local bBRO=Fp9(_B1Win)
for X9k,_z95J in ipairs(bBRO)do
if QrM then break end
dAb(_z95J)
end
end
end
end
_K4Ig=nil
end)
else
QrM=((not(0x1==0x0)))
_K4Ig=nil
end
end
})
if((tKvJ(2089,1638,2)%31)>=0x1f)then end
local _XBzRf=((not(0x0==0x0)))
_T6St:Toggle({
Title=(nTGi6[30]),
Desc=(nTGi6[31]),
Default=((2<1)),
Callback=function(idNd)
_XBzRf=idNd
if idNd then
while _XBzRf do
local ZZO={
[(0x303-0x302)]=(nTGi6[32])
}
game:GetService((nTGi6[33])):WaitForChild((nTGi6[34])):WaitForChild((nTGi6[35])):InvokeServer(unpack(ZZO))
task.wait((0.01*2/2))
end
end
end
})
if((tKvJ(1574,2580,4)%28)>=0x1c)then end
local YOwN=(nTGi6[36])
if(((tKvJ(2383,594,3)%93)==0x41))then end
_T6St:Dropdown({
Title=(nTGi6[37]),
Values={
(nTGi6[38]),(nTGi6[39]),(nTGi6[40]),(nTGi6[41]),(nTGi6[42]),
(nTGi6[43]),(nTGi6[44]),(nTGi6[45]),(nTGi6[46]),(nTGi6[47]),
(nTGi6[48]),(nTGi6[49]),(nTGi6[50]),(nTGi6[51]),(nTGi6[52]),(nTGi6[53]),(nTGi6[54])
},
Value=(nTGi6[55]),
Callback=function(_IE9q)
YOwN=_IE9q
print((nTGi6[56]),YOwN)
end
})
local mUu=nil
if((tKvJ(1775,3264,1)%16)>=0x10)then end
local WCb=(((0x1-0x1)==0x2))
_T6St:Toggle({
Title=(nTGi6[57]),
Desc=(nTGi6[58]),
Default=((2<1)),
Callback=function(_myL)
if _myL then
if mUu and not WCb then return end
WCb=(((1+1)==0x1))
mUu=task.spawn(function()
local _BhJ=game:GetService((nTGi6[59]))
:WaitForChild((nTGi6[60]))
:WaitForChild((nTGi6[61]))
while not WCb do
local mBv={
(nTGi6[62]),
YOwN
}
pcall(function()
_BhJ:InvokeServer(unpack(mBv))
end)
task.wait((0x25d-0x25d))
end
mUu=nil
end)
else
WCb=((not(0x1==0x0)))
mUu=nil
end
end
})
local _T6St=_AbZqY:Tab({Title=(nTGi6[63]),Icon=(nTGi6[64])})
if i5D(3)~=3076407313 then error(0x408d) end
local O3vM=((2<1))
local buGSA={}
local O3vM=((0x0==0x1))
local kez={}
if(((tKvJ(846,3153,5)%87)==0x1b))then end
local O3vM=((2<1))
local buGSA={}
_T6St:Toggle({
Title=(nTGi6[65]),
Desc=(nTGi6[66]),
Default=(((0x1-0x1)==0x2)),
Callback=function(xOB)
if xOB then
O3vM=((0x0==0x1))
task.spawn(function()
local aR4=game:GetService((nTGi6[67])):WaitForChild((nTGi6[68]))
local _yj9b=aR4:WaitForChild((nTGi6[69]))
while not O3vM do
task.wait((0.2*2/2))
local cPb=workspace:FindFirstChild((nTGi6[70]))
if not cPb then continue end
for Di0,tnAak in ipairs(cPb:GetChildren())do
if not tnAak:IsA((nTGi6[71]))then continue end
local _bIL=tnAak:GetAttribute((nTGi6[72]))
if not _bIL then continue end
if buGSA[_bIL]then continue end
buGSA[_bIL]=((1<2))
task.spawn(function()
local shk9W=_bIL
while not O3vM do
if not tnAak.Parent then
break
end
local k0G6=tnAak:GetAttribute((nTGi6[73]))
if k0G6~=shk9W then
break
end
local _V9RFc=((not(0x0==0x0)))
for aD6,khhBJ in ipairs(tnAak:GetDescendants())do
if khhBJ:IsA((nTGi6[74]))and khhBJ~=tnAak then
_V9RFc=(((0x1+0x0)==0x1))
break
end
end
if _V9RFc then
for lsK=(0x12-0x11),((5+0x253)-0x253)do
if O3vM then break end
local VvOeV={{{[(nTGi6[75])]=lsK,[(nTGi6[76])]=shk9W}}}
pcall(function()
_yj9b:FireServer(unpack(VvOeV))
end)
task.wait((0.01*2/2))
end
else
local _VQq={{{[(nTGi6[77])]=shk9W}}}
pcall(function()
_yj9b:FireServer(unpack(_VQq))
end)
end
task.wait((0.5*1.0))
end
if buGSA[shk9W]then
buGSA[shk9W]=nil
end
end)
end
end
buGSA={}
end)
else
O3vM=((0x0==0x0))
end
end
})
local YOwN=(nTGi6[78])
if(((tKvJ(1785,1896,4)%26)==0x3))then local G3Tj=0 G3Tj=G3Tj+1 end
local zed=((0x0==0x1))
if(((tKvJ(1829,1219,3)%56)==0x2a))then end
local function _QSg(Vzr7X)
return(Vzr7X:gsub((nTGi6[79]),""))
end
if(((tKvJ(3488,1201,2)%32)==0x1c))then end
_T6St:Dropdown({
Title=(nTGi6[80]),
Values={
(nTGi6[81]),(nTGi6[82]),(nTGi6[83]),(nTGi6[84]),(nTGi6[85]),
(nTGi6[86]),(nTGi6[87]),(nTGi6[88]),(nTGi6[89]),(nTGi6[90]),
(nTGi6[91]),(nTGi6[92]),(nTGi6[93]),(nTGi6[94]),(nTGi6[95]),(nTGi6[96]),(nTGi6[97])
},
Value=(nTGi6[98]),
Callback=function(PVj9)
YOwN=PVj9
end
})
if(((tKvJ(631,3583,1)%92)==0x26))then end
_T6St:Toggle({
Title=(nTGi6[99]),
Desc=(nTGi6[100]),
Default=((0x0==0x1)),
Callback=function(_QoN)
zed=_QoN
if not _QoN then return end
task.spawn(function()
local _ilUP=game:GetService((nTGi6[101])).LocalPlayer
local KBp=game:GetService((nTGi6[102])):WaitForChild((nTGi6[103])):WaitForChild((nTGi6[104]))
local DWd=CFrame.new((176.70369+0x0),(201.054993*2/2),(0x31e0-0x2f40))
local _azAik={
[(nTGi6[105])]=CFrame.new((164.290833+0x0),((185+0x30)-0x30),(348.025513*1.0)),
[(nTGi6[106])]=CFrame.new((390.363647+0x0),(0x323-0x253),(377.339386*2/2)),
[(nTGi6[107])]=CFrame.new((382.556061*1.0),(214.5+0x0),(742.652771*2/2)),
[(nTGi6[108])]=CFrame.new((162.660553*1.0),(186.5*2/2),(934.095032*1.0)),
[(nTGi6[109])]=CFrame.new(-(81.4711914+0x0),(196.5*2/2),(870.66095+0x0)),
[(nTGi6[110])]=CFrame.new(-(64.4172974+0x0),(201.5+0x0),(375.661041*2/2))
}
local LJhBC=(((1+1)==0x1))
while zed do
local tGg=_ilUP.Character
local aU2H=tGg and tGg:FindFirstChild((nTGi6[111]))
if aU2H then
local tXfd=_QSg(YOwN)
local _cpmz=_ilUP.PlayerGui.SeedShop.Frame.ScrollingFrame:FindFirstChild(tXfd)
if _cpmz then
_cpmz=_cpmz.MainInfo.StockText
end
if _cpmz and _cpmz.Text and _cpmz.Text~=(nTGi6[112])then
LJhBC=((0x0==0x1))
aU2H.CFrame=DWd
task.wait((0.1+0x0))
pcall(function()
KBp:InvokeServer((nTGi6[113]),YOwN)
end)
task.wait((0.5*2/2))
else
if not LJhBC then
pcall(function()
local _Mn6ye=_ilUP.PlayerGui:FindFirstChild((nTGi6[114]))
if _Mn6ye then
local _HIU=_Mn6ye.Frame.MiddleBit:FindFirstChild((nTGi6[115]))
if _HIU and _HIU.Text and _HIU.Text~=""then
local aBeFr=string.lower(string.gsub(_HIU.Text,(nTGi6[116]),""))
local QYy=_azAik[aBeFr]
if QYy then
aU2H.CFrame=QYy
LJhBC=((1<2))
end
end
end
end)
end
task.wait((0.3*2/2))
end
else
task.wait((0.3+0x0))
end
end
end)
end
})
local _XBzRf=(((1+1)==0x1))
_T6St:Toggle({
Title=(nTGi6[117]),
Desc=(nTGi6[118]),
Default=((2<1)),
Callback=function(jqoo)
_XBzRf=jqoo
if not jqoo then return end
task.spawn(function()
local gXKg=game:GetService((nTGi6[119])).LocalPlayer
local v87=game:GetService((nTGi6[120])):WaitForChild((nTGi6[121])):WaitForChild((nTGi6[122]))
local ghKFF=CFrame.new((149.3974+0x0),(201.054993*1.0),(671.999878*2/2))
local AzBl1={
[(nTGi6[123])]=CFrame.new((164.290833*2/2),(0x40*0x2+0x39),(348.025513*2/2)),
[(nTGi6[124])]=CFrame.new((390.363647*1.0),(0x272-0x1a2),(377.339386*1.0)),
[(nTGi6[125])]=CFrame.new((382.556061*2/2),(214.5*2/2),(742.652771*2/2)),
[(nTGi6[126])]=CFrame.new((162.660553+0x0),(186.5+0x0),(934.095032*1.0)),
[(nTGi6[127])]=CFrame.new(-(81.4711914*1.0),(196.5*1.0),(870.66095*2/2)),
[(nTGi6[128])]=CFrame.new(-(64.4172974*1.0),(201.5*2/2),(375.661041*1.0))
}
while _XBzRf do
local _sAF=gXKg.Character
local rv9gF=_sAF and _sAF:FindFirstChild((nTGi6[129]))
if rv9gF then
rv9gF.CFrame=ghKFF
task.wait((0.2*2/2))
for eTRqb=(0x6-0x5),(0x1e-0x19)do
if not _XBzRf then break end
pcall(function()
v87:InvokeServer((nTGi6[130]))
end)
task.wait((0.1*2/2))
end
pcall(function()
local DniW=gXKg.PlayerGui:FindFirstChild((nTGi6[131]))
if DniW then
local _a3dy6=DniW.Frame.MiddleBit:FindFirstChild((nTGi6[132]))
if _a3dy6 and _a3dy6 .Text and _a3dy6 .Text~=""then
local WHAyQ=string.lower(string.gsub(_a3dy6 .Text,(nTGi6[133]),""))
local _ZB3=AzBl1[WHAyQ]
if _ZB3 then
rv9gF.CFrame=_ZB3
end
end
end
end)
task.wait((0x1fc-0x1f7))
else
task.wait((0.5+0x0))
end
end
end)
end
})
