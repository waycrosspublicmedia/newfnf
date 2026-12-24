function onEvent(n,v1,v2)
if n == 'CamTilt' then
cancelTween('hudTilt')
setProperty('camHUD.angle',tonumber(v1))
doTweenAngle('hudTilt','camHUD',0,60/208,'circIn')
end
end