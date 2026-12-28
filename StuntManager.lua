
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage
    :WaitForChild("Remotes")
    :WaitForChild("LandingRequest")

local cooldowns = {}

remote.OnServerEvent:Connect(function(player)
    local now = os.clock()

    if cooldowns[player] and now - cooldowns[player] < 5 then
        return
    end

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not humanoid or not humanoid.SeatPart then
        return
    end

    local nitro = player:FindFirstChild("Nitro")
    if not nitro then return end

    cooldowns[player] = now
    nitro.Value = math.clamp(nitro.Value + 1, 0, 3)

    print(player.Name .. " earned Nitro!")
end)

Players.PlayerRemoving:Connect(function(player)
    cooldowns[player] = nil
end)

print("Wave Rush StuntManager loaded")
