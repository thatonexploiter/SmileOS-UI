# SmileOS 2.0 UI Library

SmileOS is a retro desktop-style UI library for Roblox executors. It runs on PC and mobile and gives you a shell with a taskbar, a Start menu, a desktop with shortcuts, draggable and resizable windows, toast notifications, dialogs, a built-in terminal (SmileTerm), and a pixel mascot that reacts to what the user does.

Version: `SmileOS.Version = "2.0.1"`

## Loading

```lua
local SmileOS = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/thatonexploiter/SmileOS-UI/main/SmileOS_UI.lua"))()
```

If your script calls `SmileOS:Boot(...)`, the file must be version 2.0 or higher.

## Two ways to start

SmileOS has two entry points. Use `Boot` for new code.

### Shell mode: `SmileOS:Boot(config)`

`Boot` creates the shell (taskbar, desktop, Start menu, toasts) and returns a `shell` object. You then open windows with `shell:CreateWindow(...)`.

```lua
local shell = SmileOS:Boot({
    Name = "SmileOS 2.0",
    GuiName = "MY_SHELL",
    ToggleKey = Enum.KeyCode.RightShift,
    BootSplash = true,
    TipDialog = false,
    Mascot = true,
    BuiltInApps = { "Terminal", "TaskManager", "Display", "Files" },
    OnUnload = function() print("unloaded") end,
})

local win = shell:CreateWindow({
    Title = "My Hub",
    Subtitle = "CUSTOM",
    Icon = "physics",
    Size = Vector2.new(620, 445),
    MinSize = Vector2.new(360, 280),
    CloseAction = "Minimize",
})
shell._PrimaryWindow = win
```

### Legacy mode: `SmileOS:CreateWindow(config)`

This creates the shell and one main window in a single call. It exists for compatibility with older scripts.

```lua
local win = SmileOS:CreateWindow({
    Title = "My Hub",
    GuiName = "SMILEOS_MY_HUB",
    ToggleKey = Enum.KeyCode.RightShift,
    ShowTipOfTheDay = true,
    SFX = true,
})
```

## Boot options

| Option | Type | Default | Description |
|---|---|---|---|
| `Name` | string | `"SmileOS 2.0"` | Shown in the Start banner and the About window. |
| `GuiName` | string | `"SMILEOS_SHELL"` | Name of the ScreenGui. Used to clean up the previous run. |
| `ToggleKey` | `Enum.KeyCode` | `RightShift` | Shows or hides the shell. |
| `Theme` | string | `"Crimson 2.0"` | One of `Crimson 2.0`, `Cobalt 95`, `Amber BIOS`, `Terminal Green`. |
| `Tips` | table | built-in tips | RichText strings for the Tip of the Day. |
| `KeybindsText` | string | `"[RightShift] / Mobile Pill: Toggle Shell"` | Text on the Tip of the Day keybinds bar. |
| `SFX` | boolean | `true` | Click, hover, toggle, notify and error sounds. |
| `Sounds` | table | built-in IDs | Replaces sound IDs. Keys: `Click`, `Hover`, `Toggle`, `Notify`, `Error`. |
| `BackdropTransparency` | number, 0 to 1 | `0.84` | Transparency of the desktop backdrop. |
| `Scanlines` | boolean | `true` | Shows the CRT scanline overlay. |
| `Mascot` | boolean | `true` | Shows the reactive pixel mascot on the Start button and the mobile pill. |
| `BootSplash` | boolean | `false` | Shows a BIOS-style splash for about 0.8 seconds. Any tap or key press skips it. |
| `TipDialog` | boolean | `true` | Opens the Tip of the Day on startup. |
| `BuiltInApps` | table | Terminal, TaskManager, Display, Files | Desktop shortcuts to create. Pass only the ones you want. |
| `ShowMobilePill` | boolean | `false` | Shows the floating pill on non-touch devices. On touch devices it always shows. |
| `DisplayOrder` | number | `50` | DisplayOrder of the ScreenGui. |
| `OnUnload` | function | `nil` | Called when the shell is destroyed. |

If you run the script again with the same `GuiName`, the previous shell is destroyed automatically.

## Shell methods

```lua
shell:CreateWindow(cfg)                       -- returns a Window
shell:AddShortcut(cfg)                        -- desktop shortcut; cfg: Name, Icon, OnOpen
shell:AddStartMenuItem(label, isDanger, cb)   -- entry in the Start menu
shell:Notify(title, body, duration)           -- toast; duration in seconds, default 3.2
shell:SetStatus(text)                         -- status text in the tray
shell:SetMascotMood(mood, duration)           -- idle | happy | cool | uhoh | busy
shell:OpenApp(name)                           -- Terminal | TaskManager | Display | Files | Tip | About
shell:OpenFileDialog(cfg)                     -- cfg: Title, InitialDir, Extensions, Callback(path, contents)
shell:RegisterCommand(name, desc, fn)         -- SmileTerm command; fn(args, printLine)
shell:SetVisible(bool)
shell:Toggle()
shell:SetManualScale(number | nil)            -- nil returns to automatic scaling
shell:SetBackdropTransparency(alpha)
shell:SetScanlines(bool)
shell:PlaySFX(name)
shell:GetTheme()
shell:Destroy()
```

Useful fields: `shell._FPS`, `shell._Windows`, `shell._FocusedWindow`, `shell.ScreenGui`, `shell.Root`.

## Windows

`shell:CreateWindow(cfg)` returns a window object.

| Option | Default | Description |
|---|---|---|
| `Title` | `"SmileOS Window"` | Text in the title bar. |
| `Subtitle` | `"TERMINAL"` | Small label under the logo in the left rail. |
| `Icon` | `"core"` | Pixel icon name. See the icon list below. |
| `Size` | `Vector2(610, 420)` | Initial size. Clamped to the screen. |
| `MinSize` | `Vector2(400, 280)` | Minimum size when resizing. |
| `HasRail` | `true` | Shows the tab panel on the left. |
| `Utility` | `false` | Hides the window from the first-class rail and Start entries. Dialogs and applets use this. |
| `CloseAction` | `"Minimize"` (`"Close"` for utility windows) | What the X button does: `Minimize`, `Close`, or `Destroy`. |
| `OnClose` | `nil` | Called before the window closes. |

Window methods:

```lua
win:CreateTab({ Name = "Main", Icon = "core" })       -- returns a Tab
win:SelectTab("Main")
win:Focus()
win:Minimize()
win:Restore()
win:Maximize()
win:Close()
win:SetTitle(text)
win:SetPill(text)                                     -- status text in the rail
win:Notify(title, body, duration)
win:Dialog({ Title, Text, Icon, Size, Buttons = { { Text, Primary, Callback } } })
win:Confirm({ Title, Text, ConfirmText, CancelText, OnConfirm, OnCancel })
win:Destroy()
win.Flags                                             -- every control created with a Flag
```

## Tab elements

Every element can take a `Flag`. A flagged element is stored in `win.Flags[Flag]`, so you can read or change it from anywhere. Each control has `:Get()` and `:Set(value, silent)`. With `silent = true`, the callback does not run.

```lua
tab:AddSection("Title")

tab:AddLabel({ Text = "...", Console = true, Height = 54, RichText = true })
-- handle:Set(text), handle:Get()

tab:AddButton({ Name = "Run", Primary = true, Callback = fn })
-- handle:SetText(text)

tab:AddToggle({ Name = "Enable", Flag = "Enabled", Default = false,
                Callback = function(state) end })
-- handle:Set(value, silent), handle:Get()

tab:AddSlider({ Name = "Speed", Flag = "Speed", Min = 0, Max = 100, Default = 50,
                Decimals = 1, Suffix = " st", Callback = function(value) end })
-- handle:Set(value, silent), handle:Get()

tab:AddDropdown({ Name = "Mode", Flag = "Mode", Items = { "A", "B" }, Default = 1,
                  Callback = function(item, index) end })
-- AddSelector is an alias of AddDropdown.
-- handle:Set(itemOrIndex, silent), handle:Get() returns item, index
-- handle:SetItems(newList, default)

tab:AddKeybind({ Name = "Key", Flag = "Key", Default = Enum.KeyCode.E,
                 Callback = function(key) end,
                 ChangedCallback = function(key) end })
-- handle:Set(enumItemOrName, silent), handle:Get()

tab:AddTextbox({ Name = "Target", Flag = "Target", Default = "",
                 Placeholder = "...", ClearOnFocus = false,
                 Callback = function(text, enterPressed) end })
-- handle:Set(text, silent), handle:Get()
```

Note on sliders: `Decimals` rounds values set through `:Set`. The initial `Default` value is shown as passed and is not rounded until the first `:Set` call.

## Pixel icons

These names work for `Icon` and for tab icons:

`smile_idle`, `smile_blink`, `smile_happy`, `smile_cool`, `smile_uhoh`, `smile_busy`, `tip`, `core`, `physics`, `target`, `visual`, `settings`, `bolt`, `code`, `terminal`, `taskmgr`, `display`, `folder`, `file`, `info`, `warning`.

An unknown name falls back to `core`.

## SmileTerm commands

The terminal comes with these commands:

| Command | Purpose |
|---|---|
| `help` | Lists all commands. |
| `ver`, `sysinfo` | Shows version, FPS, memory and ping. |
| `windows`, `ps` | Lists open windows and their state. |
| `flags` | Lists every registered flag and its value. |
| `get <flag>` | Reads a flag. |
| `set <flag> <value>` | Writes a flag. |
| `open <app>` | Opens an app. |
| `theme <name>` | Switches the theme. |
| `echo <text>` | Prints text. |
| `notify <text>` | Shows a toast. |
| `hide` | Hides the shell. |
| `clear`, `cls` | Clears the output. |
| `exit` | Closes the terminal. |

Up and down arrows move through command history. Add your own commands with `shell:RegisterCommand(name, description, function(args, printLine) ... end)`.

## Cleanup and execution safety

- `Boot` destroys the previous shell with the same `GuiName`. The reference is stored in `getgenv()`, or in `_G` if `getgenv` is not available.
- `shell:Destroy()` disconnects every connection and then calls `OnUnload`.
- All sounds and UI elements are created inside their own ScreenGui. The library does not write files.
- The file browser (`OpenFileDialog`) uses `listfiles`, `readfile`, `isfolder` and `isfile` when the executor provides them. Without them, the dialog still accepts a path you type.
- The shell parents itself to `gethui()` when available, and to `CoreGui` otherwise.

## License

Free to use and modify in Roblox projects.
