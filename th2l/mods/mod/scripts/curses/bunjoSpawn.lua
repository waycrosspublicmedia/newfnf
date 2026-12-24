function onCreate()
	sprite()

	-- first spawn
	runTimer('bunjo_spawn', 3)
	runTimer('bunjo_pos', .01)
end

function onTimerCompleted(t)

	if t == 'bunjo_spawn' then

		if not getVar('stopGame') then

			runTimer('bunjo_mad', getRandomInt(4,7)) -- get mad

			-- anim
			playAnim('bunjo', 'idle', true); setProperty('bunjo.color', 0xFFFFFF)
			setProperty('bunjo.visible', true); callOnLuas('flashObj', {'bunjo'})

			-- anim tw
			scaleObject('bunjo', .7, .9, false)
			startTween('bunjo', 'bunjo.scale', {x = .8, y = .8}, .8, {ease = 'elasticOut'})

			if luaSpriteExists('pet') then -- hide user's pet
				setProperty('pet.visible', false)
			end

		else
			-- if not in-combat, wait again
			runTimer('bunjo_spawn', 1)
		end

	end



	if t == 'bunjo_mad' then -- get mad

		playAnim('bunjo', 'anim', true)
		doTweenColor('bunjored', 'bunjo', 'FF3333', 5)
	end

	-------------
	if t == 'bunjo_pos' then -- pos anim
		setProperty('bunjo.x', getProperty('pet.x')+6)
		setProperty('bunjo.y', getProperty('pet.y')-10)
		setProperty('bunjo.angle', getProperty('pet.angle'))

		runTimer('bunjo_pos', .1)
	end
end

function onTweenCompleted(tag)

	if tag == 'bunjored' then
		setProperty('bunjo.visible',false)

		if luaSpriteExists('pet') then
			setProperty('pet.visible', true)
		end

		if not getVar('stopGame') then -- kill's cur player
			callOnLuas('flashFX'); playSound('beam-old', getDataFromSave('TH2L', 'sound'))
			setVar(getVar('characterActive')..'HP', 0)

		else
			-- remove
			runTimer('bunjo_spawn', 1)
		end
	end


	if tag == 'bunjo_down' then doTweenY('bunjo_up', 'bunjo', 340 + 260, 2, 'sineInOut') end
	if tag == 'bunjo_up' then doTweenY('bunjo_down', 'bunjo', 340 + 310, 2, 'sineInOut') end
end



function onUpdate(delta)

	if getProperty('bunjo.animation.name') == 'wait' then

		local force = 1130 - getProperty('bunjo.x')
		setProperty('bunjo.x', 1130 + getRandomFloat(-force,force))
		setProperty('bunjo.angle', getRandomFloat(-force,force)*.4)
	end

	setProperty('bunjo.x', getProperty('bunjo.x')+ (delta*(getRandomInt(-50,50))))
	setProperty('bunjo.y', getProperty('bunjo.y')+ (delta*(getRandomInt(-50,50))))
	setProperty('bunjo.angle', getProperty('bunjo.angle')+ (delta*(getRandomInt(-50,50))))
end

function petPet()
	cancelTween('bunjored')
	setProperty('bunjo.visible', false)

	if luaSpriteExists('pet') then
		setProperty('pet.visible', true)
	end

	setVar('shards', getVar('shards') + 1)


	for i = 0, 4 do -- particles
		setProperty('bunjofx'..i..'.x', getProperty('bunjo.x')+36)
		setProperty('bunjofx'..i..'.y', getProperty('bunjo.y')+40)

		scaleObject('bunjofx'..i, 1, 1, false)

		callOnLuas('tween', {'x', 'bunjofx'..i, getProperty('bunjofx'..i..'.x')+getRandomInt(-60,60), 1, 'expoOut'})
		callOnLuas('tween', {'y', 'bunjofx'..i, getProperty('bunjofx'..i..'.y')+getRandomInt(-60,60), 1, 'expoOut'})
		callOnLuas('tween', {'ang', 'bunjofx'..i, getProperty('bunjofx'..i..'.angle')+getRandomInt(-30,30), 1, 'circOut'})
		callOnLuas('tween', {'s', 'bunjofx'..i, 0, 1, 'circIn'})
	end

	runTimer('bunjo_spawn', 10)
end






------------------
function sprite()
	makeAnimatedLuaSprite('bunjo', 'enemy/entities/bunjo/bunjo', 1130, 600)
	addAnimationByPrefix('bunjo', 'idle', 'idle', 9, true)
	addAnimationByPrefix('bunjo', 'anim', 'anim', 1, false)
	setProperty('bunjo.antialiasing', false); addLuaSprite('bunjo', true)

	setProperty('bunjo.visible', false)

	--
	makeLuaSprite('bunjopos')

	for i = 0, 4 do
		makeLuaSprite('bunjofx'..i, 'textures/erazor'..getRandomInt(0,3), 0, 0); addLuaSprite('bunjofx'..i, true); 
		scaleObject('bunjofx'..i, 0, 0, false); setProperty('bunjofx'..i..'.antialiasing', false)
	end
end