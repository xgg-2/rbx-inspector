local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local function pickGuiRoot()
	local gethuiFn = rawget(_G, "gethui") or (type(gethui) == "function" and gethui or nil)
	if type(gethuiFn) == "function" then
		local ok, h = pcall(gethuiFn)
		if ok and typeof(h) == "Instance" then
			local testOk = pcall(function()
				local g = Instance.new("ScreenGui")
				g.Parent = h
				g:Destroy()
			end)
			if testOk then return h end
		end
	end
	local okC, core = pcall(function() return game:GetService("CoreGui") end)
	if okC and typeof(core) == "Instance" then
		local testOk = pcall(function()
			local g = Instance.new("ScreenGui")
			g.Parent = core
			g:Destroy()
		end)
		if testOk then return core end
	end
	return LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 10)
end

return function(config)
	config = config or {}
	local roots = config.roots or {}
	local guiRoot = pickGuiRoot()
	if not guiRoot then return nil end

	for _, ch in ipairs(guiRoot:GetChildren()) do
		if ch:IsA("ScreenGui") and ch.Name == "GameInspectorPanelGui" then
			pcall(function() ch:Destroy() end)
		end
	end

	local sg = Instance.new("ScreenGui")
	sg.Name = "GameInspectorPanelGui"
	sg.ResetOnSpawn = false
	sg.IgnoreGuiInset = true
	sg.DisplayOrder = 10000

	local panel = Instance.new("Frame")
	panel.Size = UDim2.new(0, 660, 0, 360)
	panel.Position = UDim2.new(0.5, -330, 0.5, -180)
	panel.BackgroundColor3 = Color3.fromRGB(13, 14, 18)
	panel.BorderSizePixel = 0
	panel.Active = true
	panel.Parent = sg
	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 8)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(46, 52, 66)
	stroke.Thickness = 1
	stroke.Parent = panel

	local topBar = Instance.new("Frame")
	topBar.Size = UDim2.new(1, 0, 0, 34)
	topBar.BackgroundColor3 = Color3.fromRGB(19, 21, 28)
	topBar.BorderSizePixel = 0
	topBar.Active = true
	topBar.Parent = panel
	Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)

	local pathLbl = Instance.new("TextLabel")
	pathLbl.Size = UDim2.new(1, -180, 1, 0)
	pathLbl.Position = UDim2.new(0, 10, 0, 0)
	pathLbl.BackgroundTransparency = 1
	pathLbl.Font = Enum.Font.GothamBold
	pathLbl.Text = "Workspace"
	pathLbl.TextColor3 = Color3.fromRGB(235, 242, 250)
	pathLbl.TextSize = 10.5
	pathLbl.TextXAlignment = Enum.TextXAlignment.Left
	pathLbl.TextTruncate = Enum.TextTruncate.AtEnd
	pathLbl.Parent = topBar

	local function mkTopBtn(txt, x, w, col)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, w, 0, 24)
		b.Position = UDim2.new(1, x, 0.5, -12)
		b.BackgroundColor3 = Color3.fromRGB(29, 33, 44)
		b.Font = Enum.Font.GothamBold
		b.Text = txt
		b.TextColor3 = col
		b.TextSize = 9.5
		b.Parent = topBar
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		return b
	end

	local minBtn   = mkTopBtn("_", -166, 26, Color3.fromRGB(215, 222, 236))
	local backBtn  = mkTopBtn("BACK", -134, 42, Color3.fromRGB(245, 200, 85))
	local upBtn    = mkTopBtn("UP", -86, 42, Color3.fromRGB(95, 215, 250))
	local closeBtn = mkTopBtn("X", -36, 26, Color3.fromRGB(240, 100, 100))

	do
		local activeDragInput = nil
		local dragStart, startPos
		topBar.InputBegan:Connect(function(input)
			if activeDragInput then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				activeDragInput = input
				dragStart = input.Position
				startPos = panel.Position
			end
		end)
		topBar.InputChanged:Connect(function(input)
			if input == activeDragInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input == activeDragInput then activeDragInput = nil end
		end)
	end

	local body = Instance.new("Frame")
	body.Size = UDim2.new(1, 0, 1, -34)
	body.Position = UDim2.new(0, 0, 0, 34)
	body.BackgroundTransparency = 1
	body.ClipsDescendants = true
	body.Parent = panel

	local rootBar = Instance.new("Frame")
	rootBar.Size = UDim2.new(1, -16, 0, 28)
	rootBar.Position = UDim2.new(0, 8, 0, 6)
	rootBar.BackgroundTransparency = 1
	rootBar.Parent = body

	local searchBox = Instance.new("TextBox")
	searchBox.Size = UDim2.new(0.40, -4, 1, 0)
	searchBox.Position = UDim2.new(0.60, 4, 0, 0)
	searchBox.BackgroundColor3 = Color3.fromRGB(22, 25, 33)
	searchBox.Font = Enum.Font.GothamBold
	searchBox.PlaceholderText = "Search name / class..."
	searchBox.PlaceholderColor3 = Color3.fromRGB(120, 130, 148)
	searchBox.Text = ""
	searchBox.TextColor3 = Color3.fromRGB(235, 242, 250)
	searchBox.TextSize = 10
	searchBox.ClearTextOnFocus = false
	searchBox.Parent = rootBar
	Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 6)

	local rootBtns = {}
	for i, r in ipairs(roots) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0.14, -3, 1, 0)
		b.Position = UDim2.new((i - 1) * 0.14, 0, 0, 0)
		b.BackgroundColor3 = Color3.fromRGB(26, 29, 39)
		b.Font = Enum.Font.GothamBold
		b.Text = r.label
		b.TextColor3 = Color3.fromRGB(95, 215, 250)
		b.TextSize = 9.5
		b.Parent = rootBar
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		rootBtns[i] = { button = b, root = r }
	end

	local treeFrame = Instance.new("ScrollingFrame")
	treeFrame.Size = UDim2.new(0.42, -10, 1, -48)
	treeFrame.Position = UDim2.new(0, 8, 0, 40)
	treeFrame.BackgroundColor3 = Color3.fromRGB(17, 19, 25)
	treeFrame.BorderSizePixel = 0
	treeFrame.ScrollBarThickness = 4
	treeFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	treeFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	treeFrame.Parent = body
	Instance.new("UICorner", treeFrame).CornerRadius = UDim.new(0, 6)

	local treeLayout = Instance.new("UIListLayout")
	treeLayout.Padding = UDim.new(0, 3)
	treeLayout.Parent = treeFrame

	local rightCol = Instance.new("Frame")
	rightCol.Size = UDim2.new(0.58, -6, 1, -48)
	rightCol.Position = UDim2.new(0.42, -2, 0, 40)
	rightCol.BackgroundTransparency = 1
	rightCol.ClipsDescendants = true
	rightCol.Parent = body

	local mediaBar = Instance.new("Frame")
	mediaBar.Size = UDim2.new(1, 0, 0, 26)
	mediaBar.BackgroundTransparency = 1
	mediaBar.Parent = rightCol

	local function mkMediaBtn(txt, x, w, col)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(w, -3, 1, 0)
		b.Position = UDim2.new(x, 0, 0, 0)
		b.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
		b.Font = Enum.Font.GothamBold
		b.Text = txt
		b.TextColor3 = col
		b.TextSize = 9
		b.Parent = mediaBar
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		return b
	end

	local vpTabBtn   = mkMediaBtn("VIEW", 0, 0.14, Color3.fromRGB(95, 215, 250))
	local srcTabBtn  = mkMediaBtn("SRC", 0.14, 0.14, Color3.fromRGB(210, 180, 255))
	local sndPlayBtn = mkMediaBtn("SND", 0.28, 0.16, Color3.fromRGB(95, 225, 160))
	local sndStopBtn = mkMediaBtn("STOP", 0.44, 0.16, Color3.fromRGB(240, 100, 100))
	local animBtn    = mkMediaBtn("ANM", 0.60, 0.18, Color3.fromRGB(245, 200, 85))
	local copySrcBtn = mkMediaBtn("CPY SRC", 0.78, 0.22, Color3.fromRGB(235, 240, 250))

	local vp = Instance.new("ViewportFrame")
	vp.Size = UDim2.new(1, 0, 0.48, -6)
	vp.Position = UDim2.new(0, 0, 0, 30)
	vp.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
	vp.BorderSizePixel = 0
	vp.Active = true
	vp.Ambient = Color3.fromRGB(185, 195, 215)
	vp.LightColor = Color3.fromRGB(255, 255, 255)
	vp.Parent = rightCol
	Instance.new("UICorner", vp).CornerRadius = UDim.new(0, 6)

	local vpCam = Instance.new("Camera")
	vpCam.Parent = vp
	vp.CurrentCamera = vpCam

	local srcScroll = Instance.new("ScrollingFrame")
	srcScroll.Size = UDim2.new(1, 0, 0.48, -6)
	srcScroll.Position = UDim2.new(0, 0, 0, 30)
	srcScroll.BackgroundColor3 = Color3.fromRGB(11, 13, 18)
	srcScroll.BorderSizePixel = 0
	srcScroll.ScrollBarThickness = 5
	srcScroll.ScrollingDirection = Enum.ScrollingDirection.XY
	srcScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	srcScroll.ClipsDescendants = true
	srcScroll.Visible = false
	srcScroll.Parent = rightCol
	Instance.new("UICorner", srcScroll).CornerRadius = UDim.new(0, 6)

	local srcLabel = Instance.new("TextLabel")
	srcLabel.Size = UDim2.new(1, -12, 0, 20)
	srcLabel.Position = UDim2.new(0, 6, 0, 4)
	srcLabel.BackgroundTransparency = 1
	srcLabel.Font = Enum.Font.Code
	srcLabel.Text = ""
	srcLabel.TextColor3 = Color3.fromRGB(215, 232, 248)
	srcLabel.TextSize = 9.5
	srcLabel.TextXAlignment = Enum.TextXAlignment.Left
	srcLabel.TextYAlignment = Enum.TextYAlignment.Top
	srcLabel.TextWrapped = false
	srcLabel.RichText = false
	srcLabel.Parent = srcScroll

	local vpBar = Instance.new("Frame")
	vpBar.Size = UDim2.new(0, 108, 0, 22)
	vpBar.Position = UDim2.new(1, -114, 1, -28)
	vpBar.BackgroundTransparency = 1
	vpBar.Parent = vp

	local function mkVpBtn(txt, x, w)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, w, 1, 0)
		b.Position = UDim2.new(0, x, 0, 0)
		b.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
		b.BackgroundTransparency = 0.2
		b.Font = Enum.Font.GothamBold
		b.Text = txt
		b.TextColor3 = Color3.fromRGB(235, 242, 250)
		b.TextSize = 8.5
		b.Parent = vpBar
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
		return b
	end

	local rotBtn  = mkVpBtn("ROT", 0, 32)
	local zoomIn  = mkVpBtn("+", 36, 22)
	local zoomOut = mkVpBtn("-", 62, 22)
	local hlBtn   = mkVpBtn("HL", 88, 20)

	local metaBox = Instance.new("TextLabel")
	metaBox.Size = UDim2.new(1, 0, 0.28, -4)
	metaBox.Position = UDim2.new(0, 0, 0.56, 2)
	metaBox.BackgroundColor3 = Color3.fromRGB(18, 20, 27)
	metaBox.BorderSizePixel = 0
	metaBox.Font = Enum.Font.GothamBold
	metaBox.Text = "Select an item"
	metaBox.TextColor3 = Color3.fromRGB(215, 224, 238)
	metaBox.TextSize = 9.5
	metaBox.TextWrapped = true
	metaBox.TextXAlignment = Enum.TextXAlignment.Left
	metaBox.TextYAlignment = Enum.TextYAlignment.Top
	metaBox.Parent = rightCol
	Instance.new("UICorner", metaBox).CornerRadius = UDim.new(0, 6)

	local actionBar = Instance.new("Frame")
	actionBar.Size = UDim2.new(1, 0, 0.14, 0)
	actionBar.Position = UDim2.new(0, 0, 0.86, 0)
	actionBar.BackgroundTransparency = 1
	actionBar.Parent = rightCol

	local function mkActBtn(txt, x, w, col)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(w, -3, 1, 0)
		b.Position = UDim2.new(x, 0, 0, 0)
		b.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
		b.Font = Enum.Font.GothamBold
		b.Text = txt
		b.TextColor3 = col
		b.TextSize = 9
		b.Parent = actionBar
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		return b
	end

	local copyPathBtn = mkActBtn("PATH", 0, 0.2, Color3.fromRGB(95, 215, 250))
	local jsonBtn     = mkActBtn("JSON", 0.2, 0.2, Color3.fromRGB(95, 225, 160))
	local rbxmBtn     = mkActBtn("RBXM", 0.4, 0.2, Color3.fromRGB(245, 200, 85))
	local tpBtn       = mkActBtn("TP", 0.6, 0.2, Color3.fromRGB(210, 180, 255))
	local enterBtn    = mkActBtn("ENTER", 0.8, 0.2, Color3.fromRGB(235, 240, 250))

	minBtn.MouseButton1Click:Connect(function()
		local collapsed = body.Visible
		body.Visible = not collapsed
		panel.Size = collapsed and UDim2.new(0, 660, 0, 34) or UDim2.new(0, 660, 0, 360)
	end)

	sg.Parent = guiRoot

	return {
		guiRoot = guiRoot,
		sg = sg,
		panel = panel,
		pathLbl = pathLbl,
		searchBox = searchBox,
		rootBtns = rootBtns,
		treeFrame = treeFrame,
		vp = vp,
		vpCam = vpCam,
		vpBar = vpBar,
		srcScroll = srcScroll,
		srcLabel = srcLabel,
		metaBox = metaBox,
		buttons = {
			back = backBtn,
			up = upBtn,
			close = closeBtn,
			vpTab = vpTabBtn,
			srcTab = srcTabBtn,
			sndPlay = sndPlayBtn,
			sndStop = sndStopBtn,
			anim = animBtn,
			copySrc = copySrcBtn,
			rot = rotBtn,
			zoomIn = zoomIn,
			zoomOut = zoomOut,
			hl = hlBtn,
			copyPath = copyPathBtn,
			json = jsonBtn,
			rbxm = rbxmBtn,
			tp = tpBtn,
			enter = enterBtn,
		},
	}
end
