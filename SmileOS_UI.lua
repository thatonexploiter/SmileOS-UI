--[[
	SmileOS 2.0 // Classic Dark UI Library
	Tactile Bevel Chrome, Reactive Pixel Mascot & Subtle Terminal Readouts
	Single-Window UI Library for PC & Mobile Roblox Executors
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")

local SmileOS = {}
SmileOS.__index = SmileOS
SmileOS.Version = "2.1.0"

--------------------------------------------------------------------------------
-- THEME PRESETS & DARK CLASSIC CHROME
--------------------------------------------------------------------------------
local ThemeOrder = { "Crimson 2.0", "VGUI Olive", "Cobalt 95", "Amber BIOS", "Phosphor" }
local AnimOrder = { "Shade", "Wireframe", "CRT" }

local ThemePresets = {
	["Crimson 2.0"] = {
		HeaderA = Color3.fromRGB(112, 22, 28),
		HeaderB = Color3.fromRGB(168, 36, 46),
		HeaderText = Color3.fromRGB(245, 245, 248),
		Accent = Color3.fromRGB(178, 38, 48),
		AccentText = Color3.fromRGB(255, 255, 255),
		Glow = Color3.fromRGB(235, 92, 98),
	},
	["VGUI Olive"] = {
		HeaderA = Color3.fromRGB(58, 68, 52),
		HeaderB = Color3.fromRGB(78, 92, 68),
		HeaderText = Color3.fromRGB(228, 236, 218),
		Accent = Color3.fromRGB(142, 168, 86),
		AccentText = Color3.fromRGB(20, 24, 16),
		Glow = Color3.fromRGB(182, 206, 118),
	},
	["Cobalt 95"] = {
		HeaderA = Color3.fromRGB(24, 48, 96),
		HeaderB = Color3.fromRGB(42, 82, 152),
		HeaderText = Color3.fromRGB(240, 246, 255),
		Accent = Color3.fromRGB(52, 108, 196),
		AccentText = Color3.fromRGB(255, 255, 255),
		Glow = Color3.fromRGB(110, 178, 255),
	},
	["Amber BIOS"] = {
		HeaderA = Color3.fromRGB(108, 58, 12),
		HeaderB = Color3.fromRGB(158, 90, 22),
		HeaderText = Color3.fromRGB(255, 242, 218),
		Accent = Color3.fromRGB(196, 114, 28),
		AccentText = Color3.fromRGB(255, 250, 238),
		Glow = Color3.fromRGB(242, 176, 68),
	},
	["Phosphor"] = {
		HeaderA = Color3.fromRGB(22, 68, 42),
		HeaderB = Color3.fromRGB(36, 108, 66),
		HeaderText = Color3.fromRGB(226, 250, 234),
		Accent = Color3.fromRGB(46, 148, 84),
		AccentText = Color3.fromRGB(245, 255, 248),
		Glow = Color3.fromRGB(92, 226, 136),
	},
}

local Chrome = {
	Face = Color3.fromRGB(42, 44, 50),
	FaceLight = Color3.fromRGB(54, 57, 65),
	FaceDark = Color3.fromRGB(32, 34, 39),
	Panel = Color3.fromRGB(34, 36, 42),
	Rail = Color3.fromRGB(30, 32, 37),
	Well = Color3.fromRGB(20, 22, 26),
	BevelLight = Color3.fromRGB(82, 86, 96),
	BevelMidLight = Color3.fromRGB(58, 61, 69),
	BevelDark = Color3.fromRGB(22, 23, 28),
	BevelShadow = Color3.fromRGB(11, 12, 15),
	Text = Color3.fromRGB(228, 230, 236),
	MutedText = Color3.fromRGB(142, 146, 158),
	Danger = Color3.fromRGB(214, 68, 74),
	Success = Color3.fromRGB(78, 204, 112),
	Warning = Color3.fromRGB(230, 168, 56),
}

local DEFAULT_SOUNDS = {
	Click = "rbxasset://sounds/button.wav",
	Toggle = "rbxasset://sounds/clickfast.mp3",
	Notify = "rbxasset://sounds/electronicpingshort.wav",
	Error = "rbxasset://sounds/bass.mp3",
}

--------------------------------------------------------------------------------
-- 16x16 PIXEL ICONS (RUN-LENGTH MERGED)
--------------------------------------------------------------------------------
local PixelIcons = {
	smile_idle = {
		p = { K = Color3.fromRGB(14, 14, 18), Y = Color3.fromRGB(248, 204, 62), W = Color3.fromRGB(255, 238, 154), R = Color3.fromRGB(212, 52, 62) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYWWWWYYYYK..",
			".KYWWYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KYYYYKKYYKKYYYYK",
			"KYYYYKKYYKKYYYYK",
			"KYYYYKKYYKKYYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYRYYYYYYYYRYYK",
			"KYYYKKYYYYKKYYYK",
			".KYYYYKKKKYYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	smile_blink = {
		p = { K = Color3.fromRGB(14, 14, 18), Y = Color3.fromRGB(248, 204, 62), W = Color3.fromRGB(255, 238, 154), R = Color3.fromRGB(212, 52, 62) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYWWWWYYYYK..",
			".KYWWYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KYYYYYYYYYYYYYYK",
			"KYYYKKKYYKKKYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYRYYYYYYYYRYYK",
			"KYYYKKYYYYKKYYYK",
			".KYYYYKKKKYYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	smile_happy = {
		p = { K = Color3.fromRGB(14, 14, 18), Y = Color3.fromRGB(248, 204, 62), W = Color3.fromRGB(255, 238, 154), R = Color3.fromRGB(224, 58, 70), P = Color3.fromRGB(255, 130, 145) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYWWWWYYYYK..",
			".KYWWYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KYYYYKYYYYKYYYYK",
			"KYYYKYKYYKYKYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYPYYYYYYYYPYYK",
			"KYYYKKKKKKKKYYYK",
			"KYYYYKRRRRKYYYYK",
			".KYYYYKKKKYYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	smile_cool = {
		p = { K = Color3.fromRGB(14, 14, 18), Y = Color3.fromRGB(248, 204, 62), B = Color3.fromRGB(28, 30, 38), C = Color3.fromRGB(110, 215, 245) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYYYYYYYYYK..",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KBBBBBBBBBBBBBBK",
			"KBCBBBKYYKBCBBBK",
			"KBBBBBKYYKBBBBBK",
			"KYYKKKYYYYKKKYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYYYYYYYKKYYK",
			".KYYYYKKKKKYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	smile_uhoh = {
		p = { K = Color3.fromRGB(14, 14, 18), Y = Color3.fromRGB(248, 196, 72), R = Color3.fromRGB(212, 52, 62) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYYYYYYYYYK..",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KYYKYKYYYYKYKYYK",
			"KYYYKYKYYKYKYYYK",
			"KYYKYKYYYYKYKYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYYYKKYYYYYYK",
			"KYYYYKRRRRKYYYYK",
			".KYYYYKKKKYYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	core = {
		p = { K = Color3.fromRGB(16, 16, 20), G = Color3.fromRGB(130, 136, 150), R = Color3.fromRGB(196, 44, 52), C = Color3.fromRGB(78, 208, 232) },
		r = {
			"....K..KK..K....",
			"....K..KK..K....",
			"..KKKKKKKKKKKK..",
			"..KGGGGGGGGGGK..",
			"KKKGRRRRRRRRGKKK",
			"..KGRCCCCCCRGK..",
			"KKKGRCCCCCCRGKKK",
			"..KGRCCCCCCRGK..",
			"KKKGRCCCCCCRGKKK",
			"..KGRRRRRRRRGK..",
			"..KGGGGGGGGGGK..",
			"..KKKKKKKKKKKK..",
			"....K..KK..K....",
			"....K..KK..K....",
			"................",
			"................",
		},
	},
	physics = {
		p = { K = Color3.fromRGB(16, 16, 20), C = Color3.fromRGB(72, 188, 235), R = Color3.fromRGB(205, 52, 60) },
		r = {
			"......CCCC......",
			"....CC....CC....",
			"...C........C...",
			"..C....KK....C..",
			".C....KRRK....C.",
			".C...KRRRRK...C.",
			"C...KRRRRRRK...C",
			"C...KRRRRRRK...C",
			".C...KRRRRK...C.",
			".C....KRRK....C.",
			"..C....KK....C..",
			"...C........C...",
			"....CC....CC....",
			"......CCCC......",
			"................",
			"................",
		},
	},
	target = {
		p = { K = Color3.fromRGB(16, 16, 20), R = Color3.fromRGB(205, 48, 58) },
		r = {
			".......KK.......",
			"......KRRK......",
			"....KKRRRRKK....",
			"...KRR....RRK...",
			"..KR........RK..",
			"..KR...KK...RK..",
			".KR...KRRK...RK.",
			"KKR...KRRK...RKK",
			".KR....KK....RK.",
			"..KR........RK..",
			"..KRR......RRK..",
			"...KRR....RRK...",
			"....KKRRRRKK....",
			"......KRRK......",
			".......KK.......",
			"................",
		},
	},
	visual = {
		p = { K = Color3.fromRGB(16, 16, 20), G = Color3.fromRGB(154, 160, 174), B = Color3.fromRGB(20, 30, 42), C = Color3.fromRGB(80, 218, 178) },
		r = {
			"................",
			".KKKKKKKKKKKKKK.",
			".KGGGGGGGGGGGGK.",
			".KGBBBBBBBBBBGK.",
			".KGBCCCCCCCCBGK.",
			".KGBCBBBBBBCBGK.",
			".KGBCBCCCCBCBGK.",
			".KGBCBBBBBBCBGK.",
			".KGBBBBBBBBBBGK.",
			".KGGGGGGGGGGGGK.",
			".KKKKKKKKKKKKKK.",
			".....KKKKKK.....",
			"....KGGGGGGK....",
			"...KKKKKKKKKK...",
			"................",
			"................",
		},
	},
	settings = {
		p = { K = Color3.fromRGB(16, 16, 20), G = Color3.fromRGB(142, 148, 160), L = Color3.fromRGB(205, 210, 220) },
		r = {
			"......KKKK......",
			"......KLLK......",
			"..KK..KGGK..KK..",
			".KLLKKKGGKKKLLK.",
			".KGGGGGGGGGGGGK.",
			"...KGGKKKKGGK...",
			"KKKGGK....KGGKKK",
			"KLLGGK....KGGLLK",
			"KKKGGK....KGGKKK",
			"...KGGKKKKGGK...",
			".KGGGGGGGGGGGGK.",
			".KLLKKKGGKKKLLK.",
			"..KK..KGGK..KK..",
			"......KLLK......",
			"......KKKK......",
			"................",
		},
	},
	bolt = {
		p = { K = Color3.fromRGB(16, 16, 20), Y = Color3.fromRGB(252, 202, 52), O = Color3.fromRGB(228, 132, 28) },
		r = {
			"........KKKKK...",
			".......KYYYYK...",
			"......KYYYYK....",
			".....KYYYYK.....",
			"....KYYYYK......",
			"...KYYYYKKKKKK..",
			"...KYYYYYYYYYK..",
			"....KKKKKOOOK...",
			"........KOOOK...",
			".......KOOOK....",
			"......KOOOK.....",
			".....KOOOK......",
			"....KOOOK.......",
			"....KKKK........",
			"................",
			"................",
		},
	},
	code = {
		p = { K = Color3.fromRGB(14, 16, 20), G = Color3.fromRGB(82, 226, 122), B = Color3.fromRGB(154, 160, 172) },
		r = {
			".BBBBBBBBBBBBBB.",
			".BKKKKKKKKKKKKB.",
			".BKGGGGGGGGGGKB.",
			".BKKKKKKKKKKKKB.",
			".BKGGKKKKKKKKKB.",
			".BKKKGGKKKKKKKB.",
			".BKKKKKGGKKKKKB.",
			".BKKKGGKKKKKKKB.",
			".BKGGKKKGGGGKKB.",
			".BKKKKKKKKKKKKB.",
			".BKKKKKKKKKKKKB.",
			".BBBBBBBBBBBBBB.",
			"................",
			"................",
			"................",
			"................",
		},
	},
	info = {
		p = { K = Color3.fromRGB(16, 20, 30), B = Color3.fromRGB(56, 120, 212), W = Color3.fromRGB(245, 248, 255) },
		r = {
			"....KKKKKKKK....",
			"..KKBBBBBBBBKK..",
			".KBBBBWWWWBBBBK.",
			".KBBBBWWWWBBBBK.",
			"KBBBBBBBBBBBBBBK",
			"KBBBBBWWWWBBBBBK",
			"KBBBBBBWWWBBBBBK",
			"KBBBBBBWWWBBBBBK",
			"KBBBBBBWWWBBBBBK",
			"KBBBBBBWWWBBBBBK",
			".KBBBBWWWWWBBBK.",
			".KBBBBBBBBBBBBK.",
			"..KKBBBBBBBBKK..",
			"....KKKKKKKK....",
			"................",
			"................",
		},
	},
	warning = {
		p = { K = Color3.fromRGB(20, 18, 12), Y = Color3.fromRGB(242, 194, 52), R = Color3.fromRGB(210, 48, 48) },
		r = {
			".......KK.......",
			"......KYYK......",
			".....KYYYYK.....",
			"....KYYKKYYK....",
			"....KYYKKYYK....",
			"...KYYYKKYYYK...",
			"...KYYYKKYYYK...",
			"..KYYYYKKYYYYK..",
			"..KYYYYKKYYYYK..",
			".KYYYYYYYYYYYYK.",
			".KYYYYYKKYYYYYK.",
			"KYYYYYYKKYYYYYYK",
			"KYYYYYYYYYYYYYYK",
			"KKKKKKKKKKKKKKKK",
			"................",
			"................",
		},
	},
}
PixelIcons.terminal = PixelIcons.code
PixelIcons.smile = PixelIcons.smile_idle

--------------------------------------------------------------------------------
-- UTILITIES & 3D BEVEL ENGINE
--------------------------------------------------------------------------------
local Util = {}

function Util.SafeParent()
	local ok, hui = pcall(function()
		return gethui and gethui()
	end)
	if ok and hui then
		return hui
	end
	local okCore = pcall(function()
		return CoreGui.Name
	end)
	if okCore then
		return CoreGui
	end
	local lp = Players.LocalPlayer
	return lp and lp:WaitForChild("PlayerGui")
end

function Util.GetRegistry()
	local ok, env = pcall(function()
		return getgenv and getgenv()
	end)
	if ok and type(env) == "table" then
		return env
	end
	return _G
end

function Util.Create(className, props, children)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			inst[k] = v
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	return inst
end

function Util.Tween(inst, duration, props, style, dir)
	if not inst or not inst.Parent then
		return nil
	end
	local info = TweenInfo.new(
		duration or 0.14,
		style or Enum.EasingStyle.Quad,
		dir or Enum.EasingDirection.Out
	)
	local tw = TweenService:Create(inst, info, props)
	tw:Play()
	return tw
end

function Util.OnTweenDone(tw, fn)
	if not tw then
		fn()
		return
	end
	local conn
	conn = tw.Completed:Connect(function()
		conn:Disconnect()
		fn()
	end)
end

function Util.DrawPixelIcon(parent, iconName, sizePx, zIndex)
	local def = PixelIcons[iconName] or PixelIcons.core
	local holder = Util.Create("Frame", {
		Name = "Icon_" .. tostring(iconName),
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(sizePx or 16, sizePx or 16),
		ZIndex = zIndex or 1,
		Parent = parent,
	})
	for y, row in ipairs(def.r) do
		local x = 1
		local len = #row
		while x <= len do
			local ch = row:sub(x, x)
			local col = def.p[ch]
			if col then
				local run = 1
				while (x + run) <= len and row:sub(x + run, x + run) == ch do
					run += 1
				end
				Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = col,
					Position = UDim2.new((x - 1) / 16, 0, (y - 1) / 16, 0),
					Size = UDim2.new(run / 16, 0, 1 / 16, 0),
					ZIndex = zIndex or 1,
					Parent = holder,
				})
				x += run
			else
				x += 1
			end
		end
	end
	return holder
end

function Util.MakeBevel(parent, sunken, zBase)
	local z = (zBase or parent.ZIndex or 1) + 1
	local tlOuter = sunken and Chrome.BevelShadow or Chrome.BevelLight
	local brOuter = sunken and Chrome.BevelLight or Chrome.BevelShadow
	local tlInner = sunken and Chrome.BevelDark or Chrome.BevelMidLight
	local brInner = sunken and Chrome.BevelMidLight or Chrome.BevelDark

	local edges = {
		topO = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = tlOuter, Size = UDim2.new(1, 0, 0, 1), ZIndex = z, Parent = parent }),
		leftO = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = tlOuter, Size = UDim2.new(0, 1, 1, 0), ZIndex = z, Parent = parent }),
		botO = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = brOuter, Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1), ZIndex = z, Parent = parent }),
		rightO = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = brOuter, Position = UDim2.new(1, -1, 0, 0), Size = UDim2.new(0, 1, 1, 0), ZIndex = z, Parent = parent }),

		topI = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = tlInner, Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 0, 1), ZIndex = z, Parent = parent }),
		leftI = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = tlInner, Position = UDim2.fromOffset(1, 1), Size = UDim2.new(0, 1, 1, -2), ZIndex = z, Parent = parent }),
		botI = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = brInner, Position = UDim2.new(0, 1, 1, -2), Size = UDim2.new(1, -2, 0, 1), ZIndex = z, Parent = parent }),
		rightI = Util.Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = brInner, Position = UDim2.new(1, -2, 0, 1), Size = UDim2.new(0, 1, 1, -2), ZIndex = z, Parent = parent }),
	}

	local obj = { _sunken = sunken, _edges = edges }
	function obj:SetSunken(isSunken)
		self._sunken = isSunken
		local tlo = isSunken and Chrome.BevelShadow or Chrome.BevelLight
		local bro = isSunken and Chrome.BevelLight or Chrome.BevelShadow
		local tli = isSunken and Chrome.BevelDark or Chrome.BevelMidLight
		local bri = isSunken and Chrome.BevelMidLight or Chrome.BevelDark
		edges.topO.BackgroundColor3 = tlo
		edges.leftO.BackgroundColor3 = tlo
		edges.botO.BackgroundColor3 = bro
		edges.rightO.BackgroundColor3 = bro
		edges.topI.BackgroundColor3 = tli
		edges.leftI.BackgroundColor3 = tli
		edges.botI.BackgroundColor3 = bri
		edges.rightI.BackgroundColor3 = bri
	end
	return obj
end

function Util.AttachPress(button, bevel, contentFrame, ui, isDanger)
	local basePos = contentFrame and contentFrame.Position or nil
	local pressed = false
	local function setPressed(state)
		if pressed == state then
			return
		end
		pressed = state
		if bevel then
			bevel:SetSunken(state)
		end
		if contentFrame and basePos then
			if state then
				contentFrame.Position = UDim2.new(basePos.X.Scale, basePos.X.Offset + 1, basePos.Y.Scale, basePos.Y.Offset + 1)
			else
				contentFrame.Position = basePos
			end
		end
	end

	button.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			setPressed(true)
			if ui and isDanger then
				ui:_SetMascotMood("uhoh", 0.9)
			end
		end
	end)
	button.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			setPressed(false)
		end
	end)
	button.MouseLeave:Connect(function()
		setPressed(false)
	end)
end

function Util.FormatPing()
	local ok, ms = pcall(function()
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	if ok and type(ms) == "number" then
		return math.max(0, math.floor(ms + 0.5))
	end
	return 0
end

--------------------------------------------------------------------------------
-- WINDOW CONSTRUCTOR: SmileOS:CreateWindow(config)
--------------------------------------------------------------------------------
function SmileOS:CreateWindow(config)
	config = type(config) == "table" and config or {}
	local guiName = config.GuiName or "SMILEOS_UI_LIB"
	local reg = Util.GetRegistry()
	local regKey = "__SMILEOS_ACTIVE__" .. guiName
	if reg[regKey] and type(reg[regKey].Destroy) == "function" then
		pcall(function()
			reg[regKey]:Destroy()
		end)
	end

	local win = setmetatable({}, SmileOS)
	win.Title = config.Title or "SmileOS 2.0"
	win.Subtitle = config.Subtitle or "VGUI // CORE"
	win.Icon = config.Icon or "core"
	win.GuiName = guiName
	win.ToggleKey = config.ToggleKey ~= nil and config.ToggleKey or Enum.KeyCode.RightShift
	win.SFXEnabled = config.SFX ~= false
	win.SoundIds = config.Sounds or DEFAULT_SOUNDS
	win.MascotEnabled = config.Mascot ~= false
	win.OnUnload = config.OnUnload
	win.Flags = {}
	win.Visible = false

	win._Destroyed = false
	win._Minimized = false
	win._Maximized = false
	win._Connections = {}
	win._Tabs = {}
	win._ActiveTab = nil
	win._ThemeName = ThemePresets[config.Theme] and config.Theme or "Crimson 2.0"
	win._AnimStyle = table.find(AnimOrder, config.AnimStyle) and config.AnimStyle or "Shade"
	win._ThemeBindings = { Accents = {}, Gradients = {} }
	win._FPS = 60
	win._MascotMood = "idle"
	win._MascotResetAt = 0
	win._MascotHooks = {}
	win._ManualScale = nil
	win._Sounds = {}
	win._ActivePopup = nil
	win._ModalBlocker = nil
	win._IntroSkipped = false

	function win:_Track(conn)
		if conn then
			table.insert(self._Connections, conn)
		end
		return conn
	end

	function win:GetTheme()
		return ThemePresets[self._ThemeName] or ThemePresets["Crimson 2.0"]
	end

	local parentGui = Util.SafeParent()
	local screenGui = Util.Create("ScreenGui", {
		Name = guiName,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = config.DisplayOrder or 50,
		Parent = parentGui,
	})
	win.ScreenGui = screenGui

	local rootFrame = Util.Create("Frame", {
		Name = "Root",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Parent = screenGui,
	})
	win.Root = rootFrame

	local uiScale = Util.Create("UIScale", {
		Name = "AutoScale",
		Scale = 1,
		Parent = rootFrame,
	})
	win._UIScale = uiScale

	local function getViewport()
		local cam = workspace.CurrentCamera
		return cam and cam.ViewportSize or Vector2.new(1280, 720)
	end

	local function computeAutoScale()
		if win._ManualScale then
			return win._ManualScale
		end
		local vp = getViewport()
		local minDim = math.min(vp.X, vp.Y)
		if minDim <= 360 then
			return 0.76
		elseif minDim <= 460 then
			return 0.84
		elseif minDim <= 600 then
			return 0.92
		elseif vp.X >= 2200 then
			return 1.15
		end
		return 1
	end

	function win:GetScale()
		return uiScale.Scale
	end

	function win:GetSafeTop()
		local ok, topInset = pcall(function()
			return GuiService:GetGuiInset()
		end)
		local rawY = (ok and topInset) and topInset.Y or 48
		return math.max(12, math.floor(rawY / self:GetScale()) + 8)
	end

	function win:GetVirtualSize()
		local vp = getViewport()
		local s = self:GetScale()
		return Vector2.new(vp.X / s, vp.Y / s)
	end

	-- Layers (Active = false so gameplay mouse/touch passes right through)
	local overlayLayer = Util.Create("Frame", {
		Name = "OverlayLayer",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 200,
		Parent = rootFrame,
	})

	local toastLayer = Util.Create("Frame", {
		Name = "ToastLayer",
		Active = false,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -14),
		Size = UDim2.fromOffset(286, 320),
		ZIndex = 300,
		Parent = rootFrame,
	})
	Util.Create("UIListLayout", {
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = toastLayer,
	})

	-- Sound Engine
	local sndFolder = Util.Create("Folder", { Name = "SmileOS_SFX", Parent = screenGui })
	for name, id in pairs(win.SoundIds) do
		pcall(function()
			local s = Instance.new("Sound")
			s.Name = name
			s.SoundId = id
			s.Volume = 0.25
			s.Parent = sndFolder
			win._Sounds[name] = s
		end)
	end

	function win:PlaySFX(name)
		if not self.SFXEnabled or self._Destroyed then
			return
		end
		local s = self._Sounds[name]
		if s then
			pcall(function()
				s.TimePosition = 0
				s:Play()
			end)
		end
	end

	function win:_BindAccent(inst, prop, key)
		table.insert(self._ThemeBindings.Accents, { inst = inst, prop = prop, key = key or "Accent" })
		inst[prop] = self:GetTheme()[key or "Accent"]
	end

	-- Reactive Pixel Mascot
	function win:_CreateMascotBadge(parent, sizePx, zIndex)
		local holder = Util.Create("Frame", {
			Name = "MascotBadge",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(sizePx or 16, sizePx or 16),
			ZIndex = zIndex or 1,
			Parent = parent,
		})
		local hook = { holder = holder, sizePx = sizePx or 16, zIndex = zIndex or 1, current = nil }
		function hook:Render(mood)
			if not holder.Parent then
				return
			end
			if self.current then
				self.current:Destroy()
			end
			local iconKey = "smile_" .. (mood or "idle")
			if not PixelIcons[iconKey] then
				iconKey = "smile_idle"
			end
			self.current = Util.DrawPixelIcon(holder, iconKey, self.sizePx, self.zIndex)
		end
		hook:Render(self._MascotMood)
		table.insert(self._MascotHooks, hook)
		return holder
	end

	function win:_SetMascotMood(mood, duration)
		if not self.MascotEnabled or self._Destroyed then
			return
		end
		self._MascotMood = mood
		self._MascotResetAt = duration and (os.clock() + duration) or 0
		for _, hook in ipairs(self._MascotHooks) do
			hook:Render(mood)
		end
	end

	function win:SetMascotMood(mood, duration)
		self:_SetMascotMood(mood, duration)
	end

	task.spawn(function()
		while not win._Destroyed do
			task.wait(0.45)
			if win._Destroyed then
				break
			end
			if win._MascotResetAt > 0 and os.clock() >= win._MascotResetAt then
				win:_SetMascotMood("idle", nil)
			elseif win._MascotMood == "idle" and math.random() < 0.11 then
				for _, hook in ipairs(win._MascotHooks) do
					hook:Render("blink")
				end
				task.wait(0.14)
				if not win._Destroyed and win._MascotMood == "idle" then
					for _, hook in ipairs(win._MascotHooks) do
						hook:Render("idle")
					end
				end
			end
		end
	end)

	--------------------------------------------------------------------------------
	-- POPUP / CONTEXT MENU (UNROLL ANIMATION)
	--------------------------------------------------------------------------------
	local function closePopup()
		if win._ActivePopup then
			win._ActivePopup:Destroy()
			win._ActivePopup = nil
		end
	end

	function win:_ShowPopup(screenPos, items)
		closePopup()
		local blocker = Util.Create("TextButton", {
			Name = "PopupBlocker",
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 201,
			Parent = overlayLayer,
		})
		blocker.MouseButton1Click:Connect(closePopup)
		blocker.MouseButton2Click:Connect(closePopup)

		local s = self:GetScale()
		local vSize = self:GetVirtualSize()
		local uiX = (screenPos.X - rootFrame.AbsolutePosition.X) / s
		local uiY = (screenPos.Y - rootFrame.AbsolutePosition.Y) / s

		local menuHeight = (#items * 24) + 10
		local menuWidth = 166
		local openedUpward = false
		if uiX + menuWidth > vSize.X - 8 then
			uiX = math.max(8, vSize.X - menuWidth - 8)
		end
		if uiY + menuHeight > vSize.Y - 12 then
			uiY = math.max(8, uiY - menuHeight)
			openedUpward = true
		end

		local anchorY = openedUpward and 1 or 0
		local posY = openedUpward and (uiY + menuHeight) or uiY

		local menu = Util.Create("Frame", {
			Name = "PopupMenu",
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(0, anchorY),
			Position = UDim2.fromOffset(uiX, posY),
			Size = UDim2.fromOffset(menuWidth, 0),
			ClipsDescendants = true,
			ZIndex = 202,
			Parent = blocker,
		})
		Util.MakeBevel(menu, false, 203)

		local list = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(4, 4),
			Size = UDim2.new(1, -8, 0, menuHeight - 8),
			ZIndex = 203,
			Parent = menu,
		})
		Util.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })

		for idx, item in ipairs(items) do
			if item.Divider then
				Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelDark,
					Size = UDim2.new(1, 0, 0, 2),
					LayoutOrder = idx,
					ZIndex = 204,
					Parent = list,
				})
			else
				local rowBtn = Util.Create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.Face,
					Size = UDim2.new(1, 0, 0, 22),
					LayoutOrder = idx,
					ZIndex = 204,
					Parent = list,
				})
				local lbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(8, 0),
					Size = UDim2.new(1, -12, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = item.Danger and Chrome.Danger or Chrome.Text,
					Text = item.Text or "Item",
					ZIndex = 205,
					Parent = rowBtn,
				})
				rowBtn.MouseEnter:Connect(function()
					rowBtn.BackgroundColor3 = self:GetTheme().Accent
					lbl.TextColor3 = self:GetTheme().AccentText
				end)
				rowBtn.MouseLeave:Connect(function()
					rowBtn.BackgroundColor3 = Chrome.Face
					lbl.TextColor3 = item.Danger and Chrome.Danger or Chrome.Text
				end)
				rowBtn.MouseButton1Click:Connect(function()
					self:PlaySFX("Click")
					closePopup()
					if item.Callback then
						task.spawn(item.Callback)
					end
				end)
			end
		end

		Util.Tween(menu, 0.11, { Size = UDim2.fromOffset(menuWidth, menuHeight) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		self._ActivePopup = blocker
	end

	--------------------------------------------------------------------------------
	-- MAIN WINDOW FRAME
	--------------------------------------------------------------------------------
	local reqSize = config.Size or Vector2.new(580, 400)
	local minSize = config.MinSize or Vector2.new(380, 270)

	local vSize0 = win:GetVirtualSize()
	local safeTop0 = win:GetSafeTop()
	local usableW = math.max(260, math.floor(vSize0.X) - 24)
	local usableH = math.max(200, math.floor(vSize0.Y) - safeTop0 - 20)
	local initW = math.clamp(reqSize.X, math.min(minSize.X, usableW), usableW)
	local initH = math.clamp(reqSize.Y, math.min(minSize.Y, usableH), usableH)
	local startX = math.max(12, math.floor((vSize0.X - initW) / 2))
	local startY = math.max(safeTop0, math.floor((vSize0.Y - initH) / 2))

	win._SavedPos = UDim2.fromOffset(startX, startY)
	win._SavedSize = UDim2.fromOffset(initW, initH)

	local frame = Util.Create("Frame", {
		Name = "SmileOS_Window",
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Face,
		Position = win._SavedPos,
		Size = win._SavedSize,
		ClipsDescendants = true,
		Visible = false,
		Active = true,
		ZIndex = 10,
		Parent = rootFrame,
	})
	win.Frame = frame
	Util.MakeBevel(frame, false, 11)

	-- Title Bar
	local titleBar = Util.Create("TextButton", {
		Name = "TitleBar",
		Text = "",
		AutoButtonColor = false,
		Active = true,
		BorderSizePixel = 0,
		BackgroundColor3 = win:GetTheme().HeaderA,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 0, 26),
		ZIndex = 12,
		Parent = frame,
	})
	local titleGrad = Util.Create("UIGradient", {
		Color = ColorSequence.new(win:GetTheme().HeaderA, win:GetTheme().HeaderB),
		Parent = titleBar,
	})
	table.insert(win._ThemeBindings.Gradients, titleGrad)
	win:_BindAccent(titleBar, "BackgroundColor3", "HeaderA")

	local iconSlot = Util.Create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 5),
		Size = UDim2.fromOffset(16, 16),
		ZIndex = 13,
		Parent = titleBar,
	})
	Util.DrawPixelIcon(iconSlot, win.Icon, 16, 13)

	local titleLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(27, 0),
		Size = UDim2.new(1, -104, 1, 0),
		Font = Enum.Font.SourceSansBold,
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = win:GetTheme().HeaderText,
		Text = win.Title,
		ZIndex = 13,
		Parent = titleBar,
	})
	win:_BindAccent(titleLbl, "TextColor3", "HeaderText")

	local function makeCtrlBtn(symbol, rightOffset, isDanger)
		local b = Util.Create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -rightOffset, 0.5, 0),
			Size = UDim2.fromOffset(20, 20),
			ZIndex = 14,
			Parent = titleBar,
		})
		local bev = Util.MakeBevel(b, false, 15)
		local t = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextColor3 = isDanger and Chrome.Danger or Chrome.Text,
			Text = symbol,
			ZIndex = 16,
			Parent = b,
		})
		Util.AttachPress(b, bev, t, win, isDanger)
		return b
	end

	local btnClose = makeCtrlBtn("X", 3, true)
	local btnMax = makeCtrlBtn("□", 25, false)
	local btnMin = makeCtrlBtn("_", 47, false)

	-- Clipped Content Viewport (keeps body & status bar from squishing during Shade/CRT)
	local innerClip = Util.Create("Frame", {
		Name = "InnerClip",
		Active = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 1, -30),
		ClipsDescendants = true,
		ZIndex = 12,
		Parent = frame,
	})

	local innerStatic = Util.Create("Frame", {
		Name = "InnerStatic",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 12,
		Parent = innerClip,
	})

	-- Main Body (Left Rail + Content Well)
	local body = Util.Create("Frame", {
		Name = "Body",
		Active = true,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(4, 2),
		Size = UDim2.new(1, -8, 1, -30),
		ZIndex = 12,
		Parent = innerStatic,
	})

	local railWidth = initW < 450 and 116 or 146
	local rail = Util.Create("Frame", {
		Name = "LeftRail",
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Rail,
		Size = UDim2.new(0, railWidth, 1, 0),
		ZIndex = 12,
		Parent = body,
	})
	Util.MakeBevel(rail, true, 13)

	local logoBox = Util.Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Well,
		Position = UDim2.fromOffset(5, 5),
		Size = UDim2.new(1, -10, 0, 42),
		ZIndex = 13,
		Parent = rail,
	})
	Util.MakeBevel(logoBox, true, 14)

	if win.MascotEnabled then
		win:_CreateMascotBadge(logoBox, 16, 15).Position = UDim2.fromOffset(5, 5)
	else
		Util.DrawPixelIcon(logoBox, "core", 16, 15).Position = UDim2.fromOffset(5, 5)
	end

	Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(24, 3),
		Size = UDim2.new(1, -26, 0, 18),
		Font = Enum.Font.SourceSansBold,
		TextSize = 13,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Chrome.Text,
		Text = "SmileOS",
		ZIndex = 15,
		Parent = logoBox,
	})

	local subLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 22),
		Size = UDim2.new(1, -12, 0, 15),
		Font = Enum.Font.Code,
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = win:GetTheme().Glow,
		Text = win.Subtitle,
		ZIndex = 15,
		Parent = logoBox,
	})
	win:_BindAccent(subLbl, "TextColor3", "Glow")

	local pillBox = Util.Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Well,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 5, 1, -5),
		Size = UDim2.new(1, -10, 0, 22),
		ZIndex = 13,
		Parent = rail,
	})
	Util.MakeBevel(pillBox, true, 14)
	local pillLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		Font = Enum.Font.Code,
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Chrome.Success,
		Text = "ONLINE",
		ZIndex = 15,
		Parent = pillBox,
	})

	local tabScroll = Util.Create("ScrollingFrame", {
		Name = "TabButtons",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Chrome.BevelLight,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(5, 53),
		Size = UDim2.new(1, -10, 1, -85),
		ZIndex = 13,
		Parent = rail,
	})
	Util.Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tabScroll })

	local tabMarker = Util.Create("Frame", {
		Name = "TabMarker",
		BorderSizePixel = 0,
		BackgroundColor3 = win:GetTheme().Accent,
		Position = UDim2.fromOffset(5, 55),
		Size = UDim2.fromOffset(3, 24),
		Visible = false,
		ZIndex = 18,
		Parent = rail,
	})
	win:_BindAccent(tabMarker, "BackgroundColor3", "Accent")

	local contentHost = Util.Create("Frame", {
		Name = "ContentHost",
		Active = true,
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Panel,
		Position = UDim2.fromOffset(railWidth + 5, 0),
		Size = UDim2.new(1, -(railWidth + 5), 1, 0),
		ZIndex = 12,
		Parent = body,
	})
	Util.MakeBevel(contentHost, true, 13)

	-- Integrated Window Status Bar (Bottom of Window)
	local statusBar = Util.Create("Frame", {
		Name = "StatusBar",
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.FaceDark,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 4, 1, -4),
		Size = UDim2.new(1, -28, 0, 20),
		ZIndex = 12,
		Parent = innerStatic,
	})
	Util.MakeBevel(statusBar, true, 13)

	local statusLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -246, 1, 0),
		Font = Enum.Font.Code,
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Chrome.Text,
		Text = "READY",
		ZIndex = 14,
		Parent = statusBar,
	})

	local telemetryLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -140, 0, 0),
		Size = UDim2.fromOffset(96, 20),
		Font = Enum.Font.Code,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = Chrome.MutedText,
		Text = "60 FPS | 0ms",
		ZIndex = 14,
		Parent = statusBar,
	})

	local function makeStatusBtn(text, rightOff, width)
		local b = Util.Create("TextButton", {
			Text = text,
			Font = Enum.Font.Code,
			TextSize = 10,
			TextColor3 = Chrome.Text,
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -rightOff, 0.5, 0),
			Size = UDim2.fromOffset(width, 16),
			ZIndex = 14,
			Parent = statusBar,
		})
		Util.MakeBevel(b, false, 15)
		return b
	end

	local scaleBtn = makeStatusBtn("1.0x", 3, 38)
	local themeBtn = makeStatusBtn("Theme", 44, 46)
	local animBtn = makeStatusBtn("Anim", 93, 42)

	local resizeGrip = Util.Create("TextButton", {
		Name = "ResizeGrip",
		Text = "::",
		Font = Enum.Font.Code,
		TextSize = 12,
		TextColor3 = Chrome.MutedText,
		AutoButtonColor = false,
		Active = true,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -2, 1, -2),
		Size = UDim2.fromOffset(20, 20),
		ZIndex = 16,
		Parent = innerStatic,
	})

	--------------------------------------------------------------------------------
	-- MOBILE / TOGGLE PILL
	--------------------------------------------------------------------------------
	local pillBtn = Util.Create("TextButton", {
		Name = "SmileOS_Pill",
		Text = "",
		AutoButtonColor = false,
		Active = true,
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Face,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 10),
		Size = UDim2.fromOffset(92, 26),
		Visible = false,
		ZIndex = 450,
		Parent = rootFrame,
	})
	local pillBev = Util.MakeBevel(pillBtn, false, 451)
	local pillInner = Util.Create("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 452,
		Parent = pillBtn,
	})
	if win.MascotEnabled then
		win:_CreateMascotBadge(pillInner, 14, 453).Position = UDim2.fromOffset(6, 6)
	end
	Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(23, 0),
		Size = UDim2.new(1, -26, 1, 0),
		Font = Enum.Font.SourceSansBold,
		TextSize = 13,
		TextColor3 = Chrome.Text,
		Text = "SmileOS",
		ZIndex = 453,
		Parent = pillInner,
	})
	Util.AttachPress(pillBtn, pillBev, pillInner, win, false)

	local function syncPillVisibility()
		local alwaysPill = UserInputService.TouchEnabled or config.ShowMobilePill == true
		pillBtn.Visible = alwaysPill or not win.Visible
	end

	--------------------------------------------------------------------------------
	-- CLASSIC WINDOW ANIMATOR (Shade | Wireframe | CRT)
	--------------------------------------------------------------------------------
	local animToken = 0
	local activeTweens = {}
	local isAnimating = false
	local animSavedSize = win._SavedSize
	local animSavedPos = win._SavedPos
	local animTargetW = initW
	local animTargetH = initH

	local function cancelAnimTweens()
		for _, tw in ipairs(activeTweens) do
			pcall(function() tw:Cancel() end)
		end
		table.clear(activeTweens)
	end

	local function playAnimTween(inst, duration, props, style, dir)
		local tw = TweenService:Create(inst, TweenInfo.new(duration, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
		table.insert(activeTweens, tw)
		tw:Play()
		return tw
	end

	local function captureWindowLayout()
		if isAnimating or not frame.Visible then
			return
		end
		animSavedSize = frame.Size
		animSavedPos = frame.Position
		local s = math.max(win:GetScale(), 0.01)
		local absW = frame.AbsoluteSize.X / s
		local absH = frame.AbsoluteSize.Y / s
		animTargetW = absW > 40 and math.floor(absW + 0.5) or math.max(minSize.X, frame.Size.X.Offset)
		animTargetH = absH > 40 and math.floor(absH + 0.5) or math.max(minSize.Y, frame.Size.Y.Offset)
	end

	local function getPillCenterInRoot()
		if not pillBtn.Visible then
			local vs = win:GetVirtualSize()
			return UDim2.fromOffset(vs.X * 0.5, 22), UDim2.fromOffset(92, 26)
		end
		local s = math.max(win:GetScale(), 0.01)
		local rx, ry = rootFrame.AbsolutePosition.X, rootFrame.AbsolutePosition.Y
		local px, py = pillBtn.AbsolutePosition.X, pillBtn.AbsolutePosition.Y
		local pw, ph = pillBtn.AbsoluteSize.X / s, pillBtn.AbsoluteSize.Y / s
		return UDim2.fromOffset(((px - rx) / s) + pw * 0.5, ((py - ry) / s) + ph * 0.5), UDim2.fromOffset(pw, ph)
	end

	local function runWindowVisibilityAnim(open, onDone)
		animToken += 1
		local myToken = animToken
		cancelAnimTweens()
		isAnimating = true

		local oldWire = rootFrame:FindFirstChild("_SmileWireframe")
		if oldWire then oldWire:Destroy() end

		local style = win._AnimStyle or "Shade"
		local tW, tH = animTargetW, animTargetH
		local restoreSize = animSavedSize
		local restorePos = animSavedPos

		if style == "Wireframe" then
			local wire = Util.Create("Frame", {
				Name = "_SmileWireframe",
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				ZIndex = 999,
				Parent = rootFrame,
			})
			Util.Create("UIStroke", {
				Color = win:GetTheme().Glow,
				Thickness = 1.5,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = wire,
			})

			local pillCenter, pillSize = getPillCenterInRoot()
			local destX = restorePos.X.Scale * win:GetVirtualSize().X + restorePos.X.Offset + tW * 0.5
			local destY = restorePos.Y.Scale * win:GetVirtualSize().Y + restorePos.Y.Offset + tH * 0.5
			local winCenter = UDim2.fromOffset(destX, destY)
			local fullOffsetSize = UDim2.fromOffset(tW, tH)

			if open then
				frame.Visible = false
				wire.Position = pillCenter
				wire.Size = pillSize
				local tw = playAnimTween(wire, 0.14, { Position = winCenter, Size = fullOffsetSize }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
				Util.OnTweenDone(tw, function()
					if wire.Parent then wire:Destroy() end
					if animToken ~= myToken then return end
					innerStatic.Size = UDim2.fromScale(1, 1)
					innerClip.Visible = true
					frame.Size = restoreSize
					frame.Position = restorePos
					frame.Visible = true
					isAnimating = false
					if onDone then onDone() end
				end)
			else
				frame.Visible = false
				wire.Position = winCenter
				wire.Size = fullOffsetSize
				local tw = playAnimTween(wire, 0.13, { Position = pillCenter, Size = pillSize }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				Util.OnTweenDone(tw, function()
					if wire.Parent then wire:Destroy() end
					if animToken ~= myToken then return end
					isAnimating = false
					if onDone then onDone() end
				end)
			end

		elseif style == "CRT" then
			innerStatic.Size = UDim2.fromOffset(tW, math.max(1, tH - 30))
			if open then
				innerClip.Visible = false
				titleBar.Visible = false
				frame.Position = restorePos
				frame.Size = UDim2.fromOffset(18, 2)
				frame.Visible = true

				local tw1 = playAnimTween(frame, 0.07, { Size = UDim2.fromOffset(tW, 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				Util.OnTweenDone(tw1, function()
					if animToken ~= myToken then return end
					titleBar.Visible = true
					innerClip.Visible = true
					local tw2 = playAnimTween(frame, 0.13, { Size = UDim2.fromOffset(tW, tH) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
					Util.OnTweenDone(tw2, function()
						if animToken ~= myToken then return end
						frame.Size = restoreSize
						innerStatic.Size = UDim2.fromScale(1, 1)
						isAnimating = false
						if onDone then onDone() end
					end)
				end)
			else
				local tw1 = playAnimTween(frame, 0.09, { Size = UDim2.fromOffset(tW, 2) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
				Util.OnTweenDone(tw1, function()
					if animToken ~= myToken then return end
					titleBar.Visible = false
					innerClip.Visible = false
					local tw2 = playAnimTween(frame, 0.06, { Size = UDim2.fromOffset(10, 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					Util.OnTweenDone(tw2, function()
						if animToken ~= myToken then return end
						frame.Visible = false
						titleBar.Visible = true
						innerClip.Visible = true
						frame.Size = restoreSize
						innerStatic.Size = UDim2.fromScale(1, 1)
						isAnimating = false
						if onDone then onDone() end
					end)
				end)
			end

		else -- "Shade" (Classic VGUI / WindowShade roll-down)
			local titleBarH = 32
			innerStatic.Size = UDim2.fromOffset(tW, math.max(1, tH - 30))
			innerClip.Visible = true
			titleBar.Visible = true

			if open then
				frame.Position = restorePos
				frame.Size = UDim2.fromOffset(math.max(140, math.floor(tW * 0.45)), titleBarH)
				frame.Visible = true

				local tw1 = playAnimTween(frame, 0.07, { Size = UDim2.fromOffset(tW, titleBarH) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				Util.OnTweenDone(tw1, function()
					if animToken ~= myToken then return end
					local tw2 = playAnimTween(frame, 0.14, { Size = UDim2.fromOffset(tW, tH) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
					Util.OnTweenDone(tw2, function()
						if animToken ~= myToken then return end
						frame.Size = restoreSize
						innerStatic.Size = UDim2.fromScale(1, 1)
						isAnimating = false
						if onDone then onDone() end
					end)
				end)
			else
				local tw1 = playAnimTween(frame, 0.10, { Size = UDim2.fromOffset(tW, titleBarH) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				Util.OnTweenDone(tw1, function()
					if animToken ~= myToken then return end
					local tw2 = playAnimTween(frame, 0.06, { Size = UDim2.fromOffset(math.max(120, math.floor(tW * 0.4)), titleBarH) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					Util.OnTweenDone(tw2, function()
						if animToken ~= myToken then return end
						frame.Visible = false
						frame.Size = restoreSize
						innerStatic.Size = UDim2.fromScale(1, 1)
						isAnimating = false
						if onDone then onDone() end
					end)
				end)
			end
		end
	end

	--------------------------------------------------------------------------------
	-- THEME, ANIMATION & SCALE ACTIONS
	--------------------------------------------------------------------------------
	function win:ApplyTheme(themeName)
		if not ThemePresets[themeName] then
			return
		end
		self._ThemeName = themeName
		local t = self:GetTheme()
		for _, item in ipairs(self._ThemeBindings.Accents) do
			if item.inst and item.inst.Parent then
				item.inst[item.prop] = t[item.key]
			end
		end
		for _, grad in ipairs(self._ThemeBindings.Gradients) do
			if grad and grad.Parent then
				grad.Color = ColorSequence.new(t.HeaderA, t.HeaderB)
			end
		end
		self:_SetMascotMood("cool", 1.2)
	end

	local function updateScale()
		if win._Destroyed then
			return
		end
		local s = computeAutoScale()
		uiScale.Scale = s
		rootFrame.Size = UDim2.fromScale(1 / s, 1 / s)
		scaleBtn.Text = string.format("%.2gx", s)

		local vSize = win:GetVirtualSize()
		local safeTop = win:GetSafeTop()
		if not win._Maximized then
			local fx = frame.Position.X.Offset
			local fy = frame.Position.Y.Offset
			local fw = frame.Size.X.Offset
			frame.Position = UDim2.fromOffset(
				math.clamp(fx, -fw + 60, math.max(0, vSize.X - 60)),
				math.clamp(fy, safeTop - 4, math.max(safeTop, vSize.Y - 40))
			)
			captureWindowLayout()
		end
	end

	updateScale()
	if workspace.CurrentCamera then
		win:_Track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
	end

	animBtn.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		local items = {}
		for _, name in ipairs(AnimOrder) do
			table.insert(items, {
				Text = (name == win._AnimStyle and "• " or "  ") .. name,
				Callback = function()
					win._AnimStyle = name
				end,
			})
		end
		local abs = animBtn.AbsolutePosition
		win:_ShowPopup(Vector2.new(abs.X, abs.Y - (#items * 24 + 14)), items)
	end)

	themeBtn.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		local items = {}
		for _, name in ipairs(ThemeOrder) do
			table.insert(items, {
				Text = (name == win._ThemeName and "• " or "  ") .. name,
				Callback = function()
					win:ApplyTheme(name)
				end,
			})
		end
		local abs = themeBtn.AbsolutePosition
		win:_ShowPopup(Vector2.new(abs.X, abs.Y - (#items * 24 + 14)), items)
	end)

	local scalePresets = {
		{ Label = "Auto", Val = nil },
		{ Label = "0.75x (Small)", Val = 0.75 },
		{ Label = "0.90x (Compact)", Val = 0.90 },
		{ Label = "1.00x (Normal)", Val = 1.00 },
		{ Label = "1.15x (Large)", Val = 1.15 },
	}
	scaleBtn.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		local items = {}
		for _, sp in ipairs(scalePresets) do
			table.insert(items, {
				Text = sp.Label,
				Callback = function()
					win._ManualScale = sp.Val
					updateScale()
				end,
			})
		end
		local abs = scaleBtn.AbsolutePosition
		win:_ShowPopup(Vector2.new(abs.X, abs.Y - (#items * 24 + 14)), items)
	end)

	--------------------------------------------------------------------------------
	-- WINDOW CONTROLS, DRAG & RESIZE
	--------------------------------------------------------------------------------
	function win:SetVisible(state)
		self._IntroSkipped = true
		local target = state == true
		if self.Visible == target and not isAnimating then
			return
		end
		if not target then
			captureWindowLayout()
			closePopup()
		end
		self.Visible = target
		self._Minimized = not target
		syncPillVisibility()
		runWindowVisibilityAnim(target)
	end

	function win:Toggle()
		self:SetVisible(not self.Visible)
	end

	function win:Minimize()
		self:SetVisible(false)
	end

	function win:Restore()
		self:SetVisible(true)
	end

	function win:Maximize()
		if isAnimating then
			return
		end
		if self._Maximized then
			self._Maximized = false
			frame.Position = self._SavedPos
			frame.Size = self._SavedSize
		else
			self._SavedPos = frame.Position
			self._SavedSize = frame.Size
			self._Maximized = true
			local top = self:GetSafeTop()
			frame.Position = UDim2.fromOffset(0, top)
			frame.Size = UDim2.new(1, 0, 1, -top)
		end
		captureWindowLayout()
	end

	function win:SetTitle(newTitle)
		self.Title = tostring(newTitle)
		titleLbl.Text = self.Title
	end

	function win:SetStatus(text)
		statusLbl.Text = tostring(text or "READY")
	end

	function win:SetPill(text)
		pillLbl.Text = tostring(text or "")
	end

	-- Pill drag + tap
	local pillDragged = false
	pillBtn.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			pillDragged = false
			local dragInput = inp
			local startM = Vector2.new(inp.Position.X, inp.Position.Y)
			local startP = Vector2.new(pillBtn.Position.X.Offset, pillBtn.Position.Y.Offset)
			local c1, c2
			c1 = UserInputService.InputChanged:Connect(function(mv)
				if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
					local sc = win:GetScale()
					local d = (Vector2.new(mv.Position.X, mv.Position.Y) - startM) / sc
					if d.Magnitude > 5 then
						pillDragged = true
					end
					pillBtn.Position = UDim2.new(0.5, startP.X + d.X, 0, math.max(4, startP.Y + d.Y))
				end
			end)
			c2 = UserInputService.InputEnded:Connect(function(e)
				if e == dragInput then
					c1:Disconnect()
					c2:Disconnect()
				end
			end)
		end
	end)
	pillBtn.MouseButton1Click:Connect(function()
		if not pillDragged then
			win:PlaySFX("Click")
			win:Toggle()
		end
	end)

	-- Title bar drag
	titleBar.InputBegan:Connect(function(inp)
		if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) and not win._Maximized and not isAnimating then
			local dragInput = inp
			local startMouse = Vector2.new(inp.Position.X, inp.Position.Y)
			local startPos = Vector2.new(frame.Position.X.Offset, frame.Position.Y.Offset)
			local c1, c2
			c1 = UserInputService.InputChanged:Connect(function(mv)
				if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
					local sc = win:GetScale()
					local vs = win:GetVirtualSize()
					local delta = (Vector2.new(mv.Position.X, mv.Position.Y) - startMouse) / sc
					frame.Position = UDim2.fromOffset(
						math.clamp(math.floor(startPos.X + delta.X), -frame.Size.X.Offset + 60, math.max(0, vs.X - 60)),
						math.clamp(math.floor(startPos.Y + delta.Y), 0, math.max(20, vs.Y - 40))
					)
				end
			end)
			c2 = UserInputService.InputEnded:Connect(function(e)
				if e == dragInput then
					c1:Disconnect()
					c2:Disconnect()
					captureWindowLayout()
				end
			end)
		end
	end)

	-- Bottom-right resize grip
	resizeGrip.InputBegan:Connect(function(inp)
		if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) and not win._Maximized and not isAnimating then
			local dragInput = inp
			local startMouse = Vector2.new(inp.Position.X, inp.Position.Y)
			local startSz = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
			local c1, c2
			c1 = UserInputService.InputChanged:Connect(function(mv)
				if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
					local sc = win:GetScale()
					local vs = win:GetVirtualSize()
					local delta = (Vector2.new(mv.Position.X, mv.Position.Y) - startMouse) / sc
					frame.Size = UDim2.fromOffset(
						math.clamp(math.floor(startSz.X + delta.X), math.min(minSize.X, vs.X - 16), vs.X),
						math.clamp(math.floor(startSz.Y + delta.Y), math.min(minSize.Y, vs.Y - 24), vs.Y - 12)
					)
				end
			end)
			c2 = UserInputService.InputEnded:Connect(function(e)
				if e == dragInput then
					c1:Disconnect()
					c2:Disconnect()
					captureWindowLayout()
				end
			end)
		end
	end)

	btnMin.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		win:Minimize()
	end)
	btnMax.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		win:Maximize()
	end)
	btnClose.MouseButton1Click:Connect(function()
		win:PlaySFX("Click")
		win:Minimize()
	end)

	win:_Track(UserInputService.InputBegan:Connect(function(inp, gp)
		if win._Destroyed or gp or UserInputService:GetFocusedTextBox() then
			return
		end
		if win.ToggleKey and inp.KeyCode == win.ToggleKey then
			win:Toggle()
		end
	end))

	--------------------------------------------------------------------------------
	-- NOTIFICATIONS & MODAL DIALOGS
	--------------------------------------------------------------------------------
	function win:Notify(title, msg, duration)
		if self._Destroyed then
			return
		end
		local dur = duration or 3.2
		self:PlaySFX("Notify")
		self:_SetMascotMood("happy", 1.5)

		local card = Util.Create("Frame", {
			Name = "ToastCard",
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Size = UDim2.fromOffset(282, 0),
			ClipsDescendants = true,
			ZIndex = 305,
			Parent = toastLayer,
		})
		Util.MakeBevel(card, false, 306)

		local inner = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(28, 0),
			Size = UDim2.fromOffset(282, 74),
			ZIndex = 306,
			Parent = card,
		})

		local head = Util.Create("Frame", {
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.new(1, -4, 0, 20),
			ZIndex = 306,
			Parent = inner,
		})
		self:_BindAccent(head, "BackgroundColor3", "HeaderA")
		local grad = Util.Create("UIGradient", {
			Color = ColorSequence.new(self:GetTheme().HeaderA, self:GetTheme().HeaderB),
			Parent = head,
		})
		table.insert(self._ThemeBindings.Gradients, grad)
		Util.DrawPixelIcon(head, "info", 14, 307).Position = UDim2.fromOffset(4, 3)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(22, 0),
			Size = UDim2.new(1, -26, 1, 0),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = tostring(title or self.Title),
			ZIndex = 307,
			Parent = head,
		})
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(10, 26),
			Size = UDim2.new(1, -20, 0, 40),
			Font = Enum.Font.SourceSans,
			TextSize = 14,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextColor3 = Chrome.Text,
			RichText = true,
			Text = tostring(msg or ""),
			ZIndex = 306,
			Parent = inner,
		})

		local timerBar = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = self:GetTheme().Glow,
			Position = UDim2.new(0, 2, 1, -4),
			Size = UDim2.new(1, -4, 0, 2),
			ZIndex = 308,
			Parent = inner,
		})
		self:_BindAccent(timerBar, "BackgroundColor3", "Glow")

		Util.Tween(card, 0.14, { Size = UDim2.fromOffset(282, 74) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		Util.Tween(inner, 0.14, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		Util.Tween(timerBar, dur, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

		task.delay(dur, function()
			if card and card.Parent then
				Util.Tween(inner, 0.13, { Position = UDim2.fromOffset(28, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				local tw = Util.Tween(card, 0.14, { Size = UDim2.fromOffset(282, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				Util.OnTweenDone(tw, function()
					if card and card.Parent then
						card:Destroy()
					end
				end)
			end
		end)
	end

	function win:Dialog(dCfg)
		dCfg = type(dCfg) == "table" and dCfg or {}
		if self._ModalBlocker then
			self._ModalBlocker:Destroy()
		end

		local blocker = Util.Create("TextButton", {
			Name = "ModalBlocker",
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.55,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 50,
			Parent = frame,
		})
		self._ModalBlocker = blocker

		local dSize = dCfg.Size or Vector2.new(330, 160)
		local modal = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(dSize.X, 26),
			ClipsDescendants = true,
			Active = true,
			ZIndex = 52,
			Parent = blocker,
		})
		Util.MakeBevel(modal, false, 53)
		Util.Tween(modal, 0.12, { Size = UDim2.fromOffset(dSize.X, dSize.Y) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

		local mHead = Util.Create("Frame", {
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(3, 3),
			Size = UDim2.new(1, -6, 0, 24),
			ZIndex = 53,
			Parent = modal,
		})
		self:_BindAccent(mHead, "BackgroundColor3", "HeaderA")
		local mGrad = Util.Create("UIGradient", {
			Color = ColorSequence.new(self:GetTheme().HeaderA, self:GetTheme().HeaderB),
			Parent = mHead,
		})
		table.insert(self._ThemeBindings.Gradients, mGrad)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(8, 0),
			Size = UDim2.new(1, -16, 1, 0),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = dCfg.Title or "SmileOS",
			ZIndex = 54,
			Parent = mHead,
		})

		Util.DrawPixelIcon(modal, dCfg.Icon or "info", 32, 54).Position = UDim2.fromOffset(14, 38)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(56, 36),
			Size = UDim2.new(1, -68, 1, -82),
			Font = Enum.Font.SourceSans,
			TextSize = 14,
			TextWrapped = true,
			RichText = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextColor3 = Chrome.Text,
			Text = dCfg.Text or "",
			ZIndex = 54,
			Parent = modal,
		})

		local btnBar = Util.Create("Frame", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -10, 1, -10),
			Size = UDim2.new(1, -20, 0, 26),
			ZIndex = 54,
			Parent = modal,
		})
		Util.Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = btnBar,
		})

		local buttons = dCfg.Buttons or { { Text = "OK", Primary = true } }
		for idx, bInfo in ipairs(buttons) do
			local b = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = bInfo.Primary and self:GetTheme().Accent or Chrome.FaceLight,
				Size = UDim2.fromOffset(80, 26),
				LayoutOrder = idx,
				ZIndex = 55,
				Parent = btnBar,
			})
			if bInfo.Primary then
				self:_BindAccent(b, "BackgroundColor3", "Accent")
			end
			local bev = Util.MakeBevel(b, false, 56)
			local lbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.SourceSansBold,
				TextSize = 13,
				TextColor3 = bInfo.Primary and self:GetTheme().AccentText or Chrome.Text,
				Text = bInfo.Text or "OK",
				ZIndex = 57,
				Parent = b,
			})
			Util.AttachPress(b, bev, lbl, self, false)
			b.MouseButton1Click:Connect(function()
				self:PlaySFX("Click")
				if blocker and blocker.Parent then
					blocker:Destroy()
				end
				self._ModalBlocker = nil
				if bInfo.Callback then
					task.spawn(bInfo.Callback)
				end
			end)
		end

		blocker.MouseButton1Click:Connect(function()
			self:PlaySFX("Error")
		end)
	end

	function win:Confirm(cCfg)
		cCfg = type(cCfg) == "table" and cCfg or {}
		return self:Dialog({
			Title = cCfg.Title or "Confirm",
			Text = cCfg.Text or "Are you sure?",
			Icon = cCfg.Icon or "warning",
			Buttons = {
				{ Text = cCfg.CancelText or "Cancel", Callback = cCfg.OnCancel },
				{ Text = cCfg.ConfirmText or "Confirm", Primary = true, Callback = cCfg.OnConfirm },
			},
		})
	end

	--------------------------------------------------------------------------------
	-- TABS & WIDGETS
	--------------------------------------------------------------------------------
	local function syncTabMarker(animate)
		local active = win._ActiveTab
		if not active then
			tabMarker.Visible = false
			return
		end
		local idx = table.find(win._Tabs, active) or 1
		local rawY = 55 + ((idx - 1) * 32) - tabScroll.CanvasPosition.Y
		local maxY = 53 + tabScroll.AbsoluteSize.Y - 26
		tabMarker.Visible = (rawY >= 50 and rawY <= maxY)
		if animate then
			Util.Tween(tabMarker, 0.11, { Position = UDim2.fromOffset(5, rawY) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		else
			tabMarker.Position = UDim2.fromOffset(5, rawY)
		end
	end

	tabScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		syncTabMarker(false)
	end)

	function win:SelectTab(tabName)
		for _, t in ipairs(self._Tabs) do
			local isMatch = (t.Name == tabName)
			t._Page.Visible = isMatch
			t._BtnBevel:SetSunken(isMatch)
			t._Btn.BackgroundColor3 = isMatch and Chrome.FaceLight or Chrome.Face
			t._Label.Font = isMatch and Enum.Font.SourceSansBold or Enum.Font.SourceSans
			t._Label.TextColor3 = isMatch and Chrome.Text or Chrome.MutedText
			if isMatch then
				self._ActiveTab = t
			end
		end
		syncTabMarker(true)
	end

	function win:CreateTab(tabCfg)
		tabCfg = type(tabCfg) == "table" and tabCfg or {}
		local tabName = tabCfg.Name or ("Tab " .. (#self._Tabs + 1))

		local tabBtn = Util.Create("TextButton", {
			Name = "TabBtn_" .. tabName,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Size = UDim2.new(1, 0, 0, 28),
			LayoutOrder = #self._Tabs + 1,
			ZIndex = 14,
			Parent = tabScroll,
		})
		local btnBevel = Util.MakeBevel(tabBtn, false, 15)
		Util.DrawPixelIcon(tabBtn, tabCfg.Icon or "core", 16, 16).Position = UDim2.fromOffset(6, 6)
		local btnLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(26, 0),
			Size = UDim2.new(1, -28, 1, 0),
			Font = Enum.Font.SourceSans,
			TextSize = 13,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Chrome.MutedText,
			Text = tabName,
			ZIndex = 16,
			Parent = tabBtn,
		})

		local page = Util.Create("ScrollingFrame", {
			Name = "TabPage_" .. tabName,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 5,
			ScrollBarImageColor3 = Chrome.BevelLight,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Position = UDim2.fromOffset(6, 6),
			Size = UDim2.new(1, -12, 1, -12),
			Visible = false,
			ZIndex = 14,
			Parent = contentHost,
		})
		Util.Create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = page })
		Util.Create("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 6), Parent = page })

		local tab = {
			Name = tabName,
			Window = self,
			_Btn = tabBtn,
			_BtnBevel = btnBevel,
			_Label = btnLbl,
			_Page = page,
			_Order = 0,
		}

		local function nextOrder()
			tab._Order += 1
			return tab._Order
		end

		local function regFlag(flagName, obj)
			if flagName and flagName ~= "" then
				self.Flags[flagName] = obj
			end
		end

		tabBtn.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			self:SelectTab(tabName)
		end)

		function tab:AddSection(titleText)
			local sec = Util.Create("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 22),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			local lbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 18),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = self.Window:GetTheme().Glow,
				Text = "// " .. string.upper(tostring(titleText or "SECTION")),
				ZIndex = 15,
				Parent = sec,
			})
			self.Window:_BindAccent(lbl, "TextColor3", "Glow")
			Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.BevelShadow,
				Position = UDim2.new(0, 0, 1, -2),
				Size = UDim2.new(1, 0, 0, 1),
				ZIndex = 15,
				Parent = sec,
			})
			Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.BevelLight,
				Position = UDim2.new(0, 0, 1, -1),
				Size = UDim2.new(1, 0, 0, 1),
				ZIndex = 15,
				Parent = sec,
			})
			return sec
		end

		function tab:AddLabel(lCfg)
			lCfg = type(lCfg) == "table" and lCfg or { Text = tostring(lCfg) }
			local isConsole = lCfg.Console == true
			local h = lCfg.Height or (isConsole and 54 or 22)
			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = isConsole and Chrome.Well or Chrome.Face,
				BackgroundTransparency = isConsole and 0 or 1,
				Size = UDim2.new(1, 0, 0, h),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			if isConsole then
				Util.MakeBevel(box, true, 16)
			end
			local lbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(isConsole and 8 or 2, isConsole and 5 or 0),
				Size = UDim2.new(1, isConsole and -16 or -4, 1, isConsole and -10 or 0),
				Font = isConsole and Enum.Font.Code or Enum.Font.SourceSans,
				TextSize = isConsole and 12 or 14,
				RichText = lCfg.RichText ~= false,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = isConsole and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
				TextColor3 = isConsole and self.Window:GetTheme().Glow or Chrome.Text,
				Text = tostring(lCfg.Text or ""),
				ZIndex = 17,
				Parent = box,
			})
			if isConsole then
				self.Window:_BindAccent(lbl, "TextColor3", "Glow")
			end
			local handle = {}
			function handle:Set(newText)
				lbl.Text = tostring(newText or "")
			end
			function handle:Get()
				return lbl.Text
			end
			return handle
		end

		function tab:AddButton(bCfg)
			bCfg = type(bCfg) == "table" and bCfg or {}
			local isPrimary = bCfg.Primary == true
			local btn = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = isPrimary and self.Window:GetTheme().Accent or Chrome.Face,
				Size = UDim2.new(1, 0, 0, 28),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			if isPrimary then
				self.Window:_BindAccent(btn, "BackgroundColor3", "Accent")
			end
			local bev = Util.MakeBevel(btn, false, 16)
			local lbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.SourceSansBold,
				TextSize = 14,
				TextColor3 = isPrimary and self.Window:GetTheme().AccentText or Chrome.Text,
				Text = bCfg.Name or "Button",
				ZIndex = 17,
				Parent = btn,
			})
			if isPrimary then
				self.Window:_BindAccent(lbl, "TextColor3", "AccentText")
			end
			Util.AttachPress(btn, bev, lbl, self.Window, false)
			btn.MouseButton1Click:Connect(function()
				self.Window:PlaySFX("Click")
				if bCfg.Callback then
					task.spawn(bCfg.Callback)
				end
			end)
			local handle = {}
			function handle:SetText(txt)
				lbl.Text = tostring(txt or "")
			end
			return handle
		end

		function tab:AddToggle(tCfg)
			tCfg = type(tCfg) == "table" and tCfg or {}
			local state = tCfg.Default == true
			local row = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				Size = UDim2.new(1, 0, 0, 28),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			Util.MakeBevel(row, false, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -56, 1, 0),
				Font = Enum.Font.SourceSans,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = tCfg.Name or "Toggle",
				ZIndex = 16,
				Parent = row,
			})
			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Well,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(18, 18),
				ZIndex = 16,
				Parent = row,
			})
			Util.MakeBevel(box, true, 17)
			local check = Util.Create("TextLabel", {
				BackgroundColor3 = self.Window:GetTheme().Accent,
				BackgroundTransparency = state and 0 or 1,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(2, 2),
				Size = UDim2.new(1, -4, 1, -4),
				Font = Enum.Font.SourceSansBold,
				TextSize = 12,
				TextColor3 = self.Window:GetTheme().AccentText,
				Text = state and "✓" or "",
				ZIndex = 18,
				Parent = box,
			})
			self.Window:_BindAccent(check, "BackgroundColor3", "Accent")
			self.Window:_BindAccent(check, "TextColor3", "AccentText")

			local handle = { _Type = "Toggle" }
			local function render()
				Util.Tween(check, 0.09, { BackgroundTransparency = state and 0 or 1 })
				check.Text = state and "✓" or ""
			end
			function handle:Set(newVal, silent)
				state = (newVal == true or newVal == "true" or newVal == 1)
				render()
				if not silent and tCfg.Callback then
					task.spawn(tCfg.Callback, state)
				end
			end
			function handle:Get()
				return state
			end

			row.MouseButton1Click:Connect(function()
				self.Window:PlaySFX("Toggle")
				handle:Set(not state, false)
			end)
			regFlag(tCfg.Flag, handle)
			return handle
		end

		function tab:AddSlider(sCfg)
			sCfg = type(sCfg) == "table" and sCfg or {}
			local minV = tonumber(sCfg.Min) or 0
			local maxV = tonumber(sCfg.Max) or 100
			local dec = tonumber(sCfg.Decimals) or 0
			local suffix = sCfg.Suffix or ""
			local val = math.clamp(tonumber(sCfg.Default) or minV, minV, maxV)

			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				Size = UDim2.new(1, 0, 0, 48),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			Util.MakeBevel(box, false, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 3),
				Size = UDim2.new(0.65, 0, 0, 18),
				Font = Enum.Font.SourceSans,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = sCfg.Name or "Slider",
				ZIndex = 16,
				Parent = box,
			})
			local valLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -10, 0, 3),
				Size = UDim2.new(0.35, -10, 0, 18),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = self.Window:GetTheme().Glow,
				Text = "",
				ZIndex = 16,
				Parent = box,
			})
			self.Window:_BindAccent(valLbl, "TextColor3", "Glow")

			local track = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				Active = true,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Well,
				Position = UDim2.fromOffset(10, 24),
				Size = UDim2.new(1, -20, 0, 16),
				ZIndex = 16,
				Parent = box,
			})
			Util.MakeBevel(track, true, 17)
			local fill = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = self.Window:GetTheme().Accent,
				Position = UDim2.fromOffset(2, 2),
				Size = UDim2.new(0, 0, 1, -4),
				ZIndex = 17,
				Parent = track,
			})
			self.Window:_BindAccent(fill, "BackgroundColor3", "Accent")

			local function roundVal(n)
				local m = 10 ^ dec
				return math.floor(n * m + 0.5) / m
			end

			local handle = { _Type = "Slider" }
			local function render(instant)
				local alpha = (maxV > minV) and ((val - minV) / (maxV - minV)) or 0
				local targetSize = UDim2.new(math.clamp(alpha, 0, 1), -4, 1, -4)
				if instant then
					fill.Size = targetSize
				else
					Util.Tween(fill, 0.08, { Size = targetSize }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				end
				valLbl.Text = string.format("%." .. dec .. "f%s", val, suffix)
			end
			render(true)

			function handle:Set(newVal, silent, instant)
				local n = tonumber(newVal)
				if not n then
					return
				end
				val = roundVal(math.clamp(n, minV, maxV))
				render(instant == true)
				if not silent and sCfg.Callback then
					task.spawn(sCfg.Callback, val)
				end
			end
			function handle:Get()
				return val
			end

			local function updateFromX(screenX)
				local absX = track.AbsolutePosition.X
				local absW = math.max(1, track.AbsoluteSize.X)
				local pct = math.clamp((screenX - absX) / absW, 0, 1)
				handle:Set(minV + (maxV - minV) * pct, false, true)
			end

			track.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					page.ScrollingEnabled = false
					local dragInput = inp
					updateFromX(inp.Position.X)
					local c1, c2
					c1 = UserInputService.InputChanged:Connect(function(mv)
						if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
							updateFromX(mv.Position.X)
						end
					end)
					c2 = UserInputService.InputEnded:Connect(function(e)
						if e == dragInput then
							page.ScrollingEnabled = true
							c1:Disconnect()
							c2:Disconnect()
						end
					end)
				end
			end)

			regFlag(sCfg.Flag, handle)
			return handle
		end

		function tab:AddDropdown(dCfg)
			dCfg = type(dCfg) == "table" and dCfg or {}
			local items = dCfg.Items or {}
			local selIdx = 1
			local selItem = items[1]

			local function resolveSelection(target)
				if type(target) == "number" then
					selIdx = math.clamp(target, 1, math.max(1, #items))
					selItem = items[selIdx]
				else
					for i, v in ipairs(items) do
						if v == target then
							selIdx = i
							selItem = v
							return
						end
					end
				end
			end
			resolveSelection(dCfg.Default or 1)

			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				Size = UDim2.new(1, 0, 0, 32),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			Util.MakeBevel(box, false, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(0.45, -10, 1, 0),
				Font = Enum.Font.SourceSans,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = dCfg.Name or "Selector",
				ZIndex = 16,
				Parent = box,
			})
			local dropBtn = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Well,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.new(0.55, -8, 0, 22),
				ZIndex = 16,
				Parent = box,
			})
			Util.MakeBevel(dropBtn, true, 17)
			local selLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(7, 0),
				Size = UDim2.new(1, -24, 1, 0),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = tostring(selItem or "None"),
				ZIndex = 18,
				Parent = dropBtn,
			})
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -3, 0, 0),
				Size = UDim2.fromOffset(16, 22),
				Font = Enum.Font.SourceSansBold,
				TextSize = 11,
				TextColor3 = Chrome.MutedText,
				Text = "▼",
				ZIndex = 18,
				Parent = dropBtn,
			})

			local handle = { _Type = "Dropdown" }
			local function render()
				selLbl.Text = tostring(selItem or "None")
			end
			function handle:Set(valOrIdx, silent)
				resolveSelection(valOrIdx)
				render()
				if not silent and dCfg.Callback then
					task.spawn(dCfg.Callback, selItem, selIdx)
				end
			end
			function handle:SetItems(newItems, defaultVal)
				items = newItems or {}
				selIdx = 1
				selItem = items[1]
				resolveSelection(defaultVal or 1)
				render()
			end
			function handle:Get()
				return selItem, selIdx
			end

			dropBtn.MouseButton1Click:Connect(function()
				self.Window:PlaySFX("Click")
				local menuItems = {}
				for i, itemVal in ipairs(items) do
					table.insert(menuItems, {
						Text = tostring(itemVal),
						Callback = function()
							handle:Set(i, false)
						end,
					})
				end
				local absPos = dropBtn.AbsolutePosition
				local absSize = dropBtn.AbsoluteSize
				self.Window:_ShowPopup(Vector2.new(absPos.X, absPos.Y + absSize.Y + 2), menuItems)
			end)

			regFlag(dCfg.Flag, handle)
			return handle
		end
		tab.AddSelector = tab.AddDropdown

		function tab:AddKeybind(kCfg)
			kCfg = type(kCfg) == "table" and kCfg or {}
			local boundKey = kCfg.Default or Enum.KeyCode.E
			local listening = false

			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				Size = UDim2.new(1, 0, 0, 30),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			Util.MakeBevel(box, false, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(0.6, -10, 1, 0),
				Font = Enum.Font.SourceSans,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = kCfg.Name or "Keybind",
				ZIndex = 16,
				Parent = box,
			})
			local keyBtn = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Well,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.fromOffset(92, 22),
				ZIndex = 16,
				Parent = box,
			})
			Util.MakeBevel(keyBtn, true, 17)
			local keyLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextColor3 = self.Window:GetTheme().Glow,
				Text = "[" .. boundKey.Name .. "]",
				ZIndex = 18,
				Parent = keyBtn,
			})
			self.Window:_BindAccent(keyLbl, "TextColor3", "Glow")

			local handle = { _Type = "Keybind" }
			function handle:Set(newKey, silent)
				if typeof(newKey) == "EnumItem" then
					boundKey = newKey
				elseif type(newKey) == "string" and Enum.KeyCode[newKey] then
					boundKey = Enum.KeyCode[newKey]
				end
				keyLbl.Text = "[" .. boundKey.Name .. "]"
				if not silent and kCfg.ChangedCallback then
					task.spawn(kCfg.ChangedCallback, boundKey)
				end
			end
			function handle:Get()
				return boundKey
			end

			keyBtn.MouseButton1Click:Connect(function()
				self.Window:PlaySFX("Click")
				listening = true
				keyLbl.Text = "[...]"
			end)

			self.Window:_Track(UserInputService.InputBegan:Connect(function(inp, gp)
				if self.Window._Destroyed then
					return
				end
				if listening and inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode ~= Enum.KeyCode.Unknown then
					listening = false
					if inp.KeyCode == Enum.KeyCode.Escape then
						keyLbl.Text = "[" .. boundKey.Name .. "]"
					else
						handle:Set(inp.KeyCode, false)
					end
				elseif not listening and not gp and not UserInputService:GetFocusedTextBox() and inp.KeyCode == boundKey then
					if kCfg.Callback then
						task.spawn(kCfg.Callback, boundKey)
					end
				end
			end))

			regFlag(kCfg.Flag, handle)
			return handle
		end

		function tab:AddTextbox(xCfg)
			xCfg = type(xCfg) == "table" and xCfg or {}
			local box = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				Size = UDim2.new(1, 0, 0, 32),
				LayoutOrder = nextOrder(),
				ZIndex = 15,
				Parent = page,
			})
			Util.MakeBevel(box, false, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(0.42, -10, 1, 0),
				Font = Enum.Font.SourceSans,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = xCfg.Name or "Input",
				ZIndex = 16,
				Parent = box,
			})
			local fieldFrame = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Well,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.new(0.58, -8, 0, 22),
				ZIndex = 16,
				Parent = box,
			})
			Util.MakeBevel(fieldFrame, true, 17)
			local tb = Util.Create("TextBox", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(6, 0),
				Size = UDim2.new(1, -12, 1, 0),
				Font = Enum.Font.Code,
				TextSize = 12,
				ClearTextOnFocus = xCfg.ClearOnFocus == true,
				PlaceholderText = xCfg.Placeholder or "",
				PlaceholderColor3 = Chrome.MutedText,
				TextColor3 = Chrome.Text,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = tostring(xCfg.Default or ""),
				ZIndex = 18,
				Parent = fieldFrame,
			})

			local handle = { _Type = "Textbox" }
			function handle:Set(text, silent)
				tb.Text = tostring(text or "")
				if not silent and xCfg.Callback then
					task.spawn(xCfg.Callback, tb.Text, false)
				end
			end
			function handle:Get()
				return tb.Text
			end

			tb.FocusLost:Connect(function(enterPressed)
				if xCfg.Callback then
					task.spawn(xCfg.Callback, tb.Text, enterPressed)
				end
			end)

			regFlag(xCfg.Flag, handle)
			return handle
		end

		table.insert(self._Tabs, tab)
		if #self._Tabs == 1 then
			self:SelectTab(tabName)
		end
		return tab
	end

	--------------------------------------------------------------------------------
	-- FIRST-EXECUTION STARTUP INTRO (CLASSIC VGUI BOOTSTRAP)
	--------------------------------------------------------------------------------
	local function playStartupIntro()
		if config.Intro == false then
			win:SetVisible(true)
			return
		end

		local t = win:GetTheme()
		local introW, introH = 316, 118
		local card = Util.Create("TextButton", {
			Name = "SmileOS_Intro",
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.48),
			Size = UDim2.fromOffset(14, 2),
			ClipsDescendants = true,
			ZIndex = 600,
			Parent = rootFrame,
		})
		Util.MakeBevel(card, false, 601)

		local inner = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(introW, introH),
			ZIndex = 601,
			Parent = card,
		})

		local iHead = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = t.HeaderA,
			Position = UDim2.fromOffset(3, 3),
			Size = UDim2.new(1, -6, 0, 22),
			ZIndex = 602,
			Parent = inner,
		})
		Util.Create("UIGradient", { Color = ColorSequence.new(t.HeaderA, t.HeaderB), Parent = iHead })
		Util.DrawPixelIcon(iHead, "core", 14, 603).Position = UDim2.fromOffset(5, 4)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(23, 0),
			Size = UDim2.new(1, -28, 1, 0),
			Font = Enum.Font.Code,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = t.HeaderText,
			Text = string.format("SmileOS v%s // INIT", SmileOS.Version),
			ZIndex = 603,
			Parent = iHead,
		})

		local well = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Well,
			Position = UDim2.fromOffset(8, 30),
			Size = UDim2.new(1, -16, 0, 56),
			ZIndex = 602,
			Parent = inner,
		})
		Util.MakeBevel(well, true, 603)

		local introIcon = Util.DrawPixelIcon(well, win.MascotEnabled and "smile_cool" or win.Icon, 32, 604)
		introIcon.Position = UDim2.fromOffset(10, 12)

		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(52, 8),
			Size = UDim2.new(1, -60, 0, 20),
			Font = Enum.Font.SourceSansBold,
			TextSize = 16,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Chrome.Text,
			Text = config.IntroTitle or win.Title,
			ZIndex = 604,
			Parent = well,
		})

		local bootLine = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(52, 29),
			Size = UDim2.new(1, -60, 0, 16),
			Font = Enum.Font.Code,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = t.Glow,
			Text = "> MOUNTING CHROME...",
			ZIndex = 604,
			Parent = well,
		})

		-- 16-segment classic progress bar
		local barWell = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Well,
			Position = UDim2.fromOffset(8, 92),
			Size = UDim2.new(1, -16, 0, 18),
			ZIndex = 602,
			Parent = inner,
		})
		Util.MakeBevel(barWell, true, 603)

		local segHost = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(4, 4),
			Size = UDim2.new(1, -8, 1, -8),
			ZIndex = 604,
			Parent = barWell,
		})
		local segs = {}
		local segCount = 16
		for i = 1, segCount do
			local seg = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = t.Accent,
				BackgroundTransparency = 0.85,
				Position = UDim2.new((i - 1) / segCount, 1, 0, 0),
				Size = UDim2.new(1 / segCount, -2, 1, 0),
				ZIndex = 605,
				Parent = segHost,
			})
			segs[i] = seg
		end

		card.MouseButton1Click:Connect(function()
			win._IntroSkipped = true
		end)

		task.spawn(function()
			win:PlaySFX("Notify")
			local twX = Util.Tween(card, 0.08, { Size = UDim2.fromOffset(introW, 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			if twX then twX.Completed:Wait() end
			if win._Destroyed or win._IntroSkipped then
				if card.Parent then card:Destroy() end
				if not win._Destroyed and not win.Visible then win:SetVisible(true) end
				return
			end

			local twY = Util.Tween(card, 0.13, { Size = UDim2.fromOffset(introW, introH) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
			if twY then twY.Completed:Wait() end

			local stages = {
				[1] = "> MOUNTING CHROME...",
				[5] = "> BINDING VGUI LAYERS...",
				[10] = "> SYNCING TELEMETRY...",
				[14] = "> HANDSHAKE OK",
			}
			for i = 1, segCount do
				if win._Destroyed or win._IntroSkipped then break end
				if stages[i] then
					bootLine.Text = stages[i]
				end
				segs[i].BackgroundTransparency = 0
				if i == segCount and win.MascotEnabled then
					introIcon:Destroy()
					introIcon = Util.DrawPixelIcon(well, "smile_happy", 32, 604)
					introIcon.Position = UDim2.fromOffset(10, 12)
				end
				task.wait(0.038)
			end

			if not win._Destroyed and not win._IntroSkipped then
				task.wait(0.14)
			end

			if card.Parent then
				local twC1 = Util.Tween(card, 0.07, { Size = UDim2.fromOffset(introW, 2) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
				if twC1 then twC1.Completed:Wait() end
				if card.Parent then
					local twC2 = Util.Tween(card, 0.05, { Size = UDim2.fromOffset(8, 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					if twC2 then twC2.Completed:Wait() end
				end
				if card.Parent then card:Destroy() end
			end

			if not win._Destroyed and not win.Visible then
				win:SetVisible(true)
			end
		end)
	end

	task.defer(playStartupIntro)

	--------------------------------------------------------------------------------
	-- TELEMETRY LOOP & CLEANUP
	--------------------------------------------------------------------------------
	local frameCount = 0
	local lastTick = os.clock()
	win:_Track(RunService.RenderStepped:Connect(function()
		if win._Destroyed then
			return
		end
		frameCount += 1
		local now = os.clock()
		local elapsed = now - lastTick
		if elapsed >= 0.5 then
			win._FPS = math.floor((frameCount / elapsed) + 0.5)
			frameCount = 0
			lastTick = now
			telemetryLbl.Text = string.format("%d FPS | %dms", win._FPS, Util.FormatPing())
		end
	end))

	function win:Destroy()
		if self._Destroyed then
			return
		end
		self._Destroyed = true
		cancelAnimTweens()
		for _, c in ipairs(self._Connections) do
			pcall(function()
				c:Disconnect()
			end)
		end
		table.clear(self._Connections)
		if self.OnUnload then
			pcall(self.OnUnload)
		end
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
		if reg[regKey] == self then
			reg[regKey] = nil
		end
	end

	reg[regKey] = win
	return win
end

--------------------------------------------------------------------------------
-- LEGACY v2.0.x COMPATIBILITY LAYER (SmileOS:Boot / osShell)
--------------------------------------------------------------------------------
function SmileOS:Boot(bootConfig)
	bootConfig = type(bootConfig) == "table" and bootConfig or {}

	local isTouch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

	local shell = {
		_Destroyed = false,
		_FPS = 60,
		_PrimaryWindow = nil,
		_WindowCount = 0,
		_BootConfig = bootConfig,
		_PendingShortcuts = {},
		_PendingNotifs = {},
		_ShortcutTab = nil,
		_BootStatus = nil,
	}

	local frames, elapsed = 0, 0
	local fpsConn = RunService.RenderStepped:Connect(function(dt)
		if shell._Destroyed then return end
		frames += 1
		elapsed += dt
		if elapsed >= 0.25 then
			shell._FPS = math.floor((frames / elapsed) + 0.5)
			frames, elapsed = 0, 0
		end
	end)

	local function flushShortcuts(win)
		if #shell._PendingShortcuts == 0 then return end
		if not shell._ShortcutTab then
			shell._ShortcutTab = win:CreateTab({ Name = "Shortcuts", Icon = "bolt" })
			shell._ShortcutTab:AddSection("Legacy Shortcuts")
		end
		for _, sc in ipairs(shell._PendingShortcuts) do
			shell._ShortcutTab:AddButton({
				Name = sc.Name or "Action",
				Callback = function()
					if type(sc.OnOpen) == "function" then
						sc.OnOpen()
					end
				end,
			})
		end
		table.clear(shell._PendingShortcuts)
	end

	function shell:CreateWindow(winConfig)
		winConfig = type(winConfig) == "table" and winConfig or {}
		self._WindowCount += 1
		local isPrimary = (self._WindowCount == 1)

		local baseGuiName = winConfig.GuiName or bootConfig.GuiName or "SMILEOS_LEGACY_UI"
		local merged = {}
		for k, v in pairs(winConfig) do
			merged[k] = v
		end

		merged.Title = winConfig.Title or bootConfig.Name or "SmileOS 2.0"
		merged.GuiName = isPrimary and baseGuiName or (baseGuiName .. "_SUB_" .. tostring(self._WindowCount))
		if merged.ToggleKey == nil then
			merged.ToggleKey = bootConfig.ToggleKey or Enum.KeyCode.RightShift
		end
		if merged.Theme == nil then
			merged.Theme = bootConfig.Theme
		end
		if merged.Mascot == nil then
			merged.Mascot = (bootConfig.Mascot ~= false)
		end
		if merged.SFX == nil then
			merged.SFX = bootConfig.SFX
		end
		if merged.Intro == nil and bootConfig.BootSplash ~= nil then
			merged.Intro = bootConfig.BootSplash
		end
		if merged.ShowMobilePill == nil then
			merged.ShowMobilePill = isPrimary and isTouch or false
		end

		local userWinUnload = winConfig.OnUnload
		local userBootUnload = bootConfig.OnUnload
		if isPrimary then
			merged.OnUnload = function()
				self._Destroyed = true
				pcall(function() fpsConn:Disconnect() end)
				if type(userWinUnload) == "function" then pcall(userWinUnload) end
				if type(userBootUnload) == "function" then pcall(userBootUnload) end
			end
		end

		local win = SmileOS:CreateWindow(merged)

		if type(win.Focus) ~= "function" then
			function win:Focus()
				if type(self.SetVisible) == "function" then self:SetVisible(true) end
				if type(self.Restore) == "function" then self:Restore() end
			end
		end

		local origCreateTab = win.CreateTab
		function win:CreateTab(...)
			local tab = origCreateTab(self, ...)
			local origAddDropdown = tab.AddDropdown
			function tab:AddDropdown(cfg)
				local drop = origAddDropdown(self, cfg)
				if type(cfg) == "table" and type(cfg.Default) == "number" and type(cfg.Items) == "table" then
					local targetItem = cfg.Items[cfg.Default]
					if targetItem ~= nil and type(drop.Get) == "function" and drop:Get() == nil and type(drop.Set) == "function" then
						drop:Set(targetItem, true)
					end
				end
				return drop
			end
			if tab.AddSelector then
				tab.AddSelector = tab.AddDropdown
			end
			return tab
		end

		if isPrimary and not self._PrimaryWindow then
			self._PrimaryWindow = win
			if self._BootStatus and type(win.SetStatus) == "function" then
				win:SetStatus(self._BootStatus)
			end
			for _, n in ipairs(self._PendingNotifs) do
				win:Notify(n[1], n[2], n[3])
			end
			table.clear(self._PendingNotifs)
			flushShortcuts(win)
		end

		return win
	end

	function shell:AddShortcut(sc)
		if type(sc) ~= "table" then return end
		table.insert(self._PendingShortcuts, sc)
		if self._PrimaryWindow then
			flushShortcuts(self._PrimaryWindow)
		end
	end

	function shell:Notify(title, msg, duration)
		if self._PrimaryWindow and type(self._PrimaryWindow.Notify) == "function" then
			self._PrimaryWindow:Notify(title, msg, duration)
		else
			table.insert(self._PendingNotifs, { title, msg, duration })
		end
	end

	function shell:SetStatus(text)
		self._BootStatus = text
		if self._PrimaryWindow and type(self._PrimaryWindow.SetStatus) == "function" then
			self._PrimaryWindow:SetStatus(text)
		end
	end

	function shell:SetMascotMood(mood, duration)
		if self._PrimaryWindow and type(self._PrimaryWindow.SetMascotMood) == "function" then
			self._PrimaryWindow:SetMascotMood(mood, duration)
		end
	end

	function shell:Destroy()
		self._Destroyed = true
		pcall(function() fpsConn:Disconnect() end)
		if self._PrimaryWindow and type(self._PrimaryWindow.Destroy) == "function" then
			self._PrimaryWindow:Destroy()
		elseif type(bootConfig.OnUnload) == "function" then
			pcall(bootConfig.OnUnload)
		end
	end

	return shell
end

return SmileOS
