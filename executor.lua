-- Kovak HUB v14 - Executor

local K = shared.Kovak
if not K then return {} end
local S = {}

local EXEC_WALK_ID = "rbxassetid://656117400"
local EXEC_FLY_ID = "rbxassetid://616006778"

local function playAnim(id, priority)
    local c = K.LocalPlayer.Character
    if not c then return end
    local h = c:FindFirstChild("Humanoid")
    if not h then return end
    local animator = h:FindFirstChildOfClass("Animator") or Instance.new("Animator", h)
    local anim = Instance.new("Animation")
    anim.AnimationId = id
    local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
    if ok and track then
        track.Priority = priority or Enum.AnimationPriority.Movement
        track.Looped = true
        pcall(function() track:Play() end)
        return track
    end
end

function S.startExecutorAnims()
    if not K.canUse("EXECUTOR") then return end
    S.walkTrack = playAnim(EXEC_WALK_ID, Enum.AnimationPriority.Movement)
    S.flyConn = K.Services.RunService.Heartbeat:Connect(function()
        if not K.CFG.Fly then
            if S.flyTrack then S.flyTrack:Stop() S.flyTrack = nil end
            return
        end
        local h = K.getHum()
        if h and h.MoveDirection.Magnitude > 0.5 then
            if not S.flyTrack or not S.flyTrack.IsPlaying then
                S.flyTrack = playAnim(EXEC_FLY_ID, Enum.AnimationPriority.Action)
            end
        else
            if S.flyTrack and S.flyTrack.IsPlaying then
                S.flyTrack:Stop()
                S.flyTrack = nil
            end
        end
    end)
    if K.CFG.ExecAura then
        local c = K.LocalPlayer.Character
        if c then
            local hl = Instance.new("Highlight")
            hl.FillColor = K.ClassColors.EXECUTOR
            hl.FillTransparency = 0.5
            hl.OutlineColor = Color3.new(1, 1, 1)
            hl.OutlineTransparency = 0.2
            hl.Parent = c
            S.execHL = hl
        end
    end
    if K.CFG.ExecTrail then
        local my = K.getHRP()
        if my then
            local att = Instance.new("Attachment")
            att.Parent = my
            S.execTrailAtt = att
            local tr = Instance.new("Trail")
            tr.Attachment0 = att
            tr.Attachment1 = att
            tr.Color = ColorSequence.new(K.ClassColors.EXECUTOR)
            tr.Lifetime = 0.5
            tr.Parent = my
        end
    end
end

function S.startRealInvis(on)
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
        if S.invisHL then S.invisHL:Destroy() S.invisHL = nil end
        if S.invisConn then S.invisConn:Disconnect() S.invisConn = nil end
        return
    end
    S.invisConn = K.Services.RunService.Heartbeat:Connect(function()
        local c = K.LocalPlayer.Character
        if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Transparency = 1
                p.CanCollide = false
                p.CanQuery = false
                p.CanTouch = false
            end
        end
        if not S.invisHL then
            S.invisHL = Instance.new("Highlight")
            S.invisHL.Name = "KovakInvis"
            S.invisHL.FillTransparency = 1
            S.invisHL.OutlineTransparency = 1
            S.invisHL.Parent = c
        end
        local h = K.getHum()
        if h then h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
    end)
end

return S
