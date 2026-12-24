pos = {
    x = 1200, y1 = 580, y2 = 630,
}

function onCreate()
    sprite()

    doTweenY('petd', 'pet', pos.y2, 2, 'sineInOut')

    setProperty('pet.angle', -5)
    doTweenAngle('petad', 'pet', 0, 3, 'sineInOut')

    doTweenX('petx', 'pet', pos.x+getRandomFloat(-6,6), 3, 'sineInOut')

    ------------
    petTraits()
end

function onTweenCompleted(t)
    if t == 'petd' then
        doTweenY('petu', 'pet', pos.y1, 2.5, 'sineInOut')
    elseif t == 'petu' then
        doTweenY('petd', 'pet', pos.y2, 2.5, 'sineInOut')
    end

    if t == 'petad' then
        doTweenAngle('petau', 'pet', -7, 2.5, 'sineInOut')
    elseif t == 'petau' then
        doTweenAngle('petad', 'pet', 0, 2.5, 'sineInOut')
    end

    if t == 'petx' then
        doTweenX('petx', 'pet', pos.x+getRandomFloat(-6,6), 2.5, 'sineInOut')
    end
end

function onTimerCompleted(t)
    if t == 'petSingerHeal' and loadedSongName ~= 'practice' and not getVar('stopGame') then
        if difficultyName ~= 'COOP' and loadedSongName ~= 'arena' then
            callOnLuas('healChar', {'singer', 1})
        else
            callOnLuas('healChar', {getVar('characterActive'), 1})
        end
    end
end





function petTraits()
    if getSave('pet') == 'bonzer' then
        callOnLuas('modStats', {'dmg', 0.4})
        callOnLuas('modStats', {'maxhp', 2})

    elseif getSave('pet') == 'silverine' then
        runTimer('petSingerHeal', 20, 999999)

    elseif getSave('pet') == 'maia' then
        setVar('maxSwitches', getVar('maxSwitches')-1)
        setVar('switches', getVar('maxSwitches')); runTimer('switches', .5)

        callOnLuas('modStats', {'parryTime', 0.2})

    elseif getSave('pet') == 'speedz' then
        callOnLuas('modStats', {'maxhp', 3})
        setVar('keyBonus', 1)

    elseif getSave('pet') == 'erazor' then
        setVar('criticVal', getVar('criticVal')+0.5)
        setProperty('songSpeed', getProperty('songSpeed')+0.4)

    elseif getSave('pet') == 'neru' then
        setVar('criticProb', getVar('criticProb')+5)
        callOnLuas('modStats', {'dmg', 0.2})

    elseif getSave('pet') == 'kanxz' then
        setVar('maxSwitches', getVar('maxSwitches')+1)
        setVar('switches', getVar('maxSwitches')); runTimer('switches', .5)

        callOnLuas('modStats', {'maxhp', -2})

    elseif getSave('pet') == 'thedoor' then
        callOnLuas('modStats', {'dmg', 0.6})
        callOnLuas('modStats', {'vuln', 0.5})

    elseif getSave('pet') == 'toazt' then
        callOnLuas('modStats', {'maxhp', 2})
    end
end



function petPet()
    callOnLuas('flashObj', {'pet', 'soft'})
    scaleObject('pet', .9, 1.15, false)
    callOnLuas('tween', {'s', 'pet', 1, .5, 'elasticOut'})


    playSound('pet/'..(getSave('pet') or 'bonzer'), .6*getSave('sound'), 'pet')

    if getSave('pet') == 'kanxz' then
        setSoundPitch('pet', getRandomFloat(.6,1.7))
    end
end

function sprite()
    makeAnimatedLuaSprite('pet', 'pets/'..(getSave('pet') or 'bonzer'), pos.x, pos.y1); addLuaSprite('pet')
    addAnimationByPrefix('pet', 'idle', 'idle', getRandomInt(6,9))
    setProperty('pet.antialiasing', false)
end

------------
function getSave(save) return getDataFromSave('TH2L', save) end