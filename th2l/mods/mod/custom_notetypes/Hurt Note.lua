function onCreate()
	scale = .1

	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is the note it is
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Hurt Note' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'mine'); --Change texture
			setPropertyFromGroup('unspawnNotes', i, 'scale.x', scale)
			--scaleObject('unspawnNotes['..i..']', scale, false)

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
			end
		end
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote)

	if getVar('stopGame') or noteType ~= 'Hurt Note' then return end

	callOnLuas('onEnemyATK', {'basic', true})
end