 local fighter = {
    name = 'seiko',
    dead = false,
    stunned = false,

    max = 30, -- pv maximo
    hp = 30, -- pv
    vuln = .9, -- vulnerabilidad al recibir golpes
    block = 0.6, -- multiplicador al bloquear

    basic = 3, -- ataque basico
    sec = 8, -- ataque secundario

    stunTime = .7,

    coords = { -- coordenadas
        xp = 650,
        xp2 = 1060,
        yp = 340,
    },
    
}

local charAnims = { 'basic', 'double', 'prepare', 'book', 'holding', 'charged', 'special', 'block', 'hurt'}

local player = {
    cooldownTime = 0.08,

    special = 0,
    max = 10,
}

function onCreate()

    tag = 'fighter'

    if not luaSpriteExists('fighter') then
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp, fighter.coords.yp)
    else
        tag = 'fighter2'
        makeAnimatedLuaSprite(tag, 'fighters/' .. fighter.name, fighter.coords.xp2, fighter.coords.yp)
    end
    
    addAnimationByPrefix(tag, 'idle', 'idle', 9, false)
    addAnimationByPrefix(tag, 'afk', 'afk', 9, true)
    addAnimationByPrefix(tag, 'turn', 'turn', 9, true)
    addAnimationByPrefix(tag, 'block2', 'block', 9, false)
    for i = 1, #charAnims do -- FIGHTER ANIMATIONS !!!
        addAnimationByPrefix(tag, charAnims[i], charAnims[i], 9, false)
    end
    setProperty(tag..'.antialiasing', false); addLuaSprite(tag)
    updateHitbox(tag)


    -- variables
    setVar(tag..'Name', 'seiko')
    setVar(tag..'Type', 'atrox'); setVar(tag..'Type2', 'cancel')
    setVar(tag..'Critic', 1)

    setVar(tag..'HP', fighter.max); setVar(tag..'MaxHP', fighter.max)
    setVar(tag..'Stun', false)
    setVar(tag..'Dead', false)

    setVar(tag..'Vuln', fighter.vuln)
    setVar(tag..'Block', fighter.block)

    setVar(tag..'Passive', 0)
    passiveSwitch = false


    -- results

    setVar(tag..'cancels', 0)
    setVar(tag..'DmgDealt', 0)
    setVar(tag..'DmgTake', 0)

end





function onUpdate(elapsed)
    if getVar(tag..'HP') < 7 or passiveSwitch then -- activa la pasiva de seiko al tener menos de 7pv
        setVar(tag..'Passive', .5)
    else
        setVar(tag..'Passive', 0)
    end


    if getProperty(tag..'.animation.curAnim.name') == 'idle' and getProperty(tag..'.animation.curAnim.curFrame') == 3 then
        if getRandomBool(10) then
            playAnim(tag, 'idle', true, false, 0)
        else
            playAnim(tag, 'idle', true, false, 1)
        end
    end
end






function onBasicATK()
    callOnLuas('onCriticProb', {tag})
    ---------
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------

    if getVar('characterActive') ~= tag then return end

    setVar('cooldownTime', 0.08)

    if getProperty(tag..'.animation.name') ~= 'basic' then
        playAnim(tag, 'basic', true)

        if getVar('fighterBar') == 0 then -- special combo
            setVar('fighterBar', 2.5)
        end
    else
        playAnim(tag, 'double', true)

        if getVar('fighterBar') < 10 then -- special combo
            setVar('fighterBar', 5)
        end
    end

    runTimer(tag..'Idle', 1.5)



    if getRandomBool(30) and getDataFromSave('TH2L', 'grunts') then -- SEIKO VOICE
        playSound('char-hits/seiko'..getRandomInt(0,3), getDataFromSave('TH2L', 'sound'))
    end

    playSound('char-hits/hit'..getRandomInt(0,2), 0.7 * getDataFromSave('TH2L', 'sound'), 'seikoHit')
    setSoundPitch('seikoHit', getRandomFloat(0.95, 1.05))
    
    dmgVal = (fighter.basic + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
    dmgVal = dmgVal * (getVar(tag..'Passive') + 1)

    callOnLuas('enemyTakeDMG')
    setVar('enemyHP', getVar('enemyHP') - (dmgVal * getVar(tag..'Critic')))
    callOnLuas('makeIndicator', {dmgVal * getVar(tag..'Critic'), 1})
    setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)
end






function onSecATK()
    ---------
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------

    if getVar('characterActive') ~= tag then return end

    if getProperty(tag..'.animation.name') ~= 'prepare' then
        playAnim(tag, 'prepare', true)
        
        if getDataFromSave('TH2L', 'grunts') then playSound('char-hits/seiko4', getDataFromSave('TH2L', 'sound')) end

        if getVar('fighterBar') == 5 and getVar(tag..'Bar') ~= 10 then 
            setVar('fighterBar', 7.5)
        end
    else
        callOnLuas('onCriticProb', {tag})

        setVar('cooldownTime', 0.11)

        playAnim(tag, 'book', true)
        playSound('char-hits/seiko-book'..getRandomInt(0,2), getDataFromSave('TH2L', 'sound'))

        if getVar('fighterBar') == 7.5 and getVar(tag..'Bar') ~= 10 then
            setVar('fighterBar', 10)
        end

        runTimer(tag..'Idle', 1.5)

        callOnLuas('rankPoints', {1, ''})

        dmgVal = (fighter.sec + getVar('extraDmg')) * getVar('itemSoda') * getVar('itemChili')
        dmgVal = dmgVal * (getVar(tag..'Passive') + 1)

        callOnLuas('enemyTakeDMG')
        setVar('enemyHP', getVar('enemyHP') - (dmgVal * getVar(tag..'Critic')))
        callOnLuas('makeIndicator', {dmgVal * getVar(tag..'Critic'), 1})
        setVar(tag..'DmgDealt', getVar(tag..'DmgDealt')+dmgVal)
    end
end






function onSpecialATK()

    ---------
    if getVar('fighterBar') < 10 then return end
    if getVar('cooldownTime') > 0 then return end -- COOLDOWN
    ---------
    
    if getVar('characterActive') ~= tag then return end

    if getProperty(tag..'.animation.name') ~= 'special' then

        setVar('cooldownTime', .14)

        playAnim(tag, 'special', true)
        playSound('char-hits/seiko-open'..getRandomInt(0,2), getDataFromSave('TH2L', 'sound'))
        setVar('fighterBar', 0);

        runTimer(tag..'Idle', 1.5)
        

                

        setVar('enemyStun', true); playAnim('enemy', 'hurt', true)
        runTimer('unstun-enemy', fighter.stunTime)

        setVar('perfectCancel', true); runTimer('unperfectCancel', .1)

        callOnLuas('onSpecialAnim')

    end



end



function onTimerCompleted(t)
    if t == 'unstun-enemy' then
        setVar('enemyStun', false)
    end

    if t == 'passiveSwitch' then
        passiveSwitch = false
    end

    if t == tag..'Idle' then
        playAnim(tag, 'idle', true)
    end

    if t == tag..'afk' then
        playAnim(tag, 'afk', true)
    end
end



function switchBlock()
    passiveSwitch = true
    cancelTimer('passiveSwitch')
    runTimer('passiveSwitch', 1)
end



function onSwitch()

    if getVar(tag..'Dead') then return end

    cancelTimer(tag..'afk')

    if getVar('characterActive') ~= tag then

        runTimer(tag..'afk', getRandomInt(4,8))
        doTweenX(tag, tag, fighter.coords.xp2, 1, 'expoOut')
    else
        playAnim(tag, 'idle', true)
        doTweenX(tag, tag, fighter.coords.xp, 1, 'expoOut')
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

    elseif t == 'stunTime' then
        fighter.stunTime = fighter.stunTime + v

    elseif t == 'vuln' then
        setVar(tag..'Vuln', getVar(tag..'Vuln')+v)
    end
end
