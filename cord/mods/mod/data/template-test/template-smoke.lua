function onCreate()
    makeLuaSprite('templateBackdrop', nil, -1000, -800)
    makeGraphic('templateBackdrop', 3500, 2300, '18243B')
    setScrollFactor('templateBackdrop', 0.5, 0.5)
    addLuaSprite('templateBackdrop', false)
end

function onCreatePost()
    makeLuaText('templateLuaStatus', 'Lua is running', 600, 340, 40)
    setTextSize('templateLuaStatus', 24)
    setObjectCamera('templateLuaStatus', 'hud')
    addLuaText('templateLuaStatus')
end
