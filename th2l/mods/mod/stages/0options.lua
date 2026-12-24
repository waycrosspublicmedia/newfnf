local inputsel = 0
local gs = .667
local gamever = ' 0.5.0'
local music = false
local keybind_save = ''

function onCreate()

    mob = getDataFromSave('TH2L', 'mobile')

    precacheMusic('ost/options')
    dialogTable = getSortedCSV('dialogs/options.csv', getDataFromSave('TH2L', 'language'))
    keyTable = getSortedCSV('dialogs/keybind.csv', 'KY')

    makeSquare('_', 0, 0, 1280, 720, 0x000000)

    createInstance('backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x11}); setProperty('backdrop.alpha', .02)
    loadGraphic('backdrop', 'game_interface/options/backdrop'); setObjectCamera('backdrop', 'other'); addLuaSprite('backdrop')
    setProperty('backdrop.velocity.x', -20)
    --

    for i = 1, 4 do -- upper ops
        makeSquare('u_bops'..i, 688, 251+(-69*i), 439, 59, 0x1C1D2C); setBlendMode('u_bops'..i, 'add')
        makeSquare('u_sops'..i, 1040, 261+(-69*i), 78, 39, 0xC2D0FF)
        makeText('u_tops'..i, 'PINGA', 348, 700, 0, 28); setTextFont('u_tops'..i, 'nabla.ttf'); setTextAlignment('u_tops'..i, 'left'); setProperty('u_tops'..i..'.letterSpacing', -1)
        makeText('u_vops'..i, '?', 86, 1033, 0, 32); setProperty('u_vops'..i..'.color', 0x1B1E2B); setProperty('u_vops'..i..'.letterSpacing', -1); setTextFont('u_vops'..i, 'audex.ttf')
    end

    for i = 1, 4 do -- lower ops
        makeSquare('l_bops'..i, 688, 427+(69*i), 439, 59, 0x1C1D2C); setBlendMode('l_bops'..i, 'add')
        makeSquare('l_sops'..i, 1040, 437+(69*i), 78, 39, 0xC2D0FF)
        makeText('l_tops'..i, 'PINGA', 348, 700, 0, 28); setTextFont('l_tops'..i, 'nabla.ttf'); setTextAlignment('l_tops'..i, 'left'); setProperty('l_tops'..i..'.letterSpacing', -1)
        makeText('l_vops'..i, '?', 86, 1033, 0, 32); setProperty('l_vops'..i..'.color', 0x1B1E2B); setProperty('l_vops'..i..'.letterSpacing', -1); setTextFont('l_vops'..i, 'audex.ttf')
    end

    -- CATEGORIES

    makeSquare('dtit', 80, 94, 14, 15); makeSquare('rtit', 100, 94, 176, 15)
    makeText('ttit', dialogTable['options'], 0, 111, 81, 20); setProperty('ttit.color', 0xFFFFFF); setTextBorder('ttit', 3, '000000'); setProperty('ttit.letterSpacing', 2)

    categoryPos = 116

    cat = 0

    for i = 0, 5 do
        makeSquare('hcat'..i, 80, 116+(79*i), 278, 59, 0x1C1D2C); setProperty('hcat'..i..'.alpha', 0)
        makeSquare('bcat'..i, 80, 116+(79*i), 278, 59, 0x1C1D2C); setBlendMode('bcat'..i, 'add')
        makeSquare('dcat'..i, 90, 126+(79*i), 7, 39, 0xC2D0FF);
        makeText('tcat'..i, dialogTable[i..'cat'], 0, 113, 117+(79*i), 32); setTextFont('tcat'..i, 'nabla.ttf')
    end

    setProperty('bcat5.color', 0x291C2B); setProperty('dcat5.color', 0xDEC2FF); setProperty('tcat5.color', 0xDEC2FF)

    

    if mob then
        setProperty('bcat3.x', -1000)
        setProperty('dcat3.x', -1000)
        setProperty('tcat3.x', -1000)
        setProperty('hcat3.x', -1000)

        categoryPos = 150


        for i = 0, 4 do
            v = i
            if i == 4 then v = 3 end

            setProperty('hcat'..i..'.y', categoryPos+(79*v))
            setProperty('bcat'..i..'.y', categoryPos+(79*v))
            setProperty('dcat'..i..'.y', (categoryPos+10)+(79*v))
            setProperty('tcat'..i..'.y', (categoryPos+1)+(79*v))
        end

        setProperty('hcat5.y', categoryPos+(79*4))
        setProperty('bcat5.y', categoryPos+(79*4))
        setProperty('dcat5.y', (categoryPos+10)+(79*4))
        setProperty('tcat5.y', (categoryPos+1)+(79*4))

        --
        setProperty('dtit.y', 120)
        setProperty('rtit.y', 120)
        setProperty('ttit.y', 120-12)
    end

    makeText('>', '>', 0, 50, categoryPos + 9, 32)

    --
    makeSprite('deco1', 'deco', -300, 501+300)
    makeSprite('deco2', 'deco', 960+300, 0-300); setProperty('deco2.flipY', true); setProperty('deco2.flipX', true)
    --
    makeSprite('nut1', 'nut0', 30, 581); scaleObject('nut1', 0, 0, false)
    makeSprite('nut2', 'nut1', 13, 523); scaleObject('nut2', 0, 0, false)
    makeSprite('nut3', 'nut1', 150, 626); scaleObject('nut3', 0, 0, false)

    makeSprite('nut4', 'nut0', 1124, 20); scaleObject('nut4', 0, 0, false)
    makeSprite('nut5', 'nut1', 1059, 29); scaleObject('nut5', 0, 0, false)
    makeSprite('nut6', 'nut1', 1196, 131); scaleObject('nut6', 0, 0, false)

    -- anims 

    doTweenX('deco1x', 'deco1', 0, 2, 'expoOut'); doTweenY('deco1y', 'deco1', 501, 2, 'expoOut')
    doTweenX('deco2x', 'deco2', 960, 2, 'expoOut'); doTweenY('deco2y', 'deco2', 0, 2, 'expoOut')

    nutbeat = false
    nutvel = {14, 28, 9, 10, 27, 11}
    for i = 1, 6 do
        startTween('nut'..i..'s', 'nut'..i..'.scale', {x = gs, y = gs}, 2, {ease = 'expoOut'})
        doTweenAngle('nut'..i..'ang', 'nut'..i, -360+(360*((i%3)*2)), nutvel[i])
        runTimer('nutimg'..i, .1)
        runTimer('nutbeat',2.1)
    end


    makeSquare('bver', 0, 25, 202, 30, 0x1C1D2C); setBlendMode('bver', 'add'); screenCenter('bver', 'x')
    makeText('tver', dialogTable['version']..gamever, 1280, 0, 26, 20)

    -- VARS

    opt = 1

    list = {
        l0 = {'fulls','down','showctrl','vibration','lang','voicelang'},
        l1 = {'fps','fx','move','underlay','opp','blood'},
        l2 = {'master','music','sound','dialog','grunts'},
        l3 = {'ñ'},
        l4 = {'credits', 'psychopts', 'unlockall', 'infmoney'}, -- web port: Psych options, cheats
    }

    if mob then
        list.l0 = {'down','vibration','lang','voicelang'}
    end


    -- OPTIONS

    opty = {310, 281, 303, 336, 336, 336, 360, 442, 442}

    makeSquare('bopt0', 498, 310, 35, 16); makeSquare('bopt1', 543, 281, 584, 45); makeSquare('bopt2', 1137, 303, 46, 47, 0x1C1D2C); setBlendMode('bopt2', 'add')
    makeSquare('bopt3', 498, 336, 473, 96, 0x1C1D2C); setBlendMode('bopt3', 'add')
    makeSquare('bopt4', 981, 336, 110, 14); makeSquare('bopt5', 1101, 336, 26, 14); makeSquare('bopt6', 981, 360, 202, 72);
    makeSquare('bopt7', 628, 442, 425, 14); makeSquare('bopt8', 1063, 442, 74, 14, 0x1C1D2C); setBlendMode('bopt8', 'add')

    makeText('topt', 'EXAMPLE', 0, 574, 248, 48); setTextFont('topt', 'nabla.ttf'); setProperty('topt.color', 0xFFFFFF); setTextBorder('topt', 3, '000000')
    makeText('dopt', 'example', 456, 509, 344, 20); makeText('vopt', '?', 202, 981, 357, 60); setProperty('vopt.color', 0x000000); setTextAlignment('dopt', 'left')
    setTextFont('vopt', 'audex.ttf')

    if mob then
        makeText('less', '-', 0, 960, 355, 64); setProperty('less.color', 0xFFFFFF); setTextBorder('less', 3, '000000')
        makeSquare('lessbox', 960-3, 355, 120, 100, 0x1C1D2C); setProperty('lessbox.alpha', 0)

        makeText('more', '+', 0, 1165, 355, 64); setProperty('more.color', 0xFFFFFF); setTextBorder('more', 3, '000000')
        makeSquare('morebox', 1083, 355, 120, 100, 0x1C1D2C); setProperty('morebox.alpha', 0)
    end

    -- INPUT MENU

    inputcat = 1

    makeSquare('binp1', 442, 270, 753, 190, 0x1C1D2C); setBlendMode('binp1', 'add'); setProperty('binp1.visible', false)
    makeSquare('binp2', 442, 270+202, 753, 190, 0x1C1D2C); setBlendMode('binp2', 'add'); setProperty('binp2.visible', false); setProperty('binp2.alpha', 0)

    makeSquare('scinp', 591, 222, 196, 10, 0xFFFFFF); setBlendMode('scinp', 'add'); setProperty('scinp.visible', false)
    makeSquare('bcinp1', 591, 167, 196, 50, 0xFFFFFF); setBlendMode('bcinp1', 'add')
    makeSquare('bcinp2', 798, 167, 196, 50, 0x1C1D2C); setBlendMode('bcinp2', 'add')

    makeText('tcinp1', 'EXAMPLE', 196, 591, 164, 32); setTextFont('tcinp1', 'nabla.ttf'); setProperty('tcinp1.color', 0x000000)
    makeText('tcinp2', 'EXAMPLE', 196, 798, 164, 32); setTextFont('tcinp2', 'nabla.ttf')


    if not getDataFromSave('TH2L', 'mobile') then
        makeSprite('keyb1', 'keyboard', 468, 315); setBlendMode('keyb1', 'add')
        makeSprite('keyb2', 'keyboard', 468, 315+202); setBlendMode('keyb2', 'add'); setProperty('keyb2.alpha', 0)
    else
        makeSprite('keyb1', 'mobile', 478, 315+10); setBlendMode('keyb1', 'add')
        makeSprite('keyb2', 'mobile', 478, 315+212); setBlendMode('keyb2', 'add'); setProperty('keyb2.alpha', 0)
    end

    makeSprite('gamp1', 'gamepad', 468, 309); setBlendMode('gamp1', 'add')
    makeSprite('gamp2', 'gamepad', 468, 309+202); setBlendMode('gamp2', 'add'); setProperty('gamp2.alpha', 0)


    for i = 1, 2 do
        setProperty('bcinp'..i..'.visible', false); setProperty('tcinp'..i..'.visible', false)
        setProperty('keyb'..i..'.visible', false); setProperty('gamp'..i..'.visible', false)
    end


    skeys = {'note', 'note', 'note', 'note', 'pet', 'slot1'}
    fkeys = {'basic', 'sec', 'special', 'block', 'switch', 'slot2'}

    ssave = {'left', 'down', 'up', 'right', 'pet', 'item1', 'auto'}
    fsave = {'basic', 'sec', 'special', 'block', 'switch', 'item2', 'switch'}

    makeSprite('s_key6', 'icon/auto', 640+(4*90), 290); makeSprite('f_key6', 'icon/auto', 640+(4*90), 372)
    setProperty('s_key6.alpha', 0); setProperty('f_key6.alpha', 0)
    setProperty('s_key6.visible', false); setProperty('f_key6.visible', false)

    makeText('s_t6', 'KEY', 70, 640+(4*90), 290+50, 13); setProperty('s_t6.color', 0xFFFFFF); setTextBorder('s_t6', 3, '000000')
    setProperty('s_t6.visible', false); setProperty('s_t6.letterSpacing', -1)

    makeText('f_t6', 'KEY', 70, 640+(4*90), 372+50, 13); setProperty('f_t6.color', 0xFFFFFF); setTextBorder('f_t6', 3, '000000')
    setProperty('f_t6.visible', false); setProperty('s_t6.letterSpacing', -1)

    for i = 0, 5 do
        makeSprite('s_key'..i, 'icon/'..skeys[i+1], 640+(i*90), 290)
        makeText('s_t'..i, 'KEY', 70, 640+(i*90), 290+50, 13); setProperty('s_t'..i..'.color', 0xFFFFFF); setTextBorder('s_t'..i, 3, '000000')
        setProperty('s_t'..i..'.letterSpacing', -1)

        makeSprite('f_key'..i, 'icon/'..fkeys[i+1], 640+(i*90), 372)
        makeText('f_t'..i, 'KEY', 70, 640+(i*90), 372+50, 13); setProperty('f_t'..i..'.color', 0xFFFFFF); setTextBorder('f_t'..i, 3, '000000')
        setProperty('f_t'..i..'.letterSpacing', -1)

        setProperty('s_key'..i..'.visible', false); setProperty('s_t'..i..'.visible', false)
        setProperty('f_key'..i..'.visible', false); setProperty('f_t'..i..'.visible', false)
    end


    setProperty('s_key1.angle', -90); setProperty('s_key2.angle', 90); setProperty('s_key3.angle', 180)

    makeSquare('__', 0, 0, 1280, 720, 0xC2D0FF); setProperty('__.alpha', 0)

    updateList(0)

    setProperty('loopSong', true)

    -- 

    makeSquare('bnkeybind', 0, 200, 400, 40, 0x000000); screenCenter('bnkeybind', 'x')
    makeSquare('bkeybind', 0, 0, 1280, 160, 0x000000); screenCenter('bkeybind', 'y')
    makeSquare('barkeybind', 0, 460, 150, 15, 0xFFFFFF); screenCenter('barkeybind', 'x')

    makeText('tnkeybind', 'KEY', 1280, 0, 180, 45); setProperty('tnkeybind.color', 0xFFFFFF); setTextBorder('tnkeybind', 4, '000000')
    makeText('tkeybind', 'KEY', 1280, 0, 300, 93); setProperty('tkeybind.color', 0xFFFFFF); setTextBorder('tkeybind', 4, '000000')

    setProperty('bnkeybind.visible', false); setProperty('bkeybind.visible', false); setProperty('barkeybind.visible', false)
    setProperty('tnkeybind.visible', false); setProperty('tkeybind.visible', false)

    makeText('test', 'hola', 0, 0, 0, 24); setProperty('test.alpha', 0)
end





function onCreatePost()
    makeSprite('cursor', '', 0, 0)

    if getDataFromSave('TH2L', 'mobile') then

        makeAnimatedLuaSprite('touchpress', 'press', -200, -200); addLuaSprite('touchpress', true)
        addAnimationByPrefix('touchpress', 'anim', 'anim', 16, false); setObjectCamera('touchpress', 'other')
        scaleObject('touchpress', .75, .75, true); setBlendMode('touchpress', 'add')

        setProperty('cursor.visible', false)
    end
end

function onSongStart()
    if not music then
        music = true
        playMusic('ost/options', .6*getDataFromSave('TH2L', 'music'), true)
    end
end


---------------
function onUpdate()

    if keyboardPressed('F1') then
        setPropertyFromClass('backend.Conductor', 'offset', (getSave('offset') or 0) + -1)
        setSave('offset', getPropertyFromClass('backend.Conductor', 'offset'))
        setTextString('test', 'Offset: '..getPropertyFromClass('backend.Conductor', 'offset'))
        setProperty('test.alpha', 1)
        doTweenAlpha('test', 'test', 0, 1, 'expoIn')

    elseif keyboardPressed('F2') then
        setPropertyFromClass('backend.Conductor', 'offset', (getSave('offset') or 0) + 1)
        setSave('offset', getPropertyFromClass('backend.Conductor', 'offset'))
        setTextString('test', 'Offset: '..getPropertyFromClass('backend.Conductor', 'offset'))
        setProperty('test.alpha', 1)
        doTweenAlpha('test', 'test', 0, 1, 'expoIn')
    end

    if keyboardJustPressed('F3') then
        setSave('mobile', not getDataFromSave('TH2L', 'mobile'))

        setTextString('test', 'Mobile: '..tostring(getDataFromSave('TH2L', 'mobile')))
        setProperty('test.alpha', 1)
        doTweenAlpha('test', 'test', 0, 1, 'expoIn')
    end

    if not getDataFromSave('TH2L', 'mobile') then
        setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

        if mouseClicked() then
            playSound('ui/click', .5*getDataFromSave('TH2L', 'sound'), 'click'); setSoundPitch('click', getRandomFloat(1.4,1.6))
        end

        if mouseReleased() then
            playSound('ui/toc', .8*getDataFromSave('TH2L', 'sound'), 'toc'); setSoundPitch('toc', getRandomFloat(1,1.2))
        end
    else
        

        if mouseClicked() then
            setProperty('touchpress.x', getMouseX('other')-42); setProperty('touchpress.y', getMouseY('other')-27)
            playAnim('touchpress', 'anim', true)
        end
    end
end

function onUpdatePost()

    for i = 0, 5 do
        if mouseOverlaps('hcat'..i) and getProperty('__.alpha') ~= .5 then
            if getProperty('bcat'..i..'.color') == 0x1C1D2C or getProperty('bcat'..i..'.color') == 0x291C2B then
                setProperty('bcat'..i..'.color', 0xFFFFFF)
                setProperty('dcat'..i..'.color', 0xFFFFFF)
                setProperty('tcat'..i..'.color', 0x000000)

                setProperty('tcat'..i..'.letterSpacing', 3)
                setTextSize('tcat'..i, 48)

                v = i
                if getDataFromSave('TH2L', 'mobile') and i > 3 then v = i-1 end
                doTweenY('ytcat'..i, 'tcat'..i, (categoryPos-10)+(79*v), .5, 'expoOut')

                setProperty('tcat'..i..'.x', 113-40)
                doTweenX('xtcat'..i, 'tcat'..i, 113-20, .5, 'expoOut')

                doTweenX('xbcat'..i, 'bcat'..i, 100, .5, 'expoOut')
                startTween('bcat'..i, 'bcat'..i..'.scale', {x = 1.15, y = 1}, .5, {ease = 'expoOut'})

                doTweenX('xdcat'..i, 'dcat'..i, 417, .3, 'expoOut')
                startTween('sdcat'..i, 'dcat'..i..'.scale', {x = 4, y = 1.5}, .5, {ease = 'expoOut'})

                -- sfx

                playSound('ui/select3', .7*getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(.9, 1.1))
            end

            if i ~= 5 and mouseClicked() then
                cat = i; opt = 1
                updateList(0)

                v = i
                if getDataFromSave('TH2L', 'mobile') and i > 3 then v = i-1 end
                doTweenY('y>', '>', (categoryPos+9)+(79*v), .3, 'expoOut')
            end

            if i == 5 and mouseClicked() then
                setPropertyFromClass('backend.Difficulty', 'list', {getDataFromSave('TH2L', 'pre-optionsDiff') or 'Normal'})
                
                loadSong(getDataFromSave('TH2L', 'pre-options') or 'main-menu')
                setDataFromSave('TH2L', 'pre-options', nil)
                setDataFromSave('TH2L', 'pre-optionsDiff', nil)
            end
        else
            if getProperty('bcat'..i..'.color') == 0xFFFFFF then

                setProperty('bcat'..i..'.color', 0x1C1D2C)
                setProperty('dcat'..i..'.color', 0xC2D0FF)
                setProperty('tcat'..i..'.color', 0xC2D0FF)

                setProperty('tcat'..i..'.letterSpacing', 0)
                setTextSize('tcat'..i, 32)

                v = i
                if getDataFromSave('TH2L', 'mobile') and i > 3 then v = i-1 end
                doTweenY('ytcat'..i, 'tcat'..i, (categoryPos+1)+(79*v), .5, 'expoOut')

                doTweenX('xtcat'..i, 'tcat'..i, 113, .5, 'expoOut')

                doTweenX('xbcat'..i, 'bcat'..i, 80, .5, 'expoOut')
                startTween('bcat'..i, 'bcat'..i..'.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

                setProperty('dcat'..i..'.x', 80)
                doTweenX('xdcat'..i, 'dcat'..i, 90, .5, 'expoOut')
                startTween('sdcat'..i, 'dcat'..i..'.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

                setProperty('bcat5.color', 0x291C2B); setProperty('dcat5.color', 0xDEC2FF); setProperty('tcat5.color', 0xDEC2FF)
            end
        end
    end

    if getProperty('__.alpha') ~= .5 then


        if keyboardJustPressed('E') or anyGamepadJustPressed('RIGHT_SHOULDER') then
            cat = cat+1; opt = 1

            if cat > 4 then cat = 0 end

            updateList(0)

            doTweenY('y>', '>', (categoryPos+9)+(79*cat), .3, 'expoOut')
        end

        if keyboardJustPressed('Q') or anyGamepadJustPressed('LEFT_SHOULDER') then
            cat = cat-1; opt = 1

            if cat < 0 then cat = 4 end

            updateList(0)

            doTweenY('y>', '>', (categoryPos+9)+(79*cat), .3, 'expoOut')
        end

        if keyJustPressed('back') then
            loadSong(getDataFromSave('TH2L', 'pre-options') or 'main-menu')
            setDataFromSave('TH2L', 'pre-options', nil)
        end

    end


    -- change option

    if cat ~= 3 then


        if not getDataFromSave('TH2L', 'mobile') then

            if mouseOverlaps('bopt6') then
                if getProperty('bopt6.color') == 0xFFFFFF then
                    setProperty('bopt6.color', 0xC2D0FF)

                    -- sfx

                    playSound('ui/select3', .7*getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(.9, 1.1))
                end


                if mouseClicked('left') or keyJustPressed('ui_right') then
                    setTextString('vopt', optionSave(list['l'..cat][opt], 1))

                elseif mouseClicked('right') or keyJustPressed('ui_left') then
                    setTextString('vopt', optionSave(list['l'..cat][opt], -1))
                end
            else

                if getProperty('bopt6.color') == 0xC2D0FF then
                    setProperty('bopt6.color', 0xFFFFFF)
                end
            end

        
            
        else

            if mouseOverlaps('morebox') and mouseClicked() then
                setTextString('vopt', optionSave(list['l'..cat][opt], 1))

            elseif mouseOverlaps('lessbox') and mouseClicked() then
                setTextString('vopt', optionSave(list['l'..cat][opt], -1))
            end
        end









        for i = 1, 4 do
            if mouseOverlaps('u_bops'..i) and getProperty('u_bops'..i..'.visible') then
                if getProperty('u_bops'..i..'.color') == 0x1C1D2C then
                    setProperty('u_bops'..i..'.color', 0x3E4272)

                    -- sfx

                    playSound('ui/select3', .7*getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(.9, 1.1))
                end

                if mouseClicked() or keyJustPressed('accept') then
                    updateList(-i)
                end
            else
                if getProperty('u_bops'..i..'.color') == 0x3E4272 then
                    setProperty('u_bops'..i..'.color', 0x1C1D2C)
                end
            end



            if mouseOverlaps('l_bops'..i) and getProperty('l_bops'..i..'.visible') then
                if getProperty('l_bops'..i..'.color') == 0x1C1D2C then
                    setProperty('l_bops'..i..'.color', 0x3E4272)

                    -- sfx

                    playSound('ui/select3', .7*getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(.9, 1.1))
                end

                if mouseClicked() or keyJustPressed('accept') then
                    updateList(i)
                end
            else
                if getProperty('l_bops'..i..'.color') == 0x3E4272 then
                    setProperty('l_bops'..i..'.color', 0x1C1D2C)
                end
            end
        end


        if getPropertyFromClass('flixel.FlxG', 'mouse.wheel') == 1 or keyJustPressed('ui_up') then
            updateList(-1)
        end

        if getPropertyFromClass('flixel.FlxG', 'mouse.wheel') == -1 or keyJustPressed('ui_down') then
            updateList(1)
        end

    else


        if getProperty('__.alpha') ~= .5 then

            for i = 1, 2 do

                if mouseOverlaps('bcinp'..i) and luaSpriteExists('bcinp'..i) then
                    if getProperty('bcinp'..i..'.color') == 0x1C1D2C then
                        setProperty('bcinp'..i..'.color', 0x3E4272)
                    end

                    if inputcat ~= i and mouseClicked() then
                        inputCategory(i)
                    end
                else
                    if getProperty('bcinp'..i..'.color') == 0x3E4272 then
                        setProperty('bcinp'..i..'.color', 0x1C1D2C)
                    end
                end


                
                if mouseOverlaps('keyb'..i) then
                    if mouseClicked() then switchDevice(i) end

                    setProperty('keyb'..i..'.color', 0xC2D0FF)

                else
                    setProperty('keyb'..i..'.color', 0xFFFFFF)
                end


                if mouseOverlaps('gamp'..i) then
                    setProperty('gamp'..i..'.color', 0xC2D0FF)

                else
                    setProperty('gamp'..i..'.color', 0xFFFFFF)
                end
            end




            --

            for i = 0, 6 do
                if mouseOverlaps('s_key'..i) then
                    if getProperty('s_key'..i..'.color') == 0xFFFFFF then
                        setProperty('s_key'..i..'.color', 0xC2D0FF)

                        startTween('ss_key'..i, 's_key'..i..'.scale', {x = gs*1.1, y = gs*1.1}, .5, {ease = 'elasticOut'})

                        playSound('ui/select3', .5*getDataFromSave('TH2L', 'sound'), 'scroll')
                        setSoundPitch('scroll', getRandomFloat(.9, 1.1))
                    end

                    if getProperty('s_key'..i..'.alpha') == 1 and mouseClicked() then
                        changeKeybind(i, 's')
                    end
                else
                    if getProperty('s_key'..i..'.color') == 0xC2D0FF then
                        setProperty('s_key'..i..'.color', 0xFFFFFF)

                        startTween('ss_key'..i, 's_key'..i..'.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})
                    end
                end

                if mouseOverlaps('f_key'..i) then
                    if getProperty('f_key'..i..'.color') == 0xFFFFFF then
                        setProperty('f_key'..i..'.color', 0xC2D0FF)

                        startTween('sf_key'..i, 'f_key'..i..'.scale', {x = gs*1.1, y = gs*1.1}, .5, {ease = 'elasticOut'})

                        playSound('ui/select3', .5*getDataFromSave('TH2L', 'sound'), 'scroll')
                        setSoundPitch('scroll', getRandomFloat(.9, 1.1))
                    end

                    if getProperty('f_key'..i..'.alpha') == 1 and mouseClicked() then
                        changeKeybind(i, 'f')
                    end
                else
                    if getProperty('f_key'..i..'.color') == 0xC2D0FF then
                        setProperty('f_key'..i..'.color', 0xFFFFFF)

                        startTween('sf_key'..i, 'f_key'..i..'.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})
                    end
                end

            end

        else

            if (keybind_save == 'key_' or keybind_save == 'key2_') and getTextString('tkeybind') == '> _ <' then
                keyID = callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})
                keyName = callMethodFromClass('flixel.input.keyboard._FlxKey.FlxKey_Impl_', 'toString', {keyID});

                KEYNUM = keyID
                KEYSTRING = keyName
                setTextString('tkeybind', '> '..(keyName or '_')..' <')

            end

            if (keybind_save == 'gmp_' or keybind_save == 'gmp2_') and getTextString('tkeybind') == '> _ <' then
                keyID = callMethodFromClass('flixel.FlxG', 'gamepads.lastActive.firstJustPressedID', {''})
                keyName = callMethodFromClass('flixel.input.gamepad._FlxGamepadInputID.FlxGamepadInputID_Impl_', 'toString', {keyID})

                KEYNUM = keyID
                KEYSTRING = keyName
                setTextString('tkeybind', '> '..(keyName or '_')..' <')

            end

            if getTextString('tkeybind') ~= '> _ <' then
                if keybind_type == 's' then
                    setDataFromSave('TH2L', keybind_save..ssave[keybind_id+1]..'-id', KEYNUM)
                    setDataFromSave('TH2L', keybind_save..ssave[keybind_id+1], KEYSTRING)
                    setTextString('s_t'..keybind_id, gmpAbrev(KEYSTRING))
                else
                    setDataFromSave('TH2L', keybind_save..fsave[keybind_id+1], KEYSTRING)
                    setTextString('f_t'..keybind_id, gmpAbrev(KEYSTRING))
                end

                playSound('ui/enter', getDataFromSave('TH2L', 'sound'), 'enter')
                doTweenAlpha('__', '__', 0, 1, 'expoOut')

                startTween('bnkeybind', 'bnkeybind.scale', {x = 0, y = 1}, .5, {ease = 'expoIn'})
                startTween('bkeybind', 'bkeybind.scale', {x = 0, y = 1}, .5, {ease = 'expoIn'})

                doTweenAlpha('tnkeybind', 'tnkeybind', 0, .5, 'expoIn')
                doTweenAlpha('tkeybind', 'tkeybind', 0, .5, 'expoIn')

                cancelTween('barkeybind'); setProperty('barkeybind.visible', false)

                
            end




        end

    end

end







function gmpAbrev(name)
    if name == 'LEFT_TRIGGER' then name = 'LT' end
    if name == 'RIGHT_TRIGGER' then name = 'RT' end
    if name == 'LEFT_SHOULDER' then name = 'LB' end
    if name == 'RIGHT_SHOULDER' then name = 'RB' end
    if name == 'LEFT_STICK_CLICK' then name = 'LS' end
    if name == 'RIGHT_STICK_CLICK' then name = 'RS' end
    return name
end



function updateKeybinds()
    if inputcat == 1 then
        if getDataFromSave('TH2L', 'device') ~= 'gamepad' then
            fkeyshow_save = 'key_'
            skeyshow_save = 'key_'
        else
            fkeyshow_save = 'gmp_'
            skeyshow_save = 'gmp_'
        end
    else
        if getDataFromSave('TH2L', 'device') ~= 'gamepad' then
            skeyshow_save = 'key_'
        else
            skeyshow_save = 'gmp_'
        end


        if getDataFromSave('TH2L', 'device2') ~= 'gamepad' then
            fkeyshow_save = 'key2_'
        else
            fkeyshow_save = 'gmp2_'
        end
    end

    for i = 0, 6 do

        skeyshow_name = getDataFromSave('TH2L', skeyshow_save..ssave[i+1]) or getDefaultKey(skeyshow_save..ssave[i+1])
        setTextString('s_t'..i, gmpAbrev(skeyshow_name))

        fkeyshow_name = getDataFromSave('TH2L', fkeyshow_save..fsave[i+1])
        if fkeyshow_name == nil or fkeyshow_name == '' then
            fkeyshow_name = getDefaultKey(fkeyshow_save..fsave[i+1])
        end

        setTextString('f_t'..i, gmpAbrev(fkeyshow_name))
    end
end


function getDefaultKey(name)
    -- keyboard
    if name == 'key_left' then return 'D' end
    if name == 'key_down' then return 'F' end
    if name == 'key_up' then return 'J' end
    if name == 'key_right' then return 'K' end
    if name == 'key_pet' then return 'E' end
    if name == 'key_auto' then return 'SHIFT' end

    if name == 'key_basic' or name == 'key2_basic' then return 'Z' end
    if name == 'key_sec' or name == 'key2_sec' then return 'X' end
    if name == 'key_special' or name == 'key2_special' then return 'C' end
    if name == 'key_block' or name == 'key2_block' then return 'CONTROL' end
    if name == 'key_switch' or name == 'key2_switch' then return 'SPACE' end
    if name == 'key_item1' then return 'ONE' end
    if name == 'key_item2' or name == 'key2_item2' then return 'TWO' end

    -- gamepad
    if name == 'gmp_left' then return 'LEFT_TRIGGER' end
    if name == 'gmp_down' then return 'LEFT_SHOULDER' end
    if name == 'gmp_up' then return 'RIGHT_SHOULDER' end
    if name == 'gmp_right' then return 'RIGHT_TRIGGER' end
    if name == 'gmp_pet' then return 'DPAD_UP' end
    if name == 'gmp_auto' then return 'A' end

    if name == 'gmp_basic' or name == 'gmp2_basic' then return 'X' end
    if name == 'gmp_sec' or name == 'gmp2_sec' then return 'RIGHT_SHOULDER' end
    if name == 'gmp_special' or name == 'gmp2_special' then return 'LEFT_SHOULDER' end
    if name == 'gmp_block' or name == 'gmp2_block' then return 'B' end
    if name == 'gmp_switch' or name == 'gmp2_switch' then return 'Y' end
    if name == 'gmp_item1' then return 'DPAD_LEFT' end
    if name == 'gmp_item2' or name == 'gmp2_item2' then return 'DPAD_RIGHT' end
end



function changeKeybind(id, type)

    if inputcat == 1 then
        if getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil then
            keybind_save = 'key_'
        else
            keybind_save = 'gmp_'
        end
    else
        if type == 's' then
            if getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil then
                keybind_save = 'key_'
            else
                keybind_save = 'gmp_'
            end
        end

        if type == 'f' then
            if getDataFromSave('TH2L', 'device2') == 'keyboard' or getDataFromSave('TH2L', 'device2') == nil then
                keybind_save = 'key2_'
            else
                keybind_save = 'gmp2_'
            end
        end
    end

    keybind_type = type
    keybind_id = id

    scaleObject('bnkeybind', 0, 1, false)
    startTween('bnkeybind', 'bnkeybind.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

    scaleObject('bkeybind', 0, 1, false)
    startTween('bkeybind', 'bkeybind.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

    doTweenAlpha('tnkeybind', 'tnkeybind', 1, .5, 'expoOut')
    doTweenAlpha('tkeybind', 'tkeybind', 1, .5, 'expoOut')

    setTextString('tkeybind', '> _ <')

    setTextString('tnkeybind', dialogTable['keybind'])

    --

    setProperty('barkeybind.scale.x', 1)
    doTweenX('barkeybind', 'barkeybind.scale', 0, 3)

    cancelTween('__')
    setProperty('__.alpha', .5)
    setProperty('bnkeybind.visible', true); setProperty('bkeybind.visible', true); setProperty('barkeybind.visible', true)
    setProperty('tnkeybind.visible', true); setProperty('tkeybind.visible', true)
end



function inputCategory(id)
    inputcat = id
    playSound('ui/click2', .2*getDataFromSave('TH2L', 'sound'), 'click2')
    setSoundPitch('click2', getRandomFloat(.9, 1.1))

    local ypos = {167, 137}

    for i = 1, 2 do
        setProperty('bcinp'..i..'.color', 0x1C1D2C); setProperty('tcinp'..i..'.color', 0xC2D0FF)
        doTweenY('y_bcinp'..i, 'bcinp'..i, ypos[id], .5, 'expoOut')
        doTweenY('y_tcinp'..i, 'tcinp'..i, ypos[id], .5, 'expoOut')
    end

    doTweenY('y_scinp', 'scinp', ypos[id]+55, .5, 'expoOut')

    setProperty('bcinp'..id..'.color', 0xFFFFFF)
    setProperty('tcinp'..id..'.color', 0x000000)
    doTweenX('x_scinp', 'scinp', getProperty('bcinp'..id..'.x'), .5, 'expoOut')

    if id == 1 then
        doTweenY('y_binp1', 'binp1', 270, .5, 'expoOut')
        doTweenY('y_binp2', 'binp2', 270+202, .5, 'expoOut')
        doTweenAlpha('a_binp2', 'binp2', 0, .5, 'expoOut')

        doTweenY('y_keyb1', 'keyb1', 315, .5, 'expoOut'); doTweenY('y_keyb2', 'keyb2', 315+202, .5, 'expoOut')
        doTweenY('y_gamp1', 'gamp1', 309, .5, 'expoOut'); doTweenY('y_gamp2', 'gamp2', 309+202, .5, 'expoOut')
        doTweenAlpha('a_keyb2', 'keyb2', 0, .5, 'expoOut'); doTweenAlpha('a_gamp2', 'gamp2', 0, .5, 'expoOut')


        --
        setProperty('s_key4.alpha', 1); setProperty('f_key4.alpha', 1)
        setProperty('s_key6.alpha', 0); setProperty('f_key6.alpha', 0)

        setProperty('s_t4.alpha', 1); setProperty('f_t4.alpha', 1)
        setProperty('s_t6.alpha', 0); setProperty('f_t6.alpha', 0)

        for i = 0, 6 do
            doTweenY('ys_key'..i, 's_key'..i, 290, .5, 'expoOut')
            doTweenY('yf_key'..i, 'f_key'..i, 372, .5, 'expoOut')
            doTweenY('ys_t'..i, 's_t'..i, 290+50, .5, 'expoOut')
            doTweenY('yf_t'..i, 'f_t'..i, 372+50, .5, 'expoOut')
        end
    else
        doTweenY('y_binp1', 'binp1', 219, .5, 'expoOut')
        doTweenY('y_binp2', 'binp2', 219+202, .5, 'expoOut')
        doTweenAlpha('a_binp2', 'binp2', 1, .5, 'expoOut')

        doTweenY('y_keyb1', 'keyb1', 264, .5, 'expoOut'); doTweenY('y_keyb2', 'keyb2', 264+202, .5, 'expoOut')
        doTweenY('y_gamp1', 'gamp1', 258, .5, 'expoOut'); doTweenY('y_gamp2', 'gamp2', 258+202, .5, 'expoOut')
        doTweenAlpha('a_keyb2', 'keyb2', 1, .5, 'expoOut'); doTweenAlpha('a_gamp2', 'gamp2', 1, .5, 'expoOut')


        --
        setProperty('s_key4.alpha', 0); setProperty('f_key4.alpha', 0)
        setProperty('s_key6.alpha', 1); setProperty('f_key6.alpha', 1)

        setProperty('s_t4.alpha', 0); setProperty('f_t4.alpha', 0)
        setProperty('s_t6.alpha', 1); setProperty('f_t6.alpha', 1)

        for i = 0, 6 do
            doTweenY('ys_key'..i, 's_key'..i, 270, .5, 'expoOut')
            doTweenY('yf_key'..i, 'f_key'..i, 480, .5, 'expoOut')
            doTweenY('ys_t'..i, 's_t'..i, 270+50, .5, 'expoOut')
            doTweenY('yf_t'..i, 'f_t'..i, 480+50, .5, 'expoOut')
        end
    end

    updateKeybinds()
end


function switchDevice(id)
    playSound('ui/click2', .3*getDataFromSave('TH2L', 'sound'), 'click2')
    setSoundPitch('click2', getRandomFloat(.9, 1.1))

    if id == 1 then
        devsave = 'device'
    else
        devsave = 'device2'
    end


    if getDataFromSave('TH2L', devsave) == 'keyboard' or getDataFromSave('TH2L', devsave) == nil then
        setDataFromSave('TH2L', devsave, 'gamepad')

    elseif getDataFromSave('TH2L', devsave) == 'gamepad' then
        setDataFromSave('TH2L', devsave, 'keyboard')
    end

    setProperty('keyb'..id..'.visible', getDataFromSave('TH2L', devsave) == 'keyboard' or getDataFromSave('TH2L', devsave) == nil)
    setProperty('gamp'..id..'.visible', getDataFromSave('TH2L', devsave) == 'gamepad')

    if getProperty('gamp'..id..'.visible') then
        scaleObject('gamp'..id, gs*1.1, gs*1.1, false)
        startTween('sgamp'..id, 'gamp'..id..'.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})
    else
        scaleObject('keyb'..id, gs*1.1, gs*1.1, false)
        startTween('skeyb'..id, 'keyb'..id..'.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})
    end

    updateKeybinds()
    
end












function webCheats() -- web port: Options > Extra cheats
    if getDataFromSave('TH2L', 'cheat-unlockall') then
        -- not 'reprise': the menu lists it but it is not in this build of the mod
        local songsList = {'erazor', 'darken', 'overshadow', 'relevant', 'revamped', 're-train', 'pyroclastic'}
        for i = 1, #songsList do setDataFromSave('TH2L', 'unlock-'..songsList[i], true) end
        local items = {'work', 'darken', 'overshadow',
            'bonzer', 'chaos', 'silverine', 'maia', 'speedz', 'erazor', 'neru', 'kanxz', 'thedoor', 'toazt',
            'gf', 'miku', 'mei', 'drained',
            'death', 'witch', 'circle', 'line', 'diagonal', 'diamond', 'heart', 'moon', 'sun', 'star', 'haxe', 'lua'}
        for i = 1, #items do setDataFromSave('TH2L', items[i]..'_unlock', true) end
        setDataFromSave('TH2L', 'gachaFull', true)
        setDataFromSave('TH2L', 'unlock-reprise', nil)
    end
    if getDataFromSave('TH2L', 'cheat-infmoney') then
        setDataFromSave('TH2L', 'discs', 19999); setDataFromSave('TH2L', 'coins', 199); setDataFromSave('TH2L', 'keys', 29)
    end
    flushSaveData('TH2L')
end

function optionSave(name, add)
    var = 'nil'; save = 'nil'; type = 'nil'

    if name == 'fulls' then -- FULLSCREEN

        if add ~= 0 then
            if getPropertyFromClass('openfl.Lib', 'application.window.fullscreen') then
                setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', false)
            else
                setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', true)
            end
        end

        var = getPropertyFromClass('openfl.Lib', 'application.window.fullscreen')


    elseif name == 'down' then -- DOWNSCROLL
        save = 'downscroll'; type = 'bool'
  

    elseif name == 'showctrl' then -- SHOW CONTROLS
        save = 'showctrl'; type = 'bool'

    elseif name == 'vibration' then -- GAMEPAD RUMBLE
        save = 'gamepad-rumble'; type = 'bool'

    elseif name == 'lang' then -- GAME LANGUAGE
        save = 'language'; type = 'list'
        varlist = {'EN', 'ES'}

    elseif name == 'voicelang' then -- VOICELINES LANG
        save = 'voices-lang'; type = 'list'
        varlist = {'EN', 'ES'}



    elseif name == 'fps' then -- FPS
        save = 'fps'; type = 'list'
        varlist = {30, 60, 120, 180, 240, 300}

    elseif name == 'fx' then -- REDUCED VF
        save = 'reducedfx'; type = 'bool'

    elseif name == 'move' then -- REDUCED MOVEMENT
        save = 'reducedmove'; type = 'bool'

    elseif name == 'underlay' then -- ENEMY NOTES
        save = 'underlay'; type = 'bool'

    elseif name == 'opp' then -- ENEMY NOTES
        save = 'opponentNotes'; type = 'bool'

    elseif name == 'blood' then -- BLEEDING
        save = 'blood'; type = 'bool'

    elseif name == 'master' then -- GAME VOLUME
        save = 'master'; type = 'list'
        varlist = {0, .1, .2, .3, .4, .5, .6, .7, .8, .9, 1}

    elseif name == 'music' then -- MUSIC VOLUME
        save = 'music'; type = 'list'
        varlist = {0, .25, .5, .75, 1}

    elseif name == 'sound' then -- SOUND VOLUME
        save = 'sound'; type = 'list'
        varlist = {0, .25, .5, .75, 1}

    elseif name == 'dialog' then -- SOUND VOLUME
        save = 'dialog'; type = 'list'
        varlist = {0, .25, .5, .75, 1}

    elseif name == 'grunts' then -- GRUNTS
        save = 'grunts'; type = 'bool'



    elseif name == 'mobile' then -- MOBILE BUTTOMS
        save = 'mobile'; type = 'bool'

    elseif name == 'credits' then
        if add ~= 0 then
            loadSong('credits')
        end

    elseif name == 'psychopts' then -- web port: Psych Engine's own options menu
        if add ~= 0 then
            openPsychOptions()
        end

    elseif name == 'unlockall' then -- web port: UNLOCK EVERYTHING
        save = 'cheat-unlockall'; type = 'bool'

    elseif name == 'infmoney' then -- web port: INFINITE MONEY
        save = 'cheat-infmoney'; type = 'bool'
        
    end







    --


    if type == 'bool' then
        if add ~= 0 then
            setDataFromSave('TH2L', save, not getDataFromSave('TH2L', save))
        end

        var = getDataFromSave('TH2L', save) or false


        if add ~= 0 and name == 'mobile' then
            loadSong(loadedSongName)
        end

        if add ~= 0 and var and (name == 'unlockall' or name == 'infmoney') then -- web port cheats
            webCheats()
        end

        if add ~= 0 and name == 'vibration' and var then
            gamepadRumble(.8, 500)
        end

    elseif type == 'list' then
        varid = 0

        if getDataFromSave('TH2L', save) == nil then
            setDataFromSave('TH2L', save, 0)
        end

        for i = 1, #varlist do
            if name ~= 'master' then
                if getDataFromSave('TH2L', save) == varlist[i] then
                    varid = i
                end
            else
                if getPropertyFromClass('flixel.FlxG', 'sound.volume') == varlist[i] then
                    varid = i
                end
            end
        end

        varid = (varid or 0) + add

        if varid < 1 then varid = #varlist end
        if varid > #varlist then varid = 1 end

        setDataFromSave('TH2L', save, varlist[varid])
        if name == 'master' then
            setPropertyFromClass('flixel.FlxG', 'sound.volume', varlist[varid])
        end

        if name == 'lang' and add ~= 0 then
            updateLang()
        end



        var = getDataFromSave('TH2L', save)

        if name == 'master' then
            var = getPropertyFromClass('flixel.FlxG', 'sound.volume')
        end
    

        if name == 'fps' then
            setPropertyFromClass('flixel.FlxG', 'drawFramerate', var)
            setPropertyFromClass('flixel.FlxG', 'updateFramerate', var)
        end

        if name == 'master' then
            setPropertyFromClass('flixel.FlxG', 'sound.volume', var)
        end

        if name == 'music' then
            setSoundVolume(_, .6*var)
        end

        if cat == 2 then
            var = var*100
        end

    end




    if add ~= 0 then
        playSound('ui/click2', .3*getDataFromSave('TH2L', 'sound'), 'click2')
        setSoundPitch('click2', getRandomFloat(.9, 1.1))

        scaleObject('bopt6', 1+(.05*add), 1-(.05*add), false)
        startTween('sbopt6', 'bopt6.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
    end



    --

    if var == true then
        var = 'O'
    elseif var == false then
        var = 'X'
    end

    return tostring(var)
end



function updateList(num)

    -- INPUT MENU

    local cat3 = not (cat == 3)
    for i = 0, 8 do setProperty('bopt'..i..'.visible', cat3) end
    setProperty('topt.visible', cat3); setProperty('dopt.visible', cat3); setProperty('vopt.visible', cat3)

    --

    setProperty('keyb1.visible', getDataFromSave('TH2L', 'device') == 'keyboard' or getDataFromSave('TH2L', 'device') == nil)
    setProperty('gamp1.visible', getDataFromSave('TH2L', 'device') == 'gamepad')

    setProperty('keyb2.visible', getDataFromSave('TH2L', 'device2') == 'keyboard' or getDataFromSave('TH2L', 'device2') == nil)
    setProperty('gamp2.visible', getDataFromSave('TH2L', 'device2') == 'gamepad')
    

    for i = 1, 2 do
        setProperty('bcinp'..i..'.visible', not cat3); setProperty('tcinp'..i..'.visible', not cat3)
        setProperty('binp'..i..'.visible', not cat3)
    end

    setProperty('scinp.visible', not cat3)

    setTextString('tcinp1', dialogTable['single']); setTextString('tcinp2', dialogTable['coop'])


    for i = 0, 6 do
        setProperty('s_key'..i..'.visible', not cat3); setProperty('s_t'..i..'.visible', not cat3)
        setProperty('f_key'..i..'.visible', not cat3); setProperty('f_t'..i..'.visible', not cat3)
    end

    if cat3 == true then
        setProperty('keyb1.visible', false); setProperty('keyb2.visible', false)
        setProperty('gamp1.visible', false); setProperty('gamp2.visible', false)
    else
        updateKeybinds()
    end

    -- 




    opt = opt + num

    if opt < 1 then
        opt = 1
        return
    elseif opt > #list['l'..cat] then
        opt = #list['l'..cat]
        return
    end

    playSound('ui/roll', .2*getDataFromSave('TH2L', 'sound'), 'roll')
    setSoundPitch('roll', getRandomFloat(.9, 1.1))

    if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(.8, 100) end

    force = 30*num

    if num ~= 0 then
        doTweenY('backdrop', 'backdrop', getProperty('backdrop.y')-(12*num), .5, 'expoOut')
    end

    local var = list['l'..cat][opt]
    setTextString('topt', dialogTable[var or '?'])
    setTextString('dopt', dialogTable['desc_'..(var or '?')])
    setTextString('vopt', optionSave(var, 0))

    for i = 1, 4 do -- upper ops
        setTextString('u_tops'..i, dialogTable[list['l'..cat][opt - i] or '?'])
        setTextString('u_vops'..i, optionSave(list['l'..cat][opt - i], 0))
        --
        local bool = (opt - i > 0)
        setProperty('u_bops'..i..'.visible', bool)
        setProperty('u_sops'..i..'.visible', bool)
        setProperty('u_tops'..i..'.visible', bool)
        setProperty('u_vops'..i..'.visible', bool)

        -- anim
        setProperty('u_bops'..i..'.y', getProperty('u_bops'..i..'.y')+force)
        setProperty('u_sops'..i..'.y', getProperty('u_sops'..i..'.y')+force)
        setProperty('u_tops'..i..'.y', getProperty('u_tops'..i..'.y')+force)
        setProperty('u_vops'..i..'.y', getProperty('u_vops'..i..'.y')+force)

        doTweenY('yu_bops'..i, 'u_bops'..i, 251+(-69*i), .5, 'expoOut')
        doTweenY('yu_sops'..i, 'u_sops'..i, 261+(-69*i), .5, 'expoOut')
        doTweenY('yu_tops'..i, 'u_tops'..i, 256+(-69*i), .5, 'expoOut')
        doTweenY('yu_vops'..i, 'u_vops'..i, 264-4+(-69*i), .5, 'expoOut')


        ---------------------------------------------------------------------
        setTextString('l_tops'..i, dialogTable[list['l'..cat][opt + i] or '?'])
        setTextString('l_vops'..i, optionSave(list['l'..cat][opt + i] or '?', 0))
        --
        local bool = (opt + i < (#list['l'..cat]+1))
        setProperty('l_bops'..i..'.visible', bool)
        setProperty('l_sops'..i..'.visible', bool)
        setProperty('l_tops'..i..'.visible', bool)
        setProperty('l_vops'..i..'.visible', bool)

        if getDataFromSave('TH2L', 'mobile') then
            boolMob = not (cat == 4)
            setProperty('less.visible', boolMob)
            setProperty('more.visible', boolMob)
        end

        -- anim
        setProperty('l_bops'..i..'.y', getProperty('l_bops'..i..'.y')+force)
        setProperty('l_sops'..i..'.y', getProperty('l_sops'..i..'.y')+force)
        setProperty('l_tops'..i..'.y', getProperty('l_tops'..i..'.y')+force)
        setProperty('l_vops'..i..'.y', getProperty('l_vops'..i..'.y')+force)

        doTweenY('yl_bops'..i, 'l_bops'..i, 427+(69*i), .5, 'expoOut')
        doTweenY('yl_sops'..i, 'l_sops'..i, 437+(69*i), .5, 'expoOut')
        doTweenY('yl_tops'..i, 'l_tops'..i, 432+(69*i), .5, 'expoOut')
        doTweenY('yl_vops'..i, 'l_vops'..i, 440-4+(69*i), .5, 'expoOut')
    end

    for i = 0, 8 do
        setProperty('bopt'..i..'.y', opty[i+1]+force)
        doTweenY('y_bopt'..i, 'bopt'..i, opty[i+1], .5, 'expoOut')
    end

    



    setProperty('topt.y', 248+force)
    doTweenY('y_topt', 'topt', 248, .5, 'expoOut')

    setProperty('dopt.y', 344+force)
    doTweenY('y_dopt', 'dopt', 344, .5, 'expoOut')

    setProperty('vopt.y', 357+force)
    doTweenY('y_vopt', 'vopt', 357, .5, 'expoOut')
end

function updateLang()
    dialogTable = getSortedCSV('dialogs/options.csv', getDataFromSave('TH2L', 'language'))
    updateList(0); optionSave('lang', 0)

    setTextString('ttit', dialogTable['options'])
    setTextString('tver', dialogTable['version']..gamever)

    for i = 0, 5 do
        setTextString('tcat'..i, dialogTable[i..'cat'])
    end
end


---------------
function onTimerCompleted(tag)
    if tag == 'nutbeat' then
        nutbeat = true
    end

    for i = 1, 6 do
        if tag == 'nutimg'..i then
            if getRandomBool(50) then
                if getProperty('nut'..i..'.flipX') then
                    setProperty('nut'..i..'.flipX', false)
                else
                    setProperty('nut'..i..'.flipX', true)
                end
            else
                if getProperty('nut'..i..'.flipY') then
                    setProperty('nut'..i..'.flipY', false)
                else
                    setProperty('nut'..i..'.flipY', true)
                end
            end

            runTimer('nutimg'..i, .5)
        end
    end
end

function onTweenCompleted(tag)
    for i = 1, 6 do
        if tag == 'nut'..i..'ang' then
            setProperty('nut'..i..'.angle', 0)
            doTweenAngle('nut'..i..'ang', 'nut'..i, -360+(360*((i%3)*2)), nutvel[i])
        end
    end

    if tag == 'barkeybind' then
        doTweenAlpha('__', '__', 0, 1, 'expoOut')

        startTween('bnkeybind', 'bnkeybind.scale', {x = 0, y = 1}, .5, {ease = 'expoIn'})
        startTween('bkeybind', 'bkeybind.scale', {x = 0, y = 1}, .5, {ease = 'expoIn'})

        doTweenAlpha('tnkeybind', 'tnkeybind', 0, .5, 'expoIn')
        doTweenAlpha('tkeybind', 'tkeybind', 0, .5, 'expoIn')
    end
end

function onStepHit()
    --setTextString('test', 'step: '..curStep)

    if curStep % 4 == 0 then

        --if nutbeat then
            --for i = 1, 6 do
                --local force = getDataFromSave('TH2L', 'music')*.1
                --scaleObject('nut'..i, gs*(1+force), gs*(1+force), false)
                --startTween('nut'..i, 'nut'..i..'.scale', {x = gs, y = gs}, .7, {ease = 'expoOut'})
            --end
       --end

    end
end

---------------

function makeSprite(tag, dir, x, y)
    if tag ~= 'cursor' then
        dir = 'game_interface/options/'..dir
    else
        dir = 'game_interface/cursor_o'
    end

    makeLuaSprite(tag, dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs)
    setProperty(tag..'.antialiasing', true)
    addLuaSprite(tag)

    txtorder = getObjectOrder(tag)
end

function makeSquare(tag, x, y, w, h, c)
    makeLuaSprite(tag, nil, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'other'); makeGraphic(tag, w, h, 'FFFFFF')
    setProperty(tag..'.color', c or 0xFFFFFF)

    txtorder = getObjectOrder(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setTextSize(tag, s); setTextFont(tag, 'righteous.ttf'); setTextBorder(tag, 0); setProperty(tag..'.color', 0xC2D0FF)
    setObjectCamera(tag, 'other'); setProperty(tag..'.antialiasing', true)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

---------------

function mouseOverlaps(obj)
    if inputsel ~= 0 then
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
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end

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