function onCameraMove(event) {
	if (StringTools.startsWith(strumLines.members[curCameraTarget].characters[0].getAnimName(), 'sing')) {
		var direction:String = StringTools.replace(strumLines.members[curCameraTarget].characters[0].getAnimName(), 'sing', '').toLowerCase();

		var value:Float = 20 * (2 - defaultCamZoom);
		if (StringTools.contains(direction, 'left'))
			event.position.x -= value;
		if (StringTools.contains(direction, 'down'))
			event.position.y += value;
		if (StringTools.contains(direction, 'up'))
			event.position.y -= value;
		if (StringTools.contains(direction, 'right'))
			event.position.x += value;
	}
}