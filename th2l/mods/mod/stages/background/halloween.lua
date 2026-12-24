function onCreate()

    dir = 'backgrounds/halloween/'
    yp = 120
    scale = 1.2

    makeLuaSprite('sky', dir..'bg', 0); addLuaSprite('sky')
    setScrollFactor('sky', 0, 0)

    makeLuaSprite('trees', dir..'trees', -100, yp + 50); addLuaSprite('trees')
    scaleObject('trees', scale, scale); setScrollFactor('trees', 0.3, 1); setProperty('trees.antialiasing', false)

    makeLuaSprite('ground', dir..'ground', 10, yp); addLuaSprite('ground')
    scaleObject('ground', scale, scale); setProperty('ground.antialiasing', false); setScrollFactor('ground', 0.6, 1)

    velocities = {}
    for i = 1, 11 do
        local flipped = getRandomInt(0,1)
        makeLuaSprite(i..'ppl', dir..'people/'..i, 1600 - (2100*flipped), yp+250); addLuaSprite(i..'ppl')
        setProperty(i..'ppl.antialiasing', false); setScrollFactor(i..'ppl', 0.76, 1)

        table.insert(velocities, (-1 + (flipped*2)) * getRandomFloat(2,4) * 10)
        setProperty(i..'ppl.flipX', flipped == 1)

        runTimer('walk'..i, getRandomInt(1,240))
    end


    if not getDataFromSave('TH2L', 'reducedfx') then

        makeLuaSprite('lil', dir..'light', 10, yp); addLuaSprite('lil'); setProperty('lil.alpha', 0.5)
        scaleObject('lil', scale, scale); setBlendMode('lil', 'add'); setScrollFactor('lil', 0.7, 1)

        

        for p = 1, 26 do
            makeLuaSprite('bgp'..p, '', 0, 0);
            makeGraphic('bgp'..p, 7, 7, 'FF5500'); addLuaSprite('bgp'..p)
            setBlendMode('bgp'..p, 'add'); setProperty('bgp'..p..'.velocity.y', getRandomFloat(-15,-25))
            setProperty('bgp'..p..'.scale.x', 0)
        end


        makeLuaSprite('lil2', dir..'light', 10, yp); addLuaSprite('lil2', true); setProperty('lil2.alpha', 0.5)
        scaleObject('lil2', scale, scale); setBlendMode('lil2', 'add'); setScrollFactor('lil2', 0.7, 1)



        makeLuaSprite('_whitebg'); makeGraphic('_whitebg', 1280, 720); addLuaSprite('_whitebg'); setScrollFactor('_whitebg', 0, 0)


        createInstance('_backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
        loadGraphic('_backdrop', dir..'bd'); addLuaSprite('_backdrop')
        setProperty('_backdrop.alpha', .05); setProperty('_backdrop.antialiasing', false); setProperty('_backdrop.velocity.x', -100)

        setProperty('_whitebg.alpha', 0)
        setProperty('_backdrop.alpha', 0)



        makeLuaSprite('subtractFX', nil, -10, 10); addLuaSprite('subtractFX', true)
        makeGraphic('subtractFX', 1300, 800, 'FFFFFF'); setBlendMode('subtractFX', 'subtract')
        setProperty('subtractFX.color', 0x00AAAA); setScrollFactor('subtractFX', 0, 0); setProperty('subtractFX.alpha', .0)

        makeLuaSprite('_blackscreen', nil, -10, 10); addLuaSprite('_blackscreen', true)
        makeGraphic('_blackscreen', 1300, 800, '000000')
        setScrollFactor('_blackscreen', 0, 0); setProperty('_blackscreen.alpha', 0)

        addLuaScript('scripts/shaders/camBlur')
    end

end


function onTimerCompleted(t)
    if getVar('stopGame') then return end
    
    for i = 1, #velocities do
        if t == 'walk'..i then
            setProperty(i..'ppl.velocity.x', velocities[i])
            runTimer('walkAnim'..i, 0.2)
        end

        if t == 'walkAnim'..i then
            v = getProperty(i..'ppl.velocity.x')
            if v < 0 then v = -v end

            fv = v/100


            if getProperty(i..'ppl.y') == yp+250 then
                doTweenY(i..'ppl', i..'ppl', yp+255, fv, 'circIn')
            else
                doTweenY(i..'ppl', i..'ppl', yp+250, fv, 'circOut')
            end

            runTimer('walkAnim'..i, fv)
        end
    end
end


function onCreatePost()
    setProperty('dark_square.visible', false)

    if getDataFromSave('TH2L', 'reducedfx') then return end




    chars = {'fighter', 'enemy', 'pet'}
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
            setShaderFloat(chars[i], 'brightness', -50)
            setShaderFloat(chars[i], 'hue', -20)
            setShaderFloat(chars[i], 'contrast', 0)
            setShaderFloat(chars[i], 'saturation', -10)
            setShaderFloat(chars[i], 'lightOpacity', .8)

            -- Frame info
            updateFrameInfo(chars[i])
        end
    end
end

function onUpdatePost()
    if getDataFromSave('TH2L', 'reducedfx') then return end

    for i = 1, #velocities do
        setProperty(i..'ppl.angle', getRandomFloat(.1,-.1))
    end

    for i = 1, #chars do
        updateFrameInfo(chars[i])
    end

    for p = 1, 26 do
        if getProperty('bgp'..p..'.scale.x') == 0 then
            local t = getRandomFloat(4,10)
            callMethod('bgp'..p..'.scale.set', {1,1})
            setProperty('bgp'..p..'.alpha', 1)
            setProperty('bgp'..p..'.angle', -1)
            setProperty('bgp'..p..'.y', 930)
            setProperty('bgp'..p..'.x', getRandomFloat(0, 1700))

            startTween('bgp'..p, 'bgp'..p..'.scale', {x = 0, y = 0}, t, {ease = 'expoIn'})
            doTweenAngle('anbgp'..p, 'bgp'..p, 360*3, t)
            doTweenAlpha('abgp'..p, 'bgp'..p, 0, t-0.1, 'expoIn')
        end
    end
end















--- EFFECTS

function blackShapeFX(bool)

    if getDataFromSave('TH2L', 'reducedfx') then return end

    callOnLuas('flashFX')

    if bool then
        setProperty('_whitebg.alpha', 1)
        setProperty('_backdrop.alpha', .05)
        setProperty('lil2.alpha', .3)
    else
        setProperty('_whitebg.alpha', 0)
        setProperty('_backdrop.alpha', 0)
        setProperty('lil2.alpha', .5)
    end
end

-- EFFECTS CHART
local thBeat = 0
local typeBeat = 'none'
function onBeatHit()
    thBeat = thBeat + 1

    if loadedSongName == 'drained' then
        if curBeat == 180 or curBeat == 188 then
            triggerEvent('coolBop')

        elseif curBeat == 336 then
            thBeat = 0
            typeBeat = 'slow'
        elseif curBeat == 395 then
            thBeat = 0
            typeBeat = 'none'

        elseif curBeat == 454 then
            thBeat = 0
            typeBeat = 'slow'
        elseif curBeat == 461 then
            thBeat = 0
            typeBeat = 'none'

        elseif curBeat == 470 then
            thBeat = 0
            typeBeat = 'fast'
        elseif curBeat == 529 then
            thBeat = 0
            typeBeat = 'none'

        elseif curBeat == 532 then
            triggerEvent('coolBop')
        elseif curBeat == 534 then
            thBeat = 0
            typeBeat = 'third'
        elseif curBeat == 578 then
            thBeat = 0
            typeBeat = 'none'
        elseif curBeat == 582 then
            thBeat = 0
            typeBeat = 'third'
        elseif curBeat == 629 then
            thBeat = 0
            typeBeat = 'none'
        end
    end


    -- TYPE OF BEATS


    if typeBeat == 'slow' and thBeat % 4 == 0 then
        triggerEvent('coolBop')
    elseif typeBeat == 'fast' and thBeat % 1 == 0 then
        triggerEvent('coolBop')
    elseif typeBeat == 'third' and thBeat % 3 == 0 then
        triggerEvent('coolBop')
    end




    








    if getDataFromSave('TH2L', 'reducedfx') then return end

    if curBeat == 136 then
        blackShapeFX(true)
    elseif curBeat == 153 then
        blackShapeFX(false)
    elseif curBeat == 174 then
        blackShapeFX(true)
    elseif curBeat == 180 then
        blackShapeFX(false)

    elseif curBeat == 267 then
        setProperty('_blackscreen.alpha', 1)
    elseif curBeat == 268 then
        setProperty('_blackscreen.alpha', 0)


    elseif curBeat == 399 then
        blackShapeFX(true)
    elseif curBeat == 424 then
        blackShapeFX(false)

    elseif curBeat == 470 then
        doTweenAlpha('subtractFX', 'subtractFX', .3, 2, 'circOut')
        -- red thing

    elseif curBeat == 533 then
        setProperty('_whitebg.color', 0xFF4444)
        setProperty('_backdrop.color', 0xFF4444)
        blackShapeFX(true)
    elseif curBeat == 582 then
        blackShapeFX(false)

    elseif curBeat == 647 then
        setProperty('_whitebg.color', 0xFFFFFF)
        setProperty('_backdrop.color', 0xFFFFFF)
        blackShapeFX(true)

    elseif curBeat == 672 then
        doTweenAlpha('_blackscreen', '_blackscreen', 1, 4)
    end
end

function onStepHit()
    if getDataFromSave('TH2L', 'reducedfx') then return end

    if curStep == 1330 then
        setProperty('_blackscreen.alpha', 1)
    elseif curStep == 1332 then
        setProperty('_blackscreen.alpha', 0)
    elseif curStep == 1334 then
        setProperty('_blackscreen.alpha', 1)
    elseif curStep == 1336 then
        setProperty('_blackscreen.alpha', 0)
    elseif curStep == 1338 then
        setProperty('_blackscreen.alpha', 1)
    elseif curStep == 1344 then
        setProperty('_blackscreen.alpha', 0)

    elseif curStep == 2588 then
        setProperty('_blackscreen.alpha', 1)
    elseif curStep == 2592 then
        doTweenAlpha('_blackscreen', '_blackscreen', 0, 1, 'circOut')
    end
end










function updateFrameInfo(s)
    if getDataFromSave('TH2L', 'reducedfx') then return end
    if getProperty(s..'.pixel') then return end
    if not luaSpriteExists(s) then return end

    -- red hurt anim
    if getProperty('_backdrop.alpha') == 0 then
        setShaderFloat(s, 'brightness', -50)
        if getProperty(s..'.animation.name') == 'hurt' and getProperty(s..'.animation.curAnim.curFrame') == 0 then
            setShaderFloatArray(s, 'dropColor', {1, 20/255, 20/255}) return
        else
            setShaderFloatArray(s, 'dropColor', {255/255, 200/255, 100/255})
        end
    else
        setShaderFloatArray(s, 'dropColor', {0, 0, 0})
        setShaderFloat(s, 'brightness', -300)
    end
    
    setShaderFloatArray(s, 'uFrameBounds', {
        getProperty(s..'.frame.uv.x'),
        getProperty(s..'.frame.uv.y'),
        getProperty(s..'.frame.uv.width'),
        getProperty(s..'.frame.uv.height')
    })
end