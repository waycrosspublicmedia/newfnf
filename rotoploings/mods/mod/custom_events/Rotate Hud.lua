function onEvent(eventName, value1, value2) --code by ADA
    if eventName == 'Rotate Hud' then
        
        setProperty('camGame.angle', value1)
        doTweenAngle('HUDTween2222222', 'camGame', 0, value2, EaseOut)

        triggerEvent('Spin Notes', 0.05, 'ok')

        doTweenZoom('fucker', 'camGame', getProperty('defaultCamZoom') + 0.07, 0.05, EaseOut)

end
end

function onTweenComplete(tag)
	if tag == 'fucker' then
	doTweenZoom('fucker2', 'camGame', 1, 0.15, backOut)
	end

    return tag
end