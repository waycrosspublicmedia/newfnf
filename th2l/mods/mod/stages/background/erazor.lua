function onCreate()

yp = 120
scale = 1.2

makeLuaSprite('sky', 'backgrounds/erazor/sky', 0); addLuaSprite('sky')
scaleObject('sky', scale*16, scale*16)
setScrollFactor('sky', 0, 0)

createInstance('clouds', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
loadGraphic('clouds', 'backgrounds/erazor/clouds-blurry'); addInstance('clouds')
setScrollFactor('clouds', 0.1, 0); setProperty('clouds.y', -100)
scaleObject('clouds', scale, scale)
setProperty('clouds.velocity.x', -10)
setProperty('clouds.color', 0xEAB683)
setProperty('clouds.alpha', 0.3)

makeLuaSprite('bg', 'backgrounds/erazor/bg', -100, yp + 50); addLuaSprite('bg')
setProperty('bg.antialiasing', true)
scaleObject('bg', scale, scale); setScrollFactor('bg', 0.2, 1)

if not getDataFromSave('TH2L', 'reducedfx') then
    makeLuaSprite('trees', 'backgrounds/erazor/trees', 360, yp+370); addLuaSprite('trees')
    setProperty('trees.antialiasing', true)
    scaleObject('trees', scale, scale); setScrollFactor('trees', 0.6, 1)

    makeLuaSprite('generator', 'backgrounds/erazor/generator', 70, yp); addLuaSprite('generator')
    scaleObject('generator', scale, 400); setScrollFactor('generator', 0.6, 1); setBlendMode('generator', 'add')
end

makeLuaSprite('ground', 'backgrounds/erazor/ground', 15, yp); addLuaSprite('ground')
scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.7, 1)

    if not getDataFromSave('TH2L', 'reducedfx') then
        makeLuaSprite('beatShad', 'backgrounds/shad', 0, yp + 220); 
        setScrollFactor('beatShad', 0, 0); scaleObject('beatShad', 63, 1)
        setProperty('beatShad.color', 0xFFC37B); setBlendMode('beatShad', 'add')
        addLuaSprite('beatShad')
    end

end


function onSongStart()

    if songName == 'GF ERAZOR' then
        setProperty('camHUD.alpha', 1)
    end

	if songName ~= 'BF ERAZOR' and songName ~= 'SINGER ERAZOR' then return end

    runTimer('camFollowthing', .02)
    makeLuaSprite('darkerazorcut'); setScrollFactor('darkerazorcut', 0, 0)
    makeGraphic('darkerazorcut', 1280, 720, '000000'); addLuaSprite('darkerazorcut', true)
    doTweenAlpha('dec', 'darkerazorcut', 0, 10)

	setProperty('camGame.zoom', 10); callOnLuas('thZoom', {1.1, 12, 'sineOut'})
	setProperty('camHUD.alpha', 0)
	runTimer('introend', 12)
end


function onTimerCompleted(tag)
    if tag == 'camFollowthing' then
        setProperty('camFollow.x', 200)
        doTweenX('camPos', 'camFollow', 800, 11, 'sineInOut')

        if songName == 'BF ERAZOR' then
            setProperty('camFollow.y', 200)
            doTweenY('camFollowY', 'camFollow', 600, 11, 'sineInOut')
        end
    end

	if tag == 'introend' then
		doTweenAlpha('camHUD', 'camHUD', 1, 1, 'expoOut')
	end
end


function onUpdate()
    if not getDataFromSave('TH2L', 'reducedfx') then
        setProperty('generator.alpha', getRandomFloat(0.7, 1))
    end
end


function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end

    makeLuaSprite('light', 'backgrounds/erazor/light', 0, yp); addLuaSprite('light', true)
    scaleObject('light', scale, scale); setBlendMode('light', 'add'); setScrollFactor('light', 0, 1)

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
            setShaderFloat(chars[i], 'brightness', -40)
            setShaderFloat(chars[i], 'hue', 0)
            setShaderFloat(chars[i], 'contrast', 25)
            setShaderFloat(chars[i], 'saturation', 0)
            setShaderFloat(chars[i], 'lightOpacity', 0.8)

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
        setShaderFloatArray(s, 'dropColor', {255/255, 200/255, 150/255})
    end

    setShaderFloatArray(s, 'uFrameBounds', {
    getProperty(s..'.frame.uv.x'),
    getProperty(s..'.frame.uv.y'),
    getProperty(s..'.frame.uv.width'),
    getProperty(s..'.frame.uv.height')
    })
end