--!strict
-- ShopPopup: opens and closes one kit window (shop, inventory, eggs...) with a scale pop,
-- wires its close button, and keeps only one window open at a time.
-- EXPERIMENTAL, pending live Roblox Studio testing.
--
-- Expected hierarchy:
--   ShopWindow (Frame, AnchorPoint 0.5,0.5, centred)
--     Fx (UIScale, optional)
--     Close (GuiButton, optional)
--
-- Usage (LocalScript):
--   local shop = ShopPopup.new(gui.ShopWindow)
--   shopButton.Activated:Connect(function() shop:Toggle() end)
--   shop:BindBuyButtons()
--   shop.ItemBuyRequested:Connect(function(itemId) ... end)

local TweenService = game:GetService("TweenService")

export type ShopPopup = {
	Window: GuiObject,
	ItemBuyRequested: RBXScriptSignal,
	Open: (self: ShopPopup) -> (),
	Close: (self: ShopPopup) -> (),
	Toggle: (self: ShopPopup) -> (),
	IsOpen: (self: ShopPopup) -> boolean,
	BindBuyButtons: (self: ShopPopup) -> (),
	Destroy: (self: ShopPopup) -> (),
}

local ShopPopup = {}
ShopPopup.__index = ShopPopup

local OPEN_INFO = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local CLOSE_INFO = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

-- The window that is currently open (only one at a time).
local currentOpen: any = nil

local function getOrCreateScale(window: GuiObject): UIScale
	local existing = window:FindFirstChild("Fx")
	if existing and existing:IsA("UIScale") then
		return existing
	end
	local scale = Instance.new("UIScale")
	scale.Name = "Fx"
	scale.Parent = window
	return scale
end

function ShopPopup.new(window: GuiObject, closeButton: GuiButton?): ShopPopup
	local buyEvent = Instance.new("BindableEvent")
	local self = setmetatable({
		Window = window,
		ItemBuyRequested = buyEvent.Event,
		_buyEvent = buyEvent,
		_scale = getOrCreateScale(window),
		_open = false,
		_tween = nil :: Tween?,
		_connections = {} :: { RBXScriptConnection },
	}, ShopPopup)

	window.Visible = false

	local close = closeButton or window:FindFirstChild("Close", true)
	if close and close:IsA("GuiButton") then
		table.insert(self._connections, close.Activated:Connect(function()
			self:Close()
		end))
	end

	return (self :: any) :: ShopPopup
end

function ShopPopup:_play(info: TweenInfo, target: number): Tween
	if self._tween then
		self._tween:Cancel()
	end
	local tween = TweenService:Create(self._scale, info, { Scale = target })
	self._tween = tween
	tween:Play()
	return tween
end

function ShopPopup:Open()
	if self._open then
		return
	end
	if currentOpen and currentOpen ~= self then
		currentOpen:Close()
	end
	currentOpen = self
	self._open = true
	self._scale.Scale = 0.8
	self.Window.Visible = true
	self:_play(OPEN_INFO, 1)
end

function ShopPopup:Close()
	if not self._open then
		return
	end
	self._open = false
	if currentOpen == self then
		currentOpen = nil
	end
	local tween = self:_play(CLOSE_INFO, 0.85)
	tween.Completed:Connect(function(state: Enum.PlaybackState)
		-- Only hide if nothing re-opened the window while it was closing.
		if state == Enum.PlaybackState.Completed and not self._open then
			self.Window.Visible = false
		end
	end)
end

function ShopPopup:Toggle()
	if self._open then
		self:Close()
	else
		self:Open()
	end
end

function ShopPopup:IsOpen(): boolean
	return self._open
end

-- Connects every GuiButton under the window that has an "ItemId" attribute.
-- The server must still validate the purchase; this only reports the click.
function ShopPopup:BindBuyButtons()
	for _, descendant in self.Window:GetDescendants() do
		if descendant:IsA("GuiButton") then
			local itemId = descendant:GetAttribute("ItemId")
			if itemId ~= nil then
				table.insert(self._connections, descendant.Activated:Connect(function()
					self._buyEvent:Fire(itemId)
				end))
			end
		end
	end
end

function ShopPopup:Destroy()
	for _, connection in self._connections do
		connection:Disconnect()
	end
	table.clear(self._connections)
	if currentOpen == self then
		currentOpen = nil
	end
	self._buyEvent:Destroy()
end

return ShopPopup
