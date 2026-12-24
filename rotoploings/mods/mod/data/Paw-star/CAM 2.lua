luaDebugMode = true
local settings = {
    Atm = true,
    Pos = 30,
    Agt = true,
    Ang = 0.4,
    Act = true,
    Zo1 = .048, 
    Zo2 = .06,
    Zo3 = .080,
    Zo4 = .20,
    SPA = 0.3,
    SPZ = 1.0,
    TWE = "sineOut",
    TWN = "sineInOut",
    MUL = 0.5,
    MAL = 0.5,
    MIL = 0.8,
    MAINY = 0.1,
}

local bullshit = {
    SHT = 0,
    BX = 0,
    BY = 0,
    BA = 0,
    DX = 0,
    DY = 0,
    DA = 0,
    BZ = 0,
    DZ = 0,
    Mta = true,
    Tca = true,
    Aca = true,
    ZRU = (settings.Zo1 and settings.Zo2 and settings.Zo3 and settings.Zo4)
}

function onUpdatePost(elapsed)
    local fuckingshit = {
        SHI = settings.Pos,
        SHI2 = settings.Pos * settings.MAINY,
        SHU = settings.Ang,
        SHU2 = settings.Ang * settings.MAINY,
        ZHA = bullshit.ZRU,
        ZHA2 = bullshit.ZRU * settings.MAINY,
    }
 
	XX = (bullshit.BX * (mustHitSection and fuckingshit.SHI or fuckingshit.SHI2)) + (bullshit.DX * (mustHitSection and fuckingshit.SHI2 or fuckingshit.SHI))
	YY = (bullshit.BY * (mustHitSection and fuckingshit.SHI or fuckingshit.SHI2)) + (bullshit.DY * (mustHitSection and fuckingshit.SHI2 or fuckingshit.SHI))
    AA = (bullshit.BA * (mustHitSection and fuckingshit.SHU or fuckingshit.SHU2)) + (bullshit.DA * (mustHitSection and fuckingshit.SHU2 or fuckingshit.SHU))
    ZZ = (bullshit.BZ * (mustHitSection and fuckingshit.ZHA or fuckingshit.ZHA2)) + (bullshit.DZ * (mustHitSection and fuckingshit.ZHA2 or fuckingshit.ZHA))

    if settings.Atm then
        if getProperty("cameraSpeed") > 10 then
            bullshit.SHT = 0.5
        else
            bullshit.SHT = 0.0005 * getProperty("cameraSpeed") * 100
        end
        if bullshit.Mta then
            doTweenX("XXX", "camGame.targetOffset", XX, bullshit.SHT / playbackRate , settings.TWE)
            doTweenY("YYY", "camGame.targetOffset", YY, bullshit.SHT / playbackRate, settings.TWE)
        end
    end
    
    if settings.Agt then
        if bullshit.Aca then
            setProperty('camGame.angle', lerp(getProperty('camGame.angle'), AA, settings.SPA))
        end
    end
    --[[if settings.Act then
        if bullshit.Tca then
            doTweenZoom("ZZZ", "camGame.targetOffset", getProperty("camGame.zoom") + ZZ, settings.SPZ * (stepCrochet / 1000) / playbackRate, settings.TWN)
        end
    end]]
end

function onPause()
    bullshit.Mta = false
    bullshit.Tca = false
    bullshit.Aca = false
end

function onResume()
    bullshit.Mta = true
    bullshit.Tca = true
    bullshit.Aca = true
end

function onTimerCompleted(t)
    if t == 'opp' then
        bullshit.DX = bullshit.DX * (mustHitSection and (settings.MUL * settings.MAINY) or settings.MUL)
        bullshit.DY = bullshit.DY * (mustHitSection and (settings.MUL * settings.MAINY) or settings.MUL)
        bullshit.DA = bullshit.DA * (mustHitSection and (settings.MAL * settings.MAINY) or settings.MAL)
        bullshit.DZ = bullshit.DZ * (mustHitSection and (settings.MIL * settings.MAINY) or settings.MIL)
    elseif t == 'ply' then
        bullshit.BX = bullshit.BX * (mustHitSection and settings.MUL or (settings.MUL * settings.MAINY))
        bullshit.BY = bullshit.BY * (mustHitSection and settings.MUL or (settings.MUL * settings.MAINY))
        bullshit.BA = bullshit.BA * (mustHitSection and settings.MAL or (settings.MAL * settings.MAINY))
        bullshit.BZ = bullshit.BZ * (mustHitSection and settings.MIL or (settings.MIL * settings.MAINY))
    elseif t == 'opd' then
        bullshit.DX = 0
        bullshit.DY = 0
        bullshit.DA = 0
        bullshit.DZ = 0
    elseif t == 'pld' then
        bullshit.BX = 0
        bullshit.BY = 0
        bullshit.BA = 0
        bullshit.BZ = 0
    end
end

function opponentNoteHit(id, dir, typ, sus)
    if not (typ == 'No Animation') then
        bullshit.DX = (dir == 0 and -1) or (dir == 3 and 1) or 0
        bullshit.DY = (dir == 1 and 1) or (dir == 2 and -1) or 0
        bullshit.DA = (dir == 0 and -1) or (dir == 1 and (1 * .5)) or (dir == 2 and (-1 * .5)) or (dir == 3 and 1) or 0
        bullshit.DZ = (dir == 0 and (settings.Zo1)) or (dir == 1 and (settings.Zo2)) or (dir == 2 and (settings.Zo3)) or (dir == 3 and (settings.Zo4)) or 0
        runTimer('opp', 0.1)
        runTimer('opd', crochet/1000) 
    end    
end

function goodNoteHit(id, dir, typ, sus)
    if not (typ == 'No Animation') then
        bullshit.BX = (dir == 0 and -1) or (dir == 3 and 1) or 0
        bullshit.BY = (dir == 1 and 1) or (dir == 2 and -1) or 0
        bullshit.BA = (dir == 0 and 1) or (dir == 1 and (-1 * .5)) or (dir == 2 and (1 * .5)) or (dir == 3 and -1) or 0
        bullshit.BZ = (dir == 0 and (settings.Zo4)) or (dir == 1 and (settings.Zo3)) or (dir == 2 and (settings.Zo2)) or (dir == 3 and (settings.Zo1)) or 0
        runTimer('ply', 0.1)
        runTimer('pld', crochet/1000)
    end
end

function onGameOver()
    bullshit.BX = 0
    bullshit.DX = 0
    bullshit.BY = 0
    bullshit.DY = 0
    bullshit.BA = 0
    bullshit.DA = 0
    bullshit.BZ = 0
    bullshit.DZ = 0
    close(true)
end

function lerp(a, b, t)
    return a + (b - a) * t
end