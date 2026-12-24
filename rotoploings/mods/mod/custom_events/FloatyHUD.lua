function onEvent(name, value1, value2)
    if name == 'FloatyHUD' then
        if value1 == "aysicedricsiiii" or value1 == "on" then
            doTweenX('hudX1', 'camHUD', -30, 2.2, 'sineInOut')
            doTweenY('hudY1', 'camHUD', -15, 3, 'sineInOut')
            doTweenAngle('hudRotate1', 'camHUD', -2, 2.5, 'sineInOut')
        end
    if value1 == "perdialbebe" or value1 == "off" then
        cancelTween('hudRotate1')
        cancelTween('hudRotate2')
        cancelTween('hudY1')
        cancelTween('hudX1')
        cancelTween('hudY2')
        cancelTween('hudX2')
        doTweenX('hudX3', 'camHUD', 0, 1, 'sineInOut')
        doTweenY('hudY3', 'camHUD', 0, 1, 'sineInOut')
	    doTweenAngle('hudRotate3', 'camHUD', 0, 1, 'sineInOut')
    end
    end
end
function onTweenCompleted(tag)
    if tag == 'hudRotate1' then
		doTweenAngle('hudRotate2', 'camHUD', 2, 2.5, 'sineInOut')
    elseif tag == 'hudRotate2' then
	doTweenAngle('hudRotate1', 'camHUD', -2, 2.5, 'sineInOut')
    end
	if tag == 'hudY1' then
		doTweenY('hudY2', 'camHUD', 8, 3, 'sineInOut')
    elseif tag == 'hudY2' then
	    doTweenY('hudY1', 'camHUD', -20, 3, 'sineInOut')
    end
	if tag == 'hudX1' then
        doTweenX('hudX2', 'camHUD', -30, 2.9, 'sineInOut')
    elseif tag == 'hudX2' then
    	doTweenX('hudX1', 'camHUD', 20, 2.9, 'sineInOut')
    end
end