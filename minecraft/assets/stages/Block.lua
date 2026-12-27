function onCreate()
	makeLuaSprite('Block', 'stage/Block', 0, 0);
	setProperty('Block.antialiasing', false); 
	scaleObject('Block', 1, 1);
	setScrollFactor('Block', 1, 1);
	addLuaSprite('Block', false)
end