function onCreate()
    makeAnimatedLuaSprite('bg', 'game/backgrounds/wfoids/watertemple', -1324, -414)
    addAnimationByPrefix('bg', 'idle', 'ezgif-frame-', 4, true)
    setScrollFactor('bg', 1, 1)
    scaleObject('bg', 3, 3)
    setProperty('bg.antialiasing', true)
    addLuaSprite('bg', false)

    makeLuaSprite('vlc', 'game/backgrounds/wfoids/vicgf', 586, 550)
    setScrollFactor('vlc', 1, 1)
    scaleObject('vlc', 2.7, 2.7)
    setProperty('vlc.antialiasing', true)
    addLuaSprite('vlc', false)

    makeLuaSprite('sprite1', 'game/backgrounds/wfoids/blend', -1324, -414)
    --setBlendMode('sprite1', 'add')
    setScrollFactor('sprite1', 1, 1)
    scaleObject('sprite1', 2.33, 2.33)
    setProperty('sprite1.alpha', 0.25)
    setProperty('sprite1.antialiasing', true)
    addLuaSprite('sprite1', true)

    setProperty('gf.alpha', 0)
end