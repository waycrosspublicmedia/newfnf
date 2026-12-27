function onCreate()
    for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'ScriptNote' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'GlitchNOTE_assets') --Add textures
		end
	end
end

function onCreate()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup("unspawnNotes", i, "noteType") == "ScriptNote" then
			setPropertyFromGroup("unspawnNotes", i, "animSuffix", getPropertyFromGroup("unspawnNotes", i, "mustPress") and "-alt" or "-alt")
		end
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if noteType == 'ScriptNote' then
		health = getProperty('health')
			if getProperty('health') > 0.1 then
				setProperty('health', health- 0.05);
		end
	end
end