local singName = {
	{'singLEFT'},
	{'singDOWN'},
	{'singUP'},
	{'singRIGHT'},
	}
	
function onCreatePost()
	--- BadAppleEffect
	makeLuaSprite('void', 'void', -2700, -260);
	scaleObject('void',4.2,4.2)
	setProperty('void.alpha',0)
	addLuaSprite('void', false)


	makeLuaSprite('linesmaybe', 'linesmaybe', -2700, -260);
	scaleObject('linesmaybe',4.2,4.2)
	setProperty('linesmaybe.alpha',0)
	addLuaSprite('linesmaybe', false)

	makeLuaSprite('thing1', 'thing1', 1350, -160);
	scaleObject('thing1',3,3)
    setScrollFactor("thing1", 1.2, 0.2)
	setProperty('thing1.alpha',0)
	addLuaSprite('thing1', false)

	makeLuaSprite('thing2', 'thing2', -1600, -60);
	scaleObject('thing2',2,2)
    setScrollFactor("thing2", 1.4, 0.4)
	setProperty('thing2.alpha',0)
	addLuaSprite('thing2', false)

	--- OG Mall OLD

	makeLuaSprite('mall', 'stages/mall1/mall', -1100, -260);
	scaleObject('mall',3.32,3.32)
	addLuaSprite('mall', false)

	--- OG Mall New 2

makeAnimatedLuaSprite('vodles','stages/mall3/VoidChange',-2700, -260);
addAnimationByPrefix('vodles', 'Idle instancia', 'Idle instancia', 24, true);
scaleObject('vodles',8.8,8.8);
	setProperty('vodles.alpha',0)
addLuaSprite('vodles')

	makeLuaSprite('mall2', 'stages/mall3/1', -1500, 10);
	scaleObject('mall2',2.5,2.5)
	setProperty('mall2.alpha',0)
	addLuaSprite('mall2', false)


	--- OG Mall New
--Darwin Notes
	makeLuaSprite('bg', 'stages/mall1/bg', -1500, 10);
	scaleObject('bg',2.5,2.5)
	setProperty('bg.alpha',1)
	addLuaSprite('bg', false)

	makeLuaSprite('fuent', 'stages/mall1/fuent', -1500, 10);
	scaleObject('fuent',2.5,2.5)
	setProperty('fuent.alpha',1)
	addLuaSprite('fuent', false)

	makeLuaSprite('A', 'stages/mall1/A', -1500, 10);
	scaleObject('A',2.5,2.5)
	setProperty('A.alpha',0.3)
	addLuaSprite('A', true)

    makeAnimatedLuaSprite('Left', 'NOTE_assets', getProperty('gf.x') - 200 ,getProperty('gf.y') - 0)
    addAnimationByPrefix('Left', 'Aleft', 'arrowLEFT', 12, true)
    addAnimationByPrefix('Left', 'confirmL', 'left confirm', 12, false)
    playAnim('Left', 'Aleft', true)
    scaleObject('Left', 0.6, 0.6)
	setProperty('Left.alpha',0.5)
    addLuaSprite('Left',false)

    makeAnimatedLuaSprite('Down', 'NOTE_assets', getProperty('gf.x') - 100 ,getProperty('gf.y') - 0)
    addAnimationByPrefix('Down', 'ADown', 'arrowDOWN', 12, true)
    addAnimationByPrefix('Down', 'confirmD', 'down confirm', 12, false)
    playAnim('Down', 'ADown', true)
	setProperty('Down.alpha',0.5)
    scaleObject('Down', 0.6, 0.6)
    addLuaSprite('Down',false)

    makeAnimatedLuaSprite('Up', 'NOTE_assets', getProperty('gf.x') + 300 ,getProperty('gf.y') - 0)
    addAnimationByPrefix('Up', 'AUp', 'arrowUP', 12, true)
    addAnimationByPrefix('Up', 'confirmU', 'up confirm', 12, false)
    playAnim('Up', 'AUp', true)
    scaleObject('Up', 0.6, 0.6)
	setProperty('Up.alpha',0.5)
    addLuaSprite('Up',false)

    makeAnimatedLuaSprite('Right', 'NOTE_assets', getProperty('gf.x') + 400 ,getProperty('gf.y') - 0)
    addAnimationByPrefix('Right', 'ARight', 'arrowRIGHT', 12, true)
    addAnimationByPrefix('Right', 'confirmR', 'right confirm', 12, false)
    playAnim('Right', 'ARight', true)
    scaleObject('Right', 0.6, 0.6)
	setProperty('Right.alpha',0.5)
    addLuaSprite('Right',false)

	--- Mall Perspective 1

	makeLuaSprite('Fondo', 'stages/mall2/Fondo', -900, -260);
	scaleObject('Fondo',1.66,2.16)
	setProperty('Fondo.alpha',0)
	addLuaSprite('Fondo', false)


	makeLuaSprite('Paredes', 'stages/mall2/Paredes', -900, -260);
	scaleObject('Paredes',1.66,1.66)
	setProperty('Paredes.alpha',0)
	addLuaSprite('Paredes', false)

	makeLuaSprite('2', 'stages/mall2/2', -900, -260);
	scaleObject('2',1.66,1.66)
	setProperty('2.alpha',0)
	addLuaSprite('2', false)

	makeLuaSprite('1', 'stages/mall2/1', -900, -260);
	scaleObject('1',1.66,1.66)
	setProperty('1.alpha',0)
	addLuaSprite('1', false)

	makeAnimatedLuaSprite('bef1', 'stages/mall2/bef1', 280, 555);
	addAnimationByPrefix('bef1', 'bef1', 'idle', 24, true);
	scaleObject('bef1',2,2)
	setProperty('bef1.alpha',0)
	addLuaSprite('bef1', false);

	makeLuaSprite('HH','stages/mall2/HH',-40, 40);
    setObjectCamera('HH', 'hud')
	setProperty('HH.alpha',0)
	scaleObject('HH',1.05,1.05);
	addLuaSprite('HH', false);

	--- Light 
	makeLuaSprite('0', 'stages/mall1/0', -1500, -260);
	scaleObject('0',4.45,4.45)
	setBlendMode('0','subtract')
	setProperty('0.alpha',0.34)
	addLuaSprite('0', true)

	makeLuaSprite('vignete', 'stages/mall1/vignete', -1100, -260);
	scaleObject('vignete',3.32,3.32)
	setProperty('vignete.alpha',0.22)
	addLuaSprite('vignete', true)
	
	makeLuaSprite('add', 'stages/mall1/add', -1100, -260);
	scaleObject('add',6.64,6.64)
	setProperty('add.alpha',0.18)
	setBlendMode('add','subtract')
	addLuaSprite('add', true)

	makeLuaSprite('add1', 'stages/mall1/add1', -1100, -260);
	scaleObject('add1',6.64,6.64)
	setBlendMode('add1','add')
	setProperty('add1.alpha',0.18)
	addLuaSprite('add1', true)
end

function onCreate()

      for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GF Sing' then
            setPropertyFromGroup('unspawnNotes', i, "colorSwap.saturation", -10)
            setPropertyFromGroup('unspawnNotes', i, 'noteSplashSat', -10);
			setPropertyFromGroup('unspawnNotes', i, 'hitHealth', 0); --Default value is: 0.023, health gained on hit
			setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0); --Default value is: 0.0475, health lost on miss
			setPropertyFromGroup('unspawnNotes', i, 'hitCausesMiss', false);
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true);

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true); --Miss has no penalties
			end
		end
	end
end

function goodNoteHit(index, noteDir, noteType, isSustainNote)
		setProperty("boyfriend.specialAnim", true)
end
function opponentNoteHit(id, direction, noteType, isSustainNote,dir,type,sus)
if noteType == 'GF Sing' then
		
	if direction == 0 then
		setProperty('Left.x',getProperty('gf.x') - 220)
		setProperty('Left.y',getProperty('gf.y') - 20)
    playAnim('Left', 'confirmL', true)
        runTimer('L', 0.3)
	elseif direction == 1 then
		setProperty('Down.x',getProperty('gf.x') - 117)
		setProperty('Down.y',getProperty('gf.y') - 20)
    playAnim('Down', 'confirmD', true)
        runTimer('D', 0.3)
	elseif direction == 2 then
		setProperty('Up.x',getProperty('gf.x') + 275)
		setProperty('Up.y',getProperty('gf.y') - 20)
    playAnim('Up', 'confirmU', true)
        runTimer('U', 0.3)
	elseif direction == 3 then
		setProperty('Right.x',getProperty('gf.x') + 377)
		setProperty('Right.y',getProperty('gf.y') - 20)
    playAnim('Right', 'confirmR', true)
        runTimer('R', 0.3)
	end
		end
	end

	
function onTimerCompleted(tag)
    if tag == 'L' then
		setProperty('Left.x',getProperty('gf.x') - 200 )
		setProperty('Left.y',getProperty('gf.y') + 0)
    playAnim('Left', 'Aleft', true)

	elseif tag == 'D' then
		setProperty('Down.x',getProperty('gf.x') - 100 )
		setProperty('Down.y',getProperty('gf.y') + 0)
    playAnim('Down', 'ADown', true)

	elseif tag == 'U' then
		setProperty('Up.x',getProperty('gf.x') + 300 )
		setProperty('Up.y',getProperty('gf.y') + 0)
    playAnim('Up', 'AUp', true)

	elseif tag == 'R' then
		setProperty('Right.x',getProperty('gf.x') + 400 )
		setProperty('Right.y',getProperty('gf.y') + 0)
    playAnim('Right', 'ARight', true)
    end
end


function onUpdatePost()
    for i = 0, getProperty('notes.length') do
		if getPropertyFromGroup('notes', i, 'noteType') == 'GF Sing' then
            setPropertyFromGroup('notes', i, 'alpha', 0)   

            if getPropertyFromGroup('notes',i,'isSustainNote') then
		    setPropertyFromGroup('notes', i, 'offset.x', -30)
		end
		end
		end
end