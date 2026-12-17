--!strict
-- ResponsiveScale: scales HUD groups and windows from a 1280x720 design size to the current screen.
-- EXPERIMENTAL, pending live Roblox Studio testing.
--
-- Usage (LocalScript):
--   ResponsiveScale.watch(hud.LeftColumn)
--   ResponsiveScale.watch(gui.ShopWindow)

local ResponsiveScale = {}

local DESIGN = Vector2.new(1280, 720)
local MIN_SCALE = 0.55
local MAX_SCALE = 1.3

function ResponsiveScale.get(): number
	local camera = workspace.CurrentCamera
	if not camera then
		return 1
	end
	local viewport = camera.ViewportSize
	return math.clamp(math.min(viewport.X / DESIGN.X, viewport.Y / DESIGN.Y), MIN_SCALE, MAX_SCALE)
end

-- Keeps a UIScale named "Responsive" on target updated. Returns a function that stops watching.
function ResponsiveScale.watch(target: GuiObject): () -> ()
	local existing = target:FindFirstChild("Responsive")
	local uiScale: UIScale
	if existing and existing:IsA("UIScale") then
		uiScale = existing
	else
		uiScale = Instance.new("UIScale")
		uiScale.Name = "Responsive"
		uiScale.Parent = target
	end

	local function update()
		uiScale.Scale = ResponsiveScale.get()
	end
	update()

	local connection: RBXScriptConnection? = nil
	local camera = workspace.CurrentCamera
	if camera then
		connection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(update)
	end

	return function()
		if connection then
			connection:Disconnect()
		end
	end
end

return ResponsiveScale
