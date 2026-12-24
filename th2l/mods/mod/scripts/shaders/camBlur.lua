blurForce = .06

function onCreatePost()
	luaDebugMode = true
	initLuaShader('radialBlur')

	makeLuaSprite('shadertest');
	setSpriteShader('shadertest','radialBlur')

	setShaderFloat('shadertest','cx',.5) --center x
	setShaderFloat('shadertest','cy',.5) --center y
	setShaderFloat('shadertest','blurWidth',0)-- blur amount
	addHaxeLibrary("ShaderFilter", "openfl.filters")
    runHaxeCode([[
        
       game.camGame.setFilters([new ShaderFilter(game.getLuaObject("shadertest").shader)]);
    ]])
end

function onUpdatePost()
	setShaderFloat('shadertest','blurWidth',getProperty('shadertest.x'))
end

function onEvent(n,v1,v2)
	if n == 'camBlur' or n == 'coolBop' then
		setProperty('shadertest.x', blurForce)
		doTweenX('shadertest', 'shadertest', 0, .7, 'expoOut')
	end
end