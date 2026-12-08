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
    ["Helmet3"] = "Gear",
    ["Vest3"] = "Gear",
    ["Backpack3"] = "Gear",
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
local menuW = 270
local headerH = 30
local rowH = 24
local footerH = 34

local menuDrawings = {}
local categoryRows = {}

-- Renk Paleti (Modern Koyu Tema)
local THEME = {
    bg = Color3.fromRGB(16, 18, 24),
    header = Color3.fromRGB(22, 25, 34),
    border = Color3.fromRGB(48, 54, 70),
    accent = Color3.fromRGB(90, 145, 255),
    rowHover = Color3.fromRGB(28, 32, 44),
    rowActive = Color3.fromRGB(22, 28, 38),
    btnBg = Color3.fromRGB(26, 30, 40),
    btnHover = Color3.fromRGB(36, 42, 56),
    textMain = Color3.fromRGB(240, 242, 248),
    textDim = Color3.fromRGB(135, 142, 160),
    onColor = Color3.fromRGB(75, 235, 130),
    offColor = Color3.fromRGB(240, 85, 95),
    warnColor = Color3.fromRGB(255, 200, 90),
}

local function newSquare(rx, ry, size, color, filled, transparency, zIndex)
    local sq = Drawing.new("Square")
    sq.Position = Vector2.new(menuX + rx, menuY + ry)
    sq.Size = size
    sq.Color = color
    sq.Filled = filled
    sq.Transparency = transparency or 1
    sq.ZIndex = zIndex or 1
    sq.Visible = true
    local item = { obj = sq, rx = rx, ry = ry, isBody = false }
    table.insert(menuDrawings, item)
    return item
end

local function newText(rx, ry, text, color, size, center, zIndex)
    local txt = Drawing.new("Text")
    txt.Position = Vector2.new(menuX + rx, menuY + ry)
    txt.Text = text
    txt.Color = color
    txt.Size = size or 13
    txt.Center = center or false
    txt.Outline = true
    txt.Transparency = 1
    txt.ZIndex = zIndex or 5
    txt.Visible = true
    local item = { obj = txt, rx = rx, ry = ry, isBody = false }
    table.insert(menuDrawings, item)
    return item
end

-- ==========================================
-- 1. BAŞLIK ÇUBUĞU (HEADER)
-- ==========================================
local headerBg = newSquare(0, 0, Vector2.new(menuW, headerH), THEME.header, true, 0.95, 2)
local headerAccent = newSquare(0, 0, Vector2.new(menuW, 2), THEME.accent, true, 1, 3)
local headerBorder = newSquare(0, 0, Vector2.new(menuW, headerH), THEME.border, false, 1, 4)

local titleText = newText(10, 8, "MENU", THEME.textMain, 14, false, 5)
local subTitleText = newText(54, 9, "[INS]", THEME.accent, 12, false, 5)
local collapseText = newText(menuW - 22, 7, "[-]", THEME.textDim, 14, false, 5)

-- ==========================================
-- 2. GÖVDE & KATEGORİ SATIRLARI
-- ==========================================
local listStartY = headerH + 4
local bodyHeight = (#CATEGORIES * rowH) + footerH + 10

local bodyBg = newSquare(0, headerH, Vector2.new(menuW, bodyHeight), THEME.bg, true, 0.90, 1)
bodyBg.isBody = true
local bodyBorder = newSquare(0, headerH, Vector2.new(menuW, bodyHeight), THEME.border, false, 1, 4)
bodyBorder.isBody = true

for i, cat in ipairs(CATEGORIES) do
    local ry = listStartY + (i - 1) * rowH

    local rowBg = newSquare(4, ry, Vector2.new(menuW - 8, rowH - 2), THEME.rowActive, true, 0.75, 2)
    rowBg.isBody = true

    local sideBar = newSquare(4, ry, Vector2.new(3, rowH - 2), cat.color or THEME.accent, true, 1, 3)
    sideBar.isBody = true

    local keyHint = cat.keyName and ("[" .. cat.keyName .. "] ") or ""
    local nameTxt = newText(14, ry + 4, keyHint .. cat.label, THEME.textMain, 13, false, 5)
    nameTxt.isBody = true

    local statusTxt = newText(
        menuW - 38,
        ry + 4,
        cat.enabled and "ON" or "OFF",
        cat.enabled and THEME.onColor or THEME.offColor,
        13,
        false,
        5
    )
    statusTxt.isBody = true

    table.insert(categoryRows, {
        cat = cat,
        ry1 = ry,
        ry2 = ry + rowH - 2,
        bg = rowBg,
        bar = sideBar,
        name = nameTxt,
        status = statusTxt,
    })
end

-- ==========================================
-- 3. ALT AKSİYON BUTONLARI (FOOTER)
-- ==========================================
local footerY = listStartY + (#CATEGORIES * rowH) + 4
local divider = newSquare(8, footerY - 2, Vector2.new(menuW - 16, 1), THEME.border, true, 0.8, 3)
divider.isBody = true

local btnW = math.floor((menuW - 18) / 2)
local btnH = 22

local impBtnBg = newSquare(6, footerY + 3, Vector2.new(btnW, btnH), THEME.btnBg, true, 0.95, 2)
impBtnBg.isBody = true
local impBtnBorder = newSquare(6, footerY + 3, Vector2.new(btnW, btnH), THEME.border, false, 1, 3)
impBtnBorder.isBody = true
local impBtnTxt = newText(6 + btnW * 0.5, footerY + 7, "[F8] IMPORTANT", THEME.warnColor, 12, true, 5)
impBtnTxt.isBody = true

local allBtnX = 6 + btnW + 6
local allBtnBg = newSquare(allBtnX, footerY + 3, Vector2.new(btnW, btnH), THEME.btnBg, true, 0.95, 2)
allBtnBg.isBody = true
local allBtnBorder = newSquare(allBtnX, footerY + 3, Vector2.new(btnW, btnH), THEME.border, false, 1, 3)
allBtnBorder.isBody = true
local allBtnTxt = newText(allBtnX + btnW * 0.5, footerY + 7, "TOGGLE ALL", THEME.accent, 12, true, 5)
allBtnTxt.isBody = true

-- ==========================================
-- KONUM & GÖRÜNÜRLÜK GÜNCELLEME
-- ==========================================
local function updateMenuPositions()
    for _, item in ipairs(menuDrawings) do
        item.obj.Position = Vector2.new(menuX + item.rx, menuY + item.ry)
    end
end

local function refreshMenuState(mousePos)
    collapseText.obj.Text = menuOpen and "[-]" or "[+]"

    for _, item in ipairs(menuDrawings) do
        if item.isBody then
            item.obj.Visible = menuOpen
        end
    end

    if not menuOpen then return end

    local relX = mousePos and (mousePos.X - menuX) or -1
    local relY = mousePos and (mousePos.Y - menuY) or -1
    local insideX = relX >= 4 and relX <= (menuW - 4)

    for _, row in ipairs(categoryRows) do
        local hovered = insideX and relY >= row.ry1 and relY <= row.ry2
        row.bg.obj.Color = hovered and THEME.rowHover or (row.cat.enabled and THEME.rowActive or THEME.bg)
        row.bar.obj.Transparency = row.cat.enabled and 1 or 0.3
        row.name.obj.Color = row.cat.enabled and THEME.textMain or THEME.textDim
        row.status.obj.Text = row.cat.enabled and "ON" or "OFF"
        row.status.obj.Color = row.cat.enabled and THEME.onColor or THEME.offColor
    end

    -- Alt buton hover efektleri
    local inFooterY = relY >= (footerY + 3) and relY <= (footerY + 3 + btnH)
    local hoverImp = inFooterY and relX >= 6 and relX <= (6 + btnW)
    local hoverAll = inFooterY and relX >= allBtnX and relX <= (allBtnX + btnW)

    impBtnBg.obj.Color = hoverImp and THEME.btnHover or THEME.btnBg
    allBtnBg.obj.Color = hoverAll and THEME.btnHover or THEME.btnBg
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
end

-- ==========================================
-- FARE, SÜRÜKLEME & KLAVYE KONTROLÜ
-- ==========================================
local wasMouseDown = false
local isDragging = false
local dragOffsetX, dragOffsetY = 0, 0
local keyStates = {}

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

local function isMouseDown()
    if type(ismouse1pressed) == "function" then
        return ismouse1pressed()
    end
    local ok, res = pcall(function()
        return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
    end)
    return ok and res or false
end

local function handleMenuInput()
    local mPos = getMousePos()
    local mouseDown = isMouseDown()
    local justClicked = mouseDown and not wasMouseDown
    wasMouseDown = mouseDown

    -- Sürükleme (Drag) işlemi
    if isDragging then
        if mouseDown and mPos then
            menuX = mPos.X - dragOffsetX
            menuY = mPos.Y - dragOffsetY
            updateMenuPositions()
        else
            isDragging = false
        end
    end

    -- INSERT: Menüyü gizle / göster
    if checkKeyJustPressed("INSERT", 0x2D, Enum.KeyCode.Insert) then
        menuOpen = not menuOpen
    end

    -- F8: Önemli kategorileri aç / kapat
    if checkKeyJustPressed("F8", 0x77, Enum.KeyCode.F8) then
        toggleImportantCategories()
    end

    -- Tekli kısayol tuşları
    for _, cat in ipairs(CATEGORIES) do
        if cat.vk and checkKeyJustPressed(cat.id, cat.vk, cat.keyCode) then
            cat.enabled = not cat.enabled
        end
    end

    -- Fare tıklamaları
    if justClicked and mPos then
        local relX = mPos.X - menuX
        local relY = mPos.Y - menuY

        -- Başlık çubuğu kontrolü
        if relX >= 0 and relX <= menuW and relY >= 0 and relY <= headerH then
            if relX >= menuW - 32 then
                menuOpen = not menuOpen
            else
                isDragging = true
                dragOffsetX = relX
                dragOffsetY = relY
            end
            refreshMenuState(mPos)
            return
        end

        if menuOpen and relX >= 0 and relX <= menuW then
            -- Kategori satırı tıklaması
            for _, row in ipairs(categoryRows) do
                if relY >= row.ry1 and relY <= row.ry2 then
                    row.cat.enabled = not row.cat.enabled
                    refreshMenuState(mPos)
                    return
                end
            end

            -- Alt buton tıklamaları
            if relY >= (footerY + 3) and relY <= (footerY + 3 + btnH) then
                if relX >= 6 and relX <= (6 + btnW) then
                    toggleImportantCategories()
                elseif relX >= allBtnX and relX <= (allBtnX + btnW) then
                    local anyOff = false
                    for _, cat in ipairs(CATEGORIES) do
                        if not cat.enabled then anyOff = true break end
                    end
                    for _, cat in ipairs(CATEGORIES) do
                        cat.enabled = anyOff
                    end
                end
            end
        end
    end

    refreshMenuState(mPos)
end

-- ESP

local visuals = {} -- [Instance] = { label = Text, pos = Vector3, isVehicle = bool }
local lastScanAt = 0
local SCAN_INTERVAL = 0.20 -- Klasör taraması saniyede 5 kez yapılır (döngüyü yormaz)

local function worldToScreen(pos)
    if type(WorldToScreen) == "function" then
        return WorldToScreen(pos)
    elseif Camera and Camera.WorldToViewportPoint then
        local screenPos, onScreen = Camera:WorldToViewportPoint(pos)
        return Vector2.new(screenPos.X, screenPos.Y), (onScreen and screenPos.Z > 0)
    end
    return nil, false
end

-- Sadece ilk tespitte 1 kez çağrılır (Matcha uyumlu Position ortalaması)
local function computeCenterPos(target)
    if target:IsA("BasePart") then
        return target.Position
    end

    local sumX, sumY, sumZ = 0, 0, 0
    local count = 0

    for _, part in ipairs(target:GetDescendants()) do
        if part:IsA("BasePart") then
            local p = part.Position
            sumX = sumX + p.X
            sumY = sumY + p.Y
            sumZ = sumZ + p.Z
            count = count + 1
        end
    end

    if count == 0 then return nil end
    return Vector3.new(sumX / count, sumY / count, sumZ / count)
end

local function createText(name, color)
    local txt = Drawing.new("Text")
    txt.Visible = false
    txt.Text = name
    txt.Color = color
    txt.Size = 13
    txt.Center = true
    txt.Outline = false -- Dış karartma kapalı (5x daha hafif çizim)
    txt.Transparency = 1
    return txt
end

local function removeVisual(target)
    local v = visuals[target]
    if v then
        v.label.Visible = false
        v.label:Remove()
        visuals[target] = nil
    end
end

-- Klasör tarama katmanı (yavaş periyot - FPS düşürmez)
local function scanWorld()
    local activeSet = {}

    local lootFolder = workspace:FindFirstChild("Loot")
    if lootFolder then
        for _, item in ipairs(lootFolder:GetChildren()) do
            if item:IsA("Model") or item:IsA("BasePart") then
                local catId = LOOT_CATEGORIES[item.Name]
                local cat = catId and CATEGORY_MAP[catId]
                if cat and cat.enabled then
                    activeSet[item] = true
                    local v = visuals[item]
                    if not v then
                        local pos = computeCenterPos(item)
                        if pos then
                            visuals[item] = {
                                label = createText(item.Name, cat.color),
                                pos = pos,
                                isVehicle = false,
                            }
                        end
                    else
                        v.label.Color = cat.color
                    end
                end
            end
        end
    end

    local vehCat = CATEGORY_MAP["Vehicles"]
    if vehCat and vehCat.enabled then
        local vehiclesFolder = workspace:FindFirstChild("Vehicles")
        if vehiclesFolder then
            for _, veh in ipairs(vehiclesFolder:GetChildren()) do
                if veh:IsA("Model") or veh:IsA("BasePart") then
                    activeSet[veh] = true
                    local v = visuals[veh]
                    if not v then
                        local pos = computeCenterPos(veh)
                        if pos then
                            visuals[veh] = {
                                label = createText(veh.Name, vehCat.color),
                                pos = pos,
                                isVehicle = true,
                            }
                        end
                    else
                        v.label.Color = vehCat.color
                    end
                end
            end
        end
    end

    for target in pairs(visuals) do
        if not activeSet[target] or not target.Parent then
            removeVisual(target)
        end
    end
end

print("Smooth Outlineless Text ESP loaded!")

while true do
    handleMenuInput()

    local now = os.clock()
    if (now - lastScanAt) >= SCAN_INTERVAL then
        lastScanAt = now
        scanWorld()
    end

    Camera = workspace.CurrentCamera

    -- Ana döngü: Sadece önbellekteki Vector3 noktalarını ekrana basar (sıfır tarama yükü)
    for target, v in pairs(visuals) do
        if not target.Parent then
            removeVisual(target)
        else
            if v.isVehicle then
                local newPos = computeCenterPos(target)
                if newPos then v.pos = newPos end
            end

            local screenPos, onScreen = worldToScreen(v.pos)
            if screenPos and onScreen then
                v.label.Position = Vector2.new(screenPos.X, screenPos.Y)
                if not v.label.Visible then
                    v.label.Visible = true
                end
            elseif v.label.Visible then
                v.label.Visible = false
            end
        end
    end

    if task and task.wait then
        task.wait()
    else
        wait()
    end
end
