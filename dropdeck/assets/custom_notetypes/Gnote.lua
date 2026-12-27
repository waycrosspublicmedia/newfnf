local colo = {'red','blue','green'}
function opponentNoteHit(id, dir, NT)
    if NT == 'Gnote' then
        for i = 1,3 do
            if not gfSection then
                setProperty('dad.colorTransform.'..colo[i]..'Offset', 255)
                setProperty('dad.colorTransform.'..colo[i]..'Multiplier', -200)
                setProperty('iconP2.colorTransform.'..colo[i]..'Offset', 255)
                setProperty('iconP2.colorTransform.'..colo[i]..'Multiplier', -200)


            else
                if curStep < 1472 then
                    setProperty('Sam.colorTransform.'..colo[i]..'Offset', 255)
                    setProperty('Sam.colorTransform.'..colo[i]..'Multiplier', -200)
                else
                    setProperty('SamS.colorTransform.'..colo[i]..'Offset', 255)
                    setProperty('SamS.colorTransform.'..colo[i]..'Multiplier', -200)
                end
                setProperty('iconP3.colorTransform.'..colo[i]..'Offset', 255)
                setProperty('iconP3.colorTransform.'..colo[i]..'Multiplier', -200)

            end
        end

        cancelTimer('invoff')
        runTimer('invoff',0.1)
    end
end


function onTimerCompleted(t)
    if t == 'invoff' then
        for i = 1,3 do
            setProperty('dad.colorTransform.'..colo[i]..'Offset', 0)
            setProperty('dad.colorTransform.'..colo[i]..'Multiplier', 1)
            setProperty('iconP2.colorTransform.'..colo[i]..'Offset', 0)
            setProperty('iconP2.colorTransform.'..colo[i]..'Multiplier', 1)

            if curStep < 1472 then
                setProperty('Sam.colorTransform.'..colo[i]..'Offset', 0)
                setProperty('Sam.colorTransform.'..colo[i]..'Multiplier', 1)
            else
                setProperty('SamS.colorTransform.'..colo[i]..'Offset', 0)
                setProperty('SamS.colorTransform.'..colo[i]..'Multiplier', 1)
            end

            setProperty('iconP3.colorTransform.'..colo[i]..'Offset', 0)
            setProperty('iconP3.colorTransform.'..colo[i]..'Multiplier', 1)
        end
    end
end