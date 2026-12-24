function onCreatePost()
makeLuaSprite('shadow')
makeGraphic('shadow',1,1,'000000')
scaleObject('shadow',3000,3000,true)
setScrollFactor('shadow')
screenCenter('shadow')
setObjectOrder('shadow',getObjectOrder('gfGroup')+1)
setProperty('shadow.alpha',0.001)
end

function onEvent(n,v1,v2)
if n == 'Shadow Spotlight' then
if v1 == '1' then
setProperty('defaultCamZoom',1.05)
doTweenAlpha('shodowTween','shadow',0.5,0.3)
else
doTweenAlpha('shodowTween','shadow',0.001,0.3)
setProperty('defaultCamZoom',0.8)
end
end
end