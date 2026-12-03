-- Kovak HUB v14 - Movement

local K = shared.Kovak
if not K then return {} end
local S = {}

function S.applySpeed()
    if S.speedConn then S.speedConn:Disconnect() end
    if not K.CFG.SpeedOn then
        local h = K.getHum()
        if h then h.WalkSpeed = 16 end
        return
    end
    S.speedConn = K.Services.RunService.Heartbeat:Connect(function()
        local h = K.getHum()
        if not h or not K.CFG.SpeedOn then return end
        if math.abs(h.WalkSpeed - K.CFG.Speed) > 0.5 then
            h.WalkSpeed = K.CFG.Speed
        end
    end)
end

function S.toggleInfJump(on)
    if S.ijConn then S.ijConn:Disconnect() S.ijConn = nil end
    if not on then return end
    S.ijConn = K.Services.UIS.JumpRequest:Connect(function()
        local h = K.getHum()
        if h and K.CFG.InfJump then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

function S.startFly()
    local my = K.getHRP()
    if not my then return end
    S.flyVel = Vector3.zero
    S.flyBV = Instance.new("BodyVelocity")
    S.flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    S.flyBV.Velocity = Vector3.zero
    S.flyBV.Parent = my
    S.flyBG = Instance.new("BodyGyro")
    S.flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    S.flyBG.P = 2000
    S.flyBG.D = 100
    S.flyBG.Parent = my
    S.flyConn = K.Services.RunService.RenderStepped:Connect(function()
        if not K.CFG.Fly then return end
        local h = K.getHRP()
        if not h then return end
        local cam = K.Services.Workspace.CurrentCamera
        local hm = K.getHum()
        if not cam or not hm then return end
        local tv = Vector3.zero
        if hm.MoveDirection.Magnitude > 0.08 then
            local cl = cam.CFrame:VectorToObjectSpace(hm.MoveDirection)
            local fw = -cl.Z
            local st = cl.X
            if math.abs(fw) > 0.05 or math.abs(st) > 0.05 then
                tv = (cam.CFrame.LookVector * fw + cam.CFrame.RightVector * st).Unit * K.CFG.FlySpeed * math.min(hm.MoveDirection.Magnitude, 1)
            end
        end
        if not K.Services.UIS.TouchEnabled then
            if K.Services.UIS:IsKeyDown(Enum.KeyCode.Space) then
                tv += Vector3.new(0, K.CFG.FlySpeed, 0)
            end
            if K.Services.UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                tv -= Vector3.new(0, K.CFG.FlySpeed, 0)
            end
        end
        if tv.Magnitude < 0.5 then tv = Vector3.zero end
        S.flyVel = S.flyVel:Lerp(tv, K.CFG.FlySmooth)
        if S.flyVel.Magnitude < 0.1 then S.flyVel = Vector3.zero end
        S.flyBV.Velocity = S.flyVel
        S.flyBG.CFrame = CFrame.new(h.Position, h.Position + Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z))
    end)
end

function S.stopFly()
    if S.flyBV then S.flyBV:Destroy() S.flyBV = nil end
    if S.flyBG then S.flyBG:Destroy() S.flyBG = nil end
    if S.flyConn then S.flyConn:Disconnect() S.flyConn = nil end
    S.flyVel = Vector3.zero
end

function S.toggleNoclip(on)
    if S.noclipConn then S.noclipConn:Disconnect() S.noclipConn = nil end
    if not on then return end
    S.noclipConn = K.Services.RunService.Stepped:Connect(function()
        if not K.CFG.Noclip then return end
        local c = K.LocalPlayer.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end

local SECRET_LOCATIONS = {
    ["Black Box (Death Counter / Atomic Slash)"] = Vector3.new(500, 100, 0),
    ["Destructive Cyborg Arms (East Void)"] = Vector3.new(800, 50, 0),
    ["Mountain Opening (North Boundary)"] = Vector3.new(0, 300, -800),
    ["Under Map (Tunnels)"] = Vector3.new(0, -100, 0),
}

function S.tpSecret(name)
    local pos = SECRET_LOCATIONS[name]
    if pos then
        local my = K.getHRP()
        if my then
            my.CFrame = CFrame.new(pos)
            K.notify("Kovak HUB", "TP: " .. name, 2)
        end
    end
end

return S
