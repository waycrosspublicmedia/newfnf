function postCreate() {
	if (FlxG.save.data.regularMouse) {
		FlxG.mouse.useSystemCursor = true;
	} else {
		var daCursor = Assets.getBitmapData(Paths.image('cursor'));
		FlxG.mouse.load(daCursor, 0.2);
		FlxG.mouse.useSystemCursor = false;
	}
	new FlxTimer().start(0.001, function(_:FlxTimer) {
		if (!titleInitialized) {
			trace("works");
			FlxG.switchState(new ModState('nermal/Bloop', {
				onClose: function() {
					FlxG.switchState(new ModState('nermal/TitleState'));
				}
			}));
		} else
			FlxG.switchState(new ModState('nermal/TitleState'));
	});
}
