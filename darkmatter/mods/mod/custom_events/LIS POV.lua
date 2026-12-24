on = false
function onCreatePost()
startVid('LIS_bf_background')
end

function startVid(na)
setVar('vidNzme',callMethodFromClass('backend.Paths','video',{na}))
setVar('vidNzme2',callMethodFromClass('backend.Paths','video',{'LIS_isa_background'}))
runHaxeCode([[
import objects.VideoSprite;
var vid = new VideoSprite(getVar('vidNzme'), true, false, true);
game.insert(0,vid);
vid.play();
vid.cameras = [game.camHUD];
setVar('bfvid',vid);

var vid2 = new VideoSprite(getVar('vidNzme2'), true, false, true);
game.insert(1,vid2);
vid2.play();
vid2.cameras = [game.camHUD];
setVar('isavid',vid2);
]])
for i = 0,1 do
makeLuaSprite('pov'..i)
makeGraphic('pov'..i,screenWidth/2,screenHeight,'ffffff')
setObjectOrder('pov'..i,i+2)
setObjectCamera('pov'..i,'hud')
setProperty('pov'..i..'.x',i == 0 and screenWidth or -screenWidth*0.5)
end

createInstance('povBF','objects.Character',{1320,20,'bf_pov',true})
setObjectOrder('povBF',4)
setObjectCamera('povBF','hud')

createInstance('povISA','objects.Character',{-540,125,'isabella_pov',false})
setObjectOrder('povISA',5)
setObjectCamera('povISA','hud')

setProperty('povBF.color',0)
setProperty('povISA.color',0)
end

function opponentNoteHit(id,dat,ty)
if ty == 'LISNote' then
callMethod('povISA.playAnim',{getProperty('singAnimations['..dat..']'),true})
end
end

function goodNoteHit(id,dat,ty)
if ty == 'LISNote' then
callMethod('povBF.playAnim',{getProperty('singAnimations['..dat..']'),true})
end
end

function onUpdate()

if curStep < 3 then
runHaxeCode([[getVar('bfvid').videoSprite.setGraphicSize(FlxG.width/2,FlxG.height);
getVar('bfvid').videoSprite.updateHitbox();
getVar('bfvid').videoSprite.x = FlxG.width;
getVar('bfvid').videoSprite.y = 0;

getVar('isavid').videoSprite.setGraphicSize(FlxG.width/2,FlxG.height);
getVar('isavid').videoSprite.updateHitbox();
getVar('isavid').videoSprite.x = -FlxG.width*0.5;
getVar('isavid').videoSprite.y = 0;
]])
end
end

function onEvent(n,v1,v2)
if n == 'LIS POV' then
if on == true then
startTween('vi','isavid.videoSprite',{x= -screenWidth*0.5},0.45,{ease = 'circOut'})
startTween('vvi','bfvid.videoSprite',{x= screenWidth},0.45,{ease = 'circOut'})
startTween('vvvi','pov1',{x= -screenWidth*0.5},0.45,{ease = 'circOut'})
startTween('vvvvi','pov0',{x= screenWidth},0.45,{ease = 'circOut'})
startTween('vvvvvi','povISA',{x= -540},0.45,{ease = 'circOut'})
startTween('vvvvvvi','povBF',{x= 1320},0.45,{ease = 'circOut'})
on = false
else
startTween('vi','isavid.videoSprite',{x= 0},0.34,{ease = 'circIn'})
startTween('vvi','bfvid.videoSprite',{x= screenWidth*0.5},0.34,{ease = 'circIn'})
startTween('vvvi','pov1',{x= 0},0.34,{ease = 'circIn'})
startTween('vvvvi','pov0',{x= screenWidth*0.5},0.34,{ease = 'circIn'})
startTween('vvvvvi','povISA',{x= 100},0.34,{ease = 'circIn'})
startTween('vvvvvvi','povBF',{x= 680},0.34,{ease = 'circIn'})
on = true
runTimer('cin',0.4)
end
end
end

function onTimerCompleted(t)
if t == 'cin' then
setProperty('pov0.alpha',0)
setProperty('pov1.alpha',0)
setProperty('povBF.color',-1)
setProperty('povISA.color',-1)
end
end