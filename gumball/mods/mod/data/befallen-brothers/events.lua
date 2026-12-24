local bg = {'bg','fuent','light','0','vignete','add','add1','A'}
local Rotate = false
local normal = false
local E = 0
local E2 = 0
local Speed = 30
sped = 1
ag = -5
function onCreatePost()
	--Credits Song 
		makeLuaText('Thakx', 'Thanks for everything', 1280, 0, 230)
		setTextFont('Thakx', 'gumball.ttf')
		setTextSize('Thakx', 100)
		setTextAlignment('Thakx', 'center')
		setObjectCamera('Thakx', 'other')
		addLuaText('Thakx')
		setProperty('Thakx.alpha', 0)

		makeLuaText('you', 'See you', 1280, 0, 530)
		setTextFont('you', 'gumball.ttf')
		setTextSize('you', 100)
		setTextAlignment('you', 'center')
		setObjectCamera('you', 'other')
		addLuaText('you')
		setProperty('you.alpha', 0)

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


		--HUD
	makeLuaSprite('fade1','',-0, -0);
	makeGraphic('fade1',1920,1080,'000000');
    setObjectCamera('fade1', 'hud')
	scaleObject('fade1',1,1);
	setProperty('fade1.alpha',0)
	addLuaSprite('fade1', false);

	makeLuaSprite('fade','',-0, -0);
	makeGraphic('fade',1920,1080,'000000');
    setObjectCamera('fade', 'other')
	scaleObject('fade',1,1);
	addLuaSprite('fade', false);

	makeLuaSprite('vig','vig',0, 0);
    setObjectCamera('vig', 'other')
	setBlendMode('vig','subtract')
	scaleObject('vig',1,1);
	addLuaSprite('vig', false);

setProperty('iconP1.alpha', 0)
setProperty('iconP2.alpha', 0)

setProperty('timeTxt.visible', false)
setProperty('timeBar.visible', false)
setProperty('healthBar.alpha', 0)
setProperty('timeBarBG.visible', false)
setProperty('scoreTxt.alpha', 0)
	setProperty('gf.alpha',0)

	setProperty('Left.alpha',0)
	setProperty('Down.alpha',0)
	setProperty('Up.alpha',0)
	setProperty('Right.alpha',0)

	setProperty('camZoomingMult',0)
	setProperty('cameraSpeed',1000)
	
				noteTweenAlpha('not0',0 ,0, 0.1)
				noteTweenAlpha('not1',1 ,0, 0.1)
				noteTweenAlpha('not2',2 ,0, 0.1)
				noteTweenAlpha('not3',3 ,0, 0.1)

			if downscroll then
				noteTweenAlpha('not4',4 ,0, 0.1)
				noteTweenAlpha('not5',5 ,0,0.1)
				noteTweenAlpha('not6',6 ,0, 0.1)
				noteTweenAlpha('not7',7 ,0, 0.1)
        noteTweenY('NotesY4', 4,750,0.001,'sineInOut')
        noteTweenY('NotesY5', 5,750,0.001,'sineInOut')
        noteTweenY('NotesY6', 6,750,0.001,'sineInOut')
        noteTweenY('NotesY7', 7,750,0.001,'sineInOut')
end	
			if not downscroll then
				noteTweenAlpha('not4',4 ,0, 0.1)
				noteTweenAlpha('not5',5 ,0,0.1)
				noteTweenAlpha('not6',6 ,0, 0.1)
				noteTweenAlpha('not7',7 ,0, 0.1)
        noteTweenY('NotesY4', 4,-150,0.001,'sineInOut')
        noteTweenY('NotesY5', 5,-150,0.001,'sineInOut')
        noteTweenY('NotesY6', 6,-150,0.001,'sineInOut')
        noteTweenY('NotesY7', 7,-150,0.001,'sineInOut')
			end	

end

function onSongStart()
setProperty('Opo-G.alpha', 0)
setProperty('Opo-R.alpha', 0)
setProperty('Opo-line.alpha', 0)
setProperty('HudBf.alpha', 0)
setProperty('HudBf1.alpha', 0)
setProperty('BF.alpha', 0)
setProperty('healthText.alpha', 0)

	triggerEvent('Camera Follow Pos',800,1200)
        doTweenAlpha('fadein', 'fade', 0, 1.5, 'linear')
        doTweenAlpha('vig', 'vig', 0.5, 11.5, 'linear')
            noteTweenX('note movement4', 4, 412, 0.001, 'linear')
            noteTweenX('note movement5', 5, 524, 0.001, 'linear')
            noteTweenX('note movement6', 6, 636, 0.001, 'linear')
            noteTweenX('note movement7', 7, 748, 0.001, 'linear')
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', false)
			end
end

function onUpdatePost(elapsed)
setProperty('iconP1.x', 1000)
setProperty('iconP2.x', 100)

    setProperty('scoreTxt.y', downscroll and 40 or 660)
end

function onStepHit()
	if curStep == 1 then
		setProperty('cameraSpeed',1)
		doTweenY('camerfdfsdsfsdfs','camFollow',1250,6.5,'sineInOut')
		doTweenX('camerfdfsdsfsdfsX','camFollow',280,6.5,'sineInOut')
	end
	if curStep == 64 then
    setProperty('GreyscaleEffect.x',0)
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 0.9)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")
		setProperty('mall.alpha',0)
	setProperty('boyfriend.y',1050)
	setProperty('dad.y',1290)
	setProperty('dad.x',-180)
		for i =0,3 do
				setPropertyFromGroup('strumLineNotes',i,'y',1180)
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
		end
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', true)
	end
end
	if curStep == 120 then
		doTweenAlpha('iconP1','iconP1',1,0.4,'linear')
for i = 4,7 do
        noteTweenY('NotesY'..i, i,defaultPlayerStrumY0 - 0,0.9,'sineInOut')
noteTweenAlpha("noteEnable"..i, i, 1, 0.7, "Linear")
end
end
	if curStep == 124 then
		doTweenY('camerfdfsdsfsdfs','camFollow',1430,2,'elasticInOut')
		doTweenX('camerfdfsdsfsdfsX','camFollow',1200,4.5,'sineInOut')
	elseif curStep == 230 then
		doTweenX('camerfdfsdsfsdfsX','camFollow',80,1.1,'sineInOut')
		doTweenY('camerfdfsdsfsdfs','camFollow',1320,1.5,'elasticInOut')
	elseif curStep == 254 then
        doTweenAlpha('vig', 'vig', 0, 0.5, 'linear')
		doTweenX('camerfdfsdsfsdfsX','camFollow')
		doTweenY('camerfdfsdsfsdfs','camFollow')
		triggerEvent('Camera Follow Pos')
	elseif curStep == 288 then
		doTweenAlpha('iconP2','iconP2',1,0.4,'linear')
        noteTweenX('NotesX4', 4,defaultPlayerStrumX0 - 0,0.5,'backInOut')
        noteTweenX('NotesX5', 5,defaultPlayerStrumX1 - 0,0.5,'backInOut')
        noteTweenX('NotesX6', 6,defaultPlayerStrumX2 - 0,0.5,'backInOut')
        noteTweenX('NotesX7', 7,defaultPlayerStrumX3 - 0,0.5,'backInOut')
for i = 0,7 do
noteTweenAlpha("noteEnable"..i, i, 1, 0.1, "Linear")
end
end
	if curStep == 396 then
		startVideo('jijijja',false)
		setObjectCamera('videoCutscene','camHUD')	
		setObjectOrder('videoCutscene',getObjectOrder('noteGroup')-1)
                setProperty('inCutscene', false)
	end
	if curStep == 410 then
if isDownscroll then
		doTweenY('iconP1','iconP1',-1000,0.8,'backInOut')
		doTweenY('iconP2','iconP2',-10000,-0.8,'backInOut')
elseif not isDownscroll then
		doTweenY('iconP1','iconP1',-1000,0.8,'backInOut')
		doTweenY('iconP2','iconP2',-10000,-0.8,'backInOut')
	end
end
	if curStep == 416 then
                setProperty('inCutscene', false)

		setProperty('SongTitle.alpha', 1)
		setProperty('midLine.alpha', 1)
		setProperty('Composer.alpha',1)
setProperty('Opo-G.alpha', 1)
setProperty('Opo-R.alpha', 1)
setProperty('Opo-line.alpha', 1)
setProperty('HudBf.alpha', 1)
setProperty('HudBf1.alpha', 1)
setProperty('BF.alpha', 1)
setProperty('healthText.alpha', 1)
		
setProperty('scoreTxt.alpha', 1)
	end
	if curStep == 464 then
		doTweenAlpha('Composer','Composer',0,0.6,'linear')
		doTweenAlpha('midLine','midLine',0,0.6,'linear')
		doTweenAlpha('SongTitle','SongTitle',0,0.6,'linear')
	end

	if curStep == 924 then
        doTweenAlpha('fadein1', 'fade1', 1, 0.2, 'linear')
for i = 0,3 do
noteTweenAlpha("noteEnable"..i, i, 0, 0.1, "Linear")
end
end
	if curStep == 928 then
setProperty('Opo-G.alpha', 0)
setProperty('Opo-R.alpha', 0)
setProperty('Opo-line.alpha', 0)
setProperty('HudBf.alpha', 0)
setProperty('HudBf1.alpha', 0)
setProperty('BF.alpha', 0)
setProperty('healthText.alpha', 0)
setProperty('scoreTxt.alpha', 0)

	setProperty('void.alpha',1)
	setProperty('linesmaybe.alpha',1)
	setProperty('thing2.alpha',1)
	setProperty('thing1.alpha',1)
        doTweenAlpha('fadein1', 'fade1', 0, 1, 'linear')
	doTweenColor('dad','dad','000000',0.01)
	doTweenColor('boyfriend','boyfriend','000000',0.01)
	
        for i = 1,#bg do
            setProperty(bg[i]..'.visible', false)
			end
	function onUpdate(elapsed)
	Move = elapsed * Speed
	E = E + Move
	E2 = E2 + Move
		setProperty('thing1.y', (math.sin(E/20)*300)+500)
		setProperty('thing1.x', (math.sin(E/20)*0)+800)
		setProperty('thing1.angle', (math.sin(E/50)*50))

		setProperty('thing2.y', (math.sin(E2/20)*300)+500)
		setProperty('thing2.x', (math.sin(E2/20)*0)-1600)
		setProperty('thing2.angle', (math.sin(E2/50)*20))

		local currentBeat = (getSongPosition()/1000)*(curBpm/80)

Rotate = true

	initLuaShader("scroll")
	setSpriteShader('linesmaybe', 'scroll');
	
	setShaderFloat('linesmaybe', 'ySpeed',2)
	setShaderFloat('linesmaybe', 'xSpeed',0)
	
	setShaderFloat("linesmaybe", "iTime", os.clock())

	
	
	if (del or 0) > 0 then
	del = del - 1
		if (del2 or 0) > 0 then
			del2 = del2 - 1
		end
	end
	end
	
end


	if curStep == 1294 then
		startVideo('gaywin',false)
		setObjectCamera('videoCutscene','camHUD')	
		setObjectOrder('videoCutscene',getObjectOrder('noteGroup')-1)
                setProperty('inCutscene', false)
	end

	if curStep == 1312 then
doTweenAngle('camGa','camGame',150,6,'sineInOut')
doTweenY('camGX','camGame',10050,6,'sineIn')
        doTweenAlpha('fadein', 'fade', 1, 1, 'linear')
	elseif curStep == 1336 then

            noteTweenX('note movement4', 4, 412, 0.001, 'linear')
            noteTweenX('note movement5', 5, 524, 0.001, 'linear')
            noteTweenX('note movement6', 6, 636, 0.001, 'linear')
            noteTweenX('note movement7', 7, 748, 0.001, 'linear')


	setProperty('light.visible',true)
	setProperty('0.visible',true)
	setProperty('vignete.alpha',0)
	setProperty('add.visible',true)
	setProperty('add1.alpha',0)
	setProperty('A.visible',true)

setObjectCamera('boyfriend','camHUD')
	setProperty('boyfriend.x',640)
	setProperty('boyfriend.y',100)
setObjectCamera('dad','camHUD')
	setProperty('dad.x',30)
	setProperty('dad.y',360)
	setProperty('bef1.alpha',1)
doTweenAngle('camGa','camGame',0,0.001,'sineInOut')
doTweenY('camGX','camGame',0,0.01,'sineInOut')
		setProperty('thing1.visible',false)
		setProperty('linesmaybe.visible',false)
		setProperty('thing2.visible',false)
		setProperty('void.visible',false)
		setProperty('cameraSpeed',1000)
	setProperty('Fondo.alpha',1)
	triggerEvent('Camera Follow Pos',570,800)
	setProperty('Paredes.alpha',1)
	setProperty('2.alpha',1)
	setProperty('1.alpha',1)
    setProperty('bg.visible', false)
	doTweenColor('dad','dad','ffffff',0.01)
	doTweenColor('boyfriend','boyfriend','ffffff',0.01)

	setProperty('HH.alpha',1)

	function onUpdate(elapsed)
		local currentBeat = (getSongPosition()/1000)*(curBpm/80)
	
Rotate = false
normal = true

		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
		end
	end
end
	if curStep == 1343 then
        doTweenAlpha('fadein', 'fade', 0, 0.0001, 'linear')
end

if curStep >= 1344 and curStep <= 1567 then 

	if curStep % 16 == 0 then
	setProperty('camGame.angle',-5)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')

	setProperty('camHUD.angle',-5)
		doTweenAngle('camHUDA','camHUD',0,0.3,'expoOut')

	setProperty('camGame.x',-35)
		doTweenX('camGame','camGame',0,0.3,'expoOut')
	triggerEvent('Add Camera Zoom',0.080,-0.030)
        
setProperty('eee.x',0.65)
doTweenX('eee','eee',0,0.3,'expoOut')
end

	if curStep % 16 == 5 then
	setProperty('camHUD.angle',5)
		doTweenAngle('camHUDA','camHUD',0,0.3,'expoOut')
	setProperty('camGame.angle',5)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')
	setProperty('camGame.x',35)
		doTweenX('camGame','camGame',0,0.3,'expoOut')
		
	setProperty('camHUD.x',35)
		doTweenX('camHUD','camHUD',0,0.3,'expoOut')
	triggerEvent('Add Camera Zoom',0.080,-0.030)
	
setProperty('eee.x',0.65)
doTweenX('eee','eee',0,0.3,'expoOut')
end
if curStep % 16 == 9 then
	setProperty('camHUD.angle',-5)
		doTweenAngle('camHUDA','camHUD',0,0.3,'expoOut')
	setProperty('camGame.angle',-5)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')
	setProperty('camGame.x',-35)
		doTweenX('camGame','camGame',0,0.3,'expoOut')
		
	setProperty('camHUD.x',-35)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')
		doTweenX('camHUD','camHUD',0,0.3,'expoOut')
	triggerEvent('Add Camera Zoom',0.080,-0.030)
setProperty('eee.x',0.65)
doTweenX('eee','eee',0,0.3,'expoOut')
end
if curStep % 16 == 13 then
	setProperty('camHUD.angle',5)
		doTweenAngle('camHUDA','camHUD',0,0.3,'expoOut')
	setProperty('camGame.angle',5)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')
	setProperty('camGame.x',35)
		doTweenX('camGame','camGame',0,0.3,'expoOut')
	setProperty('camHUD.x',35)
		doTweenX('camHUD','camHUD',0,0.3,'expoOut')
	triggerEvent('Add Camera Zoom',0.080,-0.030)

setProperty('eee.x',0.65)
doTweenX('eee','eee',0,0.3,'expoOut')
end
if curStep % 16 == 15 then
	setProperty('camHUD.angle',-5)
		doTweenAngle('camHUDA','camHUD',0,0.3,'expoOut')
	setProperty('camGame.angle',-5)
		doTweenAngle('camGameA','camGame',0,0.3,'expoOut')
	setProperty('camGame.x',-35)
		doTweenX('camGame','camGame',0,0.3,'expoOut')
	setProperty('camHUD.x',-35)
		doTweenX('camHUD','camHUD',0,0.3,'expoOut')
	triggerEvent('Add Camera Zoom',0.080,-0.030)
	
setProperty('eee.x',0.65)
doTweenX('eee','eee',0,0.3,'expoOut')
end
if curStep % 16 == 15 then

end
end
if curStep >= 1344 and curStep <= 1567 then 
	if curStep % 16 == 0 then
	
	triggerEvent('ChartN2','')

        noteTweenY('NotesY4', 4,defaultPlayerStrumY0 + 50,0.1,'elasticInOut')
        noteTweenY('NotesY5', 5,defaultPlayerStrumY1 - 50,0.1,'elasticInOut')
        noteTweenY('NotesY6', 6,defaultPlayerStrumY2 - 50,0.1,'elasticInOut')
        noteTweenY('NotesY7', 7,defaultPlayerStrumY3 + 50,0.1,'elasticInOut')

		noteTweenAngle('an4',4,360,0.2,'expoOut')
		noteTweenAngle('an5',5,360,0.2,'expoOut')
		noteTweenAngle('an6',6,360,0.2,'expoOut')
		noteTweenAngle('an7',7,360,0.2,'expoOut')
        
end

	if curStep % 16 == 5 then
	
	triggerEvent('ChartN2','')
		noteTweenAngle('an4',4,-360,0.2,'expoOut')
		noteTweenAngle('an5',5,-360,0.2,'expoOut')
		noteTweenAngle('an6',6,-360,0.2,'expoOut')
		noteTweenAngle('an7',7,-360,0.2,'expoOut')
        noteTweenY('NotesY4', 4,defaultPlayerStrumY0 + 0,0.1,'elasticInOut')
        noteTweenY('NotesY5', 5,defaultPlayerStrumY1 - 0,0.1,'elasticInOut')
        noteTweenY('NotesY6', 6,defaultPlayerStrumY2 - 0,0.1,'elasticInOut')
        noteTweenY('NotesY7', 7,defaultPlayerStrumY3 + 0,0.1,'elasticInOut')
end
if curStep % 16 == 9 then
	
	triggerEvent('ChartN2','')
        noteTweenY('NotesY4', 4,defaultPlayerStrumY0 - 50,0.1,'elasticInOut')
        noteTweenY('NotesY5', 5,defaultPlayerStrumY1 + 50,0.1,'elasticInOut')
        noteTweenY('NotesY6', 6,defaultPlayerStrumY2 + 50,0.1,'elasticInOut')
        noteTweenY('NotesY7', 7,defaultPlayerStrumY3 - 50,0.1,'elasticInOut')

		noteTweenAngle('an4',4,-360,0.2,'expoOut')
		noteTweenAngle('an5',5,-360,0.2,'expoOut')
		noteTweenAngle('an6',6,-360,0.2,'expoOut')
		noteTweenAngle('an7',7,-360,0.2,'expoOut')
end
if curStep % 16 == 13 then
	
	triggerEvent('ChartN2','')
        noteTweenY('NotesY4', 4,defaultPlayerStrumY0 - 0,0.1,'elasticInOut')
        noteTweenY('NotesY5', 5,defaultPlayerStrumY1 + 0,0.1,'elasticInOut')
        noteTweenY('NotesY6', 6,defaultPlayerStrumY2 + 0,0.1,'elasticInOut')
        noteTweenY('NotesY7', 7,defaultPlayerStrumY3 - 0,0.1,'elasticInOut')

		noteTweenAngle('an4',4,360,0.2,'expoOut')
		noteTweenAngle('an5',5,360,0.2,'expoOut')
		noteTweenAngle('an6',6,360,0.2,'expoOut')
		noteTweenAngle('an7',7,360,0.2,'expoOut')

end
if curStep % 16 == 15 then
end
if curStep % 16 == 15 then

end
end

	if curStep == 1592 then
        doTweenAlpha('fadein1', 'fade1', 1, 0.2, 'linear')
		doTweenAlpha('dad','dad',0.2,0.5,'linear')
		doTweenAlpha('boyfriend','boyfriend',0,0.5,'linear')
		doTweenAlpha('HH','HH',0,0.5,'linear')
	elseif curStep == 1600 then
	setProperty('Down.alpha',0.5)
	setProperty('Up.alpha',0.5)
	setProperty('Right.alpha',0.5)
	setProperty('Left.alpha',0.5)
    setProperty('bg.visible', true)
    setProperty('fuent.visible', true)
	setProperty('bef1.alpha',0)
	setProperty('fuent.alpha',1)
	setProperty('Fondo.alpha',0)
	setProperty('Paredes.alpha',0)
	setProperty('1.alpha',0)
	setProperty('2.alpha',0)
        doTweenAlpha('fadein1', 'fade1', 0, 0.001, 'linear')
		doTweenAlpha('dad','dad',1,0.001,'linear')
		doTweenAlpha('boyfriend','boyfriend',1,0.001,'linear')
setObjectCamera('boyfriend','camGame')
setObjectCamera('dad','camGame')
        setProperty('boyfriend.x', defaultBoyfriendX - 250)
        setProperty('boyfriend.y', defaultBoyfriendY + 200)
        setProperty('dad.x', defaultOpponentX + 80)
        setProperty('dad.y', defaultOpponentY + 450)
	setProperty('gf.alpha',1)
	elseif curStep == 1856 then
		setProperty('camGame.alpha',0)
		doTweenAlpha('cam','camHUD',0,0.5)
	elseif curStep == 1888 then
		setProperty('camGame.alpha',1)
		doTweenAlpha('cam','camHUD',1,0.5)

end


if curStep >= 1599 and curStep <= 1847 then 

	if curStep % 16 == 0 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
        
end

	if curStep % 16 == 5 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 7 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 11 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)

end
if curStep % 16 == 13 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 15 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 16 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
end
    if curStep == 1888 then
        setProperty('dad.alpha',0.5)
end
    if curStep == 2272 then
        setProperty('dad.alpha',1)
end

if curStep >= 2271 and curStep <= 2774 or curStep >= 2911 and curStep <= 3158 then 

	if curStep % 16 == 0 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
        
end

	if curStep % 16 == 5 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 7 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 11 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)

end
if curStep % 16 == 13 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 15 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
if curStep % 16 == 16 then
	triggerEvent('Add Camera Zoom',0.050,-0.030)
end
end
    if curStep == 2524 then
		doTweenAlpha('fadein','fade',1,0.5)
end
    if curStep == 2528 then
		doTweenAlpha('fadein','fade',0,0.001)
end


	if curStep == 2268 then
		setProperty('camGame.alpha',0)
				noteTweenAlpha('not0',0 ,0, 0.1)
				noteTweenAlpha('not1',1 ,0,0.1)
				noteTweenAlpha('not2',2 ,0, 0.1)
				noteTweenAlpha('not3',3 ,0, 0.1)

	setProperty('Left.alpha',0)
	setProperty('Down.alpha',0)
	setProperty('Up.alpha',0)
	setProperty('Right.alpha',0)
	elseif curStep == 2272 then
		setProperty('camGame.alpha',1)


end

    if curStep == 2776 then
		doTweenAlpha('camGame','camGame',0,0.5)
	elseif curStep == 2784 then
		setProperty('camGame.alpha',1)
	setProperty('vodles.alpha',0)
	setProperty('mall2.alpha',0)
		setProperty('dad.alpha',0)
setProperty('gf.colorTransform.greenOffset', 255)
setProperty('gf.colorTransform.redOffset', 255)
setProperty('gf.colorTransform.blueOffset', 255)

	setProperty('boyfriend.alpha',0)
	setProperty('bg.alpha',0)
	setProperty('light.alpha',0)
	setProperty('0.alpha',0.17)
	setProperty('vignete.alpha',0.3)
	setProperty('add.alpha',0.06)
	setProperty('add1.alpha',0)
	setProperty('A.alpha',1)
	setProperty('fuent.alpha',0)
end


    if curStep == 2912 then
	setProperty('vodles.alpha',1)
	setProperty('mall2.alpha',1)
setProperty('gf.colorTransform.greenOffset',0)
setProperty('gf.colorTransform.redOffset', 0)
setProperty('gf.colorTransform.blueOffset', 0)
	setProperty('cameraSpeed',5)
	setProperty('dad.alpha',1)
	setProperty('boyfriend.alpha',1)
	triggerEvent('Camera Follow Pos','')
end
    if curStep == 2527 then
	setProperty('vodles.alpha',1)
	setProperty('fuent.alpha',0)
	setProperty('bg.alpha',0)
	setProperty('mall2.alpha',1)
	setProperty('vignete.alpha',0.1)
end
    if curStep == 3168 then
		setProperty('camGame.alpha',0)
		setProperty('camHUD.alpha',0)
	elseif curStep == 3296 then
		doTweenAlpha('Thakx','Thakx',1,0.5)
	elseif curStep == 3312 then
		setProperty('you.alpha', 1)
	end
end