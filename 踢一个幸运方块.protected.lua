--[[ This file is protected by ylw ]]
local VBr={}
VBr[1],VBr[2],VBr[3]=string.byte,string.char,table.concat
VBr[4]=(function()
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
VBr[6]=function(s)
local h=0
for i=1,#s do h=(h*131+VBr[1](s,i))%0x100000000 end
return h%0x100000000
end
VBr[5]={}
do local t="etcfXYsWAGRbqzVD" for i=1,#t do VBr[5][VBr[1](t,i)]=i-1 end end
VBr[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=VBr[2](VBr[4](VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=VBr[2]((VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=VBr[4](VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)],(k*j)%256) o[j]=VBr[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=VBr[2]((VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=VBr[2](VBr[4](VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=VBr[5][VBr[1](s,i*2-1)]*16+VBr[5][VBr[1](s,i*2)] o[j]=VBr[2]((255-((e-(k+j*9)%256))%256)) end
end
return VBr[3](o)
end
VBr[8]={((VBr[7]("fYtXtWtstRYsXeYzeWtGeqYeVsVz",(0xad),5)) .. (VBr[7]("cGeAtseXtqtDeReetstWtYeRVXVR",(0xad),5)) .. (VBr[7]("cGXVeeeGeXXffstWeqtXeqXDbebY",(0xad),5)) .. (VBr[7]("WcXzXqtXeqeRtqYztztztRtRDcRb",(0xad),5)) .. (VBr[7]("feeteReAXseteVtbtbYseDesDY",(0xad),5))),((VBr[7]("WWYbcAccsWtfcA",(0x1c),5))),((VBr[7]("GXAeAWAc",(0x6),2))),((VBr[7]("tstAecYcDeDV",(0x58),6))),((VBr[7]("WGsscssYstYsfs",(0xe3),2))),((VBr[7]("VbzAGqqGzYqtqsbXRbsqsYsGGbGtAVAWWX",(0x5),2)) .. (VBr[7]("VVRXzzqAqGqfAtWqWYsVRzGbRtAsWfXcWG",(0x5),2)) .. (VBr[7]("VYzszbGszfbzbfbeRqsqRGGYAzGfXGARsz",(0x5),2)) .. (VBr[7]("zbzGqDzsqqqWqGbRRAGqGbGsAGAVAfXcWR",(0x5),2)) .. (VBr[7]("VfVfzVGYGGAbAYAeWAWYsDsXYAYWYfXRfz",(0x5),2))),((VBr[7]("cVzYYRVc",(0xa6),3))),((VBr[7]("cVqtqszszzzfRcbf",(0x6e),1))),((VBr[7]("qcsXVssGqbDDYVttXcVs",(0xc2),3))),((VBr[7]("ADYcDstRfVWcWWXAbqXt",(0x14),3))),((VBr[7]("bARbGbGAAqAcAqYRWtWRsRfG",(0xf0),2))),((VBr[7]("WAcXcWfzXAcqVW",(0x27),1))),((VBr[7]("cRActRXW",(0x29),3)) .. (VBr[7]("VVcYWAcc",(0x29),3)) .. (VBr[7]("qDGteqYf",(0x29),3)) .. (VBr[7]("zRDezGXW",(0x29),3)) .. (VBr[7]("qAqt",(0x29),3))),((VBr[7]("fVsqececsXtAYV",(0x10),1))),((VBr[7]("GXftfXXWeA",(0x6f),1)) .. (VBr[7]("DqszcVeGYY",(0x6f),1)) .. (VBr[7]("qYftWVtqce",(0x6f),1)) .. (VBr[7]("GRtDcDXscz",(0x6f),1)) .. (VBr[7]("Vb",(0x6f),1))),((VBr[7]("ReGGRARtGRGfsG",(0x3f),2))),((VBr[7]("WDtRcWcXXWYseVscbXVsAbGzeqsf",(0x8d),1))),((VBr[7]("ADXGXRAffXfYYRtD",(0xf3),2))),((VBr[7]("YDzRDYAebXYGzD",(0xed),3))),((VBr[7]("sWYsYqfGcsfXfR",(0x1a),5))),((VBr[7]("DAVDVVDXVGzYbqzezeRs",(0x4d),2))),((VBr[7]("DXVcVDVWzVqVbX",(0x57),2)) .. (VBr[7]("VGqVVVVAzqzfRW",(0x57),2)) .. (VBr[7]("VqzAzfqsqq",(0x57),2))),((VBr[7]("stYfXGYeYsct",(0x98),5)) .. (VBr[7]("YcXcYqYAsqfs",(0x98),5)) .. (VBr[7]("YqXXYAYbYR",(0x98),5))),((VBr[7]("cettettz",(0x35),5)) .. (VBr[7]("eAeXeftR",(0x35),5)) .. (VBr[7]("eqtftscY",(0x35),5)) .. (VBr[7]("eAeceYtD",(0x35),5)) .. (VBr[7]("eVtY",(0x35),5))),((VBr[7]("bWzYbVbGbzGzRRbcbtGDGXGt",(0x98),4))),((VBr[7]("GRGqAzAYWbWWYW",(0xfb),2))),((VBr[7]("czfzftfzcbcY",(0x21),4))),((VBr[7]("zDVbVAVbzqzzzszD",(0x6c),4))),((VBr[7]("zYzYqbqqqcRqAV",(0x39),2))),((VBr[7]("GtcDGzWzGzRbbbzAAR",(0x8f),3))),((VBr[7]("zbGYzqsWsDsGDtGAtcXzqXGz",(0x29),3))),((VBr[7]("bfGDRtRfWX",(0x1e),2))),((VBr[7]("AtsYWbXYsqYzcccYtVtVteVqDb",(0xe6),1))),((VBr[7]("qRzAqzRbbfbcAY",(0x91),1))),((VBr[7]("fVfecAcqef",(0xaf),2))),((VBr[7]("zAqzqbzGRY",(0x88),1))),((VBr[7]("eDezebDc",(0x52),1))),((VBr[7]("tAfWcscWceDAcscetbtteb",(0x2c),4))),((VBr[7]("DYVRVAzVec",(0x3c),6))),((VBr[7]("VAGRAqDVGRRt",(0x5),5))),((VBr[7]("bRbVYtWbGffW",(0x16),6)) .. (VBr[7]("GAbzYXbesbfG",(0x16),6)) .. (VBr[7]("RAbfYXGGWzfW",(0x16),6))),((VBr[7]("XWWtWqWsYYWWXDXfXbXX",(0x89),5))),((VBr[7]("bfAWGqsestWtXWYYcDcc",(0xd4),1))),((VBr[7]("zbVRtfqqRWDbbGADVG",(0xfa),2))),((VBr[7]("eVAWeVcWGD",(0xa8),3))),((VBr[7]("fYYAXtefsVYWeRWAsRteWAXf",(0xed),5))),((VBr[7]("WffcGeXecXWAXWeqsftGcAYt",(0x62),2))),((VBr[7]("WWssWtYGYq",(0xf7),1))),((VBr[7]("WDAbAWAzWG",(0xd3),4))),((VBr[7]("DVcGqcDqzzRXVADeAqqezRWt",(0x4e),6))),((VBr[7]("qVbAqR",(0x49),2))),((VBr[7]("YffGsbctXzsccYsAWtffYVsW",(0x5c),5))),((VBr[7]("DceWRfzYVDAY",(0x65),6)) .. (VBr[7]("eVDeRezAVzAW",(0x65),6)) .. (VBr[7]("zDeRRfzzbVAY",(0x65),6))),((VBr[7]("WAtReeYcXVWGfWXG",(0x83),1)) .. (VBr[7]("tsWAcYctczYsYfec",(0x83),1)) .. (VBr[7]("tWtcXDtcYcfXYXYR",(0x83),1))),((VBr[7]("bcXqsRReXeYGGYXG",(0x31),4)) .. (VBr[7]("YeRRXDYtGDfAfGGe",(0x31),4)) .. (VBr[7]("YtYXRYseXqGsfsYA",(0x31),4))),((VBr[7]("DWRAAXzDDfDG",(0x5),1))),((VBr[7]("YGYRfVfett",(0x21),1))),((VBr[7]("YVeGsGccWcse",(0xdc),5))),((VBr[7]("XWezRqeYReAzzXbcfRfYYtqb",(0x95),3))),((VBr[7]("csfDtztzDs",(0x44),1))),((VBr[7]("eVeVtRDXVA",(0x4c),1))),((VBr[7]("XYcDccXGcY",(0xd0),5)) .. (VBr[7]("ebXDcGcDXA",(0xd0),5)) .. (VBr[7]("eYtzXqtbeW",(0xd0),5)) .. (VBr[7]("XYtfef",(0xd0),5))),((VBr[7]("YsYGXYXY",(0xd6),2))),((VBr[7]("fVXssVAstDeWYz",(0x18),3))),((VBr[7]("qqbsGXRVzc",(0x17),1)) .. (VBr[7]("AqzAbVqAbD",(0x17),1)) .. (VBr[7]("AcARzbDqDe",(0x17),1)) .. (VBr[7]("qcAXGX",(0x17),1))),((VBr[7]("feXYVttfczqf",(0xa3),6)) .. (VBr[7]("tzcGzDfRfXqc",(0xa3),6)) .. (VBr[7]("cVtRVetYDzqs",(0xa3),6))),((VBr[7]("bRVbWzbzqGsYRbWzXbWeGAcD",(0xc),6))),((VBr[7]("tqeGtfeVDVDVDcDG",(0x52),4))),((VBr[7]("YfsRGctDtAcXzDtXXsARbYYA",(0x36),3))),((VBr[7]("ebsqYsRYXAfRAtzWbVtDRecc",(0x7c),3))),((VBr[7]("sDYqYqYeYXXzfWfV",(0xc4),2))),((VBr[7]("zGqtqfbbqf",(0x12),6))),((VBr[7]("ceYcXAeRWsRtDVGVGqzRzVqA",(0xbb),1))),((VBr[7]("tcRqqReeRe",(0xd1),4)) .. (VBr[7]("zcebRGqcDV",(0xd1),4)) .. (VBr[7]("qbbteAzAqc",(0xd1),4)) .. (VBr[7]("ttbGbD",(0xd1),4))),((VBr[7]("WVsqWAYqXRYAYeYcYs",(0xef),4)) .. (VBr[7]("AesDYXscsGsAYfYqYA",(0xef),4))),((VBr[7]("GVWAzRARszqtWzYARqWbseGG",(0xab),2))),((VBr[7]("qDWXsqqeYsYVbfsVWz",(0x11),4)) .. (VBr[7]("qDsDAAqXYsWebtAtsA",(0x11),4))),((VBr[7]("RtfzAVAWct",(0xff),6)) .. (VBr[7]("XsGqWWcWYD",(0xff),6)) .. (VBr[7]("GRGbfeWRWA",(0xff),6)) .. (VBr[7]("GAYAcc",(0xff),6))),((VBr[7]("XAXtYAYRXX",(0x14),5))),((VBr[7]("DbGYbfVGAGRczVGcWt",(0xe8),4)) .. (VBr[7]("DAGzGDVzAsAbzRRAsq",(0xe8),4))),((VBr[7]("RWYcRfWVAz",(0x3),3)) .. (VBr[7]("YtsXcfGAAG",(0x3),3)) .. (VBr[7]("tsWXGWsDDb",(0x3),3)) .. (VBr[7]("ttAzYz",(0x3),3)))}
do
local ok3,b=pcall(function() return VBr[1]("A",1)==65 and VBr[2](66)=="B" and VBr[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x38a4) end
end
VBr[10]={"82abc3cb72551d71c4","dfc5f17c306ead00","17a3e8f6d44a77c7","82ee2f35ccd8"}
if VBr[6](VBr[10][1])~=25201803 or VBr[6](VBr[10][2])~=764377594 or VBr[6](VBr[10][3])~=4245383904 or VBr[6](VBr[10][4])~=1694340760 then error(0xe4c5) end
VBr[11]=loadstring or load
local YNsJ=(VBr[11])(game:HttpGet((VBr[8][1])))()
if(((1301*710+2)%18)==0x8)then end
local _tOw=YNsJ:CreateWindow({
Title=(VBr[8][2]),
Icon=(VBr[8][3]),
Author=(VBr[8][4]),
Folder=(VBr[8][5]),
Background=(VBr[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x2684-0x2440),(0x3ce-0x202)),
Transparency=(0.0*1.0),
Theme=(VBr[8][7]),
SideBarWidth=(0x64*0x2+0x0),
ScrollBarEnabled=((0x0==0x0)),
})
local _NTLC5=_tOw.UIElements.Main
if _NTLC5 then
local MAibU=Instance.new((VBr[8][8]))
MAibU.Name=(VBr[8][9])
MAibU.Thickness=(1.5*1.0)
if VBr[6](VBr[10][1])~=25201803 then error(0x4644) end
MAibU.Color=Color3.fromRGB(((60+0x31a)-0x31a),((150+0x2b)-0x2b),(0xc*0x15+0x3))
MAibU.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if VBr[6](VBr[10][2])~=764377594 then error(0x1e80) end
local _DAOgc=Instance.new((VBr[8][10]))
if(((2783*423+6)%16)>=0x10)then end
_DAOgc.Name=(VBr[8][11])
_DAOgc.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x6a)-0x6a),Color3.fromRGB((0x11*0xb+0xd),(0x38c-0x2a1),(0x2c7-0x1c8))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x31f-0x2a7),(0x2f8-0x23a),(0x1cd-0xce))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x145-0x11d),(0x1ef-0x16d),((255+0x108)-0x108))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xa*0x2+0x0),(0x348-0x302),(0x25*0x2+0x7e))),
ColorSequenceKeypoint.new((0x301-0x300),Color3.fromRGB((0x254-0x24c),(0xa*0x2+0x0),(0x18*0x2+0xc)))
})
if(((926*2690+6)%41)>=0x29)then end
_DAOgc.Enabled=((not(0x1==0x0)))
if VBr[6](VBr[10][3])~=4245383904 then error(0x5c04) end
_DAOgc.Offset=Vector2.new((0x0-0x0),(0x361-0x361))
if VBr[6](VBr[10][4])~=1694340760 then error(0xb1e2) end
MAibU.Parent=_NTLC5
_DAOgc.Parent=MAibU
if(((241*3970+5)%75)>=0x4b)then end
task.spawn(function()
local ZRyEe=((40+0xa1)-0xa1)
while _NTLC5 and _NTLC5.Parent do
task.wait((0.01+0x1-0x1))
_DAOgc.Rotation=(_DAOgc.Rotation+ZRyEe*(0.1+0x1-0x1))%(0x1c20-0x1ab8)
end
end)
end
_tOw:EditOpenButton({
Title=(VBr[8][12]),
Icon="",
CornerRadius=UDim.new((0x362-0x362),(0x4*0x2+0x8)),
StrokeThickness=(0x2b7-0x2b5),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xbd-0xbd),Color3.fromRGB((0x24*0x5+0x14),(0x2b*0x2+0x95),((255+0x37e)-0x37e))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xb*0x2+0x44),(0xff0-0xf46),(0x6e*0x2+0x23))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x438-0x41a),(0x390-0x322),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0x29c-0x29b),Color3.fromRGB(((10+0x281)-0x281),(0x81-0x63),((80+0x189)-0x189)))
}),
Draggable=((0x0==0x0)),
})
if VBr[6](VBr[10][1])~=25201803 then error(0x32d8) end
_tOw:Tag({
Title=(VBr[8][13]),
Color=Color3.fromHex((VBr[8][14]))
})
_tOw:Tag({
Title=(VBr[8][15]),
Color=Color3.fromHex((VBr[8][16]))
})
if VBr[6](VBr[10][2])~=764377594 then error(0x9086) end
_tOw:Tag({
Title=(VBr[8][17])..os.date((VBr[8][18])),
Color=Color3.fromHex((VBr[8][19]))
})
local n3M=cloneref or function(sbT)return sbT end
local _dsf=n3M(game:GetService((VBr[8][20])));local XhtQk=_dsf.LocalPlayer
if VBr[6](VBr[10][3])~=4245383904 then error(0xe440) end
local ORy=n3M(game:GetService((VBr[8][21])))
if VBr[6](VBr[10][4])~=1694340760 then error(0x59d5) end
local _mnip=n3M(game:GetService((VBr[8][22])))
local _KxBz=n3M(game:GetService((VBr[8][23])))
local NA04y=n3M(game:GetService((VBr[8][24])))
local jUI=n3M(game:GetService((VBr[8][25])))
if VBr[6](VBr[10][1])~=25201803 then error(0x784d) end
local GDEF={Status=(VBr[8][26]),InGame=(((0x1-0x1)==0x2)),StatusChanged={Connect=function()end}}
local FlW={}
local zDL=nil
if(((1343*46+3)%61)>=0x3d)then end
local nx0S=nil
local BYxh5=nil
if(((1075*3627+1)%42)>=0x2a)then end
local _S2gh=nil
if VBr[6](VBr[10][2])~=764377594 then error(0x6120) end
pcall(function()GDEF=require(_KxBz.Modules.HandlerLoader.GameHandler)end)
if(((53*3302+6)%95)>=0x5f)then end
pcall(function()FlW=_KxBz[(VBr[8][27])][(VBr[8][28])][(VBr[8][29])]end)
if(((806*3609+3)%15)>=0xf)then end
pcall(function()zDL=workspace.Areas.KickReady end)
if VBr[6](VBr[10][3])~=4245383904 then error(0x8f9d) end
pcall(function()nx0S=workspace.Waves end)
pcall(function()
local OgPz2=XhtQk:WaitForChild((VBr[8][30]))
BYxh5=OgPz2:WaitForChild((VBr[8][31]))
end)
if VBr[6](VBr[10][4])~=1694340760 then error(0x15eb) end
pcall(function()
for uoBGB,_iR3 in ipairs(workspace.Plots:GetChildren())do
if _iR3:GetAttribute((VBr[8][32]))==XhtQk.Name then
_S2gh=_iR3;break
end
end
end)
local function BApU(TT75G)
pcall(function()FlW[(VBr[8][33])]:FireServer(TT75G or(0x21a-0x219))end)
end
if VBr[6](VBr[10][1])~=25201803 then error(0x3f84) end
local boVKz
local function _Lqw()
if boVKz then pcall(function()boVKz:Disconnect()end)end
local jZnIy=XhtQk.Character and XhtQk.Character.HumanoidRootPart
if not jZnIy then return end
if(((3836*344+4)%11)==0xa)then end
boVKz=ORy.RenderStepped:Connect(function()
pcall(function()
if GDEF.Status~=(VBr[8][34])then
boVKz:Disconnect();boVKz=nil
return
end
local _vNXw=nx0S and nx0S:FindFirstChildWhichIsA((VBr[8][35]))and nx0S:FindFirstChildWhichIsA((VBr[8][36])):FindFirstChildWhichIsA((VBr[8][37]))
if not _vNXw then return end
jZnIy.CFrame=CFrame.new(_vNXw.Position+Vector3.new(((80+0x198)-0x198),(0x11d-0x11d),(0x14a-0x14a)),_vNXw.Position)
end)
end)
end
if(((3649*3149+6)%67)>=0x43)then end
local function bNNU()
if not BYxh5 then return end
if VBr[6](VBr[10][2])~=764377594 then error(0xdc7b) end
pcall(function()
for _hGXW,Fra4 in ipairs(BYxh5:GetChildren())do
if Fra4:IsA((VBr[8][38]))and Fra4.Name==(VBr[8][39])and Fra4.Visible then
local joJL=Fra4.AbsolutePosition+(Fra4.AbsoluteSize/(0x179-0x177))
_mnip:SendMouseButtonEvent(joJL.X,joJL.Y,(0x35-0x35),(((0x1+0x0)==0x1)),game,(0x1b4-0x1b4))
_mnip:SendMouseButtonEvent(joJL.X,joJL.Y,(0x140-0x140),((2<1)),game,(0x0-0x0))
break
end
end
end)
end
if(((1945*2426+5)%19)==0x0)then end
local function X7gf()
if not _S2gh then return end
pcall(function()
local _cpbk=XhtQk.Character and XhtQk.Character.HumanoidRootPart
if not _cpbk then return end
for PKVcH,_f127W in ipairs(_S2gh.Buttons:GetChildren())do
firetouchinterest(_cpbk,_f127W,(((2-1)==0x1)))
firetouchinterest(_cpbk,_f127W,(((1+1)==0x1)))
end
end)
end
if(((2450*2073+4)%28)>=0x1c)then end
local dn8n5=_tOw:Section({Title=(VBr[8][40]),Opened=((0x0==0x0))})
if VBr[6](VBr[10][3])~=4245383904 then error(0x4a9a) end
dn8n5:Keybind({
Title=(VBr[8][41]),
Desc=(VBr[8][42]),
Value=(VBr[8][43]),
Callback=function(ioa)
_tOw:Toggle()
end,
})
local _VU5=dn8n5:Tab({Title=(VBr[8][44]),Icon=(VBr[8][45])})
_VU5:Paragraph({
Title=(VBr[8][46]),
Desc=(VBr[8][47]),
Image=(VBr[8][48]),
ImageSize=(0x175-0x161),
Color=(VBr[8][49])
})
if(((2955*2384+1)%68)==0x35)then end
_VU5:Divider()
if VBr[6](VBr[10][4])~=1694340760 then error(0x6a6e) end
_VU5:Button({
Title=(VBr[8][50]),
Icon=(VBr[8][51]),
Callback=function()BApU()end
})
local _n8oeA=((0x0==0x1))
if(((1859*3893+5)%58)>=0x3a)then end
_VU5:Toggle({
Title=(VBr[8][52]),
Desc=(VBr[8][53]),
Value=((not(0x0==0x0))),
Callback=function(_xa069)
_n8oeA=_xa069
if not _xa069 then return end
task.spawn(function()
while task.wait((0.4+0x0))and _n8oeA do
pcall(function()
if GDEF.InGame then return end
local B2o3Y=XhtQk.Character and XhtQk.Character.HumanoidRootPart
if B2o3Y and zDL then B2o3Y.CFrame=zDL.CFrame end
BApU((0x20b-0x20a))
end)
end
end)
end
})
if VBr[6](VBr[10][1])~=25201803 then error(0xff9a) end
_VU5:Divider()
if VBr[6](VBr[10][2])~=764377594 then error(0xd04a) end
local _kLi68=nil
if(((1139*4022+5)%67)==0x16)then end
_VU5:Toggle({
Title=(VBr[8][54]),
Desc=(VBr[8][55]),
Value=((2<1)),
Callback=function(_WftW)
if _WftW then
if not _kLi68 and BYxh5 then
_kLi68=BYxh5.DescendantAdded:Connect(bNNU)
end
bNNU()
else
if _kLi68 then pcall(function()_kLi68:Disconnect()end);WeightBonus=nil end
end
end
})
if VBr[6](VBr[10][3])~=4245383904 then error(0x3cc1) end
local fXQBK=dn8n5:Tab({Title=(VBr[8][56]),Icon=(VBr[8][57])})
if VBr[6](VBr[10][4])~=1694340760 then error(0xaa9d) end
fXQBK:Paragraph({
Title=(VBr[8][58]),
Desc=(VBr[8][59]),
Image=(VBr[8][60]),
ImageSize=((20+0x1f)-0x1f),
Color=(VBr[8][61])
})
fXQBK:Divider()
if VBr[6](VBr[10][1])~=25201803 then error(0x5aa2) end
fXQBK:Button({
Title=(VBr[8][62]),
Icon=(VBr[8][63]),
Callback=function()_Lqw()end
})
local _VudY=(((1+1)==0x1))
pcall(function()
GDEF.StatusChanged:Connect(function()
if GDEF.Status==(VBr[8][64])and _VudY then _Lqw()end
end)
end)
if(((3185*2069+3)%74)==0x0)then end
fXQBK:Toggle({
Title=(VBr[8][65]),
Desc=(VBr[8][66]),
Value=(((0x1-0x1)==0x2)),
Callback=function(pB0)
_VudY=pB0
if not pB0 and boVKz then pcall(function()boVKz:Disconnect()end);following=nil end
end
})
if(((3685*3226+2)%34)==0x18)then end
local aka=dn8n5:Tab({Title=(VBr[8][67]),Icon=(VBr[8][68])})
aka:Paragraph({
Title=(VBr[8][69]),
Desc=(VBr[8][70]),
Image=(VBr[8][71]),
ImageSize=(0x6*0x2+0x8),
Color=(VBr[8][72])
})
if(((452*3274+3)%68)==0x2e)then end
aka:Divider()
aka:Toggle({
Title=(VBr[8][73]),
Desc=(VBr[8][74]),
Value=((0x0==0x1)),
Callback=function(Qaue)
task.spawn(function()
while task.wait((0x2*0x2+0x2))do
if not Qaue then break end
pcall(function()FlW[(VBr[8][75])]:FireServer()end)
end
end)
end
})
if(((258*422+1)%50)==0x0)then end
aka:Toggle({
Title=(VBr[8][76]),
Desc=(VBr[8][77]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_b7kl)
pcall(function()
local st8iR=XhtQk.Character and XhtQk.Character.Humanoid
if st8iR then
local _iWxAu=(0x4*0x2+0x8)
st8iR.WalkSpeed=_b7kl and(_iWxAu*(0xd8-0xd6))or _iWxAu
end
end)
end
})
if(((3743*3465+6)%22)>=0x16)then end
aka:Divider()
aka:Button({
Title=(VBr[8][78]),
Icon=(VBr[8][79]),
Callback=X7gf
})
aka:Toggle({
Title=(VBr[8][80]),
Desc=(VBr[8][81]),
Value=((2<1)),
Callback=function(Tae)
task.spawn(function()
while task.wait((0x4*0x1+0x2))do
if not Tae then break end
X7gf()
end
end)
end
})
