
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local nitroRemote = ReplicatedStorage
    :WaitForChild("Remotes")
    :WaitForChild("NitroRequest")

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.LeftShift then
        nitroRemote:FireServer()
    end
end)

print("Wave Rush NitroController loaded")
