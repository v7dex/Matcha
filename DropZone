local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera

-- ==========================================
-- KATEGORİ AYARLARI (Renk, Varsayılan Durum ve Kısayollar)
-- ==========================================
local CATEGORIES = {
    { id = "FlareGun",    label = "Flare Guns",                color = Color3.fromRGB(255, 40, 90),   enabled = false, vk = 0x70, keyCode = Enum.KeyCode.F1, important = true },
    { id = "Vehicles",    label = "Vehicles",                  color = Color3.fromRGB(0, 210, 255),   enabled = false, vk = 0x71, keyCode = Enum.KeyCode.F2, important = true },
    { id = "Sniper",      label = "Snipers & DMRs",            color = Color3.fromRGB(255, 170, 0),   enabled = false, vk = 0x72, keyCode = Enum.KeyCode.F3, important = true },
    { id = "AR",          label = "Assault Rifles",            color = Color3.fromRGB(255, 85, 85),   enabled = false, vk = 0x73, keyCode = Enum.KeyCode.F4, important = true },
    { id = "Scope",       label = "Scopes",                    color = Color3.fromRGB(80, 255, 100),  enabled = false, vk = 0x74, keyCode = Enum.KeyCode.F5, important = true },
    { id = "Gear",        label = "Armor / Helmets / Bags",    color = Color3.fromRGB(100, 180, 255), enabled = false, vk = 0x75, keyCode = Enum.KeyCode.F6, important = true },
    { id = "Medical",     label = "Medical & Energy",          color = Color3.fromRGB(255, 120, 200), enabled = false, vk = 0x76, keyCode = Enum.KeyCode.F7, important = true },
    { id = "OtherWeapon", label = "SMGs / LMGs / Shotguns",         color = Color3.fromRGB(190, 100, 255), enabled = false },
    { id = "Ammo",        label = "Ammunition",                     color = Color3.fromRGB(255, 240, 90),  enabled = false },
    { id = "Attachment",  label = "Attachments",                    color = Color3.fromRGB(80, 220, 180),  enabled = false },
    { id = "Throwable",   label = "Throwables & Explosives",        color = Color3.fromRGB(200, 200, 200), enabled = false },
}

local CATEGORY_MAP = {}
for _, cat in ipairs(CATEGORIES) do
    CATEGORY_MAP[cat.id] = cat
end

-- ==========================================
-- ÖĞE -> KATEGORİ EŞLEŞTİRMESİ
-- ==========================================
local LOOT_CATEGORIES = {
    -- FlareGun
    ["FlareGun"] = "FlareGun",

    -- Sniper & DMR
    ["AWM"] = "Sniper", ["Kar98k"] = "Sniper", ["M24"] = "Sniper",
    ["Mini14"] = "Sniper", ["Mk14"] = "Sniper", ["SKS"] = "Sniper",
    ["SLR"] = "Sniper", ["VSS"] = "Sniper",

    -- Taarruz Tüfekleri (AR)
    ["AKM"] = "AR", ["AUG"] = "AR", ["BerylM762"] = "AR",
    ["Groza"] = "AR", ["HK416"] = "AR", ["M16A4"] = "AR", ["SCARL"] = "AR",

    -- Diğer Silahlar & Yakın Dövüş
    ["M249"] = "OtherWeapon", ["MicroUZI"] = "OtherWeapon", ["Tommy"] = "OtherWeapon",
    ["UMP45"] = "OtherWeapon", ["Vector"] = "OtherWeapon", ["DBS"] = "OtherWeapon",
    ["S12K"] = "OtherWeapon", ["S1897"] = "OtherWeapon", ["S686"] = "OtherWeapon",
    ["Crossbow"] = "OtherWeapon", ["P18C"] = "OtherWeapon", ["P92"] = "OtherWeapon",
    ["R1895"] = "OtherWeapon", ["Pan"] = "OtherWeapon", ["Machete"] = "OtherWeapon",
    ["Crowbar"] = "OtherWeapon", ["Sickle"] = "OtherWeapon",

    -- Dürbünler (Scope)
    ["RedDot"] = "Scope", ["Holo"] = "Scope", ["Canted"] = "Scope",
    ["Scope2x"] = "Scope", ["Scope3x"] = "Scope", ["Scope4x"] = "Scope",
    ["Scope6x"] = "Scope", ["Scope8x"] = "Scope",

    -- Zırh, Kask, Çanta & Ghillie
    ["Helmet1"] = "Gear", ["Helmet2"] = "Gear", ["Helmet3"] = "Gear",
    ["Vest1"] = "Gear", ["Vest2"] = "Gear", ["Vest3"] = "Gear",
    ["Backpack1"] = "Gear", ["Backpack2"] = "Gear", ["Backpack3"] = "Gear",
    ["Ghillie"] = "Gear",

    -- Sağlık & Enerji
    ["MedKit"] = "Medical", ["FirstAid"] = "Medical", ["Bandage"] = "Medical",
    ["Adrenaline"] = "Medical", ["Painkiller"] = "Medical", ["EnergyDrink"] = "Medical",

    -- Mermiler
    ["Ammo_300"] = "Ammo", ["Ammo_556"] = "Ammo", ["Ammo_762"] = "Ammo",
    ["Ammo_9mm"] = "Ammo", ["Ammo_12g"] = "Ammo", ["Bolt_Crossbow"] = "Ammo",

    -- Silah Eklentileri
    ["Suppressor_AR"] = "Attachment", ["Suppressor_SMG"] = "Attachment", ["Suppressor_SR"] = "Attachment",
    ["Comp_AR"] = "Attachment", ["Comp_SMG"] = "Attachment", ["Comp_SR"] = "Attachment",
    ["FlashHider_AR"] = "Attachment", ["FlashHider_SMG"] = "Attachment", ["FlashHider_SR"] = "Attachment",
    ["MuzzleBrake"] = "Attachment", ["Choke"] = "Attachment", ["Duckbill"] = "Attachment",
    ["ExtMag_AR"] = "Attachment", ["ExtMag_SMG"] = "Attachment", ["ExtMag_SR"] = "Attachment",
    ["QuickMag_AR"] = "Attachment", ["QuickMag_SMG"] = "Attachment", ["QuickMag_SR"] = "Attachment",
    ["ExtQuickMag_AR"] = "Attachment", ["ExtQuickMag_SMG"] = "Attachment", ["ExtQuickMag_SR"] = "Attachment",
    ["VerticalGrip"] = "Attachment", ["HalfGrip"] = "Attachment", ["LightGrip"] = "Attachment",
    ["ThumbGrip"] = "Attachment", ["TiltedGrip"] = "Attachment", ["Laser"] = "Attachment",
    ["TacticalStock"] = "Attachment", ["HeavyStock"] = "Attachment",
    ["CheekPad"] = "Attachment", ["BulletLoops"] = "Attachment",

    -- Bombalar & Diğer
    ["Frag"] = "Throwable", ["Smoke"] = "Throwable", ["Molotov"] = "Throwable",
    ["Stun"] = "Throwable", ["GasCan"] = "Throwable",
}

-- ==========================================
-- EKRAN ÜSTÜ MENÜ (DRAWING UI)
-- ==========================================
local menuOpen = true
local menuX, menuY = 20, 120
local menuW = 250
local rowH = 22
local menuDrawings = {}
local categoryRows = {}

local function newSquare(pos, size, color, filled, transparency)
    local sq = Drawing.new("Square")
    sq.Position = pos
    sq.Size = size
    sq.Color = color
    sq.Filled = filled
    sq.Transparency = transparency or 1
    sq.Visible = true
    table.insert(menuDrawings, sq)
    return sq
end

local function newText(pos, text, color, size, center)
    local txt = Drawing.new("Text")
    txt.Position = pos
    txt.Text = text
    txt.Color = color
    txt.Size = size or 14
    txt.Center = center or false
    txt.Outline = true
    txt.Transparency = 1
    txt.Visible = true
    table.insert(menuDrawings, txt)
    return txt
end

-- Menü Başlığı (INSERT veya tıklama ile küçültülür)
local headerBg = newSquare(Vector2.new(menuX, menuY), Vector2.new(menuW, 26), Color3.fromRGB(20, 22, 28), true, 0.9)
local headerBorder = newSquare(Vector2.new(menuX, menuY), Vector2.new(menuW, 26), Color3.fromRGB(90, 140, 255), false, 1)
local headerText = newText(Vector2.new(menuX + 8, menuY + 5), "ESP MENU [INS]  [-]", Color3.fromRGB(255, 255, 255), 14, false)

-- Menü Gövdesi
local bodyHeight = (#CATEGORIES + 2) * rowH + 8
local bodyBg = newSquare(Vector2.new(menuX, menuY + 26), Vector2.new(menuW, bodyHeight), Color3.fromRGB(15, 17, 22), true, 0.82)
local bodyBorder = newSquare(Vector2.new(menuX, menuY + 26), Vector2.new(menuW, bodyHeight), Color3.fromRGB(55, 60, 75), false, 1)

for i, cat in ipairs(CATEGORIES) do
    local y = menuY + 28 + (i - 1) * rowH
    local colorDot = newSquare(Vector2.new(menuX + 8, y + 5), Vector2.new(10, 10), cat.color, true, 1)
    local nameTxt = newText(Vector2.new(menuX + 24, y + 3), cat.label, Color3.fromRGB(235, 235, 235), 13, false)
    local statusTxt = newText(
        Vector2.new(menuX + menuW - 38, y + 3),
        cat.enabled and "[ON]" or "[OFF]",
        cat.enabled and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 80, 80),
        13,
        false
    )

    table.insert(categoryRows, {
        cat = cat,
        y1 = y,
        y2 = y + rowH,
        dot = colorDot,
        name = nameTxt,
        status = statusTxt,
    })
end

-- En alta F8 (Önemlileri Aç/Kapat) ve Tümünü Aç/Kapat satırları
local toggleImportantY = menuY + 28 + (#CATEGORIES) * rowH
local toggleImportantTxt = newText(Vector2.new(menuX + menuW * 0.5, toggleImportantY + 3), "[F8] TOGGLE IMPORTANT", Color3.fromRGB(255, 210, 100), 13, true)

local toggleAllY = menuY + 28 + (#CATEGORIES + 1) * rowH
local toggleAllTxt = newText(Vector2.new(menuX + menuW * 0.5, toggleAllY + 3), "[ TOGGLE ALL ]", Color3.fromRGB(140, 190, 255), 13, true)

local function refreshMenuVisibility()
    headerText.Text = menuOpen and "ESP MENU [INS]  [-]" or "ESP MENU [INS]  [+]"
    bodyBg.Visible = menuOpen
    bodyBorder.Visible = menuOpen
    toggleImportantTxt.Visible = menuOpen
    toggleAllTxt.Visible = menuOpen
    for _, row in ipairs(categoryRows) do
        row.dot.Visible = menuOpen
        row.name.Visible = menuOpen
        row.status.Visible = menuOpen
        row.status.Text = row.cat.enabled and "[ON]" or "[OFF]"
        row.status.Color = row.cat.enabled and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 80, 80)
    end
end

local function toggleImportantCategories()
    local anyOff = false
    for _, cat in ipairs(CATEGORIES) do
        if cat.important and not cat.enabled then
            anyOff = true
            break
        end
    end
    for _, cat in ipairs(CATEGORIES) do
        if cat.important then
            cat.enabled = anyOff
        end
    end
    refreshMenuVisibility()
end

-- ==========================================
-- FARE & KLAVYE KONTROLÜ (POLLING)
-- ==========================================
local wasMouseDown = false
local keyStates = {} -- [id] = bool

local function checkKeyJustPressed(id, vkCode, keyEnum)
    local down = false
    if type(iskeypressed) == "function" then
        down = iskeypressed(vkCode)
    else
        local ok, res = pcall(function()
            return UserInputService:IsKeyDown(keyEnum)
        end)
        if ok then down = res end
    end
    local pressed = down and not keyStates[id]
    keyStates[id] = down
    return pressed
end

local function getMousePos()
    local ok, pos = pcall(function()
        return UserInputService:GetMouseLocation()
    end)
    if ok and pos then return pos end
    local localPlayer = Players.LocalPlayer
    if localPlayer then
        local mouse = localPlayer:GetMouse()
        if mouse then return Vector2.new(mouse.X, mouse.Y) end
    end
    return nil
end

local function isMouseClicked()
    local down = false
    if type(ismouse1pressed) == "function" then
        down = ismouse1pressed()
    else
        local ok, res = pcall(function()
            return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        end)
        if ok then down = res end
    end
    local clicked = down and not wasMouseDown
    wasMouseDown = down
    return clicked
end

local function handleMenuInput()
    -- INSERT: Menüyü gizle / göster
    if checkKeyJustPressed("INSERT", 0x2D, Enum.KeyCode.Insert) then
        menuOpen = not menuOpen
        refreshMenuVisibility()
    end

    -- F8: Sadece önemli kategorileri (F1-F7) aç / kapat
    if checkKeyJustPressed("F8", 0x77, Enum.KeyCode.F8) then
        toggleImportantCategories()
    end

    -- F1 - F7: Önemli kategorilerin tekli kısayolları
    for _, cat in ipairs(CATEGORIES) do
        if cat.vk and checkKeyJustPressed(cat.id, cat.vk, cat.keyCode) then
            cat.enabled = not cat.enabled
            refreshMenuVisibility()
        end
    end

    -- Fare ile tıklama kontrolleri
    if isMouseClicked() then
        local mPos = getMousePos()
        if not mPos then return end

        if mPos.X >= menuX and mPos.X <= menuX + menuW and mPos.Y >= menuY and mPos.Y <= menuY + 26 then
            menuOpen = not menuOpen
            refreshMenuVisibility()
            return
        end

        if not menuOpen then return end

        if mPos.X >= menuX and mPos.X <= menuX + menuW then
            for _, row in ipairs(categoryRows) do
                if mPos.Y >= row.y1 and mPos.Y <= row.y2 then
                    row.cat.enabled = not row.cat.enabled
                    refreshMenuVisibility()
                    return
                end
            end

            if mPos.Y >= toggleImportantY and mPos.Y <= toggleImportantY + rowH then
                toggleImportantCategories()
                return
            end

            if mPos.Y >= toggleAllY and mPos.Y <= toggleAllY + rowH then
                local anyOff = false
                for _, cat in ipairs(CATEGORIES) do
                    if not cat.enabled then anyOff = true break end
                end
                for _, cat in ipairs(CATEGORIES) do
                    cat.enabled = anyOff
                end
                refreshMenuVisibility()
                return
            end
        end
    end
end

-- ==========================================
-- ESP ÇİZİM MOTORU
-- ==========================================
local visuals = {} -- [Instance] = { box = Square, label = Text }

local function worldToScreen(pos)
    if type(WorldToScreen) == "function" then
        local screenPos, onScreen = WorldToScreen(pos)
        return screenPos, onScreen
    elseif Camera and Camera.WorldToViewportPoint then
        local screenPos, onScreen = Camera:WorldToViewportPoint(pos)
        return Vector2.new(screenPos.X, screenPos.Y), (onScreen and screenPos.Z > 0)
    end
    return nil, false
end

local function getBounds(target)
    local minX, minY, minZ = math.huge, math.huge, math.huge
    local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge
    local hasPart = false

    local function expandBounds(part)
        hasPart = true
        local p = part.Position
        local half = part.Size * 0.5
        minX = math.min(minX, p.X - half.X)
        minY = math.min(minY, p.Y - half.Y)
        minZ = math.min(minZ, p.Z - half.Z)
        maxX = math.max(maxX, p.X + half.X)
        maxY = math.max(maxY, p.Y + half.Y)
        maxZ = math.max(maxZ, p.Z + half.Z)
    end

    if target:IsA("BasePart") then
        expandBounds(target)
    end

    for _, part in ipairs(target:GetDescendants()) do
        if part:IsA("BasePart") then
            expandBounds(part)
        end
    end

    if not hasPart then return nil end

    return {
        Vector3.new(minX, minY, minZ),
        Vector3.new(maxX, minY, minZ),
        Vector3.new(minX, maxY, minZ),
        Vector3.new(maxX, maxY, minZ),
        Vector3.new(minX, minY, maxZ),
        Vector3.new(maxX, minY, maxZ),
        Vector3.new(minX, maxY, maxZ),
        Vector3.new(maxX, maxY, maxZ),
    }
end

local function getOrCreateVisuals(target, color)
    if not visuals[target] then
        local sq = Drawing.new("Square")
        sq.Visible = false
        sq.Color = color
        sq.Thickness = 2
        sq.Filled = false
        sq.Transparency = 1

        local txt = Drawing.new("Text")
        txt.Visible = false
        txt.Text = target.Name
        txt.Color = color
        txt.Size = 14
        txt.Center = true
        txt.Outline = true
        txt.Transparency = 1

        visuals[target] = { box = sq, label = txt }
    end
    return visuals[target]
end

local function updateTargetVisual(target, color, activeSet)
    activeSet[target] = true
    local v = getOrCreateVisuals(target, color)
    local corners = getBounds(target)

    if corners then
        local minX, minY = math.huge, math.huge
        local maxX, maxY = -math.huge, -math.huge
        local visibleCount = 0

        for _, corner in ipairs(corners) do
            local screenPos, onScreen = worldToScreen(corner)
            if screenPos and onScreen then
                visibleCount = visibleCount + 1
                minX = math.min(minX, screenPos.X)
                minY = math.min(minY, screenPos.Y)
                maxX = math.max(maxX, screenPos.X)
                maxY = math.max(maxY, screenPos.Y)
            end
        end

        if visibleCount > 0 then
            local width = maxX - minX
            local height = maxY - minY

            v.box.Position = Vector2.new(minX, minY)
            v.box.Size = Vector2.new(width, height)
            v.box.Visible = true

            v.label.Position = Vector2.new(minX + (width * 0.5), minY - 16)
            v.label.Visible = true
            return
        end
    end

    v.box.Visible = false
    v.label.Visible = false
end

print("Loot & Vehicle ESP + Hotkeys (F1-F8) loaded!")

while true do
    handleMenuInput()

    Camera = workspace.CurrentCamera
    local activeTargets = {}

    -- 1. Loot Taraması (workspace.Loot)
    local lootFolder = workspace:FindFirstChild("Loot")
    if lootFolder then
        for _, item in ipairs(lootFolder:GetChildren()) do
            if item:IsA("Model") or item:IsA("BasePart") then
                local catId = LOOT_CATEGORIES[item.Name]
                if catId then
                    local cat = CATEGORY_MAP[catId]
                    if cat and cat.enabled then
                        updateTargetVisual(item, cat.color, activeTargets)
                    end
                end
            end
        end
    end

    -- 2. Araç Taraması (workspace.Vehicles)
    local vehCat = CATEGORY_MAP["Vehicles"]
    if vehCat and vehCat.enabled then
        local vehiclesFolder = workspace:FindFirstChild("Vehicles")
        if vehiclesFolder then
            for _, veh in ipairs(vehiclesFolder:GetChildren()) do
                if veh:IsA("Model") or veh:IsA("BasePart") then
                    updateTargetVisual(veh, vehCat.color, activeTargets)
                end
            end
        end
    end

    -- Kapatılan kategorilerin veya yerden alınan öğelerin çizimlerini temizle
    for target, v in pairs(visuals) do
        if not activeTargets[target] or not target.Parent then
            v.box.Visible = false
            v.box:Remove()
            v.label.Visible = false
            v.label:Remove()
            visuals[target] = nil
        end
    end

    if task and task.wait then
        task.wait()
    else
        wait()
    end
end
