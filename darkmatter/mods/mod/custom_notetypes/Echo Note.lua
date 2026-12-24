function onCreatePost()
for i = 0,getProperty('unspawnNotes.length') do
if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'Hide Opponent' then
setPropertyFromGroup('unspawnNotes',i,'visible',false)
end
end
end
ti = 0
function opponentNoteHit(id,dir,type)
if type == 'Echo Note' then
doGost('dad',getProperty('dad.animation.curAnim.name'))
runTimer('dadEcho',crochet*0.00025,4)
end
end
function goodNoteHit(id,dir,type)
if type == 'Echo Note' then
doGost('boyfriend',getProperty('boyfriend.animation.curAnim.name'))
runTimer('boyfriendEcho',crochet*0.00025,4)
end
end

function onTimerCompleted(t)
if t == 'dadEcho' then
doGost('dad',getProperty('dad.animation.curAnim.name'))
end
if t == 'boyfriendEcho' then
doGost('boyfriend',getProperty('boyfriend.animation.curAnim.name'))
end
end

function doGost(char,anim) ti = ti +1
tag = 'ghost'..char..ti
setProperty('ghost'..char..(ti-1)..'.visible',false)
name = getProperty(char..'.curCharacter')
x = getProperty(char..'.x')
y = getProperty(char..'.y')
play = getProperty(char..'.isPlayer')
createInstance(tag,'objects.Character',{x,y,name,play})
addInstance(tag)
setProperty(tag..'.alpha',0.6)
setBlendMode(tag,'add')
callMethod(tag..'.playAnim',{anim})
startTween(tag,tag,{x= x +(play and 80 or -80),alpha = 0},0.75)
end

function getCharCol(na)
arr = getProperty(na..'.healthColorArray')

return math.min(255,arr[1]+50)*4^8+math.min(255,arr[2]+50)*4^4+math.min(255,arr[3]+50)
end