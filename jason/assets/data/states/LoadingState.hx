import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import funkin.menus.TitleState;
import funkin.backend.scripting.ModState;

var bg:FlxSprite;
var logo:FlxSprite;
var loadingText:FlxText;
var blackOverlay:FlxSprite;

var currentProgress:Int = 0;
var maxProgress:Int = 40;

var phase:Int = 0;
var tickTimer:Float = 0;
var nextTick:Float = 0.4;
var phaseTimer:Float = 0;

var revealHold:Float = 0.5;
var blackHold:Float = 2.5;

function create() {
    bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    add(bg);

    logo = new FlxSprite().loadGraphic(Paths.image("menus/loading/KadeEngineLogo")); // kade, love me
    logo.antialiasing = true;
    logo.setGraphicSize(0, Std.int(FlxG.height * 0.5));
    logo.updateHitbox();
    logo.x = (FlxG.width - logo.width) / 2;
    logo.y = (FlxG.height - logo.height) / 2 - 40;
    add(logo);

    loadingText = new FlxText(0, 0, FlxG.width, "", 24);
    loadingText.size = 24;
    loadingText.color = FlxColor.WHITE;
    loadingText.alignment = "center";
    loadingText.y = logo.y + logo.height + 30;
    add(loadingText);

    blackOverlay = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK); // dude this is actually the most accurate part im so joyus
    blackOverlay.alpha = 1;
    add(blackOverlay);

    updateLoadingText();
}

function update(elapsed:Float) { // I used some other code from a mod for this so forgive me if It's like butt
    if (phase == 0) {
        tickTimer += elapsed;
        if (tickTimer >= nextTick) {
            tickTimer = 0;
            nextTick = FlxG.random.float(0.05, 0.35);
            if (FlxG.random.bool(8))
                nextTick += FlxG.random.float(0.4, 0.9);

            currentProgress++;
            updateLoadingText();

            if (currentProgress >= maxProgress) {
                phase = 1;
                phaseTimer = 0;
            }
        }
    } else if (phase == 1) {
        phaseTimer += elapsed;
        if (phaseTimer >= revealHold) {
            blackOverlay.alpha = 1;
            phase = 2;
            phaseTimer = 0;
        }
    } else if (phase == 2) {
        phaseTimer += elapsed;
        if (phaseTimer >= blackHold) {
            phase = 3;
            FlxG.switchState(new ModState("outdatedFake"));
        }
    }

    if (FlxG.keys.justPressed.ENTER) {
        FlxG.switchState(new ModState("outdatedFake"));
    }
}

function updateLoadingText() {
    currentProgress = Std.int(Math.max(0, Math.min(currentProgress, maxProgress)));

    loadingText.text = "Loading... (" + currentProgress + "/" + maxProgress + ")";

    var percent:Float = currentProgress / maxProgress;
    blackOverlay.alpha = 1 - percent;
}