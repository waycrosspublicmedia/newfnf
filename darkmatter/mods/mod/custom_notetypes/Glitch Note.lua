glitched = {false,false,false,false}
function onCreatePost()
for i = 0,getProperty('unspawnNotes.length') do
if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'Glitch Note' then
setPropertyFromGroup('unspawnNotes',i,'texture','noteTextures/GlitchNOTE_assets')
setPropertyFromGroup('unspawnNotes',i,'ignoreNote',true)
setPropertyFromGroup('unspawnNotes',i,'hitCausesMiss',true)
end
end
end

function noteMiss(id,data,typ)
if typ == 'Glitch Note' then
setProperty('strumsBlocked['..data..']',true)
setPropertyFromGroup('playerStrums',data,'color',-10066330)
callMethod('opponentStrums.members['..data..'].playAnim',{'static'})
runTimer('strumUnglitch'..data,getRandomFloat(2.5,7))
end
end

function onTimerCompleted(tag)
if tag:sub(0,13) == 'strumUnglitch' then
data = tag:sub(14)
setProperty('strumsBlocked['..data..']',false)
setPropertyFromGroup('playerStrums',data,'color',-1)
end
end