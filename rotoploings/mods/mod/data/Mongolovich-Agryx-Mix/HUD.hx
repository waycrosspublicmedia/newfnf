import flixel.math.FlxRect;
import backend.ClientPrefs;

var barraatra:FlxSprite;
var barraatra2:FlxSprite;

var fff = 30;

function onCreate(){
    if(ClientPrefs.data.downScroll){
        fff = 550;
        scoreTxt.y += 50;
    }

    barraatra = new FlxSprite(335, 470 - fff).loadGraphic(Paths.image("game/hud/mongoloide/HUD-BG"));
    barraatra.cameras = [camHUD];
    barraatra.color = 0xFFF2FF00;
    add(barraatra);

    barraatra2 = new FlxSprite(335, 470 - fff).loadGraphic(Paths.image("game/hud/mongoloide/HUD-BG"));
    barraatra2.cameras = [camHUD];
    barraatra2.color = 0xFFFFC068;
    add(barraatra2);

    var barra:FlxSprite = new FlxSprite(335, 470 - fff).loadGraphic(Paths.image("game/hud/mongoloide/HUD"));
    barra.cameras = [camHUD];
    add(barra);
}
function onCreatePost(){
    healthBar.visible = false;
}

var displayHealth:Float = 2;

function onUpdate(elapsed:Float) {
    displayHealth = FlxMath.lerp(displayHealth, game.health, 1 - Math.exp(-15 * elapsed));
    var percent:Float = displayHealth / 2;
    percent = FlxMath.bound(percent, 0, 1);
    var clipWidth:Float = barraatra.frameWidth * percent;
    var clipX:Float = barraatra.frameWidth - clipWidth;
    barraatra.clipRect = new FlxRect(clipX, 0, clipWidth, barraatra.frameHeight);
    barraatra.clipRect = barraatra.clipRect;

    barraatra2.flipX = true;
    var clipWidth2:Float = barraatra2.frameWidth * percent;
    barraatra2.clipRect = new FlxRect(clipWidth2, 0, clipWidth2, barraatra2.frameHeight);
    barraatra2.clipRect = barraatra2.clipRect;

    if (game.health <= 0.60) game.health = 0;
    if (game.health >= 1.46) game.health = 1.46;
    trace(game.health);
}

function onUpdatePost(){
    iconP1.x = FlxG.width - 520;
    iconP1.y = FlxG.height - 170 - fff;

    iconP2.x = iconP1.x - 400;
    iconP2.y = FlxG.height - 170 - fff;
}