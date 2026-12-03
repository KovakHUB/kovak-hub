-- Kovak HUB v13 - Combat

local K = shared.Kovak
if not K then return {} end
local S = {}

function S.startKillAura()
    if S.auraConn then S.auraConn:Disconnect() end
    S.auraConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.KillAura then return end
        local my = K.getHRP()
        if not my then return end
        local enemies = K.getEnemiesInRange(K.CFG.AuraRange)
        if #enemies == 0 then return end
        local t = enemies[1]
        my.CFrame = CFrame.new(t.hrp.Position + (t.hrp.Position - my.Position).Unit * 2, t.hrp.Position)
        task.wait(0.02)
        K.m1()
    end)
end

function S.startAutoParry()
    if S.parryConn then S.parryConn:Disconnect() end
    S.parryConn = K.Services.RunService.Heartbeat:Connect(function()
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
    if S.blockConn then S.blockConn:Disconnect() end
    S.blockConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoBlock then return end
        if K.closestEnemy(15) then
            pcall(function()
                K.Services.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            end)
        end
    end)
end

function S.startAutoCounter()
    if S.counterConn then S.counterConn:Disconnect() end
    S.counterConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCounter then return end
        if K.closestEnemy(10) then
            K.m1()
            task.wait(0.1)
        end
    end)
end

function S.startAutoEvade()
    if S.evadeConn then S.evadeConn:Disconnect() end
    S.evadeConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoEvade then return end
        for _, e in ipairs(K.getEnemiesInRange(8)) do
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

function S.startInstinct()
    if S.instinctConn then S.instinctConn:Disconnect() end
    S.instinctConn = K.Services.RunService.Heartbeat:Connect(function()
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
                            local perp = dir:Cross(Vector3.new(0,1,0)).Unit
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

function S.startAutoCombo()
    if S.comboConn then S.comboConn:Disconnect() end
    S.comboConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.AutoCombo then return end
        local my = K.getHRP()
        local e = K.closestEnemy(9)
        if not my or not e then return end
        my.CFrame = CFrame.new(e.hrp.Position - e.hrp.CFrame.LookVector * 3 + Vector3.new(0,2,0), e.hrp.Position)
        task.wait(0.04)
        for _ = 1, 3 do K.m1() task.wait(0.18) end
        K.holdM1(0.3)
        task.wait(0.2)
    end)
end

function S.toggleHitbox(on)
    if S.hitboxConn then S.hitboxConn:Disconnect() S.hitboxConn = nil end
    if not on then return end
    S.hitboxConn = K.Services.RunService.Heartbeat:Connect(function()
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

return S
