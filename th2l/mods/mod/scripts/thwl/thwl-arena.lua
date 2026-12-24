arenaTime = 100*1000
state = 'round'
killed = false
stopTimer = true

cardsA = {'heal', 'hit', 'switch', 'shield', 'glory', 'sleep'}
pricesA = {40, 75, 75, 50, 140, 20}

cardsB = {'nothing', 'clock', 'moon', 'cut', 'more'}
pricesB = {0, 20, 75, 85, 35, 60}

badCard = 0
lastSecs = nil

curses = {'sun', 'bloom', 'bunjo', 'vora', 'angel', 'doppel'}
leave = false

cursorhp = 5

rigorMortisNum = 18

function onSongStart()
    runTimer('erazorClockMove', 0.1, 999999999)

    if getVar('stopGame') and state ~= '' or getVar('arenaWave') == 0 then
        setProperty('vocals.volume', getSave('music'))
	    setSoundVolume(nil, 0)
    else
        setProperty('vocals.volume', 0)
	    setSoundVolume(nil, getSave('music'))
    end

    if getSave('mobile') then
        curses = {'sun', 'bloom', 'vora', 'angel', 'doppel'}
    end


    ------

    for i = 1, #cardsA do
        tween('y','A_card'..i, 100, .1, 'linear')
        tween('ang','A_card'..i, 0, .6, 'linear')
    end

    for i = 1, 6 do -- #cardsB
        tween('y','B_card'..i, 100, .1, 'linear')
        tween('ang','B_card'..i, 0, .6, 'linear')
    end
end

function onCreate()
    vlang = '-'..string.lower(getSave('voices-lang'))
    lang = csv('arena', getSave('language'))

    precacheMusic('arenaEnd')

    setProperty('loopSong', true)
    setVar('shards', 0)
    setVar('arenaCrushed', 0)

    addLuaScript('scripts/modules/arena-patterns')
    addLuaScript('assets/modpack/scripts/modules/items')

    setVar('arenaWave', 0)
    callOnLuas('hitPattern', {1})


    -------

    ui('chars_chain', 'chain2', -100, -50); setProperty('chars_chain.angle', -50)
    setProperty('chars_chain.velocity.x', -33.5); setProperty('chars_chain.velocity.y', 40)
    setProperty('chars_chain.alpha', .5)

    ui('arrow', 'arrow', 10, 10+30);
    ui('char1', 'icons/'..getVar('fighterName'), 40, 10);
    ui('char2', 'icons/'..getVar('fighter2Name'), 15, 95); setProperty('char2.alpha', .5)

    text('char1_txt', '00', 0, 138, 10+28, 38); setTextBorder('char1_txt', 3, '000000'); setProperty('char1_txt.letterSpacing', 4)
    text('char2_txt', '00', 0, 138-25, 95+28, 38); setTextBorder('char2_txt', 3, '000000'); setProperty('char2_txt.letterSpacing', 4); setProperty('char2_txt.alpha', .5)

    text('char1max_txt', '/'..getVar('fighterMaxHP'), 0, (115+getProperty('char1_txt.width')) + 25, 20+28, 28); setTextBorder('char1max_txt', 3, '000000');
    setProperty('char1max_txt.letterSpacing', 4); setTextAlignment('char1max_txt', 'left')

    text('char2max_txt', '/'..getVar('fighter2MaxHP'), 0, (115+getProperty('char2_txt.width')), 105+28, 28); setTextBorder('char2max_txt', 3, '000000');
    setProperty('char2max_txt.letterSpacing', 4); setProperty('char2max_txt.alpha', .5); setTextAlignment('char2max_txt', 'left')

    -- timer

    ui('bombBg', 'bomb', 0, -200); screenCenter('bombBg', 'x'); setProperty('bombBg.alpha', .5)
    text('time', '', 0, 0, -200, 68); setProperty('time.letterSpacing', 12); setProperty('time.visible', false)

    for i = 1, 6 do
        uiTimer('m'..i)
    end

    ui('dots', 'dot', -100, 30-100); ui('comma', 'comma', -100, 80-100)

    ui('skull1', 'skull', 0, 30); ui('skull2', 'skull', 0, 30)
    text('left', getVar('arenaEnemies')..' '..lang['left'], 0, 0, 110, 32); setTextBorder('left', 2, '000000'); setProperty('left.letterSpacing', 4)

    tween('y', 'left', 105, .01, 'expoOut')


    text('round', lang['round']..' '..getVar('arenaWave'), 1260, 0, 20, 30); setTextBorder('round', 2, '000000');
    setProperty('round.letterSpacing', 2); setTextAlignment('round', 'right')

    text('diff', 'x'..getVar('patternDiff'), 1260, 0, 60, 30); setTextBorder('diff', 2, '000000');
    setProperty('diff.letterSpacing', 2); setTextAlignment('diff', 'right')


    --- TOKENS
    for i = 1, 3 do ui('token_aura'..i, 'aura'..i, 10, 600); setProperty('token_aura'..i..'.alpha', .5) end
    ui('token', 'token', 10, 600)

    text('txt_token', '000', 100, 120, 630, 30); setTextBorder('txt_token', 2, '71384F');
    setProperty('txt_token.letterSpacing', 3); setTextAlignment('txt_token', 'left')



    -- btns

    ui('btns_chain', 'chain2', 1000, 450); setProperty('btns_chain.angle', -50)
    setProperty('btns_chain.velocity.x', -33.5); setProperty('btns_chain.velocity.y', 40)
    setProperty('btns_chain.alpha', .5)

    ui('btn_pass', 'passive_', 1180, 500)
    ui('act_pass', 'passive', 1180, 500); setProperty('act_pass.alpha', 0)

    ui('btn_switch', 'btn', 1160, 580);
    ui('ico_switch', 'switch', 1160, 580)

    text('txt_switch', '?', getProperty('btn_switch.width')-15, 1160, 580+55, 32)
    setProperty('txt_switch.color', 0x000000); setTextBorder('txt_switch', 1.5, 'FFFFFF')
    setTextAlignment('txt_switch', 'right')

    ui('btn_self', 'btn_self', 1160, 580); setProperty('btn_self.visible', false)
    ui('ico_self', 'self', 1160, 580); setProperty('ico_self.visible', false)

    ui('btn_special', 'btn_special', 1060, 610); ui('act_special', 'btn', 1060, 610); setProperty('act_special.alpha', 0)
    ui('ico_special', 'special', 1060, 610); setProperty('ico_special.alpha', 0)
    ui('ico_special2', 'special', 1060, 610); setProperty('ico_special2.alpha', 0)

    ui('btn_mod', 'btn', 1060, 610)
    for i = 1, 3 do
        ui('ico_mod'..i, 'mod'..i, 1060, 610); setProperty('ico_mod'..i..'.alpha', 0)
    end

    setProperty('ico_mod1.alpha', 1)

    loadCard(0, 'R')
end

function onCreatePost()

    setMobCursorIdle(false)

-------- MINIGAMES

    uiBackdrop('int_bg', 'backdrop', 0, 0, 0x11, 'other'); screenCenter('int_bg', 'x')
    setProperty('int_bg.velocity.y', 30); setProperty('int_bg.alpha', 0)

    uiBackdrop('centerbar', 'bar', 0, 0, 0x10, 'other'); screenCenter('centerbar', 'x')
    setProperty('centerbar.velocity.y', 50); setProperty('centerbar.alpha', 0)


    ui('int_missile', 'int/missile', 0, -100)
    scaleObject('int_missile', 0, 0, false)

    for i = 1, 5 do
        anim('int_btn'..i, 'int/buttom', 0, 0, 'other')
        addAnimationByPrefix('int_btn'..i, 'anim', 'anim', 10, false)
        scaleObject('int_btn'..i, 0, 0, false)
    end

    anim('int_cont', 'int/container', 0, 0, 'other')
    addAnimationByPrefix('int_cont', 'anim', 'anim', 10, false)
    scaleObject('int_cont', 0, 0, false)

    anim('int_sun', 'int/container', 0, 0, 'other')
    addAnimationByPrefix('int_sun', 'sun', 'sun', 7); playAnim('int_sun', 'sun', true)
    addAnimationByPrefix('int_sun', 'take', 'take', 7)
    scaleObject('int_sun', 0, 0, false);

    rec('whiteTrans', 0, 720, 1280, 720, 'other'); setObjectCamera('whiteTrans','other')
    tord = tord +2
    text('cleared', lang['cleared'], 1280, 0, 250, 190, 'other'); setProperty('cleared.color', 0x000000); setProperty('cleared.visible', false)


------------- CARDS

    anim('instructor', 'instructor', 1280, 0, 'other')
    addAnimationByPrefix('instructor', 'happy', 'happy', 8, true)
    addAnimationByPrefix('instructor', 'anim', 'anim')
    playAnim('instructor', 'idle', true)

    for i = 1, #cardsA do
        ui('A_card'..i, 'cards/a'..i, 240, 100, 'other');
        scaleObject('A_card'..i, .8,.8)
        setProperty('A_card'..i..'.scale.x', 0)

        tween('y','A_card'..i, 100, .1, 'linear')
        tween('ang','A_card'..i, 0, .6, 'linear')
    end

    for i = 1, 6 do -- #cardsB
        ui('B_card'..i, 'cards/b'..i, 400, 0, 'other');
        scaleObject('B_card'..i, .8, .8)
        setProperty('B_card'..i..'.scale.x', 0)

        tween('y','B_card'..i, 100, .1, 'linear')
        tween('ang','B_card'..i, 0, .6, 'linear')
    end

    text('title', '', 1280, 0, 20, 54, 'other'); setTextFont('title', 'built.otf')
    setTextBorder('title', 2, '000000')

    --
    text('leaving', '', 0, 20, 610, 24, 'other'); setTextFont('leaving', 'audex.ttf')
    setTextBorder('leaving', 2, '000000')

    text('cdsTxt', '', 0, 20, 640, 32, 'other'); setTextFont('cdsTxt', 'audex.ttf')
    setTextBorder('cdsTxt', 2, '000000')

    text('shardsTxt', '', 0, 20, 670, 32, 'other'); setTextFont('shardsTxt', 'audex.ttf')
    setTextBorder('shardsTxt', 2, '000000')

    --
    text('skip', '', 160, 1250-160, 30, 32, 'other'); setTextFont('skip', 'audex.ttf')
    setTextBorder('skip', 2, '000000'); setTextAlignment('skip', 'right')

    text('buy', '', 0, 0, 650, 32, 'other'); setTextFont('buy', 'audex.ttf')
    setTextBorder('buy', 2, '000000'); setTextAlignment('buy', 'right')

    text('desc', '', 600, 1250-600, 570, 32, 'other'); setTextFont('desc', 'audex.ttf')
    setTextBorder('desc', 2, '000000'); setTextAlignment('desc', 'right')

    text('price', '', 0, 0, 610, 70, 'other'); setTextFont('price', 'built.otf')
    setTextBorder('price', 2, '000000'); setTextAlignment('price', 'right')

    text('curseDesc', '', 1280, 0, 630, 34, 'other'); setTextFont('curseDesc', 'audex.ttf')
    setTextBorder('curseDesc', 2, '000000')

    

    -- 

    ui('tokenIco', 'token', 20, 20, 'other'); setProperty('tokenIco.visible', false)

    text('tokenTxt', '', 0, 120, 43, 40, 'other'); setTextBorder('tokenTxt', 2, '71384F');
    setProperty('tokenTxt.letterSpacing', 3)

    makeLuaSprite('clockAnim')

    anim('clock', 'clock/clock', 0, 0, 'other')
    scaleObject('clock', .6, .6)
    scaleObject('clock', 1, 1, false)

    setProperty('clock.visible', false)


    if getSave('device') ~= 'gamepad' then
        ui('arenaCursor', 'cursor', -50, -50, 'other')
    else
        ui('arenaCursor', 'cursor_gmp', 600, 400, 'other')
    end

    setProperty('arenaCursor.alpha', 0)



    if getSave('mobile') then setProperty('arenaCursor.visible', false) end
end


function minigame(t)
    if killed then return end

    if t == 'intro' then
        startTween('vocals', 'vocals', {volume = getSave('music')}, 1, 'linear')
	    setSoundVolume(nil, 0)

        setProperty('int_bg.color', 0xFFFFFF)
        minigames = 0
        setVar('stopGame', true); state = 'minigame'
        minigame('randomize')

        setProperty('arenaCursor.alpha', 1)

        timerTags = {'bombBg', 'm1', 'm2', 'm3', 'm4', 'm5', 'm6', 'dots', 'comma'}
        for i = 1, #timerTags do
            setObjectCamera(timerTags[i], 'other')
            setObjectOrder(timerTags[i], tord+i)
        end

        setProperty('int_bg.alpha', 1)
        setProperty('centerbar.alpha', 1)

        if vlang == '-es' and getRandomBool(5) then
            playSound('ambient/arenaAnnouncer/desactiva', getSave('dialog'), 'announcer')
        else
            playSound('ambient/arenaAnnouncer/deactivate'..vlang, getSave('dialog'), 'announcer')
        end

        -- clock spawn
        if getRandomBool(30) and not getSave('mobile') and getVar('arenaWave') > 1 then
            cursorhp = 5
            setProperty('clock.x', 500); setProperty('clock.y', -100)
            setProperty('clockAnim.x', 500); setProperty('clockAnim.y', -100)
            setProperty('clock.visible', true)
        end


    elseif t == 'randomize' then
        minigames = minigames + 1
        callOnLuas('flashFX')

        targets = 0
        playSound('rankup', getSave('sound'), 'rankup')
        

        for i = 1, 5 do
            cancelTween('yint_btn'..i)
            tween('s', 'int_btn'..i, 1, .5, 'elasticOut')
            playAnim('int_btn'..i, 'idle', true)
            setProperty('int_btn'..i..'.x', getRandomInt(360,740))
            setProperty('int_btn'..i..'.y', getRandomInt(100,540))
        end

        cancelTween('yint_cont')
        tween('s', 'int_cont', 1, .5, 'elasticOut')
        playAnim('int_cont', 'idle', true)
        setProperty('int_cont.x', getRandomInt(360,740))
        setProperty('int_cont.y', getRandomInt(100,540))

        

        tween('s', 'int_sun', 1, .5, 'elasticOut')
        playAnim('int_sun', 'sun', true)
        setProperty('int_sun.x', getRandomInt(360,740))
        setProperty('int_sun.y', getRandomInt(100,540))

        if getProperty('clock.visible') then
            setProperty('clock.x', 500); setProperty('clock.y', -100)
            setProperty('clockAnim.x', 500); setProperty('clockAnim.y', -100)
        end

    elseif t == 'clear' then
        state = ''
        stopTimer = true

        
        playSound('ambient/arenaAnnouncer/clear'..getRandomInt(1,6)..vlang, getSave('dialog'), 'announcer')

        playSound('ambient/cheers', .4 * getSave('sound'), 'cheers')
        setSoundPitch('cheers', getRandomFloat(.95,1.15))

        playSound('e-bomb_close', .6*getSave('sound'), 'close')
        playSound('gas', .6*getSave('sound'), 'gas')

        setProperty('cleared.visible', true)
        setProperty('whiteTrans.y', 720)
        tween('y', 'whiteTrans', 0, .1, 'linear')

        runTimer('cards', 1.5)

    end
end




lastCard = 0
function intermission(t)
    if killed then return end

    if t == 'cardsA' then

        if getVar('patternDiff') == rigorMortisNum then
            curses = {'dice'}
            rigorMortis()
        end

        setProperty('clock.visible', false)

        for i = 1, 6 do
            setProperty('A_card'..i..'.colorTransform.redOffset', 0)
            setProperty('A_card'..i..'.colorTransform.greenOffset', 0)
            setProperty('A_card'..i..'.colorTransform.blueOffset', 0)
        end

        loadCard(0, 'R')
        playAnim('instructor', 'idle', true)

        state = 'cardsA'
        setProperty('cleared.visible', false)
        tween('y', 'whiteTrans', -720, .1, 'linear')

        uiAnim(false)
        setProperty('centerbar.alpha', 0)
        tween('x', 'instructor', 0, 2, 'expoOut')

        setTextString('title', lang['cardsA'])
        setTextString('desc', '')
        setTextString('price', '???')

        setTextString('leaving', lang['leaving'])
        setTextString('cdsTxt', getVar('cds')..' '..lang['cds'])
        setTextString('shardsTxt', getVar('shards')..' '..lang['shards'])

        setProperty('tokenIco.visible', true)
        tokens = math.min(999, tokens + 25)
        setTextString('tokenTxt', string.format("%03d", tokens))

        setTextString('skip', lang['skipA'])
        setTextString('buy', lang['buyA'])

        for i = 1, 2 do
            local a = getRandomInt(1, #cardsA, tostring(lastCard))
            lastCard = a

            tween('x', 'A_card'..a..'.scale', .8, .5, 'elasticOut')

            setProperty('A_card'..a..'.x', 130+(240*(i-1)))
        end

        fixTxt()

    elseif t == 'cardsB' then
        playSound('ui/slide', getSave('sound'), 'slide')
        playSound('ui/click', getSave('sound'), 'click')

        setProperty('int_bg.color', 0xFF6666)
        state = 'cardsB'

        setTextString('title', lang['cardsB'])
        setTextString('skip', lang['skipB'])
        setTextString('buy', lang['buyB'])

        for i = 1, 6 do
            tween('x', 'A_card'..i..'.scale', 0, .5, 'expoOut')
        end

        local a = getRandomInt(2, #cardsB)
        if getVar('arenaWave') == 0 then
            a = 1
        end

        tween('x', 'B_card'..a..'.scale', .8, .5, 'elasticOut')
        setProperty('B_card'..a..'.x', 250)

        setTextString('desc', lang['b'..a])
        setTextString('price', pricesB[a]..' '..lang['tokens'])
        badCard = a

        tokens = math.min(999, tokens + 5)
        setTextString('tokenTxt', string.format("%03d", tokens))

        fixTxt()

    elseif t == 'curse' then
        state = 'curse'

        if getVar('arenaWave') == rigorMortisNum then
            playSound('ambient/arenaAnnouncer/prepare'..vlang, getSave('dialog'), 'announcer')
        else
            playSound('ambient/arenaAnnouncer/new'..vlang, getSave('dialog'), 'announcer')
        end

        callOnLuas('flashFX')
        setProperty('int_bg.color', 0xFFFF66)

        playSound('ui/click', getSave('sound'), 'click')
        tween('x', 'B_card'..(badCard or 1)..'.scale', 0, .5, 'expoOut')

        setProperty('tokenIco.visible', false)
        curCard = nil

        setProperty('instructor.alpha', .5)
        local txttags = {'title', 'desc', 'price', 'leaving', 'cdsTxt', 'shardsTxt', 'tokenTxt', 'skip', 'buy'}
        for i = 1, #txttags do setTextString(txttags[i], '') end

        ------------

        curse = getRandomInt(1, #curses)

        setTextString('title', lang['newThreat'])
        setTextString('curseDesc', lang[curses[curse]])

        for i = 0, 5 do
            uiBackdrop('japDark'..i, 'curses/dark'..curses[curse], 0, 200+(i*50), 0x01,'other');
            if i % 2 == 0 then
                setProperty('japDark'..i..'.velocity.x', 25)
            else
                setProperty('japDark'..i..'.velocity.x', -25)
            end
        end

        ui('threatFrame', 'curses/'..curses[curse], 0, 0, 'other')
        screenCenter('threatFrame'); callOnLuas('flashObj', {'threatFrame'})

        setObjectOrder('arenaCursor', getObjectOrder('threatFrame')+1)

        uiBackdrop('japTxt1', 'curses/txt'..curses[curse], 0, 110, 0x01,'other'); setProperty('japTxt1.velocity.x', 15)
        uiBackdrop('japTxt2', 'curses/txt'..curses[curse], 0, screenHeight-150, 0x01,'other'); setProperty('japTxt2.velocity.x', -15)

        setProperty('price.alpha', 0)
        setTextString('price', '3')
        callOnLuas('tween', {'a', 'price', .6, 3, 'linear'})
        runTimer('priceCounter', 1, 3)
        fixTxt()

        if curses[curse] == 'angel' or curses[curse] == 'doppel' then
            callOnLuas('addThreat', {curses[curse], 'enemy'})
        else
            callOnLuas('addThreat', {curses[curse], 'curse'})

            if curses[curse] == 'sun' then
                table.insert(cardsB, 'heat')
            end
        end

        table.remove(curses, curse)

    elseif t == 'continue' then
        state = 'round'

        ------ bunjo check
        if luaSpriteExists('bunjo') then
            cancelTween('bunjored')
            setProperty('bunjo.visible', false)

            if luaSpriteExists('pet') then
                setProperty('pet.visible', true)
            end
            runTimer('bunjo_spawn', 26)
        end

        setVar('switches', getVar('maxSwitches'))

        setProperty('tokenIco.visible', false)
        playSound('ui/click', getSave('sound'), 'click')
        tween('x', 'B_card'..(badCard or 1)..'.scale', 0, .5, 'expoOut')

        setProperty('instructor.alpha', 1)
        callOnLuas('flashFX')

        local txttags = {'title', 'desc', 'price', 'leaving', 'cdsTxt', 'shardsTxt', 'tokenTxt', 'skip', 'buy', 'curseDesc'}
        for i = 1, #txttags do setTextString(txttags[i], '') end

        removeLuaSprite('threatFrame')
        for i = 0, 5 do removeLuaSprite('japDark'..i) end
        for i = 1, 2 do removeLuaSprite('japTxt'..i) end
        

        tween('x', 'instructor', 1280, 1, 'circIn')
        playAnim('instructor', 'anim', true)

        uiAnim(true)
        arenaTime = maxTime*1000
        stopTimer = false

        setVar('cds', getVar('cds')+425)

        setProperty('camHUD.alpha', 1)

        setProperty('vocals.volume', 0)
	    setSoundVolume(nil, getSave('music'))

        setVar('arenaWave', getVar('arenaWave')+1)
        setVar('arenaEnemies', maxEnemies+1); callOnLuas('arenaCrush')
        callOnLuas('hitPattern', {getVar('arenaWave')+1})

        setTextString('round', lang['round']..' '..getVar('arenaWave'))
        setTextString('diff', 'x'..getVar('patternDiff'))

        if getVar('patternDiff') > rigorMortisNum then
            setTextString('diff', lang['maxRigor'])
        end


        if getVar('sunRage') then runTimer('sunSpawn', getRandomInt(6,10)) end
        

        runTimer('unStopGame', .5); state = ''
        setProperty('arenaCursor.alpha', 0)
        setProperty('camGame.zoom', 1.1)

        timerTags = {'bombBg', 'm1', 'm2', 'm3', 'm4', 'm5', 'm6', 'dots', 'comma'}
        for i = 1, #timerTags do
            setObjectCamera(timerTags[i], 'hud')
        end

        setProperty('int_bg.alpha', 0)
        setProperty('centerbar.alpha', 0)

        if getVar('fighterHP') < 1 then
            setTextString('char1_txt', 'XX')
        end

        if getVar('fighter2HP') < 1 then
            setTextString('char2_txt', 'XX')
        end


        ----
        callOnLuas('switchStage')

        
    end
end


function fixTxt()
    setProperty('price.x', 1250-getProperty('price.width'))
    setProperty('buy.x', getProperty('price.x')-getProperty('buy.width')-10)
end

shakeForce = 50
function onUpdate(delta)

    globalDelta = delta

    setProperty('cleared.x', delta*getRandomInt(-60,60))
    setProperty('cleared.y', 250+(delta*getRandomInt(-60,60)))

    setProperty('curseDesc.x', delta*getRandomInt(-60,60))
    setProperty('curseDesc.y', 640+(delta*getRandomInt(-60,60)))

    if luaSpriteExists('endScreen2') then
        setProperty('endScreen2.x', delta*getRandomInt(-60,60))
        setProperty('endScreen2.y', delta*getRandomInt(-60,60))
    end

    ------------- TIMER
    if not stopTimer then

        if arenaTime < 5 and not killed then
            instaKill()
        end

        if arenaTime > 5 then
            arenaTime = arenaTime - (delta*1000)
        end

        local st = math.floor(arenaTime / 1000)
        local m = math.floor(st / 60)
        local s = st % 60
        local ms = math.floor((arenaTime % 1000) / 10)

        if s < 11 and lastSecs ~= s then
            lastSecs = s
            playSound('arenaBomb', getSave('sound'), 'bomb')
            setSoundPitch('bomb', 1+(1-(s/10)))

            for i = 1, 6 do
                setProperty('m'..i..'.color', 0xFF0000)
                doTweenColor('m'..i..'color', 'm'..i, 'FFFFFF', .6)
            end

            setProperty('comma.color', 0xFF0000)
            doTweenColor('commacolor', 'comma', 'FFFFFF', .6)

            setProperty('dots.color', 0xFF0000)
            doTweenColor('dotscolor', 'dots', 'FFFFFF', .6)
        end



        if string.format("%02d%02d%02d", m, s, ms) ~= getTextString('time') then
            setTextString('time', string.format("%02d%02d%02d", m, s, ms))
            screenCenter('time', 'x'); setProperty('time.x', getProperty('time.x')-4)

            setProperty('m1.x', getProperty('time.x')-20)
            setProperty('m2.x', getProperty('time.x')+30)
            setProperty('dots.x', getProperty('time.x')+73) --
            setProperty('m3.x', getProperty('time.x')+86)
            setProperty('m4.x', getProperty('time.x')+136)
            setProperty('comma.x', getProperty('time.x')+170) --
            setProperty('m5.x', getProperty('time.x')+186)
            setProperty('m6.x', getProperty('time.x')+236)

            local str = tostring(getTextString('time')):gsub("%.0$", "")
            for i = 1, #str do
                local tag = str:sub(i,i)

                if getProperty('m'..i..'.animation.name') ~= tag then
                    playAnim('m'..i, tag, true)
                    scaleObject('m'..i, 1.1, 1.1, false)
                    tween('s', 'm'..i, 1, .5, 'expoOut')
                end
            end
        end
    end

    for i = 1, 6 do
        setProperty('m'..i..'.x', getProperty('m'..i..'.x')+(getRandomInt(-shakeForce,shakeForce)*delta))
        setProperty('m'..i..'.y', getProperty('time.y')+(getRandomInt(-shakeForce,shakeForce)*delta))
        setProperty('m'..i..'.angle', (getRandomInt(-shakeForce,shakeForce)*delta))
    end

    setProperty('dots.y', getProperty('time.y'))
    setProperty('comma.y', getProperty('time.y')+50)



    --------- SKULLS
    screenCenter('left', 'x')
    setProperty('skull1.x', getProperty('left.x')-45)
    setProperty('skull2.x', getProperty('left.width')+getProperty('left.x')+2)

    setProperty('skull1.y', getProperty('left.y'))
    setProperty('skull2.y', getProperty('left.y'))


    ----- TOKEN

    setProperty('token_aura1.angle', getProperty('token_aura1.angle')+delta*30)
    setProperty('token_aura2.angle', getProperty('token_aura2.angle')-delta*30)
    setProperty('token_aura3.angle', getProperty('token_aura3.angle')+delta*10)










    if getVar(getVar('characterActive')..'Name') ~= 'mei' then

        setProperty('btn_special.visible', true)
        setProperty('act_special.visible', true)
        setProperty('ico_special.visible', true)
        setProperty('ico_special2.visible', true)

        setProperty('btn_mod.visible', false)
        setProperty('ico_mod1.visible', false)
        setProperty('ico_mod2.visible', false)
        setProperty('ico_mod3.visible', false)

        if getVar('fighterBar') == 10 then
            if getProperty('ico_special.alpha') == 0 then
                local s = getVar('special_scale') or 1
                local a = getVar('mobAlpha') or 1

                cancelTween('aico_special2'); cancelTween('sico_special2'); cancelTween('syico_special2')
                scaleObject('ico_special2', s, s, false)

                setProperty('btn_special.alpha', 0)
                setProperty('act_special.alpha', a)
                setProperty('ico_special.alpha', a)
                setProperty('ico_special2.alpha', a*.4)

                scaleObject('act_special', s+.2, s+.2, false)
                tween('s', 'act_special', s, s, 'elasticOut')
                tween('s', 'ico_special2', s+.3, 2, 'sineInOut')
            end
        end

    else

        setProperty('btn_special.visible', false)
        setProperty('act_special.visible', false)
        setProperty('ico_special.visible', false)
        setProperty('ico_special2.visible', false)

        setProperty('btn_mod.visible', true)
        setProperty('ico_mod1.visible', true)
        setProperty('ico_mod2.visible', true)
        setProperty('ico_mod3.visible', true)

        for i = 1, 3 do
            setProperty('ico_mod'..i..'.alpha', 0)
        end

        setProperty('ico_mod'..((getVar('meiMode') or 0)+1)..'.alpha', getVar('mobAlpha') or 1)



    end




    if getVar(getVar('characterActive')..'Passive') > 0 then
        if getProperty('act_pass.alpha') ~= 1 then
            cancelTween('aact_pass')
            setProperty('act_pass.alpha', 1)
            callOnLuas('flashObj', {'act_pass'})

            scaleObject('act_pass', 1.2, 1.2, false)
            tween('s', 'act_pass', 1, 1, 'expoOut')
        end
    else
        if getProperty('act_pass.alpha') == 1 then
            tween('a', 'act_pass', 0, .5)
        end
    end

    setTextString('txt_switch', getVar('switches'))




    --- chains

    if getProperty('btns_chain.y') > (450+124) then
        setProperty('btns_chain.x', 1000)
        setProperty('btns_chain.y', 450)
    end

    if getProperty('chars_chain.y') > (-50+124) then
        setProperty('chars_chain.x', -100)
        setProperty('chars_chain.y', -50)
    end

    --- 
    if getVar('fighterHP') > 0 then
        setTextString('char1_txt', string.format("%02d", getVar('fighterHP')))
    end

    if getVar('fighter2HP') > 0 then
        setTextString('char2_txt', string.format("%02d", getVar('fighter2HP')))
    end
    
    

    if getSave('device') ~= 'gamepad' then
        setProperty('arenaCursor.x', getMouseX('other')+math.random(-1,1))
        setProperty('arenaCursor.y', getMouseY('other')+math.random(-1,1))

    else
        if keyPressed('ui_left') then
            setProperty('arenaCursor.x', math.max(getProperty('arenaCursor.x')-(600*delta), -10))
        elseif keyPressed('ui_right') then
            setProperty('arenaCursor.x', math.min(getProperty('arenaCursor.x')+(600*delta), screenWidth-10))
        end

        if keyPressed('ui_up') then
            setProperty('arenaCursor.y', math.max(getProperty('arenaCursor.y')-(600*delta), -10))
        elseif keyPressed('ui_down') then
            setProperty('arenaCursor.y', math.min(getProperty('arenaCursor.y')+(600*delta), screenHeight-30))
        end

    end
end





function onUpdatePost()

    if leave and (mouseClicked() or keyJustPressed('accept')) then
        stopSound(_)
        rec('goodbyee', 0, 0, 1280, 720, 'other'); setProperty('goodbyee.color', 0x000000)
        setDataFromSave('TH2L', 'defeat', true)
        loadSong(loadedSongName)
    end

    if killed then return end

    if state == 'minigame' then

        if getProperty('clock.visible') then

            setProperty('clock.x', getRandomInt(1,-1)+getProperty('clockAnim.x'))
            setProperty('clock.y', getRandomInt(1,-1)+getProperty('clockAnim.y'))
            setProperty('clock.angle', getRandomFloat(1.5,-1.5))

            if overlaps('clock') then
                if cursorhp > 0 and getProperty('arenaCursor.color') == 0xFFFFFF then
                    callOnLuas('flashObj', {'clock'})

                    playSound('angry', getSave('sound'), 'cursorHurt')
                    setSoundPitch('cursorHurt', getRandomFloat(1.3,1.4))

                    setProperty('arenaCursor.color', 0xFF0000)
                    startTween('arenaCursorC', 'arenaCursor', {color = 0xFFFFFF}, .5, {ease = 'circOut'})
                    cursorhp = cursorhp - 1

                elseif cursorhp == 0 then
                    instaKill()
                end
            end
        end

        if targets == 6 and minigames < 3 then
            minigame('randomize')
        elseif targets == 6 and minigames == 3 then
            minigame('clear')
        end

        for i = 1, 5 do

            if getProperty('int_sun.animation.name') ~= 'take' and overlaps('int_btn'..i) and getProperty('int_btn'..i..'.animation.name') == 'idle' and (mousePressed() or keyPressed('accept')) then
                playAnim('int_btn'..i, 'anim', true); targets = targets + 1 --- buttoms
                tween('y', 'int_btn'..i, getProperty('int_btn'..i..'.y')+7, .5, 'elasticOut')
                tween('s', 'int_btn'..i, 0, 1.5, 'expoIn')

                playSound('e-bomb_but', getSave('sound'), 'ebombbut')
			    setSoundPitch('ebombbut', 1 + (targets / 10))
            end
            
        end


        if overlaps('int_sun') and getProperty('int_sun.scale.x') > .95 and (mouseClicked() or keyJustPressed('accept')) then -- take sun
            playAnim('int_sun', 'take', true)
            tween('s', 'int_sun', 1.1, .5, 'elasticOut')

            playSound('pop', getSave('sound'), 'take'); setSoundPitch('take', getRandomFloat(1,1.2))
        end

        if getProperty('int_sun.animation.name') == 'take' then -- taking sun
            setProperty('int_sun.x', getProperty('arenaCursor.x')-40)
            setProperty('int_sun.y', getProperty('arenaCursor.y')-40)
            setProperty('int_sun.angle', getProperty('arenaCursor.angle')+getRandomInt(-1,1))

            if (mouseReleased() or keyReleased('accept')) then -- sun in container
                playAnim('int_sun', 'sun', true)
                tween('s', 'int_sun', 1, .5, 'elasticOut')

                if objectsOverlap('int_sun', 'int_cont') then
                    playAnim('int_cont', 'anim', true); targets = targets + 1 --- buttoms
                    tween('y', 'int_cont', getProperty('int_cont.y')+7, .5, 'elasticOut')
                    tween('s', 'int_cont', 0, 1.5, 'expoIn')
                    tween('s', 'int_sun', 0, .1, 'expoOut')

                    playSound('e-bomb_but', getSave('sound'), 'ebombbut')
                    setSoundPitch('ebombbut', 1 + (targets / 10))
                end
            end
        end

    elseif state == 'cardsA' then

        for i = 1, 6 do
            if overlaps('A_card'..i) and getProperty('A_card'..i..'.scale.x') > .75 then

                if getProperty('A_card'..i..'.color') == 0xFFFFFF then
                    setProperty('A_card'..i..'.color', 0xFFFFFE)
                    tween('s', 'A_card'..i, .9, .3, 'elasticOut')

                    playSound('card', getSave('sound'), 'card')
                    setSoundPitch('card', getRandomFloat(1,1.12))
                end

                if (mouseClicked() or keyJustPressed('accept')) then
                    for i = 1, 6 do
                        setProperty('A_card'..i..'.colorTransform.redOffset', 0)
                        setProperty('A_card'..i..'.colorTransform.greenOffset', 0)
                        setProperty('A_card'..i..'.colorTransform.blueOffset', 0)
                    end

                    playSound('ui/click', getSave('sound'), 'click')

                    setProperty('A_card'..i..'.colorTransform.redOffset', 60)
                    setProperty('A_card'..i..'.colorTransform.greenOffset', 60)
                    setProperty('A_card'..i..'.colorTransform.blueOffset', 60)

                    curCard = i

                    setTextString('desc', lang['a'..i])
                    setTextString('price', pricesA[i]..' '..lang['tokens'])

                    fixTxt()
                end


            else
                if getProperty('A_card'..i..'.color') == 0xFFFFFE then
                    setProperty('A_card'..i..'.color', 0xFFFFFF)
                    tween('s', 'A_card'..i, .8, .3, 'elasticOut')
                end
            end
        end

        if overlaps('price') then
            setTextColor('price', '000000'); setTextBorder('price', 2, 'FFFFFF')

            if curCard ~= nil and (mouseClicked() or keyJustPressed('accept')) then
                if tokens >= pricesA[curCard] then
                    tokens = tokens - pricesA[curCard]
                    loadCard(curCard, 'A')
                    intermission('cardsB')
                    curCard = nil
                    playSound('ui/buy', getSave('sound'), 'buy')
                    playAnim('instructor', 'happy', true)

                    loadCard(curCard, 'A')
                    playSound('inventory', getSave('sound'), 'inventory')
                else
                    playSound('ui/locked', getSave('sound'), 'locked')
                end
            end
        else
            setTextColor('price', 'FFFFFF'); setTextBorder('price', 2, '000000')
        end

        if overlaps('skip') then
            setTextColor('skip', '000000'); setTextBorder('skip', 2, 'FFFFFF')

            if (mouseClicked() or keyJustPressed('accept')) then
                intermission('cardsB')
            end
        else
            setTextColor('skip', 'FFFFFF'); setTextBorder('skip', 2, '000000')
        end





    elseif state == 'cardsB' then

        if overlaps('price') then
            setTextColor('price', '000000'); setTextBorder('price', 2, 'FFFFFF')

            if badCard ~= nil and (mouseClicked() or keyJustPressed('accept')) then
                if tokens >= pricesB[badCard] then
                    tokens = tokens - pricesB[badCard]

                    if #curses > 0 then
                        intermission('curse')
                    else
                        intermission('continue')
                    end

                    badCard = nil
                    playSound('ui/buy', getSave('sound'), 'buy')
                else
                    playSound('ui/locked', getSave('sound'), 'locked')
                end
            end
        else
            setTextColor('price', 'FFFFFF'); setTextBorder('price', 2, '000000')
        end

        if overlaps('skip') then
            setTextColor('skip', '000000'); setTextBorder('skip', 2, 'FFFFFF')

            if (mouseClicked() or keyJustPressed('accept')) then
                loadCard(badCard, 'B')
                playSound('inventory', getSave('sound'), 'inventory')

                if #curses > 0 then
                    intermission('curse')
                else
                    intermission('continue')
                end
            end
        else
            setTextColor('skip', 'FFFFFF'); setTextBorder('skip', 2, '000000')
        end

    elseif state == 'curse' then
        if getTextString('price') == lang['ready'] then
            if overlaps('price') then
                setTextColor('price', '000000'); setTextBorder('price', 2, 'FFFFFF')

                if (mouseClicked() or keyJustPressed('accept')) then
                    intermission('continue')
                end
            else
                setTextColor('price', 'FFFFFF'); setTextBorder('price', 2, '000000')
            end
        end

    end

    if state == 'cardsA' or state == 'cardsB' then
        if overlaps('leaving') or overlaps('cdsTxt') or overlaps('shardsTxt') then
            setTextColor('leaving', '000000'); setTextBorder('leaving', 2, 'FFFFFF')
            setTextColor('cdsTxt', '000000'); setTextBorder('cdsTxt', 2, 'FFFFFF')
            setTextColor('shardsTxt', '000000'); setTextBorder('shardsTxt', 2, 'FFFFFF')

            if mouseClicked() or keyJustPressed('accept') then
                arenaEnd()
            end

        else
            setTextColor('leaving', 'FFFFFF'); setTextBorder('leaving', 2, '000000')
            setTextColor('cdsTxt', 'FFFFFF'); setTextBorder('cdsTxt', 2, '000000')
            setTextColor('shardsTxt', 'FFFFFF'); setTextBorder('shardsTxt', 2, '000000')
        end
    end

    if leave then
        if not luaSpriteExists('deathScreen') then
            if mouseClicked() or keyJustPressed('accept') then
                stopSound(_)
                rec('goodbyee', 0, 0, 1280, 720, 'other'); setProperty('goodbyee.color', 0x000000)
                setDataFromSave('TH2L', 'defeat', false)
                loadSong('main-menu')
            end
        end
    end
end



function arenaEnd()
    state = 'end'

    setProperty('vocals.volume', 0)
    stopSound('Ambient')
    playMusic('arenaEnd', .6*getSave('music'), false)
    setProperty('loopSong', false)

    rec('whiteEnd', 0, 0, 1280, 720, 'other'); setProperty('whiteEnd.alpha', 0)
    doTweenAlpha('whiteEnd', 'whiteEnd', .5, .4, 'expoOut'); setBlendMode('whiteEnd', 'add')

    ui('sunFX', 'endfx', 0, 0, 'other'); setBlendMode('sunFX', 'add'); setProperty('sunFX.alpha', 0)
    doTweenAlpha('sunFX', 'sunFX', .6, .6, 'linear')


    anim('realSun', 'sun', 0, 0, 'other'); scaleObject('realSun', 0, 0, false)
    tween('s', 'realSun', 1, .6, 'expoOut')
    tween('ang', 'realSun', 180, .4, 'expoIn')
    startTween('realSunColor', 'realSun.colorTransform', {redOffset = 255, greenOffset = 255, blueOffset = 170}, .3, {ease = 'linear'})

    setObjectOrder('whiteEnd', getObjectOrder('realSun')-1)

    runTimer('endFlash', .32)
end



function loadCard(id, type)
    if type == 'A' then
        if id == 1 then ---------------------- HEAL
            if not getVar('fighterDead') then
                playSound('heal', getSave('sound'), 'heal')
                setVar('fighterHP', getVar('fighterMaxHP'))
            end

            if not getVar('fighter2Dead') then
                playSound('heal', getSave('sound'), 'heal')
                setVar('fighter2HP', getVar('fighter2MaxHP'))
            end

        elseif id == 2 then
            setVar('extraDmg', 2)

        elseif id == 3 then
            superSwitch = true

        elseif id == 4 then
            callOnLuas('makeShield')

        elseif id == 5 then
            setVar('fighterRevive', true)
            setVar('fighter2Revive', true)

        elseif id == 6 then
            setVar('bloomSleep', true)

        end

    elseif type == 'B' then

        if id == 2 then
            maxTime = 37

        elseif id == 3 then
            setProperty('blindfx.visible', true)

        elseif id == 4 then
            setVar('fighterHP', getVar('fighterHP')-5)
            setVar('fighter2HP', getVar('fighter2HP')-5)

        elseif id == 5 then
            maxEnemies = 6

        elseif id == 6 then
            setVar('sunRage', true)

        end



    elseif type == 'R' then
        setVar('extraDmg', 0)
        superSwitch = false
        setVar(false)

        maxTime = 47
        setProperty('blindfx.visible', false)
        setVar('sunRage', false)
        maxEnemies = 5
    end
end







function onTimerCompleted(t, loops)
    if t == 'erazorClockMove' and getVar('stopGame') then
        doTweenX('clockX', 'clockAnim', getProperty('arenaCursor.x')-35, 1, 'linear')
        doTweenY('clockY', 'clockAnim', getProperty('arenaCursor.y')-25, 1, 'linear')
    end

    if t == 'sunDeath' then
        setVar('stopGame', true)
        stopTimer = true
        anim('realSun', 'sun', 0, 0, 'other'); scaleObject('realSun', 0, 0, false)
        tween('s', 'realSun', 1, .6, 'circOut')
        tween('ang', 'realSun', -180, .4, 'expoIn')

        runTimer('sunKill', .32)
    end

    if t == 'sunKill' then
        startTween('playbackTwn', 'game', {playbackRate = .9}, 1, {ease = 'linear'})
        setProperty('vocals.volume', 0)
        setSoundVolume(_, 0)

        
        anim('deathScreen', 'death', 0, 0, 'other')
        tween('s', 'deathScreen', 1.05, 1, 'circOut')

        addAnimationByPrefix('deathScreen', 'anim', 'anim', 12, false); playAnim('deathScreen', 'anim')

        stopSound('Ambient')
        playSound('sunDeath', getSave('sound'), 'death')

        runTimer('deathMusic', 6)
    end

    if t == 'deathMusic' then
        playSound('ui/click', getSave('sound'), 'click')

        text('gameOverText', lang['gameover'], 0, 0, 0, 36, 'other');
        setTextBorder('gameOverText', 2, '000000'); setTextFont('gameOverText', 'jap.otf')
        screenCenter('gameOverText'); setProperty('gameOverText.letterSpacing', 3)

        playMusic('arenaDeath', .6*getSave('music'), true)

        leave = true
    end
    ------
    if t == 'endFlash' then
        setObjectOrder('whiteEnd', getObjectOrder('realSun')+1)
        cancelTween('whiteEnd')
        setProperty('whiteEnd.alpha', 1)
        runTimer('realEnd', .16)
    end

    if t == 'realEnd' then
        setProperty('whiteEnd.alpha', 1)
        tween('a', 'whiteEnd', 0, 3)

        ui('endScreen','endScreen',0,0,'other'); scaleObject('endScreen', 1.3, 1.3, false)
        tween('s', 'endScreen', 1, 15, 'circOut')

        ui('endScreen2','endScreen',0,0,'other'); setBlendMode('endScreen2', 'add')
        tween('a', 'endScreen2', .15, 16)

        ui('endScreen3','endScreen',0,0,'other'); setBlendMode('endScreen3', 'add')
        tween('a', 'endScreen3', 0, 4, 'circOut'); tween('s', 'endScreen3', 2, 4)

        addShader()

        runTimer('endDiscs', 8)
    end

    if t == 'endDiscs' then
        playSound('ui/click', getSave('sound'), 'click')
        text('endCds', string.upper(lang['cds'])..': '..getVar('cds'), 0, 30, 450, 34, 'other');
        setTextBorder('endCds', 2, '452B00'); setTextFont('endCds', 'jap.otf')
        callOnLuas('flashObj', {'endCds'})
        
        setSave('discs', getSave('discs') + getVar('cds'))

        runTimer('endShards', 1)
    end

    if t == 'endShards' then
        playSound('ui/click', getSave('sound'), 'click')
        text('endShards', string.upper(lang['shards'])..': '..getVar('shards'), 0, 30, getProperty('endCds.y')+40, 34, 'other');
        setTextBorder('endShards', 2, '452B00'); setTextFont('endShards', 'jap.otf')
        callOnLuas('flashObj', {'endShards'})

        setSave('shards', (getSave('shards') or 0) + getVar('shards'))

        runTimer('endRound', 1)
    end

    if t == 'endRound' then
        playSound('ui/click', getSave('sound'), 'click')
        text('endRound', lang['round']..': '..getVar('arenaWave'), 0, 30, getProperty('endShards.y')+40, 34, 'other');
        setTextBorder('endRound', 2, '452B00'); setTextFont('endRound', 'jap.otf')
        callOnLuas('flashObj', {'endRound'})

        if (getSave('arenaLastRound') or 0) < getVar('arenaWave') then
            setSave('arenaLastRound', getVar('arenaWave'))
        end

        runTimer('endEnemies', 1)
    end

    if t == 'endEnemies' then
        playSound('ui/click', getSave('sound'), 'click')
        text('endEnemies', string.upper(lang['enemies'])..': '..getVar('arenaCrushed'), 0, 30, getProperty('endRound.y')+40, 34, 'other');
        setTextBorder('endEnemies', 2, '452B00'); setTextFont('endEnemies', 'jap.otf')
        callOnLuas('flashObj', {'endEnemies'})

        setSave('arenaCrushes', (getSave('arenaCrushes') or 0) + getVar('arenaCrushed'))

        runTimer('endLeave', 2)
    end

    if t == 'endLeave' then
        playSound('ui/click', getSave('sound'), 'click')
        text('endLeave', lang['leave'], 0, 30, getProperty('endEnemies.y')+40, 56, 'other');
        setTextBorder('endLeave', 2, '452B00'); setTextFont('endLeave', 'jap.otf')
        leave = true
    end


    ---
    if t == 'priceCounter' then
        v = tonumber(getTextString('price'))

        v = v - 1
        setTextString('price', v)

        if v == 0 then
            setTextString('price', lang['ready'])
            callOnLuas('flashObj', {'price'})
            cancelTween('aprice')
            setProperty('price.alpha', 1)
        end

        fixTxt()
    end

    if t == 'cards' then
        intermission('cardsA')
    end

    if t == 'unStopGame' then
        setVar('stopGame', false)
        callOnLuas('thZoom', {1.1, 1, 'expoOut'})
    end
end

function onTweenCompleted(t)
    if t == 'sico_special2' then
        local s = getVar('special_scale') or 1
        if getProperty('ico_special2.scale.x') == s+.3 then
            tween('s', 'ico_special2', 1, s+.5, 'sineInOut')
        else
            tween('s', 'ico_special2', s+.3, 2, 'sineInOut')
        end
    end

    for i = 1, 6 do
        if t == 'yA_card'..i then
            if getProperty('A_card'..i..'.y') == 110 then
                tween('y','A_card'..i, 160, getRandomFloat(2,2.3), 'sineInOut')
            else
                tween('y','A_card'..i, 110, getRandomFloat(2,2.3), 'sineInOut')
            end
        end

        if t == 'angA_card'..i then
            if getProperty('A_card'..i..'.angle') == -3 then
                tween('ang','A_card'..i, 3, getRandomFloat(2,2.3), 'sineInOut')

            else
                tween('ang','A_card'..i, -3, 2.3, 'sineInOut')
            end
        end
    end

    for i = 1, 6 do -- #cardsB
        if t == 'yB_card'..i then
            if getProperty('B_card'..i..'.y') == 110 then
                tween('y','B_card'..i, 160, getRandomFloat(2,2.3), 'sineInOut')
            else
                tween('y','B_card'..i, 110, getRandomFloat(2,2.3), 'sineInOut')
            end
        end

        if t == 'angB_card'..i then
            if getProperty('B_card'..i..'.angle') == -3 then
                tween('ang','B_card'..i, 3, getRandomFloat(2,2.3), 'sineInOut')

            else
                tween('ang','B_card'..i, -3, 2.3, 'sineInOut')
            end
        end
    end
end


function onStepHit()
    leftpos = 105

    if getVar('arenaWave') == 0 then leftpos = 50 end

    if curStep % 2 == 0 then
        if getProperty('left.y') == leftpos then
            tween('y', 'left', leftpos+5, .12, 'circIn')
        else
            tween('y', 'left', leftpos, .12, 'circOut')
        end
    end
end

function arenaCrush()
    setVar('arenaEnemies', getVar('arenaEnemies')-1)
    setTextString('left', (getVar('arenaEnemies'))..' '..lang['left'])

    playSound('ambient/arenaAnnouncer/'..getVar('arenaEnemies')..vlang, getDataFromSave('TH2L', 'dialog') * .6, 'announcer')
    setVar('arenaCrushed', getVar('arenaCrushed') + 1)

    if getVar('arenaEnemies') == 0 then
        minigame('intro')
    end
end


----- details

function instaKill()
    killed = true
    stopTimer = true

    stopSound('cursorHurt')

    setVar('stopGame', true)

    uiAnim(false)
    tween('s', 'arenaCursor', 0, 1, 'circIn')
    
    playSound('bomb', getSave('sound'), 'bomb')
    playSound('beam-old', getSave('sound'), 'beam')
    setVar(getVar('characterActive')..'DmgTaken', 99)

    runTimer('sunKill', .01)
end

local boolToNum = { [true] = 1, [false] = 0 }
function onSwitch()
    local vars = {
        v1 = boolToNum[getVar('characterActive') == 'fighter'],
        v2 = boolToNum[getVar('characterActive') == 'fighter2']
    }

    for i = 1, 2 do
        tween('x', 'char'..i, 15+(25*vars['v'..i]), .5, 'expoOut')
        tween('a', 'char'..i, .5+(.5*vars['v'..i]), .5, 'expoOut')

        tween('x', 'char'..i..'_txt', 115+(25*vars['v'..i]), .5, 'expoOut')
        tween('a', 'char'..i..'_txt', .5+(.5*vars['v'..i]), .5, 'expoOut')

        tween('x', 'char'..i..'max_txt', (115+getProperty('char'..i..'_txt.width')) + (25*vars['v'..i]), .5, 'expoOut')
        tween('a', 'char'..i..'max_txt', .5+(.5*vars['v'..i]), .5, 'expoOut')
    end

    if vars.v1 == 1 then
        tween('y', 'arrow', 10+30, .5, 'expoOut')
    else
        tween('y', 'arrow', 95+30, .5, 'expoOut')
    end
end

tokens = 0
function rankPoints(v)

    if v < 1 then return end

    scaleObject('token', 1.1, 1.1, false)
    tween('s', 'token', 1, 1, 'expoOut')

    scaleObject('txt_token', 1.1, 1.1, false)
    tween('s', 'txt_token', 1, 1, 'expoOut')

    tokens = math.min(999, tokens + 1)
    setTextString('txt_token', string.format("%03d", tokens))
end

function onSpecialAnim()
    setProperty('act_special.alpha', 0)
    setProperty('ico_special.alpha', 0)

    local a = getVar('mobAlpha') or 1
    local s = getVar('special_scale') or 1

    setProperty('btn_special.alpha', a)

    scaleObject('btn_special', s+0.2, s+0.2, false)
    tween('s', 'btn_special', s, s, 'expoOut')

    scaleObject('btn_mod', s+0.2, s+0.2, false)
    tween('s', 'btn_mod', s, s, 'expoOut')

    callOnLuas('flashObj', {'btn_special'})

    tween('s', 'ico_special2', s*2, 1, 'expoOut')
    tween('a', 'ico_special2', 0, 1, 'circOut')
end

function switchBlock()

    if superSwitch then
        setVar('enemyHP', getVar('enemyHP')-40)
        setVar('extraDmg', getVar('extraDmg')+1)
    end

    local s = getVar('switch_scale') or 1

    callOnLuas('flashObj', {'btn_switch'})

    scaleObject('btn_switch', s+0.2, s+0.2, false)
    tween('s', 'btn_switch', s, s, 'elasticOut')

    scaleObject('ico_switch', s+0.3, s+0.3, false)
    tween('s', 'ico_switch', s, s, 'expoOut')



    callOnLuas('flashObj', {'btn_self'})

    scaleObject('btn_self', s+0.2, s+0.2, false)
    tween('s', 'btn_self', s, 1, 'elasticOut')

    scaleObject('ico_self', s+0.3, s+0.3, false)
    tween('s', 'ico_self', s, 2, 'expoOut')

    --

    playSound('crowd2', .9 * getDataFromSave('TH2L', 'sound'), 'crowd')
    setSoundPitch('crowd', getRandomFloat(.9,1.2))

    callOnLuas('thZoom', {1.1, 1.2, 'expoOut'})

    if getDataFromSave('TH2L', 'reducedfx') then return end
    setProperty('shadertest.x', .12)
    doTweenX('shadertest', 'shadertest', 0, 1.5, 'expoOut')
end


function rigorMortis() -- LAST HOPE STANDING
    setVar('switches', 90)
    callOnLuas('hitPattern', {20})
    addLuaScript('scripts/curses/diceSpawn')

    setVar('LHS', true)
    setProperty('btn_switch.visible', false)
    setProperty('ico_switch.visible', false)
    setProperty('txt_switch.visible', false)

    setProperty('btn_self.visible', true)
    setProperty('ico_self.visible', true)
end



function uiAnim(t)
    if t then
        tween('y', 'bombBg', 0, 1, 'bounceOut')
        tween('y', 'time', 30, 1, 'bounceOut')
    else
        tween('y', 'bombBg', 0-300, 1, 'circIn')
        tween('y', 'time', 30-300, 1, 'circIn')
    end
end




----- funcs
tord = 0
function ui(t, img, x, y, cam)
    makeLuaSprite(t, 'game_interface/arena/'..img, x, y); addLuaSprite(t); setProperty(t..'.antialiasing', false)
    setObjectCamera(t, cam or 'hud')
    tord = getObjectOrder(t)
end

function rec(tag, x, y, w, h, cam)
    makeLuaSprite(tag, nil, x, y); addLuaSprite(tag, true); makeGraphic(tag, w, h, 'FFFFFF')
    setObjectCamera(tag, cam or 'hud')
    tord = getObjectOrder(tag)
end

function anim(t, img, x, y, cam)
    makeAnimatedLuaSprite(t, 'game_interface/arena/'..img, x, y); addLuaSprite(t); setProperty(t..'.antialiasing', false)
    addAnimationByPrefix(t, 'idle', 'idle', 6); setObjectCamera(t, cam or 'hud')
    tord = getObjectOrder(t)
end

function uiTimer(t)
    makeAnimatedLuaSprite(t, 'game_interface/arena/nums', -100, -100); addLuaSprite(t)
    setObjectCamera(t, 'hud'); setProperty(t..'.antialiasing', false)

    for i = 0, 9 do
        addAnimationByPrefix(t, i, i..'n')
    end

    tord = getObjectOrder(t)
end

function text(tag, txt, w, x, y, s, cam)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag); setObjectCamera(tag, cam or 'hud')
    setTextSize(tag, s); setTextFont(tag, 'built.otf'); setProperty(tag..'.antialiasing', false)
    setTextBorder(tag, 0);

    setObjectOrder(tag, tord + 1)
    tord = getObjectOrder(tag)
end

function uiBackdrop(t, img, x, y, type, cam)
    createInstance(t, 'flixel.addons.display.FlxBackdrop', {nil, type})
    loadGraphic(t, 'game_interface/arena/'..img); setObjectCamera(t, cam or 'hud')
    setProperty(t..'.x', x); setProperty(t..'.y', y)
    addLuaSprite(t); setProperty(t..'.antialiasing', false)

    tord = getObjectOrder(t)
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
    elseif type == 'c' then
        doTweenColor(type..obj,obj,target,time,tween)
    elseif type == 's' then
        doTweenX(type..obj,obj..'.scale',target,time,tween)
        doTweenY(type..'y'..obj,obj..'.scale',target,time,tween)
    end
end

-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end

isGmp = getSave('device') == gmp
function overlaps(obj)
    if not isGmp then
        mX = getProperty('arenaCursor.x')
        mY = getProperty('arenaCursor.y')
    else
        mX = getProperty('arenaCursor.x')+40
        mY = getProperty('arenaCursor.y')+40
    end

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

function addShader()
    addLuaScript('scripts/shaders/heat')
end