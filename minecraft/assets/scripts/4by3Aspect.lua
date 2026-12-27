function onCreatePost()
        makeLuaSprite('borderL', 'aspect',0,0)
        addLuaSprite('borderL', false)
        setObjectCamera("borderL", "camother")
        makeLuaSprite('vcrshit2', 'vcrshit',0,0)  
        addLuaSprite('vcrshit2', false)
        setObjectCamera("vcrshit2", "hud")



    for i = 0,3 do
        setPropertyFromGroup('strumLineNotes', i, "x", getPropertyFromGroup('strumLineNotes', i, "x") + 87)
    end
    for i = 4,7 do
        setPropertyFromGroup('strumLineNotes', i, "x", getPropertyFromGroup('strumLineNotes', i, "x") + - 78)
        setPropertyFromGroup('strumLineNotes', i, "y", getPropertyFromGroup('strumLineNotes', i, "y") + 0)
    end
end