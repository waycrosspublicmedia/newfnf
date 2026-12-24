gs = 0.667
isPaused = false
isClosing = false

inputsel = 0

canCoop = false

function onCreate()
    setProperty('camOther.zoom', 1)
    dialogTable = getSortedCSV('dialogs/pause.csv', getDataFromSave('TH2L', 'language'))

    songArtist = '???'
    order = getSave('curOrder')

    if songName == 'BF ERAZOR' or songName == 'SINGER ERAZOR' then
        songArtist = 'rareblin ft. eden_essence'
        if difficultyName ~= 'COOP' then canCoop = true end
    elseif songName == 'GF ERAZOR' then
        songArtist = 'mathfunked & demonstep ft. alwk'

    elseif songName == 'BF DARKEN' or songName == 'SINGER DARKEN' then
        songArtist = 'maiandraw ft. thwl.bpm'
        if difficultyName ~= 'COOP' then canCoop = true end
    elseif songName == 'GF DARKEN' then
        songArtist = 'alwk ft. mathfunked'

    elseif songName == 'BF OVERSHADOW' or songName == 'SINGER OVERSHADOW' then
        songArtist = 'maiandraw'
        if difficultyName ~= 'COOP' then canCoop = true end
    elseif songName == 'GF OVERSHADOW' then
        songArtist = 'speedz'

    elseif songName == 'PYROCLASTIC' then
        songArtist = 'demonstep ft. raindow05, thwl.bpm'

    elseif songName == 'BF RELEVANT' or songName == 'SINGER RELEVANT' then
        songArtist = 'thwl.bpm'
        if difficultyName ~= 'COOP' then canCoop = true end
    elseif songName == 'GF RELEVANT' then
        songArtist = 'sodalite1'

    elseif songName == 'PRACTICE' then
        songArtist = 'thwl.bpm'
    elseif loadedSongName == 'arena' then
        songArtist = 'thwl.bpm ft. alwk'

    elseif songName == 'DRAINED' then
        songArtist = 'maiandraw'
    end

    if order ~= '' then
        canCoop = false
    end

end

function onUpdatePost()
    if isPaused or getVar('stopGame') or getVar('stopArena') then return end

    condition = keyboardJustPressed('ESCAPE') or anyGamepadJustPressed('START')

    if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
        condition = mouseOverlaps('btn_pause') and mouseClicked()
    end



    ---

	if condition then -- pause game
        isClosing = false
        isPaused = true
		setSoundVolume('Ambient', 0)

		openCustomSubstate('pauseMenu', true)
	end
end




function onCustomSubstateCreate(name) -- CREATE

	createInstance('backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x11})
    loadGraphic('backdrop', 'backdrop-1'); addInstance('backdrop'); setProperty('backdrop.alpha', 0.7)
    setObjectCamera('backdrop', 'other'); setProperty('backdrop.velocity.y', 20); setProperty('backdrop.velocity.x', -20)
    setBlendMode('backdrop', 'difference'); insertToCustomSubstate('backdrop')

	makeSprite('bg2', 'game_interface/pause/bg2', 339, 192 + 15); setProperty('bg2.alpha', 0); setProperty('bg2.angle', 25)
	makeSprite('bg1', 'game_interface/pause/bg1', 280, 194 + 15); setProperty('bg1.alpha', 0); setProperty('bg1.angle', 10)

	makeSprite('square1', 'game_interface/pause/square1', 308, 170 + 25); setProperty('square1.alpha', 0)
	makeSprite('square2', 'game_interface/pause/square2', 778, 170 + 25); setProperty('square2.alpha', 0)

	makeSprite('deco1', 'game_interface/pause/deco1', 690 + 15, 154 - 15); setProperty('deco1.alpha', 0)
	makeSprite('deco2', 'game_interface/pause/deco2', 736 + 15, 230); setProperty('deco2.alpha', 0)

	makeSprite('deco3', 'game_interface/pause/deco2', 287 - 15, 460); setProperty('deco3.alpha', 0)
	makeSprite('deco4', 'game_interface/pause/deco1', 287 - 15, 502 + 15); setProperty('deco4.alpha', 0)

    if loadedSongName ~= 'arena' then
        makeText('gameinfo', dialogTable['coins']..': $'..math.floor(getVar('coins')), 372, 350, 514, 24); setTextColor('gameinfo', '59647E')
    else
        makeText('gameinfo', dialogTable['cds']..': '..math.floor(getVar('cds')), 372, 350, 514, 24); setTextColor('gameinfo', '59647E')
    end
    setProperty('gameinfo.alpha', 0)

	-- BUTTOMS

	options = {'continue', 'restart', 'practice', 'exit', 'coop', 'options'}
	for i = 0,3 do
		makeSprite('option'..i, 'game_interface/pause/option', 350, 284 + (i * 59) + 15)
		makeSprite('select'..i, 'game_interface/pause/select', 350, 284 + (i * 59) + 15); setProperty('select'..i..'.visible', false)
		makeText('optxt'..i, dialogTable[options[1+i]], 372, 350, 291 + (i * 59) + 15, 24)

        setProperty('option'..i..'.alpha', 0); setProperty('select'..i..'.alpha', 0); setProperty('optxt'..i..'.alpha', 0)

        runTimer('opAnim'..i, (0.07 * i) + 0.01)
	end

    if getVar('practiceMode') or loadedSongName == 'arena' or difficultyName == 'COOP' or getDataFromSave('TH2L', 'curOrder') ~= '' then
        setProperty('option2.color', 0x59647E)
        setProperty('optxt2.color', 0x59647E)

        if getVar('practiceMode') then
            setTextString('optxt2', dialogTable['practicing'])
        end
    end

	for i = 0,1 do
		makeSprite('option'..(4+i), 'game_interface/pause/option2', 796, 402 + (i * 59) + 15)
		makeSprite('select'..(4+i), 'game_interface/pause/select2', 796, 402 + (i * 59) + 15); setProperty('select'..(4+i)..'.visible', false)
		makeText('optxt'..(4+i), dialogTable[options[5+i]], 167, 796, 409 + (i * 59) + 15, 24)

        setProperty('option'..(4+i)..'.alpha', 0); setProperty('select'..(4+i)..'.alpha', 0); setProperty('optxt'..(4+i)..'.alpha', 0)

        runTimer('opAnim'..(4+i), (0.07 * i) + 0.14)
	end

    if not canCoop or getDataFromSave('TH2L', 'mobile') then
        setProperty('option4.color', 0x59647E)
        setProperty('optxt4.color', 0x59647E)
    end

	-- VOLUME

	volume = {'master', 'music', 'sound'}
	for i = 0,2 do
		makeSprite('bar'..i, 'game_interface/pause/bar', 808 + (i * 53) - 15, 220)

        makeLuaSprite('g_bar'..i, nil, 829-15 + (i * 53) - 15, 226); addLuaSprite('g_bar')
        makeGraphic('g_bar'..i, 26, 160, 'FFFFFF'); setObjectCamera('g_bar'..i, 'other')
        insertToCustomSubstate('g_bar'..i); setProperty('g_bar'..i..'.alpha', 0)

        makeSprite(volume[1+i]..'i', 'game_interface/pause/'..volume[1+i], 805 + (i * 53) - 15, 343)

        setProperty('bar'..i..'.alpha', 0); setProperty(volume[1+i]..'i.alpha', 0)

        runTimer('barAnim'..i, (0.07 * i) + 0.01)

        -- config

        if i == 0 then
            savecheck = getPropertyFromClass('flixel.FlxG', 'sound.volume')
        elseif i == 1 then
            savecheck = getDataFromSave('TH2L', 'music')
        elseif i == 2 then
            savecheck = getDataFromSave('TH2L', 'sound')
        end

        scaleObject('g_bar'..i, 1, savecheck, true)
        setProperty('g_bar'..i..'.y', 226+(getProperty('g_bar'..i..'.scale.y')*-160)+160)
	end

	makeSprite('titlebg', 'game_interface/pause/titlebg', 245 - 15, 137); setProperty('titlebg.alpha', 0); setProperty('titlebg.angle', -10)
    makeSprite('titletxt', 'game_interface/pause/title', 262 - 15, 147); setProperty('titletxt.alpha', 0); setProperty('titletxt.angle', -10)

    -- INFO

    makeSprite('arti', 'game_interface/pause/artist', 36 - 15, 654); setProperty('arti.alpha', 0)
    makeText('artist', songArtist, 0, 80 - 15, 657, 24); setProperty('artist.alpha', 0)

    if getDataFromSave('TH2L', 'mobile') then
        setProperty('artist.y', 600); screenCenter('artist', 'x')

        setProperty('arti.y', 600)
        setProperty('arti.x', getProperty('artist.x')-40);
    end

    ----     ANIMACIONES
    menuAnim('open')

	makeSprite('cursor', 'game_interface/cursor_p', 0, 0)
    makeSprite('cursor_vol', 'game_interface/cursor2_p', 0, 0)

    if getDataFromSave('TH2L', 'mobile') then
        setProperty('cursor.visible', false)
        setProperty('cursor_vol.visible', false)
    end

end

local voltarget = nil

function onCustomSubstateUpdate(name, elapsed)

    if not isPaused then return end

    -- KEYBOARD/GAMEPAD SELECTION

    if keyJustPressed('ui_right') and inputsel < 5 then
        inputsel = 5
    end

    if keyJustPressed('ui_down') and inputsel < 6 then
        inputsel = inputsel + 1
    end

    if keyJustPressed('ui_up') and inputsel > 1 then
        inputsel = inputsel - 1
    end

    if keyJustPressed('ui_left') and inputsel > 4 then
        inputsel = 3
    end


    if mouseClicked() then
        inputsel = 0; setProperty('cursor.alpha', 1)
    end

    if not isClosing then
        if not getDataFromSave('TH2L', 'mobile') then
            doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
            setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other')-7)

            setProperty('cursor_vol.x', getMouseX('other')); setProperty('cursor_vol.y', getMouseY('other')-7)

            condition = mouseOverlaps('bar0') or mouseOverlaps('bar1') or mouseOverlaps('bar2')
            setProperty('cursor_vol.visible', condition)
            setProperty('cursor.visible', not condition)
        end


        for i = 0, 2 do
            if mouseOverlaps('bar'..i) and mouseClicked() then
                voltarget = i
            elseif mouseReleased() then

                if voltarget == 0 then
                    setPropertyFromClass('flixel.FlxG', 'sound.volume', string.format("%.1f",getProperty('g_bar'..voltarget..'.scale.y')))
                elseif voltarget == 1 then
                    setDataFromSave('TH2L', 'music', string.format("%.1f",getProperty('g_bar'..voltarget..'.scale.y')))
                elseif voltarget == 2 then
                    setDataFromSave('TH2L', 'sound', string.format("%.1f",getProperty('g_bar'..voltarget..'.scale.y')))
                end
                voltarget = nil
            end
        end

        if voltarget ~= nil then
            ything = -(getMouseY('other')-390)*.0058
            scaleObject('g_bar'..voltarget, 1, math.min(1, math.max(0, ything)), true)

            setProperty('g_bar'..voltarget..'.y', 226+(getProperty('g_bar'..voltarget..'.scale.y')*-160)+160)
        end
    end

    ------


	keyName = callMethodFromClass('backend.InputFormatter', 'getKeyName', {callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})})

    for i = 0, 5 do
    	if mouseOverlaps('option'..i) or inputsel == (i+1) and not isClosing then

            if mouseClicked() or keyboardJustPressed('ENTER') or anyGamepadJustPressed('A') then
                if i == 0 then -- CONTINUE
                    isClosing = true
                    menuAnim('close');
                    runTimer('continue', 1)
                elseif i == 1 then -- RESTART
                    isClosing = true
                    menuAnim('close'); cameraFade('other', '000000', 0.5, true)
                    cancelTween('backdropa')
                    runTimer('restart', 0.5)
                elseif i == 2 and getProperty('option'..i..'.color') ~= 0x59647E then -- PRACTICE
                    setVar('practiceMode', true)
                    isClosing = true
                    menuAnim('close');
                    runTimer('continue', 1)

                elseif i == 3 then -- EXIT
                    isClosing = true
                    setPropertyFromClass('backend.Difficulty', 'list', {'Normal'})
                    setDataFromSave('TH2L', 'curOrder', '')
                    menuAnim('close')
                    runTimer('exit-to-main',1)

                elseif i == 4 and getProperty('option'..i..'.color') ~= 0x59647E then -- COOP
                    isClosing = true
                    menuAnim('close'); cameraFade('other', '000000', 0.5, true)
                    cancelTween('backdropa')
                    runTimer('coop', 0.5)

                elseif i == 5 and getProperty('option'..i..'.color') then -- OPTIONS
                    isClosing = true
                    setPropertyFromClass('backend.Difficulty', 'list', {'Normal'})
                    menuAnim('close')
                    runTimer('exit-to-opt',1)

                    setDataFromSave('TH2L', 'pre-options', loadedSongName)
                    setDataFromSave('TH2L', 'pre-optionsDiff', difficultyName)
                end
            end

    		if not getProperty('select'..i..'.visible') and getProperty('optxt'..i..'.color') ~= 0x59647E then
                playSound('ui/scroll', 0.5 * getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.05))

                startTween('select'..i, 'select'..i..'.scale', {x = gs + 0.02, y = gs + 0.02}, 0.3, {ease = 'elasticOut'})
                setProperty('select'..i..'.visible', true)
                setTextColor('optxt'..i, '181821')
            end
    	else
    		if getProperty('select'..i..'.visible') and getProperty('optxt'..i..'.color') ~= 0x59647E then
                startTween('select'..i, 'select'..i..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                setProperty('select'..i..'.visible', false)
                setTextColor('optxt'..i, 'FFFFFF')
            end
    	end
    end
end


function onTimerCompleted(tag)
    if tag == 'exit-to-opt' then loadSong('options', 0) end
    if tag == 'exit-to-main' then
        setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') + getVar('coins'));
        loadSong('main-menu', 0)
    end

    if tag == 'continue' then
        callOnLuas('unpause')
        removeLuaSprite('backdrop'); closeCustomSubstate()

        if loadedSongName ~= 'arena' then
            setSoundVolume(_, getDataFromSave('TH2L', 'music'))
            setProperty('vocals.volume', getDataFromSave('TH2L', 'music'))
        end

        setSoundVolume('Ambient', .3*getDataFromSave('TH2L', 'sound'))
    end
    
    if tag == 'restart' then
        removeLuaSprite('backdrop');
        closeCustomSubstate();

        restartSong()
        -- loadSong(loadedSongName)
        --if getSave('curOrder') ~= 'speedup' and difficultyName ~= 'sing' and difficultyName ~= 'fight' and loadedSongName ~= 'arena' and loadedSongName ~= 'drained' then
        --    restartSong()
        --else
        --    loadSong(loadedSongName)
        --end
    end

    if tag == 'coop' then
        setPropertyFromClass('backend.Difficulty', 'list', {'COOP'})
        removeLuaSprite('backdrop'); closeCustomSubstate();
        loadSong(loadedSongName)
    end

    --

    for i = 0,5 do
        if tag == 'opAnim'..i then
            doTweenY('yoption'..i, 'option'..i, getProperty('option'..i..'.y') - 15, 0.7, 'elasticOut')
            doTweenY('yselect'..i, 'select'..i, getProperty('select'..i..'.y') - 15, 0.7, 'elasticOut')
            doTweenY('yoptxt'..i, 'optxt'..i, getProperty('optxt'..i..'.y') - 15, 0.7, 'elasticOut')
            doTweenAlpha('aoption'..i, 'option'..i, 1, 1, 'expoOut')
            doTweenAlpha('aselect'..i, 'select'..i, 1, 1, 'expoOut')
            doTweenAlpha('aoptxt'..i, 'optxt'..i, 1, 1, 'expoOut')
        end
    end

    for i = 0,2 do
        if tag == 'barAnim'..i then
            doTweenX('barx'..i, 'bar'..i, getProperty('bar'..i..'.x') + 15, 0.7, 'elasticOut')
            doTweenX('g_barx'..i, 'g_bar'..i, getProperty('g_bar'..i..'.x') + 15, 0.7, 'elasticOut')
            doTweenX(volume[1+i]..'ix', volume[1+i]..'i', getProperty(volume[1+i]..'i.x') + 15, 0.7, 'elasticOut')
            doTweenAlpha('xbar'..i, 'bar'..i, 1, 1, 'expoOut')
            doTweenAlpha('xg_bar'..i, 'g_bar'..i, 1, 1, 'expoOut')
            doTweenAlpha(volume[1+i]..'ia', volume[1+i]..'i', 1, 1, 'expoOut')
        end
    end

    --

    for i = 0,5 do
        if tag == '_opAnim'..i then
            doTweenY('yoption'..i, 'option'..i, getProperty('option'..i..'.y') - 15, 0.4, 'elasticIn')
            doTweenY('yselect'..i, 'select'..i, getProperty('select'..i..'.y') - 15, 0.4, 'elasticIn')
            doTweenY('yoptxt'..i, 'optxt'..i, getProperty('optxt'..i..'.y') - 15, 0.4, 'elasticIn')
            doTweenAlpha('aoption'..i, 'option'..i, 0, 0.3, 'expoIn')
            doTweenAlpha('aselect'..i, 'select'..i, 0, 0.3, 'expoIn')
            doTweenAlpha('aoptxt'..i, 'optxt'..i, 0, 0.3, 'expoIn')
        end
    end

    for i = 0,2 do
        if tag == '_barAnim'..i then
            doTweenX('barx'..i, 'bar'..i, getProperty('bar'..i..'.x') + 15, 0.4, 'elasticIn')
            doTweenX('g_barx'..i, 'g_bar'..i, getProperty('g_bar'..i..'.x') + 15, 0.7, 'elasticIn')
            doTweenX(volume[1+i]..'ix', volume[1+i]..'i', getProperty(volume[1+i]..'i.x') + 15, 0.4, 'elasticIn')
            doTweenAlpha('xbar'..i, 'bar'..i, 0, 0.3, 'expoIn')
            doTweenAlpha('xg_bar'..i, 'g_bar'..i, 0, .3, 'expoOut')
            doTweenAlpha(volume[1+i]..'ia', volume[1+i]..'i', 0, 0.3, 'expoIn')
        end
    end
end


--   CUSTOM FUNC

function menuAnim(type)

    if not isPaused then return end

    if type == 'open' then
        if getDataFromSave('TH2L', 'mobile') then
            doTweenZoom('camOtherZ', 'camOther', 1.3, 1, 'expoOut')
        end

        playSound('ui/pause_open', getDataFromSave('TH2L', 'sound'))

        doTweenAlpha('backdropa', 'backdrop', 0.7, 1, 'expoOut')
        doTweenAlpha('gameinfoa', 'gameinfo', 1, 1, 'expoOut')
        -- bg
        doTweenAlpha('bg2a', 'bg2', 1, 1, 'expoOut')
        doTweenAlpha('bg1a', 'bg1', 1, 1, 'expoOut')

        doTweenY('bg2y', 'bg2', getProperty('bg2.y') - 15, 0.7, 'elasticOut')
        doTweenY('bg1y', 'bg1', getProperty('bg1.y') - 15, 0.7, 'elasticOut')

        doTweenAngle('bg2an', 'bg2', 0, 0.7, 'elasticOut')
        doTweenAngle('bg1an', 'bg1', 0, 0.7, 'elasticOut')

        -- squares
        setProperty('square1.scale.x', gs+0.05); setProperty('square1.scale.y', gs+0.05)
        setProperty('square2.scale.x', gs+0.05); setProperty('square2.scale.y', gs+0.05)

        doTweenY('square1y', 'square1', getProperty('square1.y') - 25, 0.7, 'elasticOut')
        doTweenY('square2y', 'square2', getProperty('square2.y') - 25, 0.7, 'elasticOut')

        doTweenAlpha('square1a', 'square1', 1, 1, 'expoOut')
        doTweenAlpha('square2a', 'square2', 1, 1, 'expoOut')

        startTween('square1s', 'square1.scale', {x = gs, y = gs}, 0.5, {ease = 'elasticOut'})
        startTween('square2s', 'square2.scale', {x = gs, y = gs}, 0.5, {ease = 'elasticOut'})

        -- deco
        doTweenX('deco1x', 'deco1', getProperty('deco1.x') - 15, 1, 'expoOut'); doTweenY('deco1y', 'deco1', getProperty('deco1.y') + 15, 0.7, 'expoOut')
        doTweenX('deco2x', 'deco2', getProperty('deco2.x') - 15, 1, 'expoOut')
        doTweenX('deco3x', 'deco3', getProperty('deco3.x') + 15, 1, 'expoOut')
        doTweenX('deco4x', 'deco4', getProperty('deco4.x') + 15, 1, 'expoOut'); doTweenY('deco4y', 'deco4', getProperty('deco4.y') - 15, 0.7, 'expoOut')

        for i = 1, 4 do doTweenAlpha('deco'..i..'a', 'deco'..i, 1, 1, 'expoOut') end

        -- title
        doTweenAlpha('titlebga', 'titlebg', 1, 1, 'expoOut')
        doTweenAlpha('titletxta', 'titletxt', 1, 1, 'expoOut')

        doTweenX('titlebgy', 'titlebg', getProperty('titlebg.x') + 15, 0.7, 'elasticOut')
        doTweenX('titletxty', 'titletxt', getProperty('titletxt.x') + 15, 0.7, 'elasticOut')

        doTweenAngle('titlebgan', 'titlebg', 0, 0.7, 'elasticOut')
        doTweenAngle('titletxtan', 'titletxt', 0, 0.7, 'elasticOut')
        -- info
        doTweenAlpha('artia', 'arti', 1, 1, 'expoOut')
        doTweenAlpha('artista', 'artist', 1, 1, 'expoOut')
        doTweenX('artix', 'arti', getProperty('arti.x') + 15, 1, 'expoOut')
        doTweenX('artistx', 'artist', getProperty('artist.x') + 15, 1, 'expoOut')

    else

        if getDataFromSave('TH2L', 'mobile') then
            doTweenZoom('camOtherZ', 'camOther', 1, 1, 'expoOut')
        end

        isPaused = false
        playSound('ui/pause_close', getDataFromSave('TH2L', 'sound'))

        for i = 0,5 do runTimer('_opAnim'..i, (0.02 * i) + 0.01) end
        for i = 0,2 do runTimer('_barAnim'..i, (0.04 * i) + 0.01) end

        doTweenAlpha('backdropa', 'backdrop', 0, 0.4, 'expoIn')
        doTweenAlpha('gameinfoa', 'gameinfo', 0, 0.4, 'expoIn')
        -- bg
        doTweenAlpha('bg2a', 'bg2', 0, 0.3, 'expoIn')
        doTweenAlpha('bg1a', 'bg1', 0, 0.3, 'expoIn')

        doTweenY('bg2y', 'bg2', getProperty('bg2.y') - 15, 0.4, 'elasticIn')
        doTweenY('bg1y', 'bg1', getProperty('bg1.y') - 30, 0.4, 'elasticIn')

        doTweenAngle('bg2an', 'bg2', 0, 0.4, 'elasticIn')
        doTweenAngle('bg1an', 'bg1', 0, 0.4, 'elasticIn')

        -- squares

        doTweenY('square1y', 'square1', getProperty('square1.y') + 25, 0.5, 'elasticIn')
        doTweenY('square2y', 'square2', getProperty('square2.y') + 25, 0.5, 'elasticIn')

        doTweenAlpha('square1a', 'square1', 0, 0.5, 'expoIn')
        doTweenAlpha('square2a', 'square2', 0, 0.5, 'expoIn')

        startTween('square1s', 'square1.scale', {x = gs+0.05, y = gs+0.05}, 0.5, {ease = 'elasticIn'})
        startTween('square2s', 'square2.scale', {x = gs+0.05, y = gs+0.05}, 0.5, {ease = 'elasticIn'})

        -- deco
        doTweenX('deco1x', 'deco1', getProperty('deco1.x') + 15, 0.4, 'expoIn'); doTweenY('deco1y', 'deco1', getProperty('deco1.y') - 15, 0.4, 'expoIn')
        doTweenX('deco2x', 'deco2', getProperty('deco2.x') + 15, 0.4, 'expoIn')
        doTweenX('deco3x', 'deco3', getProperty('deco3.x') - 15, 0.4, 'expoIn')
        doTweenX('deco4x', 'deco4', getProperty('deco4.x') - 15, 0.4, 'expoIn'); doTweenY('deco4y', 'deco4', getProperty('deco4.y') + 15, 0.4, 'expoIn')

        for i = 1, 4 do doTweenAlpha('deco'..i..'a', 'deco'..i, 0, 0.4, 'expoIn') end

        -- title
        doTweenAlpha('titlebga', 'titlebg', 0, 0.4, 'expoIn')
        doTweenAlpha('titletxta', 'titletxt', 0, 0.4, 'expoIn')

        doTweenX('titlebgy', 'titlebg', getProperty('titlebg.x') - 15, 0.4, 'elasticIn')
        doTweenX('titletxty', 'titletxt', getProperty('titletxt.x') - 15, 0.4, 'elasticIn')

        doTweenAngle('titlebgan', 'titlebg', -10, 0.4, 'elasticIn')
        doTweenAngle('titletxtan', 'titletxt', -10, 0.4, 'elasticIn')
        -- info
        doTweenAlpha('artia', 'arti', 0, 0.3, 'expoOut')
        doTweenAlpha('artista', 'artist', 0, 0.3, 'expoOut')
        doTweenX('artix', 'arti', getProperty('arti.x') - 15, 0.4, 'expoOut')
        doTweenX('artistx', 'artist', getProperty('artist.x') - 15, 0.4, 'expoOut')

    end
end




function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, dir, x, y); scaleObject(tag, gs, gs, true)
    setObjectCamera(tag, 'other');
    setProperty(tag .. '.antialiasing', true)

    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    insertToCustomSubstate(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other'); setTextSize(tag, s)
    setTextFont(tag, 'righteous.ttf'); setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)
    insertToCustomSubstate(tag)
end

function mouseOverlaps(obj)
    if inputsel ~= 0 then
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
                t[refs] = dialogText
            end
        end
    end

    return t
end