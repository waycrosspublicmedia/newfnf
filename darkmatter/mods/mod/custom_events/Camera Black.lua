function onCreatePost()
makeLuaSprite('blackScreen')
makeGraphic('blackScreen',1,1,'000000')
scaleObject('blackScreen',3000,3000,true)
setScrollFactor('blackScreen')
screenCenter('blackScreen')
addLuaSprite('blackScreen',true)
setProperty('blackScreen.alpha',0.001)
end

function onEvent(n,v1,v2)
if n == 'Camera Black' then
setProperty('blackScreen.alpha',tonumber(v1))
end
end