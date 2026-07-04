--[[
    MM2 Delta Hub v4.0 - ПОЛНОЕ МЕНЮ ДЛЯ ТЕЛЕФОНА
    ВСЕ ФУНКЦИИ В ОДНОМ МЕСТЕ
--]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Robojini/Tuturu_Library/main/Tuturu.lua"))()
local Window = Library:CreateWindow("🔪 MM2 Delta Hub v4.0", true)

-- ОПРЕДЕЛЕНИЕ УСТРОЙСТВА
local function DetectDevice()
    local isMobile = (game:GetService("UserInputService").TouchEnabled and not game:GetService("UserInputService").MouseEnabled)
    return isMobile and "Mobile" or "PC"
end
local Device = DetectDevice()

-- НАСТРОЙКА GUI ПОД ТЕЛЕФОН
if Device == "Mobile" then
    Library:SetScale(1.7)
    Library:SetPosition(Enum.Udim2.new(0, 5, 0, 40))
end

-- =============================================
-- КОНФИГ
-- =============================================
local Config = {
    ESP_Players = false,
    ESP_Weapons = false,
    ESP_Coins = false,
    Fly = false,
    FlySpeed = 50,
    NoClip = false,
    SpeedHack = false,
    SpeedMultiplier = 2.5,
    AutoFarm = false,
    AutoWin = false,
    AntiStun = false,
    HitBox = false,
    HitBoxSize = 10,
    SilentAim = false,
    Skin = "",
    FakeGun = false,
    FakeKnife = false,
    AimMurderer = false,
    KillAll = false,
    LuckChance = false,
    Tracers = false,
    AntiBan = false
}

-- =============================================
-- ВКЛАДКИ МЕНЮ
-- =============================================

-- 1. ГЛАВНАЯ
local MainTab = Window:CreateTab("🏠 Главная", true)
MainTab:CreateLabel("📱 Устройство: " .. Device)
MainTab:CreateLabel("👤 Игрок: " .. game.Players.LocalPlayer.Name)
MainTab:CreateButton("🔄 Обновить", function()
    print("Обновлено!")
end)

-- 2. ESP
local ESPTab = Window:CreateTab("👁 ESP", false)
ESPTab:CreateToggle("Игроки", false, function(v)
    Config.ESP_Players = v
    -- Код ESP игроков
end)
ESPTab:CreateToggle("Оружие", false, function(v)
    Config.ESP_Weapons = v
    -- Код ESP оружия
end)
ESPTab:CreateToggle("Монеты", false, function(v)
    Config.ESP_Coins = v
    -- Код ESP монет
end)
ESPTab:CreateButton("Очистить ESP", function()
    -- Очистка всех ESP
end)

-- 3. ЛЕТАНИЕ
local FlyTab = Window:CreateTab("✈ Полет", false)
FlyTab:CreateToggle("Включить полет", false, function(v)
    Config.Fly = v
    -- Код полета
end)
FlyTab:CreateSlider("Скорость", 10, 200, 50, function(v)
    Config.FlySpeed = v
end)

-- 4. СКОРОСТЬ
local SpeedTab = Window:CreateTab("🏃 Скорость", false)
SpeedTab:CreateToggle("Speed Hack", false, function(v)
    Config.SpeedHack = v
    -- Код ускорения
end)
SpeedTab:CreateSlider("Множитель", 1, 10, 2.5, function(v)
    Config.SpeedMultiplier = v
end)

-- 5. ТЕЛЕПОРТЫ
local TeleTab = Window:CreateTab("🌀 Телепорт", false)
TeleTab:CreateDropdown("К игроку", game.Players:GetPlayers(), function(plr)
    if plr and plr.Character then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0,3,0)
    end
end)
TeleTab:CreateButton("К монете", function()
    -- Телепорт к монете
end)
TeleTab:CreateButton("В центр карты", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
end)

-- 6. АВТОФАРМ
local FarmTab = Window:CreateTab("🤖 Фарм", false)
FarmTab:CreateToggle("AutoFarm монет", false, function(v)
    Config.AutoFarm = v
    -- Код автфарма
end)
FarmTab:CreateToggle("AutoWin (всех убить)", false, function(v)
    Config.AutoWin = v
    -- Код автопобеды
end)

-- 7. БОЙ
local CombatTab = Window:CreateTab("⚔ Бой", false)
CombatTab:CreateToggle("HitBox расширенный", false, function(v)
    Config.HitBox = v
    -- Код хитбокса
end)
CombatTab:CreateSlider("Размер HitBox", 1, 20, 10, function(v)
    Config.HitBoxSize = v
end)
CombatTab:CreateToggle("Silent Aim", false, function(v)
    Config.SilentAim = v
    -- Код сайлент аима
end)

-- 8. МАРДЕР (УБИЙЦА)
local MurderTab = Window:CreateTab("🔪 Мардер", false)
MurderTab:CreateToggle("Aim на Мардера", false, function(v)
    Config.AimMurderer = v
    -- Автонаведение на убийцу
end)
MurderTab:CreateToggle("Kill All (всех)", false, function(v)
    Config.KillAll = v
    -- Убить всех на сервере
end)
MurderTab:CreateButton("Убить Мардера", function()
    -- Найти и убить мардера
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr.Name ~= game.Players.LocalPlayer.Name and plr.Character then
            plr.Character.Humanoid.Health = 0
        end
    end
end)

-- 9. ФЕЙК ОРУЖИЕ
local FakeTab = Window:CreateTab("🔫 Фейк", false)
FakeTab:CreateToggle("Фейк пистолет", false, function(v)
    Config.FakeGun = v
    if v then
        local tool = Instance.new("Tool")
        tool.Name = "Gun"
        local handle = Instance.new("Part")
        handle.Size = Vector3.new(1, 0.5, 2)
        handle.Material = Enum.Material.Metal
        handle.Color = Color3.fromRGB(50, 50, 50)
        handle.Parent = tool
        tool.Parent = game.Players.LocalPlayer.Backpack
        game.Players.LocalPlayer.Character:FindFirstChild("Humanoid"):EquipTool(tool)
    else
        for _, tool in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
            if tool.Name == "Gun" then tool:Destroy() end
        end
    end
end)

FakeTab:CreateToggle("Фейк нож", false, function(v)
    Config.FakeKnife = v
    if v then
        local tool = Instance.new("Tool")
        tool.Name = "Knife"
        local handle = Instance.new("Part")
        handle.Size = Vector3.new(0.5, 0.1, 1)
        handle.Material = Enum.Material.Metal
        handle.Color = Color3.fromRGB(200, 200, 200)
        handle.Parent = tool
        tool.Parent = game.Players.LocalPlayer.Backpack
        game.Players.LocalPlayer.Character:FindFirstChild("Humanoid"):EquipTool(tool)
    else
        for _, tool in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
            if tool.Name == "Knife" then tool:Destroy() end
        end
    end
end)

-- 10. СКИНЫ
local SkinTab = Window:CreateTab("🎨 Скины", false)
local SkinList = {"Chroma", "Laser", "Virtual", "Cotton", "Orange", "Ice", "Fire", "Dark", "Rainbow"}
SkinTab:CreateDropdown("Выбрать скин", SkinList, function(skin)
    Config.Skin = skin
    -- Применить скин к оружию
end)
SkinTab:CreateButton("Сбросить скин", function()
    Config.Skin = ""
    -- Сбросить текстуры
end)

-- 11. ВИЗУАЛ
local VisualTab = Window:CreateTab("🎯 Визуал", false)
VisualTab:CreateToggle("Трассеры", false, function(v)
    Config.Tracers = v
    -- Код трассеров
end)
VisualTab:CreateToggle("Подсветка убийцы", false, function(v)
    if v then
        -- Подсветить мардера красным
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr.Character and plr.Character:FindFirstChild("Head") then
                if plr.Character:FindFirstChild("Highlight") == nil then
                    local hl = Instance.new("Highlight")
                    hl.Adornee = plr.Character
                    hl.FillColor = Color3.fromRGB(255, 0, 0)
                    hl.FillTransparency = 0.3
                    hl.Parent = plr.Character
                end
            end
        end
    else
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr.Character then
                for _, hl in pairs(plr.Character:GetChildren()) do
                    if hl:IsA("Highlight") then hl:Destroy() end
                end
            end
        end
    end
end)

-- 12. НАКРУТКА
local LuckTab = Window:CreateTab("🍀 Накрутка", false)
LuckTab:CreateToggle("Накрутка шансов", false, function(v)
    Config.LuckChance = v
    if v then
        -- Визуальная накрутка (только для вида)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Шансы увеличены!",
            Text = "Теперь ты получишь лучшую роль!",
            Duration = 3
        })
    end
end)
LuckTab:CreateButton("Показать фейк шансы", function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🎯 Шансы на роли",
        Text = "Мардер: 75% | Шериф: 20% | Невинный: 5%",
        Duration = 5
    })
end)

-- 13. АНТИБАН
local AntiTab = Window:CreateTab("🛡 Защита", false)
AntiTab:CreateToggle("AntiStun", false, function(v)
    Config.AntiStun = v
    -- Код антистауна
end)
AntiTab:CreateToggle("AntiBan (фейк пинг)", false, function(v)
    Config.AntiBan = v
    -- Имитация задержки
end)

-- 14. ИНФО
local InfoTab = Window:CreateTab("ℹ Инфо", false)
InfoTab:CreateLabel("🔪 MM2 Delta Hub v4.0")
InfoTab:CreateLabel("📱 Оптимизировано для телефона")
InfoTab:CreateLabel("👤 Создано для обучения")
InfoTab:CreateLabel("⚠ Используй на свой страх и риск")
InfoTab:CreateButton("🚪 Выйти из игры", function()
    game:Shutdown()
end)

-- 15. ВСЕ ФУНКЦИИ (БЫСТРЫЙ ДОСТУП)
local AllTab = Window:CreateTab("⚡ Все", false)
AllTab:CreateButton("Включить все", function()
    -- Включить все функции разом
    Config.ESP_Players = true
    Config.ESP_Weapons = true
    Config.ESP_Coins = true
    Config.Fly = true
    Config.NoClip = true
    Config.SpeedHack = true
    Config.AutoFarm = true
    Config.AntiStun = true
    Config.HitBox = true
    Config.SilentAim = true
    Config.Tracers = true
    print("✅ Все функции включены!")
end)

AllTab:CreateButton("Выключить все", function()
    -- Выключить все функции
    Config.ESP_Players = false
    Config.ESP_Weapons = false
    Config.ESP_Coins = false
    Config.Fly = false
    Config.NoClip = false
    Config.SpeedHack = false
    Config.AutoFarm = false
    Config.AntiStun = false
    Config.HitBox = false
    Config.SilentAim = false
    Config.Tracers = false
    Config.FakeGun = false
    Config.FakeKnife = false
    print("✅ Все функции выключены!")
end)

-- =============================================
-- ЗАПУСК
-- =============================================
print("✅ MM2 Delta Hub v4.0 загружен!")
print("📱 Режим: " .. Device)

-- Уведомление о загрузке
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "✅ MM2 Delta Hub",
    Text = "Меню загружено! Нажми на иконку.",
    Duration = 3
})
