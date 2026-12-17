--!strict
-- CurrencyCounter: drives one HUD currency pill (stat bar + icon + number + optional "+" button).
-- EXPERIMENTAL, pending live Roblox Studio testing.
--
-- Expected hierarchy (names can be changed in CurrencyCounter.new):
--   Counter (Frame or ImageLabel, the stat bar)
--     Amount (TextLabel)
--     Plus (ImageButton, optional)
--     Fx (UIScale, optional; created if missing)
--
-- Usage (LocalScript):
--   local counter = CurrencyCounter.new(hud.CoinsCounter)
--   counter:Set(leaderstats.Coins.Value)
--   counter.PlusActivated:Connect(function() shopPopup:Open() end)
--   leaderstats.Coins.Changed:Connect(function(v) counter:Set(v, true) end)

local TweenService = game:GetService("TweenService")

local FormatNumber = require(script.Parent:WaitForChild("FormatNumber"))

export type Options = {
	labelName: string?,
	plusName: string?,
	abbreviate: boolean?, -- true: "12.5K" (default), false: "12,500"
	countTime: number?, -- seconds for the count animation
}

export type CurrencyCounter = {
	Frame: GuiObject,
	PlusActivated: RBXScriptSignal,
	Set: (self: CurrencyCounter, value: number, animate: boolean?) -> (),
	Get: (self: CurrencyCounter) -> number,
	Destroy: (self: CurrencyCounter) -> (),
}

local CurrencyCounter = {}
CurrencyCounter.__index = CurrencyCounter

local function getOrCreateScale(parent: GuiObject): UIScale
	local existing = parent:FindFirstChild("Fx")
	if existing and existing:IsA("UIScale") then
		return existing
	end
	local scale = Instance.new("UIScale")
	scale.Name = "Fx"
	scale.Parent = parent
	return scale
end

function CurrencyCounter.new(frame: GuiObject, options: Options?): CurrencyCounter
	local opts: Options = options or {}
	local label = frame:WaitForChild(opts.labelName or "Amount")
	assert(label:IsA("TextLabel"), "CurrencyCounter: Amount must be a TextLabel")

	local plus = frame:FindFirstChild(opts.plusName or "Plus")
	local plusEvent = Instance.new("BindableEvent")

	local self = setmetatable({
		Frame = frame,
		PlusActivated = plusEvent.Event,
		_label = label :: TextLabel,
		_value = 0,
		_display = Instance.new("NumberValue"),
		_abbreviate = if opts.abbreviate == nil then true else opts.abbreviate,
		_countTime = opts.countTime or 0.35,
		_scale = getOrCreateScale(frame),
		_tween = nil :: Tween?,
		_connections = {} :: { RBXScriptConnection },
		_plusEvent = plusEvent,
	}, CurrencyCounter)

	self._display.Value = 0
	table.insert(
		self._connections,
		self._display.Changed:Connect(function(v: number)
			self:_render(v)
		end)
	)

	if plus and plus:IsA("GuiButton") then
		table.insert(
			self._connections,
			plus.Activated:Connect(function()
				plusEvent:Fire()
			end)
		)
	end

	self:_render(0)
	return (self :: any) :: CurrencyCounter
end

function CurrencyCounter:_render(value: number)
	self._label.Text = if self._abbreviate then FormatNumber.short(value) else FormatNumber.commas(value)
end

function CurrencyCounter:_pulse()
	local scale: UIScale = self._scale
	scale.Scale = 1
	local up = TweenService:Create(scale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.12 })
	up.Completed:Connect(function(state: Enum.PlaybackState)
		if state == Enum.PlaybackState.Completed then
			TweenService:Create(scale, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		end
	end)
	up:Play()
end

-- Sets the shown value. Pass animate = true to count from the old value to the new one.
function CurrencyCounter:Set(value: number, animate: boolean?)
	local previous = self._value
	self._value = value

	if self._tween then
		self._tween:Cancel()
		self._tween = nil
	end

	if animate and value ~= previous then
		local tween = TweenService:Create(
			self._display,
			TweenInfo.new(self._countTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Value = value }
		)
		self._tween = tween
		tween:Play()
		self:_pulse()
	else
		self._display.Value = value
	end
end

function CurrencyCounter:Get(): number
	return self._value
end

function CurrencyCounter:Destroy()
	for _, connection in self._connections do
		connection:Disconnect()
	end
	table.clear(self._connections)
	if self._tween then
		self._tween:Cancel()
	end
	self._display:Destroy()
	self._plusEvent:Destroy()
end

return CurrencyCounter
