function onCreatePost()
for i = 0,getProperty('unspawnNotes.length') do
if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'Midsummer Isa Note' then
setPropertyFromGroup('unspawnNotes',i,'visible',false)
setPropertyFromGroup('unspawnNotes',i,'gfNote',true)
end
end
end

function opponentNoteHit(id,dir,type)
if type == 'Midsummer Isa Note' then
callMethod('opponentStrums.members['..dir..'].playAnim',{'static'})
end
end