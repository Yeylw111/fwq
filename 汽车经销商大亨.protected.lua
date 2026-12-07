--[[ This file is protected by ylw ]]
local fX0Cj,HKD,Lr0=string.byte,string.char,table.concat
local lgRiS=(function()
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
local function wi7(s)
local h=0
for i=1,#s do h=(h*131+fX0Cj(s,i))%0x100000000 end
return h%0x100000000
end
local _Aet={}
do local t="zVcDbtYRAsGfWeXq" for i=1,#t do _Aet[fX0Cj(t,i)]=i-1 end end
local jRgOI={}
local function uvsP(s,k)
local c=jRgOI[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=HKD(lgRiS(_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)],(k+i*13)%256)) end
c=Lr0(o)
jRgOI[k..":"..s]=c
return c
end
local waasU={}
local function _apBLL(s,k)
local c=waasU[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=HKD((_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)]-(k+j*7)%256)%256) end
c=Lr0(o)
waasU[k..":"..s]=c
return c
end
local fLQL7={}
local function _RLim(s,k)
local c=fLQL7[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=lgRiS(_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)],(k*j)%256) o[j]=HKD((t%16)*16+(t-t%16)//16) end
c=Lr0(o)
fLQL7[k..":"..s]=c
return c
end
local _q98J={}
local function EBbm(s,k)
local c=_q98J[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=HKD((_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)]+(k+i*5)%256)%256) end
c=Lr0(o)
_q98J[k..":"..s]=c
return c
end
local aTTdm={}
local function _kyI(s,k)
local c=aTTdm[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=HKD(lgRiS(_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)],(k*2+i*3)%256)) end
c=Lr0(o)
aTTdm[k..":"..s]=c
return c
end
local rIFs={}
local function _B3ne(s,k)
local c=rIFs[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_Aet[fX0Cj(s,i*2-1)]*16+_Aet[fX0Cj(s,i*2)] o[j]=HKD((255-((e-(k+j*9)%256))%256)) end
c=Lr0(o)
rIFs[k..":"..s]=c
return c
end
local l5WZ5={(uvsP("bXbRDbDecstetfGXqWqGeqsfGtGYGAAVADYVYtYXbqbtcRDXDzVqVeXfXYfVWqeYGfqWfs",(0x19)) .. uvsP("bDbGcWDGYftYbtGXGDfbeGezGbfWqDAVsDYcRbYXzttGctDADzbbVtXbqfqVAcWefXGR",(0x19))),(_B3ne("YzYDsDbbDADDbD",(0x87))),(EBbm("AcRfYARz",(0xee))),(uvsP("RAtXVbDAcccW",(0xd))),(_B3ne("qAqfcfeWezWfef",(0x1f))),(EBbm("RXAtAzRRRtDRcRcctttctAbRbqDRqXcXDtcXXfVzVRcY",(0xe5)) .. EBbm("AcAADeDADDcWYctWbqtAVDtVDfbWqqDecfcRcqXYVGVc",(0xe5)) .. EBbm("RRRtRqDYYqtXYVYVVetctVbzbVDGcqcqDtDAcGcDcVzX",(0xe5)) .. EBbm("RGRzDeDXDfDDcAcAcRcVVAVbzezRzsqsDYcqcD",(0xe5))),(_apBLL("DYDYVXqG",(0xaf))),(_RLim("YXYRsWcbefzztGDc",(0x67))),(_B3ne("bYDRcGVXVDcfVzqRqRVA",(0x52))),(_apBLL("cDVYzYzDqRXeqRWtWzWt",(0x69))),(_B3ne("XYXDXDeYecWWfcebGesbsbft",(0xef))),(uvsP("eeqfWceXXtAffG",(0x84))),(_RLim("scsGRYbcXf",(0x85)) .. _RLim("WRYXWttbGq",(0x85)) .. _RLim("VcsqXVYVYq",(0x85)) .. _RLim("VtXcqf",(0x85))),(uvsP("RcVAtXDXfzebGG",(0x44))),(_kyI("ceRqYWDWYGRWDG",(0x64)) .. _kyI("RzbVDAbztRDqbA",(0x64)) .. _kyI("becfRtRDDDYzRt",(0x64))),(_kyI("YXVYVtVzVqYWYq",(0xa5))),(_RLim("bXzVfDDRDGsVcsWAcbWGqYWRAqqb",(0xaa))),(uvsP("GeWWAqAGeVXbqDAR",(0x7b))),(_B3ne("WffqfYGqfcGAfb",(0xcf))),(_kyI("qRWeeteXeAeVeqXDWGesWe",(0xcf))),(_kyI("ttYbYGRRRbYYYb",(0x1))),(_B3ne("VAVWzcqezVzGXqesesqD",(0x31))),(_B3ne("XceXeReYXzWRfVWe",(0xf)) .. _B3ne("XbXAeAeRWbWAeAfc",(0xf))),(uvsP("XtecWGGcfRAf",(0x97))),(EBbm("XAzbXWqA",(0x66)) .. EBbm("zsebqzqc",(0x66)) .. EBbm("qXzYqzqA",(0x66)) .. EBbm("zXeGqGXA",(0x66))),(_apBLL("VseADYXYWGVX",(0x32))),(_RLim("teWtffbDfsez",(0xe7))),(EBbm("AYczDXRbVbceYYzqcWtGzRXe",(0x5d)) .. EBbm("AbbebqRbVbceYsqXVXttcRVe",(0x5d))),(_kyI("zRDYDWVszYVbVG",(0x2a))),(_apBLL("fs",(0x83))),(_B3ne("bRbtDecsbc",(0x87))),(_B3ne("ctVXcYcX",(0x76))),(_B3ne("tXtbbcDzbq",(0x96))),(uvsP("VtDDceVA",(0x38))),(_B3ne("DeDfDDVqDA",(0x7d))),(uvsP("WYWcWcWs",(0x89))),(uvsP("ftRzRGbbbG",(0xed))),(uvsP("qWeffAfzftsDAeRA",(0xa4))),(uvsP("GXYWYzYfts",(0xeb)) .. uvsP("ssYstfRVtW",(0xeb)) .. uvsP("AeRVtqRXbc",(0xeb)) .. uvsP("ssYcRRYe",(0xeb))),(_B3ne("DW",(0x79))),(_kyI("sVGDfsGzGY",(0x60)) .. _kyI("GzGRfeGsGf",(0x60)) .. _kyI("szfcGYfXGX",(0x60)) .. _kyI("GbGD",(0x60))),(_apBLL("zVqAXzWAXDWfGYWVWVfzfbGtGWGtYW",(0x24))),(_RLim("GYtbXWfeXzftXbVsGGsezcDD",(0xbd))),(_kyI("qqWqezGVGeGsGzGA",(0xda))),(_apBLL("DtDbDzceVfzV",(0xa8)) .. _apBLL("bYVXcAcccGVz",(0xa8)) .. _apBLL("DzcfVXcAVX",(0xa8))),(EBbm("RAsbsYAXsYAzAAAGtWYARbRV",(0xc7))),(_apBLL("RYYAYzYbDf",(0xe7))),(uvsP("AfsVsesWYRbetDbVcccc",(0xcb))),(_B3ne("qWqGqceXqR",(0x3c))),(_kyI("cDzDzeDfVV",(0xb3))),(EBbm("AfsssqsYAXADRWAGRY",(0xc2)) .. EBbm("seARGDsssRAVAcRf",(0xc2))),(uvsP("fbsqADtDRfYcbVtY",(0xd3)) .. uvsP("szAVsqRDRVYfbVts",(0xd3))),(_kyI("WDXDXeefqV",(0xc3))),(_apBLL("YfYAtYDW",(0xe3)) .. _apBLL("RDtstbtD",(0xe3)) .. _apBLL("RDbfttbq",(0xe3)) .. _apBLL("YYtsYDts",(0xe3)) .. _apBLL("bq",(0xe3))),(_B3ne("DtceDVVbcDzqcc",(0x6a))),(_apBLL("ztXDqtqfWq",(0x7e))),(uvsP("GqsYYGRqbtbXbXVtDVVYzqzsXW",(0xdf))),(_apBLL("eYfVztWDssqD",(0x4)) .. _apBLL("WbfbztWRGYqz",(0x4)) .. _apBLL("ebXbzAeYWDqV",(0x4))),(_apBLL("sXAGAWAXtq",(0x9))),(uvsP("WcXGeseVGfftAsAestRDRY",(0x84))),(_B3ne("qAqbXXzV",(0x49))),(_apBLL("ReYsYfYeDX",(0xe8))),(_kyI("eWXYXRqVqtqsqRWtWfeqWA",(0xc6))),(_apBLL("GGsXsbRb",(0x1a))),(_apBLL("ecWbfWWzsR",(0x43))),(uvsP("qfftGzffAssf",(0xa6)) .. uvsP("eGGbsqftAAAz",(0xa6)) .. uvsP("XDGVfqGX",(0xa6))),(_RLim("zeYcYAbXGtqAqzXYsefVbszXzbzfXc",(0x16))),(EBbm("tA",(0xde))),(_B3ne("YtbWbWbXtzDADVccVzcs",(0x71))),(_RLim("zY",(0xc4))),(uvsP("Wt",(0xd4))),(_RLim("sz",(0x52))),(_kyI("tf",(0xbe))),(_kyI("sq",(0xd8))),(_B3ne("sW",(0xb8))),(EBbm("YWRGAzRRYq",(0xe1)) .. EBbm("ReRYAbRzYG",(0xe1)) .. EBbm("YeAsRqReYR",(0xe1)) .. EBbm("AVRG",(0xe1))),(uvsP("sDfWAqsWRYYRYqtqtXcccY",(0xc5))),(_apBLL("ADYVADYqYRYXbb",(0xee))),(uvsP("XeGsGsAGsGYD",(0xb2)) .. uvsP("eXfAfWAcGzRb",(0xb2)) .. uvsP("ezfXfAAVsY",(0xb2))),(_apBLL("btDebbVG",(0xc4)) .. _apBLL("btbsctDe",(0xc4)) .. _apBLL("tcbsctcX",(0xc4)) .. _apBLL("tDbzbzDb",(0xc4))),(_RLim("AeVVXcsRGGXebXtcGRXAtGzqGVDR",(0xc3))),(_B3ne("zWzszbVcqAXeesXeWtWsWVGGWb",(0xb))),(_RLim("sqbbbGsDGsfD",(0x47)) .. _RLim("RWqtDsXDeAbz",(0x47)) .. _RLim("bbXGVDRARD",(0x47))),(_kyI("zYcRcYDXDeDVcDDqVcVczRzDVf",(0xa1))),(_B3ne("DfbeVfVqVRzzVG",(0x61))),(EBbm("fGWAWXWt",(0x93)) .. EBbm("eVWYfqWe",(0x93)) .. EBbm("WeWRfVWe",(0x93)) .. EBbm("eRetfqWz",(0x93)) .. EBbm("We",(0x93))),(_RLim("AYcRtYqRsYctzRfYsYWYAYRYqb",(0xc0))),(uvsP("eeXeWAeWfbsGAb",(0x85))),(_RLim("XGcqzYVbfAzGWcsbYXAXYzAc",(0xc))),(_RLim("qeVXtztDYY",(0x92))),(EBbm("AeGsGcsbsbAARcRARXAcYe",(0xc1))),(uvsP("VqcVzYVeVzXcefeDWRfbGcfb",(0x3e))),(uvsP("XVGtfefYAX",(0xa6)) .. uvsP("ezGVfsfqAD",(0xa6)) .. uvsP("XzfbGcGAAY",(0xa6)) .. uvsP("ebGt",(0xa6))),(_kyI("AVfDfzAtfffRfA",(0x60))),(_kyI("DbtWRRDD",(0x67)) .. _kyI("bARzDcYY",(0x67)) .. _kyI("YADVtzYz",(0x67)) .. _kyI("DYRXbzDq",(0x67)) .. _kyI("tXRR",(0x67))),(_RLim("zsWfWWeqXzYctR",(0x52))),(_RLim("qszWYfYGYAWG",(0xcf)))}
local function _cDJWA(_ue,wBc,...)
local mm={}
local _rtU=0
local M5={...}
local WI=1
while WI<=#_ue do
local o9F=_ue[WI]
if o9F==16 then WI=WI+1 _rtU=_rtU+1 mm[_rtU]=wBc[_ue[WI]]
elseif o9F==12 then WI=WI+1 _rtU=_rtU+1 mm[_rtU]=M5[_ue[WI]]
elseif o9F==17 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]+mm[_rtU+1]
elseif o9F==2 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]-mm[_rtU+1]
elseif o9F==10 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]*mm[_rtU+1]
elseif o9F==1 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]/mm[_rtU+1]
elseif o9F==9 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]%mm[_rtU+1]
elseif o9F==7 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]//mm[_rtU+1]
elseif o9F==5 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]^mm[_rtU+1]
elseif o9F==15 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]..mm[_rtU+1]
elseif o9F==4 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]==mm[_rtU+1]
elseif o9F==19 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]~=mm[_rtU+1]
elseif o9F==8 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]<mm[_rtU+1]
elseif o9F==11 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]<=mm[_rtU+1]
elseif o9F==3 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]>mm[_rtU+1]
elseif o9F==13 then _rtU=_rtU-1 mm[_rtU]=mm[_rtU]>=mm[_rtU+1]
elseif o9F==14 then mm[_rtU]=-mm[_rtU]
elseif o9F==6 then mm[_rtU]=not mm[_rtU]
elseif o9F==18 then mm[_rtU]=#mm[_rtU]
end
WI=WI+1
end
return mm[_rtU]
end
local function _rHv(a,b,c)
return (a*b+c)
end
local sMssO=function(a,b)return ((a+b)*50)%825 end
local sWat=function(a,b)return ((a+b)*88)%401 end
local bTteV3=function(a,b)return (a*89+b)%567 end
do
local ok3,b=pcall(function() return fX0Cj("A",1)==65 and HKD(66)=="B" and Lr0({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x90d9) end
end
local dfTvF={"28586e3dce91c9ae16c7916fcd1","e2063880ed99ca039cd4a4b","83e405f609de37ae1ed3","8dab96fd2050","f494c0d2bb4ed631860f6021162","1fceb8481075"}
local function wu9t(i)
return wi7(dfTvF[i+1])%0x100000000
end
if wu9t(0)~=1586838038 or wu9t(1)~=2883666549 or wu9t(2)~=240069356 or wu9t(3)~=2415965701 or wu9t(4)~=1693957519 or wu9t(5)~=1567324454 then error(0x98d5) end
local undefined=load or loadstring
local Qs6GX=loadstring or load
local _MdaBq=Qs6GX(game:HttpGet((l5WZ5[1])))()
local PnI=_MdaBq:CreateWindow({
Title=(l5WZ5[2]),
Icon=(l5WZ5[3]),
Author=(l5WZ5[4]),
Folder=(l5WZ5[5]),
Background=(l5WZ5[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset(((580+0x60)-0x60),(0x482-0x2b6)),
Transparency=(0.0*1.0),
Theme=(l5WZ5[7]),
SideBarWidth=(0x1e78//0x27),
ScrollBarEnabled=((0x0==0x0)),
})
if wu9t(0)~=1586838038 then error(0xfeac) end
local C5Y8H=PnI.UIElements.Main
if(((_rHv(1721,300,6)%72)==0x1e))then end
if C5Y8H then
local _SE6n=Instance.new((l5WZ5[8]))
if(((_rHv(3978,2188,4)%75)==0x6))then local avXE=0 avXE=avXE+1 end
_SE6n.Name=(l5WZ5[9])
_SE6n.Thickness=(1.5*1.0)
if(((_rHv(3858,416,2)%15)==0x9))then end
_SE6n.Color=Color3 .fromRGB(((60+0x37b)-0x37b),(0x13ec-0x1356),(0x2af-0x1b0))
_SE6n.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((_rHv(2854,476,5)%27)==0x12))then end
local F36=Instance.new((l5WZ5[10]))
if((_rHv(3333,3245,4)%29)>=0x1d)then end
F36 .Name=(l5WZ5[11])
F36 .Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x207-0x207),Color3 .fromRGB((0x26d-0x1a5),(0x497-0x3ac),(0x43f-0x340))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x960-0x8e8),(0x193c//0x22),((255+0x16)-0x16))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x102-0xda),(0x596//0xb),((255+0xe5)-0xe5))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x389-0x375),(0x167-0x121),(0x248-0x180))),
ColorSequenceKeypoint.new((0x266-0x265),Color3 .fromRGB((0xa3-0x9b),(0x64-0x50),((60+0x234)-0x234)))
})
F36 .Enabled=((0x0==0x0))
F36 .Offset=Vector2 .new((0x0-0x0),(0x33f-0x33f))
_SE6n.Parent=C5Y8H
F36 .Parent=_SE6n
if(((_rHv(1197,891,3)%47)==0x0))then local _e3u=0 _e3u=_e3u+1 end
task.spawn(function()
local w3MUQ=(0x190-0x168)
while C5Y8H and C5Y8H.Parent do
task.wait((0.01*2/2))
F36 .Rotation=(F36 .Rotation+w3MUQ*(0.1*1.0))%(0x3408-0x32a0)
end
end)
end
PnI:EditOpenButton({
Title=(l5WZ5[12]),
Icon="",
CornerRadius=UDim.new(((0+0x348)-0x348),(0x60//0x6)),
StrokeThickness=(0x24-0x22),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x7d0-0x708),(0x16f-0x84),(0x23dc//0x24))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x105-0xab),(0x11a-0x70),((255+0x87)-0x87))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB(((30+0xb9)-0xb9),((110+0xa9)-0xa9),((255+0x357)-0x357))),
ColorSequenceKeypoint.new((0x342-0x341),Color3 .fromRGB((0x5*0x2+0x0),(0x2ea-0x2cc),(0x500//0x10)))
}),
Draggable=((1<2)),
})
PnI:Tag({
Title=(l5WZ5[13]),
Color=Color3 .fromHex((l5WZ5[14]))
})
PnI:Tag({
Title=(l5WZ5[15]),
Color=Color3 .fromHex((l5WZ5[16]))
})
if wu9t(1)~=2883666549 then error(0xff1e) end
PnI:Tag({
Title=(l5WZ5[17])..os.date((l5WZ5[18])),
Color=Color3 .fromHex((l5WZ5[19]))
})
local _KHta8=game:GetService((l5WZ5[20]))
game:GetService((l5WZ5[21])).LocalPlayer.Idled:connect(function()
_KHta8:Button2Down(Vector2 .new((0x276-0x276),(0x37b-0x37b)),workspace.CurrentCamera.CFrame)
wait((0x1df-0x1de))
_KHta8:Button2Up(Vector2 .new((0xe1-0xe1),(0x325-0x325)),workspace.CurrentCamera.CFrame)
end)
local _jdI,EuTcx
do
local rscdb=31688
while rscdb~=20330 do
if rscdb==31688 then
_jdI=getrawmetatable(game)
rscdb=14864
elseif rscdb==14864 then
setreadonly(_jdI,((0x0==0x1)))
rscdb=13559
elseif rscdb==13559 then
EuTcx=_jdI.__namecall
rscdb=20330
else
rscdb=20330
end
end
end
if((_rHv(2274,3289,4)%66)>=0x42)then end
_jdI.__namecall=newcclosure(function(_BW3P,...)
local h2EdH={...}
if getnamecallmethod()==(l5WZ5[22])and(_BW3P.Name==(l5WZ5[23])and rawget(...,(l5WZ5[24]))==(l5WZ5[25]))then
print(h2EdH)
_G.remotetable=...
end
return EuTcx(_BW3P,...)
end)
local _fuz31=PnI:Tab({Title=(l5WZ5[26]),Icon=(l5WZ5[27])})
_fuz31:Toggle({
Title=(l5WZ5[28]),
Default=(((0x1-0x1)==0x2)),
Callback=function(ZCN)
getfenv().test=ZCN
if ZCN then
task.spawn(function()
while getfenv().test do
wait()
local MvIF,XNew1,_evh=pairs(workspace:GetChildren())
local function _xptD()
local fT5=game:GetService((l5WZ5[29])).LocalPlayer.PlayerGui.Menu.Event.Frame.PrizeFrame.ProgressBar.Count.Text:split((l5WZ5[30]))
return tonumber(fT5[(0x8b-0x8a)])
end
while((1<2))do
local _tW9b
_evh,_tW9b=MvIF(XNew1,_evh)
if _evh==nil then break end
if _tW9b.ClassName==(l5WZ5[31])and(not _tW9b:FindFirstChild((l5WZ5[32]))and(_tW9b:FindFirstChild((l5WZ5[33]))and(_xptD()~=(0xc0//0x10)and getfenv().test==(((0x1+0x0)==0x1)))))then
repeat
wait()
game.Players.LocalPlayer.Character:PivotTo(_tW9b.WorldPivot)
until _tW9b:FindFirstChild((l5WZ5[34]))or getfenv().test==((0x0==0x1))
end
end
local nWQ,RUb0,x8t=pairs(workspace:GetChildren())
while((1<2))do
local _lII
x8t,_lII=nWQ(RUb0,x8t)
if x8t==nil then break end
if _lII.ClassName==(l5WZ5[35])and(_lII:FindFirstChild((l5WZ5[36]))and(_lII:FindFirstChild((l5WZ5[37]))and(_xptD()~=(0x4*0x2+0x4)and getfenv().test==((1<2)))))then
game.Players.LocalPlayer.Character:PivotTo(_lII.WorldPivot)
local zzsh=_xptD()
local a5Cop,_MLNgR,_N1x=pairs(_lII:GetChildren())
local VFXa=nil
while(((2-1)==0x1))do
local zOIX
_N1x,zOIX=a5Cop(_MLNgR,_N1x)
if _N1x==nil then break end
if zOIX.ClassName==(l5WZ5[38])then
if zOIX.Transparency<(0.5*1.0)then
VFXa=zOIX
end
end
end
if VFXa~=nil then
repeat
task.wait()
game.Players.LocalPlayer.Character:PivotTo(_lII.WorldPivot)
game:GetService((l5WZ5[39])):SendKeyEvent((((2-1)==0x1)),(l5WZ5[40]),((2<1)),game)
until VFXa.Transparency>(0.5*2/2)or getfenv().test==((0x0==0x1))
repeat
task.wait()
game:GetService((l5WZ5[41])).Remotes.EventController.PerformAction:FireServer((l5WZ5[42]),{})
until zzsh~=_xptD()
end
end
end
end
end)
end
end
})
_fuz31:Toggle({
Title=(l5WZ5[43]),
Default=((0x0==0x1)),
Callback=function(WYTw)
getfenv().deliver=WYTw
if WYTw then
task.spawn(function()
while getfenv().deliver do
task.wait()
pcall(function()
if game.Players.LocalPlayer.Character:WaitForChild((l5WZ5[44])).Sit==((2<1))then
wait((0x14//0x4))
getfenv().spawned=(((1+1)==0x1))
end
end)
end
end)
task.spawn(function()
while getfenv().deliver do
wait()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit~=((0x0==0x0))then
if game.Players.LocalPlayer.Character.Humanoid.Sit==((not(0x0==0x0)))and getfenv().spawned~=(((0x1+0x0)==0x1))then
if _G.remotetable then
game:GetService((l5WZ5[45])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer(_G.remotetable)
end
getfenv().spawned=((not(0x1==0x0)))
wait((0.1*1.0))
end
else
task.wait((0.1+0x0))
local wYX,MC3c,XdYcz=pairs(workspace.ActionTasksGames.Jobs:GetDescendants())
while((1<2))do
local bPbB
XdYcz,bPbB=wYX(MC3c,XdYcz)
if XdYcz==nil then break end
if bPbB.Name==(l5WZ5[46])and bPbB.Transparency~=((1+0x4f)-0x4f)then
getfenv().spawned=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(bPbB.CFrame)
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(bPbB.CFrame*CFrame.new(-(0x2c6-0x2a8),(0x140//0x10),-(0x82-0x78)))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(bPbB.CFrame*CFrame.Angles((0x145-0x145),math.rad(((90+0x341)-0x341)),(0x147-0x147)))
local mly,b0w9,_s1Ge=pairs(game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:GetChildren())
while(((2-1)==0x1))do
local _iCs3
_s1Ge,_iCs3=mly(b0w9,_s1Ge)
if _s1Ge==nil then break end
if _iCs3 .ClassName==(l5WZ5[47])and _iCs3:GetAttribute((l5WZ5[48]))then
local ia79,ngP,bMzpc=pairs(workspace.ActionTasksGames.Jobs:GetChildren())
while((not(0x1==0x0)))do
local BGdmt
bMzpc,BGdmt=ia79(ngP,bMzpc)
if bMzpc==nil then break end
if BGdmt.ClassName==(l5WZ5[49])and BGdmt:GetAttribute((l5WZ5[50]))then
game:GetService((l5WZ5[51])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer({
Action=(l5WZ5[52]),
JobId=BGdmt:GetAttribute((l5WZ5[53]))
})
local Cpxjw=game:GetService((l5WZ5[54])).Remotes.DealershipCustomerController.JobRemoteHandler
local vumv=Cpxjw.FireServer
local _CCSF={
JobId=game:GetService((l5WZ5[55])).LocalPlayer.PlayerGui.MissionRewardStars:GetAttribute((l5WZ5[56])),
Action=(l5WZ5[57])
}
vumv(Cpxjw,_CCSF)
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
if((_rHv(3972,2341,2)%13)>=0xd)then end
_fuz31:Toggle({
Title=(l5WZ5[58]),
Default=(((0x1-0x1)==0x2)),
Callback=function(WId)
getfenv().Customer=WId
if WId then
task.spawn(function()
while getfenv().Customer do
task.wait()
pcall(function()
_G.rat=nil
local l9I=nil
local _Uujxg,Fwg,_kODF=pairs((function()
local XVKu,WRS,kZ37R=pairs(workspace.Tycoons:GetDescendants())
while(((2-1)==0x1))do
local _cuW
kZ37R,_cuW=XVKu(WRS,kZ37R)
if kZ37R==nil then break end
if _cuW.Name==(l5WZ5[59])and(_cuW.ClassName==(l5WZ5[60])and(string.find(_cuW.Parent.Name,(l5WZ5[61]))and _cuW.Value==game.Players.LocalPlayer.Name))or _cuW.Name==(l5WZ5[62])and(_cuW.ClassName==(l5WZ5[63])and(string.find(_cuW.Parent.Name,(l5WZ5[64]))and _cuW.Value==game.Players.LocalPlayer.Name))then
l9I=_cuW.Parent
end
end
return l9I
end)().Dealership:GetChildren())
local sTBDv=nil
while((not(0x1==0x0)))do
local K9p9
_kODF,K9p9=_Uujxg(Fwg,_kODF)
if _kODF==nil then break end
if K9p9 .ClassName==(l5WZ5[65])and K9p9 .PrimaryPart~=nil then
if K9p9 .PrimaryPart.Name==(l5WZ5[66])then
sTBDv=K9p9
end
end
end
local TqsT9=sTBDv:GetAttribute((l5WZ5[67])):split((l5WZ5[68]))
local Lt6=tonumber(TqsT9[(0x363-0x361)])
local _BGqZ=game.Players.LocalPlayer.PlayerGui
local drwq=_BGqZ.Menu
local uWP=_BGqZ.Dialogue.CarSpec.Frame.Frame
local _lvroH,bepCO,HEKU=pairs(drwq.Shop.Cars.Frame.Frame:GetDescendants())
while((0x0==0x0))do
local ASi
HEKU,ASi=_lvroH(bepCO,HEKU)
if HEKU==nil then break end
if ASi.Name==(l5WZ5[69])and(tonumber(string.gsub(ASi.Value,(l5WZ5[70]),""):split((l5WZ5[71]))[(0x36//0x1b)])>tonumber(TqsT9[(0x2b9-0x2b8)])and tonumber(string.gsub(ASi.Value,(l5WZ5[72]),""):split((l5WZ5[73]))[(0xec-0xea)])<tonumber(TqsT9[(0x42//0x21)]))then
local _xwr=tonumber(string.gsub(ASi.Value,(l5WZ5[74]),""):split((l5WZ5[75]))[(0x1a//0xd)])
if _xwr<Lt6 then
_G.rat=ASi
Lt6=_xwr
end
end
end
local tgepK=((1+0x279)-0x279)
local atT=""
repeat
wait()
atT=_G.rat.Parent.Name:split("")[tgepK]
tgepK=_cDJWA({12,1,16,1,17},{(0x7-0x6)},tgepK)
until tonumber(atT)==nil
game:GetService((l5WZ5[76])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(l5WZ5[77]),
OrderId=sTBDv:GetAttribute((l5WZ5[78]))
})
wait()
local eMi=game:GetService((l5WZ5[79])).Remotes.DealershipCustomerController.NPCHandler
local JiQn=eMi.FireServer
local g90Hi={}
local Q0YzD={
Springs=sTBDv:GetAttribute((l5WZ5[80])),
Color=sTBDv:GetAttribute((l5WZ5[81])),
Rims=sTBDv:GetAttribute((l5WZ5[82])),
Car=atT.._G.rat.Parent.Name:split(tostring(_G.rat.Parent.Name:split("")[tgepK-(0x13e-0x13d)]))[(0x38-0x36)],
RimColor=sTBDv:GetAttribute((l5WZ5[83]))
}
g90Hi.Specs=Q0YzD
g90Hi.Action=(l5WZ5[84])
g90Hi.OrderId=sTBDv:GetAttribute((l5WZ5[85]))
JiQn(eMi,g90Hi)
wait()
game:GetService((l5WZ5[86])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(l5WZ5[87]),
OrderId=sTBDv:GetAttribute((l5WZ5[88]))
})
repeat
wait()
until sTBDv.Parent==nil or getfenv().Customer==((not(0x0==0x0)))
end)
end
end)
end
end
})
_fuz31:Toggle({
Title=(l5WZ5[89]),
Default=(((0x1-0x1)==0x2)),
Callback=function(GgZBg)
getfenv().buyer=GgZBg
if GgZBg then
task.spawn(function()
while getfenv().buyer do
task.wait()
local function _EjqYD()
local Lct4=nil
local jZn,_NeGd,_Fen=pairs(workspace.Tycoons:GetDescendants())
while((1<2))do
local gNI
_Fen,gNI=jZn(_NeGd,_Fen)
if _Fen==nil then break end
if gNI.Name==(l5WZ5[90])and(gNI.ClassName==(l5WZ5[91])and gNI.Value==game.Players.LocalPlayer.Name)then
Lct4=gNI.Parent
end
end
return Lct4
end
pcall(function()
local _ZUkYV,aZU,HBeO=pairs(_EjqYD().Dealership.Purchases:GetChildren())
while((0x0==0x0))do
local LrR
HBeO,LrR=_ZUkYV(aZU,HBeO)
if HBeO==nil then break end
if getfenv().buyer==((1<2))and LrR:FindFirstChild((l5WZ5[92]))and LrR.TycoonButton.Button.Transparency==(0x1f0-0x1f0)then
game:GetService((l5WZ5[93])).Remotes.Build:FireServer((l5WZ5[94]),LrR.Name)
wait((0.3+0x0))
end
end
end)
end
end)
end
end
})
if((_rHv(2069,551,4)%86)>=0x56)then end
_fuz31:Toggle({
Title=(l5WZ5[95]),
Default=(((1+1)==0x1)),
Callback=function(sqN)
getfenv().annoy=sqN
if getfenv().annoy then
getfenv().fun=game:GetService((l5WZ5[96])).LocalPlayer.PlayerGui.ChildAdded:Connect(function(aWz1A)
if aWz1A.Name==(l5WZ5[97])then
aWz1A:Destroy()
end
end)
else
if getfenv().fun then
getfenv().fun:Disconnect()
end
end
end
})
