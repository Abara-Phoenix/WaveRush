
local Players = game:GetService("Players")
local checkpoints = workspace:WaitForChild("Checkpoints")

local progress = {}

local function getPlayer(hit)
    local model = hit:FindFirstAncestorOfClass("Model")
    if not model then return nil end

    local humanoid = model:FindFirstChildOfClass("Humanoid")

    if humanoid then
        return Players:GetPlayerFromCharacter(model)
    end

    local seat = model:FindFirstChildWhichIsA("VehicleSeat", true)

    if seat and seat.Occupant then
        return Players:GetPlayerFromCharacter(seat.Occupant.Parent)
    end

    return nil
end

local function connectCheckpoint(checkpoint)
    checkpoint.Touched:Connect(function(hit)
        local player = getPlayer(hit)
        if not player then return end

        local number = tonumber(checkpoint.Name)
        if not number then return end

        local expected = (progress[player] or 0) + 1
        if number ~= expected then return end

        progress[player] = number

        if number == 5 then
            progress[player] = 0

            local stats = player:FindFirstChild("leaderstats")
            if stats then
                stats.Coins.Value += 100
                stats.Wins.Value += 1
            end

            print(player.Name .. " finished Wave Rush!")
        end
    end)
end

for _, checkpoint in ipairs(checkpoints:GetChildren()) do
    if checkpoint:IsA("BasePart") then
        connectCheckpoint(checkpoint)
    end
end

Players.PlayerRemoving:Connect(function(player)
    progress[player] = nil
end)

print("Wave Rush RaceManager loaded")
