local hudItems = {
	'healthBar',
	'healthBarBG',
	'iconP2',
	'timeBar',
	'timeBarBG',
	'timeTxt',
	'scoreTxt'
}

local displayPercent = 0.5

function onCreate()
	for _, obj in ipairs(hudItems) do
		setProperty(obj .. '.visible', false)
	end
end

function onCreatePost()

    local isDownscroll = (downscroll == true)

    makeLuaSprite('healthbarMask', 'game/hud/nicotine-circuit/healthbarMask', 0, 0)
    setProperty('healthbarMask.color', getColorFromHex('1b1e26'))
    setProperty('healthbarMask.alpha', 0.7)
    setObjectCamera('healthbarMask', 'hud')
    scaleObject('healthbarMask', 1.2, 1.2)
    setProperty('healthbarMask.flipY', isDownscroll)
    if isDownscroll then
        setProperty('healthbarMask.y', 0)
    else
        setProperty('healthbarMask.y', screenHeight - getProperty('healthbarMask.height'))
    end
    setProperty('healthbarMask.x', 210)
    addLuaSprite('healthbarMask', false)

    local bfColor = getProperty('boyfriend.healthColorArray[0]') * 65536
                  + getProperty('boyfriend.healthColorArray[1]') * 256
                  + getProperty('boyfriend.healthColorArray[2]')

    makeLuaSprite('healthbarMaskBF', 'game/hud/nicotine-circuit/healthbarMask', 0, 0)
    setScrollFactor('healthbarMaskBF', 0, 0)
    setObjectCamera('healthbarMaskBF', 'hud')
    scaleObject('healthbarMaskBF', 1.2, 1.2)
    setProperty('healthbarMaskBF.flipY', isDownscroll)
    if isDownscroll then
        setProperty('healthbarMaskBF.y', 0)
    else
        setProperty('healthbarMaskBF.y', screenHeight - getProperty('healthbarMaskBF.height'))
    end
    setProperty('healthbarMaskBF.x', 210)
    setProperty('healthbarMaskBF.color', bfColor)
    setProperty('healthbarMaskBF.alpha', 0.85)
    addLuaSprite('healthbarMaskBF', false)

    makeLuaSprite('darkHealthbar', 'game/hud/nicotine-circuit/darkHealthbar', 0, 0)
    setObjectCamera('darkHealthbar', 'hud')
    scaleObject('darkHealthbar', 1.1, 1.1)
    setProperty('darkHealthbar.flipY', isDownscroll)
    if isDownscroll then
        setProperty('darkHealthbar.y', 0)
    else
        setProperty('darkHealthbar.y', screenHeight - getProperty('darkHealthbar.height'))
    end
    addLuaSprite('darkHealthbar', false)

    makeLuaSprite('customHealthbar', 'game/hud/nicotine-circuit/healthbar', 0, 0)
    setObjectCamera('customHealthbar', 'hud')
    scaleObject('customHealthbar', 1.1, 1.1)
    setProperty('customHealthbar.flipY', isDownscroll)
    if isDownscroll then
        setProperty('customHealthbar.y', 0)
    else
        setProperty('customHealthbar.y', screenHeight - getProperty('customHealthbar.height'))
    end
    addLuaSprite('customHealthbar', false)

    makeLuaSprite('horn', 'game/hud/nicotine-circuit/horn', 0, 0)
    setObjectCamera('horn', 'hud')
    scaleObject('horn', 1.1, 1.1)
    setProperty('horn.flipY', isDownscroll)
    if isDownscroll then
        setProperty('horn.y', 0)
    else
        setProperty('horn.y', screenHeight - getProperty('horn.height'))
    end
    addLuaSprite('horn', false)

    runHaxeCode([[
        game.uiGroup.remove(game.iconP1, true);
        game.insert(game.members.indexOf(game.getLuaObject('customHealthbar')), game.iconP1);
        game.iconP1.cameras = [game.camHUD];
    ]])
end

function onUpdate(elapsed)
    local hp = getProperty('health')
    local target = math.max(0, math.min(1, hp / 2))
    displayPercent = displayPercent + (target - displayPercent) * (1 - math.exp(-elapsed * 8))

    runHaxeCode([[
        var maskBF = game.getLuaObject('healthbarMaskBF');
        if (maskBF != null) {
            maskBF.clipRect = new flixel.math.FlxRect(0, 0, maskBF.frameWidth * ]] .. displayPercent .. [[, maskBF.frameHeight);
            maskBF.clipRect = maskBF.clipRect;
        }
    ]])
end

local iconScaleX = 1.0
local iconScaleY = 4.0

function onBeatHit()
    setProperty('iconP1.scale.x', 1.2)
    setProperty('iconP1.scale.y', 2)
end

function onUpdatePost(elapsed)
    local curX = getProperty('iconP1.scale.x')
    local curY = getProperty('iconP1.scale.y')
    setProperty('iconP1.scale.x', curX + (iconScaleX - curX) * (1 - math.exp(-elapsed * 9)))
    setProperty('iconP1.scale.y', curY + (iconScaleY - curY) * (1 - math.exp(-elapsed * 9)))
    setProperty('iconP1.x', 43)
    if downscroll == true then
        setProperty('iconP1.y', 40)
    else
        setProperty('iconP1.y', 560)
    end
    setProperty('iconP1.alpha', 0.9)
    setProperty('iconP1.angle', 15)
    setProperty('iconP1.flipX', true)
end