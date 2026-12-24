function postCreate() {
	topBar = new FlxSprite(0, -350);
	topBar.makeGraphic(1280, 350, FlxColor.BLACK);
	topBar.cameras = [camHUD];
   insert(members.indexOf(hudSprite), topBar);

	bottomBar = new FlxSprite(0, 720);
	bottomBar.makeGraphic(1280, 350, FlxColor.BLACK);
	bottomBar.cameras = [camHUD];
   insert(members.indexOf(hudSprite), bottomBar);

	topY = topBar.y;
	bottomY = bottomBar.y;
}

function onEvent(e:EventGameEvent){
   if (e.event.name == "CinematicBars"){
		FlxTween.tween(topBar, {y: topY + e.event.params[1] * 2}, e.event.params[0], {ease:FlxEase.quintOut});
		FlxTween.tween(bottomBar, {y: bottomY - e.event.params[1] * 2}, e.event.params[0], {ease:FlxEase.quintOut});	
   }
}