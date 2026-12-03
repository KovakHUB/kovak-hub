-- Kovak HUB v14 - Utils & Shared State

local K = {}
K.Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    Workspace = game:GetService("Workspace"),
    UIS = game:GetService("UserInputService"),
    Lighting = game:GetService("Lighting"),
    TweenService = game:GetService("TweenService"),
    VirtualUser = game:GetService("VirtualUser"),
    VirtualInputManager = game:GetService("VirtualInputManager"),
    StarterGui = game:GetService("StarterGui"),
    TeleportService = game:GetService("TeleportService"),
    GuiService = game:GetService("GuiService"),
    CoreGui = game:GetService("CoreGui"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    HttpService = game:GetService("HttpService"),
}
K.LocalPlayer = K.Services.Players.LocalPlayer

-- ==================== CONFIG ====================
K.CFG = {
    Speed = 16, SpeedOn = false,
    InfJump = false,
    Fly = false, FlySpeed = 70, FlyAura = true, FlySmooth = 0.18,
    Noclip = false, Fullbright = false,
    KillAura = false, AuraRange = 18,
    AutoParry = false, AutoBlock = false, AutoCounter = false, AutoEvade = false,
    Instinct = false,
    AutoCombo = false,
    Hitbox = false, HitboxSize = 10,
    Desync = false, DesyncRange = 80,
    UnderEnemy = false, UnderDist = 6, UnderOnlyDuel = true,
    AutoFarm = false, AutoFarmMode = "Nearest", AutoFarmDepth = 6,
    AntiFling = true, AntiVoid = true, AntiStun = true, StunSpeed = 31,
    ESP = false, Camlock = false,
    ExecAura = true, ExecTrail = true,
    OreoStart = 0.26, OreoWait = 0.46, KingDelay = 0.12, SupaDelay = 0.18,
    TechDelayMul = 1.0, LoopDashCount = 4, LoopDashDelay = 0.15,
    AutoUppercutTech = false,
    NoDashCD = false,
    CounterESP = false,
    TouchFling = false,
}

-- ==================== CLASSES ====================
K.ClassOrder = {FREE=1, PREMIUM=2, VIP=3, ADMIN=4, EXECUTOR=5}
K.ClassColors = {
    FREE = Color3.fromRGB(120,120,140),
    PREMIUM = Color3.fromRGB(180,100,255),
    VIP = Color3.fromRGB(255,200,50),
    ADMIN = Color3.fromRGB(255,80,80),
    EXECUTOR = Color3.fromRGB(0,255,200),
}
K.KEY_CLASS = nil
K.CLASS_KEYS = {
    ["Luffy777"] = "EXECUTOR",
    ["Luffy123"] = "ADMIN",
    ["KovakHUBpremium1979"] = "PREMIUM",
    ["ElHero"] = "FREE",
}
K.KEY_FILE = "KovakHUB_Key.txt"

function K.canUse(required)
    return (K.ClassOrder[K.KEY_CLASS] or 0) >= (K.ClassOrder[required] or 99)
end

-- ==================== UTILS ====================
function K.getRoot(char)
    return char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("LowerTorso")
        or char:FindFirstChild("Torso")
end

function K.getHRP()
    local c = K.LocalPlayer.Character
    return c and K.getRoot(c)
end

function K.getHum()
    local c = K.LocalPlayer.Character
    return c and c:FindFirstChild("Humanoid")
end

function K.getEnemiesInRange(range)
    local my = K.getHRP()
    if not my then return {} end
    local list = {}
    for _, p in ipairs(K.Services.Players:GetPlayers()) do
        if p ~= K.LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            local r = K.getRoot(p.Character)
            if h and r and h.Health > 0 and (my.Position - r.Position).Magnitude <= range then
                table.insert(list, {plr = p, char = p.Character, hum = h, hrp = r})
            end
        end
    end
    return list
end

function K.closestEnemy(range)
    local my = K.getHRP()
    if not my then return nil end
    local best, bestDist = nil, range or math.huge
    for _, p in ipairs(K.Services.Players:GetPlayers()) do
        if p ~= K.LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            local r = K.getRoot(p.Character)
            if h and r and h.Health > 0 then
                local d = (my.Position - r.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    best = {plr = p, char = p.Character, hum = h, hrp = r}
                end
            end
        end
    end
    return best
end

function K.key(k, d)
    pcall(function()
        K.Services.VirtualInputManager:SendKeyEvent(true, k, false, game)
        task.wait(d or 0.03)
        K.Services.VirtualInputManager:SendKeyEvent(false, k, false, game)
    end)
end

function K.m1()
    pcall(function()
        K.Services.VirtualUser:CaptureController()
        K.Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
    end)
end

function K.holdM1(d)
    pcall(function()
        K.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(d)
        K.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
end

function K.dash(dir)
    if dir == "fwd" then K.key(Enum.KeyCode.Q)
    elseif dir == "back" then K.key(Enum.KeyCode.S) K.key(Enum.KeyCode.Q)
    elseif dir == "side" then K.key(Enum.KeyCode.D) K.key(Enum.KeyCode.Q) end
end

function K.jump()
    K.key(Enum.KeyCode.Space)
end

function K.techWait(t)
    task.wait(t * K.CFG.TechDelayMul)
end

function K.notify(title, text, dur)
    pcall(function()
        K.Services.StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = dur or 3})
    end)
end

function K.getDashRemote()
    local char = K.LocalPlayer.Character
    if char then
        local r = char:FindFirstChild("Communicate")
        if r and r:IsA("RemoteEvent") then return r end
    end
    local rs = K.Services.ReplicatedStorage:FindFirstChild("Communicate", true)
    if rs and rs:IsA("RemoteEvent") then return rs end
    return nil
end

function K.fireQ()
    local remote = K.getDashRemote()
    if remote then
        pcall(function()
            remote:FireServer({
                [1] = { Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
            })
        end)
    end
    K.key(Enum.KeyCode.Q)
end

shared.Kovak = K
return K
