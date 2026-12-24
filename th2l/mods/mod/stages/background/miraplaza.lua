function onCreate()

    dir = 'backgrounds/miraplaza/'
    yp = 100
    xp = 10
    scale = 1.2
    npc = 4

    createInstance('c', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('c', dir..'c'); addLuaSprite('c')
    setScrollFactor('c', 0, 1); setProperty('c.y', yp)
    scaleObject('c', scale*4, scale*4)
    setProperty('c.velocity.x', -10)

    makeLuaSprite('m', dir..'m', xp+50, yp + 40); addLuaSprite('m')
    scaleObject('m', scale*4, scale*4); setScrollFactor('m', 0.2, 1); setProperty('m.antialiasing', true)






    makeLuaSprite('b', dir..'b', xp, yp); addLuaSprite('b')
    scaleObject('b', scale, scale); setScrollFactor('b', 0.55, 1); setProperty('b.antialiasing', false)
    -- npc

    makeLuaSprite('npc0', dir..'/npc/0', xp+1080, yp+500); addLuaSprite('npc0')
    scaleObject('npc0', scale, scale); setProperty('npc0.antialiasing', false); setScrollFactor('npc0', .7, 1)

    for i = 1, npc do
        makeLuaSprite('npc'..i, dir..'/npc/'..(i+2), xp+getRandomInt(-300, 1500), yp+505); addLuaSprite('npc'..i)
        scaleObject('npc'..i, scale, scale); setProperty('npc'..i..'.antialiasing', false); setScrollFactor('npc'..i, .7, 1)
        setProperty('npc'..i..'.velocity.x', getRandomInt(10,50))

        if getRandomBool(50) then
            setProperty('npc'..i..'.flipX', true)
            setProperty('npc'..i..'.velocity.x', - getProperty('npc'..i..'.velocity.x'))
        end
    end

    ----

    makeLuaSprite('g', dir..'g', xp, yp); addLuaSprite('g')
    scaleObject('g', scale, scale); setProperty('g.antialiasing', false); setScrollFactor('g', .7, 1)


    if not getDataFromSave('TH2L', 'reducedfx') then
        for p = 1, 26 do
            makeLuaSprite('bgp'..p, '', 0, 0);
            makeGraphic('bgp'..p, 10, 10, 'FFFFFF'); addLuaSprite('bgp'..p, true)
            setProperty('bgp'..p..'.velocity.y', getRandomFloat(50,80))
            startTween('bgp'..p, 'bgp'..p..'.scale', {x = 0, y = 0}, getRandomFloat(0.1,5), {ease = 'expoIn'})
        end
    end

end

function onSongStart()
    setProperty('camHUD.alpha', 1)

    if difficultyName == 'COOP' then
        triggerEvent('cameraMode', '1')
    end
end

function onCreatePost()

    if getDataFromSave('TH2L', 'reducedfx') then return end


    makeLuaSprite('l', dir..'l', xp, yp); addLuaSprite('l', true)
    scaleObject('l', 1280, scale); setScrollFactor('l', 0, 1)



    chars = {'fighter', 'singer', 'pet', 'enemy', 'd_enemy'}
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
            setShaderFloat(chars[i], 'brightness', 10)
            setShaderFloat(chars[i], 'hue', -10)
            setShaderFloat(chars[i], 'contrast', -10)
            setShaderFloat(chars[i], 'saturation', -50)
            setShaderFloat(chars[i], 'lightOpacity', .8)

            -- Frame info
            updateFrameInfo(chars[i])
        end
    end
end

function npcRedir(i)
    setProperty('npc'..i..'.velocity.x', getRandomInt(10,50))
    if getRandomBool(50) then
        setProperty('npc'..i..'.velocity.x', - getProperty('npc'..i..'.velocity.x'))
    end

    setProperty('npc'..i..'.flipX', ( getProperty('npc'..i..'.velocity.x') < 0 ))


end

function onUpdatePost()

    for i = 1, npc do
        if getProperty('npc'..i..'.x') < -310 then
            setProperty('npc'..i..'.x', 1500)
            npcRedir(i)
        end
        if getProperty('npc'..i..'.x') > 1510 then
            setProperty('npc'..i..'.x', -300)
            npcRedir(i)
        end
    end


    if getDataFromSave('TH2L', 'reducedfx') then return end


    for i = 1, #chars do
        updateFrameInfo(chars[i])
    end

    for p = 1, 26 do
        if getProperty('bgp'..p..'.scale.x') == 0 then
            local t = getRandomFloat(7,10)
            callMethod('bgp'..p..'.scale.set', {1,1})
            setProperty('bgp'..p..'.alpha', 0.5)
            setProperty('bgp'..p..'.angle', -1)
            setProperty('bgp'..p..'.y', 250)
            setProperty('bgp'..p..'.x', getRandomFloat(0, 1700))

            startTween('bgp'..p, 'bgp'..p..'.scale', {x = 0, y = 0}, t, {ease = 'expoIn'})
            doTweenAngle('anbgp'..p, 'bgp'..p, 360*3, t)
            doTweenAlpha('abgp'..p, 'bgp'..p, 0, t-0.1, 'expoIn')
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
        setShaderFloatArray(s, 'dropColor', {255/255, 255/255, 255/255})
    end

    if not luaSpriteExists(s) then return end
    setShaderFloatArray(s, 'uFrameBounds', {
        getProperty(s..'.frame.uv.x'),
        getProperty(s..'.frame.uv.y'),
        getProperty(s..'.frame.uv.width'),
        getProperty(s..'.frame.uv.height')
    })
end