
-- VARO PVP HUB
-- Roblox LuaU | Delta | Mobile
-- UI and local training configuration

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VARO_PVP_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local state = {
    Legit = {
        Enabled = false,
        FOV = 90,
        Smoothness = 50,
        Distance = 150
    },
    Rage = {
        Enabled = false,
        FOV = 180,
        Smoothness = 100,
        Distance = 300
    },
    Visuals = {
        HUD = true,
        ShowStats = true,
        ShowDistance = true
    }
}

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(390, 310)
main.Position = UDim2.new(0.5, -195, 0.5, -155)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(125, 45, 255)
stroke.Thickness = 2
stroke.Parent = main

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(27, 20, 42)
header.Text = "VARO PVP  |  DELTA HUB"
header.TextColor3 = Color3.new(1, 1, 1)
header.TextSize = 17
header.Font = Enum.Font.GothamBold
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 12)

-- Mobile dragging
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(0, 48)
sidebar.Size = UDim2.new(0, 105, 1, -48)
sidebar.BackgroundColor3 = Color3.fromRGB(20, 19, 29)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(115, 55)
content.Size = UDim2.new(1, -125, 1, -65)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = content

local function clear()
    for _, v in ipairs(content:GetChildren()) do
        if v:IsA("GuiObject") then
            v:Destroy()
        end
    end
end

local function label(text)
    local obj = Instance.new("TextLabel")
    obj.Size = UDim2.new(1, -5, 0, 30)
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = Color3.fromRGB(220, 210, 255)
    obj.TextSize = 14
    obj.Font = Enum.Font.GothamBold
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = content
    return obj
end

local function toggle(text, initial, callback)
    local enabled = initial

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(34, 30, 45)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 13
    button.Font = Enum.Font.Gotham
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    local function update()
        button.Text = text .. "  [" ..
            (enabled and "ON" or "OFF") .. "]"

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(91, 40, 160)
            or Color3.fromRGB(34, 30, 45)
    end

    update()

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
        callback(enabled)
    end)
end

local function slider(text, min, max, initial, callback)
    label(text .. ": " .. initial)

    local value = initial

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 35)
    button.BackgroundColor3 = Color3.fromRGB(45, 35, 60)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = "−       " .. value .. "       +"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        value = value + 5
        if value > max then value = min end

        button.Text = "−       " .. value .. "       +"
        callback(value)
    end)
end

local function show_legit()
    clear()
    label("LEGIT CONFIGURATION")

    toggle("Training Profile", state.Legit.Enabled,
        function(v) state.Legit.Enabled = v end)

    slider("Training FOV", 30, 180, state.Legit.FOV,
        function(v) state.Legit.FOV = v end)

    slider("Smoothness", 0, 100, state.Legit.Smoothness,
        function(v) state.Legit.Smoothness = v end)

    slider("Training Distance", 50, 500, state.Legit.Distance,
        function(v) state.Legit.Distance = v end)
end

local function show_rage()
    clear()
    label("RAGE CONFIGURATION")

    toggle("Training Profile", state.Rage.Enabled,
        function(v) state.Rage.Enabled = v end)

    slider("Training FOV", 30, 180, state.Rage.FOV,
        function(v) state.Rage.FOV = v end)

    slider("Sensitivity", 0, 100, state.Rage.Smoothness,
        function(v) state.Rage.Smoothness = v end)

    slider("Training Distance", 50, 500, state.Rage.Distance,
        function(v) state.Rage.Distance = v end)
end

local function show_visuals()
    clear()
    label("VISUAL SETTINGS")

    toggle("HUD", state.Visuals.HUD,
        function(v) state.Visuals.HUD = v end)

    toggle("Statistics", state.Visuals.ShowStats,
        function(v) state.Visuals.ShowStats = v end)

    toggle("Distance Display", state.Visuals.ShowDistance,
        function(v) state.Visuals.ShowDistance = v end)
end

local function tab(name, position, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 0, 38)
    button.Position = UDim2.fromOffset(5, position)
    button.BackgroundColor3 = Color3.fromRGB(40, 30, 55)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)
end

tab("LEGIT", 8, show_legit)
tab("RAGE", 52, show_rage)
tab("VISUALS", 96, show_visuals)

show_legit()
