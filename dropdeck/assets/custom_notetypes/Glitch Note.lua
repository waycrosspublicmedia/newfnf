function onCreate()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Glitch Note' then --Check if the note on the chart is a Bullet Note
			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true); --Miss has penalties
			end
		end
	end
end


function opponentNoteHit(id, direction, noteType, isSustainNote)
glitcheffct = getRandomInt(1,3)
if noteType == 'Glitch Note' then
initLuaShader("negative")
setSpriteShader("dad", "negative")
setShaderFloat("dad", "binaryIntensity", -0.5)
runTimer('removeshader', 0.1)
setShaderFloat("shader3", "AMT", 0.2)
setShaderFloat("shader2", "GLITCH", 0.3)
setShaderFloat("shader3", "SPEED", 0.05)

health = getProperty('health')
if getProperty('health') > 0.1 then
setProperty('health', health- 0.055)

runTimer('nover', 0.01,20)

triggerEvent('glitchy', 0.3, 0.3)
triggerEvent('Screen Shake', '0.1, 0.01');

if glitcheffct == 1 then
setShaderFloat("dad", "negativity", 2)
elseif glitcheffct == 2 then
setShaderFloat("dad", "negativity", -10)
runTimer('removeshader', 0.1)
end
runTimer('removeshader', 0.2)
end
end

n = true
function onTimerCompleted(t)
if t == 'nover' then
runTimer('remove', 0.2)
if n then
initLuaShader("INV")
setSpriteShader("dad", "INV")
setShaderInt("dad", "invert", 1)
setSpriteShader("iconP2", "INV")
setShaderInt("iconP2", "invert", 1)
n = false
else
initLuaShader("glitch2")
setSpriteShader("iconP2", "glitch2")
setShaderFloat("iconP2", "binaryIntensity", -0.5)
initLuaShader("glitc2h")
setSpriteShader("dad", "glitch2")
setShaderFloat("dad", "binaryIntensity", -0.5)
initLuaShader("Glitchy3")
initLuaShader("glitch")
setSpriteShader("dad", "glitch")
setShaderFloat("dad", "binaryIntensity", -0.5)
setSpriteShader("iconP2", "Glitchy3")
setShaderFloat("iconP2", "binaryIntensity", -0.5)
runTimer('removeshader', 0.1)
n = true
end

elseif t == 'remove' then
removeSpriteShader('dad')
removeSpriteShader('iconP2')
triggerEvent('glitchy', 0,0)
setShaderFloat("iconP2", "binaryIntensity", 0)
end
end

function onTimerCompleted(tag)
	if tag == 'removeshader' then
	setShaderFloat("shader3", "AMT", 0)
	setShaderFloat("shader2", "GLITCH", 0)
	setShaderFloat("shader3", "SPEED", 0)
	setShaderFloat("dad", "binaryIntensity", 50)
	setShaderFloat("dad", "negativity", 0)
	setShaderFloat("bf", "binaryIntensity", 50)
	setShaderFloat("bf", "negativity", 0)

	end
end

function onUpdate()
setShaderFloat("dad", "iTime", os.clock())
setShaderFloat("iconP2", "iTime", os.clock())
end

end