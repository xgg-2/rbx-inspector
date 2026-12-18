local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

return function(buildUi)
	local roots = {
		{ label = "Workspace",  className = "Workspace",         inst = Workspace },
		{ label = "Replicated", className = "ReplicatedStorage", inst = ReplicatedStorage },
		{ label = "Lighting",   className = "Lighting",          inst = Lighting },
		{ label = "PlayerGui",  className = "StarterGui",        inst = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer },
	}

	local ui = buildUi({ roots = roots })
	if not ui then return end

	local MAX_ROWS = 250

	local currentNode = Workspace
	local currentQuery = ""
	local selectedItem = nil
	local historyStack = {}
	local rowMap = {}
	local shownLimit = MAX_ROWS
	local previewWorld = nil
	local previewClone = nil
	local previewGuiHolder = nil
	local previewCamConn = nil
	local activeHighlight = nil
	local autoRotate = true
	local camYaw = 0.65
	local camPitch = 0.35
	local camDistFactor = 1.35

	local previewSound = nil
	local activeAnimTrack = nil
	local animPlaying = false
	local currentSourceText = ""

	local conns = {}
	local function track(c) conns[#conns + 1] = c return c end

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
			if ok and type(fe) == "table" and type(fe[name]) == "function" then
				return fe[name]
			end
		end
		return nil
	end

	local function needFn(name)
		local fn = findFn(name)
		if not fn then
			ui.toast(name .. " not supported", "error")
			return nil
		end
		return fn
	end

	local function getHttpFn()
		for _, k in ipairs({ "request", "http_request" }) do
			local fn = findFn(k)
			if fn then return fn end
		end
		local env = getEnvTable()
		local syn = (env and env.syn) or rawget(_G, "syn")
		if type(syn) == "table" and type(syn.request) == "function" then
			return syn.request
		end
		return nil
	end

	local function safeFullName(inst)
		local ok, n = pcall(function() return inst:GetFullName() end)
		return ok and n or tostring(inst and inst.Name or "nil")
	end

	local function safeProp(inst, prop)
		local ok, v = pcall(function() return inst[prop] end)
		return ok and v or nil
	end

	local function sanitizeName(name)
		local s = tostring(name or "item")
		s = string.gsub(s, "[^%w_%-]", "_")
		return s ~= "" and s or "item"
	end

	local function xmlEscape(s)
		s = tostring(s or "")
		s = string.gsub(s, "&", "&amp;")
		s = string.gsub(s, "<", "&lt;")
		s = string.gsub(s, ">", "&gt;")
		s = string.gsub(s, '"', "&quot;")
		s = string.gsub(s, "'", "&apos;")
		return s
	end

	local function hasChildren(inst)
		local ok, res = pcall(function() return #inst:GetChildren() > 0 end)
		return ok and res
	end

	local function extractAssetId(raw)
		return string.match(tostring(raw or ""), "(%d+)")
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
				h.FillColor = Color3.fromRGB(86, 156, 255)
				h.OutlineColor = Color3.fromRGB(245, 200, 85)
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

	local function clearGuiPreview()
		if previewGuiHolder then
			pcall(function() previewGuiHolder:Destroy() end)
			previewGuiHolder = nil
		end
	end

	local function clearPreview()
		if previewCamConn then
			pcall(function() previewCamConn:Disconnect() end)
			previewCamConn = nil
		end
		if previewClone then
			pcall(function() previewClone:Destroy() end)
			previewClone = nil
		end
		if previewWorld then
			pcall(function() previewWorld:Destroy() end)
			previewWorld = nil
		end
		clearGuiPreview()
		stopAnimPreview()
	end

	local function setRightTab(tab)
		ui.setMode(tab == "SRC" and "src" or "view")
		if tab ~= "SRC" then
			local hasVisual = (previewClone ~= nil) or (previewGuiHolder ~= nil)
			ui.previewHint.Visible = not hasVisual
		end
	end

	local function pulseVfx(root)
		if not root then return 0 end
		local count = 0
		local ok, desc = pcall(function() return root:GetDescendants() end)
		if not ok or type(desc) ~= "table" then return 0 end
		for _, d in ipairs(desc) do
			if d:IsA("ParticleEmitter") then
				count += 1
				pcall(function()
					d.Enabled = true
					local rate = tonumber(d.Rate) or 20
					d:Emit(math.clamp(rate, 12, 60))
				end)
			elseif d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") then
				count += 1
				pcall(function() d.Enabled = true end)
			elseif d:IsA("Beam") then
				count += 1
				pcall(function() d.Enabled = true end)
			end
		end
		return count
	end

	local function findAnimatorIn(root)
		if not root then return nil end
		local ok, desc = pcall(function() return root:GetDescendants() end)
		if ok and type(desc) == "table" then
			for _, d in ipairs(desc) do
				if d:IsA("Animator") then return d end
			end
			for _, d in ipairs(desc) do
				if d:IsA("Humanoid") or d:IsA("AnimationController") then
					local anim = d:FindFirstChildOfClass("Animator")
					if anim then return anim end
					local created = nil
					pcall(function() created = Instance.new("Animator", d) end)
					if created then return created end
				end
			end
		end
		return nil
	end

	local function readScriptSource(inst)
		if not inst or not inst:IsA("LuaSourceContainer") then return nil end
		local okS, src = pcall(function() return inst.Source end)
		if okS and type(src) == "string" and src ~= "" then return src end
		local dec = findFn("decompile")
		if dec then
			local okD, res = pcall(dec, inst)
			if okD and type(res) == "string" and res ~= "" then return res end
		end
		return "-- Source unavailable on client"
	end

	local function buildGuiPreview(inst)
		clearGuiPreview()
		local parentCard = ui.vp.Parent
		if not parentCard then return false end

		local holder = Instance.new("Frame")
		holder.Name = "GuiPreviewHolder"
		holder.Size = UDim2.fromScale(1, 1)
		holder.BackgroundColor3 = Color3.fromRGB(16, 19, 27)
		holder.BorderSizePixel = 0
		holder.ZIndex = 4
		holder.ClipsDescendants = true
		holder.Parent = parentCard
		previewGuiHolder = holder

		local okC, cloned = pcall(function() return inst:Clone() end)
		if not okC or not cloned then
			holder:Destroy()
			previewGuiHolder = nil
			return false
		end

		if cloned:IsA("LayerCollector") then
			for _, ch in ipairs(cloned:GetChildren()) do
				if ch:IsA("GuiObject") then
					ch.Parent = holder
				end
			end
			cloned:Destroy()
		elseif cloned:IsA("GuiObject") then
			cloned.Parent = holder
		else
			holder:Destroy()
			previewGuiHolder = nil
			return false
		end

		for _, d in ipairs(holder:GetDescendants()) do
			if d:IsA("LocalScript") or d:IsA("Script") then
				pcall(function() d:Destroy() end)
			end
		end

		ui.previewHint.Visible = false
		return true
	end

	local function buildPreview(inst)
		clearPreview()
		for _, ch in ipairs(ui.vp:GetChildren()) do
			if not ch:IsA("Camera") then ch:Destroy() end
		end
		if not inst then
			ui.previewHint.Text = "👆  Select an item to preview"
			ui.previewHint.Visible = true
			return
		end

		if inst:IsA("GuiObject") or inst:IsA("LayerCollector") then
			if buildGuiPreview(inst) then
				return
			end
		end

		local ok, clone = pcall(function() return inst:Clone() end)
		if not ok or not clone then
			ui.previewHint.Text = "🚫  No preview for this item"
			ui.previewHint.Visible = true
			return
		end

		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("Script") or d:IsA("LocalScript") then
				pcall(function() d:Destroy() end)
			end
		end

		local world = Instance.new("WorldModel")
		world.Parent = ui.vp
		previewWorld = world

		local targetToMount = clone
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
			targetToMount = anchor
		else
			clone.Parent = world
		end

		for _, d in ipairs(targetToMount:GetDescendants()) do
			if d:IsA("BasePart") then
				pcall(function()
					d.Anchored = true
					d.CanCollide = false
				end)
			end
		end
		if targetToMount:IsA("BasePart") then
			pcall(function()
				targetToMount.Anchored = true
				targetToMount.CanCollide = false
			end)
		end

		previewClone = targetToMount
		ui.previewHint.Visible = false
		pulseVfx(world)

		local cf, size = CFrame.new(), Vector3.new(4, 4, 4)
		if targetToMount:IsA("Model") then
			local okB, bCf, bSize = pcall(function() return targetToMount:GetBoundingBox() end)
			if okB and bSize.Magnitude > 0.01 then cf, size = bCf, bSize end
		elseif targetToMount:IsA("BasePart") then
			cf, size = targetToMount.CFrame, targetToMount.Size
		end

		local baseRadius = math.max(size.Magnitude * 0.72, 3.0)
		local fxAcc = 0
		previewCamConn = RunService.RenderStepped:Connect(function(dt)
			if not ui.vp.Parent or not previewWorld or not ui.vp.Visible then return end
			if autoRotate then camYaw += dt * 0.65 end
			fxAcc += dt
			if fxAcc >= 1.1 then
				fxAcc = 0
				pulseVfx(previewWorld)
			end
			local r = baseRadius * camDistFactor
			local pos = cf.Position + Vector3.new(
				math.cos(camYaw) * math.cos(camPitch) * r,
				math.sin(camPitch) * r,
				math.sin(camYaw) * math.cos(camPitch) * r
			)
			ui.vpCam.CFrame = CFrame.lookAt(pos, cf.Position)
		end)
	end

	local function loadScriptSource(inst)
		local src = readScriptSource(inst)
		if not src then
			currentSourceText = ""
			ui.srcLabel.Text = ""
			return false
		end
		currentSourceText = src
		ui.srcLabel.Text = src
		ui.srcScroll.CanvasPosition = Vector2.new(0, 0)
		setRightTab("SRC")
		return true
	end

	local function markSelected(old, new)
		if old and rowMap[old] then rowMap[old].setSelected(false) end
		if new and rowMap[new] then rowMap[new].setSelected(true) end
	end

	local function inspectItem(inst)
		local old = selectedItem
		selectedItem = inst
		markSelected(old, inst)

		if not inst then
			ui.metaBox.Text = "No selection"
			clearPreview()
			clearHighlight()
			buildPreview(nil)
			return
		end

		local meshes, parts, scripts, sounds, anims, vfx = 0, 0, 0, 0, 0, 0
		local okD, desc = pcall(function() return inst:GetDescendants() end)
		if okD and type(desc) == "table" then
			for _, d in ipairs(desc) do
				if d:IsA("MeshPart") or d:IsA("SpecialMesh") then meshes += 1 end
				if d:IsA("BasePart") then parts += 1 end
				if d:IsA("LuaSourceContainer") then scripts += 1 end
				if d:IsA("Sound") then sounds += 1 end
				if d:IsA("Animation") then anims += 1 end
				if d:IsA("ParticleEmitter") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or d:IsA("Beam") then vfx += 1 end
			end
		end
		local asset = tostring(safeProp(inst, "SoundId") or safeProp(inst, "AnimationId") or safeProp(inst, "MeshId") or safeProp(inst, "TextureId") or "")
		local lines = {
			"Name: " .. tostring(inst.Name) .. " | Class: " .. tostring(inst.ClassName),
			string.format("P:%d · M:%d · S:%d · SND:%d · ANM:%d · VFX:%d", parts, meshes, scripts, sounds, anims, vfx),
		}
		if asset ~= "" then table.insert(lines, "Asset: " .. asset) end
		ui.metaBox.Text = table.concat(lines, "\n")

		if inst:IsA("LuaSourceContainer") then
			clearPreview()
			loadScriptSource(inst)
		else
			setRightTab("VP")
			buildPreview(inst)
		end
		applyHighlight(inst)
	end

	local function trySaveRbxm(target, fname)
		local saveFn = findFn("saveinstance")
		if not saveFn then return false end
		if pcall(saveFn, target, fname) then return true end
		if pcall(saveFn, target, { FilePath = fname }) then return true end
		if pcall(saveFn, target, { Mode = "optimized", FilePath = fname }) then return true end
		return false
	end

	local function buildRbxmx(root)
		local referentCounter = 0
		local function nextRef()
			referentCounter += 1
			return "RBX" .. tostring(referentCounter)
		end

		local function serializeItem(inst)
			local ref = nextRef()
			local cls = inst.ClassName
			local name = xmlEscape(inst.Name)
			local props = {
				string.format('<string name="Name">%s</string>', name),
			}

			if inst:IsA("MeshPart") then
				local meshId = tostring(safeProp(inst, "MeshId") or "")
				local texId = tostring(safeProp(inst, "TextureID") or safeProp(inst, "TextureId") or "")
				if meshId ~= "" then table.insert(props, string.format('<Content name="MeshId"><url>%s</url></Content>', xmlEscape(meshId))) end
				if texId ~= "" then table.insert(props, string.format('<Content name="TextureID"><url>%s</url></Content>', xmlEscape(texId))) end
			elseif inst:IsA("SpecialMesh") then
				local meshId = tostring(safeProp(inst, "MeshId") or "")
				local texId = tostring(safeProp(inst, "TextureId") or "")
				if meshId ~= "" then table.insert(props, string.format('<Content name="MeshId"><url>%s</url></Content>', xmlEscape(meshId))) end
				if texId ~= "" then table.insert(props, string.format('<Content name="TextureId"><url>%s</url></Content>', xmlEscape(texId))) end
			elseif inst:IsA("Sound") then
				local sid = tostring(safeProp(inst, "SoundId") or "")
				if sid ~= "" then table.insert(props, string.format('<Content name="SoundId"><url>%s</url></Content>', xmlEscape(sid))) end
			elseif inst:IsA("Animation") then
				local aid = tostring(safeProp(inst, "AnimationId") or "")
				if aid ~= "" then table.insert(props, string.format('<Content name="AnimationId"><url>%s</url></Content>', xmlEscape(aid))) end
			elseif inst:IsA("ParticleEmitter") then
				local tex = tostring(safeProp(inst, "Texture") or "")
				local rate = tonumber(safeProp(inst, "Rate")) or 20
				if tex ~= "" then table.insert(props, string.format('<Content name="Texture"><url>%s</url></Content>', xmlEscape(tex))) end
				table.insert(props, string.format('<float name="Rate">%s</float>', tostring(rate)))
			end

			local kidsXml = {}
			local okK, kids = pcall(function() return inst:GetChildren() end)
			if okK and type(kids) == "table" then
				for _, ch in ipairs(kids) do
					table.insert(kidsXml, serializeItem(ch))
				end
			end

			return string.format(
				'<Item class="%s" referent="%s"><Properties>%s</Properties>%s</Item>',
				xmlEscape(cls),
				ref,
				table.concat(props),
				table.concat(kidsXml)
			)
		end

		return '<?xml version="1.0" encoding="utf-8"?><roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" version="4">'
			.. serializeItem(root)
			.. "</roblox>"
	end

	local rebuildTree

	local function navigateTo(node, pushHistory)
		if pushHistory then table.insert(historyStack, currentNode) end
		currentNode = node
		shownLimit = MAX_ROWS
		rebuildTree()
		ui.treeFrame.CanvasPosition = Vector2.new(0, 0)
	end

	rebuildTree = function()
		ui.clearTree()
		table.clear(rowMap)
		ui.setPath(safeFullName(currentNode))

		local ok, children = pcall(function() return currentNode:GetChildren() end)
		if not ok or type(children) ~= "table" then
			ui.setEmpty("Can't read this item")
			return
		end

		local q = string.lower(currentQuery)
		local matches = {}
		for _, ch in ipairs(children) do
			if q == "" or string.find(string.lower(ch.Name), q, 1, true) or string.find(string.lower(ch.ClassName), q, 1, true) then
				matches[#matches + 1] = ch
			end
		end

		if #matches == 0 then
			ui.setEmpty(q ~= "" and ("No results for “" .. currentQuery .. "”") or "Empty")
			return
		end
		ui.setEmpty(nil)

		local limit = math.min(#matches, shownLimit)
		for i = 1, limit do
			local ch = matches[i]
			local row = ui.createRow({
				instance = ch,
				hasChildren = hasChildren(ch),
				selected = (ch == selectedItem),
				order = i,
			})
			rowMap[ch] = row
			row.button.Activated:Connect(function()
				inspectItem(ch)
				if ui.isCompact() then ui.showPage("details") end
			end)
			row.chevron.Activated:Connect(function()
				if hasChildren(ch) then navigateTo(ch, true) end
			end)
		end

		if #matches > limit then
			local more = ui.createRow({
				name = ("Show more… (%d left)"):format(#matches - limit),
				className = "", order = limit + 1,
			})
			more.icon.Text = "➕"
			more.nameLabel.TextColor3 = ui.theme.Accent
			more.button.Activated:Connect(function()
				local pos = ui.treeFrame.CanvasPosition
				shownLimit += MAX_ROWS
				rebuildTree()
				task.defer(function() ui.treeFrame.CanvasPosition = pos end)
			end)
		end
	end

	do
		local dragInput, lastPos = nil, nil
		ui.vp.InputBegan:Connect(function(input)
			if dragInput then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragInput = input
				autoRotate = false
				lastPos = input.Position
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
			ui.setActiveRoot(i)
			ui.showPage("explorer")
			navigateTo(entry.root.inst, true)
		end)
	end
	ui.setActiveRoot(1)

	ui.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		currentQuery = ui.searchBox.Text
		shownLimit = MAX_ROWS
		rebuildTree()
	end)

	ui.buttons.back.Activated:Connect(function()
		local prev = table.remove(historyStack)
		if prev and prev.Parent then
			currentNode = prev
			shownLimit = MAX_ROWS
			rebuildTree()
		end
	end)

	ui.buttons.up.Activated:Connect(function()
		if currentNode.Parent and currentNode ~= game then
			navigateTo(currentNode.Parent, true)
		end
	end)

	ui.buttons.srcTab.Activated:Connect(function()
		if selectedItem and selectedItem:IsA("LuaSourceContainer") then
			loadScriptSource(selectedItem)
		else
			setRightTab("SRC")
		end
	end)
	ui.buttons.vpTab.Activated:Connect(function() setRightTab("VP") end)

	ui.buttons.fx.Activated:Connect(function()
		local n = pulseVfx(previewWorld or selectedItem)
		ui.toast(n > 0 and ("Pulsed " .. tostring(n) .. " VFX") or "No VFX found", n > 0 and "success" or "error")
	end)

	ui.buttons.copySrc.Activated:Connect(function()
		ui.setModalOpen(false)
		if currentSourceText == "" then ui.toast("No source loaded", "error") return end
		local fn = needFn("setclipboard")
		if fn then
			pcall(fn, currentSourceText)
			ui.toast("Source copied", "success")
		end
	end)

	ui.buttons.rot.Activated:Connect(function()
		autoRotate = not autoRotate
		ui.toast(autoRotate and "Auto-rotate on" or "Auto-rotate off")
	end)
	ui.buttons.zoomIn.Activated:Connect(function() camDistFactor = math.clamp(camDistFactor - 0.25, 0.5, 3.5) end)
	ui.buttons.zoomOut.Activated:Connect(function() camDistFactor = math.clamp(camDistFactor + 0.25, 0.5, 3.5) end)
	ui.buttons.hl.Activated:Connect(function()
		if activeHighlight then clearHighlight() else applyHighlight(selectedItem) end
	end)

	ui.buttons.sndPlay.Activated:Connect(function()
		ui.setModalOpen(false)
		stopAudioPreview()
		local inst = selectedItem or currentNode
		local targetSound = inst and inst:IsA("Sound") and inst or nil
		if not targetSound and inst then
			for _, d in ipairs(inst:GetDescendants()) do
				if d:IsA("Sound") then targetSound = d break end
			end
		end
		local sid = targetSound and tostring(safeProp(targetSound, "SoundId") or "") or ""
		if sid == "" then ui.toast("No SoundId found", "error") return end
		local s = Instance.new("Sound")
		s.SoundId = sid
		s.Volume = math.clamp(tonumber(safeProp(targetSound, "Volume")) or 0.7, 0.1, 1.5)
		s.PlaybackSpeed = tonumber(safeProp(targetSound, "PlaybackSpeed")) or 1
		s.Parent = SoundService
		previewSound = s
		pcall(function() s:Play() end)
		ui.toast("Playing sound", "success")
	end)

	ui.buttons.sndStop.Activated:Connect(function()
		ui.setModalOpen(false)
		stopAudioPreview()
		ui.toast("Sound stopped")
	end)

	ui.buttons.anim.Activated:Connect(function()
		ui.setModalOpen(false)
		if animPlaying then stopAnimPreview() ui.toast("Animation stopped") return end
		local inst = selectedItem or currentNode
		local targetAnim = inst and inst:IsA("Animation") and inst or nil
		if not targetAnim and inst then
			for _, d in ipairs(inst:GetDescendants()) do
				if d:IsA("Animation") then targetAnim = d break end
			end
		end
		local aid = targetAnim and tostring(safeProp(targetAnim, "AnimationId") or "") or ""
		if aid == "" then ui.toast("No AnimationId found", "error") return end
		local animator = findAnimatorIn(inst) or (inst and inst.Parent and findAnimatorIn(inst.Parent)) or findAnimatorIn(currentNode)
		if not animator then ui.toast("No Animator on body (client/owner lock)", "error") return end
		local ok, track_ = pcall(function() return animator:LoadAnimation(targetAnim) end)
		if ok and track_ then
			track_.Looped = true
			pcall(function() track_:Play() end)
			activeAnimTrack = track_
			animPlaying = true
			local len = tonumber(track_.Length) or 0
			if len <= 0 then
				ui.toast("Anim started (may be owner-locked)", "error")
			else
				ui.toast(string.format("Anim playing (%.2fs)", len), "success")
			end
		else
			ui.toast("Couldn't load animation", "error")
		end
	end)

	ui.buttons.download.Activated:Connect(function()
		ui.setModalOpen(false)
		local target = selectedItem or currentNode
		local writeFn = needFn("writefile")
		if not target or not writeFn then return end

		local rawAsset = tostring(safeProp(target, "SoundId") or safeProp(target, "AnimationId") or safeProp(target, "MeshId") or safeProp(target, "TextureId") or "")
		local assetId = extractAssetId(rawAsset)
		local saved = {}

		if target:IsA("Sound") and assetId then
			local httpFn = getHttpFn()
			if httpFn then
				local okR, resp = pcall(httpFn, { Url = "https://assetdelivery.roblox.com/v1/asset/?id=" .. assetId, Method = "GET" })
				if okR and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 64 then
					local fname = "snd_" .. sanitizeName(target.Name) .. "_" .. assetId .. ".ogg"
					if pcall(writeFn, fname, resp.Body) then
						table.insert(saved, fname)
					end
				end
			end
		end

		local rbxmName = "asset_" .. sanitizeName(target.Name) .. ".rbxm"
		if trySaveRbxm(target, rbxmName) then
			table.insert(saved, rbxmName)
		else
			local xmlName = "asset_" .. sanitizeName(target.Name) .. ".rbxmx"
			if pcall(writeFn, xmlName, buildRbxmx(target)) then
				table.insert(saved, xmlName)
			end
		end

		local vfxList = {}
		for _, d in ipairs(target:GetDescendants()) do
			if d:IsA("ParticleEmitter") then
				table.insert(vfxList, {
					name = d.Name,
					texture = tostring(safeProp(d, "Texture") or ""),
					rate = tonumber(safeProp(d, "Rate")) or 0,
				})
			end
		end

		local meta = {
			name = target.Name,
			class = target.ClassName,
			path = safeFullName(target),
			asset = rawAsset,
			assetId = assetId,
			vfx = vfxList,
		}
		local okE, enc = pcall(function() return HttpService:JSONEncode(meta) end)
		if okE then
			local jsonName = "meta_" .. sanitizeName(target.Name) .. ".json"
			if pcall(writeFn, jsonName, enc) then
				table.insert(saved, jsonName)
			end
		end

		ui.toast(#saved > 0 and ("Saved: " .. table.concat(saved, ", ")) or "Download failed", #saved > 0 and "success" or "error")
	end)

	ui.buttons.copyPath.Activated:Connect(function()
		ui.setModalOpen(false)
		local target = selectedItem or currentNode
		local fn = target and needFn("setclipboard")
		if fn then
			pcall(fn, safeFullName(target))
			ui.toast("Path copied", "success")
		end
	end)

	ui.buttons.json.Activated:Connect(function()
		ui.setModalOpen(false)
		local target = selectedItem or currentNode
		local fn = target and needFn("writefile")
		if not fn then return end
		local items = {}
		for _, d in ipairs(target:GetDescendants()) do
			if d:IsA("MeshPart") or d:IsA("SpecialMesh") or d:IsA("Sound") or d:IsA("Animation") or d:IsA("ParticleEmitter") or d:IsA("Fire") or d:IsA("Smoke") then
				table.insert(items, {
					class = d.ClassName,
					path = safeFullName(d),
					meshId = tostring(safeProp(d, "MeshId") or ""),
					textureId = tostring(safeProp(d, "TextureId") or safeProp(d, "Texture") or ""),
					soundId = tostring(safeProp(d, "SoundId") or ""),
					animationId = tostring(safeProp(d, "AnimationId") or ""),
				})
			end
		end
		local okE, enc = pcall(function() return HttpService:JSONEncode(items) end)
		if okE then
			local fname = "insp_" .. sanitizeName(target.Name) .. ".json"
			pcall(fn, fname, enc)
			ui.toast("Saved " .. fname, "success")
		else
			ui.toast("JSON encode failed", "error")
		end
	end)

	ui.buttons.rbxm.Activated:Connect(function()
		ui.setModalOpen(false)
		local target = selectedItem or currentNode
		local writeFn = needFn("writefile")
		if not target then return end
		local rbxmName = "insp_" .. sanitizeName(target.Name) .. ".rbxm"
		if trySaveRbxm(target, rbxmName) then
			ui.toast("Saved " .. rbxmName, "success")
			return
		end
		if writeFn then
			local xmlName = "insp_" .. sanitizeName(target.Name) .. ".rbxmx"
			if pcall(writeFn, xmlName, buildRbxmx(target)) then
				ui.toast("Saved XML " .. xmlName, "success")
				return
			end
		end
		ui.toast("saveinstance not supported", "error")
	end)

	ui.buttons.tp.Activated:Connect(function()
		ui.setModalOpen(false)
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not selectedItem then ui.toast("Select an item first", "error") return end
		if not hrp then ui.toast("Character not found", "error") return end
		local cf = selectedItem:IsA("BasePart") and selectedItem.CFrame or nil
		if not cf and selectedItem:IsA("Model") then
			local okB, bCf = pcall(function() return selectedItem:GetBoundingBox() end)
			if okB then cf = bCf end
		end
		if cf then
			hrp.CFrame = cf * CFrame.new(0, 4, 6)
			ui.toast("Teleported", "success")
		else
			ui.toast("Item has no position", "error")
		end
	end)

	ui.buttons.enter.Activated:Connect(function()
		ui.setModalOpen(false)
		if selectedItem and hasChildren(selectedItem) then
			navigateTo(selectedItem, true)
			ui.showPage("explorer")
		else
			ui.toast("Nothing inside", "error")
		end
	end)

	ui.buttons.close.Activated:Connect(function()
		clearPreview()
		stopAudioPreview()
		clearHighlight()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		ui.destroy()
	end)

	rebuildTree()
end
