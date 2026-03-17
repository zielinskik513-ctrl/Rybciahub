-- ZXN HUB GUI v2 - ENHANCED with Full Ragdoll Recovery (Left/Right/Custom)
-- Auto Grab from ZXN DUELS v3 | Fixed Save/Load (0 cooldown on load)
-- ZMIANY: pole tekstowe obok kazdego suwaka, wieksza czcionka predkosci nad glowa, pelny save config
-- DELTA/MOBILE COMPATIBLE: usunieto getconnections, getgenv, writefile/readfile (niekompatybilne z Delta)
-- COMBAT: usunieto suwak speed pod Auto Left

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("ZXN_HUB_GUI") then
    PlayerGui:FindFirstChild("ZXN_HUB_GUI"):Destroy()
end
if PlayerGui:FindFirstChild("XznNotif") then
    PlayerGui:FindFirstChild("XznNotif"):Destroy()
end

-- LOADING SCREEN
local _loadDone = false

do
    local lg = Instance.new("ScreenGui")
    lg.Name = "ZXN_Load"
    lg.ResetOnSpawn = false
    lg.IgnoreGuiInset = true
    lg.DisplayOrder = 9999
    lg.Parent = PlayerGui

    local bg = Instance.new("Frame", lg)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(4, 1, 1)
    bg.BorderSizePixel = 0
    local bgG = Instance.new("UIGradient", bg)
    bgG.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 3, 3)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 1, 1))
    })
    bgG.Rotation = 130

    local card = Instance.new("Frame", bg)
    card.Size = UDim2.new(0, 300, 0, 130)
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.5, 0)
    card.BackgroundColor3 = Color3.fromRGB(8, 2, 2)
    card.BackgroundTransparency = 0.15
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
    local cs = Instance.new("UIStroke", card)
    cs.Color = Color3.fromRGB(180, 20, 20)
    cs.Thickness = 1.5

    local tl = Instance.new("TextLabel", card)
    tl.Size = UDim2.new(1, 0, 0, 52)
    tl.Position = UDim2.new(0, 0, 0, 10)
    tl.BackgroundTransparency = 1
    tl.Text = "ZXN HUB"
    tl.TextColor3 = Color3.fromRGB(220, 30, 30)
    tl.Font = Enum.Font.Bangers
    tl.TextSize = 48
    tl.TextTransparency = 1
    tl.TextXAlignment = Enum.TextXAlignment.Center

    local sl = Instance.new("TextLabel", card)
    sl.Size = UDim2.new(1, 0, 0, 14)
    sl.Position = UDim2.new(0, 0, 0, 60)
    sl.BackgroundTransparency = 1
    sl.Text = "v2 | Enhanced | Delta Compatible"
    sl.TextColor3 = Color3.fromRGB(100, 30, 30)
    sl.Font = Enum.Font.GothamBold
    sl.TextSize = 11
    sl.TextTransparency = 1
    sl.TextXAlignment = Enum.TextXAlignment.Center

    local tr = Instance.new("Frame", card)
    tr.Size = UDim2.new(1, -30, 0, 4)
    tr.Position = UDim2.new(0, 15, 0, 86)
    tr.BackgroundColor3 = Color3.fromRGB(20, 6, 6)
    tr.BorderSizePixel = 0
    Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)

    local bf = Instance.new("Frame", tr)
    bf.Size = UDim2.new(0, 0, 1, 0)
    bf.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    bf.BorderSizePixel = 0
    Instance.new("UICorner", bf).CornerRadius = UDim.new(1, 0)
    local bfG = Instance.new("UIGradient", bf)
    bfG.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 15, 15)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 70))
    })

    local stl = Instance.new("TextLabel", card)
    stl.Size = UDim2.new(1, 0, 0, 14)
    stl.Position = UDim2.new(0, 0, 0, 96)
    stl.BackgroundTransparency = 1
    stl.Text = "Inicjalizacja..."
    stl.TextColor3 = Color3.fromRGB(120, 40, 40)
    stl.Font = Enum.Font.GothamBold
    stl.TextSize = 10
    stl.TextTransparency = 1
    stl.TextXAlignment = Enum.TextXAlignment.Center

    task.spawn(function()
        local ti = TweenInfo.new
        TweenService:Create(tl, ti(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
        task.wait(0.35)
        TweenService:Create(sl, ti(0.3), { TextTransparency = 0 }):Play()
        TweenService:Create(stl, ti(0.3), { TextTransparency = 0 }):Play()
        task.wait(0.2)
        local steps = {
            { t = "Ladowanie uslug...", p = 0.20 },
            { t = "Inicjalizacja funkcji...", p = 0.50 },
            { t = "Budowanie GUI...", p = 0.80 },
            { t = "Finalizacja...", p = 1.00 },
        }
        for _, s in ipairs(steps) do
            stl.Text = s.t
            TweenService:Create(bf, ti(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(s.p, 0, 1, 0) }):Play()
            task.wait(0.42)
        end
        task.wait(0.25)
        _loadDone = true
        TweenService:Create(bg, ti(0.5), { BackgroundTransparency = 1 }):Play()
        TweenService:Create(tl, ti(0.4), { TextTransparency = 1 }):Play()
        TweenService:Create(sl, ti(0.4), { TextTransparency = 1 }):Play()
        TweenService:Create(stl, ti(0.4), { TextTransparency = 1 }):Play()
        TweenService:Create(card, ti(0.4), { BackgroundTransparency = 1 }):Play()
        task.wait(0.5)
        lg:Destroy()
    end)
end

-- ZMIENNE
local AnimalsData = nil
pcall(function()
    AnimalsData = require(ReplicatedStorage:WaitForChild("Datas", 5):WaitForChild("Animals", 5))
end)

local BoostSpeed = 60
local StealingSpeedValue = 29
local SpinSpeed = 15
local FLOAT_HEIGHT = 8
local fovValue = 78
local BAT_RANGE = 5

local autoCarryActive = false
local wasCarrying = false
local autoBatToggled = false
local hittingCooldown = false
local spaceHeld = false

-- AUTO STEAL
local AUTO_STEAL_NEAREST = false
local AUTO_STEAL_RADIUS = 7
local allAnimalsCache = {}
local PromptMemoryCache = {}
local InternalStealCache = {}
local LastTargetUID = nil
local IsStealing = false
local stealConnection = nil

-- Circle visualizer
local CIRCLE_PARTS = 64
local circleParts = {}
local CIRCLE_COLOR = Color3.fromRGB(200, 30, 30)
local circleConn = nil

-- Steal progress bar refs
local stealBarGui = nil
local stealBarFill = nil

-- ESP refs
local espHighlights = {}
local espConnections = {}

local patrolMode = "none"
local currentWaypoint = 1
local waitingForCountdownLeft = false
local waitingForCountdownRight = false
local AUTO_START_DELAY = 0.7

-- Ragdoll Recovery
local RR = {
    enabled = false,
    savedPoint = nil,
    lastRagdoll = 0,
    cooldown = 1.5,
    wasRagdoll = false
}
local RR_POINT_LEFT = Vector3.new(-475.92, -6.86, 99.66)
local RR_POINT_RIGHT = Vector3.new(-474.52, -7.00, 24.39)
local RR_side = "left"
RR.savedPoint = RR_POINT_LEFT

local Values = { GalaxyGravityPercent = 70, HOP_POWER = 35, HOP_COOLDOWN = 0.08, DEFAULT_GRAVITY = 196.2 }
local galaxyVectorForce = nil
local galaxyAttachment = nil
local galaxyEnabled = false
local hopsEnabled = false
local lastHopTime = 0
local originalJumpPower = 50

local originalTransparency = {}
local savedAnimations = {}
local spinBAV = nil
local xrayEnabled = false
local originalSkybox = nil
local shinyGraphicsSky = nil
local shinyConn = nil
local shinyPlanets = {}
local shinyBloom = nil
local shinyCC = nil
local originalAmbient, originalOutdoor

local overheadBillboard = nil

local Enabled = {
    SpeedBoost = false, StealSpeed = false, AutoCarry = true,
    LowGravity = false, Spinbot = false,
    InfiniteJump = false, AntiRagdoll = true, Unwalk = false, Float = false,
    AutoLeft = false, AutoRight = false, AutoBat = false, BatAimbot = false,
    Fullbright = false, GreenSky = false, XRay = false, Optimizer = false,
    FOVToggle = false, PlayerESP = false, AutoSteal = false,
    Galaxy = false, SpinBot = false, ShinyGraphics = false, RagdollRecovery = false,
}

local binds = {
    SpeedBoost = nil, StealSpeed = nil, AutoCarry = nil,
    LowGravity = Enum.KeyCode.M, Spinbot = nil,
    InfiniteJump = nil, AntiRagdoll = nil,
    Unwalk = nil, Float = Enum.KeyCode.F,
    AutoLeft = Enum.KeyCode.Z, AutoRight = Enum.KeyCode.C,
    AutoBat = Enum.KeyCode.Q, BatAimbot = nil,
    Fullbright = nil, GreenSky = nil, XRay = nil,
    Optimizer = nil, FOVToggle = nil, PlayerESP = nil, AutoSteal = nil,
    RagdollRecovery = nil,
}

local featureSetters = {}
local waitingBind = nil
local Connections = {}
local h, hrp
local updateRRUI = nil

local rightWaypoints = {
    Vector3.new(-473.04, -6.99, 29.71), Vector3.new(-483.57, -5.10, 18.74),
    Vector3.new(-475.00, -6.99, 26.43), Vector3.new(-474.67, -6.94, 105.48),
}
local leftWaypoints = {
    Vector3.new(-472.49, -7.00, 90.62), Vector3.new(-484.62, -5.10, 100.37),
    Vector3.new(-475.08, -7.00, 93.29), Vector3.new(-474.22, -6.96, 16.18),
}

-- NOTIFY
local notifGui = Instance.new("ScreenGui")
notifGui.Name = "XznNotif"
notifGui.ResetOnSpawn = false
notifGui.IgnoreGuiInset = true
notifGui.Parent = PlayerGui

local nf = Instance.new("Frame", notifGui)
nf.Size = UDim2.new(0, 255, 0, 48)
nf.Position = UDim2.new(1, -268, 1, -64)
nf.BackgroundColor3 = Color3.fromRGB(8, 2, 2)
nf.BackgroundTransparency = 1
nf.BorderSizePixel = 0
nf.Visible = false
Instance.new("UICorner", nf).CornerRadius = UDim.new(0, 7)
local nfS = Instance.new("UIStroke", nf)
nfS.Color = Color3.fromRGB(200, 30, 30)
nfS.Thickness = 1.2
local nt = Instance.new("TextLabel", nf)
nt.Size = UDim2.new(1, -10, 1, -8)
nt.Position = UDim2.new(0, 5, 0, 4)
nt.BackgroundTransparency = 1
nt.TextColor3 = Color3.fromRGB(255, 235, 235)
nt.Font = Enum.Font.GothamBold
nt.TextSize = 12
nt.TextWrapped = true
nt.TextXAlignment = Enum.TextXAlignment.Left
nt.TextYAlignment = Enum.TextYAlignment.Center

local function notify(msg, dur, col)
    dur = dur or 2
    col = col or Color3.fromRGB(200, 30, 30)
    nfS.Color = col
    nt.Text = msg
    nf.Visible = true
    TweenService:Create(nf, TweenInfo.new(0.2), { BackgroundTransparency = 0.12 }):Play()
    task.delay(dur, function()
        TweenService:Create(nf, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
        task.delay(0.3, function() nf.Visible = false end)
    end)
end

-- HELPERS
local function getHRP()
    local c = LocalPlayer.Character
    return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso"))
end

local function isMyBase(n)
    local ps = workspace:FindFirstChild("Plots")
    if not ps then return false end
    local pl = ps:FindFirstChild(n)
    if not pl then return false end
    local sg = pl:FindFirstChild("PlotSign")
    if not sg then return false end
    local yb = sg:FindFirstChild("YourBase")
    return yb and yb:IsA("BillboardGui") and yb.Enabled or false
end

local function isCarrying()
    if LocalPlayer:GetAttribute("Stealing") then return true end
    local c = LocalPlayer.Character
    if not c then return false end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") and not t.Name:lower():find("bat") and not t.Name:lower():find("slap") then
            return true
        end
    end
    return false
end

local function isCountdownNum(txt)
    local n = tonumber(txt)
    return (n and n >= 1 and n <= 5), n
end

local function getDuelSpeed()
    return currentWaypoint >= 3 and StealingSpeedValue or BoostSpeed
end

local function getCurWP()
    if patrolMode == "right" then return rightWaypoints
    elseif patrolMode == "left" then return leftWaypoints end
    return {}
end

local function shortKey(kc)
    if not kc then return "--" end
    local n = kc.Name
    return #n <= 4 and n or n:sub(1, 4)
end

local function syncPatrolToggles()
    Enabled.AutoLeft = false
    Enabled.AutoRight = false
    if featureSetters.AutoLeft then featureSetters.AutoLeft(false, true) end
    if featureSetters.AutoRight then featureSetters.AutoRight(false, true) end
end

-- OVERHEAD SPEED LABEL
local function createOverheadLabel(char)
    if overheadBillboard then pcall(function() overheadBillboard:Destroy() end) end
    overheadBillboard = nil
    local head = char:WaitForChild("Head", 5)
    if not head then return end

    local bb = Instance.new("BillboardGui")
    bb.Name = "ZXN_SpeedBB"
    bb.Size = UDim2.new(0, 120, 0, 30)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = false
    bb.ResetOnSpawn = false
    bb.LightInfluence = 0
    bb.Parent = head
    overheadBillboard = bb

    local lbl = Instance.new("TextLabel", bb)
    lbl.Name = "SpeedVal"
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "0 u/s"
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 18
    lbl.TextStrokeTransparency = 0.1
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.ZIndex = 2
end

local function updateOverheadSpeed()
    if not overheadBillboard or not overheadBillboard.Parent then return end
    local root = getHRP()
    if not root then return end
    local spd = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z).Magnitude
    local lbl = overheadBillboard:FindFirstChild("SpeedVal")
    if not lbl then return end
    lbl.Text = string.format("%.1f u/s", spd)
    if autoCarryActive then
        lbl.TextColor3 = Color3.fromRGB(255, 200, 60)
    elseif spd > BoostSpeed * 0.9 then
        lbl.TextColor3 = Color3.fromRGB(80, 255, 100)
    else
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end

RunService.Heartbeat:Connect(updateOverheadSpeed)

-- AUTO CARRY
RunService.Heartbeat:Connect(function()
    local c = isCarrying()
    if c and not wasCarrying then
        autoCarryActive = true
        wasCarrying = true
    elseif not c and wasCarrying then
        autoCarryActive = false
        wasCarrying = false
    end
end)

-- SPEED BOOST
RunService.Heartbeat:Connect(function()
    if patrolMode ~= "none" then return end
    local c = LocalPlayer.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.MoveDirection.Magnitude < 0.1 then return end

    local carrying = autoCarryActive and Enabled.AutoCarry

    if carrying and (Enabled.StealSpeed or Enabled.AutoCarry) then
        root.AssemblyLinearVelocity = Vector3.new(
            hum.MoveDirection.X * StealingSpeedValue,
            root.AssemblyLinearVelocity.Y,
            hum.MoveDirection.Z * StealingSpeedValue
        )
    elseif not carrying and Enabled.SpeedBoost then
        root.AssemblyLinearVelocity = Vector3.new(
            hum.MoveDirection.X * BoostSpeed,
            root.AssemblyLinearVelocity.Y,
            hum.MoveDirection.Z * BoostSpeed
        )
    end
end)

-- HEARTBEAT - FLOAT + PATROL
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local vel = root.AssemblyLinearVelocity

    if Enabled.Float then
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Blacklist
        rp.FilterDescendantsInstances = { char }
        local res = workspace:Raycast(root.Position, Vector3.new(0, -50, 0), rp)
        if res then
            local diff = res.Position.Y + FLOAT_HEIGHT - root.Position.Y
            root.AssemblyLinearVelocity = Vector3.new(vel.X, math.abs(diff) > 0.3 and diff * 15 or 0, vel.Z)
        end
    end

    if patrolMode ~= "none" then
        local wp = getCurWP()
        local tp = wp[currentWaypoint]
        local cXZ = Vector3.new(root.Position.X, 0, root.Position.Z)
        local tXZ = Vector3.new(tp.X, 0, tp.Z)
        local dist = (tXZ - cXZ).Magnitude
        if dist > 3 then
            local dir = (tXZ - cXZ).Unit
            local spd = getDuelSpeed()
            root.AssemblyLinearVelocity = Vector3.new(dir.X * spd, vel.Y, dir.Z * spd)
        else
            if currentWaypoint == #wp then
                patrolMode = "none"
                currentWaypoint = 1
                waitingForCountdownLeft = false
                waitingForCountdownRight = false
                root.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0)
                syncPatrolToggles()
            else
                currentWaypoint = currentWaypoint + 1
            end
        end
    end
end)

-- Lagback
local lastPos, lastTime = nil, 0
RunService.Heartbeat:Connect(function()
    local r = getHRP()
    if not r then return end
    local now = tick()
    if lastPos and now - lastTime < 0.1 then
        if (r.Position - lastPos).Magnitude > 100 then
            notify(" Lagback!", 2, Color3.fromRGB(255, 110, 0))
        end
    end
    lastPos = r.Position
    lastTime = now
end)

-- ANTI RAGDOLL
local function startAntiRagdoll()
    if Connections.antiRagdoll then return end
    Connections.antiRagdoll = RunService.Heartbeat:Connect(function()
        if not Enabled.AntiRagdoll then return end
        local c = LocalPlayer.Character
        if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
            hum:ChangeState(Enum.HumanoidStateType.Running)
            workspace.CurrentCamera.CameraSubject = hum
            pcall(function()
                local PM = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
                if PM then require(PM:FindFirstChild("ControlModule")):Enable() end
            end)
            local root = c:FindFirstChild("HumanoidRootPart")
            if root then
                root.Velocity = Vector3.zero
                root.RotVelocity = Vector3.zero
            end
        end
        for _, obj in ipairs(c:GetDescendants()) do
            if obj:IsA("Motor6D") and not obj.Enabled then obj.Enabled = true end
        end
    end)
end

local function stopAntiRagdoll()
    if Connections.antiRagdoll then
        Connections.antiRagdoll:Disconnect()
        Connections.antiRagdoll = nil
    end
end

-- RAGDOLL RECOVERY
local function isRagdolled()
    local c = LocalPlayer.Character
    if not c then return false end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local st = hum:GetState()
    return st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local function rrGetActivePoint()
    if RR_side == "left" then return RR_POINT_LEFT
    elseif RR_side == "right" then return RR_POINT_RIGHT
    else return RR.savedPoint end
end

local function teleportToSavedPoint()
    local pt = rrGetActivePoint()
    if not pt then return end
    local c = LocalPlayer.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    pcall(function()
        hum:ChangeState(Enum.HumanoidStateType.Running)
        workspace.CurrentCamera.CameraSubject = hum
        local PlayerModule = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
        if PlayerModule then
            local Controls = require(PlayerModule:FindFirstChild("ControlModule"))
            Controls:Enable()
        end
    end)
    for _, obj in ipairs(c:GetDescendants()) do
        if obj:IsA("Motor6D") then obj.Enabled = true end
    end
    root.CFrame = CFrame.new(pt)
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    notify(" Teleported to recovery point", 2, Color3.fromRGB(80, 255, 100))
end

RunService.Heartbeat:Connect(function()
    if not Enabled.RagdollRecovery then return end
    local rag = isRagdolled()
    if rag and not RR.wasRagdoll then
        RR.wasRagdoll = true
        if tick() - RR.lastRagdoll > RR.cooldown then
            RR.lastRagdoll = tick()
            task.wait(0.05)
            teleportToSavedPoint()
        end
    elseif not rag then
        RR.wasRagdoll = false
    end
end)

-- SPINBOT
local function startSpinBot()
    local c = LocalPlayer.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if spinBAV then spinBAV:Destroy() end
    spinBAV = Instance.new("BodyAngularVelocity")
    spinBAV.MaxTorque = Vector3.new(0, math.huge, 0)
    spinBAV.AngularVelocity = Vector3.new(0, SpinSpeed, 0)
    spinBAV.Parent = root
end

local function stopSpinBot()
    if spinBAV then spinBAV:Destroy() end
    spinBAV = nil
end

-- GALAXY
local function captureJumpPower()
    local c = LocalPlayer.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum and hum.JumpPower > 0 then originalJumpPower = hum.JumpPower end
end
task.spawn(function() task.wait(1); captureJumpPower() end)

local function setupGalaxyForce()
    pcall(function()
        local c = LocalPlayer.Character
        if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if galaxyVectorForce then galaxyVectorForce:Destroy() end
        if galaxyAttachment then galaxyAttachment:Destroy() end
        galaxyAttachment = Instance.new("Attachment")
        galaxyAttachment.Parent = root
        galaxyVectorForce = Instance.new("VectorForce")
        galaxyVectorForce.Attachment0 = galaxyAttachment
        galaxyVectorForce.ApplyAtCenterOfMass = true
        galaxyVectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
        galaxyVectorForce.Force = Vector3.zero
        galaxyVectorForce.Parent = root
    end)
end

local function updateGalaxyForce()
    if not galaxyEnabled or not galaxyVectorForce then return end
    local c = LocalPlayer.Character
    if not c then return end
    local mass = 0
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then mass = mass + p:GetMass() end
    end
    local tg = Values.DEFAULT_GRAVITY * (Values.GalaxyGravityPercent / 100)
    galaxyVectorForce.Force = Vector3.new(0, mass * (Values.DEFAULT_GRAVITY - tg) * 0.95, 0)
end

local function adjustGalaxyJump()
    pcall(function()
        local c = LocalPlayer.Character
        if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if not galaxyEnabled then
            hum.JumpPower = originalJumpPower
            return
        end
        local r = math.sqrt((Values.DEFAULT_GRAVITY * (Values.GalaxyGravityPercent / 100)) / Values.DEFAULT_GRAVITY)
        hum.JumpPower = originalJumpPower * r
    end)
end

local function doMiniHop()
    if not hopsEnabled then return end
    pcall(function()
        local c = LocalPlayer.Character
        if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        if tick() - lastHopTime < Values.HOP_COOLDOWN then return end
        lastHopTime = tick()
        if hum.FloorMaterial == Enum.Material.Air then
            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, Values.HOP_POWER, root.AssemblyLinearVelocity.Z)
        end
    end)
end

local function startGalaxy()
    galaxyEnabled = true
    hopsEnabled = true
    Enabled.Galaxy = true
    Enabled.LowGravity = true
    setupGalaxyForce()
    adjustGalaxyJump()
end

local function stopGalaxy()
    galaxyEnabled = false
    hopsEnabled = false
    Enabled.Galaxy = false
    Enabled.LowGravity = false
    if galaxyVectorForce then galaxyVectorForce:Destroy() end
    if galaxyAttachment then galaxyAttachment:Destroy() end
    galaxyVectorForce = nil
    galaxyAttachment = nil
    adjustGalaxyJump()
end

RunService.Heartbeat:Connect(function()
    if hopsEnabled and spaceHeld then doMiniHop() end
    if galaxyEnabled then updateGalaxyForce() end
end)

UserInputService.JumpRequest:Connect(function()
    if not Enabled.InfiniteJump then return end
    local c = LocalPlayer.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
end)

-- UNWALK / OPTIMIZER / XRAY / FULLBRIGHT / SHINY
local function startUnwalk()
    local c = LocalPlayer.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end
    end
    local anim = c:FindFirstChild("Animate")
    if anim then
        savedAnimations.Animate = anim:Clone()
        anim:Destroy()
    end
end

local function stopUnwalk()
    local c = LocalPlayer.Character
    if c and savedAnimations.Animate then
        savedAnimations.Animate:Clone().Parent = c
        savedAnimations.Animate = nil
    end
end

local function enableOptimizer()
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Lighting.GlobalShadows = false
        Lighting.Brightness = 3
        Lighting.FogEnd = 9e9
    end)
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                    obj:Destroy()
                elseif obj:IsA("BasePart") then
                    obj.CastShadow = false
                    obj.Material = Enum.Material.Plastic
                end
            end)
        end
    end)
end

local function disableOptimizer()
    for part, val in pairs(originalTransparency) do
        if part then part.LocalTransparencyModifier = val end
    end
    originalTransparency = {}
    xrayEnabled = false
end

local function enableXRay()
    xrayEnabled = true
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Anchored and (obj.Name:lower():find("base") or (obj.Parent and obj.Parent.Name:lower():find("base"))) then
                originalTransparency[obj] = obj.LocalTransparencyModifier
                obj.LocalTransparencyModifier = 0.85
            end
        end
    end)
end

local function disableXRay()
    for part, val in pairs(originalTransparency) do
        if part then part.LocalTransparencyModifier = val end
    end
    originalTransparency = {}
    xrayEnabled = false
end

local function enableFullbright()
    originalAmbient = Lighting.Ambient
    originalOutdoor = Lighting.OutdoorAmbient
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    Lighting.Brightness = 10
    Lighting.GlobalShadows = false
end

local function disableFullbright()
    if originalAmbient then Lighting.Ambient = originalAmbient end
    if originalOutdoor then Lighting.OutdoorAmbient = originalOutdoor end
    Lighting.Brightness = 2
    Lighting.GlobalShadows = true
end

local function enableShiny()
    if shinyGraphicsSky then return end
    originalSkybox = Lighting:FindFirstChildOfClass("Sky")
    if originalSkybox then originalSkybox.Parent = nil end
    shinyGraphicsSky = Instance.new("Sky")
    for _, k in ipairs({ "SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp" }) do
        shinyGraphicsSky[k] = "rbxassetid://1534951537"
    end
    shinyGraphicsSky.StarCount = 10000
    shinyGraphicsSky.CelestialBodiesShown = false
    shinyGraphicsSky.Parent = Lighting
    shinyBloom = Instance.new("BloomEffect", Lighting)
    shinyBloom.Intensity = 1.5
    shinyBloom.Size = 40
    shinyBloom.Threshold = 0.8
    shinyCC = Instance.new("ColorCorrectionEffect", Lighting)
    shinyCC.Saturation = 0.8
    shinyCC.Contrast = 0.3
    shinyCC.TintColor = Color3.fromRGB(255, 80, 0)
    Lighting.Ambient = Color3.fromRGB(160, 40, 0)
    Lighting.Brightness = 3
    Lighting.ClockTime = 0
    for i = 1, 2 do
        local p = Instance.new("Part")
        p.Shape = Enum.PartType.Ball
        p.Size = Vector3.new(800 + i * 200, 800 + i * 200, 800 + i * 200)
        p.Anchored = true
        p.CanCollide = false
        p.CastShadow = false
        p.Material = Enum.Material.Neon
        p.Color = Color3.fromRGB(255, 60 + i * 20, 0)
        p.Transparency = 0.3
        p.Position = Vector3.new(math.cos(i * 2) * (3000 + i * 500), 1500 + i * 300, math.sin(i * 2) * (3000 + i * 500))
        p.Parent = workspace
        table.insert(shinyPlanets, p)
    end
    shinyConn = RunService.Heartbeat:Connect(function()
        if not Enabled.GreenSky then return end
        local t = tick() * 0.5
        Lighting.Ambient = Color3.fromRGB(160 + math.sin(t) * 60, 35 + math.sin(t * 0.8) * 30, 0)
        if shinyBloom then shinyBloom.Intensity = 1.2 + math.sin(t * 2) * 0.4 end
    end)
end

local function disableShiny()
    if shinyConn then shinyConn:Disconnect(); shinyConn = nil end
    if shinyGraphicsSky then shinyGraphicsSky:Destroy(); shinyGraphicsSky = nil end
    if originalSkybox then originalSkybox.Parent = Lighting end
    if shinyBloom then shinyBloom:Destroy(); shinyBloom = nil end
    if shinyCC then shinyCC:Destroy(); shinyCC = nil end
    for _, obj in ipairs(shinyPlanets) do pcall(function() obj:Destroy() end) end
    shinyPlanets = {}
    Lighting.Ambient = Color3.fromRGB(127, 127, 127)
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
end

-- ========== AUTO STEAL ==========
local function scanSinglePlot(plot)
    if not plot or not plot:IsA("Model") then return end
    if isMyBase(plot.Name) then return end

    local podiums = plot:FindFirstChild("AnimalPodiums")
    if not podiums then return end

    for _, podium in ipairs(podiums:GetChildren()) do
        if podium:IsA("Model") and podium:FindFirstChild("Base") then
            local animalName = "Unknown"
            local spawn = podium.Base:FindFirstChild("Spawn")
            if spawn then
                for _, child in ipairs(spawn:GetChildren()) do
                    if child:IsA("Model") and child.Name ~= "PromptAttachment" then
                        animalName = child.Name
                        if AnimalsData then
                            local animalInfo = AnimalsData[animalName]
                            if animalInfo and animalInfo.DisplayName then
                                animalName = animalInfo.DisplayName
                            end
                        end
                        break
                    end
                end
            end

            local uid = plot.Name .. "_" .. podium.Name
            local exists = false
            for _, v in ipairs(allAnimalsCache) do
                if v.uid == uid then exists = true; break end
            end
            if not exists then
                table.insert(allAnimalsCache, {
                    name = animalName,
                    plot = plot.Name,
                    slot = podium.Name,
                    worldPosition = podium:GetPivot().Position,
                    uid = uid,
                })
            end
        end
    end
end

local function initializeScanner()
    task.wait(2)

    local plots = workspace:WaitForChild("Plots", 10)
    if not plots then return end

    for _, plot in ipairs(plots:GetChildren()) do
        if plot:IsA("Model") then
            scanSinglePlot(plot)
        end
    end

    plots.ChildAdded:Connect(function(plot)
        if plot:IsA("Model") then
            task.wait(0.5)
            scanSinglePlot(plot)
        end
    end)

    task.spawn(function()
        while task.wait(5) do
            allAnimalsCache = {}
            PromptMemoryCache = {}
            InternalStealCache = {}
            local ps = workspace:FindFirstChild("Plots")
            if ps then
                for _, plot in ipairs(ps:GetChildren()) do
                    if plot:IsA("Model") then
                        scanSinglePlot(plot)
                    end
                end
            end
        end
    end)
end

local function findPromptForAnimal(animalData)
    if not animalData then return nil end

    local cached = PromptMemoryCache[animalData.uid]
    if cached and cached.Parent then
        return cached
    end

    local plot = workspace.Plots:FindFirstChild(animalData.plot)
    if not plot then return nil end

    local podiums = plot:FindFirstChild("AnimalPodiums")
    if not podiums then return nil end

    local podium = podiums:FindFirstChild(animalData.slot)
    if not podium then return nil end

    local base = podium:FindFirstChild("Base")
    if not base then return nil end

    local spawn = base:FindFirstChild("Spawn")
    if not spawn then return nil end

    local attach = spawn:FindFirstChild("PromptAttachment")
    if not attach then return nil end

    for _, p in ipairs(attach:GetChildren()) do
        if p:IsA("ProximityPrompt") then
            PromptMemoryCache[animalData.uid] = p
            return p
        end
    end

    return nil
end

local function shouldSteal(animalData)
    if not animalData or not animalData.worldPosition then return false end
    local hrp = getHRP()
    if not hrp then return false end
    return (hrp.Position - animalData.worldPosition).Magnitude <= AUTO_STEAL_RADIUS
end

-- DELTA-COMPATIBLE: buildStealCallbacks bez getconnections - uzywa FireProximityPrompt
local function buildStealCallbacks(prompt)
    if InternalStealCache[prompt] then return end
    InternalStealCache[prompt] = { ready = true, prompt = prompt }
end

local function executeInternalStealAsync(prompt)
    local data = InternalStealCache[prompt]
    if not data or not data.ready then return false end
    if not prompt or not prompt.Parent then return false end

    data.ready = false
    IsStealing = true

    task.spawn(function()
        -- Delta-compatible: uzyj fireproximityprompt jesli dostepne, w p.p. fallback
        if fireproximityprompt then
            pcall(function() fireproximityprompt(prompt) end)
        elseif firetouchinterest then
            local hrpLocal = getHRP()
            if hrpLocal then
                pcall(function() firetouchinterest(hrpLocal, prompt.Parent, 0) end)
                task.wait(0.1)
                pcall(function() firetouchinterest(hrpLocal, prompt.Parent, 1) end)
            end
        else
            -- Fallback: symuluj holdbegin + trigger przez RemoteEvent jesli istnieje
            local re = prompt.Parent and prompt.Parent:FindFirstChildWhichIsA("RemoteEvent")
            if re then pcall(function() re:FireServer(prompt) end) end
        end
        task.wait(0.15)
        data.ready = true
        task.wait(0.01)
        IsStealing = false
    end)

    return true
end

local function attemptSteal(prompt)
    if not prompt or not prompt.Parent then return false end
    buildStealCallbacks(prompt)
    if not InternalStealCache[prompt] then return false end
    return executeInternalStealAsync(prompt)
end

local function getNearestAnimal()
    local hrp = getHRP()
    if not hrp then return nil end

    local nearest = nil
    local minDist = math.huge

    for _, animalData in ipairs(allAnimalsCache) do
        if not isMyBase(animalData.plot) and animalData.worldPosition then
            local dist = (hrp.Position - animalData.worldPosition).Magnitude
            if dist < minDist then
                minDist = dist
                nearest = animalData
            end
        end
    end

    return nearest
end

-- Circle visualizer
local function createCircle()
    for _, p in ipairs(circleParts) do pcall(function() p:Destroy() end) end
    table.clear(circleParts)
    for _ = 1, CIRCLE_PARTS do
        local p = Instance.new("Part")
        p.Anchored = true
        p.CanCollide = false
        p.CanQuery = false
        p.Material = Enum.Material.Neon
        p.Color = CIRCLE_COLOR
        p.Transparency = 0.35
        p.Size = Vector3.new(1, 0.15, 0.3)
        p.Parent = workspace
        table.insert(circleParts, p)
    end
end

local function destroyCircle()
    if circleConn then circleConn:Disconnect(); circleConn = nil end
    for _, p in ipairs(circleParts) do pcall(function() p:Destroy() end) end
    table.clear(circleParts)
end

local function startCircleLoop()
    if circleConn then circleConn:Disconnect() end
    circleConn = RunService.RenderStepped:Connect(function()
        local ref = getHRP()
        if not ref then return end
        if #circleParts == 0 then return end
        local n = #circleParts
        for i, pt in ipairs(circleParts) do
            local a1 = math.rad((i - 1) / n * 360)
            local a2 = math.rad(i / n * 360)
            local p1 = Vector3.new(math.cos(a1), 0, math.sin(a1)) * AUTO_STEAL_RADIUS
            local p2 = Vector3.new(math.cos(a2), 0, math.sin(a2)) * AUTO_STEAL_RADIUS
            local mid = (p1 + p2) / 2 + ref.Position
            pt.Size = Vector3.new((p2 - p1).Magnitude, 0.15, 0.3)
            pt.CFrame = CFrame.new(mid, mid + Vector3.new(p2.X - p1.X, 0, p2.Z - p1.Z)) * CFrame.Angles(0, math.pi / 2, 0)
            if IsStealing then
                pt.Color = Color3.fromRGB(255, 200, 50)
                pt.Transparency = 0.15
            else
                pt.Color = CIRCLE_COLOR
                pt.Transparency = 0.35
            end
        end
    end)
end

local function createStealBar()
    if stealBarGui then pcall(function() stealBarGui:Destroy() end) end
    stealBarGui = Instance.new("ScreenGui")
    stealBarGui.Name = "ZXN_StealBar"
    stealBarGui.ResetOnSpawn = false
    stealBarGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    stealBarGui.Parent = PlayerGui
    local fr = Instance.new("Frame", stealBarGui)
    fr.Size = UDim2.new(0, 240, 0, 24)
    fr.Position = UDim2.new(0.5, -120, 1, -90)
    fr.BackgroundColor3 = Color3.fromRGB(8, 2, 2)
    fr.BackgroundTransparency = 0.15
    fr.BorderSizePixel = 0
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0, 6)
    local fS = Instance.new("UIStroke", fr)
    fS.Color = CIRCLE_COLOR
    fS.Thickness = 1.2
    local bg = Instance.new("Frame", fr)
    bg.Size = UDim2.new(0.88, 0, 0, 8)
    bg.Position = UDim2.new(0.05, 0, 0.5, -4)
    bg.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
    bg.BorderSizePixel = 0
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
    stealBarFill = Instance.new("Frame", bg)
    stealBarFill.Size = UDim2.new(0, 0, 1, 0)
    stealBarFill.BackgroundColor3 = CIRCLE_COLOR
    stealBarFill.BorderSizePixel = 0
    Instance.new("UICorner", stealBarFill).CornerRadius = UDim.new(1, 0)
    Instance.new("UIGradient", stealBarFill).Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 18, 18)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 80, 80))
    })
    local rLbl = Instance.new("TextLabel", fr)
    rLbl.Size = UDim2.new(0.1, 0, 1, 0)
    rLbl.Position = UDim2.new(0.9, 0, 0, 0)
    rLbl.BackgroundTransparency = 1
    rLbl.TextColor3 = CIRCLE_COLOR
    rLbl.TextSize = 10
    rLbl.Font = Enum.Font.GothamBold
    rLbl.Text = tostring(AUTO_STEAL_RADIUS)
    task.spawn(function()
        while stealBarGui and stealBarGui.Parent do
            task.wait(0.03)
            rLbl.Text = tostring(AUTO_STEAL_RADIUS)
            if stealBarFill and stealBarFill.Parent then
                stealBarFill.Size = UDim2.new(IsStealing and 1 or math.max(0, stealBarFill.Size.X.Scale - 0.05), 0, 1, 0)
                stealBarFill.BackgroundColor3 = IsStealing and Color3.fromRGB(255, 200, 50) or CIRCLE_COLOR
            end
        end
    end)
end

local function destroyStealBar()
    if stealBarGui then pcall(function() stealBarGui:Destroy() end) end
    stealBarGui = nil
    stealBarFill = nil
end

local function startAutoSteal()
    AUTO_STEAL_NEAREST = true
    Enabled.AutoSteal = true
    createCircle()
    createStealBar()
    startCircleLoop()
    if stealConnection then stealConnection:Disconnect() end
    stealConnection = RunService.Heartbeat:Connect(function()
        if not AUTO_STEAL_NEAREST or IsStealing then return end
        local target = getNearestAnimal()
        if not target then return end
        if not shouldSteal(target) then return end
        LastTargetUID = target.uid
        local prompt = PromptMemoryCache[target.uid]
        if not prompt or not prompt.Parent then
            prompt = findPromptForAnimal(target)
        end
        if prompt then
            attemptSteal(prompt)
        end
    end)
end

local function stopAutoSteal()
    AUTO_STEAL_NEAREST = false
    Enabled.AutoSteal = false
    if stealConnection then
        stealConnection:Disconnect()
        stealConnection = nil
    end
    destroyCircle()
    destroyStealBar()
end

-- BAT
local function getBat()
    local c = LocalPlayer.Character
    if not c then return nil end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find("bat") then return t end
    end
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("bat") then
                t.Parent = c
                return t
            end
        end
    end
end

local function tryHitBat()
    if hittingCooldown then return end
    hittingCooldown = true
    local bat = getBat()
    if bat then
        pcall(function()
            bat:Activate()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end)
    end
    task.delay(0.08, function() hittingCooldown = false end)
end

local function getClosest()
    if not hrp then return nil, math.huge end
    local best, dist = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local d = (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude
            if d < dist then
                dist = d
                best = p
            end
        end
    end
    return best, dist
end

RunService.Heartbeat:Connect(function()
    if not autoBatToggled or not h or not hrp then return end
    local target, dist = getClosest()
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local tH = target.Character.HumanoidRootPart
        local dir = ((tH.Position + tH.CFrame.LookVector * 1.5) - hrp.Position).Unit
        hrp.Velocity = Vector3.new(dir.X * 56.5, dir.Y * 56.5, dir.Z * 56.5)
        if dist <= BAT_RANGE then tryHitBat() end
    end
end)

-- AUTO DUEL
local function tryGetTimerLabel()
    local ok, lbl = pcall(function()
        local pg = LocalPlayer.PlayerGui
        return pg:FindFirstChild("DuelsMachineTopFrame")
            and pg.DuelsMachineTopFrame:FindFirstChild("DuelsMachineTopFrame")
            and pg.DuelsMachineTopFrame.DuelsMachineTopFrame:FindFirstChild("Timer")
            and pg.DuelsMachineTopFrame.DuelsMachineTopFrame.Timer:FindFirstChild("Label")
    end)
    return ok and lbl or nil
end

local function toggleAutoLeft()
    if patrolMode == "left" or waitingForCountdownLeft then
        patrolMode = "none"
        currentWaypoint = 1
        waitingForCountdownLeft = false
        local root = getHRP()
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        Enabled.AutoLeft = false
        if featureSetters.AutoLeft then featureSetters.AutoLeft(false, true) end
        notify("Auto Left STOP", 1.5, Color3.fromRGB(255, 100, 100))
    else
        local lbl = tryGetTimerLabel()
        if lbl and isCountdownNum(lbl.Text) then
            waitingForCountdownLeft = true
            notify("Auto Left czeka...", 1.5, Color3.fromRGB(255, 200, 50))
        else
            patrolMode = "left"
            currentWaypoint = 1
            Enabled.AutoLeft = true
            if featureSetters.AutoLeft then featureSetters.AutoLeft(true, true) end
            notify("Auto Left START", 1.5, Color3.fromRGB(80, 255, 100))
        end
    end
end

local function toggleAutoRight()
    if patrolMode == "right" or waitingForCountdownRight then
        patrolMode = "none"
        currentWaypoint = 1
        waitingForCountdownRight = false
        local root = getHRP()
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        Enabled.AutoRight = false
        if featureSetters.AutoRight then featureSetters.AutoRight(false, true) end
        notify("Auto Right STOP", 1.5, Color3.fromRGB(255, 100, 100))
    else
        local lbl = tryGetTimerLabel()
        if lbl and isCountdownNum(lbl.Text) then
            waitingForCountdownRight = true
            notify("Auto Right czeka...", 1.5, Color3.fromRGB(255, 200, 50))
        else
            patrolMode = "right"
            currentWaypoint = 1
            Enabled.AutoRight = true
            if featureSetters.AutoRight then featureSetters.AutoRight(true, true) end
            notify("Auto Right START", 1.5, Color3.fromRGB(80, 255, 100))
        end
    end
end

task.spawn(function()
    local lbl = tryGetTimerLabel()
    if not lbl then return end
    lbl:GetPropertyChangedSignal("Text"):Connect(function()
        local ok, num = isCountdownNum(lbl.Text)
        if ok and num == 1 then
            if waitingForCountdownLeft then
                task.wait(AUTO_START_DELAY)
                waitingForCountdownLeft = false
                patrolMode = "left"
                currentWaypoint = 1
                Enabled.AutoLeft = true
                if featureSetters.AutoLeft then featureSetters.AutoLeft(true, true) end
            end
            if waitingForCountdownRight then
                task.wait(AUTO_START_DELAY)
                waitingForCountdownRight = false
                patrolMode = "right"
                currentWaypoint = 1
                Enabled.AutoRight = true
                if featureSetters.AutoRight then featureSetters.AutoRight(true, true) end
            end
        end
    end)
end)

-- PLAYER ESP
local function addESPToPlayer(p)
    if p == LocalPlayer then return end
    if espHighlights[p] then return end
    local function setup(char)
        if espHighlights[p] then
            pcall(function() espHighlights[p].hl:Destroy() end)
            pcall(function() espHighlights[p].bb:Destroy() end)
            espHighlights[p] = nil
        end
        if not char then return end
        local hl = Instance.new("Highlight", char)
        hl.FillColor = Color3.fromRGB(200, 30, 30)
        hl.OutlineColor = Color3.fromRGB(255, 100, 100)
        hl.FillTransparency = 0.45
        hl.OutlineTransparency = 0
        local hrpPart = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
        local bb = Instance.new("BillboardGui")
        bb.Name = "ESP_BB"
        bb.Size = UDim2.new(0, 120, 0, 40)
        bb.StudsOffset = Vector3.new(0, 3, 0)
        bb.AlwaysOnTop = true
        bb.LightInfluence = 0
        bb.ResetOnSpawn = false
        bb.Parent = hrpPart or char
        local nameLbl = Instance.new("TextLabel", bb)
        nameLbl.Name = "NameLbl"
        nameLbl.Size = UDim2.new(1, 0, 0.55, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = p.Name
        nameLbl.TextColor3 = Color3.fromRGB(255, 200, 200)
        nameLbl.TextSize = 13
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextStrokeTransparency = 0.3
        nameLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        local distLbl = Instance.new("TextLabel", bb)
        distLbl.Name = "DistLbl"
        distLbl.Size = UDim2.new(1, 0, 0.45, 0)
        distLbl.Position = UDim2.new(0, 0, 0, 0.55)
        distLbl.BackgroundTransparency = 1
        distLbl.TextColor3 = Color3.fromRGB(255, 130, 130)
        distLbl.TextSize = 10
        distLbl.Font = Enum.Font.Gotham
        distLbl.TextStrokeTransparency = 0.4
        distLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        espHighlights[p] = { hl = hl, bb = bb, distLbl = distLbl }
    end
    setup(p.Character)
    local cc = p.CharacterAdded:Connect(function(c) task.wait(0.1); setup(c) end)
    espConnections[p] = cc
end

local function removeESPFromPlayer(p)
    if espHighlights[p] then
        pcall(function() espHighlights[p].hl:Destroy() end)
        pcall(function() espHighlights[p].bb:Destroy() end)
        espHighlights[p] = nil
    end
    if espConnections[p] then
        espConnections[p]:Disconnect()
        espConnections[p] = nil
    end
end

local espUpdateConn = nil
local function enableESP()
    for _, p in ipairs(Players:GetPlayers()) do addESPToPlayer(p) end
    espConnections.__added = Players.PlayerAdded:Connect(addESPToPlayer)
    espConnections.__removed = Players.PlayerRemoving:Connect(removeESPFromPlayer)
    espUpdateConn = RunService.Heartbeat:Connect(function()
        if not Enabled.PlayerESP then return end
        local myHRP = getHRP()
        for p, data in pairs(espHighlights) do
            if data and data.distLbl and p.Character then
                local eHRP = p.Character:FindFirstChild("HumanoidRootPart")
                if myHRP and eHRP then
                    data.distLbl.Text = math.floor((myHRP.Position - eHRP.Position).Magnitude) .. "m"
                else
                    data.distLbl.Text = "?"
                end
            end
        end
    end)
end

local function disableESP()
    if espUpdateConn then espUpdateConn:Disconnect(); espUpdateConn = nil end
    if espConnections.__added then espConnections.__added:Disconnect(); espConnections.__added = nil end
    if espConnections.__removed then espConnections.__removed:Disconnect(); espConnections.__removed = nil end
    for p, _ in pairs(espHighlights) do removeESPFromPlayer(p) end
end

-- ======================================================
-- SAVE / LOAD CONFIG - DELTA COMPATIBLE (in-memory only)
-- writefile/readfile niekompatybilne z Delta - config trzymany w pamieci sesji
-- ======================================================
local savedConfigMemory = nil
local sliderInputRefs = {}

local function saveConfig()
    savedConfigMemory = {
        BoostSpeed = BoostSpeed,
        StealingSpeedValue = StealingSpeedValue,
        FLOAT_HEIGHT = FLOAT_HEIGHT,
        fovValue = fovValue,
        BAT_RANGE = BAT_RANGE,
        AUTO_STEAL_RADIUS = AUTO_STEAL_RADIUS,
        GalaxyGravityPercent = Values.GalaxyGravityPercent,
        HOP_POWER = Values.HOP_POWER,
        SpinSpeed = SpinSpeed,
        SpeedBoost = Enabled.SpeedBoost,
        StealSpeed = Enabled.StealSpeed,
        AutoCarry = Enabled.AutoCarry,
        LowGravity = Enabled.LowGravity,
        Spinbot = Enabled.Spinbot,
        InfiniteJump = Enabled.InfiniteJump,
        AntiRagdoll = Enabled.AntiRagdoll,
        Unwalk = Enabled.Unwalk,
        Float = Enabled.Float,
        Fullbright = Enabled.Fullbright,
        GreenSky = Enabled.GreenSky,
        XRay = Enabled.XRay,
        Optimizer = Enabled.Optimizer,
        FOVToggle = Enabled.FOVToggle,
        PlayerESP = Enabled.PlayerESP,
        AutoSteal = Enabled.AutoSteal,
        RagdollRecovery = Enabled.RagdollRecovery,
        RR_side = RR_side,
        RR_savedPointX = RR.savedPoint and RR.savedPoint.X,
        RR_savedPointY = RR.savedPoint and RR.savedPoint.Y,
        RR_savedPointZ = RR.savedPoint and RR.savedPoint.Z,
        RR_cooldown = RR.cooldown,
        binds = (function()
            local t = {}
            for k, v in pairs(binds) do t[k] = v and v.Name or nil end
            return t
        end)(),
    }
    -- Proba zapisu do pliku (dziala na Ronix/Synapse, ignorowana na Delta)
    pcall(function()
        if writefile then
            writefile("ZXN_HUB_v2.json", HttpService:JSONEncode(savedConfigMemory))
        end
    end)
    notify(" Config zapisany!", 2, Color3.fromRGB(80, 255, 100))
end

local function loadConfig()
    local cfg = nil
    -- Proba wczytania z pliku (Ronix/Synapse)
    pcall(function()
        if readfile and isfile and isfile("ZXN_HUB_v2.json") then
            cfg = HttpService:JSONDecode(readfile("ZXN_HUB_v2.json"))
        end
    end)
    -- Fallback do pamieci sesji (Delta)
    if not cfg then cfg = savedConfigMemory end
    if not cfg then
        notify(" Brak zapisanego configu!", 2, Color3.fromRGB(255, 80, 80))
        return
    end

    if cfg.BoostSpeed then BoostSpeed = cfg.BoostSpeed end
    if cfg.StealingSpeedValue then StealingSpeedValue = cfg.StealingSpeedValue end
    if cfg.FLOAT_HEIGHT then FLOAT_HEIGHT = cfg.FLOAT_HEIGHT end
    if cfg.fovValue then fovValue = cfg.fovValue end
    if cfg.BAT_RANGE then BAT_RANGE = cfg.BAT_RANGE end
    if cfg.AUTO_STEAL_RADIUS then AUTO_STEAL_RADIUS = cfg.AUTO_STEAL_RADIUS end
    if cfg.GalaxyGravityPercent then Values.GalaxyGravityPercent = cfg.GalaxyGravityPercent end
    if cfg.HOP_POWER then Values.HOP_POWER = cfg.HOP_POWER end
    if cfg.SpinSpeed then
        SpinSpeed = cfg.SpinSpeed
        if spinBAV then spinBAV.AngularVelocity = Vector3.new(0, SpinSpeed, 0) end
    end
    if cfg.RR_side then RR_side = cfg.RR_side end
    if cfg.RR_savedPointX and cfg.RR_savedPointY and cfg.RR_savedPointZ then
        RR.savedPoint = Vector3.new(cfg.RR_savedPointX, cfg.RR_savedPointY, cfg.RR_savedPointZ)
    end
    RR.cooldown = 0

    if updateRRUI then updateRRUI() end

    local sliderMap = {
        BoostSpeed = BoostSpeed,
        StealingSpeedValue = StealingSpeedValue,
        FLOAT_HEIGHT = FLOAT_HEIGHT,
        fovValue = fovValue,
        BAT_RANGE = BAT_RANGE,
        AUTO_STEAL_RADIUS = AUTO_STEAL_RADIUS,
        GalaxyGravityPercent = Values.GalaxyGravityPercent,
        HOP_POWER = Values.HOP_POWER,
        SpinSpeed = SpinSpeed,
    }
    for key, ref in pairs(sliderInputRefs) do
        if sliderMap[key] ~= nil and ref and ref.Parent then
            ref.Text = tostring(sliderMap[key])
        end
    end

    local function applyState(key, val, onFn, offFn)
        if val == nil then return end
        Enabled[key] = val
        if featureSetters[key] then featureSetters[key](val, true) end
        if val and onFn then pcall(onFn) elseif not val and offFn then pcall(offFn) end
    end

    applyState("SpeedBoost", cfg.SpeedBoost)
    applyState("StealSpeed", cfg.StealSpeed)
    applyState("AutoCarry", cfg.AutoCarry)
    applyState("LowGravity", cfg.LowGravity, startGalaxy, stopGalaxy)
    applyState("Spinbot", cfg.Spinbot, startSpinBot, stopSpinBot)
    applyState("InfiniteJump", cfg.InfiniteJump)
    applyState("AntiRagdoll", cfg.AntiRagdoll, startAntiRagdoll, stopAntiRagdoll)
    applyState("Unwalk", cfg.Unwalk, startUnwalk, stopUnwalk)
    applyState("Float", cfg.Float)
    applyState("Fullbright", cfg.Fullbright, enableFullbright, disableFullbright)
    applyState("GreenSky", cfg.GreenSky, enableShiny, disableShiny)
    applyState("XRay", cfg.XRay, enableXRay, disableXRay)
    applyState("Optimizer", cfg.Optimizer, enableOptimizer, disableOptimizer)
    applyState("FOVToggle", cfg.FOVToggle,
        function() workspace.CurrentCamera.FieldOfView = fovValue end,
        function() workspace.CurrentCamera.FieldOfView = 70 end)
    applyState("PlayerESP", cfg.PlayerESP, enableESP, disableESP)
    applyState("RagdollRecovery", cfg.RagdollRecovery)

    if cfg.AutoSteal ~= nil then
        Enabled.AutoSteal = cfg.AutoSteal
        AUTO_STEAL_NEAREST = cfg.AutoSteal
        if featureSetters.AutoSteal then featureSetters.AutoSteal(cfg.AutoSteal, true) end
        if cfg.AutoSteal then startAutoSteal() else stopAutoSteal() end
    end

    if type(cfg.binds) == "table" then
        for k, name in pairs(cfg.binds) do
            if name and Enum.KeyCode[name] then binds[k] = Enum.KeyCode[name] end
        end
    end

    notify(" Config wczytany! (cooldown=0)", 2, Color3.fromRGB(80, 255, 100))
end

-- CHARACTER SETUP
local function setupChar(c)
    h = c:WaitForChild("Humanoid")
    hrp = c:WaitForChild("HumanoidRootPart")
    task.spawn(function() createOverheadLabel(c) end)
end

LocalPlayer.CharacterAdded:Connect(function(c)
    setupChar(c)
    task.wait(1)
    captureJumpPower()
    if Enabled.Spinbot then stopSpinBot(); startSpinBot() end
    if Enabled.LowGravity then setupGalaxyForce(); adjustGalaxyJump() end
    patrolMode = "none"
    currentWaypoint = 1
    waitingForCountdownLeft = false
    waitingForCountdownRight = false
    if featureSetters.Float then featureSetters.Float(false, true) end
    if featureSetters.AutoLeft then featureSetters.AutoLeft(false, true) end
    if featureSetters.AutoRight then featureSetters.AutoRight(false, true) end
    if Enabled.AutoSteal then task.wait(0.5); createCircle(); startCircleLoop() end
end)

if LocalPlayer.Character then setupChar(LocalPlayer.Character) end

UserInputService.InputBegan:Connect(function(i, _)
    if i.KeyCode == Enum.KeyCode.Space then spaceHeld = true end
end)

UserInputService.InputEnded:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.Space then spaceHeld = false end
end)

-- GUI KOLORY
local BG_DARK = Color3.fromRGB(8, 5, 5)
local BG_PANEL = Color3.fromRGB(18, 8, 8)
local RED_MAIN = Color3.fromRGB(200, 30, 30)
local RED_DIM = Color3.fromRGB(110, 15, 15)
local RED_BRIGHT = Color3.fromRGB(255, 80, 80)
local TEXT_COLOR = Color3.fromRGB(255, 210, 210)
local SECTION_CLR = Color3.fromRGB(220, 50, 50)
local TOGGLE_OFF = Color3.fromRGB(35, 20, 20)
local BORDER_CLR = Color3.fromRGB(160, 20, 20)
local ROW_ACTIVE = Color3.fromRGB(55, 10, 10)
local SUB_BG = Color3.fromRGB(14, 4, 4)

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZXN_HUB_GUI"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 500, 0, 700)
Main.Position = UDim2.new(0.5, -250, 0.5, -350)
Main.BackgroundColor3 = BG_DARK
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Visible = false
Main.Parent = ScreenGui

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = BORDER_CLR
mainStroke.Thickness = 1.5
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 4)
Instance.new("UIGradient", Main).Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 5, 5)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 2, 2))
})

task.spawn(function()
    while not _loadDone do task.wait(0.05) end
    task.wait(0.1)
    Main.Visible = true
    Main.BackgroundTransparency = 1
    TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play()
end)

-- TITLE BAR
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 55)
TitleBar.BackgroundColor3 = BG_PANEL
TitleBar.BorderSizePixel = 0
Instance.new("UIGradient", TitleBar).Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 8, 8)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 4, 4))
})
local tBorder = Instance.new("Frame", TitleBar)
tBorder.Size = UDim2.new(1, 0, 0, 1)
tBorder.Position = UDim2.new(0, 0, 1, -1)
tBorder.BackgroundColor3 = BORDER_CLR
tBorder.BorderSizePixel = 0
local topAccent = Instance.new("Frame", TitleBar)
topAccent.Size = UDim2.new(1, 0, 0, 2)
topAccent.BackgroundColor3 = RED_MAIN
topAccent.BorderSizePixel = 0
local taG = Instance.new("UIGradient", topAccent)
taG.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 8, 8)),
    ColorSequenceKeypoint.new(0.5, RED_BRIGHT),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 8, 8))
})
local TitleLbl = Instance.new("TextLabel", TitleBar)
TitleLbl.Size = UDim2.new(1, -50, 0, 28)
TitleLbl.Position = UDim2.new(0, 15, 0, 8)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "ZXN HUB"
TitleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLbl.TextSize = 18
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
local SubLbl = Instance.new("TextLabel", TitleBar)
SubLbl.Size = UDim2.new(1, -50, 0, 14)
SubLbl.Position = UDim2.new(0, 15, 0, 36)
SubLbl.BackgroundTransparency = 1
SubLbl.Text = "v2 Enhanced | Delta Compatible | [--] = bind"
SubLbl.TextColor3 = Color3.fromRGB(140, 60, 60)
SubLbl.TextSize = 10
SubLbl.Font = Enum.Font.Gotham
SubLbl.TextXAlignment = Enum.TextXAlignment.Left
local MinBtn = Instance.new("TextButton", TitleBar)
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -38, 0, 14)
MinBtn.BackgroundColor3 = Color3.fromRGB(80, 15, 15)
MinBtn.BorderSizePixel = 0
MinBtn.Text = "-"
MinBtn.TextColor3 = RED_BRIGHT
MinBtn.TextSize = 16
MinBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)
MinBtn.MouseEnter:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(140, 20, 20) }):Play()
end)
MinBtn.MouseLeave:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(80, 15, 15) }):Play()
end)

local ContentFrame = Instance.new("Frame", Main)
ContentFrame.Name = "Content"
ContentFrame.Size = UDim2.new(1, 0, 1, -55)
ContentFrame.Position = UDim2.new(0, 0, 0, 55)
ContentFrame.BackgroundTransparency = 1

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(Main, TweenInfo.new(0.2), { Size = UDim2.new(0, 500, 0, 55) }):Play()
        ContentFrame.Visible = false
        MinBtn.Text = "+"
    else
        TweenService:Create(Main, TweenInfo.new(0.2), { Size = UDim2.new(0, 500, 0, 700) }):Play()
        ContentFrame.Visible = true
        MinBtn.Text = "-"
    end
end)

-- Przeciaganie (dziala tez na mobile przez Touch)
local dragging, dragStart, startPos = false, nil, nil
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inp.Position
        startPos = Main.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ======================================================
-- GUI BUILDER HELPERS
-- ======================================================

local function makeSlider(parent, x, y, w, value, minV, maxV, cb, configKey)
    local sliderW = w - 42
    local inputX = x + sliderW + 4

    local track = Instance.new("Frame")
    track.Size = UDim2.new(0, sliderW, 0, 5)
    track.Position = UDim2.new(0, x, 0, y)
    track.BackgroundColor3 = Color3.fromRGB(20, 8, 8)
    track.BorderSizePixel = 0
    track.Parent = parent
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new(math.max(0, (value - minV) / (maxV - minV)), 0, 1, 0)
    fill.BackgroundColor3 = RED_MAIN
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    Instance.new("UIGradient", fill).Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 18, 18)),
        ColorSequenceKeypoint.new(1, RED_BRIGHT)
    })
    local dot = Instance.new("Frame", track)
    dot.Size = UDim2.new(0, 10, 0, 10)
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.Position = UDim2.new(math.max(0, (value - minV) / (maxV - minV)), 0, 0.5, 0)
    dot.BackgroundColor3 = RED_BRIGHT
    dot.BorderSizePixel = 0
    dot.ZIndex = 2
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    local btn = Instance.new("TextButton", track)
    btn.Size = UDim2.new(1, 0, 0, 22)
    btn.Position = UDim2.new(0, 0, 0, -8)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 3

    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(0, 38, 0, 16)
    inputBox.Position = UDim2.new(0, inputX, 0, y - 5)
    inputBox.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
    inputBox.BorderSizePixel = 0
    inputBox.Text = tostring(value)
    inputBox.TextColor3 = RED_BRIGHT
    inputBox.Font = Enum.Font.GothamBold
    inputBox.TextSize = 10
    inputBox.ClearTextOnFocus = false
    inputBox.PlaceholderText = "..."
    inputBox.PlaceholderColor3 = Color3.fromRGB(100, 30, 30)
    inputBox.ZIndex = 4
    inputBox.Parent = parent
    Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 3)
    local ibStroke = Instance.new("UIStroke", inputBox)
    ibStroke.Color = RED_DIM
    ibStroke.Thickness = 0.8

    if configKey then
        sliderInputRefs[configKey] = inputBox
    end

    local currentVal = value

    local function roundOne(n)
        return math.floor(n * 10 + 0.5) / 10
    end

    local function setVal(v)
        v = math.clamp(roundOne(v), minV, maxV)
        currentVal = v
        local rel = (v - minV) / math.max(0.001, maxV - minV)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        dot.Position = UDim2.new(rel, 0, 0.5, 0)
        if v == math.floor(v) then
            inputBox.Text = tostring(math.floor(v))
        else
            inputBox.Text = string.format("%.1f", v)
        end
        if cb then cb(v) end
    end

    local drag2 = false
    local function updFromMouse(ix)
        local rel = math.clamp((ix - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local v = roundOne(minV + rel * (maxV - minV))
        setVal(v)
    end

    btn.MouseButton1Down:Connect(function() drag2 = true end)
    -- Touch support dla mobile
    btn.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then drag2 = true end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag2 and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            updFromMouse(inp.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            drag2 = false
        end
    end)

    inputBox.Focused:Connect(function()
        TweenService:Create(ibStroke, TweenInfo.new(0.1), { Color = RED_BRIGHT }):Play()
        TweenService:Create(inputBox, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(40, 12, 12) }):Play()
    end)

    inputBox:GetPropertyChangedSignal("Text"):Connect(function()
        local raw = inputBox.Text:gsub(",", ".")
        local v = tonumber(raw)
        if v then
            v = math.clamp(roundOne(v), minV, maxV)
            currentVal = v
            local rel = (v - minV) / math.max(0.001, maxV - minV)
            fill.Size = UDim2.new(rel, 0, 1, 0)
            dot.Position = UDim2.new(rel, 0, 0.5, 0)
            if cb then cb(v) end
        end
    end)

    inputBox.FocusLost:Connect(function()
        local v = tonumber(inputBox.Text:gsub(",", "."))
        if v then
            v = math.clamp(roundOne(v), minV, maxV)
            currentVal = v
            if v == math.floor(v) then
                inputBox.Text = tostring(math.floor(v))
            else
                inputBox.Text = string.format("%.1f", v)
            end
        else
            if currentVal == math.floor(currentVal) then
                inputBox.Text = tostring(math.floor(currentVal))
            else
                inputBox.Text = string.format("%.1f", currentVal)
            end
        end
        TweenService:Create(ibStroke, TweenInfo.new(0.1), { Color = RED_DIM }):Play()
        TweenService:Create(inputBox, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(25, 8, 8) }):Play()
    end)

    return track
end

local function makeSectionHeader(parent, text, y)
    local fr = Instance.new("Frame", parent)
    fr.Size = UDim2.new(1, -20, 0, 22)
    fr.Position = UDim2.new(0, 10, 0, y)
    fr.BackgroundTransparency = 1
    local bdr = Instance.new("Frame", fr)
    bdr.Size = UDim2.new(1, 0, 0, 1)
    bdr.Position = UDim2.new(0, 0, 1, 0)
    bdr.BackgroundColor3 = BORDER_CLR
    bdr.BackgroundTransparency = 0.35
    bdr.BorderSizePixel = 0
    local lbl = Instance.new("TextLabel", fr)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "[ " .. text .. " ]"
    lbl.TextColor3 = SECTION_CLR
    lbl.TextSize = 12
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return fr
end

local rowH = 30
local subH = 26

local function addRow(parent, labelText, yPos, featureKey, defaultOn, callback)
    local isOn = defaultOn or false

    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -10, 0, rowH)
    row.Position = UDim2.new(0, 5, 0, yPos)
    row.BackgroundColor3 = ROW_ACTIVE
    row.BackgroundTransparency = isOn and 0.3 or 1
    row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local activeBar = Instance.new("Frame", row)
    activeBar.Size = UDim2.new(0, 2, 1, -6)
    activeBar.Position = UDim2.new(0, 0, 0, 3)
    activeBar.BackgroundColor3 = RED_BRIGHT
    activeBar.BorderSizePixel = 0
    activeBar.BackgroundTransparency = isOn and 0 or 1
    Instance.new("UICorner", activeBar).CornerRadius = UDim.new(1, 0)

    local lbl = Instance.new("TextLabel", row)
    lbl.Text = labelText
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.Size = UDim2.new(0, 148, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = TEXT_COLOR
    lbl.TextSize = 12
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local bindBg = Instance.new("Frame", row)
    bindBg.Size = UDim2.new(0, 34, 0, 17)
    bindBg.Position = UDim2.new(0, 157, 0, 6)
    bindBg.BackgroundColor3 = RED_DIM
    bindBg.BorderSizePixel = 0
    Instance.new("UICorner", bindBg).CornerRadius = UDim.new(0, 3)
    local bStroke = Instance.new("UIStroke", bindBg)
    bStroke.Color = BORDER_CLR
    bStroke.Thickness = 0.8

    local bindBtn = Instance.new("TextButton", bindBg)
    bindBtn.Size = UDim2.new(1, 0, 1, 0)
    bindBtn.BackgroundTransparency = 1
    bindBtn.TextColor3 = RED_BRIGHT
    bindBtn.TextSize = 9
    bindBtn.Font = Enum.Font.GothamBold
    if featureKey and binds[featureKey] then
        bindBtn.Text = "[" .. shortKey(binds[featureKey]) .. "]"
    else
        bindBtn.Text = "[--]"
    end

    local tBg = Instance.new("Frame", row)
    tBg.Size = UDim2.new(0, 36, 0, 18)
    tBg.Position = UDim2.new(0, 196, 0, 6)
    tBg.BackgroundColor3 = isOn and RED_MAIN or TOGGLE_OFF
    tBg.BorderSizePixel = 0
    Instance.new("UICorner", tBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", tBg)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = isOn and UDim2.new(0, 20, 0, 2) or UDim2.new(0, 2, 0, 2)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function setState(state, silent)
        isOn = state
        if featureKey then Enabled[featureKey] = state end
        TweenService:Create(tBg, TweenInfo.new(0.15), { BackgroundColor3 = state and RED_MAIN or TOGGLE_OFF }):Play()
        TweenService:Create(knob, TweenInfo.new(0.15), {
            Position = state and UDim2.new(0, 20, 0, 2) or UDim2.new(0, 2, 0, 2)
        }):Play()
        TweenService:Create(row, TweenInfo.new(0.15), { BackgroundTransparency = state and 0.3 or 1 }):Play()
        TweenService:Create(activeBar, TweenInfo.new(0.15), { BackgroundTransparency = state and 0 or 1 }):Play()
        if not silent and callback then callback(state) end
    end

    if featureKey then featureSetters[featureKey] = setState end

    local clickBtn = Instance.new("TextButton", tBg)
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.MouseButton1Click:Connect(function() setState(not isOn) end)

    bindBtn.MouseButton1Click:Connect(function()
        if waitingBind then
            waitingBind.btn.Text = waitingBind.prevText
            waitingBind.btn.TextColor3 = RED_BRIGHT
            if waitingBind.key == featureKey then waitingBind = nil; return end
        end
        local prev = bindBtn.Text
        bindBtn.Text = "[?]"
        bindBtn.TextColor3 = Color3.fromRGB(255, 220, 50)
        waitingBind = { btn = bindBtn, prevText = prev, key = featureKey }
        notify("Nacisnij klawisz dla: " .. labelText .. " | ESC = anuluj", 3, Color3.fromRGB(255, 200, 50))
    end)
    bindBtn.MouseEnter:Connect(function()
        TweenService:Create(bindBg, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(155, 22, 22) }):Play()
    end)
    bindBtn.MouseLeave:Connect(function()
        TweenService:Create(bindBg, TweenInfo.new(0.1), { BackgroundColor3 = RED_DIM }):Play()
    end)

    return row, setState
end

local function addSubSlider(parent, labelText, value, yPos, minV, maxV, callback, configKey)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -10, 0, subH)
    row.Position = UDim2.new(0, 5, 0, yPos)
    row.BackgroundColor3 = SUB_BG
    row.BackgroundTransparency = 0.25
    row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
    local connector = Instance.new("Frame", row)
    connector.Size = UDim2.new(0, 1, 0, 6)
    connector.Position = UDim2.new(0, 4, 0, -4)
    connector.BackgroundColor3 = BORDER_CLR
    connector.BackgroundTransparency = 0.4
    connector.BorderSizePixel = 0
    local lbl = Instance.new("TextLabel", row)
    lbl.Text = "-> " .. labelText
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.Size = UDim2.new(0, 65, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(165, 95, 95)
    lbl.TextSize = 10
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    makeSlider(row, 76, 10, 115, value, minV, maxV, callback, configKey)

    return row
end

-- KOLUMNY
local LeftCol = Instance.new("Frame", ContentFrame)
LeftCol.Size = UDim2.new(0, 245, 1, 0)
LeftCol.BackgroundTransparency = 1

local RightCol = Instance.new("Frame", ContentFrame)
RightCol.Size = UDim2.new(0, 245, 1, 0)
RightCol.Position = UDim2.new(0, 250, 0, 0)
RightCol.BackgroundTransparency = 1

local sep = Instance.new("Frame", RightCol)
sep.Size = UDim2.new(0, 1, 1, -10)
sep.Position = UDim2.new(0, -1, 0, 5)
sep.BackgroundColor3 = BORDER_CLR
sep.BackgroundTransparency = 0.4
sep.BorderSizePixel = 0

-- LEWA KOLUMNA - MOVEMENT
makeSectionHeader(LeftCol, "MOVEMENT", 8)
local lY = 38

addRow(LeftCol, "Normal Speed Boost", lY, "SpeedBoost", false, function(s)
    notify("Speed Boost " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH
addSubSlider(LeftCol, "Speed", BoostSpeed, lY, 0, 200, function(v) BoostSpeed = v end, "BoostSpeed")
lY = lY + subH + 3

addRow(LeftCol, "Steal Speed (Carry)", lY, "StealSpeed", false, function(s)
    notify("Steal Speed " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH
addSubSlider(LeftCol, "Speed", StealingSpeedValue, lY, 0, 100, function(v) StealingSpeedValue = v end, "StealingSpeedValue")
lY = lY + subH + 3

addRow(LeftCol, "Low Gravity", lY, "LowGravity", false, function(s)
    if s then startGalaxy() else stopGalaxy() end
    notify("Low Gravity " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH
addSubSlider(LeftCol, "Gravity %", Values.GalaxyGravityPercent, lY, 0, 200, function(v)
    Values.GalaxyGravityPercent = v
    if galaxyEnabled then adjustGalaxyJump() end
end, "GalaxyGravityPercent")
lY = lY + subH + 2
addSubSlider(LeftCol, "Hop Power", Values.HOP_POWER, lY, 0, 200, function(v) Values.HOP_POWER = v end, "HOP_POWER")
lY = lY + subH + 3

addRow(LeftCol, "Spinbot", lY, "Spinbot", false, function(s)
    Enabled.SpinBot = s
    if s then startSpinBot() else stopSpinBot() end
    notify("Spinbot " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH
addSubSlider(LeftCol, "Spin Speed", SpinSpeed, lY, 0, 100, function(v)
    SpinSpeed = v
    if spinBAV then spinBAV.AngularVelocity = Vector3.new(0, v, 0) end
end, "SpinSpeed")
lY = lY + subH + 3

addRow(LeftCol, "Infinite Jump", lY, "InfiniteJump", false, function(s)
    notify("Infinite Jump " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH

-- Anti Ragdoll (domyslnie ON)
do
    local row = Instance.new("Frame", LeftCol)
    row.Size = UDim2.new(1, -10, 0, rowH)
    row.Position = UDim2.new(0, 5, 0, lY)
    row.BackgroundColor3 = ROW_ACTIVE
    row.BackgroundTransparency = 0.3
    row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
    local aBar = Instance.new("Frame", row)
    aBar.Size = UDim2.new(0, 2, 1, -6)
    aBar.Position = UDim2.new(0, 0, 0, 3)
    aBar.BackgroundColor3 = RED_BRIGHT
    aBar.BorderSizePixel = 0
    Instance.new("UICorner", aBar).CornerRadius = UDim.new(1, 0)
    local dot = Instance.new("Frame", row)
    dot.Size = UDim2.new(0, 5, 0, 5)
    dot.Position = UDim2.new(0, 8, 0, 12)
    dot.BackgroundColor3 = RED_BRIGHT
    dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    local lbl = Instance.new("TextLabel", row)
    lbl.Text = "Anti Ragdoll"
    lbl.Position = UDim2.new(0, 17, 0, 0)
    lbl.Size = UDim2.new(0, 136, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = TEXT_COLOR
    lbl.TextSize = 12
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local bBg = Instance.new("Frame", row)
    bBg.Size = UDim2.new(0, 34, 0, 17)
    bBg.Position = UDim2.new(0, 157, 0, 6)
    bBg.BackgroundColor3 = RED_DIM
    bBg.BorderSizePixel = 0
    Instance.new("UICorner", bBg).CornerRadius = UDim.new(0, 3)
    Instance.new("UIStroke", bBg).Color = BORDER_CLR
    local bBtn = Instance.new("TextButton", bBg)
    bBtn.Size = UDim2.new(1, 0, 1, 0)
    bBtn.BackgroundTransparency = 1
    bBtn.Text = "[--]"
    bBtn.TextColor3 = RED_BRIGHT
    bBtn.TextSize = 9
    bBtn.Font = Enum.Font.GothamBold
    local tBg2 = Instance.new("Frame", row)
    tBg2.Size = UDim2.new(0, 36, 0, 18)
    tBg2.Position = UDim2.new(0, 196, 0, 6)
    tBg2.BackgroundColor3 = RED_MAIN
    tBg2.BorderSizePixel = 0
    Instance.new("UICorner", tBg2).CornerRadius = UDim.new(1, 0)
    local knob2 = Instance.new("Frame", tBg2)
    knob2.Size = UDim2.new(0, 14, 0, 14)
    knob2.Position = UDim2.new(0, 20, 0, 2)
    knob2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob2.BorderSizePixel = 0
    Instance.new("UICorner", knob2).CornerRadius = UDim.new(1, 0)
    local arOn = true
    local function setAR(state, silent)
        arOn = state
        Enabled.AntiRagdoll = state
        TweenService:Create(tBg2, TweenInfo.new(0.15), { BackgroundColor3 = state and RED_MAIN or TOGGLE_OFF }):Play()
        TweenService:Create(knob2, TweenInfo.new(0.15), { Position = state and UDim2.new(0, 20, 0, 2) or UDim2.new(0, 2, 0, 2) }):Play()
        TweenService:Create(row, TweenInfo.new(0.15), { BackgroundTransparency = state and 0.3 or 1 }):Play()
        TweenService:Create(aBar, TweenInfo.new(0.15), { BackgroundTransparency = state and 0 or 1 }):Play()
        if not silent then
            if state then startAntiRagdoll() else stopAntiRagdoll() end
            notify("Anti Ragdoll " .. (state and "ON" or "OFF"), 1.5, state and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
        end
    end
    featureSetters["AntiRagdoll"] = setAR
    local c2 = Instance.new("TextButton", tBg2)
    c2.Size = UDim2.new(1, 0, 1, 0)
    c2.BackgroundTransparency = 1
    c2.Text = ""
    c2.MouseButton1Click:Connect(function() setAR(not arOn) end)
    bBtn.MouseButton1Click:Connect(function()
        if waitingBind then
            waitingBind.btn.Text = waitingBind.prevText
            waitingBind.btn.TextColor3 = RED_BRIGHT
            if waitingBind.key == "AntiRagdoll" then waitingBind = nil; return end
        end
        local prev = bBtn.Text
        bBtn.Text = "[?]"
        bBtn.TextColor3 = Color3.fromRGB(255, 220, 50)
        waitingBind = { btn = bBtn, prevText = prev, key = "AntiRagdoll" }
        notify("Nacisnij klawisz dla: Anti Ragdoll | ESC = anuluj", 3, Color3.fromRGB(255, 200, 50))
    end)
end
lY = lY + rowH

addRow(LeftCol, "No Walk Animation", lY, "Unwalk", false, function(s)
    if s then startUnwalk() else stopUnwalk() end
    notify("No Walk " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH

addRow(LeftCol, "Dodge / Float", lY, "Float", false, function(s)
    Enabled.Float = s
    if not s then
        local root = getHRP()
        if root then
            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
        end
    end
    notify("Float " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
lY = lY + rowH
addSubSlider(LeftCol, "Height", FLOAT_HEIGHT, lY, 1, 50, function(v) FLOAT_HEIGHT = v end, "FLOAT_HEIGHT")
lY = lY + subH + 3

-- LEWA KOLUMNA - CONFIG
makeSectionHeader(LeftCol, "CONFIG", lY)
lY = lY + 28

do
    local saveRow = Instance.new("TextButton", LeftCol)
    saveRow.Size = UDim2.new(1, -10, 0, rowH)
    saveRow.Position = UDim2.new(0, 5, 0, lY)
    saveRow.BackgroundColor3 = Color3.fromRGB(20, 60, 15)
    saveRow.BorderSizePixel = 0
    saveRow.Text = " Zapisz Config"
    saveRow.TextColor3 = Color3.fromRGB(160, 255, 140)
    saveRow.TextSize = 12
    saveRow.Font = Enum.Font.GothamBold
    Instance.new("UICorner", saveRow).CornerRadius = UDim.new(0, 4)
    Instance.new("UIStroke", saveRow).Color = Color3.fromRGB(40, 120, 30)
    saveRow.MouseButton1Click:Connect(function()
        saveConfig()
        local orig = saveRow.Text
        saveRow.Text = " Zapisano!"
        saveRow.BackgroundColor3 = Color3.fromRGB(30, 100, 20)
        task.delay(1.5, function()
            saveRow.Text = orig
            saveRow.BackgroundColor3 = Color3.fromRGB(20, 60, 15)
        end)
    end)
    lY = lY + rowH + 3
end

do
    local loadRow = Instance.new("TextButton", LeftCol)
    loadRow.Size = UDim2.new(1, -10, 0, rowH)
    loadRow.Position = UDim2.new(0, 5, 0, lY)
    loadRow.BackgroundColor3 = Color3.fromRGB(15, 20, 60)
    loadRow.BorderSizePixel = 0
    loadRow.Text = " Wczytaj Config"
    loadRow.TextColor3 = Color3.fromRGB(140, 180, 255)
    loadRow.TextSize = 12
    loadRow.Font = Enum.Font.GothamBold
    Instance.new("UICorner", loadRow).CornerRadius = UDim.new(0, 4)
    Instance.new("UIStroke", loadRow).Color = Color3.fromRGB(30, 50, 140)
    loadRow.MouseButton1Click:Connect(function()
        loadConfig()
        local orig = loadRow.Text
        loadRow.Text = " Wczytano!"
        loadRow.BackgroundColor3 = Color3.fromRGB(20, 60, 100)
        task.delay(1.5, function()
            loadRow.Text = orig
            loadRow.BackgroundColor3 = Color3.fromRGB(15, 20, 60)
        end)
    end)
    lY = lY + rowH + 3
end

-- PRAWA KOLUMNA - COMBAT
local rY = 8
makeSectionHeader(RightCol, "COMBAT", rY)
rY = rY + 30

-- AUTO LEFT (bez suwaka speed pod spodem - usunieto)
addRow(RightCol, "Auto Left", rY, "AutoLeft", false, function(s)
    if s then
        toggleAutoLeft()
    else
        patrolMode = "none"
        currentWaypoint = 1
        waitingForCountdownLeft = false
        local root = getHRP()
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        notify("Auto Left OFF", 1.5, Color3.fromRGB(255, 100, 100))
    end
end)
rY = rY + rowH + 3

-- AUTO RIGHT
addRow(RightCol, "Auto Right", rY, "AutoRight", false, function(s)
    if s then
        toggleAutoRight()
    else
        patrolMode = "none"
        currentWaypoint = 1
        waitingForCountdownRight = false
        local root = getHRP()
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        notify("Auto Right OFF", 1.5, Color3.fromRGB(255, 100, 100))
    end
end)
rY = rY + rowH + 3

addRow(RightCol, "Auto Bat", rY, "AutoBat", false, function(s)
    autoBatToggled = s
    notify("Auto Bat " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

addRow(RightCol, "Bat Aimbot", rY, "BatAimbot", false, function(s)
    autoBatToggled = s
    Enabled.BatAimbot = s
    notify("Bat Aimbot " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH
addSubSlider(RightCol, "Hit Range", BAT_RANGE, rY, 1, 30, function(v) BAT_RANGE = v end, "BAT_RANGE")
rY = rY + subH + 3

addRow(RightCol, "Auto Grab", rY, "AutoSteal", false, function(s)
    if s then startAutoSteal() else stopAutoSteal() end
    notify("Auto Grab " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH
addSubSlider(RightCol, "Range", AUTO_STEAL_RADIUS, rY, 1, 50, function(v) AUTO_STEAL_RADIUS = v end, "AUTO_STEAL_RADIUS")
rY = rY + subH + 5

-- PRAWA KOLUMNA - VISUALS
makeSectionHeader(RightCol, "VISUALS", rY)
rY = rY + 30

addRow(RightCol, "Fullbright", rY, "Fullbright", false, function(s)
    if s then enableFullbright() else disableFullbright() end
    notify("Fullbright " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

addRow(RightCol, "Green Sky", rY, "GreenSky", false, function(s)
    Enabled.ShinyGraphics = s
    if s then enableShiny() else disableShiny() end
    notify("Green Sky " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

addRow(RightCol, "X-Ray", rY, "XRay", false, function(s)
    if s then enableXRay() else disableXRay() end
    notify("X-Ray " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

addRow(RightCol, "Optimizer", rY, "Optimizer", false, function(s)
    if s then enableOptimizer() else disableOptimizer() end
    notify("Optimizer " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

addRow(RightCol, "FOV", rY, "FOVToggle", false, function(s)
    workspace.CurrentCamera.FieldOfView = s and fovValue or 70
    notify("FOV " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH
addSubSlider(RightCol, "FOV Value", fovValue, rY, 40, 120, function(v)
    fovValue = v
    if Enabled.FOVToggle then workspace.CurrentCamera.FieldOfView = v end
end, "fovValue")
rY = rY + subH + 5

-- PRAWA KOLUMNA - RECOVERY
makeSectionHeader(RightCol, "RECOVERY", rY)
rY = rY + 30

addRow(RightCol, "Auto Recovery", rY, "RagdollRecovery", false, function(s)
    notify("Auto Recovery " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

local sideRow = Instance.new("Frame", RightCol)
sideRow.Size = UDim2.new(1, -10, 0, 32)
sideRow.Position = UDim2.new(0, 5, 0, rY)
sideRow.BackgroundColor3 = BG_PANEL
sideRow.BorderSizePixel = 0
Instance.new("UICorner", sideRow).CornerRadius = UDim.new(0, 4)
rY = rY + 37

local btnL = Instance.new("TextButton", sideRow)
btnL.Size = UDim2.new(0.33, 0, 1, 0)
btnL.Position = UDim2.new(0, 0, 0, 0)
btnL.BackgroundColor3 = Color3.fromRGB(20, 80, 160)
btnL.BorderSizePixel = 0
btnL.Text = "<- LEFT"
btnL.TextColor3 = Color3.fromRGB(255, 255, 255)
btnL.Font = Enum.Font.GothamBold
btnL.TextSize = 12
Instance.new("UICorner", btnL).CornerRadius = UDim.new(0, 5)

local btnR = Instance.new("TextButton", sideRow)
btnR.Size = UDim2.new(0.33, 0, 1, 0)
btnR.Position = UDim2.new(0.335, 0, 0, 0)
btnR.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
btnR.BorderSizePixel = 0
btnR.Text = "RIGHT ->"
btnR.TextColor3 = TEXT_COLOR
btnR.Font = Enum.Font.GothamBold
btnR.TextSize = 12
Instance.new("UICorner", btnR).CornerRadius = UDim.new(0, 5)

local btnC = Instance.new("TextButton", sideRow)
btnC.Size = UDim2.new(0.33, -2, 1, 0)
btnC.Position = UDim2.new(0.67, 2, 0, 0)
btnC.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
btnC.BorderSizePixel = 0
btnC.Text = " CUSTOM"
btnC.TextColor3 = TEXT_COLOR
btnC.Font = Enum.Font.GothamBold
btnC.TextSize = 10
Instance.new("UICorner", btnC).CornerRadius = UDim.new(0, 5)

local function updateSideBtns()
    btnL.BackgroundColor3 = (RR_side == "left") and Color3.fromRGB(20, 80, 180) or Color3.fromRGB(35, 10, 10)
    btnR.BackgroundColor3 = (RR_side == "right") and Color3.fromRGB(130, 20, 20) or Color3.fromRGB(35, 10, 10)
    btnC.BackgroundColor3 = (RR_side == "custom") and Color3.fromRGB(80, 60, 10) or Color3.fromRGB(35, 10, 10)
    btnL.TextColor3 = (RR_side == "left") and Color3.fromRGB(255, 255, 255) or TEXT_COLOR
    btnR.TextColor3 = (RR_side == "right") and Color3.fromRGB(255, 255, 255) or TEXT_COLOR
    btnC.TextColor3 = (RR_side == "custom") and Color3.fromRGB(255, 220, 80) or TEXT_COLOR
    RR.savedPoint = rrGetActivePoint()
end

btnL.MouseButton1Click:Connect(function() RR_side = "left"; updateSideBtns() end)
btnR.MouseButton1Click:Connect(function() RR_side = "right"; updateSideBtns() end)
btnC.MouseButton1Click:Connect(function() RR_side = "custom"; updateSideBtns() end)
updateSideBtns()

local infoL = Instance.new("Frame", RightCol)
infoL.Size = UDim2.new(1, -10, 0, 26)
infoL.Position = UDim2.new(0, 5, 0, rY)
infoL.BackgroundColor3 = Color3.fromRGB(10, 20, 50)
infoL.BorderSizePixel = 0
Instance.new("UICorner", infoL).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", infoL).Color = Color3.fromRGB(30, 60, 140)
local infoLLbl = Instance.new("TextLabel", infoL)
infoLLbl.Size = UDim2.new(1, -8, 1, 0)
infoLLbl.Position = UDim2.new(0, 6, 0, 0)
infoLLbl.BackgroundTransparency = 1
infoLLbl.Text = string.format("<- LEFT: X%.1f Y%.1f Z%.1f", RR_POINT_LEFT.X, RR_POINT_LEFT.Y, RR_POINT_LEFT.Z)
infoLLbl.TextColor3 = Color3.fromRGB(100, 160, 255)
infoLLbl.Font = Enum.Font.GothamBold
infoLLbl.TextSize = 9
infoLLbl.TextXAlignment = Enum.TextXAlignment.Left
rY = rY + 30

local infoR = Instance.new("Frame", RightCol)
infoR.Size = UDim2.new(1, -10, 0, 26)
infoR.Position = UDim2.new(0, 5, 0, rY)
infoR.BackgroundColor3 = Color3.fromRGB(50, 10, 10)
infoR.BorderSizePixel = 0
Instance.new("UICorner", infoR).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", infoR).Color = Color3.fromRGB(140, 20, 20)
local infoRLbl = Instance.new("TextLabel", infoR)
infoRLbl.Size = UDim2.new(1, -8, 1, 0)
infoRLbl.Position = UDim2.new(0, 6, 0, 0)
infoRLbl.BackgroundTransparency = 1
infoRLbl.Text = string.format("-> RIGHT: X%.1f Y%.1f Z%.1f", RR_POINT_RIGHT.X, RR_POINT_RIGHT.Y, RR_POINT_RIGHT.Z)
infoRLbl.TextColor3 = Color3.fromRGB(255, 120, 100)
infoRLbl.Font = Enum.Font.GothamBold
infoRLbl.TextSize = 9
infoRLbl.TextXAlignment = Enum.TextXAlignment.Left
rY = rY + 30

local savePtBtn = Instance.new("TextButton", RightCol)
savePtBtn.Size = UDim2.new(1, -10, 0, 32)
savePtBtn.Position = UDim2.new(0, 5, 0, rY)
savePtBtn.BackgroundColor3 = Color3.fromRGB(25, 80, 15)
savePtBtn.BorderSizePixel = 0
savePtBtn.Text = " Save Custom Position"
savePtBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
savePtBtn.Font = Enum.Font.GothamBold
savePtBtn.TextSize = 12
Instance.new("UICorner", savePtBtn).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", savePtBtn).Color = Color3.fromRGB(40, 120, 40)
savePtBtn.MouseButton1Click:Connect(function()
    local root = getHRP()
    if not root then
        savePtBtn.Text = " NO CHARACTER"
        task.delay(1.5, function() savePtBtn.Text = " Save Custom Position" end)
        return
    end
    RR.savedPoint = root.Position
    RR_side = "custom"
    updateSideBtns()
    savePtBtn.Text = " SAVED!"
    notify("Custom position saved!", 2, Color3.fromRGB(80, 255, 100))
    task.delay(1.5, function() savePtBtn.Text = " Save Custom Position" end)
end)
rY = rY + 37

local tpBtn = Instance.new("TextButton", RightCol)
tpBtn.Size = UDim2.new(1, -10, 0, 32)
tpBtn.Position = UDim2.new(0, 5, 0, rY)
tpBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 120)
tpBtn.BorderSizePixel = 0
tpBtn.Text = " Teleport to Point"
tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextSize = 12
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", tpBtn).Color = Color3.fromRGB(40, 60, 180)
tpBtn.MouseButton1Click:Connect(function()
    teleportToSavedPoint()
    tpBtn.Text = " TELEPORTED!"
    task.delay(1, function() tpBtn.Text = " Teleport to Point" end)
end)
rY = rY + 37

local cooldownRow = Instance.new("Frame", RightCol)
cooldownRow.Size = UDim2.new(1, -10, 0, 30)
cooldownRow.Position = UDim2.new(0, 5, 0, rY)
cooldownRow.BackgroundColor3 = BG_PANEL
cooldownRow.BorderSizePixel = 0
Instance.new("UICorner", cooldownRow).CornerRadius = UDim.new(0, 5)
local cdLbl = Instance.new("TextLabel", cooldownRow)
cdLbl.Size = UDim2.new(0.58, 0, 1, 0)
cdLbl.Position = UDim2.new(0, 8, 0, 0)
cdLbl.BackgroundTransparency = 1
cdLbl.Text = "Cooldown (s)"
cdLbl.TextColor3 = TEXT_COLOR
cdLbl.Font = Enum.Font.Gotham
cdLbl.TextSize = 11
cdLbl.TextXAlignment = Enum.TextXAlignment.Left
local cdBox = Instance.new("TextBox", cooldownRow)
cdBox.Size = UDim2.new(0.34, 0, 0, 18)
cdBox.Position = UDim2.new(0.63, 0, 0.5, -9)
cdBox.BackgroundColor3 = RED_DIM
cdBox.BorderSizePixel = 0
cdBox.Text = tostring(RR.cooldown)
cdBox.TextColor3 = RED_BRIGHT
cdBox.Font = Enum.Font.GothamBold
cdBox.TextSize = 11
cdBox.ClearTextOnFocus = false
Instance.new("UICorner", cdBox).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", cdBox).Color = RED_MAIN
cdBox:GetPropertyChangedSignal("Text"):Connect(function()
    local v = tonumber(cdBox.Text:gsub(",", "."))
    if v and v >= 0 then RR.cooldown = v end
end)
rY = rY + 34

updateRRUI = function()
    cdBox.Text = tostring(RR.cooldown)
    updateSideBtns()
end

-- PRAWA KOLUMNA - MISC
makeSectionHeader(RightCol, "MISC", rY)
rY = rY + 30

addRow(RightCol, "Player ESP", rY, "PlayerESP", false, function(s)
    if s then enableESP() else disableESP() end
    notify("Player ESP " .. (s and "ON" or "OFF"), 1.5, s and Color3.fromRGB(80, 255, 100) or Color3.fromRGB(255, 100, 100))
end)
rY = rY + rowH

-- INPUT HANDLER
UserInputService.InputBegan:Connect(function(input, processed)
    if waitingBind then
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
            local kc = input.KeyCode
            if kc == Enum.KeyCode.Escape then
                waitingBind.btn.Text = waitingBind.prevText
                waitingBind.btn.TextColor3 = RED_BRIGHT
                waitingBind = nil
                notify("Bind anulowany", 1.5, Color3.fromRGB(180, 180, 180))
                return
            end
            local fk = waitingBind.key
            binds[fk] = kc
            waitingBind.btn.Text = "[" .. shortKey(kc) .. "]"
            waitingBind.btn.TextColor3 = RED_BRIGHT
            waitingBind = nil
            notify("Bind ustawiony: " .. kc.Name, 2, Color3.fromRGB(80, 255, 100))
        end
        return
    end

    if processed then return end

    for fk, kc in pairs(binds) do
        if kc and input.KeyCode == kc then
            if fk == "AutoLeft" then
                toggleAutoLeft()
                break
            elseif fk == "AutoRight" then
                toggleAutoRight()
                break
            elseif featureSetters[fk] then
                local newState = not (Enabled[fk] or false)
                featureSetters[fk](newState)
                break
            end
        end
    end
end)

-- INICJALIZACJA
task.spawn(initializeScanner)

Enabled.AntiRagdoll = true
startAntiRagdoll()

print("[ZXN HUB v2 DELTA+] Zaladowano!")
print(" Delta/Mobile Compatible: brak getconnections/getgenv/writefile")
print(" Config: in-memory (Delta) + plik (Ronix/Synapse)")
print(" COMBAT: Auto Left bez suwaka speed, Auto Right bez suwaka")
print(" Touch/Mobile: przeciaganie GUI dziala na ekranie dotykowym")
