function onUpdate()
setProperty('camGame.zoom',1)
triggerEvent('Camera Follow Pos','0','0')
if getProperty('curState.x') == 4 then
for i,item in pairs({'controls','visuals','graphics','gameplay'}) do
if overlab(item,false) then
scaleObject(item,1.1,1.1,false)
else
scaleObject(item,1,1,false)
end
if overlab(item,true) then
openOt(item)
end
if overlab3('B',true) then
runHaxeCode([[ClientPrefs.saveSettings();]])
doTweenX(math.random(0,200),'curState',0,1.1)
for i,item in pairs({'controls','visuals','graphics','gameplay'}) do
doTweenX(item..'sx',item..'.scale',0,1)
doTweenY(item..'sy',item..'.scale',0,1)
doTweenAngle(item..'ang',item,360,1)
end
end
end
end
end

function openOt(m)
if m == 'gameplay' then
runHaxeCode([[
PlayState.instance.persistentUpdate = false;
var sub = new options.GameplaySettingsSubState();
setVar('sub',sub);
game.openSubState(sub);
]])
setObjectCamera('sub','cam')
setProperty('sub.bg.alpha',0.001)
end
if m == 'visuals' then
runHaxeCode([[
PlayState.instance.persistentUpdate = false;
var sub = new options.VisualsSubState();
setVar('sub',sub);
game.openSubState(sub);
]])
setObjectCamera('sub','cam')
setProperty('sub.bg.alpha',0.001)
end
if m == 'graphics' then
runHaxeCode([[
PlayState.instance.persistentUpdate = false;
var sub = new options.GraphicsSettingsSubState();
setVar('sub',sub);
game.openSubState(sub);
]])
setObjectCamera('sub','cam')
setProperty('sub.bg.alpha',0.001)
end
end

function overlab(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+256) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+256 )
end

function overlab3(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+100) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+100 )
end