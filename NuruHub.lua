--[[
	Мод Меню для MM2 (Murder Mystery 2)
	by Nuru Hub
	Вставьте в StarterGui как LocalScript.
	Используйте ТОЛЬКО в приватных серверах!
--]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local mouse = player:GetMouse()

repeat task.wait() until player.Character

-- ==================== GUI ====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MM2ModMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainButton = Instance.new("ImageButton")
mainButton.Size = UDim2.new(0, 65, 0, 65)
mainButton.Position = UDim2.new(1, -75, 0.5, -32)
mainButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainButton.BackgroundTransparency = 0.1
mainButton.BorderSizePixel = 0
mainButton.Image = ""
mainButton.ScaleType = Enum.ScaleType.Fit
mainButton.Active = true
mainButton.Parent = screenGui

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = mainButton

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = mainButton

local logoLabel = Instance.new("TextLabel")
logoLabel.Size = UDim2.new(1, 0, 1, 0)
logoLabel.BackgroundTransparency = 1
logoLabel.Text = "NH"
logoLabel.TextSize = 28
logoLabel.Font = Enum.Font.SourceSansBold
logoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
logoLabel.Parent = mainButton

local nuruText = Instance.new("TextLabel")
nuruText.Size = UDim2.new(0, 65, 0, 16)
nuruText.Position = UDim2.new(0, 0, 1, 2)
nuruText.BackgroundTransparency = 1
nuruText.Text = "NURU HUB"
nuruText.TextSize = 10
nuruText.Font = Enum.Font.SourceSansBold
nuruText.TextColor3 = Color3.fromRGB(255, 255, 255)
nuruText.TextStrokeTransparency = 0.5
nuruText.Parent = mainButton

local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 260, 0, 380)
menuFrame.Position = UDim2.new(1, -270, 0.5, -190)
menuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menuFrame.BackgroundTransparency = 0.05
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Active = true
menuFrame.Parent = screenGui

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(255, 0, 0)
menuStroke.Thickness = 1.5
menuStroke.Parent = menuFrame

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 10)
menuCorner.Parent = menuFrame

local headerFrame = Instance.new("Frame")
headerFrame.Size = UDim2.new(1, 0, 0, 45)
headerFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
headerFrame.BorderSizePixel = 0
headerFrame.Parent = menuFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 10)
headerCorner.Parent = headerFrame

local headerIcon = Instance.new("TextLabel")
headerIcon.Size = UDim2.new(0, 35, 0, 35)
headerIcon.Position = UDim2.new(0, 8, 0.5, -17)
headerIcon.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
headerIcon.BackgroundTransparency = 0.2
headerIcon.BorderSizePixel = 0
headerIcon.Text = "NH"
headerIcon.TextSize = 18
headerIcon.Font = Enum.Font.SourceSansBold
headerIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
headerIcon.Parent = headerFrame

local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(1, 0)
iconCorner.Parent = headerIcon

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -55, 1, 0)
titleLabel.Position = UDim2.new(0, 50, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "MM2 | by Nuru Hub"
titleLabel.TextSize = 14
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = headerFrame

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0.5, -15)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeButton.BorderSizePixel = 0
closeButton.Text = "X"
closeButton.TextSize = 18
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Active = true
closeButton.Parent = headerFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
	menuFrame.Visible = false
end)

local creditLabel = Instance.new("TextLabel")
creditLabel.Size = UDim2.new(1, 0, 0, 25)
creditLabel.Position = UDim2.new(0, 0, 1, -25)
creditLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
creditLabel.BorderSizePixel = 0
creditLabel.Text = "by Nuru Hub"
creditLabel.TextSize = 11
creditLabel.Font = Enum.Font.SourceSans
creditLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
creditLabel.Parent = menuFrame

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -10, 1, -75)
scrollFrame.Position = UDim2.new(0, 5, 0, 50)
scrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 4
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 0, 0)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 820)
scrollFrame.Parent = menuFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.Parent = scrollFrame

-- ==================== ФУНКЦИИ ====================

local function createButton(name, callback)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, -10, 0, 38)
	button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	button.BorderSizePixel = 0
	button.Text = name
	button.TextSize = 14
	button.Font = Enum.Font.SourceSans
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.Active = true
	button.Parent = scrollFrame

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 6)
	btnCorner.Parent = button

	button.MouseButton1Click:Connect(callback)
	return button
end

local function createToggle(name, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -10, 0, 38)
	frame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	frame.BorderSizePixel = 0
	frame.Parent = scrollFrame

	local fCorner = Instance.new("UICorner")
	fCorner.CornerRadius = UDim.new(0, 6)
	fCorner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.6, 0, 1, 0)
	label.Position = UDim2.new(0, 8, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextSize = 12
	label.Font = Enum.Font.SourceSans
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local toggle = Instance.new("TextButton")
	toggle.Size = UDim2.new(0, 52, 0, 26)
	toggle.Position = UDim2.new(1, -58, 0.5, -13)
	toggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	toggle.BorderSizePixel = 0
	toggle.Text = "OFF"
	toggle.TextSize = 12
	toggle.Font = Enum.Font.SourceSansBold
	toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
	toggle.Active = true
	toggle.Parent = frame

	local tCorner = Instance.new("UICorner")
	tCorner.CornerRadius = UDim.new(0, 13)
	tCorner.Parent = toggle

	local enabled = false

	toggle.MouseButton1Click:Connect(function()
		enabled = not enabled
		if enabled then
			toggle.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
			toggle.Text = "ON"
		else
			toggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
			toggle.Text = "OFF"
		end
		callback(enabled)
	end)
end

local function showNotification(text, color)
	pcall(function()
		local n = Instance.new("TextLabel")
		n.Size = UDim2.new(0, 280, 0, 35)
		n.Position = UDim2.new(0.5, -140, 0.15, 0)
		n.BackgroundColor3 = color or Color3.fromRGB(0, 150, 0)
		n.BackgroundTransparency = 0.3
		n.BorderSizePixel = 0
		n.Text = text
		n.TextSize = 14
		n.Font = Enum.Font.SourceSansBold
		n.TextColor3 = Color3.fromRGB(255, 255, 255)
		n.Parent = screenGui
		n.ZIndex = 10
		local nc = Instance.new("UICorner")
		nc.CornerRadius = UDim.new(0, 6)
		nc.Parent = n
		task.delay(2, function() pcall(function() n:Destroy() end) end)
	end)
end

local function teleportToPlayer(targetPlayer)
	local char = player.Character
	if not char then showNotification("Нет персонажа!", Color3.fromRGB(255, 0, 0)) return end
	if not targetPlayer then showNotification("Игрок не найден!", Color3.fromRGB(255, 0, 0)) return end
	local targetChar = targetPlayer.Character
	if not targetChar then showNotification("У игрока нет персонажа!", Color3.fromRGB(255, 0, 0)) return end
	local root = char:FindFirstChild("HumanoidRootPart")
	local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
	if not root or not targetRoot then showNotification("Ошибка ТП!", Color3.fromRGB(255, 0, 0)) return end
	root.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
	showNotification("ТП к " .. targetPlayer.Name, Color3.fromRGB(0, 200, 0))
end

local function getPlayerRole(plr)
	if plr.Backpack and plr.Backpack:FindFirstChild("Knife") then return "Murderer" end
	if plr.Backpack and plr.Backpack:FindFirstChild("Gun") then return "Sheriff" end
	if plr.Character then
		if plr.Character:FindFirstChild("Knife") then return "Murderer" end
		if plr.Character:FindFirstChild("Gun") then return "Sheriff" end
	end
	return "Innocent"
end

-- ==================== ESP ====================
local espConnections = {}
local espActive = false
local updateLoop = nil

local function addESP(plr)
	if plr == player then return end
	local function applyHighlight(char)
		task.wait(0.3)
		local old = char:FindFirstChild("ESP_Highlight")
		if old then old:Destroy() end
		local h = Instance.new("Highlight")
		h.Name = "ESP_Highlight"
		h.FillTransparency = 0.5
		h.OutlineTransparency = 0
		h.Parent = char
		local role = getPlayerRole(plr)
		if role == "Murderer" then
			h.FillColor = Color3.fromRGB(255, 0, 0)
			h.OutlineColor = Color3.fromRGB(255, 50, 50)
		elseif role == "Sheriff" then
			h.FillColor = Color3.fromRGB(0, 100, 255)
			h.OutlineColor = Color3.fromRGB(50, 150, 255)
		else
			h.FillColor = Color3.fromRGB(255, 215, 0)
			h.OutlineColor = Color3.fromRGB(255, 200, 50)
		end
	end
	local conn = plr.CharacterAdded:Connect(function(char)
		if espActive then applyHighlight(char) end
	end)
	table.insert(espConnections, conn)
	if plr.Character then applyHighlight(plr.Character) end
end

createToggle("Цветной ESP", function(enabled)
	espActive = enabled
	if enabled then
		for _, plr in ipairs(Players:GetPlayers()) do addESP(plr) end
		local newConn = Players.PlayerAdded:Connect(function(plr) task.wait(1) addESP(plr) end)
		table.insert(espConnections, newConn)
		updateLoop = RunService.Heartbeat:Connect(function()
			if not espActive then return end
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= player and plr.Character then
					local h = plr.Character:FindFirstChild("ESP_Highlight")
					if h then
						local role = getPlayerRole(plr)
						if role == "Murderer" then h.FillColor = Color3.fromRGB(255, 0, 0)
						elseif role == "Sheriff" then h.FillColor = Color3.fromRGB(0, 100, 255)
						else h.FillColor = Color3.fromRGB(255, 215, 0) end
					end
				end
			end
		end)
	else
		for _, conn in ipairs(espConnections) do conn:Disconnect() end
		espConnections = {}
		if updateLoop then updateLoop:Disconnect() updateLoop = nil end
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				local h = plr.Character:FindFirstChild("ESP_Highlight")
				if h then h:Destroy() end
			end
		end
	end
end)

-- ==================== SPEED ====================
local speed3Active, speed5Active = false, false
local defaultWalkSpeed = 16
local speedConnection = nil

local function applySpeed()
	if speedConnection then speedConnection:Disconnect() speedConnection = nil end
	if speed3Active or speed5Active then
		speedConnection = RunService.Heartbeat:Connect(function()
			local char = player.Character
			if char then
				local hum = char:FindFirstChild("Humanoid")
				if hum and hum.Health > 0 then
					local targetSpeed = defaultWalkSpeed
					if speed5Active then targetSpeed = defaultWalkSpeed * 5
					elseif speed3Active then targetSpeed = defaultWalkSpeed * 3 end
					if hum.WalkSpeed ~= targetSpeed then hum.WalkSpeed = targetSpeed end
				end
			end
		end)
	end
end

createToggle("Speed Boost x3", function(enabled)
	speed3Active = enabled
	if enabled then speed5Active = false end
	if enabled then
		local char = player.Character
		if char then
			local hum = char:FindFirstChild("Humanoid")
			if hum then defaultWalkSpeed = hum.WalkSpeed end
		end
	end
	applySpeed()
end)

createToggle("Speed Boost x5", function(enabled)
	speed5Active = enabled
	if enabled then speed3Active = false end
	if enabled then
		local char = player.Character
		if char then
			local hum = char:FindFirstChild("Humanoid")
			if hum then defaultWalkSpeed = hum.WalkSpeed end
		end
	end
	applySpeed()
end)

-- ==================== JUMP ====================
local jump3Active, jump5Active = false, false
local defaultJumpPower = 50
local jumpConnection = nil

local function applyJump()
	if jumpConnection then jumpConnection:Disconnect() jumpConnection = nil end
	if jump3Active or jump5Active then
		jumpConnection = RunService.Heartbeat:Connect(function()
			local char = player.Character
			if char then
				local hum = char:FindFirstChild("Humanoid")
				if hum and hum.Health > 0 then
					local targetJump = defaultJumpPower
					if jump5Active then targetJump = defaultJumpPower * 5
					elseif jump3Active then targetJump = defaultJumpPower * 3 end
					if hum.JumpPower ~= targetJump then hum.JumpPower = targetJump end
				end
			end
		end)
	end
end

createToggle("Jump Power x3", function(enabled)
	jump3Active = enabled
	if enabled then jump5Active = false end
	applyJump()
end)

createToggle("Jump Power x5", function(enabled)
	jump5Active = enabled
	if enabled then jump3Active = false end
	applyJump()
end)

-- ==================== NO CLIP ====================
local noclipActive = false
local noclipConnection = nil

createToggle("No Clip", function(enabled)
	noclipActive = enabled
	if enabled then
		noclipConnection = RunService.Heartbeat:Connect(function()
			if noclipActive and player.Character then
				for _, part in ipairs(player.Character:GetDescendants()) do
					if part:IsA("BasePart") then part.CanCollide = false end
				end
			end
		end)
	else
		if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
		if player.Character then
			for _, part in ipairs(player.Character:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide = true end
			end
		end
	end
end)

-- ==================== SPIN ====================
local spinConnection = nil
local function setSpin(speed)
	if spinConnection then spinConnection:Disconnect() spinConnection = nil end
	if speed > 0 then
		spinConnection = RunService.Heartbeat:Connect(function()
			local char = player.Character
			if char then
				local root = char:FindFirstChild("HumanoidRootPart")
				if root then root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(speed), 0) end
			end
		end)
	end
end

for _, speed in ipairs({20, 30, 40, 50, 60, 70, 80, 90, 100}) do
	createToggle("Spin " .. speed, function(enabled)
		if enabled then setSpin(speed) else setSpin(0) end
	end)
end

-- ==================== TELEPORT CLICK ====================
local teleportClickActive = false
local mouseConnection = nil

createToggle("Teleport Click", function(enabled)
	teleportClickActive = enabled
	if enabled then
		mouseConnection = mouse.Button1Down:Connect(function()
			if teleportClickActive and player.Character then
				local root = player.Character:FindFirstChild("HumanoidRootPart")
				if root then
					local pos = mouse.Hit.Position
					root.CFrame = CFrame.new(pos.X, pos.Y + 3, pos.Z)
				end
			end
		end)
	else
		if mouseConnection then mouseConnection:Disconnect() mouseConnection = nil end
	end
end)

-- ==================== ТЕЛЕПОРТ К СЛУЧАЙНОМУ ИГРОКУ ====================
createButton("Телепорт к игроку", function()
	local others = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then table.insert(others, p) end
	end
	if #others == 0 then showNotification("Нет игроков!", Color3.fromRGB(255, 100, 0)) return end
	teleportToPlayer(others[math.random(1, #others)])
end)

-- ==================== АВТО КИЛЛ ====================
local autoKillActive = false
local autoKillConnection = nil

createToggle("Авто килл", function(enabled)
	autoKillActive = enabled
	if enabled then
		autoKillConnection = RunService.Heartbeat:Connect(function()
			if not autoKillActive then return end
			local char = player.Character
			if not char then return end
			local knife = (player.Backpack and player.Backpack:FindFirstChild("Knife")) or char:FindFirstChild("Knife")
			if not knife then return end
			local root = char:FindFirstChild("HumanoidRootPart")
			if not root then return end
			local closestPlayer, closestDist = nil, math.huge
			for _, target in ipairs(Players:GetPlayers()) do
				if target ~= player and target.Character then
					local tr = target.Character:FindFirstChild("HumanoidRootPart")
					local th = target.Character:FindFirstChild("Humanoid")
					if tr and th and th.Health > 0 then
						local d = (root.Position - tr.Position).Magnitude
						if d < closestDist then closestDist = d closestPlayer = target end
					end
				end
			end
			if closestPlayer then
				local tr = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
				if tr then
					root.CFrame = tr.CFrame + Vector3.new(0, 2, 0)
					task.wait(0.1)
					pcall(function()
						firetouchinterest(root, tr, 0)
						firetouchinterest(root, tr, 1)
						local kt = char:FindFirstChild("Knife") or (player.Backpack and player.Backpack:FindFirstChild("Knife"))
						if kt and kt:FindFirstChild("Remote") then kt.Remote:FireServer(tr) end
					end)
				end
			end
		end)
	else
		if autoKillConnection then autoKillConnection:Disconnect() autoKillConnection = nil end
	end
end)

-- ==================== УБИТЬ ВСЕХ ====================
createButton("Убить всех (Маньяк)", function()
	local char = player.Character
	if not char then return end
	local knife = (player.Backpack and player.Backpack:FindFirstChild("Knife")) or char:FindFirstChild("Knife")
	if not knife then showNotification("Вы не Маньяк!", Color3.fromRGB(255, 0, 0)) return end
	if player.Backpack and player.Backpack:FindFirstChild("Knife") then char.Humanoid:EquipTool(player.Backpack.Knife) task.wait(0.3) end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	local killed = 0
	for _, target in ipairs(Players:GetPlayers()) do
		if target ~= player and target.Character then
			local tr = target.Character:FindFirstChild("HumanoidRootPart")
			local th = target.Character:FindFirstChild("Humanoid")
			if tr and th and th.Health > 0 then
				root.CFrame = tr.CFrame + Vector3.new(0, 2, 0)
				task.wait(0.15)
				for i = 1, 3 do
					pcall(function()
						firetouchinterest(root, tr, 0)
						firetouchinterest(root, tr, 1)
						local kt = char:FindFirstChild("Knife") or (player.Backpack and player.Backpack:FindFirstChild("Knife"))
						if kt and kt:FindFirstChild("Remote") then kt.Remote:FireServer(tr) end
					end)
					task.wait(0.2)
				end
				killed = killed + 1
			end
		end
	end
	showNotification("Убито: " .. killed, Color3.fromRGB(0, 200, 0))
end)

-- ==================== ОТКРЫТИЕ МЕНЮ ====================
mainButton.MouseButton1Click:Connect(function()
	menuFrame.Visible = not menuFrame.Visible
end)

-- Перетаскивание
mainButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainButton.Active = false
	end
end)
mainButton.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainButton.Active = true
	end
end)
