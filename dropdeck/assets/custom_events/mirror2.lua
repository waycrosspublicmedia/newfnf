function onEvent(n, v1, v2)
	if n == 'mirror2' then
        thingi = tonumber(split(v1,',')[1])
        mirrorhud = tonumber(split(v1,',')[2])
        doTweenX("mirrorshadee", "", thingi, v2, "cubeIn")
        doTweenX("mirrorshadeehud", "hudh", mirrorhud, v2, "cubeIn")
	end
end