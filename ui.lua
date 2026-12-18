local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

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

local TOUCH = UserInputService.TouchEnabled

local Theme = {
	Bg         = Color3.fromRGB(13, 15, 20),
	Surface    = Color3.fromRGB(20, 23, 31),
	Surface2   = Color3.fromRGB(28, 32, 43),
	Surface3   = Color3.fromRGB(39, 44, 58),
	Stroke     = Color3.fromRGB(44, 50, 65),
	Text       = Color3.fromRGB(234, 239, 247),
	SubText    = Color3.fromRGB(135, 146, 166),
	Accent     = Color3.fromRGB(86, 156, 255),
	AccentSoft = Color3.fromRGB(27, 45, 77),
	OnAccent   = Color3.fromRGB(10, 16, 28),
	Success    = Color3.fromRGB(88, 208, 150),
	Danger     = Color3.fromRGB(244, 100, 100),
	Warn       = Color3.fromRGB(245, 200, 85),

	Font       = Enum.Font.GothamMedium,
	FontBold   = Enum.Font.GothamBold,
	Mono       = Enum.Font.Code,

	TextSize   = TOUCH and 14 or 13,
	Small      = TOUCH and 12 or 11,

	Radius     = UDim.new(0, 12),
	RadiusSm   = UDim.new(0, 8),

	Btn        = TOUCH and 38 or 32,
	Top        = TOUCH and 46 or 40,
	Row        = TOUCH and 42 or 36,
	Nav        = TOUCH and 52 or 46,
}

local Icons = {
	back = "‹", up = "↑", min = "—", close = "✕",
	search = "🔍", clear = "✕", chevron = "›",
	explorer = "🗂", inspect = "🔎",
	view = "👁", src = "📜", more = "•••",
	rot = "🔄", zoomIn = "+", zoomOut = "−", hl = "💡", fx = "✨",
	path = "🔗", json = "{ }", rbxm = "📦", tp = "📍", enter = "⤵",
	snd = "🔊", stop = "⏹", anim = "🎬", copySrc = "📋", dl = "⬇",
}

local ClassIcons = {
	Workspace = "🌍", Players = "👥", Player = "👤", Lighting = "☀️",
	ReplicatedStorage = "🗄", ReplicatedFirst = "🗄", ServerStorage = "🗄",
	ServerScriptService = "📜", StarterGui = "🖥", StarterPack = "🎒",
	StarterPlayer = "🧍", SoundService = "🔊", Teams = "🚩", Chat = "💬",
	CoreGui = "🖥", Folder = "📁", Model = "🧊", Part = "🟦", MeshPart = "🔷",
	UnionOperation = "🟪", SpawnLocation = "📍", Seat = "💺", VehicleSeat = "🚗",
	Script = "📜", LocalScript = "📜", ModuleScript = "📦",
	RemoteEvent = "📡", RemoteFunction = "📡", UnreliableRemoteEvent = "📡",
	BindableEvent = "🔔", BindableFunction = "🔔",
	Sound = "🔊", SoundGroup = "🎚", Animation = "🎬", Animator = "🎬",
	AnimationController = "🎬", Humanoid = "🧍", Camera = "🎥", Tool = "🔧",
	Accessory = "🎩", Decal = "🖼", Texture = "🖼", ImageLabel = "🖼", ImageButton = "🖼",
	TextLabel = "🔤", TextButton = "🔘", TextBox = "⌨", Frame = "▭", ScrollingFrame = "↕",
	ScreenGui = "🖥", BillboardGui = "🖥", SurfaceGui = "🖥",
	ParticleEmitter = "✨", Fire = "🔥", Smoke = "💨", Sparkles = "✨", Beam = "⚡", Trail = "〰",
	PointLight = "💡", SpotLight = "💡", SurfaceLight = "💡",
	Attachment = "📎", Weld = "🔗", WeldConstraint = "🔗", Motor6D = "🔗",
	Configuration = "⚙", Sky = "🌤", Atmosphere = "🌫", Terrain = "⛰",
}

local IsAFallbacks = {
	{ "LuaSourceContainer", "📜" }, { "BasePart", "🟦" }, { "GuiObject", "▭" },
	{ "LayerCollector", "🖥" }, { "ValueBase", "🔢" }, { "Light", "💡" },
	{ "JointInstance", "🔗" }, { "Constraint", "⛓" }, { "Model", "🧊" },
	{ "PostEffect", "🎞" },
}

local function iconForClass(x)
	local className, inst
	if typeof(x) == "Instance" then
		inst, className = x, x.ClassName
	else
		className = tostring(x or "")
	end
	local direct = ClassIcons[className]
	if direct then return direct end
	if inst then
		for _, pair in ipairs(IsAFallbacks) do
			local ok, res = pcall(inst.IsA, inst, pair[1])
			if ok and res then return pair[2] end
		end
	end
	return "🔹"
end

local function new(class, props, parent)
	local o = Instance.new(class)
	if o:IsA("GuiObject") then
		o.BorderSizePixel = 0
		if props.BackgroundColor3 == nil and props.BackgroundTransparency == nil then
			o.BackgroundTransparency = 1
		end
	end
	if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
		o.Font = Theme.Font
		o.TextColor3 = Theme.Text
		o.TextSize = Theme.TextSize
	end
	if o:IsA("GuiButton") then o.AutoButtonColor = false end
	for k, v in pairs(props) do
		if k ~= "Parent" then
			pcall(function() o[k] = v end)
		end
	end
	o.Parent = props.Parent or parent
	return o
end

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = r or Theme.Radius
	c.Parent = parent
	return c
end

local function stroke(parent, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Theme.Stroke
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function pad(parent, l, t, r, b)
	local p = Instance.new("UIPadding")
	p.PaddingLeft = UDim.new(0, l or 0)
	p.PaddingTop = UDim.new(0, t or 0)
	p.PaddingRight = UDim.new(0, r or 0)
	p.PaddingBottom = UDim.new(0, b or 0)
	p.Parent = parent
	return p
end

local function list(parent, dir, gap)
	local l = Instance.new("UIListLayout")
	l.FillDirection = dir or Enum.FillDirection.Vertical
	l.Padding = UDim.new(0, gap or 0)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = parent
	return l
end

local function tween(obj, t, props)
	TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function isPress(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

local function interactive(btn, base, hover, press)
	local ctl = { base = base, hover = hover or base, press = press or hover or base }
	btn.BackgroundColor3 = base
	btn.MouseEnter:Connect(function() tween(btn, 0.12, { BackgroundColor3 = ctl.hover }) end)
	btn.MouseLeave:Connect(function() tween(btn, 0.15, { BackgroundColor3 = ctl.base }) end)
	btn.InputBegan:Connect(function(i)
		if isPress(i) then tween(btn, 0.05, { BackgroundColor3 = ctl.press }) end
	end)
	btn.InputEnded:Connect(function(i)
		if isPress(i) then
			local c = (i.UserInputType == Enum.UserInputType.Touch) and ctl.base or ctl.hover
			tween(btn, 0.18, { BackgroundColor3 = c })
		end
	end)
	function ctl.set(b, h, p)
		ctl.base, ctl.hover, ctl.press = b, h or b, p or h or b
		tween(btn, 0.15, { BackgroundColor3 = b })
	end
	return ctl
end

local function iconButton(parent, glyph, color, order)
	local b = new("TextButton", {
		Size = UDim2.fromOffset(Theme.Btn, Theme.Btn),
		Text = glyph, Font = Theme.FontBold,
		TextSize = TOUCH and 18 or 16,
		TextColor3 = color or Theme.Text,
		LayoutOrder = order or 0,
		BackgroundColor3 = Theme.Surface2,
		Parent = parent,
	})
	corner(b, Theme.RadiusSm)
	interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
	return b
end

local function tile(parent, glyph, label, order, color)
	local b = new("TextButton", {
		Text = "", LayoutOrder = order, BackgroundColor3 = Theme.Surface2, Parent = parent,
	})
	corner(b, Theme.RadiusSm)
	interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
	new("TextLabel", {
		Name = "Icon", Size = UDim2.new(1, 0, 0.56, 0), Position = UDim2.new(0, 0, 0, 3),
		Text = glyph, Font = Theme.FontBold, TextSize = TOUCH and 18 or 16,
		TextColor3 = color or Theme.Text, Parent = b,
	})
	new("TextLabel", {
		Name = "Label", Size = UDim2.new(1, -4, 0.36, 0), Position = UDim2.new(0, 2, 0.60, 0),
		Text = label, Font = Theme.Font, TextSize = Theme.Small,
		TextColor3 = Theme.SubText, TextTruncate = Enum.TextTruncate.AtEnd, Parent = b,
	})
	return b
end

local function scroller(parent, props)
	local s = new("ScrollingFrame", {
		ScrollBarThickness = TOUCH and 5 or 4,
		ScrollBarImageColor3 = Theme.SubText,
		ScrollBarImageTransparency = 0.45,
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(),
		Parent = parent,
	})
	for k, v in pairs(props or {}) do s[k] = v end
	return s
end

local function viewport()
	local cam = Workspace.CurrentCamera
	return cam and cam.ViewportSize or Vector2.new(1280, 720)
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

	local conns = {}
	local function connect(signal, fn)
		local c = signal:Connect(fn)
		conns[#conns + 1] = c
		return c
	end

	local state = {
		compact = false, minimized = false, positioned = false,
		page = "explorer", mode = "view", toastBottom = 14,
	}
	local TOP = Theme.Top
	local applyLayout

	local sg = new("ScreenGui", {
		Name = "GameInspectorPanelGui", ResetOnSpawn = false, IgnoreGuiInset = true,
		DisplayOrder = 10000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})

	local panel = new("Frame", {
		Name = "Panel", Size = UDim2.fromOffset(660, 360), Position = UDim2.fromOffset(40, 40),
		BackgroundColor3 = Theme.Bg, Active = true, ClipsDescendants = true, Parent = sg,
	})
	corner(panel, Theme.Radius)
	stroke(panel, Theme.Stroke, 1)

	local topBar = new("Frame", {
		Name = "TopBar", Size = UDim2.new(1, 0, 0, TOP), BackgroundColor3 = Theme.Surface,
		Active = true, Parent = panel,
	})
	corner(topBar, Theme.Radius)
	new("Frame", {
		Name = "Fill", Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14),
		BackgroundColor3 = Theme.Surface, Parent = topBar,
	})
	new("Frame", {
		Name = "Divider", Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
		BackgroundColor3 = Theme.Stroke, Parent = topBar,
	})

	local B = Theme.Btn
	local leftGroup = new("Frame", {
		Size = UDim2.fromOffset(2 * B + 4, B), AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0), Parent = topBar,
	})
	list(leftGroup, Enum.FillDirection.Horizontal, 4)
	local rightGroup = new("Frame", {
		Size = UDim2.fromOffset(2 * B + 4, B), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0), Parent = topBar,
	})
	local rl = list(rightGroup, Enum.FillDirection.Horizontal, 4)
	rl.HorizontalAlignment = Enum.HorizontalAlignment.Right

	local backBtn  = iconButton(leftGroup, Icons.back, Theme.Accent, 1)
	local upBtn    = iconButton(leftGroup, Icons.up, Theme.Accent, 2)
	local minBtn   = iconButton(rightGroup, Icons.min, Theme.Text, 1)
	local closeBtn = iconButton(rightGroup, Icons.close, Theme.Danger, 2)
	backBtn.TextSize = TOUCH and 24 or 22

	local sideW = 8 + 2 * B + 4 + 8
	local pathLbl = new("TextLabel", {
		Name = "Path", Size = UDim2.new(1, -(sideW * 2), 1, 0), Position = UDim2.new(0, sideW, 0, 0),
		Text = "Workspace", Font = Theme.FontBold, TextSize = Theme.TextSize,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = topBar,
	})

	do
		local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
		topBar.InputBegan:Connect(function(input)
			if dragging then return end
			if isPress(input) then
				dragging, dragInput = true, input
				dragStart = input.Position
				startPos = Vector2.new(panel.Position.X.Offset, panel.Position.Y.Offset)
			end
		end)
		connect(UserInputService.InputChanged, function(input)
			if not dragging then return end
			local ok = input.UserInputType == Enum.UserInputType.MouseMovement
				or (input.UserInputType == Enum.UserInputType.Touch and input == dragInput)
			if not ok then return end
			local d = input.Position - dragStart
			local vs = viewport()
			local w = panel.AbsoluteSize.X
			local x = math.clamp(startPos.X + d.X, 60 - w, vs.X - 60)
			local y = math.clamp(startPos.Y + d.Y, 0, vs.Y - TOP)
			panel.Position = UDim2.fromOffset(x, y)
		end)
		connect(UserInputService.InputEnded, function(input)
			if input == dragInput then dragging, dragInput = false, nil end
		end)
	end

	local body = new("Frame", {
		Name = "Body", Size = UDim2.new(1, 0, 1, -TOP), Position = UDim2.new(0, 0, 0, TOP),
		ClipsDescendants = true, Parent = panel,
	})
	local content = new("Frame", { Name = "Content", Size = UDim2.fromScale(1, 1), Parent = body })
	pad(content, 8, 8, 8, 8)

	local explorerPage = new("Frame", { Name = "ExplorerPage", Size = UDim2.fromScale(1, 1), Parent = content })
	local detailsPage  = new("Frame", { Name = "DetailsPage",  Size = UDim2.fromScale(1, 1), Parent = content })

	local SEARCH_H = B + 2
	local searchWrap = new("Frame", {
		Name = "SearchWrap", Size = UDim2.new(1, 0, 0, SEARCH_H), BackgroundColor3 = Theme.Surface2,
		Parent = explorerPage,
	})
	corner(searchWrap, Theme.RadiusSm)
	local searchStroke = stroke(searchWrap, Theme.Stroke, 1)
	new("TextLabel", {
		Size = UDim2.new(0, 34, 1, 0), Text = Icons.search, TextSize = 15, Parent = searchWrap,
	})
	local searchBox = new("TextBox", {
		Name = "Search", Size = UDim2.new(1, -72, 1, 0), Position = UDim2.new(0, 34, 0, 0),
		PlaceholderText = "Search name or class…", PlaceholderColor3 = Theme.SubText,
		Text = "", ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = searchWrap,
	})
	local clearBtn = new("TextButton", {
		Size = UDim2.new(0, 36, 1, 0), Position = UDim2.new(1, -36, 0, 0),
		Text = Icons.clear, TextColor3 = Theme.SubText, TextSize = 14, Visible = false,
		Parent = searchWrap,
	})
	searchBox.Focused:Connect(function() tween(searchStroke, 0.15, { Color = Theme.Accent }) end)
	searchBox.FocusLost:Connect(function() tween(searchStroke, 0.15, { Color = Theme.Stroke }) end)
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		clearBtn.Visible = searchBox.Text ~= ""
	end)
	clearBtn.Activated:Connect(function() searchBox.Text = "" end)

	local hasRoots = #roots > 0
	local CHIP_H = TOUCH and 32 or 28
	local rootBar = new("ScrollingFrame", {
		Name = "Roots", Size = UDim2.new(1, 0, 0, CHIP_H), Position = UDim2.new(0, 0, 0, SEARCH_H + 6),
		ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		Visible = hasRoots, Parent = explorerPage,
	})
	list(rootBar, Enum.FillDirection.Horizontal, 6)

	local rootBtns = {}
	for i, r in ipairs(roots) do
		local ic = r.icon or ClassIcons[r.className or r.label]
		local b = new("TextButton", {
			Name = "Root_" .. tostring(r.label), Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = i,
			Text = (ic and (ic .. "  ") or "") .. tostring(r.label),
			Font = Theme.FontBold, TextSize = Theme.Small + 1, TextColor3 = Theme.Text,
			BackgroundColor3 = Theme.Surface2, Parent = rootBar,
		})
		corner(b, UDim.new(1, 0))
		pad(b, 12, 0, 12, 0)
		local ctl = interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
		rootBtns[i] = { button = b, root = r, ctl = ctl }
	end
	local function setActiveRoot(idx)
		for i, e in ipairs(rootBtns) do
			if i == idx then
				e.ctl.set(Theme.Accent, Theme.Accent, Theme.Accent)
				e.button.TextColor3 = Theme.OnAccent
			else
				e.ctl.set(Theme.Surface2, Theme.Surface3, Theme.Stroke)
				e.button.TextColor3 = Theme.Text
			end
		end
	end

	local treeTop = SEARCH_H + 6 + (hasRoots and (CHIP_H + 6) or 0)
	local treeCard = new("Frame", {
		Name = "TreeCard", Size = UDim2.new(1, 0, 1, -treeTop), Position = UDim2.new(0, 0, 0, treeTop),
		BackgroundColor3 = Theme.Surface, ClipsDescendants = true, Parent = explorerPage,
	})
	corner(treeCard, Theme.RadiusSm)
	stroke(treeCard, Theme.Stroke, 1)

	local treeFrame = scroller(treeCard, {
		Name = "Tree", Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1, BorderSizePixel = 0,
	})
	pad(treeFrame, 6, 6, 6, 6)
	list(treeFrame, Enum.FillDirection.Vertical, 2)

	local emptyLbl = new("TextLabel", {
		Name = "Empty", Size = UDim2.new(1, -24, 0, 60), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Text = "", TextColor3 = Theme.SubText,
		TextWrapped = true, Visible = false, Parent = treeCard,
	})

	local function clearTree()
		for _, c in ipairs(treeFrame:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
	end
	local function setEmpty(text)
		emptyLbl.Text = text or ""
		emptyLbl.Visible = text ~= nil
	end

	local function createRow(info)
		info = info or {}
		local inst = typeof(info.instance) == "Instance" and info.instance or nil
		local name = info.name or (inst and inst.Name) or "?"
		local className = info.className or (inst and inst.ClassName) or ""
		local depth = info.depth or 0
		local rowH = Theme.Row

		local row = new("TextButton", {
			Name = "Row", Size = UDim2.new(1, 0, 0, rowH), Text = "",
			LayoutOrder = info.order or 0, BackgroundColor3 = Theme.Surface, Parent = treeFrame,
		})
		corner(row, Theme.RadiusSm)
		local ctl = interactive(row, Theme.Surface, Theme.Surface2, Theme.Surface3)

		local bar = new("Frame", {
			Name = "SelBar", Size = UDim2.new(0, 3, 0.6, 0), AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Theme.Accent, Visible = false,
			Parent = row,
		})
		corner(bar, UDim.new(1, 0))

		local indent = 10 + depth * 14
		local iconLbl = new("TextLabel", {
			Name = "Icon", Size = UDim2.new(0, 24, 1, 0), Position = UDim2.new(0, indent, 0, 0),
			Text = iconForClass(inst or className), TextSize = TOUCH and 18 or 16, Parent = row,
		})
		local chevW = TOUCH and 40 or 30
		local nameH = math.floor(rowH * 0.52)
		local textX = indent + 30
		local nameLbl = new("TextLabel", {
			Name = "Name", Size = UDim2.new(1, -(textX + chevW), 0, nameH),
			Position = UDim2.new(0, textX, 0, 3), Text = tostring(name),
			Font = Theme.FontBold, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		local classLbl = new("TextLabel", {
			Name = "Class", Size = UDim2.new(1, -(textX + chevW), 0, rowH - nameH - 5),
			Position = UDim2.new(0, textX, 0, 3 + nameH), Text = className,
			TextColor3 = Theme.SubText, TextSize = Theme.Small - 1,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = row,
		})
		local chev = new("TextButton", {
			Name = "Chevron", Size = UDim2.new(0, chevW, 1, 0), Position = UDim2.new(1, -chevW, 0, 0),
			Text = Icons.chevron, Font = Theme.FontBold, TextSize = 22,
			TextColor3 = Theme.SubText, Visible = info.hasChildren and true or false, Parent = row,
		})

		local obj = { button = row, chevron = chev, icon = iconLbl, nameLabel = nameLbl, classLabel = classLbl }
		function obj.setSelected(sel)
			bar.Visible = sel and true or false
			if sel then
				ctl.set(Theme.AccentSoft, Theme.AccentSoft, Theme.AccentSoft)
			else
				ctl.set(Theme.Surface, Theme.Surface2, Theme.Surface3)
			end
		end
		if info.selected then obj.setSelected(true) end
		return obj
	end

	local segBar = new("Frame", {
		Name = "Segment", Size = UDim2.new(1, 0, 0, B), BackgroundColor3 = Theme.Surface2,
		Parent = detailsPage,
	})
	corner(segBar, Theme.RadiusSm)
	pad(segBar, 3, 3, 3, 3)

	local vpTabBtn = new("TextButton", {
		Size = UDim2.new(0.40, -2, 1, 0), Position = UDim2.new(0, 0, 0, 0),
		Text = Icons.view .. " View", Font = Theme.FontBold, TextSize = Theme.Small + 1,
		BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0, TextColor3 = Theme.OnAccent,
		Parent = segBar,
	})
	corner(vpTabBtn, UDim.new(0, 6))

	local srcTabBtn = new("TextButton", {
		Size = UDim2.new(0.36, -2, 1, 0), Position = UDim2.new(0.40, 2, 0, 0),
		Text = Icons.src .. " Source", Font = Theme.FontBold, TextSize = Theme.Small + 1,
		BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1, TextColor3 = Theme.SubText,
		Parent = segBar,
	})
	corner(srcTabBtn, UDim.new(0, 6))

	local moreBtn = new("TextButton", {
		Name = "MoreMenu", Size = UDim2.new(0.24, -4, 1, 0), Position = UDim2.new(0.76, 4, 0, 0),
		Text = Icons.more, Font = Theme.FontBold, TextSize = Theme.Small + 2,
		BackgroundColor3 = Theme.Surface3, TextColor3 = Theme.Text,
		Parent = segBar,
	})
	corner(moreBtn, UDim.new(0, 6))

	local function styleSeg(b, active)
		tween(b, 0.15, {
			BackgroundTransparency = active and 0 or 1,
			TextColor3 = active and Theme.OnAccent or Theme.SubText,
		})
	end

	local middle = new("Frame", { Name = "Middle", Parent = detailsPage })

	local previewCard = new("Frame", {
		Name = "PreviewCard", Size = UDim2.new(1, 0, 0.72, -3), BackgroundColor3 = Theme.Surface,
		ClipsDescendants = true, Parent = middle,
	})
	corner(previewCard, Theme.RadiusSm)
	stroke(previewCard, Theme.Stroke, 1)

	local previewHint = new("TextLabel", {
		Name = "Hint", Size = UDim2.new(1, -24, 1, 0), Position = UDim2.new(0, 12, 0, 0),
		Text = "👆  Select an item to preview", TextColor3 = Theme.SubText, TextWrapped = true,
		Parent = previewCard,
	})

	local vp = new("ViewportFrame", {
		Name = "Viewport", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		Active = true, Ambient = Color3.fromRGB(185, 195, 215),
		LightColor = Color3.fromRGB(255, 255, 255), ZIndex = 2, Parent = previewCard,
	})
	local vpCam = Instance.new("Camera")
	vpCam.Parent = vp
	vp.CurrentCamera = vpCam

	local srcScroll = scroller(previewCard, {
		Name = "Source", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg,
		BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 3, Visible = false,
		ScrollingDirection = Enum.ScrollingDirection.XY,
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		ClipsDescendants = true,
	})
	pad(srcScroll, 10, 8, 10, 8)
	local srcLabel = new("TextLabel", {
		Name = "SourceText", Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY,
		Text = "-- Select a script to view its source", Font = Theme.Mono,
		TextSize = TOUCH and 13 or 12, TextColor3 = Color3.fromRGB(210, 226, 245),
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = false, RichText = false, Parent = srcScroll,
	})

	local ctrlW = 5 * (B - 6) + 20
	local vpBar = new("Frame", {
		Name = "ViewportControls", Size = UDim2.fromOffset(ctrlW, B - 6),
		AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -8, 1, -8), ZIndex = 5,
		Parent = previewCard,
	})
	local vbl = list(vpBar, Enum.FillDirection.Horizontal, 4)
	vbl.HorizontalAlignment = Enum.HorizontalAlignment.Right
	local function mkVpBtn(glyph, color, order)
		local b = iconButton(vpBar, glyph, color or Theme.Text, order)
		b.Size = UDim2.fromOffset(B - 6, B - 6)
		b.TextSize = 14
		b.ZIndex = 6
		b.BackgroundTransparency = 0.15
		return b
	end
	local rotBtn  = mkVpBtn(Icons.rot, Theme.Text, 1)
	local zoomIn  = mkVpBtn(Icons.zoomIn, Theme.Text, 2)
	local zoomOut = mkVpBtn(Icons.zoomOut, Theme.Text, 3)
	local hlBtn   = mkVpBtn(Icons.hl, Theme.Warn, 4)
	local fxBtn   = mkVpBtn(Icons.fx, Theme.Success, 5)

	local metaCard = new("Frame", {
		Name = "MetaCard", Size = UDim2.new(1, 0, 0.28, -3), Position = UDim2.new(0, 0, 0.72, 3),
		BackgroundColor3 = Theme.Surface, ClipsDescendants = true, Parent = middle,
	})
	corner(metaCard, Theme.RadiusSm)
	stroke(metaCard, Theme.Stroke, 1)
	local metaScroll = scroller(metaCard, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })
	pad(metaScroll, 10, 6, 10, 6)
	local metaBox = new("TextLabel", {
		Name = "Meta", Size = UDim2.new(1, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		Text = "Select an item", TextSize = Theme.Small + 1, TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Color3.fromRGB(205, 215, 232), Parent = metaScroll,
	})

	local modalBackdrop = new("TextButton", {
		Name = "ActionModalBackdrop", Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.55,
		Text = "", ZIndex = 60, Visible = false, Parent = panel,
	})

	local modalSheet = new("Frame", {
		Name = "ActionModalSheet", Size = UDim2.new(1, -24, 0, 270),
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = Theme.Surface, ZIndex = 61, Parent = modalBackdrop,
	})
	corner(modalSheet, Theme.Radius)
	stroke(modalSheet, Theme.Stroke, 1)
	pad(modalSheet, 12, 10, 12, 12)

	local modalHeader = new("Frame", {
		Size = UDim2.new(1, 0, 0, 32), ZIndex = 62, Parent = modalSheet,
	})
	new("TextLabel", {
		Size = UDim2.new(1, -40, 1, 0), Text = "Actions & Exports",
		Font = Theme.FontBold, TextSize = Theme.TextSize,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 63, Parent = modalHeader,
	})
	local modalCloseBtn = iconButton(modalHeader, Icons.close, Theme.Danger, 1)
	modalCloseBtn.Size = UDim2.fromOffset(30, 30)
	modalCloseBtn.AnchorPoint = Vector2.new(1, 0.5)
	modalCloseBtn.Position = UDim2.new(1, 0, 0.5, 0)
	modalCloseBtn.ZIndex = 63

	local actions = new("Frame", {
		Name = "Actions", Size = UDim2.new(1, 0, 1, -40), Position = UDim2.new(0, 0, 0, 40),
		ZIndex = 62, Parent = modalSheet,
	})
	local grid = Instance.new("UIGridLayout")
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	grid.CellPadding = UDim2.fromOffset(8, 8)
	grid.FillDirectionMaxCells = 3
	grid.CellSize = UDim2.new(1 / 3, -6, 0, TOUCH and 56 or 52)
	grid.Parent = actions

	local copyPathBtn = tile(actions, Icons.path,    "Path",     1)
	local jsonBtn     = tile(actions, Icons.json,    "JSON",     2)
	local rbxmBtn     = tile(actions, Icons.rbxm,    "RBXM",     3)
	local tpBtn       = tile(actions, Icons.tp,      "TP",       4)
	local enterBtn    = tile(actions, Icons.enter,   "Enter",    5, Theme.Accent)
	local sndPlayBtn  = tile(actions, Icons.snd,     "Sound",    6, Theme.Success)
	local sndStopBtn  = tile(actions, Icons.stop,    "Stop",     7, Theme.Danger)
	local animBtn     = tile(actions, Icons.anim,    "Anim",     8)
	local dlAssetBtn  = tile(actions, Icons.dl,      "Download", 9, Theme.Warn)
	local copySrcBtn  = tile(actions, Icons.copySrc, "Copy Src", 10)

	local function setModalOpen(open)
		modalBackdrop.Visible = open and true or false
	end
	moreBtn.Activated:Connect(function() setModalOpen(not modalBackdrop.Visible) end)
	modalCloseBtn.Activated:Connect(function() setModalOpen(false) end)
	modalBackdrop.Activated:Connect(function() setModalOpen(false) end)

	local NAV = Theme.Nav
	local nav = new("Frame", {
		Name = "Nav", Size = UDim2.new(1, 0, 0, NAV), Position = UDim2.new(0, 0, 1, -NAV),
		BackgroundColor3 = Theme.Surface, Visible = false, Parent = body,
	})
	new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, Parent = nav })

	local navTabs = {}
	local function mkNavTab(name, glyph, label, x)
		local b = new("TextButton", {
			Name = name, Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(x, 0, 0, 0),
			Text = "", Parent = nav,
		})
		local ind = new("Frame", {
			Name = "Indicator", Size = UDim2.new(0, 40, 0, 3), AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 1), BackgroundColor3 = Theme.Accent, Parent = b,
		})
		corner(ind, UDim.new(1, 0))
		local ic = new("TextLabel", {
			Name = "Icon", Size = UDim2.new(1, 0, 0.55, 0), Position = UDim2.new(0, 0, 0, 5),
			Text = glyph, TextSize = 19, Parent = b,
		})
		local tx = new("TextLabel", {
			Name = "Label", Size = UDim2.new(1, 0, 0.32, 0), Position = UDim2.new(0, 0, 0.62, 0),
			Text = label, Font = Theme.FontBold, TextSize = Theme.Small, Parent = b,
		})
		navTabs[name] = { button = b, indicator = ind, icon = ic, label = tx }
		return b
	end
	mkNavTab("explorer", Icons.explorer, "Explorer", 0)
	mkNavTab("details", Icons.inspect, "Inspect", 0.5)

	local function styleNav()
		for name, t in pairs(navTabs) do
			local active = state.page == name
			t.indicator.Visible = active
			t.label.TextColor3 = active and Theme.Accent or Theme.SubText
			t.icon.TextTransparency = active and 0 or 0.45
		end
	end

	local toastFrame = new("Frame", {
		Name = "Toast", Size = UDim2.new(0, 0, 0, 36), AutomaticSize = Enum.AutomaticSize.X,
		AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 60),
		BackgroundColor3 = Theme.Surface3, ZIndex = 100, Visible = false, Parent = panel,
	})
	corner(toastFrame, UDim.new(1, 0))
	stroke(toastFrame, Theme.Stroke, 1)
	pad(toastFrame, 14, 0, 14, 0)
	local tl = list(toastFrame, Enum.FillDirection.Horizontal, 8)
	tl.VerticalAlignment = Enum.VerticalAlignment.Center
	local toastIcon = new("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "ℹ",
		Font = Theme.FontBold, ZIndex = 101, LayoutOrder = 1, Parent = toastFrame,
	})
	local toastText = new("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "",
		ZIndex = 101, LayoutOrder = 2, Parent = toastFrame,
	})
	local toastToken = 0
	local function toast(text, kind)
		toastToken += 1
		local my = toastToken
		local col = (kind == "error" and Theme.Danger) or (kind == "success" and Theme.Success) or Theme.Accent
		toastIcon.Text = (kind == "error" and "⚠") or (kind == "success" and "✓") or "ℹ"
		toastIcon.TextColor3 = col
		toastText.Text = tostring(text)
		toastFrame.Visible = true
		toastFrame.Position = UDim2.new(0.5, 0, 1, 60)
		tween(toastFrame, 0.22, { Position = UDim2.new(0.5, 0, 1, -state.toastBottom) })
		task.delay(1.9, function()
			if toastToken == my and toastFrame.Parent then
				tween(toastFrame, 0.22, { Position = UDim2.new(0.5, 0, 1, 60) })
			end
		end)
	end

	local function setMode(mode)
		state.mode = mode
		local isView = mode ~= "src"
		vp.Visible = isView
		vpBar.Visible = isView
		previewHint.Visible = isView and previewHint.Visible
		srcScroll.Visible = not isView
		styleSeg(vpTabBtn, isView)
		styleSeg(srcTabBtn, not isView)
	end

	local function applyPages()
		if state.compact then
			explorerPage.Visible = state.page == "explorer"
			detailsPage.Visible = state.page == "details"
		else
			explorerPage.Visible = true
			detailsPage.Visible = true
		end
		styleNav()
	end

	local function showPage(name)
		state.page = (name == "details") and "details" or "explorer"
		applyPages()
	end

	applyLayout = function()
		local vs = viewport()
		local compact = vs.X < 720
		if compact ~= state.compact then state.positioned = false end
		state.compact = compact

		local w, h
		if compact then
			w = math.clamp(vs.X - 16, 280, 600)
			h = math.clamp(vs.Y - 16, 260, 680)
		else
			w = math.clamp(vs.X - 48, 560, 840)
			h = math.clamp(vs.Y - 48, 300, 520)
		end
		w, h = math.min(w, vs.X), math.min(h, vs.Y)

		panel.Size = UDim2.fromOffset(w, state.minimized and TOP or h)
		local px, py
		if not state.positioned then
			px, py = (vs.X - w) / 2, math.max(4, (vs.Y - h) / 2)
			state.positioned = true
		else
			px, py = panel.Position.X.Offset, panel.Position.Y.Offset
		end
		panel.Position = UDim2.fromOffset(
			math.clamp(px, 60 - w, vs.X - 60),
			math.clamp(py, 0, vs.Y - TOP)
		)

		body.Visible = not state.minimized
		nav.Visible = compact
		local navH = compact and NAV or 0
		content.Size = UDim2.new(1, 0, 1, -navH)
		state.toastBottom = 14 + navH

		if compact then
			explorerPage.Size = UDim2.fromScale(1, 1)
			detailsPage.Position = UDim2.new()
			detailsPage.Size = UDim2.fromScale(1, 1)
		else
			explorerPage.Size = UDim2.new(0.4, -4, 1, 0)
			detailsPage.Position = UDim2.new(0.4, 4, 0, 0)
			detailsPage.Size = UDim2.new(0.6, -4, 1, 0)
		end

		middle.Position = UDim2.new(0, 0, 0, B + 6)
		middle.Size = UDim2.new(1, 0, 1, -(B + 6))

		local sheetH = math.clamp(h - 24, 210, 320)
		modalSheet.Size = UDim2.new(1, -24, 0, sheetH)

		applyPages()
	end

	for name, t in pairs(navTabs) do
		t.button.Activated:Connect(function() showPage(name) end)
	end
	vpTabBtn.Activated:Connect(function() setMode("view") end)
	srcTabBtn.Activated:Connect(function() setMode("src") end)
	minBtn.Activated:Connect(function()
		state.minimized = not state.minimized
		minBtn.Text = state.minimized and "▢" or Icons.min
		applyLayout()
	end)

	local camConn
	local function hookCamera()
		if camConn then camConn:Disconnect() camConn = nil end
		local cam = Workspace.CurrentCamera
		if cam then
			camConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(applyLayout)
		end
	end
	hookCamera()
	connect(Workspace:GetPropertyChangedSignal("CurrentCamera"), function()
		hookCamera()
		applyLayout()
	end)

	local function destroy()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		if camConn then camConn:Disconnect() camConn = nil end
		pcall(function() sg:Destroy() end)
	end
	sg.Destroying:Connect(function()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		if camConn then camConn:Disconnect() end
	end)

	setMode("view")
	applyLayout()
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
			more = moreBtn,
			sndPlay = sndPlayBtn,
			sndStop = sndStopBtn,
			anim = animBtn,
			download = dlAssetBtn,
			copySrc = copySrcBtn,
			rot = rotBtn,
			zoomIn = zoomIn,
			zoomOut = zoomOut,
			hl = hlBtn,
			fx = fxBtn,
			copyPath = copyPathBtn,
			json = jsonBtn,
			rbxm = rbxmBtn,
			tp = tpBtn,
			enter = enterBtn,
		},

		theme = Theme,
		icons = Icons,
		previewHint = previewHint,
		navTabs = navTabs,
		createRow = createRow,
		clearTree = clearTree,
		setEmpty = setEmpty,
		setActiveRoot = setActiveRoot,
		setPath = function(t) pathLbl.Text = tostring(t) end,
		showPage = showPage,
		setMode = setMode,
		setModalOpen = setModalOpen,
		toast = toast,
		isCompact = function() return state.compact end,
		iconForClass = iconForClass,
		relayout = applyLayout,
		destroy = destroy,
	}
end
