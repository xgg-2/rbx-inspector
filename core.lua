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
		{ label = "WS", inst = Workspace },
		{ label = "RS", inst = ReplicatedStorage },
		{ label = "LG", inst = Lighting },
		{ label = "PG", inst = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer },
	}

	local ui = buildUi({ roots = roots })
	if not ui then return end

	local currentNode = Workspace
	local currentQuery = ""
	local selectedItem = nil
	local historyStack = {}
	local previewClone = nil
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
				h.FillColor = Color3.fromRGB(95, 215, 250)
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

	local function clearPreview()
		if previewCamConn then
			pcall(function() previewCamConn:Disconnect() end)
			previewCamConn = nil
		end
		if previewClone then
			pcall(function() previewClone:Destroy() end)
			previewClone = nil
		end
		stopAnimPreview()
	end

	local function setRightTab(tab)
		ui.vp.Visible = (tab == "VP")
		ui.srcScroll.Visible = (tab == "SRC")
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
		local dec = rawget(_G, "decompile") or (type(decompile) == "function" and decompile or nil)
		if type(dec) == "function" then
			local okD, res = pcall(dec, inst)
			if okD and type(res) == "string" and res ~= "" then return res end
		end
		return "-- Source unavailable on client"
	end

	local function buildPreview(inst)
		clearPreview()
		for _, ch in ipairs(ui.vp:GetChildren()) do
			if not ch:IsA("Camera") and ch ~= ui.vpBar then ch:Destroy() end
		end
		if not inst then return end

		local ok, clone = pcall(function() return inst:Clone() end)
		if not ok or not clone then return end
		previewClone = clone
		clone.Parent = ui.vp

		local cf, size
		if clone:IsA("Model") then
			local okB, bCf, bSize = pcall(function() return clone:GetBoundingBox() end)
			if okB then cf, size = bCf, bSize end
		elseif clone:IsA("BasePart") then
			cf, size = clone.CFrame, clone.Size
		end

		if cf and size then
			local baseRadius = math.max(size.Magnitude * 0.65, 2.5)
			previewCamConn = RunService.RenderStepped:Connect(function(dt)
				if not ui.vp.Parent or not previewClone then return end
				if autoRotate then camYaw += dt * 0.75 end
				local r = baseRadius * camDistFactor
				local pos = cf.Position + Vector3.new(
					math.cos(camYaw) * math.cos(camPitch) * r,
					math.sin(camPitch) * r,
					math.sin(camYaw) * math.cos(camPitch) * r
				)
				ui.vpCam.CFrame = CFrame.lookAt(pos, cf.Position)
			end)
		end
	end

	local function loadScriptSource(inst)
		local src = readScriptSource(inst)
		if not src then
			currentSourceText = ""
			ui.srcLabel.Text = ""
			ui.srcScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
			return false
		end
		currentSourceText = src
		ui.srcLabel.Text = src
		local b = ui.srcLabel.TextBounds
		local w = math.max(b.X + 24, ui.srcScroll.AbsoluteSize.X)
		local h = math.max(b.Y + 16, ui.srcScroll.AbsoluteSize.Y)
		ui.srcLabel.Size = UDim2.new(0, w, 0, h)
		ui.srcScroll.CanvasSize = UDim2.new(0, w, 0, h)
		ui.srcScroll.CanvasPosition = Vector2.new(0, 0)
		setRightTab("SRC")
		return true
	end

	local function inspectItem(inst)
		selectedItem = inst
		if not inst then
			ui.metaBox.Text = "No selection"
			clearPreview()
			clearHighlight()
			return
		end
		local meshes, parts, scripts, sounds, anims = 0, 0, 0, 0, 0
		local okD, desc = pcall(function() return inst:GetDescendants() end)
		if okD and type(desc) == "table" then
			for _, d in ipairs(desc) do
				if d:IsA("MeshPart") or d:IsA("SpecialMesh") then meshes += 1 end
				if d:IsA("BasePart") then parts += 1 end
				if d:IsA("LuaSourceContainer") then scripts += 1 end
				if d:IsA("Sound") then sounds += 1 end
				if d:IsA("Animation") then anims += 1 end
			end
		end
		local asset = tostring(safeProp(inst, "SoundId") or safeProp(inst, "AnimationId") or safeProp(inst, "MeshId") or safeProp(inst, "TextureId") or "")
		local lines = {
			"Name: " .. tostring(inst.Name) .. " | Class: " .. tostring(inst.ClassName),
			string.format("P:%d M:%d S:%d SND:%d ANM:%d", parts, meshes, scripts, sounds, anims),
		}
		if asset ~= "" then table.insert(lines, "Asset: " .. asset) end
		ui.metaBox.Text = table.concat(lines, "\n")

		if inst:IsA("LuaSourceContainer") then
			loadScriptSource(inst)
		else
			setRightTab("VP")
			buildPreview(inst)
		end
		applyHighlight(inst)
	end

	local function rebuildTree()
		for _, ch in ipairs(ui.treeFrame:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		ui.pathLbl.Text = safeFullName(currentNode)

		local ok, children = pcall(function() return currentNode:GetChildren() end)
		if not ok or type(children) ~= "table" then return end

		local q = string.lower(currentQuery)
		local shown = 0
		for _, ch in ipairs(children) do
			local match = (q == "") or string.find(string.lower(ch.Name), q, 1, true) or string.find(string.lower(ch.ClassName), q, 1, true)
			if match then
				shown += 1
				local btn = Instance.new("TextButton")
				btn.Size = UDim2.new(1, -6, 0, 26)
				btn.BackgroundColor3 = (ch == selectedItem) and Color3.fromRGB(36, 48, 64) or Color3.fromRGB(24, 27, 36)
				btn.Font = Enum.Font.GothamBold
				btn.Text = "[" .. ch.ClassName .. "] " .. ch.Name
				btn.TextColor3 = Color3.fromRGB(235, 240, 248)
				btn.TextSize = 9.5
				btn.TextXAlignment = Enum.TextXAlignment.Left
				btn.TextTruncate = Enum.TextTruncate.AtEnd
				btn.Parent = ui.treeFrame
				Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
				btn.MouseButton1Click:Connect(function()
					inspectItem(ch)
					rebuildTree()
				end)
			end
		end
		ui.treeFrame.CanvasSize = UDim2.new(0, 0, 0, shown * 29)
	end

	do
		local activeVpInput = nil
		local lastPos
		ui.vp.InputBegan:Connect(function(input)
			if activeVpInput then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				activeVpInput = input
				autoRotate = false
				lastPos = input.Position
			end
		end)
		ui.vp.InputChanged:Connect(function(input)
			if input == activeVpInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local d = input.Position - lastPos
				lastPos = input.Position
				camYaw -= d.X * 0.01
				camPitch = math.clamp(camPitch + d.Y * 0.008, -1.2, 1.2)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input == activeVpInput then activeVpInput = nil end
		end)
	end

	for _, entry in ipairs(ui.rootBtns) do
		entry.button.MouseButton1Click:Connect(function()
			table.insert(historyStack, currentNode)
			currentNode = entry.root.inst
			selectedItem = nil
			rebuildTree()
		end)
	end

	ui.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		currentQuery = ui.searchBox.Text
		rebuildTree()
	end)

	ui.buttons.back.MouseButton1Click:Connect(function()
		local prev = table.remove(historyStack)
		if prev and prev.Parent then
			currentNode = prev
			rebuildTree()
		end
	end)

	ui.buttons.up.MouseButton1Click:Connect(function()
		if currentNode.Parent and currentNode ~= game then
			table.insert(historyStack, currentNode)
			currentNode = currentNode.Parent
			rebuildTree()
		end
	end)

	ui.buttons.vpTab.MouseButton1Click:Connect(function() setRightTab("VP") end)
	ui.buttons.srcTab.MouseButton1Click:Connect(function()
		if selectedItem and selectedItem:IsA("LuaSourceContainer") then
			loadScriptSource(selectedItem)
		else
			setRightTab("SRC")
		end
	end)

	ui.buttons.copySrc.MouseButton1Click:Connect(function()
		if currentSourceText ~= "" and type(setclipboard) == "function" then
			pcall(function() setclipboard(currentSourceText) end)
			ui.metaBox.Text = "Copied script source"
		end
	end)

	ui.buttons.rot.MouseButton1Click:Connect(function() autoRotate = not autoRotate end)
	ui.buttons.zoomIn.MouseButton1Click:Connect(function() camDistFactor = math.clamp(camDistFactor - 0.25, 0.5, 3.5) end)
	ui.buttons.zoomOut.MouseButton1Click:Connect(function() camDistFactor = math.clamp(camDistFactor + 0.25, 0.5, 3.5) end)
	ui.buttons.hl.MouseButton1Click:Connect(function()
		if activeHighlight then clearHighlight() else applyHighlight(selectedItem) end
	end)

	ui.buttons.sndPlay.MouseButton1Click:Connect(function()
		stopAudioPreview()
		local inst = selectedItem or currentNode
		local targetSound = inst and inst:IsA("Sound") and inst or nil
		if not targetSound and inst then
			for _, d in ipairs(inst:GetDescendants()) do
				if d:IsA("Sound") then targetSound = d break end
			end
		end
		local sid = targetSound and tostring(safeProp(targetSound, "SoundId") or "") or ""
		if sid == "" then ui.metaBox.Text = "No SoundId" return end
		local s = Instance.new("Sound")
		s.SoundId = sid
		s.Volume = math.clamp(tonumber(safeProp(targetSound, "Volume")) or 0.7, 0.1, 1.5)
		s.PlaybackSpeed = tonumber(safeProp(targetSound, "PlaybackSpeed")) or 1
		s.Parent = SoundService
		previewSound = s
		pcall(function() s:Play() end)
		ui.metaBox.Text = "Playing Sound:\n" .. sid
	end)

	ui.buttons.sndStop.MouseButton1Click:Connect(function()
		stopAudioPreview()
		ui.metaBox.Text = "Sound stopped"
	end)

	ui.buttons.anim.MouseButton1Click:Connect(function()
		if animPlaying then stopAnimPreview() ui.metaBox.Text = "Anim stopped" return end
		local inst = selectedItem or currentNode
		local targetAnim = inst and inst:IsA("Animation") and inst or nil
		if not targetAnim and inst then
			for _, d in ipairs(inst:GetDescendants()) do
				if d:IsA("Animation") then targetAnim = d break end
			end
		end
		local aid = targetAnim and tostring(safeProp(targetAnim, "AnimationId") or "") or ""
		if aid == "" then ui.metaBox.Text = "No AnimationId" return end
		local animator = findAnimatorIn(inst) or (inst and inst.Parent and findAnimatorIn(inst.Parent)) or findAnimatorIn(currentNode)
		if not animator then ui.metaBox.Text = "No Animator on body" return end
		local ok, track = pcall(function() return animator:LoadAnimation(targetAnim) end)
		if ok and track then
			track.Looped = true
			pcall(function() track:Play() end)
			activeAnimTrack = track
			animPlaying = true
			ui.metaBox.Text = "Body Anim:\n" .. aid
		end
	end)

	ui.buttons.copyPath.MouseButton1Click:Connect(function()
		local target = selectedItem or currentNode
		if target and type(setclipboard) == "function" then
			pcall(function() setclipboard(safeFullName(target)) end)
			ui.metaBox.Text = "Copied path:\n" .. safeFullName(target)
		end
	end)

	ui.buttons.json.MouseButton1Click:Connect(function()
		local target = selectedItem or currentNode
		if not target or type(writefile) ~= "function" then return end
		local items = {}
		for _, d in ipairs(target:GetDescendants()) do
			if d:IsA("MeshPart") or d:IsA("SpecialMesh") or d:IsA("Sound") or d:IsA("Animation") then
				table.insert(items, {
					class = d.ClassName,
					path = safeFullName(d),
					meshId = tostring(safeProp(d, "MeshId") or ""),
					textureId = tostring(safeProp(d, "TextureId") or ""),
					soundId = tostring(safeProp(d, "SoundId") or ""),
					animationId = tostring(safeProp(d, "AnimationId") or ""),
				})
			end
		end
		local okE, enc = pcall(function() return HttpService:JSONEncode(items) end)
		if okE then
			local fname = "insp_" .. sanitizeName(target.Name) .. ".json"
			pcall(function() writefile(fname, enc) end)
			ui.metaBox.Text = "Saved " .. fname
		end
	end)

	ui.buttons.rbxm.MouseButton1Click:Connect(function()
		local target = selectedItem or currentNode
		if target and type(saveinstance) == "function" then
			local fname = "insp_" .. sanitizeName(target.Name) .. ".rbxm"
			pcall(function() saveinstance(target, fname) end)
			ui.metaBox.Text = "Saved " .. fname
		end
	end)

	ui.buttons.tp.MouseButton1Click:Connect(function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not selectedItem or not hrp then return end
		local cf = selectedItem:IsA("BasePart") and selectedItem.CFrame or nil
		if not cf and selectedItem:IsA("Model") then
			local okB, bCf = pcall(function() return selectedItem:GetBoundingBox() end)
			if okB then cf = bCf end
		end
		if cf then hrp.CFrame = cf * CFrame.new(0, 4, 6) end
	end)

	ui.buttons.enter.MouseButton1Click:Connect(function()
		if selectedItem and #selectedItem:GetChildren() > 0 then
			table.insert(historyStack, currentNode)
			currentNode = selectedItem
			rebuildTree()
		end
	end)

	ui.buttons.close.MouseButton1Click:Connect(function()
		clearPreview()
		stopAudioPreview()
		clearHighlight()
		ui.sg:Destroy()
	end)

	rebuildTree()
end
