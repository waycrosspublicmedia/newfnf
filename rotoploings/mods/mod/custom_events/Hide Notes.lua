function onEvent(event, value1, value2)
    if event == 'Hide Notes' then
        local target = value1 and value1:lower() or 'both'
        
        local direction, durationStr = value2:match("([^,]+),%s*([^,]+)")
        direction = direction and direction:lower() or 'out'
        local duration = tonumber(durationStr) or 0.4
        
        local startNote = 0
        local endNote = 3
        
        if target == 'bf' then
            startNote = 4
            endNote = 7
        elseif target == 'both' then
            startNote = 0
            endNote = 7
        end
        
        local targetAlpha = 1
        if direction == 'out' then
            targetAlpha = 0
        end
        
        for i = startNote, endNote do
            cancelTween('hideNotesStrum'..i)
            doTweenAlpha('hideNotesStrum'..i, 'strumLineNotes.members['..i..']', targetAlpha, duration, 'linear')
        end
        
        for i = 0, getProperty('notes.length') - 1 do
            if target == 'both' or (target == 'dad' and not getPropertyFromGroup('notes', i, 'mustPress')) or (target == 'bf' and getPropertyFromGroup('notes', i, 'mustPress')) then
                setPropertyFromGroup('notes', i, 'alpha', targetAlpha)
            end
        end
    end
end