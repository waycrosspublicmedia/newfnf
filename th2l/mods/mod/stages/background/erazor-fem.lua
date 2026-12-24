function onCreate()

yp = 120
scale = 1.2

makeLuaSprite('sky', 'backgrounds/erazor/sky-fem', 0); addLuaSprite('sky')
scaleObject('sky', 16, 16)
setScrollFactor('sky', 0, 0)

createInstance('clouds', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('clouds', 'backgrounds/erazor/clouds-blurry'); addInstance('clouds')
setScrollFactor('clouds', 0.1, 0); setProperty('clouds.y', -100)
scaleObject('clouds', scale, scale)
setProperty('clouds.velocity.x', -10)
setProperty('clouds.alpha', 0.3)

makeLuaSprite('bg', 'backgrounds/erazor/bg-fem', -100, yp + 50); addLuaSprite('bg')
setProperty('bg.antialiasing', true)
scaleObject('bg', scale, scale); setScrollFactor('bg', 0.3, 1)

if not getDataFromSave('TH2L', 'reducedfx') then
makeLuaSprite('trees', 'backgrounds/erazor/trees-fem', -50, yp); addLuaSprite('trees')
setProperty('trees.antialiasing', true)
scaleObject('trees', scale, scale); setScrollFactor('trees', 0.5, 1)

makeLuaSprite('generator', 'backgrounds/erazor/generator-fem', 70, yp); addLuaSprite('generator')
scaleObject('generator', scale, 400); setScrollFactor('generator', 0.6, 1); setBlendMode('generator', 'add')
end

makeLuaSprite('ground', 'backgrounds/erazor/ground-fem', 15, yp); addLuaSprite('ground')
scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)




if getDataFromSave('TH2L', 'reducedfx') then return end

makeLuaSprite('beatShad', 'backgrounds/shad', 0, yp + 210); 
setScrollFactor('beatShad', 0, 0); scaleObject('beatShad', 75, 1)
setProperty('beatShad.color', 0xFF0000)
addLuaSprite('beatShad')

makeLuaSprite('effect', 'game_interface/colored_vignette'); addLuaSprite('effect', true) 
setScrollFactor('effect', 0, 0); screenCenter('effect'); scaleObject('effect', 4, 4, false)
setProperty('effect.alpha', 0.6); setProperty('effect.color', 0x000000)

createInstance('fog', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('fog', 'backgrounds/erazor/fog')
setProperty('fog.y', 200);
scaleObject('fog', 2.9, 2.9)
setProperty('fog.velocity.x', -100); setProperty('fog.alpha', 0.6)
setBlendMode('fog', 'add'); 
addLuaSprite('fog', true)

end


function onSongStart()
    if not getDataFromSave('TH2L', 'reducedfx') then
        makeLuaSprite('subtractFX', nil, -30, -30); addLuaSprite('subtractFX', true)
        makeGraphic('subtractFX', 1400, 900, 'FFFFFF'); setBlendMode('subtractFX', 'subtract')
        setProperty('subtractFX.color', 0x1E2C2A); setScrollFactor('subtractFX', 0, 0)
    end

    if difficultyName == 'COOP' then
        callOnLuas('focus', {'b', 4, 'expoOut'})
    end

    playSound('ambient/wind', 0.4 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)
    setSoundPitch('Ambient', 0.86)

    -----
    setProperty('camHUD.alpha', 1)
end

function onUpdate()
    if not getDataFromSave('TH2L', 'reducedfx') then
        setProperty('generator.alpha', getRandomFloat(0.7, 1))
    end
end




function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end

    makeLuaSprite('light', 'backgrounds/erazor/light-fem', 0, yp); addLuaSprite('light', true)
    scaleObject('light', scale*2, scale*2); setBlendMode('light', 'add'); setScrollFactor('light', 0, 1)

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
            setShaderFloat(chars[i], 'hue', 0)
            setShaderFloat(chars[i], 'contrast', -25)
            setShaderFloat(chars[i], 'saturation', -70)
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
end

function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if not luaSpriteExists(s) then return end

    -- red hurt anim
    if getProperty(s..'.animation.name') == 'hurt' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
        setShaderFloatArray(s, 'dropColor', {1, 20/255, 20/255}) return
    elseif getProperty(s..'.animation.name') == 'block2' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
        setShaderFloatArray(s, 'dropColor', {1, 1, 1}) return
    else
        setShaderFloatArray(s, 'dropColor', {255/255, 180/255, 180/255})
    end

    if getProperty(s..'.pixel') then return end
    setShaderFloatArray(s, 'uFrameBounds', {
        getProperty(s..'.frame.uv.x'),
        getProperty(s..'.frame.uv.y'),
        getProperty(s..'.frame.uv.width'),
        getProperty(s..'.frame.uv.height')
    })
end