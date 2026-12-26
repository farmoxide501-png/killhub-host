--[[ KillHub min | YBA Auto-Pickup + Bypass + ESP + AutoSell + AutoHop 15 ]]

local P,R,T,U,S,TP,H=game:GetService("Players"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("UserInputService"),game:GetService("ReplicatedStorage"),game:GetService("TeleportService"),game:GetService("HttpService")
local LP=P.LocalPlayer
local p=function(f)local o,e=pcall(f)if not o then warn("[KillHub]",e)end end
local N=function(c,t,pa)local o=Instance.new(c)for k,v in pairs(t or{})do o[k]=v end if pa then o.Parent=pa end return o end
local C=function(o,r)return N("UICorner",{CornerRadius=UDim.new(0,r or 6)},o)end
local hrp=function()local c=LP.Character return c and c:FindFirstChild("HumanoidRootPart")end
local box=function()local s=workspace:FindFirstChild("Item_Spawns")return s and s:FindFirstChild("Items")end

-- BYPASS
p(function()if hookmetamethod and newcclosure and checkcaller then local o o=hookmetamethod(game,"__namecall",newcclosure(function(s,...)if not checkcaller()and typeof(s)=="Instance"and s.Name=="Returner"then return"  ___XP DE KEY"end return o(s,...)end))end end)
p(function()local m=getrawmetatable(Vector3.new())if not m then return end setreadonly(m,false)local o=m.__index m.__index=newcclosure(function(s,i)if not checkcaller()and(i=="magnitude"or i=="Magnitude")then local c=getcallingscript()if c and typeof(c)=="Instance"and c.Name=="ItemSpawn"then return 0 end end return o(s,i)end)setreadonly(m,true)end)
p(function()if hookfunction then local o=workspace.Raycast hookfunction(workspace.Raycast,function(s,a,b,c)local cs=getcallingscript()if cs then local n=tostring(cs):lower()if n:find("anti")or n:find("cheat")or n:find("check")or n:find("valid")or n:find("verify")or n:find("wall")then return nil end end return o(s,a,b,c)end)end end)

-- CONFIG
local F={en=0,tp=1,esp=1,ntf=1,sell=1,hop=1,delay=1.4,spd=55,lim=15,hopD=4,sel={},
sells={["Mysterious Arrow"]=1,["Rokakaka"]=1,["Pure Rokakaka"]=1,["Stone Mask"]=1,["Diamond"]=1,["Gold Coin"]=1,["Steel Ball"]=1,["Ancient Scroll"]=1,["DIO Diary"]=1,["Quinton's Glove"]=1,["Zeppeli's Headband"]=1,["Rib Cage"]=1,["Left Arm"]=1,["Green Baby"]=1},
keep={["Lucky Arrow"]=1,["Lucky Stone Mask"]=1}}
local cnt,pause,hopping,stat=0,false,false,nil

-- GUI
local PG=LP:WaitForChild("PlayerGui",10)if not PG then return end
local og=PG:FindFirstChild("KillHub")if og then og:Destroy()end
p(function()
local sg=N("ScreenGui",{Name="KillHub",ResetOnSpawn=false,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PG)
local w=N("Frame",{Size=UDim2.new(0,480,0,320),Position=UDim2.new(0.5,-240,0.5,-160),BackgroundColor3=Color3.fromRGB(20,20,28),BorderSizePixel=0},sg)C(w,12)N("UIStroke",{Color=Color3.fromRGB(200,40,40),Thickness=1.5,Transparency=0.3},w)
N("TextLabel",{Size=UDim2.new(1,-70,0,36),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text="💀 KillHub",TextColor3=Color3.fromRGB(230,230,255),TextSize=16,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=5},w)
local xb=N("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-32,0,5),BackgroundColor3=Color3.fromRGB(200,60,60),Text="X",TextColor3=Color3.new(1,1,1),TextSize=14,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=10},w)C(xb,6)
local mb=N("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-62,0,5),BackgroundColor3=Color3.fromRGB(80,80,120),Text="—",TextColor3=Color3.new(1,1,1),TextSize=14,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=10},w)C(mb,6)
local side=N("Frame",{Size=UDim2.new(0,120,1,-44),Position=UDim2.new(0,6,0,40),BackgroundColor3=Color3.fromRGB(28,28,40),BorderSizePixel=0},w)C(side,8)
local tabs={"AutoFarm","Visuals","Settings"}local Tf,Tb={},{}
local sw=function(nm)for n,f in pairs(Tf)do f.Visible=(n==nm)end for n,b in pairs(Tb)do b.BackgroundColor3=(n==nm)and Color3.fromRGB(70,70,130)or Color3.fromRGB(28,28,40)end end
for i,nm in ipairs(tabs)do
local t=N("TextButton",{Size=UDim2.new(1,-12,0,30),Position=UDim2.new(0,6,0,6+(i-1)*34),BackgroundColor3=(nm=="AutoFarm")and Color3.fromRGB(70,70,130)or Color3.fromRGB(28,28,40),Text="  "..nm,TextColor3=Color3.fromRGB(230,230,255),TextSize=12,Font=Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},side)C(t,6)
Tb[nm]=t t.MouseButton1Click:Connect(function()sw(nm)end)end
local Cc=N("Frame",{Size=UDim2.new(1,-136,1,-50),Position=UDim2.new(0,130,0,40),BackgroundTransparency=1},w)
local mk=function(nm)local f=N("ScrollingFrame",{Size=UDim2.new(1,-6,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(90,90,255),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=(nm=="AutoFarm")},Cc)Tf[nm]=f return f end
local farm,viz,set=mk("AutoFarm"),mk("Visuals"),mk("Settings")
local tg=function(pt,lb,df,cb,y)
local f=N("Frame",{Size=UDim2.new(1,0,0,32),Position=UDim2.new(0,0,0,y),BackgroundColor3=Color3.fromRGB(30,30,42),BorderSizePixel=0},pt)C(f,6)
N("TextLabel",{Size=UDim2.new(1,-56,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text=lb,TextColor3=Color3.fromRGB(220,220,240),TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},f)
local swf=N("Frame",{Size=UDim2.new(0,38,0,18),Position=UDim2.new(1,-48,0.5,-9),BackgroundColor3=df and Color3.fromRGB(90,90,255)or Color3.fromRGB(60,60,75),BorderSizePixel=0},f)C(swf,9)
local kn=N("Frame",{Size=UDim2.new(0,14,0,14),Position=df and UDim2.new(1,-16,0.5,-7)or UDim2.new(0,2,0.5,-7),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},swf)C(kn,7)
local b=N("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},f)local st=df
b.MouseButton1Click:Connect(function()st=not st
T:Create(kn,TweenInfo.new(0.15),{Position=st and UDim2.new(1,-16,0.5,-7)or UDim2.new(0,2,0.5,-7)}):Play()
T:Create(swf,TweenInfo.new(0.15),{BackgroundColor3=st and Color3.fromRGB(90,90,255)or Color3.fromRGB(60,60,75)}):Play()cb(st)end)end
local y=0
tg(farm,"🔋 Авто-подбор",F.en,function(v)F.en=v end,y)y=y+36
tg(farm,"📍 Плавное перемещение",F.tp,function(v)F.tp=v end,y)y=y+36
tg(farm,"💰 Автопродажа",F.sell,function(v)F.sell=v end,y)y=y+36
tg(farm,"🌐 Автохоп после "..F.lim,F.hop,function(v)F.hop=v end,y)y=y+36
y=0 tg(viz,"👁️ ESP на предметы",F.esp,function(v)F.esp=v end,y)y=y+36
N("TextLabel",{Size=UDim2.new(1,-8,0,16),Position=UDim2.new(0,4,0,y),BackgroundTransparency=1,Text="ESP подсвечивает предметы жёлтым",TextColor3=Color3.fromRGB(150,150,180),TextSize=9,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},viz)
y=0 tg(set,"🔔 Уведомления",F.ntf,function(v)F.ntf=v end,y)y=y+38
N("TextLabel",{Size=UDim2.new(1,0,0,16),Position=UDim2.new(0,2,0,y),BackgroundTransparency=1,Text="📦 Whitelist:",TextColor3=Color3.fromRGB(200,200,230),TextSize=10,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},set)y=y+18
local wl=N("TextBox",{Size=UDim2.new(1,-4,0,26),Position=UDim2.new(0,2,0,y),BackgroundColor3=Color3.fromRGB(35,35,48),BorderSizePixel=0,Text="",PlaceholderText="Lucky Arrow, Mysterious Arrow",TextColor3=Color3.fromRGB(230,230,255),PlaceholderColor3=Color3.fromRGB(120,120,140),TextSize=10,Font=Enum.Font.Gotham},set)C(wl,5)
wl.FocusLost:Connect(function()F.sel={}for n in wl.Text:gmatch("[^,]+")do local t=n:match("^%s*(.-)%s*$")if t~=""then F.sel[t]=1 end end end)
y=y+32
N("TextLabel",{Size=UDim2.new(1,-4,0,16),Position=UDim2.new(0,2,0,y),BackgroundTransparency=1,Text="💡 RightShift — скрыть/показать",TextColor3=Color3.fromRGB(150,150,180),TextSize=9,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},set)
stat=N("TextLabel",{Size=UDim2.new(1,-136,0,18),Position=UDim2.new(0,130,1,-22),BackgroundTransparency=1,Text="📦 0 | ✅ 0 | 0/"..F.lim,TextColor3=Color3.fromRGB(150,150,180),TextSize=9,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},w)
local rs=N("TextButton",{Size=UDim2.new(0,44,0,44),Position=UDim2.new(0,14,0.5,-22),BackgroundColor3=Color3.fromRGB(0,140,150),Text="K",TextColor3=Color3.new(1,1,1),TextSize=18,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=20,Visible=false},sg)C(rs,22)N("UIStroke",{Color=Color3.fromRGB(0,220,220),Thickness=2},rs)
local hid=false
local setH=function(v)hid=v w.Visible=not v rs.Visible=v end
mb.MouseButton1Click:Connect(function()setH(true)end)
xb.MouseButton1Click:Connect(function()sg:Destroy()end)
-- перетаскивание rs
local rsDrag,rsStart,rsPos=false,nil,nil
rs.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then rsDrag=true rsStart=i.Position rsPos=rs.Position i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then rsDrag=false end end)end end)
U.InputChanged:Connect(function(i)if rsDrag and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-rsStart rs.Position=UDim2.new(rsPos.X.Scale,rsPos.X.Offset+d.X,rsPos.Y.Scale,rsPos.Y.Offset+d.Y)end end)
local rsClickMoved=false
rs.InputBegan:Connect(function()rsClickMoved=false end)
rs.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then rsClickMoved=true end end)
rs.MouseButton1Click:Connect(function()if not rsClickMoved then setH(false)end end)
local dg,ds,sp
local bar=N("Frame",{Size=UDim2.new(1,-70,0,36),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,ZIndex=4},w)
bar.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=true ds=i.Position sp=w.Position i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then dg=false end end)end end)
U.InputChanged:Connect(function(i)if dg and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-ds w.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)end end)
U.InputBegan:Connect(function(i,g)if not g and i.KeyCode==Enum.KeyCode.RightShift then setH(not hid)end end)
print("[KillHub] GUI ok")end)

-- UNLOCK
local unl=function()for _,d in ipairs(workspace:GetDescendants())do if d:IsA("ProximityPrompt")then p(function()d.MaxActivationDistance=10 d.RequiresLineOfSight=false d.HoldDuration=0 d.Enabled=true end)end end end
task.spawn(function()while true do if F.en or F.esp then unl()end task.wait(1)end end)

-- ESP
local EF=N("Folder",{Name="KillHubESP"},PG)local EC={}
local addE=function(pt,nm)if EC[pt]then return end
local bb=N("BillboardGui",{Size=UDim2.new(0,200,0,40),StudsOffset=Vector3.new(0,2,0),AlwaysOnTop=true,Adornee=pt},EF)
N("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=nm,TextColor3=Color3.fromRGB(255,255,100),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),TextSize=14,Font=Enum.Font.GothamBold},bb)
EC[pt]={bb,N("Highlight",{FillColor=Color3.fromRGB(255,255,100),FillTransparency=0.7,OutlineColor=Color3.fromRGB(255,255,0),OutlineTransparency=0,Adornee=pt},EF)}end
local clrE=function()for _,d in pairs(EC)do p(function()d[1]:Destroy()d[2]:Destroy()end)end EC={}end
task.spawn(function()while true do if F.esp then local c=box()if c then local sn={}for _,v in ipairs(c:GetChildren())do local q=v:FindFirstChild("ProximityPrompt",true)local pt=v:FindFirstChildOfClass("MeshPart")or v:FindFirstChildOfClass("Part")if q and pt and pt.Transparency<1 then local n=q.ObjectText or v.Name if not(next(F.sel)or F.sel[n])then sn[pt]=1 if not EC[pt]then addE(pt,n)end end end end for pt in pairs(EC)do if not sn[pt]or not pt:IsDescendantOf(workspace)then p(function()EC[pt][1]:Destroy()EC[pt][2]:Destroy()end)EC[pt]=nil end end else clrE()end elseif next(EC)then clrE()end task.wait(0.2)end end)

-- COUNTER
task.spawn(function()while true do if stat then local tot,al=0,0 local sn={}
for _,d in ipairs(workspace:GetDescendants())do if d:IsA("ProximityPrompt")and d.Enabled then local pa=d.Parent local pt=pa and(pa:IsA("BasePart")and pa or pa:FindFirstChildWhichIsA("BasePart"))if pt and pt.Transparency<1 and not sn[pt]then sn[pt]=1 tot=tot+1 local nm=d.ObjectText or(pa and pa.Name)or"?"if not(next(F.sel)or F.sel[nm])then al=al+1 end end end end
if tot==0 then for _,v in ipairs(workspace:GetDescendants())do if v:IsA("BasePart")and v.Transparency<1 then local n=v.Name:lower()if n:find("item")or n:find("coin")or n:find("arrow")or n:find("rokakaka")or n:find("mask")or n:find("diamond")then tot=tot+1 if not(next(F.sel)or F.sel[v.Name])then al=al+1 end end end end end
stat.Text="📦 "..tot.." | ✅ "..al.." | "..cnt.."/"..F.lim end task.wait(0.3)end end)

-- TRAVEL
local tc,ts=nil,0 local TT=1.6
local cT=function()if tc then p(function()tc:Disconnect()end)tc=nil end end
local go=function(pos,sp)cT()local c=LP.Character if not c then return false end local h=c:FindFirstChild("HumanoidRootPart")if not h then return false end local st=h.Position local d=(pos-st).Magnitude if d<3 then return true end
local tg_=pos+Vector3.new(math.random(-15,15)/10,0,math.random(-15,15)/10)local tm=math.max(0.08,d/(sp or F.spd))local t0=tick()ts=t0
tc=R.Heartbeat:Connect(function()if tick()-ts>TT then cT()return end local ch=LP.Character if not ch then cT()return end local hh=ch:FindFirstChild("HumanoidRootPart")if not hh then cT()return end local a=math.clamp((tick()-t0)/tm,0,1)a=1-(1-a)^2 local np=st:Lerp(tg_,a)hh.CFrame=CFrame.new(np+Vector3.new(math.random(-5,5)/100,0.10,math.random(-5,5)/100))if a>=1 then cT()end end)return true end

-- PICK
local pick=function(pt,q)local h=hrp()if not h or not pt or not pt:IsDescendantOf(workspace)then return false end
if F.tp then if not go(pt.Position,F.spd)then return false end local w_=0 while tc and w_<TT do task.wait(0.04)w_=w_+0.04 end task.wait(math.random(5,12)/100)end
local hh=hrp()if not hh then return false end if(pt.Position-hh.Position).Magnitude>15 then return false end
task.wait(math.random(8,20)/100)p(function()fireproximityprompt(q,0)end)task.wait(math.random(5,10)/100)
return not q:IsDescendantOf(workspace)or not pt:IsDescendantOf(workspace)end

-- NEAR
local near=function(h)local c=box()if not c then return nil end local b,bd=nil,math.huge
for _,v in ipairs(c:GetChildren())do local q=v:FindFirstChild("ProximityPrompt",true)local pt=v:FindFirstChildOfClass("MeshPart")or v:FindFirstChildOfClass("Part")
if q and pt and pt.Transparency<1 then local n=q.ObjectText or v.Name if not(next(F.sel)or F.sel[n])then local d=(pt.Position-h.Position).Magnitude if d<bd then bd=d b={pt=pt,q=q,n=n}end end end end return b end

-- SELL
local sell1=function(it)local c=LP.Character if not c then return false end local hm=c:FindFirstChildOfClass("Humanoid")local rm=c:FindFirstChild("RemoteEvent")local dl=S:FindFirstChild("Dialogue")local mr=dl and dl:FindFirstChild("Merchant")if not hm or not rm or not mr then return false end
p(function()hm:EquipTool(it)task.wait(0.3)if it.Parent==c then rm:FireServer("PromptTriggered",mr)task.wait(0.2)rm:FireServer("DialogueType",{Option="Option1",Dialogue="Dialogue1",NPC="Merchant"})task.wait(0.2)rm:FireServer("DialogueType",{Option="Option1",Dialogue="Dialogue5",NPC="Merchant"})rm:FireServer("EndDialogue",{Option="Option1",Dialogue="Dialogue5",NPC="Merchant"})task.wait(0.2)rm:FireServer("DialogueEnd",{Option="Option1",Dialogue="Dialogue5",NPC="Merchant"})task.wait(0.3)end end)
return it.Parent~=LP.Backpack and it.Parent~=LP.Character end
local sellall=function()local bp=LP:FindFirstChild("Backpack")if not bp then return 0 end local sd=0 local its={}
for _,v in ipairs(bp:GetChildren())do if v:IsA("Tool")then table.insert(its,v)end end local c=LP.Character if c then for _,v in ipairs(c:GetChildren())do if v:IsA("Tool")then table.insert(its,v)end end end
for _,it in ipairs(its)do if not F.keep[it.Name]and F.sells[it.Name]then if sell1(it)then sd=sd+1 end task.wait(0.15)end end return sd end

-- HOP
local srv=function()local u="https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"local o,r=pcall(function()return H:JSONDecode(game:HttpGet(u))end)if not o or not r or not r.data then return{}end local t={}for _,s in ipairs(r.data)do if s.playing and s.maxPlayers and s.playing<s.maxPlayers and s.id~=game.JobId then table.insert(t,s)end end return t end
local hop=function()local t=srv()if #t==0 then print("[KillHub] нет серверов")return false end table.sort(t,function(a,b)return(a.playing or 0)<(b.playing or 0)end)local tg_=t[1]print("[KillHub] hop: "..tg_.playing)
local ok_=false local cn cn=TP.TeleportInitFailed:Connect(function(pl,rs,er)if pl==LP then print("[KillHub] fail:",rs,er)if cn then cn:Disconnect()end end end)
p(function()TP:TeleportToPlaceInstance(game.PlaceId,tg_.id,LP)ok_=true end)task.delay(5,function()if cn then cn:Disconnect()end end)return ok_ end

-- LOOP
local lp=0
R.Heartbeat:Connect(function()
if not F.en or pause or hopping then return end if tick()-lp<F.delay then return end
if cnt>=F.lim then pause=true F.en=false
if F.sell then print("[KillHub] продано: "..sellall())end
if F.hop then hopping=true task.wait(F.hopD)if not hop()then hopping=false cnt=0 pause=false F.en=true print("[KillHub] hop fail")end
else cnt=0 pause=false F.en=true end return end
lp=tick()local h=hrp()if not h then return end local nr=near(h)if not nr then return end
if pick(nr.pt,nr.q)then cnt=cnt+1 if F.ntf then print("[KillHub] "..nr.n.." ("..cnt.."/"..F.lim..")")end task.wait(math.random(8,15)/10)end
end)
print("[KillHub] loaded (minimal, full features)")
