function onCreatePost()
    shaderCoordFix()
if shadersEnabled then
makeLuaSprite('bloom');
setSpriteShader('bloom', 'bloom');
makeLuaSprite('bloomEffect', '', 0,0)
makeLuaSprite('bloomStrength', '', 1,0)
makeLuaSprite('bloomContrast', '', 1,0)
makeLuaSprite('bloomBrightness', '', 0,0)

makeLuaSprite('GreyscaleEffect',"")
setSpriteShader('GreyscaleEffect', 'GreyscaleEffect')

initLuaShader('Elastic')

makeLuaSprite('eee','SOY UN eeeeeeHUATE',0,0)
makeLuaSprite('Elas')
makeGraphic('Elas', screenWidth, screenHeight);
setSpriteShader('Elas', 'Elastic')

    initLuaShader("chromabber")
    makeLuaSprite("chromabber")
    setSpriteShader("chromabber", "chromabber")

addHaxeLibrary('ShaderFilter', 'openfl.filters')

runHaxeCode([[
trace(ShaderFilter);
game.camGame.setFilters([new ShaderFilter(game.getLuaObject("bloom").shader),
                        new ShaderFilter(game.getLuaObject('Elas').shader),
                        new ShaderFilter(game.getLuaObject("GreyscaleEffect").shader),
                        new ShaderFilter(game.getLuaObject('chromabber').shader)
                        ]);
game.camHUD.setFilters([new ShaderFilter(game.getLuaObject('Elas').shader)
                        ]);
]])

setShaderFloat('chromabber', 'amount', 0.15)
setShaderFloat('Elas', 'amount', 0)
setProperty('eee.x',0)
setShaderInt("INV", "invert", 0)
    setProperty('GreyscaleEffect.x',1)
end
end

local offset = 0.0018;
function onUpdate()
    setShaderFloat('GreyscaleEffect','strength',getProperty('GreyscaleEffect.x'))
setShaderFloat('Elas', 'amount', getProperty('eee.x'))

    setShaderFloat('bloom', 'gOffset', - offset);
    setShaderFloat('bloom', 'bOffset', 0);
    setShaderFloat('bloom', 'rOffset', offset);
   
    
    setShaderFloat("bloom", "effect", getProperty('bloomEffect.x'))
    setShaderFloat("bloom", "strength", getProperty('bloomStrength.x'))
    setShaderFloat("bloom", "contrast", getProperty('bloomContrast.x'))
    setShaderFloat("bloom", "brightness", getProperty('bloomBrightness.x'))
end

function onEvent(n,v1,v2)
if n == 'Add Camera Zoom' then
setProperty('eee.x',0.15)
doTweenX('eee','eee',0,0.3,'expoOut')
end
end

function onStepHit()
if curStep >= 1599 and curStep <= 1843 or curStep >= 2270 and curStep <= 9999 then 
	if curStep % 16 == 0 then
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 0.9)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")
        
end

	if curStep % 16 == 5 then
end
if curStep % 16 == 7 then
end
if curStep % 16 == 11 then

end
if curStep % 16 == 13 then

end
if curStep % 16 == 17 then

end
end
if curStep >= 2015 and curStep <= 2262 then 
	if curStep % 16 == 0 then
    triggerEvent('Add Camera Zoom', 0.015, 0.06)
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 1.9)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")
        
end

	if curStep % 16 == 5 then
end
if curStep % 16 == 7 then
end
if curStep % 16 == 11 then

end
if curStep % 16 == 13 then

end
if curStep % 16 == 17 then

end
end


if curStep == 304 or curStep == 320 or curStep == 336 or curStep == 352 or curStep == 368 or curStep == 384 then 
    triggerEvent('Add Camera Zoom', 0.015, 0.06)
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 0.9)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")
end

if curStep >= 416 and curStep <= 686 or curStep >= 703 and curStep <= 751  or curStep >= 767 and curStep <= 814 or curStep >= 831 and curStep <= 878  or curStep >= 895 and curStep <= 922 then 
	if curStep % 16 == 0 then
        setProperty('bloomEffect.x', 1)
        setProperty('bloomStrength.x', 0.7)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")

	triggerEvent('Add Camera Zoom',0.050,0.060)
        
end

	if curStep % 16 == 5 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
end
if curStep % 16 == 7 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
end
if curStep % 16 == 11 then
	triggerEvent('Add Camera Zoom',0.050,0.060)

end
if curStep % 16 == 13 then
	triggerEvent('Add Camera Zoom',0.050,0.060)

end
if curStep % 16 == 17 then
	triggerEvent('Add Camera Zoom',0.050,0.060)

end
end


if curStep >= 687 and curStep <= 702 or curStep >= 751 and curStep <= 765 or curStep >= 815 and curStep <= 830 or curStep >= 879 and curStep <= 894 then 
	if curStep % 16 == 0 then
        
        setProperty('camGame.angle',-4)
        doTweenAngle('camA','camGame',0,0.6,'expoOut')

        setProperty('camGame.x',-30)
        doTweenX('cam','camGame',0,0.6,'expoOut')

        setProperty('bloomEffect.x', 1)
        setProperty('bloomStrength.x', 0.7)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")

	triggerEvent('Add Camera Zoom',-0.070,-0.080)
    setProperty('GreyscaleEffect.x',1)
doTweenX('GreyscaleEffect','GreyscaleEffect',0,1.1,'expoOut')
        
end

	if curStep % 16 == 5 then
        setProperty('camGame.angle',4)
        doTweenAngle('camA','camGame',0,0.6,'expoOut')
        setProperty('camGame.x',30)
        doTweenX('cam','camGame',0,0.6,'expoOut')

        setProperty('bloomEffect.x', 1)
        setProperty('bloomStrength.x', 0.7)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")

	triggerEvent('Add Camera Zoom',-0.070,-0.080)
    setProperty('GreyscaleEffect.x',1)
doTweenX('GreyscaleEffect','GreyscaleEffect',0,1.1,'expoOut')
end
if curStep % 16 == 9 then
        setProperty('camGame.angle',-4)
        doTweenAngle('camA','camGame',0,0.6,'expoOut')
        setProperty('camGame.x',-30)
        doTweenX('cam','camGame',0,0.6,'expoOut')

        setProperty('bloomEffect.x', 1)
        setProperty('bloomStrength.x', 0.7)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")

	triggerEvent('Add Camera Zoom',-0.070,-0.080)
    setProperty('GreyscaleEffect.x',1)
doTweenX('GreyscaleEffect','GreyscaleEffect',0,1.1,'expoOut')
end
if curStep % 16 == 13 then
        setProperty('camGame.angle',4)
        doTweenAngle('camA','camGame',0,0.6,'expoOut')
        setProperty('camGame.x',30)
        doTweenX('cam','camGame',0,0.6,'expoOut')

        setProperty('bloomEffect.x', 1)
        setProperty('bloomStrength.x', 0.7)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.7, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.7, "linear")

	triggerEvent('Add Camera Zoom',-0.070,-0.080)
    setProperty('GreyscaleEffect.x',1)
doTweenX('GreyscaleEffect','GreyscaleEffect',0,1.1,'expoOut')

end
end

end
function shaderCoordFix()
if shadersEnabled then
    runHaxeCode([[
        resetCamCache = function(?spr) {
            if (spr == null || spr.filters == null) return;
            spr.__cacheBitmap = null;
            spr.__cacheBitmapData = null;
        }
        
        fixShaderCoordFix = function(?_) {
            resetCamCache(game.camGame.flashSprite);
            resetCamCache(game.camHUD.flashSprite);
            resetCamCache(game.camOther.flashSprite);
        }
    
        FlxG.signals.gameResized.add(fixShaderCoordFix);
        fixShaderCoordFix();
        return;
    ]])
    
    local temp = onDestroy
    function onDestroy()
        runHaxeCode([[
            FlxG.signals.gameResized.remove(fixShaderCoordFix);
            return;
        ]])
        if (temp) then temp() end
    end
end
end