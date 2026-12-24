function onCreate()
    makeLuaSprite('sprite1', 'bgs/arch y urbas/holder', -893, -762)
    setScrollFactor('sprite1', 1, 1)
    scaleObject('sprite1', 1.1, 1)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', false)

end