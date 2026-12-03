-- Kovak HUB v15 - Utils & Shared State
-- Base para todos os módulos. Contém serviços, config, classes, key system,
-- helpers matemáticos, logging, hooks e sistemas de persistência.

local K = {}

-- ==================== SERVIÇES ====================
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
    SoundService = game:GetService("SoundService"),
    ContentProvider = game:GetService("ContentProvider"),
}
K.LocalPlayer = K.Services.Players.LocalPlayer

-- ==================== CONFIG GLOBAL ====================
K.CFG = {
    -- Movement
    Speed = 16, SpeedOn = false,
    InfJump = false,
    Fly = false, FlySpeed = 70, FlyAura = true, FlySmooth = 0.18,
    FlyVertical = true,
    Noclip = false, Fullbright = false,
    AutoJump = false,
    BunnyHop = false,
    -- Combat
    KillAura = false, AuraRange = 18, AuraMode = "Legit",
    AutoKill = false, AutoKillRange = 30,
    AutoParry = false, AutoBlock = false, AutoCounter = false,
    AutoEvade = false, EvadeRange = 8,
    Instinct = false,
    AutoCombo = false,
    Hitbox = false, HitboxSize = 10,
    Desync = false, DesyncRange = 80,
    UnderEnemy = false, UnderDist = 6, UnderOnlyDuel = true,
    AutoFarm = false, AutoFarmMode = "Nearest", AutoFarmDepth = 6,
    AutoFarmBehind = true, AutoFarmInvis = true,
    -- Protection
    AntiFling = true, AntiVoid = true, AntiStun = true, StunSpeed = 31,
    AntiRagdoll = false, RagdollCancel = false,
    AntiComboEscape = false, AntiKnockback = true,
    -- Visual
    ESP = false, Camlock = false,
    HealthDisplay = false, MovesetDisplay = false,
    -- Executor
    ExecAura = true, ExecTrail = true,
    -- Techs
    OreoStart = 0.26, OreoWait = 0.46,
    KingDelay = 0.12, SupaDelay = 0.18,
    TechDelayMul = 1.0,
    LoopDashCount = 4, LoopDashDelay = 0.15,
    MicroDashDelay = 0.05, BackdashDelay = 0.06,
    -- Lunar
    AutoUppercutTech = false,
    NoDashCD = false,
    CounterESP = false,
    TouchFling = false,
    -- Misc
    AutoRejoin = false,
    ServerHop = false, ServerHopThreshold = 5,
}

-- ==================== CLASSES ====================
K.ClassOrder = {FREE = 1, PREMIUM = 2, VIP = 3, ADMIN = 4, EXECUTOR = 5}
K.ClassColors = {
    FREE = Color3.fromRGB(120, 120, 140),
    PREMIUM = Color3.fromRGB(180, 100, 255),
    VIP = Color3.fromRGB(255, 200, 50),
    ADMIN = Color3.fromRGB(255, 80, 80),
    EXECUTOR = Color3.fromRGB(0, 255, 200),
}
K.KEY_CLASS = nil
K.CLASS_KEYS = {
    ["Luffy777"] = "EXECUTOR",
    ["Luffy123"] = "ADMIN",
    ["KovakHUBpremium1979"] = "PREMIUM",
    ["ElHero"] = "FREE",
}
K.KEY_FILE = "KovakHUB_Key.txt"
K.CONFIG_FILE = "KovakHUB_Config.json"

function K.canUse(required)
    return (K.ClassOrder[K.KEY_CLASS] or 0) >= (K.ClassOrder[required] or 99)
end

function K.getClassColor()
    return K.ClassColors[K.KEY_CLASS] or Color3.fromRGB(80, 220, 255)
end

-- ==================== HELPERS MATEMÁTICOS ====================
function K.clamp(v, min, max)
    if v < min then return min end
    if v > max then return max end
    return v
end

function K.round(v, decimals)
    local mult = 10 ^ (decimals or 0)
    return math.floor(v * mult + 0.5) / mult
end

function K.lerp(a, b, t)
    return a + (b - a) * t
end

function K.lerpVec(a, b, t)
    return a:Lerp(b, t)
end

function K.distance(a, b)
    return (a - b).Magnitude
end

function K.normalizeSafe(v)
    if v.Magnitude < 0.001 then return Vector3.zero end
    return v.Unit
end

function K.getPing()
    local ok, ping = pcall(function()
        return K.LocalPlayer:GetNetworkPing() * 1000
    end)
    return ok and ping or 0
end

-- ==================== HELPERS DE PERSONAGEM ====================
function K.getRoot(char)
    if not char then return nil end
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

function K.isAlive(plr)
    if not plr or not plr.Character then return false end
    local h = plr.Character:FindFirstChild("Humanoid")
    return h and h.Health > 0
end

function K.getEnemiesInRange(range)
    local my = K.getHRP()
    if not my then return {} end
    local list = {}
    for _, p in ipairs(K.Services.Players:GetPlayers()) do
        if p ~= K.LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            local r = K.getRoot(p.Character)
            if h and r and h.Health > 0 and K.distance(my.Position, r.Position) <= range then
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
                local d = K.distance(my.Position, r.Position)
                if d < bestDist then
                    bestDist = d
                    best = {plr = p, char = p.Character, hum = h, hrp = r}
                end
            end
        end
    end
    return best
end

function K.getLowestHpEnemy(range)
    local list = K.getEnemiesInRange(range or 500)
    local best, bestHp = nil, math.huge
    for _, e in ipairs(list) do
        if e.hum.Health < bestHp then
            bestHp = e.hum.Health
            best = e
        end
    end
    return best
end

-- ==================== INPUT HELPERS ====================
function K.key(k, dur)
    pcall(function()
        K.Services.VirtualInputManager:SendKeyEvent(true, k, false, game)
        task.wait(dur or 0.03)
        K.Services.VirtualInputManager:SendKeyEvent(false, k, false, game)
    end)
end

function K.m1()
    pcall(function()
        K.Services.VirtualUser:CaptureController()
        K.Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
    end)
end

function K.holdM1(dur)
    pcall(function()
        K.Services.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(dur)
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

-- ==================== NOTIFICAÇÕES ====================
function K.notify(title, text, dur)
    pcall(function()
        K.Services.StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = dur or 3,
        })
    end)
end

function K.log(msg, level)
    local prefix = "[Kovak HUB]"
    if level == "warn" then
        warn(prefix .. " " .. msg)
    elseif level == "error" then
        warn(prefix .. " ERRO: " .. msg)
    else
        print(prefix .. " " .. msg)
    end
end

-- ==================== DASH REMOTE ====================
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

-- ==================== ANIMATION HOOKS ====================
K.UPPERCUT_ANIMS = {
    ["rbxassetid://10503381238"] = true,
    ["rbxassetid://13379003796"] = true,
}
K.LETHAL_ANIMS = {
    ["rbxassetid://13294471966"] = true,
    ["rbxassetid://10469630950"] = true,
}
K.DASH_ANIM = "rbxassetid://10479335397"

function K.hookAnimations(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    hum.AnimationPlayed:Connect(function(track)
        local id = track.Animation.AnimationId
        if K.UPPERCUT_ANIMS[id] then
            K.didUppercut = true
            task.delay(0.6, function() K.didUppercut = false end)
        end
        if K.LETHAL_ANIMS[id] then
            K.didLethal = true
            task.delay(0.5, function() K.didLethal = false end)
        end
    end)
end

function K.initAnimHook()
    if K.LocalPlayer.Character then K.hookAnimations(K.LocalPlayer.Character) end
    K.LocalPlayer.CharacterAdded:Connect(function(c)
        task.wait(1)
        K.hookAnimations(c)
    end)
end

-- ==================== CONFIG PERSISTENCE ====================
function K.saveConfig()
    local data = {}
    for k, v in pairs(K.CFG) do
        if type(v) ~= "function" and type(v) ~= "table" then
            data[k] = v
        end
    end
    local ok, json = pcall(function()
        return K.Services.HttpService:JSONEncode(data)
    end)
    if ok and writefile then
        pcall(function() writefile(K.CONFIG_FILE, json) end)
    end
end

function K.loadConfig()
    if not (readfile and isfile) then return end
    pcall(function()
        if isfile(K.CONFIG_FILE) then
            local json = readfile(K.CONFIG_FILE)
            local data = K.Services.HttpService:JSONDecode(json)
            for k, v in pairs(data) do
                if K.CFG[k] ~= nil then K.CFG[k] = v end
            end
        end
    end)
end

-- ==================== WAYPOINTS ====================
K.WAYPOINTS = {}

function K.saveWaypoint(name)
    local hrp = K.getHRP()
    if not hrp then return end
    K.WAYPOINTS[name] = hrp.CFrame
    K.notify("Waypoint", "Salvo: " .. name, 2)
end

function K.teleportWaypoint(name)
    local cf = K.WAYPOINTS[name]
    if not cf then return end
    local hrp = K.getHRP()
    if hrp then hrp.CFrame = cf end
end

-- ==================== INICIALIZAÇÃO ====================
K.loadConfig()
K.initAnimHook()

shared.Kovak = K
return K
