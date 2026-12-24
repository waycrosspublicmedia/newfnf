import hxvlc.flixel.FlxVideoSprite;
import flixel.ui.FlxButton;
import openfl.display.BlendMode;
import funkin.editors.charter.Charter;
import funkin.savedata.FunkinSave;

introLength = 0;
public static var MDP:Bool = true;
var likeCount:Int = 0;
var maxRun:FlxSprite = new FlxSprite(-800, 220);
var nugRun:FlxSprite = new FlxSprite(-200, 550);
var songLogo:FlxSprite = new FlxSprite(-100, -300, Paths.image('logo/OLBWHITE'));
var blackScreen:FlxSprite;
var blackScreen2:FlxSprite;
var PIBBUH:FlxSprite = new FlxSprite(120, 300);
var likeButton:FlxButton;
var unlockedGoodEnding:Bool = false;
var lyricsLol:FlxVideoSprite = new FlxVideoSprite();
var lyricsGood:FlxVideoSprite = new FlxVideoSprite();

public static var outroSeen = false;


var realStageGroup = [
    'Sky', 'Clouds', 'CityLeft', 'CityRight', 'Road',
    'Buildings', 'maxshadow', 'nugshadow', 'TreeRight', 'TreeLeft'
];
var fakeStageGroup = [
    'MDP' //just one for now, but mdp stages might get more complex in da future so... just to be sure
];

function realStage(show:Bool) {
    for (elementName in realStageGroup) {
        var sprite = stage.getSprite(elementName);
        if (sprite != null) {
            sprite.visible = show;
        }
    }

    for (elementName in fakeStageGroup) {
        var sprite = stage.getSprite(elementName);
        if (sprite != null) {
            sprite.visible = !show;
        }
    }
}

function create(){   
    GameOverSubstate.script = "data/scripts/gameOverWWCD";  
    camHUD.alpha = 0;
    realStage(false);
}

function postCreate(){
    MDP = true;
    blackScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    blackScreen.cameras = [camBorder];
    blackScreen.alpha = 1;
    add(blackScreen);

    yellowScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xffffd900);
    yellowScreen.cameras = [camBorder];
    yellowScreen.visible = false;
    add(yellowScreen);

        songLogo.alpha = 1;
        songLogo.scale.set(0.4, 0.4); 
        songLogo.antialiasing = true;
        songLogo.cameras = [camBorder];
        songLogo.visible = false;
        add(songLogo);


    broDied = new FlxSprite(-630, -60);
    broDied.scale.set(1, 1); 
    broDied.loadGraphic(Paths.image('characters/OLB/broDied'));
    broDied.antialiasing = true;
    broDied.visible = false;
    add(broDied);

    maxRun.frames = Paths.getSparrowAtlas("characters/OLB/MaxRUN"); 
    maxRun.animation.addByPrefix("run", "!!!mak pro and", 22, true);
    maxRun.animation.addByPrefix("huh", "!!!mak pro HUH", 16, false);
    maxRun.animation.addByPrefix("crank", "!!!mak pro crank", 20, true);
    maxRun.antialiasing = true;

    nugRun.frames = Paths.getSparrowAtlas("characters/OLB/NugRUN"); 
    nugRun.animation.addByPrefix("run", "!NUGGETRUN", 22, true);
    nugRun.animation.addByPrefix("slide", "!NUGGETslid", 22, true);
    nugRun.animation.addByPrefix("what", "!NUGGETWHAT", 22, false);
    nugRun.animation.addByPrefix("help", "!NUGGETHELP", 23.6, true);
    nugRun.antialiasing = true;

    PIBBUH.frames = Paths.getSparrowAtlas("characters/pibbyGlitch"); 
    PIBBUH.animation.addByPrefix("scary", "pibbyGlitch glitch", 22, true);
    PIBBUH.scale.set(1.5, 1.5);
    PIBBUH.antialiasing = true;
    PIBBUH.alpha = 0.5;
    PIBBUH.blend = BlendMode.MULTIPLY;



    add(lyricsLol).load(Paths.video("OLB-Bad"));
    lyricsLol.cameras = [camBorder];
    lyricsLol.scrollFactor.set();
    lyricsLol.antialiasing = true;
    lyricsLol.play();
    lyricsLol.visible = false;
    lyricsLol.updateHitbox();

    add(lyricsGood).load(Paths.video("OLB-Good"));
    lyricsGood.cameras = [camBorder];
    lyricsGood.scrollFactor.set();
    lyricsGood.antialiasing = true;
    lyricsGood.play();
    lyricsGood.visible = false;
    lyricsGood.updateHitbox();

}

function onSongStart(){
    FlxTween.tween(blackScreen, {alpha: 0}, 2, {ease:FlxEase.cubeInOut});
}

function postUpdate() {
    // Web port: a hidden lyric video waits paused at 0 (re-seeking a playing <video> every frame stutters and lags).
    if (!lyricsLol.visible && lyricsLol.bitmap.time > 30) { lyricsLol.pause(); lyricsLol.bitmap.time = 0; }
    if (!lyricsGood.visible && lyricsGood.bitmap.time > 30) { lyricsGood.pause(); lyricsGood.bitmap.time = 0; }
}

function update(e){
//ok i was just testing next-up screen ignore this also GET OUT OF MY CODE you filthy PEST.

    //if (FlxG.keys.justPressed.EIGHT){
    //    endSong();
    //}
}
    



function beatHit(s) {
    switch(s) {
        case 2:
            FlxTween.tween(camHUD, {alpha: 1}, 2, {ease: FlxEase.cubeOut});
        case 65:
            FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.cubeIn});
        case 66:
            FlxTween.tween(blackScreen, {alpha: 1}, 0.67, {ease: FlxEase.quintIn}); // six sseeeveenen
            add(PIBBUH);
            PIBBUH.animation.play("scary");
        case 70:  // END OF MDP SEGMENT, GET RID OF DAT NONSENSE BOI!
            realStage(true);
            remove(PIBBUH);
            MDP = false;
        case 72:
            blackScreen.alpha = 0;
        case 76:
            FlxTween.tween(camHUD, {alpha: 1}, 1, {ease: FlxEase.cubeOut});
        case 211:
            FlxTween.tween(blackScreen, {alpha: 1}, 0.2, {ease: FlxEase.cubeIn});
        case 212:
            realStage(false);
			stage.getSprite('MDP').visible = false;
			bf.alpha = 0;
			dad.alpha = 0;
			yellowBG = new FlxSprite(-750, -400).makeGraphic(3000, 2000, 0xFFfff000);
			yellowBG.scrollFactor.set(0, 0);
			add(yellowBG);

			blueBG = new FlxSprite(-750, -400).makeGraphic(3000, 2000, 0xFF3e99ff);
			blueBG.scrollFactor.set(0, 0);
			blueBG.alpha = 0;
			add(blueBG);

			camMoveAmount = 0;

			FlxTween.tween(blackScreen, {alpha: 0}, 0.2, {ease: FlxEase.cubeOut});
			add(maxRun);
			maxRun.animation.play("run");
			FlxTween.tween(maxRun, {x: 25}, 2, {ease: FlxEase.quartOut});

			add(nugRun);
			nugRun.animation.play("run");
			FlxTween.tween(nugRun, {x: 985}, 1.8, {ease: FlxEase.quartOut});
		case 274:
			maxRun.animation.play("huh");
			nugRun.offset.set(30, -80);
			nugRun.animation.play("slide");
			FlxTween.tween(maxRun, {x: -250}, 1.5, {ease: FlxEase.quartOut});
			FlxTween.tween(nugRun, {x: 800}, 1.2, {ease: FlxEase.quartOut});
			FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.cubeInOut});
		case 275:
			nugRun.animation.play("what");
			nugRun.offset.set(0, -80);
		case 276:
            maxRun.animation.play("crank");
            maxRun.offset.set(100, -50);
			nugRun.animation.play("help");
			FlxTween.tween(blueBG, {alpha: 1}, 10, {ease: FlxEase.sineInOut});

			add(likeButton = new FlxButton(FlxG.width / 3.5, -110, "", () -> {
				likeCount++;
				songScore = songScore + 100;
				health = health + 0.015;
				checkLikeStatus();
				FlxTween.num(0.65, 0.7, 0.15, {ease: FlxEase.cubeOut}, (t) -> {
					likeButton.scale.set(t, t);
				});
			}).loadGraphic(Paths.image('game/helpMeBruh')));

			likeButton.scale.set(0.7, 0.7);
			likeButton.antialiasing = true;
			likeButton.cameras = [camBorder];
			likeButton.visible = true;

			FlxTween.tween(likeButton, {y: 90}, 1, {ease: FlxEase.cubeOut});

		case 306:
			FlxTween.tween(likeButton, {y: -110}, 0.5, {ease: FlxEase.cubeIn});
		case 307:
			FlxTween.tween(blackScreen, {alpha: 1}, 0.2, {ease: FlxEase.cubeIn});
		case 310:
            if (unlockedGoodEnding) {
                FlxG.sound.play(Paths.sound("goodSFX"));
            }
			yellowBG.visible = blueBG.visible = maxRun.visible = nugRun.visible = false;
            scoreText.alpha = missText.alpha = healthIcon.alpha = 0;
		case 312:
            if (unlockedGoodEnding) {
                 lyricsGood.visible = true;
                 lyricsGood.bitmap.time = 0; lyricsGood.play(); // Web port: start it now
            } else {
			    lyricsLol.visible = true;
			    lyricsLol.bitmap.time = 0; lyricsLol.play(); // Web port: start it now
            }
		case 313:
			FlxTween.tween(blackScreen, {alpha: 0}, 0.3, {ease: FlxEase.cubeOut});
		case 328:
			FlxTween.tween(camHUD, {alpha: 0.67}, 1, {ease: FlxEase.cubeInOut}); // six sevennn
		case 368:
			FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.cubeInOut});
		case 386:
			bf.alpha = 1;
			dad.alpha = 1;
			realStage(true);
			camMoveAmount = 25;

            if (unlockedGoodEnding) {
                executeEvent({name: "Alt Animation Toggle", params: [true, true, 1]});
            }

            scoreText.alpha = missText.alpha = healthIcon.alpha = 1;

			FlxTween.tween(camHUD, {alpha: 1}, 1, {ease: FlxEase.cubeInOut});
		case 388:
            redTint = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xffff1616);
            redTint.cameras = [camBorder];
            redTint.alpha = 0.3;
            redTint.blend = BlendMode.MULTIPLY;
            add(redTint);

			remove(lyricsLol);
			remove(lyricsGood);
		case 460:
			if (!unlockedGoodEnding) {
				camHUD.visible = false;
				broDied.visible = true;
			}
		case 462:


            if (unlockedGoodEnding){
                blackScreen.alpha = 1;
            } else {
                yellowScreen.visible = true;
                songLogo.loadGraphic(Paths.image('logo/OLB'));
            }
            songLogo.visible = true;

            blackScreen2 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
            blackScreen2.cameras = [camBorder];
            blackScreen2.alpha = 0;
            add(blackScreen2);

			camHUD.visible = false;
            redTint.visible = false;
			broDied.visible = false;
		case 464:
			FlxTween.tween(blackScreen2, {alpha: 1}, 1.5, {ease: FlxEase.cubeInOut});
	}
}



function onSongEnd(e){
    e.cancel();
	endingSong = true;
	canPause = false;

	if (unlockedGoodEnding) {
		setEnding('OLB_GoodEnd', true);
	} else {
		setEnding('OLB_BadEnd', true);
	}

	for (strumLine in strumLines.members) strumLine.vocals.stop();
	inst.stop();
	vocals.stop();

	if (songScore > FunkinSave.getSongHighscore('One Last Bite', 'hard').score) {
		FunkinSave.setSongHighscore(SONG.meta.name, 'hard', null, {
			score: songScore,
			misses: misses,
			accuracy: accuracy
		}, PlayState.getSongChanges());
	}

    if (outroSeen == false) {
        FlxG.switchState(new ModState("NextUp"));
    } else {
        FlxG.switchState(new StoryMenuState());
    }

	
}


function onSubstateOpen() {
    lyricsLol.pause(); 
    lyricsGood.pause();} 
function onSubstateOpen()
    if (paused) {lyricsLol.pause(); lyricsGood.pause();}
function onSubstateClose()
    if (paused) {lyricsLol.resume(); lyricsGood.resume();}
function onFocus() {
    if (paused && FlxG.autoPause) { lyricsLol.pause(); lyricsGood.pause();}
    if (!paused && FlxG.autoPause) {lyricsLol.resume(); lyricsGood.resume();}}
function onFocusLost() {
    if (!paused && FlxG.autoPause) { lyricsLol.pause(); lyricsGood.pause();}}

function onDadHit() {
	if (curBeat > 70 && curBeat < 386) {
		if (health > 0.4) {
			health -= 0.019;
		}
	}
    if (curBeat > 386) {
        if (!unlockedGoodEnding) {
		if (health > 0.4) {
			health -= 0.023;
		}
        }
    }
}

//yoinked from dwiddlefinger shhh
function checkLikeStatus() {
    if (!unlockedGoodEnding && likeCount >= 25) {
        unlockedGoodEnding = true;
    }
}