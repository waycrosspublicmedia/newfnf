local modcharts = true
local defaultX = []
local defaultY = []

function onCreatePost()
    for strum = 0,7 do
        table.insert(defaultX,getPropertyFromGroup('strumLineNotes',strum,'x'))
        table.insert(defaultY,getPropertyFromGroup('strumLineNotes',strum,'y'))
    end
end

function onEvent(name, value1, value2)
	if name == 'NoteDown' then
        --NOTAS OPP
        for Notes = 0,3 do
            setPropertyFromGroup('strumLineNotes',Notes,'y',getPropertyFromGroup('strumLineNotes',Notes,'y')+30)
            noteTweenY('noteTweenY'..Notes, Notes, defaultY[(Notes%4) + 1], 0.4, 'quantIn')
            setPropertyFromGroup('strumLineNotes',Notes+4,'y',getPropertyFromGroup('strumLineNotes',Notes+4,'y')+30)
            noteTweenY('noteTweenY'..Notes+4, Notes+4, defaultY[(Notes+4%4) + 1], 0.4, 'quantIn')
        end
	end
end