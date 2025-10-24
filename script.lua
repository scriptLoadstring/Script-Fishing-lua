-- Script : Interface de téléportation + Noclip
-- À placer dans StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

--[[ =========================
        INTERFACE GUI
========================= ]]--

-- Création du ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TeleportMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Création de la Frame
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 400)
Frame.Position = UDim2.new(0.5, -150, 0.5, -200)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BackgroundTransparency = 0.2
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 15)
frameCorner.Parent = Frame

-- Titre
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Title.BackgroundTransparency = 0.3
Title.Text = "Script Fishing!"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextScaled = true
Title.Parent = Frame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = Title

-- Données des îles
local islands = {
    {"Nuclear Island", Vector3.new(-7336.7, 92.1, 121.8)},
    {"Desert Island", Vector3.new(-7682.7, 90.8, -712.7)},
    {"Magma Island", Vector3.new(-7901.8, 93.4, -1697.7)},
    {"Underwater", Vector3.new(-6143.9, 99.7, -1714.4)},
    {"Death Island", Vector3.new(-6144.6, 91.8, -1031.8)},
    {"North Island", Vector3.new(-6582.1, 95.0, -202.7)},
    {"Candy Island", Vector3.new(-6876.8, 90.9, -1558.9)},
    {"Green Island", Vector3.new(-6977.3, 92.5, -808.6)},
}

local teleportButtons = {}

-- Création des boutons de téléportation
for i, data in ipairs(islands) do
    local name = data[1]
    local position = data[2]

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.new(0, 10, 0, 40 + (i - 1) * 45)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = name
    button.Font = Enum.Font.SourceSansBold
    button.TextScaled = true
    button.Parent = Frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 10)
    buttonCorner.Parent = button

    button.MouseButton1Click:Connect(function()
        local character = player.Character or player.CharacterAdded:Wait()
        local hrp = character:WaitForChild("HumanoidRootPart")
        hrp.CFrame = CFrame.new(position)
    end)

    table.insert(teleportButtons, button)
end

-- Bouton fermer
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextScaled = true
CloseButton.Parent = Frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    Frame.Visible = false
end)

-- Bouton minimiser/maximiser
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(0, 5, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.SourceSansBold
MinimizeButton.TextScaled = true
MinimizeButton.Parent = Frame

local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 10)
minimizeCorner.Parent = MinimizeButton

local minimize = false

local function toggleMinimize()
    minimize = not minimize
    Frame.BackgroundTransparency = minimize and 1 or 0.2
    for _, button in ipairs(teleportButtons) do
        button.Visible = not minimize
    end
    -- CloseButton reste visible
end

MinimizeButton.MouseButton1Click:Connect(toggleMinimize)

--[[ =========================
        NOCLIP AUTOMATIQUE
========================= ]]--

RunService.Stepped:Connect(function()
    local character = player.Character
    if character then
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
