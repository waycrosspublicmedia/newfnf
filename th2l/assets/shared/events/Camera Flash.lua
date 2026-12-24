local listColors = {
	["white"] = "FFFFFF",
	["black"] = "000000"
}

function onCreate()
	debugPrint('Camera Flash event script loaded')
end

function onEvent(name, value1, value2, value3, strumTime)
	if name == 'Camera Flash' then
		local camera = value1
		local duration = tonumber(value3) or 0.1

		local v2 = (value2 or ""):lower()
		local color = listColors[v2] or value2 or "FFFFFF"

		-- clamp duration
		if duration < 0.1 then
			duration = 0.1
		end

		cameraFlash(camera, color, duration, true)
	end
end
