--[[ This file is protected by ylw ]]
local _Lz={}
_Lz[1],_Lz[2],_Lz[3]=string.byte,string.char,table.concat
_Lz[4]=(function()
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
_Lz[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Lz[1](s,i))%0x100000000 end
return h%0x100000000
end
_Lz[5]={}
do local t="tqsVXWcfYGebRzAD" for i=1,#t do _Lz[5][_Lz[1](t,i)]=i-1 end end
_Lz[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Lz[2](_Lz[4](_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Lz[2]((_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Lz[4](_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)],(k*j)%256) o[j]=_Lz[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Lz[2]((_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Lz[2](_Lz[4](_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Lz[5][_Lz[1](s,i*2-1)]*16+_Lz[5][_Lz[1](s,i*2)] o[j]=_Lz[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Lz[3](o)
end
_Lz[8]={((_Lz[7]("cWcRcfWAWRqAtAtGXfVqXsDXsYsW",(0xfe),4)) .. (_Lz[7]("fqctcYWtWAWfXXXRVYVDVGVescse",(0xfe),4)) .. (_Lz[7]("fqscWcWzWcqVVYVDXAVRXsDfDsAz",(0xfe),4)) .. (_Lz[7]("sRsWssctXAXeWstGVzVWsRseVXAb",(0xfe),4)) .. (_Lz[7]("ceWGWRWRqYWqXtXVXVDAVDVAVW",(0xfe),4))),((_Lz[7]("XqsAAAszsGqADA",(0xab),2))),((_Lz[7]("cfccqfXf",(0x10),3))),((_Lz[7]("VGsfXqqztbqz",(0x2c),5))),((_Lz[7]("GfWDzqbefVbYVV",(0xf7),3))),((_Lz[7]("DDARbtzzAGzWzeRYbDYtfGfzeDeWesGbYY",(0x19),2)) .. (_Lz[7]("tsbYDqzRzzzfGWGtYGYsRqeDbWGeYfWcYz",(0x19),2)) .. (_Lz[7]("DGAeADeeAfzqRfRXRtYtbzeGeqefWzGAYq",(0x19),2)) .. (_Lz[7]("ADAzAVAeAtzbzzRAbRbteDeeGzesGfWcYA",(0x19),2)) .. (_Lz[7]("DfDfDseGezGDGGGXYRYGYVfYcRcbcfWAWq",(0x19),2))),((_Lz[7]("sftfqbtf",(0x30),5))),((_Lz[7]("WXWVWtXRXfqDtAqV",(0xb7),2))),((_Lz[7]("qVqstDtbtczAAGDsAsbq",(0x68),2))),((_Lz[7]("YXGzGteYbRYXYeYVYfGY",(0x67),5))),((_Lz[7]("XVDDfYzWqAfbeWAVDeGcqtRD",(0xeb),3))),((_Lz[7]("YXsqGXqARRceze",(0x1e),3))),((_Lz[7]("XsYeqcDeWVcAGqbYqc",(0x78),3)) .. (_Lz[7]("essYVcWbzVYAtVqesc",(0x78),3))),((_Lz[7]("tscYtAtActsXWe",(0x14),1))),((_Lz[7]("tGfsWbXzXbWfqWXbXDXRsXsestVAsW",(0x90),5))),((_Lz[7]("ztDzXzVtqbRAAf",(0xd5),3))),((_Lz[7]("zAYVzseqRARfebRfAWbDRAAYcWXs",(0x9c),5))),((_Lz[7]("YzRVbscGeYGfcsYz",(0xaa),6))),((_Lz[7]("YefAfWcAfqcffV",(0x8e),6))),((_Lz[7]("qzXtWDAbYWYG",(0xfb),5))),((_Lz[7]("AsAXAWzARb",(0x81),4))),((_Lz[7]("tWezRGDfYAGcAWbffc",(0xdd),4)) .. (_Lz[7]("tVGARfDcbXGRAWYeGG",(0xdd),4))),((_Lz[7]("GzffzADGYVeeessztXAR",(0xc9),3))),((_Lz[7]("RAzVRfbDRbeqeXGRGqGD",(0xe9),6))),((_Lz[7]("bszbYADW",(0x7b),3)) .. (_Lz[7]("eWqDfRzV",(0x7b),3)) .. (_Lz[7]("YXRYcYqt",(0x7b),3)) .. (_Lz[7]("GsRezDAW",(0x7b),3)) .. (_Lz[7]("RzYs",(0x7b),3))),((_Lz[7]("bXRfRWbeez",(0x9e),4))),((_Lz[7]("DtAftq",(0x3a),6))),((_Lz[7]("VzsestqGqRtbsfst",(0x5a),6))),((_Lz[7]("bDcqftcVWGczfzcc",(0xfd),5))),((_Lz[7]("zDzqzRzD",(0x8a),1)) .. (_Lz[7]("DGRbzYze",(0x8a),1)) .. (_Lz[7]("RWRbzARe",(0x8a),1)) .. (_Lz[7]("RfRWRVRe",(0x8a),1))),((_Lz[7]("bVzGRbYqAz",(0xac),5)) .. (_Lz[7]("DVbYDWzsYA",(0xac),5)) .. (_Lz[7]("RtzYYfzXzV",(0xac),5)) .. (_Lz[7]("bzRfzf",(0xac),5))),((_Lz[7]("XXVVsXqAsz",(0x7c),6))),((_Lz[7]("eetAbt",(0xa4),3))),((_Lz[7]("sfsbqGqftsttqcqc",(0xb1),5))),((_Lz[7]("WqXYVtqYscszqXAA",(0xa5),2))),((_Lz[7]("VRXqXstA",(0xbf),2)) .. (_Lz[7]("VDVzVRVX",(0xbf),2)) .. (_Lz[7]("XDXVVRqY",(0xbf),2)) .. (_Lz[7]("XDXcsAqc",(0xbf),2))),((_Lz[7]("DstfeVzWADYW",(0x65),6)) .. (_Lz[7]("qXDcGDRGAsYf",(0x65),6)) .. (_Lz[7]("sfqYqqtt",(0x65),6))),((_Lz[7]("cGWYXGXVWs",(0xa1),6))),((_Lz[7]("sAsWVD",(0x78),6))),((_Lz[7]("DzYqbRYqGs",(0xb2),1))),((_Lz[7]("VDWGccWVVGXWWqXA",(0xfe),4))),((_Lz[7]("YeYscAfVfXXt",(0xf1),2)) .. (_Lz[7]("YDYVfRWYcVcq",(0xf1),2)) .. (_Lz[7]("YqfYctXY",(0xf1),2))),((_Lz[7]("zDtfqYRV",(0xa1),6)) .. (_Lz[7]("VzzVqfqD",(0xa1),6)) .. (_Lz[7]("qRVqRzDD",(0xa1),6)) .. (_Lz[7]("zDtWqARV",(0xa1),6)) .. (_Lz[7]("qRqe",(0xa1),6))),((_Lz[7]("scWsDAYeecGsqRYY",(0xac),3))),((_Lz[7]("XGXzcVczcXcAfRXR",(0x4),5))),((_Lz[7]("DzAAAfDcDY",(0x32),6))),((_Lz[7]("qGsqVeVb",(0x27),5)) .. (_Lz[7]("VDVbVAVA",(0x27),5)) .. (_Lz[7]("tVVbVYsA",(0x27),5)) .. (_Lz[7]("tqVWsWsA",(0x27),5))),((_Lz[7]("GGGeGGYDft",(0x12),2))),((_Lz[7]("GzGccR",(0x24),2))),((_Lz[7]("GeGqfGcqcDfcWzVf",(0xee),2))),((_Lz[7]("YeWWebccXcGfsbsVYWVWXecb",(0x80),2))),((_Lz[7]("RXRWRGzW",(0xd2),5))),((_Lz[7]("YDbDetbq",(0x62),5)) .. (_Lz[7]("eGeWeXbX",(0x62),5)) .. (_Lz[7]("GWeWeseX",(0x62),5)) .. (_Lz[7]("GfebbDeX",(0x62),5))),((_Lz[7]("sDsfsbqctWsG",(0x69),6)) .. (_Lz[7]("sescqzVqqctY",(0x69),6)) .. (_Lz[7]("qYqqqGsq",(0x69),6))),((_Lz[7]("efGDYbGtGqWz",(0xe),2)) .. (_Lz[7]("eRetGGfWYtfA",(0xe),2)) .. (_Lz[7]("GAGWfzcW",(0xe),2))),((_Lz[7]("DtGXbXRWYz",(0xa),5)) .. (_Lz[7]("eqDDGWbfRb",(0xa),5)) .. (_Lz[7]("bcbsDsGReb",(0xa),5)) .. (_Lz[7]("DsbAYfRGeV",(0xa),5)) .. (_Lz[7]("GADWeqeG",(0xa),5))),((_Lz[7]("XWAcqXVeRRztscDYzzqReAbstYzfRf",(0x9b),4))),((_Lz[7]("sAzeDcbVcDAetWXsXDeG",(0x8c),3))),((_Lz[7]("VbGzXzcsYV",(0x98),2)) .. (_Lz[7]("etVbVGYRst",(0x98),2)) .. (_Lz[7]("cXXsGXXtXz",(0x98),2)) .. (_Lz[7]("cVWXYX",(0x98),2))),((_Lz[7]("bRecbbRXfYcXAGRqzqeRqXbeeVbGcf",(0x39),3)) .. (_Lz[7]("WzzWebRfGGcXGbstDqqAbXGeVVfeef",(0x39),3)) .. (_Lz[7]("RRffYbfXAbcXtbqVRqWzGWbebVfeef",(0x39),3))),((_Lz[7]("DDzsbqDWYfYV",(0xe0),4)) .. (_Lz[7]("ttGbbGDWYeee",(0xe0),4)) .. (_Lz[7]("tseXbeDqbWbY",(0xe0),4))),((_Lz[7]("sWfVcYteVfXzADXbtczX",(0xb1),6)) .. (_Lz[7]("YWqRcDWVttWzXbAWVRtG",(0xb1),6)) .. (_Lz[7]("WXWVqVXcWYDcVAqtzAtV",(0xb1),6)) .. (_Lz[7]("scWqfttecWWzAbsbtczW",(0xb1),6)) .. (_Lz[7]("VDWGttWtXbAcssDR",(0xb1),6))),((_Lz[7]("zcqbGcbYfXXbbtsqYAfWDeXqDGWf",(0x19),3)) .. (_Lz[7]("sARcXzcttGbcfWqzVVDRXVeRqs",(0x19),3))),((_Lz[7]("sfsXbtXzAeReGGetzfesqcsztRAR",(0x92),3)) .. (_Lz[7]("bsetqsVYbDeeRAAccXXXXsfzceGY",(0x92),3)) .. (_Lz[7]("bXRVeczAbRbRfbXcVsftRVDYsRqG",(0x92),3)) .. (_Lz[7]("VsGzReDeXbbttfVtqcsRRRAR",(0x92),3))),((_Lz[7]("WGszqXXRAAteVetzARVtRs",(0x87),4)) .. (_Lz[7]("DWWfDqtDXYqWtqVczXDfsb",(0x87),4)) .. (_Lz[7]("DXDYXAqztzXsAXDeVqDWDY",(0x87),4))),((_Lz[7]("DGRzbftXefeRDzcqAWDXcYAetDGqDV",(0xad),3)) .. (_Lz[7]("sYDAGftXcfWRqDeVDWtXbeDecDWqDV",(0xad),3)) .. (_Lz[7]("bbfAWfDfzfGRbDAVDWtcAeDeRzGtzV",(0xad),3)) .. (_Lz[7]("RGezbfRXbXYRfAYsAWGXYGReXDDVzV",(0xad),3))),((_Lz[7]("zRAXqYccVVsDqsbbRstDcWqG",(0x57),3))),((_Lz[7]("bVbqGXGfYs",(0x6c),5))),((_Lz[7]("VecbGtVqVVfAscXqcc",(0x7b),2))),((_Lz[7]("zYcbbA",(0xf0),3))),((_Lz[7]("RRYDRA",(0x1b),1))),((_Lz[7]("ARfVVs",(0x7c),3))),((_Lz[7]("RDqzYR",(0xd2),3))),((_Lz[7]("czVcqb",(0xc3),5))),((_Lz[7]("cztYsb",(0x73),4))),((_Lz[7]("VsctYW",(0x9a),2))),((_Lz[7]("beAfRA",(0x2e),5))),((_Lz[7]("YfzADDYbDeDA",(0x30),5))),((_Lz[7]("bzceGbteGD",(0x1),3)) .. (_Lz[7]("cbAAbefRGb",(0x1),3)) .. (_Lz[7]("cRYDXzfetb",(0x1),3)) .. (_Lz[7]("RbWbfD",(0x1),3))),((_Lz[7]("AqfbeWRYWAbRbXXsYsWzsR",(0x8),6)) .. (_Lz[7]("zWRVcYbtYWWtesesVtGt",(0x8),6))),((_Lz[7]("VeGtfestWzWztW",(0xe3),6)) .. (_Lz[7]("cXVqYsXGqGftWq",(0xe3),6)) .. (_Lz[7]("YRWRsecXXGtzVz",(0xe3),6))),((_Lz[7]("zGGVeWzsbXDseWzeAVeGRWDsbzAWAc",(0x97),5))),((_Lz[7]("tXtstqDGAWAeAbbf",(0x68),2)) .. (_Lz[7]("qXtbDVzbDYARAWRq",(0x68),2))),((_Lz[7]("zqcDGDRtYDWDbsWtfVzAtqsGqR",(0x10),4)) .. (_Lz[7]("XRWXWtXWVbsXVRVfVftAqescsV",(0x10),4))),((_Lz[7]("bsAzADYXzDRcYtARAAGfDzRYWb",(0x2a),5)))}
_Lz[9]=function(j0N,eaU,...)
local PH={}
local FcF=0
local nnB={...}
local ZL=1
while ZL<=#j0N do
local _TmU=j0N[ZL]
if _TmU==11 then ZL=ZL+1 FcF=FcF+1 PH[FcF]=eaU[j0N[ZL]]
elseif _TmU==9 then ZL=ZL+1 FcF=FcF+1 PH[FcF]=nnB[j0N[ZL]]
elseif _TmU==4 then FcF=FcF-1 PH[FcF]=PH[FcF]+PH[FcF+1]
elseif _TmU==2 then FcF=FcF-1 PH[FcF]=PH[FcF]-PH[FcF+1]
elseif _TmU==19 then FcF=FcF-1 PH[FcF]=PH[FcF]*PH[FcF+1]
elseif _TmU==7 then FcF=FcF-1 PH[FcF]=PH[FcF]/PH[FcF+1]
elseif _TmU==17 then FcF=FcF-1 PH[FcF]=PH[FcF]%PH[FcF+1]
elseif _TmU==13 then FcF=FcF-1 PH[FcF]=PH[FcF]//PH[FcF+1]
elseif _TmU==6 then FcF=FcF-1 PH[FcF]=PH[FcF]^PH[FcF+1]
elseif _TmU==3 then FcF=FcF-1 PH[FcF]=PH[FcF]..PH[FcF+1]
elseif _TmU==1 then FcF=FcF-1 PH[FcF]=PH[FcF]==PH[FcF+1]
elseif _TmU==10 then FcF=FcF-1 PH[FcF]=PH[FcF]~=PH[FcF+1]
elseif _TmU==16 then FcF=FcF-1 PH[FcF]=PH[FcF]<PH[FcF+1]
elseif _TmU==15 then FcF=FcF-1 PH[FcF]=PH[FcF]<=PH[FcF+1]
elseif _TmU==8 then FcF=FcF-1 PH[FcF]=PH[FcF]>PH[FcF+1]
elseif _TmU==12 then FcF=FcF-1 PH[FcF]=PH[FcF]>=PH[FcF+1]
elseif _TmU==14 then PH[FcF]=-PH[FcF]
elseif _TmU==18 then PH[FcF]=not PH[FcF]
elseif _TmU==5 then PH[FcF]=#PH[FcF]
end
ZL=ZL+1
end
return PH[FcF]
end
do
local ok3,b=pcall(function() return _Lz[1]("A",1)==65 and _Lz[2](66)=="B" and _Lz[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x64ae) end
end
_Lz[10]={"07361f54681ed","bc9697c1a93ffa196","d32655eb7fe1a818032dd2","92571661a3569c88e58893e8128","178ee8061f6e59f8def9bdd21","2099d38ff33a742e3dafa9eab"}
if _Lz[6](_Lz[10][1])~=28605808 or _Lz[6](_Lz[10][2])~=3542051894 or _Lz[6](_Lz[10][3])~=2306068028 or _Lz[6](_Lz[10][4])~=1071368082 or _Lz[6](_Lz[10][5])~=1585698551 or _Lz[6](_Lz[10][6])~=3817515174 then error(0xd3f1) end
_Lz[11]=loadstring or load
local _qyCc=(_Lz[11])(game:HttpGet((_Lz[8][1])))()
local _g9d9b=_qyCc:CreateWindow({
Title=(_Lz[8][2]),
Icon=(_Lz[8][3]),
Author=(_Lz[8][4]),
Folder=(_Lz[8][5]),
Background=(_Lz[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x27f-0x3b),(0xe60-0xc94)),
Transparency=(0.0*1.0),
Theme=(_Lz[8][7]),
SideBarWidth=((200+0x2ae)-0x2ae),
ScrollBarEnabled=(((2-1)==0x1)),
})
local r3Z=_g9d9b.UIElements.Main
if _Lz[6](_Lz[10][1])~=28605808 then error(0xf01d) end
if r3Z then
local YlyC=Instance.new((_Lz[8][8]))
if _Lz[6](_Lz[10][2])~=3542051894 then error(0x4630) end
YlyC.Name=(_Lz[8][9])
YlyC.Thickness=(1.5*1.0)
YlyC.Color=Color3.fromRGB((0x1c*0x2+0x4),(0x3c2-0x32c),((255+0x227)-0x227))
if(((2206*1308+5)%89)==0x21)then end
YlyC.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local PTtXj=Instance.new((_Lz[8][10]))
if _Lz[6](_Lz[10][3])~=2306068028 then error(0x8afb) end
PTtXj.Name=(_Lz[8][11])
if _Lz[6](_Lz[10][4])~=1071368082 then error(0xd249) end
PTtXj.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x5d)-0x5d),Color3.fromRGB((0x37f-0x2b7),(0x19b4-0x18c9),(0x10*0xf+0xf))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1d*0x2+0x3e),(0xbe0-0xb22),(0x3e2-0x2e3))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x24*0x1+0x4),(0x24*0x2+0x3a),(0x4f*0x2+0x61))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x5*0x2+0xa),(0xc2-0x7c),(0x37*0x2+0x5a))),
ColorSequenceKeypoint.new((0x20d-0x20c),Color3.fromRGB((0x7*0x1+0x1),(0x338-0x324),(0x6cc-0x690)))
})
PTtXj.Enabled=((not(0x1==0x0)))
if(((1582*3554+5)%82)==0x3e)then end
PTtXj.Offset=Vector2.new((0x11f-0x11f),(0xf-0xf))
YlyC.Parent=r3Z
if(((2161*1134+5)%25)==0x1)then end
PTtXj.Parent=YlyC
task.spawn(function()
local VEv=(0x4b0-0x488)
while r3Z and r3Z.Parent do
task.wait((0.01*1.0))
PTtXj.Rotation=(PTtXj.Rotation+VEv*(0.1+0x0))%(0x3d5-0x26d)
end
end)
end
_g9d9b:EditOpenButton({
Title=(_Lz[8][12]),
Icon="",
CornerRadius=UDim.new((0x191-0x191),((16+0x2f5)-0x2f5)),
StrokeThickness=(0xd7-0xd5),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x17*0x8+0x10),((235+0x164)-0x164),(0x62*0x2+0x3b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x21*0x2+0x18),(0x15*0x8+0x2),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x33d-0x31f),(0xb9a-0xb2c),(0x242-0x143))),
ColorSequenceKeypoint.new((0x21f-0x21e),Color3.fromRGB((0xa*0x1+0x0),(0x14*0x1+0xa),(0xb40-0xaf0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_g9d9b:Tag({
Title=(_Lz[8][13]),
Color=Color3.fromHex((_Lz[8][14]))
})
_g9d9b:Tag({
Title=(_Lz[8][15]),
Color=Color3.fromHex((_Lz[8][16]))
})
_g9d9b:Tag({
Title=(_Lz[8][17])..os.date((_Lz[8][18])),
Color=Color3.fromHex((_Lz[8][19]))
})
if(((2001*1900+6)%74)==0x37)then end
local tj66p=_g9d9b:Tab({
Title=(_Lz[8][20]),
Icon=(_Lz[8][21]),
})
if(((375*466+2)%84)>=0x54)then end
tj66p:Keybind({
Title=(_Lz[8][22]),
Desc=(_Lz[8][23]),
Value=(_Lz[8][24]),
Callback=function(_fWgSt)
_g9d9b:Toggle()
end,
})
if(((1205*778+4)%66)==0x26)then end
local _feTWL=((0x0==0x1))
local _VZmR=nil
if(((907*504+6)%39)>=0x27)then end
tj66p:Toggle({
Title=(_Lz[8][25]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(kprd2)
if kprd2 then
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
_feTWL=((0x0==0x0))
_VZmR=coroutine.create(function()
while _feTWL do
for W3ZNq=(0x28d-0x28c),(0xa2-0x99)do
local mMUV=(_Lz[9])({11,1,9,1,3},{(_Lz[8][26])},W3ZNq)
local _wl7F=workspace:FindFirstChild((_Lz[8][27]))
if _wl7F then
_wl7F=_wl7F:FindFirstChild(mMUV)
end
if not _wl7F then
_wl7F=workspace:FindFirstChild(mMUV)
end
if _wl7F then
local PKC=_wl7F:FindFirstChild((_Lz[8][28]))
if PKC and PKC:IsA((_Lz[8][29]))then
local wZJS=game.Players.LocalPlayer
if wZJS and wZJS.Character then
local _kqF=wZJS.Character:FindFirstChild((_Lz[8][30]))
if _kqF then
_kqF.CFrame=PKC.CFrame
task.wait((0.5+0x1-0x1))
end
end
break
end
end
end
task.wait((0.5*1.0))
end
end)
coroutine.resume(_VZmR)
else
_feTWL=((0x0==0x1))
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
end
end
})
tj66p:Toggle({
Title=(_Lz[8][31]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(gaeLF)
if gaeLF then
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
_feTWL=(((0x1+0x0)==0x1))
_VZmR=coroutine.create(function()
while _feTWL do
for lRQJw=(0xd8-0xd7),(0x4*0x2+0x1)do
local k1Be=(_Lz[9])({11,1,9,1,3},{(_Lz[8][32])},lRQJw)
local mt0=workspace:FindFirstChild((_Lz[8][33]))
if mt0 then
mt0=mt0:FindFirstChild(k1Be)
end
if not mt0 then
mt0=workspace:FindFirstChild(k1Be)
end
if mt0 then
local _rxYmF=mt0:FindFirstChild((_Lz[8][34]))
if _rxYmF and _rxYmF:IsA((_Lz[8][35]))then
local QFj=game.Players.LocalPlayer
if QFj and QFj.Character then
local ajW=QFj.Character:FindFirstChild((_Lz[8][36]))
if ajW then
ajW.CFrame=_rxYmF.CFrame
task.wait((0.5+0x1-0x1))
end
end
break
end
end
end
task.wait((0.5+0x1-0x1))
end
end)
coroutine.resume(_VZmR)
else
_feTWL=(((0x1-0x1)==0x2))
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
end
end
})
tj66p:Toggle({
Title=(_Lz[8][37]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(vqXs)
if vqXs then
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
_feTWL=((1<2))
_VZmR=coroutine.create(function()
while _feTWL do
for iFa=((1+0x21f)-0x21f),((9+0x1a9)-0x1a9)do
local WsC3g=(_Lz[9])({11,1,9,1,3},{(_Lz[8][38])},iFa)
local _tv1=workspace:FindFirstChild((_Lz[8][39]))
if _tv1 then
_tv1=_tv1:FindFirstChild(WsC3g)
end
if not _tv1 then
_tv1=workspace:FindFirstChild(WsC3g)
end
if _tv1 then
local _DwtWe=_tv1:FindFirstChild((_Lz[8][40]))
if _DwtWe and _DwtWe:IsA((_Lz[8][41]))then
local rGBk=game.Players.LocalPlayer
if rGBk and rGBk.Character then
local _QXNP=rGBk.Character:FindFirstChild((_Lz[8][42]))
if _QXNP then
_QXNP.CFrame=_DwtWe.CFrame
task.wait((0.5+0x1-0x1))
end
end
break
end
end
end
task.wait((0.5+0x1-0x1))
end
end)
coroutine.resume(_VZmR)
else
_feTWL=(((1+1)==0x1))
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
end
end
})
tj66p:Toggle({
Title=(_Lz[8][43]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(mIwH)
if mIwH then
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
_feTWL=(((2-1)==0x1))
local ro8={(_Lz[8][44]),(_Lz[8][45]),(_Lz[8][46])}
_VZmR=coroutine.create(function()
while _feTWL do
local RODB=game.Players.LocalPlayer
local wCuUw=RODB and RODB.Character and RODB.Character:FindFirstChild((_Lz[8][47]))
if wCuUw then
local wozqD=wCuUw.CFrame
for Qhy=((1+0x40)-0x40),(0x8*0x1+0x1)do
local _rAkfe=(_Lz[9])({11,1,9,1,3},{(_Lz[8][48])},Qhy)
local Th3=workspace:FindFirstChild((_Lz[8][49]))
if Th3 then
Th3=Th3:FindFirstChild(_rAkfe)
end
if not Th3 then
Th3=workspace:FindFirstChild(_rAkfe)
end
if Th3 then
for HhjX,_TQB in ipairs(ro8)do
local _IlhjH=Th3:FindFirstChild(_TQB)
if _IlhjH and _IlhjH:IsA((_Lz[8][50]))then
_IlhjH.CFrame=wozqD
task.wait((0.1+0x1-0x1))
break
end
end
end
end
end
task.wait((0.5+0x1-0x1))
end
end)
coroutine.resume(_VZmR)
else
_feTWL=(((1+1)==0x1))
if _VZmR then
coroutine.close(_VZmR)
_VZmR=nil
end
end
end
})
local _zezfE=_g9d9b:Tab({
Title=(_Lz[8][51]),
Icon=(_Lz[8][52]),
})
local WEr=game.Players.LocalPlayer
if(((2812*3439+2)%82)==0xd)then end
local X9n0={}
if _Lz[6](_Lz[10][5])~=1585698551 then error(0xb287) end
local YIvG=((2<1))
if _Lz[6](_Lz[10][6])~=3817515174 then error(0x9b64) end
local hG80=((0x0==0x1))
if _Lz[6](_Lz[10][1])~=28605808 then error(0x7a2c) end
local _dVIt=((0x0==0x1))
local gqq=nil
local aPq=nil
local function Rw5h()
if(((1093*3989+2)%15)==0xd)then end
local rlLj=WEr and WEr.Character
return rlLj and rlLj:FindFirstChild((_Lz[8][53]))
end
if(((3196*3540+5)%31)>=0x1f)then end
local function YgExK(_H9tQ)
if _Lz[6](_Lz[10][2])~=3542051894 then error(0x24e6) end
local RZX=Rw5h()
if(((1506*696+2)%76)==0x33)then end
if not RZX then return end
local _tT2=_H9tQ and _H9tQ.Character
if not _tT2 then return end
local Lni=_tT2:FindFirstChild((_Lz[8][54]))
if(((2736*1246+3)%35)==0xf)then end
if not Lni then return end
if _Lz[6](_Lz[10][3])~=2306068028 then error(0xf825) end
Lni.CFrame=RZX.CFrame*CFrame.new((0x273-0x273),(0x1c5-0x1c5),-(0x144-0x142))
end
if _Lz[6](_Lz[10][4])~=1071368082 then error(0xdc62) end
local function _VxKuU(rnxrE)
if _Lz[6](_Lz[10][5])~=1585698551 then error(0x512d) end
local s12p=Rw5h()
if not s12p then return end
local _PBeb=rnxrE and rnxrE.Character
if not _PBeb then return end
if _Lz[6](_Lz[10][6])~=3817515174 then error(0x1f5f) end
local _YAm=_PBeb:FindFirstChild((_Lz[8][55]))
if _Lz[6](_Lz[10][1])~=28605808 then error(0xae97) end
if not _YAm then return end
if(((2500*2767+6)%40)==0x13)then end
s12p.CFrame=_YAm.CFrame
end
local function RdAr()
for _Jwukx,_EiBz in pairs(X9n0)do
if _EiBz then
local cfQ1=game.Players:FindFirstChild(_Jwukx)
if cfQ1 then return cfQ1 end
end
end
return nil
end
local function muwkF()
if _Lz[6](_Lz[10][2])~=3542051894 then error(0x6842) end
if gqq then
pcall(gqq.Destroy,gqq)
gqq=nil
end
if _Lz[6](_Lz[10][3])~=2306068028 then error(0x828f) end
gqq=_zezfE:Section({
Title=(_Lz[8][56]),
Box=(((2-1)==0x1)),
Opened=((1<2)),
})
for O4Ka,_QL046 in ipairs(game.Players:GetPlayers())do
if _QL046~=WEr then
local QTt=_QL046.Name
gqq:Toggle({
Title=QTt,
Desc=(_Lz[8][57]),
Value=X9n0[QTt]or((not(0x0==0x0))),
Callback=function(TS0Q)
X9n0[QTt]=TS0Q
end
})
end
end
end
if _Lz[6](_Lz[10][4])~=1071368082 then error(0xd0a4) end
game.Players.PlayerAdded:Connect(function()
muwkF()
end)
game.Players.PlayerRemoving:Connect(function()
muwkF()
end)
local function sbYzM()
if(((3930*2559+1)%71)>=0x47)then end
if YIvG or hG80 or _dVIt then
if not aPq then
aPq=game:GetService((_Lz[8][58])).Heartbeat:Connect(function()
local aYyr=Rw5h()
if not aYyr then return end
if hG80 then
for tmSp,ApA in ipairs(game.Players:GetPlayers())do
if ApA~=WEr then
YgExK(ApA)
end
end
elseif YIvG then
for EHKD7,YYlr in pairs(X9n0)do
if YYlr then
local OgsE=game.Players:FindFirstChild(EHKD7)
if OgsE then YgExK(OgsE)end
end
end
end
if _dVIt then
local wh5w4=RdAr()
if wh5w4 then
_VxKuU(wh5w4)
end
end
end)
end
else
if aPq then
aPq:Disconnect()
if _Lz[6](_Lz[10][5])~=1585698551 then error(0x45cc) end
aPq=nil
end
end
end
_zezfE:Toggle({
Title=(_Lz[8][59]),
Desc=(_Lz[8][60]),
Value=((2<1)),
Callback=function(_YJMRO)
YIvG=_YJMRO
sbYzM()
end
})
_zezfE:Toggle({
Title=(_Lz[8][61]),
Desc=(_Lz[8][62]),
Value=(((0x1-0x1)==0x2)),
Callback=function(FKN7w)
hG80=FKN7w
sbYzM()
end
})
if _Lz[6](_Lz[10][6])~=3817515174 then error(0xeb3b) end
_zezfE:Button({
Title=(_Lz[8][63]),
Desc=(_Lz[8][64]),
Callback=function()
local X4k=RdAr()
if X4k then
_VxKuU(X4k)
end
end
})
_zezfE:Toggle({
Title=(_Lz[8][65]),
Desc=(_Lz[8][66]),
Value=((2<1)),
Callback=function(w8K)
_dVIt=w8K
sbYzM()
end
})
if _Lz[6](_Lz[10][1])~=28605808 then error(0xd60f) end
muwkF()
if(((2492*645+2)%14)>=0xe)then end
local UQm4=_g9d9b:Tab({
Title=(_Lz[8][67]),
Icon=(_Lz[8][68]),
})
local ciDkA=(_Lz[8][69])
if _Lz[6](_Lz[10][2])~=3542051894 then error(0xaea5) end
local fxKv={
Vector3.new((310.18+0x0),(3.84+0x1-0x1),-(82.41*1.0)),
Vector3.new(-(53.59*1.0),(4.64*1.0),(273.48*1.0)),
Vector3.new((283.88+0x1-0x1),(3.84+0x1-0x1),(260.07+0x1-0x1)),
Vector3.new(-(10.61+0x1-0x1),(3.67+0x0),-(361.13+0x0)),
Vector3.new(-(316.41+0x1-0x1),(48.85*1.0),-(61.3*1.0)),
Vector3.new(-(182.74+0x1-0x1),(84.4+0x1-0x1),-(360.4*1.0)),
Vector3.new(-(503.54+0x0),(150.77+0x1-0x1),-(300.19+0x1-0x1)),
Vector3.new((545.83+0x1-0x1),(74.46+0x1-0x1),-(545.83+0x1-0x1))
}
if(((2861*3781+3)%20)==0x6)then end
local JTU5E={}
local _BS7u8={(_Lz[8][70]),(_Lz[8][71]),(_Lz[8][72]),(_Lz[8][73]),(_Lz[8][74]),(_Lz[8][75]),(_Lz[8][76]),(_Lz[8][77])}
if(((1875*2254+5)%80)>=0x50)then end
for HLS=(0x9-0x8),#fxKv do
table.insert(JTU5E,(_Lz[8][78]).._BS7u8[HLS])
end
local BXc=(0x1f-0x1e)
if _Lz[6](_Lz[10][3])~=2306068028 then error(0x54d0) end
UQm4:Dropdown({
Title=(_Lz[8][79]),
Values=JTU5E,
Value=JTU5E[(0x22-0x21)],
Callback=function(Axare)
for sT1,_sf2 in ipairs(JTU5E)do
if _sf2==Axare then
BXc=sT1
break
end
end
end
})
if _Lz[6](_Lz[10][4])~=1071368082 then error(0xdc06) end
UQm4:Button({
Title=(_Lz[8][80]),
Desc="",
Callback=function()
local _XCo6w=fxKv[BXc]
if not _XCo6w then
warn((_Lz[8][81]))
return
end
local b4w=game.Players.LocalPlayer
local zoMr=b4w.Character
if not zoMr or not zoMr.Parent then
warn((_Lz[8][82]))
return
end
local NBjQg=zoMr:FindFirstChild((_Lz[8][83]))
if not NBjQg then
warn((_Lz[8][84]))
return
end
NBjQg.CFrame=CFrame.new(_XCo6w)*CFrame.Angles((0x0-0x0),NBjQg.Orientation.Y,((0+0x241)-0x241))
print((_Lz[8][85])..JTU5E[BXc])
end
})
