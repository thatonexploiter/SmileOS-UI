# SmileOS UI (`v2.1.0`)

A dark, old-school Roblox UI library modeled after early 2000s VGUI and Motif windows. It runs in a single window and works on both PC and mobile executors.

- **One Window:** A main window, a status bar, and a toggle button.
- **Old-School Look:** 3D bevels, dark console boxes, and monospace text.
- **PC & Mobile Support:** Scales to your screen automatically with `UIScale`, supports touch dragging and resizing, and includes a movable toggle pill for mobile.
- **Pixel Icons & Mascot:** Comes with 16×16 pixel icons and a small Smile mascot that reacts when you click things, get notifications, or trigger warnings.
- **Status Bar Controls:** Shows your FPS and ping, plus quick buttons to swap themes or change the UI scale.

---

## Quick Start

```lua
local SmileOS = loadstring(game:HttpGet("https://raw.githubusercontent.com/thatonexploiter/SmileOS-UI/refs/heads/main/SmileOS_UI.lua"))()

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
| `Title` | `string` | `"SmileOS 2.0"` | Text shown in the top bar |
| `Subtitle` | `string` | `"VGUI // CORE"` | Text under the left sidebar |
| `Icon` | `string` | `"core"` | 16×16 pixel icon name |
| `GuiName` | `string` | `"SMILEOS_UI_LIB"` | `ScreenGui` name (destroys old copies on re-run) |
| `Theme` | `string` | `"Crimson 2.0"` | Starting color theme |
| `Size` | `Vector2` | `580, 400` | Starting window size |
| `MinSize` | `Vector2` | `380, 270` | Smallest size you can resize the window to |
| `ToggleKey` | `Enum.KeyCode` | `RightShift` | Key to hide or show the UI |
| `ShowMobilePill` | `boolean` | `false` | Forces the floating toggle pill to show on PC |
| `SFX` | `boolean` | `true` | Plays click, toggle, and notification sounds |
| `Mascot` | `boolean` | `true` | Shows the Smile mascot |
| `OnUnload` | `function` | `nil` | Runs when `Window:Destroy()` is called |

---

### Window Methods

- `Window:CreateTab({ Name, Icon })` — Adds a tab to the left sidebar and returns it.
- `Window:SelectTab(tabName)` — Switches to a tab by name.
- `Window:Notify(title, message, duration)` — Pops up a notification in the bottom-right corner.
- `Window:Dialog({ Title, Text, Icon, Size, Buttons })` — Opens a popup dialog inside the window.
- `Window:Confirm({ Title, Text, Icon, ConfirmText, CancelText, OnConfirm, OnCancel })` — Quick way to open a Confirm/Cancel popup.
- `Window:SetStatus(text)` — Changes the text in the bottom-left status bar (like `"READY"` or `"ACTIVE"`).
- `Window:SetPill(text)` — Changes the status pill text in the left sidebar (defaults to `"ONLINE"`).
- `Window:ApplyTheme(themeName)` — Changes the theme from your script.
- `Window:Toggle()` / `Window:SetVisible(bool)` — Hides or shows the window.
- `Window:Destroy()` — Cleans up all connections, runs `OnUnload`, and deletes the UI.

---

### Tab Widgets

#### `Tab:AddSection(title)`
Adds a section header (`// SECTION`).

#### `Tab:AddLabel(config | string)`
```lua
Tab:AddLabel({
	Text = "Status: Idle",
	Console = true, -- Dark sunken box with monospace font
	Height = 54,
	RichText = true,
})
```

#### `Tab:AddButton(config)`
```lua
local btn = Tab:AddButton({
	Name = "Execute",
	Primary = true, -- Uses the theme's accent color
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

Any widget with a `Flag` gets saved in `Window.Flags`:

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
