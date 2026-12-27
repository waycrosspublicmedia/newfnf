function onCreate()
	-- background shit
    makeAnimatedLuaSprite('anim', 'anim', 0, 20);
    addAnimationByPrefix('anim', 'anim', 'anim A', 11, false);
    setProperty('anim.alpha', 0);
	setObjectCamera('anim', 'hud')
    addLuaSprite('anim', true);
    scaleObject('anim', 1.9, 1.8);

	makeLuaSprite('white','white', 0, 0);
	setObjectCamera('white', 'hud')
	addLuaSprite('white', true);
	setProperty('white.alpha', 0);

	makeLuaSprite('black','black', 0, 0);
	setObjectCamera('black', 'hud')
	addLuaSprite('black', true);
	setProperty('black.alpha', 0);

makeAnimatedLuaSprite('bg', 'bg',-500,-340)
addAnimationByPrefix('bg', 'bg', 'bg a',17, true)
scaleObject('bg', 2.7, 2.7);
addLuaSprite('bg',false)
	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end