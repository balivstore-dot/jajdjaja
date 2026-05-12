local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local RepStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local healOn = false
local healThread = nil

-- GUI
local sg = Instance.new("ScreenGui")
sg.Name = "HealTest"
sg.ResetOnSpawn = false
sg.Parent = player.PlayerGui

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 160, 0, 60)
btn.Position = UDim2.new(0.5, -80, 0.5, -30)
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Text = "Auto Heal: OFF"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 0
btn.Parent = sg
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

local hpLabel = Instance.new("TextLabel")
hpLabel.Size = UDim2.new(0, 160, 0, 40)
hpLabel.Position = UDim2.new(0.5, -80, 0.5, 40)
hpLabel.BackgroundTransparency = 1
hpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
hpLabel.Text = "HP: ?"
hpLabel.TextScaled = true
hpLabel.Font = Enum.Font.Gotham
hpLabel.Parent = sg

-- update HP label every heartbeat
RunService.Heartbeat:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChild("Humanoid")
	if hum then
		hpLabel.Text = "HP: " .. math.floor(hum.Health) .. " / " .. math.floor(hum.MaxHealth)
	end
end)

-- toggle
btn.MouseButton1Click:Connect(function()
	healOn = not healOn
	if healOn then
		btn.Text = "Auto Heal: ON"
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.TextColor3 = Color3.fromRGB(10, 10, 10)
		-- start heal loop
		healThread = task.spawn(function()
			local ev = RepStorage.Events.UseBagItem
			while healOn do
				ev:FireServer("Bloodfruit")
				task.wait(1/41.9)
			end
		end)
	else
		healOn = false
		btn.Text = "Auto Heal: OFF"
		btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
end)