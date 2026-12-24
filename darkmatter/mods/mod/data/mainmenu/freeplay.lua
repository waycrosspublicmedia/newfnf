curS = 0;
names = {'Mid summer','Lost in speculation'}
names2 = {'mid-summer','lost-in-speculation'}
function onUpdate()
runHaxeCode([[setVar('scores',FlxG.save.data.songScores);]])
if getProperty('curState.x') == 2 then
setTextString('songScore','Score:'..callMethod('scores.get',{names2[curS+1]}))
for i,item in pairs({'mid-summer','lost in speculation'}) do
sca =1- math.abs(curS+1-i)*0.3
scaa = (i-curS-1)
scaleObject(item,sca*1.2,sca*1.2,false)
setProperty(item..'.offset.x',-scaa*350)
end
setTextString('songName',names[curS+1])
if overlab2('left',true) then
curS = (curS-1)%2
end
if overlab2('right',true) then
curS = (curS+1)%2
end 
if overlab3('A',true) then
setPropertyFromClass('states.PlayState', 'isStoryMode', false)
loadSong(names2[curS+1])
end
if overlab3('B',true) then
doTweenX(math.random(0,200),'curState',0,1.1)
for i,item in pairs({'mid-summer','lost in speculation','songName','songScore','left','right'}) do
doTweenAlpha(item..'alph',item,0,1)
end
end
end
end

function overlab(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+256) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+256 )
end

function overlab2(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+50) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+50 )
end

function overlab3(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+100) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+100 )
end