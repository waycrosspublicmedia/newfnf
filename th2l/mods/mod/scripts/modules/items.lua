removeItems = {}
used = {}

function useItem(n, slot)

    if not getVar('allowItems') then return end

    a = getVar('characterActive')
    order = getSave('curOrder')

    for i = 1, #used do
        if used[i] == slot then return end
    end


    if n == 'cookie' then
        if order ~= 'noheal' then
            callOnLuas('healChar', {a, 5})
            playSound('eat', .7*getSave('sound'), 'eat')
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'cake' then
        if getVar(a..'HP') < getVar(a..'MaxHP') and order ~= 'noheal' then
            callOnLuas('healChar', {a, getVar(a..'MaxHP') - getVar(a..'HP')})
            playSound('eat', .7*getSave('sound'), 'eat')
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'ice' then
        if order ~= 'noheal' then
            runTimer('iceCreamHeal', 1)
            ice = 7
            playSound('eat', .7*getSave('sound'), 'eat')
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'juice' then
        if not getVar(a..'Revive') then
            setVar(a..'Revive', true); callOnLuas('coloredVignetteFX', {0xFFFF00, .5})
            playSound('drink', .7*getSave('sound'), 'drink')
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'mic' then
        if not mic then
            mic = true
            playSound('mic', .7*getSave('sound'), 'mic')
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'mint' then
        if not getVar('itemMint') and getVar('enableFight') then
            callOnLuas('coloredVignetteFX', {0xFFFFFF, .3})
            setVar('itemMint', true)
            runTimer('itemMint', 7)
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'energy' then
        if getVar('itemSoda') == 1 then
            callOnLuas('coloredVignetteFX', {0x00FFFF, .3})
            setVar('itemSoda', 2)
            runTimer('itemSoda', 7)
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'poison' then
        poison = poison + 10
        runTimer('poisonDamage', .5)

    elseif n == 'shield' then
        if not luaSpriteExists('shield') then
            makeShield()
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end

    elseif n == 'chili' then
        if getVar('itemChili') == 1 then
            callOnLuas('coloredVignetteFX', {0xFF6600, .3})

            setVar('itemChili', 1.2)
            startTween('playbackTwn', 'game', {playbackRate = getVar('extraPlayback')+getVar('itemChili')}, 1, {ease = 'expoOut'})
            
            runTimer('chiliHurt', .5, 35)
            runTimer('itemChili', 16)
        else
            playSound('ui/locked', getSave('sound'), 'locked')
            return
        end
    end

    if loadedSongName ~= 'arena' then
        setVar('OVERKILL', false)
        setVar('itemsUsed', getVar('itemsUsed')+1)

        table.insert(used, slot)
        table.insert(removeItems, slot)
        callOnLuas('itemAnim', {slot})
        playSound('inventory', .5*getSave('sound'), 'inv')
    end
end


function emptyItems()
    if #removeItems > 0 then
        for i = 1, #removeItems do
            setSave('slot'..removeItems[i], 'empty')
        end
    end
end

mic = false
function goodNoteHit(id, dir, type, long)
    if getVar('stopGame') or long then return end

    if mic or getVar('itemChili') ~= 1 then
        setVar('enemyHP', getVar('enemyHP')-1)
    end
end

poison = 0
function onTimerCompleted(t)
    if getVar('stopGame') then return end

    if t == 'itemChili' then
        setVar('itemChili', 1)
        startTween('playbackTwn', 'game', {playbackRate = getVar('extraPlayback')+getVar('itemChili')}, 2, {ease = 'circOut'})
    end

    if t == 'chiliHurt' then
        setVar('enemyHP', getVar('enemyHP')-2)
    end


    if t == 'itemSoda' then
        setVar('itemSoda', 1)
    end

    if t == 'itemMint' then
        setVar('itemMint', false)
    end

    if t == 'poisonDamage' then
        poison = poison - 1

        playAnim('enemy', 'hurt', true)

        setProperty('enemy.colorTransform.redOffset', 110)
        setProperty('enemy.colorTransform.blueOffset', 160)
        startTween('enemyPoison', 'enemy.colorTransform', {redOffset = 0, blueOffset = 0}, 1.5, {ease = 'circOut'})


        setVar('enemyHP', getVar('enemyHP')-10)
        playSound('poison', .8*getSave('sound'), 'poison'); setSoundPitch('poison', getRandomFloat(.9,1.1))
        callOnLuas('coloredVignetteFX', {0xDD00FF, .3})

        if poison > 1 then
            runTimer('poisonDamage', .5)
        end
    end


    if t == 'iceCreamHeal' then
        local s = getVar('singerHP') < getVar('singerMaxHP')
        local f = getVar('fighterHP') < getVar('fighterMaxHP')

        if s then callOnLuas('healChar', {'singer', 1}) end
        if f then callOnLuas('healChar', {'fighter', 1}) end

        ice = ice - 1

        if ice > 0 and (s or f) then runTimer('ice', 1) end
    end


    if t == 'shieldShake' and luaSpriteExists('shield') then
        local x = getProperty('shield.x')+getRandomFloat(-1,1)
        local y = getProperty('shield.y')+getRandomFloat(-1,1)

        
        setProperty('shield.x', math.min(1000+10-120, math.max(1000-10-120, x)))
        setProperty('shield.y', math.min(400+20, math.max(400-20, y)))
        setProperty('shield.angle', getRandomFloat(-1,1))
    end
end




function makeShield()
    playSound('shield', getSave('sound'), 'shield')

    makeLuaSprite('shield', 'shield', 900, 400); addLuaSprite('shield'); setBlendMode('shield', 'add')
    setProperty('shield.antialiasing', false)

    callOnLuas('flashObj', {'shield'})
    scaleObject('shield', .8, 1.2, true)
    callOnLuas('tween', {'s', 'shield', 1, .5, 'elasticOut'})

    runTimer('shieldShake', .1, 9999999)
end

-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end