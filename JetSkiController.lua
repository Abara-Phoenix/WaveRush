
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local MAX_SPEED = 100
local REVERSE_SPEED = 35
local ACCELERATION = 50
local TURN_SPEED = 1.8

local currentSpeed = 0
local currentSeat = nil

RunService.RenderStepped:Connect(function(dt)
    local character = player.Character
    if not character then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local seat = humanoid.SeatPart

    if not seat or not seat:IsA("VehicleSeat") then
        currentSpeed = 0
        currentSeat = nil
        return
    end

    if currentSeat ~= seat then
        currentSeat = seat
        currentSpeed = 0
    end

    local targetSpeed = 0

    if seat.Throttle > 0 then
        targetSpeed = MAX_SPEED
    elseif seat.Throttle < 0 then
        targetSpeed = -REVERSE_SPEED
    end

    currentSpeed += math.clamp(
        targetSpeed - currentSpeed,
        -ACCELERATION * dt,
        ACCELERATION * dt
    )

    local root = seat.AssemblyRootPart
    if not root then return end

    root.AssemblyLinearVelocity =
        root.CFrame.LookVector * currentSpeed
        + Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)

    root.AssemblyAngularVelocity =
        Vector3.new(0, -seat.Steer * TURN_SPEED, 0)
end)

print("Wave Rush JetSkiController loaded")
