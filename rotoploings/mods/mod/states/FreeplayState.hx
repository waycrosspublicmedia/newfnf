import backend.StateManager;
import backend.Highscore;
import backend.Song;
import backend.Difficulty;
import backend.WeekData;
import haxe.Json;
import sys.io.File;
import lime.app.Application;

var canciones:Array<String> = ["123", "Boat", "Rat-and-roll", "Oye", "Tag-tag-tag-sahur", "Funkin-day", "Sound-on", "Wfoids", "Game-theft", "Mongolovich-Agryx-Mix", "Paw-star", "Davicancion", "Leadership", "Nicotine-circuit", "Posser", "Anywhere-but-with-you", "Potaxio", "Granite", "Sprout", "Cyberslop"];
var carajitos = [];
var cursel = 0;

var sel = false;
var black:FlxSprite;
var box:FlxSprite;
var carajitoaaaa:FlxSprite;

var title:FlxText;
var score:FlxText;
var penter:FlxText;
var credits:FlxText;

var lerpScore:Int = 0;

var pepy = 0;

function create(state) {
    PlayState.isStoryMode = false;
    PlayState.storyDifficulty = "hard";
    Difficulty.list = ['Hard'];

    var fondo:FlxSprite = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.WHITE);
    add(fondo);

    var t:FlxText = new FlxText(0, 0, 0, "CATCH EM' ALL", 32);
	t.setFormat(Paths.font("SpecialElite.ttf"), 32, FlxColor.BLACK, "center");
    t.screenCenter(0x01);
    add(t);
    FlxTween.tween(t, {alpha: 0}, 1, {type: FlxTween.PINGPONG});

    black = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.BLACK);
    black.alpha = 0.5;
    black.visible = false;
    add(black);

    for (i in 0...canciones.length){
        var carajito = new FlxSprite(FlxG.random.int(0, FlxG.width - 100), FlxG.random.int(0, FlxG.height - 100)).loadGraphic(Paths.image("freeplay/" + canciones[i].toLowerCase()));
        carajito.scale.set(0.25, 0.25);

        carajito.updateHitbox();
        add(carajito);

        if (Highscore.getScore(canciones[i], "hard") == 0) carajito.color = FlxColor.BLACK;
        if (pepy == 1) carajito.color = FlxColor.WHITE;
        carajitos.push(carajito);
    }

    carajitoaaaa = new FlxSprite();
    carajitoaaaa.visible = false;
    add(carajitoaaaa);

    box = new FlxSprite(600, 50).makeGraphic(650, 650, FlxColor.BLACK);
    box.visible = false;
    add(box);

    title = new FlxText(FlxG.width - 628, 53, 0, "test", 0);
	title.setFormat(Paths.font("Arial.ttf"), 70, FlxColor.WHITE, "left");
    title.visible = false;
    add(title);

    penter = new FlxText(FlxG.width - 330, FlxG.height - 97, 0, "Press Enter", 0);
	penter.setFormat(Paths.font("Arial.ttf"), 40, FlxColor.WHITE, "left");
    penter.visible = false;
    add(penter);

    credits = new FlxText(670, 148, 0, "", 0);
	credits.setFormat(Paths.font("Arial.ttf"), 40, FlxColor.WHITE, "left");
    credits.visible = false;
    add(credits);

    score = new FlxText(670, credits.height + 143, 0, "0", 0);
	score.setFormat(Paths.font("Arial.ttf"), 40, FlxColor.WHITE, "left");
    score.visible = false;
    add(score);

    for (i in carajitos)
    {
        i.velocity.x = FlxG.random.int(-250, 250);
        i.velocity.y = FlxG.random.int(-250, 250);
    }

    if (FlxG.sound.music == null || !FlxG.sound.music.playing) FlxG.sound.playMusic(Paths.music('freakyMenu'), 1);
}

var el:Float;

function update(elapsed:Float)
{
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas / Freeplay";
    if (FlxG.keys.justPressed.R) StateManager.switchState('FreeplayState');

    if(controls.BACK)
    {
        if(sel)
        {
            songselkill();
            sel = false;
        }
        else
            StateManager.switchState('MainMenuState');
    }

    if (FlxG.keys.justPressed.SEVEN)
    {
        StateManager.switchState('editors.ChartingState');
    }

    for (i in carajitos)
    {
        if (i.x >= FlxG.width - 150) i.velocity.x = FlxG.random.int(-100, -150);
        if (i.x <= 0) i.velocity.x = FlxG.random.int(100, 150);

        if (i.y >= FlxG.height - 150) i.velocity.y = FlxG.random.int(-100, -150);
        if (i.y <= 0) i.velocity.y = FlxG.random.int(100, 150);
    }

    if (sel == false){
        for (i in 0...carajitos.length){

            var carajito = carajitos[i];

            if (FlxG.mouse.overlaps(carajito) && FlxG.mouse.justPressed)
            {
                lerpScore = 0;
                cursel = i;
                trace(cursel);
                sel = true;
                songSel();
            }
        }
    }else{ songselup(); }

    el = elapsed;
}

function songSel()
{
    black.visible = true;
    carajitoaaaa.loadGraphic(Paths.image("freeplay/"+ canciones[cursel]));
    carajitoaaaa.visible = true;
    carajitoaaaa.screenCenter().x -= 350;

    carajitoaaaa.updateHitbox();
    carajitoaaaa.angle = -10;
    FlxTween.tween(carajitoaaaa, {angle: 0}, 0.2);

    if(FileSystem.exists(Paths.modsJson(canciones[cursel] + "/credits")))
    {
        var songData = Json.parse(File.getContent(Paths.modsJson(canciones[cursel] + "/credits")));
        credits.text = songData.desc + "\n\n" + songData.credits;
    }

    if (Highscore.getScore(canciones[cursel], "hard") == 0) 
    {
        carajitoaaaa.color = FlxColor.BLACK; 
        title.text = "???";
    } 
    else {
        score.visible = true;
        carajitoaaaa.color = FlxColor.WHITE; 
        title.text = canciones[cursel];
    }
    if (pepy == 1) {
        score.visible = true;
        carajitoaaaa.color = FlxColor.WHITE; 
        title.text = canciones[cursel];
    }
    title.visible = true;

    box.visible = true;

    penter.visible = true;

    credits.visible = true;

    credits.updateHitbox();
    score.y = credits.y + credits.height;
}

function songselkill(){
    box.visible = false;
    black.visible = false;
    carajitoaaaa.visible = false;
    title.visible = false;
    penter.visible = false;
    credits.visible = false;
    score.visible = false;
}

var ss = 0;

function songselup(){
    if (FlxG.mouse.overlaps(carajitoaaaa) && FlxG.mouse.justPressed)
    {
        if (ss == 0 && carajitoaaaa.angle == 0) {carajitoaaaa.angle = -10; ss = 1;}
        if (ss == 1 && carajitoaaaa.angle == 0) {carajitoaaaa.angle = 10; ss = 0;}

        FlxTween.tween(carajitoaaaa, {angle: 0}, 0.2);
    }

    if (title.text.length > 21){
        title.size = 1;

        title.text = "mongolovich\nagryx-mix";
    }

    if (title.text.length > 11){
        title.size = 53;
    }

    if (title.text.length < 13){
        title.size = 70;
    }

    lerpScore = Math.floor(FlxMath.lerp(Highscore.getScore(canciones[cursel], "hard"), lerpScore, Math.exp(-el * 24)));
    score.text = "score: "+lerpScore;

    if (controls.ACCEPT){
        Song.loadFromJson(canciones[cursel]+"-hard", canciones[cursel]);
	    StateManager.switchState("PlayState");
    }
}