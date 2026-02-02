-- SammyHub | Brookhaven
-- GUI limpa, azul, animada

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SammyHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- BOTÃO REDONDO (SONIC)
local openBtn = Instance.new("ImageButton")
openBtn.Parent = gui
openBtn.Size = UDim2.new(0, 64, 0, 64)
openBtn.Position = UDim2.new(0, 20, 0.5, -32)
openBtn.Image = "rbxassetid://71255075018541"
openBtn.BackgroundTransparency = 1
openBtn.BorderSizePixel = 0
openBtn.AutoButtonColor = true

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = openBtn

-- FRAME PRINCIPAL
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0, 460, 0, 300)
main.Position = UDim2.new(0.5, -230, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(25, 100, 220)
main.BorderSizePixel = 0
main.Visible = false

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = main

-- TÍTULO
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1, -20, 0, 50)
title.Position = UDim2.new(0, 20, 0, 10)
title.BackgroundTransparency = 1
title.Text = "SammyHub | Brookhaven"
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left

-- BOTÃO FECHAR
local close = Instance.new("TextButton")
close.Parent = main
close.Size = UDim2.new(0, 36, 0, 36)
close.Position = UDim2.new(1, -50, 0, 15)
close.Text = "✕"
close.Font = Enum.Font.GothamBold
close.TextSize = 18
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
close.BorderSizePixel = 0

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1,0)
closeCorner.Parent = close

-- ANIMAÇÃO ABRIR
local function openUI()
	main.Visible = true
	main.Size = UDim2.new(0, 0, 0, 0)
	TweenService:Create(
		main,
		TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{Size = UDim2.new(0, 460, 0, 300)}
	):Play()
end

openBtn.MouseButton1Click:Connect(openUI)
close.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- ARRASTAR
local dragging, dragStart, startPos

main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)
