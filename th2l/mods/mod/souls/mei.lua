local fighter = {
    name = 'mei',
    dead = false,
    stunned = false,

    max = 18, -- pv maximo
    hp = 18, -- pv
    vuln = 1.12, -- vulnerabilidad al recibir golpes
    block = .5, -- multiplicador al bloquear

    basic = 2, -- ataque basico
    ball = 3,
    bomb = 25, 
    rico = 5.3,

    parryTime = 0.1,

    passiveTime = 0,
    passive = 0,

    coords = { -- coordenadas
        xp = 600,
        xp2 = 1010,
        yp = 340,
    },
    
}

local charAnims = { 'basic', 'double', 'hit', 'block', 'hurt'}

local player = {
    cooldownTime = 0.08,

    special = 0,
    max = 10,
}

parrys = 0

basicanimthing = 0

ballcooldown = false
ballup = false
ballOffset = 60 / bpm
canBall = false


function onCreate()
    tag = 'fighter'

    if not luaSpriteExists('fighter') then
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp, fighter.coords.yp)
    else
        tag = 'fighter2'
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp2, fighter.coords.yp)
    end
    
    if loadedSongName ~= 'pyroclastic' then    
        addAnimationByPrefix(tag, 'idle', 'idle', 9, false)
        addAnimationByPrefix(tag, 'afk', 'afk', 6, false)
    else
        addAnimationByPrefix(tag, 'idle', 'alt', 12, false)
        addAnimationByPrefix(tag, 'afk', 'alt', 6, false)
    end
    
    addAnimationByPrefix(tag, 'turn', 'turn', 10, true)
    addAnimationByPrefix(tag, 'block2', 'block', 9, false)
    addAnimationByPrefix(tag, 'prepare', 'prepare', bpm / 25, false)
    for i = 1, #charAnims do -- FIGHTER ANIMATIONS !!!
        addAnimationByPrefix(tag, charAnims[i], charAnims[i], 9, false)
    end
    setProperty(tag..'.antialiasing', false); addLuaSprite(tag)
    updateHitbox(tag)


    -- variables

    setVar(tag..'Name', 'mei')
    setVar(tag..'Type', 'blaze'); setVar(tag..'Type2', 'parry')
    setVar(tag..'Critic', 1)

    setVar(tag..'HP', fighter.max); setVar(tag..'MaxHP', fighter.max)
    setVar(tag..'Bar', 0); setVar(tag..'Need', player.max)
    setVar(tag..'Stun', false)
    setVar(tag..'Dead', false)

    setVar(tag..'Vuln', fighter.vuln)
    setVar(tag..'Block', fighter.block)

    setVar(tag..'Passive', 0)
    passiveSwitch = false

    -- results

    setVar(tag..'parrys', 0)
    setVar(tag..'DmgDealt', 0)
    setVar(tag..'DmgTake', 0)



    setVar('meiMode', 0); setVar('meiRicos', 0)
    setVar('meiBomb_cool', 0); setVar('meiRico_cool', 0)

    ricoSpeed = 2200
    curRicos = {0,0,0}
    ricoTimes = {0,0,0}
    ricoCool = {0,0,0}
    canSec = true

end


function onCreatePost()
    makeLuaSprite('enemyHitbox', '', 580, 540); makeGraphic('enemyHitbox', 100, 300)

    makeLuaSprite('mei_ball', 'fighters/mei-ball', 770, 1100); addLuaSprite('mei_ball', true)
    setProperty('mei_ball.antialiasing', false); setProperty('mei_ball.visible', false);

    makeLuaSprite('mei_bomb', 'fighters/mei-bomb', 750, 1100); addLuaSprite('mei_bomb', true)
    setProperty('mei_bomb.antialiasing', false); setProperty('mei_bomb.visible', false); bombscale = 1.2

    for i = 0,2 do
        makeLuaSprite('mei_rico'..i, 'fighters/mei-rico', 770, 1100); addLuaSprite('mei_rico'..i, true)
        setProperty('mei_rico'..i..'.antialiasing', false); setProperty('mei_rico'..i..'.visible', false);
    end

    makeAnimatedLuaSprite('mei_fx' , 'press', 755, 390); addLuaSprite('mei_fx', true); scaleObject('mei_fx', 1.3, 1.3, true)
    addAnimationByPrefix('mei_fx', 'anim', 'anim', 21, false); playAnim('mei_fx', 'anim', true, false, 7)

    runTimer('glitter-heal', .5)


    for i = 1, 3 do
        makeLuaSprite('bombFX'..i, 'textures/diamond', 500, 540); addLuaSprite('bombFX'..i, true)
        scaleObject('bombFX'..i, 4, 4); setProperty('bombFX'..i..'.alpha', 0)

        makeLuaSprite('_bombFX'..i, 'textures/circle', 500, 540); addLuaSprite('_bombFX'..i, true)
        scaleObject('_bombFX'..i, 4, 4); setProperty('_bombFX'..i..'.alpha', 0)
    end
end




function onUpdate(elapsed)

     if getProperty(tag..'.animation.curAnim.name') == 'idle' and getProperty(tag..'.animation.finished') then
        if getRandomBool(10) then
            playAnim(tag, 'idle', true, false, 0)
        else
            playAnim(tag, 'idle', true, false, 1)
        end
    end

    if getProperty(tag..'.animation.curAnim.name') == 'afk' and getProperty(tag..'.animation.finished') then
        if getRandomBool(10) then
            playAnim(tag, 'afk', true, false, 0)
        else
            playAnim(tag, 'afk', true, false, 1)
        end
    end
   


    setProperty('mei_ball.angle', getProperty('mei_ball.angle') + 20)
    setProperty('mei_bomb.angle', getProperty('mei_bomb.angle') + 20)
    for i = 0,2 do setProperty('mei_rico'..i..'.angle', getProperty('mei_rico'..i..'.angle') + 20) end

    if getVar('meiBomb_cool') > 0 then
        setVar('meiBomb_cool', getVar('meiBomb_cool') - elapsed)
    end


    for i = 0,2 do

        if getVar('stopGame') then
            ricoTimes[i+1] = 0
            curRicos[i+1] = 0
            setProperty('mei_rico'..i..'.visible', false)
        end

        if ricoCool[i+1] > 0 then
            ricoCool[i+1] = ricoCool[i+1] - elapsed
        end

        if curRicos[i+1] == 1 then
            if getProperty('mei_rico'..i..'.x') < 100 then
                setProperty('mei_rico'..i..'.velocity.x', (ricoSpeed + getRandomInt(0,300)))
                if not getDataFromSave('TH2L', 'reducedmove') then cameraShake('game', 0.005, 0.02) end
            end

            if getProperty('mei_rico'..i..'.y') < 200 then
                setProperty('mei_rico'..i..'.velocity.y', (ricoSpeed + getRandomInt(0,300)))
                if not getDataFromSave('TH2L', 'reducedmove') then cameraShake('game', 0.005, 0.02) end
            end

            if getProperty('mei_rico'..i..'.x') > 1800 then
                setProperty('mei_rico'..i..'.velocity.x', - (ricoSpeed + getRandomInt(0,300)))
                if not getDataFromSave('TH2L', 'reducedmove') then cameraShake('game', 0.005, 0.02) end
            end

            if getProperty('mei_rico'..i..'.y') > 900 then
                setProperty('mei_rico'..i..'.velocity.y', - (ricoSpeed + getRandomInt(0,300)))
                if not getDataFromSave('TH2L', 'reducedmove') then cameraShake('game', 0.005, 0.02) end
            end
        end

        if objectsOverlap('mei_rico'..i, 'enemyHitbox') and ricoCool[i+1] < 0.1 and not getVar('stopGame') then

            dmgVal = (fighter.rico + getVar('extraDmg') * (fighter.passive + 1)) * getVar('itemSoda') * getVar('itemChili')
            callOnLuas('enemyTakeDMG')
            setVar('enemyHP', getVar('enemyHP') - dmgVal)
            callOnLuas('makeIndicator', {dmgVal, 1})
            setVar('enemyParry', true); runTimer('unparry', 0.1)

            callOnLuas('rankPoints', {.5, ''})
            setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)

            playSound('ricoBallHit', getDataFromSave('TH2L', 'sound'), 'ricohit')
            setSoundPitch('ricohit', getRandomFloat(1, 1.06))

            scaleObject('mei_rico'..i, 1.7, 1.7, false)
            startTween('mei_rico'..i, 'mei_rico'..i..'.scale', {x = 1, y = 1}, .7, {ease = 'expoOut'})

            callOnLuas('flashObj', {'mei_rico'..i})



            ricoCool[i+1] = 1
            ricoTimes[i+1] = ricoTimes[i+1] - 1

            if ricoTimes[i+1] == 0 then
                curRicos[i+1] = 0
                setProperty('mei_rico'..i..'.visible', false)
            end
        end
    end
end

function switchBlock()
    setVar(tag..'Passive', 1)
end










function onBasicATK()

    ---------
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------

    if getVar('characterActive') ~= tag then return end

    callOnLuas('enemyTakeDMG')

    if getRandomBool(30) and getDataFromSave('TH2L', 'grunts') then -- MEI VOICE
        playSound('charSFX/mei/'..getRandomInt(0,4), getDataFromSave('TH2L', 'sound'), 'meiGrunt')
        setSoundPitch('meiGrunt', getRandomFloat(1.03,1.07))
    end

    if getProperty('mei_ball.y') < 450 and getProperty('mei_ball.visible') then -- BALL

        runTimer('meiballhitcount', 0.01)

        playAnim(tag, 'hit', true)
        playSound('charSFX/mei/ball', .7 * getDataFromSave('TH2L', 'sound'))
        setProperty('mei_ball.visible', false)
        cancelTween('mei_ball'); cancelTween('mei_ball2'); cancelTween('mei_ballsc'); cancelTween('mei_balla')

        setVar('enemyParry', true); runTimer('unparry', fighter.parryTime) -- PARRY

        scaleObject('mei_fx', 1.3, 1.3, true)
        playAnim('mei_fx', 'anim', true); canSec = true


        dmgVal = (fighter.ball) * getVar('itemSoda') * getVar('itemChili')




    elseif getProperty('mei_bomb.y') < 450 and getProperty('mei_bomb.visible') then -- BOMB

        runTimer('meibombhitcount', 0.01)

        callOnLuas('flashFX', {true})
        callOnLuas('camShake', {100})
        setVar('meiBomb_cool', 4)
        onSpecialATK()

        playAnim(tag, 'hit', true)
        playSound('solarBomb', getDataFromSave('TH2L', 'sound'))
        setProperty('mei_bomb.visible', false)
        cancelTween('mei_bomb'); cancelTween('mei_bomb2'); cancelTween('mei_bombsc'); cancelTween('mei_bomba')

        bombFX()

        setVar('enemyParry', true); runTimer('unparry', fighter.parryTime) -- PARRY

        scaleObject('mei_fx', 1.5, 1.5, true)
        playAnim('mei_fx', 'anim', true); canSec = true

        dmgVal = (fighter.bomb + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')




    elseif getProperty('mei_rico0.y') < 450 and getProperty('mei_rico0.visible') and curRicos[1] == 0 then -- RICO 1

        runTimer('meimultihitcount', 0.01)

        onSpecialATK()

        ricoTimes[1] = 4
        curRicos[1] = 1
        setProperty('mei_rico0.velocity.x', -ricoSpeed)
        setProperty('mei_rico0.velocity.y', ricoSpeed)

        playAnim(tag, 'hit', true)
        playSound('charSFX/mei/ball', .8 * getDataFromSave('TH2L', 'sound'))
        cancelTween('mei_rico0'); cancelTween('mei_rico02'); cancelTween('mei_rico0sc'); cancelTween('mei_rico0a')

        setVar('enemyParry', true); runTimer('unparry', fighter.parryTime) -- PARRY

        scaleObject('mei_fx', 1.3, 1.3, true)
        playAnim('mei_fx', 'anim', true); canSec = true

        dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')

    elseif getProperty('mei_rico1.y') < 450 and getProperty('mei_rico1.visible') and curRicos[2] == 0 then -- RICO 2

        runTimer('meimultihitcount', 0.01)

        ricoTimes[2] = 4
        curRicos[2] = 1
        setProperty('mei_rico1.velocity.x', -ricoSpeed)
        setProperty('mei_rico1.velocity.y', ricoSpeed)

        playAnim(tag, 'hit', true)
        playSound('charSFX/mei/ball', .8 * getDataFromSave('TH2L', 'sound'))
        cancelTween('mei_rico1'); cancelTween('mei_rico12'); cancelTween('mei_rico1sc'); cancelTween('mei_rico1a')

        setVar('enemyParry', true); runTimer('unparry', fighter.parryTime) -- PARRY

        playAnim('mei_fx', 'anim', true); canSec = true

        dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')

    elseif getProperty('mei_rico2.y') < 450 and getProperty('mei_rico2.visible') and curRicos[3] == 0 then -- RICO 3

        runTimer('meimultihitcount', 0.01)

        ricoTimes[3] = 4
        curRicos[3] = 1
        setProperty('mei_rico2.velocity.x', -ricoSpeed)
        setProperty('mei_rico2.velocity.y', ricoSpeed)

        playAnim(tag, 'hit', true)
        playSound('charSFX/mei/ball', .8 * getDataFromSave('TH2L', 'sound'))
        cancelTween('mei_rico2'); cancelTween('mei_rico22'); cancelTween('mei_rico2sc'); cancelTween('mei_rico2a')

        setVar('enemyParry', true); runTimer('unparry', fighter.parryTime) -- PARRY

        playAnim('mei_fx', 'anim', true); canSec = true

        dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')





    else -- BASIC

        if getProperty(tag..'.animation.name') ~= 'basic' then
            playAnim(tag, 'basic', true)
        elseif getProperty(tag..'.animation.name') == 'basic' then
            playAnim(tag, 'double', true)
        end

        dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
    end

    setVar('cooldownTime', .1)

    playSound('charSFX/mei/hit'..getRandomInt(0,3), .24 * getDataFromSave('TH2L', 'sound'), 'meiHit')
    setSoundPitch('meiHit', getRandomFloat(.95, 1.05))

    callOnLuas('onCriticProb', {tag})
    
    setVar('enemyHP', getVar('enemyHP') - (dmgVal * getVar(tag..'Critic')))
    callOnLuas('makeIndicator', {dmgVal * getVar(tag..'Critic'), 1})
    setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)

    if dmgVal > fighter.bomb and getVar(tag..'Critic') == 2.5 then
        callOnLuas('rankPoints', {20, 'p_critic', 0xFF717F})
    end

    runTimer(tag..'Idle', 1.5)
end






function onSecATK()

    ---------
    if not canSec then return end -- COOLDOWN
    ---------

    if getVar('characterActive') ~= tag then return end

    if getVar('meiMode') == 0 then

        if getProperty('mei_ball.visible') == true then return end

        playSound('charSFX/mei/throw', .6 * getDataFromSave('TH2L', 'sound'), 'ballThrow')
        setSoundPitch('ballThrow', getRandomFloat(.95, 1.05))

        setProperty('mei_ball.visible', true); canSec = false

        setProperty('mei_ball.y', 1100); scaleObject('mei_ball', .7, 1.6, false)

        doTweenY('mei_ball', 'mei_ball', 400, ballOffset, 'expoOut')
        startTween('mei_ballsc', 'mei_ball.scale', {x = 1, y = 1}, ballOffset, {ease = 'expoOut'})

    elseif getVar('meiMode') == 1 then

        if getProperty('mei_bomb.visible') or getVar('meiBomb_cool') > 0 then return end

        playSound('charSFX/mei/throw', 0.6 * getDataFromSave('TH2L', 'sound'), 'ballThrow')
        setSoundPitch('ballThrow', getRandomFloat(.75, .85))

        setProperty('mei_bomb.visible', true); canSec = false

        setProperty('mei_bomb.y', 1100); scaleObject('mei_bomb', .7, 1.6, false)

        doTweenY('mei_bomb', 'mei_bomb', 400, ballOffset, 'expoOut')
        startTween('mei_bombsc', 'mei_bomb.scale', {x = bombscale, y = bombscale}, ballOffset, {ease = 'expoOut'})

    elseif getVar('meiMode') == 2 then

        if getProperty('mei_rico0.visible') or getProperty('mei_rico2.visible') then return end

        setVar('meiRicos', 0)
        runTimer('mei_rico_throw', .01)

    else

        return

    end

    playAnim(tag, 'prepare', true, true)
    runTimer(tag..'Idle', 2.5)
end






function onSpecialATK()

    if getVar('characterActive') ~= tag then return end

    if getVar('meiMode') == 0 and getVar('meiBomb_cool') < 0.1 then
        -- si el modo es "base" y puede usar la "bomba"
        setVar('meiMode', 1) -- cambia a "bomba"
        playSound('charSFX/mei/mode1', 0.8 * getDataFromSave('TH2L', 'sound'), 'mode')

    elseif (getVar('meiMode') == 1 and not getProperty('mei_rico0.visible') and not getProperty('mei_rico2.visible')) or (getVar('meiMode') == 0 and getVar('meiBomb_cool') > 0 and not getProperty('mei_rico0.visible') and not getProperty('mei_rico2.visible')) then
        -- (si el modo es "bomba" y puede usar los triples) o (si el modo es "base" y no puede usar la "bomba")
        setVar('meiMode', 2) -- cambia a "triple"
        playSound('charSFX/mei/mode2', 0.8 * getDataFromSave('TH2L', 'sound'), 'mode')

    elseif getVar('meiMode') == 2 or (getVar('meiMode') == 1 and getProperty('mei_rico0.visible') or getProperty('mei_rico2.visible')) then
        -- si el modo es "triple" o si el modo es "bomba" y no puede usar los "triples"
        setVar('meiMode', 0) -- cambia a "base"
        playSound('charSFX/mei/mode0', 0.8 * getDataFromSave('TH2L', 'sound'), 'mode')

    end

    callOnLuas('onSpecialAnim')
end



function onTimerCompleted(tagt)

    if tagt == 'glitter-heal' then
        if getVar(tag..'Passive') == 1 and getVar(tag..'HP') < getVar(tag..'MaxHP') then
            callOnLuas('healChar', {tag, 1})

            setVar(tag..'Passive', 0)
        end

        runTimer('glitter-heal', .5)
    end

    if tagt == 'unstun-enemy' then
        setVar('enemyStun', false)
    end

    if tagt == 'mei_rico_throw' and getVar(tag..'HP') > 0 then
        local rico = getVar('meiRicos')

        setProperty('mei_rico'..rico..'.visible', true)
        playAnim(tag, 'prepare', false)

        playSound('charSFX/mei/throw', 0.6 * getDataFromSave('TH2L', 'sound'), 'ballThrow')
        setSoundPitch('ballThrow', getRandomFloat(1.15, 1.4))

        setProperty('mei_rico'..rico..'.velocity.x', 0); setProperty('mei_rico'..rico..'.velocity.y', 0)
        setProperty('mei_rico'..rico..'.x', 770)
        setProperty('mei_rico'..rico..'.y', 1100); scaleObject('mei_rico'..rico, .7, 1.6, false)

        doTweenY('mei_rico'..rico, 'mei_rico'..rico, 400, ballOffset, 'expoOut')
        startTween('mei_rico'..rico..'sc', 'mei_rico'..rico..'.scale', {x = 1, y = 1}, ballOffset, {ease = 'expoOut'})

        if getVar('meiRicos') < 2 then
            canSec = false
            setVar('meiRicos', getVar('meiRicos') + 1)
            runTimer('mei_rico_throw', .3)
        end

    end


    if tagt == 'unparry' then setVar('enemyParry', false) end
end


function makeIndicator(thing, idk)
    if thing == 'parry' then
        parrys = parrys + 1

        if parrys >= 5 then
            parrys = 0
            setVar(tag..'Passive', 1)
        end
    end
end

function onTweenCompleted(tag)
    if tag == 'mei_ball' then
        doTweenY('mei_ball2', 'mei_ball', 1100, ballOffset - 0.1, 'expoIn')
        startTween('mei_ballsc', 'mei_ball.scale', {x = 0.6, y = 1.6}, ballOffset - 0.1, {ease = 'expoIn'})
    end

    if tag == 'mei_ball2' then canSec = true; setProperty('mei_ball.visible', false) end



    if tag == 'mei_bomb' then
        doTweenY('mei_bomb2', 'mei_bomb', 1100, ballOffset - 0.1, 'expoIn')
        startTween('mei_bombsc', 'mei_bomb.scale', {x = 0.6, y = 1.6}, ballOffset - 0.1, {ease = 'expoIn'})
    end

    if tag == 'mei_bomb2' then canSec = true; setProperty('mei_bomb.visible', false) end


    for i = 0,2 do
        if tag == 'mei_rico'..i then
            doTweenY('mei_rico'..i..'2', 'mei_rico'..i, 1100, ballOffset - 0.1, 'expoIn')
            startTween('mei_rico'..i..'sc', 'mei_rico'..i..'.scale', {x = 0.6, y = 1.6}, ballOffset - 0.1, {ease = 'expoIn'})
        end

        if tag == 'mei_rico'..i..'2' then 
            if i == 2 then canSec = true end
            setProperty('mei_rico'..i..'.visible', false) end
    end
end

function onBlock()
    if getVar('characterActive') == tag then
        if getProperty(tag..'.animation.name') ~= 'block' then
            playAnim(tag, 'block', true)
        end
    end
end


function onSwitch()

    if getVar(tag..'Dead') then return end

    if getVar('characterActive') ~= tag then

        if getVar('enableFight') and loadedSongName ~= 'arena' then
            playAnim(tag, 'idle', true)
        elseif not getVar('enableFight') or loadedSongName == 'arena' then
            playAnim(tag, 'afk', true)
        end

        doTweenX(tag, tag, fighter.coords.xp2, 1, 'expoOut')
    else
        playAnim(tag, 'idle', true)
        doTweenX(tag, tag, fighter.coords.xp, 1, 'expoOut')
    end

end



function modStats(t, v)
    if t == 'maxhp' then
        setVar(tag..'MaxHP', getVar(tag..'MaxHP')+v)
        setVar(tag..'HP', getVar(tag..'HP')+v)

    elseif t == 'block' then
        setVar(tag..'Block', getVar(tag..'Block')+v)

    elseif t == 'dmg' then
        fighter.basic = fighter.basic + v

    elseif t == 'parryTime' then
        fighter.parryTime = fighter.parryTime + v

    elseif t == 'vuln' then
        setVar(tag..'Vuln', getVar(tag..'Vuln')+v)
    end
end




function bombFX()
    for i = 1, 3 do
        setProperty('bombFX'..i..'.x', 500); setProperty('bombFX'..i..'.y', 540)
        scaleObject('bombFX'..i, 3, 3, false); setProperty('bombFX'..i..'.alpha', 1)

        startTween('sbombFX'..i, 'bombFX'..i..'.scale', {x = 0, y = 0}, getRandomFloat(.3,.5), {ease = 'circIn'})
        doTweenX('xbombFX'..i, 'bombFX'..i, getProperty('bombFX'..i..'.x')-getRandomInt(-170,170), getRandomFloat(.4,1), 'circOut')
        doTweenY('ybombFX'..i, 'bombFX'..i, getProperty('bombFX'..i..'.y')-getRandomInt(-170,170), getRandomFloat(.4,1), 'circOut')
        doTweenAngle('angbombFX'..i, 'bombFX'..i, getProperty('bombFX'..i..'.angle')-getRandomInt(-170,170), 1, 'linear')
        doTweenAlpha('abombFX'..i, 'bombFX'..i, 0, getRandomFloat(.3,.5), 'circIn')

        setProperty('_bombFX'..i..'.x', 500); setProperty('_bombFX'..i..'.y', 540)
        scaleObject('_bombFX'..i, 3, 3, false); setProperty('_bombFX'..i..'.alpha', 1)

        if i == 1 then
            startTween('s_bombFX'..i, '_bombFX'..i..'.scale', {x = 5.5, y = 5.5}, .7, {ease = 'circOut'})
            doTweenAlpha('a_bombFX'..i, '_bombFX'..i, 0, .6, 'linear')
        else
            startTween('s_bombFX'..i, '_bombFX'..i..'.scale', {x = 0, y = 0}, getRandomFloat(.3,1), {ease = 'circIn'})
            doTweenX('x_bombFX'..i, '_bombFX'..i, getProperty('_bombFX'..i..'.x')-getRandomInt(-170,170), getRandomFloat(.4,1), 'circOut')
            doTweenY('y_bombFX'..i, '_bombFX'..i, getProperty('_bombFX'..i..'.y')-getRandomInt(-170,170), getRandomFloat(.4,1), 'circOut')
            doTweenAlpha('a_bombFX'..i, '_bombFX'..i, 0, getRandomFloat(.3,.5), 'circIn')
        end
    end

end

