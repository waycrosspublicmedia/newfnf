function onCreate()
    initLuaShader('rain')
    makeLuaSprite('_rainfx', nil)
    makeGraphic('_rainfx', 1280, 720)
    setSpriteShader('_rainfx', 'rain')
    setObjectCamera('_rainfx', 'camGame')
    addLuaSprite('_rainfx')
    setProperty('_rainfx.alpha', 0)

    runHaxeCode([[
        game.camGame.setFilters([new ShaderFilter(game.getLuaObject('_rainfx').shader)]);
    ]])

    
    setShaderFloat('_rainfx', 'iIntensity', .1)
    setShaderFloat('_rainfx', 'iTimescale', .7)
end

function onUpdate(elapsed)
    setShaderFloat('_rainfx', 'iTime', os.clock())
end

function onDestroy()
    if shadersEnabled then
        runHaxeCode([[
            game.camGame.setFilters([]);
        ]])
    end
end