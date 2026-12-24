import flixel.ui.FlxBar.FlxBarFillDirection;
import flixel.ui.FlxBar;  
import flixel.util.FlxStringUtil;  
import flixel.text.FlxTextBorderStyle;
import funkin.backend.MusicBeatState;

var healthDonut:FunkinSprite;
var charImage:FunkinSprite;
var scoreText:FunkinText = new FunkinText(270, 540, FlxG.width, 'Score: 0', 20);
var missesText:FunkinText = new FunkinText(-270, 540, FlxG.width, 'Misses: 0', 20);
var timeText:FunkinText = new FunkinText(0, 80, FlxG.width, '0:00 / 0:00', 20);
var accText:FunkinText = new FunkinText(0, 540, FlxG.width, 'Accuracy: 0.00%', 20);

public var score_Txt=scoreText;
public var time_Txt=timeText;

function postCreate(){
    PauseSubState.script = 'data/scripts/pause';
    GameOverSubstate.script = 'data/scripts/gameOver';
    gf.scrollFactor.set(1, 1);
    allowGitaroo = false;
    healthBar.unbounded = true;
    doIconBop = false;
    iconP1.origin.set(0, iconP1.height / 2);
    iconP2.origin.set(iconP2.width, iconP2.height / 2);
    if (!downscroll){
        iconP1.offset.y = iconP2.offset.y = 30;
    }

    for (a in [scoreTxt, missesTxt, accuracyTxt]) remove(a);
    for (a in [healthBar, healthBarBG]) a.visible = false;

    healthDonut = new FunkinSprite(0, FlxG.height - 140);
    healthDonut.frames = Paths.getSparrowAtlas('game/DonutHealth');
    for (i in 1...6) healthDonut.animation.addByPrefix(Std.string(i), Std.string(i), 1);
    healthDonut.camera = camHUD;
    healthDonut.screenCenter(FlxAxes.X);
    insert(members.indexOf(iconP2) + 1, healthDonut);

    trace(curSong);
    charImage = new FunkinSprite(0, 0, Paths.image('songCards'));
    charImage.addAnim('idle', Std.string(curSong));
    charImage.playAnim('idle');
    charImage.scale.set(0.7, 0.7);
    charImage.updateHitbox();
    centerOnSprite(charImage, healthDonut);
    charImage.camera = camHUD;
    insert(members.indexOf(iconP1), charImage);

    /*var box = new FunkinSprite().makeSolid(charImage.width, charImage.height, FlxColor.RED);
    box.camera = camHUD;
    box.x = charImage.x;
    box.y = charImage.y;
    insert(members.indexOf(charImage), box);
    box.alpha = 0.4;*/

    for (a in [timeText, missesText, scoreText, accText]){
        a.setFormat(Paths.font('simpsons.ttf'), 30, FlxColor.WHITE, "center");
        a.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2, 1);
        a.camera = camHUD;
        insert(members.indexOf(iconP1), a);
    };
    scoreText.color = 0xFFffe100;
    timeText.size = 32;
}

public var camMoveAmount:Int = 30;

var prevAnim:String = ""; 
function postUpdate(){
    if (!startingSong && inst!=null){
        timeText.text = FlxStringUtil.formatTime(Conductor.songPosition/1000) + " / " + FlxStringUtil.formatTime(inst.length / 1000);
    }

    if(web.InputProfiles.hudStyle()=='codename'){
        scoreText.visible=missesText.visible=accText.visible=true;
        missesText.text='Misses: '+misses;
        scoreText.text='Score: '+songScore;
        accText.text=accuracy<0?'Accuracy: N/A':'Accuracy: '+FlxMath.roundDecimal(accuracy*100,2)+'%';
    }else{
        scoreText.visible=missesText.visible=accText.visible=false;
    }

    var animIndex = Std.int(Math.max(1,Math.min(5,5-Math.floor(health*2))));
    var newAnim = Std.string(animIndex);

    if (newAnim != prevAnim) {
        healthDonut.animation.play(newAnim);
        prevAnim = newAnim;
        healthDonut.scale.set(1.2, 1.2);
        healthDonut.angle = FlxG.random.float(-20, 20);
    }

    healthDonut.scale.set(lerp(healthDonut.scale.x, 1, 0.1), lerp(healthDonut.scale.y, 1, 0.1));
    healthDonut.angle = lerp(healthDonut.angle, 0, 0.1);
    iconP1.scale.set(lerp(iconP1.scale.x, 1, 0.15), lerp(iconP1.scale.y, 1, 0.15));
    iconP2.scale.set(lerp(iconP2.scale.x, 1, 0.15), lerp(iconP2.scale.y, 1, 0.15));
    iconP1.x = 710;
    iconP2.x = 430;
    if (curCameraTarget < strumLines.members.length 
        && strumLines.members[curCameraTarget] != null 
        && strumLines.members[curCameraTarget].characters != null 
        && strumLines.members[curCameraTarget].characters.length > 0) 
    {
        switch (strumLines.members[curCameraTarget].characters[0].getAnimName()) {
            case "singLEFT":
                camFollow.x -= camMoveAmount;
            case "singDOWN":
                camFollow.y += camMoveAmount;
            case "singUP":
                camFollow.y -= camMoveAmount;
            case "singRIGHT":
                camFollow.x += camMoveAmount;
        }
    }
}

function onStrumCreation(e) e.__doAnimation = false;

function beatHit(curBeat){
    iconP1.scale.set(1.2, 1.2);
    iconP2.scale.set(1.2, 1.2);
}

function registerSmoothTransition(){
    
}