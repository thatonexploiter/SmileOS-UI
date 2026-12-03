# SmileOS UI (`v2.1.0`)

A dark, classic-bevel Roblox UI library inspired by early 2000s VGUI/Motif interfaces—built as a single, fast window for **PC & Mobile** executors.

- **Single-Window Layout:** No fake desktop, taskbar, or popup clutter. Just the UI window, a status bar, and a toggle pill.
- **Tactile Dark Chrome:** 3D raised/sunken bevels, sunken terminal wells, and crisp monospace readouts.
- **PC & Mobile Ready:** Automatic `UIScale` viewport compensation, touch-safe dragging/resizing, and a draggable mobile toggle pill.
- **Reactive Pixel Mascot:** 16×16 frame-drawn pixel icons and a Smile mascot that reacts to clicks, notifications, and warnings.
- **Live Telemetry & Quick Controls:** Built-in FPS/Ping readout, theme switcher, and UI scale selector in the window status bar.

---

## Quick Start

```lua
local SmileOS = loadstring(game:HttpGet("YOUR_RAW_URL_HERE"))()

local Window = SmileOS:CreateWindow({
	Title = "SmileKinesis",
	Subtitle = "VGUI // CORE",
	Icon = "core",
	Theme = "Crimson 2.0", -- "Crimson 2.0" | "VGUI Olive" | "Cobalt 95" | "Amber BIOS" | "Phosphor"
	Size = Vector2.new(580, 400),
	ToggleKey = Enum.KeyCode.RightShift,
	ShowMobilePill = false, -- Always true on touch devices
})

local MainTab = Window:CreateTab({
	Name = "Main",
	Icon = "bolt",
})

MainTab:AddSection("Movement")

MainTab:AddToggle({
	Name = "Enable Feature",
	Default = false,
	Flag = "FeatureEnabled",
	Callback = function(state)
		print("Feature:", state)
	end,
})

MainTab:AddSlider({
	Name = "Power",
	Min = 0,
	Max = 100,
	Default = 50,
	Decimals = 0,
	Suffix = "%",
	Flag = "Power",
	Callback = function(value)
		print("Power:", value)
	end,
})

Window:Notify("Loaded", "SmileOS ready.", 3)
```

---

## API Reference

### `SmileOS:CreateWindow(config)`

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"SmileOS 2.0"` | Window title bar text |
| `Subtitle` | `string` | `"VGUI // CORE"` | Left-rail terminal subtitle |
| `Icon` | `string` | `"core"` | 16×16 pixel icon name |
| `GuiName` | `string` | `"SMILEOS_UI_LIB"` | `ScreenGui` name (auto-cleans previous instance) |
| `Theme` | `string` | `"Crimson 2.0"` | Initial color theme |
| `Size` | `Vector2` | `580, 400` | Initial window size |
| `MinSize` | `Vector2` | `380, 270` | Minimum resize dimensions |
| `ToggleKey` | `Enum.KeyCode` | `RightShift` | Keybind to show/hide window |
| `ShowMobilePill` | `boolean` | `false` | Force-show the floating toggle pill on PC |
| `SFX` | `boolean` | `true` | Enable UI click/toggle/notify sounds |
| `Mascot` | `boolean` | `true` | Enable reactive Smile mascot |
| `OnUnload` | `function` | `nil` | Callback fired on `Window:Destroy()` |

---

### Window Methods

- `Window:CreateTab({ Name, Icon })` — Adds a tab to the left rail and returns a `Tab` object.
- `Window:SelectTab(tabName)` — Switches to a tab by name.
- `Window:Notify(title, message, duration)` — Shows a bottom-right toast notification.
- `Window:Dialog({ Title, Text, Icon, Size, Buttons })` — Opens a modal dialog inside the window.
- `Window:Confirm({ Title, Text, Icon, ConfirmText, CancelText, OnConfirm, OnCancel })` — Shortcut for a Confirm/Cancel modal.
- `Window:SetStatus(text)` — Updates the bottom-left status bar text (e.g. `"READY"`, `"ACTIVE"`).
- `Window:SetPill(text)` — Updates the left-rail status pill (default `"ONLINE"`).
- `Window:ApplyTheme(themeName)` — Switches theme programmatically.
- `Window:Toggle()` / `Window:SetVisible(bool)` — Toggles window visibility.
- `Window:Destroy()` — Disconnects all listeners, runs `OnUnload`, and removes the UI.

---

### Tab Widgets

#### `Tab:AddSection(title)`
Adds a terminal-style section divider (`// SECTION`).

#### `Tab:AddLabel(config | string)`
```lua
Tab:AddLabel({
	Text = "Status: Idle",
	Console = true, -- Sunken dark well with monospace font
	Height = 54,
	RichText = true,
})
```

#### `Tab:AddButton(config)`
```lua
local btn = Tab:AddButton({
	Name = "Execute",
	Primary = true, -- Uses theme accent color
	Callback = function() end,
})
btn:SetText("Executed!")
```

#### `Tab:AddToggle(config)`
```lua
local toggle = Tab:AddToggle({
	Name = "Godmode",
	Default = false,
	Flag = "Godmode",
	Callback = function(state) end,
})
```

#### `Tab:AddSlider(config)`
```lua
local slider = Tab:AddSlider({
	Name = "Speed",
	Min = 16,
	Max = 200,
	Default = 16,
	Decimals = 1,
	Suffix = " ws",
	Flag = "WalkSpeed",
	Callback = function(val) end,
})
```

#### `Tab:AddDropdown(config)` *(alias: `AddSelector`)*
```lua
local drop = Tab:AddDropdown({
	Name = "Mode",
	Items = { "Normal", "Chaos", "Stealth" },
	Default = "Normal",
	Flag = "Mode",
	Callback = function(item, index) end,
})
drop:SetItems({ "A", "B" }, "A")
```

#### `Tab:AddKeybind(config)`
```lua
local kb = Tab:AddKeybind({
	Name = "Trigger",
	Default = Enum.KeyCode.E,
	Flag = "TriggerKey",
	Callback = function(key) end,
	ChangedCallback = function(newKey) end,
})
```

#### `Tab:AddTextbox(config)`
```lua
local tb = Tab:AddTextbox({
	Name = "Target",
	Default = "",
	Placeholder = "Player name...",
	ClearOnFocus = false,
	Flag = "TargetName",
	Callback = function(text, enterPressed) end,
})
```

---

### Flags

Any widget with a `Flag` option is registered in `Window.Flags`:

```lua
local val = Window.Flags["WalkSpeed"]:Get()
Window.Flags["WalkSpeed"]:Set(50, false) -- (value, silent)
```

---

### Built-in Themes & Icons

**Themes:**
`Crimson 2.0` · `VGUI Olive` · `Cobalt 95` · `Amber BIOS` · `Phosphor`

**16×16 Pixel Icons:**
`core` · `physics` · `target` · `visual` · `settings` · `bolt` · `code` · `terminal` · `info` · `warning` · `smile`
