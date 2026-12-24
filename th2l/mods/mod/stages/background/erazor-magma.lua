function onCreate()

yp = 120
scale = 1.2
name = 'magma'

makeLuaSprite('sky', 'backgrounds/erazor/sky-'..name, 0); addLuaSprite('sky')
setScrollFactor('sky', 0, 0); setProperty('sky.antialiasing', false)

createInstance('clouds', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('clouds', 'backgrounds/erazor/clouds'); addInstance('clouds')
setScrollFactor('clouds', 0, 0); setProperty('clouds.y', -100)
scaleObject('clouds', scale, scale)
setProperty('clouds.velocity.x', -60); setProperty('clouds.color', 0x291013)

makeLuaSprite('moon', 'backgrounds/erazor/moon-'..name, 0); addLuaSprite('moon')
setScrollFactor('moon', 0, 0); setProperty('moon.antialiasing', false)

makeLuaSprite('bg', 'backgrounds/erazor/bg-'..name, -100, yp + 50); addLuaSprite('bg')
scaleObject('bg', scale, scale); setScrollFactor('bg', 0.3, 1); setProperty('bg.antialiasing', false)

makeLuaSprite('ground', 'backgrounds/erazor/ground-'..name, 30, yp); addLuaSprite('ground')
scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)

if getDataFromSave('TH2L', 'reducedfx') then return end

makeLuaSprite('beatShad', 'backgrounds/shad', 0, yp + 190); addLuaSprite('beatShad')
setScrollFactor('beatShad', 0, 0); scaleObject('beatShad', 63, 1)
setProperty('beatShad.color', 0xFF0000); setProperty('beatShad.alpha', 0)

createInstance('fog', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('fog', 'backgrounds/erazor/fog-'..name); addLuaSprite('fog', true)
setScrollFactor('fog', 0, 1); setProperty('fog.y', yp + 110)
setProperty('fog.velocity.x', -300); setBlendMode('fog', 'add')

if not getDataFromSave('TH2L', 'mobile') then addLuaScript('scripts/shaders/heat') end

end

function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end


    makeLuaSprite('red'); addLuaSprite('red', true); setScrollFactor('red', 0, 0)
    makeGraphic('red', 1280, 720, 'FF3333'); setProperty('red.alpha', .2); setBlendMode('red', 'add')

    makeLuaSprite('redeffect'); addLuaSprite('redeffect', true); setScrollFactor('redeffect', 0, 0)
    makeGraphic('redeffect', 1280, 720, '99FFFF'); setProperty('redeffect.alpha', .2); setBlendMode('redeffect', 'subtract')




    chars = {'fighter', 'singer', 'pet'}
    initLuaShader('Light_Shader')
    for i = 1, #chars do
        if luaSpriteExists(chars[i]) then
            setSpriteShader(chars[i], 'Light_Shader')

            -- PROPERTIES
            setShaderFloat(chars[i], 'thr', 0.1)
            setShaderFloat(chars[i], 'thr2', 0.1)
            setShaderFloat(chars[i], 'ang', math.rad(90))
            setShaderBool(chars[i], 'useMask', true)
            setShaderFloat(chars[i], 'dist', 13)

            -- ANTIALIASING
            setShaderFloat(chars[i], 'AA_STAGES', 0)
            setShaderFloat(chars[i], 'str', 0.9)

            -- COLOR
            setShaderFloatArray(chars[i], 'dropColor', {255/255, 130/255, 130/255})

            -- SPRITE SETTINGS
            setShaderFloat(chars[i], 'brightness', -140)
            setShaderFloat(chars[i], 'hue', -40)
            setShaderFloat(chars[i], 'contrast', 0)
            setShaderFloat(chars[i], 'saturation', -70)
            setShaderFloat(chars[i], 'lightOpacity', .7)

            -- Frame info
            updateFrameInfo(chars[i])
        end
    end

    setProperty('camFollow.x', 20)
    setProperty('camFollow.y', 20)

end

function onBeatHit()
    if curBeat % 2 == 0 then
        setProperty('red.alpha', .3)
        doTweenAlpha('redmagmaalpha', 'red', .2, 1, 'expoOut')
    end

    setProperty('camHUD.zoom', 1.006)
    doTweenZoom('camHUDz', 'camHUD', 1, .3, 'backOut')
end

function onUpdatePost()
    if getDataFromSave('TH2L', 'reducedfx') then return end

    setProperty('camGame.angle', getRandomFloat(-.1,.1))

    for i = 1, #chars do
        updateFrameInfo(chars[i])
    end
end

function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if getProperty(s..'.pixel') then return end
    if not luaSpriteExists(s) then return end

    setShaderFloatArray(s, 'uFrameBounds', {
    getProperty(s..'.frame.uv.x'),
    getProperty(s..'.frame.uv.y'),
    getProperty(s..'.frame.uv.width'),
    getProperty(s..'.frame.uv.height')
    })
end


function onUpdate()
    if not getDataFromSave('TH2L', 'reducedfx') then

        setProperty('camHUD.x', getRandomFloat(-1, 1))
        setProperty('camHUD.y', getRandomFloat(-1, 1))
        setProperty('camHUD.angle', getRandomFloat(-.05, .05))
    end
end


function onSongStart()

    playSound('ambient/rain', .4 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)
    setSoundPitch('Ambient', .2)

    makeLuaSprite('introthing', '', -2, -2)
    makeGraphic('introthing', 1285, 725, '000000')
    addLuaSprite('introthing', true)
    setScrollFactor('introthing', 0, 0)

    setProperty('camHUD.alpha', 0)

    if loadedSongName == 'pyroclastic' then 
        doTweenAlpha('introthing1', 'introthing', 0, 12, 'sineOut')
    end

    setProperty('camGame.zoom', 10); callOnLuas('thZoom', {1.1, 12, 'sineOut'})
    setProperty('camHUD.alpha', 0)
    runTimer('camFollowthing', .02)
    runTimer('camHUDappear', 14)
end

function onTimerCompleted(tag)
    if tag == 'camFollowthing' then
        setProperty('camFollow.x', -800)
        doTweenX('camFollowX', 'camFollow', 800, 11, 'sineInOut')

        setProperty('camFollow.y', 300)
        doTweenY('camFollowY', 'camFollow', 600, 11, 'sineInOut')
    end

    if tag == 'camHUDappear' then
        doTweenAlpha('camHUD', 'camHUD', 1, 1)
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
