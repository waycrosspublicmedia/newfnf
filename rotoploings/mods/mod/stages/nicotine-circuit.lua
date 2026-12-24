function onCreate()
    makeLuaSprite('sky', 'game/backgrounds/nicotine-circuit/sky', -1196, -869)
    setScrollFactor('sky', 1, 1)
    scaleObject('sky', 0.6, 0.6)
    setProperty('sky.antialiasing', true)
    addLuaSprite('sky', false)

    makeLuaSprite('sun', 'game/backgrounds/nicotine-circuit/sun', -1196, -869)
    setBlendMode('sun', 'add')
    setScrollFactor('sun', 0.7, 0.7)
    scaleObject('sun', 0.6, 0.6)
    setProperty('sun.antialiasing', true)
    addLuaSprite('sun', false)

    makeLuaSprite('bg', 'game/backgrounds/nicotine-circuit/bg', -1196, -869)
    setScrollFactor('bg', 1, 1)
    scaleObject('bg', 0.6, 0.6)
    setProperty('bg.antialiasing', true)
    addLuaSprite('bg', false)

    makeLuaSprite('glowSun', 'game/backgrounds/nicotine-circuit/glowSun', -1196, -869)
    setBlendMode('glowSun', 'add')
    setScrollFactor('glowSun', 0.8, 0.8)
    scaleObject('glowSun', 0.6, 0.6)
    setProperty('glowSun.alpha', 0.3)
    setProperty('glowSun.antialiasing', true)
    addLuaSprite('glowSun', true)

    setProperty('gf.alpha', 0)
end

local necotineBgHidden = false

function onEvent(name, value1, value2)
    if name == 'Colored_Apple' then
        local duration = tonumber(value1) or 0.1

        if not necotineBgHidden then
            doTweenAlpha('necotineHideSky', 'sky', 0, duration)
            doTweenAlpha('necotineHideSun', 'sun', 0, duration)
            doTweenAlpha('necotineHideBg', 'bg', 0, duration)
            doTweenAlpha('necotineHideGlowSun', 'glowSun', 0, duration)
        else
            doTweenAlpha('necotineHideSky', 'sky', 1, duration)
            doTweenAlpha('necotineHideSun', 'sun', 1, duration)
            doTweenAlpha('necotineHideBg', 'bg', 1, duration)
            doTweenAlpha('necotineHideGlowSun', 'glowSun', 0.3, duration)
        end

        necotineBgHidden = not necotineBgHidden
    end
end