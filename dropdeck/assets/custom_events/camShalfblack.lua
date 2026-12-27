function onEvent(name, value1, value2)
    if name == 'camShalfblack' then
        doTweenAlpha('go', 'gaga', value2, value1)
    end
end

function onCreate()
    makeLuaSprite('gaga', '', -100, -100)
    makeGraphic('gaga', 1600, 1200, '000000')
    setObjectCamera('gaga', 'camHUD')
    doTweenAlpha('ga', 'gaga', 0, 0.01)
    addLuaSprite('gaga', true)
end

function onTweenCompleted(tag)
    if tag == 'go' then
        doTweenAlpha('ga', 'gaga', 0, 0.01)
    end
end