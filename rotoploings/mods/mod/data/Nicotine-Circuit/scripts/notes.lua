function onSongStart()
    p0x = getPropertyFromGroup('playerStrums', 0, 'x')
    p1x = getPropertyFromGroup('playerStrums', 1, 'x')
    p2x = getPropertyFromGroup('playerStrums', 2, 'x')
    p3x = getPropertyFromGroup('playerStrums', 3, 'x')

    d0x = getPropertyFromGroup('opponentStrums', 0, 'x')
    d1x = getPropertyFromGroup('opponentStrums', 1, 'x')
    d2x = getPropertyFromGroup('opponentStrums', 2, 'x')
    d3x = getPropertyFromGroup('opponentStrums', 3, 'x')
end

function onStepHit()
    if curStep == 1621 then
        if middlescroll ~= true then
            noteTweenX('testSweep4', 4, p0x - 320, 2, 'quartInOut')
            noteTweenX('testSweep5', 5, p1x - 320, 2, 'quartInOut')
            noteTweenX('testSweep6', 6, p2x - 320, 2, 'quartInOut')
            noteTweenX('testSweep7', 7, p3x - 320, 2, 'quartInOut')
        end

        noteTweenX('testSweep0', 0, -400, 2, 'quartInOut')
        noteTweenX('testSweep1', 1, -400, 2, 'quartInOut')
        noteTweenX('testSweep2', 2, -400, 2, 'quartInOut')
        noteTweenX('testSweep3', 3, -400, 2, 'quartInOut')
    end

    if curStep == 1881 then
        if middlescroll ~= true then
            noteTweenX('testSweep4', 4, p0x, 2, 'quartInOut')
            noteTweenX('testSweep5', 5, p1x, 2, 'quartInOut')
            noteTweenX('testSweep6', 6, p2x, 2, 'quartInOut')
            noteTweenX('testSweep7', 7, p3x, 2, 'quartInOut')
        end

        noteTweenX('testSweep0', 0, d0x, 2, 'quartInOut')
        noteTweenX('testSweep1', 1, d1x, 2, 'quartInOut')
        noteTweenX('testSweep2', 2, d2x, 2, 'quartInOut')
        noteTweenX('testSweep3', 3, d3x, 2, 'quartInOut')
    end
end