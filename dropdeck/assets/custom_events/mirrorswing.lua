local rotCamSpd = 0
local rotCamRange = 0
local rotCamInd = 0

function onEvent(n, v1, v2)
	if n == 'mirrorswing' then
        rotCamSpd = v2
		rotCamRange = v1
    end
end

function onUpdate(elapsed)
    rotCamInd = rotCamInd + (elapsed / (1 / 120))
    setProperty("nada.x", math.sin(rotCamInd / 100 * rotCamSpd) * rotCamRange)
    setProperty("nadahud.x", math.sin(rotCamInd / 100 * rotCamSpd) * rotCamRange)
end