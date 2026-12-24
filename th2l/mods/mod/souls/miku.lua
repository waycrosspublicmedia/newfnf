local fighter = {
    name = 'miku',
    dead = false,
    stunned = false,

    max = 25, -- pv maximo
    hp = 25, -- pv
    vuln = 1, -- vulnerabilidad al recibir golpes
    block = 0.4, -- multiplicador al bloquear

    basic = 3, -- ataque basico
    sec = 4,
    star = 6, -- ataque especial

    stunTime = .5,

    notes = 6,
    heal = 2,

    coords = { -- coordenadas
        xp = 600,
        xp2 = 1010,
        yp = 340,
    },
    
}

local charAnims = {'0dir', '1dir', '2dir', '3dir', 'basic', 'double', 'recharge', 'block', 'hurt', 'hit', '2hit'}

local player = {
    cooldownTime = .08,

    special = 0,
    max = 3,
}

basicanimthing = 0

function onCreate()

    tag = 'fighter'

    if not luaSpriteExists('fighter') then
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp, fighter.coords.yp)
    else
        tag = 'fighter2'
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp2, fighter.coords.yp)
    end

    addAnimationByPrefix(tag, 'idle', 'idle', 9, true)
    addAnimationByPrefix(tag, 'miss', 'miss', 9, true)
    addAnimationByPrefix(tag, 'afk', 'idle', 9, true)
    addAnimationByPrefix(tag, 'turn', 'idle', 9, true)
    addAnimationByPrefix(tag, 'block2', 'block', 9, false)
    addAnimationByPrefix(tag, 'end', 'end', 11, false)
    addAnimationByPrefix(tag, 'cancel', 'cancel', 11, false)
    for i = 1, #charAnims do -- FIGHTER ANIMATIONS !!!
        addAnimationByPrefix(tag, charAnims[i], charAnims[i], 9, false)
    end
    setProperty(tag..'.antialiasing', false); addLuaSprite(tag)
    updateHitbox(tag)


    -- variables

    setVar(tag..'Name', 'miku')
    setVar(tag..'Type', 'glacial'); setVar(tag..'Type2', 'cancel')
    setVar(tag..'Critic', 1)

    setVar(tag..'HP', fighter.max); setVar(tag..'MaxHP', fighter.max)
    setVar(tag..'Stun', false)
    setVar(tag..'Dead', false)

    setVar(tag..'Vuln', fighter.vuln)
    setVar(tag..'Block', fighter.block)

    setVar(tag..'Passive', 0)
    passiveSwitch = false
    mikuNotes = 0

    -- results

    setVar(tag..'cancels', 0)
    setVar(tag..'DmgDealt', 0)
    setVar(tag..'DmgTake', 0)

end





function onUpdate()
    if getVar('stopGame') then return end

    if mikuNotes > 70 or passiveSwitch then
        setVar(tag..'Passive', 0.5)
    else
        setVar(tag..'Passive', 0)
    end
end

function switchBlock()
    passiveSwitch = true
    cancelTimer('passiveSwitch')
    runTimer('passiveSwitch', 1)
end






heal = 0
function goodNoteHit(id, dir, type, long)

    if getVar('stopGame') then return end

    if getVar('fighterSing') then --------------------- FIGHTER SING
        if getProperty(tag..'.animation.name') == 'block' then return end

        if not long then
            playAnim(tag, dir..'dir', true)

            -- coins
            setVar('coins', getVar('coins') + .15)

            -- HEAL
            heal = heal + 1
            if heal > fighter.notes then
                heal = 0

            -- HEAL FIGHTER
                callOnLuas('healChar', {'fighter', fighter.heal})
            end
        end

        if long and getProperty(tag..'.animation.name') ~= dir..'dir' then
            playAnim(tag, dir..'dir', true)
        end

        runTimer(tag..'Idle', 0.5)


    else ------------------------------------------ FIGHTER SING


        if getVar('characterActive') == 'singer' then
            if not long then
                mikuNotes = mikuNotes + 1

                if mikuNotes > 70 then
                    cancelTimer(tag..'Idle'); runTimer(tag..'Idle', 1)
                    playAnim('fighter', dir..'dir', true)
                end
            end
        end
    end
end


function noteMiss(id, dir, type, long)
    if getProperty(tag..'.animation.name') == 'block' then return end
    if getVar(tag..'Dead') or getVar('stopGame') or long then return end

    mikuNotes = 0

    if getVar('fighterSing') then

        setVar(tag..'HP', getVar(tag..'HP') - 2)
        setVar('OVERKILL', false)

        if getRandomBool(50) then
            playSound('missnote1', getDataFromSave('TH2L','sound'), 'missnote1')
            setSoundPitch('missnote1', getRandomFloat(0.95, 1.05))
        end

        if getProperty(tag..'.animation.name') ~= 'miss' then
            playAnim(tag, 'miss', true)
        end

    end
end



function onBasicATK()
    ---------
    if getVar('cooldownTime') > 0 or getVar('innerStun') then return end -- COOLDOWN
    ---------

    if getVar('characterActive') ~= tag then return end

    if getVar('fighterBar') < 10 then -- special combo

        setVar('cooldownTime', .1)

        if getProperty(tag..'.animation.name') ~= 'basic' then
            playAnim(tag, 'basic', true)
        else
            playAnim(tag, 'double', true)
        end

        playSound('char-hits/hit'..getRandomInt(0,2), .7 * getDataFromSave('TH2L', 'sound'), 'mikuHit')
        setSoundPitch('mikuHit', getRandomFloat(1.10, 1.25))

        dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
        dmgVal = dmgVal * (getVar(tag..'Passive') + 1)

        callOnLuas('onCriticProb', {tag})

        callOnLuas('enemyTakeDMG')
        setVar('enemyHP', getVar('enemyHP') - (dmgVal * getVar(tag..'Critic')))
        callOnLuas('makeIndicator', {dmgVal * getVar(tag..'Critic'), 1})
        setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)

        if mikuNotes > 70 then
            mikuNotes = mikuNotes - 1
        end

        cancelTimer(tag..'Idle'); runTimer(tag..'Idle', 1)

    else

        runTimer('mikuspecialbasic', .01)

        cancelTimer(tag..'Idle');
        setVar('innerStun', true)
        setVar('cooldownTime', 0.8)
        playAnim(tag, 'end', true, true)
        runTimer('preMikuHit', 0.06)
        setVar('fighterBar', 0); 
        callOnLuas('onSpecialAnim')

    end

    
end






function onSecATK()
    ---------
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------

    if getVar('fighterSing') and getVar('fighterState') ~= 'fight' then return end
    if getVar('characterActive') ~= tag then return end

    setVar('cooldownTime', .07)

    playAnim(tag, 'recharge', true)
    cancelTimer(tag..'Idle'); runTimer(tag..'Idle', 1)

    if getVar('fighterBar') < 10 then -- special combo
        playSound('switch'..getRandomInt(0,2), .4 * getDataFromSave('TH2L', 'sound'), 'mikuRecharge')
        setSoundPitch('mikuRecharge', getRandomFloat(1.30, 1.45))
        setVar('fighterBar', getVar('fighterBar') + 5)
    end
end






function onSpecialATK()
    ---------
    if getVar('fighterBar') < 10 then return end
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------
    
    if getVar('characterActive') ~= tag then return end

    setVar('cooldownTime', .12)
    setVar('fighterBar', 0); callOnLuas('specialBtnAnim')

    playSound('char-hits/miku-taser', getDataFromSave('TH2L', 'sound'), 'mikuHit')
    setSoundPitch('mikuTaser', getRandomFloat(.95, 1.05))
    playAnim(tag, 'cancel', true)

    if not luaSpriteExists('mikustar1') and not luaSpriteExists('mikustar2') and not luaSpriteExists('mikustar3') then
        playSound('char-hits/miku-star', getDataFromSave('TH2L', 'sound') * 0.85, 'mikuStar')
        setSoundPitch('mikuStar', getRandomFloat(.95, 1.1))

        for i = 1, 3 do
            makeAnimatedLuaSprite('mikustar'..i, 'fighters/atk/miku', 870, 200 + (200 * i)); addLuaSprite('mikustar'..i, true)
            addAnimationByPrefix('mikustar'..i, 'idle', 'idle', getRandomInt(16,24), true)
            setProperty('mikustar'..i..'.antialiasing', false)
            doTweenY('mikustary'..i, 'mikustar'..i, getProperty('mikustar'..i..'.y') - (20 * i), 0.3, 'circOut')
            doTweenX('mikustarx'..i, 'mikustar'..i, 800, 0.3, 'circOut')
            doTweenAngle('mikustara'..i, 'mikustar'..i, getRandomFloat(11, 18) * 10, getRandomFloat(0.4,1), 'circOut')
        end
    end

    setVar('enemyStun', true); playAnim('enemy', 'hurt', true)
    runTimer('unstun-enemy', fighter.stunTime)

    setVar('perfectCancel', true); runTimer('unperfectCancel', .1)
    cancelTimer(tag..'Idle'); runTimer(tag..'Idle', 1)

    callOnLuas('onSpecialAnim')
end

function onTweenCompleted(t)
    for i = 1, 3 do
        if t == 'mikustara'..i then
            doTweenY('2mikustary'..i, 'mikustar'..i, 700, 0.6, 'expoIn')
            doTweenX('2mikustarx'..i, 'mikustar'..i, 600, 0.6, 'expoIn')
            doTweenAngle('2mikustara'..i, 'mikustar'..i, getRandomFloat(11, 18) * 30, 0.6, 'expoIn')
        end

        if t == '2mikustara'..i then
            callOnLuas('rankPoints', {1, ''})

            playSound('char-hits/miku-starhit', getDataFromSave('TH2L', 'sound') * 0.8, 'mikuStarHit')
            setSoundPitch('mikuStarHit', getRandomFloat(0.95, 1.1))
            removeLuaSprite('mikustar'..i)

            if mikuNotes > 70 then
                mikuNotes = mikuNotes - 1
            end

            dmgVal = (fighter.star + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
            dmgVal = dmgVal * (getVar(tag..'Passive') + 1)
            dmgVal = dmgVal * getVar(tag..'Critic')

            callOnLuas('enemyTakeDMG')
            setVar('enemyHP', getVar('enemyHP') - dmgVal)
            callOnLuas('makeIndicator', {dmgVal, 1})
            setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)
        end
    end


end

function onTimerCompleted(t, loops)
    if t == 'passiveSwitch' then
        passiveSwitch = false
    end

    if t == tag..'Idle' then
        playAnim(tag, 'idle', true)
    end

    if t == 'unstun-enemy' then
        setVar('enemyStun', false)
    end

    if t == 'preMikuHit' then
        runTimer('mikuHit', .08, 7)
    end

    if t == 'mikuHit' then
        if getProperty(tag..'.animation.name') ~= 'hit' then
            playAnim(tag, 'hit', true)
        else
            playAnim(tag, '2hit', true)
        end

        playSound('char-hits/hit'..getRandomInt(0,2), 0.7 * getDataFromSave('TH2L', 'sound'), 'mikuHit')
        setSoundPitch('mikuHit', getRandomFloat(1.10, 1.25))

        if mikuNotes > 70 then
            mikuNotes = mikuNotes - 1
        end

        dmgVal = (fighter.sec + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
        dmgVal = dmgVal * (getVar(tag..'Passive') + 1)
        dmgVal = dmgVal * getVar(tag..'Critic')

        callOnLuas('enemyTakeDMG')
        setVar('enemyHP', getVar('enemyHP') - dmgVal)
        callOnLuas('makeIndicator', {dmgVal, 1})
        setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)

        if loops == 7 then
            callOnLuas('rankPoints', {.6, ''})
            setVar('innerStun', false)
            runTimer('miku_animEnd', .1)
        end
    end

    if t == 'miku_animEnd' then
        playAnim(tag, 'end', true)
    end

    -- star trail

    if t == 'trailUpdate' then
        createTrailFrame()
    end

    if t == 'initialSpawn' then
        createTrailFrame()
        runTimer('trailUpdate', updateRate, 0)
    end
end

function onSwitch()

    cancelTimer('mikuSingIdle')
    cancelTimer('preMikuHit'); cancelTimer('mikuHit')

    if getVar(tag..'Dead') then return end
    
    if getVar('fighterSing') then

        if getVar('fighterState') == 'sing' then
            setProperty('boyfriend.stunned', false)
        else
            setProperty('boyfriend.stunned', true)
        end
        
        return
    end

    if getVar('characterActive') ~= tag then

        doTweenX(tag, tag, fighter.coords.xp2, 1, 'expoOut')

    else

        setVar('characterActive', tag)
        doTweenX(tag, tag, fighter.coords.xp, 1, 'expoOut')
    end

end


function onBlock()
    cancelTimer('preMikuHit'); cancelTimer('mikuHit')

    if getVar('characterActive') == tag then
        if getProperty(tag..'.animation.name') ~= 'block' then
            playAnim(tag, 'block', true)
        end
    end
end

function fighterHurt()
    setVar('innerStun', false)
    cancelTimer('preMikuHit'); cancelTimer('mikuHit')
end

function onCreatePost()
    if not getDataFromSave('TH2L', 'reducedfx') then
        targetChar = 'mikustar'
        trailAlpha = .4
        tweenDuration = .2
        maxTrailCount = 3
        num = 0
        updateRate = .1
        runTimer('initialSpawn', .12)
    end
end


function createTrailFrame()
    for i = 1,3 do

    startag = targetChar .. i

    if not luaSpriteExists(startag) then return end

    frame = getProperty(startag..'.animation.frameName');
    x = getProperty(startag..'.x');
    y = getProperty(startag..'.y');
    ang = getProperty(startag..'.angle');
    trailTag = startag..'Trail'..num
    if num < maxTrailCount then
        num = num + 1
    else
        num = 0
    end
    makeAnimatedLuaSprite(trailTag, 'fighters/atk/miku', x, y); addLuaSprite(trailTag, true)
    addAnimationByPrefix(trailTag, 'idle', 'idle', 0, false)
    setProperty(trailTag..'.antialiasing', false)
    setProperty(trailTag..'.angle', ang)
    setProperty(trailTag..'.alpha', trailAlpha)
    addLuaSprite(trailTag, false);
    doTweenAlpha('vanish'..trailTag, trailTag, 0, tweenDuration)
    setBlendMode(trailTag, 'add')

    end
end



--------
function modStats(t, v)
    if t == 'maxhp' then
        setVar(tag..'MaxHP', getVar(tag..'MaxHP')+v)
        setVar(tag..'HP', getVar(tag..'HP')+v)

    elseif t == 'block' then
        setVar(tag..'Block', getVar(tag..'Block')+v)

    elseif t == 'dmg' then
        fighter.basic = fighter.basic + v
        fighter.sec = fighter.sec + v
        fighter.star = fighter.star + v

    elseif t == 'stunTime' then
        fighter.stunTime = fighter.stunTime + v

    elseif t == 'vuln' then
        setVar(tag..'Vuln', getVar(tag..'Vuln')+v)
    end
end
