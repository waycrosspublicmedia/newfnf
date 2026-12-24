gs = 0.667
canSpace = false
started = false

menu = 0

local languages = {}
local langselected = 1
local langsLength = -1 --Fuck lua

function onCreate()
    languages = getLangList('dialogs/flash.csv', 'IT')
    langsLength = #languages
    dialogTable = getSortedCSV('dialogs/flash.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'bold.ttf'

    for num, val in pairs(languages) do
        if getDataFromSave('TH2L', 'language') == val then
            langselected = num
            break
        end
    end

    rec('_', 0, 0, screenWidth, screenHeight)

    ----     TEXTS

    makeTxt('tit', dialogTable['warn'], 506, 36, 387, 142 - 30); setTextFont('tit', 'onest.ttf');

    makeTxt('desc', dialogTable['desc'], 790, 24, 0, 211 - 30); setTextFont('desc', dialogFont); screenCenter('desc', 'x')
    makeTxt('mod', dialogTable['mod'], 790, 24, 0, 359 - 30); setTextFont('mod', dialogFont); screenCenter('mod', 'x')

    makeSprite('langrec', 'game_interface/flash/rec', 523, 540 - 30)
    makeSprite('<', 'game_interface/flash/arrow', 542, 552 - 30)
    makeSprite('>', 'game_interface/flash/arrow', 730, 552 - 30); setProperty('>.flipX', true)

    makeLuaSprite('left', '', 523, 540); setObjectCamera('left', 'other')
    makeGraphic('left', 234/2, 38)

    makeLuaSprite('right', '', 523+(234/2), 540); setObjectCamera('right', 'other')
    makeGraphic('right', 234/2, 38)

    makeTxt('key', dialogTable['key'], 1280, 24, 0, 484 - 20); setProperty('key.alpha', 0)

    if getDataFromSave('TH2L', 'mobile') == true then
        setTextString('key', dialogTable['touch'])
    end

    makeTxt('lang', dialogTable['lang'], 1280, 20, 0, 546 - 30); setTextColor('lang', '95A0B8')

    -- anims
    local names = {'tit', 'desc', 'mod', 'lang', 'langrec', '<', '>'}
    for i = 1,7 do
        doTweenY(names[i]..'y', names[i], getProperty(names[i]..'.y') + 30, 2, 'expoOut')
    end

    -- press key
    runTimer('canSpace', 3)

    first = getSave('firstTimeTutorial')

end

function onCreatePost()
    makeSprite('cursor', 'game_interface/cursor_f', -100, -100)

    if getDataFromSave('TH2L', 'mobile') then

        makeAnimatedLuaSprite('touchpress', 'press', -200, -200); addLuaSprite('touchpress', true)
        addAnimationByPrefix('touchpress', 'anim', 'anim', 16, false); setObjectCamera('touchpress', 'other')
        scaleObject('touchpress', .75, .75, true); setBlendMode('touchpress', 'add')

        setProperty('cursor.visible', false)
    end
end

function onTimerCompleted(tag)
    if tag == 'canSpace' then
        canSpace = true
        doTweenY('keyy', 'key', getProperty('key.y') + 20, 0.4, 'elasticOut')
        doTweenAlpha('key2', 'key', 1, 0.5, 'expoOut')
    end

    if tag == 'enter' then loadSong('main-menu') end
end


function changeLang(num)
    langselected = langselected + num

    if langselected > langsLength then langselected = 1 end
    if langselected < 1 then langselected = langsLength end


    setProperty('lang.x', getProperty('lang.x') + (10 * num))
    doTweenX('langx', 'lang', 0, .3, 'expoOut')

    setProperty('lang.alpha', .4)
    doTweenAlpha('langa', 'lang', 1, .3, 'expoOut')

    setDataFromSave('TH2L', 'language', languages[langselected])
    setDataFromSave('TH2L', 'voices-lang', languages[langselected])
    dialogTable = getSortedCSV('dialogs/flash.csv', getDataFromSave('TH2L', 'language'))

    setTextString('tit', dialogTable['warn'])
    setTextString('desc', dialogTable['desc'])
    setTextString('mod', dialogTable['mod'])
    setTextString('key', dialogTable['key'])
    setTextString('lang', dialogTable['lang'])

    if getDataFromSave('TH2L', 'mobile') == true then
        setTextString('key', dialogTable['touch'])
    end

    local names = {'tit', 'desc', 'mod', 'lang', 'langrec', '<', '>'}
    local yp = {142, 211, 359, 546, 540, 552, 552}
    for i = 1,7 do
        setProperty(names[i]..'.y', yp[i] - 4)
        doTweenY(names[i]..'y', names[i], yp[i], .3, 'expoOut')
    end

    scaleObject('langrec', gs - .02, gs - .02, false)
    setProperty('langrec.alpha', .7)
    doTweenAlpha('langreca', 'langrec', 1, .3, 'expoOut')
end





function onTweenCompleted(tag)
    if tag == 'key' then doTweenAlpha('key2', 'key', 1, 0.5, 'expoOut') end
    if tag == 'key2' then doTweenAlpha('key', 'key', 0.5, 0.5, 'expoIn') end
end


function onUpdate(elapsed)
    keyName = callMethodFromClass('backend.InputFormatter', 'getKeyName', {callMethodFromClass('flixel.FlxG', 'keys.firstJustPressed', {''})})

    -- cursor
    if not getSave('mobile') then
        setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

    else

        if mouseClicked() then
            setProperty('touchpress.x', getMouseX('other')-42); setProperty('touchpress.y', getMouseY('other')-27)
            playAnim('touchpress', 'anim', true)
        end
    end

    if not started then

        -- enter
        if not mouseOverlaps('langrec') and mouseClicked() and canSpace then enter() end

        if keyJustPressed('accept') and canSpace then
            enter()
        end

    

    -- lang

        if mouseOverlaps('langrec') then
            callMethod('langrec.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            setTextColor('lang', '000000'); setProperty('<.color', 0x000000); setProperty('>.color', 0x000000)

            if mousePressed() then startTween('slangrec', 'langrec.scale', {x = gs - 0.02, y = gs - 0.02}, 0.2, {ease = 'expoOut'}) end

            if mouseReleased() then
                startTween('slangrec', 'langrec.scale', {x = gs, y = gs}, 0.3, {ease = 'elasticOut'})

                if mouseOverlaps('left') then
                    changeLang(-1)
                elseif mouseOverlaps('right') then
                    changeLang(1)
                end
            end
        else
            if getProperty('<.color') == 0x000000 then
                callMethod('langrec.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                setTextColor('lang', '95A0B8'); setProperty('<.color', 0xFFFFFF); setProperty('>.color', 0xFFFFFF)
            end

            if getProperty('langrec.scale.x') < gs then
                startTween('slangrec', 'langrec.scale', {x = gs, y = gs}, 0.3, {ease = 'elasticOut'})
            end
            
        end

        -- keyboard & gamepad
        if keyJustPressed('ui_left') then
            changeLang(-1)
        end

        if keyJustPressed('ui_right') then
            changeLang(1)
        end
    end

    if menu == 1 then
        for i = 1, 2 do
            if mouseOverlaps('bt'..i) then
                callMethod('bt'..i..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                setProperty('btt'..i..'.color', 0x000000)

                if mousePressed() then startTween('sbt'..i, 'bt'..i..'.scale', {x = gs - .02, y = gs - .02}, .2, {ease = 'expoOut'}) end

                if mouseReleased() then
                    startTween('sbt'..i, 'bt'..i..'.scale', {x = gs, y = gs}, .3, {ease = 'elasticOut'})

                    if i == 1 then
                        setDataFromSave('TH2L', 'keys', 1)
                        loadSong('practice')
                    else
                        loadSong('main-menu')
                    end

                    setSave('firstTimeTutorial', true)
                end
            else
                if getProperty('btt'..i..'.color') == 0x000000 then
                    callMethod('bt'..i..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                    setProperty('btt'..i..'.color', 0x95A0B8)
                end

                if getProperty('bt'..i..'.scale.x') < gs then
                    startTween('sbt'..i, 'bt'..i..'.scale', {x = gs, y = gs}, .3, {ease = 'elasticOut'})
                end
                
            end
        end
    end
end


function popup()
    menu = 1
    playSound('card', .5*getSave('sound'))

    makeLuaSprite('pdark');
    setObjectCamera('pdark', 'other');
    makeGraphic('pdark', screenWidth, screenHeight, '000000')
    addLuaSprite('pdark')

    setProperty('pdark.alpha', 0); doTweenAlpha('pdark', 'pdark', .5, .5, 'circOut')

    
    -- thing
    makeSprite('popup', 'game_interface/flash/pop-up', 0, 0); screenCenter('popup')
    setProperty('popup.alpha', 0); doTweenAlpha('pa', 'popup', 1, .5, 'circOut')

    -- texts
    makeTxt('tuto', dialogTable['tutorial'], 385, 40, 299, 214); setTextFont('tuto', 'onest.ttf')
    makeTxt('tutodesc', dialogTable['tutodesc'], 385, 24, 299, 280)

    -- buttoms
    makeSprite('bt1', 'game_interface/flash/rec', 374, 412)
    makeTxt('btt1', dialogTable['yes'], 198, 20, 392, 418); setProperty('btt1.color', 0x95A0B8)

    makeSprite('bt2', 'game_interface/flash/rec', 374, 461);
    makeTxt('btt2', dialogTable['no'], 198, 20, 392, 467); setProperty('btt2.color', 0x95A0B8)

    makeSprite('key', 'game_interface/flash/keys', 570, 411)

    local l = {'popup', 'tuto', 'tutodesc', 'bt1', 'btt1', 'bt2', 'btt2', 'key'}
    for i = 1, #l do
        setProperty(l[i]..'.y', getProperty(l[i]..'.y')+100); doTweenY(l[i]..'y', l[i], getProperty(l[i]..'.y')-100, .5, 'elasticOut')
    end



    
end


txtorder = 0
function makeTxt(tag, text, width, size, x, y)
    makeLuaText(tag, text, width, x, y); addLuaText(tag); setProperty(tag .. '.antialiasing', true)
    setObjectCamera(tag, 'other'); setTextSize(tag, size); setTextBorder(tag, 0); setTextFont(tag, dialogFont)
    
    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs)
    setProperty(tag .. '.antialiasing', true)
    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    txtorder = getObjectOrder(tag)
end

function rec(t, x, y, w, h)
    local tag = tag or t -- web port: the parameter is t
    makeLuaSprite(tag, nil, x, y);
    setObjectCamera(tag, 'other')
    makeGraphic(tag, w, h, '000000')
    addLuaSprite(tag)

    txtorder = getObjectOrder(tag)
end


function enter()
    canSpace = false
    started = true
    makeTxt('key2', dialogTable['key'], 1280, 24, 0, 484); setTextFont('key2', dialogFont)
    startTween('key2s', 'key2.scale', {x = 1.2, y = 1.3}, 1, {ease = 'expoOut'})
    doTweenAlpha('key2a', 'key2', 0, 1, 'expoOut')

    if not first then
        popup()
    else
        runTimer('enter', .5)
    end
end













function mouseOverlaps(obj)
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

function getLangList(path, excludeLanguages)
    local exclude = stringSplit(excludeLanguages, ',') or {''}
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')

    local headers = {}
    local delimiter = ';' --Default delimiter

    if strContains(rawTextFile[1], 'sep=') then
        delimiter = stringTrim( stringSplit(rawTextFile[1], 'sep=')[2] )  
        table.remove(rawTextFile, 1) --remove delimiter from the table
    end

    headers = stringSplit(rawTextFile[1], delimiter)
    table.remove(headers, 1) --Deleting ID row
    for i = 1, #headers do 
        headers[i] = stringTrim(headers[i]) 
        for exc in getValues(exclude) do
            if headers[i] == stringTrim(exc) then
               table.remove(headers, i) 
            end
        end
    end

    return headers
end

function getSortedCSV(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')
    local t = {}
    local headers = {}
    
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

-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end
