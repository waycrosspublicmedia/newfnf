toggle = false
interval = 1

function onCreatePost()
makeLuaSprite('lisVeg','danville/lis_vignette')
addLuaSprite('lisVeg')
setObjectCamera('lisVeg','camOther')
setGraphicSize('lisVeg',screenWidth,screenHeight)
setProperty('lisVeg.alpha',0)
end

function onEvent(n,v1,v2)
if n == 'LIS Border' then
toggle = (v1 == '1')
interval = tonumber(v2)
end
end

function onBeatHit()
if toggle then
if curBeat % interval == 0 then
setProperty('lisVeg.alpha',0.5)
doTweenAlpha('borderFade','lisVeg',0,crochet*0.001,'quadIn')
end
end
end