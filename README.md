# SmileOS 2.0 UI Library

A classic retro-OS **SmileOS 2.0** Luau UI library for Roblox executors, featuring a light-gray & crimson beveled chrome aesthetic, smooth `TweenService` animations, frame-drawn pixel icons, a built-in **Tip of the Day** CRT startup screen, Start menu, taskbar telemetry, and full cleanup support.

---

## Features

- **Classic SmileOS 2.0 Chrome** — Crisp 3D bevels, crimson gradient headers, CRT scanline Tip of the Day screen, and retro taskbar with live `FPS | ms` and clock.
- **Frame-Drawn Pixel Icons** — Built entirely from `Frame` primitives (no crooked or missing font glyphs).
- **Full Window Controls** — Draggable title bar, resizable grip (`500×365` to `880×640`), minimize/collapse, maximize/restore, auto `UIScale` for mobile/smaller screens, and Start menu.
- **Complete Widget Set** — Sections, Labels / CRT Consoles, Toggles, Sliders, Buttons, Dropdowns/Selectors, Keybinds, Textboxes, and Toast Notifications.
- **Centralized Flag Store** — Access any control's live state via `win.Flags[FlagName]:Get()` / `:Set(...)`.
- **Safe Re-Execution** — Automatic cleanup of previous instances, connections, and sound objects.

---

## Quick Start

Upload `SmileOS_UI.lua` to your GitHub repository and load it with `loadstring`:

```lua
local SmileOS = loadstring(game:HttpGet("https://raw.githubusercontent.com/<YOUR_USER>/<YOUR_REPO>/main/SmileOS_UI.lua"))()

local win = SmileOS:CreateWindow({
	Title = "SmileOS 2.0  //  MY HUB",
	Subtitle = "CUSTOM SCRIPT",
	GuiName = "SMILEOS_MY_HUB",
	ToggleKey = Enum.KeyCode.RightShift,
	ShowTipOfTheDay = true,
	Tips = {
		'Press <font color="#FF4A4A">[RightShift]</font> to hide or restore the terminal.',
		'Supports <font color="#40DCF5">RichText</font> formatting inside Tip of the Day!',
	},
	KeybindsText = "[RightShift] Toggle UI  |  [E] Action",
	SFX = true,
	OnUnload = function()
		print("SmileOS unloaded!")
	end,
})
```

---

## API Reference

### `SmileOS:CreateWindow(config)`

Creates and returns a `Window` object.

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"SmileOS 2.0"` | Text shown in the top crimson title bar. |
| `Subtitle` | `string` | `"TERMINAL"` | Small monospace label under the SmileOS logo. |
| `GuiName` | `string` | `"SMILEOS_UI_LIB"` | `ScreenGui.Name` (also used for auto-cleanup key). |
| `ToggleKey` | `Enum.KeyCode` | `Enum.KeyCode.RightShift` | Keybind to show/hide the window. |
| `ShowTipOfTheDay` | `boolean` | `true` | Includes the **Tip of the Day** CRT startup tab. |
| `Tips` | `table` | `DEFAULT_TIPS` | Array of RichText tip strings cycled on click. |
| `KeybindsText` | `string` | `"[RightShift] Toggle Window"` | Text shown in the Tip of the Day quick-keybinds bar. |
| `SFX` | `boolean` | `true` | Enables retro click/hover/toggle sound effects. |
| `OnUnload` | `function` | `nil` | Callback fired when the window is closed or unloaded. |

---

### Window Methods

```lua
win:SetStatus("Running...")               -- Updates the bottom taskbar status text
win:SetPill("ACTIVE | 12 PARTS")          -- Updates the left-rail status pill
win:SelectTab("Main")                     -- Switches to a tab by name
win:Toggle()                              -- Toggles window visibility
win:Notify("Title", "Body text", 3)       -- Shows a retro toast notification
win:AddStartMenuItem("Reset", false, fn)  -- Adds an entry to the Start menu (2nd arg = danger red)
win:Destroy()                             -- Unloads GUI, disconnects events, runs OnUnload
```

---

### `win:CreateTab(config)`

Creates a scrollable tab in the left rail and returns a `Tab` object.

```lua
local mainTab = win:CreateTab({
	Name = "Main",
	Icon = "core",
})
```

**Available Icons:** `"tip"`, `"core"`, `"physics"`, `"target"`, `"visual"`, `"settings"`, `"bolt"`, `"code"`

---

### Tab Elements

#### Section Header
```lua
mainTab:AddSection("General Controls")
```

#### Label / CRT Console
```lua
local statusLbl = mainTab:AddLabel({
	Text = 'STATE: <font color="#4CD66A">READY</font>',
	Console = true, -- Dark CRT inset style (default: false)
	Height = 54,    -- Optional custom height in pixels
	RichText = true,
})

statusLbl:Set('STATE: <font color="#FF4A4A">BUSY</font>')
```

#### Toggle
```lua
local toggle = mainTab:AddToggle({
	Name = "Enable Feature",
	Flag = "FeatureEnabled",
	Default = false,
	Callback = function(state)
		print("Toggle:", state)
	end,
})

toggle:Set(true)          -- Updates toggle and fires Callback
toggle:Set(false, true)   -- Silent update (does not fire Callback)
local val = toggle:Get()
```

#### Slider
```lua
local slider = mainTab:AddSlider({
	Name = "Velocity",
	Flag = "LaunchPower",
	Min = 10,
	Max = 500,
	Default = 180,
	Decimals = 0,
	Suffix = " u/s",
	Callback = function(value)
		print("Slider:", value)
	end,
})

slider:Set(250)
local val = slider:Get()
```

#### Button
```lua
local btn = mainTab:AddButton({
	Name = "Execute Action",
	Primary = true, -- Crimson primary button style (default: false)
	Callback = function()
		print("Clicked!")
	end,
})

btn:SetText("Running...")
```

#### Dropdown / Selector
```lua
local drop = mainTab:AddDropdown({ -- Alias: Tab:AddSelector
	Name = "Formation",
	Flag = "FormMode",
	Items = { "Vortex", "Sphere", "Tornado", "Singularity" },
	Default = 1, -- Index or item name
	Callback = function(item, index)
		print("Selected:", item, index)
	end,
})

drop:Set("Sphere") -- Accepts index or item value
drop:SetItems({ "Alpha", "Beta" }, 1)
local item, index = drop:Get()
```

#### Keybind
```lua
local bind = mainTab:AddKeybind({
	Name = "Trigger Key",
	Flag = "TriggerKey",
	Default = Enum.KeyCode.E,
	Callback = function(key)
		print("Key pressed:", key.Name)
	end,
	ChangedCallback = function(newKey)
		print("Rebound to:", newKey.Name)
	end,
})

bind:Set(Enum.KeyCode.F)
local key = bind:Get()
```

#### Textbox
```lua
local box = mainTab:AddTextbox({
	Name = "Target Player",
	Flag = "TargetName",
	Default = "",
	Placeholder = "Enter username...",
	ClearOnFocus = false,
	Callback = function(text, enterPressed)
		print("Input:", text, enterPressed)
	end,
})

box:Set("Player1")
local text = box:Get()
```

---

## Using Flags

Any widget created with a `Flag` field is automatically registered in `win.Flags`:

```lua
local power = win.Flags.LaunchPower:Get()
win.Flags.FeatureEnabled:Set(true)
```

---

## License

Free to use, modify, and distribute for your Roblox projects.