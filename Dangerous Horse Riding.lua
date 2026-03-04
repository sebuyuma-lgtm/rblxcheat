-- Create a ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game:GetService("CoreGui")

-- Create a Frame for the menu
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 250, 0, 150)
menuFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
menuFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
menuFrame.Parent = screenGui

-- Create a Title Frame
local titleFrame = Instance.new("Frame")
titleFrame.Size = UDim2.new(1, 0, 0, 30)
titleFrame.Position = UDim2.new(0, 0, 0, 0)
titleFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
titleFrame.Parent = menuFrame

-- Create a Title TextLabel
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.Text = "RainbowBloxTV"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 20
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.TextYAlignment = Enum.TextYAlignment.Center
titleLabel.Parent = titleFrame

-- Make the title frame draggable
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
 local delta = input.Position - dragStart
 menuFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleFrame.InputBegan:Connect(function(input)
 if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
 dragging = true
 dragStart = input.Position
 startPos = menuFrame.Position

 input.Changed:Connect(function()
 if input.UserInputState == Enum.UserInputState.End then
 dragging = false
 end
 end)
 end
end)

titleFrame.InputChanged:Connect(function(input)
 if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
 dragInput = input
 end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
 if input == dragInput and dragging then
 update(input)
 end
end)

-- Create a TextButton
local teleportButton = Instance.new("TextButton")
teleportButton.Size = UDim2.new(0, 230, 0, 50)
teleportButton.Position = UDim2.new(0.5, -115, 0.5, 25)
teleportButton.BackgroundColor3 = Color3.fromRGB(0, 128, 0)
teleportButton.Text = "GO TO FINISH"
teleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportButton.TextSize = 20
teleportButton.Parent = menuFrame

-- Function to teleport the player
local function teleportPlayer()
 local player = game.Players.LocalPlayer
 local character = player.Character or player.CharacterAdded:Wait()
 local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
 humanoidRootPart.CFrame = CFrame.new(29574.7, -389.7, -3638.9)
end

-- Connect the button click to the teleport function
teleportButton.MouseButton1Click:Connect(teleportPlayer)
