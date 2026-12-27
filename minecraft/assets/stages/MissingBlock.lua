function onCreate()
	makeLuaSprite('MissBlock', 'stage/MissingBlock', 0, 0);
	setProperty('MissBlock.antialiasing', false); 
	scaleObject('MissBlock', 1, 1);
	setScrollFactor('MissBlock', 1, 1);
	addLuaSprite('MissBlock', false)
end