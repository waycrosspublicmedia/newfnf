--Code By [SebastianPr]
chromatic = 0;
function onCreatePost()
    shaderCoordFix()
if shadersEnabled then
makeLuaSprite('bloom');
setSpriteShader('bloom', 'bloom');
makeLuaSprite('bloomEffect', '', 0,0)
makeLuaSprite('bloomStrength', '', 1,0)
makeLuaSprite('bloomContrast', '', 1,0)
makeLuaSprite('bloomBrightness', '', 0,0)

    initLuaShader("Glitch2")
makeLuaSprite('Glitch2')
makeGraphic('Glitch2', screenWidth, screenHeight);
setSpriteShader('Glitch2', 'Glitch2')

makeLuaSprite('iiii','SOY UN eeeeeeHUATE',0,0)

    initLuaShader("chromabber")
    makeLuaSprite("Shader")
    setSpriteShader("Shader", "chromabber")

addHaxeLibrary('ShaderFilter', 'openfl.filters')

runHaxeCode([[
trace(ShaderFilter);
    game.camGame.setFilters([new ShaderFilter(game.getLuaObject("bloom").shader),
                             new ShaderFilter(game.getLuaObject("Shader").shader),
                            new ShaderFilter(game.getLuaObject("Glitch2").shader)
                             ]);
    game.camHUD.setFilters([
    ]);

]])
setShaderFloat("Shader", "amount", 0.15)
setShaderFloat('Glitch2','intensity',0)
setProperty('iiii.x',0)
end
end
local offset = 0.0018;

function onUpdate()
setShaderFloat("Shader2", "iTime", os.clock())
setShaderFloat('Glitch2','intensity',getProperty('iiii.x'))
    setShaderFloat('bloom', 'gOffset', - offset);
    setShaderFloat('bloom', 'bOffset', 0);
    setShaderFloat('bloom', 'rOffset', offset);
   
    
    setShaderFloat("bloom", "effect", getProperty('bloomEffect.x'))
    setShaderFloat("bloom", "strength", getProperty('bloomStrength.x'))
    setShaderFloat("bloom", "contrast", getProperty('bloomContrast.x'))
    setShaderFloat("bloom", "brightness", getProperty('bloomBrightness.x'))
end


function onStepHit()
    
if curStep >= 1 and curStep <= 117  or 1024 and curStep <= 1262 or 1080 and curStep <= 1779 then 
	if curStep % 16 == 0 then
	triggerEvent('Add Camera Zoom',0.050,0.060)
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 0.8)
setProperty('iiii.x',0.01)
        
        doTweenX("iiii", "iiii", 0, 0.3, "linear")
        doTweenX("bloomEffect", "bloomEffect", 0, 0.3, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.3, "linear")
        
end

	if curStep % 16 == 6 then
end
if curStep % 16 == 8 then
end
if curStep % 16 == 14 then

end

end

if curStep >= 128 and curStep <= 703 or curStep >= 752 and curStep <= 767 or curStep >= 816 and curStep <= 830 or curStep >= 880 and curStep <= 894 then 

	if curStep % 16 == 0 then
        setProperty('bloomEffect.x', 1.1)
        setProperty('bloomStrength.x', 0.9)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.3, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.3, "linear")
        
end

	if curStep % 16 == 5 then
end
if curStep % 16 == 9 then
end
if curStep % 16 == 13 then
end

end
end

if curStep >= 1344 and curStep <= 1567 then 

	if curStep % 16 == 0 then
        setProperty('iii.x', 0.1)
        doTweenX("iii", "iii", 0, 0.3, "linear")
end

	if curStep % 16 == 5 then
        setProperty('iii.x', 0.1)
        doTweenX("iii", "iii", 0, 0.3, "linear")
end
if curStep % 16 == 9 then
        setProperty('iii.x', 0.1)
        doTweenX("iii", "iii", 0, 0.3, "linear")
end
if curStep % 16 == 13 then
        setProperty('iii.x', 0.1)
        doTweenX("iii", "iii", 0, 0.3, "linear")
end
if curStep % 16 == 15 then
        setProperty('iii.x', 0.1)
        doTweenX("iii", "iii", 0, 0.3, "linear")
	
if curStep % 16 == 15 then

end
end
end

function flash(lvl)
		if shadersEnabled then
        lvl = 1

        setProperty('bloomEffect.x', 1.1*lvl)
        setProperty('bloomStrength.x', 0.9*lvl)
        
        doTweenX("bloomEffect", "bloomEffect", 0, 0.3, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, 0.3, "linear")
        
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


function opponentNoteHit()
    if mustHitSection == false then
        health = getProperty('health')
        if getProperty('health') > 0.2 then
            setProperty('health', health- 0.015)
        end
    end
end