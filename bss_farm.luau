--!nocheck
-- ============================================================================
-- ATLAS BSS | Modern Bee Swarm Simulator Automation & Smart Traversal
-- Designed for PC Roblox Executors (English UI, Smooth Tweens, Search, Pathing)
-- ============================================================================

-- Safe cleanup of any previous running instance
do
    local env = (_G :: any)
    if type(env.AtlasBSS_Cleanup) == "function" then
        pcall(env.AtlasBSS_Cleanup)
    end
end

-- ============================================================================
-- 1. Services & Executor Environment Helpers
-- ============================================================================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer

local function safeRef(inst: Instance): Instance
    local ok, fn = pcall(function()
        return (getfenv() :: any).cloneref
    end)
    if ok and type(fn) == "function" then
        local ok2, res = pcall(fn, inst)
        if ok2 and res then
            return res
        end
    end
    return inst
end

local function resolveGuiParent(): Instance
    local ok, gethui = pcall(function()
        return (getfenv() :: any).gethui
    end)
    if ok and type(gethui) == "function" then
        local ok2, hui = pcall(gethui)
        if ok2 and typeof(hui) == "Instance" then
            return hui
        end
    end
    local okCore, coreGui = pcall(function()
        return safeRef(game:GetService("CoreGui"))
    end)
    if okCore and typeof(coreGui) == "Instance" then
        return coreGui
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

-- ============================================================================
-- 2. Configuration & State
-- ============================================================================
local FIELDS: { string } = {
    "Pepper Patch",
    "Coconut Field",
    "Pine Tree Forest",
    "Mountain Top Field",
    "Rose Field",
    "Pumpkin Patch",
    "Cactus Field",
    "Stump Field",
    "Pineapple Patch",
    "Bamboo Field",
    "Spider Field",
    "Strawberry Field",
    "Clover Field",
    "Blue Flower Field",
    "Mushroom Field",
    "Dandelion Field",
    "Sunflower Field",
}

type TokenRule = {
    name: string,
    category: string,
    priority: number,
    enabled: boolean,
    colorHex: string,
}

local TOKEN_RULES: { TokenRule } = {
    { name = "Token Link", category = "Mythic/Chain", priority = 100, enabled = true, colorHex = "#F5A623" },
    { name = "Inspire", category = "Multiplier", priority = 96, enabled = true, colorHex = "#FACC15" },
    { name = "Baby Love", category = "Multiplier", priority = 95, enabled = true, colorHex = "#38BDF8" },
    { name = "Melody", category = "Crit Buff", priority = 92, enabled = true, colorHex = "#E2E8F0" },
    { name = "Bear Morph", category = "Morph", priority = 90, enabled = true, colorHex = "#FB923C" },
    { name = "Precise Mark", category = "Mythic", priority = 88, enabled = true, colorHex = "#A855F7" },
    { name = "Triangulate", category = "Mythic", priority = 86, enabled = true, colorHex = "#818CF8" },
    { name = "Fuzz Bomb", category = "Mythic", priority = 84, enabled = true, colorHex = "#E879F9" },
    { name = "Festive Gift", category = "Event", priority = 82, enabled = true, colorHex = "#F43F5E" },
    { name = "Guiding Star", category = "Event", priority = 80, enabled = true, colorHex = "#38BDF8" },
    { name = "Ticket / Rare Drop", category = "Drops", priority = 78, enabled = true, colorHex = "#FBBF24" },
    { name = "Super / Enzymes / Oil", category = "Materials", priority = 74, enabled = true, colorHex = "#34D399" },
    { name = "Micro-Converter", category = "Utility", priority = 72, enabled = true, colorHex = "#60A5FA" },
    { name = "Focus", category = "Combat/Crit", priority = 68, enabled = true, colorHex = "#22C55E" },
    { name = "Haste", category = "Speed", priority = 66, enabled = true, colorHex = "#F8FAFC" },
    { name = "Red / Blue / White Boost", category = "Boosts", priority = 62, enabled = true, colorHex = "#FB7185" },
    { name = "Pollen / Honey Mark", category = "Marks", priority = 58, enabled = true, colorHex = "#FDE047" },
    { name = "Buzz / Red / Blue Bomb+", category = "Bombs", priority = 52, enabled = true, colorHex = "#94A3B8" },
    { name = "Treats / Fruits / Beans", category = "Items", priority = 46, enabled = true, colorHex = "#A3E635" },
    { name = "Honey Token", category = "Basic", priority = 30, enabled = true, colorHex = "#F59E0B" },
    { name = "Other / Unknown Tokens", category = "Fallback", priority = 20, enabled = true, colorHex = "#64748B" },
}

local Config = {
    enabled = false,
    selectedField = "Pepper Patch",
    autoDig = true,
    autoSprinkler = true,
    bagThreshold = 85,

    usePathfinding = true,
    useRedCannon = true,
    useParachuteFlight = true,
    walkSpeedBoost = 0, -- 0 = native game speed, >0 overrides humanoid WalkSpeed
    antiAfk = true,

    collectTokens = true,
    farmBubbles = true,
    farmPreciseTargets = true,
    farmVectorTriangulate = true,
    farmFuzzyBombs = true,
    tokenMaxDistance = 85,

    autoConvert = true,
    convertWaitExtra = 2.0,
    toggleKey = Enum.KeyCode.RightShift,
}

local Runtime = {
    running = true,
    stateText = "Idle",
    hivePlatform = nil :: BasePart?,
    hivePos = nil :: Vector3?,
    lastSprinklerTime = 0,
    lastCannonTime = 0,
    lastParachuteTap = 0,
    wasRising = false,
    glidingActive = false,
    connections = {} :: { RBXScriptConnection },
    uiVisible = true,
    minimized = false,
}

local function trackConn(conn: RBXScriptConnection): RBXScriptConnection
    table.insert(Runtime.connections, conn)
    return conn
end

-- ============================================================================
-- 3. Character, Stats & Hive / Field Discovery
-- ============================================================================
local function getChar(): (Model?, Humanoid?, BasePart?)
    local char = LocalPlayer.Character
    if not char then
        return nil, nil, nil
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart") :: BasePart?
    if not hum or not root or hum.Health <= 0 then
        return nil, nil, nil
    end
    return char, hum, root
end

local function getPollenInfo(): (number, number, number)
    local core = LocalPlayer:FindFirstChild("CoreStats")
    if not core then
        return 0, 100, 0
    end
    local pollenObj = core:FindFirstChild("Pollen") :: NumberValue?
    local capObj = core:FindFirstChild("Capacity") :: NumberValue?
    local pollen = pollenObj and pollenObj.Value or 0
    local cap = (capObj and capObj.Value > 0) and capObj.Value or 100
    return pollen, cap, math.clamp((pollen / cap) * 100, 0, 100)
end

local function formatShortNumber(n: number): string
    if n >= 1e9 then
        return string.format("%.2fB", n / 1e9)
    elseif n >= 1e6 then
        return string.format("%.2fM", n / 1e6)
    elseif n >= 1e3 then
        return string.format("%.1fK", n / 1e3)
    end
    return tostring(math.floor(n))
end

local function findMyHive(): (BasePart?, Vector3?)
    if Runtime.hivePlatform and Runtime.hivePlatform.Parent then
        return Runtime.hivePlatform, Runtime.hivePos
    end

    local honeycombs = workspace:FindFirstChild("Honeycombs")
    if honeycombs then
        for _, hive in ipairs(honeycombs:GetChildren()) do
            local owner = hive:FindFirstChild("Owner")
            if owner and owner:IsA("ValueBase") then
                local v = (owner :: any).Value
                if v == LocalPlayer or tostring(v) == LocalPlayer.Name then
                    local spawnPos = hive:FindFirstChild("SpawnPos")
                    local pathRef = hive:FindFirstChild("patharrow") or hive:FindFirstChildWhichIsA("BasePart", true)
                    if spawnPos and spawnPos:IsA("CFrameValue") then
                        Runtime.hivePos = spawnPos.Value.Position
                    elseif pathRef and pathRef:IsA("BasePart") then
                        Runtime.hivePos = pathRef.Position
                    end
                    if pathRef and pathRef:IsA("BasePart") then
                        Runtime.hivePlatform = pathRef
                    end
                    if Runtime.hivePos then
                        return Runtime.hivePlatform, Runtime.hivePos
                    end
                end
            end
        end
    end

    local platforms = workspace:FindFirstChild("HivePlatforms")
    if platforms then
        for _, plat in ipairs(platforms:GetChildren()) do
            local playerRef = plat:FindFirstChild("PlayerRef")
            if playerRef and playerRef:IsA("ValueBase") and tostring((playerRef :: any).Value) == LocalPlayer.Name then
                local part = plat:IsA("BasePart") and plat or plat:FindFirstChildWhichIsA("BasePart")
                if part and part:IsA("BasePart") then
                    Runtime.hivePlatform = part
                    Runtime.hivePos = part.Position + Vector3.new(0, 3, 0)
                    return Runtime.hivePlatform, Runtime.hivePos
                end
            end
        end
    end

    return nil, nil
end

local function getFieldPart(fieldName: string): BasePart?
    local zones = workspace:FindFirstChild("FlowerZones")
    if not zones then
        return nil
    end
    local zone = zones:FindFirstChild(fieldName)
    if zone and zone:IsA("BasePart") then
        return zone
    elseif zone then
        return zone:FindFirstChildWhichIsA("BasePart")
    end
    return nil
end

local function isInsideField(pos: Vector3, fieldPart: BasePart, margin: number?): boolean
    local pad = margin or 6
    local localPos = fieldPart.CFrame:PointToObjectSpace(pos)
    local half = fieldPart.Size * 0.5
    return math.abs(localPos.X) <= (half.X + pad) and math.abs(localPos.Z) <= (half.Z + pad)
end

-- ============================================================================
-- 4. Token Classifier & Priority Scorer
-- ============================================================================
local TEXTURE_TOKEN_MAP: { [string]: string } = {}

local function buildDynamicTextureMap()
    -- Attempt to read AbilityTokens / EggTypes / Collectible names safely from ReplicatedStorage if exposed
    local ok = pcall(function()
        for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
            if desc:IsA("Decal") or desc:IsA("ImageLabel") then
                local tex = (desc :: any).Texture or (desc :: any).Image
                if type(tex) == "string" and tex ~= "" then
                    local id = string.match(tex, "%d+")
                    if id and desc.Parent then
                        TEXTURE_TOKEN_MAP[id] = desc.Parent.Name
                    end
                end
            end
        end
    end)
    if not ok then
        return
    end
end

task.spawn(buildDynamicTextureMap)

local function classifyToken(tokenPart: BasePart): (string, number, boolean)
    local label = tokenPart.Name
    local decal = tokenPart:FindFirstChild("FrontDecal") or tokenPart:FindFirstChildOfClass("Decal")
    if decal and decal:IsA("Decal") and decal.Texture ~= "" then
        local texId = string.match(decal.Texture, "%d+")
        if texId and TEXTURE_TOKEN_MAP[texId] then
            label = TEXTURE_TOKEN_MAP[texId]
        end
    end

    local lower = string.lower(label)
    local matchedRule: TokenRule? = nil

    for _, rule in ipairs(TOKEN_RULES) do
        local rLower = string.lower(rule.name)
        if string.find(lower, "link", 1, true) and string.find(rLower, "token link", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "inspire", 1, true) and string.find(rLower, "inspire", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "baby", 1, true) and string.find(rLower, "baby love", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "melody", 1, true) and string.find(rLower, "melody", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "bear", 1, true) and string.find(rLower, "bear morph", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "precise", 1, true) and string.find(rLower, "precise", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "triang", 1, true) and string.find(rLower, "triangulate", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "fuzz", 1, true) and string.find(rLower, "fuzz", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "festive", 1, true) and string.find(rLower, "festive", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "ticket", 1, true) and string.find(rLower, "ticket", 1, true) then
            matchedRule = rule
            break
        elseif (string.find(lower, "enzyme", 1, true) or string.find(lower, "oil", 1, true) or string.find(lower, "smoothie", 1, true)) and string.find(rLower, "enzymes", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "micro", 1, true) and string.find(rLower, "micro", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "focus", 1, true) and string.find(rLower, "focus", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "haste", 1, true) and string.find(rLower, "haste", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "boost", 1, true) and string.find(rLower, "boosts", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "mark", 1, true) and string.find(rLower, "mark", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "bomb", 1, true) and string.find(rLower, "bomb+", 1, true) then
            matchedRule = rule
            break
        elseif (string.find(lower, "treat", 1, true) or string.find(lower, "berry", 1, true) or string.find(lower, "bean", 1, true)) and string.find(rLower, "treats", 1, true) then
            matchedRule = rule
            break
        elseif string.find(lower, "honey", 1, true) and string.find(rLower, "honey token", 1, true) then
            matchedRule = rule
            break
        end
    end

    if not matchedRule then
        -- Color-based heuristic fallback for standard BSS token discs
        local c = tokenPart.Color
        if c.G > 0.75 and c.R < 0.45 and c.B < 0.45 then
            matchedRule = TOKEN_RULES[14] -- Focus / green buff
        elseif c.R > 0.85 and c.G > 0.75 and c.B > 0.75 then
            matchedRule = TOKEN_RULES[15] -- Haste / Melody white token
        elseif c.R > 0.8 and c.G > 0.55 and c.B < 0.25 then
            matchedRule = TOKEN_RULES[20] -- Honey Token
        else
            matchedRule = TOKEN_RULES[#TOKEN_RULES] -- Fallback
        end
    end

    return matchedRule.name, matchedRule.priority, matchedRule.enabled
end

-- ============================================================================
-- 5. Smart Movement: Nearest Pathfinding, Red Cannon & Peak Parachute Flight
-- ============================================================================
local function pressSpaceTap()
    -- Double-tap / air-space trigger to deploy or close Parachute / Glider cleanly
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.wait(0.04)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
end

local function updateParachuteSteering(hum: Humanoid, root: BasePart, targetPos: Vector3)
    if not Config.useParachuteFlight then
        return
    end
    local state = hum:GetState()
    local inAir = (state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping)
    local velY = root.AssemblyLinearVelocity.Y

    if not inAir then
        Runtime.wasRising = false
        Runtime.glidingActive = false
        return
    end

    if velY > 4 then
        Runtime.wasRising = true
    end

    -- Check ground clearance so we don't toggle glider right on landing
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    if LocalPlayer.Character then
        rayParams.FilterDescendantsInstances = { LocalPlayer.Character }
    end
    local ray = workspace:Raycast(root.Position, Vector3.new(0, -14, 0), rayParams)
    local highEnough = (ray == nil) or ((root.Position.Y - ray.Position.Y) > 7.5)

    -- Ideal timing: at peak jump / cannon apex when vertical velocity crosses downward
    if Runtime.wasRising and velY <= 2.0 and highEnough and not Runtime.glidingActive then
        if (os.clock() - Runtime.lastParachuteTap) > 0.65 then
            Runtime.lastParachuteTap = os.clock()
            Runtime.glidingActive = true
            pressSpaceTap()
        end
    end

    -- Steer smoothly in the air toward the target position
    local flatDir = Vector3.new(targetPos.X - root.Position.X, 0, targetPos.Z - root.Position.Z)
    if flatDir.Magnitude > 2 then
        hum:Move(flatDir.Unit, false)
    end
end

local function findRedCannon(): BasePart?
    local toys = workspace:FindFirstChild("Toys")
    if not toys then
        return nil
    end
    local cannon = toys:FindFirstChild("Red Cannon")
    if cannon then
        local plat = cannon:FindFirstChild("Platform") or cannon:FindFirstChildWhichIsA("BasePart")
        if plat and plat:IsA("BasePart") then
            return plat
        end
    end
    return nil
end

local function fireRedCannon(cannonPart: BasePart): boolean
    local _, hum, root = getChar()
    if not hum or not root then
        return false
    end

    Runtime.stateText = "Heading to Red Cannon"
    local dist = (root.Position - cannonPart.Position).Magnitude
    if dist > 8 then
        local path = PathfindingService:CreatePath({
            AgentRadius = 2.5,
            AgentHeight = 5,
            AgentCanJump = true,
            WaypointSpacing = 6,
        })
        local ok = pcall(function()
            path:ComputeAsync(root.Position, cannonPart.Position)
        end)
        if ok and path.Status == Enum.PathStatus.Success then
            for _, wp in ipairs(path:GetWaypoints()) do
                if not Config.enabled or not Runtime.running then
                    return false
                end
                if wp.Action == Enum.PathWaypointAction.Jump then
                    hum.Jump = true
                end
                hum:MoveTo(wp.Position)
                local t0 = os.clock()
                while (root.Position - wp.Position).Magnitude > 4.5 and (os.clock() - t0) < 2.5 do
                    if not Config.enabled then
                        return false
                    end
                    task.wait(0.05)
                end
            end
        else
            hum:MoveTo(cannonPart.Position)
            task.wait(math.clamp(dist / 24, 0.3, 2.5))
        end
    end

    if (root.Position - cannonPart.Position).Magnitude <= 14 then
        Runtime.lastCannonTime = os.clock()
        Runtime.wasRising = true
        Runtime.glidingActive = false
        -- Trigger ToyEvent or press E
        local fired = pcall(function()
            local events = ReplicatedStorage:FindFirstChild("Events")
            local toyEvent = events and events:FindFirstChild("ToyEvent")
            if toyEvent and toyEvent:IsA("RemoteEvent") then
                toyEvent:FireServer("Red Cannon")
            end
        end)
        pcall(function()
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.06)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        end)
        return fired
    end
    return false
end

local function navigateTo(targetPos: Vector3, stopDist: number?, allowCannon: boolean?)
    local _, hum, root = getChar()
    if not hum or not root then
        return false
    end
    local reach = stopDist or 5.5
    local totalDist = (root.Position - targetPos).Magnitude
    if totalDist <= reach then
        return true
    end

    -- Optional Red Cannon launch for long-distance travel across the map
    if allowCannon and Config.useRedCannon and totalDist > 165 and (os.clock() - Runtime.lastCannonTime) > 8 then
        local cannon = findRedCannon()
        if cannon and (root.Position - cannon.Position).Magnitude < totalDist * 0.75 then
            if fireRedCannon(cannon) then
                local flyStart = os.clock()
                Runtime.stateText = "Parachute Flight"
                while (os.clock() - flyStart) < 7.0 and Config.enabled and Runtime.running do
                    local _, h2, r2 = getChar()
                    if not h2 or not r2 then
                        break
                    end
                    updateParachuteSteering(h2, r2, targetPos)
                    local flatDist = Vector3.new(targetPos.X - r2.Position.X, 0, targetPos.Z - r2.Position.Z).Magnitude
                    if flatDist < 22 and h2:GetState() ~= Enum.HumanoidStateType.Freefall then
                        break
                    end
                    task.wait(0.05)
                end
            end
        end
    end

    _, hum, root = getChar()
    if not hum or not root then
        return false
    end
    if (root.Position - targetPos).Magnitude <= reach then
        return true
    end

    if Config.usePathfinding and (root.Position - targetPos).Magnitude > 18 then
        local path = PathfindingService:CreatePath({
            AgentRadius = 2.2,
            AgentHeight = 5.0,
            AgentCanJump = true,
            WaypointSpacing = 7,
        })
        local ok = pcall(function()
            path:ComputeAsync(root.Position, targetPos)
        end)
        if ok and path.Status == Enum.PathStatus.Success then
            local wps = path:GetWaypoints()
            for idx = 2, #wps do
                if not Config.enabled or not Runtime.running then
                    return false
                end
                local wp = wps[idx]
                if wp.Action == Enum.PathWaypointAction.Jump then
                    hum.Jump = true
                end
                hum:MoveTo(wp.Position)
                local stepTimer = os.clock()
                while (root.Position - wp.Position).Magnitude > 4.2 and (os.clock() - stepTimer) < 2.2 do
                    if not Config.enabled or not Runtime.running then
                        return false
                    end
                    updateParachuteSteering(hum, root, targetPos)
                    task.wait(0.05)
                end
            end
            return (root.Position - targetPos).Magnitude <= (reach + 4)
        end
    end

    -- Direct walk fallback (also jumps if stuck on terrain lip & steers glider if airborne)
    hum:MoveTo(targetPos)
    local directTimer = os.clock()
    local lastPos = root.Position
    while (root.Position - targetPos).Magnitude > reach and (os.clock() - directTimer) < 4.5 do
        if not Config.enabled or not Runtime.running then
            return false
        end
        updateParachuteSteering(hum, root, targetPos)
        if (os.clock() - directTimer) > 0.7 and (root.Position - lastPos).Magnitude < 1.0 then
            hum.Jump = true
            lastPos = root.Position
        end
        task.wait(0.06)
    end
    return (root.Position - targetPos).Magnitude <= (reach + 4)
end

-- ============================================================================
-- 6. Combat/Farming Mechanics: Dig, Sprinkler, Hive Convert, Targets
-- ============================================================================
local function performDig()
    if not Config.autoDig then
        return
    end
    local char = LocalPlayer.Character
    if not char then
        return
    end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function()
            tool:Activate()
        end)
    else
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.02)
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end)
    end
end

local function placeSprinklerIfNeeded(fieldPart: BasePart)
    if not Config.autoSprinkler or (os.clock() - Runtime.lastSprinklerTime) < 6.0 then
        return
    end
    local hasMine = false
    local gadgets = workspace:FindFirstChild("Gadgets")
    if gadgets then
        for _, g in ipairs(gadgets:GetChildren()) do
            if string.find(string.lower(g.Name), "sprinkler", 1, true) then
                local posPart = g:IsA("BasePart") and g or g:FindFirstChildWhichIsA("BasePart")
                if posPart and posPart:IsA("BasePart") and isInsideField(posPart.Position, fieldPart, 10) then
                    hasMine = true
                    break
                end
            end
        end
    end
    if not hasMine then
        Runtime.lastSprinklerTime = os.clock()
        pcall(function()
            local events = ReplicatedStorage:FindFirstChild("Events")
            local cmd = events and events:FindFirstChild("PlayerActivesCommand")
            if cmd and cmd:IsA("RemoteEvent") then
                cmd:FireServer({ Name = "Sprinkler Builder" })
            end
        end)
    end
end

local function convertAtHive()
    local _, hivePos = findMyHive()
    if not hivePos then
        Runtime.stateText = "Hive not found!"
        task.wait(1)
        return
    end

    Runtime.stateText = "Returning to Hive"
    navigateTo(hivePos, 6.0, true)

    Runtime.stateText = "Converting Pollen"
    pcall(function()
        local events = ReplicatedStorage:FindFirstChild("Events")
        local hiveCmd = events and events:FindFirstChild("PlayerHiveCommand")
        if hiveCmd and hiveCmd:IsA("RemoteEvent") then
            hiveCmd:FireServer("ToggleHoneyMaking")
        end
    end)

    local startWait = os.clock()
    while Config.enabled and Runtime.running and (os.clock() - startWait) < 90 do
        local pollen, _, _ = getPollenInfo()
        if pollen <= 0 then
            task.wait(Config.convertWaitExtra)
            break
        end
        local _, _, root = getChar()
        if root and (root.Position - hivePos).Magnitude > 14 then
            navigateTo(hivePos, 6.0, false)
        end
        task.wait(0.35)
    end
end

local function findBestFieldObjective(fieldPart: BasePart): (Vector3?, string)
    local _, _, root = getChar()
    if not root then
        return nil, "Waiting for character"
    end

    local bestPos: Vector3? = nil
    local bestScore = -1e9
    local bestLabel = "Collecting"

    -- 1. Special Bee Mechanics in workspace.Particles
    local particles = workspace:FindFirstChild("Particles")
    if particles then
        for _, obj in ipairs(particles:GetChildren()) do
            local pPos: Vector3? = nil
            if obj:IsA("BasePart") then
                pPos = obj.Position
            elseif obj:IsA("Model") then
                local pp = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                if pp and pp:IsA("BasePart") then
                    pPos = pp.Position
                end
            end
            if pPos and isInsideField(pPos, fieldPart, 12) then
                local dist = (root.Position - pPos).Magnitude
                if obj.Name == "Crosshair" and Config.farmPreciseTargets then
                    local score = 140 - dist * 0.6
                    if score > bestScore then
                        bestScore = score
                        bestPos = pPos
                        bestLabel = "Precise Target"
                    end
                elseif obj.Name == "Triangle" and Config.farmVectorTriangulate then
                    local score = 132 - dist * 0.6
                    if score > bestScore then
                        bestScore = score
                        bestPos = pPos
                        bestLabel = "Vector Triangulate"
                    end
                elseif obj.Name == "Bubble" and Config.farmBubbles then
                    local score = 115 - dist * 0.7
                    if score > bestScore then
                        bestScore = score
                        bestPos = pPos
                        bestLabel = "Popping Bubble"
                    end
                elseif obj.Name == "DustBunnyInstance" and Config.farmFuzzyBombs then
                    local score = 110 - dist * 0.7
                    if score > bestScore then
                        bestScore = score
                        bestPos = pPos
                        bestLabel = "Fuzzy Bomb"
                    end
                end
            end
        end
    end

    -- 2. Ability & Collectible Tokens in workspace.Collectibles
    if Config.collectTokens then
        local collectibles = workspace:FindFirstChild("Collectibles")
        if collectibles then
            for _, tok in ipairs(collectibles:GetChildren()) do
                if tok:IsA("BasePart") and tok.Transparency < 0.85 then
                    local dist = (root.Position - tok.Position).Magnitude
                    if dist <= Config.tokenMaxDistance and isInsideField(tok.Position, fieldPart, 10) then
                        local tName, prio, enabled = classifyToken(tok)
                        if enabled then
                            local score = prio - (dist * 0.55)
                            if score > bestScore then
                                bestScore = score
                                bestPos = tok.Position
                                bestLabel = "Token: " .. tName
                            end
                        end
                    end
                end
            end
        end
    end

    return bestPos, bestLabel
end

-- ============================================================================
-- 7. Sleek Modern UI ("ATLAS BSS") with Logo, Smooth Tweens & Search
-- ============================================================================
local uiParent = resolveGuiParent()
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AtlasBSS_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = uiParent

local THEME = {
    bg = Color3.fromRGB(14, 17, 23),
    sidebar = Color3.fromRGB(18, 22, 30),
    card = Color3.fromRGB(22, 27, 37),
    cardHover = Color3.fromRGB(28, 34, 46),
    amber = Color3.fromRGB(245, 166, 35),
    amberGlow = Color3.fromRGB(255, 200, 90),
    cyan = Color3.fromRGB(56, 189, 248),
    purple = Color3.fromRGB(168, 85, 247),
    text = Color3.fromRGB(241, 245, 249),
    subtext = Color3.fromRGB(148, 163, 184),
    stroke = Color3.fromRGB(45, 55, 72),
    green = Color3.fromRGB(34, 197, 94),
    red = Color3.fromRGB(239, 68, 68),
}

local function tweenObj(obj: Instance, info: TweenInfo, props: { [string]: any }): Tween
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

local TWEEN_FAST = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TWEEN_MED = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(760, 490)
MainFrame.Position = UDim2.new(0.5, -380, 0.5, -245)
MainFrame.BackgroundColor3 = THEME.bg
MainFrame.BackgroundTransparency = 0.04
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = MainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = THEME.amber
mainStroke.Thickness = 1.4
mainStroke.Transparency = 0.25
mainStroke.Parent = MainFrame

-- Smooth entrance scale/fade
MainFrame.Size = UDim2.fromOffset(730, 465)
MainFrame.BackgroundTransparency = 0.4
tweenObj(MainFrame, TWEEN_MED, { Size = UDim2.fromOffset(760, 490), BackgroundTransparency = 0.04 })

-- Top Header Bar
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 56)
Header.BackgroundColor3 = THEME.sidebar
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, 0, 0, 1)
headerLine.Position = UDim2.new(0, 0, 1, -1)
headerLine.BackgroundColor3 = THEME.stroke
headerLine.BorderSizePixel = 0
headerLine.Parent = Header

-- Geometric Vector Honeycomb + Bee Crystal Logo
local LogoBox = Instance.new("Frame")
LogoBox.Size = UDim2.fromOffset(36, 36)
LogoBox.Position = UDim2.new(0, 14, 0.5, -18)
LogoBox.BackgroundColor3 = Color3.fromRGB(32, 26, 16)
LogoBox.Parent = Header
Instance.new("UICorner", LogoBox).CornerRadius = UDim.new(0, 9)
local logoStroke = Instance.new("UIStroke")
logoStroke.Color = THEME.amber
logoStroke.Thickness = 1.4
logoStroke.Parent = LogoBox

-- Inner rotated diamond + wing stripes representing Atlas Bee emblem
local LogoCore = Instance.new("Frame")
LogoCore.Size = UDim2.fromOffset(16, 16)
LogoCore.Position = UDim2.new(0.5, -8, 0.5, -8)
LogoCore.Rotation = 45
LogoCore.BackgroundColor3 = THEME.amber
LogoCore.Parent = LogoBox
Instance.new("UICorner", LogoCore).CornerRadius = UDim.new(0, 3)

local LogoGrad = Instance.new("UIGradient")
LogoGrad.Color = ColorSequence.new(THEME.amberGlow, Color3.fromRGB(217, 119, 6))
LogoGrad.Rotation = 45
LogoGrad.Parent = LogoCore

local WingL = Instance.new("Frame")
WingL.Size = UDim2.fromOffset(8, 5)
WingL.Position = UDim2.new(0, 3, 0, 8)
WingL.Rotation = -25
WingL.BackgroundColor3 = THEME.cyan
WingL.BackgroundTransparency = 0.25
WingL.Parent = LogoBox
Instance.new("UICorner", WingL).CornerRadius = UDim.new(1, 0)

local WingR = Instance.new("Frame")
WingR.Size = UDim2.fromOffset(8, 5)
WingR.Position = UDim2.new(1, -11, 0, 8)
WingR.Rotation = 25
WingR.BackgroundColor3 = THEME.cyan
WingR.BackgroundTransparency = 0.25
WingR.Parent = LogoBox
Instance.new("UICorner", WingR).CornerRadius = UDim.new(1, 0)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.fromOffset(145, 24)
TitleLabel.Position = UDim2.new(0, 60, 0, 8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "ATLAS BSS"
TitleLabel.TextColor3 = THEME.text
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local SubLabel = Instance.new("TextLabel")
SubLabel.Size = UDim2.fromOffset(150, 14)
SubLabel.Position = UDim2.new(0, 60, 0, 32)
SubLabel.BackgroundTransparency = 1
SubLabel.Font = Enum.Font.Gotham
SubLabel.Text = "Smart Automation Suite"
SubLabel.TextColor3 = THEME.amber
SubLabel.TextSize = 11
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.Parent = Header

-- Search Input in Header
local SearchBoxFrame = Instance.new("Frame")
SearchBoxFrame.Size = UDim2.fromOffset(290, 32)
SearchBoxFrame.Position = UDim2.new(0.5, -110, 0.5, -16)
SearchBoxFrame.BackgroundColor3 = THEME.card
SearchBoxFrame.Parent = Header
Instance.new("UICorner", SearchBoxFrame).CornerRadius = UDim.new(0, 8)
local searchStroke = Instance.new("UIStroke")
searchStroke.Color = THEME.stroke
searchStroke.Thickness = 1
searchStroke.Parent = SearchBoxFrame

local SearchInput = Instance.new("TextBox")
SearchInput.Size = UDim2.new(1, -20, 1, 0)
SearchInput.Position = UDim2.fromOffset(10, 0)
SearchInput.BackgroundTransparency = 1
SearchInput.Font = Enum.Font.Gotham
SearchInput.PlaceholderText = "Search features, fields, tokens..."
SearchInput.PlaceholderColor3 = THEME.subtext
SearchInput.Text = ""
SearchInput.TextColor3 = THEME.text
SearchInput.TextSize = 12
SearchInput.TextXAlignment = Enum.TextXAlignment.Left
SearchInput.ClearTextOnFocus = false
SearchInput.Parent = SearchBoxFrame

trackConn(SearchInput.Focused:Connect(function()
    tweenObj(searchStroke, TWEEN_FAST, { Color = THEME.amber })
end))
trackConn(SearchInput.FocusLost:Connect(function()
    tweenObj(searchStroke, TWEEN_FAST, { Color = THEME.stroke })
end))

-- Header Minimize & Close Buttons
local function makeHeaderBtn(text: string, offsetX: number, hoverColor: Color3): TextButton
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(28, 28)
    btn.Position = UDim2.new(1, offsetX, 0.5, -14)
    btn.BackgroundColor3 = THEME.card
    btn.Font = Enum.Font.GothamBold
    btn.Text = text
    btn.TextColor3 = THEME.subtext
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = Header
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    trackConn(btn.MouseEnter:Connect(function()
        tweenObj(btn, TWEEN_FAST, { BackgroundColor3 = hoverColor, TextColor3 = THEME.text })
    end))
    trackConn(btn.MouseLeave:Connect(function()
        tweenObj(btn, TWEEN_FAST, { BackgroundColor3 = THEME.card, TextColor3 = THEME.subtext })
    end))
    return btn
end

local MinBtn = makeHeaderBtn("-", -72, THEME.cardHover)
local CloseBtn = makeHeaderBtn("X", -38, THEME.red)

-- Dragging Logic (Smooth)
do
    local dragging = false
    local dragStart = Vector2.zero
    local startPos = MainFrame.Position

    trackConn(Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end))
end

-- Left Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 190, 1, -56)
Sidebar.Position = UDim2.new(0, 0, 0, 56)
Sidebar.BackgroundColor3 = THEME.sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local sideLine = Instance.new("Frame")
sideLine.Size = UDim2.new(0, 1, 1, 0)
sideLine.Position = UDim2.new(1, -1, 0, 0)
sideLine.BackgroundColor3 = THEME.stroke
sideLine.BorderSizePixel = 0
sideLine.Parent = Sidebar

local NavList = Instance.new("Frame")
NavList.Size = UDim2.new(1, -20, 0, 230)
NavList.Position = UDim2.fromOffset(10, 14)
NavList.BackgroundTransparency = 1
NavList.Parent = Sidebar
local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 6)
navLayout.Parent = NavList

-- Live Status Card at bottom-left of Sidebar
local StatusCard = Instance.new("Frame")
StatusCard.Size = UDim2.new(1, -20, 0, 118)
StatusCard.Position = UDim2.new(0, 10, 1, -128)
StatusCard.BackgroundColor3 = THEME.card
StatusCard.Parent = Sidebar
Instance.new("UICorner", StatusCard).CornerRadius = UDim.new(0, 10)
local statusStroke = Instance.new("UIStroke")
statusStroke.Color = THEME.stroke
statusStroke.Parent = StatusCard

local StatusHeader = Instance.new("TextLabel")
StatusHeader.Size = UDim2.new(1, -16, 0, 16)
StatusHeader.Position = UDim2.fromOffset(10, 8)
StatusHeader.BackgroundTransparency = 1
StatusHeader.Font = Enum.Font.GothamBold
StatusHeader.Text = "LIVE STATUS"
StatusHeader.TextColor3 = THEME.subtext
StatusHeader.TextSize = 10
StatusHeader.TextXAlignment = Enum.TextXAlignment.Left
StatusHeader.Parent = StatusCard

local StatusFieldLbl = Instance.new("TextLabel")
StatusFieldLbl.Size = UDim2.new(1, -16, 0, 16)
StatusFieldLbl.Position = UDim2.fromOffset(10, 28)
StatusFieldLbl.BackgroundTransparency = 1
StatusFieldLbl.Font = Enum.Font.GothamMedium
StatusFieldLbl.Text = "Field: Pepper Patch"
StatusFieldLbl.TextColor3 = THEME.text
StatusFieldLbl.TextSize = 12
StatusFieldLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusFieldLbl.Parent = StatusCard

local StatusPollenLbl = Instance.new("TextLabel")
StatusPollenLbl.Size = UDim2.new(1, -16, 0, 16)
StatusPollenLbl.Position = UDim2.fromOffset(10, 48)
StatusPollenLbl.BackgroundTransparency = 1
StatusPollenLbl.Font = Enum.Font.Gotham
StatusPollenLbl.Text = "Pollen: 0 / 0 (0%)"
StatusPollenLbl.TextColor3 = THEME.subtext
StatusPollenLbl.TextSize = 11
StatusPollenLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusPollenLbl.Parent = StatusCard

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -20, 0, 6)
BarBg.Position = UDim2.fromOffset(10, 70)
BarBg.BackgroundColor3 = THEME.bg
BarBg.Parent = StatusCard
Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = THEME.amber
BarFill.Parent = BarBg
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local StatusStateLbl = Instance.new("TextLabel")
StatusStateLbl.Size = UDim2.new(1, -30, 0, 18)
StatusStateLbl.Position = UDim2.fromOffset(10, 88)
StatusStateLbl.BackgroundTransparency = 1
StatusStateLbl.Font = Enum.Font.GothamMedium
StatusStateLbl.Text = "State: Idle"
StatusStateLbl.TextColor3 = THEME.amberGlow
StatusStateLbl.TextSize = 11
StatusStateLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusStateLbl.Parent = StatusCard

local StateDot = Instance.new("Frame")
StateDot.Size = UDim2.fromOffset(8, 8)
StateDot.Position = UDim2.new(1, -18, 0, 93)
StateDot.BackgroundColor3 = THEME.subtext
StateDot.Parent = StatusCard
Instance.new("UICorner", StateDot).CornerRadius = UDim.new(1, 0)

-- Main Content Area
local ContentHost = Instance.new("Frame")
ContentHost.Size = UDim2.new(1, -190, 1, -56)
ContentHost.Position = UDim2.new(0, 190, 0, 56)
ContentHost.BackgroundTransparency = 1
ContentHost.Parent = MainFrame

-- Component Builders (Searchable Elements Registry)
type SearchableItem = {
    frame: GuiObject,
    tabName: string,
    keywords: string,
}
local searchableItems: { SearchableItem } = {}
local tabPages: { [string]: ScrollingFrame } = {}
local tabButtons: { [string]: TextButton } = {}
local activeTab = "Farming"

local function switchTab(tabName: string)
    activeTab = tabName
    for name, page in pairs(tabPages) do
        page.Visible = (name == tabName)
    end
    for name, btn in pairs(tabButtons) do
        local isSel = (name == tabName)
        tweenObj(btn, TWEEN_FAST, {
            BackgroundColor3 = isSel and Color3.fromRGB(48, 36, 18) or THEME.sidebar,
            TextColor3 = isSel and THEME.amberGlow or THEME.subtext,
        })
        local ind = btn:FindFirstChild("Indicator") :: Frame?
        if ind then
            tweenObj(ind, TWEEN_FAST, { BackgroundTransparency = isSel and 0 or 1 })
        end
    end
end

local function createTab(name: string): ScrollingFrame
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.BackgroundColor3 = THEME.sidebar
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "   " .. name
    btn.TextColor3 = THEME.subtext
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = NavList
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local ind = Instance.new("Frame")
    ind.Name = "Indicator"
    ind.Size = UDim2.new(0, 3, 0, 20)
    ind.Position = UDim2.new(0, 2, 0.5, -10)
    ind.BackgroundColor3 = THEME.amber
    ind.BackgroundTransparency = 1
    ind.Parent = btn
    Instance.new("UICorner", ind).CornerRadius = UDim.new(1, 0)

    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, -24, 1, -20)
    page.Position = UDim2.fromOffset(12, 10)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = THEME.amber
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = ContentHost

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.Parent = page

    tabPages[name] = page
    tabButtons[name] = btn

    trackConn(btn.MouseButton1Click:Connect(function()
        SearchInput.Text = ""
        switchTab(name)
    end))
    return page
end

local function createSectionCard(parent: ScrollingFrame, title: string, accentColor: Color3?): Frame
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -6, 0, 0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    card.BackgroundColor3 = THEME.card
    card.Parent = parent
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

    local st = Instance.new("UIStroke")
    st.Color = accentColor or THEME.stroke
    st.Thickness = 1
    st.Transparency = accentColor and 0.2 or 0
    st.Parent = card

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 12)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 14)
    pad.PaddingRight = UDim.new(0, 14)
    pad.Parent = card

    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 8)
    lay.Parent = card

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, 0, 0, 20)
    hdr.BackgroundTransparency = 1
    hdr.Font = Enum.Font.GothamBold
    hdr.Text = title
    hdr.TextColor3 = accentColor or THEME.text
    hdr.TextSize = 14
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.Parent = card

    return card
end

local function addToggle(card: Frame, tabName: string, label: string, initial: boolean, accent: Color3?, onChange: (boolean) -> ())
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundTransparency = 1
    row.Parent = card

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -56, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.Text = label
    lbl.TextColor3 = THEME.text
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local pill = Instance.new("TextButton")
    pill.Size = UDim2.fromOffset(44, 22)
    pill.Position = UDim2.new(1, -44, 0.5, -11)
    pill.BackgroundColor3 = initial and (accent or THEME.amber) or THEME.stroke
    pill.Text = ""
    pill.AutoButtonColor = false
    pill.Parent = row
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.Position = initial and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local val = initial
    local function setState(newVal: boolean)
        val = newVal
        tweenObj(pill, TWEEN_FAST, { BackgroundColor3 = val and (accent or THEME.amber) or THEME.stroke })
        tweenObj(knob, TWEEN_FAST, { Position = val and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8) })
        onChange(val)
    end

    trackConn(pill.MouseButton1Click:Connect(function()
        setState(not val)
    end))

    table.insert(searchableItems, {
        frame = row,
        tabName = tabName,
        keywords = string.lower(label),
    })
end

local function addSlider(card: Frame, tabName: string, label: string, minV: number, maxV: number, initial: number, suffix: string, onChange: (number) -> ())
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 44)
    box.BackgroundTransparency = 1
    box.Parent = card

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.7, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.Text = label
    lbl.TextColor3 = THEME.text
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = box

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.3, 0, 0, 18)
    valLbl.Position = UDim2.new(0.7, 0, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.Text = tostring(initial) .. suffix
    valLbl.TextColor3 = THEME.amber
    valLbl.TextSize = 12
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = box

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, 0, 0, 8)
    track.Position = UDim2.fromOffset(0, 26)
    track.BackgroundColor3 = THEME.bg
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = box
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    local frac0 = math.clamp((initial - minV) / math.max(1, maxV - minV), 0, 1)
    fill.Size = UDim2.new(frac0, 0, 1, 0)
    fill.BackgroundColor3 = THEME.amber
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local sliding = false
    local function applyX(absX: number)
        local rel = math.clamp((absX - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local v = math.floor(minV + rel * (maxV - minV) + 0.5)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        valLbl.Text = tostring(v) .. suffix
        onChange(v)
    end

    trackConn(track.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = true
            applyX(inp.Position.X)
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(inp)
        if sliding and inp.UserInputType == Enum.UserInputType.MouseMovement then
            applyX(inp.Position.X)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = false
        end
    end))

    table.insert(searchableItems, {
        frame = box,
        tabName = tabName,
        keywords = string.lower(label),
    })
end

-- Build 5 Tabs
local pageFarm = createTab("Farming")
local pageMove = createTab("Movement")
local pageTokens = createTab("Tokens & Bees")
local pageHive = createTab("Hive & Tools")
local pageSettings = createTab("Settings")

-- Tab 1: Farming
local cardMainFarm = createSectionCard(pageFarm, "Field & Farming")
addToggle(cardMainFarm, "Farming", "Enable Auto Farm (Master Switch)", Config.enabled, THEME.green, function(v)
    Config.enabled = v
end)
addToggle(cardMainFarm, "Farming", "Auto Dig (Equipped Collector)", Config.autoDig, THEME.amber, function(v)
    Config.autoDig = v
end)
addToggle(cardMainFarm, "Farming", "Auto Place Sprinkler", Config.autoSprinkler, THEME.amber, function(v)
    Config.autoSprinkler = v
end)
addSlider(cardMainFarm, "Farming", "Bag Capacity Convert Threshold", 20, 100, Config.bagThreshold, "%", function(v)
    Config.bagThreshold = v
end)

local cardFields = createSectionCard(pageFarm, "Select Farming Field")
local fieldButtons: { [string]: TextButton } = {}
for _, fName in ipairs(FIELDS) do
    local fBtn = Instance.new("TextButton")
    fBtn.Size = UDim2.new(1, 0, 0, 28)
    fBtn.BackgroundColor3 = (fName == Config.selectedField) and Color3.fromRGB(48, 36, 18) or THEME.bg
    fBtn.Font = Enum.Font.GothamMedium
    fBtn.Text = "  " .. fName
    fBtn.TextColor3 = (fName == Config.selectedField) and THEME.amberGlow or THEME.text
    fBtn.TextSize = 12
    fBtn.TextXAlignment = Enum.TextXAlignment.Left
    fBtn.AutoButtonColor = false
    fBtn.Parent = cardFields
    Instance.new("UICorner", fBtn).CornerRadius = UDim.new(0, 6)
    fieldButtons[fName] = fBtn

    trackConn(fBtn.MouseButton1Click:Connect(function()
        Config.selectedField = fName
        StatusFieldLbl.Text = "Field: " .. fName
        for name, b in pairs(fieldButtons) do
            local sel = (name == fName)
            tweenObj(b, TWEEN_FAST, {
                BackgroundColor3 = sel and Color3.fromRGB(48, 36, 18) or THEME.bg,
                TextColor3 = sel and THEME.amberGlow or THEME.text,
            })
        end
    end))

    table.insert(searchableItems, {
        frame = fBtn,
        tabName = "Farming",
        keywords = string.lower(fName .. " field"),
    })
end

-- Tab 2: Movement
local cardNav = createSectionCard(pageMove, "Smart Navigation & Flight", THEME.cyan)
addToggle(cardNav, "Movement", "Nearest Pathfinding (Obstacle Avoidance)", Config.usePathfinding, THEME.cyan, function(v)
    Config.usePathfinding = v
end)
addToggle(cardNav, "Movement", "Use Red Cannon (Long Distance)", Config.useRedCannon, THEME.amber, function(v)
    Config.useRedCannon = v
end)
addToggle(cardNav, "Movement", "Parachute / Glider Peak Flight (Auto Space + Steer)", Config.useParachuteFlight, THEME.cyan, function(v)
    Config.useParachuteFlight = v
end)
addSlider(cardNav, "Movement", "WalkSpeed Override (0 = Game Default)", 0, 90, Config.walkSpeedBoost, "", function(v)
    Config.walkSpeedBoost = v
end)

-- Tab 3: Tokens & Bees
local cardBees = createSectionCard(pageTokens, "Bee Mechanics", THEME.purple)
addToggle(cardBees, "Tokens & Bees", "Collect Ability & Loot Tokens", Config.collectTokens, THEME.amber, function(v)
    Config.collectTokens = v
end)
addToggle(cardBees, "Tokens & Bees", "Farm Bubbles (Bubble Bee / Pop Star)", Config.farmBubbles, THEME.cyan, function(v)
    Config.farmBubbles = v
end)
addToggle(cardBees, "Tokens & Bees", "Farm Precise Bee Targets (Crosshairs)", Config.farmPreciseTargets, THEME.purple, function(v)
    Config.farmPreciseTargets = v
end)
addToggle(cardBees, "Tokens & Bees", "Farm Vector Bee Triangulate (Triangles)", Config.farmVectorTriangulate, THEME.purple, function(v)
    Config.farmVectorTriangulate = v
end)
addToggle(cardBees, "Tokens & Bees", "Farm Fuzzy Bombs (DustBunnies)", Config.farmFuzzyBombs, THEME.purple, function(v)
    Config.farmFuzzyBombs = v
end)
addSlider(cardBees, "Tokens & Bees", "Max Token Scan Distance", 25, 140, Config.tokenMaxDistance, " studs", function(v)
    Config.tokenMaxDistance = v
end)

local cardPrio = createSectionCard(pageTokens, "Token Priority Ranking (Highest First)")
for idx, rule in ipairs(TOKEN_RULES) do
    local pRow = Instance.new("Frame")
    pRow.Size = UDim2.new(1, 0, 0, 30)
    pRow.BackgroundColor3 = THEME.bg
    pRow.Parent = cardPrio
    Instance.new("UICorner", pRow).CornerRadius = UDim.new(0, 7)

    local badge = Instance.new("TextLabel")
    badge.Size = UDim2.fromOffset(28, 20)
    badge.Position = UDim2.new(0, 6, 0.5, -10)
    badge.BackgroundColor3 = Color3.fromRGB(36, 42, 54)
    badge.Font = Enum.Font.GothamBold
    badge.Text = tostring(idx)
    badge.TextColor3 = THEME.amber
    badge.TextSize = 11
    badge.Parent = pRow
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)

    local tLbl = Instance.new("TextLabel")
    tLbl.Size = UDim2.new(1, -140, 1, 0)
    tLbl.Position = UDim2.fromOffset(42, 0)
    tLbl.BackgroundTransparency = 1
    tLbl.Font = Enum.Font.GothamMedium
    tLbl.Text = string.format("%s  (%s)", rule.name, rule.category)
    tLbl.TextColor3 = THEME.text
    tLbl.TextSize = 12
    tLbl.TextXAlignment = Enum.TextXAlignment.Left
    tLbl.Parent = pRow

    local prioLbl = Instance.new("TextLabel")
    prioLbl.Size = UDim2.fromOffset(42, 20)
    prioLbl.Position = UDim2.new(1, -94, 0.5, -10)
    prioLbl.BackgroundTransparency = 1
    prioLbl.Font = Enum.Font.GothamBold
    prioLbl.Text = "P:" .. tostring(rule.priority)
    prioLbl.TextColor3 = THEME.cyan
    prioLbl.TextSize = 11
    prioLbl.Parent = pRow

    local enBtn = Instance.new("TextButton")
    enBtn.Size = UDim2.fromOffset(42, 20)
    enBtn.Position = UDim2.new(1, -48, 0.5, -10)
    enBtn.BackgroundColor3 = rule.enabled and THEME.green or THEME.stroke
    enBtn.Font = Enum.Font.GothamBold
    enBtn.Text = rule.enabled and "ON" or "OFF"
    enBtn.TextColor3 = THEME.text
    enBtn.TextSize = 10
    enBtn.AutoButtonColor = false
    enBtn.Parent = pRow
    Instance.new("UICorner", enBtn).CornerRadius = UDim.new(0, 5)

    trackConn(enBtn.MouseButton1Click:Connect(function()
        rule.enabled = not rule.enabled
        enBtn.Text = rule.enabled and "ON" or "OFF"
        tweenObj(enBtn, TWEEN_FAST, { BackgroundColor3 = rule.enabled and THEME.green or THEME.stroke })
    end))

    table.insert(searchableItems, {
        frame = pRow,
        tabName = "Tokens & Bees",
        keywords = string.lower(rule.name .. " " .. rule.category .. " token priority"),
    })
end

-- Tab 4: Hive & Tools
local cardHive = createSectionCard(pageHive, "Hive & Conversion")
addToggle(cardHive, "Hive & Tools", "Auto Return & Convert at My Hive", Config.autoConvert, THEME.amber, function(v)
    Config.autoConvert = v
end)
addSlider(cardHive, "Hive & Tools", "Post-Convert Wait (Seconds)", 0, 8, math.floor(Config.convertWaitExtra), "s", function(v)
    Config.convertWaitExtra = v
end)

local LocateHiveBtn = Instance.new("TextButton")
LocateHiveBtn.Size = UDim2.new(1, 0, 0, 32)
LocateHiveBtn.BackgroundColor3 = Color3.fromRGB(48, 36, 18)
LocateHiveBtn.Font = Enum.Font.GothamBold
LocateHiveBtn.Text = "Scan / Detect My Hive Platform"
LocateHiveBtn.TextColor3 = THEME.amberGlow
LocateHiveBtn.TextSize = 12
LocateHiveBtn.AutoButtonColor = false
LocateHiveBtn.Parent = cardHive
Instance.new("UICorner", LocateHiveBtn).CornerRadius = UDim.new(0, 7)
trackConn(LocateHiveBtn.MouseButton1Click:Connect(function()
    Runtime.hivePlatform = nil
    Runtime.hivePos = nil
    local _, pos = findMyHive()
    LocateHiveBtn.Text = pos and string.format("Hive Found: (%.0f, %.0f, %.0f)", pos.X, pos.Y, pos.Z) or "Hive Not Claimed Yet!"
end))

-- Tab 5: Settings
local cardSettings = createSectionCard(pageSettings, "General & Executor Settings")
addToggle(cardSettings, "Settings", "Anti-AFK (Prevent 20-Min Idle Kick)", Config.antiAfk, THEME.green, function(v)
    Config.antiAfk = v
end)

local KeyHint = Instance.new("TextLabel")
KeyHint.Size = UDim2.new(1, 0, 0, 26)
KeyHint.BackgroundTransparency = 1
KeyHint.Font = Enum.Font.Gotham
KeyHint.Text = "Press [RightShift] anytime to Show / Hide ATLAS BSS UI."
KeyHint.TextColor3 = THEME.subtext
KeyHint.TextSize = 12
KeyHint.TextXAlignment = Enum.TextXAlignment.Left
KeyHint.Parent = cardSettings

switchTab("Farming")

-- Live Search Filter across active/all tabs
trackConn(SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower((SearchInput.Text:gsub("^%s+", ""):gsub("%s+$", "")))
    if q == "" then
        for _, item in ipairs(searchableItems) do
            item.frame.Visible = true
        end
        switchTab(activeTab)
        return
    end
    local bestTab: string? = nil
    for _, item in ipairs(searchableItems) do
        local match = string.find(item.keywords, q, 1, true) ~= nil
        item.frame.Visible = match
        if match and not bestTab then
            bestTab = item.tabName
        end
    end
    if bestTab and bestTab ~= activeTab then
        switchTab(bestTab)
    end
end))

-- Minimize / Close / RightShift Keybind
trackConn(MinBtn.MouseButton1Click:Connect(function()
    Runtime.minimized = not Runtime.minimized
    Sidebar.Visible = not Runtime.minimized
    ContentHost.Visible = not Runtime.minimized
    tweenObj(MainFrame, TWEEN_MED, { Size = Runtime.minimized and UDim2.fromOffset(760, 56) or UDim2.fromOffset(760, 490) })
end))

local function cleanupAll()
    Runtime.running = false
    Config.enabled = false
    for _, c in ipairs(Runtime.connections) do
        pcall(function()
            c:Disconnect()
        end)
    end
    table.clear(Runtime.connections)
    if ScreenGui and ScreenGui.Parent then
        ScreenGui:Destroy()
    end
end
(_G :: any).AtlasBSS_Cleanup = cleanupAll

trackConn(CloseBtn.MouseButton1Click:Connect(cleanupAll))

trackConn(UserInputService.InputBegan:Connect(function(inp, gameProcessed)
    if not gameProcessed and inp.KeyCode == Config.toggleKey then
        Runtime.uiVisible = not Runtime.uiVisible
        MainFrame.Visible = Runtime.uiVisible
    end
end))

-- Anti-AFK Listener
trackConn(LocalPlayer.Idled:Connect(function()
    if Config.antiAfk then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end
end))

-- ============================================================================
-- 8. Live UI Status Loop & Main Automation Loop
-- ============================================================================
task.spawn(function()
    while Runtime.running do
        local pollen, cap, pct = getPollenInfo()
        StatusFieldLbl.Text = "Field: " .. Config.selectedField
        StatusPollenLbl.Text = string.format("Pollen: %s / %s (%.0f%%)", formatShortNumber(pollen), formatShortNumber(cap), pct)
        tweenObj(BarFill, TWEEN_FAST, { Size = UDim2.new(pct / 100, 0, 1, 0) })
        StatusStateLbl.Text = "State: " .. Runtime.stateText
        StateDot.BackgroundColor3 = Config.enabled and THEME.green or THEME.subtext
        task.wait(0.25)
    end
end)

task.spawn(function()
    findMyHive()
    while Runtime.running do
        if not Config.enabled then
            Runtime.stateText = "Idle"
            task.wait(0.2)
            continue
        end

        local _, hum, root = getChar()
        if not hum or not root then
            Runtime.stateText = "Respawning..."
            task.wait(0.5)
            continue
        end

        if Config.walkSpeedBoost > 0 then
            hum.WalkSpeed = Config.walkSpeedBoost
        end

        local _, _, pct = getPollenInfo()
        if Config.autoConvert and pct >= Config.bagThreshold then
            convertAtHive()
            continue
        end

        local fieldPart = getFieldPart(Config.selectedField)
        if not fieldPart then
            Runtime.stateText = "Field not found"
            task.wait(0.5)
            continue
        end

        if not isInsideField(root.Position, fieldPart, 8) then
            Runtime.stateText = "Moving to " .. Config.selectedField
            navigateTo(fieldPart.Position + Vector3.new(0, 4, 0), 10, true)
            continue
        end

        placeSprinklerIfNeeded(fieldPart)
        performDig()

        local objPos, objLabel = findBestFieldObjective(fieldPart)
        if objPos then
            Runtime.stateText = objLabel
            hum:MoveTo(objPos)
        else
            Runtime.stateText = "Farming " .. Config.selectedField
            local jitter = Vector3.new(math.random(-14, 14), 0, math.random(-14, 14))
            local wander = fieldPart.Position + jitter
            if (root.Position - wander).Magnitude > 6 then
                hum:MoveTo(wander)
            end
        end

        task.wait(0.14)
    end
end)
