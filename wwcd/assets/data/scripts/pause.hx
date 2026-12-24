import flixel.addons.display.FlxBackdrop;
import funkin.savedata.FunkinSave;
import funkin.options.OptionsMenu;
import funkin.menus.StoryMenuState;

var bgTile:FlxBackdrop;
var pauseCam = new FlxCamera();
var centerBox:FlxSprite;
var menuItems:FlxGroup;
var pointerThing:FlxText;
var menuOptions:Array<String> = ['resume', 'restart', 'options', 'quit'];
var curSelected:Int = 0;

function create(e) {
    if (PlayState.chartingMode) {
		trace("what is this diddyblud doing in the chart editor");
		return;
    }
	e.cancel();

	FlxG.cameras.add(pauseCam, false).bgColor = 0;
	cameras = [pauseCam];
	pauseCam.alpha = 1;
	pauseCam.zoom = 1;

	FlxG.sound.music.pause();

	blackScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    blackScreen.alpha = 0.7;
    add(blackScreen);



	bgTile = new FlxBackdrop(Paths.image("menu/menuPattern"));
	bgTile.velocity.set(30, 20);
	bgTile.scale.set(2,2);
	bgTile.alpha = 0.2;
	bgTile.antialiasing = true;
	bgTile.scrollFactor.set(0.3, 0.3);
    bgTile.color = 0xFF3C59FF;// WAS TRYING TO CODE CUSTOM COLORS FOR EACH SONG BUT IT STOPPED WORKING RANDOMLY AND PISSED ME OFF SO ILL DO IT LATER.
	add(bgTile);

	centerBox = new FlxSprite().makeGraphic(500, FlxG.height, FlxColor.BLACK);
	centerBox.screenCenter();
	add(centerBox);


    pausedText = new FlxSprite(centerBox, centerBox.width);
    pausedText.x = centerBox.x -33;
    pausedText.y = 10;
    pausedText.scale.set(0.8, 0.8); 
    pausedText.loadGraphic(Paths.image('menu/pauseText'));
    pausedText.antialiasing = true;
    add(pausedText);

	var songText = new FlxText(0, pausedText.y + 143, centerBox.width, null, 50);
	songText.setFormat(Paths.font("mdp.ttf"), 50, 0xFFF7F1DF, "center");
    songText.antialiasing = true;
	songText.x = centerBox.x;

    if (FunkinSave.getSongHighscore(PlayState.instance.curSong, 'hard').score != 0) {
        songText.text = PlayState.SONG.meta.displayName;
    } else {
        songText.text = "???";
    }

	add(songText);

    var composer = PlayState.SONG.meta.customValues.composer;
    var chart = PlayState.SONG.meta.customValues.chart;

	var goofyAhhText = new FlxText(0, songText.y + 67, centerBox.width, 'Composer: '+ composer + '\nChart: '+ chart, 20);
	goofyAhhText.setFormat(Paths.font("mdp.ttf"), 20, 0xFFA39A7E, "center");
	goofyAhhText.x = centerBox.x;
    goofyAhhText.antialiasing = true;

	if (PlayState.instance.curSong == "to you"){
		goofyAhhText.text = 'Composer: '+ composer + '\nChart: '+ chart +'\nthis songs isnt canon!!!';
	}

	add(goofyAhhText);



	menuItems = new FlxGroup();
	add(menuItems);

	for (i in 0...menuOptions.length) {
		var optionText = new FlxText(0, centerBox.y + 320 + (i * 90), centerBox.width, menuOptions[i], 40);
		optionText.setFormat(Paths.font("mdp.ttf"), 40, 0xFFF7F1DF, "center");
		optionText.x = centerBox.x;
        optionText.antialiasing = true;
		optionText.ID = i;
		menuItems.add(optionText);
	}

	pointerThing = new FlxSprite(centerBox, centerBox.width);
	pointerThing.loadGraphic(Paths.image('menu/pausePointer'));
	pointerThing.antialiasing = true;
	add(pointerThing);

	changeSelection(0);
}

function update(e) {
    if (PlayState.chartingMode) {
		return;
    }

	if (controls.UP_P) changeSelection(-1);

	if (controls.DOWN_P) changeSelection(1);

    if (FlxG.mouse.wheel > 0) changeSelection(-1);
    if (FlxG.mouse.wheel < 0) changeSelection(1);

	var tap = web.TouchControls.takeTap(FlxG.state.subState);
	if (tap != null) { // tap a row to choose it
		for (item in menuItems.members)
			if (tap.x >= centerBox.x && tap.x < centerBox.x + centerBox.width && tap.y >= item.y - 15 && tap.y < item.y + 75) {
				if (item.ID != curSelected) changeSelection(item.ID - curSelected);
				selectOption();
				return;
			}
		return;
	}
	if (controls.ACCEPT || (FlxG.mouse.justPressed && !web.TouchControls.touchMode())) selectOption();

	if (controls.BACK) resumeGame();
}

function changeSelection(change:Int = 0) {
    var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
    sound.pitch = FlxG.random.float(0.8, 1.2);
    sound.volume = 0.7;
	curSelected += change;

	if (curSelected < 0)
		curSelected = menuOptions.length - 1;
	if (curSelected >= menuOptions.length)
		curSelected = 0;



	for (item in menuItems.members) {
        FlxTween.cancelTweensOf(item.scale);

        if (item.ID == curSelected) {
            item.color = 0xFFF9CF51;
            FlxTween.tween(item.scale, {x: 1.5, y: 1.5}, 0.2, {ease: FlxEase.expoOut});
        } else {
            item.color = 0xFFF7F1DF;
            FlxTween.tween(item.scale, {x: 1.2, y: 1.2}, 0.2, {ease: FlxEase.expoOut});
        }
    }

	if (curSelected == 0) {
		omegaSigmaXToTweenTo = menuItems.members[curSelected].width -20;
	} else if (curSelected == 1) {
		omegaSigmaXToTweenTo = menuItems.members[curSelected].width -30;
	} else if (curSelected == 2) {
		omegaSigmaXToTweenTo = menuItems.members[curSelected].width -30;
	} else if (curSelected == 3) {
		omegaSigmaXToTweenTo = menuItems.members[curSelected].width +20;
	}
	

    FlxTween.cancelTweensOf(pointerThing);
	FlxTween.tween(pointerThing, {x: omegaSigmaXToTweenTo ,y: menuItems.members[curSelected].y+5}, 0.2, {ease: FlxEase.expoOut});
	pointerThing.x = centerBox.x + 100;
}

function selectOption() {
	switch (menuOptions[curSelected]) {
		case 'resume':
			resumeGame();
		case 'restart':
			FlxG.resetState();
		case 'options':
			FlxG.switchState(new OptionsMenu((_) -> FlxG.switchState(new PlayState())));
		case 'quit':
                CoolUtil.playMenuSong();
                FlxG.switchState(PlayState.isStoryMode ? new StoryMenuState() : new FreeplayState());
	}
}

function resumeGame() {
	FlxG.sound.music.play();
	close();
}
