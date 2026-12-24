cam = {660, 840, 1100}
ded = 0


function onCreate() -- al crear
    order = getSave('curOrder')



    if not getDataFromSave('TH2L', 'reducedfx') then
	    makeLuaSprite('switchblockfx', nil, -20, -20); addLuaSprite('switchblockfx')
	    makeGraphic('switchblockfx', 1300, 800, 'FFFFFF'); setScrollFactor('switchblockfx', 0, 0)
	    setProperty('switchblockfx.alpha', 0); setBlendMode('switchblockfx', 'subtract')
	end

    makeLuaSprite('fightBox', nil, -20, -20); addLuaSprite('fightBox')
	makeGraphic('fightBox', 1300, 800, '000000'); setScrollFactor('fightBox', 0, 0)
	setProperty('fightBox.alpha', 0);



    local fighter = getSave('fighter')

    if loadedSongName == 'drained' then
        setVar('fighterSing', true)
        setVar('fighterState', 'fight')
        fighter = 'miku'
        ded = 1
    end

    addLuaScript('assets/modpack/souls/'..fighter) -- carga al fighter

    
    if loadedSongName == 'practice' then setSave('singer', 'bf') end

    if not getVar('fighterSing') then

        if loadedSongName ~= 'arena' then
            addLuaScript('assets/modpack/souls/singer') -- carga al singer
        else
            if getSave('fighter') == 'seiko' then
                f2 = 'miku'
            elseif getSave('fighter') == 'miku' then
                f2 = 'mei'
            elseif getSave('fighter') == 'mei' then
                f2 = 'seiko'
            end

            addLuaScript('assets/modpack/souls/'..f2) -- carga al fighter 2
        end

    else

        setProperty('fightBox.visible', false)
        setVar('singerDead', true)
        cam = {620, 760, 970}

    end



    ------ ptc
	makeAnimatedLuaSprite('ptc1', 'particles/atk', 730, 360); addLuaSprite('ptc1')
	for i = 1, 3 do addAnimationByPrefix('ptc1', i, i..'atk', 15, false) end
	setProperty('ptc1.antialiasing', false); playAnim('ptc1', '1', true, false, 4)
    setProperty('ptc1.flipX', true)

    loadEnemy(); loadVars()
    switchFX('create')



    rec('_deadRec', -100, -100, screenWidth+100, screenHeight+100); setProperty('_deadRec.color', 0x000000)
    setProperty('_deadRec.alpha', 0); setScrollFactor('_deadRec', 0, 0)

    rec('_deadRed', -100, -100, screenWidth+100, screenHeight+100); setProperty('_deadRed.color', 0xFF0000)
    setProperty('_deadRed.alpha', 0); setScrollFactor('_deadRed', 0, 0)

    --- luas

    if loadedSongName ~= 'arena' then
        addLuaScript('assets/modpack/scripts/thwl/thwl-ui')
    else
        addLuaScript('assets/modpack/scripts/thwl/thwl-arena')
    end

    if getSave('pet') ~= nil or loadedSongName == 'arena' then
        addLuaScript('assets/modpack/souls/pet')
    end

    addLuaScript('assets/modpack/scripts/modules/fx')
    addLuaScript('assets/modpack/scripts/modules/dmgNums')
    addLuaScript('assets/modpack/scripts/modules/critic')

    if loadedSongName ~= 'practice' then  --- pause menu
        addLuaScript('assets/modpack/scripts/modules/pause')
    else ----------------------------------- practice menu/system
        addLuaScript('assets/modpack/scripts/modules/manual')
    end

    

    if getVar('allowItems') then
        addLuaScript('assets/modpack/scripts/modules/items')
    end

    setProperty('camFollow.y', 600); lessZoom = 0

    if difficultyName == 'COOP' then
        coopFix()
    end

    setPropertyFromClass('backend.Conductor', 'offset', getSave('offset') or 0)
end

function coopFix()
    setVar('enemyMaxHP', getVar('enemyMaxHP')*1.7)
    setVar('enemyHP', getVar('enemyHP')*1.7)
    setVar('enemyDMG', getVar('enemyDMG')*2)

    setVar('fighterMaxHP', getVar('fighterMaxHP')+getVar('singerMaxHP'))
    setVar('fighterHP', getVar('fighterMaxHP'))

    setProperty('defaultCamZoom', 1)
    setProperty('camFollow.y', 570)

    --setProperty('cpuControlled', true)

    cam = {750, 910, 980}

    lessZoom = -0.1
end

function loadVars()
    -- battleground
    if loadedSongName == 'arena' then
        setVar('arenaEnemies', 5)
        setVar('arenaWave', 0)
    end
    -- items/cards
    setVar('extraDmg', 0)
	setVar('absortion', false)
	setVar('healing', false)
	setVar('enemyPoison', false)
	setVar('switchExtraDmg', false)
	setVar('switchDmg', false)
	setVar('enemyHeal', false)
    setVar('enemyExtraHP', 0)

    setVar('itemSoda', 1); setVar('itemChili', 1)
    setVar('singerRevive', false)
    setVar('fighterRevive', false)
    setVar('fighter2Revive', false)

    -- rank
    setVar('rank', 1); setVar('rankPoints', 10); setVar('rankDiff', 15)
    setVar('OVERKILL', true)

    -- basic
    setProperty('boyfriend.stunned', true)
    setVar('characterActive', 'fighter')
    setVar('fighterBar', 0)
    setVar('cooldownTime', 0)
    setVar('maxSwitches', 3);
    setVar('practiceMode', false)
    setVar('cds', 0)
    setVar('criticVal', 2.5); setVar('criticProb', 10)

    v = (loadedSongName == 'practice' or loadedSongName == 'arena' or difficultyName == 'COOP')
    setVar('enableFight', v)
    setVar('allowItems', not v)

    if difficultyName == 'COOP' then setProperty('boyfriend.stunned', false) end

    -- results info:
	setVar('goodAccu', 1); setVar('totalAccu', 1)
	setVar('maxCombo', 0); setVar('misses', 0)

	setVar('totalRP', 0); setVar('switchBlocks', 0)
	setVar('itemsUsed', 0)

    setVar('extraPlayback', 0)


    --- orders

    if order == 'switch' or loadedSongName == 'practice' then
        setVar('maxSwitches', 999)
    end
    if order == 'speedup' then
        setVar('extraPlayback', .12)
    end
    if order == 'weak' then
        setVar('enemyHP', getVar('enemyHP')/2)
    end


    --
    setVar('switches', getVar('maxSwitches'))

    -- layers
    setVar('orderLow', getObjectOrder('fighter'))
    setVar('orderHigh', getObjectOrder('enemy'))
end

function onSongStart()
    setSoundVolume(_, getDataFromSave('TH2L', 'music'))
    
    if getVar('fighterSing') then
        onSwitch()
    end

    if order == 'sing' then
        setVar('fighterMaxHP', 1)
        setVar('fighterHP', 0)
    end

    if order == 'fight' then
        setVar('singerMaxHP', 1)
        setVar('singerHP', 0)
        setVar('enableFight', true)
        setVar('enemyMaxHP', getVar('enemyMaxHP')*1.5)
        setVar('enemyHP', getVar('enemyMaxHP'))
    end

    if order == 'entity' then
        addLuaScript('scripts/curses/sunSpawn')
        addLuaScript('scripts/curses/bloomSpawn')
    end

    if order == 'fragile' then
        setVar('singerHP', 1.1); setVar('singerMaxHP', 1.1)
        setVar('fighterHP', 1.1); setVar('fighterMaxHP', 1.1)
    end

    if order == 'blind' or loadedSongName == 'arena' then
        rec('blindfx', -50, -50, 1400, 900); setProperty('blindfx.color', 0x262636)
        setScrollFactor('blindfx', 0, 0); setBlendMode('blindfx', 'darken')
    end

    if loadedSongName == 'arena' then
        setProperty('blindfx.visible', false)
    end

    if difficultyName == 'COOP' then
        setVar('enableFight', true)
    end

    setProperty('playbackRate', getVar('extraPlayback')+getVar('itemChili'))
end

function loadEnemy()
    enemies =  {
        ['erazor-day'] = 'dummy',
        -- act 1
        ['erazor'] = 'young',
        ['erazor-fem'] = 'fem',
        ['erazor-male'] = 'male',
        ['erazor-magma'] = 'magma',
        -- act 2
        ['miraplaza'] = 'neva',
        -- extras
        ['halloween'] = 'teto',
        -- modes
        ['arena'] = 'common',
    }
    setVar('enemyName', enemies[getVar('stageName')])
    addLuaScript('assets/modpack/scripts/modules/enemy')
end

xp = 1080; yp = 670
function switchFX(t, c)
	if t == 'create' then
		if sbcreated == nil then
			sbcreated = true

			for j = 0, 4 do
				for i = 0, 6 do
					makeLuaSprite(j..'sbfx_'..i, 'textures/erazor'..i, xp, yp); addLuaSprite(j..'sbfx_'..i, false); setProperty(j..'sbfx_'..i..'.antialiasing', false)
					scaleObject(j..'sbfx_'..i, 0, 0, false); callMethod(j..'sbfx_'..i..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
				end
			end
		end


	else --------- anim

		if sbcreated ~= nil then
			j = getRandomInt(0,4)
			i = getRandomInt(0,6)

            if c == 'red' then
                callMethod(j..'sbfx_'..i..'.setColorTransform', {1, 1, 1, 1, 255, 0, 0, 0})
            end

			scaleObject(j..'sbfx_'..i, 1, 1, false)
			startTween(j..'sbfx_s'..i, j..'sbfx_'..i..'.scale', {x = 0, y = 0}, 1, {ease = 'linear'})

			setProperty(j..'sbfx_'..i..'.angle', getRandomInt(-120,120))
			doTweenAngle(j..'sbfx_ang'..i, j..'sbfx_'..i, getRandomInt(-120,120), 1)

			setProperty(j..'sbfx_'..i..'.y', yp+getRandomInt(-20,20))
			doTweenY(j..'sbfx_y'..i, j..'sbfx_'..i, yp+getRandomInt(-120,120), 1, 'circOut')

			setProperty(j..'sbfx_'..i..'.x', xp)
			doTweenX(j..'sbfx_x'..i, j..'sbfx_'..i, xp-getRandomInt(-50,240), 1, 'circOut')
		end
	end
end




-- 🦅 aguila


function onEvent(n, v1, v2)
    if n == 'fight' then
        setVar('enableFight', not getVar('enableFight'))

        if getVar('enableFight') then
            setProperty('fightBox.alpha', .5);
            callOnLuas('flashObj', {'fightBox'})
        else
            callOnLuas('tween',{'a', 'fightBox', 0, 1})
        end

        if getVar('fighterSing') then
            onSwitch()
        end
    end

    if n == 'cameraMode' then -- cam focus

        if not getVar('stopGame') and not deadState then

            if v1 == '0' or v1 == 'opponent' then v = 1 end
            if v1 == '1' or v1 == 'both' then v = 2 end
            if v1 == '2' or v1 == 'player' then v = 3 end

            focus(cam[v], 1, v2)
        end
    end

    if (n == 'camBop' or n == 'coolBop') and not getVar('stopGame') then

        if luaSpriteExists('beatShad') then
            setProperty('beatShad.alpha', 0.7*getSave('music'))
            doTweenAlpha('beatShad', 'beatShad', 0, .6, 'expoOut')
        end
    end
end

chars = {'singer', 'fighter', 'fighter2'}
function onTimerCompleted(t)
    -- ANIMs

    if t == 'atroxDeadAnim' then
        deadState = true
        setProperty('enemy.scale.y', 200)
        doTweenAlpha('enemyA', 'enemy', 0.4, 2, 'circOut')

        rec('atroxLight', 450, 0, 300, 1000)
        doTweenX('atroxLightX', 'atroxLight.scale', 1.5, 4, 'expoOut')
        doTweenAlpha('atroxLightA', 'atroxLight', 0.2, 4, 'linear')
        

        for i = 1, 25 do -- lineas
            rec(i..'atroxPtc', 500+getRandomInt(-150,350), 800+getRandomInt(-250,550), getRandomInt(10, 40), getRandomInt(10, 40))

            doTweenY(i..'atroxPtcY', i..'atroxPtc', getProperty(i..'atroxPtc.y')-getRandomInt(50,150), 2, 'circOut')
            startTween(i..'atroxPtcS', i..'atroxPtc.scale', {x = getRandomFloat(0, .7), y =getRandomFloat(1, 2)}, 1, {ease = 'circOut'})

            setProperty(i..'atroxPtc.alpha', getRandomFloat(0,1))
        end

        for i = 1, 25 do
            rec(i..'atrox2Ptc', 500+getRandomInt(-150,350), 800+getRandomInt(-250,550), 15, 15)
            setProperty(i..'atrox2Ptc.alpha', getRandomFloat(0,1))

            doTweenY(i..'atrox2PtcY', i..'atrox2Ptc', getProperty(i..'atrox2Ptc.y')-getRandomInt(50,150), 2, 'circOut')
            doTweenAngle(i..'atrox2PtcAng', i..'atrox2Ptc', getRandomInt(-100,100), 2, 'circOut')

            v = getRandomFloat(0, .7)
            startTween(i..'atrox2PtcS', i..'atrox2Ptc.scale', {x = v, y = v}, 2, {ease = 'linear'})
        end

        setProperty('camGame.zoom', 1.5)
        thZoom(1.1, .5, 'expoOut')

        addLuaScript('assets/modpack/scripts/thwl/thwl-end')

        callOnLuas('endingType', {'crushing'})
    end

    if t == 'atroxCrushAnim' then ---- ERAZOR CRUSH (BATTLEGROUND)

        callOnLuas('arenaCrush')

        rec('atroxLight', 450, 0, 300, 1000)
        doTweenX('atroxLightX', 'atroxLight.scale', 1.5, 1, 'expoOut')
        doTweenAlpha('atroxLightA', 'atroxLight', 0, 1, 'linear')
        

        for i = 1, 25 do -- lineas
            rec(i..'atroxPtc', 500+getRandomInt(-150,350), 800+getRandomInt(-250,550), getRandomInt(10, 40), getRandomInt(10, 40))

            doTweenY(i..'atroxPtcY', i..'atroxPtc', getProperty(i..'atroxPtc.y')-getRandomInt(50,150), 2, 'circOut')
            startTween(i..'atroxPtcS', i..'atroxPtc.scale', {x = 0, y = 2}, 1, {ease = 'circOut'})

            setProperty(i..'atroxPtc.alpha', getRandomFloat(0,1))
        end

        for i = 1, 25 do
            rec(i..'atrox2Ptc', 500+getRandomInt(-150,350), 800+getRandomInt(-250,550), 15, 15)
            setProperty(i..'atrox2Ptc.alpha', getRandomFloat(0,1))

            doTweenY(i..'atrox2PtcY', i..'atrox2Ptc', getProperty(i..'atrox2Ptc.y')-getRandomInt(50,150), 2, 'circOut')
            doTweenAngle(i..'atrox2PtcAng', i..'atrox2Ptc', getRandomInt(-100,100), 1, 'circOut')

            startTween(i..'atrox2PtcS', i..'atrox2Ptc.scale', {x = 0, y = 0}, 1, {ease = 'linear'})
        end

        setProperty('camGame.zoom', 1.5)
        thZoom(1.1, .5, 'expoOut')
        
    end





    ------------ PLAYER DEAD

    for i = 1, #chars do
        if t == chars[i]..'Ghost' then
            startTween('playbackTwn', 'game', {playbackRate = getVar('extraPlayback')+getVar('itemChili')}, 1, {ease = 'expoOut'})

            doTweenAlpha('_deadRec', '_deadRec', 0, .5, 'expoOut')
            thZoom(1.1, .5, 'expoOut'); focus('b', 1, 'expoOut')

            setProperty('camHUD.alpha', 1)

            deadState = false

            for f = 1, 6 do switchFX() end

            if chars[i] == 'singer' then
                x = 100
            else
                x = 450
            end

            for j = 1, 4 do
                -- sprts
                makeAnimatedLuaSprite(chars[i]..'Ghost'..j, 'death/'..getVar(chars[i]..'Name'), getProperty(chars[i]..'.x')+x, getProperty(chars[i]..'.y')+170-(30*j))
                addLuaSprite(chars[i]..'Ghost'..j); setProperty(chars[i]..'Ghost'..j..'.antialiasing', false); 
                addAnimationByPrefix(chars[i]..'Ghost'..j, 'idle', 'idle', 6)
                scaleObject(chars[i]..'Ghost'..j, 1.2, 1.2, false)

                -- twns
                if j ~= 4 then
                    startTween(chars[i]..'GhostS'..j, chars[i]..'Ghost'..j..'.scale', {x = 1, y = 1}, 1, {ease = 'elasticOut'})
                else
                    doTweenAlpha(chars[i]..'GhostA'..j, chars[i]..'Ghost'..j, 0, 1, 'circOut')
                    startTween(chars[i]..'GhostS'..j, chars[i]..'Ghost'..j..'.scale', {x = 1.5, y = 1.5}, 1, {ease = 'linear'})
                end

                doTweenY(chars[i]..'GhostY'..j, chars[i]..'Ghost'..j, -300 -((j-1)*30), 4)
            end

            setBlendMode(chars[i]..'Ghost4', 'add')
            setProperty(chars[i]..'Ghost2.alpha', .5); setBlendMode(chars[i]..'Ghost2', 'add')
            setProperty(chars[i]..'Ghost1.alpha', .2); setBlendMode(chars[i]..'Ghost1', 'add')
            
            

            removeLuaSprite(chars[i])
            ded = ded + 1

            if ded > 1 then
                addLuaScript('assets/modpack/scripts/thwl/thwl-end')
                callOnLuas('endingType', {'defeat'})
            else
                if getVar('characterActive') == chars[i] then
                    onSwitch()
                end
            end

            playSound('death2', getSave('sound'), 'death')

        end
    end

    -- VARs
	if t == "unBlock" then
		setVar('perfectBlocking', false)
	end

	if t == "unSwitch" then
		setVar('switchBlocking', false)
	end

    if t == "unCoop" then
		setVar('coopSwitching', false)
	end

	if t == "switches" and getVar('maxSwitches') ~= 999 then
		setVar('switches', getVar('switches')+1)

        if getVar('switches') > getVar('maxSwitches') then
            setVar('switches', getVar('maxSwitches'))
        end

        if getVar('switches') < getVar('maxSwitches') then
	        runTimer(t, 10)
        end
	end

    if t == 'forceSwitch' then
        onSwitch()
    end
end


function onUpdate(elapsed)
    delta = elapsed

    if getVar('stopGame') then return end

-- DEBUG

    if keyboardPressed('SHIFT') and getProperty('_info.visible') then
        if keyboardJustPressed('F1') then
            setVar(getVar('characterActive')..'HP', getVar(getVar('characterActive')..'HP')+2)
        end

        if keyboardJustPressed('F2') then
            setVar('enemyHP', 0)
        end

        if keyboardJustPressed('F4') then
            setVar(getVar('characterActive')..'HP', 0)
        end

        if keyboardJustPressed('F6') then
            callOnLuas('onEnemyATK', {'basic', false})
        end
    end


-- VARS

    if getVar('cooldownTime') > 0 then -- FIGHTER COOLDOWN
        setVar('cooldownTime', getVar('cooldownTime') - delta)
    end

    for i = 1, 3 do -- CHARACTERS DEAD
        if luaSpriteExists(chars[i]) and not getVar(chars[i]..'Dead') and getVar(chars[i]..'HP') < 1 then
            if not getVar(chars[i]..'Revive') then
                onKill(chars[i])
            else
                onRevive(chars[i])
            end
        end
    end

    if getVar('enemyHP') < 1 and not deadState then -- CRUSHING

        v = getRandomFloat(-0.1,0.1)*getProperty('enemy.colorTransform.blueOffset')
        setProperty('enemy.x', getProperty('enemy.x') + v)
        setProperty('enemy.y', getProperty('enemy.y') + v)

        if loadedSongName ~= 'arena' then
            onCrush()
        else
            arenaCrush()
        end
    end

    if not getVar('stopGame') and getVar('rankPoints') > 15 then
		setVar('rankPoints', getVar('rankPoints') - ((elapsed*1.1) * (getVar('rank')*.5)))
	end


    


-- INPUT

    if deadState then return end

    if input('j', 'item1', 1) then
        itemInput(1)
    end

    if input('j', 'item2', 2, true) then
        itemInput(2)
    end

    if input('j', 'pet', 1) then
        if luaSpriteExists('bunjo') and getProperty('bunjo.visible') and getProperty('bunjo.animation.name') ~= 'anim' then
            playSound('ui/locked', getSave('sound'))
        else
            callOnLuas('petPet')
        end
    end
 
    -- UNIVERSAL
        -- SWITCH
    if input('j', 'switch', 2, true) and not getVar('no_switch') then

        if not getVar('fighterSing') and ded == 0 then
		    setVar('switchBlocking', true)
            
        elseif getVar('fighterSing') then
            setVar('switchBlocking', true)
        end

        if difficultyName ~= 'COOP' then
            runTimer('unSwitch', 0.15)
        else
            runTimer('unSwitch', .3) -- for coop
        end
		

        if difficultyName ~= 'COOP' and not getVar('fighterSing') then
            if ded == 0 then
                onSwitch()

                playSound('switch', getSave('sound'), 'switch')
                setSoundPitch('switch', getRandomFloat(0.95, 1.05))
            end

        else
            playSound('scrollMenu', getSave('sound'), 'autoBlock')
            setSoundPitch('autoBlock', getRandomFloat(1.5, 1.6))
        end

	end


    if input('j', 'switch', 2, true) and loadedSongName == 'arena' and ded ~= 0 then
        setVar('switchBlocking', true)

        runTimer('unSwitch', .3)
    end



    if input('j', 'auto', 1) and difficultyName == 'COOP' then
        setVar('coopSwitching', true)
		runTimer('unCoop', .3)

        playSound('scrollMenu', getSave('sound'), 'autoBlock2')
        setSoundPitch('autoBlock2', getRandomFloat(2, 2.1))
    end


       -- BLOCK
    if input('j', 'block', 2, true) then -- block
        onBlock(1)

    end

	if input('r', 'block', 2, true) then
        onBlock(0)
    end
    

    if getVar('enableFight') then -- FIGHTER

        -- BASIC ATTACK
        if input('j', 'basic', 2, true) and not getVar('no_basic') then
            callOnLuas('onBasicATK')
        end
        
        -- SECONDARY ATTACK
        if input('j', 'sec', 2, true) and not getVar('no_sec') then
            callOnLuas('onSecATK')
        end

        -- SPECIAL ATTACK
        if input('j', 'special', 2, true) and not getVar('no_special') then
            callOnLuas('onSpecialATK')
        end
    end

end

function onUpdatePost()

    if order == 'switch' then
        setVar('enemyStun', false); setVar('enemyParry', false)
    end


    if getVar('stopGame') and getVar('enemyHP') < 1 and not deadState then -- CRUSHING

        v = getProperty('enemy.colorTransform.blueOffset')*delta

        setProperty('enemy.x', getProperty('enemy.x') + (getRandomFloat(-0.5,0.5)*v))
        setProperty('enemy.y', getProperty('enemy.y') + (getRandomFloat(-0.5,0.5)*v))
        setProperty('enemy.scale.x', getProperty('enemy.scale.x') + (getRandomFloat(-0.001,0.001)*v))
        setProperty('enemy.scale.y', getProperty('enemy.scale.y') + (getRandomFloat(-0.001,0.001)*v))

        callOnLuas('camShake', {v*0.1})
    end
end






combo = 0
total = 0
good = 0
function goodNoteHit(id, dir, type, long)
    if getVar('stopGame') then return end
    local r = getPropertyFromGroup('notes',id,'rating')

    if not long then
        setVar('totalAccu', getVar('totalAccu')+1)
        combo = combo + 1
        if getVar('maxCombo') < combo then
            setVar('maxCombo', combo)
        end

        if r == 'sick' then
            setVar('goodAccu', getVar('goodAccu')+1)
            rankPoints(.65, '')
        end

        rankPoints(.4, '')
        callOnLuas('onUpdateBlood')

    end

    rankPoints(.05, '')
end

function noteMiss(id, dir, type, long)
    if getVar('stopGame') then return end

    if not long then
        combo = 0

        setVar('misses', getVar('misses')+1)
        rankPoints(-5, '')
    end

    

    callOnLuas('onUpdateBlood')
end

function noteMissPress()

	if getVar('practiceMode') then return end
	if getVar('singerDead') then return end
	if songName == 'PRACTICE' then return end

	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.1, 60) end

	rankPoints(-4, '')
end















-- th2l funcs

function rankPoints(points, name, color)

	if songName == 'PRACTICE' then return end

	setVar('totalRP', getVar('totalRP') + points)

	setVar('rankPoints', getVar('rankPoints') + points)
	callOnLuas('rankPoints', {points, name, color})

	if getVar('rankPoints') < 0 then setVar('rankPoints', 0) end

	if getVar('rank') < 7 then -- si no es C+
		if getVar('rankPoints') >= (getVar('rank')+1)*getVar('rankDiff') then
			setVar('rank', getVar('rank')+1)

		elseif getVar('rank') > 1 and getVar('rankPoints') < getVar('rank')*getVar('rankDiff') then
			setVar('rank', getVar('rank')-1)
		end
	end

end

function itemInput(v)
    if getVar('characterActive') == 'fighter' then
        n = 0
    else
        n = 2
    end

    if getSave('slot'..(v+n)) == 'empty' then return end

    callOnLuas('useItem', {getSave('slot'..(v+n)), v+n})

end

function onBlock(v)
    if order == 'switch' then return end
    if getVar(getVar('characterActive')..'Dead') or getVar('stopGame') then return end

    cancelTimer(getVar('characterActive')..'Idle')

    if v == 1 then
        if getProperty(getVar('characterActive')..'.animation.name') ~= 'block' then
            playAnim(getVar('characterActive'), 'block', true)
        end

        if not getVar('no_pblock') then
            setVar('perfectBlocking', true)
		    runTimer('unBlock', 0.2)
        end

    else
        playAnim(getVar('characterActive'), 'idle', true)
    end

    callOnLuas('onUpdateBlood')
end

function onSwitch()

    if not getVar('fighterSing') then --------------------- NORMAL SWITCH

        if luaSpriteExists(getVar('characterActive')) then
            playAnim(getVar('characterActive'), 'idle', true)
        end


        if getVar('characterActive') == 'fighter' then
            if loadedSongName ~= 'arena' then
                setVar('characterActive', 'singer')
            else
                setVar('characterActive', 'fighter2')
            end
        else
            setVar('characterActive', 'fighter')
        end

    else ------------------------------------------ FIGHTER-SING

        if getVar('fighterState') == 'sing' then
            setVar('fighterState', 'fight')
        else
            setVar('fighterState', 'sing')
        end

    end

    callOnLuas('onSwitch')
end

function switchBlock()
    if not getVar('LHS') then
        setVar('switches', getVar('switches')-1)
    end

    setVar('switchBlocks', getVar('switchBlocks')+1)
	runTimer('switches', 10)

    if difficultyName == 'COOP' then
        healChar('fighter', 4)
    end


    setProperty('camGame.zoom', getProperty('camGame.zoom')+0.2)
	callOnLuas('thZoom', {1.1, 1.2, 'expoOut'})
    
    callOnLuas('flashFX')
    for i = 1, 6 do switchFX() end
    

    setVar('fighterBar', 10)

    instaFocus('p'); focus('b')
    
	playSound('switchblock', .7*getSave('sound'), 'switchblock')
	setSoundPitch('switchblock', getRandomFloat(0.95, 1.05))

    setProperty('switchblockfx.color', 0xDD5500)
	setProperty('switchblockfx.alpha', 1)
	doTweenAlpha('switchblockfx', 'switchblockfx', 0, 0.6)

    if loadedSongName ~= 'arena' and difficultyName ~= 'COOP' and not getVar('fighterSing') then
        onSwitch()
    end

    playAnim(getVar('characterActive'), 'block2', true)

    if luaSpriteExists(getVar('characterActive')) and getVar('characterActive') ~= 'singer' then
        setObjectOrder(getVar('characterActive'), getVar('orderLow'));
    end

    setObjectOrder('ptc1', getVar('orderLow')+1);


    rankPoints(15, 'switchblock') -- RP

    callOnLuas('switchBlock')
end


function healChar(char, v)
    if getVar(char..'Dead') then return end
    if order == 'noheal' then return end
    if getVar(char..'HP') >= (getVar(char..'MaxHP')*2) then return end

    setVar(char..'HP', getVar(char..'HP')+v)
    setProperty(char..'.colorTransform.greenOffset', 255)
    startTween(char..'Heal', char..'.colorTransform', {greenOffset = 0}, 1, {ease = 'expoOut'})

    playSound('heal', getSave('sound'), 'heal')
    callOnLuas('makeIndicator', {'heal', 2})

    if getVar(char..'HP') > (getVar(char..'MaxHP')*2) then
        setVar(char..'HP', getVar(char..'MaxHP')*2)
    end

    callOnLuas('onUpdateBlood')
end

deadState = false
function onKill(char)

    if char == 'singer' then setProperty('boyfriend.stunned', true) end

    if difficultyName == 'COOP' then setVar('singerHP', 0) end

    --if loadedSongName == 'arena' then callOnLuas('LHS') end
    setProperty('camHUD.alpha', 0)

    cancelTimer(char..'Idle')

    callOnLuas('camShake', {7})
    deadState = true

    setVar(char..'Dead', true)
    playAnim(char, 'hurt', true, true, 0);
    playSound('death', getSave('sound'), 'death')

    ------
    doTweenAlpha('_deadRec', '_deadRec', 1, 1, 'expoOut')

    setObjectOrder(char, getObjectOrder('_deadRed')+1)

    cancelTween('camPos')
    thZoom(1.3, .01, 'expoOut'); setProperty('camFollow.x', cam[3])
    startTween('playbackTwn', 'game', {playbackRate = 0.2}, 1, {ease = 'expoOut'})

    rankPoints(-15, '')

    runTimer(char..'Ghost', 1.1)

    if loadedSongName == 'arena' and ded > 0 then
        cancelTimer(char..'Ghost')
        runTimer('sunDeath', .5)
        doTweenAlpha('camHUD', 'camHUD', 0, .3)
    end
end

function onRevive(char)
    callOnLuas('flashFX')
    setVar(char..'HP', getVar(char..'MaxHP')+2)
    setVar(char..'Revive', false)

    if loadedSongName == 'arena' then
        setVar('fighterRevive', false)
        setVar('fighter2Revive', false)
    end

    setProperty(char..'.colorTransform.redOffset', 255)
    setProperty(char..'.colorTransform.greenOffset', 210)
    startTween(char..'Revive', char..'.colorTransform', {redOffset = 0, greenOffset = 0}, 1.5, {ease = 'linear'})

    -- sfx
    playSound('ui/results/rank', .7*getSave('sound'), 'revive1'); setSoundPitch('revive1', getRandomFloat(1.3,1.4))
    playSound('ui/solar_reward', .7*getSave('sound'), 'revive2'); setSoundPitch('revive2', getRandomFloat(1.3,1.4))



    callOnLuas('coloredVignetteFX', {0xFFFF00, 2})

    makeLuaText('revived', 'REVIVED ', 1280, 0, 280); addLuaText('revived'); setTextColor('revived', 'FFFF00'); setScrollFactor('revived', 0, 0)
    setTextFont('revived', 'rapid.otf'); setTextSize('revived', 200); setBlendMode('revived', 'add'); setObjectCamera('revived', 'game')
    doTweenAlpha('revived', 'revived', 0, .6)
end


function onCrush()
    setVar('stopGame', true)

    cancelTimer('enemyIdle')
    removeSpriteShader('enemy')
    playAnim('enemy', 'hurt', true)
    cancelTween('camZoom')

    callOnLuas('stop_double')

    if getVar('atroxEnemy') then

        doTweenZoom('camZoom','camGame', 1.3, 1, 'circIn'); focus('e', 1, 'circIn')
        startTween('playbackTwn', 'game', {playbackRate = 0.2}, 1, {ease = 'circIn'})
    
        startTween('enemyC', 'enemy.colorTransform', {redOffset = 255, greenOffset = 255, blueOffset = 255}, 1, {ease = 'linear'})
        runTimer('atroxDeadAnim', 1)
    else

        setProperty('defaultCamZoom', 1.4)
        setProperty('camGame.zoom', 1.6)
        focus(550, .1); setProperty('camFollow.y', 630)
        playAnim('enemy', 'crush', true)

        if luaSpriteExists('d_enemy') then
            cancelTween('d_enemy'); cancelTween('d_enemy2')
            playAnim('d_enemy', 'crush', true)
        end

        callOnLuas('flashFX', true); callOnLuas('camShake', {157, .8})

        addLuaScript('assets/modpack/scripts/thwl/thwl-end')
        callOnLuas('endingType', {'crushing'})

    end

    

    setObjectOrder('_deadRec', getVar('orderLow')-2)
    doTweenAlpha('_deadRec', '_deadRec', .7, 1, 'circIn')
end

function arenaCrush()
    setVar('enemyHP', getVar('enemyMaxHP'))
    playSound('defeat', getVar('sound'), 'crush')
    startTween('enemyC', 'enemy.colorTransform', {redOffset = 255, greenOffset = 255, blueOffset = 255}, .02, {ease = 'linear'})
    runTimer('atroxCrushAnim', .1)
end






function onEndSong()
    if getVar('stopGame') or loadedSongName == 'arena' or loadedSongName == 'practice' then return end

    addLuaScript('assets/modpack/scripts/thwl/thwl-end')
    callOnLuas('endingType', {'draw'})
end








------ CUSTOM FUNCS

function instaFocus(x, plus)
    if getDataFromSave('TH2L', 'reducedmove') or deadState or getVar('stopGame') then return end

    if x == 'e' then x = cam[1] end
    if x == 'b' then x = cam[2] end
    if x == 'p' then x = cam[3] end

    cancelTween('camPos')
    setProperty('camFollow.x', (x or 0) + (plus or 0))
end

function focus(x, t, s)
    if getDataFromSave('TH2L', 'reducedmove') then t = 2; s = 'sineInOut' end

    if t == .01 then instaFocus(x) return end

    if x == 'e' then x = cam[1] end
    if x == 'b' then x = cam[2] end
    if x == 'p' then x = cam[3] end

    if s == '' then s = 'circOut' end

    doTweenX('camPos','camFollow', x, t or 1, s or 'circOut')
end

function thZoom(z, t, s)
    if getVar('stopGame') then return end

    if s == '' then s = 'circOut' end
    doTweenZoom('camZoom','camGame', z+lessZoom, t, s or 'circOut')
end


function input(type, key, gmp, player2)

    local gamepads = getPropertyFromClass('flixel.FlxG', 'gamepads.numActiveGamepads')

    local device = 'device'
    if difficultyName == 'COOP' and player2 then device = 'device2' end

    if getSave(device) ~= 'gamepad' then 

        if not getSave('mobile') then ------- KEYBOARD

            local keySave = 'key_'
            if difficultyName == 'COOP' and player2 then keySave = 'key2_' end


            if type == 'j' then
                return keyboardJustPressed(getSave(keySave..key))
            elseif type == 'p' then
                return keyboardPressed(getSave(keySave..key))
            elseif type == 'r' then
                return keyboardReleased(getSave(keySave..key))
            end

        else ------------------------------------------------- MOBILE

            if type == 'j' then
                return mobBtnState('mob_'..key, 'justPressed')
            elseif type == 'p' then
                return mobBtnState('mob_'..key, 'pressed')
            elseif type == 'r' then
                return mobBtnState('mob_'..key, 'justReleased')
            end

        end

    else ------------------------------------ GAMEPAD

        local curGmp = 0
        local keySave = 'gmp_'
        if difficultyName == 'COOP' and player2 then
            keySave = 'gmp2_'
            if gamepads > 1 then curGmp = 1 end
        end




        if type == 'j' then
            return gamepadJustPressed(curGmp, getSave(keySave..key))
        elseif type == 'p' then
            return gamepadPressed(curGmp, getSave(keySave..key))
        elseif type == 'r' then
            return gamepadReleased(curGmp, getSave(keySave..key))
        end

        

    end
end



-- saves
function setSave(save, name) setDataFromSave('TH2L', save, name) end
function getSave(save) return getDataFromSave('TH2L', save) end

function rec(tag, x, y, w, h)
    makeLuaSprite(tag, nil, x, y); addLuaSprite(tag, true); makeGraphic(tag, w, h, 'FFFFFF')
end

function onCountdownStarted() -- disable note rgb
	for i = 0, getProperty('unspawnNotes.length') - 1 do
	    setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
	end
end

function overlaps(obj)
    mX = getMouseX('other')
    mY = getMouseY('other')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end

function tween(type, obj, target, time, tween)
    if type == 'x' then
        doTweenX(type..obj,obj,target,time,tween)
    elseif type == 'y' then
        doTweenY(type..obj,obj,target,time,tween)
    elseif type == 'a' then
        doTweenAlpha(type..obj,obj,target,time,tween)
    elseif type == 'ang' then
        doTweenAngle(type..obj,obj,target,time,tween)
    elseif type == 'c' then
        doTweenColor(type..obj,obj,target,time,tween)
    elseif type == 's' then
        startTween(type..obj,obj..'.scale',{x = target, y = target},time,{ease = tween})
    end
end

function flashObj(t, v)
    g = 255
    if v == 'soft' then g = 160 end

    setProperty(t..'.colorTransform.redOffset', g)
    setProperty(t..'.colorTransform.greenOffset', g)
    setProperty(t..'.colorTransform.blueOffset', g)
    startTween(t..'_flashObj', t..'.colorTransform', {redOffset = 0, greenOffset = 0, blueOffset = 0}, 1, {ease = 'expoOut'})
end