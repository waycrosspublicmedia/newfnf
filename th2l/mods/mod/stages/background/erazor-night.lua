function onCreate()

yp = 120
scale = 1.2

makeLuaSprite('sky', 'backgrounds/erazor/sky-night', 0); addLuaSprite('sky')
setScrollFactor('sky', 0, 0)

if not getDataFromSave('TH2L', 'reducedfx') then
createInstance('clouds', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('clouds', 'backgrounds/erazor/clouds'); addInstance('clouds')
setScrollFactor('clouds', 0, 0); setProperty('clouds.y', -100)
scaleObject('clouds', scale, scale)
setProperty('clouds.velocity.x', -70); setProperty('clouds.alpha', 0.1)
end

makeLuaSprite('bg', 'backgrounds/erazor/bg-night', -100, yp + 50); addLuaSprite('bg')
scaleObject('bg', scale, scale); setScrollFactor('bg', 0.3, 1); setProperty('bg.antialiasing', false)

makeLuaSprite('ground', 'backgrounds/erazor/ground-night', 10, yp); addLuaSprite('ground')
scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)

makeLuaSprite('effect', 'game_interface/colored_vignette'); addLuaSprite('effect', true)
setScrollFactor('effect', 0, 0); screenCenter('effect'); callMethod('effect.scale.set', {4, 4})
setProperty('effect.alpha', 0.3); setProperty('effect.color', 0x000000)

makeLuaSprite('lil', 'backgrounds/erazor/lil'); addLuaSprite('lil', true)
setScrollFactor('lil', 0, 0); screenCenter('lil'); callMethod('lil.scale.set', {4, 4})
setProperty('lil.alpha', 0.1); setProperty('lil.color', 0xA8AAFF)
setBlendMode('lil', 'add')

end


function onStepHit()
    if curStep == 1664 and songName == 'PRACTICE' then
        callMethod('setSongTime', {0})
    end
end

function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end

    initLuaShader('Light_Shader')

    local chars = {
        enemy = {
            angle = 90,
            lightOpacity = 0.7,            thr = 0.1,
            useMask = true,
            thr2 = 0.1,
            dist = 13,
            brightness = -40,
            hue = -10,
            contrast = 0,
            saturation = -10
        },
        fighter = {
            angle = 90,
            lightOpacity = 0.7,            thr = 0.1,
            useMask = true,
            thr2 = 0.1,
            dist = 13,
            brightness = -40,
            hue = -10,
            contrast = 0,
            saturation = -10
        },
        fighter2 = {
            angle = 90,
            lightOpacity = 0.7,            thr = 0.1,
            useMask = true,
            thr2 = 0.1,
            dist = 13,
            brightness = -40,
            hue = -10,
            contrast = 0,
            saturation = -10
        },
        singer = {
            angle = 90,
            lightOpacity = 0.7,            thr = 0.1,
            useMask = true,
            thr2 = 0.1,
            dist = 13,
            brightness = -40,
            hue = -10,
            contrast = 0,
            saturation = -10
        },
        pet = {
            angle = 90,
            lightOpacity = 0.7,            thr = 0.1,
            useMask = true,
            thr2 = 0.1,
            dist = 9,
            brightness = -40,
            hue = -10,
            contrast = 0,
            saturation = -10
        },
    }

    for char, data in pairs(chars) do
        setSpriteShader(char, 'Light_Shader')

        -- Luz e máscara
        setShaderFloat(char, 'thr', data.thr)
        if data.thr2 then setShaderFloat(char, 'thr2', data.thr2) end
        setShaderFloat(char, 'ang', math.rad(data.angle))
        setShaderBool(char, 'useMask', data.useMask)
        setShaderFloat(char, 'dist', data.dist)

        -- Anti-alias e força do efeito
        setShaderFloat(char, 'AA_STAGES', 0)
        setShaderFloat(char, 'str', 0.9)

        -- color of the light
        setShaderFloatArray(char, 'dropColor', {230/255, 230/255, 255/255})

        -- Ajustes de cor personalizados
        setShaderFloat(char, 'brightness', data.brightness or 0)
        setShaderFloat(char, 'hue', data.hue or 0)
        setShaderFloat(char, 'contrast', data.contrast or 0)
        setShaderFloat(char, 'saturation', data.saturation or 0)
        setShaderFloat(char, 'lightOpacity', data.lightOpacity or 1)

        -- Frame info
        updateFrameInfo(char)
    end
end

function onUpdatePost()
    if getDataFromSave('TH2L', 'reducedfx') then return end

    for char in pairs({fighter=true, fighter2=true, singer=true, enemy=true, pet=true}) do
        updateFrameInfo(char)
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