luaDebugMode = true

local targetAngle = 0

function onCreate()
    precacheImage("game/backgrounds/sprout/1")
    precacheImage("game/backgrounds/sprout/2")
    precacheImage("game/backgrounds/sprout/3")

    makeLuaSprite('sprite1', nil, -2049, -1520)
    makeGraphic('sprite1', 1, 1, 'd9d3cc')
    scaleObject("sprite1", 5000, 3500)
    setScrollFactor('sprite1', 1, 1)
    addLuaSprite('sprite1', false)

    makeLuaSprite('circulo', nil, 450, -200)
    makeGraphic('circulo', 500, 500, 'd9d3cc')
    setScrollFactor('circulo', 0.8, 0.8)
    scaleObject("circulo", 0.8, 0.8)
    addLuaSprite('circulo', false)

    makeLuaSprite("base", "game/backgrounds/sprout/base", 160, -500)
    setScrollFactor("base", 0.8, 0.8)
    scaleObject("base", 0.6, 0.6)
    addLuaSprite("base", false)

    makeLuaSprite("sprout", "game/backgrounds/sprout/1", 160, -720)
    setScrollFactor("sprout", 0.8, 0.8)
    scaleObject("sprout", 0.6, 0.6)
    setProperty("sprout.alpha", 0)
    addLuaSprite("sprout", false)

    makeLuaSprite("outro", "sproutro", 30, 500)
    scaleObject("outro", 1.75, 1.75)
    setScrollFactor("outro", 0.8, 0.8)
    setProperty("outro.alpha", 0)
    addLuaSprite("outro")

    runHaxeCode([[
        import flixel.util.FlxSpriteUtil;

        var circulo = game.getLuaObject("circulo");
        FlxSpriteUtil.drawCircle(circulo, -1, -1, -1, 0xFFF84C65);
    ]])
end

function onStepHit()
    if curStep == 156 then
        runHaxeCode([[
            var sprout = game.getLuaObject("sprout");
            sprout.origin.y = 1475;
            FlxTween.tween(game.getLuaObject("sprout").scale, {x: 0, y: 0}, 0.4, {ease: FlxEase.quadOut, type: FlxTween.BACKWARD});
        ]])
    end

    if curStep == 158 then
        setProperty("sprout.alpha", 1)
    end

    if curStep == 410 then
        loadGraphic("sprout", "game/backgrounds/sprout/2")
        runHaxeCode([[
            var sprout = game.getLuaObject("sprout");
            sprout.origin.y = 1470;
            FlxTween.tween(game.getLuaObject("sprout").scale, {x: 0.4, y: 0.4}, 0.4, {ease: FlxEase.quadOut, type: FlxTween.BACKWARD});
        ]])
    end

    if curStep == 768 then
        loadGraphic("sprout", "game/backgrounds/sprout/3")
        runHaxeCode([[
            var sprout = game.getLuaObject("sprout");
            sprout.origin.y = 1470;
            FlxTween.tween(game.getLuaObject("sprout").scale, {x: 0.4, y: 0.4}, 0.4, {ease: FlxEase.quadOut, type: FlxTween.BACKWARD});
        ]])
    end
end

function onMoveCamera(c)
    if c == "dad" then
        targetAngle = -2
    else
        targetAngle = 2
    end
end

local angle = 0
local cameras = {'camGame', 'camHUD'}

function onUpdatePost(elapsed)

    if mustHitSection then
        targetAngle = 2
    else
        targetAngle = -2
    end

    for _,camera in ipairs(cameras) do
		setProperty(camera .. ".flashSprite.scaleX", 2)
		setProperty(camera .. ".flashSprite.scaleY", 2)

		local scale = getProperty(camera .. ".zoom") / 2
		callMethod(camera .. ".setScale", {scale, scale})
	end

    local t = math.min(elapsed * 6, 1)
    t = t * t * (3 - 2 * t)
    angle = angle + (targetAngle - angle) * t
    
    setProperty("camGame.angle", angle)
    setProperty("camHUD.angle", angle)
end