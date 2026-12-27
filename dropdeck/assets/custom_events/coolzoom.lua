function onEvent(n,v1,v2)
    if n == 'coolzoom' then
        doTweenZoom('zoomeventvalue', 'camGame', 1.15, 1, 'expoOut')
        setProperty('defaultCamZoom', 1)

        runTimer('zoom', 0.3)
    end
end


function onTimerCompleted(tag)
    if tag == 'zoom' then
        doTweenZoom('zoomeventvalue', 'camGame', 0.7, 0.4, 'backIn')
        setProperty('defaultCamZoom', 0.7)
    end
end