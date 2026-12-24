function onCreate()
    makeLuaSprite('sprite1', 'bgs/Sahur/fondo', -1212, -706)
    setScrollFactor('sprite1', 0.3, 0.3)
    scaleObject('sprite1', 1.2, 1.2)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', false)

    makeLuaSprite('sprite2', 'bgs/Sahur/mesa', -1200, -707)
    setScrollFactor('sprite2', 1, 1)
    scaleObject('sprite2', 1.2, 1.2)
    setProperty('sprite2.antialiasing', true)
    addLuaSprite('sprite2', false)

    makeLuaSprite('sprite3', 'bgs/Sahur/sillas', -1124, -706)
    setScrollFactor('sprite3', 1.25, 1.25)
    scaleObject('sprite3', 1.2, 1.2)
    setProperty('sprite3.antialiasing', true)
    addLuaSprite('sprite3', false)

end