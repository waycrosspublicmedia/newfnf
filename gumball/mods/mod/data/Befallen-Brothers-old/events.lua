local bg = {'bg','fuent','idk','add1','add','0'}
local Rotate = false
local normal = false
local E = 0
local E2 = 0
local Speed = 30
sped = 1
ag = -5
function onCreatePost()
		makeLuaText('SongTitle', 'Befallen Brothers', 1280, 0, 230)
		setTextFont('SongTitle', 'gumball.ttf')
		setTextSize('SongTitle', 100)
		setTextAlignment('SongTitle', 'center')
		setObjectCamera('SongTitle', 'other')
		addLuaText('SongTitle')
		setProperty('SongTitle.alpha', 0)

		makeLuaText('Composer', 'a song made by EzzyTheCat', 1280, 0, 360)
		setTextFont('Composer', 'gumball.ttf')
		setTextSize('Composer', 45)
		setTextAlignment('Composer', 'center')
		setObjectCamera('Composer', 'other')
		setProperty('Composer.alpha',0)
		addLuaText('Composer')

		makeLuaSprite('midLine', nil, screenWidth / 2 - 495, 330)
		makeGraphic('midLine', 980, 5, 'FFFFFF')
		setObjectCamera('midLine', 'other')
		setProperty('midLine.alpha', 0)
		addLuaSprite('midLine', true)

	makeLuaSprite('fade1','',-0, -0);
	makeGraphic('fade1',1920,1080,'000000');
    setObjectCamera('fade1', 'hud')
	scaleObject('fade1',1,1);
	setProperty('fade1.alpha',1)
	addLuaSprite('fade1', false);

	makeLuaSprite('fade','',-0, -0);
	makeGraphic('fade',1920,1080,'000000');
    setObjectCamera('fade', 'other')
	scaleObject('fade',1,1);
	setProperty('fade.alpha',0)
	addLuaSprite('fade', false);

	
	setProperty('camZoomingMult',0)
    setProperty("skipArrowStartTween", true)
	setProperty('grpHoldSplashes.visible',false)
setProperty('iconP2.alpha', 0)
setProperty('timeTxt.visible', false)
setProperty('timeBar.visible', false)
setProperty('healthBar.alpha', 0)
setProperty('timeBarBG.visible', false)
setProperty('scoreTxt.alpha', 0)
	setProperty('gf.alpha',0)

            noteTweenX('note movement4', 4, 412, 0.001, 'linear')
            noteTweenX('note movement5', 5, 524, 0.001, 'linear')
            noteTweenX('note movement6', 6, 636, 0.001, 'linear')
            noteTweenX('note movement7', 7, 748, 0.001, 'linear')

end
function onSongStart()
	triggerEvent('Camera Follow Pos',800,400)
	setProperty('cameraSpeed',1000)
        doTweenAlpha('fadein', 'fade1', 0, 1.5, 'linear')
		for i =0,3 do
				setPropertyFromGroup('strumLineNotes',i,'y',1180)
		end
end

function onUpdatePost(elapsed)
setProperty('iconP1.x', 1000)
setProperty('iconP2.x', 100)

    setProperty('scoreTxt.y', downscroll and 40 or 660)
end

function onStepHit()
	if curStep == 1 then
    spin = true
		setProperty('cameraSpeed',1)
	elseif curStep == 128 then
setProperty('timeTxt.visible', true)
setProperty('timeBar.visible', true)
setProperty('healthBar.alpha', 1)
setProperty('timeBarBG.visible', true)
setProperty('scoreTxt.alpha', 1)
		setProperty('SongTitle.alpha', 1)
		setProperty('midLine.alpha', 1)
		setProperty('Composer.alpha',1)
		doTweenAlpha('iconP2','iconP2',1,0.4,'linear')
		doTweenX('camerfdfsdsfsdfsX','camFollow')
		doTweenY('camerfdfsdsfsdfs','camFollow')
		triggerEvent('Camera Follow Pos')
for i = 0,7 do
noteTweenAlpha("noteEnable"..i, i, 1, 0.1, "Linear")
end
end
	if curStep == 144 then
		doTweenAlpha('Composer','Composer',0,0.6,'linear')
		doTweenAlpha('midLine','midLine',0,0.6,'linear')
		doTweenAlpha('SongTitle','SongTitle',0,0.6,'linear')
	end
if curStep >= 128 and curStep <= 382 or curStep >= 388 and curStep <= 510 or curStep >= 516 and curStep <= 620 or curStep >= 638 and curStep <= 894 or curStep >= 1280 and curStep <= 1526 or curStep >= 1536 and curStep <= 1653 or curStep >= 1663 and curStep <= 1791 then 

	if curStep % 16 == 0 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
        
end

	if curStep % 16 == 5 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
end
if curStep % 16 == 7 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
end
if curStep % 16 == 11 then
	triggerEvent('Add Camera Zoom',0.050,0.060)

end
if curStep % 16 == 13 then
	triggerEvent('Add Camera Zoom',0.050,0.060)

end
end
	if curStep == 384 then
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', false)
			end
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',0)
		end
	end

	if curStep == 388 then
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', true)
			end
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
		end
	end
	if curStep == 388 or curStep == 516 or curStep == 638 then
spin = true
elseif curStep == 382 or curStep == 510 or curStep == 620 or curStep == 894  then
spin = false
elseif curStep == 624 then
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', false)
			end
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',0)
		end
	end
if curStep == 640 then
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', true)
			end
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
		end
	end
if curStep == 896 then


setProperty('timeTxt.visible', false)
setProperty('timeBar.visible', false)
setProperty('healthBar.alpha', 0)
setProperty('timeBarBG.visible', false)
setProperty('scoreTxt.alpha', 0)
	setProperty('void.alpha',1)
	setProperty('linesmaybe.alpha',1)
	setProperty('thing2.alpha',1)
	setProperty('thing1.alpha',1)
	setProperty('iconP1.alpha',0)
	setProperty('iconP2.alpha',0)
        doTweenAlpha('fadein1', 'fade1', 0, 0.2, 'linear')
    setProperty('bg.visible', false)
    setProperty('fuent.visible', false)
setProperty('dad.colorTransform.greenOffset', 255)
setProperty('dad.colorTransform.redOffset', 255)
setProperty('dad.colorTransform.blueOffset', 255)

setProperty('boyfriend.colorTransform.greenOffset',255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)

	setProperty('0.alpha',0)
	setProperty('add.alpha',0)
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',0)
		end

end

if curStep == 1024 then
	setProperty('1.alpha',1)
	doTweenAlpha('1','1',0,0.75,'linear')
end
if curStep == 1040 then
	setProperty('2.alpha',1)
	doTweenAlpha('2','2',0,0.75,'linear')
end
if curStep == 1056 then
	setProperty('3.alpha',1)
	doTweenAlpha('3','3',0,0.75,'linear')
end
if curStep == 1072 then
	setProperty('4.alpha',1)
	doTweenAlpha('4','4',0,0.75,'linear')
end
if curStep == 1088 then
	setProperty('1.alpha',1)
	doTweenAlpha('1','1',0,0.75,'linear')
end
if curStep == 1104 then
	setProperty('5.alpha',1)
	doTweenAlpha('5','5',0,0.75,'linear')
end
if curStep == 1120 then
	setProperty('4.alpha',1)
	doTweenAlpha('4','4',0,0.75,'linear')
end
if curStep == 1136 then
	setProperty('2.alpha',1)
	doTweenAlpha('2','2',0,0.75,'linear')
end


if curStep == 1152 then
	setProperty('3.alpha',1)
	doTweenAlpha('3','3',0,0.75,'linear')
end
if curStep == 1168 then
	setProperty('1.alpha',1)
	doTweenAlpha('1','1',0,0.75,'linear')
end
if curStep == 1184 then
	setProperty('4.alpha',1)
	doTweenAlpha('4','4',0,0.75,'linear')
end
if curStep == 1200 then
	setProperty('2.alpha',1)
	doTweenAlpha('2','2',0,0.75,'linear')
end
if curStep == 1216 then
	setProperty('5.alpha',1)
	doTweenAlpha('5','5',0,0.75,'linear')
end
if curStep == 1232 then
	setProperty('6.alpha',1)
	doTweenAlpha('6','6',0,0.75,'linear')
end
if curStep == 1248 then
	setProperty('7.alpha',1)
	doTweenAlpha('7','7',0,0.75,'linear')
elseif curStep == 1280 then
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)

setProperty('boyfriend.colorTransform.greenOffset',0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)

    setProperty('darwinlose.x',50)
    setProperty('darwin.x',50)
	setProperty('gf.alpha',1)
        setProperty('boyfriend.y', defaultBoyfriendY + 100)
	
setProperty('iconP1.visible', true)
setProperty('timeTxt.visible', true)
setProperty('timeBar.visible', true)
setProperty('healthBar.alpha', 1)
setProperty('timeBarBG.visible', true)
setProperty('scoreTxt.alpha', 1)
	setProperty('dad.y',1230)
	setProperty('dad.x',-380)
		setProperty('thing1.visible',false)
		setProperty('linesmaybe.visible',false)
		setProperty('thing2.visible',false)
		setProperty('void.visible',false)
		setProperty('fuent.visible',true)
		setProperty('bg.visible',true)
		setProperty('cameraSpeed',1000)
	setProperty('Fondo.alpha',1)
	triggerEvent('Camera Follow Pos',570,800)
	setProperty('bg.alpha',1)
	setProperty('iconP1.alpha',1)
	setProperty('iconP2.alpha',1)
	setProperty('fuent.alpha',1)
	setProperty('idk.alpha',0.34)
	setProperty('add1.alpha',0.18)
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
		end

end 
if curStep == 1402 then
	setProperty('camGame.alpha',0)
elseif curStep == 1408 then
	setProperty('camGame.alpha',1)
elseif curStep == 1528 then
	setProperty('camGame.alpha',0)
elseif curStep == 1536 then
	setProperty('camGame.alpha',1)
elseif curStep == 1654 then
	setProperty('camGame.alpha',0)
elseif curStep == 1792 then
	setProperty('camGame.alpha',1)
elseif curStep == 1808 then
	setProperty('camGame.alpha',0)
	setProperty('camHUD.alpha',0)
end
end


function onBeatHit()
if curBeat %4 == 0 then
if spin then

doTweenX('n', 'camGame', 0, 0.5, 'backOut')
doTweenAngle('n3', 'camGame', 0, 0.5, 'backOut')

doTweenX('n4', 'camHUD', 0, 0.5, 'backOut')
doTweenAngle('n6', 'camHUD', 0, 0.5, 'backOut')
if N then
setProperty('camGame.x', 30)
setProperty('camHUD.x', 30)
setProperty('camGame.angle', 3)
setProperty('camHUD.angle', 3)
N = false
else
setProperty('camGame.x', -30)
setProperty('camHUD.x', -30)
setProperty('camGame.angle', -3)
setProperty('camHUD.angle', -3)
N = true
end
end
end
end 