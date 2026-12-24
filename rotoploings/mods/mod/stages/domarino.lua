function onCreate()
    makeLuaSprite('sprite1', nil, -2049, -1520)
    makeGraphic('sprite1', 1, 1, 'FFFFFF')
    scaleObject("sprite1", 5000, 5000)
    setScrollFactor('sprite1', 1, 1)
    addLuaSprite('sprite1', false)

    makeLuaSprite('sprite10', 'bgs/White/fase1', -3613, -2920)
    setScrollFactor('sprite10', 1, 1)
    scaleObject('sprite10', 1.5, 1.5)
    setProperty('sprite10.antialiasing', true)
    addLuaSprite('sprite10', false)

    makeLuaSprite('sky', 'bgs/White/bgroto/sky', -1490, -1606)
    setScrollFactor('sky', 0.2, 0.2)
    scaleObject('sky', 1, 1)

    setProperty('sky.antialiasing', true)
    addLuaSprite('sky', false)

    makeLuaSprite('sprite2', 'bgs/White/bgroto/arbolxddd', -431, -686)
    setScrollFactor('sprite2', 0.3, 0.3)
    scaleObject('sprite2', 1, 1)

    setProperty('sprite2.antialiasing', true)
    addLuaSprite('sprite2', false)

    makeLuaSprite('sprite5', 'bgs/White/bgroto/cortina2', -1140, -310)
    setScrollFactor('sprite5', 0.35, 0.35)
    scaleObject('sprite5', 1, 1)

    setProperty('sprite5.antialiasing', true)
    addLuaSprite('sprite5', false)

    makeLuaSprite('sprite4', 'bgs/White/bgroto/nubesysol', -882, -407)
    setScrollFactor('sprite4', 0.4, 0.4)
    scaleObject('sprite4', 1, 1)

    setProperty('sprite4.antialiasing', true)
    addLuaSprite('sprite4', false)

    makeAnimatedLuaSprite('sprite3', 'bgs/White/bgroto/conejos', -182, 1460)
    addAnimationByPrefix('sprite3', 'idle', 'conejos', 24, true)
    setScrollFactor('sprite3', 0.7, 0.7)
    scaleObject('sprite3', 1.3, 1.3)

    setProperty('sprite3.antialiasing', true)
    addLuaSprite('sprite3', false)

    makeLuaSprite('sprite8', 'bgs/White/bgroto/arbustos', -877, 1953)
    setScrollFactor('sprite8', 1, 1)
    scaleObject('sprite8', 1, 1)

    setProperty('sprite8.antialiasing', true)
    addLuaSprite('sprite8', false)

    makeLuaSprite('sprite7', 'bgs/White/bgroto/floor', -1876, 1964)
    setScrollFactor('sprite7', 1, 1)
    scaleObject('sprite7', 1, 1)

    setProperty('sprite7.antialiasing', true)
    addLuaSprite('sprite7', false)

    makeLuaSprite('sprite6', 'bgs/White/bgroto/cortinas1', -1501, 107)
    setScrollFactor('sprite6', 1.05, 1.05)
    scaleObject('sprite6', 1, 1)

    setProperty('sprite6.antialiasing', true)
    addLuaSprite('sprite6', false)


    makeLuaSprite('black', nil, -2049, -1520)
    makeGraphic('black', 1, 1, '000000')
    scaleObject("black", 5000, 5000)
    setScrollFactor('black', 1, 1)
    addLuaSprite('black', true)

    makeLuaSprite('plug', 'bgs/White/cuerda', 500, -3000)
    setScrollFactor('plug', 1, 1)
    scaleObject('plug', 1, 1)
    setProperty('plug.antialiasing', true)
    addLuaSprite('plug', true)

    makeLuaSprite('sprite11', 'bgs/White/fase2', -3613, -2920)
    setScrollFactor('sprite11', 1, 1)
    scaleObject('sprite11', 1.5, 1.5)
    setProperty('sprite11.antialiasing', true)
    addLuaSprite('sprite11', true)

    makeLuaSprite('sprite9', 'bgs/White/bgroto/light', -2364, -1288)
    setBlendMode('sprite9', 'alpha')
    setScrollFactor('sprite9', 1, 1)
    scaleObject('sprite9', 0.8, 0.75)

    setProperty('sprite9.antialiasing', true)
    addLuaSprite('sprite9', true)

    setProperty('gf.alpha', 0)

    for i,ola in next, {'sprite9', 'sprite11', 'black', 'sprite6', 'sprite7', 'sprite8', 'sprite3', 'sprite4', 'sprite5', 'sprite2', 'sky'} do
        setProperty(ola .. '.visible', false);
        setProperty(ola .. '.alpha', 0.0001);
    end
end

function onCreatePost()
    if not middlescroll then
        setPropertyFromGroup('playerStrums', 0, 'x', defaultPlayerStrumX0 - 330);
        setPropertyFromGroup('playerStrums', 1, 'x', defaultPlayerStrumX1 - 320);
        setPropertyFromGroup('playerStrums', 2, 'x', defaultPlayerStrumX2 - 310);
        setPropertyFromGroup('playerStrums', 3, 'x', defaultPlayerStrumX3 - 300);

        setPropertyFromGroup('opponentStrums', 0, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 1, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 2, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 3, 'x', -9999);
    end
end