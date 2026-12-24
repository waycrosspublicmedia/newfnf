function onCreate()
    makeLuaSprite('sprite1', 'fondo jjk', -1568, -730)
    setScrollFactor('sprite1', 1, 1)
    scaleObject('sprite1', 2.5, 2.5)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', false)

end