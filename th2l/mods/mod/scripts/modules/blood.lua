function onCreatePost()
	makeBlood('image', 0, 0, 1)

	makeBlood(1, -50, -50, 1)
	makeBlood(2, -100, 400, .7)
	makeBlood(3, -180, 130, 1.2)
	makeBlood(4, -130, 600, 1.7)

	makeBlood(5, 300, -80, 1.3)
	makeBlood(6, 200, -100, .6)
	makeBlood(7, 600, -140, 1.1)
	makeBlood(8, 770, -110, .4)

	makeBlood(9, 930, -80, .9)
	makeBlood(10, 1120, -50, 1.4)
	makeBlood(11, 1180, 500, 1.1)
	makeBlood(12, 1200, 300, .8)

	makeBlood(13, 400, 620, .7)
	makeBlood(14, 500, 660, 1)
	makeBlood(15, 900, 610, 1.4)
	makeBlood(16, 160, 540, .7)

	makeBlood(17, 90, 50, .4)
	makeBlood(18, 700, -30, .3)
	makeBlood(19, 1100, 130, .6)

	onUpdateBlood()
end

function onUpdateBlood()
	if not getDataFromSave('TH2L', 'blood') then return end
	if loadedSongName == 'arena' then return end

	if not getVar('coopMode') and not getVar('soloSinger') and loadedSongName ~= 'arena' then
		curHP = getVar('singerHP') + getVar('fighterHP')
		maxHP = getVar('singerMaxHP') + getVar('fighterMaxHP')

	elseif getVar('coopMode') then
		curHP = getVar('fighterHP')
		maxHP = getVar('fighterMaxHP')

	elseif loadedSongName == 'arena' then
		curHP = getVar('fighterHP') + getVar('fighter2HP')
		maxHP = getVar('fighterMaxHP') + getVar('fighter2MaxHP')

	elseif getVar('soloSinger') then
		curHP = getVar('singerHP')
		maxHP = getVar('singerMaxHP')
	end

	showHP = curHP / maxHP

	for i = 1, 19 do
		doTweenAlpha('ablood'..i, 'blood'..i, .5-(showHP*.5), 0.6, 'expoOut')
	end

	doTweenAlpha('aredBlood', 'redBlood', 1-(showHP), 0.6, 'expoOut')
end

function makeBlood(id, x, y, s)
	if id ~= 'image' then
		makeLuaSprite('blood'..id, 'blood', x, y)
		scaleObject('blood'..id, s, s, false)
		addLuaSprite('blood'..id)
		setObjectCamera('blood'..id, 'hud'); 
		setProperty('blood'..id..'.alpha', 0); setBlendMode('blood'..id, 'multiply')
	else
		makeLuaSprite('redBlood', 'redBlood', 0, 0); addLuaSprite('redBlood')
		setObjectCamera('redBlood', 'hud'); scaleObject('redBlood', 4, 4, true) 
		setProperty('redBlood.alpha', 0); setBlendMode('redBlood', 'multiply')
		setProperty('redBlood.antialiasing', false)
	end

	

	if id == 'image' then return end

	tweenTime = getRandomFloat(1,3)
	runTimer('oblood'..id, tweenTime)
	startTween('oblood'..id, 'blood'..id..'.scale', {x = getProperty('blood'..id..'.scale.x') - 0.2, y = getProperty('blood'..id..'.scale.y') - 0.2}, tweenTime, {ease = 'sineInOut'})
end

function onTimerCompleted(tag)
	if not getDataFromSave('TH2L', 'blood') then return end

	for i = 1, 19 do
		if tag == 'oblood'..i then
			tweenTime = getRandomFloat(1,3)
			runTimer('cblood'..i, tweenTime)
			startTween('cblood'..i, 'blood'..i..'.scale', {x = getProperty('blood'..i..'.scale.x') + 0.2, y = getProperty('blood'..i..'.scale.y') + 0.2}, tweenTime, {ease = 'sineInOut'})
		elseif tag == 'cblood'..i then
			tweenTime = getRandomFloat(1,3)
			runTimer('oblood'..i, tweenTime)
			startTween('oblood'..i, 'blood'..i..'.scale', {x = getProperty('blood'..i..'.scale.x') - 0.2, y = getProperty('blood'..i..'.scale.y') - 0.2}, tweenTime, {ease = 'sineInOut'})
		end
	end
end