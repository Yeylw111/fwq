--[[ This file is protected by ylw ]]
local pk={}
pk[1],pk[2],pk[3]=string.byte,string.char,table.concat
pk[4]=(function()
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
pk[6]=function(s)
local h=0
for i=1,#s do h=(h*131+pk[1](s,i))%0x100000000 end
return h%0x100000000
end
pk[5]={}
do local t="eRYGbVcfXAqszWtD" for i=1,#t do pk[5][pk[1](t,i)]=i-1 end end
pk[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=pk[2](pk[4](pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=pk[2]((pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=pk[4](pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)],(k*j)%256) o[j]=pk[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=pk[2]((pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=pk[2](pk[4](pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=pk[5][pk[1](s,i*2-1)]*16+pk[5][pk[1](s,i*2)] o[j]=pk[2]((255-((e-(k+j*9)%256))%256)) end
end
return pk[3](o)
end
pk[9]=function(Bv,hht,...)
local amz={}
local UC=0
local MBb={...}
local rBp=1
while rBp<=#Bv do
local HZ=Bv[rBp]
if HZ==5 then rBp=rBp+1 UC=UC+1 amz[UC]=hht[Bv[rBp]]
elseif HZ==18 then rBp=rBp+1 UC=UC+1 amz[UC]=MBb[Bv[rBp]]
elseif HZ==1 then UC=UC-1 amz[UC]=amz[UC]+amz[UC+1]
elseif HZ==13 then UC=UC-1 amz[UC]=amz[UC]-amz[UC+1]
elseif HZ==15 then UC=UC-1 amz[UC]=amz[UC]*amz[UC+1]
elseif HZ==17 then UC=UC-1 amz[UC]=amz[UC]/amz[UC+1]
elseif HZ==10 then UC=UC-1 amz[UC]=amz[UC]%amz[UC+1]
elseif HZ==6 then UC=UC-1 amz[UC]=amz[UC]//amz[UC+1]
elseif HZ==8 then UC=UC-1 amz[UC]=amz[UC]^amz[UC+1]
elseif HZ==12 then UC=UC-1 amz[UC]=amz[UC]..amz[UC+1]
elseif HZ==2 then UC=UC-1 amz[UC]=amz[UC]==amz[UC+1]
elseif HZ==11 then UC=UC-1 amz[UC]=amz[UC]~=amz[UC+1]
elseif HZ==9 then UC=UC-1 amz[UC]=amz[UC]<amz[UC+1]
elseif HZ==16 then UC=UC-1 amz[UC]=amz[UC]<=amz[UC+1]
elseif HZ==7 then UC=UC-1 amz[UC]=amz[UC]>amz[UC+1]
elseif HZ==3 then UC=UC-1 amz[UC]=amz[UC]>=amz[UC+1]
elseif HZ==14 then amz[UC]=-amz[UC]
elseif HZ==4 then amz[UC]=not amz[UC]
elseif HZ==19 then amz[UC]=#amz[UC]
end
rBp=rBp+1
end
return amz[UC]
end
do
local ok3,b=pcall(function() return pk[1]("A",1)==65 and pk[2](66)=="B" and pk[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9380) end
end
pk[10]={"ce44c86894cf09e12110a866069","5c68ef9ae966ecb6b241633910","797c22203278a","19764120f2a4dff"}
if pk[6](pk[10][1])~=1642772514 or pk[6](pk[10][2])~=1388681906 or pk[6](pk[10][3])~=1922668461 or pk[6](pk[10][4])~=981375323 then error(0xa573) end
pk[11]=loadstring or load
local r8G=(pk[11])(game:HttpGet(((pk[7]("cRcXcGVqVXRqeqeVbGYWGtDeYbYRYfRcRtec",(0x2),4)) .. (pk[7]("ctcfVbVzbXbDbAbqGcGqGsDeYeYfYeWWeYeA",(0x2),4)) .. (pk[7]("fYceccRsRcRReqeGeeGtYzYXGetfRsRGeqeX",(0x2),4)) .. (pk[7]("czYGVzbsbtbteqbGGYGVGVDeGRGeYf",(0x2),4)))))()
local _RgfO2=r8G:CreateWindow({
Title=((pk[7]("fGYfYzYtcsRfGb",(0x1e),5))),
Icon=((pk[7]("cGVeVVbD",(0x9),1))),
Author=((pk[7]("ARVGWGDRGVff",(0x51),3))),
Folder=((pk[7]("VfcscqcYRfbsVY",(0xf0),4))),
Background=((pk[7]("WGszqRAYAzzcYcGAbbVAbAYYYYecVDRWtb",(0xae),1)) .. (pk[7]("WctfXzXfAcAeftYfRYeRRYYeGteVRtVRDA",(0xae),1)) .. (pk[7]("WqsDDqAeXqAqfqGAbsVVVzYtYbbsRzRDtY",(0xae),1)) .. (pk[7]("WVtfszXDXtAsczbAbfVDbqYbGsesReRqWb",(0xae),1)) .. (pk[7]("XqDDtzWbWDzAGeYtRfeVetfXctbqeRRetz",(0xae),1))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x5618-0x53d4),(0x26*0xc+0x4)),
Transparency=(0.0*1.0),
Theme=((pk[7]("Gttctczq",(0x6d),1))),
SideBarWidth=((200+0x296)-0x296),
ScrollBarEnabled=((0x0==0x0)),
})
local CuDr2=_RgfO2.UIElements.Main
if CuDr2 then
local zZV4O=Instance.new(((pk[7]("VzbWbeGbYAbRbYYW",(0x7a),6))))
if pk[6](pk[10][1])~=1642772514 then error(0xa10f) end
zZV4O.Name=((pk[7]("zzDRDVtezAtVWtWczWzY",(0x71),4)))
zZV4O.Thickness=(1.5+0x0)
zZV4O.Color=Color3.fromRGB((0x34b-0x30f),(0x1e*0x5+0x0),(0x28*0x2+0xaf))
zZV4O.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3968*2865+3)%87)==0x0)then end
local _op0NI=Instance.new(((pk[7]("DbDRDRtbteWqzetYWfzY",(0xf),6))))
_op0NI.Name=((pk[7]("DfWbztWsXcscqcqtqbsVsWqY",(0x59),5)))
if pk[6](pk[10][2])~=1388681906 then error(0x478c) end
_op0NI.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x176-0x176),Color3.fromRGB((0x19*0x8+0x0),((235+0x91)-0x91),(0x2*0x2+0xfb))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x9*0xd+0x3),(0x215-0x157),(0x6*0x2+0xf3))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x9*0x4+0x4),(0x1450-0x13ce),(0x18*0xa+0xf))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x301)-0x301),(0x23*0x2+0x0),((200+0x84)-0x84))),
ColorSequenceKeypoint.new((0x6-0x5),Color3.fromRGB((0x2*0x4+0x0),((20+0x221)-0x221),(0xd*0x2+0x22)))
})
_op0NI.Enabled=((not(0x1==0x0)))
_op0NI.Offset=Vector2.new((0x22c-0x22c),(0x184-0x184))
if(((3571*4073+6)%53)>=0x35)then end
zZV4O.Parent=CuDr2
_op0NI.Parent=zZV4O
task.spawn(function()
local _qEZGd=(0xd*0x2+0xe)
while CuDr2 and CuDr2.Parent do
task.wait((0.01+0x1-0x1))
_op0NI.Rotation=(_op0NI.Rotation+_qEZGd*(0.1+0x1-0x1))%(0x9e*0x2+0x2c)
end
end)
end
if pk[6](pk[10][3])~=1922668461 then error(0xe781) end
_RgfO2:EditOpenButton({
Title=((pk[7]("tGWeAezDzszeqe",(0x4d),2))),
Icon="",
CornerRadius=UDim.new((0x17f-0x17f),(0xa*0x1+0x6)),
StrokeThickness=((2+0x268)-0x268),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1b2-0x1b2),Color3.fromRGB((0x426-0x35e),(0x12*0x2+0xc7),(0x448-0x349))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xa8c-0xa32),(0x1c8-0x11e),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x1a6)-0x1a6),((110+0xce)-0xce),(0x1f*0x8+0x7))),
ColorSequenceKeypoint.new(((1+0x148)-0x148),Color3.fromRGB((0x4*0x2+0x2),(0x18*0x1+0x6),(0xb40-0xaf0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_RgfO2:Tag({
Title=((pk[7]("sebAVDqGccVG",(0x31),4)) .. (pk[7]("qDcAcfqecbcf",(0x31),4)) .. (pk[7]("sefWfXqYbbVq",(0x31),4))),
Color=Color3.fromHex(((pk[7]("sDzAsRssqGqWXG",(0x59),2))))
})
_RgfO2:Tag({
Title=((pk[7]("zDseqDWfXAXYWWscWAqRWsDe",(0x93),5))),
Color=Color3.fromHex(((pk[7]("VDVcGfYtYVRzGc",(0x51),6))))
})
_RgfO2:Tag({
Title=((pk[7]("ectGcefbRAbGVAeRVRbztfGeDWzz",(0xa9),6)))..os.date(((pk[7]("XRtXAGttsVzXWfAs",(0x97),1)))),
Color=Color3.fromHex(((pk[7]("XYftffctVsVVGA",(0xf),2))))
})
local eEH9=game.Players.LocalPlayer
local j2M=eEH9.Character or eEH9.CharacterAdded:Wait()
if pk[6](pk[10][4])~=981375323 then error(0x2fbf) end
local _kgw=j2M:WaitForChild(((pk[7]("VDVRVzVDYVGf",(0xa),1)) .. (pk[7]("ftbecGVRYbYz",(0xa),1)) .. (pk[7]("bfbVbGbq",(0xa),1))))
if(((728*1267+6)%74)>=0x4a)then end
local wIPCw=((not(0x0==0x0)))
local aacX=(0x8*0x1+0x7)
local n7Tk=((pk[7]("eYDGtW",(0x18),6)))
if(((72*1888+2)%14)==0xa)then end
local jR7Yc=((0+0x40)-0x40)
local qqps
if pk[6](pk[10][1])~=1642772514 then error(0xb3d7) end
local SEVh=((0x0==0x1))
local _bKzea=((not(0x0==0x0)))
local Sqqm=((2<1))
local BTB=((not(0x0==0x0)))
local DD68=((0x0==0x1))
local ufI9h=""
local M8V=nil
if(((1668*2491+4)%29)>=0x1d)then end
local n9sZ=((0x0==0x1))
local _F87=((0x0==0x1))
if pk[6](pk[10][2])~=1388681906 then error(0x9154) end
local cGgO={
[((pk[7]("tetczDzczDqDszqG",(0xd),6)) .. (pk[7]("YeRsRReqeRtWsqqz",(0xd),6)) .. (pk[7]("YGRYeAebDqDRtcWD",(0xd),6)))]=((1<2)),
[((pk[7]("RzRGRzDzeADe",(0x5a),6)) .. (pk[7]("cebzRAesDfDW",(0x5a),6)) .. (pk[7]("VAVebAbbGqGG",(0x5a),6)) .. (pk[7]("VDVcbVbeGbYA",(0x5a),6)))]=((1<2)),
[((pk[7]("WDtVztzVztqtssqY",(0xc),6)) .. (pk[7]("RDRqReeAeetzsAqs",(0xc),6)) .. (pk[7]("RzRfeqeYDzDGtzWW",(0xc),6)))]=(((2-1)==0x1)),
[((pk[7]("qWXeAWXAAXAWAbXe",(0xee),5)) .. (pk[7]("scXcWDzfzbWDzGzR",(0xee),5)) .. (pk[7]("ttWYWbWDWsWfzAzz",(0xee),5)))]=((0x0==0x0)),
[((pk[7]("VbVRGXYzYARbRRDVtfDDAYAq",(0x19),1)) .. (pk[7]("eAeYfYfDcWVVbzsXsqqAAAXe",(0x19),1)))]=((1<2)),
[((pk[7]("cbbDcebbVRbzGAbG",(0x9),4)) .. (pk[7]("VsVRYYRYeWeqeceR",(0x9),4)) .. (pk[7]("YsYGYeRsReeWecec",(0x9),4)))]=((0x0==0x0)),
[((pk[7]("tetAzAWcsW",(0x27),6)) .. (pk[7]("tDtRzWWGsz",(0x27),6)) .. (pk[7]("YRRARYeADV",(0x27),6)) .. (pk[7]("RtRbeqeXDz",(0x27),6)) .. (pk[7]("RbReeYDA",(0x27),6)))]=((0x0==0x0)),
[((pk[7]("DGWttDWGteWszXWYzYsXXAfA",(0x7a),4)) .. (pk[7]("seqWqAqVqYAAAsAGXWXAXbXe",(0x7a),4)))]=((0x0==0x0)),
[((pk[7]("GssWRteRYYqV",(0x82),3)) .. (pk[7]("DtYAbtRebGWb",(0x82),3)) .. (pk[7]("bDsAVsqVRffe",(0x82),3)) .. (pk[7]("YDeAGsWVGfDR",(0x82),3)))]=((0x0==0x0)),
[((pk[7]("XcfRXYccfGctVscVVVbsRzez",(0xe7),4)) .. (pk[7]("bGbeGzGqGeYWYzYfYeRfRcRR",(0xe7),4)))]=((not(0x1==0x0))),
[((pk[7]("DYWWttWYWD",(0x7b),4)) .. (pk[7]("DGtetqWqWe",(0x7b),4)) .. (pk[7]("sqqqqVqYAt",(0x7b),4)) .. (pk[7]("sVqsqDqcAz",(0x7b),4)) .. (pk[7]("sVsYqXqb",(0x7b),4)))]=(((0x1+0x0)==0x1)),
[((pk[7]("DftYDGWftbWDzzWc",(0x76),4)) .. (pk[7]("tttbsVqVqeAWAAAX",(0x76),4)) .. (pk[7]("scsXqWqDqGAWADAq",(0x76),4)))]=((not(0x1==0x0))),
[((pk[7]("YYGfRtXqqfDYVDRstcGGVtRs",(0x3c),3)) .. (pk[7]("zGtfzsbDcGsfYsqDAGAfcszt",(0x3c),3)))]=((0x0==0x0)),
[((pk[7]("YVGXYVeRRe",(0x2a),5)) .. (pk[7]("YbGDYAeAef",(0x2a),5)) .. (pk[7]("cWfVfYVRVe",(0x2a),5)) .. (pk[7]("cbcWcsVXVV",(0x2a),5)) .. (pk[7]("ctctcqVR",(0x2a),5)))]=((not(0x1==0x0))),
[((pk[7]("bzGfbXYzGAGb",(0x21),4)) .. (pk[7]("GDbAGAYDeeDe",(0x21),4)) .. (pk[7]("eAeceGDWDDDV",(0x21),4)) .. (pk[7]("RReteeDWDsDR",(0x21),4)))]=(((2-1)==0x1)),
[((pk[7]("RtRsDtDYWGWt",(0x5f),1)) .. (pk[7]("eAeWtDDfAqXY",(0x5f),1)) .. (pk[7]("bGbXsVqeAfAs",(0x5f),1)) .. (pk[7]("VVbDsbqVAVAb",(0x5f),1)))]=((0x0==0x0)),
[((pk[7]("VYGtesDWtAtDWXzDWXsXzVqz",(0x16),6)) .. (pk[7]("bDbRGzGeYbYYRqRYebDWDctD",(0x16),6)))]=((1<2)),
[((pk[7]("GqGtcRVDcGbWVbbWGbbbYfGe",(0xb7),2)) .. (pk[7]("bYGsGbYsYYRqRVeqeGeeDctW",(0xb7),2)))]=((1<2)),
[((pk[7]("qDGWWAbctYDeWzVq",(0x7d),3)) .. (pk[7]("tsYXDWXGecWbszts",(0x7d),3)) .. (pk[7]("AsGXtWeYDfRbzAft",(0x7d),3)))]=((not(0x1==0x0))),
[((pk[7]("fAfYVAcAbzVV",(0xdc),2)) .. (pk[7]("GVGAVzVqVtbX",(0xdc),2)) .. (pk[7]("GzGGYXYVRsRY",(0xdc),2)) .. (pk[7]("GDGeYtYfRDRq",(0xdc),2)))]=((1<2)),
[((pk[7]("VtVsGtGYRGRtRDDG",(0x1f),1)) .. (pk[7]("bVVWfzfzbDVzbtsf",(0x1f),1)) .. (pk[7]("RXeRfVcfVAVzbAsV",(0x1f),1)))]=((1<2)),
[((pk[7]("AeXfAefefWcb",(0xce),6)) .. (pk[7]("WbzeXWfDcsfR",(0xce),6)) .. (pk[7]("zqzRsDsbqtqf",(0xce),6)) .. (pk[7]("WGzqszsGqzqV",(0xce),6)))]=((not(0x1==0x0))),
[((pk[7]("DRWztWWRWt",(0x7c),4)) .. (pk[7]("DYWDtAWAzD",(0x7c),4)) .. (pk[7]("sAqAqbqRAD",(0x7c),4)) .. (pk[7]("sXseqzqYAz",(0x7c),4)) .. (pk[7]("sXqWqqqb",(0x7c),4)))]=((1<2)),
[((pk[7]("WbzeXWfDcsfRVqVRVqGqbfYt",(0x98),6)) .. (pk[7]("zzzYsssRqcAWAcXDXXftfXfR",(0x98),6)))]=((not(0x1==0x0))),
[((pk[7]("zVWXzVqRse",(0x5a),5)) .. (pk[7]("zbWDzAqAqf",(0x5a),5)) .. (pk[7]("XWAVAYDRDf",(0x5a),5)) .. (pk[7]("XbXDXqDADf",(0x5a),5)) .. (pk[7]("XbXtXVDf",(0x5a),5)))]=((not(0x1==0x0))),
[((pk[7]("cAbqbWYGGzYDezeYtqDbqfXV",(0xe),1)) .. (pk[7]("GbRAeefefcczVebVsGqYqWAD",(0xe),1)))]=((0x0==0x0)),
[((pk[7]("qGARqtbWDqzA",(0xee),3)) .. (pk[7]("cceVDtVzAssX",(0xee),3)) .. (pk[7]("zftVqsAAzDRz",(0xee),3)) .. (pk[7]("AfYVWstAsDqW",(0xee),3)))]=(((2-1)==0x1)),
[((pk[7]("VWVebWVAbXbW",(0x16),5)) .. (pk[7]("bqbcVzVzeRRR",(0x16),5)) .. (pk[7]("eeeGeeeqeYes",(0x16),5)) .. (pk[7]("RfeseeeDeteW",(0x16),5)))]=((1<2)),
[((pk[7]("WsztWfWGzczsWtzq",(0xd3),5)) .. (pk[7]("zezXAVAWAqXAXtXW",(0xd3),5)) .. (pk[7]("AXAWAAXqXeXtXAXc",(0xd3),5)))]=((0x0==0x0)),
[((pk[7]("efReDeDWtb",(0x4e),6)) .. (pk[7]("RceXDbDqtG",(0x4e),6)) .. (pk[7]("bbbeGAGeRz",(0x4e),6)) .. (pk[7]("bqbeYDYzYV",(0x4e),6)) .. (pk[7]("GAGfYXRt",(0x4e),6)))]=((not(0x1==0x0))),
[((pk[7]("tWzeWWzAWXWWWbzeWtWtXftD",(0xce),5)) .. (pk[7]("seAGAGAAAXAfXVXbXVXDXVDY",(0xce),5)))]=((not(0x1==0x0))),
[((pk[7]("WGXAXtDVcqeR",(0x26),3)) .. (pk[7]("RcRWWttbesfe",(0x26),3)) .. (pk[7]("sfqWzsRRVDWb",(0x26),3)) .. (pk[7]("WftWXsfRRDqV",(0x26),3)))]=(((0x1+0x0)==0x1)),
[((pk[7]("eVRXeVtRDe",(0x3a),5)) .. (pk[7]("ebRDeAtAtf",(0x3a),5)) .. (pk[7]("bWVVVYsRsV",(0x3a),5)) .. (pk[7]("bGbAbzsbsq",(0x3a),5)) .. (pk[7]("bcbXbzsV",(0x3a),5)))]=((not(0x1==0x0))),
[((pk[7]("tDzXzDqVqY",(0x90),1)) .. (pk[7]("ttzDzGqWsV",(0x90),1)) .. (pk[7]("qfXVAXDVtf",(0x90),1)) .. (pk[7]("qXAGXeDftG",(0x90),1)) .. (pk[7]("qDAAXtDz",(0x90),1)))]=((1<2)),
[((pk[7]("zRfqsYfzfbXt",(0xa9),3)) .. (pk[7]("ebtttYcWRVDD",(0xa9),3)) .. (pk[7]("cVYttfDXbRVs",(0xa9),3)) .. (pk[7]("DVGtXfzXzRtq",(0xa9),3)))]=(((2-1)==0x1)),
[((pk[7]("WYsWztsYsDsqqfsR",(0x9b),4)) .. (pk[7]("zAsDAeXefsfXfYfR",(0x9b),4)) .. (pk[7]("AcAbXzXbfzXeffcW",(0x9b),4)))]=((0x0==0x0)),
[((pk[7]("tDbVbAWtbYGXezsY",(0x95),3)) .. (pk[7]("tsRecWRsqcRzczeG",(0x95),3)) .. (pk[7]("XsGeVWfqcfWzsADc",(0x95),3)))]=(((0x1+0x0)==0x1)),
[((pk[7]("AtXAAqftXsXcfGfWcWcGGbYb",(0xcf),4)) .. (pk[7]("VsVXVYVRbtbzbbGWGfGVYtYX",(0xcf),4)))]=((1<2)),
[((pk[7]("czVcVWVcGWbWGeGA",(0xc0),2)) .. (pk[7]("YWYbRsRYeseDGYGe",(0xc0),2)) .. (pk[7]("GeYYRtRVRYeqeeDq",(0xc0),2)))]=((1<2)),
[((pk[7]("WAzbWVsAzc",(0x94),4)) .. (pk[7]("WqzfWRzRsf",(0x94),4)) .. (pk[7]("qRARXzXAXc",(0x94),4)) .. (pk[7]("AsAsXtXtXc",(0x94),4)) .. (pk[7]("AzAcAeXs",(0x94),4)))]=((1<2)),
[((pk[7]("AsAbfsfRct",(0xdc),1)) .. (pk[7]("AqAGfffAfA",(0xdc),1)) .. (pk[7]("WGWAYzYRYt",(0xdc),1)) .. (pk[7]("WszDGVYVYq",(0xdc),1)) .. (pk[7]("WtzRGsYG",(0xdc),1)))]=(((2-1)==0x1)),
[((pk[7]("bXbRYXGXRsYb",(0xab),2)) .. (pk[7]("ebeXYsYAYWRf",(0xab),2)) .. (pk[7]("eqefDADGtqtR",(0xab),2)) .. (pk[7]("etefDqDAtqts",(0xab),2)))]=((1<2)),
[((pk[7]("qXXVXzcefWcXbWbR",(0xcd),1)) .. (pk[7]("sGXGztYtYRYqRsec",(0xcd),1)) .. (pk[7]("tWWfzfGeGtYtRAec",(0xcd),1)))]=(((0x1+0x0)==0x1)),
[((pk[7]("WbzsWbsbzRqX",(0x12),6)) .. (pk[7]("RXebWRzGqDsV",(0x12),6)) .. (pk[7]("RfeVeYDADYts",(0x12),6)) .. (pk[7]("RbefDzDzDetX",(0x12),6)))]=((1<2)),
[((pk[7]("zDWVstsVstAtqsAY",(0xfc),6)) .. (pk[7]("ReefeeDADeWzqAAs",(0xfc),6)) .. (pk[7]("ezeADqDftqWDWVzW",(0xfc),6)))]=((not(0x1==0x0))),
[((pk[7]("zssczfqssX",(0xa2),4)) .. (pk[7]("zzsAzGsGqA",(0xa2),4)) .. (pk[7]("AGXGftfsfX",(0xa2),4)) .. (pk[7]("XzXsXfXRfV",(0xa2),4)) .. (pk[7]("ARXVXXXG",(0xa2),4)))]=(((0x1+0x0)==0x1)),
[((pk[7]("szzYqsqYqsXsAXfD",(0xe9),6)) .. (pk[7]("eeDGtWtcWWzAAcXX",(0xe9),6)) .. (pk[7]("DstDtVtGWqWRzczR",(0xe9),6)))]=((not(0x1==0x0))),
[((pk[7]("XRcYfVfsVbbf",(0xe6),1)) .. (pk[7]("AcfbcbftRWRs",(0xe6),1)) .. (pk[7]("WzGRGtYGRteG",(0xe6),1)) .. (pk[7]("zGGAGDYGRGeb",(0xe6),1)))]=((not(0x1==0x0))),
[((pk[7]("tWDRRbRYRceeefeetfDfWqtG",(0x6a),2)) .. (pk[7]("tDtftbWzWXWbzVsWscsGqAqe",(0x6a),2)))]=(((2-1)==0x1)),
[((pk[7]("XAXDfXcDfXVXcVbz",(0xb6),6)) .. (pk[7]("zzzesqsGqqAccGVV",(0xb6),6)) .. (pk[7]("zcsDsqqzqcAzARXs",(0xb6),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("WfeXRszWWtRRbYRV",(0x32),3)) .. (pk[7]("sGeWGDeXGqGVYYqb",(0x32),3)) .. (pk[7]("AGzWRDtAqsXVDfcR",(0x32),3)))]=((0x0==0x0)),
[((pk[7]("GYRAYAezRV",(0x9c),2)) .. (pk[7]("YGYRYVeDRc",(0x9c),2)) .. (pk[7]("DbtAteWAWW",(0x9c),2)) .. (pk[7]("DetqtRWtWV",(0x9c),2)) .. (pk[7]("tAtbtGWA",(0x9c),2)))]=(((0x1+0x0)==0x1)),
[((pk[7]("YAqteYeXYzqY",(0x85),3)) .. (pk[7]("tzGqVYRAbWWG",(0x85),3)) .. (pk[7]("RWWqGfWzRAff",(0x85),3)) .. (pk[7]("YWtqAftzfAAc",(0x85),3)))]=((not(0x1==0x0))),
[((pk[7]("XtfVXVcXfR",(0xf8),2)) .. (pk[7]("fDfWXRcsfY",(0xf8),2)) .. (pk[7]("VebVGzGVGA",(0xf8),2)) .. (pk[7]("VbbqGDGzGe",(0xf8),2)) .. (pk[7]("bcbcGfGG",(0xf8),2)))]=(((2-1)==0x1)),
[((pk[7]("bAVzGAYVGbGAYXYb",(0x9c),5)) .. (pk[7]("VYVqfscscXfsfscV",(0x9c),5)) .. (pk[7]("eqesfbfbfbfDfWcf",(0x9c),5)))]=((1<2)),
[((pk[7]("tesqecfeez",(0x2b),3)) .. (pk[7]("ARGqzceeRz",(0x2b),3)) .. (pk[7]("sbsDfGqbXX",(0x2b),3)) .. (pk[7]("DbDDWYbVfX",(0x2b),3)) .. (pk[7]("sDsYRVYX",(0x2b),3)))]=((not(0x1==0x0))),
[((pk[7]("GzYfGXRzYAYbRRRs",(0x31),4)) .. (pk[7]("GGYADqtqtVtYtYWz",(0x31),4)) .. (pk[7]("DsDqDbtDtttRtbte",(0x31),4)))]=(((0x1+0x0)==0x1)),
[((pk[7]("cWbeVWbAVX",(0x8e),5)) .. (pk[7]("czbfVRbRbD",(0x8e),5)) .. (pk[7]("YVeWeqRARW",(0x8e),5)) .. (pk[7]("YqRfRfRqRX",(0x8e),5)) .. (pk[7]("YsRfRzRX",(0x8e),5)))]=((0x0==0x0)),
[((pk[7]("VDVXGDbDGYGs",(0xc2),2)) .. (pk[7]("RsRDbYbebbYt",(0xc2),2)) .. (pk[7]("YVRWRceteRDX",(0xc2),2)) .. (pk[7]("RDRsRGeDeVDW",(0xc2),2)))]=((0x0==0x0)),
[((pk[7]("ffctffVfcbbs",(0xb5),6)) .. (pk[7]("ssqffbccVYVX",(0xb5),6)) .. (pk[7]("sRqAqeAXAVXt",(0xb5),6)) .. (pk[7]("sqseqeAtAeXA",(0xb5),6)))]=((not(0x1==0x0))),
[((pk[7]("VzbfVXGzbAbb",(0x11),4)) .. (pk[7]("bDVAbAGDReee",(0x11),4)) .. (pk[7]("RARcRfRGeteq",(0x11),4)) .. (pk[7]("RtRzRReseDeA",(0x11),4)))]=((0x0==0x0)),
[((pk[7]("tWztzRqfqeAGXXXtctfeRseR",(0x92),1)) .. (pk[7]("seAWXtDttsWAWDzGGfYRRfRf",(0x92),1)))]=((0x0==0x0)),
[((pk[7]("qActeYbXqzcY",(0x45),3)) .. (pk[7]("czDqVYVAzWRG",(0x45),3)) .. (pk[7]("eWYqVfzzAAsf",(0x45),3)) .. (pk[7]("tWzqYfAzsAfc",(0x45),3)))]=((not(0x1==0x0))),
[((pk[7]("RXRVDzDetWWXWWsR",(0x5d),1)) .. (pk[7]("eGRGststsRAqXsDc",(0x5d),1)) .. (pk[7]("VYbfscqbqsAzXWDb",(0x5d),1)))]=(((2-1)==0x1)),
[((pk[7]("sfRcefYcqf",(0x80),3)) .. (pk[7]("zcAczfVcsf",(0x80),3)) .. (pk[7]("sGRGfYDYYG",(0x80),3)) .. (pk[7]("eGVGqGcGsG",(0x80),3)) .. (pk[7]("GGWGXGDG",(0x80),3)))]=(((0x1+0x0)==0x1)),
[((pk[7]("XztqsqVXAX",(0xbf),3)) .. (pk[7]("DWcqfqYXXX",(0xbf),3)) .. (pk[7]("qXtDzDXzRz",(0xbf),3)) .. (pk[7]("WXqDctRWXz",(0xbf),3)) .. (pk[7]("qDctVWXz",(0xbf),3)))]={range=(0x24*0x2+0x67),behind=(0x4*0x2+0x9)},
[((pk[7]("XWcefWcAfXfWfbce",(0x7e),5)) .. (pk[7]("AcccGDYfYbGDYGYW",(0x7e),5)) .. (pk[7]("zfGRGcGsGXGAYYYf",(0x7e),5)))]={range=(0xb*0x12+0x2),behind=((16+0xc8)-0xc8)},
[((pk[7]("cfVGYeRYDtebtWtbtWzWWqzR",(0x2b),6)) .. (pk[7]("cVVXbsbAbRGGYAYVRVRYeseb",(0x2b),6)))]={range=(0x1c2-0x15e),behind=(0x270-0x260)},
[((pk[7]("qzqVXzAzfDXX",(0xf),2)) .. (pk[7]("cXczXDXWARfs",(0xf),2)) .. (pk[7]("cDccVzVfbtbV",(0xf),2)) .. (pk[7]("cscXcYVbbtbW",(0xf),2)))]={range=(0x17*0x8+0x10),behind=(0x16*0x1+0x2)},
[((pk[7]("sGqzqGXAXc",(0xb4),1)) .. (pk[7]("sYqsqDXRAR",(0xb4),1)) .. (pk[7]("DstRDbWAze",(0xb4),1)) .. (pk[7]("DbDztsWAzc",(0xb4),1)) .. (pk[7]("DGDztXWs",(0xb4),1)))]={range=(0x190-0x12c),behind=((75+0x312)-0x312)},
[((pk[7]("btGVbVYXGR",(0xb8),2)) .. (pk[7]("GDGWbRYsGY",(0xb8),2)) .. (pk[7]("RReVDzDVDA",(0xb8),2)) .. (pk[7]("eWeVDDDttD",(0xb8),2)) .. (pk[7]("ecDtDWDY",(0xb8),2)))]={range=(0x118-0xf0),behind=(0x3c-0x28)}
}
local Dh8Hj={
firstskill={((pk[7]("cDcGcfcfGsebbAGfGzGqGeeX",(0xb3),2))),((pk[7]("AbXeXXctVWRDVDVDVGVqbsbRRb",(0xc7),2))),((pk[7]("DeqRqeqt",(0x5d),5)) .. (pk[7]("Wbqtqctc",(0x5d),5)) .. (pk[7]("DqsVqWtc",(0x5d),5)) .. (pk[7]("DDqzqzsR",(0x5d),5)) .. (pk[7]("zt",(0x5d),5))),((pk[7]("DYRGeGReeesGtRDWDctXtVWq",(0x4f),4))),((pk[7]("eAYsYbRfRDRWRR",(0x3a),4))),((pk[7]("XDXXfAcWfWqfVGVYbGYtbA",(0x92),6))),((pk[7]("zADsDWDXDYttsWtYzYWbWszWzXWf",(0x44),5))),((pk[7]("bcfqftfWfAfWfAfWGWfeVcbqbV",(0x1),5)))},
secondskill={((pk[7]("eqVXGbVGYtDDqzqcXYXRfWeA",(0x1d),3))),((pk[7]("GcefRVtztcWczeztqbDcqVXVXDfG",(0x54),1))),((pk[7]("ffcDcfVsXVAtbfGWGqYcYXRqRXYW",(0x6e),6))),((pk[7]("DYWqWcstsVARAqctcAGqczVWYYYV",(0x98),1))),((pk[7]("WDzWzzztsVsDsYzz",(0x6),6))),((pk[7]("eYYsYAGAYXGGYcYYGeYq",(0x9f),5)) .. (pk[7]("YbcbRfGDYGGGGsGGYq",(0x9f),5))),((pk[7]("tsWRsVqcsqXbWVVVcffVVsVq",(0x9a),1)) .. (pk[7]("WeWWqDqqDsssXRfecqfWbb",(0x9a),1))),((pk[7]("ebYVtYcRGbtRRtzDGzYztqGsYXDq",(0x9f),3)))},
thirdskill={((pk[7]("zqDbDeWbze",(0xcb),5))),((pk[7]("DeRXezeWDAeRsRDXqezYtXWYWDWf",(0x53),4))),((pk[7]("VGfYbYbzGDfYezebRcDY",(0x4),1))),((pk[7]("YWGRRAReRqeDRc",(0x61),6))),((pk[7]("AbbGqtbtXztfVYWRDWAA",(0xed),3))),((pk[7]("cGGcqqWAVDsGebGAesqDRezc",(0xc3),3))),((pk[7]("AWqDXfAscfYDVDbcVeYVGAGG",(0xc1),1))),((pk[7]("YfRDRstcssDXDstDDctbtGWGzssG",(0x55),2)))},
fourthskill={((pk[7]("zzztzYsVzA",(0x14),6)) .. (pk[7]("WRWbzAWYDz",(0x14),6)) .. (pk[7]("WRDbetzRqt",(0x14),6)) .. (pk[7]("ztWYsqsfqf",(0x14),6))),((pk[7]("szzXAGXzbzbVsDesVVtRssscDRcD",(0x3b),3))),((pk[7]("VqfXVtRfeeGXYXet",(0x3),1))),((pk[7]("RbeqefeXzt",(0x82),2)) .. (pk[7]("zVeGeWDADz",(0x82),2)) .. (pk[7]("etReezDXWz",(0x82),2)) .. (pk[7]("eVDVDb",(0x82),2))),((pk[7]("fecAVfGReXbWbDbYRY",(0xc5),2))),((pk[7]("ADqfAbAbXzcXcWVR",(0xbd),1))),((pk[7]("zXzesXqXftVRXtXbXRVW",(0xe),2))),((pk[7]("bsczbbVWeeVAeWceVcbbVeVe",(0x8c),5)))}
}
local ZNzA={
[((pk[7]("VtfeVYfVAVDzqqzzAtARWYfc",(0x92),3)))]=((21+0x2d6)-0x2d6),
[((pk[7]("YsRfRDeVDbscDcDctqDRtYWXqs",(0x5e),2)))]=(0x2*0x2+0xf),
[((pk[7]("GzGXGeYzYVGe",(0x75),6)) .. (pk[7]("XqGGYGbXccRX",(0x75),6)) .. (pk[7]("YtYRYeRqGs",(0x75),6)))]=((17+0x181)-0x181),
[((pk[7]("cqzRYbzqcDVcAzVDYGVAbzqR",(0xc5),3)))]=(18.5*1.0),
[((pk[7]("cqbeVRYzYbRcRt",(0x15),1)))]=(18.6+0x1-0x1),
[((pk[7]("AbsWqYqWsqDbXbscsbXGXc",(0x61),5)))]=(21.5*1.0),
[((pk[7]("VzVRbtGbYsGGbAcYeVesDsDYteeq",(0x44),6)))]=((22+0x1ed)-0x1ed),
[((pk[7]("ztzfzAAWccqcqcAqAYAcARXfVR",(0x7),2)))]=((23+0x77)-0x77),
[((pk[7]("bcffAcVctb",(0xd0),3)) .. (pk[7]("ffWcGfDftc",(0xd0),3)) .. (pk[7]("DcRffVqYXc",(0xd0),3)) .. (pk[7]("ffYcYctc",(0xd0),3)))]=(0x8*0x2+0x3),
[((pk[7]("eDetDtDcWtqetVWGWGWXzYqY",(0x4f),2)) .. (pk[7]("eADcDGDADbzzAYzDWYzczW",(0x4f),2)))]=(0x2d6-0x2c0),
[((pk[7]("XGXRXDzWqXfzAcAbzYeRqtzzcqAq",(0xe),3)))]=(18.3*1.0),
[((pk[7]("bYGGGYeWWsRXRseDRcebeGDGtsWG",(0x75),2)))]=(21.5+0x1-0x1),
[((pk[7]("bGbVGcYbYWRGRetc",(0x9d),2)))]=(24.3+0x0),
[((pk[7]("RbDqecDAtAeAYGzfzYssqsWV",(0xe),6)))]=(23.2+0x0),
[((pk[7]("tsWWWAqGfcszsqseqtqcAeAGXfct",(0x10),2)))]=(0xf*0x1+0x6),
[((pk[7]("AWqGqsqRqcAcAYAYXcGqcefActfR",(0xb4),4)))]=(0xf*0x1+0x6),
[((pk[7]("YtGtbebYYz",(0x20),4)))]=(0x9a-0x8f),
[((pk[7]("GYVqbtbDGsbGDGGqtYebYqRbYRRA",(0x11),4)))]=(17.8+0x1-0x1),
[((pk[7]("VYbtbzVXXYRDRzRtRYGG",(0x6d),6)))]=(0xac-0x92),
[((pk[7]("AGfDXfXecccRbq",(0xf0),2)))]=(22.3+0x1-0x1),
[((pk[7]("sDtVzDWfzXfDqWzRsRsX",(0x83),4)))]=(21.7+0x0),
[((pk[7]("DWWAWWzcWcWVWRsctVXsstsq",(0xd5),5)))]=(0x12f-0x11d),
[((pk[7]("eGRDRVeDeRsfWVDztttAtftf",(0x4b),4)))]=(25.7+0x0),
[((pk[7]("YRtsDAtDzczeqWsDsqzsszfffWcD",(0x69),1)))]=(15.7+0x1-0x1),
[((pk[7]("befYVeRRfqYYYtee",(0xfd),1)))]=(19.5+0x0),
[((pk[7]("fYcDfeGc",(0xea),2)) .. (pk[7]("fzcXcsce",(0xea),2)) .. (pk[7]("ctVYRXVc",(0xea),2)) .. (pk[7]("fRcXcqcc",(0xea),2)) .. (pk[7]("ccVc",(0xea),2)))]=(18.5*1.0),
[((pk[7]("bfcsfYccYWVYfYfqfV",(0xff),5)))]=(24.8+0x0),
[((pk[7]("bYbbGXYsGD",(0x8a),6)) .. (pk[7]("bfbqGDbXfY",(0x8a),6)) .. (pk[7]("bfcqXbGfYb",(0x8a),6)) .. (pk[7]("bbbXGeYWRW",(0x8a),6)))]=(18.7+0x1-0x1),
[((pk[7]("GqGtGAeWWcRbRteqeWDDeRDVDcsz",(0x70),2)))]=(20.7+0x1-0x1),
[((pk[7]("czcYcbVeGbDWbADcbRYcYzeG",(0xac),2)))]=(18.5*1.0),
[((pk[7]("AGbVGfGXYXtXztGeAYtc",(0x62),3)))]=(0xc*0x1+0xa),
[((pk[7]("DsDRDqtYtcWYzAWs",(0x28),6)))]=(0x126-0x111)
}
if pk[6](pk[10][3])~=1922668461 then error(0xba69) end
local _mn0={
firstskill=(0xa9-0xa9),
secondskill=((0+0x86)-0x86),
thirdskill=(0x62-0x62),
fourthskill=(0x0-0x0)
}
if pk[6](pk[10][4])~=981375323 then error(0x78ed) end
local fZpy={
[((pk[7]("WqWRWqsqzfqt",(0x18),6)) .. (pk[7]("RteqWfzAsVss",(0x18),6)) .. (pk[7]("RVetefeYDXDR",(0x18),6)) .. (pk[7]("RzeseYDWDGtq",(0x18),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("tYtceAefesDVDzDVWztzzDWX",(0x5f),2)) .. (pk[7]("tGWzWWWYztzAsDsXqDqbAtAV",(0x5f),2)))]=((0x0==0x0)),
[((pk[7]("VAVeVAGAbcYW",(0x97),6)) .. (pk[7]("AWXAVcbXGbGq",(0x97),6)) .. (pk[7]("AsXzXcXRfffe",(0x97),6)) .. (pk[7]("AVAeXGfsfVcz",(0x97),6)))]=((0x0==0x0)),
[((pk[7]("qVXcXAADfXcsbebc",(0xca),1)) .. (pk[7]("stXezsWRYbYARfef",(0xca),1)) .. (pk[7]("tcWbzezAGsYRRWeq",(0xca),1)))]=(((2-1)==0x1)),
[((pk[7]("DDtADetAWetezGzz",(0x53),2)) .. (pk[7]("sWscqtqVAtqYzVzG",(0x53),2)) .. (pk[7]("zesVqDqqqXqeAGAR",(0x53),2)))]=((not(0x1==0x0))),
[((pk[7]("cftqcDzGXcqsttbG",(0x64),3)) .. (pk[7]("eGADbseccYXDXtDY",(0x64),3)) .. (pk[7]("VGADRsWfRGqDqsDf",(0x64),3)))]=((0x0==0x0)),
[((pk[7]("GqYVGcRqYfYYeDRAeADDWeze",(0x33),4)) .. (pk[7]("DfDbDetztbtcteWqWcWRzfzf",(0x33),4)))]=((not(0x1==0x0))),
[((pk[7]("WfqfVcffXcff",(0x50),3)) .. (pk[7]("RYGGeccctfec",(0x50),3)) .. (pk[7]("DGzGfGWGsGqY",(0x50),3)) .. (pk[7]("XGzGRGsGDGWG",(0x50),3)))]=(((2-1)==0x1)),
[((pk[7]("RVRtDtesDY",(0x5c),6)) .. (pk[7]("YbRceYeXDR",(0x5c),6)) .. (pk[7]("VcbtbfGtYq",(0x5c),6)) .. (pk[7]("VVbXbYGqYD",(0x5c),6)) .. (pk[7]("bWGtGqYD",(0x5c),6)))]=((1<2)),
[((pk[7]("qYWfWtYqqfVYRDfsccRGAtDs",(0xdc),3)) .. (pk[7]("RGGfAsDDXGcfesbDYGsfqsYt",(0xdc),3)))]=((not(0x1==0x0))),
[((pk[7]("tDeGXccsctXG",(0xa4),3)) .. (pk[7]("YqAfWcfqeDDY",(0xa4),3)) .. (pk[7]("bsGfzGzDVsVc",(0xa4),3)) .. (pk[7]("tsRftGsDbsDf",(0xa4),3)))]=(((2-1)==0x1)),
[((pk[7]("tcRtYeAADDGfGWXbbqXYXXfe",(0x57),3)) .. (pk[7]("AfGtfVYzYsbYXAqeGDYcsWqV",(0x57),3)))]=(((2-1)==0x1)),
[((pk[7]("ttWAtqztWs",(0x7f),4)) .. (pk[7]("tDWztcWczz",(0x7f),4)) .. (pk[7]("scqcqRAtAq",(0x7f),4)) .. (pk[7]("sYqDqcAtqe",(0x7f),4)) .. (pk[7]("sRseqAAt",(0x7f),4)))]=(((2-1)==0x1)),
[((pk[7]("sDsYqssfqqqD",(0xe5),5)) .. (pk[7]("qXqbsqsYtGDG",(0xe5),5)) .. (pk[7]("tYtRtetVtttq",(0xe5),5)) .. (pk[7]("DVtctqtYtttW",(0xe5),5)))]=((0x0==0x0)),
[((pk[7]("GRYXGRRRRteV",(0x6f),6)) .. (pk[7]("fVcRYtYeezRY",(0x6f),6)) .. (pk[7]("fecYceVcbDbX",(0x6f),6)) .. (pk[7]("fbccceVAbfbe",(0x6f),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("GXGVRzReeWDXDWWR",(0x3d),1)) .. (pk[7]("YGGGVtVtVRsqqsAc",(0x3d),1)) .. (pk[7]("fWcRVWbfbzsWqWAz",(0x3d),1)))]=((0x0==0x0)),
[((pk[7]("XbXXqsqAqWAfAtAfftXtfRfq",(0x1),2)) .. (pk[7]("XfXVfqfcfYcbVzVbVYbAbeGf",(0x1),2)))]=(((0x1+0x0)==0x1)),
[((pk[7]("fDqfAWVbeqVYqXce",(0x47),3)) .. (pk[7]("GssYsAARttfczXWR",(0x47),3)) .. (pk[7]("bsXYWAGeYDDczWbb",(0x47),3)))]=(((0x1+0x0)==0x1)),
[((pk[7]("WWWezWWAzXzWqbseqtqtDfDD",(0xd6),5)) .. (pk[7]("XeXGXRXXXsXWDfDbDeDqDXtf",(0xd6),5)))]=((0x0==0x0)),
[((pk[7]("fqfRfqVqcfbt",(0xb8),6)) .. (pk[7]("stqqffcAVVVs",(0xb8),6)) .. (pk[7]("sfseqsAtAXAR",(0xb8),6)) .. (pk[7]("sbsGqVAzAbXA",(0xb8),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("WDzAWezAsezeqGqz",(0x33),2)) .. (pk[7]("AsAXXtXVftXYqVqG",(0x33),2)) .. (pk[7]("AWAfXtXDXGfsfAct",(0x33),2)))]=((0x0==0x0)),
[((pk[7]("RVeXRVRReeeVRzeX",(0xb2),5)) .. (pk[7]("etetVfVDVzbfbWbt",(0xb2),5)) .. (pk[7]("VtVGVzbGbcbGbAbz",(0xb2),5)))]=((1<2)),
[((pk[7]("WbeqWYqXte",(0xc7),3)) .. (pk[7]("qVXqRYWXDe",(0xc7),3)) .. (pk[7]("qeeDqffzcb",(0xc7),3)) .. (pk[7]("DeGDYctWVb",(0xc7),3)) .. (pk[7]("VDecsWVb",(0xc7),3)))]=(((0x1+0x0)==0x1)),
[((pk[7]("eVtctADDWX",(0x6a),1)) .. (pk[7]("ebtRtVDfzD",(0x6a),1)) .. (pk[7]("bWqsstqDAD",(0x6a),1)) .. (pk[7]("bbsRqcqfAY",(0x6a),1)) .. (pk[7]("besYqAqA",(0x6a),1)))]=((0x0==0x0)),
[((pk[7]("WXWVszseqWAXAWfR",(0x9d),1)) .. (pk[7]("zGWGDtDtDRWqzzGc",(0x9d),1)) .. (pk[7]("ADXeDWtVtWWDzeGY",(0x9d),1)))]=(((2-1)==0x1)),
[((pk[7]("VfGtbtGRGq",(0xc1),2)) .. (pk[7]("bXbcbqGbGs",(0xc1),2)) .. (pk[7]("RAeteVDteY",(0xc1),2)) .. (pk[7]("RfRceceXDq",(0xc1),2)) .. (pk[7]("RYeceRDX",(0xc1),2)))]=(((2-1)==0x1)),
[((pk[7]("XtfXfDfXVDcDVYVs",(0xe2),2)) .. (pk[7]("bsbXGWGbYWGRVbVY",(0xe2),2)) .. (pk[7]("bqbsbYGfGbYsYVRW",(0xe2),2)))]=((0x0==0x0)),
[((pk[7]("tfAqzDRGbcDsXtDG",(0xd4),3)) .. (pk[7]("XGADtsWcqYWDttbY",(0xd4),3)) .. (pk[7]("AGADXsffzGDDDsbf",(0xd4),3)))]=((not(0x1==0x0))),
[((pk[7]("fsccRGAtDs",(0xdc),3)) .. (pk[7]("eqtcWGttts",(0xdc),3)) .. (pk[7]("RDcGccbqfD",(0xdc),3)) .. (pk[7]("zDRGXfqstD",(0xdc),3)) .. (pk[7]("DGsfWsXD",(0xdc),3)))]=((1<2)),
[((pk[7]("csbbbsYRGtYAeYeetXtqqRXf",(0xc),1)) .. (pk[7]("GcRfeVfRftcGVcbbsAsAqqAe",(0xc),1)))]=(((2-1)==0x1)),
[((pk[7]("DqtcsGqVARAfXeffXececWVb",(0xbe),6)) .. (pk[7]("DftXtYWzWVzXsqsfseqYAtAf",(0xbe),6)))]=((not(0x1==0x0))),
[((pk[7]("zezbtftVtAWGWqWGsqzqqWsc",(0x3d),2)) .. (pk[7]("zbsDsbqzqqqcAzARXtXXfzfG",(0x3d),2)))]=((1<2)),
[((pk[7]("AYXAAYfYfDcc",(0xd0),6)) .. (pk[7]("WczYXDXRcWfG",(0xd0),6)) .. (pk[7]("WbzAsDsbseqA",(0xd0),6)) .. (pk[7]("WezszRsAqXqb",(0xd0),6)))]=((not(0x1==0x0))),
[((pk[7]("VeGzeADstftWWczWWcsczGqq",(0x14),6)) .. (pk[7]("bfGWGqGYYARDRYefeYDXDbtW",(0x14),6)))]=(((2-1)==0x1)),
[((pk[7]("VAbVRYebDeDcWDWcWDsDzzsG",(0x1d),6)) .. (pk[7]("VXbXbbGqYsYfRARGezefDWDc",(0x1d),6)))]=((pk[7]("qzAzAzcVfqbRbR",(0xd2),1)))
}
if(((1619*2131+6)%64)>=0x40)then end
local DWY={
[((pk[7]("YcYqYARcRqRYReRDRWeVeV",(0x8a),5)))]=((1<2)),
[((pk[7]("bqGzYDYDYGRfeseVDtDAtD",(0x18),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("fXfRcqcqVWVAVVbsbYGfGR",(0xf9),2)))]=((not(0x1==0x0))),
[((pk[7]("XtXXXGfAfGctcqceVfbzbc",(0xe),2)))]=(((0x1+0x0)==0x1)),
[((pk[7]("YqRseefRfWcAVDbbsfqRqV",(0xe),1)))]=(((2-1)==0x1)),
[((pk[7]("qzqGAAXDXXfzfXcfcGVsVb",(0x7d),6)))]=((not(0x1==0x0))),
[((pk[7]("zYsDsAsssGqWqqqVqeAzAY",(0x6a),4)))]=((0x0==0x0)),
[((pk[7]("RzeGeReDezeVetfsfcfRfY",(0x15),5)))]=(((0x1+0x0)==0x1)),
[((pk[7]("AfAeXGfDfVcqcbVbbDbcGD",(0x68),6)))]=((1<2)),
[((pk[7]("ctVDbqsDqGAYAtXqDttGWY",(0x52),1)))]=((0x0==0x0)),
[((pk[7]("GGGzYDRtetfbcVczVWbcsG",(0xf5),1)))]=((1<2)),
[((pk[7]("bfbeGRGRYYYYRzRbeAeYDA",(0xc1),2)))]=(((2-1)==0x1)),
[((pk[7]("GVGGYqYVYbRWRXRGRVeDef",(0xf7),4)))]=((not(0x1==0x0))),
[((pk[7]("bzbAbqbVGtGYGcYqYzYYRA",(0xe0),4)))]=(((0x1+0x0)==0x1)),
[((pk[7]("YWRWecfGcRcbVzbbseqRqD",(0xf),1)))]=((not(0x1==0x0))),
[((pk[7]("WAWYzWsDsAqDqbAtAfXsXV",(0xae),6)))]=((0x0==0x0)),
[((pk[7]("YbYGRsRARXeseseRDtDDDR",(0x8),4)))]=((not(0x1==0x0))),
[((pk[7]("fcYVVbRsGqDAXXfDztzWVz",(0x4f),3)))]=(((2-1)==0x1)),
[((pk[7]("DztDtVWtWbWRzAszsVqAqb",(0xcd),6)))]=(((2-1)==0x1)),
[((pk[7]("DbDbtVtRWDWVzqzfsssXqW",(0x75),2)))]=(((0x1+0x0)==0x1)),
[((pk[7]("DfDfDRtXtftYWXWcWGzAzs",(0x35),4)))]=((not(0x1==0x0))),
[((pk[7]("qbAAXDXqfDfGcqcVVXbtbq",(0x73),6)))]=(((0x1+0x0)==0x1)),
[((pk[7]("tcWtzDWezVstsXqWqqqbAX",(0x60),2)))]=(((2-1)==0x1)),
[((pk[7]("WcWXzWzVsWsVqtqqqGAWAR",(0x59),2)))]=((1<2)),
[((pk[7]("qXqsqfAqAzAzAtAcXbXYXb",(0xcb),5)))]=((not(0x1==0x0))),
[((pk[7]("WqWbWbzczbsssAsRqqqYAV",(0x5d),2)))]=(((2-1)==0x1)),
[((pk[7]("WfzbGXGVYGRGeGfeftcYVe",(0xd9),1)))]=((not(0x1==0x0))),
[((pk[7]("qqqeAXXzXtXeXefXfRcAVz",(0x24),2)))]=(((0x1+0x0)==0x1))
}
if pk[6](pk[10][1])~=1642772514 then error(0xb930) end
local DvHS={
[((pk[7]("ARAWXtDetWWYWWztGsYzRV",(0x93),1)))]=((0x0==0x0)),
[((pk[7]("VAbcsRsfqzAsXGDctftXWs",(0x5b),1)))]=(((0x1+0x0)==0x1))
}
local FMlD={
[((pk[7]("XbftfWfqfVfGczcbcGVcVR",(0xa8),4)))]=(1.8+0x1-0x1),
[((pk[7]("tzWYWcWVWWWsWzzfzczezA",(0x6d),5)))]=(1.9+0x1-0x1),
[((pk[7]("RReYeeDADRtztbWsWezWzG",(0x8b),2)))]=(0.5*1.0),
[((pk[7]("eAWDRWVGeRzfYVbsRAYDRW",(0xe),3)))]=(1.0+0x1-0x1),
[((pk[7]("YbYqYAYfRfRzRDRXRAeYeb",(0x9),5)))]=(0.4+0x0),
[((pk[7]("DWDbDYtXWXWczfzVsfsYqq",(0xd3),6)))]=(0.6+0x0),
[((pk[7]("fsfffcczctcGcGVXVsVcVe",(0xb1),4)))]=(0.6*1.0),
[((pk[7]("seqWqXqfqRAtAfAVXsXAft",(0x7c),4)))]=(0.5*1.0),
[((pk[7]("zbssseqsqbAsXsXYfsfYcD",(0x98),6)))]=(0.9*1.0),
[((pk[7]("VcVYVzbfbqbfbRbWbAsbsc",(0xb2),5)))]=(0.6+0x0),
[((pk[7]("zbztztzDGbGzGYGqGzYVYe",(0x79),5)))]=(0.8*1.0),
[((pk[7]("DbDbtWtfteWtWtWRzWzfzc",(0x38),4)))]=(0.7*1.0)
}
local _wej={
[((pk[7]("qYYcDqztYe",(0x4),3)) .. (pk[7]("DYebfqttAY",(0x4),3)) .. (pk[7]("XYVfRqWtAY",(0x4),3)) .. (pk[7]("VcAXttDY",(0x4),3)))]=((1<2))
}
if pk[6](pk[10][2])~=1388681906 then error(0xf51b) end
local function hIL0T(CYD)
if(((3413*937+5)%54)>=0x36)then end
local XIXMB={}
for _iJwsH,_QCka in pairs(game.Players:GetPlayers())do
if _QCka~=eEH9 then
local _Dcej=_QCka.Character
if(((3889*2297+2)%85)==0x3e)then end
if _Dcej then
local _fb1Y=_Dcej:FindFirstChild(((pk[7]("cccbcGVsbfbzbWRA",(0xca),2)) .. (pk[7]("fccWVVGWVqbtbfYG",(0xca),2))))
if pk[6](pk[10][3])~=1922668461 then error(0xef4e) end
if _fb1Y and(_fb1Y.Position-_kgw.Position).Magnitude<=CYD then
table.insert(XIXMB,_QCka)
end
end
end
end
return XIXMB
end
if pk[6](pk[10][4])~=981375323 then error(0x3dda) end
local function pUba(_vUW,_M6Oy)
local Q30jW=_vUW.CFrame.lookVector
if(((3825*2397+6)%34)==0xb)then end
local _Tni=(_M6Oy.Position-_vUW.Position).unit
if(((2022*1032+3)%75)==0x3f)then end
return Q30jW:Dot(_Tni)>(0.5+0x1-0x1)
end
local function AlqC()
local _eMReY=tick()
if(((3053*1517+5)%11)>=0xb)then end
if _eMReY-jR7Yc<(0.1+0x1-0x1)then
return
end
local MvYlp=hIL0T(aacX)
for Mix,_yAv in pairs(MvYlp)do
local HBSfa=_yAv.Character
if(((1752*336+5)%95)==0x16)then end
if HBSfa then
local _SvYyx=HBSfa:FindFirstChild(((pk[7]("YfRAeqeYecDRteeb",(0x44),6)) .. (pk[7]("RfReRXYeDGtDtcDq",(0x44),6))))
if _SvYyx then
if(n7Tk==((pk[7]("ccctcs",(0x29),5)))or pUba(_kgw,_SvYyx))then
for JCeVz,W07T in pairs(HBSfa:FindFirstChildOfClass(((pk[7]("DtDfDzVVbqWGDAWG",(0x57),3)))):GetPlayingAnimationTracks())do
local _oQM=W07T.Animation.AnimationId
if(((2560*2995+1)%17)==0x9)then end
local _DsIb=cGgO[_oQM]
if _DsIb then
local yzd2=(type(_DsIb)==((pk[7]("XDADcGcXcY",(0x7c),5)))and _DsIb.behind)or(0x251-0x23f)
if(((3370*3205+2)%13)>=0xd)then end
local uAvT=_SvYyx.Position-_SvYyx.CFrame.lookVector*yzd2+Vector3.new(math.random(-(0x35f-0x35e),(0x1f4-0x1f3)),(0x2f0-0x2f0),math.random(-(0x354-0x353),(0x5b-0x5a)))
_kgw.CFrame=CFrame.new(uAvT)
if pk[6](pk[10][1])~=1642772514 then error(0xd86b) end
jR7Yc=_eMReY
if pk[6](pk[10][2])~=1388681906 then error(0x6830) end
return
end
end
end
end
end
end
end
if(((3612*665+3)%79)==0x10)then end
local _QvM=game:GetService(((pk[7]("bfcWfVbWbbVcVRbGbtVV",(0x9),5))))
local function wpqM()
if(((3827*855+4)%52)==0xe)then end
local _Cq6Fq
_Cq6Fq=_QvM.Heartbeat:Connect(function()
if wIPCw then
AlqC()
else
_Cq6Fq:Disconnect()
end
end)
end
if pk[6](pk[10][3])~=1922668461 then error(0xc89f) end
local function _fX5(Iy1)
if pk[6](pk[10][4])~=981375323 then error(0xa1b9) end
j2M=Iy1
if(((2259*1871+2)%65)==0x31)then end
_kgw=j2M:WaitForChild(((pk[7]("YYYfYXDb",(0xa5),2)) .. (pk[7]("YVYGYYRq",(0xa5),2)) .. (pk[7]("GVYAYYDt",(0xa5),2)) .. (pk[7]("GVYzRbDz",(0xa5),2))))
if pk[6](pk[10][1])~=1642772514 then error(0x6fb9) end
if wIPCw then
wpqM()
end
end
eEH9.CharacterAdded:Connect(_fX5)
if pk[6](pk[10][2])~=1388681906 then error(0x44e1) end
local function M5o(XzqAO)
if(((2299*347+5)%76)>=0x4c)then end
local _p6R=XzqAO:FindFirstChildOfClass(((pk[7]("qcAXXAXRXVfeVDXG",(0xc3),6))))
if _p6R then
for u0K,mGk in pairs(_p6R:GetPlayingAnimationTracks())do
if fZpy[mGk.Animation.AnimationId]then
return fZpy[mGk.Animation.AnimationId]
end
end
end
return(((0x1-0x1)==0x2))
end
local function _jsXO(O0o,q3N,iXl)
local OFD=q3N.Character
if pk[6](pk[10][3])~=1922668461 then error(0x9c18) end
if OFD then
local xGkN=OFD:FindFirstChild(((pk[7]("bVbGbYGqYcYsYzDX",(0xa9),2)) .. (pk[7]("VVbzGbRzGAYWYceY",(0xa9),2))))
if pk[6](pk[10][4])~=981375323 then error(0xccd4) end
local _SJD=O0o.Character:FindFirstChild(((pk[7]("esGGYbYWYRGW",(0xa0),5)) .. (pk[7]("YqYYRsYGYeYc",(0xa0),5)) .. (pk[7]("RGYfGsGX",(0xa0),5))))
if pk[6](pk[10][1])~=1642772514 then error(0x6666) end
if xGkN and _SJD then
local GG5C=xGkN.CFrame.lookVector*-iXl
if pk[6](pk[10][2])~=1388681906 then error(0xdb16) end
_SJD.CFrame=CFrame.new(xGkN.Position+GG5C,xGkN.Position)
end
end
end
if pk[6](pk[10][3])~=1922668461 then error(0xc3d4) end
local function EByU(_N2Sy,rhq3)
local G6exG=_N2Sy.Character
if G6exG then
local _NElQj=_N2Sy.Backpack
if pk[6](pk[10][4])~=981375323 then error(0xb730) end
local pvQJ=workspace:FindFirstChild(((pk[7]("btGVRqeY",(0xc6),3))))
if pk[6](pk[10][1])~=1642772514 then error(0x15a5) end
if _NElQj and pvQJ then
for Qas,_vSJ in pairs(Dh8Hj[rhq3])do
local y0Un=_NElQj:FindFirstChild(_vSJ)or G6exG:FindFirstChild(_vSJ)
if y0Un then
G6exG.Humanoid:EquipTool(y0Un)
if pk[6](pk[10][2])~=1388681906 then error(0x4696) end
local c7EF={
[(0x1b-0x1a)]={
[((pk[7]("AecGRYbVsbDV",(0x21),3)))]=((0x0==0x0)),
[((pk[7]("tYzWcbGW",(0x49),3)))]=((pk[7]("VztcYeVqscYDYXcYWt",(0x1a),3)))
}
}
game:GetService(((pk[7]("ssXYAeXWAYXXXt",(0xf4),5)))).LocalPlayer.Character.Communicate:FireServer(unpack(c7EF))
wait((0.02+0x1-0x1))
if(((2909*3537+3)%29)==0x1)then end
local uDhh={
[(0x9c-0x9b)]={
[((pk[7]("YzYtRfGc",(0x75),6)))]=((pk[7]("DcDsDGeG",(0x47),6)) .. (pk[7]("efDXtzez",(0x47),6)) .. (pk[7]("DtDzectb",(0x47),6)) .. (pk[7]("eVttDftq",(0x47),6))),
[((pk[7]("qXAXAYAefqAG",(0xd8),6)))]=((not(0x1==0x0)))
}
}
game:GetService(((pk[7]("YeRRtsttzRzGzW",(0x63),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(uDhh))
G6exG.Humanoid:UnequipTools()
if pk[6](pk[10][3])~=1922668461 then error(0xb75a) end
if ZNzA[_vSJ]then
_mn0[rhq3]=tick()
if(((3568*900+2)%56)>=0x38)then end
wait(ZNzA[_vSJ])
end
end
end
end
end
end
local function _xOvb(Q0ZA)
if pk[6](pk[10][4])~=981375323 then error(0x3d31) end
local MyWW=game:GetService(((pk[7]("AAqeqtqsseqqqX",(0x63),5)))):GetPlayers()
local _v6m7=nil
local J8Qe=math.huge
if pk[6](pk[10][1])~=1642772514 then error(0x4d08) end
for vjX,QJm in pairs(MyWW)do
local CIx3Z=string.len(QJm.Name)+string.len(Q0ZA)-(0x2*0x1+0x0)*string.len(QJm.Name:sub((0x33d-0x33c),string.len(Q0ZA)))
if CIx3Z<J8Qe then
J8Qe=CIx3Z
if pk[6](pk[10][2])~=1388681906 then error(0xc4f4) end
_v6m7=QJm
end
end
if pk[6](pk[10][3])~=1922668461 then error(0xe921) end
return _v6m7
end
if(((3143*750+1)%74)>=0x4a)then end
local function _vPHL()
if pk[6](pk[10][4])~=981375323 then error(0xe2df) end
local wvw=game:GetService(((pk[7]("ftAVXVAXfDXfXG",(0xcd),4)))).LocalPlayer
if pk[6](pk[10][1])~=1642772514 then error(0x96f6) end
local JHsKY
while((1<2))do
wait((0.02*1.0))
if M8V then
JHsKY=M8V
else
if(((2487*3317+1)%19)>=0x13)then end
if not JHsKY or not JHsKY.Character or not JHsKY.Character:FindFirstChild(((pk[7]("GeVXbsGq",(0x13),4)) .. (pk[7]("VcVYbfGW",(0x13),4)) .. (pk[7]("GqVYbWbW",(0x13),4)) .. (pk[7]("GXbbVebW",(0x13),4))))or JHsKY.Character:FindFirstChildOfClass(((pk[7]("AVAVXtXfXfXGXcAc",(0xed),5)))).Health<=(0x44-0x44)then
local O1i=game:GetService(((pk[7]("fRcAcWVeVDbsVt",(0xa6),6)))):GetPlayers()
if pk[6](pk[10][2])~=1388681906 then error(0xded3) end
repeat
JHsKY=O1i[math.random(((1+0x15)-0x15),#O1i)]
until JHsKY~=wvw and JHsKY.Character and JHsKY.Character:FindFirstChild(((pk[7]("GqeqtRDX",(0x65),1)) .. (pk[7]("RzRetVDW",(0x65),1)) .. (pk[7]("YeRetGtW",(0x65),1)) .. (pk[7]("YYRtDttW",(0x65),1))))and(not DD68 or not wvw:IsFriendsWith(JHsKY.UserId))
end
end
if not wvw.Character or not wvw.Character:FindFirstChild(((pk[7]("fcAtARXeXXXbfAcD",(0xcd),4)) .. (pk[7]("XeAXAGAGcqfcXYfD",(0xcd),4))))then
repeat wait()until wvw.Character and wvw.Character:FindFirstChild(((pk[7]("btfccAVXceVz",(0xf5),4)) .. (pk[7]("cDcVbtcccRcR",(0xf5),4)) .. (pk[7]("VccYctcs",(0xf5),4))))
end
if pk[6](pk[10][3])~=1922668461 then error(0x80cd) end
local function _tleez()
local _rVVlQ=tick()+(0xd0-0xcf)
while tick()<_rVVlQ do
_jsXO(wvw,JHsKY,(0xa*0x1+0x3))
wait((0.02+0x1-0x1))
end
end
if(((1314*125+3)%28)==0x15)then end
if M5o(JHsKY.Character)then
_tleez()
else
_jsXO(wvw,JHsKY,(0x51-0x4e))
if pk[6](pk[10][4])~=981375323 then error(0x6b2c) end
local _hFG2Z={
[(0x157-0x156)]={
[((pk[7]("tqDfceGD",(0x4b),3)))]=((pk[7]("zttYWttfsRWVzWzYzV",(0x79),4))),
[((pk[7]("XVfVcDcWVffe",(0xb5),6)))]=((not(0x1==0x0)))
}
}
if pk[6](pk[10][1])~=1642772514 then error(0xde01) end
game:GetService(((pk[7]("zDzeWXsDscAYAt",(0x92),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(_hFG2Z))
if pk[6](pk[10][2])~=1388681906 then error(0x1811) end
local wg3t={
[(0x2f8-0x2f7)]={
[((pk[7]("tzeDDzeY",(0x56),4)))]=((pk[7]("csXfzeXD",(0x4b),3)) .. (pk[7]("RqffVefD",(0x4b),3)) .. (pk[7]("tqsfsGDW",(0x4b),3)) .. (pk[7]("fqWcXeRW",(0x4b),3))),
[((pk[7]("zYDGzsWDqDsV",(0x82),1)))]=(((2-1)==0x1))
}
}
if(((1998*2458+3)%74)==0x21)then end
game:GetService(((pk[7]("AtsfXAXzcffWcD",(0xc1),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(wg3t))
local axC2=tick()
if SEVh and(axC2-_mn0[((pk[7]("WtWzteWzWXWYzVstszsf",(0x83),4)))]>=ZNzA[Dh8Hj.firstskill[(0x1a-0x19)]])then
coroutine.wrap(EByU)(wvw,((pk[7]("sqsGqAqbqVADAfXDfDfV",(0x8),2))))
if pk[6](pk[10][3])~=1922668461 then error(0x3c6b) end
_mn0[((pk[7]("bqbGGAGbGVYDYfRDeDeV",(0x98),2)))]=axC2
end
if _bKzea and(axC2-_mn0[((pk[7]("DbtDttDDDWDYtqDfDcztzA",(0x42),5)))]>=ZNzA[Dh8Hj.secondskill[(0x170-0x16f)]])then
coroutine.wrap(EByU)(wvw,((pk[7]("VYbRbbbVbGVbbeVWVeVeVG",(0xf),5))))
if(((625*2641+1)%93)==0x48)then end
_mn0[((pk[7]("teWAzDzqzssVsXsYADAqqR",(0x27),2)))]=axC2
end
if Sqqm and(axC2-_mn0[((pk[7]("VebRttWDcWeWRsssAXbX",(0xf),3)))]>=ZNzA[Dh8Hj.thirdskill[(0x28-0x27)]])then
coroutine.wrap(EByU)(wvw,((pk[7]("sqAeqcszWGDXsDtbzqcR",(0x26),3))))
_mn0[((pk[7]("XDXXftfAfqcbcsVsVGVX",(0xdd),2)))]=axC2
end
if BTB and(axC2-_mn0[((pk[7]("bWVfGeYeYsebeqtWDqzzzR",(0x1e),1)))]>=ZNzA[Dh8Hj.fourthskill[(0x1dc-0x1db)]])then
coroutine.wrap(EByU)(wvw,((pk[7]("WXqbqWAfXcAffDfYbDVDYz",(0xb1),1))))
if pk[6](pk[10][4])~=981375323 then error(0x7054) end
_mn0[((pk[7]("YAGWYeYqYDGcRYeDeteceR",(0x26),5)))]=axC2
end
end
end
end
if pk[6](pk[10][1])~=1642772514 then error(0x1ab7) end
local function J7F(_qbCoH,_pOg)
local _FEa=game:GetService(((pk[7]("GsRbtbtsDqWtzq",(0x5e),1)))).LocalPlayer
local ImQT=_FEa.Character or _FEa.CharacterAdded:Wait()
local SoWxa=ImQT:WaitForChild(((pk[7]("cfVDbsVeVRRW",(0xce),2)) .. (pk[7]("czceVAGVbeGt",(0xce),2)) .. (pk[7]("VtVVGWYV",(0xce),2))))
if(((3489*2910+5)%18)==0xf)then end
local YTVv5=_qbCoH.Character
if YTVv5 then
local v3SBs=YTVv5:FindFirstChild(((pk[7]("XYqqAWXzAbAe",(0xc1),4)) .. (pk[7]("qGAAXYAqAVAV",(0xc1),4)) .. (pk[7]("XqAcqYAD",(0xc1),4))))
if v3SBs then
local _dZhZy=(SoWxa.Position-v3SBs.Position).Magnitude
return(pk[9])({18,1,18,2,16},{},_dZhZy,_pOg)
end
end
return(((0x1-0x1)==0x2))
end
if(((2294*1897+6)%94)>=0x5e)then end
local function ITzkZ()
local _iDD=game:GetService(((pk[7]("RecRGGRGsVebtb",(0xe1),3)))).LocalPlayer
if pk[6](pk[10][2])~=1388681906 then error(0xeeda) end
local UuIpk=_iDD.Character or _iDD.CharacterAdded:Wait()
if pk[6](pk[10][3])~=1922668461 then error(0xecd2) end
for Qffu,loBM in pairs(UuIpk.Humanoid:GetPlayingAnimationTracks())do
local gLOF9=loBM.Animation.AnimationId:match(((pk[7]("szDcsXqz",(0x64),4))))
if pk[6](pk[10][4])~=981375323 then error(0xad59) end
if DWY[gLOF9]or DvHS[gLOF9]or FMlD[gLOF9]then
return((not(0x1==0x0)))
end
end
return((2<1))
end
local function _k5Z()
local i4qsl=game:GetService(((pk[7]("DezRWsstsRAGAW",(0x93),1)))).LocalPlayer
if(((1283*1580+6)%36)==0x23)then end
local lxn=i4qsl.Character or i4qsl.CharacterAdded:Wait()
if pk[6](pk[10][1])~=1642772514 then error(0x9690) end
for n1Dit,DtW in pairs(lxn.Humanoid:GetPlayingAnimationTracks())do
local v9p=DtW.Animation.AnimationId:match(((pk[7]("eDeDbRDs",(0xcf),2))))
if _wej[v9p]then
return(((0x1+0x0)==0x1))
end
end
return((2<1))
end
if pk[6](pk[10][2])~=1388681906 then error(0xf7a8) end
local function qOPIP()
local _vXN=game:GetService(((pk[7]("zVztztzVqzqbAe",(0x88),1))))
if(((2722*1788+3)%97)==0x1c)then end
for veQ,kVP8Y in pairs(_vXN:GetPlayers())do
if kVP8Y~=_vXN.LocalPlayer then
local Of7t=((not(0x0==0x0)))
if n7Tk==((pk[7]("fecRVs",(0x86),6)))then
Of7t=J7F(kVP8Y,(0xf*0x3+0x5))
end
if pk[6](pk[10][3])~=1922668461 then error(0x13b2) end
if Of7t then
local BtxJ=kVP8Y.Character
if BtxJ then
for Byzr5,_jpET in pairs(BtxJ.Humanoid:GetPlayingAnimationTracks())do
local ltUB=_jpET.Animation.AnimationId:match(((pk[7]("bGGGDRYf",(0x44),6))))
if not ITzkZ()then
if DWY[ltUB]then
local nQT={
[((1+0x2ad)-0x2ad)]={
[((pk[7]("RtfbRqeY",(0x76),3)))]=((pk[7]("cGVqVDbAcYGeGsbz",(0x8f),6))),
[((pk[7]("tDWbsG",(0x61),2)))]=Enum.KeyCode.F
}
}
game:GetService(((pk[7]("DsWDfYzfcqctWR",(0xd4),3)))).LocalPlayer.Character.Communicate:FireServer(unpack(nQT))
if(((675*923+5)%62)>=0x3e)then end
wait((0.45+0x1-0x1))
if(((1045*410+5)%42)==0x18)then end
local nQT={
[((1+0xcd)-0xcd)]={
[((pk[7]("eqzDReXf",(0xf3),3)))]=((pk[7]("YsGYRARcRceXttetDGWY",(0x80),2))),
[((pk[7]("RADtWW",(0x8b),2)))]=Enum.KeyCode.F
}
}
if(((1278*3049+5)%33)==0x1f)then end
game:GetService(((pk[7]("qXqeqbXfAcXYAV",(0xdd),6)))).LocalPlayer.Character.Communicate:FireServer(unpack(nQT))
elseif DvHS[ltUB]then
local tZ56P={
[(0x3-0x2)]={
[((pk[7]("GcYbYsDz",(0xae),2)))]=((pk[7]("zcDVtqzctsDAtzWR",(0xc5),5))),
[((pk[7]("RfDzWs",(0x89),2)))]=Enum.KeyCode.F
}
}
if(((2290*2781+1)%27)>=0x1b)then end
game:GetService(((pk[7]("YWtztYDDtzDtDz",(0xbd),5)))).LocalPlayer.Character.Communicate:FireServer(unpack(tZ56P))
wait((0.9+0x0))
if(((2898*2088+5)%32)==0x9)then end
local tZ56P={
[(0x187-0x186)]={
[((pk[7]("fqRsqXWs",(0xaf),3)))]=((pk[7]("WcsDzXssqsqAsGXGXtAD",(0xe2),6))),
[((pk[7]("eetVzb",(0x72),2)))]=Enum.KeyCode.F
}
}
game:GetService(((pk[7]("XGXzXzXGcYccVY",(0xc6),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(tZ56P))
elseif FMlD[ltUB]then
local _xzu={
[(0x21a-0x219)]={
[((pk[7]("RbGAGXGe",(0xa8),5)))]=((pk[7]("tbWWzXztqVzfqzXs",(0x39),2))),
[((pk[7]("RGeees",(0x4b),1)))]=Enum.KeyCode.F
}
}
game:GetService(((pk[7]("YDteDXWDWcsYst",(0x72),1)))).LocalPlayer.Character.Communicate:FireServer(unpack(_xzu))
if(((2251*2684+4)%79)==0x40)then end
wait(FMlD[ltUB])
if pk[6](pk[10][4])~=981375323 then error(0xd2cd) end
local _xzu={
[(0x1f-0x1e)]={
[((pk[7]("ecXcAcbb",(0x30),3)))]=((pk[7]("fsVXGGeVeRRWRstqtsze",(0x23),1))),
[((pk[7]("esRcYf",(0x6a),6)))]=Enum.KeyCode.F
}
}
if(((2496*2464+4)%91)==0x50)then end
game:GetService(((pk[7]("WRtXtcDGtXtYte",(0xbf),5)))).LocalPlayer.Character.Communicate:FireServer(unpack(_xzu))
end
end
end
end
end
end
end
end
if(((1926*2147+4)%75)==0x19)then end
local function bAOV()
local Q73K=game:GetService(((pk[7]("tRWAzVWYsGsfAb",(0x3d),2))))
if pk[6](pk[10][1])~=1642772514 then error(0x62b1) end
for cdoew,_l6tHT in pairs(Q73K:GetPlayers())do
if _l6tHT~=Q73K.LocalPlayer then
local ONMxJ=(((1+1)==0x1))
if n7Tk==((pk[7]("zYzXGs",(0xe4),1)))then
ONMxJ=J7F(_l6tHT,(0x46-0x3f))
end
if ONMxJ and not _k5Z()then
local Qug={
[(0x1a0-0x19f)]={
[((pk[7]("GVGfYeGD",(0x7e),6)))]=((pk[7]("cDceVDVsYsVVbeGXRX",(0xc5),2))),
[((pk[7]("GGtbDqzzWtWq",(0x71),1)))]=((1<2))
}
}
if pk[6](pk[10][2])~=1388681906 then error(0xe1d6) end
game:GetService(((pk[7]("tcbWVVesYGeXcY",(0x67),3)))).LocalPlayer.Character.Communicate:FireServer(unpack(Qug))
if(((1514*2855+2)%43)>=0x2b)then end
local _resB={
[(0x187-0x186)]={
[((pk[7]("eseWDcRV",(0x54),6)))]=((pk[7]("zRzeszXzscqRAAfA",(0x26),2)) .. (pk[7]("zGzqsRqtqtqeXcAX",(0x26),2))),
[((pk[7]("VVbVGDGWYfbe",(0x85),6)))]=(((0x1+0x0)==0x1))
}
}
if(((4002*3729+3)%40)==0x4)then end
game:GetService(((pk[7]("ztzcsYsDqeqbXR",(0x2a),2)))).LocalPlayer.Character.Communicate:FireServer(unpack(_resB))
end
end
end
end
if(((617*1034+3)%94)>=0x5e)then end
task.spawn(function()
local lKeC
lKeC=_QvM.RenderStepped:Connect(function()
if getgenv().AutoDodging==((0x0==0x0))then
pcall(function()
for _mhC,bTe in ipairs(workspace.Live:GetChildren())do
if bTe:IsA(((pk[7]("tztqtYzttf",(0x2c),6))))and bTe:FindFirstChild(((pk[7]("RtRXesRD",(0x5f),6))))and bTe.Head:IsA(((pk[7]("WADfWRzb",(0x7c),1))))and bTe.Head.Name==((pk[7]("AAXDXzcX",(0x19),2)))and bTe.Head~=game.Players.LocalPlayer.Character.Head then
if(bTe.Head.Position-game.Players.LocalPlayer.Character.Head.Position).magnitude<=(0x7*0x3+0x4)then
if bTe:FindFirstChildOfClass(((pk[7]("YfefRXRARVRRtXte",(0x36),5))))and bTe:FindFirstChildOfClass(((pk[7]("ezGbYfRcRtRqeDeV",(0x37),4)))).Health>((0+0x20e)-0x20e)then
local _MJk2u=((not(0x0==0x0)))
for oHZ,l29VN in pairs(bTe:FindFirstChildOfClass(((pk[7]("zsDGtbtWtRDWDzDz",(0x40),5)))):GetPlayingAnimationTracks())do
local _PE0=l29VN.Animation.AnimationId:match(((pk[7]("bYfzGt",(0xde),4))))
if _PE0 and table.find({
(0x2bdfa8fd7e-0x296fadd2f7),(0x26fe15cce-0x7e),(0x3a835e0b18-0x38133a1ff7),(0x16*0x21e4d227+0x12),(0x3edd79169a-0x3c01f39593),
(0x21*0x1635ece0+0x1b),((12307656616+0xa1)-0xa1),(0x2*0x2+0x2e03a57d8),(0x19*0x1de29867+0x7),((12502664044+0xdd)-0xdd),
(0x2*0x2+0x2e99fe8b7),(0x2*0x2+0x2f01bdbd8),(0x18*0x1f806364+0x13),(0x5*0x9f76f746+0x1),(0x3186e6810-0x1a6),
(0x31d544249-0x1e6),(0x12dc7099b8-0xfb7b32ac4),(0x13694f99*0x2+0x31be50ecf),(0x24*0x172f809c+0x21),(0x13f03261*0x2+0x31d601a49),
(0x1df2ff8c*0x2+0x30972ccb4),(0x3544b80c3-0x2b7),(0x99bd697*0x2+0x368e5f76c),(0x8*0x6af9b50e+0x7),(0x253a9715*0x2+0x30d57a695),
(0x874998fc4e-0x83ba2fe831),((15145462680+0x197)-0x197),(0x38fb4dba8-0x2df),(0x25*0x18aa88dd+0xb),(0x1a*0x24ffa9e6+0x12),
(0x1c*0x225b46c3+0x2),(0x9220033316-0x8e4797536d),(0x6b1f026fa4-0x674b9dc715),(0x5*0xc5db021f+0x3),(0x2709df8af-0xca),
(0xb*0x48809746+0x5)
},tonumber(_PE0))then
_MJk2u=(((2-1)==0x1))
break
end
end
if bTe:FindFirstChild(((pk[7]("eYfcGqWsGe",(0xe4),3))))or _MJk2u then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(bTe.Head.Position+bTe.Head.CFrame.lookVector*-((20+0x30)-0x30)+Vector3.new((0x0-0x0),(0x1b2-0x18f),(0x6c-0x6c)),bTe.Head.Position)
end
end
end
end
end
end)
else
if lKeC then
lKeC:Disconnect()
end
end
end)
end)
if pk[6](pk[10][3])~=1922668461 then error(0x2558) end
_QvM.Heartbeat:Connect(function()
if n9sZ then
qOPIP()
end
if _F87 then
bAOV()
end
end)
local hBLX=_RgfO2:Tab({
Title=((pk[7]("DtAtqtDYXXsW",(0xe2),4))),
Icon=((pk[7]("tfWczRzAqzqc",(0x87),1))),
Locked=((0x0==0x1))
})
if pk[6](pk[10][4])~=981375323 then error(0x9824) end
hBLX:Keybind({
Title=((pk[7]("bGqeccGtXq",(0x9c),2)) .. (pk[7]("qbGXcWXDGb",(0x9c),2)) .. (pk[7]("VccYAXVWYX",(0x9c),2)) .. (pk[7]("VbGAXX",(0x9c),2))),
Desc=((pk[7]("WRszsXseAbqtAsAGXtfe",(0x17),2))),
Value=((pk[7]("AVsWXcXcXDVsfWbsbAbX",(0xba),1))),
Callback=function(_bEb5j)
_RgfO2:Toggle()
end,
})
if(((1444*2006+5)%50)>=0x32)then end
local _Ccw=hBLX:Section({
Title=((pk[7]("RGsessebqDqsDbAbqbtXftsG",(0xce),4))),
Icon=((pk[7]("VbVWbYbYVf",(0x92),5))),
Opened=((not(0x1==0x0)))
})
_Ccw:Toggle({
Title=((pk[7]("tXWfYWDszeRfWWszec",(0x16),2))),
Value=((not(0x0==0x0))),
Callback=function(LOV9)
wIPCw=LOV9
if wIPCw then
wpqM()
end
end
})
if(((352*3198+5)%27)>=0x1b)then end
_Ccw:Toggle({
Title=((pk[7]("cscYYDfffXRYbfVzDXYqbbWq",(0xba),6))),
Value=(((1+1)==0x1)),
Callback=function(_VZTp5)
if _VZTp5 then
qqps=coroutine.create(_vPHL)
coroutine.resume(qqps)
else
if qqps then
coroutine.close(qqps)
qqps=nil
end
end
end
})
_Ccw:Input({
Title=((pk[7]("VfseVffsAt",(0xaf),2)) .. (pk[7]("sffbVYqbVs",(0xaf),2)) .. (pk[7]("fqVDqsfGcb",(0xaf),2)) .. (pk[7]("cYsefsbVAz",(0xaf),2)) .. (pk[7]("bG",(0xaf),2))),
Placeholder=((pk[7]("ttzfYezftset",(0x1f),2)) .. (pk[7]("DDDeYeWWsseW",(0x1f),2)) .. (pk[7]("eezqYRWzzReW",(0x1f),2)) .. (pk[7]("zRsWes",(0x1f),2))),
Callback=function(quE)
ufI9h=quE
M8V=_xOvb(ufI9h)
end
})
if(((2917*2277+6)%74)>=0x4a)then end
_Ccw:Button({
Title=((pk[7]("WGAccRsq",(0xce),2)) .. (pk[7]("fRzsXAcz",(0xce),2)) .. (pk[7]("AYcWzRfD",(0xce),2)) .. (pk[7]("ztfccVss",(0xce),2)) .. (pk[7]("AcXD",(0xce),2))),
Callback=function()
M8V=nil
end
})
_Ccw:Toggle({
Title=((pk[7]("sfAsttsWAqWAAbcDzGXRVfsR",(0xc2),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(rGcB)
n9sZ=rGcB
end
})
_Ccw:Toggle({
Title=((pk[7]("RWfDVRRsXsqztRXcqXDcAXqV",(0x79),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(iyEi)
_F87=iyEi
end
})
_Ccw:Toggle({
Title=((pk[7]("GtWXDcYttezRRDzRWfetWYWV",(0xa5),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(uwNq)
getgenv().AutoAimlocking=uwNq
game:GetService(((pk[7]("cYXefbVbcRcAcXVcbsbX",(0xeb),4)))).RenderStepped:Connect(function()
if not getgenv().AutoAimlocking==(((0x1+0x0)==0x1))then
return
end
local V6gS,AEv
for _PJ19S,_sh7j in ipairs(game:GetService(((pk[7]("tAeeDeeGtqDYtt",(0x62),4)))):GetPlayers())do
if _sh7j.Character and _sh7j~=game:GetService(((pk[7]("VfccczcAfccbcq",(0x2),5)))).LocalPlayer then
if not V6gS or(_sh7j.Character.Head.Position-game:GetService(((pk[7]("qsqGqfXqAAXVAX",(0xe0),6)))).LocalPlayer.Character.Head.Position).Magnitude<AEv then
V6gS=_sh7j
AEv=(_sh7j.Character.Head.Position-game:GetService(((pk[7]("bXbeYzGARqRtDs",(0xa4),2)))).LocalPlayer.Character.Head.Position).Magnitude
end
end
end
if V6gS and AEv<=((15+0x35d)-0x35d)then
game:GetService(((pk[7]("YtDcRtVfqDVceDXczW",(0xb8),3)))).CurrentCamera.CFrame=CFrame.new(game:GetService(((pk[7]("cGVtXWzAGcXYbeczsX",(0xcd),3)))).CurrentCamera.CFrame.p,V6gS.Character.HumanoidRootPart.Position)
end
end)
end
})
if pk[6](pk[10][1])~=1642772514 then error(0x7010) end
_Ccw:Toggle({
Title=((pk[7]("RcbfWAGXYVzetsWqqGWqtDXssWWfcW",(0x4d),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(SyQM)
getgenv().AutoDodging=SyQM
end
})
if pk[6](pk[10][2])~=1388681906 then error(0x1bee) end
local _IF1k=MainTab:Section({
Title=((pk[7]("eDVVXXccAeXDteqszYADsctA",(0x67),3))),
Icon=((pk[7]("DRDAWV",(0x7e),1))),
Opened=(((2-1)==0x1))
})
if pk[6](pk[10][3])~=1922668461 then error(0x5427) end
_IF1k:Toggle({
Title=((pk[7]("zWqDXRzsssAz",(0x91),5)) .. (pk[7]("zGszAVzXsssb",(0x91),5)) .. (pk[7]("zWqsAcRD",(0x91),5))),
Value=((0x0==0x1)),
Callback=function(BOi1)
SEVh=BOi1
end
})
_IF1k:Toggle({
Title=((pk[7]("GWtYRfYzzXDqRbqq",(0x8a),6)) .. (pk[7]("ADesGzztYWRqsVWb",(0x8a),6))),
Value=(((1+1)==0x1)),
Callback=function(RwNMp)
_bKzea=RwNMp
end
})
_IF1k:Toggle({
Title=((pk[7]("XcbXAbfX",(0xf6),3)) .. (pk[7]("ARXzccVt",(0xf6),3)) .. (pk[7]("WebqXYRW",(0xf6),3)) .. (pk[7]("tsGAWbfX",(0xf6),3))),
Value=(((1+1)==0x1)),
Callback=function(_bY5X)
Sqqm=_bY5X
end
})
_IF1k:Toggle({
Title=((pk[7]("fbetYzcY",(0x6f),4)) .. (pk[7]("RcYDcXRR",(0x6f),4)) .. (pk[7]("bqcWezDW",(0x6f),4)) .. (pk[7]("fbeqGDsR",(0x6f),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(YlI)
BTB=YlI
end
})
