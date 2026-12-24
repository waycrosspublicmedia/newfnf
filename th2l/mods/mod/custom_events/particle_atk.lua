function onCreate()
number = 0
remove = 0
end

function onEvent(n, v1, v2)

if n == 'particle-atk' then

makeLuaSprite('line'..number, 'particles/atk', v1, v2)
addLuaSprite('line'..number, )

makeLuaSprite('dot-a'..number, 'particles/dot', v1 + 155, v2 + 155)
addLuaSprite('dot-a'..number, )

makeLuaSprite('dot-b'..number, 'particles/dot', v1 + 155, v2 + 155)
addLuaSprite('dot-b'..number, )

makeLuaSprite('dot-c'..number, 'particles/dot', v1 + 155, v2 + 155)
addLuaSprite('dot-c'..number, )

makeLuaSprite('dot-d'..number, 'particles/dot', v1 + 155, v2 + 155)
addLuaSprite('dot-d'..number, )

setProperty('line.angle', getRandomInt(0, 360))

doTweenAlpha('lineA'..number)

end

end