function onCreate()
    makeLuaSprite('startDark', '', 0, 0)
	makeGraphic('startDark', 1280,  720, '000000')
	setObjectCamera('startDark', 'other');
	setProperty('startDark.alpha', 1)
	addLuaSprite('startDark')

	makeLuaSprite('white', 'white', -2890,-850);
	scaleObject('white', 200, 200);
	setProperty('white.visible', true)
	addLuaSprite('white', true)
end

function onSongStart()
    doTweenAlpha('appeargametween', 'startDark', 0, 12)
end

function onUpdate(elapsed)
if curStep >= 69 then
  setProperty('white.visible', false)
end
end