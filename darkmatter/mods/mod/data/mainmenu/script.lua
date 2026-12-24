poses = {0,0,0,0}
function onCreatePost()makeLuaSprite('curState','',-1)
runHaxeCode([[FlxG.sound.playMusic(game.inst._sound, 1, true);]])
createInstance('cam','flixel.FlxCamera',{0,0,screenWidth,screenHeight})
callMethodFromClass('flixel.FlxG','cameras.add',{instanceArg('cam'),false})
--createInstance('camPad','flixel.FlxCamera',{0,0,screenWidth,screenHeight})
--callMethodFromClass('flixel.FlxG','cameras.add',{instanceArg('camPad'),false})
runHaxeCode([[
import flixel.addons.display.FlxBackdrop;

var grid = new FlxBackdrop(Paths.image('mainmenu/grid'));
game.insert(0,grid);
grid.velocity.set(50,50);
grid.camera = getVar('cam');
grid.color = 0xFF283939;
grid.alpha = 0.5;
grid.scale.set(2,2);
]])

cameraFade('hud','000000')
makeSpr('bg','bg',0,0,'Animated')
addAnimationByPrefix('bg','bg','bg instance',24,true)

makeSpr('bar','bar',screenWidth-420,0,'Animated')
addAnimationByPrefix('bar','bg','menu_bar',24,true)

--makeSpr('r','r',0,0,'')

makeAnimatedLuaSprite('logo','logo',screenWidth-420+95,90)
addLuaSprite('logo',true)
setObjectCamera('logo','cam')
addAnimationByPrefix('logo','bg','logo instance 1',24,true)
ind = '0'
for i = 1,13 do
ind = ind..','..tostring(i)
end
ind2 = '14'
for i = 15,27 do
ind2 = ind2..','..tostring(i)
end
ind3 = '28'
for i = 29,43 do
ind3 = ind3..','..tostring(i)
end
--,'freeplay','ost','settings'
for i,item in pairs({'story','freeplay','ost','settings'}) do
makeSpr(item,item,650,350+(i-1)*70,'Animated')
addAnimationByIndices(item,'intro',item..' instance 1',ind,12)
addAnimationByIndices(item,'idle',item..' instance 1','13',24)
addAnimationByIndicesLoop(item,'idle2',item..' instance 1',ind2,24)
addAnimationByIndices(item,'select',item..' instance 1',ind3,24)
playAnim(item,'intro')
end
runTimer('changeSelection',14/12)

for i,item in pairs({'story','freeplay','ost','settings'}) do
makeSpr(item..'r','render_'..item,15,100,'Animated')
setProperty(item..'r.x',720-getProperty(item..'r.width'))
poses[i] = 720-getProperty(item..'r.width')
setProperty(item..'r.y',720-getProperty(item..'r.height'))
addAnimationByPrefix(item..'r','bg','render_'..item..' instance 1',24,true)
setProperty(item..'r.alpha',0.001)
end
for i,item in pairs({'controls','visuals','graphics','gameplay'}) do
makeSpr(item,'mainmenu/options/'..item,-238+300*i,0,'')
loadGraphic(item,'mainmenu/options/'..item)
screenCenter(item,'y')
scaleObject(item,0.001,0.001,false)
setProperty(item..'.angle',-360)
end
setProperty('storyr.alpha',1)
doTweenX(math.random(0,200),'curState',0,2)

makeLuaText('songScore','Score :',1280,0,680)
setTextSize('songScore',23)
setObjectCamera('songScore','cam')
setTextFont('songScore','dplus.ttf')
addLuaText('songScore')
setProperty('songScore.alpha',0.001)
runHaxeCode([[game.getLuaObject('songScore').text = 'Score:'+FlxG.save.data.songScores['mid-summer'];]])

for i,item in pairs({'mid-summer','lost in speculation'}) do
makeSpr(item,'freeplay/'..item,0,0,'Animated')
addAnimationByPrefix(item,'idle','idle',24,true)
screenCenter(item)
setProperty(item..'.alpha',0.001)
end
makeLuaText('songName','Mid-summer',1280,0,100)
setTextSize('songName',50);setProperty('songName.borderSize',0)
setObjectCamera('songName','cam')
setTextFont('songName','dplus.ttf')
addLuaText('songName')
setProperty('songName.alpha',0.001)

makeSpr('up','arrows',30,530,'Animated')
addAnimationByPrefix('up','idle','arrow left',24,false)
addAnimationByPrefix('up','press','arrow push left',24,false)
setProperty('up.angle',90)

makeSpr('down','arrows',30,630,'Animated')
addAnimationByPrefix('down','idle','arrow right',24,false)
addAnimationByPrefix('down','press','arrow push right',24,false)
setProperty('down.angle',90)

makeSpr('left','arrows',0,0,'Animated')
screenCenter('left','y')
addAnimationByPrefix('left','idle','arrow left',24,false)
addAnimationByPrefix('left','press','arrow push left',24,false)
setProperty('left.alpha',0.001)

makeSpr('right','arrows',1200,0,'Animated')
screenCenter('right','y')
addAnimationByPrefix('right','idle','arrow right',24,false)
addAnimationByPrefix('right','press','arrow push right',24,false)
setProperty('right.alpha',0.001)

makeSpr('A','A',1130,590,'')
setGraphicSize('A',100,100)

makeSpr('B','B',30,20,'')
setGraphicSize('B',100,100)
end

function onStartCountdown()
return Function_Stop
end

function makeSpr(tag,file,x,y,anim)
_G["make"..anim.."LuaSprite"](tag,'mainmenu/'..file,x,y)
addLuaSprite(tag,true)
setObjectCamera(tag,'cam')
end
curS = 0
function onUpdate()
if getProperty('curState.x') == 0 then
if keyJustPressed('left') then
--exitSong()
end
if overlab2('down',true) then
curS = (curS+1)% 4
changeSelection()
end
if overlab2('up',true) then
curS = (curS-1)% 4
changeSelection()
end
if overlab('A',true) and curS ~= 2 then
its = {'story','freeplay','ost','settings'}
playAnim(its[curS+1],'select')
runTimer('selectThing',1)
playSound('confirmMenu')
end
end
end

function changeSelection()
playSound('scrollMenu')
for i,item in pairs({'story','freeplay','ost','settings'}) do
if i == curS +1 then
playAnim(item,'idle2')
doTweenAlpha(item,item..'r',1,0.6)
doTweenX(item..'Y',item..'r',poses[i],0.4)
else
playAnim(item,'idle')
doTweenAlpha(item,item..'r',0,0.2)
doTweenX(item..'Y',item..'r',poses[i]-200,0.2)
end
end
end

function selectThing(s)
if s == 1 then
doTweenX(math.random(0,200),'curState',7,2)
setPropertyFromClass('states.PlayState', 'storyPlaylist', {'mid-summer','lost-in-speculation'})
setPropertyFromClass('states.PlayState', 'isStoryMode', true)
loadSong('mid-summer')
end
if s == 4 then
doTweenX(math.random(0,200),'curState',4,2)
for i,item in pairs({'controls','visuals','graphics','gameplay'}) do
doTweenX(item..'sx',item..'.scale',1,1)
doTweenY(item..'sy',item..'.scale',1,1)
doTweenAngle(item..'ang',item,0,1)
end
end
if s == 2 then
doTweenX(math.random(0,200),'curState',2,0.8)
for i,item in pairs({'mid-summer','lost in speculation','songName','songScore','left','right'}) do
doTweenAlpha(item..'alph',item,1,1)
end
startTween('showName','songName',{y= 90},0.5,{type="backward"})
end
end

function onTimerCompleted(t)
if t == 'selectThing' then
selectThing(curS+1)
end
if t == 'changeSelection' then
changeSelection()
end
end

function overlab(ob,p)
if not p then
c1 = true
else
c1 = mouseClicked('left')
end
return c1 and getMouseX('other') > getProperty(ob..'.x') and getMouseX('other') < (getProperty(ob..'.x')+100) and
getMouseY('other') > getProperty(ob..'.y') and getMouseY('other') < (getProperty(ob..'.y')+100 )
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