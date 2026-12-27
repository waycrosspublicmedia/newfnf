function onCreate()
    makeLuaSprite('nword', 'empty', 0, 0)
    scaleObject('nword', 50.0, 50.0)
    makeGraphic('nword', 5000, 5000, '000000')
    --scrollFactor('nword', 1, 1)
    setProperty('nword.alpha', 0)
    screenCenter('nword')
    addLuaSprite('nword')
    setObjectOrder('nword', getObjectOrder('gfGroup')-1)
end

function onEvent(n,v1,v2)
    if n == 'black_stage' then
        if v1 == '1' then
            doTweenAlpha('nword', 'nword', 0.85, 0.65, 'sineInOut')
        elseif v1 == '2' then
            doTweenAlpha('nword', 'nword', 0, 0.85, 'sineInOut')
        end
    end
end