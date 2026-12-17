# Luau examples

**All files here are experimental, pending live Roblox Studio testing.** They compile with the open-source Luau compiler and pass a syntax check, but they have not been run in Roblox Studio. Play-test them in your game.

| File | What it does |
|---|---|
| `CurrencyCounter.luau` | HUD currency pill: short numbers (12.5K), count-up tween, pulse on change, optional "+" button event |
| `ShopPopup.luau` | Opens/closes a window with a scale pop, wires the Close button, keeps one window open at a time, reports buy clicks from buttons with an `ItemId` attribute |
| `ButtonPress.luau` | Hover / press / release scale feedback on a child `UIScale`, mouse and touch |
| `ResponsiveScale.luau` | Scales a HUD group or window from a 1280x720 design size to the viewport |
| `FormatNumber.luau` | `short` (1.2K, 3.4M) and `commas` (1,234,567) helpers |
| `KitImages.luau` | One table of uploaded `rbxassetid://` ids for the kit images |

Suggested place: a folder named `ClermontUI` inside `ReplicatedStorage` (Rojo) or `StarterPlayerScripts`, with one LocalScript that requires them.

```luau
-- LocalScript
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local UI = ReplicatedStorage:WaitForChild("ClermontUI")
local ButtonPress = require(UI.ButtonPress)
local CurrencyCounter = require(UI.CurrencyCounter)
local ShopPopup = require(UI.ShopPopup)
local ResponsiveScale = require(UI.ResponsiveScale)

local gui = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("SimulatorUI")

ButtonPress.bindAll(gui)
ResponsiveScale.watch(gui.HUD.LeftColumn)
ResponsiveScale.watch(gui.ShopWindow)

local shop = ShopPopup.new(gui.ShopWindow)
shop:BindBuyButtons()

local coins = CurrencyCounter.new(gui.HUD.LeftColumn.CoinsCounter)
coins.PlusActivated:Connect(function()
	shop:Open()
end)

local leaderstats = Players.LocalPlayer:WaitForChild("leaderstats")
local coinsValue = leaderstats:WaitForChild("Coins") :: IntValue
coins:Set(coinsValue.Value)
coinsValue.Changed:Connect(function(value)
	coins:Set(value, true)
end)
```

Purchases, rewards and saving must be checked on the server. These modules only handle the interface.
