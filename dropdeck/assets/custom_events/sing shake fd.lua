function onEvent(name, value1, value2)
    if name == 'sing shake fd' then

        songPos = getSongPosition()
		if value1 == '1' then

            function opponentNoteHit(id, noteData, noteType, isSustainNote)
                triggerEvent('Screen Shake', '0.001, 0.001', '0.01, 0.001')
                triggerEvent('Add Camera Zoom', '0.010', '0.005')
            end
        end

        if value1 == "0" then

            function opponentNoteHit(id, noteData, noteType, isSustainNote)
                triggerEvent('Screen Shake', '0, 0', '0, 0')
                triggerEvent('Add Camera Zoom', '0', '0')
            end
        end

        if value1 == "2" then

             function opponentNoteHit(id, noteData, noteType, isSustainNote)
                triggerEvent('Screen Shake', '0.005, 0.005', '0.03, 0.003')
                triggerEvent('Add Camera Zoom', '0.020', '0.005')
            end
        end

        if value1 == "3" then

            function opponentNoteHit(id, noteData, noteType, isSustainNote)
               triggerEvent('Screen Shake', '0.01, 0.01', '0.05, 0.005')
               triggerEvent('Add Camera Zoom', '0.030', '0.01')
           end
       end
    end
end