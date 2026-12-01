SmileOS 2.0 UI Library
======================

A retro OS-style UI library for Roblox executors (PC and mobile).
Light-gray chrome with 3D bevels, crimson headers, a CRT-style Tip of the Day,
a Start menu, a taskbar with telemetry, a reactive pixel mascot, toasts,
dialogs, and a built-in terminal (SmileTerm).

Version: SmileOS.Version = "2.0.1"


Loading
-------

local SmileOS = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/thatonexploiter/SmileOS-UI/main/SmileOS_UI.lua"))()

If your script uses SmileOS:Boot(...), the file must be version 2.0 or higher.


Two Ways To Use It
------------------

1. Shell mode: SmileOS:Boot(config) (recommended)

Creates the OS shell (taskbar, desktop, Start menu, toasts) and returns a
shell object. Windows are created with shell:CreateWindow(...).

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

2. Legacy mode: SmileOS:CreateWindow(config)

Creates the shell and a main window in one call. Kept for compatibility.

local win = SmileOS:CreateWindow({
    Title = "My Hub",
    GuiName = "SMILEOS_MY_HUB",
    ToggleKey = Enum.KeyCode.RightShift,
    ShowTipOfTheDay = true,
    SFX = true,
})


Boot(config) Options
--------------------

Option                 Type           Default                         Description
---------------------  -------------  ------------------------------  ---------------------------------------------------------------
Name                   string         "SmileOS 2.0"                   Name shown in the Start banner and About window.
GuiName                string         "SMILEOS_SHELL"                 ScreenGui name. Also used for automatic cleanup of the previous run.
ToggleKey              Enum.KeyCode   RightShift                      Key that shows/hides the shell.
Theme                  string         "Crimson 2.0"                   One of: Crimson 2.0, Cobalt 95, Amber BIOS, Terminal Green.
Tips                   table          default tips                    RichText strings for the Tip of the Day.
KeybindsText           string         "[RightShift] / Mobile Pill..."  Text on the Tip of the Day keybinds bar.
SFX                    boolean        true                            Click, hover, toggle, notify and error sounds.
Sounds                 table          default sounds                  Overrides sound IDs (keys: Click, Hover, Toggle, Notify, Error).
BackdropTransparency   number 0-1     0.84                            Desktop backdrop transparency.
Scanlines              boolean        true                            CRT scanline overlay.
Mascot                 boolean        true                            Reactive pixel mascot on the Start button and the pill.
BootSplash             boolean        false                           About 0.8 s BIOS splash, skippable by tap or key press.
TipDialog              boolean        true                            Opens the Tip of the Day on startup (BootSplash also opens it).
BuiltInApps            table          Terminal, TaskManager,          Desktop shortcuts. Pass only the ones you want.
                                      Display, Files
ShowMobilePill         boolean        false                           Forces the floating pill outside touch devices. On touch it always shows.
DisplayOrder           number         50                              DisplayOrder of the ScreenGui.
OnUnload               function       nil                             Called when the shell is destroyed.

Notes:
- Running again with the same GuiName destroys the previous shell automatically.
- On touch devices, the "SmileOS" pill at the top toggles the shell.


Shell Methods
-------------

shell:CreateWindow(cfg)                  -> Window
shell:AddShortcut(cfg)                   -- desktop shortcut; cfg: Name, Icon, OnOpen
shell:AddStartMenuItem(label, isDanger, callback)
shell:Notify(title, body, duration)      -- toast; duration in seconds (default 3.2)
shell:SetStatus(text)                    -- tray status text
shell:SetMascotMood(mood, duration)      -- idle | happy | cool | uhoh | busy
shell:OpenApp(name)                      -- Terminal | TaskManager | Display | Files | Tip | About
shell:OpenFileDialog(cfg)                -- cfg: Title, InitialDir, Extensions, Callback(path, contents)
shell:RegisterCommand(name, desc, fn)    -- SmileTerm command; fn(args, printLine)
shell:SetVisible(bool)
shell:Toggle()
shell:SetManualScale(number | nil)       -- nil returns to auto scale
shell:SetBackdropTransparency(alpha)
shell:SetScanlines(bool)
shell:Destroy()
shell:PlaySFX(name)
shell:GetTheme()

Useful fields: shell._FPS, shell._Windows, shell._FocusedWindow,
shell.ScreenGui, shell.Root.


Windows (shell:CreateWindow(cfg))
---------------------------------

Option       Default                                  Description
-----------  ---------------------------------------  ------------------------------------------------------------
Title        "SmileOS Window"                         Title bar text.
Subtitle     "TERMINAL"                               Small label under the logo in the rail.
Icon         "core"                                   Pixel icon name (see list below).
Size         Vector2(610, 420)                        Initial size, clamped to the screen.
MinSize      Vector2(400, 280)                        Minimum size.
HasRail      true                                     Shows the tab panel on the left.
Utility      false                                    Window without first-class rail/Start entry (used by dialogs and applets).
CloseAction  "Minimize" ("Close" for utility)         "Minimize", "Close" or "Destroy".
OnClose      nil                                      Called before the window closes.

Methods:

win:CreateTab({ Name = "Main", Icon = "core" })   -> Tab
win:SelectTab("Main")
win:Focus() / win:Minimize() / win:Restore() / win:Maximize() / win:Close()
win:SetTitle(text)
win:SetPill(text)                -- status text in the rail
win:Notify(title, body, duration)
win:Dialog({ Title, Text, Icon, Size, Buttons = { {Text, Primary, Callback} } })
win:Confirm({ Title, Text, ConfirmText, CancelText, OnConfirm, OnCancel })
win:Destroy()
win.Flags                        -- every control created with a Flag


Tab Elements
------------

Every element accepts Flag, which registers it in win.Flags[Flag]. Each
control has :Get() and :Set(value, silent). With silent = true the Callback
is not fired.

tab:AddSection("Title")

tab:AddLabel({ Text = "...", Console = true, Height = 54, RichText = true })
-- handle:Set(text), handle:Get()

tab:AddButton({ Name = "Run", Primary = true, Callback = fn })
-- handle:SetText(text)

tab:AddToggle({ Name = "Enable", Flag = "Enabled", Default = false, Callback = function(v) end })
-- handle:Set(v, silent), handle:Get()

tab:AddSlider({ Name = "Speed", Flag = "Speed", Min = 0, Max = 100, Default = 50,
                Decimals = 1, Suffix = " st", Callback = function(v) end })
-- handle:Set(v, silent), handle:Get()

tab:AddDropdown({ Name = "Mode", Flag = "Mode", Items = {"A","B"}, Default = 1,
                  Callback = function(item, index) end })
-- AddSelector is an alias.
-- handle:Set(itemOrIndex, silent), handle:Get() -> item, index
-- handle:SetItems(newList, default)

tab:AddKeybind({ Name = "Key", Flag = "Key", Default = Enum.KeyCode.E,
                 Callback = function(key) end, ChangedCallback = function(key) end })
-- handle:Set(EnumItemOrName, silent), handle:Get()

tab:AddTextbox({ Name = "Target", Flag = "Target", Default = "", Placeholder = "...",
                 ClearOnFocus = false, Callback = function(text, enterPressed) end })
-- handle:Set(text, silent), handle:Get()

Note on AddSlider: when Default is a number, the initial value is not rounded
to Decimals before the first render. Only values set through :Set are rounded.


Pixel Icons
-----------

smile_idle, smile_blink, smile_happy, smile_cool, smile_uhoh, smile_busy,
tip, core, physics, target, visual, settings, bolt, code, terminal, taskmgr,
display, folder, file, info, warning.

Unknown icon names fall back to "core". Stick to the names above.


Built-in SmileTerm Commands
---------------------------

help, ver / sysinfo, windows / ps, flags, get <flag>, set <flag> <value>,
open <app>, theme <name>, echo, notify <text>, hide, clear / cls, exit.

Up and down arrows navigate command history.


Cleanup and Execution Safety
----------------------------

- Boot destroys the previous shell with the same GuiName (stored in
  getgenv() or _G).
- shell:Destroy() disconnects all connections and calls OnUnload.
- Sounds and elements are created only inside their own ScreenGui. No
  localStorage or external folders are used. The only optional executor
  dependency is gethui, with a fallback to CoreGui.
- The OpenFileDialog file reader uses listfiles, readfile, isfolder and
  isfile when available. Without them, the dialog still accepts a typed path.


Changes From The Previous Documentation
---------------------------------------

- Added Boot mode and shell:CreateWindow.
- Corrected icon names. The old list included icons that do not exist.
- Documented AddSelector as an alias of AddDropdown.
- Documented Dialog, Confirm, OpenFileDialog, RegisterCommand and the mobile pill.
- Utility and CloseAction now match the actual code behavior.


License
-------

Free to use and modify in Roblox projects.
