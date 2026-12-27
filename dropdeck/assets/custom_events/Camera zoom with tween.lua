function onEvent(n,v1,v2)
    local table = mysplit(v1,",");
    local tabledos = mysplit(v2,",");
    if n == 'Camera zoom with tween' then
        cancelTween('zoomeventvalue')
        doTweenZoom('zoomeventvalue', 'camGame', tabledos[2], tabledos[1], table[1])
        setProperty('defaultCamZoom', tabledos[2])
    end
end