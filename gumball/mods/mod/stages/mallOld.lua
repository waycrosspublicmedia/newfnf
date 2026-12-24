function onCreatePost()
	makeLuaSprite('void', 'void', -2700, -260);
	scaleObject('void',4.2,4.2)
	setProperty('void.alpha',0)
	addLuaSprite('void', false)

makeAnimatedLuaSprite('VoidNormal','stages/mall1/VoidNormal',-1940,-355);
addAnimationByPrefix('VoidNormal', 'Drowning Void Normal_gif', 'Drowning Void Normal_gif', 24, true);
scaleObject('VoidNormal',8.8,8.8);
	setProperty('void.alpha',0.2)
addLuaSprite('VoidNormal')



	makeLuaSprite('linesmaybe', 'linesmaybe', -2700, -260);
	scaleObject('linesmaybe',4.2,4.2)
	setProperty('linesmaybe.alpha',0)
	addLuaSprite('linesmaybe', false)

	---Recuerdos eskiddddd

	makeLuaSprite('1', 'stages/mall1/memories/zhillin', -1900, -300);
	scaleObject('1',4.6,4.6)
	setProperty('1.alpha',0)
	addLuaSprite('1', false)

	makeLuaSprite('2', 'stages/mall1/memories/yipppe', -1900, -300);
	scaleObject('2',4.6,4.6)
	setProperty('2.alpha',0)
	addLuaSprite('2', false)

	makeLuaSprite('3', 'stages/mall1/memories/robbing shop', -1900, -300);
	scaleObject('3',4.6,4.6)
	setProperty('3.alpha',0)
	addLuaSprite('3', false)

	makeLuaSprite('4', 'stages/mall1/memories/gogogaga', -1900, -300);
	scaleObject('4',4.6,4.6)
	setProperty('4.alpha',0)
	addLuaSprite('4', false)

	makeLuaSprite('5', 'stages/mall1/memories/balls', -1900, -300);
	scaleObject('5',4.6,4.6)
	setProperty('5.alpha',0)
	addLuaSprite('5', false)

	makeLuaSprite('6', 'stages/mall1/memories/anotherr gogogaga', -1900, -300);
	scaleObject('6',4.6,4.6)
	setProperty('6.alpha',0)
	addLuaSprite('6', false)

	makeLuaSprite('7', 'stages/mall1/memories/actual gogogaga', -1900, -300);
	scaleObject('7',4.6,4.6)
	setProperty('7.alpha',0)
	addLuaSprite('7', false)

	--- IDK
	makeLuaSprite('thing1', 'thing1', 1350, -160);
	scaleObject('thing1',3,3)
    setScrollFactor("thing1", 1.2, 0.2)
	setProperty('thing1.alpha',0)
	addLuaSprite('thing1', false)

	makeLuaSprite('thing2', 'thing2', -1600, -60);
	scaleObject('thing2',2,2)
    setScrollFactor("thing2", 1.4, 0.4)
	setProperty('thing2.alpha',0)
	addLuaSprite('thing2', false)
	

	
	makeLuaSprite('bg', 'stages/mall1/bg', -1500, 10);
	scaleObject('bg',2.5,2.5)
	setProperty('bg.alpha',1)
	addLuaSprite('bg', false)

	makeLuaSprite('fuent', 'stages/mall1/fuent', -1500, 10);
	scaleObject('fuent',2.5,2.5)
	setProperty('fuent.alpha',1)
	addLuaSprite('fuent', false)

	makeLuaSprite('idk', 'stages/mall1/0', -1500, -260);
	scaleObject('idk',4.45,4.45)
	setBlendMode('idk','subtract')
	setProperty('idk.alpha',0)
	addLuaSprite('idk', true)

	makeLuaSprite('add1', 'stages/mall1/add', -1100, -260);
	scaleObject('add1',6.64,6.64)
	setProperty('add1.alpha',0)
	setBlendMode('add1','subtract')
	addLuaSprite('add1', true)

	makeLuaSprite('0', 'stages/mall1/0', -1500, -260);
	scaleObject('0',4.45,4.45)
	setBlendMode('0','add')
	setProperty('0.alpha',0.14)
	addLuaSprite('0', true)

	
	makeLuaSprite('add', 'stages/mall1/add', -1100, -260);
	scaleObject('add',6.64,6.64)
	setProperty('add.alpha',0.18)
	setBlendMode('add','add')
	addLuaSprite('add', true)
end

function goodNoteHit(index, noteDir, noteType, isSustainNote)
		setProperty("boyfriend.specialAnim", true)
end