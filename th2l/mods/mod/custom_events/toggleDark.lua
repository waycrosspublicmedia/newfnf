local dark = true

function onEvent(n, v1, v2)
    if n == 'toggleDark' then
        if dark then
            dark = false
            doTweenAlpha('dark', 'dark', 0, 1)
            doTweenAlpha('dark-fighter', 'dark-fighter', 0, 1)
            doTweenAlpha('dark-singer', 'dark-singer', 0, 1)
            doTweenAlpha('dark-enemy', 'dark-enemy', 0, 1)
                if curStage == 'schoolstage' then
                    setBlendMode('2', 'add')
                end
        else
            dark = true
            doTweenAlpha('dark', 'dark', 1, 1)
            doTweenAlpha('dark-fighter', 'dark-fighter', 1, 1)
            doTweenAlpha('dark-singer', 'dark-singer', 1, 1)
            doTweenAlpha('dark-enemy', 'dark-enemy', 1, 1)
            if curStage == 'schoolstage' then
                colors = false
                setBlendMode('2', 'multiply')
            end
        end
    end
end

local colors = false
local colorID = 0

function onBeatHit()
    if curStage == 'schoolstage' then

        if curBeat % 1 == 0 and colors then
            if colorID == 0 then
                colorID = 1
                doTweenY('camHUD', 'camHUD', -10, 0.2, 'circOut')
                doTweenColor('2', '2', 'FF5555', 0.01)
            elseif colorID == 1 then
                colorID = 2
                doTweenY('camHUD', 'camHUD', -10, 0.2, 'circOut')
                doTweenColor('2', '2', '55FF55', 0.01)
            elseif colorID == 2 then
                colorID = 3
                doTweenY('camHUD', 'camHUD', -10, 0.2, 'circOut')
                doTweenColor('2', '2', '5555FF', 0.01)
            elseif colorID == 3 then
                colorID = 0
                doTweenY('camHUD', 'camHUD', -10, 0.2, 'circOut')
                doTweenColor('2', '2', 'FFFF55', 0.01)
            end
        end

    if songName == 'BF REVAMPED' then

        if curBeat > 79 and curBeat < 144 then
            colors = true
        end

        if curBeat == 145 then
            colors = false
            doTweenColor('2', '2', 'FFFFFF', 1)
        end

        if curBeat > 175 and curBeat < 240 then
            colors = true
        end

        if curBeat == 240 then
            colors = false
            doTweenColor('2', '2', 'FFFFFF', 1)
        end

        if curBeat > 243 and curBeat < 372 then
            colors = true
        end

        if curBeat == 372 then
            colors = false
            doTweenColor('2', '2', 'FFFFFF', 1)
        end

    end

    end
end



function onTweenCompleted(tag)
    if tag == 'camHUD' then
        doTweenY('camHUD1', 'camHUD', 0, 0.1, 'circIn')
    end
end