--[[ This file is protected by ylw ]]
local O0zRB,baOR,xlS=string.byte,string.char,table.concat
local _JFrre=(function()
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
local function YrPSa(s)
local h=0
for i=1,#s do h=(h*131+O0zRB(s,i))%0x100000000 end
return h%0x100000000
end
local GxBmA={}
do local t="cstqDeAfVGRzbYXW" for i=1,#t do GxBmA[O0zRB(t,i)]=i-1 end end
local _x4cV={}
local function UUwp(s,k)
local c=_x4cV[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=baOR(_JFrre(GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)],(k+i*13)%256)) end
c=xlS(o)
_x4cV[k..":"..s]=c
return c
end
local moztb={}
local function o4M(s,k)
local c=moztb[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=baOR((GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)]-(k+j*7)%256)%256) end
c=xlS(o)
moztb[k..":"..s]=c
return c
end
local PJEqY={}
local function _JTx4(s,k)
local c=PJEqY[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_JFrre(GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)],(k*j)%256) o[j]=baOR((t%16)*16+(t-t%16)//16) end
c=xlS(o)
PJEqY[k..":"..s]=c
return c
end
local RipQE={}
local function TTZq(s,k)
local c=RipQE[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=baOR((GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)]+(k+i*5)%256)%256) end
c=xlS(o)
RipQE[k..":"..s]=c
return c
end
local te0e={}
local function GGALz(s,k)
local c=te0e[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=baOR(_JFrre(GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)],(k*2+i*3)%256)) end
c=xlS(o)
te0e[k..":"..s]=c
return c
end
local fWS={}
local function k5gC(s,k)
local c=fWS[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=GxBmA[O0zRB(s,i*2-1)]*16+GxBmA[O0zRB(s,i*2)] o[j]=baOR((255-((e-(k+j*9)%256))%256)) end
c=xlS(o)
fWS[k..":"..s]=c
return c
end
local _j5Y={(TTZq("tftXtGtcsXXcYcbzcGWqcDzAXRXfXYYbXDbbYRYqbcbVzD",(0x3c)) .. TTZq("tXtVtGsesGsRbWWWcAWWzbXsXVWfXeXzRcGzGAVWVVVebq",(0x3c)) .. TTZq("tDtctVYWsqczctcccRbsWRXGXbXbRVXsYcYqYqVXbWbXbe",(0x3c))),(k5gC("GWRtYtVqffftVt",(0xc6))),(TTZq("YAbWzbbD",(0x9a))),(GGALz("zsRWWGRezqGe",(0x68))),(GGALz("szqWqDcADqqWcb",(0xaa))),(UUwp("tttqsccscYzszfVRYeYAzVzsGqGstXAXfe",(0x3d)) .. UUwp("tffVqYsDcfXfXWGDVqVXXqzqVWGtAWttAV",(0x3d)) .. UUwp("tztcDzcqszXYXzVRYRYRRYzYGeYbAYAbfq",(0x3d)) .. UUwp("tDfVcYsbsWXbWYWRYAYczzzfVRGbAsAGDe",(0x3d)) .. UUwp("fzAceYDfDXzXRsGYVAVRWWXzYWYYfcAqfY",(0x3d))),(TTZq("eAAXfRAX",(0xe9))),(GGALz("cVtGqcstszcqcDsf",(0x2d))),(GGALz("bzXcWRWfbAXbXGWsbRbs",(0x43))),(UUwp("DRAefXqDqtcDcDsWXGXc",(0x12))),(_JTx4("YzXGYDAqtXbYAGzeAtWcYbRG",(0x8d))),(UUwp("bDWcbzbGGbGczq",(0x7b))),(TTZq("RqqbetGAeG",(0x3e)) .. TTZq("eWGYefeeVX",(0x3e)) .. TTZq("AzAXGGAAAs",(0x3e)) .. TTZq("RDDAeb",(0x3e))),(GGALz("tXeAtAectbeRtR",(0x5))),(_JTx4("XGDqAXRqAGzA",(0xc8))),(k5gC("WAXYbXbezbzqbY",(0xe8))),(k5gC("WzYVeeAGcXqVDXWADADsYbteWtbs",(0x9e))),(GGALz("AXsffbfsqRfffVcD",(0x24))),(GGALz("fVAAeAtftttWtW",(0x2c))),(TTZq("YqVARsbsGtAV",(0xf))),(o4M("eRebecDY",(0xd9))),(_JTx4("AcVXbRczzVqczAAcYAXXVYbb",(0xa2))),(GGALz("tWfXAXqDDGesqYDVAA",(0xe3)) .. GGALz("tbAseVqDeRDVqbfRez",(0xe3)) .. GGALz("tAfcDqqAAVeXqYDADX",(0xe3)) .. GGALz("tWecDAqDDcec",(0xe3))),(_JTx4("scWfcbztfVGXbefRzq",(0x96)) .. _JTx4("XAAbGtbGRXVesGYc",(0x96))),(GGALz("VDGtGbftAAAttAAtARAAAtffAGfecXAGDXDDDDeXeDfVebDV",(0xfa)) .. GGALz("VcGeVWAzDqDsAeAqAYfqfGeeftfcDVDRDcAWezeeeYDtDR",(0xfa))),(k5gC("AfeXAceeDRqGqbtAtbtq",(0x7a))),(k5gC("cXstWVWqWfccXebWbWXG",(0x27))),(TTZq("bsezfGRW",(0x22)) .. TTZq("AqfbzeeX",(0x22)) .. TTZq("VWzYARec",(0x22)) .. TTZq("bcfqVXzs",(0x22)) .. TTZq("AtfY",(0x22))),(UUwp("zqYfXXAfcRqGDWct",(0x4e)) .. UUwp("beVWYbqAARcbtfeX",(0x4e)) .. UUwp("YbbtGccVtffRttcV",(0x4e)) .. UUwp("zXXfXqADcAsbDWtR",(0x4e)) .. UUwp("YtVWXRqYAVsecc",(0x4e))),(_JTx4("ztGAfzWXWs",(0xd4)) .. _JTx4("AtcAqzzXXt",(0xd4)) .. _JTx4("qtffVRXWXs",(0xd4)) .. _JTx4("WXRt",(0xd4))),(TTZq("XfYfbzYfbezWVezWzszzzGRb",(0x87)) .. TTZq("XAYRGGztbGbGzWzWzqGeRfzs",(0x87)) .. TTZq("XzYXYbYcRcRtbtbcRXRVRXVR",(0x87)) .. TTZq("YYYYYqYqbfRcbbzAzRzzze",(0x87))),(o4M("GAVAYfGGfVbtfXeGRYAzDsGz",(0xac))),(TTZq("tzbeXqsGzGYtcbbfYA",(0xb8)) .. TTZq("tVbVXssGzfYRcRzeRs",(0xb8)) .. TTZq("tfWVWqsGYqRXcRRfYe",(0xb8)) .. TTZq("tVYtXfsbztzAcRRbRc",(0xb8)) .. TTZq("tRYYWVszzVYq",(0xb8))),(UUwp("cVqYqzcGse",(0x38))),(UUwp("eDDAeGtD",(0xd))),(k5gC("bezRbbWfGbRcGVGtfVVY",(0xd9))),(UUwp("AVeVeftAqRcXcfsW",(0x13)) .. UUwp("ftDteeqqcDccsbcW",(0x13))),(_JTx4("ctYGeYVs",(0x5)) .. _JTx4("etGGWbXq",(0x5)) .. _JTx4("eqWGWbtc",(0x5)) .. _JTx4("eqtVsbcc",(0x5))),(_JTx4("GRtbcXYsztYf",(0xf2)) .. _JTx4("XzVWVXVcRqXD",(0xf2)) .. _JTx4("XbzXbcbqcD",(0xf2)))}
local function aydCC(a,b,c)
return (a*b+c)
end
local zJPnGa=function(a,b)return ((a+b)*23)%2574 end
local OTrO=function(a,b)return (a*4+b)%2112 end
local nqXb=function(a,b)return ((a+b)*53)%3379 end
do
local ok3,b=pcall(function() return O0zRB("A",1)==65 and baOR(66)=="B" and xlS({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x959f) end
end
local wirqU={"e0915b4d4ed1","7c90743673d9ad8ed6ca0176f2","6f83bf314f03064e9ffc","0bc3055ec5bbf2"}
local function PXHWe(i)
return YrPSa(wirqU[i+1])%0x100000000
end
if PXHWe(0)~=3251940306 or PXHWe(1)~=261852000 or PXHWe(2)~=3194233219 or PXHWe(3)~=1246670913 then error(0x7850) end
local undefined=load or loadstring
local eqK=loadstring or load
local Oresh=eqK(game:HttpGet((_j5Y[1])))()
if PXHWe(0)~=3251940306 then error(0xace8) end
local gXWLv=Oresh:CreateWindow({
Title=(_j5Y[2]),
Icon=(_j5Y[3]),
Author=(_j5Y[4]),
Folder=(_j5Y[5]),
Background=(_j5Y[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x421-0x1dd),(0x4e0-0x314)),
Transparency=(0.0*2/2),
Theme=(_j5Y[7]),
SideBarWidth=(0x13*0x2+0xa2),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local WAi=gXWLv.UIElements.Main
if WAi then
local _lFgw=Instance.new((_j5Y[8]))
_lFgw.Name=(_j5Y[9])
if PXHWe(1)~=261852000 then error(0x3cf5) end
_lFgw.Thickness=(1.5*2/2)
_lFgw.Color=Color3 .fromRGB(((60+0x1d5)-0x1d5),(0x2a8-0x212),((255+0x37a)-0x37a))
if PXHWe(2)~=3194233219 then error(0xef01) end
_lFgw.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if PXHWe(3)~=1246670913 then error(0x615e) end
local faz=Instance.new((_j5Y[10]))
faz.Name=(_j5Y[11])
if((aydCC(309,1123,4)%56)>=0x38)then end
faz.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x708//0x9),(0x2a*0x2+0x97),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x10e0//0x24),(0x17e-0xc0),((255+0x371)-0x371))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x2d0-0x2a8),(0x9a6//0x13),((255+0x250)-0x250))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0xdc-0xc8),((70+0x32d)-0x32d),(0x11f8-0x1130))),
ColorSequenceKeypoint.new((0x13-0x12),Color3 .fromRGB(((8+0xc8)-0xc8),((20+0x36a)-0x36a),((60+0x50)-0x50)))
})
if PXHWe(0)~=3251940306 then error(0x3f28) end
faz.Enabled=((1<2))
faz.Offset=Vector2 .new((0x257-0x257),(0x117-0x117))
_lFgw.Parent=WAi
if((aydCC(3475,114,1)%46)>=0x2e)then end
faz.Parent=_lFgw
task.spawn(function()
local spC=(0x348-0x320)
while WAi and WAi.Parent do
task.wait((0.01*2/2))
faz.Rotation=(faz.Rotation+spC*(0.1*1.0))%(0x291-0x129)
end
end)
end
gXWLv:EditOpenButton({
Title=(_j5Y[12]),
Icon="",
CornerRadius=UDim.new(((0+0x9)-0x9),((16+0x81)-0x81)),
StrokeThickness=((2+0x1a8)-0x1a8),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x267)-0x267),Color3 .fromRGB((0x16a8-0x15e0),((235+0xe5)-0xe5),(0x2f*0x2+0xa1))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x7bc-0x762),(0x1a90//0x28),(0x4*0x2+0xf7))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x238-0x21a),(0x14a-0xdc),(0x25*0x2+0xb5))),
ColorSequenceKeypoint.new((0xcc-0xcb),Color3 .fromRGB((0x3*0x2+0x4),(0x30a-0x2ec),((80+0x28d)-0x28d)))
}),
Draggable=((not(0x1==0x0))),
})
gXWLv:Tag({
Title=(_j5Y[13]),
Color=Color3 .fromHex((_j5Y[14]))
})
gXWLv:Tag({
Title=(_j5Y[15]),
Color=Color3 .fromHex((_j5Y[16]))
})
gXWLv:Tag({
Title=(_j5Y[17])..os.date((_j5Y[18])),
Color=Color3 .fromHex((_j5Y[19]))
})
if PXHWe(1)~=261852000 then error(0xed09) end
local JxR=gXWLv:Tab({
Title=(_j5Y[20]),
Icon=(_j5Y[21]),
})
if(((aydCC(1228,2860,5)%24)==0xd))then end
JxR:Button({
Title=(_j5Y[22]),
Desc=(_j5Y[23]),
Callback=function()
local MncR
MncR=hookmetamethod(game:GetService((_j5Y[24]))[(_j5Y[25])].Mine,(_j5Y[26]),function(self,...)
local FHBI={...}
if getnamecallmethod()==(_j5Y[27])then
FHBI[(0x1db-0x1d9)]=(0x8-0x7)
end
return MncR(self,unpack(FHBI))
end)
end
})
if PXHWe(2)~=3194233219 then error(0x5831) end
local _oGn=(((1+1)==0x1))
if PXHWe(3)~=1246670913 then error(0xe476) end
JxR:Toggle({
Title=(_j5Y[28]),
Desc=(_j5Y[29]),
Value=((not(0x0==0x0))),
Callback=function(tXHC)
_oGn=tXHC
while _oGn and task.wait()do
for _H1K,zGAI in pairs(workspace.Items:GetChildren())do
if zGAI then
local clJ={zGAI.Name}
game:GetService((_j5Y[30])):FindFirstChild((_j5Y[31])).CollectItem:FireServer(unpack(clJ))
end
end
end
end
})
local _JiojE=((0x0==0x1))
if PXHWe(0)~=3251940306 then error(0x4b8a) end
JxR:Toggle({
Title=(_j5Y[32]),
Desc=(_j5Y[33]),
Value=((0x0==0x1)),
Callback=function(mOZ7)
_JiojE=mOZ7
while _JiojE and task.wait()do
for wh0,grkuh in pairs(workspace:GetChildren())do
if grkuh:IsA((_j5Y[34]))and grkuh:GetAttribute((_j5Y[35]))==(_j5Y[36])then
game.Players.LocalPlayer.Character:FindFirstChild((_j5Y[37])).CFrame=grkuh:FindFirstChild((_j5Y[38])).CFrame
game:GetService((_j5Y[39])).Ml.SellInventory:FireServer()
break
end
end
end
end
})
