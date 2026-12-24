stats = {
    name = getDataFromSave('TH2L', 'singer') or 'bf',

    bf = {
        hp = 15,
        heal = 1, notes = 6,
        block = 0.9,

        x = 900, y = 440, x2 = 1240,
    },
    bfdeath = {x = 900, y = 440, x2 = 1240},

    -------
    gf = {
        hp = 20,
        heal = 2, notes = 11,
        block = 0.8,

        x = 900, y = 440, x2 = 1240,
    },
    gfwitch = {x = 900-60, y = 380, x2 = 1240+20}
}

anims = {"0dir", "1dir", "2dir", "3dir", "0alt", "1alt", "2alt", "3alt", "hurt", "turn", "block"}
loops = {"idle", "miss"}
animTag = 'dir'

function onCreate()
    sprite()
    playAnim('singer', 'idle', true);

    setVar('singerName', stats.name)

    setVar('singerHP', stats[stats.name].hp); setVar('singerMaxHP', stats[stats.name].hp)
    setVar('singerBlock', stats[stats.name].block)
    setVar('singerDead', false); setVar('singerVuln', 1)

    setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', false)
    setVar('coins', 0)

    if difficultyName == 'COOP' then
        stats[stats.name].notes = stats[stats.name].notes / 1.75
    end
end


heal = 0
function goodNoteHit(id, dir, type, long)
    if getProperty('singer.animation.name') == 'block' then return end
    if getVar('characterActive') == 'fighter' and difficultyName ~= 'COOP' then return end

    if not long then
        playAnim('singer', dir..animTag, true)

        -- coins
        setVar('coins', getVar('coins') + .15)

        -- HEAL

        

        heal = heal + 1
        if heal > stats[stats.name].notes then
            heal = 0

        -- HEAL FIGHTER
            if getVar('fighterHP') < getVar('fighterMaxHP') then 
                callOnLuas('healChar', {'fighter', stats[stats.name].heal})
            end
        end
    end

    if long and getProperty('singer.animation.name') ~= dir..animTag then
        playAnim('singer', dir..animTag, true)
    end



    -- MINES

    if type == 'Hurt Note' then
        callOnLuas('onEnemyATK', {'quick', false})
    end


    runTimer('singerIdle', 0.5)
end


function noteMiss(id, dir, type, long)
    if getProperty('singer.animation.name') == 'block' then return end
    if getVar('singerDead') or getVar('stopGame') then return end
    if loadedSongName == 'practice' then return end
    if long then return end

    if difficultyName ~= 'COOP' then
        setVar('singerHP', getVar('singerHP') - 0.5)
    else
        setVar('fighterHP', getVar('fighterHP') - 0.5)
    end
    setVar('OVERKILL', false)

    if getRandomBool(50) then
        playSound('missnote1', getSave('sound'), 'missnote1')
        setSoundPitch('missnote1', getRandomFloat(0.95, 1.05))
    end

    if getProperty('singer.animation.name') ~= 'miss' then
        playAnim('singer', 'miss', true)
    end
end





function onEvent(n)
    if n == 'alt' then
        if animTag == 'dir' then animTag = 'alt'
        else
            animTag = 'dir'
        end
    end
end




-------------------------- psych funcs
function onTimerCompleted(t)
    if t == 'singerIdle' then
        playAnim('singer', 'idle', true)
    end
end



function onSwitch()

    if getVar('characterActive') == 'singer' then -- singer activo
        
        setProperty('boyfriend.stunned', false)
        
        playAnim('singer', 'idle', true)
        doTweenX('singer', 'singer', stats[stats.name..skin].x, 1, 'expoOut')

    else -- singer desactivado
    
        setProperty('boyfriend.stunned', true)
        
        if getVar('singerDead') then return end
        playAnim('singer', 'idle', true)
        doTweenX('singer', 'singer', stats[stats.name..skin].x2, 1, 'expoOut')
    end

end


-------------------------- custom funcs
function sprite()
    skin = getDataFromSave('TH2L', stats.name..'skin') or ''

    makeAnimatedLuaSprite('singer', 'singer/'..(stats.name)..skin, stats[stats.name..skin].x2, stats[stats.name..skin].y); addLuaSprite('singer')
    setProperty('singer.antialiasing', false)

    for i = 1, #anims do addAnimationByPrefix('singer', anims[i], anims[i], 8, false) end
    for i = 1, #loops do addAnimationByPrefix('singer', loops[i], loops[i], 8, true) end

    addAnimationByPrefix('singer', 'block2', 'block', 8, false)
end


function modStats(t, v)
    if t == 'maxhp' then
        setVar('singerMaxHP', getVar('singerMaxHP')+v)
        setVar('singerHP', getVar('singerHP')+v)

    elseif t == 'block' then
        setVar('singerBlock', getVar('singerBlock')+v)
    end
end


function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end