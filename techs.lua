-- Kovak HUB v14 - Techs

local K = shared.Kovak
if not K then return {} end
local S = {}
local running = false

local UPPERCUT_ANIMS = {
    ["rbxassetid://10503381238"] = true,
    ["rbxassetid://13379003796"] = true,
}

local LETHAL_ANIMS = {
    ["rbxassetid://13294471966"] = true,
    ["rbxassetid://10469630950"] = true,
}

local function guard(fn)
    if running then return end
    running = true
    fn()
    running = false
end

local function hookAnimations(char)
    local hum = char:WaitForChild("Humanoid")
    hum.AnimationPlayed:Connect(function(track)
        local animId = track.Animation.AnimationId
        if UPPERCUT_ANIMS[animId] then
            K.didUppercut = true
            task.delay(0.6, function() K.didUppercut = false end)
        end
        if LETHAL_ANIMS[animId] then
            K.didLethal = true
            task.delay(0.5, function() K.didLethal = false end)
        end
    end)
end

function S.initAnimHook()
    if K.LocalPlayer.Character then hookAnimations(K.LocalPlayer.Character) end
    K.LocalPlayer.CharacterAdded:Connect(function(c)
        task.wait(1)
        hookAnimations(c)
    end)
end

function S.Oreo()
    guard(function()
        for _ = 1, 3 do K.m1() K.techWait(K.CFG.OreoStart) end
        K.jump()
        K.techWait(0.05)
        K.m1()
        K.techWait(K.CFG.OreoWait)
        for _ = 1, 3 do K.fireQ() K.techWait(0.06) end
    end)
end

function S.King()
    guard(function()
        K.m1() K.techWait(K.CFG.KingDelay)
        K.m1() K.techWait(K.CFG.KingDelay)
        K.fireQ() K.techWait(0.08)
        K.m1() K.techWait(0.12)
    end)
end

function S.Supa()
    guard(function()
        K.m1() K.techWait(K.CFG.SupaDelay)
        K.m1() K.techWait(K.CFG.SupaDelay)
        K.fireQ() K.techWait(0.15)
        K.m1() K.techWait(0.15)
    end)
end

function S.LoopDash()
    guard(function()
        K.jump() K.techWait(0.05)
        K.m1() K.techWait(0.12)
        for _ = 1, K.CFG.LoopDashCount do K.fireQ() K.techWait(K.CFG.LoopDashDelay) end
    end)
end

function S.Micro()
    guard(function()
        K.dash("side") K.techWait(0.05)
        K.m1() K.techWait(0.08)
    end)
end

function S.Backdash()
    guard(function()
        K.dash("back") K.techWait(0.06)
        K.m1() K.techWait(0.1)
    end)
end

function S.Twisted()
    guard(function()
        for _ = 1, 4 do K.m1() K.techWait(0.12) end
        K.techWait(0.08)
        K.fireQ() K.techWait(0.1)
        K.m1() K.techWait(0.1)
    end)
end

function S.Uppercut()
    guard(function()
        K.jump() K.techWait(0.04)
        K.m1() K.techWait(0.1)
        for _ = 1, 3 do K.fireQ() K.techWait(0.12) end
    end)
end

function S.Kiba()
    guard(function()
        K.m1() K.techWait(0.1)
        K.m1() K.techWait(0.1)
        K.fireQ() K.techWait(0.1)
        K.m1() K.techWait(0.1)
    end)
end

function S.Humbled()
    guard(function()
        K.jump() K.techWait(0.05)
        K.m1() K.techWait(0.1)
        K.fireQ() K.techWait(0.1)
        K.m1() K.techWait(0.1)
    end)
end

function S.InstantLee()
    guard(function()
        K.m1() K.techWait(0.05)
        K.fireQ() K.techWait(0.05)
        K.m1() K.techWait(0.05)
    end)
end

function S.InstantLethal()
    guard(function()
        K.jump() K.techWait(0.03)
        K.m1() K.techWait(0.05)
        K.key(Enum.KeyCode.G) K.techWait(0.1)
    end)
end

function S.ShiftLockLoop()
    guard(function()
        K.key(Enum.KeyCode.LeftShift) K.techWait(0.05)
        for _ = 1, 4 do K.fireQ() K.techWait(0.08) end
    end)
end

function S.TrueM1Reset()
    guard(function()
        K.dash("side") K.techWait(0.05)
        K.m1() K.techWait(0.1)
        K.dash("side") K.techWait(0.05)
        K.m1() K.techWait(0.1)
    end)
end

task.spawn(function()
    task.wait(2)
    S.initAnimHook()
end)

return S
