--!strict
-- KitImages: one place for the rbxassetid:// ids of the uploaded kit images.
-- EXPERIMENTAL, pending live Roblox Studio testing.
--
-- Roblox cannot load PNGs from disk. Upload each file (Studio > Window > Asset Manager > Import),
-- then replace the 0 with the id. Keys are the LITE file names without ".png".

local ids: { [string]: number } = {
	button_wide_green_normal = 0,
	button_wide_green_hover = 0,
	button_wide_green_pressed = 0,
	button_wide_blue_normal = 0,
	button_wide_blue_hover = 0,
	button_wide_blue_pressed = 0,
	button_square_green_normal = 0,
	close_square_normal = 0,
	close_square_hover = 0,
	close_square_pressed = 0,
	panel_blue = 0,
	header_title_shop = 0,
	slot_normal = 0,
	slot_selected = 0,
	statbar_blank = 0,
	statbar_coins = 0,
	toast_success = 0,
	coin = 0,
	gem = 0,
}

local KitImages = {}

KitImages.ids = ids

-- Returns "rbxassetid://<id>", or "" (and a warning) when the id is still 0.
function KitImages.get(name: string): string
	local id = ids[name]
	if type(id) ~= "number" or id == 0 then
		warn(("[KitImages] No asset id for '%s' yet"):format(name))
		return ""
	end
	return "rbxassetid://" .. tostring(id)
end

return KitImages
