-- Kovak HUB v14 - UI (WindUI KeySystem nativo + design dinâmico)

local K = shared.Kovak
if not K then return {} end

-- ==================== WINDUI ====================
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
if not WindUI then
    K.notify("Kovak HUB", "Falha ao carregar UI", 3)
    return {}
end

-- ==================== KEY SYSTEM (nativo do WindUI) ====================
-- O WindUI bloqueia a UI até o usuário inserir uma key válida.
-- A lista de keys é validada automaticamente; o botão de Discord aparece no card.
local Window = WindUI:CreateWindow({
    Title = "Kovak HUB",
    Icon = "crown", -- ícone Lucide (coroa)
    Author = "by [K]vk | v14",
    Folder = "KovakHUB",
    Size = UDim2.fromOffset(860, 720),
    Theme = "Dark",
    Transparent = true,
    Resizable = true,
    Background = "rbxassetid://134927494800983",
    BackgroundImageTransparency = 0.18,
    SideBarWidth = 230,
    HideSearchBar = true,
    ScrollBarEnabled = false,

    -- KEY SYSTEM NATIVO
    KeySystem = {
        Key = { "Luffy777", "Luffy123", "KovakHUBpremium1979", "ElHero" },
        Note = "Insira sua key de acesso",
        Thumbnail = {
            Image = "rbxassetid://114892148816182", -- imagem de anime (decal público)
            Title = "Kovak HUB"
        },
        URL = "https://discord.gg/324ZRneWac",
        SaveKey = true,
    },
})

Window:SetToggleKey(Enum.KeyCode.RightShift)

-- ==================== MAPEAR KEY -> CLASSE ====================
local classMap = {
    ["Luffy777"] = "EXECUTOR",
    ["Luffy123"] = "ADMIN",
    ["KovakHUBpremium1979"] = "PREMIUM",
    ["ElHero"] = "FREE",
}

-- tenta obter a key usada (WindUI salva em getgenv ou no folder)
task.spawn(function()
    for _ = 1, 20 do
        local used = getgenv().WindUI_Key or getgenv().SCRIPT_KEY
        if used and classMap[used] then
            K.KEY_CLASS = classMap[used]
            break
        end
        task.wait(0.5)
    end
    if not K.KEY_CLASS then
        -- fallback: lê do arquivo salvo pelo WindUI
        pcall(function()
            if readfile and isfile and isfile("KovakHUB/Key.txt") then
                local saved = readfile("KovakHUB/Key.txt")
                if classMap[saved] then K.KEY_CLASS = classMap[saved] end
            end
        end)
    end
    if not K.KEY_CLASS then K.KEY_CLASS = "FREE" end

    -- atualiza HUD
    local hudBadge = K.Services.CoreGui:FindFirstChild("KovakHUD") and K.Services.CoreGui.KovakHUD:FindFirstChild("Badge")
    if hudBadge then
        hudBadge.Text = K.KEY_CLASS
        hudBadge.TextColor3 = K.ClassColors[K.KEY_CLASS]
        hudBadge.BackgroundColor3 = K.ClassColors[K.KEY_CLASS]
    end
end)

-- ==================== POPUP COM IMAGEM ====================
WindUI:Popup({
    Title = "Kovak HUB",
    Icon = "crown",
    Content = "Classe: " .. (K.KEY_CLASS or "FREE") .. " | v14 | Aproveite!",
    Image = "rbxassetid://114892148816182",
    Buttons = {
        {
            Title = "Copiar Discord",
            Icon = "copy",
            Variant = "Primary",
            Callback = function()
                pcall(function()
                    local c = setclipboard or toclipboard
                    if c then c("https://discord.gg/324ZRneWac") end
                end)
                WindUI:Notify({ Title = "Copiado", Content = "Link do Discord copiado!", Duration = 3, Icon = "check" })
            end,
        },
        {
            Title = "Fechar",
            Variant = "Secondary",
            Callback = function() end,
        },
    },
})

-- ==================== HUD ====================
local hud = Instance.new("ScreenGui")
hud.Name = "KovakHUD"
hud.ResetOnSpawn = false
hud.IgnoreGuiInset = true
hud.DisplayOrder = 10
hud.Parent = K.Services.CoreGui

local box = Instance.new("Frame")
box.Size = UDim2.new(0, 210, 0, 56)
box.Position = UDim2.new(1, -230, 0, 20)
box.BackgroundColor3 = Color3.fromRGB(12,12,20)
box.BackgroundTransparency = 0.1
box.BorderSizePixel = 0
box.Parent = hud
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)
local bs = Instance.new("UIStroke", box)
bs.Color = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80,220,255)
bs.Thickness = 2
bs.Transparency = 0.1
K.Services.TweenService:Create(bs, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.5 }):Play()

-- ícone Lucide "crown" no HUD (usa rbxassetid de ícone Lucide)
local hudIcon = Instance.new("ImageLabel", box)
hudIcon.Size = UDim2.new(0, 28, 0, 28)
hudIcon.Position = UDim2.new(0, 12, 0, 14)
hudIcon.BackgroundTransparency = 1
hudIcon.Image = "rbxassetid://90176824669806" -- coroa (substituível)

local logo = Instance.new("TextLabel", box)
logo.Size = UDim2.new(1,-56,0,20)
logo.Position = UDim2.new(0, 46, 0, 6)
logo.BackgroundTransparency = 1
logo.Text = "Kovak HUB"
logo.TextColor3 = Color3.fromRGB(80,220,255)
logo.TextSize = 15
logo.Font = Enum.Font.GothamBold
logo.TextXAlignment = Enum.TextXAlignment.Left

local badge = Instance.new("TextLabel", box)
badge.Name = "Badge"
badge.Size = UDim2.new(0, 110, 0, 18)
badge.Position = UDim2.new(0, 46, 0, 30)
badge.BackgroundColor3 = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80,220,255)
badge.BackgroundTransparency = 0.7
badge.BorderSizePixel = 0
badge.Text = K.KEY_CLASS or "FREE"
badge.TextColor3 = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80,220,255)
badge.TextSize = 11
badge.Font = Enum.Font.GothamBold
Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)

-- ==================== ABAS ====================
local MainTab = Window:Tab({ Title = "Principal", Icon = "home" })
local CombatTab = Window:Tab({ Title = "Combate", Icon = "sword" })
local TechsTab = Window:Tab({ Title = "Techs", Icon = "zap" })
local TrollTab = Window:Tab({ Title = "Troll", Icon = "skull" })
local ExecTab = Window:Tab({ Title = "Executor", Icon = "star" })

-- MAIN
local MoveSection = MainTab:Section({ Title = "Movimento", Opened = true })
MoveSection:Slider({ Title = "Speed", Value = { Min = 0, Max = 1000, Default = 16 }, Callback = function(v) K.CFG.Speed = v end })
MoveSection:Toggle({ Title = "Enable Speed", Value = false, Callback = function(v) K.CFG.SpeedOn = v shared.Kovak.modules.movement.applySpeed() end })
MoveSection:Toggle({ Title = "Infinite Jump", Value = false, Callback = function(v) K.CFG.InfJump = v shared.Kovak.modules.movement.toggleInfJump(v) end })
MoveSection:Toggle({ Title = "Fly (joystick)", Value = false, Callback = function(v) K.CFG.Fly = v if v then shared.Kovak.modules.movement.startFly() else shared.Kovak.modules.movement.stopFly() end end })
MoveSection:Slider({ Title = "Fly Speed", Value = { Min = 10, Max = 400, Default = 70 }, Callback = function(v) K.CFG.FlySpeed = v end })
MoveSection:Toggle({ Title = "Noclip", Value = false, Callback = function(v) K.CFG.Noclip = v shared.Kovak.modules.movement.toggleNoclip(v) end })

local TP = MainTab:Section({ Title = "Teleporte Secreto", Opened = false })
TP:Button({ Title = "Black Box (Death Counter / Atomic Slash)", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Black Box (Death Counter / Atomic Slash)") end })
TP:Button({ Title = "Destructive Cyborg Arms (East Void)", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Destructive Cyborg Arms (East Void)") end })
TP:Button({ Title = "Mountain Opening (North Boundary)", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Mountain Opening (North Boundary)") end })
TP:Button({ Title = "Under Map (Tunnels)", Icon = "map-pin", Callback = function() shared.Kovak.modules.movement.tpSecret("Under Map (Tunnels)") end })

-- COMBAT
local AimSection = CombatTab:Section({ Title = "Mira / Matar", Opened = true })
AimSection:Toggle({ Title = "Kill Aura", Value = false, Callback = function(v) K.CFG.KillAura = v if v then shared.Kovak.modules.combat.startKillAura() end end })
AimSection:Slider({ Title = "Aura Range", Value = { Min = 5, Max = 40, Default = 18 }, Callback = function(v) K.CFG.AuraRange = v end })

local DefenseSection = CombatTab:Section({ Title = "Defesa", Opened = true })
DefenseSection:Toggle({ Title = "Auto Parry", Value = false, Callback = function(v) K.CFG.AutoParry = v if v then shared.Kovak.modules.combat.startAutoParry() end end })
DefenseSection:Toggle({ Title = "Auto Block", Value = false, Callback = function(v) K.CFG.AutoBlock = v if v then shared.Kovak.modules.combat.startAutoBlock() end end })
DefenseSection:Toggle({ Title = "Auto Counter", Value = false, Callback = function(v) K.CFG.AutoCounter = v if v then shared.Kovak.modules.combat.startAutoCounter() end end })
DefenseSection:Toggle({ Title = "Auto Evade", Value = false, Callback = function(v) K.CFG.AutoEvade = v if v then shared.Kovak.modules.combat.startAutoEvade() end end })
DefenseSection:Toggle({ Title = "Instinto Superior (VIP+)", Value = false, Callback = function(v) K.CFG.Instinct = v if v then shared.Kovak.modules.combat.startInstinct() end end })

local OffenseSection = CombatTab:Section({ Title = "Ataque", Opened = true })
OffenseSection:Toggle({ Title = "Auto Combo", Value = false, Callback = function(v) K.CFG.AutoCombo = v if v then shared.Kovak.modules.combat.startAutoCombo() end end })
OffenseSection:Toggle({ Title = "Hitbox Expander", Value = false, Callback = function(v) K.CFG.Hitbox = v shared.Kovak.modules.combat.toggleHitbox(v) end })
OffenseSection:Slider({ Title = "Hitbox Size", Value = { Min = 2, Max = 30, Default = 10 }, Callback = function(v) K.CFG.HitboxSize = v end })

-- TECHS
local TechsSection = TechsTab:Section({ Title = "Técnicas de Dash", Opened = true })
TechsSection:Button({ Title = "Oreo", Icon = "zap", Callback = function() shared.Kovak.modules.techs.Oreo() end })
TechsSection:Button({ Title = "K1NG", Icon = "crown", Callback = function() shared.Kovak.modules.techs.King() end })
TechsSection:Button({ Title = "Supa", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Supa() end })
TechsSection:Button({ Title = "Loop Dash", Icon = "repeat", Callback = function() shared.Kovak.modules.techs.LoopDash() end })
TechsSection:Button({ Title = "Micro Dash", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Micro() end })
TechsSection:Button({ Title = "Backdash Cancel", Icon = "undo", Callback = function() shared.Kovak.modules.techs.Backdash() end })
TechsSection:Button({ Title = "Twisted Dash", Icon = "tornado", Callback = function() shared.Kovak.modules.techs.Twisted() end })
TechsSection:Button({ Title = "Uppercut Dash", Icon = "arrow-up", Callback = function() shared.Kovak.modules.techs.Uppercut() end })
TechsSection:Button({ Title = "Kiba Tech", Icon = "flame", Callback = function() shared.Kovak.modules.techs.Kiba() end })
TechsSection:Button({ Title = "Humbled Tech", Icon = "fist", Callback = function() shared.Kovak.modules.techs.Humbled() end })
TechsSection:Button({ Title = "Instant Lee", Icon = "zap", Callback = function() shared.Kovak.modules.techs.InstantLee() end })
TechsSection:Button({ Title = "Instant Lethal", Icon = "skull", Callback = function() shared.Kovak.modules.techs.InstantLethal() end })
TechsSection:Button({ Title = "Shift Lock Loop v2", Icon = "lock", Callback = function() shared.Kovak.modules.techs.ShiftLockLoop() end })
TechsSection:Button({ Title = "True M1 Reset", Icon = "refresh-cw", Callback = function() shared.Kovak.modules.techs.TrueM1Reset() end })

-- TROLL (PREMIUM+)
if K.canUse("PREMIUM") then
    local TrollSection = TrollTab:Section({ Title = "Controle de Jogadores", Opened = true })
    local targetInput
    TrollSection:Input({
        Title = "Alvo (nome)",
        Placeholder = "Nome do jogador",
        Callback = function(txt) targetInput = txt end,
    })
    TrollSection:Button({ Title = "Explode Alvo", Icon = "bomb", Callback = function()
        local p = K.Services.Players:FindFirstChild(targetInput)
        if p then shared.Kovak.modules.troll.explodePlayer(p) end
    end })
    TrollSection:Button({ Title = "Kill Alvo", Icon = "skull", Callback = function()
        local p = K.Services.Players:FindFirstChild(targetInput)
        if p then shared.Kovak.modules.troll.killPlayer(p) end
    end })
    TrollSection:Button({ Title = "Jumpscare Alvo", Icon = "ghost", Callback = function()
        local p = K.Services.Players:FindFirstChild(targetInput)
        if p then shared.Kovak.modules.troll.jumpscarePlayer(p) end
    end })
    TrollSection:Button({ Title = "Bring Alvo", Icon = "magnet", Callback = function()
        local p = K.Services.Players:FindFirstChild(targetInput)
        if p then shared.Kovak.modules.troll.bringPlayer(p) end
    end })
    TrollSection:Button({ Title = "Freeze Alvo", Icon = "snowflake", Callback = function()
        local p = K.Services.Players:FindFirstChild(targetInput)
        if p then shared.Kovak.modules.troll.freezePlayer(p) end
    end })
end

-- ADMIN extra
if K.canUse("ADMIN") then
    local AdminSection = TrollTab:Section({ Title = "Admin", Opened = true })
    local adminTarget
    AdminSection:Input({ Title = "Alvo (nome)", Placeholder = "Nome", Callback = function(txt) adminTarget = txt end })
    AdminSection:Button({ Title = "Orbit Alvo", Icon = "rotate-cw", Callback = function()
        local p = K.Services.Players:FindFirstChild(adminTarget)
        if p then shared.Kovak.modules.troll.orbitPlayer(p) end
    end })
    AdminSection:Button({ Title = "Trashcan Alvo", Icon = "trash-2", Callback = function()
        local p = K.Services.Players:FindFirstChild(adminTarget)
        if p then shared.Kovak.modules.troll.trashcanPlayer(p) end
    end })
end

-- EXECUTOR
if K.canUse("EXECUTOR") then
    local ExecSection = ExecTab:Section({ Title = "Poderes Divinos", Opened = true })
    ExecSection:Button({ Title = "Aplicar Animações Divinas", Icon = "sparkles", Callback = function() shared.Kovak.modules.executor.startExecutorAnims() end })
    ExecSection:Button({ Title = "Invisibilidade Real", Icon = "eye-off", Callback = function() shared.Kovak.modules.executor.startRealInvis(true) end })
    ExecSection:Button({ Title = "Instinto Superior Permanente", Icon = "shield", Callback = function()
        K.CFG.Instinct = true
        shared.Kovak.modules.combat.startInstinct()
    end })
    local execTarget
    ExecSection:Input({ Title = "Alvo (nome)", Placeholder = "Nome", Callback = function(txt) execTarget = txt end })
    ExecSection:Button({ Title = "Rainbow Alvo", Icon = "palette", Callback = function()
        local p = K.Services.Players:FindFirstChild(execTarget)
        if p then shared.Kovak.modules.troll.rainbowPlayer(p) end
    end })
end

K.notify("Kovak HUB", "UI carregada | " .. (K.KEY_CLASS or "FREE"), 5)
