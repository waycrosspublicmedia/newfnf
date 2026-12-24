function onCreate()
    makeLuaSprite('sprite3', 'bgs/Maximo/phase 2/cielo_2', -1454, -1128)
    setScrollFactor('sprite3', 1, 1)
    scaleObject('sprite3', 1, 1)
    setProperty('sprite3.antialiasing', true)
    addLuaSprite('sprite3', false)

    makeLuaSprite('sprite2', 'bgs/Maximo/phase 2/colinas_2', -997, -468)
    setScrollFactor('sprite2', 1, 1)
    scaleObject('sprite2', 1, 1)
    setProperty('sprite2.antialiasing', true)
    addLuaSprite('sprite2', false)

    makeLuaSprite('sprite1', 'bgs/Maximo/phase 2/pasto_2', -1127, 191)
    setScrollFactor('sprite1', 1, 1)
    scaleObject('sprite1', 1, 1)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', false)

    setProperty('gf.alpha', 0)
end