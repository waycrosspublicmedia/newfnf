local startX = 0
local startY = 0
local initialized = false
local floatPaused = false

function onCreatePost()
    startX = getProperty('dad.x')
    startY = getProperty('dad.y')
    initialized = true
end

local floatInHUD = false

function onEvent(name, value1, value2)
    if name == 'HUD NecotineChars' then
        if tostring(value1):lower() == 'out' then
            floatInHUD = false
        else
            if not floatInHUD then
                floatPaused = true
                floatInHUD = true
            end
        end
    end
end

function onTweenCompleted(tag)
    if tag == 'necotineExitDad' then
        floatPaused = false
    end
end

function onUpdate(elapsed)
    if not initialized or floatPaused then return end

    local t = (getSongPosition() / 1000) * 2

    local rangoDerecha  = 30
    local rangoIzquierda = 100
    local rangoAbajo    = 100
    local rangoArriba   = 150

    local x = -rangoIzquierda + (rangoIzquierda + rangoDerecha) * (math.sin(t) + 1) / 2
    local y = -rangoArriba + (rangoArriba + rangoAbajo) * (math.sin(2 * t) + 1) / 2

    setProperty('dad.x', startX + x)
    setProperty('dad.y', startY + y)
end

function onUpdatePost(elapsed)
    if floatPaused then return end

    if not mustHitSection then
        runHaxeCode([[
            var dad = game.dad;
            if (dad != null) {
                var mid = dad.getMidpoint();
                var offX = dad.cameraPosition[0] + game.opponentCameraOffset[0];
                var offY = dad.cameraPosition[1] + game.opponentCameraOffset[1];
                game.camFollow.setPosition(mid.x + 150 + offX, mid.y - 100 + offY);
            }
        ]])
    end
end