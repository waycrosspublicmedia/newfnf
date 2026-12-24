import funkin.backend.MusicBeatState;
import flixel.text.FlxTextFormat;
import flixel.text.FlxTextFormatMarkerPair;
import funkin.backend.utils.DiscordUtil;

function postCreate() {
	DiscordUtil.changePresenceAdvanced({
		state: "",
		details: "",
		largeImageText: "continue.",
		largeImageKey: "nothing"
	});

	bg = new FlxSprite(0).makeGraphic(200, 200, FlxColor.BLACK);
	bg.scale.set(20, 20);
	add(bg);

	warnTxt = new FlxText(10, 0, 1250, 'NOTE \n\nThe song Continue belongs to the Friday Night Funkin\' mod \nFNF vs. Sonic.EXE, please check out the orignal mod, the offical \nContinue V2 will be great. \n\nTake note of flashing lights and usage of window movement. \nYou can disable both of these in the options. Window movement is simulated\nover a desktop background.', 43, false);
	warnTxt.setFormat(Paths.font("sonic-1-hud-font.otf"), 43, FlxColor.RED, "left");
	warnTxt.scrollFactor.set();
	add(warnTxt);

	enterTxt = new FlxText(700, 550, 0, 'PRESS ENTER TO START', 43, false);
	enterTxt.setFormat(Paths.font("sonic-1-hud-font.otf"), 43, FlxColor.WHITE, "left");
	enterTxt.scrollFactor.set();
	add(enterTxt);

	pendrive = new FlxSprite(-150, 550).loadGraphic(Paths.image('icons/pendrive'));
	pendrive.scale.set(1.5, 1.5);
	add(pendrive);
}

function update() {
	if (controls.ACCEPT || FlxG.mouse.justPressed) {
		FlxG.switchState(new TitleState());
	}
}