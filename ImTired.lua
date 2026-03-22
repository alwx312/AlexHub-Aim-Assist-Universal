--// Alex Hub V5 FINAL

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "AlexHub"

-- OPEN BUTTON
local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0,120,0,40)
open.Position = UDim2.new(1,-140,0,80)
open.Text = "Alex Hub"
open.Font = Enum.Font.GothamBold
open.TextSize = 16
open.TextColor3 = Color3.new(1,1,1)
open.BackgroundColor3 = Color3.fromRGB(140,0,255)
open.Draggable = true
Instance.new("UICorner", open)

local grad = Instance.new("UIGradient", open)
grad.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,200)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(100,0,255))
}

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,0,0,0)
main.Position = UDim2.new(0.5,-210,0.5,-150)
main.BackgroundColor3 = Color3.fromRGB(50,0,90)
main.Visible = false
main.Active = true
main.Draggable = true
Instance.new("UICorner", main)

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "Alex-Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1

-- CLOSE
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "✕"
close.BackgroundColor3 = Color3.fromRGB(255,70,70)
Instance.new("UICorner", close)

-- TABS
local pages = {}
local tabNames = {"Aim","ESP","Settings"}

for i,name in ipairs(tabNames) do
	local tab = Instance.new("TextButton", main)
	tab.Size = UDim2.new(0,120,0,30)
	tab.Position = UDim2.new(0,10 + (i-1)*130,0,45)
	tab.Text = name
	tab.Font = Enum.Font.GothamBold
	tab.TextColor3 = Color3.new(1,1,1)
	tab.BackgroundColor3 = Color3.fromRGB(170,0,255)
	Instance.new("UICorner", tab)

	local page = Instance.new("Frame", main)
	page.Size = UDim2.new(1,-20,1,-90)
	page.Position = UDim2.new(0,10,0,80)
	page.BackgroundTransparency = 1
	page.Visible = (i == 1)
	pages[name] = page

	tab.MouseButton1Click:Connect(function()
		for _,p in pairs(pages) do p.Visible = false end
		page.Visible = true
	end)
end

-- VARIABLES
local aimEnabled = false
local fov = 120
local aimStrength = 3
local aimBind = Enum.UserInputType.MouseButton2
local waitingBind = false

-- FOV CIRCLE
local circle = Drawing.new("Circle")
circle.Radius = fov
circle.Filled = false
circle.Thickness = 2
circle.Visible = false

RunService.RenderStepped:Connect(function()
	local t = tick()
	circle.Color = Color3.fromHSV((t%5)/5,1,1)
	circle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
	circle.Radius = fov
end)

-- AIM PAGE
local aimPage = pages["Aim"]

local aimToggle = Instance.new("TextButton", aimPage)
aimToggle.Size = UDim2.new(0,200,0,40)
aimToggle.Position = UDim2.new(0,10,0,10)
aimToggle.Text = "Aim Assist OFF"
aimToggle.BackgroundColor3 = Color3.fromRGB(200,0,255)
Instance.new("UICorner", aimToggle)

aimToggle.MouseButton1Click:Connect(function()
	aimEnabled = not aimEnabled
	aimToggle.Text = aimEnabled and "Aim Assist ON" or "Aim Assist OFF"
	circle.Visible = aimEnabled
end)

-- FOV
local fovBox = Instance.new("TextBox", aimPage)
fovBox.Size = UDim2.new(0,200,0,30)
fovBox.Position = UDim2.new(0,10,0,60)
fovBox.Text = "120"
fovBox.BackgroundColor3 = Color3.fromRGB(140,0,255)
Instance.new("UICorner", fovBox)

fovBox.FocusLost:Connect(function()
	local num = tonumber(fovBox.Text)
	if num then fov = num end
end)

-- STRENGTH SLIDER
local strengthLabel = Instance.new("TextLabel", aimPage)
strengthLabel.Size = UDim2.new(0,200,0,20)
strengthLabel.Position = UDim2.new(0,10,0,100)
strengthLabel.Text = "Strength: "..aimStrength
strengthLabel.TextColor3 = Color3.new(1,1,1)
strengthLabel.BackgroundTransparency = 1
strengthLabel.Font = Enum.Font.GothamBold

local slider = Instance.new("Frame", aimPage)
slider.Size = UDim2.new(0,220,0,12)
slider.Position = UDim2.new(0,10,0,130)
slider.BackgroundColor3 = Color3.fromRGB(90,0,130)
Instance.new("UICorner", slider)

local fillBar = Instance.new("Frame", slider)
fillBar.Size = UDim2.new((aimStrength-1)/7,0,1,0)
fillBar.BackgroundColor3 = Color3.fromRGB(255,0,200)
Instance.new("UICorner", fillBar)

local knob = Instance.new("Frame", slider)
knob.Size = UDim2.new(0,18,0,18)
knob.Position = UDim2.new((aimStrength-1)/7, -9, 0.5, -9)
knob.BackgroundColor3 = Color3.fromRGB(255,100,255)
Instance.new("UICorner", knob)

local dragging = false

knob.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		main.Draggable = false
	end
end)

UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
		main.Draggable = true
	end
end)

UIS.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
		local x = math.clamp((i.Position.X - slider.AbsolutePosition.X)/slider.AbsoluteSize.X, 0, 1)

		fillBar.Size = UDim2.new(x,0,1,0)
		knob.Position = UDim2.new(x, -9, 0.5, -9)

		aimStrength = math.floor(1 + x * 7)
		strengthLabel.Text = "Strength: "..aimStrength
	end
end)

-- AIM FUNCTION
local function getClosest()
	local closest = nil
	local shortest = math.huge

	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
			
			local part = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")

			if part then
				local pos, visible = Camera:WorldToViewportPoint(part.Position)

				if visible then
					local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
					local dist = (Vector2.new(pos.X,pos.Y) - center).Magnitude

					if dist < fov and dist < shortest then
						shortest = dist
						closest = part
					end
				end
			end
		end
	end
	return closest
end

RunService.RenderStepped:Connect(function()
	if aimEnabled and UIS:IsMouseButtonPressed(aimBind) then
		local target = getClosest()
		if target then
			local camPos = Camera.CFrame.Position
			local newCF = CFrame.new(camPos, target.Position)

			local smooth = (aimStrength / 8)
			Camera.CFrame = Camera.CFrame:Lerp(newCF, smooth)
		end
	end
end)

-- ESP
local espPage = pages["ESP"]
local espEnabled = false

local espBtn = Instance.new("TextButton", espPage)
espBtn.Size = UDim2.new(0,200,0,40)
espBtn.Position = UDim2.new(0,10,0,10)
espBtn.Text = "ESP OFF"
espBtn.BackgroundColor3 = Color3.fromRGB(0,180,255)
Instance.new("UICorner", espBtn)

espBtn.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	espBtn.Text = espEnabled and "ESP ON" or "ESP OFF"
end)

RunService.RenderStepped:Connect(function()
	for _,p in pairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character then
			if espEnabled then
				if not p.Character:FindFirstChild("Highlight") then
					local h = Instance.new("Highlight", p.Character)
					h.FillTransparency = 0.5
				end
			else
				if p.Character:FindFirstChild("Highlight") then
					p.Character.Highlight:Destroy()
				end
			end
		end
	end
end)

-- OPEN
open.MouseButton1Click:Connect(function()
	main.Visible = true
	TweenService:Create(main,TweenInfo.new(0.25),{
		Size = UDim2.new(0,420,0,280)
	}):Play()
end)

close.MouseButton1Click:Connect(function()
	main.Visible = false
end)