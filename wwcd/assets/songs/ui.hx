import flixel.math.FlxRect;
import flixel.text.FlxTextFormat;
import flixel.text.FlxTextBorderStyle;

var batteryBorder:FlxSprite;
var batteryBG:FlxSprite;
var batteryGradient:FlxSprite;
final BATTERY_WIDTH = 210;
final BATTERY_HEIGHT = 100;
var watermark:FlxText = new FlxText(0, 0, 0, "@MaxDesignPro", 32);
var healthPercentButActually:Float = 1;

public var healthIcon:FlxSprite;
public var scoreText:FlxText;
public var missText:FlxText;

public var camBorder:FlxCamera;
var dontZoomYet:Bool = true;
var areMdpNotes:Bool = false;

var lastScore:Int = -1;
var lastMisses:Int = -1;
var _clipRect:FlxRect;

var sharpen:CustomShader = new CustomShader("sharpen");
var saturation:CustomShader =  new CustomShader("saturation");

function create() {

    _clipRect = new FlxRect(0, 0, 0, BATTERY_HEIGHT);

    camBorder = new FlxCamera();
    camBorder.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.add(camBorder, false);
    FlxG.cameras.add(camHUD, false);

    //if short mode is true, then we do these thingies

    if (MDP == true) {
        noCamZooming = true;
        camZooming = false;

        camGame.addShader(sharpen);
        camGame.addShader(saturation);
    }

    var batteryX = (FlxG.width / 2) - (BATTERY_WIDTH / 2);
    var batteryY = 600;

    batteryBG = new FlxSprite(batteryX, batteryY).makeGraphic(BATTERY_WIDTH, BATTERY_HEIGHT, 0xAA000000);
    batteryBG.cameras = [camHUD];
    add(batteryBG);

    batteryGradient = new FlxSprite(batteryX, batteryY);

    if (downscroll) {
        batteryGradient.y = batteryY-40;
    } 

    batteryGradient.loadGraphic(Paths.image('game/batteryGradient')); 
    batteryGradient.antialiasing = true;
    batteryGradient.cameras = [camHUD];
    add(batteryGradient); 

    batteryBorder = new FlxSprite(batteryX-5, batteryY-10);
    batteryBorder.loadGraphic(Paths.image('game/batteryHealth'));
    batteryBorder.scale.set(0.7, 0.7); 
    batteryBorder.antialiasing = true;
    batteryBorder.updateHitbox();
    batteryBorder.cameras = [camHUD];
    add(batteryBorder);


    shortGradientTop = new FlxSprite(batteryX-50, 0);
    shortGradientTop.scale.set(2.1, 1.5); 
    shortGradientTop.loadGraphic(Paths.image('game/shortGradient'));
    shortGradientTop.antialiasing = true;
    shortGradientTop.cameras = [camBorder];
    add(shortGradientTop);

    shortGradientBottom = new FlxSprite(batteryX-50, 650);
    shortGradientBottom.scale.set(2.1, 1.5); 
    shortGradientBottom.loadGraphic(Paths.image('game/shortGradient'));
    shortGradientBottom.antialiasing = true;
    shortGradientBottom.flipY = true;
    shortGradientBottom.cameras = [camBorder];
    add(shortGradientBottom);

    watermark.setFormat(Paths.font('watermark.ttf'), 32, 0x0e0500);
    watermark.scale.set(0.5,0.5);
    watermark.alpha = 0.32;
    watermark.antialiasing = true;
    watermark.screenCenter(FlxAxes.X);
    watermark.y = 550;
    watermark.cameras = [camBorder];
    add(watermark);


    var desiredWidth = (9 / 16) * FlxG.height;
    var barWidth = (FlxG.width - desiredWidth) / 2;
    var finalBarWidth = Math.ceil(barWidth);

    leftBar = new FlxSprite(0, 0).makeGraphic(finalBarWidth, FlxG.height, 0xFF0f0f0f);
    leftBar.cameras = [camBorder];
    add(leftBar);

    rightBar = new FlxSprite(FlxG.width - finalBarWidth, 0).makeGraphic(finalBarWidth, FlxG.height, 0xFF0f0f0f);
    rightBar.cameras = [camBorder];
    add(rightBar);

    healthIcon = new FlxSprite(2, FlxG.height - 230);
    healthIcon.scale.set(0.7, 0.7);
    healthIcon.cameras = [camHUD];
    healthIcon.antialiasing = true;
    healthIcon.frames = Paths.getSparrowAtlas('icons/NUGICON');
    healthIcon.animation.addByPrefix('full', 'NUGGET0000', 24, false);
    healthIcon.animation.addByPrefix('good', 'NUGGET0001', 24, false);
    healthIcon.animation.addByPrefix('warning', 'NUGGET0002', 24, false);
    healthIcon.animation.addByPrefix('danger', 'NUGGET0003', 24, false);
    add(healthIcon);

    scoreText = new FlxText(healthIcon.x + healthIcon.width - 40, healthIcon.y + 110, 0, "Score: 0", 32);
    scoreText.scale.set(0.85,0.85);
    scoreText.setFormat(Paths.font("MDP.ttf"), 30, 0xFFF7F1DF, 'left');
    scoreText.borderStyle = FlxTextBorderStyle.OUTLINE;
    scoreText.borderColor = FlxColor.BLACK; 
    scoreText.borderSize = 1.7;
    scoreText.antialiasing = true;
    scoreText.cameras = [camHUD];
    add(scoreText);

    missText = new FlxText(healthIcon.x + healthIcon.width - 40, healthIcon.y + 150, 0, "Misses: 0", 32);
    missText.scale.set(0.85,0.85);
    missText.setFormat(Paths.font("MDP.ttf"), 30, 0xFFF7F1DF, 'left');
    missText.borderStyle = FlxTextBorderStyle.OUTLINE;
    missText.borderColor = FlxColor.BLACK; 
    missText.borderSize = 1.7;
    missText.antialiasing = true;
    missText.cameras = [camHUD];
    add(missText);
}

function postCreate(){
    PauseSubState.script = 'data/scripts/pause';
    //getting rid of the gay default ui
    healthBar.visible = healthBarBG.visible = scoreTxt.visible = missesTxt.visible = 
    accuracyTxt.visible = iconP1.visible = iconP2.visible = false;

    if (MDP == true) { // Web port: was `MDP != false` (true for the string 'noUI' in JavaScript)
        for (a in strumLines) {
            for (b in a) {
                updateStrumSkin(b, "game/notes/mdp", b.ID);
                b.y = a.startingPos.y;
            }
            for (c in a.notes)
                updateNoteSkin(c, "game/notes/mdp");
            for (note in a.notes) {
                note.updateHitbox();
            }
            for (note in playerStrums) {
                note.x += 49;
                note.updateHitbox();
            }
        }
        areMdpNotes = true;
    }
}

function update(elapsed:Float) {

    if (songScore != lastScore) {
        scoreText.text = "Score: " + formatScore(songScore);
        lastScore = songScore;
    }
    
    if (misses != lastMisses) {
        missText.text = "Misses: " + misses;
        lastMisses = misses;
    }

    var targetHealthPercent = health / 2;
    if (targetHealthPercent < 0) targetHealthPercent = 0;

    healthPercentButActually = FlxMath.lerp(healthPercentButActually, targetHealthPercent, 0.1);

    if (batteryGradient != null) {
        var poopy = BATTERY_WIDTH * healthPercentButActually;
        
        _clipRect.width = poopy;
        _clipRect.height = BATTERY_HEIGHT;
        batteryGradient.clipRect = _clipRect;
    }

    var targetAnim = 'danger';
    if (healthPercentButActually > 0.75) targetAnim = 'full';
    else if (healthPercentButActually > 0.50) targetAnim = 'good';
    else if (healthPercentButActually > 0.25) targetAnim = 'warning';

    if (healthIcon.animation.curAnim == null || healthIcon.animation.curAnim.name != targetAnim) {
        healthIcon.animation.play(targetAnim);
    }

    // Web port: was `= MDP;` (MDP can be the string 'noUI', which JavaScript treats as true)
    watermark.visible = batteryGradient.visible = batteryBG.visible = batteryBorder.visible = (MDP == true);
    rightBar.visible = leftBar.visible = shortGradientTop.visible = shortGradientBottom.visible = (MDP == true);
    healthIcon.visible = scoreText.visible = missText.visible = !MDP;

    if (MDP == false) { // if/when short mode go off then we do these okay
        dontZoomYet = false;

        camGame.removeShader(sharpen);
        camGame.removeShader(saturation);

        if (areMdpNotes == true){
            for(a in strumLines){
                for(b in a){
                    updateStrumSkin(b, "game/notes/default", b.ID);
                    b.y = a.startingPos.y;
                }
                for(c in a.notes)
                    updateNoteSkin(c, "game/notes/default");
            }
            for (note in playerStrums) {
                note.x -= 40;
                note.updateHitbox();
            }
            areMdpNotes = false;
        }
    }

    if (MDP == 'noUI') {
        scoreText.visible = false;
        missText.visible = false;
        dontZoomYet = false;
        camGame.removeShader(sharpen);
        camGame.removeShader(saturation);
    }
}

function onNoteHit(_){
    if(dontZoomYet) _.enableCamZooming = false;
    else _.enableCamZooming = true;
}

function formatScore(score:Int):String {
    var scoreStr = Std.string(score);
    var len = scoreStr.length;

    if (len < 4) {
        return scoreStr;
    }

    var result = "";
    for (i in 0...len) {
        var reverseIndex = len - 1 - i;

        result += scoreStr.charAt(i);

        if (reverseIndex > 0 && reverseIndex % 3 == 0) {
            result += ",";
        }
    }

    return result;
}


//ty for person in codename server for do this .okay idk who you are or how to credit you because of your weird vague account but yeah
// if you somehow find this and want to be credited just msg me (brayfruit)
public function updateStrumSkin(theFucking:Strum, newSkin:String, id:Int) {
    theFucking.frames = Paths.getSparrowAtlas(newSkin);

    theFucking.animation.addByPrefix('green', 'arrowUP');
    theFucking.animation.addByPrefix('blue', 'arrowDOWN');
    theFucking.animation.addByPrefix('purple', 'arrowLEFT');
    theFucking.animation.addByPrefix('red', 'arrowRIGHT');

    theFucking.antialiasing = Options.antialiasing;

    theFucking.animation.addByPrefix('static', 'arrow' + ["left", "down", "up", "right"][id].toUpperCase());
    theFucking.animation.addByPrefix('pressed', ["left", "down", "up", "right"][id] + ' press', 24, false);
    theFucking.animation.addByPrefix('confirm', ["left", "down", "up", "right"][id] + ' confirm', 24, false);

    theFucking.animation.play('static');
    theFucking.updateHitbox();
}

public function updateNoteSkin(theFucker:Note, newSkin:String){
    var idk = theFucker.animation.name;
    theFucker.frames = Paths.getSparrowAtlas(newSkin);

    theFucker.animation.addByPrefix(idk, switch(idk){
        case 'scroll': ['purple', 'blue', 'green', 'red'][theFucker.strumID % 4] + '0';
        case 'hold': ['purple hold piece', 'blue hold piece', 'green hold piece', 'red hold piece'][theFucker.strumID % 4];
        case 'holdend': ['pruple end hold', 'blue hold end', 'green hold end', 'red hold end'][theFucker.strumID % 4] + '0';
    });

    theFucker.animation.play(idk);
    theFucker.updateHitbox();
}
