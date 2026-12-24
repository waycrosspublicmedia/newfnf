function onCreatePost()
runTimer('postCreate',0.01)
end

function onEvent(n,v1,v2)
if n == 'Midsummer Intro' then
setProperty('camGame.zoom',0.45)
doTweenZoom('introZoom','camGame',0.89,crochet*0.015,'smoother')
runTimer('moveCam',crochet*0.016)
runTimer('fade2',crochet*0.015)
triggerEvent('Camera Follow Pos',620,520)
doTweenAlpha('fade','blackScreen',0,crochet*0.014,'sineOut')
end
end

function onTweenCompleted(tag)
if tag == 'introZoom' then
setProperty('defaultCamZoom',0.8)

end
end

function onTimerCompleted(t)
if t == 'moveCam' then
triggerEvent('Camera Follow Pos','','')
cancelTween('fade')
setProperty('shadow.alpha',0.001)
setProperty('blackScreen.alpha',0.001)
end
if t == 'fade2' then
doTweenAlpha('fade','blackScreen',1,crochet*0.001,'sineOut')
end
if t == 'postCreate' then
setProperty('blackScreen.alpha',1)
setProperty('shadow.alpha',1)
end
end