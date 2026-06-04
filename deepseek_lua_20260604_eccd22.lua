--[[
    Script Kiểm Tra ACC Blox Fruits - Delta Executor
    Chức năng: Xem Level, Tiền, Bounty, Gamepass, Trái, Kiếm, Súng,
               Fighting Style, Haki, Gạt cần, Phụ kiện, Chỉ số, Thành thạo
               + Xuất file báo cáo
]]

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "CheckACC"
gui.Parent = player.PlayerGui
gui.ResetOnSpawn = false

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 350, 0, 450)
main.Position = UDim2.new(0.5, -175, 0.2, 0)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = main

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
titleBar.BorderSizePixel = 0
titleBar.Parent = main

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -120, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Kiem Tra ACC Blox Fruits"
titleText.TextColor3 = Color3.fromRGB(255, 215, 0)
titleText.Font = Enum.Font.SourceSansBold
titleText.TextScaled = true
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- Minimize Button
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 55, 0, 25)
minBtn.Position = UDim2.new(1, -115, 0.5, -12)
minBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
minBtn.BorderSizePixel = 0
minBtn.Text = "Thu Nho"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.TextScaled = true
minBtn.Font = Enum.Font.SourceSansBold
minBtn.Parent = titleBar

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 55, 0, 25)
closeBtn.Position = UDim2.new(1, -58, 0.5, -12)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "Dong"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = titleBar

-- Content area (Scrolling)
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -80)
scroll.Position = UDim2.new(0, 5, 0, 40)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.CanvasSize = UDim2.new(0, 0, 0, 1000)
scroll.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 3)
list.Parent = scroll

-- Refresh Button
local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(0.55, -5, 0, 30)
refreshBtn.Position = UDim2.new(0, 5, 1, -35)
refreshBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
refreshBtn.BorderSizePixel = 0
refreshBtn.Text = "Lam Moi"
refreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
refreshBtn.TextScaled = true
refreshBtn.Font = Enum.Font.SourceSansBold
refreshBtn.Parent = main

-- Export Button
local exportBtn = Instance.new("TextButton")
exportBtn.Size = UDim2.new(0.4, -5, 0, 30)
exportBtn.Position = UDim2.new(0.57, 3, 1, -35)
exportBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
exportBtn.BorderSizePixel = 0
exportBtn.Text = "Xuat File"
exportBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
exportBtn.TextScaled = true
exportBtn.Font = Enum.Font.SourceSansBold
exportBtn.Parent = main

-- Status label
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -10, 0, 20)
status.Position = UDim2.new(0, 5, 1, -55)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(0, 255, 0)
status.TextScaled = true
status.Font = Enum.Font.SourceSans
status.Visible = false
status.Parent = main

-- Helper functions
local function fmt(n)
    if not n or n==0 then return "0" end
    local s=tostring(n)local r=""local l=#s
    for i=1,l do r=r..s:sub(i,i)if(l-i)%3==0 and i~=l then r=r.."."end end
    return r
end

local function addSection(title,color)
    local f=Instance.new("Frame",scroll)
    f.Size=UDim2.new(1,0,0,26)
    f.BackgroundColor3=Color3.fromRGB(35,35,35)
    f.BorderSizePixel=0
    local lb=Instance.new("TextLabel",f)
    lb.Size=UDim2.new(1,0,1,0)
    lb.BackgroundTransparency=1
    lb.Text=title
    lb.TextColor3=color or Color3.fromRGB(255,255,255)
    lb.Font=Enum.Font.SourceSansBold
    lb.TextScaled=true
    lb.TextXAlignment=Enum.TextXAlignment.Center
    return f
end

local function addLine(text,color)
    local f=Instance.new("Frame",scroll)
    f.Size=UDim2.new(1,0,0,24)
    f.BackgroundColor3=Color3.fromRGB(40,40,40)
    f.BorderSizePixel=0
    local lb=Instance.new("TextLabel",f)
    lb.Size=UDim2.new(1,-6,1,0)
    lb.Position=UDim2.new(0,6,0,0)
    lb.BackgroundTransparency=1
    lb.Text=text
    lb.TextColor3=color or Color3.fromRGB(255,255,255)
    lb.Font=Enum.Font.SourceSans
    lb.TextScaled=true
    lb.TextXAlignment=Enum.TextXAlignment.Left
    return f,lb
end

local function findItems(container,keywords,list)
    if not container then return end
    for _,item in pairs(container:GetChildren())do
        if item:IsA("Tool")then
            local n=item.Name:lower()
            for _,kw in pairs(keywords)do
                if n:find(kw:lower())then
                    if not table.find(list,item.Name)then
                        table.insert(list,item.Name)
                    end
                    break
                end
            end
        end
    end
end

local function checkGP(plr,terms)
    for _,t in pairs(terms)do
        local f=plr:FindFirstChild(t)
        if f then
            if f:IsA("BoolValue")then return f.Value
            elseif f:IsA("StringValue")then return f.Value=="true"
            elseif f:IsA("IntValue")or f:IsA("NumberValue")then return f.Value>0
            end
        end
    end
    local pg=plr:FindFirstChild("PlayerGui")
    if pg then for _,t in pairs(terms)do
        local f=pg:FindFirstChild(t)
        if f then
            if f:IsA("BoolValue")then return f.Value
            elseif f:IsA("StringValue")then return f.Value=="true"
            elseif f:IsA("IntValue")or f:IsA("NumberValue")then return f.Value>0
            end
        end
    end end
    return nil
end

-- Data storage for export
local cdata={}

-- Main update function
local function update()
    for _,c in pairs(scroll:GetChildren())do if c:IsA("Frame")then c:Destroy()end end
    cdata={}
    
    local s=player:FindFirstChild("Data")or player:FindFirstChild("leaderstats")
    local bp=player:FindFirstChild("Backpack")
    local ch=player.Character
    
    -- LEVEL
    addSection("⭐ LEVEL & TIEN DO",Color3.fromRGB(0,255,127))
    local lv=s and(s:FindFirstChild("Level")or s:FindFirstChild("level"))
    local ld={title="LEVEL",items={}}
    if lv then
        local cl=lv.Value
        local pc=string.format("%.1f%%",(cl/2550)*100)
        addLine("Level: "..fmt(cl).." / 2.550 ("..pc..")",Color3.fromRGB(0,255,127))
        table.insert(ld.items,"Level: "..fmt(cl).." / 2.550 ("..pc..")")
    end
    table.insert(cdata,ld)
    
    -- MONEY
    addSection("💰 TIEN TE",Color3.fromRGB(255,223,0))
    local md={title="TIEN TE",items={}}
    local beli=s and(s:FindFirstChild("Beli")or s:FindFirstChild("Money"))
    local frag=s and(s:FindFirstChild("Fragment")or s:FindFirstChild("Fragments"))
    if beli then
        addLine("💰 Beli: "..fmt(beli.Value),Color3.fromRGB(255,223,0))
        table.insert(md.items,"Beli: "..fmt(beli.Value))
    else addLine("💰 Beli: 0",Color3.fromRGB(255,100,100))table.insert(md.items,"Beli: 0")end
    if frag then
        addLine("💎 Fragment: "..fmt(frag.Value),Color3.fromRGB(138,43,226))
        table.insert(md.items,"Fragment: "..fmt(frag.Value))
    end
    table.insert(cdata,md)
    
    -- BOUNTY
    addSection("⚔️ BOUNTY / HONOR",Color3.fromRGB(255,69,0))
    local bd={title="BOUNTY",items={}}
    local bty=s and(s:FindFirstChild("Bounty")or s:FindFirstChild("bounty"))
    if bty then
        local bv=tonumber(bty.Value)or 0
        local rk="Moi bat dau"
        if bv>=5000000 then rk="Yonko"
        elseif bv>=2000000 then rk="Cao cap"
        elseif bv>=1000000 then rk="Trung cap"
        elseif bv>=500000 then rk="So cap"end
        addLine("⚔️ Bounty: "..fmt(bv),Color3.fromRGB(255,69,0))
        addLine("Xep hang: "..rk,Color3.fromRGB(255,150,50))
        table.insert(bd.items,"Bounty: "..fmt(bv).." ("..rk..")")
    end
    table.insert(cdata,bd)
    
    -- GAMEPASS
    addSection("🎮 GAMEPASS DA MUA",Color3.fromRGB(255,215,0))
    local gd={title="GAMEPASS",items={}}
    local gps={
        {"2x Beli",{"2xMoney","2xBeli","DoubleMoney","x2Money","x2Beli"}},
        {"2x Mastery",{"2xMastery","DoubleMastery","x2Mastery"}},
        {"Fast Boats",{"FastBoats","BoatSpeed","FastBoat"}},
        {"Fruit Notifier",{"FruitNotifier","Notifier","FruitFinder"}},
        {"2x Drop",{"2xDrop","DoubleDrop","x2Drop"}},
        {"2x XP",{"2xXP","DoubleXP","x2XP","2xExp"}},
        {"+1 Storage",{"FruitStorage","ExtraStorage","+1Storage"}},
        {"Dark Blade",{"DarkBlade","Yoru"}},
        {"Race Reroll",{"RaceReroll","Reroll","ChangeRace"}},
    }
    local owned={}
    for _,gp in pairs(gps)do
        local ow=checkGP(player,gp[2])
        if ow==true then
            table.insert(owned,gp[1])
            addLine("✅ "..gp[1],Color3.fromRGB(0,255,0))
            table.insert(gd.items,"Da mua: "..gp[1])
        end
    end
    if #owned==0 then
        addLine("❌ Chua co gamepass",Color3.fromRGB(255,100,100))
        table.insert(gd.items,"Chua co gamepass")
    end
    table.insert(cdata,gd)
    
    -- DEVIL FRUIT
    addSection("🍎 TRAI AC QUY",Color3.fromRGB(255,100,100))
    local fd={title="TRAI AC QUY",items={}}
    local fks={"dragon","kitsune","leopard","dough","soul","venom","spirit","control","shadow","rumble","quake","buddha","phoenix","light","ice","magma","dark","flame","sand","love","rubber","barrier","falcon","spin","spring","bomb","smoke","spike","chop","diamond","door","gravity","paw","string","portal","gas","sound","blizzard","rocket","revive","mammoth","t-rex","pain","human","mochi"}
    local fruits={}
    findItems(bp,fks,fruits)
    findItems(ch,fks,fruits)
    if #fruits>0 then
        for _,fr in pairs(fruits)do
            local fn=fr:lower()
            local ft="Thuong"
            local fc=Color3.fromRGB(200,200,200)
            if fn:find("dragon")or fn:find("kitsune")or fn:find("leopard")then ft="Mythical"fc=Color3.fromRGB(255,50,50)
            elseif fn:find("dough")or fn:find("soul")or fn:find("venom")or fn:find("spirit")or fn:find("shadow")or fn:find("control")then ft="Legendary"fc=Color3.fromRGB(255,165,0)
            elseif fn:find("rumble")or fn:find("quake")or fn:find("buddha")or fn:find("phoenix")then ft="Epic"fc=Color3.fromRGB(138,43,226)
            elseif fn:find("light")or fn:find("ice")or fn:find("magma")or fn:find("dark")or fn:find("flame")then ft="Hiếm"fc=Color3.fromRGB(0,100,255)end
            addLine("🍎 "..fr.." ["..ft.."]",fc)
            table.insert(fd.items,fr.." ["..ft.."]")
        end
    else addLine("❌ Chua co trai",Color3.fromRGB(255,100,100))table.insert(fd.items,"Chua co trai")end
    table.insert(cdata,fd)
    
    -- SWORDS
    addSection("⚔️ KIEM",Color3.fromRGB(0,191,255))
    local sd={title="KIEM",items={}}
    local sks={"sword","blade","katana","saber","cutlass","tushita","yama","cursed dual","pole","trident","shark saw","jitte","pipe","warden","bisento","gryphon","rengoku","shisui","saddi","wando","foxfire","midnight","canoe","triple","true triple","soul cane","dark dagger","dragon trident","hallow scythe","candy cane","koko","spikey trident","buddy sword","iron mace","twin hooks","longsword","dual katana","soul reaper","fox lamp","yoru","dark blade"}
    local swords={}
    findItems(bp,sks,swords)
    findItems(ch,sks,swords)
    if #swords>0 then for _,sw in pairs(swords)do addLine("🗡️ "..sw,Color3.fromRGB(100,200,255))table.insert(sd.items,sw)end
    else addLine("❌ Chua co kiem",Color3.fromRGB(255,150,150))table.insert(sd.items,"Chua co kiem")end
    table.insert(cdata,sd)
    
    -- GUNS
    addSection("🔫 SUNG",Color3.fromRGB(255,165,0))
    local gnd={title="SUNG",items={}}
    local gks={"gun","pistol","rifle","cannon","bazooka","serpent","acidum","venom bow","bizarre","soul guitar","kabucha","slingshot","musket","flintlock"}
    local guns={}
    findItems(bp,gks,guns)
    findItems(ch,gks,guns)
    if #guns>0 then for _,gn in pairs(guns)do addLine("🔫 "..gn,Color3.fromRGB(255,200,100))table.insert(gnd.items,gn)end
    else addLine("❌ Chua co sung",Color3.fromRGB(255,150,150))table.insert(gnd.items,"Chua co sung")end
    table.insert(cdata,gnd)
    
    -- FIGHTING STYLE
    addSection("👊 FIGHTING STYLE",Color3.fromRGB(255,140,0))
    local fgd={title="FIGHTING STYLE",items={}}
    local fgks={"superhuman","death step","sharkman karate","electric claw","dragon talon","godhuman","sanguine art","dark step","water kung fu","dragon breath","electric"}
    local fstyles={}
    findItems(bp,fgks,fstyles)
    findItems(ch,fgks,fstyles)
    local fs=s and(s:FindFirstChild("FightingStyle")or s:FindFirstChild("Fighting"))
    if fs and tostring(fs.Value)~="Combat" and tostring(fs.Value)~=""then
        addLine("👊 "..tostring(fs.Value),Color3.fromRGB(255,180,50))
        table.insert(fgd.items,tostring(fs.Value))
    end
    for _,st in pairs(fstyles)do addLine("👊 "..st,Color3.fromRGB(255,180,50))table.insert(fgd.items,st)end
    if#fgd.items==0 then addLine("👊 Combat (Co ban)",Color3.fromRGB(200,200,200))table.insert(fgd.items,"Combat (Co ban)")end
    table.insert(cdata,fgd)
    
    -- HAKI
    addSection("🔥 HAKI",Color3.fromRGB(255,50,50))
    local hd={title="HAKI",items={}}
    local hf=false
    local bo=s and(s:FindFirstChild("Buso Haki")or s:FindFirstChild("Busoshoku")or s:FindFirstChild("Armament"))
    if bo then local v=tonumber(bo.Value)or 0
        if v>0 then addLine("🛡️ Busoshoku - Cap "..v,Color3.fromRGB(255,100,100))table.insert(hd.items,"Busoshoku - Cap "..v)
        else addLine("🛡️ Busoshoku: Da mo",Color3.fromRGB(255,150,150))table.insert(hd.items,"Busoshoku: Da mo")end
        hf=true
    end
    local ke=s and(s:FindFirstChild("Ken Haki")or s:FindFirstChild("Kenbunshoku")or s:FindFirstChild("Observation"))
    if ke then local v=tonumber(ke.Value)or 0
        if v>0 then addLine("👁️ Kenbunshoku - Cap "..v,Color3.fromRGB(100,255,100))table.insert(hd.items,"Kenbunshoku - Cap "..v)
        else addLine("👁️ Kenbunshoku: Da mo",Color3.fromRGB(150,255,150))table.insert(hd.items,"Kenbunshoku: Da mo")end
        hf=true
    end
    local ha=s and(s:FindFirstChild("Hao Haki")or s:FindFirstChild("Haoshoku")or s:FindFirstChild("Conqueror"))
    if ha then local v=tonumber(ha.Value)or 0
        if v>0 then addLine("👑 Haoshoku - Cap "..v,Color3.fromRGB(255,215,0))table.insert(hd.items,"Haoshoku - Cap "..v)
        else addLine("👑 Haoshoku: Da mo",Color3.fromRGB(255,215,100))table.insert(hd.items,"Haoshoku: Da mo")end
        hf=true
    end
    if not hf then addLine("❌ Chua co Haki",Color3.fromRGB(255,150,150))table.insert(hd.items,"Chua co Haki")end
    table.insert(cdata,hd)
    
    -- RACE
    addSection("🧬 CHUNG TOC & GAT CAN",Color3.fromRGB(147,112,219))
    local rd={title="CHUNG TOC",items={}}
    if s then
        local rc=s:FindFirstChild("Race")or s:FindFirstChild("race")
        if rc then
            local rn=tostring(rc.Value)
            addLine("🏷️ Chung toc: "..rn,Color3.fromRGB(180,130,255))
            table.insert(rd.items,"Chung toc: "..rn)
            local v2=s:FindFirstChild("Race V2")or s:FindFirstChild("RaceV2")
            local v3=s:FindFirstChild("Race V3")or s:FindFirstChild("RaceV3")
            local v4=s:FindFirstChild("Race V4")or s:FindFirstChild("RaceV4")
            local rv="V1"local rc2=Color3.fromRGB(255,100,100)
            if v4 then rv="V4 (MAX)"rc2=Color3.fromRGB(255,0,0)
            elseif v3 then rv="V3"rc2=Color3.fromRGB(0,255,0)
            elseif v2 then rv="V2"rc2=Color3.fromRGB(255,255,0)end
            addLine("Phien ban: "..rv,rc2)
            table.insert(rd.items,"Phien ban: "..rv)
            if rv=="V1"then addLine("⚠️ Chua gat can",Color3.fromRGB(255,150,50))table.insert(rd.items,"Chua gat can")
            else addLine("✅ Da gat can!",Color3.fromRGB(0,255,0))table.insert(rd.items,"Da gat can")end
        end
    end
    table.insert(cdata,rd)
    
    -- ACCESSORIES
    addSection("💍 PHU KIEN",Color3.fromRGB(0,255,255))
    local ad={title="PHU KIEN",items={}}
    local accs={}
    if ch then for _,it in pairs(ch:GetChildren())do if it:IsA("Accessory")then table.insert(accs,it.Name)end end end
    if #accs>0 then for _,ac in pairs(accs)do addLine("💍 "..ac,Color3.fromRGB(0,255,255))table.insert(ad.items,ac)end
    else addLine("❌ Khong co",Color3.fromRGB(255,150,150))table.insert(ad.items,"Khong co")end
    table.insert(cdata,ad)
    
    -- STATS
    addSection("📊 CHI SO DA TANG",Color3.fromRGB(100,200,255))
    local std={title="CHI SO",items={}}
    if s then
        local me=s:FindFirstChild("Melee")or s:FindFirstChild("melee")
        local de=s:FindFirstChild("Defense")or s:FindFirstChild("defense")or s:FindFirstChild("Health")
        local sw=s:FindFirstChild("Sword")or s:FindFirstChild("sword")
        local gu=s:FindFirstChild("Gun")or s:FindFirstChild("gun")
        local bf=s:FindFirstChild("Blox Fruit")or s:FindFirstChild("Demon Fruit")or s:FindFirstChild("fruit")
        if me and me.Value>0 then addLine("👊 Can chien: "..fmt(me.Value),Color3.fromRGB(255,200,150))table.insert(std.items,"Can chien: "..fmt(me.Value))end
        if de and de.Value>0 then addLine("🛡️ Phong thu: "..fmt(de.Value),Color3.fromRGB(150,150,255))table.insert(std.items,"Phong thu: "..fmt(de.Value))end
        if sw and sw.Value>0 then addLine("⚔️ Kiem thuat: "..fmt(sw.Value),Color3.fromRGB(100,200,255))table.insert(std.items,"Kiem thuat: "..fmt(sw.Value))end
        if gu and gu.Value>0 then addLine("🔫 Sung: "..fmt(gu.Value),Color3.fromRGB(255,200,100))table.insert(std.items,"Sung: "..fmt(gu.Value))end
        if bf and bf.Value>0 then addLine("🍎 Trai: "..fmt(bf.Value),Color3.fromRGB(255,100,100))table.insert(std.items,"Trai: "..fmt(bf.Value))end
    end
    table.insert(cdata,std)
    
    -- MASTERY
    addSection("🎯 THANH THAO",Color3.fromRGB(255,150,255))
    local mtd={title="THANH THAO",items={}}
    local hm=false
    if s then
        local fm=s:FindFirstChild("Fruit Mastery")or s:FindFirstChild("FruitMastery")
        local sm=s:FindFirstChild("Sword Mastery")or s:FindFirstChild("SwordMastery")
        local gm=s:FindFirstChild("Gun Mastery")or s:FindFirstChild("GunMastery")
        local fgm=s:FindFirstChild("Fighting Mastery")or s:FindFirstChild("FightingMastery")
        if fm and fm.Value>0 then addLine("🍎 Trai: "..fmt(fm.Value).." / 600",Color3.fromRGB(255,100,100))table.insert(mtd.items,"Trai: "..fmt(fm.Value).." / 600")hm=true end
        if sm and sm.Value>0 then addLine("⚔️ Kiem: "..fmt(sm.Value).." / 600",Color3.fromRGB(100,200,255))table.insert(mtd.items,"Kiem: "..fmt(sm.Value).." / 600")hm=true end
        if gm and gm.Value>0 then addLine("🔫 Sung: "..fmt(gm.Value).." / 600",Color3.fromRGB(255,200,100))table.insert(mtd.items,"Sung: "..fmt(gm.Value).." / 600")hm=true end
        if fgm and fgm.Value>0 then addLine("👊 Fighting: "..fmt(fgm.Value).." / 600",Color3.fromRGB(255,180,50))table.insert(mtd.items,"Fighting: "..fmt(fgm.Value).." / 600")hm=true end
    end
    if not hm then addLine("❌ Chua co",Color3.fromRGB(255,150,150))table.insert(mtd.items,"Chua co")end
    table.insert(cdata,mtd)
    
    -- TIMESTAMP
    addSection("🕐 "..os.date("%H:%M:%S %d/%m/%Y"),Color3.fromRGB(150,150,150))
    
    -- Update canvas
    local h=0
    for _,c in pairs(scroll:GetChildren())do if c:IsA("Frame")then h=h+c.Size.Y.Offset+3 end end
    scroll.CanvasSize=UDim2.new(0,0,0,h+10)
end

-- Export function
local function exportFile()
    local ts=os.date("%d/%m/%Y %H:%M:%S")
    local fn="BloxFruits_"..player.Name.."_"..os.date("%Y%m%d_%H%M%S")..".txt"
    local ct={}
    table.insert(ct,"========================================")
    table.insert(ct,"   BAO CAO BLOX FRUITS")
    table.insert(ct,"   "..player.Name.." - "..ts)
    table.insert(ct,"========================================")
    table.insert(ct,"")
    for _,sec in pairs(cdata)do
        table.insert(ct,"--- "..sec.title.." ---")
        for _,it in pairs(sec.items)do table.insert(ct,"  * "..it)end
        table.insert(ct,"")
    end
    table.insert(ct,"========================================")
    table.insert(ct,"   Xuat luc: "..ts)
    table.insert(ct,"========================================")
    local fc=table.concat(ct,"\n")
    if writefile then
        pcall(function()writefile(fn,fc)end)
        status.Text="Da luu: "..fn
        status.TextColor3=Color3.fromRGB(0,255,0)
    else
        status.Text="Khong ho tro writefile - Xem console"
        status.TextColor3=Color3.fromRGB(255,150,0)
        print(fc)
    end
    status.Visible=true
    spawn(function()wait(4)status.Visible=false end)
end

-- Button events
refreshBtn.MouseButton1Click:Connect(update)
exportBtn.MouseButton1Click:Connect(exportFile)

local minimized=false
minBtn.MouseButton1Click:Connect(function()
    minimized=not minimized
    if minimized then
        main.Size=UDim2.new(0,350,0,40)
        scroll.Visible=false
        refreshBtn.Visible=false
        exportBtn.Visible=false
        status.Visible=false
        minBtn.Text="Mo Rong"
        minBtn.BackgroundColor3=Color3.fromRGB(50,200,50)
    else
        main.Size=UDim2.new(0,350,0,450)
        scroll.Visible=true
        refreshBtn.Visible=true
        exportBtn.Visible=true
        minBtn.Text="Thu Nho"
        minBtn.BackgroundColor3=Color3.fromRGB(200,50,50)
    end
end)

closeBtn.MouseButton1Click:Connect(function()gui:Destroy()end)

-- Run
update()
print("Script Check ACC da san sang! Bam 'Lam Moi' de cap nhat, 'Xuat File' de luu bao cao.")