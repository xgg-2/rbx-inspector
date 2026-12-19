local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local CollectionService = game:GetService("CollectionService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local ClassProps = {
	{ "BasePart", { "Anchored", "CanCollide", "CanTouch", "CanQuery", "CastShadow", "Massless", "Locked", "Material", "Color", "Reflectance", "Transparency", "Size", "CFrame", "TopSurface", "BottomSurface", "FrontSurface", "BackSurface", "LeftSurface", "RightSurface", "CollisionGroup" } },
	{ "Part", { "Shape" } },
	{ "MeshPart", { "MeshId", "TextureID", "RenderFidelity", "CollisionFidelity", "DoubleSided" } },
	{ "FileMesh", { "MeshId", "TextureId", "Scale", "Offset", "VertexColor" } },
	{ "SpecialMesh", { "MeshType" } },
	{ "Seat", { "Disabled" } },
	{ "Model", { "PrimaryPart", "WorldPivot", "ModelStreamingMode", "LevelOfDetail" } },
	{ "Decal", { "Texture", "Face", "Color3", "Transparency", "ZIndex" } },
	{ "Texture", { "StudsPerTileU", "StudsPerTileV", "OffsetStudsU", "OffsetStudsV" } },
	{ "SurfaceAppearance", { "ColorMap", "NormalMap", "MetalnessMap", "RoughnessMap", "AlphaMode" } },
	{ "Attachment", { "CFrame", "Visible" } },
	{ "JointInstance", { "Part0", "Part1", "C0", "C1", "Enabled" } },
	{ "WeldConstraint", { "Part0", "Part1", "Enabled" } },
	{ "Sound", { "SoundId", "Volume", "PlaybackSpeed", "Looped", "PlayOnRemove", "RollOffMode", "RollOffMinDistance", "RollOffMaxDistance" } },
	{ "Animation", { "AnimationId" } },
	{ "Light", { "Brightness", "Color", "Enabled", "Shadows" } },
	{ "PointLight", { "Range" } },
	{ "SpotLight", { "Range", "Angle", "Face" } },
	{ "SurfaceLight", { "Range", "Angle", "Face" } },
	{ "ParticleEmitter", { "Texture", "Color", "Size", "Transparency", "Lifetime", "Speed", "Rate", "Rotation", "RotSpeed", "SpreadAngle", "EmissionDirection", "LightEmission", "LightInfluence", "Acceleration", "Drag", "Enabled", "Orientation", "ZOffset", "LockedToPart", "VelocityInheritance", "TimeScale", "Squash" } },
	{ "Fire", { "Color", "SecondaryColor", "Heat", "Size", "Enabled", "TimeScale" } },
	{ "Smoke", { "Color", "Opacity", "RiseVelocity", "Size", "Enabled", "TimeScale" } },
	{ "Sparkles", { "SparkleColor", "Enabled", "TimeScale" } },
	{ "Beam", { "Attachment0", "Attachment1", "Color", "Texture", "TextureSpeed", "TextureLength", "TextureMode", "Width0", "Width1", "Transparency", "LightEmission", "LightInfluence", "Segments", "FaceCamera", "Enabled", "CurveSize0", "CurveSize1", "ZOffset" } },
	{ "Trail", { "Attachment0", "Attachment1", "Color", "Texture", "TextureLength", "TextureMode", "Lifetime", "Transparency", "WidthScale", "MinLength", "MaxLength", "LightEmission", "LightInfluence", "FaceCamera", "Enabled" } },
	{ "Humanoid", { "Health", "MaxHealth", "WalkSpeed", "JumpPower", "JumpHeight", "UseJumpPower", "HipHeight", "DisplayName", "RigType", "AutoRotate", "RequiresNeck", "NameDisplayDistance", "HealthDisplayDistance", "DisplayDistanceType" } },
	{ "Tool", { "CanBeDropped", "RequiresHandle", "ToolTip", "Grip", "Enabled", "ManualActivationOnly" } },
	{ "Camera", { "CFrame", "FieldOfView", "CameraType" } },
	{ "ValueBase", { "Value" } },
	{ "LuaSourceContainer", { "Source" } },
	{ "BaseScript", { "Disabled" } },
	{ "Script", { "RunContext" } },
	{ "GuiObject", { "Active", "AnchorPoint", "AutomaticSize", "BackgroundColor3", "BackgroundTransparency", "BorderColor3", "BorderSizePixel", "ClipsDescendants", "LayoutOrder", "Position", "Rotation", "Size", "SizeConstraint", "Visible", "ZIndex", "SelectionOrder" } },
	{ "GuiButton", { "AutoButtonColor" } },
	{ "TextLabel", { "Text", "TextColor3", "TextSize", "Font", "TextTransparency", "TextWrapped", "TextScaled", "TextXAlignment", "TextYAlignment", "TextStrokeColor3", "TextStrokeTransparency", "RichText", "LineHeight", "TextTruncate" } },
	{ "TextButton", { "Text", "TextColor3", "TextSize", "Font", "TextTransparency", "TextWrapped", "TextScaled", "TextXAlignment", "TextYAlignment", "TextStrokeColor3", "TextStrokeTransparency", "RichText", "LineHeight", "TextTruncate" } },
	{ "TextBox", { "Text", "TextColor3", "TextSize", "Font", "TextTransparency", "TextWrapped", "TextScaled", "TextXAlignment", "TextYAlignment", "PlaceholderText", "PlaceholderColor3", "ClearTextOnFocus", "MultiLine", "TextEditable" } },
	{ "ImageLabel", { "Image", "ImageColor3", "ImageTransparency", "ScaleType", "SliceCenter", "SliceScale", "ImageRectOffset", "ImageRectSize", "ResampleMode", "TileSize" } },
	{ "ImageButton", { "Image", "ImageColor3", "ImageTransparency", "ScaleType", "SliceCenter", "SliceScale", "ImageRectOffset", "ImageRectSize", "ResampleMode", "TileSize" } },
	{ "ScrollingFrame", { "CanvasSize", "CanvasPosition", "ScrollBarThickness", "ScrollingDirection", "AutomaticCanvasSize", "ScrollBarImageColor3", "ScrollBarImageTransparency", "ElasticBehavior" } },
	{ "ViewportFrame", { "Ambient", "LightColor", "LightDirection" } },
	{ "ScreenGui", { "DisplayOrder", "ResetOnSpawn", "ZIndexBehavior", "IgnoreGuiInset", "Enabled" } },
	{ "SurfaceGui", { "Face", "SizingMode", "PixelsPerStud", "Adornee", "AlwaysOnTop", "LightInfluence", "Brightness", "ZIndexBehavior", "ZOffset", "Enabled" } },
	{ "BillboardGui", { "Size", "StudsOffset", "AlwaysOnTop", "Adornee", "MaxDistance", "LightInfluence", "ExtentsOffset", "Active", "ZIndexBehavior", "Enabled" } },
	{ "UICorner", { "CornerRadius" } },
	{ "UIStroke", { "Color", "Thickness", "Transparency", "ApplyStrokeMode", "LineJoinMode", "Enabled" } },
	{ "UIListLayout", { "FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding", "Wraps" } },
	{ "UIGridLayout", { "CellPadding", "CellSize", "FillDirection", "FillDirectionMaxCells", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "StartCorner" } },
	{ "UIPadding", { "PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop" } },
	{ "UIScale", { "Scale" } },
	{ "UIGradient", { "Color", "Offset", "Rotation", "Transparency", "Enabled" } },
	{ "UIAspectRatioConstraint", { "AspectRatio", "AspectType", "DominantAxis" } },
	{ "UISizeConstraint", { "MaxSize", "MinSize" } },
	{ "UITextSizeConstraint", { "MaxTextSize", "MinTextSize" } },
}

local ContentProps = {
	MeshId = true, TextureID = true, TextureId = true, Texture = true, Image = true, SoundId = true,
	AnimationId = true, ColorMap = true, NormalMap = true, MetalnessMap = true, RoughnessMap = true,
}
local IntProps = {
	ZIndex = true, LayoutOrder = true, BorderSizePixel = true, TextSize = true, DisplayOrder = true,
	Segments = true, FillDirectionMaxCells = true, SelectionOrder = true, MaxTextSize = true, MinTextSize = true,
}
local RefProps = {
	PrimaryPart = true, Part0 = true, Part1 = true, Attachment0 = true, Attachment1 = true, Adornee = true,
}
local AssetProps = {
	"SoundId", "AnimationId", "MeshId", "TextureId", "TextureID", "Texture", "Image",
	"ColorMap", "NormalMap", "MetalnessMap", "RoughnessMap",
}

local function index(inst, prop) return inst[prop] end

return function(buildUi)
	local roots = {
		{ label = "Workspace",  className = "Workspace",         inst = Workspace },
		{ label = "Replicated", className = "ReplicatedStorage", inst = ReplicatedStorage },
		{ label = "Lighting",   className = "Lighting",          inst = Lighting },
		{ label = "PlayerGui",  className = "StarterGui",        inst = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer },
	}

	local ui = buildUi({ roots = roots })
	if not ui then return end
	local Theme = ui.theme

	local MAX_ROWS = 220
	local MAX_RESULTS = 600

	local currentNode = Workspace
	local currentQuery = ""
	local searchActive = false
	local searchResults = {}
	local searchToken = 0
	local selectedItem = nil
	local historyStack = {}
	local rowMap = {}
	local expanded = {}
	local shownLimit = MAX_ROWS
	local previewDirty = true
	local busy = false
	local currentSourceText = ""

	local previewWorld, previewClone, previewGuiHolder, previewGuiScale, previewVfxLayer, previewCamConn
	local guiFitMode = true
	local activeHighlight = nil
	local autoRotate = true
	local camYaw, camPitch, camDistFactor = 0.65, 0.35, 1.35
	local activeParticles = {}
	local previewSound, activeAnimTrack
	local animPlaying = false
	local countToken = 0

	local conns = {}
	local function track(c) conns[#conns + 1] = c return c end

	local refreshActions, renderTree, navigateTo, openExportMenu, openCopyMenu, reveal

	local function getEnvTable()
		local okG, env = pcall(function()
			local fn = rawget(_G, "getgenv") or (type(getgenv) == "function" and getgenv or nil)
			return type(fn) == "function" and fn() or nil
		end)
		return (okG and type(env) == "table") and env or nil
	end

	local function findFn(name)
		local env = getEnvTable()
		if env and type(env[name]) == "function" then return env[name] end
		local g = rawget(_G, name)
		if type(g) == "function" then return g end
		if getfenv then
			local ok, fe = pcall(getfenv)
			if ok and type(fe) == "table" and type(fe[name]) == "function" then return fe[name] end
		end
		return nil
	end

	local function needFn(name)
		local fn = findFn(name)
		if not fn then ui.toast(name .. " is not supported here", "error") end
		return fn
	end

	local function safeProp(inst, prop)
		local ok, v = pcall(index, inst, prop)
		if ok then return v end
		return nil
	end

	local function safeFullName(inst)
		local ok, n = pcall(inst.GetFullName, inst)
		return ok and n or tostring(inst and inst.Name or "nil")
	end

	local function sanitizeName(name)
		local s = string.gsub(tostring(name or "item"), "[^%w_%-]", "_")
		return s ~= "" and s or "item"
	end

	local function hasChildren(inst)
		local ok, kids = pcall(inst.GetChildren, inst)
		return ok and #kids > 0
	end

	local function copyText(text, label)
		local fn = needFn("setclipboard")
		if fn then
			pcall(fn, text)
			ui.toast((label or "Copied"), "success")
		end
	end

	local function num(n)
		if n ~= n then return "nan" end
		if n == math.huge then return "inf" elseif n == -math.huge then return "-inf" end
		if n == math.floor(n) and math.abs(n) < 1e9 then return tostring(math.floor(n)) end
		local s = string.format("%.3f", n)
		s = string.gsub(s, "0+$", "")
		s = string.gsub(s, "%.$", "")
		return s
	end

	local function fmtValue(v)
		local t = typeof(v)
		if t == "number" then return num(v)
		elseif t == "string" then return v
		elseif t == "boolean" then return tostring(v)
		elseif t == "nil" then return "nil"
		elseif t == "EnumItem" then return v.Name
		elseif t == "Vector3" then return string.format("%s, %s, %s", num(v.X), num(v.Y), num(v.Z))
		elseif t == "Vector2" then return string.format("%s, %s", num(v.X), num(v.Y))
		elseif t == "Color3" then
			return string.format("%d, %d, %d", math.round(v.R * 255), math.round(v.G * 255), math.round(v.B * 255)), v
		elseif t == "UDim2" then
			return string.format("{%s, %s}, {%s, %s}", num(v.X.Scale), num(v.X.Offset), num(v.Y.Scale), num(v.Y.Offset))
		elseif t == "UDim" then return string.format("{%s, %s}", num(v.Scale), num(v.Offset))
		elseif t == "CFrame" then
			local p = v.Position
			return string.format("pos %s, %s, %s", num(p.X), num(p.Y), num(p.Z))
		elseif t == "NumberRange" then return num(v.Min) .. " – " .. num(v.Max)
		elseif t == "NumberSequence" or t == "ColorSequence" then return #v.Keypoints .. " keypoints"
		elseif t == "Rect" then return string.format("%s, %s, %s, %s", num(v.Min.X), num(v.Min.Y), num(v.Max.X), num(v.Max.Y))
		elseif t == "BrickColor" then return v.Name
		elseif t == "Instance" then return safeFullName(v)
		end
		return tostring(v)
	end

	local function escapeLua(s)
		s = string.gsub(s, "\\", "\\\\")
		s = string.gsub(s, '"', '\\"')
		return s
	end

	local function luaPath(inst)
		if inst == game then return "game" end
		local chain, cur = {}, inst
		while cur and cur ~= game do
			table.insert(chain, 1, cur)
			cur = cur.Parent
		end
		if cur ~= game then return safeFullName(inst) end
		local out
		for i, node in ipairs(chain) do
			if i == 1 then
				if node == Workspace then
					out = "workspace"
				else
					local okS, svc = pcall(game.GetService, game, node.ClassName)
					if okS and svc == node then
						out = 'game:GetService("' .. node.ClassName .. '")'
					else
						out = 'game:FindFirstChild("' .. escapeLua(node.Name) .. '")'
					end
				end
			else
				local okI, found = pcall(index, chain[i - 1], node.Name)
				if string.match(node.Name, "^[%a_][%w_]*$") and okI and found == node then
					out = out .. "." .. node.Name
				else
					out = out .. ':FindFirstChild("' .. escapeLua(node.Name) .. '")'
				end
			end
		end
		return out
	end

	local function readScriptSource(inst)
		if not inst or not inst:IsA("LuaSourceContainer") then return nil end
		local okS, src = pcall(index, inst, "Source")
		if okS and type(src) == "string" and src ~= "" then return src end
		local dec = findFn("decompile")
		if dec then
			local okD, res = pcall(dec, inst)
			if okD and type(res) == "string" and res ~= "" then return res end
		end
		return "-- Source unavailable on client"
	end

	local function findDesc(inst, class)
		if not inst then return nil end
		if inst:IsA(class) then return inst end
		local ok, res = pcall(inst.FindFirstChildWhichIsA, inst, class, true)
		return ok and res or nil
	end

	local function clearHighlight()
		if activeHighlight then
			pcall(function() activeHighlight:Destroy() end)
			activeHighlight = nil
		end
	end

	local function applyHighlight(inst)
		clearHighlight()
		if not inst or not inst.Parent then return end
		if inst:IsA("Model") or inst:IsA("BasePart") then
			local ok, hl = pcall(function()
				local h = Instance.new("Highlight")
				h.Name = "InspectorSelectionHL"
				h.FillColor = Theme.Accent
				h.OutlineColor = Theme.Warn
				h.FillTransparency = 0.78
				h.OutlineTransparency = 0.1
				h.Adornee = inst
				h.Parent = ui.guiRoot
				return h
			end)
			if ok then activeHighlight = hl end
		end
	end

	local function stopAudioPreview()
		if previewSound then
			pcall(function()
				previewSound:Stop()
				previewSound:Destroy()
			end)
			previewSound = nil
		end
	end

	local function stopAnimPreview()
		if activeAnimTrack then
			pcall(function()
				activeAnimTrack:Stop(0.1)
				activeAnimTrack:Destroy()
			end)
			activeAnimTrack = nil
		end
		animPlaying = false
	end

	local function clearPreview()
		if previewCamConn then
			pcall(function() previewCamConn:Disconnect() end)
			previewCamConn = nil
		end
		if previewClone then pcall(function() previewClone:Destroy() end) previewClone = nil end
		if previewWorld then pcall(function() previewWorld:Destroy() end) previewWorld = nil end
		if previewGuiHolder then pcall(function() previewGuiHolder:Destroy() end) previewGuiHolder = nil end
		previewGuiScale = nil
		if previewVfxLayer then pcall(function() previewVfxLayer:Destroy() end) previewVfxLayer = nil end
		table.clear(activeParticles)
		stopAnimPreview()
	end

	local function setHint(text)
		ui.previewHint.Text = text
		ui.previewHint.Visible = true
	end

	local function syncHint()
		if ui.getMode() == "view" then
			ui.previewHint.Visible = not (previewClone or previewGuiHolder)
		end
	end

	local function evalColorSeq(seq, t)
		if typeof(seq) ~= "ColorSequence" or #seq.Keypoints == 0 then return Color3.fromRGB(160, 215, 255) end
		t = math.clamp(t, 0, 1)
		local kp = seq.Keypoints
		if #kp == 1 or t <= kp[1].Time then return kp[1].Value end
		if t >= kp[#kp].Time then return kp[#kp].Value end
		for i = 1, #kp - 1 do
			local a, b = kp[i], kp[i + 1]
			if t >= a.Time and t <= b.Time then
				local alpha = (b.Time - a.Time) > 0 and ((t - a.Time) / (b.Time - a.Time)) or 0
				return a.Value:Lerp(b.Value, alpha)
			end
		end
		return kp[#kp].Value
	end

	local function evalNumSeq(seq, t, fallback)
		if typeof(seq) ~= "NumberSequence" or #seq.Keypoints == 0 then return fallback end
		t = math.clamp(t, 0, 1)
		local kp = seq.Keypoints
		if #kp == 1 or t <= kp[1].Time then return kp[1].Value end
		if t >= kp[#kp].Time then return kp[#kp].Value end
		for i = 1, #kp - 1 do
			local a, b = kp[i], kp[i + 1]
			if t >= a.Time and t <= b.Time then
				local alpha = (b.Time - a.Time) > 0 and ((t - a.Time) / (b.Time - a.Time)) or 0
				return a.Value + (b.Value - a.Value) * alpha
			end
		end
		return kp[#kp].Value
	end

	local function collectEmitters(root)
		local out = {}
		if not root then return out end
		if root:IsA("ParticleEmitter") then table.insert(out, root) end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("ParticleEmitter") then table.insert(out, d) end
			end
		end
		return out
	end

	local function getEmitterWorldPos(em, fallback)
		local parent = em.Parent
		if typeof(parent) == "Instance" then
			if parent:IsA("Attachment") then
				local ok, cf = pcall(index, parent, "WorldCFrame")
				if ok then return cf.Position end
			elseif parent:IsA("BasePart") then
				return parent.Position
			end
		end
		return fallback or Vector3.zero
	end

	local function projectToCard(worldPos)
		local size = ui.vp.AbsoluteSize
		if size.X <= 1 or size.Y <= 1 then return nil end
		local pt = ui.vpCam:WorldToViewportPoint(worldPos)
		if pt.Z <= 0.05 then return nil end
		return math.clamp(pt.X / size.X, 0.05, 0.95), math.clamp(pt.Y / size.Y, 0.05, 0.95), pt.Z
	end

	local function spawnProjectedParticles(emitters, center, burst)
		if #emitters == 0 then return end
		if not previewVfxLayer or not previewVfxLayer.Parent then
			local layer = Instance.new("Frame")
			layer.Name = "VfxSimLayer"
			layer.Size = UDim2.fromScale(1, 1)
			layer.BackgroundTransparency = 1
			layer.ZIndex = 5
			layer.ClipsDescendants = true
			layer.Parent = ui.previewLayer
			previewVfxLayer = layer
		end
		for _, em in ipairs(emitters) do
			local nx, ny, depth = projectToCard(getEmitterWorldPos(em, center))
			if nx then
				local tex = tostring(safeProp(em, "Texture") or "")
				if tex == "" then tex = "rbxasset://textures/particles/sparkles_main.dds" end
				local rotSpeed = safeProp(em, "RotSpeed")
				local rotMid = typeof(rotSpeed) == "NumberRange" and (rotSpeed.Min + rotSpeed.Max) / 2 or 0
				local lifeR = safeProp(em, "Lifetime")
				local lifeMin, lifeMax = 0.55, 1.05
				if typeof(lifeR) == "NumberRange" then
					lifeMin = math.clamp(lifeR.Min, 0.2, 2.2)
					lifeMax = math.clamp(lifeR.Max, lifeMin, 2.6)
				end
				local spdR = safeProp(em, "Speed")
				local spd = 0.22
				if typeof(spdR) == "NumberRange" then
					spd = math.clamp((spdR.Min + spdR.Max) * 0.012, 0.05, 0.65)
				end
				for _ = 1, math.clamp(burst or 4, 1, 12) do
					local lbl = Instance.new("ImageLabel")
					lbl.BackgroundTransparency = 1
					lbl.Image = tex
					lbl.AnchorPoint = Vector2.new(0.5, 0.5)
					lbl.ZIndex = 5
					lbl.Parent = previewVfxLayer
					local angle = math.random() * math.pi * 2
					local spread = (0.04 + math.random() * 0.14) * spd * 3.2
					table.insert(activeParticles, {
						lbl = lbl, emitter = em, center = center,
						nx = nx + (math.random() - 0.5) * 0.04, ny = ny + (math.random() - 0.5) * 0.04,
						vx = math.cos(angle) * spread, vy = math.sin(angle) * spread - spd * 0.35,
						age = 0, life = lifeMin + math.random() * (lifeMax - lifeMin),
						rot = math.random() * 360, rotVel = rotMid ~= 0 and rotMid or (math.random() - 0.5) * 140,
						colorSeq = safeProp(em, "Color"), sizeSeq = safeProp(em, "Size"), transSeq = safeProp(em, "Transparency"),
						depthScale = math.clamp(14 / math.max(depth, 3), 0.55, 1.45),
					})
				end
			end
		end
	end

	local function stepProjectedParticles(dt)
		for i = #activeParticles, 1, -1 do
			local p = activeParticles[i]
			p.age += dt
			if p.age >= p.life or not p.lbl or not p.lbl.Parent then
				if p.lbl then pcall(function() p.lbl:Destroy() end) end
				table.remove(activeParticles, i)
			else
				local t = p.age / p.life
				local bx, by, depth
				if p.emitter and p.emitter.Parent then
					bx, by, depth = projectToCard(getEmitterWorldPos(p.emitter, p.center))
				end
				if bx then
					p.nx = bx + p.vx * p.age
					p.ny = by + p.vy * p.age
					p.depthScale = math.clamp(14 / math.max(depth, 3), 0.55, 1.45)
				else
					p.nx += p.vx * dt
					p.ny += p.vy * dt
				end
				p.rot += p.rotVel * dt
				local sz = evalNumSeq(p.sizeSeq, t, 1.2)
				local tr = evalNumSeq(p.transSeq, t, 0.15)
				local px = math.clamp(sz * 14 * p.depthScale, 10, 68)
				p.lbl.Position = UDim2.fromScale(math.clamp(p.nx, 0.02, 0.98), math.clamp(p.ny, 0.02, 0.98))
				p.lbl.Size = UDim2.fromOffset(px, px)
				p.lbl.Rotation = p.rot
				p.lbl.ImageColor3 = evalColorSeq(p.colorSeq, t)
				p.lbl.ImageTransparency = math.clamp(tr * 0.65 + t * 0.35, 0, 0.95)
			end
		end
	end

	local function pulseVfx(root)
		if not root then return 0 end
		local count = 0
		local emitters = collectEmitters(root)
		for _, d in ipairs(emitters) do
			count += 1
			pcall(function()
				d.Enabled = true
				d:Emit(math.clamp(tonumber(d.Rate) or 20, 12, 60))
			end)
		end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or d:IsA("Beam") then
					count += 1
					pcall(function() d.Enabled = true end)
				end
			end
		end
		if #emitters > 0 then
			local center = Vector3.zero
			if previewClone and previewClone:IsA("Model") then
				local okB, bCf = pcall(previewClone.GetBoundingBox, previewClone)
				if okB then center = bCf.Position end
			elseif previewClone and previewClone:IsA("BasePart") then
				center = previewClone.Position
			end
			spawnProjectedParticles(emitters, center, 5)
		end
		return count
	end

	local function updateGuiScale()
		if not previewGuiHolder or not previewGuiScale then return end
		if not guiFitMode then return end
		local card = previewGuiHolder.AbsoluteSize
		local vs = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		if card.X > 10 and card.Y > 10 then
			previewGuiScale.Scale = math.clamp(math.min((card.X - 16) / vs.X, (card.Y - 16) / vs.Y), 0.18, 1.25)
		end
	end
	track(ui.previewLayer:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGuiScale))

	local function buildGuiPreview(inst)
		local holder = Instance.new("Frame")
		holder.Name = "GuiPreviewHolder"
		holder.Size = UDim2.fromScale(1, 1)
		holder.BackgroundColor3 = Color3.fromRGB(16, 19, 27)
		holder.BorderSizePixel = 0
		holder.ZIndex = 1
		holder.ClipsDescendants = true
		holder.Parent = ui.previewLayer

		local stage = Instance.new("Frame")
		stage.AnchorPoint = Vector2.new(0.5, 0.5)
		stage.Position = UDim2.fromScale(0.5, 0.5)
		stage.Size = UDim2.fromScale(1, 1)
		stage.BackgroundTransparency = 1
		stage.BorderSizePixel = 0
		stage.Parent = holder

		local scale = Instance.new("UIScale")
		scale.Parent = stage

		local okC, cloned = pcall(inst.Clone, inst)
		if not okC or not cloned then holder:Destroy() return false end

		if cloned:IsA("LayerCollector") then
			for _, ch in ipairs(cloned:GetChildren()) do
				if ch:IsA("GuiObject") or ch:IsA("UIComponent") then ch.Parent = stage end
			end
			cloned:Destroy()
		elseif cloned:IsA("GuiObject") then
			cloned.Parent = stage
		else
			holder:Destroy()
			return false
		end

		for _, d in ipairs(stage:GetDescendants()) do
			if d:IsA("LuaSourceContainer") then
				pcall(function() d:Destroy() end)
			elseif d:IsA("GuiObject") then
				pcall(function()
					d.Visible = true
					if d:IsA("GuiButton") then d.Active = false end
				end)
			end
		end

		previewGuiHolder, previewGuiScale = holder, scale
		updateGuiScale()
		ui.previewHint.Visible = false
		return true
	end

	local function buildPreview(inst)
		clearPreview()
		for _, ch in ipairs(ui.vp:GetChildren()) do
			if not ch:IsA("Camera") then ch:Destroy() end
		end
		if not inst then setHint("Select an item to preview") return end
		if inst:IsA("LuaSourceContainer") then setHint("Scripts have no visual preview. Open the Source tab.") return end

		if inst:IsA("GuiObject") or inst:IsA("LayerCollector") then
			if buildGuiPreview(inst) then return end
		end

		local ok, clone = pcall(inst.Clone, inst)
		if not ok or not clone then setHint("This item can't be previewed") return end

		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("LuaSourceContainer") then pcall(function() d:Destroy() end) end
		end

		local world = Instance.new("WorldModel")
		world.Parent = ui.vp
		previewWorld = world

		local mount = clone
		if clone:IsA("ParticleEmitter") or clone:IsA("Fire") or clone:IsA("Smoke") or clone:IsA("Sparkles") or clone:IsA("Beam") or clone:IsA("Attachment") then
			local anchor = Instance.new("Part")
			anchor.Name = "VfxAnchor"
			anchor.Size = Vector3.new(1, 1, 1)
			anchor.Transparency = 1
			anchor.Anchored = true
			anchor.CanCollide = false
			anchor.Parent = world
			if clone:IsA("Attachment") then
				clone.Parent = anchor
			else
				local att = Instance.new("Attachment")
				att.Parent = anchor
				clone.Parent = att
			end
			mount = anchor
		else
			clone.Parent = world
		end

		for _, d in ipairs(mount:GetDescendants()) do
			if d:IsA("BasePart") then
				pcall(function() d.Anchored = true d.CanCollide = false end)
			end
		end
		if mount:IsA("BasePart") then
			pcall(function() mount.Anchored = true mount.CanCollide = false end)
		end

		previewClone = mount
		ui.previewHint.Visible = false

		local cf, size = CFrame.new(), Vector3.new(4, 4, 4)
		if mount:IsA("Model") then
			local okB, bCf, bSize = pcall(mount.GetBoundingBox, mount)
			if okB and bSize.Magnitude > 0.01 then cf, size = bCf, bSize end
		elseif mount:IsA("BasePart") then
			cf, size = mount.CFrame, mount.Size
		end

		local emitters = collectEmitters(world)
		local baseRadius = math.max(size.Magnitude * 0.72, 3.0)
		local fxAcc = 0
		previewCamConn = RunService.RenderStepped:Connect(function(dt)
			if not ui.vp.Parent or not previewWorld or not ui.vp.Visible then return end
			if autoRotate then camYaw += dt * 0.65 end
			local r = baseRadius * camDistFactor
			local pos = cf.Position + Vector3.new(
				math.cos(camYaw) * math.cos(camPitch) * r,
				math.sin(camPitch) * r,
				math.sin(camYaw) * math.cos(camPitch) * r
			)
			ui.vpCam.CFrame = CFrame.lookAt(pos, cf.Position)
			fxAcc += dt
			if #emitters > 0 and fxAcc >= 0.24 then
				fxAcc = 0
				spawnProjectedParticles(emitters, cf.Position, 2)
			end
			stepProjectedParticles(dt)
		end)
		pulseVfx(world)
	end

	local function loadScriptSource(inst)
		local src = readScriptSource(inst)
		currentSourceText = src or ""
		ui.setSource(currentSourceText)
	end

	local function buildProps(inst)
		local rows = { { header = "Instance" } }
		local function add(name, v)
			local text, color = fmtValue(v)
			rows[#rows + 1] = {
				name = name, value = text, color = color,
				onClick = function() copyText(text, name .. " copied") end,
			}
		end
		add("Name", inst.Name)
		add("ClassName", inst.ClassName)
		add("Parent", inst.Parent and inst.Parent.Name or "nil")
		local okK, kids = pcall(inst.GetChildren, inst)
		add("Children", okK and #kids or 0)

		local seen, lastGroup = {}, nil
		for _, g in ipairs(ClassProps) do
			if inst:IsA(g[1]) then
				local groupRows = {}
				for _, name in ipairs(g[2]) do
					if not seen[name] and name ~= "Source" then
						local ok, v = pcall(index, inst, name)
						if ok then
							seen[name] = true
							local text, color = fmtValue(v)
							groupRows[#groupRows + 1] = {
								name = name, value = text, color = color,
								onClick = function() copyText(text, name .. " copied") end,
							}
						end
					end
				end
				if #groupRows > 0 then
					rows[#rows + 1] = { header = g[1] }
					for _, r in ipairs(groupRows) do rows[#rows + 1] = r end
				end
			end
		end

		local okA, attrs = pcall(inst.GetAttributes, inst)
		if okA and next(attrs) then
			local keys = {}
			for k in pairs(attrs) do keys[#keys + 1] = k end
			table.sort(keys)
			rows[#rows + 1] = { header = "Attributes" }
			for _, k in ipairs(keys) do add(k, attrs[k]) end
		end
		local okT, tags = pcall(CollectionService.GetTags, CollectionService, inst)
		if okT and #tags > 0 then
			rows[#rows + 1] = { header = "Tags" }
			for _, t in ipairs(tags) do add("Tag", t) end
		end
		return rows
	end

	local function computeContents(inst, baseRows)
		countToken += 1
		local my = countToken
		task.spawn(function()
			local ok, desc = pcall(inst.GetDescendants, inst)
			if not ok or #desc == 0 then return end
			local c = { Parts = 0, Meshes = 0, Scripts = 0, Sounds = 0, Animations = 0, Effects = 0, ["GUI objects"] = 0 }
			for i, d in ipairs(desc) do
				if my ~= countToken then return end
				if d:IsA("BasePart") then c.Parts += 1 end
				if d:IsA("MeshPart") or d:IsA("SpecialMesh") then c.Meshes += 1 end
				if d:IsA("LuaSourceContainer") then c.Scripts += 1 end
				if d:IsA("Sound") then c.Sounds += 1 end
				if d:IsA("Animation") then c.Animations += 1 end
				if d:IsA("ParticleEmitter") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or d:IsA("Beam") or d:IsA("Trail") then c.Effects += 1 end
				if d:IsA("GuiObject") then c["GUI objects"] += 1 end
				if i % 3000 == 0 then task.wait() end
			end
			if my ~= countToken then return end
			local rows = table.clone(baseRows)
			rows[#rows + 1] = { header = "Contents · " .. #desc .. " descendants" }
			for _, k in ipairs({ "Parts", "Meshes", "Scripts", "Sounds", "Animations", "Effects", "GUI objects" }) do
				if c[k] > 0 then rows[#rows + 1] = { name = k, value = tostring(c[k]) } end
			end
			ui.setProps(rows)
		end)
	end

	local function b64(data)
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		return ((string.gsub(data, ".", function(x)
			local r, b = "", string.byte(x)
			for i = 8, 1, -1 do r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0") end
			return r
		end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
			if #x < 6 then return "" end
			local c = 0
			for i = 1, 6 do c = c + (string.sub(x, i, i) == "1" and 2 ^ (6 - i) or 0) end
			return string.sub(chars, c + 1, c + 1)
		end) .. ({ "", "==", "=" })[#data % 3 + 1])
	end

	local function esc(s)
		s = tostring(s or "")
		s = string.gsub(s, "[\0-\8\11\12\14-\31]", "")
		s = string.gsub(s, "&", "&amp;")
		s = string.gsub(s, "<", "&lt;")
		s = string.gsub(s, ">", "&gt;")
		s = string.gsub(s, '"', "&quot;")
		return s
	end

	local function fnum(n)
		if n ~= n then return "NAN" end
		if n == math.huge then return "INF" elseif n == -math.huge then return "-INF" end
		return string.format("%.9g", n)
	end

	local function emitProp(out, name, v, inst, refs)
		local t = typeof(v)
		local n = esc(name)
		if t == "string" then
			if ContentProps[name] then
				out[#out + 1] = '<Content name="' .. n .. '"><url>' .. esc(v) .. "</url></Content>"
			else
				out[#out + 1] = '<string name="' .. n .. '">' .. esc(v) .. "</string>"
			end
		elseif t == "boolean" then
			out[#out + 1] = '<bool name="' .. n .. '">' .. tostring(v) .. "</bool>"
		elseif t == "number" then
			local isInt = IntProps[name] or (name == "Value" and inst:IsA("IntValue"))
			if isInt then
				out[#out + 1] = '<int name="' .. n .. '">' .. tostring(math.floor(v)) .. "</int>"
			elseif name == "Value" then
				out[#out + 1] = '<double name="' .. n .. '">' .. fnum(v) .. "</double>"
			else
				out[#out + 1] = '<float name="' .. n .. '">' .. fnum(v) .. "</float>"
			end
		elseif t == "EnumItem" then
			out[#out + 1] = '<token name="' .. n .. '">' .. tostring(v.Value) .. "</token>"
		elseif t == "Vector3" then
			out[#out + 1] = '<Vector3 name="' .. n .. '"><X>' .. fnum(v.X) .. "</X><Y>" .. fnum(v.Y) .. "</Y><Z>" .. fnum(v.Z) .. "</Z></Vector3>"
		elseif t == "Vector2" then
			out[#out + 1] = '<Vector2 name="' .. n .. '"><X>' .. fnum(v.X) .. "</X><Y>" .. fnum(v.Y) .. "</Y></Vector2>"
		elseif t == "Color3" then
			out[#out + 1] = '<Color3 name="' .. n .. '"><R>' .. fnum(v.R) .. "</R><G>" .. fnum(v.G) .. "</G><B>" .. fnum(v.B) .. "</B></Color3>"
		elseif t == "UDim" then
			out[#out + 1] = '<UDim name="' .. n .. '"><S>' .. fnum(v.Scale) .. "</S><O>" .. tostring(v.Offset) .. "</O></UDim>"
		elseif t == "UDim2" then
			out[#out + 1] = '<UDim2 name="' .. n .. '"><XS>' .. fnum(v.X.Scale) .. "</XS><XO>" .. tostring(v.X.Offset) .. "</XO><YS>" .. fnum(v.Y.Scale) .. "</YS><YO>" .. tostring(v.Y.Offset) .. "</YO></UDim2>"
		elseif t == "CFrame" then
			local c = { v:GetComponents() }
			local tags = { "X", "Y", "Z", "R00", "R01", "R02", "R10", "R11", "R12", "R20", "R21", "R22" }
			local parts = { '<CoordinateFrame name="' .. n .. '">' }
			for i, tg in ipairs(tags) do
				parts[#parts + 1] = "<" .. tg .. ">" .. fnum(c[i]) .. "</" .. tg .. ">"
			end
			parts[#parts + 1] = "</CoordinateFrame>"
			out[#out + 1] = table.concat(parts)
		elseif t == "Rect" then
			out[#out + 1] = '<Rect2D name="' .. n .. '"><min><X>' .. fnum(v.Min.X) .. "</X><Y>" .. fnum(v.Min.Y) .. "</Y></min><max><X>" .. fnum(v.Max.X) .. "</X><Y>" .. fnum(v.Max.Y) .. "</Y></max></Rect2D>"
		elseif t == "NumberRange" then
			out[#out + 1] = '<NumberRange name="' .. n .. '">' .. fnum(v.Min) .. " " .. fnum(v.Max) .. " </NumberRange>"
		elseif t == "NumberSequence" then
			local parts = {}
			for _, k in ipairs(v.Keypoints) do
				parts[#parts + 1] = fnum(k.Time) .. " " .. fnum(k.Value) .. " " .. fnum(k.Envelope) .. " "
			end
			out[#out + 1] = '<NumberSequence name="' .. n .. '">' .. table.concat(parts) .. "</NumberSequence>"
		elseif t == "ColorSequence" then
			local parts = {}
			for _, k in ipairs(v.Keypoints) do
				parts[#parts + 1] = fnum(k.Time) .. " " .. fnum(k.Value.R) .. " " .. fnum(k.Value.G) .. " " .. fnum(k.Value.B) .. " 0 "
			end
			out[#out + 1] = '<ColorSequence name="' .. n .. '">' .. table.concat(parts) .. "</ColorSequence>"
		elseif t == "BrickColor" then
			out[#out + 1] = '<int name="' .. n .. '">' .. tostring(v.Number) .. "</int>"
		elseif t == "Instance" then
			out[#out + 1] = '<Ref name="' .. n .. '">' .. (refs[v] or "null") .. "</Ref>"
		elseif t == "nil" and RefProps[name] then
			out[#out + 1] = '<Ref name="' .. n .. '">null</Ref>'
		end
	end

	local propCache = {}
	local function propsFor(inst)
		local cached = propCache[inst.ClassName]
		if cached then return cached end
		local list, seen = {}, {}
		for _, g in ipairs(ClassProps) do
			if inst:IsA(g[1]) then
				for _, p in ipairs(g[2]) do
					if not seen[p] then
						seen[p] = true
						list[#list + 1] = p
					end
				end
			end
		end
		propCache[inst.ClassName] = list
		return list
	end

	local function skipInstance(inst)
		if inst:IsA("Terrain") then return true end
		if inst.Name == "InspectorSelectionHL" then return true end
		if inst == ui.sg then return true end
		return false
	end

	local function serializeTree(target, report)
		local refs, kidsOf, total = {}, {}, 0
		local function getKids(inst)
			local k = kidsOf[inst]
			if k then return k end
			k = {}
			local ok, res = pcall(inst.GetChildren, inst)
			if ok then
				for _, ch in ipairs(res) do
					if not skipInstance(ch) then k[#k + 1] = ch end
				end
			end
			kidsOf[inst] = k
			return k
		end
		local function assign(inst)
			total += 1
			refs[inst] = "RBX" .. total
			if total % 1500 == 0 then task.wait() end
			for _, ch in ipairs(getKids(inst)) do assign(ch) end
		end
		assign(target)

		local out = {
			'<?xml version="1.0" encoding="utf-8"?><roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4"><Meta name="ExplicitAutoJoints">true</Meta><External>null</External><External>nil</External>',
		}
		local warnings, done = {}, 0
		local isService = target.Parent == game

		local function emit(inst, asFolder)
			done += 1
			if done % 250 == 0 then
				report(done / total)
				task.wait()
			end
			local cls = asFolder and "Folder" or inst.ClassName
			out[#out + 1] = '<Item class="' .. esc(cls) .. '" referent="' .. refs[inst] .. '"><Properties>'
			out[#out + 1] = '<string name="Name">' .. esc(inst.Name) .. "</string>"
			if not asFolder then
				for _, name in ipairs(propsFor(inst)) do
					if name == "Source" then
						local src = readScriptSource(inst) or ""
						src = string.gsub(src, "[\0-\8\11\12\14-\31]", "")
						src = string.gsub(src, "]]>", "]]]]><![CDATA[>")
						out[#out + 1] = '<ProtectedString name="Source"><![CDATA[' .. src .. "]]></ProtectedString>"
					else
						local ok, v = pcall(index, inst, name)
						if ok then emitProp(out, name, v, inst, refs) end
					end
				end
				if inst:IsA("MeshPart") then
					local okM, ms = pcall(index, inst, "MeshSize")
					if okM and typeof(ms) == "Vector3" then emitProp(out, "InitialSize", ms, inst, refs) end
				end
				if inst:IsA("UnionOperation") or inst:IsA("NegateOperation") then
					warnings[cls] = (warnings[cls] or 0) + 1
				end
				local okT, tags = pcall(CollectionService.GetTags, CollectionService, inst)
				if okT and #tags > 0 then
					out[#out + 1] = '<BinaryString name="Tags">' .. b64(table.concat(tags, "\0")) .. "</BinaryString>"
				end
			end
			out[#out + 1] = "</Properties>"
			for _, ch in ipairs(getKids(inst)) do emit(ch, false) end
			out[#out + 1] = "</Item>"
		end

		emit(target, isService)
		out[#out + 1] = "</roblox>"
		return table.concat(out), warnings
	end

	local function safeWrite(fname, content)
		local writeFn = findFn("writefile")
		if not writeFn or type(content) ~= "string" then return false end
		if not pcall(writeFn, fname, content) then return false end
		local isFileFn = findFn("isfile")
		if isFileFn then
			local okI, exists = pcall(isFileFn, fname)
			if okI and exists == false then return false end
		end
		return true
	end

	local function trySaveNative(target, fname)
		local saveFn = findFn("saveinstance")
		if not saveFn then return false end
		local attempts = {
			function() saveFn(target, fname) end,
			function() saveFn(target, { FilePath = fname }) end,
			function() saveFn({ Object = target, FilePath = fname }) end,
			function() saveFn({ Object = target, FileName = fname }) end,
		}
		local isFileFn = findFn("isfile")
		for _, attempt in ipairs(attempts) do
			if pcall(attempt) then
				if not isFileFn then return true end
				for _, candidate in ipairs({ fname, fname .. ".rbxm", fname .. ".rbxl" }) do
					local okI, exists = pcall(isFileFn, candidate)
					if okI and exists then return true end
				end
			end
		end
		return false
	end

	local function collectAssets(target)
		local assets, seen = {}, {}
		local list = { target }
		local ok, desc = pcall(target.GetDescendants, target)
		if ok then
			for _, d in ipairs(desc) do list[#list + 1] = d end
		end
		for i, inst in ipairs(list) do
			for _, p in ipairs(AssetProps) do
				local v = safeProp(inst, p)
				if type(v) == "string" and v ~= "" then
					local key = p .. "|" .. v
					if not seen[key] then
						seen[key] = true
						assets[#assets + 1] = {
							property = p, value = v, id = string.match(v, "(%d+)"),
							class = inst.ClassName, name = inst.Name, path = safeFullName(inst),
						}
					end
				end
			end
			if i % 2500 == 0 then task.wait() end
		end
		return assets
	end

	local function runJob(fn)
		if busy then ui.toast("Another export is running", "error") return end
		busy = true
		task.spawn(function()
			local ok, err = pcall(fn)
			busy = false
			ui.setStatus(nil)
			if not ok then ui.toast("Export failed", "error") warn("[Inspector]", err) end
		end)
	end

	local function exportPortable(target)
		if not findFn("writefile") then ui.toast("writefile is not supported here", "error") return end
		ui.setStatus("Serializing " .. target.Name .. "…", 0.02)
		local xml, warnings = serializeTree(target, function(f)
			ui.setStatus("Serializing " .. target.Name .. "…", f)
		end)
		local fname = "insp_" .. sanitizeName(target.Name) .. ".rbxmx"
		ui.setStatus("Writing file…", 1)
		if not safeWrite(fname, xml) then
			fname = fname .. ".txt"
			if not safeWrite(fname, xml) then ui.toast("Couldn't write the file", "error") return end
		end
		local note = ""
		for cls, n in pairs(warnings) do note = note .. string.format("  ·  %d %s without geometry", n, cls) end
		ui.toast("Saved " .. fname .. note, note == "" and "success" or "info")
	end

	local function exportBest(target)
		runJob(function()
			local base = "insp_" .. sanitizeName(target.Name)
			ui.setStatus("Saving with executor…", 0.1)
			if trySaveNative(target, base .. ".rbxm") then
				ui.toast("Saved " .. base .. ".rbxm", "success")
				return
			end
			exportPortable(target)
		end)
	end

	local function exportScripts(target)
		runJob(function()
			local writeFn = needFn("writefile")
			if not writeFn then return end
			local scripts = {}
			if target:IsA("LuaSourceContainer") then scripts[1] = target end
			local ok, desc = pcall(target.GetDescendants, target)
			if ok then
				for _, d in ipairs(desc) do
					if d:IsA("LuaSourceContainer") then scripts[#scripts + 1] = d end
				end
			end
			if #scripts == 0 then ui.toast("No scripts found", "error") return end
			local base = "insp_" .. sanitizeName(target.Name) .. "_scripts"
			local mk = findFn("makefolder")
			local isFolder = findFn("isfolder")
			if mk and not (isFolder and isFolder(base)) then pcall(mk, base) end
			local saved = 0
			for i, s in ipairs(scripts) do
				local parts, cur = {}, s
				while cur and cur ~= target.Parent do
					table.insert(parts, 1, sanitizeName(cur.Name))
					cur = cur.Parent
				end
				local fname = base .. "/" .. table.concat(parts, ".") .. ".lua"
				if safeWrite(fname, readScriptSource(s) or "") then saved += 1 end
				ui.setStatus(string.format("Scripts %d / %d", i, #scripts), i / #scripts)
				if i % 5 == 0 then task.wait() end
			end
			ui.toast(string.format("Saved %d scripts to %s", saved, base), saved > 0 and "success" or "error")
		end)
	end

	local function exportAssets(target)
		runJob(function()
			if not needFn("writefile") then return end
			ui.setStatus("Collecting asset IDs…", 0.3)
			local assets = collectAssets(target)
			if #assets == 0 then ui.toast("No assets referenced", "error") return end
			local okE, enc = pcall(HttpService.JSONEncode, HttpService, { name = target.Name, path = safeFullName(target), assets = assets })
			local fname = "insp_" .. sanitizeName(target.Name) .. "_assets.json"
			if okE and safeWrite(fname, enc) then
				ui.toast(string.format("Saved %d assets to %s", #assets, fname), "success")
			else
				ui.toast("Couldn't write the file", "error")
			end
		end)
	end

	local function copyAssetIds(target)
		runJob(function()
			ui.setStatus("Collecting asset IDs…", 0.3)
			local assets = collectAssets(target)
			if #assets == 0 then ui.toast("No assets referenced", "error") return end
			local lines = {}
			for _, a in ipairs(assets) do lines[#lines + 1] = a.value end
			copyText(table.concat(lines, "\n"), string.format("Copied %d asset IDs", #assets))
		end)
	end

	openExportMenu = function(target)
		ui.openMenu({
			title = "Export · " .. target.Name,
			items = {
				{ section = "Studio" },
				{ icon = "box", color = Theme.Accent, title = "Export for Studio", subtitle = "Executor save, portable file as fallback", onClick = function() exportBest(target) end },
				{ icon = "file", title = "Portable file (.rbxmx)", subtitle = "Built-in serializer, opens in Studio", onClick = function() runJob(function() exportPortable(target) end) end },
				{ section = "Extract" },
				{ icon = "code", title = "Scripts (.lua)", subtitle = "One file per script in a folder", onClick = function() exportScripts(target) end },
				{ icon = "braces", title = "Asset list (.json)", subtitle = "Every referenced asset ID", onClick = function() exportAssets(target) end },
				{ icon = "copy", title = "Copy asset IDs", subtitle = "One per line", onClick = function() copyAssetIds(target) end },
			},
		})
	end

	openCopyMenu = function(inst)
		local items = {
			{ icon = "code", title = "Lua path", subtitle = luaPath(inst), onClick = function() copyText(luaPath(inst), "Lua path copied") end },
			{ icon = "link", title = "Full name", subtitle = safeFullName(inst), onClick = function() copyText(safeFullName(inst), "Full name copied") end },
			{ icon = "text", title = "Name", subtitle = inst.Name, onClick = function() copyText(inst.Name, "Name copied") end },
			{ icon = "hash", title = "Class name", subtitle = inst.ClassName, onClick = function() copyText(inst.ClassName, "Class copied") end },
		}
		if inst:IsA("LuaSourceContainer") then
			items[#items + 1] = { icon = "script", title = "Script source", subtitle = "Full source code", onClick = function() copyText(readScriptSource(inst) or "", "Source copied") end }
		end
		ui.openMenu({ title = "Copy · " .. inst.Name, items = items })
	end

	local function toggleSound(inst)
		if previewSound then
			stopAudioPreview()
			ui.toast("Sound stopped")
			refreshActions()
			return
		end
		local snd = findDesc(inst, "Sound")
		local sid = snd and tostring(safeProp(snd, "SoundId") or "") or ""
		if sid == "" then ui.toast("No SoundId found", "error") return end
		local s = Instance.new("Sound")
		s.SoundId = sid
		s.Volume = math.clamp(tonumber(safeProp(snd, "Volume")) or 0.7, 0.1, 1.5)
		s.PlaybackSpeed = tonumber(safeProp(snd, "PlaybackSpeed")) or 1
		s.Parent = SoundService
		previewSound = s
		pcall(function() s:Play() end)
		ui.toast("Playing sound", "success")
		refreshActions()
	end

	local function findAnimatorIn(root)
		if not root then return nil end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("Animator") then return d end
			end
			for _, d in ipairs(desc) do
				if d:IsA("Humanoid") or d:IsA("AnimationController") then
					local anim = d:FindFirstChildOfClass("Animator")
					if anim then return anim end
					local created
					pcall(function() created = Instance.new("Animator", d) end)
					if created then return created end
				end
			end
		end
		return nil
	end

	local function toggleAnim(inst)
		if animPlaying then
			stopAnimPreview()
			ui.toast("Animation stopped")
			refreshActions()
			return
		end
		local anim = findDesc(inst, "Animation")
		local aid = anim and tostring(safeProp(anim, "AnimationId") or "") or ""
		if aid == "" then ui.toast("No AnimationId found", "error") return end
		local animator = findAnimatorIn(inst) or (inst.Parent and findAnimatorIn(inst.Parent)) or findAnimatorIn(currentNode)
		if not animator then ui.toast("No Animator available", "error") return end
		local ok, trackObj = pcall(animator.LoadAnimation, animator, anim)
		if ok and trackObj then
			trackObj.Looped = true
			pcall(function() trackObj:Play() end)
			activeAnimTrack, animPlaying = trackObj, true
			local len = tonumber(trackObj.Length) or 0
			if len <= 0 then
				ui.toast("Started, but the animation may be owner-locked", "error")
			else
				ui.toast(string.format("Animation playing (%.2fs)", len), "success")
			end
		else
			ui.toast("Couldn't load animation", "error")
		end
		refreshActions()
	end

	local function teleportTo(inst)
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then ui.toast("Character not found", "error") return end
		local cf = inst:IsA("BasePart") and inst.CFrame or nil
		if not cf and inst:IsA("Model") then
			local okB, bCf = pcall(inst.GetBoundingBox, inst)
			if okB then cf = bCf end
		end
		if cf then
			hrp.CFrame = cf * CFrame.new(0, 4, 6)
			ui.toast("Teleported", "success")
		else
			ui.toast("This item has no position", "error")
		end
	end

	refreshActions = function()
		local inst = selectedItem
		if not inst then ui.setActions({}) return end
		local acts = {
			{ icon = "download", label = "Export", primary = true, onClick = function() openExportMenu(inst) end },
			{ icon = "copy", label = "Copy", onClick = function() openCopyMenu(inst) end },
		}
		if searchActive then
			acts[#acts + 1] = { icon = "list", label = "Reveal", onClick = function() reveal(inst) end }
		end
		if hasChildren(inst) then
			acts[#acts + 1] = { icon = "enter", label = "Focus", onClick = function() navigateTo(inst, true) end }
		end
		if inst:IsA("BasePart") or inst:IsA("Model") then
			acts[#acts + 1] = { icon = "crosshair", label = "Teleport", onClick = function() teleportTo(inst) end }
		end
		if findDesc(inst, "Sound") then
			acts[#acts + 1] = {
				icon = previewSound and "stop" or "speaker", color = previewSound and Theme.Danger or Theme.Success,
				label = previewSound and "Stop sound" or "Play sound", onClick = function() toggleSound(inst) end,
			}
		end
		if findDesc(inst, "Animation") then
			acts[#acts + 1] = {
				icon = animPlaying and "stop" or "play", color = animPlaying and Theme.Danger or Theme.Success,
				label = animPlaying and "Stop anim" or "Play anim", onClick = function() toggleAnim(inst) end,
			}
		end
		ui.setActions(acts)
	end

	local function markSelected(old, new)
		if old and rowMap[old] then rowMap[old].setSelected(false) end
		if new and rowMap[new] then rowMap[new].setSelected(true) end
	end

	local function inspectItem(inst)
		local old = selectedItem
		selectedItem = inst
		markSelected(old, inst)
		stopAudioPreview()
		stopAnimPreview()

		if not inst then
			ui.setHeader(nil)
			ui.setProps({})
			buildPreview(nil)
			clearHighlight()
			refreshActions()
			return
		end

		local icon, color = ui.iconForClass(inst)
		local okK, kids = pcall(inst.GetChildren, inst)
		local n = okK and #kids or 0
		ui.setHeader({
			name = inst.Name, icon = icon, color = color,
			sub = inst.ClassName .. "  ·  " .. n .. (n == 1 and " child" or " children"),
		})

		local rows = buildProps(inst)
		ui.setProps(rows)
		computeContents(inst, rows)

		local isScript = inst:IsA("LuaSourceContainer")
		local mode = ui.getMode()
		if isScript and mode == "view" then mode = "src" end
		if not isScript and mode == "src" then mode = "view" end
		ui.setMode(mode)

		previewDirty = true
		if mode == "view" then
			buildPreview(inst)
			previewDirty = false
		elseif mode == "src" then
			loadScriptSource(inst)
		end
		syncHint()

		applyHighlight(inst)
		refreshActions()
	end

	ui.onModeChanged = function(mode)
		if mode == "view" then
			if previewDirty then
				buildPreview(selectedItem)
				previewDirty = false
			end
			syncHint()
		elseif mode == "src" then
			if selectedItem and selectedItem:IsA("LuaSourceContainer") then
				loadScriptSource(selectedItem)
			else
				ui.setSource("-- Select a script to view its source", true)
			end
		end
	end

	local function selectItem(inst)
		inspectItem(inst)
		if ui.isCompact() then ui.showPage("details") end
	end

	local function rootIndexOf(node)
		for i, r in ipairs(roots) do
			if r.inst == node then return i end
		end
		return nil
	end

	local function buildFlat(limit)
		local out, truncated = {}, false
		local function walk(node, depth)
			local ok, kids = pcall(node.GetChildren, node)
			if not ok then return false end
			for _, ch in ipairs(kids) do
				if #out >= limit then truncated = true return true end
				out[#out + 1] = { inst = ch, depth = depth }
				if expanded[ch] then
					if walk(ch, depth + 1) then return true end
				end
			end
			return false
		end
		walk(currentNode, 0)
		return out, truncated
	end

	renderTree = function(keepScroll)
		local pos = ui.treeFrame.CanvasPosition
		ui.clearTree()
		table.clear(rowMap)
		ui.setPath(safeFullName(currentNode))

		local items, truncated = {}, false
		if searchActive then
			for i = 1, math.min(#searchResults, shownLimit) do
				local d = searchResults[i]
				items[i] = { inst = d, depth = 0, context = d.ClassName .. "  ·  " .. (d.Parent and d.Parent.Name or "") }
			end
			truncated = #searchResults > shownLimit
		else
			items, truncated = buildFlat(shownLimit)
		end

		if #items == 0 then
			ui.setEmpty(searchActive and ("No results for “" .. currentQuery .. "”") or "This branch is empty")
			return
		end
		ui.setEmpty(nil)

		for i, it in ipairs(items) do
			local ch = it.inst
			local row = ui.createRow({
				instance = ch, depth = it.depth, context = it.context, order = i,
				hasChildren = (not searchActive) and hasChildren(ch),
				expanded = expanded[ch], selected = ch == selectedItem,
			})
			rowMap[ch] = row
			row.button.Activated:Connect(function() selectItem(ch) end)
			row.chevron.Activated:Connect(function()
				expanded[ch] = not expanded[ch]
				renderTree(true)
			end)
		end

		if truncated then
			local more = ui.createRow({ name = "Show more", className = "", icon = "plus", iconColor = Theme.Accent, order = #items + 1 })
			more.nameLabel.TextColor3 = Theme.Accent
			more.button.Activated:Connect(function()
				shownLimit += MAX_ROWS
				renderTree(true)
			end)
		end

		if keepScroll then
			task.defer(function() ui.treeFrame.CanvasPosition = pos end)
		end
	end

	local function resetSearch()
		currentQuery = ""
		searchActive = false
		searchToken += 1
		if ui.searchBox.Text ~= "" then ui.searchBox.Text = "" end
	end

	navigateTo = function(node, push)
		if not node then return end
		if push and node ~= currentNode then table.insert(historyStack, currentNode) end
		currentNode = node
		shownLimit = MAX_ROWS
		resetSearch()
		ui.setActiveRoot(rootIndexOf(node))
		renderTree(false)
		ui.treeFrame.CanvasPosition = Vector2.new(0, 0)
		ui.showPage("explorer")
		refreshActions()
	end

	reveal = function(inst)
		resetSearch()
		local cur, under = inst.Parent, false
		while cur do
			if cur == currentNode then under = true break end
			cur = cur.Parent
		end
		if not under and inst.Parent then currentNode = inst.Parent end
		local p = inst.Parent
		while p and p ~= currentNode do
			expanded[p] = true
			p = p.Parent
		end
		selectedItem = inst
		local flat = buildFlat(1e9)
		for i, it in ipairs(flat) do
			if it.inst == inst then shownLimit = math.max(shownLimit, i + 30) break end
		end
		ui.setActiveRoot(rootIndexOf(currentNode))
		renderTree(false)
		task.spawn(function()
			task.wait(0.05)
			local row = rowMap[inst]
			if row then
				local y = row.button.AbsolutePosition.Y - ui.treeFrame.AbsolutePosition.Y + ui.treeFrame.CanvasPosition.Y
				ui.treeFrame.CanvasPosition = Vector2.new(0, math.max(0, y - 60))
			end
		end)
		ui.showPage("explorer")
		refreshActions()
	end

	local function runSearch(text, my)
		local q = string.lower(text)
		local ok, desc = pcall(currentNode.GetDescendants, currentNode)
		if not ok then return end
		local results = {}
		for i, d in ipairs(desc) do
			if my ~= searchToken then ui.setStatus(nil) return end
			if string.find(string.lower(d.Name), q, 1, true) or string.find(string.lower(d.ClassName), q, 1, true) then
				results[#results + 1] = d
				if #results >= MAX_RESULTS then break end
			end
			if i % 4000 == 0 then
				ui.setStatus("Searching…", i / #desc)
				task.wait()
			end
		end
		if my ~= searchToken then ui.setStatus(nil) return end
		ui.setStatus(nil)
		searchResults = results
		searchActive = true
		shownLimit = MAX_ROWS
		renderTree(false)
		refreshActions()
	end

	ui.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		local text = ui.searchBox.Text
		if text == currentQuery then return end
		currentQuery = text
		searchToken += 1
		local my = searchToken
		if text == "" then
			searchActive = false
			shownLimit = MAX_ROWS
			renderTree(false)
			refreshActions()
			return
		end
		task.delay(0.25, function()
			if my == searchToken then runSearch(text, my) end
		end)
	end)

	do
		local dragInput, lastPos
		ui.vp.InputBegan:Connect(function(input)
			if dragInput then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragInput, lastPos = input, input.Position
				autoRotate = false
			end
		end)
		ui.vp.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseWheel then
				camDistFactor = math.clamp(camDistFactor - input.Position.Z * 0.15, 0.5, 3.5)
			end
		end)
		track(UserInputService.InputChanged:Connect(function(input)
			if not dragInput then return end
			local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
			local isTouch = input.UserInputType == Enum.UserInputType.Touch and input == dragInput
			if not (isMouse or isTouch) then return end
			local d = input.Position - lastPos
			lastPos = input.Position
			camYaw -= d.X * 0.01
			camPitch = math.clamp(camPitch + d.Y * 0.008, -1.2, 1.2)
		end))
		track(UserInputService.InputEnded:Connect(function(input)
			if input == dragInput then dragInput = nil end
		end))
	end

	for i, entry in ipairs(ui.rootBtns) do
		entry.button.Activated:Connect(function()
			selectedItem = nil
			navigateTo(entry.root.inst, true)
			inspectItem(nil)
		end)
	end

	ui.buttons.back.Activated:Connect(function()
		local prev = table.remove(historyStack)
		if prev and prev.Parent then
			currentNode = prev
			shownLimit = MAX_ROWS
			resetSearch()
			ui.setActiveRoot(rootIndexOf(prev))
			renderTree(false)
		end
	end)

	ui.buttons.up.Activated:Connect(function()
		if currentNode.Parent and currentNode ~= game then
			navigateTo(currentNode.Parent, true)
		end
	end)

	ui.buttons.rot.Activated:Connect(function()
		autoRotate = not autoRotate
		ui.toast(autoRotate and "Auto-rotate on" or "Auto-rotate off")
	end)
	ui.buttons.zoomIn.Activated:Connect(function()
		if previewGuiScale then
			guiFitMode = false
			previewGuiScale.Scale = math.clamp(previewGuiScale.Scale + 0.15, 0.2, 2.0)
			return
		end
		camDistFactor = math.clamp(camDistFactor - 0.25, 0.5, 3.5)
	end)
	ui.buttons.zoomOut.Activated:Connect(function()
		if previewGuiScale then
			guiFitMode = false
			previewGuiScale.Scale = math.clamp(previewGuiScale.Scale - 0.15, 0.2, 2.0)
			return
		end
		camDistFactor = math.clamp(camDistFactor + 0.25, 0.5, 3.5)
	end)
	ui.buttons.hl.Activated:Connect(function()
		if activeHighlight then clearHighlight() else applyHighlight(selectedItem) end
	end)
	ui.buttons.fx.Activated:Connect(function()
		if previewGuiHolder then
			guiFitMode = not guiFitMode
			if guiFitMode then updateGuiScale() else previewGuiScale.Scale = 1 end
			ui.toast(guiFitMode and "GUI fit mode" or "GUI 1:1 mode")
			return
		end
		local n = pulseVfx(previewWorld or selectedItem)
		ui.toast(n > 0 and ("Pulsed " .. n .. " effects") or "No effects found", n > 0 and "success" or "error")
	end)

	ui.buttons.close.Activated:Connect(function()
		searchToken += 1
		countToken += 1
		clearPreview()
		stopAudioPreview()
		clearHighlight()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		ui.destroy()
	end)

	ui.setActiveRoot(1)
	renderTree(false)
	inspectItem(nil)
end
