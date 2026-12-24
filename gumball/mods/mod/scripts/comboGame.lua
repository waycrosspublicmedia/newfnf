local st = true
local comboOffset = {0, 0}

function onCountdownStarted()
    setObjectOrder('noteGroup', getObjectOrder('uiGroup') + 92)
    setObjectOrder('comboGroup', getObjectOrder('boyfriendGroup') + 4)
    if version >= '1.0.0' then
        setProperty('comboGroup.camera', instanceArg('camGame'), false, true)
    else
        setObjectCamera('comboGroup','camGame')
    end
    setScrollFactor('comboGroup', 0.7, 0.7)

    comboOffset[1] = getPropertyFromClass('backend.ClientPrefs', 'data.comboOffset[0]')
    comboOffset[2] = getPropertyFromClass('backend.ClientPrefs', 'data.comboOffset[1]')
end

function goodNoteHit(_, _, _, s)
    st = false 
    runTimer('sh', 0.4)
    
    local char = gfNote and 'gf' or 'boyfriend'
    local charGroup = char .. 'Group'

    callMethod('comboGroup.setPosition', {
        getProperty(charGroup .. '.x') + comboOffset[1] - 50,
        getProperty(charGroup .. '.y') + comboOffset[2] + 50
    })
end

function onTimerCompleted(t) 
    if t == 'sh' then st = true end 
end

function lerp(a, b, t) 
    return a + (b - a) * t 
end
