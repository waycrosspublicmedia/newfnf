local panelPath = 'game/hud/nicotine-circuit/panels/'
local panelCreated = false
local panelVisible = false
local isTransitioning = false
local currentPanelImage = ''

local panelRestY = 0
local panelRestX = 0
local floatTime = 0
local floatBlend = 0

local function splitString(str, sep)
	local result = {}
	for match in (str..sep):gmatch('(.-)'..sep) do
		table.insert(result, match)
	end
	return result
end

local function randomTilt()
	local sign = (math.random(0, 1) == 0) and -1 or 1
	return sign * (1.5 + math.random() * 2)
end

local function settlePanel(tag, duration)
	isTransitioning = true
	floatTime = 0
	floatBlend = 0
	runTimer(tag, duration)
end

local function firstReveal(imageName, duration)
	makeLuaSprite('nicotinePanelBG', nil, 0, 0)
	makeGraphic('nicotinePanelBG', screenWidth, screenHeight, 'FFFFFF')
	addLuaSprite('nicotinePanelBG', true)
	setObjectCamera('nicotinePanelBG', 'camHUD')
	setProperty('nicotinePanelBG.alpha', 0)

	doTweenAlpha('nicotinePanelBGFadeIn', 'nicotinePanelBG', 1, duration * 0.7, 'quadOut')

	makeLuaSprite('nicotinePanelImg', panelPath..imageName, 0, 0)
	addLuaSprite('nicotinePanelImg', true)
	setProperty('nicotinePanelImg.antialiasing', true)
	setObjectCamera('nicotinePanelImg', 'camHUD')
	setGraphicSize('nicotinePanelImg', 0, screenHeight)
	screenCenter('nicotinePanelImg')
	setProperty('nicotinePanelImg.alpha', 0)

	setProperty('nicotinePanelImg.scale.x', 0.8)
	setProperty('nicotinePanelImg.scale.y', 0.8)

	local targetY = getProperty('nicotinePanelImg.y')
	panelRestY = targetY
	panelRestX = getProperty('nicotinePanelImg.x')

	doTweenAlpha('nicotinePanelImgFadeIn', 'nicotinePanelImg', 1, duration, 'quadOut')
	startTween('nicotinePanelImgScaleIn', 'nicotinePanelImg.scale', {x = 1, y = 1}, duration, {ease = 'quintOut'})

	panelCreated = true
	panelVisible = true
	currentPanelImage = imageName

	settlePanel('nicotinePanelSettle', duration)
end

local function showBG()
	setProperty('nicotinePanelBG.alpha', 1)
	setProperty('nicotinePanelBG.scale.x', 1.02)
	setProperty('nicotinePanelBG.scale.y', 1.02)
	startTween('nicotinePanelBGPunch', 'nicotinePanelBG.scale', {x = 1, y = 1}, 0.4, {ease = 'quadOut'})
end

local function hideBG(duration)
	doTweenAlpha('nicotinePanelBGFadeOut', 'nicotinePanelBG', 0, duration, 'quadIn')
end

local function slideInPanel(imageName, duration)
	removeLuaSprite('nicotinePanelImg', true)

	makeLuaSprite('nicotinePanelImg', panelPath..imageName, 0, 0)
	addLuaSprite('nicotinePanelImg', true)
	setProperty('nicotinePanelImg.antialiasing', true)
	setObjectCamera('nicotinePanelImg', 'camHUD')
	setGraphicSize('nicotinePanelImg', 0, screenHeight)
	screenCenter('nicotinePanelImg')
	setProperty('nicotinePanelImg.alpha', 1)

	local targetY = getProperty('nicotinePanelImg.y')
	panelRestY = targetY
	panelRestX = getProperty('nicotinePanelImg.x')

	setProperty('nicotinePanelImg.y', targetY + screenHeight * 0.35)
	setProperty('nicotinePanelImg.angle', randomTilt())
	setProperty('nicotinePanelImg.scale.x', 1.06)
	setProperty('nicotinePanelImg.scale.y', 1.06)

	doTweenY('nicotinePanelSlideY', 'nicotinePanelImg', targetY, duration, 'quintOut')
	doTweenAngle('nicotinePanelSlideA', 'nicotinePanelImg', 0, duration, 'quintOut')
	startTween('nicotinePanelSlideS', 'nicotinePanelImg.scale', {x = 1, y = 1}, duration, {ease = 'quintOut'})

	currentPanelImage = imageName
	panelVisible = true

	settlePanel('nicotinePanelSettle', duration)
end

local function slideOutPanel(duration)
	panelVisible = false
	isTransitioning = true

	local curY = getProperty('nicotinePanelImg.y')

	doTweenY('nicotinePanelOutY', 'nicotinePanelImg', curY - screenHeight * 1.15, duration, 'quintIn')
	doTweenAngle('nicotinePanelOutA', 'nicotinePanelImg', randomTilt(), duration, 'quintIn')
end

local function fullBlackOut(duration)
	panelVisible = false
	isTransitioning = true

	cancelTween('nicotinePanelBGFadeIn')
	cancelTween('nicotinePanelBGFadeOut')
	cancelTween('nicotinePanelBGToWhite')
	cancelTween('nicotinePanelBGToBlack')

	setProperty('nicotinePanelBG.color', '000000')
	setProperty('nicotinePanelBG.alpha', 1)
	setProperty('nicotinePanelImg.alpha', 0)

	settlePanel('nicotinePanelSettle', duration)
end

local function specialPanelFiveGrow(imageName, duration, targetScale)
	targetScale = targetScale or 0.55

	removeLuaSprite('nicotinePanelImg', true)

	makeLuaSprite('nicotinePanelImg', panelPath..imageName, 0, 0)
	addLuaSprite('nicotinePanelImg', true)
	setProperty('nicotinePanelImg.antialiasing', true)
	setObjectCamera('nicotinePanelImg', 'camHUD')
	setGraphicSize('nicotinePanelImg', 0, screenHeight)
	screenCenter('nicotinePanelImg')
	setProperty('nicotinePanelImg.alpha', 1)

	local targetY = getProperty('nicotinePanelImg.y')
	panelRestY = targetY
	panelRestX = getProperty('nicotinePanelImg.x')

	setProperty('nicotinePanelImg.alpha', 0)
	setProperty('nicotinePanelImg.scale.x', 0.05)
	setProperty('nicotinePanelImg.scale.y', 0.05)
	setProperty('nicotinePanelImg.angle', 0)

	setProperty('nicotinePanelBG.alpha', 1)
	setProperty('nicotinePanelBG.color', '000000')
	doTweenColor('nicotinePanelBGToWhite', 'nicotinePanelBG', 'FFFFFF', duration, 'linear')

	doTweenAlpha('nicotinePanelFiveFadeIn', 'nicotinePanelImg', 1, duration, 'linear')
	startTween('nicotinePanelFiveGrow', 'nicotinePanelImg.scale', {x = targetScale, y = targetScale}, duration, {ease = 'linear'})

	currentPanelImage = imageName
	panelVisible = true
	isTransitioning = true
end

local function specialPanelFiveBlackout(duration)
	cancelTween('nicotinePanelBGToWhite')
	cancelTween('nicotinePanelBGToBlack')
	cancelTween('nicotinePanelFiveFadeIn')
	cancelTween('nicotinePanelFiveGrow')
	setProperty('nicotinePanelImg.alpha', 0)
	doTweenColor('nicotinePanelBGToBlack', 'nicotinePanelBG', '000000', 0.01, 'linear')
end

local function specialPanelFiveReveal(duration)
	cancelTween('nicotinePanelBGToWhite')
	cancelTween('nicotinePanelBGToBlack')
	doTweenColor('nicotinePanelBGToWhite', 'nicotinePanelBG', 'FFFFFF', 0.01, 'linear')
	setProperty('nicotinePanelImg.alpha', 1)
	startTween('nicotinePanelFiveSnap', 'nicotinePanelImg.scale', {x = 1, y = 1}, duration, {ease = 'backOut'})

	settlePanel('nicotinePanelSettle', duration)
end

function onEvent(name, value1, value2)
	if name == 'Nicotine Panel' then
		local parts = splitString(value2, ',')
		local direction = string.lower(parts[1] or 'in')
		local duration = tonumber(parts[2]) or 0.7
		local mode = parts[3] and string.lower(parts[3]) or nil

		if direction == 'in' then
			if not panelCreated then
				firstReveal(value1, duration)
			elseif value1 == '5' and mode == 'grow' then
				specialPanelFiveGrow(value1, duration, tonumber(parts[4]))
			elseif value1 == '5' and mode == 'blackout' then
				specialPanelFiveBlackout(duration)
			elseif value1 == '5' and mode == 'reveal' then
				specialPanelFiveReveal(duration)
			else
				showBG()
				slideInPanel(value1, duration)
			end
		elseif direction == 'out' then
			if panelCreated then
				if mode == 'black' then
					fullBlackOut(duration)
				else
					slideOutPanel(duration)
					hideBG(duration)
				end
			end
		end
	end
end

function onTimerCompleted(tag)
	if tag == 'nicotinePanelSettle' then
		isTransitioning = false
	end
end

function onUpdate(elapsed)
	if panelVisible and not isTransitioning then
		floatTime = floatTime + elapsed

		if floatBlend < 1 then
			floatBlend = math.min(floatBlend + elapsed * 0.6, 1)
		end

		local floatOffsetY = math.sin(floatTime * 0.9) * 9 * floatBlend
		local floatOffsetX = math.cos(floatTime * 0.6) * 4 * floatBlend
		local floatAngle = math.sin(floatTime * 0.7) * 0.8 * floatBlend

		setProperty('nicotinePanelImg.y', panelRestY + floatOffsetY)
		setProperty('nicotinePanelImg.x', panelRestX + floatOffsetX)
		setProperty('nicotinePanelImg.angle', floatAngle)
	end
end