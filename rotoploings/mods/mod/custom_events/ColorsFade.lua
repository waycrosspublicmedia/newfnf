local colorsFadeColors = {
	black = '000000',
	white = 'FFFFFF',
	dark = '1a1a1a',
	gray = '808080',
	grey = '808080',
	lightgray = 'D3D3D3',
	lightgrey = 'D3D3D3',
	darkgray = 'A9A9A9',
	darkgrey = 'A9A9A9',
	red = 'FF0000',
	darkred = '8B0000',
	pink = 'FFC0CB',
	hotpink = 'FF69B4',
	orange = 'FFA500',
	darkorange = 'FF8C00',
	yellow = 'FFFF00',
	gold = 'FFD700',
	green = '008000',
	lime = '00FF00',
	darkgreen = '006400',
	teal = '008080',
	cyan = '00FFFF',
	blue = '0000FF',
	navy = '000080',
	lightblue = 'ADD8E6',
	skyblue = '87CEEB',
	purple = '800080',
	violet = 'EE82EE',
	magenta = 'FF00FF',
	indigo = '4B0082',
	brown = 'A52A2A',
	maroon = '800000',
	beige = 'F5F5DC',
	tan = 'D2B48C',
	olive = '808000',
	silver = 'C0C0C0',
	coral = 'FF7F50',
	salmon = 'FA8072',
	turquoise = '40E0D0',
	crimson = 'DC143C',
	indianred = 'CD5C5C',
	chocolate = 'D2691E',
	khaki = 'F0E68C',
	plum = 'DDA0DD',
	orchid = 'DA70D6',
	lavender = 'E6E6FA',
	mint = '98FF98',
	peach = 'FFE5B4',
	mustard = 'FFDB58',
	rust = 'B7410E',
	slate = '708090',
	charcoal = '36454F',
	ivory = 'FFFFF0',
	cream = 'FFFDD0'
}
local colorsFadeCreated = false

local function splitString(str, sep)
	local result = {}
	for match in (str..sep):gmatch('(.-)'..sep) do
		table.insert(result, match)
	end
	return result
end

local function ensureColorsFadeBG()
	if not colorsFadeCreated then
		makeLuaSprite('colorsFadeBG', nil, 0, 0)
		makeGraphic('colorsFadeBG', screenWidth, screenHeight, 'FFFFFF')
		addLuaSprite('colorsFadeBG', false)
		setObjectCamera('colorsFadeBG', 'camHUD')
		setProperty('colorsFadeBG.alpha', 0)
		colorsFadeCreated = true
	end
end

function onEvent(name, value1, value2)
	if name == 'ColorsFade' then
		local parts = splitString(value2, ',')
		local direction = string.lower(parts[1] or 'in')
		local duration = tonumber(parts[2]) or 0.5
		local colorName = string.lower(value1 or 'black')
		local colorHex = colorsFadeColors[colorName] or value1

		ensureColorsFadeBG()

		if direction == 'in' then
			setProperty('colorsFadeBG.color', colorHex)
			doTweenAlpha('colorsFadeFade', 'colorsFadeBG', 1, duration, 'quadOut')
		elseif direction == 'out' then
			doTweenAlpha('colorsFadeFade', 'colorsFadeBG', 0, duration, 'quadIn')
		end
	end
end