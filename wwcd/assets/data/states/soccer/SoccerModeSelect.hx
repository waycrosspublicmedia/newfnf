import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;

var modes = ["Normal", "Super Fast"];

var curSelected = 0;
var modeSprites = [];

function create() {
    bg = new FlxSprite(0,0,Paths.image("soccer/menubg"));
    bg.scale.set(FlxG.width/bg.width, FlxG.width/bg.width);
    bg.screenCenter();
    add(bg);

    var title = new FlxText(0, 50, FlxG.width, "GAME MODES", 54);
    title.setFormat(Paths.font("MDP.ttf"), 54, 0xFF000000, "center");
    add(title);

    for (i in 0...modes.length) {
        var spacing = 400;
        var startX = (FlxG.width / 2) - (spacing / 2);
        
        var spr = new FlxSprite(startX + (i * spacing) - 100, 250);
        spr.loadGraphic(Paths.image("soccer/" + modes[i]));
        
        spr.setGraphicSize(200, 200); 
        spr.updateHitbox();
        
        add(spr);
        modeSprites.push(spr);

        var txt = new FlxText(spr.x, spr.y + 210, 200, modes[i], 32);
        txt.setFormat(Paths.font("MDP.ttf"), 32, 0xFF000000, "center");
        add(txt);
    }
    
    updateVisuals();
}

function update(elapsed) {
    if (controls.LEFT_P) changeSelection(-1);
    if (controls.RIGHT_P) changeSelection(1);
    
    if (controls.ACCEPT) {
        save.data.soccerMode = curSelected;
        FlxG.switchState(new ModState("soccer/JimmySoccer"));
    }
    
    if (controls.BACK) {
        FlxG.switchState(new ModState("soccer/SoccerMenu"));
    }
}

function changeSelection(change) {
    var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
    sound.pitch = FlxG.random.float(0.8, 1.2);
    sound.volume = 0.7;


    curSelected += change;
    if (curSelected < 0) curSelected = modes.length - 1;
    if (curSelected >= modes.length) curSelected = 0;
    
    updateVisuals();
}

function updateVisuals() {
    for (i in 0...modeSprites.length) {
        if (i == curSelected) {
            modeSprites[i].alpha = 1; 
            modeSprites[i].color = 0xFFFFFFFF;
        } else {
            modeSprites[i].alpha = 0.6; 
            modeSprites[i].color = 0xFF888888;
        }
    }
}