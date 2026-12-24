initSaveData('TH2L')

if songName == 'Empty' then
	close()
end

local names = {'fighter', 'singer', 'enemy'}

local splashThing = 0
local bloodState = 0

function onCreatePost()
	if getDataFromSave('TH2L', 'reducedfx') then return end

	makeLuaSprite('flashsquare'); addLuaSprite('flashsquare', true); setProperty('flashsquare.alpha', 0)
	makeGraphic('flashsquare', 1290, 730, 'FFFFFF'); setObjectCamera('flashsquare', 'other')
end

function onSongStart()
	if not getDataFromSave('TH2L', 'reducedfx') then

	-- SCREEN EFFECTS
	makeLuaSprite('vignette', 'game_interface/vignette', 0, 0); addLuaSprite('vignette', true)
	setScrollFactor('vignette', 0, 0); scaleObject('vignette', 4, 4)
	setProperty('vignette.alpha', 0)

	makeLuaSprite('colored_vignette', 'game_interface/colored_vignette', 0, 0); addLuaSprite('colored_vignette', true)
	setScrollFactor('colored_vignette', 0, 0); scaleObject('colored_vignette', 4, 4)
	setProperty('colored_vignette.alpha', 0)

	makeLuaSprite('effect_vignette', 'game_interface/colored_vignette', 0, 0); addLuaSprite('effect_vignette', true)
	setScrollFactor('effect_vignette', 0, 0); scaleObject('effect_vignette', 4, 4)
	setProperty('effect_vignette.alpha', 0)


	end
end

function camShake(str, time)
	if getDataFromSave('TH2L', 'reducedmove') then return end 
	str = str * .4

	setProperty('camGame.x', getRandomInt(-1,1,'0')*str)
	setProperty('camGame.y', getRandomInt(-1,1,'0')*str)

	doTweenX('camGameX', 'camGame', 0, time or .4, 'elasticOut')
	doTweenY('camGameY', 'camGame', 0, time or .4, 'elasticOut')
end


function flashFX(v)
	cancelTween('flashsquare')
	cancelTimer('flashsquare')
	setProperty('flashsquare.alpha', 1)

	if not v then
		doTweenAlpha('flashsquare', 'flashsquare', 0, 0.07, 'expoIn')
	else
		doTweenAlpha('flashsquare', 'flashsquare', 0, .1, 'expoIn')
	end
end

flicker = {}
flicker_color = {}

function objectFlickerFX(name, color)
	callMethod(name..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
	table.insert(flicker, #flicker+1, name)
	runTimer('flicker'..#flicker, .05)
end


function vignetteFX(alpha, time) doTweenAlpha('vignette', 'vignette', alpha, time, 'sineInOut') end

function coloredVignetteFX(color, time)
	setProperty('colored_vignette.color', color); setProperty('colored_vignette.alpha', 0.3)
	doTweenAlpha('colored_vignette', 'colored_vignette', 0, time, 'circIn')
end

function effectVignetteFX(color, time)
	setProperty('effect_vignette.color', color); setProperty('effect_vignette.alpha', 0.4)
	doTweenAlpha('effect_vignette', 'effect_vignette', 0, time)
end



function onTimerCompleted(tag)
	for i = 1, 32 do
		if tag == 'flicker'..i then
			callMethod(flicker[i]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})

			for i = 1, 3 do callMethod(names[i]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0}) end
		end
	end

	if tag == 'flashsquare' then
		cancelTween('flashsquare')
		setProperty('flashsquare.alpha', 0)
	end

	if tag == 'flashsquare2' then
		doTweenAlpha('flashsquare', 'flashsquare', 0, .1, 'linear')
	end

end

function onTweenCompleted(tag)
	if tag == 'blood' then if getProperty('blood.alpha') == 0 then
		doTweenAlpha('blood', 'blood', 1 - (getVar('fighterHP') + getVar('singerHP'))
		/ (getVar('fighterMaxHP') + getVar('singerMaxHP')), 1, 'sineInOut')
		else doTweenAlpha('blood', 'blood', 0, 1, 'sineInOut') end
	end

	if tag == splashThing..'spfx0a' then
		for i = 0, splashThing do
			for j = 0, 6 do
				removeLuaSprite(i..'spfx'..j)
			end
		end
	end
end

function onSplashFX(x, y, scale, texture)

	if getDataFromSave('TH2L', 'reducedfx') then return end

	setProperty('fx0.x', x); setProperty('fx0.y', y); setProperty('fx0.alpha', 1)
	doTweenAlpha('fx0a', 'fx0', 0, 0.5, 'circOut')
	callMethod('fx0.scale.set', {scale, scale});
	startTween('fx0sc', 'fx0.scale', {x = scale * 1.5, y = scale * 1.5}, 0.5, {ease = 'expoOut'})

	for i = 1, 6 do
		setProperty('fx_'..texture..''..i..'.x', x); setProperty('fx_'..texture..''..i..'.y', y); setProperty('fx_'..texture..''..i..'.alpha', 1)
		doTweenAlpha('fx_'..texture..''..i, 'fx_'..texture..''..i, 0, 0.5, 'circOut')
		callMethod('fx_'..texture..''..i..'.scale.set', {scale, scale});
		doTweenAngle('spfx'..i..'ang', 'fx_'..texture..''..i, (getRandomFloat(-1, 1) * 90), 0.4, 'circOut')

		startTween('spfxs'..i, 'fx_'..texture..''..i..'.scale', {x = 0, y = 0}, 0.5, {ease = 'sineIn'})
		startTween('spfx'..i, 'fx_'..texture..''..i, {x = x + (scale * (getRandomFloat(-1, 1) * 90)), y = y + (scale * (getRandomFloat(-1, 1) * 90))}, 0.4, {ease = 'circOut'})
	end


	splashThing = splashThing + 1
end