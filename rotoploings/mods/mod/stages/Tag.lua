function onCreate()
    makeLuaSprite('sprite1', 'bgs/tag/bg', -1348, -592)
    setScrollFactor('sprite1', 1, 1)
    scaleObject('sprite1', 1.4, 1.4)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', false)

end