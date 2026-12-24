local modcharts = true
local defaultX = {}
local defaultY = {}
local d = 0.7

local a = -0.18
local e = 0.18
local gey = 27
local g = 16

function onCreatePost()
    for i = 0, 7 do
        makeLuaSprite('def' .. i, 1, 1)
        setProperty('def' .. i .. '.x', d)
        setProperty('def' .. i .. '.y', d)
    end
end

function onSongStart()
    for strum = 0, 7 do
        table.insert(defaultX, getPropertyFromGroup('strumLineNotes', strum, 'x'))
        table.insert(defaultY, getPropertyFromGroup('strumLineNotes', strum, 'y'))
    end
end

function onUpdate()
    for i = 4, 7 do
        setPropertyFromGroup('strumLineNotes', i, 'scale.x', getProperty('def' .. i .. '.x'))
        setPropertyFromGroup('strumLineNotes', i, 'scale.y', getProperty('def' .. i .. '.y'))
    end
end

function bumpE()
    setPropertyFromGroup('strumLineNotes', 4, 'y', defaultY[1] + math.random(-gey, gey))
    setPropertyFromGroup('strumLineNotes', 5, 'y', defaultY[2] + math.random(gey, -gey))
    setPropertyFromGroup('strumLineNotes', 6, 'y', defaultY[3] + math.random(gey, -gey))
    setPropertyFromGroup('strumLineNotes', 7, 'y', defaultY[4] + math.random(-gey, gey))
    
    setProperty('def4.x', d + e)
    setProperty('def5.x', d + e)
    setProperty('def6.x', d + a)
    setProperty('def7.x', d + a)

    setProperty('def4.y', d + e)
    setProperty('def5.y', d + e)
    setProperty('def6.y', d + a)
    setProperty('def7.y', d + a)

    for i = 0, 7 do
        doTweenX('oo' .. i, 'def' .. i, d, 0.2)
        doTweenY('oao' .. i, 'def' .. i, d, 0.2)
    end
    for i = 4, 7 do
        noteTweenY('a' .. i, i, defaultY[i + 0], 0.35, 'quadOut')
    end
    for j = 4, 7 do
        setPropertyFromGroup('strumLineNotes', j, 'angle', -g)
        noteTweenAngle('sij' .. j, j, 0, 0.28, 'sineOut')
    end
    a = -a
    e = -e
    g = -g
end

function bumpB()
    setProperty('def4.x', d + a)
    setProperty('def5.x', d + e)
    setProperty('def6.x', d + e)
    setProperty('def7.x', d + a)

    setProperty('def4.y', d + a)
    setProperty('def5.y', d + e)
    setProperty('def6.y', d + e)
    setProperty('def7.y', d + a)

    for i = 4, 7 do
        doTweenX('oo' .. i, 'def' .. i, d, 0.4)
        doTweenY('oao' .. i, 'def' .. i, d, 0.4)
    end
    a = -a
    e = -e
end

function onEvent(n, v1)
    if n == 'ChartN' and v1 == '' then
        bumpE()
    end
    if n == 'ChartN2' and v1 == '' then
        bumpB()
    end
end