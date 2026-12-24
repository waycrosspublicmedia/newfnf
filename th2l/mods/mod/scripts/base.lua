function onGameOver() return Function_Stop end
function onPause() return Function_Stop end
function onEndSong() return Function_Stop end

function onCreate()
    initSaveData('TH2L')

    createSave('testCheck')
    mobileCheck()
    ---

    setPropertyFromClass('backend.ClientPrefs', 'data.downScroll', getSave('downscroll'))

    if difficultyName == 'COOP' then
        setPropertyFromClass('backend.ClientPrefs', 'data.downScroll', false)
    end

    setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_left', {getSave('key_left-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_down', {getSave('key_down-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_up', {getSave('key_up-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'keyBinds.note_right', {getSave('key_right-id')}, true)

	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_left', {getSave('gmp_left-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_down', {getSave('gmp_down-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_up', {getSave('gmp_up-id')}, true)
	setPropertyFromClass('backend.ClientPrefs', 'gamepadBinds.note_right', {getSave('gmp_right-id')}, true)

    -------
    
    setPropertyFromClass('flixel.FlxG', 'autoPause', false)
    setProperty('canReset', false)
    setProperty("autoUpdateRPC", false)
    setProperty('skipCountdown', true)

    

    

    changeDiscordClientID('1295104265026801726')

    menuSong = false
    setVar('isMenu', false)
    if loadedSongName == 'begin' or loadedSongName == 'main-menu' or loadedSongName == 'shop'
    or loadedSongName == 'options' or loadedSongName == 'gacha' or loadedSongName == 'credits' then
        menuSong = true
        setVar('isMenu', true)
    end
end



function onCreatePost()
    
    mobileCheck()
    setProperty('cameraSpeed', 100)
    setPropertyFromClass('openfl.Lib', 'application.window.title', 'TH2L')

    setProperty("autoUpdateRPC", false)
    setProperty('isCameraOnForcedPos', true)
    setProperty('camZooming', false)
    setProperty('camZoomingMult', 0)


    if not menuSong then
        addLuaScript('scripts/thwl/thwl');

        if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
            addLuaScript('scripts/thwl/thwl-mobile')
            --debugPrint('Mobile mode enabled')
        end

        makeLuaText('_info', 'ñ', 0, 20, 20); setObjectCamera('_info', 'other'); addLuaText('_info')
        setTextBorder('_info', 140, '000000'); setProperty('_info.visible', false); setTextAlignment('_info', 'left')
    elseif menuSong then
        local keys = {'left', 'down', 'up', 'right'}
        for i = 1, #keys do
            setMobBtn(keys[i]..'.enabled', false)
        end
    end

end

function onSongStart()
    cond = menuSong or getSave('mobile')
    setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', cond)
end

function mobileCheck()
    if isMobile then
        setSave('device', nil)
        setSave('mobile', true)

        --gamepads = getPropertyFromClass('flixel.FlxG', 'gamepads.numActiveGamepads')
        --if gamepads ~= 0 then
        --    setSave('device', 'gamepad')
        --end

        --makeLuaText('test', gamepads, 0, 20, 50); setObjectCamera('test', 'other'); addLuaText('test')
    end
end

function onUpdate()
    if getDataFromSave('TH2L', 'cheat-infmoney') then -- web port cheat
        setDataFromSave('TH2L', 'discs', 19999); setDataFromSave('TH2L', 'coins', 199); setDataFromSave('TH2L', 'keys', 29)
    end
    --if keyboardJustPressed('F3') then
        --playSound('')

        --if getProperty('_info.visible') then
        --    setProperty('_info.visible', false)
        --else
        --    setProperty('camOther.alpha', 1); setProperty('camOther.visible', true)
        --    setProperty('_info.visible', true)
        --end

        --debugPrint('ghostTapping: '.. tostring(getPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping')))
    --end

    if keyboardJustPressed('F5') then loadSong(loadedSongName) end
    --if keyboardJustPressed('F3') then setVar('enemyHP', 0) end

    if keyboardJustPressed('F12') then loadSong('main-menu') end
end


function onUpdatePost()
    --if getProperty('_info.visible') then
    --    setTextString('_info',
    --        'TH2L DEBUG'..
    --        '\n--------'..
    --        '\nSONG: '..loadedSongName..'  TYPE: '..difficultyName..
    --        '\nOVERKILL: '..tostring(getProperty('overkill.visible') or '?')..
    --        '\nRANK: '..getVar('rank')..
    --        '\nRANK POINTS: '..string.format("%.1f", getVar('rankPoints') or 0)..'/'..((getVar('rank')+1) * getVar('rankDiff'))..
    --        '\nDMG TAKEN: '..(getVar('fighterDmgTake') or '?')..'  DMG DEALT: '..(getVar('fighterDmgDealt') or '?')..
    --        '\nS DEAD: '..tostring(getVar('singerDead') or '?')..'  F1 DEAD: '..tostring(getVar('fighterDead') or '?')..'  F2 DEAD: '..tostring(getVar('fighter2Dead') or '?')..
    --        '\nENEMY HP: '..(getVar('enemyHP') or '?')..'   FIGHTER HP: '..(getVar('fighterHP') or '?')..'   SINGER HP: '..(getVar('singerHP') or '?')
    --    )
    --end
end








function createSave(check)
    if getSave(check) then return end

    setSave(check, true)

    -------------------------------------------- SETTINGS
    -- prefs.game
    setSave('showctrl', true)
    setSave('language', 'EN')
    -- prefs.visual
    setSave('blood', true)
    setSave('fps', 60)
    -- prefs.sound
    setSave('music', 1)
    setSave('sound', 1)
    setSave('dialog', 1)
    setSave('grunts', true)
    setSave('voices-lang', 'EN')

    setSave('gamepad-rumble', true)
    -------------------------------------------- INFO

    setSave('singer', 'bf'); setSave('fighter', 'seiko')

    setSave('slot1', 'empty'); setSave('slot2', 'empty')
    setSave('slot3', 'empty'); setSave('slot4', 'empty')
    
    -------------------------------------------- SONGS

    if getSave('TH2L', 'gf_unlocked') == true then
        setDataFromSave('TH2L', 'gf_unlock', true)
    end

    if getSave('lock-darken') == false then
        setSave('darken_unlock', true)
    end

    if getSave('lock-overshadow') == false then
        setSave('overshadow_unlock', true)
    end

    -------------------------------------------- INPUT
    names = {'left', 'down', 'up', 'right',
            'basic', 'sec', 'special', 'block', 'switch',
            'item1', 'item2', 'pet', 'auto'}

    k = {'D','F','J','K','Z','X','C','CONTROL','SPACE','ONE','TWO','E','SHIFT'}
    g = {'LEFT_TRIGGER','LEFT_SHOULDER','RIGHT_SHOULDER','RIGHT_TRIGGER','X','RIGHT_SHOULDER','LEFT_SHOULDER','B','Y','DPAD_LEFT','DPAD_RIGHT','DPAD_UP','A'}

    for i = 1, #names do
        setSave('key_'..names[i], k[i]); setSave('gmp_'..names[i], g[i])
        
        setSave('key2_'..names[i], k[i]); setSave('gmp2_'..names[i], g[i])
    end

    k_id = {68,70,74,75}
    g_id = {17,4,5,18}

    for i = 1, 4 do
        setSave('key_'..names[i]..'-id', k_id[i]); setSave('gmp_'..names[i]..'-id', g_id[i])
    end

    -------------------------------------------- MENU
    setSave('first', true)
    playSound('ultimate', .2)
    flushSaveData('TH2L') -- FLUSH
end



-----

function setSave(name, val)
    setDataFromSave('TH2L', name, val)
end

function getSave(name)
    return getDataFromSave('TH2L', name)
end