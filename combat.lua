-- Kovak HUB v15 - Combat
-- Sistema completo de combate com aimbot, kill aura, defesa automática,
-- instinto, combo, hitbox, desync, autofarm e priorização de alvos.

local K = shared.Kovak
if not K then return {} end
local S = {}

-- ==================== TARGETING ====================
local function getBestTarget(mode, range)
    if mode == "Lowest HP" then
        return K.getLowestHpEnemy(range)
    elseif mode == "Closest" then
        return K.closestEnemy(range)
    end
    return K.closestEnemy(range)
end

-- ==================== KILL AURA ====================
local auraConn = nil
function S.startKillAura()
    if auraConn then auraConn:Disconnect() end
    auraConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.KillAura then return end
        local my = K.getHRP()
        if not my then return end
        local enemies = K.getEnemiesInRange(K.CFG.AuraRange)
        if #enemies == 0 then return end
        local t = enemies[1]
        local targetPos = t.hrp.Position
        my.CFrame = CFrame.new(targetPos + (targetPos - my.Position).Unit * 2, targetPos)
        task.wait(0.02)
        K.m1()
    end)
end

function S.stopKillAura()
    if auraConn then auraConn:Disconnect() auraConn = nil end
end

-- ==================== AIMBOT ====================
local aimConn = nil
function S.startAimbot()
    if aimConn then aimConn:Disconnect() end
    aimConn = K.Services.RunService.RenderStepped:Connect(function()
        if not K.CFG.Aimbot then return end
        local cam = K.Services.Workspace.CurrentCamera
        if not cam then return end
        local target = getBestTarget(K.CFG.AimbotMode, K.CFG.AimbotFOV or 360)
        if target then
            cam.CFrame = CFrame.new(cam.CFrame.Position, target.hrp.Position)
        end
    end)
end

function S.stopAimbot()
    if aimConn then aimConn:Disconnect() aimConn = nil end
end

-- ==================== AUTO PARRY / BLOCK / COUNTER ====================
local parryConn = nil
local blockConn = nil
local counterConn = nil

function S.startAutoParry()
    if parryConn then parryConn:Disconnect() end
    parryConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoParry then return end
        for _, e in ipairs(K.getEnemiesInRange(12)) do
            local animator = e.char:FindFirstChild("Animator")
            if animator then
                for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                    local n = tr.Animation.Name:lower()
                    if n:find("punch") or n:find("m1") or n:find("attack") then
                        K.key(Enum.KeyCode.F)
                        task.wait(0.05)
                        break
                    end
                end
            end
        end
    end)
end

function S.startAutoBlock()
    if blockConn then blockConn:Disconnect() end
    blockConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoBlock then return end
        if K.closestEnemy(15) then
            pcall(function()
                K.Services.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            end)
        end
    end)
end

function S.startAutoCounter()
    if counterConn then counterConn:Disconnect() end
    counterConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCounter then return end
        if K.closestEnemy(10) then
            K.m1()
            task.wait(0.1)
        end
    end)
end

function S.stopAutoParry()
    if parryConn then parryConn:Disconnect() parryConn = nil end
end

function S.stopAutoBlock()
    if blockConn then blockConn:Disconnect() blockConn = nil end
end

function S.stopAutoCounter()
    if counterConn then counterConn:Disconnect() counterConn = nil end
end

-- ==================== AUTO EVADE ====================
local evadeConn = nil
function S.startAutoEvade()
    if evadeConn then evadeConn:Disconnect() end
    evadeConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoEvade then return end
        for _, e in ipairs(K.getEnemiesInRange(K.CFG.EvadeRange or 8)) do
            local animator = e.char:FindFirstChild("Animator")
            if animator then
                for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                    local n = tr.Animation.Name:lower()
                    if n:find("punch") or n:find("m1") or n:find("attack") then
                        K.key(Enum.KeyCode.Q)
                        task.wait(0.15)
                        break
                    end
                end
            end
        end
    end)
end

function S.stopAutoEvade()
    if evadeConn then evadeConn:Disconnect() evadeConn = nil end
end

-- ==================== INSTINTO SUPERIOR ====================
local instinctConn = nil
function S.startInstinct()
    if instinctConn then instinctConn:Disconnect() end
    instinctConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Instinct then return end
        for _, e in ipairs(K.getEnemiesInRange(20)) do
            local animator = e.char:FindFirstChild("Animator")
            if animator then
                for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                    local n = tr.Animation.Name:lower()
                    if n:find("punch") or n:find("m1") or n:find("attack") or n:find("ultimate") then
                        local my = K.getHRP()
                        if my then
                            local dir = (my.Position - e.hrp.Position).Unit
                            local perp = dir:Cross(Vector3.new(0, 1, 0)).Unit
                            my.CFrame = my.CFrame + perp * 8
                            K.key(Enum.KeyCode.Q)
                            task.wait(0.08)
                        end
                        break
                    end
                end
            end
        end
    end)
end

function S.stopInstinct()
    if instinctConn then instinctConn:Disconnect() instinctConn = nil end
end

-- ==================== AUTO COMBO ====================
local comboConn = nil
function S.startAutoCombo()
    if comboConn then comboConn:Disconnect() end
    comboConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCombo then return end
        local my = K.getHRP()
        local e = K.closestEnemy(9)
        if not my or not e then return end
        my.CFrame = CFrame.new(e.hrp.Position - e.hrp.CFrame.LookVector * 3 + Vector3.new(0, 2, 0), e.hrp.Position)
        task.wait(0.04)
        for _ = 1, 3 do K.m1() task.wait(0.18) end
        K.holdM1(0.3)
        task.wait(0.2)
    end)
end

function S.stopAutoCombo()
    if comboConn then comboConn:Disconnect() comboConn = nil end
end

-- ==================== HITBOX EXPANDER ====================
local hitboxConn = nil
function S.toggleHitbox(on)
    if hitboxConn then hitboxConn:Disconnect() hitboxConn = nil end
    if not on then return end
    hitboxConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Hitbox then return end
        for _, e in ipairs(K.getEnemiesInRange(500)) do
            for _, p in ipairs(e.char:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.Size = Vector3.new(K.CFG.HitboxSize, K.CFG.HitboxSize, K.CFG.HitboxSize)
                    p.Transparency = 0.4
                    p.CanCollide = false
                end
            end
        end
    end)
end

-- ==================== DESYNC ====================
local desyncConn = nil
function S.toggleDesync(on)
    if desyncConn then desyncConn:Disconnect() desyncConn = nil end
    if not on then
        local c = K.LocalPlayer.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.Transparency = 0
                    p.CanCollide = true
                end
            end
        end
        return
    end
    desyncConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Desync then return end
        local c = K.LocalPlayer.Character
        if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Transparency = 1
                p.CanCollide = false
            end
        end
    end)
end

-- ==================== UNDER ENEMY ====================
local underBP = nil
local underConn = nil
function S.startUnderEnemy()
    if underBP then underBP:Destroy() end
    if underConn then underConn:Disconnect() end
    local my = K.getHRP()
    if not my then return end
    underBP = Instance.new("BodyPosition")
    underBP.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    underBP.D = 900
    underBP.P = 15000
    underBP.Parent = my
    underConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.UnderEnemy then
            if underBP then underBP:Destroy() underBP = nil end
            if underConn then underConn:Disconnect() underConn = nil end
            return
        end
        local e = K.closestEnemy(70)
        if not e then return end
        local base = e.hrp.Position
        if K.CFG.UnderBehind then base = base - e.hrp.CFrame.LookVector * 3 end
        underBP.Position = Vector3.new(base.X, base.Y - K.CFG.UnderDist, base.Z)
    end)
end

function S.stopUnderEnemy()
    if underBP then underBP:Destroy() underBP = nil end
    if underConn then underConn:Disconnect() underConn = nil end
end

-- ==================== AUTO FARM ====================
local farmConn = nil
function S.startAutoFarm()
    if farmConn then farmConn:Disconnect() end
    farmConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoFarm then return end
        local my = K.getHRP()
        if not my then return end
        local target
        if K.CFG.AutoFarmMode == "Lowest HP" then
            target = K.getLowestHpEnemy(100)
        else
            target = K.closestEnemy(100)
        end
        if not target then return end
        local base = target.hrp.Position
        if K.CFG.AutoFarmBehind then base = base - target.hrp.CFrame.LookVector * 3 end
        my.CFrame = CFrame.new(Vector3.new(base.X, base.Y - K.CFG.AutoFarmDepth, base.Z), base)
        if K.CFG.AutoFarmInvis then
            for _, p in ipairs(K.LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") then p.Transparency = 1 end
            end
        end
        task.wait(0.05)
        K.m1()
    end)
end

function S.stopAutoFarm()
    if farmConn then farmConn:Disconnect() farmConn = nil end
end

-- ==================== AUTO KILL ====================
local autoKillConn = nil
function S.startAutoKill()
    if autoKillConn then autoKillConn:Disconnect() end
    autoKillConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoKill then return end
        local my = K.getHRP()
        if not my then return end
        local target = K.closestEnemy(K.CFG.AutoKillRange)
        if target then
            my.CFrame = CFrame.new(target.hrp.Position + Vector3.new(0, 2, 0), target.hrp.Position)
            task.wait(0.05)
            K.m1()
            task.wait(0.15)
        end
    end)
end

function S.stopAutoKill()
    if autoKillConn then autoKillConn:Disconnect() autoKillConn = nil end
end

return S
