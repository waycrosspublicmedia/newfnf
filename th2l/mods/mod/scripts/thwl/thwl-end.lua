local color = {
	draw = 'bf5f00',
	crushing = '003FFF',
	defeat = '00FFFF',
	finish = 'AAAAAA',
	completed = '00FF00'
}

local gs = .667
local shakerank = false
local shakey = 0

local result = 0
local miniranks = 0

local rankcolors = {
	'81BF00', 'bf7000', 'bf0400', '6700bf', '0c00bf', '002ebf', '009abf', '00bf3e'
}

inputsel = 0
ending = ''

function endingType(type)

	keybonus = getVar('keyBonus') or 0

    cancelTween('d_enemy'); cancelTween('d_enemy2')



	if type ~= 'defeat' then
		callOnLuas('emptyItems')
		flushSaveData('TH2L')

		if getDataFromSave('TH2L', 'curOrder') ~= nil and getDataFromSave('TH2L', 'curOrder') ~= '' then
			type = 'completed'
		end
	end

	setProperty('camHUD.visible', false)


	if getDataFromSave('TH2L', 'mobile') and getDataFromSave('TH2L', 'device') ~= 'gamepad' then
		callOnLuas('visibleBtn', {0})
	end

	cancelTimer('enemyIdle'); cancelTimer('fighterIdle'); cancelTimer('singerIdle')

	if ending ~= '' then return end

	dialogTable = getSortedCSV('dialogs/results.csv', getDataFromSave('TH2L', 'language'))
	ending = type

	precacheMusic('ost/results')

	-- VARS
	setVar('stopArena', true)
	setVar('stopGame', true)
	soundFadeOut('Ambient', 1, 0)
	soundFadeOut(_, 1, 0)
	

	startTween('playbackTwn', 'game', {playbackRate = 1}, 1, {ease = 'expoOut'})


	if loadedSongName == 'arena' then
		vlang = '-'..string.lower(getDataFromSave('TH2L', 'voices-lang'))
		playSound('ambient/arenaAnnouncer/finish'..vlang, getDataFromSave('TH2L', 'dialog') * .6, 'announcerD')

		makeLuaSprite('end_black'); addLuaSprite('end_black')
		makeGraphic('end_black', 1280, 720, '000000'); setObjectCamera('end_black', 'other')
	end

	-- SCRIPTS

	removeLuaSprite('flashsquare')

	runHaxeCode([[
        game.camGame.setFilters([]);
    ]])

	if getVar('OVERKILL') and getVar('rank') == 7 then
		setVar('rank', 8)
	end


	-- CREATE

	makeLuaSprite('end_color'); addLuaSprite('end_color', true)
	makeGraphic('end_color', 1280, 720, 'FFFFFF'); setScrollFactor('end_color', 0, 0); setBlendMode('end_color', 'subtract')
	doTweenColor('end_colorc', 'end_color', color[type], .5)

	if type == 'crushing' or type == 'completed' or loadedSongName == 'arena' then
		makeLuaSprite('end_f'); addLuaSprite('end_f'); setBlendMode('end_f', 'add')
		makeGraphic('end_f', 1280, 720, 'FFFFFF'); setObjectCamera('end_f', 'other')
		doTweenAlpha('end_f', 'end_f', 0, 2, 'expoOut')
	end

	if type == 'crushing' then playSound('end_crushing', getDataFromSave('TH2L', 'sound'), 'crushing') end

	createInstance('backdrop', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); setProperty('backdrop.alpha', 0)
    loadGraphic('backdrop', 'game_interface/results/backdrop2'); setObjectCamera('backdrop', 'other'); addLuaSprite('backdrop')
    setProperty('backdrop.velocity.x', 30)

	makeLuaSprite('end_barw1', nil, 0, -104); makeGraphic('end_barw1', 1280, 104); addLuaSprite('end_barw1'); setObjectCamera('end_barw1', 'other');
	makeLuaSprite('end_barw2', nil, 0, 720); makeGraphic('end_barw2', 1280, 104); addLuaSprite('end_barw2'); setObjectCamera('end_barw2', 'other');

	makeLuaSprite('end_bar1', nil, 0, -100); makeGraphic('end_bar1', 1280, 100, '181821'); addLuaSprite('end_bar1'); setObjectCamera('end_bar1', 'other');
	makeLuaSprite('end_bar2', nil, 0, 720); makeGraphic('end_bar2', 1280, 100, '181821'); addLuaSprite('end_bar2'); setObjectCamera('end_bar2', 'other'); 

	for i = 0, 2 do
		makeLuaText('end_title'..i, string.upper(type)..' ', 1280); addLuaText('end_title'..i); setObjectCamera('end_title'..i, 'other')
		setTextFont('end_title'..i, 'rapid.otf'); setTextSize('end_title'..i, 150); screenCenter('end_title'..i, 'y'); setTextBorder('end_title'..i, 0)

		setProperty('end_title'..i..'.alpha', 1/(i+1))
	end

	makeLuaSprite('end_flash'); addLuaSprite('end_flash', true); setProperty('end_flash.alpha', 0)
	makeGraphic('end_flash', 1280, 720); setObjectCamera('end_flash', 'camOther')

	-- TWEENS

	doTweenAlpha('camHUD', 'camHUD', 0, 1, 'expoOut')

	setProperty('end_color.alpha', 0)
	doTweenAlpha('end_color', 'end_color', 1, 1, 'expoOut')

	doTweenY('end_barw1', 'end_barw1', 0, 1, 'expoOut')
	doTweenY('end_barw2', 'end_barw2', 720-104, 1, 'expoOut')

	doTweenY('end_bar1', 'end_bar1', 0, 2, 'expoOut')
	doTweenY('end_bar2', 'end_bar2', 720-100, 2, 'expoOut')

	for i = 0, 2 do
		setProperty('end_title'..i..'.x', getProperty('end_title'..i..'.x')-500)
		doTweenX('end_titlex'..i, 'end_title'..i, getProperty('end_title'..i..'.x')+500, 1+(i*.7), 'expoOut')
	end

	runTimer('end_anim', 3)

end


function onTimerCompleted(tag)

	if tag == 'end_anim' then
		if luaSpriteExists('end_f') then removeLuaSprite('end_f') end

		doTweenY('end_barw1', 'end_barw1', -50, 1, 'expoOut')
		doTweenY('end_barw2', 'end_barw2', 720-54, 1, 'expoOut')

		doTweenY('end_bar1', 'end_bar1', -50, 1, 'expoOut')
		doTweenY('end_bar2', 'end_bar2', 720-50, 1, 'expoOut')


		removeLuaText('end_title1'); removeLuaText('end_title2')

		startTween('end_title0', 'end_title0.scale', {x = .4, y = .4}, .5, {ease = 'backInOut'})
		doTweenY('end_title0y', 'end_title0', 80, .5, 'circInOut')

		doTweenAlpha('end_flash', 'end_flash', .7, .5)
		runTimer('end_result1', .51)

		playSound('riser', getDataFromSave('TH2L', 'sound'), 'riser')
		setSoundPitch('riser', 1.8)
	end

	if tag == 'end_result1' then
		setProperty('end_flash.alpha', 1)
		doTweenAlpha('end_flash', 'end_flash', 0, 1, 'expoOut')

		removeLuaText('end_title0')

		setProperty('backdrop.alpha', .04)

		makeSprite('deco1', 'deco1', -20, 520); makeSprite('deco2', 'deco2', 1010, 520)


		-- title

		makeSprite('fx', 'fx', 0, 79); setBlendMode('fx', 'add')

		createInstance('res_titlebd', 'flixel.addons.display.FlxBackdrop', {nil, 0x01}); setProperty('res_titlebd.alpha', .6)
	    loadGraphic('res_titlebd', 'game_interface/results/'..ending..'_bd'); setObjectCamera('res_titlebd', 'other'); addLuaSprite('res_titlebd')
	    setProperty('res_titlebd.y', 130); setProperty('res_titlebd.velocity.x', 60); setBlendMode('res_titlebd', 'add')

		makeSprite('res_title', ending, 0, 111); screenCenter('res_title', 'x');

		makeText('res_song', string.upper(loadedSongName):gsub("-", " "), 1280, 0, 10, 24)

		makeText('res_titled', dialogTable[ending..'_t'], 1280, 0, 83, 24); setTextColor('res_titled', '000000')
		setProperty('res_titled.letterSpacing', 4); setTextFont('res_titled', 'rapid.otf')



		------------------------------- table

		makeLuaSprite('tween');

		
		-- table info
		infosave = {}

		if loadedSongPath ~= 'arena' then
			makeSprite('table', 'table', 0, 265)

			rsaves = {
				(getVar('goodAccu')/getVar('totalAccu'))*100, getVar('maxCombo'), getVar('misses'),
				getVar('fighter'..getVar('fighterType2')..'s'), getVar('fighterDmgDealt'), getVar('fighterDmgTake'),
				getVar('totalRP'), getVar('switchBlocks'), getVar('itemsUsed')
			}

			rnames = {
				result1 = {dialogTable['accu'], dialogTable['combo'], dialogTable['misses']},
				result2 = {dialogTable[getVar('fighterType2') or 'cancel'], dialogTable['dmgdealt'], dialogTable['dmgtaken']},
				result3 = {dialogTable['style'], dialogTable['switchblocks'], dialogTable['items']},
			}

			miniranktype = {'s','f','p'}
		else
			makeSprite('table', 'table2', 0, 265)

			rsaves = {
				getVar('fighter'..getVar('fighterType2')..'s'), getVar('fighterDmgDealt'), getVar('fighterDmgTake'),
				getVar('fighter2'..getVar('fighter2Type2')..'s'), getVar('fighter2DmgDealt'), getVar('fighter2DmgTake'),
				getVar('arenaWave'), getVar('switchBlocks'), getVar('shards')
			}

			rnames = {
				result1 = {dialogTable[getVar('fighterType2')], dialogTable['dmgdealt'], dialogTable['dmgtaken']},
				result2 = {dialogTable[getVar('fighter2Type2')], dialogTable['dmgdealt'], dialogTable['dmgtaken']},
				result3 = {dialogTable['lastround'], dialogTable['switchblocks'], dialogTable['entities']},
			}

			miniranktype = {'f','f','p'}
		end


		makeText('res_results', dialogTable['results']..' ', 547, 360, 260, 32); setTextFont('res_results', 'rapid.otf')
		setTextBorder('res_results', 4, '181821')

		for i = 1, 3 do
			makeText('result'..i, rnames['result'..i][1]..' ?\n'..rnames['result'..i][2]..' ?\n'..rnames['result'..i][3]..' ?', 0, 456, 302+(81*(i-1)), 18)
			setTextAlignment('result'..i, 'left'); setProperty('result'..i..'.letterSpacing', 3); setProperty('result'..i..'._defaultFormat.leading', -4)

			setProperty('result'..i..'.alpha', .5)
		end


		---------- ANIMS

		scaleObject('res_title', gs*1.2, gs*.8, false); screenCenter('res_title', 'x')
		startTween('res_title', 'res_title.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})

		setProperty('camOther.zoom', 1.05)
		doTweenZoom('camOtherZ', 'camOther', 1, .4, 'elasticOut')


		setProperty('table.angle', -2)
		doTweenAngle('tableang', 'table', 0, .5, 'elasticOut')
		
		scaleObject('table', gs*.9, gs*.9, false); screenCenter('table', 'x')
		startTween('tables', 'table.scale', {x = gs, y = gs}, .4, {ease = 'elasticOut'})

		scaleObject('res_results', .9, .9, false)
		startTween('res_results', 'res_results.scale', {x = 1, y = 1}, .5, {ease = 'elasticOut'})


		runTimer('result_1', .5)

		playSound('confirmMenu', getDataFromSave('TH2L', 'sound'), 'confirmMenu')
		playMusic('ost/results', getDataFromSave('TH2L', 'music'), true)
	end





	for i = 1, 9 do
		if tag == 'result_'..i then
			result = 0
			cancelTween('tween');
			setProperty('tween.x', 0)

			target = math.floor(rsaves[i])
			result = i

			table.insert(infosave, target)

			if i % 3 == 1 then
				setProperty('result'..((i+2)/3)..'.alpha', 1)

				if luaTextExists('result'..((i+2)/3)-1) then
					setProperty('result'..(((i+2)/3)-1)..'.alpha', .5)
				end
			end

			if target > 70 then

				doTweenX('tween', 'tween', target, .5+(1), 'expoOut')
				cancelTween('camOtherZ')
				doTweenZoom('camOtherZ', 'camOther', 1.1, .1+(1), 'expoOut')
				runTimer('result_fx', .7 + (1))

				if i % 3 ~= 0 then
					runTimer('result_'..i+1, .8 + (1))
				else
					runTimer('minirank', .8 + (1))
					runTimer('result_'..i+1, 1.5 + (1))
				end
			else
				doTweenX('tween', 'tween', target, .2, 'expoOut')

				if i % 3 ~= 0 then
					runTimer('result_'..i+1, .5)
				else
					runTimer('minirank', .3)
					runTimer('result_'..i+1, 1)
				end
			end
		end
	end

	if tag == 'result_fx' then
		cancelTween('camOtherZ')
		setProperty('camOther.zoom', getProperty('camOther.zoom')+.1)
		doTweenZoom('camOtherZ2', 'camOther', 1.17, .4, 'elasticOut')

		playSound('ui/toc', getDataFromSave('TH2L', 'sound'), 'click')
	end

	if tag == 'minirank' then
		makeMiniRank()
	end


	if tag == 'result_10' then
		doTweenAlpha('result1', 'result1', 1, 1)
		doTweenAlpha('result2', 'result2', 1, 1)

		local x = 280
		local t = 1.5
		doTweenX('tablex', 'table', getProperty('table.x')+x, t, 'expoOut')
		doTweenX('res_resultsx', 'res_results', getProperty('res_results.x')+x, t, 'expoOut')

		for i = 1, 3 do
			doTweenX('resultx'..i, 'result'..i, getProperty('result'..i..'.x')+x, t, 'expoOut')
			doTweenX('minirankx'..i, 'minirank'..i, getProperty('minirank'..i..'.x')+x, t, 'expoOut')
		end

		makeSprite('THEBIGRANK', 'rank'..getVar('rank'), -800, 0); screenCenter('THEBIGRANK', 'y')
		callMethod('THEBIGRANK.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0}); setProperty('THEBIGRANK.y', getProperty('THEBIGRANK.y')+50)

		doTweenX('THEBIGRANK', 'THEBIGRANK', 0, t, 'expoOut')

		setObjectOrder('end_flash', 300)
		doTweenAlpha('end_flash', 'end_flash', .6, t, 'expoOut')

		playSound('ui/results/riser', getDataFromSave('TH2L', 'sound'), 'riser')

		doTweenZoom('camOtherZ', 'camOther', 1.06, t, 'circIn')
	end


	if tag == 'menuCreate' then

		makeSprite('b_rest', 'buttom', 487, 645+20); makeText('t_rest', dialogTable['restart'], 148, 487, 645+6+20, 24)
		makeSprite('b_cont', 'buttom', 644, 645+20); makeText('t_cont', dialogTable['continue'], 148, 644, 645+6+20, 24)

		local btags = {'b_rest', 't_rest', 'b_cont', 't_cont'}
		for i = 1, 4 do
			setProperty(btags[i]..'.alpha', 0)

			if i < 3 and getDataFromSave('TH2L', 'curOrder') ~= '' then
				doTweenAlpha(btags[i]..'a', btags[i], .5, 1, 'expoOut')
			else
				doTweenAlpha(btags[i]..'a', btags[i], 1, 1, 'expoOut')
			end

			
			doTweenY(btags[i]..'y', btags[i], getProperty(btags[i]..'.y')-20, 1, 'expoOut')
		end


		-- cursor
		makeLuaSprite('end_cursor', 'game_interface/cursor_p', 0, 0); addLuaSprite('end_cursor', true)
	    setObjectCamera('end_cursor', 'other'); scaleObject('end_cursor', 0, 0)
	    setProperty('end_cursor.antialiasing', true)

	    startTween('send_cursor', 'end_cursor.scale', {x = gs, y = gs}, 1, {ease = 'expoOut'})

	    if getDataFromSave('TH2L', 'mobile') then
			setProperty('end_cursor.visible', false)
		end
	    
	end


	if tag == 'THEBIGRANKt' then
		callMethod('THEBIGRANK.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
	end
end



function onTweenCompleted(tag)
	if tag == 'camOtherZ2' then
		doTweenZoom('camOtherZ', 'camOther', 1, 1, 'expoOut')
	end

	if tag == 'THEBIGRANK' then
		playSound('ui/keys', getDataFromSave('TH2L', 'sound'), 'keys')
		playSound('ui/coins', getDataFromSave('TH2L', 'sound'), 'coins')
		playSound('ui/results/rank', getDataFromSave('TH2L', 'sound'), 'rank')

		if getVar('rank') > 5 then
			playSound('crowd2', getDataFromSave('TH2L', 'sound'), 'crowd')
		end

		doTweenColor('end_color', 'end_color', rankcolors[getVar('rank')], 2, 'expoOut')
		setProperty('camOther.zoom', 1.15)
		doTweenZoom('camOtherZ', 'camOther', 1, .7, 'elasticOut')

		setProperty('end_flash.alpha', 1)
		doTweenAlpha('end_flash', 'end_flash', 0, 3, 'expoOut')

		callMethod('THEBIGRANK.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})

		makeSprite('THEBIGRANKw', 'rank'..getVar('rank'), getProperty('THEBIGRANK.x'), 0); screenCenter('THEBIGRANKw', 'y'); setBlendMode('THEBIGRANKw', 'add')
		callMethod('THEBIGRANKw.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0}); setProperty('THEBIGRANKw.y', getProperty('THEBIGRANKw.y')+50)

		if getVar('rank') == 8 or getVar('rank') == 7 then
			makeSprite('spk1', 'sparkle', 140, 310)
			makeSprite('spk2', 'sparkle', 360, 470)

			shakey = getProperty('THEBIGRANK.y')
			shakerank = true
		end

		startTween('THEBIGRANKws', 'THEBIGRANKw.scale', {x = gs*1.5, y = gs*1.5}, 1, {ease = 'circOut'})
		doTweenAlpha('THEBIGRANKwa', 'THEBIGRANKw', 0, 2, 'circOut')
		doTweenX('THEBIGRANKwx', 'THEBIGRANKw', getProperty('THEBIGRANK.x')-13, 1)

		makeAnimatedLuaSprite('baseanim', 'game_interface/press', 280, 360); addLuaSprite('baseanim', true)
    	addAnimationByPrefix('baseanim', '_', 'press idle', 18, false)
    	scaleObject('baseanim', 5, 5, false); setBlendMode('baseanim', 'add')
    	setProperty('baseanim.antialiasing', true); setObjectCamera('baseanim', 'other')


		runTimer('menuCreate', .5)

		loadRewards(ending)
	end
end





function makeMiniRank()

	local miniRanking = 0




	miniranks = miniranks + 1

	if miniranktype[miniranks] == 's' then
		if rsaves[(miniranks*3)-2] > 80 then -- si su precision es mayor a 80%
			miniRanking = miniRanking + 1
		end

		if rsaves[(miniranks*3)] == 0 then -- si no falló
			miniRanking = miniRanking + 1
		end



	elseif miniranktype[miniranks] == 'f' then
		if rsaves[(miniranks*3)-2] > 15 then -- si hizo mas de 15 parrys/cancels
			miniRanking = miniRanking + 1
		end

		if rsaves[(miniranks*3)] == 0 then -- si no recibio daño
			miniRanking = miniRanking + 1
		end


	elseif miniranktype[miniranks] == 'p' then

		if loadedSongPath ~= 'arena' then

			if rsaves[(miniranks*3)-2] > 200 then -- si tiene mas de 200 RankPoints
				miniRanking = miniRanking + 1
			end

			if rsaves[(miniranks*3)] ~= 0 then -- si uso un item
				miniRanking = miniRanking - 1
			end
		else

			if rsaves[(miniranks*3)-2] < 7 then -- si su ronda es menor a 7
				miniRanking = miniRanking - 1
			end

			if rsaves[(miniranks*3)] >= 7 then -- si esquivo a mas de 7 enemigos
				miniRanking = miniRanking + 1
			end
		end


		if rsaves[(miniranks*3)-1] >= 5 then -- si hizo mas de 5 switchblocks
			miniRanking = miniRanking + 1
		end

		
	end



	if miniRanking <= 0 then
		miniRanking = 0
		makeSprite('minirank'..miniranks, 'minirank0', 710, 306+((miniranks-1)*81))
	else
		makeSprite('minirank'..miniranks, 'minirank'..miniRanking..'_'..miniranktype[miniranks], 710, 306+((miniranks-1)*81))
	end
		

	makeSprite('minirankfx'..miniranks, 'minirankfx', 640, 302+((miniranks-1)*81))
	doTweenAlpha('minirankfx'..miniranks, 'minirankfx'..miniranks, 0, 1, 'expoOut')

	makeSprite('minirankw'..miniranks, 'minirank2_'..miniranktype[miniranks], 710, 306+((miniranks-1)*81))
	callMethod('minirankw'..miniranks..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})

	startTween('sminirankw'..miniranks, 'minirankw'..miniranks..'.scale', {x = gs*1.5, y = gs*1.5}, 2, 'expoOut')
	doTweenAlpha('minirankw'..miniranks, 'minirankw'..miniranks, 0, 2, 'expoOut')

	makeSprite('mspk1'..miniranks, 'sparkle', 685, 285+((miniranks-1)*81)); scaleObject('mspk1'..miniranks, gs*.4, gs*.4, false)
	makeSprite('mspk2'..miniranks, 'sparkle', 860, 285+((miniranks-1)*81)); scaleObject('mspk2'..miniranks, gs*.4, gs*.4, false)
	makeSprite('mspk3'..miniranks, 'sparkle', 685, 320+((miniranks-1)*81)); scaleObject('mspk3'..miniranks, gs*.4, gs*.4, false)
	makeSprite('mspk4'..miniranks, 'sparkle', 860, 320+((miniranks-1)*81)); scaleObject('mspk4'..miniranks, gs*.4, gs*.4, false)


	-- anims

	doTweenY('y_mspk1'..miniranks, 'mspk1'..miniranks, getProperty('mspk1'..miniranks..'.y')-15, 1, 'expoOut')
	doTweenX('x_mspk1'..miniranks, 'mspk1'..miniranks, getProperty('mspk1'..miniranks..'.x')-15, 1, 'expoOut')

	doTweenY('y_mspk2'..miniranks, 'mspk2'..miniranks, getProperty('mspk2'..miniranks..'.y')-15, 1, 'expoOut')
	doTweenX('x_mspk2'..miniranks, 'mspk2'..miniranks, getProperty('mspk2'..miniranks..'.x')+15, 1, 'expoOut')

	doTweenY('y_mspk3'..miniranks, 'mspk3'..miniranks, getProperty('mspk3'..miniranks..'.y')+15, 1, 'expoOut')
	doTweenX('x_mspk3'..miniranks, 'mspk3'..miniranks, getProperty('mspk3'..miniranks..'.x')-15, 1, 'expoOut')

	doTweenY('y_mspk4'..miniranks, 'mspk4'..miniranks, getProperty('mspk4'..miniranks..'.y')+15, 1, 'expoOut')
	doTweenX('x_mspk4'..miniranks, 'mspk4'..miniranks, getProperty('mspk4'..miniranks..'.x')+15, 1, 'expoOut')


	for i = 1, 4 do
		doTweenAngle('an_mspk'..i..miniranks, 'mspk'..i..miniranks, getRandomFloat(-70,70), 1, 'expoOut')
		doTweenAlpha('a_mspk'..i..miniranks, 'mspk'..i..miniranks, 0, 1, 'linear')
		startTween('s_mspk'..i..miniranks, 'mspk'..i..miniranks..'.scale', {x = 0, y = 0}, 1, 'expoIn')
	end

	-- sfx

	playSound('ui/results/minirank'..miniRanking, .8 * getDataFromSave('TH2L', 'sound'), 'minirank'..miniRanking)

	playSound('rankup', .6 * getDataFromSave('TH2L', 'sound'), 'rankup')
	setSoundPitch('rankup', getRandomFloat(.9,1.1))
end






---------------

function makeSprite(tag, dir, x, y)
    makeLuaSprite(tag, 'game_interface/results/'..dir, x, y);
    setObjectCamera(tag, 'other'); scaleObject(tag, gs, gs)
    setProperty(tag..'.antialiasing', true)
    addLuaSprite(tag, true)

    txtorder = getObjectOrder(tag)
end

function makeText(tag, txt, w, x, y, s)
    makeLuaText(tag, txt, w, x, y); addLuaText(tag)
    setObjectCamera(tag, 'other')
    setTextFormat(tag, 
        {
        size = s,                 -- font size
        font = 'righteous.ttf',          -- font file
        borderQuality = 20,       -- border quality (only setTextFormat)
        }, w, x, y)
    setTextBorder(tag, 0)
    setProperty(tag..'.antialiasing', true)

    setObjectOrder(tag, txtorder + 1)
    txtorder = getObjectOrder(tag)
end

function onUpdatePost()


	if luaSpriteExists('end_cursor') then
		doTweenAngle('end_cursor', 'end_cursor', (getMouseX('other') - getProperty('end_cursor.x')) * 1.4, 0.5, 'expoOut')
    	setProperty('end_cursor.x', getMouseX('other')); setProperty('end_cursor.y', getMouseY('other'))

    	if mouseOverlaps('THEBIGRANK') and mouseClicked() then
    		callMethod('THEBIGRANK.setColorTransform', {1, 1, 1, 1, 20, 20, 20, 0})
    		runTimer('THEBIGRANKt', .1)

    		setProperty('THEBIGRANK.angle', getRandomFloat(-.5,.5))
    		doTweenAngle('THEBIGRANKang', 'THEBIGRANK', 0, .5, 'elasticOut')


    		scaleObject('THEBIGRANK', gs*.99, gs*.99, false)
    		startTween('THEBIGRANKs', 'THEBIGRANK.scale', {x = gs, y = gs}, .5, {ease = 'elasticOut'})

    		playSound('ui/results/rankt'..getRandomInt(0,2), getDataFromSave('TH2L', 'sound'), 'rankt')
    		setSoundPitch('rankt', getRandomFloat(1,1.3))
    	end

    	buttn = {'cont', 'rest'}
		keyn = {'ui_left', 'ui_right'}
    	for b = 1, 2 do -- UPPER BUTTOMS
	        if getProperty('b_'..buttn[b]..'.alpha') == 1 and (mouseOverlaps('b_'..buttn[b]) or keyJustPressed(keyn[i])) then
	            if getProperty('t_'..buttn[b]..'.color') ~= 0x181821 then

	                callMethod('b_'..buttn[b]..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
	                startTween('sb_'..buttn[b], 'b_'..buttn[b]..'.scale', {x = gs+.04, y = gs+.04}, .4, {ease = 'elasticOut'})
	                setProperty('t_'..buttn[b]..'.color', 0x181821)

	                -- sfx
	                playSound('ui/scroll', .5 * getDataFromSave('TH2L', 'sound'), 'scroll')
	                setSoundPitch('scroll', getRandomFloat(.95, 1.1))
	            end

	            if mousePressed() or keyPressed('accept') then
	                startTween('sb_'..buttn[b], 'b_'..buttn[b]..'.scale', {x = gs+.02, y = gs+.02}, .4, {ease = 'expoOut'})
	            end

	            if mouseReleased() or keyReleased('accept') then
	                startTween('sb_'..buttn[b], 'b_'..buttn[b]..'.scale', {x = gs+.04, y = gs+.04}, .4, {ease = 'elasticOut'})

	                setPropertyFromClass('backend.Difficulty', 'list', {'Normal'})

	                if b == 1 then
	                	setDataFromSave('TH2L', 'curOrder', '')
	                    loadSong('main-menu')
	                elseif b == 2 then
	                	setDataFromSave('TH2L', 'curOrder', '')
	                    loadSong(loadedSongPath)
	                end
	            end
	        else
	            if getProperty('t_'..buttn[b]..'.color') ~= 0xFFFFFF then
	                callMethod('b_'..buttn[b]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
	                startTween('sb_'..buttn[b], 'b_'..buttn[b]..'.scale', {x = gs, y = gs}, .4, {ease = 'elasticOut'})
	                setProperty('t_'..buttn[b]..'.color', 0xFFFFFF)
	            end
	        end
	    end



	end













	if loadedSongName ~= 'arena' then
		setProperty('opponentVocals.volume', 0)
	end

    setProperty('vocals.volume', 0)

    if result ~= 0 then
    	if info ~= math.floor(getProperty('tween.x')) then
    		info = math.floor(getProperty('tween.x'))

    		playSound('ui/click', getDataFromSave('TH2L', 'sound'), 'click')
    		setSoundPitch('click', getRandomFloat(.8,1.2))
    	end

    	if result == 1 then
    		setTextString('result1', rnames.result1[1]..' '..info..'\n'..rnames.result1[2]..' ?\n'..rnames.result1[3]..' ?')
    	elseif result == 2 then
    		setTextString('result1', rnames.result1[1]..' '..infosave[1]..'\n'..rnames.result1[2]..' '..info..'\n'..rnames.result1[3]..' ?')
    	elseif result == 3 then
    		setTextString('result1', rnames.result1[1]..' '..infosave[1]..'\n'..rnames.result1[2]..' '..infosave[2]..'\n'..rnames.result1[3]..' '..info)

    	elseif result == 4 then
    		setTextString('result1', rnames.result1[1]..' '..infosave[1]..'\n'..rnames.result1[2]..' '..infosave[2]..'\n'..rnames.result1[3]..' '..infosave[3])
    		setTextString('result2', rnames.result2[1]..' '..info..'\n'..rnames.result2[2]..' ?\n'..rnames.result2[3]..' ?')
    	elseif result == 5 then
    		setTextString('result2', rnames.result2[1]..' '..infosave[4]..'\n'..rnames.result2[2]..' '..info..'\n'..rnames.result2[3]..' ?')
    	elseif result == 6 then
    		setTextString('result2', rnames.result2[1]..' '..infosave[4]..'\n'..rnames.result2[2]..' '..infosave[5]..'\n'..rnames.result2[3]..' '..info)

    	elseif result == 7 then
    		setTextString('result2', rnames.result2[1]..' '..infosave[4]..'\n'..rnames.result2[2]..' '..infosave[5]..'\n'..rnames.result2[3]..' '..infosave[6])
    		setTextString('result3', rnames.result3[1]..' '..info..'\n'..rnames.result3[2]..' ?\n'..rnames.result3[3]..' ?')
    	elseif result == 8 then
    		setTextString('result3', rnames.result3[1]..' '..infosave[7]..'\n'..rnames.result3[2]..' '..info..'\n'..rnames.result3[3]..' ?')
    	elseif result == 9 then
    		setTextString('result3', rnames.result3[1]..' '..infosave[7]..'\n'..rnames.result3[2]..' '..infosave[8]..'\n'..rnames.result3[3]..' '..info)
    	end
    end

    if shakerank then
    	setProperty('THEBIGRANK.angle', getRandomFloat(-.3,.3))
    	setProperty('THEBIGRANK.x', getRandomFloat(-2,2))
    	setProperty('THEBIGRANK.y', shakey+getRandomFloat(-2,2))

    	scaleObject('spk1', gs*getRandomFloat(.9,1.2),gs*getRandomFloat(.9,1.2), false)
    	scaleObject('spk2', gs*getRandomFloat(.9,1.2),gs*getRandomFloat(.9,1.2), false)
    end
end












function loadRewards(type)

	
	setDataFromSave('TH2L', 'coins', getDataFromSave('TH2L', 'coins') + getVar('coins'))


	if getVar('practiceMode') then return end

	if type == 'defeat' then -- si es una derrota
		setDataFromSave('TH2L', 'defeat', true) return
	end

	setDataFromSave('TH2L', 'defeat', false)

	if type ~= 'completed' then -- si no hay encargo

		if type ~= 'finish' then

			-- si no esta en modo practica ni esta derrotado
			setVar('cds', getVar('enemyMaxHP') - getVar('enemyHP'))
			setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') + getVar('cds'))

			-- registrar rango
			if (getDataFromSave('TH2L', '1'..string.gsub(loadedSongPath, "%-", " ")) or 0) < getVar('rank') then
	      		setDataFromSave('TH2L', '1'..string.gsub(loadedSongPath, "%-", " "), getVar('rank'))
	    	end

		    -- registrar derrota
		    if type == 'crushing' and not getDataFromSave('TH2L', '1'..string.gsub(loadedSongPath, "%-", " ")..'-crush') then
		    	setDataFromSave('TH2L', '1'..string.gsub(loadedSongPath, "%-", " ")..'-crush', true)
		     	callOnLuas('enemyKeys')
		    end

		end

	else -- si hay encargo
	
		setVar('cds', getVar('enemyMaxHP') - getVar('enemyHP'))
		setDataFromSave('TH2L', 'discs', getDataFromSave('TH2L', 'discs') + getVar('cds'))

		setDataFromSave('TH2L', 'keys', getDataFromSave('TH2L', 'keys') + getDataFromSave('TH2L', 'orderKeys') + keybonus)

		setDataFromSave('TH2L', getDataFromSave('TH2L', 'orderType')..'Order'..getDataFromSave('TH2L', 'orderID')+1, '')
	    setDataFromSave('TH2L', 'orderID', nil)
	    setDataFromSave('TH2L', 'orderKeys', 0)
	    setDataFromSave('TH2L', 'orderType', nil)
    
    	playSound('ui/keys', getDataFromSave('TH2L', 'sound'))
	end

	flushSaveData('TH2L')
end


--

function mouseOverlaps(obj)
    if inputsel ~= 0 then
        setProperty('end_cursor.alpha', 0.5)
        return
    end

    mX = getMouseX('other')
    mY = getMouseY('other')
    x = getProperty(obj..'.x')
    y = getProperty(obj..'.y')
    width = getProperty(obj..'.width')
    height = getProperty(obj..'.height')
    return (mX > x) and (mX < x + width) and (mY > y) and (mY < y + height)
end

function getValues(array)
  local i = 0
  return function() i = i + 1; return array[i] end
end

function getSortedCSV(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')
    local t = {}

    local headers = ''
    local refs = ''
    local dialogText = ''
    local delimiter = ';' --Default delimiter

    if strContains(rawTextFile[1], 'sep=') then
        delimiter = stringTrim( stringSplit(rawTextFile[1], 'sep=')[2] )  
        table.remove(rawTextFile, 1) --remove delimiter from the table
    end

    headers = stringSplit(rawTextFile[1], delimiter)
    for i = 1, #headers do
        headers[i] = stringTrim(headers[i])
    end
    
    table.remove(rawTextFile, 1)
    
    for line in getValues(rawTextFile) do
        local curText = stringSplit(line, delimiter)
        
        refs = stringTrim(curText[1])

        for i = 1, #headers do
            if headers[i] == lang then
                dialogText = stringTrim(curText[i])
                t[refs] = dialogText
            end
        end
    end

    return t
end