--!strict
-- FormatNumber: short number labels for simulator counters (1234 -> "1.2K").
-- EXPERIMENTAL, pending live Roblox Studio testing.

local SUFFIXES = { "", "K", "M", "B", "T", "Qa", "Qi" }

local FormatNumber = {}

function FormatNumber.short(value: number): string
	local n = math.floor(math.abs(value))
	local sign = if value < 0 then "-" else ""
	if n < 1000 then
		return sign .. tostring(n)
	end

	local tier = math.min(math.floor(math.log10(n) / 3), #SUFFIXES - 1)
	local scaled = n / 10 ^ (tier * 3)
	local text: string
	if scaled < 10 then
		text = string.format("%.2f", math.floor(scaled * 100) / 100)
	elseif scaled < 100 then
		text = string.format("%.1f", math.floor(scaled * 10) / 10)
	else
		text = tostring(math.floor(scaled))
	end
	-- Drop trailing zeros: "1.20" -> "1.2", "5.0" -> "5"
	if string.find(text, ".", 1, true) then
		text = (string.gsub(text, "%.?0+$", ""))
	end
	return sign .. text .. SUFFIXES[tier + 1]
end

function FormatNumber.commas(value: number): string
	local text = tostring(math.floor(math.abs(value)))
	local formatted = text
	while true do
		local replaced: number
		formatted, replaced = string.gsub(formatted, "^(%d+)(%d%d%d)", "%1,%2")
		if replaced == 0 then
			break
		end
	end
	return (if value < 0 then "-" else "") .. formatted
end

return FormatNumber
