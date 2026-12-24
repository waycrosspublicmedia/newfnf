import flixel.group.FlxGroup;
import flixel.util.FlxGradient;
import openfl.display.BlendMode;
import flixel.input.gamepad.FlxGamepad;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import flixel.util.typeLimit.OneOfTwo;
import flixel.text.FlxTextBorderStyle;
import funkin.backend.MusicBeatGroup;
import flixel.addons.display.FlxBackdrop;
import funkin.backend.MusicBeatState;
import funkin.backend.utils.XMLUtil;
import haxe.xml.Access;
import openfl.Assets;
import funkin.backend.utils.CoolUtil.CoolSfx;
using StringTools;
importScript('data/scripts/HandyDandy');
//lol recode of title state 
var curWacky:Array<String> = [];
var blackScreen:FlxSprite;
var textGrp:FlxGroup;
var logo:FlxSprite;
function create(){
    // Show the title immediately on web, without a blank credits interstitial.
    CoolUtil.playMenuSong();
    titleInitialized=true;
    curWacky = FlxG.random.getObject(getIntroText());
    if(!titleInitialized){
        CoolUtil.playMenuSong();
        MusicBeatState.skipTransIn = true;
    }
    textGrp = new FlxGroup();

	bg = FlxGradient.createGradientFlxSprite(Math.round(FlxG.width), 720, [0xFFb289d9, 0xFF7d60bd], 1, 90, true);
	bg.scrollFactor.set();
	add(bg);

        pattern = new FlxBackdrop(Paths.image('pattern'), FlxAxes.XY);
        pattern.velocity.x = 20;
        pattern.velocity.y = 20;
        pattern.blend = BlendMode.MULTIPLY;
        pattern.alpha = 0.2;
	insert(2, pattern);
	pattern.x = 500;
	pattern.y = 80;
	pattern.scale.set(1.1,1.1);

    enterText = new FlxText(0, 650, 900, "PRESS ENTER TO PLAY");
    enterText.screenCenter(FlxAxes.X);
	enterText.setFormat(Paths.font('vcr.ttf'), 50, FlxColor.WHITE, "center");
	enterText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	enterText.borderSize = 3;
	add(enterText);

    logo = new FlxSprite(0,15);
    logo.frames = Paths.getSparrowAtlas('logonermal');
    logo.animation.addByPrefix('anim', 'logo bumin', 24, false);
    logo.scale.set(0.5,0.5);
    logo.updateHitbox();
    logo.antialiasing = false;
    logo.screenCenter(FlxAxes.X);
    add(logo);

    nermal = new FunkinSprite(400, 310).loadGraphic(Paths.image('menus/title/nermal'));
    nermal.frames = Paths.getSparrowAtlas('menus/title/nermal');
    nermal.animation.addByPrefix('nermal', 'nermal', 24, true);
    nermal.scale.set(0.5,0.5);
    nermal.antialiasing = false;
    nermal.animation.play('nermal');
    add(nermal);

    garfield = new FunkinSprite(630, 390).loadGraphic(Paths.image('menus/title/garfield'));
    garfield.frames = Paths.getSparrowAtlas('menus/title/garfield');
    garfield.animation.addByPrefix('garfield', 'garfield', 24, true);
    garfield.scale.set(0.5,0.5);
    garfield.antialiasing = false;
    garfield.animation.play('garfield');
    add(garfield);

    odie = new FunkinSprite(200, 235).loadGraphic(Paths.image('menus/title/odie'));
    odie.frames = Paths.getSparrowAtlas('menus/title/odie');
    odie.animation.addByPrefix('odie', 'odie', 24, true);
    odie.scale.set(0.5,0.5);
    odie.antialiasing = false;
    odie.animation.play('odie');
    add(odie);

    yarn = new FunkinSprite(200, -80).loadGraphic(Paths.image('menus/title/yarn'));
    yarn.scale.set(0.8,0.8);
    yarn.antialiasing = false;
    yarn.screenCenter(FlxAxes.X);
    add(yarn);

    if(titleInitialized) return;

    blackScreen = new FlxSprite();
    blackScreen.makeSolid(FlxG.width, FlxG.height, 0xFF000000);
    add(blackScreen);
    add(textGrp);
    Conductor.changeBPM(102);
}

var transitioning:Bool = false;

function update(elapsed:Float){
    var pressedEnter:Bool = FlxG.keys.justPressed.ENTER;

    if(pressedEnter){
        if(transitioning && titleInitialized)
        {
            FlxG.camera.stopFX();
            goToMainMenu(false);
        }
        else if(!transitioning && titleInitialized)
            pressEnter();
        else if(!titleInitialized)
            skipIntro();
    }
}

function goToMainMenu(force = true){
    FlxG.switchState(new MainMenuState());
}

function pressEnter(){
    FlxG.camera.flash(FlxColor.WHITE, 1);
    CoolUtil.playMenuSFX(CoolSfx.CONFIRM, 0.7);
    transitioning = true;
    new FlxTimer().start(2, (_) -> goToMainMenu(false));
}

function skipIntro(){
    if(!titleInitialized){
        remove(textGrp);
        remove(blackScreen);
        FlxG.camera.flash(FlxColor.WHITE, 2);
        titleInitialized = true;
    }
}

function getIntroText(){
    var fullText:String = Assets.getText(Paths.txt('titlescreen/introText'));
    var firstArray:Array<String> = fullText.split('\n');
    var swagGoodArray:Array<Array<String>> = [];
    for(i in firstArray)
        swagGoodArray.push(i.split('--'));
    return swagGoodArray;
}

function createText(textArray:Array<String>){
    for(i => text in textArray){
        if(text == "" || text == null) continue;
        var txt:Alphabet = new Alphabet(0, 0, text, "bold");
        txt.screenCenter(FlxAxes.X);
        txt.y += (i * 60) + 200;
        textGrp.add(txt);
    }
}

function addMoreText(text:String){
    var moreText = new Alphabet(0, (textGrp.length * 60) + 200, text, "bold");
    moreText.screenCenter(FlxAxes.X);
    textGrp.add(moreText);
}

function destroyText(){
    while (textGrp.members.length > 0){
        //textGrp.members[0].destroy();
        textGrp.remove(textGrp.members[0], true);
    }
}

function beatHit(curBeat:Int){
    logo.animation.play('anim', true);
    if(titleInitialized) return;

    switch(curBeat){
        case 1: createText(['Team Bloopy', 'and', 'other awesome people']);
        case 3: addMoreText('present');
        case 4: destroyText();
        case 5: createText(["It's been a long time!"]);
        case 7: destroyText();
        case 8: createText([curWacky[0]]);
        case 10: addMoreText(curWacky[1]);
        case 11: destroyText();
        case 12: createText(['Nermal']);
        case 13: addMoreText('Nermal');
        case 14: addMoreText("Nermallin'");
        case 15: skipIntro();
    }
}