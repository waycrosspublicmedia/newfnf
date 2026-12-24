function onEvent(n,v1,v2)
if n == 'Zoom Speed' then
setProperty('camZoomingDecay',tonumber(v1))
end
end