--[[ This file is protected by ylw ]]
local WiN={}
WiN[1],WiN[2],WiN[3]=string.byte,string.char,table.concat
WiN[4]=(function()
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
WiN[6]=function(s)
local h=0
for i=1,#s do h=(h*131+WiN[1](s,i))%0x100000000 end
return h%0x100000000
end
WiN[5]={}
do local t="GWbsXYVfqRcDtezA" for i=1,#t do WiN[5][WiN[1](t,i)]=i-1 end end
WiN[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=WiN[2](WiN[4](WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=WiN[2]((WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=WiN[4](WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)],(k*j)%256) o[j]=WiN[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=WiN[2]((WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=WiN[2](WiN[4](WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=WiN[5][WiN[1](s,i*2-1)]*16+WiN[5][WiN[1](s,i*2)] o[j]=WiN[2]((255-((e-(k+j*9)%256))%256)) end
end
return WiN[3](o)
end
WiN[8]={((WiN[7]("bYbXbfbVbcVVfGXeWfGRWtXGWVWeGsWbGqzbAVAYztAzzt",(0x25),5)) .. (WiN[7]("bbszbfsssfbqfWGWGcGYXXsfWXGeWDGeXtDWDbcRcXcsAe",(0x25),5)) .. (WiN[7]("bqsVbGfRsWsRszGVWVXfGVGAWqWcYqWfWtzRzecqAeAXAD",(0x25),5))),((WiN[7]("VfDAbWfcqsYqts",(0x7),3))),((WiN[7]("sRsbWAbf",(0x37),4))),((WiN[7]("AWeRqetscDcs",(0x86),1))),((WiN[7]("GeeDXsYbDWXttR",(0xd),3))),((WiN[7]("VqRqXDXAXfsWVDWcbfGeXfAzGsAbzqWcGAGVAeczDGRccYcqtRqbfffccVVRXeYWstszsfVVYeXRGfGWAXzDzz",(0x4e),6)) .. (WiN[7]("VGYGXYfzVcVqYzYsXDszsXbAbDWtWGGRGVtAtWDDcXRzRsqWqGqbfzVAVXVWXtXffqsGbtbDWVXDAzGXAzAW",(0x4e),6))),((WiN[7]("fAVAffqD",(0xc7),6))),((WiN[7]("tXDsDqeXtetYDtDW",(0x8c),4))),((WiN[7]("scWqGVWYssqsczVeDcRc",(0xbe),3))),((WiN[7]("zRVYGzDDXXtWqDAYtbfz",(0x2b),3))),((WiN[7]("fXbAbYsqbeGYzYAYAftzeVDW",(0x29),1))),((WiN[7]("ebeYGYDVcccYDY",(0xf9),6))),((WiN[7]("AfzebfeezXWYtYcsAz",(0x11),2)) .. (WiN[7]("ARefbRAsztWsetteAe",(0x11),2))),((WiN[7]("ezAtzVAbetzqeb",(0x40),4))),((WiN[7]("tWDXcteRDscReeqGRAcfzGtA",(0x12),5))),((WiN[7]("bsXWstsfsbWfWb",(0xfb),4))),((WiN[7]("qqYDbtfRWqWfVDWfsWYAGqbGcWqb",(0x58),4))),((WiN[7]("zVRAzXzRcbAAAGDt",(0x60),5))),((WiN[7]("scXcXXXDXqXssD",(0xe4),4))),((WiN[7]("VqXWAqsXGAezWcsGDzWeAfcV",(0x84),6))),((WiN[7]("besesRbt",(0xa6),5))),((WiN[7]("GYcetRAfqzRVzYDffV",(0xdd),4)) .. (WiN[7]("GsRztfAVDXRtzYqcRR",(0xdd),4))),((WiN[7]("etzWeYteeRcADbccRAce",(0xf7),6))),((WiN[7]("bRWXWGGqztGVAszDzVtq",(0x6f),2))),((WiN[7]("XseeADsWeWzcbstt",(0xa0),4)) .. (WiN[7]("WWsAztebbetDDeWz",(0xa0),4)) .. (WiN[7]("AfeAsczzzsbctVzc",(0xa0),4)) .. (WiN[7]("XbAGeYsseftYbbtc",(0xa0),4)) .. (WiN[7]("zfsAzsGfbzzWAG",(0xa0),4))),((WiN[7]("cYqVRqRYesDRqDRz",(0xf2),5))),((WiN[7]("GqGbWGcWtWzRtc",(0x4d),1))),((WiN[7]("bzGRGb",(0x33),5))),((WiN[7]("XqfqVtfzfXfssRYsVeXG",(0x2),5))),((WiN[7]("seXXXVXWsAXbzVWGbzWR",(0x17),4))),((WiN[7]("cccscsDzDGDDcARWRsqV",(0x63),5))),((WiN[7]("zqGRGAGA",(0x56),4))),((WiN[7]("GfGXAbeq",(0x7f),2)) .. (WiN[7]("GAAYAGzA",(0x7f),2)) .. (WiN[7]("GAzfAWzD",(0x7f),2)) .. (WiN[7]("GbAYAAAY",(0x7f),2)) .. (WiN[7]("zD",(0x7f),2))),((WiN[7]("zfeezeADtAeGeX",(0x49),5))),((WiN[7]("ctDXcDqRDRDfDDct",(0xe0),5))),((WiN[7]("YYGAGVXfzeeYsY",(0x8e),4)) .. (WiN[7]("AVzqXRAczbsetA",(0x8e),4)) .. (WiN[7]("GfYGGXzcXWGseG",(0x8e),4))),((WiN[7]("RzReqqqbffVf",(0xd4),6))),((WiN[7]("XVXbXADtcRRVqs",(0x58),1))),((WiN[7]("XAXAXfbqsqseGcGtzG",(0x10),1)) .. (WiN[7]("fRfRXsbDbssAGtWe",(0x10),1))),((WiN[7]("ffqscRXbXWRbYebffesGGcVtbfsXYs",(0x67),2))),((WiN[7]("AeAzzcAtAWAWAYARqteWef",(0x43),5))),((WiN[7]("XDesYDzsVDAsXc",(0x78),3))),((WiN[7]("bestsAszbbVzfqfYbeGWWGWbGtGzGVWtYD",(0x21),5)) .. (WiN[7]("bVbfbVVWbssYbGfYGRYRWXsbbYYeYcXb",(0x21),5)))}
do
local ok3,b=pcall(function() return WiN[1]("A",1)==65 and WiN[2](66)=="B" and WiN[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa141) end
end
WiN[10]={"a8a4e00068ababb74641d65d3","75e2a7b72f9d8e958","1753263cff436c55","1546bbc3194731","581a857ec6d17d1","891f75f88e61e4fb631e"}
if WiN[6](WiN[10][1])~=203296717 or WiN[6](WiN[10][2])~=872094606 or WiN[6](WiN[10][3])~=1546663596 or WiN[6](WiN[10][4])~=549515567 or WiN[6](WiN[10][5])~=3177584158 or WiN[6](WiN[10][6])~=750636722 then error(0xea15) end
WiN[11]=loadstring or load
local xlN4=(WiN[11])(game:HttpGet((WiN[8][1])))()
local _oGbr=xlN4:CreateWindow({
Title=(WiN[8][2]),
Icon=(WiN[8][3]),
Author=(WiN[8][4]),
Folder=(WiN[8][5]),
Background=(WiN[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x28c8-0x2684),((460+0x2a5)-0x2a5)),
Transparency=(0.0*1.0),
Theme=(WiN[8][7]),
SideBarWidth=(0xbb8-0xaf0),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _qruyi=_oGbr.UIElements.Main
if(((1680*3126+5)%92)>=0x5c)then end
if _qruyi then
local SvFT=Instance.new((WiN[8][8]))
if(((84*75+4)%51)==0x30)then end
SvFT.Name=(WiN[8][9])
SvFT.Thickness=(1.5*1.0)
SvFT.Color=Color3.fromRGB((0x384-0x348),(0x6*0x19+0x0),(0x63*0x2+0x39))
SvFT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if WiN[6](WiN[10][1])~=203296717 then error(0xdb35) end
local _Q3pJ=Instance.new((WiN[8][10]))
_Q3pJ.Name=(WiN[8][11])
if WiN[6](WiN[10][2])~=872094606 then error(0x96b3) end
_Q3pJ.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2e2)-0x2e2),Color3.fromRGB(((200+0x26c)-0x26c),(0x1d5-0xea),(0x5f*0x2+0x41))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x348-0x2d0),(0x5d*0x2+0x4),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0xed)-0xed),((130+0x92)-0x92),(0x2f*0x2+0xa1))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xd*0x1+0x7),(0x28*0x1+0x1e),(0x2da-0x212))),
ColorSequenceKeypoint.new((0x25-0x24),Color3.fromRGB((0x5*0x1+0x3),(0x11*0x1+0x3),(0x1e6-0x1aa)))
})
_Q3pJ.Enabled=((not(0x1==0x0)))
_Q3pJ.Offset=Vector2.new((0x1e-0x1e),(0x0-0x0))
SvFT.Parent=_qruyi
if WiN[6](WiN[10][3])~=1546663596 then error(0x1572) end
_Q3pJ.Parent=SvFT
task.spawn(function()
local rO09=((40+0x1bb)-0x1bb)
while _qruyi and _qruyi.Parent do
task.wait((0.01*1.0))
_Q3pJ.Rotation=(_Q3pJ.Rotation+rO09*(0.1+0x0))%((360+0x2cd)-0x2cd)
end
end)
end
if WiN[6](WiN[10][4])~=549515567 then error(0xeef7) end
_oGbr:EditOpenButton({
Title=(WiN[8][12]),
Icon="",
CornerRadius=UDim.new((0x4d-0x4d),(0x250-0x240)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2c7-0x2c7),Color3.fromRGB((0x368-0x2a0),(0x10c-0x21),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x346)-0x346),((170+0x2b1)-0x2b1),(0x10*0xf+0xf))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xa*0x2+0xa),(0x2f5-0x287),(0x12*0xe+0x3))),
ColorSequenceKeypoint.new((0x165-0x164),Color3.fromRGB((0xbe-0xb4),(0xb*0x2+0x8),(0x24*0x2+0x8)))
}),
Draggable=((1<2)),
})
_oGbr:Tag({
Title=(WiN[8][13]),
Color=Color3.fromHex((WiN[8][14]))
})
_oGbr:Tag({
Title=(WiN[8][15]),
Color=Color3.fromHex((WiN[8][16]))
})
if(((2175*992+6)%27)==0x5)then end
_oGbr:Tag({
Title=(WiN[8][17])..os.date((WiN[8][18])),
Color=Color3.fromHex((WiN[8][19]))
})
local MTOq=_oGbr:Tab({
Title=(WiN[8][20]),
Icon=(WiN[8][21])
})
MTOq:Keybind({
Title=(WiN[8][22]),
Desc=(WiN[8][23]),
Value=(WiN[8][24]),
Callback=function(s0mB)
_oGbr:Toggle()
end,
})
if(((2209*2847+3)%56)>=0x38)then end
local _X3vE=(((0x1-0x1)==0x2))
if(((2830*2267+5)%36)==0x6)then end
local _spM=nil
MTOq:Toggle({
Title=(WiN[8][25]),
Desc="",
Value=((0x0==0x1)),
Callback=function(DonJ)
if DonJ then
if not _X3vE then
_X3vE=((not(0x1==0x0)))
_spM=task.spawn(function()
while _X3vE do
local _QVIG={
(WiN[8][26]),
(WiN[8][27]),
(WiN[8][28]),
(WiN[8][29]),
(WiN[8][30])
}
for L6H,_UUTi in ipairs(_QVIG)do
if not _X3vE then break end
local rMOM={
(WiN[8][31]),
_UUTi,
(WiN[8][32])
}
game:GetService((WiN[8][33])):WaitForChild((WiN[8][34])):WaitForChild((WiN[8][35])):FireServer(unpack(rMOM))
task.wait()
end
task.wait((0x255-0x254))
end
end)
end
else
_X3vE=((0x0==0x1))
if _spM then
task.cancel(_spM)
_spM=nil
end
end
end
})
if WiN[6](WiN[10][5])~=3177584158 then error(0x5ff1) end
MTOq:Button({
Title=(WiN[8][36]),
Icon=(WiN[8][37]),
Color=Color3.fromHex((WiN[8][38])),
Callback=function()
for _qWDb,PUb in ipairs(game:GetService((WiN[8][39])).gamepassIds:GetChildren())do
local _ENc=PUb:Clone()
_ENc.Parent=game.Players.LocalPlayer.ownedGamepasses
end
end
})
MTOq:Button({
Title=(WiN[8][40]),
Icon=(WiN[8][41]),
Color=Color3.fromHex((WiN[8][42])),
Callback=function()
(WiN[11])(game:HttpGet((WiN[8][43])))()
end
})
