-- VLONE HUB V2 MOBILE
-- Safe UI demo

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VLONE_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local purple = Color3.fromRGB(130, 45, 220)
local dark = Color3.fromRGB(20, 20, 27)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 350)
main.Position = UDim2.new(0.5, -155, 0.5, -175)
main.BackgroundColor3 = dark
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = purple
title.Text = "VLONE HUB V2"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = main

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 40)
keyBox.Position = UDim2.fromOffset(15, 65)
keyBox.PlaceholderText = "Enter key..."
keyBox.Text = ""
keyBox.TextSize = 16
keyBox.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 25)
status.Position = UDim2.fromOffset(15, 108)
status.BackgroundTransparency = 1
status.Text = "KEY REQUIRED"
status.TextColor3 = Color3.new(1,1,1)
status.Parent = main

local unlock = Instance.new("TextButton")
unlock.Size = UDim2.new(1, -30, 0, 38)
unlock.Position = UDim2.fromOffset(15, 140)
unlock.Text = "UNLOCK"
unlock.BackgroundColor3 = purple
unlock.TextColor3 = Color3.new(1,1,1)
unlock.Parent = main

local function makeButton(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -30, 0, 35)
    b.Position = UDim2.fromOffset(15, y)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(42, 42, 55)
    b.TextColor3 = Color3.new(1,1,1)
    b.Parent = main
    b.Visible = false
    b.MouseButton1Click:Connect(callback)
    return b
end

local legit = makeButton("LEGIT", 65, function()
    status.Text = "LEGIT TRAINING PROFILE"
end)

local rage = makeButton("RAGE", 108, function()
    status.Text = "PRACTICE PROFILE"
end)

local visuals = makeButton("VISUALS", 151, function()
    status.Text = "VISUAL SETTINGS"
end)

local aim = makeButton("AIM TRAINER", 194, function()
    status.Text = "AIM TRAINER SELECTED"
end)

unlock.MouseButton1Click:Connect(function()
    local key = keyBox.Text

    if key == "VLONE" or key == "vlonetrial" then
        status.Text = "ACCESS GRANTED"
        keyBox.Visible = false
        unlock.Visible = false

        legit.Visible = true
        rage.Visible = true
        visuals.Visible = true
        aim.Visible = true
    else
        status.Text = "INVALID KEY"
    end
end)

print("VLONE HUB V2 loaded")
