local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Configuration
local INITIAL_FAKE_ROBUX = 10000
local ITEM_PRICE = 500
local ITEM_NAME = "Golden Crown"

-- 1. Create GUI Container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeRobuxGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 180)
frame.Position = UDim2.new(0.5, -150, 0.4, -90)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- 2. Fake Robux Display Label
local robuxLabel = Instance.new("TextLabel")
robuxLabel.Size = UDim2.new(1, -20, 0, 40)
robuxLabel.Position = UDim2.new(0, 10, 0, 15)
robuxLabel.BackgroundTransparency = 1
robuxLabel.TextColor3 = Color3.fromRGB(0, 255, 127)
robuxLabel.TextSize = 20
robuxLabel.Font = Enum.Font.SourceSansBold
robuxLabel.Parent = frame

-- 3. Purchase Button
local buyButton = Instance.new("TextButton")
buyButton.Size = UDim2.new(1, -40, 0, 45)
buyButton.Position = UDim2.new(0, 20, 0, 70)
buyButton.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
buyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
buyButton.TextSize = 16
buyButton.Font = Enum.Font.SourceSansBold
buyButton.Text = "Buy " .. ITEM_NAME .. " (" .. ITEM_PRICE .. " R$)"
buyButton.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = buyButton

-- Status Feedback Label
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 30)
statusLabel.Position = UDim2.new(0, 10, 0, 130)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
statusLabel.TextSize = 14
statusLabel.Font = Enum.Font.SourceSans
statusLabel.Text = ""
statusLabel.Parent = frame

----------------------------------------------------
-- LOGIC & FUNCTIONS
----------------------------------------------------
local currentFakeBalance = INITIAL_FAKE_ROBUX

local function updateDisplay()
	robuxLabel.Text = "Fake Robux: R$ " .. string.format("%d", currentFakeBalance)
end

local function handleFakePurchase(cost, itemName)
	if currentFakeBalance >= cost then
		currentFakeBalance = currentFakeBalance - cost
		updateDisplay()
		
		statusLabel.TextColor3 = Color3.fromRGB(50, 220, 50)
		statusLabel.Text = "Successfully bought " .. itemName .. "! (Visual Only)"
	else
		statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
		statusLabel.Text = "Not enough Fake Robux!"
	end
end

-- Connect click event
buyButton.MouseButton1Click:Connect(function()
	handleFakePurchase(ITEM_PRICE, ITEM_NAME)
end)

-- Initialize UI display on launch
updateDisplay()
