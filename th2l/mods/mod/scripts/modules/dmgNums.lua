local x = {640, 1060}
local y = 475
local tags = {0,0}
local gs = 0.675

names = {'switch', 'perfect', 'parry', 'cancel', 'heal', 'doppel'}

dmg = 0

function onCreatePost()
	luaDebugMode = true

	for i = 0, 5 do
		makeAnimatedLuaSprite('dmgind_'..i, 'game_interface/damage/nums', 0, 0);
		for a = 0, 9 do addAnimationByPrefix('dmgind_'..i, a, a..'num') end
		addAnimationByPrefix('dmgind_'..i, 'comma', 'comma')
    	setScrollFactor('dmgind_'..i, 1, 0); addLuaSprite('dmgind_'..i, true)
    	updateHitbox('dmgind_'..i); setProperty('dmgind_'..i..'.antialiasing', true)
    	setProperty('dmgind_'..i..'.alpha', 0)
    end


	makeAnimatedLuaSprite('dmgind_n', 'game_interface/damage/moves', 0, 600);
	for n = 1, #names do addAnimationByPrefix('dmgind_n', names[n], names[n]) end
    setScrollFactor('dmgind_n', 1, 0); addLuaSprite('dmgind_n', true)
    updateHitbox('dmgind_n'); setProperty('dmgind_n.antialiasing', true)
    setProperty('dmgind_n.alpha', 0)
end

function onUpdate()

	for i = 0, 5 do
		if getProperty('dmgind_'..i..'.alpha') > .3 then
			if not getDataFromSave('TH2L', 'reducedmove') then
				setProperty('dmgind_'..i..'.x', getProperty('dmgind_'..i..'.x') + getRandomFloat(-1,1))
				setProperty('dmgind_'..i..'.y', getProperty('dmgind_'..i..'.y') + getRandomFloat(-1,1))
				setProperty('dmgind_'..i..'.angle', getProperty('dmgind_'..i..'.angle') + getRandomFloat(-1,1))
			end
		end
	end


	if getProperty('dmgind_n.alpha') > .3 and not getDataFromSave('TH2L', 'reducedmove') then
		setProperty('dmgind_n.x', getProperty('dmgind_n.x') + getRandomFloat(-1,1))
		setProperty('dmgind_n.y', getProperty('dmgind_n.y') + getRandomFloat(-1,1))
		setProperty('dmgind_n.angle', getProperty('dmgind_n.angle') + getRandomFloat(-1,1))
	end


end

rank = {
	abusive = false,
	anarchic = false,
}

function makeIndicator(num, side)
	indinum = 0

	if tonumber(num) ~= nil then

		if side == 1 then -- lado enemigo (daño hecho)

			for i = 0, 5 do
				doTweenAlpha('a_dmgind_'..i, 'dmgind_'..i, 0, 0.3)
			end

			dmg = dmg + math.floor(num)
			cancelTimer('resetDmg')
			runTimer('resetDmg', 1)


			-- estilo

			if dmg > 100 and not rank.combo then
				callOnLuas('rankPoints', {5, 'combo', 0xFFFFFF})
				rank.combo = true
			elseif dmg > 250 and not rank.abusive then
				callOnLuas('rankPoints', {10, 'abusive', 0xFFC6A5})
				rank.abusive = true
			elseif dmg > 500 and not rank.anarchic then
				callOnLuas('rankPoints', {15, 'anarchic', 0xFF717F})
				rank.anarchic = true
			end


		else -- lado jugador (daño recibido)
			for i = 0, 5 do
				doTweenAlpha('a_dmgind_'..i, 'dmgind_'..i, 0, 0.3)
			end

			dmg = string.format("%.1f", num)

			rank.combo = false
			rank.abusive = false
			rank.anarchic = false
		end

		local str = tostring(dmg):gsub("%.0$", "")
		for i = 1, #str do
			local tag = str:sub(i,i)

			if tag == '.' then tag = 'comma' end

			makeNum(tag, side, i)

			if side == 2 then dmg = 0 end
		end
	else
		makeMove(num, side)
	end
end

function makeNum(id, pos)
	local x = x[pos] + (getRandomFloat(-25, 12))
	local y = y + (getRandomFloat(-5, 35))

	if indinum > 0 then
		x = getProperty('dmgind_'..(indinum - 1)..'.x') + getProperty('dmgind_'..(indinum - 1)..'.width') - 23
		y = getProperty('dmgind_'..(indinum - 1)..'.y') + (getRandomFloat(-5, 5))
	end

	setProperty('dmgind_'..indinum..'.x', x)
	setProperty('dmgind_'..indinum..'.y', y)
	setProperty('dmgind_'..indinum..'.alpha', 1)
    setProperty('dmgind_'..indinum..'.angle', getRandomFloat(-7,7))
    playAnim('dmgind_'..indinum, id)
    scaleObject('dmgind_'..indinum, .9, .9, true)

    startTween('dmgind_'..indinum, 'dmgind_'..indinum..'.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticInOut'})
    doTweenAlpha('a_dmgind_'..indinum, 'dmgind_'..indinum, 0, 1, 'expoIn')

    if getVar('fighterCritic') == 2.5 or getVar('fighter2Critic') == 2.5 then
    	callMethod('dmgind_'..indinum..'.setColorTransform', {1, 0.2, 0.2, 1, 60, 0, 0, 0})
    else
    	callMethod('dmgind_'..indinum..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
    end
	runTimer('dmgind_'..indinum, 0.03)

    indinum = indinum + 1
end


function makeMove(id, pos)
	setProperty('dmgind_n.x', x[pos] - 80)
	setProperty('dmgind_n.y', y + 60)
	setProperty('dmgind_n.alpha', 1)
    playAnim('dmgind_n', id, true)
    setProperty('dmgind_n.angle', getRandomFloat(-7,7))

    scaleObject('dmgind_n', .9, .9, true)
    startTween('dmgind_n', 'dmgind_n.scale', {x = gs, y = gs}, 0.4, {ease = 'elasticInOut'})
    doTweenAlpha('a_dmgind_n', 'dmgind_n', 0, 1, 'expoIn')
end

function onTimerCompleted(t)
	if t == 'resetDmg' then
		dmg = 0
		rank.combo = false
		rank.abusive = false
		rank.anarchic = false
	end
end