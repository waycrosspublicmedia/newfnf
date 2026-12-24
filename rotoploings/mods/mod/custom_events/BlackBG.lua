function onCreate()
    makeLuaSprite('blackbg', nil, getProperty('dad.x'),getProperty('dad.y'))
    makeGraphic('blackbg', screenWidth, screenWidth, '000001')
    setObjectOrder('blackbg', getObjectOrder('gfGroup') - 1)
    setScrollFactor('blackbg', 0, 0)
    scaleObject('blackbg', 5, 5, false)
    setProperty('blackbg.alpha', 0)
    addLuaSprite('blackbg', false)
end

function onEvent(name, v1, v2)
    if name == 'BlackBG' then
        for _, t in pairs({'ON', 'OFF'}) do
            cancelTween('bg'..t)
        end
        local ap = (v1 == 'on') and 0.45 or 0
        local dur = (v2 == '' and 4) or tonumber(v2)
        doTweenAlpha('bg'..v1, 'blackbg', ap, stepCrochet * 0.001 * dur)
    end
end