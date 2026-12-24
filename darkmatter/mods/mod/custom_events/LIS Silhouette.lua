function onCreatePost()
makeLuaSprite('wbg')
makeGraphic('wbg',1,1,'ffffff')
scaleObject('wbg',3000,3000,true)
setScrollFactor('wbg')
screenCenter('wbg')
addLuaSprite('wbg',true)
setProperty('wbg.visible',false)

makeLuaSprite('whiteFlash')
makeGraphic('whiteFlash',1,1,'ffffff')
scaleObject('whiteFlash',2000,1000,true)
screenCenter('whiteFlash')
addLuaSprite('whiteFlash')
setObjectCamera('whiteFlash','hud')
setProperty('whiteFlash.alpha',0.001)
end

function onEvent(n,v1,v2)
if n == 'LIS Silhouette' then
doTweenAlpha('fade1','whiteFlash',1,stepCrochet*0.008)
--setProperty('camGame.zoom',0.5)
end
end

function onTweenCompleted(tag)
if tag == 'fade1' then
setProperty('wbg.visible',true)
setObjectOrder('wbg',getObjectOrder('gfGroup')+1)
setProperty('boyfriend.color',0x000000)
setProperty('dad.color',0x000000)
setProperty('dad.alpha',0)
cancelTween('fade1')
doTweenAlpha('fade2','whiteFlash',0,stepCrochet*0.0088)
runTimer('dofade3',stepCrochet*0.052)
runTimer('isabellaApear',stepCrochet*0.030)
end
if tag == 'fade3' then
cancelTween('fade3')
doTweenAlpha('fade3','whiteFlash',0,stepCrochet*0.001)
setProperty('wbg.visible',false)
setProperty('boyfriend.color',-1)
setProperty('dad.color',-1)
setProperty('dad.alpha',1)
end
end

function onTimerCompleted(tag)
if tag == 'dofade3' then
doTweenAlpha('fade3','whiteFlash',1,stepCrochet*0.004)
end
if tag == 'isabellaApear' then
doTweenAlpha('aisazp','dad',1,stepCrochet*0.0088)
doTweenZoom('lisZoom','camGame',0.8,math.exp(1))
end
end