function onSongStart()
    playMusic('external/creditsPlaceholder', getSave('music'), true)
end

function onCreate()
    lang = csv('credits', getSave('language'))
    ---

    rec('bg'); setProperty('bg.color', 0x00035A)
    sprite('bgLight', 'blue')
    tw('a', 'bgLight', 1, getRandomFloat(.5,3), 'sineInOut')

    for i = 1, 10 do
        local rscale = getRandomFloat(.5,1.2)
        sprite(i..'cfx', 'circle', getRandomFloat(-10, screenWidth-10), getRandomFloat(-10, screenHeight-10))
        setProperty(i..'cfx.alpha', getRandomFloat(.03,.15)); scaleObject(i..'cfx', rscale, rscale, false)
        setProperty(i..'cfx.velocity.y', - getRandomFloat(10,50))

        local rscale = getRandomFloat(.5,1.2)
        sprite(i..'ccfx', 'circle2', getRandomFloat(-10, screenWidth-10), getRandomFloat(-10, screenHeight-10))
        setProperty(i..'ccfx.alpha', getRandomFloat(.03,.15)); scaleObject(i..'ccfx', rscale, rscale, false)
        setProperty(i..'ccfx.velocity.y', - getRandomFloat(10,50))
    end

    credits()




    sprite('light', 'circle3'); setProperty('light.color', 0xFF8800); setBlendMode('light', 'add'); setProperty('light.alpha', .2)
    sprite('cursor', 'cursor'); setProperty('cursor.alpha', .9)

    txt('contributions', '', 350, 0, 0, 20); setTextAlignment('contributions', 'left')
    setTextBorder('contributions', 3, '3838AA')

    for i = 1, 5 do
        sprite(i..'light', 'light', getRandomFloat(-30, screenWidth)); setBlendMode(i..'light', 'add')
        tw('a', i..'light', getRandomFloat(0,1), .01, 'expoOut')
    end



    -- hud

    sprite('c0', 'corner', 15, 15, 'hud')
    sprite('c1', 'corner', screenWidth-145, 15, 'hud'); setProperty('c1.flipX', true)
    sprite('c2', 'corner', 15, screenHeight-145, 'hud'); setProperty('c2.flipY', true)
    sprite('c3', 'corner', screenWidth-145, screenHeight-145, 'hud'); setProperty('c3.flipY', true); setProperty('c3.flipX', true)

    runTimer('hudAnim', .01)


    sprite('logo', 'logo', 60, screenHeight-140, 'hud')
    txt('back', lang['back']..' >', 100, screenWidth-170, 610, 24, 'hud')

    txt('up', '>', 0, screenWidth-90, (screenHeight/2)-115, 70, 'hud'); setProperty('up.angle', -90)
    txt('down', '>', 0, screenWidth-75, (screenHeight/2)+45, 70, 'hud'); setProperty('down.angle', 90)
    txt('pause', '||', 0, screenWidth-85, (screenHeight/2)-30, 60, 'hud');

    txt('placeholder', lang['placeholder']..'\n"...And the rest was silence" - Grace OST', 0, 60, 60, 12, 'hud'); setTextAlignment('placeholder', 'left')
    setProperty('placeholder.alpha', .4)


    

    -- shader
    addLuaScript('scripts/shaders/heat')
    drown = true
end

---------------------------------------
function onTimerCompleted(t)
    if t == 'hudAnim' then
        local time = getRandomFloat(1,3)
        doTweenX('camHUDx', 'camHUD', getRandomFloat(-10,10), time, 'sineInOut')
        doTweenY('camHUDy', 'camHUD', getRandomFloat(-10,10), time, 'sineInOut')
        doTweenAngle('camHUDang', 'camHUD', getRandomFloat(-.1,.1), time, 'sineInOut')

        runTimer('hudAnim', time)
    end
end

function onTweenCompleted(t)
    if t == 'a/tw/bgLight' then
        tw('a', 'bgLight', getRandomFloat(2,.5), getRandomFloat(3,8), 'sineInOut')
    end

    for i = 1, 5 do
        if t == 'a/tw/'..i..'light' then
            local time = getRandomFloat(3,8)
            tw('a', i..'light', getRandomFloat(.4,0), time, 'sineInOut')
            tw('x', i..'light', math.min(math.max(getProperty(i..'light.x')+getRandomFloat(-60,60), 0), screenWidth), time, 'sineInOut')
            tw('x', i..'light.scale', getRandomFloat(0,2), time, 'sineInOut')
        end
    end
end

function onUpdate(delta)
    globalDelta = delta

    doTweenX('cursorX', 'cursor', getMouseX('other'), 30*delta, 'circOut')
    doTweenY('cursorY', 'cursor', getMouseY('other'), 30*delta, 'circOut')
    doTweenAngle('cursorAng', 'cursor', math.min(math.max((getMouseX('other') - getProperty('cursor.x')) * 1.4, -50), 50), 30*delta, 'expoOut')

    setProperty('contributions.x', getProperty('cursor.x')+60)
    setProperty('contributions.y', getProperty('cursor.y'))

    setProperty('light.x', getProperty('cursor.x')-22)
    setProperty('light.y', getProperty('cursor.y')-25)

    if (getMouseX('other') - getProperty('cursor.x')) < -3 then
        tw('x', 'cursor.scale', 1, .2, 'expoOut')
    elseif (getMouseX('other') - getProperty('cursor.x')) > 3 then
        tw('x', 'cursor.scale', -1, .2, 'expoOut')
    end

    for i = 1, 10 do
        if getProperty(i..'cfx.y') < -100 then
            local rscale = getRandomFloat(.5,1.2)
            setProperty(i..'cfx.alpha', .05); scaleObject(i..'cfx', rscale, rscale, false)
            setProperty(i..'cfx.velocity.y', - getRandomFloat(10,50))
            setProperty(i..'cfx.x', getRandomFloat(-10, screenWidth-10))
            setProperty(i..'cfx.y', screenHeight)
        end

        if getProperty(i..'ccfx.y') < -100 then
            local rscale = getRandomFloat(.5,1.2)
            setProperty(i..'ccfx.alpha', .05); scaleObject(i..'ccfx', rscale, rscale, false)
            setProperty(i..'ccfx.velocity.y', - getRandomFloat(10,50))
            setProperty(i..'ccfx.x', getRandomFloat(-10, screenWidth-10))
            setProperty(i..'ccfx.y', screenHeight)
        end
    end
end


function onUpdatePost()
    for i = 1, #c do
        if drown and getProperty('_message.y') > 40 then
            setProperty(c[i]..'.y', getProperty(c[i]..'.y')-(15*globalDelta))
        end

        cond = c[i] == '_main' or c[i] == '_coding' or c[i] == '_music' or c[i] == '_charting' or c[i] == '_va' or c[i] == '_specialthanks' or c[i] == '_inspirations' or c[i] == '_message' or c[i] == 'message'
        if overlaps(c[i]) and not cond then
            if getProperty(c[i]..'.alpha') == 1 then
                textOverlap(c[i], true)
                setTextString('contributions', lang[c[i]])
            end

            if mouseClicked() then
                link(c[i])
            end

            setProperty('contributions.alpha', 1)
            tw('a', 'contributions', 0, .1, 'expoIn')

        else
            if getProperty(c[i]..'.alpha') == .99 then textOverlap(c[i], false) end
        end
    end


    -------------- overlaping
    if overlaps('back') then
        if getProperty('back.alpha') == 1 then textOverlap('back', true) end

        if mouseClicked() then
            loadSong('options')
        end


    else
        if getProperty('back.alpha') == .99 then textOverlap('back', false) end
    end

    if overlaps('up') then
        if getProperty('up.alpha') == 1 then textOverlap('up', true) end

        if mousePressed() and getProperty('_title.y') < 60 then
            for i = 1, #c do setProperty(c[i]..'.y', getProperty(c[i]..'.y')+(240*globalDelta)) end
        end


    else
        if getProperty('up.alpha') == .99 then textOverlap('up', false) end
    end


    if overlaps('down') then
        if getProperty('down.alpha') == 1 then textOverlap('down', true) end

        if mousePressed() and getProperty('_message.y') > 40 then
            for i = 1, #c do setProperty(c[i]..'.y', getProperty(c[i]..'.y')-(240*globalDelta)) end
        end


    else
        if getProperty('down.alpha') == .99 then textOverlap('down', false) end
    end


    if overlaps('pause') then
        if getProperty('pause.alpha') == 1 then textOverlap('pause', true) end

        if mouseClicked() then
            drown = not drown
        end


    else
        if getProperty('pause.alpha') == .99 then textOverlap('pause', false) end
    end




end
---------------------------------------
function link(member)
    if l[member] == nil then return end
    openURL(l[member])
end

function textOverlap(t, v)
    if v then
        setProperty(t..'.alpha', .99)
        setBlendMode(t, 'add')
        setTextColor(t, '000000')
        setTextBorder(t, 3)
    else
        setProperty(t..'.alpha', 1)
        setBlendMode(t, 'normal')
        setTextColor(t, 'FFFFFF')
        setTextBorder(t, 0)
    end
end
---------------------------------------
order = 0
function sprite(t, d, x, y, cam)
    makeLuaSprite(t, 'game_interface/credits/'..d, x or 0, y or 0)
    addLuaSprite(t, true); setObjectCamera(t, cam or 'game')
    setProperty(t..'.antialiasing', false)

    order = getObjectOrder(t)
end

function rec(t, x, y, w, h)
    makeLuaSprite(t, nil, x or 0, y or 0)
    addLuaSprite(t)
    makeGraphic(t, w or 1280, h or 720)

    order = getObjectOrder(t)
end

function txt(t, str, w, x, y, s, cam)
    makeLuaText(t, str, w or 0, x or 0, y or 0); setTextSize(t, s)
    setObjectCamera(t, cam or 'game'); addLuaSprite(t)
    setTextBorder(t, 0); setTextFont(t, 'jap.ttf')
    setProperty(t..'.antialiasing', true)

    setObjectOrder(t, order+1)
    order = getObjectOrder(t)
end

function tw(t, obj, v, s, ease)
    if t == 'a' then
        doTweenAlpha(t..'/tw/'..obj, obj, v, s, ease or 'circOut')
    elseif t == 'x' then
        doTweenX(t..'/tw/'..obj, obj, v, s, ease or 'circOut')
    end
end

--------------------------------

function credits()
    c = {
        '_title',
        --
        '_main',
        'kazumi',
        'alwk',
        'MrChaos',
        'wakku',
        --
        '_coding',
        'MaysLastPlay',
        'BonzerDev',
        'PurSnake',
        --
        '_music',
        'Rareblin',
        'eden_essence',
        'Maiandraw',
        'MatFunked',
        'Demonstep',
        'raindow05',
        'Sodalite1',
        'DavidContr',
        'IsmaCore',
        --
        '_charting',
        'MrWNS',
        'TelmexCedric',
        'Byrox',
        'Zakki',
        --
        '_va',
        'MrKanxz',
        'Pipocla',
        'Sketchy',
        --
        '_specialthanks',
        'Community',
        'Cris',
        'Wolkross',
        'Toazt',
        'Yokutzen',
        'Mr Paketik',
        'Lynnsei',
        'Psych Engine Team',
        "Funkin' Crew",
        --
        '_inspirations',
        'ULTRAKILL',
        'Grace',
        'Jujutsu Kaisen',
        'Zenless Zone Zero',
        --
        '_message',
        'message'
    }

    l = {
        ['kazumi'] = 'https://discord.gg/VGBb9v2dqS',
        ['alwk'] = 'https://x.com/alwkzzz',
        ['MrChaos'] = 'https://github.com/mrchaoss1',
        ['wakku'] = 'https://x.com/wakku_wav',
        --
        ['MaysLastPlay'] = 'https://www.youtube.com/channel/UCx0LxtFR8ROd9sFAq-UxDfw',
        ['BonzerDev'] = 'https://www.youtube.com/@modsbonzer',
        ['PurSnake'] = 'https://www.youtube.com/channel/UCEBm_UoFoGrXtWHoqGpK0BA',
        --
        ['Rareblin'] = 'https://www.youtube.com/channel/UCnTN-0q7Wv1zqvBXQ_g4gZA',
        ['eden_essence'] = 'https://www.youtube.com/@eden_essence',
        ['Maiandraw'] = 'https://www.youtube.com/@Maiandraw',
        ['MatFunked'] = 'https://x.com/MatFunked',
        ['Demonstep'] = 'https://x.com/Demonstep_10',
        ['raindow05'] = 'https://x.com/Raindow_05',
        ['Sodalite1'] = 'https://x.com/Sodalite_1',
        ['DavidContr'] = 'https://x.com/DavidContR3',
        ['IsmaCore'] = 'https://x.com/Call_Me_Isma',
        --
        ['MrWNS'] = 'https://x.com/MrWNS155',
        ['TelmexCedric'] = 'https://x.com/TelmexCedric',
        ['Byrox'] = 'https://x.com/Byrox1648',
        ['Zakki'] = 'https://x.com/tz4kdood',
        --
        ['MrKanxz'] = 'https://www.youtube.com/channel/UCCKp5TNnU8YlBfgJEe57Kpg',
        ['Pipocla'] = 'https://x.com/pochoclos184',
        ['Sketchy'] = 'https://x.com/sketchy_umm',
        --
        ['Community'] = 'https://discord.gg/VGBb9v2dqS',
        ['Cris'] = 'https://www.tiktok.com/@criselcris09?_r=1&_t=ZS-95DKi3e01iy',
        ['Wolkross'] = 'https://media.discordapp.net/attachments/922978871916261509/1491227586372702329/em.png?ex=69d6ed6a&is=69d59bea&hm=f8d10b2ba14c2b1743dda190a779e76da880344c48caeb115c45e384bd9fb1a2&=&format=webp&quality=lossless',
        ['Toazt'] = 'https://x.com/dailymeidoodles',
        ['Yokutzen'] = 'https://x.com/YokuTzen_',
        ['Mr Paketik'] = 'https://x.com/MisterPaketik',
        ['Lynnsei'] = 'https://x.com/exlynnsei',
        ['Psych Engine Team'] = 'https://discord.gg/2ka77eMXDv',
        ["Funkin' Crew"] = 'https://x.com/FNF_Developers',
        ['ULTRAKILL'] = 'https://store.steampowered.com/app/1229490/ULTRAKILL/',
        ['Grace'] = 'https://www.roblox.com/games/138837502355157/Grace',
        ['Jujutsu Kaisen'] = 'https://www.netflix.com/title/81278456',
        ['Zenless Zone Zero'] = 'https://zenless.hoyoverse.com/'

    }


    posy = 100

    for i = 1, #c do
        txt(c[i], c[i], 0, 0, posy, 32);

        if c[i] == '_title' then
            setTextString(c[i], lang[c[i]])
            setTextSize(c[i], 48)
        end

        if c[i] == '_main' or c[i] == '_coding' or c[i] == '_music' or c[i] == '_charting' or c[i] == '_va' or c[i] == '_specialthanks' or c[i] == '_inspirations' or c[i] == '_message' then
            setTextString(c[i], '--- [ '..lang[c[i]]..' ] ---')
            setTextSize(c[i], 26); setTextColor(c[i], '8BD7FF')
        end

        if c[i] == '_message' then
            setProperty('_message.y', getProperty('_message.y')+90)
        end

        if c[i] == 'message' then
            setTextSize(c[i], 24)
            setTextWidth(c[i], 850)
            setTextString(c[i], lang[c[i]])
        end


        screenCenter(c[i], 'x')
        posy = getProperty(c[i]..'.y') + getProperty(c[i]..'.height')
    end


end

--------------------------------

function overlaps(obj)

    mX = getProperty('cursor.x')
    mY = getProperty('cursor.y')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end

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