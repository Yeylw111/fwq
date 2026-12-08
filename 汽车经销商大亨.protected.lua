--[[ This file is protected by ylw ]]
local _K6={}
_K6[1],_K6[2],_K6[3]=string.byte,string.char,table.concat
_K6[4]=(function()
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
_K6[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_K6[1](s,i))%0x100000000 end
return h%0x100000000
end
_K6[5]={}
do local t="YXDcVzAtefqsWGRb" for i=1,#t do _K6[5][_K6[1](t,i)]=i-1 end end
_K6[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_K6[2](_K6[4](_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_K6[2]((_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_K6[4](_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)],(k*j)%256) o[j]=_K6[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_K6[2]((_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_K6[2](_K6[4](_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_K6[5][_K6[1](s,i*2-1)]*16+_K6[5][_K6[1](s,i*2)] o[j]=_K6[2]((255-((e-(k+j*9)%256))%256)) end
end
return _K6[3](o)
end
_K6[8]={((_K6[7]("WAWbsWqzfXGzGcDAAVVDVtXcDGcRXYXfYsRf",(0xa1),1)) .. (_K6[7]("GsWeqGqteXeYfDtGtcVGVVXcDfceYfzRDtRR",(0xa1),1)) .. (_K6[7]("GtGtsbRVGcGRGcDVcfzXzzzscfteYWXVXbRb",(0xa1),1)) .. (_K6[7]("GGfVqzsVeseXGcAVttVqzRXccRDbXY",(0xa1),1))),((_K6[7]("WYbWWbGzRYfVsb",(0x7f),1))),((_K6[7]("RXGDWsWf",(0x87),1))),((_K6[7]("bzzXcsWcVXWG",(0xeb),3))),((_K6[7]("zbVzVVzWAtYGYV",(0x6),1))),((_K6[7]("VVRqzGftqfetRYWsWVzGYWRDfWfAcVDqXzbRRftDAWqDtVXbWzDbXfGcVW",(0xca),3)) .. (_K6[7]("sVARzezDDWYDWYWqeVXRYWYcDWsAeYeqsYVbWesDcGqDbXqqGzGqqeeDzW",(0xca),3)) .. (_K6[7]("ceADsGXDsztbqXfssGstbfbcGzAbGXYssGXXzWVAtYtqXVzbqeGDcb",(0xca),3))),((_K6[7]("GRbAYDbA",(0x61),4))),((_K6[7]("qqVszAtWtfAXtqtX",(0x7e),5))),((_K6[7]("bXbYRGRfRVsWWtGYWYeb",(0x46),2))),((_K6[7]("cGcqcqDGDfDcYfDsDYYs",(0x58),6))),((_K6[7]("GGGYWYsGsXqtsXtbfAfbebzR",(0x15),2))),((_K6[7]("DtYsXeXDztDcXe",(0x34),5))),((_K6[7]("XeebetWGeDfGqfbGWX",(0xf1),1)) .. (_K6[7]("XsqzqRWceqetqsGtWb",(0xf1),1))),((_K6[7]("ARWAzVYeeDzDqf",(0x9b),3))),((_K6[7]("ztXGDVVqXqbRcq",(0x8a),4)) .. (_K6[7]("DWbszYbAGGcGRe",(0x8a),4)) .. (_K6[7]("btzXYsYfVXXDbs",(0x8a),4))),((_K6[7]("AqYqYfXVXcAeAs",(0xa3),5))),((_K6[7]("RAWzqcXctDYzefXWDWRRqAVcDtDY",(0x7e),3))),((_K6[7]("YGcWYsbRVXbWRbDf",(0x13),4))),((_K6[7]("XAYYYWtGYVYXYz",(0x99),5))),((_K6[7]("ftfseVfftftszRzAVbVbzf",(0xa7),6))),((_K6[7]("YeYYYVRtbARDbz",(0x3d),6))),((_K6[7]("cYRqRDbebfGDsAqtssff",(0x69),1))),((_K6[7]("XtXADYYtbXYG",(0x4f),6)) .. (_K6[7]("XAXqDqYVRWRe",(0x4f),6)) .. (_K6[7]("YYYVbVbc",(0x4f),6))),((_K6[7]("sVffXqRRbYbt",(0xe3),3))),((_K6[7]("sRGqWDWR",(0x90),4)) .. (_K6[7]("GbqqWAWe",(0x90),4)) .. (_K6[7]("GVGWWAWR",(0x90),4)) .. (_K6[7]("RVsYGYsR",(0x90),4))),((_K6[7]("DcWcGcXtqGRD",(0xbd),4))),((_K6[7]("AezbzqcYDsDb",(0xe),1))),((_K6[7]("WsAzecsfzftDqszV",(0x18),4)) .. (_K6[7]("ffWttVzqsztReYqz",(0x18),4)) .. (_K6[7]("AGeAWDztttqReYtA",(0x18),4))),((_K6[7]("WYGtWtGqWXWfWz",(0x8b),4))),((_K6[7]("GD",(0x9c),2))),((_K6[7]("VAzAWAbAzV",(0x80),3))),((_K6[7]("fbeztqcc",(0x36),3))),((_K6[7]("VccGcbVXXD",(0xbc),2))),((_K6[7]("zcAttste",(0x80),5))),((_K6[7]("AtzeDYcVcD",(0x1d),1))),((_K6[7]("WzbfRfRq",(0xc9),5))),((_K6[7]("fqfYtRAWes",(0xd2),6))),((_K6[7]("VstAzcVzAqDADAXz",(0xf9),1))),((_K6[7]("sceXfffqeVfzfs",(0xf1),5)) .. (_K6[7]("qWeAfsfsezsffA",(0xf1),5)) .. (_K6[7]("esefeWesec",(0xf1),5))),((_K6[7]("AY",(0x34),3))),((_K6[7]("YsXfXbXA",(0x42),4)) .. (_K6[7]("DDXtXYXR",(0x42),4)) .. (_K6[7]("XRXeYDXR",(0x42),4)) .. (_K6[7]("DeDAXYXX",(0x42),4)) .. (_K6[7]("XR",(0x42),4))),((_K6[7]("RDGfWXqfWVqWetqDqDfXfzeAeGeAVG",(0x5),2))),((_K6[7]("XRbqtYzcfYtsseGtfDscXRcG",(0xb3),3))),((_K6[7]("eYtRtGtzAXAAAtcc",(0xe4),2))),((_K6[7]("zsAftbtRtW",(0x3),5)) .. (_K6[7]("AqAGtstttX",(0x3),5)) .. (_K6[7]("zqteAYAYtV",(0x3),5)) .. (_K6[7]("ARAf",(0x3),5))),((_K6[7]("sXAtActzzbzccXDfYGYsYzbY",(0xe8),1))),((_K6[7]("tWARAAAqVX",(0xed),2))),((_K6[7]("etfzeXfeAcVXztzGzRDA",(0xc7),1))),((_K6[7]("qzWDsDqRsY",(0xa3),4))),((_K6[7]("zGtztbAfVt",(0x8a),5))),((_K6[7]("GtRzRsRDGqWbWeGAWD",(0x76),4)) .. (_K6[7]("RfGcRbRzRcWGWRWt",(0x76),4))),((_K6[7]("WzRcGzsY",(0x55),2)) .. (_K6[7]("GRGfqAWs",(0x55),2)) .. (_K6[7]("RzWbWbWW",(0x55),2)) .. (_K6[7]("GcGfqGWX",(0x55),2))),((_K6[7]("XXcXYcDGYc",(0xac),5))),((_K6[7]("AGtseXte",(0xe0),4)) .. (_K6[7]("eVtftDeY",(0xe0),4)) .. (_K6[7]("eYtqAVeY",(0xe0),4)) .. (_K6[7]("eqeetDtc",(0xe0),4)) .. (_K6[7]("eY",(0xe0),4))),((_K6[7]("eeeYAWtfzqzRcs",(0xe4),2))),((_K6[7]("YYDYYRbYYA",(0x45),4))),((_K6[7]("qRfbfbfqfWfbeszYAYtbAqtWtz",(0x75),5))),((_K6[7]("XYDXWtbsXYqWGRbeeR",(0x6e),6)) .. (_K6[7]("XebeWVRARfqsbDbDfX",(0x6e),6))),((_K6[7]("seGsWGsbWt",(0x92),4))),((_K6[7]("VeAqzcVGVfVGtszXzbVczW",(0x8c),5))),((_K6[7]("zRttVtVX",(0x1),1))),((_K6[7]("fWeeeqeWzG",(0x7),2))),((_K6[7]("bGXfXDYVYVbeRDReRRbDGG",(0x51),4))),((_K6[7]("bqWYWYWA",(0xd3),5))),((_K6[7]("sGqbqtqseD",(0x2e),2))),((_K6[7]("eesYqcfD",(0xbb),4)) .. (_K6[7]("qRqqfbfz",(0xbb),4)) .. (_K6[7]("fDqqqzqz",(0xbb),4)) .. (_K6[7]("fYfWqeqz",(0xbb),4))),((_K6[7]("fqseqzqXqfezfGeGeAAYeRtetAAbtf",(0xb0),4))),((_K6[7]("cs",(0xfb),4))),((_K6[7]("sRWtstqzfcfsfDfXfcAq",(0x13),2))),((_K6[7]("DD",(0x1),1))),((_K6[7]("RA",(0xbb),2))),((_K6[7]("cf",(0x6),2))),((_K6[7]("Yq",(0x48),3))),((_K6[7]("Ac",(0xa1),3))),((_K6[7]("fV",(0x8b),4))),((_K6[7]("RqqYqDsc",(0xab),1)) .. (_K6[7]("GXqAscqs",(0xab),1)) .. (_K6[7]("GGqXeXqs",(0xab),1)) .. (_K6[7]("Gtstscse",(0xab),1)) .. (_K6[7]("GG",(0xab),1))),((_K6[7]("cDRYXXGbAGtGGWDqDseeVs",(0x5f),3))),((_K6[7]("DfeDfqcDVGfzqG",(0x59),3))),((_K6[7]("GtRzRsRDGqWbWeGAWD",(0x76),4)) .. (_K6[7]("RfGcRbRzRcWGWRWt",(0x76),4))),((_K6[7]("DDYeRcbX",(0x60),1)) .. (_K6[7]("XbDfbtbX",(0x60),1)) .. (_K6[7]("YRDfbtRA",(0x60),1)) .. (_K6[7]("YVXVRYRt",(0x60),1))),((_K6[7]("qtsAWAcAsVtAzAWtszAtzAeAqtsV",(0x40),3))),((_K6[7]("AteztDARtAzDAqzqzccGVbVRVb",(0xe3),4))),((_K6[7]("bcGbGtGRsV",(0x5e),2)) .. (_K6[7]("GcGGGeGWse",(0x5e),2)) .. (_K6[7]("RGRfsAGfWR",(0x5e),2)) .. (_K6[7]("GRGV",(0x5e),2))),((_K6[7]("fYsfsVqWscetfXeGqVfWfzfXez",(0x68),5))),((_K6[7]("bWXqYtYcYsGGbc",(0x4e),4))),((_K6[7]("DscfcbcADRDcXWDqXA",(0x22),4)) .. (_K6[7]("cGDtVccfctDXDDXs",(0x22),4))),((_K6[7]("WfqcAbXfcztGYqtVAXRqRtRYcb",(0xb),3))),((_K6[7]("seGAWcsbWtffqb",(0x92),4))),((_K6[7]("sAzYzVDXzYRfAWsGXqGfGqzb",(0xd1),3))),((_K6[7]("WbbqbVWDWA",(0x73),1))),((_K6[7]("eqqeqGesesebsGebfGeXfD",(0xeb),5))),((_K6[7]("XAAqYbscbtAeXRzDqAWqcbXX",(0x54),3))),((_K6[7]("sssqsAscqXet",(0x2e),2)) .. (_K6[7]("WWqVqRqesYfA",(0x2e),2)) .. (_K6[7]("sAsXqVqRqV",(0x2e),2))),((_K6[7]("VGAtAWzXAbtsVW",(0x86),5))),((_K6[7]("scesYAcqXXcRsDzesA",(0xe8),3)) .. (_K6[7]("XDseYAYfDDGRXcqesA",(0xe8),3))),((_K6[7]("fzbczYqbtWzqWs",(0xce),3))),((_K6[7]("RDXfXtYsYcGG",(0x86),2)))}
_K6[9]=function(pD,XT,...)
local _sky={}
local elI=0
local _mR5={...}
local _xZ=1
while _xZ<=#pD do
local _nC=pD[_xZ]
if _nC==4 then _xZ=_xZ+1 elI=elI+1 _sky[elI]=XT[pD[_xZ]]
elseif _nC==9 then _xZ=_xZ+1 elI=elI+1 _sky[elI]=_mR5[pD[_xZ]]
elseif _nC==2 then elI=elI-1 _sky[elI]=_sky[elI]+_sky[elI+1]
elseif _nC==12 then elI=elI-1 _sky[elI]=_sky[elI]-_sky[elI+1]
elseif _nC==15 then elI=elI-1 _sky[elI]=_sky[elI]*_sky[elI+1]
elseif _nC==13 then elI=elI-1 _sky[elI]=_sky[elI]/_sky[elI+1]
elseif _nC==16 then elI=elI-1 _sky[elI]=_sky[elI]%_sky[elI+1]
elseif _nC==10 then elI=elI-1 _sky[elI]=_sky[elI]//_sky[elI+1]
elseif _nC==18 then elI=elI-1 _sky[elI]=_sky[elI]^_sky[elI+1]
elseif _nC==17 then elI=elI-1 _sky[elI]=_sky[elI].._sky[elI+1]
elseif _nC==1 then elI=elI-1 _sky[elI]=_sky[elI]==_sky[elI+1]
elseif _nC==19 then elI=elI-1 _sky[elI]=_sky[elI]~=_sky[elI+1]
elseif _nC==7 then elI=elI-1 _sky[elI]=_sky[elI]<_sky[elI+1]
elseif _nC==6 then elI=elI-1 _sky[elI]=_sky[elI]<=_sky[elI+1]
elseif _nC==11 then elI=elI-1 _sky[elI]=_sky[elI]>_sky[elI+1]
elseif _nC==8 then elI=elI-1 _sky[elI]=_sky[elI]>=_sky[elI+1]
elseif _nC==5 then _sky[elI]=-_sky[elI]
elseif _nC==14 then _sky[elI]=not _sky[elI]
elseif _nC==3 then _sky[elI]=#_sky[elI]
end
_xZ=_xZ+1
end
return _sky[elI]
end
do
local ok3,b=pcall(function() return _K6[1]("A",1)==65 and _K6[2](66)=="B" and _K6[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd04e) end
end
_K6[10]={"92fa551fc93e3a4c16","7cbfc12802819a1e42bc6c1e6cf","5022edcc6cb5627de","ae6b32149f15df","d55b9fba949d8ac","6ba41ef72e75c5d39"}
if _K6[6](_K6[10][1])~=549481431 or _K6[6](_K6[10][2])~=145906866 or _K6[6](_K6[10][3])~=3438846486 or _K6[6](_K6[10][4])~=2933612161 or _K6[6](_K6[10][5])~=371195278 or _K6[6](_K6[10][6])~=2426620187 then error(0xcd3a) end
_K6[11]=loadstring or load
local _wmvR=(_K6[11])(game:HttpGet((_K6[8][1])))()
local xFN=_wmvR:CreateWindow({
Title=(_K6[8][2]),
Icon=(_K6[8][3]),
Author=(_K6[8][4]),
Folder=(_K6[8][5]),
Background=(_K6[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x66*0x2+0x178),(0x4*0x73+0x0)),
Transparency=(0.0*1.0),
Theme=(_K6[8][7]),
SideBarWidth=((200+0x16c)-0x16c),
ScrollBarEnabled=((1<2)),
})
local alYw=xFN.UIElements.Main
if alYw then
local _aMQB=Instance.new((_K6[8][8]))
if(((1828*527+5)%37)==0x3)then end
_aMQB.Name=(_K6[8][9])
_aMQB.Thickness=(1.5*1.0)
if _K6[6](_K6[10][1])~=549481431 then error(0x9e0a) end
_aMQB.Color=Color3.fromRGB((0x21*0x1+0x1b),(0x1d7-0x141),(0xff0-0xef1))
_aMQB.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local YoAF=Instance.new((_K6[8][10]))
YoAF.Name=(_K6[8][11])
if _K6[6](_K6[10][2])~=145906866 then error(0xe63a) end
YoAF.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x2aa)-0x2aa),(0x1c*0x8+0xb),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1e*0x4+0x0),(0x1a0-0xe2),(0x219-0x11a))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xb*0x2+0x12),(0x1b*0x4+0x16),(0x7b*0x2+0x9))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x334-0x320),((70+0x370)-0x370),((200+0xe5)-0xe5))),
ColorSequenceKeypoint.new((0x19-0x18),Color3.fromRGB((0x3*0x2+0x2),(0x6*0x2+0x8),(0x8e8-0x8ac)))
})
YoAF.Enabled=((0x0==0x0))
if _K6[6](_K6[10][3])~=3438846486 then error(0xe9aa) end
YoAF.Offset=Vector2.new((0x14e-0x14e),((0+0x2b2)-0x2b2))
_aMQB.Parent=alYw
if _K6[6](_K6[10][4])~=2933612161 then error(0x32a8) end
YoAF.Parent=_aMQB
if _K6[6](_K6[10][5])~=371195278 then error(0xbb58) end
task.spawn(function()
local yjH7=(0x1b*0x1+0xd)
while alYw and alYw.Parent do
task.wait((0.01+0x1-0x1))
YoAF.Rotation=(YoAF.Rotation+yjH7*(0.1+0x1-0x1))%(0x3*0x78+0x0)
end
end)
end
if _K6[6](_K6[10][6])~=2426620187 then error(0xf825) end
xFN:EditOpenButton({
Title=(_K6[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x372)-0x372)),
StrokeThickness=((2+0x11f)-0x11f),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x34b)-0x34b),Color3.fromRGB(((200+0x261)-0x261),(0x1b*0x2+0xb5),(0x28*0x6+0xf))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x3*0x1e+0x0),((170+0xb9)-0xb9),((255+0x16f)-0x16f))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x30a-0x2ec),(0x9e2-0x974),(0xa*0x19+0x5))),
ColorSequenceKeypoint.new(((1+0x327)-0x327),Color3.fromRGB((0x122-0x118),(0x5*0x6+0x0),(0x820-0x7d0)))
}),
Draggable=((0x0==0x0)),
})
if(((277*2213+2)%47)>=0x2f)then end
xFN:Tag({
Title=(_K6[8][13]),
Color=Color3.fromHex((_K6[8][14]))
})
if(((3713*2195+6)%40)==0x17)then end
xFN:Tag({
Title=(_K6[8][15]),
Color=Color3.fromHex((_K6[8][16]))
})
xFN:Tag({
Title=(_K6[8][17])..os.date((_K6[8][18])),
Color=Color3.fromHex((_K6[8][19]))
})
local HjBU=game:GetService((_K6[8][20]))
if(((1894*2843+5)%46)==0x10)then end
game:GetService((_K6[8][21])).LocalPlayer.Idled:connect(function()
HjBU:Button2Down(Vector2.new((0xde-0xde),((0+0x11a)-0x11a)),workspace.CurrentCamera.CFrame)
wait((0x12-0x11))
HjBU:Button2Up(Vector2.new((0x0-0x0),(0x0-0x0)),workspace.CurrentCamera.CFrame)
end)
local eeG=getrawmetatable(game)
setreadonly(eeG,((2<1)))
local hq5=eeG.__namecall
eeG.__namecall=newcclosure(function(KXnOn,...)
local hudWG={...}
if getnamecallmethod()==(_K6[8][22])and(KXnOn.Name==(_K6[8][23])and rawget(...,(_K6[8][24]))==(_K6[8][25]))then
print(hudWG)
_G.remotetable=...
end
return hq5(KXnOn,...)
end)
if _K6[6](_K6[10][1])~=549481431 then error(0xf76b) end
local _oOM=xFN:Tab({Title=(_K6[8][26]),Icon=(_K6[8][27])})
_oOM:Toggle({
Title=(_K6[8][28]),
Default=((0x0==0x1)),
Callback=function(AHqI)
getfenv().test=AHqI
if AHqI then
task.spawn(function()
while getfenv().test do
wait()
local WnO14,IjN,gqu=pairs(workspace:GetChildren())
local function _zMfK()
local _IEB=game:GetService((_K6[8][29])).LocalPlayer.PlayerGui.Menu.Event.Frame.PrizeFrame.ProgressBar.Count.Text:split((_K6[8][30]))
return tonumber(_IEB[((1+0x209)-0x209)])
end
while((1<2))do
local Eu3B
gqu,Eu3B=WnO14(IjN,gqu)
if gqu==nil then break end
if Eu3B.ClassName==(_K6[8][31])and(not Eu3B:FindFirstChild((_K6[8][32]))and(Eu3B:FindFirstChild((_K6[8][33]))and(_zMfK()~=(0xab-0x9f)and getfenv().test==(((2-1)==0x1)))))then
repeat
wait()
game.Players.LocalPlayer.Character:PivotTo(Eu3B.WorldPivot)
until Eu3B:FindFirstChild((_K6[8][34]))or getfenv().test==((2<1))
end
end
local _ieUD,_Fr8l,yKUNQ=pairs(workspace:GetChildren())
while(((0x1+0x0)==0x1))do
local _gkcj5
yKUNQ,_gkcj5=_ieUD(_Fr8l,yKUNQ)
if yKUNQ==nil then break end
if _gkcj5.ClassName==(_K6[8][35])and(_gkcj5:FindFirstChild((_K6[8][36]))and(_gkcj5:FindFirstChild((_K6[8][37]))and(_zMfK()~=(0x301-0x2f5)and getfenv().test==((0x0==0x0)))))then
game.Players.LocalPlayer.Character:PivotTo(_gkcj5.WorldPivot)
local fjS=_zMfK()
local _O4BX,ojmHv,Nga=pairs(_gkcj5:GetChildren())
local kstu=nil
while((not(0x1==0x0)))do
local HyLfX
Nga,HyLfX=_O4BX(ojmHv,Nga)
if Nga==nil then break end
if HyLfX.ClassName==(_K6[8][38])then
if HyLfX.Transparency<(0.5*1.0)then
kstu=HyLfX
end
end
end
if kstu~=nil then
repeat
task.wait()
game.Players.LocalPlayer.Character:PivotTo(_gkcj5.WorldPivot)
game:GetService((_K6[8][39])):SendKeyEvent(((not(0x1==0x0))),(_K6[8][40]),(((1+1)==0x1)),game)
until kstu.Transparency>(0.5*1.0)or getfenv().test==((0x0==0x1))
repeat
task.wait()
game:GetService((_K6[8][41])).Remotes.EventController.PerformAction:FireServer((_K6[8][42]),{})
until fjS~=_zMfK()
end
end
end
end
end)
end
end
})
_oOM:Toggle({
Title=(_K6[8][43]),
Default=((not(0x0==0x0))),
Callback=function(oDPO)
getfenv().deliver=oDPO
if oDPO then
task.spawn(function()
while getfenv().deliver do
task.wait()
pcall(function()
if game.Players.LocalPlayer.Character:WaitForChild((_K6[8][44])).Sit==(((1+1)==0x1))then
wait(((5+0x2d0)-0x2d0))
getfenv().spawned=((0x0==0x1))
end
end)
end
end)
task.spawn(function()
while getfenv().deliver do
wait()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit~=((not(0x1==0x0)))then
if game.Players.LocalPlayer.Character.Humanoid.Sit==(((1+1)==0x1))and getfenv().spawned~=(((0x1+0x0)==0x1))then
if _G.remotetable then
game:GetService((_K6[8][45])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer(_G.remotetable)
end
getfenv().spawned=(((2-1)==0x1))
wait((0.1+0x0))
end
else
task.wait((0.1+0x1-0x1))
local GUXQH,_zpi5,RE2=pairs(workspace.ActionTasksGames.Jobs:GetDescendants())
while((not(0x1==0x0)))do
local _J9WiW
RE2,_J9WiW=GUXQH(_zpi5,RE2)
if RE2==nil then break end
if _J9WiW.Name==(_K6[8][46])and _J9WiW.Transparency~=(0x13a-0x139)then
getfenv().spawned=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_J9WiW.CFrame)
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_J9WiW.CFrame*CFrame.new(-(0x438-0x41a),((20+0x36c)-0x36c),-(0x3*0x3+0x1)))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_J9WiW.CFrame*CFrame.Angles((0x286-0x286),math.rad(((90+0x16f)-0x16f)),((0+0xeb)-0xeb)))
local _BQNGN,_WQwx,_cEOVZ=pairs(game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:GetChildren())
while((0x0==0x0))do
local kJ8ys
_cEOVZ,kJ8ys=_BQNGN(_WQwx,_cEOVZ)
if _cEOVZ==nil then break end
if kJ8ys.ClassName==(_K6[8][47])and kJ8ys:GetAttribute((_K6[8][48]))then
local FLd2G,QtI,ZBXY7=pairs(workspace.ActionTasksGames.Jobs:GetChildren())
while((1<2))do
local Jza
ZBXY7,Jza=FLd2G(QtI,ZBXY7)
if ZBXY7==nil then break end
if Jza.ClassName==(_K6[8][49])and Jza:GetAttribute((_K6[8][50]))then
game:GetService((_K6[8][51])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer({
Action=(_K6[8][52]),
JobId=Jza:GetAttribute((_K6[8][53]))
})
local aml=game:GetService((_K6[8][54])).Remotes.DealershipCustomerController.JobRemoteHandler
local _mUgUY=aml.FireServer
local b2D={
JobId=game:GetService((_K6[8][55])).LocalPlayer.PlayerGui.MissionRewardStars:GetAttribute((_K6[8][56])),
Action=(_K6[8][57])
}
_mUgUY(aml,b2D)
end
end
end
end
end
end
end
end)
end
end)
end
end
})
if(((190*2171+5)%71)>=0x47)then end
_oOM:Toggle({
Title=(_K6[8][58]),
Default=(((0x1-0x1)==0x2)),
Callback=function(K7j)
getfenv().Customer=K7j
if K7j then
task.spawn(function()
while getfenv().Customer do
task.wait()
pcall(function()
_G.rat=nil
local tVF3z=nil
local auFF,wbZW,czD5=pairs((function()
local _NyNj,_OxKe,hktx=pairs(workspace.Tycoons:GetDescendants())
while(((2-1)==0x1))do
local _JEG
hktx,_JEG=_NyNj(_OxKe,hktx)
if hktx==nil then break end
if _JEG.Name==(_K6[8][59])and(_JEG.ClassName==(_K6[8][60])and(string.find(_JEG.Parent.Name,(_K6[8][61]))and _JEG.Value==game.Players.LocalPlayer.Name))or _JEG.Name==(_K6[8][62])and(_JEG.ClassName==(_K6[8][63])and(string.find(_JEG.Parent.Name,(_K6[8][64]))and _JEG.Value==game.Players.LocalPlayer.Name))then
tVF3z=_JEG.Parent
end
end
return tVF3z
end)().Dealership:GetChildren())
local XDdK=nil
while((1<2))do
local _BznE
czD5,_BznE=auFF(wbZW,czD5)
if czD5==nil then break end
if _BznE.ClassName==(_K6[8][65])and _BznE.PrimaryPart~=nil then
if _BznE.PrimaryPart.Name==(_K6[8][66])then
XDdK=_BznE
end
end
end
local _O3m=XDdK:GetAttribute((_K6[8][67])):split((_K6[8][68]))
local jmf=tonumber(_O3m[(0x48-0x46)])
local _asW=game.Players.LocalPlayer.PlayerGui
local _BKp=_asW.Menu
local QDFs=_asW.Dialogue.CarSpec.Frame.Frame
local zcJ,EsL3,c6S=pairs(_BKp.Shop.Cars.Frame.Frame:GetDescendants())
while((not(0x1==0x0)))do
local SUKO9
c6S,SUKO9=zcJ(EsL3,c6S)
if c6S==nil then break end
if SUKO9.Name==(_K6[8][69])and(tonumber(string.gsub(SUKO9.Value,(_K6[8][70]),""):split((_K6[8][71]))[(0x29c-0x29a)])>tonumber(_O3m[(0x2bc-0x2bb)])and tonumber(string.gsub(SUKO9.Value,(_K6[8][72]),""):split((_K6[8][73]))[((2+0x26b)-0x26b)])<tonumber(_O3m[(0x2*0x1+0x0)]))then
local _vUjo2=tonumber(string.gsub(SUKO9.Value,(_K6[8][74]),""):split((_K6[8][75]))[(0x2*0x1+0x0)])
if _vUjo2<jmf then
_G.rat=SUKO9
jmf=_vUjo2
end
end
end
local Bl8=((1+0xd4)-0xd4)
local _CcGc=""
repeat
wait()
_CcGc=_G.rat.Parent.Name:split("")[Bl8]
Bl8=(_K6[9])({9,1,4,1,2},{((1+0x351)-0x351)},Bl8)
until tonumber(_CcGc)==nil
game:GetService((_K6[8][76])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(_K6[8][77]),
OrderId=XDdK:GetAttribute((_K6[8][78]))
})
wait()
local Yrge=game:GetService((_K6[8][79])).Remotes.DealershipCustomerController.NPCHandler
local WnRRQ=Yrge.FireServer
local _ZARU={}
local mQKgn={
Springs=XDdK:GetAttribute((_K6[8][80])),
Color=XDdK:GetAttribute((_K6[8][81])),
Rims=XDdK:GetAttribute((_K6[8][82])),
Car=_CcGc.._G.rat.Parent.Name:split(tostring(_G.rat.Parent.Name:split("")[Bl8-(0x12b-0x12a)]))[(0x2*0x1+0x0)],
RimColor=XDdK:GetAttribute((_K6[8][83]))
}
_ZARU.Specs=mQKgn
_ZARU.Action=(_K6[8][84])
_ZARU.OrderId=XDdK:GetAttribute((_K6[8][85]))
WnRRQ(Yrge,_ZARU)
wait()
game:GetService((_K6[8][86])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(_K6[8][87]),
OrderId=XDdK:GetAttribute((_K6[8][88]))
})
repeat
wait()
until XDdK.Parent==nil or getfenv().Customer==(((0x1-0x1)==0x2))
end)
end
end)
end
end
})
_oOM:Toggle({
Title=(_K6[8][89]),
Default=((2<1)),
Callback=function(lFUO)
getfenv().buyer=lFUO
if lFUO then
task.spawn(function()
while getfenv().buyer do
task.wait()
local function Qim()
local o4e=nil
local LKB9A,_ju1,BjkK=pairs(workspace.Tycoons:GetDescendants())
while((1<2))do
local _XK78
BjkK,_XK78=LKB9A(_ju1,BjkK)
if BjkK==nil then break end
if _XK78.Name==(_K6[8][90])and(_XK78.ClassName==(_K6[8][91])and _XK78.Value==game.Players.LocalPlayer.Name)then
o4e=_XK78.Parent
end
end
return o4e
end
pcall(function()
local IXJ,f1h,Tx1Z6=pairs(Qim().Dealership.Purchases:GetChildren())
while((0x0==0x0))do
local _NgcE
Tx1Z6,_NgcE=IXJ(f1h,Tx1Z6)
if Tx1Z6==nil then break end
if getfenv().buyer==(((0x1+0x0)==0x1))and _NgcE:FindFirstChild((_K6[8][92]))and _NgcE.TycoonButton.Button.Transparency==(0x271-0x271)then
game:GetService((_K6[8][93])).Remotes.Build:FireServer((_K6[8][94]),_NgcE.Name)
wait((0.3+0x1-0x1))
end
end
end)
end
end)
end
end
})
_oOM:Toggle({
Title=(_K6[8][95]),
Default=(((1+1)==0x1)),
Callback=function(_sTN)
getfenv().annoy=_sTN
if getfenv().annoy then
getfenv().fun=game:GetService((_K6[8][96])).LocalPlayer.PlayerGui.ChildAdded:Connect(function(cXQi)
if cXQi.Name==(_K6[8][97])then
cXQi:Destroy()
end
end)
else
if getfenv().fun then
getfenv().fun:Disconnect()
end
end
end
})
