function onCreate()

    yp = 120
    scale = 1.2

    setProperty('loopSong', true)

    makeLuaSprite('sky', 'backgrounds/erazor/sky-day', 0); addLuaSprite('sky')
    scaleObject('sky', 16, 16)
    setScrollFactor('sky', 0, 0)

    createInstance('clouds', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('clouds', 'backgrounds/erazor/clouds'); addInstance('clouds')
    setScrollFactor('clouds', 0, 0); setProperty('clouds.y', -100)
    scaleObject('clouds', scale, scale)
    setProperty('clouds.velocity.x', -10);

    makeLuaSprite('bg', 'backgrounds/erazor/bg-day', -100, yp + 50); addLuaSprite('bg')
    scaleObject('bg', scale, scale); setScrollFactor('bg', 0.3, 1); setProperty('bg.antialiasing', false)

    if not getDataFromSave('TH2L', 'reducedfx') then
        makeLuaSprite('trees', 'backgrounds/erazor/trees-day', 360, yp+370); addLuaSprite('trees')
        scaleObject('trees', scale, scale); setScrollFactor('trees', 0.5, 1); setProperty('trees.antialiasing', false)
    end

    makeLuaSprite('ground', 'backgrounds/erazor/ground-day', 10, yp); addLuaSprite('ground')
    scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)



    if not getDataFromSave('TH2L', 'reducedfx') then
        makeLuaSprite('light', 'backgrounds/erazor/light-day', 0, yp); addLuaSprite('light', true)
        scaleObject('light', scale*4, scale*4); setBlendMode('light', 'add'); setScrollFactor('light', 0, 1)
        setProperty('light.alpha', 0.4)
        doTweenAlpha('light1', 'light', 0.1, 15, 'expoIn')
    end

end

function onSongStart()
    playSound('ambient/birds', 0.06 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)
    setSoundPitch('Ambient', 0.9)

    setVar('orderLow', getObjectOrder('fighter'))
    setVar('orderHigh', getObjectOrder('enemy'))
end


function onTweenCompleted(tag)
    if tag == 'light1' then
        doTweenAlpha('light', 'light', .5, 15, 'expoOut')
    elseif tag == 'light' then
        doTweenAlpha('light1', 'light', .1, 15, 'expoIn')
    end
end

function onCreatePost() -- LIGHT SHADER

    if getDataFromSave('TH2L', 'reducedfx') then return end

    chars = {'fighter', 'singer', 'enemy', 'pet'}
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

            -- SPRITE SETTINGS
            setShaderFloat(chars[i], 'brightness', 0)
            setShaderFloat(chars[i], 'hue', -10)
            setShaderFloat(chars[i], 'contrast', 0)
            setShaderFloat(chars[i], 'saturation', 0)
            setShaderFloat(chars[i], 'lightOpacity', 0.7)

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
end

function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if getProperty(s..'.pixel') then return end
    if not luaSpriteExists(s) then return end

    -- red hurt anim
    if getProperty(s..'.animation.name') == 'hurt' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
        setShaderFloatArray(s, 'dropColor', {1, 20/255, 20/255}) return
    else
        setShaderFloatArray(s, 'dropColor', {255/255, 230/255, 190/255})
    end

    setShaderFloatArray(s, 'uFrameBounds', {
    getProperty(s..'.frame.uv.x'),
    getProperty(s..'.frame.uv.y'),
    getProperty(s..'.frame.uv.width'),
    getProperty(s..'.frame.uv.height')
    })
end