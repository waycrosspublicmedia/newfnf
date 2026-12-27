function onEvent(eventName, value1, value2)
    if eventName == 'mirrorBeatShake' then
        cameraShake('camGame', 0.005, 0.2)
        cameraShake('camHUD', 0.005, 0.2)
    end
end