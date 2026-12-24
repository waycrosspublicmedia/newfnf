function onCreate()
    makeLuaSprite('sprite1', nil, -2049, -1520)
    makeGraphic('sprite1', 1, 1, '#f3741a')
    scaleObject("sprite1", 5000, 3500)
    setScrollFactor('sprite1', 1, 1)
    addLuaSprite('sprite1', false)
end