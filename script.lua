--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
----Speed Menu Pro

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SpeedMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Frame principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 170)
frame.Position = UDim2.new(0.5, -130, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

-- Bordes redondeados
local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0, 10)

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 35)
title.Position = UDim2.new(0, 10, 0, 5)
title.Text = "⚡ Speed Menu PRO"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = frame

-- Botón minimizar
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 30, 0, 30)
minimize.Position = UDim2.new(1, -35, 0, 5)
minimize.Text = "-"
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 18
minimize.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = frame
Instance.new("UICorner", minimize)

-- TextBox velocidad
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1, -40, 0, 35)
speedBox.Position = UDim2.new(0, 20, 0, 55)
speedBox.PlaceholderText = "Proof: 50"
speedBox.Text = ""
speedBox.Font = Enum.Font.Gotham
speedBox.TextSize = 14
speedBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.Parent = frame
Instance.new("UICorner", speedBox)

-- Botón aplicar
local apply = Instance.new("TextButton")
apply.Size = UDim2.new(1, -40, 0, 40)
apply.Position = UDim2.new(0, 20, 0, 105)
apply.Text = "Apply Speed"
apply.Font = Enum.Font.GothamBold
apply.TextSize = 14
apply.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
apply.TextColor3 = Color3.new(1,1,1)
apply.Parent = frame
Instance.new("UICorner", apply)

-- Lógica de velocidad
local function setSpeed()
	local value = tonumber(speedBox.Text)
	if value then
		local char = player.Character or player.CharacterAdded:Wait()
		local humanoid = char:WaitForChild("Humanoid")
		humanoid.WalkSpeed = value
	end
end

apply.MouseButton1Click:Connect(setSpeed)

-- Mantener velocidad al morir
player.CharacterAdded:Connect(function(char)
	local humanoid = char:WaitForChild("Humanoid")
	task.wait(0.1)
	local value = tonumber(speedBox.Text)
	if value then
		humanoid.WalkSpeed = value
	end
end)

-- Minimizar menú
local minimized = false
minimize.MouseButton1Click:Connect(function()
	minimized = not minimized

	for _, v in ipairs(frame:GetChildren()) do
		if v:IsA("TextBox") or v:IsA("TextButton") and v ~= minimize then
			v.Visible = not minimized
		end
	end

	frame.Size = minimized and UDim2.new(0, 260, 0, 45) or UDim2.new(0, 260, 0, 170)
	minimize.Text = minimized and "+" or "-"
end)
