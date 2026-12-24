counter = {}
timers = {
    ['ES'] = {
        class1 = {11.6, 5, 15, 10},
        class2 = {18, 7, 8},
        class3 = {10, 3, 20.6, 6},
        class4 = {13, 15, 1},
        class7 = {7.5,5,7,15},
        class8 = {11,6,8,9,8}
    },

    ['EN'] = {
        class1 = {10, 5, 14, 9},
        class2 = {16, 6, 8},
        class3 = {8, 3, 16, 5},
        class4 = {13, 15},
        class7 = {7,4,6,15},
        class8 = {11,6,8,10,10}
    },
}
tsubt = {
    ['ES'] = {
        class1 = {3, 5, 4, 8.5, 6, 6, 5, 5, 5},
        class2 = {3, 4, 8, 5,  7,  9},
        class3 = {3, 9,  9,  8, 7, 12,  15},
        class4 = {3, 6, 9,  6, 6, 9},
        class7 = {2, 3.6, 19,  9,  3, 9,  2, 5.6, 99},
        class8 = {2, 3, 4, 9,  9,  9,  29,  29}
    },

    ['EN'] = {
        class1 = {2.5, 4.5, 9,  7, 6, 5, 5, 5, 5},
        class2 = {2.7, 4, 7, 9,  9,  9},
        class3 = {2.7, 9,  9,  6.4, 6, 19,  19},
        class4 = {2.7, 5.5, 9,  6.5, 6, 9},
        class7 = {1.5, 4, 19,  9,  3, 9,  2, 5.6, 99},
        class8 = {2, 3, 4, 9,  9,  9,  29,  29}
    },
}

curClass = nil
state = nil

dummyAttack = false

function onCreate()
    vol = getSave('dialog')
    lang = csv('class', getSave('language'))
    vlang = getSave('voices-lang')
    subt = csv('class_subt', getSave('language'))

    text('task', '', 0, 0, 540, 24)

    
    makeLuaSprite('subtRec'); addLuaSprite('subtRec'); setObjectCamera('subtRec', 'hud');
    makeGraphic('subtRec', 1, 1, '000000'); scaleObject('subtRec', 0, 0, false); setProperty('subtRec.alpha', .4)

    text('subtitle', '', 580, 190, 603, 24); setTextFont('subtitle', 'audex.ttf');
    setTextAlignment('subtitle', 'left');

    setObjectOrder('subtRec', getObjectOrder('subtitle') - 1)

    ------

    makeLuaSprite('tbgblack', 'game_interface/practice/tutor/bgblack', 20, screenHeight - 180)
    addLuaSprite('tbgblack'); setObjectCamera('tbgblack', 'hud'); scaleObject('tbgblack', 0, 0, false)

    makeLuaSprite('tbg', 'game_interface/practice/tutor/bg', 20, screenHeight - 180)
    addLuaSprite('tbg'); setObjectCamera('tbg', 'hud'); scaleObject('tbg', 0, 0, false)

    makeLuaSprite('tyel', 'game_interface/practice/tutor/yellow', 20, screenHeight - 180)
    addLuaSprite('tyel'); setObjectCamera('tyel', 'hud'); scaleObject('tyel', 0, 0, false)

    makeAnimatedLuaSprite('tface', 'game_interface/practice/tutor/face', 20, screenHeight - 180)
    addAnimationByPrefix('tface', 'idle', 'face idle', 7)
    addAnimationByPrefix('tface', 'talk', 'face talk', 9); playAnim('tface', 'idle', true)
    addLuaSprite('tface'); setObjectCamera('tface', 'hud'); scaleObject('tface', 0, 0, false)

    runTimer('tutorAnim', .1, 9999999)

end

function onSongStart()
    runTimer('tutorAnim', .1, 9999999)
end

function openClass(n)
    dummyAttack = false

    setVar('no_basic', true); setVar('no_sec', true); setVar('no_special', true)
    setVar('no_switch', true)
    --

    playSound('ambient/tutorial/'..vlang..'/'..n..'class-0', vol, 'tutor')
    playSubt(n, 0)

    runTimer(n..'task_1', timers[vlang]['class'..n][1])
    curClass = n
    state = 0

    if getVar('characterActive') == 'singer' then
        callOnLuas('onSwitch')
        setProperty('boyfriend.stunned', true)
    end
end


function onTimerCompleted(t)
    if t == 'tutorAnim' then
        
        setProperty('tbgblack.flipX', not getProperty('tbgblack.flipX'))
        setProperty('tbgblack.flipY', not getProperty('tbgblack.flipY'))
        setProperty('tbgblack.angle', getProperty('tbgblack.angle') - 3)

        setProperty('tbg.flipX', not getProperty('tbg.flipX'))
        setProperty('tbg.flipY', not getProperty('tbg.flipY'))
        setProperty('tbg.angle', getProperty('tbg.angle') + 5)
    end

    ------------------- SUBTITLES
    if t == 'subt' then
        playSubt(curSubClass, curSub + 1)
    end

    ----
    if t == 'meiballhitcount' then
        addToCounter('meiball')

        if curClass == 8 and state == 2 then
            showTask(lang['meiball']..' ['..counter.meiball..'/5]', false)

            if counter.meiball == 5 then
                showTask('', false)

                setVar('no_basic', true)
                setVar('no_sec', true)

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/8class-2', vol, 'tutor')
                runTimer('8task_3', timers[vlang]['class8'][3])
            end
        end
    end

    if t == 'meibombhitcount' then
        addToCounter('meibomb')
    end

    if t == 'meimultihitcount' then
        addToCounter('meimulti')
    end

    if t == 'mikuspecialbasic' then
        addToCounter('mikuspecial')

        if curClass == 7 and state == 3 and counter.mikuspecial == 1 then
            showTask('', false)

            setVar('no_special', false)

            playSubt(curSubClass, curSub + 1)
            playSound('ambient/tutorial/'..vlang..'/7class-3', vol, 'tutor')
            runTimer('7task_4', timers[vlang]['class7'][4])
        end
    end

    if t == 'countblock' then
        addToCounter('block')

        if curClass == 2 and state == 1 then
            showTask(lang['block_enemy']..' ['..counter.block..'/5]', false)

            if counter.block == 5 then
                showTask('', false)
                dummyAttack = false

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/2class-1', vol, 'tutor')
                runTimer('2task_2', timers[vlang]['class2'][2])
            end
        end
    end

    if t == 'countpblock' then
        addToCounter('pblock')

        if curClass == 2 and state == 2 then
            showTask(lang['pblock_enemy']..' ['..counter.pblock..'/5]', false)

            if counter.pblock == 5 then
                showTask('', false)
                dummyAttack = false

                playSubt(curSubClass, curSub)
                playSound('ambient/tutorial/'..vlang..'/2class-2', vol, 'tutor')
                runTimer('2task_3', timers[vlang]['class2'][3])
            end
        end
    end


    if t == 'countcancel' then
        addToCounter('cancel')

        if curClass == 3 and state == 5 then
            showTask(lang['cancel']..' ['..counter.cancel..'/7]', false)

            if counter.cancel == 7 then
                showTask('', false)
                dummyAttack = false

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/3class-3', vol, 'tutor')
                runTimer('3task_4', timers[vlang]['class3'][4])
            end

        elseif curClass == 7 and state == 2 then
            showTask(lang['mikucancel']..' ['..counter.cancel..'/5]', false)

            if counter.cancel == 5 then
                showTask('', false)
                setVar('no_sec', true)
                setVar('no_special', true)
                dummyAttack = false

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/7class-2', vol, 'tutor')
                runTimer('7task_3', timers[vlang]['class7'][3])
            end
        end
    end

    if t == 'countparry' then
        addToCounter('parry')

        if curClass == 8 and state == 3 then
            showTask(lang['meiparry']..' ['..counter.parry..'/5]', false)

            if counter.parry == 5 then
                showTask('', false)
                dummyAttack = false

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/8class-3', vol, 'tutor')
                runTimer('8task_4', timers[vlang]['class8'][4])
            end
        end
    end

    if t == 'countsblock' then
        addToCounter('switchblock')

        if curClass == 4 and state == 0 then

            if counter.switchblock == 1 then
                showTask('', false)
                dummyAttack = false

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/4class-1', vol, 'tutor')
                runTimer('4task_2', timers[vlang]['class4'][2])
                state = 1
            end

        elseif curClass == 4 and state == 2 then

            showTask(lang['switchblock']..' ['..counter.switchblock..'/4]', false)

            if counter.switchblock == 4 then
                showTask('', false)
                dummyAttack = false

                runTimer('4task_3', timers[vlang]['class4'][3])
            end
        end
    end



    --
    if t == '1task_1' then
        counter.notes = 0
        counter.basic = 0

        showTask(lang['press_switch']..' ['..getKey('switch')..']', true)
        setVar('no_switch', false)
        state = 1

    elseif t == '1task_2' then
        callOnLuas('onSwitch')
        runTimer('1task_3', timers[vlang]['class1'][3])

    elseif t == '1task_3' then
        setVar('no_basic', false); setVar('no_sec', false)
        callOnLuas('onSwitch')
        runTimer('1task_4', timers[vlang]['class1'][4])

    elseif t == '1task_4' then
        openMenu()
        setDataFromSave('TH2L', 'check_class1', true)
    end




    if t == '2task_1' then
        counter.block = 0
        counter.pblock = 0

        showTask(lang['block_enemy']..' ['..getKey('block')..']', true)
        setVar('no_pblock', true)
        dummyAttack = true
        state = 1

    elseif t == '2task_2' then
        showTask(lang['pblock_enemy']..' ['..getKey('block')..']', true)
        setVar('no_pblock', false)
        dummyAttack = true
        state = 2

    elseif t == '2task_3' then
        openMenu()
        setDataFromSave('TH2L', 'check_class2', true)

    end



    if t == '3task_1' then
        counter.basic = 0
        counter.sec = 0
        counter.cancel = 0
        
        showTask(lang['press_basic']..' ['..getKey('basic')..']', true)
        setVar('no_basic', false)
        state = 1

    elseif t == '3task_2' then
        showTask(lang['press_sec']..' ['..getKey('sec')..']', true)
        setVar('no_sec', false)
        state = 3

    elseif t == '3task_3' then
        dummyAttack = true
        showTask(lang['cancel']..' ['..getKey('special')..']', true)
        setVar('no_basic', false)
        setVar('no_sec', false)
        setVar('no_special', false)
        state = 5

    elseif t == '3task_4' then
        openMenu()
        setDataFromSave('TH2L', 'check_class3', true)

    end

    if t == '4task_1' then
        counter.switchblock = 0

        dummyAttack = true
        setVar('no_switch', false)
        showTask(lang['switchblock']..' ['..getKey('switch')..']', true)
        state = 0

    elseif t == '4task_2' then
        counter.switchblock = 0

        dummyAttack = true
        setVar('no_switch', false)
        showTask(lang['switchblock']..' ['..getKey('switch')..']', true)
        state = 2

    elseif t == '4task_3' then
        openMenu()
        setDataFromSave('TH2L', 'check_class4', true)
    end




    ------------- MIKU
    if t == '7task_1' then
        counter.basic = 0
        counter.mikuspecial = 0
        
        showTask(lang['press_basic']..' ['..getKey('basic')..']', true)
        setVar('no_basic', false)
        state = 1

    elseif t == '7task_2' then
        counter.cancel = 0
        
        showTask(lang['mikucancel']..' ['..getKey('sec')..' + '..getKey('special')..']', true)
        setVar('no_sec', false)
        setVar('no_special', false)
        dummyAttack = true
        state = 2

    elseif t == '7task_3' then
        counter.mikuspecial = 0
        
        showTask(lang['miku']..' ['..getKey('sec')..' + '..getKey('basic')..']', true)
        setVar('no_basic', false)
        setVar('no_sec', false)
        setVar('no_special', true)
        state = 3

    elseif t == '7task_4' then
        openMenu()
        setDataFromSave('TH2L', 'check_class7', true)
    end



    -------- MEI
    if t == '8task_1' then
        counter.basic = 0
        counter.meiball = 0; counter.meibomb = 0; counter.meimulti = 0
        counter.parry = 0
        
        showTask(lang['press_basic']..' ['..getKey('basic')..']', true)
        setVar('no_basic', false)
        state = 1

    elseif t == '8task_2' then
        
        showTask(lang['meiball']..' ['..getKey('sec')..' + '..getKey('basic')..']', true)
        setVar('no_basic', false)
        setVar('no_sec', false)
        state = 2

    elseif t == '8task_3' then
        
        showTask(lang['meiparry']..' ['..getKey('sec')..' + '..getKey('basic')..']', true)
        setVar('no_basic', false)
        setVar('no_sec', false)
        dummyAttack = true
        state = 3

    elseif t == '8task_4' then
        
        showTask(lang['meimodes']..' ['..getKey('special')..']', true)
        setVar('no_basic', false)
        setVar('no_sec', false)
        setVar('no_special', false)
        state = 4

    elseif t == '8task_5' then
        
        openMenu()
        setDataFromSave('TH2L', 'check_class8', true)

    end
end


function onStepHit()
    if dummyAttack and curStep % 32 == 0 then
        triggerEvent('basicHit')
    end
end


function openMenu()
    runTimer('openState', .01)
end

function showTask(text, anim)
    playSubt(nil)
    setTextString('task', text)

    if anim then
        callOnLuas('flashObj', {'task'})
    end

    scaleObject('task', 1.1, 1.1, false)
    startTween('task', 'task.scale', {x = 1, y = 1}, .5, {ease = 'elasticOut'})

    screenCenter('task', 'x')
end


function closeClass()
    dummyAttack = false

    setVar('no_basic', false); setVar('no_sec', false); setVar('no_special', false)
    setVar('no_switch', false)
    setVar('fighterBar', 0);
    callOnLuas('onSpecialAnim')
    --
    showTask('', false)
    stopSound('tutor')
    curClass = nil
    state = nil

    for t = 1, 4 do
        for i = 1, #timers[vlang]['class'..t] do cancelTimer(t..'task_'..i) end
    end

    playSubt(nil); runTimer('subt', tsubt[vlang]['class'..curClass][1])


    playAnim('tface', 'idle', true)
    startTween('tbgblack', 'tbgblack.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
    startTween('tbg', 'tbg.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
    startTween('tyel', 'tyel.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
    startTween('tface', 'tface.scale', {x = 0, y = 0}, .5, {ease = 'backIn'})
end




function getKey(n)
    if getSave('mobile') then
        return lang[n]
    end

    if getSave('device') ~= 'gamepad' then
        return getSave('key_'..n)
    else
        return getSave('gmp_'..n)
    end
end


counter.notes = 0
function goodNoteHit(id, dir, type, long)
    if curClass == 1 then
        if state == 2 then
            if not long then
                counter.notes = counter.notes + 1
                showTask(lang['press_notes']..' ['..counter.notes..'/30]', false)
            end

            if counter.notes == 30 then
                setVar('no_switch', false)
                showTask(lang['press_switch']..' ['..getKey('switch')..']', true)
                state = 3
            end
        end
    end
end

--- TH2L FUNCTIONS

counter.switch = 0
function onSwitch()
    if curClass == 1 then
        if state == 1 then
            setVar('no_switch', true)
            showTask(lang['press_notes']..' ['..counter.notes..'/30]', true)
            state = 2

        elseif state == 3 then
            setVar('no_switch', true)
            setVar('no_basic', false)
            showTask(lang['press_basic']..' ['..getKey('basic')..']', true)
            state = 4
        end
    end
end

counter.basic = 0
function onBasicATK()
    counter.basic = counter.basic + 1

    if curClass == 1 then
        if state == 4 then
            showTask(lang['press_basic']..' ['..counter.basic..'/20]', false)

            if counter.basic == 20 then
                setVar('no_basic', true)
                showTask('', false)
                state = 5

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/1class-1', vol, 'tutor')
                runTimer('1task_2', timers[vlang]['class1'][2])
            end
            
        end

    elseif curClass == 3 then
        if state == 1 then
            if counter.basic == 2 then
                setVar('no_basic', true)
                showTask('', false)
                state = 2

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/3class-1', vol, 'tutor')
                runTimer('3task_2', timers[vlang]['class3'][2])
            end
        end


    elseif curClass == 7 then
        if state == 1 then
            showTask(lang['press_basic']..' ['..counter.basic..'/5]', false)

            if counter.basic == 5 then
                
                setVar('no_basic', true)
                showTask('', false)
                state = 2

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/7class-1', vol, 'tutor')
                runTimer('7task_2', timers[vlang]['class7'][2])
            end
        end




    elseif curClass == 8 then
        if state == 1 then
            showTask(lang['press_basic']..' ['..counter.basic..'/5]', false)

            if counter.basic == 5 then
                
                setVar('no_basic', true)
                showTask('', false)
                state = 2

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/8class-1', vol, 'tutor')
                runTimer('8task_2', timers[vlang]['class8'][2])
            end
        -----------------
        elseif state == 4 then

            if counter.meiball > 0 and counter.meibomb > 0 and counter.meimulti > 0 then
                
                setVar('no_basic', true)
                setVar('no_sec', true)
                setVar('no_special', true)
                showTask('', false)
                state = 5

                playSubt(curSubClass, curSub + 1)
                playSound('ambient/tutorial/'..vlang..'/8class-4', vol, 'tutor')
                runTimer('8task_5', timers[vlang]['class8'][5])
            end
        end

    
    end
end

counter.sec = 0
function onSecATK()
    counter.sec = counter.sec + 1

    if curClass == 3 then 
        if state == 3 and counter.sec == 2 then
            setVar('no_sec', true)
            showTask('', false)
            state = 4

            playSubt(curSubClass, curSub + 1)
            playSound('ambient/tutorial/'..vlang..'/3class-2', vol, 'tutor')
            runTimer('3task_3', timers[vlang]['class3'][3])
        end
    end
end

counter.cancel = 0
function onSpecialAnim()
end

counter.block = 0
counter.pblock = 0
counter.cancel = 0
function addToCounter(n)
    counter[n] = counter[n] + 1
end











function playSubt(t, v)
    if t ~= nil then

        curSub = v
        curSubClass = t

        setTextString('subtitle', subt[t..'subt'..v])
        runTimer('subt', tsubt[vlang]['class'..t][v+1])

        setProperty('subtitle.y', getProperty('tface.y') + (getProperty('tface.height')/2) - (getProperty('subtitle.height')/2 - 10))
        

        scaleObject('subtRec', getProperty('subtitle.width')+5, getProperty('subtitle.height')+5, true)
        setProperty('subtRec.x', getProperty('subtitle.x') - 5)
        setProperty('subtRec.y', getProperty('subtitle.y') - 3)


        startTween('tbgblack', 'tbgblack.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
        startTween('tbg', 'tbg.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
        startTween('tyel', 'tyel.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})
        startTween('tface', 'tface.scale', {x = 1, y = 1}, .5, {ease = 'expoOut'})

        playAnim('tface', 'talk', true)

    else
        cancelTimer('subt')
        scaleObject('subtRec', 0, 0, true)
        setTextString('subtitle', '')
        playAnim('tface', 'idle')
    end
end


--- custom funcs
tord = 0
function text(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag); setObjectCamera(tag, 'hud')
    setTextSize(tag, s); setTextFont(tag, 'righteous.ttf'); setProperty(tag..'.antialiasing', true)
    setTextBorder(tag, 3, '181821');

    setObjectOrder(tag, tord + 1)
    tord = getObjectOrder(tag)
end


-- saves
function setSave(s, n) setDataFromSave('TH2L', s, n) end
function getSave(s) return getDataFromSave('TH2L', s) end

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


