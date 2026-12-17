--!strict
-- ButtonPress: hover / press feedback for kit buttons, using a child UIScale so layout never shifts.
-- EXPERIMENTAL, pending live Roblox Studio testing.
--
-- Usage (LocalScript):
--   ButtonPress.bind(shopButton)
--   ButtonPress.bindAll(screenGui)           -- every GuiButton under screenGui
--   local unbind = ButtonPress.bind(button)  -- call unbind() to remove the effects

local TweenService = game:GetService("TweenService")

export type Options = {
	hoverScale: number?,
	pressScale: number?,
	hoverTime: number?,
	pressTime: number?,
}

local DEFAULTS = {
	hoverScale = 1.06,
	pressScale = 0.93,
	hoverTime = 0.1,
	pressTime = 0.06,
}

local ButtonPress = {}

local function getOrCreateScale(button: GuiObject): UIScale
	local existing = button:FindFirstChild("Fx")
	if existing and existing:IsA("UIScale") then
		return existing
	end
	local scale = Instance.new("UIScale")
	scale.Name = "Fx"
	scale.Parent = button
	return scale
end

-- Adds feedback to one button. Returns a function that disconnects it.
function ButtonPress.bind(button: GuiButton, options: Options?): () -> ()
	local opts: Options = options or {}
	local hoverScale = opts.hoverScale or DEFAULTS.hoverScale
	local pressScale = opts.pressScale or DEFAULTS.pressScale
	local hoverTime = opts.hoverTime or DEFAULTS.hoverTime
	local pressTime = opts.pressTime or DEFAULTS.pressTime

	button.AutoButtonColor = false
	local scale = getOrCreateScale(button)
	local hovering = false
	local connections: { RBXScriptConnection } = {}

	local function tweenTo(target: number, time: number, style: Enum.EasingStyle?)
		TweenService:Create(
			scale,
			TweenInfo.new(time, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Scale = target }
		):Play()
	end

	table.insert(connections, button.MouseEnter:Connect(function()
		hovering = true
		tweenTo(hoverScale, hoverTime)
	end))
	table.insert(connections, button.MouseLeave:Connect(function()
		hovering = false
		tweenTo(1, hoverTime + 0.02)
	end))
	table.insert(connections, button.MouseButton1Down:Connect(function()
		tweenTo(pressScale, pressTime)
	end))
	table.insert(connections, button.MouseButton1Up:Connect(function()
		tweenTo(if hovering then hoverScale else 1, hoverTime, Enum.EasingStyle.Back)
	end))
	-- Touch: the finger can lift outside the button, so also reset when the press ends.
	table.insert(connections, button.InputEnded:Connect(function(input: InputObject)
		if input.UserInputType == Enum.UserInputType.Touch then
			hovering = false
			tweenTo(1, hoverTime)
		end
	end))

	return function()
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
		scale.Scale = 1
	end
end

-- Binds every TextButton / ImageButton under root, and buttons added later.
function ButtonPress.bindAll(root: Instance, options: Options?): () -> ()
	local unbinders: { [GuiButton]: () -> () } = {}

	local function tryBind(instance: Instance)
		if (instance:IsA("TextButton") or instance:IsA("ImageButton")) and not unbinders[instance] then
			if instance:GetAttribute("NoFx") then
				return
			end
			unbinders[instance] = ButtonPress.bind(instance, options)
		end
	end

	for _, descendant in root:GetDescendants() do
		tryBind(descendant)
	end
	local added = root.DescendantAdded:Connect(tryBind)

	return function()
		added:Disconnect()
		for _, unbind in unbinders do
			unbind()
		end
		table.clear(unbinders)
	end
end

return ButtonPress
