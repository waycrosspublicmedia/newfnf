function onEvent(n,v1,v2)
    if n == 'coolzoomreversa' then
        doTweenZoom('zoonsjsjshze', 'camGame', 0.7, 1, 'expoOut')
        setProperty('defaultCamZoom', 0.7)

        runTimer('jajajsjs', 0.3)
    end
end


function onTimerCompleted(tag)
    if tag == 'jajajsjs' then
        doTweenZoom('zoonsjsjshze', 'camGame', 1.2, 0.4, 'backIn')
        setProperty('defaultCamZoom', 1.2)
    end
end