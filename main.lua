--//====================================\\--
--//        Made by Gecko              \\--
--//====================================\\--

_G.triggerbot = false

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local Clicked = false

-- Toggle key
UserInputService.InputBegan:Connect(function(Input, GameProcessed)
    if GameProcessed then return end

    if Input.KeyCode == Enum.KeyCode.Z then
        _G.triggerbot = not _G.triggerbot
    end
end)

-- Helper: get humanoid safely
local function getHumanoidFromTarget(target)
    if not target then return nil end

    local parent = target.Parent
    local grandparent = parent and parent.Parent

    return (parent and parent:FindFirstChildOfClass("Humanoid"))
        or (grandparent and grandparent:FindFirstChildOfClass("Humanoid"))
end

-- Helper: check if enemy
local function isEnemy(humanoid)
    local character = humanoid.Parent
    local otherPlayer = Players:GetPlayerFromCharacter(character)

    if not otherPlayer then
        return true -- NPCs = treated as enemies
    end

    return otherPlayer.Team ~= player.Team
end

-- Main loop
RunService.RenderStepped:Connect(function()
    local target = mouse.Target

    if not target then
        if _G.triggerbot and not Clicked then
            mouse1release()
        end
        return
    end

    local humanoid = getHumanoidFromTarget(target)

    if humanoid and humanoid.Health > 0 and _G.triggerbot and isEnemy(humanoid) then
        mouse1press()
        Clicked = false
    elseif _G.triggerbot and not Clicked then
        mouse1release()
    elseif not _G.triggerbot and humanoid then
        Clicked = true
    end
end)
