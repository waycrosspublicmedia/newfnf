local intensity = 1

function onEvent(eventName, value1, value2, strumTime)
    if eventName == 'vcsportingbump' then
        if value1 ~= '' then
        intensity = value1
        else
            intensity = 1
        end
        setPropertyFromGroup("strumLineNotes", 0, 'x', defaultOpponentStrumX0*intensity+20)
        setPropertyFromGroup("strumLineNotes", 0, 'angle', 40*intensity)
        setPropertyFromGroup("strumLineNotes", 1, 'x', defaultOpponentStrumX1*intensity-20)
        setPropertyFromGroup("strumLineNotes", 1, 'angle', -40*intensity)
        setPropertyFromGroup("strumLineNotes", 2, 'x', defaultOpponentStrumX2*intensity+20)
        setPropertyFromGroup("strumLineNotes", 2, 'angle', 40*intensity)
        setPropertyFromGroup("strumLineNotes", 3, 'x', defaultOpponentStrumX3*intensity-20)
        setPropertyFromGroup("strumLineNotes", 3, 'angle', -40*intensity)
        setPropertyFromGroup("strumLineNotes", 4, 'x', defaultPlayerStrumX0*intensity+20)
        setPropertyFromGroup("strumLineNotes", 4, 'angle', 40*intensity)
        setPropertyFromGroup("strumLineNotes", 5, 'x', defaultPlayerStrumX1*intensity-20)
        setPropertyFromGroup("strumLineNotes", 5, 'angle', -40*intensity)
        setPropertyFromGroup("strumLineNotes", 6, 'x', defaultPlayerStrumX2*intensity+20)
        setPropertyFromGroup("strumLineNotes", 6, 'angle', 40*intensity)
        setPropertyFromGroup("strumLineNotes", 7, 'x', defaultPlayerStrumX3*intensity-20)
        setPropertyFromGroup("strumLineNotes", 7, 'angle', -40*intensity)
        for i = 0,7 do
            noteTweenAngle("note"..i, i, 0, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex0", 0, defaultOpponentStrumX0, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex1", 1, defaultOpponentStrumX1, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex2", 2, defaultOpponentStrumX2, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex3", 3, defaultOpponentStrumX3, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex4", 4, defaultPlayerStrumX0, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex5", 5, defaultPlayerStrumX1, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex6", 6, defaultPlayerStrumX2, stepCrochet*0.001*8, "expoOut")
            noteTweenX("notex7", 7, defaultPlayerStrumX3, stepCrochet*0.001*8, "expoOut")
        end
    end
end