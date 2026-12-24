function onEndSong() return Function_Stop end
function onPause() return Function_Stop end
function onGameOver() return Function_Stop end

gs = 0.667
txtorder = 0
menuid = 0

curact = 1
canint = true
inputsel = 0

sunvel = 20
enter = false

songCooldown = false

menuState = ''

songs = {
    act = {
        'erazor', 'darken', 'overshadow',
        'relevant', 'revamped', 're-train',
        '', '', ''
    },

    blood = {'pyroclastic', 'reprise', ''},
}

color = {
    act = {
        0xFFA46C, 0xFF4141, 0xB341FF,
        0x41C0FF, 0xFFB641, 0x945581,
        0xFFFFFF, 0xFFFFFF, 0xFFFFFF
    },
    blood = {0xEF5042, 0x41C0FF, 0xFFFFFF},
}

artists = {
    act = {
        bf = {'rareblin ft. eden_essence', 'maiandraw ft. thwl', 'maiandraw',
        'thwl', '???', 'maiandraw ft. thwl'},
        gf = {'math ft. alwk, demonstep', 'alwk ft. math', 'speedz',
        'sodalite1', '???', '???'},
    },

    blood = {
        bf = {'demonstep', '???', ''},
        gf = {'demonstep', '???', '???'},
    },
}

time = {
    act = {
        bf = {'02:25', '02:32', '02:41',
        '02:27', '99:99', '99:99'},
        gf = {'01:56', '02:07', '02:37',
        '03:02', '99:99', '99:99'},
    },

    blood = {
        bf = {'03:52', '00:00', ''},
        gf = {'03:52', '', ''}
    }
}

prices = {0, 1, 3, 4}; bloodprices = {4}
rankprice = {1, 3, 4, 4}; rankbloodprice = {4}

ranks = {'? ', 'C ', 'B ', 'A ', 'S ', 'SS ', 'SSS ', 'C+ ', 'O+ '}

popupType = ''

function onSongStart()
    playMusic('ost/main', 0.65 * getDataFromSave('TH2L', 'music'), true)
    playSound('OST/main-blood', 0, 'bloodMusic', true)
end

function onCreate()
    -- enter arena
    precacheSound('beam'); precacheSound('ui/solar_open'); precacheSound('chargedBreak'); precacheSound('sunDeath')

    precacheMusic('ost/main')
    setDataFromSave('TH2L', 'pre-options', nil)

    soundvol = getDataFromSave('TH2L', 'sound')

    dialogTable = getSortedCSV('dialogs/main.csv', getDataFromSave('TH2L', 'language'))
    dialogFont = 'onest.ttf'

    if getDataFromSave('TH2L', 'cheat-unlockall') then -- web port cheat (Reprise is not in this build)
        rankprice = {0, 0, 0, 0}; rankbloodprice = {0}; setDataFromSave('TH2L', 'unlock-reprise', nil)
    end
    if getDataFromSave('TH2L', 'cheat-infmoney') then -- web port cheat
        setDataFromSave('TH2L', 'discs', 19999); setDataFromSave('TH2L', 'coins', 199); setDataFromSave('TH2L', 'keys', 29)
    end
    local na = {'discs', 'coins', 'keys'}
    local am = {19999, 199, 29}
    for n = 1, 3 do
        if getDataFromSave('TH2L', na[n]) == nil then
            setDataFromSave('TH2L', na[n], 0)
        end


        setDataFromSave('TH2L', na[n], math.floor(getDataFromSave('TH2L', na[n])))
        if getDataFromSave('TH2L', na[n]) > am[n] then setDataFromSave('TH2L', na[n], am[n]) end
    end


    ----     BACKGROUND
    makeLuaSprite('_', ''); addLuaSprite('_')
    makeGraphic('_', 1280, 720, '181821')
    setObjectCamera('_', 'other')

    makeSprite('bgblood', 'game_interface/main/bgblood', 0, 0); screenCenter('bgblood')
    makeSprite('bg', 'game_interface/main/bg', 0, 0); screenCenter('bg')
    makeSprite('bgw', 'game_interface/main/bgw', 0, 0); screenCenter('bgw'); setBlendMode('bgw', 'add')

    doTweenAlpha('bgwa', 'bgw', 0, 2, 'quartOut')

    ----     TEXT

    createInstance('bgt_1', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('bgt_1', 'game_interface/main/txt0'); addLuaSprite('bgt_1')
    setProperty('bgt_1.y', 66 - 60); setObjectCamera('bgt_1', 'other'); setProperty('bgt_1.velocity.x', 50); setProperty('bgt_1.alpha', 0)
    scaleObject('bgt_1', gs, gs,false)

    createInstance('bgt_2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('bgt_2', 'game_interface/main/txt0'); addLuaSprite('bgt_2')
    setProperty('bgt_2.y', 595 + 60); setObjectCamera('bgt_2', 'other'); setProperty('bgt_2.velocity.x', -50); setProperty('bgt_2.alpha', 0)
    scaleObject('bgt_2', gs, gs,false)

    createInstance('bgt_3', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('bgt_3', 'game_interface/main/txt1'); addLuaSprite('bgt_3')
    setProperty('bgt_3.y', 210 - 60); setObjectCamera('bgt_3', 'other'); setProperty('bgt_3.velocity.x', 30); setProperty('bgt_3.alpha', 0)
    scaleObject('bgt_3', gs, gs,false)

    createInstance('bgt_4', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('bgt_4', 'game_interface/main/txt1'); addLuaSprite('bgt_4')
    setProperty('bgt_4.y', 480 + 60); setObjectCamera('bgt_4', 'other'); setProperty('bgt_4.velocity.x', -30); setProperty('bgt_4.alpha', 0)
    scaleObject('bgt_4', gs, gs,false)

    txtorder = txtorder + 4

    -- anims

    doTweenY('bgt_1y', 'bgt_1', 66, 2, 'circOut'); doTweenY('bgt_2y', 'bgt_2', 595, 2, 'circOut')
    doTweenY('bgt_3y', 'bgt_3', 210, 2, 'circOut'); doTweenY('bgt_4y', 'bgt_4', 480, 2, 'circOut')

    doTweenAlpha('bgt_1a', 'bgt_1', 0.3, 2); doTweenAlpha('bgt_2a', 'bgt_2', 0.3, 2)
    doTweenAlpha('bgt_3a', 'bgt_3', 0.3, 2); doTweenAlpha('bgt_4a', 'bgt_4', 0.3, 2)

    -- SUNS

    createInstance('sun1', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('sun1', 'main_suns'); addLuaSprite('sun1')
    setProperty('sun1.y', 125 - 60); setObjectCamera('sun1', 'other'); setProperty('sun1.velocity.x', 40); setProperty('sun1.alpha', 0)

    createInstance('sun2', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); loadGraphic('sun2', 'main_suns'); addLuaSprite('sun2')
    setProperty('sun2.y', 510 + 60); setObjectCamera('sun2', 'other'); setProperty('sun2.velocity.x', -40); setProperty('sun2.alpha', 0)

    -- anims

    doTweenY('sun1y', 'sun1', 125, 2, 'circOut'); doTweenY('sun2y', 'sun2', 510, 2, 'circOut')
    doTweenAlpha('sun1a', 'sun1', 0.3, 2); doTweenAlpha('sun2a', 'sun2', 0.3, 2)

    -- BARS

    makeLuaSprite('bga1', '', 0, 255 - 60); addLuaSprite('bga1'); setProperty('bga1.alpha', 0)
    setObjectCamera('bga1', 'other'); makeGraphic('bga1', 1281, 4)

    makeLuaSprite('bga2', '', 0, 265 - 60); addLuaSprite('bga2'); setProperty('bga2.alpha', 0)
    setObjectCamera('bga2', 'other'); makeGraphic('bga2', 1281, 4)

    makeLuaSprite('bga3', '', 0, 450 + 60); addLuaSprite('bga3'); setProperty('bga3.alpha', 0)
    setObjectCamera('bga3', 'other'); makeGraphic('bga3', 1281, 4)

    makeLuaSprite('bga4', '', 0, 460 + 60); addLuaSprite('bga4'); setProperty('bga4.alpha', 0)
    setObjectCamera('bga4', 'other'); makeGraphic('bga4', 1281, 4)

    --

    -- anims

    doTweenY('bga1y', 'bga1', 255, 2, 'circOut'); doTweenY('bga2y', 'bga2', 265, 2, 'circOut')
    doTweenY('bga3y', 'bga3', 450, 2, 'circOut'); doTweenY('bga4y', 'bga4', 460, 2, 'circOut')
    doTweenAlpha('bga1a', 'bga1', 0.3, 2); doTweenAlpha('bga2a', 'bga2', 0.3, 2)
    doTweenAlpha('bga3a', 'bga3', 0.3, 2); doTweenAlpha('bga4a', 'bga4', 0.3, 2)

    -- SUN

    solarPos = {}

    makeSprite('moon', 'game_interface/main/moon', 0, 1000)
    screenCenter('moon'); setBlendMode('moon', 'add') solarPos.moon = getProperty('moon.y')
    setProperty('moon.y', 1000)

    makeSprite('moonlight', 'game_interface/main/moonlight', 0, 1000)
    screenCenter('moonlight'); setBlendMode('moonlight', 'add') solarPos.moonlight = getProperty('moonlight.y')
    setProperty('moonlight.y', 1000)

    makeSprite('sun', 'game_interface/main/sun', 0, 0)
    screenCenter('sun'); setBlendMode('sun', 'add') solarPos.sun = getProperty('sun.y')

    -- anims

    setProperty('sun.alpha', 0); doTweenAlpha('suna', 'sun', 1, 2, 'circInOut')
    setProperty('sun.y', getProperty('sun.y') + 300); doTweenY('suny', 'sun', getProperty('sun.y') - 300, 3, 'circOut')

    -- 

    makeSprite('time', 'game_interface/main/hour', 25, 658)
    makeText('timet', '1234123', 106, 25, 662, 20); setTextFont('timet', 'righteous.ttf')

    ----     MEI

    makeSprite('mei_blood', 'thecutestmeiBlood', -900, -15); setProperty('mei_blood.antialiasing', false); scaleObject('mei_blood', 1, 1)

    doTweenX('mei_blood', 'mei_blood', -80, 3, 'expoOut')
    doTweenY('mei_blood_sy1', 'mei_blood.scale', 1.01, 3, 'sineInOut'); doTweenX('mei_blood_sx1', 'mei_blood.scale', 0.99, 2, 'sineInOut')

    makeAnimatedLuaSprite('mei_bloode', 'meieyesBlood', -900, -15); addLuaSprite('mei_bloode')
    addAnimationByPrefix('mei_bloode', 'idle', 'idle', 16, false); addAnimationByPrefix('mei_bloode', 'bad', 'bad', 12, false)
    setObjectCamera('mei_bloode', 'other'); setProperty('meie.antialiasing', false)

    doTweenX('mei_bloode', 'mei_bloode', -80, 3, 'expoOut'); doTweenY('mei_bloode_y1', 'mei_bloode', -15, 3, 'sineInOut')
    doTweenX('mei_bloode_sx1', 'mei_bloode.scale', 0.99, 2, 'sineInOut'); doTweenY('mei_bloode_sy1', 'mei_bloode.scale', 1.01, 3, 'sineInOut')


    setProperty('mei_blood.alpha', 0); setProperty('mei_bloode.alpha', 0)






    makeSprite('mei', 'thecutestmei', -900, -15); setProperty('mei.antialiasing', false); scaleObject('mei', 1, 1)

    doTweenX('mei', 'mei', -80, 3, 'expoOut')
    doTweenY('mei_sy1', 'mei.scale', 1.01, 3, 'sineInOut'); doTweenX('mei_sx1', 'mei.scale', 0.99, 2, 'sineInOut')

    makeAnimatedLuaSprite('meie', 'meieyes', -900, -15); addLuaSprite('meie')
    addAnimationByPrefix('meie', 'idle', 'idle', 16, false); addAnimationByPrefix('meie', 'bad', 'bad', 12, false)
    setObjectCamera('meie', 'other'); setProperty('meie.antialiasing', false)

    doTweenX('meie', 'meie', -80, 3, 'expoOut'); doTweenY('meie_y1', 'meie', -15, 3, 'sineInOut')
    doTweenX('meie_sx1', 'meie.scale', 0.99, 2, 'sineInOut'); doTweenY('meie_sy1', 'meie.scale', 1.01, 3, 'sineInOut')

    runTimer('meie', 0.1)

    ----    BUTTOMS

    makeSprite('back', 'game_interface/exit', 24, 22 - 60)
    makeSprite('iback', 'game_interface/back', 24, 22 - 60)

    makeSprite('help', 'game_interface/buttom', 77, 22 - 60)
    makeSprite('ihelp', 'game_interface/help', 77.3, 22 - 60)

    makeSprite('opt', 'game_interface/buttom', 130, 22 - 60)
    makeSprite('iopt', 'game_interface/main/iopt', 130, 22 - 60)

    makeSprite('ord', 'game_interface/main/sorder', 183, 22 - 60)
    makeSprite('iord', 'game_interface/main/iorder', 183, 22 - 60)

    -- anim

    local buttn = {'back', 'help', 'opt', 'ord'}
    for b = 1, #buttn do
        doTweenY(buttn[b], buttn[b], 22, 2, 'expoOut')
        doTweenY('i'..buttn[b], 'i'..buttn[b], 22.2, 2, 'expoOut')
    end

    ----    CURRENCY

    makeSprite('cd', 'game_interface/cds', 1084, 13 - 60)
    makeText('cdt', getDataFromSave('TH2L', 'discs'), 0, 1151, 29 - 60, 24)
    setTextFont('cdt', 'righteous.ttf')

    makeSprite('coin', 'game_interface/coins', 938, 13 - 60)
    makeText('coint', getDataFromSave('TH2L', 'coins'), 0, 1004, 29 - 60, 24)
    setTextFont('coint', 'righteous.ttf')

    makeSprite('key', 'game_interface/keys', 804, 13 - 60)
    makeText('keyt', getDataFromSave('TH2L', 'keys'), 0, 870, 29 - 60, 24)
    setTextFont('keyt', 'righteous.ttf')

    -- anim

    local currn = {'cd', 'coin', 'key'}
    for b = 1, #currn do
        doTweenY(currn[b], currn[b], 13, 2, 'expoOut')
        doTweenY(currn[b]..'t', currn[b]..'t', 29, 2, 'expoOut')
    end

    ----     MENUS

    -- arena last round
    makeText('a_pos', nil, 0, 550, 650, 1)

    makeText('a_lastRound', dialogTable['lastRound']..': '..(getSave('arenaLastRound') or '?'), 180, 550, 600, 24)
    setTextBorder('a_lastRound', 3, '000000'); setTextFont('a_lastRound', 'built.otf'); setProperty('a_lastRound.alpha', 1)

    if (getSave('arenaLastRound') or 0) > 18 then
        setProperty('a_lastRound.color', 0xFF0000)
    end

    if not getSave('work_unlock') then
        setProperty('a_lastRound.alpha', 0)
    end




    local menun = {'changers', 'shop', 'gacha', 'work', 'mod'} -- web port: Gameplay Changers first, Novel removed
    for m = 1, 5 do
        if m > 3 and not getDataFromSave('TH2L', menun[m]..'_unlock') then
            makeSprite('u'..menun[m], 'game_interface/main/slock', 154 + (196 * (m - 1)), 630 + 60)
            makeText('t'..menun[m], '???', 0, 222 + (196 * (m - 1)), 647 + 60, 24); setTextFont('t'..menun[m], 'righteous.ttf')
            setProperty('u'..menun[m]..'.alpha', 0.5); setProperty('t'..menun[m]..'.alpha', 0.5)

            doTweenY('yu'..menun[m], 'u'..menun[m], 630, 3, 'expoOut')
            doTweenY('yt'..menun[m], 't'..menun[m], 646, 3, 'expoOut')

            if m == 4 then
                setProperty('u'..menun[m]..'.alpha', .9); setProperty('t'..menun[m]..'.alpha', .9)
            end
        else
            makeSprite('b'..menun[m], 'game_interface/main/butl', 195 + (196 * (m - 1)), 641 + 60)
            makeSprite('s'..menun[m], 'game_interface/main/s'..menun[m], 154 + (196 * (m - 1)), 630 + 60)
            makeSprite('i'..menun[m], 'game_interface/main/i'..menun[m], 154 + (196 * (m - 1)), 630 + 60)
            makeText('t'..menun[m], dialogTable[menun[m]], 0, 222 + (196 * (m - 1)), 647 + 60, 24); setTextFont('t'..menun[m], 'righteous.ttf')

            doTweenY('yb'..menun[m], 'b'..menun[m], 641, 2, 'expoOut')
            doTweenY('ys'..menun[m], 's'..menun[m], 630, 2, 'expoOut')
            doTweenY('yi'..menun[m], 'i'..menun[m], 630, 2, 'expoOut')
            doTweenY('yt'..menun[m], 't'..menun[m], 647, 2, 'expoOut')
        end
    end

    if not getSave('gachaFull') and getSave('keys') > 0 then
        makeSprite('gachaRed', 'game_interface/main/warn', 510 + 196, 630)
        doTweenY('gachaRedy', 'gachaRed', 630, .1)
    end


    makeSprite('buym', 'game_interface/main/buym', 0, 581)
    makeText('buymt', '0', 19, 45, 590, 24)
    scaleObject('buym', 0,0,false); scaleObject('buymt', 0,0,false)

    makeSprite('kofi', 'game_interface/main/butkofi', 1191, 636 + 60)
    makeSprite('ikofi', 'game_interface/main/kofi', 1196, 644 + 60)

    doTweenY('ykofi', 'kofi', 636, 2, 'expoOut')
    doTweenY('yikofi', 'ikofi', 644, 2, 'expoOut')

    -- saves

    setDataFromSave('TH2L', 'unlock-erazor', true)

    setDataFromSave('TH2L', 'unlock-revamped', false)
    setDataFromSave('TH2L', 'unlock-re-train', false)

    ----     SONGS

    makeSprite('actn', 'game_interface/main/actn', 767 + 300, 123)
    makeText('act_', dialogTable['act']..curact, 0, 778 + 300, 127, 18); setTextFont('act_', 'nabla.ttf')
    makeText('act', dialogTable['act'..curact], 0, 870 + 300, 130, 20); setTextFont('act', 'righteous.ttf'); setTextBorder('act', 2.4, '181821')
    setProperty('act.letterSpacing', 2); setProperty('act_.letterSpacing', 2)

    doTweenX('actn', 'actn', 767, 2, 'expoOut')
    doTweenX('act_', 'act_', 778, 2, 'expoOut')
    doTweenX('act', 'act', 870, 2, 'expoOut')


    makeSprite('select', 'game_interface/main/songs', 763 + 300, 175)
    doTweenX('select', 'select', 763, 2, 'expoOut'); setProperty('select.visible', false)

    songp = {767, 795, 811, 811, 910, 861, 1063, 1130, 1130, 767, 720}
    songn = {'song', 'songcc', 'songts', 'songtt', 'songa', 'songq', 'songc', 'songrs', 'songr', 'songl', 'songfx'}

    for s = 1, 3 do
        -- songbg
        makeLuaSprite('songh'..s, '', 730, 179 + (130*(s-1))); addLuaSprite('songh'..s); makeGraphic('songh'..s, 460, 120, 'FFFFFF')
        setObjectCamera('songh'..s, 'other'); setProperty('songh'..s..'.visible', false)

        makeSprite('song'..s, 'game_interface/main/song', 767 + 300, 179 + (130*(s-1)))

        makeLuaSprite('songcc'..s, '', 795 + 300, 200 + (130*(s-1))); addLuaSprite('songcc'..s)
        makeGraphic('songcc'..s, 345, 49, 'FFFFFF'); setProperty('songcc'..s..'.color', color.act[s])
        setObjectCamera('songcc'..s, 'other'); setBlendMode('songcc'..s, 'add')
        setProperty('songcc'..s..'.visible', false)

        txtorder = txtorder + 1

        -- name
        makeText('songts'..s, string.upper(songs.act[s]), 0, 811 + 300, 210 + (130*(s-1)), 24); setTextFont('songts'..s, 'stalinist.ttf')
        setTextBorder('songts'..s, 2.5, '181821'); setProperty('songts'..s..'.letterSpacing', 2); setTextColor('songts'..s, '181821')
        setProperty('songts'..s..'.visible', false)

        makeText('songtt'..s, string.upper(songs.act[s]), 0, 811 + 300, 206 + (130*(s-1)), 24); setTextFont('songtt'..s, 'stalinist.ttf')
        setTextBorder('songtt'..s, 2.5, '181821'); setProperty('songtt'..s..'.letterSpacing', 2)

        -- info

        makeText('songa'..s, dialogTable['by']..' '..artists.act.bf[s], 0, 910 + 300, 252 + (130*(s-1)), 15); setTextFont('songa'..s, 'righteous.ttf')
        makeText('songq'..s, time.act.bf[s], 49, 861 + 300, 252.5 + (130*(s-1)), 15); setTextFont('songq'..s, 'righteous.ttf'); setTextColor('songq'..s, '000000')

        -- rank

        makeText('songrs'..s, '? ', 120, 1130 + 300, 195 + (130*(s-1)), 40); setTextBorder('songrs'..s, 6, 'FFFFFF'); setTextFont('songrs'..s, 'rapid.otf')
        makeText('songr'..s, '? ', 120, 1130 + 300, 195 + (130*(s-1)), 40); setTextBorder('songr'..s, 3, '181821'); setTextFont('songr'..s, 'rapid.otf')

        setProperty('songrs'..s..'.alpha', 0.5); setProperty('songr'..s..'.alpha', 0.5)
        doTweenX('songrs'..s, 'songrs'..s, 1130, 2, 'expoOut'); doTweenX('songr'..s, 'songr'..s, 1130, 2, 'expoOut')

        -- crush
        makeSprite('songc'..s, 'game_interface/main/crush', 1063 + 300, 176 + (130*(s-1)))

        makeSprite('songl'..s, 'game_interface/main/songl', 767 + 300, 179 + (130*(s-1)))

        makeSprite('songfx'..s, 'game_interface/main/songfx', 700 + 300, 179 + (130*(s-1))); setBlendMode('songfx'..s, 'add')
        setProperty('songfx'..s..'.alpha', 0)

        for p = 1, 9 do
            makeLuaSprite(s..'crshp'..p, '', getProperty('songc'..s..'.x') + getRandomInt(0,70), getProperty('songc'..s..'.y') + 7);
            makeGraphic(s..'crshp'..p, 10, 10, '323232'); setObjectCamera(s..'crshp'..p, 'other'); addLuaSprite(s..'crshp'..p)
            setProperty(s..'crshp'..p..'.alpha', 0.5); setBlendMode(s..'crshp'..p, 'add')

            local t = getRandomFloat(0.2,1)
            doTweenY(s..'crshpy'..p, s..'crshp'..p, getProperty(s..'crshp'..p..'.y') - 30, t)
            doTweenAngle(s..'crshpa'..p, s..'crshp'..p, 360, t)
            startTween(s..'crshp'..p, s..'crshp'..p..'.scale', {x = 0, y = 0}, t, {ease = 'expoIn'})

            doTweenX(s..'crshpx'..p, s..'crshp'..p, getProperty(s..'crshp'..p..'.x') - 300, 2, 'expoOut')
        end

        ----     anims
        for i = 1, #songn do
            doTweenX(songn[i]..s, songn[i]..s, songp[i], 2, 'expoOut')

            if i < #songn then
                setProperty(songn[i]..s..'.alpha', 0.5)
            end
        end
    end

    updateInfo(getDataFromSave('TH2L', 'singer'))

    makeSprite('songprice', 'game_interface/main/buys', 909 + 300, 466); setProperty('songprice.alpha', 0)

    makeText('songpricet', '', 0, (909 + 50) + 300, (466 + 13), 24)

    makeText('songpricers', '', 62, (909 + 60) + 300, (466 + 13), 20); setTextFont('songpricers','rapid.otf')
    setTextBorder('songpricers', 6, 'FFFFFF'); setTextBorderQuality('songpricers', 2.0)
    makeText('songpricer', '', 62, (909 + 60) + 300, (466 + 13), 20); setTextFont('songpricer','rapid.otf')
    setTextBorder('songpricer', 3, '181821')


    for a = 1, 2 do -- normal act
        local ypos = 309 + (39 * (a-1))
        local thirdunlock = getSave('unlock-'..(songs.act[ (a-1)*3 ] or 'erazor'))
        local thirdrankbf = getSave('1bf '..(songs.act[ (a-1)*3 ] or 'erazor')) or 0
        local thirdrankgf = getSave('1gf '..(songs.act[ (a-1)*3 ] or 'erazor')) or 0

        if a > 1 and (not thirdunlock) or (thirdrankbf + 1 < rankprice[(a*3)-2] and thirdrankgf + 1 < rankprice[(a*3)-2]) then -- IF ACT LOCKED

            makeSprite('actb'..a, 'game_interface/main/actl', 1232 + 100, ypos)

        else -- IF ACT UNLOCKED
            makeSprite('actb'..a, 'game_interface/main/acts', 1232 + 100, ypos)

            makeText('acti'..a, '0'..a, getProperty('actb'..a..'.width'), 1232 + 100, ypos+2, 20)
            setTextFont('acti'..a, 'righteous.ttf'); setTextColor('acti'..a, '181821')

            doTweenX('acti'..a, 'acti'..a, 1231.5, 2, 'expoOut')
        end

        doTweenX('actb'..a, 'actb'..a, 1232, 2, 'expoOut')
    end

    for a = 1, 1 do -- bloodmoon act
        local ypos = getProperty('actb2.y') + 39
        local thirdunlock = getSave('unlock-'..(songs.act[ a*3 ] or 'erazor'))
        local thirdrankbf = getSave('1bf '..(songs.act[ a*3 ] or 'erazor')) or 0
        local thirdrankgf = getSave('1gf '..(songs.act[ a*3 ] or 'erazor')) or 0

        if not thirdunlock or (thirdrankbf + 1 < rankbloodprice[1] and thirdrankbf + 1 < rankbloodprice[1]) then -- IF ACT LOCKED
            makeSprite('actblood'..a, 'game_interface/main/actbu', 1232 + 100, ypos)
            
        else -- IF ACT UNLOCKED
            makeSprite('actblood'..a, 'game_interface/main/actbs', 1232 + 100, ypos)

            makeText('actbloodi'..a, '0'..a, getProperty('actblood'..a..'.width'), 1232 + 100, ypos+2, 20)
            setTextFont('actbloodi'..a, 'righteous.ttf'); setTextBorder('actbloodi'..a, 2, '181821')

            doTweenX('actbloodi'..a, 'actbloodi'..a, 1231.5, 2, 'expoOut')
        end

        doTweenX('actblood'..a, 'actblood'..a, 1232, 2, 'expoOut')
    end


    -- CHARS
    makeAnimatedLuaSprite('singb', 'game_interface/main/charbg', 38 - 300, 549)
    for s = 1, 2 do addAnimationByPrefix('singb', 'bf', 'bf'); addAnimationByPrefix('singb', 'gf', 'gf') end
    addLuaSprite('singb'); setObjectCamera('singb', 'other'); scaleObject('singb', gs, gs)
    setProperty('singb.antialiasing', true)
    playAnim('singb', getDataFromSave('TH2L', 'singer'))

    makeAnimatedLuaSprite('sing', 'game_interface/main/icons', 30 - 300, 549 - 18)
    for s = 1, 2 do addAnimationByPrefix('sing', 'bf', 'bf'); addAnimationByPrefix('sing', 'gf', 'gf') end
    addLuaSprite('sing'); setObjectCamera('sing', 'other'); setProperty('sing.antialiasing', true); scaleObject('sing', 0.82, 0.82)
    playAnim('sing', getDataFromSave('TH2L', 'singer'))

    local ch = {'seiko', 'miku', 'mei'}
    makeAnimatedLuaSprite('fightb', 'game_interface/main/charbg', 38 - 300, 456)
    for f = 1, #ch do addAnimationByPrefix('fightb', ch[f], ch[f]) end
    addLuaSprite('fightb'); setObjectCamera('fightb', 'other'); scaleObject('fightb', gs, gs)
    setProperty('fightb.antialiasing', true)
    playAnim('fightb', getDataFromSave('TH2L', 'fighter'))

    makeAnimatedLuaSprite('fight', 'game_interface/main/icons', 30 - 300, 456 - 18)
    for f = 1, #ch do addAnimationByPrefix('fight', ch[f], ch[f]) end
    addLuaSprite('fight'); setObjectCamera('fight', 'other'); setProperty('sing.antialiasing', true); scaleObject('fight', 0.82, 0.82)
    playAnim('fight', getDataFromSave('TH2L', 'fighter'))

    txtorder = txtorder + 4

    makeSprite('sings', 'game_interface/main/chars', 30 - 300, 601)
    makeSprite('fights', 'game_interface/main/chars', 30 - 300, 508); setProperty('fights.visible', false)

    if not getDataFromSave('TH2L', 'gf_unlock') then
        setDataFromSave('TH2L', 'singer', 'bf')
        setProperty('sings.visible', false)
    end


    -- switch fighter
    index = 1
    fname = {'seiko', 'miku', 'mei'}
    curf = {'seiko'}

    for i = 2, #fname do
        if getDataFromSave('TH2L', fname[i]..'_unlock') then
            table.insert(curf, #curf + 1, fname[i])
        end
    end

    if #curf > 1 then
        setProperty('fights.visible', true)
    end

    -- anims
    doTweenX('singb', 'singb', 38, 2, 'expoOut'); doTweenX('fightb', 'fightb', 38, 2, 'expoOut')
    setProperty('singb.angle', -10); setProperty('fightb.angle', -10)
    doTweenX('sing', 'sing', 30, 2, 'expoOut'); doTweenX('fight', 'fight', 30, 2, 'expoOut')
    doTweenX('sings', 'sings', 30, 2, 'expoOut'); doTweenX('fights', 'fights', 30, 2, 'expoOut')





    -- POP-UP WINDOW

    orderCreate()

end



function orderCreate()

    -- backdrop
    createInstance('ord_bg', 'flixel.addons.display.FlxBackdrop', {nil, 0x11});
    setObjectCamera('ord_bg', 'other'); setProperty('ord_bg.alpha', 0)
    loadGraphic('ord_bg', 'backdrop4'); addLuaSprite('ord_bg'); setProperty('ord_bg.velocity.y', 30)

    makeSprite('ord_tit', 'game_interface/main/ord/title', 0, 0); screenCenter('ord_tit', 'x')
    setProperty('ord_tit.alpha', 0)

    makeText('ord_titx', string.upper(dialogTable['order']), 270, 501, 58-33, 24); setTextFont('ord_titx', 'stalinist.ttf')
    setProperty('ord_titx.alpha', 0)
    setProperty('ord_titx._defaultFormat.leading', -14)

    makeText('ord_desc', dialogTable['ord_desc'], 270, 0, 125-33, 14); setProperty('ord_desc.alpha', 0)
    screenCenter('ord_desc', 'x')

    -- buttoms
    makeSprite('ord_back', 'game_interface/exit', 432, 57 - 33); setProperty('ord_back.alpha', 0)
    makeSprite('ord_iback', 'game_interface/back', 432, 57 - 33); setProperty('ord_iback.alpha', 0)

    makeSprite('ord_rest', 'game_interface/buttom', 791, 57 - 33); setProperty('ord_rest.alpha', 0)
    makeSprite('ord_irest', 'game_interface/main/ord/restart', 791, 57 - 33); setProperty('ord_irest.alpha', 0)

    makeText('ord_rest_cds', '500 '..dialogTable['cds'], 0, 850, 67, 20); setProperty('ord_rest_cds.alpha', 0)
    setTextBorder('ord_rest_cds', 2.4, '181821')

    -- order config
    setDataFromSave('TH2L', 'curOrder', '')
    setDataFromSave('TH2L', 'orderID', nil)
    setDataFromSave('TH2L', 'orderKeys', 0)

    order = {
        allcommon = {'weak', 'speedup', 'switch', 'fragile', 'noheal', 'entity', 'blind'},
        common = {'weak', 'speedup', 'switch', 'fragile', 'noheal', 'entity', 'blind'},
        solo = {'sing', 'sing', 'fight', 'fight'},
        sing = {'bf', 'gf'},
    }

    orderkeys = {
        common = {0, 1, 0, 4, 1, 1, 2},
        solo = {3, 3, 3, 3},
        songs = {1, 1, 2, 2},
    }

    sololist = {
        ['sing'] = {1,2,3,4},
        ['fight'] = {1,2,3,4},
    }

    if getDataFromSave('TH2L', 'orderDate') ~= os.date("%d") then

        for i = 1, 4 do
            local rand_c = getRandomInt(1,#order.common) -- orden comun
            local rand_s = getRandomInt(1,4) -- cancion de la orden comun

            if i == 1 or i == 2 then
                srand_s = sololist['sing'][getRandomInt(1,#sololist['sing'])] -- cancion de la orden solo
                table.remove(sololist['sing'], srand_s)
            else
                srand_s = sololist['fight'][getRandomInt(1,#sololist['fight'])] -- cancion de la orden solo
                table.remove(sololist['fight'], srand_s)
            end
            

            local orderSong = songs.act[rand_s] -- cancion de la orden
            local cori = order.common[rand_c] 
            local soloSong = songs.act[srand_s] -- cancion de la orden
            local sri = {order.sing[getRandomInt(1,2)], order.sing[1]} -- id del cantante

            setDataFromSave('TH2L', 'commonOrder'..i, sri[1]..'-'..orderSong..'.'..cori)
            setDataFromSave('TH2L', 'soloOrder'..i, sri[2]..'-'..soloSong..'.'..order.solo[i])

            setDataFromSave('TH2L', 'commonKeys'..i, orderkeys.songs[rand_s]+orderkeys.common[rand_c])
            setDataFromSave('TH2L', 'soloKeys'..i, orderkeys.songs[srand_s]+orderkeys.solo[i])

            table.remove(order.common, rand_c)
            table.remove(orderkeys.common, rand_c)
        end

        setDataFromSave('TH2L', 'orderDate', os.date("%d"))
    end

    -- orders
    for i = 0, 3 do
        makeSprite('ord_lock'..i, 'game_interface/main/ord/lock', 0, 0); setProperty('ord_lock'..i..'.alpha', 0)
        setProperty('ord_lock'..i..'.x', 52 + (588*(i%2))); setProperty('ord_lock'..i..'.y', 157 + (213*math.floor(i/2)))

        makeSprite('ord_'..i, 'game_interface/main/ord/bg', 0, 0); setProperty('ord_'..i..'.alpha', 0)
        setProperty('ord_'..i..'.x', 52 + (588*(i%2))); setProperty('ord_'..i..'.y', 157 + (213*math.floor(i/2)))

        makeText('ord_name'..i, 'EXAMPLE', 239,0,0,16); setTextFont('ord_name'..i, 'stalinist.ttf')
        setProperty('ord_name'..i..'.x', 353 + (588*(i%2))); setProperty('ord_name'..i..'.y', 195 + (213*math.floor(i/2)))
        setProperty('ord_name'..i..'.alpha', 0)

        makeText('ord_desc'..i, 'Example Text', 213,0,0,16); setTextColor('ord_desc'..i, '181821')
        setProperty('ord_desc'..i..'.x', 366 + (588*(i%2))); setProperty('ord_desc'..i..'.y', 245 + (213*math.floor(i/2)))
        setProperty('ord_desc'..i..'.alpha', 0)

        -- song portraid
        for j = 1, 4 do
            local var1 = getDataFromSave('TH2L', 'commonOrder'..i+1)
            if var1:find(songs.act[j], 1, true) ~= nil then
                makeSprite('ord_p'..i, 'game_interface/main/ord/p_'..songs.act[j], 0, 0);
                setProperty('ord_p'..i..'.x', 80 + (588*(i%2))); setProperty('ord_p'..i..'.y', 157 + (213*math.floor(i/2)))
                setProperty('ord_p'..i..'.alpha', 0)
            end

            local var1 = getDataFromSave('TH2L', 'soloOrder'..i+1)
            if var1:find(songs.act[j], 1, true) ~= nil then
                makeSprite('ord_2p'..i, 'game_interface/main/ord/p_'..songs.act[j], 0, 0);
                setProperty('ord_2p'..i..'.x', 80 + (588*(i%2))); setProperty('ord_2p'..i..'.y', 157 + (213*math.floor(i/2)))
                setProperty('ord_2p'..i..'.alpha', 0)
            end
        end

        -- singer icon
        for j = 1, 2 do
            local var1 = getDataFromSave('TH2L', 'commonOrder'..i+1)
            if var1:find(order.sing[j], 1, true) ~= nil then
                makeSprite('ord_s'..i, 'game_interface/main/ord/'..order.sing[j], 0, 0);
                setProperty('ord_s'..i..'.x', 87 + (588*(i%2))); setProperty('ord_s'..i..'.y', 164 + (213*math.floor(i/2)))
                setProperty('ord_s'..i..'.alpha', 0)
            end

            local var1 = getDataFromSave('TH2L', 'soloOrder'..i+1)
            if var1:find(order.sing[j], 1, true) ~= nil then
                makeSprite('ord_2s'..i, 'game_interface/main/ord/'..order.sing[j], 0, 0);
                setProperty('ord_2s'..i..'.x', 87 + (588*(i%2))); setProperty('ord_2s'..i..'.y', 164 + (213*math.floor(i/2)))
                setProperty('ord_2s'..i..'.alpha', 0)
            end
        end

        makeText('ord_key'..i, '+'..getDataFromSave('TH2L', 'commonKeys'..i+1), 35,0,0,20); setTextBorder('ord_key'..i, 2.5, '8F56A5')
        setProperty('ord_key'..i..'.x', 287 + (588*(i%2))); setProperty('ord_key'..i..'.y', 298 + (213*math.floor(i/2)))
        setTextFont('ord_key'..i, 'nabla.ttf'); setTextAlignment('ord_key'..i, 'right')
        setProperty('ord_key'..i..'.alpha', 0)

        makeSprite('ord_but'..i, 'game_interface/main/ord/enter', 0, 0); setProperty('ord_but'..i..'.alpha', 1)
        setProperty('ord_but'..i..'.x', 98 + (588*(i%2))); setProperty('ord_but'..i..'.y', 281 + (213*math.floor(i/2)))
        setProperty('ord_but'..i..'.alpha', 0)

        makeText('ord_butt'..i, dialogTable['takeorder'], 166,0,0,20); setTextBorder('ord_butt'..i, 2.5, '8F56A5')
        setProperty('ord_butt'..i..'.x', 101 + (588*(i%2))); setProperty('ord_butt'..i..'.y', 288 + (213*math.floor(i/2)))
        setTextFont('ord_butt'..i, 'nabla.ttf')
        setProperty('ord_butt'..i..'.alpha', 0)
    end

    makeSprite('ord_mode', 'game_interface/main/ord/mode', 0, 584+33); setProperty('ord_mode.alpha', 0)
    screenCenter('ord_mode', 'x')

    makeText('ord_mode1', dialogTable['ordmod1'], 164, 472, 590+33, 16); setTextColor('ord_mode1', '181821')
    makeText('ord_mode2', dialogTable['ordmod2'], 164, 636, 590+33, 16)

    setProperty('ord_mode1.alpha', 0); setProperty('ord_mode2.alpha', 0)



    makeSprite('ord_seiko', 'game_interface/main/ord/seiko', 1110, 500+33); setProperty('ord_seiko.alpha', 0)
    scaleObject('ord_seiko', 1,1,false); setProperty('ord_seiko.antialiasing', false)

end



function onCreatePost()

    if getDataFromSave('TH2L', 'bfskin') == nil then
        setDataFromSave('TH2L', 'bfskin', '')
    end
    --

    setPropertyFromClass('backend.Difficulty', 'list', {'Normal'})

    --

    -- Web port: port credit (bottom right, under the cursor)
    makeLuaText('diesmosCredit', 'Ported by Diesmos Games - Build 63 - 2026-12-23 15:51', 400, 1280 - 410, 698)
    setTextSize('diesmosCredit', 16); setTextAlignment('diesmosCredit', 'right'); setTextFont('diesmosCredit', 'righteous.ttf')
    setTextBorder('diesmosCredit', 1.5, '000000'); setObjectCamera('diesmosCredit', 'other'); addLuaText('diesmosCredit')

    makeSprite('cursor', 'game_interface/cursor', 0, 0)


    if getDataFromSave('TH2L', 'mobile') then

        makeAnimatedLuaSprite('touchpress', 'press', -200, -200); addLuaSprite('touchpress', true)
        addAnimationByPrefix('touchpress', 'anim', 'anim', 16, false); setObjectCamera('touchpress', 'other')
        scaleObject('touchpress', .75, .75, true); setBlendMode('touchpress', 'add')

        setProperty('cursor.visible', false)
    end

    --

    makeLuaSprite('flash', ''); addLuaSprite('flash')
    makeGraphic('flash', 1280, 720, 'FFFFFF'); setBlendMode('flash', 'add')
    setObjectCamera('flash', 'other'); setProperty('flash.alpha', 0)


    if getDataFromSave('TH2L', 'openOrders') == true then
        setDataFromSave('TH2L', 'openOrders', nil)
        orderAnim(1)

        setProperty('flash.alpha', 1)
        doTweenAlpha('flash', 'flash', 0, 1, 'expoOut')

        playSound('ui/buy', getDataFromSave('TH2L', 'sound'), 'buy')
    end

    flushSaveData('TH2L')
end



function onTimerCompleted(tag)
    if tag == 'songCooldown' then songCooldown = false end

    if tag == 'enterArena' then
        loadSong('arena')
    end

    if tag == 'enterSong' then
        loadSong(fightName)
    end

    if tag == 'meie' then
        if not getDataFromSave('TH2L', 'defeat') then
            playAnim('meie', 'idle', true); playAnim('mei_bloode', 'idle', true)
        else playAnim('meie', 'bad', true) playAnim('mei_bloode', 'bad', true) end
        runTimer('meie', getRandomFloat(0.4, 9))
    end

    if tag == 'close' then
        if not getDataFromSave('TH2L', 'mobile') then
            if getPropertyFromClass('openfl.Lib', 'application.window.fullscreen') then
                setPropertyFromClass('openfl.Lib', 'application.window.fullscreen', false)
            end

            cameraFade('other', '000000', 0.1)

            local h = getPropertyFromClass('flixel.FlxG', 'stage.window.height')
            local w = getPropertyFromClass('flixel.FlxG', 'stage.window.width')
            --local winy = getPropertyFromClass('flixel.FlxG', 'stage.window.y')
            --local winx = getPropertyFromClass('flixel.FlxG', 'stage.window.x')

            --local monx = getPropertyFromClass("flixel.FlxG", "stage.window.displayMode.width")
            --local mony = getPropertyFromClass("flixel.FlxG", "stage.window.displayMode.height")

            makeLuaText('winsize', '', 0, w, h)

            doTweenX('winsizex', 'winsize', 1, 1, 'expoIn')
            doTweenY('winsizey', 'winsize', 1, 1, 'expoOut')
        else
            exitGame()
        end

    end
end





function onTweenCompleted(tag)
    if tag == 'winsizey' then
        exitGame()
    end

    if tag == 'gachaRedy' then
        if getProperty('gachaRed.y') == 630 then
            doTweenY('gachaRedy', 'gachaRed', 635, .2, 'circIn')
        else
            doTweenY('gachaRedy', 'gachaRed', 630, .2, 'circOut')
        end
    end

    if tag == 'mei_sx1' then
        doTweenX('mei_blood_blood_sx2', 'mei_blood.scale', 1, 2, 'sineInOut')
        doTweenY('mei_blood_sy', 'mei_blood.scale', 1, 3, 'sineInOut')
        doTweenY('mei_blood_y', 'mei_blood', -15, 3, 'sineInOut')

        doTweenX('mei_bloode_sx2', 'mei_bloode.scale', 1, 2, 'sineInOut')
        doTweenY('mei_bloode_sy', 'mei_bloode.scale', 1, 3, 'sineInOut')
        doTweenY('mei_bloode_y', 'mei_bloode', -15, 3, 'sineInOut')

        ---
        doTweenX('mei_sx2', 'mei.scale', 1, 2, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1, 3, 'sineInOut')
        doTweenY('mei_y', 'mei', -15, 3, 'sineInOut')

        doTweenX('meie_sx2', 'meie.scale', 1, 2, 'sineInOut')
        doTweenY('meie_sy', 'meie.scale', 1, 3, 'sineInOut')
        doTweenY('meie_y', 'meie', -15, 3, 'sineInOut')
    end

    if tag == 'mei_sx2' then
        doTweenX('mei_blood_sx1', 'mei_blood.scale', 0.99, 3, 'sineInOut')
        doTweenY('mei_blood_sy', 'mei_blood.scale', 1.01, 2, 'sineInOut')
        doTweenY('mei_blood_y', 'mei_blood', -18, 3, 'sineInOut')

        doTweenX('mei_bloode_sx1', 'mei_bloode.scale', 0.99, 3, 'sineInOut')
        doTweenY('mei_bloode_sy', 'mei_bloode.scale', 1.01, 2, 'sineInOut')
        doTweenY('mei_bloode_y', 'mei_bloode', -18, 3, 'sineInOut')

        ----
        doTweenX('mei_sx1', 'mei.scale', 0.99, 3, 'sineInOut')
        doTweenY('mei_sy', 'mei.scale', 1.01, 2, 'sineInOut')
        doTweenY('mei_y', 'mei', -18, 3, 'sineInOut')

        doTweenX('meie_sx1', 'meie.scale', 0.99, 3, 'sineInOut')
        doTweenY('meie_sy', 'meie.scale', 1.01, 2, 'sineInOut')
        doTweenY('meie_y', 'meie', -18, 3, 'sineInOut')
    end
end





arenaAnim = false
function onUpdate(elapsed)
    if not getDataFromSave('TH2L', 'mobile') then
        doTweenAngle('cursor', 'cursor', (getMouseX('other') - getProperty('cursor.x')) * 1.4, 0.5, 'expoOut')
        setProperty('cursor.x', getMouseX('other')); setProperty('cursor.y', getMouseY('other'))

        if mouseClicked() then
            inputsel = 0; setProperty('cursor.alpha', 1)
        end

    else

        if mouseClicked() then
            setProperty('touchpress.x', getMouseX('other')-42); setProperty('touchpress.y', getMouseY('other')-27)
            playAnim('touchpress', 'anim', true)
        end
    end

    -- BG DETAILS

    setProperty('sun1.angle', getProperty('sun1.angle') + (elapsed * sunvel))
    setProperty('sun2.angle', getProperty('sun2.angle') - (elapsed * sunvel))
    setProperty('sun.angle', getProperty('sun.angle') + (elapsed * sunvel))
    setProperty('sun.flipX', getRandomBool(50)); setProperty('sun.flipY', getRandomBool(50))

    setProperty('moonlight.angle', getProperty('moonlight.angle') + (elapsed * sunvel))


    setTextString('timet', string.upper(os.date("%H:%M")))


    -- CRUSH PARTICLES
    for s = 1, 3 do
        for p = 1, 9 do
            if getProperty(s..'crshp'..p..'.scale.x') == 0 and getProperty('songc'..s..'.visible') then
                local t = getRandomFloat(0.4,1.1)

                setProperty(s..'crshp'..p..'.alpha', 0)
                doTweenAlpha(s..'crshpaa'..p, s..'crshp'..p, 0.5, 0.3, 'expoOut')

                scaleObject(s..'crshp'..p, 1,1,false); setProperty(s..'crshp'..p..'.angle', -20)
                startTween(s..'crshp'..p, s..'crshp'..p..'.scale', {x = 0, y = 0}, t, {ease = 'expoIn'})

                setProperty(s..'crshp'..p..'.x', getProperty('songc'..s..'.x') + getRandomInt(0,70))
                doTweenAngle(s..'crshpa'..p, s..'crshp'..p, 360, t)

                setProperty(s..'crshp'..p..'.y', getProperty('songc'..s..'.y') + 19)
                doTweenY(s..'crshpy'..p, s..'crshp'..p, getProperty(s..'crshp'..p..'.y') - 35, t)
            end
        end
    end

    if enter then
        screenCenter('bg')
        setProperty('bg.x', getProperty('bg.x') + 0.8 * getRandomInt(-1,1,'0'))
        setProperty('bg.y', getProperty('bg.y') + 0.8 * getRandomInt(-1,1,'0'))
    end
end









function enterOrder(id)
    canint = false; enter = true; menuid = nil

    -- singer
    for j = 1, 2 do
        if not getProperty('ord_mode.flipX') then
            local var1 = getDataFromSave('TH2L', 'commonOrder'..id+1)

            if var1:find(order.sing[j], 1, true) ~= nil then
                fightName = order.sing[j]
                setDataFromSave('TH2L', 'singer', order.sing[j])
            end

        else
            local var1 = getDataFromSave('TH2L', 'soloOrder'..id+1) -- aplica el cantante de el encargo

            if var1:find(order.sing[j], 1, true) ~= nil then
                fightName = order.sing[j]
                setDataFromSave('TH2L', 'singer', order.sing[j])
            end
        end
    end

    -- song name
    for j = 1, 4 do
        if not getProperty('ord_mode.flipX') then
            local var1 = getDataFromSave('TH2L', 'commonOrder'..id+1)
            if var1:find(songs.act[j], 1, true) ~= nil then
                fightName = fightName..'-'..songs.act[j]
            end
        else
            local var1 = getDataFromSave('TH2L', 'soloOrder'..id+1) -- nombre de la cancion
            if var1:find(songs.act[j], 1, true) ~= nil then
                fightName = fightName..'-'..songs.act[j]
            end
        end
    end

    if not getProperty('ord_mode.flipX') then
        for j = 1, #order.common do
            local var1 = getDataFromSave('TH2L', 'commonOrder'..id+1)
            if var1:find(order.common[j], 1, true) ~= nil then
                setDataFromSave('TH2L', 'curOrder', order.common[j])
            end
        end

        setDataFromSave('TH2L', 'orderType', 'common')
        setDataFromSave('TH2L', 'orderKeys', getDataFromSave('TH2L', 'commonKeys'..id+1))

    else
        for j = 1, #order.solo do
            local var1 = getDataFromSave('TH2L', 'soloOrder'..id+1) -- pone la orden
            if var1:find(order.solo[j], 1, true) ~= nil then
                setDataFromSave('TH2L', 'curOrder', order.solo[j])
                setPropertyFromClass('backend.Difficulty', 'list', {order.solo[j]})
            end
        end

        setDataFromSave('TH2L', 'orderType', 'solo')
        setDataFromSave('TH2L', 'orderKeys', getDataFromSave('TH2L', 'soloKeys'..id+1))
    end

    setDataFromSave('TH2L', 'orderID', id)

    runTimer('enterSong', 1.1)

    playSound('ui/enter', soundvol * .9, 'enter')
    soundFadeOut(_, .9, 0)

    orderAnim(0)

    makeLuaSprite('byebye'); addLuaSprite('byebye', true); setObjectCamera('byebye', 'other')
    makeGraphic('byebye', 1280, 720, 'FFFFFF'); setBlendMode('byebye', 'darken')
    doTweenAlpha('byebye', 'byebye', 0.01, 1, 'expoIn')

    doTweenZoom('camOtherZ', 'camOther', 1.1, 1, 'expoIn')
end



function onUpdatePost()
    setSoundTime('bloodMusic', getSoundTime(_))

    if arenaAnim then
        screenCenter('sun')
        setProperty('sun.x', getProperty('sun.x')+getRandomFloat(-2,2))
        setProperty('sun.y', getProperty('sun.y')+getRandomFloat(-2,2))
    end

    if not canint then return end

    setProperty('a_lastRound.x', getProperty('a_pos.x') + getRandomInt(-1,1))
    setProperty('a_lastRound.y', getProperty('a_pos.y') + getRandomInt(-1,1))

    -- KEYBOARD/GAMEPAD SELECTION

    if keyJustPressed('ui_right') then
        if inputsel == 15 then -- web port: Changers -> Shop
            inputsel = 7
        elseif inputsel < 4 or (inputsel > 6 and inputsel < 9) then
            inputsel = inputsel + 1
        elseif inputsel == 4 or inputsel == 9 then
            inputsel = 10
        elseif inputsel > 8 and inputsel < 13 then
            inputsel = 13
        elseif inputsel == 5 or inputsel == 6 then
            inputsel = 7
        end
    end

    if keyJustPressed('ui_down') then
        if inputsel == 0 then
            inputsel = 1
        elseif inputsel < 5 then
            inputsel = 5
        elseif (inputsel > 4 and inputsel < 7) then
            inputsel = inputsel + 1
        elseif inputsel == 10 or inputsel == 11 then
            inputsel = inputsel + 1
        elseif inputsel == 13 then
            inputsel = inputsel + 1
        end
    end

    if keyJustPressed('ui_up') then
        if inputsel == 15 then -- web port
            inputsel = 6
        elseif inputsel == 0 then
            inputsel = 1
        elseif (inputsel == 7 or inputsel == 8) then
            inputsel = 6
        elseif (inputsel == 5 or inputsel == 6) then
            inputsel = inputsel - 1
        elseif (inputsel == 11 or inputsel == 12) then
            inputsel = inputsel - 1
        elseif inputsel == 9 then
            inputsel = 4
        elseif inputsel == 14 then
            inputsel = inputsel - 1
        end
    end

    if keyJustPressed('ui_left') then
        if inputsel == 7 then -- web port: Shop -> Changers
            inputsel = 15
        elseif inputsel == 0 then
            inputsel = 1
        elseif (inputsel > 1 and inputsel < 5) or (inputsel > 6 and inputsel < 10) then
            inputsel = inputsel - 1
        elseif (inputsel > 9 and inputsel < 13) then
            inputsel = 9
        elseif inputsel > 12 then
            inputsel = 10
        end
    end


    if luaSpriteExists('winsize') then -- closing the window
        setPropertyFromClass('flixel.FlxG', 'stage.window.height', getProperty('winsize.y'))
        setPropertyFromClass('flixel.FlxG', 'stage.window.width', getProperty('winsize.x'))
    end



    if menuid == 1 then -- ORDER MENUS

        local buttn = {'back', 'rest'}
        local buttc = {0xFF3456, 0x181821}
        for b = 1, #buttn do
        if mouseOverlaps('ord_'..buttn[b]) or inputsel == b then
            if getProperty('ord_i'..buttn[b]..'.color') ~= buttc[b] then

                setProperty('ord_'..buttn[b]..'.angle', 30)
                tweenObj('ang', 'ord_'..buttn[b], 90, .4, 'elasticOut')
                callMethod('ord_'..buttn[b]..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})

                tweenObj('s', 'ord_i'..buttn[b], gs + .04, 0.4, 'elasticOut')
                setProperty('ord_i'..buttn[b]..'.color', buttc[b])

                if b == 2 then
                    doTweenAlpha('ord_rest_cds', 'ord_rest_cds', 1, 1, 'expoOut')
                end

                -- sfx
                playSound('ui/scroll', .5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(.95, 1.1))
            end

            if mousePressed() or keyJustPressed('accept') then
                tweenObj('s', 'ord_'..buttn[b], gs + .02, 0.4, 'expoOut')
            end

            if mouseReleased() or keyReleased('accept') then
                tweenObj('s', 'ord_'..buttn[b], gs + .04, 0.4, 'elasticOut')

                if b == 1 then
                    orderAnim(0)
                else

                    if getDataFromSave('TH2L', 'discs') >= 500 then
                        setDataFromSave('TH2L', 'orderDate', nil)
                        setDataFromSave('TH2L', 'openOrders', true)
                        setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs')-500)
                        restartSong()
                    else
                        playSound('ui/locked', getDataFromSave('TH2L', 'sound'), 'lock')
                    end
                end
            end
        else
            if getProperty('ord_i'..buttn[b]..'.color') ~= 0xFFFFFF then
                setProperty('ord_'..buttn[b]..'.angle', -90)
                tweenObj('ang', 'ord_'..buttn[b], 0, 0.4, 'expoOut')
                callMethod('ord_'..buttn[b]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})

                tweenObj('s', 'ord_i'..buttn[b], gs, 0.4, 'elasticOut')
                setProperty('ord_i'..buttn[b]..'.color', 0xFFFFFF)

                if b == 2 then
                    doTweenAlpha('ord_rest_cds', 'ord_rest_cds', 0, 1, 'expoOut')
                end
            end
        end




        for i = 0,3 do
            if mouseOverlaps('ord_but'..i) and getProperty('ord_but'..i..'.visible') then
                if getProperty('ord_but'..i..'.scale.x') < gs+.02 then
                    tweenObj('s', 'ord_but'..i, gs+.05, .2, 'expoOut')


                    setTextColor('ord_butt'..i, '181821'); setTextBorder('ord_butt'..i, 0, 'FFFFFF')
                    callMethod('ord_but'..i..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})

                    playSound('scrollMenu', 1 * getDataFromSave('TH2L', 'sound'), 'scroll')
                    setSoundPitch('scroll', getRandomFloat(1.1, 1.2))
                end

                if mouseClicked() then
                    -- COSA DE ORDENES
                    enterOrder(i)
                end
            else
                if getProperty('ord_but'..i..'.scale.x') > gs+.03 then
                    tweenObj('s', 'ord_but'..i, gs, .2, 'expoOut')
                    setTextColor('ord_butt'..i, 'FFFFFF'); setTextBorder('ord_butt'..i, 2.5, '8F56A5')
                    callMethod('ord_but'..i..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                end
            end
        end


        if mouseOverlaps('ord_mode') and getProperty('ord_mode.scale.x') == gs and mouseClicked() then
            scaleObject('ord_mode', gs-.01, gs-.01,false)
            tweenObj('s','ord_mode', gs, .3, 'expoOut')


            if getProperty('ord_mode.flipX') then
                setProperty('ord_mode.flipX', false)
                orderAnim(2)
                setTextColor('ord_mode1', '181821')
                setTextColor('ord_mode2', 'FFFFFF')
            else
                setProperty('ord_mode.flipX', true)
                orderAnim(3)
                setTextColor('ord_mode1', 'FFFFFF')
                setTextColor('ord_mode2', '181821')
            end
        end

    end
        

    end








    if menuid ~= 0 then return end


    if mouseOverlaps('fight') or inputsel == 5 then -- SWITCH FIGHTER
        if getProperty('fightb.angle') < 0 then
            setProperty('fightb.angle', 30)
            doTweenAngle('afightb', 'fightb', 80, 0.4, 'elasticOut')
            startTween('sfightb', 'fightb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
            startTween('sfight', 'fight.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'elasticOut'})

            -- sfx
            playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
        end

        if mousePressed() or keyJustPressed('accept') then
            startTween('sfightb', 'fightb.scale', {x = gs + 0.01, y = gs + 0.01}, 0.4, {ease = 'expoOut'})
            startTween('sfight', 'fight.scale', {x = 0.83, y = 0.83}, 0.4, {ease = 'expoOut'})
        end

        if mouseReleased() or keyReleased('accept') then
            if getProperty('fights.visible') then
                scaleObject('fight', 1.2,1.2,false)
                startTween('sfight', 'fight.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'elasticInOut'})
                setProperty('fights.angle', -180)
                doTweenAngle('afights', 'fights', 0, 0.7, 'expoOut')
                startTween('sfightb', 'fightb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.1, {ease = 'expoOut'})

                setProperty('fight.angle', 2 * getRandomInt(-1,1, '0'))
                doTweenAngle('anfight', 'fight', 0, 0.4, 'elasticOut')

                -- sfx
                playSound('switch', 0.5 * soundvol, 'switch')
                setSoundPitch('switch', getRandomFloat(0.95, 1.1))

                findex = indexOf(curf, getDataFromSave('TH2L', 'fighter'))

                if findex ~= #curf then
                    setDataFromSave('TH2L', 'fighter', curf[findex + 1])
                else
                    setDataFromSave('TH2L', 'fighter', curf[1])
                end


                playAnim('fightb', getDataFromSave('TH2L', 'fighter'), true);
                playAnim('fight', getDataFromSave('TH2L', 'fighter'), true)

            else
                startTween('sfightb', 'fightb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'expoOut'})
                startTween('sfight', 'fight.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'expoOut'})

                -- sfx
                playSound('ui/locked', 0.5 * soundvol, 'lock')
                setSoundPitch('lock', getRandomFloat(0.95, 1.1))
            end
        end
    else
        if getProperty('fightb.angle') > 70 then
            setProperty('fightb.angle', -70)
            doTweenAngle('afightb', 'fightb', -10, 0.4, 'expoOut')
            startTween('sfightb', 'fightb.scale', {x = gs, y = gs}, 0.4, {ease = 'expoOut'})
            startTween('sfight', 'fight.scale', {x = 0.82, y = 0.82}, 0.4, {ease = 'expoOut'})
        end
    end






    if mouseOverlaps('sing') or inputsel == 6 then -- SWITCH SINGER
        if getProperty('singb.angle') < 0 then
            setProperty('singb.angle', 30)
            doTweenAngle('asingb', 'singb', 80, 0.4, 'elasticOut')
            startTween('ssingb', 'singb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
            startTween('ssing', 'sing.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'elasticOut'})

            -- sfx
            playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
        end

        if mousePressed() or keyJustPressed('accept') then
            startTween('ssingb', 'singb.scale', {x = gs + 0.01, y = gs + 0.01}, 0.4, {ease = 'expoOut'})
            startTween('ssing', 'sing.scale', {x = 0.83, y = 0.83}, 0.4, {ease = 'expoOut'})
        end

        if mouseReleased() or keyReleased('accept') then
            if getProperty('sings.visible') then
                scaleObject('sing', 1.2,1.2,false)
                startTween('ssing', 'sing.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'elasticInOut'})
                setProperty('sings.angle', -180)
                doTweenAngle('asings', 'sings', 0, 0.7, 'expoOut')
                startTween('ssingb', 'singb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.1, {ease = 'expoOut'})

                setProperty('sing.angle', 2 * getRandomInt(-1,1, '0'))
                doTweenAngle('ansing', 'sing', 0, 0.4, 'elasticOut')

                -- sfx
                playSound('switch', 0.5 * soundvol, 'switch')
                setSoundPitch('switch', getRandomFloat(0.95, 1.1))

                if getDataFromSave('TH2L', 'singer') == 'bf' then -- SWITCH
                    setDataFromSave('TH2L', 'singer', 'gf')
                    playAnim('singb', 'gf', true); playAnim('sing', 'gf', true)

                    updateInfo('gf')
                else
                    setDataFromSave('TH2L', 'singer', 'bf')
                    playAnim('singb', 'bf', true); playAnim('sing', 'bf', true)

                    updateInfo('bf')
                end
            else
                startTween('ssingb', 'singb.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'expoOut'})
                startTween('ssing', 'sing.scale', {x = 0.86, y = 0.86}, 0.4, {ease = 'expoOut'})

                -- sfx
                playSound('ui/locked', 0.5 * soundvol, 'lock')
                setSoundPitch('lock', getRandomFloat(0.95, 1.1))
            end
        end
    else
        if getProperty('singb.angle') > 70 then
            setProperty('singb.angle', -70)
            doTweenAngle('asingb', 'singb', -10, 0.4, 'expoOut')
            startTween('ssingb', 'singb.scale', {x = gs, y = gs}, 0.4, {ease = 'expoOut'})
            startTween('ssing', 'sing.scale', {x = 0.82, y = 0.82}, 0.4, {ease = 'expoOut'})
        end
    end



    --if not songCooldown then

    for s = 1, 3 do -- SONGS
        if menuState ~= 'blood' then
            iact = ((curact - 1) * 3) -- suma del acto (para las canciones)
            isongn = songs.act[iact+s] -- cancion actual
            tounlock = songs.act[iact+s-1] -- cancion anterior (necesidad)
            toload = getSave('singer')..'-'..isongn
        else
            iact = ((curact - 1) * 3)
            isongn = songs.blood[s] -- cancion actual
            tounlock = songs.act[s*3] -- cancion por desbloquear (necesidad)
            toload = isongn
        end

        if mouseOverlaps('songh'..s) or inputsel == 9+s and not songCooldown then
            setProperty('select.visible', true)
            setProperty('select.y', getProperty('song'..s..'.y') - 4)

            if getDataFromSave('TH2L', 'unlock-'..isongn) then -- Entering song
                if mouseClicked() or keyJustPressed('accept') then
                    enterFight(toload, s)
                end
            else ----------------------------------------------- SONG LOCKED
                local usong = getSave('unlock-'..tounlock)

                if not usong then -- cur song and last song locked
                    if mouseClicked() or keyJustPressed('accept') then
                        if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(1, 70) end

                        playSound('ui/locked', 0.5 * soundvol, 'lock')
                        setSoundPitch('lock', getRandomFloat(0.95, 1.1))

                        playSound('ui/keys', 0.1 * soundvol, 'lock2')
                        setSoundPitch('lock2', getRandomFloat(0.6, 0.75))
                        local ang = 2 * getRandomInt(-1,1, '0')

                        setProperty('songl'..s..'.angle', ang)
                        doTweenAngle('ansongl'..s, 'songl'..s, 0, 0.5, 'elasticOut')
                        setProperty('select.angle', ang)
                        doTweenAngle('anselect', 'select', 0, 0.5, 'elasticOut')
                    end
                else -- just cur song
                    if mouseClicked() or keyJustPressed('accept') then
                        if menuState ~= 'blood' then
                            purchaseSong(s+iact, s)
                        else
                            purchaseSong(s+iact, s, true)
                        end
                    end
                end
            end

            if not getProperty('songcc'..s..'.visible') then -- Overlap anim
                setProperty('songcc'..s..'.visible', true)

                setProperty('select.x', songp[1])
                doTweenX('select', 'select', songp[1] - 34, 0.4, 'elasticOut')
                for i = 1, #songn - 1 do
                    doTweenX(songn[i]..s, songn[i]..s, songp[i] - 30, 0.4, 'elasticOut')

                    local ang = 2 * getRandomInt(-1,1, '0')
                    
                    setProperty(songn[i]..s..'.angle', ang)
                    doTweenAngle('an'..songn[i]..s, songn[i]..s, 0, 0.5, 'elasticOut')
                    setProperty('select.angle', ang)
                    doTweenAngle('anselect', 'select', 0, 0.5, 'elasticOut')

                    if i < #songn then
                        doTweenAlpha(songn[i]..'a'..s, songn[i]..s, 1, 0.6, 'expoOut')
                    end
                end

                if getDataFromSave('TH2L', 'unlock-'..isongn) then
                    doTweenAlpha('asong'..s, 'song'..s, 1, 0.6, 'expoOut')
                    setProperty('songts'..s..'.visible', true)
                else
                    local usong = getDataFromSave('TH2L', 'unlock-'..tounlock)

                    if usong and s+iact < 5 then -- purchase song
                        cancelTween('songprice'); cancelTween('asongprice')
                        cancelTween('songpricet'); cancelTween('asongpricet')
                        cancelTween('songpricers'); cancelTween('asongpricers')
                        cancelTween('songpricer'); cancelTween('asongpricer')

                        setProperty('songprice.alpha', 0)
                        doTweenAlpha('asongprice', 'songprice', 1, 0.5, 'expoOut')
                        setProperty('songpricet.alpha', 0)
                        doTweenAlpha('asongpricet', 'songpricet', 1, 0.5, 'expoOut')

                        setProperty('songpricers.alpha', 0)
                        doTweenAlpha('asongpricers', 'songpricers', 1, 0.5, 'expoOut')
                        setProperty('songpricer.alpha', 0)
                        doTweenAlpha('asongpricer', 'songpricer', 1, 0.5, 'expoOut')

                        setProperty('songprice.x', 909)
                        doTweenX('songprice', 'songprice', 909 - 30, 0.5, 'elasticOut')
                        setProperty('songpricet.x', 909 + 50)
                        doTweenX('songpricet', 'songpricet', (909 + 50) - 30, 0.5, 'elasticOut')

                        setProperty('songpricers.x', 909 + 97)
                        doTweenX('songpricers', 'songpricers', (909 + 97) - 30, 0.5, 'elasticOut')
                        setProperty('songpricer.x', 909 + 97)
                        doTweenX('songpricer', 'songpricer', (909 + 97) - 30, 0.5, 'elasticOut')

                        local price = {
                            cd = prices[s+iact], rank = ranks[rankprice[s+iact]+1]
                        }

                        if menuState == 'blood' then
                            price.cd = bloodprices[s+iact]
                            price.rank = ranks[rankbloodprice[s+iact]+1]
                        end


                        setTextString('songpricet', price.cd..'K')

                        setTextString('songpricers', price.rank)
                        setTextString('songpricer', price.rank)

                        setProperty('songprice.y', getProperty('select.y') + 30)
                        setProperty('songpricet.y', getProperty('select.y') + 40)
                        setProperty('songpricers.y', getProperty('select.y') + 45)
                        setProperty('songpricer.y', getProperty('select.y') + 45)
                    end
                end

                -- sfx
                playSound('ui/scroll', .5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
            end
        else
            if getProperty('songcc'..s..'.visible') then
                setProperty('songcc'..s..'.visible', false)
                for i = 1, #songn - 1 do
                    doTweenX(songn[i]..''..s, songn[i]..s, songp[i], 0.6, 'expoOut')

                    if i < #songn then
                        doTweenAlpha(songn[i]..'a'..s, songn[i]..s, 0.5, 0.6, 'expoOut')
                    end
                end

                if getDataFromSave('TH2L', 'unlock-'..isongn) then
                    doTweenAlpha('asong'..s, 'song'..s, 0.5, 0.6, 'expoOut')
                    setProperty('songts'..s..'.visible', false)
                else
                    if getProperty('songprice.alpha') > 0 then
                        doTweenAlpha('asongprice', 'songprice', 0, 0.5, 'expoOut')
                        doTweenAlpha('asongpricet', 'songpricet', 0, 0.5, 'expoOut')
                        doTweenAlpha('asongpricers', 'songpricers', 0, 0.5, 'expoOut')
                        doTweenAlpha('asongpricer', 'songpricer', 0, 0.5, 'expoOut')

                        doTweenX('songprice', 'songprice', 909, 0.5, 'expoOut')
                        doTweenX('songpricet', 'songpricet', 909 + 50, 0.5, 'expoOut')
                        doTweenX('songpricers', 'songpricers', 909 + 97, 0.5, 'expoOut')
                        doTweenX('songpricer', 'songpricer', 909 + 97, 0.5, 'expoOut')
                    end
                end
            end

            if not getProperty('songcc1.visible') and not getProperty('songcc2.visible') and not getProperty('songcc2.visible') then
                setProperty('select.visible', false)
            end
        end
    end

    --end







    local menun = {'changers', 'shop', 'gacha', 'work', 'mod'} -- web port: Gameplay Changers first, Novel removed
    local lowsel = {15, 7, 8, 9} -- web port: keyboard index of each lower button
    local prices = {6, 10, 3}
    for m = 1, 4 do -- LOWER BUTTOMS
        if m > 3 and not getDataFromSave('TH2L', menun[m]..'_unlock') then
            if mouseOverlaps('u'..menun[m]) or inputsel == lowsel[m] then
                if getProperty('u'..menun[m]..'.alpha') ~= 1 then
                    setProperty('u'..menun[m]..'.alpha', 1); setProperty('t'..menun[m]..'.alpha', 1)

                    setProperty('buymt.alpha', 1); setTextString('buymt', prices[m-3])
                    setProperty('buym.x', getProperty('u'..menun[m]..'.x') + 56)
                    setProperty('buymt.x', getProperty('u'..menun[m]..'.x') + 56 + 45)
                    scaleObject('buym', gs+0.02,gs+0.02,false); scaleObject('buymt', 1+0.02,1+0.02,false)
                    startTween('buym', 'buym.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                    startTween('buymt', 'buymt.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})
                end

                if mouseClicked() or keyJustPressed('accept') then
                    if getDataFromSave('TH2L', 'keys') >= prices[m-3] then
                        setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') - prices[m-3])
                        setDataFromSave('TH2L', menun[m]..'_unlock', true)
                        playSound('ui/buy', soundvol)

                        removeLuaSprite('u'..menun[m]); removeLuaSprite('t'..menun[m])

                        makeSprite('b'..menun[m], 'game_interface/main/butl', 195 + (196 * (m - 1)), 641)
                        makeSprite('s'..menun[m], 'game_interface/main/s'..menun[m], 154 + (196 * (m - 1)), 630)
                        makeSprite('i'..menun[m], 'game_interface/main/i'..menun[m], 154 + (196 * (m - 1)), 630)
                        makeText('t'..menun[m], dialogTable[menun[m]], 0, 222 + (196 * (m - 1)), 647, 24); setTextFont('t'..menun[m], 'righteous.ttf')

                        setProperty('u'..menun[m]..'.alpha', 0.5); setProperty('t'..menun[m]..'.alpha', 0.5)
                        startTween('buym', 'buym.scale', {x = gs+0.12, y = 0}, 0.13, {ease = 'expoOut'})
                        setProperty('buymt.alpha', 0)

                    else
                        -- sfx
                        playSound('ui/locked', 0.5 * soundvol, 'lock')
                        setSoundPitch('lock', getRandomFloat(0.95, 1.1))
                    end
                end
            else
                if getProperty('u'..menun[m]..'.alpha') == 1 then
                    setProperty('u'..menun[m]..'.alpha', .9); setProperty('t'..menun[m]..'.alpha', .9)
                    startTween('buym', 'buym.scale', {x = gs+0.12, y = 0}, 0.13, {ease = 'expoOut'})
                    setProperty('buymt.alpha', 0)
                end
            end
        elseif luaSpriteExists('b'..menun[m]) and mouseOverlaps('b'..menun[m]) or inputsel == lowsel[m] then
            if getProperty('t'..menun[m]..'.color') ~= 0x181821 then
                setProperty('s'..menun[m]..'.angle', 0)
                doTweenAngle('as'..menun[m], 's'..menun[m], 90, 0.5, 'elasticOut')
                callMethod('b'..menun[m]..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                startTween('s'..menun[m], 's'..menun[m]..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
                startTween('i'..menun[m], 'i'..menun[m]..'.scale', {x = gs + 0.08, y = gs + 0.08}, 0.4, {ease = 'elasticOut'})
                setProperty('t'..menun[m]..'.color', 0x181821)

                -- sfx
                playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))

                if m == 4 then
                    doTweenY('a_pos', 'a_pos', 600, .5, 'elasticOut')
                end
            end

            if mousePressed() or keyJustPressed('accept') then
                startTween('s'..menun[m], 's'..menun[m]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'expoOut'})
                startTween('i'..menun[m], 'i'..menun[m]..'.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'expoOut'})
                startTween('b'..menun[m], 'b'..menun[m]..'.scale', {x = gs - 0.04, y = gs - 0.04}, 0.4, {ease = 'expoOut'})
                startTween('t'..menun[m], 't'..menun[m]..'.scale', {x = 1 - 0.04, y = 1 - 0.04}, 0.4, {ease = 'expoOut'})
            end

            if mouseReleased() or keyReleased('accept') then
                -- sfx
                playSound('ui/accept', soundvol * 0.5)

                startTween('s'..menun[m], 's'..menun[m]..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
                startTween('i'..menun[m], 'i'..menun[m]..'.scale', {x = gs + 0.08, y = gs + 0.08}, 0.4, {ease = 'elasticOut'})
                startTween('b'..menun[m], 'b'..menun[m]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                startTween('t'..menun[m], 't'..menun[m]..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

                if m == 1 then
                    openGameplayChangers() -- web port
                elseif m == 2 then
                    loadSong('shop')
                elseif m == 3 then
                    loadSong('gacha')
                elseif m == 4 then
                    enterArena()
                end
            end
        else
            if getProperty('t'..menun[m]..'.color') ~= 0xFFFFFF then
                setProperty('s'..menun[m]..'.angle', -90)
                doTweenAngle('as'..menun[m], 's'..menun[m], 0, 0.4, 'expoOut')
                callMethod('b'..menun[m]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                startTween('s'..menun[m], 's'..menun[m]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                startTween('i'..menun[m], 'i'..menun[m]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                setProperty('t'..menun[m]..'.color', 0xFFFFFF)

                startTween('b'..menun[m], 'b'..menun[m]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                startTween('t'..menun[m], 't'..menun[m]..'.scale', {x = 1, y = 1}, 0.4, {ease = 'elasticOut'})

                if m == 4 then
                    doTweenY('a_pos', 'a_pos', 650, .3, 'circIn')
                end
            end
        end
    end





    local buttn = {'back', 'help', 'opt', 'ord'}
    local buttc = {0xFF3456, 0x181821, 0x181821, 0x181821}
    for b = 1, #buttn do -- UPPER BUTTOMS
        if mouseOverlaps(buttn[b]) or inputsel == b then
            if getProperty('i'..buttn[b]..'.color') ~= buttc[b] then

                setProperty(buttn[b]..'.angle', 30)
                doTweenAngle('a'..buttn[b], buttn[b], 90, 0.4, 'elasticOut')
                callMethod(buttn[b]..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
                startTween('s'..buttn[b], buttn[b]..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
                setProperty('i'..buttn[b]..'.color', buttc[b])

                -- sfx
                playSound('ui/scroll', 0.5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
            end

            if mousePressed() or keyJustPressed('accept') then
                startTween('s'..buttn[b], buttn[b]..'.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'expoOut'})
            end

            if mouseReleased() or keyReleased('accept') then
                startTween('s'..buttn[b], buttn[b]..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})

                if b == 1 then
                    runTimer('close', 0.1)
                elseif b == 2 then
                    loadSong('practice')
                elseif b == 3 then
                    loadSong('options')
                elseif b == 4 then
                    orderAnim(1)
                end
            end
        else
            if getProperty('i'..buttn[b]..'.color') ~= 0xFFFFFF then
                setProperty(buttn[b]..'.angle', -90)
                doTweenAngle('a'..buttn[b], buttn[b], 0, 0.4, 'expoOut')
                callMethod(buttn[b]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
                startTween('s'..buttn[b], buttn[b]..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
                setProperty('i'..buttn[b]..'.color', 0xFFFFFF)
            end
        end
    end


    if mouseOverlaps('kofi') then -- KOFI BUTTOM
        if getProperty('ikofi.scale.x') < gs + 0.02 then

            setProperty('kofi.angle', 30)
            doTweenAngle('akofi', 'kofi', 90, 0.4, 'elasticOut')
            callMethod('kofi.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
            startTween('skofi', 'kofi.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
            startTween('sikofi', 'ikofi.scale', {x = gs + 0.06, y = gs + 0.06}, 0.4, {ease = 'elasticOut'})

            -- sfx
            playSound('ui/scroll', 0.5 * soundvol, 'scroll')
            setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
        end

        if mousePressed() or keyJustPressed('accept') then
            startTween('skofi', 'kofi.scale', {x = gs + 0.02, y = gs + 0.02}, 0.4, {ease = 'expoOut'})
        end

        if mouseReleased() or keyReleased('accept') then
            startTween('skofi', 'kofi.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})
            openURL('https://ko-fi.com/thwlbpm')
        end
    else
        if getProperty('ikofi.scale.x') > gs + 0.04 then
            setProperty('kofi.angle', -90)
            doTweenAngle('akofi', 'kofi', 0, 0.4, 'expoOut')
            callMethod('kofi.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
            startTween('skofi', 'kofi.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
            startTween('sikofi', 'ikofi.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
        end
    end



    for c = 1, 2 do -- normal act function
        if mouseOverlaps('actb'..c) or inputsel == 12+c and (c == 1 or not getDataFromSave('TH2L', 'act'..c)) then
            if getProperty('actb'..c..'.scale.x') < gs + 0.01 then
                startTween('sactb'..c, 'actb'..c..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})

                -- sfx
                playSound('ui/scroll', .5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
            end

            if (curact ~= c or menuState == 'blood') and mouseClicked() or keyJustPressed('accept') then
                menuState = 'main'

                playSound('ui/slide', soundvol, 'slide')
                setSoundPitch('slide', getRandomFloat(1.3,1.45))

                for i = 1, 3 do
                    setProperty('songfx'..i..'.alpha', 1)
                    doTweenAlpha('asongfx'..i, 'songfx'..i, 0, 1, 'expoOut')
                end

                setProperty('actn.x', 767 - 10)
                setProperty('act_.x', 778 - 10)
                setProperty('act.x', 870 - 10)

                doTweenX('actn', 'actn', 767, 1, 'expoOut')
                doTweenX('act_', 'act_', 778, 1, 'expoOut')
                doTweenX('act', 'act', 870, 1, 'expoOut')

                setTextString('act_', dialogTable['act']..c)
                setTextString('act', dialogTable['act'..c])
                curact = c
                updateInfo(getSave('singer'))
            end
        else
            if getProperty('actb'..c..'.scale.x') > gs + 0.03 then
                startTween('sactb'..c, 'actb'..c..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
            end
        end
    end

    for c = 1, 1 do -- bloodmoon act function
        if mouseOverlaps('actblood'..c) or inputsel == 14+c then
            if getProperty('actblood'..c..'.scale.x') < gs + 0.01 then
                startTween('sactblood'..c, 'actblood'..c..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'elasticOut'})

                -- sfx
                playSound('ui/scroll', .5 * soundvol, 'scroll')
                setSoundPitch('scroll', getRandomFloat(0.95, 1.1))
            end

            if (curact ~= c or menuState ~= 'blood') and mouseClicked() or keyJustPressed('accept') then
                menuState = 'blood'

                playSound('ui/slide', soundvol, 'slide')
                setSoundPitch('slide', getRandomFloat(1.3,1.45))

                for i = 1, 3 do
                    setProperty('songfx'..i..'.alpha', 1)
                    doTweenAlpha('asongfx'..i, 'songfx'..i, 0, 1, 'expoOut')
                end

                setProperty('actn.x', 767 - 10)
                setProperty('act_.x', 778 - 10)
                setProperty('act.x', 870 - 10)

                doTweenX('actn', 'actn', 767, 1, 'expoOut')
                doTweenX('act_', 'act_', 778, 1, 'expoOut')
                doTweenX('act', 'act', 870, 1, 'expoOut')

                setTextString('act_', dialogTable['act']..c)
                setTextString('act', dialogTable['actblood'..c])
                curact = c
                updateInfo('bf', true)
            end
        else
            if getProperty('actblood'..c..'.scale.x') > gs + 0.03 then
                startTween('sactblood'..c, 'actblood'..c..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticOut'})
            end
        end
    end

    -- DETAILS

    for r = 1, 3 do
        if mouseOverlaps('songr'..r) then
            if getProperty('songr'..r..'.scale.x') < 1 + 0.01 then
                startTween('ssongrs'..r, 'songrs'..r..'.scale', {x = 1 + 0.04, y = 1 + 0.04}, 0.4, {ease = 'expoOut'})
                startTween('ssongr'..r, 'songr'..r..'.scale', {x = 1 + 0.04, y = 1 + 0.04}, 0.4, {ease = 'expoOut'})
            end
        else
            if getProperty('songr'..r..'.scale.x') > 1 + 0.03 then
                startTween('ssongrs'..r, 'songrs'..r..'.scale', {x = 1, y = 1}, 0.4, {ease = 'expoOut'})
                startTween('ssongr'..r, 'songr'..r..'.scale', {x = 1, y = 1}, 0.4, {ease = 'expoOut'})
            end
        end
    end

    for c = 1, 3 do
        if mouseOverlaps('songc'..c) and getProperty('songc'..c..'.visible') then
            if getProperty('songc'..c..'.scale.x') < gs + 0.01 then
                startTween('scale_songc'..c, 'songc'..c..'.scale', {x = gs + 0.04, y = gs + 0.04}, 0.4, {ease = 'expoOut'})
            end
        else
            if getProperty('songc'..c..'.scale.x') > gs + 0.03 then
                startTween('scale_songc'..c, 'songc'..c..'.scale', {x = gs, y = gs}, 0.4, {ease = 'expoOut'})
            end
        end
    end


    if mouseOverlaps('cd') and mouseClicked() then
        playSound('ui/cds', 0.6 * soundvol, 'cds')
        setSoundPitch('cds', getRandomFloat(0.95,1.1))

        setProperty('cd.x', getProperty('cd.x') + getRandomFloat(-5,5))
        setProperty('cd.y', getProperty('cd.y') + getRandomFloat(-5,5))
        startTween('cd', 'cd', {x = 1084, y = 13}, 0.4, {ease = 'elasticOut'})
    end

    if mouseOverlaps('coin') and mouseClicked() then
        playSound('ui/coin', 0.5 * soundvol, 'coins')
        setSoundPitch('coins', getRandomFloat(0.95,1.1))

        setProperty('coin.x', getProperty('coin.x') + getRandomFloat(-5,5))
        setProperty('coin.y', getProperty('coin.y') + getRandomFloat(-5,5))
        startTween('coin', 'coin', {x = 938, y = 13}, 0.4, {ease = 'elasticOut'})
    end

    if mouseOverlaps('key') and mouseClicked() then
        playSound('ui/keys', 0.6 * soundvol, 'keys')
        setSoundPitch('keys', getRandomFloat(0.95,1.1))

        setProperty('key.x', getProperty('key.x') + getRandomFloat(-5,5))
        setProperty('key.y', getProperty('key.y') + getRandomFloat(-5,5))
        startTween('key', 'key', {x = 804, y = 13}, 0.4, {ease = 'elasticOut'})
    end
end


function enterArena()
    if not canint then return end
    canint = false;
    arenaAnim = true

    if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end



    addRec('blackRecEnd', 0, 0, 1280, 720)
    addRec('whiteBeam', 0, 0, 1280, 720); screenCenter('whiteBeam'); setProperty('whiteBeam.color', 0x000000)
    doTweenX('whiteBeam', 'whiteBeam.scale', 0, .7, 'expoOut')

    makeLuaSprite('arenalight', 'game_interface/arena/endfx'); addLuaSprite('arenalight', true)
    setObjectCamera('arenalight', 'other'); setProperty('arenalight.color', 0x000000)
    doTweenAlpha('arenalight', 'arenalight', 0, .6, 'expoOut')

    makeLuaSprite('arenaded', 'game_interface/arena/deathScreenInv'); addLuaSprite('arenaded', true)
    setObjectCamera('arenaded', 'other');
    doTweenAlpha('arenaded', 'arenaded', .4, .6, 'expoOut')

    -- sun
    cancelTween('suny'); cancelTween('suna')
    setProperty('sun.y', solarPos.sun)
    setProperty('sun.alpha', 1)
    
    setObjectOrder('sun', 990); setBlendMode('sun', 'normal')
    setProperty('sun.color', 0x000000)
    startTween('sunscale', 'sun.scale', {x = 5, y = 5}, 2, {ease = 'expoIn'})

    -- fx
    for i = 1, 26 do
        makeLuaSprite(i..'afx', nil); addLuaSprite(i..'afx', true)
        makeGraphic(i..'afx', 50, 50, '000000')
        setObjectCamera(i..'afx', 'other'); screenCenter(i..'afx')
        local rscale = getRandomFloat(.5,1.2)
        scaleObject(i..'afx', rscale, rscale)

        startTween(i..'afxs', i..'afx.scale', {x = 0, y = 0}, 2, {ease = 'expoIn'})
        doTweenX(i..'afxx', i..'afx', getProperty(i..'afx.x')+getRandomInt(-500,500), getRandomFloat(1.8,2.4), 'expoOut')
        doTweenY(i..'afxy', i..'afx', getProperty(i..'afx.y')+getRandomInt(-500,500), getRandomFloat(1.8,2.4), 'expoOut')
        doTweenAngle(i..'afxang', i..'afx', getRandomInt(-500,500), 3, 'expoOut')
        --doTweenAlpha(i..'afxa', i..'afx', 0, 1.5)
        
    end



    addRec('whiteRecEnd', 0, 0, 1280, 720); doTweenAlpha('whiteRecEnd', 'whiteRecEnd', 0, 1, 'circOut')

    playSound('ambient/arena', .7 * getDataFromSave('TH2L', 'sound'), 'Ambient', true)

    runTimer('enterArena', 3)
    soundFadeOut(_, .5, 0)
    soundFadeOut('bloodMusic', .5, 0)
    soundFadeOut('Ambient', 3, 0)


    playSound('beam', getSave('sound'))
    playSound('ui/solar_open', .5*getSave('sound'), 'solar_open'); setSoundPitch('solar_open', .8)
    playSound('chargedBreak', .4*getSave('sound'))
    playSound('sunDeath', .7*getSave('sound'))
end

function addRec(t, x, y, w, h)
    makeLuaSprite(t, nil, x, y); addLuaSprite(t, true)
    makeGraphic(t, w, h, 'FFFFFF'); setObjectCamera(t, 'other')
end


function enterFight(name, id)
    if menuState == 'blood' and getSave('singer') == 'gf' then playSound('ui/error', getSave('sound'), 'error') return end
    if not canint then return end

    setProperty('a_lastRound.visible', false)

    if luaSpriteExists('gachaRed') then
        setProperty('gachaRed.visible', false)
    end

    canint = false
    enter = true

    if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.8, 500) end

    runTimer('enterSong', 3.1); fightName = name

    playSound('ui/enter', soundvol * 0.9, 'enter')
    soundFadeOut(_, 2, 0)
    soundFadeOut('bloodMusic', 2, 0)

    doTweenAlpha('bga', 'bg', 0, 3, 'expoIn')
    
    makeLuaSprite('byebye'); addLuaSprite('byebye', true); setObjectCamera('byebye', 'other')
    makeGraphic('byebye', 1280, 720, 'FFFFFF'); setBlendMode('byebye', 'darken')
    doTweenAlpha('byebye', 'byebye', 0.01, 3, 'expoIn')

    doTweenAlpha('select', 'select', 0, 1, 'expoOut')

    startTween('ssun', 'sun.scale', {x = gs*1.2, y = gs*1.2}, 2, {ease = 'expoOut'})
    doTweenX('xsun', 'sun', 1300, 2, 'expoIn'); doTweenAlpha('asun', 'sun', 0, 2, 'expoIn')

    setProperty('songfx'..id..'.alpha', 1)
    doTweenAlpha('asongfx'..id, 'songfx'..id, 0, 2, 'expoOut')

    doTweenY('ykofi', 'kofi', 636 + 100, 1, 'expoOut')
    doTweenY('yikofi', 'ikofi', 644 + 100, 1, 'expoOut')

    for s = 1,3 do
        if s ~= id then
            for i = 1, #songn - 1 do
                doTweenX(songn[i]..''..s, songn[i]..s, songp[i] + 500, 1, 'expoOut')
            end
        else
            for i = 1, #songn do
                setProperty(songn[i]..''..s..'.y', getProperty(songn[i]..''..s..'.y') - 10)
                doTweenY(songn[i]..'y'..s, songn[i]..s, getProperty(songn[i]..''..s..'.y') + 10, 0.5, 'elasticOut')

                doTweenX(songn[i]..''..s, songn[i]..s, songp[i] + 500, 1, 'expoIn')
            end
        end
    end

    doTweenX('actn', 'actn', 767 + 100, 1, 'expoOut')
    doTweenX('act_', 'act_', 778 + 100, 1, 'expoOut')
    doTweenX('act', 'act', 870 + 100, 1, 'expoOut')

    doTweenAlpha('aactn', 'actn', 0, 1, 'expoOut')
    doTweenAlpha('aact_', 'act_', 0, 1, 'expoOut')
    doTweenAlpha('aact', 'act', 0, 1, 'expoOut')

    doTweenAlpha('time', 'time', 0, 1, 'expoOut')
    doTweenAlpha('timet', 'timet', 0, 1, 'expoOut')

    startTween('vbgt_1', 'bgt_1.velocity', {x = 50*10}, 1, {ease = 'circOut'})
    startTween('vbgt_2', 'bgt_2.velocity', {x = -50*-10}, 1, {ease = 'circOut'})
    startTween('vbgt_3', 'bgt_3.velocity', {x = 30*10}, 1, {ease = 'circOut'})
    startTween('vbgt_4', 'bgt_4.velocity', {x = -30*-10}, 1, {ease = 'circOut'})
    startTween('vsun1', 'sun1.velocity', {x = 40*10}, 1, {ease = 'circOut'})
    startTween('vsun2', 'sun2.velocity', {x = -40*-10}, 1, {ease = 'circOut'})

    for i = 1,4 do
        doTweenAlpha('abgt_'..i, 'bgt_'..i, 0, 2, 'expoIn')
        doTweenAlpha('abga'..i, 'bga'..i, 0, 2, 'expoIn')
    end

    doTweenAlpha('asun1', 'sun1', 0, 2, 'expoIn'); doTweenAlpha('asun2', 'sun2', 0, 2, 'expoIn')

    setProperty('bgw.alpha', 0.6)
    doTweenAlpha('bgwa', 'bgw', 0, 1.6, 'expoOut')

    doTweenX('mei_blood', 'mei_blood', 1500, 1, 'expoIn')
    doTweenX('mei_bloode', 'mei_bloode', 1500, 1, 'expoIn')

    doTweenX('mei', 'mei', 1500, 1, 'expoIn')
    doTweenX('meie', 'meie', 1500, 1, 'expoIn')

    doTweenZoom('camOther', 'camOther', 1.04, 0.6, 'elasticOut')

    doTweenX('singb', 'singb', 38 - 300, 2, 'expoOut'); doTweenX('fightb', 'fightb', 38 - 300, 2, 'expoOut')
    doTweenX('sing', 'sing', 30 - 300, 2, 'expoOut'); doTweenX('fight', 'fight', 30 - 300, 2, 'expoOut')
    doTweenX('sings', 'sings', 30 - 300, 2, 'expoOut'); doTweenX('fights', 'fights', 30 - 300, 2, 'expoOut')


    local menun = {'changers', 'shop', 'gacha', 'work', 'mod'} -- web port: Gameplay Changers first, Novel removed
    for m = 1, 5 do
        if m > 3 and not getDataFromSave('TH2L', menun[m]..'_unlock') then
            doTweenY('yu'..menun[m], 'u'..menun[m], 630 + 90, 2, 'expoOut')
            doTweenY('yt'..menun[m], 't'..menun[m], 646 + 90, 2, 'expoOut')
        else
            doTweenY('yb'..menun[m], 'b'..menun[m], 641 + 90, 2, 'expoOut')
            doTweenY('ys'..menun[m], 's'..menun[m], 630 + 90, 2, 'expoOut')
            doTweenY('yi'..menun[m], 'i'..menun[m], 630 + 90, 2, 'expoOut')
            doTweenY('yt'..menun[m], 't'..menun[m], 647 + 90, 2, 'expoOut')
        end
    end

    local currn = {'cd', 'coin', 'key'}
    for b = 1, #currn do
        doTweenY(currn[b], currn[b], 13 - 80, 2, 'expoOut')
        doTweenY(currn[b]..'t', currn[b]..'t', 29 - 80, 2, 'expoOut')
    end

    local buttn = {'back', 'help', 'opt', 'ord'}
    for b = 1, #buttn do
        doTweenY(buttn[b], buttn[b], 22 - 70, 2, 'expoOut')
        doTweenY('i'..buttn[b], 'i'..buttn[b], 22.2 - 70, 2, 'expoOut')
    end

    for a = 1, 2 do
        doTweenX('actb'..a, 'actb'..a, 1232 + 100, 2, 'expoOut')

        if luaTextExists('acti'..a) then
            doTweenX('acti'..a, 'acti'..a, 1231.5 + 100, 2, 'expoOut')
        end
    end

    for a = 1, 1 do
        doTweenX('actblood'..a, 'actblood'..a, 1232 + 100, 2, 'expoOut')

        if luaTextExists('actbloodi'..a) then
            doTweenX('actbloodi'..a, 'actbloodi'..a, 1231.5 + 100, 2, 'expoOut')
        end
    end
end



function updateInfo(type)
    songCooldown = true
    runTimer('songCooldown', .2)

    local iact = ((curact - 1) * 3)
    local bool = (menuState == 'blood')

    updateBG()

    for i = 1, 3 do

        if not bool then
            i2songn = songs.act[i + iact]
            isongc = color.act[i + iact]
            actTag = 'act'
            savePrefix = type..' '
        else
            i2songn = songs.blood[i]
            isongc = color.blood[i]
            actTag = 'blood'
            savePrefix = ''
        end

        cond = getSave('unlock-'..i2songn)

        if getSave('unlock-'..i2songn) then
            for s = 1, #songn - 2 do
                if s ~= 2 and s ~= 3 then
                    setProperty(songn[s]..i..'.visible', true)
                end
            end
            setProperty('songl'..i..'.visible', false)

            local itime = time[actTag][type][i + iact]
            local iartist = artists[actTag][type][i + iact]
            local icrush = getSave('1'..savePrefix..i2songn..'-crush')
            local irank = ranks[(getSave('1'..savePrefix..i2songn) or 0) + 1]

            setTextString('songts'..i, string.upper(i2songn))
            setTextString('songtt'..i, string.upper(i2songn))

            setTextString('songq'..i, itime)
            setTextString('songa'..i, dialogTable['by']..' '..iartist)

            setProperty('songc'..i..'.visible', icrush)

            setProperty('songcc'..i..'.color', isongc)

            scaleObject('songrs'..i, 1.5, 1.5,false); startTween('s_songrs'..i,'songrs'..i..'.scale', {x = 1, y = 1}, .4, {ease = 'elasticOut'})
            scaleObject('songr' .. i, 1.5, 1.5,false); startTween('s_songr'..i, 'songr'..i..'.scale', {x = 1, y = 1}, .4, {ease = 'elasticOut'})

            setTextString('songrs'..i, irank); setTextString('songr'..i, irank)
        else
            for s = 1, #songn - 2 do
                setProperty(songn[s]..i..'.visible', false)
            end
            setProperty('songl'..i..'.visible', true)
        end

    end
end




menuViz = 'main'
txttags = {'bga1', 'bga2', 'bga3', 'bga4', 'sun1', 'sun2', 'bgt_1', 'bgt_2', 'bgt_3', 'bgt_4'}
function updateBG()
    if menuViz ~= menuState then

        menuViz = menuState

        if menuViz == 'blood' then

            soundFadeOut(_, 1, 0)
            soundFadeOut('bloodMusic', 1, getSave('music')*0.54)

            doTweenAlpha('bg', 'bg', 0, 1, 'circOut')

            doTweenY('suny', 'sun', 1000, 1, 'circIn')
            doTweenAlpha('suna', 'sun', 0, 1, 'expoOut')

            doTweenY('moony', 'moon', solarPos.moon, 2, 'expoOut')
            doTweenY('moonlighty', 'moonlight', solarPos.moonlight, 2, 'expoOut')
            doTweenAlpha('moona', 'moon', 1, 0, 'circOut')
            doTweenAlpha('moonlighta', 'moonlight', 1, 1, 'circOut')

            for i = 1, #txttags do
                setProperty(txttags[i]..'.color', 0xFF8C8C)
            end


            ----- mei
            doTweenAlpha('meia', 'mei', 0, 1, 'circOut')
            doTweenAlpha('meiea', 'meie', 0, 1, 'circOut')

            doTweenAlpha('mei_blooda', 'mei_blood', 1, 1, 'circOut')
            doTweenAlpha('mei_bloodea', 'mei_bloode', 1, 1, 'circOut')

        else
            soundFadeOut(_, 1, getSave('music')*0.65)
            soundFadeOut('bloodMusic', 1, 0)

            doTweenAlpha('bg', 'bg', 1, 1, 'circOut')

            doTweenY('suny', 'sun', solarPos.sun, 2, 'expoOut')
            doTweenAlpha('suna', 'sun', 1, 1, 'circOut')

            doTweenY('moony', 'moon', 1000, 1, 'circIn')
            doTweenY('moonlighty', 'moonlight', 1000, 1, 'circIn')
            doTweenAlpha('moona', 'moon', 0, 0, 'expoOut')
            doTweenAlpha('moonlighta', 'moonlight', 0, 1, 'expoOut')

            for i = 1, #txttags do
                setProperty(txttags[i]..'.color', 0xFFFFFF)
            end


            ----- mei
            doTweenAlpha('meia', 'mei', 1, 1, 'circOut')
            doTweenAlpha('meiea', 'meie', 1, 1, 'circOut')

            doTweenAlpha('mei_blooda', 'mei_blood', 0, 1, 'circOut')
            doTweenAlpha('mei_bloodea', 'mei_bloode', 0, 1, 'circOut')
        end

    end
end


function purchaseSong(id, s, blood)
    if not blood then
        lastRank = getSave('1'..getSave('singer')..' '..songs.act[id-1])
        if (lastRank or 0) < (rankprice[id] or 99) then playSound('ui/locked', .6*getSave('sound')) return end
        if prices[id] * 1000 > getSave('discs') then playSound('ui/locked', .6*getSave('sound')) return end
        tounlockName = songs.act[id]

        setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') - (prices[id]*1000))
    else
        lastRank = getSave('1'..getSave('singer')..' '..songs.act[3*id]) or 0
        if (lastRank or 0) < (rankbloodprice[id] or 99) then playSound('ui/locked', .6*getSave('sound')) return end
        if bloodprices[id] * 1000 > getSave('discs') then playSound('ui/locked', .6*getSave('sound')) return end
        tounlockName = songs.blood[id]

        setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') - (bloodprices[id]*1000))
    end

    

    playSound('ui/buy', getSave('sound'), 'buy')

    
    setTextString('cdt', getDataFromSave('TH2L', 'discs'))

    setProperty('songprice.alpha', 0)
    setProperty('songpricet.alpha', 0)
    setProperty('songpricers.alpha', 0)
    setProperty('songpricer.alpha', 0)

    setDataFromSave('TH2L', 'unlock-'..tounlockName, true)

    updateInfo(getDataFromSave('TH2L', 'singer'))
    setProperty('songcc'..s..'.visible', false)

    setProperty('songfx'..s..'.alpha', 1)
    doTweenAlpha('asongfx'..s, 'songfx'..s, 0, 1, 'expoOut')


    doTweenAlpha('asongprice', 'songprice', 0, 0.5, 'expoOut')
    doTweenAlpha('asongpricet', 'songpricet', 0, 0.5, 'expoOut')
    doTweenAlpha('asongpricers', 'songpricers', 0, 0.5, 'expoOut')
    doTweenAlpha('asongpricer', 'songpricer', 0, 0.5, 'expoOut')

    doTweenX('songprice', 'songprice', 909, 0.5, 'expoOut')
    doTweenX('songpricet', 'songpricet', 909 + 50, 0.5, 'expoOut')
    doTweenX('songpricers', 'songpricers', 909 + 97, 0.5, 'expoOut')
    doTweenX('songpricer', 'songpricer', 909 + 97, 0.5, 'expoOut')
end





function orderAnim(anim)
    if anim == 1 then -- OPEN MENU
        menuid = 1; playSound('ui/open', getDataFromSave('TH2L', 'sound'), 'open')

        setProperty('ord_mode.flipX', false)
        setTextColor('ord_mode1', '181821')
        setTextColor('ord_mode2', 'FFFFFF')

        doTweenZoom('camOtherZ', 'camOther', 1.04, 0.5, 'expoOut')

        tweenObj('a','ord_bg',0.7,0.5,'expoOut')
        tweenObj('y','ord_tit',33,0.5,'backOut'); tweenObj('a','ord_tit',1,0.5,'expoOut')
        tweenObj('y','ord_titx',55,0.5,'backOut'); tweenObj('a','ord_titx',1,0.5,'expoOut')
        tweenObj('y','ord_desc',125,0.5,'backOut'); tweenObj('a','ord_desc',1,0.5,'expoOut')

        tweenObj('y','ord_back',57,0.5,'expoOut'); tweenObj('a','ord_back',1,0.5,'expoOut')
        tweenObj('y','ord_iback',57,0.5,'expoOut'); tweenObj('a','ord_iback',1,0.5,'expoOut')

        tweenObj('y','ord_rest',57,0.5,'expoOut'); tweenObj('a','ord_rest',1,0.5,'expoOut')
        tweenObj('y','ord_irest',57,0.5,'expoOut'); tweenObj('a','ord_irest',1,0.5,'expoOut')

        setProperty('ord_back.angle', -90); tweenObj('ang', 'ord_back', 0, 0.4, 'backOut')
        setProperty('ord_rest.angle', -90); tweenObj('ang', 'ord_rest', 0, 0.4, 'backOut')

        tweenObj('a','ord_mode',1,0.5,'expoOut'); tweenObj('y','ord_mode',584,0.5,'expoOut')
        tweenObj('a','ord_mode1',1,0.5,'expoOut'); tweenObj('y','ord_mode1',590,0.5,'expoOut')
        tweenObj('a','ord_mode2',1,0.5,'expoOut'); tweenObj('y','ord_mode2',590,0.5,'expoOut')

        tweenObj('a','ord_seiko',1,0.5,'expoOut'); tweenObj('y','ord_seiko',500,0.5,'expoOut')

        for i = 0, 3 do
            -- ord lock
            setProperty('ord_lock'..i..'.y', 157 + (213*math.floor(i/2)) + 33)
            tweenObj('y','ord_lock'..i,156.5 + (213*math.floor(i/2)),0.5,'elasticOut')

            setProperty('ord_lock'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_lock'..i,0,0.5,'elasticOut')

            tweenObj('a','ord_lock'..i,1,0.5,'expoOut')

            orderInfo(i, 1)
            -- ord
            setProperty('ord_'..i..'.y', 157 + (213*math.floor(i/2)) - 33)
            tweenObj('y','ord_'..i,157 + (213*math.floor(i/2)),0.5,'elasticOut')

            setProperty('ord_'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_'..i,0,0.5,'elasticOut')

            tweenObj('a','ord_'..i,1,0.5,'expoOut')


            tweenObj('a','ord_name'..i,1,0.5,'expoOut')
            tweenObj('a','ord_desc'..i,1,0.5,'expoOut')

            -- ordp
            tweenObj('a','ord_p'..i,1,0.5,'expoOut')

            setProperty('ord_p'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_p'..i,0,0.5,'elasticOut')

            -- ords
            tweenObj('a','ord_s'..i,1,0.5,'expoOut')

            scaleObject('ord_s'..i, gs+0.1,gs+0.1,false)
            tweenObj('s','ord_s'..i,gs,0.5,'elasticOut')
                
            -- ordkey
            tweenObj('a','ord_key'..i,1,0.5,'expoOut')

            scaleObject('ord_s'..i, 0,0,false)
            tweenObj('s','ord_key'..i,1,0.5,'expoOut')
                

            tweenObj('a','ord_but'..i,1,0.5,'expoOut')

            scaleObject('ord_but'..i, 0,0,false)
            tweenObj('s','ord_but'..i,gs,0.5,'elasticOut')


            tweenObj('a','ord_butt'..i,1,0.5,'expoOut')

            scaleObject('ord_butt'..i, 0,0, false)
            tweenObj('s','ord_butt'..i,1,0.5,'elasticOut')
        end

    elseif anim == 2 then -- SWITCH TO NORMAL ORDERS
        for i = 0, 3 do
            orderInfo(i, 1)

            local plus = (588*(i%2))
            local anim = 53
            setProperty('ord_'..i..'.x', 52 + plus +anim)
            tweenObj('x', 'ord_'..i, 52 + plus, 0.4, 'expoOut')

            setProperty('ord_name'..i..'.x', 353 + plus +anim)
            tweenObj('x', 'ord_name'..i, 353 + plus, 0.4, 'expoOut')

            setProperty('ord_desc'..i..'.x', 366 + plus +anim)
            tweenObj('x', 'ord_desc'..i, 366 + plus, 0.4, 'expoOut')

            setProperty('ord_p'..i..'.alpha', 1); setProperty('ord_s'..i..'.alpha', 1)
            setProperty('ord_2p'..i..'.alpha', 0); setProperty('ord_2s'..i..'.alpha', 0)

            setProperty('ord_p'..i..'.x', 80 + plus +anim)
            tweenObj('x', 'ord_p'..i, 80 + plus, 0.4, 'expoOut')

            setProperty('ord_s'..i..'.x', 87 + plus +anim)
            tweenObj('x', 'ord_s'..i, 87 + plus, 0.4, 'expoOut')

            setProperty('ord_key'..i..'.x', 287 + plus +anim)
            tweenObj('x', 'ord_key'..i, 287 + plus, 0.4, 'expoOut')

            setProperty('ord_but'..i..'.x', 98 + plus +anim);
            tweenObj('x', 'ord_but'..i, 98 + plus, 0.4, 'expoOut')

            setProperty('ord_butt'..i..'.x', 101 + plus +anim);
            tweenObj('x', 'ord_butt'..i, 101 + plus, 0.4, 'expoOut')

            --

            setProperty('ord_'..i..'.angle', getRandomFloat(-5,5))
            tweenObj('ang','ord_'..i,0,0.5,'elasticOut')

            setProperty('ord_p'..i..'.angle', getRandomFloat(-5,5))
            tweenObj('ang','ord_p'..i,0,0.5,'elasticOut')

            scaleObject('ord_s'..i, gs+0.1,gs+0.1, false)
            tweenObj('s','ord_s'..i,gs,0.5,'elasticOut')

            scaleObject('ord_s'..i, 0,0, false)
            tweenObj('s','ord_key'..i,1,0.5,'expoOut')
        end

    elseif anim == 3 then -- SWITCH TO SOLO ORDERS

        for i = 0, 3 do
            orderInfo(i, 2)

            local plus = (588*(i%2))
            local anim = -53
            setProperty('ord_'..i..'.x', 52 + plus +anim)
            tweenObj('x', 'ord_'..i, 52 + plus, 0.4, 'expoOut')

            setProperty('ord_name'..i..'.x', 353 + plus +anim)
            tweenObj('x', 'ord_name'..i, 353 + plus, 0.4, 'expoOut')

            setProperty('ord_desc'..i..'.x', 366 + plus +anim)
            tweenObj('x', 'ord_desc'..i, 366 + plus, 0.4, 'expoOut')

            setProperty('ord_p'..i..'.alpha', 0); setProperty('ord_s'..i..'.alpha', 0)
            setProperty('ord_2p'..i..'.alpha', 1); setProperty('ord_2s'..i..'.alpha', 1)

            setProperty('ord_2p'..i..'.x', 80 + plus +anim)
            tweenObj('x', 'ord_2p'..i, 80 + plus, 0.4, 'expoOut')

            setProperty('ord_2s'..i..'.x', 87 + plus +anim)
            tweenObj('x', 'ord_2s'..i, 87 + plus, 0.4, 'expoOut')

            setProperty('ord_key'..i..'.x', 287 + plus +anim)
            tweenObj('x', 'ord_key'..i, 287 + plus, 0.4, 'expoOut')

            setProperty('ord_but'..i..'.x', 98 + plus +anim);
            tweenObj('x', 'ord_but'..i, 98 + plus, 0.4, 'expoOut')

            setProperty('ord_butt'..i..'.x', 101 + plus +anim);
            tweenObj('x', 'ord_butt'..i, 101 + plus, 0.4, 'expoOut')

            --

            setProperty('ord_'..i..'.angle', getRandomFloat(-5,5))
            tweenObj('ang','ord_'..i,0,0.5,'elasticOut')

            setProperty('ord_2p'..i..'.angle', getRandomFloat(-5,5))
            tweenObj('ang','ord_2p'..i,0,0.5,'elasticOut')

            scaleObject('ord_2s'..i, gs+0.1,gs+0.1, false)
            tweenObj('s','ord_2s'..i,gs,0.5,'elasticOut')

            scaleObject('ord_s'..i, 0,0, false)
            tweenObj('s','ord_key'..i,1,0.5,'expoOut')
        end

    elseif anim == 0 then -- CLOSE MENU
        menuid = 0; playSound('ui/close', getDataFromSave('TH2L', 'sound'), 'close')

        doTweenZoom('camOtherZ', 'camOther', 1, 0.5, 'expoOut')

        tweenObj('a','ord_bg',0,0.5,'expoOut')
        tweenObj('y','ord_tit',0,0.5,'expoOut'); tweenObj('a','ord_tit',0,0.5,'expoOut')
        tweenObj('y','ord_titx',58-33,0.5,'expoOut'); tweenObj('a','ord_titx',0,0.5,'expoOut')
        tweenObj('y','ord_desc',125-33,0.5,'expoOut'); tweenObj('a','ord_desc',0,0.5,'expoOut')

        tweenObj('y','ord_back',57-33,0.5,'expoOut'); tweenObj('a','ord_back',0,0.5,'expoOut')
        tweenObj('y','ord_iback',57-33,0.5,'expoOut'); tweenObj('a','ord_iback',0,0.5,'expoOut')

        tweenObj('y','ord_rest',57-33,0.5,'expoOut'); tweenObj('a','ord_rest',0,0.5,'expoOut')
        tweenObj('y','ord_irest',57-33,0.5,'expoOut'); tweenObj('a','ord_irest',0,0.5,'expoOut')

        tweenObj('a','ord_mode',0,0.5,'expoOut'); tweenObj('y','ord_mode',584+33,0.5,'expoOut')
        tweenObj('a','ord_mode1',0,0.5,'expoOut'); tweenObj('y','ord_mode1',590+33,0.5,'expoOut')
        tweenObj('a','ord_mode2',0,0.5,'expoOut'); tweenObj('y','ord_mode2',590+33,0.5,'expoOut')

        tweenObj('a','ord_seiko',0,0.5,'expoOut'); tweenObj('y','ord_seiko',500+33,0.5,'expoOut')

        for i = 0, 3 do
            -- ord lock
            tweenObj('y','ord_lock'..i,156.5 + (213*math.floor(i/2)) - 33,0.5,'elasticOut')

            setProperty('ord_lock'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_lock'..i,0,0.5,'elasticOut')

            tweenObj('a','ord_lock'..i,0,0.5,'expoOut')

            -- ord
            tweenObj('y','ord_'..i,157 + (213*math.floor(i/2)) + 33,0.5,'elasticOut')

            setProperty('ord_'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_'..i,0,0.5,'elasticOut')

            tweenObj('a','ord_'..i,0,0.5,'expoOut')

            cancelTween('ord_name'..i..'a'); cancelTween('ord_desc'..i..'a')
            setProperty('ord_name'..i..'.alpha', 0)
            setProperty('ord_desc'..i..'.alpha', 0)

            -- ordp
            tweenObj('a','ord_p'..i,0,0.5,'expoOut')

            setProperty('ord_p'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_p'..i,0,0.5,'elasticOut')

            tweenObj('a','ord_2p'..i,0,0.5,'expoOut')

            setProperty('ord_2p'..i..'.angle', getRandomFloat(-10,10))
            tweenObj('ang','ord_2p'..i,0,0.5,'elasticOut')

            -- 
            tweenObj('a','ord_s'..i,0,0.5,'expoOut')
            tweenObj('s','ord_s'..i,0,0.5,'expoOut')

            tweenObj('a','ord_2s'..i,0,0.5,'expoOut')
            tweenObj('s','ord_2s'..i,0,0.5,'expoOut')

            -- ordkey
            tweenObj('a','ord_key'..i,0,0.5,'expoOut')
            tweenObj('s','ord_key'..i,0,0.5,'expoOut')

            tweenObj('a','ord_but'..i,0,0.5,'expoOut')
            tweenObj('s','ord_but'..i,0,0.5,'expoOut')

            tweenObj('a','ord_butt'..i,0,0.5,'expoOut')
            tweenObj('s','ord_butt'..i,0,0.5,'expoOut')
        end
    end

    if (getProperty('ord_1.visible') or getProperty('ord_2.visible') or
        getProperty('ord_3.visible') or getProperty('ord_0.visible')) then

        playSound('inventory', 0.6 * getDataFromSave('TH2L', 'sound'), 'inv')
        playSound('ui/slide', 0.9 * getDataFromSave('TH2L', 'sound'), 'slide')
        playSound('switch'..getRandomInt(0,2), 0.3 * getDataFromSave('TH2L', 'sound'), 'switch')
        setSoundPitch('inv', getRandomFloat(1, 1.15))
        setSoundPitch('switch', getRandomFloat(1, 1.15))
        setSoundPitch('slide', getRandomFloat(1, 1.15))

    end
end


function orderInfo(id,mode)
    if mode == 1 then
        modeinfo = getDataFromSave('TH2L', 'commonOrder'..id+1)
        modetable = order.allcommon
        setTextString('ord_key'..id, '+'..getDataFromSave('TH2L', 'commonKeys'..id+1))
    else
        modeinfo = getDataFromSave('TH2L', 'soloOrder'..id+1)
        modetable = order.solo
        setTextString('ord_key'..id, '+'..getDataFromSave('TH2L', 'soloKeys'..id+1))
    end

    orderbool = modeinfo ~= ''

    setProperty('ord_'..id..'.visible', orderbool)
    setProperty('ord_name'..id..'.visible', orderbool)
    setProperty('ord_desc'..id..'.visible', orderbool)
    setProperty('ord_p'..id..'.visible', orderbool)
    setProperty('ord_s'..id..'.visible', orderbool)
    setProperty('ord_2p'..id..'.visible', orderbool)
    setProperty('ord_key'..id..'.visible', orderbool)
    setProperty('ord_but'..id..'.visible', orderbool)
    setProperty('ord_butt'..id..'.visible', orderbool)
    

    for j = 1,#modetable do
        if modeinfo:find(modetable[j], 1, true) ~= nil then
            setTextString('ord_name'..id, dialogTable['name_'..modetable[j]])
            setTextString('ord_desc'..id, dialogTable['desc_'..modetable[j]])
        end
    end

end

















--   CUSTOM FUNC

function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs, false)
    updateHitbox(tag)
    setProperty(tag .. '.antialiasing', true)
    if tag == 'cursor' then
        addLuaSprite(tag, true)
    else
        addLuaSprite(tag)
    end

    txtorder = getObjectOrder(tag)
end

function makeAnim(tag, dir, x, y)
    makeAnimatedLuaSprite(tag, dir, x, y); addLuaSprite(tag)
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs, false)
    updateHitbox(tag)
    setProperty(tag .. '.antialiasing', true)

    txtorder = getObjectOrder(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other')
    setTextFormat(tag, 
        {
        size = s,                 -- font size
        font = 'righteous.ttf',          -- font file
        borderQuality = 20,       -- border quality (only setTextFormat)
        }, w, x, y)
    setTextBorder(tag, 0)
    setProperty(tag .. '.antialiasing', true)
    --setTextBorderQuality(tag, 10)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function tweenObj(type, obj, target, time, ease)
    if type == 'x' then
        doTweenX(obj..type, obj, target, time, ease)
    elseif type == 'y' then
        doTweenY(obj..type, obj, target, time, ease)
    elseif type == 'ang' then
        doTweenAngle(obj..type, obj, target, time, ease)
    elseif type == 'a' then
        doTweenAlpha(obj..type, obj, target, time, ease)
    elseif type == 's' then
        startTween(obj..type, obj..'.scale', {x = target, y = target}, time, {ease = ease})
    end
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


function indexOf(array, value)
    for i, v in pairs(array) do
        if v == value then
            return i
        end
    end
    return nil
end


-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end
