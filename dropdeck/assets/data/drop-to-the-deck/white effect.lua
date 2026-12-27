function onEvent(n,v1,v2)
	if n == 'Weffect' then
	   makeLuaSprite('flash2', '', 0, 0);
        makeGraphic('flash2',1280,720,'ffffff')
	      addLuaSprite('flash2', true);

	setBlendMode('flash2', 'add')
	setObjectCamera ('flash2', 'other')
	      setProperty('flash2.scale.x',1)
	      setProperty('flash2.scale.y',1)
	      setProperty('flash2.alpha',0)
		setProperty('flash2.alpha',0.2)
		doTweenAlpha('flTw','flash2',0,v1,'linear')
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
if getProperty('health') >= 0.4 then
if dadName == 'CorruptStewiePh1' then
setProperty('health', getProperty('health') - 0.01)
elseif dadName == 'CorruptStewiePh2' then
setProperty('health', getProperty('health') - 0.02)
elseif dadName == 'CorruptStewiePh3' then

setProperty('health', getProperty('health') - 0.03)
end
end
end
function onUpdate()
     if curStep == 16300 then
        doTweenX('GF', 'gf', 3000, 2. , 'cubeOut')
     end
     if curStep == 10960 then
        doTweenX('DAD', 'dad', 1900, 2. , 'cubeOut')
     end
     if curStep == 1664 then
        doTweenX('Boyfriend', 'boyfriend', 1400, 2 , 'cubeOut')
     end
     if curStep == 1629 then
        doTweenX('DAD', 'dad', 500, 1. , 'cubeOut')
     end
  if curStep == 431 then
    doTweenAngle('otrn', 'camGame', 360, 2, 'expoInOut')
  end
  if curStep == 3872 then
    doTweenAngle('otrn', 'camGame', 360, 3, 'expoInOut')
  end
  if curStep == 2990 then
    doTweenAngle('otrn', 'camGame', 360, 4, 'expoInOut')
  end
     if curStep == 1212 then
        doTweenX('GF', 'gf', 1400, 3. , 'cubeOut')
     end
	if curStep == 1360 then
	doTweenAngle('camerathing', 'camera', 10, 0.002, 'linear')
     end
	if curStep == 1376 then
	doTweenAngle('camerathing', 'camera', -10, 0.002, 'linear')
     end
	if curStep == 1392 then
	doTweenAngle('camerathing', 'camera', 0, 1, 'linear')
     end
end
function onStepHit()
    if curStep == 1 then
            setProperty('p.alpha', 0)
            setProperty('t.alpha', 0)
            setProperty('pl.alpha', 0)
        end
end