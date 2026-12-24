function onStepHit()
    if curStep == 128 then
        thing(0)
    elseif curStep == 192 then
        thing(2)
    elseif curStep == 256 then
        thing(0)
    elseif curStep == 274 then --
        thing('p', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 288 then
        thing(0); zoom(1.1, 1, 'expoOut')
    elseif curStep == 306 then --
        thing('p', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 320 then
        thing(0); zoom(1.1, 1, 'expoOut')
    elseif curStep == 352 then
        thing(2)
    elseif curStep == 384 then
        thing(1); zoom(1.2, 2, 'expoOut')
    elseif curStep == 448 then
        thing(2); zoom(1.3, 5, 'sineInOut')

    elseif curStep == 768 then
        thing(0); zoom(1.2, 1, 'expoOut')
    elseif curStep == 832 then
        thing(2); zoom(1.2, 4, 'circIn')
    elseif curStep == 896 then --
        thing('e', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 928 then --
        thing('p', true); zoom(1.25, 1, 'expoOut')
    elseif curStep == 960 then --
        thing('e', true); zoom(1.3, 1, 'expoOut')
    elseif curStep == 992 then
        thing(2); zoom(1.1, 4, 'circIn')
    elseif curStep == 1018 then
        thing(1)

    elseif curStep == 1152 then --
        thing('e', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 1184 then --
        thing('p', true); zoom(1.25, 1, 'expoOut')
    elseif curStep == 1216 then --
        thing('e', true); zoom(1.25, 1, 'expoOut')
    elseif curStep == 1248 then --
        thing('p', true); zoom(1.25, 1, 'expoOut')

    elseif curStep == 1408 then --
        thing('p', true)
    elseif curStep == 1440 then --
        thing('e', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 1472 then
        thing(2)
    elseif curStep == 1504 then
        thing(0)
    elseif curStep == 1568 then
        thing(2); zoom(1.2, 1, 'expoOut')
    elseif curStep == 1600 then
        thing(0)
    elseif curStep == 1632 then
        thing(1)

    elseif curStep == 1816 then
        thing(2); zoom(1.2, 15, 'sineInOut')
    elseif curStep == 1978 then
        thing(1)

    elseif curStep == 2214 then --
        thing('p', true)
    elseif curStep == 2232 then --
        thing('e', true); zoom(1.2, 1, 'expoOut')
    elseif curStep == 2256 then --
        thing('p', true)
    elseif curStep == 2264 then
        thing(0)
    elseif curStep == 2282 then
        thing(2); zoom(1.2, 1, 'expoOut')

    elseif curStep == 2376 then
        thing(2)
    elseif curStep == 2424 then
        thing(1); zoom(1.2, 1, 'expoOut')
    elseif curStep == 2464 then
        thing(2)
    end
end


function zoom(z, t, s)
    callOnLuas('thZoom', {z, t, s})
end

function thing(v, b)
    if not b then
        triggerEvent('cameraMode', v)
    else
        callOnLuas('instaFocus', {v})
    end
end