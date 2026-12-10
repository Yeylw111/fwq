--[[ This file is protected by ylw ]]
local JJD={}
JJD[1],JJD[2],JJD[3]=string.byte,string.char,table.concat
JJD[4]=(function()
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
JJD[6]=function(s)
local h=0
for i=1,#s do h=(h*131+JJD[1](s,i))%0x100000000 end
return h%0x100000000
end
JJD[5]={}
do local t="tDfsAbWGXqVYRcze" for i=1,#t do JJD[5][JJD[1](t,i)]=i-1 end end
JJD[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=JJD[2](JJD[4](JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=JJD[2]((JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=JJD[4](JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)],(k*j)%256) o[j]=JJD[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=JJD[2]((JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=JJD[2](JJD[4](JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=JJD[5][JJD[1](s,i*2-1)]*16+JJD[5][JJD[1](s,i*2)] o[j]=JJD[2]((255-((e-(k+j*9)%256))%256)) end
end
return JJD[3](o)
end
JJD[8]={((JJD[7]("DeWzGXsWzAtWYDzzARWYcXVWbAbsctVeecqVqqWWYbqfWtRVAcbVGqXfGtsGqDYeXcqYWX",(0xee),3)) .. (JJD[7]("cYfqXGsttfWtDzRRczcXRWGAVfGAVezRVVqXWWttssGtGzDcYzXRXfqDXGYbRetRAYYX",(0xee),3))),((JJD[7]("zVcGqGcWcfRGVG",(0x54),2))),((JJD[7]("sRsefVft",(0x23),5))),((JJD[7]("fDfstcbceYtq",(0x63),6))),((JJD[7]("XWYfXcqGczbfGc",(0xbd),1))),((JJD[7]("tYDfDcDRDRAXbVbGDRDGebzRefzXVseseReYYWRbeVcY",(0xb0),5)) .. (JJD[7]("teDDbXbcbzbcDeDDDVDDVzeWzWecVfzfeWetzVYseGRG",(0xb0),5)) .. (JJD[7]("tftfDVAstfDsDRDWbADGzRzbztzecfeAeRzDeGetetRs",(0xb0),5)) .. (JJD[7]("tGsqbXbYbWAAAbAcAfAWYbYDYAYXYAYzzseXez",(0xb0),5))),((JJD[7]("YccbzDcb",(0x82),4))),((JJD[7]("bebzbYbGbffVDqDz",(0xc2),2))),((JJD[7]("XeYAYXVsXRVXVDqqqtXb",(0xae),4))),((JJD[7]("YeVzVGRcYGYbYbVRYtYD",(0x91),4))),((JJD[7]("GqGWGWWqWbbeAbWGAtfGfGAX",(0x82),6))),((JJD[7]("ffsWsbfczfDWDc",(0x25),4))),((JJD[7]("DAcsDsfbYV",(0x98),6)) .. (JJD[7]("ceDAtzRAez",(0x98),6)) .. (JJD[7]("tRtsRResef",(0x98),6)) .. (JJD[7]("tqDYYq",(0x98),6))),((JJD[7]("DfGXGzDzbtsAAV",(0x24),1))),((JJD[7]("zAVeVscVzYcbYszGzYWqsqtVAtsbAG",(0xff),1))),((JJD[7]("AtsWsYRRcDqAXD",(0x56),1))),((JJD[7]("RRqeGtYcbRbYVebYGbVsARWAzbRW",(0x14),4))),((JJD[7]("eeYqYVesVAVbRVXe",(0x63),2))),((JJD[7]("WtGzGztetVDGDG",(0xa0),5))),((JJD[7]("WGfWXAsADXWR",(0x80),2))),((JJD[7]("fYDAtqtWtA",(0x64),6))),((JJD[7]("AtXYWWfqWtVzAsbqGW",(0x8),3)) .. (JJD[7]("GfYXWWAqXfbzfsAXbW",(0x8),3))),((JJD[7]("RWcXcDRccAVzYzYVYfYY",(0x87),4))),((JJD[7]("GVGeGsWYGGAcbtAXscAY",(0x95),6))),((JJD[7]("fYAAbfDfVsXeeqVsVqVYcszt",(0xc1),1))),((JJD[7]("GsGbDqWVWGeRsAAqzbDGsDRG",(0xa7),6))),((JJD[7]("eYRqceczcR",(0xd3),5)) .. (JJD[7]("RVRccYcGcD",(0xd3),5)) .. (JJD[7]("eVcXRtRtcA",(0xd3),5)) .. (JJD[7]("RzRq",(0xd3),5))),((JJD[7]("GcXYXzXYXYGGXt",(0xd0),4))),((JJD[7]("XcGXGDGDWeWsWcAfsVsefWfDfAfz",(0x78),6))),((JJD[7]("GcGAbzWD",(0xbf),6))),((JJD[7]("AeseGssWGsWfDeYeYb",(0x9d),1))),((JJD[7]("bDsqAssXfqDcDtDfDR",(0x66),6)) .. (JJD[7]("AXscsVftDVtRfAtV",(0x66),6))),((JJD[7]("ffDXzGeXctcARc",(0x63),1))),((JJD[7]("YtYtVDVfVWXDXsWYXs",(0xce),6))),((JJD[7]("YRXeWzYfAAAtqebDWtqffXbV",(0x23),4))),((JJD[7]("XsqVXVqcXAXRXX",(0xc8),4))),((JJD[7]("bWbVzDsbXVGeVGsXDzRsVXDRXt",(0xa5),3))),((JJD[7]("VbRcRtVeYGYs",(0x9e),4)) .. (JJD[7]("RWYRVbYcYXYX",(0x9e),4)) .. (JJD[7]("VcYqRbRf",(0x9e),4))),((JJD[7]("RtYWVXqeqbYe",(0xf9),6))),((JJD[7]("etcXqYRqRcXsczcWWAVAGeAz",(0x2a),6))),((JJD[7]("ARDcGsDAsXbcsteAAV",(0x5d),2))),((JJD[7]("eD",(0x82),4))),((JJD[7]("DeGXAfDtqebzRWRfGV",(0x4),3))),((JJD[7]("GGWeecscDXzGtGsfRYzzDRVz",(0x8d),6))),((JJD[7]("sWGfAGDRYeqzeVVqXV",(0xc4),1))),((JJD[7]("DXDtGfffsGbXfXzcAADDcssD",(0x43),2))),((JJD[7]("GWqYsfXbAcDXAGszeV",(0xd9),6))),((JJD[7]("GqteADWXtbsAbXfYtVAzztcR",(0x69),4))),((JJD[7]("bzDzDqAcezeqszcqtf",(0x84),4))),((JJD[7]("bXAzWttsGAYYzqVWXGccRDRe",(0xb2),1))),((JJD[7]("WqfqfAbGfXecAqzAtc",(0x79),4))),((JJD[7]("cVRfeVVsRzeGVYzzebYDcYce",(0x1d),5))),((JJD[7]("ffWAWGfYbAGqsfbeWz",(0x61),5))),((JJD[7]("sfbVWfsYWWbetsbWAcDqGsGG",(0xe9),5))),((JJD[7]("GfbtqqYzRzAVtqAXse",(0x41),3))),((JJD[7]("tRGbGXAbGsWesDXYtfbztWzq",(0x97),3))),((JJD[7]("DcVYYXRAVYqtVcctcD",(0xed),1))),((JJD[7]("fAseVRfGzsWcVbWDAVqAffGY",(0x5),3))),((JJD[7]("GGsGsfWbsbDAbGefDY",(0x6b),4))),((JJD[7]("AVsftVbssztGbYGzWbfDAYAe",(0x55),5))),((JJD[7]("cDzeeRYXzGeWWDDAfc",(0x29),1))),((JJD[7]("DGteGDfDsWbGfGzRAsDtcfst",(0x42),2))),((JJD[7]("zzVzVqccXtWeRcqRbeYebVXs",(0xf4),4))),((JJD[7]("tteXbVtVDeAtDtcbfReqYYDq",(0x2b),2))),((JJD[7]("fWWXWYfeAtbDsGWRbbsqbVbD",(0x5f),5))),((JJD[7]("RXqRRWDWfYzVcsbAVzfebtAf",(0x3c),3))),((JJD[7]("bVWRWefsAAAcfYWVbRscbzWc",(0x5d),5))),((JJD[7]("tteXbVtVDeAtDtcbfReqYYDq",(0x2b),2))),((JJD[7]("fzWtWssGbXbqszAbGVtDWfbq",(0x63),5))),((JJD[7]("fADRVVzVRbqAYAceGXqYRqbY",(0x3a),6))),((JJD[7]("XtVzAtqWbVfb",(0x4),6))),((JJD[7]("GRYqWtADbsVYXqtGqfXfAzRc",(0xb3),3)))}
JJD[9]=function(d5t,cHe,...)
local _ce={}
local _ZLJ=0
local _ul={...}
local Xf4=1
while Xf4<=#d5t do
local _sEW=d5t[Xf4]
if _sEW==17 then Xf4=Xf4+1 _ZLJ=_ZLJ+1 _ce[_ZLJ]=cHe[d5t[Xf4]]
elseif _sEW==6 then Xf4=Xf4+1 _ZLJ=_ZLJ+1 _ce[_ZLJ]=_ul[d5t[Xf4]]
elseif _sEW==13 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]+_ce[_ZLJ+1]
elseif _sEW==19 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]-_ce[_ZLJ+1]
elseif _sEW==8 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]*_ce[_ZLJ+1]
elseif _sEW==7 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]/_ce[_ZLJ+1]
elseif _sEW==3 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]%_ce[_ZLJ+1]
elseif _sEW==14 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]//_ce[_ZLJ+1]
elseif _sEW==11 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]^_ce[_ZLJ+1]
elseif _sEW==1 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ].._ce[_ZLJ+1]
elseif _sEW==9 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]==_ce[_ZLJ+1]
elseif _sEW==18 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]~=_ce[_ZLJ+1]
elseif _sEW==4 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]<_ce[_ZLJ+1]
elseif _sEW==5 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]<=_ce[_ZLJ+1]
elseif _sEW==2 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]>_ce[_ZLJ+1]
elseif _sEW==16 then _ZLJ=_ZLJ-1 _ce[_ZLJ]=_ce[_ZLJ]>=_ce[_ZLJ+1]
elseif _sEW==12 then _ce[_ZLJ]=-_ce[_ZLJ]
elseif _sEW==10 then _ce[_ZLJ]=not _ce[_ZLJ]
elseif _sEW==15 then _ce[_ZLJ]=#_ce[_ZLJ]
end
Xf4=Xf4+1
end
return _ce[_ZLJ]
end
do
local ok3,b=pcall(function() return JJD[1]("A",1)==65 and JJD[2](66)=="B" and JJD[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x681c) end
end
JJD[10]={"c50dd85cc17a438fd","71fd0caa07dce489fdf0df38","471f0d79347c4ef4f34940","06aed0e17ea71f9c2272e89"}
if JJD[6](JJD[10][1])~=3807756203 or JJD[6](JJD[10][2])~=2391879504 or JJD[6](JJD[10][3])~=4174645760 or JJD[6](JJD[10][4])~=3761743954 then error(0xd92e) end
JJD[11]=loadstring or load
local mxa=(JJD[11])(game:HttpGet((JJD[8][1])))()
if JJD[6](JJD[10][1])~=3807756203 then error(0x24dc) end
local _iD6=mxa:CreateWindow({
Title=(JJD[8][2]),
Icon=(JJD[8][3]),
Author=(JJD[8][4]),
Folder=(JJD[8][5]),
Background=(JJD[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x461-0x21d),(0x46*0x2+0x140)),
Transparency=(0.0+0x0),
Theme=(JJD[8][7]),
SideBarWidth=(0x578-0x4b0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((3365*73+1)%21)==0x2)then end
local BinX=_iD6.UIElements.Main
if BinX then
local _T6Phr=Instance.new((JJD[8][8]))
if(((425*3963+6)%22)==0x10)then end
_T6Phr.Name=(JJD[8][9])
if JJD[6](JJD[10][2])~=2391879504 then error(0xa93f) end
_T6Phr.Thickness=(1.5+0x0)
_T6Phr.Color=Color3.fromRGB((0x309-0x2cd),((150+0xf2)-0xf2),(0xb*0x2+0xe9))
_T6Phr.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if JJD[6](JJD[10][3])~=4174645760 then error(0xb51b) end
local HaZn=Instance.new((JJD[8][10]))
HaZn.Name=(JJD[8][11])
HaZn.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x134-0x134),Color3.fromRGB((0x109-0x41),((235+0x378)-0x378),((255+0x348)-0x348))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x1f7-0x17f),(0x49*0x2+0x2c),(0xa*0x19+0x5))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x550-0x528),(0x2b*0x2+0x2c),(0x3d4-0x2d5))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x8*0x2+0x4),(0x23*0x2+0x0),(0x2b*0x2+0x72))),
ColorSequenceKeypoint.new((0x1bc-0x1bb),Color3.fromRGB((0x9c-0x94),((20+0x304)-0x304),(0xb*0x5+0x5)))
})
HaZn.Enabled=(((2-1)==0x1))
HaZn.Offset=Vector2.new((0x0-0x0),(0x2ad-0x2ad))
_T6Phr.Parent=BinX
if JJD[6](JJD[10][4])~=3761743954 then error(0x3076) end
HaZn.Parent=_T6Phr
if(((2922*902+6)%89)==0x9)then end
task.spawn(function()
local _haZe2=(0x19a-0x172)
while BinX and BinX.Parent do
task.wait((0.01+0x0))
HaZn.Rotation=(HaZn.Rotation+_haZe2*(0.1+0x0))%(0x6*0x3c+0x0)
end
end)
end
if JJD[6](JJD[10][1])~=3807756203 then error(0x2510) end
_iD6:EditOpenButton({
Title=(JJD[8][12]),
Icon="",
CornerRadius=UDim.new((0x1cf-0x1cf),(0x5*0x2+0x6)),
StrokeThickness=(0x20-0x1e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x2cd)-0x2cd),(0x13*0xc+0x7),(0x9*0x2+0xed))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x492-0x438),(0x1892-0x17e8),(0x51*0x2+0x5d))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x41a-0x3fc),(0xd*0x8+0x6),((255+0x6b)-0x6b))),
ColorSequenceKeypoint.new((0x202-0x201),Color3.fromRGB((0x6*0x1+0x4),(0x32b-0x30d),(0x2a0-0x250)))
}),
Draggable=((1<2)),
})
_iD6:Tag({
Title=(JJD[8][13]),
Color=Color3.fromHex((JJD[8][14]))
})
if JJD[6](JJD[10][2])~=2391879504 then error(0x64d4) end
_iD6:Tag({
Title=(JJD[8][15]),
Color=Color3.fromHex((JJD[8][16]))
})
_iD6:Tag({
Title=(JJD[8][17])..os.date((JJD[8][18])),
Color=Color3.fromHex((JJD[8][19]))
})
if JJD[6](JJD[10][3])~=4174645760 then error(0xc813) end
local _pzeZ=_iD6:Tab({
Title=(JJD[8][20]),
Icon=(JJD[8][21]),
})
_pzeZ:Keybind({
Title=(JJD[8][22]),
Desc=(JJD[8][23]),
Value=(JJD[8][24]),
Callback=function(lric)
_iD6:Toggle()
end,
})
local _zyyB=_pzeZ:Section({Title=(JJD[8][25]),Opened=((1<2))})
local _uMVQ=((2<1))
local _erB8J=(0.0*1.0)
local w6Q=((0x0==0x1))
if JJD[6](JJD[10][4])~=3761743954 then error(0xa1bd) end
local cEEUa=(0.5*1.0)
if(((2474*2856+4)%32)==0x10)then end
_zyyB:Toggle({
Title=(JJD[8][26]),
Desc="",
Value=((2<1)),
Callback=function(_UrvxI)
w6Q=_UrvxI
if _UrvxI then
task.spawn(function()
local dWAHW=game:GetService((JJD[8][27])):WaitForChild((JJD[8][28]))
local vd448=dWAHW:WaitForChild((JJD[8][29]))
local en1={
(JJD[8][30])
}
while w6Q do
pcall(function()
vd448:FireServer(unpack(en1))
end)
task.wait(cEEUa)
end
end)
end
end,
})
if(((3922*3184+3)%49)==0x2e)then end
_zyyB:Toggle({
Title=(JJD[8][31]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_Yuo6)
_uMVQ=_Yuo6
if _Yuo6 then
task.spawn(function()
local sqNFB=game:GetService((JJD[8][32])):WaitForChild((JJD[8][33]))
local S17Vn=sqNFB:WaitForChild((JJD[8][34]))
local _K321={
999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999,
((2<1))
}
while _uMVQ do
pcall(function()
S17Vn:FireServer(unpack(_K321))
end)
task.wait(_erB8J)
end
end)
end
end,
})
local WeVh=_pzeZ:Section({Title=(JJD[8][35]),Opened=(((0x1+0x0)==0x1))})
local tC8Zq=game:GetService((JJD[8][36]))
if JJD[6](JJD[10][1])~=3807756203 then error(0x37c0) end
local jaZcV=tC8Zq.LocalPlayer
if(((1971*3761+2)%26)>=0x1a)then end
local F4t=workspace:WaitForChild((JJD[8][37]))
if(((3836*2064+4)%96)>=0x60)then end
local function zskUl(AXGe)
if(((504*1209+3)%43)>=0x2b)then end
local _Nb7=jaZcV.Character or jaZcV.CharacterAdded:Wait()
if JJD[6](JJD[10][2])~=2391879504 then error(0xd6d1) end
local _jdAk=_Nb7:FindFirstChild((JJD[8][38]))
if(((3661*4001+6)%78)==0x3b)then end
if not _jdAk then return end
local li3=F4t:FindFirstChild((JJD[8][39])..AXGe)
if(((867*1551+3)%20)==0xe)then end
if li3 then
_jdAk.CFrame=CFrame.new(li3.Position+Vector3.new((0xb1-0xb1),(0x72-0x6f),(0x0-0x0)))
else
mxa:Notify({
Title=(JJD[8][40]),
Content=(JJD[9])({17,1,6,1,1},{(JJD[8][41])},AXGe),
Icon=(JJD[8][42]),
Duration=(0x2*0x1+0x1),
})
end
end
if JJD[6](JJD[10][3])~=4174645760 then error(0x93cc) end
WeVh:Button({
Title=(JJD[8][43]),
Desc=(JJD[8][44]),
Callback=function()
zskUl((0x291-0x290))
end,
})
if(((3859*4080+3)%72)>=0x48)then end
WeVh:Button({
Title=(JJD[8][45]),
Desc=(JJD[8][46]),
Callback=function()
zskUl(((2+0x84)-0x84))
end,
})
WeVh:Button({
Title=(JJD[8][47]),
Desc=(JJD[8][48]),
Callback=function()
zskUl((0x165-0x162))
end,
})
WeVh:Button({
Title=(JJD[8][49]),
Desc=(JJD[8][50]),
Callback=function()
zskUl((0x2*0x2+0x0))
end,
})
WeVh:Button({
Title=(JJD[8][51]),
Desc=(JJD[8][52]),
Callback=function()
zskUl((0x3*0x1+0x2))
end,
})
if JJD[6](JJD[10][4])~=3761743954 then error(0xdd60) end
WeVh:Button({
Title=(JJD[8][53]),
Desc=(JJD[8][54]),
Callback=function()
zskUl((0xa5-0x9f))
end,
})
if JJD[6](JJD[10][1])~=3807756203 then error(0xb644) end
WeVh:Button({
Title=(JJD[8][55]),
Desc=(JJD[8][56]),
Callback=function()
zskUl(((7+0x13f)-0x13f))
end,
})
if JJD[6](JJD[10][2])~=2391879504 then error(0x20eb) end
WeVh:Button({
Title=(JJD[8][57]),
Desc=(JJD[8][58]),
Callback=function()
zskUl((0x2*0x2+0x4))
end,
})
if JJD[6](JJD[10][3])~=4174645760 then error(0x9de7) end
WeVh:Button({
Title=(JJD[8][59]),
Desc=(JJD[8][60]),
Callback=function()
zskUl(((9+0x42)-0x42))
end,
})
if(((3827*3810+2)%83)>=0x53)then end
WeVh:Button({
Title=(JJD[8][61]),
Desc=(JJD[8][62]),
Callback=function()
zskUl(((10+0x2f6)-0x2f6))
end,
})
if(((2381*2495+6)%25)==0x6)then end
WeVh:Button({
Title=(JJD[8][63]),
Desc=(JJD[8][64]),
Callback=function()
zskUl((0x2*0x5+0x1))
end,
})
if JJD[6](JJD[10][4])~=3761743954 then error(0xba67) end
WeVh:Button({
Title=(JJD[8][65]),
Desc=(JJD[8][66]),
Callback=function()
zskUl(((12+0x309)-0x309))
end,
})
WeVh:Button({
Title=(JJD[8][67]),
Desc=(JJD[8][68]),
Callback=function()
zskUl((0x3*0x4+0x1))
end,
})
WeVh:Button({
Title=(JJD[8][69]),
Desc=(JJD[8][70]),
Callback=function()
zskUl((0x2*0x7+0x0))
end,
})
WeVh:Button({
Title=(JJD[8][71]),
Desc=(JJD[8][72]),
Callback=function()
zskUl((0x8*0x1+0x7))
end,
})
