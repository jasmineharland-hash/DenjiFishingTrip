--[[
    DENJI FISHING TRIP
    Fisch / Delta Mobile UI starter

    IMPORTANT:
    This file creates a mobile-friendly menu only. It does NOT automate
    quests, fishing, item collection, or reward claiming. Those actions
    require verified game-specific logic and are intentionally not faked.

    To use: execute this file in your own Roblox experience executor.
    A custom Denji background image requires a Roblox asset ID you own
    or have permission to use. Replace BACKGROUND_IMAGE below if desired.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local GUI_NAME = "DenjiFishingTrip"
local BACKGROUND_IMAGE = "" -- Optional: rbxassetid://YOUR_IMAGE_ID

local old = playerGui:FindFirstChild(GUI_NAME)
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(300, 370)
main.Position = UDim2.new(0.5, -150, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(19, 17, 20)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(150, 43, 54)
stroke.Thickness = 1.5
stroke.Parent = main

local background = Instance.new("ImageLabel")
background.Name = "DenjiBackground"
background.BackgroundTransparency = 1
background.Size = UDim2.fromScale(1, 1)
background.Image = BACKGROUND_IMAGE
background.ImageTransparency = 0.82
background.ScaleType = Enum.ScaleType.Crop
background.Parent = main
Instance.new("UICorner", background).CornerRadius = UDim.new(0, 14)

local tint = Instance.new("Frame")
tint.Size = UDim2.fromScale(1, 1)
tint.BackgroundColor3 = Color3.fromRGB(15, 13, 16)
tint.BackgroundTransparency = 0.18
tint.BorderSizePixel = 0
tint.Parent = main
Instance.new("UICorner", tint).CornerRadius = UDim.new(0, 14)

local function label(parent, name, text, size, position, font, color)
    local item = Instance.new("TextLabel")
    item.Name = name
    item.BackgroundTransparency = 1
    item.Text = text
    item.TextSize = size
    item.Position = position
    item.Size = UDim2.new(1, -20, 0, 28)
    item.Font = font or Enum.Font.Gotham
    item.TextColor3 = color or Color3.fromRGB(240, 235, 237)
    item.TextXAlignment = Enum.TextXAlignment.Center
    item.Parent = parent
    return item
end

label(tint, "Title", "DENJI FISHING TRIP", 20, UDim2.fromOffset(10, 12), Enum.Font.GothamBlack, Color3.fromRGB(232, 76, 87))
label(tint, "Subtitle", "FISCH  •  DELTA MOBILE", 10, UDim2.fromOffset(10, 40), Enum.Font.GothamBold, Color3.fromRGB(190, 177, 182))

local status = label(tint, "Status", "STATUS: UI READY  |  AUTOMATION NOT CONNECTED", 10, UDim2.fromOffset(10, 70), Enum.Font.Gotham, Color3.fromRGB(255, 210, 145))
status.TextWrapped = true
status.Size = UDim2.new(1, -20, 0, 34)

local features = {
    "NPC QUESTS (NON-ANGLER)",
    "FISCHMAS 3 OBJECTIVES",
    "CHALLENGES",
    "CREW TASKS",
    "CLAIM REWARDS",
}

local toggles = {}
for index, feature in ipairs(features) do
    local button = Instance.new("TextButton")
    button.Name = "Toggle" .. index
    button.Size = UDim2.new(1, -28, 0, 38)
    button.Position = UDim2.fromOffset(14, 112 + (index - 1) * 44)
    button.BackgroundColor3 = Color3.fromRGB(48, 40, 45)
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Text = feature .. "  [OFF]"
    button.TextColor3 = Color3.fromRGB(245, 238, 240)
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = tint
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local enabled = false
    toggles[feature] = false
    button.Activated:Connect(function()
        enabled = not enabled
        toggles[feature] = enabled
        button.Text = feature .. (enabled and "  [ON]" or "  [OFF]")
        button.BackgroundColor3 = enabled and Color3.fromRGB(125, 38, 51) or Color3.fromRGB(48, 40, 45)
        status.Text = "UI DEMO ONLY  |  QUEST ACTIONS ARE NOT CONNECTED"
    end)
end

local close = Instance.new("TextButton")
close.Name = "Close"
close.Size = UDim2.new(0.48, -8, 0, 34)
close.Position = UDim2.new(0, 14, 1, -42)
close.BackgroundColor3 = Color3.fromRGB(125, 38, 51)
close.BorderSizePixel = 0
close.Text = "CLOSE"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 12
close.Font = Enum.Font.GothamBold
close.Parent = tint
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
close.Activated:Connect(function() gui:Destroy() end)

local minimize = Instance.new("TextButton")
minimize.Name = "Minimize"
minimize.Size = UDim2.new(0.48, -8, 0, 34)
minimize.Position = UDim2.new(0.52, -6, 1, -42)
minimize.BackgroundColor3 = Color3.fromRGB(58, 49, 55)
minimize.BorderSizePixel = 0
minimize.Text = "MINIMIZE"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.TextSize = 12
minimize.Font = Enum.Font.GothamBold
minimize.Parent = tint
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    for _, child in ipairs(tint:GetChildren()) do
        if child ~= minimize and child ~= close and child:IsA("GuiObject") then
            child.Visible = not minimized
        end
    end
    for _, child in ipairs(main:GetChildren()) do
        if child ~= tint and child:IsA("GuiObject") then child.Visible = not minimized end
    end
    main.Size = minimized and UDim2.fromOffset(300, 52) or UDim2.fromOffset(300, 370)
    minimize.Text = minimized and "OPEN" or "MINIMIZE"
    close.Visible = not minimized
    minimize.Position = minimized and UDim2.new(1, -86, 0, 9) or UDim2.new(0.52, -6, 1, -42)
end)

-- Touch and mouse dragging via the title area.
local dragging = false
local dragInput, dragStart, startPosition
local title = tint:FindFirstChild("Title")
if title then
    title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
end

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
    end
end)

print("Denji Fishing Trip UI loaded. Quest automation is not implemented.")
