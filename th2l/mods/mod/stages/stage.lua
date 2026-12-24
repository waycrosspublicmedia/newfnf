stages =  {
    -- act 1
    ['bf erazor'] = 'erazor',
    ['gf erazor'] = 'erazor',
    ['bf darken'] = 'erazor-fem',
    ['gf darken'] = 'erazor-fem',
    ['bf overshadow'] = 'erazor-male',
    ['gf overshadow'] = 'erazor-male',
    -- act 2
    ['bf relevant'] = 'miraplaza',
    ['gf relevant'] = 'miraplaza',
    -- bloodmoon
    ['pyroclastic'] = 'erazor-magma',
    -- extras
    ['drained'] = 'halloween',
    ['stayed'] = 'halloween',
    -- modes
    ['practice'] = 'erazor-day',
    ['arena'] = 'arena',

    -- orders
    ['singer erazor'] = 'erazor',
    ['singer darken'] = 'erazor-fem',
    ['singer overshadow'] = 'erazor-male',
    ['singer relevant'] = 'miraplaza',
}

function onCreate()
    local songKey = string.lower(songName)
    local stageBg = stages[songKey] or stages[loadedSongName]

    if stageBg ~= nil then
        setVar('stageName', stageBg)
        addLuaScript('assets/modpack/stages/background/'..stageBg)
    else
        -- fallback to erazor if no match
        addLuaScript('assets/modpack/stages/background/erazor')
    end
end