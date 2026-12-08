--[[ This file is protected by ylw ]]
local _D7S={}
_D7S[1],_D7S[2],_D7S[3]=string.byte,string.char,table.concat
_D7S[4]=(function()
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
_D7S[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_D7S[1](s,i))%0x100000000 end
return h%0x100000000
end
_D7S[5]={}
do local t="ctYXsDfRGzWqeAbV" for i=1,#t do _D7S[5][_D7S[1](t,i)]=i-1 end end
_D7S[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_D7S[2](_D7S[4](_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_D7S[2]((_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_D7S[4](_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)],(k*j)%256) o[j]=_D7S[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_D7S[2]((_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_D7S[2](_D7S[4](_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_D7S[5][_D7S[1](s,i*2-1)]*16+_D7S[5][_D7S[1](s,i*2)] o[j]=_D7S[2]((255-((e-(k+j*9)%256))%256)) end
end
return _D7S[3](o)
end
_D7S[9]=function(pFP,SG,...)
local vvf={}
local Ht=0
local xT={...}
local _niy=1
while _niy<=#pFP do
local fBm=pFP[_niy]
if fBm==13 then _niy=_niy+1 Ht=Ht+1 vvf[Ht]=SG[pFP[_niy]]
elseif fBm==5 then _niy=_niy+1 Ht=Ht+1 vvf[Ht]=xT[pFP[_niy]]
elseif fBm==11 then Ht=Ht-1 vvf[Ht]=vvf[Ht]+vvf[Ht+1]
elseif fBm==16 then Ht=Ht-1 vvf[Ht]=vvf[Ht]-vvf[Ht+1]
elseif fBm==3 then Ht=Ht-1 vvf[Ht]=vvf[Ht]*vvf[Ht+1]
elseif fBm==12 then Ht=Ht-1 vvf[Ht]=vvf[Ht]/vvf[Ht+1]
elseif fBm==1 then Ht=Ht-1 vvf[Ht]=vvf[Ht]%vvf[Ht+1]
elseif fBm==14 then Ht=Ht-1 vvf[Ht]=vvf[Ht]//vvf[Ht+1]
elseif fBm==10 then Ht=Ht-1 vvf[Ht]=vvf[Ht]^vvf[Ht+1]
elseif fBm==9 then Ht=Ht-1 vvf[Ht]=vvf[Ht]..vvf[Ht+1]
elseif fBm==18 then Ht=Ht-1 vvf[Ht]=vvf[Ht]==vvf[Ht+1]
elseif fBm==17 then Ht=Ht-1 vvf[Ht]=vvf[Ht]~=vvf[Ht+1]
elseif fBm==7 then Ht=Ht-1 vvf[Ht]=vvf[Ht]<vvf[Ht+1]
elseif fBm==19 then Ht=Ht-1 vvf[Ht]=vvf[Ht]<=vvf[Ht+1]
elseif fBm==8 then Ht=Ht-1 vvf[Ht]=vvf[Ht]>vvf[Ht+1]
elseif fBm==4 then Ht=Ht-1 vvf[Ht]=vvf[Ht]>=vvf[Ht+1]
elseif fBm==2 then vvf[Ht]=-vvf[Ht]
elseif fBm==6 then vvf[Ht]=not vvf[Ht]
elseif fBm==15 then vvf[Ht]=#vvf[Ht]
end
_niy=_niy+1
end
return vvf[Ht]
end
do
local ok3,b=pcall(function() return _D7S[1]("A",1)==65 and _D7S[2](66)=="B" and _D7S[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x304f) end
end
_D7S[10]={"01f9133682048a","fbc0335c5d0990985323aae9f3da","a9ee2ab6cf7d074536bdcd9eb","a9140e001bd0c17a8d4"}
if _D7S[6](_D7S[10][1])~=1000650296 or _D7S[6](_D7S[10][2])~=1123107462 or _D7S[6](_D7S[10][3])~=343606853 or _D7S[6](_D7S[10][4])~=2922369547 then error(0xd8a7) end
_D7S[11]=loadstring or load
local kS6b=(_D7S[11])(game:HttpGet(((_D7S[7]("tGYccetXcbVsccbeVtAVAfzfAGqqeDRqRsRGWWWczAzfGX",(0x14),2)) .. (_D7S[7]("YRAAAseVeWeXqeVqbzbVAsetzceReYWVRXqYWDzDzAzcGW",(0x14),2)) .. (_D7S[7]("YzYftqebcRVqbeVtWebsAGezebGzefqcWfWXzVDVzeGGGc",(0x14),2)))))()
if(((263*4007+1)%34)>=0x22)then end
local _CMx=kS6b:CreateWindow({
Title=((_D7S[7]("tctXsXVsbGbXVX",(0x37),6))),
Icon=((_D7S[7]("bXsDDDbf",(0xb1),3))),
Author=((_D7S[7]("tYcccfWfVGAW",(0x71),2))),
Folder=((_D7S[7]("cDXXcWtfDAAXVY",(0x3c),1))),
Background=((_D7S[7]("YeXXYbYDYXbDADAccXcccfVDVAbDWeAebXAezzqbeDAs",(0x37),4)) .. (_D7S[7]("XcXfbqbfbtAWtccWVAcfetVVbzVWWAbqAzADAAzseGec",(0x37),4)) .. (_D7S[7]("YDYXYAbstAcecVcVeqccVVbbbVbGAAAAbXbfAGAteVqe",(0x37),4)) .. (_D7S[7]("YGtbbqbebzbtAfAfADeVefeYqqqDqRWRbsAAAt",(0x37),4))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0xf*0x2+0x226),((460+0x2ec)-0x2ec)),
Transparency=(0.0+0x0),
Theme=((_D7S[7]("qzftRtfA",(0x7d),5))),
SideBarWidth=(0x33e-0x276),
ScrollBarEnabled=((1<2)),
})
local dMe=_CMx.UIElements.Main
if dMe then
local _VKO=Instance.new(((_D7S[7]("qeWAWczsGzWtWYGA",(0xda),6))))
_VKO.Name=((_D7S[7]("VVWfWYGtWYGWRzRRsbDR",(0xb0),1)))
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x80cd) end
_VKO.Thickness=(1.5+0x1-0x1)
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x991d) end
_VKO.Color=Color3.fromRGB((0x7*0x2+0x2e),(0x2db-0x245),((255+0x2a9)-0x2a9))
if(((3199*2248+4)%54)==0xa)then end
_VKO.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2380*875+5)%23)>=0x17)then end
local _Uls=Instance.new(((_D7S[7]("fzDeseszXAXXXAcqcfcq",(0xaf),2))))
if(((520*2787+1)%97)==0x30)then end
_Uls.Name=((_D7S[7]("cbXDtXtfeRVVVqeXAAWsWcWV",(0x3f),1)))
_Uls.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x50-0x50),Color3.fromRGB((0x708-0x640),(0x22*0x6+0x1f),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x8e8-0x870),(0x11d0-0x1112),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x30e)-0x30e),(0x1e*0x2+0x46),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x26c-0x258),(0x992-0x94c),(0x9*0x16+0x2))),
ColorSequenceKeypoint.new(((1+0xd0)-0xd0),Color3.fromRGB(((8+0x3d)-0x3d),(0x140-0x12c),(0x23*0x1+0x19)))
})
if(((2208*1675+4)%93)==0x46)then end
_Uls.Enabled=((0x0==0x0))
_Uls.Offset=Vector2.new((0x24-0x24),(0x2c2-0x2c2))
_VKO.Parent=dMe
if _D7S[6](_D7S[10][3])~=343606853 then error(0x3ba6) end
_Uls.Parent=_VKO
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x4c9d) end
task.spawn(function()
local _D8pz=(0x1e0-0x1b8)
while dMe and dMe.Parent do
task.wait((0.01*1.0))
_Uls.Rotation=(_Uls.Rotation+_D8pz*(0.1+0x0))%((360+0x2d4)-0x2d4)
end
end)
end
_CMx:EditOpenButton({
Title=((_D7S[7]("qcbztcebWGGYWb",(0x6a),3))),
Icon="",
CornerRadius=UDim.new((0xd9-0xd9),((16+0x2ac)-0x2ac)),
StrokeThickness=(0x8-0x6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x288-0x288),Color3.fromRGB((0x16*0x9+0x2),(0x67*0x2+0x1d),(0x5b*0x2+0x49))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x187)-0x187),(0x7*0x18+0x2),(0x354-0x255))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x4*0x7+0x2),(0x18*0x4+0xe),((255+0x2f8)-0x2f8))),
ColorSequenceKeypoint.new((0x3-0x2),Color3.fromRGB((0x9*0x1+0x1),(0xd*0x2+0x4),(0x280-0x230)))
}),
Draggable=((1<2)),
})
if(((101*254+6)%12)==0x8)then end
_CMx:Tag({
Title=((_D7S[7]("tDRYfftssVWc",(0xf8),5)) .. (_D7S[7]("tfDYDbtzDtqs",(0xf8),5)) .. (_D7S[7]("tDsbsttqRtWq",(0xf8),5))),
Color=Color3.fromHex(((_D7S[7]("cccWVYVebsbbes",(0x9a),2))))
})
if(((2384*3720+2)%56)>=0x38)then end
_CMx:Tag({
Title=((_D7S[7]("zqszVbVqVXbX",(0x4a),6)) .. (_D7S[7]("zqAtqXGcARzX",(0x4a),6)) .. (_D7S[7]("AGqfRVARzX",(0x4a),6))),
Color=Color3.fromHex(((_D7S[7]("YqszssXVXWtVtW",(0xf3),4))))
})
_CMx:Tag({
Title=((_D7S[7]("YtVbRqGVXsDbRstefefRcYsqtGbR",(0xc4),6)))..os.date(((_D7S[7]("sbGsRXYWfzDGYXsb",(0x6b),6)))),
Color=Color3.fromHex(((_D7S[7]("bcVeAGssYRqqYb",(0x1c),3))))
})
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x39b6) end
local RQM=game:GetService(((_D7S[7]("VWVYVfAzbGAsbR",(0x2f),6))))
if(((1861*3225+5)%85)==0x44)then end
local Xcf=game:GetService(((_D7S[7]("fWXsYbYzYYzV",(0xba),3)) .. (_D7S[7]("tqzRWbRGXXWe",(0xba),3)) .. (_D7S[7]("VszbXGDXse",(0xba),3))))
if(((1476*1565+4)%62)>=0x3e)then end
local _gNH=game:GetService(((_D7S[7]("fsDqDYDWDfsRsRXAtb",(0xc0),2))))
local _mkik=game:GetService(((_D7S[7]("qtzVGbGqzVWRzYGGGqfzfcfX",(0x71),5))))
local MG84X=game:GetService(((_D7S[7]("RefVtbAcetsXRtzDVDVs",(0xd1),3))))
local N5PA=game:GetService(((_D7S[7]("cWcWVbcYbVbRbYqb",(0x6b),2))))
if(((384*410+1)%62)==0x12)then end
local lZdY=game:GetService(((_D7S[7]("tDXbXVtDXAbVVbbb",(0x33),1)) .. (_D7S[7]("XstbXVtDcYbGbAVb",(0x33),1))))
if(((157*2470+5)%65)==0xe)then end
local ZKtTA=RQM.LocalPlayer
if(((3062*507+2)%25)>=0x19)then end
local WtGG=require(Xcf:WaitForChild(((_D7S[7]("zzzczGzc",(0xec),6)))))
local _fUA=WtGG.load(((_D7S[7]("qsGXGWzbzYzW",(0x72),5))))
if(((2779*2074+2)%72)==0x16)then end
local cZ8h=WtGG.load(((_D7S[7]("GAeAfGRcfYfR",(0xfc),5))))
local u05=require(Xcf.devv.shared.Helpers.string.GUID)
local _Cvk=_CMx:Tab({Title=((_D7S[7]("fRbVReVsGctADffXbWcsXXqq",(0xe5),3))),Icon=((_D7S[7]("sXDsXbXc",(0x21),1)))})
local _zPXqt=_CMx:Tab({Title=((_D7S[7]("YqsbDettGfqDVbWYWWWWeebt",(0xc0),1))),Icon=((_D7S[7]("GfGVzsGefDRR",(0x79),5)))})
local _MO8=_CMx:Tab({Title=((_D7S[7]("qseRbXfYYYcqsAYeRbXRDGDR",(0x50),1))),Icon=((_D7S[7]("fqRDfR",(0x7),5)))})
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x715f) end
local AYv=_CMx:Tab({Title=((_D7S[7]("bRebseefYceAVsetcWzDDYzq",(0x15),3))),Icon=((_D7S[7]("tRcGzAWVVRzDYzcWzVtcXD",(0x73),3)))})
local _bSig=_CMx:Tab({Title=((_D7S[7]("zqqssDRfGtYqRqsGtXfADYVRYWstAW",(0xb9),6))),Icon=((_D7S[7]("fWsfDRYWYVXecA",(0xd),1)))})
local aiYw2=_CMx:Tab({Title=((_D7S[7]("qWDVcGXtVtDYbfRqzeAVReYfecAsfc",(0x1e),3))),Icon=((_D7S[7]("sbsRXsXe",(0x22),4)))})
local _RWq9V=_CMx:Tab({Title=((_D7S[7]("DGGztqDqfRcXYVsAbRYWttez",(0xaa),6))),Icon=((_D7S[7]("RfRGRYfsfD",(0xee),2)))})
local bO5=_CMx:Tab({Title=((_D7S[7]("sVcsfDXqDVfAteGeGeeGWbGR",(0x9e),1))),Icon=((_D7S[7]("YVYDXtYXYWXtYRXVXfXY",(0x1f),5)))})
local YjWB=_CMx:Tab({Title=((_D7S[7]("XffeDYbczGqReWqYVGqfbVVq",(0xd1),1))),Icon=((_D7S[7]("tWtWtb",(0x78),6)))})
_Cvk:Section({Title=((_D7S[7]("GVAXcRffXeYtDtRWstXssbfsbqzzWV",(0x5a),1))),Icon=((_D7S[7]("YXYWcD",(0x39),1)))})
if _D7S[6](_D7S[10][3])~=343606853 then error(0xf669) end
local _qEHvq={antifog=((0x0==0x0))}
if(((3288*837+2)%21)==0x13)then end
local _VI8j,_kRiKB,_en5xE=nil,nil,nil
local function yuXBU(iDvgg)
if(((3636*2397+2)%27)>=0x1b)then end
_qEHvq.antifog=iDvgg
if(((2016*2502+3)%68)==0x4)then end
local _gmiAQ=N5PA:FindFirstChildOfClass(((_D7S[7]("WzzXzRGqRWfbfzfYDYRe",(0xb5),6))))
if iDvgg then
if not _gmiAQ then return end
if _VI8j then _VI8j:Disconnect()end
_kRiKB,_en5xE=_gmiAQ,_gmiAQ.Density
_gmiAQ.Density=(0x21f-0x21f)
if(((931*1848+3)%67)>=0x43)then end
_VI8j=_gmiAQ:GetPropertyChangedSignal(((_D7S[7]("WtqAetetqYqGqG",(0x9e),4)))):Connect(function()
if _gmiAQ.Density>(0x1b9-0x1b9)then _gmiAQ.Density=(0x28b-0x28b)end
end)
else
if(((2333*3773+6)%69)==0x18)then end
if _VI8j then _VI8j:Disconnect();_VI8j=nil end
if _kRiKB and _kRiKB.Parent then
_kRiKB.Density=_en5xE or(0x296-0x296)
end
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x5aff) end
_kRiKB=nil
end
end
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x2bf8) end
_Cvk:Toggle({
Title=((_D7S[7]("VzczcGftRqYsDYfXcz",(0xea),6)) .. (_D7S[7]("cGetqcAcbczqGRGs",(0xea),6))),
Value=((not(0x1==0x0))),
Callback=function(_v4o)
yuXBU(_v4o)
end
})
if(((91*296+2)%27)==0xc)then end
yuXBU(((not(0x1==0x0))))
local sFge=nil
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x71e0) end
_Cvk:Toggle({
Title=((_D7S[7]("szXtVWszXfAb",(0xbf),6)) .. (_D7S[7]("GqRDRszcWGWR",(0xbf),6)) .. (_D7S[7]("GqRVRzRRfRDs",(0xbf),6)) .. (_D7S[7]("qcDRDX",(0xbf),6))),
Description=((_D7S[7]("GbbfAGzXbXAYzGctcsfY",(0x34),5)) .. (_D7S[7]("AtAszRAGeAzXARtRffYG",(0x34),5)) .. (_D7S[7]("ezGGVzeXzcAtAYfVXVcW",(0x34),5)) .. (_D7S[7]("GbbtAbzeVseRzzXetzfc",(0x34),5)) .. (_D7S[7]("VRbRzseVetzYeYtV",(0x34),5))),
Value=((0x0==0x1)),
Callback=function(mNdg)
if sFge then task.cancel(sFge);invisThread=nil end
if mNdg then
sFge=task.spawn(function()
local _aeTlM=RQM.LocalPlayer
local uPzw=_aeTlM.Character or _aeTlM.CharacterAdded:Wait()
uPzw.Archivable=(((2-1)==0x1))
local qHOG=uPzw:Clone()
local _HRv2r=Instance.new(((_D7S[7]("fRfcfGRc",(0xb8),6))))
_HRv2r.Anchored=(((2-1)==0x1))
_HRv2r.Size=Vector3.new((0x258-0x190),((1+0x1c3)-0x1c3),(0xd48-0xc80))
_HRv2r.CFrame=CFrame.new(((0+0x170)-0x170),-(0x8*0x3e+0x4),(0x0-0x0))
_HRv2r.CanCollide=(((0x1+0x0)==0x1))
_HRv2r.Parent=workspace
qHOG.Parent=workspace
qHOG.HumanoidRootPart.CFrame=_HRv2r.CFrame*CFrame.new((0x2b6-0x2b6),(0x4*0x1+0x1),(0x23-0x23))
for zHB,_tGX in pairs(uPzw:GetChildren())do
if _tGX:IsA(((_D7S[7]("fAsqsssqstfXDcssDcsesq",(0x8f),5))))then
local eDt=_tGX:Clone()
eDt.Disabled=(((0x1+0x0)==0x1))
eDt.Parent=qHOG
end
end
for AybeF,sTA in pairs(qHOG:GetDescendants())do
if sTA:IsA(((_D7S[7]("ezeYeWAYqszAWfqe",(0xf6),6))))then sTA.Transparency=(0.7*1.0)end
end
local function _ulSFX()
local B5C3=uPzw.HumanoidRootPart.CFrame
uPzw.HumanoidRootPart.CFrame=qHOG.HumanoidRootPart.CFrame
qHOG.HumanoidRootPart.CFrame=B5C3
uPzw.Humanoid:UnequipTools()
_aeTlM.Character=qHOG
workspace.CurrentCamera.CameraSubject=qHOG.Humanoid
uPzw.HumanoidRootPart.Anchored=((not(0x1==0x0)))
for tBSJq,_qCC2y in pairs(qHOG:GetChildren())do
if _qCC2y:IsA(((_D7S[7]("eYqRWzWqzDRbzcRbRzRbDs",(0x1),2))))then _qCC2y.Disabled=(((0x1-0x1)==0x2))end
end
end
uPzw.Humanoid.Died:Connect(function()
if _HRv2r then _HRv2r:Destroy()end
if qHOG then qHOG:Destroy()end
_aeTlM.Character=uPzw
end)
_ulSFX()
MG84X.RenderStepped:Connect(function()
if uPzw and uPzw:FindFirstChild(((_D7S[7]("VzVRVfbbAWAVbcWe",(0x5d),2)) .. (_D7S[7]("czccbGAcbAbtAWqf",(0x5d),2))))and _HRv2r then
uPzw.HumanoidRootPart.CFrame=_HRv2r.CFrame*CFrame.new((0x21c-0x21c),(0x2*0x2+0x1),(0xc4-0xc4))
end
end)
end)
else
local _F7jFA=ZKtTA.Character
if _F7jFA then _F7jFA:BreakJoints()end
end
end
})
_Cvk:Section({Title=((_D7S[7]("teARbfcqWqesVVeceqbVecWe",(0xc6),4))),Icon=((_D7S[7]("bqAteVeG",(0x2d),6)))})
if(((4024*4028+3)%48)==0x2a)then end
local _JCF=(((0x1-0x1)==0x2))
if _D7S[6](_D7S[10][3])~=343606853 then error(0x1994) end
local M7E=(3.5+0x0)
_Cvk:Toggle({
Title=((_D7S[7]("AqfsfYGbYqXzRzAWAR",(0x7c),2)) .. (_D7S[7]("bstVtzcRVfqGbtAbWq",(0x7c),2))),
Value=((2<1)),
Callback=function(_Rk99)
_JCF=_Rk99
if _Rk99 then
task.spawn(function()
while _JCF do
if ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("fXGqRbfARDRtffDe",(0xe0),4))))then
local lgIUS=ZKtTA.Character.Humanoid
local K3N=ZKtTA.Character:FindFirstChild(((_D7S[7]("stfXsbDtDXYDXbcc",(0xfc),1)) .. (_D7S[7]("DqRzsessfAYqYDtc",(0xfc),1))))
if lgIUS.MoveDirection.Magnitude>(0x144-0x144)and K3N then
K3N.CFrame=K3N.CFrame+lgIUS.MoveDirection*M7E
end
end
MG84X.Heartbeat:Wait()
end
end)
end
end
})
_Cvk:Slider({
Title=((_D7S[7]("fRsWtfDXfzVRYRtzAAXctYeYDtss",(0x90),6))),
Value={Min=(0.1+0x0),Max=(0x328-0x31e),Default=(3.5+0x1-0x1)},
Step=(0.1+0x0),
Callback=function(l25fk)M7E=l25fk end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x6629) end
local BmY
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xf3b4) end
_Cvk:Toggle({
Title=((_D7S[7]("WzYceXbYcqcGtDtYWXqbRA",(0x13),3)) .. (_D7S[7]("sXqAGGGqGRtRWqYGqqYsVq",(0x13),3))),
Value=((2<1)),
Callback=function(wBbaD)
if wBbaD then
BmY=MG84X.Heartbeat:Connect(function()workspace.CurrentCamera.FieldOfView=(0xca8-0xc30)end)
else
if BmY then BmY:Disconnect()end
workspace.CurrentCamera.FieldOfView=(0x992-0x94c)
end
end
})
local jEg=((0x0==0x1))
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x3fd4) end
lZdY.JumpRequest:Connect(function()
if jEg and ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("eDbVeWADWVWtqYGe",(0x80),1))))then
ZKtTA.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
_Cvk:Toggle({
Title=((_D7S[7]("ADWtzzADWfAYWA",(0x98),5)) .. (_D7S[7]("GsGDAtGqqefYfA",(0x98),5)) .. (_D7S[7]("RWDGDVDDDtYqXt",(0x98),5)) .. (_D7S[7]("DftfRXszDYXYfe",(0x98),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Qkn)
jEg=Qkn
end
})
if _D7S[6](_D7S[10][3])~=343606853 then error(0xbae3) end
_Cvk:Slider({
Title=((_D7S[7]("ReDVYqfVDXcefzYeVYtbttAR",(0xb7),6))),
Value={Min=(0xb*0x4+0x6),Max=(0x25*0x8+0x4),Default=(0x44c-0x41a)},
Callback=function(QzIGw)
if ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("cYccVVVRbXbGbzqD",(0x66),2))))then
ZKtTA.Character.Humanoid.UseJumpPower=(((2-1)==0x1))
ZKtTA.Character.Humanoid.JumpPower=QzIGw
end
end
})
_Cvk:Slider({
Title=((_D7S[7]("qVVeVGDVRcXRXcbcfYAstfzt",(0xf),3))),
Value={Min=(0xd8-0xd7),Max=((30+0x1b3)-0x1b3),Default=((1+0x211)-0x211)},
Callback=function(_wnPvo)ZKtTA:SetAttribute(((_D7S[7]("XWXYYYtAtRVqtGcGcGccVbVDVA",(0x34),4))),_wnPvo)end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0xfdc1) end
_Cvk:Slider({
Title=((_D7S[7]("AcsbVcWqDftGRcVbRcXztf",(0x68),3)) .. (_D7S[7]("RWcXtbYcYzffVqYcWbVY",(0x68),3))),
Value={Min=((0+0x2a8)-0x2a8),Max=((20+0x34b)-0x34b),Default=(0x0-0x0)},
Callback=function(FXMwx)ZKtTA:SetAttribute(((_D7S[7]("tctAtWXqcbVXbW",(0xb7),5)) .. (_D7S[7]("cYccYstVtXVXbW",(0xb7),5)) .. (_D7S[7]("cDtActtXczVz",(0xb7),5))),FXMwx)end
})
_Cvk:Section({Title=((_D7S[7]("AteVcbebqzVRGVzYbYzARfeA",(0xdf),2))),Icon=((_D7S[7]("RtRRDD",(0xc7),6)))})
local BLT=(((0x1-0x1)==0x2))
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x3a7d) end
local _M3rtv=(0x5a0*0x2+0x1bd0)
_Cvk:Input({
Title=((_D7S[7]("eWsXfbetfGDfqzWYRbYXDWef",(0xb8),3))),
Value=((_D7S[7]("eXcXsXGXAX",(0xc0),3))),
Placeholder=((_D7S[7]("AtGYWeWRecbAWAAqbtqtVWeA",(0x9b),5))),
Callback=function(edmNr)_M3rtv=tonumber(edmNr)or(0xd13*0x2+0xcea)end
})
_Cvk:Toggle({
Title=((_D7S[7]("tRsXGeVeqf",(0xe5),1)) .. (_D7S[7]("DAtGWbWzeV",(0xe5),1)) .. (_D7S[7]("DtftYeXtfc",(0xe5),1)) .. (_D7S[7]("zbzffYRbcV",(0xe5),1))),
Value=((not(0x0==0x0))),
Callback=function(_wdlf)
BLT=_wdlf
if _wdlf then
task.spawn(function()
while BLT do
local XGzz=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("WcGcfVfb",(0xdb),1)) .. (_D7S[7]("GfzWfqfq",(0xdb),1)) .. (_D7S[7]("qWzWfARq",(0xdb),1)) .. (_D7S[7]("qGzsRcRq",(0xdb),1))))
if XGzz then
local Pok=XGzz.Velocity
XGzz.Velocity=Pok*_M3rtv+Vector3.new((0x241-0x241),_M3rtv,(0x29c-0x29c))
MG84X.RenderStepped:Wait()
XGzz.Velocity=Pok
MG84X.Stepped:Wait()
XGzz.Velocity=Pok+Vector3.new(((0+0x46)-0x46),(0.1+0x0),(0x3d-0x3d))
end
MG84X.Heartbeat:Wait()
end
end)
end
end
})
_zPXqt:Section({Title=((_D7S[7]("teqbzVVAWcWAWRbAeYGeeWXz",(0xe7),1))),Icon=((_D7S[7]("WYWYWtztRARsfVfXfz",(0xc4),6)))})
if(((3735*1557+6)%38)==0x20)then end
_zPXqt:Toggle({
Title=((_D7S[7]("cGWYecVfzfWV",(0xdb),4)) .. (_D7S[7]("cRqqeWVfWzzf",(0xdb),4)) .. (_D7S[7]("cGAGqeVzeWGA",(0xdb),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(o52Ic)
local Ws9mP=o52Ic
if Ws9mP then
task.spawn(function()
while Ws9mP do
local _hxY=cZ8h.inventory.getEquippedItem()
local HxOxr=_hxY and _hxY.name
local zGY={}
for _IbqUP,_UVViU in pairs(RQM:GetPlayers())do
if _UVViU~=ZKtTA and ZKtTA:IsFriendsWith(_UVViU.UserId)then table.insert(zGY,_UVViU.UserId)end
end
for _nmY4,YbJZH in pairs(_gNH.Game.Vehicles:GetChildren())do
if YbJZH.PrimaryPart then
local hja=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("RWsWYtXG",(0x25),1)) .. (_D7S[7]("DeDcYDXA",(0x25),1)) .. (_D7S[7]("fcDcYXYA",(0x25),1)) .. (_D7S[7]("fYDbXbYA",(0x25),1))))
if hja then
local _Nxs3=(hja.Position-YbJZH.PrimaryPart.Position).magnitude
local yp9EU=YbJZH:GetAttribute(((_D7S[7]("cbtXczcVtV",(0x2f),5))))
local _ibemG=((2<1))
for FmxBN,jEy in pairs(zGY)do if yp9EU==jEy then _ibemG=((0x0==0x0))end end
if HxOxr==((_D7S[7]("stfXRbfsfc",(0x82),5)))and _Nxs3<=(0x6d6-0x6a4)and yp9EU~=ZKtTA.UserId and not _ibemG then
local EWpZ=YbJZH:FindFirstChild(((_D7S[7]("VfbtVbVb",(0xd7),5))))
local jty0=EWpZ and EWpZ.Value
if jty0 then _fUA.FireServer(((_D7S[7]("YeYbsftWtztYVfbAtRbWbtAteVqb",(0x23),6))),((_D7S[7]("GtzVzDfzfcfWfe",(0xfa),5))),{meleeType=((_D7S[7]("sestsqsVsGDADfDtDGsesWYeYfYc",(0x8f),5))),guid=jty0})end
end
end
end
end
task.wait((0.5+0x0))
end
end)
end
end
})
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x908e) end
local u1FL8,_trCK,jIIbc,xyO8h=((0x0==0x1)),((0x0==0x1)),(((0x1-0x1)==0x2)),((not(0x0==0x0)))
local function jio()
for sGuO6,u51Qn in next,cZ8h.inventory.items do
if u51Qn.name==((_D7S[7]("bYcXGsqsVD",(0x91),3)))then _fUA.FireServer(((_D7S[7]("AVbfbDAsAf",(0x81),4))),u51Qn.guid);break end
end
end
local function n5wQK()
local KftU=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("fRfDfsDesGsAsbtW",(0xcb),2)) .. (_D7S[7]("RRfbDfXbDqsVsGYs",(0xcb),2))))
if _D7S[6](_D7S[10][3])~=343606853 then error(0x3e6b) end
if not KftU then return end
if(((1301*637+2)%43)>=0x2b)then end
for pda,lgDQ in ipairs(RQM:GetPlayers())do
if lgDQ~=ZKtTA and lgDQ.Character and lgDQ.Character:FindFirstChild(((_D7S[7]("cfzWAVsc",(0xc4),3)) .. (_D7S[7]("DfAWRbYY",(0xc4),3)) .. (_D7S[7]("DRqWRbbt",(0xc4),3)) .. (_D7S[7]("DRfqzbet",(0xc4),3))))then
local _owu=(KftU.Position-lgDQ.Character.HumanoidRootPart.Position).Magnitude
if _owu<=(0xc*0x2+0xb)then
_fUA.FireServer(((_D7S[7]("VfVGtcbsbXAeecqRbtqsWqzqzzGG",(0xed),6))),((_D7S[7]("XRXGcctRtbVW",(0x3a),1))),{meleeType=((_D7S[7]("cGVqbWteGAAVRbttDczXDYGDAstR",(0xc1),3))),hitPlayerId=lgDQ.UserId})
end
end
end
end
if _D7S[6](_D7S[10][4])~=2922369547 then error(0xe018) end
local function UtIh()
local ZMp4i=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("bfDbRfAbbRAe",(0x58),3)) .. (_D7S[7]("DRsbzfYAVfeb",(0x58),3)) .. (_D7S[7]("YRYVWfDA",(0x58),3))))
if(((48*1918+1)%73)>=0x49)then end
if not ZMp4i then return end
if(((462*1622+4)%24)==0x4)then end
for YPVqa,v0sG in ipairs(RQM:GetPlayers())do
if v0sG~=ZKtTA and v0sG.Character and v0sG.Character:FindFirstChild(((_D7S[7]("cbGsAqsY",(0xc6),3)) .. (_D7S[7]("DbesRWYc",(0xc6),3)) .. (_D7S[7]("DVWsRWbX",(0xc6),3)) .. (_D7S[7]("DVRDzWeX",(0xc6),3))))then
local FANG=v0sG.Character:FindFirstChild(((_D7S[7]("AAAqAWAYqbeXeszc",(0x41),2))))
local _D2W=(ZMp4i.Position-v0sG.Character.HumanoidRootPart.Position).Magnitude
if FANG and FANG.Health<(0x4*0x2+0xc)and _D2W<=(0x1c6-0x19e)then
_fUA.FireServer(((_D7S[7]("bzADAfeGesqb",(0x1c),6))),v0sG)
end
end
end
end
local function rWnI()
local _HiDal=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("bYYtWARz",(0xfd),3)) .. (_D7S[7]("qYftcetq",(0xfd),3)) .. (_D7S[7]("qXctceAG",(0xfd),3)) .. (_D7S[7]("qXAcbeVG",(0xfd),3))))
if(((932*3491+1)%63)==0x1b)then end
if not _HiDal then return end
for _i3Va,_lV2xR in ipairs(RQM:GetPlayers())do
if _lV2xR~=ZKtTA and _lV2xR.Character and _lV2xR.Character:FindFirstChild(((_D7S[7]("ctXzYYXX",(0x23),5)) .. (_D7S[7]("YRYXYfXf",(0x23),5)) .. (_D7S[7]("tqYXYcYf",(0x23),5)) .. (_D7S[7]("tzYAXAYf",(0x23),5))))then
local E4i=_lV2xR.Character:FindFirstChild(((_D7S[7]("zGzfzDGARzRbRVsq",(0xfc),2))))
local _oSP=(_HiDal.Position-_lV2xR.Character.HumanoidRootPart.Position).Magnitude
if E4i and E4i.Health<((20+0x115)-0x115)and _oSP<=(0x25*0x1+0x3)then
_fUA.FireServer(((_D7S[7]("qRqbARGbXfsAGfbbRRAb",(0xa8),3))),_lV2xR)
end
end
end
end
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xbb05) end
MG84X.Heartbeat:Connect(function()
if u1FL8 then pcall(n5wQK)end
if _trCK then pcall(UtIh)end
if jIIbc then pcall(rWnI)end
if xyO8h then pcall(jio)end
end)
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x17c5) end
_zPXqt:Toggle({Title=((_D7S[7]("DXXzfqYtsA",(0xdc),5)) .. (_D7S[7]("tXDffYstYY",(0xdc),5)) .. (_D7S[7]("tVXzYRsVRs",(0xdc),5)) .. (_D7S[7]("DbtWRD",(0xdc),5))),Value=((0x0==0x1)),Callback=function(a0uc)xyO8h=a0uc end})
_zPXqt:Toggle({Title=((_D7S[7]("sqfGctDbXGbf",(0xc4),6)) .. (_D7S[7]("sWfYccDDDcbR",(0xc4),6)) .. (_D7S[7]("tXRcYVVWRWWe",(0xc4),6)) .. (_D7S[7]("tXDbscVRYYst",(0xc4),6)) .. (_D7S[7]("GtDDYV",(0xc4),6))),Value=((2<1)),Callback=function(_jFsN)u1FL8=_jFsN end})
_zPXqt:Toggle({Title=((_D7S[7]("ezfXGtqRDRRcWqRffYzefR",(0x1a),4)) .. (_D7S[7]("RcVeXYqRRtseWGssfett",(0x1a),4))),Value=((not(0x0==0x0))),Callback=function(KVHH)_trCK=KVHH end})
if(((3474*297+4)%94)>=0x5e)then end
_zPXqt:Toggle({Title=((_D7S[7]("GtVtYzRDtRcYDtsbsYXqfs",(0x5c),1)) .. (_D7S[7]("VVDfAGRftsXtDXRbfqGX",(0x5c),1))),Value=(((1+1)==0x1)),Callback=function(mySi)jIIbc=mySi end})
if _D7S[6](_D7S[10][3])~=343606853 then error(0x8f81) end
_zPXqt:Section({Title=((_D7S[7]("XqRAfzbfqAGDeXWVVfqRAseV",(0xcf),1))),Icon=((_D7S[7]("tqtecbcqcXcR",(0x8d),2)))})
local T6w=((2<1))
_zPXqt:Toggle({
Title=((_D7S[7]("zbWftccsqc",(0x3e),3)) .. (_D7S[7]("WGcXYccYqs",(0x3e),3)) .. (_D7S[7]("WAXXbsDRqR",(0x3e),3)) .. (_D7S[7]("Gcffqc",(0x3e),3))),
Value=((2<1)),
Callback=function(_Sxdu2)
T6w=_Sxdu2
if _Sxdu2 then
task.spawn(function()
while T6w do
pcall(function()
local ZS1j=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("XXYDtfcbtYVAbetc",(0x50),6))))
if ZS1j and ZS1j.Health>(0x5*0x7+0x0)then
local LAIxd=(((1+1)==0x1))
for nwqIf,nzQ9r in next,cZ8h.inventory.items do
if nzQ9r.name==((_D7S[7]("bXAqefqcRXecWAWDWcRe",(0x29),2)))then
LAIxd=((0x0==0x0))
local mllnb=ZKtTA:GetAttribute(((_D7S[7]("WVDffbVRVb",(0xe8),3))))
if not mllnb or mllnb<=(0x315-0x315)then
_fUA.FireServer(((_D7S[7]("GAzbAttXAs",(0x82),3))),nzQ9r.guid)
_fUA.FireServer(((_D7S[7]("GVRsRtfYstDDXqYccVcbtbbDVX",(0xed),1))),nzQ9r.guid)
_fUA.FireServer(((_D7S[7]("VVbAVcbAbVAzqGAbeWeA",(0x6e),4))),nzQ9r.guid)
end
break
end
end
if not LAIxd then _fUA.InvokeServer(((_D7S[7]("GzGtRffWRtDzsYtXYDYVcztVbDbYVq",(0xdb),1))),((_D7S[7]("YbsfXVXqsYbztWYsYAYz",(0x19),4))))end
end
end)
task.wait(((1+0x36e)-0x36e))
end
end)
end
end
})
if(((1610*3627+6)%74)==0x3f)then end
local CIbdA=((2<1))
_zPXqt:Toggle({
Title=((_D7S[7]("tARVDttqGqWebtGYqzVzGbqsVezzWG",(0xf9),5))),
Value=(((1+1)==0x1)),
Callback=function(_roKr)
CIbdA=_roKr
if _roKr then
task.spawn(function()
while CIbdA do
pcall(function()
local a9ir=ZKtTA.Character
if a9ir and not a9ir:FindFirstChild(((_D7S[7]("sRsztAseYRYDfzRWfVtcVR",(0x73),3))))then
_fUA.InvokeServer(((_D7S[7]("bcVcVXbVbcbcbRefbebbVeeWesAqeb",(0x3f),5))),((_D7S[7]("bDAVAcAAAeeDzVGVWsqqWc",(0xd5),5))))
for o62YR,_oYl in next,cZ8h.inventory.items do
if _oYl.name==((_D7S[7]("bsAXAebRcqWzqsWDWsGVWA",(0xed),6)))then
_fUA.FireServer(((_D7S[7]("XYXzXGYRYz",(0x2e),4))),_oYl.guid)
_fUA.FireServer(((_D7S[7]("bcVVVeAYbbeRAWeR",(0xca),5))),_oYl.guid)
break
end
end
end
end)
task.wait((0x2e0-0x2df))
end
end)
end
end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x2392) end
local qxb=(((1+1)==0x1))
_zPXqt:Toggle({
Title=((_D7S[7]("ARYqbzqVtz",(0x2a),2)) .. (_D7S[7]("XDbsAWtAAz",(0x2a),2)) .. (_D7S[7]("XsfbDVqGAY",(0x2a),2)) .. (_D7S[7]("VXVbYsbVbe",(0x2a),2)) .. (_D7S[7]("DW",(0x2a),2))),
Value=((2<1)),
Callback=function(_Qx5E)
qxb=_Qx5E
if _Qx5E then
task.spawn(function()
while qxb do
pcall(function()
local FmC=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("RqsXDsDADtYAYeYe",(0x98),5))))
if FmC and FmC.Health>=(0x96-0x91)and FmC.Health<FmC.MaxHealth then
_fUA.InvokeServer(((_D7S[7]("DfDAssssXGscXetcYAYYtGczttcWVc",(0x88),2))),((_D7S[7]("AcbWVYbXAqAeAD",(0x6d),4))))
for gSu,DfbF in next,cZ8h.inventory.items do
if DfbF.name==((_D7S[7]("bDAWAReqqGqeAY",(0xc),6)))then
_fUA.FireServer(((_D7S[7]("AVAAeGeXef",(0x23),6))),DfbF.guid)
_fUA.FireServer(((_D7S[7]("bfbDVeAVVceeAfAAefeVAXAGAY",(0xc8),5))),DfbF.guid)
_fUA.FireServer(((_D7S[7]("bDetAeAtqAqAWeGfzWft",(0x8a),1))),DfbF.guid)
break
end
end
end
end)
task.wait((0x1a-0x19))
end
end)
end
end
})
_MO8:Section({Title=((_D7S[7]("VWGAqzAeVs",(0x6),1)) .. (_D7S[7]("GfeDGcWWWY",(0x6),1)) .. (_D7S[7]("WVzzeDzsVz",(0x6),1)) .. (_D7S[7]("VszAGX",(0x6),1))),Icon=((_D7S[7]("GXGfRfRYDbDDDqss",(0xaf),6)))})
if(((782*1090+1)%27)==0xd)then end
local RCu=((_D7S[7]("GAWRqYGA",(0xb8),1)) .. (_D7S[7]("WqqAqfGG",(0xb8),1)) .. (_D7S[7]("zRqAqczG",(0xb8),1)) .. (_D7S[7]("zDqXWAzG",(0xb8),1)))
local _ROuV=(((0x1-0x1)==0x2))
local _Pgf=((_D7S[7]("WbWGWfRVGc",(0xb9),6)))
if(((713*3888+4)%68)>=0x44)then end
local epR8V=(0x5*0x2+0x46)
local r3NKM=((_D7S[7]("WcqtqXWD",(0x5f),5)))
_MO8:Dropdown({
Title=((_D7S[7]("effAzsqfGDRDWestftzGfeXR",(0x1a),4))),
Values={((_D7S[7]("fRDADWXf",(0xe7),2))),((_D7S[7]("AqbXVsVA",(0x48),5)) .. (_D7S[7]("VAVzVcVG",(0x48),5)) .. (_D7S[7]("etVzVfbG",(0x48),5)) .. (_D7S[7]("eXVRbqbG",(0x48),5))),((_D7S[7]("zAqXWbzbWfGXzzzRzXGW",(0xb3),4)))},
Value=((_D7S[7]("WGWcWsGVRbWY",(0xe2),6)) .. (_D7S[7]("WXzVzfWWGVGt",(0xe2),6)) .. (_D7S[7]("ztGWzYzW",(0xe2),6))),
Callback=function(_YQaG3)RCu=_YQaG3 end
})
_MO8:Dropdown({
Title=((_D7S[7]("tqRVGDVVWAzWWfbcVeGYbAYz",(0xe5),1))),
Values={((_D7S[7]("ARbGzAGzVA",(0x89),1))),((_D7S[7]("AfqAetzV",(0xe4),6))),((_D7S[7]("GzqGqb",(0xce),1))),((_D7S[7]("cecRcYAsAe",(0x15),6))),((_D7S[7]("DqXVXt",(0xf0),4))),((_D7S[7]("GGGfzqfbfzXAfAsYYW",(0xcf),1))),((_D7S[7]("tGcGfe",(0xa9),5))),((_D7S[7]("qsGzGeGYAXqW",(0x72),5))),((_D7S[7]("esetezGXfXXV",(0x2b),3))),((_D7S[7]("DXsWfq",(0x5),1)))},
Value=((_D7S[7]("ffDesbfDDs",(0xc),2))),
Callback=function(_McY7p)_Pgf=_McY7p end
})
_MO8:Slider({
Title=((_D7S[7]("RXsGcYcVsqcsDVsfefszcDeG",(0xa6),3))),
Value={Min=(0x181-0x180),Max=(0x3e8-0x1f4),Default=((80+0x247)-0x247)},
Callback=function(_ho3)epR8V=_ho3 end
})
local function rbh(y6hM9)
if y6hM9.Character then
for _afg2,T6aM in pairs(y6hM9.Character:GetDescendants())do
if T6aM:IsA(((_D7S[7]("tAcecWVAtRbVbGAceWbW",(0x28),6))))or T6aM.Name:lower():match(((_D7S[7]("XYYttVtYcWVf",(0x61),6))))then return((1<2))end
end
end
return(((0x1-0x1)==0x2))
end
if(((3107*26+1)%92)==0x59)then end
local function cNaW7(z0CPj,URKt,_USlvM,_A9JGY)
for hely=((1+0x56)-0x56),(0x2*0x2+0x2)do
if not _ROuV then break end
local RhYad={u05()}
_fUA.FireServer(((_D7S[7]("tcVYAWbsAzeWqbqtqXzA",(0x7),6)) .. (_D7S[7]("bAVYbYAeeGAceDqRWzzA",(0x7),6))),URKt,{{RhYad[(0x8c-0x8b)],_USlvM.CFrame}},r3NKM)
local FWx=Instance.new(((_D7S[7]("sDXbsfsb",(0x96),6))),workspace)
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xb0d0) end
FWx.Size=Vector3.new((0.2*1.0),(0.2*1.0),(_A9JGY-_USlvM.Position).Magnitude)
FWx.CFrame=CFrame.new(_A9JGY,_USlvM.Position)*CFrame.new(((0+0x1dc)-0x1dc),((0+0xdc)-0xdc),-(_A9JGY-_USlvM.Position).Magnitude/(0x2*0x1+0x0))
FWx.Anchored=((not(0x1==0x0)))
FWx.CanCollide=((0x0==0x1))
FWx.Transparency=(0.5+0x1-0x1)
FWx.BrickColor=BrickColor.new(((_D7S[7]("VWYqcbtf",(0x44),4))))
if(((1827*2569+3)%60)>=0x3c)then end
game.Debris:AddItem(FWx,(0.1+0x0))
_fUA.FireServer(((_D7S[7]("XDYcXccftebDbRezetAVGVqAzD",(0x38),1))),RhYad[(0xd-0xc)],((_D7S[7]("bDAtAbqVeXec",(0x49),2))),{
hitPart=_USlvM,
hitPlayerId=z0CPj.UserId,
hitSize=_USlvM.Size,
pos=_USlvM.Position
})
_fUA.InvokeServer(((_D7S[7]("RqRYAeDDzV",(0x89),3)) .. (_D7S[7]("GWRXzbDDGb",(0x89),3)) .. (_D7S[7]("VqtXGAzsqV",(0x89),3)) .. (_D7S[7]("AYsAeszA",(0x89),3))),_Pgf)
if _D7S[6](_D7S[10][2])~=1123107462 then error(0xec71) end
_fUA.FireServer(((_D7S[7]("WAWXWWWczYzG",(0x1f),2))),URKt)
if(((1654*96+4)%55)==0x1e)then end
task.wait((0.016+0x0))
end
end
if(((3392*264+1)%62)>=0x3e)then end
_MO8:Toggle({
Title=((_D7S[7]("fbXYttRtcRXD",(0xc4),5)) .. (_D7S[7]("fYYXcDRYYscV",(0xc4),5)) .. (_D7S[7]("fbYXctRtYqYX",(0xc4),5))),
Value=(((1+1)==0x1)),
Description=((_D7S[7]("eYWseDqWVzbA",(0x1e),1)) .. (_D7S[7]("eXzqecqRVqbq",(0x1e),1)) .. (_D7S[7]("eYqGeeqfbRet",(0x1e),1)) .. (_D7S[7]("eeWYetqsetef",(0x1e),1)) .. (_D7S[7]("eAzWVD",(0x1e),1))),
Callback=function(Hwc)
_ROuV=Hwc
if Hwc then
task.spawn(function()
while _ROuV do
repeat
local equipped=cZ8h.inventory.getEquippedItem()
if not equipped then
task.wait((0.1+0x0))
break
end
if equipped.name~=_Pgf then
for CrMq,_xtpDt in next,cZ8h.inventory.items do
if _xtpDt.name==_Pgf then _fUA.FireServer(((_D7S[7]("YsXVYbctcD",(0x34),1))),_xtpDt.guid);break end
end
task.wait((0.1+0x0))
break
end
for c2eR,_AYrK in pairs(RQM:GetPlayers())do
if not _ROuV then break end
if _AYrK~=ZKtTA and _AYrK.Character then
local _ekTF=_AYrK.Character:FindFirstChild(RCu)
local B5lf=_AYrK.Character:FindFirstChild(((_D7S[7]("sfbWRVzc",(0x14),3)) .. (_D7S[7]("tfWWAbVY",(0x14),3)) .. (_D7S[7]("tReWAbXt",(0x14),3)) .. (_D7S[7]("tRtqXbtt",(0x14),3))))
local R3SNt=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("ztWzqYGXGqGR",(0xeb),5)) .. (_D7S[7]("qcqGGAGAGWze",(0xeb),5)) .. (_D7S[7]("GzqAWAzf",(0xeb),5))))
if _ekTF and B5lf and R3SNt and(R3SNt.Position-B5lf.Position).Magnitude<=epR8V then
if not rbh(_AYrK)and not ZKtTA:IsFriendsWith(_AYrK.UserId)then
cNaW7(_AYrK,equipped.guid,_ekTF,R3SNt.Position)
end
end
end
end
task.wait((0.1+0x1-0x1))
until(((0x1+0x0)==0x1))
end
end)
end
end
})
AYv:Section({Title=((_D7S[7]("ctWcqXVtztWAbtqXWbAXRXGD",(0xe0),4))),Icon=((_D7S[7]("fcRbRYsRDzXRRVYecDtbbG",(0xf7),1)))})
if _D7S[6](_D7S[10][3])~=343606853 then error(0xd9fb) end
local _nkD=((0x0==0x1))
if(((680*727+2)%61)==0x2)then end
AYv:Toggle({
Title=((_D7S[7]("XRfqDXbXzzGGeW",(0xd2),1)) .. (_D7S[7]("DcseteWGGbeDzR",(0xd2),1)) .. (_D7S[7]("sGeeAtseRfDRsG",(0xd2),1)) .. (_D7S[7]("qXzbGcYV",(0xd2),1))),
Value=((2<1)),
Callback=function(_U7z)
_nkD=_U7z
if _U7z then
task.spawn(function()
while _nkD do
local KCvdu=workspace:FindFirstChild(((_D7S[7]("tcXVXcXYcecscqcztAcq",(0xaa),5))))
if KCvdu and KCvdu:FindFirstChild(((_D7S[7]("zYGcGDzWfcfqDVRcYtXbXVts",(0xcb),1))))then
for MOUUO,ewR in pairs(KCvdu.JewelryCases:GetChildren())do
for uq8,OyYKS in pairs(ewR:GetChildren())do
if not _nkD then break end
local LXj=(((0x1-0x1)==0x2))
for yWM,_SAf7H in pairs(OyYKS:GetChildren())do
if _SAf7H:IsA(((_D7S[7]("VsbqAXqqezAcqRzt",(0x48),2))))or _SAf7H:IsA(((_D7S[7]("sefzDzDDDR",(0xfc),4))))then LXj=((0x0==0x0))break end
end
if LXj then
local _L9U=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("qXRARGsXstDX",(0xee),1)) .. (_D7S[7]("zYfesRsAscsG",(0xee),1)) .. (_D7S[7]("WqfzfRDf",(0xee),1))))
if _L9U and OyYKS.PrimaryPart then
_L9U.CFrame=OyYKS.PrimaryPart.CFrame*CFrame.new((0x2d2-0x2d2),(0x2*0x1+0x1),(0x73-0x73))
task.wait((0.3*1.0))
for aXcA,L6S in next,cZ8h.inventory.items do
if L6S.name==((_D7S[7]("GtWXqbWsWc",(0xe2),5)))then _fUA.FireServer(((_D7S[7]("YftGtAtYVV",(0x93),2))),L6S.guid);break end
end
task.wait((0.2+0x1-0x1))
local _NOO=OyYKS:GetAttribute(((_D7S[7]("VfVVbbbs",(0x6c),4))))
if _NOO then
_fUA.FireServer(((_D7S[7]("WGWAWRWqqszDWXWbqeGXGGWbGczG",(0xe1),5))),((_D7S[7]("AqAtAbeRezqqqsetWb",(0x8a),4))),{meleeType=((_D7S[7]("tGbAVbcYzDzzDWGVActD",(0xc3),3))),guid=_NOO})
task.wait((0.5+0x1-0x1))
for Ozk4,aRHE in pairs(KCvdu.JewelryCases:GetDescendants())do
if aRHE:IsA(((_D7S[7]("DXfYRYDYDbYzXGYWtYYGVRVAVYAeeA",(0xf6),1))))and aRHE.ActionText==((_D7S[7]("fVDADWfYXW",(0xe0),2)))and aRHE.Enabled then
_L9U.CFrame=aRHE.Parent.CFrame
fireproximityprompt(aRHE)
end
end
end
end
end
end
end
end
task.wait((0x18-0x17))
end
end)
end
end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0xab7f) end
local _zspC2=(((1+1)==0x1))
AYv:Toggle({
Title=((_D7S[7]("AYfeGWecfc",(0x11),4)) .. (_D7S[7]("zYezzVRGqV",(0x11),4)) .. (_D7S[7]("GXGbeRGzGR",(0x11),4)) .. (_D7S[7]("cWcAXXXeXe",(0x11),4)) .. (_D7S[7]("sVDGcz",(0x11),4))),
Value=((2<1)),
Callback=function(_Nee8q)
_zspC2=_Nee8q
if _Nee8q then
task.spawn(function()
while _zspC2 do
_fUA.InvokeServer(((_D7S[7]("tqVXbceseXeqqeGDzRzAzVftRRDcDD",(0x6d),1))),((_D7S[7]("VAtqcWcAcActVfVz",(0x4a),4))))
for _YuwM,_LxP in pairs({((_D7S[7]("tAtXcVtsVzbbAWbYbb",(0x32),6))),((_D7S[7]("GRqYGczGGqffsqssDsDW",(0xbd),1))),((_D7S[7]("cYVGVsVzARebAcqqee",(0x17),6))),((_D7S[7]("qsVfYGAzDetbGtVYVf",(0x52),3)))})do
if workspace.Game.Entities:FindFirstChild(_LxP)then
for wcBN,DbSp7 in pairs(workspace.Game.Entities[_LxP]:GetChildren())do
if not _zspC2 then break end
local _pspn=DbSp7:FindFirstChild(((_D7S[7]("cectVRVYbbeDbRAqezefqqeXqXWVGf",(0x2f),2))),((0x0==0x0)))
if _pspn and _pspn.Enabled then
local ZCPs=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("GDWVGWzDfVftRYse",(0xc0),1)) .. (_D7S[7]("zVqDGGGcDtfVfzDe",(0xc0),1))))
if ZCPs then
ZCPs.CFrame=DbSp7:GetPivot()
task.wait((0.3+0x0))
fireproximityprompt(_pspn)
task.wait((0x40-0x3f))
for y7o,jwOT in pairs(workspace.Game.Entities:GetDescendants())do
if jwOT.Name==((_D7S[7]("cYbbVRce",(0x47),6)))or jwOT.Name:find(((_D7S[7]("sffqfqfb",(0xff),5))))then
local JHqw=jwOT:IsA(((_D7S[7]("VYAeqzqYqszcGeRV",(0xa3),1))))and jwOT or jwOT.PrimaryPart
if JHqw and(JHqw.Position-ZCPs.Position).Magnitude<(0x6*0x2+0x8)then
firetouchinterest(JHqw,ZCPs,((0+0x55)-0x55))
firetouchinterest(JHqw,ZCPs,(0x15-0x14))
end
end
end
end
end
end
end
end
task.wait(((1+0x9e)-0x9e))
end
end)
end
end
})
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x6ba0) end
local _I5W7P=(((1+1)==0x1))
if _D7S[6](_D7S[10][2])~=1123107462 then error(0xc21b) end
AYv:Toggle({
Title=((_D7S[7]("eGtRezWWVVqWzDbzWRRAAR",(0xe8),2)) .. (_D7S[7]("DbzzzDGtDqXWYqzczbAbWD",(0xe8),2))),
Value=((0x0==0x1)),
Callback=function(aczCN)
_I5W7P=aczCN
if aczCN then
task.spawn(function()
while _I5W7P do
local _qqt=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("ffsYbVDG",(0xdc),3)) .. (_D7S[7]("XfcYsbXW",(0xdc),3)) .. (_D7S[7]("XRfYsbVz",(0xdc),3)) .. (_D7S[7]("XRqXWbAz",(0xdc),3))))
if _qqt then
_qqt.CFrame=CFrame.new((1112.1+0x1-0x1),(10.2*1.0),-(324.8+0x0))
task.wait((0.2*1.0))
local bcN=tick()
while _I5W7P and(tick()-bcN)<(0x19-0x14)do
_fUA.FireServer(((_D7S[7]("bRbXeVefeezAqRqVqRGWWXqcWc",(0x87),4))))
task.wait((0.1+0x1-0x1))
end
end
task.wait((0.5+0x1-0x1))
end
end)
end
end
})
if _D7S[6](_D7S[10][3])~=343606853 then error(0xd638) end
local Zl7=((0x0==0x1))
AYv:Toggle({
Title=((_D7S[7]("qeqeWYRWVqAfYWbGqbtG",(0x29),2))),
Value=((not(0x0==0x0))),
Callback=function(L7k27)
Zl7=L7k27
if L7k27 then
task.spawn(function()
while Zl7 do
local B210u=workspace:FindFirstChild(((_D7S[7]("eRzWzWGc",(0x38),2))))
if B210u then
for _uZOSV,_wV4f in pairs(B210u:GetChildren())do
if _wV4f:GetAttribute(((_D7S[7]("ebRqVfXYsbGW",(0xc),3))))~=(0x0-0x0)then
local KeQD=_wV4f:FindFirstChild(((_D7S[7]("ceYDYbYs",(0x9f),5))))
local ndC=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("qYqRqGGs",(0x35),2)) .. (_D7S[7]("qDqXqYWW",(0x35),2)) .. (_D7S[7]("eDqzqYGb",(0x35),2)) .. (_D7S[7]("eDqeWsGe",(0x35),2))))
if KeQD and ndC then
ndC.CFrame=KeQD.CFrame
task.wait((0.1+0x0))
_wV4f:SetAttribute(((_D7S[7]("VYeYADWAqWqX",(0x8d),1))),((0+0x33d)-0x33d))
task.wait((0x6e-0x6d))
local Nwo9p=workspace:FindFirstChild(((_D7S[7]("sbXAscDt",(0x90),6))))and workspace.Game:FindFirstChild(((_D7S[7]("DesRsssGXfXWYAVA",(0xb1),2))))
local _u1l=Nwo9p and Nwo9p:FindFirstChild(((_D7S[7]("YXXeszXzcbXeXcYtYstG",(0x1b),4))))
for _sFvmL,_K2CU6 in pairs(_u1l and _u1l:GetChildren()or{})do
local KiE=_K2CU6:FindFirstChildWhichIsA(((_D7S[7]("RXfeRsReDbsRDcff",(0xa0),6))))
if KiE and(KiE.Position-ndC.Position).Magnitude<(0xdc-0xc8)then
ndC.CFrame=KiE.CFrame
task.wait((0.1+0x0))
end
end
end
end
end
end
task.wait((0xe0-0xdf))
end
end)
end
end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x60b5) end
_bSig:Section({Title=((_D7S[7]("eReWtWeAAXcDzGWXbbWqGsAq",(0xed),2))),Icon=((_D7S[7]("qzqtzz",(0xec),5)))})
local HpBTW=((not(0x0==0x0)))
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xac61) end
_bSig:Toggle({
Title=((_D7S[7]("VqAfYWbGqbtG",(0x29),2)) .. (_D7S[7]("bzAzYWbeeqtD",(0x29),2)) .. (_D7S[7]("VeADYebfqetD",(0x29),2)) .. (_D7S[7]("qVeWtD",(0x29),2))),
Value=(((1+1)==0x1)),
Callback=function(ukJ3)
HpBTW=ukJ3
if ukJ3 then
task.spawn(function()
while HpBTW do
for _h5X,Q9L in next,cZ8h.inventory.items do
_fUA.FireServer(((_D7S[7]("ffRRRefDRV",(0x80),5))),Q9L.guid)
_fUA.FireServer(((_D7S[7]("VebzbqbfqbbsAcAX",(0x72),4))),Q9L.guid)
end
task.wait((0x4*0x1+0x1))
end
end)
end
end
})
if(((888*3172+5)%50)==0x2)then end
local rhBNR=(((1+1)==0x1))
_bSig:Toggle({
Title=((_D7S[7]("VzzXqAVVzR",(0x7),5)) .. (_D7S[7]("qzVtWqzWVG",(0x7),5)) .. (_D7S[7]("WGWeVVWDGA",(0x7),5)) .. (_D7S[7]("VRGYWbVVGc",(0x7),5)) .. (_D7S[7]("Gf",(0x7),5))),
Value=((not(0x0==0x0))),
Callback=function(WOMB)
rhBNR=WOMB
if WOMB then
task.spawn(function()
while rhBNR do
for _bOLHN,_A7YO in next,cZ8h.inventory.items do
if _A7YO.name:find(((_D7S[7]("AAbtVsVtbsGcbteWefeVes",(0xc7),5))))then
_fUA.FireServer(((_D7S[7]("GszDzYGXzA",(0x6f),5))),_A7YO.guid)
_fUA.FireServer(((_D7S[7]("zfefffzftfDRRRffXfXstfqRzR",(0xc0),3))),_A7YO.guid)
_fUA.FireServer(((_D7S[7]("cDcsbecbbzeVeAefeDWV",(0x19),6))),_A7YO.guid)
end
end
task.wait((0.5+0x0))
end
end)
end
end
})
_bSig:Section({Title=((_D7S[7]("zGtGYqfcczYWRfXWYfRVXcXc",(0x3e),5))),Icon=((_D7S[7]("zfzAztGb",(0x77),5)))})
if(((2339*3837+6)%77)==0x17)then end
local IoW={}
if(((2787*3559+2)%92)>=0x5c)then end
local v2lKB=WtGG.load(((_D7S[7]("stXDYzYsYD",(0xab),2))))
if _D7S[6](_D7S[10][2])~=1123107462 then error(0xeb8d) end
for _dhml,_K2n in pairs(v2lKB.cases)do if _K2n.cashPrice then table.insert(IoW,_dhml)end end
if _D7S[6](_D7S[10][3])~=343606853 then error(0x8cdc) end
table.sort(IoW)
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x8915) end
local _VZFN=IoW[(0x13-0x12)]
_bSig:Dropdown({
Title=((_D7S[7]("qAAXcsezqVVtWeGRAqRRfRez",(0xd9),2))),
Values=IoW,
Callback=function(ukLM)_VZFN=ukLM end
})
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xf661) end
local kUS=(((1+1)==0x1))
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x370f) end
_bSig:Toggle({
Title=((_D7S[7]("RbYstWDGscRV",(0x89),1)) .. (_D7S[7]("RbtRtADzRXfR",(0x89),1)) .. (_D7S[7]("RtcActDGfRsR",(0x89),1))),
Value=((0x0==0x1)),
Callback=function(XEz)
kUS=XEz
if XEz then
task.spawn(function()
while kUS do
_fUA.InvokeServer(((_D7S[7]("GVGDGWqDzGGVzWRt",(0xf5),5))),_VZFN,(0x263-0x262))
task.wait((0.5*1.0))
end
end)
end
end
})
local nRdfc=((not(0x0==0x0)))
_bSig:Toggle({
Title=((_D7S[7]("cVWzeRVAzA",(0xd4),4)) .. (_D7S[7]("eVcRAzzGVG",(0xd4),4)) .. (_D7S[7]("qRAtcsefes",(0xd4),4)) .. (_D7S[7]("ceeVWA",(0xd4),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_kDdTc)
nRdfc=_kDdTc
if _kDdTc then
task.spawn(function()
local _Bgt=WtGG.load(((_D7S[7]("zYGbRfGsRc",(0xdc),4))))
while nRdfc do
local y30Sw=_Bgt.data.ownedCases[_VZFN]or(0x2f2-0x2f2)
if y30Sw>(0x22e-0x22e)then
_fUA.InvokeServer(((_D7S[7]("bsbGecAeVeWAWWGX",(0x7e),1))),_VZFN)
task.wait((0.5+0x1-0x1))
else
task.wait((0x311-0x310))
end
end
end)
end
end
})
aiYw2:Section({Title=((_D7S[7]("fbffVRtbstAqcRYRqVcebbWs",(0x84),6))),Icon=((_D7S[7]("XVXGYDYA",(0x31),4)))})
aiYw2:Button({
Title=((_D7S[7]("WteYVGqRAWebqXVXeR",(0xa3),5)) .. (_D7S[7]("WebXAcqRAAbbqAeYbe",(0xa3),5))),
Callback=function()
local JYJ=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("ctVzVAbGARVq",(0x3b),6)) .. (_D7S[7]("VeVGbVcXbGAW",(0x3b),6)) .. (_D7S[7]("bWbXbqVX",(0x3b),6))))
if JYJ then
local fof1W=JYJ.CFrame
for _U9Fv,_ZnFFC in pairs(workspace.ServerFurniture:GetDescendants())do
if _ZnFFC:IsA(((_D7S[7]("tWcqtDtqbR",(0x4a),1))))and _ZnFFC:GetAttribute(((_D7S[7]("VVsWzzffYXsVceczARAYccsAfq",(0xd),3))))==((_D7S[7]("qAWVWzWzzAGVzVGfRVRcfsDGfb",(0xb6),6)))then
JYJ.CFrame=_ZnFFC.PrimaryPart.CFrame
task.wait((0.5*1.0))
if _ZnFFC.Handle and _ZnFFC.Handle:FindFirstChild(((_D7S[7]("AGYzfqqWVefVfbeVGtRcWXsXWDeDRs",(0x71),3))))then fireproximityprompt(_ZnFFC.Handle.ProximityPrompt)end
break
end
end
task.wait((0.2*1.0))
JYJ.CFrame=fof1W
end
end
})
if(((3774*2026+6)%86)==0x15)then end
local vmWH1=((0x0==0x1))
aiYw2:Toggle({
Title=((_D7S[7]("DAcRtesqbWbb",(0x87),4)) .. (_D7S[7]("DzVbccGDGGze",(0x87),4)) .. (_D7S[7]("bYbXAXzYWReA",(0x87),4)) .. (_D7S[7]("ADAtzX",(0x87),4))),
Value=((0x0==0x1)),
Callback=function(hq4)
vmWH1=hq4
if hq4 then
task.spawn(function()
local Sun4=WtGG.load(((_D7S[7]("XcDssesX",(0xe),4)) .. (_D7S[7]("DqDeXDsX",(0xe),4)) .. (_D7S[7]("DADssest",(0xe),4)) .. (_D7S[7]("sbDeDYDc",(0xe),4))))
while vmWH1 do
if Sun4.Get(ZKtTA,((_D7S[7]("GWGAzAGczezAzV",(0xf3),5))))then Sun4.Set(ZKtTA,((_D7S[7]("efecqAqVqGWczq",(0x31),2))),(((1+1)==0x1)))end
task.wait((0.1+0x0))
end
end)
end
end
})
if _D7S[6](_D7S[10][3])~=343606853 then error(0xa3f0) end
local ZHI5=((not(0x0==0x0)))
aiYw2:Toggle({
Title=((_D7S[7]("qsWDYbtXDDVqbYsccfbDYV",(0x3f),2)) .. (_D7S[7]("qDVcbtbfAbqsGVeseGqqGR",(0x3f),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(vrIol)
ZHI5=vrIol
if vrIol then
task.spawn(function()
local uGB=WtGG.load(((_D7S[7]("fqDzYqYWXYtA",(0x1b),1)) .. (_D7S[7]("RWDcXYYXXDcW",(0x1b),1)) .. (_D7S[7]("szstYAXA",(0x1b),1))))
while ZHI5 do
if ZKtTA.Character then
uGB.Set(ZKtTA,((_D7S[7]("AsWeWWWqWcWqqD",(0x5e),5))),((not(0x0==0x0))))
uGB.Replicate(((_D7S[7]("AceWezqWqVqRWA",(0x3b),2))))
end
task.wait((0.1+0x1-0x1))
end
end)
end
end
})
aiYw2:Section({Title=((_D7S[7]("XcVAVGYtqbec",(0xb1),4)) .. (_D7S[7]("XcbtVWYcqbbR",(0xb1),4)) .. (_D7S[7]("XtccADYXVDqG",(0xb1),4))),Icon=((_D7S[7]("bqAebtARAYAY",(0x56),2)))})
aiYw2:Button({
Title=((_D7S[7]("bGWRqeAbVeAR",(0x2),1)) .. (_D7S[7]("bGqqzYAXezVG",(0x2),1)) .. (_D7S[7]("bGWRWfAVARAc",(0x2),1)) .. (_D7S[7]("bWGzWVAXVzeX",(0x2),1)) .. (_D7S[7]("bWqtqt",(0x2),1))),
Callback=function()
ZKtTA:SetAttribute(((_D7S[7]("cbczcqcDcXtRXttAtWtYbsVf",(0x30),5))),((1<2)))
local MOJE8=require(Xcf.devv.shared.Indicies.mobileDealer)
for i21z1,_QiJyb in pairs(MOJE8)do
for Z5x,wlbmc in ipairs(_QiJyb)do wlbmc.stock=(0x26*0x66cb+0x1d)end
end
kS6b:Notify({Title=((_D7S[7]("WzRGsAzqfAXc",(0x39),4))),Content=((_D7S[7]("WzGsAGWRGeeD",(0xd7),2)) .. (_D7S[7]("GtGbAeRqWceD",(0xd7),2)) .. (_D7S[7]("qXqtAGRYRWeX",(0xd7),2)) .. (_D7S[7]("GGqzAqGtWceD",(0xd7),2))),Duration=(0x280-0x27e)})
end
})
aiYw2:Button({
Title=((_D7S[7]("AfGDAbqcAW",(0x24),1)) .. (_D7S[7]("qfAGeXecGX",(0x24),1)) .. (_D7S[7]("WRWzWeAYAX",(0x24),1)) .. (_D7S[7]("ARqbeW",(0x24),1))),
Callback=function()
if not getgc or not hookfunction or not debug or not debug.getinfo then
kS6b:Notify({Title=((_D7S[7]("YAfeRttzstGe",(0xbd),1))),Content=((_D7S[7]("qYGWXbfqGXYtRXDDcDXADYbeXeXRAYtqbGqR",(0x94),6)) .. (_D7S[7]("zzfVXVGARbYYDWsRcDfXsVbetWYeAtYtbAqG",(0x94),6))),Duration=(0x2*0x1+0x0)})
return
end
local IPHP=(0xb4-0xb4)
for TYEo,oNv3 in pairs(getgc(((not(0x1==0x0)))))do
if type(oNv3)==((_D7S[7]("sDsVsXXXXVYVXcYW",(0x1c),4)))then
local An8,oHO=pcall(debug.getinfo,oNv3)
if An8 and oHO and oHO.name==((_D7S[7]("tGtAbbcbAbcDVbbbbGVf",(0x4c),4)))then
pcall(hookfunction,oNv3,function()return((2<1))end)
IPHP=(_D7S[9])({5,1,13,1,11},{((1+0x168)-0x168)},IPHP)
end
end
end
kS6b:Notify({Title=((_D7S[7]("cXXsDfVetqsc",(0x52),2))),Content=(_D7S[9])({13,1,5,1,13,2,9,9},{((_D7S[7]("zcsVDXsWRYzeGffz",(0x7),3)) .. (_D7S[7]("sftWDtRAcstAfcfe",(0x7),3)) .. (_D7S[7]("qXYGDqbRzqDRqe",(0x7),3))),((_D7S[7]("RV",(0xed),3)))},IPHP),Duration=(0x1a8-0x1a6)})
end
})
if(((4026*3400+1)%14)==0x6)then end
_RWq9V:Section({Title=((_D7S[7]("zzWbsWzsfXXcDDDstssRDzVR",(0xd6),6))),Icon=((_D7S[7]("bebeAebsAseRGWqqqfWzqsWAzGzz",(0x25),2)))})
if(((1969*2897+3)%86)==0x3b)then end
local d7Nv={target=nil,msg=((_D7S[7]("bRGfGWebWAbAWGVzVR",(0xf4),1))),spam=(((0x1-0x1)==0x2)),call=((2<1))}
local function I2v()
local YrpC={}
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x752c) end
for _syEl,b2e in pairs(RQM:GetPlayers())do if b2e~=ZKtTA then table.insert(YrpC,b2e.Name)end end
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x115b) end
return YrpC
end
local ujWX=_RWq9V:Dropdown({
Title=((_D7S[7]("XeDGDYXGfWsAccRtsXtfDXRt",(0xe9),5))),
Values=I2v(),
Callback=function(YzxD6)d7Nv.target=RQM:FindFirstChild(YzxD6)end
})
if _D7S[6](_D7S[10][2])~=1123107462 then error(0xb840) end
_RWq9V:Button({Title=((_D7S[7]("sXbtcqXDbcVD",(0x9d),4)) .. (_D7S[7]("sDbRVAXsVGVq",(0x9d),4)) .. (_D7S[7]("sXbtbqXRbqbA",(0x9d),4))),Callback=function()ujWX:Refresh(I2v())end})
if _D7S[6](_D7S[10][3])~=343606853 then error(0x7366) end
_RWq9V:Toggle({
Title=((_D7S[7]("RWtGcfDeseRqcffsfzbcGczs",(0x85),1)) .. (_D7S[7]("RWXcXtzzbbXWsWRRteGbWscG",(0x85),1))),
Value=(((1+1)==0x1)),
Callback=function(Z37gN)
d7Nv.call=Z37gN
if Z37gN and d7Nv.target then
task.spawn(function()
while d7Nv.call and d7Nv.target do
pcall(function()
local zsb,jLE4I=_fUA.InvokeServer(((_D7S[7]("GzesWXDeDeezDRfYWcAADq",(0x4d),3))),d7Nv.target.UserId)
if zsb then
task.wait((0x3*0x1+0x2))
_fUA.FireServer(((_D7S[7]("YfXAXDXWXtcecGcscGXttccYtctXtt",(0xa9),5))),jLE4I,((_D7S[7]("fqGAXbDcXYts",(0x92),3))))
end
end)
task.wait((0x11e-0x11d))
end
end)
end
end
})
_RWq9V:Input({
Title=((_D7S[7]("VVAqWczXVcXqeGbRWYttcADA",(0x33),3))),
Value=((_D7S[7]("WeszsAzAsWDeGVsGXe",(0x35),4))),
Callback=function(_g1cs)d7Nv.msg=_g1cs end
})
_RWq9V:Toggle({
Title=((_D7S[7]("bfWzcRezeVVXWDqeAWzeGReG",(0xda),2))),
Value=((not(0x0==0x0))),
Callback=function(_KQDqi)
d7Nv.spam=_KQDqi
if _KQDqi and d7Nv.target then
task.spawn(function()
while d7Nv.spam and d7Nv.target do
_fUA.FireServer(((_D7S[7]("RqRffzRsfADGXzszseXesX",(0xc9),2))),d7Nv.target.UserId,d7Nv.msg)
task.wait((0x2cb-0x2ca))
end
end)
end
end
})
if _D7S[6](_D7S[10][4])~=2922369547 then error(0x86ae) end
YjWB:Section({Title=((_D7S[7]("WVAXeqGqVtYcRXXftzDDDYDc",(0x3a),1))),Icon=((_D7S[7]("zszYRARzsGDbDVYV",(0xe3),1)))})
local function KK4(Zoa)
local dlfXj=ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("DtDfDRYX",(0xd4),2)) .. (_D7S[7]("DsDYDtsz",(0xd4),2)) .. (_D7S[7]("fsDGDtYA",(0xd4),2)) .. (_D7S[7]("fsDqsXYq",(0xd4),2))))
if(((425*2018+4)%58)==0x17)then end
if not dlfXj then return end
if(((3989*2381+3)%62)==0x1b)then end
local _F9I=dlfXj.CFrame
local _vjU=workspace:FindFirstChild(((_D7S[7]("bceqecAD",(0xd2),5))))and workspace.Game:FindFirstChild(((_D7S[7]("fffqDbsWseXGXDDD",(0x92),6))))
if _D7S[6](_D7S[10][1])~=1000650296 then error(0x4f80) end
local _Ag0=_vjU and _vjU:FindFirstChild(((_D7S[7]("qYWsWDWszDWDRVRbffGG",(0xc9),6))))
if not _Ag0 then return end
for _ueU,v5W in pairs(_Ag0:GetChildren())do
for qwgYB,_xG1ic in pairs(v5W:GetChildren())do
if _xG1ic:IsA(((_D7S[7]("DVqYcsGWDWqbtcWR",(0x83),3))))then
for _DI5vk,CR1 in pairs(_xG1ic:GetChildren())do
if CR1:IsA(((_D7S[7]("GXeVtWYfVXAAsqWRRYXbRWRRcYAVVz",(0xfc),3))))then
for _xZYrP,_bMd in ipairs(Zoa)do
if CR1.ObjectText==_bMd then
dlfXj.CFrame=_xG1ic.CFrame
if _D7S[6](_D7S[10][2])~=1123107462 then error(0x667e) end
CR1.RequiresLineOfSight=((2<1))
if _D7S[6](_D7S[10][3])~=343606853 then error(0x508e) end
CR1.HoldDuration=(0x0-0x0)
fireproximityprompt(CR1)
task.wait((0.1*1.0))
end
end
end
end
end
end
end
dlfXj.CFrame=_F9I
end
if _D7S[6](_D7S[10][4])~=2922369547 then error(0xbb48) end
local _Y5E=((2<1))
YjWB:Toggle({
Title=((_D7S[7]("VsetcWzDDYzq",(0x15),3)) .. (_D7S[7]("YDYYAWYDVYRq",(0x15),3)) .. (_D7S[7]("bsVtYWbRDYGq",(0x15),3)) .. (_D7S[7]("YRtXsq",(0x15),3))),
Value=(((0x1-0x1)==0x2)),
Description=((_D7S[7]("DsYGtDDqtGRzYXsXRD",(0x58),5)) .. (_D7S[7]("DfXzYVzebzWAWeWebq",(0x58),5)) .. (_D7S[7]("VsAXAszczVGfWeWzWf",(0x58),5)) .. (_D7S[7]("AeAGAAzeDGfVse",(0x58),5))),
Callback=function(Mov)
_Y5E=Mov
if Mov then
task.spawn(function()
while _Y5E do
KK4({((_D7S[7]("tsYcXDcADfesVDVc",(0x35),1))),((_D7S[7]("zAqAWAGzeDWDGWzWGDztGDAWqWfDfb",(0x6b),5))),((_D7S[7]("GtWtWWWXqbqWqX",(0x61),5))),((_D7S[7]("tVfRGbbtDWzXRGqX",(0xc7),3))),((_D7S[7]("czzbYDtWcctReVfffzebAsXWqY",(0x66),3)))})
task.wait((0x56-0x54))
end
end)
end
end
})
if(((308*312+4)%91)>=0x5b)then end
bO5:Section({Title=((_D7S[7]("WszeVbWbeXbsqYRsAYzsRzqq",(0xcf),2))),Icon=((_D7S[7]("WtzAGAeRRqGtfe",(0xd1),6)))})
if _D7S[6](_D7S[10][1])~=1000650296 then error(0xec5f) end
local v3U2w={
[((_D7S[7]("RGcAtADcfsDbVVesqqfRRAsqcs",(0x84),1)))]=CFrame.new((0x204*0x2+0x39),((8+0x321)-0x321),-(0x1c3-0x6b)),
[((_D7S[7]("qGbXAzfXXAXAsG",(0x52),1)) .. (_D7S[7]("bDVqDzWbAzeDAW",(0x52),1)) .. (_D7S[7]("XWcccqVVqW",(0x52),1)))]=CFrame.new((0xd43c-0xcdfe),(0x2*0x2+0x4),-(0x20*0x15+0x13)),
[((_D7S[7]("ztsqsqRV",(0x90),2)) .. (_D7S[7]("DAGWXAsf",(0x90),2)) .. (_D7S[7]("VeeAqbtR",(0x90),2)) .. (_D7S[7]("cVcbcWcf",(0x90),2)) .. (_D7S[7]("eRVe",(0x90),2)))]=CFrame.new((0x9*0x2+0x275),(0xc6-0xbd),-(0x27*0x16+0x4)),
[((_D7S[7]("WDbYVRzfXGcVqW",(0x3f),1)) .. (_D7S[7]("fstqcWtYbXbfqW",(0x3f),1)) .. (_D7S[7]("ctXGtstGbDVzqX",(0x3f),1)))]=CFrame.new((0x24de-0x2208),-(0xf*0x1+0xc),-(0xda-0x6a)),
[((_D7S[7]("XtfRRDtVqY",(0xc7),1)) .. (_D7S[7]("DVcsRtstbA",(0xc7),1)) .. (_D7S[7]("sGDtebAXsD",(0xc7),1)) .. (_D7S[7]("qAGAGRGVfz",(0xc7),1)) .. (_D7S[7]("WfzGeR",(0xc7),1)))]=CFrame.new((0x28*0x2+0x2cc),(0x384-0x36b),-(0x14*0x44+0x8))
}
for QSrfC,_UFfU in pairs(v3U2w)do
bO5:Button({
Title=(_D7S[9])({13,1,5,1,9},{((_D7S[7]("YRfeRAcXRRGDVzzzzGtG",(0xb6),1)))},QSrfC),
Callback=function()
if ZKtTA.Character and ZKtTA.Character:FindFirstChild(((_D7S[7]("VtezAYWX",(0x5b),5)) .. (_D7S[7]("ARAXAfWf",(0x5b),5)) .. (_D7S[7]("bqAXAcqf",(0x5b),5)) .. (_D7S[7]("bzAAeAqf",(0x5b),5))))then
ZKtTA.Character.HumanoidRootPart.CFrame=_UFfU
end
end
})
end
