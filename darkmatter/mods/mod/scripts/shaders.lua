function opponentNoteHit(id,data,type,tail)
 if not shadersEnabled or not tail then return end
 portSustainGlitch(getPropertyFromGroup('notes',id,'gfNote')==true)
end

function onCreatePost()
makeLuaSprite('whitescreen')
makeGraphic('whitescreen',1,1,'111111')
scaleObject('whitescreen',3000,3000,true)
setScrollFactor('whitescreen')
screenCenter('whitescreen')
addLuaSprite('whitescreen',true)
setBlendMode('whitescreen','add')

if shadersEnabled then
makeLuaSprite('blooming',nil,1)
setSpriteShader('blooming','Bloom-new')
makeLuaSprite('Chrome',nil,1)
setSpriteShader('Chrome','EclipseCamera')
makeLuaSprite('HUDChrome',nil,1)
setSpriteShader('HUDChrome','ChromaticAbberation')
makeLuaSprite('ChromeOff',nil,0.001)
runHaxeCode([[
fils = [];

for (i in (game.camGame.flashSprite.filters == null ? [] : game.camGame.flashSprite.filters))
fils.push(i);

game.getLuaObject('blooming').shader=game.getLuaObject('Chrome').shader;
fils.push(new ShaderFilter(game.getLuaObject('Chrome').shader));
game.camGame.setFilters(fils);
game.camHUD.setFilters([new ShaderFilter(game.getLuaObject('HUDChrome').shader)]);
]])
setShaderFloat('blooming','strength',1)
setChrome(0.002)

end
end

function onEvent(name)
if not shadersEnabled then return end
if name == 'Chromatic Pulse' then
cancelTween('chromefade')
setProperty('ChromeOff.x',0.006)
doTweenX('chromefade','ChromeOff',0.001,0.1)
end
end

function setChrome(am)
setShaderFloat('Chrome','rOffset',am)
setShaderFloat('Chrome','bOffset',-am)
setShaderFloat('HUDChrome','rOffset',am)
setShaderFloat('HUDChrome','bOffset',-am)
end

