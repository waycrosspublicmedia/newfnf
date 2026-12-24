function onCreatePost()
	local scale = 1

	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is the note it is
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Block' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'blocknote'); --Change texture
			scaleObject('unspawnNotes['..i..']', scale, (not getProperty('unspawnNotes['..i..'].isSustainNote') and scale or getProperty('unspawnNotes['..i..'].scale.y')), false)

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false);
			end
		end
	end
end

function onSpawnNote()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is the note it is
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Block' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'blocknote'); --Change texture
			scaleObject('unspawnNotes['..i..']', scale, (not getProperty('unspawnNotes['..i..'].isSustainNote') and scale or getProperty('unspawnNotes['..i..'].scale.y')), false)
		end
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if noteType ~= 'Block' then return end

	callOnLuas('onEnemyATK', {'basic', false})
end

function noteMiss(id, direction, noteType, isSustainNote)
	if noteType ~= 'Block' then return end

	callOnLuas('onEnemyATK', {'basic', false})
end