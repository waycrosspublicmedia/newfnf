local pos = 625 --notes pos

function onUpdatePost(elapsed)
    setProperty('camHUD.zoom',0.85)
end

function onCreatePost()
    --hud pos
    if not downscroll then
        pos = -10
        setProperty('healthBar.y', 725)
        setProperty('iconP2.y',655)
        setProperty('iconP1.y',655)
        setProperty("scoreTxt.y", 760)
        setProperty('timeBar.y',-50)
        setProperty('timeTxt.y',-55)
    else
        setProperty('healthBar.y', -5)
        setProperty('iconP2.y', -65)
        setProperty('iconP1.y', -75)
        setProperty("scoreTxt.y", 30)
        setProperty('timeBar.y', 750)
        setProperty('timeTxt.y', 740)
    end

    --black borders
    makeLuaSprite("borde1", "", 0, 0)
    makeGraphic("borde1", 150, screenHeight, "000000")
    setProperty('borde1.camera', instanceArg('camOther'), false, true)
    addLuaSprite("borde1", false)

    makeLuaSprite("borde2", "", screenWidth - 150, 0)
    makeGraphic("borde2", 150, screenHeight, "000000")
    setProperty('borde2.camera', instanceArg('camOther'), false, true)
    addLuaSprite("borde2", false)

    for i = 0, 7 do 
        noteTweenY("note"..i, i, pos, 0.001, "linear")
    end 

    setProperty("scoreTxt.visible", false)
    setProperty("comboGroup.visible", false)

    runHaxeCode([[
        for(i in game.opponentStrums)
            i.color = 0xFF444E6A;
    ]])
end

function onSpawnNote(index, noteData, noteType, isSustain, strumTime)
    runHaxeCode([[
        var targetColor = 0xFF444E6A;
        if(game.notes.members[]] .. index .. [[].mustPress)
            targetColor = 0xFFFFFFFF;

        game.notes.members[]] .. index .. [[].color = targetColor;
    ]])
end