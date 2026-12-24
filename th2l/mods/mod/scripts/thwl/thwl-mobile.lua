

pos = {
    ['pause'] = {1177, 40, .667},
    -- 'custom'
    ['basic'] = {1010, 440, 1.9},
    ['sec'] = {1020, 220, 1.5},
    ['special'] = {830, 300, 1.5},
    ['block'] = {30, 280, 1.7},
    ['switch'] = {120, 470, 1.7},

    ['1item'] = {10, 170, 1},
    ['2item'] = {110, 170, 1},

    -- singer's
    ['block_'] = {50, 330, 1.8},
    ['switch_'] = {1030, 330, 1.8},

    ['1item_'] = {10, 170, 1},
    ['2item_'] = {110, 170, 1},
}

notes = {249, 415, 738, 904, .92}
alpha = .25

function onCreate()
    setSave('mobile', true)
    --

    if loadedSongName == 'arena' then
        dir = 'arena/'
        k = 1.4
    else
        dir = 'ui/'
        k = 1
    end
    

    btn('pause', true); setProperty('btn_pause.alpha', 1)

    btn('basic', true)
    btn('sec', true)
    if loadedSongName == 'arena' then
        btn('block', true)
    end

    edit('btn_special', pos['special'], 'special'); setVar('special_scale', pos['special'][3]*k)

    if loadedSongName ~= 'arena' then
        edit('btn_specialActived', pos['special'])
        edit('btn_specialFX', pos['special'], nil, 4 * pos['special'][3])
        edit('btn_specialBar', pos['special'])

        if getVar('fighterName') == 'mei' then
            edit('btn_sun1', pos['special'])
            edit('btn_sun2', pos['special'])
            edit('btn_sun3', pos['special'])

            edit('btn_suns1', pos['special'], nil, -85 * pos['special'][3])
            edit('btn_suns2', pos['special'], nil, -85 * pos['special'][3])
            setProperty('btn_suns1.x', getProperty('btn_suns1.x') - (20 * pos['special'][3]))

            scaleObject('btn_sun2', 0, 0, false)
            scaleObject('btn_sun3', 0, 0, false)
        end
    else

        setProperty('btn_pass.x', 1100); setProperty('btn_pass.y', 40)
        setProperty('act_pass.x', 1100); setProperty('act_pass.y', 40)
        scaleObject('btn_pause', 1, 1, true)
        setProperty('round.x', -180); setProperty('diff.x', -180)
        setProperty('round.y', 45); setProperty('diff.y', 70)

        edit('act_special', pos['special'])
        edit('ico_special', pos['special'])
        edit('ico_special2', pos['special'])

        edit('btn_mod', pos['special'])
        for i = 1, 3 do edit('ico_mod'..i, pos['special']) end
    end

    edit('btn_block', pos['block'], 'block')
    --
    edit('btn_switch', pos['switch'], 'switch')

    if loadedSongName ~= 'arena' then
        edit('switchTxt', pos['switch'], nil, 5 * pos['switch'][3]) 
        
        setProperty('switchTxt.y', (getProperty('btn_switch.y')+getProperty('btn_switch.height'))-(44*pos['switch'][3]))
        setTextSize('switchTxt', 28*pos['switch'][3]); setTextWidth('switchTxt', getProperty('switchTxt.width')*pos['switch'][3])

        ----------- notes
        local mult = 1.3
        for i = 1, 4 do
            scaleObject('note'..i, 1.1, 1.1)
            scaleObject('splash'..i, mult*1.1, mult*1.1)
            setVar('note_scale', 1.1)
        end

    else ----------- arena switch buttom/txt
        setVar('switch_scale', pos['switch'][3]*k)

        edit('ico_switch', pos['switch'])
        
        edit('btn_self', pos['switch'])
        edit('ico_self', pos['switch'])

        edit('txt_switch', pos['switch'])

        setTextWidth('txt_switch', getProperty('btn_switch.width')*(15-pos['switch'][3]/k))
        setTextSize('txt_switch', 24*(pos['switch'][3]/k))
        setTextAlignment('txt_switch', 'left')

    end
    -----

    if getVar('allowItems') then
        for i = 1, 2 do

            setVar('slot_scale', pos[i..'item'][3]*k)
            setProperty('slot'..i..'.x', pos[i..'item'][1])
            setProperty('slot'..i..'.y', pos[i..'item'][2])
            setProperty('slot'..i..'.alpha', alpha)
            scaleObject('slot'..i, pos[i..'item'][3]*k, pos[i..'item'][3]*k, true)

            hitbox('item'..i, 
            getProperty('slot'..i..'.x'), getProperty('slot'..i..'.y'), 
            getProperty('slot'..i..'.width'), getProperty('slot'..i..'.height'))
        end

        for i = 1, 2 do
            setVar('item_scale', pos[i..'item'][3]*1.5)

            setProperty('item'..i..'.x', pos[i..'item'][1] - (10 * pos[i..'item'][3]))
            setProperty('item'..i..'.y', pos[i..'item'][2] - (10 * pos[i..'item'][3]))
            
            setProperty('item'..i..'.alpha', alpha)
            scaleObject('item'..i, pos[i..'item'][3]*1.5, pos[i..'item'][3]*1.5, true)
            ----
            setVar('item_scale', pos[i..'item'][3]*1.5)

            setProperty('item'..(i+2)..'.x', pos[i..'item'][1] - (10 * pos[i..'item'][3]))
            setProperty('item'..(i+2)..'.y', pos[i..'item'][2] - (10 * pos[i..'item'][3]))
            
            setProperty('item'..(i+2)..'.alpha', alpha)
            scaleObject('item'..(i+2), pos[i..'item'][3]*1.5, pos[i..'item'][3]*1.5, true)
            scaleObject('item'..(i+2), 0, 0, false)
        end
    end

    setProperty('btn_block.alpha', alpha)
    setVar('mobAlpha', alpha)
end

function onCreatePost()
    setMobBtn('left.pressedAlpha', 0)
    setMobBtn('down.pressedAlpha', 0)
    setMobBtn('up.pressedAlpha', 0)
    setMobBtn('right.pressedAlpha', 0)
end



local btns = {'basic', 'sec', 'switch', 'block'}
function onUpdate(delta)
    setProperty('camHUD.alpha', 1)
    for i = 1, #btns do

        if i == 3 or i == 4 then
            if mobBtnState('mob_'..btns[i], 'justPressed') then
                callOnLuas('tween', {'s', 'btn_'..btns[i], (pos[btns[i]..isSinger][3]*k)-.1, .5, 'elasticOut'})

            elseif mobBtnState('mob_'..btns[i], 'justReleased') then
                callOnLuas('tween', {'s', 'btn_'..btns[i], (pos[btns[i]..isSinger][3]*k), .5, 'elasticOut'})
            end

        else
            if mobBtnState('mob_'..btns[i], 'justPressed') then
                callOnLuas('tween', {'s', 'btn_'..btns[i], (pos[btns[i]][3]*k)-.1, .5, 'elasticOut'})

            elseif mobBtnState('mob_'..btns[i], 'justReleased') then
                callOnLuas('tween', {'s', 'btn_'..btns[i], (pos[btns[i]][3]*k), .5, 'elasticOut'})
            end
        end
    end
end


isSinger = ''
function onSwitch()
    if loadedSongName == 'arena' then return end

    if getVar('characterActive') == 'singer' then
        isSinger = '_'

        -- switch
        setProperty('btn_switch.x', pos['switch_'][1])
        setProperty('btn_switch.y', pos['switch_'][2])
        scaleObject('btn_switch', pos['switch_'][3], pos['switch_'][3], true)

        setProperty('switchTxt.x', pos['switch_'][1])
        setProperty('switchTxt.y', (getProperty('btn_switch.y')+getProperty('btn_switch.height'))-(44*pos['switch_'][3]))
        setTextSize('switchTxt', 28*pos['switch_'][3]);
        setTextWidth('switchTxt', getProperty('btn_switch.width') - (38*pos['switch_'][3]))

        setMobBtn('mob_switch.x', pos['switch_'][1])
        setMobBtn('mob_switch.y', pos['switch_'][2])
        setMobBtnSize('mob_switch', getProperty('btn_switch.width'), getProperty('btn_switch.width'))

        -- block
        setProperty('btn_block.x', pos['block_'][1])
        setProperty('btn_block.y', pos['block_'][2])
        scaleObject('btn_block', pos['block_'][3], pos['block_'][3], true)

        setMobBtn('mob_block.x', pos['block_'][1])
        setMobBtn('mob_block.y', pos['block_'][2])
        setMobBtnSize('mob_block', getProperty('btn_block.width'), getProperty('btn_block.width'))

        if getVar('allowItems') then
            for i = 1, 2 do
                setProperty('slot'..i..'.x', pos[i..'item'..isSinger][1])
                setProperty('slot'..i..'.y', pos[i..'item'..isSinger][2])

                setProperty('item'..(i+2)..'.x', pos[i..'item_'][1] - (10 * pos[i..'item'][3]))
                setProperty('item'..(i+2)..'.y', pos[i..'item_'][2] - (10 * pos[i..'item'][3]))

                setMobBtn('item'..i..'.x', getProperty('slot'..i..'.x'))
                setMobBtn('item'..i..'.y', getProperty('slot'..i..'.y'))
            end
        end

    else -----------------------
        isSinger = ''
        -- switch
        setProperty('btn_switch.x', pos['switch'][1])
        setProperty('btn_switch.y', pos['switch'][2])
        scaleObject('btn_switch', pos['switch'][3], pos['switch'][3], true)

        setProperty('switchTxt.x', pos['switch'][1] - (5 * pos['switch'][3]))        
        setProperty('switchTxt.y', (getProperty('btn_switch.y')+getProperty('btn_switch.height'))-(44*pos['switch'][3]))
        setTextSize('switchTxt', 28*pos['switch'][3])
        setTextWidth('switchTxt', getProperty('btn_switch.width') - (38*pos['switch'][3]))

        setMobBtn('mob_switch.x', pos['switch'][1])
        setMobBtn('mob_switch.y', pos['switch'][2])
        setMobBtnSize('mob_switch', getProperty('btn_switch.width'), getProperty('btn_switch.width'))

        -- block
        setProperty('btn_block.x', pos['block'][1])
        setProperty('btn_block.y', pos['block'][2])
        scaleObject('btn_block', pos['block'][3], pos['block'][3], true)

        setMobBtn('mob_block.x', pos['block'][1])
        setMobBtn('mob_block.y', pos['block'][2])
        setMobBtnSize('mob_block', getProperty('btn_block.width'), getProperty('btn_block.width'))

        if getVar('allowItems') then
            for i = 1, 2 do
                setProperty('slot'..i..'.x', pos[i..'item'..isSinger][1])
                setProperty('slot'..i..'.y', pos[i..'item'..isSinger][2])

                setProperty('item'..i..'.x', pos[i..'item'][1] - (10 * pos[i..'item'][3]))
                setProperty('item'..i..'.y', pos[i..'item'][2] - (10 * pos[i..'item'][3]))

                setMobBtn('item'..i..'.x', getProperty('slot'..i..'.x'))
                setMobBtn('item'..i..'.y', getProperty('slot'..i..'.y'))
            end
        end
    end
end


------------------------
function btn(t, b)
    makeLuaSprite('btn_'..t, 'game_interface/'..dir..t, pos[t][1], pos[t][2]); addLuaSprite('btn_'..t)
    setObjectCamera('btn_'..t, 'hud'); scaleObject('btn_'..t, pos[t][3]*k, pos[t][3]*k)
    
    if b then
        edit('btn_'..t, pos[t], t)
    end
end

function edit(t, v, n, m)
    less = m or 0
    setProperty(t..'.x', v[1]-less); setProperty(t..'.y', v[2]-less)
    scaleObject(t, v[3]*k, v[3]*k)
    setProperty(t..'.alpha', getProperty(t..'.alpha') * alpha)

    if n ~= nil then
        hitbox(n, v[1], v[2], getProperty(t..'.width'), getProperty(t..'.height'))
    end
end

function hitbox(t, x, y, w, h)
    makeMobBtn('mob_'..t, x, y, w, h)
    setMobBtn('mob_'..t..'.pressedAlpha', 0)
end


function setSave(var, v)
	setDataFromSave('TH2L', var, v)
end

function getSave(var)
	return getDataFromSave('TH2L', var)
end