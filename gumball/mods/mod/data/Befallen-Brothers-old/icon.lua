
function onCreatePost()
	makeLuaSprite('darwin', 'icons/darwin', 50,100)
	setObjectCamera('darwin', 'hud')
	addLuaSprite('darwin', true)
    setProperty('darwin.x',-100000)
	setProperty('darwin.visible', false)
	
	makeLuaSprite('darwinlose', 'icons/lose', 50,100)
	setObjectCamera('darwinlose', 'hud')
	addLuaSprite('darwinlose', true)
    setProperty('darwinlose.x',-100000)
	setProperty('darwinlose.visible', false)

end



function onUpdatePost(e)
		

		if getProperty('health') < 1.6 then
			setProperty('darwinlose.visible', false)
			setProperty('darwin.visible', true)
			setShaderFloat('darwin', 'binaryIntensity', 50)--math.random(20,30))
		else
		    setShaderFloat('darwinlose', 'binaryIntensity', math.random(3,8))
			setProperty('darwinlose.visible',  true)
			setProperty('darwin.visible', false)
		end
	end