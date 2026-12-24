started = false

function onCreate()

    stages = {'city/','hospital/','purgatory/'}
    dir = 'backgrounds/arena/'
    xp = -60
    yp = -110
    scale = 1.2

    makeLuaSprite('_'); makeGraphic('_', 1300, 800, '000000'); addLuaSprite('_')
    setScrollFactor('_', 0, 0)

    createStage(1); createStage(2); createStage(3)

    editStage(2, false); editStage(3, false)

    if getDataFromSave('TH2L', 'reducedfx') then return end
    addLuaScript('scripts/shaders/camblur')
end

function createStage(a)
    stage = stages[a]

    makeLuaSprite(stage..'bg2', dir..stage..'bg2', xp, yp); addLuaSprite(stage..'bg2')
    setScrollFactor(stage..'bg2', 0.3, 0); scaleObject(stage..'bg2', scale, scale)

    makeLuaSprite(stage..'bg', dir..stage..'bg', xp, yp); addLuaSprite(stage..'bg'); setBlendMode(stage..'bg', 'add')
    setScrollFactor(stage..'bg', 0.3, 0); scaleObject(stage..'bg', scale, scale); setProperty(stage..'bg.alpha', 0)

    if not luaSpriteExists('dice') then
        for i = 1, 3 do
            makeDice('ultraDiceR'..i, 'dice');
            setProperty('ultraDiceR'..i..'.colorTransform.redOffset', 255)
        end

        makeDice('ultraDice', 'dice')
        makeDice('ultraDice_m', 'moon')
        makeDice('ultraDice_s', 'switch')
    end


    makeLuaSprite(stage..'lil', dir..stage..'light', xp, yp); addLuaSprite(stage..'lil', true)
    setScrollFactor(stage..'lil', 0.3, 0); screenCenter(stage..'lil'); scaleObject(stage..'lil', scale, scale)
    setBlendMode(stage..'lil', 'add')

    makeLuaSprite(stage..'clouds', dir..'clouds', xp, yp); addLuaSprite(stage..'clouds')
    setScrollFactor(stage..'clouds', 0.3, 0); screenCenter(stage..'clouds'); scaleObject(stage..'clouds', scale, scale)
    setBlendMode(stage..'clouds', 'add')

    if not getDataFromSave('TH2L', 'reducedfx') then
        createInstance(stage..'fog', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
        loadGraphic(stage..'fog', dir..'fog'); addLuaSprite(stage..'fog', true)
        setScrollFactor(stage..'fog', 0, 0); setProperty(stage..'fog.y', yp)
        scaleObject(stage..'fog', scale, scale); setBlendMode(stage..'fog', 'add')
        setProperty(stage..'fog.velocity.x', -160)
    end

end

function editStage(id, val)
    st = stages[id]
    setProperty(st..'bg2.visible', val)
    setProperty(st..'bg.visible', val)
    setProperty(st..'lil.visible', val)
    setProperty(st..'clouds.visible', val)
    setProperty(st..'fog.visible', val)
end

function onSongStart()
    if not started then

        started = true

        --if order == 'underwater' then
            --addLuaScript('scripts/shaders/heat')

            --rec('waterfx', -50, 900, 1400, 900); setProperty('waterfx.color', 0x2666FF)
            --setScrollFactor('waterfx', 0, 0); setBlendMode('waterfx', 'darken')

            --rec('waterfx2', -50, 900, 1400, 20);
            --setScrollFactor('waterfx2', 0, 0);

            --doTweenY('waterfx', 'waterfx', -50, 2, 'expoOut')
            --doTweenY('waterfx2', 'waterfx2', -50, 2, 'expoOut')
        --end






        if getVar('arenaWave') < 2 then
            playSound('ambient/arena', 0.3 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)
            setProperty('camHUD.alpha', 0)
        end

        for i = 1, #stages do
            st = stages[i]
            --setObjectOrder(st..'lil', getObjectOrder('fighter2')+2)
            --setObjectOrder(st..'fog', getObjectOrder('fighter2')+1)
        end

        

    end

    if getDataFromSave('TH2L', 'mobile') then
        setProperty('camHUD.alpha', 1)
    end
end


function switchStage()
    for i = 1, #stages do
        editStage(i, false)
    end

    editStage(getRandomInt(1,#stages), true)
end


function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end

    chars = {'fighter', 'fighter2', 'pet'}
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
            setShaderFloat(chars[i], 'hue', -10)
            setShaderFloat(chars[i], 'contrast', 0)
            setShaderFloat(chars[i], 'saturation', -60)
            setShaderFloat(chars[i], 'lightOpacity', .7)

            -- Frame info
            updateFrameInfo(chars[i])
        end
    end
end

function onUpdatePost()
    if getDataFromSave('TH2L', 'reducedfx') or getVar('stopArena') then return end

    for i = 1, #chars do
        if luaSpriteExists(chars[i]) then
            updateFrameInfo(chars[i])
        end
    end
end

function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if getProperty(s..'.pixel') then return end

    -- red hurt anim
    if getProperty(s..'.animation.name') == 'hurt' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
        setShaderFloatArray(s, 'dropColor', {1, 20/255, 20/255}) return
    else
        setShaderFloatArray(s, 'dropColor', {230/255, 230/255, 255/255})
    end

    setShaderFloatArray(s, 'uFrameBounds', {
    getProperty(s..'.frame.uv.x'),
    getProperty(s..'.frame.uv.y'),
    getProperty(s..'.frame.uv.width'),
    getProperty(s..'.frame.uv.height')
    })
end


function rec(tag, x, y, w, h)
    makeLuaSprite(tag, nil, x, y); addLuaSprite(tag, true); makeGraphic(tag, w, h, 'FFFFFF')
end

function makeDice(t, dir)
    makeLuaSprite(t, 'enemy/entities/dice/'..dir, 0, 0); addLuaSprite(t)
    setProperty(t..'.antialiasing', false); setProperty(t..'.visible', false)
end

