tord = 0

pos = {
    y = 40, y2 = 606, y1 = 514,
    yn = 0, yr = 0,

    x = {898, 985, 1075, 1163},
}

local boolToNum = { [true] = 1, [false] = 0 }

local ranks = {'C','B','A','S','SS','SSS','O+'}

function onCreate()

    lang = csv('game', getSave('language'))
    addLuaScript('assets/modpack/scripts/modules/blood')

    coop = difficultyName == 'COOP'
    order = getSave('curOrder')

    -----
    if loadedSongName ~= 'practice' then

        if not coop then

            ui('charBg', 'char', 19, 9)
            ui('charBarBg', 'charbar', 151, 24); setProperty('charBarBg.angle', -10)
            rec('charBar', 158, 31, 13, 101); setProperty('charBar.angle', -10); setProperty('charBar.flipY', true)
            rec('charOverBar', 158, 31, 13, 101); setProperty('charOverBar.angle', -10); setProperty('charOverBar.flipY', true); setProperty('charOverBar.color', 0x8fe879)

            ui('singerImg', 'portraid/'..getVar('singerName'), 21, -3); scaleObject('singerImg', .32, .32); setProperty('singerImg.visible', false)
            ui('fighterImg', 'portraid/'..getVar('fighterName'), 21, -3); scaleObject('fighterImg', .32, .32)

        else ------------------------- COOP UI

            ui('charBg', 'coopBg', 14, 15)
            
            ui('charP1', 'portraid/coop_'..getSave('singer'), 34, 26)
            ui('charP2', 'portraid/coop_'..getSave('fighter'), 54, 104)

            text('charP1Txt', lang['player']..'1', 0, 44, 69, 24); setTextBorder('charP1Txt', 3, '181821');
            text('charP2Txt', lang['player']..'2', 0, 64, 147, 24); setTextBorder('charP2Txt', 3, '181821');

            ui('charBarBg', 'coopHp', 1217, 219)
            ui('charBar', 'coopBar', 1234, 235); setProperty('charBar.flipY', true)
            ui('charOverBar', 'coopBar', 1234, 235); setProperty('charOverBar.flipY', true); setProperty('charOverBar.color', 0x8fe879)

        end

        charBarWidth = getProperty('charBar.width')
        charBarHeight = 101
        if coop then
            charBarHeight = 380
            charBarWidth = 70
        end

        tween('clip', 'charOverBar', {getProperty('charOverBar.width'), 0}, .01, 'circOut')


        text('charBarTxt', getVar('fighterHP')..lang['hp'], 0, 50, 130, 24); setTextBorder('charBarTxt', 3, '181821');
        makeLuaSprite('charBarTxtTween', nil, getVar('charMaxHP'))

        if coop then
            setProperty('charBarTxt.x', 1213)
            setProperty('charBarTxt.y', 345)
            setProperty('charBarTxt.width', 59)
        end



        if getVar('allowItems') then
            ui('slot1', 'slot', 42, 177); ui('slot2', 'slot', 112, 177)

            uiPix('item1', 'items/'..getSave('slot1'), 42-6, 177-3); uiPix('item2', 'items/'..getSave('slot2'), 112-6, 177-3)
            uiPix('item3', 'items/'..getSave('slot3'), 42-6, 177-3); uiPix('item4', 'items/'..getSave('slot4'), 112-6, 177-3)

            scaleObject('item3', 0, 0, false); scaleObject('item4', 0, 0, false)


            for i = 1, 2 do
                text('ctrl_slot'..i, '', getProperty('slot1.width'), getProperty('slot'..i..'.x'), getProperty('slot'..i..'.y')+72, 10)
                setTextBorder('ctrl_slot'..i, 2.3, '1B1B1F');
            end
        end


        ui('enemyBarBg', 'bar', 120, 650); rec('enemyBar', 127, 657, 143, 16)
        text('enemyBarTxt', getVar('enemyMaxHP')..lang['hp'], 0, 133, 639, 24); setTextBorder('enemyBarTxt', 3, '181821');
        makeLuaSprite('enemyBarTxtTween', nil, getVar('enemyMaxHP'))



        ui('rankBg', 'rank_bg', 17, 599)

        runTimer('rankBg_1', 2)
        startTween('rankBg', 'rankBg.colorTransform', {redOffset = 160, greenOffset = 40, blueOffset = 120}, 2, {ease = 'sineInOut'})

        text('rankTxtSd', 'C ', 120, 18, 623, 42); setTextBorder('rankTxtSd', 6, 'FFFFFF'); setTextFont('rankTxtSd', 'rapid.otf')
        text('rankTxt', 'C ', 120, 18, 623, 42); setTextBorder('rankTxt', 3, '181821'); setTextFont('rankTxt', 'rapid.otf')

        startTween('rankTxt', 'rankTxt.colorTransform', {redOffset = 160, greenOffset = 40, blueOffset = 120}, 2, {ease = 'sineInOut'})

        makeAnimatedLuaSprite('rankFX', 'press', 17, 586); addLuaSprite('rankFX'); setObjectCamera('rankFX', 'hud')
        addAnimationByPrefix('rankFX', 'idle', 'anim', 16, false); playAnim('rankFX', 'idle', true, false, 6); setBlendMode('rankFX', 'add')



    end


    text('timeLeftSd', lang['time_left'], 1280, 0, 36+4, 14); setTextFont('timeLeftSd', 'stalinist.ttf'); setTextBorder('timeLeftSd', 3, '181821'); setProperty('timeLeftSd.color', 0x181821)
    text('timeTextSd', '???', 1280, 0, 47+4, 34); setTextFont('timeTextSd', 'stalinist.ttf'); setTextBorder('timeTextSd', 3, '181821'); setProperty('timeTextSd.color', 0x181821)

    text('timeLeft', lang['time_left'], 1280, 0, 36, 14); setTextFont('timeLeft', 'stalinist.ttf'); setTextBorder('timeLeft', 3, '181821')
    text('timeText', '???', 1280, 0, 47, 34); setTextFont('timeText', 'stalinist.ttf'); setTextBorder('timeText', 3, '181821')


-------------- BUTTOMS

    ---------- notes

    local ang = {0, -90, 90, 180}
    skin = getSave('note') or 'default'

    if skin == '' then skin = 'default' end

    if skin == 'line' or skin == 'moon' or skin == 'sun' or skin == 'haxe' or skin == 'lua' or skin == 'star' then
        ang = {0, 0, 0, 0}
    end

    noteFix()

    for i = 1, 4 do
        ui('note'..i, 'notes/'..skin, pos.x[i]+20, pos.yn)
        setProperty('note'..i..'.angle', ang[i])
        setProperty('note'..i..'.alpha', 0)

        anim('splash'..i, 'press', pos.x[i]-20, 0); addAnimationByPrefix('splash'..i, 'anim', 'anim', 17, false)
        setProperty('splash'..i..'.y', pos.yn-20); playAnim('splash'..i, 'anim', true, false, 9)

        for j = 1, 3 do
            ui(j..'noteFx'..i, 'fx', pos.x[i], 0); scaleObject(j..'noteFx'..i, 0,0,false)
            setProperty(j..'noteFx'..i..'.alpha', .5)
        end
        
        text('ctrl_note'..i, '', getProperty('note1.width'), pos.x[i]+20, pos.yn+86, 10)
        setTextBorder('ctrl_note'..i, 2.3, '1B1B1F');
        
        if not coop then
            setProperty('ctrl_note'..i..'.alpha', 0)
        else
            setProperty('ctrl_note'..i..'.x', pos.x[i])
        end

    end


    -- rating
    local w = getProperty('note4.x')+getProperty('note4.width') - getProperty('note1.x')
    text('rating', '', w, getProperty('note1.x')-20, pos.yr, 20)
    setTextBorder('rating', 3, '181821'); setTextFont('rating', 'audex.ttf')

    if mob then setTextSize('rating', 30); screenCenter('rating', 'x') end

    -- bg thing

    if getSave('underlay') then
        rec('underlay', pos.x[1]-10, 0, w+20, 720); setObjectOrder('underlay', getObjectOrder('note1')-2)
        setProperty('underlay.color', 0x181821); setProperty('underlay.alpha', 0)
    end

    -- combo
    for i = 1, 8 do
        ui(i..'combo', 'switchnum', pos.x[1]-65, pos.yn+25)
        scaleObject(i..'combo', 0, 0, false)

        runTimer('combo', .2, 999999999)
    end

    text('combo', '', 80, pos.x[1]-100, pos.yn+27, 20)
    setTextBorder('combo', 3, '181821'); setTextFont('combo', 'audex.ttf'); setProperty('combo.alpha', 0)

    if mob then
        setTextSize('combo', 28); setTextWidth('combo', 1280)
        screenCenter('combo', 'x');
    
        setProperty('combo.y', pos.yn+45)
    end




    ---------- actions

    local tags = {'block', 'special', 'switch'}

    for i = 2, 4 do
        ui('btn_'..tags[i-1], tags[i-1], pos.x[i], pos.y2)
    end

    if getVar('fighterSing') or difficultyName == 'COOP' then
        removeLuaSprite('btn_switch')
        ui('btn_'..tags[3], 'switch_', pos.x[4], pos.y2)

        setProperty('enemyBarBg.visible', false)
        setProperty('enemyBar.visible', false)
        setProperty('enemyBarTxt.visible', false)
    end


    text('switchTxt', 'x'..getVar('maxSwitches'), getProperty('btn_switch.width'), pos.x[4], pos.y2+44, 28)
    setTextBorder('switchTxt', 4, '181821'); setTextAlignment('switchTxt', 'right')


    specialTags = {'btn_special', 'btn_specialBar', 'btn_specialActived', 'btn_specialFX'}
    ui('btn_specialBar', 'special_bar', pos.x[3], pos.y2); setProperty('btn_specialBar.flipY', true); setBlendMode('btn_specialBar', 'add')
    ui('btn_specialActived', 'special_', pos.x[3], pos.y2); setProperty('btn_specialActived.visible', false)
    ui('btn_specialFX', 'specialanim', pos.x[3] -4, pos.y2 -4); setBlendMode('btn_specialFX', 'add'); setProperty('btn_specialFX.alpha', 0)

    if getVar('fighterName') == 'mei' then
        for i = 1, #specialTags do setProperty(specialTags[i]..'.visible', false) end

        local s = gs

        meiTags = {'btn_sun1', 'btn_sun2', 'btn_sun3', 'btn_suns1', 'btn_suns2'}
        for i = 1, 3 do
            ui(meiTags[i], 'mei'..i, pos.x[3], pos.y2); scaleObject(meiTags[i], 0, 0, false)
        end; scaleObject(meiTags[1], s, s, false)

        ui(meiTags[5], 'mode3', pos.x[3]+60, pos.y2+54)
        ui(meiTags[4], 'mode2', pos.x[3]+44, pos.y2+54)

    end

    tween('clip', 'btn_specialBar', {getProperty('btn_specialBar.width'), 0}, 1, 'expoOut')

    if not mob then
        ui('btn_passive', 'passive', pos.x[4], pos.y1)
        ui('btn_passiveActived', 'passive_', pos.x[4], pos.y1); setProperty('btn_passiveActived.visible', false)

    else
        ui('btn_passive', 'm_passive', 1100, 40)
        ui('btn_passiveActived', 'm_passive_', 1100, 40); setProperty('btn_passiveActived.visible', false)
    end

    for i = 1, 3 do
        text('ctrl_act'..i, '', getProperty('note1.width'), pos.x[i+1], pos.y2+86, 10)
        setTextBorder('ctrl_act'..i, 2.3, '1B1B1F');
    end

    ctrlNames()
    orderCheck()

    if difficultyName == 'COOP' then coopFix() end
    
    --text('test', getSave('curOrder'), 0, 0, 0, 10)
end

function orderCheck()
    if getVar('maxSwitches') == 999 then
        setTextString('switchTxt', '∞')
    end

    if order == 'switch' then
        setProperty('btn_block.color', 0x888888)
    end
end

function onSongStart()
    if started then noteFix() end
    started = true
end


function noteFix()
    mob = getSave('mobile') and getSave('device') ~= 'gamepad'

    if mob then
        pos.x = {249, 415, 738, 904}
    end

    if difficultyName == 'COOP' or not getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') then
        pos.yn = pos.y
        pos.yr = pos.yn + 120

        if mob then
            pos.yn = 100
            pos.yr = 260
        end
    else
        pos.yn = pos.y2
        pos.yr = pos.yn - 60

        if mob then
            pos.yn = 520
            pos.yr = 450
        end
    end

    alpha = boolToNum[getVar('characterActive') == 'singer']

    if coop then alpha = 1 end


    for i = 0, 3 do
        local strumOpp = "strumLineNotes.members["..i.."]"
        local strum = "strumLineNotes.members["..(i+4).."]"

        setProperty(strum..".x", pos.x[i+1])
        setProperty(strumOpp..".x", pos.x[i+1])

        setProperty(strum..".y", pos.yn)
        setProperty(strumOpp..".y", pos.yn)

        setProperty(strum..".alpha", .3+(.7*alpha))
        setProperty(strumOpp..".alpha", 0)

    end




    local colors = {
        ['heart'] = 0xFFCFE0,
        ['diamond'] = 0xCFFFDB,
        ['moon'] = 0xECCFFF,
        ['sun'] = 0xEEE3D1,
        ['star'] = 0xEEE3D1,
        ['lua'] = 0xCFCFFF,
    }


    for i = 0, getProperty('unspawnNotes.length') - 1 do

        setPropertyFromGroup('unspawnNotes', i, 'color', colors[skin] or 0xC9C9C9)

        if loadedSongName == 'practice' then
            setPropertyFromGroup('unspawnNotes', i, 'visible', getVar('characterActive') == 'singer')
        end

        -- opponent notes
        if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
            if getSave('opponentNotes') then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/OPP_assets')
                setPropertyFromGroup('unspawnNotes', i, 'multAlpha', .5)
            else
                setPropertyFromGroup('unspawnNotes', i, 'multAlpha', 0)
            end
        end



        local scale = .82

        if mob then
            scale = 1.3; longscale = 7.5
        end

        if getPropertyFromGroup('unspawnNotes', i, 'isSustainNote') then

            animName = getPropertyFromGroup('unspawnNotes', i, 'animation.curAnim.name')

            if not string.find(animName, 'holdend') then
                setPropertyFromGroup('unspawnNotes', i, 'scale.y', scrollSpeed*(bpm/50))
                setPropertyFromGroup('unspawnNotes', i, 'scale.x', longscale or 5.6)

                setPropertyFromGroup('unspawnNotes', i, 'antialiasing', false)
            else
                setPropertyFromGroup('unspawnNotes', i, 'scale.x', scale-0.015)
                setPropertyFromGroup('unspawnNotes', i, 'scale.y', .01)
            end

            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                setPropertyFromGroup('unspawnNotes', i, 'multAlpha', 1)
            else
                setPropertyFromGroup('unspawnNotes', i, 'multAlpha', 0)
            end
        else

            setPropertyFromGroup('unspawnNotes', i, 'scale.x', scale)
            setPropertyFromGroup('unspawnNotes', i, 'scale.y', scale)

            local noteData = getPropertyFromGroup('unspawnNotes',i,'noteData')
            if getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') and (noteData == 1 or noteData == 2) then 
                setPropertyFromGroup('unspawnNotes', i, 'scale.y', -scale)
            end
        end

        if getPropertyFromGroup('unspawnNotes', i, 'noteData') ~= nil then
            updateHitboxFromGroup('unspawnNotes', i)
        end


        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Hurt Note' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'mine')
            setPropertyFromGroup('unspawnNotes', i, 'scale.x', scale);
            setPropertyFromGroup('unspawnNotes', i, 'scale.y', scale);
        end
    end

    --
end

function onSongLoop()
    noteFix()
end


function coopFix()
    setProperty('btn_passive.x', pos.x[1]); setProperty('btn_passive.y', pos.y2)
    setProperty('btn_passiveActived.x', pos.x[1]); setProperty('btn_passiveActived.y', pos.y2)

    for i = 0, 3 do

        setProperty('note'..(i+1)..'.x', pos.x[i+1])
        setProperty('note'..(i+1)..'.alpha', 1)


        local strumOpp = "strumLineNotes.members["..i.."]"
        local strum = "strumLineNotes.members["..(i+4).."]"

        setProperty(strum..".x", pos.x[i+1])
        setProperty(strumOpp..".x", pos.x[i+1])

        setProperty(strum..".y", pos.y)
        setProperty(strumOpp..".y", pos.y)

        setProperty(strum..".alpha", 1)
        setProperty(strumOpp..".alpha", 0)

    end
    
end


function unpause()
    if getVar('practiceMode') then

        text('practicing', lang['practicing']..'...', 0, 0, 610, 20); setTextBorder('practicing', 3, '181821'); setProperty('practicing.alpha', 0)
        tween('x', 'practicing', 40, 1, 'expoOut'); tween('a', 'practicing', 1, 1, 'expoOut'); 


        local tags = {'rankBg', 'enemyBarBg', 'enemyBarTxt', 'enemyBar', 'rankTxt', 'rankTxtSd'}

        for i = 1, #tags do
            tween('x', tags[i], getProperty(tags[i]..'.x') - 80, 1, 'expoOut')
        end

        tween('a', 'rankBg', 0, 1, 'expoOut'); tween('a', 'rankTxt', 0, 1, 'expoOut'); tween('a', 'rankTxtSd', 0, 1, 'expoOut')
        tween('a', 'charBarBg', 0, 1, 'expoOut'); tween('a', 'charBar', 0, 1, 'expoOut')

        setVar('allowItems', false)
        setProperty('slot1.alpha', .5); setProperty('slot2.alpha', .5)
        setProperty('item1.alpha', .5); setProperty('item2.alpha', .5)
        setProperty('item3.alpha', .5); setProperty('item4.alpha', .5)

        if getVar('fighterSing') then
            setProperty('practicing.y', 660)
        end
    end
end

function onEvent(n, v1, v2)
    if n == 'fight' then
        if getVar('enableFight') then
            setTextString('timeLeft', lang['fight_time'])
            setTextString('timeLeftSd', lang['fight_time'])
            setProperty('timeLeft.color', 0xFF6678)
        else
            setTextString('timeLeft', lang['sing_time'])
            setTextString('timeLeftSd', lang['sing_time'])
            setProperty('timeLeft.color', 0x66B0FF)
        end

        setProperty('timeLeft.y', 36+4)
        tween('y', 'timeLeft', 36, 1, 'elasticOut')

        tween('c', 'timeLeft', 'FFFFFF', 2, 'expoOut')

        cancelTimer('timeLeft')
        runTimer('timeLeft', 3)
    end
end

function onTimerCompleted(t)
    if t == 'notefix' then
        noteFix()
    end

    if t == 'switches' and getVar('maxSwitches') < 999 then
        flashObj('switchTxt')
        setTextString('switchTxt', 'x'..getVar('switches'))
    end
    --
    if t == 'combo' and getProperty('combo.alpha') ~= 0 then
        local r = getRandomInt(1, 8)
        local s = gs

        if mob then s = 1.1 end

        scaleObject(r..'combo', s, s, false)
        setProperty(r..'combo.x', pos.x[1]-65); setProperty(r..'combo.y', pos.yn+(45*s))

        if mob then screenCenter(r..'combo', 'x') end

        tween('s', r..'combo', 0, 2, 'sineInOut')
        tween('x', r..'combo', getProperty(r..'combo.x')+getRandomFloat(-26,26), 2, 'sineOut')
        tween('y', r..'combo', getProperty(r..'combo.y')+getRandomFloat(-26,26), 2, 'sineOut')

        
    end
    --
    if t == 'rankBg_1' then
        runTimer('rankBg_2', 2)
        startTween('rankBg', 'rankBg.colorTransform', {redOffset = 0, greenOffset = 0, blueOffset = 0}, 2, {ease = 'sineInOut'})
        startTween('rankTxt', 'rankTxt.colorTransform', {redOffset = 0, greenOffset = 0, blueOffset = 0}, 2, {ease = 'sineInOut'})
    elseif t == 'rankBg_2' and getVar('OVERKILL') then
        runTimer('rankBg_1', 2)
        startTween('rankBg', 'rankBg.colorTransform', {redOffset = 160, greenOffset = 40, blueOffset = 120}, 2, {ease = 'sineInOut'})
        startTween('rankTxt', 'rankTxt.colorTransform', {redOffset = 160, greenOffset = 40, blueOffset = 120}, 2, {ease = 'sineInOut'})
    end
    -----
    if t == 'timeLeft' then
        setTextString('timeLeft', lang['time_left'])
        setTextString('timeLeftSd', lang['time_left'])
    end
end













keys = {'left', 'down', 'up', 'right'}
ehp = getVar('enemyMaxHP')
php = 1
overhp = 0
sp = 0
pp = 0
function onUpdatePost()


    if order == 'blind' then
        for i = 0, getProperty("notes.length")-1 do
            local note = 'notes.members['..i..']';
            local distance = getProperty(note..'.distance');

            

            if getProperty(note..'.mustPress') then

                if not getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') then
                    setProperty(note..'.multAlpha', (distance / screenHeight)-.3);
                else
                    setProperty(note..'.multAlpha', -((distance / screenHeight)+.3));
                end
            end
        end
    end







    
    if loadedSongName ~= 'practice' then
        -- TIMER
        local ms = songLength - getSongPosition()

        local st = math.floor(ms / 1000)
        local m = math.floor(st / 60)
        local s = st % 60

        if string.format("%02d:%02d", m, s) ~= getTextString('timeText') then
            setTextString('timeTextSd', string.format("%02d:%02d", m, s))
            setTextString('timeText', string.format("%02d:%02d", m, s))

            setProperty('timeText.y', 47+3)
            tween('y', 'timeText', 47, .7, 'elasticOut')
        end

        -- ENEMY HP
        if ehp ~= getVar('enemyHP') then
            ehp = getVar('enemyHP')
            tween('clip', 'enemyBar', {(ehp/getVar('enemyMaxHP')) * 143, getProperty('enemyBar.height')}, 1, 'circOut')

            tween('x', 'enemyBarTxtTween', ehp, 1, 'expoOut')
        end

        setTextString('enemyBarTxt', string.format("%.0f", getProperty('enemyBarTxtTween.x'))..lang['hp'])

        -- PLAYER HP
        if php ~= getVar(getVar('characterActive')..'HP') then
            local a = getVar('characterActive')
            php = getVar(a..'HP')
            m = (php/getVar(a..'MaxHP')) * charBarHeight

            tween('clip', 'charBar', {charBarWidth, math.min(charBarHeight, m)}, 1, 'circOut')

            tween('x', 'charBarTxtTween', php, 1, 'expoOut')

            overhp = math.max(0, getVar(a..'HP') - getVar(a..'MaxHP'))
            tween('clip', 'charOverBar', {charBarWidth, (overhp/getVar(a..'MaxHP')) * charBarHeight}, 1, 'circOut')
        end

        setTextString('charBarTxt', string.format("%.0f", getProperty('charBarTxtTween.x'))..lang['hp'])



        --- RANKS

        if getTextString('rankTxt') ~= ranks[getVar('rank') or 1]..' ' then
            setTextString('rankTxtSd', ranks[getVar('rank') or 1]..' ')
            setTextString('rankTxt', ranks[getVar('rank') or 1]..' ')

            scaleObject('rankTxtSd', 1.2, 1.2, false); scaleObject('rankTxt', 1.2, 1.2, false)
            tween('s', 'rankTxtSd', 1, 1, 'expoOut'); tween('s', 'rankTxt', 1, 1, 'expoOut')

            playAnim('rankFX', 'idle', true)

            playSound('rankup', .5*getSave('sound'), 'rankup')
            setSoundPitch('rankup', getRandomFloat(.95,1.15))
        end

        if ranks[7] == 'O+' and not getVar('OVERKILL') then
            ranks[7] = 'C+'
        end

        if getVar('rank') > 2 then
            setProperty('rankTxt.x', 18+(getRandomFloat(-.2,.2)*getVar('rank'))); setProperty('rankTxt.y', 623+(getRandomFloat(-.2,.2)*getVar('rank')))
            setProperty('rankTxtSd.x', getProperty('rankTxt.x')); setProperty('rankTxtSd.y', getProperty('rankTxt.y'))

            setProperty('rankTxt.angle', getRandomFloat(-.2,.2)*getVar('rank'))
            setProperty('rankTxtSd.angle', getProperty('rankTxt.angle'))
        end

        if songLength - getSongPosition() < 400 and not getVar('stopGame') then
            addLuaScript('assets/modpack/scripts/thwl/thwl-end')
            callOnLuas('endingType', {'draw'})
        end

    end


    -- SPECIAL BTN
    if sp ~= getVar('fighterBar') and getVar('fighterName') ~= 'mei' then
        sp = getVar('fighterBar')
        h = getProperty('btn_special.height')/15
        tween('clip', 'btn_specialBar', {getProperty('btn_special.width')*2, sp*h}, .5, 'expoOut')

        if sp == 10 and not getProperty('btn_specialActived.visible') then
            flashObj('btn_specialActived')

            local s = getVar('special_scale') or gs

            scaleObject('btn_specialActived', s*.9, s*1.1, false)
            tween('s','btn_specialActived', s, .4, 'elasticOut')

            setProperty('btn_specialFX.alpha', 1)
            tween('a','btn_specialFX', 0, 1.4, 'expoOut')

            scaleObject('btn_specialFX', s, s, false)
            tween('s','btn_specialFX', s*1.5, 1.4, 'circOut')

            playSound('specialCharged', .9*getSave('sound'), 'specialCharged')


            setProperty('btn_specialActived.visible', true)
        end
    end


    -- MEI BALLS

    if getVar('fighterName') == 'mei' then
        local s = getVar('special_scale') or gs
        

        local b = getVar('meiBomb_cool') > 0
        if getProperty('btn_suns1.scale.x') > s-.1 and b then
            tween('s', 'btn_suns1', 0, .5, 'expoOut')

        elseif getProperty('btn_suns1.scale.x') == 0 and not b then
            tween('s', 'btn_suns1', s, .5, 'elasticOut')
        end

        local b = getProperty('mei_rico0.visible') or getProperty('mei_rico2.visible')
        if getProperty('btn_suns2.scale.x') > s-.1 and b then
            tween('s', 'btn_suns2', 0, .5, 'expoOut')

        elseif getProperty('btn_suns2.scale.x') == 0 and not b then
            tween('s', 'btn_suns2', s, .5, 'elasticOut')
        end
    end


    -- PASSIVE ACTIVE
    if pp ~= getVar('fighterPassive') then
        pp = getVar('fighterPassive')

        if pp ~= 0 then
            flashObj('btn_passiveActived', 'soft')

            local s = gs

            scaleObject('btn_passiveActived', s*.9, s*1.1, false)
            tween('s','btn_passiveActived', s, .4, 'elasticOut')

            setProperty('btn_passiveActived.visible', true)
        else
            flashObj('btn_passive', 'soft')

            setProperty('btn_passiveActived.visible', false)
        end
    end






    for i = 1, #keys do
        if keyReleased(keys[i]) then
            setProperty('note'..i..'.colorTransform.redOffset', 0)
            setProperty('note'..i..'.colorTransform.greenOffset', 0)
            setProperty('note'..i..'.colorTransform.blueOffset', 0)
        end
    end


    -- CLIP TWEEN
    for i = 1, #clips do
        setClipRect(clips[i], 0, 0, getProperty(clips[i]..'-clipTween.x'), getProperty(clips[i]..'-clipTween.y'))
    end

end







noteCombo = 0
rc = {['sick'] = 'FFF08F', ['good'] = 'B0FF8F', ['bad'] = '96CEFF', ['shit'] = 'C4C4C4', ['miss'] = 'FF8797'}
function goodNoteHit(id, dir, type, long)
    local d = dir + 1
    local s = getVar('note_scale') or gs
    

    if not long then
        scaleObject('note'..d, s*1.1, s*1.1, false)
        tween('s', 'note'..d, s, .6, 'expoOut')

        setProperty('note'..d..'.colorTransform.redOffset', 100)
        setProperty('note'..d..'.colorTransform.greenOffset', 100)
        setProperty('note'..d..'.colorTransform.blueOffset', 100)

        noteCombo = noteCombo + 1
        if noteCombo > 9 then
            setTextString('combo', 'x'..noteCombo)

            scaleObject('combo', 1.1, 1.1, false)
            tween('s', 'combo', 1, 1, 'expoOut')

            setProperty('combo.alpha', 1)
            tween('a', 'combo', 0, 1.5, 'expoIn')
        end



    else --- note shake
        setProperty('note'..d..'.x', pos.x[d]+(getRandomFloat(-4,4)))
        tween('x', 'note'..d, pos.x[d], .5, 'elasticOut')

        setProperty('note'..d..'.y', getProperty('note'..d..'.y')+(getRandomFloat(-4,4)))
        tween('y', 'note'..d, pos.yn, .5, 'elasticOut')
    end


    ------- ratings
    if not long then

        local r = getPropertyFromGroup('notes',id,'rating')
        setTextString('rating', lang[r])
        setTextColor('rating', rc[r])

        flashObj('rating', 'soft')
        scaleObject('rating', .9, 1.5, false)
        tween('s', 'rating', 1, .5, 'elasticOut')

        setProperty('rating.alpha', 1)
        tween('a', 'rating', 0, 1.5, 'expoIn')

        if r == 'sick' then ------------------------ SPLASH ANIM
            playAnim('splash'..(dir+1), 'anim', true)

            local i = (dir+1)
            for j = 1, 3 do
                scaleObject(j..'noteFx'..i, s, s, false)
                tween('s', j..'noteFx'..i, 0, getRandomFloat(.3,.6), 'circIn')

                setProperty(j..'noteFx'..i..'.x', pos.x[dir+1] + getRandomInt(5,getProperty('note'..i..'.width')-10))
                tween('x', j..'noteFx'..i, getProperty(j..'noteFx'..i..'.x')+getRandomInt(-30,30), getRandomFloat(.4,.6), 'circOut')

                setProperty(j..'noteFx'..i..'.y', pos.yn + getRandomInt(5,getProperty('note'..i..'.height')-10))
                tween('y', j..'noteFx'..i, getProperty(j..'noteFx'..i..'.y')+getRandomInt(-30,30), getRandomFloat(.4,.6), 'circOut')
            end
        end

    end

end

function noteMiss(id, dir, type, long)
    if getVar('stopGame') or long then return end

    if getTextString('rating') ~= lang['miss'] and loadedSongName ~= 'practice' then

        setTextString('rating', lang['miss'])
        setTextColor('rating', rc['miss'])

        flashObj('rating', 'soft')
        scaleObject('rating', .9, 1.5, false)
        tween('s', 'rating', 1, .5, 'elasticOut')

        setProperty('rating.alpha', 1)
        tween('a', 'rating', 0, 1.5, 'expoIn')

    end

    if noteCombo > 9 then
        setTextString('combo', lang['break'])

        scaleObject('combo', 1.1, 1.1, false)
        tween('s', 'combo', 1, 1, 'expoOut')

        setProperty('combo.alpha', 1)
        tween('a', 'combo', 0, 1.5, 'expoIn')

        noteCombo = 0
    end
end




------------------------------ TH2L FUNCTIONS


function itemAnim(t)
    i = t
    if t > 2 then t = t - 2 end

    local s = getVar('slot_scale') or gs

    flashObj('slot'..t)

    scaleObject('slot'..t, .9*s, .9*s, false);
    tween('s', 'slot'..t, s, .7, 'backOut');

    flashObj('item'..i)

    tween('s', 'item'..i, 1.5, .6, 'elasticOut')
    tween('y', 'item'..i, getProperty('item'..i..'.y') + (90*s), .7, 'circIn')
    tween('a', 'item'..i, 0, .7, 'circIn')
    tween('ang', 'item'..i, getRandomInt(-8,8), .5, 'circIn')
end


function onSpecialAnim()
    if getVar('fighterName') ~= 'mei' then
        local s = getVar('special_scale') or gs

        setProperty('btn_specialActived.visible', false)
        flashObj('btn_special')

        scaleObject('btn_special', s*.9, s*.9, false)
        tween('s','btn_special', s, .5, 'backInOut')

    else
        local s = getVar('special_scale') or gs

        for i = 1, 3 do
            scaleObject('btn_sun'..i, 0, 0, false)
            tween('s','btn_sun'..i, 0, .1, 'expoOut')
        end

        scaleObject('btn_sun'..getVar('meiMode')+1, s*1.1, s*1.1, false)
        tween('s','btn_sun'..getVar('meiMode')+1, s, .5, 'elasticOut')

        flashObj('btn_sun'..getVar('meiMode')+1, 'soft')
    end
end

function switchBlock()
    if getVar('maxSwitches') > 900 then return end
    setTextString('switchTxt', 'x'..getVar('switches'))
end

function onSwitch()
    if getVar('maxSwitches') < 999 then
        setTextString('switchTxt', 'x'..getVar('switches'))
    end

    setProperty('btn_switch.angle', -180)
    tween('ang', 'btn_switch', 0, .8, 'expoOut')

    local act = {'block', 'special', 'switch', 'passive', 'specialActived', 'passiveActived', 'specialBar'}


------- VALS
    local b = getVar('characterActive') == 'singer'
    if getVar('fighterSing') then
        b = getVar('fighterState') == 'sing'
    end

    local sv = boolToNum[b]
    local fv = boolToNum[not b]

    -- ICONS

    if loadedSongName ~= 'practice' and not getVar('fighterSing') then
        local a = getVar('characterActive')

        setProperty('fighterImg.visible', not b); setProperty('singerImg.visible', b)
        flashObj(a..'Img')

        setProperty(a..'Img.y', -10)
        tween('y', a..'Img', -3, .5, 'elasticOut')

        scaleObject(a..'Img', .32*.8, .32*1.1, false)
        tween('s', a..'Img', .32, .5, 'elasticOut')
    end



    -- SINGER'S

    if luaSpriteExists('underlay') then
        tween('a', 'underlay', sv*.6, .4, 'expoOut')
    end

    for i = 0, 3 do 
        tween('a', 'note'..(i+1), sv, .4, 'expoOut')
        tween('a', 'ctrl_note'..(i+1), sv, .4, 'expoOut')

        tween('x', 'note'..(i+1), pos.x[i+1]+(30*fv), .5, 'expoOut')
        tween('x', 'ctrl_note'..(i+1), pos.x[i+1]+(30*fv), .5, 'expoOut')

        local strumOpp = "strumLineNotes.members["..i.."]"
        local strum = "strumLineNotes.members["..(i+4).."]"

        setProperty(strum..".alpha", .3 + (.7*sv))
        setProperty(strumOpp..".alpha", sv)

        if loadedSongName == 'practice' then
            for i = 0, getProperty("notes.length")-1 do
                local note = 'notes.members['..i..']';
                setProperty(note..'.visible', b);
            end

            for i = 0, getProperty("unspawnNotes.length")-1 do
                local note = 'unspawnNotes.members['..i..']';
                setPropertyFromGroup('unspawnNotes', i, 'visible', b)
            end
        end
    end

    -- FIGHTER'S
    local f_alpha = fv * (getVar('mobAlpha') or 1)

    for i = 1, #act do
        tween('a', 'btn_'..act[i], f_alpha, .4, 'expoOut')
    end
    
    tween('a', 'switchTxt', f_alpha, .4, 'expoOut')

    tween('a', 'btn_passive', fv, .4, 'expoOut')
    tween('a', 'btn_passiveActived', fv, .4, 'expoOut')
    

    if mob then
        cancelTween('abtn_block')
        cancelTween('abtn_switch'); cancelTween('aswitchTxt')

        tween('a', 'btn_basic', f_alpha, .4, 'expoOut')
        tween('a', 'btn_sec', f_alpha, .4, 'expoOut')
    end

    if getVar('fighterName') == 'mei' then
        for i = 1, #meiTags do
            tween('a', meiTags[i], f_alpha, .4, 'expoOut')

            if not mob then
                if i < 4 then
                    tween('x', meiTags[i], pos.x[3]+(30*sv), .4, 'expoOut')
                end

                tween('x', meiTags[5], (pos.x[3]+60)+(30*sv), .4, 'expoOut')
                tween('x', meiTags[4], (pos.x[3]+44)+(30*sv), .4, 'expoOut')
            end
        end
    end

    for i = 1, 3 do
        tween('a', 'ctrl_act'..i, fv, .4, 'expoOut')
        tween('x', 'ctrl_act'..i, pos.x[i+1]+(30*sv), .4, 'expoOut')
    end



    

    if not mob then -- xmove
        tween('x', 'btn_'..act[1], pos.x[2]+(30*sv), .4, 'expoOut')

        tween('x', 'btn_'..act[2], pos.x[3]+(30*sv), .4, 'expoOut')
        tween('x', 'btn_'..act[7], pos.x[3]+(30*sv), .4, 'expoOut')
        tween('x', 'btn_'..act[5], pos.x[3]+(30*sv), .4, 'expoOut')

        tween('x', 'btn_'..act[3], pos.x[4]+(30*sv), .4, 'expoOut')

        tween('x', 'btn_'..act[4], pos.x[4]+(30*sv), .4, 'expoOut')
        tween('x', 'btn_'..act[6], pos.x[4]+(30*sv), .4, 'expoOut')

        tween('x', 'switchTxt', pos.x[4]+(30*sv), .4, 'expoOut')
    end

    -- ITEMS

    if getVar('allowItems') and not getVar('fighterSing') then
        s = getVar('item_scale') or 1
        for i = 1, 2 do
            setProperty('slot'..i..'.angle', -5)
            tween('ang', 'slot'..i, 0, .5, 'elasticOut')


            scaleObject('item'..i, (s+0.15)*fv, (s+0.1)*fv, false);
            tween('s', 'item'..i, fv*s, .6, 'elasticOut');

            scaleObject('item'..(2+i), (s+0.15)*sv, (s+0.1)*sv, false);
            tween('s', 'item'..(2+i), sv*s, .6, 'elasticOut');
        end
    end
end




function ctrlNames()
    if mob or not getSave('showctrl') then return end

    -------------------------------------------
    if getSave('device') ~= 'gamepad' then
        key1 = 'key_'
    else
        key1 = 'gmp_'
    end

    if difficultyName == 'COOP' then
        if getSave('device2') ~= 'gamepad' then
            key2 = 'key2_'
        else
            key2 = 'gmp2_'
        end
    end

    -------------------------------------------
    local notekeys = {'left', 'down', 'up', 'right'}
    for i = 1, 4 do
        setTextString('ctrl_note'..i, getSave(key1..notekeys[i]))
    end

    local actkeys = {'block', 'special', 'switch'}
    for i = 1, 3 do
        setTextString('ctrl_act'..i, getSave((key2 or key1)..actkeys[i]))
    end

    if getVar('allowItems') then
        setTextString('ctrl_slot1', getSave(key1..'item1'))
        setTextString('ctrl_slot2', getSave((key2 or key1)..'item2'))
    end
end





---------------------------

gs = 0.667
function ui(tag, dir, x, y)
    makeLuaSprite(tag, 'game_interface/ui/'..dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'hud'); scaleObject(tag, gs, gs, true)

    tord = getObjectOrder(tag)
end

function anim(t, img, x, y, cam)
    makeAnimatedLuaSprite(t, 'game_interface/ui/'..img, x, y); addLuaSprite(t); setProperty(t..'.antialiasing', false)
    addAnimationByPrefix(t, 'idle', 'idle', 6); setObjectCamera(t, cam or 'hud')
    tord = getObjectOrder(t)
end

function uiPix(tag, dir, x, y)
    makeLuaSprite(tag, 'game_interface/ui/'..dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'hud'); setProperty(tag..'.antialiasing', false)

    tord = getObjectOrder(tag)
end

function text(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag); setObjectCamera(tag, 'hud')
    setTextSize(tag, s); setTextFont(tag, 'righteous.ttf'); setProperty(tag..'.antialiasing', true)
    setTextBorder(tag, 0);

    setObjectOrder(tag, tord + 1)
    tord = getObjectOrder(tag)
end

function rec(tag, x, y, w, h)
    makeLuaSprite(tag, nil, x, y); addLuaSprite(tag); makeGraphic(tag, w, h, 'FFFFFF')
    setObjectCamera(tag, 'hud')
    tord = getObjectOrder(tag)
end

clips = {}
function tween(type, obj, target, time, tween)
    if type == 'x' then
        doTweenX(type..obj,obj,target,time,tween)
    elseif type == 'y' then
        doTweenY(type..obj,obj,target,time,tween)
    elseif type == 'a' then
        doTweenAlpha(type..obj,obj,target,time,tween)
    elseif type == 'ang' then
        doTweenAngle(type..obj,obj,target,time,tween)
    elseif type == 'c' then
        doTweenColor(type..obj,obj,target,time,tween)
    elseif type == 's' then
        startTween(type..obj,obj..'.scale',{x = target, y = target},time,{ease = tween})
    elseif type == 'clip' then

        if not luaSpriteExists(obj..'-clipTween') then
            table.insert(clips, obj)
            makeLuaSprite(obj..'-clipTween', nil, getProperty(obj..'.width'), getProperty(obj..'.height'))
        end

        doTweenX(type..obj..'x',obj..'-clipTween',target[1],time,tween)
        doTweenY(type..obj..'y',obj..'-clipTween',target[2],time,tween)
    end
end

function flashObj(t, v)
    g = 255
    if v == 'soft' then g = 160 end

    setProperty(t..'.colorTransform.redOffset', g)
    setProperty(t..'.colorTransform.greenOffset', g)
    setProperty(t..'.colorTransform.blueOffset', g)
    startTween(t..'_flashObj', t..'.colorTransform', {redOffset = 0, greenOffset = 0, blueOffset = 0}, 1, {ease = 'expoOut'})
end

-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end

function getValues(array)
  local i = 0
  return function() i = i + 1; return array[i] end
end

function csv(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile('dialogs/'..path..'.csv'), '\n')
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