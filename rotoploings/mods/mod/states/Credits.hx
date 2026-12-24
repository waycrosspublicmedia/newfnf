import backend.StateManager;
import lime.app.Application;
import haxe.Json;
import flixel.FlxObject;
import flixel.util.FlxGradient;

import flixel.text.FlxTextBorderStyle;

var mojudo1 = [];
var mouseoverlapsing:Bool = false;

var desc:FlxText;
var creditsData;

var camFollow:FlxObject;
var mojon:FlxSprite;
function create(state) {
    FlxG.sound.playMusic(Paths.music("credis"));

    camFollow = new FlxObject(650, 340, 1, 1);
	add(camFollow);

    var fondo:FlxSprite = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.WHITE);
    fondo.scrollFactor.set();
    add(fondo);

    var tx:FlxText = new FlxText(0, 0, 200, "Credits", 32);
	tx.setFormat(Paths.font("SpecialElite.ttf"), 32, FlxColor.BLACK, "center");
    tx.screenCenter(0x01);
    add(tx);
    FlxTween.tween(tx, {alpha: 0}, 1, {type: FlxTween.PINGPONG});

    desc = new FlxText(0, FlxG.height - 50, FlxG.width, "", 32);
	desc.setFormat(Paths.font("SpecialElite.ttf"), 32, FlxColor.BLACK, "center");
    desc.screenCenter(0x01);
    desc.scrollFactor.set();
    add(desc);

    var ggg1:FlxSprite = new FlxSprite().makeGraphic(FlxG.width + 500, 2500, FlxColor.BLACK);
    ggg1.screenCenter(0x01);
    ggg1.y = -3900;
	add(ggg1);

    var ggg:FlxSprite = FlxGradient.createGradientFlxSprite(FlxG.width + 500, 500, [FlxColor.BLACK, 0x0]);
	ggg.screenCenter(0x01);
    ggg.y = -1400;
	add(ggg);

    mojon = new FlxSprite(0, -2000).loadGraphic(Paths.image("w"));
    mojon.screenCenter(0x01);
    add(mojon);

    creditsData = Json.parse(File.getContent(Paths.modsJson("creditos")));

    for (i in 0...creditsData.credits.length){
        var c = i % 4;
        var r = Std.int(i / 4);
        var t:FlxText = new FlxText(50 + c * 320, 130 + r * 100, 0, creditsData.credits[i].name, 50);
	    t.setFormat(Paths.font("SpecialElite.ttf"), 50, FlxColor.BLACK, "center");
        t.updateHitbox();
        add(t);
        mojudo1.push(t);
    }

    desc = new FlxText(0, FlxG.height - 50, FlxG.width, "", 32);
	desc.setFormat(Paths.font("SpecialElite.ttf"), 32, FlxColor.BLACK, "center");
    desc.screenCenter(0x01);
    desc.scrollFactor.set();
    desc.borderSize = 8;
    desc.borderColor = 0xFFFFFFFF;
    desc.borderStyle = FlxTextBorderStyle.OUTLINE;
    add(desc);

    FlxG.camera.follow(camFollow, 0.02);
}

function update(elapsed:Float)
{
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas / Credits";

    if (FlxG.keys.justPressed.R) StateManager.switchState('Credits');

    if(controls.BACK)
    {
        StateManager.switchState('MainMenuState');
    }

    if(FlxG.mouse.wheel != 0)
    {
        camFollow.y -= (FlxG.mouse.wheel * 20);
    }

    if (FlxG.mouse.overlaps(mojon) && FlxG.mouse.justPressed){
        CoolUtil.browserLoad("https://www.youtube.com/watch?v=Hxd9K2KyWgI&feature=youtu.be");
    }

    for (i in 0...mojudo1.length){
        if (FlxG.mouse.overlaps(mojudo1[i])) {
            desc.text = creditsData.credits[i].desc;
            if (FlxG.mouse.justPressed){
                CoolUtil.browserLoad(creditsData.credits[i].link);
            }
        }

        //when haces dos veces la logica para ver bien XDXDXDX: a eso se le llama estrategia XXDXDD .vvvvvvv .-.
        mojudo1[i].color = (FlxG.mouse.overlaps(mojudo1[i])) ? FlxColor.YELLOW : FlxColor.BLACK; 
    }
}