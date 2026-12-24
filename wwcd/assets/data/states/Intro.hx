import funkin.backend.MusicBeatState;
import flixel.util.FlxColor;
import flixel.text.FlxText;
import flixel.text.FlxTextFormat;
import flixel.text.FlxTextBorderStyle;
import funkin.backend.system.framerate.Framerate;

var RJP:FunkinSprite;
var theJohnHimslef:FlxSprite = new FlxSprite();
var textTop:FlxText;
var textBottom:FlxText;

function create() {
    Framerate.instance.visible = false;
    Framerate.debugMode = 0;
    FlxG.mouse.useSystemCursor = false;
    FlxG.mouse.load(Assets.getBitmapData(Paths.image("cursor")), 0.5);

    CoolUtil.playMenuSong();
    FlxG.sound.music.volume = 0;
    
	RJP = new FunkinSprite().loadGraphic(Paths.image('intro/backcircle'));
    RJP.screenCenter();
    RJP.antialiasing = true;
	RJP.scale.set(0.75, 0.75);
    add(RJP);

    theJohnHimslef.frames = Paths.getSparrowAtlas("intro/JohnnyAnimate"); 
    theJohnHimslef.animation.addByPrefix("yay", "rainbow john", 24, true);
    theJohnHimslef.x = 220;
    theJohnHimslef.y = 115;
    theJohnHimslef.antialiasing = true;
	theJohnHimslef.scale.set(0.75, 0.75);
    add(theJohnHimslef);

	mdpLogo = new FunkinSprite().loadGraphic(Paths.image('intro/mdpEnglishLogo'));
    mdpLogo.screenCenter();
    mdpLogo.alpha = 0;
    mdpLogo.antialiasing = true;
	mdpLogo.scale.set(0.26, 0.26);
    add(mdpLogo);

	modLogoHaha = new FunkinSprite().loadGraphic(Paths.image('intro/logoOld'));
    modLogoHaha.screenCenter();
    modLogoHaha.alpha = 0;
    modLogoHaha.antialiasing = true;
	modLogoHaha.scale.set(1,1);
    add(modLogoHaha);

	textTop = new FlxText(0, 200, FlxG.width, "based on:", 140);
	textTop.screenCenter();
    textTop.y = 70;
    textTop.setFormat(Paths.font("MDP.ttf"), 50, FlxColor.WHITE, "center");
    textTop.borderStyle = FlxTextBorderStyle.OUTLINE;
    textTop.borderColor = FlxColor.BLACK; 
    textTop.borderSize = 1.7;
	textTop.alpha = 0;
    textTop.antialiasing = true;
    add(textTop);

    blackScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    blackScreen.alpha = 1;
    add(blackScreen);

}


function beatHit(curBeat) {
    switch (curBeat) {
        case 1:
			fadeThing(blackScreen, 0, 0.4);
            FlxG.sound.play(Paths.sound("menu/johnJingle"));
            theJohnHimslef.animation.play("yay");
		case 5:
			fadeThing(blackScreen, 1, 0.67);
		case 6:
            theJohnHimslef.visible = false;
            RJP.visible = false;
            blackScreen.visible = false;
			fadeThing(textTop, 1, 0.67);
        case 8:
            FlxG.sound.play(Paths.sound("menu/mdpJingle"));
            fadeThing(mdpLogo, 1, 0.2);
		case 12:
			fadeThing(textTop, 0, 0.67);
            fadeThing(mdpLogo, 0, 0.67);
        case 14:
            //fadeThing(modLogoHaha, 1, 1);
        case 17:
            //fadeThing(modLogoHaha, 0, 1);
		case 15:
        	FlxG.switchState(new MainMenuState());
            FlxG.sound.music.volume = 1;
    }
}

function fadeThing(a, b, c){
	FlxTween.tween(a, {alpha: b}, c, {ease:FlxEase.cubeOut});
}



function update(elapsed:Float) {
    if (controls.ACCEPT ) {
        FlxG.switchState(new MainMenuState());
        FlxG.sound.music.volume = 1;
    }
}