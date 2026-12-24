posY = downscroll and 180 or 530
function onEvent(n,v1,v2)
if n == 'Captions' then
makeLuaSprite('captionsBG',nil,0,posY)
makeGraphic('captionsBG',string.len(v1)*17+19,50,'000000')
screenCenter('captionsBG','x')
addLuaSprite('captionsBG',true)
setObjectCamera('captionsBG','hud')
setProperty('captionsBG.alpha',0.5)
for i = 0,#stringSplit(v1,' ')-1 do
makeCapTxt(i,stringSplit(v1,' ')[i+1])
end
end
if n == 'Captions Highlight' then
for i = 0,6 do
setProperty('capTxt'..i..'.color',0x303030)
end
setProperty('capTxt'..v1..'.color',-1)
end
if n == 'Captions Remove' then
removeLuaSprite('captionsBG')
for i = 0,6 do
removeLuaText('capTxt'..i)
end
end
end

function makeCapTxt(i,txt)
makeLuaText('capTxt'..i,txt,0,getProperty('captionsBG.x')+4.2,posY+10)
if i ~= 0 then
setProperty('capTxt'..i..'.x',getProperty('capTxt'..(i-1)..'.x')+getProperty('capTxt'..(i-1)..'.width')+7)
end
setTextSize('capTxt'..i,36)
setProperty('capTxt'..i..'.borderSize',0)
setProperty('capTxt'..i..'.color',-10066330)
addLuaText('capTxt'..i)
setTextFont('capTxt'..i,'helvetica.ttf')
end