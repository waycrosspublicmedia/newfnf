gs = .667
tord = 0
sel = 0

menu = 0
songPrice = {6}

toUnlock = {}

function onSongStart()
    setSoundVolume(_, .75*getDataFromSave('TH2L', 'music'))
    setProperty('vocals.volume', .75*getDataFromSave('TH2L', 'music'))
end

function onCreate()

	-- init

    setProperty('loopSong', true)
    lang = getSortedCSV('dialogs/gacha.csv', getDataFromSave('TH2L', 'language'))

    -- bg

    luaSprite('_base', 'rec', 0, 0); scaleObject('_base', 2, 2)
    setProperty('_base.alpha', 0); tween('a', '_base', 1, 2, 'linear')


    luaSprite('_bg', 'bg', 0, 0); screenCenter('_bg')

    luaSprite('sun', 'sun', 0, 0); screenCenter('sun'); setBlendMode('sun', 'add')
    scaleObject('sun', 0, 0, false); tween('s', 'sun', gs, 2, 'circOut')

    luaBackdrop('voice1', 'text', 0, 90, 'x'); setBlendMode('voice1', 'add')
    setProperty('voice1.velocity.x', -40)

    luaBackdrop('voice2', 'text', 0, 593, 'x'); setBlendMode('voice2', 'add')
    setProperty('voice2.velocity.x', 40)

    luaSprite('stars0', 'stars', 12, 577)

    luaSprite('stars1', 'stars', 1186, 63)
    setProperty('stars1.flipX', true); setProperty('stars1.flipY', true)

    luaSprite('_bgf', 'bg', 0, 0); screenCenter('_bgf'); setBlendMode('_bgf', 'add')
    tween('a', '_bgf', 0, 1, 'linear')

    luaSprite('title', 'title', 137-50, -300); screenCenter('title', 'x')
    tween('y', 'title', 24, 2, 'expoOut')

    luaText('t_tit', lang['title'], 237, 0, -300+7, 24); screenCenter('t_tit', 'x')
    setProperty('t_tit.color', 0xFFFFFF); setTextFont('t_tit', 'stalinist.ttf'); setProperty('t_tit._defaultFormat.leading', -11)
    tween('y', 't_tit', 31, 2, 'expoOut')




    -- menu

    luaSprite('back', 'game_interface/exit', 24, 22 - 120, true); tween('y', 'back', 22, 2, 'expoOut')
    luaSprite('iback', 'game_interface/back', 24, 22 - 120, true); tween('y', 'iback', 22, 2, 'expoOut')


    luaSprite('cd', 'game_interface/cds', 1084-160, 13 - 120, true); tween('y', 'cd', 13, 2, 'expoOut')
    luaText('cdt', getDataFromSave('TH2L', 'discs'), 0, 1151-160, 29 - 120, 24); tween('y', 'cdt', 29, 2, 'expoOut')
    setProperty('cdt.color', 0xFFFFFF)

    luaSprite('key', 'game_interface/keys', 1104, 13 - 120, true); tween('y', 'key', 13, 2, 'expoOut')
    luaText('keyt', getDataFromSave('TH2L', 'keys'), 0, 1170, 29 - 120, 24); tween('y', 'keyt', 29, 2, 'expoOut')
    setProperty('keyt.color', 0xFFFFFF)




    luaSprite('square_u', 'square', 137-50, 137);
    tween('x', 'square_u', 137, 2, 'expoOut')

    luaText('u_up', lang['inventory'], 377, 149-50, 157, 24); setProperty('u_up.color', 0xFFFFFF)
    tween('x', 'u_up', 149, 2, 'expoOut')

    luaText('u_down', lang['inventory'], 377, 149-50, 548, 24); setProperty('u_down.color', 0xFFFFFF)
    tween('x', 'u_down', 149, 2, 'expoOut')

    local initialY = 220
    local distance = 81
    for i = 0, 3 do
        luaSprite('bcat'..i, 'cat', 191-50, initialY+(distance*i));
        tween('x', 'bcat'..i, 191, 2, 'expoOut')

        luaText('tcat'..i, lang['cat'..i], 185, 281-50, initialY+9+(distance*i), 24)
        tween('x', 'tcat'..i, 281, 2, 'expoOut')

        luaSprite('icat'..i, 'icon'..i, 207-50, initialY-14+(distance*i)); setProperty('icat'..i..'.antialiasing', false)
        tween('x', 'icat'..i, 207, 2, 'expoOut'); scaleObject('icat'..i, .74, .74, true)
    end




    luaSprite('square_r', 'square', 740+50, 137);
    tween('x', 'square_r', 740, 2, 'expoOut')

    luaText('r_up', lang['reward'], 377, 750+50, 157, 24); setProperty('r_up.color', 0xFFFFFF)
    tween('x', 'r_up', 750, 2, 'expoOut')

    luaText('r_down', lang['reward'], 377, 750+50, 548, 24); setProperty('r_down.color', 0xFFFFFF)
    tween('x', 'r_down', 750, 2, 'expoOut')



    luaSprite('basefx', 'fx', 815+8+50, 230-4)
    tween('x', 'basefx', 815+8, 2, 'expoOut')

    luaAnim('light', 'light', 800+50, 205); addAnimationByPrefix('light', 'idle', 'idle', 24, true)
    tween('x', 'light', 800, 2, 'expoOut'); setProperty('light.alpha', .1); setBlendMode('light', 'add')

    luaSprite('base', 'base', 815+50, 230);
    tween('x', 'base', 815, 2, 'expoOut')

    luaSprite('base2', 'base2', 815+43+50, 230+38); setBlendMode('base2', 'add'); setProperty('base2.alpha', .3)
    tween('x', 'base2', 815+43, 2, 'expoOut')

    luaAnim('lock', 'lock', 871+50, 280); addAnimationByPrefix('lock', 'idle', 'idle', 24, true)
    tween('x', 'lock', 871, 2, 'expoOut')

    luaSprite('baselight', 'baselight', 815-27+50, 230-43); setProperty('baselight.alpha', 0)
    tween('x', 'baselight', 815-27, 2, 'expoOut'); setBlendMode('baselight', 'add')

    for i = 1, 14 do
        luaSprite('spk'..i, 'textures/erazor0', 925, 335, true); scaleObject('spk'..i, .4, .4, true)
        setProperty('spk'..i..'.antialiasing', false); setProperty('spk'..i..'.alpha', 0)
        callMethod('spk'..i..'.setColorTransform', {1, 1, 1, 0, 255, 255, 255, 0})
    end

    luaText('rewardt', 'REWARD EXAMPLE', 370, 750, 0, 36); setProperty('rewardt.color', 0xFFFFFF); setTextBorder('rewardt', 3, '6E3839')
    setTextFont('rewardt', 'audex.ttf'); screenCenter('rewardt', 'y'); setProperty('rewardt.alpha', 0)

    luaText('rewardfx', 'REWARD EXAMPLE', 370, 750, 0, 36); setProperty('rewardfx.color', 0xFFFFFF); setTextBorder('rewardfx', 6, 'FFFFFF')
    setTextFont('rewardfx', 'audex.ttf'); screenCenter('rewardfx', 'y'); setProperty('rewardfx.alpha', 0)

    -- zea

    luaAnim('zea', 'zea', getRandomInt(30, 1100), 566); setProperty('zea.antialiasing', false); scaleObject('zea', 1, 1, true)
    addAnimationByPrefix('zea', 'idle', 'idle', getRandomInt(5,7), true)
    addAnimationByPrefix('zea', 'sleep', 'sleep', getRandomInt(2,3), true)
    addAnimationByPrefix('zea', 'anim', 'anim', 1, false)
    playAnim('zea', 'idle', true)

    runTimer('zeaSleep', getRandomInt(6,15))


    ------------------------------- INVENTORY DECO


    luaBackdrop('deco0', 'backgrounds/halloween/bd', 0, 0, '', true); setProperty('deco0.alpha', .05); setBlendMode('deco0', 'add')
    setProperty('deco0.velocity.x', 26); setProperty('deco0.velocity.y', 12); scaleObject('deco0', 1, 1, true)

    luaBackdrop('deco1', 'backgrounds/halloween/bd', 0, 0, '', true); setProperty('deco1.alpha', .05); setBlendMode('deco1', 'add')
    setProperty('deco1.velocity.x', -26); setProperty('deco1.velocity.y', -12); scaleObject('deco1', 1, 1, true)

    luaBackdrop('air', 'textures/rain', 0, 0, '', true); setProperty('air.alpha', .3); setBlendMode('air', 'add')
    setProperty('air.velocity.y', -2500); scaleObject('air', 1, 1)

    makeLuaSprite('inv_light0', nil, 0, 0); setProperty('inv_light0.alpha', .2); setBlendMode('inv_light0', 'add')
    makeGraphic('inv_light0', 600, 720, 'FFEDC5'); screenCenter('inv_light0'); addLuaSprite('inv_light0'); setObjectCamera('inv_light0', 'other')

    makeLuaSprite('inv_light1', nil, 0, 0); setProperty('inv_light1.alpha', .3); setBlendMode('inv_light1', 'add')
    makeGraphic('inv_light1', 520, 720, 'FFEDC5'); screenCenter('inv_light1'); addLuaSprite('inv_light1'); setObjectCamera('inv_light1', 'other')

    setProperty('air.alpha', 0); setProperty('deco0.alpha', 0); setProperty('deco1.alpha', 0)
    setProperty('inv_light0.scale.x', 0); setProperty('inv_light1.scale.x', 0)

    luaSprite('flash', 'rec', 0, 0); scaleObject('flash', 2, 2)
    setProperty('flash.alpha', 0); setBlendMode('flash', 'add')


    ------------------ menu #2

    cats = {
        cat1 = {'bonzer', 'chaos', 'silverine', 'maia', 'speedz', 'erazor', 'neru', 'kanxz', 'thedoor', 'toazt'},
        cat2 = {'gf', 'miku', 'mei'},
        cat3 = {'death', 'witch', 'circle', 'line', 'diagonal', 'diamond', 'heart', 'moon', 'sun', 'star', 'haxe', 'lua'},
        cat4 = {'drained'},
        cat5 = {}
    }

    listCheck('append')


    luaSprite('frame', 'frame', 465, 186); setProperty('frame.antialiasing', false); setProperty('frame.alpha', 0)
    scaleObject('frame', 1, 1)

    luaAnim('framei', 'frameicons', 465, 186); setProperty('framei.antialiasing', false); setProperty('framei.alpha', 0)
    scaleObject('framei', 1, 1); addAnimationByPrefix('framei', 'lock', 'lock')

    luaSprite('framefx', 'framefx', 465, 186); setProperty('framefx.antialiasing', false); setProperty('framefx.alpha', 0)
    scaleObject('framefx', 1, 1)

    for i = 1, 5 do
        for j = 1, #cats['cat'..i] do
            addAnimationByPrefix('framei', cats['cat'..i][j], cats['cat'..i][j])
            --debugPrint(cats['cat'..i][j])
        end
    end

    runTimer('frameShake', .07, 9999999)

    --page

    luaText('paget', '0/0', 230, 0, 0, 30); setProperty('paget.alpha', 0)

    runTimer('pageShake', 0.15, 9999999)

    

    luaSprite('exit', 'exit', 350, 320); setProperty('exit.antialiasing', false); setProperty('exit.alpha', 0)
    scaleObject('exit', 1, 1)

    luaSprite('arrowl', 'arrow', 350, 320); setProperty('arrowl.antialiasing', false); setProperty('arrowl.alpha', 0)
    scaleObject('arrowl', 1, 1)

    luaSprite('arrowr', 'arrow', 350, 320); setProperty('arrowr.antialiasing', false); setProperty('arrowr.alpha', 0)
    scaleObject('arrowr', 1, 1); setProperty('arrowr.flipX', true)

    --
    luaSprite('equip', 'btn', 850, 450); setProperty('equip.antialiasing', false); setProperty('equip.alpha', 0)
    scaleObject('equip', 1, 1)

    luaText('equipt', 'Equip', 400, 0, 0, 30); setProperty('equipt.color', 0xFFFFFF); setProperty('equipt.alpha', 0)

    luaSprite('catname', 'name', 450, 20); setProperty('catname.antialiasing', false); setProperty('catname.alpha', 0)
    scaleObject('catname', 1, 1)

    luaText('catnamet', 'EXAMPLE', 400, 0, 0, 30); setProperty('catnamet.color', 0xFFFFFF); setProperty('catnamet.alpha', 0)

    luaText('itemname', 'EXAMPLE', 0, 0, 0, 42); setProperty('itemname.alpha', 0)
    luaText('itemdesc', 'Example 1 \nExample 2', 0, 0, 0, 30); setProperty('itemdesc.alpha', 0); setTextAlignment('itemdesc', 'left')


    --

    makeLuaText('test', ''); addLuaText('test'); setObjectCamera('test', 'other')


end



function onCreatePost()

    if not getDataFromSave('TH2L', 'mobile') then
        luaSprite('cursor', 'game_interface/cursor_g', -10, -10, true)
    else
        luaAnim('touchpress', 'press', -10, -10, true)
        addAnimationByPrefix('touchpress', 'anim', 'anim', 16, false)
        scaleObject('touchpress', .75, .75, true); setBlendMode('touchpress', 'add')
    end


    makeLuaSprite('flash2', nil, 0, 0); setProperty('flash2.alpha', 0); setBlendMode('flash2', 'add')
    makeGraphic('flash2', 1280, 720, 'FFEDC5'); addLuaSprite('flash2'); setObjectCamera('flash2', 'other')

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
            setProperty('touchpress.x', getMouseX('other')-42); setProperty('touchpress.y', getMouseY('other')-27)
            playAnim('touchpress', 'anim', true)
        end
    end

    -- 

    setProperty('sun.angle', getProperty('sun.angle')+(elapsed*20))

    setProperty('base2.angle', getProperty('base2.angle')-(elapsed*7))

    setProperty('basefx.angle', getProperty('basefx.angle')+(elapsed*30))
    setProperty('basefx.flipX', not getProperty('basefx.flipX'))

    setProperty('light.angle', getProperty('light.angle')+(elapsed*21))

    setProperty('lock.flipX', not getProperty('lock.flipX'))


    ---------

    if menu == 0 and overlaps('zea') and mouseClicked() and getProperty('zea.animation.name') == 'sleep' then
        runTimer('zeaScream', .01)
    end

    if menu == 1 then
        setProperty('camOther.x', getRandomFloat(-1,1)*.6)
        setProperty('camOther.y', getRandomFloat(-1,1)*.7)
    end


    if menu == 0 then
        if sel == 0 and (keyJustPressed('ui_up') or keyJustPressed('ui_down') or keyJustPressed('ui_right') or keyJustPressed('ui_left')) then
            sel = 1
        elseif sel == 1 and (keyJustPressed('ui_down') or keyJustPressed('ui_right')) then
            sel = 2
        elseif sel >= 2 and sel <= 6 then
            if keyJustPressed('ui_down') then
                sel = sel + 1
            elseif keyJustPressed('ui_up') then
                sel = sel - 1
            elseif keyJustPressed('ui_right') then
                sel = 7
            end
        elseif sel == 7 and keyJustPressed('ui_left') then
            sel = 2
        end

    elseif menu == 1 then
        if sel == 0 and (keyJustPressed('ui_up') or keyJustPressed('ui_down') or keyJustPressed('ui_right') or keyJustPressed('ui_left')) then
            sel = 1
        elseif sel < 4 and keyJustPressed('ui_right') then
            sel = sel + 1
        elseif sel > 1 and keyJustPressed('ui_left') then
            sel = sel - 1
        end
    end


end


function onTimerCompleted(tag)
    if tag == 'zeaScream' then
        tween('x', 'zea', getProperty('zea.x')+(25*getRandomInt(-1,1,'0')), .6, 'expoOut')

        scaleObject('zea', .7, 1.3, false)
        tween('s', 'zea', 1, .6, 'expoOut')

        playAnim('zea', 'anim', true)
        playSound('zeaScream', getDataFromSave('TH2L', 'sound'))

        runTimer('zeaIdle', .6)
    end

    if tag == 'zeaSleep' then
        playAnim('zea', 'sleep', true)
    end

    if tag == 'zeaIdle' then
        playAnim('zea', 'idle', true)
        runTimer('zeaSleep', getRandomInt(7, 16))
    end

    ----

    if tag == 'frameShake' then
        fshakex = getProperty('frame.x')+getRandomFloat(-1,1)
        fshakey = getProperty('frame.y')+getRandomFloat(-1,1)

        
        setProperty('frame.x', math.min(455+10-120, math.max(455-10-120, fshakex)))
        setProperty('frame.y', math.min(180+20, math.max(180-20, fshakey)))
        setProperty('frame.angle', getRandomFloat(-1,1))

        setProperty('framei.x', getProperty('frame.x'))
        setProperty('framei.y', getProperty('frame.y'))
        setProperty('framei.angle', getProperty('frame.angle'))

        fshakex = getProperty('itemname.x')+getRandomFloat(-1,1)
        fshakey = getProperty('itemname.y')+getRandomFloat(-1,1)

        setProperty('itemname.x', math.min(860+10-120, math.max(860-10-120, fshakex)))
        setProperty('itemname.y', math.min(300+20, math.max(300-20, fshakey)))
        setProperty('itemname.angle', getRandomFloat(-1,1))

        setProperty('itemdesc.x', getProperty('itemname.x'))
        setProperty('itemdesc.y', getProperty('itemname.y')+70)
        setProperty('itemdesc.angle', getRandomFloat(-1,1))
    end



    if tag == 'pageShake' then
        -- category name

        pshakex = getProperty('catname.x')+getRandomFloat(-1,1)
        pshakey = getProperty('catname.y')+getRandomFloat(-1,1)

        setProperty('catname.x', math.min(430+10, math.max(430-10, pshakex)))
        setProperty('catname.y', math.min(20+20, math.max(20-20, pshakey)))
        setProperty('catname.angle', getRandomFloat(-1,1))

        setProperty('catnamet.x', getProperty('catname.x')-4)
        setProperty('catnamet.y', getProperty('catname.y')+34)
        setProperty('catnamet.angle', getProperty('catname.angle'))

        setProperty('paget.x', getProperty('catname.x')+86)
        setProperty('paget.y', getProperty('catname.y')+103)
        setProperty('paget.angle', getRandomFloat(-1,1))

        -- exit buttom

        pshakex = getProperty('exit.x')+getRandomFloat(-1,1)
        pshakey = getProperty('exit.y')+getRandomFloat(-1,1)

        setProperty('exit.x', math.min(340+10-120, math.max(340-10-120, pshakex)))
        setProperty('exit.y', math.min(290+20, math.max(290-20, pshakey)))
        setProperty('exit.angle', getRandomFloat(-1,1))

        -- equip buttom

        pshakex = getProperty('equip.x')+getRandomFloat(-1,1)
        pshakey = getProperty('equip.y')+getRandomFloat(-1,1)

        setProperty('equip.x', math.min(433+10, math.max(433-10, pshakex)))
        setProperty('equip.y', math.min(610+20, math.max(610-20, pshakey)))
        setProperty('equip.angle', getRandomFloat(-1,1))

        setProperty('equipt.x', getProperty('equip.x')-4)
        setProperty('equipt.y', getProperty('equip.y')+28)
        setProperty('equipt.angle', getProperty('equip.angle'))

        setProperty('arrowl.x', getProperty('equip.x')-105)
        setProperty('arrowl.y', getProperty('equip.y'))
        setProperty('arrowl.angle', getRandomFloat(-1,1))

        setProperty('arrowr.x', getProperty('equip.x')+402)
        setProperty('arrowr.y', getProperty('equip.y'))
        setProperty('arrowr.angle', getRandomFloat(-1,1))

        
    end
end

local btn2Name = {'exit', 'arrowl', 'equip', 'arrowr'}
function onUpdatePost()
    if menu == 0 and (overlaps('back') or sel == 1) then
        if getProperty('iback.color') ~= 0xFF3456 then

            setProperty('back.angle', 30)
            doTweenAngle('aback', 'back', 90, .4, 'elasticOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            startTween('sback', 'iback.scale', {x = gs + .04, y = gs + .04}, .4, {ease = 'elasticOut'})
            setProperty('iback.color', 0xFF3456)

            -- sfx
            playSound('ui/scroll', .5 * getDataFromSave('TH2L', 'sound'), 'scroll')
            setSoundPitch('scroll', getRandomFloat(.95, 1.1))
        end

        if mouseClicked() or keyJustPressed('accept') then
            startTween('sback', 'back.scale', {x = gs, y = gs}, 0.4, {ease = 'expoOut'})
        end

        if mouseReleased() or keyReleased('accept') then
            startTween('sback', 'back.scale', {x = gs + .04, y = gs + .04}, 0.4, {ease = 'elasticOut'})

            loadSong('main-menu')
        end
    else
        if getProperty('iback.color') ~= 0xFFFFFF then
            setProperty('back.angle', -90)
            doTweenAngle('aback', 'back', 0, .4, 'expoOut')
            callMethod('back.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            startTween('sback', 'back.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
            setProperty('iback.color', 0xFFFFFF)
        end
    end

    if keyJustPressed('back') then
        if menu == 0 then
            loadSong('main-menu')
        elseif menu == 1 then
            menuAnim('close', nil)
        end
    end


    for i = 0, 3 do
        if menu == 0 and (overlaps('bcat'..i) or sel == i+2) then
            if getProperty('tcat'..i..'.color') == 0x6E3839 then
                setProperty('tcat'..i..'.color', 0xFFFFFF)

                setProperty('bcat'..i..'.color', 0x6E3839)
                tween('s', 'bcat'..i, gs*1.05, .4, 'expoOut')

                setProperty('icat'..i..'.angle', -7)
                tween('ang', 'icat'..i, 0, .4, 'elasticOut')
                tween('s', 'icat'..i, .9, .4, 'elasticOut')

                --

                playSound('ui/tic', .5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(1,1.15))
            end

            if mouseClicked() or keyJustPressed('accept') then
                menuAnim('open', i)
            end
        else
            if getProperty('tcat'..i..'.color') == 0xFFFFFF then
                setProperty('tcat'..i..'.color', 0x6E3839)

                setProperty('bcat'..i..'.color', 0xFFFFFF)
                tween('s', 'bcat'..i, gs, .4, 'elasticOut')

                setProperty('icat'..i..'.angle', 7)
                tween('ang', 'icat'..i, 0, .4, 'elasticOut')
                tween('s', 'icat'..i, .74, .4, 'elasticOut')
            end
        end
    end


    if menu == 0 and (overlaps('base') or sel == 7) then
        if getProperty('light.alpha') ~= .2 then

            setProperty('light.alpha', .2)

            setProperty('base.angle', -6)
            tween('ang', 'base', 0, .6, 'expoOut')
            tween('s', 'base', gs*1.1, .4, 'elasticOut')

            tween('s', 'base2', gs*2, 1, 'expoOut')
            tween('s', 'lock', gs*1.2, .5, 'elasticOut')

            tween('s', 'light', gs*1.1, 1, 'expoOut')
            tween('s', 'basefx', gs*1.2, 1, 'expoOut')

            --

            playSound('ui/solar_lock', .5*getDataFromSave('TH2L', 'sound'), 'solarlock')
            setSoundPitch('solarlock', getRandomFloat(1.1,1.25))
        end

        if mouseClicked() or keyJustPressed('accept') then
            if #toUnlock > 0 and getDataFromSave('TH2L', 'keys') >= 1 then
                lockAnim(); listCheck('', getRandomInt(1, #toUnlock))
                setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') - 1)
                setTextString('keyt', getDataFromSave('TH2L', 'keys'))

            else
                playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
                setSoundPitch('lock', getRandomFloat(.9,1.1))
            end
        end
    else
        if getProperty('light.alpha') ~= .1 then
            setProperty('light.alpha', .1)

            setProperty('base.angle', 6)
            tween('ang', 'base', 0, .6, 'expoOut')
            tween('s', 'base', gs, .4, 'elasticOut')

            tween('s', 'base2', gs, 1, 'expoOut')
            tween('s', 'lock', gs, .5, 'elasticOut')

            tween('s', 'light', gs, 1, 'expoOut')
            tween('s', 'basefx', gs, 1, 'expoOut')

            --

            playSound('ui/solar_lock', .3*getDataFromSave('TH2L', 'sound'), 'solarlock2')
            setSoundPitch('solarlock2', getRandomFloat(.85,1))
        end
    end

    -- menu 2

    for i = 1, #btn2Name do
        if menu == 1 and (overlaps(btn2Name[i]) or sel == i) then
            if getProperty(btn2Name[i]..'.scale.x') == 1 then
                scaleObject(btn2Name[i], 1.1, 1.1, false)
                callMethod(btn2Name[i]..'.setColorTransform', {1, 1, 1, getProperty(btn2Name[i]..'.alpha'), 50, 37, 30, 0})

                --

                playSound('ui/toc', getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(1,1.15))
            end

            if getProperty(btn2Name[i]..'.alpha') == 1 and (mouseClicked() or keyJustPressed('accept')) then
                if i == 1 then
                    menuAnim('close', nil)

                elseif i == 2 then
                    catItem(math.max(1, curItem-1))

                elseif i == 4 then
                    catItem(math.min(#cats['cat'..curCat], curItem+1))

                elseif i == 3 then
                    equipItem()
                end
            end
        else
            if getProperty(btn2Name[i]..'.scale.x') == 1.1 then
                scaleObject(btn2Name[i], 1, 1, false)
                callMethod(btn2Name[i]..'.setColorTransform', {1, 1, 1, getProperty(btn2Name[i]..'.alpha'), 0, 0, 0, 0})
            end
        end
    end
end






-- gacha funcs


function listCheck(type, i)
    if type == 'append' then
        for i = 1, 5 do
            for j = 1, #cats['cat'..i] do
                if i ~= 4 then
                    local name = cats['cat'..i][j]

                    if getDataFromSave('TH2L', name..'_unlock') ~= true then
                        table.insert(toUnlock, name)
                    end
                end
            end
        end
    else

        unlockthis = toUnlock[i]

        if getDataFromSave('TH2L', 'gf_unlock') ~= true then
            unlockthis = 'gf'
        end

        setDataFromSave('TH2L', unlockthis..'_unlock', true)

        setTextString('rewardt', lang['unlocked']..' "'..string.upper(unlockthis)..'"')
        setTextString('rewardfx', lang['unlocked']..' "'..string.upper(unlockthis)..'"')

        scaleObject('rewardt', 1.5, 1.6, false); screenCenter('rewardt', 'y'); setProperty('rewardt.alpha', 1);
        tween('s', 'rewardt', 1, 1, 'expoOut'); tween('a', 'rewardt', 0, 1.5, 'expoIn')

        scaleObject('rewardfx', 1.5, 1.6, false); screenCenter('rewardfx', 'y'); setProperty('rewardfx.alpha', 1)
        tween('s', 'rewardfx', 1, 1, 'expoOut'); tween('a', 'rewardfx', 0, 1.5, 'expoOut')

        if unlockthis ~= 'gf' then
            table.remove(toUnlock, i)
        else
            toUnlock = {}
            listCheck('append')
        end

        flushSaveData('TH2L')
    end

    if #toUnlock == 0 then
        setSave('gachaFull', true)
    end
end



function menuAnim(anim, type)
    if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(.8, 200) end

    if anim == 'open' then
        menu = 1; sel = 0; curCat = type+1
        startTween('vocals', 'vocals', {volume = 0}, 2, {ease = 'sineOut'})
        setProperty('zea.animation.paused', true)

        setTextString('catnamet', string.upper(lang['cat'..type]))

        catItem(1)

        setProperty('flash.alpha', 1)
        tween('a', 'flash', .5, 4, 'expoOut')

        setProperty('flash2.alpha', 1)
        tween('a', 'flash2', 0, 4, 'expoOut')

        tween('a', 'deco0', .05, 4, 'expoOut')
        tween('a', 'deco1', .05, 4, 'expoOut')
        tween('a', 'air', .4, 2, 'expoOut')

        tween('x', 'inv_light0.scale', 1, .6, 'expoOut')
        tween('x', 'inv_light1.scale', 1, .8, 'expoOut')

        --

        setProperty('frame.alpha', 1); setProperty('framei.alpha', 1)
        setProperty('paget.alpha', 1)
        setProperty('arrowr.alpha', 1); setProperty('arrowl.alpha', 1)
        setProperty('equip.alpha', 1); setProperty('equipt.alpha', 1)
        setProperty('catname.alpha', 1); setProperty('catnamet.alpha', 1)

        setProperty('itemname.alpha', 1); setProperty('itemdesc.alpha', 1)

        tween('a', 'exit', 1, .5, 'expoOut')

        -- sfx
        playSound('ui/solar_open', getDataFromSave('TH2L', 'sound'), 'solar_open')
        setSoundPitch('solar_open', getRandomFloat(1, 1.1))
    else
        menu = 0; sel = 0
        startTween('vocals', 'vocals', {volume = .75*getDataFromSave('TH2L', 'music')}, 2, {ease = 'sineOut'})
        setProperty('zea.animation.paused', false)

        setProperty('flash.alpha', 1)
        tween('a', 'flash', 0, 4, 'expoOut')

        setProperty('flash2.alpha', 1)
        tween('a', 'flash2', 0, 4, 'expoOut')

        tween('a', 'deco0', 0, 1, 'expoOut')
        tween('a', 'deco1', 0, 1, 'expoOut')
        tween('a', 'air', 0, 1, 'expoOut')

        tween('x', 'inv_light0.scale', 0, .6, 'expoIn')
        tween('x', 'inv_light1.scale', 0, .4, 'expoIn')

        --

        cancelTween('aexit')

        setProperty('frame.alpha', 0); setProperty('framei.alpha', 0)
        setProperty('paget.alpha', 0)
        setProperty('exit.alpha', 0); setProperty('arrowr.alpha', 0); setProperty('arrowl.alpha', 0)
        setProperty('equip.alpha', 0); setProperty('equipt.alpha', 0)
        setProperty('catname.alpha', 0); setProperty('catnamet.alpha', 0)

        setProperty('itemname.alpha', 0); setProperty('itemdesc.alpha', 0)

        -- sfx
        playSound('ui/solar_close', getDataFromSave('TH2L', 'sound'), 'solar_close')
        setSoundPitch('solar_close', getRandomFloat(.8, 1))
    end
end


function catItem(id)
    
    if curItem ~= id then
        curItem = id
        scaleObject('frame', 1.2, 1.2, false); tween('s', 'frame', 1, 1, 'elasticOut')
        scaleObject('framei', 1.2, 1.2, false); tween('s', 'framei', 1, 1, 'elasticOut')

        -- sfx
        playSound('ui/roll', getDataFromSave('TH2L', 'sound'), 'roll')
        setSoundPitch('roll', getRandomFloat(1.1, 1.24))
    end

    setTextString('paget', id..'/'..#cats['cat'..(curCat)])

    itemName = tostring(cats['cat'..(curCat)][id])
    setTextString('itemname', string.upper(itemName))
    setTextString('itemdesc', lang['desc_'..itemName])
    playAnim('framei', itemName, true)


    -- equip buttom

    save = (getDataFromSave('TH2L', itemName..'_unlock') == true)

    if curCat == 1 then -- pets
        setTextString('equipt', lang['equip_'..tostring(save)])

        if getDataFromSave('TH2L', 'pet') == itemName then
            setTextString('equipt', lang['equip_accept'])
        end

    elseif curCat == 2 then -- characters
        setTextString('equipt', lang['unlock_'..tostring(save)])

    elseif curCat == 3 then -- skins
        setTextString('equipt', lang['equip_'..tostring(save)])

        if id == 1 then
            if getDataFromSave('TH2L', 'bfskin') == itemName then
                setTextString('equipt', lang['equip_accept'])
            end
        elseif id == 2 then
            if getDataFromSave('TH2L', 'gfskin') == itemName then
                setTextString('equipt', lang['equip_accept'])
            end
        else
            if getDataFromSave('TH2L', 'note') == itemName then
                setTextString('equipt', lang['equip_accept'])
            end
        end

    elseif curCat == 4 then -- extra songs
        if save ~= true then
            setTextString('equipt', (songPrice[id]*1000)..' CDs')
        else
            setTextString('equipt', lang['play'])
        end

    elseif curCat == 5 then -- extra songs
        setTextString('equipt', lang['equip_'..tostring(save)])

        if getDataFromSave('TH2L', 'arenaMusic') == itemName then
            setTextString('equipt', lang['equip_accept'])
        end

    end

    if save ~= true then
        playAnim('framei', 'lock', true)
        setTextString('itemname', '???')
        setTextString('itemdesc', '...')
    end
end


function equipItem()
    itemName = (cats['cat'..(curCat)][curItem])

    save = (getDataFromSave('TH2L', itemName..'_unlock') == true)

    if save == true then
        if curCat == 1 then
            if getDataFromSave('TH2L', 'pet') ~= itemName then
                setDataFromSave('TH2L', 'pet', itemName)
                playSound('pet/'..itemName, getDataFromSave('TH2L', 'sound'), 'pet')
                setTextString('equipt', lang['equip_accept'])
            else
                setDataFromSave('TH2L', 'pet', nil)
                setTextString('equipt', lang['equip_true'])
            end
            

        elseif curCat == 3 then

            if curItem == 1 then
                if getDataFromSave('TH2L', 'bfskin') ~= itemName then
                    setDataFromSave('TH2L', 'bfskin', itemName)
                    setTextString('equipt', lang['equip_accept'])
                else
                    setDataFromSave('TH2L', 'bfskin', nil)
                    setTextString('equipt', lang['equip_true'])
                end
            elseif curItem == 2 then
                if getDataFromSave('TH2L', 'gfskin') ~= itemName then
                    setDataFromSave('TH2L', 'gfskin', itemName)
                    setTextString('equipt', lang['equip_accept'])
                else
                    setDataFromSave('TH2L', 'gfskin', nil)
                    setTextString('equipt', lang['equip_true'])
                end
            else
                if getDataFromSave('TH2L', 'note') ~= itemName then
                    setDataFromSave('TH2L', 'note', itemName)
                    setTextString('equipt', lang['equip_accept'])
                else
                    setDataFromSave('TH2L', 'note', nil)
                    setTextString('equipt', lang['equip_true'])
                end
            end

            playSound('ui/accept', getDataFromSave('TH2L', 'sound'), 'accept')


        elseif curCat == 4 then
            loadSong(tostring(itemName))

        elseif curCat == 5 then
            if getDataFromSave('TH2L', 'arenaMusic') ~= itemName then
                setDataFromSave('TH2L', 'arenaMusic', itemName)
                setTextString('equipt', lang['equip_accept'])
            else
                setDataFromSave('TH2L', 'arenaMusic', nil)
                setTextString('equipt', lang['equip_true'])
            end

            playSound('ui/accept', getDataFromSave('TH2L', 'sound'), 'accept')
        end
    else
        if curCat ~= 4 then
            playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
            setSoundPitch('lock', getRandomFloat(.9,1.1))
        else
            if getDataFromSave('TH2L', 'discs') >= songPrice[curItem]*1000 then -- purchase song
                setDataFromSave('TH2L', itemName..'_unlock', true)

                setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') - (songPrice[curItem]*1000))
                setTextString('cdt', getDataFromSave('TH2L', 'discs'))

                playSound('ui/buy', getDataFromSave('TH2L', 'sound'), 'buy')

                setProperty('framefx.alpha', 1)
                setProperty('framefx.x', getProperty('frame.x'))
                setProperty('framefx.y', getProperty('frame.y'))
                setProperty('framefx.angle', getProperty('frame.angle'))

                scaleObject('framefx', 1, 1); tween('s', 'framefx', 1.3, 1, 'linear')
                tween('a', 'framefx', 0, 1, 'linear')

                setTextString('itemname', string.upper(itemName))
                setTextString('itemdesc', lang['desc_'..itemName])
                setTextString('equipt', lang['play'])

                playAnim('framei', itemName, true)
            else
                playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
                setSoundPitch('lock', getRandomFloat(.9,1.1))
            end
        end
    end

    flushSaveData('TH2L')
end


function lockAnim()
    if getProperty('zea.animation.name') == 'sleep' then
        runTimer('zeaScream', .01)
    end

    if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(.8, 500) end

    scaleObject('base', .9, .9, false)
    tween('s', 'base', gs*1.1, .5, 'bounceOut')

    scaleObject('lock', 1, 1, false)
    tween('s', 'lock', gs*1.2, .7, 'bounceOut')

    scaleObject('base2', 2, 2, false)
    tween('s', 'base2', gs*2, .7, 'expoOut')

    scaleObject('light', 1.2, 1.2, false)
    tween('s', 'light', gs*1.1, 2, 'expoOut')

    scaleObject('basefx', 1.1, 1.1, false)
    tween('s', 'basefx', gs*1.2, 2, 'expoOut')

    setProperty('camOther.zoom', 1.04)
    doTweenZoom('camOtherZ', 'camOther', 1, .7, 'elasticOut')

    setProperty('camOther.x', getRandomFloat(-2,2))
    tween('x', 'camOther', 0, .6, 'elasticOut')

    setProperty('camOther.y', getRandomFloat(-2,2))
    tween('y', 'camOther', 0, .6, 'elasticOut')

    setProperty('camOther.angle', getRandomFloat(-3,3))
    tween('ang', 'camOther', 0, .6, 'elasticOut')

    -- effects

    for i = 1, 14 do
        setProperty('spk'..i..'.alpha', 1)

        tween('a', 'spk'..i, 0, 1)

        tween('ang', 'spk'..i, getProperty('spk'..i..'.angle')+getRandomInt(-50,50), 1)

        setProperty('spk'..i..'.x', 925)
        tween('x', 'spk'..i, 925 + (200*getRandomFloat(-1,1,'0')), 1, 'circOut')

        setProperty('spk'..i..'.y', 335)
        tween('y', 'spk'..i, 335 + (200*getRandomFloat(-1,1,'0')), 1, 'circOut')
    end

    scaleObject('baselight', gs, gs, false)
    setProperty('baselight.alpha', 1)
    tween('a', 'baselight', 0, .7, 'circOut')
    tween('s', 'baselight', 1, .7, 'expoOut')

    setProperty('flash.alpha', 1)
    tween('a', 'flash', 0, 1, 'circOut')

    -- sfx

    playSound('ui/solar_reward', .9*getDataFromSave('TH2L', 'sound'), 'solar_reward')
    setSoundPitch('solar_reward', getRandomFloat(1.1,1.15))
end








-- custom funcs to make life easier

function luaSprite(tag, dir, x, y, bool)
    predir = 'game_interface/gacha/'
    if bool ~= nil then
        predir = ''
    end

	makeLuaSprite(tag, predir..dir, x, y); addLuaSprite(tag)
	setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs, true)

    tord = getObjectOrder(tag)
end

function luaAnim(tag, dir, x, y, bool)
    predir = 'game_interface/gacha/'
    if bool ~= nil then
        predir = ''
    end

    makeAnimatedLuaSprite(tag, predir..dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs, true)

    tord = getObjectOrder(tag)
end

function luaBackdrop(tag, dir, x, y, type, bool)
    if type == 'x' then
        bd = 0x01
    elseif type == 'y' then
        bd = 0x10
    else
        bd = 0x11
    end

    predir = 'game_interface/gacha/'
    if bool ~= nil then
        predir = ''
    end

    createInstance(tag, 'flixel.addons.display.FlxBackdrop', {nil, bd})
    loadGraphic(tag, predir..dir); addLuaSprite(tag); scaleObject(tag, gs, gs, true)
    setProperty(tag..'.x', x); setProperty(tag..'.y', y); setObjectCamera(tag, 'other')

    tord = getObjectOrder(tag)
end


function luaText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag); setObjectCamera(tag, 'other')
    setTextSize(tag, s); setTextFont(tag, 'righteous.ttf'); setProperty(tag..'.antialiasing', true)
    setTextBorder(tag, 0); setProperty(tag..'.color', 0x6E3839)

    setObjectOrder(tag, tord + 1)
    tord = getObjectOrder(tag)
end


function tween(type, obj, target, time, tween)
    if type == 'x' then
        doTweenX(type..obj,obj,target,time,tween)
    elseif type == 'y' then
        doTweenY(type..obj,obj,target,time,tween)
    elseif type == 'a' then
        doTweenAlpha(type..obj,obj,target,time,tween)
    elseif type == 'ang' then
        doTweenAngle(type..obj,obj,target,time,tween)
    elseif type == 's' then
        startTween(type..obj,obj..'.scale',{x = target, y = target},time,{ease = tween})
    end
end




function overlaps(obj)
    if sel ~= 0 then
        setProperty('cursor.alpha', .5)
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


-- saves
function setSave(s, n) setDataFromSave('TH2L', s, n) end
function getSave(s) return getDataFromSave('TH2L', s) end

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
                if strContains(dialogText, "/n") then
                    dialogText = string.gsub(dialogText, "/n", '\n')
                end
                t[refs] = dialogText
            end
        end
    end

    return t
end