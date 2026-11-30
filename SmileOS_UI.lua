--[[
	SmileOS 2.0 Desktop Shell & UI Library
	Retro OS Shell, Multi-Window Manager, Reactive Pixel Mascot & Native Applets
	Compatible with PC & Mobile Roblox Executors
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
SmileOS.Version = "2.0.1"

--------------------------------------------------------------------------------
-- CONSTANTS & PALETTES
--------------------------------------------------------------------------------
local DEFAULT_TIPS = {
	'Tap the top <font color="#FF4A4A">SmileOS</font> pill (or press <font color="#FF4A4A">[RightShift]</font> on PC) to toggle the Shell.',
	'Open <font color="#40DCF5">SmileTerm</font> from the Start menu and type <font color="#4CD66A">help</font> to inspect or modify live flags!',
	'Visit <font color="#FFCC4D">Display Properties</font> to switch themes, adjust backdrop opacity, or scale the UI for mobile.',
	'Right-click the taskbar or any window title bar for quick OS actions.',
}

local ThemePresets = {
	["Crimson 2.0"] = {
		HeaderA = Color3.fromRGB(132, 18, 25),
		HeaderB = Color3.fromRGB(205, 40, 50),
		HeaderText = Color3.fromRGB(255, 255, 255),
		Accent = Color3.fromRGB(186, 32, 42),
		AccentHover = Color3.fromRGB(214, 48, 58),
		AccentText = Color3.fromRGB(255, 255, 255),
		DesktopTint = Color3.fromRGB(18, 12, 14),
		CrtGlow = Color3.fromRGB(255, 82, 82),
		BannerText = Color3.fromRGB(255, 215, 215),
	},
	["Cobalt 95"] = {
		HeaderA = Color3.fromRGB(12, 34, 94),
		HeaderB = Color3.fromRGB(34, 86, 178),
		HeaderText = Color3.fromRGB(255, 255, 255),
		Accent = Color3.fromRGB(26, 74, 160),
		AccentHover = Color3.fromRGB(40, 96, 192),
		AccentText = Color3.fromRGB(255, 255, 255),
		DesktopTint = Color3.fromRGB(12, 42, 54),
		CrtGlow = Color3.fromRGB(94, 210, 255),
		BannerText = Color3.fromRGB(210, 232, 255),
	},
	["Amber BIOS"] = {
		HeaderA = Color3.fromRGB(122, 64, 8),
		HeaderB = Color3.fromRGB(198, 118, 22),
		HeaderText = Color3.fromRGB(255, 248, 230),
		Accent = Color3.fromRGB(178, 98, 16),
		AccentHover = Color3.fromRGB(208, 124, 28),
		AccentText = Color3.fromRGB(255, 250, 235),
		DesktopTint = Color3.fromRGB(20, 14, 6),
		CrtGlow = Color3.fromRGB(255, 190, 64),
		BannerText = Color3.fromRGB(255, 234, 188),
	},
	["Terminal Green"] = {
		HeaderA = Color3.fromRGB(16, 74, 38),
		HeaderB = Color3.fromRGB(32, 138, 68),
		HeaderText = Color3.fromRGB(240, 255, 244),
		Accent = Color3.fromRGB(28, 118, 58),
		AccentHover = Color3.fromRGB(38, 146, 74),
		AccentText = Color3.fromRGB(245, 255, 248),
		DesktopTint = Color3.fromRGB(8, 20, 12),
		CrtGlow = Color3.fromRGB(82, 242, 128),
		BannerText = Color3.fromRGB(205, 255, 220),
	},
}

local Chrome = {
	Face = Color3.fromRGB(204, 204, 210),
	FaceLight = Color3.fromRGB(224, 224, 230),
	FaceDark = Color3.fromRGB(176, 176, 184),
	Panel = Color3.fromRGB(216, 216, 222),
	Rail = Color3.fromRGB(192, 192, 200),
	BevelLight = Color3.fromRGB(252, 252, 255),
	BevelMidLight = Color3.fromRGB(232, 232, 238),
	BevelDark = Color3.fromRGB(94, 94, 104),
	BevelShadow = Color3.fromRGB(40, 40, 48),
	InactiveHeaderA = Color3.fromRGB(110, 110, 120),
	InactiveHeaderB = Color3.fromRGB(142, 142, 152),
	InactiveText = Color3.fromRGB(224, 224, 230),
	Text = Color3.fromRGB(24, 24, 30),
	MutedText = Color3.fromRGB(78, 78, 90),
	Danger = Color3.fromRGB(178, 30, 38),
	Success = Color3.fromRGB(44, 168, 74),
	Warning = Color3.fromRGB(218, 154, 34),
	CrtBg = Color3.fromRGB(12, 14, 18),
	CrtBorder = Color3.fromRGB(28, 32, 40),
	CrtText = Color3.fromRGB(216, 226, 236),
	CrtDim = Color3.fromRGB(120, 134, 150),
}

local DEFAULT_SOUNDS = {
	Click = "rbxasset://sounds/button.wav",
	Hover = "rbxasset://sounds/switch.mp3",
	Toggle = "rbxasset://sounds/clickfast.mp3",
	Notify = "rbxasset://sounds/electronicpingshort.wav",
	Error = "rbxasset://sounds/bass.mp3",
}

--------------------------------------------------------------------------------
-- 16x16 FRAME-DRAWN PIXEL ICONS (RUN-LENGTH MERGED)
--------------------------------------------------------------------------------
local PixelIcons = {
	smile_idle = {
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 214, 64), W = Color3.fromRGB(255, 244, 164), R = Color3.fromRGB(218, 46, 56) },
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
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 214, 64), W = Color3.fromRGB(255, 244, 164), R = Color3.fromRGB(218, 46, 56) },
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
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 214, 64), W = Color3.fromRGB(255, 244, 164), R = Color3.fromRGB(230, 56, 68), P = Color3.fromRGB(255, 130, 145) },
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
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 214, 64), B = Color3.fromRGB(32, 34, 42), C = Color3.fromRGB(115, 225, 255) },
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
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 200, 72), R = Color3.fromRGB(218, 46, 56) },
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
	smile_busy = {
		p = { K = Color3.fromRGB(18, 18, 22), Y = Color3.fromRGB(255, 214, 64), W = Color3.fromRGB(255, 248, 220) },
		r = {
			".....KKKKKK.....",
			"...KKYYYYYYKK...",
			"..KYYYYYYYYYYK..",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"KYYYWWKYYWWKYYYK",
			"KYYYWWKYYWWKYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYYYYYYYYYYYK",
			"KYYYYKKKKKKYYYYK",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			"..KYYYYYYYYYYK..",
			"...KKYYYYYYKK...",
			".....KKKKKK.....",
		},
	},
	tip = {
		p = { K = Color3.fromRGB(22, 22, 28), Y = Color3.fromRGB(255, 220, 68), W = Color3.fromRGB(255, 248, 195), G = Color3.fromRGB(142, 146, 160) },
		r = {
			"......KKKK......",
			"....KKYYYYKK....",
			"...KYWWYYYYYK...",
			"..KYWYYYYYYYYK..",
			"..KYYYYYYYYYYK..",
			"..KYYYYYYYYYYK..",
			"...KYYYYYYYYK...",
			"....KYYYYYYK....",
			".....KYYYYK.....",
			".....KGGGGK.....",
			".....KKKKKK.....",
			".....KGGGGK.....",
			"......KKKK......",
			"................",
			".......KK.......",
			"................",
		},
	},
	core = {
		p = { K = Color3.fromRGB(22, 22, 28), G = Color3.fromRGB(130, 134, 146), R = Color3.fromRGB(196, 40, 48), C = Color3.fromRGB(70, 210, 235) },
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
		p = { K = Color3.fromRGB(22, 22, 28), C = Color3.fromRGB(64, 186, 235), R = Color3.fromRGB(205, 48, 56) },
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
		p = { K = Color3.fromRGB(22, 22, 28), R = Color3.fromRGB(205, 42, 52) },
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
		p = { K = Color3.fromRGB(22, 22, 28), G = Color3.fromRGB(162, 166, 178), B = Color3.fromRGB(20, 32, 46), C = Color3.fromRGB(76, 220, 180) },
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
		p = { K = Color3.fromRGB(22, 22, 28), G = Color3.fromRGB(148, 152, 164), L = Color3.fromRGB(210, 214, 222) },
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
		p = { K = Color3.fromRGB(22, 22, 28), Y = Color3.fromRGB(255, 206, 48), O = Color3.fromRGB(235, 134, 24) },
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
		p = { K = Color3.fromRGB(14, 16, 22), G = Color3.fromRGB(76, 230, 118), B = Color3.fromRGB(165, 170, 182) },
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
	taskmgr = {
		p = { K = Color3.fromRGB(12, 18, 14), B = Color3.fromRGB(158, 162, 174), G = Color3.fromRGB(68, 232, 110), Y = Color3.fromRGB(255, 208, 60) },
		r = {
			".BBBBBBBBBBBBBB.",
			".BKKKKKKKKKKKKB.",
			".BKKKKKKKKKKKKB.",
			".BKKKKKKGKKKKKB.",
			".BKKKKKGGKKKKKB.",
			".BKKGKKGKGKKKKB.",
			".BKGKGKGKKGGKKB.",
			".BKGKKGGKKKKGKB.",
			".BGKKKKKKKKKKGB.",
			".BKKYYYYYYYYKKB.",
			".BKKKKKKKKKKKKB.",
			".BBBBBBBBBBBBBB.",
			"....KKKKKKKK....",
			"...BBBBBBBBBB...",
			"................",
			"................",
		},
	},
	display = {
		p = { K = Color3.fromRGB(20, 22, 28), G = Color3.fromRGB(168, 172, 184), R = Color3.fromRGB(210, 48, 58), C = Color3.fromRGB(58, 168, 224), Y = Color3.fromRGB(246, 206, 62) },
		r = {
			".KKKKKKKKKKKKKK.",
			".KGGGGGGGGGGGGK.",
			".KGRRRRRCCCCCCK.",
			".KGRRRRRCCCCCCK.",
			".KGRRRRRCCCCCCK.",
			".KGGGGGGYYYYYYK.",
			".KGRRRRRYYYYYYK.",
			".KGRRRRRYYYYYYK.",
			".KGGGGGGGGGGGGK.",
			".KKKKKKKKKKKKKK.",
			".....KKKKKK.....",
			"....KGGGGGGK....",
			"...KKKKKKKKKK...",
			"................",
			"................",
			"................",
		},
	},
	folder = {
		p = { K = Color3.fromRGB(26, 22, 14), Y = Color3.fromRGB(245, 202, 72), D = Color3.fromRGB(208, 158, 40), L = Color3.fromRGB(255, 232, 138) },
		r = {
			"................",
			"..KKKKK.........",
			".KLLLLLK........",
			".KYYYYYYKKKKKKK.",
			".KLLLLLLLLLLLLK.",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			".KYYYYYYYYYYYYK.",
			".KDDDDDDDDDDDDK.",
			".KKKKKKKKKKKKKK.",
			"................",
			"................",
			"................",
			"................",
		},
	},
	file = {
		p = { K = Color3.fromRGB(24, 24, 30), W = Color3.fromRGB(245, 245, 250), G = Color3.fromRGB(168, 172, 184), B = Color3.fromRGB(92, 108, 142) },
		r = {
			"..KKKKKKKK......",
			"..KWWWWWWKK.....",
			"..KWWWWWWWGK....",
			"..KWWBBBBWWKK...",
			"..KWWWWWWWWWK...",
			"..KWWBBBBBBWK...",
			"..KWWWWWWWWWK...",
			"..KWWBBBBBBWK...",
			"..KWWWWWWWWWK...",
			"..KWWBBBBWWWK...",
			"..KWWWWWWWWWK...",
			"..KGGGGGGGGGK...",
			"..KKKKKKKKKKK...",
			"................",
			"................",
			"................",
		},
	},
	info = {
		p = { K = Color3.fromRGB(18, 22, 34), B = Color3.fromRGB(48, 114, 212), W = Color3.fromRGB(250, 252, 255) },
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
		p = { K = Color3.fromRGB(24, 20, 12), Y = Color3.fromRGB(246, 198, 48), R = Color3.fromRGB(210, 42, 42) },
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
-- INTERNAL UTILITIES & BEVEL ENGINE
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
	local info = TweenInfo.new(duration or 0.14, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
	local tw = TweenService:Create(inst, info, props)
	tw:Play()
	return tw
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

function Util.AttachPress(button, bevel, contentFrame, shell, isDanger)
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
			if shell and isDanger then
				shell:SetMascotMood("uhoh", 0.9)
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

function Util.FormatMemoryMb()
	local ok, mb = pcall(function()
		return Stats:GetTotalMemoryUsageMb()
	end)
	if ok and type(mb) == "number" then
		return math.floor(mb + 0.5)
	end
	return 0
end

function Util.GetFS()
	local env = Util.GetRegistry()
	local function pick(name)
		local g = rawget(env, name)
		if type(g) == "function" then
			return g
		end
		return nil
	end
	local listfilesFn = type(listfiles) == "function" and listfiles or pick("listfiles")
	local isfolderFn = type(isfolder) == "function" and isfolder or pick("isfolder")
	local isfileFn = type(isfile) == "function" and isfile or pick("isfile")
	local readfileFn = type(readfile) == "function" and readfile or pick("readfile")
	return {
		listfiles = listfilesFn,
		isfolder = isfolderFn,
		isfile = isfileFn,
		readfile = readfileFn,
		HasBrowser = (listfilesFn ~= nil and readfileFn ~= nil),
		HasRead = (readfileFn ~= nil),
	}
end

--------------------------------------------------------------------------------
-- SHELL CONSTRUCTOR: SmileOS:Boot(config)
--------------------------------------------------------------------------------
function SmileOS:Boot(config)
	config = type(config) == "table" and config or {}
	local guiName = config.GuiName or "SMILEOS_SHELL"
	local reg = Util.GetRegistry()
	local regKey = "__SMILEOS_ACTIVE__" .. guiName
	if reg[regKey] and type(reg[regKey].Destroy) == "function" then
		pcall(function()
			reg[regKey]:Destroy()
		end)
	end

	local shell = setmetatable({}, SmileOS)
	shell.Name = config.Name or "SmileOS 2.0"
	shell.GuiName = guiName
	shell.ToggleKey = config.ToggleKey ~= nil and config.ToggleKey or Enum.KeyCode.RightShift
	shell.Tips = (type(config.Tips) == "table" and #config.Tips > 0) and config.Tips or DEFAULT_TIPS
	shell.KeybindsText = config.KeybindsText or "[RightShift] / Mobile Pill: Toggle Shell"
	shell.SFXEnabled = config.SFX ~= false
	shell.SoundIds = config.Sounds or DEFAULT_SOUNDS
	shell.BackdropTransparency = config.BackdropTransparency ~= nil and math.clamp(config.BackdropTransparency, 0, 1) or 0.84
	shell.ScanlinesEnabled = config.Scanlines ~= false
	shell.MascotEnabled = config.Mascot ~= false
	shell.ShowTipsOnStartup = config.TipDialog ~= false and config.ShowTipOfTheDay ~= false
	shell.OnUnload = config.OnUnload
	shell.Visible = true
	shell._Destroyed = false
	shell._Connections = {}
	shell._Windows = {}
	shell._WindowOrder = 10
	shell._FocusedWindow = nil
	shell._Shortcuts = {}
	shell._Commands = {}
	shell._CustomStartItems = {}
	shell._ThemeName = ThemePresets[config.Theme] and config.Theme or "Crimson 2.0"
	shell._ThemeBindings = {
		Accents = {},
		HeaderActive = {},
	}
	shell._FPS = 60
	shell._FPSHistory = {}
	shell._StatusText = "READY"
	shell._MascotMood = "idle"
	shell._MascotResetAt = 0
	shell._MascotHooks = {}
	shell._ManualScale = nil
	shell._TipIndex = 1
	shell._Sounds = {}

	function shell:_Track(conn)
		if conn then
			table.insert(self._Connections, conn)
		end
		return conn
	end

	function shell:GetTheme()
		return ThemePresets[self._ThemeName] or ThemePresets["Crimson 2.0"]
	end

	-- Root ScreenGui & Scaled Full-Screen ShellRoot
	local parentGui = Util.SafeParent()
	local screenGui = Util.Create("ScreenGui", {
		Name = guiName,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = config.DisplayOrder or 50,
		Parent = parentGui,
	})
	shell.ScreenGui = screenGui

	local rootFrame = Util.Create("Frame", {
		Name = "ShellRoot",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Parent = screenGui,
	})
	shell.Root = rootFrame

	local uiScale = Util.Create("UIScale", {
		Name = "AutoScale",
		Scale = 1,
		Parent = rootFrame,
	})
	shell._UIScale = uiScale

	local function getViewport()
		local cam = workspace.CurrentCamera
		return cam and cam.ViewportSize or Vector2.new(1280, 720)
	end

	local function computeAutoScale()
		if shell._ManualScale then
			return shell._ManualScale
		end
		local vp = getViewport()
		local minDim = math.min(vp.X, vp.Y)
		if minDim <= 360 then
			return 0.76
		elseif minDim <= 460 then
			return 0.82
		elseif minDim <= 600 then
			return 0.90
		elseif vp.X >= 2200 then
			return 1.15
		end
		return 1
	end

	function shell:GetScale()
		return uiScale.Scale
	end

	function shell:GetSafeTop()
		local ok, topInset = pcall(function()
			return GuiService:GetGuiInset()
		end)
		local rawY = (ok and topInset) and topInset.Y or 56
		return math.max(12, math.floor(rawY / self:GetScale()) + 8)
	end

	function shell:GetVirtualSize()
		local vp = getViewport()
		local s = self:GetScale()
		return Vector2.new(vp.X / s, vp.Y / s)
	end

	-- Layers (IMPORTANT: DesktopLayer and WindowsLayer have Active = false so gameplay touch/mouse passes through)
	local desktopLayer = Util.Create("Frame", {
		Name = "DesktopLayer",
		Active = false,
		BackgroundColor3 = shell:GetTheme().DesktopTint,
		BackgroundTransparency = shell.BackdropTransparency,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, -34),
		ZIndex = 1,
		Parent = rootFrame,
	})
	shell.DesktopLayer = desktopLayer

	local scanlinesFrame = Util.Create("Frame", {
		Name = "Scanlines",
		Active = false,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, 1),
		Visible = shell.ScanlinesEnabled,
		ZIndex = 2,
		Parent = desktopLayer,
	})
	for i = 0, 44 do
		Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.93,
			Position = UDim2.new(0, 0, i / 45, 0),
			Size = UDim2.new(1, 0, 0, 1),
			ZIndex = 2,
			Parent = scanlinesFrame,
		})
	end
	shell._Scanlines = scanlinesFrame

	local shortcutsHolder = Util.Create("Frame", {
		Name = "DesktopShortcuts",
		Active = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 68),
		Size = UDim2.new(0, 180, 1, -86),
		ZIndex = 4,
		Parent = desktopLayer,
	})
	Util.Create("UIGridLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		CellSize = UDim2.fromOffset(74, 72),
		CellPadding = UDim2.fromOffset(8, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = shortcutsHolder,
	})
	shell._ShortcutsHolder = shortcutsHolder

	local windowsLayer = Util.Create("Frame", {
		Name = "WindowsLayer",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, -34),
		ZIndex = 10,
		Parent = rootFrame,
	})
	shell.WindowsLayer = windowsLayer

	local taskbarLayer = Util.Create("Frame", {
		Name = "Taskbar",
		Active = true,
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Face,
		Position = UDim2.new(0, 0, 1, -34),
		Size = UDim2.new(1, 0, 0, 34),
		ZIndex = 500,
		Parent = rootFrame,
	})
	Util.Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.BevelLight,
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 501,
		Parent = taskbarLayer,
	})
	Util.Create("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.BevelMidLight,
		Position = UDim2.fromOffset(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 501,
		Parent = taskbarLayer,
	})
	shell.Taskbar = taskbarLayer

	local startMenuLayer = Util.Create("Frame", {
		Name = "StartMenuLayer",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		ZIndex = 1000,
		Parent = rootFrame,
	})
	shell.StartMenuLayer = startMenuLayer

	local overlayLayer = Util.Create("Frame", {
		Name = "OverlayLayer",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2000,
		Parent = rootFrame,
	})
	shell.OverlayLayer = overlayLayer

	local toastLayer = Util.Create("Frame", {
		Name = "ToastLayer",
		Active = false,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -44),
		Size = UDim2.fromOffset(286, 320),
		ZIndex = 3000,
		Parent = rootFrame,
	})
	Util.Create("UIListLayout", {
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = toastLayer,
	})
	shell.ToastLayer = toastLayer

	local bootLayer = Util.Create("Frame", {
		Name = "BootLayer",
		Active = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		ZIndex = 4000,
		Parent = rootFrame,
	})
	shell.BootLayer = bootLayer

	-- Taskbar Elements (referenced by updateScale)
	local startBtn = Util.Create("TextButton", {
		Name = "StartButton",
		Text = "",
		AutoButtonColor = false,
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Face,
		Position = UDim2.fromOffset(5, 4),
		Size = UDim2.fromOffset(82, 26),
		ZIndex = 505,
		Parent = taskbarLayer,
	})
	local startBevel = Util.MakeBevel(startBtn, false, 506)
	local startInner = Util.Create("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 507,
		Parent = startBtn,
	})
	local mascotSlot = Util.Create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 5),
		Size = UDim2.fromOffset(16, 16),
		ZIndex = 508,
		Parent = startInner,
	})
	Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(26, 0),
		Size = UDim2.new(1, -28, 1, 0),
		Font = Enum.Font.SourceSansBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Chrome.Text,
		Text = "Start",
		ZIndex = 508,
		Parent = startInner,
	})

	local taskStrip = Util.Create("ScrollingFrame", {
		Name = "TaskStrip",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollingDirection = Enum.ScrollingDirection.X,
		Position = UDim2.fromOffset(92, 4),
		Size = UDim2.new(1, -304, 0, 26),
		ZIndex = 505,
		Parent = taskbarLayer,
	})
	Util.Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = taskStrip,
	})
	shell._TaskStrip = taskStrip

	local trayBox = Util.Create("Frame", {
		Name = "SystemTray",
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Rail,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -5, 0, 4),
		Size = UDim2.fromOffset(202, 26),
		ZIndex = 505,
		Parent = taskbarLayer,
	})
	Util.MakeBevel(trayBox, true, 506)

	local trayStatusLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.fromOffset(62, 26),
		Font = Enum.Font.Code,
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Chrome.Text,
		Text = "READY",
		ZIndex = 507,
		Parent = trayBox,
	})
	local trayTelemetryLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(68, 0),
		Size = UDim2.fromOffset(88, 26),
		Font = Enum.Font.Code,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextColor3 = Chrome.MutedText,
		Text = "60 FPS | 0ms",
		ZIndex = 507,
		Parent = trayBox,
	})
	local trayClockLbl = Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 0),
		Size = UDim2.fromOffset(40, 26),
		Font = Enum.Font.Code,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = Chrome.Text,
		Text = os.date("%H:%M"),
		ZIndex = 507,
		Parent = trayBox,
	})

	local function updateScale()
		if shell._Destroyed then
			return
		end
		local s = computeAutoScale()
		uiScale.Scale = s
		-- CRITICAL FIX: compensate UIScale on ShellRoot so the shell always covers 100% of the screen!
		rootFrame.Size = UDim2.fromScale(1 / s, 1 / s)

		local safeTop = shell:GetSafeTop()
		local vSize = shell:GetVirtualSize()
		shortcutsHolder.Position = UDim2.fromOffset(14, safeTop)
		shortcutsHolder.Size = UDim2.new(0, 180, 1, -(safeTop + 14))

		local compactTray = vSize.X < 560
		trayStatusLbl.Visible = not compactTray
		local trayW = compactTray and 140 or 202
		trayBox.Size = UDim2.fromOffset(trayW, 26)
		trayTelemetryLbl.Position = UDim2.fromOffset(compactTray and 6 or 68, 0)
		taskStrip.Size = UDim2.new(1, -(98 + trayW + 10), 0, 26)

		-- Keep non-maximized windows inside screen bounds after rotation/resize
		for _, w in ipairs(shell._Windows) do
			if w.Frame and w.Frame.Parent and not w._Maximized and not w._Closed then
				local fx = w.Frame.Position.X.Offset
				local fy = w.Frame.Position.Y.Offset
				local fw = w.Frame.Size.X.Offset
				local maxX = math.max(0, vSize.X - 60)
				local maxY = math.max(safeTop, vSize.Y - 64)
				w.Frame.Position = UDim2.fromOffset(
					math.clamp(fx, -fw + 60, maxX),
					math.clamp(fy, safeTop - 4, maxY)
				)
			end
		end
	end

	updateScale()
	if workspace.CurrentCamera then
		shell:_Track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
	end

	function shell:SetManualScale(val)
		self._ManualScale = val
		updateScale()
	end

	-- Sound Engine
	local sndFolder = Util.Create("Folder", { Name = "SmileOS_SFX", Parent = screenGui })
	for name, id in pairs(shell.SoundIds) do
		pcall(function()
			local s = Instance.new("Sound")
			s.Name = name
			s.SoundId = id
			s.Volume = (name == "Hover") and 0.14 or 0.28
			s.Parent = sndFolder
			shell._Sounds[name] = s
		end)
	end

	function shell:PlaySFX(name)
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

	-- Theme Bindings
	function shell:_BindAccent(inst, prop, key)
		table.insert(self._ThemeBindings.Accents, { inst = inst, prop = prop, key = key or "Accent" })
		inst[prop] = self:GetTheme()[key or "Accent"]
	end

	function shell:_ApplyTheme(themeName)
		if not ThemePresets[themeName] then
			return
		end
		self._ThemeName = themeName
		local t = self:GetTheme()
		desktopLayer.BackgroundColor3 = t.DesktopTint
		for _, item in ipairs(self._ThemeBindings.Accents) do
			if item.inst and item.inst.Parent then
				item.inst[item.prop] = t[item.key]
			end
		end
		for _, grad in ipairs(self._ThemeBindings.HeaderActive) do
			if grad and grad.Parent then
				grad.Color = ColorSequence.new(t.HeaderA, t.HeaderB)
			end
		end
		for _, win in ipairs(self._Windows) do
			if win._ApplyFocusVisuals then
				win:_ApplyFocusVisuals()
			end
		end
		self:SetMascotMood("cool", 1.5)
	end

	function shell:SetBackdropTransparency(alpha)
		self.BackdropTransparency = math.clamp(alpha, 0, 1)
		desktopLayer.BackgroundTransparency = self.BackdropTransparency
	end

	function shell:SetScanlines(enabled)
		self.ScanlinesEnabled = enabled
		scanlinesFrame.Visible = enabled
	end

	-- Reactive Pixel Smiley Mascot Engine
	function shell:CreateMascotBadge(parent, sizePx, zIndex)
		local holder = Util.Create("Frame", {
			Name = "MascotBadge",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(sizePx or 16, sizePx or 16),
			ZIndex = zIndex or 1,
			Parent = parent,
		})
		local hook = {
			holder = holder,
			sizePx = sizePx or 16,
			zIndex = zIndex or 1,
			current = nil,
		}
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

	function shell:SetMascotMood(mood, duration)
		if not self.MascotEnabled or self._Destroyed then
			return
		end
		self._MascotMood = mood
		self._MascotResetAt = duration and (os.clock() + duration) or 0
		for _, hook in ipairs(self._MascotHooks) do
			hook:Render(mood)
		end
	end

	task.spawn(function()
		while not shell._Destroyed do
			task.wait(0.45)
			if shell._Destroyed then
				break
			end
			if shell._MascotResetAt > 0 and os.clock() >= shell._MascotResetAt then
				shell:SetMascotMood("idle", nil)
			elseif shell._MascotMood == "idle" and math.random() < 0.11 then
				for _, hook in ipairs(shell._MascotHooks) do
					hook:Render("blink")
				end
				task.wait(0.14)
				if not shell._Destroyed and shell._MascotMood == "idle" then
					for _, hook in ipairs(shell._MascotHooks) do
						hook:Render("idle")
					end
				end
			end
		end
	end)

	-- Populate Start Mascot & Press Physics
	if shell.MascotEnabled then
		shell:CreateMascotBadge(mascotSlot, 16, 508)
	else
		Util.DrawPixelIcon(mascotSlot, "core", 16, 508)
	end
	Util.AttachPress(startBtn, startBevel, startInner, shell, false)

	function shell:SetStatus(text)
		self._StatusText = tostring(text or "READY")
		trayStatusLbl.Text = self._StatusText
	end

	--------------------------------------------------------------------------------
	-- CONTEXT MENU & START MENU
	--------------------------------------------------------------------------------
	local activePopup = nil
	local function closePopup()
		if activePopup then
			activePopup:Destroy()
			activePopup = nil
		end
	end

	function shell:ShowContextMenu(screenPos, items)
		closePopup()
		local blocker = Util.Create("TextButton", {
			Name = "PopupBlocker",
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 2001,
			Parent = overlayLayer,
		})
		blocker.MouseButton1Click:Connect(closePopup)
		blocker.MouseButton2Click:Connect(closePopup)

		local s = self:GetScale()
		local vSize = self:GetVirtualSize()
		local uiX = (screenPos.X - rootFrame.AbsolutePosition.X) / s
		local uiY = (screenPos.Y - rootFrame.AbsolutePosition.Y) / s

		local menuHeight = (#items * 24) + 10
		local menuWidth = 178
		if uiX + menuWidth > vSize.X - 8 then
			uiX = math.max(8, vSize.X - menuWidth - 8)
		end
		if uiY + menuHeight > vSize.Y - 40 then
			uiY = math.max(8, uiY - menuHeight)
		end

		local menu = Util.Create("Frame", {
			Name = "ContextMenu",
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Position = UDim2.fromOffset(uiX, uiY),
			Size = UDim2.fromOffset(menuWidth, menuHeight),
			ZIndex = 2002,
			Parent = blocker,
		})
		Util.MakeBevel(menu, false, 2003)

		local list = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(4, 4),
			Size = UDim2.new(1, -8, 1, -8),
			ZIndex = 2003,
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
					ZIndex = 2004,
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
					ZIndex = 2004,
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
					ZIndex = 2005,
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

		activePopup = blocker
	end

	-- Taskbar Right-Click Quick OS Menu
	taskbarLayer.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton2 then
			shell:ShowContextMenu(Vector2.new(inp.Position.X, inp.Position.Y), {
				{ Text = "Open SmileTerm", Callback = function() shell:OpenApp("Terminal") end },
				{ Text = "Task Manager", Callback = function() shell:OpenApp("TaskManager") end },
				{ Text = "Display Properties", Callback = function() shell:OpenApp("Display") end },
				{ Text = "SmileFS Browser", Callback = function() shell:OpenApp("Files") end },
				{ Divider = true },
				{ Text = "Hide Shell", Callback = function() shell:Toggle() end },
			})
		end
	end)

	local startBlocker = Util.Create("TextButton", {
		Name = "StartMenuBlocker",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 1001,
		Parent = startMenuLayer,
	})
	local startPanel = Util.Create("Frame", {
		Name = "StartMenuPanel",
		Active = true,
		BorderSizePixel = 0,
		BackgroundColor3 = Chrome.Face,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 4, 1, -35),
		Size = UDim2.fromOffset(226, 290),
		ZIndex = 1005,
		Parent = startMenuLayer,
	})
	Util.MakeBevel(startPanel, false, 1006)

	local banner = Util.Create("Frame", {
		Name = "SideBanner",
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(0, 26, 1, -6),
		ZIndex = 1007,
		Parent = startPanel,
	})
	shell:_BindAccent(banner, "BackgroundColor3", "HeaderA")
	local bannerGrad = Util.Create("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(shell:GetTheme().HeaderB, shell:GetTheme().HeaderA),
		Parent = banner,
	})
	table.insert(shell._ThemeBindings.HeaderActive, bannerGrad)

	Util.Create("TextLabel", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 1, -66),
		Size = UDim2.fromOffset(120, 22),
		Rotation = -90,
		Font = Enum.Font.SourceSansBold,
		TextSize = 16,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Text = shell.Name,
		ZIndex = 1008,
		Parent = banner,
	})

	local startItemsList = Util.Create("ScrollingFrame", {
		Name = "StartItems",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(32, 4),
		Size = UDim2.new(1, -36, 1, -8),
		ZIndex = 1007,
		Parent = startPanel,
	})
	Util.Create("UIListLayout", {
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = startItemsList,
	})

	local function buildStartMenu()
		for _, child in ipairs(startItemsList:GetChildren()) do
			if not child:IsA("UIListLayout") then
				child:Destroy()
			end
		end

		local entries = {}
		for _, win in ipairs(shell._Windows) do
			if not win._IsUtility then
				table.insert(entries, {
					Label = win.Title,
					Icon = win.Icon or "core",
					Callback = function()
						win:Restore()
						win:Focus()
					end,
				})
			end
		end
		if #entries > 0 then
			table.insert(entries, { Divider = true })
		end

		table.insert(entries, { Label = "SmileTerm", Icon = "terminal", Callback = function() shell:OpenApp("Terminal") end })
		table.insert(entries, { Label = "Task Manager", Icon = "taskmgr", Callback = function() shell:OpenApp("TaskManager") end })
		table.insert(entries, { Label = "Display Properties", Icon = "display", Callback = function() shell:OpenApp("Display") end })
		table.insert(entries, { Label = "SmileFS Browser", Icon = "folder", Callback = function() shell:OpenApp("Files") end })
		table.insert(entries, { Label = "Tip of the Day", Icon = "tip", Callback = function() shell:OpenApp("Tip") end })
		table.insert(entries, { Label = "About SmileOS", Icon = "info", Callback = function() shell:OpenApp("About") end })

		if #shell._CustomStartItems > 0 then
			table.insert(entries, { Divider = true })
			for _, item in ipairs(shell._CustomStartItems) do
				table.insert(entries, item)
			end
		end

		table.insert(entries, { Divider = true })
		table.insert(entries, { Label = "Hide Shell", Icon = "visual", Callback = function() shell:Toggle() end })
		table.insert(entries, {
			Label = "Unload SmileOS",
			Icon = "warning",
			Danger = true,
			Callback = function()
				shell:Destroy()
			end,
		})

		local visibleRows = 0
		local dividerCount = 0
		for order, item in ipairs(entries) do
			if item.Divider then
				dividerCount += 1
				Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelDark,
					Size = UDim2.new(1, -4, 0, 2),
					LayoutOrder = order,
					ZIndex = 1008,
					Parent = startItemsList,
				})
			else
				visibleRows += 1
				local row = Util.Create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.Face,
					Size = UDim2.new(1, -4, 0, 26),
					LayoutOrder = order,
					ZIndex = 1008,
					Parent = startItemsList,
				})
				Util.DrawPixelIcon(row, item.Icon or "core", 16, 1009).Position = UDim2.fromOffset(6, 5)
				local lbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(28, 0),
					Size = UDim2.new(1, -32, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = item.Danger and Chrome.Danger or Chrome.Text,
					Text = item.Label,
					ZIndex = 1009,
					Parent = row,
				})
				row.MouseEnter:Connect(function()
					row.BackgroundColor3 = item.Danger and Chrome.Danger or shell:GetTheme().Accent
					lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
					if item.Danger then
						shell:SetMascotMood("uhoh", 0.7)
					end
				end)
				row.MouseLeave:Connect(function()
					row.BackgroundColor3 = Chrome.Face
					lbl.TextColor3 = item.Danger and Chrome.Danger or Chrome.Text
				end)
				row.MouseButton1Click:Connect(function()
					shell:PlaySFX("Click")
					shell:CloseStartMenu()
					if item.Callback then
						task.spawn(item.Callback)
					end
				end)
			end
		end

		local maxMenuH = math.max(150, shell:GetVirtualSize().Y - 84)
		local totalH = math.clamp((visibleRows * 28) + (dividerCount * 4) + 12, 120, math.min(410, maxMenuH))
		startPanel.Size = UDim2.fromOffset(226, totalH)
	end

	function shell:OpenStartMenu()
		buildStartMenu()
		startMenuLayer.Visible = true
		startBevel:SetSunken(true)
	end

	function shell:CloseStartMenu()
		startMenuLayer.Visible = false
		startBevel:SetSunken(false)
	end

	startBtn.MouseButton1Click:Connect(function()
		shell:PlaySFX("Click")
		if startMenuLayer.Visible then
			shell:CloseStartMenu()
		else
			shell:OpenStartMenu()
		end
	end)
	startBlocker.MouseButton1Click:Connect(function()
		shell:CloseStartMenu()
	end)

	function shell:AddStartMenuItem(label, isDanger, callback)
		table.insert(self._CustomStartItems, {
			Label = tostring(label),
			Danger = isDanger == true,
			Icon = isDanger and "warning" or "bolt",
			Callback = callback,
		})
	end

	--------------------------------------------------------------------------------
	-- DESKTOP SHORTCUTS
	--------------------------------------------------------------------------------
	function shell:AddShortcut(cfg)
		cfg = type(cfg) == "table" and cfg or {}
		local btn = Util.Create("TextButton", {
			Name = "Shortcut_" .. tostring(cfg.Name or "App"),
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = self:GetTheme().Accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(74, 72),
			LayoutOrder = #self._Shortcuts + 1,
			ZIndex = 4,
			Parent = shortcutsHolder,
		})
		local iconBox = Util.Create("Frame", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 4),
			Size = UDim2.fromOffset(32, 32),
			ZIndex = 5,
			Parent = btn,
		})
		Util.DrawPixelIcon(iconBox, cfg.Icon or "core", 32, 5)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(3, 39),
			Size = UDim2.new(1, -6, 0, 30),
			Font = Enum.Font.SourceSansBold,
			TextSize = 12,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextColor3 = Color3.fromRGB(246, 246, 250),
			TextStrokeTransparency = 0.25,
			TextStrokeColor3 = Color3.fromRGB(10, 10, 14),
			Text = cfg.Name or "App",
			ZIndex = 5,
			Parent = btn,
		})

		local selected = false
		local lastClick = 0
		local scObj = {}
		function scObj:SetSelected(state)
			selected = state
			btn.BackgroundTransparency = state and 0.45 or 1
		end
		self:_BindAccent(btn, "BackgroundColor3", "Accent")

		btn.MouseButton1Click:Connect(function()
			self:CloseStartMenu()
			self:PlaySFX("Click")
			local now = os.clock()
			local isTouch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
			if isTouch or (selected and (now - lastClick) <= 0.45) then
				scObj:SetSelected(false)
				if cfg.OnOpen then
					cfg.OnOpen()
				end
			else
				for _, other in ipairs(self._Shortcuts) do
					other:SetSelected(false)
				end
				scObj:SetSelected(true)
			end
			lastClick = now
		end)

		table.insert(self._Shortcuts, scObj)
		return scObj
	end

	--------------------------------------------------------------------------------
	-- TOAST NOTIFICATIONS
	--------------------------------------------------------------------------------
	function shell:Notify(title, body, duration)
		if self._Destroyed then
			return
		end
		self:PlaySFX("Notify")
		self:SetMascotMood("happy", 1.6)

		local card = Util.Create("Frame", {
			Name = "ToastCard",
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Size = UDim2.fromOffset(282, 0),
			ClipsDescendants = true,
			ZIndex = 3005,
			Parent = toastLayer,
		})
		Util.MakeBevel(card, false, 3006)
		local head = Util.Create("Frame", {
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.new(1, -4, 0, 20),
			ZIndex = 3006,
			Parent = card,
		})
		self:_BindAccent(head, "BackgroundColor3", "HeaderA")
		local grad = Util.Create("UIGradient", {
			Color = ColorSequence.new(self:GetTheme().HeaderA, self:GetTheme().HeaderB),
			Parent = head,
		})
		table.insert(self._ThemeBindings.HeaderActive, grad)
		Util.DrawPixelIcon(head, "info", 14, 3007).Position = UDim2.fromOffset(4, 3)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(22, 0),
			Size = UDim2.new(1, -26, 1, 0),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = tostring(title or "SmileOS"),
			ZIndex = 3007,
			Parent = head,
		})
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(10, 26),
			Size = UDim2.new(1, -20, 0, 42),
			Font = Enum.Font.SourceSans,
			TextSize = 14,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextColor3 = Chrome.Text,
			RichText = true,
			Text = tostring(body or ""),
			ZIndex = 3006,
			Parent = card,
		})

		Util.Tween(card, 0.16, { Size = UDim2.fromOffset(282, 74) })
		task.delay(duration or 3.2, function()
			if card and card.Parent then
				local tw = Util.Tween(card, 0.16, { Size = UDim2.fromOffset(282, 0) })
				if tw then
					tw.Completed:Wait()
				end
				if card and card.Parent then
					card:Destroy()
				end
			end
		end)
	end

	--------------------------------------------------------------------------------
	-- WINDOW MANAGER & TABBED/APP WINDOW FACTORY
	--------------------------------------------------------------------------------
	function shell:CreateWindow(winCfg)
		winCfg = type(winCfg) == "table" and winCfg or {}
		local isUtility = winCfg.Utility == true
		local winSize = winCfg.Size or Vector2.new(610, 420)
		local minSize = winCfg.MinSize or Vector2.new(400, 280)

		local vSize = self:GetVirtualSize()
		local safeTop = self:GetSafeTop()
		local usableW = math.max(250, math.floor(vSize.X) - 24)
		local usableH = math.max(190, math.floor(vSize.Y) - safeTop - 42)
		local effMinW = math.min(minSize.X, usableW)
		local effMinH = math.min(minSize.Y, usableH)
		local initW = math.clamp(winSize.X, effMinW, usableW)
		local initH = math.clamp(winSize.Y, effMinH, usableH)

		local offsetIdx = (#self._Windows % 5) * 18
		local leftClearance = (not isUtility and usableW > initW + 110) and 98 or 12
		local startX = math.clamp(math.floor((usableW - initW) / 2) + offsetIdx, leftClearance, math.max(12, usableW - initW + 12))
		local startY = math.clamp(safeTop + math.floor((usableH - initH) / 2) + offsetIdx, safeTop, math.max(safeTop, safeTop + usableH - initH))

		local win = {
			Shell = self,
			Title = winCfg.Title or "SmileOS Window",
			Subtitle = winCfg.Subtitle or "TERMINAL",
			Icon = winCfg.Icon or "core",
			Flags = {},
			_Tabs = {},
			_ActiveTab = nil,
			_Minimized = false,
			_Maximized = false,
			_Closed = false,
			_SavedPos = UDim2.fromOffset(startX, startY),
			_SavedSize = UDim2.fromOffset(initW, initH),
			_IsUtility = isUtility,
			_CloseAction = winCfg.CloseAction or (isUtility and "Close" or "Minimize"),
			_HasRail = winCfg.HasRail ~= false,
			_OnClose = winCfg.OnClose,
			_ModalBlocker = nil,
		}

		local frame = Util.Create("Frame", {
			Name = "Window_" .. win.Title,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Position = win._SavedPos,
			Size = win._SavedSize,
			Active = true,
			ZIndex = self._WindowOrder,
			Parent = windowsLayer,
		})
		self._WindowOrder += 20
		win.Frame = frame
		Util.MakeBevel(frame, false, 1)

		-- Title bar is a TextButton with Active = true so mobile touch-drag doesn't rotate the 3D camera
		local titleBar = Util.Create("TextButton", {
			Name = "TitleBar",
			Text = "",
			AutoButtonColor = false,
			Active = true,
			BorderSizePixel = 0,
			BackgroundColor3 = self:GetTheme().HeaderA,
			Position = UDim2.fromOffset(3, 3),
			Size = UDim2.new(1, -6, 0, 26),
			ZIndex = 2,
			Parent = frame,
		})
		local titleGrad = Util.Create("UIGradient", {
			Color = ColorSequence.new(self:GetTheme().HeaderA, self:GetTheme().HeaderB),
			Parent = titleBar,
		})
		win._TitleBar = titleBar
		win._TitleGrad = titleGrad

		local iconSlot = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(5, 5),
			Size = UDim2.fromOffset(16, 16),
			ZIndex = 3,
			Parent = titleBar,
		})
		Util.DrawPixelIcon(iconSlot, win.Icon, 16, 3)

		local titleLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(26, 0),
			Size = UDim2.new(1, -100, 1, 0),
			Font = Enum.Font.SourceSansBold,
			TextSize = 14,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = win.Title,
			ZIndex = 3,
			Parent = titleBar,
		})
		win._TitleLbl = titleLbl

		local function makeWinCtrlBtn(symbol, rightOffset, isDangerBtn)
			local b = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -rightOffset, 0.5, 0),
				Size = UDim2.fromOffset(20, 20),
				ZIndex = 4,
				Parent = titleBar,
			})
			local bev = Util.MakeBevel(b, false, 5)
			local t = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.SourceSansBold,
				TextSize = 13,
				TextColor3 = isDangerBtn and Chrome.Danger or Chrome.Text,
				Text = symbol,
				ZIndex = 6,
				Parent = b,
			})
			Util.AttachPress(b, bev, t, self, isDangerBtn)
			return b
		end

		local btnClose = makeWinCtrlBtn("X", 3, true)
		local btnMax = makeWinCtrlBtn("□", 25, false)
		local btnMin = makeWinCtrlBtn("_", 47, false)

		local body = Util.Create("Frame", {
			Name = "Body",
			Active = true,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(4, 32),
			Size = UDim2.new(1, -8, 1, -36),
			ZIndex = 2,
			Parent = frame,
		})
		win.Body = body

		local railWidth = initW < 460 and 114 or 146
		if win._HasRail then
			local rail = Util.Create("Frame", {
				Name = "LeftRail",
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Rail,
				Size = UDim2.new(0, railWidth, 1, 0),
				ZIndex = 2,
				Parent = body,
			})
			Util.MakeBevel(rail, true, 3)

			local logoBox = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				Position = UDim2.fromOffset(5, 5),
				Size = UDim2.new(1, -10, 0, 42),
				ZIndex = 3,
				Parent = rail,
			})
			Util.MakeBevel(logoBox, true, 4)
			self:CreateMascotBadge(logoBox, 16, 5).Position = UDim2.fromOffset(5, 5)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(24, 3),
				Size = UDim2.new(1, -26, 0, 18),
				Font = Enum.Font.SourceSansBold,
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				Text = "SmileOS 2.0",
				ZIndex = 5,
				Parent = logoBox,
			})
			local subLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(5, 23),
				Size = UDim2.new(1, -10, 0, 15),
				Font = Enum.Font.Code,
				TextSize = 10,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = self:GetTheme().CrtGlow,
				Text = win.Subtitle,
				ZIndex = 5,
				Parent = logoBox,
			})
			self:_BindAccent(subLbl, "TextColor3", "CrtGlow")

			local pillBox = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 5, 1, -5),
				Size = UDim2.new(1, -10, 0, 22),
				ZIndex = 3,
				Parent = rail,
			})
			Util.MakeBevel(pillBox, true, 4)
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
				ZIndex = 5,
				Parent = pillBox,
			})
			win._PillLbl = pillLbl

			local tabScroll = Util.Create("ScrollingFrame", {
				Name = "TabButtons",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 3,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Position = UDim2.fromOffset(5, 53),
				Size = UDim2.new(1, -10, 1, -85),
				ZIndex = 3,
				Parent = rail,
			})
			Util.Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tabScroll })
			win._TabList = tabScroll

			local contentHost = Util.Create("Frame", {
				Name = "ContentHost",
				Active = true,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Panel,
				Position = UDim2.fromOffset(railWidth + 5, 0),
				Size = UDim2.new(1, -(railWidth + 5), 1, 0),
				ZIndex = 2,
				Parent = body,
			})
			Util.MakeBevel(contentHost, true, 3)
			win.ContentHost = contentHost
		else
			local contentHost = Util.Create("Frame", {
				Name = "ContentHost",
				Active = true,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Panel,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 2,
				Parent = body,
			})
			Util.MakeBevel(contentHost, true, 3)
			win.ContentHost = contentHost
		end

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
			Position = UDim2.new(1, -1, 1, 0),
			Size = UDim2.fromOffset(20, 20),
			ZIndex = 12,
			Parent = frame,
		})

		-- Taskbar Button
		local taskBtn = Util.Create("TextButton", {
			Name = "Task_" .. win.Title,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			Size = UDim2.fromOffset(132, 26),
			LayoutOrder = #self._Windows + 1,
			ZIndex = 506,
			Parent = taskStrip,
		})
		local taskBevel = Util.MakeBevel(taskBtn, false, 507)
		Util.DrawPixelIcon(taskBtn, win.Icon, 14, 508).Position = UDim2.fromOffset(6, 6)
		local taskLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(24, 0),
			Size = UDim2.new(1, -28, 1, 0),
			Font = Enum.Font.SourceSans,
			TextSize = 13,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Chrome.Text,
			Text = win.Title,
			ZIndex = 508,
			Parent = taskBtn,
		})
		win._TaskBtn = taskBtn
		win._TaskBevel = taskBevel
		win._TaskLbl = taskLbl

		function win:_ApplyFocusVisuals()
			local focused = (self.Shell._FocusedWindow == self) and not self._Minimized and not self._Closed
			local t = self.Shell:GetTheme()
			if focused then
				titleBar.BackgroundColor3 = t.HeaderA
				titleGrad.Color = ColorSequence.new(t.HeaderA, t.HeaderB)
				titleLbl.TextColor3 = t.HeaderText
				taskBtn.BackgroundColor3 = Chrome.FaceLight
				taskBevel:SetSunken(true)
				taskLbl.Font = Enum.Font.SourceSansBold
			else
				titleBar.BackgroundColor3 = Chrome.InactiveHeaderA
				titleGrad.Color = ColorSequence.new(Chrome.InactiveHeaderA, Chrome.InactiveHeaderB)
				titleLbl.TextColor3 = Chrome.InactiveText
				taskBtn.BackgroundColor3 = Chrome.Face
				taskBevel:SetSunken(false)
				taskLbl.Font = Enum.Font.SourceSans
			end
		end

		function win:Focus()
			if self._Closed then
				self._Closed = false
				frame.Visible = true
				taskBtn.Visible = true
			end
			if self._Minimized then
				self:Restore()
			end
			self.Shell._WindowOrder += 2
			frame.ZIndex = self.Shell._WindowOrder
			self.Shell._FocusedWindow = self
			for _, w in ipairs(self.Shell._Windows) do
				w:_ApplyFocusVisuals()
			end
		end

		function win:Minimize()
			if self._Minimized or self._Closed then
				return
			end
			self._Minimized = true
			frame.Visible = false
			if self.Shell._FocusedWindow == self then
				self.Shell._FocusedWindow = nil
			end
			for _, w in ipairs(self.Shell._Windows) do
				w:_ApplyFocusVisuals()
			end
		end

		function win:Restore()
			self._Closed = false
			self._Minimized = false
			frame.Visible = true
			taskBtn.Visible = true
			self:Focus()
		end

		function win:Maximize()
			if self._Maximized then
				self._Maximized = false
				frame.Position = self._SavedPos
				frame.Size = self._SavedSize
			else
				self._SavedPos = frame.Position
				self._SavedSize = frame.Size
				self._Maximized = true
				local top = self.Shell:GetSafeTop()
				frame.Position = UDim2.fromOffset(0, top)
				frame.Size = UDim2.new(1, 0, 1, -top)
			end
		end

		function win:Close()
			if self._OnClose then
				self._OnClose()
			end
			if self._CloseAction == "Destroy" then
				self:Destroy()
			elseif self._CloseAction == "Minimize" then
				self:Minimize()
			else
				self._Closed = true
				frame.Visible = false
				taskBtn.Visible = false
				if self.Shell._FocusedWindow == self then
					self.Shell._FocusedWindow = nil
				end
				for _, w in ipairs(self.Shell._Windows) do
					w:_ApplyFocusVisuals()
				end
			end
		end

		function win:SetTitle(newTitle)
			self.Title = tostring(newTitle)
			titleLbl.Text = self.Title
			taskLbl.Text = self.Title
		end

		function win:SetStatus(text)
			self.Shell:SetStatus(text)
		end

		function win:SetPill(text)
			if self._PillLbl then
				self._PillLbl.Text = tostring(text or "")
			end
		end

		function win:Notify(title, msg, duration)
			self.Shell:Notify(title, msg, duration)
		end

		function win:AddStartMenuItem(label, isDanger, callback)
			self.Shell:AddStartMenuItem(label, isDanger, callback)
		end

		function win:Toggle()
			self.Shell:Toggle()
		end

		function win:Destroy()
			if not self._IsUtility and self.Shell._PrimaryWindow == self then
				self.Shell:Destroy()
				return
			end
			self._Closed = true
			if self._ModalBlocker then
				self._ModalBlocker:Destroy()
			end
			for i, w in ipairs(self.Shell._Windows) do
				if w == self then
					table.remove(self.Shell._Windows, i)
					break
				end
			end
			if taskBtn and taskBtn.Parent then
				taskBtn:Destroy()
			end
			if frame and frame.Parent then
				frame:Destroy()
			end
			if self.Shell._FocusedWindow == self then
				self.Shell._FocusedWindow = self.Shell._Windows[#self.Shell._Windows]
			end
			for _, w in ipairs(self.Shell._Windows) do
				w:_ApplyFocusVisuals()
			end
		end

		function win:Dialog(dCfg)
			dCfg = type(dCfg) == "table" and dCfg or {}
			self:Focus()
			if self._ModalBlocker then
				self._ModalBlocker:Destroy()
			end

			local blocker = Util.Create("TextButton", {
				Name = "ModalParentLock",
				Text = "",
				AutoButtonColor = false,
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 0.82,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 50,
				Parent = frame,
			})
			self._ModalBlocker = blocker

			local modal = self.Shell:CreateWindow({
				Title = dCfg.Title or "SmileOS Dialog",
				Icon = dCfg.Icon or "info",
				Size = dCfg.Size or Vector2.new(340, 168),
				MinSize = Vector2.new(270, 140),
				HasRail = false,
				Utility = true,
				CloseAction = "Destroy",
			})
			modal._TaskBtn.Visible = false

			blocker.MouseButton1Click:Connect(function()
				self.Shell:PlaySFX("Error")
				modal:Focus()
				task.spawn(function()
					for _ = 1, 3 do
						titleBar.BackgroundColor3 = Chrome.FaceLight
						titleGrad.Enabled = false
						task.wait(0.07)
						titleGrad.Enabled = true
						self:_ApplyFocusVisuals()
						task.wait(0.07)
					end
				end)
			end)

			local host = modal.ContentHost
			Util.DrawPixelIcon(host, dCfg.Icon or "info", 32, 4).Position = UDim2.fromOffset(16, 16)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(60, 14),
				Size = UDim2.new(1, -72, 1, -60),
				Font = Enum.Font.SourceSans,
				TextSize = 15,
				TextWrapped = true,
				RichText = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextColor3 = Chrome.Text,
				Text = dCfg.Text or "",
				ZIndex = 4,
				Parent = host,
			})

			local btnBar = Util.Create("Frame", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, -12, 1, -10),
				Size = UDim2.new(1, -24, 0, 26),
				ZIndex = 5,
				Parent = host,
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
					BackgroundColor3 = bInfo.Primary and self.Shell:GetTheme().Accent or Chrome.Face,
					Size = UDim2.fromOffset(82, 26),
					LayoutOrder = idx,
					ZIndex = 6,
					Parent = btnBar,
				})
				if bInfo.Primary then
					self.Shell:_BindAccent(b, "BackgroundColor3", "Accent")
				end
				local bev = Util.MakeBevel(b, false, 7)
				local lbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Font = Enum.Font.SourceSansBold,
					TextSize = 14,
					TextColor3 = bInfo.Primary and Color3.fromRGB(255, 255, 255) or Chrome.Text,
					Text = bInfo.Text or "OK",
					ZIndex = 8,
					Parent = b,
				})
				Util.AttachPress(b, bev, lbl, self.Shell, false)
				b.MouseButton1Click:Connect(function()
					self.Shell:PlaySFX("Click")
					if blocker and blocker.Parent then
						blocker:Destroy()
					end
					self._ModalBlocker = nil
					modal:Destroy()
					self:Focus()
					if bInfo.Callback then
						task.spawn(bInfo.Callback)
					end
				end)
			end

			modal._OnClose = function()
				if blocker and blocker.Parent then
					blocker:Destroy()
				end
				self._ModalBlocker = nil
				self:Focus()
			end
			return modal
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

		-- Window Drag & Resize (PC + Mobile Touch safe)
		frame.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				win:Focus()
			end
		end)

		titleBar.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton2 then
				self:ShowContextMenu(Vector2.new(inp.Position.X, inp.Position.Y), {
					{ Text = "Minimize", Callback = function() win:Minimize() end },
					{ Text = win._Maximized and "Restore" or "Maximize", Callback = function() win:Maximize() end },
					{ Divider = true },
					{ Text = "Close", Danger = true, Callback = function() win:Close() end },
				})
				return
			end
			if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) and not win._Maximized then
				win:Focus()
				local dragInput = inp
				local startMouse = Vector2.new(inp.Position.X, inp.Position.Y)
				local startPos = Vector2.new(frame.Position.X.Offset, frame.Position.Y.Offset)
				local c1, c2
				c1 = UserInputService.InputChanged:Connect(function(mv)
					if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
						local sc = self:GetScale()
						local vs = self:GetVirtualSize()
						local delta = (Vector2.new(mv.Position.X, mv.Position.Y) - startMouse) / sc
						local maxW = math.max(0, vs.X - 60)
						local maxH = math.max(20, vs.Y - 64)
						frame.Position = UDim2.fromOffset(
							math.clamp(math.floor(startPos.X + delta.X), -frame.Size.X.Offset + 60, maxW),
							math.clamp(math.floor(startPos.Y + delta.Y), 0, maxH)
						)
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

		resizeGrip.InputBegan:Connect(function(inp)
			if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) and not win._Maximized then
				win:Focus()
				local dragInput = inp
				local startMouse = Vector2.new(inp.Position.X, inp.Position.Y)
				local startSz = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
				local c1, c2
				c1 = UserInputService.InputChanged:Connect(function(mv)
					if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
						local sc = self:GetScale()
						local vs = self:GetVirtualSize()
						local delta = (Vector2.new(mv.Position.X, mv.Position.Y) - startMouse) / sc
						frame.Size = UDim2.fromOffset(
							math.clamp(math.floor(startSz.X + delta.X), math.min(minSize.X, vs.X - 16), vs.X),
							math.clamp(math.floor(startSz.Y + delta.Y), math.min(minSize.Y, vs.Y - 46), vs.Y - 40)
						)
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

		btnMin.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			win:Minimize()
		end)
		btnMax.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			win:Maximize()
		end)
		btnClose.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			win:Close()
		end)

		taskBtn.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			if win._Minimized or self._FocusedWindow ~= win then
				win:Restore()
			else
				win:Minimize()
			end
		end)

		--------------------------------------------------------------------------------
		-- TAB & WIDGET BUILDER (100% BACKWARDS COMPATIBLE)
		--------------------------------------------------------------------------------
		function win:SelectTab(tabName)
			if tostring(tabName) == "Tip of the Day" then
				self.Shell:OpenApp("Tip")
				return
			end
			for _, t in ipairs(self._Tabs) do
				local isMatch = (t.Name == tabName)
				t._Page.Visible = isMatch
				t._BtnBevel:SetSunken(isMatch)
				t._Btn.BackgroundColor3 = isMatch and Chrome.FaceLight or Chrome.Face
				t._Label.Font = isMatch and Enum.Font.SourceSansBold or Enum.Font.SourceSans
				if isMatch then
					self._ActiveTab = t
				end
			end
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
				ZIndex = 4,
				Parent = self._TabList,
			})
			local btnBevel = Util.MakeBevel(tabBtn, false, 5)
			Util.DrawPixelIcon(tabBtn, tabCfg.Icon or "core", 16, 6).Position = UDim2.fromOffset(6, 6)
			local btnLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(26, 0),
				Size = UDim2.new(1, -28, 1, 0),
				Font = Enum.Font.SourceSans,
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = tabName,
				ZIndex = 6,
				Parent = tabBtn,
			})

			local page = Util.Create("ScrollingFrame", {
				Name = "TabPage_" .. tabName,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 5,
				ScrollBarImageColor3 = Chrome.BevelDark,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Position = UDim2.fromOffset(6, 6),
				Size = UDim2.new(1, -12, 1, -12),
				Visible = false,
				ZIndex = 4,
				Parent = self.ContentHost,
			})
			Util.Create("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = page,
			})
			Util.Create("UIPadding", {
				PaddingRight = UDim.new(0, 8),
				PaddingBottom = UDim.new(0, 6),
				Parent = page,
			})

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
				self.Shell:PlaySFX("Click")
				self:SelectTab(tabName)
			end)

			function tab:AddSection(titleText)
				local sec = Util.Create("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 22),
					LayoutOrder = nextOrder(),
					ZIndex = 5,
					Parent = page,
				})
				local lbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					Font = Enum.Font.SourceSansBold,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = self.Window.Shell:GetTheme().Accent,
					Text = string.upper(tostring(titleText or "SECTION")),
					ZIndex = 5,
					Parent = sec,
				})
				self.Window.Shell:_BindAccent(lbl, "TextColor3", "Accent")
				Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelDark,
					Position = UDim2.new(0, 0, 1, -2),
					Size = UDim2.new(1, 0, 0, 1),
					ZIndex = 5,
					Parent = sec,
				})
				Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelLight,
					Position = UDim2.new(0, 0, 1, -1),
					Size = UDim2.new(1, 0, 0, 1),
					ZIndex = 5,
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
					BackgroundColor3 = isConsole and Chrome.CrtBg or Chrome.FaceLight,
					BackgroundTransparency = isConsole and 0 or 1,
					Size = UDim2.new(1, 0, 0, h),
					LayoutOrder = nextOrder(),
					ZIndex = 5,
					Parent = page,
				})
				if isConsole then
					Util.MakeBevel(box, true, 6)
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
					TextColor3 = isConsole and Chrome.CrtText or Chrome.Text,
					Text = tostring(lCfg.Text or ""),
					ZIndex = 7,
					Parent = box,
				})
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
					BackgroundColor3 = isPrimary and self.Window.Shell:GetTheme().Accent or Chrome.Face,
					Size = UDim2.new(1, 0, 0, 28),
					LayoutOrder = nextOrder(),
					ZIndex = 5,
					Parent = page,
				})
				if isPrimary then
					self.Window.Shell:_BindAccent(btn, "BackgroundColor3", "Accent")
				end
				local bev = Util.MakeBevel(btn, false, 6)
				local lbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Font = Enum.Font.SourceSansBold,
					TextSize = 14,
					TextColor3 = isPrimary and Color3.fromRGB(255, 255, 255) or Chrome.Text,
					Text = bCfg.Name or "Button",
					ZIndex = 7,
					Parent = btn,
				})
				Util.AttachPress(btn, bev, lbl, self.Window.Shell, false)
				btn.MouseButton1Click:Connect(function()
					self.Window.Shell:PlaySFX("Click")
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
					ZIndex = 5,
					Parent = page,
				})
				Util.MakeBevel(row, false, 6)
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(1, -56, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = tCfg.Name or "Toggle",
					ZIndex = 6,
					Parent = row,
				})
				local box = Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelLight,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(18, 18),
					ZIndex = 6,
					Parent = row,
				})
				Util.MakeBevel(box, true, 7)
				local check = Util.Create("TextLabel", {
					BackgroundColor3 = self.Window.Shell:GetTheme().Accent,
					BackgroundTransparency = state and 0 or 1,
					BorderSizePixel = 0,
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.new(1, -4, 1, -4),
					Font = Enum.Font.SourceSansBold,
					TextSize = 13,
					TextColor3 = Color3.fromRGB(255, 255, 255),
					Text = state and "✓" or "",
					ZIndex = 8,
					Parent = box,
				})
				self.Window.Shell:_BindAccent(check, "BackgroundColor3", "Accent")

				local handle = { _Type = "Toggle" }
				local function render()
					check.BackgroundTransparency = state and 0 or 1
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
					self.Window.Shell:PlaySFX("Toggle")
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
					ZIndex = 5,
					Parent = page,
				})
				Util.MakeBevel(box, false, 6)
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 3),
					Size = UDim2.new(0.65, 0, 0, 18),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = sCfg.Name or "Slider",
					ZIndex = 6,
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
					TextColor3 = Chrome.Text,
					Text = "",
					ZIndex = 6,
					Parent = box,
				})

				local track = Util.Create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Active = true,
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.CrtBg,
					Position = UDim2.fromOffset(10, 24),
					Size = UDim2.new(1, -20, 0, 16),
					ZIndex = 6,
					Parent = box,
				})
				Util.MakeBevel(track, true, 7)
				local fill = Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = self.Window.Shell:GetTheme().Accent,
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.new(0, 0, 1, -4),
					ZIndex = 7,
					Parent = track,
				})
				self.Window.Shell:_BindAccent(fill, "BackgroundColor3", "Accent")

				local function roundVal(n)
					local m = 10 ^ dec
					return math.floor(n * m + 0.5) / m
				end

				local handle = { _Type = "Slider" }
				local function render()
					local alpha = (maxV > minV) and ((val - minV) / (maxV - minV)) or 0
					fill.Size = UDim2.new(math.clamp(alpha, 0, 1), -4, 1, -4)
					valLbl.Text = string.format("%." .. dec .. "f%s", val, suffix)
				end
				render()

				function handle:Set(newVal, silent)
					local n = tonumber(newVal)
					if not n then
						return
					end
					val = roundVal(math.clamp(n, minV, maxV))
					render()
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
					handle:Set(minV + (maxV - minV) * pct, false)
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
					ZIndex = 5,
					Parent = page,
				})
				Util.MakeBevel(box, false, 6)
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(0.45, -10, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = dCfg.Name or "Selector",
					ZIndex = 6,
					Parent = box,
				})
				local dropBtn = Util.Create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelLight,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -6, 0.5, 0),
					Size = UDim2.new(0.55, -8, 0, 22),
					ZIndex = 6,
					Parent = box,
				})
				Util.MakeBevel(dropBtn, true, 7)
				local selLbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(7, 0),
					Size = UDim2.new(1, -24, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 13,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = tostring(selItem or "None"),
					ZIndex = 8,
					Parent = dropBtn,
				})
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -3, 0, 0),
					Size = UDim2.fromOffset(16, 22),
					Font = Enum.Font.SourceSansBold,
					TextSize = 11,
					TextColor3 = Chrome.Text,
					Text = "▼",
					ZIndex = 8,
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
					self.Window.Shell:PlaySFX("Click")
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
					self.Window.Shell:ShowContextMenu(Vector2.new(absPos.X, absPos.Y + absSize.Y + 2), menuItems)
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
					ZIndex = 5,
					Parent = page,
				})
				Util.MakeBevel(box, false, 6)
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(0.6, -10, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = kCfg.Name or "Keybind",
					ZIndex = 6,
					Parent = box,
				})
				local keyBtn = Util.Create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.CrtBg,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -6, 0.5, 0),
					Size = UDim2.fromOffset(92, 22),
					ZIndex = 6,
					Parent = box,
				})
				Util.MakeBevel(keyBtn, true, 7)
				local keyLbl = Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Font = Enum.Font.Code,
					TextSize = 12,
					TextColor3 = Chrome.CrtText,
					Text = "[" .. boundKey.Name .. "]",
					ZIndex = 8,
					Parent = keyBtn,
				})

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
					self.Window.Shell:PlaySFX("Click")
					listening = true
					keyLbl.Text = "[...]"
				end)

				self.Window.Shell:_Track(UserInputService.InputBegan:Connect(function(inp, gp)
					if self.Window.Shell._Destroyed then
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
					ZIndex = 5,
					Parent = page,
				})
				Util.MakeBevel(box, false, 6)
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(0.42, -10, 1, 0),
					Font = Enum.Font.SourceSans,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Chrome.Text,
					Text = xCfg.Name or "Input",
					ZIndex = 6,
					Parent = box,
				})
				local fieldFrame = Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.BevelLight,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -6, 0.5, 0),
					Size = UDim2.new(0.58, -8, 0, 22),
					ZIndex = 6,
					Parent = box,
				})
				Util.MakeBevel(fieldFrame, true, 7)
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
					ZIndex = 8,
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

		table.insert(self._Windows, win)
		win:Focus()
		return win
	end

	--------------------------------------------------------------------------------
	-- BUILT-IN NATIVE OS APPLETS & SMILEFS FILE DIALOG
	--------------------------------------------------------------------------------
	local openApps = {}

	function shell:RegisterCommand(name, desc, fn)
		self._Commands[string.lower(name)] = { desc = desc or "", fn = fn }
	end

	shell:RegisterCommand("help", "List all terminal commands", function(_, printLine)
		printLine("=== SmileTerm v2.0 Commands ===")
		local names = {}
		for k in pairs(shell._Commands) do
			table.insert(names, k)
		end
		table.sort(names)
		for _, k in ipairs(names) do
			printLine(string.format(" %-10s - %s", k, shell._Commands[k].desc))
		end
	end)
	shell:RegisterCommand("ver", "Show SmileOS version & system info", function(_, printLine)
		printLine(string.format("%s | FPS: %d | Mem: %d MB | Ping: %d ms", shell.Name, shell._FPS, Util.FormatMemoryMb(), Util.FormatPing()))
	end)
	shell:RegisterCommand("sysinfo", "Alias for ver", function(args, printLine)
		shell._Commands.ver.fn(args, printLine)
	end)
	shell:RegisterCommand("windows", "List active SmileOS windows", function(_, printLine)
		for i, w in ipairs(shell._Windows) do
			local st = w._Closed and "Closed" or (w._Minimized and "Minimized" or (shell._FocusedWindow == w and "Focused" or "Open"))
			printLine(string.format("[%d] %-24s (%s)", i, w.Title, st))
		end
	end)
	shell:RegisterCommand("ps", "Alias for windows", function(args, printLine)
		shell._Commands.windows.fn(args, printLine)
	end)
	shell:RegisterCommand("flags", "Dump all registered UI flags", function(_, printLine)
		local count = 0
		for _, w in ipairs(shell._Windows) do
			for fname, fobj in pairs(w.Flags) do
				count += 1
				printLine(string.format(" %s = %s", fname, tostring(fobj:Get())))
			end
		end
		if count == 0 then
			printLine("No flags registered yet.")
		end
	end)
	shell:RegisterCommand("get", "Read a flag: get <flag>", function(args, printLine)
		local target = args[2]
		if not target then
			printLine("Usage: get <flag>")
			return
		end
		for _, w in ipairs(shell._Windows) do
			if w.Flags[target] then
				printLine(target .. " = " .. tostring(w.Flags[target]:Get()))
				return
			end
		end
		printLine("Flag not found: " .. target)
	end)
	shell:RegisterCommand("set", "Set a flag: set <flag> <value>", function(args, printLine)
		local target, val = args[2], args[3]
		if not target or val == nil then
			printLine("Usage: set <flag> <value>")
			return
		end
		for _, w in ipairs(shell._Windows) do
			local f = w.Flags[target]
			if f then
				f:Set(val, false)
				printLine("Updated " .. target .. " -> " .. tostring(f:Get()))
				return
			end
		end
		printLine("Flag not found: " .. target)
	end)
	shell:RegisterCommand("open", "Open OS applet (terminal/taskmgr/display/files/tip/about)", function(args, printLine)
		local map = {
			terminal = "Terminal", term = "Terminal",
			taskmgr = "TaskManager", tasks = "TaskManager",
			display = "Display", theme = "Display",
			files = "Files", smilefs = "Files",
			tip = "Tip", about = "About",
		}
		local key = map[string.lower(args[2] or "")]
		if key then
			shell:OpenApp(key)
			printLine("Launched " .. key)
		else
			printLine("Unknown app. Try: terminal, taskmgr, display, files, tip, about")
		end
	end)
	shell:RegisterCommand("theme", "Switch theme (crimson/cobalt/amber/green)", function(args, printLine)
		local q = string.lower(args[2] or "")
		for name in pairs(ThemePresets) do
			if string.find(string.lower(name), q, 1, true) then
				shell:_ApplyTheme(name)
				printLine("Theme switched to " .. name)
				return
			end
		end
		printLine("Available: Crimson 2.0, Cobalt 95, Amber BIOS, Terminal Green")
	end)
	shell:RegisterCommand("echo", "Print message", function(args, printLine)
		printLine(table.concat(args, " ", 2))
	end)
	shell:RegisterCommand("notify", "Send OS notification: notify <text>", function(args)
		shell:Notify("SmileTerm", table.concat(args, " ", 2), 3)
	end)
	shell:RegisterCommand("hide", "Hide SmileOS Shell", function()
		shell:Toggle()
	end)

	function shell:OpenFileDialog(fCfg)
		fCfg = type(fCfg) == "table" and fCfg or {}
		local fs = Util.GetFS()
		local exts = fCfg.Extensions
		local curDir = fCfg.InitialDir or ""
		local selectedPath = nil

		local win = self:CreateWindow({
			Title = fCfg.Title or "SmileFS // Open File",
			Icon = "folder",
			Size = Vector2.new(430, 310),
			MinSize = Vector2.new(320, 240),
			HasRail = false,
			Utility = true,
			CloseAction = "Destroy",
		})
		local host = win.ContentHost

		local pathBar = Util.Create("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.BevelLight,
			Position = UDim2.fromOffset(8, 8),
			Size = UDim2.new(1, -76, 0, 22),
			ZIndex = 4,
			Parent = host,
		})
		Util.MakeBevel(pathBar, true, 5)
		local pathBox = Util.Create("TextBox", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 1, 0),
			Font = Enum.Font.Code,
			TextSize = 12,
			ClearTextOnFocus = false,
			PlaceholderText = "Enter filename or path...",
			TextColor3 = Chrome.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = curDir,
			ZIndex = 6,
			Parent = pathBar,
		})

		local upBtn = Util.Create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -8, 0, 8),
			Size = UDim2.fromOffset(56, 22),
			ZIndex = 4,
			Parent = host,
		})
		local upBev = Util.MakeBevel(upBtn, false, 5)
		local upLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextColor3 = Chrome.Text,
			Text = ".. Up",
			ZIndex = 6,
			Parent = upBtn,
		})
		Util.AttachPress(upBtn, upBev, upLbl, self, false)

		local listBox = Util.Create("ScrollingFrame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.BevelLight,
			ScrollBarThickness = 5,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Position = UDim2.fromOffset(8, 36),
			Size = UDim2.new(1, -16, 1, -82),
			ZIndex = 4,
			Parent = host,
		})
		Util.MakeBevel(listBox, true, 5)
		Util.Create("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder, Parent = listBox })

		local function matchesExt(name)
			if type(exts) ~= "table" or #exts == 0 then
				return true
			end
			local low = string.lower(name)
			for _, e in ipairs(exts) do
				if low:sub(-#e) == string.lower(e) then
					return true
				end
			end
			return false
		end

		local function submitSelected()
			local target = pathBox.Text ~= "" and pathBox.Text or selectedPath
			if not target or target == "" then
				return
			end
			local contents = nil
			if fs.HasRead then
				local ok, data = pcall(fs.readfile, target)
				if ok then
					contents = data
				end
			end
			win:Destroy()
			if fCfg.Callback then
				task.spawn(fCfg.Callback, target, contents)
			end
		end

		local function populate(dir)
			curDir = dir
			for _, c in ipairs(listBox:GetChildren()) do
				if not c:IsA("UIListLayout") then
					c:Destroy()
				end
			end
			if not fs.HasBrowser then
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -12, 0, 48),
					Font = Enum.Font.Code,
					TextSize = 12,
					TextWrapped = true,
					TextColor3 = Chrome.MutedText,
					Text = "listfiles() unavailable in this executor.\nType a file path above and press Open.",
					ZIndex = 6,
					Parent = listBox,
				})
				return
			end
			local ok, items = pcall(fs.listfiles, dir)
			if not ok or type(items) ~= "table" then
				return
			end
			table.sort(items)
			local rowOrder = 0
			for _, fullPath in ipairs(items) do
				local norm = tostring(fullPath):gsub("\\", "/")
				local shortName = norm:match("([^/]+)$") or norm
				local isDir = fs.isfolder and pcall(fs.isfolder, norm) and fs.isfolder(norm)
				if isDir or matchesExt(shortName) then
					rowOrder += 1
					local rBtn = Util.Create("TextButton", {
						Text = "",
						AutoButtonColor = false,
						BorderSizePixel = 0,
						BackgroundColor3 = Chrome.BevelLight,
						Size = UDim2.new(1, -6, 0, 24),
						LayoutOrder = rowOrder,
						ZIndex = 6,
						Parent = listBox,
					})
					Util.DrawPixelIcon(rBtn, isDir and "folder" or "file", 14, 7).Position = UDim2.fromOffset(6, 5)
					local rLbl = Util.Create("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(26, 0),
						Size = UDim2.new(1, -30, 1, 0),
						Font = Enum.Font.Code,
						TextSize = 12,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextColor3 = Chrome.Text,
						Text = shortName,
						ZIndex = 7,
						Parent = rBtn,
					})
					local lastTap = 0
					rBtn.MouseButton1Click:Connect(function()
						self:PlaySFX("Click")
						local now = os.clock()
						if isDir then
							populate(norm)
						else
							selectedPath = norm
							pathBox.Text = norm
							for _, child in ipairs(listBox:GetChildren()) do
								if child:IsA("TextButton") then
									child.BackgroundColor3 = Chrome.BevelLight
								end
							end
							rBtn.BackgroundColor3 = self:GetTheme().Accent
							rLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
							if (now - lastTap) <= 0.45 then
								submitSelected()
							end
						end
						lastTap = now
					end)
				end
			end
		end

		upBtn.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			local parentDir = curDir:match("^(.*)/[^/]+$") or ""
			populate(parentDir)
		end)

		local openBtn = Util.Create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = self:GetTheme().Accent,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -8, 1, -8),
			Size = UDim2.fromOffset(82, 26),
			ZIndex = 5,
			Parent = host,
		})
		self:_BindAccent(openBtn, "BackgroundColor3", "Accent")
		local oBev = Util.MakeBevel(openBtn, false, 6)
		local oLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.SourceSansBold,
			TextSize = 14,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = "Open",
			ZIndex = 7,
			Parent = openBtn,
		})
		Util.AttachPress(openBtn, oBev, oLbl, self, false)
		openBtn.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			submitSelected()
		end)

		local cancelBtn = Util.Create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.Face,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -98, 1, -8),
			Size = UDim2.fromOffset(82, 26),
			ZIndex = 5,
			Parent = host,
		})
		local cBev = Util.MakeBevel(cancelBtn, false, 6)
		local cLbl = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.SourceSansBold,
			TextSize = 14,
			TextColor3 = Chrome.Text,
			Text = "Cancel",
			ZIndex = 7,
			Parent = cancelBtn,
		})
		Util.AttachPress(cancelBtn, cBev, cLbl, self, false)
		cancelBtn.MouseButton1Click:Connect(function()
			self:PlaySFX("Click")
			win:Destroy()
		end)

		populate(curDir)
		return win
	end

	function shell:OpenApp(appName)
		if openApps[appName] and openApps[appName].Frame and openApps[appName].Frame.Parent and not openApps[appName]._Closed then
			openApps[appName]:Restore()
			openApps[appName]:Focus()
			return openApps[appName]
		end

		if appName == "Terminal" then
			local win = self:CreateWindow({
				Title = "SmileTerm  //  C:\\SMILEOS",
				Icon = "terminal",
				Size = Vector2.new(460, 310),
				MinSize = Vector2.new(320, 220),
				HasRail = false,
				Utility = true,
				CloseAction = "Destroy",
			})
			local host = win.ContentHost
			local outScroll = Util.Create("ScrollingFrame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				ScrollBarThickness = 5,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Position = UDim2.fromOffset(6, 6),
				Size = UDim2.new(1, -12, 1, -40),
				ZIndex = 4,
				Parent = host,
			})
			Util.MakeBevel(outScroll, true, 5)
			Util.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = outScroll })
			Util.Create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingRight = UDim.new(0, 8), Parent = outScroll })

			local lineCount = 0
			local function printLine(txt, col)
				lineCount += 1
				Util.Create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 16),
					AutomaticSize = Enum.AutomaticSize.Y,
					Font = Enum.Font.Code,
					TextSize = 12,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = col or Chrome.CrtText,
					Text = tostring(txt),
					LayoutOrder = lineCount,
					ZIndex = 6,
					Parent = outScroll,
				})
				task.defer(function()
					outScroll.CanvasPosition = Vector2.new(0, 999999)
				end)
			end

			local cmdRow = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 6, 1, -6),
				Size = UDim2.new(1, -12, 0, 24),
				ZIndex = 4,
				Parent = host,
			})
			Util.MakeBevel(cmdRow, true, 5)
			local promptLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(8, 0),
				Size = UDim2.fromOffset(84, 24),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = self:GetTheme().CrtGlow,
				Text = "C:\\SMILE>",
				ZIndex = 6,
				Parent = cmdRow,
			})
			self:_BindAccent(promptLbl, "TextColor3", "CrtGlow")

			local cmdBox = Util.Create("TextBox", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(82, 0),
				Size = UDim2.new(1, -88, 1, 0),
				Font = Enum.Font.Code,
				TextSize = 12,
				ClearTextOnFocus = false,
				PlaceholderText = "Type 'help' and press Enter...",
				PlaceholderColor3 = Chrome.CrtDim,
				TextColor3 = Chrome.CrtText,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = "",
				ZIndex = 6,
				Parent = cmdRow,
			})

			local history = {}
			local histPos = 0

			cmdBox.FocusLost:Connect(function(enterPressed)
				if not enterPressed or cmdBox.Text == "" then
					return
				end
				local raw = cmdBox.Text
				cmdBox.Text = ""
				table.insert(history, raw)
				histPos = #history + 1
				printLine("C:\\SMILE> " .. raw, self:GetTheme().CrtGlow)

				local args = {}
				for word in raw:gmatch("%S+") do
					table.insert(args, word)
				end
				local cmd = string.lower(args[1] or "")
				if cmd == "clear" or cmd == "cls" then
					for _, c in ipairs(outScroll:GetChildren()) do
						if c:IsA("TextLabel") then
							c:Destroy()
						end
					end
				elseif cmd == "exit" then
					win:Destroy()
				elseif self._Commands[cmd] then
					local ok, err = pcall(self._Commands[cmd].fn, args, printLine)
					if not ok then
						printLine("ERR: " .. tostring(err), Chrome.Danger)
						self:SetMascotMood("uhoh", 1.2)
					end
				else
					printLine("Unknown command '" .. cmd .. "'. Type 'help'.", Chrome.Warning)
				end
			end)

			self:_Track(UserInputService.InputBegan:Connect(function(inp)
				if cmdBox:IsFocused() then
					if inp.KeyCode == Enum.KeyCode.Up and #history > 0 then
						histPos = math.max(1, histPos - 1)
						cmdBox.Text = history[histPos] or ""
					elseif inp.KeyCode == Enum.KeyCode.Down and #history > 0 then
						histPos = math.min(#history + 1, histPos + 1)
						cmdBox.Text = history[histPos] or ""
					end
				end
			end))

			printLine("SmileOS 2.0 Interactive CRT Terminal", self:GetTheme().CrtGlow)
			printLine("Type 'help' for built-in & script commands.")
			openApps.Terminal = win
			return win

		elseif appName == "TaskManager" then
			local win = self:CreateWindow({
				Title = "SmileOS Task Manager",
				Icon = "taskmgr",
				Size = Vector2.new(410, 315),
				MinSize = Vector2.new(320, 240),
				HasRail = false,
				Utility = true,
				CloseAction = "Destroy",
			})
			local host = win.ContentHost

			local graphBox = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				Position = UDim2.fromOffset(8, 8),
				Size = UDim2.new(1, -16, 0, 74),
				ZIndex = 4,
				Parent = host,
			})
			Util.MakeBevel(graphBox, true, 5)
			local barsHolder = Util.Create("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(6, 22),
				Size = UDim2.new(1, -12, 1, -28),
				ZIndex = 5,
				Parent = graphBox,
			})
			local perfLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(8, 3),
				Size = UDim2.new(1, -16, 0, 16),
				Font = Enum.Font.Code,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Success,
				Text = "FPS: 60  |  PING: 0ms  |  MEM: 0 MB",
				ZIndex = 6,
				Parent = graphBox,
			})
			local bars = {}
			for i = 1, 28 do
				bars[i] = Util.Create("Frame", {
					BorderSizePixel = 0,
					BackgroundColor3 = Chrome.Success,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new((i - 1) / 28, 1, 1, 0),
					Size = UDim2.new(1 / 28, -2, 0.5, 0),
					ZIndex = 6,
					Parent = barsHolder,
				})
			end

			local procScroll = Util.Create("ScrollingFrame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.BevelLight,
				ScrollBarThickness = 5,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Position = UDim2.fromOffset(8, 88),
				Size = UDim2.new(1, -16, 1, -96),
				ZIndex = 4,
				Parent = host,
			})
			Util.MakeBevel(procScroll, true, 5)
			Util.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = procScroll })

			local function refreshTasks()
				if win._Closed or not win.Frame.Parent then
					return
				end
				perfLbl.Text = string.format("FPS: %d  |  PING: %dms  |  MEM: %d MB", self._FPS, Util.FormatPing(), Util.FormatMemoryMb())
				for i = 1, 28 do
					local sample = self._FPSHistory[i] or self._FPS
					local pct = math.clamp(sample / 75, 0.08, 1)
					bars[i].Size = UDim2.new(1 / 28, -2, pct, 0)
					bars[i].BackgroundColor3 = sample >= 45 and Chrome.Success or (sample >= 25 and Chrome.Warning or Chrome.Danger)
				end

				for _, c in ipairs(procScroll:GetChildren()) do
					if not c:IsA("UIListLayout") then
						c:Destroy()
					end
				end
				for idx, w in ipairs(self._Windows) do
					local row = Util.Create("Frame", {
						BorderSizePixel = 0,
						BackgroundColor3 = Chrome.Face,
						Size = UDim2.new(1, -6, 0, 26),
						LayoutOrder = idx,
						ZIndex = 6,
						Parent = procScroll,
					})
					Util.DrawPixelIcon(row, w.Icon or "core", 14, 7).Position = UDim2.fromOffset(6, 6)
					Util.Create("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(26, 0),
						Size = UDim2.new(1, -142, 1, 0),
						Font = Enum.Font.SourceSans,
						TextSize = 13,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextColor3 = Chrome.Text,
						Text = w.Title,
						ZIndex = 7,
						Parent = row,
					})
					local focusB = Util.Create("TextButton", {
						Text = "Focus",
						Font = Enum.Font.SourceSansBold,
						TextSize = 12,
						TextColor3 = Chrome.Text,
						AutoButtonColor = false,
						BorderSizePixel = 0,
						BackgroundColor3 = Chrome.FaceLight,
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -62, 0.5, 0),
						Size = UDim2.fromOffset(50, 20),
						ZIndex = 7,
						Parent = row,
					})
					Util.MakeBevel(focusB, false, 8)
					focusB.MouseButton1Click:Connect(function()
						self:PlaySFX("Click")
						w:Restore()
						w:Focus()
					end)
					local endB = Util.Create("TextButton", {
						Text = "End",
						Font = Enum.Font.SourceSansBold,
						TextSize = 12,
						TextColor3 = Chrome.Danger,
						AutoButtonColor = false,
						BorderSizePixel = 0,
						BackgroundColor3 = Chrome.FaceLight,
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -6, 0.5, 0),
						Size = UDim2.fromOffset(50, 20),
						ZIndex = 7,
						Parent = row,
					})
					Util.MakeBevel(endB, false, 8)
					endB.MouseButton1Click:Connect(function()
						self:PlaySFX("Click")
						w:Destroy()
						refreshTasks()
					end)
				end
			end

			task.spawn(function()
				while not self._Destroyed and not win._Closed and win.Frame.Parent do
					refreshTasks()
					task.wait(0.5)
				end
			end)
			openApps.TaskManager = win
			return win

		elseif appName == "Display" then
			local win = self:CreateWindow({
				Title = "Display Properties",
				Icon = "display",
				Size = Vector2.new(460, 340),
				MinSize = Vector2.new(360, 280),
				HasRail = true,
				Subtitle = "CONTROL PANEL",
				Utility = true,
				CloseAction = "Destroy",
			})
			local tab = win:CreateTab({ Name = "Appearance", Icon = "display" })
			tab:AddSection("Theme Preset")
			tab:AddDropdown({
				Name = "Color Scheme",
				Items = { "Crimson 2.0", "Cobalt 95", "Amber BIOS", "Terminal Green" },
				Default = self._ThemeName,
				Callback = function(item)
					self:_ApplyTheme(item)
				end,
			})
			tab:AddSection("Desktop Shell & CRT")
			tab:AddSlider({
				Name = "Backdrop Opacity %",
				Min = 0,
				Max = 100,
				Default = math.floor((1 - self.BackdropTransparency) * 100 + 0.5),
				Suffix = "%",
				Callback = function(pct)
					self:SetBackdropTransparency(1 - (pct / 100))
				end,
			})
			tab:AddToggle({
				Name = "CRT Scanlines Overlay",
				Default = self.ScanlinesEnabled,
				Callback = function(st)
					self:SetScanlines(st)
				end,
			})
			tab:AddToggle({
				Name = "System SFX Audio",
				Default = self.SFXEnabled,
				Callback = function(st)
					self.SFXEnabled = st
				end,
			})
			tab:AddSection("Scaling (PC / Mobile)")
			local scaleSlider = tab:AddSlider({
				Name = "UI Scale",
				Min = 0.65,
				Max = 1.40,
				Decimals = 2,
				Default = self:GetScale(),
				Suffix = "x",
				Callback = function(v)
					self:SetManualScale(v)
				end,
			})
			tab:AddButton({
				Name = "Reset to Auto Scale",
				Callback = function()
					self:SetManualScale(nil)
					scaleSlider:Set(self:GetScale(), true)
				end,
			})
			openApps.Display = win
			return win

		elseif appName == "Files" then
			local win = self:OpenFileDialog({
				Title = "SmileFS // File Browser",
				Callback = function(path, contents)
					local bytes = contents and #contents or 0
					self:Notify("SmileFS", string.format("Opened %s (%d bytes)", path, bytes), 3)
				end,
			})
			openApps.Files = win
			return win

		elseif appName == "Tip" then
			local win = self:CreateWindow({
				Title = "Tip of the Day",
				Icon = "tip",
				Size = Vector2.new(395, 240),
				MinSize = Vector2.new(320, 210),
				HasRail = false,
				Utility = true,
				CloseAction = "Destroy",
			})
			local host = win.ContentHost
			Util.DrawPixelIcon(host, "tip", 32, 4).Position = UDim2.fromOffset(14, 14)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(56, 16),
				Size = UDim2.new(1, -70, 0, 22),
				Font = Enum.Font.SourceSansBold,
				TextSize = 17,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = "Did you know...",
				ZIndex = 4,
				Parent = host,
			})

			local tipBox = Util.Create("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.CrtBg,
				Position = UDim2.fromOffset(14, 52),
				Size = UDim2.new(1, -28, 1, -120),
				ZIndex = 4,
				Parent = host,
			})
			Util.MakeBevel(tipBox, true, 5)
			local tipLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 8),
				Size = UDim2.new(1, -20, 1, -16),
				Font = Enum.Font.Code,
				TextSize = 13,
				RichText = true,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextColor3 = Chrome.CrtText,
				Text = self.Tips[self._TipIndex] or DEFAULT_TIPS[1],
				ZIndex = 6,
				Parent = tipBox,
			})

			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 14, 1, -40),
				Size = UDim2.new(1, -28, 0, 18),
				Font = Enum.Font.Code,
				TextSize = 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.MutedText,
				Text = self.KeybindsText,
				ZIndex = 4,
				Parent = host,
			})

			local nextBtn = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Chrome.Face,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, -104, 1, -10),
				Size = UDim2.fromOffset(92, 26),
				ZIndex = 5,
				Parent = host,
			})
			local nBev = Util.MakeBevel(nextBtn, false, 6)
			local nLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.SourceSansBold,
				TextSize = 13,
				TextColor3 = Chrome.Text,
				Text = "Next Tip >>",
				ZIndex = 7,
				Parent = nextBtn,
			})
			Util.AttachPress(nextBtn, nBev, nLbl, self, false)
			nextBtn.MouseButton1Click:Connect(function()
				self:PlaySFX("Click")
				self._TipIndex = (self._TipIndex % #self.Tips) + 1
				tipLbl.Text = self.Tips[self._TipIndex]
			end)

			local okBtn = Util.Create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = self:GetTheme().Accent,
				AnchorPoint = Vector2.new(1, 1),
				Position = UDim2.new(1, -14, 1, -10),
				Size = UDim2.fromOffset(82, 26),
				ZIndex = 5,
				Parent = host,
			})
			self:_BindAccent(okBtn, "BackgroundColor3", "Accent")
			local oBev = Util.MakeBevel(okBtn, false, 6)
			local oLbl = Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Font = Enum.Font.SourceSansBold,
				TextSize = 13,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				Text = "Close",
				ZIndex = 7,
				Parent = okBtn,
			})
			Util.AttachPress(okBtn, oBev, oLbl, self, false)
			okBtn.MouseButton1Click:Connect(function()
				self:PlaySFX("Click")
				win:Destroy()
			end)

			openApps.Tip = win
			return win

		elseif appName == "About" then
			local win = self:CreateWindow({
				Title = "About " .. self.Name,
				Icon = "info",
				Size = Vector2.new(350, 200),
				MinSize = Vector2.new(300, 180),
				HasRail = false,
				Utility = true,
				CloseAction = "Destroy",
			})
			local host = win.ContentHost
			self:CreateMascotBadge(host, 48, 5).Position = UDim2.fromOffset(18, 18)
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(80, 18),
				Size = UDim2.new(1, -92, 0, 24),
				Font = Enum.Font.SourceSansBold,
				TextSize = 18,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Chrome.Text,
				Text = self.Name,
				ZIndex = 5,
				Parent = host,
			})
			Util.Create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(80, 44),
				Size = UDim2.new(1, -92, 0, 74),
				Font = Enum.Font.Code,
				TextSize = 12,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextColor3 = Chrome.MutedText,
				Text = "SmileOS Shell v" .. SmileOS.Version .. "\nMulti-Window Desktop Environment\nTheme: " .. self._ThemeName,
				ZIndex = 5,
				Parent = host,
			})
			openApps.About = win
			return win
		end
	end

	--------------------------------------------------------------------------------
	-- MOBILE FLOATING OS PILL & KEYBIND TOGGLE (ALL `shell`, NEVER `self`)
	--------------------------------------------------------------------------------
	function shell:SetVisible(state)
		self.Visible = state
		desktopLayer.Visible = state
		windowsLayer.Visible = state
		taskbarLayer.Visible = state
		if not state then
			self:CloseStartMenu()
			closePopup()
		end
	end

	function shell:Toggle()
		self:SetVisible(not self.Visible)
	end

	if UserInputService.TouchEnabled or config.ShowMobilePill then
		local pill = Util.Create("TextButton", {
			Name = "MobileOS_Pill",
			Text = "",
			AutoButtonColor = false,
			Active = true,
			BorderSizePixel = 0,
			BackgroundColor3 = shell:GetTheme().Accent,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 10),
			Size = UDim2.fromOffset(92, 26),
			ZIndex = 4500,
			Parent = rootFrame,
		})
		shell:_BindAccent(pill, "BackgroundColor3", "Accent")
		local pillBev = Util.MakeBevel(pill, false, 4501)
		local pillInner = Util.Create("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 4502,
			Parent = pill,
		})
		if shell.MascotEnabled then
			shell:CreateMascotBadge(pillInner, 14, 4503).Position = UDim2.fromOffset(6, 6)
		end
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(22, 0),
			Size = UDim2.new(1, -24, 1, 0),
			Font = Enum.Font.SourceSansBold,
			TextSize = 13,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = "SmileOS",
			ZIndex = 4503,
			Parent = pillInner,
		})
		Util.AttachPress(pill, pillBev, pillInner, shell, false)

		local dragged = false
		pill.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragged = false
				local dragInput = inp
				local startM = Vector2.new(inp.Position.X, inp.Position.Y)
				local startP = Vector2.new(pill.Position.X.Offset, pill.Position.Y.Offset)
				local c1, c2
				c1 = UserInputService.InputChanged:Connect(function(mv)
					if mv == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and mv.UserInputType == Enum.UserInputType.MouseMovement) then
						local sc = shell:GetScale()
						local d = (Vector2.new(mv.Position.X, mv.Position.Y) - startM) / sc
						if d.Magnitude > 5 then
							dragged = true
						end
						pill.Position = UDim2.new(0.5, startP.X + d.X, 0, math.max(4, startP.Y + d.Y))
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
		pill.MouseButton1Click:Connect(function()
			if not dragged then
				shell:PlaySFX("Click")
				shell:Toggle()
			end
		end)
	end

	shell:_Track(UserInputService.InputBegan:Connect(function(inp, gp)
		if shell._Destroyed or gp or UserInputService:GetFocusedTextBox() then
			return
		end
		if shell.ToggleKey and inp.KeyCode == shell.ToggleKey then
			shell:Toggle()
		end
	end))

	--------------------------------------------------------------------------------
	-- TELEMETRY LOOP (FPS | MS | CLOCK)
	--------------------------------------------------------------------------------
	trayTelemetryLbl.Text = string.format("%d FPS | %dms", shell._FPS, Util.FormatPing())
	local frameCount = 0
	local lastTick = os.clock()
	shell:_Track(RunService.RenderStepped:Connect(function()
		if shell._Destroyed then
			return
		end
		frameCount += 1
		local now = os.clock()
		local elapsed = now - lastTick
		if elapsed >= 0.5 then
			shell._FPS = math.floor((frameCount / elapsed) + 0.5)
			frameCount = 0
			lastTick = now
			table.insert(shell._FPSHistory, shell._FPS)
			if #shell._FPSHistory > 28 then
				table.remove(shell._FPSHistory, 1)
			end
			trayTelemetryLbl.Text = string.format("%d FPS | %dms", shell._FPS, Util.FormatPing())
			trayClockLbl.Text = os.date("%H:%M")
		end
	end))

	-- Default Desktop Shortcuts
	local builtInSet = {}
	if type(config.BuiltInApps) == "table" then
		for _, a in ipairs(config.BuiltInApps) do
			builtInSet[a] = true
		end
	else
		builtInSet = { Terminal = true, TaskManager = true, Display = true, Files = true }
	end
	if builtInSet.Terminal then
		shell:AddShortcut({ Name = "SmileTerm", Icon = "terminal", OnOpen = function() shell:OpenApp("Terminal") end })
	end
	if builtInSet.TaskManager then
		shell:AddShortcut({ Name = "Task Mgr", Icon = "taskmgr", OnOpen = function() shell:OpenApp("TaskManager") end })
	end
	if builtInSet.Display then
		shell:AddShortcut({ Name = "Display", Icon = "display", OnOpen = function() shell:OpenApp("Display") end })
	end
	if builtInSet.Files then
		shell:AddShortcut({ Name = "SmileFS", Icon = "folder", OnOpen = function() shell:OpenApp("Files") end })
	end

	--------------------------------------------------------------------------------
	-- SKIPPABLE 0.8s CRT BIOS BOOT SPLASH + CLEANUP
	--------------------------------------------------------------------------------
	function shell:Destroy()
		if self._Destroyed then
			return
		end
		self._Destroyed = true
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

	reg[regKey] = shell

	if config.BootSplash == true then
		bootLayer.Visible = true
		local skipped = false
		local box = Util.Create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Chrome.CrtBg,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(math.min(390, shell:GetVirtualSize().X - 24), 190),
			ZIndex = 4005,
			Parent = bootLayer,
		})
		Util.MakeBevel(box, false, 4006)
		shell:CreateMascotBadge(box, 32, 4007).Position = UDim2.fromOffset(16, 14)
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(58, 16),
			Size = UDim2.new(1, -72, 0, 26),
			Font = Enum.Font.SourceSansBold,
			TextSize = 20,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = shell.Name .. " BIOS",
			ZIndex = 4007,
			Parent = box,
		})
		local bootLog = Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(16, 56),
			Size = UDim2.new(1, -32, 0, 90),
			Font = Enum.Font.Code,
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextColor3 = shell:GetTheme().CrtGlow,
			Text = "",
			ZIndex = 4007,
			Parent = box,
		})
		Util.Create("TextLabel", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 16, 1, -12),
			Size = UDim2.new(1, -32, 0, 16),
			Font = Enum.Font.Code,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextColor3 = Chrome.CrtDim,
			Text = "[Tap or press any key to skip]",
			ZIndex = 4007,
			Parent = box,
		})

		local function finishBoot()
			if skipped then
				return
			end
			skipped = true
			bootLayer.Visible = false
			if shell.ShowTipsOnStartup then
				shell:OpenApp("Tip")
			end
		end

		box.MouseButton1Click:Connect(finishBoot)
		local skipConn
		skipConn = UserInputService.InputBegan:Connect(function()
			finishBoot()
			if skipConn then
				skipConn:Disconnect()
			end
		end)

		task.spawn(function()
			local steps = {
				"SmileBIOS v2.0 // POST CHECK OK",
				"Mounting SmileFS & Flag Store...",
				"Starting Multi-Window Manager...",
				"Booting " .. shell.Name .. " Shell... READY.",
			}
			local acc = ""
			for _, line in ipairs(steps) do
				if skipped or shell._Destroyed then
					return
				end
				acc = acc .. line .. "\n"
				bootLog.Text = acc
				task.wait(0.2)
			end
			if skipConn then
				skipConn:Disconnect()
			end
			finishBoot()
		end)
	elseif shell.ShowTipsOnStartup then
		task.defer(function()
			if not shell._Destroyed then
				shell:OpenApp("Tip")
			end
		end)
	end

	return shell
end

--------------------------------------------------------------------------------
-- BACKWARDS-COMPATIBLE ENTRYPOINT: SmileOS:CreateWindow(config)
--------------------------------------------------------------------------------
function SmileOS:CreateWindow(config)
	config = type(config) == "table" and config or {}
	local shell = self:Boot({
		Name = "SmileOS 2.0",
		GuiName = config.GuiName or "SMILEOS_UI_LIB",
		ToggleKey = config.ToggleKey ~= nil and config.ToggleKey or Enum.KeyCode.RightShift,
		BootSplash = config.BootSplash == true,
		TipDialog = config.ShowTipOfTheDay ~= false,
		Tips = config.Tips,
		KeybindsText = config.KeybindsText,
		SFX = config.SFX,
		Theme = config.Theme,
		BackdropTransparency = config.BackdropTransparency,
		OnUnload = config.OnUnload,
	})

	local mainWin = shell:CreateWindow({
		Title = config.Title or "SmileOS 2.0",
		Subtitle = config.Subtitle or "TERMINAL",
		Icon = config.Icon or "core",
		Size = config.Size or Vector2.new(610, 420),
		CloseAction = "Minimize",
	})
	shell._PrimaryWindow = mainWin
	shell:AddShortcut({
		Name = config.ShortcutName or "Main Hub",
		Icon = config.Icon or "core",
		OnOpen = function()
			mainWin:Restore()
			mainWin:Focus()
		end,
	})

	return mainWin
end

return SmileOS
