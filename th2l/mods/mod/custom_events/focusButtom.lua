function onCreatePost()
	makeLuaSprite('focus_thing', 'focus', 0, 0)
	setObjectCamera('focus_thing', 'hud')
	addLuaSprite('focus_thing', true)
	setProperty('focus_thing.alpha', 0)
	setBlendMode('focus_thing', 'add')
	setProperty('focus_thing.scale.x', 5)
	setProperty('focus_thing.scale.y', 5)

	makeLuaSprite('focus_screen', 'focus2', 0, 0)
	setObjectCamera('focus_screen', 'hud')
	addLuaSprite('focus_screen', true)
	setProperty('focus_screen.alpha', 0)
	setProperty('focus_screen.scale.x', 7)
	setProperty('focus_screen.scale.y', 7)
end

function onEvent(n, v1, v2)

	if v1 ~= 'hide' then
		cancelTween('ftae')
		cancelTween('fsae')
		cancelTween('ftscaleend')

		objectName = v1
		setProperty('focus_screen.x', getProperty(objectName..'.x') - 150)
		setProperty('focus_screen.y', getProperty(objectName..'.y') - 150)
		doTweenAlpha('fsa', 'focus_screen', 0.6, 2, 'circOut')

		setProperty('focus_thing.scale.x', getProperty(objectName..'.scale.x') + 2)
		setProperty('focus_thing.scale.y', getProperty(objectName..'.scale.y') + 2)
		setProperty('focus_thing.x', getProperty(objectName..'.x') - (25 * getProperty(objectName..'.scale.x')))
		setProperty('focus_thing.y', getProperty(objectName..'.y') - (25 * getProperty(objectName..'.scale.y')))
		doTweenAlpha('fta', 'focus_thing', 1, 1, 'circOut')
		startTween('ftscale', 'focus_thing.scale', {x = getProperty(objectName..'.scale.x'), y = getProperty(objectName..'.scale.y')}, 1, {ease = 'circOut'})
	end

	if v1 == 'hide' then
		cancelTween('fsa')
		cancelTween('fta')
		cancelTween('ftscale')
		cancelTween('focust1')
		cancelTween('focust1y')
		cancelTween('focust2')
		cancelTween('focust2y')
		doTweenAlpha('ftae', 'focus_thing', 0, 1, 'circOut')
		doTweenAlpha('fsae', 'focus_screen', 0, 1, 'circOut')
		startTween('ftscaleend', 'focus_thing.scale', {x = 5, y = 5}, 2, {ease = 'circOut'})
	end
end



function onTweenCompleted(tag)
	if tag == 'fta' then
		doTweenX('focust1','focus_thing.scale', getProperty(objectName..'.scale.x') + 0.2, 0.3, 'backOut')
		doTweenY('focust1y','focus_thing.scale', getProperty(objectName..'.scale.y') + 0.2, 0.3, 'backOut')
	end

	if tag == 'focust1' then
		doTweenX('focust2','focus_thing.scale', getProperty(objectName..'.scale.x'), 0.12, 'circIn')
		doTweenY('focust2y','focus_thing.scale', getProperty(objectName..'.scale.y'), 0.12, 'circIn')
	end

	if tag == 'focust2' then
		doTweenX('focust1','focus_thing.scale', getProperty(objectName..'.scale.x') + 0.2, 0.3, 'backOut')
		doTweenY('focust1y','focus_thing.scale', getProperty(objectName..'.scale.y') + 0.2, 0.3, 'backOut')
	end
end