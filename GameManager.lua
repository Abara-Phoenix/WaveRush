
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = ReplicatedStorage

for _, name in ipairs({"NitroRequest", "LandingRequest"}) do
    local remote = Instance.new("RemoteEvent")
    remote.Name = name
    remote.Parent = remotes
end

local function setupPlayer(player)
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    for name, value in pairs({
        Coins = 0,
        Wins = 0
    }) do
        local stat = Instance.new("IntValue")
        stat.Name = name
        stat.Value = value
        stat.Parent = stats
    end

    local nitro = Instance.new("IntValue")
    nitro.Name = "Nitro"
    nitro.Value = 0
    nitro.Parent = player
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
    if not player:FindFirstChild("leaderstats") then
        setupPlayer(player)
    end
end

local nitroRemote = remotes.NitroRequest
local boostCooldown = {}

nitroRemote.OnServerEvent:Connect(function(player)
    local now = os.clock()

    if boostCooldown[player] and now - boostCooldown[player] < 1 then
        return
    end

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not humanoid or not humanoid.SeatPart then
        return
    end

    local nitro = player:FindFirstChild("Nitro")
    if not nitro or nitro.Value <= 0 then
        return
    end

    local root = humanoid.SeatPart.AssemblyRootPart
    if not root then return end

    nitro.Value -= 1
    boostCooldown[player] = now

    root:ApplyImpulse(root.CFrame.LookVector * root.AssemblyMass * 60)
end)

Players.PlayerRemoving:Connect(function(player)
    boostCooldown[player] = nil
end)

print("Wave Rush GameManager loaded")
