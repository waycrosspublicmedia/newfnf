function onCreate()

    yp = 120
    scale = 1.2

    makeLuaSprite('sky', 'backgrounds/erazor/sky-male', 0, -50); addLuaSprite('sky')
    scaleObject('sky', 16, 16)
    setScrollFactor('sky', 0, 0)

    makeLuaSprite('bg', 'backgrounds/erazor/bg-male', -50, yp + 70); addLuaSprite('bg')
    setProperty('bg.antialiasing', true)
    scaleObject('bg', scale, scale); setScrollFactor('bg', 0.3, 1)

    if not getDataFromSave('TH2L', 'reducedfx') then
        makeLuaSprite('trees', 'backgrounds/erazor/trees-male', -50, yp); addLuaSprite('trees')
        setProperty('trees.antialiasing', true)
        scaleObject('trees', scale, scale); setScrollFactor('trees', 0.5, 1)

        makeLuaSprite('generator', 'backgrounds/erazor/generator-male', 60, yp); addLuaSprite('generator')
        scaleObject('generator', scale, 400); setScrollFactor('generator', 0.6, 1); setBlendMode('generator', 'add')
    end

    makeLuaSprite('ground', 'backgrounds/erazor/ground-male', 50, yp); addLuaSprite('ground')
    scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)

    if getDataFromSave('TH2L', 'reducedfx') then return end


    makeLuaSprite('beatShad', 'backgrounds/shad', 0, yp + 210); addLuaSprite('beatShad')
    setScrollFactor('beatShad', 0, 0); scaleObject('beatShad', 75, 1)
    setProperty('beatShad.color', 0xFF00FF)

    if not getDataFromSave('TH2L', 'mobile') then addLuaScript('scripts/shaders/rain') end


end

function onUpdate()
    if not getDataFromSave('TH2L', 'reducedfx') then
        setProperty('generator.alpha', getRandomFloat(0.7, 1))

        setProperty('camHUD.x', getRandomFloat(-1, 1))
        setProperty('camHUD.y', getRandomFloat(-1, 1))
        setProperty('camHUD.angle', getRandomFloat(-.1, .1))
    end
end

function onSongStart()

    if not getDataFromSave('TH2L', 'reducedfx') then
        playSound('ambient/rain', .4 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)
        setSoundPitch('Ambient', 0.86)
    end

    makeLuaSprite('introthing', '', -2, -2)
    makeGraphic('introthing', 1285, 725, 'FFFFFF')
    addLuaSprite('introthing', true); setBlendMode('introthing', 'subtract')
    setScrollFactor('introthing', 0, 0)

    setProperty('camHUD.alpha', 0)
    setProperty('camGame.zoom', 1.45)

    if loadedSongName == 'bf-overshadow' then 
        doTweenAlpha('introthing1', 'introthing', 0.6, 1.3, 'sineOut')
        callOnLuas('thZoom', {1.3,1.3,'sineOut'})
    end

    if loadedSongName == 'gf-overshadow' then
        callOnLuas('thZoom', {1.1,11,'sineIn'})

        setShaderFloat('_rainfx', 'iIntensity', .04)
        setShaderFloat('_rainfx', 'iTimescale', .1)

        setSoundVolume('Ambient', .1 * getDataFromSave('TH2L', 'sound'))
        doTweenAlpha('introthing2', 'introthing', 0.1, 11, 'sineOut')
        runTimer('hudappear', 3)
    end


    callOnLuas('instaFocus', {'p'})
end



function onTimerCompleted(tag)
    if tag == 'hudappear' then
        doTweenAlpha('camHUD', 'camHUD', 1, 3, 'sineOut')
    end

    if tag == 'accept' then
        setProperty('warn_accept.alpha', 1)
        doTweenAlpha('warn_accept', 'warn_accept', .7, 1, 'expoOut')
    end

    if tag == 'forceAccept' then
        playSound('ui/tic', getSave('sound'))
        startCountdown()
    end
end




function onTweenCompleted(tag)

    if tag == 'introthing1' then
        setShaderFloat('_rainfx', 'iIntensity', .2)
        setShaderFloat('_rainfx', 'iTimescale', .8)

        doTweenAlpha('introthing2', 'introthing', 0.1, .5, 'expoOut')
        doTweenAlpha('camHUD', 'camHUD', 1, .5, 'sineOut')
        doTweenZoom('camGame', 'camGame', 1.1, .5, 'expoOut')
    end

    if tag == 'camhud1' then
        doTweenY('camhud2', 'camHUD', 0, 0.1, 'circIn')
    end

    if tag == 'introthing2' then
        setSoundVolume('Ambient', .4 * getDataFromSave('TH2L', 'sound'))
        setShaderFloat('_rainfx', 'iIntensity', .2)
        setShaderFloat('_rainfx', 'iTimescale', .8)
    end
end



function onEvent(n, v1, v2)

    if n == 'coolBop' or n == 'camBop' then
        if not getDataFromSave('TH2L', 'reducedfx') then
            setProperty('bg.alpha', 1)
            doTweenAlpha('bga', 'bg', 0.7, 1, 'expoOut')
            setProperty('sky.color', 0xFFFFFF)
            doTweenColor('skyc', 'sky', '555555', 1, 'expoOut')
        end
    end
end



function onStepHit()
    if songName == 'GF OVERSHADOW' then
        if curStep == 768 then
            callOnLuas('vignetteFX', {1, 10})
            callOnLuas('thZoom', {1.6, 11, 'circIn'})
        elseif curStep == 892 then
            callOnLuas('vignetteFX', {0, 0.5})
            callOnLuas('thZoom', {1.1, 0.6, 'circOut'})
        end
    end

    if songName == 'BF OVERSHADOW' then
        if curStep == 1040 then
            callOnLuas('vignetteFX', {1, 20})
            callOnLuas('thZoom', {1.5, 21, 'sineOut'})
        elseif curStep == 1291 then
            callOnLuas('vignetteFX', {0, 0.5})
            callOnLuas('thZoom', {1.1, 0.5, 'backInOut'})
        end
    end
end



function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end


    makeLuaSprite('light', 'backgrounds/erazor/light-male', 0, yp); addLuaSprite('light', true)
    scaleObject('light', scale*2, scale*2); setBlendMode('light', 'add'); setScrollFactor('light', 0, 1)


    makeLuaSprite('effect', 'game_interface/colored_vignette');
    setScrollFactor('effect', 0, 0); screenCenter('effect'); callMethod('effect.scale.set', {4, 4})
    setProperty('effect.alpha', 0.6); setProperty('effect.color', 0x000000)

    createInstance('fog', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('fog', 'backgrounds/erazor/fog'); addLuaSprite('fog', true)
    setScrollFactor('fog', 0, 1); setProperty('fog.y', yp + 110)
    scaleObject('fog', scale * 2.22, scale * 2.22); setProperty('fog.color', 0xFF55FF)
    setProperty('fog.velocity.x', -300); setProperty('fog.alpha', .8)





    chars = {'fighter', 'singer', 'enemy', 'pet'}
    initLuaShader('Light_Shader')
    for i = 1, #chars do
        if luaSpriteExists(chars[i]) then
            setSpriteShader(chars[i], 'Light_Shader')

            -- PROPERTIES
            setShaderFloat(chars[i], 'thr', .1)
            setShaderFloat(chars[i], 'thr2', .1)
            setShaderFloat(chars[i], 'ang', math.rad(90))
            setShaderBool(chars[i], 'useMask', true)
            setShaderFloat(chars[i], 'dist', 13)

            -- ANTIALIASING
            setShaderFloat(chars[i], 'AA_STAGES', 0)
            setShaderFloat(chars[i], 'str', 0.9)

            -- SPRITE SETTINGS
            setShaderFloat(chars[i], 'brightness', -40)
            setShaderFloat(chars[i], 'hue', 20)
            setShaderFloat(chars[i], 'contrast', -25)
            setShaderFloat(chars[i], 'saturation', -10)
            setShaderFloat(chars[i], 'lightOpacity', .8)

            -- Frame info
            updateFrameInfo(chars[i])
        end
    end
end

function onUpdatePost()
    if getDataFromSave('TH2L', 'reducedfx') then return end
    for i = 1, #chars do
        updateFrameInfo(chars[i])
    end

    if luaSpriteExists('warn_title') then
        setProperty('warn_title.y', titlepos+(getRandomInt(-1,1)))
        setProperty('warn_title.x', getRandomInt(-1,1))
    end

    if luaTextExists('warn_accept') and getProperty('warn_accept.alpha') >= .69 then -- web port: it is a text
        if mouseClicked() or keyJustPressed('accept') then
            playSound('ui/tic', getSave('sound'))
            startCountdown()
            cancelTimer('forceAccept')
        end
    end
end

function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if getProperty(s..'.pixel') then return end
    if not luaSpriteExists(s) then return end

    -- red hurt anim
    if getProperty(s..'.animation.name') == 'hurt' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
        setShaderFloatArray(s, 'dropColor', {1, 20/255, 20/255}) return
    else
        setShaderFloatArray(s, 'dropColor', {255/255, 255/255, 255/255})
    end

    setShaderFloatArray(s, 'uFrameBounds', {
        getProperty(s..'.frame.uv.x'),
        getProperty(s..'.frame.uv.y'),
        getProperty(s..'.frame.uv.width'),
        getProperty(s..'.frame.uv.height')
    })
end






--------- WARNING
function onStartCountdown()
    if not getSave('overshadow_warn') and getSave('curOrder') ~= 'sing' then
        setVar('stopGame', true)
        makeWarn()
        return Function_Stop
    else
        setVar('stopGame', false)
        if luaSpriteExists('warn_rec') then
            doTweenAlpha('warn_rec', 'warn_rec', 0, 1)
            doTweenY('warn_bd', 'warn_bd', -getProperty('warn_bd.height'), 1, 'circIn')
            doTweenY('warn_bd2', 'warn_bd2', screenHeight, 1, 'circIn')
            doTweenAlpha('warn_title', 'warn_title', 0, 1)
            doTweenAlpha('warn_desc', 'warn_desc', 0, 1)
            doTweenAlpha('warn_accept', 'warn_accept', 0, 1)
        end

        runTimer('notefix', 1)
    end
end

function makeWarn()
    lang = csv('warn', getSave('language'))

    playSound('ui/arena_warn', .7*getSave('sound'))
    playSound('ui/solar_open', .7*getSave('sound'), 'thing')
    setSoundPitch('thing', .5)

    makeLuaSprite('warn_rec'); addLuaSprite('warn_rec')
    makeGraphic('warn_rec', screenWidth, screenHeight, '000000'); setObjectCamera('warn_rec', 'other')

    createInstance('warn_bd', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('warn_bd', 'game_interface/warnBackdrop'); addLuaSprite('warn_bd')
    setProperty('warn_bd.velocity.x', -100); setObjectCamera('warn_bd', 'other')
    scaleObject('warn_bd', 1.2, 1.2); setProperty('warn_bd.y', -2)
    setProperty('warn_bd.flipY', true)

    createInstance('warn_bd2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('warn_bd2', 'game_interface/warnBackdrop'); addLuaSprite('warn_bd2')
    setProperty('warn_bd2.velocity.x', 100); setObjectCamera('warn_bd2', 'other')
    scaleObject('warn_bd2', 1.2, 1.2); setProperty('warn_bd2.y', screenHeight+2-(getProperty('warn_bd2.height')))


    makeLuaText('warn_title', lang['title']..' ', screenWidth, 0, 142); addLuaText('warn_title')
    setObjectCamera('warn_title', 'other'); setTextSize('warn_title', 48); setTextFont('warn_title', 'rapid.otf')

    makeTypedText('warn_desc', 0, 260, 600, lang['overshadow'], 28)
    addLuaText('warn_desc'); setProperty('warn_desc.letterSpacing', 3)
    setObjectCamera('warn_desc', 'other'); setTextFont('warn_desc', 'audex.ttf')
    screenCenter('warn_desc', 'x')

    setTypedTextSound('warn_desc', 'ui/toc', .5*getSave('sound')) -- sets typing sound
    startTypedText('warn_desc', .02, 0, 'onDialogueComplete') -- starts typing animation

    setProperty('warn_title.y', getProperty('warn_desc.y')-70)
    titlepos = getProperty('warn_title.y')

    makeLuaText('warn_accept', '[ '..lang['accept']..' ]', screenWidth, 0, 500); addLuaText('warn_accept')
    setObjectCamera('warn_accept', 'other'); setTextSize('warn_accept', 30); setTextFont('warn_accept', 'audex.ttf')
    setProperty('warn_accept.alpha', 0.1)

    runTimer('accept',8)
    runTimer('forceAccept', 18)

    setSave('overshadow_warn', true)
end

function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end

function getValues(array)
  local i = 0
  return function() i = i + 1; return array[i] end
end

function csv(path, lang)
    local rawTextFile = stringSplit(getTextFromFile('dialogs/'..path..'.csv'), '\n')
    local t = {}

    local headers = ''
    local refs = ''
    local dialogText = ''
    local delimiter = ';' --Default delimiter

    if strContains(rawTextFile[1], 'sep=') then
        delimiter = stringTrim( stringSplit(rawTextFile[1], 'sep=')[2] )  
        table.remove(rawTextFile, 1) --remove delimiter from the table
    end

    headers = stringSplit(rawTextFile[1], delimiter)
    for i = 1, #headers do
        headers[i] = stringTrim(headers[i])
    end
    
    table.remove(rawTextFile, 1)
    
    for line in getValues(rawTextFile) do
        local curText = stringSplit(line, delimiter)
        refs = stringTrim(curText[1])

        for i = 1, #headers do
            if headers[i] == lang then
                dialogText = stringTrim(curText[i])
                if strContains(dialogText, "/n") then
                    dialogText = string.gsub(dialogText, "/n", '\n')
                end
                t[refs] = dialogText
            end
        end
    end

    return t
end




