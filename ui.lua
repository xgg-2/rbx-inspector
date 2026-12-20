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
	Bg         = Color3.fromRGB(12, 14, 19),
	Surface    = Color3.fromRGB(19, 22, 30),
	Surface2   = Color3.fromRGB(27, 31, 42),
	Surface3   = Color3.fromRGB(38, 43, 57),
	Stroke     = Color3.fromRGB(42, 48, 63),
	Text       = Color3.fromRGB(232, 237, 246),
	SubText    = Color3.fromRGB(133, 144, 164),
	Accent     = Color3.fromRGB(84, 154, 255),
	AccentSoft = Color3.fromRGB(26, 43, 74),
	OnAccent   = Color3.fromRGB(9, 15, 27),
	Success    = Color3.fromRGB(86, 206, 148),
	Danger     = Color3.fromRGB(244, 100, 100),
	Warn       = Color3.fromRGB(245, 200, 85),

	Font       = Enum.Font.GothamMedium,
	FontBold   = Enum.Font.GothamBold,
	Mono       = Enum.Font.Code,

	TextSize   = TOUCH and 14 or 13,
	Small      = TOUCH and 12 or 11,
	IconSize   = TOUCH and 20 or 18,

	Radius     = UDim.new(0, 14),
	RadiusMd   = UDim.new(0, 10),
	RadiusSm   = UDim.new(0, 8),

	Btn        = TOUCH and 40 or 34,
	Top        = TOUCH and 50 or 44,
	Row        = TOUCH and 42 or 34,
	Nav        = TOUCH and 56 or 50,
	Gap        = 8,
	Pad        = 10,
}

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
		if k ~= "Parent" then o[k] = v end
	end
	o.Parent = props.Parent or parent
	return o
end

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = r or Theme.RadiusMd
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

local function stack(parent, dir, gap)
	local l = Instance.new("UIListLayout")
	l.FillDirection = dir or Enum.FillDirection.Vertical
	l.Padding = UDim.new(0, gap or 0)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = parent
	return l
end

local HORIZONTAL = Enum.FillDirection.Horizontal

local function tween(obj, t, props)
	TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function L(x1, y1, x2, y2) return { "L", x1, y1, x2, y2 } end
local function R(x, y, w, h, r) return { "R", x, y, w, h, r or 0 } end
local function RF(x, y, w, h, r) return { "RF", x, y, w, h, r or 0 } end
local function C(cx, cy, rx, ry) return { "C", cx, cy, rx, ry or rx } end
local function CF(cx, cy, rx, ry) return { "CF", cx, cy, rx, ry or rx } end

local function poly(f, closed)
	local out, n = {}, #f / 2
	for i = 1, n - 1 do
		out[#out + 1] = L(f[2 * i - 1], f[2 * i], f[2 * i + 1], f[2 * i + 2])
	end
	if closed then out[#out + 1] = L(f[2 * n - 1], f[2 * n], f[1], f[2]) end
	return out
end

local function arc(cx, cy, rx, ry, a0, a1)
	local out, steps = {}, math.max(4, math.ceil(math.abs(a1 - a0) / 20))
	local px, py
	for i = 0, steps do
		local a = math.rad(a0 + (a1 - a0) * i / steps)
		local x, y = cx + rx * math.cos(a), cy + ry * math.sin(a)
		if px then out[#out + 1] = L(px, py, x, y) end
		px, py = x, y
	end
	return out
end

local function head(x, y, dx, dy, size)
	local m = math.sqrt(dx * dx + dy * dy)
	dx, dy = dx / m, dy / m
	local bx, by = x - dx * size, y - dy * size
	local nx, ny = -dy * size * 0.8, dx * size * 0.8
	return { L(x, y, bx + nx, by + ny), L(x, y, bx - nx, by - ny) }
end

local function join(...)
	local out = {}
	for _, part in ipairs({ ... }) do
		if type(part[1]) == "string" then
			out[#out + 1] = part
		else
			for _, s in ipairs(part) do out[#out + 1] = s end
		end
	end
	return out
end

local sunRays = {}
for i = 0, 7 do
	local a = math.rad(i * 45)
	sunRays[#sunRays + 1] = L(12 + 7 * math.cos(a), 12 + 7 * math.sin(a), 12 + 10 * math.cos(a), 12 + 10 * math.sin(a))
end

local Shapes = {
	chevronL  = poly({ 15, 5, 8, 12, 15, 19 }),
	chevronR  = poly({ 9, 5, 16, 12, 9, 19 }),
	chevronD  = poly({ 5, 9, 12, 16, 19, 9 }),
	up        = join(L(12, 19, 12, 5), poly({ 6, 11, 12, 5, 18, 11 })),
	min       = { L(5, 12, 19, 12) },
	close     = { L(6, 6, 18, 18), L(18, 6, 6, 18) },
	plus      = { L(12, 5, 12, 19), L(5, 12, 19, 12) },
	restore   = { R(5, 5, 14, 14, 2.5) },
	search    = join(C(10.5, 10.5, 6), L(15, 15, 20, 20)),
	list      = { L(9, 6, 20, 6), L(9, 12, 20, 12), L(9, 18, 20, 18), CF(4.5, 6, 1.3), CF(4.5, 12, 1.3), CF(4.5, 18, 1.3) },
	info      = join(C(12, 12, 9), L(12, 11, 12, 16), CF(12, 7.8, 1.1)),
	check     = poly({ 5, 12.5, 10, 17, 19, 7 }),
	eye       = join(C(12, 12, 10, 6), CF(12, 12, 2.5)),
	cube      = join(poly({ 12, 3, 20, 7.5, 20, 16.5, 12, 21, 4, 16.5, 4, 7.5 }, true), poly({ 4, 7.5, 12, 12, 20, 7.5 }), L(12, 12, 12, 21)),
	code      = join(poly({ 9, 7, 4, 12, 9, 17 }), poly({ 15, 7, 20, 12, 15, 17 })),
	rotate    = join(arc(12, 12, 7.5, 7.5, -50, 230), head(7.18, 6.26, 0.766, -0.643, 3.5)),
	scan      = join(poly({ 4, 9, 4, 4, 9, 4 }), poly({ 15, 4, 20, 4, 20, 9 }), poly({ 20, 15, 20, 20, 15, 20 }), poly({ 9, 20, 4, 20, 4, 15 })),
	crosshair = join(C(12, 12, 5), L(12, 2, 12, 6), L(12, 18, 12, 22), L(2, 12, 6, 12), L(18, 12, 22, 12)),
	link      = { R(3, 9, 11, 6, 3), R(10, 9, 11, 6, 3) },
	braces    = join(poly({ 10, 4, 8.5, 5.5, 8.5, 10, 6.5, 12, 8.5, 14, 8.5, 18.5, 10, 20 }), poly({ 14, 4, 15.5, 5.5, 15.5, 10, 17.5, 12, 15.5, 14, 15.5, 18.5, 14, 20 })),
	box       = join(R(4, 8, 16, 12, 1.5), poly({ 4, 8, 6, 4, 18, 4, 20, 8 }), L(10, 13, 14, 13)),
	enter     = join(L(4, 12, 15, 12), poly({ 10, 7, 15, 12, 10, 17 }), L(19, 5, 19, 19)),
	download  = join(L(12, 4, 12, 15), poly({ 7, 10, 12, 15, 17, 10 }), L(5, 20, 19, 20)),
	file      = join(poly({ 6, 3, 14, 3, 19, 8, 19, 21, 6, 21 }, true), poly({ 14, 3, 14, 8, 19, 8 })),
	speaker   = join(poly({ 4, 10, 8, 10, 13, 5, 13, 19, 8, 14, 4, 14 }, true), arc(13, 12, 5, 5, -45, 45), arc(13, 12, 9, 9, -45, 45)),
	stop      = { RF(6, 6, 12, 12, 2) },
	play      = join(C(12, 12, 9), poly({ 10, 8, 16, 12, 10, 16 }, true)),
	copy      = join(R(8, 8, 12, 12, 2), poly({ 4, 16, 4, 4, 16, 4 })),
	folder    = poly({ 3, 6, 9, 6, 11, 8.5, 21, 8.5, 21, 19, 3, 19 }, true),
	square    = { R(5, 5, 14, 14, 3) },
	diamond   = poly({ 12, 3, 21, 12, 12, 21, 3, 12 }, true),
	script    = join(poly({ 6, 3, 14, 3, 19, 8, 19, 21, 6, 21 }, true), poly({ 14, 3, 14, 8, 19, 8 }), L(9, 13, 16, 13), L(9, 17, 14, 17)),
	signal    = join(CF(12, 17, 1.4), arc(12, 17, 5, 5, -135, -45), arc(12, 17, 9, 9, -135, -45)),
	zap       = poly({ 13, 3, 5, 13, 12, 13, 11, 21, 19, 10, 12, 10 }, true),
	person    = join(C(12, 7, 3.5), poly({ 5, 21, 6, 15, 9, 13, 15, 13, 18, 15, 19, 21 })),
	users     = join(C(9, 8, 3), poly({ 3, 20, 4, 15, 7, 13, 11, 13, 14, 15, 15, 20 }), C(17, 9, 2.5), poly({ 17, 13, 20, 14, 21, 19 })),
	camera    = join(R(3, 7, 13, 11, 2), poly({ 16, 11, 21, 8, 21, 17, 16, 14 }, true)),
	tool      = join(C(16, 8, 4), L(13, 11, 5, 19)),
	window    = join(R(3, 5, 18, 14, 2), L(3, 9, 21, 9)),
	text      = { L(6, 6, 18, 6), L(12, 6, 12, 19) },
	image     = join(R(3, 4, 18, 16, 2), CF(9, 10, 1.6), poly({ 3, 18, 9, 13, 13, 17, 16, 14, 21, 18 })),
	bulb      = join(C(12, 10, 5), L(10, 17, 14, 17), L(10.5, 20, 13.5, 20)),
	sparkle   = poly({ 12, 3, 14, 10, 21, 12, 14, 14, 12, 21, 10, 14, 3, 12, 10, 10 }, true),
	hash      = { L(9, 4, 7, 20), L(17, 4, 15, 20), L(4, 9, 20, 9), L(3, 15, 19, 15) },
	globe     = join(C(12, 12, 9), C(12, 12, 4, 9), L(3, 12, 21, 12)),
	sun       = join(C(12, 12, 4), sunRays),
	database  = join(C(12, 6, 8, 3), L(4, 6, 4, 18), L(20, 6, 20, 18), arc(12, 12, 8, 3, 0, 180), arc(12, 18, 8, 3, 0, 180)),
	monitor   = join(R(3, 4, 18, 12, 2), L(9, 20, 15, 20), L(12, 16, 12, 20)),
	flag      = join(L(5, 21, 5, 3), poly({ 5, 4, 19, 4, 16, 8, 19, 12, 5, 12 })),
	sliders   = join(L(4, 8, 20, 8), L(4, 16, 20, 16), CF(9, 8, 2.4), CF(15, 16, 2.4)),
	mountain  = poly({ 2, 19, 9, 7, 13, 13, 16, 9, 22, 19 }, true),
	dot       = { C(12, 12, 4) },
}

local Tint = {}
local function tint(color, names)
	for _, n in ipairs(names) do Tint[n] = color end
end
tint(Color3.fromRGB(232, 189, 92), { "folder", "database", "flag" })
tint(Color3.fromRGB(110, 170, 255), { "script", "box", "code" })
tint(Color3.fromRGB(110, 205, 190), { "cube", "square", "diamond", "globe", "mountain", "model", "mesh", "union" })
tint(Color3.fromRGB(110, 214, 152), { "speaker", "play", "sliders" })
tint(Color3.fromRGB(188, 156, 255), { "window", "text", "image", "monitor" })
tint(Color3.fromRGB(250, 160, 100), { "signal", "zap" })
tint(Color3.fromRGB(245, 205, 100), { "bulb", "sun", "sparkle" })

local ClassIcons = {
	Workspace = "globe", Players = "users", Player = "person", Lighting = "sun",
	ReplicatedStorage = "database", ReplicatedFirst = "database", ServerStorage = "database",
	ServerScriptService = "script", StarterGui = "monitor", StarterPack = "box",
	StarterPlayer = "person", SoundService = "speaker", Teams = "flag", CoreGui = "monitor",
	Folder = "folder", Model = "model", Part = "cube", MeshPart = "mesh",
	UnionOperation = "union", SpawnLocation = "crosshair", Seat = "cube", VehicleSeat = "cube",
	Script = "script", LocalScript = "script", ModuleScript = "box",
	RemoteEvent = "signal", RemoteFunction = "signal", UnreliableRemoteEvent = "signal",
	BindableEvent = "zap", BindableFunction = "zap",
	Sound = "speaker", SoundGroup = "speaker", Animation = "play", Animator = "play",
	AnimationController = "play", Humanoid = "person", Camera = "camera", Tool = "tool",
	Accessory = "cube", Decal = "image", Texture = "image", ImageLabel = "image", ImageButton = "image",
	TextLabel = "text", TextButton = "text", TextBox = "text", Frame = "window", ScrollingFrame = "window",
	ScreenGui = "monitor", BillboardGui = "monitor", SurfaceGui = "monitor",
	ParticleEmitter = "sparkle", Fire = "sparkle", Smoke = "sparkle", Sparkles = "sparkle",
	Beam = "zap", Trail = "zap",
	PointLight = "bulb", SpotLight = "bulb", SurfaceLight = "bulb",
	Attachment = "crosshair", Weld = "link", WeldConstraint = "link", Motor6D = "link",
	Configuration = "sliders", Sky = "sun", Atmosphere = "sun", Terrain = "mountain",
}

local IsAFallbacks = {
	{ "LuaSourceContainer", "script" }, { "BasePart", "cube" }, { "GuiObject", "window" },
	{ "LayerCollector", "monitor" }, { "ValueBase", "hash" }, { "Light", "bulb" },
	{ "JointInstance", "link" }, { "Constraint", "link" }, { "Model", "model" },
	{ "PostEffect", "sparkle" },
}

local function iconForClass(x)
	local className, inst
	if typeof(x) == "Instance" then
		inst, className = x, x.ClassName
	else
		className = tostring(x or "")
	end
	local name = ClassIcons[className]
	if not name and inst then
		for _, pair in ipairs(IsAFallbacks) do
			local ok, res = pcall(inst.IsA, inst, pair[1])
			if ok and res then name = pair[2] break end
		end
	end
	name = name or "dot"
	return name, Tint[name] or Theme.SubText
end

local function buildIcon(name, size)
	local def = Shapes[name] or Shapes.dot
	local s = size / 24
	local t = math.max(1.5, size / 12)
	local white = Color3.new(1, 1, 1)
	local root = Instance.new("Frame")
	root.BackgroundTransparency = 1
	root.BorderSizePixel = 0
	root.Size = UDim2.fromOffset(size, size)

	local function frame(x, y, w, h)
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		f.BackgroundColor3 = white
		f.Size = UDim2.fromOffset(w, h)
		f.Position = UDim2.fromOffset(x, y)
		f.Parent = root
		return f
	end

	for _, sh in ipairs(def) do
		local k = sh[1]
		if k == "L" then
			local x1, y1, x2, y2 = sh[2] * s, sh[3] * s, sh[4] * s, sh[5] * s
			local dx, dy = x2 - x1, y2 - y1
			local f = frame((x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy) + t, t)
			f.AnchorPoint = Vector2.new(0.5, 0.5)
			f.Rotation = math.deg(math.atan2(dy, dx))
			corner(f, UDim.new(1, 0))
		elseif k == "RF" then
			local f = frame(sh[2] * s, sh[3] * s, sh[4] * s, sh[5] * s)
			corner(f, UDim.new(0, sh[6] * s))
		elseif k == "R" then
			local f = frame(sh[2] * s + t / 2, sh[3] * s + t / 2, sh[4] * s - t, sh[5] * s - t)
			f.BackgroundTransparency = 1
			corner(f, UDim.new(0, math.max(0, sh[6] * s - t / 2)))
			stroke(f, white, t)
		elseif k == "CF" then
			local cx, cy, rx, ry = sh[2] * s, sh[3] * s, sh[4] * s, sh[5] * s
			local f = frame(cx - rx, cy - ry, rx * 2, ry * 2)
			corner(f, UDim.new(1, 0))
		elseif k == "C" then
			local cx, cy, rx, ry = sh[2] * s, sh[3] * s, sh[4] * s, sh[5] * s
			local f = frame(cx - rx + t / 2, cy - ry + t / 2, rx * 2 - t, ry * 2 - t)
			f.BackgroundTransparency = 1
			corner(f, UDim.new(1, 0))
			stroke(f, white, t)
		end
	end
	return root
end

local Lucide = {
	["app-window"] = { 16898612629, 612, 820 },
	["arrow-down-to-line"] = { 16898612629, 661, 820 },
	["arrow-up"] = { 16898612629, 967, 355 },
	["atom"] = { 16898612629, 404, 918 },
	["bookmark"] = { 16898612819, 514, 918 },
	["box"] = { 16898612819, 771, 196 },
	["box-select"] = { 16898612819, 820, 147 },
	["boxes"] = { 16898612819, 196, 771 },
	["braces"] = { 16898612819, 147, 820 },
	["camera"] = { 16898612819, 967, 563 },
	["check"] = { 16898612819, 710, 869 },
	["chevron-down"] = { 16898612819, 196, 918 },
	["chevron-left"] = { 16898612819, 404, 967 },
	["chevron-right"] = { 16898612819, 869, 759 },
	["circle"] = { 16898613044, 771, 355 },
	["circle-alert"] = { 16898612819, 918, 808 },
	["circle-stop"] = { 16898613044, 49, 820 },
	["code"] = { 16898613044, 355, 869 },
	["combine"] = { 16898613044, 612, 869 },
	["component"] = { 16898613044, 967, 49 },
	["copy"] = { 16898613044, 918, 612 },
	["copy-plus"] = { 16898613044, 355, 918 },
	["corner-down-right"] = { 16898613044, 710, 820 },
	["crosshair"] = { 16898613044, 453, 869 },
	["database"] = { 16898613044, 710, 869 },
	["diamond"] = { 16898613044, 196, 918 },
	["download"] = { 16898613044, 820, 906 },
	["ellipsis"] = { 16898613353, 771, 49 },
	["eraser"] = { 16898613353, 820, 257 },
	["eye"] = { 16898613353, 771, 563 },
	["file"] = { 16898613353, 820, 661 },
	["file-code"] = { 16898613353, 869, 49 },
	["filter"] = { 16898613353, 612, 869 },
	["flag"] = { 16898613353, 98, 918 },
	["folder"] = { 16898613353, 404, 967 },
	["globe"] = { 16898613509, 771, 563 },
	["grid-3x3"] = { 16898613509, 98, 771 },
	["hash"] = { 16898613509, 147, 771 },
	["image"] = { 16898613509, 306, 918 },
	["info"] = { 16898613509, 612, 869 },
	["layers"] = { 16898613509, 98, 967 },
	["lightbulb"] = { 16898613509, 918, 196 },
	["link"] = { 16898613509, 918, 453 },
	["list-tree"] = { 16898613509, 453, 967 },
	["loader"] = { 16898613509, 710, 967 },
	["locate"] = { 16898613509, 869, 857 },
	["lock"] = { 16898613509, 918, 857 },
	["magnet"] = { 16898613509, 967, 906 },
	["maximize-2"] = { 16898613613, 820, 514 },
	["minus"] = { 16898613613, 771, 196 },
	["monitor"] = { 16898613613, 404, 820 },
	["moon"] = { 16898613613, 306, 918 },
	["mountain"] = { 16898613613, 869, 612 },
	["mouse-pointer-2"] = { 16898613613, 820, 661 },
	["move"] = { 16898613613, 453, 820 },
	["move-3d"] = { 16898613613, 514, 967 },
	["orbit"] = { 16898613613, 967, 612 },
	["package"] = { 16898613613, 918, 196 },
	["package-plus"] = { 16898613613, 661, 918 },
	["panel-left"] = { 16898613613, 967, 453 },
	["pause"] = { 16898613699, 0, 771 },
	["pencil"] = { 16898613699, 820, 257 },
	["person-standing"] = { 16898613699, 563, 771 },
	["play"] = { 16898613699, 918, 257 },
	["plus"] = { 16898613699, 257, 918 },
	["radio"] = { 16898613699, 306, 918 },
	["redo-2"] = { 16898613699, 49, 967 },
	["refresh-cw"] = { 16898613699, 404, 869 },
	["rotate-3d"] = { 16898613699, 147, 918 },
	["rotate-ccw"] = { 16898613699, 967, 355 },
	["rotate-cw"] = { 16898613699, 869, 453 },
	["ruler"] = { 16898613699, 710, 869 },
	["scale-3d"] = { 16898613699, 453, 918 },
	["scan"] = { 16898613699, 967, 196 },
	["search"] = { 16898613699, 918, 857 },
	["sliders-horizontal"] = { 16898613777, 820, 355 },
	["sparkles"] = { 16898613777, 918, 49 },
	["square"] = { 16898613777, 869, 710 },
	["star"] = { 16898613777, 967, 147 },
	["sun"] = { 16898613777, 967, 453 },
	["target"] = { 16898613869, 514, 771 },
	["trash-2"] = { 16898613869, 257, 918 },
	["type"] = { 16898613869, 967, 257 },
	["undo-2"] = { 16898613869, 771, 453 },
	["user"] = { 16898613869, 661, 869 },
	["user-round"] = { 16898613869, 967, 563 },
	["users"] = { 16898613869, 967, 98 },
	["video"] = { 16898613869, 355, 967 },
	["volume-2"] = { 16898613869, 771, 808 },
	["wrench"] = { 16898613869, 820, 906 },
	["x"] = { 16898613869, 869, 906 },
	["zap"] = { 16898613869, 918, 906 },
}

local IconMap = {
	chevronL = "chevron-left",
	chevronR = "chevron-right",
	chevronD = "chevron-down",
	up = "arrow-up",
	min = "minus",
	close = "x",
	plus = "plus",
	restore = "maximize-2",
	search = "search",
	list = "list-tree",
	info = "info",
	check = "check",
	eye = "eye",
	cube = "box",
	code = "code",
	rotate = "rotate-cw",
	scan = "scan",
	crosshair = "crosshair",
	link = "link",
	braces = "braces",
	box = "package",
	enter = "corner-down-right",
	download = "download",
	file = "file",
	speaker = "volume-2",
	stop = "circle-stop",
	play = "play",
	copy = "copy",
	folder = "folder",
	square = "square",
	diamond = "diamond",
	script = "file-code",
	signal = "radio",
	zap = "zap",
	person = "user",
	users = "users",
	camera = "camera",
	tool = "wrench",
	window = "app-window",
	text = "type",
	image = "image",
	bulb = "lightbulb",
	sparkle = "sparkles",
	hash = "hash",
	globe = "globe",
	sun = "sun",
	database = "database",
	monitor = "monitor",
	flag = "flag",
	sliders = "sliders-horizontal",
	mountain = "mountain",
	dot = "circle",
	model = "boxes",
	mesh = "component",
	union = "combine",
	trash = "trash-2",
	pencil = "pencil",
	clone = "copy-plus",
	video = "video",
	ellipsis = "ellipsis",
	filter = "filter",
	locate = "locate",
	refresh = "refresh-cw",
	lock = "lock",
	bookmark = "bookmark",
	star = "star",
	alert = "circle-alert",
}

local templates = {}

local function paintIcon(root, color)
	if root:IsA("ImageLabel") then
		root.ImageColor3 = color
		return
	end
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("UIStroke") then
			d.Color = color
		elseif d:IsA("Frame") and d.BackgroundTransparency < 1 then
			d.BackgroundColor3 = color
		end
	end
end

local function newIcon(name, parent, size, color)
	local data = Lucide[IconMap[name] or name]
	if data then
		local img = Instance.new("ImageLabel")
		img.BackgroundTransparency = 1
		img.BorderSizePixel = 0
		img.Image = "rbxassetid://" .. data[1]
		img.ImageRectSize = Vector2.new(48, 48)
		img.ImageRectOffset = Vector2.new(data[2], data[3])
		img.ImageColor3 = color or Theme.Text
		img.ScaleType = Enum.ScaleType.Fit
		img.Size = UDim2.fromOffset(size, size)
		img.Parent = parent
		return img
	end
	local key = name .. ":" .. tostring(size)
	local tpl = templates[key]
	if not tpl then
		tpl = buildIcon(name, size)
		templates[key] = tpl
	end
	local f = tpl:Clone()
	paintIcon(f, color or Theme.Text)
	f.Parent = parent
	return f
end

local function placeIcon(parent, name, size, color)
	local old = parent:FindFirstChild("Icon")
	if old then old:Destroy() end
	local ic = newIcon(name, parent, size, color)
	ic.Name = "Icon"
	ic.AnchorPoint = Vector2.new(0.5, 0.5)
	ic.Position = UDim2.fromScale(0.5, 0.5)
	return ic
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

local function iconButton(parent, iconName, color, order, size, iconSize)
	local b = new("TextButton", {
		Size = UDim2.fromOffset(size or Theme.Btn, size or Theme.Btn), Text = "",
		LayoutOrder = order or 0, BackgroundColor3 = Theme.Surface2, Parent = parent,
	})
	corner(b, Theme.RadiusSm)
	interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
	placeIcon(b, iconName, iconSize or Theme.IconSize - 2, color or Theme.Text)
	return b
end

local function scroller(parent, props)
	local s = new("ScrollingFrame", {
		ScrollBarThickness = TOUCH and 5 or 4,
		ScrollBarImageColor3 = Theme.SubText,
		ScrollBarImageTransparency = 0.5,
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

local Keywords = {}
for w in string.gmatch("and break continue do else elseif end false for function if in local nil not or repeat return then true until while", "%a+") do
	Keywords[w] = true
end
local Builtins = {}
for w in string.gmatch("game workspace script print warn error pcall xpcall require task wait spawn delay tick time os math string table coroutine Instance Vector3 Vector2 CFrame Color3 UDim2 UDim Enum typeof type pairs ipairs next select tostring tonumber setmetatable getmetatable rawget rawset unpack assert shared _G", "%S+") do
	Builtins[w] = true
end
local SyntaxColors = {
	kw = "#FF7B72", str = "#A5D6FF", num = "#79C0FF", com = "#6E7B8B", builtin = "#D2A8FF",
}

local function escRich(s)
	return (string.gsub(s, "[&<>]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" }))
end

local function highlightLine(line, block)
	local out, i, n = {}, 1, #line
	local function push(text, col)
		if col then
			out[#out + 1] = '<font color="' .. col .. '">' .. escRich(text) .. "</font>"
		else
			out[#out + 1] = escRich(text)
		end
	end
	while i <= n do
		if block then
			local e = string.find(line, "]]", i, true)
			local col = block == "comment" and SyntaxColors.com or SyntaxColors.str
			if e then
				push(string.sub(line, i, e + 1), col)
				i = e + 2
				block = nil
			else
				push(string.sub(line, i), col)
				i = n + 1
			end
		else
			local c = string.sub(line, i, i)
			if string.sub(line, i, i + 3) == "--[[" then
				block = "comment"
				push("--[[", SyntaxColors.com)
				i += 4
			elseif string.sub(line, i, i + 1) == "--" then
				push(string.sub(line, i), SyntaxColors.com)
				i = n + 1
			elseif string.sub(line, i, i + 1) == "[[" then
				block = "string"
				push("[[", SyntaxColors.str)
				i += 2
			elseif c == '"' or c == "'" then
				local j = i + 1
				while j <= n do
					local d = string.sub(line, j, j)
					if d == "\\" then j += 2 elseif d == c then break else j += 1 end
				end
				push(string.sub(line, i, math.min(j, n)), SyntaxColors.str)
				i = j + 1
			elseif string.match(c, "%d") and not (i > 1 and string.match(string.sub(line, i - 1, i - 1), "[%w_]")) then
				local s, e = string.find(line, "^0[xX]%x+", i)
				if not s then
					s, e = string.find(line, "^%d+%.?%d*", i)
					local _, xe = string.find(line, "^[eE][+-]?%d+", e + 1)
					if xe then e = xe end
				end
				push(string.sub(line, i, e), SyntaxColors.num)
				i = e + 1
			elseif string.match(c, "[%a_]") then
				local s, e = string.find(line, "^[%w_]+", i)
				local w = string.sub(line, s, e)
				push(w, (Keywords[w] and SyntaxColors.kw) or (Builtins[w] and SyntaxColors.builtin) or nil)
				i = e + 1
			else
				push(c)
				i += 1
			end
		end
	end
	return table.concat(out), block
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

	local api = {}
	local conns = {}
	local function connect(signal, fn)
		local c = signal:Connect(fn)
		conns[#conns + 1] = c
		return c
	end

	local state = {
		compact = false, short = false, minimized = false, positioned = false,
		page = "explorer", mode = "view", toastBottom = 16,
	}
	local TOP, B, PAD = Theme.Top, Theme.Btn, Theme.Pad
	local applyLayout

	local sg = new("ScreenGui", {
		Name = "GameInspectorPanelGui", ResetOnSpawn = false, IgnoreGuiInset = true,
		DisplayOrder = 10000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})

	local panel = new("Frame", {
		Name = "Panel", Size = UDim2.fromOffset(760, 460), Position = UDim2.fromOffset(40, 40),
		BackgroundColor3 = Theme.Bg, Active = true, ClipsDescendants = true, Parent = sg,
	})
	corner(panel, Theme.Radius)
	stroke(panel, Theme.Stroke, 1)

	local overlayGui = new("ScreenGui", {
		Name = "GameInspectorOverlayGui", ResetOnSpawn = false, IgnoreGuiInset = true,
		DisplayOrder = 10003, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	local overlay = new("Frame", {
		Name = "Overlay", Size = UDim2.fromOffset(660, 360), ClipsDescendants = true, Parent = overlayGui,
	})
	local backdropCorner
	local function syncOverlay()
		if state.arena then
			overlay.Position = UDim2.fromOffset(0, 0)
			overlay.Size = UDim2.fromScale(1, 1)
			overlay.Visible = true
		else
			local p, s = panel.AbsolutePosition, panel.AbsoluteSize
			overlay.Position = UDim2.fromOffset(p.X, p.Y)
			overlay.Size = UDim2.fromOffset(s.X, s.Y)
			overlay.Visible = panel.Visible
		end
		if backdropCorner then
			backdropCorner.CornerRadius = state.arena and UDim.new(0, 0) or Theme.Radius
		end
	end
	panel:GetPropertyChangedSignal("AbsolutePosition"):Connect(syncOverlay)
	panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncOverlay)
	panel:GetPropertyChangedSignal("Visible"):Connect(syncOverlay)

	local topBar = new("Frame", {
		Name = "TopBar", Size = UDim2.new(1, 0, 0, TOP), BackgroundColor3 = Theme.Surface,
		Active = true, Parent = panel,
	})
	corner(topBar, Theme.Radius)
	new("Frame", {
		Name = "Fill", Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 1, -16),
		BackgroundColor3 = Theme.Surface, Parent = topBar,
	})
	new("Frame", {
		Name = "Divider", Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
		BackgroundColor3 = Theme.Stroke, Parent = topBar,
	})

	local mark = new("Frame", {
		Size = UDim2.fromOffset(28, 28), AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 12, 0.5, 0), BackgroundColor3 = Theme.AccentSoft, Parent = topBar,
	})
	corner(mark, UDim.new(0, 8))
	placeIcon(mark, "cube", 16, Theme.Accent)

	local WB = B - 4
	local rightGroup = new("Frame", {
		Size = UDim2.fromOffset(3 * WB + 12, WB), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0), Parent = topBar,
	})
	local rl = stack(rightGroup, HORIZONTAL, 6)
	rl.HorizontalAlignment = Enum.HorizontalAlignment.Right
	local arenaBtn = iconButton(rightGroup, "orbit", Theme.Accent, 0, WB, 16)
	local minBtn   = iconButton(rightGroup, "min", Theme.Text, 1, WB, 16)
	local closeBtn = iconButton(rightGroup, "close", Theme.Danger, 2, WB, 16)

	local pathLbl = new("TextLabel", {
		Name = "Path", Size = UDim2.new(1, -(52 + 3 * WB + 12 + 20), 1, 0), Position = UDim2.new(0, 50, 0, 0),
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
			panel.Position = UDim2.fromOffset(
				math.clamp(startPos.X + d.X, 60 - w, vs.X - 60),
				math.clamp(startPos.Y + d.Y, 0, vs.Y - TOP)
			)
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
	pad(content, PAD + 2, PAD + 2, PAD + 2, PAD + 2)

	local explorerPage = new("Frame", { Name = "ExplorerPage", Size = UDim2.fromScale(1, 1), Parent = content })
	local detailsPage  = new("Frame", { Name = "DetailsPage", Size = UDim2.fromScale(1, 1), Parent = content })

	local SEARCH_H = B + 4
	local searchWrap = new("Frame", {
		Name = "SearchWrap", Size = UDim2.new(1, 0, 0, SEARCH_H), BackgroundColor3 = Theme.Surface2,
		Parent = explorerPage,
	})
	corner(searchWrap, Theme.RadiusMd)
	local searchStroke = stroke(searchWrap, Theme.Stroke, 1)
	local searchIcon = newIcon("search", searchWrap, 16, Theme.SubText)
	searchIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	searchIcon.Position = UDim2.new(0, 20, 0.5, 0)
	local searchBox = new("TextBox", {
		Name = "Search", Size = UDim2.new(1, -78, 1, 0), Position = UDim2.new(0, 38, 0, 0),
		PlaceholderText = "Search here · try c:Sound", PlaceholderColor3 = Theme.SubText,
		Text = "", ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = searchWrap,
	})
	local clearBtn = new("TextButton", {
		Size = UDim2.new(0, 38, 1, 0), Position = UDim2.new(1, -38, 0, 0), Text = "",
		Visible = false, Parent = searchWrap,
	})
	placeIcon(clearBtn, "close", 14, Theme.SubText)
	searchBox.Focused:Connect(function() tween(searchStroke, 0.15, { Color = Theme.Accent }) end)
	searchBox.FocusLost:Connect(function() tween(searchStroke, 0.15, { Color = Theme.Stroke }) end)
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		clearBtn.Visible = searchBox.Text ~= ""
	end)
	clearBtn.Activated:Connect(function() searchBox.Text = "" end)

	local NAVROW_H = B - 2
	local navRow = new("Frame", {
		Name = "NavRow", Size = UDim2.new(1, 0, 0, NAVROW_H),
		Position = UDim2.new(0, 0, 0, SEARCH_H + Theme.Gap), Parent = explorerPage,
	})
	local backBtn = iconButton(navRow, "chevronL", Theme.Accent, 1, NAVROW_H, 16)
	local upBtn = iconButton(navRow, "up", Theme.Accent, 2, NAVROW_H, 16)
	upBtn.Position = UDim2.fromOffset(NAVROW_H + 6, 0)
	backBtn.Position = UDim2.fromOffset(0, 0)

	local hasRoots = #roots > 0
	local railX = 2 * NAVROW_H + 16
	local rootBar = new("ScrollingFrame", {
		Name = "Roots", Size = UDim2.new(1, -railX, 1, 0), Position = UDim2.fromOffset(railX, 0),
		ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		Visible = hasRoots, Parent = navRow,
	})
	stack(rootBar, HORIZONTAL, 6)

	local rootBtns = {}
	for i, r in ipairs(roots) do
		local b = new("TextButton", {
			Name = "Root_" .. tostring(r.label), Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = i, Text = "",
			BackgroundColor3 = Theme.Surface2, Parent = rootBar,
		})
		corner(b, UDim.new(1, 0))
		pad(b, 12, 0, 14, 0)
		local inner = stack(b, HORIZONTAL, 6)
		inner.VerticalAlignment = Enum.VerticalAlignment.Center
		local iconName = r.icon or ClassIcons[r.className or r.label]
		local ic
		if iconName then
			ic = newIcon(iconName, b, 14, Theme.SubText)
			ic.LayoutOrder = 1
		end
		local lbl = new("TextLabel", {
			Name = "Label", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X,
			Text = tostring(r.label), Font = Theme.FontBold, TextSize = Theme.Small + 1,
			LayoutOrder = 2, Parent = b,
		})
		rootBtns[i] = { button = b, root = r, icon = ic, label = lbl, ctl = interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke) }
	end

	local function setActiveRoot(idx)
		for i, e in ipairs(rootBtns) do
			local active = i == idx
			if active then
				e.ctl.set(Theme.Accent, Theme.Accent, Theme.Accent)
			else
				e.ctl.set(Theme.Surface2, Theme.Surface3, Theme.Stroke)
			end
			e.label.TextColor3 = active and Theme.OnAccent or Theme.Text
			if e.icon then paintIcon(e.icon, active and Theme.OnAccent or Theme.SubText) end
		end
	end

	local treeTop = SEARCH_H + Theme.Gap + NAVROW_H + Theme.Gap
	local treeCard = new("Frame", {
		Name = "TreeCard", Size = UDim2.new(1, 0, 1, -treeTop), Position = UDim2.new(0, 0, 0, treeTop),
		BackgroundColor3 = Theme.Surface, ClipsDescendants = true, Parent = explorerPage,
	})
	corner(treeCard, Theme.RadiusMd)
	stroke(treeCard, Theme.Stroke, 1)

	local treeFrame = scroller(treeCard, { Name = "Tree", Size = UDim2.fromScale(1, 1) })
	pad(treeFrame, 6, 6, 6, 6)
	stack(treeFrame, Enum.FillDirection.Vertical, 2)

	local emptyLbl = new("TextLabel", {
		Name = "Empty", Size = UDim2.new(1, -32, 0, 60), AnchorPoint = Vector2.new(0.5, 0.5),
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
			Name = "SelBar", Size = UDim2.new(0, 3, 0.55, 0), AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Theme.Accent, Visible = false,
			Parent = row,
		})
		corner(bar, UDim.new(1, 0))

		local indent = 6 + depth * 16
		local chevW = TOUCH and 30 or 24
		local chev = new("TextButton", {
			Name = "Chevron", Size = UDim2.new(0, chevW, 1, 0), Position = UDim2.new(0, indent, 0, 0),
			Text = "", Visible = info.hasChildren and true or false, Parent = row,
		})
		placeIcon(chev, info.expanded and "chevronD" or "chevronR", 14, Theme.SubText)

		local iconName, iconColor
		if info.icon then
			iconName, iconColor = info.icon, info.iconColor or Theme.SubText
		else
			iconName, iconColor = iconForClass(inst or className)
		end
		local isz = Theme.IconSize - 2
		local iconObj = newIcon(iconName, row, isz, iconColor)
		iconObj.Name = "Icon"
		iconObj.AnchorPoint = Vector2.new(0, 0.5)
		iconObj.Position = UDim2.new(0, indent + chevW + 2, 0.5, 0)

		local textX = indent + chevW + 2 + isz + 8
		local nameLbl = new("TextLabel", {
			Name = "Name", Size = UDim2.new(0.66, -textX, 1, 0), Position = UDim2.new(0, textX, 0, 0),
			Text = tostring(name), TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		local classLbl = new("TextLabel", {
			Name = "Class", Size = UDim2.new(0.34, -10, 1, 0), AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -8, 0, 0), Text = info.context or className,
			TextColor3 = Theme.SubText, TextSize = Theme.Small - 1,
			TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = row,
		})

		local obj = { button = row, chevron = chev, icon = iconObj, nameLabel = nameLbl, classLabel = classLbl }
		function obj.setSelected(sel)
			bar.Visible = sel and true or false
			nameLbl.Font = sel and Theme.FontBold or Theme.Font
			if sel then
				ctl.set(Theme.AccentSoft, Theme.AccentSoft, Theme.AccentSoft)
			else
				ctl.set(Theme.Surface, Theme.Surface2, Theme.Surface3)
			end
		end
		function obj.setExpanded(exp)
			placeIcon(chev, exp and "chevronD" or "chevronR", 14, Theme.SubText)
		end
		if info.selected then obj.setSelected(true) end
		return obj
	end

	local headerCard = new("Frame", {
		Name = "Header", Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = Theme.Surface,
		Parent = detailsPage,
	})
	corner(headerCard, Theme.RadiusMd)
	stroke(headerCard, Theme.Stroke, 1)
	local headerBox = new("Frame", {
		Size = UDim2.fromOffset(38, 38), AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 10, 0.5, 0), BackgroundColor3 = Theme.Surface2, Parent = headerCard,
	})
	corner(headerBox, Theme.RadiusSm)
	placeIcon(headerBox, "dot", 20, Theme.SubText)
	local headerName = new("TextLabel", {
		Size = UDim2.new(1, -66, 0, 20), Position = UDim2.new(0, 58, 0, 10),
		Text = "Nothing selected", Font = Theme.FontBold, TextSize = Theme.TextSize + 1,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = headerCard,
	})
	local headerSub = new("TextLabel", {
		Size = UDim2.new(1, -66, 0, 16), Position = UDim2.new(0, 58, 0, 31),
		Text = "Pick an item from the explorer", TextColor3 = Theme.SubText, TextSize = Theme.Small,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = headerCard,
	})

	local function setHeader(info)
		if not info then
			headerName.Text = "Nothing selected"
			headerSub.Text = "Pick an item from the explorer"
			placeIcon(headerBox, "dot", 20, Theme.SubText)
			return
		end
		headerName.Text = tostring(info.name or "")
		headerSub.Text = tostring(info.sub or "")
		placeIcon(headerBox, info.icon or "dot", 20, info.color or Theme.SubText)
	end

	local TAB_H = B
	local tabsBar = new("Frame", {
		Name = "Tabs", Size = UDim2.new(1, 0, 0, TAB_H), BackgroundColor3 = Theme.Surface2,
		Parent = detailsPage,
	})
	corner(tabsBar, Theme.RadiusMd)
	pad(tabsBar, 3, 3, 3, 3)

	local tabs = {}
	local tabDefs = {
		{ id = "view", icon = "eye", label = "Preview", short = "View" },
		{ id = "src", icon = "code", label = "Source", short = "Code" },
		{ id = "props", icon = "sliders", label = "Properties", short = "Props" },
	}
	for i, d in ipairs(tabDefs) do
		local b = new("TextButton", {
			Name = "Tab_" .. d.id, Size = UDim2.new(1 / 3, i == 3 and 0 or -2, 1, 0),
			Position = UDim2.new((i - 1) / 3, (i - 1) * 1, 0, 0), Text = "",
			BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1, Parent = tabsBar,
		})
		corner(b, UDim.new(0, 7))
		local holder = new("Frame", { Size = UDim2.fromScale(1, 1), Parent = b })
		local hl = stack(holder, HORIZONTAL, 6)
		hl.HorizontalAlignment = Enum.HorizontalAlignment.Center
		hl.VerticalAlignment = Enum.VerticalAlignment.Center
		local ic = newIcon(d.icon, holder, 15, Theme.SubText)
		ic.LayoutOrder = 1
		local tx = new("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = d.label,
			Font = Theme.FontBold, TextSize = Theme.Small + 1, TextColor3 = Theme.SubText,
			LayoutOrder = 2, Parent = holder,
		})
		tabs[d.id] = { button = b, icon = ic, label = tx, def = d }
	end

	local contentCard = new("Frame", {
		Name = "ContentCard", BackgroundColor3 = Theme.Surface, ClipsDescendants = true,
		Parent = detailsPage,
	})
	corner(contentCard, Theme.RadiusMd)
	stroke(contentCard, Theme.Stroke, 1)

	local previewHint = new("TextLabel", {
		Name = "Hint", Size = UDim2.new(1, -32, 1, 0), Position = UDim2.new(0, 16, 0, 0),
		Text = "Select an item to preview", TextColor3 = Theme.SubText, TextWrapped = true,
		Parent = contentCard,
	})

	local vp = new("ViewportFrame", {
		Name = "Viewport", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		Active = true, Ambient = Color3.fromRGB(185, 195, 215),
		LightColor = Color3.fromRGB(255, 255, 255), ZIndex = 2, Parent = contentCard,
	})
	local vpCam = Instance.new("Camera")
	vpCam.Parent = vp
	vp.CurrentCamera = vpCam

	local previewLayer = new("Frame", {
		Name = "PreviewLayer", Size = UDim2.fromScale(1, 1), ZIndex = 3,
		ClipsDescendants = true, Parent = contentCard,
	})

	local VB = B - 6
	local vpBar = new("Frame", {
		Name = "ViewportControls", Size = UDim2.fromOffset(5 * VB + 16, VB),
		AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -10), ZIndex = 5,
		Parent = contentCard,
	})
	local vbl = stack(vpBar, HORIZONTAL, 4)
	vbl.HorizontalAlignment = Enum.HorizontalAlignment.Right
	local function mkVpBtn(iconName, color, order)
		local b = iconButton(vpBar, iconName, color or Theme.Text, order, VB, 15)
		b.ZIndex = 6
		b.BackgroundTransparency = 0.1
		return b
	end
	local rotBtn  = mkVpBtn("rotate", Theme.Text, 1)
	local zoomIn  = mkVpBtn("plus", Theme.Text, 2)
	local zoomOut = mkVpBtn("min", Theme.Text, 3)
	local hlBtn   = mkVpBtn("scan", Theme.Warn, 4)
	local fxBtn   = mkVpBtn("sparkle", Theme.Success, 5)

	local srcScroll = scroller(contentCard, {
		Name = "Source", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg,
		BackgroundTransparency = 0, ZIndex = 10, Visible = false,
		ScrollingDirection = Enum.ScrollingDirection.XY,
		AutomaticCanvasSize = Enum.AutomaticSize.XY, ClipsDescendants = true,
	})
	pad(srcScroll, 10, 10, 16, 14)
	local srcHolder = new("Frame", {
		Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY, Parent = srcScroll,
	})
	stack(srcHolder, Enum.FillDirection.Vertical, 0)

	local propsWrap = new("Frame", {
		Name = "PropertiesWrap", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0, ZIndex = 10, Visible = false, Parent = contentCard,
	})
	local FILTER_H = 34
	local filterWrap = new("Frame", {
		Size = UDim2.new(1, -16, 0, FILTER_H), Position = UDim2.fromOffset(8, 8),
		BackgroundColor3 = Theme.Surface2, Parent = propsWrap,
	})
	corner(filterWrap, Theme.RadiusSm)
	local filterIcon = newIcon("search", filterWrap, 14, Theme.SubText)
	filterIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	filterIcon.Position = UDim2.new(0, 17, 0.5, 0)
	local propsFilter = new("TextBox", {
		Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 32, 0, 0),
		PlaceholderText = "Filter properties", PlaceholderColor3 = Theme.SubText, Text = "",
		ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		TextSize = Theme.Small + 1, Parent = filterWrap,
	})
	local propsScroll = scroller(propsWrap, {
		Name = "Properties", Position = UDim2.fromOffset(0, FILTER_H + 16),
		Size = UDim2.new(1, 0, 1, -(FILTER_H + 16)),
	})
	pad(propsScroll, 0, 2, 0, 8)
	stack(propsScroll, Enum.FillDirection.Vertical, 0)

	local PROP_H = TOUCH and 38 or 30
	local propRows, collapsed = {}, {}
	local renderProps
	renderProps = function()
		for _, c in ipairs(propsScroll:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		local q = string.lower(propsFilter.Text)
		local groups, cur = {}, nil
		for _, r in ipairs(propRows) do
			if r.header then
				cur = { title = r.header, rows = {} }
				groups[#groups + 1] = cur
			elseif cur and (q == "" or string.find(string.lower(tostring(r.name)), q, 1, true)) then
				cur.rows[#cur.rows + 1] = r
			end
		end
		local order = 0
		for _, g in ipairs(groups) do
			if #g.rows > 0 then
				order += 1
				local closed = collapsed[g.title] and q == ""
				local h = new("TextButton", {
					Size = UDim2.new(1, 0, 0, 34), Text = "", LayoutOrder = order,
					BackgroundColor3 = Theme.Surface, Parent = propsScroll,
				})
				interactive(h, Theme.Surface, Theme.Surface2, Theme.Surface3)
				local ic = newIcon(closed and "chevronR" or "chevronD", h, 14, Theme.SubText)
				ic.AnchorPoint = Vector2.new(0, 0.5)
				ic.Position = UDim2.new(0, 12, 0.5, 0)
				new("TextLabel", {
					Size = UDim2.new(1, -90, 1, 0), Position = UDim2.new(0, 34, 0, 0),
					Text = string.upper(g.title), Font = Theme.FontBold, TextSize = Theme.Small - 1,
					TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = h,
				})
				new("TextLabel", {
					Size = UDim2.new(0, 40, 1, 0), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0),
					Text = tostring(#g.rows), TextColor3 = Theme.SubText, TextSize = Theme.Small,
					TextXAlignment = Enum.TextXAlignment.Right, Parent = h,
				})
				h.Activated:Connect(function()
					collapsed[g.title] = not collapsed[g.title]
					renderProps()
				end)
				if not closed then
					for _, r in ipairs(g.rows) do
						order += 1
						local b = new("TextButton", {
							Name = "Prop", Size = UDim2.new(1, 0, 0, PROP_H), Text = "", LayoutOrder = order,
							BackgroundColor3 = Theme.Surface, Parent = propsScroll,
						})
						interactive(b, Theme.Surface, Theme.Surface2, Theme.Surface3)
						new("TextLabel", {
							Size = UDim2.new(0.4, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0),
							Text = tostring(r.name), TextColor3 = Theme.SubText, TextSize = Theme.Small + 1,
							TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = b,
						})
						local vx = 0
						if r.color then
							local sw = new("Frame", {
								Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0, 0.5),
								Position = UDim2.new(0.4, 0, 0.5, 0), BackgroundColor3 = r.color, Parent = b,
							})
							corner(sw, UDim.new(0, 4))
							stroke(sw, Theme.Stroke, 1)
							vx = 22
						end
						new("TextLabel", {
							Size = UDim2.new(0.6, -(12 + vx), 1, 0), Position = UDim2.new(0.4, vx, 0, 0),
							Text = tostring(r.value), TextSize = Theme.Small + 1,
							TextColor3 = r.readonly and Theme.SubText or Theme.Text,
							TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = b,
						})
						new("Frame", {
							Size = UDim2.new(1, -24, 0, 1), Position = UDim2.new(0, 12, 1, -1),
							BackgroundColor3 = Theme.Stroke, BackgroundTransparency = 0.5, Parent = b,
						})
						if r.onClick then b.Activated:Connect(r.onClick) end
					end
				end
			end
		end
	end
	propsFilter:GetPropertyChangedSignal("Text"):Connect(function() renderProps() end)

	local function setProps(rows, reset)
		local pos = reset and Vector2.new(0, 0) or propsScroll.CanvasPosition
		propRows = rows or {}
		renderProps()
		task.defer(function() propsScroll.CanvasPosition = pos end)
	end

	local srcToken = 0
	local MAX_SRC_LINES = 6000
	local function setSource(text, plain)
		srcToken += 1
		local my = srcToken
		for _, c in ipairs(srcHolder:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		srcScroll.CanvasPosition = Vector2.new(0, 0)
		local lines = string.split(tostring(text or ""), "\n")
		local total = #lines
		local shown = math.min(total, MAX_SRC_LINES)
		local fontSize = TOUCH and 13 or 12
		local gutterW = math.ceil(#tostring(shown) * fontSize * 0.62) + 6

		local function note(msg, color, order)
			new("TextLabel", {
				Name = "Chunk", Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY,
				Text = msg, Font = Theme.Mono, TextSize = fontSize, TextColor3 = color,
				TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order, Parent = srcHolder,
			})
		end

		task.spawn(function()
			local idx = 0
			local ok, err = pcall(function()
				local block, s = nil, 1
				while s <= shown do
					if my ~= srcToken then return end
					local rich, nums, chars = {}, {}, 0
					local i = s
					while i <= shown and #rich < 40 and chars < 7000 do
						local line = string.gsub(lines[i], "\r", "")
						line = string.gsub(line, "\t", "    ")
						if #line > 800 then line = string.sub(line, 1, 800) .. "..." end
						local html
						if plain then
							html = escRich(line)
						else
							local okH, h, b = pcall(highlightLine, line, block)
							if okH then
								html, block = h, b
							else
								html = escRich(line)
							end
						end
						rich[#rich + 1] = html
						nums[#nums + 1] = tostring(i)
						chars += #html + 1
						i += 1
					end
					idx += 1
					local row = new("Frame", {
						Name = "Chunk", Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY,
						LayoutOrder = idx, Parent = srcHolder,
					})
					stack(row, HORIZONTAL, 12)
					new("TextLabel", {
						Name = "Gutter", Size = UDim2.new(0, gutterW, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
						Text = table.concat(nums, "\n"), Font = Theme.Mono, TextSize = fontSize,
						TextColor3 = Color3.fromRGB(88, 99, 118), TextXAlignment = Enum.TextXAlignment.Right,
						TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 1, Parent = row,
					})
					new("TextLabel", {
						Name = "Code", Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY,
						Text = table.concat(rich, "\n"), Font = Theme.Mono, TextSize = fontSize,
						TextColor3 = Color3.fromRGB(201, 209, 217), TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top, RichText = true, TextWrapped = false,
						TextSelectable = true, LayoutOrder = 2, Parent = row,
					})
					s = i
					if idx % 3 == 0 then task.wait() end
				end
				if total > shown and my == srcToken then
					note(string.format("-- ... %d more lines not shown", total - shown), Theme.SubText, idx + 1)
				end
			end)
			if not ok and my == srcToken then
				note("-- Couldn't render this source: " .. tostring(err), Theme.Danger, idx + 2)
			end
		end)
	end

	local ACTION_H = B + 2
	local actionsBar = new("ScrollingFrame", {
		Name = "Actions", ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, Parent = detailsPage,
	})
	stack(actionsBar, HORIZONTAL, 8)

	local function setActions(items)
		for _, c in ipairs(actionsBar:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		for i, a in ipairs(items or {}) do
			local primary = a.primary
			local base = primary and Theme.Accent or Theme.Surface2
			local hover = primary and Theme.Accent:Lerp(Color3.new(1, 1, 1), 0.14) or Theme.Surface3
			local press = primary and Theme.Accent:Lerp(Color3.new(0, 0, 0), 0.18) or Theme.Stroke
			local b = new("TextButton", {
				Name = "Chip", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X,
				Text = "", BackgroundColor3 = base, LayoutOrder = i, Parent = actionsBar,
			})
			corner(b, Theme.RadiusMd)
			pad(b, 14, 0, 16, 0)
			local inner = stack(b, HORIZONTAL, 8)
			inner.VerticalAlignment = Enum.VerticalAlignment.Center
			local ic = newIcon(a.icon or "dot", b, 16, primary and Theme.OnAccent or (a.color or Theme.Text))
			ic.LayoutOrder = 1
			new("TextLabel", {
				Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = a.label or "",
				Font = Theme.FontBold, TextSize = Theme.Small + 1,
				TextColor3 = primary and Theme.OnAccent or Theme.Text, LayoutOrder = 2, Parent = b,
			})
			interactive(b, base, hover, press)
			b.Activated:Connect(function()
				if a.onClick then a.onClick() end
			end)
		end
	end

	local backdrop = new("TextButton", {
		Name = "MenuBackdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1, Text = "", ZIndex = 60, Visible = false, Parent = overlay,
	})
	backdropCorner = corner(backdrop, Theme.Radius)
	local sheet = new("Frame", {
		Name = "Sheet", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(360, 300), BackgroundColor3 = Theme.Surface, Active = true,
		Parent = backdrop,
	})
	corner(sheet, Theme.Radius)
	stroke(sheet, Theme.Stroke, 1)
	local sheetTitle = new("TextLabel", {
		Size = UDim2.new(1, -64, 0, 48), Position = UDim2.new(0, 16, 0, 0), Text = "",
		Font = Theme.FontBold, TextSize = Theme.TextSize + 1, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = sheet,
	})
	local sheetClose = iconButton(sheet, "close", Theme.SubText, 1, 32, 14)
	sheetClose.AnchorPoint = Vector2.new(1, 0.5)
	sheetClose.Position = UDim2.new(1, -10, 0, 24)
	new("Frame", {
		Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 48),
		BackgroundColor3 = Theme.Stroke, Parent = sheet,
	})
	local sheetList = scroller(sheet, { Position = UDim2.new(0, 0, 0, 49), Size = UDim2.new(1, 0, 1, -49) })
	pad(sheetList, 8, 8, 8, 8)
	stack(sheetList, Enum.FillDirection.Vertical, 4)

	local promptSheet = new("Frame", {
		Name = "PromptSheet", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, TOP + 40),
		Size = UDim2.fromOffset(360, 190), BackgroundColor3 = Theme.Surface, Active = true, Visible = false,
		Parent = backdrop,
	})
	corner(promptSheet, Theme.Radius)
	stroke(promptSheet, Theme.Stroke, 1)
	local promptTitle = new("TextLabel", {
		Size = UDim2.new(1, -32, 0, 24), Position = UDim2.fromOffset(16, 14), Text = "",
		Font = Theme.FontBold, TextSize = Theme.TextSize + 1, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = promptSheet,
	})
	local promptHint = new("TextLabel", {
		Size = UDim2.new(1, -32, 0, 16), Position = UDim2.fromOffset(16, 38), Text = "",
		TextColor3 = Theme.SubText, TextSize = Theme.Small, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = promptSheet,
	})
	local promptInputWrap = new("Frame", {
		Size = UDim2.new(1, -32, 0, 42), Position = UDim2.fromOffset(16, 66),
		BackgroundColor3 = Theme.Surface2, Parent = promptSheet,
	})
	corner(promptInputWrap, Theme.RadiusMd)
	local promptStroke = stroke(promptInputWrap, Theme.Stroke, 1)
	local promptBox = new("TextBox", {
		Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), Text = "",
		ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		PlaceholderColor3 = Theme.SubText, Parent = promptInputWrap,
	})
	promptBox.Focused:Connect(function() tween(promptStroke, 0.15, { Color = Theme.Accent }) end)
	promptBox.FocusLost:Connect(function() tween(promptStroke, 0.15, { Color = Theme.Stroke }) end)
	local function mkPromptBtn(label, primary, xs, xo)
		local b = new("TextButton", {
			Size = UDim2.new(0.5, -22, 0, 40), Position = UDim2.new(xs, xo, 1, -56), Text = label,
			Font = Theme.FontBold, TextColor3 = primary and Theme.OnAccent or Theme.Text,
			BackgroundColor3 = primary and Theme.Accent or Theme.Surface2, Parent = promptSheet,
		})
		corner(b, Theme.RadiusMd)
		if primary then
			interactive(b, Theme.Accent, Theme.Accent:Lerp(Color3.new(1, 1, 1), 0.14), Theme.Accent:Lerp(Color3.new(0, 0, 0), 0.18))
		else
			interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
		end
		return b
	end
	local promptCancel = mkPromptBtn("Cancel", false, 0, 16)
	local promptApply = mkPromptBtn("Apply", true, 0.5, 6)

	local function closeMenu()
		if not backdrop.Visible then return end
		tween(backdrop, 0.15, { BackgroundTransparency = 1 })
		task.delay(0.15, function()
			if backdrop.Parent and backdrop.BackgroundTransparency >= 0.99 then backdrop.Visible = false end
		end)
	end
	backdrop.Activated:Connect(closeMenu)
	sheetClose.Activated:Connect(closeMenu)

	local promptSubmit
	local function submitPrompt()
		local text, cb = promptBox.Text, promptSubmit
		promptSubmit = nil
		closeMenu()
		if cb then cb(text) end
	end
	promptCancel.Activated:Connect(closeMenu)
	promptApply.Activated:Connect(submitPrompt)
	promptBox.FocusLost:Connect(function(enter)
		if enter then submitPrompt() end
	end)

	local function openPrompt(def)
		sheet.Visible = false
		promptSheet.Visible = true
		promptTitle.Text = def.title or ""
		promptHint.Text = def.hint or ""
		promptBox.Text = def.text or ""
		promptBox.PlaceholderText = def.placeholder or ""
		promptApply.Text = def.confirm or "Apply"
		promptSubmit = def.onSubmit
		promptSheet.Size = UDim2.fromOffset(math.min(380, overlay.AbsoluteSize.X - 24), 190)
		promptSheet.Position = UDim2.new(0.5, 0, 0, TOP + 54)
		backdrop.Visible = true
		backdrop.BackgroundTransparency = 1
		tween(backdrop, 0.18, { BackgroundTransparency = 0.45 })
		tween(promptSheet, 0.2, { Position = UDim2.new(0.5, 0, 0, TOP + 40) })
	end

	local function openMenu(def)
		sheet.Visible = true
		promptSheet.Visible = false
		for _, c in ipairs(sheetList:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		sheetTitle.Text = def.title or ""
		local total = 16
		for i, it in ipairs(def.items or {}) do
			if it.section then
				new("TextLabel", {
					Size = UDim2.new(1, 0, 0, 26), LayoutOrder = i, Text = string.upper(it.section),
					Font = Theme.FontBold, TextSize = Theme.Small - 1, TextColor3 = Theme.Accent,
					TextXAlignment = Enum.TextXAlignment.Left, Parent = sheetList,
				})
				total += 30
			else
				local rowH = it.subtitle and 56 or 46
				local b = new("TextButton", {
					Size = UDim2.new(1, 0, 0, rowH), Text = "", LayoutOrder = i,
					BackgroundColor3 = Theme.Surface, Parent = sheetList,
				})
				corner(b, Theme.RadiusMd)
				interactive(b, Theme.Surface, Theme.Surface2, Theme.Surface3)
				local box = new("Frame", {
					Size = UDim2.fromOffset(34, 34), AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 10, 0.5, 0), BackgroundColor3 = Theme.Surface2, Parent = b,
				})
				corner(box, Theme.RadiusSm)
				placeIcon(box, it.icon or "dot", 18, it.color or Theme.Text)
				new("TextLabel", {
					Size = UDim2.new(1, -64, 0, 20), Position = UDim2.new(0, 54, 0, it.subtitle and 8 or 13),
					Text = it.title or "", Font = Theme.FontBold, TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd, Parent = b,
				})
				if it.subtitle then
					new("TextLabel", {
						Size = UDim2.new(1, -64, 0, 16), Position = UDim2.new(0, 54, 0, 29),
						Text = it.subtitle, TextColor3 = Theme.SubText, TextSize = Theme.Small,
						TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
						Parent = b,
					})
				end
				b.Activated:Connect(function()
					closeMenu()
					if it.onClick then task.defer(it.onClick) end
				end)
				total += rowH + 4
			end
		end
		local ps = overlay.AbsoluteSize
		local maxH = math.max(160, ps.Y - 40)
		local h = math.min(49 + total, maxH)
		local w = math.min(400, ps.X - 24)
		sheet.Size = UDim2.fromOffset(w, h)
		sheet.Position = UDim2.new(0.5, 0, 0.5, 14)
		backdrop.Visible = true
		backdrop.BackgroundTransparency = 1
		tween(backdrop, 0.18, { BackgroundTransparency = 0.45 })
		tween(sheet, 0.2, { Position = UDim2.fromScale(0.5, 0.5) })
	end

	local nav = new("Frame", {
		Name = "Nav", Size = UDim2.new(1, 0, 0, Theme.Nav), Position = UDim2.new(0, 0, 1, -Theme.Nav),
		BackgroundColor3 = Theme.Surface, Visible = false, Parent = body,
	})
	new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, Parent = nav })

	local navTabs = {}
	local function mkNavTab(name, iconName, label, x)
		local b = new("TextButton", {
			Name = name, Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(x, 0, 0, 0),
			Text = "", Parent = nav,
		})
		local ind = new("Frame", {
			Name = "Indicator", Size = UDim2.new(0, 36, 0, 3), AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 1), BackgroundColor3 = Theme.Accent, Parent = b,
		})
		corner(ind, UDim.new(1, 0))
		local ic = newIcon(iconName, b, 20, Theme.SubText)
		ic.AnchorPoint = Vector2.new(0.5, 0)
		ic.Position = UDim2.new(0.5, 0, 0, 9)
		local tx = new("TextLabel", {
			Name = "Label", Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 32),
			Text = label, Font = Theme.FontBold, TextSize = Theme.Small, Parent = b,
		})
		navTabs[name] = { button = b, indicator = ind, icon = ic, label = tx }
	end
	mkNavTab("explorer", "list", "Explorer", 0)
	mkNavTab("details", "info", "Inspector", 0.5)

	local function styleNav()
		for name, t in pairs(navTabs) do
			local active = state.page == name
			local c = active and Theme.Accent or Theme.SubText
			t.indicator.Visible = active
			t.label.TextColor3 = c
			paintIcon(t.icon, c)
		end
	end

	local statusPill = new("Frame", {
		Name = "Status", Size = UDim2.fromOffset(260, 36), AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, TOP + 10), BackgroundColor3 = Theme.Surface3,
		ZIndex = 90, Visible = false, ClipsDescendants = true, Parent = overlay,
	})
	corner(statusPill, UDim.new(1, 0))
	stroke(statusPill, Theme.Stroke, 1)
	local statusFill = new("Frame", {
		Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Theme.AccentSoft, ZIndex = 90, Parent = statusPill,
	})
	corner(statusFill, UDim.new(1, 0))
	local statusText = new("TextLabel", {
		Size = UDim2.new(1, -24, 1, 0), Position = UDim2.new(0, 12, 0, 0), Text = "",
		Font = Theme.FontBold, TextSize = Theme.Small + 1, ZIndex = 91,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = statusPill,
	})
	local function setStatus(text, frac)
		if not text then
			statusPill.Visible = false
			return
		end
		statusPill.Visible = true
		statusText.Text = tostring(text)
		tween(statusFill, 0.15, { Size = UDim2.new(math.clamp(frac or 0, 0, 1), 0, 1, 0) })
	end

	local toastFrame = new("Frame", {
		Name = "Toast", Size = UDim2.new(0, 0, 0, 38), AutomaticSize = Enum.AutomaticSize.X,
		AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 70),
		BackgroundColor3 = Theme.Surface3, ZIndex = 100, Visible = false, Parent = overlay,
	})
	corner(toastFrame, UDim.new(1, 0))
	stroke(toastFrame, Theme.Stroke, 1)
	pad(toastFrame, 14, 0, 16, 0)
	local tl = stack(toastFrame, HORIZONTAL, 8)
	tl.VerticalAlignment = Enum.VerticalAlignment.Center
	local toastIcon
	local toastText = new("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "",
		ZIndex = 101, LayoutOrder = 2, Parent = toastFrame,
	})
	local toastToken = 0
	local function toast(text, kind)
		toastToken += 1
		local my = toastToken
		local iconName, col = "info", Theme.Accent
		if kind == "error" then iconName, col = "close", Theme.Danger
		elseif kind == "success" then iconName, col = "check", Theme.Success end
		if toastIcon then toastIcon:Destroy() end
		toastIcon = newIcon(iconName, toastFrame, 16, col)
		toastIcon.LayoutOrder = 1
		for _, d in ipairs(toastIcon:GetDescendants()) do
			if d:IsA("GuiObject") then d.ZIndex = 101 end
		end
		toastText.Text = tostring(text)
		toastFrame.Visible = true
		toastFrame.Position = UDim2.new(0.5, 0, 1, 70)
		local bottom = state.arena and (state.compact and 84 or 16) or state.toastBottom
		tween(toastFrame, 0.22, { Position = UDim2.new(0.5, 0, 1, -bottom) })
		task.delay(2.2, function()
			if toastToken == my and toastFrame.Parent then
				tween(toastFrame, 0.22, { Position = UDim2.new(0.5, 0, 1, 70) })
			end
		end)
	end

	local function styleTab(t, active)
		local c = active and Theme.OnAccent or Theme.SubText
		tween(t.button, 0.15, { BackgroundTransparency = active and 0 or 1 })
		tween(t.label, 0.15, { TextColor3 = c })
		paintIcon(t.icon, c)
	end

	local function setMode(mode)
		if not tabs[mode] then mode = "view" end
		state.mode = mode
		local isView = mode == "view"
		vp.Visible = isView
		vpBar.Visible = isView
		previewLayer.Visible = isView
		previewHint.Visible = isView and previewHint.Visible
		srcScroll.Visible = mode == "src"
		propsWrap.Visible = mode == "props"
		for id, t in pairs(tabs) do styleTab(t, id == mode) end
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
		local compact = vs.X < 760
		if compact ~= state.compact then state.positioned = false end
		state.compact = compact

		local w, h
		if compact then
			w = math.clamp(vs.X - 16, 280, 640)
			h = math.clamp(vs.Y - 16, 260, 720)
		else
			w = math.clamp(vs.X - 64, 620, 980)
			h = math.clamp(vs.Y - 64, 340, 640)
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
		local navH = compact and Theme.Nav or 0
		content.Size = UDim2.new(1, 0, 1, -navH)
		state.toastBottom = 16 + navH
		statusPill.Size = UDim2.fromOffset(math.min(280, w - 40), 36)

		if compact then
			explorerPage.Size = UDim2.fromScale(1, 1)
			detailsPage.Position = UDim2.new()
			detailsPage.Size = UDim2.fromScale(1, 1)
		else
			explorerPage.Size = UDim2.new(0.38, -6, 1, 0)
			detailsPage.Position = UDim2.new(0.38, 6, 0, 0)
			detailsPage.Size = UDim2.new(0.62, -6, 1, 0)
		end

		local innerH = h - TOP - navH - 2 * (PAD + 2)
		local short = innerH < 330
		state.short = short
		headerCard.Visible = not short
		local y = short and 0 or (58 + Theme.Gap)
		tabsBar.Position = UDim2.fromOffset(0, y)
		local cy = y + TAB_H + Theme.Gap
		contentCard.Position = UDim2.fromOffset(0, cy)
		contentCard.Size = UDim2.new(1, 0, 1, -(cy + Theme.Gap + ACTION_H))
		actionsBar.Position = UDim2.new(0, 0, 1, -ACTION_H)
		actionsBar.Size = UDim2.new(1, 0, 0, ACTION_H)

		local detailsW = compact and (w - 2 * (PAD + 2)) or ((w - 2 * (PAD + 2)) * 0.62 - 6)
		for _, t in pairs(tabs) do
			t.label.Text = detailsW < 330 and t.def.short or t.def.label
		end

		applyPages()
	end

	for name, t in pairs(navTabs) do
		t.button.Activated:Connect(function() showPage(name) end)
	end
	for id, t in pairs(tabs) do
		t.button.Activated:Connect(function()
			setMode(id)
			if api.onModeChanged then api.onModeChanged(id) end
		end)
	end
	minBtn.Activated:Connect(function()
		state.minimized = not state.minimized
		placeIcon(minBtn, state.minimized and "restore" or "min", 16, Theme.Text)
		applyLayout()
	end)

	local hudRef
	local function createArenaHud()
		if hudRef then return hudRef end
		local hud = { buttons = {}, seps = {}, conns = {} }
		local gui = new("ScreenGui", {
			Name = "GameInspectorArenaGui", ResetOnSpawn = false, IgnoreGuiInset = true,
			DisplayOrder = 10001, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Enabled = false,
		})
		local root = new("Frame", { Name = "Root", Size = UDim2.fromScale(1, 1), Parent = gui })
		local HB = TOUCH and 44 or 38
		local baseHint = ""

		local topPill = new("Frame", {
			Name = "TopPill", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10),
			Size = UDim2.new(0, 0, 0, 44), AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Theme.Surface, Parent = root,
		})
		corner(topPill, UDim.new(1, 0))
		stroke(topPill, Theme.Stroke, 1)
		pad(topPill, 16, 0, 6, 0)
		local tl = stack(topPill, HORIZONTAL, 10)
		tl.VerticalAlignment = Enum.VerticalAlignment.Center
		local tIcon = newIcon("orbit", topPill, 16, Theme.Accent)
		tIcon.LayoutOrder = 1
		new("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "Arena",
			Font = Theme.FontBold, LayoutOrder = 2, Parent = topPill,
		})
		local statsLbl = new("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "",
			TextColor3 = Theme.SubText, TextSize = Theme.Small, LayoutOrder = 3, Parent = topPill,
		})
		local panelBtn = iconButton(topPill, "panel-left", Theme.Text, 4, 32, 15)
		local exitBtn = iconButton(topPill, "x", Theme.Danger, 5, 32, 15)

		local hintPill = new("Frame", {
			Name = "Hint", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 62),
			Size = UDim2.new(0, 0, 0, 26), AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Theme.Surface, BackgroundTransparency = 0.2, Parent = root,
		})
		corner(hintPill, UDim.new(1, 0))
		pad(hintPill, 12, 0, 12, 0)
		local hintLbl = new("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "",
			TextColor3 = Theme.SubText, TextSize = Theme.Small, Parent = hintPill,
		})

		local bar = new("Frame", { Name = "Toolbar", BackgroundColor3 = Theme.Surface, Parent = root })
		corner(bar, Theme.Radius)
		stroke(bar, Theme.Stroke, 1)
		local barScroll = new("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), ScrollBarThickness = 0, CanvasSize = UDim2.new(),
			ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, Parent = bar,
		})
		pad(barScroll, 6, 6, 6, 6)
		local barLayout = stack(barScroll, HORIZONTAL, 6)
		barLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		barLayout.VerticalAlignment = Enum.VerticalAlignment.Center

		local CARD_W = 270
		local card = new("Frame", {
			Name = "TransformCard", Size = UDim2.fromOffset(CARD_W, 168), BackgroundColor3 = Theme.Surface,
			Visible = false, Parent = root,
		})
		corner(card, Theme.Radius)
		stroke(card, Theme.Stroke, 1)
		local cardName = new("TextLabel", {
			Size = UDim2.new(1, -28, 0, 20), Position = UDim2.fromOffset(14, 10), Text = "",
			Font = Theme.FontBold, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd, Parent = card,
		})
		local cardClass = new("TextLabel", {
			Size = UDim2.new(1, -28, 0, 16), Position = UDim2.fromOffset(14, 30), Text = "",
			TextColor3 = Theme.SubText, TextSize = Theme.Small, TextXAlignment = Enum.TextXAlignment.Left,
			Parent = card,
		})

		local boxes = { pos = {}, rot = {}, scale = {} }
		local function mkRow(kind, label, y, n)
			new("TextLabel", {
				Size = UDim2.fromOffset(44, 28), Position = UDim2.fromOffset(14, y), Text = label,
				TextColor3 = Theme.SubText, TextSize = Theme.Small, TextXAlignment = Enum.TextXAlignment.Left,
				Parent = card,
			})
			local w = (CARD_W - 14 - 44 - 14 - (n - 1) * 6) / n
			for i = 1, n do
				local wrap = new("Frame", {
					Size = UDim2.fromOffset(w, 28), Position = UDim2.fromOffset(58 + (i - 1) * (w + 6), y),
					BackgroundColor3 = Theme.Surface2, Parent = card,
				})
				corner(wrap, UDim.new(0, 6))
				local tb = new("TextBox", {
					Size = UDim2.new(1, -8, 1, 0), Position = UDim2.fromOffset(4, 0), Text = "",
					ClearTextOnFocus = false, TextSize = Theme.Small + 1, Parent = wrap,
				})
				boxes[kind][i] = tb
				tb.FocusLost:Connect(function()
					local v = tonumber(tb.Text)
					if v and hud.onField then
						hud.onField(kind, i, v)
					elseif hud.onRefresh then
						hud.onRefresh()
					end
				end)
			end
		end
		mkRow("pos", "Pos", 56, 3)
		mkRow("rot", "Rot", 90, 3)
		mkRow("scale", "Scale", 124, 1)

		local function fmt(n)
			local s = string.format("%.2f", n)
			s = string.gsub(s, "0+$", "")
			s = string.gsub(s, "%.$", "")
			if s == "-0" then s = "0" end
			return s
		end

		local layout
		layout = function()
			local vs = viewport()
			local wide = vs.X >= 760
			local count = 0
			for _ in pairs(hud.buttons) do count += 1 end
			local total = count * (HB + 6) + #hud.seps * 11 + 12
			if wide then
				bar.AnchorPoint = Vector2.new(0, 0.5)
				bar.Position = UDim2.new(0, 12, 0.5, 0)
				bar.Size = UDim2.fromOffset(HB + 12, math.max(HB + 12, math.min(vs.Y - 150, total)))
				barLayout.FillDirection = Enum.FillDirection.Vertical
				barScroll.ScrollingDirection = Enum.ScrollingDirection.Y
				barScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
				card.AnchorPoint = Vector2.new(1, 1)
				card.Position = UDim2.new(1, -12, 1, -12)
			else
				bar.AnchorPoint = Vector2.new(0.5, 1)
				bar.Position = UDim2.new(0.5, 0, 1, -12)
				bar.Size = UDim2.fromOffset(math.max(HB + 12, math.min(vs.X - 20, total)), HB + 12)
				barLayout.FillDirection = Enum.FillDirection.Horizontal
				barScroll.ScrollingDirection = Enum.ScrollingDirection.X
				barScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
				card.AnchorPoint = Vector2.new(0.5, 1)
				card.Position = UDim2.new(0.5, 0, 1, -(HB + 12 + 20))
			end
			for _, s in ipairs(hud.seps) do
				s.Size = wide and UDim2.fromOffset(HB - 10, 1) or UDim2.fromOffset(1, HB - 10)
			end
		end

		function hud.setTools(defs)
			for _, c in ipairs(barScroll:GetChildren()) do
				if c:IsA("GuiObject") then c:Destroy() end
			end
			table.clear(hud.buttons)
			table.clear(hud.seps)
			for i, d in ipairs(defs) do
				if d.sep then
					hud.seps[#hud.seps + 1] = new("Frame", {
						Name = "Sep", BackgroundColor3 = Theme.Stroke, LayoutOrder = i, Parent = barScroll,
					})
				else
					local b = new("TextButton", {
						Name = "Tool_" .. d.id, Size = UDim2.fromOffset(HB, HB), Text = "", LayoutOrder = i,
						BackgroundColor3 = Theme.Surface2, Parent = barScroll,
					})
					corner(b, Theme.RadiusSm)
					local ctl = interactive(b, Theme.Surface2, Theme.Surface3, Theme.Stroke)
					local ic = placeIcon(b, d.icon, 18, d.color or Theme.Text)
					b.MouseEnter:Connect(function() hintLbl.Text = d.label or "" end)
					b.MouseLeave:Connect(function() hintLbl.Text = baseHint end)
					b.Activated:Connect(function()
						if d.onClick then d.onClick() end
					end)
					hud.buttons[d.id] = { button = b, icon = ic, ctl = ctl, def = d }
				end
			end
			layout()
		end

		function hud.setActive(id, on)
			local e = hud.buttons[id]
			if not e then return end
			if on then
				e.ctl.set(Theme.AccentSoft, Theme.AccentSoft, Theme.AccentSoft)
				paintIcon(e.icon, Theme.Accent)
			else
				e.ctl.set(Theme.Surface2, Theme.Surface3, Theme.Stroke)
				paintIcon(e.icon, e.def.color or Theme.Text)
			end
		end

		function hud.setSelection(info)
			if not info then
				card.Visible = false
				return
			end
			card.Visible = true
			cardName.Text = tostring(info.name)
			cardClass.Text = tostring(info.class)
			for i = 1, 3 do
				boxes.pos[i].Text = fmt(info.pos[i])
				boxes.rot[i].Text = fmt(info.rot[i])
			end
			boxes.scale[1].Text = fmt(info.scale)
		end

		function hud.setStats(text) statsLbl.Text = text end
		function hud.setHint(text)
			baseHint = text
			hintLbl.Text = text
		end
		function hud.setVisible(v)
			gui.Enabled = v and true or false
			if v then layout() end
		end
		function hud.destroy()
			for _, c in ipairs(hud.conns) do pcall(function() c:Disconnect() end) end
			pcall(function() gui:Destroy() end)
			hudRef = nil
		end

		panelBtn.Activated:Connect(function() if hud.onPanel then hud.onPanel() end end)
		exitBtn.Activated:Connect(function() if hud.onExit then hud.onExit() end end)
		hud.conns[#hud.conns + 1] = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)

		gui.Parent = guiRoot
		hudRef = hud
		return hud
	end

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
		srcToken += 1
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		if camConn then camConn:Disconnect() camConn = nil end
		if hudRef then hudRef.destroy() end
		pcall(function() overlayGui:Destroy() end)
		pcall(function() sg:Destroy() end)
	end
	sg.Destroying:Connect(function()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		if camConn then camConn:Disconnect() end
	end)

	setMode("view")
	applyLayout()
	sg.Parent = guiRoot
	overlayGui.Parent = guiRoot
	syncOverlay()

	api.guiRoot = guiRoot
	api.sg = sg
	api.panel = panel
	api.pathLbl = pathLbl
	api.searchBox = searchBox
	api.rootBtns = rootBtns
	api.treeFrame = treeFrame
	api.vp = vp
	api.vpCam = vpCam
	api.vpBar = vpBar
	api.previewLayer = previewLayer
	api.previewHint = previewHint
	api.buttons = {
		back = backBtn, up = upBtn, close = closeBtn, arena = arenaBtn,
		rot = rotBtn, zoomIn = zoomIn, zoomOut = zoomOut, hl = hlBtn, fx = fxBtn,
	}
	api.theme = Theme
	api.shapes = Shapes
	api.createRow = createRow
	api.clearTree = clearTree
	api.setEmpty = setEmpty
	api.setActiveRoot = setActiveRoot
	api.setPath = function(t) pathLbl.Text = tostring(t) end
	api.setHeader = setHeader
	api.setActions = setActions
	api.setProps = setProps
	api.setSource = setSource
	api.openMenu = openMenu
	api.openPrompt = openPrompt
	api.createArenaHud = createArenaHud
	api.setArenaMode = function(on)
		state.arena = on and true or false
		syncOverlay()
	end
	api.setPanelVisible = function(v) panel.Visible = v and true or false end
	api.getPanelVisible = function() return panel.Visible end
	api.closeMenu = closeMenu
	api.setStatus = setStatus
	api.toast = toast
	api.showPage = showPage
	api.setMode = setMode
	api.getMode = function() return state.mode end
	api.isCompact = function() return state.compact end
	api.iconForClass = iconForClass
	api.newIcon = newIcon
	api.paintIcon = paintIcon
	api.relayout = applyLayout
	api.destroy = destroy
	return api
end
