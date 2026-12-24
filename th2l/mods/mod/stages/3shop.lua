menuid = 0
txtorder = 0
gs = 0.667
sel = 0

scroll = false

local items = {
    n = {'cookie', 'cake', 'ice', 'juice', 'chili', 'mint', 'energy', 'mic', 'poison', 'shield'},
    t = {2, 2, 2, 2, 5, 5, 5, 3, 3, 4},
    p = {5, 20, 32, 50, 40, 45, 40, 55, 20, 30},
}

local tnames = {'h', 's', 'd', 'o'}

local prefs = {
    m = getDataFromSave('TH2L', 'music'),
    s = getDataFromSave('TH2L', 'sound'),
    d = getDataFromSave('TH2L', 'dialog'),
    v = getDataFromSave('TH2L', 'voices-lang'),
    l = getDataFromSave('TH2L', 'language'),
}

-- music
function onSongStart()
    if getRandomBool(5) then
        playMusic('ost/actuallygoodshop', .65 * prefs.m, true)
    else
        playMusic('ost/shop', .65 * prefs.m, true)
    end
end

--
function onCreate()
    precacheMusic('ost/shop')
    setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', false)

    runTimer('scroll', 1)
    dialogTable = getSortedCSV('dialogs/shop.csv', prefs.l)

    setDataFromSave('TH2L', 'coins', math.floor(getDataFromSave('TH2L', 'coins')))
    if getDataFromSave('TH2L', 'coins') > 199 then setDataFromSave('TH2L', 'coins', 199) end

     ----     BACKGROUND
    createInstance('wood', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('wood', 'backdrop2'); setObjectCamera('wood', 'other'); addLuaSprite('wood')

    makeSprite('bg', 'game_interface/shop/bg', 0, 50)
    makeSprite('bg2', 'game_interface/shop/bg', 0, 50); setBlendMode('bg2', 'add')
    runTimer('bg2', 1, 0)

    ------------- mia
    makeAnimatedLuaSprite('mia', 'mia', -500, 26); addLuaSprite('mia')
    addAnimationByPrefix('mia', 'idle', 'idle', 9)
    addAnimationByPrefix('mia', 'anim', 'anim', 7)
    addAnimationByPrefix('mia', 'shut', 'shut', 6)
    setObjectCamera('mia', 'other'); setProperty('mia.antialiasing', false) 

    doTweenX('mia', 'mia', 30, 2, 'expoOut')

    makeLuaSprite('_m', nil, 170, 100); setObjectCamera('_m', 'other'); makeGraphic('_m', 400, 400)

    ----    TOP

    makeSprite('coin', 'game_interface/coins', 1110, 13 - 60)
    makeText('coint', getDataFromSave('TH2L', 'coins'), 0, 1177, 29 - 60, 24)
    setTextFont('coint', 'righteous.ttf')

    doTweenY('coin', 'coin', 13, 2, 'expoOut')
    doTweenY('coint', 'coint', 29, 2, 'expoOut')

    makeSprite('back', 'game_interface/exit', 24, 22 - 60)
    makeSprite('iback', 'game_interface/back', 24, 22 - 60)

    doTweenY('back', 'back', 22, 2, 'expoOut')
    doTweenY('iback', 'iback', 22.2, 2, 'expoOut')

    ----    ITEMS

    makeSprite('sel', 'game_interface/shop/select', 97, 592 + 200); setProperty('sel.visible', false)
    doTweenY('ysel', 'sel', 592, 2, 'expoOut')
    doTweenColor('sel', 'sel', 'FFE490', 1, 'expoOut')

    for i = 0, #items.n - 1 do
        makeSprite('islot'..i, 'game_interface/shop/slotb', 101 + (i * 111), 596 + 70)

        makeAnim('item'..i, 'item', 109 + (i * 111), 607 + 70); scaleObject('item'..i, 1,1)
        addAnimationByPrefix('item'..i, 'a', items.n[i+1]); setProperty('item'..i..'.antialiasing', false)
        updateHitbox('item'..i)

        makeText('tslot'..i, items.p[i+1]..'$', 95, 103 + (i * 111), 676 + 70, 20)
        setTextFont('tslot'..i, 'stalinist.ttf'); setTextBorder('tslot'..i, 3, '1C0B0B')

        runTimer('item'..i, 0.07*i)
    end

    ----    DESC

    local x = 845

    makeSprite('square', 'game_interface/shop/desc', x + 200, 110)
    doTweenX('square', 'square', x, 2, 'expoOut'); updateHitbox('square')

    makeAnim('sitem', 'item', (x + 31) + 200, 180); scaleObject('sitem', 1,1)
    for i = 1, #items.n do addAnimationByPrefix('sitem', items.n[i], items.n[i]) end
    setProperty('sitem.antialiasing', false); updateHitbox('sitem')
    doTweenX('sitemx', 'sitem', x + 31, 2, 'expoOut'); setProperty('sitem.color', 0x000000)

    makeAnim('item', 'item', (x + 31) + 200, 176); scaleObject('item', 1,1)
    for i = 1, #items.n do addAnimationByPrefix('item', items.n[i], items.n[i]) end
    setProperty('item.antialiasing', false); updateHitbox('item')
    doTweenX('item', 'item', x + 31, 2, 'expoOut')

    makeText('iname', '???', 0, (x + 109) + 200, 200, 24); setProperty('iname.letterSpacing', 1)
    doTweenX('iname', 'iname', x + 109, 2, 'expoOut')

    makeText('idesc', dialogTable['desc'], 0, (x + 52) + 200, 250, 14); setProperty('idesc.alpha', .5)
    doTweenX('idesc', 'idesc', x + 52, 2, 'expoOut')

    makeType('idesct', '...', 255, (x + 52) + 200, 269, 18); setTextAlignment('idesct', 'left')
    setTypedTextSound('dialogue', 'pixelText', 0.6)
    doTweenX('idesct', 'idesct', x + 52, 2, 'expoOut')

    makeText('itype', dialogTable['type'], 0, (x + 52) + 200, 355, 14); setProperty('itype.alpha', .5)
    doTweenX('itype', 'itype', x + 52, 2, 'expoOut')

    local t = {'n', 'h', 'o', 'd', 's'}
    for i = 1, #t do
        makeSprite('t'..i, 'game_interface/shop/i'..t[i], (x + 50) + 200, 384)
        doTweenX('t'..i, 't'..i, (x + 50), 2, 'expoOut'); updateHitbox('t'..i)
        if i ~= 1 then setProperty('t'..i..'.visible', false) end
    end


    makeText('itypet', '???', 0, (x + 92) + 200, 391, 16)
    doTweenX('itypet', 'itypet', (x + 92), 2, 'expoOut')

    -- buy

    makeText('iprice', dialogTable['price'], 0, (x + 180) + 200, 355, 14); setProperty('iprice.alpha', .5)
    doTweenX('iprice', 'iprice', x + 180, 2, 'expoOut')

    makeSprite('buy', 'game_interface/shop/buy', (x + 178) + 200, 377); setProperty('buy.color', 0x606060)
    doTweenX('buy', 'buy', (x + 178), 2, 'expoOut'); updateHitbox('buy')

    makeText('ibuy', '???', 63, (x + 228) + 200, 387, 24); setProperty('ibuy.color', 0x606060)
    doTweenX('ibuy', 'ibuy', (x + 228), 2, 'expoOut')



    -- slots

    makeLuaSprite('_s'); setObjectCamera('_s', 'other'); addLuaSprite('_s')
    makeGraphic('_s', 1280, 720, '000000'); setProperty('_s.alpha', 0)

    for i = 1, 4 do
        makeSprite('slot'..i, 'game_interface/shop/slot', 20 + (75 * (1-(i % 2))), 420)

        makeAnim('uitem'..i, 'item', 18 + (75 * (1-(i % 2))), 417); addAnimationByPrefix('uitem'..i, 'empty', 'empty')
        for j = 1, #items.n do addAnimationByPrefix('uitem'..i, items.n[j], items.n[j]) end
        setProperty('uitem'..i..'.antialiasing', false); playAnim('uitem'..i, getDataFromSave('TH2L', 'slot'..i), true)

        scaleObject('uitem'..i, .9, .9, true); scaleObject('uitem'..i, 1, 1, false)
    end

    setProperty('uitem3.y', 492); setProperty('uitem4.y', 492)
    setProperty('slot3.y', 495); setProperty('slot4.y', 495)
    setProperty('testslot3.y', 492); setProperty('testslot4.y', 492)


    makeText('tsinger', dialogTable['fighter'], 140, 20, 467, 16); setTextBorder('tsinger', 2.5, '181821')
    makeText('tfighter', dialogTable['singer'], 140, 20, 467+75, 16); setTextBorder('tfighter', 2.5, '181821')


    makeSprite('cancel', 'game_interface/buttom', 180, 460)
    makeSprite('icancel', 'game_interface/x', 180, 460)

    scaleObject('cancel', 0, 0, false); scaleObject('icancel', 0, 0, false)


    --


    playDialogue('welcome')


    makeSprite('light', 'game_interface/shop/light', -10, 30); setBlendMode('light', 'add')

    makeSprite('title', 'game_interface/shop/title', 0, -100)
    screenCenter('title', 'x'); doTweenY('title', 'title', 20, 2, 'expoOut')




end




function onCreatePost()

    makeLuaSprite('_'); setObjectCamera('_', 'other'); addLuaSprite('_', true)
    makeGraphic('_', 1280, 720, '000000'); setProperty('_.alpha', 0)

    makeSprite('circle', 'circle', -20, 380); scaleObject('circle', 2.7, 2.7); setProperty('circle.alpha', 0)
    setBlendMode('circle', 'add')

    makeAnim('handitem', 'item', 0, 0); addAnimationByPrefix('handitem', 'empty', 'empty')
    for i = 1, #items.n do addAnimationByPrefix('handitem', items.n[i], items.n[i]) end
    setProperty('handitem.antialiasing', false); playAnim('handitem', 'empty', true)


    if not getDataFromSave('TH2L', 'mobile') then
        makeSprite('cursor', 'game_interface/cursor_g', -20, -20)
    else
        makeAnimatedLuaSprite('touchpress', 'press', -500, 26); addLuaSprite('touchpress')
        addAnimationByPrefix('touchpress', 'anim', 'anim', 16, false)
        setObjectCamera('touchpress', 'other')
        scaleObject('touchpress', .75, .75, true); setBlendMode('touchpress', 'add')
    end
    



    -- SHADER CUZ IM EXTREMEDLY LAZY !!!!!!!!!
    if getDataFromSave('TH2L', 'reducedfx') then return end

    initLuaShader('Light_Shader')

    setSpriteShader('mia', 'Light_Shader')
        -- Luz e máscara
    setShaderFloat('mia', 'thr', .1)
    setShaderFloat('mia', 'ang', math.rad(60))
    setShaderBool('mia', 'useMask', false)
    setShaderFloat('mia', 'dist', 10)
    -- Anti-alias e força do efeito
    setShaderFloat('mia', 'AA_STAGES', 0)
    setShaderFloat('mia', 'str', 1)
    -- color of the light
    setShaderFloatArray('mia', 'dropColor', {255/255, 234/255, 152/255})
    -- Ajustes de cor personalizados
    setShaderFloat('mia', 'brightness', 0)
    setShaderFloat('mia', 'hue', -10)
    setShaderFloat('mia', 'contrast', 0)
    setShaderFloat('mia', 'saturation', 0)
    setShaderFloat('mia', 'lightOpacity', .6)

    maxRotation = 25
    rotationSpeed = 8

    doTweenAngle('anghanditem', 'handitem', getMouseX('other') - (getProperty('handitem.x')+36), .5, 'expoOut')
end



function onUpdate(elapsed)
    if not getDataFromSave('TH2L', 'mobile') then
        doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
        setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

        if mouseClicked() then
            sel = 0; setProperty('cursor.alpha', 1)
        end

    else

        if mouseClicked() then
            sel = 0
            setProperty('touchpress.x', getMouseX('other')-42); setProperty('touchpress.y', getMouseY('other')-40)
            playAnim('touchpress', 'anim', true)
        end
    end

    if menuid == 0 then
        if sel == 0 and (keyJustPressed('ui_right') or keyJustPressed('ui_down') or keyJustPressed('ui_up')) then
            sel = 1
        elseif sel == 1 and keyJustPressed('ui_down') then
            sel = 2
        elseif sel == 12 and keyJustPressed('ui_down') then
            sel = 2
        elseif sel < 11 and keyJustPressed('ui_right') then
            sel = sel + 1
        elseif sel > 2 and sel < 12 and keyJustPressed('ui_left') then
            sel = sel - 1
        elseif sel > 1 and sel < 12 and keyJustPressed('ui_up') then
            sel = 12
        elseif sel == 12 and keyJustPressed('ui_up') then
            sel = 1
        end

    elseif menuid == 1 then
        if sel == 0 and (keyJustPressed('ui_right') or keyJustPressed('ui_down') or keyJustPressed('ui_up')) then
            sel = 1
        elseif (sel == 1 or sel == 3) and keyJustPressed('ui_right') then
            sel = sel + 1
        elseif (sel == 2 or sel == 4) and keyJustPressed('ui_left') then
            sel = sel - 1
        elseif (sel == 2 or sel == 4) and keyJustPressed('ui_right') then
            sel = 5
        elseif (sel == 1 or sel == 2) and keyJustPressed('ui_down') then
            sel = sel + 2
        elseif (sel == 3 or sel == 4) and sel ~= 5 and keyJustPressed('ui_up') then
            sel = sel - 2
        elseif sel == 5 then
            if keyJustPressed('ui_left') or keyJustPressed('ui_up') then
                sel = 2
            elseif keyJustPressed('ui_down') then
                sel = 4
            end
        end
    end



    dt = elapsed
end

function onUpdatePost()

    if menuid == 1 then
        -- movimiento del item
        doTweenAngle('anghanditem', 'handitem', getMouseX('other') - (getProperty('handitem.x')+36), .5, 'expoOut')
        setProperty('handitem.x', getMouseX('other')-36);
        setProperty('handitem.y', getMouseY('other')-30)



        for i = 1, 4 do
            if mouseOverlaps('slot'..i) or sel == i then
                if getProperty('slot'..i..'.scale.x') < gs*1.02 then

                    playSound('ui/select3', getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(1.2,1.3))

                    startTween('slot'..i, 'slot'..i..'.scale', {x = gs*1.1, y = gs*1.1}, .4, {ease = 'elasticOut'})
                    callMethod('slot'..i..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                end

                if mousePressed() or keyJustPressed('accept') then
                    buyItem(i)
                end
            else
                if getProperty('slot'..i..'.scale.x') > gs then
                    startTween('slot'..i, 'slot'..i..'.scale', {x = gs, y = gs}, .4, {ease = 'elasticOut'})
                    callMethod('slot'..i..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                end
            end
        end

        if mouseOverlaps('cancel') or sel == 5 then
            if getProperty('icancel.color') ~= 0x181821 then

                setProperty('cancel.angle', 30)
                doTweenAngle('acancel', 'cancel', 90, 0.4, 'elasticOut')
                callMethod('cancel.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                startTween('scancel', 'cancel.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
                setProperty('icancel.color', 0x181821)

                -- sfx
                playSound('ui/select3', getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(1.2,1.3))
            end

            if mousePressed() or keyJustPressed('accept') then
                startTween('scancel', 'cancel.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'expoOut'})
            end

            if mouseReleased() or keyReleased('accept') then
                sel = 0
                runTimer('unselect', 0.001)
            end
        else
            if getProperty('icancel.color') ~= 0xFFFFFF then
                setProperty('cancel.angle', -90)
                doTweenAngle('acancel', 'cancel', 0, 0.4, 'expoOut')
                callMethod('cancel.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                startTween('scancel', 'cancel.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                setProperty('icancel.color', 0xFFFFFF)
            end
        end



    end




    if mouseOverlaps('_m') and mouseClicked() and getProperty('mia.animation.name') == 'anim' and menuid ~= 1 then
        miaAnim()
        
        playSound('ambient/miaShop/hm', prefs.d, 'mia')
        setSoundPitch('mia', getRandomFloat(.95,1.15))
        playAnim('mia', 'shut', true)

        if menuid == 5 then
            runTimer('GOODBYE!', .01)
        end
    end




    ------------ BACK BUTTOM
    if menuid == 0 and (mouseOverlaps('back') or sel == 1) then
        if getProperty('iback.color') ~= 0xFF3456 then

            setProperty('back.angle', 30)
            doTweenAngle('aback', 'back', 90, .4, 'elasticOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            startTween('sback', 'back.scale', {x = gs + .04, y = gs + .04}, .4, {ease = 'elasticOut'})
            setProperty('iback.color', 0xFF3456)

            -- sfx
            playSound('ui/scroll', .5 * getDataFromSave('TH2L', 'sound'), 'scroll')
            setSoundPitch('scroll', getRandomFloat(.95, 1.1))
        end

        if mousePressed() or keyJustPressed('accept') then
            startTween('sback', 'back.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'expoOut'})
        end

        if mouseReleased() or keyJustPressed('accept') then
            startTween('sback', 'back.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})

            runTimer('goodbye', 0.01)
        end
    else
        if getProperty('iback.color') ~= 0xFFFFFF then
            setProperty('back.angle', -90)
            doTweenAngle('aback', 'back', 0, 0.4, 'expoOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            startTween('sback', 'back.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
            setProperty('iback.color', 0xFFFFFF)
        end
    end



    if scroll and menuid == 0 then

        ------------ PRICE BUTTOM
        if (mouseOverlaps('buy') or sel == 12) and getProperty('buy.color') == 0xFFFFFF then
            if getProperty('buy.scale.x') < gs*1.02 then
                scaleObject('buy', gs*1.15, gs*1.15, false)
                startTween('buy', 'buy.scale', {x = gs*1.1, y = gs*1.1}, .3, {ease = 'elasticOut'})

                startTween('ibuy', 'ibuy.scale', {x = 1.1, y = 1.1}, .3, {ease = 'expoOut'})

                -- sfx
                playSound('ui/scroll', .5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
            end

            if mousePressed() or keyJustPressed('accept') then
                scaleObject('buy', gs*1.05, gs*1.05, false)
            end

            if mouseReleased() or keyJustPressed('accept') then
                startTween('buy', 'buy.scale', {x = gs*1.1, y = gs*1.1}, 1, {ease = 'expoOut'})

                if getDataFromSave('TH2L', 'coins') < tonumber(getTextString('ibuy')) then
                    playSound('ui/locked', .8 * getDataFromSave('TH2L', 'sound'), 'locked')
                else
                    sel = 0
                    playSound('ui/accept', .5 * getDataFromSave('TH2L', 'sound'), 'accept')
                    runTimer('selectSlot', 0.001)
                end
            end
        else
            if getProperty('buy.scale.x') > gs then
                scaleObject('buy', gs*.95, gs*.9, false)
                startTween('buy', 'buy.scale', {x = gs, y = gs}, .3, {ease = 'expoOut'})

                startTween('ibuy', 'ibuy.scale', {x = 1, y = 1}, .3, {ease = 'expoOut'})
            end
        end



        ------------ ITEM SELECT
        for i = 0, #items.n - 1 do
            if mouseOverlaps('islot'..i) or sel == (i+2) then
                if getProperty('item'..i..'.scale.x') < 1.01 then

                    if getTextString('iname') ~= dialogTable['iname'..i+1] then
                        itemInfo(i+1)

                        playSound('ui/scroll2', getDataFromSave('TH2L', 'sound'), 'scroll')
                        setSoundPitch('scroll', getRandomFloat(1.1,1.2))


                        if getDataFromSave('TH2L', 'coins') < tonumber(getTextString('ibuy')) then
                            setProperty('ibuy.color', 0xFF6969)
                        else
                            setProperty('ibuy.color', 0xFFFFFF)
                        end
                    end

                    setProperty('sel.visible', true)
                    setProperty('sel.x', getProperty('islot'..i..'.x') - 4)

                    startTween('sitem'..i, 'item'..i..'.scale', {x = 1.15, y = 1.15}, 0.4, {ease = 'elasticOut'})
                    doTweenAngle('aitem'..i, 'item'..i, -6, 0.4, 'elasticOut')
                end
            else
                if getProperty('item'..i..'.scale.x') > 1.14 then
                    startTween('sitem'..i, 'item'..i..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
                    doTweenAngle('aitem'..i, 'item'..i, 0, 0.4, 'elasticOut')
                end
            end
        end

    end

    if not getDataFromSave('TH2L', 'reducedfx') then
        updateFrameInfo('mia')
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


function itemInfo(i)
    setTextString('itypet', dialogTable['name_'..items.t[i]])
    for j = 1, 5 do
        if j ~= i then setProperty('t'..j..'.visible', false) end
    end

    if not getProperty('t'..items.t[i]..'.visible') then
        setProperty('t'..items.t[i]..'.visible', true)
        callMethod('t'..items.t[i]..'.scale.set', {gs*1.1,gs*1.1})
        startTween('st'..items.t[i], 't'..items.t[i]..'.scale', {x = gs, y = gs}, 0.5, {ease = 'elasticOut'})
    end

    setProperty('buy.color', 0xFFFFFF)
    setProperty('ibuy.color', 0xFFFFFF)
    setTextString('ibuy', items.p[i])

    setTextString('iname', dialogTable['iname'..i])

    setProperty('square.y', 110 + 10); setProperty('square.angle', getRandomFloat(-2,2))
    doTweenY('squarey', 'square', 110, 0.4, 'elasticOut')
    doTweenAngle('squareang', 'square', 0, 0.4, 'elasticOut')

    playDialogue('item', i)
    playAnim('mia', 'anim')

    playAnim('sitem', items.n[i], true)
    playAnim('item', items.n[i], true)

    callMethod('sitem.scale.set', {0.8,0.8})
    startTween('ssitem', 'sitem.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

    callMethod('item.scale.set', {1.2,1.2})
    startTween('sitem', 'item.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
end





function onTweenCompleted(tag)
    if tag == 'sel' then
        startTween('ssel', 'sel.scale', {x = gs*1, y = gs*1}, 0.3, {ease = 'elasticInOut'})
        doTweenColor('sel2', 'sel', 'FFFFFF', 0.3, 'expoOut')
    end

    if tag == 'sel2' then
        startTween('ssel', 'sel.scale', {x = gs*1.05, y = gs*1.05}, 0.3, {ease = 'elasticInOut'})
        doTweenColor('sel', 'sel', 'FFE490', 0.3, 'expoOut')
    end

    if tag == 'camOtherZ' then
        loadSong('main-menu')
    end
end


function onTimerCompleted(tag)


    if tag == 'goodbye' then
        menuid = 5

        playDialogue('farewell', nil)

        playAnim('mia', 'anim', true); miaAnim()
        doTweenZoom('camOtherZ', 'camOther', 1.03, 4, 'expoOut')
        doTweenAlpha('_', '_', 1, 2.9, 'expoIn')

        soundFadeOut(_, 3.9, 0)
    end



    if tag == 'GOODBYE!' then
        menuid = 99

        playAnim('mia', 'shut', true); miaAnim()
        doTweenZoom('camOtherZ', 'camOther', 1.06, .5, 'expoOut')
        doTweenAlpha('_', '_', 1, .4, 'expoIn')

        soundFadeOut(_, .4, 0)
    end





    if tag == 'selectSlot' then
        menuid = 1

        startTween('scancel', 'cancel.scale', {x = gs, y = gs}, .4, {ease = 'elasticOut'})
        startTween('sicancel', 'icancel.scale', {x = gs, y = gs}, 1, {ease = 'expoOut'})

        playSound('card', getDataFromSave('TH2L', 'sound'))

        playAnim('handitem', getProperty('sitem.animation.name'), true)
        callMethod('handitem.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
        runTimer('handitem_flick', .1)


        scaleObject('handitem', .8, 1.3, true)
        startTween('handitem', 'handitem.scale', {x = 1, y = 1}, .4, {ease = 'bounceInOut'})


        scaleObject('circle', 4, 4, false); startTween('circles', 'circle.scale', {x = 3, y = 3}, 1, {ease = 'expoOut'})
        doTweenAlpha('_s', '_s', .4, 1, 'expoOut'); doTweenAlpha('circle', 'circle', .1, 1, 'expoOut')
    end

    if tag == 'unselect' then
        menuid = 0

        playAnim('handitem', 'empty', true)

        startTween('circles', 'circle.scale', {x = 4, y = 4}, 2, {ease = 'expoOut'})
        doTweenAlpha('_s', '_s', 0, 2, 'expoOut'); doTweenAlpha('circle', 'circle', 0, 2, 'expoOut')

        startTween('scancel', 'cancel.scale', {x = 0, y = 0}, .6, {ease = 'expoOut'})
        startTween('sicancel', 'icancel.scale', {x = 0, y = 0}, .6, {ease = 'expoOut'})

        playSound('card', getDataFromSave('TH2L', 'sound'))
        playSound('ui/_back', getDataFromSave('TH2L', 'sound'))
        playSound('ui/close', getDataFromSave('TH2L', 'sound'))

    end

    if tag == 'handitem_flick' then
        callMethod('handitem.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
    end













    if tag == 'scroll' then scroll = true end

    for i = 0, #items.n - 1 do
        if tag == 'item'..i then
            doTweenY('islot'..i, 'islot'..i, 596, 0.7, 'expoOut')
            doTweenY('item'..i, 'item'..i, 607, 0.7, 'expoOut')
            doTweenY('tslot'..i, 'tslot'..i, 676, 0.7, 'expoOut')
        end
    end

    if tag == 'bg2' then
        if getRandomBool(10) then
            setProperty('light.alpha', 0.4)
            doTweenAlpha('light', 'light', 1, 0.3, 'backOut')
        end

        doTweenAlpha('bg2', 'bg2', getRandomFloat(0,0.35), 1, 'sineOut')
    end
end



--  STATE FUNCS

function buyItem(slot)
    menuid = 0

    setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') - tonumber(getTextString('ibuy')))
    setTextString('coint', getDataFromSave('TH2L', 'coins'))

    -- sfx
    playSound('ui/buy', getDataFromSave('TH2L', 'sound'))
    playSound('ui/inventory', getDataFromSave('TH2L', 'sound'))

    setDataFromSave('TH2L', 'slot'..slot, getProperty('handitem.animation.name'))


    -- anims
    playAnim('uitem'..slot, getProperty('handitem.animation.name'))
    scaleObject('uitem'..slot, .9, .9, true)
    startTween('uitem'..slot, 'uitem'..slot..'.scale', {x = 1, y = 1}, .3, {ease = 'elasticInOut'})

    scaleObject('slot'..slot, gs*.86, gs*.86, false)
    startTween('slot'..slot, 'slot'..slot..'.scale', {x = gs, y = gs}, .4, {ease = 'elasticInOut'})
    callMethod('slot'..slot..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})

    startTween('circles', 'circle.scale', {x = 4, y = 4}, 1, {ease = 'expoOut'})
    doTweenAlpha('_s', '_s', 0, 1, 'expoOut'); doTweenAlpha('circle', 'circle', 0, 1, 'expoOut')

    --
    playAnim('handitem', 'empty', true)
end

function miaAnim()
    setProperty('mia.y', 13)
    doTweenY('ymia', 'mia', 26, 0.4, 'elasticOut')
    callMethod('mia.scale.set', {0.95,1.05})
    startTween('smia', 'mia.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
end

function playDialogue(type, id)
    miaAnim()

    if type == 'welcome' then
        line = 'welc'
        local max = 2
        if prefs.v == 'ES' then
            max = 7
        end
        num = getRandomInt(1,max)

    elseif type == 'farewell' then
        line = 'farewell'
        local max = 5
        num = getRandomInt(1,max)

    elseif type == 'item' then
        line = 'item'
        num = id
    end

    playSound('ambient/miaShop/'..prefs.v..'/'..line..num, prefs.d, 'mia')
    resetTypedText('idesct', dialogTable[line..num])
    startTypedText('idesct', 0.02, 0, 'onDialogueComplete')
end


--  CUSTOM FUNCS

function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs)
    setProperty(tag..'.antialiasing', true)
    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    txtorder = getObjectOrder(tag)
end

function makeAnim(tag, dir, x, y)
    makeAnimatedLuaSprite(tag, dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs)
    setProperty(tag..'.antialiasing', true)

    txtorder = getObjectOrder(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other')
    setTextFormat(tag, 
        {
        size = s,                 -- font size
        font = 'righteous.ttf',          -- font file
        borderQuality = 20,       -- border quality (only setTextFormat)
        }, w, x, y)
    setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)
    --setTextBorderQuality(tag, 10)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function makeType(tag, txt, w, x, y, s)
    makeTypedText(tag, x, y, w, txt, s); addLuaText(tag)
    setObjectCamera(tag, 'other')
    setTextFormat(tag, 
        {
        size = s,                 -- font size
        font = 'righteous.ttf',          -- font file
        borderQuality = 20,       -- border quality (only setTextFormat)
        }, w, x, y)
    setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)
    --setTextBorderQuality(tag, 10)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function mouseOverlaps(obj)
    if luaSpriteExists('cursor') and sel ~= 0 then
        setProperty('cursor.alpha', 0.5)
        return
    end

    mX = getMouseX('other')
    mY = getMouseY('other')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end

function getValues(array)
  local i = 0
  return function() i = i + 1; return array[i] end
end

function getSortedCSV(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')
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
                t[refs] = dialogText
            end
        end
    end

    return t
end
