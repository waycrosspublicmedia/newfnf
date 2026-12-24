local superActive=false
function onCreatePost()
makeLuaSprite('hueShader')
setSpriteShader('hueShader','ColorTint')
setShaderFloat('hueShader','pix',math.exp(-5))
setShaderFloat('hueShader','hue',304)

makeLuaSprite('RadBlur',nil,1)
setSpriteShader('RadBlur','RadialBlur')
setShaderFloat('RadBlur','size',0.275)
end

function onEvent(n,v1,v2)
if n == 'Super Glitch' then
if v1 == '1' then
setProperty('defaultCamZoom',0.64)
triggerEvent('Camera Follow Pos',620,400)
doTweenAlpha('glitchL','glitchLoop',1,0.3)
doShader()
else
noShader()
triggerEvent('Camera Follow Pos','','')
setProperty('defaultCamZoom',0.8)
doTweenAlpha('glitchL','glitchLoop',0.001,0.3)
end
end
end

function doShader()
if superActive then return end
superActive=true
if shadersEnabled then
if songName:lower() == 'mid-summer' then
setShaderFloat('blooming','strength',2)
runHaxeCode([[
fils = [];
if (game.camGame.flashSprite.filters != null){
for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
fils.push(i);
}
fils.push(new ShaderFilter(game.getLuaObject('RadBlur').shader));
game.camGame.setFilters(fils);
]])
else
runHaxeCode([[
fils = [];
if (game.camGame.flashSprite.filters != null){
for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
fils.push(i);
}
fils.push(new ShaderFilter(game.getLuaObject('hueShader').shader));
game.camGame.setFilters(fils);
]])
end
end
end

function noShader()
superActive=false
if shadersEnabled then
if songName:lower() == 'mid-summer' then
setShaderFloat('blooming','strength',1)
runHaxeCode([[
fils = [];
if (game.camGame.flashSprite.filters != null){
for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
if (i.shader != game.getLuaObject('RadBlur').shader)
fils.push(i);
}
game.camGame.setFilters(fils);
]])
else
runHaxeCode([[
fils = [];
if (game.camGame.flashSprite.filters != null){
for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
if (i.shader != game.getLuaObject('hueShader').shader)
fils.push(i);
}
game.camGame.setFilters(fils);
]])
end
end
end