local necotineCharsInHUD = false
local necotineCharsSavedPos = {}
local necotineCharsList = {'boyfriend', 'dad', 'gf'}
local bfCamPaused = false

local necotineCharsOffset = {
    boyfriend = {x = 350, y = 200},
    dad = {x = -230, y = 150},
    gf = {x = 0, y = 0}
}

local necotineExitDuration = 0.55

function onEvent(name, value1, value2)
    if name == 'HUD NecotineChars' then
        if tostring(value1):lower() == 'out' then
            cancelTween('necotineExitBF')
            cancelTween('necotineExitDad')

            doTweenX('necotineExitBF', 'boyfriend', getProperty('boyfriend.x') + screenWidth, necotineExitDuration, 'cubeIn')
            doTweenX('necotineExitDad', 'dad', getProperty('dad.x') - (screenWidth * 2), necotineExitDuration, 'cubeIn')

            setObjectCamera('gf', 'camGame')
            if necotineCharsSavedPos['gf'] then
                setProperty('gf.x', necotineCharsSavedPos['gf'].x)
                setProperty('gf.y', necotineCharsSavedPos['gf'].y)
            end

            necotineCharsInHUD = false
        else
            if not necotineCharsInHUD then
                for _, char in ipairs(necotineCharsList) do
                    necotineCharsSavedPos[char] = {
                        x = getProperty(char..'.x'),
                        y = getProperty(char..'.y')
                    }
                    setObjectCamera(char, 'camHUD')
                    screenCenter(char)

                    local offset = necotineCharsOffset[char] or {x = 0, y = 0}
                    setProperty(char..'.x', getProperty(char..'.x') + offset.x)
                    setProperty(char..'.y', getProperty(char..'.y') + offset.y)
                end
                necotineCharsInHUD = true
                bfCamPaused = true
            end
        end
    end
end

function onTweenCompleted(tag)
    if tag == 'necotineExitBF' then
        setObjectCamera('boyfriend', 'camGame')
        if necotineCharsSavedPos['boyfriend'] then
            setProperty('boyfriend.x', necotineCharsSavedPos['boyfriend'].x)
            setProperty('boyfriend.y', necotineCharsSavedPos['boyfriend'].y)
        end
        bfCamPaused = false
    elseif tag == 'necotineExitDad' then
        setObjectCamera('dad', 'camGame')
        if necotineCharsSavedPos['dad'] then
            setProperty('dad.x', necotineCharsSavedPos['dad'].x)
            setProperty('dad.y', necotineCharsSavedPos['dad'].y)
        end
    end
end

function onUpdatePost(elapsed)
    if bfCamPaused and mustHitSection then
        runHaxeCode([[
            var bf = game.boyfriend;
            if (bf != null) {
                game.camFollow.setPosition(game.camFollow.x, game.camFollow.y);
            }
        ]])
    end
end