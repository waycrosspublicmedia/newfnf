function onCreatePost()
for i = 0,getProperty('unspawnNotes.length') do
if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'Hide Opponent' then
setPropertyFromGroup('unspawnNotes',i,'visible',false)
end
end
end

function opponentNoteHit(id,dir,type)
if type == 'Hide Opponent' then
callMethod('opponentStrums.members['..dir..'].playAnim',{'static'})
end
end