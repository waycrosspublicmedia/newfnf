function onCreate()
	makeAnimatedLuaSprite('flower', 'enemy/entities/bloom/bloom', 0, 650); screenCenter('flower', 'x')
	addAnimationByPrefix('flower', 'idle', 'idle', 9)
	addAnimationByPrefix('flower', 'anim', 'anim', 12, false)
	setProperty('flower.antialiasing', false); addLuaSprite('flower', true)
	setScrollFactor('flower', 0, 0)

	setProperty('flower.visible', false)

	-- first spawn
	runTimer('bloomSpawn', 7)

	ready = false


	if loadedSongName == 'arena' then
		condition = (not getVar('fighterDead') and not getVar('fighter2Dead'))
	else
		condition = (not getVar('fighterDead') and not getVar('singerDead'))
	end
end

function onTimerCompleted(tag)
	if tag == 'bloomSpawn' and condition then

		playAnim('flower', 'idle', true)

		if not getVar('stopGame') and not getVar('bloomSleep') then
			setProperty('flower.visible', true)
			doTweenY('flowery', 'flower', 350, 1, 'expoOut')
			beats = 0
			ready = false
		else
			runTimer('bloomSpawn', getRandomInt(3,8))
		end
	end
end


function onTweenCompleted(tag)
	if tag == 'flowery' and not ready then
		ready = true
	end

	if tag == 'flowery2' then
		ready = false
		setProperty('flower.visible', false)
		runTimer('bloomSpawn', getRandomInt(3,10))
	end
end

function onStepHit()
	if curStep % 4 ~= 0 then return end

	if ready and beats < 4 then
		beats = beats + 1
		setProperty('flower.y', 350 - 20)
		doTweenY('flowery', 'flower', 350, 0.5, 'expoOut')

		

		if beats == 4 then
			ready = false
			playAnim('flower', 'anim', true)
			doTweenY('flowery2', 'flower', 700, 1, 'expoIn')

			callOnLuas('flashObj', {'flower', 'soft'})

			if loadedSongName == 'arena' then
				setVar('shards', getVar('shards') + 1)
			end



			if loadedSongName == 'arena' then
				condition = (not getVar('fighterDead') and not getVar('fighter2Dead'))
			else
				condition = (not getVar('fighterDead') and not getVar('singerDead'))
			end

			if condition then
				callOnLuas('onSwitch')
			end

			playSound('cyber-cycle/start', getDataFromSave('TH2L', 'sound'), 'floweratk')
			setSoundPitch('floweratk', 1.5)
		else
			playSound('cyber-cycle/wave', getDataFromSave('TH2L', 'sound'), 'flowertick')
			setSoundPitch('flowertick', getRandomFloat(2.1, 2.3))
		end
	end
end