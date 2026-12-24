import flixel.tweens.FlxEase;
import flixel.text.FlxTextBorderStyle;
import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxGradient;
import openfl.display.BlendMode;

using StringTools;

var creditsTxt:String = '';
var credits:FlxText;
importScript('data/scripts/HandyDandy');
function create(){
	bg = FlxGradient.createGradientFlxSprite(Math.round(FlxG.width), 720, [0xFFffbd4a, 0xFFff9e1f], 1, 90, true);
	bg.scrollFactor.set();
	add(bg);

    underlay = new FlxSprite();
    underlay.makeGraphic(740, 10000, FlxColor.BLACK);
    underlay.screenCenter(FlxAxes.X);
    underlay.alpha = 0.4;
    insert(3,underlay);

    pattern = new FlxBackdrop(Paths.image('pattern'), FlxAxes.XY);
    pattern.velocity.x = 20;
    pattern.velocity.y = 20;
    pattern.alpha = 0.3;
    pattern.blend = BlendMode.MULTIPLY;
	insert(2, pattern);
	pattern.x = 500;
	pattern.y = 80;
	pattern.scale.set(1.1,1.1);
  
    CoolUtil.playMusic(Paths.music("breakfast-credits"), false, 2, true, 100);
    creditsTxt = Assets.getText(Paths.txt('nermalcredits'));
    
    if(creditsTxt.contains("#enter"))
        creditsTxt = creditsTxt.replace("#enter", '\n');

    credits = new FlxText(0, 725); //725
    credits.text = creditsTxt;
    credits.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, "center");
    credits.screenCenter(FlxAxes.X);
    credits.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    credits.borderSize = 3;
    add(credits);
    HandyDandy.watch(credits);
    FlxTween.tween(credits, {y: -credits.height}, 30, {ease:FlxEase.linear});

    penkaru = new FunkinSprite(0, -300).loadGraphic(Paths.image((FlxG.random.int(0, 1) == 1 ? "nermalgame" : 'nermalkaru')));
	penkaru.screenCenter(FlxAxes.X);
    penkaru.alpha = 0;
    penkaru.scale.set(0.3,0.3);
	add(penkaru);

    back = new FlxText(1020, 10); 
    back.text = "Esc to go back";
    back.setFormat(Paths.font("vcr.ttf"), 30, FlxColor.WHITE, "center");
    back.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    back.borderSize = 2.5;
    add(back);

    heads = new FunkinSprite(0, 470).loadGraphic(Paths.image('menus/credits/heads'));
    heads.scale.set(0.6,0.6);
    heads.antialiasing = false;
    heads.screenCenter(FlxAxes.X);
    add(heads);

    new FlxTimer().start(30, function(tmr:FlxTimer) {
    FlxTween.tween(penkaru, {alpha: 1}, 0.5);
    });
}

function update(elapsed:Float) {
    if (controls.BACK)
		FlxG.switchState(new MainMenuState());
}