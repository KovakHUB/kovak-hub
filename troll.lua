-- Kovak HUB v13 - Troll

local K = shared.Kovak
if not K then return {} end
local S = {}

function S.explodePlayer(target)
    if not K.canUse("PREMIUM") then
        K.notify("Kovak HUB", "Sem permissão", 3)
        return
    end
    local char = target.Character
    if not char then return end
    local hrp = K.getRoot(char)
    local hum = char:FindFirstChild("Humanoid")
    if hrp and hum then
        hum.Health = 0
        hrp.AssemblyLinearVelocity = Vector3.new(0, 5000, 0)
        hrp.AssemblyAngularVelocity = Vector3.new(5000, 5000, 5000)
    end
end

function S.killPlayer(target)
    if not K.canUse("PREMIUM") then return end
    local hum = target.Character and target.Character:FindFirstChild("Humanoid")
    if hum then hum.Health = 0 end
end

function S.jumpscarePlayer(target)
    if not K.canUse("PREMIUM") then return end
    local char = target.Character
    if not char then return end
    local hrp = K.getRoot(char)
    if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0, 800, 0, 800)
    bb.StudsOffset = Vector3.new(0, 5, 0)
    bb.AlwaysOnTop = true
    bb.Parent = hrp
    local img = Instance.new("ImageLabel")
    img.Size = UDim2.new(1, 0, 1, 0)
    img.BackgroundTransparency = 1
    img.Image = "rbxassetid://114892148816182"
    img.Parent = bb
    task.delay(2, function() bb:Destroy() end)
end

function S.bringPlayer(target)
    if not K.canUse("PREMIUM") then return end
    local my = K.getHRP()
    local targetHRP = target.Character and K.getRoot(target.Character)
    if my and targetHRP then
        targetHRP.CFrame = my.CFrame + Vector3.new(0, 3, 0)
    end
end

function S.trashcanPlayer(target)
    if not K.canUse("ADMIN") then return end
    local char = target.Character
    if not char then return end
    local hrp = K.getRoot(char)
    local hum = char:FindFirstChild("Humanoid")
    if hrp and hum then
        hrp.CFrame = CFrame.new(0, 500, 0)
        hum.WalkSpeed = 0
        hum.JumpPower = 0
        local bp = Instance.new("BodyPosition")
        bp.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bp.Position = Vector3.new(0, 500, 0)
        bp.Parent = hrp
        task.delay(5, function()
            bp:Destroy()
            if hum then hum.WalkSpeed = 16 hum.JumpPower = 50 end
        end)
    end
end

return S
