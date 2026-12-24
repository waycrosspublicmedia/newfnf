function onMoveCamera(char)
    if char == 'bf' or char == 'boyfriend' then
        setProperty('defaultCamZoom', 0.5)
    elseif char == 'dad' or char == 'opponent' then
        setProperty('defaultCamZoom', 0.43)
    end
end