toggle = false
function onEvent(n,v1,v2)
if n == 'LIS Cambop' then
toggle = (v1 == '1')
end
end

function onBeatHit()
if toggle then
if curBeat % 2 == 0 then
setProperty('camGame.angle',2)
setProperty('camHUD.angle',4)
doTweenAngle('gameBop','camGame',0,crochet*0.001,'quadIn')
doTweenAngle('hudBop','camHUD',0,crochet*0.001,'quadIn')
end
if curBeat % 2 == 1 then
setProperty('camGame.angle',-2)
setProperty('camHUD.angle',-4)
doTweenAngle('gameBop','camGame',0,crochet*0.001,'quadIn')
doTweenAngle('hudBop','camHUD',0,crochet*0.001,'quadIn')
end
end
end

function onStepHit()
if toggle then
if curStep % 4 == 0 then
doTweenY('hudBopy','camHUD',-12,crochet*0.0005,'quadOut')
end
if curStep % 4 == 2 then
doTweenY('hudBopy','camHUD',0,crochet*0.0005,'quadIn')
end
end
end