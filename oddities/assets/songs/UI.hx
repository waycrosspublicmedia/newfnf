import flixel.util.FlxStringUtil;  
import flixel.ui.FlxBar.FlxBarFillDirection;
import flixel.ui.FlxBar;  
import lime.ui.MouseCursor;

import funkin.options.OptionsMenu;
import funkin.backend.utils.FunkinParentDisabler;
import flixel.math.FlxMath;
import funkin.game.PlayState;
import flixel.text.FlxTextBorderStyle;

public var dank:FlxSprite = new FlxSprite();
public var pause:FlxSprite;
public var skip:FlxSprite;
public var volume:FlxSprite;
public var options:FlxSprite;
public var fullscreen:FlxSprite;
public var snap:Bool = false;
public var uiText:FunkinText=new FunkinText(100,0,0,"",20);
public var score_Txt=uiText;
public var time:FlxCamera;
public var vignette:FlxSprite;
public var timeTxt:FunkinText = new FunkinText(145, 687, 0, 'wee', 15, false);
public var songTxt:FunkinText = new FunkinText(10, 8, 0, PlayState.SONG.meta.displayName, 25, false);
public var timebar = new FlxBar(0, 670, FlxBarFillDirection.LEFT_TO_RIGHT, 1226, 3);
timebar.createFilledBar(0x50ffffff, 0xFFFF0000);
timebar.numDivisions = 1280;
public var loadbar = new FlxBar(0, 666, FlxBarFillDirection.LEFT_TO_RIGHT, 1226, 3);
loadbar.createFilledBar(0x00ffffff, 0x80ffffff);
loadbar.numDivisions = 1280;
var pauseSprite = new FlxSprite().loadGraphic(Paths.image("Ellipse 1"));
var playSprite = new FlxSprite().loadGraphic(Paths.image("Triangle 1"));
var scrubber = new FlxSprite(10, 660.5).loadGraphic(Paths.image("playback"));
pauseSprite.alpha = playSprite.alpha = 0;
pauseSprite.antialiasing = playSprite.antialiasing = true;
playSprite.screenCenter();
pauseSprite.screenCenter();
var pausedthing:Bool = false;
var isShmoving = false;
var pausedthing = false;
var timebarSelecter = new FlxSprite(27, 664).makeSolid(1260, 6, 0x50FFFFFF);
var stunned:Bool = false;
public var iconDoBop:Bool = true;
var volumeoverlap:Bool = false;
var otherBool:Bool = true;
var thirdBool:Bool = true;
var holyShit:Int = null;
var volumeThing:Bool = true;
var shit:Int=0;
var timer:FlxTimer;

function create(){
    dank = new FlxSprite(0, 45).loadGraphic(Paths.image('game/dank'));


}

function postCreate(){
    introSprites = ['game/3', 'game/ready', "game/set", "game/go"];

    FlxG.cameras.add(time = new FlxCamera(), false);
    time.bgColor = 0x00000000;

    pauseSprite.cameras = [time];
    playSprite.cameras = [time];
    uiText.setFormat("fonts/Ldfcomicsansbold-zgma.ttf", 30, FlxColor.WHITE, "center");
    uiText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2, 1);
    
    uiText.cameras = [camHUD];
    uiText.y = 750;

    add(pauseSprite);
	add(playSprite);

    FlxG.mouse.visible = true;
    switch(PlayState.SONG.meta.displayName){
        case 'nyan':{
            songTxt.text = 'Nyan - Ezzy';
        }
        case 'riddled':{
            songTxt.text = 'Riddled - Ant Ft. Nerdemoji';
        }
        case 'MLG':{
            songTxt.text = 'MLG - Andrewnursh';
        }
        case 'ignition':{
            songTxt.text = 'Ignition - Ezzy';
        }
        case 'Cola':{
            songTxt.text = 'Cola - Qurk';
        }
    }

    timer = new FlxTimer().start(9, function(tmr:FlxTimer){
        FlxTween.tween(songTxt, {alpha: 0}, 0.5, {ease: FlxEase.quartInOut});
        FlxTween.tween(vignette, {alpha: 0}, 0.5, {ease: FlxEase.quartInOut});
    });

    vignette = new FlxSprite(0, 0).loadGraphic(Paths.image('vignette'));
    vignette.cameras = [time];
    vignette.scale.set(1280, 4);
    vignette.screenCenter(FlxAxes.XY);
    add(vignette);

    loadbar.cameras = [time];
    loadbar.screenCenter(FlxAxes.X);
    add(loadbar);

    timebar.cameras = [time];
    timebar.screenCenter(FlxAxes.X);
    add(timebar);

    timebarSelecter.cameras = [time];
    insert(members.indexOf(timebar)-1, timebarSelecter);

    timeTxt.text = '0:00 / ' + FlxStringUtil.formatTime(inst.length / 1000);
    timeTxt.cameras = [time];
    timeTxt.font = Paths.font('Roboto-Regular.ttf');
    add(timeTxt);

    songTxt.cameras = [time];
    songTxt.font = Paths.font('Roboto-Regular.ttf');
    add(songTxt);
    
    pause = new FlxSprite(28, 686).loadGraphic(Paths.image('pause'));
    pause.frames = Paths.getFrames('pause');
    pause.cameras = [time];
    pause.scale.set(0.05, 0.05);
	pause.animation.addByPrefix("play", "playback anim", 60, false);
    add(pause);
    pause.updateHitbox();

    skip = new FlxSprite(50, 663).loadGraphic(Paths.image('skip'));
    skip.cameras = [time];
    //skip.antialiasing = true;
    skip.scale.set(0.65, 0.65);
    add(skip);
    skip.updateHitbox();

    volume = new FlxSprite(106, 676).loadGraphic(Paths.image('volume'));
    volume.cameras = [time];
    volume.scale.set(0.35, 0.4);
    //volume.antialiasing = true;
    add(volume);
    volume.updateHitbox();

    dank.cameras = [camHUD];
    dank.scale.set(0.7, 0.7);
    dank.screenCenter(FlxAxes.X);
    insert(members.indexOf(healthBarBG) - 1, dank);

    options = new FlxSprite(1170, 678).loadGraphic(Paths.image('options'));
    options.cameras = [time];
    options.antialiasing = true;
    options.scale.set(0.9, 0.9);
    add(options);
    options.updateHitbox();

    fullscreen = new FlxSprite(1220, 680).loadGraphic(Paths.image('fullscreen'));
    fullscreen.cameras = [time];
    fullscreen.antialiasing = true;
    fullscreen.scale.set(0.82, 0.82);
    add(fullscreen);
    fullscreen.updateHitbox();

    remove(missesTxt);
    remove(scoreTxt);
    remove(accuracyTxt);

    doIconBop = false;

    iconP1.origin.set(0, 0);
    iconP2.origin.set(iconP2.width, 0);
    iconP1.scale.x = iconP1.scale.y = iconP2.scale.x = iconP2.scale.y = 0.8;
    
    for (i in 0...playerStrums.members.length){
        if (curSong != 'nyan'){
            playerStrums.members[i].y -= 100;
            playerStrums.members[i].alpha = 0;
            FlxTween.tween(playerStrums.members[i], {y: 50, alpha: 1}, (Conductor.crochet/1000) * (i + 1), {ease:FlxEase.quadOut});
        } else {
            playerStrums.members[i].scale.set(3, 3);
            playerStrums.members[i].antialiasing = false;
        }
    }

    for (i in 0...cpuStrums.members.length){
        if (curSong != 'nyan'){
            cpuStrums.members[i].y -= 100;
            cpuStrums.members[i].alpha = 0;
            FlxTween.tween(cpuStrums.members[i], {y: 50, alpha: 1}, (Conductor.crochet/1000) * (i + 1), {ease:FlxEase.quadOut});
        } else {
            cpuStrums.members[i].scale.set(3, 3);
            cpuStrums.members[i].antialiasing = false;
        }
    }
    
    if (downscroll){
        healthBar.y += 200;
        healthBarBG.y += 200;
        dank.y += 200;
        iconP1.y += 200;
        iconP2.y += 200;
        FlxTween.tween(healthBar, {y: healthBar.y - 220}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(healthBarBG, {y: healthBarBG.y - 220}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(dank, {y: dank.y - 200}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(iconP1, {y: iconP1.y - 230}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(iconP2, {y: iconP2.y - 230}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(uiText, {y: uiText.y - 200}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
    } else {
        healthBar.y += 200;
        healthBarBG.y += 200;
        dank.y += 200;
        iconP1.y += 200;
        iconP2.y += 200;
        FlxTween.tween(healthBar, {y: healthBar.y - 200}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(healthBarBG, {y: healthBarBG.y - 200}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(dank, {y: dank.y - 275}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(iconP1, {y: iconP1.y - 180}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(iconP2, {y: iconP2.y - 180}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
        FlxTween.tween(uiText, {y: uiText.y - 190}, Conductor.crochet / 500, {ease:FlxEase.cubeOut});
    }
    FlxG.mouse.visible = true;
    FlxG.autoPause = true;

    scrubber.cameras = [time];
    insert(members.indexOf(timebar)+1, scrubber);

    add(uiText);
}

var iconLerp:Float = 0.25;
var timebarLerp = 1;
function postUpdate(elapsed) {
    shit=Std.int(Math.ceil(FlxMath.lerp(shit,songScore,1-Math.exp(-elapsed*40))));
    uiText.visible=web.InputProfiles.hudStyle()=="codename";
    if (FlxG.keys.justPressed.B) player.cpu = !player.cpu;
    
    //trace(FlxG.sound.volume);
    if (fullscreen.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time) && FlxG.mouse.justPressed){
        CoolUtil.playMenuSong();
		FlxG.switchState(PlayState.isStoryMode ? new StoryMenuState() : new FreeplayState());
        FlxG.autoPause = true;
    }

    if (skip.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time) && FlxG.mouse.justPressed){
        nextSong();
    }

    if (options.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time) && FlxG.mouse.justPressed){
        FlxG.switchState(new OptionsMenu());
    }

    uiText.screenCenter(FlxAxes.X);

    if (FlxG.sound.music != null) {
		if (FlxG.keys.justPressed.SPACE || pause.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time) && FlxG.mouse.justPressed)
			pauseVid(!pause.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time));
	}

    if (accuracy < 0){
        uiText.text = "Score: " + shit + " | Misses: " + misses+ " | Accuracy: " + "?";
    } else{
        uiText.text = "Score: " + shit + " | Misses: " + misses +  " | Accuracy: " + FlxMath.roundDecimal(accuracy * 100, 2) + "%";
    }

    if (FlxG.sound.music != null) {
        timeTxt.text = FlxStringUtil.formatTime(Conductor.songPosition/1000) + " / " + FlxStringUtil.formatTime(inst.length / 1000);
        timebar.percent = (Conductor.songPosition/FlxG.sound.music.length) * 100;
        loadbar.percent = (Conductor.songPosition/FlxG.sound.music.length) * 120;
    }

    for(i in 0...playerStrums.length) {
        if (curSong != 'nyan' && playerStrums.members[i].animation.curAnim.name == "confirm") {
          switch(i) {
            case 0:
                playerStrums.members[i].offset.set(58, 60);
            case 1:
                playerStrums.members[i].offset.set(63, 58);
            case 2:
                playerStrums.members[i].offset.set(61, 65);
            case 3:
                playerStrums.members[i].offset.set(50, 59);
           }
        }
    }

    if (!snap){
        switch(strumLines.members[curCameraTarget].characters[0].getAnimName()) {
            case "singLEFT": camFollow.x -= 40;
            case "singDOWN": camFollow.y += 40;
            case "singUP": camFollow.y -= 40;
            case "singRIGHT": camFollow.x += 40;
            case "singLEFT-alt": camFollow.x -= 40;
            case "singDOWN-alt": camFollow.y += 40;
            case "singUP-alt": camFollow.y -= 40;
            case "singRIGHT-alt": camFollow.x += 40;
        }
    }
    iconP1.scale.set(lerp(iconP1.scale.x, 0.75, 0.15), lerp(iconP1.scale.y, 0.75, 0.15));
    iconP2.scale.set(lerp(iconP2.scale.x, 0.75, 0.15), lerp(iconP2.scale.y, 0.75, 0.15));

}

function update(elapsed){
    if (isShmoving == true) {
        FlxG.camera.follow(camFollow, null, 0.04);
        for (strumLine in strumLines.members) {
            strumLine.vocals.time = vocals.time = FlxG.sound.music.time = lerp(0, FlxG.sound.music.length, (timebarSelecter.scale.x-10)/1220, true);
        }
		FlxG.sound.music.volume = vocals.volume = 0;
		if (FlxG.mouse.justReleased) {
			isShmoving = false;
			for (i in strumLines.members) {
				i.generate(i.data, FlxG.sound.music.time);
			}
			var eventualizer = PlayState.SONG.events.copy();
			eventualizer.reverse();
			events = [for(e in eventualizer) if (e.time > FlxG.sound.music.time) e];
			for (i in 0...events.length) if (events[i+1] != null && FlxMath.inBounds(FlxG.sound.music.time, events[i+1].time, events[i].time)) {
					executeEvent(events[i]);
					events.remove(events[i]);
			}
            if (PlayState.opponentMode) strumLines.members[0].cpu = false;
			strumLines.members[1].cpu = false;
			FlxG.sound.music.volume = vocals.volume = 1;
			if (pausedthing) {
				FlxG.sound.music.pause();
				vocals.pause();
                for (strumLine in strumLines.members) {
                    strumLine.vocals.pause();
                }
				FlxG.camera.follow();
			}
		}
	}
    if (timebar.overlapsPoint(FlxG.mouse.getScreenPosition(time), true, time)) {
		timebarLerp = 2;
		if (FlxG.mouse.justPressed) {
			isShmoving = true;
            if (PlayState.opponentMode) strumLines.members[0].cpu = true;
			strumLines.members[1].cpu = true;
			FlxG.sound.music.resume();
			vocals.resume();
            for (strumLine in strumLines.members) {
                strumLine.vocals.play();
            }
            FlxG.camera.follow(camFollow, null, 0.04);
		}
	}
    else timebarLerp = 1;
    timebarSelecter.alpha = lerp(timebarSelecter.alpha, timebarLerp - 1, 0.45);
	timebar.scale.y = lerp(timebar.scale.y, timebarLerp, 0.5);
	timebar.updateHitbox();
	timebar.y = lerp(timebar.y, 668 - timebarLerp * 2, 0.5);
	loadbar.updateHitbox();
	loadbar.scale.y = lerp(loadbar.scale.y, timebarLerp, 0.45);
    loadbar.y = lerp(timebar.y, 668 - timebarLerp * 2, 0.5);
    scrubber.scale.x = scrubber.scale.y = lerp(scrubber.scale.y, timebarLerp - 1, 0.5);
	scrubber.x = lerp(27, 1240, timebar.percent / 100, true);
    timebarSelecter.scale.x = FlxMath.bound(FlxG.mouse.getScreenPosition(time).x - 25, 10, 1260);
	timebarSelecter.updateHitbox();
	timebarSelecter.scale.y = lerp(timebarSelecter.scale.y, timebarLerp * 3, 0.45);

}

function beatHit(curBeat){

    if (curBeat <= 0){
        camZooming = true;
        camHUD.zoom += 0.02;
        camGame.zoom += 0.02;
    }

    if (iconDoBop){
        iconP1.scale.set(0.84,0.84);
        iconP2.scale.set(0.84,0.84);
    }
}

var daStrumID:Int = 1; // strumline thats having the note skin
// notes
function onNoteCreation(e) if (e.strumLineID == daStrumID) if (curSong != 'nyan') e.noteSprite = "notes"; // add your note skin file name here!
// strums
function onStrumCreation(e) if (e.player == daStrumID) if (curSong != 'nyan') e.sprite = "notes"; // add your note skin file name here!

var parentDisabler:FunkinParentDisabler;

public function pauseVid(yourwalls:Bool) {
	if (FlxG.sound.music.playing) {
        persistentUpdate = persistentDraw = false;
        stunned = true;
        paused = true;
        //add(parentDisabler = new FunkinParentDisabler());
        FlxTween.cancelTweensOf(songTxt);
        FlxTween.cancelTweensOf(vignette);
        FlxTween.tween(songTxt, {alpha: 1}, 0.5, {ease: FlxEase.quartInOut});
        FlxTween.tween(vignette, {alpha: 1}, 0.5, {ease: FlxEase.quartInOut});
		pausedthing = true;
		FlxG.sound.music.pause();
        //FlxG.autoPause = false;
		vocals.pause();
        strumLines.members[0].vocals.pause();
        strumLines.members[1].vocals.pause();
		FlxG.camera.follow();
		pause.animation.play("play", true);
		if (yourwalls) {
			FlxTween.cancelTweensOf(pauseSprite);
			pauseSprite.alpha = 0.5;
			pauseSprite.scale.y = pauseSprite.scale.x = 1.3;
			FlxTween.tween(pauseSprite, {alpha: 0}, 0.5);
			FlxTween.tween(pauseSprite.scale, {x: 2.3, y:2.3}, 0.5);
		}
	}
	else {
        resyncVocals();
        persistentUpdate = persistentDraw = true;
        stunned = false;
        paused = false;
        //parentDisabler.destroy();
        timer = new FlxTimer().start(3, function(tmr:FlxTimer){
            if (curSong != 'a little bit of trolling'){
            FlxTween.tween(songTxt, {alpha: 0}, 0.5, {ease: FlxEase.quartInOut});
            FlxTween.tween(vignette, {alpha: 0}, 0.5, {ease: FlxEase.quartInOut});
        }});
		pausedthing = false;
		FlxG.sound.music.resume();
        FlxG.autoPause = true;
		vocals.resume();
        strumLines.members[0].vocals.resume();
        strumLines.members[1].vocals.resume();
		FlxG.camera.follow(camFollow, null, 0.04);
		pause.animation.play("play", true, true);
		if (yourwalls) {
			FlxTween.cancelTweensOf(playSprite);
			playSprite.alpha = 0.5;
			playSprite.scale.y = playSprite.scale.x = 1.3;
			FlxTween.tween(playSprite, {alpha: 0}, 0.5);
			FlxTween.tween(playSprite.scale, {x: 2.3, y:2.3}, 0.5);
		}
	}
}

function onGamePause(event) {
	event.cancel();
    pauseVid(false);
}

function onInputUpdate(event) {
    if (stunned && event.strumLine == playerStrums) event.cancel();
}
function nextSong(){var list=['nyan','riddled','mlg','cola','ignition'];var i=list.indexOf(curSong.toLowerCase());PlayState.loadSong(list[(i+1)%list.length],'hard');FlxG.switchState(new PlayState());}
