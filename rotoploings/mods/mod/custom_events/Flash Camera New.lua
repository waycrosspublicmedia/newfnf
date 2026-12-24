function onCreate()
	
	    makeLuaSprite('flash', '', 0, 0);
        makeGraphic('flash',1280,720,'ffffff')
	    addLuaSprite('flash', true);
	    setObjectCamera('flash', 'other')
	    setProperty('flash.scale.x',6)
	    setProperty('flash.scale.y',6)
	    setProperty('flash.alpha',0)
		setBlendMode('flash', 'add')
end

function onEvent(n,v1,v2)
	if n == 'Flash Camera New' then
		if v2 == '' then
		    setProperty('flash.alpha',0.5)
		else
			setProperty('flash.alpha',v2)
		end
		doTweenAlpha('flTw','flash',0,v1,'linear')
	end
end

