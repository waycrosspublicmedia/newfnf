function onCreate()

    initLuaShader('heatHaze')
    makeLuaSprite('_heatHaze', nil)
    makeGraphic('_heatHaze', 1500, 720)
    setSpriteShader('_heatHaze', 'heatHaze')
    setObjectCamera('_heatHaze', 'camEvents')
    addLuaSprite('_heatHaze')
    setProperty('_heatHaze.alpha', 0)

    if loadedSongName ~= 'arena' then
        runHaxeCode([[
            game.camGame.setFilters([new ShaderFilter(game.getLuaObject('_heatHaze').shader)]);
        ]])
    else
        runHaxeCode([[
            game.camOther.setFilters([new ShaderFilter(game.getLuaObject('_heatHaze').shader)]);
        ]])
    end

    setShaderFloat('_heatHaze', 'iStrength', 0.002)
    setShaderFloat('_heatHaze', 'iSpeed', 1.0)
    setShaderFloat('_heatHaze', 'iScale', 10.0)
    setShaderFloat('_heatHaze', 'iCoverage', 1.0)

    if loadedSongName == 'arena' or loadedSongName == 'credits' then
        setShaderFloat('_heatHaze', 'iStrength', .001)
    end
end

function onUpdate(elapsed)
    setShaderFloat('_heatHaze', 'iTime', os.clock())
end

function opponentNoteHit()
    if getVar('enemyName') ~= 'magma' then return end

    local randomPower = math.random(0.001, 0.004)
    local randomSpeed = math.random(1.0, 2.2)

    setShaderFloat('_heatHaze', 'iStrength', randomPower)
    setShaderFloat('_heatHaze', 'iSpeed', randomSpeed)
end

function onDestroy()
    if shadersEnabled then
        runHaxeCode([[
            game.camGame.setFilters([]);
        ]])
    end
end