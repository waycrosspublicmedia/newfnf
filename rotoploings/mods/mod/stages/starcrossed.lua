function onCreate()
    createInstance("bg", "flixel.addons.display.FlxBackdrop", {nil, 0x11})
    loadGraphic("bg", 'game/backgrounds/starcrossed/bg')
    setScrollFactor('bg', 0.2, 0.2)
    scaleObject('bg', 1, 1)
    setProperty('bg.antialiasing', true)
    addLuaSprite('bg', false)

    setProperty("bg.velocity.y", 100)
    setProperty("bg.velocity.x", 100)
    setProperty("bg.y", -200)

    makeLuaSprite('floor', 'game/backgrounds/starcrossed/floor', -680, 587)
    setScrollFactor('floor', 1, 1)
    scaleObject('floor', 1, 1)
    setProperty('floor.antialiasing', true)
    addLuaSprite('floor', false)

end