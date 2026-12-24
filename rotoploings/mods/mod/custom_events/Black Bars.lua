function onCreate()
    createInstance('SexCam','flixel.FlxCamera')
    callMethod('SexCam.copyFrom',{instanceArg('camHUD')})
    callMethodFromClass('flixel.FlxG','cameras.add',{instanceArg('SexCam'),false})
    callMethodFromClass('flixel.FlxG','cameras.remove',{instanceArg('camHUD'),false})
    callMethodFromClass('flixel.FlxG','cameras.add',{instanceArg('camHUD'),false})
    callMethodFromClass('flixel.FlxG','cameras.remove',{instanceArg('camOther'),false})
    callMethodFromClass('flixel.FlxG','cameras.add',{instanceArg('camOther'),false})
    setProperty('SexCam.bgColor',0x0)

    makeLuaSprite('topBar', nil, -100,-500)
    makeGraphic('topBar', 1480, 500, '000000')
    screenCenter('topBar','x')
    scaleObject('topBar',5,1,false)
    addLuaSprite('topBar')

    makeLuaSprite('botBar', nil, -100,720)
    makeGraphic('botBar', 1480, 500, '000000')
    screenCenter('botBar','x')
    scaleObject('botBar',5,1,false)
    addLuaSprite('botBar')
    
    if version >= '1.0.0' then
        setProperty('topBar.camera', instanceArg('SexCam'), false, true)
        setProperty('botBar.camera', instanceArg('SexCam'), false, true)
    else
        setObjectCamera('topBar', 'SexCam')
        setObjectCamera('botBar', 'SexCam')
    end
end

function onEvent(name, v1, v2)
    if name == 'Black Bars' then
        local dur = 4
        local ez = 'cubeOut'
        
        if v2 and v2 ~= '' then
            local p = stringSplit(v2, ',')
            dur = tonumber(p[1]) or 4
            ez = p[2] or 'cubeOut'
        end
        
        doTweenY('moveTopBar', 'topBar', -500 + v1, stepCrochet * 0.001 * dur, ez)
        doTweenY('moveBottomBar', 'botBar', 720 - v1, stepCrochet * 0.001 * dur, ez)
    end
end