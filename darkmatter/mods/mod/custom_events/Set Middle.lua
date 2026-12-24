function onEvent(n,v1,v2)
if n == 'Set Middle' then
if v1 == '1' then
x = tonumber(stringSplit(v2,',')[1])
y = tonumber(stringSplit(v2,',')[2])
triggerEvent('Camera Follow Pos',620+x,400+y)
else
triggerEvent('Camera Follow Pos','','')
end
end
end