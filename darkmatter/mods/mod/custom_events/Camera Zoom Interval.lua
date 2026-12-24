interv = 4
off = 0
function onEvent(n,v1,v2)
if n == 'Camera Zoom Interval' then
interv = tonumber(v1)
off = tonumber(v2)
end
end

function onBeatHit()
setProperty('camZoomingMult',0)
if getProperty('camZooming') and curBeat % interv == off then
triggerEvent('Add Camera Zoom');
end
end