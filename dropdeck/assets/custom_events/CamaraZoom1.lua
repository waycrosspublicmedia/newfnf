function onEvent(name,value1,value2)
    if name == "CamaraZoom1" then
    if value2 == '' then
    setProperty("defaultCamZoom",value1)
	debugPrint(value2 )
	else
    doTweenZoom('camz22','camGame',tonumber(value1),tonumber(value2),'expoOut')
	end      
    end
end

function onTweenCompleted(name)
    if name == 'camz22' then
    setProperty("defaultCamZoom",getProperty('camGame.zoom')) 
    end
end