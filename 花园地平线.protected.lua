--[[ This file is protected by ylw ]]
local aJ={}
aJ[1],aJ[2],aJ[3]=string.byte,string.char,table.concat
aJ[4]=(function()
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
aJ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+aJ[1](s,i))%0x100000000 end
return h%0x100000000
end
aJ[5]={}
do local t="stbDqAVGYeRzXfWc" for i=1,#t do aJ[5][aJ[1](t,i)]=i-1 end end
aJ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=aJ[2](aJ[4](aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=aJ[2]((aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=aJ[4](aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)],(k*j)%256) o[j]=aJ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=aJ[2]((aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=aJ[2](aJ[4](aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=aJ[5][aJ[1](s,i*2-1)]*16+aJ[5][aJ[1](s,i*2)] o[j]=aJ[2]((255-((e-(k+j*9)%256))%256)) end
end
return aJ[3](o)
end
aJ[8]={((aJ[7]("XzRVeXzVssXWVAcWAYqDtXsVfsczYqccWeebcfbVfttRcqeRteGbGfRbzqecsAbcAeADYX",(0xa),3)) .. (aJ[7]("tDXfsGfqXRzqsWfYcVtXVVcssRbscccYRbcXbVVqzzWqbWqeeVYYRbAAbcbtAcfYYDAX",(0xa),3))),((aJ[7]("GsYqYDGzDsVqVz",(0xd7),4))),((aJ[7]("fcVXqzWe",(0xbe),3))),((aJ[7]("eDYffGYDetGG",(0x77),5))),((aJ[7]("eXecXcYsGqVcGc",(0xc3),6))),((aJ[7]("XWfAfsXGXAYGGGGbRARbRYeGecYGqWGWYAGWDzVsVGGV",(0x95),4)) .. (aJ[7]("fbfYYfYYYDGXzbRXecRYVDRtYzeXqcYfGzGGGcDVVRVb",(0x95),4)) .. (aJ[7]("XGXAXcYVzcRWztztVfRbRtesetYRGcGcYAYYGRGDGtAW",(0x95),4)) .. (aJ[7]("XRXsYfYWYzYDGYGYGGGtVYVqAfAGAeqeYVGcGD",(0x95),4))),((aJ[7]("fGfGzcez",(0x50),2))),((aJ[7]("qVcYGRWfqcGDtseG",(0xc2),3))),((aJ[7]("XeWbWqctXqWWWcXcXYXD",(0x44),5))),((aJ[7]("DYDDXsWVXsXRfbRfzzeV",(0x60),1))),((aJ[7]("qcGqGYVDqsVVAsqWqWqAqeqR",(0xee),4))),((aJ[7]("zRzfWfeWebYfef",(0xe1),6))),((aJ[7]("qfbRbWAXsGtY",(0xd4),5)) .. (aJ[7]("qWsRtVAttesX",(0xd4),5)) .. (aJ[7]("qftVseADDetD",(0xd4),5))),((aJ[7]("fWqVDVqsDXqRDR",(0x7d),5))),((aJ[7]("XcRseXfARYezfXRsYcRGcXczRXcqWW",(0x92),5))),((aJ[7]("zVfqXcXRXARRRA",(0x68),4))),((aJ[7]("csXfqRAWsDbfqDWzDzDVfttRWGzV",(0x93),6))),((aJ[7]("tsDcsWstqqcccbbX",(0x10),4))),((aJ[7]("qzqfzAXXfeWXcq",(0x5b),1))),((aJ[7]("tbYteYceRAeGRbWDWq",(0xea),1))),((aJ[7]("WzbqXceYYDqf",(0x7a),3))),((aJ[7]("qAAfczAsqzWbbbbVXqWfsVRz",(0x89),6))),((aJ[7]("zWWsetYGXX",(0xdc),2)) .. (aJ[7]("WVYAeAfsGq",(0xdc),2)) .. (aJ[7]("ReGcfeeDVX",(0xdc),2)) .. (aJ[7]("eDfWeeGqXY",(0xdc),2)) .. (aJ[7]("RcGcfbee",(0xdc),2))),((aJ[7]("GWDfzfbzezeYbR",(0x2f),3))),((aJ[7]("tssXsqtcWeWsctXbfRRVRtet",(0x46),1))),((aJ[7]("AXWtVGYRVstGqRWcWAWYecADVeqfDs",(0x35),3))),((aJ[7]("AfAYAbqGDzAqbGtcbqsRsAsftf",(0x5d),6))),((aJ[7]("AbGfGDAtAcbWDebetDbGcVcWcDfzXX",(0xf5),1))),((aJ[7]("RbeDVfGDqc",(0xe2),1))),((aJ[7]("eDDfAbYqbGbzGAtsscVYsRbV",(0x4d),4))),((aJ[7]("qAbqVWtDDRAXsfsDqY",(0x58),2)) .. (aJ[7]("qttGGtsVtcAesDcDqq",(0x58),2)) .. (aJ[7]("bftfVWDsscAetAcsqq",(0x58),2)) .. (aJ[7]("bsbeAesesqqA",(0x58),2))),((aJ[7]("esRDRARsYWzWze",(0x60),5))),((aJ[7]("zsYRYXVAGc",(0xd5),1)) .. (aJ[7]("YtYWYYVXGb",(0xd5),1)) .. (aJ[7]("ztezeDGzGG",(0xd5),1)) .. (aJ[7]("YAYR",(0xd5),1))),((aJ[7]("WARtzXztecefqsVqGRqbqfDA",(0xaa),1))),((aJ[7]("AbDWDfReWADbztRXqY",(0x7d),3))),((aJ[7]("cXcVWcfVeXWefffefbzReA",(0x4b),2))),((aJ[7]("qbeVDbbbYq",(0x94),2)) .. (aJ[7]("ecDtqcYRqq",(0x94),2)) .. (aJ[7]("VGVeYfqcqc",(0x94),2)) .. (aJ[7]("qseGbfDXYb",(0x94),2)) .. (aJ[7]("DtDXYGqq",(0x94),2))),((aJ[7]("eceeebGeDcYXYsGXGAAfDY",(0xee),2))),((aJ[7]("zWzqRzzqfWYGGRGqeG",(0xd2),6))),((aJ[7]("XszRzDeRVsRGRteqebVX",(0x16),2))),((aJ[7]("VVYbGzVAGVAXARVbAfAcstbcDXDGDt",(0xe8),4))),((aJ[7]("YGGfGqGfRGAtqVDfDtDbtWtDDb",(0x77),6))),((aJ[7]("cqWWWYctXYeGbsbRXARczYRbfW",(0xfa),3))),((aJ[7]("WXsbczWRcYWWeRXYfAfsXR",(0x63),4))),((aJ[7]("eDYfYVVfDDGtGtVWVGDt",(0xe9),2))),((aJ[7]("zfqWVDVGVffReWDsXV",(0xe3),3))),((aJ[7]("tWtqsztqDWWtWzfWfbfR",(0x29),6))),((aJ[7]("DbbXbAsXfbsXtbcWsqcsXR",(0x81),2))),((aJ[7]("VzVtAYVtYzDAbqbqDG",(0x7f),6))),((aJ[7]("YtzzRDzzReYcXDzAYXYeYz",(0x67),5))),((aJ[7]("XGXtzRRtVGRARseDYfYVGWAe",(0xf),2))),((aJ[7]("GRAqARDsDGDtVztfDqDtDD",(0x1b),5))),((aJ[7]("beqDqRDRqbDfWetGbqtcte",(0x14),4))),((aJ[7]("ebRqqVtzqWeXcWqsfbDV",(0xe2),3))),((aJ[7]("bVbstessXVtDsGsDcXWqzc",(0x75),2))),((aJ[7]("GqfXzGszRGeGceeVYzWsYGRRXz",(0xdf),2))),((aJ[7]("DRAYfWsYfYbWVzXzsWWRVzeW",(0x10),3))),((aJ[7]("VqcWsVqccqtzDfWWWqbe",(0x39),2)) .. (aJ[7]("DDVstecqqYsVfXDVfWcR",(0x39),2)) .. (aJ[7]("bYsDAGcDWDqAsAsGbzWf",(0x39),2)) .. (aJ[7]("sYtWqccssDDXfbWtbG",(0x39),2))),((aJ[7]("YqAGAYzRAXXWqtfbWG",(0xc2),3)) .. (aJ[7]("qVDYeRWfcWstztYq",(0xc2),3))),((aJ[7]("GGqfqVqtqAAtGbqXAYbWDGDA",(0x11),5))),((aJ[7]("YDYRGtGtVAVfVeDf",(0xe6),2)) .. (aJ[7]("YzGXYqAbGbVRAXqs",(0xe6),2))),((aJ[7]("qcseDsAYVbYfXqGX",(0x49),3))),((aJ[7]("zYfRXsebsWDeGzbfbqbsqWVA",(0x43),1))),((aJ[7]("WbWtfqfbzcXe",(0x8c),4))),((aJ[7]("eGezDeVbGzbsAAVRsVDYAbWY",(0xc8),6))),((aJ[7]("VbqXcbDGtzfqbcbAzfWAcARbczWeYqzVzcVXeYRzqcYAYYDV",(0x13),6)) .. (aJ[7]("qDbecDqVDYfGbVtzzfWRssRbcWzeYGfGeWVbRXzsqWGGesDA",(0x13),6)) .. (aJ[7]("qbqfcttssefecWtqzXfccqRtcXWeYVzARXVeYWYqAtRtVYbX",(0x13),6))),((aJ[7]("bfWGcAWqWbWf",(0xbe),5)) .. (aJ[7]("tWcVWsWXfYcR",(0xbe),5)) .. (aJ[7]("tscsWqWcWW",(0xbe),5))),((aJ[7]("scsAsbsbWYtsWGXcXzXqXDXf",(0x17),6))),((aJ[7]("cDfczDzbRbzezeeVRtRDzsRY",(0x5c),5))),((aJ[7]("sDqbDsztzWqXAfsfWRtzeYtz",(0x2f),3))),((aJ[7]("YsGbVRVWqA",(0xf1),2))),((aJ[7]("VRzGqtAW",(0xb),3))),((aJ[7]("RbzfbAWX",(0xb9),3))),((aJ[7]("cqcbWRfVWc",(0x34),6))),((aJ[7]("sXDbbRbfbA",(0x36),4)) .. (aJ[7]("bfstbetete",(0x36),4)) .. (aJ[7]("DqDbsqbqtA",(0x36),4)) .. (aJ[7]("bRDY",(0x36),4))),((aJ[7]("bstbcftq",(0x61),6))),((aJ[7]("XbcAtAGq",(0x21),3))),((aJ[7]("AqGzVcAbqXAbseGcqRAGAt",(0x8a),5))),((aJ[7]("sWsqczsqbW",(0x46),6))),((aJ[7]("DWfsfqbXXXWAtcfYRWtsfGXz",(0xa6),4)) .. (aJ[7]("DeseczbffzXstWfezRsffsRW",(0xa6),4))),((aJ[7]("ffcVsbcfcAcAeXXRfGfbXX",(0x61),4))),((aJ[7]("AbGeGGVWtzqeAVAtqz",(0xec),4))),((aJ[7]("RDeGVcGXqWsfVebbDtsA",(0xdf),1))),((aJ[7]("ezetYYetzzAeAGqWAbqXbWDzbttVbW",(0x79),6))),((aJ[7]("cbWXWAXXebfYfDXXXYzGzzzVYG",(0x33),2))),((aJ[7]("YRYsGGYsRRqfqeqsDqbebcbVqs",(0x7a),6))),((aJ[7]("YeGcGVGcReAtqDqfDYbfDc",(0x8b),6))),((aJ[7]("eGYfYqYfzGVeAeqXqDVe",(0xa2),6))),((aJ[7]("YcAWttzDXGAbGqGqWq",(0xc1),3))),((aJ[7]("YWYqGzYqRWAtAzqWqbqR",(0x99),6))),((aJ[7]("bzqAqfDzqDDtWztebVbttz",(0x12),4))),((aJ[7]("tAbqDWbDGtsGDbDcDe",(0xa1),5))),((aJ[7]("RcVfGtVeGcVtDtqGGbGcGe",(0xfe),5))),((aJ[7]("fbcAcAcYcXXGXVYVcRXeXRfV",(0x47),5))),((aJ[7]("zbeXebYYYcGebDAAVXVeVz",(0xf7),5))),((aJ[7]("ebRXzDRDRzRVAbYsYfYYYb",(0xab),4))),((aJ[7]("WzfbRWRRzAXGRGVqVzGc",(0x99),1))),((aJ[7]("cXcbWecbtXzczzRcRVRWXD",(0xfe),6))),((aJ[7]("teVfbzstAz",(0x6c),2)) .. (aJ[7]("GGbRszVstz",(0x6c),2)) .. (aJ[7]("tXbcVYbGbG",(0x6c),2)) .. (aJ[7]("ttbGAY",(0x6c),2))),((aJ[7]("DqVsVRssVbqAsYVYGttcAXGDWqReeGWX",(0xed),5)) .. (aJ[7]("qtVeszAbqWsYADVYtbAcVetRzfRqWczW",(0xed),5)) .. (aJ[7]("GssqARAVsVAsVDtqqGAetDqRRVWszzes",(0xed),5)) .. (aJ[7]("DAVGqesDVDqqszqWAAttGzGcWqYXzGWb",(0xed),5)) .. (aJ[7]("ARqRsVAtAYszGAGVRAeqeqYR",(0xed),5))),((aJ[7]("WqfeGcXDVeVXfs",(0xd5),3))),((aJ[7]("VcGGAfAYAGADAsDWbq",(0xcb),2)) .. (aJ[7]("VYVDAVVsAVAqbXDV",(0xcb),2))),((aJ[7]("XRfYfzfYfYXqecXzzAzezRzq",(0x83),4))),((aJ[7]("cVcfWqWqfYWsfXzs",(0x59),2)) .. (aJ[7]("cWWccGXAWAffXczD",(0x59),2))),((aJ[7]("fDXRXYXYYs",(0x98),4))),((aJ[7]("scWWWRcXze",(0xbe),5))),((aJ[7]("sYzzqzzYDY",(0x3f),3))),((aJ[7]("YeXbzVRXRe",(0x32),2))),((aJ[7]("RbzDstDXcR",(0xfd),3))),((aJ[7]("zbVzVGVtAq",(0xbc),6))),((aJ[7]("sRDRDtsY",(0x35),1)) .. (aJ[7]("bXbsDAsf",(0x35),1)) .. (aJ[7]("tsbsDDtf",(0x35),1)) .. (aJ[7]("tbbWbWtf",(0x35),1))),((aJ[7]("fXbcDRXqstWAVWRe",(0x4d),3))),((aJ[7]("tqbcbYDqssDWDVbX",(0xa2),5))),((aJ[7]("WfsqsbsbfXWeWzfcfYWqfRfY",(0x5e),4))),((aJ[7]("XzWbWsWszzXGfAXX",(0x80),4))),((aJ[7]("cW",(0x1d),4))),((aJ[7]("WAeGzecDeDzqcRzVYzXfRVzY",(0x85),5))),((aJ[7]("bAVeqVcebYGAqG",(0xe0),5)) .. (aJ[7]("bzqtVDbeqAGRDt",(0xe0),5)) .. (aJ[7]("GcVVbsqXqWDGqt",(0xe0),5)) .. (aJ[7]("VfbDqqARbzVRAA",(0xe0),5)) .. (aJ[7]("bAVRVY",(0xe0),5))),((aJ[7]("WRWbXWfzzXXsef",(0x46),2))),((aJ[7]("qtzcXcYXsfzRARVYDR",(0x1f),3)) .. (aJ[7]("RWRcRXzXYRtRszAe",(0x1f),3))),((aJ[7]("tcDADWDebfDetRtqsssVtctf",(0x25),5))),((aJ[7]("VsADAAAsGVDVbsbADY",(0x98),5))),((aJ[7]("zqRzXGzszX",(0xbb),3))),((aJ[7]("DRGAVeAcAX",(0xe5),2))),((aJ[7]("AftczqWRtt",(0x16),3))),((aJ[7]("bRsztzcAzR",(0x4d),1))),((aJ[7]("qWqAqDqDcc",(0x1d),4))),((aJ[7]("GfGqGbGbbc",(0xee),4))),((aJ[7]("ARRcctAG",(0xd3),3)) .. (aJ[7]("sRWcAsDA",(0xd3),3)) .. (aJ[7]("szYcAscV",(0xd3),3)) .. (aJ[7]("szAWzsfV",(0xd3),3))),((aJ[7]("AXVeVzVVDVAXAG",(0xf2),4))),((aJ[7]("bAtqtqsRfbWtWzWcWWWqcXWq",(0xb9),5))),((aJ[7]("WcDqWYYXeDbebXcs",(0xf5),3))),((aJ[7]("ft",(0xe4),1)))}
do
local ok3,b=pcall(function() return aJ[1]("A",1)==65 and aJ[2](66)=="B" and aJ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xdc7e) end
end
aJ[10]={"817229ba7c1d5553b6b25a","bf21dfbcb38b1f70179e","593193fb3a6f2cd52c1be173762","e6d60ea21aaa405353c5c5673c4e"}
if aJ[6](aJ[10][1])~=820431287 or aJ[6](aJ[10][2])~=1273168921 or aJ[6](aJ[10][3])~=3706623397 or aJ[6](aJ[10][4])~=3140533707 then error(0x34a4) end
aJ[11]=loadstring or load
local EFiX=(aJ[11])(game:HttpGet((aJ[8][1])))()
if(((811*3912+2)%33)>=0x21)then end
local fXVw=EFiX:CreateWindow({
Title=(aJ[8][2]),
Icon=(aJ[8][3]),
Author=(aJ[8][4]),
Folder=(aJ[8][5]),
Background=(aJ[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x6cc-0x488),((460+0x31)-0x31)),
Transparency=(0.0+0x1-0x1),
Theme=(aJ[8][7]),
SideBarWidth=(0x3c2-0x2fa),
ScrollBarEnabled=((not(0x1==0x0))),
})
local bUkgL=fXVw.UIElements.Main
if bUkgL then
local eRm=Instance.new((aJ[8][8]))
eRm.Name=(aJ[8][9])
if(((2903*1864+3)%84)>=0x54)then end
eRm.Thickness=(1.5+0x1-0x1)
eRm.Color=Color3.fromRGB(((60+0x13e)-0x13e),(0x22*0x4+0xe),(0x184-0x85))
if(((173*133+3)%14)==0xd)then end
eRm.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _Ee1Ep=Instance.new((aJ[8][10]))
_Ee1Ep.Name=(aJ[8][11])
_Ee1Ep.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x245-0x245),Color3.fromRGB((0x190-0xc8),(0x21*0x7+0x4),(0x125-0x26))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x5c)-0x5c),(0x2d*0x2+0x64),(0x164-0x65))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x15*0x1+0x13),(0x30c-0x28a),(0x23dc-0x22dd))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x30b-0x2f7),(0x9d8-0x992),((200+0x1dd)-0x1dd))),
ColorSequenceKeypoint.new((0x28-0x27),Color3.fromRGB((0x3*0x2+0x2),(0xc5-0xb1),(0x7bc-0x780)))
})
if aJ[6](aJ[10][1])~=820431287 then error(0x4ae3) end
_Ee1Ep.Enabled=(((0x1+0x0)==0x1))
_Ee1Ep.Offset=Vector2.new((0x267-0x267),(0xb7-0xb7))
if(((873*2043+6)%50)==0x26)then end
eRm.Parent=bUkgL
if aJ[6](aJ[10][2])~=1273168921 then error(0xfa8a) end
_Ee1Ep.Parent=eRm
task.spawn(function()
local X8zi=(0x311-0x2e9)
while bUkgL and bUkgL.Parent do
task.wait((0.01+0x0))
_Ee1Ep.Rotation=(_Ee1Ep.Rotation+X8zi*(0.1+0x1-0x1))%(0x36*0x2+0xfc)
end
end)
end
fXVw:EditOpenButton({
Title=(aJ[8][12]),
Icon="",
CornerRadius=UDim.new((0x6c-0x6c),(0x4*0x2+0x8)),
StrokeThickness=(0x3e-0x3c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x51*0x2+0x26),(0x41b-0x330),(0x2ba-0x1bb))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x16*0x4+0x2),(0x229-0x17f),(0x9*0x1c+0x3))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x1d5)-0x1d5),(0x15*0x5+0x5),(0x1d4-0xd5))),
ColorSequenceKeypoint.new((0x25-0x24),Color3.fromRGB(((10+0x122)-0x122),(0x8*0x3+0x6),(0x1d*0x2+0x16)))
}),
Draggable=((0x0==0x0)),
})
if aJ[6](aJ[10][3])~=3706623397 then error(0xcde9) end
fXVw:Tag({
Title=(aJ[8][13]),
Color=Color3.fromHex((aJ[8][14]))
})
fXVw:Tag({
Title=(aJ[8][15]),
Color=Color3.fromHex((aJ[8][16]))
})
fXVw:Tag({
Title=(aJ[8][17])..os.date((aJ[8][18])),
Color=Color3.fromHex((aJ[8][19]))
})
if aJ[6](aJ[10][4])~=3140533707 then error(0xf2a3) end
local YSLER=fXVw:Tab({Title=(aJ[8][20]),Icon=(aJ[8][21])})
if(((3666*2458+3)%65)==0xf)then end
local u3VZh=nil
if(((1324*286+6)%36)==0x12)then end
local LvVWI=(((1+1)==0x1))
if(((1967*165+4)%46)==0x7)then end
YSLER:Toggle({
Title=(aJ[8][22]),
Desc=(aJ[8][23]),
Default=(((1+1)==0x1)),
Callback=function(aW6)
if aW6 then
if u3VZh and not LvVWI then
return
end
LvVWI=((not(0x0==0x0)))
u3VZh=task.spawn(function()
local _FB2N=game:GetService((aJ[8][24]))
local dEhgA=_FB2N.LocalPlayer
local _PMEZz=dEhgA.Character or dEhgA.CharacterAdded:Wait()
local LOun6=workspace:WaitForChild((aJ[8][25]))
local function kRID(TlIT)
if not TlIT or not TlIT:IsA((aJ[8][26]))then return end
if not TlIT.Enabled then return end
TlIT.MaxActivationDistance=(0x14ea-0x162)
TlIT.RequiresLineOfSight=((0x0==0x1))
TlIT:InputHoldBegin()
task.wait(TlIT.HoldDuration)
TlIT:InputHoldEnd()
end
local function _omm2h(_LZY)
local IsZ={}
for FE1,fXfi in ipairs(_LZY:GetDescendants())do
if fXfi.Name==(aJ[8][27])and fXfi:IsA((aJ[8][28]))then
table.insert(IsZ,fXfi)
end
end
return IsZ
end
while not LvVWI do
task.wait((0x0-0x0))
if not LOun6 or not LOun6.Parent then
break
end
for _Bt8T,fXY in ipairs(LOun6:GetChildren())do
if fXY:IsA((aJ[8][29]))then
local fJz=_omm2h(fXY)
for _C70RZ,_Ephhu in ipairs(fJz)do
if LvVWI then break end
kRID(_Ephhu)
end
end
end
end
u3VZh=nil
end)
else
LvVWI=(((0x1+0x0)==0x1))
u3VZh=nil
end
end
})
if(((2238*2893+5)%68)==0x17)then end
local pHwEO=((2<1))
YSLER:Toggle({
Title=(aJ[8][30]),
Desc=(aJ[8][31]),
Default=((0x0==0x1)),
Callback=function(VVMz)
pHwEO=VVMz
if VVMz then
while pHwEO do
local Y2J={
[(0x1b2-0x1b1)]=(aJ[8][32])
}
game:GetService((aJ[8][33])):WaitForChild((aJ[8][34])):WaitForChild((aJ[8][35])):InvokeServer(unpack(Y2J))
task.wait((0.01+0x1-0x1))
end
end
end
})
local _M3g=(aJ[8][36])
if aJ[6](aJ[10][1])~=820431287 then error(0xac0c) end
YSLER:Dropdown({
Title=(aJ[8][37]),
Values={
(aJ[8][38]),(aJ[8][39]),(aJ[8][40]),(aJ[8][41]),(aJ[8][42]),
(aJ[8][43]),(aJ[8][44]),(aJ[8][45]),(aJ[8][46]),(aJ[8][47]),
(aJ[8][48]),(aJ[8][49]),(aJ[8][50]),(aJ[8][51]),(aJ[8][52]),(aJ[8][53]),(aJ[8][54])
},
Value=(aJ[8][55]),
Callback=function(iiMH)
_M3g=iiMH
print((aJ[8][56]),_M3g)
end
})
local _lSh=nil
if aJ[6](aJ[10][2])~=1273168921 then error(0xccc4) end
local Axeg=(((0x1-0x1)==0x2))
YSLER:Toggle({
Title=(aJ[8][57]),
Desc=(aJ[8][58]),
Default=((2<1)),
Callback=function(ScC)
if ScC then
if _lSh and not Axeg then return end
Axeg=(((0x1-0x1)==0x2))
_lSh=task.spawn(function()
local EZpt=game:GetService((aJ[8][59]))
:WaitForChild((aJ[8][60]))
:WaitForChild((aJ[8][61]))
while not Axeg do
local _yTWtq={
(aJ[8][62]),
_M3g
}
pcall(function()
EZpt:InvokeServer(unpack(_yTWtq))
end)
task.wait((0x2e0-0x2e0))
end
_lSh=nil
end)
else
Axeg=(((0x1+0x0)==0x1))
_lSh=nil
end
end
})
if(((3076*3194+2)%32)==0x4)then end
local YSLER=fXVw:Tab({Title=(aJ[8][63]),Icon=(aJ[8][64])})
if aJ[6](aJ[10][3])~=3706623397 then error(0xfb81) end
local _zBX=((2<1))
local _Z9VxY={}
if(((622*4006+3)%66)==0x36)then end
local _zBX=(((0x1-0x1)==0x2))
if(((2957*1682+5)%95)==0x2a)then end
local _TwwVp={}
local _zBX=((2<1))
if aJ[6](aJ[10][4])~=3140533707 then error(0xef7c) end
local _Z9VxY={}
if aJ[6](aJ[10][1])~=820431287 then error(0xdbd2) end
YSLER:Toggle({
Title=(aJ[8][65]),
Desc=(aJ[8][66]),
Default=((0x0==0x1)),
Callback=function(t7QAX)
if t7QAX then
_zBX=(((1+1)==0x1))
task.spawn(function()
local c8oO=game:GetService((aJ[8][67])):WaitForChild((aJ[8][68]))
local i3g=c8oO:WaitForChild((aJ[8][69]))
while not _zBX do
task.wait((0.2*1.0))
local FQu6i=workspace:FindFirstChild((aJ[8][70]))
if not FQu6i then continue end
for imya,SLk in ipairs(FQu6i:GetChildren())do
if not SLk:IsA((aJ[8][71]))then continue end
local DJhZ8=SLk:GetAttribute((aJ[8][72]))
if not DJhZ8 then continue end
if _Z9VxY[DJhZ8]then continue end
_Z9VxY[DJhZ8]=(((0x1+0x0)==0x1))
task.spawn(function()
local x97=DJhZ8
while not _zBX do
if not SLk.Parent then
break
end
local dnYe=SLk:GetAttribute((aJ[8][73]))
if dnYe~=x97 then
break
end
local _WYX=((2<1))
for _N6JI,B3ZL6 in ipairs(SLk:GetDescendants())do
if B3ZL6:IsA((aJ[8][74]))and B3ZL6~=SLk then
_WYX=(((0x1+0x0)==0x1))
break
end
end
if _WYX then
for Oy0n=(0x373-0x372),(0x4*0x1+0x1)do
if _zBX then break end
local eCz={{{[(aJ[8][75])]=Oy0n,[(aJ[8][76])]=x97}}}
pcall(function()
i3g:FireServer(unpack(eCz))
end)
task.wait((0.01+0x1-0x1))
end
else
local ryo={{{[(aJ[8][77])]=x97}}}
pcall(function()
i3g:FireServer(unpack(ryo))
end)
end
task.wait((0.5*1.0))
end
if _Z9VxY[x97]then
_Z9VxY[x97]=nil
end
end)
end
end
_Z9VxY={}
end)
else
_zBX=((not(0x1==0x0)))
end
end
})
if aJ[6](aJ[10][2])~=1273168921 then error(0x8129) end
local _M3g=(aJ[8][78])
local Elq=((0x0==0x1))
local function fQ67(biX)
if aJ[6](aJ[10][3])~=3706623397 then error(0x5869) end
return(biX:gsub((aJ[8][79]),""))
end
if(((1163*2275+5)%33)==0x5)then end
YSLER:Dropdown({
Title=(aJ[8][80]),
Values={
(aJ[8][81]),(aJ[8][82]),(aJ[8][83]),(aJ[8][84]),(aJ[8][85]),
(aJ[8][86]),(aJ[8][87]),(aJ[8][88]),(aJ[8][89]),(aJ[8][90]),
(aJ[8][91]),(aJ[8][92]),(aJ[8][93]),(aJ[8][94]),(aJ[8][95]),(aJ[8][96]),(aJ[8][97])
},
Value=(aJ[8][98]),
Callback=function(_tzZU)
_M3g=_tzZU
end
})
YSLER:Toggle({
Title=(aJ[8][99]),
Desc=(aJ[8][100]),
Default=(((1+1)==0x1)),
Callback=function(_jvT)
Elq=_jvT
if not _jvT then return end
task.spawn(function()
local z1Jvb=game:GetService((aJ[8][101])).LocalPlayer
local cEi=game:GetService((aJ[8][102])):WaitForChild((aJ[8][103])):WaitForChild((aJ[8][104]))
local oV2=CFrame.new((176.70369*1.0),(201.054993+0x0),(0x75*0x2+0x1b6))
local pYd2={
[(aJ[8][105])]=CFrame.new((164.290833*1.0),(0x1abd-0x1a04),(348.025513+0x1-0x1)),
[(aJ[8][106])]=CFrame.new((390.363647*1.0),(0x1860-0x1790),(377.339386+0x0)),
[(aJ[8][107])]=CFrame.new((382.556061*1.0),(214.5*1.0),(742.652771+0x0)),
[(aJ[8][108])]=CFrame.new((162.660553+0x1-0x1),(186.5+0x0),(934.095032*1.0)),
[(aJ[8][109])]=CFrame.new(-(81.4711914+0x1-0x1),(196.5+0x1-0x1),(870.66095+0x1-0x1)),
[(aJ[8][110])]=CFrame.new(-(64.4172974*1.0),(201.5+0x0),(375.661041+0x0))
}
local eQHM=((2<1))
while Elq do
local _twqjv=z1Jvb.Character
local _iFXV=_twqjv and _twqjv:FindFirstChild((aJ[8][111]))
if _iFXV then
local wlcC=fQ67(_M3g)
local ktLJ=z1Jvb.PlayerGui.SeedShop.Frame.ScrollingFrame:FindFirstChild(wlcC)
if ktLJ then
ktLJ=ktLJ.MainInfo.StockText
end
if ktLJ and ktLJ.Text and ktLJ.Text~=(aJ[8][112])then
eQHM=((0x0==0x1))
_iFXV.CFrame=oV2
task.wait((0.1+0x1-0x1))
pcall(function()
cEi:InvokeServer((aJ[8][113]),_M3g)
end)
task.wait((0.5+0x0))
else
if not eQHM then
pcall(function()
local _SePq=z1Jvb.PlayerGui:FindFirstChild((aJ[8][114]))
if _SePq then
local _rfYu=_SePq.Frame.MiddleBit:FindFirstChild((aJ[8][115]))
if _rfYu and _rfYu.Text and _rfYu.Text~=""then
local ZmXbm=string.lower(string.gsub(_rfYu.Text,(aJ[8][116]),""))
local wkP=pYd2[ZmXbm]
if wkP then
_iFXV.CFrame=wkP
eQHM=((not(0x1==0x0)))
end
end
end
end)
end
task.wait((0.3+0x1-0x1))
end
else
task.wait((0.3+0x1-0x1))
end
end
end)
end
})
if aJ[6](aJ[10][4])~=3140533707 then error(0x1b42) end
local pHwEO=(((1+1)==0x1))
YSLER:Toggle({
Title=(aJ[8][117]),
Desc=(aJ[8][118]),
Default=(((1+1)==0x1)),
Callback=function(_laXi)
pHwEO=_laXi
if not _laXi then return end
task.spawn(function()
local YAUiA=game:GetService((aJ[8][119])).LocalPlayer
local aAw=game:GetService((aJ[8][120])):WaitForChild((aJ[8][121])):WaitForChild((aJ[8][122]))
local _x1qE=CFrame.new((149.3974+0x1-0x1),(201.054993*1.0),(671.999878+0x0))
local IAn71={
[(aJ[8][123])]=CFrame.new((164.290833+0x1-0x1),((185+0x241)-0x241),(348.025513+0x0)),
[(aJ[8][124])]=CFrame.new((390.363647+0x1-0x1),(0x410-0x340),(377.339386+0x1-0x1)),
[(aJ[8][125])]=CFrame.new((382.556061+0x0),(214.5+0x0),(742.652771+0x1-0x1)),
[(aJ[8][126])]=CFrame.new((162.660553+0x1-0x1),(186.5+0x0),(934.095032+0x1-0x1)),
[(aJ[8][127])]=CFrame.new(-(81.4711914+0x1-0x1),(196.5+0x0),(870.66095+0x0)),
[(aJ[8][128])]=CFrame.new(-(64.4172974+0x0),(201.5*1.0),(375.661041+0x1-0x1))
}
while pHwEO do
local _sbOUd=YAUiA.Character
local NTxG=_sbOUd and _sbOUd:FindFirstChild((aJ[8][129]))
if NTxG then
NTxG.CFrame=_x1qE
task.wait((0.2+0x0))
for _GE1fO=((1+0x373)-0x373),(0x26f-0x26a)do
if not pHwEO then break end
pcall(function()
aAw:InvokeServer((aJ[8][130]))
end)
task.wait((0.1*1.0))
end
pcall(function()
local _H5bOg=YAUiA.PlayerGui:FindFirstChild((aJ[8][131]))
if _H5bOg then
local TPH=_H5bOg.Frame.MiddleBit:FindFirstChild((aJ[8][132]))
if TPH and TPH.Text and TPH.Text~=""then
local TAOB=string.lower(string.gsub(TPH.Text,(aJ[8][133]),""))
local AEsXq=IAn71[TAOB]
if AEsXq then
NTxG.CFrame=AEsXq
end
end
end
end)
task.wait((0x2*0x2+0x1))
else
task.wait((0.5+0x0))
end
end
end)
end
})
