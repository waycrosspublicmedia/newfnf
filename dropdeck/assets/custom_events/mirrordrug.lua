local angletime = 0
local xtime = 0
local ytime = 0

function onEvent(eventName, value1, value2, strumTime)
    if eventName == 'mirrordrug' and string.lower(value1) == 'on' then
        mirrordrug = 1
    end
    if eventName == 'mirrordrug' and string.lower(value1) == 'off' then
        mirrordrug = 0
        doTweenX("mirrorshadeangle2", "nada", 0, 0.1, 'linear')
        doTweenX("mirrorshadeangle2hud", "nadahud", 0, 0.1, 'linear')
        doTweenX("mirrorshadex2", "nada1", 0, 0.1, 'linear')
        doTweenX("mirrorshadex2hud", "nada1hud", 0, 0.1, 'linear')
        doTweenX("mirrorshadey2", "nada2", 0, 0.1, 'linear')
        doTweenX("mirrorshadey2hud", "nada2hud", 0, 0.1, 'linear')
    end
end

function onUpdate(elapsed)
    if mirrordrug == 1 then
    randomspeed = getRandomFloat(1, 1.1)
    randomspeedx = getRandomFloat(0.0126, 0.014)
    randomspeedy = getRandomFloat(0.0126, 0.014)
    if angletime == 0 or angletime >= 2 then
        angleleft = 0
    end
    if angletime <= -2 then 
        angleleft = 1
    end
    if angleleft == 1 then
    angletime = -1 + angletime + randomspeed
    else
        angletime = 1 + angletime - randomspeed
    end
    if xtime == 0 or xtime >= 0.025 then
        xleft = 0
    end
    if xtime <= -0.025 then 
        xleft = 1
    end
    if xleft == 1 then
    xtime = -0.0125 + xtime + randomspeedx
    else
        xtime = 0.0125 + xtime - randomspeedx
    end
    if ytime == 0 or ytime >= 0.025 then
        yleft = 1
    end
    if ytime <= -0.025 then 
        yleft = 0
    end
    if yleft == 1 then
    ytime = 0.0125 + ytime - randomspeedy
    else
        ytime = -0.0125 + ytime + randomspeedy
    end
    doTweenX("mirrorshadeangle2", "nada", angletime, 1, 'linear')
    doTweenX("mirrorshadeangle2hud", "nadahud", angletime, 1, 'linear')
    doTweenX("mirrorshadex2", "nada1", xtime, 1, 'linear')
    doTweenX("mirrorshadex2hud", "nada1hud", xtime, 1, 'linear')
    doTweenX("mirrorshadey2", "nada2", ytime, 1, 'linear')
    doTweenX("mirrorshadey2hud", "nada2hud", ytime, 1, 'linear')
end
end