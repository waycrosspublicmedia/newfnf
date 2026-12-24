local total_ticks = 15
local cur_tick = 10

function onCreate()
	for i = 1, 10 do
		sprite('sunText'..i, getRandomInt(0,2), 0, 0)
		setScrollFactor('sunText'..i, 0, 0); scaleObject('sunText'..i, .8, .8)
		setProperty('sunText'..i..'.alpha', 0)
	end

	callOnLuas('rec', {'sunRec', -50, -50, 1400, 900})
	setScrollFactor('sunRec', 0, 0); setProperty('sunRec.alpha', 0)


	sprite('sunblack', 'sun2', 0, 0); screenCenter('sunblack')
	setScrollFactor('sunblack', 0, 0);

	sprite('sun', 'sun1', 0, 0); screenCenter('sun')
	setScrollFactor('sun', 0, 0);

	sprite('sunc', 'sun0', 0, 0); screenCenter('sunc')
	setScrollFactor('sunc', 0, 0);

	makeAnimatedLuaSprite('suneye', 'enemy/entities/sun/suneye'); addLuaSprite('suneye', true)
	addAnimationByPrefix('suneye', 'idle', 'idle', 7, true); setProperty('suneye.antialiasing', false)
	addAnimationByPrefix('suneye', 'anim', 'anim', 15, false)
	setScrollFactor('suneye', 0, 0); screenCenter('suneye');

	-- anim

	scaleObject('sunblack', 0, 0, false)
	scaleObject('sun', 0, 0, false)
	scaleObject('sunc', 0, 0, false)
	scaleObject('suneye', 0, 0, false)

	-- first spawn
	runTimer('sunSpawn', 7)

	
end

function onTimerCompleted(tag)
	if tag == 'sunSpawn' then

		if not getVar('stopGame') then
			playAnim('suneye', 'idle', true)

			startTween('sunblack', 'sunblack.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})
			startTween('sun', 'sun.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})
			startTween('sunc', 'sunc.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})
			startTween('suneye', 'suneye.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})

			doTweenAngle('sunblack_a', 'sunblack', -(360 + 360), 10)
			doTweenAngle('sunc_ang', 'sunc', getProperty('sunc.angle')+70, 6)

			doTweenAlpha('sunRec_a', 'sunRec', .2, 1)

			for i = 1, 10 do
				setProperty('sunText'..i..'.x', getRandomInt(2, 110)*10)
				setProperty('sunText'..i..'.y', getRandomInt(1, 60)*10)
				doTweenAlpha('sunText'..i..'_a', 'sunText'..i, .5, 1)
				doTweenX('sunText'..i..'_x', 'sunText'..i, getProperty('sunText'..i..'.x')+(getRandomInt(-1,1,'0')*50), 5)
			end

			

			cur_tick = total_ticks
			runTimer('sunTick', .1)
		else
			if not getVar('sunRage') then
				runTimer('sunSpawn', getRandomInt(12,25))
			else
				runTimer('sunSpawn', getRandomInt(4,6))
			end
		end
	end



	if tag == 'sunTick' then
		doTweenAngle('sun_a', 'sun', getProperty('sun.angle') + 5, 0.09, 'expoOut')
		playSound('tick', getDataFromSave('TH2L', 'sound') * 0.7, 'suntick')
		setSoundPitch('suntick', getRandomFloat(2.1, 2.3))


		cur_tick = cur_tick - 1

		if cur_tick == 1 then
			playAnim('suneye', 'anim', true)
		end

		if cur_tick ~= 0 then
			runTimer('sunTick', 0.1)
		else
			runTimer('sunAwake', 0.1)
		end
	end

	if tag == 'sunAwake' then
		cancelTween('sunblack_a')

		doTweenAngle('sun_a', 'sun', getProperty('sun.angle') + 50, 1, 'expoOut')
		doTweenAngle('sunblack_a', 'sunblack', getProperty('sunblack.angle') - 150, 1, 'expoOut')

		runTimer('sunAttack',.1)
		runTimer('atkanimsun',.04)


		doTweenAlpha('sunRec_a', 'sunRec', 0, 1)

		for i = 1, 10 do
			doTweenAlpha('sunText'..i..'_a', 'sunText'..i, 0, 1)
		end
	end

	if tag == 'sunAttack' then

		callOnLuas('coloredVignetteFX', {0xFFFFFF, 1})

		scaleObject('sun', 1.1, 1.1, false)
		startTween('sun', 'sun.scale', {x = 1, y = 1}, 0.5, {ease = 'expoOut'})

		if getProperty(getVar('characterActive')..'.animation.name') == 'block' then
			runTimer('hideSun', .1)

			if loadedSongName == 'arena' then
				setVar('shards', getVar('shards') + 1)
			end

			playSound('beam', getDataFromSave('TH2L', 'sound'), 'sunbeam')
			setSoundPitch('sunbeam', 1.8)
			
		else
			callOnLuas('flashFX')

			if not getVar('stopGame') then
				setVar(getVar('characterActive')..'HP', 0)
				setVar(getVar('characterActive')..'DmgTaken', 99)
			end

			playSound('beam-old', getDataFromSave('TH2L', 'sound'))
			runTimer('hideSun', .1)
		end
	end

	if tag == 'hideSun' then
		startTween('sunblack', 'sunblack.scale', {x = 0, y = 0}, 1, {ease = 'expoIn'})
		startTween('sun', 'sun.scale', {x = 0, y = 0}, 1, {ease = 'expoIn'})
		startTween('sunc', 'sunc.scale', {x = 0, y = 0}, 1, {ease = 'expoIn'})
		startTween('suneye', 'suneye.scale', {x = 0, y = 0}, 1, {ease = 'expoIn'})

		if not getVar('sunRage') then
			runTimer('sunSpawn', getRandomInt(10,20))
		else
			runTimer('sunSpawn', getRandomInt(4,6))
		end
	end
end

function sprite(tag, spr, x, y)
	makeLuaSprite(tag, 'enemy/entities/sun/'..spr); addLuaSprite(tag, true)
	setProperty(tag..'.antialiasing', false)
end