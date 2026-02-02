-- BROOKHAVEN GUI by Sammy

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "SammyGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- BOTÃO REDONDO
local openBtn = Instance.new("ImageButton")
openBtn.Parent = gui
openBtn.Size = UDim2.fromOffset(60,60)
openBtn.Position = UDim2.new(0,20,0.4,0)
openBtn.Image = "rbxassetid://24841163"
openBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
openBtn.BorderSizePixel = 0
openBtn.AutoButtonColor = true
openBtn.Name = "OpenButton"

local corner = Instance.new("UICorner", openBtn)
corner.CornerRadius = UDim.new(1,0)

-- GUI PRINCIPAL
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.fromScale(0.6,0.6)
main.Position = UDim2.fromScale(0.2,0.2)
main.BackgroundColor3 = Color3.fromRGB(20, 90, 200)
main.Visible = false
main.BorderSizePixel = 0

local mainCorner = Instance.new("UICorner", main)
mainCorner.CornerRadius = UDim.new(0,20)

-- TÍTULO
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "SAMMY HUB"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true

-- FECHAR
local close = Instance.new("TextButton")
close.Parent = main
close.Size = UDim2.fromOffset(40,40)
close.Position = UDim2.new(1,-50,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(200,50,50)
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextScaled = true
close.BorderSizePixel = 0

local closeCorner = Instance.new("UICorner", close)
closeCorner.CornerRadius = UDim.new(1,0)

-- ABRIR / FECHAR
openBtn.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

close.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- ARRASTAR GUI
local dragging, dragStart, startPos

title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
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
