function onCreatePost()
makeLuaSprite('wbg')
makeGraphic('wbg',1,1,'ffffff')
scaleObject('wbg',3000,3000,true)
setScrollFactor('wbg')
screenCenter('wbg')
addLuaSprite('wbg',true)
setProperty('wbg.visible',false)
end

function onEvent(n,v1,v2)
if n == 'Silhouette' then
if v1 == '0' then
runHaxeCode([[game.camGame.fade(-1,1.5/game.playbackRate,false);]])
end
if v1 == '1' then
runHaxeCode([[game.camGame.fade(-1,0.0001,true,null,true);]])
setProperty('wbg.visible',true)
setObjectOrder('wbg',getObjectOrder('gfGroup')+1)
setProperty('boyfriend.color',0x000000)
setProperty('dad.color',0x000000)
end
if v1 == '2' then
setProperty('wbg.visible',false)
setProperty('boyfriend.color',-1)
setProperty('dad.color',-1)
end
end
end