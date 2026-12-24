local enemies = {
	dummy = {
		hp = 9999999,
		dmg = 0,
		stunTime = 0,
		type = 'atrox',
		isErazor = true,
		grunts = 'none',


		erazorfx = true,
	},

	young = {
		hp = 650,
		dmg = 1,
		stunTime = 0.3,
		type = 'atrox',
		isErazor = true,

		keys = 1,

		erazorfx = true,
	},

	fem = {
		hp = 1420,
		dmg = 2,
		stunTime = 0.3,
		type = 'atrox',
		isErazor = true,

		keys = 3,

		erazorfx = true,
	},

	male = {
		hp = 1700,
		dmg = 2,
		stunTime = 0.3,
		type = 'atrox',
		isErazor = true,

		forced = 15,

		xp = 170,
		yp = 235,

		keys = 5,

		erazorfx = true,
	},

	magma = {
		hp = 2350,
		dmg = 4,
		stunTime = 0.3,
		type = 'blaze',
		isErazor = true,

		xp = 100,
		yp = 210,

		keys = 6,

		erazorfx = true,
	},

	neva = {
		hp = 1900,
		dmg = 2,
		stunTime = 0.3,
		type = 'glacial',

		double = 'yuki',
		dxp = 170,
		dyp = 540,

		xp = 120,

		keys = 4,
	},

	teto = {
		hp = 9999999,
		dmg = 6,
		stunTime = 0.2,
		xp = 200,
		type = 'haematic',
		grunts = 'none',

		keys = 7,
	},


	-- ARENA

	common = {
		hp = 110,
		dmg = 2,
		stunTime = 0.2,
		type = 'atrox',
		isErazor = true,

		double = 'fly',
		dxp = 140,
		dyp = 540,

		keys = 0,

		erazorfx = true,
	},
	angel = {
		hp = 140,
		dmg = 2,
		stunTime = 0.5,
		type = 'atrox',
		isErazor = true,

		double = 'fly',
		dxp = 100,
		dyp = 540,

		xp = 210,
		grunts = 3,

		keys = 0,

		erazorfx = true,
	},
	doppel = {
		hp = 110,
		dmg = 4,
		stunTime = 0.2,
		type = 'atrox',
		isErazor = true,

		double = 'fly',
		dxp = 140,
		dyp = 540,

		xp = 370,
		yp = 340,
		grunts = 4,

		keys = 0,

		erazorfx = true,
	},
}

basicTime = nil
basic2Time = nil
doubleTime = nil
chargedTime = nil
quickTime = nil

anims = {'0dir', '1dir', '2dir', '3dir','prepare', 'special', 'hurt','crush'}


reducedFX = getDataFromSave('TH2L', 'reducedfx')
reducedMove = getDataFromSave('TH2L', 'reducedmove')

elist = {'common', 'common', 'common', 'common'}

function onCreate()
	if loadedSongName == 'arena' then
		setVar('enemyExtraHP', 0)
		setVar('enemyName', elist[getRandomInt(1,#elist)])
	end

	createEnemy(getVar('enemyName'))
end

function createEnemy(name)
	if loadedSongName == 'arena' then
		setVar('nextEnemy', elist[getRandomInt(1,#elist)])


		xp = enemies[getVar('nextEnemy')].xp or 260
		yp = enemies[getVar('nextEnemy')].yp or 335
		grunts = enemies[getVar('nextEnemy')].grunts or 2


		makeAnimatedLuaSprite('bg_enemy', 'enemy/'..getVar('nextEnemy'), xp - 420, yp+6); addLuaSprite('bg_enemy')
		addAnimationByPrefix('bg_enemy', 'idle', 'idle', 0, true)
		setProperty('bg_enemy.antialiasing', false); setProperty('bg_enemy.alpha', 0.5)
		setObjectOrder('bg_enemy', getObjectOrder('bg_enemy') - 1)

		setProperty('bg_enemy.x', xp - (420 * 2))
		doTweenX('bg_enemy', 'bg_enemy', xp - 420, 1, 'expoOut')
	end



	xp = enemies[name].xp or 260
	yp = enemies[name].yp or 335
	grunts = enemies[name].grunts or 2
	forced = enemies[name].forced or 0

	setVar('atroxEnemy', enemies[name].isErazor or false)

	makeAnimatedLuaSprite('enemy', 'enemy/'..name, xp, yp)
	addAnimationByPrefix('enemy', 'idle', 'idle', 9, true)
	for i = 1, #anims do -- ENEMY ANIMATIONS !!!
		addAnimationByPrefix('enemy', anims[i], anims[i], 9, false)
	end
	addAnimationByPrefix('enemy', 'basic', 'basic', 11, false)
	setProperty('enemy.antialiasing', false); addLuaSprite('enemy')

	if enemies[name].erazorfx ~= nil then
		erazorParticles('create')
	end

	setVar('enemyType', enemies[name].type)
	setVar('enemyHP', enemies[name].hp); setVar('enemyMaxHP', enemies[name].hp)
	setVar('enemyDMG', enemies[name].dmg)
	setVar('enemyKeys', enemies[name].keys or 0)
	stunTime = enemies[name].stunTime

	if loadedSongName == 'arena' then 
		if getVar('enemyExtraHP') > 0 then
			setVar('enemyMaxHP', getVar('enemyMaxHP') + getVar('enemyExtraHP'))
			setVar('enemyHP', getVar('enemyMaxHP') + getVar('enemyExtraHP'))
		end
	end

	------ ptc
	makeAnimatedLuaSprite('ptc0', 'particles/atk', 426, 355); addLuaSprite('ptc0')
	for i = 1, 3 do addAnimationByPrefix('ptc0', i, i..'atk', 15, false) end
	setProperty('ptc0.antialiasing', false); playAnim('ptc0', '1', true, false, 4)

	-- double

	if enemies[name].double ~= nil and not luaSpriteExists('d_enemy') and getProperty('enemy.visible') then
		if loadedSongName == 'arena' and getVar('patternDiff') < 4 then
		return end

		dxp = enemies[name].dxp or 80
		dyp = enemies[name].dyp or 330

		makeAnimatedLuaSprite('d_enemy', 'enemy/double/'..enemies[name].double, dxp, -300)
		setProperty('d_enemy.antialiasing', false); addLuaSprite('d_enemy')
		doTweenY('d_enemy', 'd_enemy', dyp, 2, 'expoOut'); setVar('doubleName', enemies[name].double)

		if enemies[name].double == 'fly' then ----------- ERAZOR
			addAnimationByPrefix('d_enemy', 'idle', 'idle', 17, true);
			addAnimationByPrefix('d_enemy', 'anim', 'anim', 9, true)

		elseif enemies[name].double == 'yuki' then ----------- NEVA
			addAnimationByPrefix('d_enemy', 'idle', 'idle', 9, true);
			addAnimationByPrefix('d_enemy', 'anim', 'anim', 13, false)
			addAnimationByPrefix('d_enemy', 'crush', 'crush', 9, true)
		end
	end

	setVar('camS', enemies[name].camS or 1)
end




function erazorParticles(type)
	if type == 'create' then
		if erfxcreated == nil then
			erfxcreated = true

			for j = 0, 2 do
				for i = 0, 3 do
					makeLuaSprite(j..'erfx_'..i, 'textures/erazor'..i, xp+350, yp+370); addLuaSprite(j..'erfx_'..i, false); setProperty(j..'erfx_'..i..'.antialiasing', false)
					scaleObject(j..'erfx_'..i, 0, 0, false)
				end
			end
		end


	else --------- anim

		if erfxcreated ~= nil then
			local j = getRandomInt(0,2)
			local i = getRandomInt(0,3)

			scaleObject(j..'erfx_'..i, 1, 1, false)
			startTween(j..'erfx_s'..i, j..'erfx_'..i..'.scale', {x = 0, y = 0}, .5, {ease = 'circIn'})

			setProperty(j..'erfx_'..i..'.angle', getRandomInt(-120,120))
			doTweenAngle(j..'erfx_ang'..i, j..'erfx_'..i, getRandomInt(-120,120), .5)

			setProperty(j..'erfx_'..i..'.y', (yp+370)+getRandomInt(-20,20))
			doTweenY(j..'erfx_y'..i, j..'erfx_'..i, (yp+370)+getRandomInt(-120,120), .5, 'circOut')

			setProperty(j..'erfx_'..i..'.x', xp+350)
			doTweenX(j..'erfx_x'..i, j..'erfx_'..i, (xp+350)+getRandomInt(20,160), .5, 'circOut')
		end
	end
end

function onCreatePost()
	if loadedSongName == 'arena' then
		makeLuaSprite('charged_atk', 'enemy/atk/angel', 900, 450)
		addLuaSprite('charged_atk', true); setProperty('charged_atk.antialiasing', false)
		setProperty('charged_atk.alpha', 0)
	end

	for i = 0, 3 do
		makeLuaSprite('sp0-'..i, 'particles/attack'..i, 750, 400); addLuaSprite('sp0-'..i, true)
		scaleObject('sp0-'..i, 0.8, 0.65); setProperty('sp0-'..i..'.antialiasing', false);
		setProperty('sp0-'..i..'.alpha', 0)

		makeLuaSprite('sp1-'..i, 'particles/attack'..i, 750, 700); addLuaSprite('sp1-'..i, true)
		scaleObject('sp1-'..i, 0.8, 0.65); setProperty('sp1-'..i..'.antialiasing', false);
		setProperty('sp1-'..i..'.flipY', true)
		setProperty('sp1-'..i..'.alpha', 0)

		makeLuaSprite('sp2-'..i, 'particles/attack'..i, 590, 550); addLuaSprite('sp2-'..i, true)
		scaleObject('sp2-'..i, 0.8, 0.65); setProperty('sp2-'..i..'.antialiasing', false);
		setProperty('sp2-'..i..'.angle', -90)
		setProperty('sp2-'..i..'.alpha', 0)

		makeLuaSprite('sp3-'..i, 'particles/attack'..i, 900, 550); addLuaSprite('sp3-'..i, true)
		scaleObject('sp3-'..i, 0.8, 0.65); setProperty('sp3-'..i..'.antialiasing', false);
		setProperty('sp3-'..i..'.angle', 90)
		setProperty('sp3-'..i..'.alpha', 0)
	end
end



function onSongStart()
	camS = getVar('camS') or 1

	if loadedSongName == 'arena' and luaSpriteExists('charged_atk') and getProperty('charged_atk.alpha') ~= 0 then
		doTweenAlpha('chargeda', 'charged_atk', 0, 0.8)

		startTween('chargeds', 'charged_atk.scale', {x = 1.2, y = 1.2}, 1, {ease = 'linear'})

		setProperty('charged_atk.angle', 0)
		doTweenAngle('chargedang', 'charged_atk', -100, 0.5, 'elasticOut')

		playAnim('enemy', 'basic', true)

		runTimer('resetChargedTime', .2)
	end
end

function onUpdate()
	if getProperty('d_enemy.animation.finished') and getProperty('d_enemy.animation.name') == 'anim' then
		playAnim('d_enemy', 'anim', true, false, 3)
	end
end


function onEvent(n,v1,v2)
	if getVar('stopGame') then return end


	if n == 'chargedHit' then

		cancelTimer('enemyIdle'); runTimer('enemyIdle', bpm/20)

		playAnim('enemy', 'prepare', true)
		playSound('charging', getDataFromSave('TH2L', 'sound'), 'charged')

		setProperty('charged_atk.alpha', 0)
		doTweenAlpha('chargeda', 'charged_atk', 1, 0.6)

		scaleObject('charged_atk', 1.1,1.1,false)
		startTween('chargeds', 'charged_atk.scale', {x = 1, y = 1}, 1, {ease = 'expoOut'})

		setProperty('charged_atk.angle', -100)
		doTweenAngle('chargedang', 'charged_atk', 600, 240 / bpm, 'expoIn')

		if loadedSongName == 'arena' then
			chargedTime = curStep + 16
		else
			chargedTime = curStep + 17
		end

		if not reducedFX then callOnLuas('coloredVignetteFX', {0xFFFFFF, 230 / bpm}) end
	end




	if n == 'basicHit' then -- BASIC ATTACK

		cancelTimer('enemyIdle'); runTimer('enemyIdle', bpm/50)

		if getVar('itemMint') then return end



		if getRandomBool(forced) then
			prepareFX(1)

			if not getProperty('blindfx.visible') then
				playSound('hits/unparry', getDataFromSave('TH2L', 'sound')) -- normal sfx
			else
				playSound('hits/blind', getDataFromSave('TH2L', 'sound')) -- blind sfx
			end
			basic2Time = curStep + 9

		else

			prepareFX(0)

			if not getProperty('blindfx.visible') then
				playSound('hits/basic', getDataFromSave('TH2L', 'sound'), 'basic')
			else
				playSound('hits/blind', getDataFromSave('TH2L', 'sound')) -- blind sfx
			end

			if loadedSongName == 'arena' or loadedSongName == 'practice' then
				basicTime = curStep + 8
			else
				basicTime = curStep + 9
			end
		end

		playAnim('enemy', 'prepare', true)

		callOnLuas('focus', {'e', crochet / 500, 'circIn'})
		callOnLuas('thZoom', {1.2, (crochet / 1000) * 2, 'circOut'})

		if not reducedFX then callOnLuas('vignetteFX', {0.5, (crochet / 1000) * 2}) end

	end



	if n == 'quickHit' then

		cancelTimer('enemyIdle'); runTimer('enemyIdle', bpm/110)
		if getVar('itemMint') then return end

			prepareFX(2)

			if not getProperty('blindfx.visible') then
				playSound('hits/quick', getDataFromSave('TH2L', 'sound'), 'quick')
			else
				playSound('hits/blind', getDataFromSave('TH2L', 'sound')) -- blind sfx
			end

			if loadedSongName == 'arena' then
				quickTime = curStep + 4
			else
				quickTime = curStep + 5
			end

		playAnim('enemy', 'prepare', true)

		callOnLuas('focus', {'e', .5, 'expoOut'})
		callOnLuas('thZoom', {1.16, .5, 'expoOut'})
		
		if not reducedFX then callOnLuas('vignetteFX', {.5, .5}) end

	end


	if n == 'doubleHit' then

		cancelTimer('enemyIdle'); runTimer('enemyIdle', bpm/50)
		if getVar('itemMint') then return end

		if not getProperty('blindfx.visible') then
			prepareFX(0)
		end

		if not getProperty('blindfx.visible') then
			playSound('hits/double', getDataFromSave('TH2L', 'sound'), 'double')
		else
			playSound('hits/blind', getDataFromSave('TH2L', 'sound')) -- blind sfx
		end

		if loadedSongName == 'arena' then
			doubleTime = curStep + 8
		else
			doubleTime = curStep + 9
		end

		playAnim('d_enemy', 'anim', true)

		cancelTween('d_enemy'); cancelTween('d_enemy2')
		doTweenY('d_enemy', 'd_enemy', dyp - 30, crochet / 1000, 'expoOut')
		doTweenAngle('d_enemya', 'd_enemy', 110, crochet / 700, 'expoOut')
		doTweenX('d_enemyx', 'd_enemy', 920, crochet / 500, 'expoIn')
	
		doubleState = false
		runTimer('doubleState', .2)
		
		callOnLuas('focus', {'e', crochet / 500, 'circIn'})
		callOnLuas('thZoom', {1.2, (crochet / 1000) * 2, 'circOut'})

		if not reducedFX then callOnLuas('vignetteFX', {0.5, (crochet / 1000) * 2}) end

	end






	if n == 'thirdHit' then -- BASIC ATTACK

		cancelTimer('enemyIdle'); runTimer('enemyIdle', bpm/50)
		if getVar('itemMint') then return end



	

		prepareFX(3) -- prepare fx

		if not getProperty('blindfx.visible') then
			playSound('hits/basic', getDataFromSave('TH2L', 'sound'), 'thirdhit'); setSoundPitch('thirdhit', .92) 
		else
			playSound('hits/blind', getDataFromSave('TH2L', 'sound')) -- blind sfx
		end

		if loadedSongName == 'arena' or songName == 'PRACTICE' then
			basicTime = curStep + 12
		else
			basicTime = curStep + 13
		end

		playAnim('enemy', 'prepare', true)

		callOnLuas('focus', {'e', crochet / 700})
		callOnLuas('thZoom', {1.2, (crochet / 1000) * 2, 'circOut'})

		if not reducedFX then callOnLuas('vignetteFX', {0.5, (crochet / 1000) * 2}) end

	end
end


function onStepHit()

	if chargedTime == curStep then -- CHARGED

		callOnLuas('thZoom',{1.1, 1, 'expoOut'}); callOnLuas('focus',{'b', camS})
		if not reducedFX then callOnLuas('vignetteFX', {0, 0.1}) end
		onEnemyATK('charged', false)
		chargedTime = nil
	end

	if basicTime == curStep then -- BASIC

		callOnLuas('thZoom', {1.1, 1, 'expoOut'}); callOnLuas('focus', {'e', camS})
		if not reducedFX then callOnLuas('vignetteFX', {0, 0.1}) end
		onEnemyATK('basic', false)
		basicTime = nil
	end

	if basic2Time == curStep then -- BASIC BLUE

		callOnLuas('thZoom',{1.1, 1, 'expoOut'}); callOnLuas('focus',{'e', camS});
		if not reducedFX then callOnLuas('vignetteFX', {0, 0.1}) end
		onEnemyATK('basic', true)
		basic2Time = nil
	end

	if quickTime == curStep then -- QUICK 

		callOnLuas('thZoom', {1.1, 1, 'expoOut'}); callOnLuas('focus', {'e', camS})
		if not reducedFX then callOnLuas('vignetteFX', {0, 0.1}) end
		onEnemyATK('quick', false)
		quickTime = nil
	end

	if doubleTime == curStep then -- DOUBLE

		callOnLuas('thZoom',{1.1, 1, 'expoOut'}); callOnLuas('focus',{'e', camS})
		if not reducedFX then callOnLuas('vignetteFX', {0, 0.1}) end
		onEnemyATK('double', false)
		doubleTime = nil
	end

end


function onEnemyATK(type, f)

	cancelTimer('enemyIdle'); runTimer('enemyIdle', .7)

	if luaSpriteExists('charged_atk') and getProperty('charged_atk.alpha') ~= 0 then
		doTweenAlpha('chargeda', 'charged_atk', 0, 0.8)

		startTween('chargeds', 'charged_atk.scale', {x = 1.2, y = 1.2}, 1, {ease = 'linear'})

		setProperty('charged_atk.angle', 0)
		doTweenAngle('chargedang', 'charged_atk', -100, 0.5, 'elasticOut')

		playAnim('enemy', 'basic', true)

		runTimer('resetChargedTime', .2)
	end

	if getVar('stopGame') then return end
	if getVar('itemMint') then return end

	if getRandomBool(20) and getDataFromSave('TH2L', 'pet') == 'toazt' and getProperty(getVar('characterActive')..'.animation.name') ~= 'block'
	and not getVar('enemyStun') and not getVar('enemyParry') then
		setVar('enemyStun', true)
	end

	if type == 'basic' then
		dmgVal = getVar('enemyDMG')
	elseif type == 'double' or type == 'quick' then
		dmgVal = getVar('enemyDMG') / 2
	elseif type == 'charged' then
		dmgVal = getVar('enemyDMG') * 3
	end


		if getVar('itemMint') then return end -- cancel when enemy is stunned by a mint

		setProperty('camGame.zoom', getProperty('camGame.zoom')+0.1)
		callOnLuas('thZoom', {1.1, 1, 'expoOut'})

		if not f and getVar('enemyStun') then -- cancel

			if songName == 'PRACTICE' then runTimer('countcancel', .01) end -- counter

			callOnLuas('makeIndicator', {'cancel', 1})
			playSound('cancel', getDataFromSave('TH2L', 'sound'))
			setVar('enemyStun', false)

			local active = getVar('characterActive')
			local type2 = getVar(active..'cancels')
			setVar(active..'cancels', (type2 or 0)+1)

			if type ~= 'quick' then
				if not getVar('perfectCancel') then
					callOnLuas('rankPoints', {1.5, 'cancel', 0xFFFFFF})
				else
					callOnLuas('rankPoints', {3, 'p_cancel', 0xA5FFCC})
				end
			else
				callOnLuas('rankPoints', {3, 'superreflex', 0xA5FFCC})
			end

			if type ~= 'charged' then
				cancelTween('camPos')
				callOnLuas('instaFocus', {'b', -70})
				callOnLuas('focus', {'b', 2, 'expoOut'})
			end

			stop_double()

			if chargedTime ~= nil then
				chargedTime = nil

				playSound('chargedBreak', getDataFromSave('TH2L', 'sound'), 'charged')
			end

			

			return
		end



		if type == 'basic' or type == 'quick' then
			playAnim('enemy', 'basic', true)
			setObjectOrder('ptc1', getVar('orderLow')+1);
			playAnim('ptc1', getRandomInt(1,3), true)

			setObjectOrder('enemy', getVar('orderHigh'));

			if luaSpriteExists(getVar('characterActive')) and getVar('characterActive') ~= 'singer' then
				setObjectOrder(getVar('characterActive'), getVar('orderLow'));
			end

			setObjectOrder('ptc1', getVar('orderLow')+1);

			if getVar('enemyName') == 'magma' then
				callOnLuas('camShake', {12})
			end

			if getDataFromSave('TH2L', 'grunts') and type ~= 'double' and grunts ~= 'none' and getRandomBool(70) then
				playSound('punchSound/'..getVar('enemyName')..getRandomInt(0,grunts), .86 * getDataFromSave('TH2L', 'sound'))
			end
			
		elseif type == 'double' then
			setProperty('d_enemy.angle', -200)
			playAnim('d_enemy', 'idle', true)
			doTweenY('d_enemy', 'd_enemy', dyp, 1, 'expoOut')
			doTweenAngle('d_enemya', 'd_enemy', 0, 1, 'expoOut')
			doTweenX('d_enemyx', 'd_enemy', dxp, 1, 'expoOut')
		end

		if not f and getVar('enemyParry') then -- parry

			if songName == 'PRACTICE' then runTimer('countparry', .01) end -- counter
			if getVar('characterActive') == 'mei' then runTimer('countparry', .01) end

			callOnLuas('makeIndicator', {'parry', 1})
			playSound('parry', getDataFromSave('TH2L', 'sound'), 'parry')
			setSoundPitch('parry', getRandomFloat(1,1.04))

			callOnLuas('coloredVignetteFX', {0xFF6FFC, .5})

			local active = getVar('characterActive')
			local type2 = getVar(active..'parrys')
			setVar(active..'parrys', (type2 or 0)+1)

			if type ~= 'quick' then
				callOnLuas('rankPoints', {2, 'parry', 0xFFFFFF})
			else
				callOnLuas('rankPoints', {6, 'superreflex', 0xFFA5EA})
			end


			if not getDataFromSave('TH2L', 'reducedfx') then
				setProperty('switchblockfx.color', 0x008E1C)
				setProperty('switchblockfx.alpha', 1)
				doTweenAlpha('switchblockfx', 'switchblockfx', 0, 0.6)
			end

			if type ~= 'charged' then
				callOnLuas('instaFocus', {'b', -70})
				callOnLuas('focus', {'b', 2, 'expoOut'})
			end

			stop_double()

			if chargedTime ~= nil then
				chargedTime = nil

				playSound('chargedBreak', getDataFromSave('TH2L', 'sound'), 'charged')
			end

			setVar('enemyParry', false)

			return
		end

		setObjectOrder(getVar('characterActive'), getVar('orderLow'))
		setObjectOrder('enemy', getVar('orderHigh'))
		setObjectOrder('ptc1', getVar('orderHigh'))

		if luaSpriteExists('bg_enemy') then
			setObjectOrder('bg_enemy', getVar('orderLow') - 1)
		end

		if difficultyName ~= 'COOP' then
			if getVar('switchBlocking') and getVar('switches') > 0 then -- SWITCH BLOCK

				if songName == 'PRACTICE' then runTimer('countsblock', .01) end -- counter

				callOnLuas('switchBlock')

				if chargedTime ~= nil then
					chargedTime = nil

					playSound('chargedBreak', getDataFromSave('TH2L', 'sound'), 'charged')
				end

				return
			end
		else
			if getVar('switchBlocking') and getVar('coopSwitching') and getVar('switches') > 0 then -- COOP SWITCH
				callOnLuas('switchBlock')

				if chargedTime ~= nil then
					chargedTime = nil

					playSound('chargedBreak', getDataFromSave('TH2L', 'sound'), 'charged')
				end

				return
			end
		end

		if getProperty(getVar('characterActive')..'.animation.name') == 'block' and type ~= 'charged' then

			callOnLuas('instaFocus', {'b', 80});
			callOnLuas('focus', {'b', camS}) -- CAMERA MOVEMENT

			if not getVar('perfectBlocking') then -- BLOCK

				if songName == 'PRACTICE' then runTimer('countblock', .01) end -- counter


				if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(.1, 200) end
				callOnLuas('rankPoints', {-10, ''}); playSound('block', getDataFromSave('TH2L', 'sound'))

				if not getVar('absortion') then
					if getVar('characterActive') == 'fighter' or getVar('characterActive') == 'fighter2' then -- fighter or fighter 2 block
						dmgVal = dmgVal * (getVar(getVar('characterActive')..'Block') + .2)

						setVar(getVar('characterActive')..'HP', getVar(getVar('characterActive')..'HP') - dmgVal)
						callOnLuas('makeIndicator', {dmgVal, 2})
						setVar(getVar('characterActive')..'DmgTake', getVar(getVar('characterActive')..'DmgTake')+dmgVal)

					elseif getVar('characterActive') == 'singer' then -- singer block
						dmgVal = dmgVal * (getVar('singerBlock') + .2)

						setVar('singerHP', getVar('singerHP') - dmgVal)
						callOnLuas('makeIndicator', {dmgVal, 2})
						setVar('fighterDmgTake', getVar('fighterDmgTake')+dmgVal)
					end

					callOnLuas('onUpdateBlood')
				end

				


			else -- PERFECT BLOCK

				if songName == 'PRACTICE' then runTimer('countpblock', .01) end -- counter
				

				if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.6, 500) end

				callOnLuas('rankPoints', {1, 'perfectblock'}); playSound('perfect-block', getDataFromSave('TH2L', 'sound'));

				if not reducedFX then callOnLuas('coloredVignetteFX', {0x8888FF, 0.5}); end

				if not getVar('absortion') then
					if getVar('characterActive') == 'fighter' or getVar('characterActive') == 'fighter2' then -- fighter or fighter 2 p-block
						
						callOnLuas('makeIndicator', {'perfect', 2})

						if getDataFromSave('TH2L', 'curOrder') == 'fragile' then return end

						dmgVal = dmgVal * getVar(getVar('characterActive')..'Block')
						setVar(getVar('characterActive')..'HP', getVar(getVar('characterActive')..'HP') - dmgVal)
						callOnLuas('makeIndicator', {dmgVal, 2})
						
						setVar(getVar('characterActive')..'DmgTake', getVar(getVar('characterActive')..'DmgTake')+dmgVal)

					elseif getVar('characterActive') == 'singer' then -- singer p-block

						callOnLuas('makeIndicator', {'perfect', 2})

						if getDataFromSave('TH2L', 'curOrder') == 'sing' or getDataFromSave('TH2L', 'curOrder') == 'fragile' then return end

						dmgVal = dmgVal * getVar('singerBlock')

						setVar('singerHP',getVar('singerHP') - dmgVal)
						callOnLuas('makeIndicator', {dmgVal, 2})
						setVar('fighterDmgTake', getVar('fighterDmgTake')+dmgVal)

					end

					callOnLuas('onUpdateBlood')

					
				end
			end

			
		else -- DAMAGE TAKEN (HURT)

			callOnLuas('rankPoints', {-8, ''})

			callOnLuas('instaFocus', {'b', 35})
			callOnLuas('focus', {'b', .5, 'elasticOut'}) -- CAMERA MOVEMENT



			if luaSpriteExists('shield') and getProperty('shield.alpha') > 0 then -- SHIELD
				setProperty('shield.alpha', getProperty('shield.alpha')-0.25)
				scaleObject('shield', 1.3, 1.3, false)
				callOnLuas('tween', {'s', 'shield', 1, .5, 'elasticOut'})

				playSound('shield', getDataFromSave('TH2L', 'sound'), 'shield')
				setSoundPitch('shield', getRandomFloat(1.2,1.3))

				if getProperty('shield.alpha') == 0.25 then
					removeLuaSprite('shield')
				end

				if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.1, 200) end
				return
			end

			


			if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.3, 200) end

			playSound('hurt', getDataFromSave('TH2L', 'sound')); -- HURT
			setVar('OVERKILL', false);
			callOnLuas('camShake', {7})

			if getVar('enemyHeal') then -- enemy auto-heal
				setVar('enemyHP', getVar('enemyHP') + 20)
			end

			setVar('cooldownTime', stunTime*1.3)

			if not reducedFX then
				callOnLuas('coloredVignetteFX', {0xFF0000, 0.6})

				cancelTween('hudx')
				setProperty('camHUD.x', 30); doTweenX('hudx', 'camHUD', 0, 2, 'expoOut')
			end

			playAnim(getVar('characterActive'), 'hurt', true)


			if getVar('practiceMode') then return end

			local a = getVar('characterActive')
			callOnLuas('makeIndicator', {dmgVal*getVar(a..'Vuln'), 2})

			if getVar('characterActive') == 'fighter' or getVar('characterActive') == 'fighter2' then
				callOnLuas('fighterHurt')

				local a = getVar('characterActive')
				setVar(a..'HP', getVar(a..'HP') - (dmgVal * getVar(a..'Vuln')) )
				setVar(a..'DmgTake', getVar(a..'DmgTake')+(dmgVal * getVar(a..'Vuln')))

				setVar(getVar('characterActive')..'Stun', true)

			elseif getVar('characterActive') == 'singer' then
				setVar('singerHP', getVar('singerHP') - dmgVal)
				setVar('fighterDmgTake', getVar('fighterDmgTake')+dmgVal)
			end

			if chargedTime ~= nil then
				chargedTime = nil
				playSound('charged', getDataFromSave('TH2L', 'sound'), 'charged')
				callOnLuas('flashFX')
			end

			callOnLuas('onUpdateBlood')
			
		end



		if not reducedMove then cameraShake('game', .005, .05) end
end





function enemyTakeDMG()
	if getVar('stopGame') then return end



	if getDataFromSave('TH2L', 'gamepad-rumble') then gamepadRumble(0.2, 120) end

	callOnLuas('camShake', {6})

	local a1 = getProperty('enemy.animation.name') ~= 'prepare' and getProperty('enemy.animation.name') ~= 'basic'
	local a2 = getProperty('enemy.animation.name') == 'basic' and getProperty('enemy.animation.finished')
	if a1 or a2 then
		playAnim('enemy', 'hurt', true)
		cancelTimer('enemyIdle'); runTimer('enemyIdle', 1)

		setObjectOrder('enemy', getVar('orderLow'))
		setObjectOrder(getVar('characterActive'), getVar('orderHigh'))
	end

	if not reducedFX then
		erazorParticles('')
	end

	setObjectOrder('ptc0', getObjectOrder('enemy')+1); playAnim('ptc0', getRandomInt(1, 3), true)
	

	if luaSpriteExists('bg_enemy') then
		setObjectOrder('bg_enemy', getVar('orderLow') - 1)
	end

	setProperty('enemy.x', getProperty('enemy.x') - 10)
	doTweenX('enemy', 'enemy', xp, 0.5, 'expoOut')

	setProperty('enemy.angle', getProperty('enemy.angle') - getRandomFloat(-1,1))
	doTweenAngle('enemyang', 'enemy', 0, 0.5, 'elasticOut')
end




-- DOPPEL CANCEL
function onBasicATK()
	if getVar('enemyName') == 'doppel' and getRandomBool(2) then
		playAnim('enemy', 'special', true)
		playAnim(getVar('characterActive'), 'hurt', true)

		setVar('cooldownTime', .8)

		callOnLuas('fighterHurt')


		callOnLuas('makeIndicator', {'doppel', 2})
		playSound('cancel', getDataFromSave('TH2L', 'sound'))

		cancelTimer('enemyIdle'); runTimer('enemyIdle', 1)
	end
end

function onSecATK()
	if getVar('enemyName') == 'doppel' and getRandomBool(2) then
		playAnim('enemy', 'special', true)
		playAnim(getVar('characterActive'), 'hurt', true)
		setVar('cooldownTime', 1)

		callOnLuas('fighterHurt')

		callOnLuas('makeIndicator', {'doppel', 2})
		playSound('cancel', getDataFromSave('TH2L', 'sound'))

		cancelTimer('enemyIdle'); runTimer('enemyIdle', 1)
	end
end



function opponentNoteHit(id, dir, noteType, isSustainNote)
	if getVar('stopGame') then return end

	if not isSustainNote then
		if getVar('enemyName') == 'magma' then
			callOnLuas('camShake', {3})
		end
	end

	if not isSustainNote and getProperty('enemy.animation.name') ~= 'prepare' and getProperty('enemy.animation.name') ~= 'basic' then
		playAnim('enemy', dir..'dir', true)
		cancelTimer('enemyIdle'); runTimer('enemyIdle', 1)
	end

	if isSustainNote and getProperty('enemy.animation.name') ~= 'prepare' and getProperty('enemy.animation.name') ~= 'basic' then
		if getProperty('enemy.animation.name') ~= dir..'dir' then
			playAnim('enemy', dir..'dir', true)
		end

		cancelTimer('enemyIdle'); runTimer('enemyIdle', 1)
	end

	if getVar('enemyName') == 'male' and dir == 3 and getVar('characterActive') == 'singer' then
		playAnim('singer', 'hurt')
		playSound('punchSound/hit1', 0.4 * getDataFromSave('TH2L', 'sound'))
	end

	
end

function onTimerCompleted(tag)
	if getVar('stopGame') then return end
	-----

	if tag == 'doubleState' then doubleState = true end
	if tag == 'enemyIdle' then playAnim('enemy', 'idle', true) end

	if tag == 'resetChargedTime' then chargedTime = nil end
end

function onTweenCompleted(tag)

	if tag == 'd_enemy' then
		doTweenY('d_enemy2', 'd_enemy', dyp + 30, 2, 'sineInOut')
	end

	if tag == 'd_enemy2' then
		doTweenY('d_enemy', 'd_enemy', dyp, 2, 'sineInOut')
	end
end

function addThreat(name, type)
	if type == 'enemy' then
		table.insert(elist, name)
	elseif type == 'curse' then
		addLuaScript('assets/modpack/scripts/curses/'..name..'Spawn')
	end
end


function arenaCrush()
	basicTime = -99
	basic2Time = -99
	doubleTime = -99

	cancelTween('enemyang'); cancelTween('enemy')
	removeLuaSprite('enemy'); removeLuaSprite('bg_enemy');

	if luaSpriteExists('d_enemy') then
		cancelTween('d_enemy'); cancelTween('d_enemy2')
		cancelTween('d_enemy'); cancelTween('d_enemya'); cancelTween('d_enemyx')
		removeLuaSprite('d_enemy')
	end

	setVar('enemyName', getVar('nextEnemy'))
	createEnemy(getVar('enemyName'))

	if luaSpriteExists('d_enemy') then setObjectOrder('d_enemy', getVar('Order1') + 2) end

	setObjectOrder('enemy', getVar('orderLow'))
	setObjectOrder('bg_enemy', getVar('orderLow') - 1)

	if getVar('arenaEnemies') > 2 then
		setProperty('bg_enemy.visible', true)
	else
		setProperty('bg_enemy.visible', false)
	end

	if getVar('arenaEnemies') > 0 then
		setProperty('enemy.visible', true)
		setProperty('enemy.x', xp - 300)
		doTweenX('enemy', 'enemy', xp, 1, 'expoOut')
	else
		setProperty('enemy.visible', false)
		if luaSpriteExists('d_enemy') then
			setProperty('d_enemy.visible', false)
		end
		callOnLuas('arenaRoundEnd')
		setVar('arenaWave', getVar('arenaWave') + 1)
		callOnLuas('hitPattern', {getVar('arenaWave')})
		setVar('stopGame', true)
	end

	callOnLuas('focus', {'b', 2, 'expoOut'})
end

function enemyKeys()
	keybonus = getVar('keyBonus') or 0
	setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + (enemies[getVar('enemyName')].keys) + keybonus)
	playSound('ui/keys', getDataFromSave('TH2L', 'sound'))
end




function prepareFX(i)

	if getProperty('blindfx.visible') then
		setProperty('blindfx.alpha', .8); doTweenAlpha('blindfx', 'blindfx', 1, .2)
		return
	end

	if i == 1 then callOnLuas('coloredVignetteFX', {0x5A80CD, 0.6}) end
	if i == 2 then callOnLuas('coloredVignetteFX', {0xFF0000, .6}) end

	-- alpha
	setProperty('sp0-'..i..'.alpha', 1)
	doTweenAlpha('sp0a'..i, 'sp0-'..i, 0, 0.3, 'circIn')

	setProperty('sp1-'..i..'.alpha', 1)
	doTweenAlpha('sp1a'..i, 'sp1-'..i, 0, 0.3, 'circIn')

	setProperty('sp2-'..i..'.alpha', 1)
	doTweenAlpha('sp2a'..i, 'sp2-'..i, 0, 0.3, 'circIn')

	setProperty('sp3-'..i..'.alpha', 1)
	doTweenAlpha('sp3a'..i, 'sp3-'..i, 0, 0.3, 'circIn')

	-- scale
	setProperty('sp0-'..i..'.scale.y', 1)
	doTweenY('sp0s'..i, 'sp0-'..i..'.scale', 1.5, 0.4, 'circOut')

	setProperty('sp1-'..i..'.scale.y', 1)
	doTweenY('sp1s'..i, 'sp1-'..i..'.scale', 1.5, 0.4, 'circOut')

	setProperty('sp2-'..i..'.scale.y', 1)
	doTweenY('sp2s'..i, 'sp2-'..i..'.scale', 1.5, 0.4, 'circOut')

	setProperty('sp3-'..i..'.scale.y', 1)
	doTweenY('sp3s'..i, 'sp3-'..i..'.scale', 1.5, 0.4, 'circOut')

	-- move
	setProperty('sp0-'..i..'.y', 400)
	doTweenY('sp0x', 'sp0-'..i, 500 - 500, 0.3, 'sineInOut')

	setProperty('sp1-'..i..'.y', 700)
	doTweenY('sp1x', 'sp1-'..i, 800 + 500, 0.3, 'sineInOut')
	
	setProperty('sp2-'..i..'.x', 590)
	doTweenX('sp2x', 'sp2-'..i, 590 - 500, 0.3, 'sineInOut')

	setProperty('sp3-'..i..'.x', 900)
	doTweenX('sp3x', 'sp3-'..i, 900 + 500, 0.3, 'sineInOut')
	
end

--------------------------------------
function stop_double()
	if not luaSpriteExists('d_enemy') then return end
	if not doubleState then return end

	doubleTime = nil
	doubleState = false

	setProperty('d_enemy.angle', -200)
	playAnim('d_enemy', 'idle', true)
	doTweenY('d_enemy', 'd_enemy', dyp, .6, 'expoOut')
	doTweenAngle('d_enemya', 'd_enemy', 0, .6, 'elasticOut')
	doTweenX('d_enemyx', 'd_enemy', dxp, .6, 'expoOut')
end
