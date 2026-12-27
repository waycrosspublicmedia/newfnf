var data = {enabled: false, strumline: -1};

function onEvent(_)
	if (_.event.name == 'Duet Anims')
		data = {enabled: _.event.params[1], strumline: _.event.params[0]};

function onNoteHit(e)
	if (data.enabled && strumLines.members.indexOf(e.note.strumLine) == data.strumline)
		e.animSuffix = '-duet';