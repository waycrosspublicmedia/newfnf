function onCreate()
	local scale = 1

	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is the note it is
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Mine' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'mine'); --Change texture
			scaleObject('unspawnNotes['..i..']', scale, (not getProperty('unspawnNotes['..i..'].isSustainNote') and scale or getProperty('unspawnNotes['..i..'].scale.y')), false)

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
			end
		end
	end
end