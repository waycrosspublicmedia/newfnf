gs = 0.667
isPaused = false
isClosing = false

sel = 0
opened = false
classid = 1

function onCreate()
    dialogTable = getSortedCSV('dialogs/manual.csv', getDataFromSave('TH2L', 'language'))
    addLuaScript('scripts/modules/manual-classes')
    setDataFromSave('TH2L', 'pre-options', 'practice')

    setDataFromSave('TH2L', 'check_class0', true)
end

function onSongStart()
    if not opened and loadedSongName == 'practice' then
        isPaused = true
        opened = true
        openCustomSubstate('manual', true)
    end
end

function onUpdatePost()
    if isPaused then return end

    condition = keyboardJustPressed('ESCAPE') or keyboardJustPressed('ENTER')

    if getDataFromSave('TH2L', 'mobile') then
        condition = mouseOverlaps('btn_pause') and mouseClicked()
    end

    if getDataFromSave('TH2L', 'device') == 'gamepad' then
        condition = anyGamepadJustPressed('START')
    end

	if condition then -- pause game
        callOnLuas('closeClass')
        runTimer('openState', .01)
	end
end




function onCustomSubstateCreate(name) -- CREATE

    sel = 0
    setVar('disableBasic', false)
    setVar('disableSec', false)
    setVar('disableSwitch', false)

    createInstance('bd', 'flixel.addons.display.FlxBackdrop', {nil, 0x01})
    loadGraphic('bd', 'game_interface/practice/bd'); addLuaSprite('bd')
    setObjectCamera('bd', 'other'); setProperty('bd.velocity.x', -50)
    setBlendMode('bd', 'difference') insertToCustomSubstate('bd')
    setProperty('bd.y', 180); setProperty('bd.alpha', 0)
    scaleObject('bd', 2, 2, false)
    objtags = {'bd'}

    doTweenAlpha('bd', 'bd', 0.6, 1, 'expoOut')


    makeSprite('book', 'book', 0, 0); screenCenter('book')
    setProperty('book.alpha', 0); setProperty('book.y', getProperty('book.y') + 100)

    doTweenAlpha('book', 'book', 1, 1, 'expoOut')
    doTweenY('booky', 'book', getProperty('book.y') - 100, 1, 'expoOut')

    --

    makeText('titl', dialogTable['lessons'], 430, 209, 117 + 100, 32); setTextColor('titl', '3D3D4C'); setProperty('titl.alpha', 0)
    makeText('titr', dialogTable['lesson0'], 430, 639, 117 + 100, 32); setTextColor('titr', '3D3D4C'); setProperty('titr.alpha', 0)

    makeText('desc', dialogTable['desc-lesson0'], 376, 665, 168 + 100, 24); setTextColor('desc', '3D3D4C'); setProperty('desc.alpha', 0)
    screenCenter('desc', 'y');
    setProperty('desc.y', getProperty('desc.y')+65)

    doTweenAlpha('atitl', 'titl', 1, 1, 'expoOut')
    doTweenY('titly', 'titl', getProperty('titl.y') - 100, 1, 'expoOut')

    doTweenAlpha('atitr', 'titr', 1, 1, 'expoOut')
    doTweenY('titry', 'titr', getProperty('titr.y') - 100, 1, 'expoOut')

    doTweenAlpha('adesc', 'desc', 1, 1, 'expoOut')
    doTweenY('descy', 'desc', getProperty('desc.y') - 100, 1, 'expoOut')

    --

    for i = 0, 11 do

        if i < 8 then
            setProperty('uless'..i..'.visible', true)

            makeSprite('less'..i, i, 233 + (100*(i%4)), 169 + 100 + (109*math.floor(i/4)))
            table.insert(objtags, 'less'..i)

            setProperty('less'..i..'.alpha', 0); doTweenAlpha('aless'..i, 'less'..i, 1, 1, 'expoOut')
            doTweenY('lessy'..i, 'less'..i, getProperty('less'..i..'.y') - 100, 1, 'expoOut')



            makeSprite('check'..i, 'check', 295 + (100*(i%4)), 229 + 100 + (109*math.floor(i/4)))
            doTweenY('check'..i, 'check'..i, getProperty('check'..i..'.y') - 100, 1, 'expoOut')
            table.insert(objtags, 'check'..i)
            setProperty('check'..i..'.visible', getDataFromSave('TH2L', 'check_class'..i+1))
        end

        makeSprite('uless'..i, 'lock', 237 + (100*(i%4)), 173 + 100 + (109*math.floor(i/4))); setProperty('uless'..i..'.alpha', 0)
        table.insert(objtags, 'uless'..i)

        doTweenAlpha('auless'..i, 'uless'..i, 1, 1, 'expoOut')
        doTweenY('ulessy'..i, 'uless'..i, getProperty('uless'..i..'.y') - 100, 1, 'expoOut')

        

        if i < 8 then
            setProperty('uless'..i..'.visible', not getDataFromSave('TH2L', 'check_class'..i))
        end
    end


    if getDataFromSave('TH2L', 'miku_unlock') then
        setProperty('uless6.visible', false)
    end

    if getDataFromSave('TH2L', 'mei_unlock') then
        setProperty('uless7.visible', false)
    end


    makeSprite('back', 'exit', 234, 511 + 100); setProperty('back.alpha', 0)
    makeSprite('butt1', 'but', 297, 502 + 100); setProperty('butt1.alpha', 0)
    makeSprite('butt2', 'but', 726, 502 + 100); setProperty('butt2.alpha', 0)
    makeSprite('opt', 'opt', 999, 511 + 100); setProperty('opt.alpha', 0)

    doTweenAlpha('back', 'back', 1, 1, 'expoOut'); doTweenY('backy', 'back', getProperty('back.y') - 100, 1, 'expoOut')
    doTweenAlpha('butt1', 'butt1', 1, 1, 'expoOut'); doTweenY('butt1y', 'butt1', getProperty('butt1.y') - 100, 1, 'expoOut')
    doTweenAlpha('butt2', 'butt2', 1, 1, 'expoOut'); doTweenY('butt2y', 'butt2', getProperty('butt2.y') - 100, 1, 'expoOut')
    doTweenAlpha('opt', 'opt', 1, 1, 'expoOut'); doTweenY('opty', 'opt', getProperty('opt.y') - 100, 1, 'expoOut')

    makeText('txt1', dialogTable['enter'], 187, 331, 514 + 100, 32); setTextColor('txt1', '626271'); setProperty('txt1.alpha', 0)
    makeText('txt2', dialogTable['practice'], 187, 760, 514 + 100, 32); setTextColor('txt2', '626271'); setProperty('txt2.alpha', 0)

    makeSprite('excRec', '', 760, 510); makeGraphic('excRec', 187, 40, '000000')
    makeText('exclusive', dialogTable['exclusive'], 187, 760, 510, 20); setTextBorder('exclusive', 4, '000000')
    setProperty('excRec.alpha', 0); setProperty('exclusive.alpha', 0)

    doTweenAlpha('atxt1', 'txt1', 1, 1, 'expoOut')
    doTweenY('txt1y', 'txt1', getProperty('txt1.y') - 100, 1, 'expoOut')

    doTweenAlpha('atxt2', 'txt2', 1, 1, 'expoOut')
    doTweenY('txt2y', 'txt2', getProperty('txt2.y') - 100, 1, 'expoOut')


    ----     ANIMACIONES
    makeSprite('cursor', 'cursor', 0, 0); table.insert(objtags, 'cursor')

    if getDataFromSave('TH2L', 'mobile') then
        setProperty('cursor.visible', false)
    end

    buttags = {'back', 'butt1', 'butt2', 'opt'}
    buttxt = {'', 'txt1', 'txt2'}
end




function onCustomSubstateUpdate(name, elapsed)
    if not isPaused then return end

    doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
    setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    setProperty('exclusive.x', 760+getRandomInt(-1,1))
    setProperty('exclusive.y', 510+getRandomInt(-1,1))

    if mouseClicked() then
        sel = 0; setProperty('cursor.alpha', 1)
    end



    ---

    if sel == 0 and (keyJustPressed('ui_up') or keyJustPressed('ui_right') or keyJustPressed('ui_down') or keyJustPressed('ui_left')) then
        sel = 1
    end

    if sel < 16 and keyJustPressed('ui_right') then
        sel = sel + 1
    end

    if sel > 0 and keyJustPressed('ui_left') then
        sel = sel - 1
    end

    if sel > 4 and keyJustPressed('ui_up') then
        sel = sel - 4
    end

    if keyJustPressed('ui_down') then
        if sel < 10 then
            sel = sel + 4
        elseif sel == 10 or sel == 11 or sel == 12 then
            sel = 14
        end
    end





    for i = 0, 11 do
        if mouseOverlaps('uless'..i) or sel == (i+1) then
            if getProperty('uless'..i..'.scale.x') < gs+0.03 then
                callMethod('uless'..i..'.scale.set', {gs+0.08,gs+0.08})
                startTween('suless'..i, 'uless'..i..'.scale', {x = gs+0.05, y = gs+0.05}, 0.6, {ease = 'elasticOut'})

                if luaSpriteExists('less'..i) then
                    callMethod('less'..i..'.scale.set', {gs+0.08,gs+0.08})
                    startTween('sless'..i, 'less'..i..'.scale', {x = gs+0.05, y = gs+0.05}, 0.6, {ease = 'elasticOut'})
                end

                playSound('ui/select3', getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(1,1.15))
            end

            if mouseClicked() or keyJustPressed('accept') then
                btnAction('less'..i)
            end
        else
            if getProperty('uless'..i..'.scale.x') > gs+0.03 then
                callMethod('uless'..i..'.scale.set', {gs-0.05,gs-0.05})
                startTween('suless'..i, 'uless'..i..'.scale', {x = gs, y = gs}, 0.6, {ease = 'elasticOut'})

                if luaSpriteExists('less'..i) then
                    callMethod('less'..i..'.scale.set', {gs-0.05,gs-0.05})
                    startTween('sless'..i, 'less'..i..'.scale', {x = gs, y = gs}, 0.6, {ease = 'elasticOut'})
                end
            end
        end
    end

    for i = 1, #buttags do
        if mouseOverlaps(buttags[i]) or sel == (i+12) then
            if getProperty(buttags[i]..'.scale.x') < gs+.02 then
                callMethod(buttags[i]..'.scale.set', {gs+.06,gs+.06})
                startTween('s'..buttags[i], buttags[i]..'.scale', {x = gs+.05, y = gs+.05}, 0.6, {ease = 'elasticOut'})

                if luaTextExists(buttxt[i]) then
                    callMethod(buttxt[i]..'.scale.set', {1+.06,1+.06})
                    startTween('s'..buttxt[i], buttxt[i]..'.scale', {x = 1+.05, y = 1+.05}, 0.6, {ease = 'elasticOut'})
                end
                --

                playSound('ui/select3', getDataFromSave('TH2L', 'sound'), 'scroll')
                setSoundPitch('scroll', getRandomFloat(1,1.15))
            end

            if mouseClicked() or keyJustPressed('accept') then
                btnAction(buttags[i])
            end
        else
            if getProperty(buttags[i]..'.scale.x') > gs+0.03 then
                callMethod(buttags[i]..'.scale.set', {gs-0.03,gs-0.03})
                startTween('s'..buttags[i], buttags[i]..'.scale', {x = gs, y = gs}, 0.6, {ease = 'elasticOut'})

                if luaTextExists(buttxt[i]) then
                    callMethod(buttxt[i]..'.scale.set', {1-0.03,1-0.03})
                    startTween('s'..buttxt[i], buttxt[i]..'.scale', {x = 1, y = 1}, 0.6, {ease = 'elasticOut'})
                end
            end
        end
    end
end

exclusive = ''
function btnAction(tag)
    if tag == 'back' then
        menuAnim('close');
        runTimer('removeObjs', 0.2)
        runTimer('exit', 0.3)

    elseif tag == 'butt1' then
        menuAnim('close');
        runTimer('removeObjs', 0.2)
        runTimer('continue', 0.3)

    elseif tag == 'butt2' then

        if getTextString('txt2') == dialogTable['readed'] then
            if not getSave('check_class'..classid) then
                setSave('check_class'..classid, true)
                setProperty('uless'..classid..'.visible', false)

                playSound('rankup', .5*getSave('sound'), 'rankup')
                playSound('parry', .2*getSave('sound'), 'parry')
                setSoundPitch('parry', getRandomFloat(1.15,1.2))

                --anim

                local g = 255
                local t = 'less'..classid

                setProperty(t..'.colorTransform.redOffset', g)
                setProperty(t..'.colorTransform.greenOffset', g)
                setProperty(t..'.colorTransform.blueOffset', g)
                startTween(t..'_flashObj', t..'.colorTransform', {redOffset = 0, greenOffset = 0, blueOffset = 0}, 1, {ease = 'expoOut'})
            else
                playSound('rankup', .2*getSave('sound'), 'rankup')
                setSoundPitch('rankup', getRandomFloat(1.4,1.45))
            end

        else
            if exclusive == '' or getDataFromSave('TH2L','fighter') == string.lower(exclusive) then
                menuAnim('close');
                runTimer('removeObjs', 0.2)
                runTimer('continue', 0.3)
                runTimer('class', 0.3)
            else
                playSound('ui/error', getDataFromSave('TH2L', 'sound'), 'error')

                setProperty('excRec.alpha', 1)
                setProperty('exclusive.alpha', 1)
                runTimer('errorDis', 1)

                setTextString('exclusive', dialogTable['exclusive']..' '..exclusive)
            end
        end

    elseif tag == 'opt' then
        menuAnim('close');
        runTimer('removeObjs', .2)
        runTimer('options', .3)
    end

    for i = 0, 11 do
        if tag == 'less'..i then
            if not getProperty('uless'..i..'.visible') then
                playSound('ui/accept', getDataFromSave('TH2L', 'sound'), 'accept')
                setTextString('titr', dialogTable['lesson'..i])
                setTextString('desc', dialogTable['desc-lesson'..i])

                screenCenter('desc', 'y');
                doTweenY('descy', 'desc', getProperty('desc.y') - 35, 1, 'expoOut')

                classid = i+1


                if i == 4 or i == 5 then
                    setTextString('txt2', dialogTable['readed'])
                else
                    setTextString('txt2', dialogTable['practice'])
                end

                if i == 2 then
                    exclusive = 'Seiko'
                elseif i == 6 then
                    exclusive = 'Miku'
                elseif i == 7 then
                    exclusive = 'Mei'
                else
                    exclusive = ''
                end


            else
                playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'locked')
            end
        end
    end
end



function onTimerCompleted(tag)
    if tag == 'errorDis' then
        setProperty('excRec.alpha', 0)
        setProperty('exclusive.alpha', 0)
    end
    if tag == 'class' then
        setSoundVolume(nil, .6*getSave('music'))
        callOnLuas('openClass', {classid})
    end

    if tag == 'continue' then
        setSoundVolume(nil, getSave('music'))
        closeCustomSubstate()
    end

    if tag == 'exit' then
        loadSong('main-menu')
    end

    if tag == 'options' then
        loadSong('options')
    end

    if tag == 'removeObjs' then
        for i = 1, #objtags do
            removeLuaSprite(objtags[i])
        end
    end

    if tag == 'openState' then
        callOnLuas('closeClass')

        isClosing = false; isPaused = true
        setSoundVolume('Ambient', 0)
        openCustomSubstate('manual', true)
        setSoundVolume('class', 0)
    end
end

-- saves
function setSave(s, n) setDataFromSave('TH2L', s, n) end
function getSave(s) return getDataFromSave('TH2L', s) end


--   CUSTOM FUNC

function menuAnim()
    if not isPaused then return end

    isPaused = false
    cancelTween('cursor'); cancelTween('bd')
    doTweenAlpha('bdc', 'bd', 0, 0.1, 'circIn')

    doTweenAlpha('book', 'book', 0, 0.1, 'circIn')
    doTweenY('booky', 'book', getProperty('book.y') - 100, 0.1, 'circIn')

    doTweenAlpha('atitl', 'titl', 0, 0.1, 'circIn')
    doTweenY('titly', 'titl', getProperty('titl.y') - 100, 0.1, 'circIn')

    doTweenAlpha('atitr', 'titr', 0, .1, 'circIn')
    doTweenY('titry', 'titr', getProperty('titr.y') - 100, .1, 'circIn')

    doTweenAlpha('adesc', 'desc', 0, .1, 'circIn')
    doTweenY('descy', 'desc', getProperty('desc.y') - 100, .1, 'circIn')

    --

    for i = 0, 11 do
        doTweenAlpha('auless'..i, 'uless'..i, 0, .1, 'circIn')
        doTweenY('ulessy'..i, 'uless'..i, getProperty('uless'..i..'.y') - 100, .1, 'circIn')

        if i < 8 then
            doTweenAlpha('aless'..i, 'less'..i, 0, .1, 'circIn')
            doTweenY('lessy'..i, 'less'..i, getProperty('less'..i..'.y') - 100, .1, 'circIn')

            doTweenAlpha('acheck'..i, 'check'..i, 0, .1, 'circIn')
            doTweenY('ycheck'..i, 'check'..i, getProperty('check'..i..'.y') - 100, .1, 'circIn')
        end

    end

    doTweenAlpha('back', 'back', 0, .1, 'circIn'); doTweenY('backy', 'back', getProperty('back.y') - 100, .1, 'circIn')
    doTweenAlpha('butt1', 'butt1', 0, .1, 'circIn'); doTweenY('butt1y', 'butt1', getProperty('butt1.y') - 100, .1, 'circIn')
    doTweenAlpha('butt2', 'butt2', 0, .1, 'circIn'); doTweenY('butt2y', 'butt2', getProperty('butt2.y') - 100, .1, 'circIn')
    doTweenAlpha('opt', 'opt', 0, .1, 'circIn'); doTweenY('opty', 'opt', getProperty('opt.y') - 100, .1, 'circIn')

    doTweenAlpha('atxt1', 'txt1', 0, .1, 'circIn')
    doTweenY('txt1y', 'txt1', getProperty('txt1.y') - 100, .1, 'circIn')

    doTweenAlpha('atxt2', 'txt2', 0, .1, 'circIn')
    doTweenY('txt2y', 'txt2', getProperty('txt2.y') - 100, .1, 'circIn')
end













function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, 'game_interface/practice/'..dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs, false)
    updateHitbox(tag)
    setProperty(tag .. '.antialiasing', true)

    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    insertToCustomSubstate(tag)
    table.insert(objtags, tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other'); setTextSize(tag, s)
    setTextFont(tag, 'righteous.ttf'); setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)
    insertToCustomSubstate(tag)
    table.insert(objtags, tag)
end

function mouseOverlaps(obj)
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
        table.remove(rawTextFile, 1) --remove delimiter from the --table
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