-- Kovak HUB v13 - UI (WindUI + key customizada + ícones Lucide)

local K = shared.Kovak
if not K then return {} end

-- ==================== TELA DE KEY (corrigida) ====================
local function showKeyScreen()
    local done = false
    local sg = Instance.new("ScreenGui")
    sg.Name = "KovakKey"
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 999
    sg.ResetOnSpawn = false
    sg.Parent = K.Services.CoreGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1,0,1,0)
    bg.BackgroundColor3 = Color3.fromRGB(6,6,12)
    bg.BorderSizePixel = 0
    bg.Parent = sg

    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(6,6,12)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18,12,30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(6,6,12)),
    }
    grad.Rotation = 45
    grad.Parent = bg

    -- partículas
    for _=1,60 do
        local d = Instance.new("Frame")
        local s = math.random(2,5)
        d.Size = UDim2.new(0,s,0,s)
        d.Position = UDim2.new(math.random(),0,math.random(),0)
        d.BackgroundColor3 = Color3.fromRGB(80,220,255)
        d.BackgroundTransparency = math.random(40,80)/100
        d.BorderSizePixel = 0
        d.Parent = bg
        Instance.new("UICorner",d).CornerRadius = UDim.new(1,0)
        task.spawn(function()
            while d.Parent do
                local dur = math.random(6,14)
                K.Services.TweenService:Create(d, TweenInfo.new(dur, Enum.EasingStyle.Sine), {
                    Position = UDim2.new(math.random(),0,math.random(),0),
                    BackgroundTransparency = math.random(40,80)/100
                }):Play()
                task.wait(dur + math.random(1,3))
            end
        end)
    end

    local card = Instance.new("Frame")
    card.Size = UDim2.new(0,500,0,380)
    card.Position = UDim2.new(0.5,-250,0.5,-190)
    card.BackgroundColor3 = Color3.fromRGB(16,16,26)
    card.BorderSizePixel = 0
    card.Parent = bg
    Instance.new("UICorner",card).CornerRadius = UDim.new(0,20)

    local cs = Instance.new("UIStroke",card)
    cs.Thickness = 1.8
    cs.Transparency = 0.1
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(80,220,255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180,100,255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(80,220,255)),
    }
    g.Parent = cs
    task.spawn(function()
        while cs.Parent do g.Rotation = (g.Rotation + 1.5) % 360 task.wait(0.03) end
    end)

    -- logo com ícone Lucide "crown"
    local logoIcon = Instance.new("ImageLabel",card)
    logoIcon.Size = UDim2.new(0,40,0,40)
    logoIcon.Position = UDim2.new(0,24,0,24)
    logoIcon.BackgroundTransparency = 1
    logoIcon.Image = "rbxassetid://90176824669806" -- ícone de coroa (substituível)
    logoIcon.Parent = card

    local logo = Instance.new("TextLabel",card)
    logo.Size = UDim2.new(1,-80,0,40)
    logo.Position = UDim2.new(0,72,0,24)
    logo.BackgroundTransparency = 1
    logo.Text = ""
    logo.TextColor3 = Color3.fromRGB(80,220,255)
    logo.TextSize = 26
    logo.Font = Enum.Font.GothamBlack
    logo.TextXAlignment = Enum.TextXAlignment.Left

    task.spawn(function()
        local txt = "Kovak HUB"
        for i=1,#txt do logo.Text = txt:sub(1,i) task.wait(0.045) end
    end)

    local title = Instance.new("TextLabel",card)
    title.Size = UDim2.new(1,-48,0,32)
    title.Position = UDim2.new(0,24,0,86)
    title.BackgroundTransparency = 1
    title.Text = "Digite sua key"
    title.TextColor3 = Color3.new(1,1,1)
    title.TextSize = 22
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left

    local sub = Instance.new("TextLabel",card)
    sub.Size = UDim2.new(1,-48,0,18)
    sub.Position = UDim2.new(0,24,0,120)
    sub.BackgroundTransparency = 1
    sub.Text = "Acesse o hub com sua chave pessoal"
    sub.TextColor3 = Color3.fromRGB(140,140,160)
    sub.TextSize = 13
    sub.Font = Enum.Font.Gotham
    sub.TextXAlignment = Enum.TextXAlignment.Left

    local ib = Instance.new("Frame",card)
    ib.Size = UDim2.new(1,-48,0,56)
    ib.Position = UDim2.new(0,24,0,158)
    ib.BackgroundColor3 = Color3.fromRGB(24,24,38)
    ib.BorderSizePixel = 0
    Instance.new("UICorner",ib).CornerRadius = UDim.new(0,12)
    local ibs = Instance.new("UIStroke",ib)
    ibs.Color = Color3.fromRGB(60,60,90)
    ibs.Thickness = 1

    local input = Instance.new("TextBox",ib)
    input.Size = UDim2.new(1,-24,1,0)
    input.Position = UDim2.new(0,12,0,0)
    input.BackgroundTransparency = 1
    input.PlaceholderText = "Sua key..."
    input.PlaceholderColor3 = Color3.fromRGB(100,100,120)
    input.Text = ""
    input.TextColor3 = Color3.new(1,1,1)
    input.TextSize = 16
    input.Font = Enum.Font.Gotham
    input.TextXAlignment = Enum.TextXAlignment.Left
    input.ClearTextOnFocus = false

    input.Focused:Connect(function()
        K.Services.TweenService:Create(ibs, TweenInfo.new(0.2), {Color = Color3.fromRGB(80,220,255), Thickness = 2}):Play()
    end)
    input.FocusLost:Connect(function()
        K.Services.TweenService:Create(ibs, TweenInfo.new(0.2), {Color = Color3.fromRGB(60,60,90), Thickness = 1}):Play()
    end)

    -- botão visível de desbloquear (não depende de FocusLost)
    local submit = Instance.new("TextButton",card)
    submit.Size = UDim2.new(1,-48,0,52)
    submit.Position = UDim2.new(0,24,0,230)
    submit.BackgroundColor3 = Color3.fromRGB(80,220,255)
    submit.BorderSizePixel = 0
    submit.Text = "Desbloquear"
    submit.TextColor3 = Color3.fromRGB(6,6,12)
    submit.TextSize = 17
    submit.Font = Enum.Font.GothamBold
    submit.AutoButtonColor = false
    Instance.new("UICorner",submit).CornerRadius = UDim.new(0,12)

    local err = Instance.new("TextLabel",card)
    err.Size = UDim2.new(1,-48,0,20)
    err.Position = UDim2.new(0,24,0,294)
    err.BackgroundTransparency = 1
    err.Text = ""
    err.TextColor3 = Color3.fromRGB(255,80,80)
    err.TextSize = 13
    err.Font = Enum.Font.GothamSemibold
    err.TextXAlignment = Enum.TextXAlignment.Left

    -- botão de Discord (sempre visível)
    local discordBtn = Instance.new("TextButton",card)
    discordBtn.Size = UDim2.new(1,-48,0,40)
    discordBtn.Position = UDim2.new(0,24,0,324)
    discordBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
    discordBtn.BorderSizePixel = 0
    discordBtn.Text = "Entrar no Discord"
    discordBtn.TextColor3 = Color3.new(1,1,1)
    discordBtn.TextSize = 14
    discordBtn.Font = Enum.Font.GothamBold
    discordBtn.AutoButtonColor = false
    Instance.new("UICorner",discordBtn).CornerRadius = UDim.new(0,10)

    discordBtn.MouseButton1Click:Connect(function()
        pcall(function()
            local c = setclipboard or toclipboard
            if c then c("https://discord.gg/324ZRneWac") end
            K.Services.GuiService:OpenBrowserWindow("https://discord.gg/324ZRneWac")
        end)
    end)

    local function shake(f, intensity, dur)
        local orig = f.Position
        local st = tick()
        task.spawn(function()
            while tick()-st < dur do
                f.Position = orig + UDim2.new(0, math.random(-intensity,intensity), 0, math.random(-intensity,intensity))
                task.wait(0.02)
            end
            f.Position = orig
        end)
    end

    local function try()
        local typed = input.Text
        local cls = K.CLASS_KEYS[typed]
        if cls then
            K.KEY_CLASS = cls
            pcall(function() if writefile then writefile(K.KEY_FILE, typed) end end)
            local col = K.ClassColors[cls]
            K.Services.TweenService:Create(card, TweenInfo.new(0.15), {BackgroundColor3 = col}):Play()
            task.wait(0.15)
            K.Services.TweenService:Create(card, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(16,16,26)}):Play()
            ib.Visible = false
            submit.Visible = false
            discordBtn.Visible = false
            err.Position = UDim2.new(0,24,0,160)
            err.TextColor3 = col
            err.TextSize = 48
            err.Font = Enum.Font.GothamBlack
            err.TextXAlignment = Enum.TextXAlignment.Center
            err.Text = cls
            title.Text = "Bem-vindo!"
            title.TextXAlignment = Enum.TextXAlignment.Center
            sub.Text = ""
            task.wait(1.8)
            done = true
            K.Services.TweenService:Create(bg, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
            for _,v in ipairs(card:GetDescendants()) do
                if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
                    K.Services.TweenService:Create(v, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
                end
                if v:IsA("Frame") then
                    K.Services.TweenService:Create(v, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
                end
                if v:IsA("UIStroke") then
                    K.Services.TweenService:Create(v, TweenInfo.new(0.35), {Transparency = 1}):Play()
                end
            end
            task.wait(0.4)
            sg:Destroy()
        else
            shake(card, 12, 0.4)
            K.Services.TweenService:Create(ibs, TweenInfo.new(0.15), {Color = Color3.fromRGB(255,80,80), Thickness = 2}):Play()
            err.Text = "Chave inválida — clique em 'Entrar no Discord' para obter uma"
            err.TextColor3 = Color3.fromRGB(255,80,80)
            err.TextSize = 13
            err.Font = Enum.Font.GothamSemibold
            err.TextXAlignment = Enum.TextXAlignment.Left
            err.Position = UDim2.new(0,24,0,294)
            task.delay(1.5, function()
                if ibs then
                    K.Services.TweenService:Create(ibs, TweenInfo.new(0.2), {Color = Color3.fromRGB(60,60,90), Thickness = 1}):Play()
                end
            end)
        end
    end

    submit.MouseButton1Click:Connect(try)
    -- verifica a cada mudança de texto (mobile-friendly)
    input:GetPropertyChangedSignal("Text"):Connect(function()
        if K.CLASS_KEYS[input.Text] then
            -- não auto-submete, mas dá feedback visual
            ibs.Color = Color3.fromRGB(80,220,255)
        else
            ibs.Color = Color3.fromRGB(60,60,90)
        end
    end)

    while not done do task.wait(0.05) end
end

-- tenta key salva, senão mostra tela
pcall(function()
    if readfile and isfile and isfile(K.KEY_FILE) then
        local saved = readfile(K.KEY_FILE)
        if K.CLASS_KEYS[saved] then K.KEY_CLASS = K.CLASS_KEYS[saved] end
    end
end)
if not K.KEY_CLASS then showKeyScreen() end
if not K.KEY_CLASS then K.KEY_CLASS = "FREE" end

-- ==================== WINDUI ====================
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
if not WindUI then
    K.notify("Kovak HUB", "Falha ao carregar UI", 3)
    return {}
end

local Window = WindUI:CreateWindow({
    Title = "Kovak HUB",
    Icon = "crown", -- Lucide icon
    Author = "by [K]vk | v13",
    Folder = "KovakHUB",
    Size = UDim2.fromOffset(840, 700),
    Theme = "Dark",
    Transparent = true,
    Resizable = true,
    Background = "rbxassetid://134927494800983",
    BackgroundImageTransparency = 0.2,
    SideBarWidth = 220,
    HideSearchBar = true,
    ScrollBarEnabled = false,
})

Window:SetToggleKey(Enum.KeyCode.RightShift)

-- pop-up com imagem (usa Thumbnail do WindUI)
WindUI:Popup({
    Title = "Kovak HUB",
    Icon = "crown",
    Content = "Classe: " .. K.KEY_CLASS .. " | v13 | Aproveite!",
    Image = "rbxassetid://114892148816182", -- imagem de anime/discord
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
                WindUI:Notify({ Title = "Copiado", Content = "Link do Discord na área de transferência", Duration = 3 })
            end,
        },
        {
            Title = "Fechar",
            Variant = "Secondary",
            Callback = function() end,
        },
    },
})

-- HUD
local hud = Instance.new("ScreenGui")
hud.Name = "KovakHUD"
hud.ResetOnSpawn = false
hud.IgnoreGuiInset = true
hud.DisplayOrder = 10
hud.Parent = K.Services.CoreGui

local box = Instance.new("Frame")
box.Size = UDim2.new(0, 200, 0, 50)
box.Position = UDim2.new(1, -220, 0, 20)
box.BackgroundColor3 = Color3.fromRGB(12,12,20)
box.BackgroundTransparency = 0.12
box.BorderSizePixel = 0
box.Parent = hud
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)
local bs = Instance.new("UIStroke", box)
bs.Color = K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80,220,255)
bs.Thickness = 1.5
bs.Transparency = 0.12
K.Services.TweenService:Create(bs, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.5 }):Play()

local logoIconHud = Instance.new("ImageLabel", box)
logoIconHud.Size = UDim2.new(0,26,0,26)
logoIconHud.Position = UDim2.new(0,12,0,12)
logoIconHud.BackgroundTransparency = 1
logoIconHud.Image = "rbxassetid://90176824669806"

local logo = Instance.new("TextLabel", box)
logo.Size = UDim2.new(1,-50,0,20)
logo.Position = UDim2.new(0,44,0,4)
logo.BackgroundTransparency = 1
logo.Text = "Kovak HUB"
logo.TextColor3 = Color3.fromRGB(80,220,255)
logo.TextSize = 14
logo.Font = Enum.Font.GothamBold
logo.TextXAlignment = Enum.TextXAlignment.Left

local badge = Instance.new("TextLabel", box)
badge.Size = UDim2.new(0, 100, 0, 16)
badge.Position = UDim2.new(0,44,0,26)
badge.BackgroundColor3 = K.ClassColors[K.KEY_CLASS]
badge.BackgroundTransparency = 0.75
badge.BorderSizePixel = 0
badge.Text = K.KEY_CLASS
badge.TextColor3 = K.ClassColors[K.KEY_CLASS]
badge.TextSize = 10
badge.Font = Enum.Font.GothamBold
Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)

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
TechsSection:Button({ Title = "⚡ Oreo", Icon = "zap", Callback = function() shared.Kovak.modules.techs.Oreo() end })
TechsSection:Button({ Title = "👑 K1NG", Icon = "crown", Callback = function() shared.Kovak.modules.techs.King() end })
TechsSection:Button({ Title = "🌀 Supa", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Supa() end })
TechsSection:Button({ Title = "🔁 Loop Dash", Icon = "repeat", Callback = function() shared.Kovak.modules.techs.LoopDash() end })
TechsSection:Button({ Title = "💨 Micro Dash", Icon = "wind", Callback = function() shared.Kovak.modules.techs.Micro() end })
TechsSection:Button({ Title = "↩️ Backdash Cancel", Icon = "undo", Callback = function() shared.Kovak.modules.techs.Backdash() end })
TechsSection:Button({ Title = "🌪️ Twisted Dash", Icon = "tornado", Callback = function() shared.Kovak.modules.techs.Twisted() end })
TechsSection:Button({ Title = "⬆️ Uppercut Dash", Icon = "arrow-up", Callback = function() shared.Kovak.modules.techs.Uppercut() end })
TechsSection:Button({ Title = "🔥 Kiba Tech", Icon = "flame", Callback = function() shared.Kovak.modules.techs.Kiba() end })
TechsSection:Button({ Title = "💢 Humbled Tech", Icon = "fist", Callback = function() shared.Kovak.modules.techs.Humbled() end })
TechsSection:Button({ Title = "⚡ Instant Lee", Icon = "zap", Callback = function() shared.Kovak.modules.techs.InstantLee() end })
TechsSection:Button({ Title = "☠️ Instant Lethal", Icon = "skull", Callback = function() shared.Kovak.modules.techs.InstantLethal() end })
TechsSection:Button({ Title = "🔒 Shift Lock Loop v2", Icon = "lock", Callback = function() shared.Kovak.modules.techs.ShiftLockLoop() end })
TechsSection:Button({ Title = "♻️ True M1 Reset", Icon = "refresh-cw", Callback = function() shared.Kovak.modules.techs.TrueM1Reset() end })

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
end

K.notify("Kovak HUB", "UI carregada | " .. K.KEY_CLASS, 5)
