closing = false

function onCreate()
	makeLuaSprite('teethShadow', nil, 0, 0); addLuaSprite('teethShadow', true)
	makeGraphic('teethShadow', 1280, 720, '000000'); setObjectCamera('teethShadow', 'other')

	sprite('teeth0')
	sprite('teeth1'); setProperty('teeth1.flipY', true); setProperty('teeth1.y', 780)

	-- first spawn
	runTimer('voraSpawn', 5)
end




function onUpdate(elapsed)
	setProperty('teethShadow.alpha', .7 - (-getProperty('teeth0.y') / 450))

	if closing then
		if not getVar('stopGame') and (not getVar('fighterDead') and not getVar('fighter2Dead')) then
			setProperty('teeth0.x', getRandomFloat(-2,2)); setProperty('teeth0.angle', getRandomFloat(-.5,.5))
			setProperty('teeth1.x', getRandomFloat(-2,2)); setProperty('teeth1.angle', getRandomFloat(-.5,.5))

			setProperty('teeth0.y', getProperty('teeth0.y') + (elapsed * 25))
			setProperty('teeth1.y', getProperty('teeth1.y') - (elapsed * 25))
		else
			setProperty('teeth0.y', getProperty('teeth0.y') - (elapsed * 55))
			setProperty('teeth1.y', getProperty('teeth1.y') + (elapsed * 55))
		end
	end


	if getProperty('teeth0.y') < -460 and closing then
		if not getVar('stopGame') then
			closing = false
			runTimer('voraSpawn', getRandomInt(5,10))
			setVar('shards', getVar('shards') + 1)
		end
	end


	if getProperty('teeth0.y') >= 0 then
		callOnLuas('flashFX');
		setProperty('teeth0.y', -450); setProperty('teeth1.y', 780)
		
		playSound('beam-old', getSave('sound'), 'beam')
		setVar(getVar('characterActive')..'HP', 0)
	end
end



function onSwitch()
	if not closing then return end

	doTweenY('teeth0', 'teeth0', getProperty('teeth0.y') - 40, 0.3, 'elasticOut')
	doTweenY('teeth1', 'teeth1', getProperty('teeth1.y') + 40, 0.3, 'elasticOut')
end


function onTimerCompleted(tag)
	condition = (not getVar('fighterDead') and not getVar('fighter2Dead'))

	if tag == 'voraSpawn' and condition then

		if not getVar('stopGame') then

			setProperty('teeth0.y', -450)
			setProperty('teeth1.y', 780)

			closing = true
		else
			runTimer('voraSpawn', getRandomInt(1, 5))
		end
	end

end

function sprite(t)
	makeAnimatedLuaSprite(t, 'enemy/entities/vora/vora', 0, -450); addLuaSprite(t, true)
	addAnimationByPrefix(t, 'idle', 'idle', getRandomInt(8,10)); playAnim(t, 'idle', true)
	setObjectCamera(t, 'other')
end