function onCreatePost()
runTimer('postCreate',0.01)
if shadersEnabled then
makeLuaSprite('outLine',nil,1)
setSpriteShader('outLine','Outliner')

setShaderFloat('outLine','amount',1)
end
end

function onEvent(n,v1,v2)
if n == 'LIS Intro' then
doTweenAlpha('fade','blackScreen',0,crochet*0.001,'sineOut')
if shadersEnabled then
runTimer('removeOutline',crochet*0.028)
runHaxeCode([[
fils = [];

for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
fils.push(i);

fils.push(new ShaderFilter(game.getLuaObject('outLine').shader));
game.camGame.setFilters(fils);
]])
end
end
end

function onTimerCompleted(t)
if t == 'postCreate' then
setProperty('blackScreen.alpha',1)
end
if t == 'removeOutline' then
startTween('nooutline','outLine',{x= 0},crochet*0.004,{ease = 'quadOut',
onUpdate = 'updateOut',onComplete = 'removeShad'})
end
end

function updateOut()
setShaderFloat('outLine','amount',getProperty('outLine.x'))
end

function removeShad()
runHaxeCode([[
fils = [];
if (game.camGame.flashSprite.filters != null){
for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
if (i.shader != game.getLuaObject('outLine').shader)
fils.push(i);
}
game.camGame.setFilters(fils);
]])
end