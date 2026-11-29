--!strict
--[[
	SmileOS 2.0 // Classic Retro UI Library
	Host on GitHub and load via:
	local SmileOS = loadstring(game:HttpGet("https://raw.githubusercontent.com/thatonexploiter/SmileOS-UI/main/SmileOS_UI.lua"))()
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G

local SmileOS = {
	Version = "2.0.0",
}

local PALETTE = {
	WinFace = Color3.fromRGB(214, 210, 204),
	WinFaceAlt = Color3.fromRGB(198, 193, 186),
	CardFace = Color3.fromRGB(226, 222, 216),
	CardHover = Color3.fromRGB(236, 232, 226),
	BevelLight = Color3.fromRGB(250, 248, 244),
	BevelMid = Color3.fromRGB(162, 157, 150),
	BevelDark = Color3.fromRGB(78, 74, 72),
	BorderOuter = Color3.fromRGB(32, 28, 28),

	HeaderTop = Color3.fromRGB(204, 36, 36),
	HeaderBot = Color3.fromRGB(122, 16, 16),
	BtnFace = Color3.fromRGB(224, 220, 214),
	BtnHover = Color3.fromRGB(238, 234, 228),
	BtnPressedRed = Color3.fromRGB(182, 28, 28),
	BtnPressedRedDark = Color3.fromRGB(132, 18, 18),

	InsetDark = Color3.fromRGB(18, 16, 18),
	InsetMid = Color3.fromRGB(28, 25, 28),
	InsetLight = Color3.fromRGB(244, 241, 236),

	TextDark = Color3.fromRGB(24, 22, 22),
	TextMutedDark = Color3.fromRGB(98, 92, 88),
	TextLight = Color3.fromRGB(245, 242, 236),
	TextMutedLight = Color3.fromRGB(152, 142, 140),

	AccentRed = Color3.fromRGB(218, 38, 38),
	AccentCyan = Color3.fromRGB(64, 220, 245),
	AccentGold = Color3.fromRGB(235, 178, 48),
	SuccessGreen = Color3.fromRGB(62, 186, 82),
	InfoBlue = Color3.fromRGB(54, 126, 212),
	TaskbarBg = Color3.fromRGB(190, 185, 178),
}

local SFX_PRESETS = {
	hover = { id = "rbxasset://sounds/switch.wav", volume = 0.11, pitch = 1.45 },
	click = { id = "rbxasset://sounds/clickfast.wav", volume = 0.28, pitch = 1.05 },
	on = { id = "rbxasset://sounds/electronicpingshort.wav", volume = 0.26, pitch = 1.24 },
	off = { id = "rbxasset://sounds/switch.wav", volume = 0.20, pitch = 0.85 },
	boot = { id = "rbxasset://sounds/electronicpingshort.wav", volume = 0.30, pitch = 1.05 },
}

local DEFAULT_TIPS = {
	'Welcome to <font color="#FF4A4A">SmileOS 2.0</font>. Press <font color="#40DCF5">[RightShift]</font> anytime to hide or restore the window.',
	'Drag the <font color="#FF4A4A">bottom-right grip</font> to resize the terminal, or click the <font color="#40DCF5">titlebar buttons</font> to minimize/maximize.',
	'Click the <font color="#40DCF5">Start</font> button in the bottom-left taskbar to toggle <font color="#FF4A4A">Terminal SFX</font> or unload cleanly.',
}

-- ============================================================================
-- INTERNAL HELPERS
-- ============================================================================
local function getGuiParent()
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then return hui end
	local okCore = pcall(function() local _ = CoreGui.Name end)
	if okCore then return CoreGui end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local function tween(obj, duration, props, style, dir)
	local tw = TweenService:Create(
		obj,
		TweenInfo.new(duration, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function addStroke(parent, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or PALETTE.BorderOuter
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function createBevel(parent, inset, thickness, lightCol, darkCol)
	local t = thickness or 2
	local lCol = lightCol or PALETTE.BevelLight
	local dCol = darkCol or PALETTE.BevelDark

	local function edge(name, size, pos)
		local f = Instance.new("Frame")
		f.Name = name
		f.BorderSizePixel = 0
		f.Size = size
		f.Position = pos
		f.ZIndex = parent.ZIndex + 2
		f.Parent = parent
		return f
	end

	local top = edge("BevelTop", UDim2.new(1, 0, 0, t), UDim2.fromOffset(0, 0))
	local left = edge("BevelLeft", UDim2.new(0, t, 1, 0), UDim2.fromOffset(0, 0))
	local bottom = edge("BevelBottom", UDim2.new(1, 0, 0, t), UDim2.new(0, 0, 1, -t))
	local right = edge("BevelRight", UDim2.new(0, t, 1, 0), UDim2.new(1, -t, 0, 0))

	local function setPressed(isPressed)
		if isPressed then
			top.BackgroundColor3 = dCol
			left.BackgroundColor3 = dCol
			bottom.BackgroundColor3 = lCol
			right.BackgroundColor3 = lCol
		else
			top.BackgroundColor3 = lCol
			left.BackgroundColor3 = lCol
			bottom.BackgroundColor3 = dCol
			right.BackgroundColor3 = dCol
		end
	end
	setPressed(inset == true)
	return { setPressed = setPressed }
end

local function createSmileyIcon(parent, sizePx, pos)
	local box = Instance.new("Frame")
	box.Size = UDim2.fromOffset(sizePx, sizePx)
	box.Position = pos
	box.BackgroundColor3 = Color3.fromRGB(246, 206, 62)
	box.BorderSizePixel = 0
	box.ZIndex = parent.ZIndex + 2
	box.Parent = parent
	addStroke(box, PALETTE.BorderOuter, 1)

	local px = math.max(2, math.floor(sizePx * 0.14))
	local ink = Color3.fromRGB(28, 22, 18)
	local function dot(sx, sy, w, h)
		local f = Instance.new("Frame")
		f.Size = UDim2.fromOffset(w, h)
		f.Position = UDim2.fromScale(sx, sy)
		f.BackgroundColor3 = ink
		f.BorderSizePixel = 0
		f.ZIndex = box.ZIndex + 1
		f.Parent = box
	end
	dot(0.24, 0.24, px, px + 1)
	dot(0.64, 0.24, px, px + 1)
	dot(0.20, 0.58, px, px)
	dot(0.68, 0.58, px, px)
	dot(0.28, 0.68, math.floor(sizePx * 0.44), px)
	return box
end

local function drawTabIcon(parent, kind, sizePx, color)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.fromOffset(sizePx, sizePx)
	holder.BackgroundTransparency = 1
	holder.ZIndex = parent.ZIndex + 2
	holder.Parent = parent

	local rects = {}
	local function p(x, y, w, h)
		local f = Instance.new("Frame")
		f.Size = UDim2.fromScale(w, h)
		f.Position = UDim2.fromScale(x, y)
		f.BackgroundColor3 = color
		f.BorderSizePixel = 0
		f.ZIndex = holder.ZIndex + 1
		f.Parent = holder
		table.insert(rects, f)
	end

	local k = string.lower(tostring(kind or "core"))
	if k == "tip" then
		p(0.28, 0.08, 0.44, 0.14)
		p(0.16, 0.22, 0.14, 0.32)
		p(0.70, 0.22, 0.14, 0.32)
		p(0.28, 0.54, 0.14, 0.16)
		p(0.58, 0.54, 0.14, 0.16)
		p(0.32, 0.72, 0.36, 0.10)
		p(0.36, 0.86, 0.28, 0.10)
	elseif k == "physics" then
		p(0.20, 0.16, 0.60, 0.12)
		p(0.12, 0.44, 0.76, 0.12)
		p(0.20, 0.72, 0.60, 0.12)
		p(0.42, 0.30, 0.16, 0.40)
	elseif k == "target" then
		p(0.44, 0.08, 0.12, 0.24)
		p(0.44, 0.68, 0.12, 0.24)
		p(0.08, 0.44, 0.24, 0.12)
		p(0.68, 0.44, 0.24, 0.12)
		p(0.40, 0.40, 0.20, 0.20)
	elseif k == "visual" then
		p(0.24, 0.22, 0.52, 0.12)
		p(0.10, 0.34, 0.16, 0.32)
		p(0.74, 0.34, 0.16, 0.32)
		p(0.24, 0.66, 0.52, 0.12)
		p(0.38, 0.38, 0.24, 0.24)
	elseif k == "settings" then
		p(0.38, 0.08, 0.24, 0.14)
		p(0.38, 0.78, 0.24, 0.14)
		p(0.08, 0.38, 0.14, 0.24)
		p(0.78, 0.38, 0.14, 0.24)
		p(0.22, 0.22, 0.56, 0.56)
	elseif k == "bolt" then
		p(0.48, 0.08, 0.28, 0.18)
		p(0.32, 0.26, 0.32, 0.18)
		p(0.22, 0.44, 0.54, 0.14)
		p(0.40, 0.58, 0.28, 0.18)
		p(0.26, 0.76, 0.24, 0.16)
	elseif k == "code" then
		p(0.14, 0.42, 0.16, 0.16)
		p(0.28, 0.26, 0.14, 0.16)
		p(0.28, 0.58, 0.14, 0.16)
		p(0.70, 0.42, 0.16, 0.16)
		p(0.58, 0.26, 0.14, 0.16)
		p(0.58, 0.58, 0.14, 0.16)
	else -- "core"
		p(0.22, 0.14, 0.56, 0.14)
		p(0.14, 0.28, 0.14, 0.44)
		p(0.72, 0.28, 0.14, 0.44)
		p(0.22, 0.72, 0.56, 0.14)
		p(0.36, 0.38, 0.28, 0.24)
	end

	return {
		frame = holder,
		setColor = function(newCol)
			for _, f in ipairs(rects) do
				f.BackgroundColor3 = newCol
			end
		end,
	}
end

local function getScreenSize(gui)
	if gui and gui.AbsoluteSize.X > 0 and gui.AbsoluteSize.Y > 0 then
		return gui.AbsoluteSize
	end
	local cam = workspace.CurrentCamera
	return (cam and cam.ViewportSize) or Vector2.new(1280, 720)
end

local function clampWindowToScreen(window, gui, scaleObj)
	local vp = getScreenSize(gui)
	local sc = scaleObj and scaleObj.Scale or 1
	local absW = window.Size.X.Offset * sc
	local absH = window.Size.Y.Offset * sc
	window.Position = UDim2.fromOffset(
		math.clamp(window.Position.X.Offset, 0, math.max(0, vp.X - absW)),
		math.clamp(window.Position.Y.Offset, 0, math.max(0, vp.Y - absH))
	)
end

-- ============================================================================
-- WINDOW CONSTRUCTOR
-- ============================================================================
function SmileOS:CreateWindow(config)
	config = config or {}
	local winTitle = config.Title or "SmileOS 2.0"
	local winSubtitle = config.Subtitle or "TERMINAL"
	local guiName = config.GuiName or "SMILEOS_UI_LIB"
	local toggleKey = config.ToggleKey or Enum.KeyCode.RightShift
	local showTip = (config.ShowTipOfTheDay ~= false)
	local tipsList = (type(config.Tips) == "table" and #config.Tips > 0) and config.Tips or DEFAULT_TIPS
	local keybindsText = config.KeybindsText or string.format("[%s] Toggle Window", toggleKey.Name)
	local onUnload = config.OnUnload

	local cleanupKey = "SMILEOS_CLEANUP_" .. guiName
	if type(env[cleanupKey]) == "function" then
		pcall(env[cleanupKey])
	elseif type(_G[cleanupKey]) == "function" then
		pcall(_G[cleanupKey])
	end

	local guiParent = getGuiParent()
	local old = guiParent:FindFirstChild(guiName)
	if old then old:Destroy() end

	local uiAlive = true
	local sfxEnabled = (config.SFX ~= false)
	local connections = {}
	local sfxInstances = {}
	local keybindEntries = {}

	local function trackConn(conn)
		table.insert(connections, conn)
		return conn
	end

	local function playSfx(kind)
		if not uiAlive or not sfxEnabled then return end
		local p = SFX_PRESETS[kind]
		if not p then return end
		pcall(function()
			local s = Instance.new("Sound")
			s.SoundId = p.id
			s.Volume = p.volume
			s.PlaybackSpeed = p.pitch
			s.Parent = SoundService
			table.insert(sfxInstances, s)
			SoundService:PlayLocalSound(s)
			task.delay(1.4, function()
				if s and s.Parent then s:Destroy() end
			end)
		end)
	end

	local function createCaptionButton(parent, kind, xOffset)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.fromOffset(20, 18)
		btn.Position = UDim2.new(1, xOffset, 0.5, -9)
		btn.BackgroundColor3 = PALETTE.BtnFace
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.ZIndex = parent.ZIndex + 2
		btn.Parent = parent

		local bev = createBevel(btn, false, 1, PALETTE.BevelLight, PALETTE.BevelDark)
		addStroke(btn, PALETTE.BorderOuter, 1)

		local holder = Instance.new("Frame")
		holder.Size = UDim2.fromOffset(10, 10)
		holder.Position = UDim2.fromScale(0.5, 0.5)
		holder.AnchorPoint = Vector2.new(0.5, 0.5)
		holder.BackgroundTransparency = 1
		holder.ZIndex = btn.ZIndex + 3
		holder.Parent = btn

		local ink = PALETTE.TextDark
		if kind == "min" then
			local bar = Instance.new("Frame")
			bar.Size = UDim2.fromOffset(8, 2)
			bar.Position = UDim2.fromOffset(1, 7)
			bar.BackgroundColor3 = ink
			bar.BorderSizePixel = 0
			bar.ZIndex = holder.ZIndex
			bar.Parent = holder
		elseif kind == "max" then
			local box = Instance.new("Frame")
			box.Size = UDim2.fromOffset(8, 8)
			box.Position = UDim2.fromOffset(1, 1)
			box.BackgroundTransparency = 1
			box.ZIndex = holder.ZIndex
			box.Parent = holder
			addStroke(box, ink, 1)
			local topBar = Instance.new("Frame")
			topBar.Size = UDim2.fromOffset(8, 2)
			topBar.BackgroundColor3 = ink
			topBar.BorderSizePixel = 0
			topBar.ZIndex = holder.ZIndex + 1
			topBar.Parent = box
		elseif kind == "close" then
			for i = 0, 3 do
				local a = Instance.new("Frame")
				a.Size = UDim2.fromOffset(2, 2)
				a.Position = UDim2.fromOffset(1 + i * 2, 1 + i * 2)
				a.BackgroundColor3 = ink
				a.BorderSizePixel = 0
				a.ZIndex = holder.ZIndex
				a.Parent = holder
				local b = Instance.new("Frame")
				b.Size = UDim2.fromOffset(2, 2)
				b.Position = UDim2.fromOffset(7 - i * 2, 1 + i * 2)
				b.BackgroundColor3 = ink
				b.BorderSizePixel = 0
				b.ZIndex = holder.ZIndex
				b.Parent = holder
			end
		end

		local hoverCol = (kind == "close") and Color3.fromRGB(238, 178, 178) or PALETTE.BtnHover
		btn.MouseEnter:Connect(function()
			playSfx("hover")
			tween(btn, 0.1, { BackgroundColor3 = hoverCol })
		end)
		btn.MouseLeave:Connect(function()
			bev.setPressed(false)
			holder.Position = UDim2.fromScale(0.5, 0.5)
			tween(btn, 0.12, { BackgroundColor3 = PALETTE.BtnFace })
		end)
		btn.MouseButton1Down:Connect(function()
			bev.setPressed(true)
			holder.Position = UDim2.new(0.5, 1, 0.5, 1)
			playSfx("click")
		end)
		btn.MouseButton1Up:Connect(function()
			bev.setPressed(false)
			holder.Position = UDim2.fromScale(0.5, 0.5)
		end)
		return btn
	end

	-- ScreenGui & Window Dimensions
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = guiName
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	pcall(function() ScreenGui.ScreenInsets = Enum.ScreenInsets.None end)
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Parent = guiParent

	local DEFAULT_W = (type(config.Size) == "table" and config.Size[1]) or 600
	local DEFAULT_H = (type(config.Size) == "table" and config.Size[2]) or 434
	local MIN_W, MIN_H = 500, 365
	local MAX_W, MAX_H = 900, 660
	local COLLAPSED_H = 30

	local currentW, currentH = DEFAULT_W, DEFAULT_H
	local minimized, maximized = false, false
	local savedSizePos = nil

	local function computeAutoScale()
		local vp = getScreenSize(ScreenGui)
		local fit = math.min((vp.X - 24) / currentW, (vp.Y - 24) / currentH)
		if UserInputService.TouchEnabled or vp.X < 740 or vp.Y < 520 then
			return math.clamp(fit, 0.48, 0.85)
		end
		return math.clamp(fit, 0.72, 1.0)
	end

	local initScale = computeAutoScale()
	local initVp = getScreenSize(ScreenGui)

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "SmileOSMain"
	MainFrame.Size = UDim2.fromOffset(DEFAULT_W, 0)
	MainFrame.Position = UDim2.fromOffset(
		math.max(0, math.floor((initVp.X - DEFAULT_W * initScale) * 0.5)),
		math.max(0, math.floor((initVp.Y - DEFAULT_H * initScale) * 0.5))
	)
	MainFrame.BackgroundColor3 = PALETTE.WinFace
	MainFrame.BorderSizePixel = 0
	MainFrame.Active = true
	MainFrame.ClipsDescendants = true
	MainFrame.Parent = ScreenGui

	local MainScale = Instance.new("UIScale")
	MainScale.Scale = initScale
	MainScale.Parent = MainFrame

	local Shadow = Instance.new("Frame")
	Shadow.Size = UDim2.new(1, 8, 1, 8)
	Shadow.Position = UDim2.fromOffset(4, 4)
	Shadow.BackgroundColor3 = Color3.new(0, 0, 0)
	Shadow.BackgroundTransparency = 0.72
	Shadow.BorderSizePixel = 0
	Shadow.ZIndex = 0
	Shadow.Parent = MainFrame

	createBevel(MainFrame, false, 2)
	addStroke(MainFrame, PALETTE.BorderOuter, 2)

	-- Title Bar
	local TitleBar = Instance.new("Frame")
	TitleBar.Size = UDim2.new(1, -6, 0, 26)
	TitleBar.Position = UDim2.fromOffset(3, 3)
	TitleBar.BackgroundColor3 = PALETTE.HeaderTop
	TitleBar.BorderSizePixel = 0
	TitleBar.Active = true
	TitleBar.ZIndex = 3
	TitleBar.Parent = MainFrame
	addStroke(TitleBar, PALETTE.BorderOuter, 1)

	local titleGrad = Instance.new("UIGradient")
	titleGrad.Rotation = 90
	titleGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, PALETTE.HeaderTop),
		ColorSequenceKeypoint.new(1, PALETTE.HeaderBot),
	})
	titleGrad.Parent = TitleBar

	createSmileyIcon(TitleBar, 18, UDim2.fromOffset(5, 4))

	local TitleLbl = Instance.new("TextLabel")
	TitleLbl.Size = UDim2.new(1, -200, 1, 0)
	TitleLbl.Position = UDim2.fromOffset(28, 0)
	TitleLbl.BackgroundTransparency = 1
	TitleLbl.Font = Enum.Font.GothamBold
	TitleLbl.TextSize = 13
	TitleLbl.TextColor3 = PALETTE.TextLight
	TitleLbl.TextStrokeTransparency = 0.45
	TitleLbl.TextStrokeColor3 = Color3.new(0, 0, 0)
	TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
	TitleLbl.Text = winTitle
	TitleLbl.ZIndex = 4
	TitleLbl.Parent = TitleBar

	local HeaderPerf = Instance.new("TextLabel")
	HeaderPerf.Size = UDim2.fromOffset(118, 18)
	HeaderPerf.Position = UDim2.new(1, -190, 0.5, -9)
	HeaderPerf.BackgroundColor3 = Color3.fromRGB(92, 14, 14)
	HeaderPerf.BorderSizePixel = 0
	HeaderPerf.Font = Enum.Font.Code
	HeaderPerf.TextSize = 10
	HeaderPerf.TextColor3 = PALETTE.AccentGold
	HeaderPerf.Text = "60 FPS | 0ms"
	HeaderPerf.ZIndex = 4
	HeaderPerf.Parent = TitleBar
	addStroke(HeaderPerf, Color3.fromRGB(48, 8, 8), 1)

	local MinBtn = createCaptionButton(TitleBar, "min", -68)
	local MaxBtn = createCaptionButton(TitleBar, "max", -46)
	local CloseBtn = createCaptionButton(TitleBar, "close", -24)

	-- Draggable TitleBar
	do
		local dragging, dragStart, startPos = false, nil, nil
		trackConn(TitleBar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = MainFrame.Position
			end
		end))
		trackConn(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end))
		trackConn(UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				local vp = getScreenSize(ScreenGui)
				local sc = MainScale.Scale
				local absW = MainFrame.Size.X.Offset * sc
				local absH = MainFrame.Size.Y.Offset * sc
				MainFrame.Position = UDim2.fromOffset(
					math.clamp(startPos.X.Offset + delta.X, 0, math.max(0, vp.X - absW)),
					math.clamp(startPos.Y.Offset + delta.Y, 0, math.max(0, vp.Y - absH))
				)
			end
		end))
	end

	-- Body & Left Rail
	local Body = Instance.new("Frame")
	Body.Size = UDim2.new(1, -12, 1, -60)
	Body.Position = UDim2.fromOffset(6, 33)
	Body.BackgroundTransparency = 1
	Body.ZIndex = 2
	Body.Parent = MainFrame

	local LeftRail = Instance.new("Frame")
	LeftRail.Size = UDim2.new(0, 156, 1, 0)
	LeftRail.BackgroundColor3 = PALETTE.WinFaceAlt
	LeftRail.BorderSizePixel = 0
	LeftRail.ZIndex = 3
	LeftRail.Parent = Body
	createBevel(LeftRail, false, 1)
	addStroke(LeftRail, PALETTE.BevelMid, 1)

	local BrandBox = Instance.new("TextButton")
	BrandBox.Size = UDim2.new(1, -10, 0, 56)
	BrandBox.Position = UDim2.fromOffset(5, 5)
	BrandBox.BackgroundColor3 = PALETTE.InsetDark
	BrandBox.BorderSizePixel = 0
	BrandBox.Text = ""
	BrandBox.AutoButtonColor = false
	BrandBox.ZIndex = 4
	BrandBox.Parent = LeftRail
	createBevel(BrandBox, true, 1)

	local BrandTitle = Instance.new("TextLabel")
	BrandTitle.Size = UDim2.new(1, -10, 0, 26)
	BrandTitle.Position = UDim2.fromOffset(6, 6)
	BrandTitle.BackgroundTransparency = 1
	BrandTitle.Font = Enum.Font.GothamBold
	BrandTitle.TextSize = 19
	BrandTitle.RichText = true
	BrandTitle.TextColor3 = PALETTE.TextLight
	BrandTitle.TextXAlignment = Enum.TextXAlignment.Left
	BrandTitle.Text = 'Smile<font color="#FF5030" size="13">O</font><font color="#FFB830" size="13">S</font> <font color="#4CE070" size="11">2.0</font>'
	BrandTitle.ZIndex = 5
	BrandTitle.Parent = BrandBox

	local swoopCols = {
		Color3.fromRGB(162, 68, 232),
		Color3.fromRGB(92, 106, 244),
		Color3.fromRGB(48, 188, 238),
		Color3.fromRGB(64, 214, 112),
		Color3.fromRGB(238, 212, 48),
		Color3.fromRGB(246, 134, 42),
		Color3.fromRGB(228, 44, 44),
	}
	for i, col in ipairs(swoopCols) do
		local seg = Instance.new("Frame")
		seg.Size = UDim2.fromOffset(18, 3)
		seg.Position = UDim2.fromOffset(8 + (i - 1) * 18, 34)
		seg.BackgroundColor3 = col
		seg.BorderSizePixel = 0
		seg.ZIndex = 5
		seg.Parent = BrandBox
	end

	local BrandSub = Instance.new("TextLabel")
	BrandSub.Size = UDim2.new(1, -10, 0, 14)
	BrandSub.Position = UDim2.fromOffset(6, 40)
	BrandSub.BackgroundTransparency = 1
	BrandSub.Font = Enum.Font.Code
	BrandSub.TextSize = 10
	BrandSub.TextColor3 = PALETTE.TextMutedLight
	BrandSub.TextXAlignment = Enum.TextXAlignment.Left
	BrandSub.Text = string.upper(winSubtitle)
	BrandSub.TextTruncate = Enum.TextTruncate.AtEnd
	BrandSub.ZIndex = 5
	BrandSub.Parent = BrandBox

	local TabList = Instance.new("ScrollingFrame")
	TabList.Size = UDim2.new(1, -10, 1, -96)
	TabList.Position = UDim2.fromOffset(5, 68)
	TabList.BackgroundTransparency = 1
	TabList.BorderSizePixel = 0
	TabList.ScrollBarThickness = 2
	TabList.ScrollBarImageColor3 = PALETTE.BevelDark
	TabList.CanvasSize = UDim2.new(0, 0, 0, 0)
	TabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
	TabList.ZIndex = 4
	TabList.Parent = LeftRail

	local ActiveIndicator = Instance.new("Frame")
	ActiveIndicator.Size = UDim2.fromOffset(4, 34)
	ActiveIndicator.BackgroundColor3 = PALETTE.AccentRed
	ActiveIndicator.BorderSizePixel = 0
	ActiveIndicator.Visible = false
	ActiveIndicator.ZIndex = 8
	ActiveIndicator.Parent = TabList

	local StatusPill = Instance.new("TextLabel")
	StatusPill.Size = UDim2.new(1, -10, 0, 20)
	StatusPill.Position = UDim2.new(0, 5, 1, -24)
	StatusPill.BackgroundColor3 = PALETTE.WinFace
	StatusPill.BorderSizePixel = 0
	StatusPill.Font = Enum.Font.Code
	StatusPill.TextSize = 11
	StatusPill.TextColor3 = PALETTE.TextDark
	StatusPill.Text = "READY"
	StatusPill.TextTruncate = Enum.TextTruncate.AtEnd
	StatusPill.ZIndex = 4
	StatusPill.Parent = LeftRail
	createBevel(StatusPill, true, 1)

	-- Right Content Shell
	local RightShell = Instance.new("Frame")
	RightShell.Size = UDim2.new(1, -164, 1, 0)
	RightShell.Position = UDim2.fromOffset(164, 0)
	RightShell.BackgroundColor3 = PALETTE.WinFace
	RightShell.BorderSizePixel = 0
	RightShell.ZIndex = 3
	RightShell.Parent = Body
	createBevel(RightShell, false, 1)
	addStroke(RightShell, PALETTE.BevelDark, 1)

	local SubHeader = Instance.new("Frame")
	SubHeader.Size = UDim2.new(1, -4, 0, 24)
	SubHeader.Position = UDim2.fromOffset(2, 2)
	SubHeader.BackgroundColor3 = PALETTE.HeaderTop
	SubHeader.BorderSizePixel = 0
	SubHeader.ZIndex = 4
	SubHeader.Parent = RightShell
	addStroke(SubHeader, PALETTE.BorderOuter, 1)

	local subGrad = Instance.new("UIGradient")
	subGrad.Rotation = 90
	subGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, PALETTE.HeaderTop),
		ColorSequenceKeypoint.new(1, PALETTE.HeaderBot),
	})
	subGrad.Parent = SubHeader

	local SubIconHolder = Instance.new("Frame")
	SubIconHolder.Size = UDim2.fromOffset(16, 16)
	SubIconHolder.Position = UDim2.fromOffset(6, 4)
	SubIconHolder.BackgroundTransparency = 1
	SubIconHolder.ZIndex = 5
	SubIconHolder.Parent = SubHeader
	local subHeaderIcon = drawTabIcon(SubIconHolder, "tip", 16, PALETTE.TextLight)

	local SubTitle = Instance.new("TextLabel")
	SubTitle.Size = UDim2.new(1, -36, 1, 0)
	SubTitle.Position = UDim2.fromOffset(27, 0)
	SubTitle.BackgroundTransparency = 1
	SubTitle.Font = Enum.Font.GothamBold
	SubTitle.TextSize = 12
	SubTitle.TextColor3 = PALETTE.TextLight
	SubTitle.TextStrokeTransparency = 0.45
	SubTitle.TextStrokeColor3 = Color3.new(0, 0, 0)
	SubTitle.TextXAlignment = Enum.TextXAlignment.Left
	SubTitle.Text = "SmileOS 2.0"
	SubTitle.ZIndex = 5
	SubTitle.Parent = SubHeader

	local PageContainer = Instance.new("Frame")
	PageContainer.Size = UDim2.new(1, -12, 1, -34)
	PageContainer.Position = UDim2.fromOffset(6, 29)
	PageContainer.BackgroundColor3 = PALETTE.WinFaceAlt
	PageContainer.BorderSizePixel = 0
	PageContainer.ClipsDescendants = true
	PageContainer.ZIndex = 4
	PageContainer.Parent = RightShell
	createBevel(PageContainer, true, 2)

	-- Bottom Taskbar, Start Menu & Resize Grip
	local Taskbar = Instance.new("Frame")
	Taskbar.Size = UDim2.new(1, -6, 0, 24)
	Taskbar.Position = UDim2.new(0, 3, 1, -27)
	Taskbar.BackgroundColor3 = PALETTE.TaskbarBg
	Taskbar.BorderSizePixel = 0
	Taskbar.ZIndex = 6
	Taskbar.Parent = MainFrame
	createBevel(Taskbar, false, 1)

	local StartBtn = Instance.new("TextButton")
	StartBtn.Size = UDim2.fromOffset(72, 18)
	StartBtn.Position = UDim2.fromOffset(3, 3)
	StartBtn.BackgroundColor3 = PALETTE.BtnFace
	StartBtn.BorderSizePixel = 0
	StartBtn.Text = ""
	StartBtn.AutoButtonColor = false
	StartBtn.ZIndex = 7
	StartBtn.Parent = Taskbar
	local startBev = createBevel(StartBtn, false, 1)
	addStroke(StartBtn, PALETTE.BorderOuter, 1)
	createSmileyIcon(StartBtn, 12, UDim2.fromOffset(5, 3))

	local StartLbl = Instance.new("TextLabel")
	StartLbl.Size = UDim2.new(1, -22, 1, 0)
	StartLbl.Position = UDim2.fromOffset(20, 0)
	StartLbl.BackgroundTransparency = 1
	StartLbl.Font = Enum.Font.GothamBold
	StartLbl.TextSize = 11
	StartLbl.TextColor3 = PALETTE.TextDark
	StartLbl.TextXAlignment = Enum.TextXAlignment.Left
	StartLbl.Text = "Start"
	StartLbl.ZIndex = 8
	StartLbl.Parent = StartBtn

	local TaskStatus = Instance.new("TextLabel")
	TaskStatus.Size = UDim2.new(1, -180, 1, 0)
	TaskStatus.Position = UDim2.fromOffset(82, 0)
	TaskStatus.BackgroundTransparency = 1
	TaskStatus.Font = Enum.Font.Code
	TaskStatus.TextSize = 11
	TaskStatus.TextColor3 = PALETTE.TextMutedDark
	TaskStatus.TextXAlignment = Enum.TextXAlignment.Left
	TaskStatus.Text = keybindsText
	TaskStatus.TextTruncate = Enum.TextTruncate.AtEnd
	TaskStatus.ZIndex = 7
	TaskStatus.Parent = Taskbar

	local ClockLbl = Instance.new("TextLabel")
	ClockLbl.Size = UDim2.fromOffset(66, 18)
	ClockLbl.Position = UDim2.new(1, -86, 0, 3)
	ClockLbl.BackgroundColor3 = PALETTE.WinFaceAlt
	ClockLbl.BorderSizePixel = 0
	ClockLbl.Font = Enum.Font.Code
	ClockLbl.TextSize = 11
	ClockLbl.TextColor3 = PALETTE.TextDark
	ClockLbl.Text = "00:00"
	ClockLbl.ZIndex = 7
	ClockLbl.Parent = Taskbar
	createBevel(ClockLbl, true, 1)

	local ResizeGrip = Instance.new("TextButton")
	ResizeGrip.Size = UDim2.fromOffset(16, 18)
	ResizeGrip.Position = UDim2.new(1, -18, 0, 3)
	ResizeGrip.BackgroundColor3 = PALETTE.BtnFace
	ResizeGrip.BorderSizePixel = 0
	ResizeGrip.Text = ""
	ResizeGrip.AutoButtonColor = false
	ResizeGrip.ZIndex = 8
	ResizeGrip.Parent = Taskbar
	createBevel(ResizeGrip, false, 1)

	for i = 0, 2 do
		local notch = Instance.new("Frame")
		notch.Size = UDim2.fromOffset(2, 2 + i * 3)
		notch.Position = UDim2.fromOffset(4 + i * 3, 12 - i * 3)
		notch.BackgroundColor3 = PALETTE.BevelDark
		notch.BorderSizePixel = 0
		notch.ZIndex = 9
		notch.Parent = ResizeGrip
	end

	do
		local resizing, resizeStart, startW, startH = false, nil, DEFAULT_W, DEFAULT_H
		trackConn(ResizeGrip.InputBegan:Connect(function(input)
			if minimized or maximized then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				resizing = true
				resizeStart = input.Position
				startW, startH = currentW, currentH
			end
		end))
		trackConn(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				resizing = false
			end
		end))
		trackConn(UserInputService.InputChanged:Connect(function(input)
			if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = (input.Position - resizeStart) / MainScale.Scale
				currentW = math.clamp(math.floor(startW + delta.X), MIN_W, MAX_W)
				currentH = math.clamp(math.floor(startH + delta.Y), MIN_H, MAX_H)
				MainFrame.Size = UDim2.fromOffset(currentW, currentH)
				clampWindowToScreen(MainFrame, ScreenGui, MainScale)
			end
		end))
	end

	local StartMenu = Instance.new("Frame")
	StartMenu.Size = UDim2.fromOffset(196, 0)
	StartMenu.Position = UDim2.new(0, 4, 1, -30)
	StartMenu.AnchorPoint = Vector2.new(0, 1)
	StartMenu.BackgroundColor3 = PALETTE.WinFace
	StartMenu.BorderSizePixel = 0
	StartMenu.Visible = false
	StartMenu.ClipsDescendants = true
	StartMenu.ZIndex = 20
	StartMenu.Parent = MainFrame
	createBevel(StartMenu, false, 2)
	addStroke(StartMenu, PALETTE.BorderOuter, 1)

	local startMenuCount = 0
	local startMenuOpen = false
	local function setStartMenu(open)
		startMenuOpen = open
		startBev.setPressed(open)
		local targetH = 10 + startMenuCount * 29
		if open then
			StartMenu.Visible = true
			tween(StartMenu, 0.16, { Size = UDim2.fromOffset(196, targetH) })
		else
			local tw = tween(StartMenu, 0.14, { Size = UDim2.fromOffset(196, 0) })
			tw.Completed:Connect(function()
				if not startMenuOpen and StartMenu and StartMenu.Parent then
					StartMenu.Visible = false
				end
			end)
		end
	end

	StartBtn.Activated:Connect(function()
		playSfx("click")
		setStartMenu(not startMenuOpen)
	end)

	-- ============================================================================
	-- TAB SYSTEM
	-- ============================================================================
	local tabRecords = {}
	local currentTabId = nil

	local function selectTab(tabIdOrName, instant)
		local targetRec = nil
		for _, rec in ipairs(tabRecords) do
			if rec.id == tabIdOrName or rec.label == tabIdOrName then
				targetRec = rec
				break
			end
		end
		if not targetRec or currentTabId == targetRec.id then return end
		currentTabId = targetRec.id
		ActiveIndicator.Visible = true

		for idx, rec in ipairs(tabRecords) do
			local selected = (rec.id == targetRec.id)
			rec.bevel.setPressed(selected)
			if selected then
				SubTitle.Text = rec.label
				subHeaderIcon.frame:Destroy()
				subHeaderIcon = drawTabIcon(SubIconHolder, rec.icon, 16, PALETTE.TextLight)

				local targetY = (idx - 1) * 40
				if instant then
					ActiveIndicator.Position = UDim2.fromOffset(0, targetY)
					rec.btn.BackgroundColor3 = PALETTE.InsetDark
				else
					tween(ActiveIndicator, 0.22, { Position = UDim2.fromOffset(0, targetY) })
					tween(rec.btn, 0.16, { BackgroundColor3 = PALETTE.InsetDark })
				end
				rec.lbl.TextColor3 = PALETTE.TextLight
				rec.iconObj.setColor(PALETTE.AccentGold)

				rec.page.Visible = true
				if not instant then
					rec.page.Position = UDim2.fromOffset(18, 0)
					tween(rec.page, 0.22, { Position = UDim2.fromOffset(0, 0) })
				else
					rec.page.Position = UDim2.fromOffset(0, 0)
				end
			else
				if instant then
					rec.btn.BackgroundColor3 = PALETTE.BtnFace
				else
					tween(rec.btn, 0.16, { BackgroundColor3 = PALETTE.BtnFace })
				end
				rec.lbl.TextColor3 = PALETTE.TextDark
				rec.iconObj.setColor(PALETTE.TextDark)
				rec.page.Visible = false
			end
		end
	end

	local function registerTabButton(id, label, iconName, pageFrame)
		local idx = #tabRecords + 1
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 0, 34)
		btn.Position = UDim2.fromOffset(0, (idx - 1) * 40)
		btn.BackgroundColor3 = PALETTE.BtnFace
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.ZIndex = 5
		btn.Parent = TabList

		local bev = createBevel(btn, false, 1)
		addStroke(btn, PALETTE.BorderOuter, 1)

		local iconWrap = Instance.new("Frame")
		iconWrap.Size = UDim2.fromOffset(16, 16)
		iconWrap.Position = UDim2.fromOffset(10, 9)
		iconWrap.BackgroundTransparency = 1
		iconWrap.ZIndex = 6
		iconWrap.Parent = btn
		local iconObj = drawTabIcon(iconWrap, iconName, 16, PALETTE.TextDark)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -34, 1, 0)
		lbl.Position = UDim2.fromOffset(31, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 11
		lbl.TextColor3 = PALETTE.TextDark
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		lbl.Text = label
		lbl.ZIndex = 6
		lbl.Parent = btn

		table.insert(tabRecords, {
			id = id,
			label = label,
			icon = iconName,
			page = pageFrame,
			btn = btn,
			bevel = bev,
			lbl = lbl,
			iconObj = iconObj,
		})

		btn.MouseEnter:Connect(function()
			if currentTabId ~= id then
				playSfx("hover")
				tween(btn, 0.1, { BackgroundColor3 = PALETTE.BtnHover })
			end
		end)
		btn.MouseLeave:Connect(function()
			if currentTabId ~= id then
				tween(btn, 0.12, { BackgroundColor3 = PALETTE.BtnFace })
			end
		end)
		btn.Activated:Connect(function()
			playSfx("click")
			selectTab(id, false)
		end)
	end

	-- Optional Tip of the Day Tab
	if showTip then
		local tipIndex = 1
		local TipPage = Instance.new("Frame")
		TipPage.Name = "TipPage"
		TipPage.Size = UDim2.fromScale(1, 1)
		TipPage.BackgroundTransparency = 1
		TipPage.Visible = false
		TipPage.ZIndex = 5
		TipPage.Parent = PageContainer

		local TipCRT = Instance.new("TextButton")
		TipCRT.Size = UDim2.new(1, -16, 1, -78)
		TipCRT.Position = UDim2.fromOffset(8, 8)
		TipCRT.BackgroundColor3 = PALETTE.InsetDark
		TipCRT.BorderSizePixel = 0
		TipCRT.Text = ""
		TipCRT.AutoButtonColor = false
		TipCRT.ClipsDescendants = true
		TipCRT.ZIndex = 6
		TipCRT.Parent = TipPage
		createBevel(TipCRT, true, 2)
		addStroke(TipCRT, PALETTE.BorderOuter, 1)

		for i = 0, 56 do
			local line = Instance.new("Frame")
			line.Size = UDim2.new(1, 0, 0, 1)
			line.Position = UDim2.fromOffset(0, i * 4)
			line.BackgroundColor3 = Color3.new(0, 0, 0)
			line.BackgroundTransparency = 0.82
			line.BorderSizePixel = 0
			line.Active = false
			line.ZIndex = 8
			line.Parent = TipCRT
		end

		local TipText = Instance.new("TextLabel")
		TipText.Size = UDim2.new(1, -28, 1, -34)
		TipText.Position = UDim2.fromOffset(14, 10)
		TipText.BackgroundTransparency = 1
		TipText.Font = Enum.Font.Code
		TipText.TextSize = 15
		TipText.RichText = true
		TipText.TextColor3 = PALETTE.TextLight
		TipText.TextWrapped = true
		TipText.Text = tipsList[tipIndex]
		TipText.ZIndex = 7
		TipText.Parent = TipCRT

		local TipFooter = Instance.new("TextLabel")
		TipFooter.Size = UDim2.new(1, -16, 0, 18)
		TipFooter.Position = UDim2.new(0, 8, 1, -22)
		TipFooter.BackgroundTransparency = 1
		TipFooter.Font = Enum.Font.Code
		TipFooter.TextSize = 10
		TipFooter.TextColor3 = PALETTE.TextMutedLight
		TipFooter.Text = "[ CLICK SCREEN FOR NEXT TIP ]"
		TipFooter.ZIndex = 7
		TipFooter.Parent = TipCRT

		TipCRT.Activated:Connect(function()
			playSfx("click")
			tipIndex = (tipIndex % #tipsList) + 1
			TipText.TextTransparency = 1
			TipText.Text = tipsList[tipIndex]
			tween(TipText, 0.22, { TextTransparency = 0 })
		end)

		local QuickBar = Instance.new("Frame")
		QuickBar.Size = UDim2.new(1, -16, 0, 54)
		QuickBar.Position = UDim2.new(0, 8, 1, -62)
		QuickBar.BackgroundColor3 = PALETTE.CardFace
		QuickBar.BorderSizePixel = 0
		QuickBar.ZIndex = 6
		QuickBar.Parent = TipPage
		createBevel(QuickBar, false, 1)
		addStroke(QuickBar, PALETTE.BevelMid, 1)

		local QuickLbl = Instance.new("TextLabel")
		QuickLbl.Size = UDim2.new(1, -16, 0, 20)
		QuickLbl.Position = UDim2.fromOffset(8, 4)
		QuickLbl.BackgroundTransparency = 1
		QuickLbl.Font = Enum.Font.GothamBold
		QuickLbl.TextSize = 11
		QuickLbl.TextColor3 = PALETTE.TextDark
		QuickLbl.TextXAlignment = Enum.TextXAlignment.Left
		QuickLbl.Text = "TERMINAL SHORTCUTS"
		QuickLbl.ZIndex = 7
		QuickLbl.Parent = QuickBar

		local QuickSub = Instance.new("TextLabel")
		QuickSub.Size = UDim2.new(1, -16, 0, 22)
		QuickSub.Position = UDim2.fromOffset(8, 26)
		QuickSub.BackgroundTransparency = 1
		QuickSub.Font = Enum.Font.Code
		QuickSub.TextSize = 11
		QuickSub.TextColor3 = PALETTE.TextMutedDark
		QuickSub.TextXAlignment = Enum.TextXAlignment.Left
		QuickSub.Text = keybindsText
		QuickSub.TextTruncate = Enum.TextTruncate.AtEnd
		QuickSub.ZIndex = 7
		QuickSub.Parent = QuickBar

		registerTabButton("__tip", "Tip of the Day", "tip", TipPage)
		selectTab("__tip", true)

		BrandBox.Activated:Connect(function()
			playSfx("click")
			selectTab("__tip", false)
		end)
	else
		BrandBox.Activated:Connect(function()
			if #tabRecords > 0 then
				playSfx("click")
				selectTab(tabRecords[1].id, false)
			end
		end)
	end

	-- ============================================================================
	-- WINDOW OBJECT & PUBLIC API
	-- ============================================================================
	local Window = {
		Flags = {},
		ScreenGui = ScreenGui,
		MainFrame = MainFrame,
	}

	function Window:AddStartMenuItem(text, isDanger, callback)
		startMenuCount += 1
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, -10, 0, 26)
		b.Position = UDim2.fromOffset(5, 5 + (startMenuCount - 1) * 29)
		b.BackgroundColor3 = PALETTE.BtnFace
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamMedium
		b.TextSize = 11
		b.TextColor3 = isDanger and PALETTE.HeaderBot or PALETTE.TextDark
		b.Text = text
		b.AutoButtonColor = false
		b.ZIndex = 22
		b.Parent = StartMenu
		createBevel(b, false, 1)

		b.MouseEnter:Connect(function()
			playSfx("hover")
			tween(b, 0.08, { BackgroundColor3 = isDanger and Color3.fromRGB(238, 188, 188) or PALETTE.BtnHover })
		end)
		b.MouseLeave:Connect(function()
			tween(b, 0.1, { BackgroundColor3 = PALETTE.BtnFace })
		end)
		b.Activated:Connect(function()
			playSfx("click")
			setStartMenu(false)
			if callback then callback(b) end
		end)
		return b
	end

	function Window:Destroy()
		if not uiAlive then return end
		uiAlive = false
		if onUnload then pcall(onUnload) end
		for _, conn in ipairs(connections) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(connections)
		for _, s in ipairs(sfxInstances) do
			pcall(function() if s and s.Parent then s:Destroy() end end)
		end
		table.clear(sfxInstances)
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end
	end

	env[cleanupKey] = function() Window:Destroy() end
	_G[cleanupKey] = env[cleanupKey]

	function Window:Toggle()
		if not uiAlive then return end
		if MainFrame.Visible then
			local tw = tween(MainFrame, 0.15, { Size = UDim2.fromOffset(currentW, 0) })
			tw.Completed:Connect(function()
				if uiAlive and MainFrame and MainFrame.Parent then MainFrame.Visible = false end
			end)
		else
			MainFrame.Visible = true
			MainFrame.Size = UDim2.fromOffset(currentW, 0)
			tween(MainFrame, 0.22, { Size = UDim2.fromOffset(currentW, minimized and COLLAPSED_H or currentH) })
		end
		playSfx("click")
	end

	function Window:SetStatus(text)
		TaskStatus.Text = tostring(text or "")
	end

	function Window:SetPill(text)
		StatusPill.Text = tostring(text or "")
	end

	function Window:SelectTab(tabOrName)
		selectTab(tabOrName, false)
	end

	-- Toast Notifications (bottom-right)
	local notifHolder = Instance.new("Frame")
	notifHolder.Size = UDim2.fromOffset(270, 320)
	notifHolder.Position = UDim2.new(1, -14, 1, -14)
	notifHolder.AnchorPoint = Vector2.new(1, 1)
	notifHolder.BackgroundTransparency = 1
	notifHolder.ZIndex = 40
	notifHolder.Parent = ScreenGui

	local notifLayout = Instance.new("UIListLayout")
	notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	notifLayout.Padding = UDim.new(0, 6)
	notifLayout.Parent = notifHolder

	function Window:Notify(title, bodyText, duration)
		if not uiAlive then return end
		local dur = duration or 3.5

		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, 0, 0, 0)
		card.BackgroundColor3 = PALETTE.WinFace
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.ZIndex = 41
		card.Parent = notifHolder
		createBevel(card, false, 2)
		addStroke(card, PALETTE.BorderOuter, 1)

		local bar = Instance.new("Frame")
		bar.Size = UDim2.new(1, -4, 0, 20)
		bar.Position = UDim2.fromOffset(2, 2)
		bar.BackgroundColor3 = PALETTE.HeaderTop
		bar.BorderSizePixel = 0
		bar.ZIndex = 42
		bar.Parent = card

		local barGrad = Instance.new("UIGradient")
		barGrad.Rotation = 90
		barGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, PALETTE.HeaderTop),
			ColorSequenceKeypoint.new(1, PALETTE.HeaderBot),
		})
		barGrad.Parent = bar

		local tLbl = Instance.new("TextLabel")
		tLbl.Size = UDim2.new(1, -12, 1, 0)
		tLbl.Position = UDim2.fromOffset(6, 0)
		tLbl.BackgroundTransparency = 1
		tLbl.Font = Enum.Font.GothamBold
		tLbl.TextSize = 11
		tLbl.TextColor3 = PALETTE.TextLight
		tLbl.TextXAlignment = Enum.TextXAlignment.Left
		tLbl.Text = tostring(title or "SmileOS 2.0")
		tLbl.ZIndex = 43
		tLbl.Parent = bar

		local bLbl = Instance.new("TextLabel")
		bLbl.Size = UDim2.new(1, -14, 0, 38)
		bLbl.Position = UDim2.fromOffset(7, 25)
		bLbl.BackgroundTransparency = 1
		bLbl.Font = Enum.Font.Code
		bLbl.TextSize = 11
		bLbl.TextColor3 = PALETTE.TextDark
		bLbl.TextWrapped = true
		bLbl.TextXAlignment = Enum.TextXAlignment.Left
		bLbl.TextYAlignment = Enum.TextYAlignment.Top
		bLbl.Text = tostring(bodyText or "")
		bLbl.ZIndex = 42
		bLbl.Parent = card

		playSfx("on")
		tween(card, 0.22, { Size = UDim2.new(1, 0, 0, 68) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		task.delay(dur, function()
			if card and card.Parent then
				local tw = tween(card, 0.18, { Size = UDim2.new(1, 0, 0, 0) })
				tw.Completed:Connect(function()
					if card and card.Parent then card:Destroy() end
				end)
			end
		end)
	end

	-- CreateTab
	function Window:CreateTab(tabCfg)
		tabCfg = tabCfg or {}
		local tabName = tabCfg.Name or ("Tab " .. (#tabRecords + 1))
		local tabIcon = tabCfg.Icon or "core"
		local tabId = "tab_" .. tostring(#tabRecords + 1) .. "_" .. tabName

		local sf = Instance.new("ScrollingFrame")
		sf.Name = tabId
		sf.Size = UDim2.fromScale(1, 1)
		sf.BackgroundTransparency = 1
		sf.BorderSizePixel = 0
		sf.ScrollBarThickness = 5
		sf.ScrollBarImageColor3 = PALETTE.HeaderTop
		sf.CanvasSize = UDim2.new(0, 0, 0, 0)
		sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
		sf.Visible = false
		sf.ZIndex = 5
		sf.Parent = PageContainer

		local layout = Instance.new("UIListLayout")
		layout.Padding = UDim.new(0, 6)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Parent = sf

		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 8)
		pad.PaddingBottom = UDim.new(0, 8)
		pad.PaddingLeft = UDim.new(0, 8)
		pad.PaddingRight = UDim.new(0, 10)
		pad.Parent = sf

		registerTabButton(tabId, tabName, tabIcon, sf)
		if not currentTabId then
			selectTab(tabId, true)
		end

		local Tab = {}
		local nextOrder = 0
		local function getOrder()
			nextOrder += 1
			return nextOrder
		end

		function Tab:AddSection(title)
			local wrap = Instance.new("Frame")
			wrap.LayoutOrder = getOrder()
			wrap.Size = UDim2.new(1, 0, 0, 18)
			wrap.BackgroundTransparency = 1
			wrap.ZIndex = 6
			wrap.Parent = sf

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, 0, 1, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = 11
			lbl.TextColor3 = PALETTE.HeaderBot
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = string.upper(tostring(title or ""))
			lbl.ZIndex = 6
			lbl.Parent = wrap

			local line = Instance.new("Frame")
			line.Size = UDim2.new(1, 0, 0, 1)
			line.Position = UDim2.new(0, 0, 1, -1)
			line.BackgroundColor3 = PALETTE.BevelMid
			line.BorderSizePixel = 0
			line.ZIndex = 6
			line.Parent = wrap
		end

		function Tab:AddLabel(cfg)
			cfg = type(cfg) == "table" and cfg or { Text = tostring(cfg) }
			local isConsole = cfg.Console == true
			local height = cfg.Height or (isConsole and 54 or 26)

			local lbl = Instance.new("TextLabel")
			lbl.LayoutOrder = getOrder()
			lbl.Size = UDim2.new(1, 0, 0, height)
			lbl.BackgroundColor3 = isConsole and PALETTE.InsetDark or PALETTE.CardFace
			lbl.BorderSizePixel = 0
			lbl.Font = isConsole and Enum.Font.Code or Enum.Font.GothamMedium
			lbl.TextSize = isConsole and 11 or 12
			lbl.RichText = (cfg.RichText ~= false)
			lbl.TextColor3 = isConsole and PALETTE.TextLight or PALETTE.TextDark
			lbl.TextWrapped = true
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextYAlignment = isConsole and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
			lbl.Text = tostring(cfg.Text or "")
			lbl.ZIndex = 6
			lbl.Parent = sf
			createBevel(lbl, isConsole, 1)
			if not isConsole then addStroke(lbl, PALETTE.BevelMid, 1) end

			local lPad = Instance.new("UIPadding")
			lPad.PaddingLeft = UDim.new(0, 8)
			lPad.PaddingRight = UDim.new(0, 8)
			if isConsole then lPad.PaddingTop = UDim.new(0, 6) end
			lPad.Parent = lbl

			return {
				Set = function(_, text) lbl.Text = tostring(text or "") end,
				Get = function() return lbl.Text end,
				Instance = lbl,
			}
		end

		function Tab:AddToggle(cfg)
			cfg = cfg or {}
			local row = Instance.new("TextButton")
			row.LayoutOrder = getOrder()
			row.Size = UDim2.new(1, 0, 0, 32)
			row.BackgroundColor3 = PALETTE.CardFace
			row.BorderSizePixel = 0
			row.Text = ""
			row.AutoButtonColor = false
			row.ZIndex = 6
			row.Parent = sf
			createBevel(row, false, 1)
			addStroke(row, PALETTE.BevelMid, 1)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -68, 1, 0)
			lbl.Position = UDim2.fromOffset(10, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextSize = 12
			lbl.TextColor3 = PALETTE.TextDark
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = cfg.Name or "Toggle"
			lbl.ZIndex = 7
			lbl.Parent = row

			local track = Instance.new("Frame")
			track.Size = UDim2.fromOffset(44, 18)
			track.Position = UDim2.new(1, -54, 0.5, -9)
			track.BorderSizePixel = 0
			track.ZIndex = 7
			track.Parent = row
			createBevel(track, true, 1)

			local thumb = Instance.new("Frame")
			thumb.Size = UDim2.fromOffset(18, 14)
			thumb.BackgroundColor3 = PALETTE.BtnFace
			thumb.BorderSizePixel = 0
			thumb.ZIndex = 8
			thumb.Parent = track
			createBevel(thumb, false, 1)
			addStroke(thumb, PALETTE.BorderOuter, 1)

			local val = cfg.Default == true
			local function render(instant)
				local targetBg = val and PALETTE.SuccessGreen or Color3.fromRGB(145, 140, 134)
				local targetPos = val and UDim2.fromOffset(24, 2) or UDim2.fromOffset(2, 2)
				if instant then
					track.BackgroundColor3 = targetBg
					thumb.Position = targetPos
				else
					tween(track, 0.16, { BackgroundColor3 = targetBg })
					tween(thumb, 0.18, { Position = targetPos }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				end
			end
			render(true)

			row.MouseEnter:Connect(function()
				playSfx("hover")
				tween(row, 0.1, { BackgroundColor3 = PALETTE.CardHover })
			end)
			row.MouseLeave:Connect(function()
				tween(row, 0.12, { BackgroundColor3 = PALETTE.CardFace })
			end)
			row.Activated:Connect(function()
				val = not val
				render(false)
				playSfx(val and "on" or "off")
				if cfg.Callback then cfg.Callback(val) end
			end)

			local api = {
				Set = function(_, v, silent)
					val = v == true
					render(false)
					if not silent and cfg.Callback then cfg.Callback(val) end
				end,
				Get = function() return val end,
			}
			if cfg.Flag then Window.Flags[cfg.Flag] = api end
			return api
		end

		function Tab:AddSlider(cfg)
			cfg = cfg or {}
			local minVal = cfg.Min or 0
			local maxVal = cfg.Max or 100
			local decimals = cfg.Decimals or 0
			local suffix = cfg.Suffix or ""

			local card = Instance.new("Frame")
			card.LayoutOrder = getOrder()
			card.Size = UDim2.new(1, 0, 0, 46)
			card.BackgroundColor3 = PALETTE.CardFace
			card.BorderSizePixel = 0
			card.ZIndex = 6
			card.Parent = sf
			createBevel(card, false, 1)
			addStroke(card, PALETTE.BevelMid, 1)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -82, 0, 18)
			lbl.Position = UDim2.fromOffset(10, 4)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextSize = 12
			lbl.TextColor3 = PALETTE.TextDark
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = cfg.Name or "Slider"
			lbl.ZIndex = 7
			lbl.Parent = card

			local valPill = Instance.new("TextLabel")
			valPill.Size = UDim2.fromOffset(62, 16)
			valPill.Position = UDim2.new(1, -72, 0, 5)
			valPill.BackgroundColor3 = PALETTE.InsetDark
			valPill.BorderSizePixel = 0
			valPill.Font = Enum.Font.Code
			valPill.TextSize = 11
			valPill.TextColor3 = PALETTE.AccentCyan
			valPill.ZIndex = 7
			valPill.Parent = card

			local track = Instance.new("TextButton")
			track.Size = UDim2.new(1, -20, 0, 12)
			track.Position = UDim2.fromOffset(10, 26)
			track.BackgroundColor3 = PALETTE.InsetMid
			track.BorderSizePixel = 0
			track.Text = ""
			track.AutoButtonColor = false
			track.ZIndex = 7
			track.Parent = card
			createBevel(track, true, 1)

			local inner = Instance.new("Frame")
			inner.Size = UDim2.new(1, -4, 1, -4)
			inner.Position = UDim2.fromOffset(2, 2)
			inner.BackgroundTransparency = 1
			inner.ZIndex = 8
			inner.Parent = track

			local fill = Instance.new("Frame")
			fill.Size = UDim2.fromScale(0, 1)
			fill.BackgroundColor3 = PALETTE.HeaderTop
			fill.BorderSizePixel = 0
			fill.ZIndex = 8
			fill.Parent = inner

			local knob = Instance.new("Frame")
			knob.Size = UDim2.fromOffset(10, 16)
			knob.AnchorPoint = Vector2.new(0.5, 0.5)
			knob.Position = UDim2.fromScale(0, 0.5)
			knob.BackgroundColor3 = PALETTE.BtnFace
			knob.BorderSizePixel = 0
			knob.ZIndex = 9
			knob.Parent = inner
			createBevel(knob, false, 1)
			addStroke(knob, PALETTE.BorderOuter, 1)

			local current = math.clamp(cfg.Default or minVal, minVal, maxVal)
			local fmt = (decimals > 0) and ("%." .. decimals .. "f") or "%d"

			local function applyVal(v, fire, smooth)
				current = math.clamp(v, minVal, maxVal)
				local factor = (decimals > 0) and (10 ^ decimals) or 1
				current = math.floor(current * factor + 0.5) / factor
				local pct = (maxVal > minVal) and ((current - minVal) / (maxVal - minVal)) or 0
				valPill.Text = string.format(fmt, current) .. suffix
				if smooth then
					tween(fill, 0.14, { Size = UDim2.fromScale(pct, 1) })
					tween(knob, 0.14, { Position = UDim2.fromScale(pct, 0.5) })
				else
					fill.Size = UDim2.fromScale(pct, 1)
					knob.Position = UDim2.fromScale(pct, 0.5)
				end
				if fire and cfg.Callback then cfg.Callback(current) end
			end
			applyVal(current, false, false)

			local dragging = false
			local function setFromX(xPos)
				local absPos = inner.AbsolutePosition.X
				local absSize = math.max(1, inner.AbsoluteSize.X)
				local pct = math.clamp((xPos - absPos) / absSize, 0, 1)
				applyVal(minVal + (maxVal - minVal) * pct, true, false)
			end

			trackConn(track.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					playSfx("click")
					tween(knob, 0.08, { BackgroundColor3 = PALETTE.AccentGold })
					setFromX(input.Position.X)
				end
			end))
			trackConn(UserInputService.InputEnded:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					dragging = false
					tween(knob, 0.12, { BackgroundColor3 = PALETTE.BtnFace })
				end
			end))
			trackConn(UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					setFromX(input.Position.X)
				end
			end))

			local api = {
				Set = function(_, v, silent) applyVal(v, not silent, true) end,
				Get = function() return current end,
			}
			if cfg.Flag then Window.Flags[cfg.Flag] = api end
			return api
		end

		function Tab:AddButton(cfg)
			cfg = cfg or {}
			local isRed = cfg.Primary == true
			local baseCol = isRed and PALETTE.BtnPressedRed or PALETTE.BtnFace
			local hoverCol = isRed and PALETTE.HeaderTop or PALETTE.BtnHover
			local txtCol = isRed and PALETTE.TextLight or PALETTE.TextDark

			local btn = Instance.new("TextButton")
			btn.LayoutOrder = getOrder()
			btn.Size = UDim2.new(1, 0, 0, 30)
			btn.BackgroundColor3 = baseCol
			btn.BorderSizePixel = 0
			btn.Font = Enum.Font.GothamBold
			btn.TextSize = 12
			btn.TextColor3 = txtCol
			btn.Text = cfg.Name or "Button"
			btn.AutoButtonColor = false
			btn.ZIndex = 6
			btn.Parent = sf
			local bev = createBevel(btn, false, 2, isRed and Color3.fromRGB(235, 110, 110) or PALETTE.BevelLight, isRed and PALETTE.BtnPressedRedDark or PALETTE.BevelDark)
			addStroke(btn, PALETTE.BorderOuter, 1)

			btn.MouseEnter:Connect(function()
				playSfx("hover")
				tween(btn, 0.1, { BackgroundColor3 = hoverCol })
			end)
			btn.MouseLeave:Connect(function()
				bev.setPressed(false)
				tween(btn, 0.12, { BackgroundColor3 = baseCol })
			end)
			btn.MouseButton1Down:Connect(function()
				bev.setPressed(true)
				playSfx("click")
			end)
			btn.MouseButton1Up:Connect(function() bev.setPressed(false) end)
			btn.Activated:Connect(function()
				if cfg.Callback then cfg.Callback(btn) end
			end)

			return {
				SetText = function(_, text) btn.Text = tostring(text or "") end,
				Button = btn,
			}
		end

		function Tab:AddDropdown(cfg)
			cfg = cfg or {}
			local items = (type(cfg.Items) == "table" and #cfg.Items > 0) and cfg.Items or { "None" }
			local labelText = cfg.Name or "Option"

			local card = Instance.new("Frame")
			card.LayoutOrder = getOrder()
			card.Size = UDim2.new(1, 0, 0, 34)
			card.BackgroundColor3 = PALETTE.CardFace
			card.BorderSizePixel = 0
			card.ZIndex = 6
			card.Parent = sf
			createBevel(card, false, 1)
			addStroke(card, PALETTE.BevelMid, 1)

			local prev = Instance.new("TextButton")
			prev.Size = UDim2.fromOffset(26, 24)
			prev.Position = UDim2.fromOffset(5, 5)
			prev.BackgroundColor3 = PALETTE.BtnFace
			prev.BorderSizePixel = 0
			prev.Font = Enum.Font.Code
			prev.TextSize = 14
			prev.TextColor3 = PALETTE.TextDark
			prev.Text = "<"
			prev.AutoButtonColor = false
			prev.ZIndex = 7
			prev.Parent = card
			createBevel(prev, false, 1)
			addStroke(prev, PALETTE.BorderOuter, 1)

			local nextBtn = Instance.new("TextButton")
			nextBtn.Size = UDim2.fromOffset(26, 24)
			nextBtn.Position = UDim2.new(1, -31, 0, 5)
			nextBtn.BackgroundColor3 = PALETTE.BtnFace
			nextBtn.BorderSizePixel = 0
			nextBtn.Font = Enum.Font.Code
			nextBtn.TextSize = 14
			nextBtn.TextColor3 = PALETTE.TextDark
			nextBtn.Text = ">"
			nextBtn.AutoButtonColor = false
			nextBtn.ZIndex = 7
			nextBtn.Parent = card
			createBevel(nextBtn, false, 1)
			addStroke(nextBtn, PALETTE.BorderOuter, 1)

			local valLbl = Instance.new("TextLabel")
			valLbl.Size = UDim2.new(1, -72, 1, 0)
			valLbl.Position = UDim2.fromOffset(36, 0)
			valLbl.BackgroundTransparency = 1
			valLbl.Font = Enum.Font.Code
			valLbl.TextSize = 11
			valLbl.TextColor3 = PALETTE.TextDark
			valLbl.TextTruncate = Enum.TextTruncate.AtEnd
			valLbl.ZIndex = 7
			valLbl.Parent = card

			local idx = 1
			if type(cfg.Default) == "number" then
				idx = math.clamp(cfg.Default, 1, #items)
			elseif type(cfg.Default) == "string" then
				for i, v in ipairs(items) do
					if tostring(v) == cfg.Default then idx = i break end
				end
			end

			local function render()
				valLbl.Text = string.format("%s: %s", string.upper(labelText), tostring(items[idx]))
			end
			render()

			prev.Activated:Connect(function()
				playSfx("click")
				idx = ((idx - 2) % #items) + 1
				render()
				if cfg.Callback then cfg.Callback(items[idx], idx) end
			end)
			nextBtn.Activated:Connect(function()
				playSfx("click")
				idx = (idx % #items) + 1
				render()
				if cfg.Callback then cfg.Callback(items[idx], idx) end
			end)

			local api = {
				Set = function(_, valueOrIdx, silent)
					if type(valueOrIdx) == "number" then
						idx = math.clamp(valueOrIdx, 1, #items)
					else
						for i, v in ipairs(items) do
							if v == valueOrIdx then idx = i break end
						end
					end
					render()
					if not silent and cfg.Callback then cfg.Callback(items[idx], idx) end
				end,
				Refresh = function(_, newItems, keepSelection)
					items = (type(newItems) == "table" and #newItems > 0) and newItems or { "None" }
					if not keepSelection then idx = 1 else idx = math.clamp(idx, 1, #items) end
					render()
				end,
				Get = function() return items[idx], idx end,
			}
			if cfg.Flag then Window.Flags[cfg.Flag] = api end
			return api
		end
		Tab.AddSelector = Tab.AddDropdown

		function Tab:AddKeybind(cfg)
			cfg = cfg or {}
			local currentKey = cfg.Default or Enum.KeyCode.Unknown
			local listening = false

			local row = Instance.new("Frame")
			row.LayoutOrder = getOrder()
			row.Size = UDim2.new(1, 0, 0, 32)
			row.BackgroundColor3 = PALETTE.CardFace
			row.BorderSizePixel = 0
			row.ZIndex = 6
			row.Parent = sf
			createBevel(row, false, 1)
			addStroke(row, PALETTE.BevelMid, 1)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -110, 1, 0)
			lbl.Position = UDim2.fromOffset(10, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextSize = 12
			lbl.TextColor3 = PALETTE.TextDark
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = cfg.Name or "Keybind"
			lbl.ZIndex = 7
			lbl.Parent = row

			local bindBtn = Instance.new("TextButton")
			bindBtn.Size = UDim2.fromOffset(92, 22)
			bindBtn.Position = UDim2.new(1, -100, 0.5, -11)
			bindBtn.BackgroundColor3 = PALETTE.InsetDark
			bindBtn.BorderSizePixel = 0
			bindBtn.Font = Enum.Font.Code
			bindBtn.TextSize = 11
			bindBtn.TextColor3 = PALETTE.AccentCyan
			bindBtn.Text = (currentKey == Enum.KeyCode.Unknown) and "[NONE]" or ("[" .. currentKey.Name .. "]")
			bindBtn.AutoButtonColor = false
			bindBtn.ZIndex = 7
			bindBtn.Parent = row
			createBevel(bindBtn, true, 1)

			bindBtn.Activated:Connect(function()
				playSfx("click")
				listening = true
				bindBtn.TextColor3 = PALETTE.AccentGold
				bindBtn.Text = "[...]"
			end)

			local entry = {
				getKey = function() return currentKey end,
				isListening = function() return listening end,
				setKey = function(k)
					listening = false
					currentKey = k
					bindBtn.TextColor3 = PALETTE.AccentCyan
					bindBtn.Text = (currentKey == Enum.KeyCode.Unknown) and "[NONE]" or ("[" .. currentKey.Name .. "]")
					if cfg.ChangedCallback then cfg.ChangedCallback(currentKey) end
				end,
				fire = function()
					if cfg.Callback then cfg.Callback(currentKey) end
				end,
			}
			table.insert(keybindEntries, entry)

			local api = {
				Set = function(_, k) entry.setKey(k) end,
				Get = function() return currentKey end,
			}
			if cfg.Flag then Window.Flags[cfg.Flag] = api end
			return api
		end

		function Tab:AddTextbox(cfg)
			cfg = cfg or {}
			local card = Instance.new("Frame")
			card.LayoutOrder = getOrder()
			card.Size = UDim2.new(1, 0, 0, 34)
			card.BackgroundColor3 = PALETTE.CardFace
			card.BorderSizePixel = 0
			card.ZIndex = 6
			card.Parent = sf
			createBevel(card, false, 1)
			addStroke(card, PALETTE.BevelMid, 1)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0.45, -10, 1, 0)
			lbl.Position = UDim2.fromOffset(10, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextSize = 12
			lbl.TextColor3 = PALETTE.TextDark
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = cfg.Name or "Input"
			lbl.ZIndex = 7
			lbl.Parent = card

			local box = Instance.new("TextBox")
			box.Size = UDim2.new(0.55, -10, 0, 22)
			box.Position = UDim2.new(0.45, 2, 0.5, -11)
			box.BackgroundColor3 = PALETTE.InsetDark
			box.BorderSizePixel = 0
			box.Font = Enum.Font.Code
			box.TextSize = 11
			box.TextColor3 = PALETTE.TextLight
			box.PlaceholderColor3 = PALETTE.TextMutedLight
			box.PlaceholderText = cfg.Placeholder or "Type here..."
			box.Text = cfg.Default or ""
			box.ClearTextOnFocus = (cfg.ClearOnFocus == true)
			box.ZIndex = 7
			box.Parent = card
			createBevel(box, true, 1)

			box.FocusLost:Connect(function(enterPressed)
				if cfg.Callback then cfg.Callback(box.Text, enterPressed) end
			end)

			local api = {
				Set = function(_, text) box.Text = tostring(text or "") end,
				Get = function() return box.Text end,
			}
			if cfg.Flag then Window.Flags[cfg.Flag] = api end
			return api
		end

		return Tab
	end

	-- Built-in Start Menu entries
	if showTip then
		Window:AddStartMenuItem("Tip of the Day", false, function()
			selectTab("__tip", false)
		end)
	end
	Window:AddStartMenuItem(sfxEnabled and "SFX: ON (Click to Mute)" or "SFX: OFF (Click to Unmute)", false, function(btn)
		sfxEnabled = not sfxEnabled
		btn.Text = sfxEnabled and "SFX: ON (Click to Mute)" or "SFX: OFF (Click to Unmute)"
		if sfxEnabled then playSfx("on") end
	end)
	Window:AddStartMenuItem("Unload " .. winTitle, true, function()
		local tw = tween(MainFrame, 0.16, { Size = UDim2.fromOffset(currentW, 0) })
		tw.Completed:Connect(function() Window:Destroy() end)
	end)

	-- Caption Buttons
	local function setMinimized(m)
		minimized = m
		if not minimized then
			Body.Visible = true
			Taskbar.Visible = true
		end
		local targetH = minimized and COLLAPSED_H or currentH
		local tw = tween(MainFrame, 0.22, { Size = UDim2.fromOffset(currentW, targetH) })
		tw.Completed:Connect(function()
			if minimized and MainFrame and MainFrame.Parent then
				Body.Visible = false
				Taskbar.Visible = false
			end
			if MainFrame and MainFrame.Parent then
				clampWindowToScreen(MainFrame, ScreenGui, MainScale)
			end
		end)
	end

	MinBtn.Activated:Connect(function()
		if startMenuOpen then setStartMenu(false) end
		setMinimized(not minimized)
	end)

	MaxBtn.Activated:Connect(function()
		if minimized then setMinimized(false) return end
		maximized = not maximized
		if maximized then
			savedSizePos = { w = currentW, h = currentH, pos = MainFrame.Position }
			currentW, currentH = 790, 550
			tween(MainFrame, 0.22, { Size = UDim2.fromOffset(currentW, currentH) })
		elseif savedSizePos then
			currentW, currentH = savedSizePos.w, savedSizePos.h
			tween(MainFrame, 0.22, { Size = UDim2.fromOffset(currentW, currentH), Position = savedSizePos.pos })
		end
		task.delay(0.24, function()
			if uiAlive and MainFrame and MainFrame.Parent then
				clampWindowToScreen(MainFrame, ScreenGui, MainScale)
			end
		end)
	end)

	CloseBtn.Activated:Connect(function()
		local tw = tween(MainFrame, 0.16, { Size = UDim2.fromOffset(currentW, 0) })
		tw.Completed:Connect(function() Window:Destroy() end)
	end)

	-- FPS, Ping & Clock
	local frameCount, lastSample = 0, os.clock()
	trackConn(RunService.RenderStepped:Connect(function()
		if not uiAlive then return end
		frameCount += 1
		local now = os.clock()
		if now - lastSample >= 0.25 then
			local fps = math.floor(frameCount / (now - lastSample) + 0.5)
			frameCount = 0
			lastSample = now
			local ping = 0
			pcall(function()
				ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
			end)
			HeaderPerf.Text = string.format("%d FPS | %dms", fps, ping)
			ClockLbl.Text = os.date("%H:%M")
		end
	end))

	trackConn(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if not uiAlive or not MainScale or not MainScale.Parent then return end
		MainScale.Scale = computeAutoScale()
		task.defer(function()
			if uiAlive and MainFrame and MainFrame.Parent then
				clampWindowToScreen(MainFrame, ScreenGui, MainScale)
			end
		end)
	end))

	trackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not uiAlive then return end
		if input.UserInputType == Enum.UserInputType.Keyboard then
			for _, kb in ipairs(keybindEntries) do
				if kb.isListening() then
					if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
						kb.setKey(Enum.KeyCode.Unknown)
					else
						kb.setKey(input.KeyCode)
					end
					return
				end
			end
		end
		if gameProcessed then return end
		if input.KeyCode == toggleKey then
			Window:Toggle()
		else
			for _, kb in ipairs(keybindEntries) do
				if kb.getKey() == input.KeyCode then
					kb.fire()
				end
			end
		end
	end))

	-- Boot Animation
	playSfx("boot")
	tween(MainFrame, 0.28, { Size = UDim2.fromOffset(DEFAULT_W, DEFAULT_H) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	return Window
end

return SmileOS
