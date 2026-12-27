function onEvent(n, v1, v2)
	if n == 'mirror' then
        thingi = tonumber(split(v1,',')[1])
        mirrorhud = tonumber(split(v1,',')[2])
        doTweenX("mirrorshadee", "", thingi, v2, "cubeOut")
        doTweenX("mirrorshadeehud", "hudh", mirrorhud, v2, "cubeOut")
	end
end