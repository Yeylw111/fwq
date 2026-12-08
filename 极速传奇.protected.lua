--[[ This file is protected by ylw ]]
local Qf={}
Qf[1],Qf[2],Qf[3]=string.byte,string.char,table.concat
Qf[4]=(function()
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
Qf[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Qf[1](s,i))%0x100000000 end
return h%0x100000000
end
Qf[5]={}
do local t="RAeYcXsbqDftGWzV" for i=1,#t do Qf[5][Qf[1](t,i)]=i-1 end end
Qf[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Qf[2](Qf[4](Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Qf[2]((Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Qf[4](Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)],(k*j)%256) o[j]=Qf[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Qf[2]((Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Qf[2](Qf[4](Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Qf[5][Qf[1](s,i*2-1)]*16+Qf[5][Qf[1](s,i*2)] o[j]=Qf[2]((255-((e-(k+j*9)%256))%256)) end
end
return Qf[3](o)
end
Qf[8]={((Qf[7]("btXVsYczXRcDbDebYcAfXcctYbVXzVzeWDWG",(0x3c),6)) .. (Qf[7]("bqbtDGXXcfcWbDefebebRVRGReRXzWVAWfGV",(0x3c),6)) .. (Qf[7]("bDbYssXfqfYWcAYDeYXWXsctcRYbezWVzAGt",(0x3c),6)) .. (Qf[7]("czcAYGbDYReGetAsctRYVVVzzDAzWA",(0x3c),6))),((Qf[7]("bcsAeAsRXGXAYA",(0xde),2))),((Qf[7]("zRzcGWGe",(0x2f),6))),((Qf[7]("tAtYDWzWqtDD",(0xf3),6))),((Qf[7]("bseeYWRbczeezW",(0x2d),1))),((Qf[7]("fzsGsbsRXDDqqsqGbAXzeWscXVcGARYWcDYXYfeqAVzRWDWWRVRXReVtzq",(0x79),2)) .. (Qf[7]("fDfcDbDGDAXRqqbGsWbeeWsfXccfcbcYRYcReGecefzReARcRzGcVWzqzD",(0x79),2)) .. (Qf[7]("DWDWDqcVXYcXYVYfYeeVeDAzAeAARWRcVbAzAGAeADRVRfRGVWztWV",(0x79),2))),((Qf[7]("Xzbsqebs",(0xe1),4))),((Qf[7]("qffXffbesAcVcsXV",(0xd2),1))),((Qf[7]("AtYRefRbYsAGADRAAfAA",(0x2b),5))),((Qf[7]("AAqAezAVWGtWDttDcftf",(0xef),3))),((Qf[7]("stYXeGtbqzbDYAGDYeXGbcbW",(0x59),3))),((Qf[7]("XYcDXReRbYYDRq",(0x12),1))),((Qf[7]("YAbAqYAq",(0xf6),6)) .. (Qf[7]("bXetsXcz",(0xf6),6)) .. (Qf[7]("sYseeeXb",(0xf6),6)) .. (Qf[7]("YeXqcVAq",(0xf6),6)) .. (Qf[7]("XzbR",(0xf6),6))),((Qf[7]("YzeceGAeAfRRAf",(0x35),6))),((Qf[7]("XseYctYzscszAftbtqGRDbtq",(0xa3),1))),((Qf[7]("fzRAYYGqsXYeDD",(0xab),3))),((Qf[7]("zXGeYVXYVqeeYqzRYRetGsRVWGft",(0x88),6))),((Qf[7]("szAbbGbAYfbbbqRc",(0xa4),5))),((Qf[7]("eVeYAfAYAsRGAq",(0x33),6))),((Qf[7]("sWARARbWAbRXbDAGRYcYRGet",(0x44),5))),((Qf[7]("fbezRsWz",(0xf8),3))),((Qf[7]("YqWeVResGsWVAqGA",(0xab),4)) .. (Qf[7]("RsYczAGbeeGRteAY",(0xab),4)) .. (Qf[7]("zGWceVzYWqAVttWV",(0xab),4)) .. (Qf[7]("YbzXGfeqGGtfAbtV",(0xab),4)) .. (Qf[7]("WGYcWqVGeYWszX",(0xab),4))),((Qf[7]("WGGbGWfRVeDRDzDt",(0x91),1))),((Qf[7]("sDXteXscRqYqeV",(0x1c),5))),((Qf[7]("WGGWfq",(0x5a),2))),((Qf[7]("RsYzezYGYeYWbtAAAYRs",(0x23),5))),((Qf[7]("zRzbzDzczezXqDtYWAtG",(0x74),4))),((Qf[7]("VRGVGAWsfetbDXfAqDsf",(0x86),1))),((Qf[7]("zeRYRDRD",(0x5c),4))),((Qf[7]("zsGzessVfsXW",(0x78),3)) .. (Qf[7]("DbsWfsYztbsz",(0x78),3)) .. (Qf[7]("RzDsbzWbqz",(0x78),3))),((Qf[7]("tsqctRDfDzDVDD",(0xb7),4))),((Qf[7]("WAGzGztcWGtsDWDb",(0xfe),6))),((Qf[7]("YsceDRcYcRbf",(0x8b),2)) .. (Qf[7]("YzcfqWeReebq",(0x8b),2)) .. (Qf[7]("cAcVqVYfADbt",(0x8b),2)) .. (Qf[7]("eAcqbf",(0x8b),2))),((Qf[7]("DXDcbVbDszXz",(0xcb),6))),((Qf[7]("AqAARfRYVGVXzA",(0xb7),2))),((Qf[7]("DefRfsDWDXqfqYDAbW",(0xbb),4)) .. (Qf[7]("fcqzfffRDzqqqDqe",(0xbb),4))),((Qf[7]("ssXYffGqXcYsYVfqfeeAtGRzWstYbf",(0x24),3))),((Qf[7]("qXbbtsbYsYXVXtcqcqYeeb",(0x93),6))),((Qf[7]("VRWRWWGfYbecAA",(0xc6),1))),((Qf[7]("WAWsttRGbAsYAsRqAGzfzbtAYqRtczcAqX",(0x3),3)) .. (Qf[7]("YYbzYDzYsAXsqWXzzfseRceqVzWVVRYX",(0x3),3)))}
do
local ok3,b=pcall(function() return Qf[1]("A",1)==65 and Qf[2](66)=="B" and Qf[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4ccc) end
end
Qf[10]={"ad75cc15b663a453a02232b","bf663bf247e6f32ba8a75c82b170","dc77cb042d51f","0c75bbc4a759c411fd8fcdd"}
if Qf[6](Qf[10][1])~=1268871961 or Qf[6](Qf[10][2])~=4081963949 or Qf[6](Qf[10][3])~=482064514 or Qf[6](Qf[10][4])~=4032319262 then error(0xf774) end
Qf[11]=loadstring or load
local _dzZYz=(Qf[11])(game:HttpGet((Qf[8][1])))()
if Qf[6](Qf[10][1])~=1268871961 then error(0xd8af) end
local WK0zS=_dzZYz:CreateWindow({
Title=(Qf[8][2]),
Icon=(Qf[8][3]),
Author=(Qf[8][4]),
Folder=(Qf[8][5]),
Background=(Qf[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset(((580+0x359)-0x359),(0x37*0x2+0x15e)),
Transparency=(0.0+0x1-0x1),
Theme=(Qf[8][7]),
SideBarWidth=((200+0x4d)-0x4d),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local _QHbmw=WK0zS.UIElements.Main
if Qf[6](Qf[10][2])~=4081963949 then error(0x9e24) end
if _QHbmw then
local dSEB=Instance.new((Qf[8][8]))
if Qf[6](Qf[10][3])~=482064514 then error(0xfcd4) end
dSEB.Name=(Qf[8][9])
dSEB.Thickness=(1.5+0x1-0x1)
if Qf[6](Qf[10][4])~=4032319262 then error(0x172c) end
dSEB.Color=Color3.fromRGB(((60+0xfe)-0xfe),(0x672-0x5dc),(0x23dc-0x22dd))
dSEB.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if Qf[6](Qf[10][1])~=1268871961 then error(0x61be) end
local _QfD=Instance.new((Qf[8][10]))
_QfD.Name=(Qf[8][11])
if(((2790*3991+1)%21)==0x14)then end
_QfD.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x62*0x2+0x4),(0x225-0x13a),(0x16*0xb+0xd))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xca8-0xc30),(0x5f0-0x532),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xf*0x2+0xa),(0x27*0x3+0xd),(0x186-0x87))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x10*0x1+0x4),((70+0x4e)-0x4e),(0x8*0x19+0x0))),
ColorSequenceKeypoint.new((0x383-0x382),Color3.fromRGB((0xa7-0x9f),(0x26c-0x258),(0x1b*0x2+0x6)))
})
if(((3912*3893+3)%16)==0x9)then end
_QfD.Enabled=((not(0x1==0x0)))
_QfD.Offset=Vector2.new((0xbc-0xbc),((0+0x16)-0x16))
if(((3894*396+1)%13)==0xb)then end
dSEB.Parent=_QHbmw
_QfD.Parent=dSEB
if Qf[6](Qf[10][2])~=4081963949 then error(0x5161) end
task.spawn(function()
local _xSN8=(0x500-0x4d8)
while _QHbmw and _QHbmw.Parent do
task.wait((0.01*1.0))
_QfD.Rotation=(_QfD.Rotation+_xSN8*(0.1+0x0))%(0x2b98-0x2a30)
end
end)
end
if Qf[6](Qf[10][3])~=482064514 then error(0x4f7c) end
WK0zS:EditOpenButton({
Title=(Qf[8][12]),
Icon="",
CornerRadius=UDim.new((0x30f-0x30f),(0x2f3-0x2e3)),
StrokeThickness=((2+0x1f8)-0x1f8),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x20f-0x20f),Color3.fromRGB(((200+0x1ed)-0x1ed),(0x25*0x2+0xa1),(0x72*0x2+0x1b))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x330)-0x330),(0x3*0x38+0x2),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x43-0x25),(0x370-0x302),((255+0xd1)-0xd1))),
ColorSequenceKeypoint.new((0x57-0x56),Color3.fromRGB((0xdc-0xd2),(0x2d0-0x2b2),((80+0x6b)-0x6b)))
}),
Draggable=((0x0==0x0)),
})
if Qf[6](Qf[10][4])~=4032319262 then error(0x92d1) end
WK0zS:Tag({
Title=(Qf[8][13]),
Color=Color3.fromHex((Qf[8][14]))
})
WK0zS:Tag({
Title=(Qf[8][15]),
Color=Color3.fromHex((Qf[8][16]))
})
if(((2798*941+2)%32)==0xa)then end
WK0zS:Tag({
Title=(Qf[8][17])..os.date((Qf[8][18])),
Color=Color3.fromHex((Qf[8][19]))
})
if Qf[6](Qf[10][1])~=1268871961 then error(0x69f0) end
local _ulErL=WK0zS:Tab({
Title=(Qf[8][20]),
Icon=(Qf[8][21])
})
local tAS=(((1+1)==0x1))
local gHb6=nil
if(((2529*34+3)%37)==0x15)then end
_ulErL:Toggle({
Title=(Qf[8][22]),
Desc="",
Value=((2<1)),
Callback=function(OlBc)
if OlBc then
if not tAS then
tAS=((0x0==0x0))
gHb6=task.spawn(function()
while tAS do
local zWm={
(Qf[8][23]),
(Qf[8][24]),
(Qf[8][25]),
(Qf[8][26]),
(Qf[8][27])
}
for fEOfK,_CkP19 in ipairs(zWm)do
if not tAS then break end
local TV5={
(Qf[8][28]),
_CkP19,
(Qf[8][29])
}
game:GetService((Qf[8][30])):WaitForChild((Qf[8][31])):WaitForChild((Qf[8][32])):FireServer(unpack(TV5))
task.wait()
end
task.wait((0x1aa-0x1a9))
end
end)
end
else
tAS=((not(0x0==0x0)))
if gHb6 then
task.cancel(gHb6)
gHb6=nil
end
end
end
})
_ulErL:Button({
Title=(Qf[8][33]),
Icon=(Qf[8][34]),
Color=Color3.fromHex((Qf[8][35])),
Callback=function()
for _UFrd,yIPH in ipairs(game:GetService((Qf[8][36])).gamepassIds:GetChildren())do
local FcVc=yIPH:Clone()
FcVc.Parent=game.Players.LocalPlayer.ownedGamepasses
end
end
})
if(((3030*3219+3)%75)>=0x4b)then end
_ulErL:Button({
Title=(Qf[8][37]),
Icon=(Qf[8][38]),
Color=Color3.fromHex((Qf[8][39])),
Callback=function()
(Qf[11])(game:HttpGet((Qf[8][40])))()
end
})
