function onEvent(n,v1,v2)
if n == 'Midsummer Outro' then
triggerEvent('Camera Follow Pos',620,450)
startTween('outroZoom','this',{defaultCamZoom = 0.6},crochet*0.024,{ease = 'sineOut'})
startTween('hudFadd','camHUD',{alpha = 0},5,{startDelay = 0.5,ease = 'smoother'})
startTween('sky','camFollow',{y = -2800},crochet*0.0235,{startDelay = crochet*0.02,ease = 'sineIn'})
end
end