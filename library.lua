-- Lunar UI Library
-- Functions: CreateWindow, CreateKeySystem, CreateFeature

local LunarLib = {}

-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

-- Utility
local function Tween(obj, props, duration)
	TweenService:Create(obj, TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quad), props):Play()
end

local function MakeCorner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 7)
	c.Parent = parent
	return c
end

local function MakeStroke(parent, transparency)
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Color = Color3.fromRGB(255, 255, 255)
	s.Transparency = transparency or 0.92
	s.Parent = parent
	return s
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LunarLib"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- ========================
-- CreateKeySystem
-- ========================
function LunarLib.CreateKeySystem(config)
	config = config or {}
	local title        = config.Title or "Lunar"
	local placeholder  = config.Placeholder or "Enter your key..."
	local footer       = config.Footer or "Placeholder"
	local onSubmit     = config.OnSubmit or function(key) return true end
	local onGetKey     = config.OnGetKey or function() end
	local windowConfig = config.Window or { Title = title }

	local KeyFrame = Instance.new("Frame")
	KeyFrame.Name = "KeySystem"
	KeyFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	KeyFrame.BackgroundTransparency = 0.15
	KeyFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	KeyFrame.Size = UDim2.new(0, 360, 0, 269)
	KeyFrame.Selectable = false
	KeyFrame.Parent = ScreenGui
	MakeCorner(KeyFrame, 7)

	-- Traffic lights
	for i, color in ipairs({
		Color3.fromRGB(255, 84, 84),
		Color3.fromRGB(255, 168, 105),
		Color3.fromRGB(116, 255, 125),
		}) do
		local dot = Instance.new("Frame")
		dot.BackgroundColor3 = color
		dot.Size = UDim2.new(0, 10, 0, 10)
		dot.Position = UDim2.new(0, 290 + (i - 1) * 16, 0, 22)
		dot.Selectable = false
		dot.Parent = KeyFrame
		MakeCorner(dot, 10)
	end

	-- Title
	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0, 13, 0, 16)
	TitleLabel.Size = UDim2.new(0, 179, 0, 23)
	TitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
	TitleLabel.Text = title
	TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
	TitleLabel.TextSize = 16
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = KeyFrame

	-- "Key" subtitle
	local KeyLabel = Instance.new("TextLabel")
	KeyLabel.BackgroundTransparency = 1
	KeyLabel.Position = UDim2.new(0, 13, 0, 81)
	KeyLabel.Size = UDim2.new(0, 179, 0, 23)
	KeyLabel.FontFace = Font.new("rbxassetid://16658221428", Enum.FontWeight.Medium)
	KeyLabel.Text = "Key"
	KeyLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
	KeyLabel.TextSize = 14
	KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
	KeyLabel.Parent = KeyFrame

	-- TextBox
	local TextBox = Instance.new("TextBox")
	TextBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	TextBox.BackgroundTransparency = 0.55
	TextBox.Position = UDim2.new(0, 13, 0, 113)
	TextBox.Size = UDim2.new(0, 239, 0, 33)
	TextBox.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular)
	TextBox.PlaceholderText = placeholder
	TextBox.Text = ""
	TextBox.TextColor3 = Color3.fromRGB(245, 245, 245)
	TextBox.TextSize = 14
	TextBox.TextXAlignment = Enum.TextXAlignment.Left
	TextBox.Parent = KeyFrame
	MakeCorner(TextBox, 4)
	MakeStroke(TextBox)
	local tp = Instance.new("UIPadding")
	tp.PaddingLeft = UDim.new(0, 10)
	tp.Parent = TextBox

	-- Submit button
	local SubmitBtn = Instance.new("TextButton")
	SubmitBtn.BackgroundColor3 = Color3.fromRGB(247, 157, 255)
	SubmitBtn.Position = UDim2.new(0, 259, 0, 113)
	SubmitBtn.Size = UDim2.new(0, 88, 0, 33)
	SubmitBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
	SubmitBtn.Text = "Submit"
	SubmitBtn.TextColor3 = Color3.fromRGB(25, 25, 25)
	SubmitBtn.TextSize = 14
	SubmitBtn.Parent = KeyFrame
	MakeCorner(SubmitBtn, 4)

	-- Get Key button
	local GetKeyBtn = Instance.new("TextButton")
	GetKeyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	GetKeyBtn.BackgroundTransparency = 0.7
	GetKeyBtn.Position = UDim2.new(0, 13, 0, 153)
	GetKeyBtn.Size = UDim2.new(0, 334, 0, 33)
	GetKeyBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
	GetKeyBtn.Text = "Get Key"
	GetKeyBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
	GetKeyBtn.TextSize = 14
	GetKeyBtn.Parent = KeyFrame
	MakeCorner(GetKeyBtn, 4)
	MakeStroke(GetKeyBtn)

	-- Footer
	local FooterLabel = Instance.new("TextLabel")
	FooterLabel.BackgroundTransparency = 1
	FooterLabel.Position = UDim2.new(0, 13, 0, 239)
	FooterLabel.Size = UDim2.new(0, 334, 0, 23)
	FooterLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
	FooterLabel.Text = footer
	FooterLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
	FooterLabel.TextSize = 14
	FooterLabel.TextXAlignment = Enum.TextXAlignment.Left
	FooterLabel.Parent = KeyFrame

	-- Pre-build the window but keep it hidden
	local Window = LunarLib.CreateWindow(windowConfig)
	Window.Frame.Visible = false

	-- Logic
	SubmitBtn.MouseButton1Click:Connect(function()
		local key = TextBox.Text
		local valid = onSubmit(key)
		if valid then
			Tween(KeyFrame, {BackgroundTransparency = 1, Size = UDim2.new(0, 360, 0, 0)}, 0.3)
			task.wait(0.35)
			KeyFrame:Destroy()
			Window.Frame.Visible = true
		else
			Tween(TextBox, {BackgroundColor3 = Color3.fromRGB(80, 30, 30)}, 0.15)
			task.wait(0.3)
			Tween(TextBox, {BackgroundColor3 = Color3.fromRGB(25, 25, 25)}, 0.15)
		end
	end)

	GetKeyBtn.MouseButton1Click:Connect(function()
		onGetKey()
	end)

	return Window
end

-- ========================
-- CreateWindow
-- ========================
function LunarLib.CreateWindow(config)
	config = config or {}
	local title = config.Title or "Lunar"

	local Window = {}

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "Window"
	MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	MainFrame.BackgroundTransparency = 0.15
	MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	MainFrame.Size = UDim2.new(0, 539, 0, 329)
	MainFrame.Selectable = false
	MainFrame.Parent = ScreenGui
	MakeCorner(MainFrame, 7)

	-- Traffic lights
	for i, color in ipairs({
		Color3.fromRGB(255, 84, 84),
		Color3.fromRGB(255, 168, 105),
		Color3.fromRGB(116, 255, 125),
		}) do
		local dot = Instance.new("Frame")
		dot.BackgroundColor3 = color
		dot.Size = UDim2.new(0, 10, 0, 10)
		dot.Position = UDim2.new(0, 457 + (i - 1) * 18, 0, 19)
		dot.Selectable = false
		dot.Parent = MainFrame
		MakeCorner(dot, 10)
	end

	-- Title
	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0, 19, 0, 13)
	TitleLabel.Size = UDim2.new(0, 300, 0, 23)
	TitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
	TitleLabel.Text = title
	TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
	TitleLabel.TextSize = 16
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = MainFrame

	-- Dragging
	local dragging, dragStart, startPos
	MainFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = MainFrame.Position
		end
	end)
	MainFrame.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
	game:GetService("UserInputService").InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - dragStart
			MainFrame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)

	-- Elements container
	local Elements = Instance.new("Frame")
	Elements.Name = "Elements"
	Elements.BackgroundTransparency = 1
	Elements.Position = UDim2.new(0, 0, 0, 46)
	Elements.Size = UDim2.new(1, 0, 1, -46)
	Elements.Selectable = false
	Elements.Parent = MainFrame

	local UIList = Instance.new("UIListLayout")
	UIList.Padding = UDim.new(0, 10)
	UIList.FillDirection = Enum.FillDirection.Horizontal
	UIList.SortOrder = Enum.SortOrder.LayoutOrder
	UIList.Wraps = true
	UIList.Parent = Elements

	local UIPad = Instance.new("UIPadding")
	UIPad.PaddingLeft = UDim.new(0, 17)
	UIPad.PaddingTop = UDim.new(0, 10)
	UIPad.Parent = Elements

	Window.Frame = MainFrame
	Window.Elements = Elements

	-- ========================
	-- CreateFeature
	-- ========================
	function Window:CreateFeature(featureConfig)
		featureConfig = featureConfig or {}
		local name        = featureConfig.Name or "Feature"
		local description = featureConfig.Description or "No description provided."
		local onEnable    = featureConfig.OnEnable or function() end
		local onDisable   = featureConfig.OnDisable or function() end

		local enabled = false

		local Card = Instance.new("Frame")
		Card.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		Card.BackgroundTransparency = 0.7
		Card.Size = UDim2.new(0, 246, 0, 128)
		Card.Selectable = false
		Card.Parent = Elements
		MakeCorner(Card, 7)
		MakeStroke(Card)

		-- Feature name
		local NameLabel = Instance.new("TextLabel")
		NameLabel.BackgroundTransparency = 1
		NameLabel.Position = UDim2.new(0.05, 0, 0.07, 0)
		NameLabel.Size = UDim2.new(0.55, 0, 0, 23)
		NameLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
		NameLabel.Text = name
		NameLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
		NameLabel.TextSize = 16
		NameLabel.TextXAlignment = Enum.TextXAlignment.Left
		NameLabel.Parent = Card

		-- Description
		local DescLabel = Instance.new("TextLabel")
		DescLabel.BackgroundTransparency = 1
		DescLabel.Position = UDim2.new(0.046, 0, 0.25, 0)
		DescLabel.Size = UDim2.new(0, 99, 0, 79)
		DescLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
		DescLabel.Text = description
		DescLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
		DescLabel.TextSize = 13
		DescLabel.TextWrapped = true
		DescLabel.TextXAlignment = Enum.TextXAlignment.Left
		DescLabel.TextYAlignment = Enum.TextYAlignment.Top
		DescLabel.Parent = Card

		-- Enable button
		local EnableBtn = Instance.new("TextButton")
		EnableBtn.BackgroundColor3 = Color3.fromRGB(247, 157, 255)
		EnableBtn.Position = UDim2.new(0, 169, 0, 11)
		EnableBtn.Size = UDim2.new(0, 67, 0, 47)
		EnableBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
		EnableBtn.Text = "Enable"
		EnableBtn.TextColor3 = Color3.fromRGB(25, 25, 25)
		EnableBtn.TextSize = 14
		EnableBtn.Parent = Card
		MakeCorner(EnableBtn, 4)
		MakeStroke(EnableBtn)

		-- Disable button
		local DisableBtn = Instance.new("TextButton")
		DisableBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		DisableBtn.BackgroundTransparency = 0.7
		DisableBtn.Position = UDim2.new(0, 169, 0, 69)
		DisableBtn.Size = UDim2.new(0, 67, 0, 47)
		DisableBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium)
		DisableBtn.Text = "Disable"
		DisableBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
		DisableBtn.TextSize = 14
		DisableBtn.Parent = Card
		MakeCorner(DisableBtn, 4)
		MakeStroke(DisableBtn)

		-- Button logic
		EnableBtn.MouseButton1Click:Connect(function()
			if not enabled then
				enabled = true
				Tween(EnableBtn, {BackgroundColor3 = Color3.fromRGB(180, 100, 200)}, 0.15)
				onEnable()
			end
		end)

		DisableBtn.MouseButton1Click:Connect(function()
			if enabled then
				enabled = false
				Tween(EnableBtn, {BackgroundColor3 = Color3.fromRGB(247, 157, 255)}, 0.15)
				onDisable()
			end
		end)

		local Feature = {}

		function Feature:SetName(newName)
			NameLabel.Text = newName
		end

		function Feature:SetDescription(newDesc)
			DescLabel.Text = newDesc
		end

		function Feature:IsEnabled()
			return enabled
		end

		function Feature:Destroy()
			Card:Destroy()
		end

		return Feature
	end

	function Window:Destroy()
		MainFrame:Destroy()
	end

	return Window
end

return LunarLib
