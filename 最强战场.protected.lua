--[[ This file is protected by ylw ]]
local Ao9={}
Ao9[1],Ao9[2],Ao9[3]=string.byte,string.char,table.concat
Ao9[4]=(function()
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
Ao9[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Ao9[1](s,i))%0x100000000 end
return h%0x100000000
end
Ao9[5]={}
do local t="zfWcVbRXGDeYAtqs" for i=1,#t do Ao9[5][Ao9[1](t,i)]=i-1 end end
Ao9[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Ao9[2](Ao9[4](Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Ao9[2]((Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Ao9[4](Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)],(k*j)%256) o[j]=Ao9[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Ao9[2]((Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Ao9[2](Ao9[4](Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Ao9[5][Ao9[1](s,i*2-1)]*16+Ao9[5][Ao9[1](s,i*2)] o[j]=Ao9[2]((255-((e-(k+j*9)%256))%256)) end
end
return Ao9[3](o)
end
Ao9[9]=function(_MdN,iEw,...)
local VaY={}
local _xa=0
local _FM={...}
local _t3n=1
while _t3n<=#_MdN do
local wCH=_MdN[_t3n]
if wCH==7 then _t3n=_t3n+1 _xa=_xa+1 VaY[_xa]=iEw[_MdN[_t3n]]
elseif wCH==16 then _t3n=_t3n+1 _xa=_xa+1 VaY[_xa]=_FM[_MdN[_t3n]]
elseif wCH==1 then _xa=_xa-1 VaY[_xa]=VaY[_xa]+VaY[_xa+1]
elseif wCH==8 then _xa=_xa-1 VaY[_xa]=VaY[_xa]-VaY[_xa+1]
elseif wCH==15 then _xa=_xa-1 VaY[_xa]=VaY[_xa]*VaY[_xa+1]
elseif wCH==5 then _xa=_xa-1 VaY[_xa]=VaY[_xa]/VaY[_xa+1]
elseif wCH==19 then _xa=_xa-1 VaY[_xa]=VaY[_xa]%VaY[_xa+1]
elseif wCH==13 then _xa=_xa-1 VaY[_xa]=VaY[_xa]//VaY[_xa+1]
elseif wCH==4 then _xa=_xa-1 VaY[_xa]=VaY[_xa]^VaY[_xa+1]
elseif wCH==6 then _xa=_xa-1 VaY[_xa]=VaY[_xa]..VaY[_xa+1]
elseif wCH==9 then _xa=_xa-1 VaY[_xa]=VaY[_xa]==VaY[_xa+1]
elseif wCH==3 then _xa=_xa-1 VaY[_xa]=VaY[_xa]~=VaY[_xa+1]
elseif wCH==18 then _xa=_xa-1 VaY[_xa]=VaY[_xa]<VaY[_xa+1]
elseif wCH==11 then _xa=_xa-1 VaY[_xa]=VaY[_xa]<=VaY[_xa+1]
elseif wCH==17 then _xa=_xa-1 VaY[_xa]=VaY[_xa]>VaY[_xa+1]
elseif wCH==10 then _xa=_xa-1 VaY[_xa]=VaY[_xa]>=VaY[_xa+1]
elseif wCH==12 then VaY[_xa]=-VaY[_xa]
elseif wCH==14 then VaY[_xa]=not VaY[_xa]
elseif wCH==2 then VaY[_xa]=#VaY[_xa]
end
_t3n=_t3n+1
end
return VaY[_xa]
end
do
local ok3,b=pcall(function() return Ao9[1]("A",1)==65 and Ao9[2](66)=="B" and Ao9[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcf93) end
end
Ao9[10]={"c35bb4f3e2ed906364c2","f92b6dc3c996","531f7052eb3390ca9a3fa0f89e","66da3fc711cacf2e29cfd3","b84e65ae0db7d6c934f"}
if Ao9[6](Ao9[10][1])~=1001318017 or Ao9[6](Ao9[10][2])~=3082550944 or Ao9[6](Ao9[10][3])~=2220275555 or Ao9[6](Ao9[10][4])~=1099352801 or Ao9[6](Ao9[10][5])~=66199062 then error(0x7733) end
Ao9[11]=loadstring or load
local _kL2lJ=(Ao9[11])(game:HttpGet(((Ao9[7]("fRssqAtbAfGbqcsRDVDWXXWcXtVqVzWDcYcDftzRqXstssARtGYXYbYcDqtDRXXqXczVRf",(0x71),1)) .. (Ao9[7]("fYsWsVtWGcGqstsRAYtAXWRGXAbVfYWDWYcezAzRetqWstAztGqAYtYAGcDDWeRbRRbs",(0x71),1)))))()
local fV3O=_kL2lJ:CreateWindow({
Title=((Ao9[7]("ssqAeAqYqXtAYA",(0x69),2))),
Icon=((Ao9[7]("RVRGbfVR",(0xb3),6))),
Author=((Ao9[7]("VRVGfqcWcVfW",(0x17),1))),
Folder=((Ao9[7]("GqDfAfXWRRRfXf",(0xb5),6))),
Background=((Ao9[7]("RzDzVcVXcsWDRcfWfszbcssRsYqeqzfWzXsqsbeReGDWDtezAfXeRsXWDqRfVbVDcVcRWsbqbbVfsssDqAqcqR",(0x46),6)) .. (Ao9[7]("bGVGctXRRWRzbRVYVccRWAWXWcfVzGzfsqAXYDYcDADRGYXDXGXeXRRXbAbDVVcsXzWGWVWczqVcsRsAsRqD",(0x46),6))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x31d8-0x2f94),(0x3ee4-0x3d18)),
Transparency=(0.0*1.0),
Theme=((Ao9[7]("teYRezDs",(0xdb),3))),
SideBarWidth=((200+0xcd)-0xcd),
ScrollBarEnabled=((not(0x1==0x0))),
})
if Ao9[6](Ao9[10][1])~=1001318017 then error(0xf252) end
local _jJu3=fV3O.UIElements.Main
if _jJu3 then
local T9rv=Instance.new(((Ao9[7]("fDzestsfqRsqssqe",(0x37),6))))
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x68de) end
T9rv.Name=((Ao9[7]("XsXzRcbXVARVVDczczbf",(0x8b),6)))
if(((483*762+4)%52)==0x18)then end
T9rv.Thickness=(1.5+0x1-0x1)
T9rv.Color=Color3.fromRGB((0x4*0x2+0x34),((150+0xcf)-0xcf),(0x27a-0x17b))
T9rv.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _aLR=Instance.new(((Ao9[7]("efWDqqcXAARbXYcfYeVW",(0x17),3))))
if(((298*1322+3)%16)==0xb)then end
_aLR.Name=((Ao9[7]("tzsbsDqVAfqXtfAsAsARAeAY",(0x6d),4)))
if(((3882*3293+2)%95)>=0x5f)then end
_aLR.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2f3)-0x2f3),Color3.fromRGB(((200+0x1ff)-0x1ff),(0xeb0-0xdc5),(0x2da-0x1db))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x2e0-0x268),(0x17*0x8+0x6),(0x1b*0x9+0xc))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x12*0x2+0x4),(0x1450-0x13ce),(0x1a*0x9+0x15))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x2d0-0x2bc),(0x10*0x4+0x6),(0x1450-0x1388))),
ColorSequenceKeypoint.new((0x87-0x86),Color3.fromRGB(((8+0x9d)-0x9d),(0x154-0x140),(0xf*0x2+0x1e)))
})
if(((3667*954+2)%30)==0x16)then end
_aLR.Enabled=((not(0x1==0x0)))
_aLR.Offset=Vector2.new(((0+0x179)-0x179),((0+0x8b)-0x8b))
T9rv.Parent=_jJu3
_aLR.Parent=T9rv
if(((133*1192+2)%13)==0x6)then end
task.spawn(function()
local Morw=(0x279-0x251)
while _jJu3 and _jJu3.Parent do
task.wait((0.01+0x1-0x1))
_aLR.Rotation=(_aLR.Rotation+Morw*(0.1*1.0))%((360+0x222)-0x222)
end
end)
end
if(((239*2951+5)%83)==0x48)then end
fV3O:EditOpenButton({
Title=((Ao9[7]("ttYYtcfWGfqADD",(0x5d),3))),
Icon="",
CornerRadius=UDim.new((0xaa-0xaa),(0x18c-0x17c)),
StrokeThickness=((2+0x120)-0x120),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xb7-0xb7),Color3.fromRGB((0x1b58-0x1a90),((235+0x190)-0x190),(0x34a-0x24b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xd*0x2+0x40),(0x135-0x8b),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x11*0x1+0xd),((110+0x15e)-0x15e),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0x1a2-0x1a1),Color3.fromRGB((0x3*0x2+0x4),(0x107-0xe9),((80+0x95)-0x95)))
}),
Draggable=((not(0x1==0x0))),
})
if(((233*3762+2)%64)==0x3)then end
fV3O:Tag({
Title=((Ao9[7]("stDeYqAADX",(0x8c),5)) .. (Ao9[7]("YDsYGbGcAW",(0x8c),5)) .. (Ao9[7]("YbeGAXDADs",(0x8c),5)) .. (Ao9[7]("sADzGG",(0x8c),5))),
Color=Color3.fromHex(((Ao9[7]("RzXqRGXVbqRebV",(0xbe),4))))
})
if Ao9[6](Ao9[10][3])~=2220275555 then error(0x6236) end
fV3O:Tag({
Title=((Ao9[7]("AWtXGbADtzRDGAGfVseYGRcc",(0x11),6))),
Color=Color3.fromHex(((Ao9[7]("YDYWAfYeYceAGW",(0x58),2))))
})
if(((386*1526+6)%82)==0xc)then end
fV3O:Tag({
Title=((Ao9[7]("RqsfXcRXDeGfeDtGVVfecRXXqsVV",(0x1a),3)))..os.date(((Ao9[7]("AzqsYqYfsVeseWtA",(0x60),4)))),
Color=Color3.fromHex(((Ao9[7]("RqRWbDbWbbVYbX",(0x72),6))))
})
if(((949*2992+2)%30)==0x14)then end
local _ZzC=game.Players.LocalPlayer
local _NA2=_ZzC.Character or _ZzC.CharacterAdded:Wait()
if(((783*3803+4)%29)==0xf)then end
local _mla=_NA2:WaitForChild(((Ao9[7]("GAbtqeqYWDcY",(0xbf),3)) .. (Ao9[7]("ctVtzefGcGWD",(0xbf),3)) .. (Ao9[7]("YYfeRGYe",(0xbf),3))))
local yfRZY=((0x0==0x1))
local qvBV=(0x3*0x2+0x9)
if(((3029*1016+3)%21)>=0x15)then end
local _n8N=((Ao9[7]("tzARAt",(0xd6),1)))
local R6Adv=((0+0x309)-0x309)
local _a6ah
local ir0K=((not(0x0==0x0)))
if(((2176*1954+1)%51)>=0x33)then end
local Noxy=(((1+1)==0x1))
local _fPB3=(((1+1)==0x1))
if(((825*481+5)%47)==0x7)then end
local svN=(((1+1)==0x1))
local LoN=((0x0==0x1))
if Ao9[6](Ao9[10][4])~=1099352801 then error(0x1c74) end
local cPF0n=""
if Ao9[6](Ao9[10][5])~=66199062 then error(0x43cf) end
local iT0=nil
local _ivM=(((1+1)==0x1))
local tMyv=(((0x1-0x1)==0x2))
local _Ocdzx={
[((Ao9[7]("XtXVXtbtRebf",(0xbb),6)) .. (Ao9[7]("AfetXeRAbGbq",(0xbb),6)) .. (Ao9[7]("YGYfeeebDYDV",(0xbb),6)) .. (Ao9[7]("YseqebezDRGt",(0xbb),6)))]=((0x0==0x0)),
[((Ao9[7]("VWbscWcRfXzW",(0x23),1)) .. (Ao9[7]("bbVDWcccbqbq",(0x23),1)) .. (Ao9[7]("fszAXeRcbWVX",(0x23),1)) .. (Ao9[7]("zDzeXqRsbVVf",(0x23),1)))]=((1<2)),
[((Ao9[7]("fszDfzzDszzzqcqA",(0x73),2)) .. (Ao9[7]("tstVAqAbYqAWqbqc",(0x73),2)) .. (Ao9[7]("qWtXtVAAAWYYYWYf",(0x73),2)))]=((0x0==0x0)),
[((Ao9[7]("ARecYRYeDYGRRXXY",(0xa7),1)) .. (Ao9[7]("ttebsVsVAXAVczce",(0xa7),1)) .. (Ao9[7]("GbsfssqAtGAAcecX",(0xa7),1)))]=(((2-1)==0x1)),
[((Ao9[7]("bXbGcYctfqGfWWWb",(0x2),3)) .. (Ao9[7]("ccWtfssGseebVWDV",(0x2),3)) .. (Ao9[7]("VcftWsVDDYGbWXXf",(0x2),3)))]=((1<2)),
[((Ao9[7]("DWGYXWGWRbRq",(0xf5),2)) .. (Ao9[7]("VqbWXbXcXXRf",(0xf5),2)) .. (Ao9[7]("bbbfVccAcVWY",(0xf5),2)) .. (Ao9[7]("bRVeVbcAcYcV",(0xf5),2)))]=((not(0x1==0x0))),
[((Ao9[7]("tYAqtXtcAR",(0x53),5)) .. (Ao9[7]("teADtYtYtf",(0x53),5)) .. (Ao9[7]("DcGcGzGcGX",(0x53),5)) .. (Ao9[7]("DeDADGGVGz",(0x53),5)) .. (Ao9[7]("DsDeDqGV",(0x53),5)))]=((1<2)),
[((Ao9[7]("DsDWGYDXGeGsDeXRRARAcfWf",(0xf5),5)) .. (Ao9[7]("AWAfAfAbAAAtAXcXcfctcqcG",(0xf5),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("WctfeqztXezD",(0x2e),3)) .. (Ao9[7]("qRVbsqfAfYXG",(0x2e),3)) .. (Ao9[7]("bXtbqYeDVstA",(0x2e),3)) .. (Ao9[7]("cXRbGYtDRsbt",(0x2e),3)))]=((1<2)),
[((Ao9[7]("GXtscRtsYRqs",(0xc8),3)) .. (Ao9[7]("VWVYRRAqtXDq",(0xc8),3)) .. (Ao9[7]("DcqYXcXYGcce",(0xc8),3)) .. (Ao9[7]("sceYWcfYsceY",(0xc8),3)))]=((0x0==0x0)),
[((Ao9[7]("qXseqcsstW",(0xc9),5)) .. (Ao9[7]("qRstqssXAb",(0xc9),5)) .. (Ao9[7]("esYXYVesDc",(0xc9),5)) .. (Ao9[7]("ezeGeWeYDf",(0xc9),5)) .. (Ao9[7]("ezeseDet",(0xc9),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("fAWzVcVfVbWscRWsfRWRzDfW",(0x99),2)) .. (Ao9[7]("WbfqfzzezesAsYqtqYqztGAs",(0x99),2)))]=((1<2)),
[((Ao9[7]("RDVeVtWccAWszAzWqesVeXGb",(0xe),1)) .. (Ao9[7]("cVfDzXXVXXRGbGVqYReDeeDY",(0xe),1)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("DsGDDzGDXzGzRcRA",(0xf3),2)) .. (Ao9[7]("bqbXVqVbcqVWRbRc",(0xf3),2)) .. (Ao9[7]("bAbYbfVsVbVzcXcf",(0xf3),2)))]=((1<2)),
[((Ao9[7]("XGXfbGRGVYbV",(0xdb),2)) .. (Ao9[7]("cVcGbYbDbtVX",(0xdb),2)) .. (Ao9[7]("cDcXWDWcfeff",(0xdb),2)) .. (Ao9[7]("cbccWDWzWWfD",(0xdb),2)))]=((not(0x1==0x0))),
[((Ao9[7]("tbtYAVYYAVeVYfDG",(0x2),6)) .. (Ao9[7]("fRztzRsssRqWesef",(0x2),6)) .. (Ao9[7]("fzzYzfsAqsqctttc",(0x2),6)))]=(((2-1)==0x1)),
[((Ao9[7]("XeXXbeVqVsce",(0xfb),1)) .. (Ao9[7]("RtRfVYVYzRRR",(0xfb),1)) .. (Ao9[7]("WXWVfffezAXG",(0xfb),1)) .. (Ao9[7]("ceWAfVfAzYXY",(0xfb),1)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("tzYYAAYzYtYG",(0x9d),4)) .. (Ao9[7]("AcAtYtYcGVXV",(0x9d),4)) .. (Ao9[7]("GtGeGGXsXeXD",(0x9d),4)) .. (Ao9[7]("DzGAGDGRGfXA",(0x9d),4)))]=((not(0x1==0x0))),
[((Ao9[7]("sVsftGAAADYVYfDbGXDscWce",(0x79),1)) .. (Ao9[7]("eDeWDVDtGesVqWtftDAYctWW",(0x79),1)))]=(((2-1)==0x1)),
[((Ao9[7]("RRRWfzDAse",(0xdd),3)) .. (Ao9[7]("fXqWtzqAqe",(0xdd),3)) .. (Ao9[7]("fWRXRbVGXq",(0xdd),3)) .. (Ao9[7]("zWzXsVsDtq",(0xdd),3)) .. (Ao9[7]("qXGVtDYq",(0xdd),3)))]=(((2-1)==0x1)),
[((Ao9[7]("sfqVsfqtsAqfszqA",(0x40),5)) .. (Ao9[7]("qeqWYcecezecefeG",(0x40),5)) .. (Ao9[7]("YXYqYeYGYReceRee",(0x40),5)))]=((0x0==0x0)),
[((Ao9[7]("WAfXWGzAfDfV",(0x41),4)) .. (Ao9[7]("fsWDfDzsqztz",(0x41),4)) .. (Ao9[7]("qDqRqVtttste",(0x41),4)) .. (Ao9[7]("qYqGqbqztRtf",(0x41),4)))]=((not(0x1==0x0))),
[((Ao9[7]("VRqWsztAbe",(0x7d),3)) .. (Ao9[7]("cXRWczeAVe",(0x7d),3)) .. (Ao9[7]("cWqXGbzGtq",(0x7d),3)) .. (Ao9[7]("RWtXzVDDqq",(0x7d),3)) .. (Ao9[7]("YXWVADqq",(0x7d),3)))]=((0x0==0x0)),
[((Ao9[7]("eDesDGGsDGXGGbRA",(0xd6),6)) .. (Ao9[7]("qeqztetcAeYRGcXb",(0xd6),6)) .. (Ao9[7]("qRtAtbAYAzYXYzeD",(0xd6),6)))]=(((2-1)==0x1)),
[((Ao9[7]("fDzAzDfbzVzDfGsV",(0xb4),5)) .. (Ao9[7]("zWzeVYbYbGVYVDYc",(0xb4),5)) .. (Ao9[7]("bqbDVGVzVVVqVbYX",(0xb4),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("WGzbzAqzstqGAtAfeYeYqRAR",(0x4d),1)) .. (Ao9[7]("XbbRVfYcYXeYDfGRsWstqAtA",(0x4d),1)))]=(((2-1)==0x1)),
[((Ao9[7]("sztYqAtztttGAbAs",(0x7d),4)) .. (Ao9[7]("qXtteqDqDDDRDbGA",(0x7d),4)) .. (Ao9[7]("YWeqeGebDADYDGGY",(0x7d),4)))]=((0x0==0x0)),
[((Ao9[7]("GbRAXAbsRG",(0xef),2)) .. (Ao9[7]("XRXVXGRWRD",(0xef),2)) .. (Ao9[7]("VXcAccWAcz",(0xef),2)) .. (Ao9[7]("VYVccDcRWG",(0xef),2)) .. (Ao9[7]("cqcDcVWY",(0xef),2)))]=((0x0==0x0)),
[((Ao9[7]("VcbRVsbYVqccWRcWWzWGXbXt",(0x97),5)) .. (Ao9[7]("fqzbzWzDzAXfXbXqXAXeXtRe",(0x97),5)))]=((not(0x1==0x0))),
[((Ao9[7]("VqcDVeWqcYcRWcWtftfcqVtV",(0x1f),4)) .. (Ao9[7]("zYzGzGsqsYsAqsqDqAqRtYtt",(0x1f),4)))]=((1<2)),
[((Ao9[7]("YGAfefeqDb",(0xff),6)) .. (Ao9[7]("AXYDebeYDV",(0xff),6)) .. (Ao9[7]("sbsfqeqfAt",(0xff),6)) .. (Ao9[7]("sYqqqztttR",(0xff),6)) .. (Ao9[7]("szqftYtb",(0xff),6)))]=((0x0==0x0)),
[((Ao9[7]("VccAWcccfRfs",(0xa6),2)) .. (Ao9[7]("sszcWRWVWGfW",(0xa6),2)) .. (Ao9[7]("zbsesXsfqbtA",(0xa6),2)) .. (Ao9[7]("zcsqscqYqDqb",(0xa6),2)))]=((1<2)),
[((Ao9[7]("fzztzVqGqbtztbADecYctqtq",(0x55),1)) .. (Ao9[7]("VtbqVeYtebDWGVGVsYqbtbAV",(0x55),1)))]=((0x0==0x0)),
[((Ao9[7]("XWXYbYRGVs",(0xb9),6)) .. (Ao9[7]("GfXcbsRbVq",(0xb9),6)) .. (Ao9[7]("eseYeVDYGX",(0xb9),6)) .. (Ao9[7]("YceDDADfGA",(0xb9),6)) .. (Ao9[7]("eVDeDXGs",(0xb9),6)))]=(((2-1)==0x1)),
[((Ao9[7]("sztYqAtztt",(0x7d),4)) .. (Ao9[7]("sftqqGtGAq",(0x7d),4)) .. (Ao9[7]("YGeGecezDe",(0x7d),4)) .. (Ao9[7]("YWesetecec",(0x7d),4)) .. (Ao9[7]("YfeYeYDs",(0x7d),4)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("ztqzstqDsGstsVqzsqsqeXGs",(0x3e),5)) .. (Ao9[7]("bzYcYbYAYtYXeXeXeXeceGDz",(0x3e),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("qXDeAsfcVRsYGqsc",(0xd4),3)) .. (Ao9[7]("qcAsqYtReWtsqqVW",(0xd4),3)) .. (Ao9[7]("GcqstYYXRcfscYYX",(0xd4),3)))]=((not(0x1==0x0))),
[((Ao9[7]("stsqtftXYzecYGDqDqRzWYcf",(0x82),1)) .. (Ao9[7]("ezetDDGWsbqDqYtqAVcWWbWt",(0x82),1)))]=((0x0==0x0)),
[((Ao9[7]("AVesAzeVYfeADDec",(0xa9),4)) .. (Ao9[7]("YYYfGWXWRtReRXRV",(0xa9),4)) .. (Ao9[7]("GbXsXtXDXzRtRbRX",(0xa9),4)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("cscWWYcXWeWs",(0xa5),5)) .. (Ao9[7]("WGWVcecWRcXc",(0xa5),5)) .. (Ao9[7]("RWRfRzRWRzRt",(0xa5),5)) .. (Ao9[7]("XYRcRRRWReRs",(0xa5),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("RsbeRYVsbAbX",(0xfe),4)) .. (Ao9[7]("RWRAbAbWWcfc",(0xfe),4)) .. (Ao9[7]("WAWDWRWzWWfe",(0xfe),4)) .. (Ao9[7]("cWWsWeWbWffX",(0xfe),4)))]=((1<2)),
[((Ao9[7]("zbszzfqbsWqtteqVtVAeDYGY",(0x68),4)) .. (Ao9[7]("AWYsYAYRYGeseqefeVDDDeDb",(0x68),4)))]=((1<2)),
[((Ao9[7]("WVftzVfVsXzz",(0x87),2)) .. (Ao9[7]("qzqVzXzbzDsc",(0x87),2)) .. (Ao9[7]("qfqftRAsARYt",(0x87),2)) .. (Ao9[7]("qVtYtGAAARAf",(0x87),2)))]=((1<2)),
[((Ao9[7]("XbRGXbXfRzRbXARG",(0x2),5)) .. (Ao9[7]("RqRqcXcscAWXWeWs",(0x2),5)) .. (Ao9[7]("cqcecsWcWcWsWqWs",(0x2),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("WRzcfRfesYqR",(0x47),1)) .. (Ao9[7]("cffbzXfsYWYe",(0x47),1)) .. (Ao9[7]("XYbzbtVGYset",(0x47),1)) .. (Ao9[7]("RcbVbsVAYDeW",(0x47),1)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("ftfzztfDzGzt",(0xb6),5)) .. (Ao9[7]("zezRfAfAVfbf",(0xb6),5)) .. (Ao9[7]("VzVcVRVYVAVR",(0xb6),5)) .. (Ao9[7]("bGVWVtVDVWVX",(0xb6),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("bAVRVtVRWtctWzWD",(0xb0),2)) .. (Ao9[7]("fGfbzYzWsYssWWWz",(0xb0),2)) .. (Ao9[7]("ftfDfczbsqsXsWqX",(0xb0),2)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("ccfsqAtqAetzYDYzYDDDeRGt",(0xf7),6)) .. (Ao9[7]("cWWbfXfbzbzbsbqeqftqtXtz",(0xf7),6)))]=(((2-1)==0x1)),
[((Ao9[7]("qXqzAXtXYeAc",(0x4a),2)) .. (Ao9[7]("eceXAeAGAAYR",(0x4a),2)) .. (Ao9[7]("ebDtDRDcGDGz",(0x4a),2)) .. (Ao9[7]("ebDtDeDWGqGe",(0x4a),2)))]=((1<2)),
[((Ao9[7]("XARXXGbARDRVbfbY",(0xf1),4)) .. (Ao9[7]("XcRDceWeWbWWWzfG",(0xf1),4)) .. (Ao9[7]("ctcYcVWqWAWWWffq",(0xf1),4)))]=(((2-1)==0x1)),
[((Ao9[7]("WbcGWbzffzfbzAfGzRfRVsbX",(0xaa),5)) .. (Ao9[7]("XGRYRGbWbRbsbGbebqVfVAVG",(0xaa),5)))]=((0x0==0x0)),
[((Ao9[7]("VtVVVtWtceWf",(0x8b),6)) .. (Ao9[7]("DfXtVecAWGWq",(0x8b),6)) .. (Ao9[7]("DzGcXAXzRYRV",(0x8b),6)) .. (Ao9[7]("GsGVXbRsRYRf",(0x8b),6)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("sssWqYsXqeqssetRAAAADfGf",(0x45),5)) .. (Ao9[7]("eWefeReVeteAeqDbDcDzDADt",(0x45),5)))]=((not(0x1==0x0))),
[((Ao9[7]("tYtVYYAYeqYX",(0x3e),2)) .. (Ao9[7]("DXDYYqYAAzee",(0x3e),2)) .. (Ao9[7]("DeDXGYGGXtXV",(0x3e),2)) .. (Ao9[7]("DeDeGYGXGbXY",(0x3e),2)))]=((1<2)),
[((Ao9[7]("AeYVYYYVDYeYGqDX",(0x1e),2)) .. (Ao9[7]("GYGbXDXzRDRtDzGq",(0x1e),2)) .. (Ao9[7]("GtXsXtXVReRGRfbR",(0x1e),2)))]=(((2-1)==0x1)),
[((Ao9[7]("DzXeGfXeRfXfbVbt",(0xe4),2)) .. (Ao9[7]("bfVYcscRWsccbRbV",(0xe4),2)) .. (Ao9[7]("VtVGVWcXcWWqWXfA",(0xe4),2)))]=((0x0==0x0)),
[((Ao9[7]("VVcYVVWVcffG",(0x82),6)) .. (Ao9[7]("GGXVVfccfsWb",(0x82),6)) .. (Ao9[7]("GWXtXzRRRWbY",(0x82),6)) .. (Ao9[7]("XqXRXbRVbsbR",(0x82),6)))]=(((2-1)==0x1)),
[((Ao9[7]("VYWVWYzffqzDqWqz",(0x2c),1)) .. (Ao9[7]("bzWWRDVsVWVYYfef",(0x2c),1)) .. (Ao9[7]("zAXVRfbcbDVsYqeV",(0x2c),1)))]=(((2-1)==0x1)),
[((Ao9[7]("XsReXYbsRARXbVbqVqVVfbzb",(0xee),4)) .. (Ao9[7]("cAcDcecRcfWtWcfsftfbffzD",(0xee),4)))]=((not(0x1==0x0))),
[((Ao9[7]("qsebzDYqAWDGVADW",(0xb5),3)) .. (Ao9[7]("WYGzWtXYWRYAWAWc",(0xb5),3)) .. (Ao9[7]("eYqzYtDeYXbAsDcR",(0xb5),3)))]=((1<2)),
[((Ao9[7]("XfbYRWbYVWbWcbcq",(0xc5),2)) .. (Ao9[7]("cbWtWzfXfzfVcXcb",(0xc5),2)) .. (Ao9[7]("cbWsfsfDfGzqzAzV",(0xc5),2)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("WfzWfbfYsVqXAVtetWeAqsAt",(0x46),1)) .. (Ao9[7]("XAbfbeVWYsetDcDXGYstqctY",(0x46),1)))]=(((2-1)==0x1)),
[((Ao9[7]("RYbRRXVYbGbc",(0x2),4)) .. (Ao9[7]("bqRGbGVqfszs",(0x2),4)) .. (Ao9[7]("WGWbfsfqfAfD",(0x2),4)) .. (Ao9[7]("WAWXWVftfqfX",(0x2),4)))]=(((2-1)==0x1)),
[((Ao9[7]("DXDzGXRtRebb",(0xd8),1)) .. (Ao9[7]("GzGRDRRGWczD",(0xd8),1)) .. (Ao9[7]("AeAcAAcsWffR",(0xd8),1)) .. (Ao9[7]("tXAXAecYWAfX",(0xd8),1)))]=((0x0==0x0)),
[((Ao9[7]("AWetYqeWesee",(0xab),4)) .. (Ao9[7]("YbYsesebXRRR",(0xab),4)) .. (Ao9[7]("XsXAXDXVXWRD",(0xab),4)) .. (Ao9[7]("GbGcXtXDXfRe",(0xab),4)))]=((0x0==0x0)),
[((Ao9[7]("tbAGtbtfAz",(0x52),5)) .. (Ao9[7]("tVAstDtDtX",(0x52),5)) .. (Ao9[7]("DtGbGWGfGW",(0x52),5)) .. (Ao9[7]("DVDADGGbGb",(0x52),5)) .. (Ao9[7]("DVDGDGGb",(0x52),5)))]={range=(0xe*0xc+0x7),behind=(0x5*0x2+0x7)},
[((Ao9[7]("GtRzXtRDXGXtXVRz",(0x7e),5)) .. (Ao9[7]("DRRRcsWXWVcsWcWt",(0x7e),5)) .. (Ao9[7]("AXcfcRcYcGcDWWWX",(0x7e),5)))]={range=(0x1e78-0x1db0),behind=(0xc0-0xb0)},
[((Ao9[7]("GsXeGYRsXAXXRVRqbqbVWbfb",(0xde),4)) .. (Ao9[7]("VAVDVRVXcYcYcbWYWXWDWzfX",(0xde),4)))]={range=(0x2a*0x2+0x10),behind=(0x9*0x1+0x7)},
[((Ao9[7]("eeefeeGeDXXq",(0xe8),6)) .. (Ao9[7]("qqteeXDDGbGY",(0xe8),6)) .. (Ao9[7]("qXqzteAsAGAf",(0xe8),6)) .. (Ao9[7]("qYtqtVtWAGYD",(0xe8),6)))]={range=(0x1f40-0x1e78),behind=((24+0x115)-0x115)},
[((Ao9[7]("bYVRbXcYVGVc",(0x12),4)) .. (Ao9[7]("VqbGVGcqzsss",(0x12),4)) .. (Ao9[7]("fGfbfVzszXzz",(0x12),4)) .. (Ao9[7]("fefXffzAzGzc",(0x12),4)))]={range=((100+0xa0)-0xa0),behind=(0x22*0x2+0x7)},
[((Ao9[7]("XYRRXXbYRGRcbzbe",(0xf2),4)) .. (Ao9[7]("XWRGcDWDWVWfWffR",(0xf2),4)) .. (Ao9[7]("VfcRczWAWGWXfAfG",(0xf2),4)))]={range=(0x343-0x31b),behind=(0x2*0x2+0x10)}
}
local XMj={
firstskill={((Ao9[7]("zqWWWGzefbqteqAYtttYefeX",(0x33),1))),((Ao9[7]("eDDqDeGsDWDzRRWVbzRYXDXbRf",(0xf6),5))),((Ao9[7]("zVXfReAXqzWs",(0xfb),3)) .. (Ao9[7]("qzzfYYGbsVet",(0xfb),3)) .. (Ao9[7]("tzDYzXczts",(0xfb),3))),((Ao9[7]("WbzezGfszXbWWRzAzDfXqeqf",(0xb0),5))),((Ao9[7]("ARfXVXtRXRcRRV",(0xe0),3))),((Ao9[7]("WzRWeVtRtYAqfAYqszfccX",(0x22),3))),((Ao9[7]("tetztqtceDetARYfRfXsRGVRbcWV",(0x8b),1))),((Ao9[7]("RYRWbzRADcVcccWsWXfczGzWWG",(0x63),6)))},
secondskill={((Ao9[7]("zRfcGqqeWRczWeXYGRVWssAG",(0xdc),3))),((Ao9[7]("fzzqzWWGVbqsqftYAtAbAYYGYVYt",(0xc),6))),((Ao9[7]("DqYtYcGDDXGsGRGWAsYzGzGeGGGe",(0x6a),5))),((Ao9[7]("qetYteYbGcAzAcYXYqeAeYDYDcXY",(0x1d),2))),((Ao9[7]("tGARAbAXeqYGeYAb",(0xff),6))),((Ao9[7]("zDXbfsDeXVqffYVXqzYs",(0x8b),3)) .. (Ao9[7]("tVzqVYXVbfXYeVfVtt",(0x8b),3))),((Ao9[7]("WDztfszRfzfGbXWtfbqDsfqe",(0x31),5)) .. (Ao9[7]("fWzfzbzebfWXzczGfGqfqq",(0x31),5))),((Ao9[7]("bWbfVWbXXDWDfDfbztsDseqAszsW",(0x40),6)))},
thirdskill={((Ao9[7]("szzzzWzVqq",(0x5e),4))),((Ao9[7]("btbXVfVGWAWVVVzcbtAtqbAbAWAq",(0x8),1))),((Ao9[7]("sXtVtWAeYYqVDVeWeWeV",(0x59),5))),((Ao9[7]("DeeseqeRefYteD",(0x63),5))),((Ao9[7]("RzGRXzXGRDWzVqRWbWbD",(0xe2),4))),((Ao9[7]("WzcVcVcfWYWzWzWfAGqRfczt",(0x2b),4))),((Ao9[7]("eGGeRqReRWWeVqXsXbXzXzXW",(0x7c),5))),((Ao9[7]("ezDGGAYfAAXsRARGbfbcVVVVcAVV",(0x93),6)))},
fourthskill={((Ao9[7]("WRcqcbWtcctezGfbzqfb",(0x28),4)) .. (Ao9[7]("VfcWqDzXWqWsWcWVfzfG",(0x28),4))),((Ao9[7]("tsqctqYWXYYDAcesYWeVeRDeDYRf",(0x15),2))),((Ao9[7]("cYffzcbecDqDsbqc",(0x37),5))),((Ao9[7]("RAbsVqXG",(0xb5),6)) .. (Ao9[7]("RWRRbcVq",(0xb5),6)) .. (Ao9[7]("XzXAeRbG",(0xb5),6)) .. (Ao9[7]("RtRRbVVG",(0xb5),6)) .. (Ao9[7]("bGbG",(0xb5),6))),((Ao9[7]("WcfAzeqVYYzzzWsbAb",(0x78),2))),((Ao9[7]("YfeXYzDGDAGGXsDf",(0xde),6))),((Ao9[7]("fzzGzzszARDDtRAAADeb",(0x56),2))),((Ao9[7]("sYsfsctsAcGAtGGbtzYbYYDW",(0x3b),2)))}
}
local o8b={
[((Ao9[7]("DRGeGqGqRWWYXzbqRcRfbXWs",(0xda),2)))]=(0x9*0x2+0x3),
[((Ao9[7]("sXDRsXYRqbGWzRGRARcXARqRXV",(0x10),3)))]=(0xd2-0xbf),
[((Ao9[7]("WXfsfYfVfs",(0x64),6)) .. (Ao9[7]("fYVzbqfzsq",(0x64),6)) .. (Ao9[7]("WffYcAbbsq",(0x64),6)) .. (Ao9[7]("zWsb",(0x64),6)))]=(0x393-0x382),
[((Ao9[7]("tesYqYsGqGDYADqbtqtzAtAW",(0x67),4)))]=(18.5*1.0),
[((Ao9[7]("WbfbzsfczWsXfb",(0x55),6)))]=(18.6+0x0),
[((Ao9[7]("XtXRRXbYRYDbVfVzcffAcX",(0x80),6)))]=(21.5+0x0),
[((Ao9[7]("XqXcXzbRVtbbRYGVWXWtftfVzWWA",(0x66),6)))]=(0x2*0x2+0x12),
[((Ao9[7]("YzeXDbYftGGGXGXVRAbGVtVXRt",(0xa8),6)))]=(0x17d-0x166),
[((Ao9[7]("ttAVtRYRYXYADD",(0x91),1)) .. (Ao9[7]("qeAWAqezsWGsDD",(0x91),1)) .. (Ao9[7]("szAGtzezef",(0x91),1)))]=(0x1d7-0x1c4),
[((Ao9[7]("sbtDAYeeeVeVqYDD",(0xdb),5)) .. (Ao9[7]("tftbAteqYWefebee",(0xdb),5)) .. (Ao9[7]("DDqsAYYzezeDeR",(0xdb),5)))]=(0x7*0x3+0x1),
[((Ao9[7]("sXeAYRGAGRDRRcXXzRXfcbcsWDfc",(0xb1),1)))]=(18.3+0x0),
[((Ao9[7]("DWDqDeDqDcDDGRGRXXWqbVRtRWRb",(0xc0),4)))]=(21.5+0x1-0x1),
[((Ao9[7]("RsbtbAbqVbVsVWbA",(0x96),6)))]=(24.3*1.0),
[((Ao9[7]("RzVRbWVbcbbbRsfczqzXsXWf",(0x5a),6)))]=(23.2+0x1-0x1),
[((Ao9[7]("GYYtVssWfRVVcXXGVYYtVqRzDWsX",(0x82),3)))]=(0x3*0x2+0xf),
[((Ao9[7]("zDzsfXztfWzWsqsqsWeRAAqbtett",(0x48),4)))]=(0x6*0x2+0x9),
[((Ao9[7]("ztfYRYcGqe",(0xdf),3)))]=((11+0x2b0)-0x2b0),
[((Ao9[7]("qYWbWqXDszeGqXGVcYfVWsRGqcbq",(0xda),3)))]=(17.8+0x1-0x1),
[((Ao9[7]("AfYbeXGYbfeVDXGbGfbz",(0x7),2)))]=(0x34-0x1a),
[((Ao9[7]("bWRXRRXqXDXbRf",(0x7f),5)))]=(22.3*1.0),
[((Ao9[7]("YWVADRXccqXVAqzGccXq",(0xa),3)))]=(21.7+0x0),
[((Ao9[7]("ezDVRVRXVYbGbzcsXGWRzXzY",(0xe3),1)))]=((18+0xe2)-0xe2),
[((Ao9[7]("YceseDezGqYfAYXtRYRfbcRY",(0xb6),6)))]=(25.7*1.0),
[((Ao9[7]("XYGXGcGXXAGWRsRsRzfXcRbsbXbc",(0xd7),4)))]=(15.7+0x0),
[((Ao9[7]("fVzqzAebtRsRtetA",(0x51),1)))]=(19.5+0x0),
[((Ao9[7]("efAsAWYDYX",(0x9f),4)) .. (Ao9[7]("AsAzAGYWRG",(0x9f),4)) .. (Ao9[7]("esYsAXYsYf",(0x9f),4)) .. (Ao9[7]("AXYAAz",(0x9f),4)))]=(18.5+0x0),
[((Ao9[7]("efDYXVRWcYRebVWqWc",(0xda),1)))]=(24.8+0x1-0x1),
[((Ao9[7]("cAbVVYVcVD",(0x12),4)) .. (Ao9[7]("zDcXVVctVV",(0x12),4)) .. (Ao9[7]("bXVGssftVV",(0x12),4)) .. (Ao9[7]("bqbWbccsVX",(0x12),4)))]=(18.7+0x1-0x1),
[((Ao9[7]("YGXWRXbfbtVtWWWqzzbWWssDqeAq",(0xf0),1)))]=(20.7+0x0),
[((Ao9[7]("cXcffsWcWsbRsectqWqttXsz",(0x38),6)))]=(18.5+0x0),
[((Ao9[7]("GfDDDzGqVbRRGVGGGVGz",(0xc2),4)))]=(0x12*0x1+0x4),
[((Ao9[7]("qqqVqttbtDAbYAAq",(0x1b),6)))]=((21+0x27f)-0x27f)
}
if(((370*2962+3)%66)>=0x42)then end
local xLDZ={
firstskill=(0x1ee-0x1ee),
secondskill=((0+0x1e6)-0x1e6),
thirdskill=(0x371-0x371),
fourthskill=((0+0x305)-0x305)
}
local WrMqz={
[((Ao9[7]("tetqzfsszcqtsVqttVqVAXtz",(0x57),2)) .. (Ao9[7]("tAtttRAYAbYqYDYzeXDADRGt",(0x57),2)))]=((1<2)),
[((Ao9[7]("qXsztzttAV",(0x2e),6)) .. (Ao9[7]("sRqGtVteAc",(0x2e),6)) .. (Ao9[7]("WeWzfDfzsA",(0x2e),6)) .. (Ao9[7]("WcfGfWzDzW",(0x2e),6)) .. (Ao9[7]("WffGzXzW",(0x2e),6)))]=((0x0==0x0)),
[((Ao9[7]("VXsRXXtXDReXqRVX",(0x60),3)) .. (Ao9[7]("VcecbcfWXWGcGRsR",(0x60),3)) .. (Ao9[7]("XcDcccGcYcfctcfc",(0x60),3)))]=((1<2)),
[((Ao9[7]("VXbeVcbscW",(0x99),5)) .. (Ao9[7]("VRbtVsbXWb",(0x99),5)) .. (Ao9[7]("zsfXfVzsXc",(0x99),5)) .. (Ao9[7]("zzzDzYzsXR",(0x99),5)) .. (Ao9[7]("zbzfzczR",(0x99),5)))]=((1<2)),
[((Ao9[7]("GsDcYRYVYGeWeDeWGDDDXAGb",(0xc),2)) .. (Ao9[7]("DbGeGVXsXtXbRGRRbebcVYVW",(0xc),2)))]=((0x0==0x0)),
[((Ao9[7]("bebXceWqWs",(0x1b),1)) .. (Ao9[7]("bYbzcRWRcG",(0x1b),1)) .. (Ao9[7]("fWfeRtXqRq",(0x1b),1)) .. (Ao9[7]("fezAXVXXRV",(0x1b),1)) .. (Ao9[7]("fezfXzXG",(0x1b),1)))]=((1<2)),
[((Ao9[7]("cDceftfczAsssAtWteeVsXsb",(0x3e),1)) .. (Ao9[7]("RVRDbXVfVsYYesDcGbsRsAqA",(0x3e),1)))]=(((2-1)==0x1)),
[((Ao9[7]("qfqbzGzRzesVsYsVtYqYAqtX",(0x5e),2)) .. (Ao9[7]("qGqztDtfAYAXYDYRetebDtDV",(0x5e),2)))]=((not(0x1==0x0))),
[((Ao9[7]("GYXbXAXbbARAVsbG",(0xdf),2)) .. (Ao9[7]("VAVWcecfWeWqbfVs",(0xdf),2)) .. (Ao9[7]("VDVGcAcXWqWYWffD",(0xdf),2)))]=((0x0==0x0)),
[((Ao9[7]("qWqYAYtGYs",(0x29),6)) .. (Ao9[7]("sfqcAstbYq",(0x29),6)) .. (Ao9[7]("WcfYfVzYsX",(0x29),6)) .. (Ao9[7]("fsfRffzesA",(0x29),6)) .. (Ao9[7]("fGzszest",(0x29),6)))]=((not(0x1==0x0))),
[((Ao9[7]("sGsqqXtqqXAXtVYY",(0x25),6)) .. (Ao9[7]("cXcfWDWWfDzbtWAV",(0x25),6)) .. (Ao9[7]("cDcfWcfAfGzestst",(0x25),6)))]=((1<2)),
[((Ao9[7]("bsfYqRccbqfY",(0x3c),3)) .. (Ao9[7]("DeGsYRWWcsRe",(0x3c),3)) .. (Ao9[7]("qYcsDcDXRYAq",(0x3c),3)) .. (Ao9[7]("qYesqcDXqYfs",(0x3c),3)))]=((1<2)),
[((Ao9[7]("XfbARtbfbqbD",(0xfc),4)) .. (Ao9[7]("RVRqbqbVWbfb",(0xfc),4)) .. (Ao9[7]("WqWYWXWRWcfe",(0xfc),4)) .. (Ao9[7]("czcWWeWDWWfX",(0xfc),4)))]=(((2-1)==0x1)),
[((Ao9[7]("YVeYYVDVefGG",(0xf2),6)) .. (Ao9[7]("sGqVYfecGsDb",(0xf2),6)) .. (Ao9[7]("sfqXqWtDtWAY",(0xf2),6)) .. (Ao9[7]("sRqXqftcAtAW",(0xf2),6)))]=(((2-1)==0x1)),
[((Ao9[7]("XVbsXzbVRfbAVDbcVccDzese",(0xf9),4)) .. (Ao9[7]("cfWqWYWbWXftfYfGzezXzbsY",(0xf9),4)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("fRztfRsRzcqe",(0x54),6)) .. (Ao9[7]("beVRfczbsfsX",(0x54),6)) .. (Ao9[7]("bcVDVVcYcVWt",(0x54),6)) .. (Ao9[7]("bzVYVfcAWsWc",(0x54),6)))]=((not(0x1==0x0))),
[((Ao9[7]("beVfbfcVct",(0xc4),2)) .. (Ao9[7]("VYVDVtcXcq",(0xc4),2)) .. (Ao9[7]("feffzGzfzb",(0xc4),2)) .. (Ao9[7]("WzfWzezWzz",(0xc4),2)) .. (Ao9[7]("fWfzzbzf",(0xc4),2)))]=((not(0x1==0x0))),
[((Ao9[7]("GsXcARtYAqbc",(0x74),3)) .. (Ao9[7]("VeqXDRAeesWW",(0x74),3)) .. (Ao9[7]("sYVXtcfssYGR",(0x74),3)) .. (Ao9[7]("AYcXeczstYbX",(0x74),3)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("fffXzzsXzzqzqttV",(0x3e),6)) .. (Ao9[7]("bbVGVWcYcWfqqYtt",(0x3e),6)) .. (Ao9[7]("VqVXVccccfWWfAfR",(0x3e),6)))]=(((2-1)==0x1)),
[((Ao9[7]("GsRWXYRXXeXs",(0xfd),5)) .. (Ao9[7]("DGXVReRWccWc",(0xfd),5)) .. (Ao9[7]("tWcfcXcRctce",(0xfd),5)) .. (Ao9[7]("AecbcbczcGcb",(0xfd),5)))]=((not(0x1==0x0))),
[((Ao9[7]("zsqWsYqXsessqeqRsAsAefYf",(0xbd),5)) .. (Ao9[7]("bWYfYXYRYtYVYAeReAeDeGeA",(0xbd),5)))]=((1<2)),
[((Ao9[7]("DYzttqtfAWbb",(0x72),3)) .. (Ao9[7]("bqDDGqAzecWV",(0x72),3)) .. (Ao9[7]("cseDqYfbsXGz",(0x72),3)) .. (Ao9[7]("escDDYzbtXRf",(0x72),3)))]=((0x0==0x0)),
[((Ao9[7]("VXcsYRYssRVs",(0x68),3)) .. (Ao9[7]("GWeYqReqDXcq",(0x68),3)) .. (Ao9[7]("zcRYccXYAcDe",(0x68),3)) .. (Ao9[7]("ccbYDceYAcVY",(0x68),3)))]=((0x0==0x0)),
[((Ao9[7]("DqeXGXDVXY",(0xe5),6)) .. (Ao9[7]("etDsGYDfXe",(0xe5),6)) .. (Ao9[7]("tttXtzAXYc",(0xe5),6)) .. (Ao9[7]("tGAsAGAfYe",(0xe5),6)) .. (Ao9[7]("tfAXAzYR",(0xe5),6)))]=((1<2)),
[((Ao9[7]("VzVVRXRbRDbcbebcceVeWtcR",(0xbd),2)) .. (Ao9[7]("VGVWcXWsWDWXfqfbzAzRsAsc",(0xbd),2)))]=((not(0x1==0x0))),
[((Ao9[7]("GXDeGcDsXW",(0x79),5)) .. (Ao9[7]("GRDtGsDXRb",(0x79),5)) .. (Ao9[7]("AstXtVAscV",(0x79),5)) .. (Ao9[7]("AXAfAYAXcW",(0x79),5)) .. (Ao9[7]("AbAeAYAY",(0x79),5)))]=((0x0==0x0)),
[((Ao9[7]("VDccceccfeWeztfR",(0x9d),2)) .. (Ao9[7]("zRzcsGqsqGqAzszt",(0x9d),2)) .. (Ao9[7]("zbzRstsWqsqRqztG",(0x9d),2)))]=((not(0x1==0x0))),
[((Ao9[7]("YYYVDYeYGqDX",(0x1e),2)) .. (Ao9[7]("XXXYDqDAezGe",(0x1e),2)) .. (Ao9[7]("XtXeRARGbtbV",(0x1e),2)) .. (Ao9[7]("XYXRXfRGRbbt",(0x1e),2)))]=((0x0==0x0)),
[((Ao9[7]("YsYGDsDbXWXtXqbAbAWRXbXc",(0xc0),1)) .. (Ao9[7]("qWqYtWAXczcsWtfzzzXVXtRV",(0xc0),1)))]=((0x0==0x0)),
[((Ao9[7]("sYqqsXscqR",(0x43),5)) .. (Ao9[7]("seqDsYsYsf",(0x43),5)) .. (Ao9[7]("Ycecezecec",(0x43),5)) .. (Ao9[7]("YGYsYReceb",(0x43),5)) .. (Ao9[7]("YfYYYqee",(0x43),5)))]=((0x0==0x0)),
[((Ao9[7]("qfAWtbtYYVeXGVDeDWRAWszt",(0x86),1)) .. (Ao9[7]("YADfDYGYsVqttbtqADctWtfz",(0x86),1)))]=((0x0==0x0)),
[((Ao9[7]("YqYbYqDqeYDW",(0xfc),6)) .. (Ao9[7]("zWqqYYetDDDs",(0xfc),6)) .. (Ao9[7]("sAsXqeqztAtb",(0xfc),6)) .. (Ao9[7]("sqscqqqRtGAA",(0xfc),6)))]=((0x0==0x0)),
[((Ao9[7]("VXXRXXbXDRWXqRAX",(0xe0),3)) .. (Ao9[7]("VcVcbcDWXWzcGRXR",(0xe0),3)) .. (Ao9[7]("bcccRcXcfcqctctc",(0xe0),3)))]=((1<2)),
[((Ao9[7]("tczDGqXbReGf",(0xa6),3)) .. (Ao9[7]("fRDttqRVzYsz",(0xa6),3)) .. (Ao9[7]("DXetAYDfbsbV",(0xa6),3)) .. (Ao9[7]("RXeteYtfRsDb",(0xa6),3)))]=((1<2)),
[((Ao9[7]("VeWXWecqfsze",(0x2b),1)) .. (Ao9[7]("btcfcYcYbRbR",(0x2b),1)) .. (Ao9[7]("fXXVRWRYbeVz",(0x2b),1)) .. (Ao9[7]("zAXARfRtbYVD",(0x2b),1)))]=((Ao9[7]("WzWRcAcscRzczD",(0xa8),5)))
}
local x5xvz={
[((Ao9[7]("sGqRtXARAVcqWqfXzczDXY",(0xbc),1)))]=((0x0==0x0)),
[((Ao9[7]("YbYcYzezDADGDVGeGfXRXz",(0x38),2)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("bqVWVfVqVWVGYWYtYbYGYs",(0xb6),5)))]=((not(0x1==0x0))),
[((Ao9[7]("bAbWVXVfcXWAWzfefczqzV",(0x2d),6)))]=((1<2)),
[((Ao9[7]("RGRsRebfbXbtbtbAVbVbVs",(0xab),5)))]=((0x0==0x0)),
[((Ao9[7]("AbYqYGYWeDebDDDeGqGRXt",(0x45),2)))]=((0x0==0x0)),
[((Ao9[7]("cfWsWXWzfDfzzezRsGsWqD",(0xb1),2)))]=((0x0==0x0)),
[((Ao9[7]("ezeXebeceGDDDWDsDeDbDR",(0x47),5)))]=((not(0x1==0x0))),
[((Ao9[7]("sVsYsGsDqfqXqRqeqGtftz",(0xe1),5)))]=(((2-1)==0x1)),
[((Ao9[7]("qXeYVsqctXAYqsRcAXAYqs",(0xfc),3)))]=((0x0==0x0)),
[((Ao9[7]("RzRXRVRtRbbXbRbXbqbtbG",(0xa7),5)))]=(((2-1)==0x1)),
[((Ao9[7]("VRVDVqYXYYYfYDYVYqeYeA",(0x3a),5)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("XVXAXYXqRbRRRbRGRVbGbR",(0x21),5)))]=((not(0x1==0x0))),
[((Ao9[7]("VVVYVWVXYRYVYqYGYVeVec",(0xb9),5)))]=((0x0==0x0)),
[((Ao9[7]("ffzDzRsqsesRqXtstGtbAY",(0x93),2)))]=(((2-1)==0x1)),
[((Ao9[7]("zbzXWfXcttGsADYYXbzXcf",(0x22),3)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("stqAtVARcDcAWAfRzXXGXq",(0xbf),1)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("XGXXRsRARcRzbebebGVtVR",(0xb4),4)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("DzDfDbDqDtGfGVGzGfGYGA",(0xcf),5)))]=((1<2)),
[((Ao9[7]("zVzVsbsfqsqbtetXAYAGYt",(0x85),2)))]=((not(0x1==0x0))),
[((Ao9[7]("ffffzYzWzfsAsWszqtqcqb",(0x1b),4)))]=((0x0==0x0)),
[((Ao9[7]("VAYRYRYXYAYDYteWefeYee",(0x3d),5)))]=((1<2)),
[((Ao9[7]("VAYRYRYXYAYGYYeeebezeW",(0xbd),5)))]=((not(0x1==0x0))),
[((Ao9[7]("GqsVszstsDsAqWqzqWqcqt",(0xde),5)))]=((1<2)),
[((Ao9[7]("VRVWcecRWAWVWWfefczYsq",(0xc6),2)))]=((1<2)),
[((Ao9[7]("bAbtbDbVbzVRVccDcYWsWD",(0xd0),4)))]=(((2-1)==0x1)),
[((Ao9[7]("cfcWWqWDWbfYfDzqzGzAzR",(0xfb),4)))]=((not(0x1==0x0))),
[((Ao9[7]("cfceWWfsztXcXXRYbtVcYY",(0xf3),1)))]=((0x0==0x0))
}
local xL5J={
[((Ao9[7]("WzWVWcWtWVfcfzfcfefbfG",(0x7),5)))]=((not(0x1==0x0))),
[((Ao9[7]("WYfqfczAzcstsRqbqftGtf",(0xfa),6)))]=((not(0x1==0x0)))
}
if(((997*1077+3)%59)>=0x3b)then end
local atg={
[((Ao9[7]("efDYDeDXDWDzGDGfGzXcRq",(0x8b),4)))]=(1.8+0x1-0x1),
[((Ao9[7]("YzYRYWYDYDeXezeceeeVet",(0xbf),5)))]=(1.9*1.0),
[((Ao9[7]("GsssqGtfAVAGcDWsfzzWXD",(0xb1),1)))]=(0.5+0x1-0x1),
[((Ao9[7]("sYsGscsWqAqeqWtDtGtWtf",(0x31),4)))]=(1.0+0x1-0x1),
[((Ao9[7]("WqzbeADYzWADXzVsGRVtWV",(0x37),3)))]=(0.4+0x0),
[((Ao9[7]("zDzbzVsesAsfscqXqfqctq",(0x23),4)))]=(0.6+0x1-0x1),
[((Ao9[7]("GGDDDefYXVWbGRfXRzWffW",(0x1),3)))]=(0.6+0x1-0x1),
[((Ao9[7]("beVYYRebeDDVGsssqXtXtA",(0x5e),1)))]=(0.5+0x0),
[((Ao9[7]("GWsttGbYsRYftADsYesbbz",(0x43),3)))]=(0.9+0x1-0x1),
[((Ao9[7]("WzWWfRfXfVzXzDststsGsz",(0xc),4)))]=(0.6*1.0),
[((Ao9[7]("btVsYceWDbDbGssXqbtVtt",(0x5f),1)))]=(0.8+0x1-0x1),
[((Ao9[7]("WtfszWXzRfRDbcVRYRezeY",(0xf),1)))]=(0.7+0x0)
}
local uTK={
[((Ao9[7]("YtRzXRVbbGWDWc",(0xf2),1)) .. (Ao9[7]("DGVtXXVsbqWfcD",(0xf2),1)) .. (Ao9[7]("DRRcXXRsbX",(0xf2),1)))]=((1<2))
}
local function _Wsa(_wXKLh)
local zmW={}
for _JhjES,tRj in pairs(game.Players:GetPlayers())do
if tRj~=_ZzC then
local tmLl=tRj.Character
if tmLl then
local XJzJ=tmLl:FindFirstChild(((Ao9[7]("GVRsbqGW",(0xc2),6)) .. (Ao9[7]("GfXcRVbA",(0xc2),6)) .. (Ao9[7]("XfRtRVXG",(0xc2),6)) .. (Ao9[7]("XfReXWXe",(0xc2),6))))
if(((2180*3344+2)%94)==0x45)then end
if XJzJ and(XJzJ.Position-_mla.Position).Magnitude<=_wXKLh then
table.insert(zmW,tRj)
end
end
end
end
if(((2732*3647+2)%75)==0x27)then end
return zmW
end
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x384d) end
local function _qi7H(NUmp,_bRAci)
local _k7D=NUmp.CFrame.lookVector
local KAgV=(_bRAci.Position-NUmp.Position).unit
return _k7D:Dot(KAgV)>(0.5+0x1-0x1)
end
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x24ad) end
local function _DS8w()
if Ao9[6](Ao9[10][3])~=2220275555 then error(0x1c4b) end
local HUhIi=tick()
if Ao9[6](Ao9[10][4])~=1099352801 then error(0xab34) end
if HUhIi-R6Adv<(0.1*1.0)then
return
end
if(((3276*1976+2)%84)>=0x54)then end
local spN=_Wsa(qvBV)
if Ao9[6](Ao9[10][5])~=66199062 then error(0x3299) end
for g7hzv,_Jer in pairs(spN)do
local r7MO=_Jer.Character
if r7MO then
local hvbqF=r7MO:FindFirstChild(((Ao9[7]("YGGGRXXR",(0xe3),1)) .. (Ao9[7]("DqDWRcXc",(0xe3),1)) .. (Ao9[7]("eWDWRbRc",(0xe3),1)) .. (Ao9[7]("ezDAXGRc",(0xe3),1))))
if hvbqF then
if(_n8N==((Ao9[7]("scsYqe",(0xb3),1)))or _qi7H(_mla,hvbqF))then
for _aVt,WEcB in pairs(r7MO:FindFirstChildOfClass(((Ao9[7]("XRDAfWbGGqeVfYeW",(0x26),3)))):GetPlayingAnimationTracks())do
local nmSAa=WEcB.Animation.AnimationId
if Ao9[6](Ao9[10][1])~=1001318017 then error(0xdec6) end
local veM=_Ocdzx[nmSAa]
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x84b7) end
if veM then
local _Zew=(type(veM)==((Ao9[7]("cYWcfsWVfG",(0x34),4)))and veM.behind)or(0x8*0x2+0x2)
local tWX=hvbqF.Position-hvbqF.CFrame.lookVector*_Zew+Vector3.new(math.random(-((1+0x109)-0x109),(0x37c-0x37b)),(0x372-0x372),math.random(-((1+0x16f)-0x16f),(0x177-0x176)))
_mla.CFrame=CFrame.new(tWX)
R6Adv=HUhIi
if(((1850*1551+6)%59)==0xa)then end
return
end
end
end
end
end
end
end
if(((3328*2920+6)%85)>=0x55)then end
local T9B5=game:GetService(((Ao9[7]("AfqcsXAssetztcAfAGAY",(0x48),5))))
if Ao9[6](Ao9[10][3])~=2220275555 then error(0x244d) end
local function vAzy()
local o6c
o6c=T9B5.Heartbeat:Connect(function()
if yfRZY then
_DS8w()
else
o6c:Disconnect()
end
end)
end
if(((2794*788+6)%15)==0x3)then end
local function _PZZl(w2fF3)
if(((1308*2458+4)%79)==0x20)then end
_NA2=w2fF3
if Ao9[6](Ao9[10][4])~=1099352801 then error(0xba3f) end
_mla=_NA2:WaitForChild(((Ao9[7]("zYccWVWt",(0x20),5)) .. (Ao9[7]("WtWDWzWG",(0x20),5)) .. (Ao9[7]("ffWDWRcG",(0x20),5)) .. (Ao9[7]("fcWXcYcG",(0x20),5))))
if(((4011*1783+3)%89)>=0x59)then end
if yfRZY then
vAzy()
end
end
if Ao9[6](Ao9[10][5])~=66199062 then error(0xd69d) end
_ZzC.CharacterAdded:Connect(_PZZl)
local function GIwH(bTxcj)
local U7xP=bTxcj:FindFirstChildOfClass(((Ao9[7]("cfscsqAfActbeqYz",(0x6c),1))))
if U7xP then
for AJa,_vBFM in pairs(U7xP:GetPlayingAnimationTracks())do
if WrMqz[_vBFM.Animation.AnimationId]then
return WrMqz[_vBFM.Animation.AnimationId]
end
end
end
return((0x0==0x1))
end
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x9249) end
local function CbnH(c7xE9,Vxx,N3d)
if(((2457*3013+1)%64)==0x2c)then end
local OEnJ=Vxx.Character
if OEnJ then
local RSN7=OEnJ:FindFirstChild(((Ao9[7]("csVVVbff",(0xc2),2)) .. (Ao9[7]("VWVzcscX",(0xc2),2)) .. (Ao9[7]("bWVRcsfY",(0xc2),2)) .. (Ao9[7]("bWVDcffD",(0xc2),2))))
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x65cc) end
local _otq=c7xE9.Character:FindFirstChild(((Ao9[7]("GtYteResYsYYYqYq",(0x61),5)) .. (Ao9[7]("DXeXeVYeGfYbebeq",(0x61),5))))
if Ao9[6](Ao9[10][3])~=2220275555 then error(0xd165) end
if RSN7 and _otq then
local PIw=RSN7.CFrame.lookVector*-N3d
_otq.CFrame=CFrame.new(RSN7.Position+PIw,RSN7.Position)
end
end
end
if(((2206*3954+2)%95)==0x50)then end
local function JmtWJ(roP,Ix7Al)
if Ao9[6](Ao9[10][4])~=1099352801 then error(0x1c70) end
local baj=roP.Character
if baj then
local hG16t=roP.Backpack
local i9n=workspace:FindFirstChild(((Ao9[7]("cXfXsXqf",(0x3c),5))))
if Ao9[6](Ao9[10][5])~=66199062 then error(0xc648) end
if hG16t and i9n then
for y6Q,s8l7 in pairs(XMj[Ix7Al])do
local ij2o=hG16t:FindFirstChild(s8l7)or baj:FindFirstChild(s8l7)
if ij2o then
baj.Humanoid:EquipTool(ij2o)
local hz2vy={
[((1+0x83)-0x83)]={
[((Ao9[7]("VscscDcXWfce",(0x7f),6)))]=(((0x1+0x0)==0x1)),
[((Ao9[7]("bAVebfWW",(0xd4),2)))]=((Ao9[7]("cWqqsqtfsftcebYeGt",(0x71),1)))
}
}
game:GetService(((Ao9[7]("bqbRbectVAcGVY",(0x93),6)))).LocalPlayer.Character.Communicate:FireServer(unpack(hz2vy))
if(((1128*3762+5)%39)==0x14)then end
wait((0.02+0x1-0x1))
local qmwp9={
[((1+0x37)-0x37)]={
[((Ao9[7]("fXceWXWt",(0x2b),4)))]=((Ao9[7]("XfXRRqXq",(0xc2),6)) .. (Ao9[7]("GWXcRXGX",(0xc2),6)) .. (Ao9[7]("XDXXGfbs",(0xc2),6)) .. (Ao9[7]("GzRDXWRb",(0xc2),6))),
[((Ao9[7]("cWqtqXqfqXqY",(0xbe),5)))]=(((0x1+0x0)==0x1))
}
}
game:GetService(((Ao9[7]("DGesDsYWDDefDt",(0xb3),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(qmwp9))
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x8566) end
baj.Humanoid:UnequipTools()
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x77f3) end
if o8b[s8l7]then
xLDZ[Ix7Al]=tick()
if Ao9[6](Ao9[10][3])~=2220275555 then error(0x6ba6) end
wait(o8b[s8l7])
end
end
end
end
end
end
if(((2278*2932+5)%67)>=0x43)then end
local function JnJv(fwR)
local _q4XF=game:GetService(((Ao9[7]("sXzqsqffsGzzsA",(0x54),4)))):GetPlayers()
local Owynv=nil
local _AUAp=math.huge
if Ao9[6](Ao9[10][4])~=1099352801 then error(0xad0a) end
for AbeJm,cCdh in pairs(_q4XF)do
local wV1W=string.len(cCdh.Name)+string.len(fwR)-(0x2*0x1+0x0)*string.len(cCdh.Name:sub((0x2a4-0x2a3),string.len(fwR)))
if(((2520*3014+1)%77)==0x4c)then end
if wV1W<_AUAp then
_AUAp=wV1W
Owynv=cCdh
end
end
return Owynv
end
local function sppty()
local uCfd=game:GetService(((Ao9[7]("qcseqestqVqAqG",(0x68),4)))).LocalPlayer
local uGy
while((1<2))do
wait((0.02*1.0))
if iT0 then
uGy=iT0
else
if(((966*1422+1)%18)==0xa)then end
if not uGy or not uGy.Character or not uGy.Character:FindFirstChild(((Ao9[7]("XcctcGzc",(0x2e),1)) .. (Ao9[7]("bbWXcAzR",(0x2e),1)) .. (Ao9[7]("RDWXcefR",(0x2e),1)) .. (Ao9[7]("RYWDWXfR",(0x2e),1))))or uGy.Character:FindFirstChildOfClass(((Ao9[7]("WbzbfqfXfXfcfRqR",(0xb5),5)))).Health<=(0x1a6-0x1a6)then
local lNNbI=game:GetService(((Ao9[7]("VbctWDcRfXfYsG",(0xa1),2)))):GetPlayers()
if(((2827*225+1)%23)>=0x17)then end
repeat
if Ao9[6](Ao9[10][5])~=66199062 then error(0x432d) end
uGy=lNNbI[math.random((0x6-0x5),#lNNbI)]
until uGy~=uCfd and uGy.Character and uGy.Character:FindFirstChild(((Ao9[7]("fqfRftfAqVsGAttb",(0x49),1)) .. (Ao9[7]("zVzAfszDtesRtRAb",(0x49),1))))and(not LoN or not uCfd:IsFriendsWith(uGy.UserId))
end
end
if not uCfd.Character or not uCfd.Character:FindFirstChild(((Ao9[7]("XDRVbcXX",(0xb7),6)) .. (Ao9[7]("XRRGbDbf",(0xb7),6)) .. (Ao9[7]("RRRWbDRt",(0xb7),6)) .. (Ao9[7]("RRbsRXRs",(0xb7),6))))then
repeat wait()until uCfd.Character and uCfd.Character:FindFirstChild(((Ao9[7]("YqGsAAYtReVYqDbY",(0xdf),3)) .. (Ao9[7]("YscqWAbqcYRYVGse",(0xdf),3))))
end
local function sS64()
local _LYUSl=tick()+(0x17-0x16)
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x5cc4) end
while tick()<_LYUSl do
CbnH(uCfd,uGy,(0x8*0x1+0x5))
if Ao9[6](Ao9[10][2])~=3082550944 then error(0xb78c) end
wait((0.02*1.0))
end
end
if GIwH(uGy.Character)then
sS64()
else
if(((545*2044+5)%51)==0x1a)then end
CbnH(uCfd,uGy,(0x69-0x66))
local _PJt7={
[(0x24-0x23)]={
[((Ao9[7]("WWYtGVVt",(0x39),3)))]=((Ao9[7]("DqGsGqGebeGVRsRXVX",(0xf4),2))),
[((Ao9[7]("fYfYffzczDqz",(0x8c),2)))]=((1<2))
}
}
game:GetService(((Ao9[7]("szzXsXzesfsDsb",(0x5b),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(_PJt7))
if Ao9[6](Ao9[10][3])~=2220275555 then error(0xb829) end
local didfm={
[(0x13-0x12)]={
[((Ao9[7]("DfYVefeX",(0xb1),4)))]=((Ao9[7]("WXftqcqRtAAz",(0x5e),1)) .. (Ao9[7]("zWfYqqAzseAz",(0x5e),1)) .. (Ao9[7]("zqfDsRsX",(0x5e),1))),
[((Ao9[7]("bbXWRzRWRzbV",(0xf3),4)))]=((0x0==0x0))
}
}
game:GetService(((Ao9[7]("qbttADtRYXYYDG",(0x41),2)))).LocalPlayer.Character.Communicate:FireServer(unpack(didfm))
local k3L=tick()
if ir0K and(k3L-xLDZ[((Ao9[7]("bbbsVYVsVYcfWqWfWXWW",(0x98),5)))]>=o8b[XMj.firstskill[(0x325-0x324)]])then
coroutine.wrap(JmtWJ)(uCfd,((Ao9[7]("cYzczbsXqbqtAztfeDYq",(0x50),1))))
xLDZ[((Ao9[7]("WRXRfRqRfXYXsXYXsRbR",(0x30),3)))]=k3L
end
if(((803*202+3)%17)==0x0)then end
if Noxy and(k3L-xLDZ[((Ao9[7]("XAXcRtRWbfbXVVcectcWfY",(0x86),6)))]>=o8b[XMj.secondskill[((1+0x358)-0x358)]])then
coroutine.wrap(JmtWJ)(uCfd,((Ao9[7]("eVDYDbGeXDXsRARWRbbeVc",(0xae),6))))
xLDZ[((Ao9[7]("cVWsWqcsctcWWecXcRzqzD",(0x22),5)))]=k3L
end
if Ao9[6](Ao9[10][4])~=1099352801 then error(0x6c57) end
if _fPB3 and(k3L-xLDZ[((Ao9[7]("qeActfYXYReAGXDzReXs",(0x91),1)))]>=o8b[XMj.thirdskill[(0x7e-0x7d)]])then
coroutine.wrap(JmtWJ)(uCfd,((Ao9[7]("fsfzqAqzsYtstWesYsGA",(0x5e),1))))
if Ao9[6](Ao9[10][5])~=66199062 then error(0xe014) end
xLDZ[((Ao9[7]("qAtYtXtYAGtWAbYqYAYX",(0x83),4)))]=k3L
end
if(((2164*3730+1)%32)==0x1e)then end
if svN and(k3L-xLDZ[((Ao9[7]("bYWscRcVctWVcAcDcAcVcX",(0x1d),5)))]>=o8b[XMj.fourthskill[(0x7-0x6)]])then
coroutine.wrap(JmtWJ)(uCfd,((Ao9[7]("stRAGscqAzqzDWRcqVtVsX",(0x91),3))))
xLDZ[((Ao9[7]("zcDzXfAqcqfARADYfeWGzD",(0x6f),3)))]=k3L
end
end
end
end
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x9b64) end
local function _CITL8(bZzj,YKNpt)
local _Yjw=game:GetService(((Ao9[7]("RfbWWeWfzzzzzA",(0x24),1)))).LocalPlayer
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x1bce) end
local _WVvwM=_Yjw.Character or _Yjw.CharacterAdded:Wait()
local _plPh=_WVvwM:WaitForChild(((Ao9[7]("qXADeVYXGtDs",(0xa2),1)) .. (Ao9[7]("ARtGDYYDGAGV",(0xa2),1)) .. (Ao9[7]("ssttYYeW",(0xa2),1))))
local OFtK=bZzj.Character
if OFtK then
local eUCJb=OFtK:FindFirstChild(((Ao9[7]("eYeceXDWGfeb",(0xe5),6)) .. (Ao9[7]("eReWDDetDWGV",(0xe5),6)) .. (Ao9[7]("DVGtDbDt",(0xe5),6))))
if(((551*816+3)%31)==0xe)then end
if eUCJb then
local _aPyVv=(_plPh.Position-eUCJb.Position).Magnitude
if(((3796*3116+1)%25)>=0x19)then end
return(Ao9[9])({16,1,16,2,11},{},_aPyVv,YKNpt)
end
end
if Ao9[6](Ao9[10][3])~=2220275555 then error(0xb2be) end
return((0x0==0x1))
end
local function b0p()
local fUqkz=game:GetService(((Ao9[7]("bVRYbYRqbbbtbD",(0xf7),4)))).LocalPlayer
if(((2089*961+5)%63)==0x2)then end
local d17=fUqkz.Character or fUqkz.CharacterAdded:Wait()
if(((1184*3344+1)%70)>=0x46)then end
for _bIfP,_wDYxN in pairs(d17.Humanoid:GetPlayingAnimationTracks())do
local THZy5=_wDYxN.Animation.AnimationId:match(((Ao9[7]("VYVYXtcX",(0xb),2))))
if x5xvz[THZy5]or xL5J[THZy5]or atg[THZy5]then
return((0x0==0x0))
end
end
return((0x0==0x1))
end
local function aoPbt()
if Ao9[6](Ao9[10][4])~=1099352801 then error(0xed51) end
local mpIO=game:GetService(((Ao9[7]("AGAzAVeXYReWYb",(0xfd),6)))).LocalPlayer
if(((1070*2878+3)%89)==0x2)then end
local Ky4=mpIO.Character or mpIO.CharacterAdded:Wait()
for phW,_Olw in pairs(Ky4.Humanoid:GetPlayingAnimationTracks())do
local S84U=_Olw.Animation.AnimationId:match(((Ao9[7]("RWRetRfe",(0x48),3))))
if Ao9[6](Ao9[10][5])~=66199062 then error(0xd56f) end
if uTK[S84U]then
return((1<2))
end
end
return((0x0==0x1))
end
local function _i0LdE()
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x5c93) end
local DUqKI=game:GetService(((Ao9[7]("GzXGRVXfbWbRcc",(0xdc),2))))
if Ao9[6](Ao9[10][2])~=3082550944 then error(0x70c0) end
for _T1eg5,OvoWY in pairs(DUqKI:GetPlayers())do
if OvoWY~=DUqKI.LocalPlayer then
local _fGdo=(((1+1)==0x1))
if(((1201*1619+2)%70)>=0x46)then end
if _n8N==((Ao9[7]("RfbsbV",(0xcd),4)))then
_fGdo=_CITL8(OvoWY,(0x8*0x2+0x22))
end
if _fGdo then
local lxox=OvoWY.Character
if(((3899*385+4)%93)==0x36)then end
if lxox then
for nGvlG,IbY9 in pairs(lxox.Humanoid:GetPlayingAnimationTracks())do
local _g43XH=IbY9.Animation.AnimationId:match(((Ao9[7]("XWtRtqDq",(0xcc),3))))
if Ao9[6](Ao9[10][3])~=2220275555 then error(0x6d4d) end
if not b0p()then
if x5xvz[_g43XH]then
local ge6={
[(0x2cb-0x2ca)]={
[((Ao9[7]("cbcXWzcs",(0x7e),6)))]=((Ao9[7]("cXczfYWfsGfesstq",(0x8c),2))),
[((Ao9[7]("ecGGRX",(0x15),2)))]=Enum.KeyCode.F
}
}
game:GetService(((Ao9[7]("GeefDfeVGYDcGs",(0xc1),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(ge6))
wait((0.45*1.0))
local Qh8a7={
[((1+0x7d)-0x7d)]={
[((Ao9[7]("XeDYeGbY",(0x2f),3)))]=((Ao9[7]("YYtztsYcAfAcYXeqYYeG",(0x8b),4))),
[((Ao9[7]("GXcRzV",(0xb0),3)))]=Enum.KeyCode.F
}
}
if(((2525*3792+1)%49)>=0x31)then end
game:GetService(((Ao9[7]("tcAYYXAVebeDGR",(0x2f),2)))).LocalPlayer.Character.Communicate:FireServer(unpack(Qh8a7))
elseif xL5J[_g43XH]then
local AIQ={
[(0x8-0x7)]={
[((Ao9[7]("bVXDXGXz",(0x88),5)))]=((Ao9[7]("GAesYVGzefYceees",(0xe2),5))),
[((Ao9[7]("czfYsG",(0xbc),5)))]=Enum.KeyCode.F
}
}
game:GetService(((Ao9[7]("sbtqtqYbYADVGz",(0x98),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(AIQ))
if(((2950*3750+1)%95)>=0x5f)then end
wait((0.9+0x1-0x1))
local _XtQB={
[(0x75-0x74)]={
[((Ao9[7]("zecscWce",(0x25),5)))]=((Ao9[7]("tGqtsAtztqqztVAYtGAb",(0x6e),4))),
[((Ao9[7]("XqbtVW",(0x19),5)))]=Enum.KeyCode.F
}
}
game:GetService(((Ao9[7]("cXWsfYWGzDztqe",(0x93),2)))).LocalPlayer.Character.Communicate:FireServer(unpack(_XtQB))
elseif atg[_g43XH]then
local mcFqE={
[(0x245-0x244)]={
[((Ao9[7]("qAteqfYW",(0x64),2)))]=((Ao9[7]("tVADAzDRefGbDqGD",(0x92),1))),
[((Ao9[7]("WzzbqV",(0x92),2)))]=Enum.KeyCode.F
}
}
if Ao9[6](Ao9[10][4])~=1099352801 then error(0xb9e6) end
game:GetService(((Ao9[7]("beXfRfXVbYRcbs",(0xf1),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(mcFqE))
if Ao9[6](Ao9[10][5])~=66199062 then error(0x80d9) end
wait(atg[_g43XH])
local E9G={
[(0x4-0x3)]={
[((Ao9[7]("XsGfReGD",(0xc8),6)))]=((Ao9[7]("cXqAqssftbtfesYRDXDV",(0x6f),1))),
[((Ao9[7]("sVtDYG",(0x66),2)))]=Enum.KeyCode.F
}
}
game:GetService(((Ao9[7]("tzqfscfcXbGVWV",(0x21),3)))).LocalPlayer.Character.Communicate:FireServer(unpack(E9G))
end
end
end
end
end
end
end
end
if(((1818*1023+2)%47)>=0x2f)then end
local function DQwbq()
local _mDS=game:GetService(((Ao9[7]("tYsWqWsbtAqVqz",(0x70),4))))
if(((1554*1639+2)%43)==0x22)then end
for _OFC,fqm in pairs(_mDS:GetPlayers())do
if fqm~=_mDS.LocalPlayer then
local ndQgm=((2<1))
if(((698*3506+1)%37)==0x6)then end
if _n8N==((Ao9[7]("eAeDtR",(0xe5),3)))then
ndQgm=_CITL8(fqm,(0x5b-0x54))
end
if ndQgm and not aoPbt()then
local _UUk={
[(0x4a-0x49)]={
[((Ao9[7]("VqRcRqXq",(0x3),5)))]=((Ao9[7]("YWYfeWDRYRXAGfXDGD",(0xcd),6))),
[((Ao9[7]("bVXcXtVYVDVt",(0xb),5)))]=((1<2))
}
}
game:GetService(((Ao9[7]("zcfezeftzVzAzG",(0x48),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(_UUk))
local hE05B={
[(0x2b8-0x2b7)]={
[((Ao9[7]("eXGWDYRY",(0xd3),1)))]=((Ao9[7]("YWecDXYXXtGWXeGe",(0xce),6)) .. (Ao9[7]("YzDDeWDbGbGcGtRY",(0xce),6))),
[((Ao9[7]("WszzfqqzseAR",(0x55),1)))]=(((0x1+0x0)==0x1))
}
}
game:GetService(((Ao9[7]("czVXcXVecfcDcb",(0x1b),4)))).LocalPlayer.Character.Communicate:FireServer(unpack(hE05B))
end
end
end
end
task.spawn(function()
local _TID
_TID=T9B5.RenderStepped:Connect(function()
if getgenv().AutoDodging==((0x0==0x0))then
pcall(function()
for _dGXVv,_AfmU in ipairs(workspace.Live:GetChildren())do
if _AfmU:IsA(((Ao9[7]("cDDetsDzqX",(0x33),3))))and _AfmU:FindFirstChild(((Ao9[7]("qztRtces",(0x60),2))))and _AfmU.Head:IsA(((Ao9[7]("ztzffffW",(0x2d),5))))and _AfmU.Head.Name==((Ao9[7]("tbAbAWAW",(0xcd),5)))and _AfmU.Head~=game.Players.LocalPlayer.Character.Head then
if(_AfmU.Head.Position-game.Players.LocalPlayer.Character.Head.Position).magnitude<=(0x339-0x320)then
if _AfmU:FindFirstChildOfClass(((Ao9[7]("WDffzezYzcfsfefW",(0xaf),5))))and _AfmU:FindFirstChildOfClass(((Ao9[7]("ARYGeDefebDzXsec",(0xe3),6)))).Health>(0x0-0x0)then
local p6Y=(((1+1)==0x1))
for tXfw9,V1Q in pairs(_AfmU:FindFirstChildOfClass(((Ao9[7]("AzYWecDYDsGeXDDt",(0xdd),6)))):GetPlayingAnimationTracks())do
local _J0w=V1Q.Animation.AnimationId:match(((Ao9[7]("RGcqVA",(0x40),1))))
if _J0w and table.find({
(0x1d3fc5fe54-0x1acfcad3cd),(0x26fe15fc4-0x374),(0x27023ede0-0x2bf),(0x3d2af343dc-0x3a41493470),((12272894215+0x1e4)-0x1e4),
(0x2*0x2+0x2dcf388f7),(0x644bc5c3f8-0x616e2dd450),(0x2*0x2+0x2e03a57d8),((12534735382+0x10a)-0x10a),(0x5a3db8ea14-0x57548166a8),
(0xf*0x31b553c8+0x3),(0x6fa422a2a8-0x6cb406c6cc),(0x2*0x2+0x2f409516f),(0x5*0x9f76f746+0x1),(0x9490895*0x2+0x305dc5540),
(0x31d54415a-0xf7),(0x7*0x72f67d90+0x4),(0x26*0x15f75c28+0x11),(0x209cf47*0x2+0x33e9a7783),((14046756619+0x1fb)-0x1fb),
(0x3ae03e5458-0x379ae5888c),(0x2553d2a*0x2+0x34fa103b8),(0x14a76f7d*0x2+0x352cec5a0),(0x28159669*0x2+0x307a27ba5),(0x357ccd4f3-0x34),
(0x38f69160b-0x1ee),(0x2*0x2+0x386bd6b94),(0x80356e7c44-0x7ca5b9a37b),(0x2*0x2+0x390a5c7f8),(0x5*0xc064a6af+0x3),
(0x3c1fbbf52-0x1fc),(0xb89439efb-0x7b0d7bf52),(0x2*0x2+0x3d364a88b),(0x2*0x2+0x3dd470a9a),(0x2709df847-0x62),
(0xc37d9a6*0x2+0x30516ccbb)
},tonumber(_J0w))then
p6Y=((1<2))
break
end
end
if _AfmU:FindFirstChild(((Ao9[7]("DVzqXGqXWq",(0xfa),3))))or p6Y then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(_AfmU.Head.Position+_AfmU.Head.CFrame.lookVector*-(0x2e4-0x2d0)+Vector3.new((0x0-0x0),(0x16*0x1+0xd),((0+0x338)-0x338)),_AfmU.Head.Position)
end
end
end
end
end
end)
else
if _TID then
_TID:Disconnect()
end
end
end)
end)
T9B5.Heartbeat:Connect(function()
if _ivM then
_i0LdE()
end
if tMyv then
DQwbq()
end
end)
if Ao9[6](Ao9[10][1])~=1001318017 then error(0x31b1) end
local a7B=fV3O:Tab({
Title=((Ao9[7]("fVVbtXfXWcYs",(0x9c),6))),
Icon=((Ao9[7]("YbtfGYcXeftA",(0xeb),3))),
Locked=((2<1))
})
a7B:Keybind({
Title=((Ao9[7]("WzVzbVzR",(0xba),1)) .. (Ao9[7]("VcVbzVbW",(0xba),1)) .. (Ao9[7]("VXcfRVbt",(0xba),1)) .. (Ao9[7]("WzXqXRzY",(0xba),1)) .. (Ao9[7]("VGXX",(0xba),1))),
Desc=((Ao9[7]("DzDbGDGfGtRcRRbqbcRf",(0xab),6))),
Value=((Ao9[7]("btbXtqtDVcAeWWAtVVAA",(0xe9),3))),
Callback=function(GG5o)
fV3O:Toggle()
end,
})
local _JJ7D=a7B:Section({
Title=((Ao9[7]("sXqYsVtGRzcfRstVzeGWcecX",(0x59),3))),
Icon=((Ao9[7]("tsccXDXtYW",(0x85),3))),
Opened=((not(0x1==0x0)))
})
if Ao9[6](Ao9[10][2])~=3082550944 then error(0xcd05) end
_JJ7D:Toggle({
Title=((Ao9[7]("WXtfqRfVYfqzzReVeD",(0xbd),4))),
Value=(((1+1)==0x1)),
Callback=function(_ciqL)
yfRZY=_ciqL
if yfRZY then
vAzy()
end
end
})
_JJ7D:Toggle({
Title=((Ao9[7]("eXDqRYYcYVVqGcDGcVRRGzfR",(0xf6),6))),
Value=((0x0==0x1)),
Callback=function(_qMYlp)
if _qMYlp then
_a6ah=coroutine.create(sppty)
coroutine.resume(_a6ah)
else
if _a6ah then
coroutine.close(_a6ah)
_a6ah=nil
end
end
end
})
if(((3634*1648+3)%63)>=0x3f)then end
_JJ7D:Input({
Title=((Ao9[7]("AVDbRbYWVtRGeb",(0x1f),4)) .. (Ao9[7]("ReGzYXXYXqeebW",(0x1f),4)) .. (Ao9[7]("GVYtbeGVetbcVY",(0x1f),4))),
Placeholder=((Ao9[7]("cXzGtGWbAztYfGYetzzXAY",(0xac),4)) .. (Ao9[7]("zbcftDqGWfYqqGffYXes",(0xac),4))),
Callback=function(_iVDAL)
cPF0n=_iVDAL
iT0=JnJv(cPF0n)
end
})
_JJ7D:Button({
Title=((Ao9[7]("tqYYsWettz",(0x1c),5)) .. (Ao9[7]("DRtRARqqeW",(0x1c),5)) .. (Ao9[7]("YfDReXAttV",(0x1c),5)) .. (Ao9[7]("tsGVsY",(0x1c),5))),
Callback=function()
iT0=nil
end
})
_JJ7D:Toggle({
Title=((Ao9[7]("sXDfesqbGbDqtXGAecAGRDXD",(0xec),4))),
Value=((not(0x0==0x0))),
Callback=function(Dho7)
_ivM=Dho7
end
})
if Ao9[6](Ao9[10][3])~=2220275555 then error(0xec3e) end
_JJ7D:Toggle({
Title=((Ao9[7]("XtfscfXYWYzAVfWRzGbRcGzb",(0xc9),5))),
Value=((2<1)),
Callback=function(_tmn)
tMyv=_tmn
end
})
if Ao9[6](Ao9[10][4])~=1099352801 then error(0x4087) end
_JJ7D:Toggle({
Title=((Ao9[7]("zVsbWbqWAzfWeGYYstYDGsqD",(0xfa),2))),
Value=(((1+1)==0x1)),
Callback=function(_SXq)
getgenv().AutoAimlocking=_SXq
game:GetService(((Ao9[7]("seXGRRsbfcGzVtsAqYXY",(0x5e),3)))).RenderStepped:Connect(function()
if not getgenv().AutoAimlocking==((1<2))then
return
end
local RKF,pVD
for xkB,_sQTIl in ipairs(game:GetService(((Ao9[7]("zYzczXqesDqbsG",(0x40),6)))):GetPlayers())do
if _sQTIl.Character and _sQTIl~=game:GetService(((Ao9[7]("XsbqbVVfbqVAcW",(0x96),5)))).LocalPlayer then
if not RKF or(_sQTIl.Character.Head.Position-game:GetService(((Ao9[7]("eXDsGYDGXDXtbe",(0x3),2)))).LocalPlayer.Character.Head.Position).Magnitude<pVD then
RKF=_sQTIl
pVD=(_sQTIl.Character.Head.Position-game:GetService(((Ao9[7]("qctYtsAWtfYttz",(0x18),6)))).LocalPlayer.Character.Head.Position).Magnitude
end
end
end
if RKF and pVD<=(0xd*0x1+0x2)then
game:GetService(((Ao9[7]("tcAAAbetefezDzGeDD",(0xe8),6)))).CurrentCamera.CFrame=CFrame.new(game:GetService(((Ao9[7]("WAWcfeWWfqzszszbqR",(0x88),2)))).CurrentCamera.CFrame.p,RKF.Character.HumanoidRootPart.Position)
end
end)
end
})
_JJ7D:Toggle({
Title=((Ao9[7]("XYfbccRDzDWWbtWeftVAqYtAcstbze",(0x68),4))),
Value=(((1+1)==0x1)),
Callback=function(_TBsC)
getgenv().AutoDodging=_TBsC
end
})
if(((3795*3910+3)%62)==0x3)then end
local meQSa=MainTab:Section({
Title=((Ao9[7]("cYGzfqDfqGVRXeRzsqtWWGeR",(0x28),3))),
Icon=((Ao9[7]("WVzqWz",(0x9f),2))),
Opened=((not(0x1==0x0)))
})
meQSa:Toggle({
Title=((Ao9[7]("sAffettssDGs",(0x6f),6)) .. (Ao9[7]("WVffeAAYqADf",(0x6f),6)) .. (Ao9[7]("RfAAstGs",(0x6f),6))),
Value=(((1+1)==0x1)),
Callback=function(fiBeg)
ir0K=fiBeg
end
})
meQSa:Toggle({
Title=((Ao9[7]("YXqDzcDD",(0x79),6)) .. (Ao9[7]("zGetqWsX",(0x79),6)) .. (Ao9[7]("fAzDeVAc",(0x79),6)) .. (Ao9[7]("RetRzXDD",(0x79),6))),
Value=((0x0==0x1)),
Callback=function(kHn9)
Noxy=kHn9
end
})
meQSa:Toggle({
Title=((Ao9[7]("tqXGDRAA",(0x5),4)) .. (Ao9[7]("GzDDtWXY",(0x5),4)) .. (Ao9[7]("YVtXXRRX",(0x5),4)) .. (Ao9[7]("tqXVeDfe",(0x5),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(wRz)
_fPB3=wRz
end
})
meQSa:Toggle({
Title=((Ao9[7]("cfVRqWfVWqAV",(0xa4),6)) .. (Ao9[7]("bDVRqfzzWfAR",(0xa4),6)) .. (Ao9[7]("DczfcWAV",(0xa4),6))),
Value=((0x0==0x1)),
Callback=function(u4h1)
svN=u4h1
end
})
